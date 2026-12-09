/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.InducedMap
public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeLikeLimit
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Fixed-point-free maps of small displacement on inverse limits

Bellamy asked whether every tree-like continuum `X` with a metric admits some `ε > 0` such that
every continuous self-map moving each point by less than `ε` has a fixed point. This file reduces
a negative answer to the existence of one suitable inverse sequence.

Points of a compact metric space whose coordinates under a separating sequence of continuous maps
into Hausdorff spaces agree below a sufficiently large level are uniformly close
(`exists_dist_lt_of_forall_lt_eq`): the sets of pairs agreeing below level `N` are closed,
decreasing and meet in the diagonal, so by compactness one of them misses the compact set of pairs
at distance at least `ε`.

Now let `f` be an inverse sequence of nonempty compact metrizable continua with surjective bonding
maps and tree covers refining their finite open covers, with nontrivial limit, so that the limit is
a tree-like continuum (`treeLike_limit`). Suppose that for every `N` there is a ladder `g N`
commuting with the bonding maps, equal to the bonding maps below level `N`, and with no coincidence
with the bonding map at level `N`. The self-map of the limit induced by `g N` then has no fixed
point and does not change the coordinates below `N`, so for any compatible metric its displacement
is uniformly small once `N` is large. Hence Bellamy's question has a negative answer
(`not_lewis28_of_ladders`).

This is a conditional reduction: no inverse sequence with these ladders is constructed here.
Bellamy's question is answered negatively by P. Minc (Topology Appl. 46 (1992)); the Lean proof of
that answer (`SmallDisplacement/Product.lean`, used for TBE-OP-3369) follows the product
construction of his Theorem 4.2 and does not go through this reduction, apart from
`exists_dist_lt_of_forall_lt_eq`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

/-- In a compact metric space, points whose images under a separating sequence of continuous maps
into Hausdorff spaces agree below a sufficiently large level are within any prescribed distance. -/
theorem exists_dist_lt_of_forall_lt_eq {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    {Z : ℕ → Type*} [∀ n, TopologicalSpace (Z n)] [∀ n, T2Space (Z n)]
    (p : ∀ n, Y → Z n) (hp : ∀ n, Continuous (p n))
    (hsep : ∀ x y, (∀ n, p n x = p n y) → x = y) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ x y, (∀ n < N, p n x = p n y) → dist x y < ε := by
  let K : Set (Y × Y) := {q | ε ≤ dist q.1 q.2}
  have hK : IsCompact K := (isClosed_le continuous_const continuous_dist).isCompact
  let C : ℕ → Set (Y × Y) := fun N ↦ ⋂ n, ⋂ (_ : n < N), {q | p n q.1 = p n q.2}
  have hC (N : ℕ) : IsClosed (C N) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((hp n).comp continuous_fst) ((hp n).comp continuous_snd)
  have hmemC {N : ℕ} {q : Y × Y} : q ∈ C N ↔ ∀ n < N, p n q.1 = p n q.2 := by
    simp [C]
  have hdir : Directed (· ⊇ ·) C := fun a b ↦
    ⟨max a b, fun q hq ↦ hmemC.2 fun n hn ↦ hmemC.1 hq n (hn.trans_le (le_max_left a b)),
      fun q hq ↦ hmemC.2 fun n hn ↦ hmemC.1 hq n (hn.trans_le (le_max_right a b))⟩
  have hdisj : Disjoint K (⋂ N, C N) := by
    refine Set.disjoint_left.2 fun q hqK hqC ↦ ?_
    have hq : q.1 = q.2 :=
      hsep _ _ fun n ↦ hmemC.1 (mem_iInter.1 hqC (n + 1)) n (Nat.lt_succ_self n)
    have hK' : ε ≤ dist q.1 q.2 := hqK
    rw [hq, dist_self] at hK'
    linarith
  obtain ⟨N, hN⟩ := hK.elim_directed_family_closed C hC hdisj hdir
  refine ⟨N, fun x y hxy ↦ ?_⟩
  by_contra h
  exact Set.disjoint_left.1 hN (show (x, y) ∈ K from not_lt.1 h) (hmemC.2 hxy)

open TopologyByExample.OpenProblems

/-- A negative answer to Bellamy's small-displacement question for tree-like continua, reduced to
the existence of one inverse sequence of compact metrizable continua with surjective bonding maps,
tree covers refining their finite open covers, and nontrivial limit, which carries, for every `N`,
a ladder `g N` commuting with the bonding maps, equal to the bonding maps below level `N`, and
without coincidence with the bonding map at level `N`. No such inverse sequence is constructed
here. -/
theorem not_lewis28_of_ladders {X : ℕ → Type} [∀ n, TopologicalSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)] [∀ n, Nonempty (X n)]
    [∀ n, ConnectedSpace (X n)] [∀ n, MetrizableSpace (X n)]
    (f : ∀ n, C(X (n + 1), X n)) (hsurj : ∀ n, Function.Surjective (f n))
    (htree : ∀ n, HasTreeCovers (X n)) (hnt : Nontrivial (Limit f))
    (g : ℕ → ∀ n, C(X (n + 1), X n))
    (hcomm : ∀ N n y, f n (g N (n + 1) y) = g N n (f (n + 1) y))
    (hbelow : ∀ N n, n < N → g N n = f n)
    (hfree : ∀ N (y : X (N + 1)), f N y ≠ g N N y) :
    ¬ PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp := by
  intro H
  let M : MetricSpace (Limit f) := metrizableSpaceMetric (Limit f)
  obtain ⟨ε, hε, hfix⟩ := H (Limit f) (treeLike_limit f hsurj htree hnt)
  obtain ⟨N, hN⟩ := exists_dist_lt_of_forall_lt_eq (fun n ↦ projection f n)
    (fun n ↦ (projection f n).continuous) (fun x y h ↦ Subtype.ext (funext h)) hε
  obtain ⟨x, hx⟩ := hfix (inducedMap f (g N) (hcomm N)) (inducedMap f (g N) (hcomm N)).continuous
    fun x ↦ hN _ _ fun n hn ↦ by
      change projection f n x = g N n (projection f (n + 1) x)
      rw [hbelow N n hn, bonding_projection]
  exact iterate_inducedMap_ne (k := 1) (n := N) (hcomm N) (fun y ↦ hfree N y) x hx

end TopologyByExample.TreeLike
