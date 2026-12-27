/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedSpaces
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.OrderExtra

/-!
# Spaces with coherent partitions of the initial levels

Consider a locally compact space whose points have levels in `ω₁`, equal to the Cantor–Bendixson
rank, such that the set of points of level less than `α` is countable and partitioned into compact
open sets `K α n`. Suppose that these partitions are coherent: for `β < α` all but finitely many
sets `K β n` lie inside sets `K α m`. If each closed noncompact set contains a whole level, then the
space is countably compact, it is not compact and not orderable, and it is homeomorphic to each of
its closed noncompact subspaces. The homeomorphism is glued from homeomorphisms of the compact
sets `K γ n` with their intersections with the closed set, and is the identity on the levels from
`γ` on.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.CoherentLevels

open RankedSpaces PearlTopologyProceedings1

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- Levels and coherent partitions of the initial levels into compact open sets. -/
structure Levels {X : Type} [TopologicalSpace X] (l : X → Ω₁) (K : Ω₁ → ℕ → Set X) : Prop where
  t2 : T2Space X
  base : CompactOpenBase X
  ranked : Ranked l
  countable : ∀ α, {x | l x < α}.Countable
  nonempty : ∀ α, ∃ x, l x = α
  isCompact : ∀ α n, IsCompact (K α n)
  isOpen : ∀ α n, IsOpen (K α n)
  disjoint : ∀ α, Pairwise (Function.onFun Disjoint (K α))
  iUnion : ∀ α, ⋃ n, K α n = {x | l x < α}
  coherent : ∀ α, ∀ β < α, {n | ¬ ∃ m, K β n ⊆ K α m}.Finite
  large : ∀ σ, ∃ γ, ∀ n, ∃ x ∈ K γ n, σ ≤ l x
  nhds : ∀ x, ∀ V ∈ 𝓝 x, ∃ B : Set ℕ, insert x (⋃ n ∈ B, K (l x) n) ∈ 𝓝 x ∧
    insert x (⋃ n ∈ B, K (l x) n) ⊆ V
  guess : ∀ F, IsClosed F → ¬ IsCompact F → ∃ α, {x | l x = α} ⊆ F

/-- A nonempty compact set has a largest rank, and finitely many points of this rank. -/
theorem exists_top {S Λ : Type} [TopologicalSpace S] [LinearOrder Λ] {r : S → Λ}
    (hr : ∀ x, ∃ V ∈ 𝓝 x, ∀ y ∈ V, y ≠ x → r y < r x) {P : Set S}
    (hP : IsCompact P) (hne : P.Nonempty) :
    ∃ x ∈ P, (∀ y ∈ P, r y ≤ r x) ∧ {y ∈ P | r y = r x}.Finite := by
  choose V hV hVr using hr
  obtain ⟨T, hT, hPT⟩ := hP.elim_nhds_subcover V fun x _ ↦ hV x
  have hTne : T.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨t, ht, -⟩ := mem_iUnion₂.1 (hPT hx)
    exact ⟨t, ht⟩
  obtain ⟨x, hx, hmax⟩ := T.exists_max_image r hTne
  refine ⟨x, hT x hx, fun y hy ↦ ?_, T.finite_toSet.subset fun y hy ↦ ?_⟩
  · obtain ⟨t, ht, hy⟩ := mem_iUnion₂.1 (hPT hy)
    rcases eq_or_ne y t with rfl | h
    · exact hmax y ht
    · exact (hVr t y hy h).le.trans (hmax t ht)
  · obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.1 (hPT hy.1)
    rcases eq_or_ne y t with rfl | h
    · exact ht
    · exact absurd hy.2 ((hVr t y hyt h).trans_le (hmax t ht)).ne

theorem exists_gt_of_countable {s : Set Ω₁} (hs : s.Countable) : ∃ μ, ∀ x ∈ s, x < μ := by
  obtain ⟨u, hu⟩ := OrdinalCombinatorics.exists_bound_of_countable hs
  exact ⟨u, fun x hx ↦ hu hx⟩

/-- Closure points of a function form an unbounded set. -/
theorem exists_closed_gt (Λ : Ω₁ → Ω₁) (α : Ω₁) : ∃ μ, α < μ ∧ ∀ ν < μ, Λ ν < μ := by
  have h (μ : Ω₁) : ∃ μ', μ < μ' ∧ ∀ ν ≤ μ, Λ ν < μ' := by
    obtain ⟨u, hu⟩ := exists_gt_of_countable
      (((to_countable (Iio μ)).insert μ).image Λ)
    obtain ⟨v, hv⟩ := exists_gt (max u μ)
    exact ⟨v, (le_max_right _ _).trans_lt hv, fun ν hν ↦
      (hu _ (mem_image_of_mem _ (hν.eq_or_lt.imp id id))).trans ((le_max_left _ _).trans_lt hv)⟩
  choose s hs hsΛ using h
  let a : ℕ → Ω₁ := fun n ↦ s^[n] α
  have ha (n) : a (n + 1) = s (a n) := Function.iterate_succ_apply' s n α
  obtain ⟨u, hu⟩ := exists_gt_of_countable (countable_range a)
  have hne : {μ | ∀ n, a n < μ}.Nonempty := ⟨u, fun n ↦ hu _ (mem_range_self n)⟩
  let μ := (wellFounded_lt (α := Ω₁)).min _ hne
  have hμ : ∀ n, a n < μ := (wellFounded_lt (α := Ω₁)).min_mem _ hne
  refine ⟨μ, hμ 0, fun ν hν ↦ ?_⟩
  have h1 : ¬ ∀ n, a n < ν := fun h ↦ (wellFounded_lt (α := Ω₁)).not_lt_min _ h hν
  push Not at h1
  obtain ⟨n, hn⟩ := h1
  exact (hsΛ (a n) ν hn).trans (ha n ▸ hμ (n + 1))

section

variable {X : Type} [TopologicalSpace X] {l : X → Ω₁} {K : Ω₁ → ℕ → Set X}

theorem Levels.isOpen_lt (h : Levels l K) (α : Ω₁) : IsOpen {x | l x < α} :=
  h.iUnion α ▸ isOpen_iUnion (h.isOpen α)

theorem Levels.countableCompacts (h : Levels l K) : CountableCompacts X := by
  intro P hP
  rcases P.eq_empty_or_nonempty with rfl | hne
  · exact countable_empty
  obtain ⟨x, -, hx, -⟩ := exists_top h.ranked.exists_nhds hP hne
  obtain ⟨μ, hμ⟩ := exists_gt (l x)
  exact (h.countable μ).mono fun y hy ↦ (hx y hy).trans_lt hμ

theorem Levels.not_compactSpace (h : Levels l K) : ¬ CompactSpace X := by
  intro _
  obtain ⟨x₀, -⟩ := h.nonempty (Classical.arbitrary _)
  obtain ⟨x, -, hx, -⟩ := exists_top h.ranked.exists_nhds isCompact_univ ⟨x₀, mem_univ _⟩
  obtain ⟨μ, hμ⟩ := exists_gt (l x)
  obtain ⟨y, hy⟩ := h.nonempty μ
  exact ((hx y (mem_univ _)).trans_lt hμ).ne hy

theorem Levels.subset_of_le (h : Levels l K) {F : Set X} (hF : IsClosed F) {α β : Ω₁}
    (hα : {x | l x = α} ⊆ F) (hβ : α ≤ β) : {x | l x = β} ⊆ F := by
  rintro x rfl
  rcases hβ.eq_or_lt with rfl | hβ
  · exact hα rfl
  by_contra hx
  obtain ⟨y, hy, hyα⟩ := h.ranked.exists_mem x _ (hF.isOpen_compl.mem_nhds hx) α hβ
  exact hy (hα hyα)

theorem Levels.countablyCompactSpace (h : Levels l K) : CountablyCompactSpace X := by
  have := h.t2
  refine ⟨isCountablyCompact_iff_infinite_subset_has_accPt.2 fun B _ hB ↦ ?_⟩
  by_contra! hacc
  replace hacc : ∀ a, ¬ AccPt a (𝓟 B) := fun a ↦ hacc a (mem_univ a)
  have hcl : IsClosed B := isClosed_iff_clusterPt.2 fun a ha ↦ by
    by_contra haB
    refine hacc a (accPt_iff_clusterPt.2 ?_)
    have h1 : B ⊆ {a}ᶜ := fun x hx (h : x = a) ↦ haB (h ▸ hx)
    rwa [inf_principal, inter_eq_right.2 h1]
  have hnc : ¬ IsCompact B := fun hc ↦ by
    obtain ⟨a, -, ha⟩ := hB.exists_accPt_of_subset_isCompact hc Subset.rfl
    exact hacc a ha
  obtain ⟨α, hα⟩ := h.guess B hcl hnc
  obtain ⟨β, hβ⟩ := exists_gt α
  obtain ⟨x, hx⟩ := h.nonempty β
  refine hacc x (accPt_iff_nhds.2 fun U hU ↦ ?_)
  obtain ⟨y, hyU, hy⟩ := h.ranked.exists_mem x U hU α (hx ▸ hβ)
  exact ⟨y, ⟨hyU, hα hy⟩, fun hyx ↦ hβ.ne (by rw [← hy, hyx, hx])⟩

theorem Levels.not_isLots (h : Levels l K) : ¬ IsLots X := by
  intro hlots
  have hGO := generalizedOrdered_of_orderable hlots
  have : TopologicalSpace.SeparableSpace X := by
    obtain ⟨x₀, -⟩ := h.nonempty (Classical.arbitrary _)
    obtain ⟨m, hm⟩ : ∃ m : Ω₁, ∀ β, m ≤ β :=
      ⟨(wellFounded_lt (α := Ω₁)).min univ ⟨l x₀, mem_univ _⟩, fun β ↦
        not_lt.1 ((wellFounded_lt (α := Ω₁)).not_lt_min _ (mem_univ β))⟩
    obtain ⟨μ, hμ⟩ := exists_gt m
    refine ⟨{x | l x = m}, (h.countable μ).mono fun x hx ↦ ?_, fun x ↦ ?_⟩
    · exact (mem_ofPred.1 hx).trans_lt hμ
    · refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
      rcases (hm (l x)).eq_or_lt with hx | hx
      · exact ⟨x, mem_of_mem_nhds hU, hx.symm⟩
      · obtain ⟨y, hy, hym⟩ := h.ranked.exists_mem x U hU m hx
        exact ⟨y, hy, hym⟩
  have := GeneralizedOrderedSpace.hereditarilyLindelof (X := X) fun S hS hd ↦
    hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2
  have := h.countablyCompactSpace
  exact h.not_compactSpace LindelofSpace.compactSpace

/-- Every point of level at least `γ` has small neighbourhoods which split no set `K γ n`. -/
theorem Levels.exists_saturated (h : Levels l K) {γ : Ω₁} {x : X} (hx : γ ≤ l x) {V : Set X}
    (hV : V ∈ 𝓝 x) : ∃ V' ∈ 𝓝 x, V' ⊆ V ∧ ∀ n, K γ n ⊆ V' ∨ Disjoint (K γ n) V' := by
  have := h.t2
  obtain ⟨B, hB, hBV⟩ := h.nhds x V hV
  have hZ : {n | ¬ ∃ m, K γ n ⊆ K (l x) m}.Finite := by
    rcases hx.eq_or_lt with hx | hx
    · refine finite_empty.subset fun n hn ↦ hn ⟨n, ?_⟩
      rw [← hx]
    · exact h.coherent _ _ hx
  have hxK (n) : x ∉ K γ n := fun hn ↦ by
    have : x ∈ {y | l y < γ} := h.iUnion γ ▸ mem_iUnion.2 ⟨n, hn⟩
    exact hx.not_gt this
  have hW : IsOpen (⋂ n ∈ hZ.toFinset, (K γ n)ᶜ) :=
    isOpen_biInter_finset fun n _ ↦ (h.isCompact γ n).isClosed.isOpen_compl
  refine ⟨_, inter_mem hB (hW.mem_nhds (mem_iInter₂.2 fun n _ ↦ hxK n)),
    inter_subset_left.trans hBV, fun n ↦ ?_⟩
  by_cases hn : ∃ m, K γ n ⊆ K (l x) m
  · obtain ⟨m, hm⟩ := hn
    by_cases hmB : m ∈ B
    · refine Or.inl fun y hy ↦ ⟨Or.inr (mem_iUnion₂.2 ⟨m, hmB, hm hy⟩), mem_iInter₂.2 ?_⟩
      intro n' hn' hy'
      obtain rfl : n = n' := by
        by_contra hne
        exact disjoint_left.1 (h.disjoint γ hne) hy hy'
      exact (hZ.mem_toFinset.1 hn') ⟨m, hm⟩
    · refine Or.inr (disjoint_left.2 fun y hy hy' ↦ ?_)
      rcases hy'.1 with rfl | hy'
      · exact hxK n hy
      · obtain ⟨m', hm', hy'⟩ := mem_iUnion₂.1 hy'
        obtain rfl : m = m' := by
          by_contra hne
          exact disjoint_left.1 (h.disjoint _ hne) (hm hy) hy'
        exact hmB hm'
  · exact Or.inr (disjoint_left.2 fun y hy hy' ↦
      mem_iInter₂.1 hy'.2 n (hZ.mem_toFinset.2 hn) hy)

/-- On a closed set containing the level `α` there is a rank function which agrees with the level
from some level on. -/
theorem Levels.exists_rank (h : Levels l K) {F : Set X} (hF : IsClosed F) {α : Ω₁}
    (hα : {x | l x = α} ⊆ F) : ∃ r : F → Ω₁, Ranked r ∧ (∀ x, r x ≤ l x) ∧
      ∃ μ, α < μ ∧ ∀ x : F, μ ≤ l x → r x = l x := by
  obtain ⟨r, hr, hrl⟩ := exists_ranked (S := F) (l := fun x ↦ l x) fun x ↦ by
    obtain ⟨V, hV, hVl⟩ := h.ranked.exists_nhds x
    exact ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds hV, fun y hy hyx ↦
      hVl y hy fun h ↦ hyx (Subtype.ext h)⟩
  have near (x : F) (σ : Ω₁) (hσα : α ≤ σ) (hσ : σ < l x) (ν : Ω₁)
      (hν : ∀ y : F, l y = σ → ν ≤ r y) : ν < r x := by
    obtain ⟨V, hV, hVr⟩ := hr.exists_nhds x
    obtain ⟨U, hU, hUV⟩ := mem_nhds_subtype _ _ _ |>.1 hV
    obtain ⟨y, hyU, hy⟩ := h.ranked.exists_mem x U hU σ hσ
    have hyF : y ∈ F := h.subset_of_le hF hα hσα hy
    exact (hν ⟨y, hyF⟩ hy).trans_lt (hVr ⟨y, hyF⟩ (hUV hyU) fun he ↦
      hσ.ne (by rw [← hy, ← he]))
  have key (ν : Ω₁) : ∃ β, ∀ x : F, β ≤ l x → ν < r x := by
    induction ν using WellFoundedLT.induction with
    | ind ν ih =>
    choose! Λ hΛ using ih
    obtain ⟨u, hu⟩ := exists_gt_of_countable ((to_countable (Iio ν)).image Λ)
    obtain ⟨v, hv⟩ := exists_gt (max u α)
    refine ⟨v, fun x hx ↦ near x _ (le_max_right u α) (hv.trans_le hx) ν fun y hy ↦ ?_⟩
    by_contra! hlt
    exact (hΛ _ hlt y (hy ▸ (hu _ (mem_image_of_mem _ hlt)).le.trans (le_max_left _ _))).false
  choose Λ hΛ using key
  obtain ⟨μ, hαμ, hμ⟩ := exists_closed_gt Λ α
  refine ⟨r, hr, hrl, μ, hαμ, ?_⟩
  suffices ∀ β, ∀ x : F, l x = β → μ ≤ l x → l x ≤ r x from
    fun x hx ↦ (hrl x).antisymm (this _ x rfl hx)
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
  rintro x rfl hx
  by_contra! hlt
  rcases lt_or_ge (r x) μ with h1 | h1
  · exact (hΛ _ x ((hμ _ h1).le.trans hx)).false
  · exact (near x (r x) (hαμ.le.trans h1) hlt (r x) fun y hy ↦
      hy ▸ ih _ hlt y hy (hy ▸ h1)).false

/-- The sets `K γ n` are homeomorphic to their intersections with a closed noncompact set. -/
theorem Levels.exists_eqv (h : Levels l K) {F : Set X} (hF : IsClosed F) (hFc : ¬ IsCompact F) :
    ∃ γ, (∀ x, γ ≤ l x → x ∈ F) ∧ ∀ n, Eqv (K γ n) ((↑) ⁻¹' K γ n : Set F) := by
  have := h.t2
  obtain ⟨α, hα⟩ := h.guess F hF hFc
  obtain ⟨r, hr, hrl, μ, hαμ, hμ⟩ := h.exists_rank hF hα
  obtain ⟨γ, hγ⟩ := h.large μ
  have hlt (n) (x) (hx : x ∈ K γ n) : l x < γ := by
    have : x ∈ {y | l y < γ} := h.iUnion γ ▸ mem_iUnion.2 ⟨n, hx⟩
    exact this
  have hμγ : μ < γ := by
    obtain ⟨x, hx, hxμ⟩ := hγ 0
    exact hxμ.trans_lt (hlt 0 x hx)
  have hFe : IsClosedEmbedding ((↑) : F → X) := hF.isClosedEmbedding_subtypeVal
  refine ⟨γ, fun x hx ↦ h.subset_of_le hF hα ((hαμ.trans hμγ).le.trans hx) rfl, fun n ↦ ?_⟩
  obtain ⟨x, hx, hxμ⟩ := hγ n
  obtain ⟨p, hp, hmax, hfin⟩ := exists_top h.ranked.exists_nhds (h.isCompact γ n) ⟨x, hx⟩
  have hpμ : μ ≤ l p := hxμ.trans (hmax x hx)
  obtain ⟨k, hk⟩ : ∃ k : ℕ, {y ∈ K γ n | l y = l p}.encard = k + 1 := by
    have h1 : {y ∈ K γ n | l y = l p}.ncard ≠ 0 :=
      (ncard_pos hfin).2 ⟨p, hp, rfl⟩ |>.ne'
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h1
    exact ⟨k, by rw [← hfin.cast_ncard_eq, hk]; rfl⟩
  have himage : {y ∈ ((↑) ⁻¹' K γ n : Set F) | r y = l p}.encard = k + 1 := by
    rw [← hk, ← Subtype.val_injective.encard_image]
    congr 1
    ext y
    constructor
    · rintro ⟨y, ⟨hy, hyr⟩, rfl⟩
      exact ⟨hy, (hmax y hy).antisymm (hyr ▸ hrl y)⟩
    · rintro ⟨hy, hyl⟩
      have hyF : y ∈ F := h.subset_of_le hF hα (hαμ.le.trans hpμ) hyl
      exact ⟨⟨y, hyF⟩, ⟨hy, (hμ ⟨y, hyF⟩ (hyl ▸ hpμ)).trans hyl⟩, rfl⟩
  refine eqv_of_ncard h.countableCompacts (fun P hP ↦ ?_) h.ranked hr h.base ?_ k
    (h.isCompact γ n) (h.isOpen γ n) (hFe.isCompact_preimage (h.isCompact γ n))
    ((h.isOpen γ n).preimage continuous_subtypeVal) hmax
    (fun y hy ↦ (hrl y).trans (hmax y hy)) hk himage
  · have := h.countableCompacts _ (hP.image continuous_subtypeVal)
    exact countable_of_injective_of_countable_image Subtype.val_injective.injOn this
  · intro x V hV
    obtain ⟨U, hU, hUV⟩ := mem_nhds_subtype _ _ _ |>.1 hV
    obtain ⟨P, hPU, hPc, hPo, hxP⟩ := h.base x U hU
    exact ⟨_, (preimage_mono hPU).trans hUV, hFe.isCompact_preimage hPc,
      hPo.preimage continuous_subtypeVal, hxP⟩

/-- Closed noncompact subspaces are homeomorphic to the space. -/
theorem Levels.nonempty_homeomorph (h : Levels l K) {F : Set X} (hF : IsClosed F)
    (hFc : ¬ IsCompact F) : Nonempty (F ≃ₜ X) := by
  classical
  obtain ⟨γ, hγ, hE⟩ := h.exists_eqv hF hFc
  choose f g hf hg hgf hfg hfc hgc using hE
  have hU (x) : (∃ n, x ∈ K γ n) ↔ l x < γ := by
    rw [← mem_iUnion, h.iUnion]; rfl
  have huniq {x m n} (hm : x ∈ K γ m) (hn : x ∈ K γ n) : m = n := by
    by_contra hne
    exact disjoint_left.1 (h.disjoint γ hne) hm hn
  let φ (x : X) : F := if hx : ∃ n, x ∈ K γ n then f hx.choose x else
    ⟨x, hγ x (not_lt.1 fun h ↦ hx ((hU x).2 h))⟩
  let ψ (y : F) : X := if hy : ∃ n, y.val ∈ K γ n then g hy.choose y else y
  have hφ (n x) (hx : x ∈ K γ n) : φ x = f n x := by
    have hx' : ∃ n, x ∈ K γ n := ⟨n, hx⟩
    have : φ x = f hx'.choose x := dite_eq_left hx'
    rw [this, huniq hx'.choose_spec hx]
  have hφ' (x) (hx : ¬ ∃ n, x ∈ K γ n) : (φ x : X) = x := by
    have : φ x = ⟨x, hγ x (not_lt.1 fun h ↦ hx ((hU x).2 h))⟩ := dite_eq_right hx
    rw [this]
  have hψ (n) (y : F) (hy : y.val ∈ K γ n) : ψ y = g n y := by
    have hy' : ∃ n, y.val ∈ K γ n := ⟨n, hy⟩
    have : ψ y = g hy'.choose y := dite_eq_left hy'
    rw [this, huniq hy'.choose_spec hy]
  have hψ' (y : F) (hy : ¬ ∃ n, y.val ∈ K γ n) : ψ y = y := dite_eq_right hy
  refine ⟨⟨⟨ψ, φ, fun y ↦ ?_, fun x ↦ ?_⟩, ?_, ?_⟩⟩
  · by_cases hy : ∃ n, y.val ∈ K γ n
    · obtain ⟨n, hn⟩ := hy
      rw [hψ n y hn, hφ n _ (hg n hn), hfg n y hn]
    · refine Subtype.ext ?_
      rw [hφ' _ (by rwa [hψ' y hy]), hψ' y hy]
  · by_cases hx : ∃ n, x ∈ K γ n
    · obtain ⟨n, hn⟩ := hx
      rw [hφ n x hn, hψ n _ (hf n hn), hgf n x hn]
    · rw [hψ' _ (by rwa [hφ' x hx]), hφ' x hx]
  · refine continuous_iff_continuousAt.2 fun y ↦ ?_
    by_cases hy : ∃ n, y.val ∈ K γ n
    · obtain ⟨n, hn⟩ := hy
      have hm : ((↑) ⁻¹' K γ n : Set F) ∈ 𝓝 y :=
        ((h.isOpen γ n).preimage continuous_subtypeVal).mem_nhds hn
      refine ((hgc n).continuousAt hm).congr ?_
      filter_upwards [hm] with z hz using (hψ n z hz).symm
    · intro V hV
      change V ∈ 𝓝 (ψ y) at hV
      rw [hψ' y hy] at hV
      obtain ⟨V', hV', hVV, hs⟩ := h.exists_saturated
        (not_lt.1 fun h ↦ hy ((hU _).2 h)) hV
      refine mem_map.2 ?_
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds hV'] with z hz
      by_cases hz' : ∃ n, z.val ∈ K γ n
      · obtain ⟨n, hn⟩ := hz'
        rcases hs n with h1 | h1
        · exact hVV (h1 (by rw [hψ n z hn]; exact hg n hn))
        · exact (disjoint_left.1 h1 hn hz).elim
      · exact hVV (by rw [hψ' z hz']; exact hz)
  · refine continuous_iff_continuousAt.2 fun x ↦ ?_
    by_cases hx : ∃ n, x ∈ K γ n
    · obtain ⟨n, hn⟩ := hx
      have hm : K γ n ∈ 𝓝 x := (h.isOpen γ n).mem_nhds hn
      refine ((hfc n).continuousAt hm).congr ?_
      filter_upwards [hm] with z hz using (hφ n z hz).symm
    · refine IsInducing.subtypeVal.continuousAt_iff.2 ?_
      intro V hV
      change V ∈ 𝓝 (φ x : X) at hV
      rw [hφ' x hx] at hV
      obtain ⟨V', hV', hVV, hs⟩ := h.exists_saturated
        (not_lt.1 fun h ↦ hx ((hU _).2 h)) hV
      refine mem_map.2 ?_
      filter_upwards [hV'] with z hz
      change (φ z : X) ∈ V
      by_cases hz' : ∃ n, z ∈ K γ n
      · obtain ⟨n, hn⟩ := hz'
        rcases hs n with h1 | h1
        · exact hVV (h1 (by rw [hφ n z hn]; exact hf n hn))
        · exact (disjoint_left.1 h1 hn hz).elim
      · exact hVV (by rw [hφ' z hz']; exact hz)

/-- A space with coherent levels answers van Douwen's question. -/
theorem Levels.nonOrderable (h : Levels l K) : PearlC41NonOrderableCcHomeoClosedNoncompactSubs := by
  have := h.t2
  have : WeaklyLocallyCompactSpace X := ⟨fun x ↦ by
    obtain ⟨P, -, hP, hPo, hx⟩ := h.base x univ univ_mem
    exact ⟨P, hP, hPo.mem_nhds hx⟩⟩
  exact ⟨X, inferInstance, inferInstance, inferInstance, h.countablyCompactSpace,
    h.not_compactSpace, h.not_isLots, fun F hF hFc ↦ h.nonempty_homeomorph hF hFc⟩

end

end TopologyByExample.OpenProblems.Resolved.CoherentLevels
