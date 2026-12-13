/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TopTools
public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCoverGluing
public import TopologyByExample.OpenProblems.Solutions.TreeLike.Realization
public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.Reverse
public import TopologyByExample.OpenProblems.Solutions.TbeOp0932.Levels

/-!
# A ray winding around a triod

We use the geometry of Illanes's example in Topology Proceedings 32
(2008), 55–74. Each integer marks a visit to a tip. The three tips
are visited cyclically. The extra coordinate separates the visits
and tends to zero at the limiting triod.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

/-- Cyclic labels for the three arms. -/
abbrev L := Fin 3

open scoped Fin.CommRing

/-- Ambient coordinates for the triod. -/
abbrev V := L → ℝ

/-- A point of one arm. -/
def arm (i : L) (t : ℝ) : V := Pi.single i t

theorem arm_c (i : L) : Continuous (arm i) := by
  apply continuous_pi
  intro j
  simp only [arm, Pi.single_apply]
  split <;> fun_prop

/-- The triod. -/
def fork : Set V := ⋃ i, arm i '' Icc 0 1

theorem compact_fork : IsCompact fork :=
  isCompact_iUnion fun i => isCompact_Icc.image (arm_c i)

theorem mem_fork {i : L} {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : arm i t ∈ fork :=
  mem_iUnion.mpr ⟨i, t, ht, rfl⟩

/-- The triangular traversal, used at nonnegative real times. -/
def walk (t : ℝ) : V :=
  let n := ⌊t + 1 / 2⌋₊
  arm n (1 - 2 * |t - n|)

theorem walk_eq {n : ℕ} {t : ℝ} (hl : n - (1 / 2 : ℝ) ≤ t) (hu : t ≤ n + (1 / 2 : ℝ)) :
    walk t = arm n (1 - 2 * |t - n|) := by
  have hm : 0 ≤ t + 1 / 2 := by linarith
  rcases hu.eq_or_lt with h | h
  · subst t
    rw [walk, show (n : ℝ) + 1 / 2 + 1 / 2 = ↑(n + 1 : ℕ) by push_cast; ring, Nat.floor_natCast]
    dsimp
    push_cast
    rw [show (n : ℝ) + 1 / 2 - (n + 1) = -(1 / 2) by ring, abs_neg, add_sub_cancel_left]
    norm_num [arm]
  · simp only [walk, Nat.floor_eq_iff hm |>.mpr
      (show (n : ℝ) ≤ t + 1 / 2 ∧ t + 1 / 2 < n + 1 from ⟨by linarith, by linarith⟩)]

theorem walk_nat (n : ℕ) : walk n = arm n 1 := by
  rw [walk_eq (n := n) (by linarith) (by linarith)]
  simp

theorem walk_c : Continuous walk := by
  have aux (n : ℕ) : ContinuousOn walk (Iic ((n : ℝ) + 1 / 2)) := by
    induction n with
    | zero =>
      apply ((arm_c 0).comp (show Continuous
            (fun t : ℝ => 1 - 2 * |t|) by fun_prop)).continuousOn.congr
      intro t ht
      change t ≤ (↑(0 : ℕ) : ℝ) + 1 / 2 at ht
      rcases le_total (-(1 / 2)) t with h | h
      · simpa using walk_eq (n := 0) (by simpa using h) ht
      · have he : ⌊t + 1 / 2⌋₊ = 0 := Nat.floor_eq_zero.mpr (by linarith)
        rw [walk, he]; simp
    | succ n ih =>
      have hc : ContinuousOn walk (Icc ((n : ℝ) + 1 / 2) (↑(n + 1 : ℕ) + (1 / 2 : ℝ))) := by
        apply ((arm_c ↑(n + 1 : ℕ)).comp
          (show Continuous
            (fun t : ℝ => 1 - 2 * |t - ↑(n + 1 : ℕ)|) by fun_prop)).continuousOn.congr
        intro t ht
        exact walk_eq (by push_cast; linarith [ht.1]) ht.2
      apply (ih.union_of_isClosed hc isClosed_Iic isClosed_Icc).mono
      exact fun t ht => (le_total t _).imp_right fun h => ⟨h, ht⟩
  apply continuous_iff_continuousAt.mpr
  intro t
  obtain ⟨n, hn⟩ := exists_nat_gt t
  exact (aux n).continuousAt (Iic_mem_nhds (by linarith))

theorem walk_mem {t : ℝ} (ht : 0 ≤ t) : walk t ∈ fork := by
  have hl := Nat.floor_le (show 0 ≤ t + 1 / 2 by linarith)
  have hu := Nat.lt_floor_add_one (t + 1 / 2)
  apply mem_fork
  exact ⟨by rw [sub_nonneg]; cases le_total 0 (t - ↑⌊t + 1 / 2⌋₊) with
    | inl hp => rw [abs_of_nonneg hp]; linarith
    | inr hp => rw [abs_of_nonpos hp]; linarith, by linarith [abs_nonneg (t - ↑⌊t + 1 / 2⌋₊)]⟩

/-- The graph of the traversal together with the limiting triod. -/
def region : Set (ℝ × V) :=
  {x | x ∈ Icc (0 : ℝ) 1 ×ˢ fork ∧ (x.1 = 0 ∨ walk (x.1⁻¹ - 1) = x.2)}

/-- Illanes's space in triod coordinates. -/
abbrev X := ↥region

theorem region_compact : IsCompact region := by
  have hc : IsClosed {x : ℝ × V | x.1 = 0 ∨ walk (x.1⁻¹ - 1) = x.2} := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    have h : x.1 ≠ 0 ∧ walk (x.1⁻¹ - 1) ≠ x.2 := not_or.mp hx
    have hp : ContinuousAt (fun y : ℝ × V => walk (y.1⁻¹ - 1)) x := walk_c.continuousAt.comp
      (((continuous_fst.continuousAt (x := x)).inv₀ h.1).sub (continuousAt_const (y := (1 : ℝ))))
    filter_upwards [(continuous_fst.continuousAt.ne_iff_eventually_ne continuousAt_const).mp h.1,
      (hp.ne_iff_eventually_ne continuous_snd.continuousAt).mp h.2] with y hy he
    exact not_or.mpr ⟨hy, he⟩
  exact (isCompact_Icc.prod compact_fork).inter_right hc

instance : CompactSpace X := isCompact_iff_compactSpace.mp region_compact

/-- Geometric height above the triod. -/
def ht (x : X) := x.val.1

/-- Projection onto the triod. -/
def pos (x : X) := x.val.2

theorem ht_c : Continuous ht := continuous_subtypeVal.fst

theorem pos_c : Continuous pos := continuous_subtypeVal.snd

/-- The height at time t. -/
def z (t : ℝ) := (1 + t)⁻¹

theorem z_mem {t : ℝ} (ht : 0 ≤ t) : z t ∈ Icc (0 : ℝ) 1 :=
  ⟨by unfold z; positivity, inv_le_one_of_one_le₀ (by linarith)⟩

theorem z_pos {t : ℝ} (ht : 0 ≤ t) : 0 < z t := by unfold z; positivity

theorem z_anti : StrictAntiOn z (Ici (0 : ℝ)) := by
  intro t ht s hs h
  have : 0 ≤ s := hs
  exact (inv_lt_inv₀ (by positivity : 0 < 1 + s)
    (by have : 0 ≤ t := ht; linarith : 0 < 1 + t)).mpr (by linarith)

/-- A point of the ray. -/
def run (t : ℝ) : X :=
  ⟨(z (max t 0), walk (max t 0)), ⟨z_mem (le_max_right ..), walk_mem (le_max_right ..)⟩,
    Or.inr (by simp [z])⟩

theorem run_c : Continuous run := by
  have hc : Continuous fun x : ℝ => max x 0 := continuous_id.max continuous_const
  exact (((continuous_const.add hc).inv₀
    (fun x => by change 1 + max x 0 ≠ 0; linarith [le_max_right x 0])).prodMk
      (walk_c.comp hc)).subtype_mk _

theorem run_ht {t : ℝ} (h : 0 ≤ t) : ht (run t) = z t := by simp [ht, run, max_eq_left h]

theorem run_pos {t : ℝ} (h : 0 ≤ t) : pos (run t) = walk t := by simp [pos, run, max_eq_left h]

/-- Base point at a prescribed triod position. -/
def base (v : V) (hv : v ∈ fork) : X := ⟨(0, v), ⟨by norm_num, hv⟩, Or.inl rfl⟩

theorem cases_X (x : X) : ht x = 0 ∨ ∃ t : ℝ, 0 ≤ t ∧ x = run t := by
  rcases x.property.2 with e | e
  · exact Or.inl e
  by_cases h : ht x = 0
  · exact Or.inl h
  have hp : 0 < ht x := lt_of_le_of_ne x.property.1.1.1 (Ne.symm h)
  have hm := sub_nonneg.mpr ((one_le_inv₀ hp).mpr x.property.1.1.2)
  right
  refine ⟨_, hm, Subtype.ext (Prod.ext ?_ ?_)⟩
  · change ht x = ht (run _)
    rw [run_ht hm, z, show 1 + ((ht x)⁻¹ - 1) = (ht x)⁻¹ by ring, inv_inv]
  · exact e.symm.trans (run_pos hm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
