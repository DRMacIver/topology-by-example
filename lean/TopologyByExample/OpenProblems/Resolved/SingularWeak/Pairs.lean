/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SingularWeak.Colors
import Mathlib.Tactic

/-!
# Bounding sets of labels by their first differences

Pad binary strings of length θ by zeros. First differences remain
below θ. A family whose pair colors are bounded below θ can have at
most θ members, since restriction to the bound is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeakPPoints.Singular

open Set Filter Topology
open Cardinal hiding univ

variable {κ θ : Cardinal.{0}} {X : Type}

theorem num_prefixes (hG : Cardinals.GCH.{0}) (hθ : ℵ₀ ≤ θ)
    {i : Index κ} (hi : #(Iio i) < θ) : #(Set (Iio i)) ≤ θ := by
  rw [mk_set]
  rcases lt_or_ge #(Iio i) ℵ₀ with h | h
  · exact (power_lt_aleph0 (by simp) h).le.trans hθ
  rw [hG _ h]
  exact Order.succ_le_of_lt hi

/-- Extend strings by zero outside their original initial segment. -/
def pad (h : θ ≤ κ) (a : Word θ) : Word κ :=
  initial h '' a

theorem pad_gap (h : θ ≤ κ) {a b : Word θ} (hne : a ≠ b) :
    ∃ j, Gap (pad h a) (pad h b) j ∧ #(Iio j) < θ := by
  have hn : pad h a ≠ pad h b := (Set.image_injective.mpr (initial h).injective).ne hne
  obtain ⟨j, hj⟩ := first hn
  have he : ∃ i, initial h i = j := by
    by_contra hh
    have ha : j ∉ pad h a := fun ⟨i, _, he⟩ ↦ hh ⟨i, he⟩
    have hb : j ∉ pad h b := fun ⟨i, _, he⟩ ↦ hh ⟨i, he⟩
    exact hj.1 (iff_of_false ha hb)
  obtain ⟨i, rfl⟩ := he
  exact ⟨_, hj, (mk_initial_image h i).trans_lt (mk_initial i)⟩

theorem refine_pairs {p : Uniform X κ} (h : HatPoint (colors κ) p)
    (B : Index κ → Set X) (hb : ∀ j, B j ∈ p.val) :
    ∃ D : Word κ → Set X, (∀ a, D a ∈ p.val) ∧
      ∀ a b j, Gap a b j → Below κ ((D a ∩ D b) \ B j) := by
  classical
  let V (s : Finset (Index κ)) := ⋂ j ∈ s, B j
  have hv (s) : V s ∈ p.val := (biInter_finset_mem (f := (p.val : Filter X)) s).mpr
    fun j _ ↦ hb j
  obtain ⟨D, hd, hh⟩ := h V hv
  refine ⟨D, hd, fun a b j hj ↦ (hh {a, b} (by simp)).mono ?_⟩
  rintro x ⟨hx, hn⟩
  have he : j ∈ colors κ {a, b} := color_iff.mpr ⟨a, by simp, b, by simp, hj⟩
  exact ⟨by simpa [LinkedFilters.finiteIntersection] using hx, fun h ↦ hn (mem_iInter₂.mp h _ he)⟩

theorem separate {p : Uniform X κ} (h : HatPoint (colors κ) p) (hG : Cardinals.GCH.{0})
    (hθ : ℵ₀ ≤ θ) (ht : θ ≤ κ) {S : Set (Uniform X κ)} (hs : #S ≤ θ) (hn : p ∉ S)
    (ih : ∀ T : Set (Uniform X κ), #T < θ → p ∉ T → Avoids p T) : Avoids p S := by
  obtain ⟨j⟩ := index_embedding hs
  let e := j.trans (initial ht).toEmbedding
  obtain ⟨B, hb, he⟩ := smaller_tests hθ hn e ih
  obtain ⟨D, hd, hpair⟩ := refine_pairs h B hb
  let F (q : S) := {a : Word θ | D (pad ht a) ∈ q.val.val}
  have hf (q : S) : #(F q) ≤ θ := by
    have hi : #(Iio (e q)) < θ := (mk_initial_image ht (j q)).trans_lt (mk_initial _)
    let f (a : F q) := cut (e q) (pad ht a.val)
    refine (mk_le_of_injective (f := f) ?_).trans (num_prefixes hG hθ hi)
    intro a b hab
    apply Subtype.ext
    by_contra hn
    obtain ⟨k, hk, hk'⟩ := pad_gap ht hn
    have hl : e q ≤ k := le_of_not_gt fun h ↦ hk.ne_prefix h hab
    have hm := inter_mem (f := (q.val.val : Filter X))
      (show D (pad ht a.val) ∈ q.val.val from a.property)
      (show D (pad ht b.val) ∈ q.val.val from b.property)
    exact he k hk' q hl (mem_of_almost (p := q.val) hm (hpair _ _ _ hk))
  have hne : ∃ a, ∀ q, a ∉ F q := by
    by_contra! hh
    have hu : (univ : Set (Word θ)) ⊆ ⋃ q, F q := fun a _ ↦ mem_iUnion.mpr (hh a)
    have h := (mk_le_mk_of_subset hu).trans ((mk_iUnion_le F).trans
      (mul_le_of_le hθ hs (ciSup_le' hf)))
    rw [mk_univ, mk_set, mk_index] at h
    exact (cantor θ).not_ge h
  obtain ⟨a, ha⟩ := hne
  exact ⟨D (pad ht a), hd _, fun q hq ↦ ha ⟨q, hq⟩⟩

end TopologyByExample.WeakPPoints.Singular
