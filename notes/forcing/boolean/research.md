# Boolean completions and Forcing by Example

## Starting point

The thirteen-property table in [the universe note](../universe-combinations.md)
is identical at 064303eed and [#1725](https://github.com/DRMacIver/topology-by-example/pull/1725)
(e6ff22a0e). The data record 93 complete assignments with Lean declarations and
eight with informal arguments. The target for reuse is the first group.
The new consistency target is [Goldstern, Kellner, Mejía and Shelah,
Theorem 3.1](https://arxiv.org/pdf/1906.06608#page=8), including ties, arbitrary
regular parameters in the first eight positions and the stated arithmetic at the
last. A theorem conditional on the existence of suitable witnesses will be
reported separately from their construction.

## Proof strategy to test

* Build the regular opens of a forcing order using the incompatibility
  operation. The elements should be actual sets in the ground model. Prove the
  Boolean laws and completeness for families in the model. Relate generic
  filters on the dense presentation to generic filters on the positive part.
  Check equality of the two extensions including the interpretation of names.
* Retain concrete embeddings when taking completions. Test projections,
  compositions and restrictions on actual iteration and product maps. Compare
  the ease of proving preservation statements and of changing presentations.
* Test the construction on all of the old rows, and test the subforcing
  machinery on the Cichoń construction. Separate facts about inputs,
  witnesses, and resulting cardinal values. A count of consistent input
  choices is insufficient evidence of consistency of the outputs.
* The coordinator owns the completion and comparison with the forcing
  library, final integration, measurements and review. The parcels linked in
  this directory record the other interfaces. The full validation gate is
  shared. All proposed new mathematical assertions here start as expectations.

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
