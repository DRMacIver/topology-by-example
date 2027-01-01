/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Countable
public import TopologyByExample.Theorems.Transversal.Product.Network
public import TopologyByExample.Theorems.Transversal.Product.Threshold
public import TopologyByExample.Theorems.Transversal.Product.Three
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Two factors with common convergence on the labelled grid

The first has a countable k-network. The second passes the partial
dichotomy in every finite power. In the product the two families of
tests apply concurrently, giving the obstruction on the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

/-- The grid with tests at the paths of finite support. -/
def First := D

/-- The grid with tests at the paths of infinite support. -/
def Second (_f : BoundingIndex → ℕ → ℕ) := D

instance : TopologicalSpace First := first
instance : Countable First := inferInstanceAs (Countable D)
instance : T2Space First := Apex.hausdorff origin Confined
instance : FrechetUrysohnSpace First := Apex.frechet origin Confined
instance : AlmostDiscreteSpace First :=
  Apex.almost origin Confined (confined_fibre origin.1) (fibre_infinite _)
instance : CountableKNetwork First := first_network

instance (f) : TopologicalSpace (Second f) := second f
instance (f) : Countable (Second f) := inferInstanceAs (Countable D)
instance (f) : T2Space (Second f) := Apex.hausdorff origin (Bounded f)
instance (f) : FrechetUrysohnSpace (Second f) := Apex.frechet origin (Bounded f)
instance (f) : AlmostDiscreteSpace (Second f) :=
  Apex.almost origin (Bounded f) (bounded_fibre origin.1) (fibre_infinite _)

variable {f : BoundingIndex → ℕ → ℕ}

theorem first_all (x : First) : AllRowsAt x := allRowsAt_of_csStar CountableKNetwork.csStar x

theorem first_partial : PartialTransversalDichotomy First := first_both.2

theorem second_all (hf : Scale f) (x : Second f) : AllRowsAt x := by
  intro s hs ht
  change D at x
  by_cases hx : x = origin
  · subst x
    exact all_rows hf hs ht
  have ho : IsOpen ({x} : Set (Second f)) := Apex.isolated origin (Bounded f) x hx
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton _))).elim

theorem second_partial (hf : Scale f) : PartialTransversalDichotomy (Second f) := by
  let e (a : Second f) (_ : Unit) := a
  have h : LeftInverse (fun t : Unit → Second f ↦ t ()) e := fun _ ↦ rfl
  have hp : PartialTransversalDichotomy (Unit → Second f) := partial_power hf Unit
  exact hp.of_embedding (h.isEmbedding (continuous_apply _) (continuous_pi fun _ ↦ continuous_id))

theorem product_failure (hf : Scale f) : ¬PartialTransversalDichotomy (First × Second f) := by
  let p : D → First := id
  let q : D → Second f := id
  intro h
  refine failure hf (p := p) (q := q) injective_id injective_id ?_ ?_
    (h.out (p origin, q origin))
  · intro A
    change @Converges D first origin (id '' A) ↔ _
    rw [image_id]
    exact first_iff
  intro A
  change @Converges D (second f) origin (id '' A) ↔ _
  rw [image_id]
  exact second_iff

theorem first_not_four : ¬Space .four First := by
  obtain ⟨f, hf⟩ := exists_scale
  intro h
  apply product_failure hf
  have hp := (second_partial hf).prod_of_three (three_of_four_partial h first_partial)
  exact (partialTransversalDichotomy_iff (Homeomorph.prodComm First (Second f))).mpr hp

theorem second_not_four (hf : Scale f) : ¬Space .four (Second f) :=
  fun h ↦ product_failure hf (first_partial.prod_of_three (three_of_four_partial h
    (second_partial hf)))

/-- A power of any infinite index set contains the countable power. -/
theorem countable_of_infinite_power {X I : Type} [TopologicalSpace X] [Infinite I]
    (h : PartialTransversalDichotomy (I → X)) : PartialTransversalDichotomy (ℕ → X) := by
  let e := Infinite.natEmbedding I
  let f (t : ℕ → X) (i : I) := t (invFun e i)
  let g (s : I → X) (n : ℕ) := s (e n)
  have hl : LeftInverse g f := fun t ↦ funext fun n ↦ congrArg t (leftInverse_invFun e.injective n)
  exact h.of_embedding (hl.isEmbedding (continuous_pi fun n ↦ continuous_apply (e n))
    (continuous_pi fun i ↦ continuous_apply (invFun e i)))

/-- The exact power spectrum of the second space for the partial dichotomy. -/
theorem partial_power_iff (hf : Scale f) (I : Type) :
    PartialTransversalDichotomy (I → Second f) ↔ Finite I := by
  refine ⟨fun h ↦ ?_, fun _ ↦ partial_power hf I⟩
  by_contra hi
  have : Infinite I := not_finite_iff_infinite.mp hi
  exact countable_obstruction hf ((countable_of_infinite_power h).out (fun _ ↦ origin))

end TopologyByExample.Alpha.Transversal.Paths
