/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndTree
public import TopologyByExample.Cardinals.StandardDominatingOne
public import Mathlib.Analysis.Real.Cardinality

/-!
# A binary tree with tips ordered like the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open EndTree
open scoped Cardinal unitInterval

theorem hasCodes : Nonempty (OmegaOne ↪ Cantor) := by
  change #OmegaOne ≤ #Cantor
  rw [Cardinals.Standard.mk_omegaOne, show #Cantor = 𝔠 by simp]
  exact Cardinal.aleph_one_le_continuum

/-- Fix distinct binary branches indexed by the countable ordinals. -/
def code : OmegaOne ↪ Cantor := Classical.choice hasCodes

/-- Retain all the points on the selected branches, including their tips.
The topology is defined by the rays and by the ordinal copy of the tips. -/
def Space := ↥(range fun p : OmegaOne × I ↦ pt (code p.1) p.2)

/-- The underlying map into the compact binary tree need not be continuous. -/
def point : Space → Tree := Subtype.val

theorem inj : Function.Injective point := Subtype.val_injective

/-- A ray of the tree, parametrized by height. -/
def ray (a : OmegaOne) (s : I) : Space := ⟨pt (code a) s, (a, s), rfl⟩

@[simp] theorem point_ray (a : OmegaOne) (s : I) : point (ray a s) = pt (code a) s := by
  simp [point, ray]

/-- Tips are labelled in ordinal order, independently of the branch coding. -/
@[expose] def tip (a : OmegaOne) := ray a 1

/-- The final topology for the rays and the ordinal copy of the tips. -/
instance : TopologicalSpace Space :=
  TopologicalSpace.coinduced tip inferInstance ⊔
    ⨆ a, TopologicalSpace.coinduced (ray a) inferInstance

theorem isOpen_iff (U : Set Space) :
    IsOpen U ↔ IsOpen (tip ⁻¹' U) ∧ ∀ a, IsOpen (ray a ⁻¹' U) :=
  isOpen_sup.trans (Iff.and Iff.rfl isOpen_iSup_iff)

theorem isClosed_iff (U : Set Space) :
    IsClosed U ↔ IsClosed (tip ⁻¹' U) ∧ ∀ a, IsClosed (ray a ⁻¹' U) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem exists_ray (x : Space) : ∃ a t, ray a t = x := by
  obtain ⟨⟨a, t⟩, h⟩ := x.property
  exact ⟨a, t, inj h⟩

theorem ray_eq_iff {a b : OmegaOne} {s t : I} :
    ray a s = ray b t ↔ s = t ∧ ∀ n, lev n < s → code a n = code b n :=
  inj.eq_iff.symm.trans pt_eq_iff

theorem tip_eq {a b : OmegaOne} {t : I} (h : tip a = ray b t) : a = b ∧ 1 = t :=
  ⟨code.injective (funext fun n ↦ (ray_eq_iff.mp h).2 n (lev_lt_one n)), (ray_eq_iff.mp h).1⟩

theorem tip_injective : Function.Injective tip := fun _ _ h ↦ (tip_eq h).1

theorem ray_injective (a) : Function.Injective (ray a) := fun _ _ h ↦ (ray_eq_iff.mp h).1

theorem tip_mem {a b : OmegaOne} (h : tip a ∈ range (ray b)) : a = b := by
  obtain ⟨t, ht⟩ := h
  exact (tip_eq ht.symm).1

theorem continuous_tip : Continuous tip :=
  continuous_def.mpr fun U hU ↦ ((isOpen_iff U).mp hU).1

theorem continuous_ray (a) : Continuous (ray a) :=
  continuous_def.mpr fun U hU ↦ ((isOpen_iff U).mp hU).2 a

instance : Nonempty Space := ⟨tip ⊥⟩

instance : Nontrivial Space :=
  tip_injective.nontrivial

end

end TopologyByExample.OrdinalTipTree
