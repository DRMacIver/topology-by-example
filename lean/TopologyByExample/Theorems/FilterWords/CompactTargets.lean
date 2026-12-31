/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Games
public import TopologyByExample.Theorems.CompactFilterGame

/-!
# Compact targets and convergence of child cones

In a k-Menger space a sequence of sets eventually inside each
neighbourhood of a compact set has a tail bounded by one compact
set. A filter tree has no compact cone. Thus any sequence of
children tending to their parent prevents the k-Menger property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

/-- A tail of a sequence converging to a compact set in the upper
Vietoris sense must lie in a single compact set in a k-Menger space. -/
theorem compact_tail_of_k_menger {X : Type*} [TopologicalSpace X]
    (hw : Wins .compact .fin .sequence X) {K : Set X} (hk : IsCompact K)
    {S : ℕ → Set X} (h : ∀ U : Set X, IsOpen U → K ⊆ U → ∀ᶠ n in atTop, S n ⊆ U) :
    ∃ C : Set X, IsCompact C ∧ ∀ᶠ n in atTop, S n ⊆ C := by
  let F := Filter.bind atTop fun n ↦ 𝓟 (S n)
  have hit : CanHitCompact F := by
    refine ⟨K,hk,fun n _ ↦ ⋃ m ≥ n, S m,fun n _ ↦ ?_,fun s hs V ho hv ↦ ?_⟩
    · exact mem_bind.mpr ⟨Ici n,Ici_mem_atTop _,fun i hi ↦
        mem_principal.mpr (subset_iUnion₂_of_subset i hi Subset.rfl)⟩
    obtain ⟨n,hn⟩ := eventually_atTop.mp (h V ho hv)
    obtain ⟨m,hm,he⟩ := mem_iUnion₂.mp (hs n)
    exact ⟨n,hn m hm he⟩
  obtain ⟨C,hc,hk⟩ := (canHitCompact_iff hw F).mp hit
  exact ⟨C,hk,hc⟩

end TopologyByExample.CoverGames

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

open CoverGames hiding cocountable

/-- Every nonempty alphabet gives strictly descending infinite
chains of cones with empty intersection. -/
theorem not_compact_cone (ho : OmitsPoints F) (a : ι) (s : Tree F) :
    ¬ IsCompact (cone s) := by
  intro hk
  let r : ℕ → Tree F := Nat.rec s (fun _ t ↦ ext a t)
  have hl (n) : List.length (r n) = List.length s + n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ cone (r n)) (fun _ ↦ cone_subset (ext_mem_cone a _))
    (fun _ ↦ ⟨_,self_mem_cone _⟩) hk (fun _ ↦ (clopen_cone ho _).1)
  have h := length_le (mem_iInter.mp hx (List.length x + 1))
  have h' := (hl (List.length x + 1)).symm.trans_le h
  omega

/-- A k-Menger tree cannot admit a sequence of letters eventually
in every filter member. -/
theorem no_limit_of_k_menger (ho : OmitsPoints F) (hw : Wins .compact .fin .sequence (Tree F)) :
    NoLimit F := by
  intro g hg
  let s : Tree F := []
  obtain ⟨C,hc,hh⟩ := compact_tail_of_k_menger hw (isCompact_singleton (x := s))
    (S := fun n ↦ cone (ext (g n) s)) fun U hu hs ↦
      hg (allowed_mem hu (singleton_subset_iff.mp hs))
  obtain ⟨n,hn⟩ := hh.exists
  exact not_compact_cone ho (g n) _ (hc.of_isClosed_subset (clopen_cone ho _).1 hn)

/-- In a tree for a filter omitting points the k-Menger property
is equivalent to Lindelöfness and the absence of convergent
sequences of letters. -/
theorem k_menger_iff (ho : OmitsPoints F) :
    Wins .compact .fin .sequence (Tree F) ↔ cocountable ≤ F ∧ NoLimit F :=
  ⟨fun h ↦ ⟨lindelof_iff.mp (menger_lindelof h.point_finite),no_limit_of_k_menger ho h⟩,
    fun h ↦ (strategic_compact h.1 h.2).finite.selection⟩

end TopologyByExample.FilterTree
