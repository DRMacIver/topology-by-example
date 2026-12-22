/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianForkTests
import Mathlib.Tactic.TypeStar

/-!
# Closed points with a common generalisation over a noncompact product

At each minimal point on each closed vertical line, add two successive
chains. The final space fails collectionwise Hausdorffness while retaining
the product's action, covering properties and every positive dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A single initial chain supplies initial chains at every minimum. -/
theorem InitialChain.initialChains {Y : Type*} [TopologicalSpace Y] [T0Space Y] {k : ℕ}
    (h : InitialChain Y k) : InitialChains Y k := by
  obtain ⟨f, hf, hl⟩ := h
  intro b hb
  have hs : f 0 ⤳ b := by
    rcases hl b with ⟨i, hi⟩ | hu
    · exact hi ▸ (hf 0 i).mpr (Fin.zero_le _)
    exact hu 0
  refine ⟨f, hb _ hs, hf, fun y _ ↦ hl y, ?_⟩
  intro i y hy
  rcases hl y with he | hu
  · exact he
  exact ⟨i, ((hu i).antisymm hy).eq⟩

namespace ForkArms

open ChainAttachment
open MarkedFibres.InfiniteBase (IsolatedCuts Controlled)

universe u

/-- Two successive arms at every isolated point of each closed vertical line. -/
abbrev Product (F Y : Type u) [TopologicalSpace F] [TopologicalSpace Y] (m : Fin 3) :=
  Space (MultiMarks.point (F := F) (Y := Y)) m

/-- The simultaneous conclusions of the two successive attachments. -/
structure Properties (F Y : Type u) [TopologicalSpace F] [TopologicalSpace Y] (m : Fin 3) :
    Prop extends Agreement (Product F Y m) (F × Y) where
  /-- Both kinds of tips are closed. -/
  closed : HasClosedPoint (Product F Y m)
  /-- A single link gives cut points and two links exclude them. -/
  cuts : HasCutPoint (Product F Y m) ↔ m = 0
  /-- Every cut point is isolated and nonclosed. -/
  isolated : IsolatedCuts (Product F Y m)
  /-- Every point is controlled by a point neither isolated nor closed. -/
  control : Controlled (univ : Set (Product F Y m))
  /-- A pair of closed tips cannot be separated. -/
  notCollectionwise : ¬CollectionwiseHausdorffSpace (Product F Y m)
  /-- A tip and the first extension cannot be separated. -/
  notPseudo : ¬PseudonormalSpace (Product F Y m)
  /-- Normality fails as well. -/
  notNormal : ¬NormalSpace (Product F Y m)
  /-- The second attachment point is not isolated. -/
  notExtremal : ¬ExtremallyDisconnected (Product F Y m)
  /-- All positive covering dimension bounds are preserved. -/
  dimension : ∀ d : ℕ, 1 ≤ d → (CoveringDimLe (Product F Y m) d ↔ CoveringDimLe (F × Y) d)
  /-- In particular the dimension at most one test is unchanged. -/
  dimOne : DimAtMostOneSpace (Product F Y m) ↔ DimAtMostOneSpace (F × Y)

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y] {m : Fin 3}
  [Finite F] [Nonempty F] [T0Space F] [PreconnectedSpace F]
  [Infinite Y] [ArtinianSpace Y] [T0Space Y] [UltraconnectedSpace Y]

/-- Products with long initial chains admit both choices of cut points
while retaining a pair of closed points with no disjoint neighbourhoods. -/
theorem properties (h : InitialChains Y (Nat.card F)) (hn : ¬HasClosedPoint Y)
    (hm : m < ⊤) : Properties F Y m := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Nonempty (MultiMarks.Indices F Y) := MultiMarks.nonempty
  have : Finite (MultiMarks.Indices F Y) := MultiMarks.finite
  have hl : RigidChainProduct.PreservesLines F Y := h.preserves
  have hc : ¬HasClosedPoint (F × Y) := product_no_closed hn
  have hk : ¬HasCutPoint (F × Y) := MultiMarks.no_cut hn
  have hp : ¬PseudonormalSpace (Product F Y m) := not_pseudonormal hm
  have hd (d : ℕ) (h' : 1 ≤ d) :
      CoveringDimLe (Product F Y m) d ↔ CoveringDimLe (F × Y) d :=
    (dimension h').trans (MultiMarks.terminal_dimension h')
  exact ⟨ForkArms.agreement hc hm MultiMarks.antichain (MultiMarks.permuted hl),
    new_closed hm, has_cut_iff hc hk, isolated hc hk,
    controlled hc hm MultiMarks.antichain (MultiMarks.permuted hl)
      (MultiMarks.controlled_product hl (MultiMarks.controlled h hn)),
    not_collectionwise hc hm, hp, fun _ ↦ hp PseudonormalSpace.of_normal, not_extremal,
    hd, ⟨fun h' ↦ ⟨(hd 1 le_rfl).mp h'.out⟩, fun h' ↦ ⟨(hd 1 le_rfl).mpr h'.out⟩⟩⟩

end ForkArms

end TopologyByExample
