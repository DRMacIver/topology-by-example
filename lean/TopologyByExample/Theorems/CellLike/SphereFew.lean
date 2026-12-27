/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SphereMove

/-!
# A sphere map using too few labels cannot be essential

A nondegenerate d-simplex of the range has d+1 distinct
labels. Therefore using at most m labels on each flag
bounds the dimension of the range strictly below m.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

/-- On each flag at most m distinct labels occur. -/
def Few (a : P →o Fin (m + 2)) : Prop :=
  ∀ (k : SimplexCategoryᵒᵖ) (x : Vtx k →o P), ∃ s : Finset (Fin (m + 2)),
    s.card ≤ m ∧ ∀ i, a (x i) ∈ s

theorem few_range {f : Flags P ⟶ Sphere m} (h : Few (label f)) :
    (SSet.Subcomplex.range f : SSet.{0}).HasDimensionLT m where
  degenerate_eq_top n hn := by
    ext z
    simp only [Set.top_eq_univ, Set.mem_univ, iff_true]
    rw [SSet.Subcomplex.mem_degenerate_iff, SSet.Subcomplex.mem_degenerate_iff,
      SSet.mem_degenerate_iff_notMem_nonDegenerate,
      SSet.stdSimplex.mem_nonDegenerate_iff_strictMono]
    intro hz
    obtain ⟨x, hx⟩ := z.property
    obtain ⟨s, hs, he⟩ := h _ x
    have hu (i : Fin (n + 1)) : z.val.val i ∈ s := by
      rw [← hx]
      exact (label_eval f x i).symm ▸ he i
    let e : Fin (n + 1) → s := fun i ↦ ⟨z.val.val i, hu i⟩
    have hc := Fintype.card_le_of_injective e
      (fun i j hij ↦ hz.injective (congrArg Subtype.val hij))
    rw [Fintype.card_fin, Fintype.card_coe] at hc
    exact (Nat.not_succ_le_self n) (hc.trans (hs.trans hn))

theorem obstruction {T : Adams.Tower m} (hm : 2 ≤ m) {f : Flags P ⟶ Sphere m}
    (hf : T.Essential f) {b : P →o Fin (m + 2)} (ht : Together (label f) b)
    (hb : Few b) : False := by
  have h₀ : T.Essential ht.left.build := by
    rw [show ht.left.build = f from build_label f]
    exact hf
  have he := ht.move hm h₀
  have h : Few (label ht.right.build) := by rwa [label_build]
  have := few_range h
  exact he.low (SSet.Subcomplex.toRange ht.right.build)
    (SSet.Subcomplex.range ht.right.build).ι rfl

end Sphere

end TopologyByExample.CellLike
