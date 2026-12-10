/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.Solutions.TbeOp4268.Separation

/-!
# A non-normal space of scattered height two separating countable closed sets

The points are row vertices `row α` and column vertices `col β` (`α, β < ω₁`) and cells
`cell α β`. Cells are isolated. A neighbourhood of `row α` must contain the cells `cell α β` for
all `β` in a left neighbourhood `(t, α)` of `α`, and a neighbourhood of `col β` must contain the
cells `cell α β` for all large enough `α`. (A row with `α` zero or a successor is isolated.)

The space is Hausdorff and has a basis of clopen sets. Its nonisolated points are vertices, so
they form a discrete set of cardinality at most `ℵ₁`, and the column vertices are not isolated.
The closed sets of rows and of columns cannot be separated: closing off a choice of column
neighbourhoods gives a limit ordinal `α` at which the row neighbourhood meets them. A countable
closed set lies in a clopen set containing only countably many vertices, and there the countable
separation lemma
`TopologyByExample.OpenProblems.Solutions.TbeOp4268.exists_open_separation_of_countable`
applies.

This answers Question 3 of L. Ludwig in E. Pearl (ed.), *Problems from Topology Proceedings*,
Topology Atlas, 2003, Oxford 2000 problems, p. 157, with `λ = ℵ₁`. The construction was proposed
by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by
the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

/-- The points of the space: row vertices, column vertices and cells. -/
inductive Pt : Type
  /-- The row vertex with index `α`. -/
  | row (α : OmegaOne)
  /-- The column vertex with index `β`. -/
  | col (β : OmegaOne)
  /-- The isolated cell in row `α` and column `β`. -/
  | cell (α β : OmegaOne)

namespace Pt

/-- `U` is a neighbourhood of the point `x`, in the sense defining the topology. -/
def Good : Pt → Set Pt → Prop
  | row α, U => ∀ᶠ β in 𝓝[<] α, cell α β ∈ U
  | col β, U => ∀ᶠ α in atTop, cell α β ∈ U
  | cell _ _, _ => True

/-- A superset of a neighbourhood is a neighbourhood. -/
theorem Good.mono {x : Pt} {U V : Set Pt} (h : Good x U) (hUV : U ⊆ V) : Good x V := by
  cases x with
  | row α => exact Eventually.mono (p := fun β ↦ cell α β ∈ U) h fun _ hb ↦ hUV hb
  | col β => exact Eventually.mono (p := fun α ↦ cell α β ∈ U) h fun _ ha ↦ hUV ha
  | cell _ _ => trivial

/-- The intersection of two neighbourhoods is a neighbourhood. -/
theorem Good.inter {x : Pt} {U V : Set Pt} (hU : Good x U) (hV : Good x V) : Good x (U ∩ V) := by
  cases x with
  | row α => exact Eventually.and (p := fun β ↦ cell α β ∈ U) hU hV
  | col β => exact Eventually.and (p := fun α ↦ cell α β ∈ U) hU hV
  | cell _ _ => trivial

/-- The topology: a set is open when it is a neighbourhood of each of its points. -/
instance : TopologicalSpace Pt where
  IsOpen U := ∀ x ∈ U, Good x U
  isOpen_univ x _ := by
    cases x with
    | row α => exact Eventually.of_forall fun _ ↦ mem_univ _
    | col β => exact Eventually.of_forall fun _ ↦ mem_univ _
    | cell _ _ => trivial
  isOpen_inter U V hU hV x hx := (hU x hx.1).inter (hV x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx
    exact (hS U hUS x hxU).mono (subset_sUnion_of_mem hUS)

/-- A set is open when it is a neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ ∀ x ∈ U, Good x U := Iff.rfl

/-! ### Filters on the indices -/

/-- The complement of a point is a left neighbourhood of `α` in the filter `𝓝[<] α`. -/
theorem compl_singleton_mem_nhdsLT (α β : OmegaOne) : ({β}ᶜ : Set OmegaOne) ∈ 𝓝[<] α := by
  by_cases h : β < α
  · exact mem_of_superset (Ioo_mem_nhdsLT h) fun _ hx ↦ ne_of_gt hx.1
  · exact mem_of_superset self_mem_nhdsWithin fun _ hx ↦ ne_of_lt (lt_of_lt_of_le hx (not_lt.1 h))

/-- The complement of a point is eventually large. -/
theorem compl_singleton_mem_atTop (α : OmegaOne) : ({α}ᶜ : Set OmegaOne) ∈ atTop :=
  mem_of_superset (Ioi_mem_atTop α) fun _ hx ↦ ne_of_gt hx

/-! ### Clopen sets -/

/-- Cells are isolated. -/
theorem isOpen_singleton_cell (α β : OmegaOne) : IsOpen ({cell α β} : Set Pt) := by
  intro x hx
  rw [mem_singleton_iff] at hx
  subst hx
  trivial

/-- Points are closed. -/
theorem isOpen_compl_singleton (y : Pt) : IsOpen ({y}ᶜ : Set Pt) := by
  intro x hx
  cases x with
  | row α =>
    cases y with
    | cell a b =>
      exact Eventually.mono (p := fun β ↦ β ∈ ({b}ᶜ : Set OmegaOne))
        (compl_singleton_mem_nhdsLT α b) fun β hβ h ↦ hβ (cell.inj h).2
    | _ => exact Eventually.of_forall fun β h ↦ Pt.noConfusion h
  | col β =>
    cases y with
    | cell a b =>
      exact Eventually.mono (p := fun α ↦ α ∈ ({a}ᶜ : Set OmegaOne))
        (compl_singleton_mem_atTop a) fun α hα h ↦ hα (cell.inj h).1
    | _ => exact Eventually.of_forall fun α h ↦ Pt.noConfusion h
  | cell _ _ => trivial

/-- The space is `T₁`. -/
instance : T1Space Pt :=
  ⟨fun y ↦ isOpen_compl_iff.1 (isOpen_compl_singleton y)⟩

/-- The row set over `T`: the row vertex `row α` and the cells `cell α β` with `β ∈ T`. -/
def rowSet (α : OmegaOne) (T : Set OmegaOne) : Set Pt :=
  {x | x = row α ∨ ∃ β ∈ T, x = cell α β}

/-- The column set over `T`: the column vertex `col β` and the cells `cell α β` with `α ∈ T`. -/
def colSet (β : OmegaOne) (T : Set OmegaOne) : Set Pt :=
  {x | x = col β ∨ ∃ α ∈ T, x = cell α β}

/-- Membership of a cell in a row set. -/
theorem cell_mem_rowSet {α a b : OmegaOne} {T : Set OmegaOne} :
    cell a b ∈ rowSet α T ↔ a = α ∧ b ∈ T := by
  simp [rowSet, and_comm]

/-- Membership of a cell in a column set. -/
theorem cell_mem_colSet {β a b : OmegaOne} {T : Set OmegaOne} :
    cell a b ∈ colSet β T ↔ b = β ∧ a ∈ T := by
  simp only [colSet, mem_ofPred_eq, reduceCtorEq, false_or, cell.injEq]
  constructor
  · rintro ⟨_, h, rfl, rfl⟩
    exact ⟨rfl, h⟩
  · rintro ⟨rfl, h⟩
    exact ⟨a, h, rfl, rfl⟩

/-- A row set over a left neighbourhood of `α` is clopen. -/
theorem isClopen_rowSet {α : OmegaOne} {T : Set OmegaOne} (hT : T ∈ 𝓝[<] α) :
    IsClopen (rowSet α T) := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · intro x hx
    cases x with
    | row a =>
      have ha : a ≠ α := fun h ↦ hx (Or.inl (by rw [h]))
      exact Eventually.of_forall fun β h ↦ ha (cell_mem_rowSet.1 h).1
    | col b =>
      exact Eventually.mono (p := fun a ↦ a ∈ ({α}ᶜ : Set OmegaOne))
        (compl_singleton_mem_atTop α) fun a ha h ↦ ha (cell_mem_rowSet.1 h).1
    | cell _ _ => trivial
  · intro x hx
    cases x with
    | row a =>
      have ha : a = α := by simpa [rowSet] using hx
      subst ha
      exact Eventually.mono (p := fun β ↦ β ∈ T) hT fun β hβ ↦ cell_mem_rowSet.2 ⟨rfl, hβ⟩
    | col b => simp [rowSet] at hx
    | cell _ _ => trivial

/-- A column set over a final segment is clopen. -/
theorem isClopen_colSet {β : OmegaOne} {T : Set OmegaOne} (hT : T ∈ atTop) :
    IsClopen (colSet β T) := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · intro x hx
    cases x with
    | row a =>
      exact Eventually.mono (p := fun b ↦ b ∈ ({β}ᶜ : Set OmegaOne))
        (compl_singleton_mem_nhdsLT a β) fun b hb h ↦ hb (cell_mem_colSet.1 h).1
    | col b =>
      have hb : b ≠ β := fun h ↦ hx (Or.inl (by rw [h]))
      exact Eventually.of_forall fun a h ↦ hb (cell_mem_colSet.1 h).1
    | cell _ _ => trivial
  · intro x hx
    cases x with
    | row a => simp [colSet] at hx
    | col b =>
      have hb : b = β := by simpa [colSet] using hx
      subst hb
      exact Eventually.mono (p := fun a ↦ a ∈ T) hT fun a ha ↦ cell_mem_colSet.2 ⟨rfl, ha⟩
    | cell _ _ => trivial

/-- Every point has arbitrarily small clopen neighbourhoods. -/
theorem exists_isClopen_subset (x : Pt) (U : Set Pt) (hU : IsOpen U) (hx : x ∈ U) :
    ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have hg := hU x hx
  cases x with
  | row α =>
    refine ⟨rowSet α {β | cell α β ∈ U}, isClopen_rowSet hg, Or.inl rfl, ?_⟩
    rintro y (rfl | ⟨β, hβ, rfl⟩)
    · exact hx
    · exact hβ
  | col β =>
    refine ⟨colSet β {α | cell α β ∈ U}, isClopen_colSet hg, Or.inl rfl, ?_⟩
    rintro y (rfl | ⟨α, hα, rfl⟩)
    · exact hx
    · exact hα
  | cell α β =>
    exact ⟨{cell α β}, ⟨isClosed_singleton, isOpen_singleton_cell α β⟩, rfl,
      singleton_subset_iff.2 hx⟩

/-- The space is Hausdorff. -/
instance : T2Space Pt := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨W, hW, hxW, hWy⟩ := exists_isClopen_subset x {y}ᶜ (isOpen_compl_singleton y) hxy
  exact ⟨W, Wᶜ, hW.isOpen, hW.compl.isOpen, hxW, fun h ↦ hWy h rfl, disjoint_compl_right⟩

/-! ### The nonisolated points -/

/-- The column vertices are not isolated. -/
theorem not_isOpen_singleton_col (β : OmegaOne) : ¬ IsOpen ({col β} : Set Pt) := by
  intro h
  obtain ⟨α, hα⟩ := (h (col β) rfl : ∀ᶠ α in atTop, cell α β ∈ ({col β} : Set Pt)).exists
  exact Pt.noConfusion (mem_singleton_iff.1 hα)

/-- The nonisolated points are vertices. -/
theorem mem_range_of_not_isOpen {x : Pt} (hx : ¬ IsOpen ({x} : Set Pt)) :
    x ∈ range (Sum.elim row col) := by
  cases x with
  | row α => exact ⟨Sum.inl α, rfl⟩
  | col β => exact ⟨Sum.inr β, rfl⟩
  | cell α β => exact absurd (isOpen_singleton_cell α β) hx

/-- The nonisolated points form a discrete set. -/
theorem isDiscrete_nonIso : IsDiscrete {x : Pt | ¬ IsOpen ({x} : Set Pt)} := by
  refine ⟨discreteTopology_iff_isOpen_singleton.2 fun ⟨x, hx⟩ ↦ ?_⟩
  rw [isOpen_induced_iff]
  obtain ⟨v, rfl⟩ := mem_range_of_not_isOpen hx
  cases v with
  | inl α =>
    refine ⟨rowSet α univ, (isClopen_rowSet univ_mem).isOpen, ?_⟩
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, Sum.elim_inl]
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h | ⟨β, -, rfl⟩)
    · exact h
    · exact absurd (isOpen_singleton_cell α β) hy
  | inr β =>
    refine ⟨colSet β univ, (isClopen_colSet univ_mem).isOpen, ?_⟩
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, Sum.elim_inr]
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h | ⟨α, -, rfl⟩)
    · exact h
    · exact absurd (isOpen_singleton_cell α β) hy

/-- There are `ℵ₁` countable ordinals. -/
theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
  change Cardinal.mk (ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- There are at most `ℵ₁` nonisolated points. -/
theorem mk_nonIso_le : Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)} ≤ Cardinal.aleph 1 := by
  calc Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)}
      ≤ Cardinal.mk (range (Sum.elim row col)) :=
        Cardinal.mk_le_mk_of_subset fun _ hx ↦ mem_range_of_not_isOpen hx
    _ ≤ Cardinal.mk (OmegaOne ⊕ OmegaOne) := Cardinal.mk_range_le
    _ = Cardinal.aleph 1 := by
        rw [Cardinal.mk_sum, Cardinal.lift_id, mk_omegaOne]
        exact Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)

/-! ### Non-normality -/

/-- The row vertices form a closed set. -/
theorem isClosed_rows : IsClosed {x : Pt | ∃ α, x = row α} := by
  refine isOpen_compl_iff.1 fun x hx ↦ ?_
  cases x with
  | row α => exact absurd ⟨α, rfl⟩ hx
  | col β => exact Eventually.of_forall fun α ⟨_, h⟩ ↦ Pt.noConfusion h
  | cell _ _ => trivial

/-- The column vertices form a closed set. -/
theorem isClosed_cols : IsClosed {x : Pt | ∃ β, x = col β} := by
  refine isOpen_compl_iff.1 fun x hx ↦ ?_
  cases x with
  | row α => exact Eventually.of_forall fun β ⟨_, h⟩ ↦ Pt.noConfusion h
  | col β => exact absurd ⟨β, rfl⟩ hx
  | cell _ _ => trivial

/-- Closing off: given `s : ω₁ → ω₁`, a countable ordinal above `g` and above `s β` for every
`β ≤ g`. -/
theorem exists_next (s : OmegaOne → OmegaOne) (g : OmegaOne) :
    ∃ b, g < b ∧ ∀ β ≤ g, s β < b := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iic g).image s).insert g)
  exact ⟨succ c, (hc (mem_insert _ _)).trans_lt (lt_succ c),
    fun β hβ ↦ (hc (mem_insert_of_mem _ (mem_image_of_mem s hβ))).trans_lt (lt_succ c)⟩

/-- The space is not normal: the closed sets of rows and of columns cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace Pt := by
  intro hN
  obtain ⟨U, V, hU, hV, hCU, hRV, hUV⟩ :=
    normal_separation isClosed_cols isClosed_rows (by
      rw [disjoint_left]
      rintro x ⟨β, rfl⟩ ⟨α, h⟩
      exact Pt.noConfusion h)
  have hs : ∀ β, ∃ s, ∀ α, s ≤ α → cell α β ∈ U := fun β ↦
    eventually_atTop.1 (hU (col β) (hCU ⟨β, rfl⟩))
  choose s hs using hs
  choose next hnext using exists_next s
  let γ : ℕ → OmegaOne := fun n ↦ next^[n] ⊥
  have hγ : ∀ n, γ (n + 1) = next (γ n) := fun n ↦ Function.iterate_succ_apply' next n ⊥
  have hbdd : BddAbove (range γ) := OmegaOne.bddAbove_of_countable (countable_range γ)
  let α := ⨆ n, γ n
  have hlt : ∀ n, γ n < α := fun n ↦
    ((hγ n).symm ▸ (hnext (γ n)).1 : γ n < γ (n + 1)).trans_le (le_ciSup hbdd (n + 1))
  have hrow : ∀ᶠ β in 𝓝[<] α, cell α β ∈ V := hV (row α) (hRV ⟨α, rfl⟩)
  obtain ⟨t, ht, htV⟩ := (mem_nhdsLT_iff_exists_Ioo_subset' (hlt 0)).1 hrow
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 ht
  have hcV : cell α (γ n) ∈ V := htV ⟨hn, hlt n⟩
  have hsα : s (γ n) ≤ α :=
    ((hγ n).symm ▸ (hnext (γ n)).2 (γ n) le_rfl : s (γ n) < γ (n + 1)).le.trans
      (le_ciSup hbdd (n + 1))
  exact disjoint_left.1 hUV (hs (γ n) α hsα) hcV

/-! ### Separating countable closed sets -/

/-- The index of a point: its row or column, and for a cell the smaller of the two. -/
noncomputable def rank : Pt → OmegaOne
  | row α => α
  | col β => β
  | cell α β => min α β

/-- The points of index at most `γ` form a clopen set. -/
theorem isClopen_rank_le (γ : OmegaOne) : IsClopen {x : Pt | rank x ≤ γ} := by
  refine ⟨isOpen_compl_iff.1 fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · cases x with
    | row α =>
      have hα : γ < α := not_le.1 hx
      exact Eventually.mono (p := fun β ↦ β ∈ Ioo γ α) (Ioo_mem_nhdsLT hα)
        fun β hβ h ↦ (not_le.2 (lt_min hα hβ.1)) h
    | col β =>
      have hβ : γ < β := not_le.1 hx
      exact Eventually.mono (p := fun α ↦ α ∈ Ioi γ) (Ioi_mem_atTop γ)
        fun α hα h ↦ (not_le.2 (lt_min hα hβ)) h
    | cell _ _ => trivial
  · cases x with
    | row α => exact Eventually.of_forall fun β ↦ (min_le_left α β).trans hx
    | col β => exact Eventually.of_forall fun α ↦ (min_le_right α β).trans hx
    | cell _ _ => trivial

/-- Only countably many nonisolated points have index at most `γ`. -/
theorem countable_rank_le_nonIso (γ : OmegaOne) :
    ({x : Pt | rank x ≤ γ} ∩ {x | ¬ IsOpen ({x} : Set Pt)}).Countable := by
  refine (((OmegaOne.countable_Iic γ).image row).union
    ((OmegaOne.countable_Iic γ).image col)).mono ?_
  rintro x ⟨hr, hx⟩
  obtain ⟨v, rfl⟩ := mem_range_of_not_isOpen hx
  cases v with
  | inl α => exact Or.inl ⟨α, hr, rfl⟩
  | inr β => exact Or.inr ⟨β, hr, rfl⟩

/-- A countable closed set and a disjoint closed set have disjoint open neighbourhoods. -/
theorem exists_separation_of_countable {A B : Set Pt} (hAc : A.Countable) (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hAc.image rank)
  set S := {x : Pt | rank x ≤ γ}
  have hS := isClopen_rank_le γ
  have hAS : A ⊆ S := fun x hx ↦ hγ (mem_image_of_mem rank hx)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    exists_open_separation_of_countable exists_isClopen_subset hA (hB.inter hS.isClosed)
      (hAB.mono_right inter_subset_left)
      ((countable_rank_le_nonIso γ).mono (inter_subset_inter_left _
        (union_subset hAS inter_subset_right)))
  refine ⟨U ∩ S, V ∪ Sᶜ, hU.inter hS.isOpen, hV.union hS.compl.isOpen,
    subset_inter hAU hAS, fun x hx ↦ ?_, ?_⟩
  · by_cases hxS : x ∈ S
    · exact Or.inl (hBV ⟨hx, hxS⟩)
    · exact Or.inr hxS
  · rw [disjoint_union_right]
    exact ⟨hUV.mono_left inter_subset_left, disjoint_compl_right.mono_left inter_subset_right⟩

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp4268
