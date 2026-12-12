/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.WeightBridge
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# A pseudocompact group with no proper dense pseudocompact subgroup

Take the countable-support subgroup of an uncountable power of a nontrivial finite
perfect group, with the topology inherited from the product of discrete groups. Every
sequence lies in a compact subspace, and every countable set misses some coordinate.

A dense pseudocompact subgroup realizes every countable coordinate pattern of the group.
Given two elements, first match the first element on the support of the second, then
match the second on the support of the first match. The resulting commutator is exactly
the original one. Perfectness and finiteness of the factor now give the whole group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter TopologicalSpace
open scoped Cardinal commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0327

/-- The subgroup of the direct power consisting of functions of countable support. -/
def sigmaProduct (ι F : Type) [Group F] : Subgroup (ι → F) where
  carrier := {x | (mulSupport x).Countable}
  one_mem' := by simp
  mul_mem' {x y} hx hy :=
    (Set.Countable.union hx hy).mono (mulSupport_mul x y)
  inv_mem' {x} hx := by
    change (mulSupport x⁻¹).Countable
    rwa [mulSupport_inv]

variable {ι F : Type} [Group F]

/-- A diagonal copy on a countable set of coordinates, extended by the identity. -/
noncomputable def diagonal {s : Set ι} (hs : s.Countable) : F →* sigmaProduct ι F where
  toFun t := ⟨s.mulIndicator (fun _ ↦ t), hs.mono mulSupport_mulIndicator_subset⟩
  map_one' := Subtype.ext (mulIndicator_one (M := F) s)
  map_mul' x y := Subtype.ext (s.mulIndicator_mul (fun _ ↦ x) (fun _ ↦ y))

/-- A countable family is supported on a common countable set. -/
theorem common_support {D : Set (sigmaProduct ι F)} (hD : D.Countable) :
    ∃ s : Set ι, s.Countable ∧ ∀ x ∈ D, mulSupport x.val ⊆ s :=
  ⟨⋃ x ∈ D, mulSupport x.val, hD.biUnion fun x _ ↦ x.property,
    fun x hx ↦ subset_iUnion₂ (s := fun x (_ : x ∈ D) ↦ mulSupport x.val) x hx⟩

section Topology

variable [TopologicalSpace F]

/-- A sequence in the countable-support subgroup of a power of a compact group has a
cluster point. Truncating to a common support gives a compact set containing the sequence. -/
theorem countablyCompact_sigmaProduct (ι F : Type) [Group F] [TopologicalSpace F]
    [CompactSpace F] : CountablyCompactSpace (sigmaProduct ι F) := by
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ ↦ ?_)
  obtain ⟨s, hs, hx⟩ := common_support (countable_range x)
  let cut : (ι → F) → sigmaProduct ι F := fun f ↦
    ⟨s.mulIndicator f, hs.mono mulSupport_mulIndicator_subset⟩
  have hc : Continuous cut := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i ∈ s
    · simpa only [mulIndicator_of_mem hi] using (continuous_apply (A := fun _ : ι ↦ F) i)
    · simp only [mulIndicator_of_notMem hi]
      exact continuous_const
  have hmem : ∀ n, x n ∈ range cut := fun n ↦
    ⟨(x n).val, Subtype.ext (mulIndicator_eq_self.mpr (hx _ (mem_range_self n)))⟩
  obtain ⟨a, -, ha⟩ :=
    (isCompact_range hc).isCountablyCompact.seq_clusterPt x (Eventually.of_forall hmem)
  exact ⟨a, mem_univ _, ha⟩

/-- Countably many elements cannot be dense when the index set is uncountable. -/
theorem uncountable_weight (ι F : Type) [Uncountable ι] [Group F] [TopologicalSpace F]
    [T2Space F] [Nontrivial F] : ℵ₀ < topWeight (sigmaProduct ι F) := by
  by_contra! hw
  have : SecondCountableTopology (sigmaProduct ι F) :=
    CompactAbelian.topWeight_lt_aleph_one_iff.mp (Cardinal.lt_aleph_one_iff.mpr hw)
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (sigmaProduct ι F)
  obtain ⟨s, hs, hx⟩ := common_support hD
  obtain ⟨t, ht⟩ := exists_ne (1 : F)
  apply not_countable_univ (α := ι)
  apply hs.mono
  intro i _
  by_contra hi
  have he : Continuous (fun x : sigmaProduct ι F ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  have h : (diagonal (countable_singleton i) t).val i = 1 :=
    hd.denseRange_subtypeVal.induction_on (p := fun x ↦ x.val i = 1) _
      (isClosed_eq he continuous_const) (fun x ↦ by_contra fun hne ↦ hi (hx _ x.property hne))
  exact ht ((mulIndicator_of_mem (mem_singleton i) (fun _ ↦ t)).symm.trans h)

variable [Finite F] [DiscreteTopology F]

/-- Projecting a dense pseudocompact subspace onto countably many coordinates yields
the entire projection. Its image is pseudocompact in a second countable metrizable
space, hence compact and closed. -/
theorem exists_match {D : Set (sigmaProduct ι F)} (hd : Dense D) (hp : PseudocompactSpace D)
    {s : Set ι} (hs : s.Countable) (g : sigmaProduct ι F) :
    ∃ x ∈ D, ∀ i ∈ s, x.val i = g.val i := by
  have : Countable s := hs
  let p : sigmaProduct ι F → (s → F) := fun x i ↦ x.val i.val
  have pc : Continuous p := continuous_pi fun i ↦
    (continuous_apply i.val).comp continuous_subtypeVal
  let q : D → (s → F) := p ∘ Subtype.val
  have qc : Continuous q := pc.comp continuous_subtypeVal
  have : PseudocompactSpace (range q) :=
    PseudocompactSpace.of_surjective qc.rangeFactorization rangeFactorization_surjective
  have : CountablyCompactSpace (range q) :=
    countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace
  have hc : IsCompact (range q) := isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace
  have hg : p g ∈ range q :=
    hd.denseRange_subtypeVal.induction_on (p := fun x ↦ p x ∈ range q) g
      (hc.isClosed.preimage pc) (fun x ↦ mem_range_self x)
  obtain ⟨x, hx⟩ := hg
  exact ⟨x.val, x.property, fun i hi ↦ congrFun hx ⟨i, hi⟩⟩

end Topology

/-- Matching twice suffices to recover any commutator exactly. The coordinates for
the second match depend on the element obtained in the first match. -/
theorem commutator_mem [TopologicalSpace F] [Finite F] [DiscreteTopology F]
    {H : Subgroup (sigmaProduct ι F)} (hd : Dense (H : Set (sigmaProduct ι F)))
    (hp : PseudocompactSpace H) (a b : sigmaProduct ι F) : ⁅a, b⁆ ∈ H := by
  obtain ⟨x, hx, hxa⟩ := exists_match hd hp (s := mulSupport b.val) b.property a
  obtain ⟨y, hy, hyb⟩ := exists_match hd hp (s := mulSupport x.val) x.property b
  have he : ⁅x, y⁆ = ⁅a, b⁆ := by
    apply Subtype.ext
    funext i
    change ⁅x.val i, y.val i⁆ = ⁅a.val i, b.val i⁆
    calc
      _ = ⁅x.val i, b.val i⁆ := by
        by_cases h : x.val i = 1
        · simp [h]
        · rw [hyb i h]
      _ = _ := by
        by_cases h : b.val i = 1
        · simp [h]
        · rw [hxa i h]
  rw [← he, commutatorElement_def]
  exact H.mul_mem (H.mul_mem (H.mul_mem hx hy) (H.inv_mem hx)) (H.inv_mem hy)

/-- For perfect factors, a subgroup containing all commutators contains each copy
of the factor supported diagonally on a countable set. -/
theorem diagonal_mem (hF : commutator F = ⊤) {H : Subgroup (sigmaProduct ι F)}
    (hc : ∀ a b : sigmaProduct ι F, ⁅a, b⁆ ∈ H) {s : Set ι} (hs : s.Countable) (t : F) :
    diagonal hs t ∈ H := by
  have hle : commutator F ≤ H.comap (diagonal hs) := by
    rw [commutator_eq_closure, Subgroup.closure_le]
    intro c h
    obtain ⟨a, b, rfl⟩ := mem_commutatorSet_iff.mp h
    rw [SetLike.mem_coe, Subgroup.mem_comap, map_commutatorElement]
    exact hc _ _
  rw [hF] at hle
  exact hle (Subgroup.mem_top t)

/-- A function with only finitely many values is a product of finitely many diagonal
elements. At each step remove the coordinates having one specified nonidentity value. -/
theorem mem_of_diagonals {H : Subgroup (sigmaProduct ι F)}
    (hd : ∀ {s : Set ι} (hs : s.Countable) (t : F), diagonal hs t ∈ H)
    {T : Set F} (hT : T.Finite) (g : sigmaProduct ι F)
    (hg : ∀ i, g.val i ≠ 1 → g.val i ∈ T) : g ∈ H := by
  induction T, hT using Set.Finite.induction_on generalizing g with
  | empty =>
    have he : g = 1 := Subtype.ext (funext fun i ↦ not_not.mp (fun h ↦ hg i h))
    exact he.symm ▸ H.one_mem
  | @insert a T _ _ ih =>
    let s := {i | g.val i = a} ∩ mulSupport g.val
    have hs : s.Countable := (show (mulSupport g.val).Countable from g.property).mono
      inter_subset_right
    let d := diagonal hs a
    have hm : d⁻¹ * g ∈ H := by
      apply ih
      intro i hi
      change (s.mulIndicator (fun _ ↦ a) i)⁻¹ * g.val i ≠ 1 at hi
      change (s.mulIndicator (fun _ ↦ a) i)⁻¹ * g.val i ∈ T
      by_cases h : i ∈ s
      · have he : g.val i = a := h.1
        simp [mulIndicator_of_mem h, he] at hi
      · simp only [mulIndicator_of_notMem h, inv_one, one_mul] at hi ⊢
        exact (mem_insert_iff.mp (hg i hi)).resolve_left (fun he ↦ h ⟨he, hi⟩)
    simpa only [d, mul_inv_cancel_left] using H.mul_mem (hd hs a) hm

/-- The countable-support subgroup of any power of a finite discrete perfect group
has no proper dense pseudocompact subgroup. -/
theorem eq_univ_of_dense_pseudocompact [TopologicalSpace F] [Finite F] [DiscreteTopology F]
    (hF : commutator F = ⊤) {H : Subgroup (sigmaProduct ι F)}
    (hd : Dense (H : Set (sigmaProduct ι F))) (hp : PseudocompactSpace H) :
    (H : Set (sigmaProduct ι F)) = univ := by
  refine eq_univ_of_forall fun g ↦ ?_
  exact mem_of_diagonals (diagonal_mem hF (commutator_mem hd hp)) (finite_univ) g
    (fun _ _ ↦ mem_univ _)

/-- A negative answer to Comfort's Question 2B.1 (TBE-OP-0327), witnessed by the
countable-support subgroup of the power of the alternating group on five letters
indexed by the real numbers. -/
theorem not_comfortNonAbelianPseudocompactProperDenseSubgroup :
    ¬ TopologicalGroups.ComfortNonAbelianPseudocompactProperDenseSubgroup := by
  intro h
  let F := alternatingGroup (Fin 5)
  let : TopologicalSpace F := ⊥
  have : DiscreteTopology F := ⟨rfl⟩
  have : CountablyCompactSpace (sigmaProduct ℝ F) := countablyCompact_sigmaProduct ℝ F
  obtain ⟨H, hne, hd, hp⟩ := h (sigmaProduct ℝ F) inferInstance inferInstance inferInstance
    (uncountable_weight ℝ F)
  have hF : commutator F = ⊤ := commutator_alternatingGroup_eq_top (by simp)
  exact hne (eq_univ_of_dense_pseudocompact hF hd hp)

end TopologyByExample.OpenProblems.Solutions.TbeOp0327
