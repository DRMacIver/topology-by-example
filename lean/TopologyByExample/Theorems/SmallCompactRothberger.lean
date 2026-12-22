/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Single selections from k-covers with small compact cofinality

In countable k-covers, record a sequence of choices covering each fixed
compact set. Disagreement everywhere with a given sequence is nowhere
dense. A small cofinal family of compact sets therefore allows one
sequence of choices agreeing somewhere with each of their sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {ι : Type}

private theorem meagre_disagreement (f : ℕ → ℕ) :
    IsMeagre {g : ℕ → ℕ | ∀ n, g n ≠ f n} := by
  apply IsNowhereDense.isMeagre
  have hc : IsClosed {g : ℕ → ℕ | ∀ n, g n ≠ f n} := by
    rw [ofPred_forall]
    refine isClosed_iInter fun n ↦ ?_
    change IsClosed ((fun g : ℕ → ℕ ↦ g n) ⁻¹' ({f n}ᶜ : Set ℕ))
    exact (isClosed_discrete _).preimage (continuous_apply n)
  rw [IsNowhereDense, hc.closure_eq, interior_eq_empty_iff_dense_compl]
  intro g
  let u (n : ℕ) := Function.update g n (f n)
  have ht : Tendsto u atTop (𝓝 g) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    exact (eventually_gt_atTop i).mono fun n hn ↦ (Function.update_of_ne hn.ne ..).symm
  exact mem_closure_of_tendsto ht (.of_forall fun n h ↦ h n (Function.update_self ..))

private theorem exists_agreement (f : ι → ℕ → ℕ) (hι : #ι < meagreCoveringNumber) :
    ∃ g : ℕ → ℕ, ∀ i, ∃ n, g n = f i n := by
  let A (i : ι) := {g : ℕ → ℕ | ∀ n, g n ≠ f i n}
  have hne : ⋃₀ range A ≠ univ := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber
    (forall_mem_range.mpr fun i ↦ meagre_disagreement (f i)) (Cardinal.mk_range_le.trans_lt hι)
  obtain ⟨g, hg⟩ := not_forall.mp (fun h ↦ hne (eq_univ_of_forall h))
  refine ⟨g, fun i ↦ ?_⟩
  by_contra! hn
  exact hg (mem_sUnion.mpr ⟨_, mem_range_self i, hn⟩)

/-- A k-Lindelöf space is k-Rothberger if it has a cofinal family of compact
sets of cardinality less than the covering number of the meagre ideal. -/
theorem kRothberger_of_small_cofinality (h : CountableSubcover .compact X)
    (C : ι → Set X) (hc : ∀ i, IsCompact (C i))
    (hco : ∀ K : Set X, IsCompact K → ∃ i, K ⊆ C i) (hι : #ι < meagreCoveringNumber) :
    Wins .compact .one .sequence X := by
  classical
  have select (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
      ∃ F : ℕ → Set X, (∀ n, F n ∈ U n) ∧ Covers .compact (range F) := by
    have thin (n : ℕ) : ∃ V : ℕ → Set X, range V ⊆ U n ∧ Covers .compact (range V) := by
      obtain ⟨W, hw, hct, hcov⟩ := h.out _ (hu n)
      obtain ⟨v, hv, -⟩ := hcov _ isCompact_empty
      obtain ⟨V, rfl⟩ := hct.exists_eq_range ⟨v, hv⟩
      exact ⟨V, hw, hcov⟩
    choose V hv hcov using thin
    have index (i : ι) (n : ℕ) : ∃ j, C i ⊆ V n j := by
      obtain ⟨_, ⟨j, rfl⟩, hs⟩ := hcov n _ (hc i)
      exact ⟨j, hs⟩
    choose f hf using index
    obtain ⟨g, hg⟩ := exists_agreement f hι
    refine ⟨fun n ↦ V n (g n), fun n ↦ hv n (mem_range_self _), fun K hk ↦ ?_⟩
    obtain ⟨i, hi⟩ := hco K hk
    obtain ⟨n, hn⟩ := hg i
    refine ⟨_, mem_range_self n, ?_⟩
    rw [hn]
    exact hi.trans (hf i n)
  choose! F hf hw using select
  refine ⟨fun U n ↦ {F U n}, ?_, fun U hu ↦ ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩
  intro K hk
  obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hw U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hs⟩

end TopologyByExample.CoverGames
