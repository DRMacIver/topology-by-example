/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigTopology
import Mathlib.Tactic

/-!
# Diagonal tests by commutators

Small commutators detect the translation component via the alternating
form. Applying the same test to a commutator first detects the acting
component, uniformly on all sufficiently late rows.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family
namespace J

variable {F : Family}


open scoped commutatorElement

/-- A single diagonal test vector. -/
def pulse (F : Family) (i : ℕ) (z : Plane (F.X i)) : F.L :=
  ⟨Pi.single i (z, z), Eventually.of_forall (fun j ↦ by
    by_cases h : j = i
    · subst j; rw [Pi.single_eq_same]
    rw [Pi.single_eq_of_ne h]; rfl)⟩

theorem pulse_mem (i n : ℕ) (h : n ≤ i) (z : Plane (F.X i)) :
    tr (pulse F i z) ∈ B F n := by
  refine ⟨rfl, fun j ↦ ?_, fun j ↦ (F.K j).one_mem, fun j hj ↦ ⟨?_, rfl⟩⟩
  · by_cases he : j = i
    · subst j; simp [tr, pulse]
    simp [tr, pulse, Pi.single_eq_of_ne he]
  exact Pi.single_eq_of_ne (hj.trans_le h).ne _

theorem pair_pulse (u : F.L) (i : ℕ) (z : Plane (F.X i)) :
    pair u (pulse F i z) = form (u.val i) (z, z) := by
  rw [pair, finsum_eq_single _ i]
  · simp [pulse]
  intro j h
  simp [pulse, Pi.single_eq_of_ne h]

theorem pulse_pair (u : F.L) (i : ℕ) (z : Plane (F.X i)) :
    pair (pulse F i z) u = form (z, z) (u.val i) := by
  rw [pair, finsum_eq_single _ i]
  · simp [pulse]
  intro j h
  simp [pulse, Pi.single_eq_of_ne h]

theorem comm_d (g : F.J) (w : F.L) : (⁅g, tr w⁆).d = 1 := by
  simp [commutatorElement_def, mul_d, inv_d, tr]

theorem comm_v (g : F.J) (w : F.L) : (⁅g, tr w⁆).v = actRow g.d w - w := by
  have he : ⁅g, tr w⁆ * (tr w * g) = g * tr w := by group
  have h := congrArg J.v he
  rw [mul_v, comm_d, actRow_one, mul_v, mul_v] at h
  change _ + (w + actRow 1 g.v) = _ at h
  rw [actRow_one] at h
  change _ + _ = g.v + actRow g.d w at h
  exact eq_sub_iff_add_eq.mpr (add_right_cancel (b := g.v) (by rw [add_assoc, h, add_comm]))

/-- The nontrivial central element. -/
def mark (F : Family) : F.J := ⟨1, 0, 1⟩

theorem mark_ne : mark F ≠ 1 := fun h ↦ one_ne_zero (congrArg J.c h)

theorem test {g : F.J} (i : ℕ) (hd : g.d.val i ∈ F.K i)
    (h : ∀ z : Plane (F.X i), ⁅g, tr (pulse F i z)⁆ ≠ mark F) : (g.v.val i).1 = (g.v.val i).2 := by
  apply orthogonal
  intro z
  let w := pulse F i z
  have he : actRow g.d w = w := by
    apply Subtype.ext
    funext j
    rw [actRow_val]
    by_cases h : j = i
    · subst j
      exact move_eq hd _
    simp [w, pulse, Pi.single_eq_of_ne h]
  have he' : ⁅g, tr w⁆ = 1 := by
    have hv : (⁅g, tr w⁆).v = 0 := by rw [comm_v, he, sub_self]
    by_cases hc : (⁅g, tr w⁆).c = 0
    · exact J.ext hc hv (comm_d g w)
    exact (h z (J.ext (show (⁅g, tr w⁆).c = 1 from
      (show ∀ c : ZMod 2, c ≠ 0 → c = 1 by decide) _ hc) hv (comm_d g w))).elim
  have hmul := congrArg J.c (commutatorElement_eq_one_iff_mul_comm.mp he')
  rw [mul_c, mul_c, show (tr w).v = w from rfl, he, show (tr w).d = 1 from rfl,
    actRow_one, add_comm g.c, add_right_inj] at hmul
  exact (pair_pulse g.v i z).symm.trans (hmul.trans (pulse_pair g.v i z))

theorem double_test {g : F.J} (i : ℕ)
    (h : ∀ z z' : Plane (F.X i), ⁅⁅g, tr (pulse F i z)⁆, tr (pulse F i z')⁆ ≠ mark F) :
    g.d.val i ∈ F.K i := by
  apply move_diag
  intro z
  have ht := test (g := ⁅g, tr (pulse F i z)⁆) i (by rw [comm_d]; exact (F.K i).one_mem) (h z)
  simpa [comm_v, actRow_val, pulse] using ht

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
