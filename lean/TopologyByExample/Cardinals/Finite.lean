/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Preorder.Finite
public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CardinalInvariantDefinitions

/-!
# Weight, density, π-weight and cellularity of finite spaces

Without an infinite floor these cardinal functions detect two features of a finite
topology. The weight counts distinct least neighbourhoods. The other three count
minimal nonempty open sets. In a finite T₀ space these are the number of points
and the number of isolated points respectively. The formulae include the empty space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The least cardinality of a basis, with no infinite floor. -/
noncomputable abbrev weight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topWeight X

/-- The least cardinality of a dense subset, with no infinite floor. -/
noncomputable def density (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ D : Set X, Dense D ∧ #D = κ}

/-- The least cardinality of a π-base, with no infinite floor. -/
noncomputable def piWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ B : Set (Set X), IsPiBase B ∧ #B = κ}

/-- The supremum of the sizes of cellular families, with no infinite floor. -/
noncomputable abbrev cellularity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topCellularity X

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers classical weight. -/
theorem weight_eq_max : Cardinals.weight X = max ℵ₀ (weight X) := rfl

/-- Restoring the infinite floor recovers classical density. -/
theorem density_eq_max : Cardinals.density X = max ℵ₀ (density X) := rfl

/-- Restoring the infinite floor recovers classical π-weight. -/
theorem piWeight_eq_max : Cardinals.piWeight X = max ℵ₀ (piWeight X) := rfl

/-- Restoring the infinite floor recovers classical cellularity. -/
theorem cellularity_eq_max : Cardinals.cellularity X = max ℵ₀ (cellularity X) := rfl

/-! ## Least neighbourhoods -/

section Alexandrov

variable [AlexandrovDiscrete X]

/-- The least neighbourhoods of points form a basis in an Alexandrov space. -/
theorem isTopologicalBasis_range_nhdsKer :
    IsTopologicalBasis (range fun x : X ↦ nhdsKer {x}) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨x, rfl⟩
    exact isOpen_nhdsKer
  · intro x U hx hU
    exact ⟨_, ⟨x, rfl⟩, subset_nhdsKer (mem_singleton x),
      nhdsKer_minimal (singleton_subset_iff.2 hx) hU⟩

/-- Every basis contains all least neighbourhoods. -/
theorem range_nhdsKer_subset_basis {B : Set (Set X)} (hB : IsTopologicalBasis B) :
    (range fun x : X ↦ nhdsKer {x}) ⊆ B := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨V, hV, hxV, hsub⟩ := hB.exists_subset_of_mem_open
    (subset_nhdsKer (mem_singleton x)) isOpen_nhdsKer
  change nhdsKer {x} ∈ B
  exact hsub.antisymm (nhdsKer_minimal (singleton_subset_iff.2 hxV) (hB.isOpen hV)) ▸ hV

/-- Weight counts the distinct least neighbourhoods in an Alexandrov space. -/
theorem weight_eq_mk_range_nhdsKer : weight X = #(range fun x : X ↦ nhdsKer {x}) := by
  have hB := isTopologicalBasis_range_nhdsKer X
  apply le_antisymm
  · exact csInf_le (OrderBot.bddBelow _) ⟨_, hB, rfl⟩
  · refine le_csInf ⟨_, _, hB, rfl⟩ ?_
    rintro κ ⟨B, h, rfl⟩
    exact mk_le_mk_of_subset (range_nhdsKer_subset_basis X h)

/-- In particular, the weight of a finite T₀ space counts its points. -/
theorem weight_eq_mk [T0Space X] : weight X = #X := by
  rw [weight_eq_mk_range_nhdsKer]
  apply mk_range_eq
  intro x y h
  apply nhds_injective
  rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton]
  exact congrArg Filter.principal h

end Alexandrov

/-! ## Cardinal inequalities without the infinite floor -/

/-- Every dense set meets each member of a cellular family in a different point. -/
theorem cellularity_le_density : cellularity X ≤ density X := by
  refine le_csInf ⟨_, univ, dense_univ, rfl⟩ ?_
  rintro κ ⟨D, hD, rfl⟩
  refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
  rintro μ ⟨U, hU, hdisj, rfl⟩
  have hmeet (u : U) : ∃ d : D, d.val ∈ u.val := by
    obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty u.val (hU u u.property).1 (hU u u.property).2
    exact ⟨⟨x, hxD⟩, hx⟩
  choose f hf using hmeet
  apply mk_le_of_injective (f := f)
  intro u v huv
  apply Subtype.ext
  by_contra hne
  have hv : (f u).val ∈ v.val := huv.symm ▸ hf v
  exact disjoint_left.mp (hdisj u.property v.property hne) (hf u) hv

/-- Choosing one point in each member of a π-base gives a dense set. -/
theorem density_le_piWeight : density X ≤ piWeight X := by
  let B := {U : Set X | IsOpen U ∧ U.Nonempty}
  have hB : IsPiBase B := ⟨fun _ h ↦ h, fun U hU hne ↦ ⟨U, ⟨hU, hne⟩, Subset.rfl⟩⟩
  refine le_csInf ⟨_, B, hB, rfl⟩ ?_
  rintro κ ⟨A, hA, rfl⟩
  choose f hf using fun a : A ↦ (hA.1 a a.property).2
  refine le_trans ?_ (mk_range_le (f := f))
  refine csInf_le (OrderBot.bddBelow _) ⟨range f, dense_iff_inter_open.2 ?_, rfl⟩
  intro U hU hne
  obtain ⟨a, ha, haU⟩ := hA.2 U hU hne
  exact ⟨_, haU (hf ⟨a, ha⟩), mem_range_self _⟩

/-! ## Minimal nonempty open sets -/

/-- The collection of minimal nonempty open subsets of a space. -/
def minimalOpens : Set (Set X) := {U | Minimal (fun V : Set X ↦ IsOpen V ∧ V.Nonempty) U}

/-- Two distinct minimal nonempty open sets have empty intersection. -/
theorem pairwiseDisjoint_minimalOpens : (minimalOpens X).PairwiseDisjoint id := by
  intro U hU V hV hne
  simp only [minimalOpens, mem_ofPred_eq] at hU hV
  apply disjoint_left.2
  intro x hx hy
  have h : IsOpen (U ∩ V) ∧ (U ∩ V).Nonempty := ⟨hU.1.1.inter hV.1.1, x, hx, hy⟩
  exact hne ((hU.eq_of_ge h inter_subset_left).trans (hV.eq_of_le h inter_subset_right))

/-- The number of minimal nonempty open sets is a lower bound for cellularity. -/
theorem mk_minimalOpens_le_cellularity : #(minimalOpens X) ≤ cellularity X := by
  refine le_csSup ⟨#(Set X), ?_⟩
    ⟨minimalOpens X, fun _ h ↦ h.1, pairwiseDisjoint_minimalOpens X, rfl⟩
  rintro κ ⟨U, -, -, rfl⟩
  exact mk_set_le U

/-- In a finite space every nonempty open set contains a minimal one. -/
theorem isPiBase_minimalOpens [Finite X] : IsPiBase (minimalOpens X) := by
  refine ⟨fun _ h ↦ h.1, ?_⟩
  intro U hU hne
  obtain ⟨V, hsub, hmin⟩ := Finite.exists_le_minimal
    (p := fun V : Set X ↦ IsOpen V ∧ V.Nonempty) (a := U) ⟨hU, hne⟩
  exact ⟨V, hmin, hsub⟩

/-- The unfloored π-weight of a finite space counts the minimal nonempty opens. -/
theorem piWeight_eq_mk_minimalOpens [Finite X] : piWeight X = #(minimalOpens X) :=
  le_antisymm (csInf_le (OrderBot.bddBelow _) ⟨_, isPiBase_minimalOpens X, rfl⟩)
    ((mk_minimalOpens_le_cellularity X).trans
      ((cellularity_le_density X).trans (density_le_piWeight X)))

/-- The unfloored density of a finite space counts the minimal nonempty opens. -/
theorem density_eq_mk_minimalOpens [Finite X] : density X = #(minimalOpens X) :=
  le_antisymm ((density_le_piWeight X).trans_eq (piWeight_eq_mk_minimalOpens X))
    ((mk_minimalOpens_le_cellularity X).trans (cellularity_le_density X))

/-- The unfloored cellularity of a finite space counts the minimal nonempty opens. -/
theorem cellularity_eq_mk_minimalOpens [Finite X] : cellularity X = #(minimalOpens X) :=
  le_antisymm ((cellularity_le_density X).trans_eq (density_eq_mk_minimalOpens X))
    (mk_minimalOpens_le_cellularity X)

/-- In a T₀ space minimal nonempty open sets correspond to isolated points. -/
theorem mk_minimalOpens_eq_mk_isolated [T0Space X] :
    #(minimalOpens X) = #{x : X | IsOpen ({x} : Set X)} := by
  have h : minimalOpens X = (fun x : X ↦ ({x} : Set X)) '' {x | IsOpen ({x} : Set X)} := by
    ext U
    constructor
    · intro hU
      simp only [minimalOpens, mem_ofPred_eq] at hU
      obtain ⟨x, rfl⟩ := minimal_nonempty_open_eq_singleton hU.1.1 hU.1.2
        (fun _ hsub hne ho ↦ hU.eq_of_le ⟨ho, hne⟩ hsub)
      exact ⟨x, hU.1.1, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      refine ⟨⟨hx, singleton_nonempty x⟩, ?_⟩
      rintro V ⟨_, y, hy⟩ hsub
      exact singleton_subset_iff.2 ((mem_singleton_iff.1 (hsub hy)) ▸ hy)
  rw [h, mk_image_eq singleton_injective]

/-- The unfloored density of a finite T₀ space is its number of isolated points. -/
theorem density_eq_mk_isolated [Finite X] [T0Space X] :
    density X = #{x : X | IsOpen ({x} : Set X)} :=
  (density_eq_mk_minimalOpens X).trans (mk_minimalOpens_eq_mk_isolated X)

end TopologyByExample.Cardinals.Unfloored
