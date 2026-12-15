# Sizes of the finite examples

Use work/cardinals/scan.log, based on verified finiteness premises in the grid.
Determine the cardinalities of the examples for which the existing small-size
predicates do not suffice, by counting points in their Lean types (products
multiply, adjoining a point adds one). Skip spaces with ~at-least-three-points
and those with ~at-least-four-points and at-least-three-points, also skip the
empty and one-point spaces. In Wip/CardinalSizes.lean prove concrete
Cardinal.mk X = n results, or identify existing declarations of that type.
Return a YAML list in work/cardinals/sizes.yaml, each item
[space-id, size, '=', '4', qualified.theorem], using the appropriate numeral.
Run a targeted build. The coordinator runs generation at integration.

This brief was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
