/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Basic.Countable.Defs
import Mathlib.Data.Set.Countable
import Mathlib.Order.CompleteLattice.Basic
import Mathlib.Order.Heyting.Basic
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Defs.Basic
public import Mathlib.Topology.Order.Basic
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# `TopologyByExample.Theorems.SparseTwin083`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrderedCCC
section _Consolidated_001

/-!
# Countable cofinal sets from the countable chain condition

A maximal disjoint family of intervals below a point is countable in a ccc
ordered space. Its right endpoints are cofinal below that point. The dual
argument gives coinitial sets, and hence first countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Every family of sets has a maximal pairwise-disjoint subfamily. -/
theorem exists_maximal_disjoint_subfamily {X : Type*} (F : Set (Set X)) :
    ∃ M ⊆ F, M.PairwiseDisjoint id ∧
      ∀ U ∈ F, (∀ V ∈ M, Disjoint U V) → U ∈ M := by
  classical
  obtain ⟨M, hM, hmax⟩ := zorn_subset {M : Set (Set X) | M ⊆ F ∧ M.PairwiseDisjoint id} (by
    intro C hCF hC
    refine ⟨⋃₀ C, ⟨?_, ?_⟩, fun A hA ↦ subset_sUnion_of_mem hA⟩
    · rintro U ⟨A, hA, hU⟩
      exact (hCF hA).1 hU
    · intro U hU V hV hne
      obtain ⟨A, hA, hUA⟩ := hU
      obtain ⟨B, hB, hVB⟩ := hV
      rcases hC.total hA hB with hAB | hBA
      · exact (hCF hB).2 (hAB hUA) hVB hne
      · exact (hCF hA).2 hUA (hBA hVB) hne)
  refine ⟨M, hM.1, hM.2, ?_⟩
  intro U hUF hd
  have hI : insert U M ⊆ F ∧ (insert U M).PairwiseDisjoint id := by
    refine ⟨insert_subset hUF hM.1, hM.2.insert ?_⟩
    intro V hV _
    exact hd V hV
  exact hmax hI (subset_insert U M) (mem_insert U M)

variable {X : Type*} [LinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X]

/-- A subset with no greatest point in a ccc dense order has a countable cofinal subset. -/
theorem exists_countable_cofinal_subset_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (A : Set X)
    (hA : ∀ b ∈ A, ∃ d ∈ A, b < d) :
    ∃ s ⊆ A, s.Countable ∧ ∀ b ∈ A, ∃ c ∈ s, b ≤ c := by
  classical
  let F : Set (Set X) := {U | ∃ l r : X, l < r ∧ r ∈ A ∧ U = Ioo l r}
  obtain ⟨M, hMF, hMd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hMc : M.Countable := hccc M (by
    intro U hU
    obtain ⟨l, r, hlr, _, rfl⟩ := hMF hU
    exact ⟨isOpen_Ioo, nonempty_Ioo.mpr hlr⟩) hMd
  have hends (U : M) : ∃ l r : X, l < r ∧ r ∈ A ∧ U.val = Ioo l r := hMF U.property
  choose l r hlt hra he using hends
  let s : Set X := range r
  have hs : s ⊆ A := by
    rintro _ ⟨U, rfl⟩
    exact hra U
  have hsc : s.Countable := by
    let : Countable M := hMc.to_subtype
    exact countable_range r
  refine ⟨s, hs, hsc, ?_⟩
  intro b hbA
  by_contra! hn
  obtain ⟨d, hdA, hbd⟩ := hA b hbA
  let U : Set X := Ioo b d
  have hUF : U ∈ F := ⟨b, d, hbd, hdA, rfl⟩
  have hd : ∀ V ∈ M, Disjoint U V := by
    intro V hV
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    have hrb : r ⟨V, hV⟩ < b := hn _ (mem_range_self (f := r) ⟨V, hV⟩)
    have hx : x ∈ Ioo (l ⟨V, hV⟩) (r ⟨V, hV⟩) := (he ⟨V, hV⟩) ▸ hxV
    exact (not_lt_of_ge (hx.2.le.trans hrb.le)) hxU.1
  have hUM := hmax U hUF hd
  have hUU := hd U hUM
  exact (Set.not_nonempty_iff_eq_empty.mpr (disjoint_self.mp hUU)) (nonempty_Ioo.mpr hbd)

/-- The ccc gives a countable cofinal subset below each point of a dense linear order. -/
theorem exists_countable_cofinal_Iio_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (a : X) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c :=
  exists_countable_cofinal_subset_of_ccc hccc (Iio a) fun b hb ↦ by
    obtain ⟨d, hbd, hda⟩ := exists_between hb
    exact ⟨d, hda, hbd⟩

/-- A ccc dense order without a greatest point has a countable cofinal set. -/
theorem exists_countable_cofinal_of_ccc [NoMaxOrder X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∃ s : Set X, s.Countable ∧ ∀ b, ∃ c ∈ s, b ≤ c := by
  obtain ⟨s, _, hsc, hs⟩ := exists_countable_cofinal_subset_of_ccc hccc univ (by
    intro b _
    obtain ⟨d, hbd⟩ := exists_gt b
    exact ⟨d, mem_univ d, hbd⟩)
  exact ⟨s, hsc, fun b ↦ hs b (mem_univ b)⟩

/-- Both countable endpoint families make a ccc dense linear order first countable. -/
theorem firstCountableTopology_of_ccc_dense_order
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : FirstCountableTopology X :=
  firstCountableTopology_of_countable_cofinal
    (exists_countable_cofinal_Iio_of_ccc hccc)
    (exists_countable_cofinal_Iio_of_ccc (X := Xᵒᵈ) hccc)

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ProdLex
section _Consolidated_002

/-!
# Lexicographic products of linear orders

General results about the lexicographic product `α ×ₗ β` of two linear orders, with the order
topology.

## Main statements

* `TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB`: in the lexicographic product of two
  complete linear orders, every set has a least upper bound and a greatest lower bound.
* `TopologyByExample.ProdLex.instCompleteLinearOrder`: the lexicographic product of two complete
  linear orders is a complete linear order, with these bounds as suprema and infima. Hence, with
  the order topology, it is compact.
* `TopologyByExample.ProdLex.firstCountableTopology`: the lexicographic product of two densely
  ordered first-countable linear orders, the second bounded, is first countable in its order
  topology.
* `TopologyByExample.ProdLex.not_countableChainCondition`,
  `TopologyByExample.ProdLex.not_separableSpace`: if `α` is uncountable and `β` has a nonempty
  open interval, then `α ×ₗ β` does not satisfy the countable chain condition, and so is not
  separable, in its order topology.

## Tags

lexicographic order, order topology, complete linear order, first countable, separable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-! ### Lexicographic products -/

namespace ProdLex

open Prod.Lex

section Complete

variable {α β : Type*} [CompleteLinearOrder α] [CompleteLinearOrder β]

/-- The supremum of a set `s` in a lexicographic product: its first coordinate is the supremum
`a` of the first coordinates of `s`, and its second coordinate is the supremum of the second
coordinates of the points of `s` with first coordinate `a` (which is `⊥` if there are none). -/
noncomputable instance instSupSet : SupSet (α ×ₗ β) where
  sSup s :=
    let a := sSup ((fun p ↦ (ofLex p).1) '' s)
    toLex (a, sSup {b | toLex (a, b) ∈ s})

/-- The infimum of a set `s` in a lexicographic product: its first coordinate is the infimum
`a` of the first coordinates of `s`, and its second coordinate is the infimum of the second
coordinates of the points of `s` with first coordinate `a` (which is `⊤` if there are none). -/
noncomputable instance instInfSet : InfSet (α ×ₗ β) where
  sInf s :=
    let a := sInf ((fun p ↦ (ofLex p).1) '' s)
    toLex (a, sInf {b | toLex (a, b) ∈ s})

/-- Unfolding lemma for the supremum in a lexicographic product. -/
theorem sSup_def (s : Set (α ×ₗ β)) :
    sSup s = toLex (sSup ((fun p ↦ (ofLex p).1) '' s),
      sSup {b | toLex (sSup ((fun p ↦ (ofLex p).1) '' s), b) ∈ s}) :=
  rfl

/-- Unfolding lemma for the infimum in a lexicographic product. -/
theorem sInf_def (s : Set (α ×ₗ β)) :
    sInf s = toLex (sInf ((fun p ↦ (ofLex p).1) '' s),
      sInf {b | toLex (sInf ((fun p ↦ (ofLex p).1) '' s), b) ∈ s}) :=
  rfl

private theorem isLUB_sSup' (s : Set (α ×ₗ β)) : IsLUB s (sSup s) := by
  set a := sSup ((fun p ↦ (ofLex p).1) '' s) with ha
  rw [sSup_def, ← ha]
  refine ⟨fun e he ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective e
    have hxa : x ≤ a := le_sSup ⟨_, he, rfl⟩
    rcases hxa.lt_or_eq with hxa | rfl
    · exact toLex_le_toLex.2 (Or.inl hxa)
    · exact toLex_le_toLex.2 (Or.inr ⟨rfl, le_sSup he⟩)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective u
    have hax : a ≤ x := sSup_le <| by
      rintro _ ⟨e, he, rfl⟩
      exact monotone_fst _ _ (hu he)
    rcases hax.lt_or_eq with hax | rfl
    · exact toLex_le_toLex.2 (Or.inl hax)
    · refine toLex_le_toLex.2 (Or.inr ⟨rfl, sSup_le fun b hb ↦ ?_⟩)
      rcases toLex_le_toLex.1 (hu hb) with h | ⟨-, h⟩
      · exact absurd h (lt_irrefl _)
      · exact h

private theorem isGLB_sInf' (s : Set (α ×ₗ β)) : IsGLB s (sInf s) := by
  set a := sInf ((fun p ↦ (ofLex p).1) '' s) with ha
  rw [sInf_def, ← ha]
  refine ⟨fun e he ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective e
    have hax : a ≤ x := sInf_le ⟨_, he, rfl⟩
    rcases hax.lt_or_eq with hax | rfl
    · exact toLex_le_toLex.2 (Or.inl hax)
    · exact toLex_le_toLex.2 (Or.inr ⟨rfl, sInf_le he⟩)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective u
    have hxa : x ≤ a := le_sInf <| by
      rintro _ ⟨e, he, rfl⟩
      exact monotone_fst _ _ (hu he)
    rcases hxa.lt_or_eq with hxa | rfl
    · exact toLex_le_toLex.2 (Or.inl hxa)
    · refine toLex_le_toLex.2 (Or.inr ⟨rfl, le_sInf fun b hb ↦ ?_⟩)
      rcases toLex_le_toLex.1 (hu hb) with h | ⟨-, h⟩
      · exact absurd h (lt_irrefl _)
      · exact h

/-- In the lexicographic product of two complete linear orders, every set has a least upper
bound and a greatest lower bound for the lexicographic order. -/
theorem exists_isLUB_and_exists_isGLB (s : Set (α ×ₗ β)) :
    (∃ x, IsLUB s x) ∧ ∃ x, IsGLB s x :=
  ⟨⟨_, isLUB_sSup' s⟩, ⟨_, isGLB_sInf' s⟩⟩

/-- The lexicographic product of two complete linear orders is a complete lattice. -/
noncomputable instance instCompleteLattice : CompleteLattice (α ×ₗ β) where
  isLUB_sSup s := by exact isLUB_sSup' s
  isGLB_sInf s := by exact isGLB_sInf' s

/-- The lexicographic product of two complete linear orders is a complete linear order. -/
noncomputable instance instCompleteLinearOrder : CompleteLinearOrder (α ×ₗ β) where
  __ := Prod.Lex.instLinearOrder α β
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

end Complete

section Cofinal

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- If every `Set.Iio a` in `α` and every `Set.Iio b` in `β` has a countable cofinal subset, and
`β` has a top element, then every `Set.Iio p` in `α ×ₗ β` has a countable cofinal subset. -/
theorem exists_countable_cofinal_Iio [OrderTop β]
    (hα : ∀ a : α, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c)
    (hβ : ∀ a : β, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c) (p : α ×ₗ β) :
    ∃ s ⊆ Iio p, s.Countable ∧ ∀ q < p, ∃ c ∈ s, q ≤ c := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  by_cases ht : ∃ t', t' < t
  · obtain ⟨t', ht'⟩ := ht
    obtain ⟨s, hst, hsc, hs⟩ := hβ t
    obtain ⟨c₀, hc₀, -⟩ := hs t' ht'
    refine ⟨(fun u ↦ toLex (x, u)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst hu⟩)
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hyx | ⟨rfl, hvt⟩
      · exact ⟨_, mem_image_of_mem _ hc₀, toLex_le_toLex.2 (Or.inl hyx)⟩
      · obtain ⟨c, hc, hvc⟩ := hs v hvt
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex.2 (Or.inr ⟨rfl, hvc⟩)⟩
  · push Not at ht
    obtain ⟨s, hsx, hsc, hs⟩ := hα x
    refine ⟨(fun y ↦ toLex (y, ⊤)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact toLex_lt_toLex.2 (Or.inl (hsx hy))
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hyx | ⟨-, hvt⟩
      · obtain ⟨c, hc, hyc⟩ := hs y hyx
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex'.2 ⟨hyc, fun _ ↦ le_top⟩⟩
      · exact absurd hvt (not_lt.2 (ht v))

/-- If every `Set.Ioi a` in `α` and every `Set.Ioi b` in `β` has a countable coinitial subset,
and `β` has a bottom element, then every `Set.Ioi p` in `α ×ₗ β` has a countable coinitial
subset. -/
theorem exists_countable_coinitial_Ioi [OrderBot β]
    (hα : ∀ a : α, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b)
    (hβ : ∀ a : β, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b) (p : α ×ₗ β) :
    ∃ s ⊆ Ioi p, s.Countable ∧ ∀ q > p, ∃ c ∈ s, c ≤ q := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  by_cases ht : ∃ t', t < t'
  · obtain ⟨t', ht'⟩ := ht
    obtain ⟨s, hst, hsc, hs⟩ := hβ t
    obtain ⟨c₀, hc₀, -⟩ := hs t' ht'
    refine ⟨(fun u ↦ toLex (x, u)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst hu⟩)
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hxy | ⟨rfl, htv⟩
      · exact ⟨_, mem_image_of_mem _ hc₀, toLex_le_toLex.2 (Or.inl hxy)⟩
      · obtain ⟨c, hc, hcv⟩ := hs v htv
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex.2 (Or.inr ⟨rfl, hcv⟩)⟩
  · push Not at ht
    obtain ⟨s, hsx, hsc, hs⟩ := hα x
    refine ⟨(fun y ↦ toLex (y, ⊥)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact toLex_lt_toLex.2 (Or.inl (hsx hy))
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hxy | ⟨-, htv⟩
      · obtain ⟨c, hc, hcy⟩ := hs y hxy
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex'.2 ⟨hcy, fun _ ↦ bot_le⟩⟩
      · exact absurd htv (not_lt.2 (ht v))

end Cofinal

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- The lexicographic product `α ×ₗ β` of two densely ordered first-countable linear orders, with
`β` bounded, is first countable in its order topology. -/
theorem firstCountableTopology [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α]
    [FirstCountableTopology α] [TopologicalSpace β] [OrderTopology β] [DenselyOrdered β]
    [FirstCountableTopology β] [BoundedOrder β] [TopologicalSpace (α ×ₗ β)]
    [OrderTopology (α ×ₗ β)] : FirstCountableTopology (α ×ₗ β) :=
  firstCountableTopology_of_countable_cofinal
    (exists_countable_cofinal_Iio TopologyByExample.exists_countable_cofinal_Iio
      TopologyByExample.exists_countable_cofinal_Iio)
    (exists_countable_coinitial_Ioi TopologyByExample.exists_countable_coinitial_Ioi
      TopologyByExample.exists_countable_coinitial_Ioi)

/-- The open interval from `(x, a)` to `(x, c)` in `α ×ₗ β` lies in the
fibre over `x`. -/
theorem fst_eq_of_mem_Ioo {x : α} {a c : β} {z : α ×ₗ β}
    (hz : z ∈ Ioo (toLex (x, a)) (toLex (x, c))) : (ofLex z).1 = x :=
  le_antisymm (monotone_fst _ _ hz.2.le) (monotone_fst _ _ hz.1.le)

/-- If `α` is uncountable and `β` has a nonempty open interval `(a, c)`, then the lexicographic
product `α ×ₗ β` does not satisfy the countable chain condition in its order topology: the open
intervals from `(x, a)` to `(x, c)`, `x : α`, are uncountably many pairwise disjoint nonempty open
sets. -/
theorem not_countableChainCondition [Uncountable α] [TopologicalSpace (α ×ₗ β)]
    [OrderTopology (α ×ₗ β)] {a b c : β} (hab : a < b) (hbc : b < c) :
    ¬∀ S : Set (Set (α ×ₗ β)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  set f : α → Set (α ×ₗ β) := fun x ↦ Ioo (toLex (x, a)) (toLex (x, c))
  have hne (x : α) : (f x).Nonempty :=
    ⟨toLex (x, b), toLex_lt_toLex.2 (Or.inr ⟨rfl, hab⟩), toLex_lt_toLex.2 (Or.inr ⟨rfl, hbc⟩)⟩
  have hdisj {x y : α} (hxy : x ≠ y) : Disjoint (f x) (f y) :=
    Set.disjoint_left.2 fun z hzx hzy ↦
      hxy ((fst_eq_of_mem_Ioo hzx).symm.trans (fst_eq_of_mem_Ioo hzy))
  have hinj : Function.Injective f := fun x y hxy ↦ by
    by_contra hxy'
    obtain ⟨z, hz⟩ := hne x
    exact Set.disjoint_left.1 (hdisj hxy') hz (hxy ▸ hz)
  have hc := h (range f) (by rintro _ ⟨x, rfl⟩; exact ⟨isOpen_Ioo, hne x⟩) <| by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    exact hdisj fun h ↦ hxy (h ▸ rfl)
  have := hc.preimage_of_injOn hinj.injOn
  rw [preimage_range] at this
  exact not_countable_univ this

/-- If `α` is uncountable and `β` has a nonempty open interval `(a, c)`, then the lexicographic
product `α ×ₗ β` is not separable in its order topology, since it does not satisfy the countable
chain condition. -/
theorem not_separableSpace [Uncountable α] [TopologicalSpace (α ×ₗ β)] [OrderTopology (α ×ₗ β)]
    {a b c : β} (hab : a < b) (hbc : b < c) : ¬SeparableSpace (α ×ₗ β) := fun _ ↦
  not_countableChainCondition hab hbc (countableChainCondition_of_separableSpace (X := α ×ₗ β))

end ProdLex

end TopologyByExample

end
end _Consolidated_002
