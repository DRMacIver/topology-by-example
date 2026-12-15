/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneTrace
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The countably incomplete uniform ultrafilter on ω₁ × ℕ

The horizontal layers are closed discrete subspaces. Tails separate points
by countably many open sets, while closure still requires uncountably
many witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterOmegaOne

/-- Basis cardinality of the chosen countably incomplete uniform ultrafilter. -/
def uniformCharacter := ultraCharacter ultra

theorem uniform_size : #UniformUltrafilterOmegaOne = ℵ₁ := by
  change #(OmegaOne × ℕ) = ℵ₁
  rw [mk_prod, lift_id, lift_id, mk_omegaOne, mk_nat, mul_aleph0_eq aleph0_lt_aleph_one.le]

theorem aleph_two_le_uniformCharacter : aleph 2 ≤ uniformCharacter := by
  have h : Infinite UniformUltrafilterOmegaOne := aleph0_le_mk_iff.mp
    (aleph0_lt_aleph_one.le.trans_eq uniform_size.symm)
  rw [← one_add_one_eq_two, ← succ_aleph, Order.succ_le_iff, ← uniform_size]
  apply mk_lt_ultraCharacter
  intro A hA
  rw [uniform_size, aleph_one_le_iff]
  exact lt_of_not_ge fun h ↦ notMem_ultra_of_countable (le_aleph0_iff_set_countable.mp h) hA

theorem uniformCharacter_le_powerOne : uniformCharacter ≤ 2 ^ ℵ₁ := by
  rw [← uniform_size]
  exact ultraCharacter_le _

theorem uniform_piCharacter : uniformCharacter ≤ piCharacter UniformUltrafilterOmegaOne := by
  have hp : (ultra : Filter UniformUltrafilterOmegaOne) ≤ cofinite :=
    fun _ hm ↦ mem_ultra_of_countable_compl (mem_cofinite.mp hm).countable
  apply ultraCharacter_le_piCharacter_of_trace hp Function.injective_id
  · intro A hA
    rw [image_id]
    exact isOpen_iff.mpr (Or.inl hA)
  exact fun _ ho hn _ ↦ mem_ultra_of_isOpen ho hn

theorem uniform_character : character UniformUltrafilterOmegaOne ≤ uniformCharacter := by
  have h : ℵ₀ ≤ uniformCharacter :=
    (aleph0_le_aleph _).trans aleph_two_le_uniformCharacter
  rw [character_le_iff h]
  intro x
  refine local_base_of_trace (p := ultra) (ι := id) le_rfl
    (fun _ ho hx ↦ mem_ultra_of_isOpen ho ⟨x, hx⟩) ?_
  intro A ha
  rw [image_id]
  exact isOpen_iff.mpr (Or.inl (mem_of_superset ha (subset_insert _ _)))

theorem uniform_extent : ℵ₁ ≤ extent UniformUltrafilterOmegaOne := by
  let g : OmegaOne → UniformUltrafilterOmegaOne := fun a ↦ (a, 0)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst h
  have hm : (range g)ᶜ ∈ ultra := by
    refine mem_of_superset (tail_mem_ultra 1) ?_
    rintro _ h ⟨a, rfl⟩
    exact Nat.not_succ_le_zero 0 h
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  have ho : IsOpen (range g)ᶜ := isOpen_iff.mpr (Or.inl hm)
  apply mk_le_extent (isOpen_compl_iff.mp ho)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x (range g)ᶜ, isOpen_iff.mpr (Or.inl (mem_of_superset hm (subset_insert _ _))),
      Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

theorem uniform_tightness : ℵ₁ ≤ tightness UniformUltrafilterOmegaOne := by
  rw [aleph_one_le_iff]
  by_contra! h
  obtain ⟨x⟩ := (inferInstance : Nonempty UniformUltrafilterOmegaOne)
  have hm : {x}ᶜ ∈ ultra := mem_ultra_of_countable_compl (by simp)
  have hx : x ∈ closure ({x}ᶜ : Set UniformUltrafilterOmegaOne) := by
    rw [mem_closure_iff]
    intro U ho hx
    exact Ultrafilter.nonempty_of_mem (inter_mem (mem_ultra_of_isOpen ho ⟨x, hx⟩) hm)
  obtain ⟨A, hs, hc, hA⟩ := (tightness_le_iff le_rfl).mp h _ _ hx
  have hcl : IsClosed A := isOpen_compl_iff.mp (isOpen_iff.mpr (Or.inl
    (mem_ultra_of_countable_compl (by simpa using le_aleph0_iff_set_countable.mp hc))))
  exact hs (hcl.closure_eq ▸ hA : x ∈ A) rfl

theorem uniform_pseudocharacter : pseudocharacter UniformUltrafilterOmegaOne = ℵ₀ := by
  refine le_antisymm ((pseudocharacter_le_iff le_rfl).mpr ?_) (aleph0_le_pseudocharacter _)
  intro x
  let V := fun n : ℕ ↦ insert x {y : UniformUltrafilterOmegaOne | n ≤ y.2}
  refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_iff.mpr (Or.inl (mem_of_superset (tail_mem_ultra n) (subset_insert _ _)))
  rw [sInter_range]
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
    (mem_iInter.mpr fun n ↦ mem_insert _ _))
  exact (mem_iInter.mp hy (y.2 + 1)).resolve_right (Nat.not_succ_le_self _)

assert_standard_axioms aleph_two_le_uniformCharacter
assert_standard_axioms uniformCharacter_le_powerOne
assert_standard_axioms uniform_piCharacter
assert_standard_axioms uniform_tightness

end TopologyByExample.Cardinals.Standard
