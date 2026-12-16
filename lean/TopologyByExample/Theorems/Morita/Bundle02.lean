/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Separation.SeparatedNhds
public import TopologyByExample.Theorems.KappaDowker.Bundle01
public import TopologyByExample.Theorems.Morita.Bundle01

/-!
# `TopologyByExample.Theorems.Morita.Bundle02`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.Morita.Balogh.Cardinals
section _Consolidated_001

/-!
# Cardinal bookkeeping for Balogh's nonshrinking-cover spaces

Z. Balogh's construction of a normal Morita P-space with a nonshrinking `ω₁`-cover, for a cardinal
`κ ≥ ℵ₁`, has points `2 ^ κ × ω₁` and is built by a recursion of length `2 ^ (2 ^ κ)`. This file
proves the routine cardinal and ordinal facts used for that bookkeeping.

* `Col κ`, the initial ordinal of `2 ^ κ` as a well-ordered type (the columns), and `Stage κ`,
  the initial ordinal of `2 ^ (2 ^ κ)` (the stages). By König's theorem the cofinality of `2 ^ κ`
  exceeds `κ` and that of `2 ^ (2 ^ κ)` exceeds `2 ^ κ`, so every family of at most `κ` columns,
  and every family of at most `2 ^ κ` stages, is strictly bounded above.
* Recurrent enumerations: every nonempty type of size at most `2 ^ κ` (resp. `2 ^ (2 ^ κ)`) can
  be listed along the columns (resp. stages) so that each member occurs at arbitrarily late
  indices.
* The list of requests: the subsets of the columns and the members of any nonempty type `B` of
  size at most `2 ^ (2 ^ κ)` (in the construction, the binary covers of the points) can be listed
  together along the stages, every set of columns exactly once and every member of `B` at
  arbitrarily late stages.
* `#(Set (Col κ × Omega1)) = 2 ^ (2 ^ κ)`, and the same for pairs of such sets, and the bound
  `(2 ^ κ) ^ κ = 2 ^ κ` on sets of at most `κ` columns.

All of this needs only `ℵ₀ ≤ κ`. These are routine supporting facts, proved here for the
formalization of Balogh's paper.

The bounds `exists_toType_above_of_lt_cof` and `mk_Iio_ord_toType_lt` are re-exported from
`TopologyByExample.OpenProblems.Solutions.TbeOp0019.Cardinals`, and the proof of
`exists_recurrent_ord_toType` is adapted from
`TopologyByExample.OpenProblems.Solutions.TbeOp0381.Instance`.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1 (the list of requests and the control triples).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Cardinal Set

namespace TopologyByExample.Morita.Balogh

/-! ## Bounds in the index type of an ordinal -/

export KappaDowker (exists_toType_above_of_lt_cof mk_Iio_ord_toType_lt)

/-- If the initial ordinal of `c` has uncountable cofinality, then for every `a` an injective map
from `c.ord.ToType` to itself takes some value above `a`. -/
theorem exists_lt_of_injective {c : Cardinal.{0}} (hcof : ℵ₀ < c.ord.cof)
    {g : c.ord.ToType → c.ord.ToType} (hg : Function.Injective g) (a : c.ord.ToType) :
    ∃ i, a < g i := by
  by_contra! h
  obtain ⟨d, hd⟩ := exists_toType_above_of_lt_cof (ι := Unit)
    ((Cardinal.mk_le_aleph0 (α := Unit)).trans_lt hcof) fun _ ↦ a
  let g' : c.ord.ToType → Iio d := fun i ↦ ⟨g i, (h i).trans_lt (hd ())⟩
  have hg' : Function.Injective g' := fun i j hij ↦ hg (congrArg Subtype.val hij)
  have hc := Cardinal.mk_le_of_injective hg'
  rw [Cardinal.mk_ord_toType] at hc
  exact (mk_Iio_ord_toType_lt c d).not_ge hc

/-- A recurrent enumeration along the initial ordinal of `c`: every nonempty type of size at most
`c` can be listed so that each member occurs at arbitrarily late indices. -/
theorem exists_recurrent_ord_toType {c : Cardinal.{0}} (hc : ℵ₀ ≤ c) (hcof : ℵ₀ < c.ord.cof)
    (R : Type) [Nonempty R] (hR : #R ≤ c) :
    ∃ r : c.ord.ToType → R, ∀ a : c.ord.ToType, ∀ b : R, ∃ i, a < i ∧ r i = b := by
  have hcard : #(R × c.ord.ToType) = #c.ord.ToType := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_ord_toType]
    exact Cardinal.mul_eq_right hc hR (Cardinal.mk_ne_zero R)
  let e : R × c.ord.ToType ≃ c.ord.ToType := Classical.choice (Cardinal.eq.1 hcard)
  refine ⟨fun i ↦ (e.symm i).1, fun a b ↦ ?_⟩
  obtain ⟨i, hi⟩ := exists_lt_of_injective hcof (g := fun j ↦ e (b, j))
    (fun j k hjk ↦ (Prod.mk.inj (e.injective hjk)).2) a
  exact ⟨_, hi, by simp⟩

/-! ## Columns and stages -/

variable (κ : Cardinal.{0})

/-- The columns: the initial ordinal of `2 ^ κ`, as a well-ordered type. -/
abbrev Col : Type := ((2 : Cardinal.{0}) ^ κ).ord.ToType

/-- The stages: the initial ordinal of `2 ^ (2 ^ κ)`, as a well-ordered type. -/
abbrev Stage : Type := ((2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ).ord.ToType

/-- There are `2 ^ κ` columns. -/
theorem mk_col : #(Col κ) = 2 ^ κ := Cardinal.mk_ord_toType _

/-- There are `2 ^ (2 ^ κ)` stages. -/
theorem mk_stage : #(Stage κ) = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ :=
  Cardinal.mk_ord_toType _

variable {κ}

/-- König's theorem: the cofinality of `2 ^ κ` exceeds `κ`. -/
theorem lt_cof_col (hκ : ℵ₀ ≤ κ) : κ < ((2 : Cardinal.{0}) ^ κ).ord.cof :=
  Cardinal.lt_cof_ord_power hκ one_lt_two

/-- `ℵ₀ < 2 ^ κ`. -/
theorem aleph0_lt_two_power (hκ : ℵ₀ ≤ κ) : ℵ₀ < (2 : Cardinal.{0}) ^ κ :=
  hκ.trans_lt (Cardinal.cantor κ)

/-- `ℵ₁ ≤ 2 ^ κ`. -/
theorem aleph_one_le_two_power (hκ : ℵ₀ ≤ κ) : ℵ₁ ≤ (2 : Cardinal.{0}) ^ κ := by
  rw [← Cardinal.succ_aleph0]
  exact Order.succ_le_of_lt (aleph0_lt_two_power hκ)

/-- `ℵ₀ ≤ 2 ^ (2 ^ κ)`. -/
theorem aleph0_le_lam (hκ : ℵ₀ ≤ κ) : ℵ₀ ≤ (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ :=
  (aleph0_lt_two_power hκ).le.trans (Cardinal.cantor _).le

/-- König's theorem: the cofinality of `2 ^ (2 ^ κ)` exceeds `2 ^ κ`. -/
theorem lt_cof_stage (hκ : ℵ₀ ≤ κ) :
    (2 : Cardinal.{0}) ^ κ < ((2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ).ord.cof :=
  Cardinal.lt_cof_ord_power (aleph0_lt_two_power hκ).le one_lt_two

/-- The column type has uncountable cofinality. -/
theorem aleph0_lt_cof_col (hκ : ℵ₀ ≤ κ) : ℵ₀ < ((2 : Cardinal.{0}) ^ κ).ord.cof :=
  hκ.trans_lt (lt_cof_col hκ)

/-- The stage type has uncountable cofinality. -/
theorem aleph0_lt_cof_stage (hκ : ℵ₀ ≤ κ) :
    ℵ₀ < ((2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ).ord.cof :=
  (aleph0_lt_two_power hκ).trans (lt_cof_stage hκ)

/-- A family of at most `κ` columns is strictly bounded above. -/
theorem exists_col_above (hκ : ℵ₀ ≤ κ) {ι : Type} (hι : #ι ≤ κ) (f : ι → Col κ) :
    ∃ β : Col κ, ∀ i, f i < β :=
  exists_toType_above_of_lt_cof (hι.trans_lt (lt_cof_col hκ)) f

/-- A set of at most `κ` columns is strictly bounded above. -/
theorem exists_col_above_set (hκ : ℵ₀ ≤ κ) {s : Set (Col κ)} (hs : #s ≤ κ) :
    ∃ β : Col κ, ∀ γ ∈ s, γ < β := by
  obtain ⟨β, hβ⟩ := exists_col_above hκ hs Subtype.val
  exact ⟨β, fun γ hγ ↦ hβ ⟨γ, hγ⟩⟩

/-- A family of at most `2 ^ κ` stages is strictly bounded above. -/
theorem exists_stage_above (hκ : ℵ₀ ≤ κ) {ι : Type} (hι : #ι ≤ 2 ^ κ) (f : ι → Stage κ) :
    ∃ ξ : Stage κ, ∀ i, f i < ξ :=
  exists_toType_above_of_lt_cof (hι.trans_lt (lt_cof_stage hκ)) f

/-- A set of at most `2 ^ κ` stages is strictly bounded above. -/
theorem exists_stage_above_set (hκ : ℵ₀ ≤ κ) {s : Set (Stage κ)} (hs : #s ≤ 2 ^ κ) :
    ∃ ξ : Stage κ, ∀ η ∈ s, η < ξ := by
  obtain ⟨ξ, hξ⟩ := exists_stage_above hκ hs Subtype.val
  exact ⟨ξ, fun η hη ↦ hξ ⟨η, hη⟩⟩

/-- There is no last column. -/
theorem noMaxOrder_col (hκ : ℵ₀ ≤ κ) : NoMaxOrder (Col κ) :=
  ⟨fun a ↦ by
    obtain ⟨b, hb⟩ := exists_col_above hκ ((Cardinal.mk_le_aleph0 (α := Unit)).trans hκ)
      fun _ ↦ a
    exact ⟨b, hb ()⟩⟩

/-- There is no last stage. -/
theorem noMaxOrder_stage (hκ : ℵ₀ ≤ κ) : NoMaxOrder (Stage κ) :=
  ⟨fun a ↦ by
    obtain ⟨b, hb⟩ := exists_stage_above hκ
      ((Cardinal.mk_le_aleph0 (α := Unit)).trans (aleph0_lt_two_power hκ).le) fun _ ↦ a
    exact ⟨b, hb ()⟩⟩

/-! ## Recurrent enumerations -/

/-- A nonempty type of size at most `2 ^ κ` can be listed along the columns so that each member
occurs at arbitrarily late columns. -/
theorem exists_recurrent_col (hκ : ℵ₀ ≤ κ) (R : Type) [Nonempty R] (hR : #R ≤ 2 ^ κ) :
    ∃ r : Col κ → R, ∀ a : Col κ, ∀ b : R, ∃ i, a < i ∧ r i = b :=
  exists_recurrent_ord_toType (aleph0_lt_two_power hκ).le (aleph0_lt_cof_col hκ) R hR

/-- A nonempty type of size at most `2 ^ (2 ^ κ)` can be listed along the stages so that each
member occurs at arbitrarily late stages. -/
theorem exists_recurrent_stage (hκ : ℵ₀ ≤ κ) (R : Type) [Nonempty R]
    (hR : #R ≤ (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ) :
    ∃ r : Stage κ → R, ∀ a : Stage κ, ∀ b : R, ∃ i, a < i ∧ r i = b :=
  exists_recurrent_ord_toType (aleph0_le_lam hκ) (aleph0_lt_cof_stage hκ) R hR

/-- **The list of requests.** For a nonempty type `B` of size at most `2 ^ (2 ^ κ)` there is a
listing `S` of `Set (Col κ) ⊕ B` along the stages in which every set of columns occurs exactly
once and every member of `B` occurs at arbitrarily late stages. -/
theorem exists_request_list (hκ : ℵ₀ ≤ κ) (B : Type) [Nonempty B]
    (hB : #B ≤ (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ) :
    ∃ S : Stage κ → Set (Col κ) ⊕ B,
      (∀ Y : Set (Col κ), ∃! ξ, S ξ = .inl Y) ∧ ∀ (b : B) (a : Stage κ), ∃ ξ, a < ξ ∧ S ξ = .inr b
      := by
  have h0 := aleph0_le_lam hκ
  have hcard : #(Set (Col κ) ⊕ B × Stage κ) = #(Stage κ) := by
    rw [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_set, mk_stage, mk_col]
    simp only [Cardinal.lift_id]
    rw [Cardinal.mul_eq_right h0 hB (Cardinal.mk_ne_zero B), Cardinal.add_eq_self h0]
  let e : Stage κ ≃ Set (Col κ) ⊕ B × Stage κ := Classical.choice (Cardinal.eq.1 hcard.symm)
  let S : Stage κ → Set (Col κ) ⊕ B := fun ξ ↦ (e ξ).map id Prod.fst
  have hS (ξ : Stage κ) (Y : Set (Col κ)) : S ξ = .inl Y ↔ e ξ = .inl Y := by
    constructor
    · intro h
      rcases hξ : e ξ with Y' | ⟨b, η⟩
      · simpa [S, hξ] using h
      · simp [S, hξ] at h
    · intro h
      simp [S, h]
  refine ⟨S, fun Y ↦ ⟨e.symm (.inl Y), by simp [hS], fun ξ hξ ↦ ?_⟩, fun b a ↦ ?_⟩
  · rw [← (hS ξ Y).1 hξ, Equiv.symm_apply_apply]
  · obtain ⟨i, hi⟩ := exists_lt_of_injective (aleph0_lt_cof_stage hκ)
      (g := fun j ↦ e.symm (.inr (b, j)))
      (fun j k hjk ↦ (Prod.mk.inj (Sum.inr_injective (e.symm.injective hjk))).2) a
    exact ⟨_, hi, by simp [S]⟩

/-! ## Counting sets of points -/

/-- There are `2 ^ κ` points `Col κ × Omega1`. -/
theorem mk_col_prod_omega1 (hκ : ℵ₀ ≤ κ) : #(Col κ × Omega1) = 2 ^ κ := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_col, mk_omega1]
  exact Cardinal.mul_eq_left (aleph0_lt_two_power hκ).le (aleph_one_le_two_power hκ)
    (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one).ne'

/-- There are `2 ^ (2 ^ κ)` sets of points. -/
theorem mk_set_col_prod_omega1 (hκ : ℵ₀ ≤ κ) :
    #(Set (Col κ × Omega1)) = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ := by
  rw [Cardinal.mk_set, mk_col_prod_omega1 hκ]

/-- There are `2 ^ (2 ^ κ)` pairs of sets of points. -/
theorem mk_set_pair_col_prod_omega1 (hκ : ℵ₀ ≤ κ) :
    #(Set (Col κ × Omega1) × Set (Col κ × Omega1)) =
      (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ κ := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, mk_set_col_prod_omega1 hκ]
  exact Cardinal.mul_eq_self (aleph0_le_lam hκ)

/-- There are at most `2 ^ κ` sets of at most `κ` columns. -/
theorem mk_small_set_col_le (hκ : ℵ₀ ≤ κ) : #{s : Set (Col κ) // #s ≤ κ} ≤ 2 ^ κ := by
  refine (Cardinal.mk_bounded_set_le _ κ).trans_eq ?_
  rw [mk_col, max_eq_left (aleph0_lt_two_power hκ).le, ← Cardinal.power_mul,
    Cardinal.mul_eq_self hκ]

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Morita.Balogh.Omega1Top
section _Consolidated_002

/-!
# The order topology of `ω₁`

Z. Balogh's spaces are built on `2 ^ κ × ω₁`, and every open set traces on each column to a set
open in the order topology of `ω₁`. This file proves the facts about that topology which the
construction uses. They are routine supporting facts, proved here for the formalization of
Balogh's paper.

The topology is installed on `Omega1` as a **scoped** instance in the namespace
`TopologyByExample.Morita.Balogh`, so it is available in that namespace (and wherever the
namespace is opened) but does not put a global topology on the type
`(aleph 1).ord.ToType`. (The space built on `Col κ × Omega1` carries its own topology, not the
product one.)

* Countable sets are strictly bounded above, `ω₁` has no largest element, and every nonempty
  countable set has a least upper bound.
* `isLUB_mem_of_cofinal`: if `a` is the least upper bound of a nonempty set `s` and the members of
  `s` in a closed set `F` are cofinal in `s`, then `a ∈ F`.
* `exists_eq_univ_of_monotone` (countable compactness, in the form of Balogh's Lemma 2.3): if an
  increasing sequence of open sets covers `ω₁`, one of its members is all of `ω₁`.
* `bddAbove_or_bddAbove_of_disjoint`: of two disjoint closed subsets of `ω₁`, one is bounded.
* `isClopen_Iic`, `isClopen_Ioi`, `isClopen_Ioc`: closed initial segments, open final segments and
  half-open intervals are clopen. (Open initial segments `Iio μ` are open, but not closed when `μ`
  is a limit.)
* `exists_isClopen_between`: a bounded closed set inside an open set lies in a clopen set inside
  that open set.
* `exists_isClopen_shrink` (a form of strong zero-dimensionality, used in Balogh's
  construction): if a clopen set `Q` is covered by open sets `V₀` and `V₁`, there is a clopen
  `P ⊆ Q ∩ V₁` with `Q \ P ⊆ V₀`; thus `(Q \ P, P)` is a clopen partition of `Q` refining
  `(V₀, V₁)`.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1 (the column-by-column construction) and Lemma 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

/-- The order topology on `Omega1` (scoped to this namespace). -/
scoped instance : TopologicalSpace Omega1 := Preorder.topology Omega1

/-- `Omega1` carries the order topology. -/
scoped instance : OrderTopology Omega1 := ⟨rfl⟩

/-! ## Bounds -/

/-- The initial ordinal of `ℵ₁` has uncountable cofinality. -/
theorem aleph0_lt_cof_omega1 : ℵ₀ < (Cardinal.aleph.{0} 1).ord.cof := by
  rw [Cardinal.isRegular_aleph_one.cof_ord]
  exact Cardinal.aleph0_lt_aleph_one

/-- A countable subset of `Omega1` is strictly bounded above. -/
theorem exists_gt_of_countable {s : Set Omega1} (hs : s.Countable) : ∃ a, ∀ x ∈ s, x < a := by
  obtain ⟨a, ha⟩ := exists_toType_above_of_lt_cof (ι := s)
    ((Cardinal.le_aleph0_iff_set_countable.2 hs).trans_lt aleph0_lt_cof_omega1) Subtype.val
  exact ⟨a, fun x hx ↦ ha ⟨x, hx⟩⟩

/-- `Omega1` has no largest element. -/
instance : NoMaxOrder Omega1 :=
  ⟨fun a ↦ by
    obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_singleton a)
    exact ⟨b, hb a rfl⟩⟩

/-- `Omega1` is nonempty. -/
instance : Nonempty Omega1 := by
  rw [← Cardinal.mk_ne_zero_iff, mk_omega1]
  exact (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one).ne'

attribute [local instance] WellFoundedLT.toOrderBot
  WellFoundedLT.conditionallyCompleteLinearOrderBot

/-- A nonempty countable subset of `Omega1` has a least upper bound. -/
theorem exists_isLUB_of_countable {s : Set Omega1} (hs : s.Countable) (hne : s.Nonempty) :
    ∃ a, IsLUB s a := by
  obtain ⟨b, hb⟩ := exists_gt_of_countable hs
  exact ⟨sSup s, isLUB_csSup hne ⟨b, fun x hx ↦ (hb x hx).le⟩⟩

/-- If `a` is the least upper bound of a nonempty set `s` and the members of `s` lying in a closed
set `F` are cofinal in `s`, then `a ∈ F`. -/
theorem isLUB_mem_of_cofinal {s F : Set Omega1} {a : Omega1} (ha : IsLUB s a) (hne : s.Nonempty)
    (hF : IsClosed F) (hcof : ∀ x ∈ s, ∃ y ∈ s ∩ F, x ≤ y) : a ∈ F := by
  have hlub : IsLUB (s ∩ F) a := by
    refine ⟨fun x hx ↦ ha.1 hx.1, fun b hb ↦ ha.2 fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hxy⟩ := hcof x hx
    exact hxy.trans (hb hy)
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy, -⟩ := hcof x hx
  exact hF.closure_subset_iff.2 inter_subset_right (hlub.mem_closure ⟨y, hy⟩)

/-! ## Countable compactness -/

/-- **Countable compactness of `ω₁`** (the form used in Balogh's Lemma 2.3): if an increasing
sequence of open sets covers `Omega1`, one of its members is all of `Omega1`. -/
theorem exists_eq_univ_of_monotone {V : ℕ → Set Omega1} (hV : ∀ n, IsOpen (V n))
    (hmono : Monotone V) (hcov : ⋃ n, V n = univ) : ∃ n, V n = univ := by
  by_contra! h
  have hne (n : ℕ) : ((V n)ᶜ).Nonempty := by
    rw [nonempty_compl]
    exact h n
  let f : ℕ → Omega1 := fun n ↦ sInf (V n)ᶜ
  have hf (n : ℕ) : f n ∈ (V n)ᶜ := csInf_mem (hne n)
  have hfm : Monotone f := fun m n hmn ↦
    csInf_le_csInf (OrderBot.bddBelow _) (hne n) (compl_subset_compl.2 (hmono hmn))
  obtain ⟨a, ha⟩ := exists_isLUB_of_countable (countable_range f) (range_nonempty f)
  have hmem (n : ℕ) : a ∈ (V n)ᶜ := by
    refine isLUB_mem_of_cofinal ha (range_nonempty f) (hV n).isClosed_compl ?_
    rintro _ ⟨k, rfl⟩
    exact ⟨f (max k n), ⟨mem_range_self _, compl_subset_compl.2 (hmono (le_max_right k n))
      (hf _)⟩, hfm (le_max_left k n)⟩
  have ha' : a ∈ ⋃ n, V n := hcov ▸ mem_univ a
  obtain ⟨n, hn⟩ := mem_iUnion.1 ha'
  exact hmem n hn

/-- Of two disjoint closed subsets of `Omega1`, one is bounded above. -/
theorem bddAbove_or_bddAbove_of_disjoint {F G : Set Omega1} (hF : IsClosed F) (hG : IsClosed G)
    (hFG : Disjoint F G) : BddAbove F ∨ BddAbove G := by
  by_contra! h
  obtain ⟨hF', hG'⟩ := h
  choose pF hpF hpF' using not_bddAbove_iff.1 hF'
  choose pG hpG hpG' using not_bddAbove_iff.1 hG'
  let g : ℕ → Omega1 := fun n ↦ Nat.rec (pF (Classical.arbitrary Omega1))
    (fun _ x ↦ pF (pG x)) n
  have hg (n : ℕ) : g (n + 1) = pF (pG (g n)) := rfl
  have hgF (n : ℕ) : g n ∈ F := by
    cases n with
    | zero => exact hpF _
    | succ n => rw [hg]; exact hpF _
  let s : Set Omega1 := range g ∪ range (pG ∘ g)
  have hs : s.Countable := (countable_range g).union (countable_range _)
  have hsne : s.Nonempty := ⟨g 0, Or.inl (mem_range_self 0)⟩
  obtain ⟨a, ha⟩ := exists_isLUB_of_countable hs hsne
  have haF : a ∈ F := by
    refine isLUB_mem_of_cofinal ha hsne hF ?_
    rintro _ (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨g n, ⟨Or.inl (mem_range_self n), hgF n⟩, le_rfl⟩
    · refine ⟨g (n + 1), ⟨Or.inl ⟨n + 1, rfl⟩, hgF (n + 1)⟩, ?_⟩
      rw [hg]
      exact (hpF' _).le
  have haG : a ∈ G := by
    refine isLUB_mem_of_cofinal ha hsne hG ?_
    rintro _ (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨pG (g n), ⟨Or.inr (mem_range_self n), hpG _⟩, (hpG' _).le⟩
    · refine ⟨pG (g (n + 1)), ⟨Or.inr ⟨n + 1, rfl⟩, hpG _⟩, ?_⟩
      rw [hg]
      exact ((hpF' _).trans (hpG' _)).le
  exact disjoint_left.1 hFG haF haG

/-! ## Clopen intervals -/

/-- A closed initial segment `Iic μ` is clopen. -/
theorem isClopen_Iic (μ : Omega1) : IsClopen (Iic μ) :=
  ⟨isClosed_Iic, Order.Iio_succ μ ▸ isOpen_Iio⟩

/-- An open final segment `Ioi μ` is clopen. -/
theorem isClopen_Ioi (μ : Omega1) : IsClopen (Ioi μ) := by
  rw [← compl_Iic]
  exact (isClopen_Iic μ).compl

/-- A half-open interval `Ioc a b` is clopen. -/
theorem isClopen_Ioc (a b : Omega1) : IsClopen (Ioc a b) := by
  rw [← Ioi_inter_Iic]
  exact (isClopen_Ioi a).inter (isClopen_Iic b)

/-- An open initial segment `Iio μ` is open. -/
theorem isOpen_Iio' (μ : Omega1) : IsOpen (Iio μ) := isOpen_Iio

/-- Every point of an open set `W` has a clopen neighbourhood inside `W`. -/
theorem exists_isClopen_mem_subset {x : Omega1} {W : Set Omega1} (hW : IsOpen W) (hx : x ∈ W) :
    ∃ N, IsClopen N ∧ x ∈ N ∧ N ⊆ W := by
  by_cases hmin : ∃ l, l < x
  · obtain ⟨l, hlx, hl⟩ := exists_Ioc_subset_of_mem_nhds (hW.mem_nhds hx) hmin
    exact ⟨Ioc l x, isClopen_Ioc l x, right_mem_Ioc.2 hlx, hl⟩
  · simp only [not_exists, not_lt] at hmin
    refine ⟨Iic x, isClopen_Iic x, mem_Iic.2 le_rfl, fun y hy ↦ ?_⟩
    rwa [le_antisymm hy (hmin y)]

/-- A bounded closed set `F` inside an open set `W` lies in a clopen set inside `W`. -/
theorem exists_isClopen_between {F W : Set Omega1} (hF : IsClosed F) (hbdd : BddAbove F)
    (hW : IsOpen W) (hFW : F ⊆ W) : ∃ P, IsClopen P ∧ F ⊆ P ∧ P ⊆ W := by
  classical
  obtain ⟨δ, hδ⟩ := hbdd
  have hK : IsCompact F := (isCompact_Icc (a := ⊥) (b := δ)).of_isClosed_subset hF
    fun x hx ↦ ⟨bot_le, hδ hx⟩
  choose N hN using fun x : F ↦ exists_isClopen_mem_subset hW (hFW x.property)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : F ↦ N x) (fun x ↦ (hN x).1.isOpen)
    fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, (hN ⟨x, hx⟩).2.1⟩
  refine ⟨⋃ i ∈ t, N i, isClopen_biUnion_finset fun i _ ↦ (hN i).1, ht, ?_⟩
  exact iUnion₂_subset fun i _ ↦ (hN i).2.2

/-! ## Clopen shrinkings of binary covers -/

/-- **Clopen shrinking of a binary cover**, as used in Balogh's construction. If a clopen set
`Q` is covered by open sets `V₀` and `V₁`, there is a clopen set `P ⊆ Q ∩ V₁` with `Q \ P ⊆ V₀`;
thus `Q \ P` and `P` form a clopen partition of `Q` refining `(V₀, V₁)`. -/
theorem exists_isClopen_shrink {Q V₀ V₁ : Set Omega1} (hQ : IsClopen Q) (h₀ : IsOpen V₀)
    (h₁ : IsOpen V₁) (hcov : Q ⊆ V₀ ∪ V₁) : ∃ P, IsClopen P ∧ P ⊆ Q ∩ V₁ ∧ Q \ P ⊆ V₀ := by
  have hdisj : Disjoint (Q \ V₁) (Q \ V₀) := by
    refine disjoint_left.2 fun x hx hx' ↦ ?_
    rcases hcov hx.1 with h | h
    exacts [hx'.2 h, hx.2 h]
  rcases bddAbove_or_bddAbove_of_disjoint (hQ.isClosed.sdiff h₁) (hQ.isClosed.sdiff h₀) hdisj
    with hb | hb
  · obtain ⟨P, hP, hFP, hPW⟩ := exists_isClopen_between (hQ.isClosed.sdiff h₁) hb
      (hQ.isOpen.inter h₀) fun x hx ↦ ⟨hx.1, (hcov hx.1).resolve_right hx.2⟩
    refine ⟨Q \ P, hQ.diff hP, fun x hx ↦ ⟨hx.1, ?_⟩, fun x hx ↦ ?_⟩
    · by_contra h
      exact hx.2 (hFP ⟨hx.1, h⟩)
    · by_contra h
      exact hx.2 ⟨hx.1, fun hP' ↦ h (hPW hP').2⟩
  · obtain ⟨P, hP, hFP, hPW⟩ := exists_isClopen_between (hQ.isClosed.sdiff h₀) hb
      (hQ.isOpen.inter h₁) fun x hx ↦ ⟨hx.1, (hcov hx.1).resolve_left hx.2⟩
    refine ⟨P, hP, hPW, fun x hx ↦ ?_⟩
    by_contra h
    exact hx.2 (hFP ⟨hx.1, h⟩)

/-- **Clopen shrinking of a binary cover of `ω₁`**: if open sets `V₀` and `V₁` cover `Omega1`,
there is a clopen set `P ⊆ V₁` whose complement lies in `V₀`. -/
theorem exists_isClopen_shrink_univ {V₀ V₁ : Set Omega1} (h₀ : IsOpen V₀) (h₁ : IsOpen V₁)
    (hcov : V₀ ∪ V₁ = univ) : ∃ P, IsClopen P ∧ P ⊆ V₁ ∧ Pᶜ ⊆ V₀ := by
  obtain ⟨P, hP, hP₁, hP₀⟩ := exists_isClopen_shrink isClopen_univ h₀ h₁ hcov.ge
  exact ⟨P, hP, fun x hx ↦ (hP₁ hx).2, fun x hx ↦ hP₀ ⟨mem_univ x, hx⟩⟩

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Morita.Balogh.MoritaPAbstract
section _Consolidated_003

/-!
# A criterion for Morita P-spaces on `C × ω₁` (Balogh's Lemma 2.3)

Let `C` be a set and let `t` be a topology on `C × ω₁`; it need not be the product topology (no
topology on `C` is assumed). Suppose that

* (orderly) for every `t`-open set `U` and every `c : C`, the column trace
  `{μ | (c, μ) ∈ U}` is open in the order topology of `ω₁`, and
* (Gδ) for every `Y ⊆ C`, the set `Y × ω₁` is the intersection of countably many `t`-open sets.

Then `(C × ω₁, t)` is a Morita P-space (`isMoritaPSpace_of_orderly_of_isGδ`).

The proof follows Z. Balogh's proof of Lemma 2.3. Given an increasing family `U σ` of open sets
indexed by finite sequences, put `Y σ := {c | {c} × ω₁ ⊆ U σ}`. Applying (Gδ) to the complement
of `Y σ` writes `Y σ × ω₁` as a countable union of closed sets `K σ j`. Then
`F σ := ⋃ {K τ j | τ a prefix of σ, j ≤ |σ|}` is a finite union of closed sets, hence closed,
and lies in `U σ` by monotonicity. If the sets `U (ψ ↾ n)` cover the space, then on each column
`{c} × ω₁` they trace an increasing sequence of open sets covering `ω₁`; by countable compactness
of `ω₁` (`exists_eq_univ_of_monotone` in `Balogh.Omega1Top`) one of them is the whole column,
and the sets `F (ψ ↾ n)` then cover the column too. This is a routine abstraction of the
published argument, not a new result.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Definition 2.2 and Lemma 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Morita.Balogh

/-- The initial segments of an infinite sequence increase in the prefix order. -/
theorem ofFn_isPrefix_ofFn {I : Type} (ψ : ℕ → I) {n m : ℕ} (h : n ≤ m) :
    (List.ofFn fun i : Fin n => ψ i) <+: List.ofFn fun i : Fin m => ψ i := by
  induction m, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ m _ ih =>
    refine ih.trans ?_
    rw [List.ofFn_succ', List.concat_eq_append]
    exact List.prefix_append _ _

/-- **Balogh's Lemma 2.3, abstract form.** Let `t` be a topology on `C × ω₁` (not necessarily the
product topology) such that every `t`-open set traces on each column `{c} × ω₁` to a set open in
the order topology of `ω₁`, and such that `Y × ω₁` is a countable intersection of `t`-open sets
for every `Y ⊆ C`. Then `(C × ω₁, t)` is a Morita P-space. -/
theorem isMoritaPSpace_of_orderly_of_isGδ {C : Type} (t : TopologicalSpace (C × Omega1))
    (horderly : ∀ U : Set (C × Omega1), IsOpen[t] U → ∀ c : C, IsOpen {μ | (c, μ) ∈ U})
    (hGδ : ∀ Y : Set C, ∃ G : ℕ → Set (C × Omega1),
      (∀ n, IsOpen[t] (G n)) ∧ ⋂ n, G n = Y ×ˢ univ) :
    @IsMoritaPSpace (C × Omega1) t := by
  intro I U hU hmono
  -- `Y σ`: the columns contained in `U σ`.
  set Y : List I → Set C := fun σ ↦ {c | ∀ μ, (c, μ) ∈ U σ} with hY
  -- Each `Y σ × ω₁` is a countable union of closed sets.
  have hK : ∀ σ, ∃ K : ℕ → Set (C × Omega1),
      (∀ j, IsClosed[t] (K j)) ∧ ⋃ j, K j = Y σ ×ˢ univ := by
    intro σ
    obtain ⟨G, hGo, hG⟩ := hGδ (Y σ)ᶜ
    refine ⟨fun j ↦ (G j)ᶜ, fun j ↦ @IsOpen.isClosed_compl _ t _ (hGo j), ?_⟩
    rw [← compl_iInter, hG]
    ext ⟨c, μ⟩
    simp
  choose K hKc hKU using hK
  have hKsub : ∀ σ j, K σ j ⊆ U σ := by
    intro σ j x hx
    have hx' : x ∈ Y σ ×ˢ univ := hKU σ ▸ mem_iUnion.2 ⟨j, hx⟩
    exact hx'.1 x.2
  refine ⟨fun σ ↦ ⋃ τ ∈ {τ | τ <+: σ}, ⋃ j ∈ Iic σ.length, K τ j, fun σ ↦ ⟨?_, ?_⟩, ?_⟩
  · -- `F σ` is a finite union of closed sets.
    have hfin : {τ | τ <+: σ}.Finite :=
      σ.inits.finite_toSet.subset fun τ h ↦ (List.mem_inits τ σ).2 h
    exact @Set.Finite.isClosed_biUnion _ _ t _ _ hfin fun τ _ ↦
      @Set.Finite.isClosed_biUnion _ _ t _ _ (finite_Iic _) fun j _ ↦ hKc τ j
  · -- `F σ ⊆ U σ` by monotonicity.
    simp only [iUnion_subset_iff]
    intro τ hτ j _
    exact (hKsub τ j).trans (hmono τ σ hτ)
  · -- The covering property, via countable compactness of each column.
    intro ψ hcov
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨c, μ⟩ := x
    set V : ℕ → Set Omega1 := fun n ↦ {ν | (c, ν) ∈ U (List.ofFn fun i : Fin n => ψ i)}
    have hVo : ∀ n, IsOpen (V n) := fun n ↦ horderly _ (hU _) c
    have hVm : Monotone V := fun n m h ν hν ↦ hmono _ _ (ofFn_isPrefix_ofFn ψ h) hν
    have hVc : ⋃ n, V n = univ := by
      refine eq_univ_of_forall fun ν ↦ ?_
      have : (c, ν) ∈ ⋃ n, U (List.ofFn fun i : Fin n => ψ i) := hcov ▸ mem_univ _
      simpa [V] using this
    obtain ⟨m, hm⟩ := exists_eq_univ_of_monotone hVo hVm hVc
    have hcY : c ∈ Y (List.ofFn fun i : Fin m => ψ i) := fun ν ↦ by
      have : ν ∈ V m := hm ▸ mem_univ ν
      exact this
    have hxK : (c, μ) ∈ ⋃ j, K (List.ofFn fun i : Fin m => ψ i) j := by
      rw [hKU]
      exact ⟨hcY, mem_univ _⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 hxK
    refine mem_iUnion.2 ⟨max j m, ?_⟩
    simp only [mem_iUnion, mem_ofPred_eq, mem_Iic, List.length_ofFn]
    exact ⟨_, ofFn_isPrefix_ofFn ψ (le_max_right j m), j, le_max_left j m, hj⟩

end TopologyByExample.Morita.Balogh

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.Morita.Balogh.Setup
section _Consolidated_004

/-!
# Balogh's nonshrinking-cover spaces: the construction

For a cardinal `κ ≥ ℵ₁`, Z. Balogh builds a topology on the set `2 ^ κ × ω₁` (here
`Pt κ = Col κ × Omega1`) by a recursion of length `2 ^ (2 ^ κ)`. This file gives the definitions;
the construction follows the paper (§1–2), with the bookkeeping filled in by us. Nothing here is
claimed as new.

* `Request κ`: a set of columns, or a pair of sets of points (a candidate binary cover).
  `req : Stage κ → Request κ` lists every set of columns exactly once and every pair at
  arbitrarily late stages (the specification is proved in `Balogh.Ctrl`).
* `CtrlData κ`, `CtrlData.Valid`: the control triples `(A, D, u)` of the paper, conditions
  (C1)–(C5), with `A = A0 × ω₁` and `u x = ∅` meaning that `x` is not in the domain of `u`.
  `ctrl : Col κ → CtrlData κ` lists every control triple at arbitrarily late columns (proved in
  `Balogh.Ctrl`).
* `side c : Pt κ → Bool`, defined by well-founded recursion on the column, and the pieces
  `piece c b = {x | side c x = b}`: the partition serving the binary cover `c` (Case 1 of the
  paper, Subcases 1.1–1.3). This partition depends only on the cover, not on the stage at which
  it is served, so it is defined outside the recursion on stages. The clopen shrinkings
  (`exists_isClopen_shrink`) are fixed once and for all (`shrinkIn`).
* `gdelta Y n`, `gset Y n = gdelta Y n × ω₁`: the decreasing sequence of Case 2, in closed form.
* `Served`: the stages of Case 1, by well-founded recursion on the stages: `ξ` is served iff the
  request at `ξ` is a binary cover of the points whose members are open in the topology `topBelow ξ`
  generated by `base0`, the pieces of the served stages below `ξ` and the sets `gset` of all
  set-of-columns stages below `ξ`, and no earlier served stage carries the same request. When
  these conditions fail at a cover stage, nothing is added at that stage.
* `baloghTop κ`, the topology generated by all of these, and the type synonym `BaloghX κ`
  carrying it.

The topology on `Omega1` is the scoped order topology of `Balogh.Omega1Top`.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1 (the construction) and §2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

variable (κ : Cardinal.{0})

/-- The points: pairs of a column and a countable ordinal. -/
abbrev Pt : Type := Col κ × Omega1

/-- A pair of sets of points (a candidate binary cover, first member `c.1`, second `c.2`). -/
abbrev Cover : Type := Set (Pt κ) × Set (Pt κ)

/-- A request: a set of columns (`Sum.inl`) or a pair of sets of points (`Sum.inr`). -/
abbrev Request : Type := Set (Col κ) ⊕ Cover κ

/-- An item of a control function: a pair of sets of points, or a set of columns with an index. -/
abbrev Item : Type := Cover κ ⊕ (Set (Col κ) × ℕ)

variable {κ}

/-- The member of a pair with index `b` (`false ↦ c.1`, `true ↦ c.2`). -/
def coverPart (c : Cover κ) : Bool → Set (Pt κ)
  | false => c.1
  | true => c.2

/-- The union of whole columns over a set of columns. -/
def cyl (A0 : Set (Col κ)) : Set (Pt κ) := A0 ×ˢ univ

/-- The trace of a pair on the columns `A0`. -/
def traceCover (A0 : Set (Col κ)) (c : Cover κ) : Cover κ := (c.1 ∩ cyl A0, c.2 ∩ cyl A0)

/-- The restriction `S↾A` of a request to `A = A0 × ω₁`. -/
def reqTrace (A0 : Set (Col κ)) : Request κ → Request κ :=
  Sum.map (· ∩ A0) (traceCover A0)

/-- The kernel of an item: a pair is itself, a set of columns with an index is the set. -/
def Item.kernel : Item κ → Request κ
  | .inl c => .inr c
  | .inr p => .inl p.1

/-- `c` is a binary cover of `A`: both members lie in `A` and their union is `A`. -/
def IsCoverOf (A : Set (Pt κ)) (c : Cover κ) : Prop := c.1 ⊆ A ∧ c.2 ⊆ A ∧ c.1 ∪ c.2 = A

variable (κ) in
/-- The data of a control triple `(A, D, u)`, with `A = A0 × ω₁`. -/
structure CtrlData where
  /-- The columns of `A`. -/
  A0 : Set (Col κ)
  /-- The set `D` of binary covers of `A`. -/
  D : Set (Cover κ)
  /-- The function `u`; `u x = ∅` means that `x` is not in its domain. -/
  u : Pt κ → Set (Item κ)

namespace CtrlData

/-- The set `A = A0 × ω₁`. -/
def A (t : CtrlData κ) : Set (Pt κ) := cyl t.A0

/-- The kernels `u⁰(x)` of the items of `u x`. -/
def u0 (t : CtrlData κ) (x : Pt κ) : Set (Request κ) := Item.kernel '' t.u x

/-- Conditions (C1)–(C5) of a control triple. -/
structure Valid (t : CtrlData κ) : Prop where
  /-- (C1) `A0` has `κ` columns. -/
  card_A0 : #t.A0 = κ
  /-- (C2) `D` has at most `κ` members. -/
  card_D : #t.D ≤ κ
  /-- (C2) Each member of `D` is a binary cover of `A`. -/
  D_cover : ∀ c ∈ t.D, IsCoverOf t.A c
  /-- (C3) The domain of `u` lies in `A`. -/
  u_supp : ∀ x, x ∉ t.A → t.u x = ∅
  /-- (C4) Each `u x` is finite. -/
  u_finite : ∀ x, (t.u x).Finite
  /-- (C4) The pairs in each `u x` are binary covers of `A`. -/
  item_cover : ∀ x c, Sum.inl c ∈ t.u x → IsCoverOf t.A c
  /-- (C4) The sets of columns in each `u x` lie in `A0`. -/
  item_cols : ∀ x E n, Sum.inr (E, n) ∈ t.u x → E ⊆ t.A0
  /-- (C5) The kernels at different points are disjoint. -/
  u0_disjoint : ∀ x y, x ≠ y → Disjoint (t.u0 x) (t.u0 y)
  /-- (C5) The kernels are disjoint from `D`. -/
  u0_disjoint_D : ∀ x, Disjoint (t.u0 x) (Sum.inr '' t.D)

end CtrlData

instance : Nonempty (CtrlData κ) := ⟨⟨∅, ∅, fun _ ↦ ∅⟩⟩

variable (κ) in
/-- The list of control triples along the columns: every valid triple occurs at arbitrarily late
columns (`ctrl_recurrent`). -/
def ctrl : Col κ → CtrlData κ :=
  Classical.epsilon fun r : Col κ → CtrlData κ ↦
    ∀ (a : Col κ) (t : CtrlData κ), t.Valid → ∃ i, a < i ∧ r i = t

variable (κ) in
/-- The list of requests along the stages: every set of columns exactly once, every pair at
arbitrarily late stages (`req_inl_existsUnique`, `req_inr_frequently`). -/
def req : Stage κ → Request κ :=
  Classical.epsilon fun S : Stage κ → Request κ ↦
    (∀ Y : Set (Col κ), ∃! ξ, S ξ = .inl Y) ∧
      ∀ (c : Cover κ) (a : Stage κ), ∃ ξ, a < ξ ∧ S ξ = .inr c

/-! ## Shrinkings in a column -/

open Classical in
/-- A fixed clopen shrinking (`exists_isClopen_shrink`): when `Q` is clopen, `V₀`, `V₁` are open
and cover `Q`, a clopen `P ⊆ Q ∩ V₁` with `Q \ P ⊆ V₀`; otherwise the fallback `Q \ V₀`. -/
def shrinkIn (Q V₀ V₁ : Set Omega1) : Set Omega1 :=
  if h : IsClopen Q ∧ IsOpen V₀ ∧ IsOpen V₁ ∧ Q ⊆ V₀ ∪ V₁ then
    (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose
  else Q \ V₀

theorem shrinkIn_subset {Q V₀ V₁ : Set Omega1} (hcov : Q ⊆ V₀ ∪ V₁) :
    shrinkIn Q V₀ V₁ ⊆ Q ∩ V₁ := by
  unfold shrinkIn
  split_ifs with h
  · exact (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose_spec.2.1
  · exact fun x hx ↦ ⟨hx.1, (hcov hx.1).resolve_left hx.2⟩

theorem diff_shrinkIn_subset (Q V₀ V₁ : Set Omega1) : Q \ shrinkIn Q V₀ V₁ ⊆ V₀ := by
  unfold shrinkIn
  split_ifs with h
  · exact (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose_spec.2.2
  · intro x hx
    by_contra h'
    exact hx.2 ⟨hx.1, h'⟩

theorem isClopen_shrinkIn {Q V₀ V₁ : Set Omega1} (hQ : IsClopen Q) (h₀ : IsOpen V₀)
    (h₁ : IsOpen V₁) (hcov : Q ⊆ V₀ ∪ V₁) : IsClopen (shrinkIn Q V₀ V₁) := by
  unfold shrinkIn
  split_ifs with h
  · exact (exists_isClopen_shrink h.1 h.2.1 h.2.2.1 h.2.2.2).choose_spec.1
  · exact absurd ⟨hQ, h₀, h₁, hcov⟩ h

/-! ## The partition serving a binary cover -/

/-- The section of a set of points at column `β`. -/
def sec (s : Set (Pt κ)) (β : Col κ) : Set Omega1 := {μ | (β, μ) ∈ s}

open Classical in
/-- The default side in column `β` (Subcases 1.1.b, 1.2.b, 1.3): a fixed clopen shrinking of the
traces of the two members on the column. -/
def dfltCol (c : Cover κ) (β : Col κ) (ν : Omega1) : Bool :=
  decide (ν ∈ shrinkIn univ (sec c.1 β) (sec c.2 β))

open Classical in
/-- The side in column `β` in Subcase 1.2.a, extending side `i` of the point at height `μ`:
the points of height `≤ μ` get side `i`, the rest a fixed clopen shrinking of `(μ, ω₁)`. -/
def extCol (c : Cover κ) (β : Col κ) (μ : Omega1) (i : Bool) (ν : Omega1) : Bool :=
  if ν ≤ μ then i else decide (ν ∈ shrinkIn (Ioi μ) (sec c.1 β) (sec c.2 β))

open Classical in
/-- One step of the column recursion defining the partition serving the cover `c`: the sides of
the points of column `β`, given the sides `rec` in the earlier columns. -/
def colStep (c : Cover κ) (β : Col κ) (rec : ∀ α, α < β → Omega1 → Bool) : Omega1 → Bool :=
  if traceCover (ctrl κ β).A0 c ∈ (ctrl κ β).D then
    -- Subcase 1.1
    if sec c.1 β = univ then fun _ ↦ false
    else if sec c.2 β = univ then fun _ ↦ true
    else dfltCol c β
  else if h : ∃ x, Sum.inl (traceCover (ctrl κ β).A0 c) ∈ (ctrl κ β).u x then
    -- Subcase 1.2
    if hα : h.choose.1 < β then
      if Iic h.choose.2 ⊆ sec (coverPart c (rec _ hα h.choose.2)) β then
        extCol c β h.choose.2 (rec _ hα h.choose.2)
      else dfltCol c β
    else dfltCol c β
  else dfltCol c β

/-- The side (`false`: first piece, `true`: second piece) of a point in the partition serving the
cover `c`, by well-founded recursion on the column. -/
def side (c : Cover κ) (x : Pt κ) : Bool :=
  wellFounded_lt.fix (C := fun _ ↦ Omega1 → Bool) (colStep c) x.1 x.2

theorem side_eq (c : Cover κ) (β : Col κ) (μ : Omega1) :
    side c (β, μ) = colStep c β (fun α _ ν ↦ side c (α, ν)) μ := by
  unfold side
  rw [WellFounded.fix_eq]

/-- The piece with index `b` of the partition serving `c`. -/
def piece (c : Cover κ) (b : Bool) : Set (Pt κ) := {x | side c x = b}

/-! ## The decreasing sequences of Case 2 -/

/-- The indices `m` with `(Y ∩ A0, m)` among the items of the control triple at column `β`. -/
def gIdx (Y : Set (Col κ)) (β : Col κ) : Set ℕ :=
  {m | ∃ x, Sum.inr (Y ∩ (ctrl κ β).A0, m) ∈ (ctrl κ β).u x}

/-- The columns of the `n`th set of Case 2 for the set of columns `Y`: the members of `Y`, and
the columns `β` (Subcase 2.1) for which some index `m ≥ n` occurs in `gIdx Y β`, provided these
indices are bounded (they are, for a valid control triple). -/
def gdelta (Y : Set (Col κ)) (n : ℕ) : Set (Col κ) :=
  {β | β ∈ Y ∨ (BddAbove (gIdx Y β) ∧ ∃ m ∈ gIdx Y β, n ≤ m)}

/-- The `n`th set `G^n = Y^n × ω₁` of Case 2. -/
def gset (Y : Set (Col κ)) (n : ℕ) : Set (Pt κ) := cyl (gdelta Y n)

/-! ## The subbase and the recursion on stages -/

/-- The row prefix `W μ = 2 ^ κ × μ`. -/
def Wset (μ : Omega1) : Set (Pt κ) := {x | x.2 < μ}

/-- The initial subbase: the row prefixes and the complements of points. -/
def base0 : Set (Set (Pt κ)) := range Wset ∪ range fun x : Pt κ ↦ ({x}ᶜ : Set (Pt κ))

/-- The two pieces of the partition serving `c`. -/
def coverPieces (c : Cover κ) : Set (Set (Pt κ)) := {piece c false, piece c true}

/-- The pieces for the request at stage `ξ` (empty if it is a set of columns). -/
def reqPieces (ξ : Stage κ) : Set (Set (Pt κ)) := Sum.elim (fun _ ↦ ∅) coverPieces (req κ ξ)

/-- The sets `gset Y n` for the request at stage `ξ` (empty if it is a pair). -/
def reqG (ξ : Stage κ) : Set (Set (Pt κ)) := Sum.elim (fun Y ↦ range (gset Y)) (fun _ ↦ ∅)
  (req κ ξ)

/-- The sets added at stage `η`, given the predicate `A` of served stages. -/
def stageSets (A : Stage κ → Prop) (η : Stage κ) : Set (Set (Pt κ)) :=
  {s | (A η ∧ s ∈ reqPieces η) ∨ s ∈ reqG η}

/-- The subbase generated by `base0` and the sets added at the stages in `s`. -/
def subbaseOf (A : Stage κ → Prop) (s : Set (Stage κ)) : Set (Set (Pt κ)) :=
  base0 ∪ ⋃ η ∈ s, stageSets A η

/-- One step of the recursion defining the served stages. -/
def servedStep (ξ : Stage κ) (IH : ∀ η, η < ξ → Prop) : Prop :=
  ∃ c : Cover κ, req κ ξ = .inr c ∧ c.1 ∪ c.2 = univ ∧
    (∀ b, IsOpen[generateFrom (base0 ∪ ⋃ η, ⋃ (h : η < ξ),
      {s | (IH η h ∧ s ∈ reqPieces η) ∨ s ∈ reqG η})] (coverPart c b)) ∧
    ∀ η (h : η < ξ), IH η h → req κ η ≠ req κ ξ

/-- The served stages `H₁` (Case 1). -/
def Served : Stage κ → Prop := wellFounded_lt.fix servedStep

/-- The topology generated before stage `ξ` (the `ξ`-open sets). -/
@[instance_reducible] def topBelow (ξ : Stage κ) : TopologicalSpace (Pt κ) :=
  generateFrom (subbaseOf Served (Iio ξ))

theorem served_iff (ξ : Stage κ) :
    Served ξ ↔ ∃ c : Cover κ, req κ ξ = .inr c ∧ c.1 ∪ c.2 = univ ∧
      (∀ b, IsOpen[topBelow ξ] (coverPart c b)) ∧ ∀ η < ξ, Served η → req κ η ≠ req κ ξ := by
  have hset : (base0 ∪ ⋃ η, ⋃ (_ : η < ξ),
      {s | (Served η ∧ s ∈ reqPieces η) ∨ s ∈ reqG η}) = subbaseOf Served (Iio ξ) := by
    ext s
    simp [subbaseOf, stageSets]
  have hb : topBelow ξ = generateFrom (base0 ∪ ⋃ η, ⋃ (_ : η < ξ),
      {s | (Served η ∧ s ∈ reqPieces η) ∨ s ∈ reqG η}) := by
    rw [topBelow, hset]
  rw [hb]
  exact Iff.of_eq (WellFounded.fix_eq wellFounded_lt servedStep ξ)

/-- The subbase `B` of Balogh's topology. -/
def subbase : Set (Set (Pt κ)) := subbaseOf Served univ

variable (κ) in
/-- Balogh's topology on `Pt κ`. -/
@[instance_reducible] def baloghTop : TopologicalSpace (Pt κ) := generateFrom subbase

variable (κ) in
/-- Balogh's space `X_κ`: the points `Pt κ` with Balogh's topology. -/
def BaloghX : Type := Pt κ

instance : TopologicalSpace (BaloghX κ) := baloghTop κ

theorem isOpen_baloghX_iff (U : Set (BaloghX κ)) :
    IsOpen U ↔ IsOpen[baloghTop κ] (U : Set (Pt κ)) := Iff.rfl

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.Morita.Balogh.Ctrl
section _Consolidated_005

/-!
# Balogh's construction: the lists of requests and of control triples

For `κ ≥ ℵ₁` this file proves the specifications of the two lists fixed in `Balogh.Setup`:

* `req_inl_existsUnique`, `req_inr_frequently`: every set of columns is requested at exactly one
  stage, and every pair of sets of points at arbitrarily late stages.
* `mk_valid_le`: there are at most `2 ^ κ` control triples, as the listing of control triples
  along the columns requires, and
  `ctrl_recurrent`: every control triple is listed at arbitrarily late columns.

The count is ours: a control triple is determined by `A0` (a set of at
most `κ` columns), by `D` (a set of at most `κ` pairs of sets of at most `κ` points) and by the
graph of `u` (a set of at most `κ` pairs of a point and a small item); each of these ranges over
at most `(2 ^ κ) ^ κ = 2 ^ κ` values.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1 (the list of requests and the control triples).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Cardinal

namespace TopologyByExample.Morita.Balogh

variable {κ : Cardinal.{0}}

/-- `ℵ₀ ≤ κ` from `ℵ₁ ≤ κ`. -/
theorem aleph0_le_of_aleph_one_le (hκ : ℵ₁ ≤ κ) : ℵ₀ ≤ κ :=
  Cardinal.aleph0_lt_aleph_one.le.trans hκ

/-! ## The list of requests -/

theorem req_spec (hκ : ℵ₁ ≤ κ) :
    (∀ Y : Set (Col κ), ∃! ξ, req κ ξ = .inl Y) ∧
      ∀ (c : Cover κ) (a : Stage κ), ∃ ξ, a < ξ ∧ req κ ξ = .inr c :=
  Classical.epsilon_spec (exists_request_list (aleph0_le_of_aleph_one_le hκ) (Cover κ)
    (mk_set_pair_col_prod_omega1 (aleph0_le_of_aleph_one_le hκ)).le)

/-- Every set of columns is requested at exactly one stage. -/
theorem req_inl_existsUnique (hκ : ℵ₁ ≤ κ) (Y : Set (Col κ)) : ∃! ξ, req κ ξ = .inl Y :=
  (req_spec hκ).1 Y

/-- Every pair of sets of points is requested at arbitrarily late stages. -/
theorem req_inr_frequently (hκ : ℵ₁ ≤ κ) (c : Cover κ) (a : Stage κ) :
    ∃ ξ, a < ξ ∧ req κ ξ = .inr c :=
  (req_spec hκ).2 c a

/-! ## Counting control triples -/

/-- `A0 × ω₁` has at most `κ` points when `A0` has at most `κ` columns. -/
theorem mk_cyl_le (hκ : ℵ₁ ≤ κ) {A0 : Set (Col κ)} (h : #A0 ≤ κ) : #(cyl A0) ≤ κ := by
  unfold cyl
  rw [mk_setProd, mk_univ, mk_omega1]
  calc #A0 * ℵ₁ ≤ κ * κ := mul_le_mul' h hκ
    _ = κ := mul_eq_self (aleph0_le_of_aleph_one_le hκ)

theorem pow_kappa_le (hκ : ℵ₁ ≤ κ) {c : Cardinal.{0}} (h : c ≤ 2 ^ κ) :
    max c ℵ₀ ^ κ ≤ 2 ^ κ := by
  have h0 := aleph0_le_of_aleph_one_le hκ
  calc max c ℵ₀ ^ κ ≤ (2 ^ κ) ^ κ :=
        power_le_power_right (max_le h (aleph0_lt_two_power h0).le)
    _ = 2 ^ κ := by rw [← power_mul, mul_eq_self h0]

/-- There are at most `2 ^ κ` control triples. -/
theorem mk_valid_le (hκ : ℵ₁ ≤ κ) : #{t : CtrlData κ // t.Valid} ≤ 2 ^ κ := by
  classical
  have h0 := aleph0_le_of_aleph_one_le hκ
  have h2 : ℵ₀ ≤ (2 : Cardinal.{0}) ^ κ := (aleph0_lt_two_power h0).le
  let SC : Set (Set (Col κ)) := {E | #E ≤ κ}
  let SX : Set (Set (Pt κ)) := {s | #s ≤ κ}
  let P : Set (Cover κ) := {c | c.1 ∈ SX ∧ c.2 ∈ SX}
  let Q : Set (Set (Col κ) × ℕ) := {p | p.1 ∈ SC}
  let I0 : Set (Item κ) := Sum.inl '' P ∪ Sum.inr '' Q
  have hSC : #SC ≤ 2 ^ κ := mk_small_set_col_le h0
  have hSX : #SX ≤ 2 ^ κ :=
    (mk_bounded_set_le (Pt κ) κ).trans (pow_kappa_le hκ (mk_col_prod_omega1 h0).le)
  have hP : #P ≤ 2 ^ κ := by
    have : #P ≤ #(SX × SX) := mk_le_of_injective (f := fun c : P ↦
      ((⟨c.val.1, c.property.1⟩ : SX), (⟨c.val.2, c.property.2⟩ : SX))) fun a b h ↦ by
        simp only [Prod.mk.injEq, Subtype.mk.injEq] at h
        exact Subtype.ext (Prod.ext h.1 h.2)
    rw [mk_prod, lift_id] at this
    exact this.trans ((mul_le_mul' hSX hSX).trans (mul_eq_self h2).le)
  have hQ : #Q ≤ 2 ^ κ := by
    have : #Q ≤ #(SC × ℕ) := mk_le_of_injective (f := fun p : Q ↦
      ((⟨p.val.1, p.property⟩ : SC), p.val.2)) fun a b h ↦ by
        simp only [Prod.mk.injEq, Subtype.mk.injEq] at h
        exact Subtype.ext (Prod.ext h.1 h.2)
    rw [mk_prod, lift_id, lift_id, mk_nat] at this
    exact this.trans ((mul_le_mul' hSC h2).trans (mul_eq_self h2).le)
  have hI0 : #I0 ≤ 2 ^ κ :=
    (mk_union_le _ _).trans ((add_le_add (mk_image_le.trans hP) (mk_image_le.trans hQ)).trans
      (add_eq_self h2).le)
  have hUI : #(Set.univ ×ˢ I0 : Set (Pt κ × Item κ)) ≤ 2 ^ κ := by
    rw [mk_setProd, mk_univ, mk_col_prod_omega1 h0]
    exact (mul_le_mul' le_rfl hI0).trans (mul_eq_self h2).le
  let S2 := {D : Set (Cover κ) // D ⊆ P ∧ #D ≤ κ}
  let S3 := {G : Set (Pt κ × Item κ) // G ⊆ Set.univ ×ˢ I0 ∧ #G ≤ κ}
  have hS2 : #S2 ≤ 2 ^ κ := (mk_bounded_subset_le P κ).trans (pow_kappa_le hκ hP)
  have hS3 : #S3 ≤ 2 ^ κ := (mk_bounded_subset_le _ κ).trans (pow_kappa_le hκ hUI)
  let graph : CtrlData κ → Set (Pt κ × Item κ) := fun t ↦ {p | p.2 ∈ t.u p.1}
  have hA (t : CtrlData κ) (ht : t.Valid) : #t.A ≤ κ := mk_cyl_le hκ ht.card_A0.le
  have hsub (t : CtrlData κ) (ht : t.Valid) {s : Set (Pt κ)} (hs : s ⊆ t.A) : s ∈ SX :=
    (mk_le_mk_of_subset hs).trans (hA t ht)
  have hmemA (t : CtrlData κ) (ht : t.Valid) {p : Pt κ × Item κ} (hp : p ∈ graph t) :
      p.1 ∈ t.A := by
    by_contra h
    have := ht.u_supp p.1 h
    exact (this ▸ hp : p.2 ∈ (∅ : Set (Item κ)))
  have hgraph (t : CtrlData κ) (ht : t.Valid) : graph t ∈ {G | G ⊆ Set.univ ×ˢ I0 ∧ #G ≤ κ} := by
    refine ⟨fun p hp ↦ ⟨Set.mem_univ _, ?_⟩, ?_⟩
    · rcases p with ⟨x, (c | ⟨E, n⟩)⟩
      · have hc := ht.item_cover x c hp
        exact Or.inl ⟨c, ⟨hsub t ht hc.1, hsub t ht hc.2.1⟩, rfl⟩
      · exact Or.inr ⟨(E, n), (mk_le_mk_of_subset (ht.item_cols x E n hp)).trans
          ht.card_A0.le, rfl⟩
    · have hinj : #(graph t) ≤ #(Σ x : t.A, t.u x) :=
        mk_le_of_injective (f := fun p : graph t ↦
          (⟨⟨p.val.1, hmemA t ht p.property⟩, ⟨p.val.2, p.property⟩⟩ : Σ x : t.A, t.u x))
          fun a b h ↦ by
            simp only [Sigma.mk.injEq, Subtype.mk.injEq] at h
            obtain ⟨h1, h2⟩ := h
            apply Subtype.ext
            refine Prod.ext h1 ?_
            have := (Subtype.heq_iff_coe_eq (by intro i; rw [h1])).1 h2
            exact this
      refine hinj.trans ?_
      rw [mk_sigma]
      calc (sum fun x : t.A ↦ #(t.u x)) ≤ sum fun _ : t.A ↦ ℵ₀ :=
            sum_le_sum _ _ fun x ↦ le_aleph0_iff_set_countable.2 (ht.u_finite x).countable
        _ = #t.A * ℵ₀ := sum_const' _ _
        _ ≤ κ * κ := mul_le_mul' (hA t ht) h0
        _ = κ := mul_eq_self h0
  let Φ : {t : CtrlData κ // t.Valid} → SC × S2 × S3 := fun t ↦
    (⟨t.val.A0, t.property.card_A0.le⟩,
      ⟨t.val.D, fun c hc ↦ ⟨hsub t.val t.property (t.property.D_cover c hc).1,
        hsub t.val t.property (t.property.D_cover c hc).2.1⟩, t.property.card_D⟩,
      ⟨graph t.val, hgraph t.val t.property⟩)
  have hΦ : Function.Injective Φ := by
    rintro ⟨⟨A0, D, u⟩, ht⟩ ⟨⟨A0', D', u'⟩, ht'⟩ h
    simp only [Φ, Prod.mk.injEq] at h
    obtain ⟨h1, h2, h3⟩ := h
    have e1 : A0 = A0' := congrArg Subtype.val h1
    have e2 : D = D' := congrArg Subtype.val h2
    have hg : graph ⟨A0, D, u⟩ = graph ⟨A0', D', u'⟩ := congrArg Subtype.val h3
    subst e1 e2
    have hu : u = u' := by
      funext x
      ext i
      exact Set.ext_iff.1 hg (x, i)
    subst hu
    rfl
  have := mk_le_of_injective hΦ
  simp only [mk_prod, lift_id] at this
  exact this.trans ((mul_le_mul' hSC (mul_le_mul' hS2 hS3)).trans
    (by rw [mul_eq_self h2, mul_eq_self h2]))

/-- A valid control triple exists. -/
theorem exists_valid : ∃ t : CtrlData κ, t.Valid := by
  have hle : κ ≤ #(univ : Set (Col κ)) := by
    rw [mk_univ, mk_col]
    exact (cantor κ).le
  obtain ⟨A0, -, hA0⟩ := le_mk_iff_exists_subset.1 hle
  refine ⟨⟨A0, ∅, fun _ ↦ ∅⟩, ⟨hA0, by simp, by simp, fun _ _ ↦ rfl, fun _ ↦ finite_empty,
    by simp, by simp, fun _ _ _ ↦ by simp [CtrlData.u0], fun _ ↦ by simp [CtrlData.u0]⟩⟩

/-- **The list of control triples**: every control triple is listed at arbitrarily late
columns. -/
theorem ctrl_recurrent (hκ : ℵ₁ ≤ κ) (a : Col κ) (t : CtrlData κ) (ht : t.Valid) :
    ∃ i, a < i ∧ ctrl κ i = t := by
  have : Nonempty {t : CtrlData κ // t.Valid} :=
    let ⟨t, ht⟩ := exists_valid
    ⟨⟨t, ht⟩⟩
  obtain ⟨r, hr⟩ := exists_recurrent_col (aleph0_le_of_aleph_one_le hκ) _ (mk_valid_le hκ)
  have hex : ∃ r : Col κ → CtrlData κ,
      ∀ (a : Col κ) (t : CtrlData κ), t.Valid → ∃ i, a < i ∧ r i = t :=
    ⟨fun i ↦ (r i).val, fun a t ht ↦
      let ⟨i, hi, he⟩ := hr a ⟨t, ht⟩
      ⟨i, hi, congrArg Subtype.val he⟩⟩
  exact Classical.epsilon_spec hex a t ht

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.Morita.Balogh.Orderly
section _Consolidated_006

/-!
# Balogh's construction: orderly sets

A set of points of `2 ^ κ × ω₁` is *orderly* if its trace on every column is open in the order
topology of `ω₁`. This file proves that orderly sets form a topology, a fact used in Balogh's
construction, and the basic properties of the sets added in the construction:

* orderly sets are the open sets of a topology `orderlyTop`, so every set open in a topology
  generated by orderly sets is orderly (`orderly_of_isOpen_generateFrom`);
* the members of `base0`, the sets `gset Y n` and the pieces serving a binary cover with orderly
  members are orderly; hence every member of the subbase, and every open set of Balogh's
  topology, is orderly (`isOpen_sec`);
* the pieces of the partition serving a binary cover `c` partition the points and
  `piece c b ⊆ coverPart c b` (`piece_subset`);
* the behaviour of the partition in Subcase 1.1.a (`side_const_of_mem_D`) and Subcase 1.2.a
  (`side_ext`), used in the Main Lemma;
* `gdelta Y n` decreases in `n`, contains `Y`, and `⋂ n, gset Y n = Y × ω₁`; under a valid
  control triple, Subcase 2.1 puts the column into `gdelta Y n` (`mem_gdelta_of_mem_u`).

The construction follows the paper (§1–2), with some details supplied by us. Nothing here is
claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1 and Lemma 2.1.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

variable {κ : Cardinal.{0}}

/-- A set of points is orderly if its trace on every column is open in `ω₁`. -/
def Orderly (s : Set (Pt κ)) : Prop := ∀ β, IsOpen (sec s β)

variable (κ) in
/-- The topology whose open sets are the orderly sets. -/
@[instance_reducible] def orderlyTop : TopologicalSpace (Pt κ) where
  IsOpen := Orderly
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht β := (hs β).inter (ht β)
  isOpen_sUnion S hS β := by
    have : sec (⋃₀ S) β = ⋃ s ∈ S, sec s β := by
      ext μ
      simp [sec]
    rw [this]
    exact isOpen_biUnion fun s hs ↦ hS s hs β

/-- A set open in a topology generated by orderly sets is orderly. -/
theorem orderly_of_isOpen_generateFrom {B : Set (Set (Pt κ))} (hB : ∀ s ∈ B, Orderly s)
    {U : Set (Pt κ)} (hU : IsOpen[generateFrom B] U) : Orderly U :=
  (TopologicalSpace.le_def.1 (le_generateFrom (t := orderlyTop κ) hB)) U hU

/-! ## The initial subbase and the sets of Case 2 -/

theorem orderly_Wset (μ : Omega1) : Orderly (Wset (κ := κ) μ) := fun _ ↦ isOpen_Iio' μ

theorem orderly_compl_singleton (x : Pt κ) : Orderly ({x}ᶜ : Set (Pt κ)) := by
  intro β
  by_cases h : β = x.1
  · have : sec ({x}ᶜ : Set (Pt κ)) β = {x.2}ᶜ := by
      ext μ
      subst h
      simp [sec, Prod.ext_iff]
    rw [this]
    exact isOpen_compl_singleton
  · have : sec ({x}ᶜ : Set (Pt κ)) β = univ := by
      ext μ
      simp only [sec, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
      rintro rfl
      exact h rfl
    rw [this]
    exact isOpen_univ

theorem orderly_of_mem_base0 {s : Set (Pt κ)} (hs : s ∈ base0) : Orderly s := by
  rcases hs with ⟨μ, rfl⟩ | ⟨x, rfl⟩
  exacts [orderly_Wset μ, orderly_compl_singleton x]

theorem orderly_cyl (A0 : Set (Col κ)) : Orderly (cyl A0) := by
  intro β
  by_cases h : β ∈ A0
  · have : sec (cyl A0) β = univ := by ext μ; simp [sec, cyl, h]
    rw [this]; exact isOpen_univ
  · have : sec (cyl A0) β = ∅ := by ext μ; simp [sec, cyl, h]
    rw [this]; exact isOpen_empty

theorem orderly_gset (Y : Set (Col κ)) (n : ℕ) : Orderly (gset Y n) := orderly_cyl _

/-! ## The column step -/

theorem sec_coverPart_false (c : Cover κ) (β : Col κ) : sec (coverPart c false) β = sec c.1 β :=
  rfl

theorem sec_coverPart_true (c : Cover κ) (β : Col κ) : sec (coverPart c true) β = sec c.2 β :=
  rfl

theorem sec_union_eq_univ {c : Cover κ} (hcov : c.1 ∪ c.2 = univ) (β : Col κ) :
    sec c.1 β ∪ sec c.2 β = univ := by
  ext μ
  have : (β, μ) ∈ c.1 ∪ c.2 := hcov ▸ mem_univ _
  simpa [sec] using this

open Classical in
/-- The column functions produced by the step satisfy the containment. -/
theorem colStep_mem (c : Cover κ) (hcov : c.1 ∪ c.2 = univ) (β : Col κ)
    (rec : ∀ α, α < β → Omega1 → Bool) (μ : Omega1) :
    (β, μ) ∈ coverPart c (colStep c β rec μ) := by
  have hs := sec_union_eq_univ hcov β
  have hdflt : ∀ ν, (β, ν) ∈ coverPart c (dfltCol c β ν) := by
    intro ν
    unfold dfltCol
    by_cases hν : ν ∈ shrinkIn univ (sec c.1 β) (sec c.2 β)
    · rw [decide_eq_true hν]
      exact (shrinkIn_subset hs.ge hν).2
    · rw [decide_eq_false hν]
      exact diff_shrinkIn_subset _ _ _ ⟨mem_univ _, hν⟩
  unfold colStep
  split_ifs with hD h0 h1 hex hα hsub
  · have : μ ∈ sec c.1 β := h0 ▸ mem_univ μ
    exact this
  · have : μ ∈ sec c.2 β := h1 ▸ mem_univ μ
    exact this
  · exact hdflt μ
  · unfold extCol
    split_ifs with hμ
    · exact hsub hμ
    · by_cases hν : μ ∈ shrinkIn (Ioi hex.choose.2) (sec c.1 β) (sec c.2 β)
      · rw [decide_eq_true hν]
        exact (shrinkIn_subset (fun _ _ ↦ hs.ge (mem_univ _)) hν).2
      · rw [decide_eq_false hν]
        exact diff_shrinkIn_subset _ _ _ ⟨lt_of_not_ge hμ, hν⟩
  · exact hdflt μ
  · exact hdflt μ
  · exact hdflt μ

/-- If the members of `c` are orderly and cover, each column function of the step takes the value
`true` on a clopen set. -/
theorem isClopen_colStep (c : Cover κ) (hcov : c.1 ∪ c.2 = univ) (h₀ : Orderly c.1)
    (h₁ : Orderly c.2) (β : Col κ) (rec : ∀ α, α < β → Omega1 → Bool) :
    IsClopen {μ | colStep c β rec μ = true} := by
  have hs := sec_union_eq_univ hcov β
  have hdflt : IsClopen {ν | dfltCol c β ν = true} := by
    simp only [dfltCol, decide_eq_true_eq, ofPred_mem_eq]
    exact isClopen_shrinkIn isClopen_univ (h₀ β) (h₁ β) hs.ge
  unfold colStep
  split_ifs with hD h0 h1 hex hα hsub
  · simpa using isClopen_empty
  · simpa using isClopen_univ
  · exact hdflt
  · set μ := hex.choose.2
    have hS := isClopen_shrinkIn (isClopen_Ioi μ) (h₀ β) (h₁ β)
      (fun _ _ ↦ hs.ge (mem_univ _))
    have hSsub := shrinkIn_subset (Q := Ioi μ) (V₀ := sec c.1 β) (V₁ := sec c.2 β)
      (fun _ _ ↦ hs.ge (mem_univ _))
    cases hi : rec hex.choose.1 hα μ
    · have : {ν | extCol c β μ false ν = true} =
          shrinkIn (Ioi μ) (sec c.1 β) (sec c.2 β) := by
        ext ν
        simp only [extCol, mem_ofPred_eq]
        split_ifs with hν
        · simp only [false_iff]
          exact fun h ↦ not_lt_of_ge hν (hSsub h).1
        · simp
      rw [this]
      exact hS
    · have : {ν | extCol c β μ true ν = true} =
          Iic μ ∪ shrinkIn (Ioi μ) (sec c.1 β) (sec c.2 β) := by
        ext ν
        simp only [extCol, mem_ofPred_eq, mem_union, mem_Iic]
        split_ifs with hν
        · simp [hν]
        · simp [hν]
      rw [this]
      exact (isClopen_Iic μ).union hS
  · exact hdflt
  · exact hdflt
  · exact hdflt

/-! ## The pieces -/

/-- Every point lies in the member of `c` indexed by its side. -/
theorem mem_coverPart_side {c : Cover κ} (hcov : c.1 ∪ c.2 = univ) (x : Pt κ) :
    x ∈ coverPart c (side c x) := by
  rw [← Prod.mk.eta (p := x), side_eq]
  exact colStep_mem c hcov x.1 _ x.2

/-- The piece with index `b` lies in the member with index `b`. -/
theorem piece_subset {c : Cover κ} (hcov : c.1 ∪ c.2 = univ) (b : Bool) :
    piece c b ⊆ coverPart c b := by
  intro x hx
  have := mem_coverPart_side hcov x
  rwa [show side c x = b from hx] at this

theorem piece_false_subset {c : Cover κ} (hcov : c.1 ∪ c.2 = univ) : piece c false ⊆ c.1 :=
  piece_subset hcov false

theorem piece_true_subset {c : Cover κ} (hcov : c.1 ∪ c.2 = univ) : piece c true ⊆ c.2 :=
  piece_subset hcov true

theorem compl_piece (c : Cover κ) (b : Bool) : (piece c b)ᶜ = piece c (!b) := by
  ext x
  cases b <;> simp [piece]

theorem piece_union (c : Cover κ) : piece c false ∪ piece c true = univ := by
  ext x
  cases h : side c x <;> simp [piece, h]

theorem disjoint_piece (c : Cover κ) : Disjoint (piece c false) (piece c true) := by
  rw [disjoint_left]
  intro x h h'
  simp only [piece, mem_ofPred_eq] at h h'
  rw [h] at h'
  exact Bool.false_ne_true h'

/-- The pieces serving a binary cover with orderly members are orderly. -/
theorem orderly_piece {c : Cover κ} (hcov : c.1 ∪ c.2 = univ) (h₀ : Orderly c.1)
    (h₁ : Orderly c.2) (b : Bool) : Orderly (piece c b) := by
  intro β
  have hsec : sec (piece c true) β = {μ | colStep c β (fun α _ ν ↦ side c (α, ν)) μ = true} := by
    ext μ
    simp only [sec, piece, mem_ofPred_eq]
    rw [side_eq]
  have ht : IsClopen (sec (piece c true) β) := hsec ▸ isClopen_colStep c hcov h₀ h₁ β _
  cases b
  · have : sec (piece c false) β = (sec (piece c true) β)ᶜ := by
      ext μ
      simp [sec, piece]
    rw [this]
    exact ht.compl.isOpen
  · exact ht.isOpen

/-! ## Subcases 1.1.a and 1.2.a -/

/-- **Subcase 1.1.a.** If the trace of `c` at column `β` is in `D_β` and the column lies in one
member of `c`, the column lies in one piece. -/
theorem side_const_of_mem_D {c : Cover κ} {β : Col κ}
    (hD : traceCover (ctrl κ β).A0 c ∈ (ctrl κ β).D) (hcol : ∃ b, ∀ μ, (β, μ) ∈ coverPart c b) :
    ∃ i, ∀ μ, side c (β, μ) = i := by
  obtain ⟨b, hb⟩ := hcol
  have hb' : sec (coverPart c b) β = univ := eq_univ_of_forall hb
  by_cases h0 : sec c.1 β = univ
  · exact ⟨false, fun μ ↦ by rw [side_eq]; unfold colStep; rw [ite_eq_left hD, ite_eq_left h0]⟩
  · by_cases h1 : sec c.2 β = univ
    · refine ⟨true, fun μ ↦ ?_⟩
      rw [side_eq]
      unfold colStep
      rw [ite_eq_left hD, ite_eq_right h0, ite_eq_left h1]
    · cases b
      exacts [absurd hb' h0, absurd hb' h1]

/-- **Subcase 1.2.a.** If the trace of `c` at column `β` is not in `D_β` but is an item of
`u_β x` for exactly one point `x` in an earlier column, and the points of column `β` of height at
most that of `x` lie in the member of `c` given by the side of `x`, then they all get the side of
`x`. -/
theorem side_ext {c : Cover κ} {β : Col κ} {x : Pt κ}
    (hD : traceCover (ctrl κ β).A0 c ∉ (ctrl κ β).D)
    (hx : Sum.inl (traceCover (ctrl κ β).A0 c) ∈ (ctrl κ β).u x)
    (huniq : ∀ y, Sum.inl (traceCover (ctrl κ β).A0 c) ∈ (ctrl κ β).u y → y = x)
    (hα : x.1 < β) (hsub : Iic x.2 ⊆ sec (coverPart c (side c x)) β) :
    ∀ ν ≤ x.2, side c (β, ν) = side c x := by
  intro ν hν
  have hex : ∃ y, Sum.inl (traceCover (ctrl κ β).A0 c) ∈ (ctrl κ β).u y := ⟨x, hx⟩
  have hc : hex.choose = x := huniq _ hex.choose_spec
  rw [side_eq]
  unfold colStep
  rw [ite_eq_right hD, dite_eq_left hex]
  split_ifs with h1 h2
  · simp only [hc] at h2 ⊢
    unfold extCol
    rw [ite_eq_left hν]
  · simp only [hc] at h2
    exact absurd hsub h2
  · rw [hc] at h1
    exact absurd hα h1

/-! ## Served stages: their pieces are orderly -/

theorem orderly_of_mem_reqG {η : Stage κ} {s : Set (Pt κ)} (hs : s ∈ reqG η) : Orderly s := by
  unfold reqG at hs
  rcases h : req κ η with Y | c
  · rw [h] at hs
    obtain ⟨n, rfl⟩ := hs
    exact orderly_gset Y n
  · rw [h] at hs
    exact absurd hs (notMem_empty s)

theorem orderly_of_mem_subbaseOf {s : Set (Stage κ)}
    (hIH : ∀ η ∈ s, Served η → ∀ t ∈ reqPieces η, Orderly t) {t : Set (Pt κ)}
    (ht : t ∈ subbaseOf Served s) : Orderly t := by
  rcases ht with ht | ht
  · exact orderly_of_mem_base0 ht
  · simp only [mem_iUnion] at ht
    obtain ⟨η, hη, ht⟩ := ht
    rcases ht with ⟨hA, ht⟩ | ht
    · exact hIH η hη hA t ht
    · exact orderly_of_mem_reqG ht

/-- The pieces added at a served stage are orderly. -/
theorem orderly_of_mem_reqPieces (ξ : Stage κ) (hξ : Served ξ) {t : Set (Pt κ)}
    (ht : t ∈ reqPieces ξ) : Orderly t := by
  induction ξ using WellFoundedLT.induction generalizing t with
  | _ ξ IH =>
    obtain ⟨c, hreq, hcov, hopen, -⟩ := (served_iff ξ).1 hξ
    have hmem (b : Bool) : Orderly (coverPart c b) :=
      orderly_of_isOpen_generateFrom
        (fun s hs ↦ orderly_of_mem_subbaseOf (fun η hη hA t ht ↦ IH η hη hA ht) hs) (hopen b)
    simp only [reqPieces, hreq, Sum.elim_inr, coverPieces, mem_insert_iff,
      mem_singleton_iff] at ht
    rcases ht with rfl | rfl
    exacts [orderly_piece hcov (hmem false) (hmem true) false,
      orderly_piece hcov (hmem false) (hmem true) true]

/-- Every member of the subbase is orderly. -/
theorem orderly_of_mem_subbase {t : Set (Pt κ)} (ht : t ∈ subbase (κ := κ)) : Orderly t :=
  orderly_of_mem_subbaseOf (fun η _ hA _ ht ↦ orderly_of_mem_reqPieces η hA ht) ht

/-- Every set open before a stage is orderly. -/
theorem orderly_of_isOpen_topBelow {ξ : Stage κ} {U : Set (Pt κ)} (hU : IsOpen[topBelow ξ] U) :
    Orderly U :=
  orderly_of_isOpen_generateFrom
    (fun _ hs ↦ orderly_of_mem_subbaseOf (fun η _ hA _ ht ↦ orderly_of_mem_reqPieces η hA ht) hs)
    hU

/-- **Every open set of Balogh's topology is orderly.** -/
theorem orderly_of_isOpen {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) : Orderly U :=
  orderly_of_isOpen_generateFrom (fun _ hs ↦ orderly_of_mem_subbase hs) hU

/-- Every open set of Balogh's topology traces on each column to an open set of `ω₁`. -/
theorem isOpen_sec {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) (β : Col κ) :
    IsOpen {μ : Omega1 | (β, μ) ∈ U} :=
  orderly_of_isOpen hU β

/-! ## The sets of Case 2 -/

theorem subset_gdelta (Y : Set (Col κ)) (n : ℕ) : Y ⊆ gdelta Y n := fun _ h ↦ Or.inl h

theorem gdelta_antitone (Y : Set (Col κ)) : Antitone (gdelta Y) := by
  intro n m hnm β hβ
  rcases hβ with h | ⟨hb, k, hk, hmk⟩
  exacts [Or.inl h, Or.inr ⟨hb, k, hk, hnm.trans hmk⟩]

theorem iInter_gdelta (Y : Set (Col κ)) : ⋂ n, gdelta Y n = Y := by
  refine Subset.antisymm (fun β hβ ↦ ?_) (subset_iInter fun n ↦ subset_gdelta Y n)
  rw [mem_iInter] at hβ
  rcases hβ 0 with h | ⟨⟨b, hb⟩, -⟩
  · exact h
  · rcases hβ (b + 1) with h | ⟨-, k, hk, hbk⟩
    · exact h
    · exact absurd (hb hk) (by omega)

theorem gset_antitone (Y : Set (Col κ)) : Antitone (gset Y) :=
  fun _ _ h ↦ prod_mono (gdelta_antitone Y h) le_rfl

/-- `⋂ n, G^n = Y × ω₁`. -/
theorem iInter_gset (Y : Set (Col κ)) : ⋂ n, gset Y n = Y ×ˢ univ := by
  ext ⟨β, μ⟩
  simp only [gset, cyl, mem_iInter, mem_prod, mem_univ, and_true]
  rw [← mem_iInter, iInter_gdelta]

/-- **Subcase 2.1.** Under a valid control triple at column `β`, if `(Y ∩ A0_β, n)` is an item of
`u_β x`, then `β ∈ gdelta Y n`. -/
theorem mem_gdelta_of_mem_u {Y : Set (Col κ)} {β : Col κ} {x : Pt κ} {n : ℕ}
    (hv : (ctrl κ β).Valid) (h : Sum.inr (Y ∩ (ctrl κ β).A0, n) ∈ (ctrl κ β).u x) :
    β ∈ gdelta Y n := by
  refine Or.inr ⟨?_, n, ⟨x, h⟩, le_rfl⟩
  set E := Y ∩ (ctrl κ β).A0
  have hsub : gIdx Y β ⊆ (fun m ↦ (Sum.inr (E, m) : Item κ)) ⁻¹' (ctrl κ β).u x := by
    rintro m ⟨y, hy⟩
    by_cases hyx : y = x
    · subst hyx
      exact hy
    · exfalso
      refine disjoint_left.1 (hv.u0_disjoint y x hyx) ⟨_, hy, rfl⟩ ⟨_, h, rfl⟩
  refine (Finite.subset ?_ hsub).bddAbove
  exact (hv.u_finite x).preimage fun a _ b _ hab ↦ by simpa using hab

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.Morita.Balogh.Basic
section _Consolidated_007

/-!
# Balogh's spaces are `T₁`, strongly zero-dimensional and normal

For `κ ≥ ℵ₁` this file proves the easy half of Balogh's Lemma 2.1 for the space `BaloghX κ`
built in `Balogh.Setup`, together with the facts about the row prefixes `W μ`:

* `exists_stage`: every open set is already open before some stage,
  because each open set is a union of at most `2 ^ κ` finite intersections of subbasic sets and
  the cofinality of `2 ^ (2 ^ κ)` exceeds `2 ^ κ`;
* `exists_served`, `served_unique`: every binary open cover is served at exactly one stage;
* `exists_isClopen_shrink_baloghX`: every binary open cover has a clopen shrinking (strong
  zero-dimensionality in the binary form); `T1Space`, `normalSpace`;
* `exists_open_seq_iInter_eq` and `isGδ_prod_univ` (Lemma 2.1(b)): `Y × ω₁` is a countable
  intersection of open sets for every set of columns `Y`;
* the row prefixes `W μ = 2 ^ κ × μ` are open, increase, cover the space, and every point of
  `W μ` lies in `W (ν + 1)` for some `ν < μ`.

The proofs follow the paper (§2), with details supplied by us; nothing here is claimed as new. The
stage-bound and normality arguments are adapted from the library's formalization of Balogh's
screenable Dowker space (`TopologyByExample.OpenProblems.Solutions.TbeOp0381.Frame`).

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §1–2 (Lemma 2.1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

variable {κ : Cardinal.{0}}

/-! ## Open sets of the subbase -/

theorem isOpen_of_mem_subbase {U : Set (Pt κ)} (h : U ∈ subbase (κ := κ)) :
    IsOpen[baloghTop κ] U :=
  isOpen_generateFrom_of_mem h

theorem isOpen_of_mem_base0 {U : Set (Pt κ)} (h : U ∈ (base0 : Set (Set (Pt κ)))) :
    IsOpen[baloghTop κ] U :=
  isOpen_of_mem_subbase (Or.inl h)

theorem isOpen_Wset (μ : Omega1) : IsOpen[baloghTop κ] (Wset μ) :=
  isOpen_of_mem_base0 (Or.inl ⟨μ, rfl⟩)

theorem isOpen_compl_singleton_pt (x : Pt κ) : IsOpen[baloghTop κ] ({x}ᶜ : Set (Pt κ)) :=
  isOpen_of_mem_base0 (Or.inr ⟨x, rfl⟩)

theorem isOpen_of_mem_stageSets {η : Stage κ} {U : Set (Pt κ)} (h : U ∈ stageSets Served η) :
    IsOpen[baloghTop κ] U := by
  refine isOpen_of_mem_subbase (Or.inr ?_)
  simp only [mem_iUnion]
  exact ⟨η, mem_univ η, h⟩

/-- The pieces added at a served stage are open. -/
theorem isOpen_piece {ξ : Stage κ} (hξ : Served ξ) {c : Cover κ} (hreq : req κ ξ = .inr c)
    (b : Bool) : IsOpen[baloghTop κ] (piece c b) := by
  refine isOpen_of_mem_stageSets (η := ξ) (Or.inl ⟨hξ, ?_⟩)
  simp only [reqPieces, hreq, Sum.elim_inr, coverPieces]
  cases b
  exacts [Or.inl rfl, Or.inr rfl]

/-- The pieces added at a served stage are clopen. -/
theorem isClopen_piece {ξ : Stage κ} (hξ : Served ξ) {c : Cover κ} (hreq : req κ ξ = .inr c)
    (b : Bool) : @IsClopen (BaloghX κ) _ (piece c b) := by
  refine ⟨⟨?_⟩, isOpen_piece hξ hreq b⟩
  change @IsOpen (Pt κ) (baloghTop κ) (piece c b)ᶜ
  rw [compl_piece c b]
  exact isOpen_piece hξ hreq _

/-- The sets `gset Y n` of a set-of-columns stage are open. -/
theorem isOpen_gset_of_req {ξ : Stage κ} {Y : Set (Col κ)} (hreq : req κ ξ = .inl Y) (n : ℕ) :
    IsOpen[baloghTop κ] (gset Y n) := by
  refine isOpen_of_mem_stageSets (η := ξ) (Or.inr ?_)
  simp only [reqG, hreq, Sum.elim_inl]
  exact ⟨n, rfl⟩

/-! ## Monotonicity of the stage topologies -/

theorem subbaseOf_mono {s t : Set (Stage κ)} (h : s ⊆ t) :
    subbaseOf Served s ⊆ subbaseOf Served t := by
  rintro U (hU | hU)
  · exact Or.inl hU
  · simp only [mem_iUnion] at hU
    obtain ⟨η, hη, hU⟩ := hU
    exact Or.inr (by simp only [mem_iUnion]; exact ⟨η, h hη, hU⟩)

theorem isOpen_topBelow_mono {ξ η : Stage κ} (h : ξ ≤ η) {U : Set (Pt κ)}
    (hU : IsOpen[topBelow ξ] U) : IsOpen[topBelow η] U :=
  hU.mono (generateFrom_anti (subbaseOf_mono (Iio_subset_Iio h)))

/-- A set open before some stage is open. -/
theorem isOpen_of_isOpen_topBelow {ξ : Stage κ} {U : Set (Pt κ)} (hU : IsOpen[topBelow ξ] U) :
    IsOpen[baloghTop κ] U :=
  hU.mono (generateFrom_anti (subbaseOf_mono (subset_univ _)))

/-! ## Every open set is open before some stage -/

theorem exists_finset_of_mem_subbase {U : Set (Pt κ)} (h : U ∈ subbase (κ := κ)) :
    ∃ s : Finset (Stage κ), U ∈ subbaseOf Served (s : Set (Stage κ)) := by
  classical
  rcases h with h | h
  · exact ⟨∅, Or.inl h⟩
  · simp only [mem_iUnion] at h
    obtain ⟨η, -, h⟩ := h
    exact ⟨{η}, Or.inr (by simp only [mem_iUnion]; exact ⟨η, by simp, h⟩)⟩

theorem exists_finset_of_isOpen {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) {x : Pt κ}
    (hx : x ∈ U) : ∃ (s : Finset (Stage κ)) (V : Set (Pt κ)), x ∈ V ∧ V ⊆ U ∧
      IsOpen[generateFrom (subbaseOf Served (s : Set (Stage κ)))] V := by
  classical
  let _ : TopologicalSpace (Pt κ) := baloghTop κ
  have hB := @isTopologicalBasis_of_subbasis _ (baloghTop κ) _ rfl
  obtain ⟨_, ⟨f, ⟨hfin, hfs⟩, rfl⟩, hxf, hfU⟩ := hB.exists_subset_of_mem_open hx hU
  have hstage : ∀ t, ∃ s : Finset (Stage κ), t ∈ f → t ∈ subbaseOf Served (s : Set (Stage κ)) := by
    intro t
    by_cases ht : t ∈ f
    · obtain ⟨s, hs⟩ := exists_finset_of_mem_subbase (hfs ht)
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨∅, fun h ↦ absurd h ht⟩
  choose g hg using hstage
  refine ⟨hfin.toFinset.biUnion g, ⋂₀ f, hxf, hfU, ?_⟩
  refine @Finite.isOpen_sInter _ (generateFrom (subbaseOf Served
    ((hfin.toFinset.biUnion g : Finset (Stage κ)) : Set (Stage κ)))) _ hfin fun t ht ↦
      isOpen_generateFrom_of_mem ?_
  refine subbaseOf_mono ?_ (hg t ht)
  intro η hη
  simp only [Finset.coe_biUnion, Finite.coe_toFinset, mem_iUnion]
  exact ⟨t, ht, hη⟩

/-- Families of finite sets of stages indexed by the points are bounded. -/
theorem exists_stage_bound (hκ : ℵ₁ ≤ κ) (g : Pt κ → Finset (Stage κ)) :
    ∃ ξ : Stage κ, ∀ y, ∀ η ∈ g y, η < ξ := by
  have h0 := aleph0_le_of_aleph_one_le hκ
  have h2 : ℵ₀ ≤ (2 : Cardinal.{0}) ^ κ := (aleph0_lt_two_power h0).le
  have hb : ∀ y, ∃ ξ : Stage κ, ∀ η ∈ g y, η < ξ := fun y ↦ by
    obtain ⟨ξ, hξ⟩ := exists_stage_above h0 (ι := g y) (Cardinal.mk_le_aleph0.trans h2)
      Subtype.val
    exact ⟨ξ, fun η hη ↦ hξ ⟨η, hη⟩⟩
  choose b hb using hb
  obtain ⟨ξ, hξ⟩ := exists_stage_above h0 (mk_col_prod_omega1 h0).le b
  exact ⟨ξ, fun y η hη ↦ (hb y η hη).trans (hξ y)⟩

/-- Every open set is open before some stage. -/
theorem exists_stage (hκ : ℵ₁ ≤ κ) {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) :
    ∃ ξ, IsOpen[topBelow ξ] U := by
  classical
  have hloc : ∀ x : Pt κ, ∃ (s : Finset (Stage κ)) (V : Set (Pt κ)),
      x ∈ U → x ∈ V ∧ V ⊆ U ∧ IsOpen[generateFrom (subbaseOf Served (s : Set (Stage κ)))] V := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨s, V, h⟩ := exists_finset_of_isOpen hU hx
      exact ⟨s, V, fun _ ↦ h⟩
    · exact ⟨∅, ∅, fun h ↦ absurd h hx⟩
  choose s V hV using hloc
  obtain ⟨ξ, hξ⟩ := exists_stage_bound hκ s
  refine ⟨ξ, ?_⟩
  have hUe : U = ⋃ x ∈ U, V x := by
    apply Subset.antisymm
    · intro x hx
      exact mem_biUnion hx (hV x hx).1
    · exact iUnion₂_subset fun x hx ↦ (hV x hx).2.1
  rw [hUe]
  let _ : TopologicalSpace (Pt κ) := topBelow ξ
  refine isOpen_biUnion fun x hx ↦ ?_
  refine (hV x hx).2.2.mono (generateFrom_anti (subbaseOf_mono ?_))
  intro η hη
  exact hξ x η hη

/-! ## Served stages -/

/-- A request is served at most once. -/
theorem served_unique {ξ η : Stage κ} (hξ : Served ξ) (hη : Served η)
    (h : req κ ξ = req κ η) : ξ = η := by
  rcases lt_trichotomy ξ η with hlt | heq | hgt
  · exact absurd h (((served_iff η).1 hη).choose_spec.2.2.2 ξ hlt hξ)
  · exact heq
  · exact absurd h.symm (((served_iff ξ).1 hξ).choose_spec.2.2.2 η hgt hη)

/-- **Every binary open cover is served** at some stage. -/
theorem exists_served (hκ : ℵ₁ ≤ κ) {c : Cover κ} (hcov : c.1 ∪ c.2 = univ)
    (h₀ : IsOpen[baloghTop κ] c.1) (h₁ : IsOpen[baloghTop κ] c.2) :
    ∃ ξ, Served ξ ∧ req κ ξ = .inr c := by
  obtain ⟨ξ₀, hξ₀⟩ := exists_stage hκ h₀
  obtain ⟨ξ₁, hξ₁⟩ := exists_stage hκ h₁
  obtain ⟨η, hη, hreq⟩ := req_inr_frequently hκ c (max ξ₀ ξ₁)
  by_cases hA : Served η
  · exact ⟨η, hA, hreq⟩
  · by_contra hno
    refine hA ((served_iff η).2 ⟨c, hreq, hcov, fun b ↦ ?_, fun η' _ hη' he ↦ ?_⟩)
    · cases b
      · exact isOpen_topBelow_mono ((le_max_left _ _).trans hη.le) hξ₀
      · exact isOpen_topBelow_mono ((le_max_right _ _).trans hη.le) hξ₁
    · exact hno ⟨η', hη', he.trans hreq⟩

/-! ## Lemma 2.1(a): `T₁`, strongly zero-dimensional, normal -/

/-- Points are closed: complements of points are subbasic. -/
instance : T1Space (BaloghX κ) :=
  ⟨fun x ↦ by
    rw [← isOpen_compl_iff]
    exact isOpen_compl_singleton_pt (κ := κ) x⟩

/-- **Strong zero-dimensionality (binary form).** Every binary open cover `(U₀, U₁)` has a clopen
shrinking: a clopen `P ⊆ U₁` with `Pᶜ ⊆ U₀`. -/
theorem exists_isClopen_shrink_baloghX (hκ : ℵ₁ ≤ κ) {U₀ U₁ : Set (BaloghX κ)}
    (h₀ : IsOpen U₀) (h₁ : IsOpen U₁) (hcov : U₀ ∪ U₁ = univ) :
    ∃ P : Set (BaloghX κ), IsClopen P ∧ P ⊆ U₁ ∧ Pᶜ ⊆ U₀ := by
  obtain ⟨ξ, hξ, hreq⟩ := exists_served (c := (U₀, U₁)) hκ hcov h₀ h₁
  refine ⟨piece (U₀, U₁) true, isClopen_piece hξ hreq true, piece_true_subset hcov, ?_⟩
  intro x hx
  apply piece_false_subset (c := (U₀, U₁)) hcov
  have : side (U₀, U₁) x ≠ true := hx
  change side (U₀, U₁) x = false
  simpa using this

/-- **Normality.** -/
theorem normalSpace (hκ : ℵ₁ ≤ κ) : NormalSpace (BaloghX κ) := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hcov : tᶜ ∪ sᶜ = univ := by
    rw [← compl_inter, inter_comm, hst.inter_eq, compl_empty]
  obtain ⟨P, hP, hP₁, hP₀⟩ :=
    exists_isClopen_shrink_baloghX hκ ht.isOpen_compl hs.isOpen_compl hcov
  refine ⟨Pᶜ, P, hP.compl.isOpen, hP.isOpen, fun x hx hxP ↦ hP₁ hxP hx, fun x hx ↦ ?_,
    disjoint_compl_left⟩
  by_contra hxP
  exact hP₀ hxP hx

/-! ## Lemma 2.1(b): `Y × ω₁` is a `G_δ` -/

/-- **Lemma 2.1(b).** For every set of columns `Y`, `Y × ω₁` is the intersection of a sequence of
open sets (the sets `gset Y n` of the unique stage requesting `Y`). -/
theorem exists_open_seq_iInter_eq (hκ : ℵ₁ ≤ κ) (Y : Set (Col κ)) :
    ∃ G : ℕ → Set (Pt κ), (∀ n, IsOpen[baloghTop κ] (G n)) ∧ ⋂ n, G n = Y ×ˢ univ := by
  obtain ⟨ξ, hξ, -⟩ := req_inl_existsUnique hκ Y
  exact ⟨gset Y, isOpen_gset_of_req hξ, iInter_gset Y⟩

theorem isGδ_prod_univ (hκ : ℵ₁ ≤ κ) (Y : Set (Col κ)) :
    @IsGδ (BaloghX κ) _ (Y ×ˢ univ) := by
  obtain ⟨G, hG, hGY⟩ := exists_open_seq_iInter_eq hκ Y
  let _ : TopologicalSpace (Pt κ) := baloghTop κ
  have : IsGδ (⋂ n, G n) := IsGδ.iInter_of_isOpen hG
  rw [hGY] at this
  exact this

/-! ## The row prefixes -/

theorem wset_mono : Monotone (Wset (κ := κ)) :=
  fun _ _ h _ hx ↦ lt_of_lt_of_le hx h

theorem iUnion_wset : ⋃ μ, Wset (κ := κ) μ = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨Order.succ x.2, Order.lt_succ x.2⟩

/-- Continuity at limits: every point of `W μ` lies in `W (ν + 1)` for some `ν < μ`. -/
theorem wset_cont (x : Pt κ) (μ : Omega1) (hx : x ∈ Wset μ) :
    ∃ ν < μ, x ∈ Wset (Order.succ ν) :=
  ⟨x.2, hx, Order.lt_succ x.2⟩

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.Morita.Balogh.NbhdBase
section _Consolidated_008

/-!
# Balogh's spaces: the neighbourhood base and complete neighbourhoods

Fix a point `x = (α, μ)` of Balogh's space. For a served stage `ξ` (one carrying a binary cover
`c`), the *side* `sideAt ξ x` of `x` is the index of the piece of the partition serving `c` that
contains `x`. A *neighbourhood datum* `d : NbhdData κ` consists of finite sets `t1` of stages,
`t2` of pairs (stage, index) and `K` of points; it is valid at `x` (`NbhdData.Valid`) when the
stages of `t1` are served, every `(ξ, n) ∈ t2` is a set-of-columns stage `ξ` whose `n`th set
contains `x` (we require this so that the neighbourhood contains `x`), and `K` consists of
points other than `x` of height at most `μ`. The set `nbhd x d` is `V_{t¹,t²,K}(x)` of the
paper: the points with the same side as `x` at every stage of `t1`, lying in the `n`th set of
every `(ξ, n) ∈ t2`, of height at most `μ`, and outside `K`.

* `isOpen_nbhd`, `mem_nbhd_self`: `nbhd x d` is an open neighbourhood of `x`, in every topology
  `generateFrom (subbaseOf Served s)` with `s` containing the stages of `d`; in particular in
  Balogh's topology (`isOpen_nbhd_baloghTop`) and, for stages below `η`, in `topBelow η`.
* `exists_nbhd_subset`: these sets form a neighbourhood base at `x`, and if `U` is open in
  `generateFrom (subbaseOf Served s)` the datum can be taken with all stages in `s`
  (`exists_nbhd_subset_baloghTop`, `exists_nbhd_subset_topBelow`).
* `NbhdData.Complete` (Definition 2.4 of the paper): for every `ξ ∈ t1`, the truncation of the
  neighbourhood at `ξ` (keeping the stages below `ξ` and all of `K`) lies in the member of the
  cover at `ξ` indexed by the side of `x`.
* `exists_complete_ext` (Lemma 2.5 of the paper): every valid datum has a complete valid
  extension. We induct on the greatest failing index, and we let the set `K` of the repaired
  datum range over the points of height at most `μ` (it may contain points of `x`'s row).
* `exists_complete_mem`, `exists_complete_insert`: the two forms in which the lemma is used when
  the system of complete neighbourhoods is built: a complete datum containing a given served
  stage, and a complete extension of a datum by one more served stage.

The proofs follow the paper; the induction measure and the other details are ours. Nothing here
is claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §2 (Definition 2.4, Lemma 2.5 and the neighbourhood base before them).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.Morita.Balogh

variable {κ : Cardinal.{0}}

namespace NbhdBase

/-- The points of height at most `μ` form a row prefix `Wset ν`. -/
theorem exists_wset_eq (μ : Omega1) : ∃ ν : Omega1, (Wset ν : Set (Pt κ)) = {y | y.2 ≤ μ} := by
  obtain ⟨ν, hν, hmin⟩ := wellFounded_lt.has_min {ν : Omega1 | μ < ν} (exists_gt μ)
  refine ⟨ν, ?_⟩
  ext y
  simp only [Wset, mem_ofPred_eq]
  refine ⟨fun hy ↦ ?_, fun hy ↦ lt_of_le_of_lt hy hν⟩
  by_contra h
  exact hmin y.2 (lt_of_not_ge h) hy

end NbhdBase

open NbhdBase

/-! ## Sides, members and the sets of Case 2, indexed by stages -/

/-- The side `x(ξ)` of `x` at the stage `ξ`: its side in the partition serving the cover requested
at `ξ` (`false` if a set of columns is requested at `ξ`). -/
def sideAt (ξ : Stage κ) (x : Pt κ) : Bool :=
  Sum.elim (fun _ ↦ false) (fun c ↦ side c x) (req κ ξ)

/-- The member `U^b_ξ` of the cover requested at `ξ` (`univ` if a set of columns is
requested). -/
def reqPart (ξ : Stage κ) (b : Bool) : Set (Pt κ) :=
  Sum.elim (fun _ ↦ univ) (fun c ↦ coverPart c b) (req κ ξ)

/-- The `n`th set `G^n_ξ` of Case 2 for the set of columns requested at `ξ` (`univ` if a cover is
requested). -/
def reqGset (ξ : Stage κ) (n : ℕ) : Set (Pt κ) :=
  Sum.elim (fun Y ↦ gset Y n) (fun _ ↦ univ) (req κ ξ)

theorem sideAt_of_req {ξ : Stage κ} {c : Cover κ} (h : req κ ξ = .inr c) (x : Pt κ) :
    sideAt ξ x = side c x := by
  simp [sideAt, h]

theorem reqPart_of_req {ξ : Stage κ} {c : Cover κ} (h : req κ ξ = .inr c) (b : Bool) :
    reqPart ξ b = coverPart c b := by
  simp [reqPart, h]

theorem reqGset_of_req {ξ : Stage κ} {Y : Set (Col κ)} (h : req κ ξ = .inl Y) (n : ℕ) :
    reqGset ξ n = gset Y n := by
  simp [reqGset, h]

/-- At a served stage, a point lies in the member of the cover indexed by its side. -/
theorem mem_reqPart_sideAt {ξ : Stage κ} (hξ : Served ξ) (x : Pt κ) :
    x ∈ reqPart ξ (sideAt ξ x) := by
  obtain ⟨c, hc, hcov, -⟩ := (served_iff ξ).1 hξ
  rw [sideAt_of_req hc, reqPart_of_req hc]
  exact mem_coverPart_side hcov x

/-- At a served stage `ξ`, the members of the cover are open in `topBelow ξ`. -/
theorem isOpen_reqPart {ξ : Stage κ} (hξ : Served ξ) (b : Bool) :
    IsOpen[topBelow ξ] (reqPart ξ b) := by
  obtain ⟨c, hc, -, hop, -⟩ := (served_iff ξ).1 hξ
  rw [reqPart_of_req hc]
  exact hop b

/-! ## Neighbourhood data -/

variable (κ) in
/-- A neighbourhood datum `(t¹, t², K)`: finite sets of stages, of (stage, index) pairs and of
points. -/
structure NbhdData where
  /-- The served stages whose pieces are used. -/
  t1 : Finset (Stage κ)
  /-- The pairs `(ξ, n)` whose sets `G^n_ξ` are used. -/
  t2 : Finset (Stage κ × ℕ)
  /-- The removed points. -/
  K : Finset (Pt κ)

namespace NbhdData

/-- Validity of a datum at `x`: the stages of `t1` are served, every `(ξ, n) ∈ t2` is a
set-of-columns stage whose `n`th set contains `x`, and the points of `K` are points other than
`x` of height at most that of `x`. -/
structure Valid (x : Pt κ) (d : NbhdData κ) : Prop where
  /-- The stages of `t1` are served. -/
  t1_served : ∀ ξ ∈ d.t1, Served ξ
  /-- Every pair of `t2` is a set-of-columns stage whose set contains `x`. -/
  t2_mem : ∀ p ∈ d.t2, ∃ Y, req κ p.1 = .inl Y ∧ x ∈ gset Y p.2
  /-- The points of `K` lie in `W_{μ+1} \ {x}`. -/
  K_sub : ∀ y ∈ d.K, y.2 ≤ x.2 ∧ y ≠ x

/-- Extension of data: each of the three sets grows. -/
structure Le (d e : NbhdData κ) : Prop where
  /-- `t1` grows. -/
  t1 : d.t1 ⊆ e.t1
  /-- `t2` grows. -/
  t2 : d.t2 ⊆ e.t2
  /-- `K` grows. -/
  K : d.K ⊆ e.K

theorem Le.refl (d : NbhdData κ) : d.Le d := ⟨subset_rfl, subset_rfl, subset_rfl⟩

theorem Le.trans {d e f : NbhdData κ} (h : d.Le e) (h' : e.Le f) : d.Le f :=
  ⟨h.t1.trans h'.t1, h.t2.trans h'.t2, h.K.trans h'.K⟩

open Classical in
/-- The union of two data. -/
def union (d e : NbhdData κ) : NbhdData κ := ⟨d.t1 ∪ e.t1, d.t2 ∪ e.t2, d.K ∪ e.K⟩

theorem le_union_left (d e : NbhdData κ) : d.Le (d.union e) := by
  classical
  exact ⟨Finset.subset_union_left, Finset.subset_union_left, Finset.subset_union_left⟩

theorem le_union_right (d e : NbhdData κ) : e.Le (d.union e) := by
  classical
  exact ⟨Finset.subset_union_right, Finset.subset_union_right, Finset.subset_union_right⟩

theorem mem_union_t1 {d e : NbhdData κ} {ξ : Stage κ} :
    ξ ∈ (d.union e).t1 ↔ ξ ∈ d.t1 ∨ ξ ∈ e.t1 := by
  classical
  simp [union]

theorem mem_union_t2 {d e : NbhdData κ} {p : Stage κ × ℕ} :
    p ∈ (d.union e).t2 ↔ p ∈ d.t2 ∨ p ∈ e.t2 := by
  classical
  simp [union]

theorem mem_union_K {d e : NbhdData κ} {y : Pt κ} :
    y ∈ (d.union e).K ↔ y ∈ d.K ∨ y ∈ e.K := by
  classical
  simp [union]

theorem Valid.union {x : Pt κ} {d e : NbhdData κ} (hd : d.Valid x) (he : e.Valid x) :
    (d.union e).Valid x where
  t1_served ξ h := (mem_union_t1.1 h).elim (hd.t1_served ξ) (he.t1_served ξ)
  t2_mem p h := (mem_union_t2.1 h).elim (hd.t2_mem p) (he.t2_mem p)
  K_sub y h := (mem_union_K.1 h).elim (hd.K_sub y) (he.K_sub y)

/-- The empty datum. -/
def empty : NbhdData κ := ⟨∅, ∅, ∅⟩

theorem valid_empty (x : Pt κ) : (empty : NbhdData κ).Valid x :=
  ⟨by simp [empty], by simp [empty], by simp [empty]⟩

/-- The truncation of a datum at `ξ`: the stages below `ξ`, with `K` kept. -/
def trunc (d : NbhdData κ) (ξ : Stage κ) : NbhdData κ :=
  ⟨d.t1.filter (· < ξ), d.t2.filter (·.1 < ξ), d.K⟩

theorem trunc_le (d : NbhdData κ) (ξ : Stage κ) : (d.trunc ξ).Le d :=
  ⟨Finset.filter_subset _ _, Finset.filter_subset _ _, subset_rfl⟩

theorem Le.trunc {d e : NbhdData κ} (h : d.Le e) (ξ : Stage κ) : (d.trunc ξ).Le (e.trunc ξ) :=
  ⟨Finset.filter_subset_filter _ h.t1, Finset.filter_subset_filter _ h.t2, h.K⟩

end NbhdData

open NbhdData

/-- The neighbourhood `V_{t¹,t²,K}(x)` of the paper: the points with the side of `x` at every
stage of `t1`, in `G^n_ξ` for every `(ξ, n) ∈ t2`, of height at most that of `x`, and not in
`K`. -/
def nbhd (x : Pt κ) (d : NbhdData κ) : Set (Pt κ) :=
  {y | (∀ ξ ∈ d.t1, sideAt ξ y = sideAt ξ x) ∧ (∀ p ∈ d.t2, y ∈ reqGset p.1 p.2) ∧
    y.2 ≤ x.2 ∧ y ∉ d.K}

theorem nbhd_anti {x : Pt κ} {d e : NbhdData κ} (h : d.Le e) : nbhd x e ⊆ nbhd x d :=
  fun _ hy ↦ ⟨fun ξ hξ ↦ hy.1 ξ (h.t1 hξ), fun p hp ↦ hy.2.1 p (h.t2 hp), hy.2.2.1,
    fun hK ↦ hy.2.2.2 (h.K hK)⟩

theorem nbhd_union (x : Pt κ) (d e : NbhdData κ) :
    nbhd x (d.union e) = nbhd x d ∩ nbhd x e := by
  refine Subset.antisymm (fun y hy ↦ ⟨nbhd_anti (le_union_left d e) hy,
    nbhd_anti (le_union_right d e) hy⟩) ?_
  rintro y ⟨hd, he⟩
  refine ⟨fun ξ hξ ↦ ?_, fun p hp ↦ ?_, hd.2.2.1, fun hK ↦ ?_⟩
  · exact (mem_union_t1.1 hξ).elim (hd.1 ξ) (he.1 ξ)
  · exact (mem_union_t2.1 hp).elim (hd.2.1 p) (he.2.1 p)
  · exact (mem_union_K.1 hK).elim hd.2.2.2 he.2.2.2

/-- A valid neighbourhood contains its point. -/
theorem mem_nbhd_self {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) : x ∈ nbhd x d := by
  refine ⟨fun _ _ ↦ rfl, fun p hp ↦ ?_, le_rfl, fun hK ↦ (hd.K_sub x hK).2 rfl⟩
  obtain ⟨Y, hY, hx⟩ := hd.t2_mem p hp
  rwa [reqGset_of_req hY]

theorem nbhd_eq_inter (x : Pt κ) (d : NbhdData κ) :
    nbhd x d = (⋂ ξ ∈ d.t1, {y | sideAt ξ y = sideAt ξ x}) ∩ (⋂ p ∈ d.t2, reqGset p.1 p.2) ∩
      ({y | y.2 ≤ x.2} ∩ ⋂ z ∈ d.K, ({z}ᶜ : Set (Pt κ))) := by
  ext y
  simp only [nbhd, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨⟨h1, h2⟩, h3, fun z hz hyz ↦ h4 (hyz ▸ hz)⟩
  · rintro ⟨⟨h1, h2⟩, h3, h4⟩
    exact ⟨h1, h2, h3, fun hK ↦ h4 y hK rfl⟩

/-- `V_{t¹,t²,K}(x)` is open in the topology generated by `base0` and the sets added at the stages
of `s`, provided `s` contains the stages of the datum. -/
theorem isOpen_nbhd {s : Set (Stage κ)} {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x)
    (h1 : ∀ ξ ∈ d.t1, ξ ∈ s) (h2 : ∀ p ∈ d.t2, p.1 ∈ s) :
    IsOpen[generateFrom (subbaseOf Served s)] (nbhd x d) := by
  let _ : TopologicalSpace (Pt κ) := generateFrom (subbaseOf Served s)
  have hstage : ∀ η ∈ s, ∀ u ∈ stageSets Served η, IsOpen u := fun η hη u hu ↦
    isOpen_generateFrom_of_mem (Or.inr (mem_biUnion hη hu))
  rw [nbhd_eq_inter]
  refine ((isOpen_biInter_finset fun ξ hξ ↦ ?_).inter
    (isOpen_biInter_finset fun p hp ↦ ?_)).inter
    (IsOpen.inter ?_ (isOpen_biInter_finset fun z _ ↦ ?_))
  · obtain ⟨c, hc, -⟩ := (served_iff ξ).1 (hd.t1_served ξ hξ)
    refine hstage ξ (h1 ξ hξ) _ (Or.inl ⟨hd.t1_served ξ hξ, ?_⟩)
    have : {y | sideAt ξ y = sideAt ξ x} = piece c (side c x) := by
      ext y; simp [piece, sideAt_of_req hc]
    rw [this]
    simp only [reqPieces, hc, Sum.elim_inr, coverPieces]
    cases side c x <;> simp
  · obtain ⟨Y, hY, -⟩ := hd.t2_mem p hp
    refine hstage p.1 (h2 p hp) _ (Or.inr ?_)
    simp only [reqG, hY, Sum.elim_inl, reqGset_of_req hY]
    exact mem_range_self _
  · obtain ⟨ν, hν⟩ := exists_wset_eq (κ := κ) x.2
    rw [← hν]
    exact isOpen_generateFrom_of_mem (Or.inl (Or.inl (mem_range_self ν)))
  · exact isOpen_generateFrom_of_mem (Or.inl (Or.inr (mem_range_self z)))

/-- `V_{t¹,t²,K}(x)` is open in Balogh's topology. -/
theorem isOpen_nbhd_baloghTop {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) :
    IsOpen[baloghTop κ] (nbhd x d) :=
  isOpen_nbhd hd (fun _ _ ↦ mem_univ _) fun _ _ ↦ mem_univ _

/-- `V_{t¹,t²,K}(x)` is a neighbourhood of `x` in Balogh's space. -/
theorem nbhd_mem_nhds {x : BaloghX κ} {d : NbhdData κ} (hd : d.Valid x) :
    (nbhd x d : Set (BaloghX κ)) ∈ 𝓝 x :=
  @IsOpen.mem_nhds (BaloghX κ) _ _ _ (isOpen_nbhd_baloghTop hd) (mem_nbhd_self hd)

/-! ## The neighbourhood base -/

/-- The sets `V_{t¹,t²,K}(x)` form a neighbourhood base at `x` in the topology generated by `base0`
and the sets added at the stages of `s`, with data whose stages lie in `s`. -/
theorem exists_nbhd_subset {s : Set (Stage κ)} {U : Set (Pt κ)}
    (hU : IsOpen[generateFrom (subbaseOf Served s)] U) {x : Pt κ} (hx : x ∈ U) :
    ∃ d : NbhdData κ, d.Valid x ∧ (∀ ξ ∈ d.t1, ξ ∈ s) ∧ (∀ p ∈ d.t2, p.1 ∈ s) ∧
      nbhd x d ⊆ U := by
  induction hU generalizing x with
  | basic u hu =>
    rcases hu with (⟨ν, rfl⟩ | ⟨z, rfl⟩) | hu
    · refine ⟨empty, valid_empty x, by simp [empty], by simp [empty], fun y hy ↦ ?_⟩
      exact lt_of_le_of_lt hy.2.2.1 hx
    · by_cases hz : z.2 ≤ x.2
      · have hxz : x ≠ z := hx
        refine ⟨⟨∅, ∅, {z}⟩, ⟨by simp, by simp, ?_⟩, by simp, by simp, fun y hy hyz ↦ ?_⟩
        · simp only [Finset.mem_singleton]
          rintro y rfl
          exact ⟨hz, hxz.symm⟩
        · exact hy.2.2.2 (Finset.mem_singleton.2 hyz)
      · refine ⟨empty, valid_empty x, by simp [empty], by simp [empty], fun y hy hyz ↦ ?_⟩
        exact hz (hyz ▸ hy.2.2.1)
    · obtain ⟨η, hη, hu⟩ := mem_iUnion₂.1 hu
      rcases hu with ⟨hser, hu⟩ | hu
      · obtain ⟨c, hc, -⟩ := (served_iff η).1 hser
        simp only [reqPieces, hc, Sum.elim_inr, coverPieces, mem_insert_iff,
          mem_singleton_iff] at hu
        have hux : u = piece c (side c x) := by
          rcases hu with rfl | rfl <;> exact (congrArg (piece c) hx).symm
        refine ⟨⟨{η}, ∅, ∅⟩, ⟨by simpa using hser, by simp, by simp⟩, by simpa using hη,
          by simp, fun y hy ↦ ?_⟩
        have := hy.1 η (Finset.mem_singleton_self η)
        rw [sideAt_of_req hc, sideAt_of_req hc] at this
        rw [hux]
        exact this
      · cases hY : req κ η with
        | inr c => simp [reqG, hY] at hu
        | inl Y =>
          simp only [reqG, hY, Sum.elim_inl, mem_range] at hu
          obtain ⟨n, rfl⟩ := hu
          refine ⟨⟨∅, {(η, n)}, ∅⟩, ⟨by simp, ?_, by simp⟩, by simp, by simpa using hη,
            fun y hy ↦ ?_⟩
          · simp only [Finset.mem_singleton]
            rintro p rfl
            exact ⟨Y, hY, hx⟩
          · have := hy.2.1 (η, n) (Finset.mem_singleton_self _)
            rwa [reqGset_of_req hY] at this
  | univ =>
    exact ⟨empty, valid_empty x, by simp [empty], by simp [empty], subset_univ _⟩
  | inter u v _ _ ihu ihv =>
    obtain ⟨d, hd, hd1, hd2, hdu⟩ := ihu hx.1
    obtain ⟨e, he, he1, he2, hev⟩ := ihv hx.2
    refine ⟨d.union e, hd.union he, fun ξ hξ ↦ ?_, fun p hp ↦ ?_, ?_⟩
    · exact (mem_union_t1.1 hξ).elim (hd1 ξ) (he1 ξ)
    · exact (mem_union_t2.1 hp).elim (hd2 p) (he2 p)
    · rw [nbhd_union]
      exact inter_subset_inter hdu hev
  | sUnion S _ ih =>
    obtain ⟨u, huS, hxu⟩ := mem_sUnion.1 hx
    obtain ⟨d, hd, hd1, hd2, hdu⟩ := ih u huS hxu
    exact ⟨d, hd, hd1, hd2, hdu.trans (subset_sUnion_of_mem huS)⟩

/-- The neighbourhood base at `x` in Balogh's space. -/
theorem exists_nbhd_subset_baloghTop {U : Set (Pt κ)} (hU : IsOpen[baloghTop κ] U) {x : Pt κ}
    (hx : x ∈ U) : ∃ d : NbhdData κ, d.Valid x ∧ nbhd x d ⊆ U := by
  obtain ⟨d, hd, -, -, h⟩ := exists_nbhd_subset hU hx
  exact ⟨d, hd, h⟩

/-- For a set open in `topBelow η`, the neighbourhood can be chosen with all stages below `η`. -/
theorem exists_nbhd_subset_topBelow {η : Stage κ} {U : Set (Pt κ)} (hU : IsOpen[topBelow η] U)
    {x : Pt κ} (hx : x ∈ U) :
    ∃ d : NbhdData κ, d.Valid x ∧ (∀ ξ ∈ d.t1, ξ < η) ∧ (∀ p ∈ d.t2, p.1 < η) ∧
      nbhd x d ⊆ U :=
  exists_nbhd_subset hU hx

/-! ## Complete neighbourhoods (Definition 2.4, Lemma 2.5) -/

namespace NbhdData

/-- Definition 2.4 of the paper: `V_{t¹,t²,K}(x)` is complete if for every `ξ ∈ t¹` the truncation
`V_{t¹|ξ,t²|ξ,K}(x)` lies in the member `U^{x(ξ)}_ξ` of the cover at `ξ`. -/
def Complete (x : Pt κ) (d : NbhdData κ) : Prop :=
  ∀ ξ ∈ d.t1, nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x)

open Classical in
/-- The failing indices of a datum: the stages `ξ ∈ t¹` at which completeness fails. -/
def failing (x : Pt κ) (d : NbhdData κ) : Finset (Stage κ) :=
  d.t1.filter fun ξ ↦ ¬ nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x)

theorem mem_failing {x : Pt κ} {d : NbhdData κ} {ξ : Stage κ} :
    ξ ∈ d.failing x ↔ ξ ∈ d.t1 ∧ ¬ nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x) := by
  classical
  simp [failing]

theorem complete_of_failing_eq_empty {x : Pt κ} {d : NbhdData κ} (h : d.failing x = ∅) :
    d.Complete x := by
  intro ξ hξ
  by_contra hc
  have : ξ ∈ d.failing x := mem_failing.2 ⟨hξ, hc⟩
  simp [h] at this

/-- The complete neighbourhood lies in the member of the cover at every stage of `t¹`. -/
theorem Complete.nbhd_subset {x : Pt κ} {d : NbhdData κ} (hc : d.Complete x) {ξ : Stage κ}
    (hξ : ξ ∈ d.t1) : nbhd x d ⊆ reqPart ξ (sideAt ξ x) :=
  (nbhd_anti (d.trunc_le ξ)).trans (hc ξ hξ)

/-- One step of the proof of Lemma 2.5: repairing the greatest failing index `η` gives an
extension all of whose failing indices are below `η`. -/
theorem exists_step {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) {η : Stage κ}
    (hη : η ∈ d.failing x) (hmax : ∀ ξ ∈ d.failing x, ξ ≤ η) :
    ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ ∀ ξ ∈ d'.failing x, ξ < η := by
  have hηt := (mem_failing.1 hη).1
  have hser := hd.t1_served η hηt
  obtain ⟨e, he, he1, he2, heU⟩ :=
    exists_nbhd_subset_topBelow (isOpen_reqPart hser (sideAt η x)) (mem_reqPart_sideAt hser x)
  refine ⟨d.union e, hd.union he, le_union_left d e, fun ξ hξ ↦ ?_⟩
  obtain ⟨hξt, hξf⟩ := mem_failing.1 hξ
  by_contra hlt
  rcases (le_of_not_gt hlt).eq_or_lt with rfl | hgt
  · -- the repaired index
    refine hξf ((nbhd_anti ?_).trans heU)
    refine ⟨fun ξ' h' ↦ ?_, fun p h' ↦ ?_, (le_union_right d e).K⟩
    · exact Finset.mem_filter.2 ⟨(le_union_right d e).t1 h', he1 ξ' h'⟩
    · exact Finset.mem_filter.2 ⟨(le_union_right d e).t2 h', he2 p h'⟩
  · -- an index above the repaired one
    have hξd : ξ ∈ d.t1 := (mem_union_t1.1 hξt).resolve_right fun h ↦
      lt_asymm hgt (he1 ξ h)
    have hgood : nbhd x (d.trunc ξ) ⊆ reqPart ξ (sideAt ξ x) := by
      by_contra hbad
      exact absurd (hmax ξ (mem_failing.2 ⟨hξd, hbad⟩)) (not_le.2 hgt)
    exact hξf ((nbhd_anti ((le_union_left d e).trunc ξ)).trans hgood)

theorem exists_complete_ext_aux (x : Pt κ) (η : Stage κ) :
    ∀ d : NbhdData κ, d.Valid x → (∀ ξ ∈ d.failing x, ξ < η) →
      ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ d'.Complete x := by
  induction η using WellFoundedLT.induction with
  | ind η ih =>
    intro d hd hlt
    by_cases hne : (d.failing x).Nonempty
    · set η₀ := (d.failing x).max' hne
      obtain ⟨d', hd', hle, hlt'⟩ := exists_step hd ((d.failing x).max'_mem hne)
        fun ξ hξ ↦ (d.failing x).le_max' ξ hξ
      obtain ⟨d'', hd'', hle', hc⟩ :=
        ih η₀ (hlt η₀ ((d.failing x).max'_mem hne)) d' hd' hlt'
      exact ⟨d'', hd'', hle.trans hle', hc⟩
    · exact ⟨d, hd, Le.refl d,
        complete_of_failing_eq_empty (Finset.not_nonempty_iff_eq_empty.1 hne)⟩

end NbhdData

/-- **Completeness Lemma** (Lemma 2.5 of Balogh's paper): every valid neighbourhood datum at `x`
has a complete valid extension. The proof follows the paper; we induct on the greatest failing
index. -/
theorem exists_complete_ext {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) :
    ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ d'.Complete x := by
  by_cases hne : (d.failing x).Nonempty
  · obtain ⟨d', hd', hle, hlt⟩ := exists_step hd ((d.failing x).max'_mem hne)
      fun ξ hξ ↦ (d.failing x).le_max' ξ hξ
    obtain ⟨d'', hd'', hle', hc⟩ := exists_complete_ext_aux x _ d' hd' hlt
    exact ⟨d'', hd'', hle.trans hle', hc⟩
  · exact ⟨d, hd, Le.refl d,
      complete_of_failing_eq_empty (Finset.not_nonempty_iff_eq_empty.1 hne)⟩

/-- A complete valid datum at `x` whose `t¹` contains a given served stage `ξ₀` (property (N-1)
in the construction of the system of complete neighbourhoods). -/
theorem exists_complete_mem (x : Pt κ) {ξ₀ : Stage κ} (hξ₀ : Served ξ₀) :
    ∃ d : NbhdData κ, d.Valid x ∧ d.Complete x ∧ ξ₀ ∈ d.t1 := by
  obtain ⟨d, hd, hle, hc⟩ :=
    exists_complete_ext (d := ⟨{ξ₀}, ∅, ∅⟩) (x := x) ⟨by simpa using hξ₀, by simp, by simp⟩
  exact ⟨d, hd, hc, hle.t1 (Finset.mem_singleton_self ξ₀)⟩

open Classical in
/-- Extending a valid datum by one more served stage `θ` and completing (used for property (N-2)
in the construction of the system of complete neighbourhoods). -/
theorem exists_complete_insert {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) {θ : Stage κ}
    (hθ : Served θ) :
    ∃ d' : NbhdData κ, d'.Valid x ∧ d.Le d' ∧ θ ∈ d'.t1 ∧ d'.Complete x := by
  have hv : (NbhdData.Valid x ⟨insert θ d.t1, d.t2, d.K⟩) :=
    ⟨fun ξ h ↦ (Finset.mem_insert.1 h).elim (fun h ↦ h ▸ hθ) (hd.t1_served ξ), hd.t2_mem,
      hd.K_sub⟩
  obtain ⟨d', hd', hle, hc⟩ := exists_complete_ext hv
  exact ⟨d', hd', ⟨(Finset.subset_insert θ d.t1).trans hle.t1, hle.t2, hle.K⟩,
    hle.t1 (Finset.mem_insert_self θ d.t1), hc⟩

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.Morita.Balogh.ChoiceDefs
section _Consolidated_009

/-!
# Balogh's spaces: the system of complete neighbourhoods (definitions)

Balogh's construction fixes, for every point `x` and every index `γ < κ`, a complete
neighbourhood `V_γ(x)` with two properties:

* (N-1) the `γ`th neighbourhood of every point uses the `γ`th chosen stage `ξs γ`;
* (N-2) if `β` is a column whose controlling triple is valid and lies below `β`, `x` lies in the
  set `A_β`, and the stage `θ` is used by some neighbourhood of `x`, then for every `μ` the stage
  `θ` is used by some neighbourhood of the point `(β, μ)`.

This file states the interface: the index type `Kap κ` (the initial ordinal of `κ` as a type)
and the structure `NbhdSystem κ ξs` of such systems. Its existence is proved in
`TopologyByExample.OpenProblems.Solutions.Morita.Balogh.Choice`.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §3 (the neighbourhoods `V_γ(x)` with (N-1) and (N-2)).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Morita.Balogh

/-- κ-indexing type: the initial ordinal of κ as a type. -/
abbrev Kap (κ : Cardinal.{0}) : Type := κ.ord.ToType

/-- A system of complete neighbourhoods with Balogh's properties (N-1) and (N-2), for the
stages `ξs`. -/
structure NbhdSystem (κ : Cardinal.{0}) (ξs : Kap κ → Stage κ) where
  /-- The datum of the `γ`th neighbourhood `V_γ(x)` of `x`. -/
  d : Kap κ → Pt κ → NbhdData κ
  /-- Every datum is valid at its point. -/
  valid : ∀ γ x, (d γ x).Valid x
  /-- Every neighbourhood is complete. -/
  complete : ∀ γ x, (d γ x).Complete x
  /-- (N-1): the `γ`th neighbourhood uses the stage `ξs γ`. -/
  n1 : ∀ γ x, ξs γ ∈ (d γ x).t1
  /-- (N-2): stages used at points of `A_β` are used at every point of column `β`. -/
  n2 : ∀ (β : Col κ), (ctrl κ β).Valid → (∀ α ∈ (ctrl κ β).A0, α < β) →
    ∀ (x : Pt κ), x.1 ∈ (ctrl κ β).A0 → ∀ γ θ, θ ∈ (d γ x).t1 →
    ∀ μ : Omega1, ∃ γ', θ ∈ (d γ' (β, μ)).t1

end TopologyByExample.Morita.Balogh

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.Morita.Balogh.Assembly
section _Consolidated_010

/-!
# Balogh's spaces: assembly

This file assembles Balogh's theorem `BaloghSpaces` from two inputs:

* the existence of a system of complete neighbourhoods `NbhdSystem κ ξs` for every family of
  served stages `ξs`, and
* `MainLemmaStatement κ`: Balogh's non-refinement argument (§§3–4 of the paper), which says that
  given such a system for the stages serving the covers `(W_{μ_γ}, X \ Z_γ)`, the closed sets
  `Z_γ ⊆ W_{μ_γ}` do not cover the space.

The space is `BaloghX κ`. It is `T₁` and normal, a Morita P-space because every open set is open
in the order topology on each column and every `Y × ω₁` is a `G_δ`, and the row prefixes
`Wset μ` form an increasing open ω₁-cover continuous at limits. A family of at most `κ` closed
sets, each inside some `Wset μ`, is reindexed by `Kap κ` and shown not to cover the space by the
main lemma.

## Main results

* `MainLemmaStatement`: the statement of Balogh's main lemma.
* `baloghSpaces_of`: `BaloghSpaces` follows from the two inputs above.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Theorem 1.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal Topology

namespace TopologyByExample.Morita.Balogh

/-- Balogh's §3–4 non-refinement argument, as proved in MainLemma (statement fixed here). -/
def MainLemmaStatement (κ : Cardinal.{0}) : Prop :=
  ∀ (ξs : Kap κ → Stage κ), (∀ γ, Served (ξs γ)) → NbhdSystem κ ξs →
    ∀ (Z : Kap κ → Set (Pt κ)) (μs : Kap κ → Omega1),
      (∀ γ, IsClosed[baloghTop κ] (Z γ)) → (∀ γ, Z γ ⊆ Wset (μs γ)) →
      (∀ γ, req κ (ξs γ) = .inr (Wset (μs γ), (Z γ)ᶜ)) → ⋃ γ, Z γ ≠ univ

/-- The row prefixes of `BaloghX κ` form a nonshrinking ω₁-cover, given the main lemma. -/
def nonshrinkingCover {κ : Cardinal.{0}} (hκ : ℵ₁ ≤ κ)
    (hC : ∀ ξs : Kap κ → Stage κ, (∀ γ, Served (ξs γ)) → Nonempty (NbhdSystem κ ξs))
    (hM : MainLemmaStatement κ) : NonshrinkingCover κ (BaloghX κ) where
  W := Wset
  isOpen := isOpen_Wset
  mono := wset_mono
  cover := iUnion_wset
  cont := wset_cont
  noRefine := by
    intro ι F hι hF hW hcov
    choose μ hμ using hW
    have hne : Nonempty ι := by
      have h₁ : Nonempty (Col κ) := Cardinal.mk_ne_zero_iff.1 (by
        rw [mk_col]; exact Cardinal.power_ne_zero _ two_ne_zero)
      have h₂ : Nonempty Omega1 := Cardinal.mk_ne_zero_iff.1 (by
        rw [Cardinal.mk_ord_toType]; exact Cardinal.aleph_pos 1 |>.ne')
      obtain ⟨i, -⟩ := mem_iUnion.1
        (hcov ▸ mem_univ ((Classical.arbitrary (Col κ), Classical.arbitrary Omega1) : Pt κ))
      exact ⟨i⟩
    have hle : #ι ≤ #(Kap κ) := by rwa [Cardinal.mk_ord_toType]
    obtain ⟨f⟩ := hle
    set e : Kap κ → ι := Function.invFun f
    have he : Function.Surjective e := Function.invFun_surjective f.injective
    set Z : Kap κ → Set (Pt κ) := fun γ ↦ F (e γ)
    have hZc : ∀ γ, IsClosed[baloghTop κ] (Z γ) := fun γ ↦ hF (e γ)
    have hZW : ∀ γ, Z γ ⊆ Wset (μ (e γ)) := fun γ ↦ hμ (e γ)
    have hserve : ∀ γ, ∃ ξ, Served ξ ∧ req κ ξ = .inr (Wset (μ (e γ)), (Z γ)ᶜ) := by
      intro γ
      refine exists_served hκ ?_ (isOpen_Wset _) (hZc γ).isOpen_compl
      exact eq_univ_of_forall fun x ↦ by
        by_cases hx : x ∈ Z γ
        · exact Or.inl (hZW γ hx)
        · exact Or.inr hx
    choose ξs hξs hreq using hserve
    obtain ⟨N⟩ := hC ξs hξs
    refine hM ξs hξs N Z (fun γ ↦ μ (e γ)) hZc hZW hreq ?_
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x)
    obtain ⟨γ, rfl⟩ := he i
    exact mem_iUnion.2 ⟨γ, hi⟩

/-- **Balogh's theorem**, assembled: if complete neighbourhood systems exist for all served
stages and the main lemma holds, then for every `κ ≥ ℵ₁` the space `BaloghX κ` is a normal `T₁`
Morita P-space with a nonshrinking ω₁-cover for `κ`. -/
theorem baloghSpaces_of
    (hC : ∀ κ : Cardinal.{0}, ℵ₁ ≤ κ → ∀ ξs : Kap κ → Stage κ, (∀ γ, Served (ξs γ)) →
      Nonempty (NbhdSystem κ ξs))
    (hM : ∀ κ : Cardinal.{0}, ℵ₁ ≤ κ → MainLemmaStatement κ) : BaloghSpaces := by
  intro κ hκ
  refine ⟨BaloghX κ, inferInstance, inferInstance, normalSpace hκ, ?_,
    ⟨nonshrinkingCover hκ (hC κ hκ) (hM κ hκ)⟩⟩
  exact isMoritaPSpace_of_orderly_of_isGδ (baloghTop κ) (fun _ hU c ↦ isOpen_sec hU c)
    (exists_open_seq_iInter_eq hκ)

end TopologyByExample.Morita.Balogh

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.Morita.Balogh.Choice
section _Consolidated_011

/-!
# Balogh's spaces: constructing the system of complete neighbourhoods

Given served stages `ξs γ` (`γ < κ`), we build a system `NbhdSystem κ ξs` of complete
neighbourhoods `V_γ(x)` with Balogh's properties (N-1) and (N-2).

1. For (N-1) alone, complete the neighbourhood with `t¹ = {ξs γ}` and `t²`, `K` empty (`seed`).
2. For (N-2), recurse on the column `β`. Let `T_β` be the set of stages used by the final
   neighbourhoods of the points of the columns of `A0_β` below `β`. When `T_β` can be enumerated
   by `κ` as `⟨θ_γ : γ < κ⟩` (which is the case if the triple of `β` is valid and `A0_β` lies
   below `β`: then `T_β` has at most `κ · ℵ₁ · κ · ℵ₀ = κ` members and is nonempty), the `γ`th
   neighbourhood of `(β, μ)` is a completion of the seed with `θ_γ` added (`insertStage`);
   otherwise it is the seed.

Since the neighbourhoods of points of `A_β` are fixed before column `β` is reached, the stages
referred to in (N-2) are exactly those of `T_β`.

## Main results

* `exists_nbhdSystem`: for `ℵ₁ ≤ κ` and served stages `ξs`, a system of complete neighbourhoods
  with (N-1) and (N-2) exists.

The construction is Balogh's; the organisation of the recursion (a single well-founded recursion
on the column, with values `Omega1 → Kap κ → NbhdData κ`) is ours, in the manner of
`TopologyByExample.OpenProblems.Solutions.TbeOp0381.Choice`. Nothing here is claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §3 (the neighbourhoods `V_γ(x)` with (N-1) and (N-2)).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Cardinal

namespace TopologyByExample.Morita.Balogh

namespace Choice

variable {κ : Cardinal.{0}}

open Classical in
/-- A complete valid extension of `d` at `x` using the stage `θ`, when `d` is valid at `x` and
`θ` is served; otherwise `d` itself. -/
def insertStage (x : Pt κ) (d : NbhdData κ) (θ : Stage κ) : NbhdData κ :=
  if h : d.Valid x ∧ Served θ then (exists_complete_insert h.1 h.2).choose else d

theorem insertStage_spec {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) (hc : d.Complete x)
    (θ : Stage κ) :
    (insertStage x d θ).Valid x ∧ (insertStage x d θ).Complete x ∧ d.Le (insertStage x d θ) := by
  unfold insertStage
  split_ifs with h
  · obtain ⟨h1, h2, -, h4⟩ := (exists_complete_insert h.1 h.2).choose_spec
    exact ⟨h1, h4, h2⟩
  · exact ⟨hd, hc, NbhdData.Le.refl d⟩

theorem mem_insertStage {x : Pt κ} {d : NbhdData κ} (hd : d.Valid x) {θ : Stage κ}
    (hθ : Served θ) : θ ∈ (insertStage x d θ).t1 := by
  unfold insertStage
  split_ifs with h
  · exact (exists_complete_insert h.1 h.2).choose_spec.2.2.1
  · exact absurd ⟨hd, hθ⟩ h

variable (ξs : Kap κ → Stage κ)

open Classical in
/-- Step 1: a complete valid datum at `x` using `ξs γ` (the empty datum if `ξs γ` is not
served). -/
def seed (γ : Kap κ) (x : Pt κ) : NbhdData κ :=
  if h : Served (ξs γ) then (exists_complete_mem x h).choose else NbhdData.empty

variable {ξs}

theorem seed_spec (hξ : ∀ γ, Served (ξs γ)) (γ : Kap κ) (x : Pt κ) :
    (seed ξs γ x).Valid x ∧ (seed ξs γ x).Complete x ∧ ξs γ ∈ (seed ξs γ x).t1 := by
  unfold seed
  split_ifs with h
  · exact (exists_complete_mem x h).choose_spec
  · exact absurd (hξ γ) h

variable (ξs)

/-- The stages used, at the earlier columns of `A0_β`, by the neighbourhoods `IH`. -/
def usedBelow (β : Col κ) (IH : ∀ α, α < β → Omega1 → Kap κ → NbhdData κ) : Set (Stage κ) :=
  {θ | ∃ α, ∃ h : α < β, α ∈ (ctrl κ β).A0 ∧ ∃ μ γ, θ ∈ (IH α h μ γ).t1}

/-- An enumeration by `κ` of the stages `T`, by served stages. -/
def Enumerates (T : Set (Stage κ)) (f : Kap κ → Stage κ) : Prop :=
  (∀ θ ∈ T, ∃ γ, f γ = θ) ∧ ∀ γ, Served (f γ)

open Classical in
/-- Step 2, at the column `β`: the neighbourhoods of the points `(β, μ)`, given those of the
earlier columns. -/
def nbhdStep (β : Col κ) (IH : ∀ α, α < β → Omega1 → Kap κ → NbhdData κ) :
    Omega1 → Kap κ → NbhdData κ :=
  if h : ∃ f, Enumerates (usedBelow β IH) f then
    fun μ γ ↦ insertStage (β, μ) (seed ξs γ (β, μ)) (h.choose γ)
  else fun μ γ ↦ seed ξs γ (β, μ)

/-- The final neighbourhoods, column by column. -/
def nbhdCol : Col κ → Omega1 → Kap κ → NbhdData κ :=
  wellFounded_lt.fix (nbhdStep ξs)

theorem nbhdCol_eq (β : Col κ) : nbhdCol ξs β = nbhdStep ξs β fun α _ ↦ nbhdCol ξs α := by
  rw [nbhdCol, WellFounded.fix_eq]

variable {ξs}

theorem nbhdCol_spec (hξ : ∀ γ, Served (ξs γ)) (β : Col κ) (μ : Omega1) (γ : Kap κ) :
    (nbhdCol ξs β μ γ).Valid (β, μ) ∧ (nbhdCol ξs β μ γ).Complete (β, μ) ∧
      ξs γ ∈ (nbhdCol ξs β μ γ).t1 := by
  obtain ⟨hv, hc, hm⟩ := seed_spec hξ γ (β, μ)
  rw [nbhdCol_eq]
  unfold nbhdStep
  split_ifs with h
  · obtain ⟨hv', hc', hle⟩ := insertStage_spec hv hc (h.choose γ)
    exact ⟨hv', hc', hle.t1 hm⟩
  · exact ⟨hv, hc, hm⟩

/-- When the triple of `β` is valid and lies below `β`, the stages used at the earlier columns
of `A0_β` can be enumerated by `κ`, provided some stage is used there. -/
theorem exists_enumerates (hκ : ℵ₁ ≤ κ) (hξ : ∀ γ, Served (ξs γ)) {β : Col κ}
    (hβ : (ctrl κ β).Valid) {θ₀ : Stage κ}
    (hθ₀ : θ₀ ∈ usedBelow β fun α _ ↦ nbhdCol ξs α) :
    ∃ f, Enumerates (usedBelow β fun α _ ↦ nbhdCol ξs α) f := by
  set T := usedBelow β fun α _ ↦ nbhdCol ξs α
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_aleph 1 |>.trans hκ
  have hsub : T ⊆ ⋃ i : (ctrl κ β).A0 × Omega1 × Kap κ,
      ((nbhdCol ξs i.1 i.2.1 i.2.2).t1 : Set (Stage κ)) := by
    intro θ hθ'
    obtain ⟨α, _, hα, μ, γ, hθ⟩ := hθ'
    exact mem_iUnion.2 ⟨(⟨α, hα⟩, μ, γ), hθ⟩
  have hcard : #T ≤ #(Kap κ) := by
    refine (mk_le_mk_of_subset hsub).trans ((mk_iUnion_le _).trans ?_)
    have hfin : (⨆ i : (ctrl κ β).A0 × Omega1 × Kap κ,
        #((nbhdCol ξs i.1 i.2.1 i.2.2).t1 : Set (Stage κ))) ≤ ℵ₀ :=
      ciSup_le' fun i ↦ (Finset.finite_toSet _).lt_aleph0.le
    have hι : #((ctrl κ β).A0 × Omega1 × Kap κ) ≤ κ := by
      simp only [mk_prod, lift_id, mk_ord_toType, hβ.card_A0]
      calc κ * (ℵ₁ * κ) ≤ κ * (κ * κ) := by gcongr
        _ = κ := by rw [mul_eq_self hκ0, mul_eq_self hκ0]
    rw [mk_ord_toType]
    calc _ ≤ κ * ℵ₀ := mul_le_mul' hι hfin
      _ = κ := mul_aleph0_eq hκ0
  obtain ⟨g⟩ := hcard
  have : Nonempty T := ⟨⟨θ₀, hθ₀⟩⟩
  refine ⟨fun γ ↦ (Function.invFun g γ).val, fun θ hθ ↦ ?_, fun γ ↦ ?_⟩
  · obtain ⟨γ, hγ⟩ := Function.invFun_surjective g.injective ⟨θ, hθ⟩
    exact ⟨γ, congrArg Subtype.val hγ⟩
  · obtain ⟨α, _, _, μ, γ', hθ⟩ := (Function.invFun g γ).property
    exact (nbhdCol_spec hξ α μ γ').1.t1_served _ hθ

end Choice

open Choice

/-- **The system of complete neighbourhoods** (Balogh, §3): for `ℵ₁ ≤ κ` and served stages
`ξs γ`, there are complete neighbourhoods `V_γ(x)` with (N-1) and (N-2). The neighbourhoods of
the column `β` are built after those of all earlier columns; when the triple of `β` is valid and
lies below `β`, they absorb the (at most `κ`) stages used at the points of `A_β`. -/
theorem exists_nbhdSystem {κ : Cardinal.{0}} (hκ : ℵ₁ ≤ κ) (ξs : Kap κ → Stage κ)
    (hξ : ∀ γ, Served (ξs γ)) : Nonempty (NbhdSystem κ ξs) := by
  refine ⟨⟨fun γ x ↦ nbhdCol ξs x.1 x.2 γ, fun γ x ↦ (nbhdCol_spec hξ x.1 x.2 γ).1,
    fun γ x ↦ (nbhdCol_spec hξ x.1 x.2 γ).2.1, fun γ x ↦ (nbhdCol_spec hξ x.1 x.2 γ).2.2, ?_⟩⟩
  intro β hβ hlt x hx γ θ hθ μ
  have hT : θ ∈ usedBelow β fun α _ ↦ nbhdCol ξs α := ⟨x.1, hlt _ hx, hx, x.2, γ, hθ⟩
  have hex := exists_enumerates hκ hξ hβ hT
  simp only
  rw [nbhdCol_eq]
  unfold nbhdStep
  rw [dite_eq_left hex]
  obtain ⟨γ', hγ'⟩ := hex.choose_spec.1 θ hT
  refine ⟨γ', ?_⟩
  rw [← hγ']
  exact mem_insertStage (seed_spec hξ γ' (β, μ)).1 (hex.choose_spec.2 γ')

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.Morita.Balogh.Models
section _Consolidated_012

/-!
# Balogh's spaces: the closure sets replacing elementary submodels

In §3 of Z. Balogh, *Nonshrinking open covers and K. Morita's duality conjectures*, Topology
Appl. 115 (2001) 333–341, the proof that the cover by the sets `W_{μ_γ}`, `X \ Z_γ` has no closed
shrinking passes to two elementary submodels `M ∈ N` of size `κ`. We replace them by explicit
sets of size `κ` of stages and columns, closed under the operations that the argument actually
uses (`exists_kappa_closed`). This replacement is our device; the argument itself is Balogh's.

* `stg S γ y`: the stages used by the `γ`th neighbourhood datum of `y`.
* `Param κ`: the parameters `(γ, μ, r¹, r², f¹, T)` of the reflection argument of Balogh's
  Lemma 3.2, the formula `phi`, the families `psi` and a fixed maximal family `bigE S p`, chosen
  once by Zorn's lemma.
* `E1 S MI p`, `kset S MI p`: the members of `bigE S p` whose new stages avoid `MI`, and a fixed
  subset of size `κ` of them.
* `traceWit ξ η`: a column on which the requests at `ξ` and `η` differ.
* `Models S`: the four sets `MI`, `MC` (stages and columns of `M`) and `NI`, `NC` (of `N`) with
  the closure properties recorded in its fields, and `exists_models`.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, §3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

namespace MainArg

variable {κ : Cardinal.{0}} {ξs : Kap κ → Stage κ} (S : NbhdSystem κ ξs)

theorem mk_finite_le (hκ : ℵ₀ ≤ κ) {α : Type} {s : Set α} (hs : s.Finite) : #s ≤ κ :=
  hs.lt_aleph0.le.trans hκ

theorem mk_kap : #(Kap κ) = κ := Cardinal.mk_ord_toType κ

/-! ## Stages used by a neighbourhood datum -/

open Classical in
/-- The stages used by the `γ`th neighbourhood datum of `y`: those of `t¹` and of `t²`. -/
def stg (γ : Kap κ) (y : Pt κ) : Finset (Stage κ) :=
  (S.d γ y).t1 ∪ (S.d γ y).t2.image Prod.fst

theorem mem_stg {γ : Kap κ} {y : Pt κ} {ξ : Stage κ} :
    ξ ∈ stg S γ y ↔ ξ ∈ (S.d γ y).t1 ∨ ∃ n, (ξ, n) ∈ (S.d γ y).t2 := by
  classical
  simp [stg]

theorem mem_stg_of_t1 {γ : Kap κ} {y : Pt κ} {ξ : Stage κ} (h : ξ ∈ (S.d γ y).t1) :
    ξ ∈ stg S γ y := (mem_stg S).2 (Or.inl h)

theorem mem_stg_of_t2 {γ : Kap κ} {y : Pt κ} {q : Stage κ × ℕ} (h : q ∈ (S.d γ y).t2) :
    q.1 ∈ stg S γ y := (mem_stg S).2 (Or.inr ⟨q.2, h⟩)

/-! ## Parameters of the reflection argument -/

variable (κ) in
/-- A parameter `(γ, μ, r¹, r², f¹, T)` of the reflection argument (Balogh's Lemma 3.2): `f¹` is
the set of stages of `r¹` at which the side is `true`. -/
structure Param where
  /-- The index of the neighbourhood. -/
  γ : Kap κ
  /-- The height. -/
  μ : Omega1
  /-- The stages `r¹`. -/
  r1 : Finset (Stage κ)
  /-- The stages `r²`. -/
  r2 : Finset (Stage κ)
  /-- The stages of `r¹` with side `true`. -/
  f1 : Finset (Stage κ)
  /-- The pairs `T`. -/
  T : Finset (Stage κ × ℕ)

namespace Param

open Classical in
/-- The stages occurring in a parameter. -/
def stagesF (p : Param κ) : Finset (Stage κ) := p.r1 ∪ p.r2 ∪ p.f1 ∪ p.T.image Prod.fst

/-- The stages occurring in a parameter, as a set. -/
def stages (p : Param κ) : Set (Stage κ) := ↑p.stagesF

theorem mem_stages {p : Param κ} {ξ : Stage κ} :
    ξ ∈ p.stages ↔ ξ ∈ p.r1 ∨ ξ ∈ p.r2 ∨ ξ ∈ p.f1 ∨ ∃ n, (ξ, n) ∈ p.T := by
  classical
  simp [stages, stagesF]

/-- The stages `r⁰ = r¹ ∪ r²`. -/
def r0 (p : Param κ) : Set (Stage κ) := ↑p.r1 ∪ ↑p.r2

end Param

/-- The formula `φ` of Lemma 3.2 for the column `δ`. -/
def phi (p : Param κ) (δ : Col κ) : Prop :=
  (∀ ξ ∈ p.r1, ξ ∈ (S.d p.γ (δ, p.μ)).t1 ∧ (sideAt ξ (δ, p.μ) = true ↔ ξ ∈ p.f1)) ∧
    ∀ q : Stage κ × ℕ, q.1 ∈ p.r2 → (q ∈ (S.d p.γ (δ, p.μ)).t2 ↔ q ∈ p.T)

/-- The new stages `t⁰_γ(⟨δ, μ⟩) \ r⁰` of the column `δ`. -/
def off (p : Param κ) (δ : Col κ) : Set (Stage κ) := ↑(stg S p.γ (δ, p.μ)) \ p.r0

/-- The property `ψ` of Lemma 3.2: `φ` for every member, and pairwise disjoint new stages. -/
def psi (p : Param κ) (E : Set (Col κ)) : Prop :=
  (∀ δ ∈ E, phi S p δ) ∧ E.Pairwise fun δ δ' ↦ Disjoint (off S p δ) (off S p δ')

theorem exists_maximal_psi (p : Param κ) : ∃ E, Maximal (· ∈ {E | psi S p E}) E := by
  refine zorn_subset _ fun c hc hch ↦ ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
  · rintro δ ⟨s, hs, hδ⟩
    exact (hc hs).1 δ hδ
  · rintro δ ⟨s, hs, hδ⟩ δ' ⟨s', hs', hδ'⟩ hne
    rcases hch.total hs hs' with h | h
    · exact (hc hs').2 (h hδ) hδ' hne
    · exact (hc hs).2 hδ (h hδ') hne

/-- The maximal family `E_p` of Lemma 3.2, fixed once and for all. -/
def bigE (p : Param κ) : Set (Col κ) := (exists_maximal_psi S p).choose

theorem bigE_maximal (p : Param κ) : Maximal (· ∈ {E | psi S p E}) (bigE S p) :=
  (exists_maximal_psi S p).choose_spec

theorem psi_bigE (p : Param κ) : psi S p (bigE S p) := (bigE_maximal S p).1

theorem mem_bigE_of_psi {p : Param κ} {β : Col κ} (h : psi S p (insert β (bigE S p))) :
    β ∈ bigE S p :=
  (bigE_maximal S p).2 h (subset_insert _ _) (mem_insert β _)

/-- The members of `E_p` whose new stages avoid `MI` (the set `E₁` of Lemma 3.2). -/
def E1 (MI : Set (Stage κ)) (p : Param κ) : Set (Col κ) :=
  {δ ∈ bigE S p | Disjoint (off S p δ) MI}

open Classical in
/-- A fixed subset of `E₁` of size `κ`, when there is one. -/
def kset (MI : Set (Stage κ)) (p : Param κ) : Set (Col κ) :=
  if h : κ ≤ #(E1 S MI p) then (Cardinal.le_mk_iff_exists_subset.1 h).choose else ∅

theorem kset_subset (MI : Set (Stage κ)) (p : Param κ) : kset S MI p ⊆ E1 S MI p := by
  unfold kset
  split_ifs with h
  · exact (Cardinal.le_mk_iff_exists_subset.1 h).choose_spec.1
  · exact empty_subset _

theorem mk_kset {MI : Set (Stage κ)} {p : Param κ} (h : κ ≤ #(E1 S MI p)) :
    #(kset S MI p) = κ := by
  unfold kset
  rw [dite_eq_left_of_eq_true (eq_true h)]
  exact (Cardinal.le_mk_iff_exists_subset.1 h).choose_spec.2

/-! ## Counting parameters -/

theorem mk_finset_prod_le (hκ : ℵ₀ ≤ κ) {s : Set (Stage κ)} (hs : #s ≤ κ) :
    #{F : Finset (Stage κ × ℕ) // (F : Set (Stage κ × ℕ)) ⊆ s ×ˢ univ} ≤ κ := by
  refine mk_finset_subset_le hκ ?_
  rw [Cardinal.mk_congr (Equiv.Set.prod s univ), Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.lift_id]
  exact Cardinal.mul_le_of_le hκ hs ((Cardinal.mk_le_aleph0).trans hκ)

/-- There are at most `κ` parameters whose stages lie in a set of size at most `κ`. -/
theorem mk_paramsOver_le (hκ : ℵ₁ ≤ κ) {s : Set (Stage κ)} (hs : #s ≤ κ) :
    #{p : Param κ // p.stages ⊆ s} ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  let FS := {F : Finset (Stage κ) // (F : Set (Stage κ)) ⊆ s}
  let FT := {F : Finset (Stage κ × ℕ) // (F : Set (Stage κ × ℕ)) ⊆ s ×ˢ univ}
  have hsub : ∀ p : {p : Param κ // p.stages ⊆ s}, ∀ ξ, ξ ∈ p.val.stages → ξ ∈ s :=
    fun p ξ h ↦ p.property h
  let g : {p : Param κ // p.stages ⊆ s} → Kap κ × Omega1 × FS × FS × FS × FT := fun p ↦
    (p.val.γ, p.val.μ,
      ⟨p.val.r1, fun ξ h ↦ hsub p ξ (Param.mem_stages.2 (Or.inl h))⟩,
      ⟨p.val.r2, fun ξ h ↦ hsub p ξ (Param.mem_stages.2 (Or.inr (Or.inl h)))⟩,
      ⟨p.val.f1, fun ξ h ↦ hsub p ξ (Param.mem_stages.2 (Or.inr (Or.inr (Or.inl h))))⟩,
      ⟨p.val.T, fun q h ↦ ⟨hsub p q.1 (Param.mem_stages.2 (Or.inr (Or.inr (Or.inr
        ⟨q.2, h⟩)))), mem_univ _⟩⟩)
  have hg : Function.Injective g := by
    rintro ⟨⟨γ, μ, r1, r2, f1, T⟩, _⟩ ⟨⟨γ', μ', r1', r2', f1', T'⟩, _⟩ h
    simp only [g, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, h1, h2, h3, h4⟩ := h
    cases h1; cases h2; cases h3; cases h4
    rfl
  refine (Cardinal.mk_le_of_injective hg).trans ?_
  have hFS : #FS ≤ κ := mk_finset_subset_le hκ0 hs
  have hFT : #FT ≤ κ := mk_finset_prod_le hκ0 hs
  have hΩ : #Omega1 ≤ κ := by rw [mk_omega1]; exact hκ
  simp only [Cardinal.mk_prod, Cardinal.lift_id]
  exact Cardinal.mul_le_of_le hκ0 mk_kap.le (Cardinal.mul_le_of_le hκ0 hΩ
    (Cardinal.mul_le_of_le hκ0 hFS (Cardinal.mul_le_of_le hκ0 hFS
      (Cardinal.mul_le_of_le hκ0 hFS hFT))))

/-! ## Trace witnesses -/

open Classical in
/-- A column on which the requests at `ξ` and `η` have different traces, if there is one. -/
def traceWit (ξ η : Stage κ) : Set (Col κ) :=
  if h : ∃ β, reqTrace {β} (req κ ξ) ≠ reqTrace {β} (req κ η) then {h.choose} else ∅

theorem reqTrace_reqTrace {B A : Set (Col κ)} (h : B ⊆ A) (r : Request κ) :
    reqTrace B (reqTrace A r) = reqTrace B r := by
  rcases r with Y | c
  · simp only [reqTrace, Sum.map_inl, Sum.inl.injEq]
    rw [inter_assoc, inter_eq_right.2 h]
  · simp only [reqTrace, Sum.map_inr, Sum.inr.injEq, traceCover]
    have hc : cyl A ∩ cyl B = (cyl B : Set (Pt κ)) := by
      ext x
      simp only [cyl, mem_inter_iff, mem_prod, mem_univ, and_true]
      exact ⟨fun h' ↦ h'.2, fun h' ↦ ⟨h h', h'⟩⟩
    rw [inter_assoc, hc, inter_assoc, hc]

theorem exists_reqTrace_ne {r r' : Request κ} (hne : r ≠ r') (β₀ : Col κ) :
    ∃ β, reqTrace {β} r ≠ reqTrace {β} r' := by
  by_contra! h
  apply hne
  rcases r with Y | c <;> rcases r' with Y' | c'
  · congr 1
    ext β
    have := h β
    simp only [reqTrace, Sum.map_inl, Sum.inl.injEq] at this
    constructor
    · intro hβ
      have : β ∈ Y ∩ {β} := ⟨hβ, rfl⟩
      exact (by rwa [‹Y ∩ {β} = Y' ∩ {β}›] at this : β ∈ Y' ∩ {β}).1
    · intro hβ
      have : β ∈ Y' ∩ {β} := ⟨hβ, rfl⟩
      exact (by rwa [← ‹Y ∩ {β} = Y' ∩ {β}›] at this : β ∈ Y ∩ {β}).1
  · simpa [reqTrace] using h β₀
  · simpa [reqTrace] using h β₀
  · have key : ∀ x : Pt κ, (x ∈ c.1 ↔ x ∈ c'.1) ∧ (x ∈ c.2 ↔ x ∈ c'.2) := by
      intro x
      have := h x.1
      simp only [reqTrace, Sum.map_inr, Sum.inr.injEq, traceCover, Prod.mk.injEq] at this
      have hx : x ∈ (cyl {x.1} : Set (Pt κ)) := by simp [cyl]
      constructor
      · constructor
        · intro h1
          have h' : x ∈ c.1 ∩ cyl {x.1} := ⟨h1, hx⟩
          rw [this.1] at h'
          exact h'.1
        · intro h1
          have h' : x ∈ c'.1 ∩ cyl {x.1} := ⟨h1, hx⟩
          rw [← this.1] at h'
          exact h'.1
      · constructor
        · intro h1
          have h' : x ∈ c.2 ∩ cyl {x.1} := ⟨h1, hx⟩
          rw [this.2] at h'
          exact h'.1
        · intro h1
          have h' : x ∈ c'.2 ∩ cyl {x.1} := ⟨h1, hx⟩
          rw [← this.2] at h'
          exact h'.1
    congr 1
    exact Prod.ext (Set.ext fun x ↦ (key x).1) (Set.ext fun x ↦ (key x).2)

/-- **Trace separation.** If the trace witness of `ξ, η` lies in `A0` and the requests at `ξ` and
`η` have the same trace on `A0`, the requests are equal. -/
theorem req_eq_of_reqTrace_eq {ξ η : Stage κ} {A0 : Set (Col κ)} (β₀ : Col κ)
    (hw : traceWit ξ η ⊆ A0) (h : reqTrace A0 (req κ ξ) = reqTrace A0 (req κ η)) :
    req κ ξ = req κ η := by
  classical
  by_contra hne
  have hex := exists_reqTrace_ne hne β₀
  have hmem : hex.choose ∈ A0 := hw (by
    rw [traceWit, dite_eq_left_of_eq_true (eq_true hex)]
    exact mem_singleton _)
  apply hex.choose_spec
  rw [← reqTrace_reqTrace (singleton_subset_iff.2 hmem) (req κ ξ),
    ← reqTrace_reqTrace (singleton_subset_iff.2 hmem) (req κ η), h]

theorem mk_traceWit_le (ξ η : Stage κ) : (traceWit ξ η).Finite := by
  unfold traceWit
  split_ifs
  exacts [finite_singleton _, finite_empty]

/-! ## The models -/

/-- The closure sets replacing Balogh's elementary submodels `M ∈ N`, with the properties used
in the proof. -/
structure Models where
  /-- The stages of `M`. -/
  MI : Set (Stage κ)
  /-- The columns of `M`. -/
  MC : Set (Col κ)
  /-- The stages of `N`. -/
  NI : Set (Stage κ)
  /-- The columns of `N`. -/
  NC : Set (Col κ)
  /-- `M` has at most `κ` stages. -/
  card_MI : #MI ≤ κ
  /-- `N` has exactly `κ` columns. -/
  card_NC : #NC = κ
  /-- The chosen stages `ξs γ` lie in `M`. -/
  xi_mem : ∀ γ, ξs γ ∈ MI
  /-- The stages of `M` are stages of `N`. -/
  MI_sub : MI ⊆ NI
  /-- The columns of `M` are columns of `N`. -/
  MC_sub : MC ⊆ NC
  /-- The stages used by the neighbourhoods of points over columns of `M` lie in `M`. -/
  mo1 : ∀ δ ∈ MC, ∀ γ μ, ↑(stg S γ (δ, μ)) ⊆ MI
  /-- A maximal family `bigE S p` with parameters in `M` and at most `κ` members lies in `M`. -/
  mo2 : ∀ p : Param κ, p.stages ⊆ MI → #(bigE S p) ≤ κ → bigE S p ⊆ MC
  /-- The stages used by the neighbourhoods of points over columns of `N` lie in `N`. -/
  no1 : ∀ δ ∈ NC, ∀ γ μ, ↑(stg S γ (δ, μ)) ⊆ NI
  /-- The removed points of the neighbourhoods over columns of `N` lie over columns of `N`. -/
  no1K : ∀ δ ∈ NC, ∀ γ μ, ∀ y ∈ (S.d γ (δ, μ)).K, y.1 ∈ NC
  /-- For parameters in `M` with at least `κ` members of `E1`, the chosen subset lies in `N`. -/
  no3 : ∀ p : Param κ, p.stages ⊆ MI → κ ≤ #(E1 S MI p) → kset S MI p ⊆ NC
  /-- Trace witnesses of stages of `N` are columns of `N`. -/
  no4 : ∀ ξ ∈ NI, ∀ η ∈ NI, traceWit ξ η ⊆ NC

/-! ### Construction of `M` -/

/-- The closure operation for `mo1` on an element of `Stage ⊕ Col`. -/
def colStg (a : Stage κ ⊕ Col κ) : Set (Stage κ ⊕ Col κ) :=
  Sum.elim (fun _ ↦ ∅) (fun δ ↦ ⋃ (γ : Kap κ) (μ : Omega1), Sum.inl '' ↑(stg S γ (δ, μ))) a

/-- The stages in a finite subset of `Stage ⊕ Col`. -/
def leftOf (F : Finset (Stage κ ⊕ Col κ)) : Set (Stage κ) :=
  Sum.inl ⁻¹' (F : Set (Stage κ ⊕ Col κ))

open Classical in
/-- `E_p` if it is small, otherwise empty. -/
def smallE (p : Param κ) : Set (Col κ) := if #(bigE S p) ≤ κ then bigE S p else ∅

/-- The operation closing `M` (for the fields `mo1` and `mo2`). -/
def opM (_ : Unit) (F : Finset (Stage κ ⊕ Col κ)) : Set (Stage κ ⊕ Col κ) :=
  (⋃ a : (F : Set (Stage κ ⊕ Col κ)), colStg S a) ∪
    Sum.inr '' ⋃ p : {p : Param κ // p.stages ⊆ leftOf F}, smallE S p

theorem mk_colStg_le (hκ : ℵ₁ ≤ κ) (a : Stage κ ⊕ Col κ) : #(colStg S a) ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  rcases a with ξ | δ
  · simp [colStg]
  · simp only [colStg, Sum.elim_inr]
    refine mk_iUnion_le_of_le hκ0 _ mk_kap.le fun γ ↦ ?_
    refine mk_iUnion_le_of_le hκ0 _ (by rw [mk_omega1]; exact hκ) fun μ ↦ ?_
    exact mk_finite_le hκ0 ((Finset.finite_toSet _).image _)

theorem mk_opM_le (hκ : ℵ₁ ≤ κ) (F : Finset (Stage κ ⊕ Col κ)) : #(opM S () F) ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  have h1 : #(⋃ a : (F : Set (Stage κ ⊕ Col κ)), colStg S a) ≤ κ :=
    mk_iUnion_le_of_le hκ0 _ (mk_finite_le hκ0 F.finite_toSet) fun a ↦ mk_colStg_le S hκ a
  have hl : #(leftOf F) ≤ κ :=
    mk_finite_le hκ0 (F.finite_toSet.preimage Sum.inl_injective.injOn)
  have h2 : #(⋃ p : {p : Param κ // p.stages ⊆ leftOf F}, smallE S p.val) ≤ κ := by
    refine mk_iUnion_le_of_le hκ0 _ (mk_paramsOver_le hκ hl) fun p ↦ ?_
    unfold smallE
    split_ifs with h
    exacts [h, by simp]
  exact (Cardinal.mk_union_le _ _).trans ((add_le_add h1 (Cardinal.mk_image_le.trans h2)).trans
    (Cardinal.add_eq_self hκ0).le)

theorem exists_M (hκ : ℵ₁ ≤ κ) : ∃ M : Set (Stage κ ⊕ Col κ),
    Sum.inl '' range ξs ⊆ M ∧ #M ≤ κ ∧
      ∀ F : Finset (Stage κ ⊕ Col κ), (F : Set (Stage κ ⊕ Col κ)) ⊆ M → opM S () F ⊆ M := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  obtain ⟨M, h1, h2, h3⟩ := exists_kappa_closed hκ0 (opM S) (by simpa using hκ0.trans' (by simp))
    (fun _ F ↦ mk_opM_le S hκ F) (S := Sum.inl '' range ξs)
    (Cardinal.mk_image_le.trans (Cardinal.mk_range_le.trans mk_kap.le))
  exact ⟨M, h1, h2, fun F hF ↦ h3 () F hF⟩

/-! ### Construction of `N` -/

/-- The closure operation for `no1` and `no1K` on an element of `Stage ⊕ Col`: stages and
removed columns. -/
def colStgK (a : Stage κ ⊕ Col κ) : Set (Stage κ ⊕ Col κ) :=
  Sum.elim (fun _ ↦ ∅) (fun δ ↦ ⋃ (γ : Kap κ) (μ : Omega1), (Sum.inl '' ↑(stg S γ (δ, μ)) ∪
    Sum.inr '' (Prod.fst '' ((S.d γ (δ, μ)).K : Set (Pt κ))))) a

/-- The closure operation for `no4` on two elements of `Stage ⊕ Col`. -/
def witOf : Stage κ ⊕ Col κ → Stage κ ⊕ Col κ → Set (Stage κ ⊕ Col κ)
  | .inl ξ, .inl η => Sum.inr '' traceWit ξ η
  | _, _ => ∅

/-- The operation closing `N` (for the fields `no1`, `no1K` and `no4`). -/
def opN (_ : Unit) (F : Finset (Stage κ ⊕ Col κ)) : Set (Stage κ ⊕ Col κ) :=
  (⋃ a : (F : Set (Stage κ ⊕ Col κ)), colStgK S a) ∪
    ⋃ (a : (F : Set (Stage κ ⊕ Col κ))) (b : (F : Set (Stage κ ⊕ Col κ))), witOf a b

theorem mk_colStgK_le (hκ : ℵ₁ ≤ κ) (a : Stage κ ⊕ Col κ) : #(colStgK S a) ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  rcases a with ξ | δ
  · simp [colStgK]
  · simp only [colStgK, Sum.elim_inr]
    refine mk_iUnion_le_of_le hκ0 _ mk_kap.le fun γ ↦ ?_
    refine mk_iUnion_le_of_le hκ0 _ (by rw [mk_omega1]; exact hκ) fun μ ↦ ?_
    exact mk_finite_le hκ0 (((Finset.finite_toSet _).image _).union
      (((Finset.finite_toSet _).image _).image _))

theorem finite_witOf (a b : Stage κ ⊕ Col κ) : (witOf a b).Finite := by
  rcases a with ξ | δ <;> rcases b with η | ε
  · exact (mk_traceWit_le ξ η).image _
  all_goals exact finite_empty

theorem mk_opN_le (hκ : ℵ₁ ≤ κ) (F : Finset (Stage κ ⊕ Col κ)) : #(opN S () F) ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  have hF := mk_finite_le hκ0 F.finite_toSet
  refine (Cardinal.mk_union_le _ _).trans ?_
  refine (add_le_add (mk_iUnion_le_of_le hκ0 _ hF fun a ↦ mk_colStgK_le S hκ a)
    (mk_iUnion_le_of_le hκ0 _ hF fun a ↦ mk_iUnion_le_of_le hκ0 _ hF fun b ↦
      mk_finite_le hκ0 (finite_witOf (κ := κ) a.val b.val))).trans ?_
  exact (Cardinal.add_eq_self hκ0).le

theorem exists_bigCols : ∃ s : Set (Col κ), #s = κ :=
  (Cardinal.le_mk_iff_exists_subset.1
    (by rw [Cardinal.mk_univ, mk_col]; exact (Cardinal.cantor κ).le)).imp fun _ h ↦ h.2

/-- The seed of `N`: `M`, a fixed set of `κ` columns, and the sets `kset` over `M`. -/
def seedN (M : Set (Stage κ ⊕ Col κ)) : Set (Stage κ ⊕ Col κ) :=
  M ∪ Sum.inr '' exists_bigCols.choose ∪
    Sum.inr '' ⋃ p : {p : Param κ // p.stages ⊆ Sum.inl ⁻¹' M}, kset S (Sum.inl ⁻¹' M) p

theorem mk_seedN_le (hκ : ℵ₁ ≤ κ) {M : Set (Stage κ ⊕ Col κ)} (hM : #M ≤ κ) :
    #(seedN S M) ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  have hMI : #(Sum.inl ⁻¹' M : Set (Stage κ)) ≤ κ :=
    (Cardinal.mk_preimage_of_injective _ _ Sum.inl_injective).trans hM
  have h1 : #(M ∪ Sum.inr '' exists_bigCols.choose : Set (Stage κ ⊕ Col κ)) ≤ κ :=
    (Cardinal.mk_union_le _ _).trans ((add_le_add hM (Cardinal.mk_image_le.trans
      exists_bigCols.choose_spec.le)).trans (Cardinal.add_eq_self hκ0).le)
  have h2 : #(⋃ p : {p : Param κ // p.stages ⊆ Sum.inl ⁻¹' M},
      kset S (Sum.inl ⁻¹' M) p.val) ≤ κ := by
    refine mk_iUnion_le_of_le hκ0 _ (mk_paramsOver_le hκ hMI) fun p ↦ ?_
    unfold kset
    split_ifs with h
    · exact (Cardinal.le_mk_iff_exists_subset.1 h).choose_spec.2.le
    · simp
  exact (Cardinal.mk_union_le _ _).trans ((add_le_add h1 (Cardinal.mk_image_le.trans h2)).trans
    (Cardinal.add_eq_self hκ0).le)

/-- **The closure sets exist** (our replacement of Balogh's elementary submodels). -/
theorem exists_models (hκ : ℵ₁ ≤ κ) : Nonempty (Models S) := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  obtain ⟨M, hMs, hMc, hMcl⟩ := exists_M S hκ
  obtain ⟨N, hNs, hNc, hNcl⟩ := exists_kappa_closed hκ0 (opN S)
    (by simpa using hκ0.trans' (by simp)) (fun _ F ↦ mk_opN_le S hκ F) (mk_seedN_le S hκ hMc)
  have hMN : M ⊆ N := fun a ha ↦ hNs (Or.inl (Or.inl ha))
  have hpre : ∀ (s : Set (Stage κ ⊕ Col κ)), #(Sum.inr ⁻¹' s : Set (Col κ)) ≤ #s :=
    fun s ↦ Cardinal.mk_preimage_of_injective _ _ Sum.inr_injective
  -- membership in `opM`/`opN` of singletons
  have hM1 : ∀ δ, Sum.inr δ ∈ M → ∀ γ μ, ∀ ξ ∈ stg S γ (δ, μ), Sum.inl ξ ∈ M := by
    intro δ hδ γ μ ξ hξ
    refine hMcl {Sum.inr δ} (by simpa using hδ) (Or.inl ?_)
    refine mem_iUnion.2 ⟨⟨Sum.inr δ, by simp⟩, ?_⟩
    simp only [colStg, Sum.elim_inr, mem_iUnion]
    exact ⟨γ, μ, ξ, hξ, rfl⟩
  have hN1 : ∀ δ, Sum.inr δ ∈ N → ∀ a ∈ colStgK S (Sum.inr δ), a ∈ N := by
    intro δ hδ a ha
    exact hNcl () {Sum.inr δ} (by simpa using hδ) (Or.inl (mem_iUnion.2
      ⟨⟨Sum.inr δ, by simp⟩, ha⟩))
  refine ⟨⟨Sum.inl ⁻¹' M, Sum.inr ⁻¹' M, Sum.inl ⁻¹' N, Sum.inr ⁻¹' N,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact (Cardinal.mk_preimage_of_injective _ _ Sum.inl_injective).trans hMc
  · refine le_antisymm ((hpre N).trans hNc) ?_
    refine (exists_bigCols (κ := κ)).choose_spec.symm.le.trans ?_
    exact Cardinal.mk_le_mk_of_subset fun β hβ ↦ hNs (Or.inl (Or.inr ⟨β, hβ, rfl⟩))
  · exact fun γ ↦ hMs ⟨ξs γ, ⟨γ, rfl⟩, rfl⟩
  · exact fun ξ h ↦ hMN h
  · exact fun δ h ↦ hMN h
  · exact fun δ hδ γ μ ξ hξ ↦ hM1 δ hδ γ μ ξ hξ
  · intro p hp hsmall
    classical
    have hF : ((p.stagesF.image Sum.inl : Finset (Stage κ ⊕ Col κ)) : Set (Stage κ ⊕ Col κ)) ⊆
        M := by
      intro a ha
      simp only [Finset.coe_image, mem_image] at ha
      obtain ⟨ξ, hξ, rfl⟩ := ha
      exact hp hξ
    intro δ hδ
    refine hMcl _ hF (Or.inr ⟨δ, mem_iUnion.2 ⟨⟨p, fun ξ hξ ↦ ?_⟩, ?_⟩, rfl⟩)
    · simp only [leftOf, mem_preimage, Finset.coe_image, mem_image]
      exact ⟨ξ, hξ, rfl⟩
    · simp only [smallE]
      rw [ite_eq_left_of_eq_true _ _ (eq_true hsmall)]
      exact hδ
  · intro δ hδ γ μ ξ hξ
    exact hN1 δ hδ _ (by
      simp only [colStgK, Sum.elim_inr, mem_iUnion]
      exact ⟨γ, μ, Or.inl ⟨ξ, hξ, rfl⟩⟩)
  · intro δ hδ γ μ y hy
    exact hN1 δ hδ _ (by
      simp only [colStgK, Sum.elim_inr, mem_iUnion]
      exact ⟨γ, μ, Or.inr ⟨y.1, ⟨y, hy, rfl⟩, rfl⟩⟩)
  · intro p hp _ β hβ
    exact hNs (Or.inr ⟨β, mem_iUnion.2 ⟨⟨p, hp⟩, hβ⟩, rfl⟩)
  · intro ξ hξ η hη β hβ
    classical
    refine hNcl () {Sum.inl ξ, Sum.inl η} ?_ (Or.inr (mem_iUnion.2 ⟨⟨Sum.inl ξ, by simp⟩,
      mem_iUnion.2 ⟨⟨Sum.inl η, by simp⟩, ⟨β, hβ, rfl⟩⟩⟩))
    intro a ha
    simp only [Finset.coe_insert, Finset.coe_singleton, mem_insert_iff,
      mem_singleton_iff] at ha
    rcases ha with rfl | rfl
    exacts [hξ, hη]

end MainArg

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.Morita.Balogh.Prop31
section _Consolidated_013

/-!
# Balogh's spaces: the control triple of the non-refinement argument (Proposition 3.1)

Given the closure sets `MI, MC, NI, NC` of `Balogh.Models`, we build the control triple
`(A, D, u)` of Proposition 3.1 of Z. Balogh, *Nonshrinking open covers and K. Morita's duality
conjectures*, Topology Appl. 115 (2001) 333–341:

* `A = NC × ω₁`;
* `R`: the stages of `MI` used by a neighbourhood of a point of `A`, and `D` the traces on `A` of
  the covers requested at the stages of `R`;
* `u`: by recursion along an injection of the family `VP` of admissible parameters into the
  initial ordinal of `κ`, one point `xs p` is chosen for each parameter `p`, among the points of
  height `μ_p` over the columns `kset p`, distinct from the earlier points and with new stages
  disjoint from theirs; `u (xs p)` lists the traces of the requests at the stages, outside `MI`,
  used by the `γ_p`th neighbourhood of `xs p`.

`valid_ctrlT` proves (C1)–(C5). As in Balogh's proof, the disjointness conditions (C5) come
from the fact that two stages of `NI` whose requests have the same trace on `A` are equal (trace
separation, the field `no4` of `Models`). We state Proposition 3.1 for the explicit family `VP` of
parameters instead of all partial functions in an elementary submodel: this family is the only
one to which it is applied (Lemma 3.2). The recursion runs over all indices below `κ`. The
proof follows the paper, with elementary submodels replaced by explicit closure sets (our
device); nothing here is claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Proposition 3.1.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

namespace MainArg

variable {κ : Cardinal.{0}} {ξs : Kap κ → Stage κ} {S : NbhdSystem κ ξs}

/-! ## Items of a neighbourhood datum -/

/-- The cover requested at `ξ` (empty pair if a set of columns is requested). -/
def reqCover (ξ : Stage κ) : Cover κ := Sum.elim (fun _ ↦ (∅, ∅)) id (req κ ξ)

/-- The set of columns requested at `ξ` (empty if a cover is requested). -/
def reqCols (ξ : Stage κ) : Set (Col κ) := Sum.elim id (fun _ ↦ ∅) (req κ ξ)

theorem reqCover_of_req {ξ : Stage κ} {c : Cover κ} (h : req κ ξ = .inr c) : reqCover ξ = c := by
  simp [reqCover, h]

theorem reqCols_of_req {ξ : Stage κ} {Y : Set (Col κ)} (h : req κ ξ = .inl Y) :
    reqCols ξ = Y := by
  simp [reqCols, h]

variable (S) in
open Classical in
/-- The items of `u` at a point `y` for the index `γ`: the traces on `NC` of the requests at the
stages outside `MI` used by the `γ`th neighbourhood datum of `y`. -/
def items (MI : Set (Stage κ)) (NC : Set (Col κ)) (γ : Kap κ) (y : Pt κ) : Finset (Item κ) :=
  ((S.d γ y).t1.filter (· ∉ MI)).image (fun ξ ↦ Sum.inl (traceCover NC (reqCover ξ))) ∪
    ((S.d γ y).t2.filter (·.1 ∉ MI)).image (fun q ↦ Sum.inr (reqCols q.1 ∩ NC, q.2))

theorem mem_items_t1 {MI : Set (Stage κ)} {NC : Set (Col κ)} {γ : Kap κ} {y : Pt κ}
    {ξ : Stage κ} {c : Cover κ} (hξ : ξ ∈ (S.d γ y).t1) (hM : ξ ∉ MI) (hc : req κ ξ = .inr c) :
    Sum.inl (traceCover NC c) ∈ items S MI NC γ y := by
  classical
  simp only [items, Finset.mem_union, Finset.mem_image, Finset.mem_filter]
  exact Or.inl ⟨ξ, ⟨hξ, hM⟩, by rw [reqCover_of_req hc]⟩

theorem mem_items_t2 {MI : Set (Stage κ)} {NC : Set (Col κ)} {γ : Kap κ} {y : Pt κ}
    {q : Stage κ × ℕ} {Y : Set (Col κ)} (hq : q ∈ (S.d γ y).t2) (hM : q.1 ∉ MI)
    (hY : req κ q.1 = .inl Y) : Sum.inr (Y ∩ NC, q.2) ∈ items S MI NC γ y := by
  classical
  simp only [items, Finset.mem_union, Finset.mem_image, Finset.mem_filter]
  exact Or.inr ⟨q, ⟨hq, hM⟩, by rw [reqCols_of_req hY]⟩

/-- Stages whose requests are determined by their traces: served stages and set-of-columns
stages. -/
def Good (ξ : Stage κ) : Prop := Served ξ ∨ ∃ Y, req κ ξ = .inl Y

theorem good_of_t1 {γ : Kap κ} {y : Pt κ} {ξ : Stage κ} (h : ξ ∈ (S.d γ y).t1) : Good ξ :=
  Or.inl ((S.valid γ y).t1_served ξ h)

theorem good_of_stg {γ : Kap κ} {y : Pt κ} {ξ : Stage κ} (h : ξ ∈ stg S γ y) : Good ξ := by
  rcases (mem_stg S).1 h with h | ⟨n, h⟩
  · exact good_of_t1 h
  · obtain ⟨Y, hY, -⟩ := (S.valid γ y).t2_mem (ξ, n) h
    exact Or.inr ⟨Y, hY⟩

theorem kernel_items {MI : Set (Stage κ)} {NC : Set (Col κ)} {γ : Kap κ} {y : Pt κ}
    {k : Request κ} (hk : k ∈ Item.kernel '' (↑(items S MI NC γ y) : Set (Item κ))) :
    ∃ ξ ∈ stg S γ y, ξ ∉ MI ∧ k = reqTrace NC (req κ ξ) := by
  classical
  obtain ⟨it, hit, rfl⟩ := hk
  simp only [items, Finset.coe_union, Finset.coe_image, Finset.coe_filter, mem_union,
    mem_image, mem_ofPred_eq] at hit
  rcases hit with ⟨ξ, ⟨hξ, hM⟩, rfl⟩ | ⟨q, ⟨hq, hM⟩, rfl⟩
  · refine ⟨ξ, mem_stg_of_t1 S hξ, hM, ?_⟩
    obtain ⟨c, hc, -⟩ := (served_iff ξ).1 ((S.valid γ y).t1_served ξ hξ)
    simp [Item.kernel, reqTrace, hc, reqCover_of_req hc]
  · refine ⟨q.1, mem_stg_of_t2 S hq, hM, ?_⟩
    obtain ⟨Y, hY, -⟩ := (S.valid γ y).t2_mem q hq
    simp [Item.kernel, reqTrace, hY, reqCols_of_req hY]

variable (Mo : Models S)

/-- **Stage separation.** Two good stages of `NI` whose requests have the same trace on `NC` are
equal. -/
theorem good_inj (hκ : ℵ₁ ≤ κ) {ξ η : Stage κ} (hξ : ξ ∈ Mo.NI) (hη : η ∈ Mo.NI) (gξ : Good ξ)
    (gη : Good η) (β₀ : Col κ) (h : reqTrace Mo.NC (req κ ξ) = reqTrace Mo.NC (req κ η)) :
    ξ = η := by
  have he := req_eq_of_reqTrace_eq β₀ (Mo.no4 ξ hξ η hη) h
  rcases gξ with sξ | ⟨Y, hY⟩
  · rcases gη with sη | ⟨Y', hY'⟩
    · exact served_unique sξ sη he
    · obtain ⟨c, hc, -⟩ := (served_iff ξ).1 sξ
      rw [he, hY'] at hc
      cases hc
  · exact (req_inl_existsUnique hκ Y).unique hY (he.symm.trans hY)

/-! ## The admissible parameters and the recursion -/

/-- The admissible parameters: stages in `MI`, and at least `κ` members of `E₁`. -/
def VP : Type := {p : Param κ // p.stages ⊆ Mo.MI ∧ κ ≤ #(E1 S Mo.MI p)}

theorem mk_VP_le (hκ : ℵ₁ ≤ κ) : #(VP Mo) ≤ κ :=
  (Cardinal.mk_le_of_injective (f := fun p : VP Mo ↦
    (⟨p.val, p.property.1⟩ : {p : Param κ // p.stages ⊆ Mo.MI}))
    fun _ _ h ↦ Subtype.ext (by have := congrArg Subtype.val h; exact this)).trans
    (mk_paramsOver_le hκ Mo.card_MI)

/-- A fixed injection of the admissible parameters into the initial ordinal of `κ`. -/
def enc (hκ : ℵ₁ ≤ κ) : VP Mo ↪ Kap κ :=
  Classical.choice ((Cardinal.le_def _ _).1 ((mk_VP_le Mo hκ).trans mk_kap.symm.le))

/-- The candidate points for a parameter: height `μ_p`, column in `kset p`. -/
def cand (p : VP Mo) : Set (Pt κ) := (fun δ ↦ (δ, p.val.μ)) '' kset S Mo.MI p.val

/-- The stages outside `MI` used by the `γ_p`th neighbourhood of `y`. -/
def newSt (p : Param κ) (y : Pt κ) : Set (Stage κ) := ↑(stg S p.γ y) \ Mo.MI

theorem mk_cand (p : VP Mo) : #(cand Mo p) = κ := by
  rw [cand, Cardinal.mk_image_eq (fun a b h ↦ (Prod.mk.inj h).1)]
  exact mk_kset S p.property.2

theorem newSt_finite (p : Param κ) (y : Pt κ) : (newSt Mo p y).Finite :=
  (Finset.finite_toSet _).sdiff

theorem newSt_disjoint {p : VP Mo} {y y' : Pt κ} (hy : y ∈ cand Mo p) (hy' : y' ∈ cand Mo p)
    (hne : y ≠ y') : Disjoint (newSt Mo p.val y) (newSt Mo p.val y') := by
  obtain ⟨δ, hδ, rfl⟩ := hy
  obtain ⟨δ', hδ', rfl⟩ := hy'
  have hδδ : δ ≠ δ' := fun h ↦ hne (by rw [h])
  have hd := (psi_bigE S p.val).2 (kset_subset S _ _ hδ).1 (kset_subset S _ _ hδ').1 hδδ
  have hsub : ∀ δ₀, newSt Mo p.val (δ₀, p.val.μ) ⊆ off S p.val δ₀ := by
    intro δ₀ ξ hξ
    refine ⟨hξ.1, fun h0 ↦ hξ.2 (p.property.1 ?_)⟩
    rcases h0 with h0 | h0
    · exact Param.mem_stages.2 (Or.inl h0)
    · exact Param.mem_stages.2 (Or.inr (Or.inl h0))
  exact hd.mono (hsub δ) (hsub δ')

theorem exists_step (hκ : ℵ₁ ≤ κ) (p : VP Mo)
    (prev : ∀ q : VP Mo, enc Mo hκ q < enc Mo hκ p → Pt κ) :
    ∃ y, y ∈ cand Mo p ∧ ∀ q h, prev q h ≠ y ∧
      Disjoint (newSt Mo q.val (prev q h)) (newSt Mo p.val y) := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  have hκ1 : ℵ₀ < κ := Cardinal.aleph0_lt_aleph_one.trans_le hκ
  let P := {q : VP Mo // enc Mo hκ q < enc Mo hκ p}
  have hP : #P < κ := by
    have : #P ≤ #(Iio (enc Mo hκ p)) :=
      Cardinal.mk_le_of_injective (f := fun q : P ↦ (⟨enc Mo hκ q.val, q.property⟩ :
        Iio (enc Mo hκ p))) fun a b h ↦ Subtype.ext ((enc Mo hκ).injective
          (congrArg Subtype.val h))
    exact this.trans_lt (mk_Iio_ord_toType_lt κ _)
  let F : Set (Stage κ) := ⋃ q : P, newSt Mo q.val.val (prev q.val q.property)
  have hF : #F < κ := by
    refine (Cardinal.mk_iUnion_le _).trans_lt (Cardinal.mul_lt_of_lt hκ0 hP ?_)
    refine lt_of_le_of_lt (ciSup_le' fun q ↦ ?_) hκ1
    exact (newSt_finite Mo _ _).lt_aleph0.le
  let X1 : Set (Pt κ) := range fun q : P ↦ prev q.val q.property
  let X2 : Set (Pt κ) := {y ∈ cand Mo p | ¬ Disjoint F (newSt Mo p.val y)}
  have h1 : #X1 < κ := Cardinal.mk_range_le.trans_lt hP
  have h2 : #X2 < κ := by
    have key : ∀ y : X2, ∃ ξ, ξ ∈ F ∧ ξ ∈ newSt Mo p.val y.val :=
      fun y ↦ not_disjoint_iff.1 y.property.2
    refine (Cardinal.mk_le_of_injective (f := fun y : X2 ↦
      (⟨(key y).choose, (key y).choose_spec.1⟩ : F)) ?_).trans_lt hF
    intro y y' h
    by_contra hne
    have hd := newSt_disjoint Mo y.property.1 y'.property.1 fun e ↦ hne (Subtype.ext e)
    have hy := (key y).choose_spec.2
    have hy' := (key y').choose_spec.2
    have hc : (key y).choose = (key y').choose := congrArg Subtype.val h
    rw [hc] at hy
    exact disjoint_left.1 hd hy hy'
  have hsub : ¬ cand Mo p ⊆ X1 ∪ X2 := fun h ↦
    ((Cardinal.mk_le_mk_of_subset h).trans (Cardinal.mk_union_le _ _)).not_gt
      (by rw [mk_cand]; exact Cardinal.add_lt_of_lt hκ0 h1 h2)
  obtain ⟨y, hy, hy'⟩ := not_subset.1 hsub
  refine ⟨y, hy, fun q h ↦ ⟨fun e ↦ hy' (Or.inl ⟨⟨q, h⟩, e⟩), ?_⟩⟩
  have hdis : Disjoint F (newSt Mo p.val y) := by
    by_contra hc
    exact hy' (Or.inr ⟨hy, hc⟩)
  exact hdis.mono_left (subset_iUnion (fun q : P ↦ newSt Mo q.val.val
    (prev q.val q.property)) ⟨q, h⟩)

/-- One step of the recursion choosing the points `xs p`. -/
def stepX (hκ : ℵ₁ ≤ κ) (p : VP Mo) (prev : ∀ q : VP Mo, enc Mo hκ q < enc Mo hκ p → Pt κ) :
    Pt κ :=
  (exists_step Mo hκ p prev).choose

/-- The points chosen for the admissible parameters (the points `x_j` of Proposition 3.1). -/
def xs (hκ : ℵ₁ ≤ κ) : VP Mo → Pt κ :=
  (InvImage.wf (enc Mo hκ) wellFounded_lt).fix (stepX Mo hκ)

theorem xs_eq (hκ : ℵ₁ ≤ κ) (p : VP Mo) :
    xs Mo hκ p = stepX Mo hκ p (fun q _ ↦ xs Mo hκ q) :=
  WellFounded.fix_eq _ _ _

theorem xs_spec (hκ : ℵ₁ ≤ κ) (p : VP Mo) :
    xs Mo hκ p ∈ cand Mo p ∧ ∀ q, enc Mo hκ q < enc Mo hκ p → xs Mo hκ q ≠ xs Mo hκ p ∧
      Disjoint (newSt Mo q.val (xs Mo hκ q)) (newSt Mo p.val (xs Mo hκ p)) := by
  rw [xs_eq Mo hκ p]
  exact (exists_step Mo hκ p _).choose_spec

theorem xs_mem (hκ : ℵ₁ ≤ κ) (p : VP Mo) : xs Mo hκ p ∈ cand Mo p := (xs_spec Mo hκ p).1

theorem xs_ne_and_disjoint (hκ : ℵ₁ ≤ κ) {p q : VP Mo} (hpq : p ≠ q) :
    xs Mo hκ p ≠ xs Mo hκ q ∧
      Disjoint (newSt Mo p.val (xs Mo hκ p)) (newSt Mo q.val (xs Mo hκ q)) := by
  have hne : enc Mo hκ p ≠ enc Mo hκ q := fun h ↦ hpq ((enc Mo hκ).injective h)
  rcases hne.lt_or_gt with h | h
  · exact (xs_spec Mo hκ q).2 p h
  · obtain ⟨h1, h2⟩ := (xs_spec Mo hκ p).2 q h
    exact ⟨h1.symm, h2.symm⟩

theorem xs_injective (hκ : ℵ₁ ≤ κ) : Function.Injective (xs Mo hκ) := fun p q h ↦ by
  by_contra hpq
  exact (xs_ne_and_disjoint Mo hκ hpq).1 h

theorem cand_subset (p : VP Mo) : cand Mo p ⊆ cyl Mo.NC := by
  rintro _ ⟨δ, hδ, rfl⟩
  exact ⟨Mo.no3 p.val p.property.1 p.property.2 hδ, mem_univ _⟩

/-! ## The control triple -/

open Classical in
/-- The function `u` of Proposition 3.1. -/
def uFun (hκ : ℵ₁ ≤ κ) (y : Pt κ) : Set (Item κ) :=
  if h : ∃ p, xs Mo hκ p = y then ↑(items S Mo.MI Mo.NC h.choose.val.γ y) else ∅

theorem uFun_xs (hκ : ℵ₁ ≤ κ) (p : VP Mo) :
    uFun Mo hκ (xs Mo hκ p) = ↑(items S Mo.MI Mo.NC p.val.γ (xs Mo hκ p)) := by
  have h : ∃ q, xs Mo hκ q = xs Mo hκ p := ⟨p, rfl⟩
  rw [uFun, dite_eq_left_of_eq_true (eq_true h), xs_injective Mo hκ h.choose_spec]

theorem uFun_of_not (hκ : ℵ₁ ≤ κ) {y : Pt κ} (h : ¬ ∃ p, xs Mo hκ p = y) : uFun Mo hκ y = ∅ := by
  rw [uFun, dite_eq_right_of_eq_false (eq_false h)]

/-- The stages `R`: stages of `MI` used by a neighbourhood of a point of `A`. -/
def R : Set (Stage κ) := {ξ | ξ ∈ Mo.MI ∧ ∃ x ∈ cyl Mo.NC, ∃ γ, ξ ∈ (S.d γ x).t1}

/-- The set `D`: the traces on `A` of the covers requested at the stages of `R`. -/
def Dset : Set (Cover κ) := (fun ξ ↦ traceCover Mo.NC (reqCover ξ)) '' R Mo

/-- The control triple `(A, D, u)` of Proposition 3.1. -/
def ctrlT (hκ : ℵ₁ ≤ κ) : CtrlData κ := ⟨Mo.NC, Dset Mo, uFun Mo hκ⟩

theorem served_of_R {ξ : Stage κ} (h : ξ ∈ R Mo) : Served ξ := by
  obtain ⟨-, x, -, γ, hγ⟩ := h
  exact (S.valid γ x).t1_served ξ hγ

theorem isCoverOf_trace {ξ : Stage κ} (h : Served ξ) :
    IsCoverOf (cyl Mo.NC) (traceCover Mo.NC (reqCover ξ)) := by
  obtain ⟨c, hc, hcov, -⟩ := (served_iff ξ).1 h
  rw [reqCover_of_req hc]
  refine ⟨inter_subset_right, inter_subset_right, ?_⟩
  simp only [traceCover]
  rw [← union_inter_distrib_right, hcov, univ_inter]

theorem kernel_uFun (hκ : ℵ₁ ≤ κ) {y : Pt κ} {k : Request κ}
    (hk : k ∈ (ctrlT Mo hκ).u0 y) :
    ∃ p : VP Mo, y = xs Mo hκ p ∧ ∃ ξ ∈ newSt Mo p.val y, k = reqTrace Mo.NC (req κ ξ) := by
  by_cases h : ∃ p, xs Mo hκ p = y
  · obtain ⟨p, rfl⟩ := h
    have hk' : k ∈ Item.kernel '' (↑(items S Mo.MI Mo.NC p.val.γ (xs Mo hκ p)) :
        Set (Item κ)) := by
      have := hk
      simp only [CtrlData.u0, ctrlT, uFun_xs] at this
      exact this
    obtain ⟨ξ, hξ, hM, rfl⟩ := kernel_items hk'
    exact ⟨p, rfl, ξ, ⟨hξ, hM⟩, rfl⟩
  · have := hk
    simp only [CtrlData.u0, ctrlT, uFun_of_not Mo hκ h, image_empty] at this
    exact absurd this (notMem_empty _)

theorem newSt_subset_NI (hκ : ℵ₁ ≤ κ) (p : VP Mo) :
    newSt Mo p.val (xs Mo hκ p) ⊆ Mo.NI := fun _ hξ ↦
  Mo.no1 _ (cand_subset Mo p (xs_mem Mo hκ p)).1 _ _ (by
    have := hξ.1
    rwa [← Prod.mk.eta (p := xs Mo hκ p)] at this)

theorem good_of_newSt {p : Param κ} {y : Pt κ} {ξ : Stage κ} (h : ξ ∈ newSt Mo p y) : Good ξ :=
  good_of_stg h.1

/-- **Proposition 3.1** (Balogh): the control triple built from the closure sets satisfies
(C1)–(C5). -/
theorem valid_ctrlT (hκ : ℵ₁ ≤ κ) : (ctrlT Mo hκ).Valid where
  card_A0 := Mo.card_NC
  card_D := Cardinal.mk_image_le.trans ((Cardinal.mk_le_mk_of_subset
    fun ξ (h : ξ ∈ R Mo) ↦ h.1).trans Mo.card_MI)
  D_cover := by
    rintro _ ⟨ξ, hξ, rfl⟩
    exact isCoverOf_trace Mo (served_of_R Mo hξ)
  u_supp := by
    intro x hx
    by_contra hne
    by_cases h : ∃ p, xs Mo hκ p = x
    · obtain ⟨p, rfl⟩ := h
      exact hx (cand_subset Mo p (xs_mem Mo hκ p))
    · exact hne (uFun_of_not Mo hκ h)
  u_finite := by
    intro x
    change (uFun Mo hκ x).Finite
    by_cases h : ∃ p, xs Mo hκ p = x
    · obtain ⟨p, rfl⟩ := h
      rw [uFun_xs]
      exact Finset.finite_toSet _
    · rw [uFun_of_not Mo hκ h]
      exact finite_empty
  item_cover := by
    intro x c hc
    change Sum.inl c ∈ uFun Mo hκ x at hc
    by_cases h : ∃ p, xs Mo hκ p = x
    · obtain ⟨p, rfl⟩ := h
      rw [uFun_xs] at hc
      classical
      simp only [items, Finset.coe_union, Finset.coe_image, Finset.coe_filter, mem_union,
        mem_image, mem_ofPred_eq, Sum.inl.injEq, reduceCtorEq, and_false, exists_false,
        or_false] at hc
      obtain ⟨ξ, ⟨hξ, -⟩, rfl⟩ := hc
      exact isCoverOf_trace Mo ((S.valid _ _).t1_served ξ hξ)
    · rw [uFun_of_not Mo hκ h] at hc
      exact absurd hc (notMem_empty _)
  item_cols := by
    intro x E n hE
    change Sum.inr (E, n) ∈ uFun Mo hκ x at hE
    by_cases h : ∃ p, xs Mo hκ p = x
    · obtain ⟨p, rfl⟩ := h
      rw [uFun_xs] at hE
      classical
      simp only [items, Finset.coe_union, Finset.coe_image, Finset.coe_filter, mem_union,
        mem_image, mem_ofPred_eq, reduceCtorEq, and_false, exists_false, false_or,
        Sum.inr.injEq, Prod.mk.injEq] at hE
      obtain ⟨q, -, rfl, -⟩ := hE
      exact inter_subset_right
    · rw [uFun_of_not Mo hκ h] at hE
      exact absurd hE (notMem_empty _)
  u0_disjoint := by
    intro x y hxy
    refine disjoint_left.2 fun k hkx hky ↦ ?_
    obtain ⟨p, rfl, ξ, hξ, rfl⟩ := kernel_uFun Mo hκ hkx
    obtain ⟨q, rfl, η, hη, he⟩ := kernel_uFun Mo hκ hky
    have hpq : p ≠ q := fun h ↦ hxy (by rw [h])
    have := good_inj Mo hκ (newSt_subset_NI Mo hκ p hξ) (newSt_subset_NI Mo hκ q hη)
      (good_of_newSt Mo hξ) (good_of_newSt Mo hη) (xs Mo hκ p).1 he
    subst this
    exact disjoint_left.1 (xs_ne_and_disjoint Mo hκ hpq).2 hξ hη
  u0_disjoint_D := by
    intro x
    refine disjoint_left.2 fun k hkx hkD ↦ ?_
    obtain ⟨p, rfl, ξ, hξ, rfl⟩ := kernel_uFun Mo hκ hkx
    obtain ⟨_, ⟨η, hη, rfl⟩, he⟩ := hkD
    have hser := served_of_R Mo hη
    obtain ⟨c, hc, -⟩ := (served_iff η).1 hser
    have he' : reqTrace Mo.NC (req κ ξ) = reqTrace Mo.NC (req κ η) := by
      rw [← he, hc]
      change Sum.inr (traceCover Mo.NC (reqCover η)) = _
      rw [reqCover_of_req hc]
      rfl
    have := good_inj Mo hκ (newSt_subset_NI Mo hκ p hξ) (Mo.MI_sub hη.1) (good_of_newSt Mo hξ)
      (Or.inl hser) (xs Mo hκ p).1 he'
    exact hξ.2 (this ▸ hη.1)

end MainArg

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.Morita.Balogh.Lemma32
section _Consolidated_014

/-!
# Balogh's spaces: the reflection lemma (Lemma 3.2)

Lemma 3.2 of Z. Balogh, *Nonshrinking open covers and K. Morita's duality conjectures*, Topology
Appl. 115 (2001) 333–341: for a column `β` outside the model `N`, an index `γ` and a height `μ`,
some point `x` of the domain of `u`, over a column of `N` and at the same height `μ`, looks
like `(β, μ)` from the model `M`: it uses the same stages of `M` (in the directions needed), has
the same sides at them, and `u x` lists the traces of its stages outside `M`.

The proof follows the paper: the parameter `tau γ μ β` records what `(β, μ)` looks like from `M`;
the fixed maximal family `E_p` of columns satisfying the formula `φ` with pairwise disjoint new
stages has more than `κ` members (otherwise it lies in `M` and can be extended by `β`), so at
least `κ` of its members have no new stage in `M`, and the point chosen for this parameter in
Proposition 3.1 is the required `x`. Elementary submodels are replaced by explicit closure sets
(our device; see `Balogh.Models`). Nothing here is claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Lemma 3.2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

namespace MainArg

variable {κ : Cardinal.{0}} {ξs : Kap κ → Stage κ} {S : NbhdSystem κ ξs}

/-- A stage used in some `t¹` is never the stage of a pair in some `t²`. -/
theorem not_t1_t2 {γ γ' : Kap κ} {y y' : Pt κ} {ξ : Stage κ} {n : ℕ}
    (h1 : ξ ∈ (S.d γ y).t1) (h2 : (ξ, n) ∈ (S.d γ' y').t2) : False := by
  obtain ⟨c, hc, -⟩ := (served_iff ξ).1 ((S.valid γ y).t1_served ξ h1)
  obtain ⟨Y, hY, -⟩ := (S.valid γ' y').t2_mem (ξ, n) h2
  rw [hc] at hY
  cases hY

variable (Mo : Models S)

open Classical in
/-- The parameter recording what the point `(β, μ)` looks like from `M`, for the index `γ`. -/
def tau (γ : Kap κ) (μ : Omega1) (β : Col κ) : Param κ where
  γ := γ
  μ := μ
  r1 := (S.d γ (β, μ)).t1.filter (· ∈ Mo.MI)
  r2 := ((S.d γ (β, μ)).t2.image Prod.fst).filter (· ∈ Mo.MI)
  f1 := ((S.d γ (β, μ)).t1.filter (· ∈ Mo.MI)).filter fun ξ ↦ sideAt ξ (β, μ) = true
  T := (S.d γ (β, μ)).t2.filter (·.1 ∈ Mo.MI)

theorem mem_tau_r1 {γ : Kap κ} {μ : Omega1} {β : Col κ} {ξ : Stage κ} :
    ξ ∈ (tau Mo γ μ β).r1 ↔ ξ ∈ (S.d γ (β, μ)).t1 ∧ ξ ∈ Mo.MI := by
  classical
  simp [tau]

theorem mem_tau_r2 {γ : Kap κ} {μ : Omega1} {β : Col κ} {ξ : Stage κ} :
    ξ ∈ (tau Mo γ μ β).r2 ↔ (∃ n, (ξ, n) ∈ (S.d γ (β, μ)).t2) ∧ ξ ∈ Mo.MI := by
  classical
  simp [tau]

theorem mem_tau_f1 {γ : Kap κ} {μ : Omega1} {β : Col κ} {ξ : Stage κ} :
    ξ ∈ (tau Mo γ μ β).f1 ↔ (ξ ∈ (S.d γ (β, μ)).t1 ∧ ξ ∈ Mo.MI) ∧ sideAt ξ (β, μ) = true := by
  classical
  simp [tau]

theorem mem_tau_T {γ : Kap κ} {μ : Omega1} {β : Col κ} {q : Stage κ × ℕ} :
    q ∈ (tau Mo γ μ β).T ↔ q ∈ (S.d γ (β, μ)).t2 ∧ q.1 ∈ Mo.MI := by
  classical
  simp [tau]

theorem tau_stages (γ : Kap κ) (μ : Omega1) (β : Col κ) : (tau Mo γ μ β).stages ⊆ Mo.MI := by
  intro ξ hξ
  rcases Param.mem_stages.1 hξ with h | h | h | ⟨n, h⟩
  · exact ((mem_tau_r1 Mo).1 h).2
  · exact ((mem_tau_r2 Mo).1 h).2
  · exact ((mem_tau_f1 Mo).1 h).1.2
  · exact ((mem_tau_T Mo).1 h).2

theorem phi_tau (γ : Kap κ) (μ : Omega1) (β : Col κ) : phi S (tau Mo γ μ β) β := by
  refine ⟨fun ξ hξ ↦ ⟨((mem_tau_r1 Mo).1 hξ).1, ?_⟩, fun q hq ↦ ?_⟩
  · rw [mem_tau_f1, ← mem_tau_r1]
    exact ⟨fun h ↦ ⟨hξ, h⟩, fun h ↦ h.2⟩
  · rw [mem_tau_T]
    exact ⟨fun h ↦ ⟨h, ((mem_tau_r2 Mo).1 hq).2⟩, fun h ↦ h.1⟩

theorem disjoint_off_tau (γ : Kap κ) (μ : Omega1) (β : Col κ) :
    Disjoint (off S (tau Mo γ μ β) β) Mo.MI := by
  refine disjoint_left.2 fun ξ hξ hM ↦ hξ.2 ?_
  rcases (mem_stg S).1 hξ.1 with h | ⟨n, h⟩
  · exact Or.inl ((mem_tau_r1 Mo).2 ⟨h, hM⟩)
  · exact Or.inr ((mem_tau_r2 Mo).2 ⟨⟨n, h⟩, hM⟩)

/-- In Lemma 3.2, `E_p` has more than `κ` members. -/
theorem not_mk_bigE_le {γ : Kap κ} {μ : Omega1} {β : Col κ} (hβ : β ∉ Mo.MC) :
    ¬ #(bigE S (tau Mo γ μ β)) ≤ κ := by
  intro hle
  set p := tau Mo γ μ β
  have hE : bigE S p ⊆ Mo.MC := Mo.mo2 p (tau_stages Mo γ μ β) hle
  apply hβ
  apply hE
  apply mem_bigE_of_psi
  have hpsi := psi_bigE S p
  refine ⟨fun δ hδ ↦ ?_, ?_⟩
  · rcases hδ with rfl | hδ
    exacts [phi_tau Mo γ μ δ, hpsi.1 δ hδ]
  · refine pairwise_insert.2 ⟨hpsi.2, fun δ hδ _ ↦ ?_⟩
    have hoff : off S p δ ⊆ Mo.MI := fun ξ hξ ↦ Mo.mo1 δ (hE hδ) γ μ hξ.1
    have hd : Disjoint (off S p β) (off S p δ) :=
      (disjoint_off_tau Mo γ μ β).mono_right hoff
    exact ⟨hd, hd.symm⟩

/-- In Lemma 3.2, at least `κ` members of `E_p` have no new stage in `M`. -/
theorem kappa_le_E1 (hκ : ℵ₁ ≤ κ) {γ : Kap κ} {μ : Omega1} {β : Col κ} (hβ : β ∉ Mo.MC) :
    κ ≤ #(E1 S Mo.MI (tau Mo γ μ β)) := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  set p := tau Mo γ μ β
  by_contra hlt
  refine not_mk_bigE_le (γ := γ) (μ := μ) Mo hβ ?_
  have hdiff : #(bigE S p \ E1 S Mo.MI p : Set (Col κ)) ≤ κ := by
    have key : ∀ δ : (bigE S p \ E1 S Mo.MI p : Set (Col κ)),
        ∃ ξ, ξ ∈ off S p δ.val ∧ ξ ∈ Mo.MI := fun δ ↦
      not_disjoint_iff.1 fun h ↦ δ.property.2 ⟨δ.property.1, h⟩
    refine (Cardinal.mk_le_of_injective (f := fun δ ↦
      (⟨(key δ).choose, (key δ).choose_spec.2⟩ : Mo.MI)) ?_).trans Mo.card_MI
    intro δ δ' h
    by_contra hne
    have hd := (psi_bigE S p).2 δ.property.1 δ'.property.1 fun e ↦ hne (Subtype.ext e)
    have hy := (key δ).choose_spec.1
    have hy' := (key δ').choose_spec.1
    have hc : (key δ).choose = (key δ').choose := congrArg Subtype.val h
    rw [hc] at hy
    exact disjoint_left.1 hd hy hy'
  have hsub : bigE S p ⊆ E1 S Mo.MI p ∪ (bigE S p \ E1 S Mo.MI p) := by
    intro δ hδ
    by_cases h : δ ∈ E1 S Mo.MI p
    exacts [Or.inl h, Or.inr ⟨hδ, h⟩]
  exact (Cardinal.mk_le_mk_of_subset hsub).trans ((Cardinal.mk_union_le _ _).trans
    ((add_le_add (not_le.1 hlt).le hdiff).trans (Cardinal.add_eq_self hκ0).le))

/-- **Lemma 3.2** (Balogh): for a column `β` outside `N`, an index `γ` and a height `μ`, there is
a point `x` of height `μ` over a column of `N` such that
(a) the stages of `M` used in `t¹` at `(β, μ)` are used in `t¹` at `x`;
(b) `x` and `(β, μ)` have the same side at every stage of `M` used in `t¹` at `x`;
(c) the pairs of `t²` at `x` with stage in `M` are pairs of `t²` at `(β, μ)`;
(d) `u x` consists of the items of the `γ`th neighbourhood datum of `x` outside `M`. -/
theorem lemma32 (hκ : ℵ₁ ≤ κ) {β : Col κ} (hβ : β ∉ Mo.NC) (γ : Kap κ) (μ : Omega1) :
    ∃ x : Pt κ, x.2 = μ ∧ x.1 ∈ Mo.NC ∧
      (∀ θ ∈ (S.d γ (β, μ)).t1, θ ∈ Mo.MI → θ ∈ (S.d γ x).t1) ∧
      (∀ ξ ∈ (S.d γ x).t1, ξ ∈ Mo.MI → sideAt ξ x = sideAt ξ (β, μ)) ∧
      (∀ q ∈ (S.d γ x).t2, q.1 ∈ Mo.MI → q ∈ (S.d γ (β, μ)).t2) ∧
      uFun Mo hκ x = ↑(items S Mo.MI Mo.NC γ x) := by
  have hβM : β ∉ Mo.MC := fun h ↦ hβ (Mo.MC_sub h)
  set p := tau Mo γ μ β with hp
  let v : VP Mo := ⟨p, tau_stages Mo γ μ β, kappa_le_E1 Mo hκ hβM⟩
  obtain ⟨δ, hδ, hx⟩ := xs_mem Mo hκ v
  have hE1 := kset_subset S _ _ hδ
  have hphi : phi S p δ := (psi_bigE S p).1 δ hE1.1
  have hdis : Disjoint (off S p δ) Mo.MI := hE1.2
  have hu := uFun_xs Mo hκ v
  rw [← hx] at hu
  refine ⟨(δ, μ), rfl, Mo.no3 p (tau_stages Mo γ μ β) (kappa_le_E1 Mo hκ hβM) hδ,
    fun θ hθ hM ↦ (hphi.1 θ ((mem_tau_r1 Mo).2 ⟨hθ, hM⟩)).1, fun ξ hξ hM ↦ ?_,
    fun q hq hM ↦ ?_, hu⟩
  · have hr0 : ξ ∈ p.r0 := by
      by_contra h
      exact disjoint_left.1 hdis ⟨mem_stg_of_t1 S hξ, h⟩ hM
    rcases hr0 with h | h
    · have := (hphi.1 ξ h).2
      rw [mem_tau_f1, ← mem_tau_r1] at this
      exact Bool.eq_iff_iff.2 (this.trans ⟨fun h' ↦ h'.2, fun h' ↦ ⟨h, h'⟩⟩)
    · obtain ⟨⟨n, hn⟩, -⟩ := (mem_tau_r2 Mo).1 h
      exact (not_t1_t2 hξ hn).elim
  · have hr0 : q.1 ∈ p.r0 := by
      by_contra h
      exact disjoint_left.1 hdis ⟨mem_stg_of_t2 S hq, h⟩ hM
    rcases hr0 with h | h
    · exact (not_t1_t2 ((mem_tau_r1 Mo).1 h).1 hq).elim
    · exact ((mem_tau_T Mo).1 ((hphi.2 q h).1 hq)).1

end MainArg

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.Morita.Balogh.MainLemma
section _Consolidated_015

/-!
# Balogh's spaces: homogeneity of the chosen column (Proposition 4.1, Main Lemma 4.2)

This file completes the non-refinement argument of §§3–4 of Z. Balogh, *Nonshrinking open covers
and K. Morita's duality conjectures*, Topology Appl. 115 (2001) 333–341. Suppose that closed sets
`Z γ ⊆ W_{μ_γ}` (`γ < κ`) cover the space, and that `ξs γ` is the stage serving the binary open
cover `(W_{μ_γ}, X \ Z γ)`. Given a system of complete neighbourhoods with properties (N-1) and
(N-2), choose the closure sets of `Balogh.Models` and the control triple of Proposition 3.1, and
a column `β` above all columns of `N` at which this triple is listed.

* `homog_of_R` (**Main Lemma 4.2**): `β` is homogeneous (the whole column lies in one piece) at
  every stage of `R`. The proof is the paper's: at the least stage `θ` of `R` where homogeneity
  fails, the column has no side containing it, so some initial segment `{β} × [0, μ]` lies in no
  member of the cover at `θ`; (N-2) and Lemma 3.2 give a point `x` of `A` at height `μ` whose
  complete neighbourhood uses `θ`, and an induction over the stages below `θ` (Cases 1.1, 1.2,
  2.1 and 2.2 of the paper, using Subcases 1.1.a, 1.2.a and 2.1 of the construction) shows that
  the segment lies in the truncated neighbourhood of `x` at `θ`, hence in a member of the cover
  at `θ`, a contradiction.
* `mainLemma` (**Proposition 4.1** and the conclusion): `β` is not homogeneous at the stage
  serving a cover `(W_{μ_γ}, X \ Z γ)` with `Z γ` meeting the column `β`, so the sets `Z γ`
  cannot cover the space.

Elementary submodels are replaced by explicit closure sets (our device; see `Balogh.Models`).
Nothing here is claimed as new.

## References

* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Proposition 4.1 and Lemma 4.2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.Morita.Balogh

namespace MainArg

variable {κ : Cardinal.{0}} {ξs : Kap κ → Stage κ} {S : NbhdSystem κ ξs}

/-- The column `β` is homogeneous at the stage `ξ`: all its points have the same side. -/
def Homog (β : Col κ) (ξ : Stage κ) : Prop := ∃ i, ∀ μ, sideAt ξ (β, μ) = i

variable (Mo : Models S)

/-- Points of the column `β` lie in a truncated neighbourhood of `x` once they have the side of
`x` at the stages of `t¹` below `ξ`, lie in the sets of `t²`, and avoid the removed points. -/
theorem mem_nbhd_trunc {γ : Kap κ} {x : Pt κ} {β : Col κ} {ξ : Stage κ} {ν : Omega1}
    (h1 : ∀ η ∈ (S.d γ x).t1, η < ξ → sideAt η (β, ν) = sideAt η x)
    (h2 : ∀ q ∈ (S.d γ x).t2, (β, ν) ∈ reqGset q.1 q.2) (hν : ν ≤ x.2)
    (hK : (β, ν) ∉ (S.d γ x).K) : (β, ν) ∈ nbhd x ((S.d γ x).trunc ξ) := by
  refine ⟨fun η hη ↦ ?_, fun q hq ↦ ?_, hν, hK⟩
  · obtain ⟨hη, hlt⟩ := Finset.mem_filter.1 hη
    exact h1 η hη hlt
  · exact h2 q (Finset.mem_filter.1 hq).1

/-- **Main Lemma 4.2** (Balogh): if the control triple of Proposition 3.1 is listed at a column
`β` above all columns of `N`, then `β` is homogeneous at every stage of `R`. -/
theorem homog_of_R (hκ : ℵ₁ ≤ κ) {β : Col κ} (hβ : ctrl κ β = ctrlT Mo hκ)
    (hlt : ∀ α ∈ Mo.NC, α < β) : ∀ θ ∈ R Mo, Homog β θ := by
  have hβNC : β ∉ Mo.NC := fun h ↦ lt_irrefl _ (hlt β h)
  have hvalid : (ctrl κ β).Valid := hβ ▸ valid_ctrlT Mo hκ
  have hA0 : (ctrl κ β).A0 = Mo.NC := by rw [hβ]; rfl
  have hDe : (ctrl κ β).D = Dset Mo := by rw [hβ]; rfl
  have hu : (ctrl κ β).u = uFun Mo hκ := by rw [hβ]; rfl
  intro θ
  induction θ using WellFoundedLT.induction with
  | ind θ ihθ =>
  intro hθR
  by_contra hnot
  obtain ⟨c, hc, hcov, -⟩ := (served_iff θ).1 (served_of_R Mo hθR)
  have hD : traceCover (ctrl κ β).A0 c ∈ (ctrl κ β).D := by
    rw [hA0, hDe]
    exact ⟨θ, hθR, by
      change traceCover Mo.NC (reqCover θ) = _
      rw [reqCover_of_req hc]⟩
  -- no member of the cover at `θ` contains the column
  have hno : ∀ b, ∃ ν, (β, ν) ∉ coverPart c b := by
    by_contra h
    obtain ⟨b, hb⟩ := not_forall.1 h
    have hb' : ∀ μ, (β, μ) ∈ coverPart c b := fun μ ↦ by
      by_contra h'
      exact hb ⟨μ, h'⟩
    obtain ⟨i, hi⟩ := side_const_of_mem_D hD ⟨b, hb'⟩
    exact hnot ⟨i, fun μ ↦ by rw [sideAt_of_req hc]; exact hi μ⟩
  set μ := max (hno false).choose (hno true).choose
  have hnotsub : ∀ b, ¬ Iic μ ⊆ sec (coverPart c b) β := by
    intro b hb
    cases b
    · exact (hno false).choose_spec (hb (mem_Iic.2 (le_max_left _ _)))
    · exact (hno true).choose_spec (hb (mem_Iic.2 (le_max_right _ _)))
  -- `θ` is used at some point of the column `β` at height `μ`
  obtain ⟨hθM, x', hx'A, γ', hγ'⟩ := hθR
  obtain ⟨γ, hγ⟩ := S.n2 β hvalid (fun α h ↦ hlt α (hA0 ▸ h)) x'
    (by rw [hA0]; exact hx'A.1) γ' θ hγ' μ
  obtain ⟨x, hx2, hx1, ha, hb, hc2, hd⟩ := lemma32 Mo hκ hβNC γ μ
  have hθx : θ ∈ (S.d γ x).t1 := ha θ hγ hθM
  have hxA : x ∈ cyl Mo.NC := ⟨hx1, mem_univ _⟩
  -- the removed points lie over columns of `N`
  have hK : ∀ ν, (β, ν) ∉ (S.d γ x).K := by
    intro ν hν
    have := Mo.no1K x.1 hx1 γ x.2 (β, ν) (by rwa [Prod.mk.eta])
    exact hβNC this
  -- Cases 2.1 and 2.2
  have hQ : ∀ q ∈ (S.d γ x).t2, ∀ ν, (β, ν) ∈ reqGset q.1 q.2 := by
    intro q hq ν
    obtain ⟨Y, hY, -⟩ := (S.valid γ x).t2_mem q hq
    rw [reqGset_of_req hY]
    refine ⟨?_, mem_univ _⟩
    by_cases hM : q.1 ∈ Mo.MI
    · -- Case 2.1
      obtain ⟨Y', hY', hmem⟩ := (S.valid γ (β, μ)).t2_mem q (hc2 q hq hM)
      rw [hY] at hY'
      cases hY'
      exact hmem.1
    · -- Case 2.2
      have hit : Sum.inr (Y ∩ (ctrl κ β).A0, q.2) ∈ (ctrl κ β).u x := by
        rw [hA0, hu, hd]
        exact mem_items_t2 hq hM hY
      exact mem_gdelta_of_mem_u hvalid hit
  -- Cases 1.1 and 1.2, by induction on the stages below `θ`
  have hP : ∀ ξ, ξ < θ → ξ ∈ (S.d γ x).t1 → ∀ ν ≤ μ, sideAt ξ (β, ν) = sideAt ξ x := by
    intro ξ
    induction ξ using WellFoundedLT.induction with
    | ind ξ ihξ =>
    intro hξθ hξt ν hν
    by_cases hM : ξ ∈ Mo.MI
    · -- Case 1.1
      obtain ⟨i, hi⟩ := ihθ ξ hξθ ⟨hM, x, hxA, γ, hξt⟩
      rw [hi ν, hb ξ hξt hM, hi μ]
    · -- Case 1.2
      obtain ⟨c', hc', hcov', -⟩ := (served_iff ξ).1 ((S.valid γ x).t1_served ξ hξt)
      have hit : Sum.inl (traceCover (ctrl κ β).A0 c') ∈ (ctrl κ β).u x := by
        rw [hA0, hu, hd]
        exact mem_items_t1 hξt hM hc'
      have hker : Sum.inr (traceCover (ctrl κ β).A0 c') ∈ (ctrl κ β).u0 x := ⟨_, hit, rfl⟩
      have hnD : traceCover (ctrl κ β).A0 c' ∉ (ctrl κ β).D := fun h ↦
        disjoint_left.1 (hvalid.u0_disjoint_D x) hker ⟨_, h, rfl⟩
      have huniq : ∀ y, Sum.inl (traceCover (ctrl κ β).A0 c') ∈ (ctrl κ β).u y → y = x := by
        intro y hy
        by_contra hne
        exact disjoint_left.1 (hvalid.u0_disjoint y x hne) ⟨_, hy, rfl⟩ hker
      have hsub : Iic x.2 ⊆ sec (coverPart c' (side c' x)) β := by
        intro ν' hν'
        have hmem : (β, ν') ∈ nbhd x ((S.d γ x).trunc ξ) :=
          mem_nbhd_trunc (fun η hη hηξ ↦ ihξ η hηξ (hηξ.trans hξθ) hη ν' (hx2 ▸ hν'))
            (fun q hq ↦ hQ q hq ν') hν' (hK ν')
        have := S.complete γ x ξ hξt hmem
        rwa [reqPart_of_req hc', sideAt_of_req hc'] at this
      rw [sideAt_of_req hc', sideAt_of_req hc']
      exact side_ext hnD hit huniq (hlt x.1 hx1) hsub ν (hx2 ▸ hν)
  -- Claim (*) and the contradiction
  apply hnotsub (sideAt θ x)
  intro ν hν
  have hmem : (β, ν) ∈ nbhd x ((S.d γ x).trunc θ) :=
    mem_nbhd_trunc (fun η hη hηθ ↦ hP η hηθ hη ν hν) (fun q hq ↦ hQ q hq ν) (hx2 ▸ hν) (hK ν)
  have := S.complete γ x θ hθx hmem
  rw [reqPart_of_req hc] at this
  exact this

end MainArg

open MainArg

variable {κ : Cardinal.{0}}

/-- **Balogh's non-refinement argument** (Proposition 4.1 with Main Lemma 4.2): if `ξs γ` serves
the binary open cover `(W_{μ_γ}, X \ Z γ)` for every `γ < κ`, and a system of complete
neighbourhoods with (N-1) and (N-2) exists for these stages, then the sets `Z γ` do not cover
the space. -/
theorem mainLemma (hκ : ℵ₁ ≤ κ) :
    ∀ (ξs : Kap κ → Stage κ), (∀ γ, Served (ξs γ)) → NbhdSystem κ ξs →
      ∀ (Z : Kap κ → Set (Pt κ)) (μs : Kap κ → Omega1),
        (∀ γ, IsClosed[baloghTop κ] (Z γ)) → (∀ γ, Z γ ⊆ Wset (μs γ)) →
        (∀ γ, req κ (ξs γ) = .inr (Wset (μs γ), (Z γ)ᶜ)) → ⋃ γ, Z γ ≠ univ := by
  intro ξs hser S Z μs _ _ hreq hcov
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_of_aleph_one_le hκ
  obtain ⟨Mo⟩ := exists_models S hκ
  obtain ⟨a, ha⟩ := exists_col_above_set hκ0 Mo.card_NC.le
  obtain ⟨β, haβ, hβ⟩ := ctrl_recurrent hκ a (ctrlT Mo hκ) (valid_ctrlT Mo hκ)
  have hlt : ∀ α ∈ Mo.NC, α < β := fun α h ↦ (ha α h).trans haβ
  have hNC : Mo.NC.Nonempty := by
    rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, Mo.card_NC]
    exact (Cardinal.aleph0_pos.trans_le hκ0).ne'
  obtain ⟨α₀, hα₀⟩ := hNC
  -- Proposition 4.1: some `Z γ` meets the column `β`
  obtain ⟨μ₀⟩ := (inferInstance : Nonempty Omega1)
  obtain ⟨γ, hγ⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (β, μ₀) : (β, μ₀) ∈ ⋃ γ, Z γ)
  have hR : ξs γ ∈ R Mo := ⟨Mo.xi_mem γ, (α₀, μ₀), ⟨hα₀, mem_univ _⟩, γ, S.n1 γ _⟩
  obtain ⟨i, hi⟩ := homog_of_R Mo hκ hβ hlt (ξs γ) hR
  obtain ⟨c, hc, hcov', -⟩ := (served_iff (ξs γ)).1 (hser γ)
  rw [hreq γ] at hc
  cases hc
  cases i
  · have h := piece_subset hcov' false (show (β, μs γ) ∈ piece _ false from by
      rw [piece, mem_ofPred_eq, ← sideAt_of_req (hreq γ)]; exact hi _)
    have h' : (β, μs γ) ∈ Wset (μs γ) := h
    exact lt_irrefl (μs γ) h'
  · have h := piece_subset hcov' true (show (β, μ₀) ∈ piece _ true from by
      rw [piece, mem_ofPred_eq, ← sideAt_of_req (hreq γ)]; exact hi _)
    exact (h : (β, μ₀) ∈ (Z γ)ᶜ) hγ

end TopologyByExample.Morita.Balogh

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Lemma3
section _Consolidated_016

/-!
# Nonshrinking ω₁-covers and nonnormal products

Let `κ ≥ ℵ₁` and let `Z` carry a nonshrinking ω₁-cover `W μ` for `κ` (`NonshrinkingCover κ Z`).
Let `Y` be a `T₁` space with at most `κ` points, `A α` (`α < ω₁`) an increasing family of subsets of
`Y`, and `y` a point in the closure of `⋃ α, A α` but in the closure of no single `A α`. Then
`Z × Y` is not normal.

Write `L α` for the complement of `W α`. The sets `K₀ = Z × {y}` and
`K₁ = ⋃ α, L α × closure (A α)` are disjoint, since `y` lies in no `closure (A α)`. The set `K₁` is
closed: given a point `(x, z)` of its closure, let `γ` be least with `x ∈ W γ`; continuity of the
cover at limits gives `ν < γ` with `x ∈ W (succ ν)`. The open set `W (succ ν) × Y` only meets
the terms of `K₁` with `α ≤ ν`, all inside `Z × closure (A ν)`, so `z ∈ closure (A ν)`, while
`x ∉ W ν` by minimality of `γ`. If `Z × Y` were normal, take disjoint open sets `U ⊇ K₀` and
`U' ⊇ K₁`. For `b ∈ A α` the closed set of `x` with `(x, b) ∉ U'` lies in `W α`. These at most
`κ` closed sets do not cover `Z`; but for an uncovered `x`, the point `(x, y)` lies in `U`, so
some `(x, b)` with `b ∈ A α` lies in `U`, hence outside `U'`: a contradiction.

## Main results

* `TopologyByExample.Morita.not_normalSpace_prod_of_nonshrinking`.

## References

* K. Chiba, T. C. Przymusiński, M. E. Rudin, Normality of product spaces and Morita's
  conjectures, Topology Appl. 22 (1986) 19–32, Lemma 3.

The proof follows that lemma, stated here for any space with a nonshrinking ω₁-cover (the paper
states it for a particular space). We put the closures of the sets `A α` into `K₁` and use
continuity of the cover at limit stages to see that `K₁` is closed; Balogh's cover has this
property, and we include it in `NonshrinkingCover`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology
open scoped Cardinal

namespace TopologyByExample.Morita

/-- **Chiba–Przymusiński–Rudin, Lemma 3** (in this generality). If `Z` has a nonshrinking ω₁-cover
for `κ ≥ ℵ₁`, and the `T₁` space `Y` has at most `κ` points and an increasing ω₁-family of subsets
`A α` with a point `y` in the closure of the union but in the closure of no `A α`, then `Z × Y` is
not normal. -/
theorem not_normalSpace_prod_of_nonshrinking {Z Y : Type} [TopologicalSpace Z]
    [TopologicalSpace Y] [T1Space Y] {κ : Cardinal.{0}} (hκ : ℵ₁ ≤ κ) (hY : #Y ≤ κ)
    (C : NonshrinkingCover κ Z) (A : Omega1 → Set Y) (hA : Monotone A) (y : Y)
    (hy : y ∈ closure (⋃ α, A α)) (hy' : ∀ α, y ∉ closure (A α)) : ¬ NormalSpace (Z × Y) := by
  intro hN
  set K₀ : Set (Z × Y) := univ ×ˢ {y} with hK₀
  set K₁ : Set (Z × Y) := ⋃ α, (C.W α)ᶜ ×ˢ closure (A α) with hK₁
  have hK₀c : IsClosed K₀ := isClosed_univ.prod isClosed_singleton
  have hK₁c : IsClosed K₁ := by
    refine closure_subset_iff_isClosed.1 fun p hp ↦ ?_
    have hex : {γ | p.1 ∈ C.W γ}.Nonempty := mem_iUnion.1 (C.cover.symm ▸ mem_univ p.1)
    set γ := wellFounded_lt.min _ hex
    have hγ : p.1 ∈ C.W γ := wellFounded_lt.min_mem _ hex
    obtain ⟨ν, hνγ, hν⟩ := C.cont p.1 γ hγ
    have hxν : p.1 ∉ C.W ν := fun h ↦ wellFounded_lt.not_lt_min {γ | p.1 ∈ C.W γ} (x := ν) h hνγ
    have hO : IsOpen (C.W (Order.succ ν) ×ˢ (univ : Set Y)) := (C.isOpen _).prod isOpen_univ
    have hsub : C.W (Order.succ ν) ×ˢ (univ : Set Y) ∩ K₁ ⊆ univ ×ˢ closure (A ν) := by
      rintro q ⟨⟨hq1, -⟩, hq⟩
      obtain ⟨α, hqα1, hqα2⟩ := mem_iUnion.1 hq
      refine ⟨mem_univ _, closure_mono (hA ?_) hqα2⟩
      refine Order.le_of_lt_succ (lt_of_not_ge fun h ↦ hqα1 (C.mono h hq1))
    have hpz : p ∈ closure (C.W (Order.succ ν) ×ˢ (univ : Set Y) ∩ K₁) :=
      hO.inter_closure ⟨⟨hν, mem_univ _⟩, hp⟩
    have hp2 : p.2 ∈ closure (A ν) :=
      (closure_minimal hsub (isClosed_univ.prod isClosed_closure) hpz).2
    exact mem_iUnion.2 ⟨ν, hxν, hp2⟩
  have hdisj : Disjoint K₀ K₁ := by
    refine disjoint_left.2 fun p hp0 hp1 ↦ ?_
    obtain ⟨α, -, hα⟩ := mem_iUnion.1 hp1
    exact hy' α (hp0.2 ▸ hα)
  obtain ⟨U, U', hU, hU', hK₀U, hK₁U', hUU'⟩ := normal_separation hK₀c hK₁c hdisj
  -- the closed sets indexed by pairs `(α, b)` with `b ∈ A α`
  let ι : Type := {q : Omega1 × Y // q.2 ∈ A q.1}
  let F : ι → Set Z := fun q ↦ (fun x ↦ (x, q.val.2)) ⁻¹' U'ᶜ
  have hι : #ι ≤ κ := by
    have hκ0 : ℵ₀ ≤ κ := Cardinal.aleph0_le_aleph 1 |>.trans hκ
    calc #ι ≤ #(Omega1 × Y) := Cardinal.mk_subtype_le _
      _ = #Omega1 * #Y := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ κ * κ := by rw [mk_omega1]; exact mul_le_mul' hκ hY
      _ = κ := Cardinal.mul_eq_self hκ0
  have hFc : ∀ q, IsClosed (F q) := fun q ↦
    hU'.isClosed_compl.preimage (continuous_id.prodMk continuous_const)
  have hFW : ∀ q, ∃ μ, F q ⊆ C.W μ := fun q ↦ by
    refine ⟨q.val.1, fun x hx ↦ ?_⟩
    by_contra hxW
    exact hx (hK₁U' (mem_iUnion.2 ⟨q.val.1, hxW, subset_closure q.property⟩))
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ q, F q := by
    by_contra h
    push Not at h
    exact C.noRefine ι F hι hFc hFW (eq_univ_of_forall h)
  have hxy : (x, y) ∈ U := hK₀U ⟨mem_univ _, rfl⟩
  have hnhds : (fun z ↦ (x, z)) ⁻¹' U ∈ 𝓝 y :=
    (continuous_const.prodMk continuous_id).continuousAt.preimage_mem_nhds (hU.mem_nhds hxy)
  obtain ⟨b, hbU, hb⟩ := mem_closure_iff_nhds.1 hy _ hnhds
  obtain ⟨α, hbα⟩ := mem_iUnion.1 hb
  refine hx (mem_iUnion.2 ⟨⟨(α, b), hbα⟩, ?_⟩)
  exact fun hU'b ↦ disjoint_left.1 hUU' hbU hU'b

end TopologyByExample.Morita

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.Morita.MoritaP
section _Consolidated_017

/-!
# The product of a normal Morita P-space with a metrizable space is normal

We prove `TopologyByExample.Morita.moritaPTheorem`: if `Z` is a normal Morita P-space and `M` is
metrizable, then `Z × M` is normal. This is one direction of K. Morita's characterization of the
normal P-spaces (K. Morita, Products of normal spaces with metric spaces, Math. Ann. 154 (1964)
365–382; the statement is also cited by Chiba, Przymusiński and Rudin (1986), p. 30). We have
not read Morita's paper; the argument below is our own direct proof, not claimed to be new. It is
used for Balogh's spaces in Morita's conjecture M(b) (catalogue problem TBE-OP-0042).

## Outline

Fix a metric on `M`. For each `k`, paracompactness of `M` gives a locally finite open cover
`V k x` (`x ∈ M`) with `V k x` inside the ball of radius `1 / (k + 1)` about `x`. For a list `s`
put `cyl V s = ⋂ (i < length s), V i (s i)`; for each `n` the family of these sets over the lists
of length `n` is locally finite, and the sets shrink as the list is extended.

Let `A`, `B` be disjoint closed subsets of `Z × M`. For a closed `C` and a list `s`, the open set
`gset V C s` is the complement of the closure of the projection to `Z` of the part of `C` over the
closure of `cyl V s`; so `gset V C s × closure (cyl V s)` misses `C`, and `gset V C s` increases
along prefixes. The P-property applied to `gset V A s ∪ gset V B s` gives closed sets `F s`; by
normality `F s ⊆ OA s ∪ OB s` with `OA s`, `OB s` open, `closure (OA s) ⊆ gset V A s` and
`closure (OB s) ⊆ gset V B s`. The open sets `P n = ⋃ (length s = n), OB s × cyl V s` have
closures missing `B` (local finiteness), and they cover `A`: for `(z, m) ∈ A` choose `ψ` with
`m ∈ V k (ψ k)` for all `k`; the sets `gset` along `ψ` cover `Z` because the sets `cyl V` along
`ψ` shrink to `m`; so `z ∈ F s` for an initial segment `s` of `ψ`, and `z ∉ OA s` since
`(z, m) ∈ A`. Symmetrically for `B`, and Mathlib's `hasSeparatingCovers_iff_separatedNhds`
finishes the proof.

## Main results

* `TopologyByExample.Morita.normalSpace_prod_of_isMoritaPSpace`: the theorem for a metric space.
* `TopologyByExample.Morita.moritaPTheorem`: the statement `MoritaPTheorem`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Morita

variable {M Z : Type} [TopologicalSpace Z]

/-- The basic open set of `M` attached to a finite sequence `s`: the points lying in
`V i (s i)` for every index `i` of `s`. -/
def cyl (V : ℕ → M → Set M) (s : List M) : Set M :=
  {m | ∀ (i : ℕ) (h : i < s.length), m ∈ V i s[i]}

/-- Extending a finite sequence shrinks its basic set. -/
theorem cyl_anti (V : ℕ → M → Set M) {s t : List M} (h : s <+: t) : cyl V t ⊆ cyl V s := by
  intro m hm i hi
  rw [h.getElem hi]
  exact hm i _

/-- Membership in the basic set of an initial segment of an infinite sequence. -/
theorem mem_cyl_ofFn (V : ℕ → M → Set M) {n : ℕ} {ψ : ℕ → M} {m : M} :
    m ∈ cyl V (List.ofFn fun i : Fin n => ψ i) ↔ ∀ i < n, m ∈ V i (ψ i) := by
  simp [cyl]

/-- The basic sets are open when the `V i x` are. -/
theorem isOpen_cyl [TopologicalSpace M] {V : ℕ → M → Set M} (hV : ∀ i x, IsOpen (V i x))
    (s : List M) : IsOpen (cyl V s) := by
  have : cyl V s = ⋂ i : Fin s.length, V i s[i] := by
    ext m
    simp [cyl, Fin.forall_iff]
  rw [this]
  exact isOpen_iInter_of_finite fun i => hV _ _

/-- For each length `n`, the basic sets of the sequences of length `n` form a locally finite
family when every `V i` is locally finite. -/
theorem locallyFinite_cyl [TopologicalSpace M] {V : ℕ → M → Set M}
    (hV : ∀ i, LocallyFinite (V i)) (n : ℕ) :
    LocallyFinite fun s : {s : List M // s.length = n} => cyl V s.val := by
  intro m
  choose t ht hfin using fun i => hV i m
  refine ⟨⋂ i : Fin n, t i, iInter_mem.2 fun i => ht i, ?_⟩
  let g : {s : List M // s.length = n} → (Fin n → M) := fun s i => s.val[i.val]'(by
    rw [s.property]; exact i.isLt)
  have hg : Function.Injective g := by
    rintro ⟨s, hs⟩ ⟨u, hu⟩ h
    exact Subtype.ext (List.ext_getElem (hs.trans hu.symm) fun i h1 _ =>
      congrFun h ⟨i, hs ▸ h1⟩)
  refine ((Set.Finite.pi (t := fun i : Fin n => {x | (V i x ∩ t i).Nonempty})
    fun i => hfin i).preimage hg.injOn).subset ?_
  rintro s ⟨y, hy1, hy2⟩
  simp only [mem_preimage, Set.mem_pi]
  intro i _
  exact ⟨y, hy1 i.val (by rw [s.property]; exact i.isLt), mem_iInter.1 hy2 i⟩

/-- The largest open set `G` of `Z` such that `G × closure (cyl V s)` misses `C`: the complement
of the closure of the projection of `C ∩ (Z × closure (cyl V s))`. -/
def gset [TopologicalSpace M] (V : ℕ → M → Set M) (C : Set (Z × M)) (s : List M) : Set Z :=
  (closure (Prod.fst '' (C ∩ Prod.snd ⁻¹' closure (cyl V s))))ᶜ

/-- The sets `gset V C s` are open. -/
theorem isOpen_gset [TopologicalSpace M] (V : ℕ → M → Set M) (C : Set (Z × M)) (s : List M) :
    IsOpen (gset V C s) :=
  isClosed_closure.isOpen_compl

/-- The sets `gset V C s` increase along prefixes. -/
theorem gset_mono [TopologicalSpace M] (V : ℕ → M → Set M) (C : Set (Z × M)) {s t : List M}
    (h : s <+: t) : gset V C s ⊆ gset V C t :=
  compl_subset_compl.2 (closure_mono (image_mono (inter_subset_inter_right _
    (preimage_mono (closure_mono (cyl_anti V h))))))

/-- `gset V C s × closure (cyl V s)` misses `C`. -/
theorem not_mem_of_mem_gset [TopologicalSpace M] {V : ℕ → M → Set M} {C : Set (Z × M)}
    {s : List M} {z : Z} {m : M} (hz : z ∈ gset V C s) (hm : m ∈ closure (cyl V s)) :
    (z, m) ∉ C := fun hC => hz (subset_closure ⟨(z, m), ⟨hC, hm⟩, rfl⟩)

/-- If `(z, m) ∉ C` with `C` closed, and `m ∈ V k (ψ k)` for all `k`, where `V k x` lies in the
ball of radius `1 / (k + 1)` about `x`, then `z ∈ gset V C s` for some initial segment `s` of
`ψ`. -/
theorem exists_mem_gset [MetricSpace M] {V : ℕ → M → Set M}
    (hVb : ∀ k x, V k x ⊆ Metric.ball x (1 / ((k : ℝ) + 1))) {C : Set (Z × M)}
    (hC : IsClosed C) {z : Z} {m : M} (h : (z, m) ∉ C) {ψ : ℕ → M}
    (hψ : ∀ k, m ∈ V k (ψ k)) : ∃ n, z ∈ gset V C (List.ofFn fun i : Fin n => ψ i) := by
  obtain ⟨U, hU, W, hW, hUW⟩ := mem_nhds_prod_iff.1 (hC.isOpen_compl.mem_nhds h)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hW
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n + 1, ?_⟩
  have hsub : closure (cyl V (List.ofFn fun i : Fin (n + 1) => ψ i)) ⊆ Metric.ball m ε := by
    have h1 : cyl V (List.ofFn fun i : Fin (n + 1) => ψ i) ⊆
        Metric.ball (ψ n) (1 / ((n : ℝ) + 1)) := fun y hy =>
      hVb n _ ((mem_cyl_ofFn V).1 hy n (Nat.lt_succ_self n))
    refine (closure_mono h1).trans ((Metric.closure_ball_subset_closedBall).trans ?_)
    intro y hy
    have hm : dist m (ψ n) < 1 / ((n : ℝ) + 1) := hVb n _ (hψ n)
    rw [Metric.mem_closedBall] at hy
    rw [Metric.mem_ball]
    calc dist y m ≤ dist y (ψ n) + dist m (ψ n) := dist_triangle_right _ _ _
      _ < ε := by linarith
  intro hz
  obtain ⟨w, hwU, ⟨⟨z', y⟩, ⟨hzy, hy⟩, rfl⟩⟩ := mem_closure_iff_nhds.1 hz U hU
  exact hUW ⟨hwU, hball (hsub hy)⟩ hzy

/-- If `closure (O s) ⊆ gset V C s` for all `s`, then for each `n` the closure of the union of the
sets `O s × cyl V s` over the sequences `s` of length `n` misses `C`. -/
theorem disjoint_closure_iUnion [TopologicalSpace M] {V : ℕ → M → Set M}
    (hV : ∀ i, LocallyFinite (V i)) {C : Set (Z × M)} {O : List M → Set Z}
    (hO : ∀ s, closure (O s) ⊆ gset V C s) (n : ℕ) :
    Disjoint (closure (⋃ s : {s : List M // s.length = n}, O s.val ×ˢ cyl V s.val)) C := by
  rw [((locallyFinite_cyl hV n).prod_left fun s => O s.val).closure_iUnion]
  refine disjoint_iUnion_left.2 fun s => ?_
  rw [closure_prod_eq]
  exact Set.disjoint_left.2 fun p hp hC => not_mem_of_mem_gset (hO s.val hp.1) hp.2 hC

/-- The product of a normal Morita P-space with a metric space is normal. -/
theorem normalSpace_prod_of_isMoritaPSpace [NormalSpace Z] (hP : IsMoritaPSpace Z)
    [MetricSpace M] : NormalSpace (Z × M) := by
  have hV0 : ∀ k : ℕ, ∃ v : M → Set M, (∀ x, IsOpen (v x)) ∧ ⋃ x, v x = univ ∧
      LocallyFinite v ∧ ∀ x, v x ⊆ Metric.ball x (1 / ((k : ℝ) + 1)) := fun k =>
    precise_refinement _ (fun x => Metric.isOpen_ball)
      (eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, Metric.mem_ball_self (by positivity)⟩)
  choose V hVo hVc hVlf hVb using hV0
  refine ⟨fun A B hA hB hAB => ?_⟩
  obtain ⟨F, hF, hFcov⟩ := hP M (fun s => gset V A s ∪ gset V B s)
    (fun s => (isOpen_gset V A s).union (isOpen_gset V B s))
    (fun s t h => union_subset_union (gset_mono V A h) (gset_mono V B h))
  have hsplit : ∀ s, ∃ OA OB : Set Z, IsOpen OA ∧ IsOpen OB ∧ closure OA ⊆ gset V A s ∧
      closure OB ⊆ gset V B s ∧ F s ⊆ OA ∪ OB := by
    intro s
    obtain ⟨O1, hO1, h1, h1'⟩ := normal_exists_closure_subset ((hF s).1.sdiff (isOpen_gset V A s))
      (isOpen_gset V B s) fun z hz => ((hF s).2 hz.1).resolve_left hz.2
    obtain ⟨O2, hO2, h2, h2'⟩ := normal_exists_closure_subset ((hF s).1.sdiff hO1)
      (isOpen_gset V A s) fun z hz => by
        by_contra hzA
        exact hz.2 (h1 ⟨hz.1, hzA⟩)
    refine ⟨O2, O1, hO2, hO1, h2', h1', fun z hz => ?_⟩
    by_cases h : z ∈ O1
    · exact Or.inr h
    · exact Or.inl (h2 ⟨hz, h⟩)
  choose OA OB hOAo hOBo hOAc hOBc hFO using hsplit
  have hcov : ∀ (m : M) (z : Z), ∃ s, m ∈ cyl V s ∧ z ∈ F s := by
    intro m z
    have : ∀ k, ∃ x, m ∈ V k x := fun k => mem_iUnion.1 ((hVc k).symm ▸ mem_univ m)
    choose ψ hψ using this
    have hU : (⋃ n, (gset V A (List.ofFn fun i : Fin n => ψ i) ∪
        gset V B (List.ofFn fun i : Fin n => ψ i))) = univ := by
      refine eq_univ_of_forall fun z' => ?_
      by_cases h : (z', m) ∈ A
      · obtain ⟨n, hn⟩ := exists_mem_gset hVb hB (Set.disjoint_left.1 hAB h) hψ
        exact mem_iUnion.2 ⟨n, Or.inr hn⟩
      · obtain ⟨n, hn⟩ := exists_mem_gset hVb hA h hψ
        exact mem_iUnion.2 ⟨n, Or.inl hn⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 ((hFcov ψ hU).symm ▸ mem_univ z)
    exact ⟨_, (mem_cyl_ofFn V).2 fun i _ => hψ i, hn⟩
  have hopen : ∀ (O : List M → Set Z), (∀ s, IsOpen (O s)) → ∀ n,
      IsOpen (⋃ s : {s : List M // s.length = n}, O s.val ×ˢ cyl V s.val) := fun O hO n =>
    isOpen_iUnion fun s => (hO s.val).prod (isOpen_cyl hVo s.val)
  refine hasSeparatingCovers_iff_separatedNhds.1 ⟨⟨fun n =>
      ⋃ s : {s : List M // s.length = n}, OB s.val ×ˢ cyl V s.val, ?_, fun n =>
      ⟨hopen OB hOBo n, disjoint_closure_iUnion hVlf hOBc n⟩⟩, ⟨fun n =>
      ⋃ s : {s : List M // s.length = n}, OA s.val ×ˢ cyl V s.val, ?_, fun n =>
      ⟨hopen OA hOAo n, disjoint_closure_iUnion hVlf hOAc n⟩⟩⟩
  · rintro ⟨z, m⟩ hzm
    obtain ⟨s, hms, hzF⟩ := hcov m z
    rcases hFO s hzF with h | h
    · exact absurd hzm (not_mem_of_mem_gset (hOAc s (subset_closure h)) (subset_closure hms))
    · exact mem_iUnion.2 ⟨s.length, mem_iUnion.2 ⟨⟨s, rfl⟩, ⟨h, hms⟩⟩⟩
  · rintro ⟨z, m⟩ hzm
    obtain ⟨s, hms, hzF⟩ := hcov m z
    rcases hFO s hzF with h | h
    · exact mem_iUnion.2 ⟨s.length, mem_iUnion.2 ⟨⟨s, rfl⟩, ⟨h, hms⟩⟩⟩
    · exact absurd hzm (not_mem_of_mem_gset (hOBc s (subset_closure h)) (subset_closure hms))

/-- Morita's theorem, in the direction used here: the product of a normal Morita P-space with a
metrizable space is normal. -/
theorem moritaPTheorem : MoritaPTheorem := by
  intro Z _ _ hP M _ _
  let _ : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  exact normalSpace_prod_of_isMoritaPSpace hP

end TopologyByExample.Morita

end

end _Consolidated_017
