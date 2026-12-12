/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import Mathlib.Topology.Compactification.OnePoint.Basic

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
  | zero => simp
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
