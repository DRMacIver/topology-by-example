/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenColouring.Monotone

/-!
# Injections of sets of reals without uncountable monotone restrictions

The principle that some injection from an uncountable set of reals into the reals has no uncountable
monotone restriction follows from the existence of a Sierpiński set, in particular from the
continuum hypothesis, and refutes the open colouring axiom for sets of size `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

/-- Some injection from an uncountable set of reals into the reals has only countable monotone
restrictions. -/
@[expose] def ExistsMonotoneFreeInjection : Prop :=
  ∃ (X : Set ℝ) (f : ℝ → ℝ), ¬X.Countable ∧ InjOn f X ∧
    ∀ H ⊆ X, MonotoneOn f H ∨ AntitoneOn f H → H.Countable

/-- An injection without uncountable monotone restrictions refutes the open colouring axiom at
`ℵ₁`. -/
theorem ExistsMonotoneFreeInjection.not_ocaAleph1 (h : ExistsMonotoneFreeInjection) :
    ¬SetTheory.OCAAleph1 := by
  obtain ⟨X, f, hX, -, hf⟩ := h
  exact not_ocaAleph1_of_no_uncountable_monotoneOn hX hf

/-- A Sierpiński set gives an injection without uncountable monotone restrictions. -/
theorem existsMonotoneFreeInjection_of_existsSierpinskiSet (h : SetTheory.ExistsSierpinskiSet) :
    ExistsMonotoneFreeInjection := by
  obtain ⟨S, hS⟩ := h
  obtain ⟨f, hf⟩ := hS.exists_no_uncountable_monotoneOn
  -- The function is constant on its fibres, which are therefore countable.
  obtain ⟨X, hXS, hX⟩ := (surjOn_image f S).exists_bijOn_subset
  refine ⟨X, f, fun hc ↦ hS.1 ?_, hX.injOn, fun H hH ↦ hf H (hH.trans hXS)⟩
  have himg : (f '' S).Countable := hX.image_eq ▸ hc.image f
  have hfib (y : ℝ) (_ : y ∈ f '' S) : {x ∈ S | f x = y}.Countable :=
    hf _ (sep_subset _ _) (Or.inl fun a ha b hb _ ↦ (ha.2.trans hb.2.symm).le)
  refine (himg.biUnion hfib).mono fun x hx ↦ ?_
  exact mem_iUnion₂.mpr ⟨f x, mem_image_of_mem f hx, hx, rfl⟩

/-- Under the continuum hypothesis there is an injection without uncountable monotone
restrictions. -/
theorem existsMonotoneFreeInjection_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ExistsMonotoneFreeInjection :=
  existsMonotoneFreeInjection_of_existsSierpinskiSet (SetTheory.existsSierpinskiSet_of_ch h)

end TopologyByExample
