/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Definability.PureToDefinable

/-!
# Properties of arbitrarily large natural numbers

* `Often P`: arbitrarily large natural numbers have the property `P`.
* `Meets W I a`: the set `a` has infinite intersection with each infinite section of `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The use of the shared forcing lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

/-- Arbitrarily large natural numbers have the property `P`. -/
def Often (P : ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ P j

/-- A property implied by a frequent property is frequent. -/
theorem Often.mono {P Q : ZFSet.{u} → Prop} (h : Often P)
    (hPQ : ∀ j ∈ ZFSet.omega.{u}, P j → Q j) : Often Q := fun m hm ↦ by
  obtain ⟨j, hj, hmj, hP⟩ := h m hm
  exact ⟨j, hj, hmj, hPQ j hj hP⟩

/-- Frequent properties are expressed by bounded formulas. -/
theorem delta0_often (w : ℕ) {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) :
    PureDelta0 (fun ρ ↦ ∀ m ∈ ρ w, ∃ j ∈ ρ w, m ∈ j ∧ P (envCons j (envCons m ρ))) :=
  PureDelta0.ball w (PureDelta0.bex (w + 1) ((PureDelta0.mem 1 0).and hP))

/-- The set `a` meets each infinite section of `W` over `I` in an infinite set. -/
def Meets (W I a : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, Often (fun j ↦ ZFSet.pair i j ∈ W) → Often fun j ↦ j ∈ a ∧ ZFSet.pair i j ∈ W

/-- A natural number `a` that is not a member of `b` contains `b`. -/
theorem omega_subset_of_not_mem {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hb : b ∈ ZFSet.omega.{u}) (h : a ∉ b) : b ⊆ a := by
  rcases (isOrdinal_omega.mem ha).mem_trichotomous (isOrdinal_omega.mem hb) with h' | rfl | h'
  · exact (h h').elim
  · exact fun _ h ↦ h
  · exact (isOrdinal_omega.mem ha).isTransitive _ h'

/-- If `a ⊆ c ∈ j` for natural numbers `a` and `j` then `a ∈ j`. -/
theorem mem_of_subset_of_mem {a c j : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hj : j ∈ ZFSet.omega.{u}) (h : a ⊆ c) (hc : c ∈ j) : a ∈ j := by
  by_contra hn
  exact ZFSet.mem_irrefl _ (h (omega_subset_of_not_mem ha hj hn hc))

/-- A property that is not frequent has a bound. -/
theorem not_often {P : ZFSet.{u} → Prop} (h : ¬ Often P) :
    ∃ c ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, P j → j ∈ c := by
  simp only [Often, not_forall, not_exists, not_and] at h
  obtain ⟨m, hm, h⟩ := h
  refine ⟨insert m m, ZFSet.omega_succ hm, fun j hj hP ↦ ?_⟩
  rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hm) with h' | rfl | h'
  · exact ZFSet.mem_insert_of_mem _ h'
  · exact ZFSet.mem_insert _ _
  · exact (h j hj h' hP).elim

/-- Finitely many bounds have a common bound. -/
theorem uniform {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : ∀ k b c, b ⊆ c → P k b → P k c)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (h : ∀ k ∈ n, ∃ b ∈ ZFSet.omega.{u}, P k b) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ n, P k b := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction n with
  | zero => exact ⟨∅, ZFSet.omega_zero, fun k hk ↦ (ZFSet.notMem_empty _ hk).elim⟩
  | succ n ih =>
    obtain ⟨b, hb, h1⟩ := ih fun k hk ↦ h k (ZFSet.mem_insert_of_mem _ hk)
    obtain ⟨c, hc, h2⟩ := h (zfNat n) (ZFSet.mem_insert _ _)
    refine ⟨b ∪ c, union_mem_omega hb hc, fun k hk ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    · exact hP _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) h2
    · exact hP _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)) (h1 k hk)

/-- A nonempty set of natural numbers has a least element. -/
theorem exists_least {P : ZFSet.{u} → Prop} {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u})
    (h : P j) : ∃ i ∈ ZFSet.omega.{u}, P i ∧ ∀ l ∈ i, ¬ P l := by
  induction j using ZFSet.inductionOn with
  | h j ih =>
    by_cases hl : ∃ l ∈ j, P l
    · obtain ⟨l, hl, hP⟩ := hl
      exact ih l hl (isOrdinal_omega.isTransitive _ hj hl) hP
    · exact ⟨j, hj, h, fun l hl' hP ↦ hl ⟨l, hl', hP⟩⟩

end TopologyByExample.Forcing.Hechler
