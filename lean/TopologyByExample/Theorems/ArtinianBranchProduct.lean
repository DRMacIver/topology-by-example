/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranchActions
public import TopologyByExample.Theorems.ArtinianBranchCovers
public import TopologyByExample.Theorems.ArtinianBranchDimension
public import TopologyByExample.Theorems.ArtinianBranchPointed
public import TopologyByExample.Theorems.ArtinianBranchSeparation
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
import TopologyByExample.Theorems.ArtinianEndModels
import TopologyByExample.Theorems.FixedPointCovers

/-!
# Creating cut points without adding closed points

Mark the product of a finite space and a space with a long initial
chain at the bottom of each closed vertical line over a closed point.
Attach a chain without a last point at each mark. This gives cut points
and allows control of pseudonormality while preserving the symmetry
group and all the algebraic invariants of the original product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

variable {X ι T F Y : Type u} [TopologicalSpace X] [TopologicalSpace T]
  [TopologicalSpace F] [TopologicalSpace Y]

open ChainAttachment (Agreement mark marks_incomparable marks_permuted product_no_cut
  product_no_closed finite_closed_nonempty)

variable [ArtinianSpace T] [T0Space T] [HereditarilyConnectedSpace T] [Nonempty T]

/-- A branch no larger than the original space and satisfying all its local
size and covering bounds preserves the simultaneous invariants. -/
theorem agreement [Finite ι] [ArtinianSpace X] [T0Space X] [Infinite X]
    [PreconnectedSpace X] {a : ι → X}
    (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) (hu : ∃ x y : X, ¬x ⤳ y ∧ ¬y ⤳ x)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (ht : ¬HasClosedPoint T) (hs : #T ≤ #X)
    (hf : LocallyFiniteSpace X → LocallyFiniteSpace T)
    (hl : LocallyCountableSpace X → LocallyCountableSpace T)
    (hcc : CountablyCompactSpace X → CountablyCompactSpace T)
    (hll : LindelofSpace X → LindelofSpace T) :
    Agreement (Branches a T) X := by
  have : CoherentSpace T := HereditarilyConnectedSpace.coherent
  have hi : PreservesOld a T := preserves hn hc hu
  obtain ⟨F, _⟩ := actions hi ha hp
  obtain ⟨hh, hst⟩ := action_signs hi ha hp
  have hk : CompactSpace X → CompactSpace T :=
    fun _ ↦ (hn hasClosedPoint_of_compactSpace_t0Space).elim
  obtain ⟨h1, h2, h3⟩ := covers (a := a) hk hcc hll
  have he : ¬HasClosedPoint (Branches a T) := no_closed hn ht
  exact Agreement.of_deformation retraction inclusion (fun _ ↦ rfl) homotopic
    (cardinality hs) ⟨h1, h2, h3, coherent_iff, local_iff hf hl⟩ pointed_iff
    (iff_of_false (fun _ ↦ he FixedPointProperty.hasClosedPoint)
      (fun _ ↦ hn FixedPointProperty.hasClosedPoint)) F hst hh

private theorem incomparable [Nontrivial F] [T0Space F] [Nontrivial Y] [T0Space Y]
    {b : Y} (hb : ∀ y, b ⤳ y) : ∃ x y : F × Y, ¬x ⤳ y ∧ ¬y ⤳ x := by
  have h : ∃ p q : F, ¬p ⤳ q := by
    obtain ⟨p, q, hp⟩ := exists_pair_ne F
    by_contra! h
    exact hp ((h p q).antisymm (h q p)).eq
  obtain ⟨p, q, hp⟩ := h
  obtain ⟨y, hy⟩ := exists_ne b
  exact ⟨(p, b), (q, y), fun h ↦ hp (specializes_prod.mp h).1,
    fun h ↦ hy (((specializes_prod.mp h).2).antisymm (hb y)).eq⟩

/-- Simultaneous properties of an extension with cut points and no closed points. -/
structure ProductExtension (F Y T E : Type u) [TopologicalSpace F] [TopologicalSpace Y]
    [TopologicalSpace T] [TopologicalSpace E] : Prop extends Agreement E (F × Y) where
  /-- Absence of closed points. -/
  noClosed : ¬HasClosedPoint E
  /-- Existence of a cut point. -/
  cuts : HasCutPoint E
  /-- Collectionwise Hausdorffness. -/
  collectionwise : CollectionwiseHausdorffSpace E
  /-- Failure of normality. -/
  notNormal : ¬NormalSpace E
  /-- Failure of extremal disconnectedness. -/
  notExtremal : ¬ExtremallyDisconnected E
  /-- Pseudonormality is controlled by sizes of closed sets. -/
  pseudo : PseudonormalSpace E ↔
    (∀ K : Set Y, IsClosed K → K.Nonempty → ¬K.Countable) ∧
    (∀ K : Set T, IsClosed K → K.Nonempty → ¬K.Countable)
  /-- Exact effect on covering dimension at most one. -/
  dimension : DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y) ∧ UltraconnectedSpace Y

/-- Attach a branch without a last point at the bottom of each closed
vertical line of a connected product. -/
theorem product_extension [Finite F] [Nontrivial F] [T0Space F] [PreconnectedSpace F]
    [Infinite Y] [ArtinianSpace Y] [T0Space Y]
    (h : InitialChain Y (Nat.card F)) (hy : ¬HasClosedPoint Y)
    (ht : ¬HasClosedPoint T) (hs : #T ≤ #(F × Y))
    (hf : LocallyFiniteSpace (F × Y) → LocallyFiniteSpace T)
    (hl : LocallyCountableSpace (F × Y) → LocallyCountableSpace T)
    (hcc : CountablyCompactSpace (F × Y) → CountablyCompactSpace T)
    (hll : LindelofSpace (F × Y) → LindelofSpace T) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ProductExtension F Y T E := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Nonempty (closedPoints F) := finite_closed_nonempty
  have : UltraconnectedSpace T := HereditarilyConnectedSpace.ultraconnectedSpace
  have := ArtinianSpace.alexandrov (X := Y)
  obtain ⟨b, hb⟩ := (ArtinianEnds.End.generic_of_initial h).out
  have : PreconnectedSpace Y := by
    refine ⟨?_⟩
    rintro U V hu hv _ ⟨x, _, hx⟩ ⟨y, _, hy⟩
    exact ⟨b, mem_univ b, (hb x).mem_open hu hx, (hb y).mem_open hv hy⟩
  let E := Branches (mark (F := F) b) T
  have hn : ¬HasClosedPoint (F × Y) := product_no_closed hy
  have ha : Agreement E (F × Y) := agreement hn product_no_cut (incomparable hb)
    (marks_incomparable b) (marks_permuted h hb) ht hs hf hl hcc hll
  exact ⟨E, inferInstance, ha, no_closed hn ht, hasCutPoint, collectionwise hn ht, not_normal,
    not_extremal b, pseudo_iff hb, dimension_mark_iff hb⟩

end TopologyByExample.Branches
