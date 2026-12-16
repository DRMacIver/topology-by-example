/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Order.Filter.CountableInter
import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.PrimeIdeal
public import Mathlib.Order.Sublattice
public import Mathlib.Order.WellFounded
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Constructions.SumProd
import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.General.Bundle04`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SimonTironiMooreExtension
section _Consolidated_001

/-!
# Simon–Tironi pseudocompact Moore extension

This file formalizes Theorem 2.4 of P. Simon and G. Tironi, *First countable extensions of regular
spaces*, Proc. Amer. Math. Soc. 132 (2004), no. 9, 2783–2792 (resolving G. M. Reed's Problem 5.2
from *Open Problems in Topology*, 1990):

Every locally compact, separable Moore space embeds as an open dense subspace of a pseudocompact
Moore space.

## Construction

Given a nonempty locally compact, separable regular `T₁` developable space `X`:
1. Choose a countable dense sequence `q : ℕ → X` and open neighborhoods `W n` of `q n` with
   compact closure. Their union `W = ⋃ n, W n` is open and dense in `X`.
2. An *admissible family* is a countably infinite discrete family `𝒰` of nonempty open subsets
   of `X` whose closures are compact and contained in `W`.
3. Two admissible families are *essentially disjoint* if only finitely many members of each meet
   the union of the other.
4. Build an `ω`-tree `Node` by Zorn's lemma: `Node 0` is a maximal pairwise essentially disjoint
   family of admissible families, and the children of `t : Node n` form a maximal pairwise
   essentially disjoint family of admissible one-to-one strict refinements of `t`.
5. Adjoin the set `Branch` of infinite branches of `Node` to `X`. Each branch `f` gets basic
   neighborhoods `O(f n, K)` consisting of all branches through `f n` together with
   `⋃₀ (fam (f n) \ K)` for finite `K`.
6. The resulting space `Y = X ⊕ Branch` is regular, `T₁`, developable, and feebly compact (hence
   pseudocompact), and contains `X` as an open dense subspace.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SimonTironiMoore

section Admissible

variable {X : Type} [TopologicalSpace X]

/-- A discrete family of subsets of `X`: every point has a neighborhood meeting at most one
member of the family. -/
def IsDiscreteSetFamily (𝒰 : Set (Set X)) : Prop :=
  ∀ x : X, ∃ N ∈ 𝓝 x, {U ∈ 𝒰 | (N ∩ U).Nonempty}.Subsingleton

/-- An admissible family in `X` relative to `W`: a countably infinite discrete family of nonempty
open sets whose closures are compact and contained in `W`. -/
def IsAdmissible (W : Set X) (𝒰 : Set (Set X)) : Prop :=
  𝒰.Countable ∧ 𝒰.Infinite ∧
    (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty ∧ IsCompact (closure U) ∧ closure U ⊆ W) ∧
    IsDiscreteSetFamily 𝒰

/-- Two families of sets are essentially disjoint if only finitely many members of each meet
the union of the other. -/
def EssDisjoint (𝒰 𝒱 : Set (Set X)) : Prop :=
  {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒱).Nonempty}.Finite ∧ {V ∈ 𝒱 | (V ∩ ⋃₀ 𝒰).Nonempty}.Finite

/-- One-to-one strict refinement: every member of `𝒱` has its closure inside a member of `𝒰`,
and every member of `𝒰` meets at most one member of `𝒱`. -/
def RefinesOneToOne (𝒱 𝒰 : Set (Set X)) : Prop :=
  (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, closure V ⊆ U) ∧
    (∀ U ∈ 𝒰, {V ∈ 𝒱 | (V ∩ U).Nonempty}.Subsingleton)

omit [TopologicalSpace X] in
theorem EssDisjoint.symm {𝒰 𝒱 : Set (Set X)} (h : EssDisjoint 𝒰 𝒱) : EssDisjoint 𝒱 𝒰 :=
  ⟨h.2, h.1⟩

theorem IsDiscreteSetFamily.pairwiseDisjoint {𝒰 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰) :
    𝒰.PairwiseDisjoint id := by
  intro U hU V hV hne
  rw [Function.onFun, Set.disjoint_left]
  intro x hxU hxV
  obtain ⟨N, hN, hsub⟩ := h𝒰 x
  have hxN : x ∈ N := mem_of_mem_nhds hN
  exact hne (hsub ⟨hU, x, hxN, hxU⟩ ⟨hV, x, hxN, hxV⟩)

theorem IsDiscreteSetFamily.finite_inter_compact {𝒰 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰)
    {K : Set X} (hK : IsCompact K) : {U ∈ 𝒰 | (K ∩ U).Nonempty}.Finite := by
  choose N hN hsub using h𝒰
  choose O hON hO hxO using fun x ↦ mem_nhds_iff.mp (hN x)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover O hO fun x _ ↦ mem_iUnion.mpr ⟨x, hxO x⟩
  have hsub' : {U ∈ 𝒰 | (K ∩ U).Nonempty} ⊆
      ⋃ x ∈ t, {U ∈ 𝒰 | (N x ∩ U).Nonempty} := by
    intro U ⟨hU, y, hyK, hyU⟩
    obtain ⟨x, hxt, hyO⟩ := mem_iUnion₂.mp (ht hyK)
    exact mem_iUnion₂.mpr ⟨x, hxt, hU, y, hON x hyO, hyU⟩
  exact (t.finite_toSet.biUnion fun x _ ↦ (hsub x).finite).subset hsub'

theorem IsDiscreteSetFamily.closure_sUnion {𝒰 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰) :
    closure (⋃₀ 𝒰) = ⋃ U ∈ 𝒰, closure U := by
  apply Subset.antisymm
  · intro x hx
    obtain ⟨N, hN, hsub⟩ := h𝒰 x
    obtain ⟨O, hON, hO, hxO⟩ := mem_nhds_iff.mp hN
    obtain ⟨y, hyO, U, hU, hyU⟩ := mem_closure_iff.mp hx O hO hxO
    refine mem_iUnion₂.mpr ⟨U, hU, mem_closure_iff.mpr fun M hM hxM ↦ ?_⟩
    obtain ⟨z, ⟨hzM, hzO⟩, V, hV, hzV⟩ :=
      mem_closure_iff.mp hx (M ∩ O) (hM.inter hO) ⟨hxM, hxO⟩
    have hUV : V = U := hsub ⟨hV, z, hON hzO, hzV⟩ ⟨hU, y, hON hyO, hyU⟩
    exact ⟨z, hzM, hUV ▸ hzV⟩
  · exact iUnion₂_subset fun U hU ↦ closure_mono (subset_sUnion_of_mem hU)

theorem IsDiscreteSetFamily.mono {𝒰 𝒱 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰)
    (h : 𝒱 ⊆ 𝒰) : IsDiscreteSetFamily 𝒱 := fun x ↦ by
  obtain ⟨N, hN, hsub⟩ := h𝒰 x
  exact ⟨N, hN, hsub.anti fun V ⟨hV, hNV⟩ ↦ ⟨h hV, hNV⟩⟩

theorem IsAdmissible.essDisjoint_iff_left {W : Set X} {𝒰 𝒱 : Set (Set X)}
    (h𝒰 : IsAdmissible W 𝒰) (h𝒱 : IsAdmissible W 𝒱) :
    EssDisjoint 𝒰 𝒱 ↔ {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒱).Nonempty}.Finite := by
  refine ⟨fun h ↦ h.1, fun hfin ↦ ⟨hfin, ?_⟩⟩
  have hsub : {V ∈ 𝒱 | (V ∩ ⋃₀ 𝒰).Nonempty} ⊆
      ⋃ U ∈ {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒱).Nonempty}, {V ∈ 𝒱 | (closure U ∩ V).Nonempty} := by
    rintro V ⟨hV, x, hxV, U, hU, hxU⟩
    exact mem_iUnion₂.mpr ⟨U, ⟨hU, x, hxU, V, hV, hxV⟩, hV, x, subset_closure hxU, hxV⟩
  refine (hfin.biUnion fun U hU ↦ ?_).subset hsub
  exact h𝒱.2.2.2.finite_inter_compact (h𝒰.2.2.1 U hU.1).2.2.1

theorem IsAdmissible.not_essDisjoint_self {W : Set X} {𝒰 : Set (Set X)}
    (h𝒰 : IsAdmissible W 𝒰) : ¬EssDisjoint 𝒰 𝒰 := by
  intro h
  have heq : {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒰).Nonempty} = 𝒰 := by
    ext U
    refine ⟨fun hU ↦ hU.1, fun hU ↦ ⟨hU, ?_⟩⟩
    obtain ⟨x, hx⟩ := (h𝒰.2.2.1 U hU).2.1
    exact ⟨x, hx, U, hU, hx⟩
  exact h𝒰.2.1 (heq ▸ h.1)

theorem RefinesOneToOne.trans {𝒲 𝒱 𝒰 : Set (Set X)}
    (h₁ : RefinesOneToOne 𝒲 𝒱) (h₂ : RefinesOneToOne 𝒱 𝒰) : RefinesOneToOne 𝒲 𝒰 := by
  refine ⟨fun W hW ↦ ?_, fun U hU W₁ ⟨hW₁, x₁, hx₁W, hx₁U⟩ W₂ ⟨hW₂, x₂, hx₂W, hx₂U⟩ ↦ ?_⟩
  · obtain ⟨V, hV, hWV⟩ := h₁.1 W hW
    obtain ⟨U, hU, hVU⟩ := h₂.1 V hV
    exact ⟨U, hU, hWV.trans (subset_closure.trans hVU)⟩
  · obtain ⟨V₁, hV₁, hWV₁⟩ := h₁.1 W₁ hW₁
    obtain ⟨V₂, hV₂, hWV₂⟩ := h₁.1 W₂ hW₂
    have hVeq : V₁ = V₂ :=
      h₂.2 U hU ⟨hV₁, x₁, hWV₁ (subset_closure hx₁W), hx₁U⟩
        ⟨hV₂, x₂, hWV₂ (subset_closure hx₂W), hx₂U⟩
    subst hVeq
    exact h₁.2 V₁ hV₁ ⟨hW₁, x₁, hx₁W, hWV₁ (subset_closure hx₁W)⟩
      ⟨hW₂, x₂, hx₂W, hWV₂ (subset_closure hx₂W)⟩

theorem RefinesOneToOne.sUnion_subset {𝒱 𝒰 : Set (Set X)} (h : RefinesOneToOne 𝒱 𝒰) :
    ⋃₀ 𝒱 ⊆ ⋃₀ 𝒰 := by
  rintro x ⟨V, hV, hxV⟩
  obtain ⟨U, hU, hVU⟩ := h.1 V hV
  exact ⟨U, hU, hVU (subset_closure hxV)⟩

theorem RefinesOneToOne.finite_meeting {𝒱 𝒰 : Set (Set X)} (h : RefinesOneToOne 𝒱 𝒰)
    {K : Set (Set X)} (hK : K.Finite) (hKU : K ⊆ 𝒰) :
    {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty}.Finite := by
  have hsub : {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty} ⊆
      ⋃ U ∈ K, {V ∈ 𝒱 | (V ∩ U).Nonempty} := by
    rintro V ⟨hV, x, hxV, U, hUK, hxU⟩
    exact mem_iUnion₂.mpr ⟨U, hUK, hV, x, hxV, hxU⟩
  exact (hK.biUnion fun U hUK ↦ (h.2 U (hKU hUK)).finite).subset hsub

theorem RefinesOneToOne.closure_sUnion_diff_subset {𝒱 𝒰 : Set (Set X)}
    (h : RefinesOneToOne 𝒱 𝒰) (h𝒱 : IsDiscreteSetFamily 𝒱)
    (hne : ∀ V ∈ 𝒱, V.Nonempty) {K : Set (Set X)} :
    closure (⋃₀ (𝒱 \ {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty})) ⊆ ⋃₀ (𝒰 \ K) := by
  rw [(h𝒱.mono sdiff_subset).closure_sUnion]
  refine iUnion₂_subset fun V ⟨hV, hVnK⟩ ↦ ?_
  obtain ⟨U, hU, hVU⟩ := h.1 V hV
  obtain ⟨y, hyV⟩ := hne V hV
  exact hVU.trans (subset_sUnion_of_mem ⟨hU, fun hUK ↦
    hVnK ⟨hV, y, hyV, U, hUK, hVU (subset_closure hyV)⟩⟩)

theorem RefinesOneToOne.sUnion_diff_subset {𝒱 𝒰 : Set (Set X)}
    (h : RefinesOneToOne 𝒱 𝒰) (h𝒱 : IsDiscreteSetFamily 𝒱)
    (hne : ∀ V ∈ 𝒱, V.Nonempty) {K : Set (Set X)} :
    ⋃₀ (𝒱 \ {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty}) ⊆ ⋃₀ (𝒰 \ K) :=
  subset_closure.trans (h.closure_sUnion_diff_subset h𝒱 hne)

/-- Zorn's lemma gives a maximal pairwise essentially disjoint subfamily of any predicate `P`
of admissible families. -/
theorem exists_max_essDisjoint {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) :
    ∃ 𝒜 : Set (Set (Set X)),
      (∀ 𝒰 ∈ 𝒜, P 𝒰) ∧ 𝒜.Pairwise EssDisjoint ∧
      ∀ 𝒱, P 𝒱 → ∃ 𝒰 ∈ 𝒜, ¬EssDisjoint 𝒰 𝒱 := by
  let S : Set (Set (Set (Set X))) :=
    {𝒜 | (∀ 𝒰 ∈ 𝒜, P 𝒰) ∧ 𝒜.Pairwise EssDisjoint}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → ∃ ub ∈ S, ∀ a ∈ c, a ⊆ ub := by
    intro c hcS hc
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun a ha ↦ subset_sUnion_of_mem ha⟩
    · rintro 𝒰 ⟨a, ha, hUa⟩
      exact (hcS ha).1 𝒰 hUa
    · rintro 𝒰 ⟨a, ha, hUa⟩ 𝒱 ⟨b, hb, hVb⟩ hne
      rcases hc.total ha hb with hab | hba
      · exact (hcS hb).2 (hab hUa) hVb hne
      · exact (hcS ha).2 hUa (hba hVb) hne
  obtain ⟨𝒜, h𝒜S, hmax⟩ := zorn_subset S hchain
  refine ⟨𝒜, h𝒜S.1, h𝒜S.2, fun 𝒱 hP𝒱 ↦ ?_⟩
  by_contra hnone
  push Not at hnone
  have hnotmem : 𝒱 ∉ 𝒜 := fun hmem ↦ (hP 𝒱 hP𝒱).not_essDisjoint_self (hnone 𝒱 hmem)
  have hins : insert 𝒱 𝒜 ∈ S := by
    refine ⟨?_, ?_⟩
    · intro 𝒰 h𝒰
      rcases mem_insert_iff.mp h𝒰 with rfl | h𝒰
      · exact hP𝒱
      · exact h𝒜S.1 𝒰 h𝒰
    · intro 𝒰 h𝒰 𝒲 h𝒲 hne
      rcases mem_insert_iff.mp h𝒰 with rfl | h𝒰'
      · rcases mem_insert_iff.mp h𝒲 with rfl | h𝒲'
        · exact (hne rfl).elim
        · exact (hnone 𝒲 h𝒲').symm
      · rcases mem_insert_iff.mp h𝒲 with rfl | h𝒲'
        · exact hnone 𝒰 h𝒰'
        · exact h𝒜S.2 h𝒰' h𝒲' hne
  exact hnotmem (hmax hins (subset_insert 𝒱 𝒜) (mem_insert 𝒱 𝒜))

/-- Chosen maximal pairwise essentially disjoint family for a predicate `P`. -/
noncomputable def maxFamily {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) : Set (Set (Set X)) :=
  (exists_max_essDisjoint P hP).choose

theorem maxFamily_mem {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) {𝒰 : Set (Set X)}
    (h : 𝒰 ∈ maxFamily P hP) : P 𝒰 :=
  (exists_max_essDisjoint P hP).choose_spec.1 𝒰 h

theorem maxFamily_pairwise {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) :
    (maxFamily P hP).Pairwise EssDisjoint :=
  (exists_max_essDisjoint P hP).choose_spec.2.1

theorem maxFamily_maximal {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) {𝒱 : Set (Set X)} (h𝒱 : P 𝒱) :
    ∃ 𝒰 ∈ maxFamily P hP, ¬EssDisjoint 𝒰 𝒱 :=
  (exists_max_essDisjoint P hP).choose_spec.2.2 𝒱 h𝒱

end Admissible

section Tree

noncomputable section

variable {X : Type} [TopologicalSpace X]

/-- Auxiliary recursive definition pairing level-`n` nodes with their underlying families. -/
noncomputable def NodePair (W : Set X) : ℕ → Σ T : Type, T → Set (Set X)
  | 0 => ⟨{𝒰 : Set (Set X) // 𝒰 ∈ maxFamily (IsAdmissible W) fun _ h ↦ h}, Subtype.val⟩
  | n + 1 =>
    let prev := NodePair W n
    ⟨Σ t : prev.1,
      {𝒱 : Set (Set X) //
        𝒱 ∈ maxFamily (fun 𝒱 ↦ IsAdmissible W 𝒱 ∧ RefinesOneToOne 𝒱 (prev.2 t))
          fun _ h ↦ h.1},
      fun s ↦ s.2.val⟩

/-- The `ω`-tree of maximal essentially disjoint admissible families over `W`. -/
abbrev Node (W : Set X) (n : ℕ) : Type := (NodePair W n).1

/-- The underlying admissible family of a node. -/
abbrev Node.family {W : Set X} {n : ℕ} (t : Node W n) : Set (Set X) := (NodePair W n).2 t

/-- Every tree node is an admissible family. -/
theorem Node.admissible {W : Set X} : {n : ℕ} → (t : Node W n) → IsAdmissible W t.family
  | 0, t => maxFamily_mem _ _ t.property
  | _ + 1, t => (maxFamily_mem _ _ t.2.property).1

/-- Every non-root node strictly refines its parent one-to-one. -/
theorem Node.refines_parent {W : Set X} {n : ℕ} (t : Node W (n + 1)) :
    RefinesOneToOne t.family (Node.family t.1) :=
  (maxFamily_mem _ _ t.2.property).2

/-- An infinite branch through the Simon–Tironi tree. -/
structure Branch (W : Set X) : Type where
  /-- The node at each level `n`. -/
  node : ∀ n : ℕ, Node W n
  /-- Parent compatibility across consecutive levels. -/
  compat : ∀ n : ℕ, (node (n + 1)).1 = node n

@[ext]
theorem Branch.ext {W : Set X} {f g : Branch W} (h : ∀ n, f.node n = g.node n) : f = g := by
  cases f; cases g; congr; funext n; exact h n

theorem Branch.node_eq_of_le {W : Set X} {f g : Branch W} {k n : ℕ} (hkn : k ≤ n)
    (hn : f.node n = g.node n) : f.node k = g.node k := by
  induction hkn with
  | refl => exact hn
  | @step m _ ih =>
    apply ih
    rw [← f.compat m, ← g.compat m, hn]

theorem Branch.refines_of_lt {W : Set X} (f : Branch W) {k n : ℕ} (hkn : k < n) :
    RefinesOneToOne (f.node n).family (f.node k).family := by
  induction n with
  | zero => exact (Nat.not_lt_zero k hkn).elim
  | succ m ih =>
    have hstep : RefinesOneToOne (f.node (m + 1)).family (f.node m).family := by
      simpa [f.compat m] using (f.node (m + 1)).refines_parent
    rcases Nat.lt_succ_iff_lt_or_eq.mp hkn with hlt | rfl
    · exact hstep.trans (ih hlt)
    · exact hstep

theorem Branch.sUnion_subset_of_le {W : Set X} (f : Branch W) {k n : ℕ} (hkn : k ≤ n) :
    ⋃₀ (f.node n).family ⊆ ⋃₀ (f.node k).family := by
  rcases eq_or_lt_of_le hkn with rfl | hlt
  · exact Subset.rfl
  · exact (f.refines_of_lt hlt).sUnion_subset

theorem Branch.essDisjoint_at_first_diff {W : Set X} {f g : Branch W} (hne : f ≠ g) :
    ∃ n : ℕ, f.node n ≠ g.node n ∧ (∀ k < n, f.node k = g.node k) ∧
      EssDisjoint (f.node n).family (g.node n).family := by
  classical
  have hex : ∃ n, f.node n ≠ g.node n := by
    by_contra hall
    push Not at hall
    exact hne (Branch.ext hall)
  let n := Nat.find hex
  have hn : f.node n ≠ g.node n := Nat.find_spec hex
  have hmin : ∀ k < n, f.node k = g.node k := fun k hk ↦ by
    by_contra h
    exact Nat.find_min hex hk h
  refine ⟨n, hn, hmin, ?_⟩
  cases hneq : n with
  | zero =>
    have hne0 : f.node 0 ≠ g.node 0 := hneq ▸ hn
    have hfam_ne : (f.node 0).family ≠ (g.node 0).family := fun h ↦ hne0 (Subtype.ext h)
    exact maxFamily_pairwise (IsAdmissible W) (fun _ h ↦ h) (f.node 0).property
      (g.node 0).property hfam_ne
  | succ m =>
    have hneS : f.node (m + 1) ≠ g.node (m + 1) := hneq ▸ hn
    have hlt : m < n := hneq ▸ Nat.lt_succ_self m
    have heq_m : f.node m = g.node m := hmin m hlt
    have hparent : (f.node (m + 1)).1 = (g.node (m + 1)).1 := by
      rw [f.compat m, g.compat m, heq_m]
    rcases hf : f.node (m + 1) with ⟨tf, vf⟩
    rcases hg : g.node (m + 1) with ⟨tg, vg⟩
    rw [hf, hg] at hparent hneS
    dsimp at hparent
    subst hparent
    have hne_val : vf.val ≠ vg.val := fun h ↦ hneS (congrArg (Sigma.mk tf) (Subtype.ext h))
    have hdisj := maxFamily_pairwise
      (fun 𝒱 ↦ IsAdmissible W 𝒱 ∧ RefinesOneToOne 𝒱 (Node.family tf)) (fun _ h ↦ h.1) vf.property
      vg.property hne_val
    simpa [Node.family, NodePair, hf, hg] using hdisj

/-- The underlying type of the Simon–Tironi extension. -/
abbrev Extension (W : Set X) : Type := X ⊕ Branch W

/-- A basic open neighborhood around a tree node `t : Node W n`, omitting a finite subfamily `K`. -/
def basicOpen {W : Set X} {n : ℕ} (t : Node W n) (K : Set (Set X)) : Set (Extension W) :=
  (Sum.inl '' ⋃₀ (t.family \ K)) ∪ (Sum.inr '' {g : Branch W | g.node n = t})

/-- The basis for the topology on `Extension W`. -/
def ExtensionBasis (W : Set X) : Set (Set (Extension W)) :=
  {S | ∃ U : Set X, IsOpen U ∧ S = Sum.inl '' U} ∪
    {S | ∃ (n : ℕ) (t : Node W n) (K : Set (Set X)), K.Finite ∧ S = basicOpen t K}

/-- The Simon–Tironi topology on `Extension W`. -/
@[instance_reducible]
def extensionTopology (W : Set X) : TopologicalSpace (Extension W) :=
  TopologicalSpace.generateFrom (ExtensionBasis W)

/-- In a regular space, every neighborhood of `x` contains the closure of an open neighborhood. -/
theorem exists_open_closure_subset {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {x : X} {S : Set X} (hS : S ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ S := by
  obtain ⟨F, ⟨hFnhds, hFclosed⟩, hFS⟩ := (closed_nhds_basis x).mem_iff.mp hS
  obtain ⟨V, hVF, hVo, hxV⟩ := mem_nhds_iff.mp hFnhds
  exact ⟨V, hVo, hxV, (closure_minimal hVF hFclosed).trans hFS⟩

theorem isTopologicalBasis_extensionBasis (W : Set X) :
    @IsTopologicalBasis (Extension W) (extensionTopology W) (ExtensionBasis W) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine ⟨?_, ?_, rfl⟩
  · rintro S₁ hS₁ S₂ hS₂ y ⟨hy₁, hy₂⟩
    cases y with
    | inl x =>
      have hopen : ∀ S ∈ ExtensionBasis W, IsOpen (Sum.inl ⁻¹' S : Set X) := by
        rintro S (⟨U, hU, rfl⟩ | ⟨n, t, K, _, rfl⟩)
        · simpa [preimage_image_eq _ Sum.inl_injective] using hU
        · have heq : Sum.inl ⁻¹' basicOpen t K = ⋃₀ (t.family \ K) := by
            ext z
            simp [basicOpen, mem_sUnion]
          rw [heq]
          exact isOpen_sUnion fun U hU ↦ (t.admissible.2.2.1 U hU.1).1
      let U : Set X := (Sum.inl ⁻¹' S₁) ∩ (Sum.inl ⁻¹' S₂)
      refine ⟨Sum.inl '' U, Or.inl ⟨U, (hopen S₁ hS₁).inter (hopen S₂ hS₂), rfl⟩,
        ⟨x, ⟨hy₁, hy₂⟩, rfl⟩, ?_⟩
      rintro _ ⟨z, ⟨hz₁, hz₂⟩, rfl⟩
      exact ⟨hz₁, hz₂⟩
    | inr g =>
      have hmem : ∀ S ∈ ExtensionBasis W, Sum.inr g ∈ S →
          ∃ (n : ℕ) (K : Set (Set X)), K.Finite ∧ S = basicOpen (g.node n) K := by
        rintro S (⟨U, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩) hgS
        · rcases hgS with ⟨x, _, hx⟩
          exact (Sum.inl_ne_inr hx).elim
        · rcases hgS with ⟨x, _, hx⟩ | ⟨g', hg't, hg'eq⟩
          · exact (Sum.inl_ne_inr hx).elim
          · cases Sum.inr.inj hg'eq
            subst hg't
            exact ⟨n, K, hK, rfl⟩
      obtain ⟨n₁, K₁, hK₁, rfl⟩ := hmem S₁ hS₁ hy₁
      obtain ⟨n₂, K₂, hK₂, rfl⟩ := hmem S₂ hS₂ hy₂
      have hle_case : ∀ (a b : ℕ) (Ka Kb : Set (Set X)), a ≤ b → Ka.Finite → Kb.Finite →
          ∃ K' : Set (Set X), K'.Finite ∧
            basicOpen (g.node b) K' ⊆ basicOpen (g.node a) Ka ∩ basicOpen (g.node b) Kb := by
        intro a b Ka Kb hab hKa hKb
        rcases eq_or_lt_of_le hab with rfl | hlt
        · refine ⟨Ka ∪ Kb, hKa.union hKb, ?_⟩
          rintro z (⟨x, ⟨U, ⟨hU, hUn⟩, hxU⟩, rfl⟩ | ⟨h, hhn, rfl⟩)
          · exact ⟨Or.inl ⟨x, ⟨U, ⟨hU, fun h ↦ hUn (Or.inl h)⟩, hxU⟩, rfl⟩,
              Or.inl ⟨x, ⟨U, ⟨hU, fun h ↦ hUn (Or.inr h)⟩, hxU⟩, rfl⟩⟩
          · exact ⟨Or.inr ⟨h, hhn, rfl⟩, Or.inr ⟨h, hhn, rfl⟩⟩
        · have href : RefinesOneToOne (g.node b).family (g.node a).family := g.refines_of_lt hlt
          let Ka' := Ka ∩ (g.node a).family
          let M := {V ∈ (g.node b).family | (V ∩ ⋃₀ Ka').Nonempty}
          have hMfin : M.Finite := href.finite_meeting (hKa.inter_of_left _) inter_subset_right
          refine ⟨Kb ∪ M, hKb.union hMfin, ?_⟩
          rintro z (⟨x, ⟨V, ⟨hV, hVn⟩, hxV⟩, rfl⟩ | ⟨h, hhn, rfl⟩)
          · refine ⟨Or.inl ⟨x, ?_, rfl⟩, Or.inl ⟨x, ⟨V, ⟨hV, fun h ↦ hVn (Or.inl h)⟩, hxV⟩, rfl⟩⟩
            obtain ⟨U, hU, hVU⟩ := href.1 V hV
            refine ⟨U, ⟨hU, fun hUKa ↦ hVn (Or.inr ⟨hV, x, hxV, U, ⟨hUKa, hU⟩,
              hVU (subset_closure hxV)⟩)⟩, hVU (subset_closure hxV)⟩
          · exact ⟨Or.inr ⟨h, g.node_eq_of_le hab hhn.symm |>.symm, rfl⟩,
              Or.inr ⟨h, hhn, rfl⟩⟩
      rcases le_total n₁ n₂ with h | h
      · obtain ⟨K', hK', hsub⟩ := hle_case n₁ n₂ K₁ K₂ h hK₁ hK₂
        exact ⟨basicOpen (g.node n₂) K', Or.inr ⟨n₂, g.node n₂, K', hK', rfl⟩,
          Or.inr ⟨g, rfl, rfl⟩, hsub⟩
      · obtain ⟨K', hK', hsub⟩ := hle_case n₂ n₁ K₂ K₁ h hK₂ hK₁
        exact ⟨basicOpen (g.node n₁) K', Or.inr ⟨n₁, g.node n₁, K', hK', rfl⟩,
          Or.inr ⟨g, rfl, rfl⟩, by rw [inter_comm]; exact hsub⟩
  · ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    cases y with
    | inl x => exact ⟨Sum.inl '' univ, Or.inl ⟨univ, isOpen_univ, rfl⟩, ⟨x, mem_univ x, rfl⟩⟩
    | inr g => exact ⟨basicOpen (g.node 0) ∅, Or.inr ⟨0, g.node 0, ∅, finite_empty, rfl⟩,
        Or.inr ⟨g, rfl, rfl⟩⟩

theorem isOpen_inl_image (W : Set X) {U : Set X} (hU : IsOpen U) :
    @IsOpen (Extension W) (extensionTopology W) (Sum.inl '' U) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  exact (isTopologicalBasis_extensionBasis W).isOpen (Or.inl ⟨U, hU, rfl⟩)

theorem isOpen_basicOpen (W : Set X) {n : ℕ} (t : Node W n) {K : Set (Set X)} (hK : K.Finite) :
    @IsOpen (Extension W) (extensionTopology W) (basicOpen t K) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  exact (isTopologicalBasis_extensionBasis W).isOpen (Or.inr ⟨n, t, K, hK, rfl⟩)

theorem isOpenEmbedding_inl (W : Set X) :
    @Topology.IsOpenEmbedding X (Extension W) _ (extensionTopology W) Sum.inl := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine ⟨⟨⟨?_⟩, Sum.inl_injective⟩, image_univ ▸ isOpen_inl_image W isOpen_univ⟩
  ext U
  simp only [isOpen_induced_iff]
  constructor
  · intro hU
    exact ⟨Sum.inl '' U, isOpen_inl_image W hU, preimage_image_eq U Sum.inl_injective⟩
  · rintro ⟨V, hV, rfl⟩
    rw [(isTopologicalBasis_extensionBasis W).isOpen_iff] at hV
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨S, hS, hxS, hSV⟩ := hV (Sum.inl x) hx
    rcases hS with ⟨O, hO, rfl⟩ | ⟨n, t, K, _, rfl⟩
    · rcases hxS with ⟨x', hx'O, hx'eq⟩
      cases Sum.inl.inj hx'eq
      refine ⟨O, fun z hz ↦ hSV ⟨z, hz, rfl⟩, hO, hx'O⟩
    · rcases hxS with ⟨x', hx'U, hx'eq⟩ | ⟨g, _, hg⟩
      · cases Sum.inl.inj hx'eq
        refine ⟨⋃₀ (t.family \ K), fun z hz ↦ hSV (Or.inl ⟨z, hz, rfl⟩),
          isOpen_sUnion fun A hA ↦ (t.admissible.2.2.1 A hA.1).1, hx'U⟩
      · exact (Sum.inr_ne_inl hg).elim

theorem dense_range_inl (W : Set X) :
    @Dense (Extension W) (extensionTopology W) (range (Sum.inl : X → Extension W)) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  rw [(isTopologicalBasis_extensionBasis W).dense_iff]
  rintro S hS ⟨y, hyS⟩
  rcases hS with ⟨U, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩
  · rcases hyS with ⟨x, hxU, rfl⟩
    exact ⟨Sum.inl x, ⟨x, hxU, rfl⟩, ⟨x, rfl⟩⟩
  · have hinf : (t.family \ K).Infinite := t.admissible.2.1.sdiff hK
    obtain ⟨U, hU⟩ := hinf.nonempty
    obtain ⟨x, hxU⟩ := (t.admissible.2.2.1 U hU.1).2.1
    exact ⟨Sum.inl x, Or.inl ⟨x, ⟨U, hU, hxU⟩, rfl⟩, ⟨x, rfl⟩⟩

theorem t1Space_extension (W : Set X) [T1Space X] :
    @T1Space (Extension W) (extensionTopology W) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine ⟨fun y ↦ isOpen_compl_iff.mp ?_⟩
  rw [isOpen_iff_forall_mem_open]
  intro z hzy
  cases y with
  | inl x =>
    cases z with
    | inl x' =>
      have hne : x' ≠ x := fun h ↦ hzy (congrArg Sum.inl h)
      refine ⟨Sum.inl '' ({x}ᶜ : Set X), ?_, isOpen_inl_image W isClosed_singleton.isOpen_compl,
        ⟨x', hne, rfl⟩⟩
      rintro _ ⟨w, hw, rfl⟩ hwx
      exact hw (Sum.inl.inj hwx)
    | inr g =>
      let K : Set (Set X) := {U ∈ (g.node 0).family | x ∈ U}
      have hKsub : K.Subsingleton := by
        intro U hU V hV
        by_contra hne
        exact Set.disjoint_left.mp ((g.node 0).admissible.2.2.2.pairwiseDisjoint hU.1 hV.1 hne)
          hU.2 hV.2
      refine ⟨basicOpen (g.node 0) K, ?_, isOpen_basicOpen W (g.node 0) hKsub.finite,
        Or.inr ⟨g, rfl, rfl⟩⟩
      rintro w hw rfl
      rcases hw with ⟨x', ⟨U, ⟨hU, hUnK⟩, hx'U⟩, hx'eq⟩ | ⟨h, _, heq⟩
      · cases Sum.inl.inj hx'eq
        exact hUnK ⟨hU, hx'U⟩
      · exact Sum.inr_ne_inl heq
  | inr f =>
    cases z with
    | inl x' =>
      refine ⟨Sum.inl '' univ, ?_, isOpen_inl_image W isOpen_univ, ⟨x', mem_univ x', rfl⟩⟩
      rintro _ ⟨w, _, rfl⟩ hwf
      exact Sum.inl_ne_inr hwf
    | inr g =>
      have hne : g ≠ f := fun h ↦ hzy (congrArg Sum.inr h)
      obtain ⟨n, hgn, _, _⟩ := Branch.essDisjoint_at_first_diff hne
      refine ⟨basicOpen (g.node n) ∅, ?_, isOpen_basicOpen W (g.node n) finite_empty,
        Or.inr ⟨g, rfl, rfl⟩⟩
      rintro w hw rfl
      rcases hw with ⟨x', _, hx'⟩ | ⟨h, hhn, heq⟩
      · exact Sum.inl_ne_inr hx'
      · cases Sum.inr.inj heq
        exact hgn hhn.symm

theorem regularSpace_extension (W : Set X) [RegularSpace X] [LocallyCompactSpace X] :
    @RegularSpace (Extension W) (extensionTopology W) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun y S hS ↦ ?_
  obtain ⟨B, hB, hyB, hBS⟩ := (isTopologicalBasis_extensionBasis W).mem_nhds_iff.mp hS
  cases y with
  | inl x =>
    have hU : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Sum.inl '' U ⊆ B := by
      rcases hB with ⟨U, hUo, rfl⟩ | ⟨n, t, K, _, rfl⟩
      · rcases hyB with ⟨x', hx'U, hx'eq⟩
        cases Sum.inl.inj hx'eq
        exact ⟨U, hUo, hx'U, Subset.rfl⟩
      · rcases hyB with ⟨x', hx'U, hx'eq⟩ | ⟨g, _, heq⟩
        · cases Sum.inl.inj hx'eq
          exact ⟨⋃₀ (t.family \ K), isOpen_sUnion fun A hA ↦ (t.admissible.2.2.1 A hA.1).1,
            hx'U, by rintro _ ⟨z, hz, rfl⟩; exact Or.inl ⟨z, hz, rfl⟩⟩
        · exact (Sum.inr_ne_inl heq).elim
    obtain ⟨U, hUo, hxU, hUB⟩ := hU
    obtain ⟨C, hCc, hxC, hCU⟩ := exists_compact_subset hUo hxU
    obtain ⟨V, hVo, hxV, hVC⟩ := exists_open_closure_subset (mem_nhds_iff.mpr
      ⟨interior C, interior_subset, isOpen_interior, hxC⟩)
    have hclC : IsCompact (closure V) := hCc.of_isClosed_subset isClosed_closure hVC
    have hcl_sub : closure (Sum.inl '' V : Set (Extension W)) ⊆ Sum.inl '' closure V := by
      intro z hz
      cases z with
      | inl x' =>
        refine ⟨x', mem_closure_iff.mpr fun O hO hx'O ↦ ?_, rfl⟩
        obtain ⟨w, hwO, x'', hx''V, rfl⟩ :=
          mem_closure_iff.mp hz (Sum.inl '' O) (isOpen_inl_image W hO) ⟨x', hx'O, rfl⟩
        rcases hwO with ⟨x''', hx'''O, heq⟩
        cases Sum.inl.inj heq
        exact ⟨x'', hx'''O, hx''V⟩
      | inr g =>
        exfalso
        let K : Set (Set X) := {A ∈ (g.node 0).family | (closure V ∩ A).Nonempty}
        have hKfin : K.Finite := (g.node 0).admissible.2.2.2.finite_inter_compact hclC
        obtain ⟨w, hwO, x'', hx''V, rfl⟩ :=
          mem_closure_iff.mp hz (basicOpen (g.node 0) K)
            (isOpen_basicOpen W (g.node 0) hKfin) (Or.inr ⟨g, rfl, rfl⟩)
        rcases hwO with ⟨x''', ⟨A, ⟨hA, hAnK⟩, hx'''A⟩, heq⟩ | ⟨h, _, heq⟩
        · cases Sum.inl.inj heq
          exact hAnK ⟨hA, x'', subset_closure hx''V, hx'''A⟩
        · exact Sum.inr_ne_inl heq
    refine ⟨closure (Sum.inl '' V : Set (Extension W)),
      mem_of_superset ((isOpen_inl_image W hVo).mem_nhds ⟨x, hxV, rfl⟩) subset_closure,
      isClosed_closure, ?_⟩
    exact hcl_sub.trans ((image_mono (hVC.trans hCU)).trans (hUB.trans hBS))
  | inr f =>
    have hfB : ∃ (n : ℕ) (K : Set (Set X)), K.Finite ∧ B = basicOpen (f.node n) K := by
      rcases hB with ⟨U, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩
      · rcases hyB with ⟨x', _, heq⟩
        exact (Sum.inl_ne_inr heq).elim
      · rcases hyB with ⟨x', _, heq⟩ | ⟨g, hgt, heq⟩
        · exact (Sum.inl_ne_inr heq).elim
        · cases Sum.inr.inj heq
          subst hgt
          exact ⟨n, K, hK, rfl⟩
    obtain ⟨n, K, hK, rfl⟩ := hfB
    have href : RefinesOneToOne (f.node (n + 1)).family (f.node n).family :=
      f.refines_of_lt (Nat.lt_succ_self n)
    let K' : Set (Set X) :=
      {V ∈ (f.node (n + 1)).family | (V ∩ ⋃₀ (K ∩ (f.node n).family)).Nonempty}
    have hK'fin : K'.Finite :=
      href.finite_meeting (hK.inter_of_left _) inter_subset_right
    have hcl_sub : closure (basicOpen (f.node (n + 1)) K') ⊆ basicOpen (f.node n) K := by
      intro z hz
      cases z with
      | inl x =>
        refine Or.inl ⟨x, ?_, rfl⟩
        have hxcl : x ∈ closure (⋃₀ ((f.node (n + 1)).family \ K')) := by
          rw [mem_closure_iff]
          intro O hO hxO
          obtain ⟨w, hwO, hwB⟩ :=
            mem_closure_iff.mp hz (Sum.inl '' O) (isOpen_inl_image W hO) ⟨x, hxO, rfl⟩
          rcases hwO with ⟨x', hx'O, rfl⟩
          rcases hwB with ⟨x'', hx''U, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact ⟨x', hx'O, hx''U⟩
          · exact (Sum.inr_ne_inl heq).elim
        have hsub := href.closure_sUnion_diff_subset (f.node (n + 1)).admissible.2.2.2
          (fun V hV ↦ ((f.node (n + 1)).admissible.2.2.1 V hV).2.1)
          (K := K ∩ (f.node n).family) hxcl
        rcases hsub with ⟨U, ⟨hU, hUn⟩, hxU⟩
        exact ⟨U, ⟨hU, fun hUK ↦ hUn ⟨hUK, hU⟩⟩, hxU⟩
      | inr g =>
        by_cases hgn : g.node (n + 1) = f.node (n + 1)
        · exact Or.inr ⟨g, (g.node_eq_of_le (Nat.le_succ n) hgn), rfl⟩
        · exfalso
          have hne : g ≠ f := fun h ↦ hgn (h ▸ rfl)
          obtain ⟨m, hgm, hmin, hdisj⟩ := Branch.essDisjoint_at_first_diff hne
          have hmle : m ≤ n + 1 := by
            by_contra hlt
            exact hgn (hmin (n + 1) (Nat.lt_of_not_ge hlt))
          let Kg : Set (Set X) :=
            {A ∈ (g.node m).family | (A ∩ ⋃₀ (f.node m).family).Nonempty}
          have hKgfin : Kg.Finite := hdisj.1
          obtain ⟨w, hwG, hwF⟩ := mem_closure_iff.mp hz (basicOpen (g.node m) Kg)
            (isOpen_basicOpen W (g.node m) hKgfin) (Or.inr ⟨g, rfl, rfl⟩)
          rcases hwG with ⟨x, ⟨A, ⟨hA, hAnK⟩, hxA⟩, rfl⟩ | ⟨h, hhm, rfl⟩
          · rcases hwF with ⟨x', hx'F, heq⟩ | ⟨h, _, heq⟩
            · cases Sum.inl.inj heq
              have hxm : x ∈ ⋃₀ (f.node m).family :=
                f.sUnion_subset_of_le hmle (sUnion_mono sdiff_subset hx'F)
              exact hAnK ⟨hA, x, hxA, hxm⟩
            · exact Sum.inr_ne_inl heq
          · rcases hwF with ⟨x', _, heq⟩ | ⟨h', h'n, heq⟩
            · exact Sum.inl_ne_inr heq
            · cases Sum.inr.inj heq
              exact hgm (hhm.symm.trans (Branch.node_eq_of_le hmle h'n))
    refine ⟨closure (basicOpen (f.node (n + 1)) K'),
      mem_of_superset ((isOpen_basicOpen W (f.node (n + 1)) hK'fin).mem_nhds
        (Or.inr ⟨f, rfl, rfl⟩)) subset_closure,
      isClosed_closure, hcl_sub.trans hBS⟩

/-- Developability of `Extension W` from a monotone development of `X` and an exhaustion of `W`
by open sets with compact closure. -/
theorem developable_extension {W : Set X} (Wseq : ℕ → Set X)
    (hWopen : ∀ n, IsOpen (Wseq n))
    (hWcomp : ∀ n, IsCompact (closure (Wseq n)))
    (hWeq : W = ⋃ n, Wseq n)
    (𝒢 : ℕ → Set (Set X))
    (hcov : ∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ)
    (hmono : ∀ ⦃m n : ℕ⦄, m ≤ n → ∀ x : X, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ ⋃₀ {V ∈ 𝒢 m | x ∈ V})
    (hdev : ∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ U) :
    let _ : TopologicalSpace (Extension W) := extensionTopology W
    ∃ ℋ : ℕ → Set (Set (Extension W)),
      (∀ n, (∀ U ∈ ℋ n, IsOpen U) ∧ ⋃₀ ℋ n = univ) ∧
      (∀ y U, IsOpen U → y ∈ U → ∃ n, ⋃₀ {V ∈ ℋ n | y ∈ V} ⊆ U) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  let C : ℕ → Set X := fun n ↦ ⋃ m ≤ n, closure (Wseq m)
  have hCcomp : ∀ n, IsCompact (C n) := fun n ↦
    (finite_le_nat n).isCompact_biUnion fun m _ ↦ hWcomp m
  let F : ∀ {n : ℕ}, Node W n → Set (Set X) :=
    fun {n} t ↦ {U ∈ t.family | (C n ∩ U).Nonempty}
  have hFfin : ∀ {n : ℕ} (t : Node W n), (F t).Finite := fun {n} t ↦
    t.admissible.2.2.2.finite_inter_compact (hCcomp n)
  let ℋ : ℕ → Set (Set (Extension W)) := fun n ↦
    {S | ∃ G ∈ 𝒢 n, S = Sum.inl '' G} ∪ {S | ∃ t : Node W n, S = basicOpen t (F t)}
  refine ⟨ℋ, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro S (⟨G, hG, rfl⟩ | ⟨t, rfl⟩)
      · exact isOpen_inl_image W ((hcov n).1 G hG)
      · exact isOpen_basicOpen W t (hFfin t)
    · ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      cases y with
      | inl x =>
        have hx : x ∈ ⋃₀ 𝒢 n := (hcov n).2 ▸ mem_univ x
        obtain ⟨G, hG, hxG⟩ := hx
        exact ⟨Sum.inl '' G, Or.inl ⟨G, hG, rfl⟩, ⟨x, hxG, rfl⟩⟩
      | inr f =>
        exact ⟨basicOpen (f.node n) (F (f.node n)), Or.inr ⟨f.node n, rfl⟩, Or.inr ⟨f, rfl, rfl⟩⟩
  · intro y U hUo hyU
    obtain ⟨B, hB, hyB, hBU⟩ := (isTopologicalBasis_extensionBasis W).isOpen_iff.mp hUo y hyU
    cases y with
    | inl x =>
      have hOx : ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ Sum.inl '' O ⊆ B := by
        rcases hB with ⟨O, hOo, rfl⟩ | ⟨n, t, K, _, rfl⟩
        · rcases hyB with ⟨x', hx'O, heq⟩
          cases Sum.inl.inj heq
          exact ⟨O, hOo, hx'O, Subset.rfl⟩
        · rcases hyB with ⟨x', hx'O, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact ⟨⋃₀ (t.family \ K), isOpen_sUnion fun A hA ↦ (t.admissible.2.2.1 A hA.1).1,
              hx'O, by rintro _ ⟨z, hz, rfl⟩; exact Or.inl ⟨z, hz, rfl⟩⟩
          · exact (Sum.inr_ne_inl heq).elim
      obtain ⟨O, hOo, hxO, hOB⟩ := hOx
      obtain ⟨n₀, hn₀⟩ := hdev x O hOo hxO
      have havoid : ∃ m : ℕ, ∀ n ≥ m, ∀ t : Node W n, Sum.inl x ∉ basicOpen t (F t) := by
        by_cases hxW : x ∈ W
        · rw [hWeq] at hxW
          obtain ⟨m, hxm⟩ := mem_iUnion.mp hxW
          refine ⟨m, fun n hmn t hmem ↦ ?_⟩
          rcases hmem with ⟨x', ⟨A, ⟨hA, hAnF⟩, hx'A⟩, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact hAnF ⟨hA, x, mem_iUnion₂.mpr ⟨m, hmn, subset_closure hxm⟩, hx'A⟩
          · exact Sum.inr_ne_inl heq
        · refine ⟨0, fun n _ t hmem ↦ ?_⟩
          rcases hmem with ⟨x', ⟨A, ⟨hA, _⟩, hx'A⟩, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact hxW ((t.admissible.2.2.1 A hA).2.2.2 (subset_closure hx'A))
          · exact Sum.inr_ne_inl heq
      obtain ⟨m, hm⟩ := havoid
      let N := max n₀ m
      refine ⟨N, ?_⟩
      rintro z ⟨S, ⟨hSℋ, hxS⟩, hzS⟩
      apply hBU
      rcases hSℋ with ⟨G, hG, rfl⟩ | ⟨t, rfl⟩
      · rcases hxS with ⟨x', hx'G, heq⟩
        cases Sum.inl.inj heq
        rcases hzS with ⟨z', hz'G, rfl⟩
        exact hOB ⟨z', hn₀ (hmono (le_max_left n₀ m) x ⟨G, ⟨hG, hx'G⟩, hz'G⟩), rfl⟩
      · exact (hm N (le_max_right n₀ m) t hxS).elim
    | inr f =>
      have hfB : ∃ (k : ℕ) (K : Set (Set X)), K.Finite ∧ B = basicOpen (f.node k) K := by
        rcases hB with ⟨O, _, rfl⟩ | ⟨k, t, K, hK, rfl⟩
        · rcases hyB with ⟨x', _, heq⟩
          exact (Sum.inl_ne_inr heq).elim
        · rcases hyB with ⟨x', _, heq⟩ | ⟨g, hgt, heq⟩
          · exact (Sum.inl_ne_inr heq).elim
          · cases Sum.inr.inj heq
            subst hgt
            exact ⟨k, K, hK, rfl⟩
      obtain ⟨k, K, hK, rfl⟩ := hfB
      let Kf := K ∩ (f.node k).family
      have hKf_fin : Kf.Finite := hK.inter_of_left _
      have hKf_comp : IsCompact (⋃ A ∈ Kf, closure A) :=
        hKf_fin.isCompact_biUnion fun A hA ↦ ((f.node k).admissible.2.2.1 A hA.2).2.2.1
      have hKf_sub : (⋃ A ∈ Kf, closure A) ⊆ ⋃ m, Wseq m := by
        rw [← hWeq]
        exact iUnion₂_subset fun A hA ↦ ((f.node k).admissible.2.2.1 A hA.2).2.2.2
      obtain ⟨t, ht⟩ := hKf_comp.elim_finite_subcover Wseq hWopen hKf_sub
      let N := max (k + 1) (t.sup id)
      have hkN : k < N := lt_of_lt_of_le (Nat.lt_succ_self k) (le_max_left _ _)
      have htN : ∀ m ∈ t, m ≤ N := fun m hm ↦
        (Finset.le_sup (f := id) hm).trans (le_max_right _ _)
      refine ⟨N, ?_⟩
      rintro z ⟨S, ⟨hSℋ, hfS⟩, hzS⟩
      apply hBU
      rcases hSℋ with ⟨G, _, rfl⟩ | ⟨s, rfl⟩
      · rcases hfS with ⟨x', _, heq⟩
        exact (Sum.inl_ne_inr heq).elim
      · rcases hfS with ⟨x', _, heq⟩ | ⟨g, hgs, heq⟩
        · exact (Sum.inl_ne_inr heq).elim
        · cases Sum.inr.inj heq
          subst hgs
          rcases hzS with ⟨x, ⟨V, ⟨hV, hVnF⟩, hxV⟩, rfl⟩ | ⟨h, hhn, rfl⟩
          · refine Or.inl ⟨x, ?_, rfl⟩
            have href := f.refines_of_lt hkN
            obtain ⟨A, hA, hVA⟩ := href.1 V hV
            refine ⟨A, ⟨hA, fun hAK ↦ ?_⟩, hVA (subset_closure hxV)⟩
            have hxcl : x ∈ ⋃ A' ∈ Kf, closure A' :=
              mem_iUnion₂.mpr ⟨A, ⟨hAK, hA⟩, subset_closure (hVA (subset_closure hxV))⟩
            obtain ⟨m, hmt, hxm⟩ := mem_iUnion₂.mp (ht hxcl)
            exact hVnF ⟨hV, x, mem_iUnion₂.mpr ⟨m, htN m hmt, subset_closure hxm⟩, hxV⟩
          · exact Or.inr ⟨h, Branch.node_eq_of_le hkN.le hhn, rfl⟩

/-- Every countably infinite discrete family of nonempty open sets in `Extension W` is impossible,
so `Extension W` is feebly compact (and hence pseudocompact). -/
theorem not_exists_infinite_discrete_open {W : Set X} [RegularSpace X] [LocallyCompactSpace X]
    (hWopen : IsOpen W) (hWdense : Dense W) :
    let _ : TopologicalSpace (Extension W) := extensionTopology W
    ¬∃ D : ℕ → Set (Extension W),
      (∀ k, IsOpen (D k) ∧ (D k).Nonempty) ∧
      (∀ y : Extension W, ∃ N ∈ 𝓝 y, {k : ℕ | (N ∩ D k).Nonempty}.Subsingleton) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  dsimp only
  rintro ⟨D, hD, hDdisc⟩
  have hstep : ∀ k : ℕ, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ IsCompact (closure V) ∧
      closure V ⊆ W ∧ Sum.inl '' V ⊆ D k := by
    intro k
    have hDne : (D k ∩ (Sum.inl '' W)).Nonempty := by
      have hW'dense : Dense (Sum.inl '' W : Set (Extension W)) := by
        rw [dense_iff_closure_eq]
        have h1 : range (Sum.inl : X → Extension W) ⊆ closure (Sum.inl '' W) := by
          rintro _ ⟨x, rfl⟩
          rw [mem_closure_iff]
          intro O hO hxO
          have hpre : IsOpen (Sum.inl ⁻¹' O : Set X) :=
            (isOpenEmbedding_inl W).continuous.isOpen_preimage O hO
          obtain ⟨w, hwO, hwW⟩ := hWdense.inter_open_nonempty (Sum.inl ⁻¹' O) hpre ⟨x, hxO⟩
          exact ⟨Sum.inl w, hwO, w, hwW, rfl⟩
        exact eq_univ_of_subset (closure_minimal h1 isClosed_closure |>.trans Subset.rfl)
          ((dense_range_inl W).closure_eq ▸ rfl)
      exact hW'dense.inter_open_nonempty (D k) (hD k).1 (hD k).2
    obtain ⟨_, hxD, x, hxW, rfl⟩ := hDne
    have hO : IsOpen (Sum.inl ⁻¹' D k ∩ W) :=
      ((isOpenEmbedding_inl W).continuous.isOpen_preimage _ (hD k).1).inter hWopen
    obtain ⟨C, hCc, hxC, hCO⟩ := exists_compact_subset hO ⟨hxD, hxW⟩
    obtain ⟨V, hVo, hxV, hVC⟩ := exists_open_closure_subset
      (mem_nhds_iff.mpr ⟨interior C, interior_subset, isOpen_interior, hxC⟩)
    exact ⟨V, hVo, ⟨x, hxV⟩, hCc.of_isClosed_subset isClosed_closure hVC,
      (hVC.trans hCO).trans inter_subset_right,
      by rintro _ ⟨z, hz, rfl⟩; exact (hCO (hVC (subset_closure hz))).1⟩
  choose V hVo hVne hVc hVW hVD using hstep
  have hVinj : Function.Injective V := by
    intro i j hij
    obtain ⟨x, hx⟩ := hVne i
    obtain ⟨N, hN, hsub⟩ := hDdisc (Sum.inl x)
    have hxN : Sum.inl x ∈ N := mem_of_mem_nhds hN
    exact hsub ⟨Sum.inl x, hxN, hVD i ⟨x, hx, rfl⟩⟩
      ⟨Sum.inl x, hxN, hVD j ⟨x, hij ▸ hx, rfl⟩⟩
  let 𝒱 : Set (Set X) := range V
  have h𝒱adm : IsAdmissible W 𝒱 := by
    refine ⟨countable_range V, infinite_range_of_injective hVinj, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact ⟨hVo k, hVne k, hVc k, hVW k⟩
    · intro x
      obtain ⟨N, hN, hsub⟩ := hDdisc (Sum.inl x)
      refine ⟨Sum.inl ⁻¹' N,
        (isOpenEmbedding_inl W).continuous.continuousAt.preimage_mem_nhds hN, ?_⟩
      rintro _ ⟨⟨i, rfl⟩, a, haN, haVi⟩ _ ⟨⟨j, rfl⟩, b, hbN, hbVj⟩
      have hij : i = j :=
        hsub ⟨Sum.inl a, haN, hVD i ⟨a, haVi, rfl⟩⟩ ⟨Sum.inl b, hbN, hVD j ⟨b, hbVj, rfl⟩⟩
      rw [hij]
  -- Helper: given a node `t` whose family is not essentially disjoint from `𝒱`, find a child
  -- of `t` whose family is also not essentially disjoint from `𝒱`.
  have hnext : ∀ {n : ℕ} (t : Node W n), ¬EssDisjoint t.family 𝒱 →
      ∃ s : Node W (n + 1), s.1 = t ∧ ¬EssDisjoint s.family 𝒱 := by
    intro n t hnot
    have hinf : {U ∈ t.family | (U ∩ ⋃₀ 𝒱).Nonempty}.Infinite := by
      intro hfin
      exact hnot ((t.admissible.essDisjoint_iff_left h𝒱adm).mpr hfin)
    let emb := hinf.natEmbedding
    let U : ℕ → Set X := fun k ↦ (emb k).val
    have hUmem : ∀ k, U k ∈ t.family := fun k ↦ (emb k).property.1
    have hUmeet : ∀ k, (U k ∩ ⋃₀ 𝒱).Nonempty := fun k ↦ (emb k).property.2
    have hUinj : Function.Injective U := fun i j hij ↦ emb.injective (Subtype.ext hij)
    have hMstep : ∀ k : ℕ, ∃ M : Set X, IsOpen M ∧ M.Nonempty ∧
        closure M ⊆ U k ∧ M ⊆ ⋃₀ 𝒱 := by
      intro k
      obtain ⟨x, hxU, A, hA, hxA⟩ := hUmeet k
      have hopen : IsOpen (U k ∩ A) :=
        (t.admissible.2.2.1 (U k) (hUmem k)).1.inter (h𝒱adm.2.2.1 A hA).1
      obtain ⟨M, hMo, hxM, hMcl⟩ := exists_open_closure_subset (hopen.mem_nhds ⟨hxU, hxA⟩)
      exact ⟨M, hMo, ⟨x, hxM⟩, hMcl.trans inter_subset_left,
        (subset_closure.trans (hMcl.trans inter_subset_right)).trans (subset_sUnion_of_mem hA)⟩
    choose M hMo hMne hMcl hM𝒱 using hMstep
    have hMinj : Function.Injective M := by
      intro i j hij
      obtain ⟨x, hx⟩ := hMne i
      have hxUi : x ∈ U i := hMcl i (subset_closure hx)
      have hxUj : x ∈ U j := hMcl j (subset_closure (hij ▸ hx))
      apply hUinj
      by_contra hne
      exact Set.disjoint_left.mp
        (t.admissible.2.2.2.pairwiseDisjoint (hUmem i) (hUmem j) hne) hxUi hxUj
    let ℳ : Set (Set X) := range M
    have hℳadm : IsAdmissible W ℳ := by
      refine ⟨countable_range M, infinite_range_of_injective hMinj, ?_, ?_⟩
      · rintro _ ⟨k, rfl⟩
        have hUk := t.admissible.2.2.1 (U k) (hUmem k)
        exact ⟨hMo k, hMne k,
          hUk.2.2.1.of_isClosed_subset isClosed_closure (hMcl k |>.trans subset_closure),
          (hMcl k |>.trans subset_closure).trans hUk.2.2.2⟩
      · intro x
        obtain ⟨N, hN, hsub⟩ := t.admissible.2.2.2 x
        refine ⟨N, hN, ?_⟩
        rintro _ ⟨⟨i, rfl⟩, a, haN, haMi⟩ _ ⟨⟨j, rfl⟩, b, hbN, hbMj⟩
        have hUeq : U i = U j :=
          hsub ⟨hUmem i, a, haN, hMcl i (subset_closure haMi)⟩
            ⟨hUmem j, b, hbN, hMcl j (subset_closure hbMj)⟩
        rw [hUinj hUeq]
    have hℳref : RefinesOneToOne ℳ t.family := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨k, rfl⟩
        exact ⟨U k, hUmem k, hMcl k⟩
      · intro A hA
        rintro _ ⟨⟨i, rfl⟩, a, haMi, haA⟩ _ ⟨⟨j, rfl⟩, b, hbMj, hbA⟩
        have h1 : U i = A := by
          by_contra hne
          exact Set.disjoint_left.mp
            (t.admissible.2.2.2.pairwiseDisjoint (hUmem i) hA hne)
            (hMcl i (subset_closure haMi)) haA
        have h2 : U j = A := by
          by_contra hne
          exact Set.disjoint_left.mp
            (t.admissible.2.2.2.pairwiseDisjoint (hUmem j) hA hne)
            (hMcl j (subset_closure hbMj)) hbA
        rw [hUinj (h1.trans h2.symm)]
    obtain ⟨𝒮, h𝒮mem, h𝒮not⟩ := maxFamily_maximal
      (fun 𝒲 ↦ IsAdmissible W 𝒲 ∧ RefinesOneToOne 𝒲 t.family) (fun _ h ↦ h.1) ⟨hℳadm, hℳref⟩
    let s : Node W (n + 1) := ⟨t, ⟨𝒮, h𝒮mem⟩⟩
    refine ⟨s, rfl, fun hdisj ↦ h𝒮not ?_⟩
    have hℳsub : ⋃₀ ℳ ⊆ ⋃₀ 𝒱 := by
      rintro x ⟨_, ⟨k, rfl⟩, hx⟩
      exact hM𝒱 k hx
    exact (s.admissible.essDisjoint_iff_left hℳadm).mpr
      (hdisj.1.subset fun A ⟨hA, x, hxA, hxℳ⟩ ↦ ⟨hA, x, hxA, hℳsub hxℳ⟩)
  -- Build an infinite branch `f : Branch W` whose every node is not essentially disjoint from `𝒱`.
  obtain ⟨𝒰₀, h𝒰₀mem, h𝒰₀not⟩ := maxFamily_maximal (IsAdmissible W) (fun _ h ↦ h) h𝒱adm
  let t₀ : Node W 0 := ⟨𝒰₀, h𝒰₀mem⟩
  let seq : ∀ n : ℕ, {t : Node W n // ¬EssDisjoint t.family 𝒱} :=
    Nat.rec ⟨t₀, h𝒰₀not⟩ fun n ih ↦
      ⟨(hnext ih.val ih.property).choose, (hnext ih.val ih.property).choose_spec.2⟩
  let f : Branch W := {
    node := fun n ↦ (seq n).val
    compat := fun n ↦ (hnext (seq n).val (seq n).property).choose_spec.1 }
  -- Now `f` must have a neighborhood meeting at most one `D k`, contradiction!
  obtain ⟨N, hN, hNsub⟩ := hDdisc (Sum.inr f)
  obtain ⟨B, hB, hfB, hBN⟩ := (isTopologicalBasis_extensionBasis W).mem_nhds_iff.mp hN
  have hfB' : ∃ (n : ℕ) (K : Set (Set X)), K.Finite ∧ B = basicOpen (f.node n) K := by
    rcases hB with ⟨O, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩
    · rcases hfB with ⟨x', _, heq⟩
      exact (Sum.inl_ne_inr heq).elim
    · rcases hfB with ⟨x', _, heq⟩ | ⟨g, hgt, heq⟩
      · exact (Sum.inl_ne_inr heq).elim
      · cases Sum.inr.inj heq
        subst hgt
        exact ⟨n, K, hK, rfl⟩
  obtain ⟨n, K, hK, rfl⟩ := hfB'
  have hfn_not : ¬EssDisjoint (f.node n).family 𝒱 := (seq n).property
  have hfn_inf : {A ∈ (f.node n).family | (A ∩ ⋃₀ 𝒱).Nonempty}.Infinite := fun hfin ↦
    hfn_not (((f.node n).admissible.essDisjoint_iff_left h𝒱adm).mpr hfin)
  have hdiff_inf : ({A ∈ (f.node n).family | (A ∩ ⋃₀ 𝒱).Nonempty} \ K).Infinite :=
    hfn_inf.sdiff hK
  obtain ⟨A₁, ⟨⟨hA₁, x₁, hx₁A₁, _, ⟨k₁, rfl⟩, hx₁V₁⟩, hA₁nK⟩⟩ := hdiff_inf.nonempty
  have hfin_k₁ : {A ∈ (f.node n).family | (closure (V k₁) ∩ A).Nonempty}.Finite :=
    (f.node n).admissible.2.2.2.finite_inter_compact (hVc k₁)
  obtain ⟨A₂, ⟨⟨⟨hA₂, x₂, hx₂A₂, _, ⟨k₂, rfl⟩, hx₂V₂⟩, hA₂nK⟩, hA₂nk₁⟩⟩ :=
    (hdiff_inf.sdiff hfin_k₁).nonempty
  have hk_ne : k₁ ≠ k₂ := by
    rintro rfl
    exact hA₂nk₁ ⟨hA₂, x₂, subset_closure hx₂V₂, hx₂A₂⟩
  have h1 : (N ∩ D k₁).Nonempty :=
    ⟨Sum.inl x₁, hBN (Or.inl ⟨x₁, ⟨A₁, ⟨hA₁, hA₁nK⟩, hx₁A₁⟩, rfl⟩), hVD k₁ ⟨x₁, hx₁V₁, rfl⟩⟩
  have h2 : (N ∩ D k₂).Nonempty :=
    ⟨Sum.inl x₂, hBN (Or.inl ⟨x₂, ⟨A₂, ⟨hA₂, hA₂nK⟩, hx₂A₂⟩, rfl⟩), hVD k₂ ⟨x₂, hx₂V₂, rfl⟩⟩
  exact hk_ne (hNsub h1 h2)

/-- A space with no countably infinite discrete family of nonempty open sets is pseudocompact. -/
theorem pseudocompactSpace_of_no_infinite_discrete_open {Y : Type*} [TopologicalSpace Y]
    (h : ¬∃ D : ℕ → Set Y,
      (∀ k, IsOpen (D k) ∧ (D k).Nonempty) ∧
      (∀ y : Y, ∃ N ∈ 𝓝 y, {k : ℕ | (N ∩ D k).Nonempty}.Subsingleton)) :
    PseudocompactSpace Y := by
  refine ⟨fun f ↦ ?_⟩
  have hbdd : ∃ M : ℝ, ∀ y : Y, |f y| ≤ M := by
    by_contra hunb
    push Not at hunb
    let y : ℕ → Y := Nat.rec (hunb 0).choose fun _ prev ↦ (hunb (|f prev| + 2)).choose
    have hy_step : ∀ k, |f (y k)| + 2 < |f (y (k + 1))| := fun k ↦
      (hunb (|f (y k)| + 2)).choose_spec
    have hy_sep : ∀ {i j : ℕ}, i < j → |f (y i)| + 2 ≤ |f (y j)| := by
      intro i j hij
      induction hij with
      | refl => exact (hy_step i).le
      | @step m _ ih => linarith [hy_step m]
    let D : ℕ → Set Y := fun k ↦ f ⁻¹' Metric.ball (f (y k)) (1 / 2)
    refine h ⟨D, fun k ↦ ⟨Metric.isOpen_ball.preimage f.continuous,
      ⟨y k, by simp [D]⟩⟩, fun z ↦ ?_⟩
    refine ⟨f ⁻¹' Metric.ball (f z) (1 / 2),
      (Metric.isOpen_ball.preimage f.continuous).mem_nhds (by simp), ?_⟩
    intro i hi j hj
    rcases lt_trichotomy i j with hij | rfl | hji
    · exfalso
      obtain ⟨a, haN, haD⟩ := hi
      obtain ⟨b, hbN, hbD⟩ := hj
      have h1 : |f a - f z| < 1 / 2 := by simpa [Real.dist_eq] using haN
      have h2 : |f a - f (y i)| < 1 / 2 := by simpa [D, Real.dist_eq] using haD
      have h3 : |f b - f z| < 1 / 2 := by simpa [Real.dist_eq] using hbN
      have h4 : |f b - f (y j)| < 1 / 2 := by simpa [D, Real.dist_eq] using hbD
      have h5 : |f (y j) - f (y i)| < 2 := by
        have := abs_sub_le (f (y j)) (f b) (f z)
        have := abs_sub_le (f z) (f a) (f (y i))
        have := abs_sub_le (f (y j)) (f z) (f (y i))
        rw [abs_sub_comm (f (y j)) (f b)] at *
        rw [abs_sub_comm (f z) (f a)] at *
        linarith
      have h6 : |f (y j)| - |f (y i)| ≤ |f (y j) - f (y i)| := abs_sub_abs_le_abs_sub _ _
      linarith [hy_sep hij]
    · rfl
    · exfalso
      obtain ⟨a, haN, haD⟩ := hi
      obtain ⟨b, hbN, hbD⟩ := hj
      have h1 : |f a - f z| < 1 / 2 := by simpa [Real.dist_eq] using haN
      have h2 : |f a - f (y i)| < 1 / 2 := by simpa [D, Real.dist_eq] using haD
      have h3 : |f b - f z| < 1 / 2 := by simpa [Real.dist_eq] using hbN
      have h4 : |f b - f (y j)| < 1 / 2 := by simpa [D, Real.dist_eq] using hbD
      have h5 : |f (y i) - f (y j)| < 2 := by
        have := abs_sub_le (f (y i)) (f a) (f z)
        have := abs_sub_le (f z) (f b) (f (y j))
        have := abs_sub_le (f (y i)) (f z) (f (y j))
        rw [abs_sub_comm (f (y i)) (f a)] at *
        rw [abs_sub_comm (f z) (f b)] at *
        linarith
      have h6 : |f (y i)| - |f (y j)| ≤ |f (y i) - f (y j)| := abs_sub_abs_le_abs_sub _ _
      linarith [hy_sep hji]
  obtain ⟨M, hM⟩ := hbdd
  exact ⟨⟨M, by rintro _ ⟨y, rfl⟩; exact le_trans (le_abs_self _) (hM y)⟩,
    ⟨-M, by rintro _ ⟨y, rfl⟩; exact neg_le_of_abs_le (hM y)⟩⟩

/-- Convert any development into a monotone (star-decreasing) development. -/
theorem exists_monotone_development (𝒢 : ℕ → Set (Set X))
    (hcov : ∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ)
    (hdev : ∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ U) :
    ∃ 𝒢' : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒢' n, IsOpen U) ∧ ⋃₀ 𝒢' n = univ) ∧
      (∀ ⦃m n : ℕ⦄, m ≤ n → ∀ x : X, ⋃₀ {V ∈ 𝒢' n | x ∈ V} ⊆ ⋃₀ {V ∈ 𝒢' m | x ∈ V}) ∧
      (∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢' n | x ∈ V} ⊆ U) := by
  let 𝒢' : ℕ → Set (Set X) := fun n ↦
    {U | ∃ f : Fin (n + 1) → Set X, (∀ k : Fin (n + 1), f k ∈ 𝒢 k.val) ∧ U = ⋂ k, f k}
  refine ⟨𝒢', ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro U ⟨f, hf, rfl⟩
      exact isOpen_iInter_of_finite fun k ↦ (hcov k.val).1 (f k) (hf k)
    · ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      have hmem : ∀ k : Fin (n + 1), ∃ G ∈ 𝒢 k.val, x ∈ G := fun k ↦ by
        have hx : x ∈ ⋃₀ 𝒢 k.val := (hcov k.val).2 ▸ mem_univ x
        exact hx
      choose f hf hxf using hmem
      exact ⟨⋂ k, f k, ⟨f, hf, rfl⟩, mem_iInter.mpr hxf⟩
  · rintro m n hmn x y ⟨U, ⟨⟨f, hf, rfl⟩, hxU⟩, hyU⟩
    let g : Fin (m + 1) → Set X := fun k ↦
      f ⟨k.val, Nat.lt_of_lt_of_le k.isLt (Nat.add_le_add_right hmn 1)⟩
    refine ⟨⋂ k, g k, ⟨⟨g, fun k ↦ hf ⟨k.val, Nat.lt_of_lt_of_le k.isLt
        (Nat.add_le_add_right hmn 1)⟩, rfl⟩,
      mem_iInter.mpr fun k ↦ mem_iInter.mp hxU _⟩,
      mem_iInter.mpr fun k ↦ mem_iInter.mp hyU _⟩
  · intro x U hUo hxU
    obtain ⟨n, hn⟩ := hdev x U hUo hxU
    refine ⟨n, ?_⟩
    rintro y ⟨V, ⟨⟨f, hf, rfl⟩, hxV⟩, hyV⟩
    exact hn ⟨f ⟨n, Nat.lt_succ_self n⟩,
      ⟨hf ⟨n, Nat.lt_succ_self n⟩, mem_iInter.mp hxV ⟨n, Nat.lt_succ_self n⟩⟩,
      mem_iInter.mp hyV ⟨n, Nat.lt_succ_self n⟩⟩

/-- **Simon–Tironi (2004), Theorem 2.4**: every locally compact, separable Moore space embeds as
an open dense subspace of a pseudocompact Moore space. -/
theorem exists_pseudocompact_moore_extension (X : Type) [TopologicalSpace X]
    [RegularSpace X] [T1Space X] [LocallyCompactSpace X] [SeparableSpace X]
    (𝒢 : ℕ → Set (Set X))
    (hcov : ∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ)
    (hdev : ∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ U) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      RegularSpace Y ∧ T1Space Y ∧
      (∃ ℋ : ℕ → Set (Set Y),
        (∀ n, (∀ U ∈ ℋ n, IsOpen U) ∧ ⋃₀ ℋ n = univ) ∧
        (∀ y U, IsOpen U → y ∈ U → ∃ n, ⋃₀ {V ∈ ℋ n | y ∈ V} ⊆ U)) ∧
      PseudocompactSpace Y ∧ Topology.IsEmbedding e ∧ Dense (range e) := by
  rcases isEmpty_or_nonempty X with hEmpty | hNe
  · refine ⟨X, inferInstance, id, inferInstance, inferInstance, ⟨𝒢, hcov, hdev⟩,
      ⟨fun f ↦ ⟨⟨0, by rintro _ ⟨x, _⟩; exact (hEmpty.false x).elim⟩,
        ⟨0, by rintro _ ⟨x, _⟩; exact (hEmpty.false x).elim⟩⟩⟩,
      Topology.IsEmbedding.id, by simp⟩
  · obtain ⟨q, hq⟩ := exists_dense_seq X
    have hWstep : ∀ n : ℕ, ∃ O : Set X, IsOpen O ∧ q n ∈ O ∧ IsCompact (closure O) := by
      intro n
      obtain ⟨C, hCc, hCnhds⟩ := exists_compact_mem_nhds (q n)
      obtain ⟨O, hOo, hqO, hOC⟩ := exists_open_closure_subset hCnhds
      exact ⟨O, hOo, hqO, hCc.of_isClosed_subset isClosed_closure hOC⟩
    choose Wseq hWopen hWq hWcomp using hWstep
    let W : Set X := ⋃ n, Wseq n
    have hW_open : IsOpen W := isOpen_iUnion hWopen
    have hW_dense : Dense W := hq.mono (by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion.mpr ⟨n, hWq n⟩)
    obtain ⟨𝒢', hcov', hmono', hdev'⟩ := exists_monotone_development 𝒢 hcov hdev
    let _ : TopologicalSpace (Extension W) := extensionTopology W
    refine ⟨Extension W, extensionTopology W, Sum.inl,
      regularSpace_extension W, t1Space_extension W,
      developable_extension Wseq hWopen hWcomp rfl 𝒢' hcov' hmono' hdev',
      pseudocompactSpace_of_no_infinite_discrete_open
        (not_exists_infinite_discrete_open hW_open hW_dense),
      (isOpenEmbedding_inl W).isEmbedding, dense_range_inl W⟩

end

end Tree

end TopologyByExample.SimonTironiMoore

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SlitCompletion
section _Consolidated_002

/-!
# Completing an open embedding on an exact sum carrier

If the complement of an open embedded copy of a space is parametrized by a
closed embedding, the disjoint sum of the old carrier and the new fibre inherits
an actual topology homeomorphic to the original ambient space. Both prescribed
topologies are retained. This makes no existence assumption about a slit map:
the two embeddings and their complementary ranges are explicit inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SlitCompletion

variable (Y : Type*) (T : Type*) [TopologicalSpace Y] [TopologicalSpace T]

/-- Two embeddings that partition the ambient space into an old part and a new fibre. -/
structure Data where
  /-- The actual open embedding of the old space. -/
  oldMap : Y → Y
  /-- The actual parametrization of its missing fibre. -/
  fibreMap : T → Y
  /-- The old topology agrees with the ambient subspace topology. -/
  oldEmbedding : IsOpenEmbedding oldMap
  /-- The fibre topology agrees with the closed complementary subspace. -/
  fibreEmbedding : IsClosedEmbedding fibreMap
  /-- The two coordinate images partition the ambient space. -/
  complementary : range fibreMap = (range oldMap)ᶜ

variable {Y T}

/-- A slit map in an open piece, with local identity at the boundary, supplies ambient
completion data. Closedness of the new fibre follows from the complementary open range. -/
def ofRelative {U : Set Y} (hU : IsOpen U) {g : U → U} (hg : IsOpenEmbedding g)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity g) {r : T → U} (hr : IsEmbedding r)
    (hcomp : range r = (range g)ᶜ) : Data Y T where
  oldMap := RelativeOpenEmbedding.extend g
  fibreMap t := (r t : Y)
  oldEmbedding := RelativeOpenEmbedding.isOpenEmbedding_extend hU hg hfix
  fibreEmbedding := ⟨IsEmbedding.subtypeVal.comp hr, by
    rw [RelativeOpenEmbedding.complementary_range_extend g r hcomp]
    exact (RelativeOpenEmbedding.isOpenEmbedding_extend hU hg hfix).isOpen_range.isClosed_compl⟩
  complementary := RelativeOpenEmbedding.complementary_range_extend g r hcomp

namespace Data

variable (D : Data Y T)

/-- The exact carrier on which the completed topology is placed. -/
def Space (_D : Data Y T) := Y ⊕ T

/-- The two prescribed embeddings combine to a coordinate bijection. -/
def coordinateEquiv : D.Space ≃ Y :=
  Equiv.ofBijective (Sum.elim D.oldMap D.fibreMap) (by
    constructor
    · intro x y h
      cases x with
      | inl x =>
        cases y with
        | inl y => exact congrArg Sum.inl (D.oldEmbedding.injective h)
        | inr y =>
          have hy : D.fibreMap y ∉ range D.oldMap :=
            show D.fibreMap y ∈ (range D.oldMap)ᶜ from
              D.complementary ▸ mem_range_self y
          exact (hy ⟨x, h⟩).elim
      | inr x =>
        cases y with
        | inl y =>
          have hx : D.fibreMap x ∉ range D.oldMap :=
            show D.fibreMap x ∈ (range D.oldMap)ᶜ from
              D.complementary ▸ mem_range_self x
          exact (hx ⟨y, h.symm⟩).elim
        | inr y => exact congrArg Sum.inr (D.fibreEmbedding.injective h)
    · intro y
      by_cases hy : y ∈ range D.oldMap
      · obtain ⟨x, rfl⟩ := hy
        exact ⟨Sum.inl x, rfl⟩
      · have hf : y ∈ range D.fibreMap := D.complementary.symm ▸ hy
        obtain ⟨t, rfl⟩ := hf
        exact ⟨Sum.inr t, rfl⟩)

instance : TopologicalSpace D.Space :=
  TopologicalSpace.induced D.coordinateEquiv inferInstance

/-- The old points retain their exact carrier labels. -/
def old (y : Y) : D.Space := Sum.inl y

/-- The new fibre retains its exact carrier labels. -/
def fibre (t : T) : D.Space := Sum.inr t

/-- The completed topology is homeomorphic to the original ambient space. -/
def coordinate : D.Space ≃ₜ Y :=
  D.coordinateEquiv.toHomeomorphOfIsInducing (.induced _)

@[simp] theorem coordinate_old (y : Y) : D.coordinate (D.old y) = D.oldMap y := rfl

@[simp] theorem coordinate_fibre (t : T) : D.coordinate (D.fibre t) = D.fibreMap t := rfl

/-- The old space embeds openly with its original topology. -/
theorem isOpenEmbedding_old : IsOpenEmbedding D.old := by
  apply D.coordinate.isOpenEmbedding.of_comp
  exact D.oldEmbedding

/-- The new fibre embeds as a closed subspace with its prescribed topology. -/
theorem isClosedEmbedding_fibre : IsClosedEmbedding D.fibre :=
  IsClosedEmbedding.of_comp (hg := D.coordinate.isEmbedding) D.fibreEmbedding

/-- A plane chart of the ambient space is also a plane chart of the completed space. -/
def chart {E : Type*} [TopologicalSpace E] (e : Y ≃ₜ E) : D.Space ≃ₜ E :=
  D.coordinate.trans e

/-- Coordinate convergence to a point on the missing fibre becomes actual convergence
to the corresponding newly inserted point. -/
theorem tendsto_old {A : Type*} {l : Filter A} {u : A → Y} {t : T}
    (h : Tendsto (D.oldMap ∘ u) l (𝓝 (D.fibreMap t))) :
    Tendsto (D.old ∘ u) l (𝓝 (D.fibre t)) := by
  have hc := D.coordinate.symm.continuous.continuousAt.tendsto.comp h
  convert hc using 1
  · funext a
    exact D.coordinate.injective (by simp)
  · apply congrArg nhds
    exact D.coordinate.injective (by simp)

end Data

end TopologyByExample.SlitCompletion

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SlitCompletionContinuity
section _Consolidated_003

/-!
# Continuity across the inserted fibre

A map on the completed sum carrier is continuous if its old and fibre maps are
continuous and the old map has the prescribed limits at every newly inserted
point. The boundary limits are stated entirely in ambient slit coordinates,
so explicit inverse-height estimates can supply them for the blowdown map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SlitCompletion.Data

variable {Y : Type*} {T : Type*} {Z : Type*}
  [TopologicalSpace Y] [TopologicalSpace T] [TopologicalSpace Z] (D : Data Y T)

/-- The filter on old points approaching a new fibre point is exactly the coordinate
inverse-image filter of its ambient neighbourhoods. -/
theorem comap_old_nhds_fibre (t : T) :
    comap D.old (𝓝 (D.fibre t)) = comap D.oldMap (𝓝 (D.fibreMap t)) := by
  rw [D.coordinate.isInducing.nhds_eq_comap, comap_comap]
  rfl

/-- Continuous maps on the two pieces glue when their specified boundary limits agree. -/
theorem continuous_sumElim (bOld : Y → Z) (bFibre : T → Z)
    (hOld : Continuous bOld) (hFibre : Continuous bFibre)
    (hlimit : ∀ t : T,
      Tendsto bOld (comap D.oldMap (𝓝 (D.fibreMap t))) (𝓝 (bFibre t))) :
    Continuous (show D.Space → Z from Sum.elim bOld bFibre) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  cases p with
  | inl y =>
    exact D.isOpenEmbedding_old.continuousAt_iff.mp hOld.continuousAt
  | inr t =>
    have ho : Tendsto bOld (comap D.old (𝓝 (D.fibre t))) (𝓝 (bFibre t)) := by
      rw [D.comap_old_nhds_fibre]
      exact hlimit t
    have hf : Tendsto bFibre (comap D.fibre (𝓝 (D.fibre t))) (𝓝 (bFibre t)) := by
      rw [← D.isClosedEmbedding_fibre.isInducing.nhds_eq_comap]
      exact hFibre.continuousAt
    exact (map_sumElim_eq (show Filter D.Space from 𝓝 (D.fibre t)) bOld bFibre).trans_le
      (sup_le ho hf)

end TopologyByExample.SlitCompletion.Data

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PrueferPart02
section _Consolidated_004

/-!
# Prüfer attachment and corridor theorems (part 2)

Consolidated module combining the following components:
- `PrueferAttachmentPlacement`: Completing a localized slit in a retained strip chart
- `PrueferAttachmentPlacementControl`: Boundary and central-line control in the placed
  attachment
- `PrueferAttachmentBlowdown`: Extending the blowdown over the new fibre
- `PrueferAttachmentPlacedTail`: Compact fibre tails in the completed topology
- `PrueferAttachmentOrigins`: Closed origins and density in the completed attachment
- `PrueferCorridorCoefficient`: A flat coefficient on escaping longitude bands
- `PrueferCorridorGate`: Strip gates on compact fibre envelopes
- `PrueferCorridorMotion`: Moving compact fibre envelopes into the strip
- `PrueferCorridorDisjoint`: Simultaneous motions in disjoint locally finite supports
- `PrueferCorridorEndControl`: Supported motions preserve a missing end
- `PrueferCorridorPlane`: Joining locally finite fibre envelopes through the strip

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Completing a localized slit in a retained strip chart -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- The explicit slit map in the retained strip chart. -/
def chartSlit (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ) (p : U) : U :=
  e.symm (relativeMap c (e p))

/-- The omitted vertical fibre in the same chart. -/
def chartRay (e : U ≃ₜ ℝ × ℝ) (t : Fibre) : U := e.symm (verticalRay t)

/-- The old part is embedded openly in its specified chart. -/
theorem isOpenEmbedding_chartSlit (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) : IsOpenEmbedding (chartSlit e c) :=
  e.symm.isOpenEmbedding.comp ((isOpenEmbedding_relativeMap c hcont hc).comp e.isOpenEmbedding)

/-- The new fibre is embedded in the strip chart. -/
theorem isEmbedding_chartRay (e : U ≃ₜ ℝ × ℝ) : IsEmbedding (chartRay e) :=
  e.symm.isEmbedding.comp isClosedEmbedding_verticalRay.isEmbedding

/-- The inserted fibre is the exact complement of the old image inside the chart. -/
theorem chartRay_complementary (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0) :
    range (chartRay e) = (range (chartSlit e c))ᶜ := by
  have hRay : range (chartRay e) = e ⁻¹' range verticalRay := by
    ext p
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨t, (e.apply_symm_apply _).symm⟩
    · rintro ⟨t, ht⟩
      exact ⟨t, e.injective (by simpa [chartRay] using ht)⟩
  have hOld : range (chartSlit e c) = e ⁻¹' range (relativeMap c) := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      exact ⟨e q, (e.apply_symm_apply _).symm⟩
    · rintro ⟨q, hq⟩
      exact ⟨e.symm q, e.injective (by simpa [chartSlit] using hq)⟩
  rw [hRay, hOld, verticalRay_complementary c hc hzero, preimage_compl]

/-- A fully explicit relative slit gives a completed topology on `Y ⊕ Fibre`.
The boundary identity is the local support condition used only to extend the chart map. -/
def placedData (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    SlitCompletion.Data Y Fibre :=
  SlitCompletion.ofRelative hU (isOpenEmbedding_chartSlit e c hcont hc) hfix
    (isEmbedding_chartRay e) (chartRay_complementary e c hc hzero)

variable (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
  (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
  (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))

/-- The explicit standard insertion chart retained around the new fibre. -/
def placedFibreChart : Attached planeSlit → (placedData hU e c hcont hc hzero hfix).Space :=
  fun p ↦ (placedData hU e c hcont hc hzero hfix).coordinate.symm
    (e.symm (verticalRayChart p))

/-- The retained new-fibre chart is an open embedding into the completed stage. -/
theorem isOpenEmbedding_placedFibreChart :
    IsOpenEmbedding (placedFibreChart hU e c hcont hc hzero hfix) :=
  (placedData hU e c hcont hc hzero hfix).coordinate.symm.isOpenEmbedding.comp
    (hU.isOpenEmbedding_subtypeVal.comp
      (e.symm.isOpenEmbedding.comp verticalRayChart.isOpenEmbedding))

/-- The retained chart uses exactly the prescribed half-open fibre parameter. -/
@[simp] theorem placedFibreChart_fibre (t : Fibre) :
    placedFibreChart hU e c hcont hc hzero hfix (fibre planeSlit t) =
      (placedData hU e c hcont hc hzero hfix).fibre t := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedFibreChart, Homeomorph.apply_symm_apply, verticalRayChart_fibre,
    SlitCompletion.Data.coordinate_fibre]
  rfl

end TopologyByExample.PrueferAttachment
end

/-! ## Boundary and central-line control in the placed attachment -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- Native longitude and height limits give the ambient boundary identity directly. -/
theorem chartSlit_boundaryIdentity_of_limits (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c)
    (hboundary : ∀ x ∉ U, ∃ a : ℝ, 0 < c a ∧
      Tendsto (fun p : U ↦ (e p).1) (comap Subtype.val (𝓝 x)) (𝓝 a) ∧
      Tendsto (fun p : U ↦ (e p).2) (comap Subtype.val (𝓝 x)) atTop) :
    RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c) := by
  intro x hx
  obtain ⟨a, ha, hlongitude, hheight⟩ := hboundary x hx
  obtain ⟨V, hV, haV, R, _, hfixed⟩ := exists_fixed_upper_strip c hcont ha
  have hevent : ∀ᶠ p : U in comap Subtype.val (𝓝 x), chartSlit e c p = p := by
    filter_upwards [hlongitude.eventually (hV.mem_nhds haV),
      hheight.eventually (eventually_ge_atTop R)] with p hpV hpR
    apply e.injective
    simpa only [chartSlit, Homeomorph.apply_symm_apply, Prod.mk.eta] using
      hfixed (e p).1 hpV (e p).2 hpR
  obtain ⟨W, hW, hsub⟩ := mem_comap.mp hevent
  exact ⟨W, hW, fun p hp ↦ congrArg Subtype.val (hsub hp)⟩

/-- The incoming central line in the native chart converges to the start of the omitted ray. -/
theorem relativeMap_central_tendsto (c : ℝ → ℝ) (hc : c 0 = 0) :
    Tendsto (fun y : ℝ ↦ relativeMap c (0, y)) atTop (𝓝 ((0, 1) : ℝ × ℝ)) := by
  simpa only [relativeMap, hc] using
    (tendsto_const_nhds (x := (0 : ℝ))).prodMk_nhds tendsto_relativeHeight_central

/-- Approaching the omitted ray through old images forces native coordinates to approach
the central end: longitude tends to the zero and height tends to infinity. -/
theorem relativeMap_missing_end (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) {x v : ℝ} (hx : c x = 0) (hv : 1 ≤ v) :
    Tendsto (Prod.fst : ℝ × ℝ → ℝ) (comap (relativeMap c) (𝓝 (x, v))) (𝓝 x) ∧
      Tendsto (Prod.snd : ℝ × ℝ → ℝ) (comap (relativeMap c) (𝓝 (x, v))) atTop := by
  let l := comap (relativeMap c) (𝓝 (x, v))
  have hq : Tendsto (fun p ↦ (relativeHomeomorph c hcont hc p : ℝ × ℝ)) l (𝓝 (x, v)) :=
    tendsto_comap
  constructor
  · simpa only [relativeHomeomorph_apply, relativeMap] using hq.fst_nhds
  · simpa only [Homeomorph.symm_apply_apply] using tendsto_inverse_height c hcont hc hx hv hq

/-- The retained central line really converges to the new fibre origin in the completed
space, with no change of its prescribed longitudinal coordinate. -/
theorem placed_central_tendsto (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    Tendsto (fun y : ℝ ↦ (placedData hU e c hcont hc hzero hfix).old (e.symm (0, y)))
      atTop (𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)) := by
  apply SlitCompletion.Data.tendsto_old
  change Tendsto (fun y : ℝ ↦ RelativeOpenEmbedding.extend (chartSlit e c)
    (e.symm (0, y))) atTop (𝓝 (chartRay e fibreZero : Y))
  simp_rw [RelativeOpenEmbedding.extend_apply_mem, chartSlit, Homeomorph.apply_symm_apply,
    chartRay, verticalRay_zero]
  exact (continuous_subtypeVal.comp e.symm.continuous).continuousAt.tendsto.comp
    (relativeMap_central_tendsto c ((hzero 0).mpr rfl))

end TopologyByExample.PrueferAttachment
end

/-! ## Extending the blowdown over the new fibre -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] {U : Set Y}

/-- Native end control transfers to every old-point filter approaching a point of the new
ray in the ambient slit coordinates. -/
theorem placed_old_blowdown_limit (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) (b : Y → Z) (z : Z)
    (hend : Tendsto (fun p : ℝ × ℝ ↦ b (e.symm p)) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 z))
    (t : Fibre) :
    Tendsto b (comap (RelativeOpenEmbedding.extend (chartSlit e c))
      (𝓝 (chartRay e t : Y))) (𝓝 z) := by
  let l := comap (RelativeOpenEmbedding.extend (chartSlit e c)) (𝓝 (chartRay e t : Y))
  have hmap : Tendsto (RelativeOpenEmbedding.extend (chartSlit e c)) l
      (𝓝 (chartRay e t : Y)) := tendsto_comap
  have hUmem : U ∈ l := by
    have := hmap.eventually (hU.mem_nhds (chartRay e t).property)
    filter_upwards [this] with y hy
    exact (RelativeOpenEmbedding.extend_mem_iff (chartSlit e c) y).mp hy
  have hrange : range (Subtype.val : U → Y) ∈ l := by simpa only [Subtype.range_coe] using hUmem
  change Tendsto b l (𝓝 z)
  rw [← map_comap_of_mem hrange, tendsto_map'_iff]
  let l' := comap (Subtype.val : U → Y) l
  have hsub : Tendsto (Subtype.val : U → Y) l' l := tendsto_comap
  have hchart : Tendsto (chartSlit e c) l' (𝓝 (chartRay e t)) := by
    apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
    simpa only [Function.comp_def, RelativeOpenEmbedding.extend_apply_mem] using hmap.comp hsub
  have hnative : Tendsto (relativeMap c ∘ e) l' (𝓝 (verticalRay t)) := by
    have := e.continuous.continuousAt.tendsto.comp hchart
    simpa only [chartSlit, chartRay, Function.comp_def, Homeomorph.apply_symm_apply] using this
  have he : Tendsto e l' (comap (relativeMap c) (𝓝 (verticalRay t))) :=
    tendsto_comap_iff.mpr hnative
  have hmissing := relativeMap_missing_end c hcont hc ((hzero 0).mpr rfl)
    (show 1 ≤ (verticalRay t).2 from le_add_of_nonneg_right (fibreHalfLine t).property)
  have heend : Tendsto e l' ((𝓝 (0 : ℝ)) ×ˢ atTop) := by
    exact (hmissing.1.comp he).prodMk (hmissing.2.comp he)
  simpa only [Function.comp_def, Homeomorph.symm_apply_apply] using hend.comp heend

/-- The old blowdown extends continuously by the same boundary value on the whole new fibre. -/
theorem continuous_placed_blowdown (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))
    (b : Y → Z) (z : Z) (hb : Continuous b)
    (hend : Tendsto (fun p : ℝ × ℝ ↦ b (e.symm p)) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 z)) :
    Continuous (show (placedData hU e c hcont hc hzero hfix).Space → Z from
      Sum.elim b (fun _ ↦ z)) := by
  apply SlitCompletion.Data.continuous_sumElim _ b (fun _ ↦ z) hb continuous_const
  intro t
  exact placed_old_blowdown_limit hU e c hcont hc hzero b z hend t

end TopologyByExample.PrueferAttachment
end

/-! ## Compact fibre tails in the completed topology -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}
  (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
  (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
  (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))

/-- Native target coordinates, regarded as points of the completed space. -/
def placedNative : (ℝ × ℝ) → (placedData hU e c hcont hc hzero hfix).Space :=
  fun p ↦ (placedData hU e c hcont hc hzero hfix).coordinate.symm (e.symm p)

/-- The native target-coordinate inclusion is continuous. -/
theorem continuous_placedNative : Continuous (placedNative hU e c hcont hc hzero hfix) :=
  (placedData hU e c hcont hc hzero hfix).coordinate.symm.continuous.comp
    (continuous_subtypeVal.comp e.symm.continuous)

@[simp] theorem placedNative_origin :
    placedNative hU e c hcont hc hzero hfix (0, 1) =
      (placedData hU e c hcont hc hzero hfix).fibre fibreZero := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedNative, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_fibre]
  change (e.symm (0, 1) : Y) = (e.symm (verticalRay fibreZero) : Y)
  rw [verticalRay_zero]

@[simp] theorem placedNative_relativeMap (p : ℝ × ℝ) :
    placedNative hU e c hcont hc hzero hfix (relativeMap c p) =
      (placedData hU e c hcont hc hzero hfix).old (e.symm p) := by
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [placedNative, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_old]
  change (e.symm (relativeMap c p) : Y) =
    RelativeOpenEmbedding.extend (chartSlit e c) (e.symm p)
  rw [RelativeOpenEmbedding.extend_apply_mem]
  simp only [chartSlit, Homeomorph.apply_symm_apply]

/-- Uniform coordinate control sends every point of a whole envelope into each neighborhood
of the newly inserted origin in the completed topology. -/
theorem placed_native_eventually_subset (B : ℕ → Set (ℝ × ℝ))
    (hx : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, |p.1| < ε)
    (hy : ∀ R : ℝ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, R ≤ p.2)
    (hflat : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 < ε)
    {W : Set (placedData hU e c hcont hc hzero hfix).Space}
    (hW : W ∈ 𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)) :
    ∀ᶠ n : ℕ in atTop,
      (fun p : ℝ × ℝ ↦ (placedData hU e c hcont hc hzero hfix).old (e.symm p)) '' B n ⊆ W := by
  have hpre : placedNative hU e c hcont hc hzero hfix ⁻¹' W ∈ 𝓝 ((0, 1) : ℝ × ℝ) := by
    apply (continuous_placedNative hU e c hcont hc hzero hfix).continuousAt.preimage_mem_nhds
    simpa only [placedNative_origin] using hW
  filter_upwards [relativeMap_eventually_subset c hc B hx hy hflat hpre] with n hn
  rintro _ ⟨p, hp, rfl⟩
  have := hn (mem_image_of_mem (relativeMap c) hp)
  simpa only [mem_preimage, placedNative_relativeMap] using this

omit hU e c hcont hc hzero hfix in
/-- Containment for a cofinal sequence of fibre heads implies containment for every compact
subset of the half-open interval. -/
theorem compactTail_of_cofinal_heads {Z : Type*} [TopologicalSpace Z]
    (f : ℕ → Fibre → Z) (t : ℕ → Fibre) (z : Z)
    (hcofinal : ∀ s : Fibre, ∀ᶠ n : ℕ in atTop, s ≤ t n)
    (hhead : ∀ W ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, f n '' Iic (t n) ⊆ W)
    {K : Set Fibre} (hK : IsCompact K) {W : Set Z} (hW : W ∈ 𝓝 z) :
    ∀ᶠ n : ℕ in atTop, f n '' K ⊆ W := by
  obtain ⟨s, hs⟩ := compact_subset_initial hK
  filter_upwards [hcofinal s, hhead W hW] with n hn hhead_n
  exact (image_mono (hs.trans (Iic_subset_Iic.mpr hn))).trans hhead_n

omit hU e c hcont hc hzero hfix in
/-- The same compact-tail reduction allows the rank-selected subset of a ladder. -/
theorem compactTail_of_cofinal_heads_selected {Z : Type*} [TopologicalSpace Z]
    (f : ℕ → Fibre → Z) (t : ℕ → Fibre) (z : Z) (active : ℕ → Prop)
    (hcofinal : ∀ s : Fibre, ∀ᶠ n : ℕ in atTop, s ≤ t n)
    (hhead : ∀ W ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, active n → f n '' Iic (t n) ⊆ W)
    {K : Set Fibre} (hK : IsCompact K) {W : Set Z} (hW : W ∈ 𝓝 z) :
    ∀ᶠ n : ℕ in atTop, active n → f n '' K ⊆ W := by
  obtain ⟨s, hs⟩ := compact_subset_initial hK
  filter_upwards [hcofinal s, hhead W hW] with n hn hhead_n
  intro hactive
  exact (image_mono (hs.trans (Iic_subset_Iic.mpr hn))).trans (hhead_n hactive)

/-- A concrete increasing sequence of compact initial heads exhausting the half-open fibre. -/
def exhaustingHead (n : ℕ) : Fibre := fibreHalfLineOrder.symm ⟨n, Nat.cast_nonneg n⟩

/-- Every compact fibre head is eventually contained in this explicit exhaustion. -/
theorem cofinal_exhaustingHead (s : Fibre) : ∀ᶠ n : ℕ in atTop, s ≤ exhaustingHead n := by
  obtain ⟨N, hN⟩ := exists_nat_ge (fibreHalfLineOrder s : ℝ)
  filter_upwards [eventually_ge_atTop N] with n hn
  apply fibreHalfLineOrder.le_iff_le.mp
  change (fibreHalfLineOrder s : ℝ) ≤ (fibreHalfLineOrder (exhaustingHead n) : ℝ)
  simp only [exhaustingHead, OrderIso.apply_symm_apply]
  exact hN.trans (by exact_mod_cast hn)

end TopologyByExample.PrueferAttachment
end

/-! ## Closed origins and density in the completed attachment -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y] {U : Set Y}

/-- The explicit slit map has dense range: only part of one vertical line is removed. -/
theorem denseRange_relativeMap (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : DenseRange (relativeMap c) := by
  have hd : Dense (({0}ᶜ : Set ℝ) ×ˢ (univ : Set ℝ)) :=
    (dense_compl_singleton (0 : ℝ)).prod dense_univ
  apply hd.mono
  intro p hp
  rw [range_relativeMap c hc]
  exact Or.inl (lt_of_le_of_ne (hc p.1) (fun h ↦ hp.1 ((hzero p.1).mp h.symm)))

/-- Extending a dense-range local map by the identity preserves density of the range. -/
theorem denseRange_extend {g : U → U} (hg : DenseRange g) :
    DenseRange (RelativeOpenEmbedding.extend g) := by
  apply dense_iff_inter_open.mpr
  intro W hW hne
  obtain ⟨y, hy⟩ := hne
  by_cases hyU : y ∈ U
  · obtain ⟨p, hp⟩ := hg.exists_mem_open
      (hW.preimage continuous_subtypeVal) ⟨⟨y, hyU⟩, hy⟩
    exact ⟨g p, hp, ⟨p, RelativeOpenEmbedding.extend_apply_mem g p⟩⟩
  · exact ⟨y, hy, ⟨y, RelativeOpenEmbedding.extend_apply_notMem g hyU⟩⟩

/-- The old stage is dense in the completed topology. -/
theorem denseRange_placed_old (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ) (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c)) :
    DenseRange (placedData hU e c hcont hc hzero hfix).old := by
  have hg : DenseRange (chartSlit e c) := e.symm.surjective.denseRange.comp
    ((denseRange_relativeMap c hc hzero).comp e.surjective.denseRange
      (isOpenEmbedding_relativeMap c hcont hc).continuous) e.symm.continuous
  have hD := denseRange_extend hg
  have h := (placedData hU e c hcont hc hzero hfix).coordinate.symm.surjective.denseRange.comp
    hD (placedData hU e c hcont hc hzero hfix).coordinate.symm.continuous
  convert h using 1
  funext y
  apply (placedData hU e c hcont hc hzero hfix).coordinate.injective
  simp only [SlitCompletion.Data.coordinate_old, Function.comp_apply, Homeomorph.apply_symm_apply]
  rfl

/-- A closed set fixed by the ambient old map stays closed in the completed carrier. -/
theorem isClosed_old_image_of_fixed {T : Type*} [TopologicalSpace T]
    (D : SlitCompletion.Data Y T) {R : Set Y} (hR : IsClosed R)
    (hfix : EqOn D.oldMap id R) : IsClosed (D.old '' R) := by
  have he : D.old '' R = D.coordinate.symm '' R := by
    apply image_congr
    intro y hy
    apply D.coordinate.injective
    simpa only [SlitCompletion.Data.coordinate_old, Homeomorph.apply_symm_apply, id_eq]
      using hfix hy
  rw [he]
  exact D.coordinate.symm.isClosedMap _ hR

/-- Compact selected origin pieces may acquire only the newly inserted origin as a limit.
The old origins outside the joined plane remain a separate closed set. -/
theorem isClosed_placed_origins [T2Space Y] (hU : IsOpen U) (e : U ≃ₜ ℝ × ℝ)
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hfix : RelativeOpenEmbedding.BoundaryIdentity (chartSlit e c))
    {O : Set Y} (hO : IsClosed O) (C : ℕ → Set Y) (hC : ∀ n, IsCompact (C n))
    (htrace : O ∩ U = ⋃ n, C n)
    (htail : ∀ W ∈ 𝓝 ((placedData hU e c hcont hc hzero hfix).fibre fibreZero),
      ∀ᶠ n : ℕ in atTop, (placedData hU e c hcont hc hzero hfix).old '' C n ⊆ W) :
    IsClosed (insert ((placedData hU e c hcont hc hzero hfix).fibre fibreZero)
      ((placedData hU e c hcont hc hzero hfix).old '' O)) := by
  let D := placedData hU e c hcont hc hzero hfix
  let : T2Space D.Space := D.coordinate.isEmbedding.t2Space
  have htailClosed : IsClosed (insert (D.fibre fibreZero) (⋃ n, D.old '' C n)) :=
    isClosed_adjoin_convergent_family _
      (fun n ↦ (hC n).image D.isOpenEmbedding_old.continuous) _ htail
  have hrest : IsClosed (D.old '' (O \ U)) :=
    isClosed_old_image_of_fixed D (hO.inter hU.isClosed_compl) (fun y hy ↦
      RelativeOpenEmbedding.extend_apply_notMem (chartSlit e c) hy.2)
  have he : insert (D.fibre fibreZero) (D.old '' O) =
      insert (D.fibre fibreZero) (⋃ n, D.old '' C n) ∪ (D.old '' (O \ U)) := by
    rw [← image_iUnion, ← htrace, insert_union, ← image_union]
    congr 2
    exact (inter_union_sdiff O U).symm
  rw [he]
  exact htailClosed.union hrest

end TopologyByExample.PrueferAttachment
end

/-! ## A flat coefficient on escaping longitude bands -/

noncomputable section
open Set Topology Filter Metric

namespace TopologyByExample.PrueferAttachment

variable {ι : Type*}

/-- The real line with its central cut removed. -/
abbrev PuncturedLongitude := {x : ℝ // x ≠ 0}

/-- The vertical axis and the prescribed upper rays over the longitude bands. -/
def coefficientBarrier (K : ι → Set ℝ) (ε : ι → ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 = 0 ∨ ∃ i, p.1 ∈ K i ∧ ε i ≤ p.2}

/-- Local finiteness away from the central cut makes the barrier closed, even if all bands
accumulate at the cut. The included vertical axis absorbs that possible accumulation. -/
theorem isClosed_coefficientBarrier (K : ι → Set ℝ) (ε : ι → ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i) :
    IsClosed (coefficientBarrier K ε) := by
  let f : PuncturedLongitude × ℝ → ℝ × ℝ := Prod.map Subtype.val id
  have hopen : IsOpen {x : ℝ | x ≠ 0} := isClosed_singleton.isOpen_compl
  have hf : IsOpenEmbedding f := hopen.isOpenEmbedding_subtypeVal.prodMap .id
  let D : ι → Set (PuncturedLongitude × ℝ) := fun i ↦
    ((Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i) ×ˢ Ici (ε i)
  have hD : IsClosed (⋃ i, D i) :=
    (hloc.prod_right (fun i ↦ Ici (ε i))).isClosed_iUnion fun i ↦
      ((hK i).preimage continuous_subtypeVal).prod isClosed_Ici
  have heq : (coefficientBarrier K ε)ᶜ = f '' (⋃ i, D i)ᶜ := by
    ext p
    constructor
    · intro hp
      have hx : p.1 ≠ 0 := fun hx ↦ hp (Or.inl hx)
      refine ⟨(⟨p.1, hx⟩, p.2), ?_, rfl⟩
      intro hd
      obtain ⟨i, hi⟩ := mem_iUnion.mp hd
      exact hp (Or.inr ⟨i, hi.1, hi.2⟩)
    · rintro ⟨⟨x, y⟩, hxy, rfl⟩ (hx | ⟨i, hi, hε⟩)
      · exact x.property hx
      · exact hxy (mem_iUnion.mpr ⟨i, ⟨hi, hε⟩⟩)
  rw [← isOpen_compl_iff, heq]
  exact hf.isOpenMap _ hD.isOpen_compl

/-- Distance to the barrier, measured along the horizontal axis. -/
def flatCoefficient (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) : ℝ :=
  infDist (x, 0) (coefficientBarrier K ε)

/-- The flat coefficient is continuous without any positivity or finiteness hypotheses. -/
theorem continuous_flatCoefficient (K : ι → Set ℝ) (ε : ι → ℝ) :
    Continuous (flatCoefficient K ε) :=
  (continuous_infDist_pt (coefficientBarrier K ε)).comp
    (continuous_id.prodMk continuous_const)

/-- Distances give a nonnegative coefficient. -/
theorem flatCoefficient_nonneg (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) :
    0 ≤ flatCoefficient K ε x := infDist_nonneg

/-- A positive height on every band ensures that the coefficient vanishes only at the cut. -/
theorem flatCoefficient_eq_zero_iff (K : ι → Set ℝ) (ε : ι → ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i)
    (hε : ∀ i, 0 < ε i) (x : ℝ) : flatCoefficient K ε x = 0 ↔ x = 0 := by
  have hne : (coefficientBarrier K ε).Nonempty := ⟨(0, 0), Or.inl rfl⟩
  rw [flatCoefficient, ← (isClosed_coefficientBarrier K ε hK hloc).mem_iff_infDist_zero hne]
  constructor
  · rintro (hx | ⟨i, _, hi⟩)
    · exact hx
    · exact False.elim (not_le_of_gt (hε i) hi)
  · exact Or.inl

/-- The coefficient is at most the prescribed height on each band. -/
theorem flatCoefficient_le (K : ι → Set ℝ) (ε : ι → ℝ)
    (hε : ∀ i, 0 < ε i) {i : ι} {x : ℝ} (hx : x ∈ K i) :
    flatCoefficient K ε x ≤ ε i := by
  have hmem : (x, ε i) ∈ coefficientBarrier K ε := Or.inr ⟨i, hx, le_rfl⟩
  have hdist := infDist_le_dist_of_mem (x := (x, (0 : ℝ))) hmem
  simpa only [flatCoefficient, Prod.dist_eq, dist_self, Real.dist_eq, zero_sub,
    abs_neg, abs_of_pos (hε i), max_eq_right (hε i).le] using hdist

/-- Distance to the included vertical axis also bounds the coefficient by the longitude. -/
theorem flatCoefficient_le_abs (K : ι → Set ℝ) (ε : ι → ℝ) (x : ℝ) :
    flatCoefficient K ε x ≤ |x| := by
  have hmem : (0, 0) ∈ coefficientBarrier K ε := Or.inl rfl
  have hdist := infDist_le_dist_of_mem (x := (x, (0 : ℝ))) hmem
  simpa only [flatCoefficient, Prod.dist_eq, Real.dist_eq, sub_zero, abs_zero,
    max_eq_left (abs_nonneg x)] using hdist

/-- Arbitrary positive error bounds can be imposed on the quadratic coefficient term over
compact sets in the longitude bands. Compactness supplies the required finite height bounds. -/
theorem exists_flatCoefficient_control (K : ι → Set ℝ)
    (hK : ∀ i, IsClosed (K i))
    (hloc : LocallyFinite fun i ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K i)
    (B : ι → Set (ℝ × ℝ)) (hB : ∀ i, IsCompact (B i))
    (hBK : ∀ i, ∀ p ∈ B i, p.1 ∈ K i) (δ : ι → ℝ) (hδ : ∀ i, 0 < δ i) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ i, ∀ p ∈ B i, c p.1 * (max p.2 0) ^ 2 ≤ δ i) := by
  choose R hR hbound using fun i ↦
    ((hB i).image continuous_snd).isBounded.subset_ball_lt 0 0
  let ε := fun i ↦ δ i / (1 + (R i) ^ 2)
  have hden : ∀ i, 0 < 1 + (R i) ^ 2 := fun i ↦ by positivity
  have hε : ∀ i, 0 < ε i := fun i ↦ div_pos (hδ i) (hden i)
  refine ⟨flatCoefficient K ε, continuous_flatCoefficient K ε,
    flatCoefficient_nonneg K ε, flatCoefficient_eq_zero_iff K ε hK hloc hε,
    flatCoefficient_le_abs K ε, ?_⟩
  intro i p hp
  have hy : |p.2| < R i := by
    simpa only [mem_ball, Real.dist_eq, sub_zero] using hbound i ⟨p, hp, rfl⟩
  have hmax : 0 ≤ max p.2 0 := le_max_right _ _
  have hmaxR : max p.2 0 ≤ R i :=
    max_le ((le_abs_self _).trans hy.le) (hR i).le
  have hsquare : (max p.2 0) ^ 2 ≤ 1 + (R i) ^ 2 := by nlinarith
  have hcle := flatCoefficient_le K ε hε (hBK i p hp)
  have hprod : flatCoefficient K ε p.1 * (1 + (R i) ^ 2) ≤ δ i :=
    (le_div_iff₀ (hden i)).mp hcle
  exact (mul_le_mul_of_nonneg_left hsquare (flatCoefficient_nonneg K ε p.1)).trans hprod

/-- For a sequence of compact sets in escaping longitude bands, one coefficient makes the
quadratic correction tend uniformly to zero along every selection of points from those sets. -/
theorem exists_flatCoefficient_tendsto (K : ℕ → Set ℝ)
    (hK : ∀ n, IsClosed (K n))
    (hloc : LocallyFinite fun n ↦ (Subtype.val : PuncturedLongitude → ℝ) ⁻¹' K n)
    (B : ℕ → Set (ℝ × ℝ)) (hB : ∀ n, IsCompact (B n))
    (hBK : ∀ n, ∀ p ∈ B n, p.1 ∈ K n) :
    ∃ c : ℝ → ℝ, Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ x, c x ≤ |x|) ∧
      (∀ n, ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 ≤ 1 / ((n : ℝ) + 1)) ∧
      (∀ p : ℕ → ℝ × ℝ, (∀ n, p n ∈ B n) →
        Tendsto (fun n ↦ c (p n).1 * (max (p n).2 0) ^ 2) atTop (𝓝 0)) := by
  obtain ⟨c, hc, hc0, hczero, hcabs, hcontrol⟩ :=
    exists_flatCoefficient_control K hK hloc B hB hBK
      (fun n ↦ 1 / ((n : ℝ) + 1)) (fun n ↦ by positivity)
  refine ⟨c, hc, hc0, hczero, hcabs, hcontrol, ?_⟩
  intro p hp
  exact squeeze_zero (fun n ↦ mul_nonneg (hc0 _) (sq_nonneg _))
    (fun n ↦ hcontrol n (p n) (hp n)) tendsto_one_div_add_atTop_nhds_zero_nat

end TopologyByExample.PrueferAttachment
end

/-! ## Strip gates on compact fibre envelopes -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]

/-- The right cap is an open sector in which the rectangular gauge is horizontal. -/
def rightCap (δ : ℝ) : Set (ℝ × ℝ) :=
  {p | 0 < p.1 ∧ p.1 < δ ∧ |p.2| < p.1}

/-- The cap sector is open. -/
theorem isOpen_rightCap (δ : ℝ) : IsOpen (rightCap δ) :=
  (isOpen_lt continuous_const continuous_fst).inter
    ((isOpen_lt continuous_fst continuous_const).inter
      (isOpen_lt continuous_snd.abs continuous_fst))

/-- A positive cap contains a point on the horizontal axis. -/
theorem rightCap_nonempty {δ : ℝ} (hδ : 0 < δ) : (rightCap δ).Nonempty := by
  refine ⟨(δ / 2, 0), half_pos hδ, half_lt_self hδ, ?_⟩
  simpa using half_pos hδ

/-- A dense open set supplies a full coordinate rectangle in every positive right cap. -/
theorem exists_rightCap_rectangle {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) {δ : ℝ} (hδ : 0 < δ) :
    ∃ a b c d : ℝ, a < b ∧ c < d ∧
      Ioo a b ×ˢ Ioo c d ⊆ rightCap δ ∩ f ⁻¹' M := by
  obtain ⟨p, hpM, hp⟩ := (hdense.preimage hf.isOpenMap).exists_mem_open
    (isOpen_rightCap δ) (rightCap_nonempty hδ)
  have hnhds : rightCap δ ∩ f ⁻¹' M ∈ 𝓝 p :=
    ((isOpen_rightCap δ).inter (hM.preimage hf.continuous)).mem_nhds ⟨hp, hpM⟩
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp hnhds
  obtain ⟨a, b, hpab, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp hu
  obtain ⟨c, d, hpcd, hcd⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  exact ⟨a, b, c, d, hpab.1.trans hpab.2, hpcd.1.trans hpcd.2,
    (prod_mono hab hcd).trans huv⟩

/-- On a cap rectangle, a fibre envelope is cut out by one vertical inequality. -/
theorem mem_fibreTube_rightCap (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {p : ℝ × ℝ} {δ ε : ℝ} (hp : p ∈ rightCap δ) :
    (planeCoordinate e).symm p ∈ fibreTube e t ε ↔ p.1 ≤ ε := by
  rw [fibreTube_eq_sublevel]
  exact (congrArg (fun r : ℝ ↦ r ≤ ε)
    (fibreGauge_right_cap e t p hp.1.le hp.2.2.le)).to_iff

variable {A : Type*} [T2Space Y] [TopologicalSpace A] [Countable A]

/-- A compact fibre head has a small envelope with compact clopen origin trace and a
rectangular strip gate crossing its right edge. The entire gate lies in the prescribed
dense open strip, and the tube is exactly its left-hand part in these coordinates. -/
theorem exists_originEnvelope_gate (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U M : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U)
    (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε a b c d : ℝ, 0 < ε ∧ a < ε ∧ ε < b ∧ c < d ∧
      j '' fibreTube e t ε ⊆ U ∧
      IsClopen (o ⁻¹' (j '' fibreTube e t ε)) ∧
      IsCompact (o ⁻¹' (j '' fibreTube e t ε)) ∧
      (∀ p ∈ Ioo a b ×ˢ Ioo c d, j ((planeCoordinate e).symm p) ∈ M) ∧
      (∀ p ∈ Ioo a b ×ˢ Ioo c d,
        (planeCoordinate e).symm p ∈ fibreTube e t ε ↔ p.1 ≤ ε) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  let f := j ∘ (planeCoordinate e).symm
  obtain ⟨a, b, c, d, hab, hcd, hrect⟩ := exists_rightCap_rectangle
    (hj.comp (planeCoordinate e).symm.isOpenEmbedding) hM hdense hδ
  let B := fibreGauge e t '' (j ⁻¹' range o)
  have hB : B.Countable := ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, hεB⟩ := exists_width_avoiding_interval hB hab
  have hmid : (c + d) / 2 ∈ Ioo c d := by constructor <;> linarith
  have hcap := (hrect (show (ε, (c + d) / 2) ∈ Ioo a b ×ˢ Ioo c d from ⟨hε, hmid⟩)).1
  have hcompact : IsCompact (j '' fibreTube e t ε) :=
    (isCompact_fibreTube e t ε).image hj.continuous
  have hsub : j '' fibreTube e t ε ⊆ U := by
    rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hcap.2.1.le
  have htrace : o ⁻¹' (j '' fibreTube e t ε) =
      o ⁻¹' (j '' {p | fibreGauge e t p < ε}) := by
    ext a
    constructor
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      have hle : fibreGauge e t p ≤ ε := by rwa [fibreTube_eq_sublevel] at hp
      apply hle.lt_of_ne
      intro heq
      exact hεB ⟨p, ⟨a, hpa.symm⟩, heq⟩
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      rw [fibreTube_eq_sublevel]
      exact le_of_lt (show fibreGauge e t p < ε from hp)
  refine ⟨ε, a, b, c, d, hcap.1, hε.1, hε.2, hcd, hsub,
    ⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
    ho.isCompact_preimage hcompact, ?_, ?_⟩
  · rw [htrace]
    exact (hj.isOpenMap _ (isOpen_lt (continuous_fibreGauge e t) continuous_const)).preimage
      ho.continuous
  · exact fun p hp ↦ (hrect hp).2
  · exact fun p hp ↦ mem_fibreTube_rightCap e t (hrect hp).1

end TopologyByExample.PrueferAttachment
end

/-! ## Moving compact fibre envelopes into the strip -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- An open Cartesian rectangle has an explicit plane coordinate. -/
def rectanglePlaneCoordinate {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    (Ioo a b ×ˢ Ioo c d) ≃ₜ (ℝ × ℝ) :=
  (Homeomorph.Set.prod _ _).trans
    ((SeparatedRealSubsets.intervalReal a b hab).prodCongr
      (SeparatedRealSubsets.intervalReal c d hcd))

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- A compact set in an open plane can be moved into any nonempty relatively open patch,
with every point outside the plane fixed. -/
theorem exists_compression_into_open {V B K : Set Y} (hV : IsOpen V)
    (e : V ≃ₜ ℝ × ℝ) (hK : IsCompact K) (hKV : K ⊆ V)
    (hB : IsOpen B) (hne : (V ∩ B).Nonempty) :
    ∃ h : Y ≃ₜ Y, EqOn h id Vᶜ ∧ h '' K ⊆ B := by
  obtain ⟨p, hpV, hpB⟩ := hne
  let q : V := ⟨p, hpV⟩
  let e' := e.trans (Homeomorph.addRight (-e q))
  have hcenter : (e'.symm 0 : Y) = p := by
    have : e' q = 0 := by simp [e']
    have heq : e'.symm 0 = q := e'.injective (by rw [e'.apply_symm_apply, this])
    exact congrArg Subtype.val heq
  apply BrownMonotone.exists_compression_of_open_chart hV e' hK hKV
  rw [hcenter]
  exact hB.mem_nhds hpB

/-- A transported open rectangle is a plane without any ambient straightening hypothesis. -/
def transportedRectangleCoordinate {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    (f '' (Ioo a b ×ˢ Ioo c d)) ≃ₜ (ℝ × ℝ) :=
  (hf.isEmbedding.homeomorphImage _).symm.trans (rectanglePlaneCoordinate hab hcd)

/-- A compact set in a transported coordinate rectangle can be moved into a dense open
set, while fixing the complement of that rectangle. -/
theorem exists_rectangle_compression {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    {K M : Set Y} (hK : IsCompact K)
    (hKV : K ⊆ f '' (Ioo a b ×ˢ Ioo c d)) (hM : IsOpen M) (hdense : Dense M) :
    ∃ h : Y ≃ₜ Y, EqOn h id (f '' (Ioo a b ×ˢ Ioo c d))ᶜ ∧ h '' K ⊆ M := by
  have hV : IsOpen (f '' (Ioo a b ×ˢ Ioo c d)) :=
    hf.isOpenMap _ (isOpen_Ioo.prod isOpen_Ioo)
  have hne : (f '' (Ioo a b ×ˢ Ioo c d)).Nonempty :=
    ((nonempty_Ioo.mpr hab).prod (nonempty_Ioo.mpr hcd)).image f
  exact exists_compression_into_open hV (transportedRectangleCoordinate hf hab hcd)
    hK hKV hM (hdense.inter_open_nonempty _ hV hne)

variable {X : Type*} [TopologicalSpace X]

/-- A smaller closed fibre tube lies in the open rectangle of every larger width. -/
theorem fibreTube_subset_open_rectangle (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {ε η : ℝ} (hεη : ε < η) :
    fibreTube e t ε ⊆ planeCoordinate e ⁻¹'
      (Ioo (-(fibreHalfLine t : ℝ) - η) η ×ˢ Ioo (-η) η) := by
  intro p hp
  rcases hp with ⟨⟨hx, hx'⟩, hy, hy'⟩
  exact ⟨⟨by linarith, hx'.trans_lt hεη⟩, by linarith, hy'.trans_lt hεη⟩

/-- A compact fibre envelope can be moved wholly into the dense open strip by a motion
supported in any strictly larger tube. This constructs the motion from retained coordinates. -/
theorem exists_fibreTube_compression (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {ε η : ℝ} (hε : 0 < ε) (hεη : ε < η)
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) :
    ∃ h : Y ≃ₜ Y, EqOn h id (j '' fibreTube e t η)ᶜ ∧
      h '' (j '' fibreTube e t ε) ⊆ M := by
  let f := j ∘ (planeCoordinate e).symm
  have hf : IsOpenEmbedding f := hj.comp (planeCoordinate e).symm.isOpenEmbedding
  have hη : 0 < η := hε.trans hεη
  have hu : (0 : ℝ) ≤ fibreHalfLine t := (fibreHalfLine t).property
  have hab : -(fibreHalfLine t : ℝ) - η < η := by
    linarith
  have hcd : -η < η := by linarith
  have hKV : j '' fibreTube e t ε ⊆
      f '' (Ioo (-(fibreHalfLine t : ℝ) - η) η ×ˢ Ioo (-η) η) := by
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨planeCoordinate e p, fibreTube_subset_open_rectangle e t hεη hp, by simp [f]⟩
  obtain ⟨h, hfix, hinto⟩ := exists_rectangle_compression hf hab hcd
    ((isCompact_fibreTube e t ε).image hj.continuous) hKV hM hdense
  refine ⟨h, ?_, hinto⟩
  intro y hy
  apply hfix
  rintro ⟨p, hp, rfl⟩
  apply hy
  refine ⟨(planeCoordinate e).symm p, ?_, rfl⟩
  rw [fibreTube, mem_preimage, Homeomorph.apply_symm_apply]
  exact ⟨⟨hp.1.1.le, hp.1.2.le⟩, hp.2.1.le, hp.2.2.le⟩

variable {A : Type*} [TopologicalSpace A] [Countable A]

/-- Inside any prescribed neighborhood, a fibre envelope can be moved into the strip
while fixing all origins outside that envelope. The motion also fixes the complement of
a larger compact envelope contained in the prescribed neighborhood. -/
theorem exists_origin_preserving_compression (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U M : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U)
    (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε η : ℝ, ∃ h : Y ≃ₜ Y, 0 < ε ∧ ε < η ∧
      j '' fibreTube e t η ⊆ U ∧
      o ⁻¹' (j '' fibreTube e t ε) = o ⁻¹' (j '' fibreTube e t η) ∧
      EqOn h id (j '' fibreTube e t η)ᶜ ∧
      h '' (j '' fibreTube e t ε) ⊆ M ∧
      (∀ a, o a ∉ j '' fibreTube e t ε → h (o a) = o a) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  have hB : (fibreGauge e t '' (j ⁻¹' range o)).Countable :=
    ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, havoid⟩ := exists_width_avoiding hB hδ
  obtain ⟨η, hεη, hηδ, htrace⟩ := exists_larger_width_same_trace e t hj ho hε.2 havoid
  obtain ⟨h, hfix, hinto⟩ := exists_fibreTube_compression e t hj hε.1 hεη hM hdense
  refine ⟨ε, η, h, hε.1, hεη, ?_, htrace, hfix, hinto, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hηδ.le
  · intro a ha
    apply hfix
    intro hamem
    exact ha (show a ∈ o ⁻¹' (j '' fibreTube e t ε) from htrace.symm ▸ hamem)

end TopologyByExample.PrueferAttachment
end

/-! ## Simultaneous motions in disjoint locally finite supports -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {ι : Type*} [TopologicalSpace Y]

/-- Apply the motion belonging to the unique open piece containing the point, if there is one. -/
def disjointMotionMap (U : ι → Set Y) (h : ι → Y ≃ₜ Y) (x : Y) : Y := by
  classical
  exact if hx : ∃ i, x ∈ U i then h hx.choose x else x

/-- On each disjoint piece, the simultaneous map agrees with its prescribed motion. -/
theorem disjointMotionMap_apply_mem {U : ι → Set Y}
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j)) (h : ι → Y ≃ₜ Y)
    {i : ι} {x : Y} (hx : x ∈ U i) : disjointMotionMap U h x = h i x := by
  classical
  have hex : ∃ j, x ∈ U j := ⟨i, hx⟩
  have hi : hex.choose = i := by
    by_contra hne
    exact (Set.disjoint_left.1 (hdis hne)) hex.choose_spec hx
  simp only [disjointMotionMap, dite_eq_left hex, hi]

/-- A point outside every piece is fixed. -/
theorem disjointMotionMap_apply_notMem (U : ι → Set Y) (h : ι → Y ≃ₜ Y)
    {x : Y} (hx : ∀ i, x ∉ U i) : disjointMotionMap U h x = x := by
  classical
  simp only [disjointMotionMap, show ¬(∃ i, x ∈ U i) from fun ⟨i, hi⟩ ↦ hx i hi,
    dite_false]

/-- Outside every closed support, the simultaneous map is the identity. -/
theorem disjointMotionMap_eq_of_notMem (U K : ι → Set Y) (h : ι → Y ≃ₜ Y)
    (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) {x : Y} (hx : ∀ i, x ∉ K i) :
    disjointMotionMap U h x = x := by
  classical
  unfold disjointMotionMap
  split_ifs with hex
  · exact hfix hex.choose (hx hex.choose)
  · rfl

/-- The simultaneous map is continuous, including at points outside all open pieces. -/
theorem continuous_disjointMotionMap {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) :
    Continuous (disjointMotionMap U h) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : ∃ i, x ∈ U i
  · obtain ⟨i, hxi⟩ := hx
    apply (h i).continuous.continuousAt.congr_of_eventuallyEq
    filter_upwards [(hU i).mem_nhds hxi] with y hy
    exact disjointMotionMap_apply_mem hdis h hy
  · have hxK : x ∈ (⋃ i, K i)ᶜ := by
      intro hxK
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxK
      exact hx ⟨i, hKU i hi⟩
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [(hlocal.isClosed_iUnion hK).isOpen_compl.mem_nhds hxK] with y hy
    exact disjointMotionMap_eq_of_notMem U K h hfix
      (fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hi⟩))

/-- Fixing the complement of a closed support is preserved by inversion. -/
theorem symm_eqOn_compl {K : Set Y} (h : Y ≃ₜ Y) (hfix : EqOn h id Kᶜ) :
    EqOn h.symm id Kᶜ := by
  intro x hx
  apply h.injective
  simpa only [h.apply_symm_apply, id_eq] using (hfix hx).symm

/-- Simultaneously performing the inverse motions reverses the simultaneous map. -/
theorem disjointMotionMap_leftInverse {U K : ι → Set Y}
    (hKU : ∀ i, K i ⊆ U i) (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) :
    Function.LeftInverse (disjointMotionMap U fun i ↦ (h i).symm) (disjointMotionMap U h) := by
  intro x
  by_cases hx : ∃ i, x ∈ U i
  · obtain ⟨i, hxi⟩ := hx
    have hfixU : EqOn (h i) id (U i)ᶜ := fun y hy ↦ hfix i (fun hyK ↦ hy (hKU i hyK))
    have himage := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixU
    have hmem : h i x ∈ U i := himage ▸ mem_image_of_mem (h i) hxi
    rw [disjointMotionMap_apply_mem hdis h hxi,
      disjointMotionMap_apply_mem hdis (fun i ↦ (h i).symm) hmem]
    exact (h i).symm_apply_apply x
  · have hnot : ∀ i, x ∉ U i := fun i hi ↦ hx ⟨i, hi⟩
    rw [disjointMotionMap_apply_notMem U h hnot,
      disjointMotionMap_apply_notMem U (fun i ↦ (h i).symm) hnot]

/-- Simultaneous homeomorphisms on disjoint open pieces with locally finite closed supports. -/
def disjointMotion {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) : Y ≃ₜ Y where
  toFun := disjointMotionMap U h
  invFun := disjointMotionMap U fun i ↦ (h i).symm
  left_inv := disjointMotionMap_leftInverse hKU hdis h hfix
  right_inv := disjointMotionMap_leftInverse hKU hdis (fun i ↦ (h i).symm)
    (fun i ↦ symm_eqOn_compl (h i) (hfix i))
  continuous_toFun := continuous_disjointMotionMap hU hK hKU hlocal hdis h hfix
  continuous_invFun := continuous_disjointMotionMap hU hK hKU hlocal hdis
    (fun i ↦ (h i).symm) (fun i ↦ symm_eqOn_compl (h i) (hfix i))

/-- The glued homeomorphism retains every prescribed local motion. -/
theorem disjointMotion_apply_mem {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ)
    {i : ι} {x : Y} (hx : x ∈ U i) :
    disjointMotion hU hK hKU hlocal hdis h hfix x = h i x :=
  disjointMotionMap_apply_mem hdis h hx

/-- The glued homeomorphism fixes the complement of the union of its closed supports. -/
theorem disjointMotion_eq_of_notMem {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ)
    {x : Y} (hx : ∀ i, x ∉ K i) :
    disjointMotion hU hK hKU hlocal hdis h hfix x = x :=
  disjointMotionMap_eq_of_notMem U K h hfix hx

end TopologyByExample.PrueferAttachment
end

/-! ## Supported motions preserve a missing end -/

section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Z]
  {π : Y → Z} {z : Z} {V K : ℕ → Set Y} {H : Y → Y}

/-- A neighborhood of the missing end can be tightened so that the motion takes its
inverse image into the inverse image of the original neighborhood. -/
theorem motion_end_neighborhood (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, MapsTo H (V n) (V n))
    {U : Set Z} (hU : U ∈ 𝓝 z) :
    ∃ W ∈ 𝓝 z, π ⁻¹' W ⊆ (π ∘ H) ⁻¹' U := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hshrink U hU)
  let F := ⋃ n ∈ Finset.range N, K n
  have hF : IsCompact F := (Finset.range N).isCompact_biUnion fun n _ ↦ hK n
  have hzF : z ∉ π '' F := fun ⟨y, _, hy⟩ ↦ hz ⟨y, hy⟩
  refine ⟨U ∩ (π '' F)ᶜ, inter_mem hU ((hF.image hπ).isClosed.isOpen_compl.mem_nhds hzF), ?_⟩
  intro y hy
  by_cases hmem : y ∈ ⋃ n, K n
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    have hNn : N ≤ n := by
      by_contra hlt
      apply hy.2
      refine ⟨y, ?_, rfl⟩
      exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr (lt_of_not_ge hlt), hn⟩⟩
    exact hN n hNn (hpres n (hKV n hn))
  · change π (H y) ∈ U
    rw [hfix hmem]
    exact hy.1

/-- A supported region-preserving motion preserves convergence to the missing end. -/
theorem tendsto_motion_end (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, MapsTo H (V n) (V n))
    {A : Type*} {l : Filter A} {u : A → Y} (hu : Tendsto (π ∘ u) l (𝓝 z)) :
    Tendsto (π ∘ H ∘ u) l (𝓝 z) := by
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨W, hW, hWU⟩ := motion_end_neighborhood hπ hz hK hKV hshrink hfix hpres hU
  filter_upwards [hu hW] with a ha
  exact hWU ha

/-- A homeomorphism preserving each region preserves convergence to the missing end in
both directions. Compact supports give the required control even when regions are not compact. -/
theorem tendsto_motion_end_iff (hπ : Continuous π) (hz : z ∉ range π)
    (hK : ∀ n, IsCompact (K n)) (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ U ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, V n ⊆ π ⁻¹' U)
    (H : Y ≃ₜ Y) (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, H '' V n = V n)
    {A : Type*} {l : Filter A} {u : A → Y} :
    Tendsto (π ∘ H ∘ u) l (𝓝 z) ↔ Tendsto (π ∘ u) l (𝓝 z) := by
  have hmaps : ∀ n, MapsTo H (V n) (V n) :=
    fun n y hy ↦ hpres n ▸ mem_image_of_mem H hy
  have hmapsInv : ∀ n, MapsTo H.symm (V n) (V n) := by
    intro n y hy
    obtain ⟨x, hx, hxy⟩ := (show y ∈ H '' V n from (hpres n).symm ▸ hy)
    simpa only [← hxy, H.symm_apply_apply] using hx
  constructor
  · intro hu
    have ht := tendsto_motion_end hπ hz hK hKV hshrink (symm_eqOn_compl H hfix) hmapsInv hu
    simpa only [Function.comp_def, H.symm_apply_apply] using ht
  · exact tendsto_motion_end hπ hz hK hKV hshrink hfix hmaps

end TopologyByExample.PrueferAttachment
end

/-! ## Joining locally finite fibre envelopes through the strip -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {A : Type*} {ι : Type*}
  [TopologicalSpace Y] [T2Space Y] [TopologicalSpace A] [Countable A]
  {X : ι → Type*} [∀ i, TopologicalSpace (X i)]

/-- A disjoint locally finite family of fibre envelopes can be moved into the dense strip
by one homeomorphism. Every origin outside the selected envelopes stays fixed. -/
theorem exists_simultaneous_fibreTube_compression
    (e : ∀ i, X i ≃ₜ Complex.slitPlane) (t : ι → Fibre)
    (j : ∀ i, Attached (e i) → Y) (hj : ∀ i, IsOpenEmbedding (j i))
    {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ι → Set Y) (hV : ∀ i, IsOpen (V i))
    (hhead : ∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ V i)
    (hloc : LocallyFinite V) (hdis : Pairwise fun i k ↦ Disjoint (V i) (V k))
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε : ι → ℝ, ∃ H : Y ≃ₜ Y,
      (∀ i, 0 < ε i ∧ j i '' fibreTube (e i) (t i) (ε i) ⊆ V i ∧
        IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
        IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)))) ∧
      (∀ i, H '' (j i '' fibreTube (e i) (t i) (ε i)) ⊆ M ∩ V i) ∧
      EqOn H id (⋃ i, V i)ᶜ ∧
      (∀ a, (∀ i, o a ∉ j i '' fibreTube (e i) (t i) (ε i)) → H (o a) = o a) ∧
      ∃ K : ι → Set Y, (∀ i, IsCompact (K i) ∧ K i ⊆ V i) ∧
        EqOn H id (⋃ i, K i)ᶜ ∧ (∀ i, H '' V i = V i) := by
  choose ε η h hε hεη hsub htrace hfix hinto horigin using fun i ↦
    exists_origin_preserving_compression (e i) (t i) (hj i) ho (hV i) (hhead i) hM hdense
  let K := fun i ↦ j i '' fibreTube (e i) (t i) (η i)
  have hK : ∀ i, IsClosed (K i) := fun i ↦
    ((isCompact_fibreTube (e i) (t i) (η i)).image (hj i).continuous).isClosed
  have hlocal : LocallyFinite K := hloc.subset hsub
  let H := disjointMotion hV hK hsub hlocal hdis h hfix
  have hsmall : ∀ i, j i '' fibreTube (e i) (t i) (ε i) ⊆ K i := by
    intro i
    exact image_mono (fibreTube_mono (e i) (t i) (hεη i).le)
  have htraces : ∀ i, IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
      IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) := by
    intro i
    have hcompact := (isCompact_fibreTube (e i) (t i) (ε i)).image (hj i).continuous
    have hinterior : j i '' fibreTube (e i) (t i) (ε i) ⊆ interior (K i) :=
      (image_mono (fibreTube_subset_interior (e i) (t i) (hεη i))).trans
        ((hj i).isOpenMap.image_interior_subset _)
    have heq : o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) = o ⁻¹' interior (K i) := by
      apply Subset.antisymm (preimage_mono hinterior)
      intro a ha
      have haK : o a ∈ K i := (interior_subset : interior (K i) ⊆ K i) ha
      exact (htrace i).symm ▸ (show a ∈ o ⁻¹' K i from haK)
    refine ⟨⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
      ho.isCompact_preimage hcompact⟩
    rw [heq]
    exact isOpen_interior.preimage ho.continuous
  refine ⟨ε, H, fun i ↦ ⟨hε i, (hsmall i).trans (hsub i), htraces i⟩,
    ?_, ?_, ?_, K, ?_, ?_, ?_⟩
  · intro i
    rintro _ ⟨y, hy, rfl⟩
    change disjointMotion hV hK hsub hlocal hdis h hfix y ∈ M ∩ V i
    rw [disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix (hsub i (hsmall i hy))]
    refine ⟨hinto i (mem_image_of_mem (h i) hy), ?_⟩
    have hfixV : EqOn (h i) id (V i)ᶜ :=
      fun x hx ↦ hfix i (fun hxK ↦ hx (hsub i hxK))
    have hpres := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixV
    exact hpres ▸ mem_image_of_mem (h i) (hsub i (hsmall i hy))
  · intro y hy
    apply disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
    exact fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hsub i hi⟩)
  · intro a ha
    apply disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
    intro i hai
    exact ha i (show a ∈ o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) from
      (htrace i).symm ▸ hai)
  · exact fun i ↦ ⟨(isCompact_fibreTube (e i) (t i) (η i)).image (hj i).continuous,
      hsub i⟩
  · intro y hy
    exact disjointMotion_eq_of_notMem hV hK hsub hlocal hdis h hfix
      (fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hi⟩))
  · intro i
    have hfixV : EqOn (h i) id (V i)ᶜ :=
      fun x hx ↦ hfix i (fun hxK ↦ hx (hsub i hxK))
    have hpres := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixV
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      change disjointMotion hV hK hsub hlocal hdis h hfix x ∈ V i
      rw [disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix hx]
      exact hpres ▸ mem_image_of_mem (h i) hx
    · intro hy
      obtain ⟨x, hx, hxy⟩ := (show y ∈ h i '' V i from hpres.symm ▸ hy)
      refine ⟨x, hx, ?_⟩
      exact (disjointMotion_apply_mem hV hK hsub hlocal hdis h hfix hx).trans hxy

/-- Pulling back a plane by an ambient homeomorphism gives an explicit plane chart. -/
def pullbackPlaneCoordinate (H : Y ≃ₜ Y) {M : Set Y} (eM : M ≃ₜ (ℝ × ℝ)) :
    (H ⁻¹' M) ≃ₜ (ℝ × ℝ) :=
  (H.isEmbedding.homeomorphOfSubsetRange (fun y _ ↦ H.surjective y)).trans eM

omit [T2Space Y] in
/-- Every compact subset of an open plane lies in the interior of a compact coordinate
ball. In particular, finitely many joined fibre envelopes admit one tame compact enclosure. -/
theorem exists_coordinate_enclosure {G K : Set Y} (hG : IsOpen G)
    (eG : G ≃ₜ (ℝ × ℝ)) (hK : IsCompact K) (hKG : K ⊆ G) :
    ∃ r : ℝ, 0 < r ∧ K ⊆ interior (BrownMonotone.chartClosedBall eG r) ∧
      IsCompact (BrownMonotone.chartClosedBall eG r) ∧
      BrownMonotone.chartClosedBall eG r ⊆ G := by
  have hcompact : IsCompact ((Subtype.val : G → Y) ⁻¹' K) :=
    IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hK (by simpa using hKG)
  obtain ⟨r, hr, hbound⟩ := (hcompact.image eG.continuous).isBounded.subset_ball_lt 0 0
  let f : ℝ × ℝ → Y := fun p ↦ (eG.symm p : Y)
  have hf : IsOpenEmbedding f := BrownMonotone.isOpenEmbedding_chart hG eG
  refine ⟨r, hr, ?_, BrownMonotone.isCompact_chartClosedBall eG r,
    BrownMonotone.chartClosedBall_subset eG r⟩
  intro y hy
  have hymem : y ∈ f '' Metric.ball 0 r := by
    refine ⟨eG ⟨y, hKG hy⟩, hbound ⟨⟨y, hKG hy⟩, hy, rfl⟩, ?_⟩
    simp [f]
  have hsub : f '' Metric.ball 0 r ⊆ BrownMonotone.chartClosedBall eG r :=
    image_mono Metric.ball_subset_closedBall
  exact interior_mono hsub ((hf.isOpenMap _ Metric.isOpen_ball).interior_eq.symm ▸ hymem)

/-- A dense open plane can be enlarged around a disjoint locally finite family of fibre
heads, with an exact origin trace and with all changes confined to their specified supports.
The resulting plane and its ambient placement are constructed by supported homeomorphisms. -/
theorem exists_joined_fibre_plane
    (e : ∀ i, X i ≃ₜ Complex.slitPlane) (t : ι → Fibre)
    (j : ∀ i, Attached (e i) → Y) (hj : ∀ i, IsOpenEmbedding (j i))
    {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ι → Set Y) (hV : ∀ i, IsOpen (V i))
    (hhead : ∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ V i)
    (hloc : LocallyFinite V) (hdis : Pairwise fun i k ↦ Disjoint (V i) (V k))
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) (eM : M ≃ₜ (ℝ × ℝ))
    (horigins : ∀ a, o a ∉ M) :
    ∃ ε : ι → ℝ, ∃ H : Y ≃ₜ Y,
      (∀ i, 0 < ε i ∧ j i '' fibreTube (e i) (t i) (ε i) ⊆ V i ∧
        IsClopen (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i))) ∧
        IsCompact (o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)))) ∧
      IsOpen (H ⁻¹' M) ∧ Nonempty ((H ⁻¹' M) ≃ₜ (ℝ × ℝ)) ∧
      (∀ i, (j i ∘ fibre (e i)) '' Iic (t i) ⊆ H ⁻¹' M) ∧
      o ⁻¹' (H ⁻¹' M) = ⋃ i, o ⁻¹' (j i '' fibreTube (e i) (t i) (ε i)) ∧
      EqOn H id (⋃ i, V i)ᶜ ∧
      (∀ y, y ∉ ⋃ i, V i → (y ∈ H ⁻¹' M ↔ y ∈ M)) := by
  obtain ⟨ε, H, hε, hinto, hfix, hfixed_origins, _⟩ :=
    exists_simultaneous_fibreTube_compression e t j hj ho V hV hhead hloc hdis hM hdense
  refine ⟨ε, H, hε, hM.preimage H.continuous, ⟨pullbackPlaneCoordinate H eM⟩, ?_,
    ?_, hfix, ?_⟩
  · intro i y hy
    exact (hinto i (mem_image_of_mem H (interior_subset
      ((transported_fibreTube (e i) (t i) (hj i) (hε i).1).2 hy)))).1
  · ext a
    constructor
    · intro ha
      by_contra hnot
      have hmissing : ∀ i, o a ∉ j i '' fibreTube (e i) (t i) (ε i) :=
        fun i hi ↦ hnot (mem_iUnion.mpr ⟨i, hi⟩)
      exact horigins a (by simpa only [mem_preimage, hfixed_origins a hmissing] using ha)
    · intro ha
      obtain ⟨i, hi⟩ := mem_iUnion.mp ha
      exact (hinto i (mem_image_of_mem H hi)).1
  · intro y hy
    change H y ∈ M ↔ y ∈ M
    rw [hfix hy]
    rfl

end TopologyByExample.PrueferAttachment
end

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SmallDiagonal
section _Consolidated_005

/-!
# Hušek's small diagonal

The definition was written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` has a *small diagonal* (Hušek) if every uncountable subset of
`(X × X) \ Δ` contains an uncountable subset whose closure is disjoint from the diagonal `Δ`. -/
def HasSmallDiagonal (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set (X × X), ¬ S.Countable → (∀ p ∈ S, p.1 ≠ p.2) →
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ p ∈ closure T, p.1 ≠ p.2

end TopologyByExample.OpenProblems

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.SpecialPoints
section _Consolidated_006

/-!
# P-points, weak P-points and punctured compact spaces

A P-point has a neighbourhood filter closed under countable intersections.
A weak P-point is outside the closure of every countable set avoiding it.
Removing a weak P-point from a compact Hausdorff space gives an ω-bounded
space; removing a point which is not a P-point prevents strong ω-boundedness.
The point-existence theorem is a separate obligation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.SpecialPoints

variable {X : Type*} [TopologicalSpace X]

/-- A P-point has a neighbourhood filter closed under countable intersections. -/
def IsPPoint (p : X) : Prop := CountableInterFilter (𝓝 p)

/-- A weak P-point is not a limit of any countable subset avoiding that point. -/
def IsWeakPPoint (p : X) : Prop :=
  ∀ s : Set X, s.Countable → p ∉ s → p ∉ closure s

/-- The subspace obtained by removing a specified point. -/
abbrev Punctured (p : X) := ↥({p}ᶜ : Set X)

/-- Every P-point of a T₁ space is a weak P-point. -/
theorem IsPPoint.isWeakPPoint [T1Space X] {p : X} (hp : IsPPoint p) : IsWeakPPoint p := by
  let : CountableInterFilter (𝓝 p) := hp
  intro s hs hps hcl
  have : Countable s := hs.to_subtype
  have hn : (⋂ x : s, ({x.val}ᶜ : Set X)) ∈ 𝓝 p :=
    countable_iInter_mem.mpr fun x ↦ isOpen_compl_singleton.mem_nhds
      (show p ≠ x.val from fun he ↦ hps (he ▸ x.property))
  have hsc : sᶜ ∈ 𝓝 p := mem_of_superset hn (by
    intro x hx hxs
    exact (mem_iInter.mp hx ⟨x, hxs⟩) rfl)
  obtain ⟨x, hxc, hxs⟩ := mem_closure_iff_nhds.mp hcl _ hsc
  exact hxc hxs

/-- Removing a weak P-point from a compact Hausdorff space preserves compact closures
of countable subsets. -/
theorem IsWeakPPoint.omegaBounded_punctured [CompactSpace X] {p : X}
    (hp : IsWeakPPoint p) (s : Set (Punctured p)) (hs : s.Countable) :
    IsCompact (closure s) := by
  have hpc : p ∉ closure (Subtype.val '' s) := hp _ (hs.image _) (by
    rintro ⟨x, -, hx⟩
    exact x.property hx)
  have hr : closure (Subtype.val '' s) ⊆ range (Subtype.val : Punctured p → X) := by
    intro x hx
    exact ⟨⟨x, fun he ↦ hpc (he ▸ hx)⟩, rfl⟩
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact IsInducing.subtypeVal.isCompact_preimage' isClosed_closure.isCompact hr

/-- A punctured compact Hausdorff space is locally compact. -/
theorem locallyCompactSpace_punctured [CompactSpace X] [T2Space X] (p : X) :
    LocallyCompactSpace (Punctured p) := isOpen_compl_singleton.locallyCompactSpace

/-- If every sigma-compact subset of a punctured compact Hausdorff space has compact
closure, then the removed point is a P-point. -/
theorem isPPoint_of_stronglyOmegaBounded_punctured [CompactSpace X] [T2Space X] (p : X)
    (h : ∀ s : Set (Punctured p), IsSigmaCompact s → IsCompact (closure s)) : IsPPoint p := by
  refine ⟨fun S hS hSn ↦ ?_⟩
  have : Countable S := hS.to_subtype
  choose V hVU hVo hpV using fun U : S ↦ mem_nhds_iff.mp (hSn U.val U.property)
  let K (U : S) : Set (Punctured p) := Subtype.val ⁻¹' (V U)ᶜ
  have hK (U : S) : IsCompact (K U) := by
    apply IsInducing.subtypeVal.isCompact_preimage' (hVo U).isClosed_compl.isCompact
    intro x hx
    exact ⟨⟨x, fun he ↦ hx (he ▸ hpV U)⟩, rfl⟩
  have hcomp := h (⋃ U : S, K U) (isSigmaCompact_iUnion_of_isCompact K hK)
  have hclosed : IsClosed (Subtype.val '' closure (⋃ U : S, K U)) :=
    (hcomp.image continuous_subtypeVal).isClosed
  have hpnot : p ∉ Subtype.val '' closure (⋃ U : S, K U) := by
    rintro ⟨x, -, hx⟩
    exact x.property hx
  apply mem_of_superset (hclosed.isOpen_compl.mem_nhds hpnot)
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  by_contra hxu
  have hxV : x ∉ V ⟨U, hU⟩ := fun hv ↦ hxu (hVU ⟨U, hU⟩ hv)
  have hxp : x ≠ p := fun he ↦ hxV (he ▸ hpV ⟨U, hU⟩)
  exact hx ⟨⟨x, hxp⟩, subset_closure (mem_iUnion.mpr ⟨⟨U, hU⟩, hxV⟩), rfl⟩

/-- Removing a point that is not a P-point produces a sigma-compact subset without
compact closure. -/
theorem exists_isSigmaCompact_not_isCompact_closure [CompactSpace X] [T2Space X]
    {p : X} (hp : ¬IsPPoint p) :
    ∃ s : Set (Punctured p), IsSigmaCompact s ∧ ¬IsCompact (closure s) := by
  by_contra! h
  exact hp (isPPoint_of_stronglyOmegaBounded_punctured p h)

end TopologyByExample.SpecialPoints

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.OKPoints
section _Consolidated_007

/-!
# OK points and weak P-points

An uncountable OK family of neighbourhoods rules out accumulation from a
countable set. This is the point-level implication used in the ZFC weak
P-point construction; existence of an OK point is a separate theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.SpecialPoints

variable {X : Type*} [TopologicalSpace X]

/-- The OK property with neighbourhoods indexed by a type `ι`: each sequence of
neighbourhoods has a family whose n-fold intersections refine its nth member. -/
def IsOKPoint (ι : Type*) (p : X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝓝 p) → ∃ V : ι → Set X,
    (∀ i, V i ∈ 𝓝 p) ∧ ∀ s : Finset ι, s.Nonempty → (⋂ i ∈ s, V i) ⊆ U s.card

/-- Every P-point is an OK point for any index type. -/
theorem IsPPoint.isOKPoint {p : X} (hp : IsPPoint p) (ι : Type*) : IsOKPoint ι p := by
  let : CountableInterFilter (𝓝 p) := hp
  intro U hU
  refine ⟨fun _ ↦ ⋂ n, U n, fun _ ↦ countable_iInter_mem.mpr hU, fun s hs x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs
  exact mem_iInter.mp (mem_iInter₂.mp hx i hi) s.card

/-- An OK point with an uncountable index set is a weak P-point in a T₁ space. -/
theorem IsOKPoint.isWeakPPoint [T1Space X] {ι : Type*} [Uncountable ι]
    {p : X} (hp : IsOKPoint ι p) : IsWeakPPoint p := by
  classical
  intro D hD hpD hpcl
  rcases D.eq_empty_or_nonempty with he | hne
  · simp only [he, closure_empty, mem_empty_iff_false] at hpcl
  let : Countable D := hD.to_subtype
  let : Nonempty D := hne.to_subtype
  let : Encodable D := Encodable.ofCountable D
  let e : ℕ → D := fun n ↦ (Encodable.decode (α := D) n).getD (Classical.arbitrary D)
  have he : Function.Surjective e := fun d ↦ ⟨Encodable.encode d, by simp [e]⟩
  let F (n : ℕ) : Set X := (fun k ↦ (e k).val) '' Iio n
  have hF (n : ℕ) : (F n).Finite := (finite_Iio n).image _
  have hpF (n : ℕ) : p ∉ F n := by
    rintro ⟨k, _, hk⟩
    exact hpD (hk ▸ (e k).property)
  obtain ⟨V, hV, hVU⟩ := hp (fun n ↦ (F n)ᶜ)
    (fun n ↦ (hF n).isClosed.isOpen_compl.mem_nhds (hpF n))
  have hmeet (i : ι) : ∃ d : D, d.val ∈ V i := by
    obtain ⟨x, hxV, hxD⟩ := mem_closure_iff_nhds.mp hpcl _ (hV i)
    exact ⟨⟨x, hxD⟩, hxV⟩
  choose f hf using hmeet
  have hinf : ∃ d : D, (f ⁻¹' {d}).Infinite := by
    by_contra! h
    have : Countable ι := Set.Countable.of_preimage_singleton (fun d ↦ (h d).countable)
    exact Set.not_countable_univ (Set.countable_univ : (univ : Set ι).Countable)
  obtain ⟨d, hd⟩ := hinf
  obtain ⟨n, hn⟩ := he d
  obtain ⟨s, hsf, hscard⟩ := hd.exists_subset_card_eq (n + 1)
  have hsne : s.Nonempty := Finset.card_pos.mp (hscard ▸ Nat.succ_pos n)
  have hdV : d.val ∈ ⋂ i ∈ s, V i := by
    apply mem_iInter₂.mpr
    intro i hi
    have hfi : f i = d := hsf hi
    simpa only [hfi] using hf i
  have hdnot := hVU s hsne hdV
  apply hdnot
  rw [hscard]
  exact ⟨n, Nat.lt_succ_self n, congrArg Subtype.val hn⟩

end TopologyByExample.SpecialPoints

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.SplittingNumber
section _Consolidated_008

/-!
# Splitting families and the splitting number

The splitting number is the least size of a family that splits every infinite
subset of the naturals. Countable families fail by a decreasing-set recursion
and the canonical countable pseudointersection lemma. The small-family
interface returns an actual infinite set almost contained in or almost
disjoint from each member, as needed in countably compact extensions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.CardinalCharacteristics

/-- A subset splits another set when both resulting pieces are infinite. -/
def Splits (S A : Set ℕ) : Prop := (A ∩ S).Infinite ∧ (A \ S).Infinite

/-- Every infinite set is split by some member of the family. -/
def IsSplitting (𝒮 : Set (Set ℕ)) : Prop :=
  ∀ A : Set ℕ, A.Infinite → ∃ S ∈ 𝒮, Splits S A

/-- A splitter must itself be infinite. -/
theorem Splits.infinite_left {S A : Set ℕ} (h : Splits S A) : S.Infinite :=
  h.1.mono inter_subset_right

/-- The family of all infinite subsets splits every infinite set. -/
theorem isSplitting_infinite : IsSplitting {S : Set ℕ | S.Infinite} := by
  intro A hA
  obtain ⟨S, hSA, hS, hAS⟩ := exists_infinite_subset_infinite_sdiff hA
  refine ⟨S, hS, ?_, hAS⟩
  exact hS.mono (fun _ h ↦ ⟨hSA h, h⟩)

/-- Discarding finite members preserves a splitting family. -/
theorem IsSplitting.infinite_members {𝒮 : Set (Set ℕ)} (h : IsSplitting 𝒮) :
    IsSplitting {S ∈ 𝒮 | S.Infinite} := by
  intro A hA
  obtain ⟨S, hS, hs⟩ := h A hA
  exact ⟨S, ⟨hS, hs.infinite_left⟩, hs⟩

namespace SplittingNumber

/-- Select an infinite side of a two-part division. -/
def side (A S : Set ℕ) : Set ℕ := by
  classical
  exact if (A ∩ S).Infinite then A ∩ S else A \ S

/-- The selected side is a subset of the original set. -/
theorem side_subset (A S : Set ℕ) : side A S ⊆ A := by
  classical
  unfold side
  split_ifs <;> exact fun _ h ↦ h.1

/-- Dividing an infinite set always leaves an infinite selected side. -/
theorem infinite_side {A : Set ℕ} (hA : A.Infinite) (S : Set ℕ) : (side A S).Infinite := by
  classical
  unfold side
  split_ifs with h
  · exact h
  · have hf : (A ∩ S).Finite := not_infinite.mp h
    apply (hA.sdiff hf).mono
    rintro x ⟨hxA, hx⟩
    exact ⟨hxA, fun hxS ↦ hx ⟨hxA, hxS⟩⟩

/-- Successively decide the sides of an enumerated family. -/
def decisions (S : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => univ
  | n + 1 => side (decisions S n) (S n)

/-- Every decision set is infinite. -/
theorem infinite_decisions (S : ℕ → Set ℕ) (n : ℕ) : (decisions S n).Infinite := by
  induction n with
  | zero => exact infinite_univ
  | succ n ih => exact infinite_side ih (S n)

/-- Decision sets decrease with their index. -/
theorem antitone_decisions (S : ℕ → Set ℕ) : Antitone (decisions S) :=
  antitone_nat_of_succ_le (fun _ ↦ side_subset _ _)

/-- A countable sequence of subsets misses an infinite set it can split. -/
theorem exists_unsplit_sequence (S : ℕ → Set ℕ) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ n, ¬Splits (S n) A := by
  classical
  obtain ⟨A, hA, ha⟩ := exists_infinite_forall_almostSubset
    (infinite_decisions S) (fun _ _ h ↦ almostSubset_of_subset (antitone_decisions S h))
  refine ⟨A, hA, ?_⟩
  intro n hs
  have hsub := ha (n + 1)
  change (A \ side (decisions S n) (S n)).Finite at hsub
  unfold side at hsub
  split_ifs at hsub with h
  · exact hs.2 (hsub.subset (fun x hx ↦ ⟨hx.1, fun h' ↦ hx.2 h'.2⟩))
  · exact hs.1 (hsub.subset (fun x hx ↦ ⟨hx.1, fun h' ↦ h'.2 hx.2⟩))

end SplittingNumber

/-- No countable family is splitting. -/
theorem not_isSplitting_of_countable {𝒮 : Set (Set ℕ)} (h𝒮 : 𝒮.Countable) :
    ¬IsSplitting 𝒮 := by
  classical
  intro hs
  obtain ⟨S, hS, _⟩ := hs univ infinite_univ
  let : Nonempty 𝒮 := ⟨⟨S, hS⟩⟩
  let : Countable 𝒮 := h𝒮.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat 𝒮
  obtain ⟨A, hA, ha⟩ := SplittingNumber.exists_unsplit_sequence (fun n ↦ (e n).val)
  obtain ⟨T, hT, ht⟩ := hs A hA
  obtain ⟨n, hn⟩ := he ⟨T, hT⟩
  exact ha n (by simpa only [hn] using ht)

/-- The least cardinality of a splitting family. -/
def splittingNumber : Cardinal := sInf {κ | ∃ 𝒮 : Set (Set ℕ), IsSplitting 𝒮 ∧ #𝒮 = κ}

/-- A splitting family attains the defining minimum. -/
theorem exists_splitting_cardinal_eq :
    ∃ 𝒮 : Set (Set ℕ), IsSplitting 𝒮 ∧ #𝒮 = splittingNumber := by
  change splittingNumber ∈ {κ | ∃ 𝒮 : Set (Set ℕ), IsSplitting 𝒮 ∧ #𝒮 = κ}
  exact csInf_mem ⟨_, {S | S.Infinite}, isSplitting_infinite, rfl⟩

/-- Every splitting family has size at least the splitting number. -/
theorem IsSplitting.splittingNumber_le {𝒮 : Set (Set ℕ)} (h𝒮 : IsSplitting 𝒮) :
    splittingNumber ≤ #𝒮 := csInf_le' ⟨𝒮, h𝒮, rfl⟩

/-- The splitting number is uncountable. -/
theorem aleph0_lt_splittingNumber : ℵ₀ < splittingNumber := by
  obtain ⟨𝒮, h𝒮, hc⟩ := exists_splitting_cardinal_eq
  rw [← hc]
  by_contra! h
  exact not_isSplitting_of_countable (le_aleph0_iff_set_countable.mp h) h𝒮

/-- The splitting number is at least aleph one. -/
theorem aleph_one_le_splittingNumber : aleph 1 ≤ splittingNumber := by
  rw [← succ_aleph0]
  exact Order.succ_le_of_lt aleph0_lt_splittingNumber

/-- The splitting number does not exceed the continuum. -/
theorem splittingNumber_le_continuum : splittingNumber ≤ continuum := by
  apply isSplitting_infinite.splittingNumber_le.trans
  exact (mk_set_le _).trans (by simp)

/-- A small family has an infinite set almost lying on one side of each member. -/
theorem exists_unsplit_of_cardinal_lt {𝒮 : Set (Set ℕ)} (h𝒮 : #𝒮 < splittingNumber) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ S ∈ 𝒮, A ⊆* S ∨ A ⊆* Sᶜ := by
  have hn : ¬IsSplitting 𝒮 := fun h ↦ h𝒮.not_ge h.splittingNumber_le
  simp only [IsSplitting, not_forall, not_exists, not_and] at hn
  obtain ⟨A, hA, hs⟩ := hn
  refine ⟨A, hA, ?_⟩
  intro S hS
  have h := hs S hS
  by_cases hfin : (A \ S).Finite
  · exact Or.inl hfin
  · right
    have hf : (A ∩ S).Finite := by
      by_contra hn
      exact h ⟨hn, hfin⟩
    exact hf.subset (fun x hx ↦ ⟨hx.1, not_not.mp hx.2⟩)

/-- CH identifies the splitting number with the continuum. -/
theorem splittingNumber_eq_of_ch (hCH : continuum.{0} = aleph 1) :
    splittingNumber = continuum := by
  apply splittingNumber_le_continuum.antisymm
  rw [hCH]
  exact aleph_one_le_splittingNumber

end TopologyByExample.CardinalCharacteristics

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SquareGrid
section _Consolidated_009

/-!
# Recognizing rows and columns in a topological square

Call two points neighbours if they belong to a common minimal infinite
irreducible closed set. Suppose each point has only finitely many exceptions
to this relation. In the square, two points then lie on a common row or
column precisely when they have infinitely many common neighbours.

Indeed, a closed irreducible subset of a product is a rectangle, so a minimal
infinite one lies on a single line. Two points differing in both coordinates
can therefore have at most two common neighbours. Conversely, a row or column
inherits the neighbour relation of the factor.

Thus each homeomorphism of the square preserves the grid. Its action on one
row determines whether it preserves or exchanges the two directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X]

/-- Two points are neighbours if they share a minimal infinite closed irreducible set. -/
@[expose] public def Neighbours (x y : X) : Prop :=
  ∃ B : Set X, IsClosed B ∧ IsPreirreducible B ∧ B.Infinite ∧
    (∀ C : Set X, IsClosed C → IsPreirreducible C → C.Infinite → C ⊆ B → B ⊆ C) ∧
    x ∈ B ∧ y ∈ B

private theorem Neighbours.image {Y : Type} [TopologicalSpace Y]
    {x y : X} (h : Neighbours x y) {f : X → Y} {g : Y → X}
    (hf : Continuous f) (hc : IsClosedMap f) (hg : Continuous g)
    (hinv : Function.LeftInverse g f) : Neighbours (f x) (f y) := by
  obtain ⟨B, hb, hir, hi, hmin, hx, hy⟩ := h
  refine ⟨f '' B, hc B hb, hir.image _ hf.continuousOn, hi.image hinv.injective.injOn, ?_,
    mem_image_of_mem _ hx, mem_image_of_mem _ hy⟩
  intro C hC hp hci hsub
  have he : g '' C = f ⁻¹' C := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨v, _, rfl⟩ := hsub hw
      simpa [hinv v] using hw
    · exact fun hz ↦ ⟨f z, hz, hinv z⟩
  apply image_subset_iff.mpr
  apply hmin _ (hC.preimage hf)
  · rw [← he]
    exact hp.image _ hg.continuousOn
  · intro hfin
    apply hci
    apply (hfin.image f).subset
    intro z hz
    obtain ⟨v, _, rfl⟩ := hsub hz
    exact ⟨v, hz, rfl⟩
  · intro z hz
    obtain ⟨v, hv, heq⟩ := hsub hz
    exact hinv.injective heq ▸ hv

private def Aligned (p q : X × X) : Prop := p.1 = q.1 ∨ p.2 = q.2

private theorem rectangle {B : Set (X × X)} (hB : IsClosed B) (hir : IsPreirreducible B)
    {p q : X × X} (hp : p ∈ B) (hq : q ∈ B) : (p.1, q.2) ∈ B := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    isOpen_prod_iff.mp hB.isOpen_compl p.1 q.2 hn
  obtain ⟨z, hz, h1, h2⟩ := hir _ _ (hu.preimage continuous_fst)
    (hv.preimage continuous_snd) ⟨p, hp, hx⟩ ⟨q, hq, hy⟩
  exact hd (show z ∈ U ×ˢ V from ⟨h1, h2⟩) hz

variable [T1Space X]

private theorem aligned_of_neighbours {p q : X × X} (h : Neighbours p q) : Aligned p q := by
  obtain ⟨B, hb, hir, _, hmin, hp, hq⟩ := h
  by_cases h1 : p.1 = q.1
  · exact Or.inl h1
  let f : X × X → X × X := fun z ↦ (z.1, p.2)
  have hsub : closure (f '' B) ⊆ B := by
    apply closure_minimal _ hb
    rintro _ ⟨z, hz, rfl⟩
    exact rectangle hb hir hz hp
  have hc : IsPreirreducible (closure (f '' B)) :=
    (hir.image f (continuous_fst.prodMk continuous_const).continuousOn).closure
  have hi : (closure (f '' B)).Infinite := by
    intro hfin
    have he := hfin.isDiscrete.subsingleton_of_isPreirreducible hc
      (subset_closure (mem_image_of_mem f hp)) (subset_closure (mem_image_of_mem f hq))
    have heq := congrArg Prod.fst he
    exact h1 heq
  have hs : closure (f '' B) ⊆ Prod.snd ⁻¹' {p.2} := by
    apply closure_minimal _ (isClosed_singleton.preimage continuous_snd)
    rintro _ ⟨z, _, rfl⟩
    exact rfl
  exact Or.inr (show q.2 = p.2 from hs (hmin _ isClosed_closure hc hi hsub hq)).symm

private theorem aligned_of_common {p q : X × X}
    (h : {z | Neighbours p z ∧ Neighbours q z}.Infinite) : Aligned p q := by
  by_contra hn
  obtain ⟨hf, hs⟩ := not_or.mp hn
  apply h
  apply ((finite_singleton (p.1, q.2)).insert (q.1, p.2)).subset
  rintro z ⟨hp, hq⟩
  rcases aligned_of_neighbours hp with h1 | h1 <;>
    rcases aligned_of_neighbours hq with h2 | h2
  · exact (hf (h1.trans h2.symm)).elim
  · exact Or.inr (Prod.ext h1.symm h2.symm)
  · exact Or.inl (Prod.ext h2.symm h1.symm)
  · exact (hs (h1.trans h2.symm)).elim

variable [Infinite X]

private theorem common_of_aligned (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    {p q : X × X} (hpq : Aligned p q) :
    {z | Neighbours p z ∧ Neighbours q z}.Infinite := by
  obtain ⟨x, y⟩ := p
  obtain ⟨u, v⟩ := q
  change x = u ∨ y = v at hpq
  rcases hpq with rfl | rfl
  · have hi := ((h y).union (h v)).infinite_compl
    apply (hi.image (f := fun t ↦ (x, t)) (fun a _ b _ e ↦ congrArg Prod.snd e)).mono
    rintro _ ⟨t, ht, rfl⟩
    have hn : Neighbours y t ∧ Neighbours v t := by simpa using ht
    exact ⟨hn.1.image (continuous_const.prodMk continuous_id) (isClosedMap_prodMk_left x)
      continuous_snd (fun _ ↦ rfl), hn.2.image (continuous_const.prodMk continuous_id)
      (isClosedMap_prodMk_left x) continuous_snd (fun _ ↦ rfl)⟩
  · have hi := ((h x).union (h u)).infinite_compl
    apply (hi.image (f := fun t ↦ (t, y)) (fun a _ b _ e ↦ congrArg Prod.fst e)).mono
    rintro _ ⟨t, ht, rfl⟩
    have hn : Neighbours x t ∧ Neighbours u t := by simpa using ht
    exact ⟨hn.1.image (continuous_id.prodMk continuous_const) (isClosedMap_prodMk_right y)
      continuous_fst (fun _ ↦ rfl), hn.2.image (continuous_id.prodMk continuous_const)
      (isClosedMap_prodMk_right y) continuous_fst (fun _ ↦ rfl)⟩

private theorem preserves_grid (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    (e : X × X ≃ₜ X × X) {p q : X × X} (hpq : Aligned p q) : Aligned (e p) (e q) := by
  apply aligned_of_common
  apply ((common_of_aligned h hpq).image e.injective.injOn).mono
  rintro _ ⟨z, ⟨hp, hq⟩, rfl⟩
  exact ⟨hp.image e.continuous e.isClosedMap e.symm.continuous e.symm_apply_apply,
    hq.image e.continuous e.isClosedMap e.symm.continuous e.symm_apply_apply⟩

private theorem split_grid (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    (e : X × X ≃ₜ X × X) {a b : X} (hab : a ≠ b)
    (hdir : (e (a, a)).2 = (e (b, a)).2) :
    ∃ f g : X ≃ₜ X, e = f.prodCongr g := by
  have hne : (e (a, a)).1 ≠ (e (b, a)).1 := fun he ↦
    hab (congrArg Prod.fst (e.injective (Prod.ext he hdir)))
  have row (x : X) : (e (x, a)).2 = (e (a, a)).2 := by
    rcases preserves_grid h e (p := (x, a)) (q := (a, a)) (Or.inr rfl) with hx | hx
    · rcases preserves_grid h e (p := (x, a)) (q := (b, a)) (Or.inr rfl) with hy | hy
      · exact (hne (hx.symm.trans hy)).elim
      · exact hy.trans hdir.symm
    · exact hx
  let f (x : X) := (e (x, a)).1
  let g (y : X) := (e (a, y)).2
  have hfi : Function.Injective f := by
    intro u v huv
    have he := e.injective (show e (u, a) = e (v, a) from
      Prod.ext huv ((row u).trans (row v).symm))
    exact congrArg Prod.fst he
  have fst (x y : X) : (e (x, y)).1 = f x := by
    by_cases hy : y = a
    · subst y
      rfl
    rcases preserves_grid h e (p := (x, y)) (q := (x, a)) (Or.inl rfl) with hx | hx
    · exact hx
    obtain ⟨z, hz⟩ := exists_ne x
    have hcross : Aligned (e (x, y)) (e (z, a)) :=
      Or.inr (hx.trans ((row x).trans (row z).symm))
    have he := preserves_grid h e.symm hcross
    rw [Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply] at he
    exact (he.elim (fun h ↦ hz h.symm) hy).elim
  have snd (x y : X) : (e (x, y)).2 = g y := by
    rcases preserves_grid h e (p := (x, y)) (q := (a, y)) (Or.inr rfl) with he | he
    · have hx := hfi (((fst x y).symm.trans he).trans (fst a y))
      subst x
      rfl
    · exact he
  have inv (x y : X) : e.symm (f x, g y) = (x, y) := by
    rw [← show e (x, y) = (f x, g y) from Prod.ext (fst x y) (snd x y)]
    exact e.symm_apply_apply _
  have hf (x : X) : f (e.symm (x, g a)).1 = x := by
    rw [← fst _ (e.symm (x, g a)).2, Prod.mk.eta, Homeomorph.apply_symm_apply]
  have hg (y : X) : g (e.symm (f a, y)).2 = y := by
    rw [← snd (e.symm (f a, y)).1 _, Prod.mk.eta, Homeomorph.apply_symm_apply]
  let F : X ≃ₜ X :=
    { toFun := f
      invFun := fun x ↦ (e.symm (x, g a)).1
      left_inv := fun x ↦ congrArg Prod.fst (inv x a)
      right_inv := hf
      continuous_toFun := (e.continuous.comp (continuous_id.prodMk continuous_const)).fst
      continuous_invFun := (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst }
  let G : X ≃ₜ X :=
    { toFun := g
      invFun := fun y ↦ (e.symm (f a, y)).2
      left_inv := fun y ↦ congrArg Prod.snd (inv a y)
      right_inv := hg
      continuous_toFun := (e.continuous.comp (continuous_const.prodMk continuous_id)).snd
      continuous_invFun := (e.symm.continuous.comp (continuous_const.prodMk continuous_id)).snd }
  refine ⟨F, G, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  exact Prod.ext (fst x y) (snd x y)

/-- If each point has cofinitely many neighbours, every homeomorphism of the square
acts separately on the factors, possibly followed by interchanging them. -/
public theorem square_rigid (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    (e : X × X ≃ₜ X × X) :
    ∃ f g : X ≃ₜ X, e = f.prodCongr g ∨
      e = (f.prodCongr g).trans (Homeomorph.prodComm X X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  rcases preserves_grid h e (p := (a, a)) (q := (b, a)) (Or.inr rfl) with he | he
  · obtain ⟨f, g, hfg⟩ := split_grid h (e.trans (Homeomorph.prodComm X X)) hab he
    refine ⟨f, g, Or.inr ?_⟩
    rw [← hfg]
    exact Homeomorph.ext fun _ ↦ rfl
  · obtain ⟨f, g, hfg⟩ := split_grid h e hab he
    exact ⟨f, g, Or.inl hfg⟩

end TopologyByExample.HomeoGroups

end _Consolidated_009

-- Source: TopologyByExample.Theorems.StationaryGraphFrame
section _Consolidated_010

/-!
# Ordinal data for a stationary graph over the interval

A locally bounded partition below each index and a pressing-down property on each
colour fibre are precisely the combinatorial facts used by the graph topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.StationaryGraph

/-- The ordered levels, their colours, bounded gaps, and the pressing-down property. -/
structure Frame (ι : Type*) [LinearOrder ι] where
  /-- Levels represented in the graph. -/
  levels : Set ι
  /-- The position in the interval attached to each level. -/
  color : levels → unitInterval
  /-- Each represented level admits a strictly lower cut. -/
  below : ∀ x : levels, ∃ l : ι, l < x.val
  /-- A regressive ordinal cut and a countable label stabilize cofinally in each fibre. -/
  press : ∀ (t : unitInterval) (cut : levels → ι) (label : levels → ℕ),
    (∀ x, color x = t → cut x < x.val) →
    ∃ (l : ι) (n : ℕ), ∀ a : ι, ∃ x : levels,
      a < x.val ∧ color x = t ∧ cut x = l ∧ label x = n
  /-- Below a fixed level the preceding graph splits locally into bounded blocks. -/
  blocks : ∀ b : ι, ∃ c : levels → ι,
    (∀ x, x.val < b → x.val ≤ c x ∧ c x < b) ∧
    ∀ x, x.val < b → ∃ l < x.val, ∀ y, l < y.val → y.val ≤ x.val → c y = c x

end TopologyByExample.StationaryGraph

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.StrongTwoHomogeneity
section _Consolidated_011

/-!
# Supported homeomorphisms acting on connected open sets

Call a space *locally bumpable* (`LocalBump`) if for every point `x` and open `U ∋ x` there is an
open `V` with `x ∈ V ⊆ U` such that `x` can be moved to every point of `V` by a homeomorphism
fixing every point outside `U`. Strongly locally homogeneous spaces are locally bumpable.

In a locally bumpable space, the homeomorphisms fixing every point outside a preconnected open set
`U` act transitively on `U`: the orbits of this group inside `U` are open, so connectedness leaves
a single one. Consequences:

* a locally bumpable, locally connected space is strongly locally homogeneous;
* a locally bumpable `T₁` space that is preconnected and stays preconnected after removing any
  single point is strongly 2-homogeneous (move the first point into place, then move the second
  point by a homeomorphism supported in the complement of the first).

These are standard short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

open TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space is *locally bumpable* if every point `x` and open `U ∋ x` admit an open `V`,
`x ∈ V ⊆ U`, such that `x` is moved to every point of `V` by a homeomorphism fixing every point
outside `U`. -/
def LocalBump (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
    ∀ y ∈ V, ∃ h : X ≃ₜ X, h x = y ∧ ∀ z, z ∉ U → h z = z

/-- Strongly locally homogeneous spaces are locally bumpable. -/
theorem localBump_of_stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X] :
    LocalBump X := by
  intro x U hU hxU
  obtain ⟨V, hVo, hxV, hVU, hV⟩ := StronglyLocallyHomogeneousSpace.out x U hU hxU
  refine ⟨V, hVo, hxV, hVU, fun y hy ↦ ?_⟩
  obtain ⟨h, hxy, hfix⟩ := hV x hxV y hy
  exact ⟨h, hxy, fun z hz ↦ hfix z fun hzV ↦ hz (hVU hzV)⟩

/-- In a locally bumpable space, the homeomorphisms fixing every point outside a preconnected open
set `U` act transitively on `U`. -/
theorem exists_supported_of_isPreconnected (hX : LocalBump X) {U : Set X} (hU : IsOpen U)
    (hc : IsPreconnected U) {a b : X} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ z, z ∉ U → h z = z := by
  let R : X → Prop := fun c ↦ ∃ h : X ≃ₜ X, h a = c ∧ ∀ z, z ∉ U → h z = z
  -- moving inside a small neighbourhood
  have hstep : ∀ c ∈ U, ∃ V : Set X, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ ∀ d ∈ V, (R c ↔ R d) := by
    intro c hcU
    obtain ⟨V, hVo, hcV, hVU, hV⟩ := hX c U hU hcU
    refine ⟨V, hVo, hcV, hVU, fun d hd ↦ ?_⟩
    obtain ⟨k, hkcd, hkfix⟩ := hV d hd
    constructor
    · rintro ⟨h, hac, hfix⟩
      refine ⟨h.trans k, by simp [hac, hkcd], fun z hz ↦ ?_⟩
      simp [hfix z hz, hkfix z hz]
    · rintro ⟨h, had, hfix⟩
      refine ⟨h.trans k.symm, ?_, fun z hz ↦ ?_⟩
      · simp only [Homeomorph.trans_apply, had]
        rw [← hkcd, Homeomorph.symm_apply_apply]
      · simp only [Homeomorph.trans_apply, hfix z hz]
        rw [Homeomorph.symm_apply_eq, hkfix z hz]
  let S : Set X := {c | c ∈ U ∧ R c}
  let T : Set X := {c | c ∈ U ∧ ¬R c}
  have hSo : IsOpen S := by
    refine isOpen_iff_forall_mem_open.2 fun c ⟨hcU, hRc⟩ ↦ ?_
    obtain ⟨V, hVo, hcV, hVU, hV⟩ := hstep c hcU
    exact ⟨V, fun d hd ↦ ⟨hVU hd, (hV d hd).1 hRc⟩, hVo, hcV⟩
  have hTo : IsOpen T := by
    refine isOpen_iff_forall_mem_open.2 fun c ⟨hcU, hRc⟩ ↦ ?_
    obtain ⟨V, hVo, hcV, hVU, hV⟩ := hstep c hcU
    exact ⟨V, fun d hd ↦ ⟨hVU hd, fun hRd ↦ hRc ((hV d hd).2 hRd)⟩, hVo, hcV⟩
  by_contra hne
  have hRb : ¬R b := hne
  have hRa : R a := ⟨Homeomorph.refl X, rfl, fun _ _ ↦ rfl⟩
  obtain ⟨c, -, ⟨-, hRc⟩, ⟨-, hnRc⟩⟩ := hc S T hSo hTo
    (fun c hc ↦ by by_cases h : R c; exacts [Or.inl ⟨hc, h⟩, Or.inr ⟨hc, h⟩])
    ⟨a, ha, ha, hRa⟩ ⟨b, hb, hb, hRb⟩
  exact hnRc hRc

/-- A locally bumpable preconnected space is homogeneous. -/
theorem homogeneous_of_localBump [PreconnectedSpace X] (hX : LocalBump X) :
    HomogeneousSpace X :=
  ⟨fun a b ↦
    let ⟨h, hab, _⟩ := exists_supported_of_isPreconnected hX isOpen_univ isPreconnected_univ
      (mem_univ a) (mem_univ b)
    ⟨h, hab⟩⟩

/-- A locally bumpable, locally connected space is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneous_of_localBump [LocallyConnectedSpace X] (hX : LocalBump X) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVW⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.1 (hW.mem_nhds hxW)
  exact ⟨V, hVo, hxV, hVW, fun a ha b hb ↦
    exists_supported_of_isPreconnected hX hVo hVc.isPreconnected ha hb⟩

/-- A locally bumpable preconnected `T₁` space in which the complement of every point is
preconnected is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous_of_localBump [T1Space X] [PreconnectedSpace X] (hX : LocalBump X)
    (hc : ∀ p : X, IsPreconnected ({p}ᶜ : Set X)) : StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨h₁, hh₁, -⟩ := exists_supported_of_isPreconnected hX isOpen_univ isPreconnected_univ
    (mem_univ x₁) (mem_univ y₁)
  have hne : h₁ x₂ ≠ y₁ := fun h ↦ hx (h₁.injective (hh₁.trans h.symm))
  obtain ⟨h₂, hh₂, hfix⟩ := exists_supported_of_isPreconnected hX isOpen_compl_singleton (hc y₁)
    (mem_compl_singleton_iff.2 hne) (mem_compl_singleton_iff.2 hy.symm)
  refine ⟨h₁.trans h₂, ?_, by simpa using hh₂⟩
  simp only [Homeomorph.trans_apply, hh₁]
  exact hfix y₁ (by simp)

/-- In a homogeneous space, if the complement of one point is preconnected, so is the complement
of every point. -/
theorem isPreconnected_compl_singleton_of_homogeneous [HomogeneousSpace X] {p₀ : X}
    (h₀ : IsPreconnected ({p₀}ᶜ : Set X)) (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  obtain ⟨g, hg⟩ := HomogeneousSpace.out p₀ p
  have himg : g '' ({p₀}ᶜ : Set X) = {p}ᶜ := by
    rw [Set.image_compl_eq g.bijective, Set.image_singleton, hg]
  exact himg ▸ h₀.image g g.continuous.continuousOn

/-- A strongly locally homogeneous, preconnected `T₁` space in which the complement of one point
is preconnected is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous_of_stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X]
    [T1Space X] [PreconnectedSpace X] {p₀ : X} (h₀ : IsPreconnected ({p₀}ᶜ : Set X)) :
    StronglyTwoHomogeneousSpace X := by
  have hX : LocalBump X := localBump_of_stronglyLocallyHomogeneous
  have : HomogeneousSpace X := homogeneous_of_localBump hX
  exact stronglyTwoHomogeneous_of_localBump hX (isPreconnected_compl_singleton_of_homogeneous h₀)

end TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.SubmetrizableRadial
section _Consolidated_012

/-!
# Radial spaces with Gδ points

A well-ordered net converging to a Gδ point outside its range has a cofinal
sequence. For each of countably many open sets whose intersection is the
singleton, choose an index beyond which the net stays in that open set. Take
the running maxima of these indices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A radial space with Gδ points is Fréchet–Urysohn. -/
theorem RadialSpace.frechetUrysohn_of_isGδ {X : Type*} [TopologicalSpace X] [hr : RadialSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases ha : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ ha, tendsto_const_nhds⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := hr.out A x hx
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  have hxU : ∀ n, x ∈ U n := mem_iInter.mp (he ▸ mem_singleton x)
  choose s h using fun n ↦ mem_atTop_sets.mp (tendsto_nhds.mp ht (U n) (ho n) (hxU n))
  let r (n : ℕ) := (Finset.range (n + 1)).sup' ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self n)⟩ s
  have hr' : Tendsto r atTop atTop := by
    refine tendsto_atTop.mpr fun t ↦ ?_
    have hne : t.val ∉ ⋂ n, U n := by
      rw [← he, mem_singleton_iff]
      exact fun htx ↦ ha (htx ▸ hs t.prop)
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hne)
    have hlt : t < s n := lt_of_not_ge (fun hle ↦ hn (h n t hle))
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hlt.le.trans <|
      Finset.le_sup' s (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))⟩
  exact ⟨fun n ↦ (r n).val, fun n ↦ hs (r n).prop, ht.comp hr'⟩

/-- Every submetrizable radial space is Fréchet–Urysohn. -/
theorem RadialSpace.frechetUrysohn_of_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [RadialSpace X] [h : SubmetrizableSpace X] : FrechetUrysohnSpace X := by
  apply RadialSpace.frechetUrysohn_of_isGδ
  intro x
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hg : @IsGδ X t ({x} : Set X) := by
    let := t
    exact IsGδ.singleton x
  exact @IsGδ.preimage X X τ t id _ (@continuous_id_of_le X τ t ht) hg

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.TriageBatch6Theorems
section _Consolidated_013

/-!
# Sharpenings and Counterexamples from Open-Problem Triage Batch 6

This module formalizes eight knock-out results surfaced in Batch 6:

1. `compact_punctiform_totallyDisconnected`: every compact punctiform space is totally disconnected
   (dropping `T2Space`).
2. `indiscrete_noetherianSpace`: every indiscrete space is Noetherian (knocking out
   `noetherian, second-countable => countable` without `T0Space` via `indiscrete-reals`).
3. `stronglyConnected_fSpace`: every strongly connected space is an F-space (every cozero set is
   empty or `univ`, knocking out `f-space, t2 => ~has-nontrivial-convergent-sequence` without
   `completely-regular`).
4. `embeddableInRealLine_secondCountable`: every space embeddable in `ℝ` is second countable
   (knocking out `linearly-orderable, separable => embeddable-in-real-line` without `connected`
   via `double-arrow`).
5. `indiscrete_stronglyTwoHomogeneous` and `indiscrete_stronglyLocallyHomogeneous`: every
   indiscrete space is strongly 2-homogeneous and strongly locally homogeneous (knocking out four
   `t0` sharpness candidates via `indiscrete-pair`).
6. `cdh_rigid_separable_subsingleton`: every separable, rigid, countable dense homogeneous space
   has at most one point (dropping `T1Space`).
7. `homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact`: every homogeneous space that is
   not weakly locally compact is nowhere locally compact (without `T2Space`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ## 1. Compact punctiform spaces are totally disconnected (without `T2Space`) -/

/-- Every compact punctiform space is totally disconnected (without assuming `T2Space`). -/
theorem compact_punctiform_totallyDisconnected {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [PunctiformSpace X] : TotallyDisconnectedSpace X where
  isTotallyDisconnected_univ _ _ hs :=
    (PunctiformSpace.out (closure _) isClosed_closure.isCompact hs.closure).anti subset_closure

/-! ## 2. Every indiscrete space is Noetherian -/

/-- Every indiscrete topological space is Noetherian: it has at most two open sets. -/
theorem indiscrete_noetherianSpace {X : Type*} [TopologicalSpace X] [IndiscreteTopology X] :
    NoetherianSpace X := by
  have hfin : Finite (Opens X) := by
    refine Finite.of_injective (fun U : Opens X ↦ decide ((U : Set X) = univ)) ?_
    intro U V h
    have hiff : (U : Set X) = univ ↔ (V : Set X) = univ := by
      simpa using congrArg (· = true) h
    rcases _root_.IndiscreteTopology.isOpen_iff (U : Set X) |>.mp U.isOpen with hU | hU <;>
      rcases _root_.IndiscreteTopology.isOpen_iff (V : Set X) |>.mp V.isOpen with hV | hV
    · exact Opens.ext (hU.trans hV.symm)
    · have : (U : Set X) = univ := hiff.mpr hV
      exact Opens.ext (this.trans hV.symm)
    · have : (V : Set X) = univ := hiff.mp hU
      exact Opens.ext (hU.trans this.symm)
    · exact Opens.ext (hU.trans hV.symm)
  exact ⟨(Finite.wellFounded_of_trans_of_irrefl _).apply⟩

/-! ## 3. Every strongly connected space is an F-space -/

/-- Every strongly connected space is an F-space: every continuous real-valued function is
constant, so every cozero set is either empty or the whole space. -/
theorem stronglyConnected_fSpace {X : Type*} [TopologicalSpace X] [StronglyConnectedSpace X] :
    FSpace X where
  out f g hdisj := by
    have hcl : ∀ h : C(X, ℝ), IsClosed {x : X | h x ≠ 0} := fun h ↦ by
      rcases isEmpty_or_nonempty X with hE | hNE
      · have : {x : X | h x ≠ 0} = ∅ := eq_empty_of_isEmpty _
        rw [this]; exact isClosed_empty
      · obtain ⟨x₀⟩ := hNE
        by_cases h0 : h x₀ = 0
        · have : {x : X | h x ≠ 0} = ∅ := by
            ext x; simp [StronglyConnectedSpace.apply_eq_apply h x x₀, h0]
          rw [this]; exact isClosed_empty
        · have : {x : X | h x ≠ 0} = univ := by
            ext x; simp [StronglyConnectedSpace.apply_eq_apply h x x₀, h0]
          rw [this]; exact isClosed_univ
    rwa [(hcl f).closure_eq, (hcl g).closure_eq]

/-! ## 4. Spaces embeddable in `ℝ` are second countable -/

/-- Every space embeddable in the real line is second countable. -/
theorem embeddableInRealLine_secondCountable {X : Type*} [TopologicalSpace X]
    [EmbeddableInRealLine X] : SecondCountableTopology X := by
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := X)
  exact hf.isInducing.secondCountableTopology

/-! ## 5. Indiscrete spaces are strongly 2-homogeneous and strongly locally homogeneous -/

private def indiscreteHomeomorph {X : Type*} [t : TopologicalSpace X] [IndiscreteTopology X]
    (e : X ≃ X) : X ≃ₜ X where
  toEquiv := e
  continuous_toFun := by
    have htop : t = ⊤ := _root_.IndiscreteTopology.eq_top (α := X)
    subst htop; exact continuous_top
  continuous_invFun := by
    have htop : t = ⊤ := _root_.IndiscreteTopology.eq_top (α := X)
    subst htop; exact continuous_top

/-- Every indiscrete space is strongly 2-homogeneous: every bijection is an autohomeomorphism. -/
theorem indiscrete_stronglyTwoHomogeneous {X : Type*} [TopologicalSpace X] [IndiscreteTopology X] :
    StronglyTwoHomogeneousSpace X where
  out x₁ x₂ y₁ y₂ hx hy := by
    classical
    let e₁ : X ≃ X := Equiv.swap x₁ y₁
    let z : X := e₁ x₂
    have hzy₁ : z ≠ y₁ := fun h ↦ hx (e₁.injective (by simpa [e₁, z] using h.symm))
    let e₂ : X ≃ X := Equiv.swap z y₂
    let e : X ≃ X := e₁.trans e₂
    refine ⟨indiscreteHomeomorph e, ?_, ?_⟩
    · change e₂ (e₁ x₁) = y₁
      have : e₁ x₁ = y₁ := Equiv.swap_apply_left x₁ y₁
      rw [this]
      exact Equiv.swap_apply_of_ne_of_ne hzy₁.symm hy
    · change e₂ (e₁ x₂) = y₂
      exact Equiv.swap_apply_left z y₂

/-- Every indiscrete space is strongly locally homogeneous. -/
theorem indiscrete_stronglyLocallyHomogeneous {X : Type*} [TopologicalSpace X]
    [IndiscreteTopology X] : StronglyLocallyHomogeneousSpace X where
  out x W hWo hxW := by
    classical
    have hWuniv : W = univ := by
      rcases (_root_.IndiscreteTopology.isOpen_iff W).mp hWo with rfl | h
      · exact hxW.elim
      · exact h
    refine ⟨univ, isOpen_univ, trivial, hWuniv ▸ Subset.rfl, fun a _ b _ ↦ ?_⟩
    exact ⟨indiscreteHomeomorph (Equiv.swap a b), Equiv.swap_apply_left a b,
      fun _ hz ↦ (hz trivial).elim⟩

/-! ## 6. Separable rigid CDH spaces are subsingletons (without `T1Space`) -/

/-- Every separable, rigid, countable dense homogeneous space has at most one point (without
assuming `T1Space`). -/
theorem cdh_rigid_separable_subsingleton {X : Type*} [TopologicalSpace X]
    [CountableDenseHomogeneousSpace X] [RigidSpace X] [SeparableSpace X] : Subsingleton X := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hDuniv : D = univ := by
    ext x
    refine ⟨fun _ ↦ trivial, fun _ ↦ ?_⟩
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D (insert x D) hDc hDd
      (hDc.insert x) (hDd.mono (subset_insert x D))
    rw [RigidSpace.out h, Homeomorph.refl_apply, image_id] at hh
    rw [hh]
    exact mem_insert x D
  have hdisc : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    by_contra hnotopen
    have hdense : Dense ({x}ᶜ : Set X) := by
      rw [dense_iff_inter_open]
      intro U hUo ⟨y, hyU⟩
      by_cases hyx : y = x
      · subst hyx
        by_contra hnone
        push Not at hnone
        have hUeq : U = {y} := by
          ext z
          exact ⟨fun hz ↦ by_contra fun hzy ↦
                   Set.eq_empty_iff_forall_notMem.mp hnone z ⟨hz, hzy⟩,
                 fun hz ↦ by rw [mem_singleton_iff.mp hz]; exact hyU⟩
        exact hnotopen (hUeq ▸ hUo)
      · exact ⟨y, hyU, hyx⟩
    have hcnt : ({x}ᶜ : Set X).Countable :=
      (hDuniv ▸ hDc).mono (subset_univ _)
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out univ ({x}ᶜ)
      (hDuniv ▸ hDc) dense_univ hcnt hdense
    simp only [RigidSpace.out h, Homeomorph.refl_apply, image_id] at hh
    have : x ∈ ({x}ᶜ : Set X) := hh ▸ mem_univ x
    exact this rfl
  refine ⟨fun x y ↦ ?_⟩
  let h : X ≃ₜ X :=
    { toEquiv := Equiv.swap x y
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  have hEq : h x = x := congrArg (fun f : X ≃ₜ X ↦ f x) (RigidSpace.out h)
  simpa [h] using hEq.symm

/-! ## 7. Homogeneous non-weakly-locally-compact spaces are nowhere locally compact -/

/-- Every homogeneous space that is not weakly locally compact is nowhere locally compact
(without assuming `T2Space`). -/
theorem homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact {X : Type*}
    [TopologicalSpace X] [HomogeneousSpace X] (hnw : ¬ WeaklyLocallyCompactSpace X) :
    NowhereLocallyCompactSpace X where
  out K hK := by
    by_contra hne
    obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.mp hne
    apply hnw
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨h, hx⟩ := HomogeneousSpace.out x₀ x
    refine ⟨h '' K, hK.image h.continuous, mem_nhds_iff.mpr ?_⟩
    refine ⟨h '' interior K, image_mono interior_subset,
      h.isOpenMap _ isOpen_interior, ⟨x₀, hx₀, hx⟩⟩

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.TwinPoints
section _Consolidated_014

/-!
# Points that cannot be told apart by regular open sets

Let `x` and `y` be points of a topological space such that the closure of every neighbourhood of
`x` is a neighbourhood of `y`. Then every neighbourhood of `x` meets every neighbourhood of `y`,
every regular open set containing `x` contains `y`, and so, if some open set contains `x` but not
`y`, the space is not semiregular.

The hypothesis holds for *twin points*: if `x` is not isolated and `x` and `y` have the same
punctured neighbourhoods (`𝓝[≠] x = 𝓝[≠] y`), then the closure of every neighbourhood of `x` is a
neighbourhood of `y`. This covers the doubled points of the line with two origins, the telophase
space and the everywhere doubled line; the modified telophase space satisfies the hypothesis
without its two endpoints being twins.

## Main statements

* `TopologyByExample.closure_mem_nhds_of_nhdsNE_eq`: twin points satisfy the hypothesis.
* `TopologyByExample.closure_mem_nhds_consequences`: the three consequences.
* `TopologyByExample.WithOrigins.nhdsNE_origin_eq`: the origins of `WithOrigins X p I` are twins.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y : X}

/-- If `x` is not isolated and `x` and `y` have the same punctured neighbourhoods, then the
closure of every neighbourhood of `x` is a neighbourhood of `y`. -/
theorem closure_mem_nhds_of_nhdsNE_eq (h : 𝓝[≠] x = 𝓝[≠] y) [(𝓝[≠] x).NeBot] :
    ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y := by
  intro U hU
  have hUy : U ∈ 𝓝[≠] y := h ▸ mem_nhdsWithin_of_mem_nhds hU
  have : (𝓝[≠] y).NeBot := h ▸ inferInstance
  have hy : y ∈ closure U :=
    mem_closure_iff_nhds.2 fun W hW ↦
      nonempty_of_mem (inter_mem (mem_nhdsWithin_of_mem_nhds hW) hUy)
  have := insert_mem_nhds_iff.2 (mem_of_superset hUy subset_closure)
  rwa [insert_eq_of_mem hy] at this

/-- If the closure of every neighbourhood of `x` is a neighbourhood of `y`, then every regular open
set containing `x` contains `y`. -/
theorem mem_of_isRegularOpen_of_closure_mem_nhds (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) {V : Set X}
    (hV : IsRegularOpen V) (hx : x ∈ V) : y ∈ V := by
  rw [← hV, mem_interior_iff_mem_nhds]
  exact h V (hV.isOpen.mem_nhds hx)

/-- If the closure of every neighbourhood of `x` is a neighbourhood of `y`, then every neighbourhood
of `x` meets every neighbourhood of `y`. -/
theorem inter_nonempty_of_closure_mem_nhds (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) {U W : Set X}
    (hU : U ∈ 𝓝 x) (hW : W ∈ 𝓝 y) : (U ∩ W).Nonempty := by
  obtain ⟨z, hzW, hz⟩ := mem_closure_iff_nhds.1 (mem_of_mem_nhds (h U hU)) W hW
  exact ⟨z, hz, hzW⟩

/-- If the closure of every neighbourhood of `x` is a neighbourhood of `y`, and some open set
contains `x` but not `y`, then the space is not semiregular. -/
theorem not_semiregularSpace_of_closure_mem_nhds (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) {U : Set X}
    (hU : IsOpen U) (hxU : x ∈ U) (hyU : y ∉ U) : ¬SemiregularSpace X := by
  intro hs
  obtain ⟨V, hV, hxV, hVU⟩ :=
    (semiregularSpace_iff_isRegularOpen.1 hs).exists_subset_of_mem_open hxU hU
  exact hyU (hVU (mem_of_isRegularOpen_of_closure_mem_nhds h hV hxV))

/-- If the closure of every neighbourhood of `x` is a neighbourhood of `y`, then every
neighbourhood of `x` meets every neighbourhood of `y`, every regular open set containing `x`
contains `y`, and, if some open set contains `x` but not `y`, the space is not semiregular. -/
theorem closure_mem_nhds_consequences (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) :
    (∀ U ∈ 𝓝 x, ∀ W ∈ 𝓝 y, (U ∩ W).Nonempty) ∧
      (∀ V : Set X, IsRegularOpen V → x ∈ V → y ∈ V) ∧
      ((∃ U : Set X, IsOpen U ∧ x ∈ U ∧ y ∉ U) → ¬SemiregularSpace X) :=
  ⟨fun _ hU _ hW ↦ inter_nonempty_of_closure_mem_nhds h hU hW,
    fun _ hV hx ↦ mem_of_isRegularOpen_of_closure_mem_nhds h hV hx,
    fun ⟨_, hU, hxU, hyU⟩ ↦ not_semiregularSpace_of_closure_mem_nhds h hU hxU hyU⟩

/-- In a T₁ space, if the closure of every neighbourhood of `x` is a neighbourhood of a point
`y ≠ x`, the space is not semiregular. -/
theorem not_semiregularSpace_of_closure_mem_nhds_of_ne [T1Space X]
    (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) (hxy : x ≠ y) : ¬SemiregularSpace X :=
  not_semiregularSpace_of_closure_mem_nhds h isOpen_compl_singleton hxy (by simp)

/-- If the closure of every neighbourhood of `x` is a neighbourhood of a point `y ≠ x`, the space
is not Hausdorff. -/
theorem not_t2Space_of_closure_mem_nhds (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) (hxy : x ≠ y) :
    ¬T2Space X := by
  intro _
  obtain ⟨U, W, hU, hW, hxU, hyW, hUW⟩ := t2_separation hxy
  obtain ⟨z, hzU, hzW⟩ := inter_nonempty_of_closure_mem_nhds h (hU.mem_nhds hxU) (hW.mem_nhds hyW)
  exact hUW.le_bot ⟨hzU, hzW⟩

namespace WithOrigins

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y] {p : Y} {I : Type*}

/-- The punctured neighbourhoods of an origin are the images of the punctured neighbourhoods of
`p` on its sheet. -/
theorem nhdsNE_origin (i : I) :
    𝓝[≠] (origin i : WithOrigins Y p I) = map (chart i) (𝓝[≠] p) := by
  rw [nhdsWithin, origin, nhds_mk, ← map_inf_principal_preimage, nhdsWithin]
  congr 3
  ext x
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, chart_apply]
  exact (chart_injective i).ne_iff

/-- Any two origins have the same punctured neighbourhoods. -/
theorem nhdsNE_origin_eq (i j : I) :
    𝓝[≠] (origin i : WithOrigins Y p I) = 𝓝[≠] (origin j) := by
  rw [nhdsNE_origin, nhdsNE_origin]
  exact map_congr (eventually_nhdsWithin_of_forall fun x hx ↦ mk_eq_mk_of_ne hx i j)

/-- If `p` is not isolated, neither is any origin. -/
instance [(𝓝[≠] p).NeBot] (i : I) : (𝓝[≠] (origin i : WithOrigins Y p I)).NeBot := by
  rw [nhdsNE_origin]
  infer_instance

/-- If `p` is not isolated, the closure of every neighbourhood of one origin is a neighbourhood of
any other. -/
theorem closure_mem_nhds_origin [(𝓝[≠] p).NeBot] (i j : I) :
    ∀ U ∈ 𝓝 (origin i : WithOrigins Y p I), closure U ∈ 𝓝 (origin j) :=
  closure_mem_nhds_of_nhdsNE_eq (nhdsNE_origin_eq i j)

end WithOrigins

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.UnequalFactors
section _Consolidated_015

/-!
# Splitting homeomorphisms of products by cardinality

Let X be uncountable with all proper closed subsets countable, and let Y be
countable. Assume both are T₁ and hyperconnected. The horizontal fibres are
the minimal uncountable closed irreducible sets. Once a homeomorphism is
known to permute them, the rectangle_m015 property of irreducible sets forces
the vertical fibres to be preserved as a family too.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homeomorphisms of the product act separately on the two factors. -/
@[expose] public def SplitsProduct (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ e : X × Y ≃ₜ X × Y, ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g

private theorem rectangle_m015 {B : Set (X × Y)} (hB : IsClosed B) (hir : IsPreirreducible B)
    {p q : X × Y} (hp : p ∈ B) (hq : q ∈ B) : (p.1, q.2) ∈ B := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    isOpen_prod_iff.mp hB.isOpen_compl p.1 q.2 hn
  obtain ⟨z, hz, h1, h2⟩ := hir _ _ (hu.preimage continuous_fst)
    (hv.preimage continuous_snd) ⟨p, hp, hx⟩ ⟨q, hq, hy⟩
  exact hd (show z ∈ U ×ˢ V from ⟨h1, h2⟩) hz

variable [Uncountable X] [Countable Y] [PreirreducibleSpace X] [T1Space Y]
  (hc : ∀ A : Set X, IsClosed A → A ≠ univ → A.Countable)

include hc in
private theorem maps_line (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) (u : X) :
    (e.symm (u, (e (x, y)).2)).2 = y := by
  let B := e '' (Prod.snd ⁻¹' {y})
  have hb : IsClosed B := e.isClosedMap _ (isClosed_singleton.preimage continuous_snd)
  have hi : IsPreirreducible B := by
    have he : (Prod.snd ⁻¹' {y} : Set (X × Y)) = (fun z ↦ (z, y)) '' univ := by
      ext ⟨a,b⟩
      simp [eq_comm]
    unfold B
    rw [he]
    exact (PreirreducibleSpace.isPreirreducible_univ.image _
      (continuous_id.prodMk continuous_const).continuousOn).image
      _ e.continuous.continuousOn
  let A := {z | (z, (e (x, y)).2) ∈ B}
  have hu : A = univ := by
    by_contra hn
    have ha := hc A (hb.preimage (continuous_id.prodMk continuous_const)) hn
    have hbc : B.Countable := (ha.prod (countable_univ (α := Y))).mono (by
      intro z hz
      exact ⟨rectangle_m015 hb hi hz (mem_image_of_mem e (show (x,y) ∈ Prod.snd ⁻¹' {y} from rfl)),
        mem_univ _⟩)
    have hsub : (univ : Set X) ⊆ Prod.fst '' (e ⁻¹' B) :=
      fun z _ ↦ ⟨(z,y), mem_image_of_mem e (show (z,y) ∈ Prod.snd ⁻¹' {y} from rfl), rfl⟩
    exact not_countable_univ (((hbc.preimage e.injective).image _).mono hsub)
  obtain ⟨p, hp, he⟩ := (show u ∈ A by rw [hu]; trivial)
  rw [← he, e.symm_apply_apply]
  exact hp

variable [PreirreducibleSpace Y] [T1Space X]

include hc in
private theorem first (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y) :
    (e (x, y)).1 = (e (x, z)).1 := by
  let B := e '' (Prod.fst ⁻¹' {x})
  have hb : IsClosed B := e.isClosedMap _ (isClosed_singleton.preimage continuous_fst)
  have hi : IsPreirreducible B := by
    have he : (Prod.fst ⁻¹' {x} : Set (X × Y)) = Prod.mk x '' univ := by
      ext ⟨a,b⟩
      simp [eq_comm]
    unfold B
    rw [he]
    exact (PreirreducibleSpace.isPreirreducible_univ.image _
      (continuous_const.prodMk continuous_id).continuousOn).image _ e.continuous.continuousOn
  have hm (t : Y) : e (x,t) ∈ B := ⟨(x,t), rfl, rfl⟩
  obtain ⟨⟨u,v⟩, hp, he⟩ := rectangle_m015 hb hi (hm y) (hm z)
  change u = x at hp
  subst u
  have hv := maps_line hc e x z (e (x,y)).1
  rw [← he, e.symm_apply_apply] at hv
  change v = z at hv
  subst v
  exact (congrArg Prod.fst he).symm

include hc in
/-- Countability of proper closed sets distinguishes the factors intrinsically. -/
public theorem splits_of_countable_closed [Nonempty Y] : SplitsProduct X Y := by
  intro e
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have fst (g : X × Y ≃ₜ X × Y) (a : X) :
      (g.symm ((g (a, y)).1, y)).1 = a := by
    rw [first hc _ _ y (g (a, y)).2, Prod.mk.eta, g.symm_apply_apply]
  let f : X ≃ₜ X :=
    { toFun := fun a ↦ (e (a, y)).1
      invFun := fun a ↦ (e.symm (a, y)).1
      left_inv := fst e
      right_inv := fst e.symm
      continuous_toFun := continuous_fst.comp (e.continuous.comp
        (continuous_id.prodMk continuous_const))
      continuous_invFun := continuous_fst.comp (e.symm.continuous.comp
        (continuous_id.prodMk continuous_const)) }
  let g : Y ≃ₜ Y :=
    { toFun := fun b ↦ (e (x, b)).2
      invFun := fun b ↦ (e.symm (x, b)).2
      left_inv := fun b ↦ maps_line hc e x b x
      right_inv := fun b ↦ maps_line hc e.symm x b x
      continuous_toFun := continuous_snd.comp (e.continuous.comp
        (continuous_const.prodMk continuous_id))
      continuous_invFun := continuous_snd.comp (e.symm.continuous.comp
        (continuous_const.prodMk continuous_id)) }
  refine ⟨f, g, Homeomorph.ext ?_⟩
  rintro ⟨a,b⟩
  refine Prod.ext (first hc e a b y) ?_
  exact g.symm.injective ((maps_line hc e a b x).trans (g.symm_apply_apply b).symm)

end TopologyByExample.HomeoGroups

end _Consolidated_015

-- Source: TopologyByExample.Theorems.UniqueTranslations
section _Consolidated_016

/-!
# The compact-open topology on a sharply transitive group of translations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- On a uniquely homogeneous space admitting a topological group structure,
the compact-open topology makes the homeomorphism group a topological group. -/
theorem compactOpenHomeoGroup_of_unique_group {X : Type*} [TopologicalSpace X]
    [UniquelyHomogeneousSpace X] [AdmitsTopologicalGroupStructure X] :
    CompactOpenHomeoGroup X := by
  obtain ⟨g, h⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have ht : Continuous (fun a : X ↦ Homeomorph.mulLeft a) := by
    apply continuous_induced_rng.mpr
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_mul
  have he : Continuous (fun f : X ≃ₜ X ↦ f 1) :=
    (continuous_eval_const (1 : X) (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  have eq (f : X ≃ₜ X) : f = Homeomorph.mulLeft (f 1) :=
    (UniquelyHomogeneousSpace.out 1 (f 1)).unique rfl (mul_one _)
  constructor
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    refine (ht.comp ((he.comp continuous_snd).mul (he.comp continuous_fst))).congr ?_
    rintro ⟨f, g⟩
    change Homeomorph.mulLeft (g 1 * f 1) = f.trans g
    conv_rhs => rw [eq f, eq g]
    ext x
    exact mul_assoc _ _ _
  · change Continuous (fun f : X ≃ₜ X ↦ f.symm)
    refine (ht.comp he.inv).congr ?_
    intro f
    change Homeomorph.mulLeft (f 1)⁻¹ = f.symm
    conv_rhs => rw [eq f]
    ext x
    apply (Homeomorph.mulLeft (f 1)).injective
    rw [Homeomorph.apply_symm_apply]
    exact mul_inv_cancel_left _ _

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.WellFoundedCoherentChoice
section _Consolidated_017

/-!
# Recursive choices with history-dependent invariants

A stage may depend on every earlier choice. If a valid history can always be
extended, well-founded recursion makes all choices together while retaining
that same history at every later stage. This form keeps the earlier Nyikos
separation sets fixed rather than choosing replacement sets at a limit stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- Well-founded recursive choice with an invariant depending on the entire earlier history. -/
theorem exists_wellFounded_recursive_choice {α : Type*} [Preorder α] [WellFoundedLT α]
    {β : α → Type*} [∀ a, Nonempty (β a)]
    (P : ∀ a, (∀ b, b < a → β b) → β a → Prop)
    (step : ∀ a h, (∀ b (hb : b < a), P b (fun c hc ↦ h c (hc.trans hb)) (h b hb)) →
      ∃ d, P a h d) : ∃ f : ∀ a, β a, ∀ a, P a (fun b _ ↦ f b) (f a) := by
  classical
  let next (a : α) (h : ∀ b, b < a → β b) : β a :=
    if hd : ∃ d, P a h d then hd.choose else Classical.choice inferInstance
  let f : ∀ a, β a := WellFounded.fix wellFounded_lt next
  have hf (a : α) : f a = next a (fun b _ ↦ f b) := WellFounded.fix_eq _ _ _
  refine ⟨f, ?_⟩
  intro a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : α → α → Prop)).induction with
  | h a ih =>
    have hd : ∃ d, P a (fun b _ ↦ f b) d := step a (fun b _ ↦ f b) ih
    rw [hf a]
    change P a (fun b _ ↦ f b) (if h : ∃ d, P a (fun b _ ↦ f b) d then h.choose else _)
    rw [dite_eq_left hd]
    exact hd.choose_spec

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.WithTopology
section _Consolidated_018

/-!
# Instances for `WithTopology`

Mathlib's type synonym `WithTopology X t` is `X` with the topology `t`. Mathlib transfers
finiteness and infiniteness to it; this file adds countability and nontriviality, both through the
equivalence `WithTopology.equiv`.

## Main statements

* `WithTopology.instCountable`, `WithTopology.instNontrivial`.

## Tags

type synonym, topology, countable, nontrivial

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-- A copy of a countable type with any topology is countable. -/
instance WithTopology.instCountable {X : Type*} [Countable X] (t : TopologicalSpace X) :
    Countable (WithTopology X t) :=
  (WithTopology.equiv X t).injective.countable

/-- A copy of a nontrivial type with any topology is nontrivial. -/
instance WithTopology.instNontrivial {X : Type*} [Nontrivial X] (t : TopologicalSpace X) :
    Nontrivial (WithTopology X t) :=
  (WithTopology.equiv X t).nontrivial

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.ZeroSets
section _Consolidated_019

/-!
# Zero-sets and maximal zero-set filters

Zero-sets form a bounded distributive lattice. Maximal proper filters on this
lattice are distinct from arbitrary traces of ordinary ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ZeroSets

variable {X : Type*} [TopologicalSpace X]

/-- A zero-set is the zero fibre of a continuous real-valued function. -/
def IsZeroSet (s : Set X) : Prop := ∃ f : X → ℝ, Continuous f ∧ f ⁻¹' {0} = s

/-- Zero-sets are closed. -/
theorem IsZeroSet.isClosed {s : Set X} (hs : IsZeroSet s) : IsClosed s := by
  obtain ⟨f, hf, rfl⟩ := hs
  exact isClosed_singleton.preimage hf

/-- The empty set is a zero-set. -/
theorem isZeroSet_empty : IsZeroSet (∅ : Set X) := by
  refine ⟨fun _ ↦ 1, continuous_const, ?_⟩
  ext x
  simp

/-- The whole space is a zero-set. -/
theorem isZeroSet_univ : IsZeroSet (univ : Set X) := by
  refine ⟨fun _ ↦ 0, continuous_const, ?_⟩
  ext x
  simp

/-- The union of two zero-sets is a zero-set. -/
theorem IsZeroSet.union {s t : Set X} (hs : IsZeroSet s) (ht : IsZeroSet t) :
    IsZeroSet (s ∪ t) := by
  obtain ⟨f, hf, rfl⟩ := hs
  obtain ⟨g, hg, rfl⟩ := ht
  refine ⟨fun x ↦ f x * g x, hf.mul hg, ?_⟩
  ext x
  simp [mul_eq_zero]

/-- The intersection of two zero-sets is a zero-set. -/
theorem IsZeroSet.inter {s t : Set X} (hs : IsZeroSet s) (ht : IsZeroSet t) :
    IsZeroSet (s ∩ t) := by
  obtain ⟨f, hf, rfl⟩ := hs
  obtain ⟨g, hg, rfl⟩ := ht
  refine ⟨fun x ↦ f x ^ 2 + g x ^ 2, (hf.pow 2).add (hg.pow 2), ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_inter_iff]
  rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp

/-- Zero-sets are preserved by continuous inverse images. -/
theorem IsZeroSet.preimage {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hf : Continuous f) {s : Set Y} (hs : IsZeroSet s) : IsZeroSet (f ⁻¹' s) := by
  obtain ⟨g, hg, rfl⟩ := hs
  exact ⟨g ∘ f, hg.comp hf, rfl⟩

/-- The sublattice of zero-sets. -/
def zeroSetSublattice (X : Type*) [TopologicalSpace X] : Sublattice (Set X) where
  carrier := {s | IsZeroSet s}
  supClosed' := fun _ hs _ ht ↦ hs.union ht
  infClosed' := fun _ hs _ ht ↦ hs.inter ht

/-- Bundled zero-sets of a space. -/
abbrev ZeroSet (X : Type*) [TopologicalSpace X] := zeroSetSublattice X

namespace ZeroSet

/-- The zero-set represented by a bundled element. -/
theorem isZeroSet (s : ZeroSet X) : IsZeroSet (s : Set X) := s.property

/-- A bundled zero-set is closed. -/
theorem isClosed (s : ZeroSet X) : IsClosed (s : Set X) := (isZeroSet s).isClosed

instance : OrderBot (ZeroSet X) where
  bot := ⟨∅, isZeroSet_empty⟩
  bot_le _ := empty_subset _

instance : OrderTop (ZeroSet X) where
  top := ⟨univ, isZeroSet_univ⟩
  le_top _ := subset_univ _

/-- The underlying set of the bottom zero-set. -/
@[simp] theorem coe_bot : ((⊥ : ZeroSet X) : Set X) = ∅ := rfl

/-- The underlying set of the top zero-set. -/
@[simp] theorem coe_top : ((⊤ : ZeroSet X) : Set X) = univ := rfl

/-- Intersection is the meet of zero-sets. -/
@[simp] theorem coe_inf (s t : ZeroSet X) :
    ((s ⊓ t : ZeroSet X) : Set X) = (s : Set X) ∩ (t : Set X) := rfl

/-- Union is the join of zero-sets. -/
@[simp] theorem coe_sup (s t : ZeroSet X) :
    ((s ⊔ t : ZeroSet X) : Set X) = (s : Set X) ∪ (t : Set X) := rfl

end ZeroSet

/-- The trace of an ordinary filter on the lattice of zero-sets. -/
def trace (F : Filter X) : Order.PFilter (ZeroSet X) :=
  (Order.IsPFilter.of_def (F := {s : ZeroSet X | (s : Set X) ∈ F})
    ⟨⊤, univ_mem⟩
    (fun s hs t ht ↦ ⟨s ⊓ t, inter_mem hs ht, inf_le_left, inf_le_right⟩)
    (fun h hs ↦ mem_of_superset hs h)).toPFilter

/-- Membership in the trace is ordinary filter membership. -/
@[simp] theorem mem_trace (F : Filter X) (s : ZeroSet X) : s ∈ trace F ↔ (s : Set X) ∈ F := Iff.rfl

/-- A nontrivial ordinary filter has a proper zero-set trace. -/
theorem trace_proper (F : Filter X) [NeBot F] : (trace F).dual.IsProper :=
  Order.Ideal.isProper_of_notMem (p := OrderDual.toDual (⊥ : ZeroSet X))
    (by change (∅ : Set X) ∉ F; exact empty_notMem F)

/-- Every proper zero-set filter has a maximal proper extension. -/
theorem exists_maximal_extension (F : Order.PFilter (ZeroSet X)) (hF : F.dual.IsProper) :
    ∃ G : Order.PFilter (ZeroSet X), F ≤ G ∧ G.dual.IsMaximal := by
  obtain ⟨J, hJ, hm⟩ := hF.exists_le_maximal
  exact ⟨⟨J⟩, hJ, hm⟩

/-- A maximal proper filter of zero-sets. -/
abbrev ZUltrafilter (X : Type*) [TopologicalSpace X] :=
  {F : Order.PFilter (ZeroSet X) // F.dual.IsMaximal}

namespace ZUltrafilter

/-- Maximal zero-set filters contain the whole space. -/
theorem top_mem (F : ZUltrafilter X) : (⊤ : ZeroSet X) ∈ F.val := Order.PFilter.top_mem

/-- Maximal zero-set filters omit the empty set. -/
theorem bot_notMem (F : ZUltrafilter X) : (⊥ : ZeroSet X) ∉ F.val :=
  F.property.toIsProper.top_notMem

/-- Maximal zero-set filters are prime for finite unions. -/
theorem sup_mem_iff (F : ZUltrafilter X) (s t : ZeroSet X) :
    s ⊔ t ∈ F.val ↔ s ∈ F.val ∨ t ∈ F.val := by
  let := F.property
  constructor
  · exact Order.Ideal.IsPrime.mem_or_mem (Order.Ideal.IsMaximal.isPrime (I := F.val.dual))
  · rintro (hs | ht)
    · exact Order.PFilter.mem_of_le le_sup_left hs
    · exact Order.PFilter.mem_of_le le_sup_right ht

/-- A zero-set outside a maximal filter is disjoint from some member of that filter. -/
theorem exists_disjoint_of_notMem (F : ZUltrafilter X) {s : ZeroSet X} (hs : s ∉ F.val) :
    ∃ t ∈ F.val, Disjoint (s : Set X) (t : Set X) := by
  let I := F.val.dual
  have hlt : I < I ⊔ Order.Ideal.principal (OrderDual.toDual s) :=
    Order.Ideal.lt_sup_principal_of_notMem hs
  have he := F.property.maximal_proper hlt
  have hm : OrderDual.toDual (⊥ : ZeroSet X) ∈ I ⊔ Order.Ideal.principal (OrderDual.toDual s) := by
    rw [← SetLike.mem_coe, he]
    exact mem_univ _
  obtain ⟨t, ht, u, hu, htu⟩ := Order.Ideal.mem_sup.mp hm
  refine ⟨t, ht, disjoint_left.mpr ?_⟩
  intro x hx hxt
  exact htu ⟨hxt, hu hx⟩

/-- The ordinary filter generated by the zero-sets in a maximal zero-set filter. -/
def toFilter (F : ZUltrafilter X) : Filter X where
  sets := {s | ∃ Z ∈ F.val, (Z : Set X) ⊆ s}
  univ_sets := ⟨⊤, F.top_mem, subset_rfl⟩
  sets_of_superset := by
    rintro s t ⟨Z, hZ, hZs⟩ hst
    exact ⟨Z, hZ, hZs.trans hst⟩
  inter_sets := by
    rintro s t ⟨Z, hZ, hZs⟩ ⟨W, hW, hWt⟩
    exact ⟨Z ⊓ W, Order.PFilter.inf_mem hZ hW, inter_subset_inter hZs hWt⟩

/-- The ordinary generated filter is proper. -/
instance (F : ZUltrafilter X) : NeBot F.toFilter := by
  refine ⟨fun he ↦ ?_⟩
  have hm : (∅ : Set X) ∈ F.toFilter := empty_mem_iff_bot.mpr he
  obtain ⟨Z, hZ, hZe⟩ := hm
  have he : Z = ⊥ := Subtype.ext (hZe.antisymm (empty_subset _))
  exact F.bot_notMem (he ▸ hZ)

/-- Every maximal zero-set filter is exactly the zero-set trace of an ordinary ultrafilter. -/
theorem exists_ultrafilter_trace (F : ZUltrafilter X) :
    ∃ u : Ultrafilter X, ∀ Z : ZeroSet X, (Z : Set X) ∈ u ↔ Z ∈ F.val := by
  let u := Ultrafilter.of F.toFilter
  refine ⟨u, fun Z ↦ ⟨?_, ?_⟩⟩
  · intro hZ
    by_contra hn
    obtain ⟨W, hW, hd⟩ := F.exists_disjoint_of_notMem hn
    have hWu : (W : Set X) ∈ u := Ultrafilter.of_le _ ⟨W, hW, subset_rfl⟩
    exact u.empty_notMem ((disjoint_iff_inter_eq_empty.mp hd) ▸ (inter_mem hZ hWu))
  · intro hZ
    exact Ultrafilter.of_le _ ⟨Z, hZ, subset_rfl⟩

/-- The ordinary ultrafilter used to represent a maximal zero-set filter. -/
def representingUltrafilter (F : ZUltrafilter X) : Ultrafilter X :=
  F.exists_ultrafilter_trace.choose

/-- Representation preserves precisely the zero-set membership data. -/
@[simp] theorem mem_representingUltrafilter (F : ZUltrafilter X) (Z : ZeroSet X) :
    (Z : Set X) ∈ F.representingUltrafilter ↔ Z ∈ F.val :=
  F.exists_ultrafilter_trace.choose_spec Z

/-- The maximal zero-set filter containing all zero-sets through a point. -/
def pure (x : X) : ZUltrafilter X :=
  let h := exists_maximal_extension (trace ((Pure.pure x : Filter X))) (trace_proper _)
  ⟨h.choose, h.choose_spec.2⟩

/-- The zero-set filter of a point consists exactly of zero-sets containing it. -/
@[simp] theorem mem_pure (x : X) (Z : ZeroSet X) : Z ∈ (pure x).val ↔ x ∈ (Z : Set X) := by
  have hle : trace ((Pure.pure x : Filter X)) ≤ (pure x).val :=
    (exists_maximal_extension (trace ((Pure.pure x : Filter X))) (trace_proper _)).choose_spec.1
  constructor
  · intro hZ
    by_contra hx
    obtain ⟨f, hf, he⟩ := Z.property
    have hfx : f x ≠ 0 := by simpa only [← he, mem_preimage, mem_singleton_iff] using hx
    let W : ZeroSet X := ⟨{y | f y = f x}, ⟨fun y ↦ f y - f x,
      hf.sub continuous_const, by ext y; simp [sub_eq_zero]⟩⟩
    have hW : W ∈ (pure x).val := hle (by change f x = f x; rfl)
    have hbot : Z ⊓ W = ⊥ := by
      apply Subtype.ext
      ext y
      constructor
      · rintro ⟨hyZ, hyW⟩
        have hfy : f y = 0 := by simpa only [← he, mem_preimage, mem_singleton_iff] using hyZ
        exact hfx (hyW.symm.trans hfy)
      · exact False.elim
    exact (pure x).bot_notMem (hbot ▸ Order.PFilter.inf_mem hZ hW)
  · exact fun hx ↦ hle hx

end ZUltrafilter
end TopologyByExample.ZeroSets

end

end _Consolidated_019
