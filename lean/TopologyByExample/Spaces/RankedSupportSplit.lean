/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportReplace
public import TopologyByExample.Spaces.RankedSupportFiniteTrace

/-!
# Splitting off the finite trace in either ranked space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RankedSupports

namespace Copies

variable (b : Bool)

/-- Forgetting all marked coordinates leaves a point of this subspace. -/
abbrev Rest := {u : ↥(rows (rule b)) // ∀ d : strip, u.val d.val = false}

instance : Nonempty (Rest b) :=
  ⟨⟨⟨_, (rich_rule b).empty_mem⟩, fun _ ↦ rfl⟩⟩

/-- Restrict a point to the marked coordinates. -/
def read (x : ↥(rows (rule b))) : Trace :=
  ⟨fun d ↦ x.val d.val, finite (rich_rule b) x⟩

open Classical in
/-- Overwrite all marked coordinates with a prescribed finite trace. -/
def write (y : Trace) (x : ↥(rows (rule b))) : ↥(rows (rule b)) := by
  let z (d : Label) := if h : d ∈ strip then y.val ⟨d, h⟩ else x.val d
  refine ⟨z, replace b x (y.property.image Subtype.val) (by
    rintro _ ⟨i, _, rfl⟩
    exact i.property) ?_⟩
  intro d hd
  by_cases h : d ∈ strip
  · exact .inr ⟨⟨d, h⟩, by simpa only [z, dite_eq_left h, mem_ofPred_eq] using hd, rfl⟩
  exact .inl (by simpa only [z, dite_eq_right h] using hd)

theorem inside (y : Trace) (x : ↥(rows (rule b))) (d : strip) :
    (write b y x).val d.val = y.val d := by
  simp only [write, dite_eq_left d.property]

theorem outside (y : Trace) (x : ↥(rows (rule b))) (d : Label) (h : d ∉ strip) :
    (write b y x).val d = x.val d := by
  simp only [write, dite_eq_right h]

theorem continuous_write :
    Continuous (fun p : Trace × ↥(rows (rule b)) ↦ write b p.1 p.2) := by
  refine Continuous.subtype_mk (continuous_pi fun d ↦ ?_) _
  by_cases h : d ∈ strip
  · simp only [dite_eq_left h]
    exact (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst)
  simp only [dite_eq_right h]
  exact (continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd)

/-- Read and clear the trace. The inverse writes it back. -/
def split : ↥(rows (rule b)) ≃ₜ Trace × Rest b where
  toFun x := (read b x, ⟨write b blank x, inside b blank x⟩)
  invFun p := write b p.1 p.2.val
  left_inv x := by
    refine Subtype.ext (funext fun d ↦ ?_)
    by_cases h : d ∈ strip
    · exact inside b _ _ ⟨d, h⟩
    exact (outside b _ _ _ h).trans (outside b _ _ _ h)
  right_inv p := by
    refine Prod.ext (Subtype.ext (funext fun d ↦ inside b _ _ d))
      (Subtype.ext (Subtype.ext (funext fun d ↦ ?_)))
    by_cases h : d ∈ strip
    · exact (inside b blank _ ⟨d, h⟩).trans (p.2.property ⟨d, h⟩).symm
    exact (outside b _ _ _ h).trans (outside b _ _ _ h)
  continuous_toFun := by
    apply Continuous.prodMk
    · exact Continuous.subtype_mk (continuous_pi fun d ↦
        (continuous_apply d.val).comp continuous_subtypeVal) _
    exact Continuous.subtype_mk
      ((continuous_write b).comp (continuous_const.prodMk continuous_id)) _
  continuous_invFun :=
    (continuous_write b).comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))

end Copies

namespace Mixed

open Copies

/-- Every nonempty product has a rational factor. -/
theorem rational_factor {J : Type} [Nonempty J] (k : J → Bool) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Nonempty Z ∧ T2Space Z ∧
      Nonempty (Mixed k ≃ₜ ℚ × Z) := by
  classical
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨e⟩ := rational
  let Y := fun i ↦ ↥(rows (rule (k i)))
  let R := ∀ i : {i // i ≠ j}, Y i
  have : Nonempty R := ⟨fun i ↦ origin k i⟩
  let w := (Copies.split (k j)).trans (e.prodCongr (Homeomorph.refl _))
  exact ⟨Rest (k j) × R, inferInstance, inferInstance, inferInstance, ⟨
    (Homeomorph.piSplitAt j Y).trans
    ((w.prodCongr (Homeomorph.refl R)).trans (Homeomorph.prodAssoc _ _ _))⟩⟩

end Mixed

end TopologyByExample.RankedSupports
