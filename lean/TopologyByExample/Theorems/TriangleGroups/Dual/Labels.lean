/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitTrace
public import TopologyByExample.Theorems.OrbitLefschetz.Projection
public import Mathlib.Data.Fintype.Sum

/-!
# Orbit labels on products and disjoint unions

A product action has pairs of orbit labels. In a disjoint union
the label keeps the summand tag. This makes the nine summands
of the tensor complex available for separate trace computations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual

/-- Finite orbit labels for an action given by its translation maps. -/
structure Labels {G S : Type} (a : G → S → S) where
  /-- The orbit type. -/
  I : Type
  /-- Finiteness in a quotient by a finite-index subgroup. -/
  [finite : Finite I]
  /-- The orbit label. -/
  π : S → I
  /-- A chosen representative of each orbit. -/
  rep : I → S
  /-- A representative has the given label. -/
  section_eq : ∀ x, π (rep x) = x
  /-- Labels coincide exactly on translates. -/
  eq : ∀ x y, π x = π y ↔ ∃ g, a g y = x

attribute [instance] Labels.finite

namespace Labels

variable {G H S T : Type} {a : G → S → S} {b : H → T → T}

/-- Label pairs for the direct product action. -/
def pair (P : Labels a) (Q : Labels b) :
    Labels (fun g : G × H ↦ Prod.map (a g.1) (b g.2)) where
  I := P.I × Q.I
  π := Prod.map P.π Q.π
  rep := Prod.map P.rep Q.rep
  section_eq x := Prod.ext (P.section_eq x.1) (Q.section_eq x.2)
  eq x y := by
    rw [Prod.ext_iff]
    change P.π x.1 = P.π y.1 ∧ Q.π x.2 = Q.π y.2 ↔ _
    rw [P.eq, Q.eq]
    exact ⟨fun ⟨⟨g, hg⟩, ⟨h, hh⟩⟩ ↦ ⟨(g, h), Prod.ext hg hh⟩,
      fun ⟨g, hg⟩ ↦ ⟨⟨g.1, congrArg Prod.fst hg⟩, ⟨g.2, congrArg Prod.snd hg⟩⟩⟩

/-- Keep the tag of a disjoint union. -/
def sum {c : G → T → T} (P : Labels a) (Q : Labels c) :
    Labels (fun g ↦ Sum.map (a g) (c g)) where
  I := P.I ⊕ Q.I
  finite := by
    let := Fintype.ofFinite P.I
    let := Fintype.ofFinite Q.I
    exact Finite.of_fintype _
  π := Sum.map P.π Q.π
  rep := Sum.map P.rep Q.rep
  section_eq x := by cases x <;> simp [P.section_eq, Q.section_eq]
  eq x y := by
    cases x <;> cases y <;> simp [P.eq, Q.eq]

/-- Use the orbit set itself with its quotient representatives. -/
def ofAction (G S : Type) [Group G] [MulAction G S] [Finite (Orbits G S)] :
    Labels (fun (g : G) (x : S) ↦ g • x) where
  I := Orbits G S
  π := orbitOf G
  rep := Quotient.out
  section_eq := Quotient.out_eq
  eq := orbitOf_eq G

/-- Turn concrete orbit labels into a projection for a resolution. -/
def projection [Group G] [MulAction G S] (P : Labels (fun (g : G) (x : S) ↦ g • x)) :
    OrbitLefschetz.Projection G S P.I :=
  ⟨P.π, P.rep, P.section_eq, P.eq⟩

/-- The integral sum of diagonal entries on orbits. -/
def trace (P : Labels a) (F : Module.End ℤ (Ch S)) : ℤ :=
  ∑ᶠ i : P.I, push P.π (F (atom (P.rep i))) i

end Labels

end TopologyByExample.TriangleGroups.Dual
