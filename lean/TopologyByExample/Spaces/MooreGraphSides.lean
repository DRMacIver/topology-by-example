/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphSplit

/-!
# Unseparated sides of a graph

Two disjoint large families may obstruct normality even when every
vertex on either side can be separated from the rest of that side.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Space

variable {V : Type} (A : Data V)

/-- Two disjoint copies of a set, across which no large parts can be separated. -/
def InseparableSides : Prop :=
  ∃ κ : Cardinal.{0}, ℵ₀ ≤ κ ∧ ∃ (W : Type) (a b : W → V),
    κ < #W ∧ Function.Injective a ∧ Function.Injective b ∧ Disjoint (range a) (range b) ∧
    ∀ P Q : Set V, κ < #(a ⁻¹' P) → κ < #(b ⁻¹' Q) → ¬A.Across P Q

variable {A} {κ : Cardinal.{0}}

theorem InseparableSides.not_normal (h : A.InseparableSides) : ¬NormalSpace A.Space := by
  obtain ⟨κ, _, W, a, b, hw, _, _, hd, hf⟩ := h
  intro hn
  apply hf _ _ _ _ (A.normal_iff.mp hn _ _ hd)
  · simpa using hw
  simpa using hw

theorem InseparableSides.unseparated (h : A.InseparableSides) : ¬A.Separated univ := by
  rintro ⟨f, hf⟩
  apply h.not_normal
  refine A.normal_iff.mpr fun S T hd ↦ ⟨f, f, fun x hx y hy ↦
    hf.disjoint (mem_univ _) (mem_univ _) ?_⟩
  exact fun he ↦ disjoint_left.mp hd hx (he.symm ▸ hy)

theorem InseparableSides.not_countablyParacompact (h : A.InseparableSides) :
    ¬CountablyParacompactSpace A.Space := by
  obtain ⟨κ, hk, W, a, b, hw, ha, _, _, hf⟩ := h
  refine not_countablyParacompact_of_large_closures a b ha hk hw fun U hu hs ↦ ?_
  by_contra! ht
  exact hf _ _ hs ht (across_of_separatedNhds
    ⟨U, (closure U)ᶜ, hu, isClosed_closure.isOpen_compl, Subset.rfl, Subset.rfl,
      disjoint_compl_right.mono_left subset_closure⟩)

theorem Crossings.sides (h : A.Crossings κ) (hk : ℵ₀ ≤ κ) (hv : κ < #V) :
    A.InseparableSides := by
  have : Infinite V := aleph0_le_mk_iff.mp (hk.trans hv.le)
  have he : #(ℕ × V) = #V := by
    simp only [mk_prod, lift_id, mk_nat, aleph0_mul_mk_eq]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let f (i : ℕ) (x : V) := e (i, x)
  have hi (i) : Function.Injective (f i) :=
    fun _ _ h ↦ (Prod.mk.inj (e.injective h)).2
  refine ⟨κ, hk, V, f 0, f 1, hv, hi _, hi _, disjoint_left.mpr ?_,
    fun P Q hp hq ↦ h.not_across hk
      (hp.trans_le (mk_preimage_of_injective _ P (hi 0)))
      (hq.trans_le (mk_preimage_of_injective _ Q (hi 1)))⟩
  rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
  exact Nat.one_ne_zero (Prod.mk.inj (e.injective hy)).1

theorem Crossings.split_sides (h : A.Crossings κ) (hk : ℵ₀ ≤ κ) (hv : κ < #V) :
    A.split.InseparableSides := by
  refine ⟨κ, hk, V, Sum.inl, Sum.inr, hv, Sum.inl_injective, Sum.inr_injective,
    disjoint_left.mpr ?_, fun _ _ ↦ h.not_split_across hk⟩
  rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
  cases hy

end TopologyByExample.MooreGraphs.Data
