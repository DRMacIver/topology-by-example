/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn

public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CutPoints
public import Mathlib.Analysis.Normed.Module.Connected
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.PiCharts

/-!
# Dimension, cut points and homogeneity of locally Euclidean spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels

open Metric Filter

private abbrev Sphere (n : ℕ) := Metric.sphere (0 : Fin (n + 1) → ℝ) 1
private abbrev Punctured (n : ℕ) :=
  {v : Metric.ball (0 : Fin (n + 1) → ℝ) 1 // v.val ≠ 0}

private theorem dimRetract {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n)
    (f : C(Sphere m, Punctured n)) (g : C(Punctured n, Sphere m))
    (he : g.comp f = ContinuousMap.id _) : m = n := by
  by_contra h
  have := singularHomology_euclSphere_subsingleton ℤ n hn m (by omega) h
  let d := (homotopyEquivSingularHomologyEquiv ℤ
    (CWComplexes.puncturedBallHomotopyEquivSphere n) m).trans
      (Homeomorph.singularHomologyEquiv ℤ (CWComplexes.piSphereHomeomorphEuclSphere n) m)
  have : Subsingleton (SingularHomology ℤ (Punctured n) m) := d.toEquiv.subsingleton
  have hs : Subsingleton (SingularHomology ℤ (Sphere m) m) := by
    constructor
    intro x y
    have hfg := congrArg (fun z ↦ singularHomologyMap ℤ g m z)
      (Subsingleton.elim (singularHomologyMap ℤ f m x) (singularHomologyMap ℤ f m y))
    have eq := singularHomologyMap_comp ℤ g f m
    rw [he, singularHomologyMap_id] at eq
    have heq (z : SingularHomology ℤ (Sphere m) m) :
        singularHomologyMap ℤ g m (singularHomologyMap ℤ f m z) = z :=
      congrArg (fun w ↦ w z) eq.symm
    rwa [heq, heq] at hfg
  let e := (Homeomorph.singularHomologyEquiv ℤ (CWComplexes.piSphereHomeomorphEuclSphere m) m
    ).trans (singularHomologyEuclSphereTopEquiv ℤ m hm)
  exact zero_ne_one (e.symm.injective (hs.elim (e.symm 0) (e.symm 1)))

private theorem overlap {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n)
    (e : OpenPartialHomeomorph (Fin (m + 1) → ℝ) (Fin (n + 1) → ℝ))
    {x : Fin (m + 1) → ℝ} (hx : x ∈ e.source) : m = n := by
  obtain ⟨r, hr, hrt⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source hx))
  obtain ⟨s, hs, hss⟩ := Metric.mem_nhds_iff.mp (inter_mem (e.open_source.mem_nhds hx)
    (e.continuousAt hx (ball_mem_nhds (e x) hr)))
  let a := s / 2
  have ha : 0 < a := half_pos hs
  let u (z : Sphere m) := a • z.val + x
  have hu (z : Sphere m) : u z ∈ e.source ∩ e ⁻¹' ball (e x) r := by
    apply hss
    rw [mem_ball, dist_eq_norm, show u z = _ from rfl, add_sub_cancel_right, norm_smul,
      Real.norm_of_nonneg ha.le, mem_sphere_zero_iff_norm.mp z.property, mul_one]
    exact half_lt_self hs
  let v (z : Sphere m) := r⁻¹ • (e (u z) - e x)
  have hv (z : Sphere m) : v z ∈ ball 0 1 := by
    rw [mem_ball, dist_zero_right, show v z = _ from rfl, norm_smul, norm_inv,
      Real.norm_of_nonneg hr.le, inv_mul_lt_iff₀ hr, mul_one, ← dist_eq_norm]
    exact (hu z).2
  have hv0 (z : Sphere m) : v z ≠ 0 := by
    apply smul_ne_zero (inv_ne_zero hr.ne')
    intro h
    have hz := e.injOn (hu z).1 hx (sub_eq_zero.mp h)
    have hz' : a • z.val = 0 := add_right_cancel (hz.trans (zero_add x).symm)
    exact (smul_ne_zero ha.ne' (norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp z.property).trans_ne one_ne_zero))) hz'
  let w (y : Punctured n) := r • y.val.val + e x
  have hw (y : Punctured n) : w y ∈ e.target := by
    apply hrt
    rw [mem_ball, dist_eq_norm, show w y = _ from rfl, add_sub_cancel_right, norm_smul,
      Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr (mem_ball_zero_iff.mp y.val.property)
  let d (y : Punctured n) := e.symm (w y) - x
  have hd (y : Punctured n) : ‖d y‖ ≠ 0 := by
    apply norm_ne_zero_iff.mpr
    intro h
    have he : w y = e x := (e.right_inv (hw y)).symm.trans (congrArg e (sub_eq_zero.mp h))
    exact (smul_ne_zero hr.ne' y.property) (add_right_cancel (he.trans (zero_add (e x)).symm))
  have hg (y : Punctured n) : ‖d y‖⁻¹ • d y ∈ Sphere m := by
    rw [Sphere, mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (hd y)]
  let f : C(Sphere m, Punctured n) := ⟨fun z ↦ ⟨⟨v z, hv z⟩, hv0 z⟩, by
    have hc : Continuous u := by unfold u; fun_prop
    have he := e.continuousOn.comp_continuous hc (fun z ↦ (hu z).1)
    have hv' : Continuous v := by
      change Continuous fun z ↦ r⁻¹ • ((e ∘ u) z - e x)
      exact (continuous_const (y := r⁻¹)).smul (he.sub (continuous_const (y := e x)))
    exact (hv'.subtype_mk _).subtype_mk _⟩
  have hw' : Continuous w := by unfold w; fun_prop
  have hdc : Continuous d := (e.symm.continuousOn.comp_continuous hw' hw).sub continuous_const
  let g : C(Punctured n, Sphere m) := ⟨fun y ↦ ⟨_, hg y⟩,
    ((hdc.norm.inv₀ hd).smul hdc).subtype_mk _⟩
  apply dimRetract hm hn f g
  apply ContinuousMap.ext
  intro z
  apply Subtype.ext
  change ‖d (f z)‖⁻¹ • d (f z) = z.val
  have hwf : w (f z) = e (u z) := by
    change r • r⁻¹ • (e (u z) - e x) + e x = e (u z)
    rw [smul_inv_smul₀ hr.ne', sub_add_cancel]
  have he : d (f z) = a • z.val := by
    unfold d
    rw [hwf, e.left_inv (hu z).1]
    exact add_sub_cancel_right _ _
  rw [he, norm_smul, Real.norm_of_nonneg ha.le, mem_sphere_zero_iff_norm.mp z.property,
    mul_one, inv_smul_smul₀ ha.ne']

variable {X : Type*} [TopologicalSpace X]

private theorem euclideanUnique {m n : ℕ} {x : X}
    (hm : At x (Fin m → ℝ)) (hn : At x (Fin n → ℝ)) : m = n := by
  let base := self (0 : Fin 2 → ℝ)
  obtain ⟨f, hf⟩ := (hm.prod base).change (Fin.appendHomeomorph m 2)
  obtain ⟨g, hg⟩ := (hn.prod base).change (Fin.appendHomeomorph n 2)
  have hx : f (x, 0) ∈ (f.symm.trans g).source := by
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨f.map_source hf, by simpa only [mem_preimage, f.left_inv hf] using hg⟩
  exact Nat.succ.inj (overlap (m := m + 1) (n := n + 1) (by omega) (by omega) _ hx)

private theorem interiorMeet {m n : ℕ} {x : X}
    (hm : ModelAt true x m) (hn : ModelAt true x n) :
    ∃ y : X, ModelAt true y m ∧ At y (Fin n → ℝ) := by
  have aux : ∃ U ∈ 𝓝 x, ∀ y ∈ U, ModelAt true y m := by
    cases m with
    | zero =>
      obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hm)
      exact ⟨e.source, e.open_source.mem_nhds he, fun _ h ↦ ⟨e, h⟩⟩
    | succ k =>
      obtain ⟨e, he⟩ := (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hm)
      exact ⟨e.source, e.open_source.mem_nhds he, fun _ h ↦ ⟨e, h⟩⟩
  obtain ⟨U, hu, hs⟩ := aux
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have h : ModelAt true (⟨x, hx⟩ : V) n := by
    cases n with
    | zero => exact At.pull ho.isOpenEmbedding_subtypeVal hn
    | succ n => exact At.pull ho.isOpenEmbedding_subtypeVal hn
  obtain ⟨y, hy⟩ := exists_interior_chart h
  exact ⟨y.val, hs _ (hv y.property), hy.push ho.isOpenEmbedding_subtypeVal⟩

private theorem halfUnique {m n : ℕ} {x : X}
    (hm : ModelAt true x m) (hn : ModelAt true x n) : m = n := by
  obtain ⟨y, hy, e, he⟩ := interiorMeet hm hn
  have h : ModelAt true (⟨y, he⟩ : e.source) m := by
    cases m with
    | zero => exact At.pull e.open_source.isOpenEmbedding_subtypeVal hy
    | succ m => exact At.pull e.open_source.isOpenEmbedding_subtypeVal hy
  obtain ⟨z, hz⟩ := exists_interior_chart h
  exact euclideanUnique (hz.push e.open_source.isOpenEmbedding_subtypeVal) ⟨e, z.property⟩

private theorem commonDimension {b : Bool} (h : Variable b X) [PreconnectedSpace X] :
    Fixed b X := by
  have localChart (n : ℕ) : IsOpen {x : X | ModelAt b x n} := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    change ModelAt b x n at hx
    cases b with
    | false =>
      obtain ⟨e, he⟩ := (show At x (Fin n → ℝ) from hx)
      exact mem_of_superset (e.open_source.mem_nhds he) fun _ h ↦ ⟨e, h⟩
    | true =>
      cases n with
      | zero =>
        obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hx)
        exact mem_of_superset (e.open_source.mem_nhds he) fun _ h ↦ ⟨e, h⟩
      | succ k =>
        obtain ⟨e, he⟩ := (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hx)
        exact mem_of_superset (e.open_source.mem_nhds he) fun _ h ↦ ⟨e, h⟩
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨0, fun x ↦ isEmptyElim x⟩
  | inr he =>
    obtain ⟨x⟩ := he
    obtain ⟨n, hn⟩ := h.out x
    let S := {y : X | ModelAt b y n}
    have hc : IsClosed S := by
      refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
      obtain ⟨m, hm⟩ := h.out y
      refine mem_of_superset ((localChart m).mem_nhds hm) fun z hz hz' ↦ hy ?_
      have eq : m = n := by
        cases b with
        | false => exact euclideanUnique hz hz'
        | true => exact halfUnique hz hz'
      exact show ModelAt b y n from eq ▸ hm
    have heq := IsClopen.eq_univ ⟨hc, localChart n⟩ ⟨x, hn⟩
    exact ⟨n, fun y ↦ show y ∈ S from heq.symm ▸ mem_univ _⟩

/-- Dimension is locally constant on spaces with Euclidean charts. -/
theorem fixedConnected (h : Variable false X) [PreconnectedSpace X] : Fixed false X :=
  commonDimension h

/-- Overlapping half-space charts have overlapping Euclidean interiors. -/
theorem fixedConnectedBoundary (h : Variable true X) [PreconnectedSpace X] : Fixed true X :=
  commonDimension h

private theorem punctured [PreconnectedSpace X] [T1Space X] {p : X} {W : Set X}
    (hw : IsOpen W) (hp : p ∈ W) (hc : IsPreconnected (W \ {p})) :
    IsPreconnected ({p}ᶜ : Set X) := by
  intro U V hu hv hcov hU hV
  by_contra hn
  have meets (A B : Set X) (ha : IsOpen A) (hb : IsOpen B)
      (h : ({p}ᶜ : Set X) ⊆ A ∪ B) (ha' : ({p}ᶜ ∩ A).Nonempty)
      (hd : ¬({p}ᶜ ∩ (A ∩ B)).Nonempty) : ((W \ {p}) ∩ A).Nonempty := by
    obtain ⟨z, hz⟩ := ha'
    obtain ⟨w, _, ⟨hw1, hw2⟩, hw3⟩ := isPreconnected_univ ({p}ᶜ ∩ A) (B ∪ W)
      (isClosed_singleton.isOpen_compl.inter ha) (hb.union hw) (by grind)
      ⟨z, mem_univ _, hz⟩ ⟨p, mem_univ _, .inr hp⟩
    exact ⟨w, ⟨hw3.resolve_left (fun hh ↦ hd ⟨w, hw1, hw2, hh⟩), hw1⟩, hw2⟩
  obtain ⟨x, hx, hx'⟩ := hc U V hu hv (fun _ h ↦ hcov h.2)
    (meets U V hu hv hcov hU hn)
    (meets V U hv hu (union_comm U V ▸ hcov) hV (by rwa [inter_comm V U]))
  exact hn ⟨x, hx.2, hx'⟩

/-- A cut point in a locally Euclidean space of fixed dimension forces line charts. -/
theorem cutOne (h : Fixed false X) [HasCutPoint X] : Charts X ℝ := by
  have := h.variable.local_metric_space
  have := LocallyMetrizableSpace.locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  obtain ⟨n, hn⟩ := h.out
  by_cases h1 : n = 1
  · subst n
    exact ⟨fun x ↦ (show At x (Fin 1 → ℝ) from hn x).change (Homeomorph.funUnique (Fin 1) ℝ)⟩
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  obtain ⟨e, he⟩ := (show At p (Fin n → ℝ) from hn p)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source he))
  let f := OpenPartialHomeomorph.univBall (e p) r
  let g := f.trans e.symm
  have hg (x) : x ∈ g.source := by
    have hx : x ∈ f.source := by simp [f]
    refine ⟨hx, hs ?_⟩
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact f.map_source hx
  have h0 : g 0 = p := by
    change e.symm (f 0) = p
    rw [show f 0 = e p from OpenPartialHomeomorph.univBall_apply_zero _ _, e.left_inv he]
  have hpc : IsPreconnected ({0}ᶜ : Set (Fin n → ℝ)) := by
    by_cases hn0 : n = 0
    · subst n
      exact Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton
    have hrank : 1 < Module.rank ℝ (Fin n → ℝ) :=
      Module.one_lt_rank_of_one_lt_finrank (by simp; omega)
    exact (isPathConnected_compl_singleton_of_one_lt_rank hrank 0).isConnected.isPreconnected
  refine (hp (punctured g.open_target (h0 ▸ g.map_source (hg 0)) ?_)).elim
  have him : g '' ({0}ᶜ : Set (Fin n → ℝ)) = g.target \ {p} := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨g.map_source (hg x), fun h ↦ hx (g.injOn (hg x) (hg 0) (h.trans h0.symm))⟩
    · rintro ⟨hy, hne⟩
      exact ⟨g.symm y, fun h ↦ hne ((g.right_inv hy).symm.trans
        ((congrArg g h).trans h0)), g.right_inv hy⟩
  rw [← him]
  exact hpc.image g (g.continuousOn.mono fun _ _ ↦ hg _)

private theorem moveInBall {n : ℕ} (p q : Fin n → ℝ) {r : ℝ} (hr : 0 < r)
    (hq : q ∈ ball p r) : ∃ f : (Fin n → ℝ) ≃ₜ (Fin n → ℝ),
      f p = q ∧ ∀ z ∉ closedBall p r, f z = z := by
  let v := r⁻¹ • (q - p)
  let d := fun z ↦ max (r - dist z p) 0
  let f := fun z ↦ z + d z • v
  have hd : LipschitzWith 1 d := by
    apply LipschitzWith.max_const
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [Real.dist_eq, sub_sub_sub_cancel_left, abs_sub_comm, NNReal.coe_one, one_mul]
    exact abs_dist_sub_le x y p
  have hv : ‖v‖ < 1 := by
    rw [show v = _ from rfl, norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hr,
      inv_mul_lt_iff₀ hr, mul_one, ← dist_eq_norm]
    exact hq
  let L := ContinuousLinearEquiv.refl ℝ (Fin n → ℝ)
  have hf : ApproximatesLinearOn f (L : _ →L[ℝ] _) univ ‖v‖₊ := by
    intro x _ y _
    change ‖x + d x • v - (y + d y • v) - (x - y)‖ ≤ ‖v‖ * ‖x - y‖
    rw [show x + d x • v - (y + d y • v) - (x - y) = (d x - d y) • v by
          rw [sub_smul]; abel, norm_smul, mul_comm]
    exact mul_le_mul_of_nonneg_left (by
      simpa only [dist_eq_norm, NNReal.coe_one, one_mul] using hd.dist_le_mul x y) (norm_nonneg _)
  have hc : Subsingleton (Fin n → ℝ) ∨
      ‖v‖₊ < ‖(L.symm : (Fin n → ℝ) →L[ℝ] (Fin n → ℝ))‖₊⁻¹ := by
    cases subsingleton_or_nontrivial (Fin n → ℝ) with
    | inl h => exact .inl h
    | inr h =>
      right
      change ‖v‖₊ < ‖ContinuousLinearMap.id ℝ (Fin n → ℝ)‖₊⁻¹
      rw [ContinuousLinearMap.nnNorm_id, inv_one]
      exact hv
  refine ⟨hf.toHomeomorph f hc, ?_, ?_⟩
  · change f p = q
    simp [f, d, v, max_eq_left hr.le, smul_inv_smul₀ hr.ne']
  · intro z hz
    change f z = z
    simp [f, d, max_eq_right (sub_nonpos.mpr (not_le.mp (mt mem_closedBall.mpr hz)).le)]

private theorem transfer [T2Space X] {Y : Type*} [TopologicalSpace Y]
    (e : OpenPartialHomeomorph X Y) {K : Set Y} (hk : IsCompact K) (hs : K ⊆ e.target)
    (f : Y ≃ₜ Y) (hf : ∀ y ∉ K, f y = y) :
    ∃ g : X ≃ₜ X, ∀ x ∈ e.source, g x = e.symm (f (e x)) := by
  classical
  let F := fun (a : Y ≃ₜ Y) x ↦ if x ∈ e.source then e.symm (a (e x)) else x
  have maps (a : Y ≃ₜ Y) (ha : ∀ y ∉ K, a y = y) {x} (hx : x ∈ e.source) :
      a (e x) ∈ e.target := by
    by_contra hn
    have he := a.injective (ha (a (e x)) (mt (@hs _) hn))
    exact hn (he.symm ▸ e.map_source hx)
  have cont (a : Y ≃ₜ Y) (ha : ∀ y ∉ K, a y = y) : Continuous (F a) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : x ∈ e.source
    · apply ((e.symm.continuousAt (maps a ha hx)).comp (x := x) (f := a ∘ e)
        (a.continuous.continuousAt.comp (e.continuousAt hx))).congr
      filter_upwards [e.open_source.mem_nhds hx] with y hy
      simp [F, hy]
    · have hc := (hk.image_of_continuousOn (e.symm.continuousOn.mono hs)).isClosed
      have hn : x ∉ e.symm '' K := by
        rintro ⟨y, hy, rfl⟩
        exact hx (e.map_target (hs hy))
      apply continuousAt_id.congr
      filter_upwards [hc.isOpen_compl.mem_nhds hn] with y hy
      by_cases he : y ∈ e.source
      · have hm : e y ∉ K := fun h ↦ hy ⟨e y, h, e.left_inv he⟩
        simp [F, he, ha _ hm, e.left_inv he]
      · simp [F, he]
  have inv (a : Y ≃ₜ Y) (ha : ∀ y ∉ K, a y = y) : Function.LeftInverse (F a.symm) (F a) := by
    intro x
    by_cases hx : x ∈ e.source
    · have ht := maps a ha hx
      simp [F, hx, e.map_target ht, e.right_inv ht, e.left_inv hx]
    · simp [F, hx]
  have hi : ∀ y ∉ K, f.symm y = y := fun y hy ↦ f.symm_apply_eq.mpr (hf _ hy).symm
  exact ⟨⟨⟨F f, F f.symm, inv f hf, inv f.symm hi⟩, cont f hf, cont f.symm hi⟩,
    fun x hx ↦ ite_eq_left hx⟩

/-- Chart-supported homeomorphisms move every point to any sufficiently nearby point. -/
theorem homogeneous (h : Fixed false X) [PreconnectedSpace X] [T2Space X] :
    HomogeneousSpace X := by
  obtain ⟨n, hn⟩ := h.out
  suffices OpenOrbitsSpace X from HomeoGroups.openOrbits_connected_homogeneous
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y ⟨a, ha⟩
  obtain ⟨e, he⟩ := (show At y (Fin n → ℝ) from hn y)
  obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (e.open_target.mem_nhds (e.map_source he))
  filter_upwards [e.open_source.mem_nhds he,
    (e.continuousAt he).preimage_mem_nhds (ball_mem_nhds (e y) hr)] with z hz hz'
  obtain ⟨f, hf, hf'⟩ := moveInBall (e y) (e z) hr hz'
  obtain ⟨g, hg⟩ := transfer e (isCompact_closedBall _ _) hs f hf'
  exact ⟨a.trans g, by rw [Homeomorph.trans_apply, ha, hg y he, hf, e.left_inv hz]⟩

end TopologyByExample.LocalModels
