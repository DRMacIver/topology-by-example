/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Segment
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Connected.Basic
import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp1608`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1608/Rectangle.lean
section _Consolidated_001

/-!
# Complements of plane rectangles

The four half-planes outside the sides can be added in cyclic order so that
each meets the union of its predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

open Set

/-- The complement of a closed square is connected. -/
public theorem rectangle_compl (a b : ℝ) :
    IsConnected ((Icc (a - 2) (a + 2) ×ˢ Icc (b - 2) (b + 2) : Set (ℝ × ℝ))ᶜ) := by
  let L := Iio (a - 2) ×ˢ (univ : Set ℝ)
  let B := (univ : Set ℝ) ×ˢ Iio (b - 2)
  let R := Ioi (a + 2) ×ˢ (univ : Set ℝ)
  let T := (univ : Set ℝ) ×ˢ Ioi (b + 2)
  have hL : IsConnected L := isConnected_Iio.prod isConnected_univ
  have hB : IsConnected B := isConnected_univ.prod isConnected_Iio
  have hR : IsConnected R := isConnected_Ioi.prod isConnected_univ
  have hT : IsConnected T := isConnected_univ.prod isConnected_Ioi
  have h₁ : IsConnected (L ∪ B) := hL.union
    ⟨(a - 3, b - 3), ⟨show a - 3 < a - 2 by linarith, trivial⟩,
      ⟨trivial, show b - 3 < b - 2 by linarith⟩⟩ hB
  have h₂ : IsConnected (L ∪ B ∪ R) := h₁.union
    ⟨(a + 3, b - 3), .inr ⟨trivial, show b - 3 < b - 2 by linarith⟩,
      ⟨show a + 2 < a + 3 by linarith, trivial⟩⟩ hR
  have h₃ : IsConnected (L ∪ B ∪ R ∪ T) := h₂.union
    ⟨(a + 3, b + 3), .inr ⟨show a + 2 < a + 3 by linarith, trivial⟩,
      ⟨trivial, show b + 2 < b + 3 by linarith⟩⟩ hT
  convert h₃ using 1
  ext ⟨x, y⟩
  simp only [L, B, R, T, mem_union, mem_compl_iff, mem_prod, mem_Icc, mem_univ, mem_Iio,
    mem_Ioi, true_and, and_true]
  grind

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end _Consolidated_001

-- Source: TbeOp1608/Wave.lean
section _Consolidated_002

/-!
# A periodic triangular wave

The affine pieces implement the half-chevron step in the plane decomposition of
Carl R. Seaquist, Topology Proceedings 25 (2000), 277–284, §§2–3.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

noncomputable section

/-- A triangular wave of period 1/4 and amplitude 1. -/
def wave (t : ℝ) : ℝ := 2 * |Int.fract (4 * t) - 1 / 2|

/-- The values of the wave lie in the closed unit interval. -/
theorem wave_mem (t : ℝ) : wave t ∈ unitInterval := by
  unfold wave
  refine ⟨by positivity, ?_⟩
  have h : |Int.fract (4 * t) - 1 / 2| ≤ (1 : ℝ) / 2 := by
    rw [abs_le]
    constructor <;> linarith [Int.fract_nonneg (4 * t), Int.fract_lt_one (4 * t)]
  linarith

private theorem wave_lip_of_le {x y : ℝ} (hxy : x ≤ y) :
    |wave x - wave y| ≤ 8 * |x - y| := by
  rw [abs_sub_comm x y, abs_of_nonneg (sub_nonneg.mpr hxy)]
  rcases (Int.floor_mono (show 4 * x ≤ 4 * y by linarith)).eq_or_lt with he | hlt
  · have h := abs_abs_sub_abs_le (Int.fract (4 * x) - 1 / 2) (Int.fract (4 * y) - 1 / 2)
    have hh : Int.fract (4 * x) - 1 / 2 - (Int.fract (4 * y) - 1 / 2) = 4 * (x - y) := by
      unfold Int.fract
      rw [he]
      ring
    rw [hh, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 4), abs_sub_comm x y,
      abs_of_nonneg (sub_nonneg.mpr hxy)] at h
    unfold wave
    rw [← mul_sub, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
    linarith
  · have hstep : (⌊4 * x⌋ : ℝ) + 1 ≤ (⌊4 * y⌋ : ℝ) := by
      exact_mod_cast Int.add_one_le_iff.mpr hlt
    have hx : 2 * (Int.fract (4 * x) - 1 / 2) ≤ wave x :=
      mul_le_mul_of_nonneg_left (le_abs_self _) (by norm_num)
    have hy : 2 * -(Int.fract (4 * y) - 1 / 2) ≤ wave y :=
      mul_le_mul_of_nonneg_left (neg_le_abs _) (by norm_num)
    rw [abs_le]
    constructor <;> linarith [Int.floor_add_fract (4 * x), Int.floor_add_fract (4 * y),
      Int.fract_nonneg (4 * y), Int.fract_lt_one (4 * x), (wave_mem x).2, (wave_mem y).2]

/-- A uniform Lipschitz bound, including pairs in different periods. -/
theorem wave_lip (x y : ℝ) : |wave x - wave y| ≤ 8 * |x - y| := by
  rcases le_total x y with h | h
  · exact wave_lip_of_le h
  · rw [abs_sub_comm, abs_sub_comm x y]
    exact wave_lip_of_le h

/-- The periodic wave is continuous at its corners as well. -/
theorem wave_cont : Continuous wave := by
  refine Metric.continuous_iff.mpr fun x ε hε ↦ ⟨ε / 8, by positivity, fun y hy ↦ ?_⟩
  rw [Real.dist_eq] at hy ⊢
  linarith [wave_lip y x]

/-- A rising half period within the central part of the unit interval starting at `d`. -/
def start (d : ℝ) : ℝ := (⌈4 * d + 1 / 2⌉ : ℝ) / 4 + 1 / 8

/-- Every selected half period has a fixed margin on each side. -/
theorem start_bounds (d : ℝ) (s : unitInterval) :
    d + 1 / 4 ≤ start d + (s : ℝ) / 8 ∧ start d + (s : ℝ) / 8 ≤ d + 3 / 4 := by
  unfold start
  constructor <;> linarith [Int.le_ceil (4 * d + 1 / 2), Int.ceil_lt_add_one (4 * d + 1 / 2),
    s.prop.1, s.prop.2]

/-- The chosen half period traverses every phase linearly. -/
theorem wave_start (d : ℝ) (s : unitInterval) :
    wave (start d + (s : ℝ) / 8) = s := by
  let k := ⌈4 * d + 1 / 2⌉
  have h : 4 * (start d + (s : ℝ) / 8) = (1 / 2 + (s : ℝ) / 2) + k := by
    unfold start k
    ring
  rw [wave, h, Int.fract_add_intCast]
  rcases s.prop.2.eq_or_lt with hs | hs
  · rw [hs]
    norm_num
  · rw [Int.fract_eq_self.mpr ⟨by linarith [s.prop.1], by linarith⟩,
      abs_of_nonneg (by linarith [s.prop.1])]
    ring

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end
end _Consolidated_002

-- Source: TbeOp1608/Coordinates.lean
section _Consolidated_003

/-!
# Alternating shears as consecutive coordinates

Each pair of successive coordinates gives a homeomorphism of the plane. A uniformly
bounded discrepancy of coordinates defines a closed equivalence relation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

noncomputable section

/-- The plane, with the product topology and maximum metric. -/
abbrev Plane := ℝ × ℝ

/-- The inverse stretch at step `i`. -/
def scale (i : ℕ) : ℝ := (1 / 128 : ℝ) ^ (i + 1)

/-- All inverse stretches are positive. -/
theorem scale_pos (i : ℕ) : 0 < scale i := by unfold scale; positivity

/-- The inverse stretch at the first step bounds all later ones. -/
theorem scale_bound (i : ℕ) : scale i ≤ 1 / 128 := by
  unfold scale
  rw [pow_succ]
  exact mul_le_of_le_one_left (by norm_num) (pow_le_one₀ (by norm_num) (by norm_num))

/-- The inverse stretches decrease. -/
theorem scale_step (i : ℕ) : scale (i + 1) ≤ scale i := by
  unfold scale
  rw [pow_succ _ (i + 1)]
  exact mul_le_of_le_one_right (by positivity) (by norm_num)

/-- A horizontal shear and stretch followed by exchanging coordinates. -/
def shear (i : ℕ) : Plane ≃ₜ Plane where
  toFun p := (p.2, (p.1 - wave p.2) / scale i)
  invFun q := (wave q.1 + scale i * q.2, q.1)
  left_inv p := by
    have h := (scale_pos i).ne'
    simp [mul_div_cancel₀ _ h]
  right_inv q := by
    have h := (scale_pos i).ne'
    simp [mul_div_cancel_left₀ _ h]
  continuous_toFun := continuous_snd.prodMk
    ((continuous_fst.sub (wave_cont.comp continuous_snd)).div_const _)
  continuous_invFun :=
    ((wave_cont.comp continuous_fst).add (continuous_snd.const_mul _)).prodMk continuous_fst

/-- Consecutive coordinates give a global chart at each stage. -/
def chart : ℕ → Plane ≃ₜ Plane
  | 0 => Homeomorph.refl _
  | n + 1 => (chart n).trans (shear n)

/-- The first coordinate of the `i`th chart. -/
def coord (i : ℕ) (x : Plane) : ℝ := (chart i x).1

/-- Coordinates are continuous. -/
theorem coord_cont (i : ℕ) : Continuous (coord i) := continuous_fst.comp (chart i).continuous

/-- The initial coordinates are the original plane coordinates. -/
theorem coord_zero (x : Plane) : coord 0 x = x.1 := rfl

/-- The second coordinate is the next chart's first coordinate. -/
theorem coord_succ (i : ℕ) (x : Plane) : coord (i + 1) x = (chart i x).2 := rfl

/-- The second initial coordinate is the vertical coordinate. -/
theorem coord_one (x : Plane) : coord 1 x = x.2 := rfl

/-- The reconstruction rule for a preceding coordinate. -/
theorem coord_eq (i : ℕ) (x : Plane) :
    coord i x = wave (coord (i + 1) x) + scale i * coord (i + 2) x := by
  change coord i x = wave (coord (i + 1) x) +
    scale i * ((coord i x - wave (coord (i + 1) x)) / scale i)
  rw [mul_div_cancel₀ _ (scale_pos i).ne']
  ring

/-- Bounds at one index propagate two indices backwards. -/
theorem backward {x y : Plane} (i : ℕ) (h : |coord (i + 2) x - coord (i + 2) y| ≤ 4) :
    |coord i x - coord i y| ≤ 2 := by
  have hu := (abs_le.mp h)
  have hs := scale_pos i
  have hb := scale_bound i
  have hx := wave_mem (coord (i + 1) x)
  have hy := wave_mem (coord (i + 1) y)
  rw [coord_eq i x, coord_eq i y, abs_le]
  constructor <;> nlinarith [hx.1, hx.2, hy.1, hy.2]

/-- Two points are related when all their coordinates stay within two units. -/
def Rel (x y : Plane) : Prop := ∀ i, |coord i x - coord i y| ≤ 2

/-- Slack in the two-step estimate turns bounded discrepancy into an equivalence relation. -/
theorem rel_equivalence : Equivalence Rel where
  refl x i := by simp
  symm h i := by rw [abs_sub_comm]; exact h i
  trans {x y z} hxy hyz i := by
    apply backward
    exact (abs_sub_le _ (coord (i + 2) y) _).trans
      (by linarith [hxy (i + 2), hyz (i + 2)])

/-- It suffices to control a tail of the coordinates. -/
theorem rel_of_tail {x y : Plane} {N : ℕ}
    (h : ∀ i ≥ N, |coord i x - coord i y| ≤ 2) : Rel x y := by
  induction N with
  | zero => exact fun i ↦ h i (Nat.zero_le _)
  | succ n ih =>
    apply ih
    intro i hi
    exact backward i ((h (i + 2) (by omega)).trans (by norm_num))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end
end _Consolidated_003

-- Source: TbeOp1608/Classes.lean
section _Consolidated_004

/-!
# The classes of the shear relation

A class is the intersection of a nested sequence of topological squares, one
in each system of coordinates. Their complements form an increasing union.
To prove closedness of saturations, parametrize all displacements in a class
by a fixed compact square and project a closed subset of a product.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

open Set

private def box (x : Plane) (i : ℕ) : Set Plane :=
  {y | |coord i x - coord i y| ≤ 2 ∧ |coord (i + 1) x - coord (i + 1) y| ≤ 2}

private theorem box_eq (x : Plane) (i : ℕ) :
    box x i = chart i ⁻¹'
      (Icc (coord i x - 2) (coord i x + 2) ×ˢ Icc (coord (i+1) x - 2) (coord (i+1) x + 2)) := by
  ext y
  change (_ ∧ _) ↔ coord i y ∈ Icc _ _ ∧ coord (i+1) y ∈ Icc _ _
  simp only [abs_le, mem_Icc]
  constructor
  · rintro ⟨⟨_, _⟩, ⟨_, _⟩⟩
    constructor <;> constructor <;> linarith
  · rintro ⟨⟨_, _⟩, ⟨_, _⟩⟩
    constructor <;> constructor <;> linarith

private theorem box_compact (x : Plane) (i : ℕ) : IsCompact (box x i) := by
  rw [box_eq, (chart i).isCompact_preimage]
  exact isCompact_Icc.prod isCompact_Icc

private theorem box_step (x : Plane) (i : ℕ) : box x (i+1) ⊆ box x i :=
  fun _ h ↦ ⟨backward i (h.2.trans (by norm_num)), h.1⟩

private theorem rel_eq (x : Plane) : {y | Rel x y} = ⋂ i, box x i := by
  ext y
  exact ⟨fun h ↦ mem_iInter.mpr fun i ↦ ⟨h i, h (i+1)⟩,
    fun h i ↦ (mem_iInter.mp h i).1⟩

/-- Each class is compact. -/
public theorem class_compact (x : Plane) : IsCompact {y | Rel x y} := by
  rw [rel_eq]
  exact (box_compact x 0).of_isClosed_subset
    (isClosed_iInter fun i ↦ (box_compact x i).isClosed) (iInter_subset _ 0)

/-- Each class is connected by the nested compact intersection argument. -/
public theorem class_connected (x : Plane) : IsConnected {y | Rel x y} := by
  refine ⟨⟨x, rel_equivalence.refl x⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (class_compact x).isClosed, rel_eq]
  intro u v hu hv hcov hd
  obtain ⟨U, V, ho, ho', hu', hv', hd'⟩ := normal_separation hu hv hd
  have hh : ∃ i, box x i ⊆ U ∪ V := by
    by_contra! hn
    let C (i) := box x i ∩ (U ∪ V)ᶜ
    have hc (i) : (C i).Nonempty := by
      obtain ⟨y, hy, h⟩ := not_subset.mp (hn i)
      exact ⟨y, hy, h⟩
    have hk (i) : IsCompact (C i) := (box_compact x i).inter_right (ho.union ho').isClosed_compl
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
      (fun i ↦ inter_subset_inter_left _ (box_step x i)) hc (hk 0) (fun i ↦ (hk i).isClosed)
    exact (mem_iInter.mp hy 0).2 (union_subset_union hu' hv'
      (hcov (mem_iInter.mpr fun i ↦ (mem_iInter.mp hy i).1)))
  obtain ⟨i, hi⟩ := hh
  have hc : IsConnected (box x i) := by
    rw [box_eq, (chart i).isConnected_preimage]
    exact (isConnected_Icc (by linarith)).prod (isConnected_Icc (by linarith))
  rcases isPreconnected_iff_subset_of_disjoint.mp hc.2 U V ho ho' hi
      (by rw [disjoint_iff_inter_eq_empty.mp hd', inter_empty]) with h | h
  · exact .inl fun y hy ↦ (hcov hy).resolve_right fun h' ↦
      disjoint_left.mp hd' (h (mem_iInter.mp hy i)) (hv' h')
  · exact .inr fun y hy ↦ (hcov hy).resolve_left fun h' ↦
      disjoint_left.mp hd' (hu' h') (h (mem_iInter.mp hy i))

/-- No class separates the plane. -/
public theorem class_compl (x : Plane) : IsConnected ({y | Rel x y}ᶜ) := by
  have hc (i) : IsConnected (box x i)ᶜ := by
    rw [box_eq, ← preimage_compl, (chart i).isConnected_preimage]
    exact rectangle_compl _ _
  rw [rel_eq, compl_iInter]
  refine ⟨(hc 0).1.mono (subset_iUnion _ 0),
    IsPreconnected.iUnion_of_chain (fun i ↦ (hc i).2) ?_⟩
  intro i
  exact (hc i).1.mono (subset_inter Subset.rfl (compl_subset_compl.mpr (box_step x i)))

/-- The saturation of every closed set is closed. -/
public theorem saturation_closed (F : Set Plane) (hf : IsClosed F) :
    IsClosed {x | ∃ y ∈ F, Rel x y} := by
  let B : Set Plane := Icc (-2) 2 ×ˢ Icc (-2) 2
  have : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_Icc.prod isCompact_Icc)
  let g (p : Plane × B) := p.1 - p.2.val
  have hg : Continuous g := continuous_fst.sub (continuous_subtypeVal.comp continuous_snd)
  let S (i) := {p : Plane × B | |coord i p.1 - coord i (g p)| ≤ 2}
  have hc (i) : IsClosed (S i) := isClosed_le
    (((coord_cont i).comp continuous_fst).sub ((coord_cont i).comp hg)).abs continuous_const
  convert isClosedMap_fst_of_compactSpace _ ((hf.preimage hg).inter (isClosed_iInter hc)) using 1
  ext x
  constructor
  · rintro ⟨y, hy, h⟩
    have hb : x - y ∈ B := ⟨abs_le.mp (h 0), abs_le.mp (h 1)⟩
    let p : Plane × B := (x, ⟨x-y, hb⟩)
    have he : g p = y := sub_sub_cancel _ _
    refine ⟨p, ⟨show g p ∈ F by rwa [he], mem_iInter.mpr fun i ↦ ?_⟩, rfl⟩
    change |coord i x - coord i (g p)| ≤ 2
    rw [he]
    exact h i
  · rintro ⟨p, ⟨h, hh⟩, rfl⟩
    exact ⟨g p, h, fun i ↦ mem_iInter.mp hh i⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end _Consolidated_004

-- Source: TbeOp1608/Phases.lean
section _Consolidated_005

/-!
# Prescribing phases along a tail of a class

Choose affine branches of the periodic wave and solve for the phases of all
successive coordinates simultaneously by a contraction of bounded sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

noncomputable section

open scoped NNReal

/-- The point with phase `s` on the rising branch selected by the center and level. -/
def slot (y : Plane) (i : ℕ) (s : unitInterval) : ℝ :=
  start (scale i * coord (i + 2) y) + (s : ℝ) / 8

/-- The wave is affine with full range on a selected branch. -/
theorem wave_slot (y : Plane) (i : ℕ) (s : unitInterval) : wave (slot y i s) = s :=
  wave_start _ _

private theorem slot_close (y : Plane) (i : ℕ) (s : unitInterval) :
    |slot y i s - coord i y| ≤ 1 := by
  have h := start_bounds (scale i * coord (i + 2) y) s
  have hw := wave_mem (coord (i + 1) y)
  unfold slot
  rw [coord_eq i y, abs_le]
  constructor <;> linarith [hw.1, hw.2]

private abbrev Phases := BoundedContinuousFunction ℕ unitInterval

private def nextValue (y : Plane) (t : Phases) (i : ℕ) : ℝ :=
  slot y i (t i) - scale i * slot y (i + 2) (t (i + 2))

private theorem next_mem (y : Plane) (t : Phases) (i : ℕ) : nextValue y t i ∈ unitInterval := by
  have h := start_bounds (scale i * coord (i + 2) y) (t i)
  have he : |scale i * (slot y (i + 2) (t (i + 2)) - coord (i + 2) y)| ≤ 1 / 128 := by
    rw [abs_mul, abs_of_pos (scale_pos i)]
    exact (mul_le_of_le_one_right (scale_pos i).le (slot_close y (i + 2) _)).trans
      (scale_bound i)
  unfold nextValue
  rw [slot]
  constructor <;> linarith [(abs_le.mp he).1, (abs_le.mp he).2]

private def update (y : Plane) (N : ℕ) (s : unitInterval) (t : Phases) : ℕ → unitInterval
  | 0 => s
  | i + 1 => if N ≤ i then ⟨nextValue y t i, next_mem y t i⟩ else s

private def op (y : Plane) (N : ℕ) (s : unitInterval) (t : Phases) : Phases :=
  BoundedContinuousFunction.mkOfDiscrete (update y N s t) 1 fun i j ↦ by
    rw [Subtype.dist_eq, Real.dist_eq, abs_le]
    have h := (update y N s t i).prop
    have h' := (update y N s t j).prop
    constructor <;> linarith [h.1, h.2, h'.1, h'.2]

private theorem slot_bound (y : Plane) (t t' : Phases) (i : ℕ) :
    |slot y i (t i) - slot y i (t' i)| ≤ dist t t' / 8 := by
  have h : dist (t i) (t' i) ≤ dist t t' := BoundedContinuousFunction.dist_coe_le_dist i
  rw [Subtype.dist_eq, Real.dist_eq, abs_le] at h
  unfold slot
  rw [abs_le]
  constructor <;> linarith [h.1, h.2]

private theorem next_bound (y : Plane) (t t' : Phases) (i : ℕ) :
    |nextValue y t i - nextValue y t' i| ≤ 1 / 2 * dist t t' := by
  have h := slot_bound y t t' i
  have h' := slot_bound y t t' (i + 2)
  have hs : |scale i * (slot y (i + 2) (t (i + 2)) - slot y (i + 2) (t' (i + 2)))| ≤
      dist t t' / 8 := by
    rw [abs_mul, abs_of_pos (scale_pos i)]
    exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith [scale_bound i])).trans h'
  unfold nextValue
  rw [abs_le]
  constructor <;> linarith [(abs_le.mp h).1, (abs_le.mp h).2, (abs_le.mp hs).1,
    (abs_le.mp hs).2, dist_nonneg (x := t) (y := t')]

private theorem contraction (y : Plane) (N : ℕ) (s : unitInterval) :
    ContractingWith (⟨1 / 2, by norm_num⟩ : ℝ≥0) (op y N s) := by
  refine ⟨by change (1 / 2 : ℝ) < 1; norm_num,
    LipschitzWith.of_dist_le_mul fun t t' ↦ ?_⟩
  rw [BoundedContinuousFunction.dist_le_iff_of_nonempty]
  intro j
  change dist (update y N s t j) (update y N s t' j) ≤ (1 / 2 : ℝ) * dist t t'
  cases j with
  | zero => rw [update, update, dist_self]; positivity
  | succ i =>
    by_cases hi : N ≤ i
    · rw [update, update, ite_eq_left hi, ite_eq_left hi, Subtype.dist_eq, Real.dist_eq]
      exact next_bound y t t' i
    · rw [update, update, ite_eq_right hi, ite_eq_right hi, dist_self]
      positivity

private theorem realize (N : ℕ) (w : ℕ → ℝ)
    (hw : ∀ i ≥ N, w i = wave (w (i + 1)) + scale i * w (i + 2)) :
    ∃ z : Plane, ∀ i ≥ N, coord i z = w i := by
  obtain ⟨z, hz⟩ := (chart N).surjective (w N, w (N + 1))
  have h (i : ℕ) (hi : N ≤ i) : coord i z = w i ∧ coord (i + 1) z = w (i + 1) := by
    induction i, hi using Nat.le_induction with
    | base => exact ⟨congrArg Prod.fst hz, congrArg Prod.snd hz⟩
    | succ i hi ih =>
      refine ⟨ih.2, mul_left_cancel₀ (scale_pos i).ne' ?_⟩
      have he := coord_eq i z
      rw [ih.1, ih.2] at he
      exact add_left_cancel (he.symm.trans (hw i hi))
  exact ⟨z, fun i hi ↦ (h i hi).1⟩

/-- Every phase occurs at a given starting level of a class, and the later coordinates
can all be kept in the selected affine branches. -/
theorem prescribe (y : Plane) (N : ℕ) (s : unitInterval) :
    ∃ z : Plane, Rel y z ∧ coord N z = slot y N s ∧
      ∀ i ≥ N, ∃ t : unitInterval, coord i z = slot y i t := by
  have h := contraction y N s
  let t := h.fixedPoint (op y N s)
  have ht (i : ℕ) : update y N s t i = t i :=
    congrArg (fun u : Phases ↦ u i) h.fixedPoint_isFixedPt
  have htN : t N = s := by
    rw [← ht N]
    cases N with
    | zero => rfl
    | succ i => exact ite_eq_right (Nat.not_succ_le_self _)
  let w (i : ℕ) := slot y i (t i)
  have hw (i : ℕ) (hi : N ≤ i) : w i = wave (w (i + 1)) + scale i * w (i + 2) := by
    have hh := ht (i + 1)
    rw [update, ite_eq_left hi] at hh
    unfold w
    rw [wave_slot]
    have he : nextValue y t i = (t (i + 1) : ℝ) := congrArg Subtype.val hh
    rw [← he, nextValue, sub_add_cancel]
  obtain ⟨z, hz⟩ := realize N w hw
  refine ⟨z, rel_of_tail (N := N) ?_, ?_, fun i hi ↦ ⟨t i, hz i hi⟩⟩
  · intro i hi
    rw [abs_sub_comm, hz i hi]
    exact (slot_close y i (t i)).trans (by norm_num)
  · simp only [hz N le_rfl, w, htN]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end
end _Consolidated_005

-- Source: TbeOp1608/Open.lean
section _Consolidated_006

/-!
# Open saturation for the plane decomposition

Matching the phase at a remote level cancels the large term at the preceding level.
The two residual errors decay faster than the Lipschitz loss in reconstructing the
first two coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

private theorem one_back (z x : Plane) (i : ℕ) :
    |coord i z - coord i x| ≤ 8 * |coord (i + 1) z - coord (i + 1) x| +
      scale i * |coord (i + 2) z - coord (i + 2) x| := by
  rw [coord_eq i z, coord_eq i x, add_sub_add_comm, ← mul_sub]
  refine (abs_add_le _ _).trans (add_le_add (wave_lip _ _) ?_)
  rw [abs_mul, abs_of_pos (scale_pos _)]

private theorem recover {z x : Plane} (i : ℕ) {c : ℝ}
    (hi : |coord i z - coord i x| ≤ c) (hj : |coord (i + 1) z - coord (i + 1) x| ≤ c) :
    dist z x ≤ 9 ^ i * c := by
  induction i generalizing c with
  | zero => rw [pow_zero, one_mul, Prod.dist_eq, Real.dist_eq, Real.dist_eq]; exact max_le hi hj
  | succ i ih =>
    have h : |coord i z - coord i x| ≤ 9 * c := by
      have hk := (mul_le_of_le_one_left (abs_nonneg _) (show scale i ≤ 1 by
        linarith [scale_bound i])).trans hj
      linarith [one_back z x i]
    rw [pow_succ, mul_assoc]
    exact ih h (by linarith [abs_nonneg (coord (i + 1) z - coord (i + 1) x)])

private theorem matched {z x : Plane} (n : ℕ)
    (hi : |coord (n + 2) z - coord (n + 2) x| ≤ 5)
    (hj : |coord (n + 3) z - coord (n + 3) x| ≤ 5)
    (he : wave (coord (n + 2) z) = wave (coord (n + 2) x)) :
    dist z x ≤ (45 / 128 : ℝ) * (9 / 128) ^ n := by
  have h1 : |coord (n + 1) z - coord (n + 1) x| ≤ 5 * scale n := by
    rw [coord_eq (n + 1) z, coord_eq (n + 1) x, he, add_sub_add_left_eq_sub, ← mul_sub,
      abs_mul, abs_of_pos (scale_pos _), mul_comm (5 : ℝ)]
    exact mul_le_mul (scale_step _) hj (abs_nonneg _) (scale_pos _).le
  have h0 : |coord n z - coord n x| ≤ 45 * scale n := by
    have h := mul_le_mul_of_nonneg_left hi (scale_pos n).le
    linarith [one_back z x n]
  have hb := recover n h0 (by linarith [scale_pos n])
  convert hb using 1
  unfold scale
  rw [pow_succ, div_pow, div_pow]
  ring

/-- Saturating an open set by the classes gives another open set. -/
theorem saturation_open (U : Set Plane) (hU : IsOpen U) :
    IsOpen {y | ∃ x ∈ U, Rel y x} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro y ⟨x, hx, hyx⟩
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hU x hx
  have ht : Tendsto (fun n : ℕ ↦ (45 / 128 : ℝ) * (9 / 128) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 9 / 128) (by norm_num)).const_mul (45 / 128)
  obtain ⟨n, hn⟩ := (ht.eventually_lt_const hε).exists
  have near (i : ℕ) : ∀ᶠ y' in 𝓝 y, |coord i y' - coord i y| < 1 := by
    simp only [← Real.dist_eq]
    exact (coord_cont i).continuousAt (Metric.ball_mem_nhds _ (by norm_num : (0 : ℝ) < 1))
  apply mem_of_superset (inter_mem (near (n + 2)) (near (n + 3)))
  intro y' hy'
  let s : unitInterval := ⟨_, wave_mem (coord (n + 2) x)⟩
  obtain ⟨z, hz, hs, _⟩ := prescribe y' (n + 2) s
  refine ⟨z, hsub (Metric.mem_ball.mpr (lt_of_le_of_lt ?_ hn)), hz⟩
  have close (i : ℕ) (hi : |coord i y' - coord i y| < 1) :
      |coord i z - coord i x| ≤ 5 := by
    have h1 := (rel_equivalence.symm hz) i
    have h2 := hyx i
    linarith [abs_sub_le (coord i z) (coord i y') (coord i y),
      abs_sub_le (coord i z) (coord i y) (coord i x)]
  apply matched n (close _ hy'.1) (close _ hy'.2)
  rw [hs, wave_slot]

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end
end _Consolidated_006

-- Source: TbeOp1608/Segments.lean
section _Consolidated_007

/-!
# Straight segments in the classes

Two points constructed using the same affine branches have coordinate sequences
whose convex combinations give the coordinates along their joining segment.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

private theorem wave_mix {x y a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a + b = 1) {p : Plane} {i : ℕ}
    (hx : ∃ s : unitInterval, x = slot p i s) (hy : ∃ t : unitInterval, y = slot p i t) :
    wave (a * x + b * y) = a * wave x + b * wave y := by
  obtain ⟨s, rfl⟩ := hx
  obtain ⟨t, rfl⟩ := hy
  let u : unitInterval := ⟨a * s.val + b * t.val, by
    constructor
    · exact add_nonneg (mul_nonneg ha s.prop.1) (mul_nonneg hb t.prop.1)
    · exact (add_le_add (mul_le_of_le_one_right ha s.prop.2)
        (mul_le_of_le_one_right hb t.prop.2)).trans_eq hab⟩
  have he : a * slot p i s + b * slot p i t = slot p i u := by
    unfold slot u
    simp only
    linear_combination (start (scale i * coord (i + 2) p)) * hab
  rw [he, wave_slot, wave_slot, wave_slot]

private theorem coord_mix {p x y : Plane} {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a + b = 1) (hx : ∀ i, ∃ s : unitInterval, coord i x = slot p i s)
    (hy : ∀ i, ∃ s : unitInterval, coord i y = slot p i s) (i : ℕ) :
    coord i (a • x + b • y) = a * coord i x + b * coord i y := by
  induction i using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more i hi hj =>
    apply mul_left_cancel₀ (scale_pos i).ne'
    have h := coord_eq i (a • x + b • y)
    rw [hi, hj, wave_mix ha hb hab (hx _) (hy _)] at h
    linear_combination a * coord_eq i x + b * coord_eq i y - h

/-- Every class contains a segment whose endpoint first coordinates differ by 1/8. -/
theorem class_segment (p : Plane) :
    ∃ x y : Plane, x ≠ y ∧ segment ℝ x y ⊆ {z | Rel p z} := by
  obtain ⟨x, hpx, hx, hx'⟩ := prescribe p 0 0
  obtain ⟨y, hpy, hy, hy'⟩ := prescribe p 0 1
  refine ⟨x, y, ?_, ?_⟩
  · intro h
    have he : slot p 0 0 = slot p 0 1 := by rw [← hx, ← hy, h]
    have hs := congrArg wave he
    rw [wave_slot, wave_slot] at hs
    norm_num at hs
  · rintro _ ⟨a, b, ha, hb, hab, rfl⟩ i
    have h := coord_mix ha hb hab (fun j ↦ hx' j (Nat.zero_le j))
      (fun j ↦ hy' j (Nat.zero_le j)) i
    rw [h, abs_le]
    have he := congrArg (fun r ↦ r * coord i p) hab
    have h1 := abs_le.mp (hpx i)
    have h2 := abs_le.mp (hpy i)
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left h1.1 ha,
      mul_le_mul_of_nonneg_left h1.2 ha, mul_le_mul_of_nonneg_left h2.1 hb,
      mul_le_mul_of_nonneg_left h2.2 hb]

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end
end _Consolidated_007
