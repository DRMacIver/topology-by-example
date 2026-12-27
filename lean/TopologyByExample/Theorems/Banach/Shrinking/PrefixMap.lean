/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Coding successive factors of a countable product

A sequence of homeomorphisms with one additional factor at a time
produces projections with progressively smaller fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.Banach.Shrinking

open Function

variable (X : Type*) (Y : ℕ → Type*) [TopologicalSpace X] [∀ i, TopologicalSpace (Y i)]

/-- A map onto X which encodes exactly the original base point and
the first n factors. Decoding fills the unused tail arbitrarily. -/
structure PrefixMap (n : ℕ) where
  /-- Encode the base point and the first `n` coordinates. -/
  f : X × (∀ i, Y i) → X
  /-- Recover the encoded data, filling in a tail. -/
  r : X → X × (∀ i, Y i)
  cont : Continuous f
  cont_r : Continuous r
  right : RightInverse r f
  fst : ∀ p, (r (f p)).1 = p.1
  read : ∀ p, ∀ i < n, (r (f p)).2 i = p.2 i
  depends : ∀ p q, p.1 = q.1 → (∀ i < n, p.2 i = q.2 i) → f p = f q

namespace PrefixMap

variable {X Y} {n : ℕ}

/-- With no extra factors, use the projection itself. -/
def first (y : ∀ i, Y i) : PrefixMap X Y 0 where
  f := Prod.fst
  r := fun x ↦ (x, y)
  cont := continuous_fst
  cont_r := continuous_id.prodMk continuous_const
  right _ := rfl
  fst _ := rfl
  read _ _ hi := (Nat.not_lt_zero _ hi).elim
  depends _ _ h _ := h

variable (p : PrefixMap X Y n)

/-- Adjoin one further coordinate by a homeomorphism. -/
def extend (e : X × Y n ≃ₜ X) : PrefixMap X Y (n + 1) where
  f a := e (p.f a, a.2 n)
  r x := ((p.r (e.symm x).1).1, update (p.r (e.symm x).1).2 n (e.symm x).2)
  cont := e.continuous.comp (p.cont.prodMk ((continuous_apply n).comp continuous_snd))
  cont_r := (p.cont_r.comp e.symm.continuous.fst).fst.prodMk
    ((p.cont_r.comp e.symm.continuous.fst).snd.update n e.symm.continuous.snd)
  right x := by
    let y := e.symm x
    have h : p.f ((p.r y.1).1, update (p.r y.1).2 n y.2) = y.1 :=
      (p.depends ((p.r y.1).1, update (p.r y.1).2 n y.2) (p.r y.1) rfl
        fun i hi ↦ update_of_ne hi.ne _ _).trans (p.right _)
    change e (p.f ((p.r y.1).1, update (p.r y.1).2 n y.2),
      update (p.r y.1).2 n y.2 n) = x
    rw [h, update_self]
    exact e.apply_symm_apply _
  fst a := by simp only [e.symm_apply_apply, p.fst]
  read a i hi := by
    simp only [e.symm_apply_apply]
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | h
    · exact update_self ..
    rw [update_of_ne h.ne]
    exact p.read a i h
  depends a b h he := congrArg e (Prod.ext
    (p.depends a b h fun i hi ↦ he i (Nat.lt_succ_of_lt hi)) (he n (Nat.lt_succ_self n)))

end PrefixMap

end TopologyByExample.Banach.Shrinking
