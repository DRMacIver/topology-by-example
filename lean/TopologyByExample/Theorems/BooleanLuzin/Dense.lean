/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairTail
import Mathlib.Logic.Function.Basic

/-!
# Generic sequences with every tail dense

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open Cardinal LuzinPair

variable {A : Type} [TopologicalSpace A] [SecondCountableTopology A]

/-- Schedule each nonempty basic open set cofinally often. -/
theorem open_schedule (A : Type) [TopologicalSpace A] [SecondCountableTopology A]
    [Nonempty A] : ∃ W : OmegaOne → Set A, (∀ a, IsOpen (W a) ∧ (W a).Nonempty) ∧
      ∀ U : Set A, IsOpen U → U.Nonempty → ∀ b, ∃ a ≥ b, W a ⊆ U := by
  classical
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis A
  have : Countable B := hc.to_subtype
  have hsize : #(B × OmegaOne) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id]
    have h : #B ≤ #OmegaOne := mk_le_aleph0.trans (aleph0_le_mk _)
    exact (mul_le_mul_left h _).trans_eq (mul_eq_self (aleph0_le_mk _))
  obtain ⟨e⟩ := hsize
  let W := Function.extend e (fun t ↦ t.1.val) (fun _ ↦ (univ : Set A))
  have hw (t) : W (e t) = t.1.val := e.injective.extend_apply _ _ _
  refine ⟨W, fun a ↦ ?_, fun U hu hn b ↦ ?_⟩
  · by_cases ha : ∃ t, e t = a
    · obtain ⟨t, rfl⟩ := ha
      rw [hw]
      exact ⟨hb.isOpen t.1.property, ne_empty_iff_nonempty.mp fun h ↦ he (h ▸ t.1.property)⟩
    rw [show W a = Set.univ from Function.extend_apply' _ _ _ ha]
    exact ⟨isOpen_univ, univ_nonempty⟩
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, _, hs⟩ := hb.exists_subset_of_mem_open hx hu
  let f := fun a : OmegaOne ↦ e (⟨V, hv⟩, a)
  have hi : Injective f := fun _ _ h ↦ congrArg Prod.snd (e.injective h)
  have hlate : ∃ a, b ≤ f a := by
    by_contra! h
    exact not_countable_univ (((OmegaOne.countable_Iio b).preimage hi).mono fun a _ ↦ h a)
  obtain ⟨a, ha⟩ := hlate
  exact ⟨f a, ha, by rw [show W (f a) = V from hw _]; exact hs⟩

variable [BaireSpace A]

private theorem step (B E : Requirements A) {W : Set A} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ p : Stage A, p.1 ∈ W ∧ E.val ⊆ p.2.2.val ∧ Meets B p.1 p.2.2 := by
  have hr : (⋂ R ∈ B.val, allowed R) ∈ residual A :=
    (countable_bInter_mem B.property).mpr fun R _ ↦ allowed_mem R
  obtain ⟨x, hx, hm⟩ := (dense_of_mem_residual hr).inter_open_nonempty W ho hn
  have h := mem_iInter₂.mp hm
  let D : Requirements A :=
    ⟨E.val ∪ sections B x h, E.property.union (countable_sections _ _ h)⟩
  exact ⟨(x, x, D), hx, subset_union_left, fun R hh ↦
    ⟨h R hh, Or.inr ⟨⟨R, hh⟩, rfl⟩⟩⟩

/-- Under CH a nonempty second countable Baire space admits a sequence
meeting every residual tail requirement and every open set cofinally often. -/
theorem exists_dense_generic (A : Type) [TopologicalSpace A] [SecondCountableTopology A]
    [BaireSpace A] [Nonempty A] (hCH : continuum.{0} = aleph 1) :
    ∃ x : OmegaOne → A, TailGeneric x ∧
      ∀ U : Set A, IsOpen U → U.Nonempty → ∀ b, ∃ a ≥ b, x a ∈ U := by
  classical
  obtain ⟨W, hw, hs⟩ := open_schedule A
  choose F hF using fun n : ℕ ↦ LuzinCH.exists_enumeration (X := Fin n → A) hCH
  let next (a : OmegaOne) (old : ∀ b, b < a → Stage A) :=
    (step (earlier a old) (requests F a) (hw a).1 (hw a).2).choose
  let p : OmegaOne → Stage A := wellFounded_lt.fix next
  have hp (a) : (p a).1 ∈ W a ∧ (requests F a).val ⊆ (p a).2.2.val ∧
      ∀ b < a, Meets (p b).2.2 (p a).1 (p a).2.2 := by
    have eq : p a = next a (fun b _ ↦ p b) := wellFounded_lt.fix_eq _ _
    rw [eq]
    have h := (step (earlier a (fun b _ ↦ p b)) (requests F a) (hw a).1 (hw a).2).choose_spec
    exact ⟨h.1, h.2.1, fun b hb R hr ↦ h.2.2 R (mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩)⟩
  refine ⟨fun a ↦ (p a).1, generic_of_meets _ (fun a ↦ (p a).2.2) hF
    (fun a ↦ (hp a).2.1) (fun b a h ↦ (hp a).2.2 b h), fun U ho hn b ↦ ?_⟩
  obtain ⟨a, ha, hu⟩ := hs U ho hn b
  exact ⟨a, ha, hu (hp a).1⟩

end TopologyByExample.BooleanLuzin
