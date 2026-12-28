/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.OpenProblems.Resolved.TightModel.Codec

/-!
# The decoded name belongs to the fixed argument pool

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration
open Iterand (checkN mem_checkN checkN_mem isName_checkN)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing

open TreePoset StageChoice

variable {T : ZFSet.{u}}

namespace Codec

variable (c : Codec M D T L)

/-- The ground set bounding every argument. -/
abbrev space (M : CTM.{u}) (T L : ZFSet.{u}) := rangeSet (aleph2In M.carrier) T L

include c in
/-- The bound is in the ground model. -/
theorem bound : space M T L ∈ M.carrier :=
  range_mem aleph2In_mem c.tree c.small.mem

/-- The guessed name tests the diamond row at the current stage. -/
def entry (α C σ p : ZFSet.{u}) :=
  (σ = check ∅ (ZFSet.pair ∅ T) ∧ p = ∅) ∨
  ∃ a ∈ α, ∃ l ∈ L, σ = check ∅ (ZFSet.pair (ZFSet.pair ∅ a) l) ∧
    ∃ y ∈ α, ZFSet.pair α y ∈ c.O.guesses ∧ ∃ β ∈ α, c.link C β p (ZFSet.pair a l) y

/-- The name at a particular cut and carrier. -/
def decoded (α C : ZFSet.{u}) :=
  ZFSet.pairSep (c.entry α C) (checkN (space M T L)) C

/-- Definability of the entry test. -/
theorem entry_def : DefinablePred M.carrier fun ρ ↦ c.entry (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have ht := c.tree
  have hl := c.small.mem
  have hg := c.O.mem
  have he : DefinablePred M.carrier fun ρ ↦
      c.link (ρ 0) (ρ 1) (ρ 2) (ZFSet.pair (ρ 3) (ρ 4)) (ρ 5) := by
    have hj := c.J.mem
    have hu := c.mem
    have hk : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    unfold link
    zfdef [portion_def (V := M.carrier), LevelSelection.Deck.def_apply (V := M.carrier)]
    all_goals first
      | exact fun _ ha _ hb ↦ portion_mem ha hb
      | exact fun _ ha _ hb ↦ apply_mem ha hb
  unfold entry
  zfdef [definable2_check (empty_mem M.carrier)]
  exact he.reindex fun | 0 => 5 | 1 => 0 | 2 => 7 | 3 => 3 | 4 => 2 | _ => 1

/-- Definability of the selected name. -/
theorem graph_def : Definable3 M.carrier fun α C ξ ↦ ξ = c.decoded α C := by
  have hm := checkN_mem c.bound
  have hd : Definable3 M.carrier fun α C ξ ↦ ∀ z ∈ M.carrier, z ∈ ξ ↔
      ∃ σ ∈ checkN (space M T L), ∃ p ∈ C, z = ZFSet.pair σ p ∧ c.entry α C σ p := by
    zfdef
    exact c.entry_def.reindex fun | 0 => 3 | 1 => 4 | 2 => 1 | _ => 0
  refine hd.of_iff fun ρ h ↦ ⟨fun he ↦ ZFSet.ext fun z ↦ ?_, ?_⟩
  · rw [decoded, ZFSet.mem_pairSep]
    refine ⟨fun hz ↦ (he _ (trans (h 2) hz)).mp hz, fun hz ↦ (he _ ?_).mpr hz⟩
    obtain ⟨σ, hs, p, hp, rfl, _⟩ := hz
    exact pair_mem (trans hm hs) (trans (h 1) hp)
  intro he z _
  beta_reduce at he ⊢
  rw [he, decoded, ZFSet.mem_pairSep]

/-- The decoded argument is among those answered by the portfolio. -/
theorem inside (ha : α ∈ M.carrier) (hc : C ∈ M.carrier) (h0 : ∅ ∈ C) :
    c.decoded α C ∈ niceNamePool M.carrier C (check ∅ (space M T L)) := by
  have hu := c.bound
  have hv := check_mem (empty_mem _) hu
  refine (mem_niceNamePool hc hv).mpr ⟨?_, ?_, isName_iff.mpr ?_⟩
  · have hd : Definable2 M.carrier (c.entry α C) := by
      have h : Definable2 M.carrier fun σ p ↦ ∃ a ∈ M.carrier, ∃ B ∈ M.carrier,
          a = α ∧ B = C ∧ c.entry a B σ p := by
        zfdef
        exact c.entry_def.reindex fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3
      refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, ha, _, hc, rfl, rfl, h⟩⟩
      rintro ⟨_, _, _, _, rfl, rfl, hentry⟩
      exact hentry
    exact pairSep_mem hd (checkN_mem hu) hc
  · intro z hz
    obtain ⟨σ, hs, p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hs
    have ht := isTransitive_tc ({check ∅ (space M T L)} : ZFSet.{u})
    have hy := subset_tc _ (ZFSet.mem_singleton.mpr (rfl : check ∅ (space M T L) = _))
    exact ZFSet.pair_mem_prod.mpr ⟨(pair_parts ht (ht _ hy
      (mem_check.mpr ⟨x, hx, rfl⟩))).1, hp⟩
  intro z hz
  obtain ⟨σ, hs, p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
  exact ⟨_, _, rfl, hp, isName_checkN h0 hs⟩

/-- The choice of arguments used at all stages. -/
def target : Target M (space M T L) :=
  ⟨c.decoded, c.graph_def, fun _ ha _ hc h0 ↦ c.inside ha hc h0⟩

end Codec

end Guessing

end TopologyByExample.Forcing.TightIteration
