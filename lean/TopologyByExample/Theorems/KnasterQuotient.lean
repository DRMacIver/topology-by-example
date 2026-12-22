/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BouquetSequences
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.SequentialProduct
public import TopologyByExample.Theorems.LocallyCompactCategory
public import TopologyByExample.Operators.SeparableProduct
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.MediumCluster10MainClosures

/-!
# A quotient fan with a product away from the tip

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Filter Cardinal
namespace TopologyByExample.KnasterQuotient
open KnasterKuratowski

local notation "K" => KnasterKuratowskiFan
/-- The punctured fan. -/
abbrev P := ↥(({apexPt} : Set K)ᶜ)

variable {X : Type*} [TopologicalSpace X]

/-- The set of apices. -/
def fibre (X : Type*) : Set (X × K) := {z | z.2 = apexPt}

/-- The product with its apices identified. -/
abbrev Space (X : Type*) := Collapse (fibre X)

private theorem closed : IsClosed (fibre X) := isClosed_singleton.preimage continuous_snd

/-- A fixed level away from the tip is a closed copy of the index space. -/
theorem section_closed : IsClosedEmbedding
    (fun x : X ↦ Collapse.mk (fibre X) (x, KnasterDowkerBouquet.kBase)) := by
  let b := KnasterDowkerBouquet.kBase
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (Collapse.continuous_mk.comp (continuous_id.prodMk continuous_const)) ?_
    ((Collapse.isClosedMap_mk closed).comp (f := fun x : X ↦ (x, b)) ?_)
  · intro x y h
    exact congrArg Prod.fst
      (Collapse.eq_of_mk_eq_mk_of_notMem h KnasterDowkerBouquet.kBase_ne_kApex)
  · intro s hs
    rw [show (fun x : X ↦ (x, b)) '' s = s ×ˢ {b} by ext ⟨x,z⟩; simp [eq_comm]]
    exact hs.prod isClosed_singleton

/-- The product with the punctured fan embeds openly. -/
theorem puncture : IsOpenEmbedding
    (fun z : X × P ↦ Collapse.mk (fibre X) (z.1, z.2.val)) := by
  let e : X × P ≃ₜ ↥((fibre X)ᶜ) :=
    { toFun := fun z ↦ ⟨(z.1,z.2.val), z.2.property⟩
      invFun := fun z ↦ (z.val.1, ⟨z.val.2,z.property⟩)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
      continuous_invFun := continuous_subtypeVal.fst.prodMk
        (continuous_subtypeVal.snd.subtype_mk _) }
  exact (Collapse.isOpenEmbedding_compl closed).comp e.isOpenEmbedding

/-- Compact Hausdorff labels give a normal Hausdorff Lindelöf quotient. -/
theorem separation [CompactSpace X] [T2Space X] :
    T1Space (Space X) ∧ NormalSpace (Space X) ∧ LindelofSpace (Space X) := by
  have : LindelofSpace (X × K) := lindelofSpace_prod_of_compactSpace_left
  exact ⟨Collapse.t1Space closed, Collapse.normalSpace closed, inferInstance⟩

/-- The common tip disperses all the branches. -/
theorem dispersion [Nonempty X] [TotallyDisconnectedSpace X] :
    HasDispersionPoint (Space X) := by
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  let a := (Classical.arbitrary X, apexPt)
  have ha : a ∈ fibre X := rfl
  have : PreconnectedSpace (Space X) := by
    let f := fun (x : X) (z : K) ↦ Collapse.mk (fibre X) (x,z)
    have hu : (univ : Set (Space X)) = ⋃₀ (range fun x ↦ range (f x)) := by
      refine (eq_univ_of_forall fun y ↦ ?_).symm
      obtain ⟨⟨x,z⟩,rfl⟩ := Collapse.surjective_mk y
      exact mem_sUnion.mpr ⟨_, ⟨x,rfl⟩, z,rfl⟩
    refine ⟨?_⟩
    rw [hu]
    refine isPreconnected_sUnion (Collapse.mk (fibre X) a) _ ?_ ?_
    · rintro _ ⟨x,rfl⟩
      exact ⟨apexPt, Collapse.mk_eq_mk_of_mem (show (x,apexPt) ∈ fibre X from rfl) ha⟩
    · rintro _ ⟨x,rfl⟩
      exact isPreconnected_range
        (Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id))
  refine ⟨⟨Collapse.mk (fibre X) a, ?_⟩⟩
  rw [← Collapse.range_compl ha]
  apply (Collapse.isOpenEmbedding_compl closed).isEmbedding.isTotallyDisconnected_range.mpr
  have : TotallyDisconnectedSpace P := KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  let f : ↥((fibre X)ᶜ) → X × P := fun z ↦ (z.val.1, ⟨z.val.2,z.property⟩)
  have hf : Continuous f :=
    continuous_subtypeVal.fst.prodMk (continuous_subtypeVal.snd.subtype_mk _)
  refine ⟨isTotallyDisconnected_of_image hf.continuousOn ?_
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩
  exact fun _ _ h ↦ Subtype.ext (Prod.ext (congrArg (fun z : X × P ↦ z.1) h)
    (congrArg (fun z : X × P ↦ z.2.val) h))

instance : Nonempty P := ⟨⟨_,KnasterDowkerBouquet.kBase_ne_kApex⟩⟩

/-- The countable chain condition is unchanged. -/
theorem chains :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set (Space X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :=
  ⟨fun h ↦ ccc_of_continuous_surjective Collapse.continuous_mk Collapse.surjective_mk
    (ccc_prod_of_separable_right h), fun h ↦ ccc_of_continuous_surjective continuous_fst
      (fun x ↦ ⟨(x,Classical.arbitrary P),rfl⟩) (ccc_of_isOpenEmbedding puncture h)⟩

/-- Separability is unchanged. -/
theorem separable : SeparableSpace X ↔ SeparableSpace (Space X) := by
  constructor
  · intro h
    exact Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk
  · intro h
    have : SeparableSpace (X × P) := puncture.separableSpace
    exact (show Function.Surjective (@Prod.fst X P) from
      fun x ↦ ⟨(x,Classical.arbitrary P),rfl⟩).denseRange.separableSpace continuous_fst

/-- Second category follows from the open puncture. -/
theorem category [Nonempty X] [CompactSpace X] [T2Space X] :
    ¬IsMeagre (univ : Set (Space X)) := by
  have : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have : BaireSpace P := (isClosed_singleton (x := apexPt)).isOpen_compl.baireSpace
  intro h
  have hm := h.preimage_of_isOpenMap (puncture (X := X)).continuous puncture.isOpenMap
  rw [preimage_univ] at hm
  exact not_isMeagre_univ_prod_of_locallyCompact_left not_isMeagre_univ_of_baireSpace hm

/-- The quotient of a sequential product is sequential. -/
theorem sequential [CompactSpace X] [T2Space X] [SequentialSpace X] :
    SequentialSpace (Space X) := by
  have : SequentialSpace (X × K) := sequential_prod_locallyCompact_left
  exact Collapse.isQuotientMap_mk.sequentialSpace

/-- A closed surjection preserves countable tightness. -/
theorem tight [CompactSpace X] [T2Space X] [CountablyTightSpace X] :
    CountablyTightSpace (Space X) := by
  have : CountablyTightSpace K := CompactHausdorff.sequential_countablyTight
  have ht : CountablyTightSpace (X × K) :=
    CompactHausdorff.product_countablyTight_of_compact_t2
  refine ⟨fun s x hx ↦ ?_⟩
  let q := Collapse.mk (fibre X)
  have he : q '' (q ⁻¹' s) = s := image_preimage_eq s Collapse.surjective_mk
  obtain ⟨z,hz,rfl⟩ := (Collapse.isClosedMap_mk closed).closure_image_subset
    (q ⁻¹' s) (show x ∈ closure (q '' (q ⁻¹' s)) by rwa [he])
  obtain ⟨a,ha,hc,hz⟩ := ht.out _ _ hz
  exact ⟨q '' a, image_subset_iff.mpr ha, hc.image _,
    image_closure_subset_closure_image Collapse.continuous_mk (mem_image_of_mem q hz)⟩

/-- The product with the fan has a nonconstant convergent sequence in a section. -/
theorem sequence [Nonempty X] : ¬ SequentiallyDiscreteSpace (Space X) := by
  intro h
  have hsub : SequentiallyDiscreteSpace (X × P) :=
    ⟨fun u x hu ↦ (h.eventually_eq_of_tendsto _ _
      ((puncture (X := X)).continuous.tendsto x |>.comp hu)).mono fun _ hn ↦
        puncture.injective hn⟩
  let x : X := Classical.arbitrary X
  have hP : SequentiallyDiscreteSpace P := by
    refine ⟨fun u y hu ↦ ?_⟩
    have ht : Tendsto (fun n ↦ (x,u n)) atTop (𝓝 (x,y)) := tendsto_const_nhds.prodMk_nhds hu
    exact (hsub.eventually_eq_of_tendsto _ _ ht).mono fun _ hn ↦ congrArg Prod.snd hn
  have hd : DiscreteTopology P := by
    rw [discreteTopology_iff_forall_isOpen]
    intro s
    rw [← isClosed_compl_iff]
    exact isSeqClosed_iff_isClosed.mp fun u y hu hlim ↦ by
      obtain ⟨n, hn⟩ := (hP.eventually_eq_of_tendsto u y hlim).exists
      exact hn ▸ hu n
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  let b : P := Classical.arbitrary P
  have ho := (isClosed_singleton (x := apexPt)).isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap
    {b} (isOpen_discrete _)
  rw [image_singleton] at ho
  have he := (show IsClopen {b.val} from ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
  exact b.property (show b.val = apexPt from
    (show apexPt ∈ ({b.val} : Set K) by rw [he]; trivial : apexPt = b.val).symm)

omit [TopologicalSpace X] in
/-- Large cardinal bounds are preserved. -/
theorem bound {κ : Cardinal} (hκ : 𝔠 ≤ κ) (h : #X ≤ κ) : #(Space X) ≤ κ := by
  apply (mk_le_of_surjective Collapse.surjective_mk).trans
  have hK : #K ≤ 𝔠 := (mk_set_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  rw [mk_prod, lift_uzero]
  exact (mul_le_mul' h ((show lift #K ≤ 𝔠 by simpa using hK).trans hκ)).trans_eq
    (mul_eq_self (aleph0_le_continuum.trans hκ))

/-- The closed section bounds the size of the labels. -/
theorem lower : #X ≤ #(Space X) := mk_le_of_injective section_closed.injective

/-- Properties inherited by the closed section. -/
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

/-- A compact Fréchet–Urysohn base permits a diagonal selection in the product. -/
theorem frechet [CompactSpace X] [T2Space X] [SeqCompactSpace X] [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (Space X) := by
  refine ⟨fun s y hy ↦ ?_⟩
  let q := Collapse.mk (fibre X)
  have he : q '' (q ⁻¹' s) = s := image_preimage_eq s Collapse.surjective_mk
  obtain ⟨⟨x,z⟩,hz,rfl⟩ := (Collapse.isClosedMap_mk closed).closure_image_subset
    (q ⁻¹' s) (show y ∈ closure (q '' (q ⁻¹' s)) by rwa [he])
  obtain ⟨V,hv,hb⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  let A := fun n ↦ {u : X | ∃ t ∈ V n, q (u,t) ∈ s}
  have ha (n) : x ∈ closure (A n) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨⟨u,t⟩,h,h'⟩ := mem_closure_iff.mp hz (U ×ˢ V n) (ho.prod (hv n).2)
      ⟨hu,(hv n).1⟩
    exact ⟨u,h.1,t,h.2,h'⟩
  obtain ⟨u,m,hu,hm,hs⟩ := KnasterDowkerBouquet.diagonal A x ha
  choose t ht ht' using hs
  have hlim : Tendsto t atTop (𝓝 z) := by
    refine hb.toHasBasis.tendsto_right_iff.mpr fun i _ ↦ ?_
    filter_upwards [hm.eventually (eventually_ge_atTop i)] with n hn
    exact hb.antitone hn (ht n)
  exact ⟨fun n ↦ q (u n,t n),ht',
    (Collapse.continuous_mk.tendsto _).comp (hu.prodMk_nhds hlim)⟩

end TopologyByExample.KnasterQuotient
