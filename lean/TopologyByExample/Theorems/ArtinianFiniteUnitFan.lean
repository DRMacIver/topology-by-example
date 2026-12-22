/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitMotion
public import TopologyByExample.Theorems.ArtinianFiniteUnitFanTop
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import Mathlib.Tactic.NormNum

/-!
# Controlled motions on finite spaces with a generic point

Put the two arms above a two-point chain. Mark exactly the points
moved by the chosen symmetry. All other points are fixed by every
homeomorphism, so the marks still work with doubleton fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

open Fan ArtinianEnds End

/-- Choose whether the dimension is at most one and whether all
closed points are marked, with at least one marked pair. All
homeomorphisms commute and every unmarked point is fixed. -/
theorem moving_fan (L D : Prop) (hl : L → D) :
    ∃ (X : Type) (_ : TopologicalSpace X) (Q : X → Prop),
      Finite X ∧ T0Space X ∧ HasGenericPoint X ∧ (DimAtMostOneSpace X ↔ L) ∧
      Motion Q False True False D False ∧ Controlled Q ∧ AbelianHomeomorphismGroup X ∧
      ∀ e : X ≃ₜ X, ∀ x, ¬Q x → e x = x := by
  obtain ⟨U, V, t, s, g, _, _, _, _, _, _, f⟩ := upper L D hl
  let X := End Stem (U ⊕ V)
  let i : Stem := low ()
  let j : Stem := high ()
  have : Finite Stem := Finite.of_equiv _ equivSum.symm
  have : Finite X := Finite.of_equiv _ equivSum.symm
  have : ArtinianSpace Stem := inferInstanceAs (WellFoundedLT (Opens Stem))
  have : ArtinianSpace (U ⊕ V) := inferInstanceAs (WellFoundedLT (Opens (U ⊕ V)))
  have : RigidSpace Stem := stem_rigid
  have : HasGenericPoint Stem := by
    refine ⟨i, ?_⟩
    rintro (⟨⟩ | ⟨⟩)
    · exact specializes_rfl
    exact across _ _
  obtain ⟨e, he, hh⟩ := GenericRoot.actions (Z := Stem) (T := U ⊕ V)
  let Q (x : X) := e g x ≠ x
  have ha := HomeoGroups.abelian_of_iso e f.abelian
  have hm (t : U ⊕ V) : Q (high t) ↔ g t ≠ t := by
    unfold Q
    rw [hh]
    exact not_congr ⟨high.inj, congrArg high⟩
  have fixed (p : X ≃ₜ X) (x : X) (hx : ¬Q x) : p x = x := by
    obtain ⟨q, rfl⟩ := e.surjective p
    cases x with
    | low z => exact he q z
    | high t =>
      rw [hh]
      exact congrArg _ (f.fixed q t (not_not.mp (mt (hm t).mpr hx)))
  have hc (t : U ⊕ V) : IsClosed ({high t} : Set X) ↔ IsClosed ({t} : Set (U ⊕ V)) := by
    constructor
    · intro h
      have hp := h.preimage (high_closed (Z := Stem)).continuous
      rwa [show high ⁻¹' ({high t} : Set X) = {t} by ext; simp [X]] at hp
    intro h
    rw [← image_singleton]
    exact high_closed.isClosedMap _ h
  obtain ⟨u, hu, hmu⟩ := f.moved
  have hv : IsClosed ({g u} : Set (U ⊕ V)) := by
    rw [← image_singleton]
    exact g.isClosedMap _ hu
  have hn (z : Stem) : ¬ IsClosed ({low z} : Set X) := by
    intro h
    have := (across z u).mem_closed h (mem_singleton _)
    cases (show high _ = low _ from this)
  have ho : IsOpen ({low i} : Set X) := by
    rw [← image_singleton]
    apply low_open.isOpenMap
    change IsOpen ({low ()} : Set Stem)
    rw [← image_singleton]
    exact low_open.isOpenMap _ (isOpen_discrete _)
  let b : X := high u
  let c : X := high (g u)
  have hij : i ≠ j := by
    change (low () : Stem) ≠ high ()
    simp
  have hcb : c ≠ b := fun h ↦ hmu (high.inj h)
  have hf : 4 ≤ #X := by
    have h : #({low i, low j, b, c} : Set X) = 4 := by
      have hb : (low i : X) ≠ low j := fun h ↦ hij (low.inj h)
      rw [mk_insert (by simp [hb, b, c]), mk_insert (by simp [b, c]),
        mk_insert (by simpa using hcb.symm), mk_singleton]
      norm_num
    exact h.symm.trans_le (mk_set_le _)
  have hb : Q b := (hm u).mpr hmu
  have hbc : Q c := (hm _).mpr fun h ↦ hmu (g.injective h)
  refine ⟨X, inferInstance, Q, inferInstance, inferInstance, GenericRoot.generic,
    GenericRoot.dimension_iff.trans f.dimension, ?_,
    ⟨fun p q _ _ ↦ ha.out p q, fun p _ ↦ fixed p⟩, ha, fixed⟩
  refine ⟨hf, ⟨low i, fun h ↦ h (he _ _)⟩, ?_, ⟨low i, ho, hn _, False.elim⟩,
    ⟨low i, b, c, across _ _, across _ _, (hc _).mpr hu, (hc _).mpr hv, hcb, fun _ ↦ hb⟩,
    ?_, fun _ _ _ ↦ trivial, iff_false_intro ?_, ?_, iff_false_intro ?_⟩
  · refine ⟨e g, fun h ↦ hb (by rw [h]; rfl), ?_, fun _ h ↦ h⟩
    intro x
    exact not_congr ⟨fun h ↦ (e g).injective h, congrArg (e g)⟩
  · rintro (z | z) hx hp
    · exact hp (he _ _)
    have := (across i z).mem_open hx (mem_singleton _)
    cases (show low _ = high _ from this)
  · intro h
    exact hcb (h (low i) b c (across _ _) (across _ _)
      ((hc _).mpr hu) hb ((hc _).mpr hv) hbc).symm
  · rw [← f.closed]
    constructor
    · exact fun h x hx ↦ (hm x).mp (h _ ((hc x).mpr hx))
    rintro h (z | y) hx
    · exact (hn z hx).elim
    exact (hm y).mpr (h _ ((hc _).mp hx))
  · rintro ⟨h, z, hz, _⟩
    have hh : Subsingleton Stem :=
      (GenericRoot.cut_iff (U := U) (V := V)).mp ⟨z, hz⟩
    exact hij (hh.elim i j)

end TopologyByExample.MarkedFibres
