/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer044
import TopologyByExample.Forcing.Random.Bounding
import TopologyByExample.Forcing.Random.BoundingTree
import TopologyByExample.Forcing.Random.ChainCondition
import TopologyByExample.Forcing.Random.Counting
import TopologyByExample.Forcing.Random.Definable
import TopologyByExample.Forcing.Random.Exhaustion
import TopologyByExample.Forcing.Random.Levels
import TopologyByExample.Forcing.Random.Merge
import TopologyByExample.Forcing.Random.Model
import TopologyByExample.Forcing.Random.Poset
import TopologyByExample.Forcing.Random.Pullback
import TopologyByExample.Forcing.Random.Reals
import TopologyByExample.Forcing.Random.Supports
import TopologyByExample.Forcing.Random.TreeMeasure
import all TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer045`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0562.lean
section _Consolidated_001

/-!
# TBE-OP-0562, Šapirovskiĭ's compact Hausdorff trilemma

The theorem `models0562` gives two countable transitive models of ZFC that
disagree on a first-order sentence about Cantor cube images. The CH model
verifies the sentence. Model 9 refutes it via a compact resolution constructed
inside the model. The certificate `independent0562` combines these models
with the equivalence to the trilemma proved in the ambient universe.

In the ambient universe, `𝔰 = ℵ₁` makes the trilemma equivalent to CH.
The positive implication is Šapirovskiĭ's mapping theorem. For the converse
we use a closed fibre in the zero-dimensional Fedorchuk construction.
Every countable family of nonempty open sets is split by a fresh binary
coordinate, and each point of each subspace has a local base of size at
most `ℵ₁`. This excludes `βℕ` when CH fails, since some nonempty closed
subspace of `βℕ` has π-character at least `𝔠` at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set TopologicalSpace Topology Sapirovskii
open PearlTopologyProceedings1 Forcing
open scoped TopologyByExample

/-- Under CH the first two alternatives suffice. -/
theorem of_ch (hCH : continuum.{0} = aleph 1) :
    PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  intro X _ _ _ _
  rcases exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0 (X := X) hCH with
    ⟨f, hf⟩ | hx
  · exact Or.inl ⟨f, hf.isEmbedding⟩
  · exact Or.inr (Or.inl hx)

open Fedorchuk77Internal

private abbrev Ambient := (ℕ → Bool) × (OmegaOne → Bool)

variable (hs : CardinalCharacteristics.splittingNumber = aleph 1)

/-- Every subspace of the inverse limit has π-character at most `ℵ₁`.
Pull back a countable neighbourhood basis at each stage. -/
private theorem subspace_bound {X : Type} [t : TopologicalSpace X] {e : X → Ambient}
    (he : @IsEmbedding X Ambient t (topTop (zdStepH hs)) e) (x : X) :
    topPiCharacterAt X x ≤ aleph 1 := by
  let : TopologicalSpace Ambient := topTop (zdStepH hs)
  let τ : ∀ α : OmegaOne, TopologicalSpace (Carrier (ℕ → Bool) Bool α) := stageTop (zdStepH hs)
  have : ∀ α : OmegaOne, FirstCountableTopology (Carrier (ℕ → Bool) Bool α) :=
    fun α ↦ (zdStage_invariants hs α).2.2.1
  let π := fun α : OmegaOne ↦ restrictTop α ∘ e
  have hπ : ∀ α, Continuous (π α) := by
    intro α
    have h : Continuous (restrictTop (X₀ := ℕ → Bool) (F := Bool) α) :=
      continuous_iff_le_induced.2 (iInf_le _ α)
    exact h.comp he.continuous
  choose B hB hbase using fun α ↦ (nhds_basis_opens (π α x)).exists_antitone_subbasis
  let U : OmegaOne × ℕ → Set X := fun i ↦ π i.1 ⁻¹' B i.1 i.2
  have hU : IsLocalPiBase x (range U) := by
    constructor
    · rintro _ ⟨⟨α, n⟩, rfl⟩
      exact ⟨(hB α n).2.preimage (hπ α), x, (hB α n).1⟩
    intro V hV hx
    rw [he.eq_induced, isOpen_induced_iff] at hV
    obtain ⟨W, hW, rfl⟩ := hV
    obtain ⟨α, D, hD, hxD, hDW⟩ := exists_factor_open_of_directed_iInf τ restrictTop
      (fun i j h ↦ ⟨Fedorchuk77Internal.restrict h, (zdStage_invariants hs j).2.2.2.2 i h, rfl⟩)
      hW (show e x ∈ W from hx)
    obtain ⟨n, hn⟩ := (hbase α).mem_iff.mp (hD.mem_nhds hxD)
    exact ⟨_, mem_range_self (f := U) (α, n), fun y hy ↦ hDW (hn hy)⟩
  refine (topPiCharacterAt_le_mk hU).trans (mk_range_le.trans ?_)
  rw [mk_prod, lift_id, lift_id, mk_nat, Fedorchuk77Internal.mk_omegaOne,
    mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero]

/-- Fix the initial Cantor coordinate of the resolution. -/
private def fibre : Set Ambient := {x | x.1 = fun _ ↦ false}

private theorem fibre_closed : @IsClosed _ (topTop (zdStepH hs)) fibre := by
  let : TopologicalSpace Ambient := topTop (zdStepH hs)
  have h : @Continuous Ambient _ _ (stageTop (zdStepH hs) ⊥) (restrictTop ⊥) :=
    continuous_iff_le_induced.2 (iInf_le _ ⊥)
  rw [stageTop_bot] at h
  exact isClosed_singleton.preimage (continuous_fst.comp h)

/-- Each Watson resolution over stage zero restricts to an ordinary binary
coordinate on the fibre. -/
private theorem fibre_open (ξ : OmegaOne) (b : Bool) :
    let _ : TopologicalSpace Ambient := topTop (zdStepH hs)
    IsOpen {x : fibre | x.val.2 (pair (⊥, ξ)) = b} := by
  let : TopologicalSpace Ambient := topTop (zdStepH hs)
  let β := pair (⊥, ξ)
  let α := (unpair β).1
  have hα : α = ⊥ := congrArg Prod.fst (unpair_pair (⊥, ξ))
  let t := stageTop (zdStepH hs) α
  let g := zdStepH hs α (unpair β).2 t
  let p : Carrier (ℕ → Bool) Bool α := (fun _ ↦ false, fun _ ↦ false)
  let W : Set Ambient := toResTop β ⁻¹' resNbhd g p univ {b}
  have hW : IsOpen W :=
    isOpen_preimage_top _ _ (zdTop_continuous_toResTop hs β)
      (@isOpen_resNbhd _ Bool t _ g p _ _ (@isOpen_univ _ t) (mem_univ _) (isOpen_discrete _))
  refine isOpen_induced_iff.2 ⟨W, hW, ?_⟩
  ext x
  have he : restrictTop α x.val = p := by
    refine Prod.ext x.property (funext fun i ↦ ?_)
    exact (not_lt_bot (lt_of_lt_of_eq i.property hα)).elim
  exact ⟨fun h ↦ h.elim (fun k ↦ k.2) (fun k ↦ (k.2.1 he).elim),
    fun h ↦ Or.inl ⟨he, h⟩⟩

/-- A nonempty open set in the fibre allows arbitrary changes past some countable stage. -/
private theorem fibre_cylinder :
    let _ : TopologicalSpace Ambient := topTop (zdStepH hs)
    ∀ U : Set fibre, IsOpen U → U.Nonempty →
      ∃ (α : OmegaOne) (x : fibre), ∀ y : fibre,
        (∀ i < α, y.val.2 i = x.val.2 i) → y ∈ U := by
  intro t U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨α, D, -, hxD, hDW⟩ := exists_factor_open_of_directed_iInf
    (stageTop (zdStepH hs)) restrictTop
    (fun i j h ↦ ⟨Fedorchuk77Internal.restrict h, (zdStage_invariants hs j).2.2.2.2 i h, rfl⟩)
    hW (show x.val ∈ W from hx)
  refine ⟨α, x, fun y h ↦ hDW ?_⟩
  have he : restrictTop α y.val = restrictTop α x.val :=
    Prod.ext (Eq.trans y.property (Eq.symm x.property)) (funext fun i ↦ h i.val i.property)
  change restrictTop α y.val ∈ D
  rwa [he]

/-- There is a coordinate over stage zero above any given stage. -/
private theorem fresh_index (α : OmegaOne) : ∃ ξ : OmegaOne, α ≤ pair (⊥, ξ) := by
  by_contra! h
  have hinj : Injective (fun ξ : OmegaOne ↦ pair (⊥, ξ)) :=
    fun _ _ he ↦ congrArg Prod.snd (pair_injective he)
  exact not_countable_univ (((OmegaOne.countable_Iio α).preimage hinj).mono fun ξ _ ↦ h ξ)

/-- Given a countable family of nonempty opens in the fibre, choose a coordinate
later than all their cylinder stages. Neither side of the coordinate can contain
a member of the family. -/
private theorem fibre_lower :
    let _ : TopologicalSpace Ambient := topTop (zdStepH hs)
    ∀ x : fibre, ¬ topPiCharacterAt fibre x ≤ ℵ₀ := by
  intro t x hx
  obtain ⟨P, hP, hPc⟩ := topPiCharacterAt_le_aleph0_iff.mp hx
  have := hPc.to_subtype
  choose α z hz using fun U : P ↦
    fibre_cylinder hs U.val (hP.1 U U.property).1 (hP.1 U U.property).2
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  obtain ⟨ξ, hξ⟩ := fresh_index δ
  let β := pair (⊥, ξ)
  obtain ⟨U, hU, hsub⟩ := hP.2 _ (fibre_open hs ξ (x.val.2 β)) (show x.val.2 β = _ from rfl)
  let u : P := ⟨U, hU⟩
  let y : fibre := ⟨((z u).val.1, update (z u).val.2 β (!x.val.2 β)), (z u).property⟩
  have hy : y ∈ U := hz u y fun i hi ↦
    update_of_ne (hi.trans_le ((hδ (mem_range_self u)).trans hξ)).ne _ _
  have : y.val.2 β = x.val.2 β := hsub hy
  simp [y] at this

/-- The fibre is an infinite compact Hausdorff space without nontrivial convergent
sequences, of constant π-character `ℵ₁`, with the same upper bound in every subspace. -/
theorem exists_compactum_of_splittingNumber_eq_aleph_one
    (h : CardinalCharacteristics.splittingNumber = aleph 1) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ T2Space X ∧
      ¬ HasNontrivialConvergentSequence X ∧
      (∀ x : X, topPiCharacterAt X x = aleph 1) ∧
      ∀ (Y : Type) [TopologicalSpace Y] (e : Y → X), IsEmbedding e →
        ∀ y : Y, topPiCharacterAt Y y ≤ aleph 1 := by
  let : TopologicalSpace Ambient := topTop (zdStepH h)
  have : CompactSpace Ambient := zdTop_compactSpace h
  have : T2Space Ambient := zdTop_t2Space h
  refine ⟨fibre, inferInstance, ?_, isCompact_iff_compactSpace.mp (fibre_closed h).isCompact,
    inferInstance, ?_, ?_, ?_⟩
  · let j : OmegaOne → fibre := fun α ↦ ⟨(fun _ ↦ false, fun i ↦ decide (α = i)), rfl⟩
    refine Infinite.of_injective j fun α β hEq ↦ ?_
    have hv := congrArg (fun x : fibre ↦ x.val.2 β) hEq
    simpa [j] using hv
  · rintro ⟨⟨f, x, hi, ht⟩⟩
    exact zdTop_not_hasNontrivialConvergentSequence h
      ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hi,
        (continuous_subtypeVal.tendsto x).comp ht⟩⟩
  · intro x
    refine (subspace_bound h IsEmbedding.subtypeVal x).antisymm ?_
    rw [← Fedorchuk77Internal.mk_omegaOne]
    exact mk_omegaOne_le_topPiCharacterAt_iff.mpr (fibre_lower h x)
  · intro Y _ e he y
    exact subspace_bound h (IsEmbedding.subtypeVal.comp he) y

/-- Failure of CH together with `𝔰 = ℵ₁` produces a counterexample to all
three alternatives. No additional equation on power sets is required. -/
theorem not_of_small_splitting (h : CardinalCharacteristics.splittingNumber = aleph 1)
    (hn : continuum.{0} ≠ aleph 1) : ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  intro hP
  obtain ⟨X, _, hi, hc, ht, hseq, hπ, hsub⟩ := exists_compactum_of_splittingNumber_eq_aleph_one h
  rcases hP X hi hc ht with ⟨⟨e, he⟩⟩ | ⟨x, hx⟩ | hs'
  · obtain ⟨K, -, ⟨p, hp⟩, hK⟩ := exists_isClosed_continuum_le_topPiCharacterAt
    have hle := hsub K _ (he.comp IsEmbedding.subtypeVal) ⟨p, hp⟩
    exact hn (((hK _).trans hle).antisymm aleph_one_le_continuum)
  · exact aleph0_lt_aleph_one.not_ge (hπ x ▸ hx)
  · exact hseq hs'

/-- Under `𝔰 = ℵ₁`, Šapirovskiĭ's trilemma is equivalent to CH. -/
theorem iff_ch_of_small_splitting (h : CardinalCharacteristics.splittingNumber = aleph 1) :
    PearlC52CompactContainsBetaNatOrPiCharOrConvSeq ↔ continuum.{0} = aleph 1 :=
  ⟨fun hp ↦ by_contra fun hn ↦ not_of_small_splitting h hn hp, of_ch⟩

/-- The two cardinal hypotheses used in the counterexample hold together in Model 9. -/
def counterexampleHypotheses :
    ConsistentWithZFC (CardinalCharacteristics.splittingNumber = aleph 1 ∧
      continuum.{0} ≠ aleph 1) :=
  splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC.and
    chIndependentOfZFC.consistentNot (by
      obtain ⟨M, hn, -, -, -, -, -, -, -, hs', -⟩ := exists_ctm_random_aleph2.{0}
      exact ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr hs',
        fun h ↦ hn (satisfies_chSentence_iff.mp h)⟩)

/-- Opposite answers follow from two hypotheses certified consistent with ZFC.
The model certificates concern the cardinal hypotheses, and the two implications
to the answers are theorems in the ambient Lean universe. -/
def split : SplitByConsistentHypotheses PearlC52CompactContainsBetaNatOrPiCharOrConvSeq where
  pos := continuum.{0} = aleph 1
  neg := CardinalCharacteristics.splittingNumber = aleph 1 ∧ continuum.{0} ≠ aleph 1
  posConsistent := chIndependentOfZFC.toConsistentWithZFC
  negConsistent := counterexampleHypotheses
  of_pos := of_ch
  not_of_neg := fun h ↦ not_of_small_splitting h.1 h.2

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_001
