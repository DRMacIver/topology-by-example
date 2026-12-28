/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchStars
public import TopologyByExample.Theorems.SigmaDiscreteBase
import all TopologyByExample.Spaces.BranchStars

/-!
# A σ-discrete basis for branches with a common apex

At a fixed level, separate the apex neighbourhood from the family of
blocks and the family of isolated singletons. Each of the last two
families has one member on each branch and misses a tail at the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BranchStars

open Space

private theorem discrete_branch {n : ℕ} {F : Label → Set Space}
    (h : ∀ i, F i ⊆ block i n) :
    IsDiscreteFamily (fun b : range F ↦ b.val) := by
  have branch (i : Label) (m : ℕ) (b : range F)
      (hb : (block i m ∩ b.val).Nonempty) : b.val = F i := by
    obtain ⟨U, j, rfl⟩ := b
    obtain ⟨x, hx, hy⟩ := hb
    have e : i = j := (label_block hx).trans (label_block (h j hy)).symm
    exact congrArg F e.symm
  intro x
  cases x with
  | mark i m | dot i m =>
    exact ⟨_, open_block i m, ⟨rfl, le_rfl⟩, fun b c hb hc ↦
      Subtype.ext ((branch i m b hb).trans (branch i m c hc).symm)⟩
  | apex =>
    refine ⟨_, open_tail (n + 1), trivial, ?_⟩
    rintro ⟨_, i, rfl⟩ _ ⟨y, hy, hz⟩ _
    have hb := h i hz
    cases y with
    | apex | mark _ _ => contradiction
    | dot _ _ => exact ((Nat.not_succ_le_self n) (le_trans hy hb.2)).elim

private def pieces : ℕ × Option Bool → Set (Set Space)
  | (n, none) => {tail n}
  | (n, some false) => range fun i ↦ block i n
  | (n, some true) => range fun i ↦ ({dot i n} : Set Space)

/-- At each level the three types of basic set give discrete families. -/
theorem sigmaDiscreteBase : SigmaDiscreteBase Space := by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Option Bool)
  have eq : (⋃ p, pieces p) = ⋃ n, layer n := by
    ext U
    simp only [mem_iUnion]
    constructor
    · rintro ⟨⟨n, _ | ( _ | _ )⟩, hu⟩
      · exact ⟨n, .inl hu⟩
      · exact ⟨n, .inr (.inl hu)⟩
      · exact ⟨n, .inr (.inr hu)⟩
    · rintro ⟨n, hu | (hu | hu)⟩
      · exact ⟨(n, none), hu⟩
      · exact ⟨(n, some false), hu⟩
      · exact ⟨(n, some true), hu⟩
  have hd (p) : IsDiscreteFamily (fun b : pieces p ↦ b.val) := by
    rcases p with ⟨n, _ | ( _ | _ )⟩
    · intro x
      exact ⟨univ, isOpen_univ, trivial, fun i j _ _ ↦ Subtype.ext
        ((show i.val = tail n from i.property).trans (show j.val = tail n from j.property).symm)⟩
    · exact discrete_branch (n := n) (F := fun i ↦ block i n) fun _ ↦ subset_rfl
    · exact discrete_branch (n := n) (F := fun i ↦ {dot i n}) fun _ ↦
        singleton_subset_iff.mpr ⟨rfl, le_rfl⟩
  refine ⟨⟨fun n ↦ pieces (e n), ?_, fun n ↦ hd (e n)⟩⟩
  rw [he.iUnion_comp pieces, eq]
  exact basis

end TopologyByExample.BranchStars
