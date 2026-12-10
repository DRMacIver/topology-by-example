/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4406.Necessary
public import TopologyByExample.Spaces.OmegaOne

/-!
# Countable-support boxes indexed by the first uncountable cardinal

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4406

open ArhangelskiiTkachenkoGroups1

/-- The common size of the coordinate set and the family of boxes. -/
abbrev Index := (ℵ₁ : Cardinal.{0}).out

private theorem omega_size : #OmegaOne = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- Under pointwise domination by ℵ₁ functions, the Σ-product is covered by ℵ₁
coordinatewise bounded boxes, each with countable support. -/
theorem boxes {I : Type} (size : #I = ℵ₁) (h : SmallDom) :
    ∃ b : Index → I → ℕ, (∀ j, {i | b j i ≠ 0}.Countable) ∧
      ∀ x : SigmaProduct I ℝ 0, ∃ j, ∀ i, |x.val i| ≤ b j i := by
  classical
  obtain ⟨d, hd⟩ := h
  let e := (Cardinal.eq.mp (size.trans omega_size.symm)).some
  have hcard : #Index = #(OmegaOne × Index) := by
    simp only [mk_prod, lift_id, omega_size, Index, mk_out, mul_eq_self aleph0_lt_aleph_one.le]
  let η := (Cardinal.eq.mp hcard).some
  let S (a : OmegaOne) := e ⁻¹' Iic a
  have hc (a : OmegaOne) : (S a).Countable := (OmegaOne.countable_Iic a).preimage e.injective
  have (a : OmegaOne) : Countable (S a) := (hc a).to_subtype
  let enc (a : OmegaOne) := (Countable.exists_injective_nat (S a)).choose
  have hinj (a : OmegaOne) : Injective (enc a) := (Countable.exists_injective_nat (S a)).choose_spec
  let b₀ (a : OmegaOne) (u : Index) (i : I) :=
    if h : i ∈ S a then d u (enc a ⟨i, h⟩) else 0
  let b (j : Index) := b₀ (η j).1 (η j).2
  refine ⟨b, fun j ↦ (hc _).mono (fun i hi ↦ by_contra fun h ↦ hi (dite_eq_right h)), ?_⟩
  intro x
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (x.property.image e)
  let f : ℕ → ℕ := (enc a).extend (fun i : S a ↦ ⌈|x.val i.val|⌉₊) (fun _ ↦ 0)
  obtain ⟨u, hu⟩ := hd f
  refine ⟨η.symm (a, u), fun i ↦ ?_⟩
  have rb : b (η.symm (a, u)) = b₀ a u :=
    congrArg (fun q : OmegaOne × Index ↦ b₀ q.1 q.2) (η.apply_symm_apply _)
  rw [rb]
  dsimp only [b₀]
  by_cases hs : i ∈ S a
  · rw [dite_eq_left hs]
    let z : S a := ⟨i, hs⟩
    have hh := hu (enc a z)
    change Function.extend (enc a) _ _ (enc a z) ≤ _ at hh
    rw [(hinj a).extend_apply] at hh
    exact (Nat.le_ceil _).trans (by exact_mod_cast hh)
  · rw [dite_eq_right hs]
    have hz : x.val i = 0 := by_contra fun hn ↦ hs (ha (mem_image_of_mem e hn))
    simp [hz]

end TopologyByExample.OpenProblems.Solutions.TbeOp4406
