/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Tendsto
public import Mathlib.Order.Filter.Finite

/-!
# Simultaneous finite prefixes before divergence

Along an ultrafilter, a natural-valued function is either eventually constant
or tends to infinity. Applying this at the first divergent coordinate gives
fixed finite prefixes followed by simultaneously arbitrarily large values
in any finite family of sequences. This is the finite-coordinate extraction
used in the strong S-space meeting argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- Natural-valued functions along an ultrafilter either diverge or become constant. -/
theorem ultrafilter_nat_dichotomy {J : Type*} (U : Ultrafilter J) (f : J → ℕ) :
    Tendsto f (U : Filter J) atTop ∨ ∃ n, ∀ᶠ j in (U : Filter J), f j = n := by
  rcases (Ultrafilter.map f U).le_cofinite_or_eq_pure with h | ⟨n, hn⟩
  · left
    change Filter.map f (U : Filter J) ≤ atTop
    simpa only [Ultrafilter.coe_map, Nat.cofinite_eq_atTop] using h
  · right
    refine ⟨n, ?_⟩
    have hm : Filter.map f (U : Filter J) = pure n := congrArg (fun V : Ultrafilter ℕ ↦
      (V : Filter ℕ)) hn
    exact tendsto_pure.mp hm.le

/-- The first divergent coordinate is preceded by a fixed finite prefix. -/
theorem exists_first_escape_prefix {J : Type*} (U : Ultrafilter J) (v : J → ℕ → ℕ)
    (hv : ∃ n, Tendsto (fun j ↦ v j n) (U : Filter J) atTop) :
    ∃ (m : ℕ) (t : Fin m → ℕ),
      Tendsto (fun j ↦ v j m) (U : Filter J) atTop ∧
      (∀ᶠ j in (U : Filter J), ∀ i : Fin m, v j i = t i) := by
  classical
  let m := Nat.find hv
  have hm : Tendsto (fun j ↦ v j m) (U : Filter J) atTop := Nat.find_spec hv
  have hconst (i : Fin m) : ∃ n, ∀ᶠ j in (U : Filter J), v j i = n := by
    rcases ultrafilter_nat_dichotomy U (fun j ↦ v j i) with h | h
    · exact False.elim (Nat.find_min hv i.isLt h)
    · exact h
  choose t ht using hconst
  exact ⟨m, t, hm, eventually_all.2 ht⟩

/-- Finitely many families admit fixed prefixes and simultaneous divergence afterwards. -/
theorem exists_simultaneous_escape_prefixes {J ι : Type*} [Finite ι]
    (U : Ultrafilter J) (v : J → ι → ℕ → ℕ)
    (hv : ∀ i, ∃ n, Tendsto (fun j ↦ v j i n) (U : Filter J) atTop) :
    ∃ (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ),
      (∀ i, Tendsto (fun j ↦ v j i (m i)) (U : Filter J) atTop) ∧
      (∀ᶠ j in (U : Filter J), ∀ i, ∀ k : Fin (m i), v j i k = t i k) := by
  choose m t hm ht using fun i ↦ exists_first_escape_prefix U (fun j ↦ v j i) (hv i)
  exact ⟨m, t, hm, eventually_all.2 ht⟩

/-- The fixed prefixes can be realized with every next value above any common bound. -/
theorem exists_simultaneous_escape_witness {J ι : Type*} [Finite ι]
    (U : Ultrafilter J) (v : J → ι → ℕ → ℕ)
    (hv : ∀ i, ∃ n, Tendsto (fun j ↦ v j i n) (U : Filter J) atTop) :
    ∃ (m : ι → ℕ) (t : ∀ i, Fin (m i) → ℕ), ∀ N : ℕ,
      ∃ j, (∀ i, ∀ k : Fin (m i), v j i k = t i k) ∧ ∀ i, N < v j i (m i) := by
  obtain ⟨m, t, hm, ht⟩ := exists_simultaneous_escape_prefixes U v hv
  refine ⟨m, t, fun N ↦ ?_⟩
  exact (ht.and (eventually_all.2 fun i ↦ (hm i).eventually_gt_atTop N)).exists

end TopologyByExample.TodorcevicStrongS
