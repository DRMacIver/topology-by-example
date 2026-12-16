/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.WeightBounds
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.CardinalityBounds
import TopologyByExample.Theorems.CountableChainCondition

/-!
# A nonseparable completely metrizable rigid space

Remove a single point on the left edge of the rigid square, and take the topological
sum of the resulting spaces as the point ranges over that edge. Every summand is
connected. Any homeomorphism between two summands extends across the missing points
by one-point compactification. Rigidity of the square now fixes both the index and
every point of each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Function Set Topology TopologicalSpace unitInterval
open scoped OnePoint

namespace TopologyByExample

/-- In a compact Hausdorff rigid space, a homeomorphism between two point complements
fixes both the deleted point and all remaining points. -/
theorem RigidSpace.puncture_homeomorph {K : Type*} [TopologicalSpace K] [T2Space K]
    [CompactSpace K] [RigidSpace K] {p q : K}
    (f : ({p}ᶜ : Set K) ≃ₜ ({q}ᶜ : Set K)) :
    p = q ∧ ∀ x, (f x).val = x.val := by
  let c (r : K) : OnePoint (↥({r}ᶜ : Set K)) ≃ₜ K :=
    OnePoint.equivOfIsEmbeddingOfRangeEq r Subtype.val IsEmbedding.subtypeVal
      Subtype.range_val
  let e := (c p).symm.trans (f.onePointCongr.trans (c q))
  have fixed (x : OnePoint (↥({p}ᶜ : Set K))) :
      c q (f.onePointCongr x) = c p x := by
    calc
      _ = e (c p x) := by simp only [e, Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
      _ = _ := by rw [RigidSpace.out e]; rfl
  exact ⟨(fixed ∞).symm, fun x ↦ fixed x⟩

/-- A sum of connected punctures at distinct points of a rigid compact Hausdorff
space is rigid. -/
theorem RigidSpace.sigma_punctures {K ι : Type*} [TopologicalSpace K] [T2Space K]
    [CompactSpace K] [RigidSpace K] {p : ι → K} (hp : Injective p)
    [∀ i, ConnectedSpace (↥({p i}ᶜ : Set K))] :
    RigidSpace (Σ i, ↥({p i}ᶜ : Set K)) := by
  constructor
  intro h
  apply Homeomorph.ext
  rintro ⟨i, x⟩
  obtain ⟨j, f, hf, ef⟩ := (h.continuous.comp (continuous_sigmaMk (i := i))).exists_lift_sigma
  obtain ⟨k, g, hg, eg⟩ :=
    (h.symm.continuous.comp (continuous_sigmaMk (i := j))).exists_lift_sigma
  have ef' (a) : h ⟨i, a⟩ = ⟨j, f a⟩ := congrFun ef a
  have eg' (b) : h.symm ⟨j, b⟩ = ⟨k, g b⟩ := congrFun eg b
  have ret (a) : (⟨k, g (f a)⟩ : Σ i, ↥({p i}ᶜ : Set K)) = ⟨i, a⟩ := by
    rw [← eg', ← ef', h.symm_apply_apply]
  have : k = i := congrArg Sigma.fst (ret x)
  subst k
  have inj (t : ι) : Injective (Sigma.mk (β := fun s ↦ ↥({p s}ᶜ : Set K)) t) :=
    sigma_mk_injective
  let e : (↥({p i}ᶜ : Set K)) ≃ₜ (↥({p j}ᶜ : Set K)) :=
    { toFun := f
      invFun := g
      left_inv := fun a ↦ inj i (ret a)
      right_inv := fun b ↦ inj j (by rw [← ef', ← eg', h.apply_symm_apply])
      continuous_toFun := hf
      continuous_invFun := hg }
  obtain ⟨he, hfix⟩ := RigidSpace.puncture_homeomorph e
  have : i = j := hp he
  subst j
  exact (ef' x).trans (congrArg (Sigma.mk i) (Subtype.ext (hfix x)))

namespace PuncturedRigidSquareSum

open RigidAttachmentsConstruction

/-- The point at height `t` on the left edge of the base square. -/
def puncture (t : I) : RigidSquare := RigidAttachment.baseIncl (0, t)

/-- The rigid square with one point removed. -/
abbrev Fiber (t : I) := ↥({puncture t}ᶜ : Set RigidSquare)

/-- The disjoint sum of all punctures along the left edge. -/
abbrev Space := Σ t, Fiber t

private theorem puncture_injective : Injective puncture :=
  fun _ _ he ↦ congrArg (fun x : RigidSquare ↦ x.val.1.2) he

private theorem connected_fiber (t : I) : ConnectedSpace (Fiber t) := by
  let b : I × I → RigidSquare := RigidAttachment.baseIncl
  let B := b '' ({((0 : I), t)}ᶜ : Set (I × I))
  have hB : IsPreconnected B :=
    (Spaces.RigidCompactCombAttachment.preconnected_punctured_product (0, t)).image b
      RigidAttachment.isClosedEmbedding_baseIncl.continuous.continuousOn
  have hsub : B ⊆ {puncture t}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ he
    exact hz (congrArg RigidAttachment.baseRetract he)
  have ha : b (1, 0) ∈ B :=
    ⟨_, fun he ↦ one_ne_zero (congrArg Prod.fst he), rfl⟩
  apply isConnected_iff_connectedSpace.mp
  refine ⟨⟨_, hsub ha⟩, isPreconnected_of_forall (b (1, 0)) ?_⟩
  intro x hx
  rcases x.property with h | ⟨n, he, hz⟩
  · refine ⟨B, hsub, ha, ⟨x.val.1, ?_, Subtype.ext (Prod.ext rfl h.symm)⟩, hB⟩
    exact fun he ↦ hx (Subtype.ext (Prod.ext he h))
  · let a (z : RigidSubtree n) : RigidSquare :=
      ⟨(squareDenseSeq n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩
    have hne : squareDenseSeq n ≠ (0, t) := fun h ↦
      (dyadic_pos (Nat.unpair n).1).ne' (congrArg (fun u : I × I ↦ (u.1 : ℝ)) h)
    have htree : range a ⊆ {puncture t}ᶜ := by
      rintro _ ⟨z, rfl⟩ h
      exact hne (congrArg RigidAttachment.baseRetract h)
    have hc : Continuous a := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    exact ⟨B ∪ range a, union_subset hsub htree, Or.inl ha,
      Or.inr ⟨⟨x.val.2, hz⟩, Subtype.ext (Prod.ext he.symm rfl)⟩,
      hB.union (b (squareDenseSeq n)) ⟨_, hne, rfl⟩ ⟨RigidSubtree.root n, rfl⟩
        (isPreconnected_range hc)⟩

/-- The connected components are rigid and pairwise nonhomeomorphic. -/
theorem rigidSpace : RigidSpace Space := by
  let := RigidSquare.t2Space
  let := RigidSquare.compactSpace
  let := RigidSquare.rigidSpace
  let := connected_fiber
  exact RigidSpace.sigma_punctures puncture_injective

/-- An arbitrary sum of open subspaces of a completely metrizable space
is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space := by
  let := RigidSquare.isCompletelyMetrizableSpace
  let : ∀ t, IsCompletelyMetrizableSpace (Fiber t) :=
    fun _ ↦ isOpen_compl_singleton.isCompletelyMetrizableSpace
  infer_instance

/-- The disjoint sum carries a compatible metric. -/
theorem metrizableSpace : MetrizableSpace Space := by
  let := isCompletelyMetrizableSpace
  infer_instance

/-- Metrizability gives a σ-locally finite base. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase Space :=
  let := metrizableSpace
  sigmaLocallyFiniteBase_of_metrizableSpace

/-- Complete metrizability implies the Baire property. -/
theorem baireSpace : BaireSpace Space :=
  let := isCompletelyMetrizableSpace
  inferInstance

/-- Each compact neighbourhood in a summand remains a compact neighbourhood in the sum. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := by
  let := metrizableSpace
  have : WeaklyLocallyCompactSpace Space := by
    constructor
    rintro ⟨t, x⟩
    let := RigidSquare.locallyCompactSpace
    let : LocallyCompactSpace (Fiber t) := isOpen_compl_singleton.locallyCompactSpace
    obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
    exact ⟨Sigma.mk t '' K, hK.image continuous_sigmaMk, isOpenMap_sigmaMk.image_mem_nhds hx⟩
  infer_instance

/-- Every point has an open neighbourhood with compact closure. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace Space :=
  let := metrizableSpace
  let := locallyCompactSpace
  inferInstance

/-- The summands are open in a locally connected compact metric space. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  let := RigidSquare.compactSpace
  let := RigidSquare.metrizableSpace
  let := RigidSquare.locallyConnectedSpace
  let : ∀ t, LocallyInjectivelyPathConnectedSpace (Fiber t) :=
    fun _ ↦ Peano.locallyInjectivelyPathConnectedSpace_open isOpen_compl_singleton
  let := metrizableSpace
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- The sum is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space :=
  let := locallyInjectivelyPathConnectedSpace
  inferInstance

private theorem uncountable_interval : Uncountable I := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
  exact Cardinal.aleph0_lt_continuum

/-- The summands form an uncountable, pairwise disjoint family of nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  let U (t : I) : Set Space := range (Sigma.mk t)
  have hne (t : I) : (U t).Nonempty :=
    ⟨_, (connected_fiber t).toNonempty.some, rfl⟩
  have heq {s t : I} {x : Space} (hs : x ∈ U s) (ht : x ∈ U t) : s = t := by
    obtain ⟨a, rfl⟩ := hs
    obtain ⟨b, he⟩ := ht
    exact (congrArg Sigma.fst he).symm
  have hinj : Injective U := by
    intro s t h
    obtain ⟨x, hx⟩ := hne s
    exact heq hx (h ▸ hx)
  intro h
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨t, rfl⟩
      exact ⟨isOpen_range_sigmaMk, hne t⟩
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne'
      exact disjoint_left.mpr fun _ hs ht ↦ hne' (congrArg U (heq hs ht))
  let := uncountable_interval
  let := hc.to_subtype
  exact not_countable (α := I) (hinj.codRestrict (mem_range_self (f := U))).countable

/-- Every dense subset must meet uncountably many open summands. -/
theorem not_separableSpace : ¬SeparableSpace Space :=
  fun _ ↦ not_countableChainCondition countableChainCondition_of_separableSpace

/-- There is no countable base for the sum. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology Space :=
  fun _ ↦ not_separableSpace inferInstance

/-- The cover by summands has no countable subcover. -/
theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  let U (t : I) : Set Space := Sigma.fst ⁻¹' {t}
  have hc : (univ : Set Space) ⊆ ⋃ t, U t :=
    fun x _ ↦ mem_iUnion.mpr ⟨x.1, rfl⟩
  obtain ⟨T, hT, hcover⟩ :=
    isLindelof_univ.elim_countable_subcover U (fun _ ↦ isOpen_sigma_fst_preimage _) hc
  let := uncountable_interval
  apply not_countable (α := I)
  apply countable_univ_iff.mp
  apply hT.mono
  intro t _
  obtain ⟨x⟩ := (connected_fiber t).toNonempty
  obtain ⟨u, hu⟩ := mem_iUnion.mp (hcover (mem_univ ⟨t, x⟩))
  obtain ⟨hut, he⟩ := mem_iUnion.mp hu
  exact (show t = u from he) ▸ hut

/-- A σ-compact space would be Lindelöf. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space :=
  fun _ ↦ not_lindelofSpace inferInstance

/-- There are continuum many nonempty summands, each of cardinality at most continuum. -/
theorem mk_space : #Space = 𝔠 := by
  have hI : #(↥I) = 𝔠 := mk_Icc_real zero_lt_one
  apply le_antisymm
  · let := RigidSquare.t2Space
    let := RigidSquare.secondCountableTopology
    let f (x : Space) : I × RigidSquare := (x.1, x.2.val)
    have hf : Injective f := by
      rintro ⟨s, a⟩ ⟨t, b⟩ he
      obtain rfl : s = t := congrArg Prod.fst he
      exact congrArg (Sigma.mk s) (Subtype.ext (congrArg Prod.snd he))
    calc
      #Space ≤ #(I × RigidSquare) := mk_le_of_injective hf
      _ = #(↥I) * #RigidSquare := by simp [mk_prod]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hI.le cardinal_mk_le_continuum_of_secondCountable_t0
      _ = 𝔠 := mul_eq_self aleph0_lt_continuum.le
  · refine hI.ge.trans (mk_le_of_surjective (f := Sigma.fst) ?_)
    intro t
    exact ⟨⟨t, (connected_fiber t).toNonempty.some⟩, rfl⟩

/-- Countable local bases and the cardinality bound give weight at most continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  let := metrizableSpace
  firstCountable_cardAtMostContinuum_weightAtMostContinuum mk_space.le

end PuncturedRigidSquareSum

end TopologyByExample
