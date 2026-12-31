/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MatrixGroup
public import Mathlib.Analysis.Normed.Group.AddCircle
import all TopologyByExample.Theorems.MatrixGroup

/-!
# Connected paired rows with full countable projections

Use the symmetric real matrix, coding two real entries in each
real number. The paired rows still realize all countable patterns
and hence form a connected set before passing to the circle. The
symmetry lets the columns in the second factor test arbitrary
countable sets of generators.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.Alpha.Torus

/-- The continuum-sized row and column index set. -/
abbrev I := MatrixGroup.Index
/-- The additive circle used in each coordinate. -/
abbrev T := UnitAddCircle
/-- The full product of circles. -/
abbrev K := I → T
/-- The product of the translation and testing components. -/
abbrev Pair := K × K

/-- The fixed index set has size continuum. -/
theorem card : #I = 𝔠 := by
  apply le_antisymm MatrixGroup.card_index
  rw [← mk_real]
  exact ⟨⟨fun x ↦ (Classical.arbitrary OmegaOne, x), fun _ _ h ↦ (Prod.mk.inj h).2⟩⟩

/-- The two components realize arbitrary joint countable restrictions. -/
def Full (S : Set Pair) : Prop :=
  ∀ J : Set I, J.Countable → ∀ x : Pair, ∃ y ∈ S, EqOn y.1 x.1 J ∧ EqOn y.2 x.2 J

/-- A family of paired rows with symmetry in the testing component. -/
structure Matrix where
  /-- Rows indexed by the same set as the columns. -/
  row : I → Pair
  full : Full (range row)
  symm : ∀ i j, (row i).2 j = (row j).2 i
  connected : IsPreconnected (range row)

private theorem sep : SeparableSpace (I ⊕ I → ℝ) := by
  have h : #(I ⊕ I) ≤ #(ℕ → Bool) := by
    simp only [mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0, mk_sum, card]
    exact (add_eq_self aleph0_le_continuum).le
  obtain ⟨e⟩ := h
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

private def project (x : I ⊕ I → ℝ) : Pair :=
  (fun i ↦ (x (.inl i) : T), fun i ↦ (x (.inr i) : T))

private theorem continuous_project : Continuous project :=
  (continuous_pi fun i ↦ (AddCircle.continuous_mk' (1 : ℝ)).comp
    (continuous_apply (Sum.inl i))).prodMk
    (continuous_pi fun i ↦ (AddCircle.continuous_mk' (1 : ℝ)).comp
      (continuous_apply (Sum.inr i)))

private theorem surjective_project : Surjective project := by
  intro x
  have he (t : T) : ∃ r : ℝ, (r : T) = t := QuotientAddGroup.mk_surjective t
  choose f hf using he
  exact ⟨Sum.elim (f ∘ x.1) (f ∘ x.2), Prod.ext (funext fun i ↦ hf _) (funext fun i ↦ hf _)⟩

/-- Construct the paired rows in ZFC. -/
theorem matrix : Nonempty Matrix := by
  classical
  obtain ⟨a, ha, hA⟩ := MatrixGroup.matrix
  have he : #ℝ = #(ℝ × ℝ) := by
    rw [mk_prod, mk_real, lift_id, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let b (i : I) : I ⊕ I → ℝ := Sum.elim (fun j ↦ (e (a i j)).1) (fun j ↦ (e (a i j)).2)
  have hb : MatrixGroup.Full (range b) := by
    intro J hJ x
    let D := Sum.inl ⁻¹' J ∪ Sum.inr ⁻¹' J
    have hc : D.Countable :=
      (hJ.preimage Sum.inl_injective).union (hJ.preimage Sum.inr_injective)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hA D hc fun j ↦ e.symm (x (.inl j), x (.inr j))
    refine ⟨_, mem_range_self i, ?_⟩
    rintro (j | j) hj
    · change (e (a i j)).1 = _
      rw [hi (show j ∈ D from .inl hj), e.apply_symm_apply]
    change (e (a i j)).2 = _
    rw [hi (show j ∈ D from .inr hj), e.apply_symm_apply]
  refine ⟨project ∘ b, ?_, ?_, ?_⟩
  · intro J hJ x
    obtain ⟨u, rfl⟩ := surjective_project x
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hb _
      ((hJ.image Sum.inl).union (hJ.image Sum.inr)) u
    exact ⟨_, mem_range_self i,
      fun j hj ↦ congrArg (fun r : ℝ ↦ (r : T)) (hi (.inl (mem_image_of_mem _ hj))),
      fun j hj ↦ congrArg (fun r : ℝ ↦ (r : T)) (hi (.inr (mem_image_of_mem _ hj)))⟩
  · intro i j
    change ((e (a i j)).2 : T) = ((e (a j i)).2 : T)
    rw [ha i j]
  have := sep
  rw [range_comp]
  exact hb.preconnected.image _ continuous_project.continuousOn

end TopologyByExample.Alpha.Torus
