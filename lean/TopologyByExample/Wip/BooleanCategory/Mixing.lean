/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanCategory.Codes
import Mathlib.SetTheory.Cardinal.Order

/-!
# Mixing Boolean codes

A family of Boolean truth values has a disjoint refinement with the same
join. Combining the corresponding dense sets of words along the disjoint
pieces gives a code valid everywhere. On the unassigned Boolean region
we use every finite word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.BooleanCategory

open Point Preparation
open Filter hiding map_inf

variable {B : Type u} [CompleteBooleanAlgebra B] {ι : Type v}

/-- Refine a family to disjoint pieces, without changing the union. -/
theorem disjoint_refinement (a : ι → B) :
    ∃ b : ι → B, b ≤ a ∧ Pairwise (fun i j => Disjoint (b i) (b j)) ∧
      (⨆ i, b i) = ⨆ i, a i := by
  obtain ⟨_, _⟩ := exists_wellFoundedLT ι
  let q (i : ι) := ⨆ j, ⨆ _ : j < i, a j
  let b (i : ι) := a i ⊓ (q i)ᶜ
  have hle : b ≤ a := fun _ => inf_le_left
  have hd (i j : ι) (h : i < j) : Disjoint (b i) (b j) := by
    have h' : b i ≤ q j := le_iSup₂_of_le i h (hle i)
    exact h'.disjoint_compl_right.mono_right inf_le_right
  refine ⟨b, hle, fun i j hij => ?_, le_antisymm (iSup_mono hle) (iSup_le fun i => ?_)⟩
  · exact (lt_or_gt_of_ne hij).elim (hd _ _) fun h => (hd _ _ h).symm
  · induction i using WellFoundedLT.induction with
    | ind i ih =>
      have hq : q i ≤ ⨆ j, b j := iSup₂_le fun j hj => ih j hj
      rw [← inf_top_eq (a i), ← sup_compl_eq_top (x := q i), inf_sup_left]
      exact sup_le (inf_le_of_right_le hq) (le_iSup b i)

namespace MeagreCode

/-- A mixture of the specified dense families. -/
def mix (b : ι → B) (c : ι → MeagreCode B) : MeagreCode B where
  val n s := (⨆ i, b i)ᶜ ⊔ (⨆ i, b i ⊓ (c i).val n s)
  dense n s := by
    refine top_unique ((compl_sup_eq_top (x := ⨆ i, b i)).ge.trans
      (sup_le (le_iSup₂_of_le s (List.prefix_refl _) le_sup_left) (iSup_le fun i => ?_)))
    rw [← inf_top_eq (b i), ← (c i).dense n s, inf_iSup_eq]
    refine iSup_le fun t => ?_
    rw [inf_iSup_eq]
    exact iSup_le fun ht => le_iSup₂_of_le t ht (le_sup_of_le_right (le_iSup_of_le i le_rfl))

theorem inf_mix {b : ι → B} (hd : Pairwise fun i j => Disjoint (b i) (b j))
    (c : ι → MeagreCode B) (i : ι) (n : ℕ) (s : Word) :
    b i ⊓ (mix b c).val n s = b i ⊓ (c i).val n s := by
  change b i ⊓ ((⨆ j, b j)ᶜ ⊔ (⨆ j, b j ⊓ (c j).val n s)) = _
  rw [inf_sup_left, disjoint_iff.mp (le_iSup b i).disjoint_compl_right, bot_sup_eq, inf_iSup_eq]
  refine le_antisymm (iSup_le fun j => ?_) (le_iSup_of_le i ?_)
  · rcases eq_or_ne i j with rfl | hij
    · exact inf_le_right
    · rw [← inf_assoc, disjoint_iff.mp (hd hij), bot_inf_eq]
      exact bot_le
  · exact le_inf inf_le_left le_rfl

theorem mix_eq {b : ι → B} (hd : Pairwise fun i j => Disjoint (b i) (b j))
    (c : ι → MeagreCode B) (i : ι) :
    ∀ᶠ w in evaluations B, w (b i) → (mix b c).atPoint w = (c i).atPoint w := by
  refine Eventually.of_forall fun w hw => funext fun n => funext fun s => ?_
  have he := congrArg w (inf_mix hd c i n s)
  rw [map_inf, map_inf] at he
  change (w (b i) ∧ w ((mix b c).val n s)) = (w (b i) ∧ w ((c i).val n s)) at he
  simp only [hw, true_and] at he
  exact he

theorem le_section_mix {b : ι → B} (hd : Pairwise fun i j => Disjoint (b i) (b j))
    (c : ι → MeagreCode B) (i : ι) (x : RealName B) :
    b i ⊓ sectionValue x (c i) ≤ sectionValue x (mix b c) := by
  have h : Rep (b i) (fun w => w (b i)) := Eventually.of_forall fun _ => Iff.rfl
  refine (h.inf (section_rep x _)).le (section_rep x _) ?_
  filter_upwards [mix_eq hd c i] with _ hw using fun hx => (hw hx.1).symm ▸ hx.2

end MeagreCode

end TopologyByExample.Forcing.BooleanCategory
