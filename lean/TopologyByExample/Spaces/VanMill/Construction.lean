/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Ambient
public import TopologyByExample.Spaces.VanMill.Coding
public import TopologyByExample.Spaces.VanMill.Extension

/-!
# Van Mill's Boolean subgroup and countable deletions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- The path-connected group used in each coordinate. -/
def Factor : Type := exists_ambient.choose

instance : AddCommGroup Factor := exists_ambient.choose_spec.choose
instance : TopologicalSpace Factor := exists_ambient.choose_spec.choose_spec.choose

private theorem factor_spec :
    IsTopologicalAddGroup Factor ∧ PolishSpace Factor ∧ Nontrivial Factor ∧
      PathConnectedSpace Factor ∧ LocallyPathConnectedSpace Factor ∧ ∀ x : Factor, x + x = 0 :=
  exists_ambient.choose_spec.choose_spec.choose_spec

instance : IsTopologicalAddGroup Factor := factor_spec.1
instance : PolishSpace Factor := factor_spec.2.1
instance : Nontrivial Factor := factor_spec.2.2.1
instance : PathConnectedSpace Factor := factor_spec.2.2.2.1
instance : LocallyPathConnectedSpace Factor := factor_spec.2.2.2.2.1

/-- The square allows countable obstructions to be bypassed by coordinate lines. -/
abbrev Plane := (ℕ → Factor) × (ℕ → Factor)

/-- The ambient group is Boolean. -/
theorem twice (x : Plane) : x + x = 0 :=
  Prod.ext (funext fun i ↦ factor_spec.2.2.2.2.2 (x.1 i))
    (funext fun i ↦ factor_spec.2.2.2.2.2 (x.2 i))

/-- The ambient square has cardinality continuum. -/
theorem size_plane : #Plane = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa using large_open (isOpen_univ (X := Plane)) univ_nonempty

/-- The subgroup obtained by diagonalising against continuous maps. -/
def subgroup : AddSubgroup Plane := (coded twice size_plane).choose

/-- Van Mill's space with its subspace topology. -/
abbrev Carrier : Type := ↥subgroup

/-- Addition in the subgroup has exponent two. -/
theorem boolean (x : Carrier) : x + x = 0 := Subtype.ext (twice _)

/-- Small deletions preserve the intersection property. -/
theorem hits_compl {A : Set Carrier} (ha : #A < 𝔠) :
    Hits (Subtype.val '' Aᶜ : Set Plane) := by
  intro K hk hn
  have hc : #↥(K ∩ (subgroup : Set Plane)) = 𝔠 :=
    (coded twice size_plane).choose_spec.2.1 K hk hn
  by_contra h
  have hs : K ∩ (subgroup : Set Plane) ⊆ Subtype.val '' A := by
    intro x hx
    refine ⟨⟨x, hx.2⟩, ?_, rfl⟩
    by_contra he
    exact h ⟨x, hx.1, ⟨x, hx.2⟩, he, rfl⟩
  exact ha.not_ge (hc.ge.trans ((mk_le_mk_of_subset hs).trans mk_image_le))

/-- The subgroup meets every uncountable closed set. -/
theorem hits : Hits (subgroup : Set Plane) := by
  intro K hk hn
  obtain ⟨x, hx, y, -, rfl⟩ := hits_compl (A := ∅)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum) K hk hn
  exact ⟨_, hx, y.property⟩

/-- Deleting fewer than continuum many points leaves a dense connected subspace. -/
theorem deletion {A : Set Carrier} (ha : #A < 𝔠) : Dense Aᶜ ∧ IsPreconnected Aᶜ :=
  ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ (hits_compl ha).dense x.val,
    IsInducing.subtypeVal.isPreconnected_image.mp (hits_compl ha).connected⟩

instance : ConnectedSpace Carrier := by
  have h := (deletion (A := ∅)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)).2
  rw [compl_empty] at h
  exact { isPreconnected_univ := h, toNonempty := inferInstance }

instance : Nontrivial Carrier := by
  obtain ⟨x, hx⟩ := (deletion (A := {0})
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  exact ⟨x, 0, hx⟩

instance : LocallyConnectedSpace Carrier :=
  Hits.local (by rw [Subtype.range_val]; exact hits) IsInducing.subtypeVal

instance : MetrizableSpace Carrier :=
  IsEmbedding.subtypeVal.metrizableSpace

instance : BaireSpace Carrier := baireSpace_of_meets_closed hits

/-- Van Mill §3.3. On the complement of a countable set every continuous
countable-to-one map back into the group agrees with a translation. -/
theorem extend (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) (hc : ∀ y, {x | x ∈ Aᶜ ∧ f x = y}.Countable) :
    ∃ a : Carrier, ∀ x ∈ Aᶜ, f x = x + a :=
  extend_of_small boolean deletion A ha f hf hc ((coded twice size_plane).choose_spec.2.2 A ha f hf)

end TopologyByExample.VanMill
