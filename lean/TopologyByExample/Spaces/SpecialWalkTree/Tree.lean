/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpecialWalkTree.Special
public import TopologyByExample.Theorems.FleissnerAronszajnNormal

/-!
# The walk tree as a special Aronszajn tree

`SpecialWalk.WalkTree` is the walk tree `T(ρ)` of `TopologyByExample.SpecialWalk` (with
`s = false`), ordered by restriction. It is a special `ω₁`-tree in the sense of
`SpecialAronszajn.IsSpecialTree` (`isSpecialTree`), with every level nonempty, and carries the tree
topology (`isTreeTopology`). By Fleissner's theorem it is countably paracompact under `MA(ℵ₁)`
(`countablyParacompactSpace_of_martinsAxiom`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.SpecialWalk

open SpecialAronszajn

/-- The nodes of the walk tree `T(ρ)` (counting `α` itself). -/
def WalkTree : Type := {x : Node // x ∈ T false}

namespace WalkTree

instance : PartialOrder WalkTree where
  le x y := x = y ∨ Below x.val y.val
  lt x y := Below x.val y.val
  le_refl x := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | hxy
    · exact hyz
    rcases hyz with rfl | hyz
    · exact Or.inr hxy
    · exact Or.inr (hxy.trans hyz)
  lt_iff_le_not_ge x y := by
    refine ⟨fun h ↦ ⟨Or.inr h, ?_⟩, ?_⟩
    · rintro (rfl | h')
      · exact lt_irrefl _ h.1
      · exact lt_asymm h.1 h'.1
    · rintro ⟨rfl | h, h'⟩
      · exact absurd (Or.inl rfl) h'
      · exact h
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | hxy
    · rfl
    rcases hyx with rfl | hyx
    · rfl
    · exact absurd hxy.1 (lt_asymm hyx.1)

theorem lt_iff {x y : WalkTree} : x < y ↔ Below x.val y.val := Iff.rfl

/-- The height of a node. -/
def ht (x : WalkTree) : OmegaOne := x.val.1

/-- The colouring of the walk tree. -/
def colour (x : WalkTree) : ℕ := col false x.val

/-- The restriction of a node to a lower level. -/
def restrict (x : WalkTree) (μ : OmegaOne) (h : μ ≤ ht x) : WalkTree :=
  ⟨res x.val μ, res_mem_T false x.property h⟩

theorem restrict_lt (x : WalkTree) {μ : OmegaOne} (h : μ < ht x) :
    restrict x μ h.le < x :=
  below_res h

theorem eq_restrict_of_lt {x y : WalkTree} (h : x < y) : x = restrict y (ht x) h.1.le :=
  Subtype.ext h.2.symm

theorem lin ⦃t a b : WalkTree⦄ (ha : a < t) (hb : b < t) : a ≤ b ∨ b ≤ a := by
  rw [eq_restrict_of_lt ha, eq_restrict_of_lt hb]
  rcases below_or_eq_or_below t.val (ht a) (ht b) with h | h | h
  · exact Or.inl (Or.inr h)
  · exact Or.inl (Or.inl (Subtype.ext h))
  · exact Or.inr (Or.inr h)

theorem isSpecialTree : IsSpecialTree ht colour where
  ht_lt _ _ h := h.1
  exists_pred t β hβ := ⟨restrict t β hβ.le, restrict_lt t hβ, rfl⟩
  lin := lin
  countable_level α := by
    have hinj : Function.Injective (fun x : WalkTree ↦ x.val) := Subtype.val_injective
    refine ((countable_level false α).preimage hinj).mono fun x hx ↦ ?_
    exact ⟨x.property, hx⟩
  col_ne s t h hst := code_ne false (ht t) t.val rfl t.property s.val s.property h
    (Encodable.encode_injective hst)
  eq_of_pred x y hxy hpred _ hlim := by
    refine Subtype.ext (node_ext hxy fun ξ hξ ↦ ?_)
    obtain ⟨z, hz, hzx⟩ := hlim _ (restrict_lt x hξ)
    have hξz : ξ < ht z := hz.1
    exact (ev_of_below hzx ξ hξz).symm.trans (ev_of_below (hpred z hzx) ξ hξz)

theorem nonempty_level (α : OmegaOne) : (ht ⁻¹' {α}).Nonempty :=
  ⟨⟨nd false α α, nd_mem_T false le_rfl⟩, rfl⟩

theorem lin' : ∀ ⦃t a b : WalkTree⦄, a < t → b < t → a ≤ b ∨ b ≤ a := lin

/-- The tree topology on the walk tree. -/
instance : TopologicalSpace WalkTree := treeTopology WalkTree lin'

theorem isTreeTopology : IsTreeTopology WalkTree := isTreeTopology_treeTopology WalkTree lin'

/-- The walk tree is a union of countably many antichains. -/
theorem exists_antichains : ∃ A : ℕ → Set WalkTree, (⋃ n, A n = univ) ∧
    ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y := by
  refine ⟨fun n ↦ colour ⁻¹' {n}, eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨colour x, rfl⟩,
    fun n x hx y hy hxy ↦ ?_⟩
  rcases hxy.eq_or_lt with h | h
  · exact h
  · exact absurd (hx.trans hy.symm) (isSpecialTree.col_ne h)

/-- **Fleissner.** Under `MA(ℵ₁)` the walk tree is countably paracompact. -/
theorem countablyParacompactSpace_of_martinsAxiom
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) : CountablyParacompactSpace WalkTree :=
  isSpecialTree.countablyParacompactSpace_of_martinsAxiom isTreeTopology hMA

end WalkTree

end TopologyByExample.SpecialWalk
