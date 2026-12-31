/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactBasic
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Scheduling countably supported graph corrections

Code a matrix by its first coordinates and its errors from the graph in the
second coordinates. The errors have bounded support. Under CH each such code
can be scheduled above any countable set of stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)


open Cardinal hiding univ

/-- The second factor of the graph. -/
abbrev Y := OmegaOne → F

/-- The ambient product for the graph. -/
abbrev Ambient := K × Y

/-- First coordinates and corrections to character values. -/
abbrev Matrix := D → Ambient

/-- The family of characters defining the graph. -/
abbrev Family := OmegaOne → Char

/-- At each entry only countably many errors are allowed. -/
def Supported (a : Matrix) : Prop := ∀ i, {β | (a i).2 β ≠ 0}.Countable

/-- All supported tasks appear above every prescribed countable set of stages
and above the support of the errors in the task. -/
def Book (b : OmegaOne → Matrix) : Prop :=
  ∀ a, Supported a → ∀ S : Set OmegaOne, S.Countable →
    ∃ α, b α = a ∧ (∀ β ∈ S, β < α) ∧ ∀ i, ∀ β ≥ α, (a i).2 β = 0

theorem book (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ b, Book b := by
  classical
  let Code := OmegaOne × (D → K) × (D → ℕ → F)
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  have hc : #(Code × OmegaOne) ≤ #OmegaOne := by
    simp [Code, K, D, F, hΩ, mk_prod, ZMod.card, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := hc
  let d : OmegaOne → Code × OmegaOne := invFun e
  have hd : Surjective d := invFun_surjective e.injective
  have hj (γ : OmegaOne) : ∃ j : Iio γ → ℕ, Injective j := by
    have := (OmegaOne.countable_Iio γ).to_subtype
    exact exists_injective_nat _
  choose j hinj using hj
  let view (c : Code) (i : D) : Ambient :=
    (c.2.1 i, fun ν ↦ if h : ν < c.1 then c.2.2 i (j c.1 ⟨ν, h⟩) else 0)
  refine ⟨fun α ↦ view (d α).1, fun a ha S hs ↦ ?_⟩
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (hs.union (countable_iUnion ha))
  obtain ⟨γ, hg⟩ := exists_gt β
  let c : Code := (γ, fun i ↦ (a i).1, fun i ↦ Function.extend (j γ)
    (fun ν ↦ (a i).2 ν.val) 0)
  obtain ⟨η, hη⟩ := OmegaOne.bddAbove_of_countable
    ((OmegaOne.countable_Iic γ).image (Prod.snd ∘ d))
  obtain ⟨δ, hδ⟩ := exists_gt η
  obtain ⟨α, hα⟩ := hd (c, δ)
  have hγα : γ < α := lt_of_not_ge fun h ↦
    hδ.not_ge (hη ⟨α, h, congrArg Prod.snd hα⟩)
  have h0 (i : D) {ν : OmegaOne} (h : γ ≤ ν) : (a i).2 ν = 0 :=
    not_ne_iff.mp fun h' ↦ (hg.trans_le h).not_ge (hb (.inr (mem_iUnion.mpr ⟨i, h'⟩)))
  refine ⟨α, ?_, fun _ h ↦ (hb (.inl h)).trans_lt (hg.trans hγα),
    fun i _ h ↦ h0 i (hγα.le.trans h)⟩
  dsimp only
  rw [hα]
  funext i
  refine Prod.ext rfl (funext fun ν ↦ ?_)
  change (if h : ν < γ then c.2.2 i (j γ ⟨ν, h⟩) else 0) = (a i).2 ν
  split
  next h => exact (hinj γ).extend_apply (fun ν ↦ (a i).2 ν.val) 0 ⟨ν, h⟩
  exact (h0 i (le_of_not_gt (by assumption))).symm

/-- The visible coordinates at a countable stage. -/
abbrev Visible (α : OmegaOne) := K × (Iio α → F)

/-- Interpret a correction vector on the coordinates already available. -/
def view {α : OmegaOne} (c : Iio α → Char) (p : Ambient) : Visible α :=
  (p.1, fun i ↦ c i p.1 + p.2 i.val)

end TopologyByExample.Alpha.CompactRamsey
