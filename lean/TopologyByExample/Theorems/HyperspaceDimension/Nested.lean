/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Stage
public import TopologyByExample.Theorems.TinyBundle008
import Mathlib.Tactic.TypeStar

/-!
# Nested subcontinua and light projection

An appropriate test keeps two incomparable compact connected sets
on opposite sheets. In each fibre a connected set is constant in
successive coordinates since only finitely many values are possible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open UniversalHI

namespace Fold

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [SecondCountableTopology X]

private theorem gap {A : Set (Space X)} (ha : IsCompact A) {z : Space X} (hz : z ∉ A) :
    ∃ k, ∀ l ≥ k, truncate l z.val ∉ (truncate l ∘ Subtype.val) '' A := by
  have he : z.val ∉ Subtype.val '' A := fun h ↦ hz
    ((Subtype.val_injective.mem_set_image).mp h)
  obtain ⟨k, hk⟩ := prefix_gap (ha.image continuous_subtypeVal) he
  exact ⟨k, fun l hl ⟨w, hw, e⟩ ↦ hk l hl ⟨w.val, mem_image_of_mem _ hw, e⟩⟩

/-- In the full three-sheet construction all intersecting subcontinua are nested. -/
theorem nested : HasNestedSubcontinua (Space X) := by
  rintro A B ha hua hb hub ⟨z, hza, hzb⟩
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨i, hi⟩ := gap hb hx'
  obtain ⟨l, hl⟩ := gap ha hy'
  let k := max i l
  let p := (truncate (X := X) k) ∘ (Subtype.val : Space X → Box X)
  have hp : Continuous p := (truncate k).continuous.comp continuous_subtypeVal
  obtain ⟨j, hxj, hyj, hA, hB⟩ := exists_test (ha.image hp) (hb.image hp)
    (mem_image_of_mem _ hx) (hi k (le_max_left _ _))
    (mem_image_of_mem _ hy) (hl k (le_max_right _ _))
  have hf := (test (Box X) j).continuous.comp hp
  let r (w : Space X) := w.val.2 (Nat.pair k j)
  have hr : Continuous r := (continuous_apply _).comp continuous_subtypeVal.snd
  have he := left_sheet hua hf hr (fun w _ ↦ scheduled k j w)
    (fun _ hw ↦ hA _ (mem_image_of_mem _ hw)) hx hxj z hza
  have he' := right_sheet hub hf hr (fun w _ ↦ scheduled k j w)
    (fun _ hw ↦ hB _ (mem_image_of_mem _ hw)) hy hyj z hzb
  exact zero_ne_one (he.symm.trans he')

/-- Projection from the full construction onto the first coordinate. -/
def base : C(Space X, X) := ⟨fun z ↦ z.val.1, continuous_subtypeVal.fst⟩

private theorem finite_subsingleton {D : Set I} (hd : D.Finite) : IsTotallyDisconnected D := by
  have : Finite D := hd.to_subtype
  exact totallyDisconnectedSpace_subtype_iff.mp inferInstance

/-- The fibres of the projection contain no nondegenerate connected
subspaces. -/
theorem light (x : X) : IsTotallyDisconnected (base ⁻¹' {x}) := by
  intro K hk hc
  have he (n : ℕ) (z w : Space X) (hz : z ∈ K) (hw : w ∈ K) :
      truncate n z.val = truncate n w.val := by
    induction n generalizing z w with
    | zero =>
      exact prefix_eq.mpr ⟨(show base z = x from hk hz).trans (hk hw).symm,
        fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ n ih =>
      let f (u : Space X) := u.val.2 n
      have hf : Continuous f := (continuous_apply n).comp continuous_subtypeVal.snd
      let D : Set I := {0, middle (score n z.val), 1}
      have hD : D.Finite := by unfold D; simp
      have hs : f '' K ⊆ D := by
        rintro _ ⟨u, hu, rfl⟩
        have h := allowed u n
        rw [score_eq (ih u z hu hz)] at h
        exact h.imp And.right (fun h ↦ h.imp And.right And.right)
      have hh := finite_subsingleton hD _ hs (hc.image _ hf.continuousOn)
      obtain ⟨h₀, h₁⟩ := prefix_eq.mp (ih z w hz hw)
      refine prefix_eq.mpr ⟨h₀, fun l hl ↦ ?_⟩
      rcases (Nat.le_of_lt_succ hl).eq_or_lt with rfl | hlt
      · exact hh (mem_image_of_mem _ hz) (mem_image_of_mem _ hw)
      · exact h₁ l hlt
  exact fun _ hz _ hw ↦ Subtype.ext (prefix_separates fun n ↦ he n _ _ hz hw)

end Fold

end TopologyByExample.HyperspaceDimension
