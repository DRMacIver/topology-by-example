/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Space
public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Basic
import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Pulling a convergent set back to a slice of a power

Fix the coordinates off a set J and require the remaining
coordinates to avoid the distinguished point. On this slice
convergence at the centre gives the finite fibres needed to
apply the theorem for tuples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

variable {I : Type} {f : BoundingIndex → ℕ → ℕ} (x : I → D)

/-- The coordinates at which an entry may vary near the centre. -/
abbrev Active := {J : Set I // J ⊆ {i | x i = origin}}

open Classical in
/-- Fill in the fixed coordinates. -/
noncomputable def fill (J : Active x) (a : (J.val → D)) (i : I) : D :=
  if hi : i ∈ J.val then a ⟨i, hi⟩ else x i

/-- Pull back a set to the slice changing precisely the entries in J. -/
def trace (J : Active x) (A : Set (I → D)) : Set (J.val → D) :=
  {a | fill x J a ∈ A ∧ ∀ j, a j ≠ origin}

theorem fill_apply (J : Active x) (a : J.val → D) (i : J.val) :
    fill x J a i = a i := dite_eq_left i.property

theorem fill_injective (J : Active x) : Injective (fill x J) := by
  intro a b h
  funext i
  rw [← fill_apply x J a i, h, fill_apply]

/-- A neighbourhood on which the coordinates away from the origin are fixed,
for a finite power. -/
def fixed : Set (I → D) := {y | ∀ i, x i ≠ origin → y i = x i}

theorem covered {y : I → D} (hy : y ∈ fixed x) :
    ∃ (J : Active x) (a : J.val → D), fill x J a = y ∧ ∀ j, a j ≠ origin := by
  let J : Active x := ⟨{i | y i ≠ x i}, fun i hi ↦
    show x i = origin from not_not.mp fun he ↦ hi (hy i he)⟩
  refine ⟨J, fun i ↦ y i, ?_, fun j h ↦ j.property (h.trans (J.property j.property).symm)⟩
  funext i
  by_cases hi : i ∈ J.val
  · exact dite_eq_left hi
  rw [fill, dite_eq_right hi]
  exact (not_not.mp hi).symm

/-- The power of the second topology. -/
@[instance_reducible] def power (f : BoundingIndex → ℕ → ℕ) (I : Type) :
    TopologicalSpace (I → D) :=
  let := second f
  inferInstance

theorem bounded_trace {A : Set (I → D)} (ha : @Converges (I → D) (power f I) x A)
    (J : Active x) : BoundedTuples f (trace x J A) := by
  let := second f
  have : T2Space D := Apex.hausdorff origin (Bounded f)
  intro j
  have fin (U : Set D) (hu : U ∈ 𝓝 origin) :
      {a ∈ trace x J A | a j ∉ U}.Finite := by
    have h : U ∈ 𝓝 (x j) := by rwa [show x j = origin from J.property j.property]
    have hv : eval j.val ⁻¹' U ∈ 𝓝 x := (continuous_apply j.val).continuousAt h
    refine ((ha _ hv).preimage (fill_injective x J).injOn).subset ?_
    exact fun a h ↦ ⟨h.1.1, fun he ↦ h.2 ((fill_apply x J a j) ▸
      (show fill x J a j ∈ U from he))⟩
  constructor
  · apply second_iff.mp
    intro U hu
    refine ((fin U hu).image fun a ↦ a j).subset ?_
    rintro _ ⟨⟨a, ha, rfl⟩, h⟩
    exact ⟨a, ⟨ha, h⟩, rfl⟩
  intro d
  by_cases h : d = origin
  · exact finite_empty.subset fun a ha ↦ (ha.1.2 j (ha.2.trans h)).elim
  exact (fin {d}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm h))).subset
    fun _ ha ↦ ⟨ha.1, not_not.mpr ha.2⟩

theorem converges_fill {J : Active x} {A : Set (J.val → D)} (ha : BoundedTuples f A) :
    @Converges (I → D) (power f I) x (fill x J '' A) := by
  let := second f
  apply converges_pi
  intro i U hu
  by_cases hi : i ∈ J.val
  · let j : J.val := ⟨i, hi⟩
    have hv : U ∈ 𝓝 origin := by rwa [show x i = origin from J.property hi] at hu
    have hf := second_iff.mpr (ha j).1 U hv
    refine ((hf.biUnion fun d _ ↦ (ha j).2 d).image (fill x J)).subset ?_
    rintro _ ⟨⟨a, h, rfl⟩, hn⟩
    refine ⟨a, mem_iUnion₂.mpr ⟨a j, ⟨mem_image_of_mem _ h, ?_⟩, h, rfl⟩, rfl⟩
    change fill x J a i ∉ U at hn
    rwa [show fill x J a i = a j from dite_eq_left hi] at hn
  refine finite_empty.subset ?_
  rintro _ ⟨⟨a, h, rfl⟩, hn⟩
  exact hn (show fill x J a i ∈ U by rw [fill, dite_eq_right hi]; exact mem_of_mem_nhds hu)

theorem almost_fixed [Finite I] {A : Set (I → D)}
    (ha : @Converges (I → D) (power f I) x A) : (A \ fixed x).Finite := by
  let := second f
  have ho := Apex.isolated origin (Bounded f)
  have h (i : I) (_ : i ∈ {i | x i ≠ origin}) :
      (A \ eval i ⁻¹' {x i}).Finite :=
    ha _ ((continuous_apply i).continuousAt ((ho _ ‹x i ≠ origin›).mem_nhds rfl))
  refine ((toFinite _).biUnion h).subset ?_
  intro a hae
  obtain ⟨i, hi, hn⟩ := not_forall.mp hae.2 |>.imp fun _ ↦ not_imp.mp
  exact mem_iUnion₂.mpr ⟨i, hi, hae.1, hn⟩

end TopologyByExample.Alpha.Transversal.Paths
