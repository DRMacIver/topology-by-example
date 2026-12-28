/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Spaces.Pseudocircle

/-!
# Two increasing rays with common lower points

Each lower point lies below both rays from its own index onward.
The principal upper sets form a point-finite base, and every disjoint
family of nonempty open sets has at most two members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwinRays

/-- Two copies of ℕ above a common antichain. -/
inductive Space
  /-- A minimal point. -/
  | low (n : ℕ)
  /-- A point of one of the two increasing rays. -/
  | ray (b : Bool) (n : ℕ)
  deriving Countable

open Space

instance : Nontrivial Space := ⟨low 0, low 1, by simp⟩

/-- Comparisons within each ray and between a lower point and either ray. -/
def below : Space → Space → Prop
  | low n, low m => n = m
  | low n, ray _ m => n ≤ m
  | ray _ _, low _ => False
  | ray b n, ray c m => b = c ∧ n ≤ m

instance : PartialOrder Space where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z := by cases x <;> cases y <;> cases z <;> simp [below] <;> grind
  le_antisymm x y := by cases x <;> cases y <;> simp [below] <;> grind

instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

private theorem finite_below (x : Space) : (Iic x).Finite := by
  cases x with
  | low n =>
    refine (finite_singleton (low n)).subset ?_
    rintro (m | ⟨b, m⟩) h
    · exact congrArg low (show m = n from h)
    contradiction
  | ray b n =>
    refine (((finite_Iic n).image low).union ((finite_Iic n).image (ray b))).subset ?_
    rintro (m | ⟨c, m⟩) h
    · exact Or.inl ⟨m, h, rfl⟩
    obtain ⟨rfl, hle⟩ := (show c = b ∧ m ≤ n from h)
    exact Or.inr ⟨m, hle, rfl⟩

/-- The principal upper sets form a point-finite base. -/
theorem pointFinite : HasPointFiniteBase Space := by
  refine ⟨range Ici, isTopologicalBasis_of_isOpen_of_nhds
    (forall_mem_range.mpr fun x ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    (fun x _ hx ho ↦ ⟨_, mem_range_self x, self_mem_Ici,
      fun _ hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho hy hx⟩), fun x ↦ ?_⟩
  refine ((finite_below x).image Ici).subset ?_
  rintro _ ⟨⟨y, rfl⟩, h⟩
  exact ⟨y, h, rfl⟩

/-- Every point can be reached along one of the rays from the first lower point. -/
theorem pathConnected : PathConnectedSpace Space := by
  have joined {x y : Space} (h : x ≤ y) : Joined x y :=
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).joinedIn
      (mem_univ _) (mem_univ _)).joined.symm
  have reach (x : Space) : Joined (low 0) x := by
    cases x with
    | low n =>
      have hx : low n ≤ ray false n := Nat.le_refl _
      exact (joined (show low 0 ≤ ray false n from Nat.zero_le _)).trans (joined hx).symm
    | ray b n => exact joined (show low 0 ≤ ray b n from Nat.zero_le _)
  exact ⟨inferInstance, fun x y ↦ (reach x).symm.trans (reach y)⟩

/-- Every pair of points is joined by a path. -/
theorem pathPreconnected : PathPreconnectedSpace Space := ⟨pathConnected.joined⟩

/-- Two open sets meeting the same ray intersect. -/
theorem few_regularOpens : CountablyManyRegularOpenSets Space := by
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  have hit (i) : ∃ b n, ray b n ∈ U i := by
    obtain ⟨x, hx⟩ := hn i
    cases x with
    | ray _ _ => exact ⟨_, _, hx⟩
    | low n =>
      exact ⟨false, n, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho i)
        (show low n ≤ ray false n from Nat.le_refl _) hx⟩
  choose b n hb using hit
  have hi : Function.Injective b := by
    intro i j hij
    by_contra hne
    have hs (i m) (h : n i ≤ m) : ray (b i) m ∈ U i :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho i)
        (show ray (b i) (n i) ≤ ray (b i) m from ⟨rfl, h⟩) (hb i)
    have hx := hs i _ (le_max_left (n i) (n j))
    rw [hij] at hx
    exact disjoint_left.mp (hd hne) hx (hs j _ (le_max_right (n i) _))
  exact infinite_range_of_injective hi (Set.toFinite _)

end TopologyByExample.TwinRays
