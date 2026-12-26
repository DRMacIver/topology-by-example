/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.NumberTheory.Real.Irrational
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The torus split along a linear foliation

Fix a real number `α` with `|α| ≤ 1`. The leaves of the torus `ℝ² / ℤ²` are the lines with slope
`α`. Replace each point `z` of the torus by two points, the upper and the lower side of `z`. A
neighbourhood of the upper side of `z` contains the upper sides of the points near `z` on the leaf
of `z`, and both sides of all points slightly above that leaf. Lower sides are treated in the same
way.

The space is compact and Hausdorff. It is homogeneous, because translations of the torus preserve
the sides, and the reflection in the origin interchanges them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

/-- The torus. -/
abbrev T : Type := UnitAddCircle × UnitAddCircle

/-- Motion along the leaves. -/
@[expose] def vec (α : ℝ) : ℝ →+ T where
  toFun s := ((s : UnitAddCircle), ((α * s : ℝ) : UnitAddCircle))
  map_zero' := by simp
  map_add' x y := by simp [mul_add]

/-- Vertical motion. -/
@[expose] def up : ℝ →+ T where
  toFun t := (0, (t : UnitAddCircle))
  map_zero' := by simp
  map_add' x y := by simp

theorem coe_eq_zero {x : ℝ} : (x : UnitAddCircle) = 0 ↔ ∃ n : ℤ, (n : ℝ) = x := by
  rw [AddCircle.coe_eq_zero_iff]
  simp

theorem continuous_vec (α : ℝ) : Continuous (vec α) := by
  change Continuous fun s : ℝ ↦ ((s : UnitAddCircle), ((α * s : ℝ) : UnitAddCircle))
  exact (AddCircle.continuous_mk' 1).prodMk ((AddCircle.continuous_mk' 1).comp (by fun_prop))

theorem continuous_up : Continuous up := by
  change Continuous fun t : ℝ ↦ ((0 : UnitAddCircle), (t : UnitAddCircle))
  exact continuous_const.prodMk (AddCircle.continuous_mk' 1)

/-- A combination vanishes only for lattice points. -/
theorem combination_eq_zero {α s t : ℝ} (h : vec α s + up t = 0) :
    ∃ m n : ℤ, (m : ℝ) = s ∧ t = n - α * m := by
  have h1 : (s : UnitAddCircle) + 0 = 0 := congrArg Prod.fst h
  have h2 : ((α * s : ℝ) : UnitAddCircle) + (t : UnitAddCircle) = 0 := congrArg Prod.snd h
  rw [add_zero] at h1
  rw [← AddCircle.coe_add] at h2
  obtain ⟨m, hm⟩ := coe_eq_zero.mp h1
  obtain ⟨n, hn⟩ := coe_eq_zero.mp h2
  exact ⟨m, n, hm, by rw [hn, hm]; ring⟩

/-- Small combinations vanish only trivially. -/
theorem small {α s t : ℝ} (hs : |s| + |t| < 1) (h : vec α s + up t = 0) :
    s = 0 ∧ t = 0 := by
  obtain ⟨m, n, hm, hn⟩ := combination_eq_zero h
  have h1 : |(m : ℝ)| < 1 := by
    rw [hm]
    linarith [abs_nonneg t]
  have h2 : m = 0 := Int.abs_lt_one_iff.mp (by exact_mod_cast h1)
  have hs0 : s = 0 := by rw [← hm, h2, Int.cast_zero]
  have h3 : |(n : ℝ)| < 1 := by
    rw [h2, Int.cast_zero, mul_zero, sub_zero] at hn
    rw [← hn]
    linarith [abs_nonneg s]
  have h4 : n = 0 := Int.abs_lt_one_iff.mp (by exact_mod_cast h3)
  refine ⟨hs0, ?_⟩
  rw [hn, h2, h4]
  simp

theorem exists_rep (u : UnitAddCircle) : ∃ x : ℝ, (x : UnitAddCircle) = u ∧ |x| = ‖u‖ := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective u
  refine ⟨x - round x, ?_, (UnitAddCircle.norm_eq).symm⟩
  rw [AddCircle.coe_sub, sub_eq_self]
  exact coe_eq_zero.mpr ⟨_, rfl⟩

/-- Small elements of the torus are small combinations. -/
theorem exists_combination {α : ℝ} (hα : |α| ≤ 1) (u : T) :
    ∃ s t : ℝ, |s| ≤ ‖u‖ ∧ |t| ≤ 2 * ‖u‖ ∧ u = vec α s + up t := by
  obtain ⟨a, ha, ha'⟩ := exists_rep u.1
  obtain ⟨b, hb, hb'⟩ := exists_rep u.2
  have h1 : |a| ≤ ‖u‖ := ha'.le.trans (norm_fst_le u)
  have h2 : |b| ≤ ‖u‖ := hb'.le.trans (norm_snd_le u)
  refine ⟨a, b - α * a, h1, ?_, Prod.ext ?_ ?_⟩
  · calc |b - α * a| ≤ |b| + |α * a| := abs_sub _ _
      _ ≤ ‖u‖ + 1 * ‖u‖ := by
        rw [abs_mul]
        gcongr
      _ = _ := by ring
  · change u.1 = (a : UnitAddCircle) + 0
    rw [add_zero, ha]
  · change u.2 = ((α * a : ℝ) : UnitAddCircle) + ((b - α * a : ℝ) : UnitAddCircle)
    rw [← AddCircle.coe_add, add_sub_cancel, hb]

/-! ### The space -/

/-- The torus with two sides at each point. -/
@[expose] def Pt (_ : ℝ) : Type := T × Bool

/-- One side of a point. -/
@[expose] def pt (α : ℝ) (z : T) (i : Bool) : Pt α := (z, i)

/-- The sign of a side. -/
@[expose] def sg : Bool → ℝ
  | true => 1
  | false => -1

/-- The part of the neighbourhood of one side of a point. -/
@[expose] def box (α : ℝ) (z : T) (i : Bool) (ε : ℝ) : Set (Pt α) :=
  {p | ∃ s t : ℝ, |s| < ε ∧ 0 ≤ t ∧ t < ε ∧ p.1 = z + vec α s + up (sg i * t) ∧ (t = 0 → p.2 = i)}

theorem box_mono {α : ℝ} {z : T} {i : Bool} {ε δ : ℝ} (h : ε ≤ δ) :
    box α z i ε ⊆ box α z i δ := by
  rintro p ⟨s, t, h1, h2, h3, h4⟩
  exact ⟨s, t, h1.trans_le h, h2, h3.trans_le h, h4⟩

theorem mem_box {α : ℝ} (z : T) (i : Bool) {ε : ℝ} (h : 0 < ε) :
    pt α z i ∈ box α z i ε :=
  ⟨0, 0, by simpa, le_rfl, h, by simp [pt], fun _ ↦ rfl⟩

instance (α : ℝ) : TopologicalSpace (Pt α) where
  IsOpen U := ∀ z i, pt α z i ∈ U → ∃ ε > 0, box α z i ε ⊆ U
  isOpen_univ _ _ _ := ⟨1, one_pos, subset_univ _⟩
  isOpen_inter U V hU hV z i h := by
    obtain ⟨ε, h1, h2⟩ := hU z i h.1
    obtain ⟨δ, h3, h4⟩ := hV z i h.2
    exact ⟨min ε δ, lt_min h1 h3, subset_inter ((box_mono (min_le_left _ _)).trans h2)
      ((box_mono (min_le_right _ _)).trans h4)⟩
  isOpen_sUnion S hS z i := by
    rintro ⟨U, hU, h⟩
    obtain ⟨ε, h1, h2⟩ := hS U hU z i h
    exact ⟨ε, h1, h2.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {α : ℝ} {U : Set (Pt α)} :
    IsOpen U ↔ ∀ z i, pt α z i ∈ U → ∃ ε > 0, box α z i ε ⊆ U := Iff.rfl

theorem sg_mul_self (i : Bool) : sg i * sg i = 1 := by cases i <;> norm_num [sg]

theorem abs_sg (i : Bool) : |sg i| = 1 := by cases i <;> norm_num [sg]

theorem isOpen_box {α : ℝ} (z : T) (i : Bool) (ε : ℝ) : IsOpen (box α z i ε) := by
  rintro w j ⟨s, t, h1, h2, h3, h4, h5⟩
  change w = _ at h4
  change t = 0 → j = i at h5
  rcases h2.eq_or_lt with rfl | h2
  · obtain rfl := h5 rfl
    refine ⟨min (ε - |s|) ε, lt_min (by linarith) h3, ?_⟩
    rintro p ⟨s', t', h1', h2', h3', h4', h5'⟩
    refine ⟨s + s', t', ?_, h2', h3'.trans_le (min_le_right _ _), ?_, h5'⟩
    · have := h1'.trans_le (min_le_left _ _)
      linarith [abs_add_le s s']
    · rw [h4', h4, map_add]
      simp only [mul_zero, map_zero, add_zero]
      abel
  · refine ⟨min (ε - |s|) (min t (ε - t)), lt_min (by linarith) (lt_min h2 (by linarith)), ?_⟩
    rintro p ⟨s', t', h1', h2', h3', h4', -⟩
    have h6 : t' < t := h3'.trans_le ((min_le_right _ _).trans (min_le_left _ _))
    have h7 : t' < ε - t := h3'.trans_le ((min_le_right _ _).trans (min_le_right _ _))
    have h8 : |sg i * sg j * t'| = t' := by
      rw [abs_mul, abs_mul, abs_sg, abs_sg, abs_of_nonneg h2', one_mul, one_mul]
    have h9 := abs_le.mp h8.le
    refine ⟨s + s', t + sg i * sg j * t', ?_, by linarith, by linarith, ?_, fun h ↦ ?_⟩
    · have := h1'.trans_le (min_le_left _ _)
      linarith [abs_add_le s s']
    · have h10 : sg i * (t + sg i * sg j * t') = sg i * t + sg j * t' := by
        linear_combination (sg j * t') * sg_mul_self i
      rw [h4', h4, h10, map_add, map_add]
      abel
    · linarith

/-- The projection to the torus. -/
@[expose] def proj {α : ℝ} (p : Pt α) : T := p.1

theorem continuous_proj {α : ℝ} : Continuous (proj (α := α)) := by
  refine continuous_def.mpr fun O hO z i hz ↦ ?_
  have h1 : Continuous fun q : ℝ × ℝ ↦ z + vec α q.1 + up (sg i * q.2) :=
    (continuous_const.add ((continuous_vec α).comp continuous_fst)).add
      (continuous_up.comp (continuous_const.mul continuous_snd))
  have h2 : (0, 0) ∈ (fun q : ℝ × ℝ ↦ z + vec α q.1 + up (sg i * q.2)) ⁻¹' O := by
    change z + vec α 0 + up (sg i * 0) ∈ O
    rw [mul_zero, map_zero, map_zero, add_zero, add_zero]
    exact hz
  obtain ⟨ε, hε, h3⟩ := Metric.isOpen_iff.mp (hO.preimage h1) _ h2
  refine ⟨ε, hε, ?_⟩
  rintro p ⟨s, t, hs, ht, ht', hp, -⟩
  change p.1 ∈ O
  rw [hp]
  refine h3 (show ((s, t) : ℝ × ℝ) ∈ Metric.ball (0, 0) ε from ?_)
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero,
    abs_of_nonneg ht]
  exact ⟨hs, ht'⟩

/-- Leaves are the images of continuous lines. -/
theorem continuous_leaf {α : ℝ} (z : T) (i : Bool) :
    Continuous fun s : ℝ ↦ pt α (z + vec α s) i := by
  refine continuous_def.mpr fun U hU ↦ Metric.isOpen_iff.mpr fun s hs ↦ ?_
  obtain ⟨ε, hε, h⟩ := isOpen_iff.mp hU _ _ hs
  refine ⟨ε, hε, fun s' hs' ↦ h ⟨s' - s, 0, by rwa [← Real.dist_eq], le_rfl, hε, ?_, fun _ ↦ rfl⟩⟩
  change z + vec α s' = _
  rw [mul_zero, map_zero, add_zero, add_assoc, ← map_add, add_sub_cancel]

/-- The union of small neighbourhoods of both sides contains both sides of all points of a
neighbourhood. -/
theorem exists_nhds {α : ℝ} (hα : |α| ≤ 1) (z : T) {ε : ℝ} (hε : 0 < ε) :
    ∃ N ∈ 𝓝 z, ∀ w ∈ N, (∃ s, |s| < ε ∧ w = z + vec α s) ∨
      ∃ i, ∀ j, pt α w j ∈ box α z i ε := by
  refine ⟨Metric.ball z (ε / 2), Metric.ball_mem_nhds _ (half_pos hε), fun w hw ↦ ?_⟩
  rw [Metric.mem_ball, dist_eq_norm] at hw
  obtain ⟨s, t, hs, ht, h⟩ := exists_combination hα (w - z)
  have hw' : w = z + vec α s + up t := by
    rw [add_assoc, ← h, add_sub_cancel]
  have hs' : |s| < ε := by linarith
  have ht' : |t| < ε := by linarith
  rcases lt_trichotomy t 0 with h0 | rfl | h0
  · refine Or.inr ⟨false, fun j ↦ ⟨s, -t, hs', by linarith, ?_, ?_, fun h ↦ by linarith⟩⟩
    · rwa [← abs_of_neg h0]
    · change w = _
      rw [hw', sg, neg_one_mul, neg_neg]
  · exact Or.inl ⟨s, hs', by rw [hw', map_zero, add_zero]⟩
  · refine Or.inr ⟨true, fun j ↦ ⟨s, t, hs', h0.le, ?_, ?_, fun h ↦ absurd h h0.ne'⟩⟩
    · rwa [← abs_of_pos h0]
    · change w = _
      rw [hw', sg, one_mul]

theorem compactSpace {α : ℝ} (hα : |α| ≤ 1) : CompactSpace (Pt α) := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hc ↦ ?_⟩
  choose I hI using fun p : Pt α ↦ mem_iUnion.mp (hc (mem_univ p))
  choose e he he' using fun p : Pt α ↦ isOpen_iff.mp (hU (I p)) p.1 p.2 (hI p)
  choose N hN hN' using fun z : T ↦ exists_nhds hα z
    (lt_min (he (z, true)) (he (z, false)))
  obtain ⟨F, -, hF⟩ := isCompact_univ.elim_nhds_subcover N fun z _ ↦ hN z
  classical
  refine ⟨F.image (fun z ↦ I (z, true)) ∪ F.image fun z ↦ I (z, false), fun p _ ↦ ?_⟩
  obtain ⟨z, hz, hp⟩ := mem_iUnion₂.mp (hF (mem_univ p.1))
  have key (i : Bool) (h : p ∈ box α z i (min (e (z, true)) (e (z, false)))) :
      p ∈ U (I (z, i)) := by
    refine he' (z, i) (box_mono ?_ h)
    cases i
    · exact min_le_right _ _
    · exact min_le_left _ _
  have key' (i : Bool) (h : p ∈ box α z i (min (e (z, true)) (e (z, false)))) :
      p ∈ ⋃ k ∈ F.image (fun z ↦ I (z, true)) ∪ F.image fun z ↦ I (z, false), U k := by
    refine mem_iUnion₂.mpr ⟨I (z, i), ?_, key i h⟩
    cases i
    · exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ hz)
    · exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ hz)
  rcases hN' z p.1 hp with ⟨s, hs, h⟩ | ⟨i, h⟩
  · refine key' p.2 ⟨s, 0, hs, le_rfl, (abs_nonneg s).trans_lt hs, ?_, fun _ ↦ rfl⟩
    rw [h, mul_zero, map_zero, add_zero]
  · exact key' i (h p.2)

theorem t2Space (α : ℝ) : T2Space (Pt α) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  by_cases h : p.1 = q.1
  · refine ⟨box α p.1 p.2 (1 / 4), box α q.1 q.2 (1 / 4), isOpen_box _ _ _, isOpen_box _ _ _,
      mem_box _ _ (by norm_num), mem_box _ _ (by norm_num), ?_⟩
    have hs : p.2 ≠ q.2 := fun h' ↦ hpq (Prod.ext h h')
    refine disjoint_left.mpr ?_
    rintro r ⟨s, t, h1, h2, h3, h4, h5⟩ ⟨s', t', h1', h2', h3', h4', h5'⟩
    have h6 : vec α (s - s') + up (sg p.2 * t - sg q.2 * t') = 0 := by
      rw [h4, h, add_assoc, add_assoc] at h4'
      have := add_left_cancel h4'
      rw [map_sub, map_sub, ← sub_eq_zero.mpr this]
      abel
    have h7 : sg p.2 * t - sg q.2 * t' = sg p.2 * (t + t') := by
      have : sg q.2 = - sg p.2 := by
        revert hs
        cases p.2 <;> cases q.2 <;> simp [sg]
      rw [this]
      ring
    have h8 := (small (by
      have h8 : |t + t'| = t + t' := abs_of_nonneg (by linarith)
      rw [h7, abs_mul, abs_sg, one_mul, h8]
      linarith [abs_sub s s']) h6).2
    have h9 : t + t' = 0 := by
      have := congrArg abs (h7.symm.trans h8)
      rw [abs_mul, abs_sg, one_mul, abs_zero, abs_eq_zero] at this
      exact this
    exact hs ((h5 (by linarith)).symm.trans (h5' (by linarith)))
  · obtain ⟨U, V, hU, hV, hp, hq, h1⟩ := t2_separation h
    exact ⟨proj ⁻¹' U, proj ⁻¹' V, hU.preimage continuous_proj, hV.preimage continuous_proj, hp, hq,
      h1.preimage _⟩

/-! ### Homogeneity -/

/-- Translations preserve the sides. -/
@[expose] def translate (α : ℝ) (u : T) : Pt α ≃ₜ Pt α where
  toFun p := pt α (p.1 + u) p.2
  invFun p := pt α (p.1 - u) p.2
  left_inv p := Prod.ext (add_sub_cancel_right _ _) rfl
  right_inv p := Prod.ext (sub_add_cancel _ _) rfl
  continuous_toFun := by
    refine continuous_def.mpr fun U hU z i h ↦ ?_
    obtain ⟨ε, hε, h'⟩ := isOpen_iff.mp hU _ _ h
    replace h' : box α (z + u) i ε ⊆ U := h'
    refine ⟨ε, hε, ?_⟩
    rintro p ⟨s, t, h1, h2, h3, h4, h5⟩
    refine h' ⟨s, t, h1, h2, h3, ?_, h5⟩
    change p.1 + u = _
    rw [h4]
    abel
  continuous_invFun := by
    refine continuous_def.mpr fun U hU z i h ↦ ?_
    obtain ⟨ε, hε, h'⟩ := isOpen_iff.mp hU _ _ h
    replace h' : box α (z - u) i ε ⊆ U := h'
    refine ⟨ε, hε, ?_⟩
    rintro p ⟨s, t, h1, h2, h3, h4, h5⟩
    refine h' ⟨s, t, h1, h2, h3, ?_, h5⟩
    change p.1 - u = _
    rw [h4]
    abel

theorem sg_not (i : Bool) : sg (!i) = - sg i := by cases i <;> simp [sg]

theorem continuous_reflect (α : ℝ) :
    Continuous fun p : Pt α ↦ pt α (- p.1) (!p.2) := by
  refine continuous_def.mpr fun U hU z i h ↦ ?_
  obtain ⟨ε, hε, h'⟩ := isOpen_iff.mp hU _ _ h
  replace h' : box α (- z) (!i) ε ⊆ U := h'
  refine ⟨ε, hε, ?_⟩
  rintro p ⟨s, t, h1, h2, h3, h4, h5⟩
  refine h' ⟨-s, t, by rwa [abs_neg], h2, h3, ?_, fun h ↦ congrArg _ (h5 h)⟩
  change - p.1 = _
  rw [h4, sg_not, neg_mul, map_neg, map_neg]
  abel

/-- The reflection in the origin interchanges the sides. -/
@[expose] def reflect (α : ℝ) : Pt α ≃ₜ Pt α where
  toFun p := pt α (- p.1) (!p.2)
  invFun p := pt α (- p.1) (!p.2)
  left_inv _ := Prod.ext (neg_neg _) (Bool.not_not _)
  right_inv _ := Prod.ext (neg_neg _) (Bool.not_not _)
  continuous_toFun := continuous_reflect α
  continuous_invFun := continuous_reflect α

theorem homogeneousSpace (α : ℝ) : HomogeneousSpace (Pt α) := by
  refine ⟨fun p q ↦ ?_⟩
  by_cases h : p.2 = q.2
  · exact ⟨translate α (q.1 - p.1), Prod.ext (add_sub_cancel _ _) h⟩
  · refine ⟨(reflect α).trans (translate α (q.1 + p.1)), Prod.ext ?_ ?_⟩
    · change - p.1 + (q.1 + p.1) = q.1
      abel
    · change (!p.2) = q.2
      revert h
      cases p.2 <;> cases q.2 <;> simp

end TopologyByExample.OpenProblems.Resolved.SplitTorus
