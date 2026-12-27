/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Path
public import TopologyByExample.Theorems.Banach.HalfSpace.Parameter
public import TopologyByExample.Theorems.Banach.HalfSpace.PointedEquivalence

/-!
# Thinning the boundary of the closed half-space over c₀

Write F for a countable c₀ sum. The path of parity splittings, together
with its time parameter, carries the closed half-space over F onto
the product of F with its pointed half-space. At height zero only the
first factor varies. The uniform inverse bound gives continuity of the
inverse at that boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Metric
open scoped NNReal ZeroAtInfty

namespace TopologyByExample.Banach.C0Blocks

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "F" => C₀(ℕ, E)

/-- Use the height as the parameter in the splitting of a sequence into two. -/
def thin (p : F × ℝ≥0) : F × PointedHalfSpace F :=
  ((path p.2 p.1).1, ⟨((path p.2 p.1).2, p.2), fun h ↦ by
    change p.2 = 0 at h
    change (path p.2 p.1).2 = 0
    rw [h, path_zero]⟩)

/-- Continuity of the map thinning the boundary. -/
theorem continuous_thin : Continuous (thin (E := E)) := by
  have hc : Continuous (fun p : F × ℝ≥0 ↦ path p.2 p.1) :=
    continuous_family_apply (f := path) continuous_path (fun t x y ↦ (dist_path t x y).1)
      continuous_snd continuous_fst
  exact hc.fst.prodMk ((hc.snd.prodMk continuous_snd).subtype_mk _)

/-- Each horizontal slice is mapped bijectively onto its target slice. -/
theorem bijective_thin : Bijective (thin (E := E)) := by
  constructor
  · intro p q h
    have hs : p.2 = q.2 := congrArg (fun w : F × PointedHalfSpace F ↦ w.2.val.2) h
    have hp : path p.2 p.1 = path q.2 q.1 :=
      congrArg (fun w : F × PointedHalfSpace F ↦ (w.1, w.2.val.1)) h
    rw [← hs] at hp
    exact Prod.ext (injective_path p.2 hp) hs
  rintro ⟨x, p⟩
  have h : ∃ y, path p.val.2 y = (x, p.val.1) := by
    by_cases hp : p.val.2 = 0
    · exact ⟨x, by rw [hp, path_zero, p.property hp]⟩
    exact surjective_path hp _
  obtain ⟨y, hy⟩ := h
  have h₁ := congrArg Prod.fst hy
  have h₂ := congrArg Prod.snd hy
  exact ⟨(y, p.val.2), Prod.ext h₁ (Subtype.ext (Prod.ext h₂ rfl))⟩

/-- A path with a uniform inverse bound induces a homeomorphism onto the
product with the pointed half-space. -/
def thinHomeomorph : (F × ℝ≥0) ≃ₜ F × PointedHalfSpace F := by
  let e := Equiv.ofBijective (thin (E := E)) bijective_thin
  have ht (p : F × PointedHalfSpace F) : (e.symm p).2 = p.2.val.2 :=
    congrArg (fun w : F × PointedHalfSpace F ↦ w.2.val.2) (e.apply_symm_apply p)
  have hu (p : F × PointedHalfSpace F) :
      path (e.symm p).2 (e.symm p).1 = (p.1, p.2.val.1) :=
    congrArg (fun w : F × PointedHalfSpace F ↦ (w.1, w.2.val.1)) (e.apply_symm_apply p)
  have hs : Continuous (fun p ↦ (e.symm p).2) :=
    (continuous_subtypeVal.snd.comp continuous_snd).congr fun p ↦ (ht p).symm
  have hy : Continuous (fun p ↦ path (e.symm p).2 (e.symm p).1) :=
    (continuous_fst.prodMk (continuous_subtypeVal.fst.comp continuous_snd)).congr
      fun p ↦ (hu p).symm
  have hx := continuous_of_family_apply (f := path) (g := fun p ↦ (e.symm p).1)
    continuous_path (fun t x y ↦ (dist_path t x y).2) hs hy
  exact ⟨e, continuous_thin, hx.prodMk hs⟩

/-- When F is homeomorphic to its unit sphere, the closed half-space over F
straightens to the square with the first factor as distinguished subset. -/
theorem exists_halfSpace_square (e : F ≃ₜ sphere (0 : F) 1) :
    ∃ a : (F × ℝ≥0) ≃ₜ F × F, ∀ p, (a p).2 = 0 ↔ p.2 = 0 := by
  refine ⟨thinHomeomorph.trans
    ((Homeomorph.refl F).prodCongr (PointedHalfSpace.homeomorph e)), fun p ↦ ?_⟩
  exact PointedHalfSpace.flatten_eq_zero_iff e (thin p).2

end TopologyByExample.Banach.C0Blocks
