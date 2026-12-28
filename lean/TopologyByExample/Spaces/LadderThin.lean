/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderPaired
public import TopologyByExample.Theorems.SmallDiagonalDiscreteTest
public import TopologyByExample.Spaces.LadderSystemDevelopment

/-!
# Two diagonal tests for ladder systems

We use the tests of Gruenhage, *Spaces having a small diagonal*,
Lemma 5.1, for systems with an involution pairing the nodes. A
Gδ diagonal makes the fixed point set of the pairing a Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.LadderSystems.Data

open Space

variable {I N : Type} (A : Data I N)

/-- Every uncountable set of nodes has an uncountable subset meeting
each ladder in only finitely many points. -/
def Thin : Prop :=
  ∀ H : Set N, ¬ H.Countable →
    ∃ D ⊆ H, ¬ D.Countable ∧ ∀ i, (D ∩ range (A.s i)).Finite

/-- A set of nodes meeting each ladder finitely is closed. -/
theorem closed_nodes_of_finite {D : Set N} (h : ∀ i, (D ∩ range (A.s i)).Finite) :
    IsClosed ((node : N → A.Space) '' D) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun i _ ↦ ?_)
  obtain ⟨k, hk⟩ := A.misses_of_finite i (h i)
  refine ⟨k, ?_⟩
  rintro _ hp ⟨u, hu, rfl⟩
  obtain ⟨n, hn, rfl⟩ := node_mem_basic.mp hp
  exact hk _ hn hu

/-- Orthogonal subsets of nodes and sets of tips give closed discrete sets. -/
theorem smallDiagonal (h : A.Thin) : SmallDiagonal A.Space := by
  apply SmallDiagonal.of_closedDiscrete
  intro S hu
  by_cases hc : (S ∩ A.tips).Countable
  · have he : ¬ (node ⁻¹' S).Countable := by
      intro he
      refine hu ((hc.union (he.image node)).mono ?_)
      rintro (i | u) hp
      · exact .inl ⟨hp, A.tip_mem_tips i⟩
      exact .inr ⟨u, hp, rfl⟩
    obtain ⟨D, hd, hD, hf⟩ := h _ he
    refine ⟨_, image_subset_iff.mpr hd, ?_, A.closed_nodes_of_finite hf, ?_⟩
    · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨u, hu, rfl⟩
      exact ⟨_, A.isOpen_node u, inter_eq_left.mpr (singleton_subset_iff.mpr
        (mem_image_of_mem _ hu))⟩
    exact fun ht ↦ hD (countable_of_injective_of_countable_image
      (fun _ _ _ _ he ↦ node.inj he) ht)
  exact ⟨_, inter_subset_left, A.isDiscrete_tips.mono inter_subset_right,
    isClosed_of_subset_discrete_closed inter_subset_right A.isDiscrete_tips A.isClosed_tips, hc⟩

/-- A pairing fixes the tips and no other points. -/
theorem not_gdeltaDiagonal (hp : A.Paired) (hg : ¬ A.Graded) :
    ¬ IsGδ (diagonal A.Space) := by
  obtain ⟨f, hf, hn, hs⟩ := hp
  let g : A.Space → A.Space
    | tip i => tip i
    | node u => node (f u)
  have hcont : Continuous g := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun i hi ↦ ?_
    obtain ⟨k, hk⟩ := basic_of_open hu (i := i) hi
    let E := f ⁻¹' (A.s i '' Iio k)
    have he : E.Finite := ((finite_Iio k).image _).preimage hf.injective.injOn
    obtain ⟨l, hl⟩ := A.misses_of_finite i (he.inter_of_left _)
    refine ⟨l, ?_⟩
    rintro (j | u) hm
    · exact (tip_mem_basic.mp hm).symm ▸ hi
    obtain ⟨n, hnl, rfl⟩ := node_mem_basic.mp hm
    obtain ⟨m, he⟩ := hs i (mem_range_self n)
    exact hk (node_mem_basic.mpr ⟨m, le_of_not_gt fun h ↦ hl n hnl ⟨m, h, he⟩, he⟩)
  have hfix : A.tips = (fun p ↦ (g p, p)) ⁻¹' diagonal A.Space := by
    ext p
    change p ∈ A.tips ↔ g p = p
    cases p <;> simp [g, hn]
  intro hd
  apply hg
  apply graded_of_tips_gdelta
  rw [hfix]
  exact hd.preimage (hcont.prodMk continuous_id)

end TopologyByExample.LadderSystems.Data
