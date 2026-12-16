/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Antichain
public import Mathlib.Order.ConditionallyCompleteLattice.Finset
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Cardinals.FiniteBases
public import TopologyByExample.Cardinals.FiniteLindelof

/-!
# `TopologyByExample.Cardinals.FiniteProfile`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.Width
section _Consolidated_001

/-!
# Width and hereditary cardinal functions of finite spaces

In a finite space a subspace is discrete exactly when it is an antichain
for specialization. The maximum size of such an antichain gives the spread,
the hereditary density and the hereditary Lindelöf degree, all without the
infinite floor. The extent counts the closed points. No separation axiom is
needed for these results.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.Unfloored

universe u

/-- The supremum of the sizes of discrete subspaces, with no infinite floor. -/
noncomputable def spread (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ D : Set X, IsDiscrete D ∧ #D = κ}

/-- The supremum of the sizes of closed discrete subspaces, with no infinite floor. -/
noncomputable abbrev extent (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  OpenProblems.topExtent X

/-- The supremum of the densities of subspaces, with no infinite floor. -/
noncomputable def hereditaryDensity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ Y : Set X, density Y

/-- The supremum of the Lindelöf degrees of subspaces, with no infinite floor. -/
noncomputable def hereditaryLindelof (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ Y : Set X, lindelofDegree Y

variable (X : Type u) [TopologicalSpace X]

/-- Restoring the infinite floor recovers classical spread. -/
theorem spread_eq_max : Cardinals.spread X = max ℵ₀ (spread X) := by
  simp only [Cardinals.spread, spread, isDiscrete_iff_discreteTopology]

/-- Restoring the infinite floor recovers classical extent. -/
theorem extent_eq_max : Cardinals.extent X = max ℵ₀ (extent X) := by
  simp only [Cardinals.extent, extent, OpenProblems.topExtent, isDiscrete_iff_discreteTopology]

private theorem max_iSup_max {ι : Type u} (f : ι → Cardinal.{u}) :
    max ℵ₀ (⨆ i, max ℵ₀ (f i)) = max ℵ₀ (⨆ i, f i) := by
  refine le_antisymm (max_le (le_max_left _ _) (ciSup_le' fun i ↦ ?_)) ?_
  · exact max_le_max_left _ (le_ciSup bddAbove_of_small i)
  · exact max_le_max_left _ (ciSup_mono bddAbove_of_small fun _ ↦ le_max_right _ _)

/-- Restoring the infinite floor recovers classical hereditary density. -/
theorem hereditaryDensity_eq_max :
    Cardinals.hereditaryDensity X = max ℵ₀ (hereditaryDensity X) :=
  max_iSup_max (fun Y : Set X ↦ density Y)

/-- Restoring the infinite floor recovers classical hereditary Lindelöf degree. -/
theorem hereditaryLindelof_eq_max :
    Cardinals.hereditaryLindelof X = max ℵ₀ (hereditaryLindelof X) :=
  max_iSup_max (fun Y : Set X ↦ lindelofDegree Y)

/-! ## Antichains -/

/-- Every discrete subset has size at most the unfloored spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  refine le_csSup ⟨#X, ?_⟩ ⟨D, hd, rfl⟩
  rintro _ ⟨E, _, rfl⟩
  exact mk_set_le E

/-- To bound spread it suffices to bound every discrete subset. -/
theorem spread_le_iff {κ : Cardinal.{u}} :
    spread X ≤ κ ↔ ∀ D : Set X, IsDiscrete D → #D ≤ κ := by
  refine ⟨fun h _ hd ↦ (mk_le_spread X hd).trans h, fun h ↦ ?_⟩
  refine csSup_le ⟨0, ∅, isDiscrete_iff_discreteTopology.mpr inferInstance, by simp⟩ ?_
  rintro _ ⟨D, hd, rfl⟩
  exact h D hd

/-- The unfloored spread is monotone under passage to a subspace. -/
theorem spread_subspace_le (S : Set X) : spread S ≤ spread X := by
  refine (spread_le_iff S).mpr fun D hd ↦ ?_
  simpa only [mk_image_eq Subtype.val_injective] using
    mk_le_spread X (hd.image IsInducing.subtypeVal)

/-- In an Alexandrov space the discrete subsets are the antichains for specialization. -/
theorem isDiscrete_iff_isAntichain_specializes [AlexandrovDiscrete X] {D : Set X} :
    IsDiscrete D ↔ IsAntichain (· ⤳ ·) D := by
  refine ⟨fun hd _ ha _ hb hne hab ↦ hne (hd.eq_of_specializes hab ha hb), fun h ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨nhdsKer {x}, isOpen_nhdsKer, ?_⟩
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
    ⟨subset_nhdsKer (mem_singleton x), hx⟩)
  exact h.eq hy.2 hx (mem_nhdsKer_singleton.mp hy.1)

/-- A family with no specialization between distinct indices witnesses a lower
bound for the spread of an Alexandrov space. -/
theorem mk_le_spread_of_specializes [AlexandrovDiscrete X] {ι : Type u} (f : ι → X)
    (hsep : ∀ i j, f i ⤳ f j → i = j) : #ι ≤ spread X := by
  have hinj : Function.Injective f := fun i j h ↦ hsep i j (h ▸ specializes_refl _)
  rw [← mk_range_eq f hinj]
  refine mk_le_spread X ((isDiscrete_iff_isAntichain_specializes X).mpr ?_)
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne h
  exact hne (congrArg f (hsep i j h))

/-- For the upper set topology, spread equals the width of the preorder. -/
theorem spread_eq_width [Preorder X] [Topology.IsUpperSet X] :
    spread X = sSup {κ : Cardinal.{u} | ∃ D : Set X, IsAntichain (· ≤ ·) D ∧ #D = κ} := by
  have h (D : Set X) : IsDiscrete D ↔ IsAntichain (· ≤ ·) D := by
    rw [isDiscrete_iff_isAntichain_specializes]
    exact ⟨fun h _ ha _ hb hne hab ↦ h hb ha (Ne.symm hne)
      (Topology.IsUpperSet.specializes_iff_le.mpr hab),
      fun h _ ha _ hb hne hab ↦ h hb ha (Ne.symm hne)
        (Topology.IsUpperSet.specializes_iff_le.mp hab)⟩
  simp only [spread, h]

/-- In a finite space an antichain for specialization attains the spread. -/
theorem exists_isAntichain_mk_eq_spread [Finite X] :
    ∃ D : Set X, IsAntichain (· ⤳ ·) D ∧ #D = spread X := by
  simp only [← isDiscrete_iff_isAntichain_specializes]
  have hne : {κ : Cardinal.{u} | ∃ D : Set X, IsDiscrete D ∧ #D = κ}.Nonempty :=
    ⟨0, ∅, isDiscrete_iff_discreteTopology.mpr inferInstance, by simp⟩
  exact hne.csSup_mem ((finite_range fun D : Set X ↦ #D).subset
    fun _ ⟨D, _, he⟩ ↦ ⟨D, he⟩)

/-! ## Closed points -/

/-- The extent of an Alexandrov space counts its closed points. -/
theorem extent_eq_mk_closed [AlexandrovDiscrete X] :
    extent X = #{x : X | IsClosed ({x} : Set X)} := by
  let C := {x : X | IsClosed ({x} : Set X)}
  have hc (S : Set X) (hS : S ⊆ C) : IsClosed S := by
    have he : (⋃ x ∈ S, ({x} : Set X)) = S := by ext; simp
    rw [← he]
    exact isClosed_iUnion₂ fun _ hx ↦ hS hx
  refine le_antisymm ?_ ?_
  · refine csSup_le ⟨0, ∅, isClosed_empty, isDiscrete_iff_discreteTopology.mpr inferInstance,
      by simp⟩ ?_
    rintro _ ⟨D, hD, hd, rfl⟩
    refine mk_le_mk_of_subset fun x hx ↦ ?_
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isClosed.mp hd {x}
      (singleton_subset_iff.mpr hx)
    change IsClosed ({x} : Set X)
    exact he ▸ hu.inter hD
  · have hd : IsDiscrete C := isDiscrete_iff_forall_mem_exists_isClosed.mpr
      fun S hS ↦ ⟨S, hc S hS, inter_eq_self_of_subset_left hS⟩
    refine le_csSup ⟨#X, ?_⟩ ⟨C, hc C Subset.rfl, hd, rfl⟩
    rintro _ ⟨D, _, _, rfl⟩
    exact mk_set_le D

/-- On finite T₀ spaces extent equals Lindelöf degree. -/
theorem extent_eq_lindelofDegree [Finite X] [T0Space X] : extent X = lindelofDegree X :=
  (extent_eq_mk_closed X).trans (lindelofDegree_eq_mk_closed X).symm

/-! ## The hereditary invariants -/

variable [Finite X]

/-- Choosing one representative of each minimal nonempty open set
gives a discrete subset of size the density. -/
theorem density_le_spread : density X ≤ spread X := by
  rw [density_eq_mk_minimalOpens]
  choose f hf using fun U : minimalOpens X ↦ U.property.1.2
  refine mk_le_spread_of_specializes X f fun U V h ↦ ?_
  by_contra hne
  exact disjoint_left.mp (pairwiseDisjoint_minimalOpens X U.property V.property
    (fun e ↦ hne (Subtype.ext e))) (hf U) (h.mem_open V.property.1.1 (hf V))

/-- One generator for each maximal kernel gives a discrete subset
of size the Lindelöf degree. -/
theorem lindelofDegree_le_spread : lindelofDegree X ≤ spread X := by
  rw [lindelofDegree_eq_mk_maximalKernels]
  choose f hf using fun V : maximalKernels X ↦ V.property.1
  change ∀ V, nhdsKer {f V} = V.val at hf
  refine mk_le_spread_of_specializes X f fun U V h ↦ ?_
  have hsub := specializes_iff_nhdsKer_subset.mp h
  rw [hf, hf] at hsub
  exact Subtype.ext (hsub.antisymm (U.property.2 V.property.1 hsub))

/-- In a finite space hereditary density equals spread. -/
theorem hereditaryDensity_eq_spread : hereditaryDensity X = spread X := by
  refine le_antisymm
    (ciSup_le' fun S ↦ (density_le_spread S).trans (spread_subspace_le X S)) ?_
  refine (spread_le_iff X).mpr fun D hd ↦ ?_
  let := hd.to_subtype
  refine le_trans ?_ (le_ciSup bddAbove_of_small D)
  rw [density_eq_mk_isolated]
  simp [isOpen_discrete]

/-- In a finite space hereditary Lindelöf degree equals spread. -/
theorem hereditaryLindelof_eq_spread : hereditaryLindelof X = spread X := by
  refine le_antisymm
    (ciSup_le' fun S ↦ (lindelofDegree_le_spread S).trans (spread_subspace_le X S)) ?_
  refine (spread_le_iff X).mpr fun D hd ↦ ?_
  let := hd.to_subtype
  refine le_trans ?_ (le_ciSup bddAbove_of_small D)
  rw [lindelofDegree_eq_mk_closed]
  simp [isClosed_discrete]

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.FiniteProfile
section _Consolidated_002

/-!
# Computing all cardinal functions on a finite space

The size, weight, density, Lindelöf degree, spread and extent determine
all the values. The local invariants distinguish empty from inhabited
spaces, with the pseudocharacter also distinguishing singletons from
larger T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set

/-- The actual cardinalities of the finite invariants, with pseudocharacter
restricted to T₁ spaces. -/
structure Profile (X : Type) [TopologicalSpace X] (n w d l s e : ℕ) : Prop where
  size : #X = n
  weight : Unfloored.weight X = w
  density : Unfloored.density X = d
  cellularity : Unfloored.cellularity X = d
  lindelofDegree : Unfloored.lindelofDegree X = l
  character : Unfloored.character X = if n = 0 then 0 else 1
  piWeight : Unfloored.piWeight X = d
  networkWeight : Unfloored.networkWeight X = w
  piCharacter : Unfloored.piCharacter X = if n = 0 then 0 else 1
  pseudocharacter : T1Space X → Unfloored.pseudocharacter X = if n ≤ 1 then 0 else 1
  tightness : Unfloored.tightness X = if n = 0 then 0 else 1
  spread : Unfloored.spread X = s
  extent : Unfloored.extent X = e
  hereditaryDensity : Unfloored.hereditaryDensity X = s
  hereditaryLindelof : Unfloored.hereditaryLindelof X = s

variable {X : Type} [TopologicalSpace X] {n w d l s e : ℕ}

/-- Package the six counts, using the coincidences valid for all finite spaces. -/
theorem profile [Finite X] (hn : #X = n) (hw : weight X = w) (hd : density X = d)
    (hl : lindelofDegree X = l) (hs : spread X = s) (he : extent X = e) :
    Profile X n w d l s e := by
  have hlocal : character X = (if n = 0 then 0 else 1) ∧
      piCharacter X = (if n = 0 then 0 else 1) ∧ tightness X = (if n = 0 then 0 else 1) := by
    split
    · rename_i hz
      have : IsEmpty X := mk_eq_zero_iff.mp (by simp [hn, hz])
      exact ⟨character_eq_zero X, piCharacter_eq_zero X, tightness_eq_zero X⟩
    · rename_i hz
      have : Nonempty X := mk_ne_zero_iff.mp (by rw [hn]; exact_mod_cast hz)
      exact ⟨character_eq_one X, piCharacter_eq_one X, tightness_eq_one X⟩
  refine ⟨hn, hw, hd, ?_, hl, hlocal.1, ?_, (networkWeight_eq_weight X).trans hw,
    hlocal.2.1, ?_, hlocal.2.2, hs, he, (hereditaryDensity_eq_spread X).trans hs,
    (hereditaryLindelof_eq_spread X).trans hs⟩
  · rwa [cellularity_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens]
  · rwa [piWeight_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens]
  · intro ht
    split
    · rename_i h
      have : Subsingleton X := le_one_iff_subsingleton.mp (by rw [hn]; exact_mod_cast h)
      exact pseudocharacter_eq_zero X
    · rename_i h
      have : Nontrivial X := one_lt_iff_nontrivial.mp (by rw [hn]; exact_mod_cast not_le.mp h)
      exact pseudocharacter_eq_one X

/-- In a finite T₁ space every subspace is discrete, even in the empty case. -/
theorem profile_discrete [T1Space X] (hn : #X = n) : Profile X n n n n n n := by
  have : Finite X := mk_lt_aleph0_iff.mp (by rw [hn]; exact natCast_lt_aleph0)
  have hd : density X = n := by rw [density_eq_mk_isolated]; simp [isOpen_discrete, hn]
  have hl : lindelofDegree X = n := by rw [lindelofDegree_eq_mk_closed]; simp [hn]
  refine profile hn ((weight_eq_mk X).trans hn) hd hl ?_ ((extent_eq_lindelofDegree X).trans hl)
  exact le_antisymm ((spread_le_iff X).mpr fun D _ ↦ (mk_set_le D).trans_eq hn)
    (hd.ge.trans (density_le_spread X))

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_002
