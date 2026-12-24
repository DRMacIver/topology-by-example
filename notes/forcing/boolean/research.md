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

## Original proof strategy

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

## What the tests changed

The [checked construction](README.md) uses a diagram over a specified
ground. Keep a countable transitive model for the semantics of a run,
with embeddings, names and dense presentations as additional construction
data. State reusable results over any ground satisfying their hypotheses.
The distinction between a chosen CTM and the ambient reflection argument
matters for the scope of the Cichoń result.

[Vinicius de Oliveira Rodrigues’s arguments](rodrigues.md) sharpened the
interface in four places.

* Earlier membership can be asked about a name introduced later. Record
  which embedding defines the intermediate universe, and combine signs
  only for the same generic.
* Capturing the value of a name at some earlier stage in each run and
  choosing one stage uniformly for the name are different tasks. One
  witness per actual member of the set suffices for the first task.
* The maximum principle obtains a name for a dense enumeration. Keep the
  resulting bound with the concrete presentation when moving to Boolean
  values. Total labels support the product argument even when the original
  two-step order allows names valid only below one condition.
* Symmetry can rule out variation of a profile over a fixed ground.
  A statement involving a particular marked object still needs an
  invariance proof.

The [next steps](README.md#resume-here) include tracking density through
limits and testing the constructors on the remaining model proofs.
Rodrigues’s treatment of support ideals in
[§16.4, pp. 464–467](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=474)
suggests sharing restriction and splicing lemmas where the closure laws
and validity of the chosen names justify them. A prefix change in the
current countable-support order can invalidate a later coordinate. Keep
the separate support and preservation hypotheses visible in any such API.

This note was written by Codex (OpenAI’s AI model) working under the direction of David R. MacIver.
