/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Laps

/-!
# The distinguished ray and its canonical lift

In L. Wiman's labelled continuum, the zero locus of the signed distance
coordinate has single-point fibres away from the initial lap of the ray.
We take the closure of the unique lifts of all later points of the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The principal ray with its even parametrisation. -/
def ray (t : ℝ) : Base :=
  ⟨fun i => ⟨fold (t / width i), fold_mem_unitInterval _⟩, fun i => by
    apply Subtype.ext
    change fold (deg i * fold (t / width (i + 1))) = fold (t / width i)
    rw [fold_natCast_mul_fold, width_succ]
    have hd : (deg i : ℝ) ≠ 0 := by exact_mod_cast (deg_pos i).ne'
    have hw := width_pos i
    congr 1
    field_simp⟩

theorem continuous_ray : Continuous ray :=
  (continuous_pi fun i => (continuous_fold.comp
    (continuous_id.div_const (width i))).subtype_mk _).subtype_mk _

theorem coord_ray (i : ℕ) (t : ℝ) : coord i (ray t) = saw i t := rfl

theorem ray_double (t : ℝ) : gmap (ray t) = ray (2 * t) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change fold (((2 : ℕ) : ℝ) * fold (t / width i)) = fold (2 * t / width i)
  rw [fold_natCast_mul_fold, Nat.cast_ofNat, mul_div_assoc]

theorem ray_even (k : ℤ) : ray (2 * k) ∈ E := by
  change fold (2 * k / width 0) = 0
  simp [width_zero, fold_intCast_mul_two]

theorem ray_ne_e {t : ℝ} (ht : 0 < t) : ray t ≠ e := by
  obtain ⟨i, hi⟩ := exists_width_gt t
  intro h
  have h' := congrArg (coord i) h
  rw [coord_ray, saw_eq_self ⟨ht.le, hi.le⟩] at h'
  change t = width i * (0 : ℝ) at h'
  exact ht.ne' (by simpa using h')

private theorem exists_ray_arc {t : ℝ} (ht : 0 ≤ t) :
    ∃ (s : unitInterval) (a : A), arc s a = ray t := by
  let m := ⌊t⌋₊
  let u : ℝ := m + 1 / 2
  have hm : (m : ℝ) ≤ t := Nat.floor_le ht
  have ht' : t < m + (1 : ℝ) := Nat.lt_floor_add_one _
  have hu : ray u ∈ A := by
    change fold (u / width 0) = 1 / 2
    rw [width_zero, div_one, fold_eq_of_mem_Icc m (by unfold u; linarith) (by unfold u; linarith)]
    unfold u
    ring
  let s : unitInterval := ⟨fold t, fold_mem_unitInterval t⟩
  have hf : m + (1 / 2 : ℝ) + (-1) ^ m * ((s : ℝ) - 1 / 2) = t := by
    change _ + _ * (fold t - _) = _
    rw [fold_eq_of_mem_Icc m hm ht'.le]
    rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> ring
  refine ⟨s, ⟨ray u, hu⟩, coord_ext fun i => ?_⟩
  obtain ⟨j, hj⟩ := exists_width_gt (max (width i) (m + 1 : ℝ))
  have hji : i ≤ j := by
    have h : Monotone width := monotone_nat_of_le_succ fun k => by
      linarith [width_pos k, width_growth k]
    exact le_of_not_gt fun h' => (max_lt_iff.mp hj).1.not_ge (h h'.le)
  rw [coord_le hji, coord_le hji (ray t)]
  congr 1
  have hmid : coord j (ray u) = u := by
    rw [coord_ray]
    apply saw_eq_self
    unfold u
    exact ⟨by positivity, by linarith [(max_lt_iff.mp hj).2]⟩
  have hidx : lapIdx (ray u) j = m := by
    have h : coord j (ray u) = lapIdx (ray u) j + (1 / 2 : ℝ) := mul_coord_of_mem_A hu j
    unfold u at hmid
    exact_mod_cast (show (lapIdx (ray u) j : ℝ) = m by linarith)
  rw [coord_ray, saw_eq_self ⟨ht, by linarith [(max_lt_iff.mp hj).2]⟩]
  change (N j : ℝ) * ((arc s ⟨ray u, hu⟩).val j : ℝ) = _
  rwa [arc_coord, mul_lapPoint (N_pos j), hidx]

/-- The distinguished point on each branch away from the split fibre. -/
def central (x : Xm) : Prop := x.val.2.2 = 0

theorem closed_central : IsClosed {x : Xm | central x} :=
  isClosed_eq (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const

/-- The common length parameter of all branches above a given base point. -/
def height : C(Xm, ℝ) := (coord 0).comp (baseProj wm)

theorem height_Φ (z : Hm) (s : unitInterval) (a : A) :
    height (Φx wm (z, s, a)) = s := by
  change coord 0 (arc s a) = (s : ℝ)
  rw [coord_zero, arc_coord_zero]

theorem height_mem (x : Xm) : height x ∈ unitInterval := by
  change coord 0 (baseProj wm x) ∈ unitInterval
  rw [coord_zero]
  exact ((baseProj wm x).val 0).property

/-- A label read from a point of the existing embedded continuum. -/
def Tagged (x : Xm) (z : Hm) : Prop := x.val.2.1 = (1 - height x) • ι z

theorem tagged_Φ (z : Hm) (s : unitInterval) (a : A) :
    Tagged (Φx wm (z, s, a)) z := by
  rw [Tagged, height_Φ]
  rfl

theorem exists_tag (x : Xm) : ∃ z, Tagged x z := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  exact ⟨z, tagged_Φ z s a⟩

theorem Tagged.unique {x : Xm} {z w : Hm} (hz : Tagged x z) (hw : Tagged x w)
    (h : height x < 1) : z = w :=
  ι_injective (smul_right_injective _ (sub_ne_zero.mpr h.ne') (hz.symm.trans hw))

theorem central_ext {x y : Xm} (hx : central x) (hy : central y)
    (h : baseProj wm x = baseProj wm y) {z : Hm} (hz : Tagged x z) (hw : Tagged y z) :
    x = y := by
  have he : height x = height y := congrArg (coord 0) h
  exact Subtype.ext (Prod.ext h (Prod.ext (hz.trans (by rw [he]; exact hw.symm))
    (hx.trans hy.symm)))

theorem centre_coord {a : A} {s : unitInterval} (i : ℕ) :
    |coord i (eEnd a) - coord i (arc s a)| = (s : ℝ) := by
  change |(N i : ℝ) * ((eEnd a).val i : ℝ) - (N i : ℝ) * ((arc s a).val i : ℝ)| = _
  rw [eEnd_coord, arc_coord, mul_lapPoint (N_pos i), mul_lapPoint (N_pos i)]
  rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h | h <;> rw [h] <;>
    ring_nf <;> simp [abs_of_nonneg s.property.1]

theorem centre_unique {b c : Base} (hb : b ∈ E) (hc : c ∈ E)
    (h : ∀ i, |coord i b - coord i c| < 2) : b = c := by
  apply coord_ext
  intro i
  have aux {x : Base} (hx : x ∈ E) : ∃ n : ℕ, coord i x = 2 * n := by
    obtain ⟨n, -, hn⟩ := exists_nat_coord_of_mem_E hx i
    refine ⟨n, ?_⟩
    change width i * (x.val i : ℝ) = _
    rw [hn]
    exact mul_div_cancel₀ _ (width_pos i).ne'
  obtain ⟨m, hm⟩ := aux hb
  obtain ⟨n, hn⟩ := aux hc
  have H := h i
  rw [hm, hn, abs_lt] at H
  rw [hm, hn]
  have H₁ : m < n + 1 := by exact_mod_cast (show (m : ℝ) < n + 1 by linarith)
  have H₂ : n < m + 1 := by exact_mod_cast (show (n : ℝ) < m + 1 by linarith)
  rw [show n = m by omega]

theorem centre_from_close {a : A} {s : unitInterval} {b : Base} (hb : b ∈ E)
    (h : ∀ i, |coord i b - coord i (arc s a)| < 1) : eEnd a = b := by
  apply centre_unique (eEnd_mem_E _) hb
  intro i
  have H := abs_sub_le (coord i (eEnd a)) (coord i (arc s a)) (coord i b)
  rw [centre_coord, abs_sub_comm (coord i (arc s a)) (coord i b)] at H
  linarith [h i, s.property.2]

theorem tagged_of_close {x : Xm} (hx : central x) (b : E')
    (hs : height x < 1) (h : ∀ i, |coord i b.val - coord i (baseProj wm x)| < 1) :
    Tagged x (wm b) := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  rw [height_Φ] at hs
  have he : eEnd a = b.val := centre_from_close b.property.1 h
  have ha : a ≠ a0 := fun H => b.property.2 (he.symm.trans (eEnd_eq_e_iff.mpr H))
  change ρ wm (z, s, a) = 0 at hx
  rw [ρ_of_ne wm ha] at hx
  have hz : z = wm b := by
    have hsig : sideSign a ≠ 0 := abs_pos.mp (by rw [abs_sideSign]; norm_num)
    have hw : dist z (wm (eEndPt a ha)) = 0 := by
      by_contra hn
      exact (mul_ne_zero (mul_ne_zero (mul_ne_zero hsig hn) (sub_ne_zero.mpr hs.ne'))
        (by positivity)) hx
    rw [dist_eq_zero.mp hw, show eEndPt a ha = b from Subtype.ext he]
  rw [← hz]
  exact tagged_Φ z s a

theorem central_ambiguity {x y : Xm} (hx : central x) (hy : central y)
    (h : baseProj wm x = baseProj wm y) (hne : x ≠ y) :
    ∀ i, coord i (baseProj wm x) = height x ∧ height x < 1 := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  have hp := tagged_Φ z s a
  have hs : height (Φx wm (z, s, a)) < 1 := by
    by_contra! hh
    apply hne
    apply central_ext hx hy h hp
    have he : height (Φx wm (z, s, a)) = height y := congrArg (coord 0) h
    have H := le_antisymm (height_mem _).2 hh
    obtain ⟨w, hw⟩ := exists_tag y
    simp only [Tagged, ← he, H, sub_self, zero_smul] at hw ⊢
    exact hw
  have ha : a = a0 := by
    by_contra ha
    have H : ∀ i, |coord i (eEnd a) - coord i (baseProj wm (Φx wm (z, s, a)))| < 1 := by
      rw [height_Φ] at hs
      exact fun i => (centre_coord i).trans_lt hs
    apply hne
    apply central_ext hx hy h (tagged_of_close hx (eEndPt a ha) hs H)
    rw [h] at H
    exact tagged_of_close hy (eEndPt a ha) (by rwa [show height y =
      height (Φx wm (z, s, a)) from congrArg (coord 0) h.symm]) H
  intro i
  refine ⟨?_, hs⟩
  rw [height_Φ, ha]
  change (N i : ℝ) * ((arc s a0).val i : ℝ) = _
  rw [arc_coord, lapIdx_a0, mul_lapPoint (N_pos i)]
  ring

/-- The part of the ray on which the lift is unique. -/
abbrev Tail := Set.Ioi (1 : ℝ)

theorem exists_lift (t : Tail) : ∃ x, central x ∧ baseProj wm x = ray t := by
  obtain ⟨s, a, h⟩ := exists_ray_arc (show 0 ≤ (t : ℝ) from zero_le_one.trans t.property.le)
  by_cases ha : a = a0
  · subst a
    obtain ⟨z⟩ := (inferInstance : Nonempty Hm)
    exact ⟨Φx wm (z, s, a0), ρ_a0 wm z s, h⟩
  · exact ⟨Φx wm (wm (eEndPt a ha), s, a), ρ_eq_zero_of_eq wm ha rfl, h⟩

/-- The unique central lift of a point on the tail of the principal ray. -/
def tailLift (t : Tail) : Xm := (exists_lift t).choose

theorem central_tailLift (t : Tail) : central (tailLift t) := (exists_lift t).choose_spec.1

theorem base_tailLift (t : Tail) : baseProj wm (tailLift t) = ray t :=
  (exists_lift t).choose_spec.2

theorem eq_tailLift {t : Tail} {x : Xm} (hx : central x) (h : baseProj wm x = ray t) :
    x = tailLift t := by
  by_contra hn
  obtain ⟨i, hi⟩ := exists_width_gt t
  obtain ⟨he, hb⟩ := central_ambiguity hx (central_tailLift t) (h.trans (base_tailLift t).symm)
    hn i
  have ht : 1 < (t : ℝ) := t.property
  rw [h, coord_ray, saw_eq_self ⟨by linarith, hi.le⟩] at he
  linarith

theorem continuous_tailLift : Continuous tailLift := by
  apply continuous_of_isClosed_graph
  have eq : graph tailLift = {p : Tail × Xm | central p.2} ∩
      {p : Tail × Xm | baseProj wm p.2 = ray p.1} := by
    ext ⟨t, x⟩
    change tailLift t = x ↔ central x ∧ baseProj wm x = ray t
    exact ⟨by rintro rfl; exact ⟨central_tailLift t, base_tailLift t⟩,
      fun h => (eq_tailLift h.1 h.2).symm⟩
  rw [eq]
  exact (closed_central.preimage continuous_snd).inter
    (isClosed_eq ((baseProj wm).continuous.comp continuous_snd)
      (continuous_ray.comp (continuous_subtypeVal.comp continuous_fst)))

/-- The closure of the lifted tail in the tree-like continuum `Xm`. -/
def core : Set Xm := closure (range tailLift)

theorem closed_core : IsClosed core := isClosed_closure

theorem connected_core : IsConnected core := by
  have : ConnectedSpace Tail := isConnected_iff_connectedSpace.mp
    (isConnected_Ioi (a := (1 : ℝ)))
  exact (isConnected_range continuous_tailLift).closure

theorem core_central (x : core) : central x.val :=
  closure_minimal (range_subset_iff.mpr central_tailLift) closed_central x.property

/-- Base projection on the closed subcontinuum. -/
def base : C(core, Base) := (baseProj wm).comp ⟨Subtype.val, continuous_subtypeVal⟩

/-- Scaled projection on the closed subcontinuum. -/
def atLevel (i : ℕ) : C(core, ℝ) := (coord i).comp base

theorem atLevel_mem (i : ℕ) (x : core) : atLevel i x ∈ Icc 0 (width i) :=
  coord_mem _ _

theorem atLevel_le {i j : ℕ} (h : i ≤ j) (x : core) :
    atLevel i x = saw i (atLevel j x) := coord_le h _

/-- The tail of the ray as a map to its closure. -/
def tailPt (t : Tail) : core := ⟨tailLift t, subset_closure (mem_range_self _)⟩

theorem atLevel_tailPt (i : ℕ) (t : Tail) : atLevel i (tailPt t) = saw i t := by
  change coord i (baseProj wm (tailLift t)) = _
  rw [base_tailLift, coord_ray]

theorem denseRange_tailPt : DenseRange tailPt := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  exact subset_rfl

theorem atLevel_full (i : ℕ) : Icc 0 (width i) ⊆ range (atLevel i) := by
  intro t ht
  have : 1 < 2 * width i * ((1 : ℤ) : ℝ) + t := by
    push_cast
    linarith [ht.1, width_one i]
  refine ⟨tailPt ⟨_, this⟩, ?_⟩
  rw [atLevel_tailPt]
  exact (saw_eq_iff ht).mpr ⟨1, Or.inl rfl⟩

instance : CompactSpace core := isCompact_iff_compactSpace.mp closed_core.isCompact

instance : Nontrivial core := by
  obtain ⟨x, hx⟩ := atLevel_full 0 (show 0 ∈ Icc 0 (width 0) from ⟨le_rfl, (width_pos 0).le⟩)
  obtain ⟨y, hy⟩ := atLevel_full 0 (show 1 ∈ Icc 0 (width 0) from ⟨zero_le_one, width_one 0⟩)
  exact ⟨x, y, fun e => zero_ne_one (hx.symm.trans ((congrArg _ e).trans hy))⟩

theorem core_treeLike : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum core :=
  isTreeLikeContinuum_of_hasTreeCovers
    (hasTreeCovers_of_isClosed hasTreeCovers_Xm closed_core connected_core)

/-- Inclusion of all finite projections detects membership after projecting to the base. -/
theorem exists_matching {K : Set core} (hK : IsCompact K) {x : core}
    (h : ∀ i, atLevel i x ∈ atLevel i '' K) : ∃ y ∈ K, base y = base x := by
  let S := fun i => K ∩ {y : core | atLevel i y = atLevel i x}
  have closed (i : ℕ) : IsClosed (S i) :=
    hK.isClosed.inter (isClosed_eq (atLevel i).continuous continuous_const)
  have nonempty (i : ℕ) : (S i).Nonempty := by
    obtain ⟨y, hy, he⟩ := h i
    exact ⟨y, hy, he⟩
  have dec (i : ℕ) : S (i + 1) ⊆ S i := by
    rintro y ⟨hy, he : atLevel (i + 1) y = _⟩
    refine ⟨hy, ?_⟩
    change atLevel i y = atLevel i x
    rw [atLevel_le (Nat.le_succ i), atLevel_le (Nat.le_succ i) x, he]
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    S dec nonempty (closed 0).isCompact closed
  exact ⟨y, (mem_iInter.mp hy 0).1, coord_ext (fun i => (mem_iInter.mp hy i).2)⟩

/-- A compact subset projecting onto every level contains all points of the dense ray. -/
theorem eq_univ_of_full {K : Set core} (hK : IsCompact K)
    (h : ∀ i, Icc 0 (width i) ⊆ atLevel i '' K) : K = univ := by
  have sub : range tailPt ⊆ K := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨y, hy, he⟩ := exists_matching hK (x := tailPt t) (fun i => h i (atLevel_mem i _))
    have he' : baseProj wm y.val = ray t := he.trans (base_tailLift t)
    exact (show y = tailPt t from Subtype.ext (eq_tailLift (core_central y) he')) ▸ hy
  exact eq_univ_of_forall fun x => closure_minimal sub hK.isClosed (denseRange_tailPt x)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
