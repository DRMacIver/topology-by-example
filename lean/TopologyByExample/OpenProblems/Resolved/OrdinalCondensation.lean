/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.OrdinalLayers
import TopologyByExample.OpenProblems.Resolved.OrdinalGuess
import TopologyByExample.OpenProblems.Resolved.OrdinalObstacle

/-!
# A zero-dimensional counterexample for ordinal condensations

Arhangel'skiĭ and Buzyakova ask whether countable pseudocharacter lets
one replace an ordinal image by a first-countable one. We refine the
topology on ω₃. The coloured tails make all points Gδ, while club guessing
keeps enough accumulation points of uncountable cofinality to prevent the
proposed replacement.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrdinalTests

open QagtPartQ3

variable {K : Type} [LinearOrder K] (L : System K OmegaOne) (c : OmegaOne → ℕ)

private theorem basic : let _ := L.layers c
    ∀ d : K, ∀ U : Set K, IsOpen U → d ∈ U → ∃ V : Set K, IsClopen V ∧ d ∈ V ∧ V ⊆ U := by
  let _ := L.layers c
  dsimp only
  intro d U hU hd
  by_cases ha : d ∈ L.active
  · obtain ⟨a, had, n, hn⟩ := hU d ha hd
    refine ⟨_, L.clean c d a n (fun _ ↦ had), Or.inl rfl, fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨-, hi, he⟩
    · exact hd
    exact hn x hi he
  · refine ⟨_, L.clean c d d 0 (fun h ↦ (ha h).elim), Or.inl rfl, fun x hx ↦ ?_⟩
    exact hx.elim (fun e ↦ e.symm ▸ hd) fun e ↦ (ha e.1).elim

private theorem pseudo [Nonempty K] : let _ := L.layers c
    topPseudocharacter K ≤ ℵ₀ := by
  let _ := L.layers c
  refine ciSup_le fun d ↦ ?_
  obtain ⟨a, ha⟩ : ∃ a : K, d ∈ L.active → a < d := by
    by_cases h : d ∈ L.active
    · exact ⟨_, fun _ ↦ L.below d h ⊥⟩
    · exact ⟨d, fun hd ↦ (h hd).elim⟩
  let F := range (L.patch c d a)
  have he : ⋂₀ F = {d} := by
    ext x
    rw [mem_sInter, mem_singleton_iff]
    refine ⟨fun h ↦ ?_, ?_⟩
    · rcases h _ (mem_range_self (c (L.index d x) + 1)) with rfl | ⟨-, -, hn⟩
      · rfl
      exact (Nat.lt_irrefl _ hn).elim
    · rintro rfl _ ⟨n, rfl⟩
      exact Or.inl rfl
  have hm : #F ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (countable_range _)
  refine le_trans (csInf_le (OrderBot.bddBelow _) ⟨F, ?_, he, rfl⟩) hm
  rintro _ ⟨n, rfl⟩
  exact (L.clean c d a n ha).isOpen

private theorem ord : @OrderTopology Big (Preorder.topology Big) _ := by
  let _ := Preorder.topology Big
  exact ⟨rfl⟩

private theorem witness :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ topPseudocharacter X ≤ ℵ₀ ∧
      SmallInductiveDimLe 0 X ∧
      (∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
        IsSubspaceOfOrdinal Y ∧ Continuous f ∧ Function.Bijective f) ∧
      ¬ ∃ (Z : Type) (_ : TopologicalSpace Z) (g : X → Z),
        IsSubspaceOfOrdinal Z ∧ FirstCountableTopology Z ∧
        Continuous g ∧ Function.Bijective g := by
  obtain ⟨L⟩ := guessing
  obtain ⟨c, hc⟩ := shades
  let _ := L.layers c
  have ht : T1Space Big := by
    constructor
    intro d
    apply isOpen_compl_iff.mp
    rw [← Iio_union_Ioi]
    exact (L.left c d).union (L.right c d)
  have hz : ZeroDimensionalSpace Big := by
    apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
      fun d U hd hu ↦ basic L c d U hu hd
  refine ⟨Big, L.layers c, inferInstance, pseudo L c, ?_, ?_, impossible (L.right c) ?_⟩
  · intro d U hu hd
    obtain ⟨V, hv, hm, hs⟩ := basic L c d U hu hd
    exact ⟨V, hv.isOpen, hm, hs, hv.frontier_eq⟩
  · refine ⟨Big, Preorder.topology Big, id, ?_, ?_, Function.bijective_id⟩
    · exact ⟨Big, inferInstance, inferInstance, Preorder.topology Big, id, ord,
        @IsEmbedding.id Big (Preorder.topology Big)⟩
    · apply continuous_generateFrom_iff.mpr
      rintro _ ⟨a, rfl | rfl⟩
      · exact L.right c a
      · exact L.left c a
  · intro A hA
    obtain ⟨d, hd, h⟩ := L.locate c hc A hA
    refine ⟨d, mem_closure_iff.mpr fun U hu hU ↦ ?_, L.bound hd⟩
    obtain ⟨a, ha, n, hn⟩ := hu d hd hU
    obtain ⟨x, hx, hxd, hcol⟩ := h a ha n
    exact ⟨x, hn x hxd hcol, hx, hxd.2⟩

/-- TBE-OP-1403, affirmative in ZFC. -/
public theorem op1403 : ArhangelskiiBuzyakovaCountablePseudocharOrdinalSubspaceNotC1 := by
  obtain ⟨X, t, hx, hp, -, h, hn⟩ := witness
  exact ⟨X, t, hx, hp, h, hn⟩

/-- TBE-OP-1839, negative even with a clopen base. -/
public theorem op1839 : ¬ ArhangelskiiBuzyakovaZeroDimCountablePseudocharOrdinalSubspaceC1 := by
  obtain ⟨X, _, hx, hp, hz, h, hn⟩ := witness
  exact fun k ↦ hn (k X hx hp hz h)

end TopologyByExample.OpenProblems.Resolved.OrdinalTests
