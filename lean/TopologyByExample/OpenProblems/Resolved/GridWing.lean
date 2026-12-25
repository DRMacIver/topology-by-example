/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GridDegree
import Mathlib.Tactic

/-!
# The two halves of the interval with glued blocks are connected

The two closed sets of large inductive dimension one which cover the interval with glued blocks are
connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Grid

open Attach Glued

variable {t : ℕ → I}

theorem mix_mono {a b x y : I} (h : a ≤ b) (hxy : x ≤ y) : mix a b x ≤ mix a b y := by
  have h1 : (0 : ℝ) ≤ b - a := sub_nonneg.2 h
  have h2 : (x : ℝ) ≤ y := hxy
  change (a : ℝ) + (b - a) * x ≤ a + (b - a) * y
  nlinarith

theorem block_mem_ends {j : ℕ} {p : Tee (t j)} (h : p.val.2 = 0) (h' : p.val.1 = 0 ∨ p.val.1 = 1) :
    block (side t) j p ∈ ends t := ⟨h, fun j' p' hp ↦ by
  obtain rfl := block_index _ hp
  rwa [← block_injective _ _ hp]⟩

/-- Each point of a half of a block belongs to a connected subset which meets the seam. -/
theorem exists_preconnected (τ : Data) (s : Bool) {x : Blk t} (hx : x ∈ half t τ s) :
    ∃ T ⊆ half t τ s, IsPreconnected T ∧ x ∈ T ∧ (T ∩ ends t).Nonempty := by
  rcases Attach.cases _ x with ⟨u, rfl⟩ | ⟨j, p, rfl⟩
  · refine ⟨range (base (side t)), ?_, isPreconnected_range (continuous_base _), ⟨u, rfl⟩,
      _, ⟨0, rfl⟩, ⟨rfl, fun j p h ↦ (block_ne_base _ _ _ _ h.symm).elim⟩⟩
    rintro _ ⟨v, rfl⟩
    cases s
    · exact (lay_base τ v).ge
    · exact (lay_base τ v).le
  · have hab := (τ.a_lt j).trans (τ.lt_b j)
    let e : I := cond s 0 1
    have he : e = 0 ∨ e = 1 := by cases s <;> simp [e]
    let f₁ : I → Tee (t j) := fun v ↦ ⟨(e, v), he.imp id .inl⟩
    let f₂ : I → Tee (t j) := fun v ↦ ⟨(mix e p.val.1 v, t j), .inr (.inr rfl)⟩
    have h1 : Continuous f₁ := by fun_prop
    have h2 : Continuous f₂ := Continuous.subtype_mk
      ((continuous_mix _ _).prodMk continuous_const) _
    have hb := continuous_block (continuous_side t) j
    have hbl (q : Tee (t j)) (h : cond s (q.val.1 ≤ p.val.1) (p.val.1 ≤ q.val.1)) :
        block (side t) j q ∈ half t τ s := by
      cases s
      · have h3 : τ.d ≤ lay t τ (block _ j p) := hx
        change τ.d ≤ lay t τ (block _ j q)
        rw [lay_block] at h3 ⊢
        exact h3.trans (mix_mono hab.le h)
      · have h3 : lay t τ (block _ j p) ≤ τ.d := hx
        change lay t τ (block _ j q) ≤ τ.d
        rw [lay_block] at h3 ⊢
        exact (mix_mono hab.le h).trans h3
    refine ⟨range (fun v ↦ block (side t) j (f₁ v)) ∪ range fun v ↦ block (side t) j (f₂ v), ?_,
      (isPreconnected_range (hb.comp h1)).union (block (side t) j (f₁ (t j))) ⟨t j, rfl⟩
        ⟨0, congrArg _ (Subtype.ext (Prod.ext (mix_zero _ _) rfl))⟩
          (isPreconnected_range (hb.comp h2)), ?_, _, .inl ⟨0, rfl⟩, block_mem_ends rfl he⟩
    · rintro _ (⟨v, rfl⟩ | ⟨v, rfl⟩)
      · refine hbl _ ?_
        cases s
        · exact le_one'
        · exact nonneg'
      · refine hbl _ ?_
        have hv := v.property
        have hp := p.val.1.property
        cases s
        · change (p.val.1 : ℝ) ≤ 1 + (p.val.1 - 1) * v
          nlinarith [mul_nonneg (sub_nonneg.2 hp.2) (sub_nonneg.2 hv.2)]
        · change (0 : ℝ) + (p.val.1 - 0) * v ≤ p.val.1
          nlinarith [mul_nonneg hp.1 (sub_nonneg.2 hv.2)]
    · have h3 : p.val.1 = e ∨ p.val.2 = t j := by
        rcases p.property with h | h | h
        · cases s
          · have h3 : τ.d ≤ lay t τ (block _ j p) := hx
            rw [lay_block, h, mix_zero] at h3
            exact ((τ.a_lt j).not_ge h3).elim
          · exact .inl h
        · cases s
          · exact .inl h
          · have h3 : lay t τ (block _ j p) ≤ τ.d := hx
            rw [lay_block, h, mix_one] at h3
            exact ((τ.lt_b j).not_ge h3).elim
        · exact .inr h
      rcases h3 with h | h
      · exact .inl ⟨p.val.2, congrArg _ (Subtype.ext (Prod.ext h.symm rfl))⟩
      · exact .inr ⟨1, congrArg _ (Subtype.ext (Prod.ext (mix_one _ _) h.symm))⟩

theorem isPreconnected_wing (s : Bool) : IsPreconnected (wing t s) := by
  have h0 : IsPreconnected (range (pt (down t) fun _ ↦ ends t)) :=
    isPreconnected_range continuous_pt
  refine isPreconnected_of_forall (pt (down t) _ 0) fun x hx ↦ ?_
  rcases hx with hx | hx
  · exact ⟨_, subset_union_left, ⟨0, rfl⟩, hx, h0⟩
  · obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.1 hx
    obtain ⟨T, hT, hTp, hyT, z, hzT, hz⟩ := exists_preconnected i.1 s hy
    refine ⟨range (pt (down t) _) ∪ blk (down t) _ i '' T, union_subset_union_right _
      ((image_mono hT).trans (subset_iUnion (fun i ↦ blk (down t) (fun _ ↦ ends t) i ''
        half t i.1 s) i)), .inl ⟨0, rfl⟩, .inr ⟨y, hyT, rfl⟩, ?_⟩
    exact h0.union (blk (down t) (fun _ ↦ ends t) i z)
      ⟨_, (blk_seam (g := down t) (M := fun _ ↦ ends t) hz).symm⟩ ⟨z, hzT, rfl⟩
      (hTp.image _ (continuous_blk continuous_down i).continuousOn)

theorem pt_mem_wing (s : Bool) (u : I) : pt (down t) (fun _ ↦ ends t) u ∈ wing t s := .inl ⟨u, rfl⟩

theorem isPreconnected_deg : IsPreconnected (univ : Set (Deg t)) := by
  rw [← wing_union (t := t)]
  exact (isPreconnected_wing true).union _ (pt_mem_wing true 0) (pt_mem_wing false 0)
    (isPreconnected_wing false)

end TopologyByExample.OpenProblems.Resolved.Grid
