/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.LocalOrder
import all TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.OrderExtra
import all TopologyByExample.Theorems.OrderExtra

/-!
# `TopologyByExample.Theorems.LeafBundle008`

Sparse DAG bundle of 16 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcLikePlaneCharts
section _Consolidated_001

/-!
# Approximating interval traversals by ambient plane charts

The previously constructed traversal chart realizes any continuous interval
map as the horizontal part of an embedded arc with an arbitrarily small
vertical displacement. Composing with an ambient chart preserves this uniform
approximation, by uniform continuity on a fixed compact rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.PseudoArcChains

namespace TopologyByExample.ArcLike

/-- Extend the real coordinate of an interval map constantly beyond its endpoints. -/
def intervalExtension (f : C(I, I)) : C(ℝ, ℝ) where
  toFun := IccExtend zero_le_one (fun t ↦ (f t : ℝ))
  continuous_toFun := (continuous_subtypeVal.comp f.continuous).Icc_extend'

/-- The extension agrees with the interval map on its domain. -/
theorem intervalExtension_apply (f : C(I, I)) (t : I) :
    intervalExtension f t = (f t : ℝ) :=
  IccExtend_val zero_le_one (fun s : I ↦ (f s : ℝ)) t

/-- A traversal followed by an ambient plane chart can be uniformly approximated
by another chart. -/
theorem exists_approximating_plane_chart (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)) (f : C(I, I))
    {ε : ℝ} (hε : 0 < ε) : ∃ G : (ℝ × ℝ) ≃ₜ (ℝ × ℝ),
      ∀ t : I, dist (G ((t : ℝ), 0)) (H ((f t : ℝ), 0)) < ε := by
  let K : Set (ℝ × ℝ) := Icc 0 1 ×ˢ Icc (-1) 1
  have hK : IsCompact K := isCompact_Icc.prod isCompact_Icc
  obtain ⟨δ, hδ, hcontrol⟩ := Metric.uniformContinuousOn_iff.mp
    (hK.uniformContinuousOn_of_continuous H.continuous.continuousOn) ε hε
  let α : ℝ := min (δ / 2) (1 / 2)
  have hα : 0 < α := lt_min (half_pos hδ) (by norm_num)
  have hαδ : α < δ := (min_le_left _ _).trans_lt (half_lt_self hδ)
  have hαone : α ≤ 1 := (min_le_right _ _).trans (by norm_num)
  let p := intervalExtension f
  let G := (traversalChart p p.continuous α hα.ne').trans H
  refine ⟨G, fun t ↦ ?_⟩
  have hdiff : |(t : ℝ) - f t| ≤ 1 := by
    apply abs_le.mpr
    constructor <;> linarith [t.property.1, t.property.2, (f t).property.1, (f t).property.2]
  have hsmall : |α * ((t : ℝ) - f t)| ≤ α := by
    rw [abs_mul, abs_of_pos hα]
    exact (mul_le_mul_of_nonneg_left hdiff hα.le).trans_eq (mul_one α)
  have hmem : ((f t : ℝ), α * ((t : ℝ) - f t)) ∈ K := by
    refine ⟨(f t).property, ?_⟩
    exact abs_le.mp (hsmall.trans hαone)
  have hmem' : ((f t : ℝ), (0 : ℝ)) ∈ K := ⟨(f t).property, by norm_num⟩
  have hdist : dist ((f t : ℝ), α * ((t : ℝ) - f t)) ((f t : ℝ), (0 : ℝ)) < δ := by
    simpa only [Prod.dist_eq, dist_self, Real.dist_eq, sub_zero,
      max_eq_right (abs_nonneg (α * ((t : ℝ) - f t)))]
      using hsmall.trans_lt hαδ
  have hc := hcontrol _ hmem _ hmem' hdist
  simpa only [G, Homeomorph.trans_apply, traversalChart_axis,
    p, intervalExtension_apply] using hc

end TopologyByExample.ArcLike

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArcLikePlaneStages
section _Consolidated_002

/-!
# Recursive plane-arc approximations preserving separation

Exact compatible interval coordinates with shrinking fibers determine plane
maps through ambient charts. Each successive chart is chosen close enough to
preserve every earlier separation bound after taking the uniform limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.ArcLike

/-- Compose an interval coordinate with the central arc of an ambient chart. -/
def planeMap {X : Type*} [TopologicalSpace X] (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ))
    (g : C(X, I)) : C(X, ℝ × ℝ) where
  toFun x := H ((g x : ℝ), 0)
  continuous_toFun := H.continuous.comp
    ((continuous_subtypeVal.comp g.continuous).prodMk continuous_const)

/-- An ambient chart does not enlarge the fibers of an interval coordinate. -/
theorem hasSmallFibers_planeMap {X : Type*} [MetricSpace X] (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ))
    (g : C(X, I)) {ε : ℝ} (hg : HasSmallFibers g ε) : HasSmallFibers (planeMap H g) ε := by
  intro x y he
  exact hg x y (Subtype.ext (congrArg Prod.fst (H.injective he)))

/-- A plane stage stores an actual ambient chart and the earlier separation radii. -/
structure PlaneStage {X : Type*} [MetricSpace X] (g : ℕ → C(X, I)) (n : ℕ) where
  /-- The ambient homeomorphism defining the current arc. -/
  chart : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)
  /-- Stored separation radii. -/
  radius : ℕ → ℝ
  /-- Every stored radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Points far apart in X remain quantitatively separated in the current plane map. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (planeMap chart (g n) x) (planeMap chart (g n) y)

variable {X : Type*} [MetricSpace X] [CompactSpace X]
variable (g : ℕ → C(X, I)) (hg : ∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1)))

include hg in
/-- The identity chart supplies the initial separating plane stage. -/
theorem exists_initial_planeStage : Nonempty (PlaneStage g 0) := by
  let H := Homeomorph.refl (ℝ × ℝ)
  obtain ⟨r, hr, _, hsep⟩ := (hasSmallFibers_planeMap H (g 0) (hg 0)).exists_separation_radius
  exact ⟨{ chart := H
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           separates := hsep }⟩

include hg in
/-- Extend a plane stage by an actual nearby ambient chart with all earlier tail bounds. -/
theorem exists_next_planeStage (f : ℕ → C(I, I))
    (hbond : ∀ n x, f n (g (n + 1) x) = g n x) (n : ℕ) (P : PlaneStage g n) :
    ∃ Q : PlaneStage g (n + 1), (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      ∀ i, i ≤ n → ∀ x, dist (planeMap P.chart (g n) x)
        (planeMap Q.chart (g (n + 1)) x) ≤ P.radius i / 2 / 2 ^ n := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp only [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨G, hG⟩ := exists_approximating_plane_chart P.chart (f n) hη
  obtain ⟨r, hr, _, hsep⟩ :=
    (hasSmallFibers_planeMap G (g (n + 1)) (hg (n + 1))).exists_separation_radius
  let Q : PlaneStage g (n + 1) :=
    { chart := G
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_⟩
  intro i hi x
  have hnear := hG (g (n + 1) x)
  rw [hbond n x, dist_comm] at hnear
  exact hnear.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))

end TopologyByExample.ArcLike

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ArcLikePlanarity
section _Consolidated_003

/-!
# Planar embeddings of arc-like compact metric spaces

The recursively chosen plane arcs converge uniformly. All earlier separation
radii were retained when choosing later perturbations, so the limiting map
is injective. Compactness makes it a closed topological embedding into the
plane. This constructs the embedding itself, rather than assuming planarity
of a supplied inverse-sequence model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter unitInterval

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Exact interval coordinates with shrinking fibers construct a closed embedding into the plane. -/
theorem exists_plane_embedding_of_exact_coordinates (f : ℕ → C(I, I)) (g : ℕ → C(X, I))
    (hg : ∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1)))
    (hbond : ∀ n x, f n (g (n + 1) x) = g n x) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  classical
  choose next hradius hstep using exists_next_planeStage g hg f hbond
  let P : (n : ℕ) → PlaneStage g n := Nat.rec (exists_initial_planeStage g hg).some next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ × ℝ) := fun n ↦ planeMap (P n).chart (g n)
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have hr := rpos i
    apply (ContinuousMap.dist_le (by positivity)).mpr
    intro x
    have h := hstep n (P n) i hin x
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u :=
    cauchySeq_of_le_geometric_two (C := r 0) (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) e ≤ r i := by
    let v : ℕ → C(X, ℝ × ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 e) := he.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    have hsep := (P i).separates x y hi.le
    have hx := (ContinuousMap.dist_apply_le_dist x).trans (herror i)
    have hy := (ContinuousMap.dist_apply_le_dist y).trans (herror i)
    have htri := dist_triangle (u i x) (e x) (u i y)
    rw [hxy] at htri hx
    rw [dist_comm (e y)] at htri
    change 2 * r i < dist (u i x) (u i y) at hsep
    linarith
  exact ⟨e, e.continuous.isClosedEmbedding hinj⟩

/-- Every arc-like compact metric space has an actual closed topological embedding in the plane. -/
theorem HasIntervalMaps.exists_plane_embedding (hX : HasIntervalMaps X) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  obtain ⟨f, g, hg, hbond⟩ := hX.exists_exact_coordinates
  exact exists_plane_embedding_of_exact_coordinates f g hg hbond

end TopologyByExample.ArcLike

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ArcObstructions
section _Consolidated_004

/-!
# Arc connectedness from regularity or ultraconnectedness and local arc connectedness

This file proves two ZFC obstructions to the failure of arc connectedness:

* `TopologyByExample.injectivelyPathConnectedSpace_of_regular_pathPreconnected_locally`:
  a regular, path-connected, locally arc-connected space is arc connected.
* `TopologyByExample.injectivelyPathConnectedSpace_of_ultraconnected_locally`:
  an ultraconnected, locally arc-connected space is arc connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A regular, path-connected, locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_regular_pathPreconnected_locally
    [RegularSpace X] [PathPreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hmk : SeparationQuotient.mk x = SeparationQuotient.mk y
  · obtain ⟨V, hV, hxV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ trivial
    have hinsep : Inseparable x y := SeparationQuotient.mk_eq_mk.mp hmk
    have hyV : y ∈ V := (hinsep.mem_open_iff hV).mp hxV
    obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨x, hxV⟩ ⟨y, hyV⟩
      (fun h ↦ hxy (congrArg Subtype.val h))
    exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩
  · have : PathPreconnectedSpace (SeparationQuotient X) := by
      refine ⟨fun a b ↦ ?_⟩
      obtain ⟨xa, rfl⟩ := SeparationQuotient.surjective_mk a
      obtain ⟨xb, rfl⟩ := SeparationQuotient.surjective_mk b
      obtain ⟨p⟩ := PathPreconnectedSpace.joined xa xb
      exact ⟨p.map SeparationQuotient.continuous_mk⟩
    have : T2Space (SeparationQuotient X) := inferInstance
    have : InjectivelyPathConnectedSpace (SeparationQuotient X) :=
      injectivelyPathConnectedSpace_of_t2_pathPreconnected
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path
      (SeparationQuotient.mk x) (SeparationQuotient.mk y) hmk
    let lift : unitInterval → X := fun t ↦
      if t = 0 then x
      else if t = 1 then y
      else Classical.choose (SeparationQuotient.surjective_mk (q t))
    have hcomp : SeparationQuotient.mk ∘ lift = q := by
      funext t
      change SeparationQuotient.mk (lift t) = q t
      dsimp only [lift]
      split_ifs with ht0 ht1
      · subst ht0; exact q.source.symm
      · subst ht1; exact q.target.symm
      · exact Classical.choose_spec (SeparationQuotient.surjective_mk (q t))
    have hcont : Continuous lift :=
      SeparationQuotient.isInducing_mk.continuous_iff.mpr (by simpa only [hcomp] using q.continuous)
    have hinj : Function.Injective lift := by
      intro s t hst
      apply hq
      have := congrArg SeparationQuotient.mk hst
      simpa only [Function.comp_apply] using
        (congrFun hcomp s).symm.trans (this.trans (congrFun hcomp t))
    refine ⟨⟨⟨lift, hcont⟩, ?_, ?_⟩, hinj⟩
    · simp only [↓reduceIte, lift]
    · simp only [one_ne_zero, ↓reduceIte, lift]

/-- An ultraconnected, locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_ultraconnected_locally
    [UltraconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  obtain ⟨V, hV, hzV, -, hArc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
  have hxV : x ∈ V := by
    have h := mem_closure_iff.mp hzx V hV hzV
    obtain ⟨w, hwV, hwx⟩ := h
    rwa [mem_singleton_iff.mp hwx] at hwV
  have hyV : y ∈ V := by
    have h := mem_closure_iff.mp hzy V hV hzV
    obtain ⟨w, hwV, hwy⟩ := h
    rwa [mem_singleton_iff.mp hwy] at hwV
  obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨x, hxV⟩ ⟨y, hyV⟩
    (fun h ↦ hxy (congrArg Subtype.val h))
  exact ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CoherentFirstLocal
section _Consolidated_005

/-!
# Local compactness from coherence and first countability

Given an ultrafilter missing its limit set, we use first countability to select a
sequence converging to two specified limits but with no term a cluster point.
Coherence then forces the limit set to be directed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]


namespace CoherentFirstLocal

private theorem avoid {V U : Set X} (h : WayBelowOpen V U) (f : Ultrafilter X)
    (hmiss : ∀ x ∈ U, ¬ClusterPt x (f : Filter X)) :
    ∃ C ∈ f, IsClosed C ∧ Disjoint C V := by
  let B := {W : Set X | IsOpen W ∧ Wᶜ ∈ f}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have hn := hmiss x hx
    rw [clusterPt_iff_frequently] at hn
    push Not at hn
    obtain ⟨N, hN, hmiss⟩ := hn
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (hw hmem)⟩, hxw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ x in (f : Filter X), ∀ W ∈ F, x ∉ W :=
    (eventually_all_finite hfin).mpr fun W hw ↦ (hf hw).2
  refine ⟨(⋃₀ F)ᶜ, ?_, (isOpen_sUnion fun W hw ↦ (hf hw).1).isClosed_compl,
    disjoint_left.mpr fun _ hx hy ↦ hx (hcov hy)⟩
  exact he.mono fun _ hx ⟨W, hw, hm⟩ ↦ hx W hw hm

private theorem avoid_compact {K : Set X} (h : IsCompact K) (f : Ultrafilter X)
    (hmiss : ∀ x ∈ K, ¬ClusterPt x (f : Filter X)) :
    ∃ C ∈ f, IsClosed C ∧ Disjoint C K := by
  refine avoid (V := K) ⟨subset_rfl, ?_⟩ f hmiss
  intro B ho hc
  rw [sUnion_eq_biUnion] at hc
  obtain ⟨F, hf, hfin, hcov⟩ := h.elim_finite_subcover_image (c := id) ho hc
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hcov⟩

private theorem diagonal [FirstCountableTopology X] {f : Ultrafilter X} {K : Set X}
    (hk : K ∈ f) (hmiss : ∀ x ∈ K, ¬ClusterPt x (f : Filter X))
    {x y : X} (hx : (f : Filter X) ≤ 𝓝 x) (hy : (f : Filter X) ≤ 𝓝 y) :
    ∃ s : ℕ → X, (∀ i, s i ∈ K) ∧ Tendsto s atTop (𝓝 x) ∧ Tendsto s atTop (𝓝 y) ∧
      ∀ i, ¬MapClusterPt (s i) atTop s := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
  let A := {S : Set X // S ∈ f}
  have choosePoint (i : ℕ) (S : A) : (S.val ∩ K ∩ (U i ∩ V i)).Nonempty := by
    have hm : S.val ∩ K ∩ (U i ∩ V i) ∈ (f : Filter X) :=
      inter_mem (inter_mem S.property hk) (inter_mem (hx (hu.mem i)) (hy (hv.mem i)))
    exact Filter.nonempty_of_mem hm
  choose p hp using choosePoint
  have avoidPoint (i : ℕ) (S : A) :
      ∃ C ∈ f, IsClosed C ∧ Disjoint C {p i S} := by
    refine avoid_compact isCompact_singleton f ?_
    rintro _ rfl
    exact hmiss _ (hp i S).1.2
  choose C hc hcl hd using avoidPoint
  let B : ℕ → A := Nat.rec ⟨univ, univ_mem⟩ fun i S ↦
    ⟨S.val ∩ C i S, inter_mem S.property (hc i S)⟩
  have hanti : Antitone (fun i ↦ (B i).val) :=
    antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  let s := fun i ↦ p i (B i)
  refine ⟨s, fun i ↦ (hp i _).1.2, hu.tendsto fun i ↦ (hp i _).2.1,
    hv.tendsto fun i ↦ (hp i _).2.2, fun i hi ↦ ?_⟩
  have hnh : (C i (B i))ᶜ ∈ 𝓝 (s i) := (hcl i _).isOpen_compl.mem_nhds fun h ↦
    disjoint_left.mp (hd i _) h (mem_singleton _)
  obtain ⟨j, hj, hji⟩ := ((mapClusterPt_iff_frequently.mp hi _ hnh).and_eventually
    (eventually_ge_atTop (i + 1))).exists
  exact hj ((show s j ∈ (B i).val ∩ C i (B i) from hanti hji (hp j (B j)).1.1).2)


/-- In a first-countable coherent space the limits of an ultrafilter are directed
whenever the limit set does not belong to the ultrafilter. -/
theorem directed_limits [FirstCountableTopology X] [CoherentSpace X] (f : Ultrafilter X)
    (hf : {p | ClusterPt p (f : Filter X)} ∉ f) :
    DirectedOn SpecLE {p | ClusterPt p (f : Filter X)} := by
  intro x hx y hy
  by_contra! hbad
  let K := saturation {x} ∩ saturation {y}
  have hk : IsCompact K := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
    (IsCompact.saturation isCompact_singleton) (isSaturated_saturation _)
  obtain ⟨C, hc, hcl, hd⟩ := avoid_compact hk f (by
    intro z hz h
    obtain ⟨_, rfl, hxz⟩ := mem_saturation_iff.mp hz.1
    obtain ⟨_, rfl, hyz⟩ := mem_saturation_iff.mp hz.2
    exact hbad z h hxz hyz)
  obtain ⟨s, hs, htx, hty, hmiss⟩ := diagonal
    (inter_mem hc (Ultrafilter.compl_mem_iff_notMem.mpr hf) :
      C ∩ {p | ClusterPt p (f : Filter X)}ᶜ ∈ (f : Filter X))
    (fun _ h ↦ h.2) (Ultrafilter.clusterPt_iff.mp hx) (Ultrafilter.clusterPt_iff.mp hy)
  let A := fun p ↦ saturation (insert p (range s))
  have hcomp : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation htx.isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation hty.isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcz⟩ := (hcomp.inter_right hcl).exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨⟨hall x i, hall y i⟩, (hs i).1⟩))
  have above (p : X) (hp : z ∈ A p) : z ∈ saturation {p} := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact mem_saturation_iff.mpr ⟨_, rfl, he⟩
    · exact (hmiss i (mapClusterPt_iff_frequently.mpr fun _ hu ↦
        mapClusterPt_iff_frequently.mp hcz _ ((specLE_iff_specializes.mp he) hu))).elim
  exact disjoint_left.mp hd hz.2 ⟨above x hz.1.1, above y hz.1.2⟩

/-- A first-countable coherent core-compact d-space is locally compact. -/
theorem locallyCompactSpace_of_dSpace [FirstCountableTopology X] [CoherentSpace X]
    [CoreCompactSpace X] [DSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    refine ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_iff_ultrafilter_le_nhds'.mpr ?_⟩
    intro f hf
    let D := {p | ClusterPt p (f : Filter X)}
    have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D := by
      by_contra! hmiss
      obtain ⟨C, hc, _, hd⟩ := avoid (way O h) f hmiss
      obtain ⟨z, hzc, hzk⟩ := Filter.nonempty_of_mem
        (inter_mem hc hf : C ∩ K ∈ (f : Filter X))
      exact disjoint_left.mp hd hzc hzk
    by_cases hd : D ∈ f
    · obtain ⟨z, hzk, hzd⟩ := Filter.nonempty_of_mem
        (inter_mem hf hd : K ∩ D ∈ (f : Filter X))
      exact ⟨z, hzk, Ultrafilter.clusterPt_iff.mp hzd⟩
    obtain ⟨p, _, hp⟩ := meet U ⟨ho, hw⟩
    obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩ (directed_limits f hd)
    have hc : IsClosed D := isClosed_setOfPred_clusterPt
    rw [hc.closure_eq] at hqc
    refine ⟨q, ?_, Ultrafilter.clusterPt_iff.mp hqc⟩
    intro O hO
    obtain ⟨z, hz, hzd⟩ := meet O hO
    exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O hO.1 hz

end CoherentFirstLocal

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.DendriteTreeRepresentation
section _Consolidated_006

/-!
# Actual inverse sequences of finite arc hulls

Successively accumulating finite nets gives nested finite arc hulls. Their
first-point retractions are onto and commute, and their uniform error tends
to zero. The compatible retractions therefore give an actual homeomorphism
from the dendrite to the inverse limit of its finite hulls.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X)

/-- A chosen finite set giving error less than the prescribed reciprocal scale. -/
def approximationNet (n : ℕ) : Finset X :=
  (exists_finiteTreeRetraction_close hX a (ε := 1 / ((n : ℝ) + 1)) (by positivity)).choose

/-- Accumulate all earlier finite nets so that the finite hulls are nested. -/
def approximationVertices (n : ℕ) : Finset X := by
  classical
  exact (Finset.range (n + 1)).biUnion (approximationNet hX a)

/-- The accumulated endpoint sets are increasing. -/
theorem monotone_approximationVertices : Monotone (approximationVertices hX a) := by
  classical
  intro m n hmn
  exact Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.range_mono (by omega))

/-- The current net is included in the accumulated endpoint set. -/
theorem approximationNet_subset (n : ℕ) :
    approximationNet hX a n ⊆ approximationVertices hX a n := by
  classical
  exact Finset.subset_biUnion_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_self n))

/-- The finite arc hull at a stage of the approximation. -/
def treeCarrier (n : ℕ) : Set X := finiteArcHull a (approximationVertices hX a n)

/-- The actual stage space of the finite-tree approximation. -/
abbrev TreeStage (n : ℕ) := treeCarrier hX a n

instance (n : ℕ) : CompactSpace (TreeStage hX a n) :=
  isCompact_iff_compactSpace.mp (isCompact_finiteArcHull hX a _)

instance (n : ℕ) : Nonempty (TreeStage hX a n) :=
  ⟨⟨a, root_mem_finiteArcHull a _⟩⟩

instance (n : ℕ) : ConnectedSpace (TreeStage hX a n) :=
  isConnected_iff_connectedSpace.mp
    ⟨⟨a, root_mem_finiteArcHull a _⟩, isPreconnected_finiteArcHull hX a _⟩

/-- The stage sets are increasing. -/
theorem monotone_treeCarrier : Monotone (treeCarrier hX a) := fun _ _ hmn ↦
  finiteArcHull_mono a (monotone_approximationVertices hX a hmn)

/-- The continuous retraction from the original space onto a finite stage. -/
def treeCoordinate (n : ℕ) : C(X, TreeStage hX a n) :=
  finiteTreeRetraction hX a (approximationVertices hX a n)

/-- The stage retractions approximate the identity with an explicit error bound. -/
theorem treeCoordinate_close (n : ℕ) (x : X) :
    dist (treeCoordinate hX a n x).val x < 1 / ((n : ℝ) + 1) :=
  (exists_finiteTreeRetraction_close hX a (ε := 1 / ((n : ℝ) + 1))
    (by positivity)).choose_spec _ (approximationNet_subset hX a n) x

/-- The stage retraction fixes the stage pointwise. -/
theorem treeCoordinate_apply (n : ℕ) (x : TreeStage hX a n) :
    treeCoordinate hX a n x.val = x := finiteTreeRetraction_apply hX a _ x

/-- Each coordinate retraction is surjective. -/
theorem surjective_treeCoordinate (n : ℕ) : Function.Surjective (treeCoordinate hX a n) :=
  surjective_finiteTreeRetraction hX a _

/-- The bonding map is the restriction of the earlier first-point retraction. -/
def treeBonding (n : ℕ) : C(TreeStage hX a (n + 1), TreeStage hX a n) :=
  (treeCoordinate hX a n).comp ⟨Subtype.val, continuous_subtypeVal⟩

/-- The stage retractions satisfy the bonding equations exactly. -/
theorem treeBonding_coordinate (n : ℕ) (x : X) :
    treeBonding hX a n (treeCoordinate hX a (n + 1) x) = treeCoordinate hX a n x :=
  finiteTreeRetraction_comp hX a (monotone_approximationVertices hX a (Nat.le_succ n)) x

/-- Every finite-tree bonding retraction is onto. -/
theorem surjective_treeBonding (n : ℕ) : Function.Surjective (treeBonding hX a n) := by
  intro x
  refine ⟨⟨x.val, monotone_treeCarrier hX a (Nat.le_succ n) x.property⟩, ?_⟩
  exact treeCoordinate_apply hX a n x

/-- The continuous map into the actual finite-tree inverse limit. -/
def treeLimitMap : C(X,
    SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n) (treeBonding hX a)) :=
  SequentialInverseLimit.lift (X := fun n ↦ TreeStage hX a n) _
    (treeCoordinate hX a) (treeBonding_coordinate hX a)

/-- Uniform approximation makes the compatible coordinate map injective. -/
theorem injective_treeLimitMap : Function.Injective (treeLimitMap hX a) := by
  intro x y he
  by_contra hxy
  have hdist : 0 < dist x y := dist_pos.mpr hxy
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < dist x y / 3 by positivity)
  have hnxy : treeCoordinate hX a n x = treeCoordinate hX a n y :=
    congrArg (fun z : SequentialInverseLimit.Limit
      (X := fun n ↦ TreeStage hX a n) (treeBonding hX a) ↦ z.val n) he
  have hx := treeCoordinate_close hX a n x
  have hy := treeCoordinate_close hX a n y
  have htri := dist_triangle x (treeCoordinate hX a n x).val y
  rw [dist_comm x (treeCoordinate hX a n x).val] at htri
  rw [hnxy] at hx htri
  linarith

/-- Surjective coordinates and compactness make the inverse-limit map surjective. -/
theorem surjective_treeLimitMap : Function.Surjective (treeLimitMap hX a) := by
  intro z
  apply (SequentialInverseLimit.mem_compact_iff_projections (X := fun n ↦ TreeStage hX a n)
    (treeBonding hX a)
    (isCompact_range (treeLimitMap hX a).continuous) z).mpr
  intro n
  obtain ⟨x, hx⟩ := surjective_treeCoordinate hX a n (z.val n)
  exact ⟨treeLimitMap hX a x, mem_range_self x, hx⟩

/-- A dendrite is homeomorphic to the actual inverse limit of its nested finite arc hulls. -/
def treeLimitHomeomorph : X ≃ₜ
    SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n) (treeBonding hX a) :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective (treeLimitMap hX a)
    ⟨injective_treeLimitMap hX a, surjective_treeLimitMap hX a⟩)
      (treeLimitMap hX a).continuous

end TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteTheory

/-- The finite-hull construction supplies an actual inverse-limit homeomorphism. -/
theorem exists_finiteTree_inverseLimit_homeomorph {X : Type*} [MetricSpace X] [CompactSpace X]
    [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)
        (a : X) :
    Nonempty (X ≃ₜ SequentialInverseLimit.Limit (X := fun n ↦ TreeStage hX a n)
      (treeBonding hX a)) := ⟨treeLimitHomeomorph hX a⟩

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.EverywhereDoubledArcs
section _Consolidated_007

/-!
# Failure of arc connectedness in the everywhere doubled line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.EverywhereDoubledLine

/-- The two points over zero are not joined by any injective path. -/
theorem not_injective_between_origins (p : Path (pt 0 false) (pt 0 true)) :
    ¬ Function.Injective p := by
  intro hp
  let g := coord ∘ p
  have hg : Continuous g := continuous_coord.comp p.continuous
  have h₀ : g 0 = 0 := by simp only [Function.comp_apply, Path.source, coord_pt, g]
  have h₁ : g 1 = 0 := by simp only [Function.comp_apply, Path.target, coord_pt, g]
  let t : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩
  have ht₀ : t ≠ 0 := by intro h; have := congrArg Subtype.val h; norm_num [t] at this
  have ht₁ : t ≠ 1 := by intro h; have := congrArg Subtype.val h; norm_num [t] at this
  have ht : g t ≠ 0 := by
    intro h
    have hc := (pt_coord (p t)).symm
    change coord (p t) = 0 at h
    rw [h] at hc
    cases hb : (toProd (p t)).2 with
    | false => exact ht₀ (hp ((hb ▸ hc).trans p.source.symm))
    | true => exact ht₁ (hp ((hb ▸ hc).trans p.target.symm))
  have hfin : (range p ∩ upper).Finite :=
    ((isCompact_range p.continuous).inter_right isClosed_upper).finite
      (isDiscrete_upper.mono inter_subset_right)
  have hInf : (uIoo 0 (g t)).Infinite := by
    rcases lt_or_gt_of_ne ht with h | h
    · rw [uIoo_of_gt h]
      exact Ioo_infinite h
    · rw [uIoo_of_lt h]
      exact Ioo_infinite h
  obtain ⟨m, hm, hnot⟩ := hInf.exists_notMem_finite (hfin.image coord)
  have hm' := uIoo_subset_uIcc_self hm
  obtain ⟨a, ha, ham⟩ := intermediate_value_uIcc (a := 0) (b := t) hg.continuousOn
    (show m ∈ uIcc (g 0) (g t) by rwa [h₀])
  obtain ⟨b, hb, hbm⟩ := intermediate_value_uIcc (a := t) (b := 1) hg.continuousOn
    (show m ∈ uIcc (g t) (g 1) by rwa [h₁, uIcc_comm])
  have hl (u : unitInterval) (hu : g u = m) : p u = pt m false := by
    have hc := (pt_coord (p u)).symm
    change coord (p u) = m at hu
    rw [hu] at hc
    cases hlabel : (toProd (p u)).2 with
    | false => simpa only [hlabel] using hc
    | true =>
      have hupper : p u ∈ upper := ⟨m, by simpa only [hlabel] using hc.symm⟩
      exact (hnot ⟨p u, ⟨mem_range_self u, hupper⟩, hu⟩).elim
  have hab := hp ((hl _ ham).trans (hl _ hbm).symm)
  rw [uIcc_of_le (show 0 ≤ t from bot_le)] at ha
  rw [uIcc_of_le (show t ≤ 1 from le_top)] at hb
  have hat : a = t := le_antisymm ha.2 (hab ▸ hb.1)
  have he : m = g t := ham.symm.trans (congrArg g hat)
  exact right_notMem_uIoo (he ▸ hm)

/-- The everywhere doubled line is not arc connected. -/
theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace EverywhereDoubledLine
    := by
  intro h
  obtain ⟨p, hi⟩ := h.exists_injective_path (pt 0 false) (pt 0 true)
    (fun h ↦ Bool.false_ne_true (pt_injective.mp h).2)
  exact not_injective_between_origins p hi

end TopologyByExample.EverywhereDoubledLine

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.LocalCountabilityObstructions
section _Consolidated_008

/-!
# Obstructions to local countability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

/-- The Baire property forces an isolated point in any nonempty countable open set. -/
theorem isolated_of_baire_locallyCountable {X : Type*} [TopologicalSpace X] [T1Space X]
    [BaireSpace X] [h : LocallyCountableSpace X] [Nonempty X] : HasIsolatedPoint X := by
  by_contra hn
  have hp : PerfectSpace X := by_contra fun h ↦ hn (hasIsolatedPoint_iff_not_perfectSpace.mpr h)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨s, hs, hc⟩ := h.out x
  have := hc.to_subtype
  have hd : Dense (⋂ y : s, ({y.val} : Set X)ᶜ) :=
    dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton) fun y ↦ dense_compl_singleton y.val
  obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty (interior s) isOpen_interior
    ⟨x, mem_interior_iff_mem_nhds.mpr hs⟩
  exact (mem_iInter.mp hy' ⟨y, interior_subset hy⟩) rfl

namespace PostOfficeMetric

/-- Each neighbourhood of the origin contains a nondegenerate real interval. -/
theorem not_locallyCountable : ¬LocallyCountableSpace PostOfficeMetric := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (toPO 0)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hs
  apply hr.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (hc.image (fun x ↦ (toPO.symm x).re)).mono
  intro t ht
  refine ⟨toPO t, hb ?_, by simp only [Equiv.symm_apply_apply, Complex.ofReal_re]⟩
  rw [Metric.mem_ball, dist_zero, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht.1]
  exact ht.2

end PostOfficeMetric

namespace MysiorPlane

/-- A vertical interval witnesses failure of local countability. -/
theorem not_locallyCountable : ¬LocallyCountableSpace MysiorPlane := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (axis 0)
  obtain ⟨r, hr, hb⟩ := (hasBasis_axis 0).mem_iff.mp hs
  apply hr.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (hc.image vertical).mono
  intro t ht
  exact ⟨(0,t), hb (.inl ⟨rfl, (abs_of_pos ht.1).trans_lt ht.2⟩), rfl⟩

end MysiorPlane

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.LocalInversion
section _Consolidated_009

/-!
# Compact-open inversion with locally Hausdorff charts

Inside a Hausdorff neighbourhood the image of a compact neighbourhood
is closed. By keeping its boundary away from a connected open set,
one forces this image to contain the whole connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem relative_complement (H : Set X) [T2Space H] {K : Set X}
    (hc : IsCompact K) (hs : K ⊆ H) :
    ∃ W : Set X, IsOpen W ∧ ∀ x ∈ H, x ∈ W ↔ x ∉ K := by
  have hk : IsCompact ((Subtype.val : H → X) ⁻¹' K) :=
    IsInducing.subtypeVal.isCompact_preimage' hc (by rwa [Subtype.range_val])
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hk.isClosed.isOpen_compl
  exact ⟨W, hw, fun x hx ↦ Set.ext_iff.mp he ⟨x, hx⟩⟩

private theorem covers_connected {H K V W : Set X} [T2Space H]
    (f : X ≃ₜ X) (hc : IsCompact K) (hv : IsConnected V) (hs : V ⊆ H)
    (hd : ∀ x ∈ V, x ∉ W) (hm : MapsTo f K H)
    (hb : MapsTo f (K \ interior K) W) (hne : (V ∩ f '' interior K).Nonempty) :
    V ⊆ f '' interior K := by
  obtain ⟨O, ho, he⟩ := relative_complement H (hc.image f.continuous) hm.image_subset
  have hcov : V ⊆ (f '' interior K) ∪ O := by
    intro x hx
    by_cases hx' : x ∈ f '' K
    · obtain ⟨z, hz, rfl⟩ := hx'
      exact Or.inl ⟨z, by_contra fun h ↦ hd _ hx (hb ⟨hz, h⟩), rfl⟩
    exact Or.inr ((he x (hs hx)).mpr hx')
  have hdis : Disjoint (f '' interior K) O := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨z, hz, rfl⟩ hz'
    exact (he _ (hm (interior_subset hz))).mp hz' ⟨z, interior_subset hz, rfl⟩
  exact hv.2.subset_left_of_subset_union (f.isOpenMap _ isOpen_interior) ho hdis hcov hne

/-- Local Hausdorffness suffices for compact-open inversion on a locally connected,
locally compact space. -/
theorem compactOpen_of_locallyHausdorff [LocallyCompactSpace X] [LocallyConnectedSpace X]
    [LocallyHausdorffSpace X] : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  have basic {K U : Set X} (hc : IsCompact K) (ho : IsOpen U) :
      IsOpen {g : X ≃ₜ X | MapsTo g K U} :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hc ho).preimage
      (show Continuous (_root_.Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hx
  let p := f.symm x
  have fp : f p = x := f.apply_symm_apply x
  obtain ⟨H, hh, ht⟩ := LocallyHausdorffSpace.out x
  have hp : p ∈ f ⁻¹' interior H := mem_interior_iff_mem_nhds.mpr (by rwa [fp])
  obtain ⟨K, hk, hku, hkc⟩ := LocallyCompactSpace.local_compact_nhds p _
    ((hu.inter (isOpen_interior.preimage f.continuous)).mem_nhds ⟨hx, hp⟩)
  have hkf : MapsTo f K (interior H) := fun _ h ↦ (hku h).2
  have hpf : x ∈ f '' interior K := ⟨p, mem_interior_iff_mem_nhds.mpr hk, fp⟩
  obtain ⟨J, hj, hjs, hjc⟩ := LocallyCompactSpace.local_compact_nhds x _
    ((f.isOpenMap _ isOpen_interior).mem_nhds hpf)
  have hjh : J ⊆ H := hjs.trans ((image_mono interior_subset).trans
    (hkf.image_subset.trans interior_subset))
  obtain ⟨W, hw, hwe⟩ := relative_complement H hjc hjh
  obtain ⟨V, ⟨hv, hxv, hvc⟩, hvj⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hj
  have hbd : IsCompact (K \ interior K) := hkc.inter_right isOpen_interior.isClosed_compl
  have hfw : MapsTo f (K \ interior K) W := by
    intro z hz
    apply (hwe _ (interior_subset (hkf hz.1))).mpr
    intro hm
    obtain ⟨w, hw', he⟩ := hjs hm
    exact hz.2 (f.injective he ▸ hw')
  let N := {g : X ≃ₜ X | MapsTo g K (interior H)} ∩
    {g : X ≃ₜ X | MapsTo g (K \ interior K) W} ∩ {g : X ≃ₜ X | MapsTo g {p} V}
  have hn : IsOpen N := ((basic hkc isOpen_interior).inter (basic hbd hw)).inter
    (basic isCompact_singleton hv)
  refine ⟨N ×ˢ V, ?_, hn.prod hv, ⟨⟨⟨hkf, hfw⟩, mapsTo_singleton.mpr (fp.symm ▸ hxv)⟩, hxv⟩⟩
  rintro ⟨g, y⟩ ⟨⟨⟨hgm, hgw⟩, hgv⟩, hy⟩
  have hs := covers_connected g hkc hvc (hvj.trans hjh)
    (fun z hz h ↦ ((hwe z (hjh (hvj hz))).mp h) (hvj hz))
    (fun _ hz ↦ interior_subset (hgm hz)) hgw
    ⟨g p, mapsTo_singleton.mp hgv, p, mem_interior_iff_mem_nhds.mpr hk, rfl⟩
  obtain ⟨z, hz, rfl⟩ := hs hy
  change g.symm (g z) ∈ U
  rw [g.symm_apply_apply]
  exact (hku (interior_subset hz)).1

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.LocalMoreObstructions
section _Consolidated_010

/-!
# Obstructions to metrizable and orderable neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X : Type*} [TopologicalSpace X]

private theorem refine_local {s : Set X} [RegularSpace s] {x : X} (hs : s ∈ 𝓝 x)
    {U : Set X} (hu : U ∈ 𝓝 x) : ∃ V ∈ 𝓝 x, ∀ y ∈ s, y ∈ closure V → y ∈ U := by
  let p : s := ⟨x, mem_of_mem_nhds hs⟩
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    ((continuous_subtypeVal.tendsto p) hu)
  rw [nhds_subtype_eq_comap] at hk
  obtain ⟨V, hv, hV⟩ := mem_comap.mp hk
  refine ⟨V ∩ s, inter_mem hv hs, fun y hy h ↦ hsub (show (⟨y, hy⟩ : s) ∈ K from ?_)⟩
  rw [← hc.closure_eq, closure_subtype]
  apply closure_mono (s := V ∩ s) _ h
  exact fun z hz ↦ ⟨⟨z, hz.2⟩, hV hz.1, rfl⟩


open DeletedDiscPlane in
private theorem deleted {S : Set ℝ} (h₀ : 0 ∉ S)
    (hS : ∀ a b, a ∉ S → b ∉ S → a + b ∉ S) (hp : ∀ t > 0, t ∈ S) :
    ¬ LocallyMetrizableSpace (DeletedDiscPlane S) := by
  intro h
  let o : DeletedDiscPlane S := ofPlane (0, 0)
  obtain ⟨s, hs, hm⟩ := h.out o
  obtain ⟨r, hr, hsub⟩ := (hasBasis_nhds h₀ hS o).mem_iff.mp hs
  let q : DeletedDiscPlane S := ofPlane (0, r / 2)
  have hs' : s ∈ 𝓝 q := by
    have he : IsOpen (disc (0, 0) r ∩ {z : ℝ × ℝ | 0 < z.2}) :=
      (isOpen_disc _ _).inter (isOpen_lt continuous_const continuous_snd)
    have hq : q.toPlane ∈ disc (0, 0) r ∩ {z : ℝ × ℝ | 0 < z.2} := by
      simp only [disc, q, toPlane_ofPlane, mem_inter_iff, mem_ofPred_eq]
      constructor <;> nlinarith
    refine mem_of_superset ((isOpen_preimage_toPlane he).mem_nhds hq) ?_
    intro x hx
    exact hsub ⟨x.toPlane, ⟨hx.1, notMem_deleted_of_ne (ne_of_gt hx.2)⟩, rfl⟩
  obtain ⟨V, hv, hh⟩ := refine_local hs'
    ((hasBasis_nhds h₀ hS q).mem_of_mem (i := 1) zero_lt_one)
  obtain ⟨t, ht, hV⟩ := (hasBasis_nhds h₀ hS q).mem_iff.mp hv
  let a := min (r / 2) (t / 2)
  have ha : 0 < a := lt_min (half_pos hr) (half_pos ht)
  let z : ℝ × ℝ := (a, r / 2)
  have hz : (ofPlane z : DeletedDiscPlane S) ∈ s := by
    refine hsub ⟨z, ⟨?_, notMem_deleted_of_ne (half_pos hr).ne'⟩, rfl⟩
    change (a - 0)^2 + (r / 2 - 0)^2 < r^2
    have h' : a ≤ r / 2 := min_le_left _ _
    nlinarith
  have hd : z ∈ disc q.toPlane t := by
    change (a - 0)^2 + (r / 2 - r / 2)^2 < t^2
    have h' : a ≤ t / 2 := min_le_right _ _
    nlinarith
  obtain ⟨w, hw, he⟩ := hh _ hz (closure_mono hV
    (subset_closure_nbhd h₀ hS _ _ ⟨z, hd, rfl⟩))
  have he' : w = z := congrArg toPlane he
  subst w
  exact hw.2 ⟨rfl, by simpa only [toPlane_ofPlane, sub_zero, q, z] using hp a ha⟩

/-- Every neighbourhood contains points with locally unavoidable deleted diameters. -/
theorem diameter : ¬LocallyMetrizableSpace DeletedDiameter :=
  deleted DeletedDiameter.zero_notMem DeletedDiameter.add_notMem fun _ h ↦ h.ne'

/-- The same obstruction already occurs for the deleted positive radius. -/
theorem radius : ¬LocallyMetrizableSpace DeletedRadius :=
  deleted DeletedRadius.zero_notMem DeletedRadius.add_notMem fun _ h ↦ h

open ArithProgSpace GolombSpace in
/-- At one, a new prime modulus prevents regularity inside any fixed neighbourhood. -/
theorem golomb : ¬LocallyMetrizableSpace GolombSpace := by
  intro h
  obtain ⟨s, hs, hm⟩ := h.out one
  obtain ⟨a, ⟨ha, -⟩, hsub⟩ := (hasBasis_nhds one).mem_iff.mp hs
  change 0 < a at ha
  obtain ⟨p, hpa, hp⟩ := Nat.exists_infinite_primes (a + 1)
  have hpa' := hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt ha hpa)
  obtain ⟨V, hv, hh⟩ := refine_local hs ((hasBasis_nhds one).mem_of_mem
    (i := p) ⟨hp.pos, Nat.coprime_one_right _⟩)
  obtain ⟨b, ⟨hb, -⟩, hV⟩ := (hasBasis_nhds one).mem_iff.mp hv
  change 0 < b at hb
  obtain ⟨k, d, hd, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd hb.ne' p hp.ne_one
  have hc := hpa'.mul_right (hp.coprime_iff_not_dvd.mpr hd)
  have hd' : 0 < d := Nat.pos_of_ne_zero (fun h ↦ hd (h ▸ dvd_zero _))
  obtain ⟨y, hy, hyp, hya⟩ := exists_pos_modEq_modEq (u := 0) (v := 1)
    hp.pos (Nat.mul_pos ha hd') (by rw [hc.gcd_eq_one]; exact Nat.modEq_one)
  have hys : mk (M := golombModuli) y hy ∈ s :=
    hsub (hya.of_dvd (dvd_mul_right _ _))
  have hyc : mk (M := golombModuli) y hy ∈ closure (prog b one) := by
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).mpr fun c ⟨hc, hcy⟩ ↦ ?_
    have hcp : Nat.Coprime c p :=
      Nat.Coprime.coprime_dvd_right (Nat.modEq_zero_iff_dvd.mp hyp) hcy
    have hgd : Nat.gcd c b ∣ d :=
      ((Nat.Coprime.coprime_dvd_left (Nat.gcd_dvd_left c b) hcp).pow_right k).dvd_of_dvd_mul_left
        (he ▸ Nat.gcd_dvd_right c b)
    obtain ⟨z, hz, hzc, hzb⟩ := exists_pos_modEq_modEq (u := y) (v := 1) hc hb
      (hya.of_dvd (hgd.trans (dvd_mul_left _ _)))
    exact ⟨mk z hz, hzc, hzb⟩
  have hn : y ≡ 1 [MOD p] := hh _ hys (closure_mono hV hyc)
  exact hp.not_dvd_one (Nat.modEq_zero_iff_dvd.mp (hn.symm.trans hyp))

/-- Separable metrizable open sets have countable bases, and countably many suffice. -/
theorem second_of_local [LindelofSpace X] [SeparableSpace X] [h : LocallyMetrizableSpace X] :
    SecondCountableTopology X := by
  have ex (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SecondCountableTopology U := by
    obtain ⟨s, hs, hm⟩ := h.out x
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    have : MetrizableSpace U := (IsEmbedding.inclusion hu).metrizableSpace
    have := ho.isOpenEmbedding_subtypeVal.separableSpace
    let := pseudoMetrizableSpaceUniformity U
    have := pseudoMetrizableSpaceUniformity_countably_generated U
    exact ⟨U, ho, hx, UniformSpace.secondCountable_of_separable U⟩
  choose U ho hm hc using ex
  obtain ⟨J, hJ, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm _⟩)
  have := hJ.to_subtype
  have (i : J) : SecondCountableTopology (U i.val) := hc _
  refine secondCountableTopology_of_countable_cover (U := fun i : J ↦ U i)
    (fun i ↦ ho _) (univ_subset_iff.mp ?_)
  intro x hx
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcov hx)
  exact mem_iUnion.mpr ⟨⟨j, hj⟩, hxj⟩

/-- The line factor is separable and Lindelöf but has no countable base. -/
theorem sorgenfrey : ¬LocallyMetrizableSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro h
  have := (LocallyMetrizableSpace.prod_iff.mp h).1
  exact SorgenfreyLine.not_secondCountableTopology second_of_local

/-- The first row embeds an uncountable Fort space. -/
theorem thomas : ¬LocallyOrderableSpace ThomasPlank :=
  LocalOrder.not_of_fort (ThomasPlank.isOpenEmbedding_mkNat 0).continuous
    (ThomasPlank.isOpenEmbedding_mkNat 0).injective


open StrongParallelLine in
/-- Arbitrarily near a lower point, the upper line cannot be shrunk regularly. -/
theorem strong_parallel : ¬LocallyOrderableSpace StrongParallelLine := by
  intro h
  obtain ⟨s, hs, o, ho⟩ := h.out (lower 1 zero_lt_one)
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_of_mem_nhds hs
  obtain ⟨x, hx, hlx, hx', -⟩ := exists_upper_mem_Ioc hl
  have hxs : s ∈ 𝓝 (upper x hx) := by
    refine mem_of_superset ((isOpen_preimage (isOpen_Ioo (a := l)
      (b := DoubleArrow.lower 1 zero_lt_one))).mem_nhds ?_) (preimage_mono Ioo_subset_Ioc_self
        |>.trans hsub)
    exact ⟨DoubleArrow.lt_of_proj_lt (by simpa using hlx),
      DoubleArrow.lt_of_proj_lt (by simpa using hx')⟩
  obtain ⟨V, hv, hh⟩ := refine_local hxs (isOpen_upperLine.mem_nhds upper_mem_upperLine)
  obtain ⟨u, hu, hV⟩ := exists_Ico_of_mem_nhds hv
  obtain ⟨z, hxz, hzu⟩ := exists_between (DoubleArrow.lt_proj_of_upper_lt hu)
  have hz : 0 < z := (unitInterval.nonneg _).trans_lt hxz
  have hz' : lower z hz ∈ s := hsub ⟨DoubleArrow.lt_of_proj_lt (by
    simpa using hlx.trans hxz), (DoubleArrow.lt_of_proj_lt (by
      simpa using hzu.trans_le unitInterval.le_one')).le⟩
  apply lower_notMem_upperLine (hh _ hz' ?_)
  rw [mem_closure_iff_nhds]
  intro T hT
  obtain ⟨b, hb, ht⟩ := exists_Ioc_of_mem_nhds hT
  have h₁ : DoubleArrow.upper x hx < DoubleArrow.lower z hz :=
    DoubleArrow.lt_of_proj_lt (by simpa using hxz)
  obtain ⟨w, hw, -, -, hw'⟩ := exists_upper_mem_Ioc (max_lt hb h₁)
  refine ⟨upper w hw, ht ⟨(le_max_left _ _).trans_lt hw'.1, hw'.2⟩,
    hV ⟨⟨(le_max_right _ _).trans hw'.1.le, hw'.2.trans_lt ?_⟩, upper_mem_upperLine⟩⟩
  exact DoubleArrow.lt_of_proj_lt (by simpa only [DoubleArrow.proj_lower] using hzu)

open FortissimoCardinalities Cardinal in
/-- A neighbourhood would still have cardinality aleph two, too large for
both proper sides at the exceptional point to have countable initial segments. -/
theorem fortissimo : ¬LocallyOrderableSpace (Fortissimo AlephTwo) := by
  intro h
  let q : Fortissimo AlephTwo := Fortissimo.point
  obtain ⟨s, hs, o, ho⟩ := h.out q
  let p : s := ⟨q, mem_of_mem_nhds hs⟩
  have small (U : Set (Fortissimo AlephTwo)) (hu : U ∈ 𝓝 q) : Uᶜ.Countable := by
    rw [← Fortissimo.image_some_preimage_some (s := Uᶜ) (by simpa using mem_of_mem_nhds hu),
      preimage_compl]
    exact ((Fortissimo.mem_nhds_point_iff.mp hu).2).image _
  have comp (U : Set s) (hu : U ∈ 𝓝 p) : Uᶜ.Countable := by
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
    exact ((small V hv).preimage Subtype.val_injective).mono (compl_subset_compl.mpr hsub)
  have hl : #(Iio p) ≤ ℵ₁ := by
    apply small_initial
    intro a ha
    simpa only [compl_Ioi] using comp _ (Ioi_mem_nhds ha)
  have hr : #(Ioi p) ≤ ℵ₁ := by
    apply small_initial (p := OrderDual.toDual p)
    intro a ha
    have hv := comp _ (Iio_mem_nhds (show p < OrderDual.ofDual a from ha))
    rw [compl_Iio] at hv
    exact hv
  have hcard : #s ≤ ℵ₁ := by
    have he : insert p (Iio p ∪ Ioi p) = Set.univ := by
      ext x
      simpa only [mem_insert_iff, mem_union, mem_Iio, mem_Ioi, mem_univ, iff_true,
        or_iff_not_imp_left] using (show x ≠ p → ¬x < p → p < x from
          fun he hn ↦ lt_of_le_of_ne (le_of_not_gt hn) he.symm)
    have h' := mk_insert_le (a := p) (s := Iio p ∪ Ioi p)
    rw [he, mk_univ] at h'
    exact h'.trans ((add_le_add_left ((mk_union_le _ _).trans
      ((add_le_add hl hr).trans (add_eq_self aleph0_lt_aleph_one.le).le)) _).trans
        (add_one_eq aleph0_lt_aleph_one.le).le)
  have hh := (mk_union_le s sᶜ).trans ((add_le_add hcard
    ((le_aleph0_iff_set_countable.mpr (small _ hs)).trans aleph0_lt_aleph_one.le)).trans
    (add_eq_self aleph0_lt_aleph_one.le).le)
  rw [union_compl_self, mk_univ, alephTwo_cardinal] at hh
  exact (aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)).not_ge hh

end TopologyByExample.LocalMore

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.LocalMorePlanks
section _Consolidated_011

/-!
# Orderable neighbourhoods on deleted planks and the Mysior plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open _root_.OnePoint

private theorem row {X : Type} [TopologicalSpace X] (p : X) (n : ℕ) :
    IsOpenEmbedding (fun x : X ↦ (⟨(x, n), by simp⟩ :
      ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)))) := by
  let f : X → ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)) := fun x ↦ ⟨(x, n), by simp⟩
  change IsOpenEmbedding f
  refine ⟨IsEmbedding.of_comp ((continuous_id.prodMk continuous_const).subtype_mk _)
    (continuous_fst.comp continuous_subtypeVal) IsEmbedding.id, ?_⟩
  have hr : range f = {d | d.val.2 = (n : OnePoint ℕ)} := by
    ext ⟨⟨z, k⟩, hp⟩
    constructor
    · rintro ⟨w, hw⟩
      cases hw
      rfl
    · rintro rfl
      exact ⟨z, rfl⟩
  rw [hr]
  exact (FortSpaces.isOpen_singleton_coe n).preimage (continuous_snd.comp continuous_subtypeVal)

private instance : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))

private instance : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | coe n =>
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (FortSpaces.isOpen_singleton_coe n)]
    infer_instance
  | infty =>
    rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    infer_instance

open DeletedTychonoffPlank in
/-- Finite rows are orderable. Off the last column, countable metrizable
neighbourhoods suffice. -/
theorem tych : LocallyOrderableSpace DeletedTychonoffPlank := by
  constructor
  rintro ⟨⟨x, y⟩, hp⟩
  cases y with
  | coe n =>
    have := LocallyOrderableSpace.of_orderable OmegaOnePlusOne.linearlyOrderable
    exact LocallyOrderableSpace.image (row ∞ n) x
  | infty =>
    cases x with
    | infty => exact (hp rfl).elim
    | coe a =>
      have : LocallyCountableSpace OmegaOne := OmegaOne.locallyCountable
      have : LocallyCountableSpace (OnePoint ℕ) := LocallyCountableSpace.of_countable
      have : LocallyCountableSpace (OmegaOne × OnePoint ℕ) := LocallyCountableSpace.prod
      have : LocallyMetrizableSpace (OmegaOne × OnePoint ℕ) :=
        LocallyMetrizableSpace.of_locally_countable
      have : LocallyOrderableSpace (OmegaOne × OnePoint ℕ) :=
        LocallyOrderableSpace.of_countable_metrizable
      have he : IsOpenEmbedding (fun p : OmegaOne × OnePoint ℕ ↦ mkCoe p.1 p.2) :=
        IsOpenEmbedding.of_comp _ isOpen_compl_singleton.isOpenEmbedding_subtypeVal
          (OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id)
      exact LocallyOrderableSpace.image he (a, ∞)

open Prod.Lex Cardinal

private theorem final_blocks {I X : Type} [LinearOrder I] [Nonempty I] [TopologicalSpace X]
    (p : X) (g : I × ℤ → X) (hi : Function.Injective g) (hp : ∀ a, g a ≠ p)
    (hr : ∀ x, x = p ∨ ∃ a, g a = x) (ho : ∀ a, IsOpen {g a})
    (h₁ : ∀ i : I, ∀ᶠ x in 𝓝 p, ∀ a, g a = x → i < a.1)
    (h₂ : ∀ U ∈ 𝓝 p, ∃ i : I, ∀ a, i ≤ a.1 → g a ∈ U) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let A := WithTop (I ×ₗ ℤ)
  let : TopologicalSpace A := Preorder.topology A
  have : OrderTopology A := ⟨rfl⟩
  let f : A → X := WithTop.recTopCoe p (fun x ↦ g (ofLex x))
  have hf : Function.Bijective f := by
    constructor
    · intro a b
      induction a using WithTop.recTopCoe <;> induction b using WithTop.recTopCoe
      · exact fun _ ↦ rfl
      · exact fun h ↦ (hp _ h.symm).elim
      · exact fun h ↦ (hp _ h).elim
      · exact fun h ↦ congrArg WithTop.some (ofLex.injective (hi h))
    · intro x
      rcases hr x with rfl | ⟨a, rfl⟩
      · exact ⟨⊤, rfl⟩
      · exact ⟨↑(toLex a), rfl⟩
  have he (a : A) : map f (𝓝 a) = 𝓝 (f a) := by
    induction a using WithTop.recTopCoe with
    | top =>
      change map f (𝓝 (⊤ : A)) = 𝓝 p
      refine le_antisymm ?_ ?_
      · intro U hu
        obtain ⟨i, h⟩ := h₂ U hu
        apply mem_map.mpr
        refine mem_of_superset (Ioi_mem_nhds (WithTop.coe_lt_top (toLex (i, (0 : ℤ))))) ?_
        intro b hb
        induction b using WithTop.recTopCoe with
        | top => exact show p ∈ U from mem_of_mem_nhds hu
        | coe b =>
          obtain ⟨⟨j, z⟩, rfl⟩ := toLex.surjective b
          apply h (j, z)
          rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hb) with h | ⟨h, -⟩
          · exact h.le
          · exact le_of_eq h
      · intro U hu
        obtain ⟨b, hb, hs⟩ := nhds_top_basis.mem_iff.mp (mem_map.mp hu)
        obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
        obtain ⟨⟨j, z⟩, rfl⟩ := toLex.surjective b
        filter_upwards [h₁ j] with x hx
        rcases hr x with rfl | ⟨a, rfl⟩
        · exact hs hb
        · exact hs (show (↑(toLex a) : A) ∈ Ioi (↑(toLex (j, z)) : A) from
            WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl (hx a rfl))))
    | coe a =>
      obtain ⟨⟨i, z⟩, rfl⟩ := toLex.surjective a
      have hs : IsOpen ({↑(toLex (i, z))} : Set A) := by
        suffices ({↑(toLex (i, z))} : Set A) = Ioo (↑(toLex (i, z-1))) (↑(toLex (i, z+1))) by
          rw [this]
          exact isOpen_Ioo
        change ({↑(toLex (i,z))} : Set (WithTop (I ×ₗ ℤ))) =
          Ioo (↑(toLex (i,z-1))) (↑(toLex (i,z+1)))
        ext b
        induction b using WithTop.recTopCoe with
        | top => simp only [mem_singleton_iff, WithTop.top_ne_coe, mem_Ioo, WithTop.coe_lt_top,
            not_top_lt, and_false]
        | coe b =>
          obtain ⟨⟨j, t⟩, rfl⟩ := toLex.surjective b
          simp only [mem_singleton_iff, WithTop.coe_eq_coe, toLex.injective.eq_iff,
            Prod.mk.injEq, mem_Ioo, WithTop.coe_lt_coe, toLex_lt_toLex]
          rcases lt_trichotomy i j with h | rfl | h
          · simp only [h.ne', false_and, h.ne, Order.sub_one_lt_iff, or_false, h.not_gt,
              Order.lt_add_one_iff, or_self, and_false]
          · simp only [lt_self_iff_false, true_and, false_or]
            omega
          · simp only [h.ne, false_and, h.not_gt, h.ne', Order.sub_one_lt_iff, or_self,
              Order.lt_add_one_iff, or_false]
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hs, map_pure]
      exact ((isOpen_singleton_iff_nhds_eq_pure _).mp (ho (i, z))).symm
  let e := (Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen
    (continuous_iff_continuousAt.mpr fun a ↦ (he a).le)
    (isOpenMap_iff_nhds_le.mpr fun a ↦ (he a).ge)
  exact (Homeomorph.linearlyOrderable_iff e).mp ⟨inferInstance, inferInstance⟩

private theorem fort_order : LocallyOrderableSpace (Fortissimo OmegaOne) := by
  have hcard : #(OmegaOne × ℤ) = #OmegaOne := by
    rw [mk_prod, mk_int, lift_id, lift_id, mul_aleph0_eq (aleph0_le_mk OmegaOne)]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  apply LocallyOrderableSpace.of_orderable
  refine final_blocks Fortissimo.point (fun a ↦ Fortissimo.some (e a))
    (Fortissimo.some_injective.comp e.injective) (fun a ↦ by simp)
    ?_ (fun a ↦ Fortissimo.isOpen_singleton_some _) ?_ ?_
  · intro x
    cases x with
    | point => exact .inl rfl
    | coe x => exact .inr ⟨e.symm x, by simp only [Equiv.apply_symm_apply]⟩
  · intro i
    apply Fortissimo.mem_nhds_point_iff.mpr
    refine ⟨fun a h ↦ (by cases h), ?_⟩
    apply (((OmegaOne.countable_Iic i).prod (countable_univ (α := ℤ))).image e).mono
    intro x hx
    change ¬∀ a, Fortissimo.some (e a) = Fortissimo.some x → i < a.1 at hx
    push Not at hx
    obtain ⟨a, ha, h⟩ := hx
    exact ⟨a, ⟨h, trivial⟩, Fortissimo.some_injective ha⟩
  · intro U hu
    obtain ⟨-, hc⟩ := Fortissimo.mem_nhds_point_iff.mp hu
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image (Prod.fst ∘ e.symm))
    refine ⟨Order.succ b, fun a ha ↦ by_contra fun h ↦ ?_⟩
    exact (Order.lt_succ b).not_ge (ha.trans (hb ⟨e a, h, by simp⟩))

open DeletedDieudonnePlank in
/-- Each finite row is an orderable fortissimo space and each ordinary
column a convergent sequence with its limit. -/
theorem dieudonne : LocallyOrderableSpace DeletedDieudonnePlank := by
  constructor
  rintro ⟨⟨x, y⟩, hp⟩
  cases y with
  | coe n =>
    have := fort_order
    exact LocallyOrderableSpace.image (row Fortissimo.point n) x
  | infty =>
    cases x with
    | point => exact (hp rfl).elim
    | coe a =>
      have : LocallyCountableSpace (OnePoint ℕ) := LocallyCountableSpace.of_countable
      have : LocallyMetrizableSpace (OnePoint ℕ) := LocallyMetrizableSpace.of_locally_countable
      have : LocallyOrderableSpace (OnePoint ℕ) := LocallyOrderableSpace.of_countable_metrizable
      have he : IsOpenEmbedding (mkSome a) := by
        refine ⟨IsEmbedding.of_comp (continuous_mkSome a)
          (continuous_snd.comp continuous_subtypeVal) IsEmbedding.id, ?_⟩
        have hr : range (mkSome a) = {d : DeletedDieudonnePlank | d.val.1 = a} := by
          ext ⟨⟨z, k⟩, hp⟩
          constructor
          · rintro ⟨w, hw⟩
            cases hw
            rfl
          · rintro rfl
            exact ⟨k, rfl⟩
        rw [hr]
        exact (Fortissimo.isOpen_singleton_some a).preimage
          (continuous_fst.comp continuous_subtypeVal)
      exact LocallyOrderableSpace.image he ∞


open MysiorPlane in
/-- Order successive shells of a basic neighbourhood in discrete blocks. -/
theorem mysior : LocallyOrderableSpace MysiorPlane := by
  classical
  constructor
  intro y
  by_cases hy : vertical y = 0
  swap
  · refine ⟨{y}, (MysiorPlane.isOpen_singleton hy).mem_nhds rfl, ?_⟩
    have : DiscreteTopology (↥({y} : Set MysiorPlane)) := inferInstance
    exact PolishSpaces.discrete_countable_linearlyOrderable
  obtain ⟨x, rfl⟩ : ∃ x, y = axis x := ⟨_, eq_axis_of_vertical_eq_zero hy⟩
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  have hd : StrictAnti r := by
    intro i j hij
    exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.succ_lt_succ hij)
  let X := ↥(basic x (r 0))
  let p : X := ⟨axis x, axis_mem_basic _ (hr _)⟩
  let W (n : ℕ) : Set X := Subtype.val ⁻¹' basic x (r n)
  have hw : Antitone W := fun _ _ h ↦ preimage_mono (basic_mono x (hd.antitone h))
  have hb (U : Set X) (hu : U ∈ 𝓝 p) : ∃ n, W n ⊆ U := by
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨V, hv, h⟩ := mem_comap.mp hu
    obtain ⟨ε, hε, he⟩ := (hasBasis_axis x).mem_iff.mp hv
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n, (preimage_mono ((basic_mono x hn.le).trans he)).trans h⟩
  let S (n : ℕ) : Set X := W n \ W (n+1)
  have hn {n} (z : S n) : z.val ≠ p := fun he ↦
    z.property.2 (he.symm ▸ (show p ∈ W (n+1) from axis_mem_basic x (hr _)))
  have he (n) : Nonempty ((ℝ × ℤ) ≃ S n) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, lift_id, mk_int, mul_aleph0_eq (aleph0_le_mk ℝ), mk_real]
    refine le_antisymm ?_ ((mk_set_le _).trans ((mk_set_le _).trans_eq
      (show #MysiorPlane = 𝔠 from cardinality_continuum)))
    rw [← mk_Ioo_real (hd (Nat.lt_succ_self n))]
    let f (t : Ioo (r (n+1)) (r n)) : S n := by
      have ht := (hr _).trans t.property.1
      have h : point x t ∈ basic x (r n) :=
        .inl ⟨rfl, (abs_of_pos ht).trans_lt t.property.2⟩
      refine ⟨⟨_, basic_mono x (hd.antitone (Nat.zero_le _)) h⟩, h, fun h' ↦ ?_⟩
      exact t.property.1.not_ge ((le_abs_self _).trans
        (abs_vertical_lt_of_mem_basic h').le)
    exact mk_le_of_injective (f := f) fun a b h ↦ Subtype.ext
      (congrArg (fun t : S n ↦ vertical t.val.val) h)
  let e := fun n ↦ Classical.choice (he n)
  let g (a : (ℕ ×ₗ ℝ) × ℤ) : X := (e (ofLex a.1).1 ((ofLex a.1).2, a.2)).val
  have hg (a) : g a ∈ S (ofLex a.1).1 := (e _ _).property
  refine ⟨_, (isOpen_basic x (hr 0)).mem_nhds (axis_mem_basic _ (hr _)),
    final_blocks p g ?_ (fun a ↦ hn (e _ _)) ?_ ?_ ?_ ?_⟩
  · rintro ⟨a, t⟩ ⟨b, u⟩ h
    obtain ⟨⟨i, k⟩, rfl⟩ := toLex.surjective a
    obtain ⟨⟨j, l⟩, rfl⟩ := toLex.surjective b
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact ((hg (toLex (i, k), t)).2 (hw hij (h.symm ▸ (hg (toLex (j, l), u)).1))).elim
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj ((e i).injective
        (show e i (k, t) = e i (l, u) from Subtype.ext h))
      rfl
    · exact ((hg (toLex (j, l), u)).2 (hw hji (h ▸ (hg (toLex (i, k), t)).1))).elim
  · intro z
    by_cases h : z = p
    · exact .inl h
    obtain ⟨n, hn'⟩ := hb {z}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm h))
    have hex : ∃ m, z ∉ W (m+1) := ⟨n, fun hh ↦ hn' (hw (Nat.le_succ _) hh) rfl⟩
    have hz : z ∈ W (Nat.find hex) := by
      cases heq : Nat.find hex with
      | zero => exact z.property
      | succ m => exact not_not.mp (Nat.find_min hex (show m < Nat.find hex by omega))
    obtain ⟨⟨a, b⟩, ha⟩ := (e _).surjective ⟨z, hz, Nat.find_spec hex⟩
    exact .inr ⟨(toLex (Nat.find hex, a), b), congrArg Subtype.val ha⟩
  · intro a
    have h : vertical (g a).val ≠ 0 := by
      intro h'
      have hy' := eq_axis_of_vertical_eq_zero h'
      have hx := (axis_mem_basic_iff (hr 0)).mp (hy' ▸ (g a).property :
        axis (horizontal (g a).val) ∈ basic x (r 0))
      exact hn (e _ _) (Subtype.ext (hy'.trans (congrArg axis hx)))
    rw [show ({g a} : Set X) = Subtype.val ⁻¹' {(g a).val} by
      ext z; exact Subtype.ext_iff]
    exact (MysiorPlane.isOpen_singleton h).preimage
      (continuous_subtypeVal (p := (· ∈ basic x (r 0))))
  · intro i
    obtain ⟨⟨n, t⟩, rfl⟩ := toLex.surjective i
    have hw' : W (n+1) ∈ 𝓝 p := ((isOpen_basic _ (hr _)).preimage
      continuous_subtypeVal).mem_nhds (axis_mem_basic _ (hr _))
    filter_upwards [hw'] with z hz a ha
    obtain ⟨⟨m, u⟩, h⟩ := toLex.surjective a.1
    have hlt : n < (ofLex a.1).1 := by
      by_contra! hh
      exact (hg a).2 (hw (Nat.succ_le_succ hh) (ha.symm ▸ hz))
    rw [← h] at hlt ⊢
    exact toLex_lt_toLex.mpr (.inl hlt)
  · intro U hu
    obtain ⟨n, h⟩ := hb U hu
    refine ⟨toLex (n, 0), fun a ha ↦ h (hw ?_ (hg a).1)⟩
    obtain ⟨⟨m, u⟩, hm⟩ := toLex.surjective a.1
    rw [← hm] at ha ⊢
    exact le_of_not_gt fun h' ↦ ha.not_gt (toLex_lt_toLex.mpr (.inl h'))

end TopologyByExample.LocalMore

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.LocalMoreRays
section _Consolidated_012

/-!
# Compatible local orders from ray coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder Y]
  [OrderTopology Y] [DenselyOrdered Y]

private theorem order_on {s : Set X} (p : X) (f : X → Y) (hf : Continuous f) (hi : InjOn f s)
    (ordinary : ∀ x ∈ s, x ≠ p → ∀ U ∈ 𝓝 x, f '' (s ∩ U) ∈ 𝓝 (f x))
    (special : p ∈ s → ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 (f p), ∀ z ∈ s, f z ∈ V → z ∈ U)
    (left : p ∈ s → ∀ b < f p, ∃ z ∈ s, f z ∈ Ioo b (f p))
    (right : p ∈ s → ∀ b > f p, ∃ z ∈ s, f z ∈ Ioo (f p) b) :
    ∃ o : LinearOrder s, @OrderTopology s _ o.toPreorder := by
  let g : s → Y := f ∘ Subtype.val
  have hinj : Function.Injective g := fun _ _ h ↦ Subtype.ext (hi (Subtype.property _)
    (Subtype.property _) h)
  have he : IsInducing g := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (((hf.comp continuous_subtypeVal).tendsto x).le_comap) ?_
    rw [nhds_subtype_eq_comap]
    intro A ha
    obtain ⟨U, hu, hsub⟩ := mem_comap.mp ha
    by_cases h : x.val = p
    · rw [show g x = f p by simp only [Function.comp_apply, h, g]]
      rw [h] at hu
      obtain ⟨V, hv, hv'⟩ := special (h ▸ x.property) U hu
      exact mem_comap.mpr ⟨V, hv, fun z hz ↦ hsub (hv' z z.property hz)⟩
    refine mem_comap.mpr ⟨_, ordinary _ x.property h U hu, ?_⟩
    rintro z ⟨y, ⟨hy, hy'⟩, he⟩
    exact hsub (show z.val ∈ U from (hi hy z.property he) ▸ hy')
  let := LinearOrder.lift' g hinj
  refine ⟨inferInstance, ⟨he.eq_induced.trans ?_⟩⟩
  refine (induced_orderTopology' g (fun {_ _} ↦ Iff.rfl) ?_ ?_).topology_eq_generate_intervals
  · rintro ⟨x, hx⟩ b (hb : b < f x)
    have ht : ∃ z ∈ s, f z ∈ Ioo b (f x) := by
      by_cases h : x = p
      · subst x; exact left hx b hb
      have hh : f x ∈ closure (Ioo b (f x)) := by rw [closure_Ioo hb.ne]; exact ⟨hb.le, le_rfl⟩
      obtain ⟨_, ⟨z, ⟨hz, -⟩, rfl⟩, h'⟩ :=
        mem_closure_iff_nhds.mp hh _ (ordinary x hx h _ univ_mem)
      exact ⟨z, hz, h'⟩
    obtain ⟨z, hz, hl, hr⟩ := ht
    exact ⟨⟨z, hz⟩, hr, hl.le⟩
  · rintro ⟨x, hx⟩ b (hb : f x < b)
    have ht : ∃ z ∈ s, f z ∈ Ioo (f x) b := by
      by_cases h : x = p
      · subst x; exact right hx b hb
      have hh : f x ∈ closure (Ioo (f x) b) := by rw [closure_Ioo hb.ne]; exact ⟨le_rfl, hb.le⟩
      obtain ⟨_, ⟨z, ⟨hz, -⟩, rfl⟩, h'⟩ :=
        mem_closure_iff_nhds.mp hh _ (ordinary x hx h _ univ_mem)
      exact ⟨z, hz, h'⟩
    obtain ⟨z, hz, hl, hr⟩ := ht
    exact ⟨⟨z, hz⟩, hl, hr.le⟩

omit [LinearOrder Y] [OrderTopology Y] [DenselyOrdered Y] in
private theorem ordinary_of_open {Z : Type*} [TopologicalSpace Z] {e : Z → X}
    {f : X → Y} (he : Continuous e) (ho : IsOpenMap (f ∘ e)) {s : Set X} (hs : IsOpen s)
    {x : X} (hx : x ∈ s) (hr : x ∈ range e) (U : Set X) (hu : U ∈ 𝓝 x) :
    f '' (s ∩ U) ∈ 𝓝 (f x) := by
  obtain ⟨z, rfl⟩ := hr
  refine mem_of_superset (ho.image_mem_nhds (he.tendsto z (inter_mem (hs.mem_nhds hx) hu))) ?_
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨e y, hy, rfl⟩


open DeletedSequenceOfIntervals in
/-- Away from zero use the punctured line. At zero use the complement
of the deleted intervals, with zero approached from both sides. -/
theorem intervals : LocallyOrderableSpace DeletedSequenceOfIntervals := by
  constructor
  intro x
  let p := toReal.symm 0
  obtain ⟨s, hs, hx, hp⟩ : ∃ s, IsOpen s ∧ x ∈ s ∧
      (p ∈ s → s = toReal ⁻¹' aSetᶜ) := by
    by_cases h : x = p
    · subst x
      exact ⟨_, isOpen_compl_aSet, toReal_symm_zero_notMem, fun _ ↦ rfl⟩
    · exact ⟨_, isOpen_preimage_toReal (isOpen_compl_singleton (x := (0 : ℝ))),
        fun he ↦ h (toReal.injective he), fun k ↦ (k rfl).elim⟩
  refine ⟨s, hs.mem_nhds hx, order_on p toReal continuous_toReal toReal.injective.injOn
    ?_ ?_ ?_ ?_⟩
  · intro y hy hn U hu
    have h : toReal y ≠ 0 := fun he ↦ hn (toReal.injective he)
    rw [toReal.image_eq_preimage_symm]
    exact preimage_mem_nhds h (by simpa using inter_mem (hs.mem_nhds hy) hu)
  · intro h U hu
    obtain ⟨r, hr, ht⟩ := nhds_zero_basis.mem_iff.mp hu
    exact ⟨Ioo (-r) r, Ioo_mem_nhds (neg_lt_zero.mpr hr) hr,
      fun z hz hv ↦ ht ⟨hv, (hp h ▸ hz : z ∈ toReal ⁻¹' aSetᶜ)⟩⟩
  · intro h b hb
    obtain ⟨t, ht, ht'⟩ := exists_between (show b < 0 from hb)
    rw [hp h]
    exact ⟨toReal.symm t, fun hn ↦ (pos_of_mem_aSet hn).not_ge ht'.le, ht, ht'⟩
  · intro h b hb
    obtain ⟨t, ht, ht', hlt⟩ := exists_pos_mem_of_mem_nhds
      ((isOpen_preimage_toReal (isOpen_Iio (a := b))).mem_nhds hb)
    rw [hp h]
    exact ⟨toReal.symm t, ht', ht, hlt⟩

open ModifiedTelophase in
/-- At infinity, deleting one endpoint and the corresponding parity leaves
a cofinal subset of the extended nonnegative reals. -/
theorem modified_telo : LocallyOrderableSpace ModifiedTelophase := by
  constructor
  intro p
  rcases eq_top_or_eq_emb p with ⟨i, rfl⟩ | ⟨x, rfl⟩
  · have cases' (z) (hz : z ∈ S i) : z = top i ∨ ∃ t, z = emb t := by
      rcases eq_top_or_eq_emb z with ⟨j, rfl⟩ | h
      · by_cases h : j = i
        · exact .inl (by rw [h])
        have he : j = !i := by cases j <;> cases i <;> simp_all
        exact (top_not_mem_S i (he ▸ hz)).elim
      exact .inr h
    refine ⟨S i, (isOpen_S i).mem_nhds (top_mem_S i),
      order_on (top i) coord continuous_coord ?_ ?_ ?_ ?_ ?_⟩
    · intro a ha b hb he
      rcases cases' _ ha with rfl | ⟨u, rfl⟩ <;>
        rcases cases' _ hb with rfl | ⟨v, rfl⟩ <;> simp_all only
          [coord_top, coord_emb, ENNReal.coe_ne_top, ENNReal.coe_inj, ENNReal.top_ne_coe]
    · intro z hz he
      exact ordinary_of_open (f := coord) continuous_emb ENNReal.isOpenEmbedding_coe.isOpenMap
        (isOpen_S i) hz (by simpa only [mem_range, eq_comm] using (cases' _ hz).resolve_left he)
    · intro _ U hu
      obtain ⟨a, ha⟩ := exists_of_mem_nhds_top hu
      refine ⟨Ioi (a : ENNReal), Ioi_mem_nhds ENNReal.coe_lt_top, ?_⟩
      intro z hz hk
      rcases cases' z hz with rfl | ⟨t, rfl⟩
      · exact mem_of_mem_nhds hu
      · exact ha _ (ENNReal.coe_lt_coe.mp hk) ((emb_mem_S_iff _ _).mp hz)
    · intro _ b hb
      obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp (show b ≠ ⊤ from hb.ne)
      obtain ⟨y, hy, -, hn⟩ := exists_btwn_ne_nat (lt_add_one a)
      exact ⟨emb y, emb_mem_S_of_ne hn i, ENNReal.coe_lt_coe.mpr hy, ENNReal.coe_lt_top⟩
    · exact fun _ _ h ↦ (not_top_lt h).elim
  · have := LocallyOrderableSpace.of_orderable (X := NNReal) ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image isOpenEmbedding_emb x

open AlteredLongRay LongRay Prod.Lex in
/-- The positive portions of the ordinal blocks and the top point form
an orderable neighbourhood. -/
theorem altered : LocallyOrderableSpace AlteredLongRay := by
  constructor
  intro p
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · obtain ⟨e, he, he'⟩ := ClosedLongRay.exists_homeomorph_withTop
    let f := e ∘ toClosedLongRay
    have htop : f infty = ⊤ := he'
    have hcoe (z : LongRay) : f (ofLongRay z) = z := he _
    have hopen : IsOpenMap (f ∘ ofLongRay) := by
      rw [show f ∘ ofLongRay = WithTop.some from funext hcoe]
      exact WithTop.isOpenEmbedding_coe.isOpenMap
    refine ⟨U ⊥, (isOpen_U _).mem_nhds (mem_insert _ _),
      order_on infty f (e.continuous.comp continuous_toClosedLongRay)
        (e.injective.comp toClosedLongRay_injective).injOn ?_ ?_ ?_ ?_⟩
    · intro z hz hn
      obtain ⟨y, rfl⟩ := (eq_infty_or_exists z).resolve_left hn
      exact ordinary_of_open continuous_ofLongRay hopen (isOpen_U _) hz (mem_range_self _)
    · intro _ V hv
      obtain ⟨a, -, ha⟩ := hasBasis_nhds_infty.mem_iff.mp hv
      let y : LongRay := toLex (a, icoZero)
      refine ⟨Ioi (y : WithTop LongRay), Ioi_mem_nhds (by rw [htop]; exact WithTop.coe_lt_top _),
        fun z hz hh ↦ ha ?_⟩
      rcases hz with rfl | ⟨b, hb, rfl⟩
      · exact mem_insert _ _
      · rw [mem_Ioi, hcoe, WithTop.coe_lt_coe] at hh
        refine ofLongRay_mem_U.mpr ⟨?_, hb.2⟩
        obtain ⟨⟨c, t⟩, rfl⟩ := toLex.surjective b
        rcases toLex_lt_toLex.mp hh with h | ⟨h, -⟩
        · exact h.le
        · exact le_of_eq h
    · intro _ b hb
      rw [htop] at hb
      obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
      obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective b
      let z : LongRay := toLex (Order.succ a, icoHalf)
      have hz : toLex (a, t) < z := toLex_lt_toLex.mpr (.inl (Order.lt_succ _))
      refine ⟨ofLongRay z, ofLongRay_mem_U.mpr
        (upper_anti bot_le (toLex_half_mem_upper _)), ?_⟩
      rw [hcoe, htop]
      exact ⟨WithTop.coe_lt_coe.mpr hz, WithTop.coe_lt_top _⟩
    · intro _ b hb
      rw [htop] at hb
      exact (not_top_lt hb).elim
  · have := LocallyOrderableSpace.of_orderable (X := LongRay) ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image isOpenEmbedding_ofLongRay x

end TopologyByExample.LocalMore

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.LocalMoreThin
section _Consolidated_013

/-!
# Connected subsets with empty interior in orderable neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


private theorem has_interior {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    {s : Set X} (hs : IsPreconnected s) (hi : s.Infinite) :
    ∃ x ∈ s, s ∈ 𝓝 x := by
  classical
  have between {a b c : X} (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (h : a < b)
      (h' : b < c) : ∃ x ∈ s, s ∈ 𝓝 x :=
    ⟨b, hb, mem_of_superset (Ioo_mem_nhds h h')
      (Ioo_subset_Icc_self.trans (hs.ordConnected.out ha hc))⟩
  obtain ⟨a, ha, b, hb, hab⟩ : ∃ a ∈ s, ∃ b ∈ s, a < b := by
    obtain ⟨a, ha⟩ := hi.nonempty
    obtain ⟨b, hb, h⟩ := hi.exists_notMem_finset {a}
    rcases lt_or_gt_of_ne (show b ≠ a by simpa using h) with h | h
    · exact ⟨_, hb, _, ha, h⟩
    · exact ⟨_, ha, _, hb, h⟩
  obtain ⟨c, hc, h⟩ := hi.exists_notMem_finset {a, b}
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h
  rcases lt_or_gt_of_ne h.1 with h' | h'
  · exact between hc ha hb h' hab
  rcases lt_or_gt_of_ne h.2 with h'' | h''
  · exact between ha hc hb h' h''
  · exact between ha hb hc hab h''

private theorem thin {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [LocallyConnectedSpace X] (x : X) [(𝓝[≠] x).NeBot] {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) (h : ∀ᶠ z in 𝓝 x, range f ∉ 𝓝 (f z)) :
    ¬ LocallyOrderableSpace Y := by
  intro hl
  obtain ⟨U, hu, o, ho⟩ := hl.out (f x)
  obtain ⟨W, hw, hc, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) x _
      (inter_mem (hf.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr hu)) h)
  let g : W → U := fun z ↦ ⟨f z, interior_subset (hs z.property).1⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hinj : Function.Injective g := fun _ _ e ↦ Subtype.ext (hi (congrArg Subtype.val e))
  have : PreconnectedSpace W := isPreconnected_iff_preconnectedSpace.mp hc
  have : Infinite W := (infinite_of_mem_nhds x hw).to_subtype
  obtain ⟨_, ⟨z, rfl⟩, hz⟩ := has_interior (isPreconnected_range hg)
    (infinite_range_of_injective hinj)
  rw [nhds_subtype_eq_comap] at hz
  obtain ⟨V, hv, hsV⟩ := mem_comap.mp hz
  apply (hs z.property).2
  refine mem_of_superset (inter_mem hv (mem_interior_iff_mem_nhds.mp (hs z.property).1)) ?_
  rintro y ⟨h₁, h₂⟩
  obtain ⟨w, he⟩ := hsV (show (⟨y, h₂⟩ : U) ∈ _ from h₁)
  exact ⟨w.val, congrArg Subtype.val he⟩

open AlexandroffDuplicate in
/-- The inner circle has no relative interior at any point of the duplicate. -/
theorem concentric : ¬ LocallyOrderableSpace ConcentricCircles := by
  have := Circle.nontrivial
  apply thin (1 : Circle) continuous_inner (fun _ _ h ↦ inner_inj.mp h)
  apply Eventually.of_forall
  intro y hy
  obtain ⟨W, hw, hs⟩ := mem_nhds_inner_iff.mp hy
  obtain ⟨z, hz, hn⟩ := (infinite_of_mem_nhds y hw).exists_notMem_finset {y}
  obtain ⟨w, he⟩ := hs (outer z) hz (fun he ↦ hn (by simp [outer_inj.mp he]))
  exact inner_ne_outer _ _ he

open NestedRectangles in
/-- The vertical limit line has empty interior even near its midpoint. -/
theorem nested : ¬ LocallyOrderableSpace NestedRectangles := by
  let f : ℝ → NestedRectangles := fun t ↦ ⟨(1, t), .inl (show |(1 : ℝ)| = 1 from abs_one)⟩
  have hc : Continuous f := (continuous_const.prodMk continuous_id).subtype_mk _
  have hi : Function.Injective f := fun _ _ h ↦ congrArg
    (fun z : NestedRectangles ↦ z.val.2) h
  apply thin 0 hc hi
  filter_upwards [Ioo_mem_nhds (show (-1 : ℝ) < 0 by norm_num) one_pos] with t ht
  intro h
  let g : ℕ → NestedRectangles := fun n ↦ ⟨(halfWidth n, t), .inr <|
    mem_iUnion.mpr ⟨n, .inl ⟨abs_of_pos (halfWidth_pos n),
      (abs_lt.mpr ht).le.trans (by simp only [le_add_iff_nonneg_left, Nat.cast_nonneg])⟩⟩⟩
  have hg : Tendsto g atTop (𝓝 (f t)) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, u, hu⟩ := (hg.eventually (eventually_mem_set.mpr h)).exists
  exact (halfWidth_lt_one n).ne' (congrArg (fun z : NestedRectangles ↦ z.val.1) hu)

end TopologyByExample.LocalMore

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.NormalArcObstruction
section _Consolidated_014

/-!
# Normal connected locally arc-connected spaces are arc connected

This file proves that every normal, connected, locally arc-connected space is arc connected,
without assuming any lower separation axiom (`T₀`, `T₁`, `T₂`, or regularity):

* `TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally`:
  every normal, connected, locally arc-connected space is arc connected.

Codex (OpenAI's AI model) generalised the splicing proof to relations closed
along paths under the direction of David R. MacIver.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Two points in `X` are arc-related if they are equal or joined by an injective path. -/
private def ArcRel (x y : X) : Prop :=
  x = y ∨ ∃ p : Path x y, Function.Injective p

private theorem arcRel_refl (x : X) : ArcRel x x := Or.inl rfl

/-- If the closures of two points meet in a locally arc-connected space, the points are
arc-related. -/
private theorem arcRel_of_closure_inter_nonempty [LocallyInjectivelyPathConnectedSpace X] {x y : X}
    (hne : (closure ({x} : Set X) ∩ closure ({y} : Set X)).Nonempty) : ArcRel x y := by
  by_cases hxy : x = y
  · exact Or.inl hxy
  · obtain ⟨z, hzx, hzy⟩ := hne
    obtain ⟨V, hV, hzV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
    have hxV : x ∈ V := by
      obtain ⟨w, hwV, hwx⟩ := mem_closure_iff.mp hzx V hV hzV
      rwa [mem_singleton_iff.mp hwx] at hwV
    have hyV : y ∈ V := by
      obtain ⟨w, hwV, hwy⟩ := mem_closure_iff.mp hzy V hV hzV
      rwa [mem_singleton_iff.mp hwy] at hwV
    obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨x, hxV⟩ ⟨y, hyV⟩
      (fun h ↦ hxy (congrArg Subtype.val h))
    exact Or.inr ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩

/-- In a normal space the relation of having intersecting point closures is closed. -/
private theorem isClosed_closureInter_of_normal [NormalSpace X] :
    IsClosed {q : X × X | (closure {q.1} ∩ closure {q.2}).Nonempty} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨t, s⟩ hts
  have hdis : Disjoint (closure ({t} : Set X)) (closure ({s} : Set X)) := by
    rw [Set.disjoint_iff_inter_eq_empty]
    exact Set.not_nonempty_iff_eq_empty.mp hts
  obtain ⟨f, hf0, hf1, -⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure hdis
  let U : Set X := f ⁻¹' Iio (1 / 3 : ℝ)
  let W : Set X := f ⁻¹' Ioi (2 / 3 : ℝ)
  have hU : IsOpen U := isOpen_Iio.preimage f.continuous
  have hW : IsOpen W := isOpen_Ioi.preimage f.continuous
  refine ⟨U ×ˢ W, ?_, hU.prod hW, ?_, ?_⟩
  · rintro ⟨t', s'⟩ ⟨ht', hs'⟩ ⟨z, hz1, hz2⟩
    have hcl1 : closure ({t'} : Set X) ⊆ f ⁻¹' Iic (1 / 3 : ℝ) :=
      closure_minimal (singleton_subset_iff.mpr (le_of_lt ht')) (isClosed_Iic.preimage f.continuous)
    have hcl2 : closure ({s'} : Set X) ⊆ f ⁻¹' Ici (2 / 3 : ℝ) :=
      closure_minimal (singleton_subset_iff.mpr (le_of_lt hs')) (isClosed_Ici.preimage f.continuous)
    have h1 : f z ≤ 1 / 3 := hcl1 hz1
    have h2 : 2 / 3 ≤ f z := hcl2 hz2
    linarith
  · change f t < 1 / 3
    rw [hf0 (subset_closure rfl)]
    norm_num
  · change 2 / 3 < f s
    rw [hf1 (subset_closure rfl)]
    norm_num

/-- Conditions on a relation under which injective paths can be spliced.
Closed sections allow rerouting at the endpoints. Closedness along pairs of
paths gives extremal contact times. -/
structure IsSplicingRelation (R : X → X → Prop) : Prop where
  /-- A repeated pivot on the first path would give an earlier contact. -/
  of_left : ∀ {x y}, x ∈ closure ({y} : Set X) → R x y
  /-- A repeated pivot on the second path would give a later contact. -/
  of_right : ∀ {x y}, y ∈ closure ({x} : Set X) → R x y
  /-- A common specialisation can serve as the value of the joined path. -/
  inter : ∀ {x y}, R x y → (closure {x} ∩ closure {y}).Nonempty
  /-- Sections with the first argument fixed are closed. -/
  closed_left : ∀ x, IsClosed {y | R x y}
  /-- Sections with the second argument fixed are closed. -/
  closed_right : ∀ y, IsClosed {x | R x y}
  /-- The set of related parameter pairs is closed. -/
  closed_paths : ∀ {f g : I → X}, Continuous f → Continuous g →
    IsClosed {p : I × I | R (f p.1) (g p.2)}

/-- It suffices that contact holds at limits of comparable pairs of path values.
The contact relation itself need only be closed in each argument separately. -/
structure IsSplicingContact (R : X → X → Prop) : Prop where
  /-- Equal values have contact. -/
  of_eq : ∀ {x y}, x = y → R x y
  /-- Contact supplies a common specialisation for insertion at the splice. -/
  inter : ∀ {x y}, R x y → (closure {x} ∩ closure {y}).Nonempty
  /-- Sections with the first argument fixed are closed. -/
  closed_left : ∀ x, IsClosed {y | R x y}
  /-- Sections with the second argument fixed are closed. -/
  closed_right : ∀ y, IsClosed {x | R x y}
  /-- Limits of comparable pairs along paths have contact. -/
  closure_paths : ∀ {f g : I → X}, Continuous f → Continuous g →
    closure {p : I × I | f p.1 ∈ closure {g p.2} ∨ g p.2 ∈ closure {f p.1}} ⊆
      {p | R (f p.1) (g p.2)}

variable {Contact : X → X → Prop} (hR : IsSplicingContact Contact)

include hR in
/-- Splice when neither outer endpoint has contact with the opposite path. -/
private theorem exists_injective_path_splice
    {x w w' : X} (α : Path x w) (hα : Function.Injective α)
    (β : Path w w') (hβ : Function.Injective β)
    (hstart : ∀ s : I, ¬Contact x (β s))
    (hend : ∀ t : I, ¬Contact (α t) w') :
    ∃ γ : Path x w', Function.Injective γ := by
  classical
  let F := closure {q : I × I | α q.1 ∈ closure {β q.2} ∨ β q.2 ∈ closure {α q.1}}
  have hF_closed : IsClosed F := isClosed_closure
  have hcontact {t s : I} (h : (t, s) ∈ F) : Contact (α t) (β s) :=
    hR.closure_paths α.continuous β.continuous h
  have hF_compact : IsCompact F := hF_closed.isCompact
  have h10 : ((1 : I), (0 : I)) ∈ F := subset_closure (Or.inl (subset_closure (by simp)))
  let S₁ : Set I := Prod.fst '' F
  have hS₁_ne : S₁.Nonempty := ⟨1, ((1 : I), (0 : I)), h10, rfl⟩
  have hS₁_compact : IsCompact S₁ := hF_compact.image continuous_fst
  obtain ⟨t₀, ht₀_mem, ht₀_min⟩ := hS₁_compact.exists_isMinOn hS₁_ne continuousOn_id
  have ht₀_pos : (0 : ℝ) < t₀.val := by
    by_contra hle
    have ht₀_zero : t₀ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₀.property.1)
    obtain ⟨⟨t', s'⟩, hts'F, ht'eq⟩ := ht₀_mem
    have : t' = 0 := ht'eq.trans ht₀_zero
    subst this
    exact hstart s' (by simpa only [Path.source] using hcontact hts'F)
  let S₂ : Set I := {s : I | (t₀, s) ∈ F}
  have hS₂_ne : S₂.Nonempty := by
    obtain ⟨⟨t', s'⟩, hts'F, ht'eq⟩ := ht₀_mem
    dsimp only at ht'eq
    subst ht'eq
    exact ⟨s', hts'F⟩
  have hS₂_closed : IsClosed S₂ :=
    hF_closed.preimage (continuous_const.prodMk continuous_id)
  obtain ⟨s₀, hs₀_mem, hs₀_max⟩ := hS₂_closed.isCompact.exists_isMaxOn hS₂_ne continuousOn_id
  have hs₀_lt : s₀.val < 1 := by
    by_contra hge
    have hs₀_one : s₀ = 1 := Subtype.ext (le_antisymm s₀.property.2 (not_lt.mp hge))
    exact hend t₀ (by simpa only [hs₀_one, Path.target] using hcontact hs₀_mem)
  obtain ⟨z, hzα, hzβ⟩ := hR.inter (hcontact hs₀_mem)
  have h_left_mem : ∀ u : I, u.val < 1 / 2 → 2 * u.val * t₀.val ∈ Icc (0 : ℝ) 1 := by
    intro u hu
    constructor
    · nlinarith [u.property.1, t₀.property.1]
    · nlinarith [u.property.2, t₀.property.2]
  have h_right_mem :
      ∀ u : I, 1 / 2 < u.val → s₀.val + (2 * u.val - 1) * (1 - s₀.val) ∈ Icc (0 : ℝ) 1 := by
    intro u hu
    constructor
    · nlinarith [s₀.property.1, s₀.property.2]
    · nlinarith [u.property.2, s₀.property.2]
  let g : I → X := fun u ↦
    if h1 : u.val < 1 / 2 then α ⟨2 * u.val * t₀.val, h_left_mem u h1⟩
    else if h2 : 1 / 2 < u.val then β ⟨s₀.val + (2 * u.val - 1) * (1 - s₀.val), h_right_mem u h2⟩
    else z
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro u
    by_cases h1 : u.val < 1 / 2
    · have hopen : IsOpen {v : I | v.val < 1 / 2} := isOpen_Iio.preimage continuous_subtypeVal
      have hcont_left : Continuous (fun v : I ↦
          α (Set.projIcc (0 : ℝ) 1 zero_le_one (2 * v.val * t₀.val))) :=
        α.continuous.comp (continuous_projIcc.comp
          ((continuous_const.mul continuous_subtypeVal).mul continuous_const))
      refine hcont_left.continuousAt.congr ?_
      filter_upwards [hopen.mem_nhds h1] with v hv
      simp only [g, dite_eq_left hv]
      congr 1
      exact Set.projIcc_of_mem zero_le_one (h_left_mem v hv)
    · by_cases h2 : 1 / 2 < u.val
      · have hopen : IsOpen {v : I | 1 / 2 < v.val} := isOpen_Ioi.preimage continuous_subtypeVal
        have hcont_right : Continuous (fun v : I ↦
            β (Set.projIcc (0 : ℝ) 1 zero_le_one (s₀.val + (2 * v.val - 1) * (1 - s₀.val)))) :=
          β.continuous.comp (continuous_projIcc.comp
            (continuous_const.add (((continuous_const.mul continuous_subtypeVal).sub
              continuous_const).mul continuous_const)))
        refine hcont_right.continuousAt.congr ?_
        filter_upwards [hopen.mem_nhds h2] with v hv
        have hnot1 : ¬v.val < 1 / 2 := not_lt.mpr hv.le
        simp only [g, dite_eq_right hnot1, dite_eq_left hv]
        congr 1
        exact Set.projIcc_of_mem zero_le_one (h_right_mem v hv)
      · have hu_eq : u.val = 1 / 2 := le_antisymm (not_lt.mp h2) (not_lt.mp h1)
        have hgu : g u = z := by
          dsimp only [g]
          rw [dite_eq_right h1, dite_eq_right h2]
        rw [ContinuousAt, hgu, nhds_basis_opens z |>.tendsto_right_iff]
        intro W ⟨hzW, hWo⟩
        have hαt₀ : α t₀ ∈ W := by
          obtain ⟨w₁, hw₁W, hw₁⟩ := mem_closure_iff.mp hzα W hWo hzW
          rwa [mem_singleton_iff.mp hw₁] at hw₁W
        have hβs₀ : β s₀ ∈ W := by
          obtain ⟨w₁, hw₁W, hw₁⟩ := mem_closure_iff.mp hzβ W hWo hzW
          rwa [mem_singleton_iff.mp hw₁] at hw₁W
        obtain ⟨δ₁, hδ₁, hball₁⟩ := Metric.isOpen_iff.mp (hWo.preimage α.continuous) t₀ hαt₀
        obtain ⟨δ₂, hδ₂, hball₂⟩ := Metric.isOpen_iff.mp (hWo.preimage β.continuous) s₀ hβs₀
        let ε : ℝ := min (δ₁ / 2) (δ₂ / 2)
        have hε : 0 < ε := lt_min (half_pos hδ₁) (half_pos hδ₂)
        filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        have hdist : |v.val - 1 / 2| < ε := by
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hu_eq] at hv
          exact hv
        by_cases hv1 : v.val < 1 / 2
        · simp only [g, dite_eq_left hv1]
          apply hball₁
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
          have h1' : |2 * v.val * t₀.val - t₀.val| = 2 * |v.val - 1 / 2| * t₀.val := by
            have : 2 * v.val * t₀.val - t₀.val = 2 * (v.val - 1 / 2) * t₀.val := by ring
            rw [this, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2),
              abs_of_pos ht₀_pos]
          rw [h1']
          have hlt : |v.val - 1 / 2| < δ₁ / 2 := lt_of_lt_of_le hdist (min_le_left _ _)
          nlinarith [t₀.property.2, abs_nonneg (v.val - 1 / 2)]
        · by_cases hv2 : 1 / 2 < v.val
          · simp only [g, dite_eq_right hv1, dite_eq_left hv2]
            apply hball₂
            rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
            have h2' : |s₀.val + (2 * v.val - 1) * (1 - s₀.val) - s₀.val| =
                2 * |v.val - 1 / 2| * (1 - s₀.val) := by
              have : s₀.val + (2 * v.val - 1) * (1 - s₀.val) - s₀.val =
                  2 * (v.val - 1 / 2) * (1 - s₀.val) := by ring
              rw [this, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2),
                abs_of_pos (sub_pos.mpr hs₀_lt)]
            rw [h2']
            have hlt : |v.val - 1 / 2| < δ₂ / 2 := lt_of_lt_of_le hdist (min_le_right _ _)
            nlinarith [s₀.property.1, abs_nonneg (v.val - 1 / 2)]
          · simp only [g, dite_eq_right hv1, dite_eq_right hv2]
            exact hzW
  have hg_inj : Function.Injective g := by
    intro u₁ u₂ heq
    by_cases h1 : u₁.val < 1 / 2 <;> by_cases h2 : u₂.val < 1 / 2
    · simp only [g, dite_eq_left h1, dite_eq_left h2] at heq
      have harg := congrArg Subtype.val (hα heq)
      exact Subtype.ext (by nlinarith [ht₀_pos])
    · by_cases h2' : 1 / 2 < u₂.val
      · simp only [g, dite_eq_left h1, dite_eq_right h2, dite_eq_left h2'] at heq
        let t₁ : I := ⟨2 * u₁.val * t₀.val, h_left_mem u₁ h1⟩
        let s₂ : I := ⟨s₀.val + (2 * u₂.val - 1) * (1 - s₀.val), h_right_mem u₂ h2'⟩
        have hmem : (t₁, s₂) ∈ F :=
          subset_closure (Or.inl (subset_closure heq))
        have hmin := ht₀_min ⟨(t₁, s₂), hmem, rfl⟩
        have hlt : t₁.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
      · simp only [g, dite_eq_left h1, dite_eq_right h2, dite_eq_right h2'] at heq
        let t₁ : I := ⟨2 * u₁.val * t₀.val, h_left_mem u₁ h1⟩
        have hmem : (t₁, s₀) ∈ F :=
          subset_closure (Or.inl (show α t₁ ∈ closure {β s₀} from heq.symm ▸ hzβ))
        have hmin := ht₀_min ⟨(t₁, s₀), hmem, rfl⟩
        have hlt : t₁.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
    · by_cases h1' : 1 / 2 < u₁.val
      · simp only [g, dite_eq_right h1, dite_eq_left h1', dite_eq_left h2] at heq
        let t₂ : I := ⟨2 * u₂.val * t₀.val, h_left_mem u₂ h2⟩
        let s₁ : I := ⟨s₀.val + (2 * u₁.val - 1) * (1 - s₀.val), h_right_mem u₁ h1'⟩
        have hmem : (t₂, s₁) ∈ F :=
          subset_closure (Or.inl (subset_closure heq.symm))
        have hmin := ht₀_min ⟨(t₂, s₁), hmem, rfl⟩
        have hlt : t₂.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
      · simp only [g, dite_eq_right h1, dite_eq_right h1', dite_eq_left h2] at heq
        let t₂ : I := ⟨2 * u₂.val * t₀.val, h_left_mem u₂ h2⟩
        have hmem : (t₂, s₀) ∈ F :=
          subset_closure (Or.inl (show α t₂ ∈ closure {β s₀} from heq ▸ hzβ))
        have hmin := ht₀_min ⟨(t₂, s₀), hmem, rfl⟩
        have hlt : t₂.val < t₀.val := by nlinarith [ht₀_pos]
        exact absurd (lt_of_lt_of_le hlt hmin) (lt_irrefl _)
    · by_cases h1' : 1 / 2 < u₁.val <;> by_cases h2' : 1 / 2 < u₂.val
      · simp only [g, dite_eq_right h1, dite_eq_left h1', dite_eq_right h2, dite_eq_left h2'] at heq
        have harg := congrArg Subtype.val (hβ heq)
        exact Subtype.ext (by nlinarith [hs₀_lt])
      · simp only [g, dite_eq_right h1, dite_eq_left h1', dite_eq_right h2,
          dite_eq_right h2'] at heq
        let s₁ : I := ⟨s₀.val + (2 * u₁.val - 1) * (1 - s₀.val), h_right_mem u₁ h1'⟩
        have hmem : s₁ ∈ S₂ :=
          subset_closure (Or.inr (show β s₁ ∈ closure {α t₀} from heq.symm ▸ hzα))
        have hmax := hs₀_max hmem
        have hgt : s₀.val < s₁.val := by nlinarith [hs₀_lt]
        exact absurd (lt_of_lt_of_le hgt hmax) (lt_irrefl _)
      · simp only [g, dite_eq_right h1, dite_eq_right h1', dite_eq_right h2,
          dite_eq_left h2'] at heq
        let s₂ : I := ⟨s₀.val + (2 * u₂.val - 1) * (1 - s₀.val), h_right_mem u₂ h2'⟩
        have hmem : s₂ ∈ S₂ :=
          subset_closure (Or.inr (show β s₂ ∈ closure {α t₀} from heq ▸ hzα))
        have hmax := hs₀_max hmem
        have hgt : s₀.val < s₂.val := by nlinarith [hs₀_lt]
        exact absurd (lt_of_lt_of_le hgt hmax) (lt_irrefl _)
      · have hu₁ : u₁.val = 1 / 2 := le_antisymm (not_lt.mp h1') (not_lt.mp h1)
        have hu₂ : u₂.val = 1 / 2 := le_antisymm (not_lt.mp h2') (not_lt.mp h2)
        exact Subtype.ext (hu₁.trans hu₂.symm)
  refine ⟨⟨⟨g, hg_cont⟩, ?_, ?_⟩, hg_inj⟩
  · have h0 : (0 : I).val < 1 / 2 := by norm_num
    simp only [g, dite_eq_left h0]
    convert α.source using 2
    exact Subtype.ext (by simp only [Icc.coe_zero, mul_zero, zero_mul])
  · have h1n : ¬(1 : I).val < 1 / 2 := by norm_num
    have h1p : 1 / 2 < (1 : I).val := by norm_num
    simp only [g, dite_eq_right h1n, dite_eq_left h1p]
    convert β.target using 2
    exact Subtype.ext (by simp only [Icc.coe_one, mul_one]; ring)

include hR in
/-- A contact admits a common specialisation, around which we can reroute a path. -/
private theorem arcRel_trans [LocallyInjectivelyPathConnectedSpace X] {x w w' : X}
    (hxw : ArcRel x w) (hww' : ArcRel w w') : ArcRel x w' := by
  by_cases hxw' : x = w'
  · exact Or.inl hxw'
  rcases hxw with rfl | ⟨α, hα⟩
  · exact hww'
  rcases hww' with rfl | ⟨β, hβ⟩
  · exact Or.inr ⟨α, hα⟩
  by_cases hcl : (closure ({x} : Set X) ∩ closure ({w'} : Set X)).Nonempty
  · exact arcRel_of_closure_inter_nonempty hcl
  let U := {z : X | Contact z w'}ᶜ
  let V := {z : X | Contact x z}ᶜ
  have hU : IsOpen U := (hR.closed_right w').isOpen_compl
  have hV : IsOpen V := (hR.closed_left x).isOpen_compl
  let S₀ : Set I := {s : I | Contact x (β s)}
  have hS₀_closed : IsClosed S₀ := (hR.closed_left x).preimage β.continuous
  by_cases hS₀_ne : S₀.Nonempty
  · obtain ⟨s₀, hs₀_mem, hs₀_max⟩ := hS₀_closed.isCompact.exists_isMaxOn hS₀_ne continuousOn_id
    have hs₀_lt : s₀.val < 1 := by
      by_contra hge
      have hs₀_one : s₀ = 1 := Subtype.ext (le_antisymm s₀.property.2 (not_lt.mp hge))
      apply hcl ∘ hR.inter
      simpa only [hs₀_one, mem_ofPred_eq, Path.target, S₀] using hs₀_mem
    obtain ⟨z₀, hz₀x, hz₀β⟩ := hR.inter (x := x) (y := β s₀) hs₀_mem
    have hz₀_in : z₀ ∈ U := by
      intro hz₀
      obtain ⟨z, hz, hz'⟩ := hR.inter (x := z₀) (y := w') hz₀
      exact hcl ⟨z, closure_minimal (singleton_subset_iff.mpr hz₀x) isClosed_closure hz, hz'⟩
    obtain ⟨V₀, hV₀o, hz₀V₀, hV₀sub, hV₀arc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z₀ U hU hz₀_in
    have hxV₀ : x ∈ V₀ := by
      obtain ⟨u, huV₀, hux⟩ := mem_closure_iff.mp hz₀x V₀ hV₀o hz₀V₀
      rwa [mem_singleton_iff.mp hux] at huV₀
    have hβs₀V₀ : β s₀ ∈ V₀ := by
      obtain ⟨u, huV₀, huβ⟩ := mem_closure_iff.mp hz₀β V₀ hV₀o hz₀V₀
      rwa [mem_singleton_iff.mp huβ] at huV₀
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hV₀o.preimage β.continuous) s₀ hβs₀V₀
    let s₂_val : ℝ := min ((s₀.val + 1) / 2) (s₀.val + δ / 2)
    have hs₂_gt : s₀.val < s₂_val := lt_min (by linarith) (by linarith)
    have hs₂_lt : s₂_val < 1 := lt_of_le_of_lt (min_le_left _ _) (by linarith)
    let s₂ : I := ⟨s₂_val, ⟨le_trans s₀.property.1 hs₂_gt.le, hs₂_lt.le⟩⟩
    have hβs₂V₀ : β s₂ ∈ V₀ := by
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have hle : s₂_val - s₀.val ≤ δ / 2 := by
        have := min_le_right ((s₀.val + 1) / 2) (s₀.val + δ / 2)
        linarith
      rw [abs_of_pos (sub_pos.mpr hs₂_gt)]
      linarith
    have hx_ne_βs₂ : x ≠ β s₂ := by
      intro heq
      have hmem : s₂ ∈ S₀ := hR.of_eq heq
      exact absurd (lt_of_lt_of_le hs₂_gt (hs₀_max hmem)) (lt_irrefl _)
    obtain ⟨η_sub, hη_inj⟩ := hV₀arc.exists_injective_path ⟨x, hxV₀⟩ ⟨β s₂, hβs₂V₀⟩
      (fun h ↦ hx_ne_βs₂ (congrArg Subtype.val h))
    let η : Path x (β s₂) := η_sub.map continuous_subtypeVal
    have hη : Function.Injective η := Subtype.val_injective.comp hη_inj
    have hβ_tail_mem : ∀ u : I, s₂.val + u.val * (1 - s₂.val) ∈ Icc (0 : ℝ) 1 := fun u ↦
      ⟨by nlinarith [s₂.property.1, u.property.1, hs₂_lt],
       by nlinarith [u.property.2, hs₂_lt]⟩
    let β_tail : Path (β s₂) w' :=
      { toFun := fun u ↦ β ⟨s₂.val + u.val * (1 - s₂.val), hβ_tail_mem u⟩
        continuous_toFun := β.continuous.comp
          ((continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
        source' := by convert rfl using 2; exact Subtype.ext (by simp)
        target' := by convert β.target using 2; exact Subtype.ext (by simp) }
    have hβ_tail : Function.Injective β_tail := fun u₁ u₂ heq ↦ by
      have harg := congrArg Subtype.val (hβ heq)
      exact Subtype.ext (by nlinarith [hs₂_lt])
    have hstart : ∀ u : I, ¬Contact x (β_tail u) := by
      intro u hne
      let s' : I := ⟨s₂.val + u.val * (1 - s₂.val), hβ_tail_mem u⟩
      have hmem : s' ∈ S₀ := hne
      have hgt : s₀.val < s'.val := by nlinarith [hs₂_gt, u.property.1, hs₂_lt]
      exact absurd (lt_of_lt_of_le hgt (hs₀_max hmem)) (lt_irrefl _)
    have hend : ∀ t : I, ¬Contact (η t) w' :=
      fun t ↦ hV₀sub (η_sub t).property
    exact Or.inr (exists_injective_path_splice hR η hη β_tail hβ_tail hstart hend)
  · have hstart₀ : ∀ s : I, ¬Contact x (β s) :=
      fun s hs ↦ hS₀_ne ⟨s, hs⟩
    let T₁ : Set I := {t : I | Contact (α t) w'}
    have hT₁_closed : IsClosed T₁ := (hR.closed_right w').preimage α.continuous
    by_cases hT₁_ne : T₁.Nonempty
    · obtain ⟨t₁, ht₁_mem, ht₁_min⟩ := hT₁_closed.isCompact.exists_isMinOn hT₁_ne continuousOn_id
      have ht₁_pos : (0 : ℝ) < t₁.val := by
        by_contra hle
        have ht₁_zero : t₁ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₁.property.1)
        apply hcl ∘ hR.inter
        simpa only [ht₁_zero, mem_ofPred_eq, Path.source, T₁] using ht₁_mem
      obtain ⟨z₁, hz₁α, hz₁w'⟩ := hR.inter (x := α t₁) (y := w') ht₁_mem
      have hz₁_in : z₁ ∈ V := by
        intro hz₁
        obtain ⟨z, hz, hz'⟩ := hR.inter (x := x) (y := z₁) hz₁
        exact hcl ⟨z, hz, closure_minimal (singleton_subset_iff.mpr hz₁w') isClosed_closure hz'⟩
      obtain ⟨V₁, hV₁o, hz₁V₁, hV₁sub, hV₁arc⟩ :=
        LocallyInjectivelyPathConnectedSpace.exists_open z₁ V hV hz₁_in
      have hw'V₁ : w' ∈ V₁ := by
        obtain ⟨u, huV₁, huw'⟩ := mem_closure_iff.mp hz₁w' V₁ hV₁o hz₁V₁
        rwa [mem_singleton_iff.mp huw'] at huV₁
      have hαt₁V₁ : α t₁ ∈ V₁ := by
        obtain ⟨u, huV₁, huα⟩ := mem_closure_iff.mp hz₁α V₁ hV₁o hz₁V₁
        rwa [mem_singleton_iff.mp huα] at huV₁
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hV₁o.preimage α.continuous) t₁ hαt₁V₁
      let t₂_val : ℝ := max (t₁.val / 2) (t₁.val - δ / 2)
      have ht₂_pos : 0 < t₂_val := lt_of_lt_of_le (half_pos ht₁_pos) (le_max_left _ _)
      have ht₂_lt : t₂_val < t₁.val := max_lt (by linarith) (by linarith)
      let t₂ : I := ⟨t₂_val, ⟨ht₂_pos.le, le_trans ht₂_lt.le t₁.property.2⟩⟩
      have hαt₂V₁ : α t₂ ∈ V₁ := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have hle : t₁.val - t₂_val ≤ δ / 2 := by
          have := le_max_right (t₁.val / 2) (t₁.val - δ / 2)
          linarith
        rw [abs_sub_comm, abs_of_pos (sub_pos.mpr ht₂_lt)]
        linarith
      have hαt₂_ne_w' : α t₂ ≠ w' := by
        intro heq
        have hmem : t₂ ∈ T₁ := hR.of_eq heq
        exact absurd (lt_of_lt_of_le ht₂_lt (ht₁_min hmem)) (lt_irrefl _)
      obtain ⟨β₁_sub, hβ₁_inj⟩ := hV₁arc.exists_injective_path ⟨α t₂, hαt₂V₁⟩ ⟨w', hw'V₁⟩
        (fun h ↦ hαt₂_ne_w' (congrArg Subtype.val h))
      let β₁ : Path (α t₂) w' := β₁_sub.map continuous_subtypeVal
      have hβ₁ : Function.Injective β₁ := Subtype.val_injective.comp hβ₁_inj
      have hα_init_mem : ∀ u : I, u.val * t₂.val ∈ Icc (0 : ℝ) 1 := fun u ↦
        ⟨by nlinarith [u.property.1, ht₂_pos],
         by nlinarith [u.property.2, t₂.property.2]⟩
      let α_init : Path x (α t₂) :=
        { toFun := fun u ↦ α ⟨u.val * t₂.val, hα_init_mem u⟩
          continuous_toFun := α.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by convert α.source using 2; exact Subtype.ext (by simp)
          target' := by convert rfl using 2; exact Subtype.ext (by simp) }
      have hα_init : Function.Injective α_init := fun u₁ u₂ heq ↦ by
        have harg := congrArg Subtype.val (hα heq)
        exact Subtype.ext (by nlinarith [ht₂_pos])
      have hstart : ∀ s : I, ¬Contact x (β₁ s) :=
        fun s ↦ hV₁sub (β₁_sub s).property
      have hend : ∀ u : I, ¬Contact (α_init u) w' := by
        intro u hne
        let t' : I := ⟨u.val * t₂.val, hα_init_mem u⟩
        have hmem : t' ∈ T₁ := hne
        have hlt : t'.val < t₁.val := by nlinarith [u.property.2, ht₂_lt, ht₂_pos]
        exact absurd (lt_of_lt_of_le hlt (ht₁_min hmem)) (lt_irrefl _)
      exact Or.inr (exists_injective_path_splice hR α_init hα_init β₁ hβ₁ hstart hend)
    · have hend₀ : ∀ t : I, ¬Contact (α t) w' :=
        fun t ht ↦ hT₁_ne ⟨t, ht⟩
      exact Or.inr (exists_injective_path_splice hR α hα β hβ hstart₀ hend₀)

include hR in
/-- A relation allowing splicing gives transitivity, and connectedness then
gives a single class of points joined by injective paths. -/
theorem IsSplicingContact.injectivelyPathConnected
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let C : Set X := {z : X | ArcRel x z}
  have hC_open : IsOpen C := by
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨V, hV, hzV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
    refine ⟨V, fun w hw ↦ ?_, hV, hzV⟩
    by_cases hzw : z = w
    · exact hzw ▸ hz
    · obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨z, hzV⟩ ⟨w, hw⟩
        (fun h ↦ hzw (congrArg Subtype.val h))
      exact arcRel_trans hR hz
        (Or.inr ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩)
  have hCc_open : IsOpen Cᶜ := by
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨V, hV, hzV, -, hArc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open z univ isOpen_univ trivial
    refine ⟨V, fun w hw hxw ↦ hz ?_, hV, hzV⟩
    by_cases hzw : z = w
    · exact hzw ▸ hxw
    · obtain ⟨p, hp⟩ := hArc.exists_injective_path ⟨w, hw⟩ ⟨z, hzV⟩
        (fun h ↦ hzw (congrArg Subtype.val h).symm)
      exact arcRel_trans hR hxw
        (Or.inr ⟨p.map continuous_subtypeVal, Subtype.val_injective.comp hp⟩)
  have hC_clopen : IsClopen C := ⟨isOpen_compl_iff.mp hCc_open, hC_open⟩
  have hC_univ : C = univ := hC_clopen.eq_univ ⟨x, arcRel_refl x⟩
  have hyC : y ∈ C := hC_univ.symm ▸ mem_univ y
  exact hyC.resolve_left hxy

/-- A splicing relation closed along pairs of paths gives the contact
condition and hence global injective path connectedness. -/
theorem IsSplicingRelation.injectivelyPathConnected (hR : IsSplicingRelation Contact)
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine IsSplicingContact.injectivelyPathConnected (Contact := Contact)
    ⟨fun h ↦ hR.of_left (subset_closure h), hR.inter, hR.closed_left, hR.closed_right, ?_⟩
  intro f g hf hg
  exact closure_minimal (fun _ h ↦ Or.elim h hR.of_left hR.of_right) (hR.closed_paths hf hg)

/-- Local injective path connectedness globalises if every pair in the closure
of the diagonal has a common specialisation. -/
theorem injectivelyPathConnectedSpace_of_closure_diagonal
    (h : ∀ {x y : X}, (x, y) ∈ closure (diagonal X) → (closure {x} ∩ closure {y}).Nonempty)
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  have hc := isClosed_closure (s := diagonal X)
  refine IsSplicingRelation.injectivelyPathConnected
    (Contact := fun x y ↦ (x, y) ∈ closure (diagonal X)) ⟨?_, ?_, h, ?_, ?_, ?_⟩
  · intro x y hy
    exact closure_mono (singleton_subset_iff.mpr (show (y, y) ∈ diagonal X from rfl))
      (specializes_iff_mem_closure.mp ((specializes_iff_mem_closure.mpr hy).prod
        (specializes_refl y)))
  · intro x y hx
    exact closure_mono (singleton_subset_iff.mpr (show (x, x) ∈ diagonal X from rfl))
      (specializes_iff_mem_closure.mp ((specializes_refl x).prod
        (specializes_iff_mem_closure.mpr hx)))
  · exact fun x ↦ hc.preimage ((continuous_const (y := x)).prodMk continuous_id)
  · exact fun y ↦ hc.preimage (continuous_id.prodMk (continuous_const (y := y)))
  · exact fun hf hg ↦ hc.preimage ((hf.comp continuous_fst).prodMk (hg.comp continuous_snd))

/-- A closed relation of intersecting point closures contains the closure of the diagonal. -/
theorem injectivelyPathConnectedSpace_of_isClosed_closureInter
    (hc : IsClosed {q : X × X | (closure {q.1} ∩ closure {q.2}).Nonempty})
    [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X := by
  apply injectivelyPathConnectedSpace_of_closure_diagonal
  intro x y h
  refine closure_minimal ?_ hc h
  rintro ⟨a, b⟩ (he : a = b)
  subst b
  exact ⟨a, subset_closure rfl, subset_closure rfl⟩

/-- Every normal, connected, locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_normal_preconnected_locally
    [NormalSpace X] [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace X :=
  injectivelyPathConnectedSpace_of_isClosed_closureInter isClosed_closureInter_of_normal

end TopologyByExample

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.SimplifiedArensArcs
section _Consolidated_015

/-!
# Arc-connected neighbourhoods in the simplified Arens square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SimplifiedArensSquare

/-- Basic neighbourhoods in the simplified Arens square are arc connected. -/
theorem injectivelyPathConnectedSpace_basic (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) :
    InjectivelyPathConnectedSpace (basic z ε) := by
  let S := toPlane '' basic z ε
  have hS : S ⊆ simplifiedArensSet := by rintro _ ⟨p, -, rfl⟩; exact p.property
  have hi : InjOn ofPlane S := fun a ha b hb he ↦ by
    simpa only [toPlane_ofPlane (hS ha), toPlane_ofPlane (hS hb)] using congrArg toPlane he
  have he : ofPlane '' S = basic z ε := by
    rw [image_image]
    simp only [ofPlane_toPlane, image_id']
  rw [← he]
  exact injectivelyPathConnectedSpace_image_of_continuousOn (continuousOn_ofPlane.mono hS) hi
    (injectivelyPathConnectedSpace_of_starConvex (starConvex_basic z hε))

/-- The simplified Arens square is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    SimplifiedArensSquare := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds z).mem_iff.mp (hU.mem_nhds hz)
  exact ⟨_, isOpen_basic z hε, mem_basic_self z hε, hsub, injectivelyPathConnectedSpace_basic z hε⟩

end TopologyByExample.SimplifiedArensSquare

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.TangentDiscArcs
section _Consolidated_016

/-!
# Local arcs in the tangent disc topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An arc-connected subset stays arc connected when a point is adjoined that can be
joined to it by an arc in the enlarged subspace. -/
theorem injectivelyPathConnectedSpace_insert_of_arcJoined {X : Type*} [TopologicalSpace X]
    [T2Space X]
    {D : Set X} (hD : InjectivelyPathConnectedSpace D) {x z : X} (hz : z ∈ D)
    (h : ArcJoined (⟨x, mem_insert x D⟩ : (insert x D : Set X)) ⟨z, mem_insert_of_mem _ hz⟩) :
    InjectivelyPathConnectedSpace (insert x D : Set X) := by
  let c : (insert x D : Set X) := ⟨z, mem_insert_of_mem _ hz⟩
  have hub (y : (insert x D : Set X)) : ArcJoined y c := by
    rcases y.property with hy | hy
    · exact (Subtype.ext hy : y = ⟨x, mem_insert _ _⟩) ▸ h
    · have hA : ArcJoined (⟨y.val, hy⟩ : D) ⟨z, hz⟩ := hD.exists_injective_path _ _
      exact hA.map (f := Set.inclusion (subset_insert x D)) (by fun_prop)
        (Set.inclusion_injective _)
  exact ⟨fun y w ↦ (hub y).trans (hub w).symm⟩

namespace Niemytzki

/-- Each open tangent disc is arc connected. -/
theorem injectivelyPathConnectedSpace_disc (x : ℝ) {r : ℝ}
    (hr : 0 < r) : InjectivelyPathConnectedSpace (disc x r) := by
  have he : disc x r = ofPlane '' planeDisc x r := by
    ext p
    refine ⟨fun hp ↦ ⟨p.toPlane, hp, ofPlane_toPlane p⟩, ?_⟩
    rintro ⟨q, hq, rfl⟩
    exact (ofPlane_mem_disc_iff (pos_of_mem_planeDisc hq hr.le).le).mpr hq
  rw [he]
  have hp (q) (hq : q ∈ planeDisc x r) := pos_of_mem_planeDisc hq hr.le
  apply injectivelyPathConnectedSpace_image_of_continuousOn (continuousOn_ofPlane hp)
  · intro z hz w hw h
    simpa only [toPlane_ofPlane (hp _ hz).le, toPlane_ofPlane (hp _ hw).le] using congrArg toPlane h
  · exact injectivelyPathConnectedSpace_of_starConvex (starConvex_planeDisc x r)

/-- Adding the point of tangency to a disc preserves its arc connectedness. -/
theorem injectivelyPathConnectedSpace_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (disc x r) : Set Niemytzki) := by
  let S : Set Niemytzki := insert (axisPt x) (disc x r)
  have hc : ofPlane (x, r) ∈ disc x r := ofPlane_mem_disc hr (by linarith)
  apply injectivelyPathConnectedSpace_insert_of_arcJoined
      (injectivelyPathConnectedSpace_disc x hr) hc
  let f (t : unitInterval) := ofPlane (x, r * t)
  have hm (t : unitInterval) : f t ∈ S := by
    rcases t.property.1.eq_or_lt with ht | ht
    · left
      simp only [f, ← ht, mul_zero, axisPt]
    · right
      exact ofPlane_mem_disc (mul_pos hr ht) (by nlinarith [t.property.2])
  have hf : Continuous f := (continuous_ofPlane_vertical x).comp (by fun_prop)
  let γ : Path (⟨axisPt x, mem_insert _ _⟩ : S) ⟨ofPlane (x, r), mem_insert_of_mem _ hc⟩ :=
    { toFun := fun t ↦ ⟨f t, hm t⟩
      continuous_toFun := hf.subtype_mk _
      source' := Subtype.ext (by simp only [Icc.coe_zero, mul_zero, axisPt, f])
      target' := Subtype.ext (by simp only [Icc.coe_one, mul_one, f]) }
  intro _
  refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
  have he := congrArg (fun w : S ↦ w.val.toPlane.2) h
  change (ofPlane (x, r * (s : ℝ))).toPlane.2 = (ofPlane (x, r * (t : ℝ))).toPlane.2 at he
  rw [toPlane_ofPlane (mul_nonneg hr.le s.property.1),
    toPlane_ofPlane (mul_nonneg hr.le t.property.1)] at he
  exact mul_left_cancel₀ hr.ne' he

/-- The Niemytzki plane is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Niemytzki := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_disc x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_disc x hr⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end Niemytzki

namespace RationalTangentDisc

/-- The open upper half-plane together with the rational points of the axis is open
in the Niemytzki plane. -/
theorem isOpen_carrier : IsOpen carrier := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨q, rfl⟩ := exists_rat_of_mem_carrier hp h
    exact Filter.mem_of_superset ((Niemytzki.hasBasis_nhds_axisPt q).mem_of_mem one_pos)
      (insert_disc_subset_carrier q 1)
  · exact Filter.mem_of_superset (Niemytzki.isOpen_compl_axis.mem_nhds h)
      fun z hz ↦ mem_carrier_of_pos (z.snd_nonneg.lt_of_ne (Ne.symm hz))

/-- The rational tangent disc space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RationalTangentDisc := by
  let := Niemytzki.locallyInjectivelyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_open isOpen_carrier

end RationalTangentDisc

end TopologyByExample

end
end _Consolidated_016
