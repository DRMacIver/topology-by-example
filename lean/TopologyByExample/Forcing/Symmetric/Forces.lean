/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Extension
public import TopologyByExample.Forcing.Forces.Connectives
public import TopologyByExample.Forcing.Extension.Model

/-!
# The same statement in full and symmetric extensions

`P.Forces p s` uses all names, and `S.Forces p s` uses names hereditarily
symmetric for the system `S` on `P`. Both use the forcing relation defined
in the ground. They can give different answers for the same condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {p : ZFSet.{u}} {G : Set ZFSet.{u}} {Q : ZFProperty.{u}}

namespace ForcingPoset

/-- Ordinary forcing of a closed statement. -/
abbrev Forces (P : ForcingPoset M) (p : ZFSet.{u}) (s : Statement Q) :=
  (IsNameDomain.all P).Forces p s

theorem truth_statement (hg : IsGeneric P G) (s : Statement Q) :
    @Q (genericExtension M P.P G) (transitiveZF_genericExtension hg) ↔
      ∃ p ∈ G, P.Forces p s :=
  (IsNameDomain.all P).truth_statement hg s

theorem forces_iff (hm : M.Countable) (hp : p ∈ P.P) (s : Statement Q) :
    P.Forces p s ↔ ∀ G, ∀ hg : IsGeneric P G, p ∈ G →
      @Q (genericExtension M P.P G) (transitiveZF_genericExtension hg) :=
  (IsNameDomain.all P).forces_iff_generic hm hp s

theorem forces_top_iff (P : ForcingPoset M) (hm : M.Countable) (s : Statement Q) :
    P.Forces P.one s ↔ ∀ G, ∀ hg : IsGeneric P G,
      @Q (genericExtension M P.P G) (transitiveZF_genericExtension hg) :=
  (IsNameDomain.all P).forces_top_iff hm s

/-- Prove a forcing assertion on a bundled ground by reasoning in its
extensions. The bundled carrier provides the local instance of ZFC. -/
theorem force_top (M : CTM.{u}) {P : ForcingPoset M.carrier} {s : Statement Q}
    (h : ∀ G, ∀ hg : IsGeneric P G, Q (M.extend P hg).carrier) : P.Forces P.one s :=
  (P.forces_top_iff M.countable s).mpr h

theorem force (M : CTM.{u}) {P : ForcingPoset M.carrier} (hp : p ∈ P.P) {s : Statement Q}
    (h : ∀ G, ∀ hg : IsGeneric P G, p ∈ G → Q (M.extend P hg).carrier) : P.Forces p s :=
  (forces_iff M.countable hp s).mpr h

/-- A constant answer on the generics through p decides forcing at p. -/
theorem forces_iff_of_uniform (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (hp : p ∈ P.P) {s : Statement Q} {R : Prop}
    (h : ∀ G, ∀ hg : IsGeneric P G, p ∈ G → (Q (M.extend P hg).carrier ↔ R)) :
    P.Forces p s ↔ R := by
  rw [forces_iff M.countable hp]
  constructor
  · intro hf
    obtain ⟨G, hg, hpg⟩ := exists_generic_of_countable M.countable P hp
    exact (h G hg hpg).mp (hf G hg hpg)
  exact fun hr G hg hpg ↦ (h G hg hpg).mpr hr

end ForcingPoset

namespace Symmetric.System

variable (S : System P)

/-- Symmetric forcing of a closed statement. -/
abbrev Forces (p : ZFSet.{u}) (s : Statement Q) := S.domain.Forces p s

theorem truth_statement (hg : IsGeneric P G) (s : Statement Q) :
    @Q (S.extension G) (S.model hg) ↔ ∃ p ∈ G, S.Forces p s :=
  S.domain.truth_statement hg s

theorem forces_iff (hm : M.Countable) (hp : p ∈ P.P) (s : Statement Q) :
    S.Forces p s ↔ ∀ G, ∀ hg : IsGeneric P G, p ∈ G → @Q (S.extension G) (S.model hg) :=
  S.domain.forces_iff_generic hm hp s

theorem forces_top_iff (hm : M.Countable) (s : Statement Q) :
    S.Forces P.one s ↔ ∀ G, ∀ hg : IsGeneric P G, @Q (S.extension G) (S.model hg) :=
  S.domain.forces_top_iff hm s

/-- The bundled extension provides the local instance of ZF automatically. -/
theorem force_top {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ)
    {P : ForcingPoset M.carrier} {S : System P} {s : Statement Q}
    (h : ∀ G, ∀ hg : IsGeneric P G, Q (S.extend (M := M) hg).carrier) :
    S.Forces P.one s :=
  (S.forces_top_iff M.countable s).mpr h

theorem force {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ)
    {P : ForcingPoset M.carrier} {S : System P} (hp : p ∈ P.P) {s : Statement Q}
    (h : ∀ G, ∀ hg : IsGeneric P G, p ∈ G → Q (S.extend (M := M) hg).carrier) :
    S.Forces p s :=
  (S.forces_iff M.countable hp s).mpr h

/-- A uniform reading in the symmetric extensions decides forcing at p. -/
theorem forces_iff_of_uniform {Δ : Set ZFSet.{u} → Prop} (M : CTMOf Δ)
    {P : ForcingPoset M.carrier} {S : System P} (hp : p ∈ P.P) {s : Statement Q} {R : Prop}
    (h : ∀ G, ∀ hg : IsGeneric P G, p ∈ G → (Q (S.extend (M := M) hg).carrier ↔ R)) :
    S.Forces p s ↔ R := by
  rw [S.forces_iff M.countable hp]
  constructor
  · intro hf
    obtain ⟨G, hg, hpg⟩ := exists_generic_of_countable M.countable P hp
    exact (h G hg hpg).mp (hf G hg hpg)
  exact fun hr G hg hpg ↦ (h G hg hpg).mpr hr

end Symmetric.System

end TopologyByExample.Forcing
