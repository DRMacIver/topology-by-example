/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Slots

/-!
# Grafting arrays in a transitive model

The children of an array form a countable set. Every nonempty
countable set of arrays can be the set of children, with the
root independently specified.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}

namespace Slots

variable (J : Slots V)

/-- The arrays on the alphabet U. -/
abbrev raw (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) := funsIn V ZFSet.omega U

/-- A child, without regard to the position in the enumeration. -/
def Kid (U x y : ZFSet.{u}) := y ∈ raw V U ∧ ∃ n ∈ ZFSet.omega, J.Child x n y

/-- The child relation is definable. -/
theorem def_kid (hu : U ∈ V) : Definable2 V (J.Kid U) := by
  have hr : raw V U ∈ V := funsIn_mem omega_mem hu
  unfold Kid
  zfdef [J.def_child]

/-- Arrays are total maps on the natural numbers. -/
theorem func (hu : U ∈ V) (hx : x ∈ raw V U) : ZFSet.IsFunc ZFSet.omega U x :=
  ((mem_funsIn omega_mem hu).mp hx).2

/-- Child at a given position. -/
theorem child (hu : U ∈ V) (hx : x ∈ raw V U) (hn : n ∈ ZFSet.omega) :
    ∃ y ∈ raw V U, J.Child x n y := by
  have hv := trans (funsIn_mem omega_mem hu) hx
  have hj := J.graph
  have hnv := trans (omega_mem (M := V)) hn
  have hr : Definable2 V (fun k a ↦ a = apply x (J.atChild n k)) := by
    unfold atChild
    zfdef [Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  obtain ⟨y, hy, hY, he⟩ := Singular.select_rel omega_mem hu hr fun _ hk ↦
    ⟨_, apply_mem_codomain (func hu hx) (J.coord hn hk), rfl⟩
  exact ⟨y, (mem_funsIn omega_mem hu).mpr ⟨hy, hY⟩, fun _ hk ↦ he _ _ (CohenSymmetry.graph hY hk)⟩

/-- Each position has a unique child. -/
theorem unique (hu : U ∈ V) (hy : y ∈ raw V U) (hz : z ∈ raw V U)
    (h : J.Child x n y) (h' : J.Child x n z) : y = z :=
  Chart.ext_func (func hu hy) (func hu hz) fun _ hk ↦ (h _ hk).trans (h' _ hk).symm

/-- Build an array with a specified enumeration of children. -/
theorem assemble (hu : U ∈ V) (ha : a ∈ U) (hf : f ∈ V)
    (h : ∀ n ∈ ZFSet.omega, apply f n ∈ raw V U) :
    ∃ x ∈ raw V U, apply x ∅ = a ∧ ∀ n ∈ ZFSet.omega, J.Child x n (apply f n) := by
  let R (i b : ZFSet.{u}) := (i = ∅ → b = a) ∧
    ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, i = J.atChild n k → b = apply (apply f n) k
  have ha' := trans hu ha
  have hj := J.graph
  have hd : Definable2 V R := by
    unfold R atChild
    zfdef [Deck.def_apply (V := V)]
    all_goals exact fun _ ha _ hb ↦ apply_mem ha hb
  have he (i) (_ : i ∈ ZFSet.omega) : ∃ b ∈ U, R i b := by
    by_cases hc : ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, i = J.atChild n k
    · obtain ⟨n, hn, k, hk, rfl⟩ := hc
      refine ⟨_, apply_mem_codomain (func hu (h n hn)) hk, fun e ↦ (J.ne_zero n k e).elim,
        fun m hm j hj' e ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := J.coord_inj hn hk hm hj' e
      rfl
    exact ⟨a, ha, fun _ ↦ rfl, fun n hn k hk e ↦ (hc ⟨n, hn, k, hk, e⟩).elim⟩
  obtain ⟨x, hx, hX, h'⟩ := Singular.select_rel omega_mem hu hd he
  exact ⟨x, (mem_funsIn omega_mem hu).mpr ⟨hx, hX⟩,
    (h' _ _ (CohenSymmetry.graph hX ZFSet.omega_zero)).1 rfl, fun n hn k hk ↦
      ((h' _ _ (CohenSymmetry.graph hX (J.coord hn hk))).2 _ hn _ hk rfl).symm⟩

/-- Realise a prescribed nonempty countable set of children. -/
theorem graft (hu : U ∈ V) (ha : a ∈ U) (hy : Y ∈ V) (hc : IsCountableIn V Y)
    (hb : b ∈ Y) (hs : Y ⊆ raw V U) :
    ∃ x ∈ raw V U, apply x ∅ = a ∧ ∀ y, J.Kid U x y ↔ y ∈ Y := by
  obtain ⟨f, hf, hF, ho⟩ := hasSurjectionIn_of_hasInjectionIn hy omega_mem hb hc
  have hl (n) (hn : n ∈ ZFSet.omega) := apply_mem_codomain hF hn
  obtain ⟨x, hx, he, hk⟩ := J.assemble hu ha hf fun _ hn ↦ hs (hl _ hn)
  refine ⟨x, hx, he, fun y ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨hy', n, hn, h⟩
    rw [J.unique hu hy' (hs (hl n hn)) h (hk n hn)]
    exact hl n hn
  intro h
  obtain ⟨n, hn, hny⟩ := ho _ h
  exact ⟨hs h, n, hn, apply_eq_of_mem (isFunction_of_isFunc hF) hny ▸ hk n hn⟩

end Slots

end TopologyByExample.Forcing.LevelSelection
