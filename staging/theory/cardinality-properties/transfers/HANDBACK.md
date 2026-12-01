# Cardinal upper-bound transfers

Wip/CardinalityTransfers.lean builds without warnings. It proves the chart upper
bound is preserved by sums, products, countable powers, open and closed extensions,
and one-point compactification. Proofs use elementary cardinal arithmetic for
kappa = 2^continuum: kappa+kappa=kappa*kappa=kappa and kappa^aleph0=kappa.
Both binary factors may be empty; no nonempty assumptions are needed.

Six staged all-implies transfer records name the proofs explicitly. Two direct
values give continuum cardinality of the discrete real witness and the upper
bound for omega1. The latter uses aleph1<=continuum, without CH. Before adding
the one-point transfer, scratch integration settled nine new upper-bound cells;
its propagation should settle further one-point constructions.

Integration destination: Theorems/CardinalityTransfers.lean. Add import and README,
copy records, regenerate and compile checks. Full generated verification and
independent prose review remain. Beware discrete-reals' existing S000219 alias:
its continuum assertion is witness-only and does not assert every uncountable
discrete space has continuum cardinality. Source representative splitting remains
necessary where source instances differ.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
