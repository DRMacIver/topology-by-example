/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalMaps

/-!
# The small diagonal condition in products

The exact binary product law involves T₁ separation when
the other factor is uncountable. For a countable power the
criterion reduces to the two conditions on the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.SmallDiagonal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If a factor is not T₁, a single bad pair can be repeated at most
countably often over the other factor. -/
theorem t1_or_countable (h : SmallDiagonal (X × Y)) : T1Space X ∨ Countable Y := by
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  rw [t1Space_iff_specializes_imp_eq] at hn
  push Not at hn
  obtain ⟨x, z, hx, hz⟩ := hn
  rw [← countable_univ_iff]
  refine (countable_specializing h |>.image (fun p ↦ p.1.2)).mono ?_
  intro y _
  refine ⟨((x, y), (z, y)), ⟨fun he ↦ hz (congrArg Prod.fst he), (z, y), ?_⟩, rfl⟩
  exact hx.map (show Continuous fun a : X ↦ ((a, y), (z, y)) by fun_prop)

/-- Reflection to a factor when the other is nonempty. -/
theorem of_prod [Nonempty Y] (h : SmallDiagonal (X × Y)) : SmallDiagonal X :=
  of_injective (continuous_id.prodMk (continuous_const (y := Classical.arbitrary Y)))
    (fun _ _ he ↦ congrArg Prod.fst he) h

/-- Two factors with small diagonal suffice provided each is T₁
whenever the other is uncountable. -/
theorem prod (h : SmallDiagonal X) (k : SmallDiagonal Y)
    (hx : T1Space X ∨ Countable Y) (hy : T1Space Y ∨ Countable X) :
    SmallDiagonal (X × Y) := by
  have hl : T1Space X ∨ ∀ x, {z : X × Y | z.1 = x}.Countable := by
    refine hx.imp_right ?_
    intro hc x
    refine (countable_range fun y : Y ↦ (x, y)).mono ?_
    exact fun z hz ↦ ⟨z.2, Prod.ext (Eq.symm hz) rfl⟩
  have hr : T1Space Y ∨ ∀ y, {z : X × Y | z.2 = y}.Countable := by
    refine hy.imp_right ?_
    intro hc y
    refine (countable_range fun x : X ↦ (x, y)).mono ?_
    exact fun z hz ↦ ⟨z.1, Prod.ext rfl (Eq.symm hz)⟩
  refine iff_on.mpr (((on_preimage continuous_fst h hl).union
    (on_preimage continuous_snd k hr)).mono ?_)
  intro p hp
  by_cases he : p.1.1 = p.2.1
  · exact .inr (fun h ↦ hp (Prod.ext he h))
  exact .inl he

/-- Exact product criterion for nonempty factors. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : SmallDiagonal (X × Y) ↔
    SmallDiagonal X ∧ SmallDiagonal Y ∧ (T1Space X ∨ Countable Y) ∧
      (T1Space Y ∨ Countable X) := by
  refine ⟨fun h ↦ ?_, fun ⟨hx, hy, h, k⟩ ↦ prod hx hy h k⟩
  have k := (invariant (Homeomorph.prodComm X Y)).mp h
  exact ⟨of_prod h, of_prod k, t1_or_countable h, t1_or_countable k⟩

/-- Countable products of T₁ spaces with small diagonal have small diagonal. -/
theorem pi {ι : Type*} [Countable ι] {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [∀ i, T1Space (A i)] (h : ∀ i, SmallDiagonal (A i)) : SmallDiagonal (∀ i, A i) := by
  refine of_separating (f := fun i x ↦ x i) continuous_apply h (fun _ ↦ .inl inferInstance)
    (fun x y hn ↦ ?_)
  exact not_forall.mp fun he ↦ hn (funext he)

private theorem power_t1 (h : SmallDiagonal (ℕ → X)) : T1Space X := by
  classical
  let f : X × (ℕ → X) → ℕ → X := fun z n ↦ Nat.casesOn n z.1 z.2
  have hf : Continuous f := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_fst
    | succ m => exact (continuous_apply m).comp continuous_snd
  have hi : Injective f :=
    fun _ _ he ↦ Prod.ext (congrFun he 0) (funext fun m ↦ congrFun he (m + 1))
  rcases t1_or_countable (of_injective hf hi h) with ht | hc
  · exact ht
  rcases subsingleton_or_nontrivial X with hs | hn
  · infer_instance
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → X)
  obtain ⟨m, hm⟩ := hg fun n ↦ if g n n = x then y else x
  have he : g m m = if g m m = x then y else x := congrFun hm m
  split at he
  · exact (hxy (‹g m m = x›.symm.trans he)).elim
  exact (‹g m m ≠ x› he).elim

/-- Countably infinite powers detect precisely the T₁ small diagonal spaces. -/
theorem power_iff : SmallDiagonal (ℕ → X) ↔ SmallDiagonal X ∧ T1Space X := by
  refine ⟨fun h ↦ ⟨?_, power_t1 h⟩, fun ⟨h, _⟩ ↦ pi fun _ ↦ h⟩
  exact of_injective (f := fun x _ ↦ x) (continuous_pi fun _ ↦ continuous_id)
    (fun _ _ he ↦ congrFun he 0) h

end TopologyByExample.SmallDiagonal
