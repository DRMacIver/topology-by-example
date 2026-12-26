/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Closure

/-!
# Capturing at uncountable cofinality

Every proper initial segment of κ⁺ injects into κ. With uncountable cofinality,
each countable set of images is bounded in κ, so the preimages of initial
segments already capture all the countable sets needed by the induction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

/-- Ordinals below the cardinal successor. -/
abbrev Next (κ : Cardinal.{0}) := (Order.succ κ).ord.ToType

variable {κ : Cardinal.{0}} {J : Type} [LinearOrder J]

/-- A countable subset is strictly bounded at uncountable cofinality. -/
theorem bounded_countable (hc : ℵ₀ < cof J) {A : Set J} (ha : A.Countable) :
    ∃ a, ∀ b ∈ A, b < a := by
  by_contra! hn
  exact hc.not_ge ((cof_le (show IsCofinal A from hn)).trans
    (le_aleph0_iff_set_countable.mpr ha))

/-- Countable subsets of an uncountable set with countable initial segments
are bounded strictly within the set. -/
theorem bounded_in {A : Set J} (ha : ¬ A.Countable)
    (hi : ∀ a ∈ A, (A ∩ Iic a).Countable) {B : Set J} (hb : B ⊆ A) (hc : B.Countable) :
    ∃ a ∈ A, ∀ b ∈ B, b < a := by
  by_contra! hn
  apply ha
  refine (hc.biUnion (t := fun b _ ↦ A ∩ Iic b) fun b h ↦ hi b (hb h)).mono ?_
  intro a h
  obtain ⟨b, hb, hle⟩ := hn a h
  exact mem_iUnion₂.mpr ⟨b, hb, h, hle⟩

/-- Cardinal bound for every cut below the successor of an infinite cardinal. -/
theorem next_initial (hκ : ℵ₀ ≤ κ) (a : Next κ) : #(Iio a) ≤ κ :=
  lt_succ_iff.mp ((mk_le_mk_of_subset Iio_subset_Iic_self).trans_lt
    (initial_lt (hκ.trans (le_succ κ)) a))

/-- Enumerations into κ need only be injective on the specified initial segment. -/
theorem label_initial (hκ : ℵ₀ ≤ κ) :
    ∃ e : Next κ → Next κ → κ.ord.ToType, ∀ a, InjOn (e a) (Iio a) := by
  classical
  have : Nonempty κ.ord.ToType :=
    mk_ne_zero_iff.mp ((mk_ord_toType κ).trans_ne (aleph0_pos.trans_le hκ).ne')
  have pick (a : Next κ) : ∃ f : Next κ → κ.ord.ToType, InjOn f (Iio a) := by
    obtain ⟨r⟩ := (Cardinal.le_def _ _).mp ((next_initial hκ a).trans_eq
      (mk_ord_toType κ).symm)
    refine ⟨fun b ↦ if h : b < a then r ⟨b, h⟩ else Classical.arbitrary _, ?_⟩
    intro b hb c hc he
    simp only [dite_eq_left (show b < a from hb), dite_eq_left (show c < a from hc)] at he
    exact congrArg Subtype.val (r.injective he)
  choose e he using pick
  exact ⟨e, he⟩

/-- Each bounded initial segment of the labelling has size less than κ. -/
theorem label_small (hκ : ℵ₀ ≤ κ) {a : J} {e : J → κ.ord.ToType}
    (he : InjOn e (Iio a)) (b : κ.ord.ToType) :
    #{x ∈ Iio a | e x ≤ b} < κ := by
  let A := {x ∈ Iio a | e x ≤ b}
  let f : A → Iic b := fun x ↦ ⟨e x, x.property.2⟩
  have hf : Injective f := fun x y h ↦
    Subtype.ext (he x.property.1 y.property.1 (congrArg Subtype.val h))
  exact (mk_le_of_injective hf).trans_lt (initial_lt hκ b)

/-- At uncountable cofinality the required matrix exists without square. -/
theorem capture_uncountable (hκ : ℵ₀ ≤ κ) (hc : ℵ₀ < κ.ord.cof) :
    ∃ M : Next κ → Set (Set (Next κ)), Capturing κ M := by
  obtain ⟨e, he⟩ := label_initial hκ
  let D (a : Next κ) (b : κ.ord.ToType) := {x ∈ Iio a | e a x ≤ b}
  refine ⟨fun a ↦ range (D a), fun a ↦ mk_range_le.trans_eq (mk_ord_toType _), ?_, ?_⟩
  · rintro a _ ⟨b, rfl⟩
    exact ⟨fun _ h ↦ h.1, label_small hκ (he a) b⟩
  intro B hB
  obtain ⟨A, hab, ha, hi⟩ := first_uncountable
    (show ¬ B.Countable from fun h ↦ hB.not_ge (le_aleph0_iff_set_countable.mpr h))
  refine ⟨A, hab, ha, fun t ht hct ↦ ?_⟩
  obtain ⟨a, ha, hta⟩ := bounded_in ha hi ht hct
  obtain ⟨b, hb⟩ := bounded_countable (hc.trans_eq (Ordinal.cof_toType _).symm)
    (hct.image (e a))
  exact ⟨a, hi a ha, _, mem_range_self b,
    fun x hx ↦ ⟨hta x hx, (hb _ (mem_image_of_mem (e a) hx)).le⟩⟩

end TopologyByExample.TightReflection
