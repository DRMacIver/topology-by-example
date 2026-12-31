/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Seams
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Abel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Generic lines for a finite family of affine formulas

Translate the base point of a line so that distinct formulas have
different values there. Each pair can then coincide at most once
along the whole line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
variable {m : ℕ}

private theorem distinct (a b : (E m →ₗ[ℝ] E m) × E m) :
    ∃ U : Set (E m), IsOpen U ∧ Dense U ∧ ∀ x ∈ U,
      a.1 x + a.2 = b.1 x + b.2 → a = b := by
  let i : E m →ₗ[ℝ] E m := LinearMap.id
  obtain ⟨U, ho, hd, h⟩ := miss_equality (i, 0) (i + (a.1 - b.1), a.2 - b.2)
  refine ⟨U, ho, hd, fun x hx he ↦ ?_⟩
  have heq : (i, (0 : E m)) = (i + (a.1 - b.1), a.2 - b.2) := by
    apply h x
    · simpa [i] using hx
    change i x + 0 = (i + (a.1 - b.1)) x + (a.2 - b.2)
    rw [LinearMap.add_apply, LinearMap.sub_apply, add_assoc, sub_add_sub_comm, he, sub_self]
  have h₁ : i = i + (a.1 - b.1) := congrArg Prod.fst heq
  exact Prod.ext (sub_eq_zero.mp (add_left_cancel (h₁.symm.trans (add_zero i).symm)))
    (sub_eq_zero.mp (congrArg Prod.snd heq.symm))

private theorem collide_once {a b : (E m →ₗ[ℝ] E m) × E m} {x : E m}
    (d : E m) (h : a.1 x + a.2 ≠ b.1 x + b.2) :
    {t : ℝ | a.1 (x + t • d) + a.2 = b.1 (x + t • d) + b.2}.Subsingleton := by
  intro t ht u hu
  have hs (r : ℝ) (e : a.1 (x + r • d) + a.2 = b.1 (x + r • d) + b.2) :
      r • (a.1 d - b.1 d) = (b.1 x + b.2) - (a.1 x + a.2) := by
    rw [map_add, map_smul, map_add, map_smul] at e
    rw [smul_sub, sub_eq_sub_iff_add_eq_add]
    convert e using 1 <;> abel
  have hn : a.1 d - b.1 d ≠ 0 := fun e ↦ h
    (sub_eq_zero.mp ((hs t ht).symm.trans (by rw [e, smul_zero]))).symm
  exact smul_left_injective ℝ hn ((hs t ht).trans (hs u hu).symm)

/-- For any direction, there is a dense open set of starting points for
which only finitely many line parameters in the region lack affine germs. -/
theorem line_seams {U : Set (E m)} {f : E m → E m} (d : E m)
    (h : Rules U f) (ho : IsOpen U) (hc : Continuous f) :
    ∃ G : Set (E m), IsOpen G ∧ Dense G ∧ ∀ x ∈ G,
      {t : ℝ | x + t • d ∈ U ∧ ¬ AffineAt f (x + t • d)}.Finite := by
  obtain ⟨F, hF, hr⟩ := h
  let := hF.to_subtype
  choose V hv hd he using (fun p : F × F ↦ distinct p.1.val p.2.val)
  refine ⟨_, isOpen_iInter_of_finite hv, dense_iInter_of_isOpen hv hd, fun x hx ↦ ?_⟩
  let S (p : F × F) := {t : ℝ | p.1.val ≠ p.2.val ∧
    p.1.val.1 (x + t • d) + p.1.val.2 = p.2.val.1 (x + t • d) + p.2.val.2}
  have hs (p) : (S p).Finite := by
    apply Set.Subsingleton.finite
    intro t ht u hu
    exact collide_once d (fun e ↦ ht.1 (he p x (mem_iInter.mp hx p) e)) ht.2 hu.2
  apply (finite_iUnion hs).subset
  rintro t ⟨hu, hn⟩
  by_contra h'
  obtain ⟨a, ha, ea⟩ := hr _ hu
  apply hn
  refine ⟨a.1, a.2, ?_⟩
  filter_upwards [ho.mem_nhds hu, Rules.eventually_same hF hc (x + t • d)] with y hy hsame
  obtain ⟨b, hb, eb⟩ := hr y hy
  have hab : a = b := by
    by_contra hne
    exact h' (mem_iUnion.mpr ⟨(⟨a, ha⟩, ⟨b, hb⟩), hne, ea.symm.trans (hsame _ hb eb)⟩)
  exact hab.symm ▸ eb

assert_standard_axioms line_seams

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
