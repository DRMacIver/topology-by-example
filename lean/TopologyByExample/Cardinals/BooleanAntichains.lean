/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Disjoint elements and the size of a complete Boolean algebra

Split an infinite principal ideal into two parts and continue inside
one with infinitely many elements. Successive differences along the
resulting chain form an antichain. When joins exist, different
subfamilies give different joins.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals

universe u

private theorem smaller_infinite_ideal {B : Type*} [BooleanAlgebra B] {x : B}
    (hx : (Iic x).Infinite) : ∃ y < x, (Iic y).Infinite := by
  obtain ⟨y, hy, hne⟩ := hx.exists_notMem_finite (finite_singleton x |>.insert ⊥)
  rw [mem_insert_iff, mem_singleton_iff, not_or] at hne
  have hyx : y < x := lt_of_le_of_ne hy hne.2
  by_cases hi : (Iic y).Infinite
  · exact ⟨y, hyx, hi⟩
  refine ⟨x ⊓ yᶜ, lt_of_le_not_ge inf_le_left (fun h ↦ ?_), ?_⟩
  · have hle : y ≤ yᶜ := hyx.le.trans (h.trans inf_le_right)
    exact hne.1 (disjoint_self.mp (disjoint_compl_right.mono_right hle))
  intro hf
  have := (not_infinite.mp hi).to_subtype
  have := hf.to_subtype
  let f : Iic x → Iic y × Iic (x ⊓ yᶜ) := fun z ↦
    (⟨z.val ⊓ y, inf_le_right⟩, ⟨z.val ⊓ yᶜ, inf_le_inf z.property le_rfl⟩)
  have hinj : Function.Injective f := by
    intro a b h
    have he := congrArg (fun z : Iic y × Iic (x ⊓ yᶜ) ↦ z.1.val ⊔ z.2.val) h
    apply Subtype.ext
    simpa only [f, sup_inf_inf_compl] using he
  exact hx (Finite.of_injective f hinj)

/-- An infinite Boolean algebra has a sequence of pairwise disjoint nonzero elements. -/
theorem exists_boolean_antichain (B : Type*) [BooleanAlgebra B] [Infinite B] :
    ∃ f : ℕ → B, (∀ i, f i ≠ ⊥) ∧ Pairwise fun i j ↦ Disjoint (f i) (f j) := by
  let I := {x : B | (Iic x).Infinite}
  have next (x : I) : ∃ y : I, y.val < x.val := by
    obtain ⟨y, h, hi⟩ := smaller_infinite_ideal x.property
    exact ⟨⟨y, hi⟩, h⟩
  let start : I := ⟨⊤, by change (Iic (⊤ : B)).Infinite; rw [Iic_top]; exact infinite_univ⟩
  let d : ℕ → I := Nat.rec start (fun _ x ↦ (next x).choose)
  have hd : StrictAnti (fun n ↦ (d n).val) :=
    strictAnti_nat_of_succ_lt fun n ↦ (next (d n)).choose_spec
  let f (i : ℕ) := (d i).val ⊓ (d (i + 1)).valᶜ
  have hdj {i j : ℕ} (h : i < j) : Disjoint (f i) (f j) := by
    have hj : f j ≤ (d (i + 1)).val := inf_le_left.trans (hd.antitone h)
    exact hj.disjoint_compl_right.symm.mono_left inf_le_right
  refine ⟨f, fun i h ↦ (hd (Nat.lt_succ_self i)).not_ge ?_, fun i j h ↦ ?_⟩
  · exact disjoint_compl_right_iff.mp (disjoint_iff.mpr h)
  · exact (lt_or_gt_of_ne h).elim hdj (fun h' ↦ (hdj h').symm)

/-- The joins of subfamilies of a disjoint sequence encode all subsets of ℕ. -/
theorem continuum_le_mk_boolean (B : Type u) [CompleteBooleanAlgebra B] [Infinite B] :
    𝔠 ≤ #B := by
  obtain ⟨f, hn, hd⟩ := exists_boolean_antichain B
  let g (s : Set ℕ) := ⨆ i ∈ s, f i
  have key (s : Set ℕ) (i : ℕ) : i ∈ s ↔ f i ≤ g s := by
    refine ⟨fun h ↦ le_iSup₂_of_le i h le_rfl, fun h ↦ ?_⟩
    by_contra hi
    have hij : Disjoint (f i) (g s) :=
      disjoint_iSup_iff.mpr fun j ↦ disjoint_iSup_iff.mpr fun hj ↦ hd (by rintro rfl; exact hi hj)
    exact hn i (disjoint_self.mp (hij.mono_right h))
  have hg : Function.Injective g := by
    intro s t h
    ext i
    rw [key s, key t, h]
  let liftDown : Set (ULift.{u} ℕ) → Set ℕ := fun s ↦ ULift.up ⁻¹' s
  have hl : Function.Injective liftDown := Set.preimage_injective.mpr ULift.up_surjective
  have bound := mk_le_of_injective (hg.comp hl)
  rwa [mk_set, mk_uLift, mk_nat, lift_aleph0, two_power_aleph0] at bound

end TopologyByExample.Cardinals
