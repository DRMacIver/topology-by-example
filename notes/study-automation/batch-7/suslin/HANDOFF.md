# Compact Suslin products and uniform cones

All five direct twenty-eight-property profiles are proved under the existing
`SuslinLine.ExistsBinarySouslinTree` hypothesis. The actual selected interval
is `SuslinCantorCone.Height (SuslinLine.chosenLine h)`; no topological object or
profile is assumed in addition to the combinatorial tree.

## Minimal promotion

Promote only the two modules listed in `promotion.json`:

- `SuslinProductConeTransfers` → `Theorems/UniformConeCompact`: compactness and
  perfect normality of the existing bounded uniform cone, local-connectedness
  and metrizability reflection, plus the compact product theorem with the
  second-countable factor on the right.
- `SuslinProductConeInterval` → `Spaces/CompactSuslinInterval`: the existing
  compact height interval exposed as a reusable conditional space, and its
  nonseparability endpoint.

Declaration names need not change. The staged compact-interval record has
seven direct values; all its twenty-eight study coordinates follow from them.
The six staged transfer records expose the product theorem in both argument
orders, cone compactness/perfect normality, and the two reflection statements.
There are no additional named pages for the five composite witnesses.

The `Spaces` and `Profiles` Wip modules are validation-only: they directly
prove all five conjunctions, independently of content deduction. They need not
enter the canonical import graph once the generated recipe certificate is
accepted. Preserve their validation evidence or archive the sources in the
scratch notebook when removing these Wip copies.

## Exact clients

`recipes.json` contains the five patterns and actual registered recipes:

1. Compact Suslin interval × unit interval.
2. Compact Suslin interval × closed topologist's sine curve.
3. Uniform cone over the compact Suslin interval.
4. Uniform cone over the existing Suslin Cantor cone.
5. The third construction × the indiscrete pair.

The five endpoints in `SuslinProductConeProfiles` are respectively
`intervalProduct_profile`, `sineProduct_profile`, `intervalCone_profile`,
`cantorCone_profile` and `doubledCone_profile`. They spell out all twenty-eight
signed propositions in the study's exact order.

## Proof and source boundary

`UniformCone` already uses `(0,1]` and an apex. Its existing continuous
surjection from `X × unitInterval` proves compactness for nonempty compact X.
For perfect normality, the domain is perfectly normal by the existing compact
metric-factor product theorem, and the cone is Hausdorff. The existing
Hausdorff-image theorem therefore applies. No new quotient topology is defined.

Failure of local connectedness is reflected through the open cylinder and its
open projection, never through the closed base copy. Metrizability is reflected
by that embedded base. The products cannot be path connected because their
projection to the pathless interval would be path connected; their metric
factors contain nonconstant paths. The indiscrete-pair product uses the existing
arc theorem for a nontrivial arc-connected first factor.

The existing source correspondence in the Suslin audit remains unchanged:
Handbook Chapter 6, Proposition 3.8, p. 252; Lemma 6.2, p. 266; Theorem 6.6,
p. 268. These concern the underlying conditional line and its compact
interval. The five composite constructions and the new transfer wrappers are
proved consequences, not additional assertions attributed to those passages.

## Validation and remaining integration boundary

The four Wip modules passed the targeted warning-free endpoint build and all
four targeted environment lints. The exact universe/carrier client and twelve
standard-axiom assertions passed. The real content renderer's affected
scratch assertions passed, and the staged records passed parsing and prose lint.
Independent mathematical and prose review by formal_katetov approved the package without findings.

The scratch evaluator obtains all five exact profiles. The combined generated
certificate compiled successfully, including five full conjunctions, five
actual-space existential witnesses and all associated standard-axiom checks.
The coordinator supplied the required nonempty condition propagation for the
registered uniform-cone operator. The concrete client asserting nonemptiness
of the uniform cone over `Empty` also compiled.

`validation.json` binds the final source, record, review, generated assertion
and certificate bytes. All worker compiler processes are finished. The
canonical study still receives credit only after the coordinator's integrated
acceptance. The generator's manifest retains its honest generated status;
separate validation metadata records the successful compilation of its exact
source hash.

No canonical source, Python implementation, git state, cache, or full-library
validation was changed or run by this worker.

This handback was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
