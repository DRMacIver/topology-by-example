/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer018
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer019
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Instances.AddCircle.Defs

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer020`

DAG-level domain-clustered bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0928/Code.lean
section _Consolidated_001

/-!
# Compact parameters for the direction of a graph interval

A block, an offset and a pair of barycentric weights specify a
direction. At a finite block the offset makes the angular coordinate
sensitive to motion along a portion with constant weights. On the
limiting circle the offset disappears.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

/-- A block, an offset and the weight of the next tip. -/
abbrev Code := Block × unitInterval × unitInterval

/-- The coordinate within the current unit arc of the direction space. -/
def mix (d : Code) := avg d.1.val.1 d.2.1 d.2.2

/-- The normalized deficits at the tips. -/
def bary (d : Code) := weights (I d.1) d.2.2

theorem mix_c : Continuous mix := by
  have hr : Continuous (fun d : Code => R d.1) := R_c.comp continuous_fst
  have ht : Continuous (fun d : Code => (d.2.1 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.fst
  have hu : Continuous (fun d : Code => (d.2.2 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.snd
  exact ((hu.add (hr.mul ht)).div (continuous_const.add hr)
    (fun d => by change (1 : ℝ) + R d.1 ≠ 0; have : 0 ≤ R d.1 := d.1.val.1.property.1
                 linarith)).subtype_mk _

theorem bary_c : Continuous bary := by
  apply continuous_iff_continuousAt.mpr
  intro d
  have e := ((I_c.comp continuous_fst).continuousAt (x := d)).preimage_mem_nhds
    (isOpen_discrete _ |>.mem_nhds (mem_singleton (I d.1)))
  apply ((weights_c (I d.1)).comp continuous_snd.snd).continuousAt.congr
  filter_upwards [e] with x hx
  exact congrArg (fun i => weights i x.2.2) (show I x.1 = I d.1 from hx).symm

theorem mix_lim {d : Code} (h : R d.1 = 0) : mix d = d.2.2 := by
  apply (avg_eq ..).mpr
  change (d.2.2 : ℝ) + R d.1 * _ = _ * (1 + R d.1)
  rw [h]
  ring

/-- The finite code starting at block k. -/
def code (k : ℕ) (t u : unitInterval) : Code := (block k, t, u)

theorem code_cases (d : Code) : R d.1 = 0 ∨ ∃ k t u, d = code k t u :=
  (block_cases d.1).imp_right fun ⟨k, e⟩ => ⟨k, d.2.1, d.2.2, Prod.ext e rfl⟩

theorem weights_inj {i : L} {u v : unitInterval} (e : weights i u = weights i v) : u = v := by
  have h := congrFun e (i + 1)
  have hn : i + 1 ≠ i := (by decide : ∀ j : L, j + 1 ≠ j) i
  exact Subtype.ext (by simpa [weights, arm, hn] using h)

theorem weights_next {i : L} {u v : unitInterval} (e : weights i u = weights (i + 1) v) :
    u = 1 ∧ v = 0 := by
  have hi := congrFun e i
  have hj := congrFun e (i + 1)
  have hn : i ≠ i + 1 ∧ i ≠ i + 1 + 1 ∧ i + 1 ≠ i + 1 + 1 :=
    (by decide : ∀ j : L, j ≠ j + 1 ∧ j ≠ j + 1 + 1 ∧ j + 1 ≠ j + 1 + 1) i
  simp [weights, arm, hn.1, hn.1.symm, hn.2.1, hn.2.2] at hi hj
  exact ⟨Subtype.ext (show (u : ℝ) = 1 by linarith), Subtype.ext (show (v : ℝ) = 0 by linarith)⟩

theorem bary_mem (d : Code) (i : L) : bary d i ∈ Icc (0 : ℝ) 1 := by
  have h : I d.1 ≠ I d.1 + 1 := (by decide : ∀ j : L, j ≠ j + 1) _
  simp only [bary, weights, Pi.add_apply, arm, Pi.single_apply]
  have hu := d.2.2.property
  split_ifs with h₁ h₂ h₂
  · exact (h (h₁.symm.trans h₂)).elim
  · constructor <;> linarith [hu.1, hu.2]
  · rw [zero_add]
    exact hu
  · norm_num

/-- Coincident positions on the winding ray or on its limiting circle. -/
def Coincide (d e : Code) : Prop :=
  (R d.1 = 0 ∧ R e.1 = 0 ∧ bary d = bary e) ∨
  ∃ (k l : ℕ) (t u s v : unitInterval), d = code k t u ∧ e = code l s v ∧
    (k : ℝ) + mix d = l + (mix e : ℝ)

theorem Coincide.symm {d e : Code} (h : Coincide d e) : Coincide e d := by
  rcases h with ⟨x, y, z⟩ | ⟨k, l, t, u, s, v, hd, he, hm⟩
  · exact Or.inl ⟨y, x, z.symm⟩
  · exact Or.inr ⟨l, k, s, v, t, u, he, hd, hm.symm⟩

theorem mix_zero (k : ℕ) : mix (code k 0 0) = 0 := by
  apply (avg_eq ..).mpr
  change 0 + _ * (0 : ℝ) = 0 * _
  ring

theorem mix_one (k : ℕ) : mix (code k 1 1) = 1 := by
  apply (avg_eq ..).mpr
  change 1 + _ * (1 : ℝ) = 1 * _
  ring

theorem blocks_eq {k l : ℕ} {t s : unitInterval} (h : (k : ℝ) + t = l + (s : ℝ)) :
    (k = l ∧ t = s) ∨ (l = k + 1 ∧ t = 1 ∧ s = 0) ∨ (k = l + 1 ∧ t = 0 ∧ s = 1) := by
  have t₀ := t.property.1
  have t₁ := t.property.2
  have s₀ := s.property.1
  have s₁ := s.property.2
  rcases lt_trichotomy k l with hl | rfl | hg
  · have he : (k : ℝ) + 1 ≤ l := by exact_mod_cast hl
    exact Or.inr (Or.inl ⟨by exact_mod_cast (show (l : ℝ) = k + 1 by linarith),
      Subtype.ext (show (t : ℝ) = 1 by linarith), Subtype.ext (show (s : ℝ) = 0 by linarith)⟩)
  · exact Or.inl ⟨rfl, Subtype.ext (add_left_cancel h)⟩
  · have he : (l : ℝ) + 1 ≤ k := by exact_mod_cast hg
    exact Or.inr (Or.inr ⟨by exact_mod_cast (show (k : ℝ) = l + 1 by linarith),
      Subtype.ext (show (t : ℝ) = 0 by linarith), Subtype.ext (show (s : ℝ) = 1 by linarith)⟩)

theorem coincide_finite {k l : ℕ} {t u s v : unitInterval} (h : (k : ℝ) + t = l + (s : ℝ))
    (hw : weights k u = weights l v) : Coincide (code k t u) (code l s v) := by
  refine Or.inr ⟨k, l, t, u, s, v, rfl, rfl, ?_⟩
  rcases blocks_eq h with ⟨rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · rw [weights_inj hw]
  · rw [Nat.cast_add, Nat.cast_one] at hw
    obtain ⟨rfl, rfl⟩ := weights_next hw
    rw [mix_one, mix_zero]
    simp
  · rw [Nat.cast_add, Nat.cast_one] at hw
    obtain ⟨rfl, rfl⟩ := weights_next hw.symm
    rw [mix_one, mix_zero]
    simp

/-- A continuous choice of the common output of a closed relation
on a compact parameter space. -/
theorem factor_closed {Y Z Q : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    [TopologicalSpace Q] [CompactSpace Z] (E : Y → Z → Prop)
    (hc : IsClosed {p : Y × Z | E p.1 p.2}) (hs : ∀ y, ∃ z, E y z)
    (f : Z → Q) (hf : Continuous f)
    (hu : ∀ y z z', E y z → E y z' → f z = f z') :
    ∃ g : Y → Q, Continuous g ∧ ∀ y z, E y z → g y = f z := by
  choose s hs using hs
  refine ⟨fun y => f (s y), ?_, fun y z hz => hu y _ _ (hs y) hz⟩
  apply continuous_iff_isClosed.mpr
  intro C hC
  have he : (fun y => f (s y)) ⁻¹' C =
      Prod.fst '' ({p : Y × Z | E p.1 p.2} ∩ Prod.snd ⁻¹' (f ⁻¹' C)) := by
    ext y
    constructor
    · exact fun h => ⟨(y, s y), ⟨hs y, h⟩, rfl⟩
    · rintro ⟨⟨y, z⟩, ⟨hy, hz⟩, rfl⟩
      exact (show f (s y) ∈ C by rw [hu y _ _ (hs y) hy]; exact hz)
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ (hc.inter ((hC.preimage hf).preimage continuous_snd))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_001

-- Source: TbeOp0928/Deficit.lean
section _Consolidated_002

/-!
# The extreme coordinates along a family of segments

Occurrences of a given tip are three time units apart. The two
nearest visits therefore suffice to measure the deficit of that
coordinate on a segment lying between them.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

private theorem loss_le {a : A} {s t y d : ℝ} {n : ℕ} (hs : Segment a s t)
    (hy : y ∈ Icc s t) (he : |y - n| = d) (hd : d ≤ 1 / 2) :
    loss a n ≤ 2 * d := by
  obtain ⟨h₁, h₂⟩ := abs_le.mp (he.trans_le hd)
  have hp : pos (run y) n = 1 - 2 * d := by
    rw [run_pos (hs.start.trans hy.1), walk_eq (n := n) (by linarith) (by linarith), he]
    simp [arm]
  have h : pos (run y) n ≤ tip a n := (tip_max a n).2 ⟨_, hs.mem hy, rfl⟩
  unfold loss
  linarith

private theorem loss_ge {a : A} {s t d : ℝ} {n : ℕ} (hs : Segment a s t)
    (hd : d ≤ 1 / 2) (hl : n + d ≤ s) (hu : t ≤ n + 3 - d) : 2 * d ≤ loss a n := by
  by_cases h : loss a n < 1
  · obtain ⟨y, j, hy, hj, he⟩ := near_tip hs h
    have hm := congrArg Fin.val hj
    simp only [Fin.val_natCast] at hm
    rcases (show j ≤ n ∨ n + 3 ≤ j by omega) with h' | h'
    · have : (j : ℝ) ≤ n := by exact_mod_cast h'
      linarith [hy.1, le_abs_self (y - j)]
    · have : (n : ℝ) + 3 ≤ j := by exact_mod_cast h'
      linarith [hy.2, neg_le_abs (y - j)]
  · linarith

theorem segment_loss {a : A} {k : ℕ} {t u h : unitInterval}
    (hp : PathData ((h : ℝ) / 8) t u)
    (hs : Segment a ((k : ℝ) + left ((h : ℝ) / 8) t u)
      ((k : ℝ) + right ((h : ℝ) / 8) t u)) :
    loss a = ((h : ℝ) / 4) • weights k u := by
  let ρ := (h : ℝ) / 8
  let b := left ρ t u
  let c := right ρ t u
  have hρ : 0 ≤ ρ := div_nonneg h.property.1 (by norm_num)
  have hρ' : ρ ≤ 1 / 8 := div_le_div_of_nonneg_right h.property.2 (by norm_num)
  obtain ⟨_, _, hb, hc, _, hl, hr, hm, hn⟩ :=
    path_bounds hρ hρ' t.property u.property hp
  change Segment a (k + b) (k + c) at hs
  change max 0 (3 - c) = _ at hm
  change max 0 (b - 1) = _ at hn
  change b ≥ _ at hl
  change c ≤ _ at hr
  change b ≤ _ at hb
  change _ ≤ c at hc
  have h₀ : loss a k = 2 * (ρ * (1 - (u : ℝ))) := by
    have hd : ρ * (1 - (u : ℝ)) ≤ 1 / 2 :=
      (mul_le_of_le_one_right hρ (by linarith [u.property.1])).trans (by linarith)
    apply le_antisymm
    · have hx : ((k + 3 : ℕ) : L) = k := by
        apply Fin.ext
        simp only [Fin.val_natCast]
        omega
      rw [← hx]
      apply loss_le (n := k + 3) (y := k + min 3 c) hs _ _ hd
      · exact ⟨add_le_add_right (le_min (by linarith) (by linarith)) _,
          add_le_add_right (min_le_right _ _) _⟩
      · push_cast
        rw [abs_of_nonpos (by linarith [min_le_left (3 : ℝ) c]), ← hm]
        rcases le_total 3 c with h' | h'
        · rw [min_eq_left h', max_eq_left (by linarith)]
          ring
        · rw [min_eq_right h', max_eq_right (by linarith)]
          ring
    · rcases le_total c 3 with hh | hh
      · rw [max_eq_right (by linarith)] at hm
        apply loss_ge hs hd <;> linarith
      · rw [max_eq_left (by linarith)] at hm
        linarith [los_nn a k]
  have h₁ : loss a ((k + 1 : ℕ) : L) = 2 * (ρ * (u : ℝ)) := by
    have hd : ρ * (u : ℝ) ≤ 1 / 2 :=
      (mul_le_of_le_one_right hρ u.property.2).trans (by linarith)
    apply le_antisymm
    · apply loss_le (n := k + 1) (y := k + max 1 b) hs _ _ hd
      · exact ⟨add_le_add_right (le_max_right _ _) _,
          add_le_add_right (max_le (by linarith) (by linarith)) _⟩
      · push_cast
        rw [abs_of_nonneg (by linarith [le_max_left (1 : ℝ) b]), ← hn]
        rcases le_total 1 b with h' | h'
        · rw [max_eq_right h', max_eq_right (by linarith)]
          ring
        · rw [max_eq_left h', max_eq_left (by linarith)]
          ring
    · rcases le_total 1 b with hh | hh
      · rw [max_eq_right (by linarith)] at hn
        apply loss_ge hs hd <;> push_cast <;> linarith
      · rw [max_eq_left (by linarith)] at hn
        linarith [los_nn a ((k + 1 : ℕ) : L)]
  have h₂ : loss a ((k + 2 : ℕ) : L) = 0 := by
    apply tip_hit
    exact hs.mem (by push_cast; constructor <;> linarith)
  have h3 (i : L) : i = k ∨ i = ((k + 1 : ℕ) : L) ∨ i = ((k + 2 : ℕ) : L) := by
    simp only [Fin.ext_iff, Fin.val_natCast]
    omega
  funext i
  rcases h3 i with rfl | rfl | rfl
  · rw [h₀]
    simp [weights, arm, ρ]
    ring
  · rw [h₁]
    simp [weights, arm, ρ]
    ring
  · rw [h₂]
    simp [weights, arm]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_002

-- Source: TbeOp0928/Direction.lean
section _Consolidated_003

/-!
# Parametrizing the compact winding ray

A unit interval on each block traces the ray, including its limiting circle.
The height formula avoids inversion at zero, and the angular coordinate is
defined directly in terms of the edge label.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

open Knaster54.Winding hiding L

private def height (b : Block) (u : unitInterval) : ℝ :=
  R b / (R b + step * (1 - R b + R b * u))

private theorem den_pos (b : Block) (u : unitInterval) :
    0 < R b + step * (1 - R b + R b * u) := by
  have h0 : 0 ≤ R b := b.val.1.property.1
  have h1 : R b ≤ 1 := b.val.1.property.2
  have h2 := mul_nonneg h0 u.property.1
  by_cases h : R b = 0
  · simpa [h] using step_pos
  exact add_pos_of_pos_of_nonneg (lt_of_le_of_ne h0 (Ne.symm h))
    (mul_nonneg step_pos.le (add_nonneg (sub_nonneg.mpr h1) h2))

private theorem height_mem (b : Block) (u : unitInterval) : height b u ∈ unitInterval := by
  have h0 : 0 ≤ R b := b.val.1.property.1
  have h1 : R b ≤ 1 := b.val.1.property.2
  exact ⟨div_nonneg h0 (den_pos b u).le, (div_le_one (den_pos b u)).mpr
    (le_add_of_nonneg_right (mul_nonneg step_pos.le (add_nonneg (sub_nonneg.mpr h1)
      (mul_nonneg h0 u.property.1))))⟩

private theorem height_block (k : ℕ) (u : unitInterval) :
    height (block k) u = z (step * ((k : ℝ) + u)) := by
  have hp := den_pos (block k) u
  rw [height, div_eq_iff hp.ne', R_block, z, z]
  have hstep := step_pos
  have hu := u.property.1
  field_simp
  ring

/-- Map a point on the compact family of blocks into the winding ray. -/
@[no_expose] def dir (b : Block) (u : unitInterval) : S :=
  ⟨(⟨_, height_mem b u⟩, phase (I b) u), by
    change height b u = 0 ∨ phase (I b) u = (((height b u)⁻¹ - 1 : ℝ) : Phase)
    rcases block_cases b with hb | ⟨k, rfl⟩
    · left
      simp [height, hb]
    · right
      rw [I_block, height_block, phase_nat]
      simp [z]⟩

theorem dir_c : Continuous (uncurry dir) := by
  apply Continuous.subtype_mk
  apply Continuous.prodMk
  · apply Continuous.subtype_mk
    have cr := R_c.comp (continuous_fst (Y := unitInterval))
    exact cr.div (cr.add (continuous_const.mul
      ((continuous_const.sub cr).add (cr.mul continuous_snd.subtypeVal)))) fun p =>
        (den_pos p.1 p.2).ne'
  · have hi : Continuous (fun b => ((I b).val : ℝ)) :=
      (continuous_of_discreteTopology (f := fun i : L => (i.val : ℝ))).comp I_c
    exact (AddCircle.continuous_mk' _).comp (continuous_const.mul
      ((hi.comp continuous_fst).add continuous_snd.subtypeVal))

theorem dir_block (k : ℕ) (u : unitInterval) :
    dir (block k) u = ray (step * ((k : ℝ) + u))
      (mul_nonneg step_pos.le (add_nonneg (Nat.cast_nonneg _) u.property.1)) :=
  Subtype.ext (Prod.ext (Subtype.ext (height_block k u)) (phase_nat k u))

theorem dir_rim {b : Block} (h : R b = 0) (u : unitInterval) :
    dir b u = edge (phase (I b) u) :=
  Subtype.ext (Prod.ext (Subtype.ext (show height b u = 0 by simp [height, h])) rfl)

theorem dir_rim_iff (b : Block) (u : unitInterval) : H (dir b u) = 0 ↔ R b = 0 := by
  change height b u = 0 ↔ _
  rw [height, div_eq_zero_iff]
  simp [(den_pos b u).ne']

private theorem param {t : ℝ} (ht : 0 ≤ t) :
    ∃ (k : ℕ) (u : unitInterval), t = step * ((k : ℝ) + u) := by
  let s := t / step
  have hs : 0 ≤ s := div_nonneg ht step_pos.le
  refine ⟨⌊s⌋₊, ⟨s - ⌊s⌋₊, sub_nonneg.mpr (Nat.floor_le hs),
    by linarith [Nat.lt_floor_add_one s]⟩, ?_⟩
  change t = step * (↑⌊s⌋₊ + (s - ↑⌊s⌋₊))
  rw [add_sub_cancel, mul_div_cancel₀ _ step_pos.ne']

theorem dir_surj : Surjective (uncurry dir) := by
  intro x
  rcases casesS x with ⟨a, rfl⟩ | ⟨t, ht, rfl⟩
  · have : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
    let t := AddCircle.equivIco (2 * Real.pi) 0 a
    obtain ⟨k, u, he⟩ := param t.property.1
    refine ⟨(rim k, u), ?_⟩
    change dir (rim k) u = _
    rw [dir_rim (R_rim _), I_rim, phase_nat, ← he]
    exact congrArg edge AddCircle.coe_equivIco
  · obtain ⟨k, u, rfl⟩ := param ht
    exact ⟨(block k, u), dir_block k u⟩

theorem dir_eq_iff (b d : Block) (u v : unitInterval) :
    dir b u = dir d v ↔
      ((R b = 0 ∧ R d = 0 ∧ weights (I b) u = weights (I d) v) ∨
        ∃ k l : ℕ, b = block k ∧ d = block l ∧ (k : ℝ) + u = (l : ℝ) + v) := by
  constructor
  · intro h
    have h0 : R b = 0 ↔ R d = 0 := by rw [← dir_rim_iff b u, h, dir_rim_iff]
    rcases block_cases b with hb | ⟨k, rfl⟩
    · exact Or.inl ⟨hb, h0.mp hb, (phase_eq_iff ..).mp (congrArg θ h)⟩
    · have hn : R d ≠ 0 := mt h0.mpr (z_pos (Nat.cast_nonneg k)).ne'
      obtain ⟨l, rfl⟩ := (block_cases d).resolve_left hn
      refine Or.inr ⟨k, l, rfl, rfl, ?_⟩
      rw [dir_block, dir_block] at h
      exact mul_left_cancel₀ step_pos.ne' (ray_inj _ _ h)
  · rintro (⟨hb, hd, hw⟩ | ⟨k, l, rfl, rfl, h⟩)
    · rw [dir_rim hb, dir_rim hd, (phase_eq_iff ..).mpr hw]
    · rw [dir_block, dir_block]
      congr 1
      rw [h]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_003

-- Source: TbeOp0928/Radius.lean
section _Consolidated_004

/-!
# The radial coordinate and the triangle of directions

Subtract the smallest of the three deficits before normalizing. Wherever the radius
is positive the resulting vector has nonnegative entries summing to one, and at least
one vanishes. On a scaled edge vector we recover both the radius and the direction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

/-- The sum of the three deficits. -/
def total (a : A) := ∑ i, loss a i

/-- The smallest deficit. -/
def least (a : A) := min (loss a 0) (min (loss a 1) (loss a 2))

/-- The sum after translating the smallest deficit to zero. -/
def spread (a : A) := total a - 3 * least a

private theorem least_le_loss (a : A) (i : L) : least a ≤ loss a i := by
  unfold least
  fin_cases i
  · exact min_le_left _ _
  · exact (min_le_right _ _).trans (min_le_left _ _)
  · exact (min_le_right _ _).trans (min_le_right _ _)

private theorem least_nn (a : A) : 0 ≤ least a :=
  le_min (los_nn a _) (le_min (los_nn a _) (los_nn a _))

private theorem least_zero {a : A} {i : L} (he : loss a i = 0) : least a = 0 :=
  le_antisymm ((least_le_loss a i).trans he.le) (least_nn a)

private theorem total_at (a : A) (i : L) :
    total a = loss a i + loss a (i + 1) + loss a (i + 2) := by
  unfold total
  rw [Fin.sum_univ_three]
  fin_cases i <;> norm_num <;> ring

/-- Radius of a subcontinuum in the cone model. -/
def rad (a : A) : unitInterval :=
  ⟨max 0 (min (4 * spread a) (2 - 4 * total a)), le_max_left _ _, by
    apply max_le zero_le_one
    rcases le_total (4 * total a) 1 with h | h
    · exact (min_le_left _ _).trans (by unfold spread; linarith [least_nn a])
    · exact (min_le_right _ _).trans (by linarith)⟩

/-- The region where the radial coordinate is nonzero. -/
abbrev P := {a : A // rad a ≠ 0}

/-- The normalized deficit vector on the boundary of the triangle. -/
def vec (a : P) : V := fun i ↦ (loss a.val i - least a.val) / spread a.val

private theorem spread_bounds (a : P) : 0 < spread a.val ∧ total a.val < 1 / 2 := by
  have h : 0 < (rad a.val).val :=
    lt_of_le_of_ne (rad a.val).property.1 (fun he ↦ a.property (Subtype.ext he.symm))
  change 0 < max 0 (min (4 * spread a.val) (2 - 4 * total a.val)) at h
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp ((lt_max_iff.mp h).resolve_left (lt_irrefl _))
  constructor <;> linarith

theorem loss_small (a : P) (i : L) : loss a.val i < 1 / 2 :=
  lt_of_le_of_lt (Finset.single_le_sum (f := loss a.val)
    (fun k _ ↦ los_nn a.val k) (Finset.mem_univ i)) (spread_bounds a).2

theorem loss_pos (a : P) : ∃ i, 0 < loss a.val i := by
  by_contra! h
  have he := (spread_bounds a).1
  unfold spread at he
  rw [total_at a.val 0] at he
  linarith [h 0, h (0 + 1), h (0 + 2), least_nn a.val]

private theorem least_cont : Continuous least := by
  have hc (i : L) : Continuous fun a ↦ loss a i := (continuous_apply i).comp loss_c
  exact (hc _).min ((hc _).min (hc _))

private theorem total_cont : Continuous total :=
  continuous_finsetSum _ fun i _ ↦ (continuous_apply i).comp loss_c

private theorem spread_cont : Continuous spread :=
  total_cont.sub (continuous_const.mul least_cont)

theorem rad_c : Continuous rad :=
  (continuous_const.max ((continuous_const.mul spread_cont).min
    (continuous_const.sub (continuous_const.mul total_cont)))).subtype_mk _

theorem vec_c : Continuous vec := by
  refine continuous_pi fun i ↦ ?_
  exact (((continuous_apply i).comp (loss_c.comp continuous_subtypeVal)).sub
    (least_cont.comp continuous_subtypeVal)).div (spread_cont.comp continuous_subtypeVal)
      (fun a ↦ (spread_bounds a).1.ne')

private theorem tri_cases : ∀ i j : L, j = i ∨ j = i + 1 ∨ j = i + 2 := by decide

private theorem weight_eqs (i : L) (u : unitInterval) : weights i u i = 1 - u.val ∧
    weights i u (i + 1) = u.val ∧ weights i u (i + 2) = 0 := by
  simp [weights, arm]

private theorem vec_edge (a : P) (i : L) (he : loss a.val (i + 2) = least a.val) :
    ∃ u : unitInterval, vec a = weights i u := by
  have hp := (spread_bounds a).1
  have hn (j : L) : 0 ≤ vec a j :=
    div_nonneg (sub_nonneg.mpr (least_le_loss _ _)) hp.le
  have hs : vec a i + vec a (i + 1) = 1 := by
    unfold vec
    rw [← add_div, div_eq_iff hp.ne', one_mul]
    unfold spread
    rw [total_at a.val i, he]
    ring
  let u : unitInterval := ⟨vec a (i + 1), hn _, by linarith [hn i]⟩
  refine ⟨u, ?_⟩
  funext j
  obtain ⟨e₀, e₁, e₂⟩ := weight_eqs i u
  rcases tri_cases i j with rfl | rfl | rfl
  · rw [e₀]
    exact eq_sub_of_add_eq hs
  · exact e₁.symm
  · simp only [e₂, vec, he, sub_self, zero_div]

theorem vec_at (a : P) (i : L) (he : loss a.val (i + 2) = 0) :
    ∃ u : unitInterval, vec a = weights i u :=
  vec_edge a i (he.trans (least_zero he).symm)

theorem vec_exists (a : P) : ∃ (i : L) (u : unitInterval), vec a = weights i u := by
  have hm : ∃ k, loss a.val k = least a.val := by
    unfold least
    rcases le_total (loss a.val 0) (min (loss a.val 1) (loss a.val 2)) with h | h
    · exact ⟨0, (min_eq_left h).symm⟩
    rw [min_eq_right h]
    rcases le_total (loss a.val 1) (loss a.val 2) with h | h
    · exact ⟨1, (min_eq_left h).symm⟩
    · exact ⟨2, (min_eq_right h).symm⟩
  obtain ⟨k, hk⟩ := hm
  obtain ⟨i, rfl⟩ := (show ∀ k : L, ∃ i : L, k = i + 2 by decide) k
  exact ⟨i, vec_edge a i hk⟩

theorem rad_weights {a : A} {i : L} {u h : unitInterval}
    (he : loss a = ((h : ℝ) / 4) • weights i u) :
    rad a = h ∧ ∀ he' : rad a ≠ 0, vec ⟨a, he'⟩ = weights i u := by
  obtain ⟨e₀, e₁, e₂⟩ := weight_eqs i u
  have hl : least a = 0 := least_zero (i := i + 2) (by simp [he, e₂])
  have ht : total a = h.val / 4 := by
    rw [total_at a i, he]
    simp only [Pi.smul_apply, smul_eq_mul, e₀, e₁, e₂]
    ring
  have hs : spread a = h.val / 4 := by rw [spread, hl, ht]; ring
  constructor
  · apply Subtype.ext
    change max 0 (min (4 * spread a) (2 - 4 * total a)) = h.val
    rw [hs, ht, min_eq_left (by linarith [h.property.2]),
      max_eq_right (by linarith [h.property.1])]
    ring
  · intro ha
    have hp : 0 < spread a := (spread_bounds ⟨a, ha⟩).1
    funext j
    change (loss a j - least a) / spread a = weights i u j
    rw [div_eq_iff hp.ne', hl, sub_zero, he, hs, Pi.smul_apply, smul_eq_mul, mul_comm]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_004

-- Source: TbeOp2656/Properties.lean
section _Consolidated_005

/-!
# Shared properties of the two homeomorphism profiles

A single coordinate witnesses noncompactness, noncommutation and uncountability.
A label homomorphism onto the integers detects an element of infinite order.
A countable dense subset of the kernel obstructs countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

attribute [local instance] orbitTopology

theorem kernel_size : 𝔠 ≤ #label.ker := by
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  choose i hi using fun r : ℝ ↦ request.surjective (.inr (w, 1, r))
  have h (r : ℝ) := generator_spec (hi r)
  let f : ℝ → label.ker := fun r ↦ ⟨generator (i r), (h r).2.1⟩
  apply mk_real.symm.le.trans
  apply mk_le_of_injective (f := f)
  intro x y he
  have he' : generator (i x) = generator (i y) := congrArg Subtype.val he
  rcases lt_trichotomy (i x) (i y) with hxy | hxy | hxy
  · exact ((h y).2.2.2 _ hxy (h x).2.2.1 (by rw [he'])).elim
  · have heq := (hi x).symm.trans ((congrArg request hxy).trans (hi y))
    exact (Prod.mk.inj (Prod.mk.inj (Sum.inr.inj heq)).2).2
  · exact ((h x).2.2.2 _ hxy (h y).2.2.1 (by rw [he'])).elim

variable {I X : Type} [Group X] [TopologicalSpace X] {p : I → X →* orbitGroup}

theorem System.notCompact (h : System p) (i : I) : ¬ CompactSpace X := by
  intro hc
  let f := fun x ↦ pt (p i x)
  have hf : Continuous f := orbit_embedding.continuous.comp (h.continuous i)
  have hd : Dense (range f) := by
    apply dense_kernel_orbit.mono
    rintro _ ⟨g, hg, rfl⟩
    obtain ⟨x, hx⟩ := h.contains i ⟨g, hg⟩
    exact ⟨x, by rw [show f x = pt (p i x) from rfl, hx]⟩
  have hk := isCompact_range hf
  have he : range f = Set.univ := hk.isClosed.closure_eq.symm.trans hd.closure_eq
  exact NoncompactSpace.noncompact_univ (he ▸ hk : IsCompact (Set.univ : Set Plane))

theorem System.notCountable (h : System p) (i : I) : ¬ CountableHomeomorphismGroup X := by
  intro hc
  have := hc.out
  choose x hx using h.contains i
  have hinj : Function.Injective fun a ↦ leftShift h.left (x a) := by
    intro a b he
    have he' : x a * 1 = x b * 1 := Homeomorph.ext_iff.mp he 1
    exact Subtype.ext ((hx a).symm.trans ((congrArg (p i) (mul_right_cancel he')).trans (hx b)))
  exact aleph0_lt_continuum.not_ge (kernel_size.trans
    ((mk_le_of_injective hinj).trans mk_le_aleph0))

theorem System.notAbelian (h : System p) (i : I) : ¬ AbelianHomeomorphismGroup X := by
  intro hc
  obtain ⟨a, b, hab⟩ := label_noncomm
  obtain ⟨x, hx⟩ := h.contains i a
  obtain ⟨y, hy⟩ := h.contains i b
  have he : x * (y * 1) = y * (x * 1) :=
    Homeomorph.ext_iff.mp (hc.out (leftShift h.left y) (leftShift h.left x)) 1
  rw [mul_one, mul_one] at he
  have he' := congrArg (p i) he
  rw [map_mul, map_mul, hx, hy] at he'
  exact hab (Subtype.ext he')

theorem System.notTorsion (h : System p) (d : X →* Label) {x : X}
    (hx : d x = Multiplicative.ofAdd 1) : ¬ TorsionHomeomorphismGroup X := by
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (leftShift h.left x)
  change (fun y ↦ x * y)^[n] = id at he
  rw [mul_left_iterate] at he
  have he' : x ^ n * 1 = 1 := congrFun he 1
  rw [mul_one] at he'
  have hl := congrArg d he'
  rw [map_pow, hx, ← ofAdd_nsmul, map_one] at hl
  have hz : n • (1 : ℤ) = 0 := Multiplicative.ofAdd.injective hl
  exact hn.ne' (by simpa [nsmul_eq_mul] using hz)

theorem System.notCDH (h : System p) (d : X →* Label) {x : X}
    (hx : d x = Multiplicative.ofAdd 1) {D : Set X}
    (hc : D.Countable) (hd : Dense D) (hs : ∀ a ∈ D, d a = 1) :
    ¬ CountableDenseHomogeneousSpace X := by
  intro hh
  have hD : Dense (insert 1 (insert x D)) :=
    hd.mono (fun _ ha ↦ mem_insert_of_mem _ (mem_insert_of_mem _ ha))
  obtain ⟨f, hf⟩ := hh.out D _ hc hd ((hc.insert x).insert 1) hD
  have hval (a : X) (ha : a ∈ insert 1 (insert x D)) : d a = d (f 1) := by
    rw [← hf] at ha
    obtain ⟨b, hb, rfl⟩ := ha
    rw [h.translate f b, map_mul, hs b hb, mul_one]
  have he := (hval x (mem_insert_of_mem _ (mem_insert _ _))).trans
    (hval 1 (mem_insert _ _)).symm
  rw [hx, map_one d] at he
  exact one_ne_zero (Multiplicative.ofAdd.injective he : (1 : ℤ) = 0)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end

end _Consolidated_005
