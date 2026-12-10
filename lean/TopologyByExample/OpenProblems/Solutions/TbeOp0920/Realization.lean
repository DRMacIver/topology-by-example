/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic

/-!
# Prescribing the diametrical pairs of a compatible metric

A nonempty compact relation disjoint from the diagonal of a compact metric space can prescribe
the pairs at maximum distance, up to reversal. A family of continuous real-valued functions
indexed by the relation supplies the metric.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

variable {X : Type} [MetricSpace X]

/-- Give a compact metrizable space a compatible metric whose diametrical pairs are exactly the
members of a prescribed compact relation and their reversals. -/
theorem realize_relation [CompactSpace X] (K : Set (X × X)) (hK : IsCompact K)
    (hne : K.Nonempty) (hdiag : ∀ p ∈ K, p.1 ≠ p.2) :
    ∃ (Y : Type) (_ : MetricSpace Y) (e : X ≃ₜ Y) (r : ℝ), 0 < r ∧
      ∀ x y : X, r ≤ dist (e x) (e y) ↔ (x, y) ∈ K ∨ (y, x) ∈ K := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : Nonempty K := hne.to_subtype
  have : Nonempty (X × X) := hne.to_subtype.map Subtype.val
  obtain ⟨p, -, hmax⟩ := isCompact_univ.exists_isMaxOn
    (s := (univ : Set (X × X))) univ_nonempty
    (continuous_fst.dist continuous_snd).continuousOn
  let r := dist p.1 p.2 + 1
  have hr : 0 < r := by dsimp [r]; positivity
  have hbound (x y : X) : dist x y < r :=
    ((show dist x y ≤ dist p.1 p.2 from hmax (mem_univ (x, y)))).trans_lt (by dsimp [r]; linarith)
  have hden (x : X) (k : K) : 0 < dist x k.val.1 + dist x k.val.2 := by
    rcases eq_or_ne x k.val.1 with eq | ne
    · simpa [eq] using dist_pos.mpr (hdiag k.val k.property)
    · exact add_pos_of_pos_of_nonneg (dist_pos.mpr ne) dist_nonneg
  let u : C(X × K, ℝ) := {
    toFun := fun q =>
      r * (dist q.1 q.2.val.1 / (dist q.1 q.2.val.1 + dist q.1 q.2.val.2))
    continuous_toFun := by
      have h₁ : Continuous fun q : X × K => dist q.1 q.2.val.1 := by fun_prop
      have h₂ : Continuous fun q : X × K => dist q.1 q.2.val.2 := by fun_prop
      exact continuous_const.mul (h₁.div (h₁.add h₂) (fun q => (hden q.1 q.2).ne')) }
  have ub (x : X) (k : K) : 0 ≤ u (x, k) ∧ u (x, k) ≤ r := by
    refine ⟨mul_nonneg hr.le (div_nonneg dist_nonneg (hden x k).le), ?_⟩
    exact mul_le_of_le_one_right hr.le 
      ((div_le_one (hden x k)).2 (le_add_of_nonneg_right dist_nonneg))
  have uz (x : X) (k : K) : u (x, k) = 0 ↔ x = k.val.1 := by
    change r * (dist x k.val.1 / _) = 0 ↔ _
    simp [hr.ne', (hden x k).ne']
  have ur (x : X) (k : K) : u (x, k) = r ↔ x = k.val.2 := by
    change r * (dist x k.val.1 / _) = r ↔ _
    rw [mul_eq_left₀ hr.ne', div_eq_one_iff_eq (hden x k).ne']
    simp
  let g (x : X) := (x, u.curry x)
  let e : X ≃ₜ range g := (isEmbedding_graph u.curry.continuous).toHomeomorph
  refine ⟨range g, inferInstance, e, r, hr, fun x y => ?_⟩
  change r ≤ max (dist x y) (dist (u.curry x) (u.curry y)) ↔ _
  rw [le_max_iff, or_iff_right (hbound x y).not_ge]
  constructor
  · intro h
    have hex : ∃ k : K, r ≤ dist (u (x, k)) (u (y, k)) := by
      by_contra! hlt
      exact h.not_gt ((ContinuousMap.dist_lt_iff hr).2 hlt)
    obtain ⟨k, hk⟩ := hex
    rw [Real.dist_eq, le_abs] at hk
    obtain ⟨hx₀, hx₁⟩ := ub x k
    obtain ⟨hy₀, hy₁⟩ := ub y k
    rcases hk with hxy | hyx
    · right
      rw [(ur x k).mp (by linarith), (uz y k).mp (by linarith)]
      exact k.property
    · left
      rw [(uz x k).mp (by linarith), (ur y k).mp (by linarith)]
      exact k.property
  · have step (a b : X) (h : (a, b) ∈ K) : r ≤ dist (u.curry a) (u.curry b) := by
      let k : K := ⟨(a, b), h⟩
      have hle := ContinuousMap.dist_apply_le_dist (f := u.curry a) (g := u.curry b) k
      simpa only [ContinuousMap.curry_apply, (uz a k).mpr rfl, (ur b k).mpr rfl,
        Real.dist_eq, zero_sub, abs_neg, abs_of_pos hr] using hle
    rintro (h | h)
    · exact step x y h
    · simpa only [dist_comm (u.curry y)] using step y x h

/-- If a compact relation misses its transpose and a point in the first coordinate, then every
connected set of pairs sufficiently near maximum separation misses that point in one projection. -/
theorem orientation_threshold [CompactSpace X] (K : Set (X × X)) (hK : IsCompact K) (o : X)
    (hmiss : ∀ p ∈ K, p.1 ≠ o) (hrev : ∀ p ∈ K, p.swap ∉ K) (g : X × X → ℝ)
    (hg : Continuous g) {r : ℝ} (hr : 0 < r)
    (hfar : ∀ p, r ≤ g p → p ∈ K ∨ p.swap ∈ K) :
    ∃ δ : ℝ, 0 < δ ∧ δ < r ∧ ∀ Z : Set (X × X), IsPreconnected Z →
      (∀ p ∈ Z, δ ≤ g p) → (∀ p ∈ Z, p.1 ≠ o) ∨ (∀ p ∈ Z, p.2 ≠ o) := by
  let L := Prod.swap '' K
  have hL : IsCompact L := hK.image continuous_swap
  have hd : Disjoint K L := by
    refine disjoint_left.mpr ?_
    rintro _ hp ⟨q, hq, rfl⟩
    exact hrev q hq hp
  obtain ⟨U, T, hoU, hoT, hKU, hLT, hdUT⟩ := normal_separation hK.isClosed hL.isClosed hd
  let V := U ∩ {p : X × X | p.1 ≠ o}
  let W := T ∩ {p : X × X | p.2 ≠ o}
  have hoV : IsOpen V := hoU.inter (isOpen_ne_fun continuous_fst continuous_const)
  have hoW : IsOpen W := hoT.inter (isOpen_ne_fun continuous_snd continuous_const)
  have hs : IsCompact (V ∪ W)ᶜ := (hoV.union hoW).isClosed_compl.isCompact
  have hne : (V ∪ W)ᶜ.Nonempty := ⟨(o, o), fun h => h.elim (fun v => v.2 rfl)
    (fun w => w.2 rfl)⟩
  obtain ⟨p, hp, hmax⟩ := hs.exists_isMaxOn hne hg.continuousOn
  have hlt : g p < r := by
    by_contra! h
    rcases hfar p h with hk | hk
    · exact hp (Or.inl ⟨hKU hk, hmiss p hk⟩)
    · exact hp (Or.inr ⟨hLT ⟨p.swap, hk, rfl⟩, hmiss p.swap hk⟩)
  obtain ⟨δ, hd₁, hd₂⟩ := exists_between (max_lt hr hlt)
  refine ⟨δ, (le_max_left _ _).trans_lt hd₁, hd₂, fun Z hZ hsep => ?_⟩
  have hc : Z ⊆ V ∪ W := by
    intro q hq
    by_contra hbad
    have hle : g q ≤ g p := hmax hbad
    exact (not_lt_of_ge (hsep q hq)) (hle.trans_lt ((le_max_right _ _).trans_lt hd₁))
  have hdisj : Disjoint V W := hdUT.mono inter_subset_left inter_subset_left
  exact (hZ.subset_or_subset hoV hoW hdisj hc).imp (fun h p hp => (h hp).2)
    (fun h p hp => (h hp).2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0920
