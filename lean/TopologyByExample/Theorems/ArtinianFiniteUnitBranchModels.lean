/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitBranchMasks
public import TopologyByExample.Theorems.ArtinianFiniteUnitBranchProduct
public import TopologyByExample.Theorems.ArtinianTwinModels
import TopologyByExample.Theorems.SierpinskiProduct
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Marked closed points supporting unbounded branches

A finite space with a moving marking provides the closed points
and the homotopy type. The unbounded branches provide cardinality
and local and covering bounds. Their attachment points become cuts.
An optional Sierpiński factor removes the cuts without enlarging
the action group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function ContinuousMap
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open Branches InfiniteBase

universe u

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
  {P : X → Prop} {H D C A : Prop}

/-- The tests for all three markings of the same quotient. -/
structure MarkingOptions (P : X → Prop) (H D C K : Prop) : Prop where
  /-- The quotient has only finitely many symmetries. -/
  finite : FiniteHomeomorphismGroup X
  /-- The original marking gives a marked isolated point. -/
  original : Marks P True True H D C
  /-- A marked conflict for the original marking. -/
  conflict : Conflict P
  /-- Only finitely many points are omitted. -/
  omitted : {x | ¬P x}.Finite
  /-- If the original action was controlled, so is this one. -/
  controlled : K → MarkedFibres.Controlled P
  /-- Two restricted markings without a marked isolated point,
  with a choice of finitely or infinitely many omissions. -/
  reduced : ∀ R : Prop, Marks (reducedMarks P R) False True H D C ∧
    Conflict (reducedMarks P R) ∧ ({x | ¬reducedMarks P R x}.Finite ↔ ¬R)

private theorem options [PreconnectedSpace X] [Infinite X] [ArtinianSpace X]
    (h : ClosedMotion P H D C) (hf : FiniteHomeomorphismGroup X)
    (ho : {x | ¬P x}.Finite) {K : Prop} (hk : K → MarkedFibres.Controlled P) :
    MarkingOptions P H D C K :=
  ⟨hf, h.toMarks, h.conflict, ho, hk, fun R ↦
    ⟨(h.reduce R).1, (h.reduce R).2, reduced_finite ho R⟩⟩

variable [Finite X]

private theorem site_dimension (P : X → Prop) (T : Type u) [TopologicalSpace T]
    [Nonempty T] [UltraconnectedSpace T] :
    DimAtMostOneSpace (SiteExtension P T) ↔ DimAtMostOneSpace X := by
  have hd : Pairwise fun i j : Sites P ↦ Disjoint (closure {i.val}) (closure {j.val}) := by
    intro i j h
    rw [i.property.1.closure_eq, j.property.1.closure_eq, disjoint_singleton]
    exact mt Subtype.ext h
  have hu (i : Sites P) : UltraconnectedSpace (closure {i.val}) := by
    rw [i.property.1.closure_eq]
    exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
      ⟨x, specializes_rfl, (Subsingleton.elim y x) ▸ specializes_rfl⟩
  have h := dimension_iff (T := T) hd hu (le_refl 1)
  exact ⟨fun k ↦ ⟨h.mp k.out⟩, fun k ↦ ⟨h.mpr k.out⟩⟩

variable [T0Space X] [PreconnectedSpace X] [CoherentSpace X]
  [Infinite T] [T0Space T] [ArtinianSpace T] [UltraconnectedSpace T]
  [HereditarilyConnectedSpace T]

/-- Tests for the extension, optionally multiplied by Sierpiński space. -/
theorem site_models (f : Motion P A True H D C) (ht : ¬HasClosedPoint T) :
    TwinTests X T (SiteExtension P T) ∧
    MarkingOptions (extendedMarks (T := T) P) H D True (MarkedFibres.Controlled P) ∧
    MarkingOptions (extendedMarks P ∘ (Prod.fst : SiteExtension P T × Prop → _))
      H D False (MarkedFibres.Controlled P) := by
  obtain ⟨_, b, c, _, _, hb, _, hn, hp⟩ := f.low
  have : Nontrivial X := ⟨c, b, hn⟩
  let i : Sites P := ⟨b, hb, hp trivial⟩
  have : Nonempty (Sites P) := ⟨i⟩
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : ArtinianSpace Prop := inferInstanceAs (WellFoundedLT (Opens Prop))
  have : ArtinianSpace (SiteExtension P T × Prop) := ArtinianSpace.prod
  have : PreconnectedSpace Prop := by
    constructor
    rintro U V hu hv _ ⟨p, -, hp⟩ ⟨q, -, hq⟩
    exact ⟨True, mem_univ _, (SierpinskiProduct.true_specializes p).mem_open hu hp,
      (SierpinskiProduct.true_specializes q).mem_open hv hq⟩
  have : PreconnectedSpace (SiteExtension P T) := Branches.preconnected
  have : AlexandrovDiscrete (SiteExtension P T) := ArtinianSpace.alexandrov
  have : Infinite (SiteExtension P T) :=
    Infinite.of_injective (tip i) (fun _ _ h ↦ (tip.inj h).2)
  have hsize := (mk_le_aleph0 (α := X)).trans (aleph0_le_mk T)
  have hd : ¬ExtremallyDisconnected (SiteExtension P T) := fun _ ↦
    InfiniteBase.no_clopen i.val ⟨i.property.1, isolated_mark (T := T) i⟩
  let e : SiteExtension P T ≃ₕ X := ⟨retraction, inclusion, homotopic.symm,
    by rw [show retraction.comp inclusion = ContinuousMap.id X from ContinuousMap.ext fun _ ↦ rfl]⟩
  have h := extended_motion f ht
  have hf := finite_branch_action ht (sites_incomparable (P := P))
  have ho : {z : SiteExtension P T | ¬extendedMarks P z}.Finite :=
    branch_omissions.mpr ⟨toFinite _, fun j ↦ j.property.2⟩
  have hk : MarkedFibres.Controlled P → MarkedFibres.Controlled (extendedMarks (T := T) P) :=
    controlled_sites ht sites_incomparable (fun j ↦ j.property.2)
  have hu : ∃ z : SiteExtension P T, Unbounded z :=
    ⟨tip i (Classical.arbitrary T), tip_unbounded ht _ _⟩
  obtain ⟨hf', hk'⟩ := product_group (P := extendedMarks P) hu branch_linear hf
  refine ⟨⟨inferInstance, inferInstance, cardinality_right hsize, local_right.1,
    local_right.2, coherent_right, covers_right.1, covers_right.2.1, covers_right.2.2,
    AlgebraicAgreement.of_deformation retraction inclusion (fun _ ↦ rfl) homotopic,
    e.contractibleSpace_iff, pointed_iff, ArtinianSpace.unit_iff_of_equiv e,
    site_dimension P T, not_pseudo_closed i hb, hd, ?_, fun _ ↦ hf⟩,
    options h hf ho hk, options h.product hf' (product_finite_omissions ho) (hk' ∘ hk)⟩
  exact ⟨old b, by rw [← image_singleton]; exact old_closed.isClosedMap _ hb⟩

end TopologyByExample.MarkedFibres.Moving
