/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Compactification.OnePoint.Sphere

/-!
# Compact ordinal stages of Sakai's space

The stage of height `α` compactifies the real coordinate and truncates the ordinal
coordinate at `α`. The linking maps at a sequence of heights with supremum `α`
jointly distinguish all the points at stage `α`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinalStages

open SakaiOrdinal (X)

/-- A compact stage of the construction. -/
abbrev P (α : OmegaOne) := OnePoint ℝ × Set.Iic α

instance compactSpace_P (α : OmegaOne) : CompactSpace (P α) := by
  have : CompactSpace (Set.Iic α) := isCompact_iff_compactSpace.mp (OmegaOne.isCompact_Iic α)
  infer_instance

instance secondCountableTopology_P (α : OmegaOne) : SecondCountableTopology (P α) := by
  have : Countable (Set.Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : SecondCountableTopology (OnePoint ℝ) :=
    (onePointEquivSphereOfFinrankEq (ι := Fin 2) (V := ℝ) (by simp)).isEmbedding
      |>.secondCountableTopology
  infer_instance

variable {φ : ℝ → OmegaOne}

/-- Truncate the ordinal coordinate at `α`. -/
noncomputable def trunc (α : OmegaOne) (p : X φ) : P α :=
  ((p.val.1 : OnePoint ℝ), ⟨min p.val.2 α, show min p.val.2 α ≤ α from min_le_right _ _⟩)

/-- The map between two stages which truncates the ordinal coordinate at `β`. -/
noncomputable def link (β α : OmegaOne) (p : P α) : P β :=
  (p.1, ⟨min p.2.val β, show min p.2.val β ≤ β from min_le_right _ _⟩)

theorem continuous_trunc (α : OmegaOne) : Continuous (trunc (φ := φ) α) :=
  (OnePoint.continuous_coe.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (((continuous_snd.comp continuous_subtypeVal).min continuous_const).subtype_mk _)

theorem continuous_link (β α : OmegaOne) : Continuous (link β α) :=
  continuous_fst.prodMk
    (((continuous_subtypeVal.comp continuous_snd).min continuous_const).subtype_mk _)

theorem link_trunc {β α : OmegaOne} (hβα : β ≤ α) (p : X φ) :
    link β α (trunc α p) = trunc β p := by
  exact Prod.ext rfl (Subtype.ext (by simp [link, trunc, min_assoc, min_eq_right hβα]))

theorem link_comp_trunc {β α : OmegaOne} (hβα : β ≤ α) :
    link β α ∘ trunc (φ := φ) α = trunc β := funext (link_trunc hβα)

theorem link_link {γ β : OmegaOne} (hγβ : γ ≤ β) (α : OmegaOne) (p : P α) :
    link γ β (link β α p) = link γ α p := by
  exact Prod.ext rfl (Subtype.ext (by simp [link, min_assoc, min_eq_right hγβ]))

/-- Include the whole variable-height space in a common ambient space. -/
def ambient (p : X φ) : OnePoint ℝ × OmegaOne := ((p.val.1 : OnePoint ℝ), p.val.2)

theorem isEmbedding_ambient : IsEmbedding (ambient (φ := φ)) :=
  (OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap IsEmbedding.id).comp IsEmbedding.subtypeVal

/-- Include a stage in the common ambient space. -/
def stageIncl (α : OmegaOne) (p : P α) : OnePoint ℝ × OmegaOne := (p.1, p.2.val)

theorem isEmbedding_stageIncl (α : OmegaOne) : IsEmbedding (stageIncl α) :=
  IsEmbedding.id.prodMap IsEmbedding.subtypeVal

theorem stageIncl_trunc {α : OmegaOne} {p : X φ} (h : p.val.2 ≤ α) :
    stageIncl α (trunc α p) = ambient p := by
  exact Prod.ext rfl (min_eq_left h)

theorem link_succ_refines (β : ℕ → OmegaOne) (hβ : Monotone β) (α : OmegaOne)
    (n : ℕ) (x y : P α) (h : link (β (n + 1)) α x = link (β (n + 1)) α y) :
    link (β n) α x = link (β n) α y := by
  simpa only [link_link (hβ (Nat.le_succ n))] using congrArg (link (β n) (β (n + 1))) h

/-- All the linking maps taken together distinguish points at their supremum stage. -/
theorem links_separate (β : ℕ → OmegaOne) {α : OmegaOne} (hα : α = ⨆ n, β n)
    (x y : P α) (h : ∀ n, link (β n) α x = link (β n) α y) : x = y := by
  have hmin (n : ℕ) : min x.2.val (β n) = min y.2.val (β n) :=
    congrArg (fun p : P (β n) => p.2.val) (h n)
  have le_of_eq (u v : Set.Iic α)
      (he : ∀ n, min u.val (β n) = min v.val (β n)) : u.val ≤ v.val := by
    by_contra! hvu
    have hβv (n : ℕ) : β n ≤ v.val := by
      by_contra! hvβ
      exact (not_lt_of_ge (min_le_left v.val (β n))) (he n ▸ lt_min hvu hvβ)
    have hav : α ≤ v.val := hα.le.trans (ciSup_le hβv)
    exact (not_lt_of_ge (u.property.trans hav)) hvu
  exact Prod.ext (congrArg (fun p : P (β 0) => p.1) (h 0))
    (Subtype.ext (le_antisymm (le_of_eq _ _ hmin) (le_of_eq _ _ fun n => (hmin n).symm)))

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinalStages
