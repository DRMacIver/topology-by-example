/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.VertexPairs
public import TopologyByExample.OpenProblems.Resolved.CircleMaps
import TopologyByExample.OpenProblems.Resolved.CircleLifts
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import TopologyByExample.OpenProblems.Resolved.Rainbow
import TopologyByExample.OpenProblems.Resolved.LineProducts
import all TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import TopologyByExample.OpenProblems.Resolved.TripleCells
import all TopologyByExample.OpenProblems.Resolved.Fans
import all TopologyByExample.OpenProblems.Resolved.GenericPoints
import TopologyByExample.OpenProblems.Resolved.Invariance
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import TopologyByExample.OpenProblems.Resolved.GraphSpaces
import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Tactic

/-!
# Product obstructions for the third symmetric product

We prove Castañeda's implication for finite graphs. In a product decomposition at least
one factor B has dense vertices of simple triods, since otherwise some open rectangle
would inject continuously into the plane. Two triods cannot have their product embedded
in three-space. This follows by applying the common-zero theorem of `OrbitZeros` to the
antipodal involution on a sphere.

Call a point regular if a neighbourhood injects continuously into three-space. Consider
the closure D of the centres of two-dimensional books among the nonregular points.
Near the singleton of a triod vertex r, D consists of the pairs containing r and contains
no square. Moreover any two sufficiently close nonregular points near a nonsingleton
there lie in the closure of one small connected set of regular points (`Reach`).

In A × B the nonregular locus is (P × B) ∪ (A × Q), where P is the closure of the vertices
in A. Locally P contains no arc, since an arc in P times B would yield a square in D.
At a vertex of A over Q the two arms of a triod prevent `Reach`. But D contains a triod
at the singleton. If its first coordinate is locally linear, moving this coordinate along
an arc forces the second projection of D to contain no arc and the triod to lie in a line.
Otherwise vertices accumulate at or include that first coordinate, and the obstruction
to `Reach` forces D to be locally a singleton. This eliminates all branching graphs.
For the circle, the lifting property of circle-valued maps and invariance of domain
exclude the two possible factors without triod vertices.

The punctured circle coordinate, the disjoint arc coordinates and the choice of distinct
entries adapt arguments from `Fans`, `BookCenters` and `SymmetricCharts` by Claude Opus 5.6
(Anthropic's AI model) working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Resolved.SymmetricProducts

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4208

variable {X A B : Type} [TopologicalSpace X] [TopologicalSpace A] [TopologicalSpace B]

private theorem correction [PathConnectedSpace A] [LocallyPathConnectedSpace A]
    [PathConnectedSpace B] [LocallyPathConnectedSpace B] (a : A) (b : B)
    (f : A × B → Circle) (hf : Continuous f) :
    ∃ g : C(A × B, ℝ), ∀ x y, Circle.exp (g (x, y)) =
      f (x, y) * f (a, b) / (f (x, b) * f (a, y)) := by
  let h : C(A × B, Circle) :=
    ⟨fun p ↦ f p * f (a, b) / (f (p.1, b) * f (a, p.2)), by fun_prop⟩
  obtain ⟨g, he⟩ := CircleLifts.exists_lift_of_axes h a b
    (fun y ↦ by simp [h, mul_comm]) (fun x ↦ by simp [h])
  exact ⟨g, fun x y ↦ he (x, y)⟩

private def words [T1Space X] (p : X × X × X) : SymmetricProductSpace X 3 :=
  tuple ![p.1, p.2.1, p.2.2]

private theorem words_pts [T1Space X] (x y z : X) :
    pts (words (x, y, z)) = {x, y, z} := by
  simp only [words, pts_tuple, Matrix.range_cons, Matrix.range_empty, union_empty, singleton_union]

private theorem words_cont [T1Space X] : Continuous (words (X := X)) :=
  continuous_tuple.comp (by fun_prop)

private theorem words_surj [T1Space X] : Surjective (words (X := X)) := by
  intro p
  obtain ⟨x, rfl⟩ := surjective_tuple p
  refine ⟨(x 0, x 1, x 2), congrArg tuple ?_⟩
  funext i
  fin_cases i <;> rfl

/-- All circle-valued maps on the third symmetric product of a locally path connected
path connected compact Hausdorff space have continuous logarithms. -/
public theorem lifts [CompactSpace X] [T2Space X] [LocallyPathConnectedSpace X]
    [PathConnectedSpace X] : CircleMaps.Lifts (SymmetricProductSpace X 3) := by
  intro f hf
  obtain ⟨o⟩ := (inferInstance : Nonempty X)
  let F := f ∘ (words (X := X))
  have hF : Continuous F := hf.comp words_cont
  let P (x : X × X) := F (o, x)
  have hP : Continuous P := hF.comp (continuous_const.prodMk continuous_id)
  have hs (x : X) : P (x, o) = P (o, x) := by
    apply congrArg f
    apply pts_injective
    rw [words_pts, words_pts]
    ext
    simp [or_comm]
  have hd (x : X) : P (x, x) = P (o, x) := by
    apply congrArg f
    apply pts_injective
    simp [words_pts]
  have ht (x : X) : F (x, o, o) = P (o, x) := by
    apply congrArg f
    apply pts_injective
    rw [words_pts, words_pts]
    ext
    simp [or_comm]
  obtain ⟨c, hc⟩ := Circle.exp_surjective (P (o, o))
  obtain ⟨g, hg⟩ := correction o o P hP
  let u (x : X) := c - g (x, x)
  have hu (x : X) : Circle.exp (u x) = P (o, x) := by
    unfold u
    rw [sub_eq_add_neg, Circle.exp_add, Circle.exp_neg,
      hc, hg, hd x, hs x]
    rw [mul_div_mul_left_eq_div, inv_div, mul_div_cancel]
  let v (p : X × X) := g p + u p.1 + u p.2 - c
  have hv (p : X × X) : Circle.exp (v p) = P p := by
    rcases p with ⟨x, y⟩
    unfold v
    simp only [sub_eq_add_neg, Circle.exp_add, Circle.exp_neg, hc, hu, hg, hs]
    rw [mul_assoc (_ / _), div_mul_cancel, mul_inv_cancel_right]
  obtain ⟨G, hG⟩ := correction o (o, o) F hF
  let φ (p : X × X × X) := G p + u p.1 + v p.2 - c
  have hφ : Continuous φ := by unfold φ v u; fun_prop
  have he (p : X × X × X) : Circle.exp (φ p) = f (words p) := by
    rcases p with ⟨x, y⟩
    unfold φ
    simp only [sub_eq_add_neg, Circle.exp_add, Circle.exp_neg, hc, hv, hu, hG, ht]
    change F (x, y) * P (o, o) / (P (o, x) * P y) * P (o, x) * P y * (P (o, o))⁻¹ = F (x, y)
    rw [mul_assoc (_ / _), div_mul_cancel, mul_inv_cancel_right]
  have hs' (p q : X × X × X) (h : words p = words q) : φ p = φ q := by
    let γ (x : X) := PathConnectedSpace.somePath o x
    let w (z : X × X × X) (t : I) := (γ z.1 t, γ z.2.1 t, γ z.2.2 t)
    have hw (z) : Continuous (fun t ↦ φ (w z t)) := hφ.comp (by unfold w; fun_prop)
    have hw' (z : X × X × X) (t : I) :
        pts (words (w z t)) = (fun x ↦ γ x t) '' pts (words z) := by
      rcases z with ⟨x, y, z⟩
      simp [w, words_pts]
    have h1 := CircleLifts.lift_eq (hw p) (hw q) (fun t ↦ by
      rw [he, he]
      exact congrArg f (pts_injective (by rw [hw', hw', h]))) 0 (by simp [w]) 1
    simpa [w] using h1
  have hQ : IsQuotientMap (words (X := X)) :=
    words_cont.isClosedMap.isQuotientMap words_cont words_surj
  refine ⟨φ ∘ surjInv words_surj, hQ.continuous_iff.mpr (hφ.congr fun p ↦
    hs' _ _ (surjInv_eq words_surj (words p)).symm), fun p ↦ ?_⟩
  rw [comp_apply, he, surjInv_eq words_surj p]

open Solutions.CantorOrbit OrbitZeros

private theorem bu (f : Sphere 4 → Fin 3 → ℝ) (h : Continuous f) :
    ∃ x : Sphere 4, x.val 4 = 0 ∧ f x = f (antipode x) := by
  let g (i : Fin 4) (x : Sphere 4) :=
    if hi : i.val < 3 then f x ⟨i, hi⟩ - f (antipode x) ⟨i, hi⟩ else x.val 4
  have hc : Continuous (antipode : Sphere 4 → Sphere 4) :=
    Continuous.subtype_mk continuous_subtypeVal.neg _
  have hg (i) : Continuous (g i) := by
    unfold g
    split
    · fun_prop
    exact (continuous_apply 4).comp continuous_subtypeVal
  have ho (i x) : g i (antipode x) = -g i x := by
    simp only [g, antipode_antipode]
    split
    · exact (neg_sub _ _).symm
    · rfl
  let χ : Fin 4 → Supports 3 := fun _ ↦ ⟨{2}, Finset.singleton_nonempty _⟩
  have hm (j) : mult χ Finset.univ j ≤ 2 ^ j.val := by
    fin_cases j <;> decide
  let u (i : Fin 4) (x : Block 3) := g i (x 2)
  have hu (i j x) : u i (flip j x) = if j ∈ (χ i).val then -u i x else u i x := by
    by_cases h : 2 = j
    · subst j
      simp [u, Solutions.CantorOrbit.flip, χ, ho]
    · simp [u, Solutions.CantorOrbit.flip, χ, h, Ne.symm h]
  obtain ⟨x, hx⟩ := OrbitZeros.exists_zero χ hm u (fun i ↦ (hg i).comp (continuous_apply 2)) hu
  refine ⟨x 2, hx 3, funext fun i ↦ sub_eq_zero.mp ?_⟩
  fin_cases i
  exacts [hx 0, hx 1, hx 2]

private theorem tripod {a : A} (ha : IsVertex a) {U : Set A} (hu : U ∈ 𝓝 a) :
    ∃ f : ℝ × ℝ → A, Continuous f ∧ range f ⊆ U ∧
      ∀ x y : ℝ, f (x, y) = f (-x, -y) → x = 0 ∧ y = 0 := by
  obtain ⟨p, hp, hi, h0, hd⟩ := ha
  let P (i : Fin 3) (r : ℝ) := p i (projIcc 0 1 zero_le_one r)
  have hc (i) : Continuous (P i) := (hp i).comp continuous_projIcc
  have hz (i) : P i 0 = a := by simp [P, h0]
  have hU : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ i, P i t ∈ U :=
    eventually_all.mpr fun i ↦ (hc i).continuousAt.preimage_mem_nhds (by rwa [hz])
  obtain ⟨r, hr, hr'⟩ := Metric.eventually_nhds_iff.mp hU
  let L (t : ℝ) := min (r/2) (max t 0)
  let T (i : Fin 3) := P i ∘ L
  have htc (i) : Continuous (T i) := (hc i).comp (by unfold L; fun_prop)
  have htz (i) : T i 0 = a := by simp [T, L, hz, min_eq_right (half_pos hr).le]
  have htm (i t) : T i t ∈ U := hr' (by
    rw [dist_zero_right, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ L t by
      exact le_min (by positivity) (le_max_right _ _))]
    exact (min_le_left _ _).trans_lt (half_lt_self hr)) i
  have htl {i j : Fin 3} {t s : ℝ} (h : T i t = T j s) (hn : i ≠ j) : t ≤ 0 ∧ s ≤ 0 := by
    have he (t : ℝ) (ht : projIcc 0 1 zero_le_one (L t) = 0) : t ≤ 0 := by
      by_contra! ht'
      have hpos : 0 < L t := lt_min (half_pos hr) (lt_max_of_lt_left ht')
      have eq := congrArg Subtype.val ht
      simp [projIcc, not_le.mpr hpos] at eq
      norm_num at eq
    exact ⟨he t ((hd i j _ _ h).resolve_left hn),
      he s ((hd j i _ _ h.symm).resolve_left hn.symm)⟩
  let f (z : ℝ × ℝ) := if max z.1 z.2 ≤ 0 then T 2 (-max z.1 z.2)
    else if z.2 ≤ z.1 then T 0 (z.1 - max z.2 0) else T 1 (z.2 - max z.1 0)
  refine ⟨f, ?_, ?_, ?_⟩
  · unfold f
    refine Continuous.if_le (by fun_prop) (Continuous.if_le (by fun_prop) (by fun_prop)
      continuous_snd continuous_fst (fun z he ↦ ?_)) (by fun_prop) continuous_const ?_
    · rw [he]
      have htn (i : Fin 3) {x : ℝ} (hx : x ≤ 0) : T i x = a := by
        unfold T L
        simp [max_eq_right hx, min_eq_right (half_pos hr).le, hz]
      rw [htn 0 (sub_nonpos.mpr (le_max_left _ _)), htn 1 (sub_nonpos.mpr (le_max_left _ _))]
    · rintro ⟨x, y⟩ he
      dsimp only at he ⊢
      rw [he, neg_zero, htz]
      split
      · rename_i hxy
        rw [max_eq_left hxy] at he
        rw [he, max_eq_right (hxy.trans he.le), sub_zero, htz]
      · rename_i hxy
        rw [max_eq_right (le_of_not_ge hxy)] at he
        rw [he, max_eq_right ((le_of_not_ge hxy).trans he.le), sub_zero, htz]
  · rintro _ ⟨z, rfl⟩
    unfold f
    split_ifs <;> exact htm _ _
  · intro x y he
    unfold f at he
    dsimp only at he
    split_ifs at he <;> first | (have ht := htl he (by decide); grind) | grind

private abbrev E := Fin 3 → ℝ

/-- The product of two simple triods cannot embed even locally at its centre in
three-dimensional Euclidean space. -/
public theorem no_triod_square {a : A} {b : B} (ha : IsVertex a) (hb : IsVertex b)
    {V : Set (A × B)} (hv : V ∈ 𝓝 (a, b)) (f : A × B → Fin 3 → ℝ)
    (hf : ContinuousOn f V) (hi : InjOn f V) : False := by
  obtain ⟨U, hu, W, hw, h⟩ := mem_nhds_prod_iff.mp hv
  obtain ⟨g, hg, hgU, hg'⟩ := tripod ha hu
  obtain ⟨k, hk, hkW, hk'⟩ := tripod hb hw
  let φ (x : Sphere 4) := (g (x.val 0, x.val 1), k (x.val 2, x.val 3))
  have hc (i : Fin 5) : Continuous fun x : Sphere 4 ↦ x.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  have hφ : Continuous φ := (hg.comp ((hc 0).prodMk (hc 1))).prodMk
    (hk.comp ((hc 2).prodMk (hc 3)))
  have hm (x) : φ x ∈ V := h ⟨hgU (mem_range_self _), hkW (mem_range_self _)⟩
  obtain ⟨x, hx, he⟩ := bu (f ∘ φ) (hf.comp_continuous hφ hm)
  have eq := hi (hm x) (hm _) he
  obtain ⟨e₀, e₁⟩ := hg' _ _ (congrArg Prod.fst eq)
  obtain ⟨e₂, e₃⟩ := hk' _ _ (congrArg Prod.snd eq)
  have hs := x.property
  simp [Fin.sum_univ_succ, e₀, e₁, e₂, e₃, hx] at hs

private abbrev F := SymmetricProductSpace Circle 3

private theorem coords (A : F) :
    ∃ (N : Set F) (g : F → E), N ∈ 𝓝 A ∧ ContinuousOn g N ∧ InjOn g N := by
  obtain ⟨ψ, hψ, hψi⟩ := lineEmbeds_two
  have : Infinite Circle := by
    have : Nontrivial Circle :=
      ⟨⟨1, -1, fun h ↦ by
        have h1 : (1 : ℝ) = -1 := by simpa using congrArg (fun z : Circle ↦ (z : ℂ).re) h
        norm_num at h1⟩⟩
    exact infinite_univ_iff.1 (isPreconnected_univ.infinite_of_nontrivial nontrivial_univ)
  obtain ⟨w, hw⟩ := (pts_finite A).exists_notMem
  let θ : Circle → ℝ := fun z ↦ Complex.arg (-(z / w : Circle))
  have hθi : Function.Injective θ := by
    intro z z' h
    have h1 : (-(z / w : Circle) : ℂ) = -(z' / w : Circle) :=
      Complex.ext_norm_arg (by rw [norm_neg, norm_neg, Circle.norm_coe, Circle.norm_coe]) h
    exact div_left_injective (Circle.ext (neg_injective h1))
  have hθc : ∀ z, z ≠ w → ContinuousAt θ z := by
    intro z hz
    have h1 : (-(z / w : Circle) : ℂ) ∈ Complex.slitPlane := by
      rw [Complex.mem_slitPlane_iff_arg]
      refine ⟨fun h2 ↦ ?_, neg_ne_zero.2 (Circle.coe_ne_zero _)⟩
      have h3 : (-(z / w : Circle) : ℂ) = -1 := Complex.ext_norm_arg (by simp) (by simpa using h2)
      have h4 : z / w = 1 := Circle.ext (by simpa using neg_injective h3)
      exact hz (div_eq_one.1 h4)
    refine (Complex.continuousAt_arg h1).comp (f := fun z : Circle ↦ (-(z / w : Circle) : ℂ)) ?_
    exact (continuous_subtypeVal.comp (continuous_id.div_const w)).neg.continuousAt
  have hN : {B : F | pts B ⊆ {w}ᶜ} ∈ 𝓝 A :=
    (isOpen_subset isOpen_compl_singleton).mem_nhds (subset_compl_singleton_iff.2 hw)
  refine ⟨_, fun B ↦ ψ (images B θ), hN, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hψ.comp (continuous_images (A := Subtype.val) continuous_subtypeVal (k := fun _ ↦ θ)
      fun B x hx ↦ ?_)
    exact ContinuousAt.comp (g := θ) (f := Prod.snd) (x := (B, x)) (hθc x (B.property hx))
      continuousAt_snd
  · intro B _ B' _ h
    exact pts_injective (hθi.image_injective (congrArg pts (hψi h)))

private theorem circle_arc (z : Circle) : ∃ J, IsArcAt J z := by
  have hne : (1 : Circle) ≠ -1 := by
    intro h
    have h1 : (1 : ℝ) = -1 := by simpa using congrArg (fun z : Circle ↦ (z : ℂ).re) h
    norm_num at h1
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hne
  obtain ⟨t, ht, ht'⟩ := exists_between (show (0 : I) < 1 from zero_lt_one)
  obtain ⟨J, hJ⟩ := exists_isArcAt p hp ht ht'
  let e := Homeomorph.mulLeft (z / p t)
  have he : e (p t) = z := div_mul_cancel _ _
  refine ⟨e ∘ J, e.continuous.comp hJ.continuous, e.injective.comp hJ.inj,
    (congrArg e hJ.zero).trans he, fun ε hε ↦ ?_⟩
  have h0 : e.symm z = p t := e.symm_apply_eq.mpr he.symm
  have hh := hJ.near ε hε
  rw [← h0] at hh
  filter_upwards [e.symm.continuous.continuousAt.preimage_mem_nhds hh] with x hx s hs
  exact hx s (e.eq_symm_apply.mpr hs)

private theorem cell (P : F) : ∃ g : E → F, IsCell g P := by
  have := (pts_finite P).to_subtype
  let n := (pts P).ncard
  let e : pts P ≃ Fin n := Finite.equivFin _
  let x : Fin n → Circle := Subtype.val ∘ e.symm
  have hi : Injective x := Subtype.val_injective.comp e.symm.injective
  have he : pts P = range x := by rw [range_comp,
    e.symm.surjective.range_eq, image_univ, Subtype.range_coe]
  obtain ⟨J, hJ⟩ := exists_isArcSystem hi (fun i ↦ circle_arc (x i))
  have hn : n ≠ 0 := (ncard_pos (pts_finite P) |>.mpr (pts_nonempty P)).ne'
  have hm : n ≤ 3 := pts_ncard P
  clear_value x
  clear e hi
  clear_value n
  interval_cases n
  · contradiction
  · exact ⟨_, isCell_triCell hJ 0 he⟩
  · exact ⟨_, isCell_dblCell hJ (show (0 : Fin 2) ≠ 1 by decide) he⟩
  · exact ⟨_, isCell_prodCell hJ he⟩

private theorem onto {g : F → F} (hg : Continuous g) (hi : Injective g) : Surjective g := by
  have ho : IsOpen (range g) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro _ ⟨p, rfl⟩
    obtain ⟨N, f, hn, hf, hfi⟩ := coords (g p)
    obtain ⟨φ, hφ⟩ := cell p
    obtain ⟨k, hk, hki, hk0, hkr⟩ := exists_shrink (hg.comp hφ.continuous)
      (hi.comp hφ.inj) 0 (show N ∈ 𝓝 ((g ∘ φ) 0) by rwa [comp_apply, hφ.zero])
    rw [comp_apply, hφ.zero] at hk0
    have hm (x) : k x ∈ N := (hkr (mem_range_self x)).2
    have h := Invariance.isOpenMap_of_injective (hf.comp_continuous hk hm)
      (fun x y he ↦ hki (hfi (hm x) (hm y) he))
    have hn' := h.range_mem_nhds 0
    rw [comp_apply, hk0] at hn'
    filter_upwards [hn, (hf.continuousAt hn).preimage_mem_nhds hn'] with y hy hy'
    obtain ⟨x, hx⟩ := hy'
    rw [← hfi (hm x) hy hx]
    exact range_comp_subset_range _ _ (hkr (mem_range_self x)).1
  have : ConnectedSpace F := words_surj.connectedSpace words_cont
  have h : IsClopen (range g) := ⟨(isCompact_range hg).isClosed, ho⟩
  exact range_eq_univ.mp (h.eq_univ (range_nonempty g))

private theorem factor_noVertex [Nonempty B] (ha : IsMetricContinuum A)
    (e : F ≃ₜ A × B) (hv : ∀ x : A, ¬ IsVertex x) : False := by
  obtain ⟨b⟩ := (inferInstance : Nonempty B)
  have := ha.1.1
  have := ha.1.2.1
  have := ha.1.2.2.2
  let g (z : Circle × Circle × Circle) := (e (words z)).1
  have hg : Continuous g := (e.continuous.comp words_cont).fst
  have hs : Surjective g := by
    intro a
    obtain ⟨z, hz⟩ := words_surj (e.symm (a, b))
    exact ⟨z, by simp [g, hz]⟩
  have := (hg.isClosedMap.isQuotientMap hg hs).locallyPathConnectedSpace
  have := hs.pathConnectedSpace hg
  by_cases hc : NoSimpleClosedCurve A
  · obtain ⟨u⟩ := nonempty_homeomorph_of_forall_not_isVertex
      ⟨ha.1.2.1, ha.2, ha.1.2.2.1, inferInstance, hc⟩ hv
    let v := e.trans (u.prodCongr (Homeomorph.refl B))
    let t (x : I) : I := ⟨x.val / 2, by constructor <;> linarith [x.property.1, x.property.2]⟩
    have ht : Continuous t := (continuous_subtypeVal.div_const _).subtype_mk _
    have hti : Injective t := fun x y h ↦ Subtype.ext
      ((div_left_inj₀ (by norm_num : (2 : ℝ) ≠ 0)).mp (congrArg Subtype.val h))
    obtain ⟨p, hp⟩ := onto
      (v.symm.continuous.comp ((ht.prodMap continuous_id).comp v.continuous))
      (v.symm.injective.comp ((hti.prodMap injective_id).comp v.injective))
      (v.symm (1, b))
    have he : (v p).1.val / 2 = (1 : ℝ) :=
      congrArg (fun q : I × B ↦ q.1.val) (v.symm.injective hp)
    linarith [(v p).1.property.2]
  unfold NoSimpleClosedCurve at hc
  push Not at hc
  obtain ⟨f, hf⟩ := hc
  let u := (f.continuous.isClosedEmbedding hf).isEmbedding.toHomeomorphOfSurjective
    (Fans.surjective_of_noVertex hv f hf)
  obtain ⟨φ, hφ, he⟩ := lifts _ (u.symm.continuous.comp e.continuous.fst)
  apply CircleLogs.not_inessential_id
  refine ⟨fun z ↦ φ (e.symm (u z, b)), by fun_prop, fun z ↦ ?_⟩
  simpa using he (e.symm (u z, b))

/-- The third symmetric product of a circle has no decomposition into two
nondegenerate metric continua. -/
public theorem circle (ha : IsMetricContinuum A) (hb : IsMetricContinuum B)
    (e : SymmetricProductSpace Circle 3 ≃ₜ A × B) : False := by
  have := ha.1.1
  have := hb.1.1
  by_cases h : ∃ a : A, IsVertex a
  · obtain ⟨a, ha'⟩ := h
    refine factor_noVertex hb (e.trans (Homeomorph.prodComm A B)) fun b hb' ↦ ?_
    obtain ⟨N, f, hn, hf, hi⟩ := coords (e.symm (a, b))
    exact no_triod_square ha' hb' (e.symm.continuous.continuousAt.preimage_mem_nhds hn)
      (f ∘ e.symm) (hf.comp e.symm.continuous.continuousOn (mapsTo_preimage _ _))
      (fun _ hx _ hy hxy ↦ e.symm.injective (hi hx hy hxy))
  exact factor_noVertex ha e (not_exists.mp h)

open Opit2Ch18To37

private theorem graph_loc (h : IsFiniteGraphSpace X) : LocallyPathConnectedSpace X := by
  obtain ⟨hx, k, j, hj, hcov, -⟩ := h
  have := hx.1.2.2.2
  let f : Fin k × I → X := fun p ↦ j p.1 p.2
  have hf : Continuous f := continuous_prod_of_discrete_left.mpr fun i ↦ (hj i).continuous
  have hs : Surjective f := by
    intro x
    obtain ⟨i, t, ht⟩ := mem_iUnion.mp (hcov ▸ mem_univ x : x ∈ ⋃ i, range (j i))
    exact ⟨(i, t), ht⟩
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact (hf.isClosedMap.isQuotientMap hf hs).locallyPathConnectedSpace

/-- Castañeda's implication for a finite graph without vertices of simple triods. -/
public theorem of_noVertex (h : IsFiniteGraphSpace X) (hv : ∀ x : X, ¬ IsVertex x)
    (hp : ∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      IsMetricContinuum A ∧ IsMetricContinuum B ∧ Nonempty (SymmetricProductSpace X 3 ≃ₜ A × B)) :
    Nonempty (X ≃ₜ I) := by
  have := h.1.1.1
  have := h.1.1.2.2.1
  have := h.1.1.2.2.2
  have := graph_loc h
  have : PathConnectedSpace X := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  by_cases hc : NoSimpleClosedCurve X
  · exact nonempty_homeomorph_of_forall_not_isVertex
      ⟨h.1.1.2.1, h.1.2, inferInstance, inferInstance, hc⟩ hv
  unfold NoSimpleClosedCurve at hc
  push Not at hc
  obtain ⟨f, hf⟩ := hc
  let u := (f.continuous.isClosedEmbedding hf).isEmbedding.toHomeomorphOfSurjective
    (Fans.surjective_of_noVertex hv f hf)
  obtain ⟨A, B, _, _, ha, hb, ⟨e⟩⟩ := hp
  exact (circle ha hb ((SymmetricProducts.congr u).trans e)).elim

/-! ## Local coordinates in the factors -/

private def Regular (p : X) : Prop :=
  ∃ (U : Set X) (f : X → E), U ∈ 𝓝 p ∧ ContinuousOn f U ∧ InjOn f U

private def LinearAt (p : X) : Prop :=
  ∃ (U : Set X) (f : X → I), U ∈ 𝓝 p ∧ ContinuousOn f U ∧ InjOn f U

private theorem regular_open : IsOpen {x : X | Regular x} := by
  refine isOpen_iff_mem_nhds.mpr fun x ⟨U, f, h, hc, hi⟩ ↦ ?_
  filter_upwards [eventually_eventually_nhds.mpr h] with y hy
  exact ⟨U, f, hy, hc, hi⟩

private theorem regular_pull {x : X} {f : X → A} (hf : Continuous f) (hi : Injective f)
    (h : Regular (f x)) : Regular x := by
  obtain ⟨U, g, hu, hg, hgi⟩ := h
  exact ⟨_, g ∘ f, hf.continuousAt.preimage_mem_nhds hu,
    hg.comp hf.continuousOn (mapsTo_preimage _ _), hgi.comp hi.injOn (mapsTo_preimage _ _)⟩

private theorem reg_homeo (e : X ≃ₜ A) (x : X) : Regular (e x) ↔ Regular x :=
  ⟨regular_pull e.continuous e.injective, fun h ↦
    regular_pull e.symm.continuous e.symm.injective (by simpa using h)⟩

private theorem peano_nhds [T2Space A] [CompactSpace A] [MetrizableSpace A]
    [ConnectedSpace A] [LocallyConnectedSpace A] {a : A} {U : Set A} (hu : U ∈ 𝓝 a) :
    ∃ K : Set A, K ∈ 𝓝 a ∧ K ⊆ U ∧ CompactSpace K ∧ ConnectedSpace K ∧
      LocallyConnectedSpace K := by
  classical
  obtain ⟨g, hg⟩ := (TopologyByExample.Peano.hahn_mazurkiewicz (X := A)).mpr
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩
  let S := g ⁻¹' {a}
  have hs : IsCompact S := (isClosed_singleton.preimage g.continuous).isCompact
  have hl (x) (hx : x ∈ S) : ∃ l r : I, x ∈ Icc l r ∧ Icc l r ∈ 𝓝 x ∧ Icc l r ⊆ g ⁻¹' U :=
    exists_Icc_mem_subset_of_mem_nhds (g.continuous.continuousAt.preimage_mem_nhds
      (by rwa [show g x = a from hx]))
  choose! l r hlr hmem hsub using hl
  obtain ⟨t, ht, hcov⟩ := hs.elim_nhds_subcover (fun x ↦ interior (Icc (l x) (r x)))
    (fun x hx ↦ isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr (hmem x hx)))
  let f (z : (↑t : Set I) × I) :=
    g (projIcc (l z.1) (r z.1) (le_trans (hlr _ (ht _ z.1.property)).1
      (hlr _ (ht _ z.1.property)).2) z.2)
  have hfc : Continuous f :=
    continuous_prod_of_discrete_left.mpr fun i ↦ by
      unfold f
      dsimp only
      apply g.continuous.comp
      apply continuous_subtypeVal.comp
      exact continuous_projIcc (h := (hlr _ (ht _ i.property)).1.trans (hlr _ (ht _ i.property)).2)
  have hk : range f ∈ 𝓝 a := by
    let W := ⋃ x ∈ t, interior (Icc (l x) (r x))
    have hw : IsOpen W := isOpen_biUnion fun _ _ ↦ isOpen_interior
    have ha : a ∉ g '' Wᶜ := by
      rintro ⟨x, hx, he⟩
      exact hx (hcov he)
    filter_upwards [(g.continuous.isClosedMap _ hw.isClosed_compl).isOpen_compl.mem_nhds ha]
      with y hy
    obtain ⟨z, rfl⟩ := hg y
    have hz : z ∈ W := Classical.byContradiction fun h ↦ hy ⟨z, h, rfl⟩
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp hz
    exact ⟨(⟨i, hi⟩, z), congrArg g (congrArg Subtype.val
      (projIcc_of_mem _ (interior_subset hz)))⟩
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have hk' := ((hfc.rangeFactorization).isClosedMap.isQuotientMap hfc.rangeFactorization
    rangeFactorization_surjective).isCoinducing.locallyConnectedSpace
  refine ⟨_, hk, ?_, isCompact_iff_compactSpace.mp (isCompact_range hfc),
    isConnected_iff_connectedSpace.mp ⟨⟨a, mem_of_mem_nhds hk⟩, ?_⟩, hk'⟩
  · rintro _ ⟨z, rfl⟩
    exact hsub _ (ht _ z.1.property) (Subtype.property (projIcc _ _ _ z.2))
  · rw [show range f = ⋃ i, range fun s ↦ f (i, s) by ext; simp [Set.mem_range]]
    refine isPreconnected_iUnion ⟨a, mem_iInter.mpr ?_⟩ fun i ↦
      isPreconnected_range (hfc.comp (continuous_const.prodMk continuous_id))
    intro i
    refine ⟨i.val, ?_⟩
    unfold f
    dsimp only
    rw [projIcc_of_mem _ (hlr _ (ht _ i.property))]
    exact ht _ i.property

private theorem map_vertex {a : A} {f : A → B} (hf : Continuous f) (hi : Injective f)
    (hv : IsVertex a) : IsVertex (f a) := by
  obtain ⟨p, hp, hi', he, hd⟩ := hv
  exact ⟨fun i ↦ f ∘ p i, fun i ↦ hf.comp (hp i), fun i ↦ hi.comp (hi' i),
    fun i ↦ congrArg f (he i), fun i j s t h ↦ hd i j s t (hi h)⟩

private def P (A : Type) [TopologicalSpace A] := closure {a : A | IsVertex a}

private theorem linear_of_not_P [T2Space A] [CompactSpace A] [MetrizableSpace A]
    [ConnectedSpace A] [LocallyConnectedSpace A] {a : A} (ha : a ∉ P A) : LinearAt a := by
  classical
  obtain ⟨K, hk, hkv, hc, hd, hl⟩ := peano_nhds
    (show (P A)ᶜ ∈ 𝓝 a from isClosed_closure.isOpen_compl.mem_nhds ha)
  have hv (x : K) : ¬ IsVertex x :=
    fun h ↦ hkv x.property (subset_closure (map_vertex continuous_subtypeVal
      Subtype.val_injective h))
  have := ((Peano.hahn_mazurkiewicz (X := K)).mpr
      ⟨inferInstance, hc, inferInstance, inferInstance, hl⟩)
  obtain ⟨g, hg⟩ := this
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  have := hg.pathConnectedSpace g.continuous
  have h : ∃ (N : Set K) (φ : K → I), N ∈ 𝓝 (⟨a, mem_of_mem_nhds hk⟩ : K) ∧
      ContinuousOn φ N ∧ InjOn φ N := by
    rcases subsingleton_or_nontrivial K with h | h
    · exact ⟨_, fun _ ↦ 0, univ_mem, continuousOn_const, fun _ _ _ _ _ ↦ Subsingleton.elim _ _⟩
    by_cases hs : NoSimpleClosedCurve K
    · obtain ⟨e⟩ := nonempty_homeomorph_of_forall_not_isVertex
        ⟨hc, inferInstance, hd, hl, hs⟩ hv
      exact ⟨_, e, univ_mem, e.continuous.continuousOn, e.injective.injOn⟩
    unfold NoSimpleClosedCurve at hs
    push Not at hs
    obtain ⟨f, hf⟩ := hs
    let e := (f.continuous.isClosedEmbedding hf).isEmbedding.toHomeomorphOfSurjective
      (Fans.surjective_of_noVertex hv f hf)
    let x := e.symm ⟨a, mem_of_mem_nhds hk⟩
    have : Nontrivial Circle := e.nontrivial
    obtain ⟨w, hw⟩ := exists_ne x
    let θ (z : K) := Complex.arg (-(e.symm z / w : Circle))
    have hinj : Injective θ := by
      intro z z' he
      have h1 : (-(e.symm z / w : Circle) : ℂ) = -(e.symm z' / w : Circle) :=
        Complex.ext_norm_arg (by rw [norm_neg, norm_neg, Circle.norm_coe, Circle.norm_coe]) he
      exact e.symm.injective (div_left_injective (Circle.ext (neg_injective h1)))
    let rho := Homeomorph.unitBall (E := ℝ)
    let φ (z : K) : I := ⟨((rho (θ z)).val + 1) / 2, by
      have h := (rho (θ z)).property
      rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_lt] at h
      constructor <;> linarith⟩
    refine ⟨_, φ, e.symm.continuous.continuousAt.preimage_mem_nhds
      (isOpen_compl_singleton.mem_nhds hw.symm), ?_, ?_⟩
    · have hc : ContinuousOn θ (e.symm ⁻¹' {w}ᶜ) := by
        intro z hz
        apply ContinuousAt.continuousWithinAt
        have h1 : (-(e.symm z / w : Circle) : ℂ) ∈ Complex.slitPlane := by
          rw [Complex.mem_slitPlane_iff_arg]
          refine ⟨fun h2 ↦ ?_, neg_ne_zero.2 (Circle.coe_ne_zero _)⟩
          have h3 : (-(e.symm z / w : Circle) : ℂ) = -1 :=
            Complex.ext_norm_arg (by simp) (by simpa using h2)
          exact hz (div_eq_one.mp (show e.symm z / w = 1 from Circle.ext
            (by simpa using neg_injective h3)))
        exact (Complex.continuousAt_arg h1).comp
          (f := fun z : K ↦ (-(e.symm z / w : Circle) : ℂ))
          (continuous_subtypeVal.comp (e.symm.continuous.div_const w)).neg.continuousAt
      exact IsEmbedding.subtypeVal.continuousOn_iff.mpr
        ((((continuous_subtypeVal.comp rho.continuous).comp_continuousOn hc).add
          continuousOn_const).div_const _)
    · intro z _ z' _ he
      have hh := congrArg Subtype.val he
      exact hinj (rho.injective (Subtype.ext (add_right_cancel
        ((div_left_inj₀ (by norm_num : (2 : ℝ) ≠ 0)).mp hh))))
  obtain ⟨N, φ, hn, hφ, hi⟩ := h
  let δ (z : A) : K := if h : z ∈ K then ⟨z, h⟩ else ⟨a, mem_of_mem_nhds hk⟩
  have he : EqOn (Subtype.val ∘ δ) id K := fun z hz ↦ by simp [δ, hz]
  have hc' : ContinuousOn δ K :=
    IsEmbedding.subtypeVal.continuousOn_iff.mpr (continuousOn_id.congr he)
  have hn' : N ∈ 𝓝 (δ a) := by simpa [δ, mem_of_mem_nhds hk] using hn
  exact ⟨K ∩ δ ⁻¹' N, φ ∘ δ, inter_mem hk ((hc'.continuousAt hk).preimage_mem_nhds hn'),
    hφ.comp (hc'.mono inter_subset_left) fun _ hx ↦ hx.2,
    fun x hx y hy hxy ↦ (he hx.1).symm.trans
      ((congrArg Subtype.val (hi hx.2 hy.2 hxy)).trans (he hy.1))⟩

private theorem vertex_book {a : A} (ha : IsVertex a) : IsBookCenter 0 univ a := by
  obtain ⟨p, hp, hi, h0, hd⟩ := ha
  let t (z : Fin 1 → ℝ) := projIcc 0 1 zero_le_one (z 0)
  have he (z : Fin 1 → ℝ) (hz : 0 ≤ z 0) (hn : ‖z‖ ≤ 1) : (t z).val = z 0 := by
    have hh := (norm_le_pi_norm z 0).trans hn
    rw [Real.norm_eq_abs] at hh
    exact congrArg Subtype.val (projIcc_of_mem zero_le_one ⟨hz, (abs_le.mp hh).2⟩)
  refine ⟨fun i ↦ p i ∘ t, ⟨fun i ↦ (hp i).comp
    (continuous_projIcc.comp (continuous_apply 0)), fun i ↦ by simp [t, h0],
    fun i j z hz ↦ by simp [t, hz, h0], ?_⟩, fun _ _ ↦ trivial⟩
  intro i j z w hz hw hn hm h
  have aux : t z = t w ∧ (i = j ∨ t z = 0) := by
    rcases eq_or_ne i j with rfl | hij
    · exact ⟨hi _ h, Or.inl rfl⟩
    have h1 := (hd i j _ _ h).resolve_left hij
    have h2 := (hd j i _ _ h.symm).resolve_left hij.symm
    exact ⟨h1.trans h2.symm, Or.inr h1⟩
  refine ⟨?_, aux.2.imp_right fun h ↦ ?_⟩
  · funext k
    fin_cases k
    exact (he z hz hn).symm.trans ((congrArg Subtype.val aux.1).trans (he w hw hm))
  · exact (he z hz hn).symm.trans (congrArg Subtype.val h)

private noncomputable def center (t : ℝ) := projIcc 0 1 zero_le_one ((t + 1) / 2)

private theorem step_book {m : ℕ} {W : Set A} {a : A} (ha : IsBookCenter m W a) :
    IsBookCenter (m + 1) (univ ×ˢ W) (center 0, a) := by
  obtain ⟨p, hp, hw⟩ := ha
  let pre (z : Fin (m+2) → ℝ) (i : Fin (m+1)) := z i.castSucc
  let l := Fin.last (m+1)
  have hm (z : Fin (m+2) → ℝ) (hz : ‖z‖ ≤ 1) : ‖pre z‖ ≤ 1 :=
    (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i ↦ (norm_le_pi_norm z i.castSucc).trans hz
  have hc (z : Fin (m+2) → ℝ) (hz : ‖z‖ ≤ 1) : (center (z l)).val = (z l + 1) / 2 := by
    have h := (norm_le_pi_norm z l).trans hz
    rw [Real.norm_eq_abs, abs_le] at h
    exact congrArg Subtype.val (projIcc_of_mem zero_le_one (by constructor <;> linarith :
      (z l + 1) / 2 ∈ Icc (0 : ℝ) 1))
  refine ⟨fun i z ↦ (center (z l), p i (pre z)), ⟨fun i ↦
    (continuous_projIcc.comp (by fun_prop)).prodMk ((hp.continuous i).comp
      (by unfold pre; fun_prop)),
    fun i ↦ Prod.ext rfl (hp.zero i), fun i j z hz ↦ Prod.ext rfl (hp.spine i j _ hz),
    ?_⟩, fun i z ↦ ⟨trivial, hw i _⟩⟩
  intro i j z w hz hw hn ho he
  obtain ⟨h1, h2⟩ := hp.inj i j (pre z) (pre w) hz hw (hm z hn) (hm w ho)
    (congrArg Prod.snd he)
  refine ⟨funext fun k ↦ Fin.lastCases ?_ (fun i ↦ congrFun h1 i) k, h2⟩
  have h3 : (center (z l)).val = (center (w l)).val :=
    congrArg (fun p : I × A ↦ p.1.val) he
  rw [hc z hn, hc w ho] at h3
  change z l = w l
  linarith

private theorem arc_in [T2Space A] [PathConnectedSpace A] [Nontrivial A]
    {a : A} {U : Set A} (h : U ∈ 𝓝 a) :
    ∃ f : I → A, Continuous f ∧ Injective f ∧ range f ⊆ U ∧ f 0 = a := by
  obtain ⟨b, hb⟩ := exists_ne a
  have : InjectivelyPathConnectedSpace A := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hb.symm
  have h0 : p ⁻¹' U ∈ 𝓝 (0 : I) :=
    p.continuous.continuousAt.preimage_mem_nhds (by rwa [p.source])
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp h0
  let d := min (r / 2) 1
  have hd : 0 < d := lt_min (half_pos hr) one_pos
  let φ (t : I) : I := ⟨d * t, by
    constructor
    · exact mul_nonneg hd.le t.property.1
    · exact (mul_le_of_le_one_right hd.le t.property.2).trans (min_le_right _ _)⟩
  refine ⟨p ∘ φ, p.continuous.comp (by unfold φ; fun_prop), hp.comp
    (fun x y e ↦ Subtype.ext (mul_left_cancel₀ hd.ne' (congrArg Subtype.val e))), ?_, ?_⟩
  · rintro _ ⟨t, rfl⟩
    apply hsub
    change dist (φ t) (0 : I) < r
    rw [Subtype.dist_eq, show ((0 : I) : ℝ) = 0 from rfl, dist_zero_right,
      Real.norm_of_nonneg (φ t).property.1]
    exact (mul_le_of_le_one_right hd.le t.property.2).trans_lt
      ((min_le_left _ _).trans_lt (half_lt_self hr))
  · simp [φ, show (⟨0, by simp⟩ : I) = 0 from rfl]

private def Q (A B : Type) [TopologicalSpace A] [TopologicalSpace B] :=
  {b : B | ∀ a : A, ¬ Regular (a, b)}

private theorem q_comp [T2Space A] [PathConnectedSpace A] [Nontrivial A]
    {b : B} (hb : b ∉ Q A B) :
    ∃ (V : Set B) (f : I × B → E), V ∈ 𝓝 b ∧ ContinuousOn f (univ ×ˢ V) ∧
      InjOn f (univ ×ˢ V) := by
  simp only [Q, mem_ofPred_eq, not_forall, not_not] at hb
  obtain ⟨a, U, g, hu, hg, hi⟩ := hb
  obtain ⟨T, ht, V, hv, hh⟩ := mem_nhds_prod_iff.mp hu
  obtain ⟨k, hk, hki, hkt, -⟩ := arc_in ht
  have hm : MapsTo (Prod.map k id) (univ ×ˢ V) U := fun z hz ↦
    hh ⟨hkt (mem_range_self _), hz.2⟩
  exact ⟨V, _, hv, hg.comp (hk.prodMap continuous_id).continuousOn hm,
    hi.comp (hki.prodMap injective_id).injOn hm⟩

private theorem regular_prod [T2Space A] [PathConnectedSpace A] [Nontrivial A]
    {a : A} {b : B} (ha : LinearAt a) (hb : b ∉ Q A B) : Regular (a, b) := by
  obtain ⟨V, f, hv, hf, hi⟩ := q_comp hb
  obtain ⟨U, g, hu, hg, hgi⟩ := ha
  have hm : MapsTo (Prod.map g id) (U ×ˢ V) (univ ×ˢ V) := fun z hz ↦ ⟨trivial, hz.2⟩
  exact ⟨_, _, prod_mem_nhds hu hv, hf.comp (hg.prodMap (continuousOn_id (s := V))) hm,
    hi.comp (hgi.prodMap (injective_id.injOn)) hm⟩

private theorem reg_not_P (hd : Dense {b : B | IsVertex b}) {a : A} {b : B}
    (h : Regular (a, b)) : a ∉ P A := by
  obtain ⟨U, f, hu, hf, hi⟩ := h
  obtain ⟨T, ht, V, hv, hh⟩ := mem_nhds_prod_iff.mp (interior_mem_nhds.mpr hu)
  intro ha
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff_nhds.mp ha _ ht
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp (hd b) _ hv
  exact no_triod_square hx' hy' (mem_interior_iff_mem_nhds.mp (hh ⟨hx, hy⟩)) f hf hi

/-! ## The nonregular points and the centres of books among them -/

private theorem inv_chart {f : ℝ → X} (hf : IsOpenEmbedding f) :
    ContinuousOn (invFun f) (range f) ∧ InjOn (invFun f) (range f) := by
  have he : EqOn (f ∘ invFun f) id (range f) := fun _ hx ↦ invFun_eq hx
  exact ⟨hf.isEmbedding.continuousOn_iff.mpr (continuousOn_id.congr he),
    fun x hx y hy h ↦ (he hx).symm.trans ((congrArg f h).trans (he hy))⟩

private theorem reg_arcs [T2Space X] (p : SymmetricProductSpace X 3)
    (ha : ∀ x ∈ pts p, ∀ W : Set X, IsOpen W → x ∈ W →
      ∃ J : ℝ → X, IsOpenEmbedding J ∧ range J ⊆ W ∧ J 0 = x) : Regular p := by
  classical
  obtain ⟨O, ho, hd⟩ := (pts_finite p).t2_separation
  choose J hj hjo hj0 using fun i : pts p ↦ ha i i.property _ (ho i).2 (ho i).1
  have := (pts_finite p).to_subtype
  let l := Finite.equivFin (pts p)
  let V (i : pts p) := range (J i)
  let u (i : pts p) (x : X) := ((l i).val : ℝ) + (center
    ((Homeomorph.unitBall (invFun (J i) x) : ℝ))).val / 2
  let g (x : X) := if h : ∃ i, x ∈ V i then u h.choose x else 0
  have he (i) (x) (hx : x ∈ V i) : g x = u i x := by
    have h : ∃ i, x ∈ V i := ⟨i, hx⟩
    have hi : h.choose = i := by
      by_contra hh
      exact disjoint_left.mp (hd h.choose.property i.property (Subtype.val_injective.ne hh))
        (hjo _ h.choose_spec) (hjo i hx)
    simp only [g, dite_eq_left h, hi]
  have hc (i) (x) (hx : x ∈ V i) : ContinuousAt g x := by
    have h : ContinuousAt (invFun (J i)) x := (inv_chart (hj i)).1.continuousAt
      ((hj i).isOpen_range.mem_nhds hx)
    have h1 : ContinuousAt (u i) x := by
      unfold u center
      apply ContinuousAt.add continuousAt_const
      apply ContinuousAt.div_const
      exact continuous_subtypeVal.continuousAt.comp (continuous_projIcc.continuousAt.comp
        (by fun_prop))
    exact h1.congr (Filter.Eventually.mono ((hj i).isOpen_range.mem_nhds hx)
      (fun y hy ↦ (he i y hy).symm))
  have hi : InjOn g (⋃ i, V i) := by
    intro x hx y hy h
    obtain ⟨i, hx⟩ := mem_iUnion.mp hx
    obtain ⟨j, hy⟩ := mem_iUnion.mp hy
    rw [he _ _ hx, he _ _ hy] at h
    have he' (i) (x) : u i x = ((l i).val : ℝ) +
        ((Homeomorph.unitBall (invFun (J i) x) : ℝ) + 1) / 4 := by
      unfold u center
      have hb := (Homeomorph.unitBall (invFun (J i) x)).property
      rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_lt] at hb
      rw [projIcc_of_mem _ (by constructor <;> linarith)]
      dsimp only
      ring
    rw [he', he'] at h
    have hx' := (Homeomorph.unitBall (invFun (J i) x)).property
    have hy' := (Homeomorph.unitBall (invFun (J j) y)).property
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_lt] at hx' hy'
    have hij : i = j := by
      apply l.injective
      apply Fin.ext
      by_contra hne
      rcases Nat.lt_or_gt_of_ne hne with h' | h'
      · have : ((l i).val : ℝ) + 1 ≤ (l j).val := by exact_mod_cast h'
        linarith
      · have : ((l j).val : ℝ) + 1 ≤ (l i).val := by exact_mod_cast h'
        linarith
    subst j
    exact (inv_chart (hj i)).2 hx hy (Homeomorph.unitBall.injective (Subtype.ext (by linarith)))
  obtain ⟨ψ, hψ, hψi⟩ := lineEmbeds_two
  have hm : pts p ⊆ ⋃ i, V i := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, 0, hj0 _⟩
  refine ⟨_, fun q ↦ ψ (images q g), (isOpen_subset (isOpen_iUnion
    fun i ↦ (hj i).isOpen_range)).mem_nhds hm, ?_, ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hψ.comp (continuous_images (A := Subtype.val) continuous_subtypeVal
      (k := fun _ ↦ g) fun q x hx ↦ ?_)
    obtain ⟨i, hx⟩ := mem_iUnion.mp (q.property hx)
    exact ContinuousAt.comp (g := g) (f := Prod.snd) (x := (q, x)) (hc i _ hx) continuousAt_snd
  · intro q hq q' hq' h
    exact pts_injective ((hi.image_eq_image_iff hq hq').mp (congrArg pts (hψi h)))

private theorem triple_eq_of_mem {p : SymmetricProductSpace X 3} {r x y : X}
    (hr : r ∈ pts p) (hx : x ∈ pts p) (hy : y ∈ pts p)
    (hrx : r ≠ x) (hry : r ≠ y) (hxy : x ≠ y) : pts p = {r, x, y} :=
  (eq_of_subset_of_ncard_le (insert_subset hr (insert_subset hx (singleton_subset_iff.mpr hy)))
    (by rw [ncard_eq_three.mpr ⟨r, x, y, hrx, hry, hxy, rfl⟩]; exact pts_ncard p)
    (pts_finite p)).symm

private theorem tri_or_pair [T1Space X] {p : SymmetricProductSpace X 3} {r : X} (hr : r ∈ pts p) :
    (∃ x, p = pair 1 r x) ∨ ∃ x y, r ≠ x ∧ r ≠ y ∧ x ≠ y ∧ pts p = {r, x, y} := by
  by_cases hs : pts p ⊆ {r}
  · exact Or.inl ⟨r, pts_injective (by
      rw [pts_pair, insert_eq_of_mem (mem_singleton r)]
      exact hs.antisymm (singleton_subset_iff.mpr hr))⟩
  obtain ⟨x, hx, hxr⟩ := not_subset.mp hs
  by_cases ht : pts p ⊆ {r, x}
  · exact Or.inl ⟨x, pts_injective (ht.antisymm (insert_subset hr (singleton_subset_iff.mpr hx)))⟩
  obtain ⟨y, hy, hy'⟩ := not_subset.mp ht
  have hyr : r ≠ y := fun h ↦ hy' (Or.inl h.symm)
  have hxy : x ≠ y := fun h ↦ hy' (Or.inr h.symm)
  exact Or.inr ⟨x, y, Ne.symm hxr, hyr, hxy, triple_eq_of_mem hr hx hy (Ne.symm hxr) hyr hxy⟩

private def bad (X : Type) [TopologicalSpace X] := {x : X | ¬ Regular x}

private def D (X : Type) [TopologicalSpace X] := closure {x : X | IsBookCenter 1 (bad X) x}

private theorem d_map {x : X} {U : Set X} (hu : U ∈ 𝓝 x) {f : X → A}
    (hf : ContinuousOn f U) (hi : InjOn f U) (hm : MapsTo f (bad X ∩ U) (bad A))
    (hx : x ∈ D X) : f x ∈ D A := by
  refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
  obtain ⟨y, ⟨hy, hy'⟩, hbook⟩ := mem_closure_iff_nhds.mp hx _
    (inter_mem ((hf.continuousAt hu).preimage_mem_nhds hv) (interior_mem_nhds.mpr hu))
  have hb := IsBookCenter.inter_nhds hbook (mem_interior_iff_mem_nhds.mp hy')
  exact ⟨_, hy, (hb.map (hf.mono inter_subset_right) (hi.mono inter_subset_right)).mono
    hm.image_subset⟩

private theorem d_homeo {x : X} (e : X ≃ₜ A) (h : x ∈ D X) : e x ∈ D A :=
  d_map univ_mem e.continuous.continuousOn e.injective.injOn
    (fun y hy h ↦ hy.1 ((reg_homeo e y).mp h)) h

private theorem d_bad : D X ⊆ bad X := by
  refine closure_minimal ?_ regular_open.isClosed_compl
  rintro x ⟨_, h, hm⟩
  exact h.zero 0 ▸ hm 0 0

section Graph

variable [T2Space X]

private theorem d_pair [PathConnectedSpace X] [Nontrivial X] {r : X} (hr : IsVertex r)
    (x : X) : pair 1 r x ∈ D (SymmetricProductSpace X 3) := by
  have h : wall₃ X ⊆ bad (SymmetricProductSpace X 3) := by
    refine closure_minimal ?_ regular_open.isClosed_compl
    rintro p hp ⟨U, f, hu, hf, hi⟩
    exact not_isBookCenter_of_injOn hf hi p
      ((IsBookCenter.inter_nhds hp hu).mono inter_subset_right)
  exact closure_mono (fun _ hb ↦ IsBookCenter.mono hb h) (pair_mem_core₃ hr x)

omit [T2Space X] in
private theorem pick_cont {W : Set (SymmetricProductSpace X 3)} {U : Set X}
    (hu : IsOpen U) {x : SymmetricProductSpace X 3 → X}
    (he : ∀ p ∈ W, pts p ∩ U = {x p}) : ContinuousOn x W := by
  rw [continuousOn_iff_continuous_domRestrict, continuous_def]
  intro V hv
  convert (isOpen_meets (n := 3) (hu.inter hv)).preimage
    (continuous_subtypeVal (p := (· ∈ W))) using 1
  ext p
  change x p ∈ V ↔ (pts p.val ∩ (U ∩ V)).Nonempty
  rw [← inter_assoc, he _ p.property]
  simp

private def ArcOff (L : Set X) :=
  ∀ x ∉ L, ∀ W : Set X, IsOpen W → x ∈ W →
    ∃ J : ℝ → X, IsOpenEmbedding J ∧ range J ⊆ W ∧ J 0 = x

private theorem d_subset {L : Set X} (hl : L.Finite) (ha : ArcOff L)
    {r : X} {p : SymmetricProductSpace X 3} (hu : pts p ⊆ (L \ {r})ᶜ)
    (h : p ∈ D (SymmetricProductSpace X 3)) : p ∈ range (pair 1 r) := by
  classical
  have hreg {q : SymmetricProductSpace X 3} (hq : pts q ⊆ (L \ {r})ᶜ) (hb : q ∈ bad _) :
      r ∈ pts q := by
    by_contra hr
    exact hb (reg_arcs q fun x hx ↦ ha _ fun hx' ↦ hq hx ⟨hx', fun he ↦ hr (he ▸ hx)⟩)
  have hr := hreg hu (d_bad h)
  rcases tri_or_pair hr with ⟨x, rfl⟩ | ⟨x, y, hrx, hry, hxy, he⟩
  · exact mem_range_self x
  have hx : x ∈ pts p := by simp [he]
  have hy : y ∈ pts p := by simp [he]
  obtain ⟨O, ho, hd⟩ := (pts_finite p).t2_separation
  obtain ⟨J, hj, hjo, hj0⟩ := ha x (fun h ↦ hu hx ⟨h, hrx.symm⟩) _ (ho x).2 (ho x).1
  obtain ⟨K, hk, hko, hk0⟩ := ha y (fun h ↦ hu hy ⟨h, hry.symm⟩) _ (ho y).2 (ho y).1
  have hrj : r ∉ range J := fun h ↦ disjoint_left.mp (hd hr hx hrx) (ho r).1 (hjo h)
  have hrk : r ∉ range K := fun h ↦ disjoint_left.mp (hd hr hy hry) (ho r).1 (hko h)
  have hdj : Disjoint (range J) (range K) := (hd hx hy hxy).mono hjo hko
  let U := {q : SymmetricProductSpace X 3 | pts q ⊆ (L \ {r})ᶜ} ∩
    ({q | (pts q ∩ range J).Nonempty} ∩ {q | (pts q ∩ range K).Nonempty})
  have hU : U ∈ 𝓝 p :=
    ((isOpen_subset (hl.sdiff.isClosed.isOpen_compl)).inter
      ((isOpen_meets hj.isOpen_range).inter (isOpen_meets hk.isOpen_range))).mem_nhds
        ⟨hu, ⟨x, hx, 0, hj0⟩, y, hy, 0, hk0⟩
  let W := bad (SymmetricProductSpace X 3) ∩ U
  have hW (q) (hq : q ∈ W) : ∃ u v, u ∈ range J ∧ v ∈ range K ∧
      pts q = {r, u, v} ∧ pts q ∩ range J = {u} ∧ pts q ∩ range K = {v} := by
    obtain ⟨⟨u, hu, huj⟩, v, hv, hvk⟩ := hq.2.2
    have huv : v ∉ range J := fun h ↦ disjoint_left.mp hdj h hvk
    have hvu : u ∉ range K := fun h ↦ disjoint_left.mp hdj huj h
    have ht := triple_eq_of_mem (hreg hq.2.1 hq.1) hu hv
      (fun h ↦ hrj (h ▸ huj)) (fun h ↦ hrk (h ▸ hvk)) (fun h ↦ hvu (h ▸ hvk))
    refine ⟨u, v, huj, hvk, ht, ?_, ?_⟩ <;> rw [ht] <;> ext z <;> simp only
      [mem_inter_iff, mem_insert_iff, mem_singleton_iff] <;> grind
  have : Nonempty X := ⟨r⟩
  choose! u v huj hvk ht hu' hv' using hW
  let f (q) : Fin 2 → ℝ := ![invFun J (u q), invFun K (v q)]
  have hf : ContinuousOn f W := by
    refine continuousOn_pi.mpr fun i ↦ ?_
    fin_cases i
    · exact (inv_chart hj).1.comp (pick_cont hj.isOpen_range hu') (fun _ h ↦ huj _ h)
    · exact (inv_chart hk).1.comp (pick_cont hk.isOpen_range hv') (fun _ h ↦ hvk _ h)
  have hi : InjOn f W := by
    intro q hq q' hq' h
    have h1 := (inv_chart hj).2 (huj _ hq) (huj _ hq') (congrFun h 0)
    have h2 := (inv_chart hk).2 (hvk _ hq) (hvk _ hq') (congrFun h 1)
    exact pts_injective (by rw [ht q hq, ht q' hq', h1, h2])
  obtain ⟨q, hq, hb⟩ := mem_closure_iff_nhds.mp h _ (interior_mem_nhds.mpr hU)
  exact (not_isBookCenter_of_injOn hf hi q
    (IsBookCenter.inter_nhds hb (mem_interior_iff_mem_nhds.mp hq))).elim

end Graph

/-! ## Approaching two nonregular points from a connected set of regular points

Near a pair {r, x} the configurations have either two entries near r or two near x.
In the mixed case we join the two connected sets of triples through a regular pair.
The two entries in the first cluster coalesce there and the other cluster can then
split into two entries.
-/

private def Touch (N : Set A) (x y : A) :=
  ∃ T : Set A, IsPreconnected T ∧ T ⊆ N ∧ (∀ z ∈ T, Regular z) ∧
    x ∈ closure T ∧ y ∈ closure T

private def Reach (x : A) : Prop := ∀ N ∈ 𝓝 x, ∃ W ∈ 𝓝 x,
  ∀ y ∈ W, ¬ Regular y → ∀ z ∈ W, ¬ Regular z → Touch N y z

private theorem reach_homeo (e : X ≃ₜ A) {p : X} (h : Reach p) : Reach (e p) := by
  intro N hn
  obtain ⟨W, hw, hW⟩ := h _ (e.continuous.continuousAt.preimage_mem_nhds hn)
  refine ⟨_, e.isOpenMap.image_mem_nhds hw, ?_⟩
  rintro _ ⟨y, hy, rfl⟩ hy' _ ⟨z, hz, rfl⟩ hz'
  obtain ⟨T, ht, htn, hr, h1, h2⟩ := hW _ hy (mt (reg_homeo e _).mpr hy') _ hz
    (mt (reg_homeo e _).mpr hz')
  refine ⟨_, ht.image e e.continuous.continuousOn, image_subset_iff.mpr htn, ?_,
    image_closure_subset_closure_image e.continuous (mem_image_of_mem _ h1),
    image_closure_subset_closure_image e.continuous (mem_image_of_mem _ h2)⟩
  rintro _ ⟨x, hx, rfl⟩
  exact (reg_homeo e x).mpr (hr x hx)

private theorem chamber [T2Space X] {U V W : Set X}
    (hu : IsPreconnected U) (hv : IsPreconnected V) (hw : IsPreconnected W)
    {N : Set (SymmetricProductSpace X 3)} {L : Set X} (ha : ArcOff L)
    (hn : ∀ u ∈ U, ∀ v ∈ V, ∀ w ∈ W, words (u, v, w) ∈ N)
    (hu' : U ⊆ Lᶜ) (hv' : V ⊆ Lᶜ) (hw' : W ⊆ Lᶜ)
    {p q : SymmetricProductSpace X 3} {x y z a b c : X}
    (hp : pts p = {x, y, z}) (hq : pts q = {a, b, c})
    (hx : x ∈ closure U) (hy : y ∈ closure V) (hz : z ∈ closure W)
    (ha' : a ∈ closure U) (hb : b ∈ closure V) (hc : c ∈ closure W) : Touch N p q := by
  refine ⟨_, (hu.prod (hv.prod hw)).image words words_cont.continuousOn, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨⟨i, j, k⟩, ⟨hi, hj, hk⟩, rfl⟩
    exact hn _ hi _ hj _ hk
  · rintro _ ⟨⟨i, j, k⟩, ⟨hi, hj, hk⟩, rfl⟩
    refine reg_arcs _ fun v h ↦ ha _ ?_
    rw [words_pts] at h
    rcases h with rfl | rfl | rfl
    exacts [hu' hi, hv' hj, hw' hk]
  · apply image_closure_subset_closure_image words_cont
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨(x, y, z), ⟨hx, hy, hz⟩, pts_injective ((words_pts _ _ _).trans hp.symm)⟩
  · apply image_closure_subset_closure_image words_cont
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨(a, b, c), ⟨ha', hb, hc⟩, pts_injective ((words_pts _ _ _).trans hq.symm)⟩

private theorem dir [T2Space X] [PathConnectedSpace X] [Nontrivial X] {r x : X}
    {U : Set X} (hn : U ∈ 𝓝 r) (hu : IsPathConnected U) (hx : x ∈ U) :
    ∃ T : Set X, IsPreconnected T ∧ T ⊆ U \ {r} ∧ r ∈ closure T ∧ x ∈ closure T := by
  have h (f : I → X) (hf : Continuous f) (hi : Injective f) (hs : range f ⊆ U)
      (h0 : f 0 = r) : IsPreconnected (f '' Ioi 0) ∧ f '' Ioi 0 ⊆ U \ {r} ∧
        r ∈ closure (f '' Ioi 0) ∧ f 1 ∈ closure (f '' Ioi 0) := by
    refine ⟨isPreconnected_Ioi.image f hf.continuousOn, ?_, ?_,
      subset_closure (mem_image_of_mem _ zero_lt_one)⟩
    · rintro _ ⟨t, ht, rfl⟩
      exact ⟨hs (mem_range_self _), fun he ↦ (ne_of_gt (show (0 : I) < t from ht))
          (hi (he.trans h0.symm))⟩
    · exact image_closure_subset_closure_image hf ⟨0, by
        rw [closure_Ioi' (show (Ioi (0 : I)).Nonempty from ⟨1, zero_lt_one⟩)]
        exact le_rfl, h0⟩
  by_cases he : r = x
  · obtain ⟨f, hf, hi, hs, h0⟩ := arc_in hn
    have hh := h f hf hi hs h0
    exact ⟨_, hh.1, hh.2.1, hh.2.2.1, he ▸ hh.2.2.1⟩
  have := isPathConnected_iff_pathConnectedSpace.mp hu
  have : InjectivelyPathConnectedSpace U := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  obtain ⟨f, hi⟩ := InjectivelyPathConnectedSpace.exists_injective_path
    (⟨r, mem_of_mem_nhds hn⟩ : U) ⟨x, hx⟩ (fun e ↦ he (congrArg Subtype.val e))
  have hh := h (Subtype.val ∘ f) (continuous_subtypeVal.comp f.continuous)
    (Subtype.val_injective.comp hi) (range_subset_iff.mpr fun t ↦ (f t).property)
    (congrArg Subtype.val f.source)
  exact ⟨_, hh.1, hh.2.1, hh.2.2.1, by simpa using hh.2.2.2⟩

private theorem word_nhds [T1Space X] {N : Set (SymmetricProductSpace X 3)} {r x y : X}
    (hn : N ∈ 𝓝 (words (r, x, y))) :
    ∃ U ∈ 𝓝 r, ∃ V ∈ 𝓝 x, ∃ W ∈ 𝓝 y,
      ∀ u ∈ U, ∀ v ∈ V, ∀ w ∈ W, words (u, v, w) ∈ N := by
  obtain ⟨U, hu, T, ht, h⟩ := mem_nhds_prod_iff.mp (words_cont.continuousAt.preimage_mem_nhds hn)
  obtain ⟨V, hv, W, hw, h'⟩ := mem_nhds_prod_iff.mp ht
  exact ⟨_, hu, _, hv, _, hw, fun _ h1 _ h2 _ h3 ↦ h ⟨h1, h' ⟨h2, h3⟩⟩⟩

private theorem small_pc [LocallyPathConnectedSpace X] {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ T : Set X, IsOpen T ∧ x ∈ T ∧ T ⊆ U ∧ IsPathConnected T := by
  obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨_, hvo.pathComponentIn x, mem_of_mem_nhds (pathComponentIn_mem_nhds
    (hvo.mem_nhds hx)), pathComponentIn_subset.trans hv, isPathConnected_pathComponentIn hx⟩

private theorem bad_of [T2Space X] {L U : Set X} (ha : ArcOff L) {r : X}
    (hu : U ⊆ (L \ {r})ᶜ) {q : SymmetricProductSpace X 3} (hq : pts q ⊆ U)
    (hb : ¬ Regular q) : r ∈ pts q := by
  by_contra hr
  exact hb (reg_arcs q fun x hx ↦ ha _ fun hx' ↦ hu (hq hx) ⟨hx', fun he ↦ hr (he ▸ hx)⟩)

private theorem touch_trans {x y z : A} {N : Set A}
    (hy : y ∈ N) (hr : Regular y) (h : Touch N x y) (h' : Touch N y z) : Touch N x z := by
  obtain ⟨T, ht, hn, hm, hx, hy'⟩ := h
  obtain ⟨S, hs, hn', hm', hy'', hz⟩ := h'
  have hi : IsPreconnected (insert y T) := ht.subset_closure (subset_insert _ _)
    (insert_subset hy' subset_closure)
  have hj : IsPreconnected (insert y S) := hs.subset_closure (subset_insert _ _)
    (insert_subset hy'' subset_closure)
  refine ⟨_, hi.union y (mem_insert y T) (mem_insert y S) hj,
    union_subset (insert_subset hy hn) (insert_subset hy hn'), ?_,
    closure_mono ((subset_insert _ _).trans subset_union_left) hx,
    closure_mono ((subset_insert _ _).trans subset_union_right) hz⟩
  rintro _ ((rfl | h) | (rfl | h))
  exacts [hr, hm _ h, hr, hm' _ h]

section Approach

variable [T2Space X] [LocallyPathConnectedSpace X] [PathConnectedSpace X] [Nontrivial X]
  {L : Set X} (hl : L.Finite) (ha : ArcOff L)

include hl ha in
private theorem reach_tri {r x y : X} (hx : x ∉ L) (hy : y ∉ L)
    (hrx : r ≠ x) (hry : r ≠ y) (hxy : x ≠ y)
    {p : SymmetricProductSpace X 3} (he : pts p = {r, x, y}) : Reach p := by
  intro N hn
  obtain ⟨R, hr, H, hh, K, hk, hm⟩ := word_nhds (r := r) (x := x) (y := y)
    (show N ∈ 𝓝 _ by rwa [show words (r, x, y) = p from pts_injective
      ((words_pts _ _ _).trans he.symm)])
  obtain ⟨G, J, hg, hj, hxg, hyj, hd⟩ := t2_separation hxy
  obtain ⟨U, hu, hru, hus, huc⟩ := small_pc
    (inter_mem hr (hl.sdiff.isClosed.isOpen_compl.mem_nhds (show r ∉ L \ {r} from
      fun h ↦ h.2 rfl)))
  obtain ⟨V, hv, hxv, hvs, hvc⟩ := small_pc
    (inter_mem hh (inter_mem (hg.mem_nhds hxg) ((hl.insert r).isClosed.isOpen_compl.mem_nhds
      (show x ∉ insert r L from fun h ↦ h.elim hrx.symm hx))))
  obtain ⟨W, hw, hyw, hws, hwc⟩ := small_pc
    (inter_mem hk (inter_mem (hj.mem_nhds hyj) ((hl.insert r).isClosed.isOpen_compl.mem_nhds
      (show y ∉ insert r L from fun h ↦ h.elim hry.symm hy))))
  let M := {q : SymmetricProductSpace X 3 | pts q ⊆ (L \ {r})ᶜ} ∩
    ({q | (pts q ∩ V).Nonempty} ∩ {q | (pts q ∩ W).Nonempty})
  have hM : M ∈ 𝓝 p :=
    ((isOpen_subset hl.sdiff.isClosed.isOpen_compl).inter
      ((isOpen_meets hv).inter (isOpen_meets hw))).mem_nhds
      ⟨by simp [he, insert_subset_iff, hx, hy], ⟨x, by simp [he], hxv⟩, y, by simp [he], hyw⟩
  have decomp (q) (hq : q ∈ M) (hb : ¬ Regular q) :
      ∃ v ∈ V, ∃ w ∈ W, pts q = {r, v, w} := by
    obtain ⟨⟨v, hv, hv'⟩, w, hw, hw'⟩ := hq.2
    exact ⟨v, hv', w, hw', triple_eq_of_mem (bad_of ha Subset.rfl hq.1 hb) hv hw
      (fun h ↦ (hvs hv').2.2 (Or.inl h.symm)) (fun h ↦ (hws hw').2.2 (Or.inl h.symm))
      (fun h ↦ disjoint_left.mp hd (hvs hv').2.1 (h ▸ (hws hw').2.1))⟩
  refine ⟨_, hM, fun q hq hb q' hq' hb' ↦ ?_⟩
  obtain ⟨v, hv, w, hw, h⟩ := decomp _ hq hb
  obtain ⟨v', hv', w', hw', h'⟩ := decomp _ hq' hb'
  obtain ⟨T, ht, hts, hrt, -⟩ := dir (hu.mem_nhds hru) huc hru
  exact chamber ht hvc.isConnected.isPreconnected hwc.isConnected.isPreconnected ha
    (fun u h1 v h2 w h3 ↦ hm u (hus (hts h1).1).1 v (hvs h2).1 w (hws h3).1)
    (fun _ h h' ↦ (hus (hts h).1).2 ⟨h', (hts h).2⟩)
    (fun _ h h' ↦ (hvs h).2.2 (Or.inr h')) (fun _ h h' ↦ (hws h).2.2 (Or.inr h'))
    h h' hrt (subset_closure hv) (subset_closure hw) hrt (subset_closure hv') (subset_closure hw')

include hl ha in
private theorem reach_pair {r x : X} (hx : x ∉ L) (hrx : r ≠ x) :
    Reach (pair 1 r x) := by
  intro N hn
  have h1 : words (r, r, x) = pair 1 r x := pts_injective (by simp [words_pts, pts_pair])
  have h2 : words (r, x, x) = pair 1 r x := pts_injective (by simp [words_pts, pts_pair])
  obtain ⟨R, hr, R', hr', H, hh, hm⟩ := word_nhds
    (show N ∈ 𝓝 (words (r, r, x)) by rwa [h1])
  obtain ⟨S, hs, K, hk, K', hk', hm'⟩ := word_nhds
    (show N ∈ 𝓝 (words (r, x, x)) by rwa [h2])
  obtain ⟨U, hu, hru, hus, huc⟩ := small_pc
    (inter_mem (inter_mem hr hr') (inter_mem hs (hl.sdiff.isClosed.isOpen_compl.mem_nhds
      (show r ∉ L \ {r} from fun h ↦ h.2 rfl))))
  obtain ⟨V, hv, hxv, hvs, hvc⟩ := small_pc
    (inter_mem hh (inter_mem (inter_mem hk hk') ((hl.insert r).isClosed.isOpen_compl.mem_nhds
      (show x ∉ insert r L from fun h ↦ h.elim hrx.symm hx))))
  have hvl : V ⊆ Lᶜ := fun _ h h' ↦ (hvs h).2.2 (Or.inr h')
  have hvc' := hvc.isConnected.isPreconnected
  let M := {q : SymmetricProductSpace X 3 | pts q ⊆ U ∪ V} ∩
    {q | (pts q ∩ V).Nonempty}
  have hM : M ∈ 𝓝 (pair 1 r x) :=
    ((isOpen_subset (hu.union hv)).inter (isOpen_meets hv)).mem_nhds
      ⟨by simp [pts_pair, insert_subset_iff, hru, hxv], x, by simp [pts_pair], hxv⟩
  have hd (q) (hq : q ∈ M) (hb : ¬ Regular q) :
      ∃ u ∈ U ∪ V, ∃ v ∈ V, pts q = {r, u, v} := by
    have hrq := bad_of ha (r := r) (U := U ∪ V)
      (fun _ h ↦ h.elim (fun h ↦ (hus h).2.2) (fun h h' ↦ hvl h h'.1)) hq.1 hb
    obtain ⟨v, hv, hv'⟩ := hq.2
    have hrv : r ≠ v := fun h ↦ (hvs hv').2.2 (Or.inl h.symm)
    by_cases hs : pts q ⊆ {r, v}
    · exact ⟨r, Or.inl hru, v, hv', by
          rw [insert_eq_of_mem (mem_insert r {v})]
          exact hs.antisymm (insert_subset hrq (singleton_subset_iff.mpr hv))⟩
    obtain ⟨u, hu, hne⟩ := not_subset.mp hs
    exact ⟨u, hq.1 hu, v, hv', triple_eq_of_mem hrq hu hv
      (fun h ↦ hne (Or.inl h.symm)) hrv (fun h ↦ hne (Or.inr h))⟩
  have dir' (u) (hu' : u ∈ U) :
      ∃ T : Set X, IsPreconnected T ∧ T ⊆ U ∧ T ⊆ Lᶜ ∧ r ∈ closure T ∧ u ∈ closure T := by
    obtain ⟨T, ht, hts, hrt, hut⟩ := dir (hu.mem_nhds hru) huc hu'
    exact ⟨T, ht, hts.trans sdiff_subset, fun _ h h' ↦
      (hus (hts h).1).2.2 ⟨h', (hts h).2⟩, hrt, hut⟩
  refine ⟨_, hM, fun q hq hb q' hq' hb' ↦ ?_⟩
  obtain ⟨u, hu, v, hv, h⟩ := hd _ hq hb
  obtain ⟨w, hw, z, hz, h'⟩ := hd _ hq' hb'
  have right {a b c d : X} {p p' : SymmetricProductSpace X 3}
      (he : pts p = {r, a, b}) (he' : pts p' = {r, c, d}) (ha' : a ∈ U ∪ V)
      (hb' : b ∈ V) (hc : c ∈ V) (hd : d ∈ V) : Touch N p p' := by
    rcases ha' with h | h
    · obtain ⟨T, ht, hts, htl, hrt, hat⟩ := dir' a h
      obtain ⟨i, -, hi⟩ := mem_closure_iff_nhds.mp hrt _ univ_mem
      have hi' := hus (hts hi)
      have hn' := hm i hi'.1.1 i hi'.1.2 b (hvs hb').1
      have hri : Regular (words (i, i, b)) := by
        refine reg_arcs _ fun j hj ↦ ha _ ?_
        rw [words_pts] at hj
        rcases hj with rfl | rfl | rfl
        exacts [htl hi, htl hi, hvl hb']
      refine touch_trans hn' hri ?_ ?_
      · exact chamber ht ht hvc' ha
          (fun i hi j hj k hk ↦ hm i (hus (hts hi)).1.1 j (hus (hts hj)).1.2 k (hvs hk).1)
          htl htl hvl he (words_pts i i b) hrt hat (subset_closure hb')
          (subset_closure hi) (subset_closure hi) (subset_closure hb')
      · exact chamber ht hvc' hvc' ha
          (fun i hi j hj k hk ↦ hm' i (hus (hts hi)).2.1 j (hvs hj).2.1.1 k (hvs hk).2.1.2)
          htl hvl hvl (show pts (words (i, i, b)) = {i, b, b} by simp [words_pts]) he'
          (subset_closure hi) (subset_closure hb') (subset_closure hb') hrt
          (subset_closure hc) (subset_closure hd)
    obtain ⟨T, ht, hts, htl, hrt, -⟩ := dir' r hru
    exact chamber ht hvc' hvc' ha
      (fun i hi j hj k hk ↦ hm' i (hus (hts hi)).2.1 j (hvs hj).2.1.1 k (hvs hk).2.1.2)
      htl hvl hvl he he' hrt (subset_closure h) (subset_closure hb')
      hrt (subset_closure hc) (subset_closure hd)
  rcases hw with hw | hw
  · rcases hu with hu | hu
    · obtain ⟨T, ht, hts, htl, hrt, hut⟩ := dir' u hu
      obtain ⟨T', ht', hts', htl', hrt', hwt⟩ := dir' w hw
      exact chamber ht ht' hvc' ha
        (fun i hi j hj k hk ↦ hm i (hus (hts hi)).1.1 j (hus (hts' hj)).1.2 k (hvs hk).1)
        htl htl' hvl (show pts q = {u, r, v} by rw [h, insert_comm]) h'
        hut hrt' (subset_closure hv) hrt hwt (subset_closure hz)
    obtain ⟨T, ht, htn, hr, ha, hb⟩ := right h' h (Or.inl hw) hz hu hv
    exact ⟨T, ht, htn, hr, hb, ha⟩
  exact right h h' hu hv hw hz

end Approach

/-! ## Dimension obstructions and the local structure of D -/

private theorem lineI : ∃ f : ℝ → I, Continuous f ∧ Injective f := by
  let e := Homeomorph.unitBall (E := ℝ)
  let f (x : ℝ) : I := ⟨((e x).val + 1) / 2, by
    have h := (e x).property
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_lt] at h
    constructor <;> linarith⟩
  exact ⟨f, by unfold f; fun_prop, fun _ _ h ↦ e.injective (Subtype.ext (add_right_cancel
    ((div_left_inj₀ (by norm_num : (2 : ℝ) ≠ 0)).mp (congrArg Subtype.val h))))⟩

private theorem lower_dim (f : E → ℝ × ℝ) (hf : Continuous f) (hi : Injective f) : False := by
  let g (x : Sphere 4) := f ![x.val 0, x.val 1, x.val 2]
  have hc (i : Fin 5) : Continuous fun x : Sphere 4 ↦ x.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  have hg : Continuous g := hf.comp (continuous_pi fun i ↦ by
    fin_cases i
    exacts [hc 0, hc 1, hc 2])
  obtain ⟨x, hx, he⟩ := bu (fun x ↦ ![(g x).1, (g x).2, x.val 3])
    (continuous_pi fun i ↦ by fin_cases i; exacts [hg.fst, hg.snd, hc 3])
  have h := hi (show g x = g (antipode x) from Prod.ext (congrFun he 0) (congrFun he 1))
  have aux {r : ℝ} (h : r = -r) : r = 0 := by linarith
  have h0 : x.val 0 = 0 := aux (congrFun h 0)
  have h1 : x.val 1 = 0 := aux (congrFun h 1)
  have h2 : x.val 2 = 0 := aux (congrFun h 2)
  have h3 : x.val 3 = 0 := aux (congrFun he 2)
  have hs := x.property
  simp [Fin.sum_univ_succ, h0, h1, h2, h3, hx] at hs

private theorem no_square_real {f : I × I → ℝ} (hf : Continuous f) (hi : Injective f) : False := by
  obtain ⟨g, hg, hgi⟩ := lineI
  refine lower_dim (fun x ↦ (f (g (x 0), g (x 1)), x 2)) (by fun_prop) ?_
  intro x y he
  have h := hi (congrArg Prod.fst he)
  funext i
  fin_cases i
  exacts [hgi (congrArg Prod.fst h), hgi (congrArg Prod.snd h), congrArg Prod.snd he]

private theorem no_square_graph {L : Set X} (hl : L.Finite) (ha : ArcOff L)
    {f : I × I → X} (hf : Continuous f) (hi : Injective f) : False := by
  have : Infinite I := (Icc_infinite (show (0 : ℝ) < 1 from zero_lt_one)).to_subtype
  obtain ⟨z, hz⟩ := (hl.preimage hi.injOn).exists_notMem
  obtain ⟨J, hj, -, hj0⟩ := ha _ hz univ isOpen_univ trivial
  obtain ⟨S, hs, T, ht, hm⟩ := mem_nhds_prod_iff.mp (hf.continuousAt.preimage_mem_nhds
    (hj.isOpen_range.mem_nhds ⟨_, hj0⟩))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨g, hg, hgi, hgs, -⟩ := arc_in hs
  obtain ⟨k, hk, hki, hkt, -⟩ := arc_in ht
  have h (p : I × I) : f (g p.1, k p.2) ∈ range J :=
    hm ⟨hgs (mem_range_self _), hkt (mem_range_self _)⟩
  exact no_square_real ((inv_chart hj).1.comp_continuous (hf.comp (hg.prodMap hk)) h)
    fun p q hpq ↦ (hgi.prodMap hki) (hi ((inv_chart hj).2 (h p) (h q) hpq))

private def Thin (S : Set A) :=
  ∀ (f : I × I → A), Continuous f → Injective f → range f ⊆ S → False

private theorem thin_near [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X]
    [PathConnectedSpace X] [Nontrivial X] {L : Set X} (hl : L.Finite)
    (ha : ArcOff L) (r : X) (e : SymmetricProductSpace X 3 ≃ₜ A) :
    ∃ U ∈ 𝓝 (e (pair 1 r r)), Thin (D A ∩ U) ∧
      ∀ x ∈ U, ¬ Regular x → ¬ Reach x → x = e (pair 1 r r) := by
  let W := {p : SymmetricProductSpace X 3 | pts p ⊆ (L \ {r})ᶜ}
  have hW : W ∈ 𝓝 (pair 1 r r) := (isOpen_subset hl.sdiff.isClosed.isOpen_compl).mem_nhds
    (by simp [pts_pair])
  refine ⟨_, e.isOpenMap.image_mem_nhds hW, ?_, ?_⟩
  · intro f hf hi hm
    have hh (z) : e.symm (f z) ∈ range (pair 1 r) := by
      obtain ⟨hd, p, hp, he⟩ := hm (mem_range_self z)
      have hw : e.symm (f z) ∈ W := by rwa [← he, e.symm_apply_apply]
      exact d_subset hl ha hw (d_homeo e.symm hd)
    choose g hg using hh
    have hp := ((continuous_pair (n := 1) r).isClosedEmbedding (pair_injective _)).isEmbedding
    exact no_square_graph hl ha (hp.continuous_iff.mpr
      ((e.symm.continuous.comp hf).congr fun z ↦ (hg z).symm))
      fun x y h ↦ hi (e.symm.injective (by rw [← hg, ← hg, h]))
  · rintro _ ⟨p, hp, rfl⟩ h hr
    have hm := bad_of ha Subset.rfl hp (mt (reg_homeo e p).mpr h)
    have ha' (x) (hx : x ∈ pts p) (hne : r ≠ x) : x ∉ L :=
      fun h ↦ hp hx ⟨h, hne.symm⟩
    rcases tri_or_pair hm with ⟨x, rfl⟩ | ⟨x, y, h1, h2, h3, he⟩
    · by_cases he : r = x
      · rw [he]
      exact (hr (reach_homeo e (reach_pair hl ha (ha' x (Or.inr rfl) he) he))).elim
    exact (hr (reach_homeo e (reach_tri hl ha (ha' x (by simp [he]) h1)
      (ha' y (by simp [he]) h2) h1 h2 h3 he))).elim

private theorem dense_factor [T2Space X] [PathConnectedSpace X] [Nontrivial X]
    [T2Space A] [CompactSpace A] [MetrizableSpace A] [ConnectedSpace A] [LocallyConnectedSpace A]
    [T2Space B] [CompactSpace B] [MetrizableSpace B] [ConnectedSpace B] [LocallyConnectedSpace B]
    (e : SymmetricProductSpace X 3 ≃ₜ A × B) :
    Dense {a : A | IsVertex a} ∨ Dense {b : B | IsVertex b} := by
  classical
  by_contra! h
  obtain ⟨ha, hb⟩ := h
  obtain ⟨a, ha⟩ := not_forall.mp (show ¬ ∀ a, a ∈ P A from ha)
  obtain ⟨b, hb⟩ := not_forall.mp (show ¬ ∀ b, b ∈ P B from hb)
  obtain ⟨U, f, hu, hf, hi⟩ := linear_of_not_P ha
  obtain ⟨V, g, hv, hg, hj⟩ := linear_of_not_P hb
  obtain ⟨z, hz⟩ := surjective_tuple (e.symm (a, b))
  obtain ⟨N, hn, hno, hz'⟩ := mem_nhds_iff.mp ((e.continuous.comp continuous_tuple).continuousAt
    (x := z) |>.preimage_mem_nhds (show U ×ˢ V ∈ 𝓝 _ by
      rw [comp_apply, hz, e.apply_symm_apply]; exact prod_mem_nhds hu hv))
  obtain ⟨W, hw, hW⟩ := isOpen_pi_iff'.mp hno z hz'
  have inf (i) : (W i).Infinite := by
    obtain ⟨k, -, hki, hk, -⟩ := arc_in ((hw i).1.mem_nhds (hw i).2)
    obtain ⟨l, -, hli⟩ := lineI
    exact (infinite_range_of_injective (hki.comp hli)).mono
      ((range_comp_subset_range _ _).trans hk)
  obtain ⟨y, hy, hy'⟩ := exists_injective_mem inf
  obtain ⟨O, ho, hd⟩ := (finite_range y).t2_separation
  choose k hk hki hks hk0 using fun i ↦ arc_in
    (inter_mem ((hw i).1.mem_nhds (hy' i)) ((ho (y i)).2.mem_nhds (ho _).1))
  obtain ⟨l, hl, hli⟩ := lineI
  let J (i) := k i ∘ l
  have hJ (i) (t) : J i t ∈ W i ∩ O (y i) := hks i (mem_range_self _)
  have hd' : Pairwise fun i j ↦ Disjoint (range (J i)) (range (J j)) := by
    intro i j h
    exact (hd (mem_range_self i) (mem_range_self j) (hy.ne h)).mono
      (range_subset_iff.mpr fun _ ↦ (hJ _ _).2) (range_subset_iff.mpr fun _ ↦ (hJ _ _).2)
  let φ (x : E) := e (tuple fun i ↦ J i (x i))
  have hφ : Continuous φ := e.continuous.comp (continuous_tuple.comp
    (continuous_pi fun i ↦ ((hk i).comp hl).comp (continuous_apply i)))
  have hφi : Injective φ := e.injective.comp
    (injective_tuple (J := J) (fun i ↦ (hki i).comp hli) hd')
  have hm (x) : φ x ∈ U ×ˢ V := hn (hW fun i _ ↦ (hJ _ _).1)
  exact lower_dim (fun x ↦ ((f (φ x).1).val, (g (φ x).2).val))
    ((continuous_subtypeVal.comp (hf.comp_continuous hφ.fst fun x ↦ (hm x).1)).prodMk
      (continuous_subtypeVal.comp (hg.comp_continuous hφ.snd fun x ↦ (hm x).2)))
    fun x y h ↦ hφi (Prod.ext (hi (hm x).1 (hm y).1 (Subtype.ext (congrArg Prod.fst h)))
      (hj (hm x).2 (hm y).2 (Subtype.ext (congrArg Prod.snd h))))

/-! ## How triods restrict the nonregular locus of a product -/

private def Sparse (S : Set X) :=
  ∀ f : I → X, Continuous f → Injective f → range f ⊆ S → False

private theorem sparse_const [T2Space A] [PathConnectedSpace X] {S : Set A} (hs : Sparse S)
    {f : X → A} (hf : Continuous f) (hm : range f ⊆ S) (x y : X) : f x = f y := by
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range hf)
  have : InjectivelyPathConnectedSpace (range f) :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  by_contra h
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path
    (rangeFactorization f x) (rangeFactorization f y) (fun h' ↦ h (congrArg Subtype.val h'))
  exact hs _ (continuous_subtypeVal.comp p.continuous)
    (Subtype.val_injective.comp hp) (range_subset_iff.mpr fun t ↦ hm (p t).property)

private noncomputable def avg (s t : I) : I :=
  ⟨(s.val + t.val) / 2, by constructor <;> linarith [s.property.1, t.property.1,
    s.property.2, t.property.2]⟩

private theorem avg_inj (s : I) : Injective (avg s) :=
  fun _ _ h ↦ Subtype.ext (add_left_cancel ((div_left_inj₀ (by norm_num : (2 : ℝ) ≠ 0)).mp
    (congrArg Subtype.val h)))

private theorem avg_cont (s : I) : Continuous (avg s) := by unfold avg; fun_prop

private theorem avg_swap (s t : I) : avg s t = avg t s := Subtype.ext (by simp [avg, add_comm])

private theorem sparse_P [T2Space B] [PathConnectedSpace B] [Nontrivial B]
    (hd : Dense {b : B | IsVertex b}) {U : Set A} {V : Set B} {b : B} (hv : V ∈ 𝓝 b)
    (ht : Thin (D (A × B) ∩ (U ×ˢ V))) : Sparse (P A ∩ U) := by
  intro f hf hi hm
  obtain ⟨g, hg, hgi, hgs, -⟩ := arc_in hv
  let j := f ∘ avg (center 0)
  have hj : Continuous j := hf.comp (avg_cont _)
  refine ht _ (hj.prodMap hg) ((hi.comp (avg_inj _)).prodMap hgi) ?_
  rintro _ ⟨⟨s, t⟩, rfl⟩
  refine ⟨?_, (hm (mem_range_self _)).2, hgs (mem_range_self _)⟩
  let w (z : B) := (j s, z)
  have hw : Continuous w := continuous_const.prodMk continuous_id
  suffices g t ∈ closure {z : B | IsVertex z} by
    refine closure_minimal (s := {z : B | IsVertex z}) (t := w ⁻¹' D (A × B)) ?_
      (isClosed_closure.preimage hw) this
    intro y hy
    have h := (step_book (vertex_book hy)).map
      (((hf.comp (avg_cont s)).prodMap continuous_id).continuousOn)
      (((hi.comp (avg_inj s)).prodMap injective_id).injOn)
    change (j s, y) ∈ D (A × B)
    unfold j
    rw [comp_apply, avg_swap]
    apply subset_closure
    refine h.mono ?_
    rintro _ ⟨z, -, rfl⟩ hr
    exact reg_not_P hd hr (hm (mem_range_self _)).1
  exact hd _

private theorem arc_open {a : A} (ha : LinearAt a) {p : I → A} (hp : Continuous p)
    (hi : Injective p) {t : I} (ht : 0 < t) (ht' : t < 1) (he : p t = a) :
    range p ∈ 𝓝 a := by
  subst a
  obtain ⟨U, f, hu, hf, hfi⟩ := ha
  obtain ⟨O, ho, hO, htO⟩ := mem_nhds_iff.mp (hp.continuousAt.preimage_mem_nhds hu)
  obtain ⟨V, hv, hvO⟩ := isOpen_induced_iff.mp hO
  have hV : t.val ∈ V := by change t ∈ Subtype.val ⁻¹' V; rwa [hvO]
  obtain ⟨l, hl, hls, hl0⟩ := exists_line (hv.inter (isOpen_Ioo (a := 0) (b := 1))) ⟨hV, ht, ht'⟩
  let j (x : ℝ) : I := ⟨l x, (hls (mem_range_self x)).2.1.le, (hls (mem_range_self x)).2.2.le⟩
  have hj : Continuous j := hl.continuous.subtype_mk _
  have hji : Injective j := fun x y h ↦ hl.injective (congrArg Subtype.val h)
  have hj0 : j 0 = t := Subtype.ext hl0
  have hm (x) : p (j x) ∈ U := ho (by rw [← hvO]; exact (hls (mem_range_self x)).1)
  let g (x : ℝ) := (f (p (j x))).val
  have hg : Continuous g := continuous_subtypeVal.comp (hf.comp_continuous (hp.comp hj) hm)
  have hgi : Injective g := fun x y h ↦ hji (hi (hfi (hm x) (hm y) (Subtype.ext h)))
  have hr : range g ∈ 𝓝 (g 0) := by
    rcases hg.strictMono_of_inj hgi with h | h
    · exact mem_of_superset (Icc_mem_nhds (h (show (-1 : ℝ) < 0 by norm_num)) (h one_pos))
        ((intermediate_value_Icc (by norm_num) hg.continuousOn).trans (image_subset_range _ _))
    · exact mem_of_superset (Icc_mem_nhds (h one_pos) (h (show (-1 : ℝ) < 0 by norm_num)))
        ((intermediate_value_Icc' (by norm_num) hg.continuousOn).trans (image_subset_range _ _))
  have hr' : range g ∈ 𝓝 (f (p t)).val := by rwa [show (f (p t)).val = g 0 by simp [g, hj0]]
  filter_upwards [hu, (continuous_subtypeVal.continuousAt.comp
    (hf.continuousAt hu)).preimage_mem_nhds hr'] with x hx hx'
  obtain ⟨s, hs⟩ := hx'
  exact ⟨j s, hfi (hm s) hx (Subtype.ext hs)⟩

private theorem good_arm {S U : Set A} (hs : Sparse (S ∩ U))
    {p : I → A} (hp : Continuous p) (hi : Injective p) {N : Set A}
    (hn : N ∈ 𝓝 (p 0)) (hu : U ∈ 𝓝 (p 0)) :
    ∃ t : I, 0 < t ∧ t < 1 ∧ p t ∈ N ∧ p t ∉ S := by
  by_contra h
  push Not at h
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  let W := (p ⁻¹' (N ∩ U)) ∩ Iio 1
  have hw : W ∈ 𝓝 (0 : I) := inter_mem
    (hp.continuousAt.preimage_mem_nhds (inter_mem hn hu)) (gt_mem_nhds zero_lt_one)
  have h0 : (0 : I) ∈ closure (Ioi 0) := by
    rw [closure_Ioi' (show (Ioi (0 : I)).Nonempty from ⟨1, zero_lt_one⟩)]
    exact le_rfl
  have hn' := mem_closure_iff_nhds.mp h0 _ (interior_mem_nhds.mpr hw)
  obtain ⟨r, hr, hr'⟩ := hn'
  obtain ⟨f, hf, hfi, hfs, -⟩ := arc_in (inter_mem
    (show W ∈ 𝓝 r from mem_interior_iff_mem_nhds.mp hr) (lt_mem_nhds hr'))
  refine hs (p ∘ f) (hp.comp hf) (hi.comp hfi) ?_
  rintro _ ⟨z, rfl⟩
  have hz := hfs (mem_range_self z)
  exact ⟨h _ hz.2 hz.1.2 hz.1.1.1, hz.1.1.2⟩

section Factors

variable [T2Space A] [CompactSpace A] [MetrizableSpace A] [PathConnectedSpace A]
  [LocallyConnectedSpace A] [Nontrivial A]
  {U : Set A} {V : Set B} {a : A} {b : B}

omit [Nontrivial A] in
private theorem not_reach (hd : Dense {y : B | IsVertex y}) (hs : Sparse (P A ∩ U))
    (hu : U ∈ 𝓝 a) (ha : IsVertex a) (hb : b ∈ Q A B) : ¬ Reach (a, b) := by
  intro h
  have ha' : a ∈ P A := subset_closure ha
  obtain ⟨p, hp, hi, h0, hdis⟩ := ha
  have he : a ≠ p 0 1 := fun he ↦ zero_ne_one (hi _ ((h0 _).trans he))
  obtain ⟨N, hn, hT⟩ := h _ (continuous_fst.continuousAt.preimage_mem_nhds
    (show {p 0 1}ᶜ ∈ 𝓝 a from isOpen_compl_singleton.mem_nhds he))
  have hN : {x | (x, b) ∈ N} ∈ 𝓝 a :=
    (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds hn
  have good (i) := good_arm hs (hp i) (hi i) (by rwa [h0] : {x | (x, b) ∈ N} ∈ 𝓝 (p i 0))
    (by rwa [h0])
  obtain ⟨t, ht, ht', htn, htp⟩ := good 0
  obtain ⟨s, hs, _, hsn, _⟩ := good 1
  obtain ⟨T, htconn, hts, hreg, htcl, hscl⟩ := hT _ htn (hb _) _ hsn (hb _)
  have ho := arc_open (linear_of_not_P htp) (hp 0) (hi 0) ht ht' rfl
  let G : Set (A × B) := Prod.fst ⁻¹' range (p 0)
  have hgc : IsClosed G := (isCompact_range (hp 0)).isClosed.preimage continuous_fst
  have hgi : (T ∩ interior G).Nonempty := by
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff_nhds.mp htcl _
      (interior_mem_nhds.mpr (continuous_fst.continuousAt.preimage_mem_nhds ho))
    exact ⟨q, hq', hq⟩
  have hsub : T ⊆ interior G := by
    apply htconn.subset_of_closure_inter_subset isOpen_interior hgi
    rintro ⟨x, y⟩ ⟨hx, hx'⟩
    obtain ⟨v, hv⟩ : x ∈ range (p 0) := closure_minimal interior_subset hgc hx
    have hv0 : 0 < v := lt_of_le_of_ne bot_le (fun h ↦ reg_not_P hd (hreg _ hx')
      (by rwa [← hv, ← h, h0]))
    have hv1 : v < 1 := lt_of_le_of_ne le_top (fun h ↦ hts hx' (by
      change x = p 0 1
      rw [← hv, h]))
    exact mem_interior_iff_mem_nhds.mpr (continuous_fst.continuousAt.preimage_mem_nhds
      (arc_open (linear_of_not_P (reg_not_P hd (hreg _ hx'))) (hp 0) (hi 0) hv0 hv1 hv))
  obtain ⟨v, hv⟩ : p 1 s ∈ range (p 0) :=
    closure_minimal (hsub.trans interior_subset) hgc hscl
  exact hs.ne' ((hdis 1 0 s v hv.symm).resolve_left (by decide))

omit [T2Space A] [PathConnectedSpace A] [Nontrivial A] [CompactSpace A] [MetrizableSpace A]
  [LocallyConnectedSpace A] in
private theorem not_q_open {b : B} (hb : b ∉ Q A B) : (Q A B)ᶜ ∈ 𝓝 b := by
  simp only [Q, mem_ofPred_eq, not_forall, not_not] at hb
  obtain ⟨a, ha⟩ := hb
  filter_upwards [(regular_open.preimage (continuous_const.prodMk continuous_id :
    Continuous fun y : B ↦ (a, y))).mem_nhds ha] with y hy h
  exact h a hy

private theorem d_in_q (hs : Sparse (P A ∩ U)) (hu : U ∈ 𝓝 a)
    (h : (a, b) ∈ D (A × B)) : b ∈ Q A B := by
  by_contra hb
  obtain ⟨V, f, hv, hf, hi⟩ := q_comp hb
  obtain ⟨⟨x, y⟩, hxy, hc⟩ := mem_closure_iff_nhds.mp h _
    (interior_mem_nhds.mpr (prod_mem_nhds hu (inter_mem hv (not_q_open hb))))
  obtain ⟨β, hβ, hm⟩ := IsBookCenter.inter_nhds hc (mem_interior_iff_mem_nhds.mp hxy)
  have hx (i z) : (β i z).1 ∈ P A ∩ U := by
    obtain ⟨hbad, hu, -, hq⟩ := hm i z
    exact ⟨by_contra fun hh ↦ hbad (regular_prod (linear_of_not_P hh) hq), hu⟩
  have hxe (i z) : (β i z).1 = x :=
    (sparse_const hs (hβ.continuous i).fst (range_subset_iff.mpr (hx i)) z 0).trans
      (congrArg Prod.fst (hβ.zero i))
  have hy : IsBookCenter 1 V y := by
    refine ⟨fun i z ↦ (β i z).2, ⟨fun i ↦ (hβ.continuous i).snd,
      fun i ↦ congrArg Prod.snd (hβ.zero i),
      fun i j z hz ↦ congrArg Prod.snd (hβ.spine i j z hz), ?_⟩, fun i z ↦ (hm i z).2.2.1⟩
    intro i j z w hz hw hn hn' he
    exact hβ.inj i j z w hz hw hn hn' (Prod.ext ((hxe i z).trans (hxe j w).symm) he)
  exact not_isBookCenter_of_injOn hf hi _ (step_book hy)

private theorem q_acc (ha : a ∉ P A) (h : (a, b) ∈ D (A × B))
    (hv : V ∈ 𝓝 b) : ∃ z ∈ V, z ∈ Q A B ∧ z ≠ b := by
  by_contra! h'
  obtain ⟨S, f, hs, hf, hi⟩ := linear_of_not_P ha
  let T := (S ∩ (P A)ᶜ) ×ˢ V
  have ht : T ∈ 𝓝 (a, b) := prod_mem_nhds
    (inter_mem hs (isClosed_closure.isOpen_compl.mem_nhds ha)) hv
  obtain ⟨p, hp, hh⟩ := mem_closure_iff_nhds.mp h _ (interior_mem_nhds.mpr ht)
  have hb := IsBookCenter.inter_nhds hh (mem_interior_iff_mem_nhds.mp hp)
  have he (p : A × B) (hp : p ∈ bad (A × B) ∩ T) : p.2 = b := by
    refine h' _ hp.2.2 ?_
    by_contra hq
    exact hp.1 (regular_prod (linear_of_not_P hp.2.1.2) hq)
  let φ (p : A × B) : Fin 2 → ℝ := fun _ ↦ (f p.1).val
  refine not_isBookCenter_of_injOn (ψ := φ) ?_ ?_ p hb
  · exact continuousOn_pi.mpr fun _ ↦ continuous_subtypeVal.comp_continuousOn
      (hf.comp continuous_fst.continuousOn fun _ h ↦ h.2.1.1)
  · intro p hp q hq hh
    exact Prod.ext (hi hp.2.1.1 hq.2.1.1 (Subtype.ext (congrFun hh 0)))
      ((he p hp).trans (he q hq).symm)

/-- An injection moving a given s to a point depending only on t. Varying t gives the
same target arc for all s, even when s is an endpoint. -/
private noncomputable def slide (s t x : I) : I :=
  ⟨(1 + t.val + x.val - s.val) / 3, by
    constructor <;> linarith [s.property.1, t.property.1, s.property.2, t.property.2,
      x.property.1, x.property.2]⟩

private theorem slide_cont (s t : I) : Continuous (slide s t) := by unfold slide; fun_prop

private theorem slide_inj (s t : I) : Injective (slide s t) :=
  fun _ _ h ↦ Subtype.ext (add_left_cancel (sub_left_inj.mp
    ((div_left_inj₀ (by norm_num : (3 : ℝ) ≠ 0)).mp (congrArg Subtype.val h))))

private theorem slide_self (s t : I) : slide s t s = slide 0 0 t :=
  Subtype.ext (by simp [slide])

omit [CompactSpace A] [MetrizableSpace A] [LocallyConnectedSpace A] in
private theorem sparse_projection (hu : U ∈ 𝓝 a) (ht : Thin (D (A × B) ∩ (U ×ˢ V)))
    {W : Set A} (ho : IsOpen W) {f : A → I} (hf : ContinuousOn f W) (hi : InjOn f W) :
    Sparse (Prod.snd '' (D (A × B) ∩ (W ×ˢ V))) := by
  obtain ⟨k, hk, hki, hks, -⟩ := arc_in hu
  intro g hg hgi hm
  let j := k ∘ slide 0 0
  refine ht _ ((hk.comp (slide_cont 0 0)).prodMap hg)
    ((hki.comp (slide_inj 0 0)).prodMap hgi) ?_
  rintro _ ⟨⟨s, t⟩, rfl⟩
  obtain ⟨⟨x, y⟩, ⟨hd, hx, hy⟩, he⟩ := hm (mem_range_self t)
  change y = g t at he
  subst y
  refine ⟨?_, hks (mem_range_self _), hy⟩
  let l := k ∘ slide (f x) s ∘ f
  have hl : ContinuousOn l W := (hk.comp (slide_cont _ _)).comp_continuousOn hf
  have hli : InjOn l W := (hki.comp (slide_inj _ _)).injOn.comp hi (mapsTo_univ _ _)
  have hw : W ×ˢ (univ : Set B) ∈ 𝓝 (x, g t) := prod_mem_nhds (ho.mem_nhds hx) univ_mem
  have hD := d_map hw (hl.prodMap continuousOn_id) (hli.prodMap injective_id.injOn)
    (fun p hp h ↦ hp.1 (regular_prod ⟨_, f, ho.mem_nhds hp.2.1, hf, hi⟩
      (fun hq ↦ hq (l p.1) h))) hd
  change (k (slide (f x) s (f x)), g t) ∈ D _ at hD
  rw [slide_self] at hD
  exact hD

omit [CompactSpace A] [MetrizableSpace A] [LocallyConnectedSpace A] in
private theorem d_non_linear [T2Space B] (hu : U ∈ 𝓝 a) (hv : V ∈ 𝓝 b)
    (ht : Thin (D (A × B) ∩ (U ×ˢ V))) (hc : IsBookCenter 0 (D (A × B)) (a, b)) :
    ¬ LinearAt a := by
  rintro ⟨S, f, hs, hf, hi⟩
  have hW : interior S ∈ 𝓝 a := interior_mem_nhds.mpr hs
  have hsp := sparse_projection hu ht isOpen_interior (hf.mono interior_subset)
    (hi.mono interior_subset)
  obtain ⟨β, hβ, hm⟩ := hc.inter_nhds (prod_mem_nhds hW hv)
  have hconst (i z) : (β i z).2 = b :=
    (sparse_const hsp (hβ.continuous i).snd
      (range_subset_iff.mpr fun w ↦ mem_image_of_mem _ (hm i w)) z 0).trans
        (congrArg Prod.snd (hβ.zero i))
  let T := S ×ˢ ({b} : Set B)
  have hb : IsBookCenter 0 T (a, b) :=
    ⟨β, hβ, fun i z ↦ ⟨interior_subset (hm i z).2.1, hconst i z⟩⟩
  let φ (p : A × B) : Fin (0 + 1) → ℝ := fun _ ↦ (f p.1).val
  refine not_isBookCenter_of_injOn (ψ := φ) ?_ ?_ _ hb
  · exact continuousOn_pi.mpr fun _ ↦ continuous_subtypeVal.comp_continuousOn
      (hf.comp continuous_fst.continuousOn fun _ h ↦ h.1)
  · intro p hp q hq hh
    exact Prod.ext (hi hp.1 hq.1 (Subtype.ext (congrFun hh 0)))
      ((mem_singleton_iff.mp hp.2).trans (mem_singleton_iff.mp hq.2).symm)

private theorem product_contra [T2Space B] [PathConnectedSpace B] [Nontrivial B]
    (hd : Dense {y : B | IsVertex y})
    (hc : IsBookCenter 0 (D (A × B)) (a, b))
    (hne : ∃ W ∈ 𝓝 (a, b), Thin (D (A × B) ∩ W) ∧
      ∀ x ∈ W, ¬ Regular x → ¬ Reach x → x = (a, b)) : False := by
  obtain ⟨W, hw, ht, he⟩ := hne
  obtain ⟨S, hs, T, ht', hst⟩ := mem_nhds_prod_iff.mp hw
  let U := interior S
  let V := interior T
  have hu : U ∈ 𝓝 a := interior_mem_nhds.mpr hs
  have hv : V ∈ 𝓝 b := interior_mem_nhds.mpr ht'
  have huv : U ×ˢ V ⊆ W := (Set.prod_mono interior_subset interior_subset).trans hst
  have hthin : Thin (D (A × B) ∩ (U ×ˢ V)) := fun f hf hi hm ↦
    ht f hf hi (hm.trans (inter_subset_inter Subset.rfl huv))
  have hsparse := sparse_P hd hv hthin
  have hd0 : (a, b) ∈ D (A × B) := by
    obtain ⟨_, hb, hm⟩ := hc
    exact hb.zero 0 ▸ hm 0 0
  have hq := d_in_q hsparse hu hd0
  have hcross (x) (hx : x ∈ U) (h : IsVertex x) (y) (hy : y ∈ V) (hy' : y ∈ Q A B) :
      (x, y) = (a, b) :=
    he _ (huv ⟨hx, hy⟩) (hy' x) (not_reach hd hsparse (isOpen_interior.mem_nhds hx) h hy')
  have hap : a ∈ P A := by
    by_contra hp
    exact d_non_linear hu hv hthin hc (linear_of_not_P hp)
  obtain ⟨v, hvu, hv'⟩ := mem_closure_iff_nhds.mp hap _ hu
  have hsingle (y) (hy : y ∈ V) (hy' : y ∈ Q A B) : y = b :=
    congrArg Prod.snd (hcross v hvu hv' y hy hy')
  have hp (x) (hx : x ∈ U) (h : x ∈ P A) : x = a := by
    by_contra hxa
    obtain ⟨v, ⟨hv, hvn⟩, hv'⟩ := mem_closure_iff_nhds.mp h _
      (inter_mem (isOpen_interior.mem_nhds hx) (isOpen_compl_singleton.mem_nhds hxa))
    exact hvn (congrArg Prod.fst (hcross v hv hv' b (mem_of_mem_nhds
      (interior_mem_nhds.mpr ht')) hq))
  have hall : D (A × B) ∩ (U ×ˢ V) ⊆ {(a, b)} := by
    rintro ⟨x, y⟩ ⟨h, hx, hy⟩
    have hy' := hsingle y hy (d_in_q hsparse (isOpen_interior.mem_nhds hx) h)
    subst y
    refine Prod.ext (hp _ hx ?_) rfl
    by_contra hxp
    obtain ⟨z, hz, hzq, hne⟩ := q_acc hxp h hv
    exact hne (hsingle z hz hzq)
  exact not_isBookCenter_of_injOn (ψ := fun _ ↦ 0) continuousOn_const
    (fun _ hx _ hy _ ↦ (mem_singleton_iff.mp (hall hx)).trans
      (mem_singleton_iff.mp (hall hy)).symm) _ (hc.inter_nhds (prod_mem_nhds hu hv))

end Factors

/-! ## Assembly -/

private theorem factor_paths [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X]
    [PathConnectedSpace X] [T2Space A] [Nonempty B] (e : SymmetricProductSpace X 3 ≃ₜ A × B) :
    PathConnectedSpace A ∧ LocallyPathConnectedSpace A := by
  let f := Prod.fst ∘ e ∘ words
  have hf : Continuous f := (e.continuous.comp words_cont).fst
  have hs : Surjective f := by
    obtain ⟨b⟩ := (inferInstance : Nonempty B)
    intro a
    obtain ⟨p, hp⟩ := (e.surjective.comp words_surj) (a, b)
    exact ⟨p, congrArg Prod.fst hp⟩
  exact ⟨hs.pathConnectedSpace hf, (hf.isClosedMap.isQuotientMap hf hs).locallyPathConnectedSpace⟩

private theorem branching [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X]
    [PathConnectedSpace X] [Nontrivial X] [T2Space A] [CompactSpace A] [MetrizableSpace A]
    [PathConnectedSpace A] [LocallyConnectedSpace A] [Nontrivial A]
    [T2Space B] [PathConnectedSpace B] [Nontrivial B]
    {L : Set X} (hl : L.Finite) (ha : ArcOff L) {r : X} (hr : IsVertex r)
    (e : SymmetricProductSpace X 3 ≃ₜ A × B) (hd : Dense {b : B | IsVertex b}) : False := by
  have hc : IsBookCenter 0 (D (A × B)) (e (pair 1 r r)) := by
    have h := (vertex_book hr).map ((e.continuous.comp (continuous_pair (n := 1) r)).continuousOn)
      ((e.injective.comp (pair_injective r)).injOn)
    refine h.mono ?_
    rintro _ ⟨x, -, rfl⟩
    exact d_homeo e (d_pair hr x)
  exact product_contra hd hc (thin_near hl ha r e)

/-- If the third symmetric product of a finite graph is homeomorphic to a product of
two nondegenerate metric continua, then that graph is an arc. -/
public theorem proved : CastanedaThirdSymmetricProductGraphProductIsArc := by
  intro X _ h hp
  refine of_noVertex h ?_ hp
  intro r hr
  have := h.1.1.1
  have := h.1.1.2.1
  have := h.1.1.2.2.1
  have := h.1.1.2.2.2
  have := graph_loc h
  have : PathConnectedSpace X := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  obtain ⟨-, -, L, hl, -, ha⟩ := exists_vertices h
  obtain ⟨A, B, _, _, ⟨⟨_, _, _, _⟩, _⟩, ⟨⟨_, _, _, _⟩, _⟩, ⟨e⟩⟩ := hp
  let e' := e.trans (Homeomorph.prodComm A B)
  obtain ⟨_, _⟩ := factor_paths e
  obtain ⟨_, _⟩ := factor_paths e'
  rcases dense_factor e with hd | hd
  · exact branching hl ha hr e' hd
  · exact branching hl ha hr e hd

end TopologyByExample.OpenProblems.Resolved.TbeOp4208
