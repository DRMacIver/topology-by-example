# Parcel: ω₁^ℕ is normal (and not completely normal)

> **Status (2026-11-30): finished.** A working note kept for the record, not maintained: the separation study is published (`content/slices/separation.md`); every parcel is integrated, and `Wip/` files named here have moved to their final modules. Where it differs from the repository, the repository is right.

File: `lean/TopologyByExample/Wip/OmegaOnePowerNormal.lean` (module
`TopologyByExample.Wip.OmegaOnePowerNormal`, about 270 lines). It is not imported by anything
yet; it moves into place at integration. It imports `Mathlib.Topology.Order.WithTop` and
`TopologyByExample.Spaces.OmegaOnePower`.

## Status: done

The module builds with no errors or warnings. `lake exe runLinter` passes on it. Both main
results use only `propext`, `Classical.choice` and `Quot.sound` (`#print axioms`). It has no
`sorry`.

## The proposed proof held up

The proof follows the owner's sketch with no gap. Some details came out simpler than the
sketch:

- The general lemma needs only a **continuous** map into a normal space, not an embedding. The
  separating open sets are pulled back by preimage.
- K = `ℕ → WithTop OmegaOne`. Mathlib already gives `WithTop ι` the order topology
  (`Mathlib.Topology.Order.WithTop`). `WithTop OmegaOne` is a `CompleteLinearOrder`. So
  `CompactSpace`, `T2Space` and hence `NormalSpace` of K are all found by instance search.
  `WithTop.nhds_coe` gives the neighbourhoods of countable coordinates.
- The stage-n neighbourhood of p is `Set.pi (Iio n) t`, where:
  - `t i = Ioi ↑δ` if `p i = ⊤`;
  - otherwise `t i = coe '' V (p i).untop n`, with `V c` an antitone basis of `𝓝 c` in ω₁
    (first countable).
- The points are chosen with A at even stages and B at odd stages. The bounds are
  `δ (n+1) > δ n, > every coordinate of x n`. The limit q is `⨆ δ` at the ⊤-coordinates and
  `untop p i` elsewhere. Convergence at ⊤-coordinates is a squeeze between `δ n` and `δ (n+1)`.
  The two subsequences `2k` and `2k+1` put q in A and in B.

## Declarations

- `Continuous.normalSpace_of_disjoint_closure_image` (root namespace, Mathlib-style): if
  `f : X → Y` is continuous, `Y` is normal, and the images of disjoint closed sets have disjoint
  closures, then `X` is normal.
- `TopologyByExample.OmegaOne.isOpen_singleton_succ`: successors are isolated in ω₁.
- `TopologyByExample.OmegaOne.exists_tendsto_of_not_bddAbove`: an unbounded closed C ⊆ ω₁
  contains a limit l of a sequence of points strictly below l.
- `TopologyByExample.OmegaOne.bddAbove_of_isClosed`: a closed subset of ω₁ made of isolated
  points is bounded.
- `TopologyByExample.OmegaOne.exists_gt_and_forall_gt`: above any δ and any sequence there is a
  strict upper bound.
- `TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure`: the key claim. Closed sets
  in ω₁^ℕ whose closures in (ω₁+1)^ℕ share a point must meet.
- `TopologyByExample.OmegaOnePower.instNormalSpace : NormalSpace (ℕ → OmegaOne)`.
- `TopologyByExample.OmegaOnePower.not_completelyNormalSpace :
  ¬CompletelyNormalSpace (ℕ → OmegaOne)`.
- ω₁ completely normal (hence normal): free from Mathlib's
  `OrderTopology.completelyNormalSpace`; recorded as an `example`.

## Not completely normal

This is Katětov's argument, run directly in coordinates 0 and 1, so no subspace needs to be
built:

- Let w be a non-isolated point with `u n → w`, `u n < w`. It comes from
  `exists_tendsto_of_not_bddAbove` applied to `univ`.
- Define the sets:
  - s = {x | x 0 isolated, x 1 = w};
  - t = {x | x 0 not isolated, x 1 ≠ w}.
- s and t are separated:
  - the closure of s lies in {x 1 = w};
  - every point of s has the open neighbourhood {y | y 0 = x 0}, which misses t.
- Suppose open sets U ⊇ s and V ⊇ t are disjoint. Let W n = {β | (β, u m, β, β, …) ∈ U for all
  m ≥ n}.
  - The closure of W n contains no non-isolated point, because such a point puts
    (λ, u n, …) in V.
  - So the closure of W n is bounded.
  - Every isolated β lies in some W n.
  - A successor above all the bounds gives a contradiction.

This checks the research note's suggestion, (ω₁ × ω) ∪ (successors × {ω}) inside ω₁ × (ω+1).
The separated pair above corresponds to that subspace. The argument does not use pressing-down
(Fodor's lemma). It uses only "countable sets are bounded" and the construction of a strictly
increasing sequence's supremum.

## Not done

- Finite powers and `ι → OmegaOne` for countable `ι` were not done. The argument would carry
  over with an enumeration of ι, but the site needs only `ℕ → OmegaOne`.
- As instructed, nothing about the closure of X in K or about extending real functions.
- Integration is left: move the module out of `Wip/`, add it to the root import, and add the
  content values (normal: true, completely normal: false for `omega-one-power`).
