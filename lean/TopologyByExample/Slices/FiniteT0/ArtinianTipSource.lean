/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleRigid
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Finite equators for products with closed fibres collapsed

Use a rigid equator and attach one leaf at every point. The resulting
short leaf distinguishes the columns of a product with a rooted
marker. The marker controls the action while the suspension keeps
its homotopy type and the obstruction to pointed contractions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FastCap Decoration FrameOrder

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {k : Kind}

private theorem signature (h : Source X k) : Signature (TwoPoleExtension X) k :=
  h.toSignature.transfer (Suspension.homeomorph X).symm.toHomotopyEquiv

private theorem connected [Nonempty X] (h : Source X k) (hc : k.data.simplyConnected = true) :
    ConnectedSpace X := by
  have : PathPreconnectedSpace X :=
    TwoPoleExtension.simplyConnectedSpace_iff.mp ((signature h).data.simplyConnected.mpr hc)
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  infer_instance

private theorem not_pointed (h : Source X k) (hn : k.pointed = false) :
    ¬Contracts (TwoPoleExtension X) := by
  let e := (Suspension.homeomorph X).toHomotopyEquiv
  exact fun hc ↦ h.failure hn (PointedContractions.all_of_retract e.toFun e.invFun
    (Suspension.homeomorph X).symm_apply_apply hc)

/-- Every rooted marker can be combined with a finite equator with
simply connected suspension and a failure of pointed contractions. -/
theorem tip_source (k : Kind) (hc : k.data.simplyConnected = true) (hn : k.pointed = false)
    {g a s : Bool} (hm : Marker g a s) :
    ∃ (F : Type) (_ : TopologicalSpace F) (_ : Finite F) (_ : T0Space F) (_ : ConnectedSpace F),
      HomeomorphismFixedPointProperty F ∧ (RigidSpace F ↔ g = true) ∧
      (AbelianHomeomorphismGroup F ↔ a = true) ∧ (Stabilizers F ↔ s = true) ∧
      Signature (TwoPoleExtension F) k ∧ ¬Contracts (TwoPoleExtension F) := by
  obtain ⟨A, _, _, _, ha, _⟩ := prepare k 0
  obtain ⟨Y, _, _, _, _, _, _, _, hy, hg, hab, hs⟩ := hm
  let : TopologicalSpace A := Topology.upperSet _
  let : Topology.IsUpperSet A := ⟨rfl⟩
  let S := Single.Space A
  let : Topology.IsUpperSet (S × Y) := Topology.IsUpperSet.prod
  have : Nonempty S := ⟨of (Classical.arbitrary A)⟩
  have hx : Source S k := ha.toSource.decorate univ
  have hp : Source (S × Y) k :=
    hx.extend RootedProduct.projection (fun _ ↦ ⟨le_rfl, bot_le⟩)
  have : ConnectedSpace S := connected hx hc
  have : RigidSpace S := rigidSpace_iff.mpr (Single.rigid.mpr ha.rigid)
  have hleaf : ShortLeaf S := by
    obtain ⟨m, _, hmin⟩ := Finite.exists_le_maximal (α := Sᵒᵈ) (p := fun _ ↦ True)
      (a := OrderDual.toDual (Classical.arbitrary S)) trivial
    have hl : ShortLeaves S := short (fun _ _ ↦ trivial)
    obtain ⟨t, _, ht, he⟩ := hl (OrderDual.ofDual m) (fun _ l ↦ hmin.2 trivial l)
    exact ⟨t, ht, he⟩
  have hr : HomeomorphismFixedPointProperty S :=
    ⟨fun f ↦ ⟨Classical.arbitrary S, by rw [RigidSpace.out f]; rfl⟩⟩
  have hu : AbelianHomeomorphismGroup S := ⟨fun f g ↦ by rw [RigidSpace.out f, RigidSpace.out g]⟩
  have hst : ¬Stabilizers S := by
    intro h
    obtain ⟨f, _, hf⟩ := h (Classical.arbitrary S)
    exact hf (RigidSpace.out f)
  refine ⟨S × Y, inferInstance, inferInstance, t0Space_of_isUpperSet, connected hp hc,
    (Columns.hfpp hleaf hy).mpr hr, ?_, ?_, ?_, signature hp, not_pointed hp hn⟩
  · exact (Columns.rigid hleaf hy).trans ((and_iff_right (inferInstance : RigidSpace S)).trans hg)
  · exact (Columns.abelian hleaf hy).trans ((and_iff_right hu).trans hab)
  exact (Columns.stabilizers hleaf hy).trans ((or_iff_right hst).trans hs)

/-- A finite connected equator with a prescribed choice between rigidity
and a noncommuting action having a trivial point stabiliser. -/
@[expose] def TipEquator (k : Kind) (r : Bool) : Prop :=
  ∃ (F : Type) (_ : TopologicalSpace F) (_ : Finite F) (_ : T0Space F) (_ : ConnectedSpace F),
    HomeomorphismFixedPointProperty F ∧ (RigidSpace F ↔ r = true) ∧
    (AbelianHomeomorphismGroup F ↔ r = true) ∧ ¬Stabilizers F ∧
    Signature (TwoPoleExtension F) k ∧ ¬Contracts (TwoPoleExtension F)

private theorem equator_of_marker (k : Kind) (hc : k.data.simplyConnected = true)
    (hn : k.pointed = false) (r : Bool) : TipEquator k r := by
  have h : Marker r r false := by
    cases r
    · exact Marker.nonabelian
    exact Marker.trivial
  obtain ⟨F, _, _, _, _, hf, hg, hab, hs, hh, hp⟩ := tip_source k hc hn h
  exact ⟨F, inferInstance, inferInstance, inferInstance, inferInstance, hf,
    hg, hab, mt hs.mp Bool.false_ne_true, hh, hp⟩

/-- Two choices of symmetry for each of three types of simply connected suspension. -/
theorem tip_examples (r : Bool) :
    TipEquator (.unit false) r ∧ TipEquator .weak r ∧ TipEquator .torsion r :=
  ⟨equator_of_marker (.unit false) rfl rfl r, equator_of_marker .weak rfl rfl r,
    equator_of_marker .torsion rfl rfl r⟩

end TopologyByExample.FinitePoset.Extended.Poles
