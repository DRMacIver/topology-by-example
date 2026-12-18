/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ApexWedgeCover
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.SeparableProduct
public import TopologyByExample.Spaces.BetaNatCofiniteNat
public import TopologyByExample.Spaces.BetaNatFork
public import TopologyByExample.Spaces.BetaRealExt
public import TopologyByExample.Spaces.CoarseBetaSpace
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.DoubledBetaNat
public import TopologyByExample.Spaces.EnatDoubleArrow
public import TopologyByExample.Spaces.LeafBundle006
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.SparseTwin016
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.TreeOverBeta
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.SheetWedge
public import TopologyByExample.Theorems.ClopenFunctionSpaceTree
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle020
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.TinyBundle045

/-!
# Quotient fans and hedgehog wedges over rationally tilted sheets

Using the meagre, second-countable, metrizable dispersion-point space
`KnasterKuratowskiSheets.Sheets` in place of the Knaster–Kuratowski fan gives first-countable
meagre biconnected dispersion-point spaces across Lindelöf and non-Lindelöf regimes:

1. `SheetQuotient.Space X` collapses `X × {base}` in `X × Sheets`. Instantiated on `DoubleArrow`,
   `DoubleArrow × DoubleArrow`, and `AlexandroffDuplicateCantor.Space`, this gives three Lindelöf
   first-countable meagre dispersion-point spaces (`T₆ + sep`, `~T₅ + sep`, and `~T₅ + ~ccc`).
2. `SheetHedgehog.Space κ` equips the wedge of `κ` copies of `Sheets` at `base` with the hedgehog
   metric, yielding metrizable (hence `T₆` and first-countable) meagre non-Lindelöf non-ccc
   dispersion-point spaces of cardinalities `𝔠`, `2^𝔠`, and `> 2^𝔠`.
3. `SheetMixedWedge.Space κ` wedges `SheetQuotient.Space (DoubleArrow × DoubleArrow)` with
   `SheetHedgehog.Space κ` at their dispersion points, giving non-Lindelöf, non-ccc, normal,
   paracompact, non-completely-normal, first-countable, meagre dispersion-point spaces of
   cardinalities `𝔠`, `2^𝔠`, and `> 2^𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open TopologyByExample.KnasterKuratowskiSheets

namespace TopologyByExample

/-! ### 1. `SheetQuotient` -/

namespace SheetQuotient

local notation "S" => KnasterKuratowskiSheets.Sheets

/-- The punctured sheets (removing the dispersion point `base`). -/
abbrev P : Type := ↥(({base} : Set S)ᶜ)

theorem exists_other_sheetPt : ∃ s : S, s ≠ base := by
  by_contra h
  push Not at h
  have : Subsingleton S := ⟨fun a b ↦ (h a).trans (h b).symm⟩
  exact not_baireSpace inferInstance

/-- A fixed point of `Sheets` distinct from `base`. -/
def otherPt : S := exists_other_sheetPt.choose

theorem otherPt_ne_base : otherPt ≠ base := exists_other_sheetPt.choose_spec

instance : Nonempty P := ⟨⟨otherPt, otherPt_ne_base⟩⟩

/-- The collapsed base fibre `X × {base}`. -/
def fibre (X : Type*) : Set (X × S) := {z | z.2 = base}

/-- Quotient of `X × Sheets` obtained by collapsing `X × {base}` to a point. -/
abbrev Space (X : Type*) : Type _ := Collapse (fibre X)

/-- The dispersion point (collapsed base fibre) of `Space X`. -/
def apex {X : Type*} [Nonempty X] : Space X := Collapse.mk (fibre X) (Classical.arbitrary X, base)

variable {X : Type*} [TopologicalSpace X]

private theorem closed_fibre : IsClosed (fibre X) := isClosed_singleton.preimage continuous_snd

/-- A fixed level away from `base` is a closed copy of `X`. -/
theorem section_closed :
    IsClosedEmbedding (fun x : X ↦ Collapse.mk (fibre X) (x, otherPt)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (Collapse.continuous_mk.comp (continuous_id.prodMk continuous_const)) ?_
    ((Collapse.isClosedMap_mk closed_fibre).comp (f := fun x : X ↦ (x, otherPt)) ?_)
  · intro x y h
    exact congrArg Prod.fst (Collapse.eq_of_mk_eq_mk_of_notMem h otherPt_ne_base)
  · intro s hs
    rw [show (fun x : X ↦ (x, otherPt)) '' s = s ×ˢ {otherPt} by ext ⟨x, z⟩; simp [eq_comm]]
    exact hs.prod isClosed_singleton

/-- The product `X × P` embeds openly as the complement of `apex`. -/
theorem puncture :
    IsOpenEmbedding (fun z : X × P ↦ Collapse.mk (fibre X) (z.1, z.2.val)) := by
  let e : X × P ≃ₜ ↥((fibre X)ᶜ) :=
    { toFun := fun z ↦ ⟨(z.1, z.2.val), z.2.property⟩
      invFun := fun z ↦ (z.val.1, ⟨z.val.2, z.property⟩)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_fst.prodMk
        (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
      continuous_invFun := continuous_subtypeVal.fst.prodMk
        (continuous_subtypeVal.snd.subtype_mk _) }
  exact (Collapse.isOpenEmbedding_compl closed_fibre).comp e.isOpenEmbedding

theorem t1 [T1Space X] : T1Space (Space X) := Collapse.t1Space closed_fibre

theorem lindelof [CompactSpace X] : LindelofSpace (Space X) := by
  have : LindelofSpace (X × S) := lindelofSpace_prod_of_compactSpace_left
  infer_instance

theorem normal [CompactSpace X] [T2Space X] : NormalSpace (Space X) := by
  have : LindelofSpace (X × S) := lindelofSpace_prod_of_compactSpace_left
  exact Collapse.normalSpace closed_fibre

theorem firstCountable [CompactSpace X] [FirstCountableTopology X] :
    FirstCountableTopology (Space X) := by
  let q := Collapse.mk (fibre X)
  have hc : IsClosedMap q := Collapse.isClosedMap_mk closed_fibre
  constructor
  intro y
  obtain ⟨a, rfl⟩ := Collapse.surjective_mk y
  change IsCountablyGenerated (𝓝 (q a))
  rw [← map_comap_of_surjective (show Function.Surjective q from Collapse.surjective_mk) (𝓝 (q a)),
    hc.comap_nhds_eq Collapse.continuous_mk]
  by_cases ha : a ∈ fibre X
  · have he : q ⁻¹' {q a} = (Prod.snd : X × S → S) ⁻¹' {base} := by
      ext z
      exact ⟨fun h ↦ Collapse.mem_of_mk_eq_mk_of_mem h ha,
        fun h ↦ Collapse.mk_eq_mk_of_mem h ha⟩
    rw [he, ← isClosedMap_snd_of_compactSpace.comap_nhds_eq continuous_snd]
    infer_instance
  · have he : q ⁻¹' {q a} = {a} := by
      ext z
      exact ⟨fun h ↦ (Collapse.eq_of_mk_eq_mk_of_notMem h.symm ha).symm,
        fun h ↦ congrArg q h⟩
    rw [he, nhdsSet_singleton]
    infer_instance

theorem dispersion_point [Nonempty X] [TotallyDisconnectedSpace X] :
    IsTotallyDisconnected ({(apex : Space X)}ᶜ) ∧ PreconnectedSpace (Space X) := by
  let a := (Classical.arbitrary X, base)
  have ha : a ∈ fibre X := rfl
  have hpre : PreconnectedSpace (Space X) := by
    let f := fun (x : X) (z : S) ↦ Collapse.mk (fibre X) (x, z)
    have hu : (univ : Set (Space X)) = ⋃₀ (range fun x ↦ range (f x)) := by
      refine (eq_univ_of_forall fun y ↦ ?_).symm
      obtain ⟨⟨x, z⟩, rfl⟩ := Collapse.surjective_mk y
      exact mem_sUnion.mpr ⟨_, ⟨x, rfl⟩, z, rfl⟩
    refine ⟨?_⟩
    rw [hu]
    refine isPreconnected_sUnion (Collapse.mk (fibre X) a) _ ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact ⟨base, Collapse.mk_eq_mk_of_mem (show (x, base) ∈ fibre X from rfl) ha⟩
    · rintro _ ⟨x, rfl⟩
      exact isPreconnected_range
        (Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id))
  refine ⟨?_, hpre⟩
  rw [show ({(apex : Space X)}ᶜ) = range (Collapse.mk (fibre X) ∘
      (Subtype.val : ↥((fibre X)ᶜ) → X × S)) from (Collapse.range_compl ha).symm]
  apply (Collapse.isOpenEmbedding_compl closed_fibre).isEmbedding.isTotallyDisconnected_range.mpr
  have hPtd : TotallyDisconnectedSpace P := by
    have hbase_disp : IsTotallyDisconnected ({base}ᶜ : Set S) := by
      have ⟨p, hp⟩ := KnasterKuratowskiSheets.hasDispersionPoint.exists_point
      have hpb : p = base := by
        by_contra hne
        -- Every sheet contains `base` and is connected, so if `p ≠ base` then a sheet missing `p`
        -- (of another slope!) is nontrivial connected inside `{p}ᶜ`.
        obtain ⟨z, q, hz⟩ := exists_eq p
        let q' : ℚ := q + 1
        have hsub : range (fun w : KnasterKuratowskiFan ↦
            (⟨sheetPt w q', ⟨(w, q'), rfl⟩⟩ : S)) ⊆ ({p}ᶜ : Set S) := by
          rintro _ ⟨w, rfl⟩ hEq
          have h1 : sheetPt w q' = p.val := congrArg Subtype.val hEq
          have h2 : p.val.1 = w.val := (congrArg Prod.fst h1).symm
          have h3 : p.val.2 = (q' : ℝ) * dist w.val KnasterKuratowski.apex :=
            (congrArg Prod.snd h1).symm
          have hd : 0 < dist p.val.1 KnasterKuratowski.apex := dist_apex_pos hne
          rw [hz] at h3 h2
          simp only [sheetPt] at h3 h2
          rw [← h2] at h3
          have hqeq : (q : ℝ) = (q' : ℝ) :=
            mul_right_cancel₀ (by simpa only [ne_eq, dist_eq_zero, hz, sheetPt] using hd.ne') h3
          push_cast [q'] at hqeq
          linarith
        have hconn : IsPreconnected (range fun w : KnasterKuratowskiFan ↦
            (⟨sheetPt w q', ⟨(w, q'), rfl⟩⟩ : S)) := by
          have := KnasterKuratowskiFan.preconnectedSpace
          exact isPreconnected_range (Continuous.subtype_mk (by unfold sheetPt; fun_prop) _)
        have hss := hp _ hsub hconn
        obtain ⟨z₀, _, hz₀⟩ := exists_eq otherPt
        have hz₀ne : z₀ ≠ KnasterKuratowski.apexPt := fun h ↦ otherPt_ne_base (Subtype.ext (by
          rw [hz₀, h, sheetPt_apexPt]))
        have hmem1 : (⟨sheetPt KnasterKuratowski.apexPt q', ⟨(_, q'), rfl⟩⟩ : S) ∈
            range fun w : KnasterKuratowskiFan ↦
              (⟨sheetPt w q', ⟨(w, q'), rfl⟩⟩ : S) := ⟨_, rfl⟩
        have hmem2 : (⟨sheetPt z₀ q', ⟨(_, q'), rfl⟩⟩ : S) ∈
            range fun w : KnasterKuratowskiFan ↦
              (⟨sheetPt w q', ⟨(w, q'), rfl⟩⟩ : S) := ⟨_, rfl⟩
        have heq := congrArg (fun u : S ↦ u.val.1) (hss hmem1 hmem2)
        simp only [sheetPt] at heq
        exact hz₀ne (Subtype.ext heq.symm)
      exact hpb ▸ hp
    exact totallyDisconnectedSpace_subtype_iff.mpr hbase_disp
  let f : ↥((fibre X)ᶜ) → X × P := fun z ↦ (z.val.1, ⟨z.val.2, z.property⟩)
  have hf : Continuous f :=
    continuous_subtypeVal.fst.prodMk (continuous_subtypeVal.snd.subtype_mk _)
  refine ⟨isTotallyDisconnected_of_image hf.continuousOn ?_
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩
  exact fun a b h ↦ Subtype.ext (Prod.ext (congrArg (fun z : X × P ↦ z.1) h)
    (congrArg (fun z : X × P ↦ z.2.val) h))

theorem hasDispersionPoint [Nonempty X] [TotallyDisconnectedSpace X] :
    HasDispersionPoint (Space X) :=
  { toPreconnectedSpace := (dispersion_point (X := X)).2
    exists_point := ⟨apex, (dispersion_point (X := X)).1⟩ }

theorem ccc_iff :
    (∀ T : Set (Set X), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) → T.PairwiseDisjoint id → T.Countable) ↔
    (∀ T : Set (Set (Space X)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) :=
  ⟨fun h ↦ ccc_of_continuous_surjective Collapse.continuous_mk Collapse.surjective_mk
    (ccc_prod_of_separable_right h),
   fun h ↦ ccc_of_continuous_surjective continuous_fst
    (fun x ↦ ⟨(x, Classical.arbitrary P), rfl⟩) (ccc_of_isOpenEmbedding puncture h)⟩

theorem separable_iff : SeparableSpace X ↔ SeparableSpace (Space X) := by
  constructor
  · intro _
    exact Collapse.surjective_mk.denseRange.separableSpace Collapse.continuous_mk
  · intro _
    have : SeparableSpace (X × P) := puncture.separableSpace
    exact (show Function.Surjective (@Prod.fst X P) from
      fun x ↦ ⟨(x, Classical.arbitrary P), rfl⟩).denseRange.separableSpace continuous_fst

theorem isMeagre : IsMeagre (univ : Set (Space X)) := by
  have hPmeag : IsMeagre (univ : Set P) := by
    have h1 : IsMeagre (univ : Set S) := SheetWedge.firstCategory
    simpa only [preimage_univ] using h1.preimage_of_isOpenMap continuous_subtypeVal
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
  have hXPmeag : IsMeagre (univ : Set (X × P)) := by
    simpa only [preimage_univ] using hPmeag.preimage_of_isOpenMap
      (continuous_snd (X := X)) isOpenMap_snd
  have htip : IsNowhereDense (Collapse.mk (fibre X) '' fibre X) := by
    rw [(Collapse.isClosedMap_mk closed_fibre _ closed_fibre).isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
    obtain ⟨⟨x, z⟩, hz, rfl⟩ := interior_subset hy
    change z = base at hz; subst z
    let q := Collapse.mk (fibre X)
    let f (u : S) := q (x, u)
    have hf : Continuous f := Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id)
    have he : f ⁻¹' interior (q '' fibre X) = {base} := by
      refine Subset.antisymm (fun u hu ↦ ?_) (singleton_subset_iff.mpr hy)
      obtain ⟨v, hv, he⟩ := interior_subset (show q (x, u) ∈ interior (q '' fibre X) from hu)
      exact (show (x, u) ∈ fibre X from Collapse.mem_of_mk_eq_mk_of_mem he.symm hv)
    have ho : IsOpen ({base} : Set S) := he ▸ isOpen_interior.preimage hf
    have hall := (show IsClopen ({base} : Set S) from ⟨isClosed_singleton, ho⟩).eq_univ
      (singleton_nonempty _)
    exact otherPt_ne_base (mem_singleton_iff.mp (hall ▸ mem_univ otherPt))
  refine ((puncture.isEmbedding.isInducing.isMeagre_image hXPmeag).union
    htip.isMeagre).mono fun y _ ↦ ?_
  obtain ⟨⟨x, z⟩, rfl⟩ := Collapse.surjective_mk y
  by_cases hz : z = base
  · exact Or.inr ⟨(x, z), hz, rfl⟩
  · exact Or.inl ⟨(x, ⟨z, hz⟩), trivial, rfl⟩

theorem hereditarilyLindelof [HereditarilyLindelofSpace X] :
    HereditarilyLindelofSpace (Space X) := by
  have : HereditarilyLindelofSpace (X × S) :=
    SatW1.hereditarilyLindelofSpace_prod_of_secondCountable
  refine ⟨fun s _ ↦ ?_⟩
  let q := Collapse.mk (fibre X)
  have h := (HereditarilyLindelofSpace.isLindelof (q ⁻¹' s)).image
    (show Continuous q from Collapse.continuous_mk)
  rwa [image_preimage_eq s Collapse.surjective_mk] at h

theorem perfectlyNormal [CompactSpace X] [T2Space X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace (Space X) := by
  have : T1Space (Space X) := t1
  have : NormalSpace (Space X) := normal
  have : HereditarilyLindelofSpace (Space X) := hereditarilyLindelof
  refine ⟨fun {F} hF ↦ ?_⟩
  -- Every open set `U = Fᶜ` is `F_σ` by regularity + hereditary Lindelöfness.
  have hU : ∀ x ∈ Fᶜ, ∃ V : Set (Space X), IsOpen V ∧ x ∈ V ∧ closure V ⊆ Fᶜ := fun x hx ↦ by
    obtain ⟨K, ⟨hKn, hKc⟩, hKsub⟩ := (closed_nhds_basis x).mem_iff.mp (hF.isOpen_compl.mem_nhds hx)
    obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.mp hKn
    exact ⟨V, hVo, hxV, (closure_minimal hVK hKc).trans hKsub⟩
  choose V hVo hxV hVcl using hU
  have hL : IsLindelof Fᶜ := HereditarilyLindelofSpace.isLindelof Fᶜ
  obtain ⟨I, hIcnt, hIcov⟩ := hL.elim_countable_subcover (fun x : ↥(Fᶜ) ↦ V x.val x.property)
    (fun x ↦ hVo x.val x.property) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV x hx⟩)
  have heq : F = ⋂ x ∈ I, (closure (V x.val x.property))ᶜ := by
    ext y
    simp only [mem_iInter, mem_compl_iff]
    constructor
    · intro hyF x _ hcl
      exact hVcl x.val x.property hcl hyF
    · intro hall
      by_contra hyFc
      obtain ⟨x, hxI, hyVx⟩ := mem_iUnion₂.mp (hIcov hyFc)
      exact hall x hxI (subset_closure hyVx)
  rw [heq]
  exact IsGδ.biInter hIcnt fun x _ ↦ isClosed_closure.isOpen_compl.isGδ

theorem not_completelyNormal_of_not_perfectlyNormal (hn : ¬PerfectlyNormalSpace X) :
    ¬CompletelyNormalSpace (Space X) := by
  intro hcn
  have hnd : ¬DiscreteTopology P := by
    intro h
    let b : P := Classical.arbitrary P
    have ho := (isClosed_singleton (x := base)).isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap
      {b} (isOpen_discrete _)
    rw [image_singleton] at ho
    have he := (show IsClopen ({b.val} : Set S) from ⟨isClosed_singleton, ho⟩).eq_univ
      (singleton_nonempty _)
    exact b.property (mem_singleton_iff.mp (he ▸ mem_univ base)).symm
  exact not_completelyNormalSpace_prod_of_firstCountable hn hnd
    puncture.isEmbedding.isInducing.completelyNormalSpace

theorem not_completelyNormal_of_not_completelyNormal (hn : ¬CompletelyNormalSpace X) :
    ¬CompletelyNormalSpace (Space X) := fun _ ↦
  hn (section_closed.isInducing.completelyNormalSpace)

private theorem card_sheets : #S = 𝔠 := by
  apply le_antisymm
  · exact (mk_subtype_le _).trans (by simp [mk_prod, mk_real, continuum_mul_self])
  · have hinj : Function.Injective (fun z : KnasterKuratowskiFan ↦
        (⟨sheetPt z 0, ⟨(z, 0), rfl⟩⟩ : S)) := fun a b h ↦
      Subtype.ext (congrArg (fun u : S ↦ u.val.1) h)
    have hK : #KnasterKuratowskiFan = 𝔠 := by
      apply le_antisymm
      · exact (mk_subtype_le _).trans (by simp [mk_prod, mk_real, continuum_mul_self])
      · rw [← FanCardinality.punctured]
        exact mk_le_of_injective (f := fun z : PuncturedKnasterKuratowskiFan ↦
          (⟨z.val, Or.inr z.property⟩ : KnasterKuratowskiFan))
          (fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ) h))
    rw [← hK]
    exact mk_le_of_injective hinj

theorem card_eq_continuum {X : Type} [Nonempty X] (hX : #X ≤ 𝔠) :
    #(Space X) = 𝔠 := by
  apply le_antisymm
  · refine (mk_le_of_surjective Collapse.surjective_mk).trans ?_
    rw [mk_prod, lift_id, lift_id, card_sheets]
    exact mul_le_of_le aleph0_le_continuum hX le_rfl
  · rw [← card_sheets]
    let x₀ := Classical.arbitrary X
    have hinj : Function.Injective (fun z : S ↦ Collapse.mk (fibre X) (x₀, z)) := fun a b h ↦ by
      by_cases ha : a = base
      · subst ha
        exact (Collapse.mem_of_mk_eq_mk_of_mem h.symm rfl).symm
      · exact congrArg Prod.snd (Collapse.eq_of_mk_eq_mk_of_notMem h ha)
    exact mk_le_of_injective hinj

/-! #### Three Lindelöf instances (`8446`, `8282`, `8220`) -/

/-- Row `8446`: Lindelöf, separable, `T₆`, first-countable, meagre dispersion-point space. -/
abbrev DoubleArrowSpace : Type := Space DoubleArrow

/-- Row `8282`: Lindelöf, separable, `~T₅`, first-countable, meagre dispersion-point space. -/
abbrev DoubleArrowSqSpace : Type := Space (DoubleArrow × DoubleArrow)

/-- Row `8220`: Lindelöf, `~ccc`, `~T₅`, first-countable, meagre dispersion-point space. -/
abbrev AlexDupCantorSpace : Type := Space AlexandroffDuplicateCantor.Space

private theorem doubleArrow_card_le : #DoubleArrow ≤ 𝔠 := by
  have hsub : #DoubleArrow ≤ #(unitInterval ×ₗ Bool) := mk_subtype_le _
  have heq : #(unitInterval ×ₗ Bool) = #(unitInterval × Bool) :=
    Cardinal.mk_congr ofLex
  have hI : #(unitInterval) ≤ 𝔠 := (mk_subtype_le _).trans mk_real.le
  refine hsub.trans (heq.trans_le ?_)
  rw [mk_prod, lift_id, lift_id, mk_bool]
  exact mul_le_of_le aleph0_le_continuum hI
    ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans aleph0_le_continuum)

theorem doubleArrowSpace_card : #DoubleArrowSpace = 𝔠 := card_eq_continuum doubleArrow_card_le

theorem doubleArrowSpace_not_secondCountable : ¬SecondCountableTopology DoubleArrowSpace :=
  fun _ ↦ DoubleArrow.not_secondCountableTopology
    (section_closed (X := DoubleArrow)).isInducing.secondCountableTopology

theorem doubleArrowSpace_not_metrizable : ¬MetrizableSpace DoubleArrowSpace := by
  intro hm
  let _ : MetricSpace DoubleArrowSpace := TopologicalSpace.metrizableSpaceMetric DoubleArrowSpace
  have : SeparableSpace DoubleArrowSpace := (separable_iff (X := DoubleArrow)).mp inferInstance
  exact doubleArrowSpace_not_secondCountable
    (UniformSpace.secondCountable_of_separable DoubleArrowSpace)

theorem doubleArrowSqSpace_card : #DoubleArrowSqSpace = 𝔠 :=
  card_eq_continuum (by
    rw [mk_prod, lift_id]
    exact mul_le_of_le aleph0_le_continuum doubleArrow_card_le doubleArrow_card_le)

theorem doubleArrowSqSpace_not_t5 : ¬CompletelyNormalSpace DoubleArrowSqSpace :=
  not_completelyNormal_of_not_completelyNormal
    OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace

theorem alexDupCantorSpace_not_ccc :
    ¬(∀ T : Set (Set AlexDupCantorSpace), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := fun h ↦
  AlexandroffDuplicateCantor.not_countableChainCondition (ccc_iff.mpr h)

theorem alexDupCantorSpace_not_t5 : ¬CompletelyNormalSpace AlexDupCantorSpace := by
  apply not_completelyNormal_of_not_perfectlyNormal
  intro hpn
  apply AlexandroffDuplicateCantor.not_countableChainCondition
  intro T hTo hTd
  let U : Set AlexandroffDuplicateCantor.Space := ⋃₀ T
  have hUo : IsOpen U := isOpen_sUnion fun s hs ↦ (hTo s hs).1
  have hF : IsGδ Uᶜ := hUo.isClosed_compl.isGδ
  rw [isGδ_iff_eq_iInter_nat] at hF
  obtain ⟨W, hWo, hWeq⟩ := hF
  have hUeq : U = ⋃ n : ℕ, (W n)ᶜ := by
    rw [← compl_compl U, hWeq, compl_iInter]
  have hsub : T ⊆ ⋃ n : ℕ, {s ∈ T | (s ∩ (W n)ᶜ).Nonempty} := by
    intro s hs
    obtain ⟨_, ⟨x, hxs⟩⟩ := hTo s hs
    have hxU : x ∈ U := mem_sUnion.mpr ⟨s, hs, hxs⟩
    rw [hUeq] at hxU
    obtain ⟨n, hxn⟩ := mem_iUnion.mp hxU
    exact mem_iUnion.mpr ⟨n, hs, x, hxs, hxn⟩
  refine (countable_iUnion fun n ↦ ?_).mono hsub
  have hKc : IsCompact (W n)ᶜ := (hWo n).isClosed_compl.isCompact
  have hKcov : (W n)ᶜ ⊆ ⋃ s : T, s.val := by
    intro x hxn
    have hxU : x ∈ U := hUeq ▸ mem_iUnion.mpr ⟨n, hxn⟩
    obtain ⟨s, hsT, hxs⟩ := mem_sUnion.mp hxU
    exact mem_iUnion.mpr ⟨⟨s, hsT⟩, hxs⟩
  obtain ⟨F, hFcov⟩ := hKc.elim_finite_subcover (fun s : T ↦ s.val)
    (fun s ↦ (hTo s.val s.property).1) hKcov
  refine (F.finite_toSet.image Subtype.val).countable.mono fun s ⟨hsT, x, hxs, hxn⟩ ↦ ?_
  obtain ⟨t, htF, hxt⟩ := mem_iUnion₂.mp (hFcov hxn)
  have hst : t.val = s := by
    by_contra hne
    exact disjoint_left.mp (hTd t.property hsT hne) hxt hxs
  exact ⟨t, htF, hst⟩

theorem alexDupCantorSpace_card : #AlexDupCantorSpace = 𝔠 := by
  have : Nonempty AlexandroffDuplicateCantor.Space := AlexandroffDuplicateCantor.nonempty
  apply card_eq_continuum
  have hC : #(ℕ → Bool) = 𝔠 := by simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
      prod_const, lift_eq_id, id_eq, mk_eq_aleph0, two_power_aleph0]
  change #((ℕ → Bool) × Bool) ≤ 𝔠
  rw [mk_prod, lift_id, lift_id, hC, mk_bool]
  exact mul_le_of_le aleph0_le_continuum le_rfl
    ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans aleph0_le_continuum)

end SheetQuotient

/-! ### 2. `SheetHedgehog` (metrizable meagre non-Lindelöf dispersion-point spaces) -/

namespace SheetHedgehog

local notation "S" => KnasterKuratowskiSheets.Sheets

/-- Punctured sheets. -/
abbrev P : Type := SheetQuotient.P

/-- Hedgehog wedge of `κ` copies of `Sheets` glued at `base`. -/
abbrev Space (κ : Type) : Type := Option (κ × P)

/-- The common apex of the hedgehog. -/
def apex {κ : Type} : Space κ := none

/-- Inclusion of the `i`-th copy of `Sheets`. -/
def arm {κ : Type} (i : κ) (x : S) : Space κ :=
  if h : x = base then none else some (i, ⟨x, h⟩)

open Classical in
/-- Hedgehog distance on `Space κ`. -/
def hdist {κ : Type} : Space κ → Space κ → ℝ
  | none, none => 0
  | none, some (_, x) => dist x.val base
  | some (_, x), none => dist x.val base
  | some (i, x), some (j, y) =>
    if i = j then dist x.val y.val else dist x.val base + dist y.val base

theorem hdist_self {κ : Type} (p : Space κ) : hdist p p = 0 := by
  cases p with
  | none => rfl
  | some q => simp only [hdist, ↓reduceIte, dist_self]

theorem hdist_comm {κ : Type} (p q : Space κ) : hdist p q = hdist q p := by
  cases p with
  | none => cases q <;> simp [hdist]
  | some a =>
    cases q with
    | none => simp only [hdist]
    | some b =>
      simp only [hdist]
      by_cases h : a.1 = b.1
      · simp only [h, ↓reduceIte, dist_comm]
      · have h' : b.1 ≠ a.1 := Ne.symm h
        simp only [h, ↓reduceIte, h', add_comm]

theorem hdist_triangle {κ : Type} (p q r : Space κ) :
    hdist p r ≤ hdist p q + hdist q r := by
  cases p with
  | none =>
    cases q with
    | none => simp only [hdist, zero_add, Std.le_refl]
    | some b =>
      cases r with
      | none => simp only [hdist, nonneg_add_self_iff, dist_nonneg]
      | some c =>
        simp only [hdist]
        by_cases h : b.1 = c.1
        · simp only [h, ↓reduceIte]
          calc dist c.2.val base ≤ dist c.2.val b.2.val + dist b.2.val base := dist_triangle _ _ _
            _ = dist b.2.val base + dist b.2.val c.2.val := by
              rw [dist_comm c.2.val b.2.val, add_comm]
        · simp only [h, ↓reduceIte]; linarith [dist_nonneg (x := b.2.val) (y := base)]
  | some a =>
    cases q with
    | none =>
      cases r with
      | none => simp only [hdist, add_zero, Std.le_refl]
      | some c =>
        simp only [hdist]
        by_cases h : a.1 = c.1
        · simp only [h, ↓reduceIte]
          calc dist a.2.val c.2.val ≤ dist a.2.val base + dist base c.2.val := dist_triangle _ _ _
            _ = dist a.2.val base + dist c.2.val base := by rw [dist_comm base c.2.val]
        · simp only [h, ↓reduceIte, Std.le_refl]
    | some b =>
      cases r with
      | none =>
        simp only [hdist]
        by_cases h : a.1 = b.1
        · simp only [h, ↓reduceIte]; exact dist_triangle _ _ _
        · simp only [h, ↓reduceIte]; linarith [dist_nonneg (x := b.2.val) (y := base)]
      | some c =>
        simp only [hdist]
        by_cases hab : a.1 = b.1 <;> by_cases hbc : b.1 = c.1
        · have hac : a.1 = c.1 := hab.trans hbc
          simp only [ite_eq_left hab, ite_eq_left hbc, ite_eq_left hac]; exact dist_triangle _ _ _
        · have hac : a.1 ≠ c.1 := fun h ↦ hbc (hab.symm.trans h)
          simp only [ite_eq_left hab, ite_eq_right hbc, ite_eq_right hac]
          linarith [dist_triangle a.2.val b.2.val base]
        · have hac : a.1 ≠ c.1 := fun h ↦ hab (h.trans hbc.symm)
          simp only [ite_eq_right hab, ite_eq_left hbc, ite_eq_right hac]
          linarith [dist_triangle c.2.val b.2.val base, dist_comm b.2.val c.2.val]
        · by_cases hac : a.1 = c.1
          · simp only [ite_eq_right hab, ite_eq_right hbc, ite_eq_left hac]
            calc dist a.2.val c.2.val ≤ dist a.2.val base + dist base c.2.val := dist_triangle _ _ _
              _ = dist a.2.val base + dist c.2.val base := by rw [dist_comm base c.2.val]
              _ ≤ dist a.2.val base + dist b.2.val base +
                  (dist b.2.val base + dist c.2.val base) := by
                linarith [dist_nonneg (x := b.2.val) (y := base)]
          · simp only [ite_eq_right hab, ite_eq_right hbc, ite_eq_right hac]
            linarith [dist_nonneg (x := b.2.val) (y := base)]

theorem eq_of_hdist_eq_zero {κ : Type} {p q : Space κ} (h : hdist p q = 0) : p = q := by
  cases p with
  | none =>
    cases q with
    | none => rfl
    | some b =>
      simp only [hdist] at h
      exact (b.2.property (dist_eq_zero.mp h)).elim
  | some a =>
    cases q with
    | none =>
      simp only [hdist] at h
      exact (a.2.property (dist_eq_zero.mp h)).elim
    | some b =>
      simp only [hdist] at h
      by_cases hab : a.1 = b.1
      · simp only [hab, ↓reduceIte] at h
        exact congrArg some (Prod.ext hab (Subtype.ext (dist_eq_zero.mp h)))
      · simp only [hab, ↓reduceIte] at h
        have hpos : 0 < dist a.2.val base := _root_.dist_pos.mpr a.2.property
        have hnonneg : 0 ≤ dist b.2.val base := dist_nonneg
        linarith

instance instMetricSpace (κ : Type) : MetricSpace (Space κ) where
  dist := hdist
  dist_self := hdist_self
  dist_comm := hdist_comm
  dist_triangle := hdist_triangle
  eq_of_dist_eq_zero := @eq_of_hdist_eq_zero κ

instance instNonempty (κ : Type) : Nonempty (Space κ) := ⟨apex⟩

theorem isometry_arm {κ : Type} (i : κ) : Isometry (arm i) := by
  intro x y
  rw [edist_dist, edist_dist]
  congr 1
  change hdist (arm i x) (arm i y) = dist x y
  by_cases hx : x = base <;> by_cases hy : y = base
  · subst hx hy; simp only [hdist, arm, ↓reduceDIte, dist_self]
  · subst hx; simp only [hdist, arm, ↓reduceDIte, hy, dist_comm]
  · subst hy; simp only [hdist, arm, hx, ↓reduceDIte]
  · simp only [hdist, arm, hx, ↓reduceDIte, hy, ↓reduceIte]

private theorem isOpen_arm_punctured {κ : Type} (i : κ) :
    IsOpen {p : Space κ | ∃ x : P, p = some (i, x)} := by
  rw [Metric.isOpen_iff]
  rintro p ⟨x, rfl⟩
  refine ⟨dist x.val base, _root_.dist_pos.mpr x.property, fun q hq ↦ ?_⟩
  rw [Metric.mem_ball] at hq
  change hdist q (some (i, x)) < dist x.val base at hq
  cases q with
  | none => simp only [hdist, lt_self_iff_false] at hq
  | some b =>
    simp only [hdist] at hq
    by_cases hbi : b.1 = i
    · subst hbi; exact ⟨b.2, rfl⟩
    · simp only [hbi, ↓reduceIte] at hq
      linarith [dist_nonneg (x := b.2.val) (y := base)]

theorem isTotallyDisconnected_compl_apex {κ : Type} :
    IsTotallyDisconnected ({(apex : Space κ)}ᶜ : Set (Space κ)) := by
  intro T hT hTc p hp q hq
  cases p with
  | none => exact (hT hp rfl).elim
  | some a =>
    cases q with
    | none => exact (hT hq rfl).elim
    | some b =>
      have hsub : T ⊆ arm a.1 '' ({base}ᶜ : Set S) := by
        intro z hz
        cases z with
        | none => exact (hT hz rfl).elim
        | some c =>
          by_cases hca : c.1 = a.1
          · refine ⟨c.2.val, c.2.property, ?_⟩
            unfold arm
            rw [dite_eq_right (show c.2.val ≠ base from c.2.property)]
            exact congrArg some (Prod.ext hca.symm rfl)
          · let U : Set (Space κ) := {w | ∃ x : P, w = some (a.1, x)}
            let V : Set (Space κ) := {w | ∃ i ≠ a.1, ∃ x : P, w = some (i, x)}
            have hUo : IsOpen U := isOpen_arm_punctured a.1
            have hVo : IsOpen V := by
              have heq : V = ⋃ i : {i : κ // i ≠ a.1},
                  {w : Space κ | ∃ x : P, w = some (i.val, x)} := by ext w; simp only [ne_eq,
                      Subtype.exists, mem_compl_iff, mem_singleton_iff, Prod.exists, mem_ofPred_eq,
                      mem_iUnion, exists_prop, V]
              rw [heq]; exact isOpen_iUnion fun i ↦ isOpen_arm_punctured i.val
            have hcov : T ⊆ U ∪ V := fun w hw ↦ by
              cases w with
              | none => exact (hT hw rfl).elim
              | some d =>
                by_cases hda : d.1 = a.1
                · exact Or.inl ⟨d.2, congrArg some (Prod.ext hda rfl)⟩
                · exact Or.inr ⟨d.1, hda, d.2, rfl⟩
            obtain ⟨w, _, hwU, hwV⟩ := hTc U V hUo hVo hcov ⟨some a, hp, a.2, rfl⟩
              ⟨some c, hz, c.1, hca, c.2, rfl⟩
            obtain ⟨_, rfl⟩ := hwU
            obtain ⟨i, hia, _, hEq⟩ := hwV
            exact (hia (congrArg Prod.fst (Option.some.inj hEq)).symm).elim
      have hTD : IsTotallyDisconnected (arm a.1 '' ({base}ᶜ : Set S)) := by
        have hbase_disp : IsTotallyDisconnected ({base}ᶜ : Set S) := by
          have : TotallyDisconnectedSpace P := by
            have hdisp := (SheetQuotient.dispersion_point (X := Unit)).1
            have hopen := SheetQuotient.puncture (X := Unit)
            have h1 : IsTotallyDisconnected (range (fun z : Unit × P ↦
                Collapse.mk (SheetQuotient.fibre Unit) (z.1, z.2.val))) :=
              fun t ht hc ↦ hdisp t (ht.trans (by
                rintro _ ⟨⟨_, y⟩, rfl⟩ hEq
                have hm : ((), y.val) ∈ SheetQuotient.fibre Unit :=
                  Collapse.mem_of_mk_eq_mk_of_mem hEq rfl
                exact y.property hm)) hc
            have h2 := hopen.isEmbedding.isTotallyDisconnected_range.mp h1
            have : TotallyDisconnectedSpace (Unit × P) := h2
            refine ⟨isTotallyDisconnected_of_image (f := fun z : P ↦ ((), z))
              (continuous_const.prodMk continuous_id).continuousOn
              (fun _ _ h ↦ congrArg Prod.snd h)
              (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩
          exact totallyDisconnectedSpace_subtype_iff.mp this
        have hemb := (isometry_arm (κ := κ) a.1).isEmbedding
        intro A hA hAc x hx y hy
        have hpre_sub : arm a.1 ⁻¹' A ⊆ {base}ᶜ := fun u hu ↦ by
          obtain ⟨v, hv, hEq⟩ := hA hu
          exact (hemb.injective hEq) ▸ hv
        have himg : arm a.1 '' (arm a.1 ⁻¹' A) = A :=
          image_preimage_eq_iff.mpr (hA.trans (image_subset_range _ _))
        have hpre_c : IsPreconnected (arm a.1 ⁻¹' A) :=
          (hemb.isInducing.isPreconnected_image).mp (himg.symm ▸ hAc)
        obtain ⟨u, _, rfl⟩ := hA hx
        obtain ⟨v, _, rfl⟩ := hA hy
        exact congrArg (arm a.1) (hbase_disp _ hpre_sub hpre_c hx hy)
      exact hTD T hsub hTc hp hq

theorem hasDispersionPoint {κ : Type} [Nonempty κ] : HasDispersionPoint (Space κ) := by
  have hpre : PreconnectedSpace (Space κ) := by
    have huniv : (univ : Set (Space κ)) = ⋃ i : κ, range (arm i) := by
      ext p
      simp only [mem_univ, mem_iUnion, mem_range, true_iff]
      cases p with
      | none => exact ⟨Classical.arbitrary κ, base, by simp only [arm, ↓reduceDIte]⟩
      | some a =>
        refine ⟨a.1, a.2.val, ?_⟩
        unfold arm
        rw [dite_eq_right (show a.2.val ≠ base from a.2.property)]
    refine ⟨?_⟩
    rw [huniv]
    refine isPreconnected_iUnion ⟨apex, mem_iInter.mpr fun i ↦ ⟨base, by simp [arm, apex]⟩⟩
      fun i ↦ isPreconnected_range (isometry_arm i).continuous
  exact { toPreconnectedSpace := hpre, exists_point := ⟨apex, isTotallyDisconnected_compl_apex⟩ }

theorem isMeagre {κ : Type} [Nonempty κ] : IsMeagre (univ : Set (Space κ)) := by
  let F (q : ℚ) : Set (Space κ) :=
    {apex} ∪ {p | ∃ i : κ, ∃ x : P, p = some (i, x) ∧ x.val ∈ sheet q}
  have hcov : (univ : Set (Space κ)) ⊆ ⋃ q : ℚ, F q := fun p _ ↦ by
    cases p with
    | none => exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
    | some a =>
      have : a.2.val ∈ ⋃ q : ℚ, sheet q := by rw [iUnion_sheet]; trivial
      obtain ⟨q, hq⟩ := mem_iUnion.mp this
      exact mem_iUnion.mpr ⟨q, Or.inr ⟨a.1, a.2, rfl, hq⟩⟩
  have hFcl : ∀ q : ℚ, IsClosed (F q) := fun q ↦ by
    rw [← isOpen_compl_iff, Metric.isOpen_iff]
    intro p hp
    cases p with
    | none => exact (hp (Or.inl rfl)).elim
    | some a =>
      have hnot : a.2.val ∉ sheet q := fun h ↦ hp (Or.inr ⟨a.1, a.2, rfl, h⟩)
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (isClosed_sheet q).isOpen_compl a.2.val hnot
      refine ⟨min ε (dist a.2.val base), lt_min hε (_root_.dist_pos.mpr a.2.property),
        fun r hr ↦ ?_⟩
      rw [Metric.mem_ball] at hr
      have hr1 : hdist r (some a) < ε := lt_of_lt_of_le hr (min_le_left _ _)
      have hr2 : hdist r (some a) < dist a.2.val base := lt_of_lt_of_le hr (min_le_right _ _)
      cases r with
      | none => simp only [hdist, lt_self_iff_false] at hr2
      | some b =>
        simp only [hdist] at hr1 hr2
        by_cases hba : b.1 = a.1
        · simp only [hba, ↓reduceIte] at hr1
          rintro (hnone | ⟨i, x, hEq, hx⟩)
          · cases hnone
          · have hxb : x = b.2 := congrArg Prod.snd (Option.some.inj hEq.symm)
            exact hball (show b.2.val ∈ Metric.ball a.2.val ε from hr1) (hxb ▸ hx)
        · simp only [hba, ↓reduceIte] at hr2
          linarith [dist_nonneg (x := b.2.val) (y := base)]
  have hFnwd : ∀ q : ℚ, IsNowhereDense (F q) := fun q ↦ by
    rw [IsNowhereDense, (hFcl q).closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior p hp
    cases p with
    | none =>
      let i₀ := Classical.arbitrary κ
      have hsub : Metric.ball (base : S) ε ⊆ sheet q := fun x hx ↦ by
        have hmem : arm i₀ x ∈ F q := interior_subset (hball (by
          rw [Metric.mem_ball, show (none : Space κ) = arm i₀ base from by simp [arm]]
          have hd : dist (arm i₀ x) (arm i₀ base) = dist x base :=
            (isometry_arm i₀).dist_eq x base
          rw [hd]; exact hx))
        by_cases hxb : x = base
        · subst hxb; simp only [sheet, base, sheetPt, KnasterKuratowski.apexPt, Rat.cast_zero,
            dist_self, mul_zero, mem_ofPred_eq]
        · rcases hmem with hnone | ⟨_, y, hEq, hy⟩
          · simp only [apex, arm, hxb, ↓reduceDIte, mem_singleton_iff, reduceCtorEq] at hnone
          · simp only [arm, hxb, ↓reduceDIte] at hEq
            have hyx : y.val = x := congrArg (fun u : κ × P ↦ u.2.val) (Option.some.inj hEq.symm)
            exact hyx ▸ hy
      have hbase_int : base ∈ interior (sheet q) :=
        mem_interior.mpr ⟨Metric.ball base ε, hsub, Metric.isOpen_ball, Metric.mem_ball_self hε⟩
      rw [interior_sheet q] at hbase_int
      exact hbase_int
    | some a =>
      have hsub : Metric.ball a.2.val (min ε (dist a.2.val base)) ⊆ sheet q := fun x hx ↦ by
        have hxb : x ≠ base := fun h ↦ by
          rw [h, Metric.mem_ball, dist_comm] at hx
          exact lt_irrefl _ (lt_of_lt_of_le hx (min_le_right _ _))
        have hmem : arm a.1 x ∈ F q := interior_subset (hball (by
          rw [Metric.mem_ball,
            show (some a : Space κ) = arm a.1 a.2.val from by
              unfold arm; rw [dite_eq_right (show a.2.val ≠ base from a.2.property)]]
          rw [(isometry_arm a.1).dist_eq x a.2.val]
          exact lt_of_lt_of_le hx (min_le_left _ _)))
        rcases hmem with hnone | ⟨_, y, hEq, hy⟩
        · simp only [apex, arm, hxb, ↓reduceDIte, mem_singleton_iff, reduceCtorEq] at hnone
        · simp only [arm, hxb, ↓reduceDIte] at hEq
          have hyx : y.val = x := congrArg (fun u : κ × P ↦ u.2.val) (Option.some.inj hEq.symm)
          exact hyx ▸ hy
      have ha_int : a.2.val ∈ interior (sheet q) :=
        mem_interior.mpr ⟨Metric.ball a.2.val (min ε (dist a.2.val base)), hsub, Metric.isOpen_ball,
          Metric.mem_ball_self (lt_min hε (_root_.dist_pos.mpr a.2.property))⟩
      rw [interior_sheet q] at ha_int
      exact ha_int
  exact (isMeagre_iUnion fun q : ℚ ↦ (hFnwd q).isMeagre).mono hcov

theorem not_ccc {κ : Type} [Uncountable κ] :
    ¬(∀ T : Set (Set (Space κ)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := by
  intro hccc
  let U (i : κ) : Set (Space κ) := {p | ∃ x : P, p = some (i, x)}
  have hinj : Function.Injective U := fun i j h ↦ by
    have hmem : some (i, Classical.arbitrary P) ∈ U j := h ▸ ⟨Classical.arbitrary P, rfl⟩
    obtain ⟨_, hEq⟩ := hmem
    exact congrArg Prod.fst (Option.some.inj hEq)
  have hcnt := hccc (range U)
    (by rintro _ ⟨i, rfl⟩; exact ⟨isOpen_arm_punctured i, some (i, Classical.arbitrary P), _, rfl⟩)
    (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      have hij : i ≠ j := fun h ↦ hne (by rw [h])
      refine disjoint_left.mpr ?_
      rintro _ ⟨_, rfl⟩ ⟨_, hEq⟩
      exact hij (congrArg Prod.fst (Option.some.inj hEq)))
  have : Countable (range U) := hcnt.to_subtype
  have : Countable κ :=
    Function.Injective.countable (f := fun i : κ ↦ (⟨U i, mem_range_self i⟩ : range U))
      (fun _ _ h ↦ hinj (congrArg Subtype.val h))
  exact not_countable_univ (α := κ) (Set.to_countable Set.univ)

theorem card_eq {κ : Type} (hκ : 𝔠 ≤ #κ) : #(Space κ) = #κ := by
  have hinf : ℵ₀ ≤ #κ := aleph0_le_continuum.trans hκ
  have hP : #P ≤ 𝔠 := (mk_subtype_le _).trans (by
    exact (mk_subtype_le _).trans (by simp [mk_prod, mk_real, continuum_mul_self]))
  apply le_antisymm
  · change #(Option (κ × P)) ≤ #κ
    rw [mk_option, mk_prod, lift_id, lift_id]
    exact add_le_of_le hinf (mul_le_of_le hinf le_rfl (hP.trans hκ)) (one_le_aleph0.trans hinf)
  · exact mk_le_of_injective (f := fun i : κ ↦ (some (i, Classical.arbitrary P) : Space κ))
      fun _ _ h ↦ congrArg Prod.fst (Option.some.inj h)

theorem card_reals : #(Space ℝ) = 𝔠 := (card_eq mk_real.ge).trans mk_real

theorem card_power : #(Space (Set ℝ)) = 2 ^ 𝔠 := by
  rw [card_eq (by rw [mk_set, mk_real]; exact (cantor 𝔠).le), mk_set, mk_real]

theorem not_card_le_two_to_c : ¬(#(Space (Set (Set ℝ))) ≤ 2 ^ 𝔠) := by
  rw [card_eq (by rw [mk_set, mk_set, mk_real]; exact (cantor 𝔠).le.trans (cantor (2 ^ 𝔠)).le),
    mk_set, mk_set, mk_real]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

end SheetHedgehog

/-! ### 3. `SheetMixedWedge` (`~L`, `~T₅`, first-countable, meagre dispersion-point spaces) -/

namespace SheetMixedWedge

/-- Left summand of the mixed wedge: the double-arrow-square sheet quotient. -/
abbrev Left : Type := SheetQuotient.DoubleArrowSqSpace

/-- Right summand of the mixed wedge: the `κ`-arm sheet hedgehog. -/
abbrev Right (κ : Type) : Type := SheetHedgehog.Space κ

/-- Gluing point in the left summand. -/
def aPt : Unit → Left := fun _ ↦ SheetQuotient.apex

/-- Gluing point in the right summand. -/
def bPt (κ : Type) : Unit → Right κ := fun _ ↦ SheetHedgehog.apex

/-- Wedge of `SheetQuotient (DoubleArrow × DoubleArrow)` and `SheetHedgehog κ` at their
dispersion points. -/
abbrev Space (κ : Type) : Type := ApexWedge aPt (bPt κ)

instance instNonempty (κ : Type) : Nonempty (Space κ) := ⟨ApexWedge.left (aPt ())⟩

private theorem a_inj : Function.Injective aPt := fun _ _ _ ↦ rfl
private theorem b_inj (κ : Type) : Function.Injective (bPt κ) := fun _ _ _ ↦ rfl

private theorem a_closed : ∀ s : Set Unit, IsClosed (aPt '' s) := fun s ↦ by
  have : T1Space Left := SheetQuotient.t1
  exact (Set.toFinite s).image aPt |>.isClosed

private theorem b_closed (κ : Type) : ∀ s : Set Unit, IsClosed (bPt κ '' s) := fun s ↦
  (Set.toFinite s).image (bPt κ) |>.isClosed

theorem t2 (κ : Type) : T2Space (Space κ) := by
  have : T1Space Left := SheetQuotient.t1
  have : NormalSpace Left := SheetQuotient.normal
  have hclL := ApexWedge.closed_left (a := aPt) (b := bPt κ) (b_inj κ) (b_closed κ)
  have hclR := ApexWedge.closed_right (a := aPt) (b := bPt κ) a_inj (b_inj κ) a_closed
  -- `Space κ` is a closed image of `Left ⊕ Right κ` (or direct T2 separation by cases).
  constructor
  intro p q hpq
  let mid : Space κ := ApexWedge.left (aPt ())
  have hopenL : ∀ U : Set Left, IsOpen U → aPt () ∉ U →
      IsOpen (ApexWedge.left '' U : Set (Space κ)) := by
    intro U hUo hnot
    rw [ApexWedge.open_iff]
    refine ⟨by rwa [preimage_image_eq U (fun _ _ ↦ ApexWedge.left.inj)], ?_⟩
    have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹' (ApexWedge.left '' U) = ∅ := by
      ext y
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro x hxU hEq
      obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) x y).mp hEq
      exact hnot hxU
    rw [heq]; exact isOpen_empty
  have hopenR : ∀ V : Set (Right κ), IsOpen V → bPt κ () ∉ V →
      IsOpen (ApexWedge.right '' V : Set (Space κ)) := by
    intro V hVo hnot
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rwa [preimage_image_eq V (ApexWedge.right_injective a_inj (b_inj κ))]⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹' (ApexWedge.right '' V) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y hyV hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) x y).mp hEq.symm
      exact hnot hyV
    rw [heq]; exact isOpen_empty
  have hopenMid : ∀ (U : Set Left) (V : Set (Right κ)), IsOpen U → IsOpen V →
      aPt () ∈ U → bPt κ () ∈ V →
      IsOpen (ApexWedge.left '' U ∪ ApexWedge.right '' V : Set (Space κ)) := by
    intro U V hUo hVo hU hV
    rw [ApexWedge.open_iff, preimage_union, preimage_union]
    have h1 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' (ApexWedge.left '' U) = U :=
      preimage_image_eq U (fun _ _ ↦ ApexWedge.left.inj)
    have h2 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' (ApexWedge.right '' V) = V :=
      preimage_image_eq V (ApexWedge.right_injective a_inj (b_inj κ))
    have h3 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' (ApexWedge.right '' V) = {aPt ()} := by
      ext x; simp only [mem_preimage, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨y, _, hEq⟩
        obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) x y).mp hEq.symm; rfl
      · rintro rfl; exact ⟨bPt κ (), hV, ApexWedge.glue (b_inj κ) ()⟩
    have h4 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' (ApexWedge.left '' U) = {bPt κ ()} := by
      ext y; simp only [mem_preimage, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨x, _, hEq⟩
        obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) x y).mp hEq; rfl
      · rintro rfl; exact ⟨aPt (), hU, (ApexWedge.glue (b_inj κ) ()).symm⟩
    rw [h1, h2, h3, h4, union_eq_left.mpr (singleton_subset_iff.mpr hU),
      union_eq_right.mpr (singleton_subset_iff.mpr hV)]
    exact ⟨hUo, hVo⟩
  cases p with
  | left x₁ =>
    cases q with
    | left x₂ =>
      have hx : x₁ ≠ x₂ := fun h ↦ hpq (by rw [h])
      obtain ⟨U₁, U₂, hU₁o, hU₂o, hx₁, hx₂, hdisj⟩ := t2_separation hx
      by_cases ha1 : aPt () ∈ U₁
      · have ha2 : aPt () ∉ U₂ := fun h ↦ disjoint_left.mp hdisj ha1 h
        refine ⟨ApexWedge.left '' U₁ ∪ ApexWedge.right '' Set.univ, ApexWedge.left '' U₂,
          hopenMid U₁ Set.univ hU₁o isOpen_univ ha1 trivial, hopenL U₂ hU₂o ha2,
          Or.inl ⟨x₁, hx₁, rfl⟩, ⟨x₂, hx₂, rfl⟩, disjoint_left.mpr ?_⟩
        rintro _ (⟨u, hu, rfl⟩ | ⟨v, _, rfl⟩) ⟨w, hw, hEq⟩
        · exact disjoint_left.mp hdisj hu (ApexWedge.left.inj hEq ▸ hw)
        · obtain ⟨_, hwa, _⟩ := (ApexWedge.cross (b_inj κ) w v).mp hEq
          exact ha2 (hwa ▸ hw)
      · by_cases ha2 : aPt () ∈ U₂
        · refine ⟨ApexWedge.left '' U₁, ApexWedge.left '' U₂ ∪ ApexWedge.right '' Set.univ,
            hopenL U₁ hU₁o ha1, hopenMid U₂ Set.univ hU₂o isOpen_univ ha2 trivial,
            ⟨x₁, hx₁, rfl⟩, Or.inl ⟨x₂, hx₂, rfl⟩, disjoint_left.mpr ?_⟩
          rintro _ ⟨u, hu, rfl⟩ (⟨w, hw, hEq⟩ | ⟨v, _, hEq⟩)
          · exact disjoint_left.mp hdisj hu (ApexWedge.left.inj hEq ▸ hw)
          · obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm
            exact ha1 hu
        · refine ⟨ApexWedge.left '' U₁, ApexWedge.left '' U₂, hopenL U₁ hU₁o ha1,
            hopenL U₂ hU₂o ha2, ⟨x₁, hx₁, rfl⟩, ⟨x₂, hx₂, rfl⟩, disjoint_left.mpr ?_⟩
          rintro _ ⟨u, hu, rfl⟩ ⟨w, hw, hEq⟩
          exact disjoint_left.mp hdisj hu (ApexWedge.left.inj hEq ▸ hw)
    | extra y₂ hy₂ =>
      have hyb : y₂ ≠ bPt κ () := fun h ↦ hy₂ ⟨(), h.symm⟩
      obtain ⟨V₁, V₂, hV₁o, hV₂o, hb1, hy2, hdisj⟩ := t2_separation hyb.symm
      have hnb : bPt κ () ∉ V₂ := fun h ↦ disjoint_left.mp hdisj hb1 h
      refine ⟨ApexWedge.left '' Set.univ ∪ ApexWedge.right '' V₁, ApexWedge.right '' V₂,
        hopenMid Set.univ V₁ isOpen_univ hV₁o trivial hb1, hopenR V₂ hV₂o hnb,
        Or.inl ⟨x₁, trivial, rfl⟩, ⟨y₂, hy2, by simp [ApexWedge.right, hy₂]⟩, disjoint_left.mpr ?_⟩
      rintro _ (⟨u, _, rfl⟩ | ⟨v, hv, rfl⟩) ⟨w, hw, hEq⟩
      · obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u w).mp hEq.symm
        exact hnb hw
      · exact disjoint_left.mp hdisj hv ((ApexWedge.right_injective a_inj (b_inj κ) hEq) ▸ hw)
  | extra y₁ hy₁ =>
    have hyb : y₁ ≠ bPt κ () := fun h ↦ hy₁ ⟨(), h.symm⟩
    cases q with
    | left x₂ =>
      obtain ⟨V₁, V₂, hV₁o, hV₂o, hy1, hb2, hdisj⟩ := t2_separation hyb
      have hnb : bPt κ () ∉ V₁ := fun h ↦ disjoint_left.mp hdisj h hb2
      refine ⟨ApexWedge.right '' V₁, ApexWedge.left '' Set.univ ∪ ApexWedge.right '' V₂,
        hopenR V₁ hV₁o hnb, hopenMid Set.univ V₂ isOpen_univ hV₂o trivial hb2,
        ⟨y₁, hy1, by simp [ApexWedge.right, hy₁]⟩, Or.inl ⟨x₂, trivial, rfl⟩, disjoint_left.mpr ?_⟩
      rintro _ ⟨w, hw, rfl⟩ (⟨u, _, hEq⟩ | ⟨v, hv, hEq⟩)
      · obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u w).mp hEq
        exact hnb hw
      · exact disjoint_left.mp hdisj hw ((ApexWedge.right_injective a_inj (b_inj κ) hEq) ▸ hv)
    | extra y₂ hy₂ =>
      have hy : y₁ ≠ y₂ := fun h ↦ hpq (by subst h; rfl)
      obtain ⟨V₁, V₂, hV₁o, hV₂o, hy1, hy2, hdisj⟩ := t2_separation hy
      have hV₁' := hV₁o.sdiff (isClosed_singleton (x := bPt κ ()))
      have hV₂' := hV₂o.sdiff (isClosed_singleton (x := bPt κ ()))
      have hyb2 : y₂ ≠ bPt κ () := fun h ↦ hy₂ ⟨(), h.symm⟩
      refine ⟨ApexWedge.right '' (V₁ \ {bPt κ ()}), ApexWedge.right '' (V₂ \ {bPt κ ()}),
        hopenR _ hV₁' (fun h ↦ h.2 rfl), hopenR _ hV₂' (fun h ↦ h.2 rfl),
        ⟨y₁, ⟨hy1, hyb⟩, by simp only [ApexWedge.right, hy₁, ↓reduceDIte]⟩,
        ⟨y₂, ⟨hy2, hyb2⟩, by simp only [ApexWedge.right, hy₂, ↓reduceDIte]⟩, disjoint_left.mpr ?_⟩
      rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, hEq⟩
      exact disjoint_left.mp hdisj hu.1 ((ApexWedge.right_injective a_inj (b_inj κ) hEq) ▸ hv.1)

theorem paracompact (κ : Type) : ParacompactSpace (Space κ) := by
  have : T1Space Left := SheetQuotient.t1
  have : LindelofSpace Left := SheetQuotient.lindelof
  have : NormalSpace Left := SheetQuotient.normal
  have : ParacompactSpace Left := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact ApexWedge.paracompact a_inj (b_inj κ) a_closed (b_closed κ)

theorem normal (κ : Type) : NormalSpace (Space κ) := by
  have : T2Space (Space κ) := t2 κ
  have : ParacompactSpace (Space κ) := paracompact κ
  infer_instance

theorem firstCountable (κ : Type) : FirstCountableTopology (Space κ) := by
  have : FirstCountableTopology Left := SheetQuotient.firstCountable
  have : T1Space Left := SheetQuotient.t1
  constructor
  intro p
  cases p with
  | left x =>
    by_cases hx : x = aPt ()
    · subst hx
      obtain ⟨U, hU⟩ := (𝓝 (aPt ())).exists_antitone_basis
      obtain ⟨V, hV⟩ := (𝓝 (bPt κ ())).exists_antitone_basis
      refine Filter.HasCountableBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True)
        (s := fun n : ℕ ↦
          ApexWedge.left '' interior (U n) ∪ ApexWedge.right '' interior (V n))
        ⟨⟨fun S ↦ ?_⟩, Set.to_countable _⟩
      constructor
      · intro hS
        obtain ⟨W, hWS, hWo, hmemW⟩ := mem_nhds_iff.mp hS
        have h1 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' W ∈ 𝓝 (aPt ()) :=
          (ApexWedge.open_iff.mp hWo).1.mem_nhds hmemW
        have h2 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' W ∈ 𝓝 (bPt κ ()) :=
          (ApexWedge.open_iff.mp hWo).2.mem_nhds (by
            change ApexWedge.right (bPt κ ()) ∈ W
            rw [ApexWedge.glue (b_inj κ) ()]; exact hmemW)
        obtain ⟨n₁, _, hn₁⟩ := hU.toHasBasis.mem_iff.mp h1
        obtain ⟨n₂, _, hn₂⟩ := hV.toHasBasis.mem_iff.mp h2
        refine ⟨max n₁ n₂, trivial, ?_⟩
        rintro _ (⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩)
        · exact hWS (hn₁ (hU.antitone (le_max_left n₁ n₂) (interior_subset hu)))
        · exact hWS (hn₂ (hV.antitone (le_max_right n₁ n₂) (interior_subset hv)))
      · rintro ⟨n, _, hsub⟩
        have hUo : IsOpen (interior (U n)) := isOpen_interior
        have hVo : IsOpen (interior (V n)) := isOpen_interior
        have haU : aPt () ∈ interior (U n) := mem_interior_iff_mem_nhds.mpr (hU.mem n)
        have hbV : bPt κ () ∈ interior (V n) := mem_interior_iff_mem_nhds.mpr (hV.mem n)
        have hWo : IsOpen (ApexWedge.left '' interior (U n) ∪
            ApexWedge.right '' interior (V n) : Set (Space κ)) := by
          rw [ApexWedge.open_iff, preimage_union, preimage_union]
          have h1 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' (ApexWedge.left '' interior (U n)) =
              interior (U n) := preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)
          have h2 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹'
              (ApexWedge.right '' interior (V n)) = interior (V n) :=
            preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))
          have h3 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹'
              (ApexWedge.right '' interior (V n)) = {aPt ()} := by
            ext z; simp only [mem_preimage, mem_image, mem_singleton_iff]
            constructor
            · rintro ⟨y, _, hEq⟩
              obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) z y).mp hEq.symm; rfl
            · rintro rfl; exact ⟨bPt κ (), hbV, ApexWedge.glue (b_inj κ) ()⟩
          have h4 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹'
              (ApexWedge.left '' interior (U n)) = {bPt κ ()} := by
            ext z; simp only [mem_preimage, mem_image, mem_singleton_iff]
            constructor
            · rintro ⟨u, _, hEq⟩
              obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u z).mp hEq; rfl
            · rintro rfl; exact ⟨aPt (), haU, (ApexWedge.glue (b_inj κ) ()).symm⟩
          rw [h1, h2, h3, h4, union_eq_left.mpr (singleton_subset_iff.mpr haU),
            union_eq_right.mpr (singleton_subset_iff.mpr hbV)]
          exact ⟨hUo, hVo⟩
        exact mem_of_superset (hWo.mem_nhds (Or.inl ⟨aPt (), haU, rfl⟩)) hsub
    · have hopen : IsOpen (ApexWedge.left '' ({aPt ()}ᶜ : Set Left) : Set (Space κ)) := by
        rw [ApexWedge.open_iff]
        refine ⟨by rw [preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)]
                   exact isClosed_singleton.isOpen_compl, ?_⟩
        have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹'
            (ApexWedge.left '' ({aPt ()}ᶜ : Set Left)) = ∅ := by
          ext y; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
            not_and, mem_compl_iff, mem_singleton_iff]
          intro u hu hEq
          obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u y).mp hEq
          exact hu rfl
        rw [heq]; exact isOpen_empty
      have hemb : IsOpenEmbedding (ApexWedge.left (a := aPt) (b := bPt κ) ∘
          (Subtype.val : ↥({aPt ()}ᶜ : Set Left) → Left)) :=
        ⟨(ApexWedge.closed_left (b_inj κ) (b_closed κ)).isEmbedding.comp IsEmbedding.subtypeVal,
          by rwa [range_comp, Subtype.range_val]⟩
      have hmap := hemb.map_nhds_eq (⟨x, hx⟩ : ↥({aPt ()}ᶜ : Set Left))
      change Filter.map _ (𝓝 (⟨x, hx⟩ : ↥({aPt ()}ᶜ : Set Left))) = 𝓝 (ApexWedge.left x) at hmap
      rw [← hmap]
      infer_instance
  | extra y hy =>
    have hyb : y ≠ bPt κ () := fun h ↦ hy ⟨(), h.symm⟩
    have hopen : IsOpen (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ)) : Set (Space κ)) := by
      rw [ApexWedge.open_iff]
      refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                     exact isClosed_singleton.isOpen_compl⟩
      have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹'
          (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))) = ∅ := by
        ext u; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
          not_and, mem_compl_iff, mem_singleton_iff]
        intro v hv hEq
        obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm
        exact hv rfl
      rw [heq]; exact isOpen_empty
    have hemb : IsOpenEmbedding (ApexWedge.right (a := aPt) (b := bPt κ) ∘
        (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) :=
      ⟨(ApexWedge.closed_right a_inj (b_inj κ) a_closed).isEmbedding.comp IsEmbedding.subtypeVal,
        by rwa [range_comp, Subtype.range_val]⟩
    have hmap := hemb.map_nhds_eq (⟨y, hyb⟩ : ↥({bPt κ ()}ᶜ : Set (Right κ)))
    have hpt : (ApexWedge.right (a := aPt) (b := bPt κ) ∘
        (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) ⟨y, hyb⟩ =
        ApexWedge.extra y hy := by
      change ApexWedge.right y = ApexWedge.extra y hy
      simp only [ApexWedge.right, hy, ↓reduceDIte]
    rw [hpt] at hmap
    rw [← hmap]
    infer_instance

theorem hasDispersionPoint {κ : Type} [Nonempty κ] : HasDispersionPoint (Space κ) := by
  have : PreconnectedSpace Left :=
    (SheetQuotient.dispersion_point (X := DoubleArrow × DoubleArrow)).2
  have : PreconnectedSpace (Right κ) :=
    (SheetHedgehog.hasDispersionPoint (κ := κ)).toPreconnectedSpace
  have hpre : PreconnectedSpace (Space κ) := ApexWedge.preconnected (b_inj κ)
  refine { toPreconnectedSpace := hpre, exists_point := ⟨ApexWedge.left (aPt ()), ?_⟩ }
  have : T1Space Left := SheetQuotient.t1
  let UL : Set (Space κ) := ApexWedge.left '' ({aPt ()}ᶜ : Set Left)
  let UR : Set (Space κ) := ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))
  have hULo : IsOpen UL := by
    rw [ApexWedge.open_iff]
    refine ⟨by rw [preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)]
               exact isClosed_singleton.isOpen_compl, ?_⟩
    have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹' UL = ∅ := by
      ext y; simp only [UL, mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro u hu hEq
      obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u y).mp hEq
      exact hu rfl
    rw [heq]; exact isOpen_empty
  have hURo : IsOpen UR := by
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                   exact isClosed_singleton.isOpen_compl⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹' UR = ∅ := by
      ext u; simp only [UR, mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro v hv hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm
      exact hv rfl
    rw [heq]; exact isOpen_empty
  have hdisj : Disjoint UL UR := by
    rw [Set.disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, hEq⟩
    obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm
    exact hu rfl
  have hcov : ({ApexWedge.left (aPt ())}ᶜ : Set (Space κ)) ⊆ UL ∪ UR := by
    intro p hp
    cases p with
    | left x =>
      exact Or.inl ⟨x, fun hx ↦ hp (by rw [mem_singleton_iff.mp hx]; rfl), rfl⟩
    | extra y hy =>
      exact Or.inr ⟨y, fun h ↦ hy ⟨(), h.symm⟩, by simp only [ApexWedge.right, hy, ↓reduceDIte]⟩
  have hL : IsTotallyDisconnected ({aPt ()}ᶜ : Set Left) :=
    (SheetQuotient.dispersion_point (X := DoubleArrow × DoubleArrow)).1
  have hR : IsTotallyDisconnected ({bPt κ ()}ᶜ : Set (Right κ)) :=
    SheetHedgehog.isTotallyDisconnected_compl_apex
  intro T hT hTc p hp q hq
  have hTcov : T ⊆ UL ∪ UR := hT.trans hcov
  rcases hTcov hp with hpL | hpR
  · have hTL : T ⊆ UL := fun z hz ↦ by
      rcases hTcov hz with hzL | hzR
      · exact hzL
      · obtain ⟨w, _, hwL, hwR⟩ := hTc UL UR hULo hURo hTcov ⟨p, hp, hpL⟩ ⟨z, hz, hzR⟩
        exact (disjoint_left.mp hdisj hwL hwR).elim
    have hemb := (ApexWedge.closed_left (a := aPt) (b := bPt κ) (b_inj κ) (b_closed κ)).isEmbedding
    have hpre_sub : ApexWedge.left ⁻¹' T ⊆ {aPt ()}ᶜ := fun u hu ↦ by
      obtain ⟨v, hv, hEq⟩ := hTL hu; exact (ApexWedge.left.inj hEq) ▸ hv
    have himg : ApexWedge.left '' (ApexWedge.left ⁻¹' T) = T :=
      image_preimage_eq_iff.mpr (hTL.trans (image_subset_range _ _))
    have hpre_c : IsPreconnected (ApexWedge.left ⁻¹' T) :=
      hemb.isInducing.isPreconnected_image.mp (himg.symm ▸ hTc)
    obtain ⟨u, _, rfl⟩ := hTL hp
    obtain ⟨v, _, rfl⟩ := hTL hq
    exact congrArg ApexWedge.left (hL _ hpre_sub hpre_c hp hq)
  · have hTR : T ⊆ UR := fun z hz ↦ by
      rcases hTcov hz with hzL | hzR
      · obtain ⟨w, _, hwL, hwR⟩ := hTc UL UR hULo hURo hTcov ⟨z, hz, hzL⟩ ⟨p, hp, hpR⟩
        exact (disjoint_left.mp hdisj hwL hwR).elim
      · exact hzR
    have hemb := (ApexWedge.closed_right (a := aPt) (b := bPt κ) a_inj (b_inj κ)
      a_closed).isEmbedding
    have hpre_sub : ApexWedge.right ⁻¹' T ⊆ {bPt κ ()}ᶜ := fun u hu ↦ by
      obtain ⟨v, hv, hEq⟩ := hTR hu
      exact (ApexWedge.right_injective a_inj (b_inj κ) hEq) ▸ hv
    have himg : ApexWedge.right '' (ApexWedge.right ⁻¹' T) = T :=
      image_preimage_eq_iff.mpr (hTR.trans (image_subset_range _ _))
    have hpre_c : IsPreconnected (ApexWedge.right ⁻¹' T) :=
      hemb.isInducing.isPreconnected_image.mp (himg.symm ▸ hTc)
    obtain ⟨u, _, rfl⟩ := hTR hp
    obtain ⟨v, _, rfl⟩ := hTR hq
    exact congrArg ApexWedge.right (hR _ hpre_sub hpre_c hp hq)

theorem isMeagre {κ : Type} [Nonempty κ] : IsMeagre (univ : Set (Space κ)) := by
  have : T1Space Left := SheetQuotient.t1
  have hULo : IsOpen (ApexWedge.left '' ({aPt ()}ᶜ : Set Left) : Set (Space κ)) := by
    rw [ApexWedge.open_iff]
    refine ⟨by rw [preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)]
               exact isClosed_singleton.isOpen_compl, ?_⟩
    have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹'
        (ApexWedge.left '' ({aPt ()}ᶜ : Set Left)) = ∅ := by
      ext y; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro u hu hEq; obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u y).mp hEq; exact hu rfl
    rw [heq]; exact isOpen_empty
  have hURo : IsOpen (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ)) : Set (Space κ)) := by
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                   exact isClosed_singleton.isOpen_compl⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹'
        (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))) = ∅ := by
      ext u; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro v hv hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hv rfl
    rw [heq]; exact isOpen_empty
  have hembL : IsOpenEmbedding (ApexWedge.left (a := aPt) (b := bPt κ) ∘
      (Subtype.val : ↥({aPt ()}ᶜ : Set Left) → Left)) :=
    ⟨(ApexWedge.closed_left (b_inj κ) (b_closed κ)).isEmbedding.comp IsEmbedding.subtypeVal,
      by rwa [range_comp, Subtype.range_val]⟩
  have hembR : IsOpenEmbedding (ApexWedge.right (a := aPt) (b := bPt κ) ∘
      (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) :=
    ⟨(ApexWedge.closed_right a_inj (b_inj κ) a_closed).isEmbedding.comp IsEmbedding.subtypeVal,
      by rwa [range_comp, Subtype.range_val]⟩
  have hLm : IsMeagre (univ : Set ↥({aPt ()}ᶜ : Set Left)) := by
    have h1 : IsMeagre (univ : Set Left) := SheetQuotient.isMeagre
    simpa only [preimage_univ] using h1.preimage_of_isOpenMap continuous_subtypeVal
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
  have hRm : IsMeagre (univ : Set ↥({bPt κ ()}ᶜ : Set (Right κ))) := by
    have h1 : IsMeagre (univ : Set (Right κ)) := SheetHedgehog.isMeagre
    simpa only [preimage_univ] using h1.preimage_of_isOpenMap continuous_subtypeVal
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
  have hmid : IsNowhereDense ({ApexWedge.left (aPt ())} : Set (Space κ)) := by
    have : T2Space (Space κ) := t2 κ
    rw [isClosed_singleton.isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
    have hp' : p = ApexWedge.left (aPt ()) := interior_subset hp
    subst hp'
    have ho : IsOpen ({ApexWedge.left (aPt ())} : Set (Space κ)) := by
      have heq : interior ({ApexWedge.left (aPt ())} : Set (Space κ)) = {ApexWedge.left (aPt ())} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hp)
      exact heq ▸ isOpen_interior
    have hcl : IsClopen ({ApexWedge.left (aPt ())} : Set (Space κ)) := ⟨isClosed_singleton, ho⟩
    have : PreconnectedSpace (Space κ) := (hasDispersionPoint (κ := κ)).toPreconnectedSpace
    have hall := hcl.eq_univ (singleton_nonempty _)
    have hmem : ApexWedge.right (a := aPt) (b := bPt κ)
        (some (Classical.arbitrary κ, ⟨SheetQuotient.otherPt, SheetQuotient.otherPt_ne_base⟩)) ∈
        ({ApexWedge.left (aPt ())} : Set (Space κ)) := hall ▸ mem_univ _
    obtain ⟨_, _, hEq⟩ := (ApexWedge.cross (b_inj κ) _ _).mp hmem.symm
    cases hEq
  refine (((hembL.isEmbedding.isInducing.isMeagre_image hLm).union
    (hembR.isEmbedding.isInducing.isMeagre_image hRm)).union hmid.isMeagre).mono fun p _ ↦ ?_
  cases p with
  | left x =>
    by_cases hx : x = aPt ()
    · exact Or.inr (by rw [hx]; rfl)
    · exact Or.inl (Or.inl ⟨⟨x, hx⟩, trivial, rfl⟩)
  | extra y hy =>
    refine Or.inl (Or.inr ⟨⟨y, fun h ↦ hy ⟨(), h.symm⟩⟩, trivial, ?_⟩)
    change ApexWedge.right y = ApexWedge.extra y hy
    simp only [ApexWedge.right, hy, ↓reduceDIte]

theorem not_completelyNormal (κ : Type) : ¬CompletelyNormalSpace (Space κ) := fun _ ↦
  SheetQuotient.doubleArrowSqSpace_not_t5
    (ApexWedge.closed_left (a := aPt) (b := bPt κ) (b_inj κ)
      (b_closed κ)).isInducing.completelyNormalSpace

theorem not_ccc {κ : Type} [Uncountable κ] :
    ¬(∀ T : Set (Set (Space κ)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := by
  intro hccc
  have hURo : IsOpen (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ)) : Set (Space κ)) := by
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                   exact isClosed_singleton.isOpen_compl⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹'
        (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))) = ∅ := by
      ext u; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro v hv hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hv rfl
    rw [heq]; exact isOpen_empty
  have hembR : IsOpenEmbedding (ApexWedge.right (a := aPt) (b := bPt κ) ∘
      (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) :=
    ⟨(ApexWedge.closed_right a_inj (b_inj κ) a_closed).isEmbedding.comp IsEmbedding.subtypeVal,
      by rwa [range_comp, Subtype.range_val]⟩
  have hRccc := ccc_of_isOpenEmbedding hembR hccc
  apply SheetHedgehog.not_ccc (κ := κ)
  intro T hTo hTd
  let T' : Set (Set ↥({bPt κ ()}ᶜ : Set (Right κ))) :=
    (fun s : Set (Right κ) ↦ Subtype.val ⁻¹' s) '' T
  -- Actually `Space κ` has `SheetHedgehog.Space κ \ {apex}` openly embedded, and all open arms
  -- of `SheetHedgehog.Space κ` lie inside `{apex}ᶜ`!
  -- Wait: simpler: apply `hRccc` directly to the open arms of `SheetHedgehog.Space κ`!
  have h1 : (⋃ s ∈ T, if s = {SheetHedgehog.apex} then ∅ else s) ⊆ Set.univ := subset_univ _
  let T0 : Set (Set (Right κ)) := {s ∈ T | (s \ {SheetHedgehog.apex}).Nonempty}
  let T1 : Set (Set (Right κ)) := {s ∈ T | s ⊆ {SheetHedgehog.apex}}
  have hTcov : T ⊆ T0 ∪ T1 := fun s hs ↦ by
    by_cases hne : (s \ {SheetHedgehog.apex}).Nonempty
    · exact Or.inl ⟨hs, hne⟩
    · right; refine ⟨hs, fun x hxs ↦ ?_⟩
      by_contra hxa; exact hne ⟨x, hxs, hxa⟩
  have hT1 : T1.Subsingleton := fun s1 h1 s2 h2 ↦ by
    by_contra hne
    obtain ⟨_, ⟨x1, hx1⟩⟩ := hTo s1 h1.1
    obtain ⟨_, ⟨x2, hx2⟩⟩ := hTo s2 h2.1
    have e1 : x1 = SheetHedgehog.apex := h1.2 hx1
    have e2 : x2 = SheetHedgehog.apex := h2.2 hx2
    exact disjoint_left.mp (hTd h1.1 h2.1 hne) (e1 ▸ hx1) (e2 ▸ hx2)
  have hT0 : T0.Countable := by
    let g : T0 → Set ↥({bPt κ ()}ᶜ : Set (Right κ)) := fun s ↦ Subtype.val ⁻¹' s.val
    have hginj : Function.Injective g := fun s1 s2 h ↦ Subtype.ext (by
      by_contra hne
      obtain ⟨x, hxs, hxa⟩ := s1.property.2
      have hx1 : (⟨x, hxa⟩ : ↥({bPt κ ()}ᶜ : Set (Right κ))) ∈ g s1 := hxs
      have hx2 : (⟨x, hxa⟩ : ↥({bPt κ ()}ᶜ : Set (Right κ))) ∈ g s2 := h ▸ hx1
      exact disjoint_left.mp (hTd s1.property.1 s2.property.1 hne) hx1 hx2)
    have hcnt := hRccc (range g)
      (by rintro _ ⟨s, rfl⟩
          obtain ⟨x, hxs, hxa⟩ := s.property.2
          exact ⟨(hTo s.val s.property.1).1.preimage continuous_subtypeVal, ⟨x, hxa⟩, hxs⟩)
      (by rintro _ ⟨s1, rfl⟩ _ ⟨s2, rfl⟩ hne
          exact (hTd s1.property.1 s2.property.1 fun h ↦
            hne (congrArg g (Subtype.ext h))).preimage _)
    exact countable_coe_iff.mp ((countable_coe_iff.mpr hcnt).of_equiv _
      (Equiv.ofInjective g hginj).symm)
  exact (hT0.union hT1.countable).mono hTcov

theorem not_lindelof {κ : Type} [Uncountable κ] : ¬LindelofSpace (Space κ) := by
  intro hL
  have hclR := ApexWedge.closed_right (a := aPt) (b := bPt κ) a_inj (b_inj κ) a_closed
  have hR : LindelofSpace (Right κ) := by
    refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
    have hRcl : IsLindelof (range (ApexWedge.right (a := aPt) (b := bPt κ))) :=
      hclR.isClosed_range.isLindelof
    have hopen : ∀ i, ∃ V : Set (Space κ), IsOpen V ∧ ApexWedge.right ⁻¹' V = U i := fun i ↦
      isOpen_induced_iff.mp (hclR.isInducing.eq_induced ▸ hUo i)
    choose V hVo hVeq using hopen
    obtain ⟨I, hIcnt, hIcov⟩ := hRcl.elim_countable_subcover V hVo (fun p hp ↦ by
      obtain ⟨y, rfl⟩ := hp
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ y))
      exact mem_iUnion.mpr ⟨i, by rw [← mem_preimage, hVeq i]; exact hi⟩)
    refine ⟨I, hIcnt, fun y _ ↦ ?_⟩
    obtain ⟨i, hiI, hyV⟩ := mem_iUnion₂.mp (hIcov ⟨y, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, hiI, by rw [← hVeq i]; exact hyV⟩
  have : SeparableSpace (Right κ) := by
    have hball : ∀ n : ℕ, ∃ C : Set (Right κ), C.Countable ∧
        (univ : Set (Right κ)) ⊆ ⋃ x ∈ C, Metric.ball x (1 / ((n : ℝ) + 1)) := fun n ↦ by
      obtain ⟨I, hIcnt, hIcov⟩ := isLindelof_univ.elim_countable_subcover
        (fun x : Right κ ↦ Metric.ball x (1 / ((n : ℝ) + 1)))
        (fun _ ↦ Metric.isOpen_ball)
        (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by positivity)⟩)
      exact ⟨I, hIcnt, hIcov⟩
    choose C hCcnt hCcov using hball
    refine ⟨⟨⋃ n, C n, countable_iUnion hCcnt, fun x ↦ ?_⟩⟩
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨y, hyC, hxy⟩ := mem_iUnion₂.mp (hCcov n (mem_univ x))
    exact ⟨y, mem_iUnion.mpr ⟨n, hyC⟩, (Metric.mem_ball.mp hxy).trans hn⟩
  exact SheetHedgehog.not_ccc (κ := κ) fun T hTo hTd ↦ by
    obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (Right κ)
    have hhit : ∀ s : T, ∃ d : D, d.val ∈ s.val := fun s ↦ by
      obtain ⟨d, hd⟩ := hDdense.inter_open_nonempty s.val (hTo s.val s.property).1
        (hTo s.val s.property).2
      exact ⟨⟨d, hd.2⟩, hd.1⟩
    choose f hf using hhit
    have hfinj : Function.Injective f := fun s1 s2 hEq ↦ Subtype.ext (by
      by_contra hne
      exact disjoint_left.mp (hTd s1.property s2.property hne) (hf s1) (hEq ▸ hf s2))
    have : Countable D := hDcnt.to_subtype
    exact countable_coe_iff.mp (Function.Injective.countable hfinj)

theorem card_eq {κ : Type} (hκ : 𝔠 ≤ #κ) : #(Space κ) = #κ := by
  apply le_antisymm
  · have hsurj : Function.Surjective (Sum.elim (ApexWedge.left (a := aPt) (b := bPt κ))
        ApexWedge.right) := fun z ↦ by
      rcases (show z ∈ (range ApexWedge.left ∪ range ApexWedge.right : Set (Space κ)) by
        rw [ApexWedge.cover]; trivial) with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact ⟨.inl x, rfl⟩
      · exact ⟨.inr y, rfl⟩
    refine (mk_le_of_surjective hsurj).trans ?_
    rw [mk_sum, lift_id, lift_id, SheetQuotient.doubleArrowSqSpace_card, SheetHedgehog.card_eq hκ]
    exact add_le_of_le (aleph0_le_continuum.trans hκ) hκ le_rfl
  · rw [← SheetHedgehog.card_eq hκ]
    exact mk_le_of_injective (ApexWedge.right_injective a_inj (b_inj κ))

theorem card_reals : #(Space ℝ) = 𝔠 := (card_eq mk_real.ge).trans mk_real

theorem card_power : #(Space (Set ℝ)) = 2 ^ 𝔠 := by
  rw [card_eq (by rw [mk_set, mk_real]; exact (cantor 𝔠).le), mk_set, mk_real]

theorem not_card_le_two_to_c : ¬(#(Space (Set (Set ℝ))) ≤ 2 ^ 𝔠) := by
  rw [card_eq (by rw [mk_set, mk_set, mk_real]; exact (cantor 𝔠).le.trans (cantor (2 ^ 𝔠)).le),
    mk_set, mk_set, mk_real]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

end SheetMixedWedge

/-! ### 4. `SheetPerfectWedge` (`~metrizable`, `~L`, `T₆`, first-countable, meagre) -/

namespace SheetPerfectWedge

/-- Left summand of the perfectly normal wedge: the double-arrow sheet quotient. -/
abbrev Left : Type := SheetQuotient.DoubleArrowSpace

/-- Right summand of the perfectly normal wedge: the `κ`-arm sheet hedgehog. -/
abbrev Right (κ : Type) : Type := SheetHedgehog.Space κ

/-- Gluing point in the left summand. -/
def aPt : Unit → Left := fun _ ↦ SheetQuotient.apex

/-- Gluing point in the right summand. -/
def bPt (κ : Type) : Unit → Right κ := fun _ ↦ SheetHedgehog.apex

/-- Wedge of `SheetQuotient DoubleArrow` and `SheetHedgehog κ` at their dispersion points. -/
abbrev Space (κ : Type) : Type := ApexWedge aPt (bPt κ)

instance instNonempty (κ : Type) : Nonempty (Space κ) := ⟨ApexWedge.left (aPt ())⟩

private theorem a_inj : Function.Injective aPt := fun _ _ _ ↦ rfl
private theorem b_inj (κ : Type) : Function.Injective (bPt κ) := fun _ _ _ ↦ rfl

private theorem a_closed : ∀ s : Set Unit, IsClosed (aPt '' s) := fun s ↦ by
  have : T1Space Left := SheetQuotient.t1
  exact (Set.toFinite s).image aPt |>.isClosed

private theorem b_closed (κ : Type) : ∀ s : Set Unit, IsClosed (bPt κ '' s) := fun s ↦
  (Set.toFinite s).image (bPt κ) |>.isClosed

theorem t1 (κ : Type) : T1Space (Space κ) := by
  have : T1Space Left := SheetQuotient.t1
  constructor
  intro p
  rw [← isOpen_compl_iff, ApexWedge.open_iff]
  have hL : IsClosed (ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' {p}) := by
    by_cases hp : p ∈ range (ApexWedge.left (a := aPt) (b := bPt κ))
    · obtain ⟨x, rfl⟩ := hp
      have heq : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' {ApexWedge.left x} = {x} := by
        ext z; simp only [mem_preimage, mem_singleton_iff, ApexWedge.left.injEq]
      rw [heq]; exact isClosed_singleton
    · have heq : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' {p} = ∅ := by
        ext z; simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
        intro h; exact hp ⟨z, h⟩
      rw [heq]; exact isClosed_empty
  have hR : IsClosed (ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' {p}) := by
    by_cases hp : p ∈ range (ApexWedge.right (a := aPt) (b := bPt κ))
    · obtain ⟨y, rfl⟩ := hp
      have heq : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' {ApexWedge.right y} = {y} := by
        ext z; simp only [mem_preimage, mem_singleton_iff,
            (ApexWedge.right_injective a_inj (b_inj κ)).eq_iff]
      rw [heq]; exact isClosed_singleton
    · have heq : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' {p} = ∅ := by
        ext z; simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
        intro h; exact hp ⟨z, h⟩
      rw [heq]; exact isClosed_empty
  exact ⟨hL.isOpen_compl, hR.isOpen_compl⟩

theorem perfectlyNormal (κ : Type) : PerfectlyNormalSpace (Space κ) := by
  have : PerfectlyNormalSpace Left := SheetQuotient.perfectlyNormal
  exact ApexWedge.perfectlyNormal a_inj (b_inj κ) a_closed (b_closed κ)

theorem paracompact (κ : Type) : ParacompactSpace (Space κ) := by
  have : T1Space Left := SheetQuotient.t1
  have : LindelofSpace Left := SheetQuotient.lindelof
  have : NormalSpace Left := SheetQuotient.normal
  have : ParacompactSpace Left := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact ApexWedge.paracompact a_inj (b_inj κ) a_closed (b_closed κ)

theorem not_metrizable (κ : Type) : ¬MetrizableSpace (Space κ) := fun _ ↦
  SheetQuotient.doubleArrowSpace_not_metrizable
    (ApexWedge.closed_left (a := aPt) (b := bPt κ) (b_inj κ)
      (b_closed κ)).isEmbedding.metrizableSpace

theorem firstCountable (κ : Type) : FirstCountableTopology (Space κ) := by
  have : FirstCountableTopology Left := SheetQuotient.firstCountable
  have : T1Space Left := SheetQuotient.t1
  constructor
  intro p
  cases p with
  | left x =>
    by_cases hx : x = aPt ()
    · subst hx
      obtain ⟨U, hU⟩ := (𝓝 (aPt ())).exists_antitone_basis
      obtain ⟨V, hV⟩ := (𝓝 (bPt κ ())).exists_antitone_basis
      refine Filter.HasCountableBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True)
        (s := fun n : ℕ ↦
          ApexWedge.left '' interior (U n) ∪ ApexWedge.right '' interior (V n))
        ⟨⟨fun S ↦ ?_⟩, Set.to_countable _⟩
      constructor
      · intro hS
        obtain ⟨W, hWS, hWo, hmemW⟩ := mem_nhds_iff.mp hS
        have h1 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' W ∈ 𝓝 (aPt ()) :=
          (ApexWedge.open_iff.mp hWo).1.mem_nhds hmemW
        have h2 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹' W ∈ 𝓝 (bPt κ ()) :=
          (ApexWedge.open_iff.mp hWo).2.mem_nhds (by
            change ApexWedge.right (bPt κ ()) ∈ W
            rw [ApexWedge.glue (b_inj κ) ()]; exact hmemW)
        obtain ⟨n₁, _, hn₁⟩ := hU.toHasBasis.mem_iff.mp h1
        obtain ⟨n₂, _, hn₂⟩ := hV.toHasBasis.mem_iff.mp h2
        refine ⟨max n₁ n₂, trivial, ?_⟩
        rintro _ (⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩)
        · exact hWS (hn₁ (hU.antitone (le_max_left n₁ n₂) (interior_subset hu)))
        · exact hWS (hn₂ (hV.antitone (le_max_right n₁ n₂) (interior_subset hv)))
      · rintro ⟨n, _, hsub⟩
        have hUo : IsOpen (interior (U n)) := isOpen_interior
        have hVo : IsOpen (interior (V n)) := isOpen_interior
        have haU : aPt () ∈ interior (U n) := mem_interior_iff_mem_nhds.mpr (hU.mem n)
        have hbV : bPt κ () ∈ interior (V n) := mem_interior_iff_mem_nhds.mpr (hV.mem n)
        have hWo : IsOpen (ApexWedge.left '' interior (U n) ∪
            ApexWedge.right '' interior (V n) : Set (Space κ)) := by
          rw [ApexWedge.open_iff, preimage_union, preimage_union]
          have h1 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹' (ApexWedge.left '' interior (U n)) =
              interior (U n) := preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)
          have h2 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹'
              (ApexWedge.right '' interior (V n)) = interior (V n) :=
            preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))
          have h3 : ApexWedge.left (a := aPt) (b := bPt κ) ⁻¹'
              (ApexWedge.right '' interior (V n)) = {aPt ()} := by
            ext z; simp only [mem_preimage, mem_image, mem_singleton_iff]
            constructor
            · rintro ⟨y, _, hEq⟩
              obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) z y).mp hEq.symm; rfl
            · rintro rfl; exact ⟨bPt κ (), hbV, ApexWedge.glue (b_inj κ) ()⟩
          have h4 : ApexWedge.right (a := aPt) (b := bPt κ) ⁻¹'
              (ApexWedge.left '' interior (U n)) = {bPt κ ()} := by
            ext z; simp only [mem_preimage, mem_image, mem_singleton_iff]
            constructor
            · rintro ⟨u, _, hEq⟩
              obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u z).mp hEq; rfl
            · rintro rfl; exact ⟨aPt (), haU, (ApexWedge.glue (b_inj κ) ()).symm⟩
          rw [h1, h2, h3, h4, union_eq_left.mpr (singleton_subset_iff.mpr haU),
            union_eq_right.mpr (singleton_subset_iff.mpr hbV)]
          exact ⟨hUo, hVo⟩
        exact mem_of_superset (hWo.mem_nhds (Or.inl ⟨aPt (), haU, rfl⟩)) hsub
    · have hopen : IsOpen (ApexWedge.left '' ({aPt ()}ᶜ : Set Left) : Set (Space κ)) := by
        rw [ApexWedge.open_iff]
        refine ⟨by rw [preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)]
                   exact isClosed_singleton.isOpen_compl, ?_⟩
        have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹'
            (ApexWedge.left '' ({aPt ()}ᶜ : Set Left)) = ∅ := by
          ext y; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
            not_and, mem_compl_iff, mem_singleton_iff]
          intro u hu hEq; obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u y).mp hEq; exact hu rfl
        rw [heq]; exact isOpen_empty
      have hemb : IsOpenEmbedding (ApexWedge.left (a := aPt) (b := bPt κ) ∘
          (Subtype.val : ↥({aPt ()}ᶜ : Set Left) → Left)) :=
        ⟨(ApexWedge.closed_left (b_inj κ) (b_closed κ)).isEmbedding.comp IsEmbedding.subtypeVal,
          by rwa [range_comp, Subtype.range_val]⟩
      have hmap := hemb.map_nhds_eq (⟨x, hx⟩ : ↥({aPt ()}ᶜ : Set Left))
      change Filter.map _ (𝓝 (⟨x, hx⟩ : ↥({aPt ()}ᶜ : Set Left))) = 𝓝 (ApexWedge.left x) at hmap
      rw [← hmap]; infer_instance
  | extra y hy =>
    have hyb : y ≠ bPt κ () := fun h ↦ hy ⟨(), h.symm⟩
    have hopen : IsOpen (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ)) : Set (Space κ)) := by
      rw [ApexWedge.open_iff]
      refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                     exact isClosed_singleton.isOpen_compl⟩
      have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹'
          (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))) = ∅ := by
        ext u; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
          not_and, mem_compl_iff, mem_singleton_iff]
        intro v hv hEq
        obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hv rfl
      rw [heq]; exact isOpen_empty
    have hemb : IsOpenEmbedding (ApexWedge.right (a := aPt) (b := bPt κ) ∘
        (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) :=
      ⟨(ApexWedge.closed_right a_inj (b_inj κ) a_closed).isEmbedding.comp IsEmbedding.subtypeVal,
        by rwa [range_comp, Subtype.range_val]⟩
    have hmap := hemb.map_nhds_eq (⟨y, hyb⟩ : ↥({bPt κ ()}ᶜ : Set (Right κ)))
    have hpt : (ApexWedge.right (a := aPt) (b := bPt κ) ∘
        (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) ⟨y, hyb⟩ =
        ApexWedge.extra y hy := by
      change ApexWedge.right y = ApexWedge.extra y hy; simp only [ApexWedge.right, hy, ↓reduceDIte]
    rw [hpt] at hmap; rw [← hmap]; infer_instance

theorem hasDispersionPoint {κ : Type} [Nonempty κ] : HasDispersionPoint (Space κ) := by
  have : PreconnectedSpace Left := (SheetQuotient.dispersion_point (X := DoubleArrow)).2
  have : PreconnectedSpace (Right κ) :=
    (SheetHedgehog.hasDispersionPoint (κ := κ)).toPreconnectedSpace
  have hpre : PreconnectedSpace (Space κ) := ApexWedge.preconnected (b_inj κ)
  refine { toPreconnectedSpace := hpre, exists_point := ⟨ApexWedge.left (aPt ()), ?_⟩ }
  have : T1Space Left := SheetQuotient.t1
  let UL : Set (Space κ) := ApexWedge.left '' ({aPt ()}ᶜ : Set Left)
  let UR : Set (Space κ) := ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))
  have hULo : IsOpen UL := by
    rw [ApexWedge.open_iff]
    refine ⟨by rw [preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)]
               exact isClosed_singleton.isOpen_compl, ?_⟩
    have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹' UL = ∅ := by
      ext y; simp only [UL, mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro u hu hEq; obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u y).mp hEq; exact hu rfl
    rw [heq]; exact isOpen_empty
  have hURo : IsOpen UR := by
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                   exact isClosed_singleton.isOpen_compl⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹' UR = ∅ := by
      ext u; simp only [UR, mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro v hv hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hv rfl
    rw [heq]; exact isOpen_empty
  have hdisj : Disjoint UL UR := by
    rw [Set.disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ ⟨v, _, hEq⟩
    obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hu rfl
  have hcov : ({ApexWedge.left (aPt ())}ᶜ : Set (Space κ)) ⊆ UL ∪ UR := by
    intro p hp
    cases p with
    | left x => exact Or.inl ⟨x, fun hx ↦ hp (by rw [mem_singleton_iff.mp hx]; rfl), rfl⟩
    | extra y hy => exact Or.inr ⟨y, fun h ↦ hy ⟨(), h.symm⟩, by simp [ApexWedge.right, hy]⟩
  have hL : IsTotallyDisconnected ({aPt ()}ᶜ : Set Left) :=
    (SheetQuotient.dispersion_point (X := DoubleArrow)).1
  have hR : IsTotallyDisconnected ({bPt κ ()}ᶜ : Set (Right κ)) :=
    SheetHedgehog.isTotallyDisconnected_compl_apex
  intro T hT hTc p hp q hq
  have hTcov : T ⊆ UL ∪ UR := hT.trans hcov
  rcases hTcov hp with hpL | hpR
  · have hTL : T ⊆ UL := fun z hz ↦ by
      rcases hTcov hz with hzL | hzR
      · exact hzL
      · obtain ⟨w, _, hwL, hwR⟩ := hTc UL UR hULo hURo hTcov ⟨p, hp, hpL⟩ ⟨z, hz, hzR⟩
        exact (disjoint_left.mp hdisj hwL hwR).elim
    have hemb := (ApexWedge.closed_left (a := aPt) (b := bPt κ) (b_inj κ) (b_closed κ)).isEmbedding
    have hpre_sub : ApexWedge.left ⁻¹' T ⊆ {aPt ()}ᶜ := fun u hu ↦ by
      obtain ⟨v, hv, hEq⟩ := hTL hu; exact (ApexWedge.left.inj hEq) ▸ hv
    have himg : ApexWedge.left '' (ApexWedge.left ⁻¹' T) = T :=
      image_preimage_eq_iff.mpr (hTL.trans (image_subset_range _ _))
    have hpre_c : IsPreconnected (ApexWedge.left ⁻¹' T) :=
      hemb.isInducing.isPreconnected_image.mp (himg.symm ▸ hTc)
    obtain ⟨u, _, rfl⟩ := hTL hp; obtain ⟨v, _, rfl⟩ := hTL hq
    exact congrArg ApexWedge.left (hL _ hpre_sub hpre_c hp hq)
  · have hTR : T ⊆ UR := fun z hz ↦ by
      rcases hTcov hz with hzL | hzR
      · obtain ⟨w, _, hwL, hwR⟩ := hTc UL UR hULo hURo hTcov ⟨z, hz, hzL⟩ ⟨p, hp, hpR⟩
        exact (disjoint_left.mp hdisj hwL hwR).elim
      · exact hzR
    have hemb := (ApexWedge.closed_right (a := aPt) (b := bPt κ) a_inj (b_inj κ)
      a_closed).isEmbedding
    have hpre_sub : ApexWedge.right ⁻¹' T ⊆ {bPt κ ()}ᶜ := fun u hu ↦ by
      obtain ⟨v, hv, hEq⟩ := hTR hu
      exact (ApexWedge.right_injective a_inj (b_inj κ) hEq) ▸ hv
    have himg : ApexWedge.right '' (ApexWedge.right ⁻¹' T) = T :=
      image_preimage_eq_iff.mpr (hTR.trans (image_subset_range _ _))
    have hpre_c : IsPreconnected (ApexWedge.right ⁻¹' T) :=
      hemb.isInducing.isPreconnected_image.mp (himg.symm ▸ hTc)
    obtain ⟨u, _, rfl⟩ := hTR hp; obtain ⟨v, _, rfl⟩ := hTR hq
    exact congrArg ApexWedge.right (hR _ hpre_sub hpre_c hp hq)

theorem isMeagre {κ : Type} [Nonempty κ] : IsMeagre (univ : Set (Space κ)) := by
  have : T1Space Left := SheetQuotient.t1
  have hULo : IsOpen (ApexWedge.left '' ({aPt ()}ᶜ : Set Left) : Set (Space κ)) := by
    rw [ApexWedge.open_iff]
    refine ⟨by rw [preimage_image_eq _ (fun _ _ ↦ ApexWedge.left.inj)]
               exact isClosed_singleton.isOpen_compl, ?_⟩
    have heq : (ApexWedge.right (a := aPt) (b := bPt κ)) ⁻¹'
        (ApexWedge.left '' ({aPt ()}ᶜ : Set Left)) = ∅ := by
      ext y; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro u hu hEq; obtain ⟨_, rfl, _⟩ := (ApexWedge.cross (b_inj κ) u y).mp hEq; exact hu rfl
    rw [heq]; exact isOpen_empty
  have hURo : IsOpen (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ)) : Set (Space κ)) := by
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                   exact isClosed_singleton.isOpen_compl⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹'
        (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))) = ∅ := by
      ext u; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro v hv hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hv rfl
    rw [heq]; exact isOpen_empty
  have hembL : IsOpenEmbedding (ApexWedge.left (a := aPt) (b := bPt κ) ∘
      (Subtype.val : ↥({aPt ()}ᶜ : Set Left) → Left)) :=
    ⟨(ApexWedge.closed_left (b_inj κ) (b_closed κ)).isEmbedding.comp IsEmbedding.subtypeVal,
      by rwa [range_comp, Subtype.range_val]⟩
  have hembR : IsOpenEmbedding (ApexWedge.right (a := aPt) (b := bPt κ) ∘
      (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) :=
    ⟨(ApexWedge.closed_right a_inj (b_inj κ) a_closed).isEmbedding.comp IsEmbedding.subtypeVal,
      by rwa [range_comp, Subtype.range_val]⟩
  have hLm : IsMeagre (univ : Set ↥({aPt ()}ᶜ : Set Left)) := by
    have h1 : IsMeagre (univ : Set Left) := SheetQuotient.isMeagre
    simpa only [preimage_univ] using h1.preimage_of_isOpenMap continuous_subtypeVal
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
  have hRm : IsMeagre (univ : Set ↥({bPt κ ()}ᶜ : Set (Right κ))) := by
    have h1 : IsMeagre (univ : Set (Right κ)) := SheetHedgehog.isMeagre
    simpa only [preimage_univ] using h1.preimage_of_isOpenMap continuous_subtypeVal
      isClosed_singleton.isOpen_compl.isOpenMap_subtypeVal
  have hmid : IsNowhereDense ({ApexWedge.left (aPt ())} : Set (Space κ)) := by
    have : T1Space (Space κ) := t1 κ
    rw [isClosed_singleton.isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
    have hp' : p = ApexWedge.left (aPt ()) := interior_subset hp; subst hp'
    have ho : IsOpen ({ApexWedge.left (aPt ())} : Set (Space κ)) :=
      (Subset.antisymm interior_subset (singleton_subset_iff.mpr hp)) ▸ isOpen_interior
    have : PreconnectedSpace (Space κ) := (hasDispersionPoint (κ := κ)).toPreconnectedSpace
    have hall := (show IsClopen ({ApexWedge.left (aPt ())} : Set (Space κ)) from
      ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
    have hmem : ApexWedge.right (a := aPt) (b := bPt κ)
        (some (Classical.arbitrary κ, ⟨SheetQuotient.otherPt, SheetQuotient.otherPt_ne_base⟩)) ∈
        ({ApexWedge.left (aPt ())} : Set (Space κ)) := hall ▸ mem_univ _
    obtain ⟨_, _, hEq⟩ := (ApexWedge.cross (b_inj κ) _ _).mp hmem.symm
    cases hEq
  refine (((hembL.isEmbedding.isInducing.isMeagre_image hLm).union
    (hembR.isEmbedding.isInducing.isMeagre_image hRm)).union hmid.isMeagre).mono fun p _ ↦ ?_
  cases p with
  | left x =>
    by_cases hx : x = aPt ()
    · exact Or.inr (by rw [hx]; rfl)
    · exact Or.inl (Or.inl ⟨⟨x, hx⟩, trivial, rfl⟩)
  | extra y hy =>
    refine Or.inl (Or.inr ⟨⟨y, fun h ↦ hy ⟨(), h.symm⟩⟩, trivial, ?_⟩)
    change ApexWedge.right y = ApexWedge.extra y hy; simp only [ApexWedge.right, hy, ↓reduceDIte]

theorem not_ccc {κ : Type} [Uncountable κ] :
    ¬(∀ T : Set (Set (Space κ)), (∀ s ∈ T, IsOpen s ∧ s.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) := by
  intro hccc
  have hURo : IsOpen (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ)) : Set (Space κ)) := by
    rw [ApexWedge.open_iff]
    refine ⟨?_, by rw [preimage_image_eq _ (ApexWedge.right_injective a_inj (b_inj κ))]
                   exact isClosed_singleton.isOpen_compl⟩
    have heq : (ApexWedge.left (a := aPt) (b := bPt κ)) ⁻¹'
        (ApexWedge.right '' ({bPt κ ()}ᶜ : Set (Right κ))) = ∅ := by
      ext u; simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
        not_and, mem_compl_iff, mem_singleton_iff]
      intro v hv hEq
      obtain ⟨_, _, rfl⟩ := (ApexWedge.cross (b_inj κ) u v).mp hEq.symm; exact hv rfl
    rw [heq]; exact isOpen_empty
  have hembR : IsOpenEmbedding (ApexWedge.right (a := aPt) (b := bPt κ) ∘
      (Subtype.val : ↥({bPt κ ()}ᶜ : Set (Right κ)) → Right κ)) :=
    ⟨(ApexWedge.closed_right a_inj (b_inj κ) a_closed).isEmbedding.comp IsEmbedding.subtypeVal,
      by rwa [range_comp, Subtype.range_val]⟩
  have hRccc := ccc_of_isOpenEmbedding hembR hccc
  apply SheetHedgehog.not_ccc (κ := κ)
  intro T hTo hTd
  let T0 : Set (Set (Right κ)) := {s ∈ T | (s \ {SheetHedgehog.apex}).Nonempty}
  let T1 : Set (Set (Right κ)) := {s ∈ T | s ⊆ {SheetHedgehog.apex}}
  have hTcov : T ⊆ T0 ∪ T1 := fun s hs ↦ by
    by_cases hne : (s \ {SheetHedgehog.apex}).Nonempty
    · exact Or.inl ⟨hs, hne⟩
    · right; refine ⟨hs, fun x hxs ↦ ?_⟩
      by_contra hxa; exact hne ⟨x, hxs, hxa⟩
  have hT1 : T1.Subsingleton := fun s1 h1 s2 h2 ↦ by
    by_contra hne
    obtain ⟨_, ⟨x1, hx1⟩⟩ := hTo s1 h1.1
    obtain ⟨_, ⟨x2, hx2⟩⟩ := hTo s2 h2.1
    exact disjoint_left.mp (hTd h1.1 h2.1 hne) ((h1.2 hx1) ▸ hx1) ((h2.2 hx2) ▸ hx2)
  have hT0 : T0.Countable := by
    let g : T0 → Set ↥({bPt κ ()}ᶜ : Set (Right κ)) := fun s ↦ Subtype.val ⁻¹' s.val
    have hginj : Function.Injective g := fun s1 s2 h ↦ Subtype.ext (by
      by_contra hne
      obtain ⟨x, hxs, hxa⟩ := s1.property.2
      have hx1 : (⟨x, hxa⟩ : ↥({bPt κ ()}ᶜ : Set (Right κ))) ∈ g s1 := hxs
      have hx2 : (⟨x, hxa⟩ : ↥({bPt κ ()}ᶜ : Set (Right κ))) ∈ g s2 := h ▸ hx1
      exact disjoint_left.mp (hTd s1.property.1 s2.property.1 hne) hx1 hx2)
    have hcnt := hRccc (range g)
      (by rintro _ ⟨s, rfl⟩
          obtain ⟨x, hxs, hxa⟩ := s.property.2
          exact ⟨(hTo s.val s.property.1).1.preimage continuous_subtypeVal, ⟨x, hxa⟩, hxs⟩)
      (by rintro _ ⟨s1, rfl⟩ _ ⟨s2, rfl⟩ hne
          exact (hTd s1.property.1 s2.property.1 fun h ↦
            hne (congrArg g (Subtype.ext h))).preimage _)
    exact countable_coe_iff.mp ((countable_coe_iff.mpr hcnt).of_equiv _
      (Equiv.ofInjective g hginj).symm)
  exact (hT0.union hT1.countable).mono hTcov

theorem not_lindelof {κ : Type} [Uncountable κ] : ¬LindelofSpace (Space κ) := by
  intro hL
  have hclR := ApexWedge.closed_right (a := aPt) (b := bPt κ) a_inj (b_inj κ) a_closed
  have hR : LindelofSpace (Right κ) := by
    refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
    have hRcl : IsLindelof (range (ApexWedge.right (a := aPt) (b := bPt κ))) :=
      hclR.isClosed_range.isLindelof
    have hopen : ∀ i, ∃ V : Set (Space κ), IsOpen V ∧ ApexWedge.right ⁻¹' V = U i := fun i ↦
      isOpen_induced_iff.mp (hclR.isInducing.eq_induced ▸ hUo i)
    choose V hVo hVeq using hopen
    obtain ⟨I, hIcnt, hIcov⟩ := hRcl.elim_countable_subcover V hVo (fun p hp ↦ by
      obtain ⟨y, rfl⟩ := hp
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ y))
      exact mem_iUnion.mpr ⟨i, by rw [← mem_preimage, hVeq i]; exact hi⟩)
    refine ⟨I, hIcnt, fun y _ ↦ ?_⟩
    obtain ⟨i, hiI, hyV⟩ := mem_iUnion₂.mp (hIcov ⟨y, rfl⟩)
    exact mem_iUnion₂.mpr ⟨i, hiI, by rw [← hVeq i]; exact hyV⟩
  have : SeparableSpace (Right κ) := by
    have hball : ∀ n : ℕ, ∃ C : Set (Right κ), C.Countable ∧
        (univ : Set (Right κ)) ⊆ ⋃ x ∈ C, Metric.ball x (1 / ((n : ℝ) + 1)) := fun n ↦ by
      obtain ⟨I, hIcnt, hIcov⟩ := isLindelof_univ.elim_countable_subcover
        (fun x : Right κ ↦ Metric.ball x (1 / ((n : ℝ) + 1)))
        (fun _ ↦ Metric.isOpen_ball)
        (fun x _ ↦ mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by positivity)⟩)
      exact ⟨I, hIcnt, hIcov⟩
    choose C hCcnt hCcov using hball
    refine ⟨⟨⋃ n, C n, countable_iUnion hCcnt, fun x ↦ ?_⟩⟩
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨y, hyC, hxy⟩ := mem_iUnion₂.mp (hCcov n (mem_univ x))
    exact ⟨y, mem_iUnion.mpr ⟨n, hyC⟩, (Metric.mem_ball.mp hxy).trans hn⟩
  exact SheetHedgehog.not_ccc (κ := κ) fun T hTo hTd ↦ by
    obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (Right κ)
    have hhit : ∀ s : T, ∃ d : D, d.val ∈ s.val := fun s ↦ by
      obtain ⟨d, hd⟩ := hDdense.inter_open_nonempty s.val (hTo s.val s.property).1
        (hTo s.val s.property).2
      exact ⟨⟨d, hd.2⟩, hd.1⟩
    choose f hf using hhit
    have hfinj : Function.Injective f := fun s1 s2 hEq ↦ Subtype.ext (by
      by_contra hne
      exact disjoint_left.mp (hTd s1.property s2.property hne) (hf s1) (hEq ▸ hf s2))
    have : Countable D := hDcnt.to_subtype
    exact countable_coe_iff.mp (Function.Injective.countable hfinj)

theorem card_eq {κ : Type} (hκ : 𝔠 ≤ #κ) : #(Space κ) = #κ := by
  apply le_antisymm
  · have hsurj : Function.Surjective (Sum.elim (ApexWedge.left (a := aPt) (b := bPt κ))
        ApexWedge.right) := fun z ↦ by
      rcases (show z ∈ (range ApexWedge.left ∪ range ApexWedge.right : Set (Space κ)) by
        rw [ApexWedge.cover]; trivial) with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact ⟨.inl x, rfl⟩
      · exact ⟨.inr y, rfl⟩
    refine (mk_le_of_surjective hsurj).trans ?_
    rw [mk_sum, lift_id, lift_id, SheetQuotient.doubleArrowSpace_card, SheetHedgehog.card_eq hκ]
    exact add_le_of_le (aleph0_le_continuum.trans hκ) hκ le_rfl
  · rw [← SheetHedgehog.card_eq hκ]
    exact mk_le_of_injective (ApexWedge.right_injective a_inj (b_inj κ))

theorem card_reals : #(Space ℝ) = 𝔠 := (card_eq mk_real.ge).trans mk_real

theorem card_power : #(Space (Set ℝ)) = 2 ^ 𝔠 := by
  rw [card_eq (by rw [mk_set, mk_real]; exact (cantor 𝔠).le), mk_set, mk_real]

theorem not_card_le_two_to_c : ¬(#(Space (Set (Set ℝ))) ≤ 2 ^ 𝔠) := by
  rw [card_eq (by rw [mk_set, mk_set, mk_real]; exact (cantor 𝔠).le.trans (cantor (2 ^ 𝔠)).le),
    mk_set, mk_set, mk_real]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

end SheetPerfectWedge

end TopologyByExample
