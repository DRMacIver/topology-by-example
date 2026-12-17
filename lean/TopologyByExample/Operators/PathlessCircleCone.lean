/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessConstruction
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.TinyBundle036
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.SequentialProduct
public import TopologyByExample.Operators.SeparableProduct
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002

/-!
# Cone over the pathless circle limit

Given a space `X`, `PathlessCircleCone X` collapses the fibre `X × {tip}` inside
`X × Pathless.continuum` to a single apex point. Because `Pathless.continuum` is compact,
Hausdorff, first-countable, separable, connected, locally connected, totally path-disconnected,
and of cardinality continuum, this cone yields compact, connected, totally path-disconnected
spaces while preserving separability, the countable chain condition, sequentiality, and
cardinality continuum, and reflecting local connectedness, complete normality (into perfect
normality via Katětov's theorem), the Fréchet–Urysohn property, and countable tightness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

/-- The base continuum used as the height factor of the pathless circle cone. -/
abbrev PathlessCircleHeight : Type := Pathless.continuum

namespace PathlessCircleCone

/-- The distinguished tip point of `Pathless.continuum` collapsed to the cone apex. -/
def tip : PathlessCircleHeight := Classical.arbitrary PathlessCircleHeight

/-- A second point of `Pathless.continuum` distinct from `tip`. -/
def foot : PathlessCircleHeight := (exists_ne tip).choose

theorem foot_ne_tip : foot ≠ tip := (exists_ne tip).choose_spec

/-- The punctured height continuum. -/
abbrev Puncture := ↥(({tip} : Set PathlessCircleHeight)ᶜ)

instance : Nonempty Puncture := ⟨⟨foot, foot_ne_tip⟩⟩

/-- The collapsed tip fibre inside `X × Pathless.continuum`. -/
def fibre (X : Type*) : Set (X × PathlessCircleHeight) := {z | z.2 = tip}

/-- The cone obtained by collapsing `X × {tip}` to a single point. -/
abbrev Space (X : Type*) := Collapse (fibre X)

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The apex point of the cone, valid for any nonempty base. -/
def apex [Nonempty X] : Space X := Collapse.mk (fibre X) (Classical.arbitrary X, tip)

/-- Embedding of the base at height `foot`. -/
def base (x : X) : Space X := Collapse.mk (fibre X) (x, foot)

theorem closed_fibre : IsClosed (fibre X) := isClosed_singleton.preimage continuous_snd

omit [TopologicalSpace X] in
theorem base_ne_apex [Nonempty X] (x : X) : base x ≠ apex := by
  intro h
  have ha : (Classical.arbitrary X, tip) ∈ fibre X := rfl
  exact foot_ne_tip (Collapse.mem_of_mk_eq_mk_of_mem h ha)

/-- The base copy `X × {foot}` is a closed embedding into the cone. -/
theorem section_closed : IsClosedEmbedding (base (X := X)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (Collapse.continuous_mk.comp (continuous_id.prodMk continuous_const)) ?_
    ((Collapse.isClosedMap_mk closed_fibre).comp (f := fun x : X ↦ (x, foot)) ?_)
  · intro x y h
    exact congrArg Prod.fst (Collapse.eq_of_mk_eq_mk_of_notMem h foot_ne_tip)
  · intro s hs
    rw [show (fun x : X ↦ (x, foot)) '' s = s ×ˢ {foot} by ext ⟨x, z⟩; simp [eq_comm]]
    exact hs.prod isClosed_singleton

/-- Open map from the punctured product into the cone. -/
def punctureMap (z : X × Puncture) : Space X := Collapse.mk (fibre X) (z.1, z.2.val)

/-- The punctured product `X × (Pathless.continuum \ {tip})` embeds openly into the cone. -/
theorem puncture : IsOpenEmbedding (punctureMap (X := X)) := by
  let e : X × Puncture ≃ₜ ↥((fibre X)ᶜ) :=
    { toFun := fun z ↦ ⟨(z.1, z.2.val), z.2.property⟩
      invFun := fun z ↦ (z.val.1, ⟨z.val.2, z.property⟩)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
      continuous_invFun := continuous_subtypeVal.fst.prodMk
        (continuous_subtypeVal.snd.subtype_mk _) }
  exact (Collapse.isOpenEmbedding_compl closed_fibre).comp e.isOpenEmbedding

/-- Continuous projection onto the height continuum `Pathless.continuum`. -/
def height : Space X → PathlessCircleHeight :=
  Quotient.lift (fun z : X × PathlessCircleHeight ↦ z.2) fun a b h ↦ by
    rcases h with rfl | ⟨ha, hb⟩
    · rfl
    · exact ha.trans hb.symm

omit [TopologicalSpace X] in
@[simp] theorem height_mk (x : X) (p : PathlessCircleHeight) :
    height (Collapse.mk (fibre X) (x, p)) = p := rfl

theorem continuous_height : Continuous (height (X := X)) :=
  continuous_quot_lift _ continuous_snd

omit [TopologicalSpace X] in
/-- For nonempty `X`, the cone is nonempty and nontrivial. -/
theorem nontrivial [Nonempty X] : Nontrivial (Space X) :=
  ⟨⟨base (Classical.arbitrary X), apex, base_ne_apex _⟩⟩

/-- Compact bases give a compact cone. -/
theorem compact [CompactSpace X] : CompactSpace (Space X) :=
  Quotient.compactSpace

/-- Compact Hausdorff bases give a T₁, normal (hence T₂, regular, paracompact) cone. -/
theorem separation [CompactSpace X] [T2Space X] :
    T1Space (Space X) ∧ NormalSpace (Space X) := by
  have : LindelofSpace (X × PathlessCircleHeight) := lindelofSpace_prod_of_compactSpace_left
  exact ⟨Collapse.t1Space closed_fibre, Collapse.normalSpace closed_fibre⟩

/-- The cone over any nonempty space is connected. -/
theorem connected [Nonempty X] : ConnectedSpace (Space X) := by
  let a : X × PathlessCircleHeight := (Classical.arbitrary X, tip)
  have ha : a ∈ fibre X := rfl
  have hpre : PreconnectedSpace (Space X) := by
    let f := fun (x : X) (z : PathlessCircleHeight) ↦ Collapse.mk (fibre X) (x, z)
    have hu : (univ : Set (Space X)) = ⋃₀ (range fun x ↦ range (f x)) := by
      refine (eq_univ_of_forall fun y ↦ ?_).symm
      obtain ⟨⟨x, z⟩, rfl⟩ := Collapse.surjective_mk y
      exact mem_sUnion.mpr ⟨_, ⟨x, rfl⟩, z, rfl⟩
    refine ⟨?_⟩
    rw [hu]
    refine isPreconnected_sUnion (Collapse.mk (fibre X) a) _ ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact ⟨tip, Collapse.mk_eq_mk_of_mem (show (x, tip) ∈ fibre X from rfl) ha⟩
    · rintro _ ⟨x, rfl⟩
      exact isPreconnected_range
        (Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id))
  exact ConnectedSpace.mk ⟨apex⟩

/-- Total path-disconnectedness is preserved by the pathless circle cone. -/
theorem totallyPathDisconnected [TotallyPathDisconnectedSpace X] :
    TotallyPathDisconnectedSpace (Space X) := by
  constructor
  intro u v huv
  have hht : height u = height v :=
    TotallyPathDisconnectedSpace.eq_of_joined _ _ (huv.map continuous_height)
  obtain ⟨⟨x, p⟩, rfl⟩ := Collapse.surjective_mk u
  obtain ⟨⟨y, q⟩, rfl⟩ := Collapse.surjective_mk v
  change p = q at hht
  subst q
  by_cases hp : p = tip
  · exact Collapse.mk_eq_mk_of_mem hp hp
  · have hmem : ∀ t : unitInterval, huv.somePath t ∈ range (punctureMap (X := X)) := by
      intro t
      have h0t : Joined (huv.somePath 0) (huv.somePath t) :=
        ⟨{ toFun := fun s ↦ huv.somePath ⟨s.val * t.val,
            mul_nonneg s.property.1 t.property.1,
            (mul_le_of_le_one_right s.property.1 t.property.2).trans s.property.2⟩
           continuous_toFun := huv.somePath.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
           source' := by congr 1; apply Subtype.ext; simp
           target' := by congr 1; apply Subtype.ext; simp }⟩
      have ht : height (huv.somePath t) = p := by
        have h1 := TotallyPathDisconnectedSpace.eq_of_joined _ _ (h0t.map continuous_height)
        simpa [huv.somePath.source, height_mk] using h1.symm
      obtain ⟨⟨w, r⟩, hw⟩ := Collapse.surjective_mk (huv.somePath t)
      have hr : r = p := by
        rw [← hw, height_mk] at ht
        exact ht
      subst r
      exact ⟨(w, ⟨p, hp⟩), hw⟩
    let γ : Path (x, (⟨p, hp⟩ : Puncture)) (y, (⟨p, hp⟩ : Puncture)) :=
      { toFun := fun t ↦ (hmem t).choose
        continuous_toFun := by
          rw [puncture.isEmbedding.isInducing.continuous_iff]
          simpa only [Function.comp_def, fun t ↦ (hmem t).choose_spec] using
            huv.somePath.continuous
        source' := puncture.injective (by
          rw [(hmem 0).choose_spec, huv.somePath.source]; rfl)
        target' := puncture.injective (by
          rw [(hmem 1).choose_spec, huv.somePath.target]; rfl) }
    have hxy : x = y :=
      TotallyPathDisconnectedSpace.eq_of_joined x y ⟨γ.map continuous_fst⟩
    subst y
    rfl

/-- The countable chain condition is preserved and reflected. -/
theorem chains :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set (Space X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :=
  ⟨fun h ↦ ccc_of_continuous_surjective Collapse.continuous_mk Collapse.surjective_mk
      (ccc_prod_of_separable_right h),
   fun h ↦ ccc_of_continuous_surjective continuous_fst
      (fun x ↦ ⟨(x, Classical.arbitrary Puncture), rfl⟩) (ccc_of_isOpenEmbedding puncture h)⟩

/-- Separability is preserved and reflected. -/
theorem separable : SeparableSpace X ↔ SeparableSpace (Space X) := by
  constructor
  · intro _
    exact Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk
  · intro _
    have : SeparableSpace (X × Puncture) := puncture.separableSpace
    exact (show Function.Surjective (@Prod.fst X Puncture) from
      fun x ↦ ⟨(x, Classical.arbitrary Puncture), rfl⟩).denseRange.separableSpace continuous_fst

/-- Compact Hausdorff sequential bases give a sequential cone. -/
theorem sequential [CompactSpace X] [T2Space X] [SequentialSpace X] :
    SequentialSpace (Space X) := by
  have : SequentialSpace (X × PathlessCircleHeight) := sequential_prod_locallyCompact_left
  exact Collapse.isQuotientMap_mk.sequentialSpace

/-- Sequential compactness is preserved by the pathless circle cone. -/
theorem seqCompact [SeqCompactSpace X] : SeqCompactSpace (Space X) := by
  have : SeqCompactSpace PathlessCircleHeight := inferInstance
  refine ⟨fun u _ ↦ ?_⟩
  choose v hv using fun n ↦ Collapse.surjective_mk (A := fibre X) (u n)
  obtain ⟨z, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := v) (fun _ ↦ trivial)
  refine ⟨Collapse.mk (fibre X) z, trivial, φ, hφ, ?_⟩
  have hcont := ((Collapse.continuous_mk (A := fibre X)).tendsto z).comp hlim
  simpa only [Function.comp_def, hv] using hcont

/-- A pathless circle cone over a nonempty base is never sequentially discrete. -/
theorem not_sequentiallyDiscrete [Nonempty X] : ¬SequentiallyDiscreteSpace (Space X) := by
  intro _
  let x₀ : X := Classical.arbitrary X
  let f : PathlessCircleHeight → Space X := fun p ↦ Collapse.mk (fibre X) (x₀, p)
  have hf_cont : Continuous f := Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id)
  have hf_inj : Function.Injective f := fun p q h ↦ by
    simpa only [f, height_mk] using congrArg height h
  have : SequentiallyDiscreteSpace PathlessCircleHeight :=
    ⟨fun s p hs ↦ (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (f ∘ s) (f p)
      ((hf_cont.tendsto p).comp hs)).mono fun n hn ↦ hf_inj hn⟩
  have : DiscreteTopology PathlessCircleHeight := SequentiallyDiscreteSpace.discreteTopology
  have huniv : ({tip} : Set PathlessCircleHeight) = Set.univ :=
    (show IsClopen ({tip} : Set PathlessCircleHeight) from
      ⟨isClosed_singleton, isOpen_discrete _⟩).eq_univ (singleton_nonempty _)
  exact foot_ne_tip (show foot ∈ ({tip} : Set PathlessCircleHeight) by rw [huniv]; trivial)

private theorem not_discrete_puncture : ¬DiscreteTopology Puncture := by
  intro h
  let b : Puncture := Classical.arbitrary Puncture
  have ho := (isClosed_singleton (x := tip)).isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap
    {b} (isOpen_discrete _)
  rw [image_singleton] at ho
  have he := (show IsClopen {b.val} from ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
  exact b.property (show b.val = tip from
    (show tip ∈ ({b.val} : Set PathlessCircleHeight) by rw [he]; trivial : tip = b.val).symm)

/-- Complete normality of the cone forces perfect normality of the base by Katětov's theorem. -/
theorem perfect_of_completelyNormal (_h : CompletelyNormalSpace (Space X)) :
    PerfectlyNormalSpace X := by
  by_contra hn
  exact not_completelyNormalSpace_prod_of_firstCountable hn not_discrete_puncture
    puncture.isEmbedding.isInducing.completelyNormalSpace

/-- Local connectedness of the cone reflects to the base through the open punctured cylinder. -/
theorem locallyConnected_reflection (h : LocallyConnectedSpace (Space X)) :
    LocallyConnectedSpace X := by
  have hlc : LocallyConnectedSpace (X × Puncture) := by
    rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
    intro p U hU
    obtain ⟨V, hVsub, hVopen, hVp, hVconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h (punctureMap p)
        (punctureMap '' U) (puncture.isOpenMap.image_mem_nhds hU)
    refine ⟨punctureMap ⁻¹' V, ?_, hVopen.preimage puncture.continuous, hVp, ?_⟩
    · intro q hq
      obtain ⟨r, hrU, hrq⟩ := hVsub hq
      exact puncture.injective hrq ▸ hrU
    · refine ⟨⟨p, hVp⟩, puncture.isEmbedding.isInducing.isPreconnected_image.mp ?_⟩
      rw [image_preimage_eq_inter_range, inter_eq_left.mpr (hVsub.trans (image_subset_range _ _))]
      exact hVconn.isPreconnected
  exact (isOpenMap_fst.isQuotientMap continuous_fst
    (fun x ↦ ⟨(x, Classical.arbitrary Puncture), rfl⟩)).locallyConnectedSpace

/-- Properties inherited by the closed base section `X × {foot}`. -/
theorem inherited :
    (CompletelyNormalSpace (Space X) → CompletelyNormalSpace X) ∧
    (FirstCountableTopology (Space X) → FirstCountableTopology X) ∧
    (FrechetUrysohnSpace (Space X) → FrechetUrysohnSpace X) ∧
    (SequentialSpace (Space X) → SequentialSpace X) ∧
    (CountablyTightSpace (Space X) → CountablyTightSpace X) :=
  ⟨fun _ ↦ section_closed.isInducing.completelyNormalSpace,
   fun _ ↦ section_closed.isInducing.firstCountableTopology,
   fun _ ↦ section_closed.isInducing.frechetUrysohnSpace,
   fun _ ↦ PointExtension.sequential_closed section_closed,
   fun h ↦ Classical.byContradiction fun hn ↦
     MediumCluster10.not_countablyTightSpace_of_isEmbedding section_closed.isEmbedding hn h⟩

omit [TopologicalSpace X] in
/-- Cardinality of the cone over any nonempty base of cardinality at most continuum. -/
theorem card_eq_continuum [Nonempty X] (hX : #X ≤ 𝔠) : #(Space X) = 𝔠 := by
  have hP : #PathlessCircleHeight = 𝔠 := Pathless.Stage.card Pathless.continuum
  refine le_antisymm ?_ ?_
  · refine (mk_le_of_surjective Collapse.surjective_mk).trans ?_
    rw [mk_prod, lift_id', hP, lift_continuum]
    exact (mul_le_mul' hX le_rfl).trans_eq continuum_mul_self
  · have hPlift : (𝔠 : Cardinal.{u}) = Cardinal.lift.{u, 0} #PathlessCircleHeight := by
      rw [hP, lift_continuum]
    rw [hPlift]
    let x₀ : X := Classical.arbitrary X
    have hinj : Function.Injective (fun p : ULift.{u} PathlessCircleHeight ↦
        Collapse.mk (fibre X) (x₀, p.down)) := by
      intro p q hpq
      apply ULift.ext
      simpa only [height_mk] using congrArg height hpq
    simpa only [mk_uLift] using mk_le_of_injective hinj

/-- A cone over a nontrivial base is never biconnected. -/
theorem not_biconnected [Nontrivial X] : ¬BiconnectedSpace (Space X) := by
  intro hbic
  obtain ⟨x₁, x₂, hxne⟩ := exists_pair_ne X
  have hopen : IsOpen (({tip} : Set PathlessCircleHeight)ᶜ) := isClosed_singleton.isOpen_compl
  obtain ⟨V, hVsub, hVopen, hfoot, hVconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace PathlessCircleHeight)
      foot _ (hopen.mem_nhds foot_ne_tip)
  have hVnt : ¬V.Subsingleton := by
    intro hsub
    have hVeq : V = {foot} :=
      Subset.antisymm (fun z hz ↦ hsub hz hfoot) (singleton_subset_iff.mpr hfoot)
    have hclopen : IsClopen ({foot} : Set PathlessCircleHeight) :=
      ⟨isClosed_singleton, hVeq ▸ hVopen⟩
    have huniv := hclopen.eq_univ (singleton_nonempty foot)
    exact foot_ne_tip (show tip ∈ ({foot} : Set PathlessCircleHeight) by rw [huniv]; trivial).symm
  let f (x : X) (p : PathlessCircleHeight) : Space X := Collapse.mk (fibre X) (x, p)
  have hf_cont (x : X) : Continuous (f x) :=
    Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id)
  have hf_inj (x : X) : Function.Injective (f x) := by
    intro p q hpq
    have hht := congrArg height hpq
    simpa only [f, height_mk] using hht
  have hdisj : Disjoint (f x₁ '' V) (f x₂ '' V) := by
    rw [disjoint_left]
    rintro _ ⟨p, hpV, rfl⟩ ⟨q, hqV, hpq⟩
    have hp : p ≠ tip := hVsub hpV
    have := Collapse.eq_of_mk_eq_mk_of_notMem hpq.symm hp
    exact hxne (congrArg Prod.fst this)
  have hnt (x : X) : ¬(f x '' V).Subsingleton := fun hsub ↦
    hVnt fun p hp q hq ↦ hf_inj x (hsub (mem_image_of_mem _ hp) (mem_image_of_mem _ hq))
  exact (BiconnectedSpace.subsingleton_or_subsingleton
    (hVconn.isPreconnected.image _ (hf_cont x₁).continuousOn)
    (hVconn.isPreconnected.image _ (hf_cont x₂).continuousOn) hdisj).elim (hnt x₁) (hnt x₂)

end PathlessCircleCone

end TopologyByExample
