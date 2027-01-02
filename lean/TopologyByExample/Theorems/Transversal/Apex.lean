/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.FrechetSequentialSets
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Prescribing convergent sets at a single point

A test by a decreasing sequence with empty intersection passes from
the prescribed sets to every set converging to the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

namespace Apex

variable {X : Type*} (o : X) (P : Set X → Prop)

/-- Only the distinguished point has a neighbourhood condition. -/
@[instance_reducible] def top : TopologicalSpace X where
  IsOpen U := o ∈ U → ∀ S, P S → (S \ U).Finite
  isOpen_univ := fun _ S _ ↦ by rw [sdiff_univ]; exact finite_empty
  isOpen_inter U V hu hv := by
    intro ho S hS
    rw [sdiff_inter]
    exact (hu ho.1 S hS).union (hv ho.2 S hS)
  isOpen_sUnion T ht := by
    rintro ⟨U, hu, ho⟩ S hS
    exact (ht U hu ho S hS).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

theorem isolated (x : X) (hx : x ≠ o) : @IsOpen X (top o P) {x} :=
  fun ho ↦ (hx (Eq.symm ho)).elim

theorem hausdorff : @T2Space X (top o P) := by
  let := top o P
  have hc (x : X) : IsOpen ({x}ᶜ : Set X) :=
    fun _ _ _ ↦ (finite_singleton x).subset fun _ hy ↦ not_not.mp hy.2
  constructor
  intro x y h
  by_cases hx : x = o
  · exact ⟨{y}ᶜ, {y}, hc y, isolated o P y (fun he ↦ h (hx.trans he.symm)),
      h, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, isolated o P x hx, hc x, rfl, h.symm, disjoint_compl_right⟩

theorem frechet : @FrechetUrysohnSpace X (top o P) :=
  @frechet_of_converging_sets X (top o P) o P fun _ ↦ Iff.rfl

theorem almost {A : Set X} (ha : P A) (hi : A.Infinite) :
    @AlmostDiscreteSpace X (top o P) := by
  let := top o P
  exact ⟨o, fun ho ↦ hi ((ho rfl _ ha).of_sdiff (finite_singleton _)), isolated o P⟩

theorem converges {A : Set X} (ha : P A) : @Converges X (top o P) o A := by
  let := top o P
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (ho hx A ha).subset (sdiff_subset_sdiff_right hv)

/-- If the prescribed sets avoid some member of a decreasing sequence,
then so does any set converging to the distinguished point. -/
theorem misses {A : Set X} (ha : @Converges X (top o P) o A)
    (E : ℕ → Set X) (hm : Antitone E) (he : ∀ x, ∃ n, x ∉ E n)
    (hp : ∀ B, P B → ∃ n, Disjoint B (E n)) :
    ∃ n, Disjoint A (E n) := by
  let := top o P
  by_contra! hn
  choose p hA hE using fun n ↦ not_disjoint_iff.mp (hn n)
  let U := (range p)ᶜ ∪ {o}
  have ho : IsOpen U := by
    intro _ B hb
    obtain ⟨n, h⟩ := hp B hb
    refine ((finite_Iio n).image p).subset fun y hy ↦ ?_
    obtain ⟨m, rfl⟩ := not_not.mp (fun h ↦ hy.2 (.inl h) : ¬y ∉ range p)
    exact ⟨m, show m < n from lt_of_not_ge fun hmn ↦
      disjoint_left.mp h hy.1 (hm hmn (hE m)), rfl⟩
  have hf : (range p).Finite := by
    refine ((ha U (ho.mem_nhds (.inr rfl))).union (finite_singleton o)).subset ?_
    rintro _ ⟨n, rfl⟩
    by_cases h : p n = o
    · exact .inr h
    exact .inl ⟨hA n, not_or.mpr ⟨not_not.mpr (mem_range_self n), h⟩⟩
  have hv (x : X) (_ : x ∈ range p) : ∀ᶠ n in atTop, x ∉ E n := by
    obtain ⟨k, hk⟩ := he x
    exact (eventually_ge_atTop k).mono fun _ hl h ↦ hk (hm hl h)
  obtain ⟨n, h⟩ := (hf.eventually_all.mpr hv).exists
  exact h (p n) (mem_range_self n) (hE n)

end Apex

end TopologyByExample.Alpha.Transversal
