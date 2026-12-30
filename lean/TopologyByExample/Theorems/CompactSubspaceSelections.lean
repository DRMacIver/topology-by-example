/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTupleSelections
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.ChoquetCharacterization
import all TopologyByExample.Theorems.CompactTupleSelections
import TopologyByExample.Theorems.Paracompactness

/-!
# Rothberger selection on compact subspaces

A block of open covers gives a family of open unions by choosing one
member of each cover in the block. If every compact subspace is
Rothberger then these families cover all compact subsets, so a
k-Rothberger selection suffices to cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem choose_on_subspace (K : Set X) (hK : Wins .point .one .sequence K)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ K ⊆ ⋃ n, f n := by
  let V (n : ℕ) := preimage (Subtype.val : K → X) '' U n
  have hv (n) : Legal .point (V n) := by
    refine ⟨(hu n).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨u, h, rfl⟩
      exact ((hu n).2.1 u h).preimage continuous_subtypeVal
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, h, hs⟩ := (hu n).2.2.2 {x.val} ⟨_, rfl⟩
    exact ⟨_, mem_image_of_mem _ h, singleton_subset_iff.mpr (hs rfl)⟩
  obtain ⟨g, hg, hc⟩ := choose_members hK V hv
  choose f hf he using hg
  refine ⟨f, hf, fun x hx ↦ ?_⟩
  let y : K := ⟨x, hx⟩
  obtain ⟨n, hn⟩ := hc {y} ⟨_, rfl⟩
  rw [← he n] at hn
  exact mem_iUnion.mpr ⟨n, hn rfl⟩

private theorem choose_unions (hk : Wins .compact .one .sequence X)
    (V : ℕ → Set (Set X)) (ho : ∀ n, ∀ v ∈ V n, IsOpen v)
    (hc : ∀ n, Covers .compact (V n)) :
    ∃ v : ℕ → Set X, (∀ n, v n ∈ V n) ∧ ∀ x, ∃ n, x ∈ v n := by
  classical
  by_cases h : ∃ n, univ ∈ V n
  · obtain ⟨m, hm⟩ := h
    choose v hv _ using fun n ↦ hc n ∅ isCompact_empty
    refine ⟨fun n ↦ if n = m then univ else v n, fun n ↦ ?_, fun _ ↦ ⟨m, by simp⟩⟩
    dsimp only
    split
    · subst n
      exact hm
    · exact hv n
  have hv (n : ℕ) : Legal .compact (V n) := by
    obtain ⟨v, hv, -⟩ := hc n ∅ isCompact_empty
    exact ⟨⟨v, hv⟩, ho n, fun _ hn ↦ h ⟨n, hn⟩, hc n⟩
  obtain ⟨v, hv, ht⟩ := choose_members hk V hv
  refine ⟨v, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := ht {x} isCompact_singleton
  exact ⟨n, hn rfl⟩

private theorem choose_blocks (hk : Wins .compact .one .sequence X)
    (hr : ∀ K : Set X, IsCompact K → Wins .point .one .sequence K)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n := by
  let V (n : ℕ) := {v : Set X | ∃ f : ℕ → Set X,
    (∀ j, f j ∈ U (Nat.pair n j)) ∧ (⋃ j, f j) = v}
  have ho : ∀ n, ∀ v ∈ V n, IsOpen v := by
    rintro n _ ⟨f, hf, rfl⟩
    exact isOpen_iUnion fun j ↦ (hu _).2.1 _ (hf j)
  have hc (n : ℕ) : Covers .compact (V n) := by
    intro K hK
    obtain ⟨f, hf, hs⟩ := choose_on_subspace K (hr K hK) (fun j ↦ U (Nat.pair n j))
      (fun _ ↦ hu _)
    exact ⟨_, ⟨f, hf, rfl⟩, hs⟩
  obtain ⟨v, hv, ht⟩ := choose_unions hk V ho hc
  choose f hf he using hv
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, fun i ↦ ?_, fun x ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hf i.unpair.1 i.unpair.2
  obtain ⟨n, hn⟩ := ht x
  rw [← he n] at hn
  obtain ⟨j, hj⟩ := mem_iUnion.mp hn
  exact ⟨Nat.pair n j, by simpa using hj⟩

/-- In a k-Rothberger space, Rothberger selection on compact subspaces
suffices for Rothberger selection on the entire space. -/
theorem rothberger_of_compact_subspaces (hk : Wins .compact .one .sequence X)
    (hr : ∀ K : Set X, IsCompact K → Wins .point .one .sequence K) :
    Wins .point .one .sequence X := by
  classical
  choose! f hf hc using choose_blocks hk hr
  refine ⟨fun U n ↦ {f U n}, ?_, fun U hu ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hc U hu x
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_singleton _⟩, singleton_subset_iff.mpr hn⟩

/-- A k-Rothberger space whose compact sets are countable is ω-Rothberger. -/
theorem omegaRothberger_of_countable_compacts (hc : CompactSetsCountable X)
    (hk : Wins .compact .one .sequence X) : Wins .omega .one .sequence X := by
  refine omegaRothberger_of_rothberger_kRothberger (rothberger_of_compact_subspaces hk ?_) hk
  intro K hK
  have : Countable K := (hc K hK).to_subtype
  exact markov_of_countable.strategic.selection

/-- A scattered k-Rothberger space is ω-Rothberger. -/
theorem omegaRothberger_of_scattered_kRothberger [ScatteredSpace X]
    (hk : Wins .compact .one .sequence X) : Wins .omega .one .sequence X := by
  refine omegaRothberger_of_rothberger_kRothberger (rothberger_of_compact_subspaces hk ?_) hk
  intro K hK
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : ScatteredSpace K :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact strategicallyRothberger_of_scattered.selection

end TopologyByExample.CoverGames

end
