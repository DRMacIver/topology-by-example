/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.MonotoneConvergence

/-!
# A deleted plank on which maps into a `T₁` space agree at the two edges

For a `T₁` space `R` we build a regular `T₁` `ω`-bounded space `Y` with two disjoint closed sets
`T`, `K` carrying non-trivial filters `FT ≤ 𝓟 T`, `FK ≤ 𝓟 K`, such that every continuous map
`Y → R` is eventually constant, with the same value, along `FT` and along `FK`
(`exists_plank`). This is the plank step of S. Bardyla and A. Osipov, *On regular κ-bounded
spaces admitting only constant continuous mappings into T₁ spaces of pseudo-character ≤ κ*
(arXiv:1912.10423, preprint), Lemmas 2–4, specialised to what the construction needs.

`Y` is the deleted plank `(M × N) \ {(⊤, ⊤)}` where `M`, `N` are complete linear orders with the
order topology whose top is not reached by small suprema (`SupLtTop`). Concretely `M`, `N` are
`λ + 1` and `ξ + 1` for the successor cardinals `λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺`.

Departures from the paper (the agents' own simplifications, not claimed as new): the lemma that a
continuous map from `λ` to a `T₁` space of size `< λ` is eventually constant
(`eventually_const_of_continuous`) is proved without Fodor's lemma, by showing that at most one
fibre is unbounded (two disjoint closed unbounded sets would meet at the supremum of an
interleaved sequence) and then bounding all bounded fibres at once; the boundedness proof applies
to any infinite cardinal smaller than the two cofinalities.

The original proof was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman). The cardinal generalization was written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal Order

namespace TopologyByExample.BardylaOsipov

section Generic

/-- In a complete lattice `M`, suprema of `ι`-indexed families below `⊤` stay below `⊤`. -/
def SupLtTop (M : Type*) [CompleteLattice M] (ι : Type*) : Prop :=
  ∀ b : ι → M, (∀ i, b i < ⊤) → ⨆ i, b i < ⊤

/-- In an order with a top, `⊤` is not the successor of any smaller element. -/
def TopIsLimit (M : Type*) [Preorder M] [OrderTop M] : Prop :=
  ∀ a : M, a < ⊤ → ∃ b, a < b ∧ b < ⊤

variable {M : Type*} [CompleteLinearOrder M]

/-- In a nontrivial complete linear order, `⊥` lies below `⊤`. -/
instance instNonemptyIioTop [Nontrivial M] : Nonempty (Iio (⊤ : M)) :=
  ⟨⟨⊥, bot_lt_top⟩⟩

/-- Countable sets below `⊤` have supremum below `⊤`. -/
theorem sSup_lt_top_of_countable [Nontrivial M] (hℕ : SupLtTop M ℕ) {S : Set M}
    (hS : S.Countable) (hS' : ∀ s ∈ S, s < ⊤) : sSup S < ⊤ := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp only [sSup_empty, bot_lt_top]
  obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
  rw [sSup_range]
  exact hℕ f fun n ↦ hS' _ ⟨n, rfl⟩

variable [TopologicalSpace M]

section OrderTop

variable [OrderTopology M]

/-- The points below `⊤` converge to `⊤`. -/
theorem tendsto_val_atTop (hlim : TopIsLimit M) :
    Tendsto (Subtype.val : Iio (⊤ : M) → M) atTop (𝓝 ⊤) := by
  rw [tendsto_order]
  refine ⟨fun a ha ↦ ?_, fun a ha ↦ (not_top_lt ha).elim⟩
  obtain ⟨b, hab, hb⟩ := hlim a ha
  exact (eventually_ge_atTop (⟨b, hb⟩ : Iio (⊤ : M))).mono fun x hx ↦ hab.trans_le hx

variable {R : Type*} [TopologicalSpace R] [T1Space R]

/-- Two values of a continuous map from `M \ {⊤}` into a `T₁` space whose fibres are both
cofinal in `M \ {⊤}` coincide: they are both the value at the supremum of an interleaved
sequence. -/
theorem eq_of_cofinal_fibres [Nontrivial M] (hℕ : SupLtTop M ℕ) {f : Iio (⊤ : M) → R}
    (hf : Continuous f) {r r' : R}
    (hr : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r)
    (hr' : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r') : r = r' := by
  choose u hu hfu using hr
  choose u' hu' hfu' using hr'
  let nxt : Iio (⊤ : M) → Iio (⊤ : M) × Iio (⊤ : M) := fun z ↦
    (u z z.property, u' (u z z.property) (u z z.property).property)
  let v : ℕ → Iio (⊤ : M) × Iio (⊤ : M) := fun n ↦
    Nat.rec (nxt ⟨⊥, bot_lt_top⟩) (fun _ p ↦ nxt p.2) n
  have h1 : ∀ n, ((v n).1 : M) < (v n).2 := fun n ↦ by
    cases n <;> exact hu' _ _
  have h2 : ∀ n, ((v n).2 : M) < (v (n + 1)).1 := fun n ↦ hu _ _
  have hr1 : ∀ n, f (v n).1 = r := fun n ↦ by cases n <;> exact hfu _ _
  have hr2 : ∀ n, f (v n).2 = r' := fun n ↦ by cases n <;> exact hfu' _ _
  let a : ℕ → M := fun n ↦ (v n).1
  let b : ℕ → M := fun n ↦ (v n).2
  have ha : Monotone a := (strictMono_nat_of_lt_succ fun n ↦ (h1 n).trans (h2 n)).monotone
  have hb : Monotone b :=
    (strictMono_nat_of_lt_succ fun n ↦ (h2 n).trans (h1 (n + 1))).monotone
  have hab : ⨆ n, a n = ⨆ n, b n :=
    le_antisymm (iSup_le fun n ↦ (h1 n).le.trans (le_iSup b n))
      (iSup_le fun n ↦ (h2 n).le.trans (le_iSup a (n + 1)))
  have hs : ⨆ n, a n < ⊤ := hℕ a fun n ↦ (v n).1.property
  have hs' : ⨆ n, b n < ⊤ := hab ▸ hs
  have ta : Tendsto (fun n ↦ (v n).1) atTop (𝓝 (⟨⨆ n, a n, hs⟩ : Iio (⊤ : M))) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup ha
  have tb : Tendsto (fun n ↦ (v n).2) atTop (𝓝 (⟨⨆ n, b n, hs'⟩ : Iio (⊤ : M))) := by
    rw [tendsto_subtype_rng]
    exact tendsto_atTop_iSup hb
  have ea : r = f ⟨⨆ n, a n, hs⟩ := by
    refine tendsto_const_nhds_iff (l := (atTop : Filter ℕ)).mp ?_
    exact ((hf.tendsto _).comp ta).congr fun n ↦ hr1 n
  have eb : r' = f ⟨⨆ n, b n, hs'⟩ := by
    refine tendsto_const_nhds_iff (l := (atTop : Filter ℕ)).mp ?_
    exact ((hf.tendsto _).comp tb).congr fun n ↦ hr2 n
  rw [ea, eb]
  congr 2

/-- **Eventual constancy** (Bardyla–Osipov, Lemma 2, with the agents' simpler proof): a
continuous map from `M \ {⊤}` into a `T₁` space `R` is constant on a tail, provided countable and
`R`-indexed families below `⊤` have suprema below `⊤`. -/
theorem eventually_const_of_continuous [Nontrivial M] (hlim : TopIsLimit M)
    (hℕ : SupLtTop M ℕ) (hR : SupLtTop M R) {f : Iio (⊤ : M) → R} (hf : Continuous f) :
    ∃ y, ∀ᶠ x in atTop, f x = y := by
  have hβ : ∀ r : R, ∃ a : M, a < ⊤ ∧
      ((¬ ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r) →
        ∀ x : Iio (⊤ : M), a < x → f x ≠ r) := by
    intro r
    by_cases h : ∀ a : M, a < ⊤ → ∃ x : Iio (⊤ : M), a < x ∧ f x = r
    · exact ⟨⊥, bot_lt_top, fun h' ↦ (h' h).elim⟩
    · push Not at h
      obtain ⟨a, ha, h⟩ := h
      exact ⟨a, ha, fun _ ↦ h⟩
  choose β hβ hβ' using hβ
  have hα : ⨆ r, β r < ⊤ := hR β hβ
  obtain ⟨c, hαc, hc⟩ := hlim _ hα
  have hcof : ∀ x : Iio (⊤ : M), ⨆ r, β r < x →
      ∀ a : M, a < ⊤ → ∃ z : Iio (⊤ : M), a < z ∧ f z = f x := by
    intro x hx
    by_contra h
    exact hβ' (f x) h x ((le_iSup β (f x)).trans_lt hx) rfl
  refine ⟨f ⟨c, hc⟩, eventually_atTop.2 ⟨⟨c, hc⟩, fun x hx ↦ ?_⟩⟩
  exact eq_of_cofinal_fibres hℕ hf (hcof x (hαc.trans_le hx)) (hcof _ hαc)

end OrderTop

/-! ### The deleted plank -/

variable (M) (N : Type*) [CompleteLinearOrder N] [TopologicalSpace N]

/-- The deleted plank `(M × N) \ {(⊤, ⊤)}`. -/
abbrev Plank : Type _ := {p : M × N // p ≠ (⊤, ⊤)}

/-- The top edge `{(x, ⊤) : x < ⊤}` of the plank. -/
def topEdge : Set (Plank M N) := {p | p.val.2 = ⊤}

/-- The right edge `{(⊤, η) : η < ⊤}` of the plank. -/
def rightEdge : Set (Plank M N) := {p | p.val.1 = ⊤}

variable {M N}

/-- The point `(x, η)` of the plank, for `x < ⊤`. -/
def colPt (x : Iio (⊤ : M)) (η : N) : Plank M N :=
  ⟨(x.val, η), fun h ↦ x.property.ne (congrArg Prod.fst h)⟩

/-- The point `(x, η)` of the plank, for `η < ⊤`. -/
def rowPt (η : Iio (⊤ : N)) (x : M) : Plank M N :=
  ⟨(x, η.val), fun h ↦ η.property.ne (congrArg Prod.snd h)⟩

/-- Vertical lines `η ↦ (x, η)` are continuous. -/
theorem continuous_colPt (x : Iio (⊤ : M)) : Continuous (colPt (N := N) x) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Horizontal lines `x ↦ (x, η)` are continuous. -/
theorem continuous_rowPt (η : Iio (⊤ : N)) : Continuous (rowPt (M := M) η) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

variable (M N)

/-- The filter on the top edge: `(x, ⊤)` as `x → ⊤`. -/
def topFilter : Filter (Plank M N) := map (fun x ↦ colPt x ⊤) atTop

/-- The filter on the right edge: `(⊤, η)` as `η → ⊤`. -/
def rightFilter : Filter (Plank M N) := map (fun η ↦ rowPt η ⊤) atTop

/-- The top edge is closed. -/
theorem isClosed_topEdge [OrderTopology N] : IsClosed (topEdge M N) :=
  isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

/-- The right edge is closed. -/
theorem isClosed_rightEdge [OrderTopology M] : IsClosed (rightEdge M N) :=
  isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The two edges are disjoint, since the corner is deleted. -/
theorem disjoint_topEdge_rightEdge : Disjoint (topEdge M N) (rightEdge M N) :=
  Set.disjoint_left.2 fun p h1 h2 ↦ p.property (Prod.ext h2 h1)

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The top filter lives on the top edge. -/
theorem topFilter_le : topFilter M N ≤ 𝓟 (topEdge M N) :=
  le_principal_iff.2 (mem_map.2 (univ_mem' fun _ ↦ rfl))

omit [TopologicalSpace M] [TopologicalSpace N] in
/-- The right filter lives on the right edge. -/
theorem rightFilter_le : rightFilter M N ≤ 𝓟 (rightEdge M N) :=
  le_principal_iff.2 (mem_map.2 (univ_mem' fun _ ↦ rfl))

/-- The top filter is non-trivial. -/
instance instNeBotTopFilter [Nontrivial M] : (topFilter M N).NeBot := map_neBot

/-- The right filter is non-trivial. -/
instance instNeBotRightFilter [Nontrivial N] : (rightFilter M N).NeBot := map_neBot

variable {M N} {R : Type*} [TopologicalSpace R] [T1Space R]

/-- **Maps on the plank** (Bardyla–Osipov, Lemma 3): a continuous map from the plank to a `T₁`
space `R` is eventually constant along the top edge and along the right edge, with the same
value. -/
theorem plank_eventually_eq [OrderTopology M] [OrderTopology N] [Nontrivial M] [Nontrivial N]
    (hlimM : TopIsLimit M) (hlimN : TopIsLimit N) (hMℕ : SupLtTop M ℕ) (hMR : SupLtTop M R)
    (hNR : SupLtTop N (Iio (⊤ : M) × R)) {g : Plank M N → R} (hg : Continuous g) :
    ∃ y, (∀ᶠ p in topFilter M N, g p = y) ∧ (∀ᶠ p in rightFilter M N, g p = y) := by
  obtain ⟨y, hy⟩ := eventually_const_of_continuous hlimM hMℕ hMR
    (hg.comp ((continuous_subtypeVal.prodMk continuous_const).subtype_mk _ :
      Continuous fun x : Iio (⊤ : M) ↦ colPt (N := N) x ⊤))
  obtain ⟨a0, ha0⟩ := eventually_atTop.1 hy
  have hμ : ∀ i : Iio (⊤ : M) × R, ∃ m : N, m < ⊤ ∧
      (g (colPt i.1 ⊤) ≠ i.2 → ∀ η, m < η → g (colPt i.1 η) ≠ i.2) := by
    intro i
    by_cases h : g (colPt i.1 ⊤) = i.2
    · exact ⟨⊥, bot_lt_top, fun h' ↦ (h' h).elim⟩
    have hmem : {η : N | g (colPt i.1 η) ≠ i.2} ∈ 𝓝 ⊤ :=
      (hg.comp (continuous_colPt i.1)).continuousAt.preimage_mem_nhds
        (isOpen_compl_singleton.mem_nhds h)
    obtain ⟨m, hm, hmU⟩ := (nhds_top_basis).mem_iff.1 hmem
    exact ⟨m, hm, fun _ η hη ↦ hmU hη⟩
  choose μ hμ hμ' using hμ
  have hμs : ⨆ i, μ i < ⊤ := hNR μ hμ
  have key : ∀ x : Iio (⊤ : M), a0 ≤ x → ∀ η, ⨆ i, μ i < η → g (colPt x η) = y := by
    intro x hx η hη
    by_contra hne
    have h0 : g (colPt x ⊤) = y := ha0 x hx
    exact hμ' (x, g (colPt x η)) (by rw [h0]; exact Ne.symm hne) η
      ((le_iSup μ _).trans_lt hη) rfl
  obtain ⟨η0, hμη0, hη0⟩ := hlimN _ hμs
  refine ⟨y, hy, eventually_map.2 (eventually_atTop.2 ⟨⟨η0, hη0⟩, fun η hη ↦ ?_⟩)⟩
  have hη' : ⨆ i, μ i < η := hμη0.trans_le hη
  have t : Tendsto (fun x : Iio (⊤ : M) ↦ g (rowPt η x.val)) atTop (𝓝 (g (rowPt η ⊤))) :=
    ((hg.comp (continuous_rowPt η)).tendsto ⊤).comp (tendsto_val_atTop hlimM)
  refine (tendsto_const_nhds_iff.mp (t.congr' ?_)).symm
  exact eventually_atTop.2 ⟨a0, fun x hx ↦ key x hx η hη'⟩

/-- A small subset has compact closure whenever its nonterminal projections are bounded. -/
theorem compact_closure_plank [OrderTopology M] [OrderTopology N]
    (S : Set (Plank M N))
    (hα : sSup ((fun p : Plank M N ↦ p.val.1) '' S ∩ Iio ⊤) < ⊤)
    (hβ : sSup ((fun p : Plank M N ↦ p.val.2) '' S ∩ Iio ⊤) < ⊤) :
    IsCompact (closure S) := by
  set α := sSup ((fun p : Plank M N ↦ p.val.1) '' S ∩ Iio ⊤)
  set β := sSup ((fun p : Plank M N ↦ p.val.2) '' S ∩ Iio ⊤)
  let Q : Set (M × N) := {q | q.1 ≤ α} ∪ {q | q.2 ≤ β}
  have hQc : IsClosed Q :=
    (isClosed_le continuous_fst continuous_const).union
      (isClosed_le continuous_snd continuous_const)
  have hQ : IsCompact (Subtype.val ⁻¹' Q : Set (Plank M N)) := by
    refine Topology.IsEmbedding.subtypeVal.isInducing.isCompact_preimage' hQc.isCompact ?_
    rintro q hq
    refine ⟨⟨q, fun h ↦ ?_⟩, rfl⟩
    rcases hq with hq | hq
    · rw [h] at hq
      exact hα.not_ge hq
    · rw [h] at hq
      exact hβ.not_ge hq
  refine hQ.of_isClosed_subset isClosed_closure
    (closure_minimal (fun p hp ↦ ?_) (hQc.preimage continuous_subtypeVal))
  by_cases h1 : p.val.1 = ⊤
  · have h2 : p.val.2 ≠ ⊤ := fun h2 ↦ p.property (Prod.ext h1 h2)
    exact Or.inr (le_sSup ⟨⟨p, hp, rfl⟩, lt_top_iff_ne_top.2 h2⟩)
  · exact Or.inl (le_sSup ⟨⟨p, hp, rfl⟩, lt_top_iff_ne_top.2 h1⟩)

/-- **The plank is `ω`-bounded** (cf. Bardyla–Osipov, Corollary 1): a countable set has first
coordinates (below `⊤`) bounded by some `α < ⊤` and second coordinates bounded by some `β < ⊤`,
so it lies in the compact set `{x ≤ α} ∪ {η ≤ β}`, which misses the corner. -/
theorem omegaBounded_plank [OrderTopology M] [OrderTopology N] [Nontrivial M] [Nontrivial N]
    (hMℕ : SupLtTop M ℕ) (hNℕ : SupLtTop N ℕ) : OmegaBounded (Plank M N) := by
  intro S hS
  apply compact_closure_plank
  · exact sSup_lt_top_of_countable hMℕ ((hS.image _).mono inter_subset_left) fun _ h ↦ h.2
  · exact sSup_lt_top_of_countable hNℕ ((hS.image _).mono inter_subset_left) fun _ h ↦ h.2

end Generic

/-! ### The concrete cardinals -/

section Concrete

attribute [local instance]
  WellFoundedLT.toOrderBot WellFoundedLT.conditionallyCompleteLinearOrderBot

/-- In the well-ordered type of a regular cardinal `κ`, families of fewer than `κ` points are
bounded above. -/
theorem bddAbove_range_toType {κ : Cardinal.{0}} (hκ : κ.IsRegular) {ι : Type} (hι : #ι < κ)
    (c : ι → κ.ord.ToType) : BddAbove (range c) := by
  by_contra h
  have hcof : IsCofinal (range c) := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, fun y hy ↦ (hx y hy).le⟩
  have h1 := Order.cof_le hcof
  rw [Ordinal.cof_toType, hκ.cof_ord] at h1
  exact (h1.trans mk_range_le).not_gt hι

/-- The well-ordered type of a regular cardinal has no maximum. -/
theorem noMaxOrder_toType {κ : Cardinal.{0}} (hκ : κ.IsRegular) : NoMaxOrder κ.ord.ToType where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof κ.ord.ToType = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    rw [Ordinal.cof_toType, hκ.cof_ord] at hc
    exact (one_lt_aleph0.trans_le hκ.aleph0_le).ne' hc

variable {L : Type} [LinearOrder L] [WellFoundedLT L] [Nonempty L]

/-- Bounded families in `L` give `SupLtTop` in `WithTop L`. -/
theorem supLtTop_withTop {ι : Type} (h : ∀ c : ι → L, BddAbove (range c)) :
    SupLtTop (WithTop L) ι := by
  intro b hb
  choose c hc using fun i ↦ WithTop.ne_top_iff_exists.1 (hb i).ne
  obtain ⟨B, hB⟩ := h c
  refine (iSup_le fun i ↦ ?_).trans_lt (WithTop.coe_lt_top B)
  rw [← hc i]
  exact WithTop.coe_le_coe.2 (hB ⟨i, rfl⟩)

/-- If `L` has no maximum, `⊤` is a limit in `WithTop L`. -/
theorem topIsLimit_withTop [NoMaxOrder L] : TopIsLimit (WithTop L) := by
  intro a ha
  obtain ⟨x, rfl⟩ := WithTop.ne_top_iff_exists.1 ha.ne
  obtain ⟨y, hy⟩ := exists_gt x
  exact ⟨y, WithTop.coe_lt_coe.2 hy, WithTop.coe_lt_top y⟩

/-- `Iio ⊤` in `WithTop L` is no larger than `L`. -/
theorem mk_Iio_top_withTop_le : #(Iio (⊤ : WithTop L)) ≤ #L := by
  refine mk_le_of_surjective (f := fun x : L ↦ (⟨x, WithTop.coe_lt_top x⟩ : Iio (⊤ : WithTop L)))
    ?_
  rintro ⟨a, ha⟩
  obtain ⟨x, rfl⟩ := WithTop.ne_top_iff_exists.1 (ne_of_lt (show a < ⊤ from ha))
  exact ⟨x, rfl⟩

end Concrete

/-- **The plank** (Bardyla–Osipov, Lemmas 2–4, as needed here): for every `T₁` space `R` there is
a regular `T₁` `ω`-bounded space `Y` with disjoint closed sets `T`, `K` and non-trivial filters
`FT ≤ 𝓟 T`, `FK ≤ 𝓟 K` along which every continuous map `Y → R` is eventually equal to one and
the same value. `Y` is the deleted plank `(λ + 1) × (ξ + 1) \ {(λ, ξ)}` with
`λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺`. -/
theorem exists_plank (R : Type) [TopologicalSpace R] [T1Space R] :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (T K : Set Y) (FT FK : Filter Y),
      T1Space Y ∧ RegularSpace Y ∧ OmegaBounded Y ∧ IsClosed T ∧ IsClosed K ∧ Disjoint T K ∧
      FT.NeBot ∧ FK.NeBot ∧ FT ≤ 𝓟 T ∧ FK ≤ 𝓟 K ∧
      ∀ g : Y → R, Continuous g → ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y) := by
  set κ₁ : Cardinal.{0} := succ (max #R ℵ₀)
  set κ₂ : Cardinal.{0} := succ κ₁
  have h₁ : κ₁.IsRegular := isRegular_succ (le_max_right _ _)
  have h₂ : κ₂.IsRegular := isRegular_succ h₁.aleph0_le
  have hR : #R < κ₁ := (le_max_left _ _).trans_lt (lt_succ _)
  have hℕ : #ℕ < κ₁ := by rw [mk_nat]; exact (le_max_right _ _).trans_lt (lt_succ _)
  have hℕ₂ : #ℕ < κ₂ := hℕ.trans (lt_succ _)
  have : Nonempty κ₁.ord.ToType := nonempty_ord_toType h₁.ne_zero
  have : Nonempty κ₂.ord.ToType := nonempty_ord_toType h₂.ne_zero
  have := noMaxOrder_toType h₁
  have := noMaxOrder_toType h₂
  let : OrderBot κ₁.ord.ToType := WellFoundedLT.toOrderBot _
  let : OrderBot κ₂.ord.ToType := WellFoundedLT.toOrderBot _
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot κ₁.ord.ToType
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot κ₂.ord.ToType
  let : TopologicalSpace (WithTop κ₁.ord.ToType) := Preorder.topology _
  let : TopologicalSpace (WithTop κ₂.ord.ToType) := Preorder.topology _
  have : OrderTopology (WithTop κ₁.ord.ToType) := ⟨rfl⟩
  have : OrderTopology (WithTop κ₂.ord.ToType) := ⟨rfl⟩
  have hNR : #(Iio (⊤ : WithTop κ₁.ord.ToType) × R) < κ₂ := by
    rw [mk_prod, lift_id, lift_id]
    refine lt_of_le_of_lt ?_ (lt_succ κ₁)
    calc #(Iio (⊤ : WithTop κ₁.ord.ToType)) * #R ≤ κ₁ * κ₁ :=
          mul_le_mul' (mk_Iio_top_withTop_le.trans (mk_ord_toType κ₁).le) hR.le
      _ = κ₁ := mul_eq_self h₁.aleph0_le
  refine ⟨Plank (WithTop κ₁.ord.ToType) (WithTop κ₂.ord.ToType), inferInstance, topEdge _ _,
    rightEdge _ _, topFilter _ _, rightFilter _ _, inferInstance, inferInstance,
    omegaBounded_plank (supLtTop_withTop (bddAbove_range_toType h₁ hℕ))
      (supLtTop_withTop (bddAbove_range_toType h₂ hℕ₂)),
    isClosed_topEdge _ _, isClosed_rightEdge _ _, disjoint_topEdge_rightEdge _ _, inferInstance,
    inferInstance, topFilter_le _ _, rightFilter_le _ _, fun g hg ↦ ?_⟩
  exact plank_eventually_eq topIsLimit_withTop topIsLimit_withTop
    (supLtTop_withTop (bddAbove_range_toType h₁ hℕ))
    (supLtTop_withTop (bddAbove_range_toType h₁ hR))
    (supLtTop_withTop (bddAbove_range_toType h₂ hNR)) hg

end TopologyByExample.BardylaOsipov

end
