/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, The Formal Conjectures Authors, Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.KrullDimension
public import Mathlib.Topology.MetricSpace.Cauchy
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.PerfectlyNormal
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle07
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle08

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle04`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BingMetrization
section _Consolidated_001

/-!
# Bing's metrization criteria

Regular T0 spaces are metrizable exactly when they have sigma-discrete bases.
Collectionwise-normal T1 spaces with developments are metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Bing's sigma-discrete basis criterion for regular T0 spaces. -/
theorem metrizableSpace_iff_sigmaDiscreteBase [RegularSpace X] [T0Space X] :
    MetrizableSpace X ↔ SigmaDiscreteBase X := by
  constructor
  · intro h
    exact sigmaDiscreteBase_of_metrizableSpace
  · intro h
    exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- The Nagata–Smirnov criterion for regular T0 spaces. -/
theorem metrizableSpace_iff_sigmaLocallyFiniteBase [RegularSpace X] [T0Space X] :
    MetrizableSpace X ↔ SigmaLocallyFiniteBase X := by
  constructor
  · intro h
    let := sigmaDiscreteBase_of_metrizableSpace (X := X)
    infer_instance
  · intro h
    exact metrizableSpace_of_sigmaLocallyFiniteBase

/-- Every collectionwise-normal T1 space with a development is metrizable. -/
theorem metrizableSpace_of_collectionwiseNormal_development
    [CollectionwiseNormalSpace X] [T1Space X] (D : Development X) : MetrizableSpace X := by
  let := sigmaDiscreteBase_of_development D
  exact metrizableSpace_of_sigmaLocallyFiniteBase

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CHScatteredPlane
section _Consolidated_002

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
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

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

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CoverMoreReal
section _Consolidated_003

/-!
# Failure of realcompactness via real-valued maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


private theorem detects [RealcompactSpace X] {A : Type*} {F : Filter A} [F.NeBot] (u : A → X)
    (h : ∀ f : C(X,ℝ), ∃ y, Tendsto (f ∘ u) F (𝓝 y)) : ∃ x, Tendsto u F (𝓝 x) := by
  choose y hy using h
  have ht : Tendsto (realEvaluation ∘ u) F (𝓝 y) := tendsto_pi_nhds.mpr hy
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  obtain ⟨x,rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact ⟨x, by rw [he.isEmbedding.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

open _root_.OnePoint ThomasPlank in
/-- Every real-valued map converges along the right edge, which has no limit. -/
theorem thomas : ¬RealcompactSpace ThomasPlank := by
  intro h
  let u (n : ℕ) := mkNat ∞ n
  have hf (f : C(ThomasPlank,ℝ)) : ∃ y, Tendsto (f ∘ u) atTop (𝓝 y) := by
    have hc (n : ℕ) :
        {x : WithDiscreteTopology ℝ | f (mkNat x n) ≠ f (u n)}.Countable := by
      have ht := (f.continuous.comp (continuous_mkNat n)).tendsto ∞
      rw [FortSpaces.nhds_infty_eq_cofinite] at ht
      have ht' : Tendsto (fun x : WithDiscreteTopology ℝ ↦ f (mkNat x n)) cofinite
          (𝓝 (f (u n))) := tendsto_map'_iff.mp (ht.mono_left le_sup_left)
      have hfin (k : ℕ) : {x : WithDiscreteTopology ℝ |
          ¬dist (f (mkNat x n)) (f (u n)) < 1 / (k+1 : ℝ)}.Finite :=
        ht' (Metric.ball_mem_nhds _ (by positivity))
      refine (countable_iUnion fun k ↦ (hfin k).countable).mono ?_
      intro x hx
      obtain ⟨k,hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
      exact mem_iUnion.mpr ⟨k,not_lt.mpr hk.le⟩
    obtain ⟨x,hx⟩ := Set.nonempty_compl.mpr (fun he ↦
      not_countable_univ (he ▸ countable_iUnion hc :
         (univ : Set (WithDiscreteTopology ℝ)).Countable))
    have he (n : ℕ) : f (mkNat x n) = f (u n) :=
      by_contra fun hn ↦ hx (mem_iUnion.mpr ⟨n,hn⟩)
    exact ⟨_,(((f.continuous.comp (continuous_mkCoe x)).tendsto ∞).comp
      TychonoffPlank.tendsto_coe_nat_infty).congr' (Eventually.of_forall he)⟩
  obtain ⟨x,hx⟩ := detects (F := atTop) u hf
  have ha : x.val.1 = ∞ := tendsto_nhds_unique
    (((continuous_fst.comp continuous_subtypeVal).tendsto x).comp hx) tendsto_const_nhds
  have hb : x.val.2 = ∞ := tendsto_nhds_unique
    (((continuous_snd.comp continuous_subtypeVal).tendsto x).comp hx)
    TychonoffPlank.tendsto_coe_nat_infty
  exact x.property (Prod.ext ha hb)

open MysiorPlane

private theorem thicken {W : Set ℝ} (ho : IsOpen W) (hw : W.Nonempty)
    (A : ℕ → Set ℝ) (ha : W ⊆ ⋃ n, A n) :
    ∃ n, (W ∩ interior (closure (A n))).Nonempty := by
  let C (n : ℕ) := closure (A n) ∪ Wᶜ
  have he : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ W
    · obtain ⟨n,hn⟩ := mem_iUnion.mp (ha hx)
      exact mem_iUnion.mpr ⟨n,.inl (subset_closure hn)⟩
    exact mem_iUnion.mpr ⟨0,.inr hx⟩
  obtain ⟨x,hx,hx'⟩ := (dense_iUnion_interior_of_closed
    (f := C) (fun _ ↦ isClosed_closure.union ho.isClosed_compl) he).exists_mem_open ho hw
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  refine ⟨n,x,hx',mem_interior_iff_mem_nhds.mpr ?_⟩
  filter_upwards [ho.mem_nhds hx',mem_interior_iff_mem_nhds.mp hn] with y hy h
  exact h.resolve_right (not_not.mpr hy)

private theorem slant {d x t ε : ℝ} (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ))
    (ht : 0 < t) (he : t < ε) : (basic x ε ∩ basic (x+d+t) ε).Nonempty := by
  rcases hd with rfl|hd
  · refine ⟨point (x+Real.sqrt 2+t) (-t),.inr (.inr ⟨?_,neg_lt_zero.mpr ht,?_⟩),
      .inl ⟨rfl,?_⟩⟩
    · change _ = x + Real.sqrt 2 - -t
      simp [point,horizontal]
    · simpa [vertical,point]
    simpa [point,vertical,abs_of_pos ht]
  change d = 1 at hd
  subst d
  exact ⟨point (x+1+t) t,.inr (.inl ⟨rfl,ht,he⟩),
    .inl ⟨rfl,show |t| < ε by rwa [abs_of_pos ht]⟩⟩

private theorem shift {d x ε : ℝ} {G : Set MysiorPlane}
    (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ)) (he : 0 < ε)
    (hx : x ∈ interior (closure {a | basic a ε ⊆ G})) :
    axis (x+d) ∈ closure G ∧ axis (x-d) ∈ closure G := by
  let V := interior (closure {a | basic a ε ⊆ G})
  have h (a : ℝ) (ha : a ∈ V) :
      (a ∈ closure {b | basic b ε ⊆ G}) := interior_subset ha
  constructor
  · refine (mem_closure_iff_nhds_basis' (hasBasis_axis _)).mpr fun δ hδ ↦ ?_
    obtain ⟨a,ha,ha'⟩ := Filter.nonempty_of_mem (inter_mem (Ioo_mem_nhdsLT (show x - min ε δ < x by
      exact sub_lt_self _ (lt_min he hδ)))
        (mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx)))
    obtain ⟨b,⟨hb,hb'⟩,hs⟩ := mem_closure_iff.mp (h a ha') _ isOpen_Ioo ha
    obtain ⟨p,hp,hp'⟩ := slant (x := b) hd (sub_pos.mpr hb') (sub_lt_comm.mp hb)
    rw [show b+d+(x-b) = x+d by ring] at hp'
    exact ⟨p,basic_mono _ (min_le_right ..) hp',hs (basic_mono _ (min_le_left ..) hp)⟩
  refine (mem_closure_iff_nhds_basis' (hasBasis_axis _)).mpr fun δ hδ ↦ ?_
  obtain ⟨a,ha,ha'⟩ := Filter.nonempty_of_mem (inter_mem (Ioo_mem_nhdsGT (show x < x + min ε δ by
    exact lt_add_of_pos_right _ (lt_min he hδ)))
      (mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx)))
  obtain ⟨b,⟨hb,hb'⟩,hs⟩ := mem_closure_iff.mp (h a ha') _ isOpen_Ioo ha
  obtain ⟨p,hp,hp'⟩ := slant (x := x-d) hd (sub_pos.mpr hb)
    (show b-x < min ε δ by linarith)
  rw [show x-d+d+(b-x) = b by ring] at hp'
  exact ⟨p,basic_mono _ (min_le_right ..) hp,hs (basic_mono _ (min_le_left ..) hp')⟩

private def Moves (f : C(MysiorPlane, ℝ)) (d : ℝ) : Prop :=
  ∀ (W : Set ℝ), IsOpen W → W.Nonempty → ∀ r t : ℝ, r < t →
    (∀ x ∈ W, |f (axis x)| ≤ r) →
    ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧ ∀ x ∈ V, |f (axis (x+d))| ≤ t

private theorem movesAdd {f : C(MysiorPlane, ℝ)} {a b : ℝ} (ha : Moves f a) (hb : Moves f b) :
    Moves f (a+b) := by
  intro W ho hw r t hrt h
  obtain ⟨s,hs,ht⟩ := exists_between hrt
  obtain ⟨V,hv,hvo,⟨x,hx⟩,hv'⟩ := ha W ho hw r s hs h
  let U := (fun y ↦ y-a) ⁻¹' V
  have hu : x+a ∈ U := by simpa [U]
  obtain ⟨T,htv,hto,⟨z,hz⟩,ht'⟩ := hb U (hvo.preimage (continuous_id.sub continuous_const))
    ⟨_,hu⟩ s t ht (fun y hy ↦ by simpa using hv' (y-a) hy)
  refine ⟨(fun y ↦ y+a) ⁻¹' T,fun y hy ↦ hv ?_,hto.preimage (continuous_id.add continuous_const),
    ⟨z-a,by simpa⟩,fun y hy ↦ by simpa only [add_assoc] using ht' (y+a) hy⟩
  simpa [U] using htv hy

private theorem movesGen (f : C(MysiorPlane, ℝ)) {d : ℝ}
    (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ)) : Moves f d ∧ Moves f (-d) := by
  have h (W : Set ℝ) (ho : IsOpen W) (hw : W.Nonempty) (r t : ℝ) (hrt : r < t)
      (hW : ∀ x ∈ W, |f (axis x)| ≤ r) :
      ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧
        ∀ x ∈ V, |f (axis (x+d))| ≤ t ∧ |f (axis (x-d))| ≤ t := by
    let G := {p | |f p| < t}
    have hg : IsOpen G := isOpen_lt f.continuous.abs continuous_const
    let A (n : ℕ) := {x | basic x (1/(n+1 : ℝ)) ⊆ G}
    have ha : W ⊆ ⋃ n, A n := by
      intro x hx
      obtain ⟨ε,he,hs⟩ := (hasBasis_axis x).mem_iff.mp
        (hg.mem_nhds (show axis x ∈ G from (hW x hx).trans_lt hrt))
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt he
      exact mem_iUnion.mpr ⟨n,(basic_mono _ hn.le).trans hs⟩
    obtain ⟨n,hn⟩ := thicken ho hw A ha
    refine ⟨_,inter_subset_left,ho.inter isOpen_interior,hn,fun x hx ↦ ?_⟩
    have hc : closure G ⊆ {p | |f p| ≤ t} :=
      closure_minimal (fun p h ↦ (show |f p| < t from h).le)
        (isClosed_le f.continuous.abs continuous_const)
    exact (shift (G := G) (ε := 1/(n+1 : ℝ)) hd (by positivity) hx.2).imp
      (fun hx ↦ hc hx) (fun hx ↦ hc hx)
  constructor
  · intro W ho hw r t hrt hW
    obtain ⟨V,hv,hvo,hvn,hv'⟩ := h W ho hw r t hrt hW
    exact ⟨V,hv,hvo,hvn,fun x hx ↦ (hv' x hx).1⟩
  intro W ho hw r t hrt hW
  obtain ⟨V,hv,hvo,hvn,hv'⟩ := h W ho hw r t hrt hW
  exact ⟨V,hv,hvo,hvn,fun x hx ↦ by rw [← sub_eq_add_neg]; exact (hv' x hx).2⟩

private theorem movesGroup (f : C(MysiorPlane, ℝ)) {d : ℝ}
    (hd : d ∈ AddSubgroup.closure ({Real.sqrt 2,1} : Set ℝ)) : Moves f d ∧ Moves f (-d) := by
  induction hd using AddSubgroup.closure_induction with
  | mem x hx => exact movesGen f hx
  | zero =>
    have h : Moves f 0 := by
      intro W ho hw r t hrt hW
      exact ⟨W,subset_rfl,ho,hw,fun x hx ↦ by simpa using (hW x hx).trans hrt.le⟩
    exact ⟨h,by rwa [neg_zero]⟩
  | add x y _ _ hx hy => exact ⟨movesAdd hx.1 hy.1,by rw [neg_add]; exact movesAdd hx.2 hy.2⟩
  | neg x _ hx => exact ⟨hx.2,by rw [neg_neg];exact hx.1⟩

private theorem bounded (f : C(MysiorPlane, ℝ)) :
    ∃ t, ∀ᶠ x in residual ℝ, |f (axis x)| ≤ t := by
  let G (n : ℕ) := {p | |f p| < (n : ℝ)}
  let A (n : ℕ) := {x | basic x (1/(n+1 : ℝ)) ⊆ G n}
  have ha : univ ⊆ ⋃ n, A n := by
    intro x _
    obtain ⟨n,hn⟩ := exists_nat_gt |f (axis x)|
    have hg : IsOpen (G n) := isOpen_lt f.continuous.abs continuous_const
    obtain ⟨ε,he,hs⟩ := (hasBasis_axis x).mem_iff.mp (hg.mem_nhds hn)
    obtain ⟨k,hk⟩ := exists_nat_one_div_lt he
    let m := max k n
    refine mem_iUnion.mpr ⟨m,fun y hy ↦ ?_⟩
    have hm : 1/(m+1 : ℝ) ≤ 1/(k+1 : ℝ) :=
      one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (Nat.cast_le.mpr (le_max_left _ _)) _)
    exact (show |f y| < (n : ℝ) from hs (basic_mono _ (hm.trans hk.le) hy)).trans_le
      (Nat.cast_le.mpr (le_max_right _ _))
  obtain ⟨n,x,_,hx⟩ := thicken isOpen_univ univ_nonempty A ha
  let U := (fun y ↦ y-1) ⁻¹' interior (closure (A n))
  have ho : IsOpen U := isOpen_interior.preimage (continuous_id.sub continuous_const)
  have hu : x+1 ∈ U := by simpa [U]
  have hc (y : ℝ) (hy : y ∈ U) : |f (axis y)| ≤ n := by
    have hm := (shift (G := G n) (d := 1) (ε := 1/(n+1 : ℝ)) (x := y-1)
      (.inr rfl) (by positivity) hy).1
    rw [sub_add_cancel] at hm
    exact (closure_minimal (s := G n) (t := {p | |f p| ≤ (n : ℝ)})
      (fun p h ↦ (show |f p| < (n : ℝ) from h).le)
      (isClosed_le f.continuous.abs continuous_const)) hm
  let s := {y | |f (axis y)| ≤ (n : ℝ)+1}
  have hd : Dense s := by
    apply dense_iff_inter_open.mpr
    rintro V hv ⟨v,hv'⟩
    have hg : Dense (AddSubgroup.closure ({Real.sqrt 2,1} : Set ℝ) : Set ℝ) :=
      dense_addSubgroupClosure_pair_iff.mpr (by simpa using irrational_sqrt_two)
    obtain ⟨d,hd,hd'⟩ := hg.exists_mem_open (hv.preimage (continuous_const.add continuous_id))
      (show ((fun y ↦ (x+1)+y) ⁻¹' V).Nonempty from ⟨v-(x+1),by simpa⟩)
    let W := U ∩ (fun y ↦ y+d) ⁻¹' V
    obtain ⟨T,ht,_,⟨y,hy⟩,ht'⟩ := (movesGroup f hd).1 W
      (ho.inter (hv.preimage (continuous_id.add continuous_const))) ⟨x+1,hu,hd'⟩
      n (n+1 : ℝ) (by linarith) (fun z hz ↦ hc z hz.1)
    exact ⟨y+d,(ht hy).2,ht' y hy⟩
  let H := {p | |f p| < (n : ℝ)+2}
  have hH : IsOpen H := isOpen_lt f.continuous.abs continuous_const
  have hh : axis '' s ⊆ H := by
    rintro _ ⟨y,hy,rfl⟩
    exact lt_of_le_of_lt (show |f (axis y)| ≤ (n : ℝ)+1 from hy) (by linarith)
  refine ⟨n+2,?_⟩
  filter_upwards [eventually_axis_mem_closure hd hH hh] with y hy
  exact (closure_minimal (s := H) (t := {p | |f p| ≤ (n : ℝ)+2})
    (fun p h ↦ (show |f p| < (n : ℝ)+2 from h).le)
    (isClosed_le f.continuous.abs continuous_const)) hy

/-- An ultrafilter containing the residual sets would have to converge on the axis. -/
theorem mysior : ¬RealcompactSpace MysiorPlane := by
  intro h
  have : (residual ℝ).NeBot := by
    refine ⟨fun h ↦ ?_⟩
    have he : (∅ : Set ℝ) ∈ residual ℝ := by rw [h]; exact mem_bot
    exact not_nonempty_empty (dense_of_mem_residual he).nonempty
  let F := Ultrafilter.of (residual ℝ)
  have hf (f : C(MysiorPlane, ℝ)) : ∃ y, Tendsto (f ∘ axis) F (𝓝 y) := by
    obtain ⟨t,ht⟩ := bounded f
    have hm : ↑(F.map (f ∘ axis)) ≤ 𝓟 (Icc (-t) t) := by
      rw [Ultrafilter.coe_map,le_principal_iff]
      exact Ultrafilter.of_le _ (ht.mono fun _ h ↦ abs_le.mp h)
    obtain ⟨y,_,hy⟩ := isCompact_iff_ultrafilter_le_nhds.mp isCompact_Icc _ hm
    exact ⟨y,hy⟩
  obtain ⟨p,hp⟩ := detects (F := F) axis hf
  obtain ⟨x,_,rfl⟩ := (isClosed_axis_image univ).mem_of_tendsto hp
    (Eventually.of_forall fun y ↦ mem_image_of_mem _ (mem_univ y))
  have hx := hp.eventually
    ((isOpen_basic x zero_lt_one).eventually_mem (axis_mem_basic x zero_lt_one))
  have hn : {x}ᶜ ∈ (F : Filter ℝ) :=
    Ultrafilter.of_le _ (residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x))
  obtain ⟨y,hy,hy'⟩ := (hx.and hn).exists
  exact hy' ((axis_mem_basic_iff zero_lt_one).mp hy)

end TopologyByExample.CoverMore

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ErdosCylinders
section _Consolidated_004

/-!
# Clopen cylinders in complete Erdős space

Near a point of almost maximal norm, finitely many rational coordinates
control Hilbert distance. Conversely, in any clopen neighbourhood we can
increase the norm a little while staying near its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology TopologicalSpace
open scoped lp InnerProductSpace

namespace TopologyByExample.CompleteErdosSpace

private theorem cylinder (x : CompleteErdosSpace) {δ : ℝ} (hd : 0 < δ) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ x ∈ W ∧
      ∀ y ∈ W, ‖y.val‖ ^ 2 ≤ ‖x.val‖ ^ 2 + δ ^ 2 / 16 → dist y x < δ := by
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.mp (tendsto_truncate x)) (δ / 4) (by positivity)
  let b := (truncate n x).val
  have hb : ‖x.val - b‖ < δ / 4 := by
    rw [← dist_eq_norm, dist_comm]
    exact hn n le_rfl
  let s := Finset.range n
  let f (v : s → ℚ) := ‖x.val‖ ^ 2 + δ ^ 2 / 16 -
    2 * inner ℝ (finiteVector s v) b + ‖b‖ ^ 2
  have hf : Continuous f := by
    unfold f
    exact (continuous_const.sub (continuous_const.mul
      ((continuous_finiteVector s).inner continuous_const))).add continuous_const
  have he (y : CompleteErdosSpace) : f (finiteCoordinates s y) =
      ‖x.val‖ ^ 2 + δ ^ 2 / 16 - 2 * inner ℝ y.val b + ‖b‖ ^ 2 := by
    have heq : inner ℝ (finiteVector s (finiteCoordinates s y)) b = inner ℝ y.val b := by
      rw [finiteVector_finiteCoordinates]
      change inner ℝ (truncate n y).val (∑ i ∈ Finset.range n, lp.single 2 i (x.val i)) =
        inner ℝ y.val (∑ i ∈ Finset.range n, lp.single 2 i (x.val i))
      simp only [inner_sum, lp.inner_single_right]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      rw [truncate_apply, ite_eq_left (Finset.mem_range.mp hi)]
    unfold f
    rw [heq]
  have hx : f (finiteCoordinates s x) < (δ / 2) ^ 2 := by
    rw [he]
    nlinarith [norm_sub_sq_real x.val b, norm_nonneg (x.val - b)]
  have : CompletelyRegularSpace ℚ := inferInstance
  have : CompletelyRegularSpace (s → ℚ) := inferInstance
  have : Countable (s → ℚ) := inferInstance
  have : ZeroDimensionalSpace (s → ℚ) := inferInstance
  obtain ⟨U, hU, hxU, hsub⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_lt hf (continuous_const (y := (δ / 2) ^ 2))) (x := finiteCoordinates s x) hx
  refine ⟨finiteCoordinates s ⁻¹' U, hU.preimage (continuous_finiteCoordinates s), hxU, ?_⟩
  intro y hy hy'
  have ht : f (finiteCoordinates s y) < (δ / 2) ^ 2 := hsub hy
  rw [he] at ht
  have hly : ‖y.val - b‖ < δ / 2 := by
    nlinarith [norm_sub_sq_real y.val b, norm_nonneg (y.val - b)]
  change dist y.val x.val < δ
  refine (dist_triangle y.val b x.val).trans_lt ?_
  rw [dist_comm b x.val, dist_eq_norm, dist_eq_norm]
  linarith

/-- A bounded subset meets a clopen refinement in a nonempty set of arbitrarily
small diameter. -/
theorem exists_clopen_small_diam {A V : Set CompleteErdosSpace}
    (hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M) (hv : IsClopen V) (hne : (A ∩ V).Nonempty)
    {ε : ℝ} (he : 0 < ε) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ W ⊆ V ∧ (A ∩ W).Nonempty ∧
      ∀ x ∈ A ∩ W, ∀ y ∈ A ∩ W, dist x y < ε := by
  let S := (fun x : CompleteErdosSpace ↦ ‖x.val‖ ^ 2) '' (A ∩ V)
  obtain ⟨M, hM⟩ := hb
  have hb' : BddAbove S := by
    refine ⟨M ^ 2, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact pow_le_pow_left₀ (norm_nonneg _) (hM x hx.1) _
  obtain ⟨_, ⟨x, hx, rfl⟩, hsup⟩ := exists_lt_of_lt_csSup (show S.Nonempty from hne.image _)
    (sub_lt_self (sSup S) (show 0 < (ε / 2) ^ 2 / 16 by positivity))
  obtain ⟨U, hU, hxU, hu⟩ := cylinder x (show 0 < ε / 2 by positivity)
  refine ⟨V ∩ U, hv.inter hU, inter_subset_left, ⟨x, hx.1, hx.2, hxU⟩, ?_⟩
  have near (z : CompleteErdosSpace) (hz : z ∈ A ∩ (V ∩ U)) : dist z x < ε / 2 := by
    have hz' : ‖z.val‖ ^ 2 ≤ sSup S := le_csSup hb' ⟨z, ⟨hz.1, hz.2.1⟩, rfl⟩
    exact hu z hz.2.2 (by linarith)
  intro z hz y hy
  exact (dist_triangle z x y).trans_lt (by rw [dist_comm x y]; linarith [near z hz, near y hy])

/-- A uniform gain in norm near the centre is possible inside every clopen
neighbourhood, however small. -/
theorem exists_growth (x : CompleteErdosSpace) {δ : ℝ} (hd : 0 < δ) :
    ∃ r : ℝ, ‖x.val‖ < r ∧ ∀ W : Set CompleteErdosSpace, IsClopen W → x ∈ W →
      ∃ y ∈ W, dist y x < δ ∧ r < ‖y.val‖ := by
  obtain ⟨U, hU, hxU, hu⟩ := cylinder x hd
  let b := ‖x.val‖ ^ 2 + δ ^ 2 / 16
  have hb : ‖x.val‖ < Real.sqrt b :=
    (Real.lt_sqrt (norm_nonneg _)).mpr (by unfold b; nlinarith)
  obtain ⟨r, hr, hr'⟩ := exists_between hb
  refine ⟨r, hr, fun W hw hx ↦ ?_⟩
  by_contra! h
  let D := (W ∩ U) ∩ {y : CompleteErdosSpace | ‖y.val‖ ≤ r}
  have hD : IsClopen D := by
    have hc : Continuous (fun y : CompleteErdosSpace ↦ ‖y.val‖) := continuous_subtypeVal.norm
    refine ⟨(hw.isClosed.inter hU.isClosed).inter (isClosed_le hc continuous_const), ?_⟩
    have he : D = (W ∩ U) ∩ {y : CompleteErdosSpace | ‖y.val‖ < Real.sqrt b} := by
      refine Subset.antisymm (fun y hy ↦ ⟨hy.1, lt_of_le_of_lt hy.2 hr'⟩) ?_
      rintro y ⟨hy, hy'⟩
      have hsq := (Real.lt_sqrt (norm_nonneg y.val)).mp hy'
      exact ⟨hy, h y hy.1 (hu y hy.2 hsq.le)⟩
    rw [he]
    exact (hw.isOpen.inter hU.isOpen).inter (isOpen_lt hc continuous_const)
  exact not_clopen_bounded hD ⟨x, ⟨hx, hxU⟩, hr.le⟩ r (fun _ hy ↦ hy.2)

end TopologyByExample.CompleteErdosSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.ErdosInfinityFixed
section _Consolidated_005

/-!
# Fixed points on the dyadic Erdős dispersion space

Nested clopen patches shrink the fibre over infinity to a point but allow
growth of the norm just outside that fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter Metric

namespace TopologyByExample.CompleteErdosInfinity

private theorem bounded_away {U : Set CompleteErdosInfinity} (hu : IsOpen U) (hp : point ∈ U) :
    ∃ M : ℝ, ∀ x : CompleteErdosSpace, ofErdos x ∉ U → ‖x.val‖ ≤ M := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hu point hp
  refine ⟨r⁻¹, fun x hx ↦ ?_⟩
  have hd : r ≤ dist (ofErdos x) point := le_of_not_gt fun h ↦ hx (hball h)
  rw [dist_ofErdos_point] at hd
  have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
  have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
  linarith

private theorem patch_connected {W : Set CompleteErdosSpace} (hw : IsClopen W) :
    IsPreconnected (insert point (ofErdos '' W)) := by
  let S := insert point (ofErdos '' W)
  have aux (U V : Set CompleteErdosInfinity) (hu : IsOpen U) (hv : IsOpen V)
      (hp : point ∈ U) (hcov : S ⊆ U ∪ V) (hne : (S ∩ V).Nonempty)
      (hd : ∀ z ∈ S, z ∈ U → z ∉ V) : False := by
    obtain ⟨M, hm⟩ := bounded_away hu hp
    let B := W ∩ ofErdos ⁻¹' V
    have hc : IsClopen B := by
      refine ⟨isOpen_compl_iff.mp ?_, hw.isOpen.inter (hv.preimage continuous_ofErdos)⟩
      have he : Bᶜ = Wᶜ ∪ ofErdos ⁻¹' U := by
        ext x
        by_cases hx : x ∈ W
        · have hs : ofErdos x ∈ S := Or.inr ⟨x, hx, rfl⟩
          have hc := hcov hs
          simp only [B, mem_compl_iff, mem_inter_iff, mem_preimage, mem_union, hx, true_and,
            not_true_eq_false, false_or]
          exact ⟨fun h ↦ hc.resolve_right h, hd _ hs⟩
        simp [B, hx]
      rw [he]
      exact hw.compl.isOpen.union (hu.preimage continuous_ofErdos)
    have hn : B.Nonempty := by
      obtain ⟨z, hz, hzv⟩ := hne
      rcases hz with rfl | ⟨x, hx, rfl⟩
      · exact (hd _ (mem_insert _ _) hp hzv).elim
      exact ⟨x, hx, hzv⟩
    exact CompleteErdosSpace.not_clopen_bounded hc hn M fun x hx ↦
      hm x fun h ↦ hd _ (Or.inr ⟨x, hx.1, rfl⟩) h hx.2
  intro U V hu hv hcov hne hne'
  by_contra h
  rcases hcov (mem_insert _ _) with hp | hp
  · exact aux U V hu hv hp hcov hne' (fun z hz h1 h2 ↦ h ⟨z, hz, h1, h2⟩)
  exact aux V U hv hu hp (by rwa [union_comm]) hne
    (fun z hz h1 h2 ↦ h ⟨z, hz, h2, h1⟩)

variable {Y : Type*} [TopologicalSpace Y] {p : Y}

private theorem constant_on_patch (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {f : CompleteErdosInfinity → Y}
    (hf : Continuous f) (hp : f point ≠ p)
    {W : Set CompleteErdosSpace} (hw : IsClopen W)
    (ha : ∀ x ∈ W, f (ofErdos x) ≠ p) {x : CompleteErdosSpace} (hx : x ∈ W) :
    f (ofErdos x) = f point := by
  have h := (patch_connected hw).image f hf.continuousOn
  refine ht _ ?_ h
    (mem_image_of_mem f (Or.inr ⟨x, hx, rfl⟩)) (mem_image_of_mem f (mem_insert _ _))
  rintro _ ⟨z, hz, rfl⟩
  rcases hz with rfl | ⟨y, hy, rfl⟩
  · exact hp
  exact ha y hy

open CompleteErdosSpace

private theorem fibre_patch {A : Set CompleteErdosSpace} (hc : IsClosed A)
    (hne : A.Nonempty) (hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M) :
    ∃ x ∈ A, ∀ ε : ℝ, 0 < ε → ∃ W : Set CompleteErdosSpace, IsClopen W ∧
      x ∈ W ∧ ∀ y ∈ A ∩ W, dist y x < ε := by
  let D := {V : Set CompleteErdosSpace // IsClopen V ∧ (A ∩ V).Nonempty}
  let r := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have step (n : ℕ) (V : D) : ∃ W : D, W.val ⊆ V.val ∧
      ∀ x ∈ A ∩ W.val, ∀ y ∈ A ∩ W.val, dist x y < r n := by
    obtain ⟨W, hw, hsub, hn, hd⟩ := exists_clopen_small_diam hb V.property.1 V.property.2
      (show 0 < r n by unfold r; positivity)
    exact ⟨⟨W, hw, hn⟩, hsub, hd⟩
  choose next hs hd using step
  let W : ℕ → D := Nat.rec ⟨univ, isClopen_univ, by simpa using hne⟩ next
  have hm : Antitone fun n ↦ (W n).val := antitone_nat_of_succ_le fun n ↦ hs n (W n)
  choose u hu using fun n ↦ (W n).property.2
  have small (ε : ℝ) (he : 0 < ε) : ∃ n, r n < ε :=
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds he)).exists
  have hcu : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε he ↦ ?_
    obtain ⟨n, hn⟩ := small ε he
    refine ⟨n+1, fun i hi j hj ↦ lt_trans ?_ hn⟩
    exact hd n (W n) _ ⟨(hu i).1, hm hi (hu i).2⟩ _ ⟨(hu j).1, hm hj (hu j).2⟩
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
  have hxa := hc.mem_of_tendsto hx (Eventually.of_forall fun n ↦ (hu n).1)
  have hxw (n : ℕ) : x ∈ (W n).val :=
    (W n).property.1.isClosed.mem_of_tendsto hx
      ((eventually_ge_atTop n).mono fun i hi ↦ hm hi (hu i).2)
  refine ⟨x, hxa, fun ε he ↦ ?_⟩
  obtain ⟨n, hn⟩ := small ε he
  exact ⟨_, (W (n+1)).property.1, hxw (n+1), fun y hy ↦
    lt_trans (hd n (W n) y hy _ ⟨hxa, hxw (n+1)⟩) hn⟩

/-- A nonconstant map to a T₁ dispersion space must send infinity to the dispersion point. -/
theorem constant_of_moves_point [T1Space Y] (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {f : CompleteErdosInfinity → Y} (hf : Continuous f) (hp : f point ≠ p)
    (z : CompleteErdosInfinity) : f z = f point := by
  let A := (f ∘ ofErdos) ⁻¹' {p}
  have hc : IsClosed A := isClosed_singleton.preimage (hf.comp continuous_ofErdos)
  by_cases hn : A.Nonempty
  · obtain ⟨M, hm⟩ := bounded_away (U := f ⁻¹' {p}ᶜ)
      (isClosed_singleton.isOpen_compl.preimage hf) hp
    have hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M :=
      ⟨M, fun x hx ↦ hm x fun h ↦ h hx⟩
    obtain ⟨x, hx, hpatch⟩ := fibre_patch hc hn hb
    have ho := (isClosed_singleton (x := f point)).isOpen_compl.preimage
      (hf.comp continuous_ofErdos)
    have hne : f (ofErdos x) ≠ f point := fun h ↦ hp (h.symm.trans hx)
    obtain ⟨δ, hd, hball⟩ := Metric.isOpen_iff.mp ho x hne
    obtain ⟨r, hr, hg⟩ := exists_growth x hd
    obtain ⟨W, hw, hxw, hs⟩ := hpatch _ (sub_pos.mpr hr)
    obtain ⟨y, hy, hdist, hyr⟩ := hg W hw hxw
    obtain ⟨V, hv, hyv, hh⟩ := exists_clopen_norm_gt hyr
    exfalso
    apply hball hdist
    refine constant_on_patch ht hf hp (hw.inter hv) (fun z hz h ↦ ?_) ⟨hy, hyv⟩
    have h1 := hs z ⟨h, hz.1⟩
    have h2 := hh z hz.2
    have h3 := norm_sub_norm_le z.val x.val
    rw [← dist_eq_norm] at h3
    change _ ≤ dist z x at h3
    linarith
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · rfl
  exact constant_on_patch ht hf hp isClopen_univ (fun y _ h ↦ hn ⟨y, h⟩) (mem_univ x)

/-- Jointly surjective continuous branches meeting at the dispersion point suffice. -/
theorem fixed_of_branches [T1Space Y] (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {ι : Type*} (b : ι → CompleteErdosInfinity → Y) (hc : ∀ i, Continuous (b i))
    (hp : ∀ i, b i point = p) (hs : ∀ y, ∃ i x, b i x = y) : FixedPointProperty Y := by
  constructor
  intro f hf
  by_cases he : f p = p
  · exact ⟨p, he⟩
  obtain ⟨i, x, hx⟩ := hs (f p)
  have h := constant_of_moves_point ht (hf.comp (hc i)) (by simpa [Function.comp, hp]) x
  exact ⟨f p, by simpa only [Function.comp_apply, hx, hp] using h⟩

/-- Every continuous self-map of the complete Erdős dispersion space has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty CompleteErdosInfinity :=
  fixed_of_branches isTotallyDisconnected_compl_point (fun _ : Unit ↦ id)
    (fun _ ↦ continuous_id) (fun _ ↦ rfl) (fun x ↦ ⟨(), x, rfl⟩)

open CollapsedErdosInfinity

/-- The quotient collapsing a countable closed set containing infinity also has fixed points. -/
theorem collapsed_fixedPointProperty : FixedPointProperty CollapsedErdosInfinity :=
  fixed_of_branches (Collapse.isTotallyDisconnected_compl_collapsed
    collapsedSet_spec.2.2.2.1 collapsedSet_spec.1 isTotallyDisconnected_compl_point)
    (fun _ : Unit ↦ Collapse.mk collapsedSet) (fun _ ↦ Collapse.continuous_mk)
    (fun _ ↦ rfl) fun y ↦ ⟨(), Collapse.surjective_mk y⟩

end TopologyByExample.CompleteErdosInfinity

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.FiniteDimensionalSobriety
section _Consolidated_006

/-!
# Dimension and irreducible subsets

Closed irreducible subspaces of a finite-dimensional T₁ space are singletons.
For a Baire hyperconnected space a countable cover by zero-dimensional pieces
forces a dense zero-dimensional subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Finite-dimensional T₁ spaces are sober. -/
theorem soberSpace_of_t1_finiteDimensional [T1Space X] [FiniteDimensionalSpace X] :
    SoberSpace X where
  toT0Space := inferInstance
  toQuasiSober := by
    refine ⟨fun {S} hi hc ↦ ?_⟩
    have : FiniteDimensionalSpace S :=
      PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal
    have : PreirreducibleSpace S := isPreirreducible_iff_preirreducibleSpace.mp hi.2
    have : Finite S := finite_of_preirreducible_t1_finiteDimensional
    have hs : S.Subsingleton :=
      DiscreteTopology.isDiscrete.subsingleton_of_isPreirreducible hi.2
    obtain ⟨x,hx⟩ := hi.1
    exact ⟨x,isGenericPoint_def.mpr (isClosed_singleton.closure_eq.trans
      (hs.eq_singleton_of_mem hx).symm)⟩

/-- A countable cover by zero-dimensional subspaces of a nonempty Baire
hyperconnected space has a member containing a dense singleton. -/
theorem exists_dense_singleton_of_baire_preirreducible_countableDimensional
    [Nonempty X] [BaireSpace X] [PreirreducibleSpace X]
    [CountableDimensionalSpace X] : ∃ x : X, Dense ({x} : Set X) := by
  obtain ⟨A,hc,ha⟩ := CountableDimensionalSpace.out (X := X)
  have hu : ⋃ n, closure (A n) = univ := eq_univ_of_forall fun x ↦
    (iUnion_mono (fun n ↦ subset_closure (s := A n))) (hc.symm ▸ mem_univ x : x ∈ ⋃ n, A n)
  obtain ⟨n,hn⟩ := nonempty_interior_of_iUnion_of_closed (fun n ↦ isClosed_closure) hu
  have hd : Dense (A n) := by
    rw [← dense_closure]
    exact (isOpen_interior.dense hn).mono interior_subset
  have hi : IsPreirreducible (A n) :=
    isPreirreducible_iff_closure.mp (hd.closure_eq.symm ▸
      PreirreducibleSpace.isPreirreducible_univ)
  have : ZeroDimensionalSpace (A n) := ha n
  have : PreirreducibleSpace (A n) := isPreirreducible_iff_preirreducibleSpace.mp hi
  obtain ⟨x,hx⟩ := hd.nonempty
  refine ⟨x,dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨y,hy,hy'⟩ := dense_iff_inter_open.mp hd U hu hn
  obtain ⟨C,hc,hyc,hsub⟩ := exists_isClopen_mem_of_isOpen
    (hu.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ A n)))
    (show (⟨y,hy'⟩ : A n) ∈ Subtype.val ⁻¹' U from hy)
  exact ⟨x,hsub (show (⟨x,hx⟩ : A n) ∈ C by rw [hc.eq_univ ⟨_,hyc⟩]; trivial),rfl⟩

variable [BaireSpace X] [PreirreducibleSpace X] [CountableDimensionalSpace X]

/-- A dense singleton, or the empty set in the empty space, gives separability. -/
theorem separable_of_baire_preirreducible_countableDimensional : SeparableSpace X := by
  rcases isEmpty_or_nonempty X with h|h
  · infer_instance
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
  exact ⟨_,countable_singleton x,hx⟩

/-- A dense singleton gives a contraction. -/
theorem contractible_of_baire_preirreducible_countableDimensional [Nonempty X] :
    ContractibleSpace X := by
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
  exact SpecializationContractions.contractible_of_extremum x
    (.inr fun y ↦ specializes_iff_mem_closure.mpr (hx y))

/-- In the T₀ case the dense point is unique, hence fixed. -/
theorem homeomorphismFixedPoint_of_baire_preirreducible_t0_countableDimensional
    [Nonempty X] [T0Space X] : HomeomorphismFixedPointProperty X where
  out f := by
    obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
    refine ⟨x,SpecLE.antisymm (hx _) ?_⟩
    have he := (specializes_iff_mem_closure.mpr (hx (f.symm x))).map f.continuous
    rw [f.apply_symm_apply] at he
    exact specializes_iff_mem_closure.mp he

/-- A locally closed dense singleton is open. -/
theorem isolated_of_baire_preirreducible_td_countableDimensional
    [Nonempty X] [TDSpace X] : HasIsolatedPoint X := by
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
  obtain ⟨U,V,hu,hv,he⟩ := TDSpace.isLocallyClosed_singleton x
  have hv' : V = univ := eq_univ_of_forall fun y ↦
    closure_minimal (show {x} ⊆ V from he.symm ▸ inter_subset_right) hv (hx y)
  exact ⟨x,by rw [he,hv',inter_univ]; exact hu⟩

/-- A Baire hyperconnected countable-dimensional T₁ space has at most one point. -/
theorem subsingleton_of_baire_preirreducible_t1_countableDimensional
    [T1Space X] : Subsingleton X := by
  rcases isEmpty_or_nonempty X with h|h
  · infer_instance
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional
    (X := X)
  have he : ({x} : Set X) = univ := isClosed_singleton.closure_eq.symm.trans hx.closure_eq
  exact subsingleton_univ_iff.mp (he ▸ subsingleton_singleton)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.FiniteKrullDimension
section _Consolidated_007

/-!
# Krull dimension of finite T₀ spaces

The specialization-order comparison and the strict drop on proper closed
subspaces are adapted from OpenAI's topology library (see LICENSING.md).
The finite-space criteria concern Krull dimension, distinct from covering dimension.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Order

namespace TopologyByExample

attribute [local instance] specializationOrder in
/-- On a sober space, the Krull dimension counts chains of points under specialisation. -/
lemma topologicalKrullDim_eq_krullDim (X : Type*) [TopologicalSpace X] [T0Space X]
    [QuasiSober X] : topologicalKrullDim X = Order.krullDim X :=
  Order.krullDim_eq_of_orderIso irreducibleSetEquivPoints

section

variable {X : Type*} [TopologicalSpace X] [IrreducibleSpace X]

/-- A proper closed subspace of an irreducible space has dimension strictly below any
finite upper bound for the ambient dimension. Empty subspaces have dimension `⊥`, so this
also includes the dimension-zero case. -/
theorem topologicalKrullDim_lt_of_isClosed_of_ne_univ {S : Set X}
    (hS : IsClosed S) (hproper : S ≠ Set.univ) {n : ℕ}
    (hdim : topologicalKrullDim X ≤ n) : topologicalKrullDim S < n := by
  apply krullDim_lt_coe_iff.mpr
  intro l
  let φ := IrreducibleCloseds.map (Subtype.val : S → X) continuous_subtypeVal
  have hφ : StrictMono φ :=
    IrreducibleCloseds.map_strictMono_of_isInducing IsInducing.subtypeVal
  let topX : IrreducibleCloseds X :=
    ⟨Set.univ, IrreducibleSpace.isIrreducible_univ X, isClosed_univ⟩
  have hlast : (l.map φ hφ).last < topX := by
    refine lt_of_le_of_ne (fun _ _ => Set.mem_univ _) ?_
    intro he
    have hsub : (φ l.last : Set X) ⊆ S :=
      closure_minimal (by rintro _ ⟨x, _, rfl⟩; exact x.property) hS
    have he' : φ l.last = topX := he
    rw [he'] at hsub
    exact hproper (Set.Subset.antisymm (Set.subset_univ S) hsub)
  have hle := (LTSeries.length_le_krullDim ((l.map φ hφ).snoc topX hlast)).trans hdim
  have hnat : l.length + 1 ≤ n := by
    have hlen : ((l.length + 1 : ℕ) : WithBot ℕ∞) ≤ n := by simpa using hle
    exact ENat.natCast_le_natCast.mp (WithBot.coe_le_coe.mp hlen)
  omega

end

namespace FiniteT0

variable (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The empty space has dimension bottom. All other discrete finite spaces have
Krull dimension zero. -/
theorem krullDim_nonpos_iff_discrete : topologicalKrullDim X ≤ 0 ↔ DiscreteTopology X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  let _ : SoberSpace X := soberSpace_of_finite_of_t0Space
  rw [topologicalKrullDim_eq_krullDim, krullDim_nonpos_iff_forall_isMax,
    discreteTopology_iff_isOpen_singleton]
  exact forall_congr' fun x ↦ (isOpen_singleton_iff_isMax x).symm

/-- A finite T₀ space has Krull dimension at most one precisely when each
singleton is closed or open. -/
theorem krullDim_le_one_iff_singletons :
    topologicalKrullDim X ≤ 1 ↔ ∀ x : X, IsClosed ({x} : Set X) ∨ IsOpen ({x} : Set X) := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  let _ : SoberSpace X := soberSpace_of_finite_of_t0Space
  rw [topologicalKrullDim_eq_krullDim, krullDim_le_one_iff]
  simp only [isClosed_singleton_iff_isMin, isOpen_singleton_iff_isMax]

end FiniteT0

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.FinitePosetDimension
section _Consolidated_008

/-!
# Covering dimension in the upper set topology

The principal upper sets of the minimal elements form a canonical cover. For any open
cover, assigning each minimal element to one original member gives a shrinking with order
bounded by that of the canonical cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

variable {α : Type*} [PartialOrder α] [Finite α]

/-- The set of minimal elements below a given point. -/
def minimalBelow (x : α) : Set α := {a | IsMin a ∧ a ≤ x}

private theorem exists_minimalBelow (x : α) : (minimalBelow x).Nonempty := by
  obtain ⟨a, hax, ha⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : α ↦ True) x trivial
  exact ⟨a, fun _ hb ↦ ha.2 trivial hb, hax⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

omit [Finite α] in
private theorem open_Ici (a : α) : IsOpen (Ici a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)

/-- The covering dimension bound is the pointwise multiplicity bound of the principal
open sets of the minimal elements. -/
theorem coveringDimLe_iff (n : ℕ) :
    CoveringDimLe α n ↔ ∀ x : α, (minimalBelow x).ncard ≤ n + 1 := by
  classical
  let M := {a : α // IsMin a}
  constructor
  · intro h x
    let : Fintype M := Fintype.ofFinite M
    let e : M ≃ Fin (Fintype.card M) := Fintype.equivFin M
    let U (i : Fin (Fintype.card M)) : Set α := Ici (e.symm i).val
    have hUc : (⋃ i, U i) = univ := by
      apply eq_univ_of_forall
      intro y
      obtain ⟨a, ha, hay⟩ := exists_minimalBelow y
      exact mem_iUnion.mpr ⟨e ⟨a, ha⟩, by simpa [U] using hay⟩
    obtain ⟨V, hVo, hVU, hVc, hVn⟩ := h _ U (fun i ↦ open_Ici (e.symm i).val) hUc
    have min_mem_V (a : M) : a.val ∈ V (e a) := by
      obtain ⟨i, hi⟩ : ∃ i, a.val ∈ V i := mem_iUnion.mp (by simp [hVc])
      have hle : (e.symm i).val ≤ a.val := hVU i hi
      have heq : e.symm i = a := Subtype.ext (hle.antisymm (a.property hle))
      have hei : i = e a := by rw [← heq, e.apply_symm_apply]
      rwa [← hei]
    let f (a : minimalBelow x) : {i | x ∈ V i} :=
      ⟨e ⟨a.val, a.property.1⟩,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hVo _) a.property.2 (min_mem_V _)⟩
    have hf : Function.Injective f := by
      intro a b hab
      have hab' : (⟨a.val, a.property.1⟩ : M) = ⟨b.val, b.property.1⟩ :=
        e.injective (congrArg Subtype.val hab)
      exact Subtype.ext (congrArg (fun c : M ↦ c.val) hab')
    exact (Nat.card_le_card_of_injective f hf).trans (hVn x)
  · intro h m U hUo hUc
    have hchoose (a : M) : ∃ i, a.val ∈ U i := mem_iUnion.mp (by simp [hUc])
    choose idx hidx using hchoose
    let V (i : Fin m) : Set α := {x | ∃ a : M, idx a = i ∧ a.val ≤ x}
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · intro i
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hxy ⟨a, ha, hax⟩ ↦
        ⟨a, ha, hax.trans hxy⟩
    · rintro i x ⟨a, rfl, hax⟩
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo _) hax (hidx a)
    · apply eq_univ_of_forall
      intro x
      obtain ⟨a, ha, hax⟩ := exists_minimalBelow x
      exact mem_iUnion.mpr ⟨idx ⟨a, ha⟩, ⟨⟨a, ha⟩, rfl, hax⟩⟩
    · intro x
      let f (a : minimalBelow x) := idx ⟨a.val, a.property.1⟩
      have hsub : {i | x ∈ V i} ⊆ Set.range f := by
        rintro i ⟨a, hai, hax⟩
        exact ⟨⟨a.val, a.property, hax⟩, hai⟩
      exact (ncard_le_ncard hsub).trans
        ((by simpa only [image_univ, ncard_univ, Nat.card_coe_set_eq] using
          ncard_image_le (f := f) (s := univ) : (Set.range f).ncard ≤ (minimalBelow x).ncard).trans
          (h x))

/-- Covering dimension at most one means that at most two minimal elements lie below
any point. -/
theorem dimAtMostOneSpace_iff :
    DimAtMostOneSpace α ↔ ∀ x : α, (minimalBelow x).ncard ≤ 2 :=
  ⟨fun h ↦ (coveringDimLe_iff 1).mp h.out, fun h ↦ ⟨(coveringDimLe_iff 1).mpr h⟩⟩

/-- Normality is precisely the dimension-zero covering condition in a finite upper set topology. -/
theorem normalSpace_iff_coveringDimLe_zero : NormalSpace α ↔ CoveringDimLe α 0 := by
  rw [FiniteT0.normalSpace_iff_unique_minimum_below, coveringDimLe_iff]
  simp only [zero_add, ncard_le_one_iff_subsingleton]
  constructor
  · exact fun h x a ha b hb ↦ h x a b ha.1 hb.1 ha.2 hb.2
  · exact fun h x a b ha hb hax hbx ↦ h x ⟨ha, hax⟩ ⟨hb, hbx⟩

end TopologyByExample.FinitePoset

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.IndecomposableHomogeneity
section _Consolidated_009

/-!
# Indecomposable continua and strong local homogeneity

Every composant of a nondegenerate indecomposable continuum is dense and proper.
If a homeomorphism fixes a point outside its support, it preserves that point's
composant. This obstructs strong local homogeneity.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5105

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

/-- A nondegenerate compact Hausdorff second-countable indecomposable continuum is not strongly
locally homogeneous. -/
theorem not_slh_of_indecomposable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [SecondCountableTopology X] [ConnectedSpace X] [Nontrivial X]
    (hInd : IndecomposableSpace X) : ¬StronglyLocallyHomogeneousSpace X := by
  intro hslh
  let x : X := Classical.choice inferInstance
  obtain ⟨y, hy⟩ : ∃ y : X, y ∉ composant x := by
    by_contra hall
    push Not at hall
    exact hInd.composant_ne_univ x (eq_univ_of_forall hall)
  have hxy : x ≠ y := fun h ↦ hy (h ▸ mem_composant_self x)
  obtain ⟨U, hUo, hxU, hUsub, hU⟩ := hslh.out x ({y}ᶜ) isClosed_singleton.isOpen_compl hxy
  have hyU : y ∉ U := fun hy' ↦ hUsub hy' rfl
  obtain ⟨z, hzU, hzy⟩ := (dense_composant y).inter_open_nonempty U hUo ⟨x, hxU⟩
  obtain ⟨h, hzx, hfix⟩ := hU z hzU x hxU
  have hhy : h y = y := hfix y hyU
  obtain ⟨K, hKc, hKp, hKne, hyK, hzK⟩ := hzy
  have hx_comp_y : x ∈ composant y := by
    refine ⟨h '' K, hKc.image h.continuous, hKp.image h h.continuous.continuousOn, ?_,
      ⟨y, hyK, hhy⟩, ⟨z, hzK, hzx⟩⟩
    intro huniv
    apply hKne
    ext w
    simp only [mem_univ, iff_true]
    have hw : h w ∈ h '' K := huniv ▸ mem_univ (h w)
    obtain ⟨v, hvK, hvw⟩ := hw
    exact h.injective hvw ▸ hvK
  exact hy (mem_composant_symm hx_comp_y)

end TopologyByExample.OpenProblems.Solutions.TbeOp5105

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.MillerPlaneCarrier
section _Consolidated_010

/-!
# The compact plane carrier with a rectangular Cantor strip

Reflected Cantor coordinates form the vertical strip. Above it lie arches
with a common center; below it lie arches in disjoint shrinking horizontal
intervals, with a retained exceptional vertical segment. The actual continuous
parametrization has compact image and its intersection with the specified
rectangle is exactly the Cantor set times a nondegenerate interval.
Identification with the tent inverse limit is established separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerPlane

open MillerCantor

/-- The lower arches, including the exceptional vertical end segment. -/
def lower (p : (ℕ → Bool) × I) : ℝ × ℝ :=
  let z := arch (center p.1) (coordinate p.1) (1 - 4 * (p.2 : ℝ))
  (z.1, -1 - z.2)

/-- The middle vertical Cantor strip. -/
def middle (p : (ℕ → Bool) × I) : ℝ × ℝ := (coordinate p.1, 4 * (p.2 : ℝ) - 2)

/-- The upper arches pair reflected Cantor coordinates. -/
def upper (p : (ℕ → Bool) × I) : ℝ × ℝ :=
  let z := arch (1 / 2) (coordinate p.1) (4 * (p.2 : ℝ) - 3)
  (z.1, 1 + z.2)

/-- The lower-arch parametrization is continuous. -/
theorem continuous_lower : Continuous lower := by
  have hc := continuous_center.comp (continuous_fst : Continuous (Prod.fst : (ℕ → Bool) × I → _))
  have hx := coordinate.continuous.comp
    (continuous_fst : Continuous (Prod.fst : (ℕ → Bool) × I → _))
  unfold lower arch
  fun_prop

/-- The middle-strip parametrization is continuous. -/
theorem continuous_middle : Continuous middle := by
  unfold middle
  fun_prop

/-- The upper-arch parametrization is continuous. -/
theorem continuous_upper : Continuous upper := by
  unfold upper arch
  fun_prop

/-- The lower arches agree with the strip at its lower edge. -/
theorem lower_eq_middle {p : (ℕ → Bool) × I} (hp : (p.2 : ℝ) = 1 / 4) :
    lower p = middle p := by
  unfold lower middle
  rw [hp]
  norm_num [arch]

/-- The upper arches agree with the strip at its upper edge. -/
theorem middle_eq_upper {p : (ℕ → Bool) × I} (hp : (p.2 : ℝ) = 3 / 4) :
    middle p = upper p := by
  unfold middle upper
  rw [hp]
  norm_num [arch]

/-- The complete continuous plane parametrization. -/
def parameterMap : C((ℕ → Bool) × I, ℝ × ℝ) where
  toFun p := if (p.2 : ℝ) ≤ 1 / 4 then lower p
    else if (p.2 : ℝ) ≤ 3 / 4 then middle p else upper p
  continuous_toFun := by
    apply continuous_lower.if_le
      (continuous_middle.if_le continuous_upper
        (continuous_subtypeVal.comp continuous_snd) continuous_const
        (fun _ hp ↦ middle_eq_upper hp))
      (continuous_subtypeVal.comp continuous_snd) continuous_const
    intro p hp
    change (p.2 : ℝ) = 1 / 4 at hp
    change lower p = if (p.2 : ℝ) ≤ 3 / 4 then middle p else upper p
    rw [ite_eq_left (by linarith : (p.2 : ℝ) ≤ 3 / 4)]
    exact lower_eq_middle hp

/-- In the middle time interval the parametrization is the vertical strip. -/
theorem parameterMap_of_middle {p : (ℕ → Bool) × I}
    (hp : (p.2 : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4)) : parameterMap p = middle p := by
  change (if (p.2 : ℝ) ≤ 1 / 4 then lower p
    else if (p.2 : ℝ) ≤ 3 / 4 then middle p else upper p) = _
  by_cases he : (p.2 : ℝ) ≤ 1 / 4
  · rw [ite_eq_left he]
    exact lower_eq_middle (le_antisymm he hp.1)
  · rw [ite_eq_right he, ite_eq_left hp.2]

/-- The actual compact plane carrier. -/
def carrier : Set (ℝ × ℝ) := range parameterMap

/-- The carrier is compact as the image of a compact binary product. -/
theorem isCompact_carrier : IsCompact carrier := isCompact_range parameterMap.continuous

/-- A parameter whose image lies in the vertical band is in the middle time interval. -/
theorem middle_time_of_image_band (p : (ℕ → Bool) × I)
    (hp : (parameterMap p).2 ∈ Icc (-1 : ℝ) 1) :
    (p.2 : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4) := by
  by_cases hl : (p.2 : ℝ) ≤ 1 / 4
  · have he : parameterMap p = lower p := by
      change (if (p.2 : ℝ) ≤ 1 / 4 then _ else _) = _
      exact ite_eq_left hl
    rw [he] at hp
    change -1 ≤ -1 - (1 + |coordinate p.1 - center p.1|) * (1 - 4 * (p.2 : ℝ)) ∧
      -1 - (1 + |coordinate p.1 - center p.1|) * (1 - 4 * (p.2 : ℝ)) ≤ 1 at hp
    have hab := abs_nonneg (coordinate p.1 - center p.1)
    have hprod := mul_nonneg hab (show 0 ≤ 1 - 4 * (p.2 : ℝ) by linarith)
    constructor <;> nlinarith [hp.1]
  · have hl' : 1 / 4 < (p.2 : ℝ) := lt_of_not_ge hl
    by_cases hu : (p.2 : ℝ) ≤ 3 / 4
    · exact ⟨hl'.le, hu⟩
    · have he : parameterMap p = upper p := by
        change (if (p.2 : ℝ) ≤ 1 / 4 then _ else if (p.2 : ℝ) ≤ 3 / 4 then _ else _) = _
        rw [ite_eq_right hl, ite_eq_right hu]
      rw [he] at hp
      change -1 ≤ 1 + (1 + |coordinate p.1 - 1 / 2|) * (4 * (p.2 : ℝ) - 3) ∧
        1 + (1 + |coordinate p.1 - 1 / 2|) * (4 * (p.2 : ℝ) - 3) ≤ 1 at hp
      have hab := abs_nonneg (coordinate p.1 - 1 / 2)
      have hprod := mul_nonneg hab (show 0 ≤ 4 * (p.2 : ℝ) - 3 by linarith)
      exact False.elim (by nlinarith [hp.2])

/-- The plane carrier meets the specified rectangle in exactly a literal Cantor strip. -/
theorem carrier_inter_rectangle :
    carrier ∩ (Icc (0 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1) = cantorSet ×ˢ Icc (-1 : ℝ) 1 := by
  apply Subset.antisymm
  · rintro z ⟨⟨p, rfl⟩, hp⟩
    have ht := middle_time_of_image_band p hp.2
    rw [parameterMap_of_middle ht]
    exact ⟨(coordinateHomeomorph p.1).property, by
      simpa [parameterMap_of_middle ht, middle] using hp.2⟩
  · rintro ⟨x, y⟩ ⟨hx, hy⟩
    obtain ⟨s, hs⟩ := range_coordinate.symm ▸ hx
    let t : I := ⟨(y + 2) / 4, by constructor <;> linarith [hy.1, hy.2]⟩
    have ht : (t : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4) := by
      dsimp [t]
      constructor <;> linarith [hy.1, hy.2]
    refine ⟨⟨(s, t), ?_⟩, cantorSet_subset_unitInterval hx, hy⟩
    rw [parameterMap_of_middle ht]
    apply Prod.ext hs
    change 4 * ((y + 2) / 4) - 2 = y
    ring

end TopologyByExample.MillerPlane

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.MillerPlaneKernel
section _Consolidated_011

/-!
# Exact identifications in the plane arches

The upper arches identify the first branch bit at height one. The lower
arches identify the corresponding pair after the first true bit at height
zero. Distinct lower levels have disjoint horizontal intervals, and the
exceptional vertical segment has horizontal coordinate zero. Thus each
arch identification is exactly an identification of the tent coding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerPlane

open MillerCantor BucketHandle

/-- Equality of upper arches gives equality of the coded inverse-limit points. -/
theorem binaryCoding_eq_of_upper_eq {s r : ℕ → Bool} {t u : I}
    (ht : 3 / 4 ≤ (t : ℝ)) (hu : 3 / 4 ≤ (u : ℝ))
    (he : upper (s, t) = upper (r, u)) : binaryCoding (s, t) = binaryCoding (r, u) := by
  have ha : arch (1 / 2) (coordinate s) (4 * (t : ℝ) - 3) =
      arch (1 / 2) (coordinate r) (4 * (u : ℝ) - 3) := by
    apply Prod.ext
    · simpa only [upper] using congrArg Prod.fst he
    have hh := congrArg Prod.snd he
    change 1 + _ = 1 + _ at hh
    exact add_left_cancel hh
  obtain ⟨htu, hsr | ⟨ht1, hsr⟩⟩ := (arch_eq_iff
    (by constructor <;> linarith [t.property.2])
    (by constructor <;> linarith [u.property.2])).mp ha
  · have htu' : t = u := Subtype.ext (by linarith)
    rw [injective_coordinate hsr, htu']
  · have ht' : t = 1 := Subtype.ext (by change (t : ℝ) = 1; linarith)
    have hu' : u = 1 := Subtype.ext (by change (u : ℝ) = 1; linarith)
    rw [ht', hu', binaryCoding_one_eq_iff_reflected]
    exact Or.inr (by linarith)

/-- Equality of the upper-endpoint codes gives equality of the upper apices. -/
theorem upper_eq_of_binaryCoding_one_eq {s r : ℕ → Bool}
    (he : binaryCoding (s, 1) = binaryCoding (r, 1)) : upper (s, 1) = upper (r, 1) := by
  have ha : arch (1 / 2) (coordinate s) 1 = arch (1 / 2) (coordinate r) 1 := by
    apply (arch_eq_iff (by norm_num) (by norm_num)).mpr
    refine ⟨rfl, ?_⟩
    rcases (binaryCoding_one_eq_iff_reflected s r).mp he with h | h
    · exact Or.inl h
    · exact Or.inr ⟨rfl, by linarith⟩
  convert congrArg (fun z : ℝ × ℝ ↦ (z.1, 1 + z.2)) ha using 1 <;> norm_num [upper]


/-- Every lower-arch point stays in its first-true horizontal interval. -/
theorem lower_fst_mem_interval {s : ℕ → Bool} {n : ℕ} {t : I}
    (hs : FirstTrue s n) (ht : (t : ℝ) ≤ 1 / 4) :
    (lower (s, t)).1 ∈ Icc ((2 / 3) * (1 / 3 : ℝ) ^ n) ((1 / 3 : ℝ) ^ n) := by
  exact arch_fst_mem_interval (center_firstTrue_bounds hs) (coordinate_firstTrue_bounds hs)
    (by constructor <;> linarith [t.property.1])

/-- The exceptional sequence parametrizes a vertical segment on the axis. -/
theorem lower_zero (t : I) : lower ((fun _ ↦ false), t) = (0, 4 * (t : ℝ) - 2) := by
  simp only [lower, coordinate_zero, center_zero, arch_center]
  apply Prod.ext
  · rfl
  · dsimp
    ring

/-- A nonexceptional lower arch has positive horizontal coordinate. -/
theorem lower_fst_pos {s : ℕ → Bool} {t : I} (hs : s ≠ fun _ ↦ false)
    (ht : (t : ℝ) ≤ 1 / 4) : 0 < (lower (s, t)).1 := by
  obtain ⟨n, hn⟩ := exists_firstTrue hs
  exact lt_of_lt_of_le (by positivity) (lower_fst_mem_interval hn ht).1

/-- Equal nonexceptional lower arches belong to the same first-true level. -/
theorem firstTrue_eq_of_lower_eq {s r : ℕ → Bool} {n m : ℕ} {t u : I}
    (hs : FirstTrue s n) (hr : FirstTrue r m)
    (ht : (t : ℝ) ≤ 1 / 4) (hu : (u : ℝ) ≤ 1 / 4)
    (he : lower (s, t) = lower (r, u)) : n = m := by
  have hsn := lower_fst_mem_interval hs ht
  have hrm := lower_fst_mem_interval hr hu
  rw [← he] at hrm
  rcases lt_trichotomy n m with h | h | h
  · exact False.elim ((disjoint_firstTrue_intervals h).le_bot ⟨hsn, hrm⟩)
  · exact h
  · exact False.elim ((disjoint_firstTrue_intervals h).le_bot ⟨hrm, hsn⟩)

/-- Equality of lower arches gives equality of the coded inverse-limit points. -/
theorem binaryCoding_eq_of_lower_eq {s r : ℕ → Bool} {t u : I}
    (ht : (t : ℝ) ≤ 1 / 4) (hu : (u : ℝ) ≤ 1 / 4)
    (he : lower (s, t) = lower (r, u)) : binaryCoding (s, t) = binaryCoding (r, u) := by
  by_cases hs0 : s = fun _ ↦ false
  · by_cases hr0 : r = fun _ ↦ false
    · subst s
      subst r
      rw [lower_zero, lower_zero] at he
      have htu : t = u := Subtype.ext (by
        have hh := congrArg Prod.snd he
        dsimp at hh
        linarith)
      rw [htu]
    · have hx := lower_fst_pos hr0 hu
      rw [← he, hs0, lower_zero] at hx
      exact False.elim (lt_irrefl _ hx)
  · by_cases hr0 : r = fun _ ↦ false
    · have hx := lower_fst_pos hs0 ht
      rw [he, hr0, lower_zero] at hx
      exact False.elim (lt_irrefl _ hx)
    obtain ⟨n, hsn⟩ := exists_firstTrue hs0
    obtain ⟨m, hrm⟩ := exists_firstTrue hr0
    have hnm := firstTrue_eq_of_lower_eq hsn hrm ht hu he
    subst m
    have hc : center r = center s := (center_of_firstTrue hrm).trans
      (center_of_firstTrue hsn).symm
    have ha : arch (center s) (coordinate s) (1 - 4 * (t : ℝ)) =
        arch (center s) (coordinate r) (1 - 4 * (u : ℝ)) := by
      rw [← hc]
      apply Prod.ext
      · simpa only [lower, hc] using congrArg Prod.fst he
      · have hh := congrArg Prod.snd he
        change -1 - _ = -1 - _ at hh
        have hh' := sub_right_inj.mp hh
        simpa only [hc] using hh'
    obtain ⟨htu, hsr | ⟨ht0, hsr⟩⟩ := (arch_eq_iff
      (by constructor <;> linarith [t.property.1])
      (by constructor <;> linarith [u.property.1])).mp ha
    · have htu' : t = u := Subtype.ext (by linarith)
      rw [injective_coordinate hsr, htu']
    · have ht' : t = 0 := Subtype.ext (by change (t : ℝ) = 0; linarith)
      have hu' : u = 0 := Subtype.ext (by change (u : ℝ) = 0; linarith)
      rw [ht', hu']
      exact (binaryCoding_zero_eq_iff_reflected hsn hrm).mpr (Or.inr hsr)

/-- Equality of the lower-endpoint codes gives equality of the lower apices. -/
theorem lower_eq_of_binaryCoding_zero_eq {s r : ℕ → Bool}
    (he : binaryCoding (s, 0) = binaryCoding (r, 0)) : lower (s, 0) = lower (r, 0) := by
  by_cases hs0 : s = fun _ ↦ false
  · by_cases hr0 : r = fun _ ↦ false
    · rw [hs0, hr0]
    · obtain ⟨n, hn⟩ := exists_firstTrue hr0
      exact False.elim (binaryCoding_zero_ne_exceptional hn (by simpa only [hs0] using he.symm))
  · by_cases hr0 : r = fun _ ↦ false
    · obtain ⟨n, hn⟩ := exists_firstTrue hs0
      exact False.elim (binaryCoding_zero_ne_exceptional hn (by rwa [hr0] at he))
    obtain ⟨n, hsn⟩ := exists_firstTrue hs0
    obtain ⟨m, hrm⟩ := exists_firstTrue hr0
    have hnm := firstTrue_eq_of_binaryCoding_zero_eq hsn hrm he
    subst m
    have hc : center r = center s := (center_of_firstTrue hrm).trans
      (center_of_firstTrue hsn).symm
    have ha : arch (center s) (coordinate s) 1 = arch (center s) (coordinate r) 1 := by
      apply (arch_eq_iff (by norm_num) (by norm_num)).mpr
      refine ⟨rfl, ?_⟩
      rcases (binaryCoding_zero_eq_iff_reflected hsn hrm).mp he with h | h
      · exact Or.inl h
      · exact Or.inr ⟨rfl, h⟩
    simpa [lower, hc] using congrArg (fun z : ℝ × ℝ ↦ (z.1, -1 - z.2)) ha

end TopologyByExample.MillerPlane

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.MillerPlaneQuotient
section _Consolidated_012

/-!
# The plane parametrization and tent coding have the same fibres

Vertical height distinguishes the lower arches, middle strip and upper
arches. Within each region, the exact arch calculations show that equality
in the plane is precisely equality in the tent inverse limit. Conversely,
interior codes are unique and the two endpoint pairings coincide with the
actual arch apices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerPlane

open MillerCantor BucketHandle

/-- On the lower time interval the complete parametrization uses the lower arches. -/
theorem parameterMap_of_lower {p : (ℕ → Bool) × I} (hp : (p.2 : ℝ) ≤ 1 / 4) :
    parameterMap p = lower p := by
  change (if (p.2 : ℝ) ≤ 1 / 4 then _ else _) = _
  exact ite_eq_left hp

/-- On the upper time interval the complete parametrization uses the upper arches. -/
theorem parameterMap_of_upper {p : (ℕ → Bool) × I} (hp : 3 / 4 ≤ (p.2 : ℝ)) :
    parameterMap p = upper p := by
  change (if (p.2 : ℝ) ≤ 1 / 4 then _ else if (p.2 : ℝ) ≤ 3 / 4 then _ else _) = _
  rw [ite_eq_right (show ¬(p.2 : ℝ) ≤ 1 / 4 by linarith)]
  by_cases he : (p.2 : ℝ) ≤ 3 / 4
  · rw [ite_eq_left he]
    exact middle_eq_upper (le_antisymm he hp)
  · exact ite_eq_right he

/-- The lower open band corresponds exactly to times below the strip. -/
theorem parameterMap_snd_lt_iff (p : (ℕ → Bool) × I) :
    (parameterMap p).2 < -1 ↔ (p.2 : ℝ) < 1 / 4 := by
  by_cases hl : (p.2 : ℝ) ≤ 1 / 4
  · rw [parameterMap_of_lower hl]
    change -1 - (1 + |coordinate p.1 - center p.1|) * (1 - 4 * (p.2 : ℝ)) < -1 ↔ _
    have ha := abs_nonneg (coordinate p.1 - center p.1)
    constructor
    · intro h
      by_contra hn
      have he : (p.2 : ℝ) = 1 / 4 := le_antisymm hl (le_of_not_gt hn)
      rw [he] at h
      norm_num at h
    · intro h
      have hm := mul_pos (by linarith : 0 < 1 + |coordinate p.1 - center p.1|)
        (by linarith : 0 < 1 - 4 * (p.2 : ℝ))
      linarith
  · have hnl : ¬(p.2 : ℝ) < 1 / 4 := fun h ↦ hl h.le
    rw [iff_false_right hnl]
    by_cases hu : (p.2 : ℝ) ≤ 3 / 4
    · rw [parameterMap_of_middle ⟨(lt_of_not_ge hl).le, hu⟩]
      change ¬4 * (p.2 : ℝ) - 2 < -1
      linarith
    · rw [parameterMap_of_upper (lt_of_not_ge hu).le]
      change ¬1 + (1 + |coordinate p.1 - 1 / 2|) * (4 * (p.2 : ℝ) - 3) < -1
      have hm := mul_nonneg (show 0 ≤ 1 + |coordinate p.1 - 1 / 2| by positivity)
        (show 0 ≤ 4 * (p.2 : ℝ) - 3 by linarith)
      linarith

/-- The upper open band corresponds exactly to times above the strip. -/
theorem parameterMap_snd_gt_iff (p : (ℕ → Bool) × I) :
    1 < (parameterMap p).2 ↔ 3 / 4 < (p.2 : ℝ) := by
  by_cases hu : 3 / 4 ≤ (p.2 : ℝ)
  · rw [parameterMap_of_upper hu]
    change 1 < 1 + (1 + |coordinate p.1 - 1 / 2|) * (4 * (p.2 : ℝ) - 3) ↔ _
    have ha := abs_nonneg (coordinate p.1 - 1 / 2)
    constructor
    · intro h
      by_contra hn
      have he : (p.2 : ℝ) = 3 / 4 := le_antisymm (le_of_not_gt hn) hu
      rw [he] at h
      norm_num at h
    · intro h
      have hm := mul_pos (by linarith : 0 < 1 + |coordinate p.1 - 1 / 2|)
        (by linarith : 0 < 4 * (p.2 : ℝ) - 3)
      linarith
  · have hnu : ¬3 / 4 < (p.2 : ℝ) := fun h ↦ hu h.le
    rw [iff_false_right hnu]
    by_cases hl : (p.2 : ℝ) ≤ 1 / 4
    · rw [parameterMap_of_lower hl]
      change ¬1 < -1 - (1 + |coordinate p.1 - center p.1|) * (1 - 4 * (p.2 : ℝ))
      have hm := mul_nonneg (show 0 ≤ 1 + |coordinate p.1 - center p.1| by positivity)
        (show 0 ≤ 1 - 4 * (p.2 : ℝ) by linarith)
      linarith
    · rw [parameterMap_of_middle ⟨(lt_of_not_ge hl).le, (lt_of_not_ge hu).le⟩]
      change ¬1 < 4 * (p.2 : ℝ) - 2
      linarith

/-- Plane equality implies equality of the actual inverse-limit codes. -/
theorem binaryCoding_eq_of_parameterMap_eq {p q : (ℕ → Bool) × I}
    (he : parameterMap p = parameterMap q) : binaryCoding p = binaryCoding q := by
  rcases p with ⟨s, t⟩
  rcases q with ⟨r, u⟩
  by_cases hl : (t : ℝ) < 1 / 4
  · have hu : (u : ℝ) < 1 / 4 := (parameterMap_snd_lt_iff (r, u)).mp (by
      rw [← he]
      exact (parameterMap_snd_lt_iff (s, t)).mpr hl)
    apply binaryCoding_eq_of_lower_eq hl.le hu.le
    simpa only [parameterMap_of_lower (p := (s, t)) hl.le,
      parameterMap_of_lower (p := (r, u)) hu.le] using he
  · by_cases hh : 3 / 4 < (t : ℝ)
    · have hu : 3 / 4 < (u : ℝ) := (parameterMap_snd_gt_iff (r, u)).mp (by
        rw [← he]
        exact (parameterMap_snd_gt_iff (s, t)).mpr hh)
      apply binaryCoding_eq_of_upper_eq hh.le hu.le
      simpa only [parameterMap_of_upper (p := (s, t)) hh.le,
        parameterMap_of_upper (p := (r, u)) hu.le] using he
    · have ht : (t : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4) := ⟨le_of_not_gt hl, le_of_not_gt hh⟩
      have hu : (u : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4) := by
        apply middle_time_of_image_band (r, u)
        rw [← he, parameterMap_of_middle ht]
        change -1 ≤ 4 * (t : ℝ) - 2 ∧ 4 * (t : ℝ) - 2 ≤ 1
        constructor <;> linarith [ht.1, ht.2]
      rw [parameterMap_of_middle ht, parameterMap_of_middle hu] at he
      have hsr : s = r := injective_coordinate (congrArg Prod.fst he)
      have htu : t = u := Subtype.ext (by
        have hh := congrArg Prod.snd he
        change 4 * (t : ℝ) - 2 = 4 * (u : ℝ) - 2 at hh
        linarith)
      rw [hsr, htu]

/-- Equal tent codes have the same plane image, including both endpoint pairings. -/
theorem parameterMap_eq_of_binaryCoding_eq {p q : (ℕ → Bool) × I}
    (he : binaryCoding p = binaryCoding q) : parameterMap p = parameterMap q := by
  rcases p with ⟨s, t⟩
  rcases q with ⟨r, u⟩
  have htu : t = u := congrArg (fun x : Space ↦ x.val 0) he
  subst u
  by_cases ht0 : t = 0
  · subst t
    rw [parameterMap_of_lower (by norm_num), parameterMap_of_lower (by norm_num)]
    exact lower_eq_of_binaryCoding_zero_eq he
  · by_cases ht1 : t = 1
    · subst t
      rw [parameterMap_of_upper (by norm_num), parameterMap_of_upper (by norm_num)]
      exact upper_eq_of_binaryCoding_one_eq he
    · have ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1 := by
        constructor
        · exact lt_of_le_of_ne t.property.1 (fun h ↦ ht0 (Subtype.ext h.symm))
        · exact lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h))
      rw [binaryCoding_injective_interior ht he]

/-- The plane parametrization and the inverse-limit coding have exactly the same fibres. -/
theorem parameterMap_eq_iff {p q : (ℕ → Bool) × I} :
    parameterMap p = parameterMap q ↔ binaryCoding p = binaryCoding q :=
  ⟨binaryCoding_eq_of_parameterMap_eq, parameterMap_eq_of_binaryCoding_eq⟩

end TopologyByExample.MillerPlane

end
end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.ReciprocalMetricExamples
section _Consolidated_013

/-!
# Accumulation and metric incompleteness of the reciprocal sequence

These statements distinguish the topology of a reciprocal subspace from the
completeness of its inherited real metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookReciprocals
open ReciprocalSubsets

/-- The reciprocal sequence converges to zero in the ambient real line. -/
theorem tendsto_reciprocal : Tendsto reciprocal atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- Every term is strictly positive. -/
theorem reciprocal_pos (n : ℕ) : 0 < reciprocal n := by unfold reciprocal; positivity

/-- Zero is not a point of the reciprocal subspace. -/
theorem zero_not_mem_reciprocal : (0 : ℝ) ∉ reciprocalSet := by
  rintro ⟨n, hn⟩
  exact (ne_of_gt (reciprocal_pos n)) hn

/-- Each neighbourhood of zero contains infinitely many positive reciprocals. -/
theorem infinite_reciprocals_in_nhds {U : Set ℝ} (hU : U ∈ 𝓝 0) :
    (U ∩ reciprocalSet).Infinite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (tendsto_reciprocal hU)
  have hi : Function.Injective (fun n : ℕ ↦ reciprocal (n + N)) := by
    intro n m h
    exact Nat.add_right_cancel (isEmbedding_reciprocal.injective h)
  apply (Set.infinite_range_of_injective hi).mono
  rintro _ ⟨n, rfl⟩
  exact ⟨hN _ (by omega), mem_range_self _⟩

/-- Zero is an accumulation point of the sequence together with the distant interval. -/
theorem accPt_intervalUnion : AccPt (0 : ℝ) (𝓟 intervalUnion) := by
  apply accPt_iff_nhds.mpr
  intro U hU
  obtain ⟨x, hxU, hx⟩ := (infinite_reciprocals_in_nhds hU).nonempty
  refine ⟨x, ⟨hxU, Or.inl hx⟩, ?_⟩
  rintro rfl
  exact zero_not_mem_reciprocal hx

/-- In fact every neighbourhood meets that union in infinitely many points. -/
theorem infinite_intervalUnion_in_nhds {U : Set ℝ} (hU : U ∈ 𝓝 0) :
    (U ∩ intervalUnion).Infinite :=
  (infinite_reciprocals_in_nhds hU).mono (inter_subset_inter_right _ subset_union_left)

/-- A neighbourhood of zero has only countably many points of the union. -/
theorem countable_intervalUnion_in_some_nhds :
    ∃ U ∈ 𝓝 (0 : ℝ), (U ∩ intervalUnion).Countable := by
  refine ⟨Iio 2, Iio_mem_nhds (by norm_num), (countable_range reciprocal).mono ?_⟩
  rintro x ⟨hx, hxA | hxI⟩
  · exact hxA
  · exact False.elim (not_lt_of_ge hxI.1 hx)

/-- The same sequence, with codomain its positive reciprocal subspace. -/
def sequence (n : ℕ) : reciprocalSet := ⟨reciprocal n, mem_range_self n⟩

/-- The inherited metric makes this sequence Cauchy. -/
theorem cauchySeq_sequence : CauchySeq sequence := by
  rw [Metric.cauchySeq_iff]
  have hc := Metric.cauchySeq_iff.mp tendsto_reciprocal.cauchySeq
  simpa only [sequence, Subtype.dist_eq] using hc

/-- It converges to no point of the reciprocal subspace. -/
theorem not_tendsto_sequence (x : reciprocalSet) : ¬Tendsto sequence atTop (𝓝 x) := by
  intro h
  have hx : x.val = 0 := tendsto_nhds_unique (continuous_subtypeVal.tendsto x |>.comp h)
    tendsto_reciprocal
  exact zero_not_mem_reciprocal (hx ▸ x.property)

/-- It has no subsequential accumulation point in that subspace either. -/
theorem not_mapClusterPt_sequence (x : reciprocalSet) : ¬MapClusterPt x atTop sequence := by
  intro h
  exact not_tendsto_sequence x (le_nhds_of_cauchy_adhp cauchySeq_sequence h)

/-- The inherited metric is incomplete, despite the discrete topology. -/
theorem not_completeSpace_reciprocal : ¬CompleteSpace reciprocalSet := by
  intro h
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete cauchySeq_sequence
  exact not_tendsto_sequence x hx

/-- A metric on the positive integers, indexed by `n + 1`, obtained from reciprocals. -/
@[instance_reducible]
def reciprocalMetric : MetricSpace ℕ :=
  (MetricSpace.induced reciprocal isEmbedding_reciprocal.injective inferInstance).replaceTopology
    isEmbedding_reciprocal.isInducing.eq_induced

/-- The reciprocal metric has the displayed quotient formula. -/
theorem reciprocalMetric_dist (n m : ℕ) :
    reciprocalMetric.dist n m = |(n : ℝ) - m| / (((n : ℝ) + 1) * ((m : ℝ) + 1)) := by
  change |reciprocal n - reciprocal m| = _
  have hn : (n : ℝ) + 1 ≠ 0 := by positivity
  have hm : (m : ℝ) + 1 ≠ 0 := by positivity
  have he : reciprocal n - reciprocal m =
      ((m : ℝ) - n) / (((n : ℝ) + 1) * ((m : ℝ) + 1)) := by
    unfold reciprocal
    field_simp
    ring
  rw [he, abs_div, abs_of_pos (by positivity : 0 < ((n : ℝ) + 1) * ((m : ℝ) + 1)),
    abs_sub_comm]

/-- Its topology is exactly the usual discrete topology on the integers. -/
theorem reciprocalMetric_topology : reciprocalMetric.toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace ℕ) := rfl

/-- Reciprocation is an isometry for the new metric. -/
theorem reciprocalMetric_isometry :
    @Isometry ℕ ℝ reciprocalMetric.toPseudoMetricSpace.toPseudoEMetricSpace
      inferInstance reciprocal := by
  apply (@isometry_iff_dist_eq ℕ ℝ reciprocalMetric.toPseudoMetricSpace
    inferInstance reciprocal).mpr
  intro n m
  rfl

/-- This compatible metric on the positive integers is incomplete. -/
theorem reciprocalMetric_not_complete : ¬@CompleteSpace ℕ reciprocalMetric.toUniformSpace := by
  intro h
  have hc : IsClosed reciprocalSet :=
    (@Isometry.isClosedEmbedding ℕ ℝ (letI := reciprocalMetric; inferInstance) h
      inferInstance reciprocal reciprocalMetric_isometry).isClosed_range
  have hz : (0 : ℝ) ∈ closure reciprocalSet := by
    rw [ClosureComplementSubsets.closure_reciprocalSet]
    exact mem_insert 0 reciprocalSet
  exact zero_not_mem_reciprocal (hc.closure_eq ▸ hz)

/-- The same topology has its ordinary complete metric. -/
theorem ordinaryMetric_complete : CompleteSpace ℕ := inferInstance

/-- The alternating enumeration `1, 2, 1/2, 3/2, ...`. -/
def alternating (n : ℕ) : ℝ :=
  if n % 2 = 0 then reciprocal (n / 2) else 1 + reciprocal (n / 2)

/-- Even terms give the reciprocal sequence. -/
@[simp] theorem alternating_even (n : ℕ) : alternating (2 * n) = reciprocal n := by
  simp [alternating]

/-- Odd terms give its translate by one. -/
@[simp] theorem alternating_odd (n : ℕ) : alternating (2 * n + 1) = 1 + reciprocal n := by
  simp [alternating, Nat.mul_add_div]

/-- The range is exactly the alternating reciprocal subset. -/
theorem range_alternating : range alternating = AlternatingReciprocals.subset := by
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    by_cases h : n % 2 = 0
    · exact Or.inl ⟨n / 2, by simp [alternating, h]⟩
    · exact Or.inr ⟨n / 2, by simp [alternating, h]⟩
  · rintro (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨2 * n, alternating_even n⟩
    · exact ⟨2 * n + 1, alternating_odd n⟩

/-- Every neighbourhood of zero meets the alternating range infinitely often. -/
theorem infinite_alternating_in_nhds {U : Set ℝ} (hU : U ∈ 𝓝 0) :
    (U ∩ range alternating).Infinite := by
  rw [range_alternating]
  exact (infinite_reciprocals_in_nhds hU).mono
    (inter_subset_inter_right _ subset_union_left)

/-- Zero is an accumulation point of the range as a subset of the real line. -/
theorem accPt_alternating_range : AccPt (0 : ℝ) (𝓟 (range alternating)) := by
  apply accPt_iff_nhds.mpr
  intro U hU
  obtain ⟨x, hxU, hx⟩ := (infinite_reciprocals_in_nhds hU).nonempty
  refine ⟨x, ⟨hxU, ?_⟩, ?_⟩
  · rw [range_alternating]
    exact Or.inl hx
  · rintro rfl
    exact zero_not_mem_reciprocal hx

/-- Zero is a cluster point of the alternating sequence. -/
theorem alternating_cluster_zero : MapClusterPt (0 : ℝ) atTop alternating := by
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop := by
    apply tendsto_atTop_atTop.mpr
    intro b
    exact ⟨b, fun a ha ↦ by omega⟩
  apply MapClusterPt.of_comp ht
  simpa only [Function.comp_def, alternating_even] using tendsto_reciprocal.mapClusterPt

/-- The alternating sequence does not converge to zero. -/
theorem alternating_not_tendsto_zero : ¬Tendsto alternating atTop (𝓝 (0 : ℝ)) := by
  intro h
  have ht : Tendsto (fun n : ℕ ↦ 2 * n + 1) atTop atTop := by
    apply tendsto_atTop_atTop.mpr
    intro b
    exact ⟨b, fun a ha ↦ by omega⟩
  have hz : Tendsto (fun n ↦ 1 + reciprocal n) atTop (𝓝 (0 : ℝ)) := by
    simpa only [Function.comp_def, alternating_odd] using h.comp ht
  have ho : Tendsto (fun n ↦ 1 + reciprocal n) atTop (𝓝 (1 : ℝ)) := by
    simpa using tendsto_const_nhds.add tendsto_reciprocal
  have := tendsto_nhds_unique hz ho
  norm_num at this

/-- A usual-metric Cauchy sequence of integers is eventually constant. -/
theorem ordinary_cauchy_eventually_constant {u : ℕ → ℕ} (hu : CauchySeq u) :
    ∃ N, ∀ n ≥ N, u n = u N := by
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu 1 (by norm_num)
  refine ⟨N, fun n hn ↦ ?_⟩
  by_contra hne
  exact not_lt_of_ge (Nat.pairwise_one_le_dist hne) (hN n hn N le_rfl)

/-- The increasing integer enumeration is Cauchy for the reciprocal metric. -/
theorem reciprocalMetric_cauchy :
    @CauchySeq ℕ ℕ reciprocalMetric.toUniformSpace inferInstance (fun n ↦ n) := by
  apply (@Metric.cauchySeq_iff ℕ ℕ reciprocalMetric.toPseudoMetricSpace
    inferInstance inferInstance (fun n ↦ n)).mpr
  exact Metric.cauchySeq_iff.mp tendsto_reciprocal.cauchySeq

/-- That enumeration converges to no integer for the reciprocal metric. -/
theorem reciprocalMetric_enumeration_not_tendsto (k : ℕ) :
    letI := reciprocalMetric
    ¬Tendsto (fun n : ℕ ↦ n) atTop (𝓝 k) := by
  let : MetricSpace ℕ := reciprocalMetric
  intro h
  have hr : Tendsto reciprocal atTop (𝓝 (reciprocal k)) :=
    reciprocalMetric_isometry.continuous.tendsto k |>.comp h
  exact (ne_of_gt (reciprocal_pos k)) (tendsto_nhds_unique hr tendsto_reciprocal)

end TopologyByExample.BookReciprocals

end

end _Consolidated_013
