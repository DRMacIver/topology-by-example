/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.TinyBundle016
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# The compact-open homeomorphism group of the high-dimensional dispersion Polish space

TBE-OP-5984: for the Polish space obtained from `Y × Z` by collapsing `T × Z` to a point with the
shortcut metric, where `Z` is the Rubin–Schori–Walsh–Pol space, the compact-open topology does not
make the homeomorphism group a topological group.

The distance from `(y, z)` to `T × Z` in the maximum metric is the distance from `y` to `T`
(`HighDimDispersionCompactOpen.infDist_fst_preimage`), so `id × g` preserves the distance to the
collapsed set for every homeomorphism `g` of `Z`. A homeomorphism of a metric space preserving the
distance to a closed set descends to a homeomorphism of the collapse
(`HighDimDispersionCompactOpen.collapseHomeo`). This lifts homeomorphisms of `Z`
(`HighDimDispersionCompactOpen.lift`) by a group homomorphism which is continuous for the
compact-open topologies: a compact set of the collapse is, at distance at least `ε` from the
collapsed point, the image of a compact set of `Y × Z`, and lifts preserve the balls about the
collapsed point. A copy `z ↦ [(b, z)]` of `Z` with `b ∉ T` commutes with the lifts, so the lift is
a topology inducing map (`HighDimDispersionCompactOpen.compactOpenHomeoGroup_of_lift`), and a
compact-open topological homeomorphism group on the collapse would give one on `Z`, which has
none (`rswSpace_not_compactOpenHomeoGroup`). Short arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.HighDimDispersionCompactOpen

/-! ### Transfer along an inducing lift -/

/-- If homeomorphisms of `Z` lift to `W` by a continuous homomorphism commuting with an inducing
map `e : Z → W`, a compact-open topological homeomorphism group on `W` gives one on `Z`. -/
theorem compactOpenHomeoGroup_of_lift {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W]
    (L : (Z ≃ₜ Z) → (W ≃ₜ W)) (hLt : ∀ f g, L (f.trans g) = (L f).trans (L g))
    (hLs : ∀ f, L f.symm = (L f).symm) (e : C(Z, W)) (he : IsInducing e)
    (hcomm : ∀ g z, L g (e z) = e (g z))
    (hL : Continuous[compactOpenHomeoTopology Z, compactOpenHomeoTopology W] L)
    (h : CompactOpenHomeoGroup W) : CompactOpenHomeoGroup Z := by
  let := compactOpenHomeoTopology Z
  let := compactOpenHomeoTopology W
  have hcomp : (fun G : C(W, W) ↦ G.comp e) ∘ (fun h : W ≃ₜ W ↦ h.toContinuousMap) ∘ L =
      e.comp ∘ fun g : Z ≃ₜ Z ↦ g.toContinuousMap := by
    funext g
    ext z
    exact hcomm g z
  have hind : IsInducing (e.comp ∘ fun g : Z ≃ₜ Z ↦ g.toContinuousMap) :=
    (ContinuousMap.isInducing_postcomp e he).comp (IsInducing.induced _)
  rw [← hcomp] at hind
  have hi : IsInducing L := IsInducing.of_comp hL
    ((ContinuousMap.continuous_precomp e).comp continuous_induced_dom) hind
  refine ⟨hi.continuous_iff.mpr ?_, hi.continuous_iff.mpr ?_⟩
  · have he : (L ∘ fun p : (Z ≃ₜ Z) × (Z ≃ₜ Z) ↦ p.1.trans p.2) =
        (fun q : (W ≃ₜ W) × (W ≃ₜ W) ↦ q.1.trans q.2) ∘ Prod.map L L :=
      funext fun p ↦ hLt p.1 p.2
    rw [he]
    exact h.continuous_comp.comp (hL.prodMap hL)
  · have he : (L ∘ fun f : Z ≃ₜ Z ↦ f.symm) = (fun f : W ≃ₜ W ↦ f.symm) ∘ L := funext hLs
    rw [he]
    exact h.continuous_symm.comp hL

/-! ### Maps of a metric collapse -/

section Collapse

open ClosedSetMetricCollapse

variable {X : Type*} [MetricSpace X] {S : Set X}

theorem mk_eq_mk_iff (x y : X) :
    mk S x = mk S y ↔ min (dist x y) (infDist x S + infDist y S) = 0 := by
  rw [← dist_mk, dist_eq_zero]

/-- A self-map of `X` induced on the collapse, through a choice of representatives. -/
noncomputable def collapseFun (F : X → X) (z : ClosedSetMetricCollapse.Space S) :
    ClosedSetMetricCollapse.Space S :=
  mk S (F (Function.surjInv (surjective_mk S) z))

theorem collapseFun_mk {F : X → X} (hF : ∀ p, infDist (F p) S = infDist p S) (p : X) :
    collapseFun F (mk S p) = mk S (F p) := by
  have hq : mk S (Function.surjInv (surjective_mk S) (mk S p)) = mk S p :=
    Function.surjInv_eq _ _
  rw [mk_eq_mk_iff] at hq
  change mk S (F _) = mk S (F p)
  rw [mk_eq_mk_iff, hF, hF]
  rcases min_eq_iff.mp hq with ⟨h, -⟩ | ⟨h, -⟩
  · rw [dist_eq_zero.mp h, dist_self]
    exact min_eq_left (add_nonneg infDist_nonneg infDist_nonneg)
  · rw [h]
    exact min_eq_right dist_nonneg

theorem continuous_collapseFun {F : X → X} (hF : ∀ p, infDist (F p) S = infDist p S)
    (hc : Continuous F) : Continuous (collapseFun (S := S) F) := by
  refine Metric.continuous_iff.mpr fun b ε hε ↦ ?_
  obtain ⟨p, rfl⟩ := surjective_mk S b
  rcases (infDist_nonneg (x := p) (s := S)).eq_or_lt with h0 | hpos
  · refine ⟨ε, hε, fun a ha ↦ ?_⟩
    obtain ⟨q, rfl⟩ := surjective_mk S a
    rw [collapseFun_mk hF, collapseFun_mk hF, dist_mk, hF, hF, ← h0, add_zero]
    rw [dist_mk, ← h0, add_zero] at ha
    refine (min_le_right _ _).trans_lt ?_
    rcases min_lt_iff.mp ha with h | h
    · calc infDist q S ≤ infDist p S + dist q p := infDist_le_infDist_add_dist
        _ < ε := by rw [← h0, zero_add]; exact h
    · exact h
  · obtain ⟨η, hη, hηF⟩ := Metric.continuous_iff.mp hc p ε hε
    refine ⟨min η (infDist p S), lt_min hη hpos, fun a ha ↦ ?_⟩
    obtain ⟨q, rfl⟩ := surjective_mk S a
    rw [collapseFun_mk hF, collapseFun_mk hF, dist_mk]
    have hd : dist p q < η := dist_lt_of_mk_dist_lt S (by rwa [dist_comm] at ha)
    exact (min_le_left _ _).trans_lt (hηF q (by rwa [dist_comm]))

/-- A homeomorphism preserving the distance to `S` descends to the collapse. -/
noncomputable def collapseHomeo (F : X ≃ₜ X) (hF : ∀ p, infDist (F p) S = infDist p S) :
    ClosedSetMetricCollapse.Space S ≃ₜ ClosedSetMetricCollapse.Space S :=
  have hFs : ∀ p, infDist (F.symm p) S = infDist p S := fun p ↦ by
    rw [← hF (F.symm p), F.apply_symm_apply]
  { toFun := collapseFun F
    invFun := collapseFun F.symm
    left_inv := fun z ↦ by
      obtain ⟨p, rfl⟩ := surjective_mk S z
      rw [collapseFun_mk hF, collapseFun_mk hFs, F.symm_apply_apply]
    right_inv := fun z ↦ by
      obtain ⟨p, rfl⟩ := surjective_mk S z
      rw [collapseFun_mk hFs, collapseFun_mk hF, F.apply_symm_apply]
    continuous_toFun := continuous_collapseFun hF F.continuous
    continuous_invFun := continuous_collapseFun hFs F.symm.continuous }

theorem collapseHomeo_mk {F : X ≃ₜ X} (hF : ∀ p, infDist (F p) S = infDist p S) (p : X) :
    collapseHomeo F hF (mk S p) = mk S (F p) :=
  collapseFun_mk hF p

end Collapse

/-! ### Lifting homeomorphisms of the second factor -/

section Lift

open ClosedSetMetricCollapse

variable {Y Z : Type*} [MetricSpace Y] [MetricSpace Z] {T : Set Y}

/-- In the maximum metric, the distance to `T × Z` is the distance of the first coordinate
to `T`. -/
theorem infDist_fst_preimage (hT : T.Nonempty) (p : Y × Z) :
    infDist p (Prod.fst ⁻¹' T) = infDist p.1 T := by
  have hS : (Prod.fst ⁻¹' T : Set (Y × Z)).Nonempty :=
    let ⟨t, ht⟩ := hT
    ⟨(t, p.2), ht⟩
  refine le_antisymm ((le_infDist hT).mpr fun t ht ↦ ?_) ((le_infDist hS).mpr fun q hq ↦ ?_)
  · refine (infDist_le_dist_of_mem (show (t, p.2) ∈ Prod.fst ⁻¹' T from ht)).trans ?_
    simp [Prod.dist_eq]
  · rw [Prod.dist_eq]
    exact (infDist_le_dist_of_mem (show q.1 ∈ T from hq)).trans (le_max_left _ _)

theorem infDist_prodCongr (hT : T.Nonempty) (g : Z ≃ₜ Z) (p : Y × Z) :
    infDist ((Homeomorph.refl Y).prodCongr g p) (Prod.fst ⁻¹' T) =
      infDist p (Prod.fst ⁻¹' T) := by
  rw [infDist_fst_preimage hT, infDist_fst_preimage hT]
  rfl

/-- The lift of a homeomorphism `g` of `Z` to the collapse of `T × Z`, induced by `id × g`. -/
noncomputable def lift (hT : T.Nonempty) (g : Z ≃ₜ Z) :
    ClosedSetMetricCollapse.Space (Prod.fst ⁻¹' T : Set (Y × Z)) ≃ₜ
      ClosedSetMetricCollapse.Space (Prod.fst ⁻¹' T : Set (Y × Z)) :=
  collapseHomeo ((Homeomorph.refl Y).prodCongr g) (infDist_prodCongr hT g)

theorem lift_mk (hT : T.Nonempty) (g : Z ≃ₜ Z) (p : Y × Z) :
    lift hT g (mk _ p) = mk _ (p.1, g p.2) :=
  collapseHomeo_mk _ p

theorem lift_trans (hT : T.Nonempty) (f g : Z ≃ₜ Z) :
    lift hT (f.trans g) = (lift hT f).trans (lift hT g) :=
  Homeomorph.ext fun z ↦ by
    obtain ⟨p, rfl⟩ := surjective_mk _ z
    simp only [Homeomorph.trans_apply, lift_mk]

theorem lift_symm (hT : T.Nonempty) (f : Z ≃ₜ Z) : lift hT f.symm = (lift hT f).symm :=
  Homeomorph.ext fun z ↦ by
    obtain ⟨p, rfl⟩ := surjective_mk _ z
    rw [lift_mk, Homeomorph.eq_symm_apply, lift_mk, Homeomorph.apply_symm_apply]

/-- `g ↦ id × g` as a map of mapping spaces. -/
noncomputable def prodLeft (g : C(Z, Z)) : C(Y × Z, Y × Z) :=
  ContinuousMap.fst.prodMk (g.comp ContinuousMap.snd)

theorem continuous_prodLeft : Continuous (prodLeft (Y := Y) (Z := Z)) :=
  ContinuousMap.continuous_prodMk.comp
    (continuous_const.prodMk (ContinuousMap.continuous_precomp _))

theorem continuous_lift [Nonempty Z] (hT : T.Nonempty) (hTc : IsClosed T) :
    Continuous[compactOpenHomeoTopology Z,
      compactOpenHomeoTopology (ClosedSetMetricCollapse.Space (Prod.fst ⁻¹' T : Set (Y × Z)))]
      (lift hT) := by
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  have hS : S.Nonempty :=
    let ⟨t, ht⟩ := hT
    ⟨(t, Classical.arbitrary _), ht⟩
  have hSc : IsClosed S := hTc.preimage continuous_fst
  let := compactOpenHomeoTopology Z
  let := compactOpenHomeoTopology (ClosedSetMetricCollapse.Space S)
  let a := ClosedSetMetricCollapse.apex S hS
  have hda (g : Z ≃ₜ Z) (p : Y × Z) : dist (lift hT g (mk S p)) a = infDist p S := by
    rw [lift_mk, dist_apex]
    exact infDist_prodCongr hT g p
  refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr fun K hK U hU ↦ ?_)
  change IsOpen {g : Z ≃ₜ Z | MapsTo (lift hT g) K U}
  by_cases hKU : a ∈ K → a ∈ U
  swap
  · have he : {g : Z ≃ₜ Z | MapsTo (lift hT g) K U} = ∅ := by
      push Not at hKU
      refine eq_empty_of_forall_notMem fun g h ↦ hKU.2 ?_
      have hla : lift hT g a = a := dist_eq_zero.mp
        ((hda g hS.choose).trans (infDist_zero_of_mem hS.choose_spec))
      exact hla ▸ h hKU.1
    rw [he]
    exact isOpen_empty
  -- a level `ε` below which nothing of `K` needs control
  obtain ⟨ε, hε, hlow⟩ : ∃ ε > 0, ∀ z ∈ K, dist z a < ε → ∀ w, dist w a < ε → w ∈ U := by
    by_cases ha : a ∈ K
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU a (hKU ha)
      exact ⟨ε, hε, fun _ _ _ w hw ↦ hball hw⟩
    · rcases K.eq_empty_or_nonempty with rfl | hne
      · exact ⟨1, one_pos, fun z hz ↦ hz.elim⟩
      obtain ⟨z, hz, hmin⟩ :=
        hK.exists_isMinOn hne (continuous_id.dist continuous_const).continuousOn
      refine ⟨dist z a, dist_pos.mpr fun h ↦ ha (h ▸ hz), fun w hw hlt ↦ ?_⟩
      exact ((not_lt.mpr (hmin hw)) hlt).elim
  let j : (Sᶜ : Set (Y × Z)) → ClosedSetMetricCollapse.Space S := fun x ↦ mk S x.val
  have hj : IsEmbedding j :=
    IsEmbedding.subtypeVal.comp (punctureHomeomorph S hSc hS).isEmbedding
  let K₀ := K ∩ {z | ε ≤ dist z a}
  have hK₀ : IsCompact K₀ :=
    hK.inter_right (isClosed_le continuous_const (continuous_id.dist continuous_const))
  have hsub : K₀ ⊆ range j := by
    rintro z ⟨-, hz⟩
    obtain ⟨p, rfl⟩ := surjective_mk S z
    refine ⟨⟨p, fun hp ↦ ?_⟩, rfl⟩
    have h0 : dist (mk S p) a = 0 := by rw [dist_apex]; exact infDist_zero_of_mem hp
    exact (not_le.mpr hε) (h0 ▸ hz)
  let K' : Set (Y × Z) := Subtype.val '' (j ⁻¹' K₀)
  have hK' : IsCompact K' :=
    (hj.isInducing.isCompact_preimage' hK₀ hsub).image continuous_subtypeVal
  have he : {g : Z ≃ₜ Z | MapsTo (lift hT g) K U} =
      (fun g : Z ≃ₜ Z ↦ prodLeft (Y := Y) g.toContinuousMap) ⁻¹'
        {F | MapsTo F K' (mk S ⁻¹' U)} := by
    ext g
    constructor
    · rintro h _ ⟨x, hx, rfl⟩
      have := h hx.1
      rwa [lift_mk] at this
    · intro h z hz
      obtain ⟨p, rfl⟩ := surjective_mk S z
      by_cases hp : ε ≤ infDist p S
      · have hpS : p ∈ Sᶜ := fun hpS ↦ (not_le.mpr hε) (infDist_zero_of_mem hpS ▸ hp)
        have hpK : p ∈ K' :=
          ⟨⟨p, hpS⟩, ⟨hz, show ε ≤ dist (mk S p) (apex S hS) by rwa [dist_apex]⟩, rfl⟩
        rw [lift_mk]
        exact h hpK
      · refine hlow _ hz ?_ _ ?_
        · rw [dist_apex]; exact not_le.mp hp
        · rw [hda]; exact not_le.mp hp
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo hK' (hU.preimage (continuous_mk S))).preimage
    (continuous_prodLeft.comp continuous_induced_dom)

end Lift

/-! ### The high-dimensional dispersion Polish space -/

section Space

open Spaces.HighDimDispersionPolishSpace

attribute [local instance high] seedMetric rswMetric

theorem transversal_nonempty : ClopenTransversalSeed.transversal.Nonempty := by
  obtain ⟨t, -, ht⟩ := ClopenTransversalSeed.clopen_meets_transversal isClopen_univ
    ⟨ClopenTransversalSeed.pointOutsideTransversal, mem_univ _⟩
  exact ⟨t, ht⟩

/-- **TBE-OP-5984.** The compact-open topology does not make the homeomorphism group of the
high-dimensional dispersion Polish space a topological group. -/
theorem op5984 : ¬CompactOpenQuestions.CompactOpenGroupHighDimDispersionPolishSpace := by
  intro h
  have : Nonempty RSWSpace := by
    obtain ⟨z, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
    exact ⟨z⟩
  have hT := transversal_nonempty
  have hTc := ClopenTransversalSeed.isCompact_transversal.isClosed
  exact rswSpace_not_compactOpenHomeoGroup (compactOpenHomeoGroup_of_lift (lift hT)
    (lift_trans hT) (lift_symm hT) ⟨rswEmbedding, isClosedEmbedding_rswEmbedding.continuous⟩
    isClosedEmbedding_rswEmbedding.isInducing (fun g z ↦ lift_mk hT g _)
    (continuous_lift hT hTc) h)

end Space

end TopologyByExample.OpenProblems.Solutions.HighDimDispersionCompactOpen
