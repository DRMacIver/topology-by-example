/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Step
public import TopologyByExample.Theorems.HereditaryNss.Abelian

/-!
# Small connected subgroups of compact groups

A strictly descending tower of kernels whose identity components stay
nontrivial supplies pairwise commuting connected witnesses. Their closed
join is connected abelian, which contradicts the chain condition there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [CompactSpace G]

open CompactGroup

omit [CompactSpace G] [T2Space G] in
/-- Pieces at two different levels commute since the later piece lies in
the identity component of the earlier kernel. -/
theorem commute_pieces {N : ℕ → Subgroup G} {S : ℕ → Set G}
    (h : ∀ n, Step (N n) (N (n + 1)) (S n)) :
    (⋃ n, S n).Pairwise Commute := by
  have hn : Antitone N := antitone_nat_of_succ_le fun n ↦ (h n).le
  have aux {m n : ℕ} (hm : m < n) {x y : G} (hx : x ∈ S m) (hy : y ∈ S n) :
      y * x = x * y := by
    apply (h m).central _ hx
    exact component_mono (hn hm)
      (subset_component (h n).sub (h n).one (h n).conn hy)
  intro x hx y hy _
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_trichotomy m n with hmn | rfl | hnm
  · exact (aux hmn hm hn).symm
  · exact (h m).commute _ hm _ hn
  · exact aux hnm hn hm

/-- In a compact group satisfying the hereditary test some unitary kernel
has trivial identity component. -/
theorem compact_kernel (h : AllTest G) :
    ∃ N : Subgroup G, UnitaryKernel N ∧ component N = ⊥ := by
  by_contra! hn
  let I := {N : Subgroup G // UnitaryKernel N}
  have nextStep (i : I) : ∃ j : I, ∃ s, Step i.val j.val s := by
    obtain ⟨M, hm, hs⟩ := shrink i.property (hn _ i.property)
    exact ⟨⟨M, hm⟩, hs⟩
  choose f s hf using nextStep
  let i : ℕ → I := Nat.rec ⟨⊤, .top⟩ fun _ j ↦ f j
  let N (n : ℕ) := (i n).val
  let S (n : ℕ) := s (i n)
  have hs (n : ℕ) : Step (N n) (N (n + 1)) (S n) := hf (i n)
  have h₁ : (1 : G) ∈ ⋃ n, S n := mem_iUnion.mpr ⟨0, (hs 0).one⟩
  have hc : IsPreconnected (⋃ n, S n) :=
    isPreconnected_iUnion ⟨1, mem_iInter.mpr fun n ↦ (hs n).one⟩ fun n ↦ (hs n).conn
  obtain ⟨A, ha, hcon, hm, hA⟩ := closed_abelian_hull h₁ hc (commute_pieces hs)
  let : CommGroup A := by open scoped IsMulCommutative in infer_instance
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have ht : LocalTest A := h A.subtype IsEmbedding.subtypeVal
  have hd : Antitone N := antitone_nat_of_succ_le fun n ↦ (hs n).le
  obtain ⟨n, he⟩ := descending_repeat (abelian_small ht)
    (fun j ↦ (N j).comap A.subtype) (fun _ _ hij ↦ Subgroup.comap_mono (hd hij))
    (fun j ↦ (i j).property.isClosed.preimage continuous_subtypeVal)
  obtain ⟨x, hx, he'⟩ := (hs n).escapes
  let y : A := ⟨x, hA (mem_iUnion.mpr ⟨n, hx⟩)⟩
  have hy : y ∈ (N n).comap A.subtype := (hs n).sub hx
  rw [he] at hy
  exact he' hy

end TopologyByExample.HereditaryNss
