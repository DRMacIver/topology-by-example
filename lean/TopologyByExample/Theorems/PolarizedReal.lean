/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedObstruction
import Mathlib.Topology.Instances.CantorSet
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Free ultrafilter bases inside the real Cantor set

Membership in any fixed coordinate is clopen in these copies of
ultrafilter bases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

open Cardinal

/-- Binary sequences coding the members of a given family of sets. -/
def codes (B : Set (Set ℕ)) : Set (ℕ → Bool) := {x | {n | x n = true} ∈ B}

/-- Reading the coordinates gives a bijection with the coded family. -/
theorem codes_bijective (B : Set (Set ℕ)) :
    Bijective (fun x : codes B ↦ (⟨{n | x.val n = true}, x.property⟩ : B)) := by
  classical
  constructor
  · intro x y he
    apply Subtype.ext
    funext n
    have h : x.val n = true ↔ y.val n = true :=
      Set.ext_iff.mp (congrArg Subtype.val he) n
    exact Bool.eq_iff_iff.mpr h
  · intro b
    let f := fun n ↦ decide (n ∈ b.val)
    have he : {n | f n = true} = b.val := by ext; simp [f]
    exact ⟨⟨f, show {n | f n = true} ∈ B from he.symm ▸ b.property⟩, Subtype.ext he⟩

/-- A free ultrafilter base, coded in Cantor space, is not polarized. -/
theorem FreeBase.not_codes {p : Ultrafilter ℕ} {B : Set (Set ℕ)} (h : FreeBase p B) :
    ¬ Polarized (codes B) := by
  refine h.not_polarized (fun x : codes B ↦ {n | x.val n = true}) ?_ ?_
  · refine range_subset_iff.mpr (fun x ↦ x.property) |>.antisymm fun b hb ↦ ?_
    obtain ⟨x, he⟩ := (codes_bijective B).2 ⟨b, hb⟩
    exact ⟨x, congrArg Subtype.val he⟩
  · intro n
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      ((show Continuous (fun f : ℕ → Bool ↦ f n) from continuous_apply n).comp
        continuous_subtypeVal)

/-- There is a real counterexample of the same size as any free base. -/
theorem FreeBase.real {p : Ultrafilter ℕ} {B : Set (Set ℕ)} (h : FreeBase p B) :
    ∃ X : Set ℝ, #X = #B ∧ ¬ Splits X := by
  let j : (ℕ → Bool) → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm
  have hj : IsEmbedding j :=
    IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding
  let e := hj.homeomorphImage (codes B)
  let T := j '' codes B
  let f (x : T) : B := ⟨{n | (e.symm x).val n = true}, (e.symm x).property⟩
  have hf : Bijective f := (codes_bijective B).comp e.symm.bijective
  refine ⟨T, mk_congr (Equiv.ofBijective f hf), h.not_splits (fun x : T ↦ (f x).val) ?_ ?_⟩
  · refine range_subset_iff.mpr (fun x ↦ (f x).property) |>.antisymm fun b hb ↦ ?_
    obtain ⟨x, he⟩ := hf.2 ⟨b, hb⟩
    exact ⟨x, congrArg Subtype.val he⟩
  · intro n
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply n).comp (continuous_subtypeVal.comp e.symm.continuous))

end TopologyByExample.PolarizedCovers
