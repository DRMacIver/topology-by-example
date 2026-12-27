/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemStationary
public import TopologyByExample.Spaces.LadderSystemDevelopment

/-!
# Ordinal ladders and labels on their rungs

One can give all rungs the same label or use their numbers
as labels. Either way the ladder projections are cofinal at the tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Order

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ}

/-- An increasing cofinal sequence at every chosen tip. -/
abbrev Ladders (S : Set Γ) := ∀ a : S, Ladder a.val

/-- Choose the ladders on a subset of the ordinals of countable cofinality. -/
def chooseLadders (h : S ⊆ limits Γ) : Ladders S :=
  fun a ↦ Classical.choice (h a.property)

namespace Ladder

variable {x y : Γ} (s : Ladder x) (t : Ladder y)

theorem avoids_lower (h : y < x) :
    ∃ k, ∀ n ≥ k, s.rung n ∉ range t.rung := by
  obtain ⟨k, hk⟩ := s.cofinal y h
  refine ⟨k, fun n hn ↦ ?_⟩
  rintro ⟨m, he⟩
  exact ((t.below m).trans (hk.trans_le (s.strict.monotone hn))).ne he

theorem avoids_higher (h : x < y) :
    ∃ k, ∀ n ≥ k, s.rung n ∉ range t.rung := by
  obtain ⟨m, hm⟩ := t.avoids_lower s h
  have hf := ((finite_lt_nat m).image t.rung).preimage s.strict.injective.injOn
  obtain ⟨k, hk⟩ := hf.bddAbove
  refine ⟨k + 1, fun n hn ↦ ?_⟩
  rintro ⟨l, he⟩
  by_cases hl : l < m
  · exact (Nat.not_succ_le_self k) (hn.trans (hk (show s.rung n ∈ t.rung '' {r | r < m}
      from ⟨l, hl, he⟩)))
  exact hm l (le_of_not_gt hl) ⟨n, he.symm⟩

end Ladder

namespace Ladders

variable (L : Ladders S) (tag : ℕ → T)

/-- The ladder space with each rung indexed by an ordinal and a label. -/
def system : Data S (Γ × T) where
  s i n := ((L i).rung n, tag n)
  inj i _ _ h := (L i).strict.injective (congrArg Prod.fst h)
  apart {i j} h := by
    have aux : ∃ k, ∀ n ≥ k, (L i).rung n ∉ range (L j).rung :=
      (lt_or_gt_of_ne (mt Subtype.ext h)).elim ((L i).avoids_higher (L j))
        ((L i).avoids_lower (L j))
    obtain ⟨k, hk⟩ := aux
    refine ⟨k, fun n hn ↦ ?_⟩
    rintro ⟨m, he⟩
    exact hk n hn ⟨m, congrArg Prod.fst he⟩

theorem graded : (L.system id).Graded :=
  ⟨Prod.snd, fun _ k ↦ ⟨k, fun _ h ↦ h⟩⟩

end Ladders

end TopologyByExample.LadderSystems
