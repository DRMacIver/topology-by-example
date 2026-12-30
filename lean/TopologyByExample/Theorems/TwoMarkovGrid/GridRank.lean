/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoMarkovGrid.GridPSpace
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.DenseSets

/-!
# The second derivative of a 2-Markov Menger P-space

Around a given point remove a maximal family of disjoint
uncountable clopen sets missing it. The grid obstruction forces
this family to be countable. The remaining clopen neighbourhood
contains no other non-isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PSpace

open CoverGames

variable {X : Type*} [TopologicalSpace X] [PSpace X] [T2Space X]

/-- Every point has a clopen neighbourhood on which all other
points are isolated. -/
theorem clopen_isolation (hw : Wins .point .fin .two X) (x : X) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ U, y ≠ x → IsOpen ({y} : Set X) := by
  have : LindelofSpace X := menger_lindelof hw.history.selection
  have : RegularSpace X := regularSpace_of_lindelofSpace
  let good := {V : Set X | IsClopen V ∧ x ∉ V ∧ ¬ V.Countable}
  obtain ⟨S,⟨hs,hd⟩,hmax⟩ := zorn_subset
      {S : Set (Set X) | S ⊆ good ∧ S.PairwiseDisjoint id} fun c hc ht ↦ by
    refine ⟨⋃₀ c,⟨sUnion_subset fun _ hh ↦ (hc hh).1,?_⟩,fun _ hh ↦ subset_sUnion_of_mem hh⟩
    intro A ha B hb hn
    obtain ⟨s,hc',has⟩ := mem_sUnion.mp ha
    obtain ⟨t,hc'',hbt⟩ := mem_sUnion.mp hb
    rcases ht.total hc' hc'' with h | h
    · exact (hc hc'').2 (h has) hbt hn
    exact (hc hc').2 has (h hbt) hn
  have hcount : S.Countable := countable_coe_iff.mp (countable_large_closed hw
    (fun V : S ↦ V.val) (fun V ↦ (hs V.property).1.1)
    (fun V ↦ (hs V.property).2.2) (fun V W hn ↦
      hd V.property W.property (fun he ↦ hn (Subtype.ext he))))
  let U := (⋃₀ S)ᶜ
  have ho : IsOpen U := by
    rw [show U = ⋂ V ∈ S, Vᶜ by simp [U, sUnion_eq_biUnion, compl_iUnion]]
    exact isOpen_of_isGδ _ (IsGδ.biInter_of_isOpen hcount fun _ hv ↦
      (hs hv).1.1.isOpen_compl)
  have hc : IsClosed U := (isOpen_sUnion fun _ hv ↦ (hs hv).1.2).isClosed_compl
  have hx : x ∈ U := fun ⟨V,hv,hm⟩ ↦ (hs hv).2.1 hm
  refine ⟨U,⟨hc,ho⟩,hx,fun y hy hn ↦ ?_⟩
  obtain ⟨V,hv,hy',hsub⟩ := exists_isClopen_subset
    ((ho.sdiff isClosed_singleton).mem_nhds (show y ∈ U \ {x} from ⟨hy,hn⟩))
  by_cases hv' : V.Countable
  · have he : V \ (V \ {y}) = {y} := by
      rw [sdiff_sdiff_right_self,inter_eq_self_of_subset_right (singleton_subset_iff.mpr hy')]
    exact he ▸ hv.2.sdiff (isClosed_of_countable (hv'.mono sdiff_subset))
  have hadd : insert V S ⊆ good ∧ (insert V S).PairwiseDisjoint id := by
    refine ⟨insert_subset ⟨hv,fun hh ↦ (hsub hh).2 rfl,hv'⟩ hs,?_⟩
    rw [pairwiseDisjoint_insert]
    exact ⟨hd,fun W hw' _ ↦ disjoint_left.mpr fun _ h₁ h₂ ↦
      (hsub h₁).1 (mem_sUnion.mpr ⟨W,hw',h₂⟩)⟩
  exact (hy (mem_sUnion.mpr ⟨V,hmax hadd (subset_insert _ _) (mem_insert _ _),hy'⟩)).elim

/-- Only countably many points can be non-isolated. -/
theorem countable_nonisolated (hw : Wins .point .fin .two X) :
    {x : X | ¬ IsOpen ({x} : Set X)}.Countable := by
  have : LindelofSpace X := menger_lindelof hw.history.selection
  choose U ho hx hh using clopen_isolation hw
  obtain ⟨C,hc,hcov⟩ := isLindelof_univ.elim_countable_subcover U
    (fun x ↦ (ho x).2) fun x _ ↦ mem_iUnion.mpr ⟨x,hx x⟩
  refine hc.mono fun x hn ↦ ?_
  obtain ⟨y,hy,hm⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact (show x = y from by_contra fun he ↦ hn (hh y x hm he)).symm ▸ hy

/-- Every dense set is open. -/
theorem submaximal_of_two (hw : Wins .point .fin .two X) : SubmaximalSpace X := by
  intro A ha
  refine isClosed_compl_iff.mp (isClosed_of_countable
    ((countable_nonisolated hw).mono ?_))
  intro x hx ho
  obtain ⟨y,he,hy⟩ := mem_closure_iff.mp (ha x) _ ho (mem_singleton x)
  exact hx (mem_singleton_iff.mp he ▸ hy)

/-- The second Cantor–Bendixson derivative is empty. -/
theorem second_derivative_empty (hw : Wins .point .fin .two X) :
    cbDerivedSetIter 2 (univ : Set X) = ∅ := by
  have hc : (cbDerivedSet (univ : Set X)).Countable := by
    refine (countable_nonisolated hw).mono ?_
    intro x hx ho
    obtain ⟨y,he,-,hn⟩ := mem_closure_iff.mp hx.2 _ ho (mem_singleton x)
    exact hn he
  change cbDerivedSet (cbDerivedSet (univ : Set X)) = ∅
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  exact (closure_minimal Subset.rfl (isClosed_of_countable (hc.mono sdiff_subset)) hx.2).2 rfl

/-- In particular every Hausdorff 2-Markov Menger P-space has
finite Cantor–Bendixson rank. -/
theorem finite_rank (hw : Wins .point .fin .two X) : FiniteCantorBendixsonRankSpace X :=
  ⟨2,second_derivative_empty hw⟩

end TopologyByExample.PSpace
