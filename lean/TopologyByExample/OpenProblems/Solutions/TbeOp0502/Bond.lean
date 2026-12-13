/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Ray

/-!
# A degree-two map on the split continuum

The perturbed map sends a point of the lifted ray at parameter `t` to the point
at `u t`. The scalar fold identities determine the base image everywhere. Where
the target fibre splits, the itinerary shift uniquely specifies its label.
These two requirements define a closed graph. The first bond, of degree six,
gives a direct fixed-point obstruction for every permitted perturbation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

theorem width_first : width 1 = 6 := by
  have h : N 1 = 6 := by decide
  simp [width, h]

theorem saw_zero (t : ℝ) : saw 0 t = fold t := by simp [saw, width_zero]

theorem height_core (x : core) : height x.val = atLevel 0 x := rfl

theorem saw_zero_shift (k : ℤ) (t : ℝ) : saw 0 t = saw 0 (t - 2 * k) := by
  have h := saw_period 0 k (t - 2 * k)
  rw [width_zero, mul_one, add_sub_cancel] at h
  exact h

theorem closed_tagged : IsClosed {p : Xm × Hm | Tagged p.1 p.2} :=
  isClosed_eq (continuous_fst.comp (continuous_snd.comp
    (continuous_subtypeVal.comp continuous_fst)))
    ((continuous_const.sub (height.continuous.comp continuous_fst)).smul
      (continuous_ι.comp continuous_snd))

variable (v : Scalar)

theorem Scalar.zero : v.u 0 = 0 := by
  have h := v.odd 0
  rw [neg_zero] at h
  linarith

theorem Scalar.abs_apply (x : ℝ) : |v.u (|x|)| = |v.u x| := by
  rcases le_total 0 x with h | h
  · rw [abs_of_nonneg h]
  · rw [abs_of_nonpos h, v.odd, abs_neg]

theorem Scalar.tail (t : Tail) : 1 < v.u t := by
  have h : (1 : ℝ) < t := t.property
  linarith [(abs_le.mp (v.near t)).1]

/-- If a perturbed image is near the left endpoint at level one, it comes
from the part of a lap where the image stays within one unit of the centre. -/
theorem Scalar.near_zero {t : ℝ} (h : saw 1 (v.u t) < 1) : |v.u (saw 0 t)| < 1 := by
  obtain ⟨k, hk⟩ := (saw_eq_iff (saw_mem 1 (v.u t))).mp rfl
  let j : ℤ := 3 * k
  let b : ℝ := t - 2 * j
  have eq : |v.u b| = saw 1 (v.u t) := by
    have he : v.u t = 4 * j + v.u b := by
      rw [← v.period]
      congr 1
      unfold b
      ring
    have hd : 4 * (j : ℝ) = 2 * width 1 * k := by
      unfold j
      rw [width_first]
      push_cast
      ring
    have hp := (saw_mem 1 (v.u t)).1
    rcases hk with hk | hk
    · rw [show v.u b = saw 1 (v.u t) by linarith, abs_of_nonneg hp]
    · rw [show v.u b = -saw 1 (v.u t) by linarith, abs_neg, abs_of_nonneg hp]
  have hb : |b| ≤ width 0 := by
    have h₀ := abs_lt.mp (eq.trans_lt h)
    rw [width_zero, abs_le]
    constructor <;> linarith [abs_le.mp (v.near b)]
  rw [saw_zero_shift j t, saw_eq_abs hb, v.abs_apply, eq]
  exact h

/-- Every fixed coordinate at level one lies above a very small level zero value. -/
theorem Scalar.fixed_small {t : ℝ} (ht : t ∈ Icc 0 (width 1)) (h : saw 1 (v.u t) = t) :
    saw 0 t ≤ 1 / 8 := by
  obtain ⟨k, hk⟩ := (saw_eq_iff ht).mp h
  rw [width_first] at hk
  have hnear := abs_le.mp (v.near t)
  rcases hk with hk | hk
  · rw [saw_zero_shift (6 * k)]
    apply (saw_le_abs _ _).trans
    rw [abs_le]
    push_cast
    constructor <;> linarith
  · rw [saw_zero_shift (2 * k)]
    apply (saw_le_abs _ _).trans
    rw [abs_le]
    push_cast
    constructor <;> linarith

/-- The defining equations for the perturbed map, including the label at a split fibre. -/
def Related (x y : core) : Prop :=
  (∀ i, atLevel i y = saw i (v.u (atLevel i x))) ∧
    (1 ≤ |v.u (height x.val)| ∨ ∃ z, Tagged x.val z ∧ Tagged y.val (rm z))

theorem related_closed : IsClosed {p : core × core | Related v p.1 p.2} := by
  let D : Set ((core × core) × Hm) :=
    {p | Tagged p.1.1.val p.2} ∩ {p | Tagged p.1.2.val (rm p.2)}
  have hd : IsClosed D := by
    exact (closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)).prodMk
        continuous_snd)).inter (closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_snd.comp continuous_fst)).prodMk
        (rm.continuous.comp continuous_snd)))
  have he : {p : core × core | ∃ z, Tagged p.1.val z ∧ Tagged p.2.val (rm z)} =
      Prod.fst '' D := by
    ext p
    constructor
    · exact fun ⟨z, hz⟩ => ⟨(p, z), hz, rfl⟩
    · rintro ⟨⟨p, z⟩, hz, rfl⟩
      exact ⟨z, hz⟩
  simp only [Related, ofPred_and, ofPred_forall, ofPred_or, he]
  refine (isClosed_iInter fun i => isClosed_eq ((atLevel i).continuous.comp continuous_snd)
    ((continuous_saw i).comp (v.cont.comp ((atLevel i).continuous.comp continuous_fst)))).inter
    ((isClosed_le continuous_const ?_).union (isClosedMap_fst_of_compactSpace _ hd))
  exact (v.cont.comp (height.continuous.comp
    (continuous_subtypeVal.comp continuous_fst))).abs

/-- Existence on the dense set. The label is read at the nearest even integer
whenever its distance to the parameter is strictly less than one. -/
theorem related_tail (t : Tail) : Related v (tailPt t) (tailPt ⟨v.u t, v.tail t⟩) := by
  let t' : Tail := ⟨v.u t, v.tail t⟩
  have ht : height (tailPt t).val = fold t := by
    rw [height_core, atLevel_tailPt, saw_zero]
  constructor
  · intro i
    rw [atLevel_tailPt, atLevel_tailPt, v.saw_apply]
  suffices h₀ : ¬ 1 ≤ |v.u (height (tailPt t).val)| →
      ∃ z, Tagged (tailPt t).val z ∧ Tagged (tailPt t').val (rm z) from
      or_iff_not_imp_left.mpr h₀
  · intro h
    have hu : |v.u (fold t)| < 1 := by rwa [ht, not_le] at h
    have hs : fold t < 1 := by linarith [abs_lt.mp hu, abs_le.mp (v.near (fold t))]
    obtain ⟨k, hk⟩ := (fold_eq_iff (fold_mem_unitInterval t)).mp rfl
    have hdist : |2 * k - (t : ℝ)| < 1 := by
      rw [abs_lt]
      rcases hk with hk | hk <;> constructor <;> linarith [(fold_mem_unitInterval t).1]
    have hdist' : |2 * (2 * k) - v.u (t : ℝ)| < 1 := by
      rw [abs_lt]
      have hu' := abs_lt.mp hu
      rcases hk with hk | hk
      · have he := v.period k (fold t)
        rw [← hk] at he
        constructor <;> linarith
      · have he := v.period k (-fold t)
        rw [← sub_eq_add_neg, ← hk, v.odd] at he
        constructor <;> linarith
    have hpos : 0 < (2 * k : ℝ) := by
      linarith [(abs_lt.mp hdist).1, (show (1 : ℝ) < t from t.property)]
    let b : E' := ⟨ray (2 * k), ray_even k, ray_ne_e hpos⟩
    have hbg : gmap b.val ∈ E ∧ gmap b.val ≠ e :=
      ⟨gmap_mem_E b.property.1, fun e => b.property.2 ((gmap_eq_e_iff b.val).mp e)⟩
    refine ⟨wm b, tagged_of_close (central_tailLift t) b (ht.trans_lt hs) ?_, ?_⟩
    · intro i
      change |coord i (ray (2 * k)) - coord i (baseProj wm (tailLift t))| < 1
      rw [base_tailLift, coord_ray, coord_ray]
      exact (saw_lipschitz i _ _).trans_lt hdist
    · rw [rm_wm b hbg]
      have hd (i : ℕ) :
          |coord i (gmap b.val) - coord i (baseProj wm (tailLift t'))| < 1 := by
        change |coord i (gmap (ray (2 * k))) - _| < 1
        rw [base_tailLift, ray_double, coord_ray, coord_ray]
        exact (saw_lipschitz i _ _).trans_lt hdist'
      have hd0 := hd 0
      rw [coord_zero, show ((gmap b.val).val 0 : ℝ) = 0 from hbg.1] at hd0
      exact tagged_of_close (central_tailLift t') _ (by
        change coord 0 (baseProj wm (tailLift t')) < 1
        linarith [abs_lt.mp hd0]) hd

/-- Existence everywhere follows from closedness and compactness. -/
theorem exists_related (x : core) : ∃ y, Related v x y := by
  have h : range tailPt ⊆ Prod.fst '' {p : core × core | Related v p.1 p.2} := by
    rintro _ ⟨t, rfl⟩
    exact ⟨(_, _), related_tail v t, rfl⟩
  obtain ⟨⟨a, y⟩, hrel, rfl⟩ := closure_minimal h
    (isClosedMap_fst_of_compactSpace _ (related_closed v)) (denseRange_tailPt x)
  exact ⟨y, hrel⟩

theorem image_ambiguous {x x' y y' : core} (h : base x = base x')
    (a : Related v x y) (b : Related v x' y') (hne : y ≠ y') :
    |v.u (height x.val)| < 1 := by
  have hcoord (i : ℕ) : atLevel i x = atLevel i x' := congrArg (coord i) h
  have hm : base y = base y' := by
    apply coord_ext
    intro i
    change atLevel i y = atLevel i y'
    rw [a.1, b.1, hcoord]
  have hc : atLevel 1 y = height y.val ∧ height y.val < 1 :=
    central_ambiguity (core_central y) (core_central y') hm (fun e => hne (Subtype.ext e)) 1
  have he := hc.1.trans_lt hc.2
  rw [a.1] at he
  rw [height_core, atLevel_le (show 0 ≤ 1 by decide)]
  exact v.near_zero he

theorem unique_related {x y y' : core} (a : Related v x y) (b : Related v x y') :
    y = y' := by
  by_contra hn
  have hl := image_ambiguous v rfl a b hn
  obtain ⟨z, hz, hw⟩ := a.2.resolve_left hl.not_ge
  obtain ⟨z', hz', hw'⟩ := b.2.resolve_left hl.not_ge
  have he : z = z' := hz.unique hz' (by
    linarith [abs_lt.mp hl, abs_le.mp (v.near (height x.val))])
  subst z'
  apply hn
  refine Subtype.ext (central_ext (core_central y) (core_central y') ?_ hw hw')
  exact coord_ext fun i => (a.1 i).trans (b.1 i).symm

/-- The perturbed map on the closed subcontinuum. -/
def perturb : C(core, core) where
  toFun x := (exists_related v x).choose
  continuous_toFun := by
    apply continuous_of_isClosed_graph
    convert related_closed v using 1
    ext ⟨x, y⟩
    change (exists_related v x).choose = y ↔ Related v x y
    exact ⟨fun he => he ▸ (exists_related v x).choose_spec,
      unique_related v (exists_related v x).choose_spec⟩

theorem related_perturb (x : core) : Related v x (perturb v x) :=
  (exists_related v x).choose_spec

theorem atLevel_perturb (i : ℕ) (x : core) :
    atLevel i (perturb v x) = saw i (v.u (atLevel i x)) := (related_perturb v x).1 i

theorem atLevel_iterate (n i : ℕ) (x : core) :
    atLevel i ((perturb v)^[n] x) = saw i (v.u^[n] (atLevel i x)) := by
  induction n with
  | zero =>
    rw [iterate_zero_apply, iterate_zero_apply, saw_eq_self (atLevel_mem i x)]
  | succ n ih =>
    rw [iterate_succ_apply', iterate_succ_apply', atLevel_perturb, ih, v.saw_apply]

theorem perturb_surjective : Surjective (perturb v) := by
  apply range_eq_univ.mp
  apply eq_univ_of_full (isCompact_range (perturb v).continuous)
  intro i t ht
  have hp := width_pos i
  have hlarge : width i ≤ v.u (width i) := by
    linarith [width_one i, (abs_le.mp (v.near (width i))).1]
  have h : t ∈ Icc (v.u 0) (v.u (width i)) := ⟨by rw [v.zero]; exact ht.1,
    ht.2.trans hlarge⟩
  obtain ⟨s, hs, hu⟩ := intermediate_value_Icc hp.le v.cont.continuousOn h
  obtain ⟨x, hx⟩ := atLevel_full i hs
  exact ⟨perturb v x, mem_range_self _, by rw [atLevel_perturb, hx, hu, saw_eq_self ht]⟩

theorem perturb_no_fixed (x : core) : perturb v x ≠ x := by
  intro h
  have a := related_perturb v x
  rw [h] at a
  have hs := v.fixed_small (atLevel_mem 1 x) (a.1 1).symm
  rw [← atLevel_le (show 0 ≤ 1 by decide), ← height_core] at hs
  have hu : |v.u (height x.val)| < 1 := by
    rw [abs_lt]
    constructor <;> linarith [abs_le.mp (v.near (height x.val)), (height_mem x.val).1]
  obtain ⟨z, hz, hz'⟩ := a.2.resolve_left hu.not_ge
  exact itinShift_iterate_ne (k := 1) one_pos z (hz'.unique hz (by linarith))

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
