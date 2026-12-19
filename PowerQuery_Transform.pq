// Power Query M Script - Clean State Names & Create YearQuarter Key
let
    Source = Csv.Document(File.Contents("aggregated_transaction.csv"),[Delimiter=",", Columns=7, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    RemovedCols = Table.RemoveColumns(Promoted, {"Column1"}, MissingField.Ignore),
    CleanedState = Table.TransformColumns(RemovedCols, {{"states", each Text.Proper(Text.Replace(Text.Replace(_, "-", " "), "&", "and")), type text}}),
    Typed = Table.TransformColumnTypes(CleanedState, {{"year", Int64.Type}, {"quarter", Int64.Type}, {"trans_counts", Int64.Type}, {"amount", type number}}),
    AddedYQ = Table.AddColumn(Typed, "Year_Quarter", each Text.From([year]) & " Q" & Text.From([quarter]), type text)
in
    AddedYQ
