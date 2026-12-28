/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DiscreteTailExtension
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Diagonals in the discrete tail extension

Pairs meeting any one leaf level can be separated from the diagonal
simultaneously. The remaining pairs lie on the closed copy of the
square of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DiscreteTailExtension

variable {X : Type*} [TopologicalSpace X]

private theorem open_leaf_diagonal :
    IsOpen {p : DiscreteTailExtension X × DiscreteTailExtension X |
      p.1 = p.2 ∧ p.1 ∉ range root} := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨x, y⟩ ⟨(h : x = y), hx⟩
  subst y
  exact ⟨{(x, x)}, singleton_subset_iff.mpr ⟨rfl, hx⟩,
    by simpa using (open_off_root x hx).prod (open_off_root x hx), rfl⟩

theorem gdeltaDiagonal_iff :
    IsGδ (diagonal (DiscreteTailExtension X)) ↔ IsGδ (diagonal X) := by
  constructor
  · intro h
    have he : Prod.map root root ⁻¹' diagonal (DiscreteTailExtension X) = diagonal X := by
      ext ⟨x, y⟩
      exact embedding.injective.eq_iff
    exact he ▸ h.preimage (embedding.continuous.prodMap embedding.continuous)
  intro h
  have ht := (isGδ_roots (X := X)).preimage (continuous_fst (Y := DiscreteTailExtension X))
  have hs := (isGδ_roots (X := X)).preimage (continuous_snd (X := DiscreteTailExtension X))
  have hp := h.preimage (continuous_proj.prodMap continuous_proj)
  convert ((ht.inter hs).inter hp).union open_leaf_diagonal.isGδ using 1
  ext ⟨x, y⟩
  constructor
  · intro (hxy : x = y)
    subst y
    by_cases hx : x ∈ range root
    · exact .inl ⟨⟨hx, hx⟩, rfl⟩
    exact .inr ⟨rfl, hx⟩
  rintro (⟨⟨⟨a, rfl⟩, ⟨b, rfl⟩⟩, he⟩ | ⟨he, -⟩)
  · exact congrArg root (show a = b from he)
  exact he

private def touching (n : ℕ) : Set (DiscreteTailExtension X × DiscreteTailExtension X) :=
  {p | (p.1 ∈ range (fun x ↦ leaf x n) ∨ p.2 ∈ range (fun x ↦ leaf x n)) ∧ p.1 ≠ p.2}

private theorem closed_touching (n : ℕ) : IsClosed (touching (X := X) n) := by
  have hc := closed_row_subset (X := X) n Subset.rfl
  have h := (hc.preimage (continuous_fst (Y := DiscreteTailExtension X))).union
    (hc.preimage continuous_snd)
  convert h.inter open_leaf_diagonal.isClosed_compl using 1
  ext ⟨x, y⟩
  refine ⟨fun hx ↦ ⟨hx.1, fun h ↦ hx.2 h.1⟩, ?_⟩
  rintro ⟨hxy, hn⟩
  refine ⟨hxy, ?_⟩
  intro (he : x = y)
  subst y
  refine hn ⟨rfl, ?_⟩
  obtain ⟨z, hz⟩ : x ∈ range (fun x ↦ leaf x n) := hxy.elim id id
  rintro ⟨a, ha⟩
  exact root_ne_leaf a z n (ha.trans hz.symm)

theorem smallDiagonal_iff :
    SmallDiagonal (DiscreteTailExtension X) ↔ SmallDiagonal X := by
  refine ⟨SmallDiagonal.of_injective embedding.continuous embedding.injective, fun h ↦ ?_⟩
  have ht (n : ℕ) : SmallDiagonal.On (touching (X := X) n) :=
    .of_closed (closed_touching n) (fun _ hp ↦ hp.2)
  refine SmallDiagonal.iff_on.mpr (((SmallDiagonal.iff_on.mp h).image embedding).union
    (SmallDiagonal.On.biUnion countable_univ (fun n _ ↦ ht n)) |>.mono ?_)
  rintro ⟨x, y⟩ hn
  induction x using induction with
  | root x =>
    induction y using induction with
    | root y => exact .inl ⟨(x, y), fun he ↦ hn (congrArg root he), rfl⟩
    | leaf y n => exact .inr (mem_iUnion₂.mpr ⟨n, trivial, .inr ⟨y, rfl⟩, hn⟩)
  | leaf x n => exact .inr (mem_iUnion₂.mpr ⟨n, trivial, .inl ⟨x, rfl⟩, hn⟩)

end TopologyByExample.DiscreteTailExtension
