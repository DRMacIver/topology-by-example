/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTwinCovers
public import TopologyByExample.Theorems.ArtinianTwinDimension
public import TopologyByExample.Theorems.ArtinianTwinMotion
public import TopologyByExample.Theorems.ArtinianBranchPointed
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
import all TopologyByExample.Theorems.ArtinianMarkedMotionProduct
import all TopologyByExample.Theorems.ArtinianMarkedCommutingProduct
import TopologyByExample.Theorems.ArtinianEnds

/-!
# Exchanging the unbounded branches of a compact space

The compact part provides the topology up to homotopy. Rigid unbounded branches
provide cardinality and local and covering bounds. Exchange the branches while
acting on the compact part, and mark every point moved by this symmetry.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

open MarkedFibres.Moving ContinuousMap

variable {X Y T : Type u} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]

/-- A motion of the second factor on a product with rigid finite first factor.
If the end has a unique closed point, this motion fixes all closed points. -/
theorem product_motion [Finite X] [T0Space X] [RigidSpace X] [T0Space Y]
    [ArtinianSpace Y] [CollectionwiseHausdorffSpace Y] (hi : InitialChain Y (Nat.card X))
    {g : Y ≃ₜ Y} (hg : FixedByAll g) :
    ∃ f : X × Y ≃ₜ X × Y, FixedByAll f ∧
      ∀ z, IsClosed ({z} : Set (X × Y)) → f z = z := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : HasGenericPoint Y := ArtinianEnds.End.generic_of_initial hi
  have hs : RigidChainProduct.PreservesLines X Y := hi.preserves
  refine ⟨(Homeomorph.refl X).prodCongr g, ?_, ?_⟩
  · rintro e ⟨x, y⟩ h
    exact Prod.ext (congrArg (fun d : X ≃ₜ X ↦ d x)
      (RigidSpace.out (RigidChainProduct.baseOfLines hs e y)))
      (hg (RigidChainProduct.fibreOfLines hs e x y) y (congrArg Prod.snd h))
  intro z hz
  have hy := ((MarkedFibres.InfiniteBase.sections z).2 hz).2
  exact Prod.ext rfl (unique_closed _ _ (by simpa using g.isClosedMap _ hy) hy)

/-- Simultaneous tests on the space before the fixed points are doubled. -/
structure TwinTests (X T E : Type u) [TopologicalSpace X] [TopologicalSpace T]
    [TopologicalSpace E] : Prop where
  /-- The extension is Artinian. -/
  artinian : ArtinianSpace E
  /-- Distinguishability. -/
  t0 : T0Space E
  /-- Cardinality. -/
  size : #E = #T
  /-- Local finiteness. -/
  locallyFinite : LocallyFiniteSpace E ↔ LocallyFiniteSpace X ∧ LocallyFiniteSpace T
  /-- Local countability. -/
  locallyCountable : LocallyCountableSpace E ↔ LocallyCountableSpace T
  /-- Coherence. -/
  coherent : CoherentSpace E ↔ CoherentSpace T
  /-- Compactness. -/
  compact : CompactSpace E ↔ CompactSpace T
  /-- Countable compactness. -/
  countablyCompact : CountablyCompactSpace E ↔ CountablyCompactSpace T
  /-- Lindelöfness. -/
  lindelof : LindelofSpace E ↔ LindelofSpace T
  /-- Agreement on the algebraic invariants. -/
  algebraic : AlgebraicAgreement E X
  /-- Contractibility. -/
  contractible : ContractibleSpace E ↔ ContractibleSpace X
  /-- Pointed contractions. -/
  pointed : (∀ z : E, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) ↔
    ∀ x : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x}
  /-- Existence of a homotopy unit. -/
  unit : AdmitsHSpaceStructure E ↔ AdmitsHSpaceStructure X
  /-- Covering dimension bound. -/
  dimension : DimAtMostOneSpace E ↔ DimAtMostOneSpace X
  /-- A conflict over the pair of closed sets. -/
  notPseudo : ¬PseudonormalSpace E
  /-- The two new isolated points have overlapping closures. -/
  notExtremal : ¬ExtremallyDisconnected E
  /-- A closed point from the compact part. -/
  closed : HasClosedPoint E
  /-- The two groups differ by a finite direct factor. -/
  finite : FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup E

variable [CompactSpace X] [T0Space X] [PreconnectedSpace X] [Countable X]
  [ArtinianSpace X] [CoherentSpace X] [AbelianHomeomorphismGroup X]
  [ArtinianSpace T] [T0Space T] [UltraconnectedSpace T] [RigidSpace T] [Infinite T]

/-- Attach two interchangeable unbounded branches at a closed point and mark all
points moved by the simultaneous branch exchange and original motion. -/
theorem twin_tests (ht : ¬HasClosedPoint T) {f : X ≃ₜ X} (hf : FixedByAll f)
    (hc : ∀ x, IsClosed ({x} : Set X) → f x = x) {x : X} (hx : IsClosed ({x} : Set X)) :
    TwinTests X T (Twins x T) ∧
    ∃ P : Twins x T → Prop, Marks P True False True False True ∧
      MarkedFibres.Controlled P ∧ ({z | ¬P z}.Finite ↔ {y | f y = y}.Finite) ∧
      (¬TorsionHomeomorphismGroup X → Nonperiodic P) := by
  have : PreconnectedSpace (Twins x T) := preconnected
  have : HasClosedPoint (Twins x T) := ⟨old x, by
    rw [← image_singleton]
    exact old_closed.isClosedMap _ hx⟩
  let i := ULift.up.{u} false
  let j := ULift.up.{u} true
  obtain ⟨ha, hfin, htor, g, hg, hc', hj, -, hfix, -⟩ := twin_motion ht hf hc hx
  have hn : ¬ExtremallyDisconnected (Twins x T) :=
    not_extremal_repeated (i := i) (j := j) (by decide) rfl
  have hsize := (mk_le_aleph0 (α := X)).trans (aleph0_le_mk T)
  have hdim := one_mark_dimension (a := fun _ : ULift.{u} Bool ↦ x) (T := T)
    (fun _ ↦ rfl) hx (le_refl 1)
  let e : Twins x T ≃ₕ X := ⟨retraction, inclusion, homotopic.symm,
    by rw [show retraction.comp inclusion = ContinuousMap.id X from ContinuousMap.ext fun _ ↦ rfl]⟩
  refine ⟨⟨inferInstance, inferInstance, cardinality_right hsize, local_right.1,
    local_right.2, coherent_right, covers_right.1, covers_right.2.1, covers_right.2.2,
    AlgebraicAgreement.of_deformation retraction inclusion (fun _ ↦ rfl) homotopic,
    e.contractibleSpace_iff, pointed_iff, ArtinianSpace.unit_iff_of_equiv e,
    ⟨fun h ↦ ⟨hdim.mp h.out⟩, fun h ↦ ⟨hdim.mpr h.out⟩⟩,
    not_pseudo_closed i hx, hn, inferInstance, hfin⟩,
    active g, active_marks hg hc' (open_joint i) (hj i) (joint_cut i),
    active_controlled hg, ?_, ?_⟩
  · simpa [active] using hfix
  intro hn
  by_contra hp
  exact hn (htor ⟨fun d ↦ by_contra fun h ↦ hp ⟨d, active_iff hg d, h⟩⟩)

end TopologyByExample.Branches
