/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.TreeObstruction
public import TopologyByExample.Theorems.ScottGames.ScottGame.PatchTest
public import TopologyByExample.Theorems.CompactCharacterCoherence

/-!
# Even the compact Hausdorff patch is first countable

Only countably many coordinates are positive at a given point.
Its Scott neighbourhoods and the values at those coordinates
separate it from every other point of the patch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Tower

open SequentialScott.Tokens
open Cardinal hiding univ

open Columns

variable {H : CoverFamilies}

/-- The compact Hausdorff patch used for the first-countable example. -/
abbrev K (H : CoverFamilies) := Patch (Space H)

instance (H : CoverFamilies) : CorsonCompactSpace (K H) := patch_corson (stable H)
instance (H : CoverFamilies) : CompactSpace (K H) := patch_compact _

theorem embedding (H : CoverFamilies) :
    IsEmbedding (vector (P := system H)) :=
  ((continuous_vector (stable H)).isClosedEmbedding vector_inj).isEmbedding

theorem support (x : K H) : {i | vector x i ≠ 0}.Countable := by
  rcases x.val.pos.eq_or_lt with he | he
  · convert countable_empty (α := Option OmegaOne) using 1
    ext i
    cases i <;> simp [vector, ← he]
  apply (((x.val.countable he).image some).insert none).mono
  rintro (_ | i) hi
  · exact mem_insert _ _
  right
  exact mem_image_of_mem _ (by_contra fun h ↦ hi (by simp [vector, h]))

theorem singleton_gdelta (x : K H) : IsGδ ({x} : Set (K H)) := by
  obtain ⟨B, ho, hm, -, hb⟩ :=
    FirstCountableWellFilteredSober.exists_open_antitone_basis (X := Space H)
  let S := insert none {i | vector x i ≠ 0}
  let V (n : ℕ) := (Patch.val : K H → Space H) ⁻¹' B x.val n
  let D (i : Option OmegaOne) := {y : K H | vector y i = vector x i}
  have he : {x} = (⋂ n, V n) ∩ ⋂ i ∈ S, D i := by
    ext y
    constructor
    · rintro rfl
      exact ⟨mem_iInter.mpr fun n ↦ hm _ _, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
    rintro ⟨hy, hd⟩
    have eq (i) (hi : i ∈ S) : vector y i = vector x i := mem_iInter₂.mp hd i hi
    have ht : y.val.ht = x.val.ht := eq _ (mem_insert _ _)
    refine (vector_inj (P := system H)) (funext fun i ↦ ?_)
    by_cases hi : i ∈ S
    · exact eq i hi
    cases i with
    | none => exact ht
    | some a =>
      have hx : vector x (some a) = 0 := by_contra fun h ↦ hi (.inr h)
      by_cases hm : a ∈ x.val.E
      · have hzero : x.val.ht = 0 := by simpa [vector, hm] using hx
        simp [vector, ht, hzero]
      obtain ⟨n, hn⟩ := hb _ _ ((open_miss _ a).mem_nhds (show x.val ∈ miss _ a from hm))
      have hn' : a ∉ y.val.E := hn (mem_iInter.mp hy n)
      simp [vector, hm, hn']
  rw [he]
  refine (IsGδ.iInter fun n ↦ ((ho _ n).preimage Patch.continuous_val).isGδ).inter
    (IsGδ.biInter ((support x).insert none) fun i _ ↦ ?_)
  exact (IsGδ.singleton _).preimage
    ((continuous_apply i).comp (continuous_vector (stable H)))

instance (H : CoverFamilies) : FirstCountableTopology (K H) := by
  refine ⟨fun x ↦ HasCountableTypeAt.firstCountableAt ?_ (singleton_gdelta x)⟩
  exact ⟨univ, trivial, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩

end TopologyByExample.ScottGame.Tower
