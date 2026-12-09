/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0793.Defs
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.GDelta.Basic

/-!
# A compact space covered by closed nowhere dense P-sets

We prove `exists_compact_pSet_cover`: there is a nonempty compact
Hausdorff space in which every point lies in a closed nowhere dense P-set.

The space is the subspace `X` of monotone maps `ω₂ → ω₁ + 1` of the product `(ω₁ + 1) ^ ω₂`.
It is closed in the product, hence compact Hausdorff. The covering sets are
`A α = {x | x α = ω₁}` for `α < ω₂` and `B ξ = {x | x β ≤ ξ for all β}` for `ξ < ω₁`. They are
closed, and nowhere dense because their complements are dense: a point is the limit of its
truncations `min x ξ` as `ξ → ω₁` (which avoid `A α`), and of the maps equal to `x` below `β₀`
and to `ω₁` from `β₀` on, as `β₀ → ω₂` (which avoid `B ξ`). They are P-sets by compactness:
`A α` is the intersection of the decreasing closed sets `{x | γ ≤ x α}` and `B ξ` that of the
decreasing clopen sets `{x | x β ≤ ξ}`, so each of countably many open supersets contains a
member of the family, and countable sets are bounded in `ω₁` and in `ω₂`. They cover `X`
because `ω₂` has cofinality greater than `ℵ₁`.

## References

The space and its cover by closed nowhere dense P-sets are due to K. Kunen, J. van Mill and
C. F. Mills (*On nowhere dense closed P-sets*, Proc. Amer. Math. Soc. 78 (1980), 119–123,
Example 1.2), as described in §3.1 of V. Mykhaylyuk and R. Pol, *On a problem of Talagrand
concerning separately continuous functions*, arXiv:1809.05799 (J. Inst. Math. Jussieu 20
(2021)). The Kunen–van Mill–Mills paper was not read; Mykhaylyuk–Pol state these facts without
proof, and the proofs here are the agents' own. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Ordinal Set Order Filter Topology TopologyByExample.SpecialPoints
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

namespace MonotoneMaps

/-- The ordinal `ω₂`, as a well-ordered type. -/
def L : Type := (ω_ 2 : Ordinal.{0}).ToType
noncomputable instance : LinearOrder L :=
  inferInstanceAs (LinearOrder (ω_ 2 : Ordinal.{0}).ToType)
instance : WellFoundedLT L :=
  inferInstanceAs (WellFoundedLT (ω_ 2 : Ordinal.{0}).ToType)

/-- `ω₂` has cofinality `ℵ₂`. -/
theorem cof_L : Order.cof L = ℵ_ 2 := by
  have : Order.cof L = (ω_ 2 : Ordinal.{0}).cof := cof_toType _
  rw [this]
  have := cof_omega_add_one (1 : Ordinal.{0})
  norm_num at this
  exact this

/-- A subset of `ω₂` of cardinality less than `ℵ₂` is bounded above. -/
theorem bddAbove_of_mk_lt {s : Set L} (hs : #s < ℵ_ 2) : BddAbove s :=
  BddAbove.of_not_isCofinal fun h => (Order.cof_le h).not_gt (cof_L ▸ hs)

instance : Nonempty L := by
  by_contra h; rw [not_nonempty_iff] at h
  have h1 := Order.cof_le_cardinalMk L
  rw [mk_eq_zero, cof_L] at h1
  exact (aleph_pos 2).not_ge h1

instance : NoMaxOrder L := by
  have h1 : 1 < Order.cof L := by
    rw [cof_L]; exact one_lt_aleph0.trans_le (aleph0_le_aleph _)
  have := (Order.one_lt_cof_iff).1 h1
  exact ⟨fun a => by simpa using exists_not_le a⟩

/-- A countable subset of `ω₂` is bounded above. -/
theorem bddAbove_of_countable {s : Set L} (hs : s.Countable) : BddAbove s :=
  bddAbove_of_mk_lt <| hs.le_aleph0.trans_lt <|
    aleph0_lt_aleph_one.trans (aleph_lt_aleph.2 (by norm_num))

/-- An `ω₁`-indexed family in `ω₂` is bounded above. -/
theorem bddAbove_range_omegaOne (f : OmegaOne → L) : BddAbove (range f) := by
  apply bddAbove_of_mk_lt
  refine (mk_range_le).trans_lt ?_
  have : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, card_omega]
  rw [this]; exact aleph_lt_aleph.2 (by norm_num)

/-- The successor ordinal `ω₁ + 1`, as `ω₁` with a top element added. -/
abbrev T : Type := WithTop OmegaOne

/-- Closed initial segments below `ω₁` are open in `ω₁ + 1`. -/
theorem isOpen_Iic_coe (ξ : OmegaOne) : IsOpen (Iic (ξ : T)) := by
  have : Iic (ξ : T) = Iio ((succ ξ : OmegaOne) : T) := by
    ext t
    induction t with
    | top => simp
    | coe s => simp [WithTop.coe_le_coe, WithTop.coe_lt_coe, Order.lt_succ_iff]
  rw [this]; exact isOpen_Iio

/-- The countable ordinals converge to `ω₁` in `ω₁ + 1`. -/
theorem tendsto_coe_atTop : Tendsto ((↑) : OmegaOne → T) atTop (𝓝 ⊤) := by
  refine tendsto_order.2 ⟨fun a ha => ?_, fun b hb => absurd hb (not_top_lt)⟩
  induction a with
  | top => exact absurd ha (lt_irrefl _)
  | coe s =>
    filter_upwards [eventually_gt_atTop s] with δ hδ
    exact WithTop.coe_lt_coe.2 hδ

/-- The Kunen–van Mill–Mills space: monotone maps `ω₂ → ω₁ + 1`, with the product topology. -/
abbrev X : Type := {x : L → T // Monotone x}

instance : CompactSpace X :=
  isCompact_iff_compactSpace.1 (isClosed_monotone).isCompact

/-- The set of points taking the value `ω₁` at `α`. -/
def A (α : L) : Set X := {x | x.val α = ⊤}

/-- The set of points with all values at most `ξ`. -/
def B (ξ : OmegaOne) : Set X := {x | ∀ β, x.val β ≤ ξ}

/-- Evaluation at a coordinate is continuous. -/
theorem continuous_eval (β : L) : Continuous fun x : X => x.val β :=
  (continuous_apply β).comp continuous_subtypeVal

/-- `A α` is closed. -/
theorem isClosed_A (α : L) : IsClosed (A α) :=
  isClosed_singleton.preimage (continuous_eval α)

/-- `B ξ` is closed. -/
theorem isClosed_B (ξ : OmegaOne) : IsClosed (B ξ) := by
  have : B ξ = ⋂ β, (fun x : X => x.val β) ⁻¹' Iic (ξ : T) := by ext; simp [B]
  rw [this]; exact isClosed_iInter fun β => isClosed_Iic.preimage (continuous_eval β)

/-- Convergence in `X` is coordinatewise convergence. -/
theorem tendsto_X {ι : Type*} {l : Filter ι} {y : ι → X} {x : X}
    (h : ∀ β, Tendsto (fun i => (y i).val β) l (𝓝 (x.val β))) : Tendsto y l (𝓝 x) :=
  tendsto_subtype_rng.2 (tendsto_pi_nhds.2 h)

/-- The complement of `A α` is dense. -/
theorem dense_compl_A (α : L) : Dense (A α)ᶜ := by
  intro x
  let y : OmegaOne → X := fun δ => ⟨fun β => min (x.val β) δ, x.property.min monotone_const⟩
  refine mem_closure_of_tendsto (f := y) (b := atTop) (tendsto_X fun β => ?_) ?_
  · by_cases h : x.val β = ⊤
    · simpa [y, h] using tendsto_coe_atTop
    · obtain ⟨s, hs⟩ := WithTop.ne_top_iff_exists.1 h
      have h := hs.symm
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop s] with δ hδ
      simp [y, h, WithTop.coe_le_coe.2 hδ]
  · refine Eventually.of_forall fun δ => ?_
    simp only [A, mem_compl_iff, mem_ofPred_eq, y]
    exact ne_top_of_le_ne_top WithTop.coe_ne_top (min_le_right _ _)

/-- The complement of `B ξ` is dense. -/
theorem dense_compl_B (ξ : OmegaOne) : Dense (B ξ)ᶜ := by
  intro x
  let z : L → X := fun β₀ => ⟨fun β => if β < β₀ then x.val β else ⊤, by
    intro β β' h
    by_cases h' : β' < β₀
    · simp [h', h.trans_lt h', x.property h]
    · simp [h']⟩
  refine mem_closure_of_tendsto (f := z) (b := atTop) (tendsto_X fun β => ?_) ?_
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop β] with β₀ hβ₀
    simp [z, hβ₀]
  · refine Eventually.of_forall fun β₀ => ?_
    simp only [B, mem_compl_iff, mem_ofPred_eq, not_forall, z]
    exact ⟨β₀, by simp⟩

/-- In a compact space, an open superset of the intersection of a directed family of closed
sets contains a member. -/
theorem exists_subset_of_iInter {Z ι : Type*} [TopologicalSpace Z] [CompactSpace Z]
    [Nonempty ι] (D : ι → Set Z) (hD : ∀ i, IsClosed (D i)) (hdir : Directed (· ⊇ ·) D)
    {G : Set Z} (hG : IsOpen G) (h : ⋂ i, D i ⊆ G) : ∃ i, D i ⊆ G := by
  obtain ⟨i, hi⟩ := hG.isClosed_compl.isCompact.elim_directed_family_closed D hD
    (disjoint_compl_left_iff_subset.2 h) hdir
  exact ⟨i, disjoint_compl_left_iff_subset.1 hi⟩

/-- `A α` is a P-set. -/
theorem isPSet_A (α : L) : IsPSet (A α) := by
  rw [isPSet_iff]
  intro G hG hAG
  let D : OmegaOne → Set X := fun γ => {x | (γ : T) ≤ x.val α}
  have hD : ∀ γ, IsClosed (D γ) := fun γ => isClosed_Ici.preimage (continuous_eval α)
  have hanti : Antitone D := fun γ γ' h x hx => (WithTop.coe_le_coe.2 h).trans hx
  have hinter : ⋂ γ, D γ = A α := by
    ext x
    simp only [mem_iInter, A, mem_ofPred_eq, D]
    refine ⟨fun h => ?_, fun h γ => by simp [h]⟩
    by_contra hne
    obtain ⟨s, hs⟩ := WithTop.ne_top_iff_exists.1 hne
    have := h (succ s)
    rw [← hs, WithTop.coe_le_coe] at this
    exact (Order.lt_succ s).not_ge this
  have := fun n => exists_subset_of_iInter D hD hanti.directed_ge (hG n) (hinter ▸ hAG n)
  choose γ hγ using this
  obtain ⟨g, -, hg⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ γ
  refine ⟨{x | (g : T) < x.val α}, isOpen_lt continuous_const (continuous_eval α), ?_, ?_⟩
  · intro x hx
    simp only [A, mem_ofPred_eq] at hx
    simp [hx]
  · intro x hx
    refine mem_iInter.2 fun n => hγ n ?_
    exact (WithTop.coe_le_coe.2 (hg n).le).trans hx.le

/-- `B ξ` is a P-set. -/
theorem isPSet_B (ξ : OmegaOne) : IsPSet (B ξ) := by
  rw [isPSet_iff]
  intro G hG hBG
  let E : L → Set X := fun β => {x | x.val β ≤ (ξ : T)}
  have hE : ∀ β, IsClosed (E β) := fun β => isClosed_Iic.preimage (continuous_eval β)
  have hEo : ∀ β, IsOpen (E β) := fun β => (isOpen_Iic_coe ξ).preimage (continuous_eval β)
  have hanti : Antitone E := fun β β' h x hx => (x.property h).trans hx
  have hinter : ⋂ β, E β = B ξ := by ext x; simp [B, E]
  have := fun n => exists_subset_of_iInter E hE hanti.directed_ge (hG n) (hinter ▸ hBG n)
  choose β hβ using this
  obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range β)
  refine ⟨E b, hEo b, hinter ▸ iInter_subset E b, ?_⟩
  exact subset_iInter fun n => (hanti (hb (mem_range_self n))).trans (hβ n)

/-- The sets `A α` and `B ξ` cover `X`. -/
theorem mem_A_or_B (x : X) : (∃ α, x ∈ A α) ∨ ∃ ξ, x ∈ B ξ := by
  by_contra hcon
  simp only [not_or, not_exists, A, B, mem_ofPred_eq, not_forall, not_le] at hcon
  obtain ⟨hA, hB⟩ := hcon
  choose f hf using hB
  obtain ⟨b, hb⟩ := bddAbove_range_omegaOne f
  obtain ⟨s, hs⟩ := WithTop.ne_top_iff_exists.1 (hA b)
  have := (hf s).trans_le (x.property (hb (mem_range_self s)))
  rw [← hs, WithTop.coe_lt_coe] at this
  exact lt_irrefl _ this

end MonotoneMaps

open MonotoneMaps in
/-- There is a nonempty compact Hausdorff space in which every point lies in a closed nowhere
dense P-set. -/
theorem exists_compact_pSet_cover :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ Nonempty X ∧
      ∀ x : X, ∃ A : Set X, IsClosed A ∧ IsNowhereDense A ∧ IsPSet A ∧ x ∈ A := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, ⟨⟨fun _ => ⊤, monotone_const⟩⟩,
    fun x => ?_⟩
  rcases mem_A_or_B x with ⟨α, h⟩ | ⟨ξ, h⟩
  · exact ⟨A α, isClosed_A α, (isClosed_A α).isNowhereDense_iff.2
      (interior_eq_empty_iff_dense_compl.2 (dense_compl_A α)), isPSet_A α, h⟩
  · exact ⟨B ξ, isClosed_B ξ, (isClosed_B ξ).isNowhereDense_iff.2
      (interior_eq_empty_iff_dense_compl.2 (dense_compl_B ξ)), isPSet_B ξ, h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0793
