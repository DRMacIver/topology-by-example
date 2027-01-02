/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Alternatives
public import TopologyByExample.Forcing.Internal.Bridge.BetaSequence
public import TopologyByExample.Forcing.Internal.Bridge.Sequences
public import TopologyByExample.Theorems.Sapirovskii.Basic

/-!
# The three alternatives in the full universe

The βℕ test is used with compactness and Hausdorffness in scope. The
other two alternatives need neither assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Internal TransitiveModel Sapirovskii

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X)

include c in
/-- Infinitude of the whole carrier. -/
theorem infinite_iff : ¬ IsFiniteIn univ X ↔ Infinite α := by
  have h := c.isFinite_iff (s := univ)
  rw [c.subsetCode_univ] at h
  exact (not_congr h).trans Set.infinite_univ_iff

/-- Nonemptiness of an internal subset. -/
theorem nonempty_iff {A : Set α} : c.subsetCode A ≠ ∅ ↔ A.Nonempty := by
  rw [ne_eq, ZFSet.eq_empty, c.all_subset_iff]
  simp only [not_forall, exists_prop, not_false_eq_true, and_true, Set.Nonempty]

variable [TopologicalSpace α]

/-- Translate a closure in the partition test. -/
theorem adherentImage_iff {f : ℕ → α} {A : Set ℕ} {x : α} :
    AdherentImage c.opens (nat.graph c f) (nat.subsetCode A) (c.enc x) ↔
      x ∈ closure (f '' A) := by
  simp only [AdherentImage, c.all_opens, c.enc_mem, nat.ex_subset_iff, nat.apply_graph,
    mem_closure_iff]
  refine forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦ ?_
  exact ⟨fun ⟨n, hn, hu⟩ ↦ ⟨_, hu, n, hn, rfl⟩, fun ⟨_, hu, n, hn, he⟩ ↦ ⟨n, hn, he.symm ▸ hu⟩⟩

/-- In compact Hausdorff spaces the partition test is exact. -/
theorem betaSequence_iff [CompactSpace α] [T2Space α] :
    (∃ f ∈ funsIn univ ZFSet.omega X, BetaSequence univ X c.opens f) ↔
      ContainsBetaNat α := by
  simp only [nat.ex_maps c, BetaSequence, nat.all_pow, c.all_iff, ← nat.subsetCode_compl,
    c.adherentImage_iff, Internal.containsBetaNat_iff, Set.disjoint_left]

/-- A countable local π-base gives the stated bound on π-character and conversely. -/
theorem countablePiCharacter_iff {x : α} :
    CountablePiCharacter univ c.opens (c.enc x) ↔
      OpenProblems.topPiCharacterAt α x ≤ Cardinal.aleph0 := by
  simp only [CountablePiCharacter, c.ex_family, c.pow.isCountable_iff, c.pow.all_subset_iff,
    c.pow_enc, c.nonempty_iff, c.all_opens, c.enc_mem, c.pow.ex_subset_iff, c.subsetCode_subset_iff,
    topPiCharacterAt_le_aleph0_iff, IsLocalPiBase]
  exact ⟨fun ⟨B, ho, hc, hn, hr⟩ ↦ ⟨B, ⟨fun V hv ↦ ⟨ho V hv, hn V hv⟩, hr⟩, hc⟩,
    fun ⟨B, ⟨hb, hr⟩, hc⟩ ↦ ⟨B, fun V hv ↦ (hb V hv).1, hc, fun V hv ↦ (hb V hv).2, hr⟩⟩

/-- A nontrivial convergent sequence is required to be injective. -/
theorem nontrivialSequence_iff :
    NontrivialSequence univ X c.opens ↔ HasNontrivialConvergentSequence α := by
  have hc (f : ℕ → α) (x : α) :
      ConvergesAlong c.opens (nat.graph c f) ZFSet.omega (c.enc x) ↔
        Filter.Tendsto f Filter.atTop (nhds x) :=
    c.converges_iff (nat.apply_graph _ _)
  simp only [NontrivialSequence, nat.ex_maps c, c.ex_iff, nat.all_iff, nat.apply_graph,
    c.inj.eq_iff, nat.inj.eq_iff, hc]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.Forcing.UniverseCode
