/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsPatches
import TopologyByExample.Spaces.BingFunctionsShrinking
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Flattening countably many principal evaluations

Order the selected evaluations by natural numbers. The first singleton
coordinate exceeding a threshold identifies disjoint patches for the
deformation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

open scoped unitInterval

private theorem patches {S : Set A} (hs : S.Countable) :
    ∃ U : S → Set (Space A), (∀ a, IsOpen (U a)) ∧
      (Pairwise fun a b ↦ Disjoint (U a) (U b)) ∧
      (∀ a, point a.val ∈ U a) ∧
      ∀ a x, x ∈ U a → x ∈ range point → x = point a.val := by
  classical
  have := hs.to_subtype
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat S
  let E (a : S) := i ⁻¹' Iio (i a)
  let U (a : S) := {x : Space A | 1/2 < coord x {a.val}} ∩
    ⋂ b ∈ E a, {x | coord x {b.val} < 1/2}
  have aux {a b : S} (h : i a < i b) : Disjoint (U a) (U b) := by
    apply disjoint_left.mpr
    intro x hx hy
    exact lt_asymm (show 1/2 < coord x {a.val} from hx.1) (mem_iInter₂.mp hy.2 a h)
  refine ⟨U, fun a ↦ ?_, fun a b h ↦ (lt_or_gt_of_ne (hi.ne h)).elim aux
    (fun h' ↦ (aux h').symm), fun a ↦ ?_, ?_⟩
  · apply (isOpen_lt continuous_const (continuous_coord _)).inter
    exact ((finite_Iio _).preimage hi.injOn).isOpen_biInter
      fun _ _ ↦ isOpen_lt (continuous_coord _) continuous_const
  · refine ⟨?_, mem_iInter₂.mpr fun b hb ↦ ?_⟩
    · change 1/2 < coord _ _
      simpa using (show (1/2 : ℝ) < 1 by linarith)
    · have h : a.val ≠ b.val := fun e ↦ (show i b < i a from hb).ne
        (congrArg i (Subtype.ext e.symm))
      simp [h]
  · rintro a _ hx ⟨b, rfl⟩
    by_contra h
    have hb : b ≠ a.val := mt (congrArg point) h
    have hg : 1/2 < coord (point b) {a.val} := hx.1
    simp [hb] at hg
    linarith


/-- The identity deforms, relative to the principal evaluations, to a map
continuous in norm at every nonprincipal input and any specified countable
collection of principal inputs. -/
theorem flatten_countable {S : Set A} (hs : S.Countable) :
    ∃ g : C(Space A, Space A), (ContinuousMap.id _).Homotopic g ∧
      (∀ a, g (point a) = point a) ∧
      ∀ x, (x ∈ point '' S ∨ x ∉ range point) →
        ContinuousAt (fun y ↦ (g y).val) x := by
  have : ShrinkingSpace (Space A) := shrinking
  have : NormalSpace (Space A) := normal_of_shrinking
  obtain ⟨U, ho, hd, hm, he⟩ := patches hs
  obtain ⟨H, h₀, hp, hc, -⟩ := flatten (ContinuousMap.id (Space A)) S U ho hd
    (fun a x h ↦ (show x = point a.val from h).symm ▸ hm a) he
  exact ⟨⟨fun x ↦ H (1, x), H.continuous.comp (continuous_const.prodMk continuous_id)⟩,
    ⟨{ toContinuousMap := H, map_zero_left := h₀, map_one_left := fun _ ↦ rfl }⟩,
    fun a ↦ hp 1 _ (mem_range_self a), hc⟩

end TopologyByExample.BingFunctions
