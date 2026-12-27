/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerMaster
public import TopologyByExample.Spaces.MartinPowerNearby

/-!
# Matching data on a product with a separating projection

Two countable dense families project injectively onto subsets of
a distinguished factor. Each other coordinate carries its own set
of movable points and its own schedule of protected tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower

/-- One separating factor and an arbitrary power of a second factor. -/
abbrev Total (M B X : Type) := M × (B → X)

/-- Data for the matching argument on a decomposed product. -/
structure Plan {M X L J : Type} [TopologicalSpace M] [TopologicalSpace X]
    (T : Tests M L) (S : Tests X J) (B D E : Type) where
  /-- Control on the separating factor. -/
  c : Control T
  /-- Controls for the other coordinates. -/
  u : B → Control S
  /-- The source family. -/
  d : D → Total M B X
  /-- The target family. -/
  e : E → Total M B X
  denseD : DenseRange d
  denseE : DenseRange e
  injD : Injective (fun a ↦ (d a).1)
  injE : Injective (fun b ↦ (e b).1)
  src : ∀ a, (d a).1 ∈ c.H
  dst : ∀ b, (e b).1 ∈ c.H
  srcAt : ∀ i a, (d a).2 i ∈ (u i).H
  dstAt : ∀ i b, (e b).2 i ∈ (u i).H
  rich : ∀ i, Rich (u i).H

namespace Plan

variable {M X L J B D E : Type} [TopologicalSpace M] [TopologicalSpace X]
  {T : Tests M L} {S : Tests X J} (P : Plan T S B D E)

/-- The master equation controls the first coordinate of a matched pair. -/
def root : Slot D E :=
  (master P.c).slot (fun p ↦ (P.d p.1).1) (fun p ↦ (P.e p.2).1)

/-- The vertical equation uses the original master coordinate on both sides. -/
def side (i : B) : Slot D E :=
  (vertical T (P.u i)).slot (fun p ↦ ((P.d p.1).1, (P.d p.1).2 i))
    (fun p ↦ ((P.d p.1).1, (P.e p.2).2 i))

/-- Index the master by none, the other equations by the remaining indices. -/
def slots : Option B → Slot D E
  | none => P.root
  | some i => P.side i

/-- Previously matched first coordinates of the source family. -/
def sources (K : Finset (D × E)) := (fun p ↦ (P.d p.1).1) '' (K : Set (D × E))

/-- Previously matched first coordinates of the target family. -/
def targets (K : Finset (D × E)) := (fun p ↦ (P.e p.2).1) '' (K : Set (D × E))

theorem finite_sources (K : Finset (D × E)) : (P.sources K).Finite :=
  K.finite_toSet.image _

theorem finite_targets (K : Finset (D × E)) : (P.targets K).Finite :=
  K.finite_toSet.image _

theorem root_hit {K : Finset (D × E)} {f : (master P.c).Move}
    (h : P.root.Fits f K) (p : D × E) (hp : p ∈ K) :
    f.map (P.d p.1).1 = (P.e p.2).1 := h p hp

theorem side_hit (i : B) {K : Finset (D × E)} {f : (vertical T (P.u i)).Move}
    (h : (P.side i).Fits f K) (p : D × E) (hp : p ∈ K) :
    f.map ((P.d p.1).1, (P.d p.1).2 i) = ((P.d p.1).1, (P.e p.2).2 i) := h p hp

theorem source_mem {K : Finset (D × E)} {p : D × E} (hp : p ∈ K) :
    (P.d p.1).1 ∈ P.sources K := ⟨p, hp, rfl⟩

theorem target_mem {K : Finset (D × E)} {p : D × E} (hp : p ∈ K) :
    (P.e p.2).1 ∈ P.targets K := ⟨p, hp, rfl⟩

theorem fixed_backward {K : Finset (D × E)} {f : (master P.c).Move}
    (h : P.root.Fits f K) {b : E} (hb : (P.e b).1 ∉ P.targets K) :
    f.map.symm (P.e b).1 ∉ P.sources K := by
  rintro ⟨p, hp, he⟩
  apply hb
  exact ⟨p, hp, (P.root_hit h _ hp).symm.trans (f.map.eq_symm_apply.mp he)⟩

end Plan

end TopologyByExample.MartinPower
