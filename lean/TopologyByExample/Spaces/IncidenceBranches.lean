/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Superconnected incidence space with open branches

Each branch is ordered by inclusion of finite labels. For each
finite set of branches add a minimal point below a tail in each
of them. Every principal upset meets only finitely many branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.IncidenceBranches

/-- A nonempty finite set of branch indices. -/
abbrev Face := {s : Finset ℕ // s.Nonempty}

/-- A minimal point under each finite group of branches, and finitely labelled points. -/
inductive Space
  /-- A point below all sufficiently large labels in the selected branches. -/
  | face (s : Face)
  /-- A point on a branch. -/
  | branch (i : ℕ) (s : Finset ℕ)
  deriving Countable

open Space

instance : Nontrivial Space := ⟨branch 0 ∅, branch 1 ∅, by simp⟩

/-- The order governing the upper topology. -/
def below : Space → Space → Prop
  | face s, face t => s = t
  | face s, branch i t => i ∈ s.val ∧ s.val ⊆ t
  | branch _ _, face _ => False
  | branch i s, branch j t => i = j ∧ s ⊆ t

instance : PartialOrder Space where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z := by
    intro h k
    cases x <;> cases y <;> cases z <;> simp only [below] at *
    · exact h.trans k
    · exact h.symm ▸ k
    · exact ⟨k.1 ▸ h.1, h.2.trans k.2⟩
    exact ⟨h.1.trans k.1, h.2.trans k.2⟩
  le_antisymm x y := by
    intro h k
    cases x <;> cases y <;> simp only [below] at *
    · exact congrArg face h
    exact congrArg₂ branch h.1 (Finset.Subset.antisymm h.2 k.2)

instance : TopologicalSpace Space := Topology.upperSet _

instance : Topology.IsUpperSet Space := ⟨rfl⟩

private theorem finite_below (x : Space) : (Iic x).Finite := by
  cases x with
  | face s =>
    refine (finite_singleton (face s)).subset ?_
    rintro (t | ⟨i, t⟩) h
    · exact congrArg face h
    contradiction
  | branch i s =>
    have h := s.powerset.finite_toSet
    refine (((h.preimage (Subtype.val_injective (p := Finset.Nonempty)).injOn).image
      face).union (h.image (branch i))).subset ?_
    rintro (t | ⟨j, t⟩) ht
    · exact Or.inl ⟨t, Finset.mem_powerset.mpr ht.2, rfl⟩
    obtain ⟨rfl, hts⟩ := ht
    exact Or.inr ⟨t, Finset.mem_powerset.mpr hts, rfl⟩

/-- Each point belongs to only finitely many principal upsets. -/
theorem pointFinite : HasPointFiniteBase Space := by
  apply HasPointFiniteBase.of_finite_closure
  intro x
  rw [Topology.IsUpperSet.closure_singleton]
  exact finite_below x

private theorem contains_branch {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ i s, branch i s ∈ U := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | branch i s => exact ⟨i, s, hx⟩
  | face s =>
    obtain ⟨i, hi⟩ := s.property
    exact ⟨i, s.val, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho
      (show face s ≤ branch i s.val from ⟨hi, Finset.Subset.refl _⟩) hx⟩

instance : SuperconnectedSpace Space where
  meet S hf hn ho := by
    classical
    choose i s h using fun U : S ↦ contains_branch (ho U U.property).1 (ho U U.property).2
    have : Finite S := hf.to_subtype
    let A := (finite_range i).toFinset
    have hm (U : S) : i U ∈ A := (finite_range i).mem_toFinset.mpr (mem_range_self _)
    obtain ⟨W, hw⟩ := hn
    let F : Face := ⟨A, _, hm ⟨W, hw⟩⟩
    refine ⟨face F, fun U hu ↦ ?_⟩
    let V : S := ⟨U, hu⟩
    let z := branch (i V) (s V ∪ A)
    have hz : branch (i V) (s V) ≤ z := ⟨rfl, Finset.subset_union_left⟩
    have hfz : face F ≤ z := ⟨hm V, Finset.subset_union_right⟩
    have hzU := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho U hu).1 hz (h V)
    exact closure_mono (singleton_subset_iff.mpr hzU)
      (Topology.IsUpperSet.specializes_iff_le.mpr hfz).mem_closure

private def support : Space → Finset ℕ
  | face s => s.val
  | branch i _ => {i}

private theorem mem_support {x : Space} {i : ℕ}
    (h : (Ici x ∩ Ici (branch i ∅)).Nonempty) : i ∈ support x := by
  obtain ⟨z, hz, hi⟩ := h
  cases z with
  | face s => contradiction
  | branch j s =>
    obtain ⟨rfl, _⟩ := hi
    cases x with
    | face t => exact hz.1
    | branch k t => exact Finset.mem_singleton.mpr hz.1.symm

/-- The infinitely many open branches form a locally finite family. -/
theorem not_feeblyCompact : ¬ FeeblyCompactSpace Space := by
  intro h
  have ho (x : Space) : IsOpen (Ici x) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  obtain ⟨x, hx⟩ := h (fun i ↦ Ici (branch i ∅)) (fun _ ↦ ho _) fun _ ↦ nonempty_Ici
  have hf := (hx _ ((ho x).mem_nhds self_mem_Ici)).mono fun _ h ↦ mem_support h
  obtain ⟨n, hn⟩ := (support x).finite_toSet.bddAbove
  obtain ⟨m, hm, hmx⟩ := frequently_atTop.mp hf (n + 1)
  exact Nat.not_succ_le_self n (hm.trans (hn hmx))

end TopologyByExample.IncidenceBranches
