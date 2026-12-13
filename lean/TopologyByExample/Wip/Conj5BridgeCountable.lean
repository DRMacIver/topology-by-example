/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeTraces
public import TopologyByExample.Wip.Conj5BridgeArms
public import TopologyByExample.Wip.Conj5BridgeMarked

/-!
# Countably many disjoint closed discrete dispersion sets in Lipham’s question

From any candidate we can obtain one candidate with a countably
infinite family of pairwise disjoint dispersion sets whose union is
countable, closed and discrete.

If this fails, the support argument supplies a countable set meeting
all pairwise intersections of Polish subcandidates in some subspace.
After a further restriction, arbitrary nondegenerate connected subsets
missing one another on the marked set must have the same dispersion point.
If any nondegenerate connected subset has a dispersion point, splitting
that subset into arms gives the family. Otherwise, every two nondegenerate
connected subsets meet on the marked set even after one more puncture,
so we can use the word construction. The witness may change. Existence
itself remains open.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration OpenProblems.FrontierMined

/-- Lipham’s existence question is unchanged if one requires a single
witness with a countably infinite family of pairwise disjoint countable
dispersion sets whose entire union is closed discrete. -/
theorem lipham_iff_infinite_discrete : LiphamPolishBiconnectedNoDispersion ↔ InfiniteDiscrete := by
  constructor
  · rintro ⟨X, _, _, _, _, _, hd⟩
    by_contra hno
    have hg : Good (univ : Set X) := by
      refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
      rintro ⟨F, hf, ht⟩
      exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
        hd hf (by simpa only [← compl_eq_univ_sdiff] using ht)
    obtain ⟨Y, T, _, hy, hc, hl⟩ := linked_of_no_infinite hno hg
    obtain ⟨W, _, hw, hm⟩ := marked_pairs hy hc hl
    exact hno (infinite_of_marked hw hc hm)
  · rintro ⟨Y, _, _, hn, hb, hd, _⟩
    exact ⟨Y, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

/-- Group the dispersion sets into infinitely many infinite blocks.
Every nondegenerate connected subset meets each block infinitely often.
In particular every block still disperses after losing any compact set. -/
theorem lipham_iff_compact_avoidance : LiphamPolishBiconnectedNoDispersion ↔
    ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
      BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D : ℕ → Set Y,
        Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧ (⋃ i, D i).Countable ∧
        IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) ∧
        (∀ i, ∀ C : Set Y, IsPreconnected C → C.Nontrivial → (C ∩ D i).Infinite) ∧
        ∀ i, ∀ K : Set Y, IsCompact K → IsTotallyDisconnected (D i \ K)ᶜ := by
  constructor
  · intro h
    obtain ⟨Y, _, _, hn, hb, hd, D, hp, hc, hcl, hdis, ht⟩ := lipham_iff_infinite_discrete.mp h
    let E (i : ℕ) := ⋃ j, D (Nat.pair i j)
    have hu : (⋃ i, E i) = ⋃ i, D i := by
      refine subset_antisymm (iUnion_subset fun i ↦
        iUnion_subset fun j ↦ subset_iUnion D (Nat.pair i j)) (iUnion_subset fun i ↦ ?_)
      obtain ⟨⟨a, b⟩, rfl⟩ := Nat.pairEquiv.surjective i
      exact (subset_iUnion (fun j ↦ D (Nat.pair a j)) b).trans (subset_iUnion E a)
    have pair : Pairwise fun i j ↦ Disjoint (E i) (E j) := by
      intro i j hij
      exact disjoint_iUnion_left.mpr fun a ↦ disjoint_iUnion_right.mpr fun b ↦
        hp (fun e ↦ hij (Nat.pair_eq_pair.mp e).1)
    have hits (i) (C : Set Y) (hpC : IsPreconnected C) (hnC : C.Nontrivial) :
        (C ∩ E i).Infinite := by
      have aux (j) : (C ∩ D (Nat.pair i j)).Nonempty := by
        by_contra hh
        exact hnC.not_subsingleton (ht _ C (fun x hx he ↦ hh ⟨x, hx, he⟩) hpC)
      choose f hf using aux
      have inj : Function.Injective f := by
        intro j k hjk
        by_contra hne
        exact disjoint_left.mp (hp (fun h ↦ hne (Nat.pair_eq_pair.mp h).2))
          (hf j).2 (hjk.symm ▸ (hf k).2)
      apply (infinite_range_of_injective inj).mono
      rintro _ ⟨j, rfl⟩
      exact ⟨(hf j).1, mem_iUnion.mpr ⟨j, (hf j).2⟩⟩
    refine ⟨Y, inferInstance, inferInstance, hn, hb, hd, E, pair, hu.symm ▸ hc,
      hu.symm ▸ hcl, hu.symm ▸ hdis, hits, ?_⟩
    intro i K hk C hC hpC
    apply not_nontrivial_iff.mp
    intro hnC
    apply hits i C hpC hnC
    refine ((hk.inter_left hcl).finite (hdis.mono inter_subset_left)).subset ?_
    intro x hx
    exact ⟨hu ▸ (subset_iUnion E i hx.2), by_contra fun hn ↦ hC hx.1 ⟨hx.2, hn⟩⟩
  · rintro ⟨Y, _, _, hn, hb, hd, _⟩
    exact ⟨Y, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Bridge
