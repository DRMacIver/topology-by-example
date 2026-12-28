/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ColorStep
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Compatible colorings on a compact exhaustion

Color the next compact set while fixing the previous one. The values
eventually stabilize on a neighborhood of each point, and hence give
a continuous limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology

variable {X : Type*} [TopologicalSpace X]

theorem glue_on_exhaustion {Y : Type*} [TopologicalSpace Y]
    (K : CompactExhaustion X) (c : ℕ → X → Y)
    (hc : ∀ n, Continuous (c n)) (hs : ∀ n, EqOn (c (n + 1)) (c n) (K n)) :
    ∃ f : X → Y, Continuous f ∧ ∀ n, EqOn f (c n) (K n) := by
  let f := fun x ↦ c (K.find x) x
  have hf : ∀ n, EqOn f (c n) (K n) := by
    intro n x hx
    have h := K.mem_iff_find_le.mp hx
    clear hx
    induction h with
    | refl => rfl
    | @step m h ih => exact ih.trans (hs m (K.mem_iff_find_le.mpr h)).symm
  refine ⟨f, continuous_iff_continuousAt.mpr ?_, hf⟩
  intro x
  obtain ⟨n, hn⟩ := K.exists_mem_nhds x
  exact (hc n).continuousAt.congr (Filter.EventuallyEq.symm
    (Filter.eventually_of_mem hn fun _ h ↦ hf n h))

variable [ZeroDimensionalSpace X] [T2Space X] {p q : Coordinate → X}

theorem Matching.color_exhaustion (h : Matching p q)
    (hc : IsClosed (range (pair p q))) (hd : IsDiscrete (range (pair p q)))
    (K : CompactExhaustion X) (h0 : K 0 = ∅) (b : Bits) :
    ∃ c : ℕ → X → Scalar, (∀ n, Continuous (c n)) ∧ (∀ n, Correct p q b (K n) (c n)) ∧
      ∀ n, EqOn (c (n + 1)) (c n) (K n) := by
  let State := fun n ↦ {f : X → Scalar // Continuous f ∧ Correct p q b (K n) f}
  have hstart : Correct p q b (K 0) 0 := by
    rw [h0]
    exact fun _ hi ↦ False.elim hi.1
  let a : State 0 := ⟨0, continuous_const, hstart⟩
  have hs : ∀ n, ∀ f : State n, ∃ g : State (n + 1), EqOn g.val f.val (K n) := by
    intro n f
    obtain ⟨g, hg, ho, he⟩ := h.extend hc hd (K.isCompact n).isClosed (K.isCompact (n + 1))
      f.property.1 f.property.2
    exact ⟨⟨g, hg, ho⟩, he⟩
  choose step he using hs
  let F : ∀ n, State n := Nat.rec (motive := State) a step
  exact ⟨fun n ↦ (F n).val, fun n ↦ (F n).property.1, fun n ↦ (F n).property.2,
    fun n ↦ he n (F n)⟩

theorem Matching.all_cuts [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X]
    (h : Matching p q) (hc : IsClosed (range (pair p q))) (hd : IsDiscrete (range (pair p q))) :
    cutSet p q = univ := by
  apply Set.eq_univ_of_forall
  intro b
  let K := (CompactExhaustion.choice X).shiftr
  obtain ⟨c, hc, ho, hs⟩ := h.color_exhaustion hc hd K rfl b
  obtain ⟨f, hf, he⟩ := glue_on_exhaustion K c hc hs
  refine ⟨f, hf, funext fun i ↦ ?_⟩
  let n := max (K.find (p i)) (K.find (q i))
  have hp : p i ∈ K n := K.mem_iff_find_le.mpr (le_max_left _ _)
  have hq : q i ∈ K n := K.mem_iff_find_le.mpr (le_max_right _ _)
  rw [delta, he n hp, he n hq]
  exact ho n i ⟨hp, hq⟩

end TopologyByExample.ConnectedCuts.Boolean
