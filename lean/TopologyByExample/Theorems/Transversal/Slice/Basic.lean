/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProper
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A countable Fréchet space with a finiteness test on each slice

The isolated points are triples (n,k,m). At each fixed n a converging set
can use only finitely many k. Any number of m are allowed. Neighbourhoods
of the added point omit sets orthogonal to all such converging sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal.Slice

/-- The discrete part of the space. -/
abbrev D := (ℕ × ℕ) × ℕ

/-- Only finitely many second coordinates occur at each fixed first coordinate. -/
def Good (A : Set D) : Prop :=
  ∀ n, {k | ∃ m, ((n, k), m) ∈ A}.Finite

/-- A neighbourhood can omit a set meeting every good set only finitely. -/
def ideal : IdealPoint.System D where
  Small E := ∀ A, Good A → (E ∩ A).Finite
  empty := fun _ _ ↦ finite_empty.inter_of_left _
  single := fun _ _ _ ↦ (finite_singleton _).inter_of_left _
  mono := fun h e A ha ↦ (e A ha).subset (inter_subset_inter_left _ h)
  union := by
    intro E F hE hF A ha
    rw [union_inter_distrib_right]
    exact (hE A ha).union (hF A ha)
  countable := fun _ ↦ to_countable _

/-- The one-point extension of the grid. -/
abbrev Space := ideal.Domain

/-- The distinguished point. -/
abbrev x : Space := ideal.star

/-- The inclusion of the grid of isolated points. -/
abbrev p : D → Space := ideal.point

/-- Distinct triples represent distinct points. -/
theorem injective : Injective p := ideal.injective

/-- The added point is outside the grid. -/
theorem point_ne (d : D) : p d ≠ x := ideal.point_ne d

/-- All points other than the distinguished point are isolated. -/
theorem isolated (z : Space) (hz : z ≠ x) : IsOpen ({z} : Set Space) :=
  ideal.isolated z hz

/-- Good sets are orthogonal to every omitted set. -/
theorem Good.orthogonal {A : Set D} (h : Good A) : ideal.Orthogonal A := by
  intro E he
  rw [inter_comm]
  exact he A h

/-- At a fixed first coordinate, selecting one point for each occurring
second coordinate gives a set that a neighbourhood can omit. -/
theorem good_of_orthogonal {A : Set D} (h : ideal.Orthogonal A) : Good A := by
  intro n
  let K := {k | ∃ m, ((n, k), m) ∈ A}
  choose! m hm using fun k (hk : k ∈ K) ↦ (show ∃ m, ((n, k), m) ∈ A from hk)
  let f (k : ℕ) : D := ((n, k), m k)
  have hf : Injective f := fun _ _ he ↦ congrArg (fun d : D ↦ d.1.2) he
  have he : ideal.Small (f '' K) := by
    intro B hb
    refine ((hb n).image f).subset ?_
    rintro _ ⟨⟨k, _, rfl⟩, hk⟩
    exact ⟨k, ⟨m k, hk⟩, rfl⟩
  have hs : f '' K ⊆ A := image_subset_iff.mpr hm
  exact (finite_image_iff hf.injOn).mp ((h _ he).subset (subset_inter hs Subset.rfl))

/-- Exact convergence criterion at the added point, including finite sets. -/
theorem converges_iff (A : Set D) :
    Converges x (p '' A) ↔ ∀ n, {k | ∃ m, ((n, k), m) ∈ A}.Finite := by
  constructor
  · intro h
    apply good_of_orthogonal
    intro E he
    have ht := h _ (ideal.neighbourhood he)
    exact (ht.preimage injective.injOn).subset fun _ hz ↦
      ⟨mem_image_of_mem _ hz.1, fun hn ↦ hn (mem_image_of_mem _ hz.2)⟩
  intro h U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have he := ideal.isOpen_iff.mp ho hx
  refine ((he A h).image p).subset ?_
  rintro _ ⟨⟨d, hd, rfl⟩, hn⟩
  exact ⟨d, ⟨fun hm ↦ hn (hv hm), hd⟩, rfl⟩

/-- The space is countable. -/
theorem countable : Countable Space := ideal.countable_domain

/-- The one-point extension is Hausdorff. -/
theorem t2 : T2Space Space := inferInstance

/-- The ideal is a polar, so it coincides with its second orthogonal. -/
theorem frechet : FrechetUrysohnSpace Space :=
  ideal.frechet_iff.mpr fun _ ↦
    ⟨ideal.small_second, fun h A ha ↦ h A (Good.orthogonal ha)⟩

end TopologyByExample.Alpha.Transversal.Slice
