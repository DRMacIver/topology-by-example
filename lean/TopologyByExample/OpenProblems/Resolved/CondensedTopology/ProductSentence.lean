/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductAmbient
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Forcing.Principles.Sentences
public import TopologyByExample.Forcing.FormulaMeta.HTheta
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# A sentence for the comparison of the two cardinals

The properties of the final model are expressed by a closed sentence of set theory. In the full
universe this sentence gives the comparison of the open splitting number with the least weight of an
infinite compact Hausdorff space without nontrivial convergent sequences. Hence this comparison is
consistent relative to a supercompact cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel OpenSplit FormulaMeta Filter
open TreePoset (Uniform)
open CaptureFormula (Term)

private theorem term_cantor : Term.{u} fun V _ _ ↦ cantorRealsIn V := by
  unfold cantorRealsIn
  uform_auto

private theorem uniform_regular :
    Uniform.{u} fun V _ ρ ↦ IsRegularUncountableIn V (ρ 0) := by
  have h₁ : Uniform.{u} fun V _ ρ ↦ IsRegularCardinalIn V (ρ 0) := by uform_auto
  have h₂ : Uniform.{u} fun _ _ ρ ↦ ZFSet.omega ∈ ρ 0 := by uform_auto
  exact h₁.and h₂

private theorem uniform_bound : Uniform.{u} fun V _ ρ ↦ ProductBoundIn V (ρ 0) (ρ 1) := by
  unfold ProductBoundIn
  uform_auto

private theorem uniform_longCut : Uniform.{u} fun V _ ρ ↦ LongCut V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ZFSet.IsOrdinal (ρ 0) ∧ (∃ i ∈ V, i ∈ ρ 0) ∧
      (∀ i ∈ ρ 0, ∃ j ∈ ρ 0, i ∈ j) ∧ ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (ρ 0) f →
        ∃ x ∈ ρ 0, ∀ n ∈ ZFSet.omega, apply f n ∈ x := by
    uform_auto
  refine h.of_iff fun V _ ρ hρ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · exact ⟨h.1, h.2.1.imp fun _ hi ↦ hi.2, h.2.2.1, h.2.2.2⟩
  · exact ⟨h.ord, h.nonempty.imp fun _ hi ↦ ⟨trans (hρ 0) hi, hi⟩, h.limit, h.long⟩

private theorem uniform_often :
    Uniform.{u} fun _ _ ρ ↦ Often (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Often
  uform_auto

private theorem uniform_converges : Uniform.{u} fun _ _ ρ ↦ Converges (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ∀ s ∈ rndBinSeqs.{u}, ¬ s ⊆ ρ 1 →
      ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → ¬ s ⊆ apply (ρ 0) n := by
    uform_auto
  refine h.of_iff fun V _ ρ _ ↦ forall₂_congr fun s _ ↦ imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨m, hm, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    filter_upwards [eventually_gt_atTop k] with n hn
    exact h _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn)
  · intro h
    obtain ⟨k, hk⟩ := eventually_atTop.mp h
    refine ⟨_, zfNat_mem_omega k, fun n hn hkn ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    exact hk j (zfNat_mem_iff.mp hkn).le

private theorem uniform_split : Uniform.{u} fun V _ ρ ↦ CantorSplitIn V (ρ 0) (ρ 1) := by
  unfold CantorSplitIn OpenSplits Covered
  uform_auto [term_cantor, uniform_converges]

private theorem uniform_final :
    Uniform.{u} fun V _ ρ ↦ Final V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h : Uniform.{u} fun V _ ρ ↦ (IsRegularUncountableIn V (ρ 0) ∧
      ZFSet.IsFunc ZFSet.omega (ρ 0) (ρ 1) ∧
      (∀ n ∈ ZFSet.omega, IsRegularUncountableIn V (apply (ρ 1) n)) ∧
      (∀ n ∈ ZFSet.omega, ∀ m ∈ n, apply (ρ 1) m ∈ apply (ρ 1) n) ∧
      ProductBoundIn V (ρ 0) (ρ 1)) ∧
      ((∀ i ∈ ρ 0, IsInfiniteSubOmega (apply (ρ 2) i)) ∧
      (∀ E ∈ powersetIn V ZFSet.omega, ∃ b ∈ ρ 0,
        (∀ j ∈ ρ 0, b ∈ j → AlmostSubset (apply (ρ 2) j) E) ∨
          ∀ j ∈ ρ 0, b ∈ j → AlmostSubset (apply (ρ 2) j) (ZFSet.omega \ E)) ∧
      (∀ i ∈ ρ 0, ∀ j ∈ i, apply (ρ 3) j ⊆ apply (ρ 3) i) ∧
      (∀ E ∈ powersetIn V ZFSet.omega, ∃ i ∈ ρ 0, E ∈ apply (ρ 3) i)) ∧
      (∀ δ ∈ ρ 0, LongCut V δ → ∀ E ∈ powersetIn V ZFSet.omega, Often δ (ρ 2) (ρ 3) E →
        ¬ Often δ (ρ 2) (ρ 3) (ZFSet.omega \ E)) ∧
      CantorSplitIn V (ρ 0) (ρ 4) := by
    uform_auto [uniform_regular, uniform_bound, uniform_longCut, uniform_often, uniform_split]
  exact h.of_iff fun V _ ρ _ ↦ ⟨fun h ↦ ⟨h.1.1, h.1.2.1, h.1.2.2.1, h.1.2.2.2.1, h.1.2.2.2.2,
    h.2.1.1, h.2.1.2.1, h.2.1.2.2.1, h.2.1.2.2.2, h.2.2.1, h.2.2.2⟩,
    fun h ↦ ⟨⟨h.regular, h.func, h.factor, h.increasing, h.bound⟩,
      ⟨h.infinite, h.decides, h.mono, h.capture⟩, h.separation, h.split⟩⟩

/-- The model has a system with the properties of the final model. -/
def HasFinal (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ ν ∈ V, ∃ L ∈ V, ∃ s ∈ V, ∃ l ∈ V, ∃ U ∈ V, Final V ν L s l U

/-- One closed sentence expresses the properties of the final model in all transitive models. -/
theorem hasSentence_final : HasSentence.{u} fun V _ ↦ HasFinal V := by
  refine HasSentence.of_uniform ?_
  unfold HasFinal
  uform_auto [uniform_final]

/-- The full universe has the properties of the final model. -/
def AmbientFinal : Prop := HasFinal (Set.univ : Set ZFSet.{0})

/-- **The hypothesis is consistent relative to a supercompact cardinal.** -/
def ambientFinalConsistent : ConsistentRelativeToSupercompact AmbientFinal where
  sentence := hasSentence_final.{0}.choose
  isSentence := hasSentence_final.{0}.choose_spec.1
  faithful := hasSentence_final.{0}.choose_spec.2 Set.univ
  model M _ h := by
    obtain ⟨N, hN⟩ := exists_model M h
    exact ⟨N, (hasSentence_final.{0}.choose_spec.2 N.carrier).mpr hN⟩

/-- **The hypothesis implies the comparison of the two cardinals.** -/
theorem openSplitting_lt_of_ambientFinal (h : AmbientFinal) :
    OpenProblems.CondensedTopology.OpenSplittingLtMinNoConvSeqWeight := by
  obtain ⟨ν, -, L, -, s, -, l, -, U, -, h⟩ := h
  exact h.openSplitting_lt

end TopologyByExample.Forcing.ProductModel
