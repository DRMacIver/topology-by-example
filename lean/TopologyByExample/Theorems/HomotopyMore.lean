/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Helly
import all TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Theorems.GenericPoints
import Mathlib.Tactic.TypeStar

/-!
# Contractions in examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem shortcut (g : I → X) (h : ∀ x : X,
    Continuous (fun t : I ↦ if t = 0 then x else g t)) : ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨g 1, ⟨{
    toFun := fun p ↦ if p.1 = 0 then p.2 else g p.1
    map_zero_left := by simp only [↓reduceIte, ContinuousMap.id_apply, implies_true]
    map_one_left := by simp only [one_ne_zero, ↓reduceIte, ContinuousMap.const_apply, implies_true]
    continuous_toFun := ?_ }⟩⟩
  refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun ⟨t,x⟩ hx ↦ ?_
  change (if t = 0 then x else g t) ∈ U at hx
  have hw := ((ho.preimage (h x)).preimage (continuous_fst (Y := X))).mem_nhds
    (x := (t, x)) hx
  by_cases he : t = 0
  · rw [ite_eq_left he] at hx
    filter_upwards [hw, (ho.preimage continuous_snd).mem_nhds (x := (t, x)) hx] with p hp hq
    change (if p.1 = 0 then x else g p.1) ∈ U at hp
    change (if p.1 = 0 then p.2 else g p.1) ∈ U
    split
    · exact hq
    · rename_i hn
      rwa [ite_eq_right hn] at hp
  · filter_upwards [hw, (isClosed_singleton.isOpen_compl.preimage continuous_fst).mem_nhds
      (x := (t, x)) he] with p hp hq
    change (if p.1 = 0 then x else g p.1) ∈ U at hp
    change (if p.1 = 0 then p.2 else g p.1) ∈ U
    change p.1 ≠ 0 at hq
    rw [ite_eq_right hq] at hp ⊢; assumption

open Cardinal in
/-- Use a common injective path after time zero. -/
theorem cofinite {A : Type*} (ha : 𝔠 ≤ #A) : ContractibleSpace (_root_.CofiniteTopology A) := by
  obtain ⟨e⟩ : Nonempty (I ↪ A) := by
    rw [← lift_mk_le', mk_unitInterval, lift_continuum, lift_uzero]
    exact ha
  let g := _root_.CofiniteTopology.of ∘ e
  apply shortcut g
  intro x
  refine CofiniteTopology.continuous_of_isClosed_preimage_singleton fun y ↦ ?_
  have hi : Injective g := _root_.CofiniteTopology.of.injective.comp e.injective
  apply Set.Finite.isClosed
  refine ((finite_singleton (0 : I)).union ((subsingleton_singleton (a := y)).preimage
    hi).finite).subset fun t ht ↦ ?_
  by_cases h : t = 0
  · exact .inl h
  exact .inr (by simpa only [mem_preimage, ite_eq_right h] using ht)

open CompactComplement in
/-- A path escaping to infinity tends to every point. -/
theorem compactComplement : ContractibleSpace CompactComplement := by
  apply shortcut (fun t ↦ ofReal (t.val)⁻¹)
  intro x
  apply continuous_iff_continuousAt.mpr
  intro t
  by_cases h : t = 0
  · subst t
    rw [ContinuousAt, ite_eq_left rfl]
    have ht : Tendsto (fun t : I ↦ ofReal (t.val)⁻¹) (𝓝[≠] 0) (𝓝 x) := by
      apply tendsto_nhds_of_tendsto_cocompact
      refine (tendsto_inv_nhdsGT_zero.comp ?_).mono_right atTop_le_cocompact
      exact tendsto_nhdsWithin_iff.mpr ⟨continuous_subtypeVal.continuousWithinAt,
        eventually_mem_nhdsWithin.mono fun y hy ↦
          lt_of_le_of_ne y.property.1 (fun he ↦ hy (Subtype.ext he.symm))⟩
    intro s hs
    rw [mem_map]
    filter_upwards [eventually_nhdsWithin_iff.mp (ht.eventually hs)] with y hy
    change (if y = 0 then x else ofReal (y.val)⁻¹) ∈ s
    split
    · exact mem_of_mem_nhds hs
    · exact hy (by assumption)
  · refine ContinuousAt.congr (continuous_ofReal.continuousAt.comp
      (continuous_subtypeVal.continuousAt.inv₀ (show t.val ≠ 0 from
        fun he ↦ h (Subtype.ext he)))) ?_
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds h] with y hy
    simp only [comp_apply, Pi.inv_apply, show y ≠ 0 from hy, ↓reduceIte]

open InterlockingInterval in
/-- An initial segment lies in every nonempty open set. -/
theorem interlocking : ContractibleSpace InterlockingInterval := by
  let g (t : I) := if h : t = 0 then mk (1/2) 0 (by norm_num) (by norm_num) else
    mk (t.val / 2) 0 (by
      have : 0 < t.val := lt_of_le_of_ne t.property.1 fun he ↦ h (Subtype.ext he.symm)
      simpa using half_pos this) (by simp only [Nat.cast_zero]; linarith [t.property.2])
  apply shortcut g
  intro x
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨n, hn, rfl⟩
  have ht : IsOpen {t : I | t.val / 2 < (n : ℝ)⁻¹} :=
    isOpen_lt (continuous_subtypeVal.div_const _) continuous_const
  have he (t : I) (h : t ≠ 0) : g t ∈ S n ↔ t.val / 2 < (n : ℝ)⁻¹ := by
    simp only [g, dite_eq_right h]
    exact or_iff_left (fun h ↦ by
      have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have : (n : ℝ) < t.val / 2 := h.1
      linarith [t.property.2])
  by_cases hx : x ∈ S n
  · convert ht using 1
    ext t
    by_cases h : t = 0
    · subst t
      simp only [mem_preimage, ↓reduceIte, hx, mem_ofPred_eq, Icc.coe_zero, zero_div, inv_pos,
          Nat.cast_pos, hn]
    simpa only [mem_preimage, mem_ofPred_eq, ite_eq_right h] using he t h
  · convert ht.inter (isClosed_singleton (x := (0 : I))).isOpen_compl using 1
    ext t
    by_cases h : t = 0
    · simp only [h, mem_preimage, ↓reduceIte, hx, mem_inter_iff, mem_ofPred_eq, Icc.coe_zero,
        zero_div, inv_pos, Nat.cast_pos, mem_compl_iff, mem_singleton_iff, not_true_eq_false,
        and_false]
    simp only [mem_preimage, h, ↓reduceIte, he t h, mem_inter_iff, mem_ofPred_eq, mem_compl_iff,
        mem_singleton_iff, not_false_eq_true, and_true]

/-- Specialization pointwise gives a homotopy. -/
theorem jump {f g : C(X, Y)} (h : ∀ x, f x ⤳ g x) : f.Homotopic g := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hc.continuous_piecewise_of_specializes (g.continuous.comp continuous_snd)
      (f.continuous.comp continuous_snd) fun z ↦ h z.2
    map_zero_left := fun x ↦ by simp only [piecewise, mem_preimage, mem_singleton_iff, zero_ne_one,
        ↓reduceIte, comp_apply, S]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩

open DivisorTopology in
/-- Doubling is a common multiple of the argument and two. -/
theorem divisor : ContractibleSpace DivisorTopology := by
  let f : C(DivisorTopology, DivisorTopology) :=
    ⟨fun x ↦ ⟨2*x.val, by have := x.two_le; omega⟩, continuous_def.mpr fun U ho ↦
      isOpen_iff.mpr fun a b hab hb ↦ isOpen_iff.mp ho _ _ (Nat.mul_dvd_mul_left _ hab) hb⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨two,
    ContinuousMap.Homotopic.trans (g := f) (jump ?_) (jump ?_).symm⟩
  · exact fun x ↦ specializes_iff_forall_open.mpr fun U ho hu ↦
      isOpen_iff.mp ho _ _ (dvd_mul_left _ _) hu
  · exact fun x ↦ specializes_iff_forall_open.mpr fun U ho hu ↦
      isOpen_iff.mp ho _ _ (dvd_mul_right _ _) hu

/-- Contract pointwise in every coordinate. -/
theorem cube : ContractibleSpace ContinuumCube := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨fun _ ↦ 0, ⟨{
    toFun := fun p i ↦ unitInterval.symm p.1 * p.2 i
    continuous_toFun := continuous_pi fun i ↦ (unitInterval.continuous_symm.comp
      continuous_fst).mul ((continuous_apply i).comp continuous_snd)
    map_zero_left := by simp only [unitInterval.symm_zero, one_mul, ContinuousMap.id_apply,
        implies_true]
    map_one_left := by simp }⟩⟩

/-- Monotone functions form a convex set in the pointwise topology. -/
theorem helly : ContractibleSpace Helly.Space :=
  Helly.embedding_realMap.toHomeomorph.contractibleSpace_iff.mpr
    (Helly.convex_range.contractibleSpace (range_nonempty _))

open WithOrigins in
/-- On either sheet contract towards zero. -/
theorem telophase : ContractibleSpace Telophase := by
  choose a i he using (fun q : Telophase ↦ exists_mk q)
  let F (p : I × Telophase) : Telophase := mk (unitInterval.symm p.1 * a p.2) (i p.2)
  have hf (t x : I) (j : Bool) :
      F (t, chart j x) = mk (unitInterval.symm t * x) j := by
    obtain ⟨h, h'⟩ := mk_eq_mk_iff.mp (he (mk x j))
    unfold F
    rw [chart_apply, h]
    exact mk_eq_mk_iff.mpr ⟨rfl, fun e ↦ h' (h.trans (le_antisymm unitInterval.le_one'
      (e ▸ unitInterval.mul_le_right)))⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨mk 0 false, ⟨{
    toFun := F
    map_zero_left := ?_
    map_one_left := ?_
    continuous_toFun := ?_ }⟩⟩
  · apply continuous_def.mpr
    intro U ho
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨t, q⟩ h
    obtain ⟨x, j, rfl⟩ := exists_mk q
    let e := Prod.map (id : I → I) (chart j : I → Telophase)
    have he : IsOpenMap e := IsOpenMap.id.prodMap (isOpenMap_chart _)
    have hc : Continuous (F ∘ e) := by
      have hh : F ∘ e = fun p : I × I ↦ chart j (unitInterval.symm p.1 * p.2) :=
        funext fun _ ↦ hf _ _ _
      rw [hh]
      exact (continuous_chart j).comp
        ((unitInterval.continuous_symm.comp continuous_fst).mul continuous_snd)
    exact mem_of_superset ((he _ (ho.preimage hc)).mem_nhds ⟨(t,x), h, rfl⟩)
      (image_preimage_subset e (F ⁻¹' U))
  · intro x
    simpa [F] using he x
  · intro x
    simp only [F, unitInterval.symm_one, zero_mul]
    exact mk_eq_mk_of_ne zero_ne_one _ _

open RadialInterval in
/-- The contraction is continuous on each parametrized line, as a map into
the space of paths. -/
theorem radialInterval : ContractibleSpace RadialInterval := by
  let F (x : RadialInterval) (t : I) := lineMap (toRI.symm x) (unitInterval.symm t)
  have hf (x) : Continuous (F x) := by
    by_cases h : toRI.symm x = 0
    · simpa [F, lineMap, h] using (continuous_const (X := I) (y := toRI 0))
    exact (continuous_lineMap h).comp
      (continuous_subtypeVal.comp unitInterval.continuous_symm)
  let G (x) : C(I, RadialInterval) := ⟨F x, hf x⟩
  have hg : Continuous G := by
    refine continuous_of_lineMap fun u hu ↦ ContinuousMap.continuous_of_continuous_uncurry _ ?_
    have he : uncurry (fun x t ↦ G (lineMap u x) t) =
        fun p : ℝ × I ↦ lineMap u ((unitInterval.symm p.2).val * p.1) := by
      ext p
      simp only [uncurry, lineMap, unitInterval.coe_symm_eq, Complex.ofReal_sub,
          Complex.ofReal_one, Equiv.symm_apply_apply, ContinuousMap.coe_mk, Complex.ofReal_mul,
          mul_assoc, G, F]
    simp only [comp_apply, he]
    exact (continuous_lineMap hu).comp (((continuous_subtypeVal.comp
      unitInterval.continuous_symm).comp continuous_snd).mul continuous_fst)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨toRI 0, ⟨{
    toFun := fun p ↦ G p.2 p.1
    continuous_toFun := (ContinuousMap.continuous_uncurry_of_continuous
      (⟨G, hg⟩ : C(RadialInterval, C(I, RadialInterval)))).comp continuous_swap
    map_zero_left := fun x ↦ by simp only [lineMap, unitInterval.coe_symm_eq, Complex.ofReal_sub,
        Complex.ofReal_one, ContinuousMap.coe_mk, Icc.coe_zero, Complex.ofReal_zero, sub_zero,
        one_mul, Equiv.apply_symm_apply, ContinuousMap.id_apply, G, F]
    map_one_left := fun x ↦ by simp [G, F, lineMap] }⟩⟩

open RadialMetric in
/-- Off zero, nearby points are on the same line. At zero all directions
have the same distance formula. -/
theorem radialMetric : ContractibleSpace RadialMetric := by
  let F (p : I × RadialMetric) := ((unitInterval.symm p.1).val : ℂ) * toRad.symm p.2
  have hf : Continuous F := by
    unfold F
    exact (((continuous_subtypeVal.comp unitInterval.continuous_symm).comp
      continuous_fst).ofReal).mul (continuous_symm_toRad.comp continuous_snd)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨toRad 0, ⟨{
    toFun := fun p ↦ toRad (F p)
    map_zero_left := fun x ↦ by simp only [unitInterval.coe_symm_eq, Complex.ofReal_sub,
        Complex.ofReal_one, Icc.coe_zero, Complex.ofReal_zero, sub_zero, one_mul,
        Equiv.apply_symm_apply, ContinuousMap.id_apply, F]
    map_one_left := fun x ↦ by simp only [unitInterval.coe_symm_eq, Complex.ofReal_sub,
        Complex.ofReal_one, Icc.coe_one, sub_self, zero_mul, ContinuousMap.const_apply, F]
    continuous_toFun := ?_ }⟩⟩
  apply continuous_iff_continuousAt.mpr
  intro p
  have hc : ∀ᶠ q in 𝓝 p, Coll (toRad.symm q.2) (toRad.symm p.2) := by
    by_cases h : toRad.symm p.2 = 0
    · exact Eventually.of_forall fun q ↦ by rw [h]; apply coll_zero_right
    filter_upwards [continuous_snd.continuousAt (x := p)
      (Metric.ball_mem_nhds p.2 (norm_pos_iff.mpr h))] with q hq
    by_contra he
    change rdist (toRad.symm q.2) (toRad.symm p.2) < _ at hq
    rw [rdist_of_not_coll he] at hq
    exact hq.not_ge (le_add_of_nonneg_left (norm_nonneg _))
  apply tendsto_iff_dist_tendsto_zero.mpr
  refine (tendsto_iff_dist_tendsto_zero.mp (hf.tendsto p)).congr' ?_
  filter_upwards [hc] with q hq
  have he : Coll (F q) (F p) := by
    simp only [F, Coll, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero, add_zero]
    unfold Coll at hq
    linear_combination ((unitInterval.symm q.1).val * (unitInterval.symm p.1).val) * hq
  rw [dist_eq, rdist_of_coll he, dist_eq_norm]

open Niemytzki in
/-- First lift vertically into the ordinary upper half-plane. -/
theorem niemytzki : ContractibleSpace Niemytzki := by
  let F (p : I × Niemytzki) := (p.2.toPlane.1, p.2.toPlane.2 + p.1.val)
  have hf : Continuous F := ((continuous_toPlane.comp continuous_snd).fst).prodMk
    ((continuous_toPlane.comp continuous_snd).snd.add (continuous_subtypeVal.comp continuous_fst))
  have hc : Continuous (ofPlane ∘ F) := by
    apply continuous_iff_continuousAt.mpr
    intro p
    by_cases h : 0 < (F p).2
    · exact (continuousAt_ofPlane h).comp (hf.continuousAt)
    have h1 : p.1 = 0 := Subtype.ext (by
      change ¬0 < p.2.toPlane.2 + p.1.val at h
      change p.1.val = 0
      exact le_antisymm (by linarith [p.2.snd_nonneg]) p.1.property.1)
    have h2 : p.2.toPlane.2 = 0 := by
      change ¬0 < p.2.toPlane.2 + p.1.val at h
      linarith [p.2.snd_nonneg, p.1.property.1]
    obtain ⟨t, q⟩ := p
    change t = 0 at h1
    subst t
    obtain ⟨x, rfl⟩ : ∃ x, q = axisPt x := ⟨_, eq_axisPt h2⟩
    have he : (ofPlane ∘ F) (0, axisPt x) = axisPt x := by
      simp only [axisPt, comp_apply, Icc.coe_zero, add_zero, Prod.mk.eta, ofPlane_toPlane, F]
    rw [ContinuousAt, he]
    refine (hasBasis_nhds_axisPt x).tendsto_right_iff.mpr fun r hr ↦ ?_
    have hδ := (hasBasis_nhds_axisPt x).mem_of_mem (show 0 < r/4 by positivity)
    filter_upwards [(continuous_subtypeVal.comp continuous_fst).continuousAt
      (x := ((0 : I), axisPt x)) (gt_mem_nhds (show (0 : ℝ) < r/4 by positivity)),
      continuous_snd.continuousAt hδ] with p ht hp
    change p.1.val < r/4 at ht
    change p.2 ∈ insert (axisPt x) (disc x (r/4)) at hp
    change ofPlane (F p) ∈ _
    have ht' := p.1.property.1
    rcases hp with hp | hp
    · rw [show F p = (x, p.1.val) by simp [F, hp]]
      rcases ht'.eq_or_lt with ht' | ht'
      · left
        rw [← ht']
        rfl
      exact .inr (ofPlane_mem_disc ht' (by linarith))
    right
    apply (ofPlane_mem_disc_iff (show 0 ≤ (F p).2 from add_nonneg p.2.snd_nonneg ht')).mpr
    change (p.2.toPlane.1 - x)^2 + p.2.toPlane.2^2 < 2*(r/4)*p.2.toPlane.2 at hp
    change (p.2.toPlane.1 - x)^2 + (p.2.toPlane.2 + p.1.val)^2 < 2*r*(p.2.toPlane.2 + p.1.val)
    have hy : p.2.toPlane.2 < r/2 := by nlinarith [sq_nonneg (p.2.toPlane.1-x)]
    nlinarith [p.2.snd_nonneg]
  let G : C(Niemytzki, Niemytzki) :=
    ⟨fun x ↦ ofPlane (F (1,x)), hc.comp (continuous_const.prodMk continuous_id)⟩
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨ofPlane (0,1),
    ContinuousMap.Homotopic.trans (g := G) ⟨{
      toFun := ofPlane ∘ F
      continuous_toFun := hc
      map_zero_left := fun x ↦ by simp only [comp_apply, Icc.coe_zero, add_zero, Prod.mk.eta,
          ofPlane_toPlane, ContinuousMap.id_apply, F]
      map_one_left := fun _ ↦ rfl }⟩ ⟨{
      toFun := fun p ↦ ofPlane ((unitInterval.symm p.1).val * p.2.toPlane.1,
        (unitInterval.symm p.1).val * p.2.toPlane.2 + 1)
      continuous_toFun := ?_
      map_zero_left := fun x ↦ by simp only [unitInterval.symm_zero, Icc.coe_one, one_mul,
          ContinuousMap.coe_mk, G, F]
      map_one_left := fun x ↦ by simp }⟩⟩
  let k : I × Niemytzki → ℝ := fun p ↦ (unitInterval.symm p.1).val
  have hk : Continuous k := continuous_subtypeVal.comp (unitInterval.continuous_symm.comp
    continuous_fst)
  apply continuous_iff_continuousAt.mpr
  intro p
  exact (continuousAt_ofPlane (q := (k p * p.2.toPlane.1, k p * p.2.toPlane.2 + 1))
    (by exact add_pos_of_nonneg_of_pos (mul_nonneg (unitInterval.symm p.1).property.1
      p.2.snd_nonneg) one_pos)).comp (f := fun q : I × Niemytzki ↦
      (k q * q.2.toPlane.1, k q * q.2.toPlane.2 + 1)) (x := p)
    (((hk.mul (continuous_toPlane.comp continuous_snd).fst).prodMk
      ((hk.mul (continuous_toPlane.comp continuous_snd).snd).add continuous_const)).continuousAt)

private noncomputable def zig (r : ℝ) : KhalimskyLine := ⟨⌊r⌋ + ⌈r⌉⟩

private theorem zig_le (x : ℝ) : ∀ᶠ y in 𝓝 x, zig x ≤ zig y := by
  filter_upwards [lt_mem_nhds (show (⌈x⌉ : ℝ) - 1 < x by linarith [Int.ceil_lt_add_one x]),
    gt_mem_nhds (Int.lt_floor_add_one x)] with y hy hy'
  have h1 : ⌈x⌉ - 1 ≤ ⌊y⌋ := Int.le_floor.mpr (by push_cast; exact le_of_lt hy)
  have h2 : ⌈y⌉ ≤ ⌊x⌋ + 1 := Int.ceil_le.mpr (by push_cast; exact le_of_lt hy')
  have h3 : ⌊y⌋ ≤ ⌈y⌉ := Int.floor_le_ceil _
  have h4 : ⌊x⌋ ≤ ⌈x⌉ := Int.floor_le_ceil _
  have h5 : ⌊y⌋ = ⌈y⌉ → ⌈x⌉ ≤ ⌊y⌋ ∧ ⌈y⌉ ≤ ⌊x⌋ := by
    intro h
    have he : y = (⌊y⌋ : ℝ) := le_antisymm (h ▸ Int.le_ceil y) (Int.floor_le y)
    rw [← h]
    change (⌈x⌉ : ℝ) - 1 < y at hy
    change y < (⌊x⌋ : ℝ) + 1 at hy'
    constructor
    · by_contra! ha'
      have : (⌊y⌋ : ℝ) + 1 ≤ ⌈x⌉ := by exact_mod_cast Int.add_one_le_of_lt ha'
      linarith
    · by_contra! ha'
      have : (⌊x⌋ : ℝ) + 1 ≤ ⌊y⌋ := by exact_mod_cast Int.add_one_le_of_lt ha'
      linarith
  have h6 : ⌈y⌉ ≤ ⌊y⌋ + 1 := Int.ceil_le.mpr (by
    push_cast; exact (Int.lt_floor_add_one y).le)
  simp only [KhalimskyLine.le_def, zig]
  by_cases h : ⌊y⌋ = ⌈y⌉
  · obtain ⟨_, _⟩ := h5 h
    omega
  omega

private def clip (x y : KhalimskyLine) : KhalimskyLine :=
  ⟨max (-y.toInt) (min y.toInt x.toInt)⟩

private theorem clip_le {a b c d : KhalimskyLine} (h : a ≤ b) (k : c ≤ d) :
    clip a c ≤ clip b d := by
  simp only [KhalimskyLine.le_def, clip] at *
  omega

/-- Clamp the integers to a shrinking symmetric interval, changing
its radius by one at each step. -/
theorem khalimsky : ContractibleSpace KhalimskyLine := by
  let r (t : I) := t.val⁻¹ - 1
  let F (p : I × KhalimskyLine) :=
    if p.1 = 0 then p.2 else clip p.2 (zig (r p.1))
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨0⟩, ⟨{
    toFun := F
    map_zero_left := by simp only [↓reduceIte, ContinuousMap.id_apply, implies_true, F]
    map_one_left := fun x ↦ by
      apply KhalimskyLine.toInt_injective
      simp only [clip, zig, Int.floor_sub_one, Int.ceil_sub_one, neg_add_rev, neg_sub, one_ne_zero,
          ↓reduceIte, Icc.coe_one, inv_one, Int.ceil_one, sub_self, Int.floor_one, add_zero,
          inf_le_left, sup_of_le_left, ContinuousMap.const_apply, F, r]
    continuous_toFun := ?_ }⟩⟩
  apply continuous_iff_continuousAt.mpr
  intro p
  rw [ContinuousAt, Topology.IsUpperSet.nhds_eq_principal_Ici (F p), tendsto_principal]
  have ha : ∀ᶠ q in 𝓝 p, p.2 ≤ q.2 :=
    continuous_snd.continuousAt (KhalimskyLine.isOpen_Ici _ |>.mem_nhds self_mem_Ici)
  by_cases h : p.1 = 0
  · have ht : Tendsto (fun t : I ↦ t.val⁻¹) (𝓝[≠] 0) atTop := by
      refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr
        ⟨continuous_subtypeVal.continuousWithinAt, ?_⟩)
      exact eventually_mem_nhdsWithin.mono fun y hy ↦
        lt_of_le_of_ne y.property.1 (fun he ↦ hy (Subtype.ext he.symm))
    have he := eventually_nhdsWithin_iff.mp (ht.eventually
      (eventually_ge_atTop (((|p.2.toInt| : ℤ) : ℝ) + 1)))
    rw [← h] at he
    filter_upwards [ha, continuous_fst.continuousAt.eventually he] with q hq hq'
    simp only [F, h, ite_true, mem_Ici]
    split
    · exact hq
    · rename_i hn
      have hk : |p.2.toInt| ≤ ⌊r q.1⌋ := Int.le_floor.mpr
        (le_sub_iff_add_le.mpr (hq' (by simpa only [h, mem_compl_iff, mem_singleton_iff] using hn)))
      have hz : clip p.2 (zig (r q.1)) = p.2 := by
        apply KhalimskyLine.toInt_injective
        simp only [clip, zig]
        have := Int.floor_le_ceil (r q.1)
        have := le_abs_self p.2.toInt
        have := neg_le_abs p.2.toInt
        omega
      exact hz ▸ clip_le hq (le_refl (zig (r q.1)))
  · have ht : ContinuousAt r p.1 := (continuous_subtypeVal.continuousAt.inv₀
      (show p.1.val ≠ 0 from fun e ↦ h (Subtype.ext e))).sub continuousAt_const
    filter_upwards [ha, continuous_fst.continuousAt.eventually (ht.eventually (zig_le _)),
      (isClosed_singleton.isOpen_compl.preimage continuous_fst).mem_nhds (x := p) h]
      with q hq hq' he
    simp only [F, ite_eq_right h, ite_eq_right (show q.1 ≠ 0 from he), mem_Ici]
    exact clip_le hq hq'

end TopologyByExample.HomotopyMore
