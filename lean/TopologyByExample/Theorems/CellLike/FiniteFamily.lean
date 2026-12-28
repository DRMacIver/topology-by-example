/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ZeroClass

/-!
# Finite type for graded products

Local finiteness bounds the choices of factors below a given total
degree. For positive-degree generators their exponents are also bounded
by that degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I J : Type*}

namespace Family

variable {U : Family X I} {V : Family X J}

/-- The indices of degree at most n. -/
abbrev Through (U : Family X I) (n : ℕ) := {i // U.deg i ≤ n}

theorem LocallyFinite.through (h : U.LocallyFinite) (n : ℕ) : Finite (U.Through n) := by
  let _ (k : Fin (n + 1)) : Finite (U.Index k.val) := h _
  let f : U.Through n → Σ k : Fin (n + 1), U.Index k.val :=
    fun i ↦ ⟨⟨U.deg i.val, Nat.lt_succ_of_le i.property⟩, i.val, rfl⟩
  exact Finite.of_injective f fun _ _ e ↦ Subtype.ext (congrArg (fun j ↦ j.2.val) e)

theorem LocallyFinite.times (h : U.LocallyFinite) (g : V.LocallyFinite) :
    (U.times V).LocallyFinite := by
  intro n
  let _ := h.through n
  let _ := g.through n
  let f : (U.times V).Index n → U.Through n × V.Through n :=
    fun i ↦ (⟨i.val.1, (Nat.le_add_right _ (V.deg i.val.2)).trans_eq i.property⟩,
      ⟨i.val.2, (Nat.le_add_left _ (U.deg i.val.1)).trans_eq i.property⟩)
  exact Finite.of_injective f fun _ _ e ↦ Subtype.ext (congrArg (fun j ↦ (j.1.val, j.2.val)) e)

theorem LocallyFinite.simple (h : U.LocallyFinite) : U.simple.LocallyFinite := by
  classical
  intro n
  let _ := h.through n
  let f : U.simple.Index n → Set (U.Through n) := fun s ↦ {i | i.val ∈ s.val}
  refine Finite.of_injective f ?_
  intro s t he
  have hb : ∀ u : U.simple.Index n, ∀ i ∈ u.val, U.deg i ≤ n := by
    intro u i hi
    have e := u.property
    rw [U.simple_deg_erase hi] at e
    omega
  refine Subtype.ext (Finset.ext fun i ↦ ?_)
  by_cases hi : U.deg i ≤ n
  · exact Set.ext_iff.mp he ⟨_, hi⟩
  · exact iff_of_false (fun e ↦ hi (hb _ _ e)) (fun e ↦ hi (hb _ _ e))

theorem degree_mem (U : Family X I) {m : Multiset I} {i : I} (hi : i ∈ m) :
    U.deg i ≤ U.powers.deg m := by
  classical
  rw [← Multiset.cons_erase hi, powers_deg_cons]
  exact Nat.le_add_right _ _

theorem card_le_degree (hu : ∀ i, 0 < U.deg i) (m : Multiset I) :
    m.card ≤ U.powers.deg m := by
  induction m using Multiset.induction_on with
  | empty => simp
  | cons i s ih =>
    rw [Multiset.card_cons, powers_deg_cons]
    have := hu i
    omega

theorem LocallyFinite.powers (h : U.LocallyFinite) (hu : ∀ i, 0 < U.deg i) :
    U.powers.LocallyFinite := by
  classical
  intro n
  let _ := h.through n
  let f : U.powers.Index n → U.Through n → Fin (n + 1) := fun m i ↦
    ⟨m.val.count i.val, Nat.lt_succ_of_le (((Multiset.count_le_card _ _).trans
      (card_le_degree hu _)).trans_eq m.property)⟩
  refine Finite.of_injective f ?_
  intro s t he
  refine Subtype.ext (Multiset.ext.mpr fun i ↦ ?_)
  by_cases hi : U.deg i ≤ n
  · exact congrArg Fin.val (congrFun he ⟨_, hi⟩)
  · have hn (u : U.powers.Index n) : i ∉ u.val :=
      fun e ↦ hi ((U.degree_mem e).trans_eq u.property)
    rw [Multiset.count_eq_zero_of_notMem (hn s), Multiset.count_eq_zero_of_notMem (hn t)]

theorem unit_finite (X : SSet.{0}) : (unit X).LocallyFinite := fun _ ↦ inferInstance

end Family

end TopologyByExample.CellLike
