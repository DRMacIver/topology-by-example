/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerDiagonal
public import TopologyByExample.Forcing.Internal.Reals.TrPreservation
public import TopologyByExample.Forcing.Internal.Reals.TrTower
public import TopologyByExample.Forcing.Collapse.CH
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Changing productivity and triviality without adding reals

Collapsing the continuum to ℵ₁ by countable partial functions preserves every
old Menger test and every old nontrivial automorphism, but produces negative
answers to both universal questions. Over a ground satisfying productivity the
two factors from the block construction must both be new sets of old reals.
Over a ground satisfying triviality every counterexample graph must be new.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

section

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {A b : ZFSet.{u}}

/-- A block family constructed after productivity is destroyed must be new. -/
theorem Mp.BlockFamily.new_family (c : Mp.BlockFamily N A) (h : SameReals M N) (hp : Mp M) :
    A ∉ M := by
  intro hA
  have hold (b) (hb : b ∈ zfNat.{u} 2) : Mp.side N A b ∈ M := by
    unfold Mp.side Mp.EventuallyBit
    rw [cantor_eq h]
    unfold cantorRealsIn
    in_model
  exact (c.counterexample.new_factor h hp).elim
    (fun hn ↦ hn (hold _ zero_mem_two)) (fun hn ↦ hn (hold _ zfNat_one_mem_two))

/-- Each of the two factors determines the block family by removing the sequences
eventually equal to its distinguished bit. Hence both factors are new. -/
theorem Mp.BlockFamily.new_side (c : Mp.BlockFamily N A) (h : SameReals M N) (hp : Mp M)
    (hb : b ∈ zfNat 2) : Mp.side N A b ∉ M := by
  intro hs
  apply c.new_family h hp
  have he : A = ZFSet.sep (fun x ↦ ¬ Mp.EventuallyBit x b) (Mp.side N A b) := by
    ext x
    rw [ZFSet.mem_sep, Mp.mem_side]
    refine ⟨fun hx ↦ ⟨⟨c.binary hx, .inl hx⟩, ?_⟩, fun ⟨⟨_, he⟩, hn⟩ ↦ he.resolve_right hn⟩
    rintro ⟨m, hm, htail⟩
    have eq (a) (ha : a ∈ zfNat.{u} 2) : a = b := by
      obtain ⟨n, hn, hmn, he⟩ := c.both x hx a ha m hm
      exact he.symm.trans (htail n hn hmn)
    exact empty_ne_zfNat_one ((eq _ zero_mem_two).trans (eq _ zfNat_one_mem_two).symm)
  rw [he]
  unfold Mp.EventuallyBit
  in_model

end

section

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- Countably closed forcing preserves the set of reals and ω₁. -/
theorem sameReals_of_sigmaClosed {P : ForcingPoset M.carrier} (hc : IsSigmaClosed M.carrier P)
    (hG : IsGeneric P G) : SameReals M.carrier (M.extend P hG).carrier := by
  have h := subset_genericExtension P hG.one_mem
  refine ⟨h, ?_, sigmaClosed_aleph1In_eq M P hc hG⟩
  ext f
  rw [mem_omegaFunsIn, mem_omegaFunsIn]
  exact ⟨fun ⟨hf, he⟩ ↦ ⟨sigmaClosed_no_new_omega_seq M P hc hG omega_mem hf he, he⟩,
    fun ⟨hf, he⟩ ↦ ⟨h hf, he⟩⟩

variable (hG : IsGeneric (collapsePoset M.carrier) G)

/-- Every ground admits this countably closed extension refuting both statements. -/
theorem collapse_both :
    SameReals M.carrier (M.extend _ hG).carrier ∧
    ¬ Mp (M.extend _ hG).carrier ∧ ¬ Tr (M.extend _ hG).carrier :=
  ⟨sameReals_of_sigmaClosed collapsePoset_isSigmaClosed hG,
    Mp.not_of_chIn (collapsePoset_CH M hG), Tr.not_of_chIn (collapsePoset_CH M hG)⟩

/-- Collapsing over a model of productivity produces two new Menger sets of
old binary reals whose product fails to be Menger. -/
theorem Mp.collapse_adds_factors (hp : Mp M.carrier) :
    ∃ X Y, X ∉ M.carrier ∧ Y ∉ M.carrier ∧ Counterexample (M.extend _ hG).carrier X Y := by
  have h := (collapse_both hG).1
  obtain ⟨A, c⟩ := exists_blockFamily_of_chIn (collapsePoset_CH M hG)
  exact ⟨_, _, c.new_side h hp zero_mem_two, c.new_side h hp zfNat_one_mem_two, c.counterexample⟩

/-- Collapsing over a model of triviality produces a new graph of a nontrivial
automorphism on the old power set of ω modulo finite sets. -/
theorem Tr.collapse_adds_graph (ht : Tr M.carrier) :
    ∃ F, F ∉ M.carrier ∧ Counterexample (M.extend _ hG).carrier F := by
  obtain ⟨h, -, hn⟩ := collapse_both hG
  obtain ⟨F, c⟩ := not_iff_exists.mp hn
  exact ⟨F, c.new_graph h ht, c⟩

end

assert_standard_axioms Mp.collapse_adds_factors
assert_standard_axioms Tr.collapse_adds_graph

end TopologyByExample.Forcing.Internal
