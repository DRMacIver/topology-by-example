/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Absorption
import TopologyByExample.Theorems.Banach.CubeLimit
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Relative embeddings into the pseudo-boundary of the Hilbert cube

An embedding fixing a closed set can record the entire input in its tail
away from that set. Change coordinate n only once earlier coordinates
certify that the point is outside the closed set. This prevents a point
outside it from being sent into it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.Banach

open Unknot CubeLimit

/-- The pseudo-boundary, the union of the coordinate faces. -/
def pseudoBoundary : Set Cube := {x | ∃ i, (x i : ℝ) ∉ Ioo (0 : ℝ) 1}

private theorem cutoff {C : Set Cube} (hc : IsCompact C) (n : ℕ) :
    ∃ t : C(Cube, I),
      (∀ x : Cube, ∀ y ∈ C, (∀ i < n, x i = y i) → t x = 0) ∧
      (∀ x : Cube, (∀ y ∈ C, ¬Close (Finset.range n) (1 / (n + 1 : ℝ)) x y) → t x = 1) := by
  let A := head n ⁻¹' (head n '' C)
  let U := ⋃ y ∈ C, {x | Close (Finset.range n) (1 / (n + 1 : ℝ)) x y}
  have ha : IsClosed A := (hc.image (continuous_head n)).isClosed.preimage (continuous_head n)
  have hu : IsOpen U := isOpen_biUnion fun _ _ ↦
    isOpen_close continuous_id continuous_const _ _
  have hs : A ⊆ U := by
    rintro x ⟨y, hy, he⟩
    refine mem_iUnion₂.mpr ⟨y, hy, fun i hi ↦ ?_⟩
    have hi' : y i = x i := congrFun he ⟨i, Finset.mem_range.mp hi⟩
    rw [hi', sub_self, abs_zero]
    positivity
  obtain ⟨t, ht, ht', htr⟩ := exists_continuous_zero_one_of_isClosed ha hu.isClosed_compl
    (disjoint_compl_right.mono_left hs)
  refine ⟨⟨fun x ↦ ⟨t x, htr x⟩, t.continuous.subtype_mk _⟩, ?_, ?_⟩
  · intro x y hy he
    exact Subtype.ext (ht (show x ∈ A from ⟨y, hy, funext fun i ↦ (he i i.isLt).symm⟩))
  · intro x hx
    apply Subtype.ext
    apply ht'
    intro h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact hx y hy hxy

private def code (n : ℕ) (x : Cube) : I :=
  Nat.casesOn n.unpair.1 0 x

private theorem continuous_code (n : ℕ) : Continuous (code n) := by
  unfold code
  cases n.unpair.1 with
  | zero => exact continuous_const
  | succ i => exact continuous_apply i

/-- An embedding into the pseudo-boundary fixing a prescribed compact
subset and preserving any prescribed finite set of coordinates. -/
theorem embed_pseudoBoundary {C : Set Cube} (hc : IsCompact C) (hs : C ⊆ pseudoBoundary)
    (D : Finset ℕ) :
    ∃ f : Cube → Cube, IsEmbedding f ∧ (∀ x, f x ∈ pseudoBoundary) ∧ EqOn f id C ∧
      ∀ x, ∀ i ∈ D, f x i = x i := by
  choose t ht ht' using cutoff hc
  let f := fun (x : Cube) (n : ℕ) ↦ if n ∈ D then x n else
    Icc.convexComb (x n) (code n x) (t n x)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    by_cases h : n ∈ D
    · simp only [f, ite_eq_left h]
      exact continuous_apply n
    simp only [f, ite_eq_right h]
    exact Icc.continuous_convexComb_prod.comp
      ((continuous_apply n).prodMk ((continuous_code n).prodMk (t n).continuous))
  have same (x : Cube) (n : ℕ) (y) (hy : y ∈ C) (he : ∀ i < n, x i = y i) :
      f x n = x n := by simp [f, ht n x y hy he]
  have hfix : EqOn f id C := fun x hx ↦ funext fun n ↦ same x n x hx (fun _ _ ↦ rfl)
  have hrev (x : Cube) (hx : f x ∈ C) : f x = x := by
    funext n
    induction n using Nat.strong_induction_on with
    | ind n ih => exact same x n _ hx fun i hi ↦ (ih i hi).symm
  have tail (x : Cube) (hx : x ∉ C) : ∀ᶠ n in atTop, f x n = code n x := by
    obtain ⟨E, δ, hδ, he⟩ := separation hc.isClosed (isCompact_singleton (x := x))
      (disjoint_singleton_left.mpr hx)
    filter_upwards [eventually_gt_atTop (D.sup id), eventually_gt_atTop (E.sup id),
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hδ)]
      with n hn hn' hδ'
    have hnD : n ∉ D := fun h ↦ hn.not_ge (Finset.le_sup (f := id) h)
    have hE : E ⊆ Finset.range n := fun i hi ↦ Finset.mem_range.mpr
      ((Finset.le_sup (f := id) hi).trans_lt hn')
    have htn : t n x = 1 := ht' n x fun y hy hxy ↦
      he x rfl y (hxy.mono hE (le_of_lt hδ')) hy
    simp [f, hnD, htn]
  have hi : Function.Injective f := by
    intro x y hxy
    by_cases h : f x ∈ C
    · exact (hrev x h).symm.trans (hxy.trans (hrev y (hxy ▸ h)))
    have hx : x ∉ C := fun hx ↦ h (by rw [hfix hx]; exact hx)
    have hy : y ∉ C := fun hy ↦ h (by rw [hxy, hfix hy]; exact hy)
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((tail x hx).and (tail y hy))
    funext i
    obtain ⟨hx', hy'⟩ := hN _ (Nat.right_le_pair (i + 1) N)
    simpa [code] using hx'.symm.trans ((congrFun hxy _).trans hy')
  refine ⟨f, (hf.isClosedEmbedding hi).isEmbedding, fun x ↦ ?_, hfix,
    fun _ _ hi ↦ ite_eq_left hi⟩
  by_cases hx : x ∈ C
  · rw [hfix hx]
    exact hs hx
  obtain ⟨N, hN⟩ := eventually_atTop.1 (tail x hx)
  refine ⟨Nat.pair 0 N, ?_⟩
  rw [hN _ (Nat.right_le_pair 0 N)]
  simp [code]

end TopologyByExample.Banach
