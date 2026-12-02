# Nyikos Section 1: source and completion account

The S19 obligation is the actual diamond construction of a hereditarily separable,
locally countable, locally compact, hereditarily normal Dowker space. The selected
construction is Section 1 of Peter J. Nyikos, *Hereditarily normal, locally compact
Dowker spaces*, Topology Proceedings 24 (1999), 261–276. The complete primary
article was read. The construction and all 57 main values now have compiled
proofs; every value is conditional on the construction requirement diamond.

| Source obligation | Actual construction/proof |
| --- | --- |
| Standard diamond hypothesis | `Axioms/Diamond`; stationary initial-segment guessing, with a proof of CH |
| Whole-ladder guessing and delayed countable-set enumeration | `Theorems/DiamondLadders`, `Theorems/DiamondEnumerations`; both obtained from standard diamond |
| Original carrier and initial discrete strip | `Spaces/NyikosBlockCarriers`, `Theorems/OrdinalBlocks`, `Spaces/NyikosInitialBlock`, `Spaces/NyikosConstruction` |
| Simultaneous compact-piece attachment | `Spaces/NyikosPieces`, `Spaces/NyikosAttachment`, `Spaces/NyikosChoice` |
| Actual transfinite recursion and earlier topology preservation | `Spaces/NyikosRecursion`; a concrete `WellFounded.fix` definition and its defining equation, followed by the coherent final union |
| Fixed Z/W/G separation sets | The record, stage extension and selected-step modules, followed by `Spaces/NyikosGlobalBases` |
| Upper-right closure propagation | `Spaces/NyikosClosure`, `Spaces/NyikosCovering` |
| Hereditary separability and local countability | `Spaces/NyikosSeparable`, `Spaces/NyikosConstruction`, transferred to the physical carrier in `Spaces/NyikosDowker` |
| Hereditary normality | `Spaces/NyikosNormal`, `Spaces/NyikosOpenRows`, `Spaces/NyikosHereditaryNormal` |
| Countable metacompactness obstruction and interval product | `Spaces/NyikosCovering`, `Spaces/NyikosDowker`, reusing the canonical Dowker product theorem |
| Cardinality | Exactly aleph-one on the original carrier, and continuum by the proved diamond-to-CH implication |
| Remaining main values | Nine direct values plus existing canonical implications; the real generated scratch endpoint checks all 57 |

## Coordinate and choice correspondence

The physical coordinates are `(ordinal, height)`. The block coordinates
`(a,p,q)` identify them with `(omega*a+p,q)`. The earlier carrier `Before a`
is the physical strip below `omega*a`; the completed stage `stageFamily a`
contains all blocks through `a`. Thus a limit union of completed earlier blocks
is taken before attaching the next block. This implements both cases of the
source recursion within one step.

Only centres `(xi(p,q,n),i)` with `i<=q` occur in the new neighbourhoods. The
formal simultaneous compact-piece selection is indexed by these used centres.
The finite-avoidance budget is exactly `p+q+n`. Avoidance is imposed on each
centre's compact neighbourhood; a grouped piece avoids a closed set when all
its finitely many centres are outside that set. Eventual avoidance for every
fixed separation record is proved from its bounded ordinal support and the
relevant finite height restriction. The stronger sentence on p. 268 concerning
all vertical centres is not needed; the finite-height family used in the
construction is what the proof establishes.

Every enumerated set has a strict earlier ordinal bound. The G set uses the
kth neighbourhood tails. W and G have clopen traces below their specified height;
they are not treated as globally closed. These distinctions are retained in the
published definition and proofs.

## Consistency and further statements

The standard diamond axiom is consistent by Jensen's Lemma 6.5, pp. 293–294, in
*The fine structure of the constructible hierarchy* (1972), together with the
constructible-universe relative consistency theorem. Its negation is consistent
because diamond implies CH and Cohen's model satisfies non-CH. The axiom record
cites both signs; no independence of a property of this conditional construction
is claimed.

The Section 1 assertion that the one-point compactification is Frechet–Urysohn
is recorded as a further source consequence, not yet included among the reader
claims. Its proof would use the countable clopen envelopes and the fact that a
noncompact closed set is either countable or contains a closed discrete sequence
of increasing heights. Section 2's alpha-one refinement and Section 3's separate
anti-Dowker construction are not the selected S19 space.

The original S18 Souslin construction and both S29 constructions remain separate
assigned obligations. The source and prerequisite assessment for them is in
the active C3 prerequisite assessment; neither the existence of a Souslin tree nor PCF scale existence
has been replaced by a stronger result-shaped assumption.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
