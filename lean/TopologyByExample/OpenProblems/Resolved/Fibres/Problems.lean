/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Extension
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Pseudocompact group topologies under GCH

These applications answer the retopologisation and divisible-summand
questions in the GCH model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Opit2Ch38To55

theorem Stops.no_sequence {G : Type} [AddCommGroup G] [TopologicalSpace G]
    [IsTopologicalAddGroup G] (h : Stops G) : ¬ HasNontrivialConvergentSequence G := by
  intro hs
  obtain ⟨f, x, hf, ht⟩ := hs.out
  have he : ∀ᶠ n in atTop, f n - x = 0 := h _ (by simpa using ht.sub_const x)
  obtain ⟨n, hn⟩ := eventually_atTop.mp he
  exact Nat.ne_of_lt (Nat.lt_succ_self n) (hf ((sub_eq_zero.mp (hn n le_rfl)).trans
    (sub_eq_zero.mp (hn (n + 1) (Nat.le_succ _))).symm))

theorem multiplicative {G : Type} [CommGroup G] (h : Admissible (Additive G)) :
    ∃ t : TopologicalSpace G, @IsTopologicalGroup G t _ ∧ @T2Space G t ∧
      @PseudocompactSpace G t ∧ ¬ @HasNontrivialConvergentSequence G t := by
  obtain ⟨u, hu, h₂, hp, hs⟩ := h
  have htop : @IsTopologicalGroup (Multiplicative (Additive G)) u _ := inferInstance
  exact ⟨u, htop, h₂, hp, hs.no_sequence⟩

/-- TBE-OP-2397. Under GCH a pseudocompactable abelian group admits a
pseudocompact topology without nontrivial convergent sequences. -/
theorem op2397_of_gch (h : Cardinals.GCH.{0}) :
    DikranjanShakhmatovPseudocompactAbelianHasTopologyNoConvSeq := by
  rintro G _ ⟨t, hg, ht, hp⟩
  have : T2Space (Additive G) := ht
  have : PseudocompactSpace (Additive G) := hp
  exact multiplicative (retopologise h)

/-- TBE-OP-3267. Under GCH the divisible subgroup or the reduced quotient
of a countably compactable abelian group is pseudocompactable. -/
theorem op3267_of_gch (h : Cardinals.GCH.{0}) :
    DikranjanShakhmatovDivisibleOrReducedInClassP := by
  rintro G _ ⟨t, hg, ht, hc⟩ D R _ φ hd hr hk
  have : T2Space (Additive G) := ht
  have : PseudocompactSpace (Additive G) := PseudocompactSpace.of_countablyCompactSpace (X := G)
  let δ := MonoidHom.toAdditive D.subtype
  let ψ := MonoidHom.toAdditive φ
  have he (g : Additive G) : ψ g = 0 ↔ g ∈ δ.range := by
    constructor
    · intro hg
      exact ⟨Additive.ofMul ⟨_, (hk g.toMul).mp hg⟩, rfl⟩
    rintro ⟨y, rfl⟩
    exact (hk _).mpr y.toMul.property
  have hd' (x : Additive D) (n : ℕ) (hn : 0 < n) : ∃ y, n • y = x := by
    obtain ⟨y, hy, he⟩ := hd.1 _ x.toMul.property n hn
    exact ⟨Additive.ofMul ⟨y, hy⟩, Additive.toMul.injective (Subtype.ext he)⟩
  rcases one_side h δ ψ D.subtype_injective hr he hd' with hD | hR
  · obtain ⟨u, hu, ht, hp, -⟩ := multiplicative hD
    exact Or.inl ⟨u, hu, ht, hp⟩
  obtain ⟨u, hu, ht, hp, -⟩ := multiplicative hR
  exact Or.inr ⟨u, hu, ht, hp⟩

end TopologyByExample.OpenProblems.Resolved.Fibres
