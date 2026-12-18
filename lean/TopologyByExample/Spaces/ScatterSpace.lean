/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterBase
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.Topology.Separation.PerfectlyNormal

/-!
# A perfectly normal scattered space with a clopen basis

The cofinality of the stage order exceeds the number of points. Thus each open
set already occurs at a bounded stage and receives both kinds of generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Scatter

/-- Open in the final topology. -/
def finalOpen (A : Set X) : Prop := ∃ ξ, Open ξ A

private theorem bound_stage {ι : Type} (hι : #ι ≤ 𝔠) (f : ι → Stage) :
    ∃ ξ : Stage, ∀ i, f i < ξ := by
  by_contra! hn
  have hc : IsCofinal (range f) := by
    intro ξ
    obtain ⟨i, hi⟩ := hn ξ
    exact ⟨_, mem_range_self i, hi⟩
  have hle := (Order.cof_le hc).trans (mk_range_le.trans hι)
  rw [Ordinal.cof_toType, (isRegular_succ aleph0_le_continuum).cof_ord] at hle
  exact (Order.lt_succ 𝔠).not_ge hle

theorem stage_gt (ξ : Stage) : ∃ η, ξ < η := by
  obtain ⟨η, hη⟩ := bound_stage ((mk_le_aleph0 (α := ℕ)).trans aleph0_le_continuum) (fun _ ↦ ξ)
  exact ⟨η, hη 0⟩

theorem Open.raise {ξ η : Stage} {A : Set X} (ha : Open ξ A) (hξη : ξ ≤ η) :
    Open η A := by
  induction ha with
  | base _ U ho => exact .base η U ho
  | gen i hi ha U ho _ => exact .gen i (hi.trans_le hξη) ha U ho
  | inter _ _ h k => exact .inter (h hξη) (k hξη)
  | sUnion _ ih => exact .sUnion fun U hU ↦ ih U hU hξη

theorem finalOpen_univ : finalOpen univ := by
  obtain ⟨ξ, _⟩ := bound_stage ((mk_le_aleph0 (α := Empty)).trans aleph0_le_continuum)
    (Empty.elim : Empty → Stage)
  exact ⟨ξ, .base ξ univ isOpen_univ⟩

theorem finalOpen_sUnion (S : Set (Set X)) (hS : ∀ A ∈ S, finalOpen A) :
    finalOpen (⋃₀ S) := by
  have hex (x : ↥(⋃₀ S)) : ∃ A : Set X, A ∈ S ∧ x.val ∈ A := x.property
  choose a ha hx using hex
  choose f hf using fun x ↦ hS (a x) (ha x)
  obtain ⟨ξ, hξ⟩ := bound_stage ((mk_set_le _).trans mk_X_le) f
  have he : ⋃₀ S = ⋃₀ range a := by
    ext x
    exact ⟨fun h ↦ mem_sUnion_of_mem (hx ⟨x, h⟩) (mem_range_self _), fun h ↦
      sUnion_mono (range_subset_iff.mpr ha) h⟩
  rw [he]
  refine ⟨ξ, .sUnion ?_⟩
  rintro _ ⟨x, rfl⟩
  exact (hf x).raise (hξ x).le

/-- Points carrying the final topology rather than the product topology. -/
def Space := X

instance : TopologicalSpace Space where
  IsOpen := finalOpen
  isOpen_univ := finalOpen_univ
  isOpen_inter _ _ := by
    rintro ⟨ξ, hξ⟩ ⟨η, hη⟩
    exact ⟨max ξ η, .inter (hξ.raise (le_max_left _ _)) (hη.raise (le_max_right _ _))⟩
  isOpen_sUnion := finalOpen_sUnion

theorem continuous_h : Continuous (fun x : Space ↦ h x) := by
  obtain ⟨ξ, _⟩ := finalOpen_univ
  exact continuous_def.mpr fun U hU ↦ ⟨ξ, .base ξ U hU⟩

theorem continuous_test (i : Tag) (hi : Valid i) : Continuous (fun x : Space ↦ test i x) := by
  obtain ⟨η, hη⟩ := stage_gt i.stage
  exact continuous_def.mpr fun U hU ↦ ⟨η, .gen i hη hi U hU⟩

private theorem small_clopen {U : Set Space} (hu : IsOpen U) (x : Space) (hx : x ∈ U) :
    ∃ C : Set Space, IsClopen C ∧ x ∈ C ∧ C ⊆ U ∧ ∀ y ∈ C, y = x ∨ r y < r x := by
  classical
  obtain ⟨ξ, hξ⟩ := hu
  let i : Tag := ⟨ξ, U, some x⟩
  let C : Set Space := {y | y ∈ U ∧ (y = x ∨ r y < r x ∧ (read y i).1 = true)}
  have hc := continuous_test i hξ
  have e1 : C = (fun x : Space ↦ test i x) ⁻¹' {1} := by
    ext y
    simp only [C, mem_ofPred, mem_preimage, mem_singleton_iff, test, i]
    split <;> simp only [iff_true, zero_ne_one, iff_false] <;> assumption
  have e0 : C = (fun x : Space ↦ test i x) ⁻¹' {0}ᶜ := by
    ext y
    simp only [C, mem_ofPred, mem_preimage, mem_singleton_iff, mem_compl_iff, test, i]
    split <;>
      simp only [one_ne_zero, not_false_eq_true, iff_true, not_true_eq_false, iff_false] <;>
      assumption
  refine ⟨C, ⟨e1 ▸ ?_, e0 ▸ ?_⟩, ⟨hx, .inl rfl⟩, fun _ hy ↦ hy.1, ?_⟩
  · exact isClosed_singleton.preimage hc
  · exact isClosed_singleton.isOpen_compl.preimage hc
  · exact fun y hy ↦ hy.2.imp_right And.left

instance : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.2
  intro S hS
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := wellFounded_lt.has_min _ (hS.image (r : Space → Rank))
  obtain ⟨C, hc, he, _, hs⟩ := small_clopen isOpen_univ x (mem_univ _)
  exact ⟨x, hx, C, hc.isOpen.mem_nhds he, fun y hy ↦
    (hs y hy.1).resolve_right (hm _ ⟨y, hy.2, rfl⟩)⟩

instance : ZeroDimensionalSpace Space := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hC ↦ IsClopen.isOpen hC) fun x U hx hU ↦ ?_
  obtain ⟨C, hc, he, hs, _⟩ := small_clopen hU x hx
  exact ⟨C, hc, he, hs⟩

private theorem test_zero {i : Tag} (hi : i.center = none) (x : X) :
    test i x = 0 ↔ x ∉ i.input := by
  classical
  simp only [test, hi]
  split_ifs <;> simp_all

instance : PerfectlyNormalSpace Space := by
  classical
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.2 fun F hF ↦ ?_
  obtain ⟨ξ, hξ⟩ := hF.isOpen_compl
  let i : Tag := ⟨ξ, Fᶜ, none⟩
  let f : C(Space, ℝ) := ⟨fun x ↦ min |test i x| 1, (continuous_test i hξ).abs.min continuous_const⟩
  refine ⟨f, ?_, fun x ↦ ⟨le_min (abs_nonneg _) zero_le_one, min_le_right _ _⟩⟩
  ext x
  change x ∈ F ↔ min |test i x| 1 = 0
  by_cases hx : x ∈ F
  · have hz : test i x = 0 := (test_zero (i := i) rfl x).mpr fun h ↦ h hx
    simp [hx, hz]
  · have hn : test i x ≠ 0 := fun hz ↦ (test_zero (i := i) rfl x).mp hz hx
    exact iff_of_false hx (ne_of_gt (lt_min (abs_pos.mpr hn) zero_lt_one))

end TopologyByExample.Scatter
