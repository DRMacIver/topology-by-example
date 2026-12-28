/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarkerGroup
public import TopologyByExample.OpenProblems.Resolved.SigmaTrap
public import TopologyByExample.Spaces.OmegaOne

/-!
# A diagonal family of clopen sets for TBE-OP-1995

The rows of the marker group are the finite subsets of ω₁, each labelled
by itself. Pair the group with the countably supported binary subgroup Σ.
Given one row i(ξ) at every countable ordinal ξ, mark a point if for some ξ
that row occurs and its bits below ξ are all on.

To exclude new marked rows near a point, freeze a missing bit β and test
at β and a second ordinal outside the union of the first β rows. A new
row would have to occur after β and contain β, requiring the missing bit.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.OpenProblems.Resolved Marker Amplifier

namespace TopologyByExample.OpenProblems.Resolved.Axis

/-- A row carries its own finite set of ordinals as label. -/
def label (i : Finset OmegaOne) : Set OmegaOne := i

/-- Our Hausdorff abelian group. -/
abbrev X := G label × S OmegaOne

theorem proper (i : Finset OmegaOne) : label i ≠ univ :=
  fun h ↦ (Set.infinite_univ : (univ : Set OmegaOne).Infinite)
    (h ▸ (show (label i).Finite from i.finite_toSet))

variable (r : OmegaOne → Finset OmegaOne) (b : Bit)

/-- One of the marked rows occurs and its initial bits are all on. -/
def lit : Set X :=
  {p | ∃ ξ, r ξ ∈ supp p.1 ∧ ∀ β ∈ r ξ, β ≤ ξ → p.2.val β = b}

private theorem lit_open : IsOpen (lit r b) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨g, s⟩ ⟨ξ, h, hs⟩
  refine mem_of_superset (prod_mem_nhds ((open_mark proper (r ξ)).mem_nhds (x := g) h)
    ((open_test s (r ξ)).mem_nhds (x := s) (fun _ _ ↦ rfl))) ?_
  rintro ⟨x, t⟩ ⟨hx, ht⟩
  exact ⟨ξ, hx, fun β hβ hξ ↦ (ht β hβ).trans (hs β hβ hξ)⟩

private theorem outside (β : OmegaOne) : ∃ γ, ∀ ξ < β, γ ∉ r ξ := by
  let A := ⋃ ξ ∈ Iio β, (r ξ : Set OmegaOne)
  have ha : A.Countable :=
    (OmegaOne.countable_Iio β).biUnion fun ξ _ ↦ (r ξ).countable_toSet
  obtain ⟨δ, hd⟩ := OmegaOne.bddAbove_of_countable ha
  obtain ⟨γ, hγ⟩ := exists_gt δ
  exact ⟨γ, fun ξ hξ h ↦ hγ.not_ge (hd (mem_biUnion hξ h))⟩

theorem lit_clopen (hb : b ≠ 1) : IsClopen (lit r b) := by
  classical
  refine ⟨?_, lit_open r b⟩
  refine isClosed_of_closure_subset ?_
  rintro ⟨g, s⟩ hz
  obtain ⟨δ, hd⟩ := OmegaOne.bddAbove_of_countable (SigmaProduct.countable_support s)
  obtain ⟨β, hβ⟩ := exists_gt δ
  have hs : s.val β = 1 := by
    by_contra h
    exact hβ.not_ge (hd h)
  obtain ⟨γ, hγ⟩ := outside r β
  let D := insert β ((supp g).biUnion id)
  have hn : (fun u ↦ g * u) '' N label {β, γ} ∈ 𝓝 g :=
    ((basis label).nhds_hasBasis g).mem_iff.mpr ⟨_, ⟨{β, γ}, rfl⟩, Subset.rfl⟩
  have hw := (open_test s D).mem_nhds (x := s) (fun _ _ ↦ rfl)
  obtain ⟨⟨x, t⟩, ⟨⟨u, hu, rfl⟩, ht⟩, ξ, hr, hbit⟩ :=
    mem_closure_iff_nhds.mp hz _ (prod_mem_nhds hn hw)
  rcases supp_mul g u hr with h | h
  · refine ⟨ξ, h, fun i hi hiξ ↦ ?_⟩
    exact (ht i (Finset.mem_insert_of_mem
      (Finset.mem_biUnion.mpr ⟨r ξ, h, hi⟩))).symm.trans (hbit i hi hiξ)
  · have h₁ : β ∈ r ξ := hu _ h (by simp)
    have h₂ : γ ∈ r ξ := hu _ h (by simp)
    have h₃ : β ≤ ξ := le_of_not_gt fun hlt ↦ hγ ξ hlt h₂
    exact (hb (((hbit β h₁ h₃).symm.trans (ht β (Finset.mem_insert_self _ _))).trans hs)).elim

theorem dark (s : S OmegaOne) : (1, s) ∉ lit r b := by
  rintro ⟨ξ, hξ, -⟩
  exact Finset.notMem_empty _ hξ

end TopologyByExample.OpenProblems.Resolved.Axis
