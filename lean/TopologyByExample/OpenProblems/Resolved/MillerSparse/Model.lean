/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Ground
public import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep

/-!
# A sparse hitting family in the Miller model

Start with an enumeration of a P-point in the CH ground. Apply the sparse construction
twice. The first list stays reaping and the last list stays ω-hitting, by two different
preservation properties of Miller forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerSparse

open TransitiveModel

open ProperIteration ProperPreservation RowHitting SelectionPrinciples

/-- Three lists of length ω₁. The first reaps, the third is ω-hitting
and consecutive lists have the indicated gap property. -/
def MatrixIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ B ∈ V, ∃ Y ∈ V, ∃ X ∈ V,
    ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) X ∧
    (∀ i ∈ aleph1In V, IsInfiniteSubOmega (apply B i) ∧
      IsInfiniteSubOmega (apply Y i) ∧ IsInfiniteSubOmega (apply X i)) ∧
    (∀ i ∈ aleph1In V, ∀ j ∈ insert i i, Thin (apply Y i) (apply B j) ∧
      Thin (apply X i) (apply Y j)) ∧
    (∀ A ∈ powersetIn V ZFSet.omega, ∃ j ∈ aleph1In V,
      apply B j ⊆ A ∨ apply B j ∩ A = ∅) ∧ OmegaHittingIn V (ran X)

/-- One closed formula expresses the three-list assertion. -/
theorem matrix_sentence : HasSentence MatrixIn.{0} :=
  HasSentence.of_uniform (by unfold MatrixIn Thin Gap OmegaHittingIn; uform_auto)

/-- The Miller iteration preserves a witness from the ground model. -/
theorem matrix_miller (M : CTM.{u}) (hc : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hg : IsGeneric (millerIterPoset M) G) : MatrixIn (M.extend _ hg).carrier := by
  let N := M.extend _ hg
  have hs : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hw' : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hp : powersetIn M.carrier ZFSet.omega ⊆ powersetIn N.carrier ZFSet.omega := by
    intro x hx
    obtain ⟨hm, hx⟩ := (mem_powersetIn hw).mp hx
    exact (mem_powersetIn hw').mpr ⟨hs hm, hx⟩
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hc
  have hu' : U ⊆ powersetIn M.carrier ZFSet.omega :=
    fun _ h ↦ (mem_powersetIn hw).mpr ⟨hu.mem_model h, hu.subset h⟩
  obtain ⟨B, hb, hbf, hbs⟩ := hasSurjectionIn_of_hasInjectionIn hu.mem aleph1In_mem hu.omega_mem
    (hasInjectionIn_trans hu.mem (powersetIn_mem hw) aleph1In_mem
      (hasInjectionIn_of_subset hu.mem hu') hc)
  have hbi (i) (hi : i ∈ aleph1In M.carrier) := hu.infinite (apply_mem_codomain hbf hi)
  obtain ⟨Y, hy, -, hyi, hyt, -⟩ := choose_family hc hb hbi
  obtain ⟨X, hx, hxf, hxi, hxt, hxh⟩ := choose_family hc hy hyi
  have hpres : OmegaHittingIn N.carrier (ran X) := by
    refine omegaHittingIn_iff_catchesRows.mpr
      (catchesRows_iterate (millerIterSpec_allProper M) isLimitOrdinal_aleph2In.2.2
        tailRows_mem nonemptyRows_tailRows ?_ (ZFSet.mem_insert _ _) hg
        (ran_mem hx) (omegaHittingIn_iff_catchesRows.mp hxh))
    intro i hi K hk
    rw [millerIterStageQ_eval M hi hk]
    exact rowPreserving_miller tailRows
  unfold MatrixIn
  rw [proper_preserves_aleph1 M _ (millerIterPoset_isProper M) hg]
  refine ⟨B, hs hb, Y, hs hy, X, hs hx, isFunc_mono hxf hp,
    fun i hi ↦ ⟨hbi i hi, hyi i hi, hxi i hi⟩,
    fun i hi j hj ↦ ⟨hyt i hi j hj, hxt i hi j hj⟩, fun A ha ↦ ?_, hpres⟩
  obtain ⟨ha', ha⟩ := (mem_powersetIn hw').mp ha
  obtain ⟨b, hub, hb⟩ := millerIter_generates M hu (ZFSet.mem_insert _ _) hg A ha' ha
  obtain ⟨j, hj, hjb⟩ := hbs b hub
  exact ⟨j, hj, (apply_eq_of_mem (isFunction_of_isFunc hbf) hjb).symm ▸ hb⟩

/-- The two properties hold together in a single Miller extension. -/
def Hypothesis : Prop := MillerPrinciples ∧ MatrixIn (Set.univ : Set ZFSet.{0})

/-- A forcing certificate for the sparse family and the Miller principles. -/
def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨M, hc⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨G, hg, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have h : HasSentence (fun V _ ↦ MillerReapingIn V ∧ MillerGroupingIn V ∧
      MillerApproximationIn V) :=
    ⟨millerPrinciplesSentence, isSentence_millerPrinciplesSentence, millerPrinciplesSentence_iff⟩
  have hm : (M.extend _ hg).Witnesses MillerPrinciples :=
    CTM.Witnesses.of_sentence h (and_congr MillerReapingIn.univ_iff
      (and_congr MillerGroupingIn.univ_iff MillerApproximationIn.univ_iff))
      (millerPrinciplesIn_miller M hc hg)
  exact (hm.and
    (CTM.Witnesses.of_sentence matrix_sentence Iff.rfl (matrix_miller M hc hg))).consistent

end TopologyByExample.Forcing.MillerSparse
