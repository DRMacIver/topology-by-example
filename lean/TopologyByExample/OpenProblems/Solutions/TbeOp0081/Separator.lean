/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Coordinates

/-!
# A planar separator criterion for small inductive dimension

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {X I : Type} [TopologicalSpace X]

/-- The largest Euclidean open set whose inverse image lies in `U`. -/
def star (p : X → ℝ × ℝ) (U : Set X) := (closure (p '' Uᶜ))ᶜ

omit [TopologicalSpace X] in
private theorem star_max {p : X → ℝ × ℝ} {U : Set X} {V : Set (ℝ × ℝ)}
    (ho : IsOpen V) (h : p ⁻¹' V ⊆ U) : V ⊆ star p U := by
  have hs : p '' Uᶜ ⊆ Vᶜ := by
    rintro _ ⟨x, hx, rfl⟩ hxv
    exact hx (h hxv)
  exact fun _ hv hc ↦ closure_minimal hs ho.isClosed_compl hc hv

/-- Continuity of a coordinate at `x` for the topology induced by the planar projection. -/
def PlanarAt (p : X → ℝ × ℝ) (f : X → ℝ) (x : X) :=
  ∀ U : Set ℝ, IsOpen U → f x ∈ U → p x ∈ star p (f ⁻¹' U)

omit [TopologicalSpace X] in
private theorem star_mem {p : X → ℝ × ℝ} {e : X → I → ℝ} {J : Set I} {U : Set X}
    (hs : Supported e J U) {x : X} (hx : x ∈ U)
    (hc : ∀ i ∈ J, PlanarAt p (fun y ↦ e y i) x) : p x ∈ star p U := by
  obtain ⟨F, V, hF, ho, hsub⟩ := hs x hx
  let W (i : F) := star p {y | e y i ∈ V i}
  have h : p ⁻¹' (⋂ i, W i) ⊆ U := by
    intro y hy
    apply hsub
    intro i hi
    by_contra hn
    exact mem_iInter.mp hy ⟨i, hi⟩ (subset_closure ⟨y, hn, rfl⟩)
  exact star_max (isOpen_iInter_of_finite fun _ ↦ isClosed_closure.isOpen_compl) h
    (mem_iInter.mpr fun i ↦ hc _ (hF i.prop) _ (ho _ i.prop).1 (ho _ i.prop).2)

private theorem star_exceptions [HereditarilyLindelofSpace X] {p : X → ℝ × ℝ}
    {e : X → I → ℝ} (he : IsInducing e)
    (hc : ∀ i, {x | ¬ PlanarAt p (fun y ↦ e y i) x}.Countable)
    {U : Set X} (hU : IsOpen U) : (U \ p ⁻¹' star p U).Countable := by
  obtain ⟨J, hj, hs⟩ := countable_support he hU
  refine (hj.biUnion fun i _ ↦ hc i).mono fun x hx ↦ ?_
  by_contra h
  exact hx.2 (star_mem hs hx.1 fun i hi ↦ by_contra fun hn ↦ h (mem_iUnion₂.mpr ⟨i, hi, hn⟩))

private theorem planar_separator {U V : Set (ℝ × ℝ)} (ho : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) {p : ℝ × ℝ} (hp : p ∈ U) (he : (closedBall p 1)ᶜ ⊆ V) :
    IsCompact (U ∪ V)ᶜ ∧ (interior (Prod.fst '' (U ∪ V)ᶜ)).Nonempty := by
  have hsub : (U ∪ V)ᶜ ⊆ closedBall p 1 :=
    fun _ h ↦ by_contra fun hn ↦ h (Or.inr (he hn))
  refine ⟨(isCompact_closedBall p 1).of_isClosed_subset (ho.union hv).isClosed_compl hsub,
    p.1, interior_maximal ?_ (isOpenMap_fst U ho) ⟨p, hp, rfl⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  by_contra h
  let L : ℝ → ℝ × ℝ := fun t ↦ (z.1, t)
  have hl : Continuous L := continuous_const.prodMk continuous_id
  have cov : (univ : Set ℝ) ⊆ (L ⁻¹' U) ∪ (L ⁻¹' V) :=
    fun t _ ↦ by_contra fun hn ↦ h ⟨L t, hn, rfl⟩
  have sub := isPreconnected_univ.subset_left_of_subset_union (ho.preimage hl) (hv.preimage hl)
    (disjoint_left.mpr fun _ h1 h2 ↦ disjoint_left.mp hd h1 h2) cov ⟨z.2, trivial, hz⟩
  apply disjoint_left.mp hd (sub (mem_univ (p.2 + 2)))
  apply he
  rw [mem_compl_iff, mem_closedBall, Prod.dist_eq, max_le_iff]
  intro h'
  have ht : dist (p.2 + 2) p.2 ≤ 1 := h'.2
  rw [Real.dist_eq, abs_le] at ht
  linarith

private theorem zero_of_countable_remainder (h : IsCosmicSpace X)
    {F K : Set X} (hf : IsClosed F) (hz : ZeroDimensionalSpace F) (hc : (K \ F).Countable) :
    ZeroDimensionalSpace K := by
  have := h.1
  have := h.2.1
  have := lindelofSpace_of_isCosmicSpace (isCosmicSpace_subspace h K)
  have := hc.to_subtype
  let B : Option (K \ F : Set X) → Set K
    | none => Subtype.val ⁻¹' F
    | some x => {y | y.val = x.val}
  refine zeroDimensionalSpace_of_iUnion_closed_countable B ?_ ?_ ?_
  · rintro (_ | x)
    · exact hf.preimage continuous_subtypeVal
    · exact isClosed_eq continuous_subtypeVal continuous_const
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x.val ∈ F
    · exact ⟨none, hx⟩
    · exact ⟨some ⟨_, x.prop, hx⟩, rfl⟩
  · rintro (_ | x)
    · exact zeroDimensionalSpace_of_isInducing
        ((IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal).codRestrict F
          (fun y ↦ y.prop)).isInducing
    · exact zeroDimensionalSpace_of_countable_set
        (Set.Subsingleton.countable fun _ hu _ hv ↦ Subtype.val_injective (hu.trans hv.symm))

/-- A refined dense plane subspace has small inductive dimension greater than one if
each coordinate has only countably many exceptional points, some point is ordinary
for every coordinate, and compact sets projecting over an interval always have a
nonzero-dimensional trace. -/
theorem not_smallInductiveDimLe_of_plane (h : IsCosmicSpace X)
    {e : X → I → ℝ} (he : IsInducing e)
    {p : X → ℝ × ℝ} (hp : Continuous p) (hd : DenseRange p)
    (hc : ∀ i, {x | ¬ PlanarAt p (fun y ↦ e y i) x}.Countable)
    (hx : ∃ x, ∀ i, PlanarAt p (fun y ↦ e y i) x)
    (ht : ∀ K : Set (ℝ × ℝ), IsCompact K → (interior (Prod.fst '' K)).Nonempty →
      ¬ ZeroDimensionalSpace (p ⁻¹' K)) : ¬ SmallInductiveDimLe 1 X := by
  have := hereditarilyLindelofSpace_of_isCosmicSpace h
  obtain ⟨x, hx⟩ := hx
  intro hi
  obtain ⟨U, ho, hu, hs, hf⟩ := hi x (p ⁻¹' ball (p x) 1) (isOpen_ball.preimage hp)
    (mem_ball_self one_pos)
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  have hu' : IsOpen (star p U) := isClosed_closure.isOpen_compl
  have hv' : IsOpen (star p V) := isClosed_closure.isOpen_compl
  have hdis : Disjoint (star p U) (star p V) := by
    refine disjoint_left.mpr fun z h1 h2 ↦ ?_
    obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open (hu'.inter hv') ⟨z, h1, h2⟩
    have hyU : y ∈ U := by_contra fun hn ↦ hy (subset_closure ⟨y, hn, rfl⟩)
    exact hy' (subset_closure ⟨y, fun hyV ↦ hyV (subset_closure hyU), rfl⟩)
  obtain ⟨_, _, hsupp⟩ := countable_support he ho
  have hext : (closedBall (p x) 1)ᶜ ⊆ star p V := by
    apply star_max isClosed_closedBall.isOpen_compl
    exact fun _ hy hcl ↦ hy (closure_minimal (hs.trans (preimage_mono ball_subset_closedBall))
      (isClosed_closedBall.preimage hp) hcl)
  obtain ⟨hK, hpr⟩ := planar_separator hu' hv' hdis
    (star_mem hsupp hu fun i _ ↦ hx i) hext
  apply ht _ hK hpr
  refine zero_of_countable_remainder h isClosed_frontier
    (smallInductiveDimLe_zero_iff.mp hf) ?_
  refine ((star_exceptions he hc ho).union (star_exceptions he hc hv)).mono ?_
  rintro y ⟨hy, hnf⟩
  by_cases hyu : y ∈ U
  · exact Or.inl ⟨hyu, fun h' ↦ hy (Or.inl h')⟩
  · refine Or.inr ⟨fun hcl ↦ hnf ?_, fun h' ↦ hy (Or.inr h')⟩
    rw [ho.frontier_eq]
    exact ⟨hcl, hyu⟩

end TopologyByExample.OpenProblems.TierS.Op0081
