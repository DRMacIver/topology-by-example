/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import TopologyByExample.Theorems.IrreducibleBetween
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Instances.ZMultiples
import Mathlib.Tactic

/-!
# Lifting maps to the circle and unicoherence

A map of a space to the circle lifts if it has the form `x ↦ exp (i φ x)` with a continuous real
function `φ`. We prove:

* on a hereditarily unicoherent, hereditarily decomposable continuum all maps to the circle lift;
* if all maps to the circle lift on each of two compact connected Hausdorff spaces, then all maps
  lift on their product;
* a continuum on which all maps to the circle lift is unicoherent.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CircleMaps

/-- All maps to the circle lift to the real line. -/
@[expose] public def Lifts (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : X → Circle, Continuous f → ∃ φ : X → ℝ, Continuous φ ∧ ∀ x, f x = Circle.exp (φ x)

variable {X : Type*} [TopologicalSpace X]

/-- Two lifts of the same map on a connected set differ by a constant. -/
public theorem sub_eq_sub {S : Set X} (hS : IsPreconnected S) {φ ψ : X → ℝ}
    (hφ : ContinuousOn φ S) (hψ : ContinuousOn ψ S)
    (h : ∀ x ∈ S, Circle.exp (φ x) = Circle.exp (ψ x)) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    φ x - ψ x = φ y - ψ y := by
  have hT : IsDiscrete ((AddSubgroup.zmultiples (2 * Real.pi) : AddSubgroup ℝ) : Set ℝ) :=
    isDiscrete_iff_discreteTopology.2
      (inferInstanceAs (DiscreteTopology (AddSubgroup.zmultiples (2 * Real.pi))))
  refine hS.constant_of_mapsTo hT (hφ.sub hψ) (fun z hz ↦ ?_) hx hy
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 (h z hz)
  refine ⟨m, ?_⟩
  simp only [zsmul_eq_mul, Pi.sub_apply]
  linarith

private def LiftsOn (f : X → Circle) (K : Set X) : Prop :=
  ∃ φ : X → ℝ, ContinuousOn φ K ∧ ∀ x ∈ K, f x = Circle.exp (φ x)

private theorem LiftsOn.mono {f : X → Circle} {K L : Set X} (h : LiftsOn f L) (hKL : K ⊆ L) :
    LiftsOn f K := by
  obtain ⟨φ, h1, h2⟩ := h
  exact ⟨φ, h1.mono hKL, fun x hx ↦ h2 x (hKL hx)⟩

private theorem exp_pi : Circle.exp Real.pi = -1 := by
  ext; simp [Circle.coe_exp]

/-- The argument is continuous away from `-1`. -/
private theorem continuousAt_arg {z : Circle} (hz : z ≠ -1) :
    ContinuousAt (fun z : Circle ↦ Complex.arg z) z := by
  refine ContinuousAt.comp (g := Complex.arg) (Complex.continuousAt_arg ?_)
    continuous_subtypeVal.continuousAt
  rw [Complex.mem_slitPlane_iff_arg]
  refine ⟨fun h ↦ hz ?_, Circle.coe_ne_zero z⟩
  rw [← Circle.exp_arg z, h]
  exact exp_pi

/-- A lift on a closed set extends to a lift on a neighbourhood. -/
private theorem LiftsOn.extend [NormalSpace X] {f : X → Circle} (hf : Continuous f) {K : Set X}
    (hK : IsClosed K) (h : LiftsOn f K) : ∃ O, IsOpen O ∧ K ⊆ O ∧ LiftsOn f O := by
  obtain ⟨φ, h1, h2⟩ := h
  obtain ⟨Φ, hΦ⟩ := ContinuousMap.exists_restrict_eq hK ⟨K.domRestrict φ, h1.domRestrict⟩
  have hΦ' : ∀ x ∈ K, Φ x = φ x := fun x hx ↦ DFunLike.congr_fun hΦ (⟨x, hx⟩ : K)
  let g (x : X) : Circle := f x * (Circle.exp (Φ x))⁻¹
  have hg : Continuous g := hf.mul (Circle.exp.continuous.comp Φ.continuous).inv
  refine ⟨{x | g x ≠ -1}, isOpen_ne_fun hg continuous_const, fun x hx ↦ ?_,
    fun x ↦ Φ x + Complex.arg (g x), fun x hx ↦ ?_, fun x _ ↦ ?_⟩
  · change g x ≠ -1
    have : g x = 1 := by
      simp only [g]
      rw [hΦ' x hx, ← h2 x hx, mul_inv_cancel]
    rw [this]
    intro h
    have h3 := congrArg (fun z : Circle ↦ (z : ℂ).re) h
    norm_num at h3
  · exact (Φ.continuous.continuousAt.add
      (ContinuousAt.comp (continuousAt_arg hx) hg.continuousAt)).continuousWithinAt
  · rw [Circle.exp_add, Circle.exp_arg, mul_comm, inv_mul_cancel_right]

/-- Lifts on two closed sets with connected intersection can be glued. -/
private theorem LiftsOn.union {f : X → Circle} {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : IsPreconnected (A ∩ B)) (h1 : LiftsOn f A) (h2 : LiftsOn f B) :
    LiftsOn f (A ∪ B) := by
  classical
  obtain ⟨α, hα, hα'⟩ := h1
  obtain ⟨β, hβ, hβ'⟩ := h2
  obtain ⟨c, hc, hc'⟩ : ∃ c : ℝ, (∀ x ∈ A ∩ B, α x = β x + c) ∧ Circle.exp c = 1 := by
    rcases (A ∩ B).eq_empty_or_nonempty with h | ⟨x₀, hx₀⟩
    · exact ⟨0, fun x hx ↦ by rw [h] at hx; exact hx.elim, Circle.exp_zero⟩
    · refine ⟨α x₀ - β x₀, fun x hx ↦ ?_, ?_⟩
      · have := sub_eq_sub hAB (hα.mono inter_subset_left) (hβ.mono inter_subset_right)
          (fun x hx ↦ (hα' x hx.1).symm.trans (hβ' x hx.2)) hx hx₀
        linarith
      · rw [Circle.exp_sub, ← hα' _ hx₀.1, ← hβ' _ hx₀.2, div_self']
  let γ (x : X) : ℝ := if x ∈ A then α x else β x + c
  have h1 : EqOn γ α A := fun x hx ↦ ite_eq_left hx
  have h2 : EqOn γ (fun x ↦ β x + c) B := fun x hx ↦ by
    by_cases h : x ∈ A
    · exact (ite_eq_left h).trans (hc x ⟨h, hx⟩)
    · exact ite_eq_right h
  refine ⟨γ, ContinuousOn.union_of_isClosed (hα.congr h1) ((hβ.add continuousOn_const).congr h2)
    hA hB, ?_⟩
  rintro x (hx | hx)
  · rw [h1 hx]; exact hα' x hx
  · rw [h2 hx, Circle.exp_add, hc', mul_one]; exact hβ' x hx

/-- On a hereditarily unicoherent, hereditarily decomposable continuum all maps to the circle
lift. -/
public theorem lifts_of_hereditarily {X : Type} [TopologicalSpace X]
    (h1 : IsHereditarilyUnicoherent X) (h2 : IsHereditarilyDecomposable X) : Lifts X := by
  obtain ⟨⟨-, hcomp, hconn, hT2⟩, h1⟩ := h1
  intro f hf
  suffices h : LiftsOn f univ by
    obtain ⟨φ, h3, h4⟩ := h
    exact ⟨φ, continuousOn_univ.1 h3, fun x ↦ h4 x (mem_univ x)⟩
  by_contra hcon
  obtain ⟨K, -, hK⟩ := zorn_superset_nonempty
    {K : Set X | IsCompact K ∧ IsConnected K ∧ ¬ LiftsOn f K} (by
      intro c hc hchain hne
      have : Nonempty c := hne.to_subtype
      have hdir : Directed (· ⊇ ·) (fun K : c ↦ K.val) := by
        intro K L
        rcases hchain.total K.property L.property with h | h
        · exact ⟨K, Subset.rfl, h⟩
        · exact ⟨L, h, Subset.rfl⟩
      refine ⟨⋂ K : c, K.val, ⟨?_, ⟨?_, ?_⟩, fun h ↦ ?_⟩, fun K hK ↦ iInter_subset _ (⟨K, hK⟩ : c)⟩
      · exact (isClosed_iInter fun K ↦ (hc K.property).1.isClosed).isCompact
      · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ hdir
          (fun K ↦ (hc K.property).2.1.nonempty) (fun K ↦ (hc K.property).1)
          fun K ↦ (hc K.property).1.isClosed
      · exact isPreconnected_iInter_of_directed (fun K ↦ (hc K.property).1.isClosed)
          (fun K ↦ (hc K.property).2.1.isPreconnected) hdir
      · obtain ⟨O, hO, hO1, hO2⟩ := h.extend hf
          (isClosed_iInter fun K ↦ (hc K.property).1.isClosed)
        obtain ⟨K, hK⟩ := exists_subset_nhds_of_isCompact hdir (fun K ↦ (hc K.property).1)
          (hO.mem_nhdsSet.2 hO1)
        exact (hc K.property).2.2 (hO2.mono hK)) univ ⟨isCompact_univ, isConnected_univ, hcon⟩
  have hKc := hK.prop.1
  have hnt : K.Nontrivial := by
    by_contra h
    rw [not_nontrivial_iff] at h
    obtain ⟨x, hx⟩ := hK.prop.2.1.nonempty
    refine hK.prop.2.2 ⟨fun _ ↦ Complex.arg (f x), continuousOn_const, fun y hy ↦ ?_⟩
    rw [Circle.exp_arg, h hx hy]
  obtain ⟨-, A, B, hA, hAc, hAu, hB, hBc, hBu, hAB⟩ := h2.2 K hKc hK.prop.2.1 hnt
  have key {A : Set K} (hA : IsCompact A) (hAc : IsConnected A) (hAu : A ≠ univ) :
      IsCompact (Subtype.val '' A : Set X) ∧ IsConnected (Subtype.val '' A : Set X) ∧
        LiftsOn f (Subtype.val '' A : Set X) := by
    have h3 := hA.image continuous_subtypeVal
    have h4 := hAc.image _ continuous_subtypeVal.continuousOn
    refine ⟨h3, h4, ?_⟩
    by_contra h5
    have h6 := hK.le_of_le ⟨h3, h4, h5⟩ (Subtype.coe_image_subset K A)
    refine hAu (eq_univ_of_forall fun x ↦ ?_)
    obtain ⟨y, hy, hyx⟩ := h6 x.property
    exact (Subtype.ext hyx : y = x) ▸ hy
  obtain ⟨hA1, hA2, hA3⟩ := key hA hAc hAu
  obtain ⟨hB1, hB2, hB3⟩ := key hB hBc hBu
  refine hK.prop.2.2 ?_
  have h3 : K = Subtype.val '' A ∪ Subtype.val '' B := by
    rw [← image_union, hAB, image_univ, Subtype.range_coe]
  rw [h3]
  exact LiftsOn.union hA1.isClosed hB1.isClosed (h1 _ _ ⟨hA1, hA2⟩ ⟨hB1, hB2⟩) hA3 hB3

/-- If all maps to the circle lift on two spaces, the first being compact and connected, then all
maps lift on the product. -/
public theorem Lifts.prod {Y : Type*} [TopologicalSpace Y] [CompactSpace X] [ConnectedSpace X]
    (hX : Lifts X) (hY : Lifts Y) : Lifts (X × Y) := by
  intro F hF
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  obtain ⟨θ, hθ, hθ'⟩ := hY (fun y ↦ F (x₀, y)) (hF.comp (by fun_prop))
  have h1 (y : Y) := hX (fun x ↦ F (x, y)) (hF.comp (by fun_prop))
  choose ψ hψ hψ' using h1
  refine ⟨fun p ↦ ψ p.2 p.1 - ψ p.2 x₀ + θ p.2, continuous_iff_continuousAt.2 ?_, ?_⟩
  · rintro ⟨x', y'⟩
    let G (p : X × Y) : Circle := F p * (F (p.1, y'))⁻¹
    have hG : Continuous G := hF.mul (hF.comp (by fun_prop)).inv
    have hne : ∀ x, G (x, y') ≠ -1 := by
      intro x h
      have h2 : G (x, y') = 1 := mul_inv_cancel _
      rw [h2] at h
      have h3 := congrArg (fun z : Circle ↦ (z : ℂ).re) h
      norm_num at h3
    obtain ⟨U, V, -, hV, hU, hyV, hUV⟩ := generalized_tube_lemma (isCompact_univ (X := X))
      (isCompact_singleton (x := y')) (isOpen_ne_fun hG continuous_const) (by
        rintro ⟨x, y⟩ ⟨-, hy⟩
        obtain rfl : y = y' := hy
        exact hne x)
    have hV' {x y} (hy : y ∈ V) : G (x, y) ≠ -1 := hUV ⟨hU (mem_univ x), hy⟩
    let Ψ (p : X × Y) : ℝ := ψ y' p.1 + Complex.arg (G p)
    have hΨ {x y} (hy : y ∈ V) : ContinuousAt Ψ (x, y) :=
      ((hψ y').comp continuous_fst).continuousAt.add
        (ContinuousAt.comp (continuousAt_arg (hV' hy)) hG.continuousAt)
    have hΨ' (x y) : F (x, y) = Circle.exp (Ψ (x, y)) := by
      simp only [Ψ, Circle.exp_add, Circle.exp_arg, G]
      rw [← hψ' y' x, mul_comm, inv_mul_cancel_right]
    have hy' : y' ∈ V := hyV rfl
    have hc : ContinuousAt (fun p : X × Y ↦ Ψ p - Ψ (x₀, p.2) + θ p.2) (x', y') :=
      ((hΨ hy').sub (ContinuousAt.comp (g := Ψ) (f := fun p : X × Y ↦ (x₀, p.2)) (hΨ hy')
        (by fun_prop))).add (by fun_prop)
    refine hc.congr ?_
    filter_upwards [(hV.preimage continuous_snd).mem_nhds hy'] with p hp
    have h3 := sub_eq_sub (isPreconnected_univ (α := X)) (φ := fun x ↦ Ψ (x, p.2)) (ψ := ψ p.2)
      (continuousOn_univ.2 (continuous_iff_continuousAt.2 fun x ↦
        ContinuousAt.comp (g := Ψ) (f := fun x : X ↦ (x, p.2)) (hΨ hp) (by fun_prop)))
      (hψ p.2).continuousOn (fun x _ ↦ (hΨ' x p.2).symm.trans (hψ' p.2 x))
      (mem_univ p.1) (mem_univ x₀)
    linarith
  · rintro ⟨x, y⟩
    rw [Circle.exp_add, Circle.exp_sub, ← hψ', ← hψ', ← hθ', div_mul_cancel]

/-- A continuum on which all maps to the circle lift is unicoherent. -/
public theorem isUnicoherent_of_lifts {Z : Type} [TopologicalSpace Z] (hZ : IsContinuum Z)
    (h : Lifts Z) : IsUnicoherent Z := by
  classical
  refine ⟨hZ, fun A B ⟨hA, hAc⟩ ⟨hB, hBc⟩ hAB ↦ ?_⟩
  obtain ⟨-, hcomp, hconn, hT2⟩ := hZ
  have hne : (A ∩ B).Nonempty := by
    have h1 := isPreconnected_closed_iff.1 (isPreconnected_univ (α := Z)) A B hA.isClosed
      hB.isClosed hAB.symm.subset (by rw [univ_inter]; exact hAc.nonempty)
      (by rw [univ_inter]; exact hBc.nonempty)
    rwa [univ_inter] at h1
  refine ⟨hne, (isPreconnected_iff_subset_of_fully_disjoint_closed
    (hA.isClosed.inter hB.isClosed)).2 fun P Q hP hQ hPQ hd ↦ ?_⟩
  by_contra! hcon
  obtain ⟨q, hq, hqP⟩ := not_subset.1 hcon.1
  obtain ⟨p, hp, hpQ⟩ := not_subset.1 hcon.2
  replace hqP : q ∈ Q := (hPQ hq).resolve_left hqP
  replace hpQ : p ∈ P := (hPQ hp).resolve_right hpQ
  obtain ⟨u, hu0, hu1, -⟩ := exists_continuous_zero_one_of_isClosed hP hQ hd
  let f (z : Z) : Circle := if z ∈ A then Circle.exp (Real.pi * u z) else
    Circle.exp (-(Real.pi * u z))
  have hfA : EqOn f (fun z ↦ Circle.exp (Real.pi * u z)) A := fun z hz ↦ ite_eq_left hz
  have hfB : EqOn f (fun z ↦ Circle.exp (-(Real.pi * u z))) B := fun z hz ↦ by
    by_cases hzA : z ∈ A
    · refine (ite_eq_left hzA).trans ?_
      rcases hPQ ⟨hzA, hz⟩ with h1 | h1
      · simp only [hu0 h1, Pi.zero_apply, mul_zero, neg_zero]
      · simp only [hu1 h1, Pi.one_apply, mul_one, Circle.exp_neg, exp_pi, inv_neg, inv_one]
    · exact ite_eq_right hzA
  have hf : Continuous f := by
    rw [← continuousOn_univ, ← hAB]
    refine ContinuousOn.union_of_isClosed (ContinuousOn.congr ?_ hfA) (ContinuousOn.congr ?_ hfB)
      hA.isClosed hB.isClosed
    · exact (Circle.exp.continuous.comp (by fun_prop)).continuousOn
    · exact (Circle.exp.continuous.comp (by fun_prop)).continuousOn
  obtain ⟨φ, hφ, hφ'⟩ := h f hf
  have h1 := sub_eq_sub hAc.isPreconnected hφ.continuousOn
    (ψ := fun z ↦ Real.pi * u z) (by fun_prop)
    (fun z hz ↦ (hφ' z).symm.trans (hfA hz)) hp.1 hq.1
  have h2 := sub_eq_sub hBc.isPreconnected hφ.continuousOn
    (ψ := fun z ↦ -(Real.pi * u z)) (by fun_prop)
    (fun z hz ↦ (hφ' z).symm.trans (hfB hz)) hp.2 hq.2
  rw [hu0 hpQ, hu1 hqP] at h1 h2
  simp only [Pi.zero_apply, Pi.one_apply] at h1 h2
  linarith [Real.pi_pos]

end TopologyByExample.OpenProblems.Resolved.CircleMaps
