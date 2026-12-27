/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupUnion
public import TopologyByExample.Spaces.CDHBernsteinListing
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Finsupp.Encodable

/-!
# Partial Bernstein subgroups and chains

The forbidden set need not be invariant. The subgroup is kept
invariant under all recorded generators, and the matching requests
will register both directions of a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

/-- Partial data for a Bernstein subgroup. -/
structure Position where
  /-- The current subgroup. -/
  X : Set ℝ
  /-- Points permanently excluded from the subgroup. -/
  Y : Set ℝ
  /-- The real analytic maps preserving the subgroup. -/
  G : Set (ℝ → ℝ)
  stable : Stable X G
  disjoint : Disjoint X Y

namespace Position

/-- Proper initial segments of the recursion use only countably
many generators, points and exclusions. -/
def Small (p : Position) : Prop := p.X.Countable ∧ p.Y.Countable ∧ p.G.Countable

instance : Preorder Position where
  le p q := p.X ⊆ q.X ∧ p.Y ⊆ q.Y ∧ p.G ⊆ q.G
  le_refl _ := ⟨Subset.rfl, Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.1.trans k.2.1, h.2.2.trans k.2.2⟩

theorem initial {B : Set ℝ} (hc : B.Countable) :
    ∃ p : Position, B ⊆ p.X ∧ p.Small := by
  have : Countable B := hc.to_subtype
  let M := Submodule.span ℚ B
  let f := Finsupp.linearCombination ℚ (Subtype.val : B → ℝ)
  have he : (M : Set ℝ) = range f := by
    ext x
    exact Finsupp.mem_span_iff_linearCombination ℚ B x
  have hm : (M : Set ℝ).Countable := he.symm ▸ countable_range f
  have ht : Stable (M : Set ℝ) ∅ :=
    ⟨M.zero_mem, fun _ hx _ hy ↦ M.sub_mem hx hy, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩
  exact ⟨⟨M, ∅, ∅, ht, disjoint_empty _⟩, Submodule.subset_span, hm, countable_empty,
    countable_empty⟩

theorem upper {I : Type} [LinearOrder I] [Nonempty I] {f : I → Position} (hf : Monotone f) :
    ∃ p : Position, (∀ i, f i ≤ p) ∧ ((∀ i, (f i).Small) → Countable I → p.Small) := by
  have mx : Monotone fun i ↦ (f i).X := fun _ _ h ↦ (hf h).1
  have my : Monotone fun i ↦ (f i).Y := fun _ _ h ↦ (hf h).2.1
  have mg : Monotone fun i ↦ (f i).G := fun _ _ h ↦ (hf h).2.2
  refine ⟨⟨⋃ i, (f i).X, ⋃ i, (f i).Y, ⋃ i, (f i).G,
    Stable.union (fun i ↦ (f i).stable) mx mg,
    disjoint_union (fun i ↦ (f i).disjoint) mx my⟩,
    fun i ↦ ⟨subset_iUnion (fun j ↦ (f j).X) i, subset_iUnion (fun j ↦ (f j).Y) i,
      subset_iUnion (fun j ↦ (f j).G) i⟩, ?_⟩
  intro h hI
  exact ⟨countable_iUnion fun i ↦ (h i).1, countable_iUnion fun i ↦ (h i).2.1,
    countable_iUnion fun i ↦ (h i).2.2⟩

variable {p : Position}

/-- Make an old or fresh exclusion permanent. -/
theorem forbid (hp : p.Small) {x : ℝ} (hx : x ∉ p.X) :
    ∃ q, p ≤ q ∧ q.Small ∧ x ∈ q.Y := by
  have hd : Disjoint p.X (insert x p.Y) :=
    disjoint_left.mpr fun _ hy hz ↦ hz.elim (fun he ↦ hx (he ▸ hy))
      (disjoint_left.mp p.disjoint hy)
  exact ⟨⟨p.X, insert x p.Y, p.G, p.stable, hd⟩,
    ⟨Subset.rfl, subset_insert _ _, Subset.rfl⟩,
    ⟨hp.1, hp.2.1.insert x, hp.2.2⟩, mem_insert _ _⟩

end Position

end TopologyByExample.BernsteinGroup
