/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0BubbleTransport
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The face identity for transported weights

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples.Bubble

open HomologyCert GroupTheory GroupCert

private theorem flag {C : Code} (a b c d : C.Space) (ab : a < b) (bc : b < c) (cd : c < d) :
    [d.val,c.val,b.val,a.val] ∈ levelTuples C 4 := by
  have rel {x y : C.Space} (h : x < y) : x.val < y.val ∧ (C.row y.val).testBit x.val :=
    ⟨lt_of_le_of_ne (Code.val_le_of_le h.le) (fun e ↦ h.ne (Code.Space.ext e)), h.le⟩
  refine mem_levelTuples.mpr ⟨mem_allTuples ?_ ?_, rfl⟩
  · simp only [Good, List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false,
      forall_eq_or_imp, forall_eq]
    have ac := ab.trans bc
    have bd := bc.trans cd
    have ad := ac.trans cd
    grind
  · simp [a.lt, b.lt, c.lt, d.lt]

theorem empty_label {a b : ℕ} (h : word a b = []) : label a b = 1 := by
  simp [label, h]

theorem face (a b c d : acyclic84Code.Space) (ab : a < b) (bc : b < c) (cd : c < d)
    (w : HigmanGroup → ZMod 3) (flip : ∀ g, w (g * twist) = -w g) (g : HigmanGroup) :
    w (g * label a.val b.val) * weight b.val c.val d.val -
      w g * weight a.val c.val d.val + w g * weight a.val b.val d.val -
      w g * weight a.val b.val c.val = 0 := by
  have h := List.all_eq_true.mp checked _ (flag a b c d ab bc cd)
  simp only [checkFace, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  obtain ⟨cases, eq⟩ := h
  have val := (ZMod.natCast_eq_natCast_iff' _ _ 3).mpr eq
  push_cast at val
  have first : w (g * label a.val b.val) * weight b.val c.val d.val =
      w g * ((if word a.val b.val = [5] then (2 : ZMod 3) else 1) *
        weight b.val c.val d.val) := by
    by_cases e : word a.val b.val = [5]
    · rw [show label a.val b.val = twist by rw [label, e]; rfl, flip]
      simp [e, show (2 : ZMod 3) = -1 by decide]
    rcases cases.resolve_right e with hz | he
    · simp [hz]
    · simp [empty_label he, e]
  rw [first]
  linear_combination w g * val

assert_standard_axioms face

end TopologyByExample.FinitePoset.Pi1Cert.Examples.Bubble
