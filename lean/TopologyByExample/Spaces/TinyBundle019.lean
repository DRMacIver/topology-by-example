/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin032
public import TopologyByExample.Spaces.TinyBundle017
public import TopologyByExample.Theorems.FleissnerAronszajnNormal
import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Spaces.TinyBundle019`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.NovakPair
section _Consolidated_001

/-!
# The Novák–Terasaka pair

Novák's subspace and its image under the adjacent-integer involution are
countably compact Tychonoff subspaces of βℕ. They intersect precisely in the
principal points, and their product is not pseudocompact. The two factors are
homeomorphic; this construction does not require another space study.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- The second factor of the Novák–Terasaka pair, as a subset of βℕ. -/
def conjugate : Set (Ultrafilter ℕ) := extension '' underlying

/-- The involution identifies Novák's space with the second factor. -/
def conjugateHomeomorph : Carrier ≃ₜ conjugate := homeomorph.image underlying

/-- The second factor is countably compact. -/
theorem isCountablyCompact_conjugate : IsCountablyCompact conjugate :=
  isCountablyCompact_underlying.image continuous_extension

/-- The second factor is a countably compact space. -/
instance : CountablyCompactSpace conjugate :=
  isCountablyCompact_iff_countablyCompactSpace.mp isCountablyCompact_conjugate

/-- The factors intersect precisely in the principal ultrafilters. -/
theorem underlying_inter_conjugate : underlying ∩ conjugate = principals := by
  ext p
  constructor
  · rintro ⟨hp, q, hq, hqp⟩
    rcases hp with hp | hp
    · exact hp
    rcases hq with hq | hq
    · exact hqp ▸ (extension_mem_principals_iff q).mpr hq
    · exact False.elim (disjoint_left.mp selected_disjoint_image hp ⟨q, hq, hqp⟩)
  · intro hp
    exact ⟨Or.inl hp,
      extension p, Or.inl ((extension_mem_principals_iff p).mpr hp), extension_involutive p⟩

/-- The product of the pair is homeomorphic to Novák's square. -/
def pairHomeomorph : (Carrier × Carrier) ≃ₜ (Carrier × conjugate) :=
  (Homeomorph.refl Carrier).prodCongr conjugateHomeomorph

/-- The product of the Novák–Terasaka pair is not pseudocompact. -/
theorem not_pseudocompactSpace_pair : ¬PseudocompactSpace (Carrier × conjugate) := by
  intro h
  let := h
  exact not_pseudocompactSpace_square
    (PseudocompactSpace.of_surjective pairHomeomorph.symm.continuous
      pairHomeomorph.symm.surjective)

/-- The product of the Novák–Terasaka pair is not countably compact. -/
theorem not_countablyCompactSpace_pair : ¬CountablyCompactSpace (Carrier × conjugate) := by
  intro h
  let := h
  exact not_pseudocompactSpace_pair inferInstance

/-- There are countably compact Tychonoff subspaces of βℕ meeting precisely in ℕ
whose product is not countably compact. -/
theorem exists_countablyCompact_pair :
    ∃ X₀ X₁ : Set (Ultrafilter ℕ), IsCountablyCompact X₀ ∧ IsCountablyCompact X₁ ∧
      T35Space X₀ ∧ T35Space X₁ ∧ X₀ ∩ X₁ = principals ∧
      ¬CountablyCompactSpace (X₀ × X₁) :=
  ⟨underlying, conjugate, isCountablyCompact_underlying, isCountablyCompact_conjugate,
    inferInstance, inferInstance, underlying_inter_conjugate, not_countablyCompactSpace_pair⟩

end TopologyByExample.NovakSpace
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.NovakCompleteNormal
section _Consolidated_002

/-!
# A continuum-sized discrete subspace of Novak's space

The binary-branch coding is supplied by `StoneCechNaturals`; here the points
are selected by Novak's recursion rather than by a fixed free ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace
namespace TopologyByExample.NovakSpace
open NovakAccumulation StoneCechNaturals

/-- A selected nonprincipal ultrafilter contains no finite set. -/
theorem selected_notMem_finite {p : Ultrafilter ℕ} (hp : p ∈ selected)
    {A : Set ℕ} (hA : A.Finite) : A ∉ p := by
  intro hm
  obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hA hm
  exact disjoint_left.mp selected_disjoint_principals hp ⟨n, hn.symm⟩

/-- The countable set of principal points coding the initial segments of a branch. -/
def branchFamily (f : ℕ → Bool) : Family :=
  ⟨range (fun n ↦ (pure (branchCode f n) : Ultrafilter ℕ)), countable_range _,
    infinite_range_of_injective (Ultrafilter.pure_injective.comp (branchCode_injective f))⟩

/-- A selected accumulation point of the principal points coding a branch. -/
def branchPoint (f : ℕ → Bool) : Carrier :=
  ⟨(meets_accumulation (branchFamily f)).choose,
    Or.inr (meets_accumulation (branchFamily f)).choose_spec.1⟩

/-- The branch point belongs to the selected range. -/
theorem branchPoint_selected (f : ℕ → Bool) : (branchPoint f).val ∈ selected :=
  (meets_accumulation (branchFamily f)).choose_spec.1

/-- The branch support belongs to its chosen accumulation point. -/
theorem branchPoint_mem (f : ℕ → Bool) : range (branchCode f) ∈ (branchPoint f).val := by
  have hs : (branchFamily f).val ⊆ {u : Ultrafilter ℕ | range (branchCode f) ∈ u} := by
    rintro _ ⟨n, rfl⟩
    exact mem_range_self n
  exact closure_minimal hs (ultrafilter_isClosed_basic _)
    (meets_accumulation (branchFamily f)).choose_spec.2.1

/-- Among the branch points, a branch support selects exactly its own point. -/
theorem branchPoint_mem_iff {f g : ℕ → Bool} :
    range (branchCode f) ∈ (branchPoint g).val ↔ f = g := by
  constructor
  · intro h
    by_contra hfg
    exact selected_notMem_finite (branchPoint_selected g) (finite_range_branchCode_inter hfg)
      (inter_mem h (branchPoint_mem g))
  · rintro rfl
    exact branchPoint_mem f

/-- Distinct branches give distinct points of Novak's space. -/
theorem branchPoint_injective : Function.Injective branchPoint := by
  intro f g h
  exact branchPoint_mem_iff.mp (h ▸ branchPoint_mem f)

/-- The branch points form a discrete subspace of Novak's space. -/
instance : DiscreteTopology (range branchPoint) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  rintro ⟨_, f, rfl⟩
  refine isOpen_induced_iff.mpr ⟨{x : Carrier | range (branchCode f) ∈ x.val},
    (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
  ext ⟨_, g, rfl⟩
  simp [branchPoint_mem_iff, Subtype.ext_iff, branchPoint_injective.eq_iff, eq_comm]

/-- The discrete branch subspace has cardinality continuum. -/
theorem cardinal_branchPoints : #(range branchPoint) = continuum := by
  rw [mk_range_eq _ branchPoint_injective]
  simp

/-- Novak's space contains a discrete subspace of cardinality continuum. -/
theorem exists_discrete_continuum :
    ∃ S : Set Carrier, DiscreteTopology S ∧ Cardinal.mk S = continuum :=
  ⟨range branchPoint, inferInstance, cardinal_branchPoints⟩

/-- Novak's space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Carrier := by
  have := NovakSpace.separableSpace
  exact not_completelyNormalSpace_of_continuum_le_mk cardinal_branchPoints.ge

end TopologyByExample.NovakSpace
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SpecialWalkTree.Tree
section _Consolidated_003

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
end

end _Consolidated_003
