/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameExistence
public import TopologyByExample.Theorems.ArtinianFiniteUnitFrameModels
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Rigid quotients with chosen sites for markings

A rigid witness for a finite profile outside the normal and extremally
disconnected classes can be replaced by a witness with the same signs
and designated sites for the indiscrete fibres. In the connected case
both cut points can be retained or all cuts removed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.FrameOrder

open Set FastCap Decoration MarkedFibres

/-- A rigid finite model with a frame for a choice of fibre sizes. -/
def Framed (r : Slices.Row 32) (c p : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X) (_ : RigidSpace X),
    (∀ i, (coordinate i).holds X ↔ r i = true) ∧ (HasCutPoint X ↔ c = true) ∧
    ¬ Stabilizers X ∧ (Contracts X ↔ p = true) ∧ Nonempty (Frame X (c = true))

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  [Finite X] {r : Slices.Row 32} {p s c : Bool}

private theorem of_frame (h : Form X r p s) (F : Frame X (c = true)) :
    Framed (decoratedRow r true true s true) c p := by
  have hg := rigidSpace_iff.mpr h.rigid
  refine ⟨X, inferInstance, inferInstance, t0Space_of_isUpperSet, hg, h.row,
    ⟨F.cuts, fun k ↦ by
      have := (F.cut_at k).1
      exact ⟨F.a, (F.cut_at k).2.1⟩⟩, ?_, h.pointed, ⟨F⟩⟩
  intro ht
  obtain ⟨_, _, hn⟩ := ht F.a
  exact hn (hg.out _)

/-- The final rooted product keeps all sites and removes every cut. -/
theorem Form.noCut (h : Form X r p s) (z : Sites X) (hl : ShortLeaves X) :
    Framed (decoratedRow r true true s true) false p := by
  obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, _, _⟩ := Marker.trivial
  let : Topology.IsUpperSet (X × Y) := Topology.IsUpperSet.prod
  obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True)
    (a := ⊥) trivial
  have hmax : IsMax m := fun _ l ↦ hm.2 trivial l
  exact of_frame (h.product hl hy (hu.mpr rfl))
    ((z.product hmax).frame (fun k ↦ (h.no_cut k).elim) (fun k ↦ (Bool.false_ne_true k).elim))

/-- The two designated separating points are retained. -/
theorem Form.cut (h : Form X r p s) (z : Sites X) (ha : Separates z.a)
    (hb : Separates z.b) (hc : r 13 = true) :
    Framed (decoratedRow r true true s true) true p :=
  of_frame h (z.frame (fun _ ↦ rfl) (fun _ ↦ ⟨(h.row 13).mpr hc, ha, hb⟩))

/-- Preserve or remove the separating points and choose semiregularity. -/
theorem Prepared.finish (h : Prepared r p) (hc : c = true → r 13 = true) (t : Bool) :
    Framed (decoratedRow r true true t true) c p := by
  obtain ⟨A, _, _, _, _, z, hh, hn, ha, hb⟩ := h
  have : Nontrivial A := hh.nontrivial
  cases t with
  | true =>
    have h' := hh.decorate (S := {x | ¬ IsMax x}) hn
      (t := true) (iff_of_true Semiregularization.semiregularSpace rfl)
    cases c with
    | false => exact h'.noCut z.semi (short z.all_min)
    | true =>
      exact h'.cut z.semi (ha.decorate (fun k ↦ k z.high.1))
        (separates_min z.low.1 (z.all_min _ z.low.1)) (hc rfl)
  | false =>
    cases c with
    | false =>
      have h' := Form.single hh.row hh.pointed rfl rfl rfl
      have h'' := h'.noCut z.single (short (fun _ _ ↦ trivial))
      rwa [decorate_twice] at h''
    | true => exact hh.cut z ha hb (hc rfl)

/-- A packed certificate for replacing a rigid witness by a framed witness
with the same finite coordinates. -/
theorem frameWord {w : ℕ} (h : Pointed (wordRow32 w) c false p)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true ∧
      (c = true → w.testBit 13 = true) ∧ controlWord w true true (w.testBit 10) true = w) :
    Framed (wordRow32 w) c p := by
  obtain ⟨hn, he, hg, hcut, hword⟩ := hc
  have h' := (prepare h hn he hg).finish (c := c) hcut (w.testBit 10)
  rwa [controlWord_eq, hword] at h'

end TopologyByExample.FinitePoset.Extended.FrameOrder
