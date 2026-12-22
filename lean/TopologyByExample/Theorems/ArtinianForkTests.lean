/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianForkCuts
public import TopologyByExample.Theorems.ArtinianMinDimension
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
import TopologyByExample.Theorems.ArtinianInflationSeparation
import Mathlib.Tactic.TypeStar

/-!
# Dimension, separation and group action for two successive attachments

The upper cones of the second marks each consist of the mark and one
closed tip. This gives the dimension bound despite the failure of
collectionwise Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample

universe u

/-- The common invariants of successive attachments compose. -/
theorem ChainAttachment.Agreement.trans {E Y X : Type u} [TopologicalSpace E]
    [TopologicalSpace Y] [TopologicalSpace X] [ArtinianSpace X]
    (h : Agreement E Y) (g : Agreement Y X) : Agreement E X := by
  have := h.artinian
  have := h.t0
  obtain ⟨e, he⟩ := h.deformation
  obtain ⟨f, hf⟩ := g.deformation
  let d := e.trans f
  have hr (x : X) : d (d.symm x) = x := by
    change f (e (e.symm (f.symm x))) = x
    rw [he, hf]
  exact of_deformation d.toFun d.invFun hr d.left_inv.symm (h.size.trans g.size)
    ⟨h.compact.trans g.compact, h.countablyCompact.trans g.countablyCompact,
      h.lindelof.trans g.lindelof, h.coherent.trans g.coherent,
      h.locallyFinite.trans g.locallyFinite, h.locallyCountable.trans g.locallyCountable⟩
    (h.pointed.trans g.pointed) (h.fixed.trans g.fixed) (g.groups.some.trans h.groups.some)
    (h.stabilizers.trans g.stabilizers) (h.homeoFixed.trans g.homeoFixed)

namespace ForkArms

open ChainAttachment
open MarkedFibres.InfiniteBase (Controlled)

variable {X ι : Type u} [TopologicalSpace X] {a : ι → X} {m : Fin 3}

/-- All specialisations of a second mark lie on the same first arm. -/
theorem upper {i : ι} {x : First a} (h : second a i ⤳ x) :
    ∃ j, x = arm i j := by
  cases x with
  | old x => exact (absurd (across.mp h).1 (by decide))
  | arm r s =>
    have hr := (arm_spec.mp h).1
    exact ⟨s, by rw [hr]⟩

/-- Distinct second marks have disjoint closures. -/
theorem disjoint : Pairwise fun i j ↦ Disjoint (closure {second a i}) (closure {second a j}) := by
  intro i j hij
  rw [disjoint_left]
  intro x hi hj
  obtain ⟨l, hl⟩ := upper (specializes_iff_mem_closure.mpr hi)
  obtain ⟨r, hr⟩ := upper (specializes_iff_mem_closure.mpr hj)
  exact hij (arm.inj (hl.symm.trans hr)).1

/-- The closed tip of the first arm is a common specialisation of the
whole closure of the second mark. -/
theorem ultra (i : ι) : UltraconnectedSpace (closure {second a i}) := by
  let z : closure {second a i} :=
    ⟨arm i 3, specializes_iff_mem_closure.mp (arm_spec.mpr ⟨rfl, by decide⟩)⟩
  have hz (x : closure {second a i}) : x ⤳ z := by
    obtain ⟨l, hl⟩ := upper (specializes_iff_mem_closure.mpr x.property)
    apply (subtype_specializes_iff _ _).mpr
    rw [hl]
    exact arm_spec.mpr ⟨rfl, le_top⟩
  exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ⟨z, hz x, hz y⟩

variable [Finite ι]

/-- Attaching the second arms preserves every positive dimension bound. -/
theorem dimension {d : ℕ} (hd : 1 ≤ d) :
    CoveringDimLe (Space a m) d ↔ CoveringDimLe (First a) d :=
  dimension_iff_of_marks disjoint ultra hd

variable [ArtinianSpace X]

/-- The two closed tips cannot be separated by disjoint open neighbourhoods. -/
theorem not_collectionwise [Nonempty ι] (hn : ¬HasClosedPoint X) (hm : m < ⊤) :
    ¬CollectionwiseHausdorffSpace (Space a m) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  have hi : IndiscreteFibres (fun _ ↦ 1) (id : Space a m → Space a m) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  have he := hi.collectionwiseHausdorff_iff.mp h _ _ _ (common i).1 (common i).2
    ((closed_iff hn hm _).mpr (Or.inl ⟨i, rfl⟩)) rfl
    ((closed_iff hn hm _).mpr (Or.inr ⟨i, rfl⟩)) rfl
  contradiction

variable [T0Space X]

/-- The second mark has a predecessor, excluding extremal disconnectedness. -/
theorem not_extremal [Nonempty ι] : ¬ExtremallyDisconnected (Space a m) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  have : AlexandrovDiscrete (First a) := ArtinianSpace.alexandrov
  have ho := isolated_mark (a := second a) (m := m) i
  have hs : (arm i 0 : First a) ⤳ second a i := arm_spec.mpr ⟨rfl, by decide⟩
  have he : (arm i 0 : First a) = second a i := hs.mem_open ho (mem_singleton _)
  exact absurd (arm.inj he).2 (by decide)

/-- Two successive attachments preserve all the common invariants. -/
theorem agreement [Infinite X] (hn : ¬HasClosedPoint X) (hm : m < ⊤)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    Agreement (Space a m) X :=
  (ChainAttachment.agreement (preserves_second hn hm) antichain (permuted hn ha hp)).trans
    (ChainAttachment.agreement (preserves_first hn) ha hp)

/-- Each arm position is controlled by a point controlling its first mark. -/
theorem controlled (hn : ¬HasClosedPoint X) (hm : m < ⊤)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (hc : Controlled (univ : Set X)) : Controlled (univ : Set (Space a m)) :=
  controlled_attachment (preserves_second hn hm) antichain (permuted hn ha hp)
    (controlled_attachment (preserves_first hn) ha hp hc)

end ForkArms

end TopologyByExample
