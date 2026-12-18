/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Theorems.Consolidated.GeneralLayer024
public import TopologyByExample.Theorems.NumberOfOpenSets.CountablePower
public import TopologyByExample.Theorems.NumberOfOpenSets.Singular
public import TopologyByExample.Theorems.NumberOfOpenSets.Weight.Bound
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.CardinalInvariantsAndPartitions`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ScatteredHeight/Derivatives.lean
section _Consolidated_001

/-!
# Countable width and the height of scattered spaces

Open embeddings preserve membership in every Cantor–Bendixson derivative. Cutting off
a closed derivative and adjoining a point at infinity relate compact and locally compact
versions of the height question.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The rank-α level consists of the isolated points of the α-th derivative. -/
def level (X : Type) [TopologicalSpace X] (α : Ordinal.{0}) : Set X :=
  iteratedDerivedSet (univ : Set X) α \ iteratedDerivedSet univ (α + 1)

/-- Every Cantor–Bendixson level is countable. -/
def CountableWidth (X : Type) [TopologicalSpace X] : Prop :=
  ∀ α : Ordinal.{0}, #(level X α) ≤ ℵ₀

private theorem countable_level_iff {α : Ordinal.{0}} :
    (level X α).Countable ↔ #(level X α) ≤ ℵ₀ := by
  rw [Cardinal.mk_le_aleph0_iff, countable_coe_iff]

/-- Membership in a transfinite derivative can be tested in any open subspace
containing the point. -/
theorem mem_derivative_iff {f : X → Y} (hf : IsOpenEmbedding f) (x : X) (α : Ordinal.{0}) :
    f x ∈ iteratedDerivedSet (univ : Set Y) α ↔ x ∈ iteratedDerivedSet univ α := by
  induction α using Ordinal.limitRecOn generalizing x with
  | zero => simp only [iteratedDerivedSet_zero, mem_univ]
  | add_one α ih =>
    rw [iteratedDerivedSet_succ, iteratedDerivedSet_succ, relDerivedSet_apply,
      relDerivedSet_apply, mem_inter_iff, mem_inter_iff, ih, mem_derivedSet, mem_derivedSet,
      accPt_iff_nhds, accPt_iff_nhds]
    refine and_congr_left fun _ ↦ ⟨?_, ?_⟩
    · intro h U hU
      obtain ⟨_, ⟨⟨y, hy, rfl⟩, hdy⟩, hne⟩ := h _ (hf.isOpenMap.image_mem_nhds hU)
      exact ⟨y, ⟨hy, (ih y).mp hdy⟩, fun he ↦ hne (congrArg f he)⟩
    · intro h U hU
      obtain ⟨y, ⟨hy, hdy⟩, hne⟩ := h _ (hf.continuous.continuousAt.preimage_mem_nhds hU)
      exact ⟨f y, ⟨hy, (ih y).mpr hdy⟩, fun he ↦ hne (hf.isEmbedding.injective he)⟩
  | limit α hα ih =>
    rw [iteratedDerivedSet_limit hα, iteratedDerivedSet_limit hα]
    simp only [mem_iInter₂]
    exact forall_congr' fun β ↦ forall_congr' fun hβ ↦ ih β hβ x

/-- Rank levels restrict exactly along open embeddings. -/
theorem mem_level_iff {f : X → Y} (hf : IsOpenEmbedding f) (x : X) (α : Ordinal.{0}) :
    f x ∈ level Y α ↔ x ∈ level X α := by
  simp only [level, Set.mem_sdiff, mem_derivative_iff hf]

/-- Countable width passes to an open subspace. -/
theorem CountableWidth.of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (hY : CountableWidth Y) : CountableWidth X := by
  intro α
  apply countable_level_iff.mp
  apply countable_of_injective_of_countable_image (f := f) hf.isEmbedding.injective.injOn
  have hy : (level Y α).Countable := countable_level_iff.mpr (hY α)
  apply hy.mono
  rintro _ ⟨x, hx, rfl⟩
  exact (mem_level_iff hf x α).mpr hx

/-- Adding a point at infinity adds at most one point to each rank level. -/
theorem CountableWidth.onePoint (hX : CountableWidth X) : CountableWidth (OnePoint X) := by
  intro α
  apply countable_level_iff.mp
  have h := (countable_level_iff.mpr (hX α)).image ((↑) : X → OnePoint X)
  apply (h.insert ∞).mono
  intro y hy
  by_cases he : y = ∞
  · exact Or.inl he
  obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.mp he
  exact Or.inr ⟨x, (mem_level_iff OnePoint.isOpenEmbedding_coe x α).mp hy, rfl⟩

private theorem scattered_of_empty {α : Ordinal.{0}}
    (h : iteratedDerivedSet (univ : Set X) α = ∅) : ScatteredSpace X := by
  refine ⟨fun s hs ↦ subset_empty_iff.mp ?_⟩
  rw [← h, ← iteratedDerivedSet_constant_iff_preperfect.mp hs α]
  exact iteratedDerivedSet_mono (subset_univ s) α

/-- Every nonempty derivative of a scattered space has a point of exactly that rank. -/
theorem level_nonempty [ScatteredSpace X] (α : Ordinal.{0})
    (h : (iteratedDerivedSet (univ : Set X) α).Nonempty) : (level X α).Nonempty := by
  by_contra! he
  apply h.ne_empty
  apply ScatteredSpace.eq_empty_of_preperfect
  rw [preperfect_iff_eq_relDerivedSet, ← iteratedDerivedSet_succ]
  exact (subset_antisymm (sdiff_eq_empty.mp he)
    (iteratedDerivedSet_antitone _ (Order.le_succ α)))

/-- Removing the α-th derivative yields an open subspace of height exactly α
whenever α is reached in a scattered space. -/
theorem cut [ScatteredSpace X] (α : Ordinal.{0})
    (h : (iteratedDerivedSet (univ : Set X) α).Nonempty) (hw : CountableWidth X) :
    ∃ U : Set X, IsOpen U ∧ CountableWidth U ∧
      iteratedDerivedSet (univ : Set U) α = ∅ ∧
      ∀ β < α, (iteratedDerivedSet (univ : Set U) β).Nonempty := by
  let U := (iteratedDerivedSet (univ : Set X) α)ᶜ
  have ho : IsOpen U := (isClosed_iteratedDerivedSet isClosed_univ α).isOpen_compl
  have hf := ho.isOpenEmbedding_subtypeVal
  refine ⟨U, ho, .of_isOpenEmbedding hf hw, ?_, ?_⟩
  · exact eq_empty_of_forall_notMem fun x hx ↦ x.property ((mem_derivative_iff hf x α).mpr hx)
  · intro β hβ
    obtain ⟨x, hx, hn⟩ := level_nonempty β (h.mono (iteratedDerivedSet_antitone _ hβ.le))
    have hxU : x ∈ U := fun h' ↦ hn (iteratedDerivedSet_antitone _ (Order.succ_le_of_lt hβ) h')
    exact ⟨⟨x, hxU⟩, (mem_derivative_iff hf ⟨x, hxU⟩ β).mp hx⟩

/-- In a compact space the first empty derivative cannot occur at a limit ordinal. -/
theorem limit_nonempty [CompactSpace X] {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (h : ∀ β < α, (iteratedDerivedSet (univ : Set X) β).Nonempty) :
    (iteratedDerivedSet (univ : Set X) α).Nonempty := by
  have : Nonempty (Iio α) := ⟨⟨⊥, hα.bot_lt⟩⟩
  let F : Iio α → Set X := fun i ↦ iteratedDerivedSet univ i.val
  have hF (i : Iio α) : IsClosed (F i) := isClosed_iteratedDerivedSet isClosed_univ _
  have hd : Directed (· ⊇ ·) F := fun i j ↦ ⟨max i j,
    iteratedDerivedSet_antitone _ (le_max_left i j : i.val ≤ (max i j).val),
    iteratedDerivedSet_antitone _ (le_max_right i j : j.val ≤ (max i j).val)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hd
    (fun i ↦ h i i.property) (fun i ↦ (hF i).isCompact) hF
  rw [iteratedDerivedSet_limit hα]
  exact ⟨x, mem_iInter₂.mpr fun β hβ ↦ mem_iInter.mp hx ⟨β, hβ⟩⟩


/-- A one-point compactification of a space of limit height α has exactly the added
point at rank α. -/
theorem onePoint_derivative {α : Ordinal.{0}}
    (hα : Order.IsSuccLimit α) (he : iteratedDerivedSet (univ : Set X) α = ∅)
    (h : ∀ β < α, (iteratedDerivedSet (univ : Set X) β).Nonempty) :
    iteratedDerivedSet (univ : Set (OnePoint X)) α = {∞} := by
  have hn : (iteratedDerivedSet (univ : Set (OnePoint X)) α).Nonempty := by
    apply limit_nonempty hα
    intro β hβ
    obtain ⟨x, hx⟩ := h β hβ
    exact ⟨x, (mem_derivative_iff OnePoint.isOpenEmbedding_coe x β).mpr hx⟩
  have hs : iteratedDerivedSet (univ : Set (OnePoint X)) α ⊆ {∞} := by
    intro x hx
    by_contra hne
    obtain ⟨y, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hne
    exact he.subset ((mem_derivative_iff OnePoint.isOpenEmbedding_coe y α).mp hx)
  obtain ⟨x, hx⟩ := hn
  exact subset_antisymm hs (singleton_subset_iff.mpr ((show x = ∞ from hs hx) ▸ hx))

private theorem scattered_of_singleton {x : X} {α : Ordinal.{0}}
    (h : iteratedDerivedSet (univ : Set X) α = {x}) : ScatteredSpace X := by
  apply scattered_of_empty (α := α + 1)
  rw [iteratedDerivedSet_succ, h, relDerivedSet_apply]
  apply eq_empty_of_forall_notMem
  rintro y ⟨hy, rfl : y = x⟩
  obtain ⟨z, ⟨_, hz⟩, hne⟩ := accPt_iff_nhds.mp (mem_derivedSet.mp hy) univ univ_mem
  exact hne hz

/-- At limit height, compact scattered spaces reaching α and locally compact scattered
spaces of exact height α have equivalent existence statements for countable width. -/
theorem compact_iff_locallyCompact {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    (∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧ CountableWidth X ∧
      (iteratedDerivedSet (univ : Set X) α).Nonempty) ↔
    (∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧ CountableWidth X ∧
      iteratedDerivedSet (univ : Set X) α = ∅ ∧
      ∀ β < α, (iteratedDerivedSet (univ : Set X) β).Nonempty) := by
  constructor
  · rintro ⟨X, t, hc, ht, hs, hw, h⟩
    obtain ⟨U, ho, hU, he, hn⟩ := cut α h hw
    exact ⟨U, inferInstance, ho.locallyCompactSpace, inferInstance,
      scattered_of_empty he, hU, he, hn⟩
  · rintro ⟨X, t, hc, ht, _, hw, he, hn⟩
    have hd := onePoint_derivative hα he hn
    exact ⟨OnePoint X, inferInstance, inferInstance, inferInstance, scattered_of_singleton hd,
      hw.onePoint, ⟨∞, hd.symm.subset (mem_singleton _)⟩⟩

/-- TBE-OP-0060 is the negation of the locally compact existence assertion underlying
TBE-OP-0092. This equivalence concerns the two propositions in the same universe. -/
theorem weiss_iff :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree ↔
    ¬ LcsSpaceCountableWidthHeightOmegaThree := by
  change WeissCompactScatteredCountableWidthHeightLtOmegaThree ↔
    ¬ (∃ (X : Type) (_ : TopologicalSpace X),
      LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧ CountableWidth X ∧
      iteratedDerivedSet (univ : Set X) (Ordinal.omega 3) = ∅ ∧
      ∀ β < Ordinal.omega 3, (iteratedDerivedSet (univ : Set X) β).Nonempty)
  rw [← compact_iff_locallyCompact (Cardinal.isSuccLimit_omega 3)]
  constructor
  · rintro h ⟨X, t, hc, ht, hs, hw, hn⟩
    exact hn.ne_empty (h X hc ht hs hw)
  · intro h X t hc ht hs hw
    exact not_nonempty_iff_eq_empty.mp fun hn ↦ h ⟨X, t, hc, ht, hs, hw, hn⟩

end TopologyByExample.OpenProblems.Weiss

end
end _Consolidated_001

-- Source: Shani/Topology.lean
section _Consolidated_002

/-!
# A regular nonseparable space whose square has countable spread

Given the two-column coloring of Theorem 14 of Assaf Shani's *On Moore's partition*,
put on the countable ordinals the topology induced by their binary color profiles.
The diagonal coordinate distinguishes each point from all its predecessors. In the
square, an uncountable discrete family would give finite coordinate neighborhoods
separating all its members. Thin their supports to a Δ-system, fix their values on
the root and their patterns on the petals, and use the coloring on the two remaining
moving coordinates. Two distinct members must then agree on one member's neighborhood.

The induced-topology and Δ-system arguments adapt Lucas Wiman's formalization in
`TopologyByExample.Spaces.MooreLSpace.Space`. The binary diagonal, two-coordinate
matching argument, and specialization to the catalogue statement are added here.

This file was adapted by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open scoped Ordinal
open Set Topology TopologicalSpace Order Cardinal
open TopologyByExample.CompactHausdorff
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.ShaniSquare

/-- Points of Shani's coloring space. The unit diagonal marks the first ordinal not hidden
from a coordinate test. Strictly above the diagonal we use the two-color partition. -/
@[ext]
structure Point (_ : Ω → Ω → Bool) where
  /-- The countable ordinal of this point. -/
  index : Ω

variable (c : Ω → Ω → Bool)

/-- The binary profile of a countable ordinal. -/
noncomputable def embed (x : Point c) (α : Ω) : Bool :=
  if α < x.index then c α x.index else decide (α = x.index)

noncomputable instance : TopologicalSpace (Point c) :=
  TopologicalSpace.induced (embed c) inferInstance

/-- The topology on the coloring space is induced by the profile map. -/
theorem inducing : Topology.IsInducing (embed c) := ⟨rfl⟩

/-- Evaluation at the larger of two distinct ordinals separates their profiles. -/
theorem embed_injective : Function.Injective (embed c) := by
  rintro ⟨x⟩ ⟨y⟩ h
  congr 1
  rcases lt_trichotomy x y with hlt | heq | hgt
  · have z := congrFun h y
    simp only [embed, not_lt_of_ge hlt.le, ↓reduceIte, ne_of_gt hlt, decide_false,
        lt_self_iff_false, decide_true, Bool.false_eq_true] at z
  · exact heq
  · have z := congrFun h x
    simp only [embed, lt_self_iff_false, ↓reduceIte, decide_true, not_lt_of_ge hgt.le,
        ne_of_gt hgt, decide_false, Bool.true_eq_false] at z

instance : T1Space (Point c) :=
  (show Topology.IsEmbedding (embed c) from ⟨inducing c, embed_injective c⟩).t1Space

instance : RegularSpace (Point c) := (inducing c).regularSpace

/-- Every countable set misses a nonempty coordinate cylinder. -/
theorem not_separable : ¬ SeparableSpace (Point c) := by
  apply not_separableSpace_of_surjective (x := Point.mk) (fun y ↦ ⟨y.index, rfl⟩)
  intro α hd
  let γ := succ α
  have hO : IsOpen {x : Point c | embed c x γ = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply γ).comp (inducing c).continuous)
  obtain ⟨_, hy, ⟨β, hβ, rfl⟩⟩ := hd.inter_open_nonempty _ hO ⟨⟨γ⟩, by simp [embed]⟩
  have hh : β < γ := (mem_Iic.mp hβ).trans_lt (lt_succ α)
  simp only [embed, Bool.ite_eq_true_distrib, decide_eq_true_eq, mem_ofPred_eq, not_lt_of_ge hh.le,
      ↓reduceIte, ne_of_gt hh] at hy

/-- A finite set of coordinate values determines a neighborhood inside any given open set. -/
theorem cylinder {x : Point c} {U : Set (Point c)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset Ω, ∀ y : Point c, (∀ i ∈ F, embed c y i = embed c x i) → y ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hV _ hx
  exact ⟨F, fun y h ↦ hsub fun i hi ↦ (h i hi).symm ▸ (hu i hi).2⟩

/-- A neighborhood of a pair can be tested on one finite set in both coordinates. -/
theorem square_cylinder {x : Point c × Point c} {U : Set (Point c × Point c)}
    (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset Ω, ∀ y : Point c × Point c,
      (∀ i ∈ F, embed c y.1 i = embed c x.1 i ∧ embed c y.2 i = embed c x.2 i) → y ∈ U := by
  obtain ⟨A, B, hA, hB, hxA, hxB, hsub⟩ := isOpen_prod_iff.mp ho x.1 x.2 hx
  obtain ⟨F, hF⟩ := cylinder c hA hxA
  obtain ⟨G, hG⟩ := cylinder c hB hxB
  exact ⟨F ∪ G, fun y h ↦ hsub ⟨hF _ fun i hi ↦ (h i (Finset.mem_union_left _ hi)).1,
    hG _ fun i hi ↦ (h i (Finset.mem_union_right _ hi)).2⟩⟩

/-- A two-column finite-pattern coloring in the sense of Shani's Theorem 14. -/
def Rectangles : Prop :=
  ∀ (k l : ℕ), l ≤ 2 →
    ∀ (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
    (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
    ∀ φ : Fin k → Fin l → Bool, ∃ a ∈ A, ∃ b ∈ B,
      (∀ i j, a i < b j) ∧ ∀ i j, c (a i) (b j) = φ i j

/-- Disjoint finite tuples indexed by unboundedly many countable ordinals are cofinal. -/
theorem cofinal_petals {k : ℕ} (a : Ω → Fin k → Ω) {S : Set Ω} (hS : ¬BddAbove S)
    (hdis : ∀ ξ ∈ S, ∀ η ∈ S, ∀ i j, a ξ i = a η j → ξ = η) :
    ∀ γ, ∃ ξ ∈ S, ∀ i, γ < a ξ i := by
  intro γ
  have hsmall : (S ∩ {ξ | ∃ i, a ξ i ≤ γ}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun y _ ↦
      (show {ξ | ξ ∈ S ∧ ∃ i, a ξ i = y}.Subsingleton from ?_).countable).mono ?_
    · rintro ξ ⟨hξ, i, hi⟩ η ⟨hη, j, hj⟩
      exact hdis _ hξ _ hη _ _ (hi.trans hj.symm)
    · rintro ξ ⟨hξ, i, hi⟩
      exact mem_biUnion (x := a ξ i) hi ⟨hξ, i, rfl⟩
  obtain ⟨ξ, hξ, hgood⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hS hsmall)
  exact ⟨ξ, hξ, fun i ↦ lt_of_not_ge fun h ↦ hgood ⟨hξ, i, h⟩⟩

/-- A rectangle pattern matches petals from two distinct members of an unbounded family. -/
theorem match_petals (hc : Rectangles c) {k : ℕ} (a : Ω → Fin k → Ω) {S : Set Ω}
    (hS : ¬BddAbove S) (hinj : ∀ ξ ∈ S, Function.Injective (a ξ))
    (hdis : ∀ ξ ∈ S, ∀ η ∈ S, ∀ i j, a ξ i = a η j → ξ = η)
    (J : Finset (Fin k)) (hJ : J.card ≤ 2) (φ : Fin k → Fin k → Bool) :
    ∃ ξ ∈ S, ∃ η ∈ S, ξ ≠ η ∧
      ∀ i j, j ∈ J → a ξ i < a η j ∧ c (a ξ i) (a η j) = φ i j := by
  classical
  obtain ⟨S₁, hs₁, S₂, hs₂, hd, hb₁, hb₂⟩ := exists_split hS
  let e := J.orderEmbOfFin rfl
  let b : Ω → Fin J.card → Ω := fun ξ j ↦ a ξ (e j)
  have h₁ := cofinal_petals a hb₁ (fun ξ hξ η hη ↦ hdis ξ (hs₁ hξ) η (hs₁ hη))
  have h₂ := cofinal_petals a hb₂ (fun ξ hξ η hη ↦ hdis ξ (hs₂ hξ) η (hs₂ hη))
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hcolor⟩ :=
    hc k J.card hJ (a '' S₁) (b '' S₂)
      (fun γ ↦ by obtain ⟨ξ,hξ,h⟩ := h₁ γ; exact ⟨_,⟨ξ,hξ,rfl⟩,h⟩)
      (fun γ ↦ by obtain ⟨η,hη,h⟩ := h₂ γ; exact ⟨_,⟨η,hη,rfl⟩,fun j ↦ h (e j)⟩)
      (by rintro _ ⟨ξ,hξ,rfl⟩; exact hinj ξ (hs₁ hξ))
      (by rintro _ ⟨η,hη,rfl⟩; exact (hinj η (hs₂ hη)).comp e.injective)
      (fun i j ↦ φ i (e j))
  refine ⟨ξ, hs₁ hξ, η, hs₂ hη, fun h ↦ (Set.disjoint_left.mp hd hξ (h ▸ hη)), ?_⟩
  intro i j hj
  have hmem : j ∈ Set.range e := by
    rw [show Set.range e = (J : Set (Fin k)) from Finset.range_orderEmbOfFin _ _]
    exact hj
  obtain ⟨j, rfl⟩ := hmem
  exact ⟨hlt i j, hcolor i j⟩

private noncomputable def coord {k : ℕ} {R : Finset Ω} (a : Fin k → Ω) : Option (R ⊕ Fin k) → Ω
  | none => ⊥
  | some (.inl r) => r
  | some (.inr i) => a i

/-- An uncountable family of distinct pairs cannot be separated by finite coordinate tests. -/
theorem collide (hc : Rectangles c) (x : Ω → Bool → Ω) (hx : Function.Injective x)
    (F : Ω → Finset Ω) :
    ∃ ξ η, ξ ≠ η ∧ ∀ r ∈ F ξ, ∀ j,
      embed c ⟨x η j⟩ r = embed c ⟨x ξ j⟩ r := by
  classical
  let G (ξ : Ω) := insert (x ξ true) (insert (x ξ false) (F ξ))
  have hxG (ξ : Ω) (j : Bool) : x ξ j ∈ G ξ := by cases j <;> simp [G]
  have hGunc : ¬(G '' univ).Countable := by
    intro hh
    let U : Set Ω := ⋃ t ∈ G '' univ, (t : Set Ω)
    have hU : U.Countable := hh.biUnion fun t _ ↦ t.finite_toSet.countable
    let f (ξ : Ω) (j : Bool) : U := ⟨x ξ j, mem_biUnion ⟨ξ, mem_univ _, rfl⟩ (hxG ξ j)⟩
    have : Countable U := hU.to_subtype
    have hf : Function.Injective f := fun i j h ↦
      hx (funext fun b ↦ congrArg Subtype.val (congrFun h b))
    exact not_countable (α := Ω) hf.countable
  obtain ⟨S₀, -, hb₀, hi₀⟩ := exists_injOn_not_bddAbove G hGunc
  obtain ⟨S₁, -, hb₁, R, hR⟩ := exists_indexed_deltaSystem hb₀ G hi₀
  let P ξ := G ξ \ R
  obtain ⟨k, hb₂⟩ := exists_not_bddAbove_fiber hb₁ fun ξ ↦ (P ξ).card
  let S₂ := S₁ ∩ (fun ξ ↦ (P ξ).card) ⁻¹' {k}
  let a (ξ : Ω) (i : Fin k) := if h : (P ξ).card = k then (P ξ).orderEmbOfFin h i else ⊥
  have ha (ξ : Ω) (hξ : ξ ∈ S₂) :
      Function.Injective (a ξ) ∧ ∀ r, r ∈ P ξ ↔ ∃ i, a ξ i = r := by
    have h : (P ξ).card = k := hξ.2
    have he : a ξ = (P ξ).orderEmbOfFin h := funext fun i ↦ dite_eq_left h
    rw [he]
    exact ⟨((P ξ).orderEmbOfFin h).injective, fun r ↦ by
      rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ h]; rfl⟩
  have hdis : ∀ ξ ∈ S₂, ∀ η ∈ S₂, ∀ i j, a ξ i = a η j → ξ = η := by
    intro ξ hξ η hη i j he
    by_contra hn
    have h₁ := (ha ξ hξ).2 _ |>.mpr ⟨i, rfl⟩
    have h₂ := (ha η hη).2 _ |>.mpr ⟨j, he.symm⟩
    have hmem := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp h₁).1, (Finset.mem_sdiff.mp h₂).1⟩
    rw [hR ξ hξ.1 η hη.1 hn] at hmem
    exact (Finset.mem_sdiff.mp h₁).2 hmem
  have htags : ∀ ξ, ∃ t : Bool → Option (R ⊕ Fin k),
      ξ ∈ S₂ → ∀ j, coord (a ξ) (t j) = x ξ j := by
    intro ξ
    by_cases hs : ξ ∈ S₂
    · have ht (j : Bool) : ∃ t : Option (R ⊕ Fin k), coord (a ξ) t = x ξ j := by
        by_cases hr : x ξ j ∈ R
        · exact ⟨some (.inl ⟨_, hr⟩), rfl⟩
        · obtain ⟨i, hi⟩ := (ha ξ hs).2 _ |>.mp (Finset.mem_sdiff.mpr ⟨hxG ξ j, hr⟩)
          exact ⟨some (.inr i), hi⟩
      choose t ht' using ht
      exact ⟨t, fun _ ↦ ht'⟩
    · exact ⟨fun _ ↦ none, fun h ↦ False.elim (hs h)⟩
  choose tag htag using htags
  obtain ⟨t, hb₃⟩ := exists_not_bddAbove_fiber hb₂ tag
  let S₃ := S₂ ∩ tag ⁻¹' {t}
  let root (ξ : Ω) (r : R) (j : Bool) := embed c ⟨x ξ j⟩ r
  let petal (ξ : Ω) (i : Fin k) (j : Bool) := embed c ⟨x ξ j⟩ (a ξ i)
  obtain ⟨ur, hb₄⟩ := exists_not_bddAbove_fiber hb₃ root
  let S₄ := S₃ ∩ root ⁻¹' {ur}
  obtain ⟨v, hb₅⟩ := exists_not_bddAbove_fiber hb₄ petal
  let S₅ := S₄ ∩ petal ⁻¹' {v}
  have hd (ξ : Ω) (hs : ξ ∈ S₅) (j : Bool) : coord (a ξ) (t j) = x ξ j := by
    have h : tag ξ = t := hs.1.1.2
    rw [← h]; exact htag ξ hs.1.1.1 j
  have hV (ξ : Ω) (hs : ξ ∈ S₅) (i : Fin k) (j : Bool) :
      v i j = embed c ⟨x ξ j⟩ (a ξ i) := congrFun (congrFun (show petal ξ = v from hs.2).symm i) j
  let q : Option (R ⊕ Fin k) → Finset (Fin k)
    | some (.inr j) => {j}
    | _ => ∅
  have hq (s : Option (R ⊕ Fin k)) : (q s).card ≤ 1 := by
    rcases s with _ | (r|i) <;> simp [q]
  let J := q (t true) ∪ q (t false)
  have hJ : J.card ≤ 2 := (Finset.card_union_le _ _).trans (add_le_add (hq _) (hq _))
  let φ (i j : Fin k) := if t true = some (.inr j) then v i true else v i false
  have hvcong (i : Fin k) {j j' : Bool} (ht : t j = t j') : v i j = v i j' := by
    obtain ⟨ζ,hζ⟩ := nonempty_of_not_bddAbove hb₅
    have hsame : x ζ j = x ζ j' := by rw [← hd ζ hζ j, ← hd ζ hζ j', ht]
    rw [hV ζ hζ i j, hV ζ hζ i j', hsame]
  have hφ (i m : Fin k) (j : Bool) (hm : t j = some (.inr m)) : φ i m = v i j := by
    cases j with
    | true => simp only [hm, Option.some.injEq, Sum.inr.injEq, ↓reduceIte, φ]
    | false =>
      by_cases ht : t true = some (.inr m)
      · simpa only [ht, Option.some.injEq, Sum.inr.injEq, ↓reduceIte,
          φ] using hvcong i (ht.trans hm.symm)
      · simp only [ht, ↓reduceIte, φ]
  obtain ⟨ξ,hξ,η,hη,hne,hc'⟩ := match_petals c hc a hb₅
    (fun i hi ↦ (ha i hi.1.1.1).1)
    (fun i hi j hj ↦ hdis i hi.1.1.1 j hj.1.1.1) J hJ φ
  refine ⟨ξ, η, hne, ?_⟩
  intro r hr j
  by_cases hrR : r ∈ R
  · exact congrFun (congrFun ((show root η = ur from hη.1.2).trans
      (show root ξ = ur from hξ.1.2).symm) ⟨r,hrR⟩) j
  have hG : r ∈ G ξ := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hr)
  obtain ⟨i,rfl⟩ := (ha ξ hξ.1.1.1).2 _ |>.mp (Finset.mem_sdiff.mpr ⟨hG,hrR⟩)
  rcases ht : t j with _ | (u|m)
  · have he : x η j = x ξ j := by rw [← hd η hη j, ← hd ξ hξ j, ht]; rfl
    rw [he]
  · have he : x η j = x ξ j := by rw [← hd η hη j, ← hd ξ hξ j, ht]; rfl
    rw [he]
  · have hm : m ∈ J := by cases j <;> simp [J,q,ht]
    obtain ⟨hlt, hcol⟩ := hc' i m hm
    have hxb : x η j = a η m := by rw [← hd η hη j, ht]; rfl
    rw [← hV ξ hξ i j, hxb]
    simpa only [embed, hlt, ↓reduceIte] using hcol.trans (hφ i m j ht)

/-- A countable-spread square for this nonseparable regular space refutes Conjecture (M). -/
theorem refutes_catalogue (hs : topSpread (Point c × Point c) ≤ ℵ₀) :
    ¬ CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread := by
  intro h
  have := (h (Point c) inferInstance inferInstance hs).1
  exact not_separable c (hereditarilySeparable_separable (X := Point c))

/-- Every discrete subspace of the square of the coloring space is countable. -/
theorem spread_square (hc : Rectangles c) : topSpread (Point c × Point c) ≤ ℵ₀ := by
  classical
  apply csSup_le'
  rintro _ ⟨D, hD, rfl⟩
  by_contra! hu
  have hmk : #Ω = ℵ₁ := by
    change #((ω₁ : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hle : #Ω ≤ #D := hmk ▸ Cardinal.aleph_one_le_iff.mpr hu
  obtain ⟨e⟩ : Nonempty (Ω ↪ D) := hle
  let d (ξ : Ω) : Point c × Point c := (e ξ).val
  let x (ξ : Ω) (j : Bool) : Ω := if j then (d ξ).1.index else (d ξ).2.index
  have hinj : Function.Injective x := by
    intro ξ η h
    apply e.injective
    apply Subtype.ext
    apply Prod.ext
    · exact Point.ext (by simpa [x] using congrFun h true)
    · exact Point.ext (by simpa [x] using congrFun h false)
  have hs (ξ : Ω) : ∃ F : Finset Ω, ∀ η, (∀ r ∈ F, ∀ j,
      embed c ⟨x η j⟩ r = embed c ⟨x ξ j⟩ r) → ξ = η := by
    obtain ⟨U,hU,he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hD (d ξ) (e ξ).property
    have hm : d ξ ∈ U ∩ D := he ▸ mem_singleton (d ξ)
    obtain ⟨F,hF⟩ := square_cylinder c hU hm.1
    refine ⟨F, fun η h ↦ ?_⟩
    have hη : d η ∈ U ∩ D := ⟨hF _ (fun r hr ↦ ⟨by simpa [x] using h r hr true,
      by simpa [x] using h r hr false⟩), (e η).property⟩
    rw [he] at hη
    exact e.injective (Subtype.ext (mem_singleton_iff.mp hη).symm)
  choose F hF using hs
  obtain ⟨ξ,η,hne,hmatch⟩ := collide c hc x hinj F
  exact hne (hF ξ η hmatch)

/-- The two-column coloring suffices to refute the catalogue assertion in ZFC. -/
theorem refutes_of_rectangles (hc : Rectangles c) :
    ¬ CardinalInvariantsAndPartitions.TodorcevicConjectureMSquareCountableSpread :=
  refutes_catalogue c (spread_square c hc)

end TopologyByExample.OpenProblems.Solutions.ShaniSquare

end
end _Consolidated_002

-- Source: TbeOp0033.lean
section _Consolidated_003

/-!
# The number of open subsets of an infinite compact Hausdorff space

Shelah's Conclusion 2.13(2) in *Remarks on the numbers of ideals of Boolean
algebra and open sets of a topology* settles de Groot's question. For an
infinite compact Hausdorff space, raising the number of open sets to the
countable power leaves it unchanged.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0033

/-- The number of open sets of an infinite compact Hausdorff space is a fixed
point of countable cardinal exponentiation. -/
theorem proved : CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaCompactT2 := by
  intro X _ _ _ _
  exact ShelahAssembly.countable_power_of_weightSpread X
    (ShelahWeight.weight_power_bound (fun hs hl => ShelahSingular.attained X hs hl))

end TopologyByExample.OpenProblems.Solutions.TbeOp0033

end
end _Consolidated_003

-- Source: ScatteredHeight/Cardinal.lean
section _Consolidated_004

/-!
# Cardinal restrictions on tall scattered spaces

The isolated points form a dense set. In a regular scattered space, the traces of suitably
chosen closed neighbourhoods on this set distinguish all points, by comparing their ranks.
This bounds the height in terms of the number of isolated points alone.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X : Type} [TopologicalSpace X]

/-- The isolated points form a dense set in a scattered space. -/
theorem dense_zero [ScatteredSpace X] : Dense (level X 0) := by
  rw [dense_iff_inter_open]
  intro U hU hn
  obtain ⟨x, hx, V, hV, hVU⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, by simp, ?_⟩
  rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet]
  intro h
  obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp h.1 _ (inter_mem hV (hU.mem_nhds hx))
  exact hne (hVU hy)

/-- Every point of a scattered space belongs to a level. -/
theorem exists_level [ScatteredSpace X] (x : X) : ∃ α, x ∈ level X α := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp := preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have he := ScatteredSpace.eq_empty_of_preperfect _ hp
  exact exists_derivative_exit x α (fun h ↦ he.subset h)

/-- A point of rank α has a neighbourhood meeting the α-th derivative in that point alone. -/
theorem level_isolating {x : X} {α : Ordinal.{0}} (hx : x ∈ level X α) :
    ∃ V ∈ 𝓝 x, V ∩ iteratedDerivedSet (univ : Set X) α ⊆ {x} := by
  have ha : ¬ AccPt x (𝓟 (iteratedDerivedSet (univ : Set X) α)) := by
    intro h
    apply hx.2
    rw [iteratedDerivedSet_succ]
    exact ⟨h, hx.1⟩
  rw [accPt_iff_nhds] at ha
  push Not at ha
  obtain ⟨V, hV, hi⟩ := ha
  exact ⟨V, hV, fun y hy ↦ hi y hy⟩

/-- A regular scattered space has at most as many points as there are subsets of its
isolated points. -/
theorem mk_le_power_isolated [RegularSpace X] [ScatteredSpace X] :
    #X ≤ 2 ^ #(level X 0) := by
  choose r hr using exists_level (X := X)
  have h (x : X) : ∃ V ∈ 𝓝 x, IsClosed V ∧
      V ∩ iteratedDerivedSet (univ : Set X) (r x) ⊆ {x} := by
    obtain ⟨U, hU, hi⟩ := level_isolating (hr x)
    obtain ⟨V, hV, hc, hs⟩ := exists_mem_nhds_isClosed_subset hU
    exact ⟨V, hV, hc, (inter_subset_inter_left _ hs).trans hi⟩
  choose V hv hc hi using h
  let f : X → Set (level X 0) := fun x ↦ Subtype.val ⁻¹' V x
  have hxy {x y : X} (he : f x = f y) (hle : r x ≤ r y) : y = x := by
    have hy : y ∈ closure (V x) := by
      rw [mem_closure_iff_nhds]
      intro U hU
      obtain ⟨z, ⟨hz, hvz⟩, hz₀⟩ :=
        mem_closure_iff_nhds.mp (dense_zero y) _ (inter_mem hU (hv y))
      have hz' : (⟨z, hz₀⟩ : level X 0) ∈ f y := hvz
      exact ⟨z, hz, (show (⟨z, hz₀⟩ : level X 0) ∈ f x from he.symm ▸ hz')⟩
    exact hi x ⟨(hc x).closure_eq.subset hy, iteratedDerivedSet_antitone _ hle (hr y).1⟩
  rw [← Cardinal.mk_set]
  apply Cardinal.mk_le_of_injective (f := f)
  intro x y he
  rcases le_total (r x) (r y) with hle | hle
  · exact (hxy he hle).symm
  · exact hxy he.symm hle

/-- If the α-th derivative is nonempty, the space has at least one point for each
ordinal below α. -/
theorem card_le_mk [ScatteredSpace X] {α : Ordinal.{0}}
    (h : (iteratedDerivedSet (univ : Set X) α).Nonempty) : α.card ≤ #X := by
  let r := (Ordinal.ToType.mk (o := α)).symm
  have hex (i : α.ToType) : (level X (r i).val).Nonempty :=
    level_nonempty _ (h.mono (iteratedDerivedSet_antitone _ (r i).property.le))
  choose x hx using hex
  have hn {i j : α.ToType} (hlt : (r i).val < (r j).val) : x i ≠ x j := by
    intro he
    apply (hx i).2
    rw [he]
    exact iteratedDerivedSet_antitone _ (Order.succ_le_of_lt hlt) (hx j).1
  rw [← Cardinal.mk_toType]
  apply Cardinal.mk_le_of_injective (f := x)
  intro i j he
  rcases lt_trichotomy (r i).val (r j).val with hlt | heq | hgt
  · exact (hn hlt he).elim
  · exact r.injective (Subtype.ext heq)
  · exact (hn hgt he.symm).elim

/-- The zeroth level alone controls the cardinality of all ranks attained. -/
theorem card_le_continuum [ScatteredSpace X] [RegularSpace X] {α : Ordinal.{0}}
    (h : (iteratedDerivedSet (univ : Set X) α).Nonempty) (h₀ : #(level X 0) ≤ ℵ₀) :
    α.card ≤ 𝔠 :=
  (card_le_mk h).trans (mk_le_power_isolated.trans
    ((Cardinal.power_le_power_left (by norm_num : (2 : Cardinal.{0}) ≠ 0) h₀).trans_eq
      Cardinal.two_power_aleph0))

/-- If the continuum is below ℵ₃, every compact scattered Hausdorff space of countable
width has empty ω₃-th derivative. -/
theorem weiss_of_continuum_lt (hc : 𝔠 < Cardinal.aleph (3 : Ordinal.{0})) :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree := by
  intro X t hX ht hs hw
  apply not_nonempty_iff_eq_empty.mp
  intro hn
  have ha := card_le_continuum hn (hw 0)
  rw [Ordinal.card_omega] at ha
  exact hc.not_ge ha

/-- A locally compact witness for TBE-OP-0092 forces the continuum to be at least ℵ₃. -/
theorem aleph_three_le_continuum (h : LcsSpaceCountableWidthHeightOmegaThree) :
    Cardinal.aleph (3 : Ordinal.{0}) ≤ 𝔠 :=
  le_of_not_gt fun hc ↦ weiss_iff.mp (weiss_of_continuum_lt hc) h

end TopologyByExample.OpenProblems.Weiss

end
end _Consolidated_004

-- Source: ScatteredHeight/Cones.lean
section _Consolidated_005

/-!
# Constructing locally compact scattered spaces from sets with ordinal ranks

A cone at x contains x and otherwise only points of lower rank. Deleting finitely
many lower cones gives a neighbourhood basis at x. Two conditions on these sets
ensure that the cones are clopen and that the ranks are the Cantor–Bendixson ranks.
Compactness of the cones follows by induction on rank.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X : Type}

/-- Remove finitely many lower cones from the cone at x to obtain a subset of S. -/
def ContainsBasic (r : X → Ordinal.{0}) (U : X → Set X) (x : X) (S : Set X) : Prop :=
  ∃ F : Set X, F.Finite ∧ (∀ y ∈ F, r y < r x) ∧ U x \ (⋃ y ∈ F, U y) ⊆ S

/-- A family of sets with ordinal ranks. All four conditions are combinatorial. -/
structure IsConeFamily (r : X → Ordinal.{0}) (U : X → Set X) : Prop where
  /-- Each cone contains its centre. -/
  center (x : X) : x ∈ U x
  /-- Every other point of a cone has strictly smaller rank. -/
  lower {x y : X} : y ∈ U x → y ≠ x → r y < r x
  /-- Membership in a given cone is constant near any centre. -/
  decides (x y : X) : ContainsBasic r U x {z | z ∈ U y ↔ x ∈ U y}
  /-- Each lower rank occurs after every finite deletion. -/
  full (x : X) (β : Ordinal.{0}) : β < r x → ∀ F : Set X, F.Finite →
    (∀ y ∈ F, r y < r x) → ∃ z ∈ U x \ (⋃ y ∈ F, U y), r z = β

variable {r : X → Ordinal.{0}} {U : X → Set X}

/-- The topology given by the complements of finite unions of lower cones in each cone. -/
@[instance_reducible] def coneTopology (r : X → Ordinal.{0}) (U : X → Set X) :
    TopologicalSpace X where
  IsOpen S := ∀ x ∈ S, ContainsBasic r U x S
  isOpen_univ x _ := ⟨∅, finite_empty, by simp, subset_univ _⟩
  isOpen_inter _ _ hs ht x hx := by
    obtain ⟨F, hf, hl, hF⟩ := hs x hx.1
    obtain ⟨G, hg, hk, hG⟩ := ht x hx.2
    refine ⟨F ∪ G, hf.union hg, fun y hy ↦ hy.elim (hl y) (hk y), ?_⟩
    rintro z ⟨hz, hzn⟩
    rw [biUnion_union] at hzn
    exact ⟨hF ⟨hz, fun h ↦ hzn (Or.inl h)⟩, hG ⟨hz, fun h ↦ hzn (Or.inr h)⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨S, hs, hxs⟩ := hx
    obtain ⟨F, hf, hl, hF⟩ := h S hs x hxs
    exact ⟨F, hf, hl, hF.trans (subset_sUnion_of_mem hs)⟩

namespace IsConeFamily

variable [TopologicalSpace X] (h : IsConeFamily r U)
    (ht : ∀ S : Set X, IsOpen S ↔ ∀ x ∈ S, ContainsBasic r U x S)

include h ht

private theorem clopen (y : X) : IsClopen (U y) := by
  constructor
  · rw [← isOpen_compl_iff, ht]
    intro x hx
    obtain ⟨F, hf, hl, hF⟩ := h.decides x y
    exact ⟨F, hf, hl, fun _ hz hz' ↦ hx ((hF hz).mp hz')⟩
  · rw [ht]
    intro x hx
    obtain ⟨F, hf, hl, hF⟩ := h.decides x y
    exact ⟨F, hf, hl, fun _ hz ↦ (hF hz).mpr hx⟩

private theorem hausdorff : T2Space X := by
  constructor
  intro x y hne
  by_cases hy : y ∈ U x
  · have hx : x ∉ U y := fun hx ↦ (h.lower hy hne.symm).asymm (h.lower hx hne)
    exact ⟨(U y)ᶜ, U y, (h.clopen ht y).isClosed.isOpen_compl, (h.clopen ht y).isOpen, hx,
      h.center y, disjoint_compl_left⟩
  · exact ⟨U x, (U x)ᶜ, (h.clopen ht x).isOpen, (h.clopen ht x).isClosed.isOpen_compl,
      h.center x, hy, disjoint_compl_right⟩

private theorem scattered : ScatteredSpace X := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hn
  obtain ⟨x, hx, hmin⟩ := (wellFounded_lt.onFun (f := r)).has_min S hn
  refine ⟨x, hx, U x, (h.clopen ht x).isOpen.mem_nhds (h.center x), ?_⟩
  rintro y ⟨hy, hys⟩
  exact by_contra fun hne ↦ hmin y hys (h.lower hy hne)

private theorem compact (x : X) : IsCompact (U x) := by
  classical
  induction x using (wellFounded_lt.onFun (f := r)).induction with
  | h x ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι V ho hV
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hV (h.center x))
    obtain ⟨F, hf, hl, hF⟩ := (ht _).mp (ho i) x hi
    have hc : IsCompact (⋃ y ∈ F, U y) :=
      hf.isCompact_biUnion fun y hy ↦ ih y (hl y hy)
    have hrem : IsCompact (U x \ V i) := by
      apply hc.of_isClosed_subset ((h.clopen ht x).isClosed.sdiff (ho i))
      rintro z ⟨hz, hzn⟩
      exact by_contra fun hn ↦ hzn (hF ⟨hz, hn⟩)
    obtain ⟨t, ht'⟩ := hrem.elim_finite_subcover V ho (sdiff_subset.trans hV)
    refine ⟨insert i t, fun z hz ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    exact or_iff_not_imp_left.mpr fun hn ↦ ht' ⟨hz, hn⟩

/-- The α-th derivative consists precisely of the points at ranks at least α. -/
theorem derivative (α : Ordinal.{0}) (x : X) :
    x ∈ iteratedDerivedSet (univ : Set X) α ↔ α ≤ r x := by
  induction α using Ordinal.limitRecOn generalizing x with
  | zero => simp only [iteratedDerivedSet_zero, mem_univ, zero_le]
  | add_one α ih =>
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet,
      accPt_iff_nhds, ih, Order.add_one_le_iff]
    constructor
    · rintro ⟨ha, _⟩
      obtain ⟨z, ⟨hz, hz'⟩, hne⟩ := ha _ ((h.clopen ht x).isOpen.mem_nhds (h.center x))
      exact ((ih z).mp hz').trans_lt (h.lower hz hne)
    · intro hlt
      refine ⟨?_, hlt.le⟩
      intro V hv
      obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hv
      obtain ⟨F, hf, hl, hF⟩ := (ht _).mp ho x hx
      obtain ⟨z, hz, he⟩ := h.full x α hlt F hf hl
      exact ⟨z, ⟨hs (hF hz), (ih z).mpr he.ge⟩, fun e ↦ hlt.ne (he.symm.trans (congrArg r e))⟩
  | limit α hα ih =>
    rw [iteratedDerivedSet_limit hα, mem_iInter₂]
    constructor
    · intro ha
      by_contra! hlt
      have hlt' := hα.succ_lt hlt
      exact (Order.lt_succ _).not_ge ((ih _ hlt' x).mp (ha _ hlt'))
    · exact fun hle β hb ↦ (ih β hb x).mpr (hb.le.trans hle)

end IsConeFamily

/-- Equipping a family of cones with the indicated topology realizes its ranks
on a locally compact Hausdorff scattered space. -/
theorem IsConeFamily.realize (r : X → Ordinal.{0}) (U : X → Set X) (hs : IsConeFamily r U) :
    ∃ _ : TopologicalSpace X, LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      ∀ α : Ordinal.{0}, ∀ x : X, x ∈ iteratedDerivedSet (univ : Set X) α ↔ α ≤ r x := by
  let _ := coneTopology r U
  have htop : ∀ S : Set X, IsOpen S ↔ ∀ x ∈ S, ContainsBasic r U x S := fun _ ↦ Iff.rfl
  have := hs.hausdorff htop
  have : WeaklyLocallyCompactSpace X :=
    ⟨fun x ↦ ⟨U x, hs.compact htop x, (hs.clopen htop x).isOpen.mem_nhds (hs.center x)⟩⟩
  exact ⟨inferInstance, inferInstance, inferInstance, hs.scattered htop, hs.derivative htop⟩


end TopologyByExample.OpenProblems.Weiss

end
end _Consolidated_005

-- Source: ScatteredHeight/Representation.lean
section _Consolidated_006

/-!
# Recovering the combinatorial data from a locally compact scattered space

A point has a compact clopen neighbourhood meeting its rank and all higher ranks
only at that point. Compactness then gives the finite deletions needed to recover
the neighbourhood filter from these choices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X : Type} [TopologicalSpace X]

/-- Every neighbourhood in a locally compact Hausdorff scattered space contains a compact
open neighbourhood. -/
theorem exists_compact_open [LocallyCompactSpace X] [T2Space X] [ScatteredSpace X]
    {x : X} {S : Set X} (hS : S ∈ 𝓝 x) :
    ∃ V, IsCompact V ∧ IsOpen V ∧ x ∈ V ∧ V ⊆ S := by
  obtain ⟨W, hWS, ho, hx⟩ := mem_nhds_iff.mp hS
  obtain ⟨K, hc, hi, hK⟩ := exists_compact_subset ho hx
  let z : K := ⟨x, interior_subset hi⟩
  let V : Set K := Subtype.val ⁻¹' interior K
  have hv : IsOpen V := isOpen_interior.preimage continuous_subtypeVal
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : ScatteredSpace K :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  obtain ⟨A, ha, hz, hd⟩ :=
    exists_isClopen_separator_of_paracompactSpace_of_t2Space_of_scatteredSpace
      (isClosed_singleton (x := z)) hv.isClosed_compl
      (disjoint_singleton_left.mpr (fun h ↦ h hi))
  refine ⟨Subtype.val '' A, ha.isClosed.isCompact.image continuous_subtypeVal, ?_,
    ⟨z, hz (mem_singleton _), rfl⟩, ?_⟩
  · obtain ⟨B, hb, he⟩ := isOpen_induced_iff.mp ha.isOpen
    have eq : Subtype.val '' A = B ∩ interior K := by
      ext y
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨show w ∈ Subtype.val ⁻¹' B from he.symm.subset hw,
          by_contra fun hn ↦ disjoint_left.mp hd hw hn⟩
      · rintro ⟨hy, hyK⟩
        exact ⟨⟨y, interior_subset hyK⟩, he.subset hy, rfl⟩
    rw [eq]
    exact hb.inter isOpen_interior
  · rintro _ ⟨y, _, rfl⟩
    exact hWS (hK y.property)

/-- Every open set meeting the β-th derivative contains a point of rank exactly β. -/
theorem open_meets_level [ScatteredSpace X] {β : Ordinal.{0}} {V : Set X}
    (ho : IsOpen V) (hn : (V ∩ iteratedDerivedSet univ β).Nonempty) :
    (V ∩ level X β).Nonempty := by
  obtain ⟨z, ⟨hz, hzd⟩, S, hs, h⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨z, hz, hzd, ?_⟩
  rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet]
  intro he
  obtain ⟨w, ⟨⟨hw, hwv⟩, hwd⟩, hne⟩ :=
    accPt_iff_nhds.mp he.1 _ (inter_mem hs (ho.mem_nhds hz))
  exact hne (h ⟨hw, hwv, hwd⟩)

/-- A choice of ranks recovers the entire derivative sequence. -/
theorem derivative_eq {r : X → Ordinal.{0}} (hr : ∀ x, x ∈ level X (r x))
    (β : Ordinal.{0}) (x : X) :
    x ∈ iteratedDerivedSet (univ : Set X) β ↔ β ≤ r x := by
  constructor
  · exact fun hx ↦ le_of_not_gt fun h ↦
      (hr x).2 (iteratedDerivedSet_antitone _ (Order.succ_le_of_lt h) hx)
  · exact fun h ↦ iteratedDerivedSet_antitone _ h (hr x).1

/-- The rank fibres are the differences between consecutive derivatives. -/
theorem level_eq {r : X → Ordinal.{0}}
    (hr : ∀ β, ∀ x : X, x ∈ iteratedDerivedSet (univ : Set X) β ↔ β ≤ r x)
    (β : Ordinal.{0}) : level X β = {x | r x = β} := by
  ext x
  simp only [level, Set.mem_sdiff, hr, Order.add_one_le_iff, not_lt, mem_ofPred_eq]
  exact ⟨fun h ↦ h.2.antisymm h.1, fun h ↦ ⟨h.ge, h.le⟩⟩

/-- Compactness of an isolating cone makes every neighbourhood of its centre
contain the complement in the cone of finitely many lower cones. -/
private theorem finite_deletion {r : X → Ordinal.{0}} {U : X → Set X}
    (hc : ∀ x, IsCompact (U x)) (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x)
    (hl : ∀ x y, y ∈ U x → y ≠ x → r y < r x)
    {x : X} {S : Set X} (hS : IsOpen S) (hx : x ∈ S) : ContainsBasic r U x S := by
  have hsub : U x \ S ⊆ ⋃ y ∈ {y | r y < r x}, U y := by
    rintro y ⟨hy, hn⟩
    exact mem_iUnion₂.mpr ⟨y, hl x y hy (fun he ↦ hn (he.symm ▸ hx)), hu y⟩
  obtain ⟨F, hf, hfin, hF⟩ :=
    ((hc x).diff hS).elim_finite_subcover_image (fun y _ ↦ ho y) hsub
  exact ⟨F, hfin, fun _ hy ↦ hf hy, fun _ hz ↦ by_contra fun hn ↦ hz.2 (hF ⟨hz.1, hn⟩)⟩

/-- Every locally compact Hausdorff scattered space admits a cone family on its
underlying set with its actual Cantor–Bendixson ranks. -/
theorem exists_cones [LocallyCompactSpace X] [T2Space X] [ScatteredSpace X]
    {r : X → Ordinal.{0}} (hr : ∀ x, x ∈ level X (r x)) :
    ∃ U : X → Set X, IsConeFamily r U := by
  have hex (x : X) : ∃ V, IsCompact V ∧ IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, y ≠ x → r y < r x := by
    obtain ⟨S, hs, hi⟩ := level_isolating (hr x)
    obtain ⟨V, hc, ho, hx, hsub⟩ := exists_compact_open hs
    exact ⟨V, hc, ho, hx, fun y hy hne ↦ lt_of_not_ge fun h ↦
      hne (hi ⟨hsub hy, (derivative_eq hr (r x) y).mpr h⟩)⟩
  choose U hc ho hu hl using hex
  refine ⟨U, hu, fun {x y} ↦ hl x y, ?_, ?_⟩
  · intro x y
    apply finite_deletion hc ho hu hl _ Iff.rfl
    by_cases hxy : x ∈ U y
    · simpa only [hxy, iff_true] using! ho y
    · simpa only [hxy, iff_false] using! (hc y).isClosed.isOpen_compl
  · intro x β hb F hf hF
    have hop := (ho x).sdiff (hf.isClosed_biUnion (fun y _ ↦ (hc y).isClosed))
    have hx : x ∈ U x \ ⋃ y ∈ F, U y := by
      refine ⟨hu x, ?_⟩
      intro h
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
      have hlt := hF y hy
      exact hlt.asymm (hl y x hxy (fun he ↦ hlt.ne (congrArg r he.symm)))
    obtain ⟨z, hz, hzl⟩ := open_meets_level hop ⟨x, hx, (derivative_eq hr β x).mpr hb.le⟩
    exact ⟨z, hz, (level_eq (derivative_eq hr) β).subset hzl⟩

/-- The existence assertion underlying TBE-OP-0092 is equivalent to combinatorial
data with countable fibres, all ranks below ω₃, and no higher ranks. -/
theorem lcs_iff_cones :
    LcsSpaceCountableWidthHeightOmegaThree ↔
      ∃ (X : Type) (r : X → Ordinal.{0}) (U : X → Set X),
        range r = Iio (Ordinal.omega 3) ∧
        (∀ β, #{x | r x = β} ≤ ℵ₀) ∧ IsConeFamily r U := by
  constructor
  · rintro ⟨X, t, hc, ht, hs, hw, he, hn⟩
    choose r hr using exists_level (X := X)
    obtain ⟨U, hU⟩ := exists_cones hr
    refine ⟨X, r, U, ?_, ?_, hU⟩
    · ext β
      constructor
      · rintro ⟨x, rfl⟩
        exact lt_of_not_ge fun h ↦
          he.subset ((derivative_eq hr _ x).mpr h)
      · intro hb
        obtain ⟨x, hx⟩ := level_nonempty β (hn β hb)
        exact ⟨x, (level_eq (derivative_eq hr) β).subset hx⟩
    · intro β
      rw [← level_eq (derivative_eq hr) β]
      exact hw β
  · rintro ⟨X, r, U, he, hw, hU⟩
    obtain ⟨t, hc, ht, hs, hd⟩ := IsConeFamily.realize r U hU
    refine ⟨X, t, hc, ht, hs, ?_, ?_, ?_⟩
    · intro β
      change #(level X β) ≤ ℵ₀
      rw [level_eq hd]
      exact hw β
    · apply eq_empty_of_forall_notMem
      intro x hx
      have hlt : r x < Ordinal.omega 3 := he.subset (mem_range_self x)
      exact hlt.not_ge ((hd _ _).mp hx)
    · intro β hb
      obtain ⟨x, hx⟩ := he.symm.subset hb
      exact ⟨x, (hd β x).mpr hx.ge⟩

end TopologyByExample.OpenProblems.Weiss

end
end _Consolidated_006

-- Source: TbeOp4715.lean
section _Consolidated_007

/-!
# Compact spaces of singular `π`-weight have dense subspaces of full density

Problem TBE-OP-4715 asks whether a compact Hausdorff space `X` of uncountable singular `π`-weight
`κ` must have a dense subspace of density `κ` (Juhász, *Cardinal functions in topology — ten years
later*, the question after the corollary to 3.14; for regular `κ` this was known). It must:
Juhász and Shelah, *`π(X) = δ(X)` for compact `X`*, Topology Appl. 32 (1989), proved that every
compact Hausdorff space has a dense subspace whose density equals its `π`-weight.

The proof has three parts, in the files of `TopologyByExample.OpenProblems.Solutions.TbeOp4715`.
* `Compression`: for every infinite `ν < κ` the compression lemma gives a regular `λ` with
  `ν < λ < κ` (strictly, as `κ` is singular) and a `λ`-sequence of nonempty open sets whose index
  set is not small.
* Here: by well-founded recursion along `cf κ` we choose such `λ i`, each above all earlier ones,
  above `cf κ`, and above the `i`-th term of a cofinal sequence in `κ`.
* `DenseWitness`: the points `x` for which each set `{α | x ∈ p i α}` is small form a dense set `Y`
  no subset of which of size less than any `λ i` is dense; as the `λ i` are cofinal in `κ`,
  `Y` has density `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal TopologyByExample.OpenProblems

/-- **TBE-OP-4715** holds: a compact Hausdorff space of uncountable singular `π`-weight has a
dense subspace whose density equals its `π`-weight (Juhász–Shelah). -/
theorem proved : CardinalInvariantsAndPartitions.JuhaszDenseSubspaceSingularPiWeight := by
  intro X _ _ _ hκ hsing
  set κ := topPiWeight X with hκdef
  obtain ⟨P, hP, hPc⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
  have hκ0 : ℵ₀ ≤ κ := hκ.le
  have hnotreg : ¬ κ.IsRegular := fun h ↦ hsing.ne h.cof_ord
  -- non-small sequences at regular cardinals cofinally below `κ`
  have hstep : ∀ ν : {ν : Cardinal.{0} // ℵ₀ ≤ ν ∧ ν < κ}, ∃ l : Cardinal.{0}, l.IsRegular ∧
      ν.val < l ∧ l < κ ∧ ∃ p : l.ord.ToType → Set X,
        (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall l p Set.univ := by
    rintro ⟨ν, hν, hνκ⟩
    obtain ⟨l, hl, hνl, hlP, p, hp, hprop⟩ :=
      exists_not_isSmall_of_lt hν hP fun Q hQ ↦ hνκ.trans_le (topPiWeight_le_mk hQ)
    refine ⟨l, hl, hνl, (hlP.trans hPc.le).lt_of_ne ?_, p, hp, hprop⟩
    rintro rfl
    exact hnotreg hl
  choose G hGreg hGν hGκ hGp using hstep
  -- a cofinal map from `cf κ` into `κ`
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at hscard
  obtain ⟨e⟩ : Nonempty (κ.ord.cof.ord.ToType ≃ s) := Cardinal.eq.1 (by simp [hscard])
  let c : κ.ord.cof.ord.ToType → κ.ord.ToType := fun i ↦ (e i).val
  have hc : ∀ a, ∃ i, a ≤ c i := fun a ↦
    let ⟨b, hb, hab⟩ := hs a
    ⟨e.symm ⟨b, hb⟩, by simpa [c] using hab⟩
  -- the recursion choosing `λ i`
  let ν : ∀ i : κ.ord.cof.ord.ToType, (∀ j < i, Cardinal.{0}) → Cardinal.{0} := fun i f ↦
    max (max κ.ord.cof ℵ₀) (max #(Iio (c i)) (⨆ j : Iio i, f j.val j.property))
  let Φ : ∀ i : κ.ord.cof.ord.ToType, (∀ j < i, Cardinal.{0}) → Cardinal.{0} := fun i f ↦
    if h : ℵ₀ ≤ ν i f ∧ ν i f < κ then G ⟨ν i f, h⟩ else 0
  let lam : κ.ord.cof.ord.ToType → Cardinal.{0} := WellFoundedLT.fix Φ
  have hlam_eq : ∀ i, lam i = Φ i fun j _ ↦ lam j := WellFoundedLT.fix_eq Φ
  have hlamκ : ∀ i, lam i < κ := by
    intro i
    rw [hlam_eq]
    simp only [Φ]
    split_ifs
    · exact hGκ _
    · exact aleph0_pos.trans_le hκ0
  have hIio : ∀ i, #(Iio i) < κ.ord.cof := fun i ↦ by
    simpa using mk_Iio_lt (α := κ.ord.cof.ord.ToType) i (by rw [mk_ord_toType, Ordinal.type_toType])
  have hνi : ∀ i, ℵ₀ ≤ ν i (fun j _ ↦ lam j) ∧ ν i (fun j _ ↦ lam j) < κ := by
    intro i
    refine ⟨le_max_of_le_left (le_max_right _ _), max_lt (max_lt hsing hκ) (max_lt ?_ ?_)⟩
    · simpa using mk_Iio_lt (α := κ.ord.ToType) (c i) (by rw [mk_ord_toType, Ordinal.type_toType])
    · exact iSup_lt_of_lt_cof_ord (hIio i) fun j ↦ hlamκ j.val
  have hlam : ∀ i, lam i = G ⟨ν i (fun j _ ↦ lam j), hνi i⟩ := fun i ↦ by
    rw [hlam_eq]
    exact dite_eq_left (hνi i)
  have hlreg : ∀ i, (lam i).IsRegular := fun i ↦ hlam i ▸ hGreg _
  have hνlam : ∀ i, ν i (fun j _ ↦ lam j) < lam i := fun i ↦ hlam i ▸ hGν _
  have hunc : ∀ i, ℵ₀ < lam i := fun i ↦ (hνi i).1.trans_lt (hνlam i)
  have hp' : ∀ i, ∃ p : (lam i).ord.ToType → Set X,
      (∀ α, p α ∈ openNonempty X) ∧ ¬ IsSmall (lam i) p Set.univ := fun i ↦ by
    rw [hlam i]
    exact hGp _
  choose p hp hprop using hp'
  have hsum : ∀ i, #{x : Σ j, (lam j).ord.ToType // x.fst < i} < lam i := by
    intro i
    have hsub : {x : Σ j, (lam j).ord.ToType | x.fst < i} ⊆
        ⋃ j ∈ Iio i, range (Sigma.mk (β := fun j ↦ (lam j).ord.ToType) j) := by
      rintro ⟨j, α⟩ hj
      exact mem_biUnion hj (mem_range_self α)
    have hsup : (⨆ j : Iio i, #(range (Sigma.mk (β := fun j ↦ (lam j).ord.ToType) j.val))) ≤
        ν i (fun j _ ↦ lam j) := by
      refine ciSup_le' fun j ↦ mk_range_le.trans ?_
      rw [mk_ord_toType]
      exact (le_ciSup bddAbove_of_small j).trans (le_max_of_le_right (le_max_right _ _))
    refine (mk_le_mk_of_subset hsub).trans_lt ((mk_biUnion_le _ _).trans_lt ?_)
    refine mul_lt_of_lt (hlreg i).aleph0_le ?_ (hsup.trans_lt (hνlam i))
    exact ((hIio i).le.trans (le_max_of_le_left (le_max_left _ _))).trans_lt (hνlam i)
  -- the `λ i` are cofinal in `κ`
  have hcof : ∀ Z : Set X, #Z < κ → ∃ i, #Z < lam i := by
    intro Z hZ
    by_contra h
    push Not at h
    have hIic : ∀ i, #(Iic (c i)) ≤ #Z + 1 := fun i ↦ by
      refine (mk_Iic_le_succ _).trans (add_le_add ?_ le_rfl)
      exact ((le_max_of_le_right (le_max_left _ _)).trans_lt (hνlam i)).le.trans (h i)
    have hcov : (Set.univ : Set κ.ord.ToType) ⊆ ⋃ i, Iic (c i) := fun a _ ↦
      let ⟨i, hi⟩ := hc a
      mem_iUnion.2 ⟨i, hi⟩
    have : κ ≤ κ.ord.cof * (#Z + 1) := by
      calc κ = #(Set.univ : Set κ.ord.ToType) := by simp only [mk_univ, mk_toType, card_ord]
        _ ≤ #(⋃ i, Iic (c i)) := mk_le_mk_of_subset hcov
        _ ≤ #κ.ord.cof.ord.ToType * ⨆ i, #(Iic (c i)) := mk_iUnion_le _
        _ ≤ κ.ord.cof * (#Z + 1) := by
          rw [mk_ord_toType]
          exact mul_le_mul' le_rfl (ciSup_le' hIic)
    exact this.not_gt (mul_lt_of_lt hκ0 hsing (add_lt_of_lt hκ0 hZ (one_lt_aleph0.trans_le hκ0)))
  obtain ⟨Y, hYd, hY⟩ := exists_dense_forall_not_dense lam hunc hlreg p hp hprop hsum
  refine ⟨Y, hYd, le_antisymm (topDensity_le_topPiWeight hYd) ?_⟩
  by_contra hlt
  push Not at hlt
  obtain ⟨D, hD, hDc⟩ := exists_dense_mk_eq_topDensity Y
  obtain ⟨i, hi⟩ := hcof (Subtype.val '' D) (mk_image_le.trans_lt (hDc ▸ hlt))
  exact hY _ image_val_subset i hi (Dense.dense_image_subtypeVal hYd hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end
end _Consolidated_007

-- Source: ScatteredHeight/Index.lean
section _Consolidated_008

/-!
# A fixed index set for the countable-width height problem

Every level below a limit height must be infinite. Numbering each level by the
natural numbers reduces both questions to the existence of one binary relation
on the fixed set of pairs (ordinal below ω₃, natural number).

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X Y : Type} {r : X → Ordinal.{0}} {U : X → Set X}

/-- Removing the cones of all points at a lower rank would contradict fullness
if that rank were finite. -/
theorem IsConeFamily.infinite_level (h : IsConeFamily r U) {x : X} {β : Ordinal.{0}}
    (hlt : β < r x) : {y | r y = β}.Infinite := by
  intro hf
  obtain ⟨z, hz, he⟩ := h.full x β hlt _ hf fun y hy ↦ (show r y = β from hy).trans_lt hlt
  exact hz.2 (mem_iUnion₂.mpr ⟨z, he, h.center z⟩)

/-- Reindex a cone family along a bijection. -/
theorem IsConeFamily.reindex (h : IsConeFamily r U) (e : Y ≃ X) :
    IsConeFamily (r ∘ e) (fun y ↦ e ⁻¹' U (e y)) := by
  refine ⟨fun y ↦ h.center (e y), fun {_ _} hmem hne ↦
    h.lower hmem (fun he ↦ hne (e.injective he)), ?_, ?_⟩
  · intro x y
    obtain ⟨F, hf, hl, hs⟩ := h.decides (e x) (e y)
    refine ⟨e ⁻¹' F, hf.preimage e.injective.injOn, fun z hz ↦ hl (e z) hz, ?_⟩
    rintro z ⟨hz, hn⟩
    apply hs (a := e z)
    refine ⟨hz, ?_⟩
    intro hw
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.mp hw
    obtain ⟨v, rfl⟩ := e.surjective w
    exact hn (mem_iUnion₂.mpr ⟨v, hw, hzw⟩)
  · intro x β hβ F hf hl
    have hle : ∀ z ∈ e '' F, r z < r (e x) := by
      rintro _ ⟨v, hv, rfl⟩
      exact hl v hv
    obtain ⟨z, hz, he⟩ := h.full (e x) β hβ _ (hf.image e) hle
    obtain ⟨v, rfl⟩ := e.surjective z
    refine ⟨v, ⟨hz.1, ?_⟩, he⟩
    intro hn
    obtain ⟨w, hw, hvw⟩ := mem_iUnion₂.mp hn
    exact hz.2 (mem_iUnion₂.mpr ⟨e w, mem_image_of_mem e hw, hvw⟩)

/-- A fixed copy of ω₃ × ω in the same universe as the two catalogue statements. -/
abbrev Index := (Ordinal.omega (3 : Ordinal.{0})).ToType × ℕ

/-- The first coordinate as an ordinal. -/
noncomputable def indexRank (i : Index) : Ordinal.{0} := (Ordinal.ToType.mk.symm i.1).val

private theorem indexRank_injective {i j : (Ordinal.omega (3 : Ordinal.{0})).ToType}
    {n m : ℕ} (h : indexRank (i, n) = indexRank (j, m)) : i = j :=
  Ordinal.ToType.mk.symm.injective (Subtype.ext h)

private theorem indexRank_range : range indexRank = Iio (Ordinal.omega 3) := by
  ext β
  constructor
  · rintro ⟨i, rfl⟩
    exact (Ordinal.ToType.mk.symm i.1).property
  · intro hb
    refine ⟨(Ordinal.ToType.mk ⟨β, hb⟩, 0), ?_⟩
    simp only [indexRank, OrderIso.symm_apply_apply]

private theorem indexRank_countable (β : Ordinal.{0}) :
    #{i | indexRank i = β} ≤ ℵ₀ := by
  rw [← Cardinal.mk_nat]
  apply Cardinal.mk_le_of_injective (f := fun i : {i | indexRank i = β} ↦ i.val.2)
  rintro ⟨⟨i, n⟩, hi⟩ ⟨⟨j, m⟩, hj⟩ he
  exact Subtype.ext (Prod.ext (indexRank_injective (hi.trans hj.symm)) he)

private theorem exists_enumeration (h : IsConeFamily r U) (he : range r = Iio (Ordinal.omega 3))
    (hw : ∀ β, #{x | r x = β} ≤ ℵ₀) : ∃ e : Index ≃ X, r ∘ e = indexRank := by
  let I := (Ordinal.omega (3 : Ordinal.{0})).ToType
  let ρ (i : I) := indexRank (i, 0)
  have hden (i : I) : Nonempty (ℕ ≃ {x | r x = ρ i}) := by
    have hi : ρ i < Ordinal.omega 3 := (Ordinal.ToType.mk.symm i).property
    obtain ⟨x, hx⟩ := he.symm.subset ((Cardinal.isSuccLimit_omega _).succ_lt hi)
    have hinf := h.infinite_level ((Order.lt_succ (ρ i)).trans_eq hx.symm)
    have : Infinite {x | r x = ρ i} := infinite_coe_iff.mpr hinf
    rw [← Cardinal.eq, Cardinal.mk_nat]
    exact (Cardinal.aleph0_le_mk _).antisymm (hw _)
  let f (i : I) := Classical.choice (hden i)
  let g : Index → X := fun i ↦ (f i.1 i.2).val
  have hg (i : Index) : r (g i) = indexRank i := (f i.1 i.2).property
  have hbij : Function.Bijective g := by
    constructor
    · rintro ⟨i, n⟩ ⟨j, m⟩ hnm
      have hij := indexRank_injective (((hg (i, n)).symm.trans
        (congrArg r hnm)).trans (hg (j, m)))
      subst j
      exact Prod.ext rfl ((f i).injective (Subtype.ext hnm))
    · intro x
      obtain ⟨i, hi⟩ := indexRank_range.symm.subset (he.subset (mem_range_self x))
      obtain ⟨n, hn⟩ := (f i.1).surjective ⟨x, hi.symm⟩
      exact ⟨(i.1, n), congrArg Subtype.val hn⟩
  exact ⟨Equiv.ofBijective g hbij, funext hg⟩

/-- TBE-OP-0092 as an incidence question with fixed levels and underlying set. -/
theorem lcs_iff_indexed_cones :
    LcsSpaceCountableWidthHeightOmegaThree ↔
      ∃ U : Index → Set Index, IsConeFamily indexRank U := by
  rw [lcs_iff_cones]
  constructor
  · rintro ⟨X, r, U, hr, hw, h⟩
    obtain ⟨e, he⟩ := exists_enumeration h hr hw
    exact ⟨_, he ▸ h.reindex e⟩
  · rintro ⟨U, h⟩
    exact ⟨Index, indexRank, U, indexRank_range, indexRank_countable, h⟩

/-- TBE-OP-0060 as nonexistence of a cone family on ω₃ × ω. -/
theorem weiss_iff_no_indexed_cones :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree ↔
      ¬ ∃ U : Index → Set Index, IsConeFamily indexRank U :=
  weiss_iff.trans (not_congr lcs_iff_indexed_cones)

end TopologyByExample.OpenProblems.Weiss

end
end _Consolidated_008

-- Source: TbeOp0018.lean
section _Consolidated_009

/-!
# A counterexample to the countable-spread square conjecture

Assaf Shani's *On Moore's partition* (2016), Theorems 13–14 and Corollary 15, gives a two-column
coloring of the first uncountable ordinal. Shani records an earlier announcement by Yinhe Peng
and Liuzhen Wu. We mark the diagonal of each color profile and prove directly that the resulting
regular nonseparable T₁ space has a square of countable spread.
Thus the implication in the catalogue fails in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0018

open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-- Countable spread of the square of a regular T₁ space does not imply hereditary separability. -/
theorem disproved : ¬ TodorcevicConjectureMSquareCountableSpread := by
  obtain ⟨c, hc⟩ : ∃ c, ShaniSquare.Rectangles c := ShaniAnalytic.exists_rectangles
  exact ShaniSquare.refutes_of_rectangles c hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0018

end
end _Consolidated_009
