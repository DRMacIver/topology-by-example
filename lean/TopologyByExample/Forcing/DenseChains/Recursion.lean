/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DenseChains.Bounds
public import TopologyByExample.Forcing.DenseChains.Internal
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Meeting the dense families in the ground model

List the tasks along the second uncountable ordinal. At each stage take a strict lower
bound for all previous choices and meet the current dense family below that bound. We allow
an arbitrary index set of size at most the continuum, to include forcing conditions among
the parameters of a task.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DenseChain

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D I : ZFSet.{u}}

private def Next (D e α r B : ZFSet.{u}) : Prop :=
  Below α r B ∧ ZFSet.pair (apply e α) B ∈ D

private theorem next_def {e : ZFSet.{u}} (hD : D ∈ M) (he : e ∈ M) :
    Definable3 M (Next D e) := by
  have hi := definable1_infiniteSubOmega (M := M)
  have ha := definable2_almostSubset (M := M)
  unfold Next Below
  zfdef [hi, ha]

/-- A chain meeting the dense families indexed by `I`, constructed in the ground model. -/
theorem exists_chain (ht : TowerNumberEqContinuumIn M) (hc : ContinuumEqAleph2In M)
    (hI : I ∈ M) (hne : ∃ i, i ∈ I) (hi : HasInjectionIn M I (aleph2In M)) (hD : D ∈ M)
    (hd : ∀ i ∈ I, ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ B ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega B ∧ B ⊆ A ∧ ZFSet.pair i B ∈ D) :
    ∃ C ∈ M, Chain C ∧ ∀ i ∈ I, ∃ B ∈ C, ZFSet.pair i B ∈ D := by
  obtain ⟨i, hiI⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hI aleph2In_mem hiI hi
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hR := powersetIn_mem hω
  obtain ⟨T, hT, hf, hrec⟩ := exists_recursion_of_definable aleph2In_mem isOrdinal_aleph2In
    hR ((mem_powersetIn hω).mpr ⟨hω, subset_rfl⟩) (next_def hD he)
  have hTf := isFunction_of_isFunc hf
  have hall : ∀ α ∈ aleph2In M, Next D e α T (apply T α) := by
    intro α
    induction α using ZFSet.inductionOn with | _ α ih
    intro ha
    have hs := isOrdinal_aleph2In.isTransitive α ha
    have hr {β : ZFSet.{u}} (hb : β ∈ α) : apply (restrict T α) β = apply T β :=
      apply_restrict hTf ((dom_eq_of_isFunc hf).symm ▸ hs hb) hb
    have hbelow {β B : ZFSet.{u}} (hβα : β ⊆ α) :
        Below β (restrict T α) B ↔ Below β T B := by
      unfold Below
      refine and_congr_right fun _ ↦ forall_congr' fun γ ↦ forall_congr' fun hg ↦ ?_
      rw [hr (hβα hg)]
    have hprev : ∀ β ∈ α, Below β (restrict T α) (apply (restrict T α) β) := by
      intro β hb
      rw [hr hb, hbelow ((isOrdinal_aleph2In.mem ha).isTransitive β hb)]
      exact (ih β hb (hs hb)).1
    obtain ⟨A, hA, ha', hlow⟩ := exists_below ht hc ha (restrict_mem hT (trans aleph2In_mem ha))
      (isFunc_restrict_of_subset hf hs) hprev
    obtain ⟨B, hB, hb, hba, hh⟩ := hd _ (apply_mem_codomain hef ha) A hA ha'
    have hnext := hrec α ha ⟨B, hB, hlow B hb hba, hh⟩
    exact ⟨(hbelow subset_rfl).mp hnext.1, hnext.2⟩
  have hr {B : ZFSet.{u}} : B ∈ ran T ↔ ∃ α ∈ aleph2In M, B = apply T α := by
    rw [mem_ran_iff hTf, dom_eq_of_isFunc hf]
  refine ⟨ran T, ran_mem hT, ⟨fun B hB ↦ ?_, fun B hB A hA ↦ ?_⟩, fun j hj ↦ ?_⟩
  · obtain ⟨α, ha, rfl⟩ := hr.mp hB
    exact (hall α ha).1.1
  · obtain ⟨β, hb, rfl⟩ := hr.mp hB
    obtain ⟨α, ha, rfl⟩ := hr.mp hA
    rcases (isOrdinal_aleph2In.mem ha).mem_trichotomous (isOrdinal_aleph2In.mem hb) with
      h | rfl | h
    · exact .inl ((hall β hb).1.2 α h).1
    · exact .inl (.of_subset subset_rfl)
    · exact .inr ((hall α ha).1.2 β h).1
  · obtain ⟨α, ha, hp⟩ := hes j hj
    rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hp]
    exact ⟨_, hr.mpr ⟨α, ha, rfl⟩, (hall α ha).2⟩

end TopologyByExample.Forcing.DenseChain
