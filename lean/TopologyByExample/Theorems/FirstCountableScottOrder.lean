/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstCountableScottSobriety
import Mathlib.Data.Nat.Pairing

/-!
# First countability and local compactness for the Scott topology of a poset

The order statements here use Mathlib's Scott topology, with no bottom
element assumed. For the question about sequences we only need an upper
bound for each increasing sequence. Given a sequence converging to every
point, use the countable neighbourhood bases at its terms as dense open
sets. The increasing choice then converges to every point as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [IsScott X univ]

/-- The specialisation order of the Scott topology is the given order. -/
theorem specLE_iff_le {x y : X} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, IsScott.closure_singleton, mem_Iic]

/-- The Scott topology of a poset is the Scott topology for its
specialisation order. -/
theorem scottTopologySpace : ScottTopologySpace X := by
  have he : specializationPreorder X = (inferInstance : Preorder X) :=
    Preorder.ext fun _ _ ↦ specializes_iff_mem_closure.trans specLE_iff_le
  apply scottTopologySpace_iff_isScott.mpr
  rw [he]
  infer_instance

/-- A dcpo with its Scott topology is a d-space. Only nonempty
directed sets are required to have suprema. -/
theorem dSpace (dcpo : ∀ D : Set X, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ x, IsLUB D x) :
    DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    have dir := hd.mono fun _ _ h ↦ specLE_iff_le.mp h
    obtain ⟨x, hx⟩ := dcpo D hn dir
    refine ⟨x, ⟨fun _ hy ↦ specLE_iff_le.mpr (hx.1 hy), fun y hy ↦ specLE_iff_le.mpr
      (hx.2 (fun z hz ↦ specLE_iff_le.mp (hy z hz)))⟩, ?_⟩
    exact IsScott.dirSupClosed_of_isClosed isClosed_closure subset_closure hn dir hx

/-- Any upper bound of a sequence converging to every point is greatest. -/
theorem isTop_of_bound {p : ℕ → X} (hp : ∀ x, Tendsto p atTop (𝓝 x))
    {z : X} (hz : z ∈ upperBounds (range p)) : IsTop z := by
  intro x
  apply specLE_iff_le.mp
  exact isClosed_closure.mem_of_tendsto (hp x)
    (Eventually.of_forall fun i ↦ specLE_iff_le.mpr (hz (mem_range_self i)))

variable [FirstCountableTopology X] [LocallyCompactSpace X]

/-- An increasing sequence can have the same universal convergence.
It need not be a subsequence of the given sequence. -/
theorem monotone_universal {p : ℕ → X} (hp : ∀ x, Tendsto p atTop (𝓝 x)) :
    ∃ q : ℕ → X, Monotone q ∧ ∀ x, Tendsto q atTop (𝓝 x) := by
  have : ScottTopologySpace X := scottTopologySpace
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  let G (n : ℕ) := B.nbhd (p (Nat.pairEquiv.symm n).1) (Nat.pairEquiv.symm n).2
  have ho (n) : IsOpen (G n) := B.isOpen _ _
  have hd (n) : Dense (G n) := by
    have he : ∀ᶠ i in atTop, p i ∈ G n :=
      (hp _).eventually ((ho n).mem_nhds (B.mem _ _))
    exact fun x ↦ isClosed_closure.mem_of_tendsto (hp x) (he.mono fun _ hi ↦ subset_closure hi)
  obtain ⟨q, -, hq, hle⟩ := exists_chain G ho hd isOpen_univ ⟨p 0, mem_univ _⟩
  have hm : Monotone q := monotone_nat_of_le_succ fun n ↦ specLE_iff_le.mp (hle n)
  refine ⟨q, hm, fun x ↦ tendsto_nhds.mpr fun V hv hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := ((hp x).eventually (hv.mem_nhds hx)).exists
  obtain ⟨j, hj⟩ := B.small _ V hv hi
  let n := Nat.pairEquiv (i, j)
  have hn : G n ⊆ V := by
    simpa only [G, n, Equiv.symm_apply_apply] using hj
  exact (eventually_ge_atTop n).mono fun k hk ↦
    IsScott.isUpperSet_of_isOpen (D := univ) hv (hm hk) (hn (hq n))

/-- Under universal convergence, a greatest point exists if and only
if increasing sequences have upper bounds. In particular the latter
assumption rules out an unbounded universally converging sequence. -/
theorem greatest_iff_monotone_bounded {p : ℕ → X} (hp : ∀ x, Tendsto p atTop (𝓝 x)) :
    (∃ z : X, IsTop z) ↔ ∀ q : ℕ → X, Monotone q → BddAbove (range q) := by
  constructor
  · rintro ⟨z, hz⟩ q _
    exact ⟨z, fun _ _ ↦ hz _⟩
  · intro h
    obtain ⟨q, hq, he⟩ := monotone_universal hp
    obtain ⟨z, hz⟩ := h q hq
    exact ⟨z, isTop_of_bound he hz⟩

/-- Sobriety stated solely with the given partial order and Mathlib's
topology. Each irreducible closed set is a unique principal ideal. -/
theorem irreducible_closed_iff_principal
    (dcpo : ∀ D : Set X, D.Nonempty → DirectedOn (· ≤ ·) D → ∃ x, IsLUB D x) (A : Set X) :
    IsIrreducible A ∧ IsClosed A ↔ ∃! z : X, A = Iic z := by
  have : ScottTopologySpace X := scottTopologySpace
  have : DSpace X := dSpace dcpo
  have : SoberSpace X := soberSpace
  constructor
  · rintro ⟨hi, hc⟩
    obtain ⟨z, hz⟩ := QuasiSober.sober hi hc
    have he : A = Iic z := hz.def.symm.trans IsScott.closure_singleton
    exact ⟨z, he, fun y hy ↦ Iic_injective (hy.symm.trans he)⟩
  · rintro ⟨z, rfl, -⟩
    rw [← IsScott.closure_singleton]
    exact ⟨isIrreducible_singleton.closure, isClosed_closure⟩

end TopologyByExample.FirstCountableScott
