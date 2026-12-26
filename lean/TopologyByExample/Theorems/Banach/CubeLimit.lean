/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith

/-!
# Recognising the Hilbert cube from finite projections

A homeomorphism at a finite stage gives a closed relation by allowing a small
error in the first coordinates. Choose the errors small enough to control
the inverse and make the relations nested. Their intersection is the graph
of a homeomorphism. This avoids any assumptions on the rate of continuity
of the finite-stage inverses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Banach

private theorem exists_all_closed {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {P : ℕ → X → Prop} (hc : ∀ n, IsClosed {x | P n x})
    (hm : ∀ n x, P (n + 1) x → P n x) (h : ∀ n, ∃ x, P n x) : ∃ x, ∀ n, P n x := by
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ {x | P n x}) (fun n x ↦ hm n x) h (hc 0).isCompact hc
  exact ⟨x, mem_iInter.mp hx⟩

/-- A decreasing sequence of closed correspondences between compact Hausdorff spaces
defines a homeomorphism when the intersection is single-valued in both directions. -/
theorem homeomorph_of_closed_relations {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y] (R : ℕ → X → Y → Prop)
    (hc : ∀ n, IsClosed {p : X × Y | R n p.1 p.2})
    (hm : ∀ n x y, R (n + 1) x y → R n x y)
    (hf : ∀ n x, ∃ y, R n x y) (hg : ∀ n y, ∃ x, R n x y)
    (hu : ∀ x y y', (∀ n, R n x y) → (∀ n, R n x y') → y = y')
    (hv : ∀ y x x', (∀ n, R n x y) → (∀ n, R n x' y) → x = x') :
    ∃ e : X ≃ₜ Y, ∀ n x, R n x (e x) := by
  have hf' (x : X) : ∃ y, ∀ n, R n x y :=
    exists_all_closed (fun n ↦ (hc n).preimage (continuous_const.prodMk continuous_id))
      (fun n y ↦ hm n x y) (fun n ↦ hf n x)
  choose f h using hf'
  have he (x : X) (y : Y) : f x = y ↔ ∀ n, R n x y :=
    ⟨fun hxy ↦ hxy ▸ h x, hu x (f x) y (h x)⟩
  have hb : Bijective f := by
    refine ⟨fun x y hxy ↦ hv (f y) x y ((he x _).mp hxy) (h y), fun y ↦ ?_⟩
    obtain ⟨x, hx⟩ := exists_all_closed (P := fun n x ↦ R n x y)
      (fun n ↦ (hc n).preimage (continuous_id.prodMk continuous_const))
      (fun n x ↦ hm n x y) (fun n ↦ hg n y)
    exact ⟨x, (he x y).mpr hx⟩
  have hcont : Continuous f := by
    apply continuous_of_isClosed_graph
    convert isClosed_iInter hc using 1
    ext p
    rw [mem_iInter]
    exact he p.1 p.2
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hb) hcont,
    fun n x ↦ h x n⟩

namespace CubeLimit

variable {K : Set (ℕ → ℝ)} {n : ℕ}

/-- The first `n` coordinates of a sequence. -/
def head {T : Type*} (n : ℕ) (x : ℕ → T) : Fin n → T := fun i ↦ x i

/-- The body seen in the first `n` coordinates. -/
def base (K : Set (ℕ → ℝ)) (n : ℕ) := head n '' K

theorem continuous_head {T : Type*} [TopologicalSpace T] (n : ℕ) :
    Continuous (head (T := T) n) := continuous_pi fun i ↦ continuous_apply i.val

theorem surjective_head (n : ℕ) : Surjective (head (T := unitInterval) n) := by
  intro x
  refine ⟨fun i ↦ if h : i < n then x ⟨i, h⟩ else 0, funext fun i ↦ ?_⟩
  simp only [head, dite_eq_left i.isLt]

/-- A parametrisation of a coordinate projection of the compact set. -/
abbrev Chart (K : Set (ℕ → ℝ)) (n : ℕ) := (Fin n → unitInterval) ≃ₜ base K n

private structure Stage (K : Set (ℕ → ℝ)) (n : ℕ) where
  e : Chart K n
  δ : ℝ
  pos : 0 < δ
  small : 2 * δ ≤ (1 / 2 : ℝ) ^ n
  inv : ∀ u v, dist (e u) (e v) ≤ 2 * δ → dist u v ≤ (1 / 2 : ℝ) ^ n

private theorem stage_exists (hk : IsCompact K) (e : Chart K n) {r : ℝ} (hr : 0 < r) :
    ∃ s : Stage K n, s.e = e ∧ s.δ ≤ r := by
  let : CompactSpace (base K n) :=
    isCompact_iff_compactSpace.mp (hk.image (continuous_head n))
  have ht : 0 < (1 / 2 : ℝ) ^ n := by positivity
  obtain ⟨d, hd, he⟩ :=
    Metric.uniformContinuous_iff.mp (CompactSpace.uniformContinuous_of_continuous
      e.symm.continuous) _ ht
  obtain ⟨a, ha, ha'⟩ := exists_between (lt_min hr (lt_min (half_pos hd) (half_pos ht)))
  obtain ⟨har, ha''⟩ := lt_min_iff.mp ha'
  obtain ⟨had, hat⟩ := lt_min_iff.mp ha''
  refine ⟨⟨e, a, ha, by linarith, ?_⟩, rfl, har.le⟩
  intro u v huv
  have h := he (a := e u) (b := e v) (by linarith)
  simpa only [Homeomorph.symm_apply_apply] using h.le

private def Stage.rel (s : Stage K n) (x : ℕ → unitInterval) (y : K) : Prop :=
  dist (s.e (head n x)).val (head n y.val) ≤ s.δ

private theorem Stage.closed (s : Stage K n) :
    IsClosed {p : (ℕ → unitInterval) × K | s.rel p.1 p.2} :=
  isClosed_le ((continuous_subtypeVal.comp (s.e.continuous.comp
    ((continuous_head n).comp continuous_fst))).dist
      ((continuous_head n).comp (continuous_subtypeVal.comp continuous_snd))) continuous_const

private theorem head_ext {T : Type*} [MetricSpace T] {x y : ℕ → T}
    (h : ∀ n, dist (head n x) (head n y) ≤ (1 / 2 : ℝ) ^ n) : x = y := by
  funext i
  apply dist_le_zero.mp
  refine le_of_tendsto_of_tendsto tendsto_const_nhds
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num : (1 / 2 : ℝ) < 1)) ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  exact (dist_le_pi_dist (head n x) (head n y) ⟨i, hn⟩).trans (h n)

private theorem Stage.refine (hk : IsCompact K) (s : Stage K n)
    (step : ∀ (e : Chart K n) {ε : ℝ}, 0 < ε → ∃ g : Chart K (n + 1),
      ∀ x : ℕ → unitInterval, dist (fun i : Fin n ↦ (g (head (n + 1) x)).val i.castSucc)
        (e (head n x)).val < ε) :
    ∃ t : Stage K (n + 1), ∀ x y, t.rel x y → s.rel x y := by
  obtain ⟨g, hg⟩ := step s.e (half_pos s.pos)
  obtain ⟨t, ht, ht'⟩ := stage_exists hk g (half_pos s.pos)
  refine ⟨t, fun x y hxy ↦ ?_⟩
  apply (dist_pi_le_iff s.pos.le).mpr
  intro i
  unfold rel at hxy
  rw [ht] at hxy
  have h₁ := (dist_le_pi_dist _ _ i).trans (hg x).le
  have h₂ := (dist_le_pi_dist _ _ i.castSucc).trans (hxy.trans ht')
  exact (dist_triangle_left _ _ _).trans ((add_le_add h₁ h₂).trans (add_halves s.δ).le)

private theorem limit (s : ∀ n, Stage K n) [CompactSpace K]
    (hm : ∀ n x y, (s (n + 1)).rel x y → (s n).rel x y) :
    Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  have hf (n) (x : ℕ → unitInterval) : ∃ y, (s n).rel x y := by
    obtain ⟨y, hy, he⟩ := ((s n).e (head n x)).property
    refine ⟨⟨y, hy⟩, ?_⟩
    unfold Stage.rel
    rw [he, dist_self]
    exact (s n).pos.le
  have hg (n) (y : K) : ∃ x, (s n).rel x y := by
    obtain ⟨x, hx⟩ := surjective_head n
      ((s n).e.symm ⟨head n y.val, mem_image_of_mem _ y.property⟩)
    refine ⟨x, ?_⟩
    unfold Stage.rel
    rw [hx, Homeomorph.apply_symm_apply, dist_self]
    exact (s n).pos.le
  have hu (x : ℕ → unitInterval) (y z : K)
      (hy : ∀ n, (s n).rel x y) (hz : ∀ n, (s n).rel x z) : y = z := by
    apply Subtype.ext
    apply head_ext
    intro n
    exact (dist_triangle_left _ _ _).trans ((add_le_add (hy n) (hz n)).trans
      ((two_mul (s n).δ).symm.trans_le (s n).small))
  have hv (y : K) (x z : ℕ → unitInterval)
      (hx : ∀ n, (s n).rel x y) (hz : ∀ n, (s n).rel z y) : x = z := by
    apply head_ext
    intro n
    apply (s n).inv
    rw [Subtype.dist_eq]
    exact (dist_triangle_right _ _ (head n y.val)).trans ((add_le_add (hx n) (hz n)).trans
      (two_mul (s n).δ).symm.le)
  obtain ⟨e, -⟩ := homeomorph_of_closed_relations (fun n ↦ (s n).rel)
    (fun n ↦ (s n).closed) hm hf hg hu hv
  exact ⟨e.symm⟩

/-- If every finite chart extends to the next stage with arbitrarily small
error in the old coordinates, the compact space is a Hilbert cube. -/
theorem homeomorph (hk : IsCompact K) (hn : K.Nonempty)
    (step : ∀ n (e : Chart K n) {ε : ℝ}, 0 < ε → ∃ g : Chart K (n + 1),
      ∀ x : ℕ → unitInterval, dist (fun i : Fin n ↦ (g (head (n + 1) x)).val i.castSucc)
        (e (head n x)).val < ε) : Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨b, hb⟩ := hn.image (head 0)
  let e₀ : Chart K 0 :=
    { toFun := fun _ ↦ ⟨b, hb⟩
      invFun := fun _ ↦ 0
      left_inv := fun _ ↦ Subsingleton.elim _ _
      right_inv := fun _ ↦ Subsingleton.elim _ _
      continuous_toFun := continuous_const
      continuous_invFun := continuous_const }
  obtain ⟨a, -, -⟩ := stage_exists hk e₀ zero_lt_one
  choose nextStage hnext using fun n (s : Stage K n) ↦ s.refine hk (step n)
  let s : ∀ n, Stage K n := Nat.rec a nextStage
  have hm (n : ℕ) (x : ℕ → unitInterval) (y : K) :
      (s (n + 1)).rel x y → (s n).rel x y := hnext n (s n) x y
  exact limit s hm

end CubeLimit

end TopologyByExample.Banach
