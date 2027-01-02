/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.InitialSegment
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closing a countable ordinal under requests on finite patterns

For a definable request depending on two finite sets of countable ordinals,
there is a club of countable ordinals below which every local request has a
local witness. This is useful for reflecting properties onto countable
coordinate sets, with or without a guessing principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Uniform countable bounds for a relation indexed by a countable square. -/
theorem countable_pair_bound (hI : I ∈ M) (hc : IsCountableIn M I) (hd : Definable3 M R)
    (h : ∀ a ∈ I, ∀ b ∈ I, ∃ γ ∈ aleph1In M, R a b γ) :
    ∃ β ∈ aleph1In M, ∀ a ∈ I, ∀ b ∈ I, ∃ γ ∈ β, R a b γ := by
  obtain ⟨β, hb, he⟩ := exists_countable_bound (prod_mem hI hI)
    (isCountableIn_prod hI hI hc hc)
    (R := fun p γ ↦ ∃ a ∈ I, ∃ b ∈ I, p = ZFSet.pair a b ∧ R a b γ)
    (by zfdef [hd]) fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨γ, hγ, hr⟩ := h a ha b hb
      exact ⟨γ, hγ, a, ha, b, hb, rfl, hr⟩
  refine ⟨β, hb, fun a ha b hb ↦ ?_⟩
  obtain ⟨γ, hγ, a', -, b', -, heq, hr⟩ := he _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨γ, hγ, hr⟩

/-- Reflect countable-ordinal witnesses to pairs of finite supports simultaneously. -/
theorem exists_pattern_club (hd : Definable3 M R)
    (h : ∀ F ∈ finSubsetsIn M (aleph1In M), ∀ G ∈ finSubsetsIn M (aleph1In M),
      ∃ γ ∈ aleph1In M, R F G γ) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ δ ∈ C,
      ∀ F ∈ finSubsetsIn M δ, ∀ G ∈ finSubsetsIn M δ, ∃ γ ∈ δ, R F G γ := by
  have hW := aleph1In_mem (M := M)
  have hP := finSubsetsIn_mem hW
  let Q (η β : ZFSet.{u}) := ∀ F ∈ finSubsetsIn M (aleph1In M), F ⊆ η →
    ∀ G ∈ finSubsetsIn M (aleph1In M), G ⊆ η → ∃ γ ∈ β, R F G γ
  have hex : ∀ η ∈ aleph1In M, ∃ β ∈ aleph1In M, Q η β := by
    intro η hη
    have hηM := trans hW hη
    have hup := finSubsets_mono hηM hW (isOrdinal_aleph1In.subset_of_mem hη)
    obtain ⟨β, hb, he⟩ := countable_pair_bound (finSubsetsIn_mem hηM)
      (isCountableIn_finSubsetsIn hηM (isCountableIn_of_mem_aleph1In hη)) hd
      fun F hF G hG ↦ h F (hup hF) G (hup hG)
    exact ⟨β, hb, fun F hF hf G hG hg ↦ he F
      (mem_finSubsetsIn_of_finite hηM (finite_of_mem_finSubsetsIn hW hF) hf)
      G (mem_finSubsetsIn_of_finite hηM (finite_of_mem_finSubsetsIn hW hG) hg)⟩
  obtain ⟨C, hC, hc, hcl⟩ := exists_club_closed (R := Q) (by zfdef [hd]) hex
  refine ⟨C, hC, hc, fun δ hδ F hF G hG ↦ ?_⟩
  obtain ⟨h₀, hcl⟩ := hcl δ hδ
  have hδM := trans hW (hc.1 hδ)
  have ho := isOrdinal_aleph1In.mem (hc.1 hδ)
  have hup := finSubsets_mono hδM hW (isOrdinal_aleph1In.subset_of_mem (hc.1 hδ))
  have hf := union_mem_finSubsetsIn hδM hF hG
  obtain ⟨η, hη, hs⟩ := exists_bound_of_finite (finite_of_mem_finSubsetsIn hδM hf)
    (subset_of_mem_finSubsetsIn hδM hf) (hc.1 hδ) h₀ fun γ hγ ↦
      let ⟨β, hb, h, _⟩ := hcl γ hγ
      ⟨β, hb, h⟩
  obtain ⟨β, hb, -, β', hb', hr⟩ := hcl η hη
  obtain ⟨γ, hγ, h⟩ := hr F (hup hF) (fun _ hi ↦ hs (ZFSet.mem_union.mpr (.inl hi)))
    G (hup hG) (fun _ hi ↦ hs (ZFSet.mem_union.mpr (.inr hi)))
  exact ⟨γ, ho.mem_trans hγ (ho.mem_trans hb' hb), h⟩

end TopologyByExample.Forcing.Internal
