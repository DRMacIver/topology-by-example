/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScatteredMetricRefinement
public import TopologyByExample.Theorems.Separation
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Algebra.Indicator

/-!
# A scattered refinement of the real plane under CH

Following the construction of Juhász, Kunen and Rudin, enumerate the countable subsets
of the plane using CH. Refined closures of enumerated sets contain their Euclidean
limit points above a countable initial segment. Thus the Euclidean closure of any
refined closed set adds only countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal
open TopologyByExample.Conj3ScatteredNormalZD (Point below countable_below cardinal_point
  exists_bound_below_of_countable closureBelow)

namespace TopologyByExample.CHScattered

open OrdinalCombinatorics

attribute [local instance] Conj3ScatteredNormalZD.instOrderBotOmegaOne
  Conj3ScatteredNormalZD.instSuccOrderOmegaOne

/-- A plane coordinate for each point on the ordinal layers. -/
def planeEquiv (h : 𝔠 = ℵ₁) : Point ≃ ℝ × ℝ :=
  Classical.choice (Cardinal.eq.1 (by
    rw [cardinal_point, mk_prod, mk_real, lift_id, continuum_mul_self, h]))

/-- Enumerate all countable sequences of points under CH. -/
def sequenceEquiv (h : 𝔠 = ℵ₁) : OmegaOne ≃ (ℕ → Point) :=
  Classical.choice (Cardinal.eq.1 (by
    rw [RudinDowker.cardinal_index, mk_arrow, mk_nat, lift_aleph0, lift_id, cardinal_point]
    simp only [Nat.cast_zero, zero_add]
    rw [← h, continuum_power_aleph0]))

/-- The list of ranges of sequences of points, with the bijective plane coordinate. -/
def data (h : 𝔠 = ℵ₁) : StageData (ℝ × ℝ) where
  proj := planeEquiv h
  guess γ := range (sequenceEquiv h γ)

/-- The locally compact scattered refinement of the plane. -/
abbrev Space (h : 𝔠 = ℵ₁) : Type := SpaceOf (data h)

/-- The continuous bijection back to the Euclidean plane. -/
def toPlane (h : 𝔠 = ℵ₁) : Space h → ℝ × ℝ := projOf (data h)

theorem toPlane_bijective (h : 𝔠 = ℵ₁) : Bijective (toPlane h) := (planeEquiv h).bijective

theorem continuous_toPlane (h : 𝔠 = ℵ₁) : Continuous (toPlane h) := continuous_projOf _

private theorem exists_listed (h : 𝔠 = ℵ₁) {A : Set Point} (hA : A.Countable)
    (hAn : A.Nonempty) : ∃ γ, (data h).guess γ = A := by
  obtain ⟨f, hf⟩ := hA.exists_eq_range hAn
  refine ⟨(sequenceEquiv h).symm f, ?_⟩
  simp [data, hf]

private theorem closure_of_listed (h : 𝔠 = ℵ₁) {γ : OmegaOne} {p : Point}
    (hp : γ < p.level) (hsub : (data h).guess γ ⊆ below p.level)
    (hcl : toPlane h p ∈ closure (toPlane h '' (data h).guess γ)) :
    (p : Space h) ∈ @closure (Space h) _ ((data h).guess γ) := by
  let D := data h
  have hinj := (toPlane_bijective h).injective
  have hnc : NonCompactNear D (N D) p.level (closureBelow (N D) p.level (D.guess γ))
      (D.proj p) := by
    intro s k hs
    let K : Set (Space h) := ⋃ w ∈ s, nhdSet D w 0
    have hKcomp : IsCompact K :=
      (Finset.finite_toSet s).isCompact_biUnion fun w _ ↦ isCompact_nhdSet D w 0
    have hpK : p ∉ K := by
      intro hm
      obtain ⟨w, hw, hpw⟩ := mem_iUnion₂.1 hm
      rcases sub_below_N D w 0 hpw with hlt | heq
      · exact lt_asymm (hs w hw) hlt
      · exact (hs w hw).ne (mem_singleton_iff.1 heq ▸ rfl)
    let U := Metric.ball (toPlane h p) (1 / (k + 1 : ℝ)) \ toPlane h '' K
    have hU : IsOpen U := Metric.isOpen_ball.sdiff ((hKcomp.image (continuous_toPlane h)).isClosed)
    have hpm : toPlane h p ∈ U :=
      ⟨Metric.mem_ball_self (by positivity), fun hm ↦ hpK (hinj.mem_set_image.1 hm)⟩
    obtain ⟨_, hu, a, ha, rfl⟩ := mem_closure_iff.1 hcl U hU hpm
    exact ⟨a, ⟨hsub ha, fun m ↦ ⟨a, mem_N D a m, ha⟩⟩,
      fun hak ↦ hu.2 (mem_image_of_mem _ hak), hu.1⟩
  apply (mem_closure_iff_nhds_basis (nhds_hasBasis_nhdSet D p)).2
  intro k _
  obtain ⟨q, hq, _, hqm⟩ := hits_closureBelow D (ne_of_gt (bot_le.trans_lt hp))
    hp.le rfl hnc k
  obtain ⟨m, hm⟩ := open_like_N D p k hq
  obtain ⟨a, ham, ha⟩ := hqm m
  exact ⟨a, ha, hm ham⟩

/-- The Euclidean closure of the image of a refined closed set adds only countably many points. -/
theorem countable_closure_sdiff_image (h : 𝔠 = ℵ₁) {F : Set (Space h)} (hF : IsClosed F) :
    (closure (toPlane h '' F) \ toPlane h '' F).Countable := by
  let f := toPlane h
  obtain ⟨T, hTc, hTF, hFT⟩ := exists_countable_dense_subset (f '' F)
  let A : Set (Space h) := f ⁻¹' T
  have hinj := (toPlane_bijective h).injective
  have hAc : A.Countable := hTc.preimage hinj
  have hAF : A ⊆ F := fun p hp ↦ hinj.mem_set_image.1 (hTF hp)
  have himg : f '' A = T := (toPlane_bijective h).surjective.image_preimage _
  have hclos : closure (f '' F) ⊆ closure (f '' A) := by
    rw [himg]
    exact closure_minimal hFT isClosed_closure
  rcases A.eq_empty_or_nonempty with hA | hA
  · rw [hA, image_empty, closure_empty] at hclos
    exact countable_empty.mono (sdiff_subset.trans hclos)
  obtain ⟨γ, hγ⟩ := exists_listed h hAc hA
  obtain ⟨β, hβ⟩ := exists_bound_below_of_countable hAc
  let δ := Order.succ (max γ β)
  refine ((countable_below δ).image f).mono ?_
  rintro y ⟨hy, hyF⟩
  obtain ⟨p, rfl⟩ := (toPlane_bijective h).surjective y
  refine ⟨p, ?_, rfl⟩
  by_contra hp
  have hle : δ ≤ p.level := not_lt.mp hp
  have hlt : max γ β < p.level := (Order.lt_succ _).trans_le hle
  have hsub : (data h).guess γ ⊆ below p.level := by
    rw [hγ]
    exact fun q hq ↦ (hβ hq).trans ((le_max_right _ _).trans_lt hlt)
  have hcl : f p ∈ closure (f '' (data h).guess γ) := hγ ▸ hclos hy
  have hpcl := closure_of_listed h ((le_max_left _ _).trans_lt hlt) hsub hcl
  rw [hγ] at hpcl
  exact hyF (mem_image_of_mem _ (closure_minimal hAF hF hpcl))


/-- Every closed set in the refinement is the inverse image of a closed set in a
metrizable space. One clopen coordinate excludes each exceptional point of the
Euclidean closure. -/
instance instPerfectlyNormalSpace (h : 𝔠 = ℵ₁) : PerfectlyNormalSpace (Space h) := by
  classical
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.2 fun F hF ↦ ?_
  let f := toPlane h
  let K := closure (f '' F)
  let T := f ⁻¹' (K \ f '' F)
  have hTc : T.Countable := (countable_closure_sdiff_image h hF).preimage (toPlane_bijective h).1
  have : Countable T := hTc.to_subtype
  have hsep (x : T) : ∃ k, nhdSet (data h) x.val k ⊆ Fᶜ := by
    have hx : x.val ∉ F := fun hxF ↦ x.property.2 (mem_image_of_mem _ hxF)
    obtain ⟨k, _, hk⟩ := (nhds_hasBasis_nhdSet (data h) x.val).mem_iff.1
      (hF.isOpen_compl.mem_nhds hx)
    exact ⟨k, hk⟩
  choose k hk using hsep
  let U (x : T) := nhdSet (data h) x.val (k x)
  let g (p : Space h) (x : T) := (U x).indicator (fun _ ↦ (1 : ℝ)) p
  have hg : Continuous g := continuous_pi fun x ↦
    (isClopen_nhdSet (data h) x.val (k x)).continuous_indicator continuous_const
  let m (p : Space h) : (ℝ × ℝ) × (T → ℝ) := (f p, g p)
  have hm : Continuous m := (continuous_toPlane h).prodMk hg
  let Z : Set ((ℝ × ℝ) × (T → ℝ)) := K ×ˢ {0}
  have hZ : IsClosed Z := isClosed_closure.prod isClosed_singleton
  have heq : F = m ⁻¹' Z := by
    ext p
    constructor
    · intro hp
      refine ⟨subset_closure (mem_image_of_mem _ hp), ?_⟩
      apply mem_singleton_iff.2
      funext x
      change (U x).indicator (fun _ ↦ (1 : ℝ)) p = 0
      exact indicator_of_notMem (show p ∉ U x from fun hx ↦ hk x hx hp) _
    · rintro ⟨hpK, hpzero⟩
      by_contra hp
      let x : T := ⟨p, hpK, fun hy ↦ hp ((toPlane_bijective h).1.mem_set_image.1 hy)⟩
      have hval := congrFun (mem_singleton_iff.1 hpzero) x
      change (U x).indicator (fun _ ↦ (1 : ℝ)) p = 0 at hval
      rw [indicator_of_mem (show p ∈ U x from mem_N (data h) p (k x))] at hval
      exact one_ne_zero hval
  obtain ⟨u, hu, hub⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.1
    (inferInstance : PerfectlyNormalSpace ((ℝ × ℝ) × (T → ℝ))) Z hZ
  exact ⟨⟨u ∘ m, u.continuous.comp hm⟩, heq.trans (hu ▸ rfl), fun p ↦ hub (m p)⟩

end TopologyByExample.CHScattered
