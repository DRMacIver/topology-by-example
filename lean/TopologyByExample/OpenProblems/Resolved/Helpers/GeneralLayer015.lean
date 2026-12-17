/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer014
public import Mathlib.Topology.UnitInterval
import Mathlib.Order.CompletePartialOrder

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer015`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0508/Contractions.lean
section _Consolidated_001

/-!
# Controlled fillings from local contractions

For a compact metric space with fine covers of bounded multiplicity, only a
bounded number of dimensions require metric estimates when filling the faces.
Choose the allowable errors in descending order of dimension and then choose
a sufficiently fine cover. Faces with no common point require only a global
contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {Y : Type} [MetricSpace Y]

/-- A contraction on a subset, given by a homotopy on the ambient space. -/
def Contracts (H : I × Y → Y) (U : Set Y) : Prop :=
  Continuous H ∧ (∀ x, H (0, x) = x) ∧ ∀ x ∈ U, ∀ y ∈ U, H (1, x) = H (1, y)

/-- Each point has a neighborhood contracting to it by a homotopy fixing the point. -/
def Local (Y : Type) [MetricSpace Y] : Prop :=
  ∀ a : Y, ∃ (U : Set Y) (H : I × Y → Y), IsOpen U ∧ a ∈ U ∧
    Contracts H U ∧ ∀ t, H (t, a) = a

/-- The covers have multiplicity at most `m`, independently of the mesh. -/
def Fine (Y : Type) [MetricSpace Y] (m : ℕ) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ (ι : Type) (_ : Finite ι) (U : ι → Set Y),
    (∀ i, IsOpen (U i)) ∧ (∀ y, ∃ i, y ∈ U i) ∧
    (∀ i, ∀ x ∈ U i, ∀ y ∈ U i, dist x y ≤ η) ∧
    ∀ s : Finset ι, ∀ y, (∀ i ∈ s, y ∈ U i) → s.card ≤ m

/-- A uniform radius suffices for contractions near any point. -/
private def Shrinks (Y : Type) [MetricSpace Y] (δ ε : ℝ) : Prop :=
  ∀ a : Y, ∃ H : I × Y → Y, Contracts H (closedBall a δ) ∧
    ∀ t, ∀ x ∈ closedBall a δ, dist (H (t, x)) a ≤ ε

variable [CompactSpace Y]

private theorem uniform_shrink (hl : Local Y) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ Shrinks Y δ ε := by
  have h (a : Y) : ∃ (V : Set Y) (H : I × Y → Y), IsOpen V ∧ a ∈ V ∧
      Contracts H V ∧ ∀ t, ∀ x ∈ V, dist (H (t, x)) a < ε / 2 := by
    obtain ⟨U, H, ho, ha, ⟨hc, h0, h1⟩, hfix⟩ := hl a
    have hs : (univ : Set I) ×ˢ {a} ⊆ H ⁻¹' ball a (ε / 2) := by
      rintro ⟨t, x⟩ ⟨_, hx⟩
      change x = a at hx
      subst x
      exact mem_preimage.mpr (by rw [hfix]; exact mem_ball_self (half_pos hε))
    obtain ⟨S, V, _, hv, hS, hV, hsub⟩ := generalized_tube_lemma isCompact_univ
      isCompact_singleton (isOpen_ball.preimage hc) hs
    exact ⟨U ∩ V, H, ho.inter hv, ⟨ha, hV rfl⟩,
      ⟨hc, h0, fun x hx y hy ↦ h1 x hx.1 y hy.1⟩,
      fun t x hx ↦ hsub (show (t, x) ∈ S ×ˢ V from ⟨hS (mem_univ _), hx.2⟩)⟩
  choose V H ho ha hc hd using h
  obtain ⟨δ, hδ, hn⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, ha x⟩)
  refine ⟨δ / 2, half_pos hδ, fun x ↦ ?_⟩
  obtain ⟨a, hsub⟩ := hn x (mem_univ x)
  have hs := (closedBall_subset_ball (half_lt_self hδ)).trans hsub
  refine ⟨H a, ⟨(hc a).1, (hc a).2.1, fun u hu v hv ↦ (hc a).2.2 u (hs hu) v (hs hv)⟩,
    fun t y hy ↦ ?_⟩
  have hxa := hd a 0 x (hsub (mem_ball_self hδ))
  rw [(hc a).2.1] at hxa
  exact (dist_triangle_right _ _ a).trans
    ((add_le_add (hd a t y (hs hy)).le hxa.le).trans_eq (add_halves ε))

private theorem radii (hl : Local Y) (m : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (η : ℝ) (r : ℕ → ℝ), 0 < η ∧ (∀ k, 2 * η ≤ r k ∧ r k ≤ ε) ∧
      ∀ k, 2 ≤ k → k ≤ m → Shrinks Y (r (k - 1)) (r k / 2) := by
  induction m generalizing ε with
  | zero =>
    exact ⟨ε / 2, fun _ ↦ ε, half_pos hε, fun _ ↦ ⟨by linarith, le_rfl⟩,
      fun k hk hk' ↦ by omega⟩
  | succ m ih =>
    obtain ⟨δ, hδ, hs⟩ := uniform_shrink hl (half_pos hε)
    obtain ⟨η, r, hη, hr, hctrl⟩ := ih (lt_min hδ hε)
    let R (k : ℕ) := if k ≤ m then r k else ε
    have le (k : ℕ) : r k ≤ ε := (hr k).2.trans (min_le_right _ _)
    refine ⟨η, R, hη, fun k ↦ ?_, fun k hk hkm ↦ ?_⟩
    · dsimp [R]
      split
      · exact ⟨(hr k).1, le k⟩
      · exact ⟨(hr k).1.trans (le k), le_rfl⟩
    · simp only [R, ite_eq_left (show k - 1 ≤ m by omega)]
      by_cases h : k ≤ m
      · rw [ite_eq_left h]
        exact hctrl k hk h
      rw [ite_eq_right h]
      intro a
      obtain ⟨H, ⟨hc, h0, h1⟩, hdist⟩ := hs a
      have hsub : closedBall a (r (k - 1)) ⊆ closedBall a δ :=
        closedBall_subset_closedBall ((hr _).2.trans (min_le_left _ _))
      exact ⟨H, ⟨hc, h0, fun x hx y hy ↦ h1 x (hsub hx) y (hsub hy)⟩,
        fun t x hx ↦ hdist t x (hsub hx)⟩

/-- A globally contractible compact metric space with local contractions and
finite multiplicity bounds for arbitrarily fine covers has the fixed-point property. -/
theorem fixedPoint_of_contractions [Nonempty Y] {m : ℕ} (hc : Fine Y m)
    (hl : Local Y) (hg : ∃ H : I × Y → Y, Contracts H univ) : HasFixedPointProperty Y := by
  classical
  apply fixedPoint_of_faces
  intro ε hε
  obtain ⟨η, r, hη, hr, hk⟩ := radii hl m hε
  obtain ⟨ι, hι, U, ho, hcov, hmesh, hmult⟩ := hc η hη
  refine ⟨ι, hι, U, r, ho, hcov, fun k ↦ (hr k).2, ?_, ?_⟩
  · intro i
    by_cases h : (U i).Nonempty
    · obtain ⟨y, hy⟩ := h
      exact ⟨y, fun z hz ↦ (hmesh i y hy z hz).trans (by linarith [(hr 1).1])⟩
    · exact ⟨Classical.arbitrary Y, fun z hz ↦ (h ⟨z, hz⟩).elim⟩
  · intro s hs f hf hd
    let P (y : Y) := ∀ z, (∀ i ∈ s, z ∈ U i) → dist y z ≤ r s.card
    have hf' : Continuous fun p : I × ↥(rim s) ↦ (p.1, f p.2.val) :=
      continuous_fst.prodMk ((continuousOn_iff_continuous_domRestrict.mp hf).comp continuous_snd)
    by_cases h : ∃ a, ∀ i ∈ s, a ∈ U i
    · obtain ⟨a, ha⟩ := h
      obtain ⟨H, ⟨hH, h0, h1⟩, hb⟩ := hk _ hs (hmult s a ha) a
      have hx (x : ↥(rim s)) : f x.val ∈ closedBall a (r (s.card - 1)) :=
        hd _ x.property _ ha
      refine extend_face hs (P := P) (fun p ↦ H (p.1, f p.2.val)) (hH.comp hf')
        (fun x ↦ h0 _) (fun x y ↦ h1 _ (hx x) _ (hx y)) ?_
      intro t x z hz
      obtain ⟨i, hi⟩ := Finset.card_pos.mp (show 0 < s.card by omega)
      exact (dist_triangle _ a _).trans
        ((add_le_add (hb t _ (hx x)) (hmesh i _ (ha i hi) _ (hz i hi))).trans
          (by linarith [(hr s.card).1]))
    · obtain ⟨H, hH, h0, h1⟩ := hg
      exact extend_face hs (P := P) (fun p ↦ H (p.1, f p.2.val)) (hH.comp hf')
        (fun x ↦ h0 _) (fun _ _ ↦ h1 _ (mem_univ _) _ (mem_univ _))
        (fun _ _ z hz ↦ (h ⟨z, hz⟩).elim)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end

end _Consolidated_001
