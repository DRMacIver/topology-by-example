/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Reduction
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Fiber

/-!
# Weak infinite-dimensionality and binary covers

In a normal paracompact space, weak infinite-dimensionality is equivalent to the existence of
disjoint selections for sequences of binary open covers. The closed-map selection theorem then
gives a weak infinite-dimensionality theorem for metrizable domains above a C-space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Weak infinite-dimensionality supplies a disjoint selection for any sequence of binary
open covers. -/
theorem binary_screens_of_weak (h : IsWeaklyInfiniteDimensional X)
    {U : ℕ → Bool → Set X} (hu : Rows U) : Screens U := by
  obtain ⟨A, B, hsep, hc⟩ := h (fun n ↦ (U n true)ᶜ) (fun n ↦ (U n false)ᶜ) (fun n ↦ by
    refine ⟨((hu n).1 true).isClosed_compl, ((hu n).1 false).isClosed_compl,
      Set.disjoint_left.mpr fun x ha hb ↦ ?_⟩
    obtain ⟨b, hxb⟩ := (hu n).2 x
    cases b
    · exact hb hxb
    · exact ha hxb)
  let V (n : ℕ) (b : Bool) := if b then B n else A n
  refine ⟨V, fun n b ↦ ?_, fun n i j hij ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨ha, hb, hd, hta, hfb⟩ := hsep n
    cases b
    · exact ⟨ha, disjoint_compl_right_iff_subset.mp (hd.mono_right hfb)⟩
    · exact ⟨hb, disjoint_compl_right_iff_subset.mp (hd.symm.mono_right hta)⟩
  · cases i <;> cases j
    · exact (hij rfl).elim
    · exact (hsep n).2.2.1
    · exact (hsep n).2.2.1.symm
    · exact (hij rfl).elim
  · by_contra! hx
    apply Set.eq_empty_iff_forall_notMem.mp hc x
    exact mem_iInter.mpr fun n h' ↦ h'.elim (hx n false) (hx n true)

/-- Shrinking a selected cover produces partitions for the corresponding closed pairs. -/
theorem weak_of_binary_screens [NormalSpace X] [ParacompactSpace X]
    (h : ∀ U : ℕ → Bool → Set X, Rows U → Screens U) : IsWeaklyInfiniteDimensional X := by
  intro A B hab
  let U (n : ℕ) (b : Bool) := if b then (A n)ᶜ else (B n)ᶜ
  have hu : Rows U := by
    intro n
    obtain ⟨ha, hb, hd⟩ := hab n
    constructor
    · rintro (_ | _)
      · exact hb.isOpen_compl
      · exact ha.isOpen_compl
    · intro x
      by_cases hx : x ∈ A n
      · exact ⟨false, Set.disjoint_left.mp hd hx⟩
      · exact ⟨true, hx⟩
  obtain ⟨V, hv, hd, hc⟩ := h U hu
  let W (p : ℕ × Bool) := V p.1 p.2
  have hfull : ⋃ p, W p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, b, hb⟩ := hc x
    exact mem_iUnion.mpr ⟨(n, b), hb⟩
  obtain ⟨R, hro, hrU, hrf, hrv⟩ := precise_refinement W (fun p ↦ (hv p.1 p.2).1) hfull
  obtain ⟨C, hcU, hcl, hcr⟩ := exists_iUnion_eq_closed_subset hro hrf.point_finite hrU
  have hcv (n : ℕ) (b : Bool) : C (n, b) ⊆ V n b := (hcr _).trans (hrv _)
  have sep (n : ℕ) : ∃ S T : Set X, IsOpen S ∧ IsOpen T ∧ Disjoint S T ∧
      A n ∪ C (n, false) ⊆ S ∧ B n ∪ C (n, true) ⊆ T := by
    obtain ⟨ha, hb, hd'⟩ := hab n
    have hdis : Disjoint (A n ∪ C (n, false)) (B n ∪ C (n, true)) := by
      rw [Set.disjoint_union_left, Set.disjoint_union_right, Set.disjoint_union_right]
      refine ⟨⟨hd', ?_⟩, ?_, ?_⟩
      · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n true).2 (hcv n true hy) hx
      · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n false).2 (hcv n false hx) hy
      · exact (hd n (show false ≠ true by decide)).mono (hcv n false) (hcv n true)
    obtain ⟨S, T, hs, ht, hsa, htb, hst⟩ :=
      normal_separation (ha.union (hcl _)) (hb.union (hcl _)) hdis
    exact ⟨S, T, hs, ht, hst, hsa, htb⟩
  choose S T hs ht hst hsa htb using sep
  refine ⟨S, T, fun n ↦ ⟨hs n, ht n, hst n, subset_union_left.trans (hsa n),
    subset_union_left.trans (htb n)⟩, Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨⟨n, b⟩, hb⟩ := mem_iUnion.mp (hcU.symm ▸ mem_univ x : x ∈ ⋃ p, C p)
  apply mem_iInter.mp hx n
  cases b
  · exact Or.inl (hsa n (Or.inr hb))
  · exact Or.inr (htb n (Or.inr hb))

/-- Weak infinite-dimensionality is equivalent to screening all binary open covers. -/
theorem weak_iff_binary_screens [MetrizableSpace X] :
    IsWeaklyInfiniteDimensional X ↔ ∀ U : ℕ → Bool → Set X, Rows U → Screens U := by
  have : ParacompactSpace X := TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
  exact ⟨fun h _ ↦ binary_screens_of_weak h, weak_of_binary_screens⟩

/-- A closed continuous map from a metrizable space to a C-space has a weakly
infinite-dimensional domain if all of its fibers are weakly infinite-dimensional. -/
theorem weak_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y)
    (hs : ∀ y : Y, IsWeaklyInfiniteDimensional ↥(f ⁻¹' {y})) :
    IsWeaklyInfiniteDimensional X := by
  apply weak_iff_binary_screens.mpr
  intro U hu
  refine screens_of_closed_map hf hcl hy hu fun r y ↦ binary_screens_of_weak (hs y) fun n ↦ ?_
  exact ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩

/-- TBE-OP-0091 implies TBE-OP-0253 by giving the base space property C. -/
theorem tbe_op_0091_implies_0253 (h : WeaklyInfiniteDimCompactMetricIsCSpace) :
    RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  intro X Y _ _ f hcX hmX hcY hmY hf hy hs
  exact weak_of_closed_map hf hf.isClosedMap (h Y hcY hmY hy) hs

/-- TBE-OP-0515 implies its compact metrizable specialization, TBE-OP-0091. -/
theorem tbe_op_0515_implies_0091 (h : WeaklyInfiniteDimMetrizableIsCSpace) :
    WeaklyInfiniteDimCompactMetricIsCSpace :=
  fun X _ _ hm hw ↦ h X hm hw

private theorem propertyC_of_single_point (x : X) (h : ∀ y : X, y = x) : IsCSpace X := by
  intro U hU
  obtain ⟨O, hOU, hxO⟩ := mem_sUnion.mp ((hU 0).2.symm ▸ mem_univ x : x ∈ ⋃₀ U 0)
  let V (n : ℕ) : Set (Set X) := if n = 0 then {O} else ∅
  refine ⟨V, fun n ↦ ?_, eq_univ_of_forall fun y ↦ ?_⟩
  · by_cases hn : n = 0
    · subst n
      change (∀ v ∈ V 0, IsOpen v ∧ ∃ u ∈ U 0, v ⊆ u) ∧ (V 0).PairwiseDisjoint id
      rw [show V 0 = {O} by simp [V]]
      refine ⟨?_, subsingleton_singleton.pairwise _⟩
      intro v hv
      have he : v = O := mem_singleton_iff.mp hv
      subst v
      exact ⟨(hU 0).1 O hOU, O, hOU, Subset.rfl⟩
    · simp [V, hn]
  · have hyO : y ∈ O := h y ▸ hxO
    exact mem_iUnion.mpr ⟨0, mem_sUnion.mpr ⟨O, by simp [V], hyO⟩⟩

/-- TBE-OP-0515 is equivalent to the closed-map statement with weakly
infinite-dimensional metrizable base and C-space fibers. -/
theorem tbe_op_0515_iff_closed_map :
    WeaklyInfiniteDimMetrizableIsCSpace ↔
      ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
        MetrizableSpace X → MetrizableSpace Y → Continuous f → IsClosedMap f →
        IsWeaklyInfiniteDimensional Y → (∀ y : Y, IsCSpace ↥(f ⁻¹' {y})) → IsCSpace X := by
  constructor
  · intro h X Y _ _ f hmX hmY hf hc hy hs
    exact propertyC_of_closed_map hf hc (h Y hmY hy) hs
  · intro h X _ hm hw
    refine h X X id hm hm continuous_id (fun S hS ↦ by simpa using hS) hw fun y ↦ ?_
    exact propertyC_of_single_point ⟨y, rfl⟩
      (fun x ↦ Subtype.ext (mem_singleton_iff.mp x.property))

end TopologyByExample.OpenProblems.CoverTests
