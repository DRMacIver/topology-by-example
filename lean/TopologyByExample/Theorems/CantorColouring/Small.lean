/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Compactness.Compact

/-!
# Splitting all Cantor copies in a small Hausdorff space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

open BernsteinRecursion

/-- The Cantor space in the form used by the partition relations. -/
abbrev Cantor := ℕ → Bool

theorem mk_cantor : #Cantor = 𝔠 := by simp [Cantor]

theorem uncountable_cantor : ¬ (univ : Set Cantor).Countable := by
  intro h
  have hh := le_aleph0_iff_set_countable.mpr h
  rw [mk_univ, mk_cantor] at hh
  exact aleph0_lt_continuum.not_ge hh

variable {X : Type} [TopologicalSpace X]

/-- Every embedded Cantor set contained in the given set meets both colours. -/
def Splits (c : X → Bool) (A : Set X) : Prop :=
  ∀ f : Cantor → X, IsEmbedding f → range f ⊆ A → ∃ x y, c (f x) ≠ c (f y)

/-- A simultaneous two-colouring for all the Cantor copies in the set. -/
def Splittable (A : Set X) : Prop := ∃ c : X → Bool, Splits c A

theorem Splittable.mono {A B : Set X} (h : Splittable A) (hs : B ⊆ A) : Splittable B := by
  obtain ⟨c, hc⟩ := h
  exact ⟨c, fun f hf h ↦ hc f hf (h.trans hs)⟩

/-- An embedding into a Hausdorff space is determined by its trace on a countable
dense set. No metrizability of the target is required. -/
theorem mk_maps [T2Space X] {A : Set X} (h : #A ≤ 𝔠) :
    #{f : Cantor → X // IsEmbedding f ∧ range f ⊆ A} ≤ 𝔠 := by
  let t : {f : Cantor → X // IsEmbedding f ∧ range f ⊆ A} → ℕ → A :=
    fun f n ↦ ⟨f.val (denseSeq Cantor n), f.property.2 (mem_range_self _)⟩
  have hi : Function.Injective t := by
    intro f g he
    exact Subtype.ext ((denseRange_denseSeq Cantor).equalizer f.property.1.continuous
      g.property.1.continuous (funext fun n ↦ congrArg Subtype.val (congrFun he n)))
  apply (mk_le_of_injective hi).trans
  rw [← power_def, mk_nat]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

/-- The Bernstein recursion on the enumerated copies. -/
theorem of_small [T2Space X] {A : Set X} (h : #A ≤ 𝔠) : Splittable A := by
  classical
  let E := {f : Cantor → X // IsEmbedding f ∧ range f ⊆ A}
  by_cases ht : Nonempty E
  · have hle : #E ≤ #Index := (mk_maps h).trans_eq cardinal_index.symm
    let g : Index → E := Function.invFun hle.some
    have hs : Function.Surjective g := Function.invFun_surjective hle.some.injective
    let C (i : Index) := range (g i).val
    have hC (i) : #(C i) = 𝔠 :=
      (mk_range_eq _ (g i).property.1.injective).trans mk_cantor
    let R := range (fun i ↦ (pairs C hC i).1)
    refine ⟨fun z ↦ decide (z ∈ R), fun f hf ha ↦ ?_⟩
    obtain ⟨i, hi⟩ := hs ⟨f, hf, ha⟩
    have he : C i = range f := congrArg (fun u : E ↦ range u.val) hi
    obtain ⟨hx, hy, -⟩ := pairs_spec C hC i
    rw [he] at hx hy
    obtain ⟨x, hx⟩ := hx
    obtain ⟨y, hy⟩ := hy
    have hn : (pairs C hC i).2 ∉ R := fun h ↦ disjoint_left.mp (disjoint_ranges C hC)
      h (mem_range_self i)
    have hm : (pairs C hC i).1 ∈ R := mem_range_self i
    exact ⟨x, y, by simp [hx, hy, hn, hm]⟩
  exact ⟨fun _ ↦ false, fun f hf ha ↦ (ht ⟨f, hf, ha⟩).elim⟩

end TopologyByExample.CantorColouring
