/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Theorems.OrdinalCardinalities
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Cardinality and tightness of classical bridge trees

The tree is coded by a starting vertex followed by a finite list of ordinary
bridge parameters. A horizontal copy of the closed ordinal interval in the
starting space obstructs countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BridgeProfiles

variable {B : Type}

private theorem prod_le {X Y : Type} (hx : #X ≤ 𝔠) (hy : #Y ≤ 𝔠) : #(X × Y) ≤ 𝔠 := by
  rw [mk_prod,lift_id,lift_id]
  exact (mul_le_mul' hx hy).trans_eq continuum_mul_self

private theorem sum_le {X Y : Type} (hx : #X ≤ 𝔠) (hy : #Y ≤ 𝔠) : #(X ⊕ Y) ≤ 𝔠 := by
  rw [mk_sum,lift_id,lift_id]
  exact (add_le_add hx hy).trans_eq (Cardinal.add_eq_self aleph0_le_continuum)

private theorem small {X : Type} [Countable X] : #X ≤ 𝔠 :=
  mk_le_aleph0.trans aleph0_le_continuum

private theorem ord_le : #BiconnectedBridge.Ord ≤ 𝔠 := by
  have hz : #BiconnectedBridge.Z = 𝔠 :=
    (mk_congr KnasterKuratowski.paramsHomeomorph.toEquiv).symm.trans FanCardinality.punctured
  have hc : Countable UltrafilterCorkscrew.UltrafilterNat :=
    (show Function.Injective (fun x : UltrafilterCorkscrew.UltrafilterNat ↦
      match x with
      | .infty => none
      | .ofNat n => some n) from by rintro (_|_) (_|_) h <;> simp_all).countable
  exact (mk_subtype_le _).trans ((mk_subtype_le _).trans (prod_le hz.le small))

open BiconnectedBridgeTree in
private theorem tree_card [TopologicalSpace B] (hB : #B ≤ 𝔠) : #(BiconnectedBridgeTree B) = 𝔠 := by
  let f : (ℕ ⊕ B) × List BiconnectedBridge.Ord → BiconnectedBridgeTree B :=
    fun ⟨v,l⟩ ↦ l.foldr (fun a w ↦ child w a) (v.elim apex base)
  have hf : Function.Surjective f := by
    intro w
    induction w with
    | apex n => exact ⟨(.inl n, []),rfl⟩
    | base b => exact ⟨(.inr b, []),rfl⟩
    | child w a ih =>
      obtain ⟨⟨v,l⟩,rfl⟩ := ih
      exact ⟨(v,a :: l),rfl⟩
  refine le_antisymm ((mk_le_of_surjective hf).trans (prod_le (sum_le small hB)
    ((mk_list_le_max _).trans (max_le aleph0_le_continuum ord_le)))) ?_
  obtain ⟨s,_,_,hs⟩ := closed_discrete (B := B)
  exact hs.trans (mk_set_le _)

private theorem omega_le : #OmegaOne ≤ 𝔠 :=
  OrdinalCardinalities.omegaOne.le.trans aleph_one_le_continuum

private theorem closed_le : #(OnePoint OmegaOne) ≤ 𝔠 := by
  change #(Option OmegaOne) ≤ 𝔠
  rw [mk_option]
  exact (add_le_add omega_le (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
    (Cardinal.add_eq_self aleph0_le_continuum)

private theorem plank_le : #(OnePoint OmegaOne × OnePoint ℕ) ≤ 𝔠 :=
  prod_le closed_le (small (X := Option ℕ))

private theorem balogh_le : #Balogh.Space ≤ 𝔠 := by
  let f : Balogh.Space → Set ℕ × ℕ := fun b ↦ (b.index,b.height)
  have hi : Function.Injective f := by rintro ⟨i,n⟩ ⟨j,m⟩ h; simpa [f] using h
  exact (mk_le_of_injective hi).trans (prod_le (by simp) small)

private theorem deleted_le : #DeletedTychonoffPlank ≤ 𝔠 :=
  OrdinalCardinalities.deletedTychonoff.le.trans aleph_one_le_continuum

private theorem cork_le : #TychonoffCorkscrew.Space ≤ 𝔠 :=
  TychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum

private theorem deleted_cork_le : #DeletedTychonoffCorkscrew.Space ≤ 𝔠 :=
  DeletedTychonoffCorkscrew.cardinality.le.trans aleph_one_le_continuum

theorem BingH.not_power : ¬ #BingH ≤ 2 ^ 𝔠 := fun h ↦
  BingExampleH.not_cardinality_atMost
    ((mk_le_of_injective BiconnectedBridgeTree.base_injective).trans h)

private theorem not_tight [TopologicalSpace B] {f : OnePoint OmegaOne → B}
    (he : IsEmbedding f) : ¬ CountablyTightSpace B := by
  intro h
  have hc := CompactHausdorff.countablyTightSpace_of_embedding he
  let i : OmegaOne → OnePoint OmegaOne := OnePoint.some
  have hm : OnePoint.infty ∈ closure (range i) := by
    apply mem_closure_iff.mpr
    intro U hu hx
    by_contra hn
    have e : (OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Uᶜ = Set.univ :=
      eq_univ_of_forall fun a ha ↦ hn ⟨i a,ha,mem_range_self a⟩
    exact OmegaOne.not_compactSpace ⟨e ▸ ((OnePoint.isOpen_iff_of_mem hx).mp hu).2⟩
  obtain ⟨C,hs,ht,hx⟩ := hc.out _ _ hm
  obtain ⟨β,hβ⟩ := OmegaOne.bddAbove_of_countable (ht.preimage OnePoint.coe_injective)
  have ho := ((OmegaOne.isCompact_Iic β).image OnePoint.continuous_coe).isClosed.isOpen_compl
  obtain ⟨z,hz,hzc⟩ := mem_closure_iff.mp hx _ ho (by
    rintro ⟨a,_,ha⟩
    exact OnePoint.coe_ne_infty a ha)
  obtain ⟨a,rfl⟩ := hs hzc
  exact hz ⟨a,hβ hzc,rfl⟩

private theorem plank : IsEmbedding
    (fun a : OnePoint OmegaOne ↦ (a,((0 : ℕ) : OnePoint ℕ))) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_fst (continuous_id.prodMk continuous_const)

private theorem deleted : IsEmbedding (fun a ↦ DeletedTychonoffPlank.mkNat a 0) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_fst.comp continuous_subtypeVal)
    (DeletedTychonoffPlank.continuous_mkNat 0)

attribute [local instance] TychonoffCorkscrew.scatteredSpace
  DeletedTychonoffCorkscrew.totallySeparatedSpace

theorem Corkscrew.treeCard : #Corkscrew = 𝔠 :=
  tree_card cork_le

theorem Corkscrew.not_tightness : ¬ CountablyTightSpace Corkscrew :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem Corkscrew.dispersion : HasCountableDispersionSet Corkscrew :=
  BiconnectedBridgeTree.countable_dispersion

theorem CorkscrewBalogh.treeCard : #CorkscrewBalogh = 𝔠 :=
  tree_card (sum_le cork_le balogh_le)

theorem CorkscrewBalogh.not_tightness : ¬ CountablyTightSpace CorkscrewBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp ((TychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted)))

theorem CorkscrewBalogh.dispersion : HasCountableDispersionSet CorkscrewBalogh :=
  BiconnectedBridgeTree.countable_dispersion

theorem DeletedCorkscrew.treeCard : #DeletedCorkscrew = 𝔠 :=
  tree_card deleted_cork_le

theorem DeletedCorkscrew.not_tightness : ¬ CountablyTightSpace DeletedCorkscrew :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp deleted))

theorem DeletedCorkscrew.dispersion : HasCountableDispersionSet DeletedCorkscrew :=
  BiconnectedBridgeTree.countable_dispersion

theorem DeletedCorkscrewBalogh.treeCard : #DeletedCorkscrewBalogh = 𝔠 :=
  tree_card (sum_le deleted_cork_le balogh_le)

theorem DeletedCorkscrewBalogh.not_tightness : ¬ CountablyTightSpace DeletedCorkscrewBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp ((DeletedTychonoffCorkscrew.closedEmbedding_chart 0).isEmbedding.comp
      deleted)))

theorem DeletedCorkscrewBalogh.dispersion : HasCountableDispersionSet DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.countable_dispersion

theorem DeletedPlank.treeCard : #DeletedPlank = 𝔠 :=
  tree_card deleted_le

theorem DeletedPlank.not_tightness : ¬ CountablyTightSpace DeletedPlank :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    deleted)

theorem DeletedPlankBalogh.treeCard : #DeletedPlankBalogh = 𝔠 :=
  tree_card (sum_le deleted_le balogh_le)

theorem DeletedPlankBalogh.not_tightness : ¬ CountablyTightSpace DeletedPlankBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp deleted))

theorem Plank.treeCard : #Plank = 𝔠 :=
  tree_card plank_le

theorem Plank.not_tightness : ¬ CountablyTightSpace Plank :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    plank)

theorem PlankBalogh.treeCard : #PlankBalogh = 𝔠 :=
  tree_card (sum_le plank_le balogh_le)

theorem PlankBalogh.not_tightness : ¬ CountablyTightSpace PlankBalogh :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp plank))

theorem ClosedOrdinal.treeCard : #ClosedOrdinal = 𝔠 :=
  tree_card closed_le

theorem ClosedOrdinal.not_tightness : ¬ CountablyTightSpace ClosedOrdinal :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    IsEmbedding.id)

theorem PlankOrdinal.treeCard : #PlankOrdinal = 𝔠 :=
  tree_card (sum_le plank_le omega_le)

theorem PlankOrdinal.not_tightness : ¬ CountablyTightSpace PlankOrdinal :=
  not_tight (BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding.comp
    (IsEmbedding.inl.comp plank))

theorem BaloghOnly.treeCard : #BaloghOnly = 𝔠 :=
  tree_card balogh_le

theorem OrdinalSeed.treeCard : #OrdinalSeed = 𝔠 :=
  tree_card omega_le

theorem Point.treeCard : #Point = 𝔠 :=
  tree_card small

end TopologyByExample.BridgeProfiles
