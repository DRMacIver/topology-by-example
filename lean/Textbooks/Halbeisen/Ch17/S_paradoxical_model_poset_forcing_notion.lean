/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch17

/-!
# Halbeisen 17.S.paradoxical_model_poset_forcing_notion: the poset of the paradoxical model is a forcing notion

The item asserts that the poset of the paradoxical model, the finite partial functions on `ω × ω` whose
value at `⟨n, m⟩` lies below `ω_n`, ordered by inclusion, is a forcing notion. The Lean poset is
`Halbeisen.ParadoxicalPoset`, whose order is the inclusion of graphs of finite partial functions, and
the claim is stated as `Halbeisen.IsForcingNotion Halbeisen.ParadoxicalPoset`. The codomain of the book's
poset is `ω_ω`, which the Lean type replaces by the row bound; the claim uses no value of a condition, so
nothing of the codomain needs restoring.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The empty condition lies below every condition of the paradoxical poset. -/
private theorem paradoxical_default_le (q : ParadoxicalPoset) : (default : ParadoxicalPoset) ≤ q :=
  fun _ hi => absurd rfl hi

/-- A finite partial function on `ω × ω` leaves some point of the row `{0} × ω` undefined. -/
private theorem exists_fresh_point (f : FnPoset (ℕ × ℕ) Ordinal.{0}) : ∃ m : ℕ, f.1 (0, m) = none := by
  have hT : {m : ℕ | (f.1 (0, m)).isSome}.Finite :=
    Set.Finite.preimage (f := fun m : ℕ => ((0 : ℕ), m)) (fun _ _ _ _ h => (Prod.mk.inj h).2) f.2
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset hT.toFinset
  refine ⟨m, ?_⟩
  by_contra h
  apply hm
  rw [Set.Finite.mem_toFinset]
  exact Option.isSome_iff_ne_none.mpr h

/-- Extending a condition at an undefined point of row `0` by a value below `ω`: the extension is a
condition of the paradoxical poset that takes the value `v` at that point. -/
private theorem exists_extend (p : ParadoxicalPoset) (x : ℕ × ℕ) (hx : x.1 = 0) (hxn : p.1.1 x = none)
    (v : Ordinal.{0}) (hv : v < Ordinal.omega0) :
    ∃ q : ParadoxicalPoset, p ≤ q ∧ q.1.1 x = some v := by
  obtain ⟨⟨f, hfin⟩, hf⟩ := p
  refine ⟨⟨⟨Function.update f x (some v), ?_⟩, ?_⟩, ?_, ?_⟩
  · refine (hfin.insert x).subset ?_
    intro i hi
    change (Function.update f x (some v) i).isSome = true at hi
    by_cases h : i = x
    · exact Set.mem_insert_iff.mpr (Or.inl h)
    · refine Set.mem_insert_iff.mpr (Or.inr ?_)
      change (f i).isSome = true
      rw [Function.update_of_ne h] at hi
      exact hi
  · intro y hy a ha
    have ha' : Function.update f x (some v) y = some a := ha
    by_cases h : y = x
    · have hy1 : y.1 = 0 := by rw [h]; exact hx
      rw [h, Function.update_self] at ha'
      have hva : v = a := Option.some.inj ha'
      rw [hy1, Nat.cast_zero, Ordinal.omega_zero, ← hva]
      exact hv
    · rw [Function.update_of_ne h] at ha'
      exact hf y (by simp [FnPoset.dom, ha']) a ha'
  · intro i hi
    by_cases h : i = x
    · exact absurd (h ▸ hxn) hi
    · exact Function.update_of_ne h _ _
  · exact Function.update_self _ _ _

/-- Halbeisen 17.S.paradoxical_model_poset_forcing_notion. The poset of the paradoxical model, ordered by
inclusion, is a forcing notion. -/
theorem paradoxicalPoset_isForcingNotion : IsForcingNotion ParadoxicalPoset := by
  refine ⟨⟨default, paradoxical_default_le⟩, ?_⟩
  intro p
  obtain ⟨m, hm⟩ := exists_fresh_point p.1
  obtain ⟨q₁, hp₁, hq₁⟩ := exists_extend p (0, m) rfl hm 0 Ordinal.omega0_pos
  obtain ⟨q₂, hp₂, hq₂⟩ := exists_extend p (0, m) rfl hm 1 Ordinal.one_lt_omega0
  refine ⟨q₁, q₂, hp₁, hp₂, ?_⟩
  rintro ⟨d, h1, h2⟩
  have e1 : d.1.1 (0, m) = q₁.1.1 (0, m) := h1 (0, m) (by rw [hq₁]; simp)
  have e2 : d.1.1 (0, m) = q₂.1.1 (0, m) := h2 (0, m) (by rw [hq₂]; simp)
  have hc : (some (0 : Ordinal.{0}) : Option Ordinal.{0}) = some 1 :=
    (e1.trans hq₁).symm.trans (e2.trans hq₂)
  exact zero_ne_one (Option.some_injective _ hc)

end Halbeisen
