/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Matrix
import Mathlib.Tactic

/-!
# Realizing prescribed patterns above a fixed level

Once the row prefixes are distinct and all required tags fit,
write each prescription into its row. Any first difference visible
in the prefixes was already a required color for the original labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ : Cardinal.{0}}

theorem realize (F : Finset (Word κ)) (g : Word κ → Test (colors κ)) (γ : Index κ)
    (hF : ∀ j ∈ colors κ F, j < γ)
    (hg : ∀ i ∈ F, ∀ j ∈ (g i).tag, j < γ) :
    ∃ t : Table γ, (⟨γ, t⟩ : Ground κ) ∈ (matrix κ).box F g := by
  classical
  let e (i : F) := cut γ i.val
  have he : Function.Injective e := by
    intro i j h
    apply Subtype.ext
    by_contra hn
    obtain ⟨k, hk⟩ := first hn
    exact hk.ne_prefix (hF k (color_iff.mpr ⟨_, i.property, _, j.property, hk⟩)) h
  let U (i : Word κ) : Finset (Iio γ) :=
    (g i).tag.preimage Subtype.val Subtype.val_injective.injOn
  let R (i : Word κ) := cut γ '' (g i).labels
  let t : Table γ := Function.extend e (fun i ↦ (U i, R i)) default
  let x : Ground κ := ⟨γ, t⟩
  refine ⟨t, fun i hi ↦ ?_⟩
  have ht : t (cut γ i) = (U i, R i) := he.extend_apply _ _ ⟨i, hi⟩
  have heq : tag i x = (g i).tag := by
    change (t (cut γ i)).1.map _ = _
    rw [ht]
    ext j
    constructor
    · intro h
      obtain ⟨k, hk, rfl⟩ := Finset.mem_map.mp h
      change k.val ∈ (g i).tag
      simpa [U] using hk
    intro hj
    exact Finset.mem_map.mpr ⟨⟨j, hg i hi j hj⟩, by simpa [U] using hj, rfl⟩
  refine ⟨heq, fun a ha ↦ ?_⟩
  change cut γ a ∈ (t (cut γ i)).2 ∧
    ∀ b, cut γ b ∈ (t (cut γ i)).2 → ∀ j < γ, Gap a b j → j ∈ tag i x
  rw [ht, heq]
  refine ⟨mem_image_of_mem _ ha, fun b hb j hj hgap ↦ ?_⟩
  obtain ⟨c, hc, hcb⟩ := hb
  exact (g i).valid _ (Finset.Subset.refl _) ⟨a, ha⟩
    (color_iff.mpr ⟨a, ha, c, hc, hgap.replace hj hcb⟩)

theorem large (hs : κ.IsSingular) (F : Finset (Word κ)) (g : Word κ → Test (colors κ)) :
    κ ≤ #((matrix κ).box F g) := by
  classical
  have : Nonempty (Index κ) := mk_ne_zero_iff.mp
    ((mk_index κ).trans_ne (aleph0_pos.trans_le hs.aleph0_le).ne')
  obtain ⟨b, hb⟩ := ((colors κ F) ∪ (F.biUnion fun i ↦ (g i).tag)).finite_toSet.bddAbove
  have hr (γ : Ioi b) : ∃ t : Table γ.val,
      (⟨γ, t⟩ : Ground κ) ∈ (matrix κ).box F g := by
    refine realize F g γ (fun j hj ↦ ?_) (fun i hi j hj ↦ ?_)
    · exact (hb (Finset.mem_union_left _ hj)).trans_lt γ.property
    · exact (hb (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨i, hi, hj⟩))).trans_lt
        γ.property
  choose t ht using hr
  let f (γ : Ioi b) : (matrix κ).box F g := ⟨⟨γ, t γ⟩, ht γ⟩
  exact (many_levels hs b).trans (mk_le_of_injective (f := f) fun _ _ h ↦
    Subtype.ext (congrArg (fun x ↦ x.val.fst) h))

theorem independent (hG : Cardinals.GCH.{0}) (hs : κ.IsSingular) :
    (matrix κ).Independent κ (colors κ) :=
  ⟨large hs, fun i p _ ↦ small hG hs i p⟩

end TopologyByExample.WeakPPoints.Singular
