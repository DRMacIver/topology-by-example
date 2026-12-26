/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelTuples
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Nat.Pairing

/-!
# The ω-Rothberger property after a Michael modification

Use one block of covers for each finite set of retained points and
each tuple length. Only the ordinary parts of the open sets at the
retained points are needed to choose the members on a block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelModification

open CoverGames LuzinPair

variable {X : Type} [TopologicalSpace X] {D L : Set X} {x : OmegaOne → X}

/-- One member of each prescribed ω-cover can be selected to cover
every finite subset of the modified space. -/
theorem select (hc : D.Countable) (hd : Dense D) (hx : TailGeneric x)
    (U : ℕ → Set (Set (Space D (range x)))) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set (Space D (range x)), (∀ n, f n ∈ U n) ∧
      ∀ T : Set (Space D (range x)), T.Finite → ∃ n, T ⊆ f n := by
  classical
  have : Countable D := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset D × ℕ)
  choose f hf hv using fun j : ℕ ↦ select_tuples hc hd hx (e j).2 _
    ((e j).1.finite_toSet.image (keep (range x)))
    (fun n ↦ U (Nat.pair j n)) (fun _ ↦ hu _)
  refine ⟨fun n ↦ f n.unpair.1 n.unpair.2, fun n ↦ ?_, fun T ht ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hf n.unpair.1 n.unpair.2
  have hkeep : Injective (keep (range x) : D → _) := fun _ _ h ↦ Subtype.ext (congrArg out h)
  have hD := ht.preimage hkeep.injOn
  choose! a ha using fun p : T ↦ show out p.val ∈ range x → ∃ i, x i = out p.val from id
  have : Finite T := ht.to_subtype
  let F := (finite_range a).toFinset
  obtain ⟨j, hj⟩ := he (hD.toFinset, F.card)
  have h := hv j
  rw [hj] at h
  obtain ⟨n, hs, hn⟩ := h (F.orderEmbOfFin rfl) (F.orderEmbOfFin rfl).strictMono
  refine ⟨Nat.pair j n, ?_⟩
  simp only [Nat.unpair_pair]
  intro p hp
  rcases mem p with hd | hr
  · let d : D := ⟨out p, hd⟩
    have hpd : keep (range x) d = p := injective_out rfl
    have hmem : d ∈ hD.toFinset := hD.mem_toFinset.mpr (by
      rw [mem_preimage, hpd]
      exact hp)
    exact hs ⟨d, hmem, hpd⟩
  have hi : a ⟨p, hp⟩ ∈ range (F.orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact (finite_range a).mem_toFinset.mpr (mem_range_self _)
  obtain ⟨i, hi⟩ := hi
  have heq : term D x (F.orderEmbOfFin rfl i) = p :=
    injective_out ((congrArg x hi).trans (ha ⟨p, hp⟩ hr))
  exact heq ▸ hn i

/-- Retaining a countable dense set and isolating the remaining points
of a sequence meeting all residual tail requirements gives ω-Rothberger. -/
theorem omega_of_tail (hc : D.Countable) (hd : Dense D) (hx : TailGeneric x) :
    Wins .omega .one .sequence (Space D (range x)) := by
  classical
  choose! f hm hv using select hc hd hx
  refine ⟨fun U n ↦ {f U n}, fun U V n h ↦ ?_, fun U hu ↦ ⟨fun n ↦ ?_, fun T ht ↦ ?_⟩⟩
  · rw [show U = V from funext fun i ↦ h i trivial]
  · exact ⟨singleton_subset_iff.mpr (hm U hu n), _, rfl⟩
  obtain ⟨n, hn⟩ := hv U hu T ht
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

/-- The sequence condition on the isolated part allows reindexing. -/
def Generic (L : Set X) : Prop :=
  ∃ x : OmegaOne → X, TailGeneric x ∧ range x = L

/-- The selection conclusion with the subset as parameter. -/
theorem omegaRothberger (hc : D.Countable) (hd : Dense D) (hl : Generic L) :
    Wins .omega .one .sequence (Space D L) := by
  obtain ⟨x, hx, rfl⟩ := hl
  exact omega_of_tail hc hd hx

end TopologyByExample.MichaelModification
