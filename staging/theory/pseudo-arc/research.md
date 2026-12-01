# Pseudo-arc: construction and proof obligations

Status: source audit and chain infrastructure begun, 1 December 2026. No
pseudo-arc carrier or property is yet formalised. This is Example 130 of
`steen-seebach-2e`, not a substitute space
chosen to have its property profile.

## Checked sources

The second-edition text and page images on printed pp. 147–148 were checked.
The construction uses finite chains of open plane sets: precisely adjacent
links intersect. The successive chains have mesh tending to zero, closure
refinement, crookedness, and fixed distinct points in their first and last
links. The space is the intersection of the unions of the chains.

Bing, *Concerning hereditarily indecomposable continua*, Pacific J. Math.
1 (1951), 43–51, pp. 43–44, was read in the publisher's PDF text:
<https://msp.org/pjm/1951/1-1/pjm-v1-n1-p04-s.pdf>.
It gives the same chain construction, explicitly allows disconnected links,
and states uniqueness among nondegenerate chainable hereditarily
indecomposable metric continua. Its existence and hereditary
indecomposability arguments refer back to the earlier Bing and Moise papers;
those arguments have not yet been read here. No uniqueness theorem has been
formalised.

Searching the pinned Mathlib topology sources for pseudo-arc, chainability,
crookedness and hereditary indecomposability found no existing implementation.

## Formalisation plan

1. Define finite open chains with their adjacency condition, mesh bounds,
   closure refinement and crookedness. Use positive natural stages, or
   mesh bounds indexed by `n + 1`, to avoid a zero-stage reciprocal.
2. Prove existence of successive crooked refinements with prescribed distinct
   endpoints. This is a construction obligation, not an axiom or a field
   assumed merely to obtain the desired space.
3. Define a chosen sequence and its actual plane-subspace intersection.
4. Prove compactness, connectedness, nondegeneracy and hereditary
   indecomposability. Then derive the book-property row and integrate it.

Proof checks needed before relying on the book's short arguments:

- The unions are open. Closedness of their intersection must be proved from
  closure refinement: the intersection equals the intersection of their
  closures. It cannot follow merely by calling each union closed.
- Links need not be connected. Do not infer connectedness of a chain union
  from its adjacency graph without an additional argument. Use shrinking
  mesh and the refinement/endpoint conditions in the limit proof.
- The assertion that every link closure meets the limit needs a proof from
  the construction. Retain whatever irredundancy or traversal invariant the
  explicit refinement algorithm supplies.
- A package assuming a nondegenerate hereditarily indecomposable continuum
  would not prove the existence required for this import.

These are proof obligations, not claims of errors in the source. The source
layers remain unchanged. Miller's set and the unfinished construction audits
remain separate parts of the overall book-completion goal.

## First formal checkpoint

`Wip/PseudoArcChains.lean` defines finite open chains, their unions, closure
refinement and strict mesh bounds. It proves that the intersection of the
unions equals the intersection of their closures, is closed, and is compact
in a proper metric space when the first chain has bounded mesh. A point
retained at each stage belongs to the intersection. The endpoint build passed
with warnings treated as errors (2,646 jobs), followed by passing environment
lint for the module.

A separate mathematical check confirmed that the closure-of-union step uses
finiteness, that the reverse inclusion uses the next stage, and that compactness
uses only boundedness of stage zero plus the closedness theorem. The mesh
predicate bounds pairwise distances directly, avoiding Lean's real-valued
diameter convention for unbounded sets. These proofs do not infer
connectedness of either links or their union, and do not assert the existence
of a suitable chain sequence. The next construction obligation is unchanged.

An alternative connectedness proof to formalise is to avoid the assertion
that every coarse link meets the limit. The closed unions form a decreasing
sequence of compact sets. If the limit were separated into two nonempty
compact pieces, sufficiently late unions would lie in disjoint small
neighbourhoods of the two pieces. Choose a still later mesh smaller than the
distance between those neighbourhoods. Each link must then lie on one side;
adjacent intersections force all links to lie on the same side, contradicting
that the limit meets both. This is an unformalised proof plan; the eventual
neighbourhood containment and finite-chain propagation must both be proved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
