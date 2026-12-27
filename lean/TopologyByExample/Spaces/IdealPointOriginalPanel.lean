/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointInspection
public import TopologyByExample.Spaces.IdealPointCompactRows

/-!
# The descent panel for the original support space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Panel

variable (P : Panel)

/-- Only children with supports consisting of cells are used in the panel. -/
theorem sites_used (a n) : supp (P.x a n).val ⊆ sites := by
  rw [P.children]
  rintro d (⟨i, _, rfl⟩ | ⟨f, k, _, rfl⟩)
  · change supp _ ⊆ cells
    rw [P.T.empty]
    exact empty_subset _
  change supp _ ⊆ cells
  rw [P.G.node_supp]
  rintro _ ⟨p, _, rfl⟩
  exact ⟨p.1, P.G.eqn _⟩

/-- The single bound at the root suffices for every panel entry. -/
theorem original_valid (a n) : Valid (P.x a n).val := by
  have hc := ((RankedIdeal.valid_iff _).mp (P.x a n).property).1
  refine (valid_iff _).mpr ⟨fun d hd ↦
    ⟨(hc _ hd).1, (cells_valid (P.sites_used _ _ hd)).mpr (hc _ hd).2⟩, ?_⟩
  intro b _ hb
  by_cases he : b ∈ sites
  · rw [P.children]
    exact sparse_union (P.T.finite_segment _ _) (P.G.sparse _ _ ⟨b, (cells_valid he).mp hb⟩)
  exact sparse_off he (P.sites_used a n)

/-- The same points in the original support space. -/
def original (a : OmegaOne) (n : ℕ) : RankedSupports.Space :=
  ⟨code (P.x a n).val, _, P.original_valid a n, rfl⟩

theorem inspect_original (a n) : inspect (P.original a n) = P.bits a n := by
  classical
  apply Subtype.ext
  funext d
  change (if d.val ∈ sites then code (P.x a n).val d.val else false) = _
  split
  · rfl
  next h =>
    symm
    rw [Bool.eq_false_iff]
    exact fun he ↦ h (P.sites_used _ _ ((P.active _ _ _).mp he))

/-- The compact transversals still work in the original support space. -/
theorem original_transversal {A : Set OmegaOne} (ha : A.Countable) :
    ∃ K : Set RankedSupports.Space, IsCompact K ∧ ∀ a ∈ A, ∃ n, P.original a n ∈ K := by
  have := ha.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat A
  let g (a : A) := P.original a.val (f a)
  let z : RankedSupports.Space := ⟨_, rich.empty_mem⟩
  have hg : Tendsto g cofinite (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro d
    have h : {a | (g a).val d = true}.Subsingleton := by
      intro a ha b hb
      by_contra hn
      exact disjoint_left.mp (P.disjoint_cells (Subtype.val_injective.ne hn) (hf.ne hn))
        ((code_true _ _).mp ha) ((code_true _ _).mp hb)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [h.finite.eventually_cofinite_notMem] with a ha
    exact (Bool.eq_false_iff.mpr ha).symm
  exact ⟨_, hg.isCompact_insert_range_of_cofinite, fun a ha ↦
    ⟨f ⟨a, ha⟩, mem_insert_of_mem _ (mem_range_self (f := g) ⟨a, ha⟩)⟩⟩

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
