/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Products
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Simultaneous replacement of arbitrarily many factors

Fewer than 𝔟 extra α₁ coordinates still give an α₁ product. When
the original factors are non-indiscrete, that size restriction is
automatic in every positive case of the product problem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Companion

open CardinalCharacteristics

variable {I : Type} {X K : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (K i)]
  {k : Kind}

private theorem distribute (z : ∀ i, X i × K i) :
    Matches z (fun p ↦ (fun i ↦ (p i).1, fun i ↦ (p i).2)) := by
  refine ⟨fun _ _ h ↦ funext fun i ↦ Prod.ext
    (congrFun (Prod.mk.inj h).1 i) (congrFun (Prod.mk.inj h).2 i), fun a ↦ ?_⟩
  constructor
  · intro ht
    exact tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp ht.fst_nhds i).prodMk_nhds
      (tendsto_pi_nhds.mp ht.snd_nhds i)
  intro ht
  exact (tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp ht i).fst_nhds).prodMk_nhds
    (tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp ht i).snd_nhds)

/-- Collect all the auxiliary coordinates in one α₁ space. -/
theorem WithOne.pi (hi : #I < boundingNumber) {p : ∀ i, K i}
    (h : ∀ i, WithOne (p i) (X i)) : WithOne p (∀ i, X i) := by
  choose E u f he hf using h
  let _ : ∀ i, TopologicalSpace (E i) := u
  have ha : Space .one (∀ i, E i) :=
    one_pi_of_small ((mk_subtype_le _).trans_lt hi) he
  exact ⟨(∀ i, E i), inferInstance, _, ha, (distribute _).comp (Matches.pi hf)⟩

/-- In one direction no extra hypotheses on any factor are needed. -/
theorem Represents.of_pi (h : ∀ i, Represents (X i) (K i)) (hs : Space k (∀ i, K i)) :
    Space k (∀ i, X i) := by
  constructor
  intro p
  choose f hf using fun i ↦ (h i).into (p i)
  exact (Matches.pi hf).selects (hs.out _)

/-- The four product properties preserved by multiplication by α₁ spaces. -/
theorem Represents.pi_iff [∀ i, Nonempty (X i)] [∀ i, NontrivialTopology (X i)]
    (h : ∀ i, Represents (X i) (K i)) (hk : k ≠ .half) :
    Space k (∀ i, K i) ↔ Space k (∀ i, X i) := by
  refine ⟨Represents.of_pi h, fun hs ↦ ?_⟩
  have h₄ : Space .four (∀ i, X i) :=
    (Arity.four_or_three hs).elim (fun e ↦ e ▸ hs) three_four
  exact of_withOne hk (fun z ↦ WithOne.pi (Arity.small_of_four h₄)
    (fun i ↦ (h i).back (z i))) hs

end TopologyByExample.Alpha.Companion
