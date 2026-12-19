/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterAlpha
public import TopologyByExample.Theorems.ProjectionFilterRadial
public import TopologyByExample.Theorems.ProjectionFilterSize
import TopologyByExample.Theorems.ProjectionFanCovers
import TopologyByExample.Theorems.ProjectionFanCozero
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.TinyBundle067
import TopologyByExample.Theorems.UltrametricPairs
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Tactic.FinCases

/-!
# Filter stars which fail the compact test for closed sets

Countable exceptions allow transfinite convergence but obstruct cozero
complementation. With a free ultrafilter on a countable set the star is
separable, so cozero complementation holds, but the tips witness failure
of radiality. In both stars an infinite set of arms contains an infinite
subset that some neighbourhood can omit away from the centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection

open CWComplexes CWManifolds WedgeAt Fan Fan.Space RigidDendrite

namespace Fan

theorem thin_countable {ι : Type} (D : Set ι) (h : D.Infinite) :
    ∃ B ∈ cocountable, (D \ B).Infinite := by
  let f : ℕ → ι := Subtype.val ∘ h.natEmbedding D
  have hi : Function.Injective f := Subtype.val_injective.comp (h.natEmbedding D).injective
  refine ⟨(range f)ᶜ, mem_cocountable.mpr (by rw [compl_compl]; exact countable_range _), ?_⟩
  apply (infinite_range_of_injective hi).mono
  rintro _ ⟨n, rfl⟩
  exact ⟨(h.natEmbedding D n).prop, fun hn ↦ hn (mem_range_self n)⟩

theorem thin_ultra {ι : Type} (F : Ultrafilter ι) (D : Set ι) (h : D.Infinite) :
    ∃ B ∈ (F : Filter ι), (D \ B).Infinite := by
  let f : ℕ → ι := Subtype.val ∘ h.natEmbedding D
  have hi : Function.Injective f := Subtype.val_injective.comp (h.natEmbedding D).injective
  let E := range (fun n : ℕ ↦ f (2 * n))
  rcases F.mem_or_compl_mem E with he | he
  · refine ⟨E, he, ?_⟩
    have ho : Function.Injective (fun n : ℕ ↦ f (2 * n + 1)) := by
      intro i j hij
      have := hi hij
      omega
    apply (infinite_range_of_injective ho).mono
    rintro _ ⟨n, rfl⟩
    refine ⟨(h.natEmbedding D _).prop, ?_⟩
    rintro ⟨m, hm⟩
    have := hi hm
    omega
  refine ⟨Eᶜ, he, ?_⟩
  have hev : Function.Injective (fun n : ℕ ↦ f (2 * n)) := by
    intro i j hij
    have := hi hij
    omega
  apply (infinite_range_of_injective hev).mono
  rintro _ ⟨n, rfl⟩
  exact ⟨(h.natEmbedding D _).prop, fun hn ↦ hn (mem_range_self n)⟩

private theorem filter_inputs {ι : Type} [Infinite ι] (F : Filter ι) [F.NeBot] (hi : #ι ≤ 𝔠)
    (hF : F ≤ cofinite) (hG : cocountable ≤ F)
    (hsmall : ∀ D : Set ι, D.Infinite → ∃ B ∈ F, (D \ B).Infinite)
    (he : Uncountable ι → F = cocountable) :
    Inputs (fun i ↦ i = 28 ∨ i = 7 ∧ Countable ι ∨ i = 22 ∧ ¬ Countable ι) := by
  have := sphere_cwComplexSpace
  have := sphere_simplyConnected
  have := cw_locallyPathConnected (X := Tag.S)
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.secondCountableTopology
  have := RigidDendrite.nontrivial
  have := RigidDendrite.pathConnectedSpace
  have := RigidDendrite.compactSpace
  have := OpenRigidDendrite.connectedSpace
  have := MeagreTree.ambient_locallyPathConnected
  let Y := Tree F univ
  have : T2Space Y := Fan.hausdorff hF
  have : RegularSpace Y := Fan.regular hF isClosed_univ
  have : Nontrivial Y := Function.Injective.nontrivial (show Function.LeftInverse fold
    (arm (Classical.arbitrary ι) : RigidDendrite → Y) from fold_arm _).injective
  have : PathConnectedSpace Y := Fan.connected
  have : LocallyPathConnectedSpace Y := Fan.locallyPathConnected isPathConnected_univ (mem_univ _)
  have : BaireSpace Y := Fan.baire
  have : CountablePiCharacter Y := Fan.pi
  have : FiniteDimensionalSpace Y := tree_dim
  have : CountableDimensionalSpace Y := tree_countable
  have : CompactOpenHomeoGroup Y := tree_group hF hsmall
  let H : Tag.Contraction (hub : Y) := contraction hF Fan.radial (fun _ _ _ ↦ trivial)
  have : ContractibleSpace Y :=
    (contractible_iff_id_nullhomotopic Y).mpr ⟨hub, ⟨H.toHomotopy.symm⟩⟩
  let s := Classical.arbitrary Tag.S
  let W := Tagged F univ root s
  have emb : IsClosedEmbedding (fun z : W ↦ (retractLeft z, retractRight z)) := Tag.axes
  have : T2Space W := emb.isEmbedding.t2Space
  have : LocallyPathConnectedSpace W :=
    (WedgeAt.locallyPathConnectedSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩
  have : LindelofSpace W := filter_lindelof hG
  have : CompletelyNormalSpace W := tagged_completelyNormal
  have : ParacompactSpace W := tagged_para
  let e := Tag.equiv (s := s) H
  have : SimplyConnectedSpace W := e.simplyConnectedSpace_iff.mpr sphere_simplyConnected
  have hsize : #W ≤ 𝔠 :=
    tagged_small hi CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  obtain ⟨y, hy⟩ := exists_ne root
  refine ⟨W, inferInstance, finiteClopens_of_preconnected _, fun _ ↦ Tag.finite H, fun i h ↦ ?_⟩
  fin_cases i <;>
    simp +decide only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ↓reduceIte, true_and, false_and,
      not_false_eq_true, not_true_eq_false, iff_true, iff_false, false_or, or_false, not_not] at h ⊢
  · exact collectionwiseNormalSpace_of_paracompactSpace
  · exact Tag.dim
  · exact LocalHomotopy.weak_of_simple
  · exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  · exact closedRetracts_of_t2
  · have := para_of_lindelof (X := W)
    exact meta_of_para
  · exact tagged_d
  · constructor
    · exact fun hr hc ↦ countable_not_radial hsmall (mem_univ _) hy hr
    intro hn
    have eq := he (not_countable_iff.mp hn)
    subst F
    exact cocountable_radial_tag
  · exact simplyConnected_abelianFundamentalGroup
  · exact shrinking_of_normal_paracompact
  · exact Alpha.two_three (Alpha.one_two (alpha_tag hF hsmall))
  · exact Tag.not_hSpace H
  · exact hsize.trans_lt (cantor _)
  · rintro ⟨D, hD, hd, hc⟩
    have := (hD.isLindelof.countable_of_isDiscrete hd).to_subtype
    exact aleph0_lt_continuum.not_ge (hc.trans mk_le_aleph0)
  · exact filter_tagged_weight hF hG isOpen_univ hi
  · exact Tag.baire
  · exact semiContractible_of_equiv e (LocalHomotopy.semi_of_lc
      (LocalHomotopy.lc_of_local Local.localContractible))
  · exact Tag.pi
  · exact simplyConnected_trivialFirstHomology
  · constructor
    · intro hz
      by_contra hn
      have : Uncountable ι := not_countable_iff.mp hn
      exact not_cozero_tag hF hG dense_univ (o := root) (s := s) hz
    intro _
    have : SeparableSpace W := filter_separable
    exact completelyRegular_ccc_cozeroComplemented countableChainCondition_of_separableSpace
  · exact (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr sphere_torsionFreeHomology
  · exact WeaklyLindelofSpace.of_lindelof
  · exact (inferInstance : CompletelyNormalSpace W)
  · exact not_k hsmall (mem_univ _) hy
  · exact (finitelyGeneratedHomologySpace_iff_of_homotopyEquiv e).mpr
      cw_compact_finitelyGeneratedHomology
  · exact Tag.countableDim
  · exact Tag.compactOpen

end Fan

/-- The cocountable star is radial and fails cozero complementation. -/
theorem inputs_cocountableFilter : Inputs (Generators.changes [23, 29]) := by
  have : (cocountable : Filter OmegaOne).NeBot := ⟨fun hb ↦ not_countable_univ (by
    have ht : (∅ : Set OmegaOne) ∈ cocountable := hb ▸ mem_bot
    simpa using mem_cocountable.mp ht)⟩
  have hf : (cocountable : Filter OmegaOne) ≤ cofinite :=
    fun _ ht ↦ mem_cocountable.mpr (mem_cofinite.mp ht).countable
  convert Fan.filter_inputs (cocountable : Filter OmegaOne)
    (Fan.mk_omega.le.trans aleph_one_le_continuum) hf le_rfl thin_countable (fun _ ↦ rfl) using 1
  funext i
  fin_cases i <;> simp [Generators.changes]

/-- The countable ultrafilter star has the opposite two answers. -/
theorem inputs_ultrafilter : Inputs (Generators.changes [8, 29]) := by
  have hg : cocountable ≤ (hyperfilter ℕ : Filter ℕ) :=
    fun _ _ ↦ mem_cocountable.mpr (to_countable _)
  convert Fan.filter_inputs (hyperfilter ℕ : Filter ℕ)
    (mk_nat.le.trans aleph0_le_continuum) hyperfilter_le_cofinite hg
    (thin_ultra _) (fun h ↦ (not_countable_iff.mpr h inferInstance).elim) using 1
  funext i
  fin_cases i <;> simp [Generators.changes, (inferInstance : Countable ℕ)]

end TopologyByExample.IndependentProjection
