/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Logic.Small.Set
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.FixedPoint
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.SparseTwin010

/-!
# `TopologyByExample.Theorems.SparseTwin070`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.KappaDowker.Basic
section _Consolidated_001

/-!
# Rudin's κ-Dowker space: the carrier and its topology

Fix an infinite cardinal `κ` and cardinal parameters `P : Params κ`, a strictly increasing family
`(λ_α)_{α < κ}` of regular cardinals above `κ`. Rudin's κ-Dowker space `Space P` consists of the
functions `f` on the initial ordinal of `κ` with `f α ≤ λ_α` for every `α` such that every value
`f α` has cofinality above `κ`, and for some `β` every value has cofinality at most `λ_β`.

The topology has as a basis the boxes `{h | l < h ≤ u}`, with strict and weak inequalities taken
coordinatewise. With `κ = ℵ₀` and `λ_n = ℵ_{n+1}` the same definition gives Rudin's original
Dowker space (those values need not satisfy the hypothesis `λ_α ^ κ = λ_α` of `Params`).

The points are functions into `Ordinal.{0}`, so `Space P` lives in `Type 1`; it is small
(`Space.small`), and is transported to `Type` where needed.

## Main results

* `TopologyByExample.KappaDowker.Space.basis`: the boxes form a basis.
* `TopologyByExample.KappaDowker.Space.isClopen_box`: boxes are clopen.
* `TopologyByExample.KappaDowker.Space.isOpen_iInter_of_mk_le`: an intersection of at most `κ`
  open sets is open.
* `TopologyByExample.KappaDowker.Space.isClopen_coord_le`: coordinate cuts are clopen.
* the space is Hausdorff.

The definitions and lemmas of this file are adapted from the library's formalization of Rudin's
Dowker space in `TopologyByExample.Spaces.RudinPart01` (the carrier, the boxes and their basis,
clopen boxes, the Hausdorff property, and the `P`-space and coordinate-cut lemmas), generalised
from countably many coordinates bounded by `ω_{n+1}` to `κ` many coordinates bounded by `λ_α`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.KappaDowker

variable {κ : Cardinal.{0}}

/-- Rudin's κ-Dowker space for the parameters `P`. -/
@[ext] structure Space (P : Params κ) : Type 1 where
  /-- The coordinate function. -/
  coord : Idx κ → Ordinal.{0}
  /-- Each coordinate is at most `λ_α`. -/
  le_top : ∀ i, coord i ≤ P.top i
  /-- Each coordinate has cofinality above `κ`. -/
  lt_cof : ∀ i, κ < (coord i).cof
  /-- The coordinate cofinalities are bounded by a single `λ_β`. -/
  bounded : ∃ β, ∀ i, (coord i).cof ≤ P.lam β

namespace Space

variable {P : Params κ}

/-- Every coordinate is positive. -/
theorem coord_pos (x : Space P) (i : Idx κ) : 0 < x.coord i := by
  apply pos_iff_ne_zero.2
  intro h
  have hc := x.lt_cof i
  rw [h, Ordinal.cof_zero] at hc
  exact (not_lt_zero hc).elim

/-- The basic box with strict lower bound `l` and weak upper bound `u`. -/
def box (l u : Idx κ → Ordinal.{0}) : Set (Space P) :=
  {x | ∀ i, l i < x.coord i ∧ x.coord i ≤ u i}

/-- The family of basic boxes. -/
def boxes : Set (Set (Space P)) := {U | ∃ l u, U = box l u}

instance : TopologicalSpace (Space P) := generateFrom boxes

/-- Basic boxes are open. -/
theorem isOpen_box (l u : Idx κ → Ordinal.{0}) : IsOpen (box (P := P) l u) :=
  isOpen_generateFrom_of_mem ⟨l, u, rfl⟩

/-- A point lies in the box bounded below by zero and above by itself. -/
theorem mem_box_zero_self (x : Space P) : x ∈ box 0 x.coord :=
  fun i ↦ ⟨x.coord_pos i, le_rfl⟩

/-- The whole space is a basic box. -/
theorem univ_mem_boxes : Set.univ ∈ boxes (P := P) := by
  refine ⟨0, P.top, ?_⟩
  ext x
  simp only [mem_univ, true_iff]
  exact fun i ↦ ⟨x.coord_pos i, x.le_top i⟩

/-- Intersections of basic boxes are basic boxes. -/
theorem inter_mem_boxes {U V : Set (Space P)} (hU : U ∈ boxes) (hV : V ∈ boxes) :
    U ∩ V ∈ boxes := by
  obtain ⟨l, u, rfl⟩ := hU
  obtain ⟨l', u', rfl⟩ := hV
  refine ⟨fun i ↦ max (l i) (l' i), fun i ↦ min (u i) (u' i), ?_⟩
  ext x
  simp only [box, mem_inter_iff, mem_ofPred_eq, max_lt_iff, le_min_iff]
  constructor
  · rintro ⟨h, h'⟩ i
    exact ⟨⟨(h i).1, (h' i).1⟩, (h i).2, (h' i).2⟩
  · intro h
    exact ⟨fun i ↦ ⟨(h i).1.1, (h i).2.1⟩, fun i ↦ ⟨(h i).1.2, (h i).2.2⟩⟩

/-- The basic boxes form a topological basis. -/
theorem basis : IsTopologicalBasis (boxes (P := P)) := by
  simpa only [insert_eq_of_mem (univ_mem_boxes (P := P))] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes (P := P)) rfl
      (fun _ hU _ hV ↦ inter_mem_boxes hU hV)

/-- Every open neighbourhood of a point contains a basic box with that point as upper bound. -/
theorem exists_box_self_subset {x : Space P} {U : Set (Space P)} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ l : Idx κ → Ordinal.{0}, (∀ i, l i < x.coord i) ∧ box l x.coord ⊆ U := by
  obtain ⟨V, ⟨l, u, rfl⟩, hxV, hVU⟩ := basis.exists_subset_of_mem_open hx hU
  refine ⟨l, fun i ↦ (hxV i).1, ?_⟩
  intro y hy
  exact hVU (fun i ↦ ⟨(hy i).1, (hy i).2.trans (hxV i).2⟩)

/-- A set is open as soon as each of its points is the upper bound of a box inside it. -/
theorem isOpen_of_forall_box {U : Set (Space P)}
    (h : ∀ x ∈ U, ∃ l : Idx κ → Ordinal.{0}, (∀ i, l i < x.coord i) ∧ box l x.coord ⊆ U) :
    IsOpen U := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨l, hl, hlU⟩ := h x hx
  exact ⟨box l x.coord, hlU, isOpen_box _ _, fun i ↦ ⟨hl i, le_rfl⟩⟩

/-- Basic boxes are closed. -/
theorem isClosed_box (l u : Idx κ → Ordinal.{0}) : IsClosed (box (P := P) l u) := by
  classical
  rw [← isOpen_compl_iff]
  apply isOpen_of_forall_box
  intro x hx
  change ¬ (∀ i, l i < x.coord i ∧ x.coord i ≤ u i) at hx
  obtain ⟨i, hi⟩ := not_forall.1 hx
  by_cases hlo : l i < x.coord i
  · have hhi : u i < x.coord i := lt_of_not_ge (fun h ↦ hi ⟨hlo, h⟩)
    refine ⟨Function.update 0 i (u i), fun j ↦ ?_, ?_⟩
    · by_cases hj : j = i
      · subst j
        simpa only [Function.update_self] using hhi
      · simpa only [Function.update_of_ne hj, Pi.zero_apply] using x.coord_pos j
    · intro y hy hyb
      have h1 : u i < y.coord i := by simpa only [Function.update_self] using (hy i).1
      exact (not_lt_of_ge (hyb i).2) h1
  · refine ⟨0, fun j ↦ x.coord_pos j, ?_⟩
    intro y hy hyb
    exact hlo ((hyb i).1.trans_le (hy i).2)

/-- Basic boxes are clopen. -/
theorem isClopen_box (l u : Idx κ → Ordinal.{0}) : IsClopen (box (P := P) l u) :=
  ⟨isClosed_box l u, isOpen_box l u⟩

/-- A strict coordinate inequality is witnessed by disjoint open neighbourhoods. -/
theorem exists_disjoint_nhds_of_coord_lt {x y : Space P} {i : Idx κ}
    (h : x.coord i < y.coord i) :
    ∃ U V : Set (Space P), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  refine ⟨box 0 x.coord, (box 0 x.coord)ᶜ, isOpen_box _ _,
    (isClosed_box _ _).isOpen_compl, mem_box_zero_self x, ?_, disjoint_compl_right⟩
  intro hy
  exact (not_lt_of_ge (hy i).2) h

instance : T2Space (Space P) where
  t2 x y hxy := by
    have hc : ∃ i, x.coord i ≠ y.coord i := by
      by_contra! h
      exact hxy (Space.ext (funext h))
    obtain ⟨i, hi⟩ := hc
    rcases lt_or_gt_of_ne hi with h | h
    · exact exists_disjoint_nhds_of_coord_lt h
    · obtain ⟨U, V, hUo, hVo, hyU, hxV, hUV⟩ := exists_disjoint_nhds_of_coord_lt h
      exact ⟨V, U, hVo, hUo, hxV, hyU, hUV.symm⟩

/-- At most `κ` strict lower bounds below a point have a common strict upper bound below it. -/
theorem exists_upper_bound_below {ι : Type} (hι : #ι ≤ κ) (x : Space P)
    (lower : ι → Idx κ → Ordinal.{0}) (h : ∀ j i, lower j i < x.coord i) :
    ∃ l : Idx κ → Ordinal.{0}, (∀ i, l i < x.coord i) ∧ ∀ j i, lower j i ≤ l i := by
  refine ⟨fun i ↦ ⨆ j, lower j i, fun i ↦ ?_, fun j i ↦ ?_⟩
  · exact Ordinal.iSup_lt_of_lt_cof (hι.trans_lt (x.lt_cof i)) (fun j ↦ h j i)
  · exact Ordinal.le_iSup (fun j ↦ lower j i) j

/-- An intersection of at most `κ` open sets is open. -/
theorem isOpen_iInter_of_mk_le {ι : Type} (hι : #ι ≤ κ) {U : ι → Set (Space P)}
    (hU : ∀ j, IsOpen (U j)) : IsOpen (⋂ j, U j) := by
  apply isOpen_of_forall_box
  intro x hx
  have hb (j : ι) := exists_box_self_subset (hU j) (mem_iInter.1 hx j)
  choose lower hlower hsub using hb
  obtain ⟨l, hl, hll⟩ := exists_upper_bound_below hι x lower hlower
  refine ⟨l, hl, fun y hy ↦ mem_iInter.2 fun j ↦ hsub j fun i ↦ ⟨?_, (hy i).2⟩⟩
  exact (hll j i).trans_lt (hy i).1

/-- Bounding one coordinate defines a clopen set. -/
theorem isClopen_coord_le (i : Idx κ) (a : Ordinal.{0}) :
    IsClopen {x : Space P | x.coord i ≤ a} := by
  classical
  have he : {x : Space P | x.coord i ≤ a} = box 0 (Function.update P.top i a) := by
    ext x
    constructor
    · intro hx j
      change x.coord i ≤ a at hx
      refine ⟨x.coord_pos j, ?_⟩
      by_cases hj : j = i
      · subst j
        simpa only [Function.update_self] using hx
      · simpa only [Function.update_of_ne hj] using x.le_top j
    · intro hx
      change x.coord i ≤ a
      simpa only [Function.update_self] using (hx i).2
  rw [he]
  exact isClopen_box _ _

instance small : Small.{0} (Space P) := by
  let f : Space P → ∀ i : Idx κ, Iio (Order.succ (P.top i)) :=
    fun x i ↦ ⟨x.coord i, Order.lt_succ_iff.2 (x.le_top i)⟩
  refine small_of_injective (f := f) ?_
  intro x y hxy
  ext i
  exact congrArg Subtype.val (congrFun hxy i)

end Space

end TopologyByExample.KappaDowker

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.KappaDowker.Cardinals
section _Consolidated_002

/-!
# Cardinal facts for Rudin's κ-Dowker spaces

This file proves the cardinal and ordinal facts used in Rudin's construction of a κ-Dowker space.

* `Params.nonempty`: for every infinite cardinal `κ` there is a family of parameters
  `Params κ`, namely `λ_α = (ℶ_(κ + α + 1))⁺`. The power identity `λ_α ^ κ = λ_α` comes from the
  general criterion `power_eq_self_of_isRegular`: a regular cardinal `λ > κ` all of whose proper
  initial segments `b` satisfy `|b| ^ κ ≤ λ` has `λ ^ κ = λ`.
* For each coordinate `α`, the index type of length `λ_α`: its cardinality, the cardinality of
  its initial segments, upper bounds for small families, the bound on `κ`-tuples, recurrent
  enumerations of small types, and cofinal maps into ordinals of cofinality at most `λ_α`.
* The stage index type of length `κ⁺`: its cardinality, the cardinality of its initial
  segments, and upper bounds for families of size at most `κ`.

This file follows the plan of, and generalises, the recurrent enumerations, initial-segment
bounds and cofinal maps of `TopologyByExample.Spaces.RudinPart01` and
`TopologyByExample.Spaces.RudinPart02`, which formalize Rudin's original Dowker space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Cardinal Set

namespace TopologyByExample.KappaDowker

/-! ## Bounds in the index type of an ordinal -/

/-- A family of fewer than `o.cof` elements of `o.ToType` is strictly bounded above. -/
theorem exists_toType_above_of_lt_cof {o : Ordinal.{0}} {ι : Type} (h : #ι < o.cof)
    (f : ι → o.ToType) : ∃ a : o.ToType, ∀ i, f i < a := by
  have hs : ⨆ i, ((f i).toOrd : Ordinal) + 1 < o :=
    Ordinal.iSup_add_one_lt_of_lt_cof h (fun i ↦ (f i).toOrd.property)
  refine ⟨Ordinal.ToType.mk ⟨_, hs⟩, fun i ↦ ?_⟩
  have hi : (f i).toOrd < (⟨_, hs⟩ : Iio o) := by
    change ((f i).toOrd : Ordinal) < _
    exact (lt_add_one ((f i).toOrd : Ordinal)).trans_le
      (Ordinal.le_iSup (fun i ↦ ((f i).toOrd : Ordinal) + 1) i)
  simpa only [Ordinal.ToType.toOrd, OrderIso.apply_symm_apply] using
    (Ordinal.ToType.mk (o := o)).strictMono hi

/-- A proper initial segment of the initial ordinal of `c` has cardinality less than `c`. -/
theorem mk_Iio_ord_toType_lt (c : Cardinal.{0}) (a : c.ord.ToType) : #(Iio a) < c := by
  have h := Cardinal.mk_Iio_lt a (by simp)
  rwa [Cardinal.mk_ord_toType] at h

/-- The supremum of at most `κ` ordinals below `a` is below `a` when `κ < a.cof`. -/
theorem iSup_lt_of_mk_le {κ : Cardinal.{0}} {ι : Type} {f : ι → Ordinal.{0}} {a : Ordinal.{0}}
    (hι : #ι ≤ κ) (ha : κ < a.cof) (hf : ∀ i, f i < a) : ⨆ i, f i < a :=
  Ordinal.iSup_lt_of_lt_cof (hι.trans_lt ha) hf

/-! ## A criterion for `λ ^ κ = λ` -/

/-- If `λ` is regular, `κ < λ`, and every proper initial segment `b` of `λ` satisfies
`|b| ^ κ ≤ λ`, then `λ ^ κ = λ`: every function from `κ` to `λ` is bounded below `λ`. -/
theorem power_eq_self_of_isRegular {κ lam : Cardinal.{0}} (hreg : lam.IsRegular) (hκ : κ < lam)
    (hκ0 : κ ≠ 0) (hb : ∀ b : lam.ord.ToType, #(Iio b) ^ κ ≤ lam) : lam ^ κ = lam := by
  classical
  refine le_antisymm ?_ (Cardinal.self_le_power _ (Cardinal.one_le_iff_ne_zero.2 ?_))
  · have hbound (f : κ.ord.ToType → lam.ord.ToType) : ∃ b, ∀ i, f i < b :=
      exists_toType_above_of_lt_cof (by rwa [Cardinal.mk_ord_toType, hreg.cof_ord]) f
    let F : (κ.ord.ToType → lam.ord.ToType) → Σ b : lam.ord.ToType, (κ.ord.ToType → Iio b) :=
      fun f ↦ ⟨(hbound f).choose, fun i ↦ ⟨f i, (hbound f).choose_spec i⟩⟩
    let G : (Σ b : lam.ord.ToType, (κ.ord.ToType → Iio b)) → κ.ord.ToType → lam.ord.ToType :=
      fun p i ↦ (p.2 i).val
    have hF : Function.Injective F := Function.LeftInverse.injective (g := G) fun _ ↦ rfl
    have hle := Cardinal.mk_le_of_injective hF
    rw [← Cardinal.power_def, Cardinal.mk_ord_toType, Cardinal.mk_ord_toType,
      Cardinal.mk_sigma] at hle
    refine hle.trans ((Cardinal.sum_le_sum _ (fun _ ↦ lam) fun b ↦ ?_).trans ?_)
    · rw [← Cardinal.power_def, Cardinal.mk_ord_toType]
      exact hb b
    · rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_ord_toType]
      exact (Cardinal.mul_eq_self hreg.aleph0_le).le
  · exact hκ0

/-! ## Existence of parameters -/

/-- If `κ ≤ ℶ_o` then `ℶ_(o + 1) ^ κ = ℶ_(o + 1)`. -/
theorem beth_succ_power_eq {κ : Cardinal.{0}} {o : Ordinal.{0}} (hκ : κ ≤ ℶ_ o) (h0 : κ ≠ 0) :
    ℶ_ (o + 1) ^ κ = ℶ_ (o + 1) := by
  rw [Cardinal.beth_add_one, ← Cardinal.power_mul,
    Cardinal.mul_eq_left (Cardinal.aleph0_le_beth o) hκ h0]

/-- For every infinite cardinal `κ` there are parameters for Rudin's κ-Dowker space. -/
theorem Params.nonempty (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) : Nonempty (Params κ) := by
  let o : Idx κ → Ordinal.{0} := fun α ↦ κ.ord + (α.toOrd : Ordinal) + 1
  have hν (α : Idx κ) : κ ≤ ℶ_ (κ.ord + (α.toOrd : Ordinal)) :=
    (Cardinal.le_beth_ord κ).trans
      (Cardinal.beth_strictMono.monotone le_self_add)
  have h0 : κ ≠ 0 := (Cardinal.aleph0_pos.trans_le hκ).ne'
  refine ⟨{
    lam := fun α ↦ Order.succ (ℶ_ (o α))
    aleph0_le := hκ
    lam_strictMono := ?_
    lam_isRegular := fun α ↦ Cardinal.isRegular_succ (Cardinal.aleph0_le_beth _)
    lt_lam := fun α ↦ ?_
    lam_power := fun α ↦ ?_ }⟩
  · intro α β hαβ
    refine Order.succ_lt_succ (Cardinal.beth_strictMono ?_)
    have : (α.toOrd : Ordinal) < (β.toOrd : Ordinal) :=
      Ordinal.ToType.mk.symm.strictMono hαβ
    simpa only [o, Order.succ_eq_add_one] using
      Order.succ_lt_succ ((add_lt_add_iff_left κ.ord).2 this)
  · refine Order.lt_succ_iff.2 ((hν α).trans (Cardinal.beth_strictMono.monotone ?_))
    exact (lt_add_one _).le
  · refine power_eq_self_of_isRegular (Cardinal.isRegular_succ (Cardinal.aleph0_le_beth _))
      (Order.lt_succ_iff.2 ((hν α).trans (Cardinal.beth_strictMono.monotone
        (lt_add_one _).le))) h0 fun b ↦ ?_
    have hb := Order.lt_succ_iff.1 (mk_Iio_ord_toType_lt _ b)
    calc #(Iio b) ^ κ ≤ ℶ_ (o α) ^ κ := Cardinal.power_le_power_right hb
      _ = ℶ_ (o α) := beth_succ_power_eq (hν α) h0
      _ ≤ Order.succ (ℶ_ (o α)) := Order.le_succ _

namespace Params

variable {κ : Cardinal.{0}} (P : Params κ) (α : Idx κ)

/-! ## The index types of length `λ_α` -/

/-- `κ` has `κ` coordinates. -/
theorem mk_idx : #(Idx κ) = κ := Cardinal.mk_ord_toType κ

/-- Each `λ_α` is infinite. -/
theorem aleph0_le_lam : ℵ₀ ≤ P.lam α := (P.lam_isRegular α).aleph0_le

/-- The index type of the `α`th coordinate has cardinality `λ_α`. -/
theorem mk_index : #(P.Index α) = P.lam α := Cardinal.mk_ord_toType _

/-- A proper initial segment of the `α`th index type has fewer than `λ_α` elements. -/
theorem mk_Iio_index_lt (a : P.Index α) : #(Iio a) < P.lam α := mk_Iio_ord_toType_lt _ a

/-- The top ordinal `λ_α` has cofinality `λ_α`. -/
theorem cof_top : (P.top α).cof = P.lam α := (P.lam_isRegular α).cof_ord

/-- The top ordinal `λ_α` has cofinality above `κ`. -/
theorem lt_cof_top : κ < (P.top α).cof := by
  rw [cof_top]
  exact P.lt_lam α

/-- The top ordinal `λ_α` is a successor limit. -/
theorem isSuccLimit_top : Order.IsSuccLimit (P.top α) :=
  Cardinal.isSuccLimit_ord (P.aleph0_le_lam α)

/-- Fewer than `λ_α` elements of the `α`th index type are strictly bounded above. -/
theorem exists_index_above {ι : Type} (hι : #ι < P.lam α) (f : ι → P.Index α) :
    ∃ a, ∀ i, f i < a :=
  exists_toType_above_of_lt_cof (by rwa [(P.lam_isRegular α).cof_ord]) f

instance : NoMaxOrder (P.Index α) where
  exists_gt a := by
    obtain ⟨b, hb⟩ := P.exists_index_above α (ι := Unit)
      (by simpa using (P.lam_isRegular α).nat_lt 1) fun _ ↦ a
    exact ⟨b, hb ()⟩

instance : Nonempty (P.Index α) :=
  Ordinal.nonempty_toType_iff.2 (Cardinal.ord_eq_zero.not.2 (P.lam_isRegular α).pos.ne')

/-- There are at most `λ_α` many `κ`-tuples in the `α`th index type. -/
theorem mk_tuple_le : #(Idx κ → P.Index α) ≤ P.lam α := by
  rw [← Cardinal.power_def, mk_index, mk_idx, P.lam_power α]

/-- A nonempty type of size at most `λ_α` can be enumerated along the `α`th index type so that
each value occurs arbitrarily late. -/
theorem exists_recurrent_map (R : Type) [Nonempty R] (hR : #R ≤ P.lam α) :
    ∃ r : P.Index α → R, ∀ a : P.Index α, ∀ b : R, ∃ c, a < c ∧ r c = b := by
  classical
  have hcard : #(P.Index α × R) = #(P.Index α) := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_index]
    exact Cardinal.mul_eq_left (P.aleph0_le_lam α) hR (Cardinal.mk_ne_zero R)
  let e : P.Index α × R ≃ P.Index α := Classical.choice (Cardinal.eq.1 hcard)
  refine ⟨fun c ↦ (e.symm c).2, ?_⟩
  intro a b
  by_contra! h
  obtain ⟨d, hd⟩ := exists_gt a
  have hlt (i : P.Index α) : e (i, b) < d := by
    by_contra hle
    exact h (e (i, b)) (hd.trans_le (not_lt.1 hle)) (by simp)
  let g : P.Index α → Iio d := fun i ↦ ⟨e (i, b), hlt i⟩
  have hg : Function.Injective g := by
    intro i j hij
    exact (Prod.mk.inj (e.injective (congrArg Subtype.val hij))).1
  have hc := Cardinal.mk_le_of_injective hg
  rw [mk_index] at hc
  exact (P.mk_Iio_index_lt α d).not_ge hc

/-- A limit ordinal of cofinality at most `λ_α` has a cofinal subset indexed by the `α`th
index type. -/
theorem exists_cofinal_map {a : Ordinal.{0}} (hlim : Order.IsSuccLimit a)
    (ha : a.cof ≤ P.lam α) :
    ∃ s : P.Index α → Ordinal.{0}, (∀ i, s i < a) ∧ ∀ b < a, ∃ i, b < s i := by
  classical
  obtain ⟨S, hS, hSc⟩ := Order.exists_cof_eq a.ToType
  rw [Ordinal.cof_toType] at hSc
  have ha0 : 0 < a := hlim.bot_lt
  obtain ⟨y₀, hy₀, -⟩ := hS (Ordinal.ToType.mk ⟨0, ha0⟩)
  have hne : Nonempty S := ⟨⟨y₀, hy₀⟩⟩
  have hemb : Nonempty (S ↪ P.Index α) := by
    rw [← Cardinal.le_def, hSc, mk_index]
    exact ha
  let j : S ↪ P.Index α := Classical.choice hemb
  let g : P.Index α → S := Function.invFun j
  have hg : Function.Surjective g := Function.invFun_surjective j.injective
  refine ⟨fun i ↦ ((g i).val.toOrd : Ordinal), fun i ↦ (g i).val.toOrd.property, ?_⟩
  intro b hb
  obtain ⟨y, hy, hby⟩ := hS (Ordinal.ToType.mk ⟨b + 1, hlim.add_one_lt hb⟩)
  obtain ⟨i, hi⟩ := hg ⟨y, hy⟩
  refine ⟨i, ?_⟩
  have hle : (⟨b + 1, hlim.add_one_lt hb⟩ : Iio a) ≤ y.toOrd := by
    simpa only [Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] using
      (Ordinal.ToType.mk (o := a)).symm.monotone hby
  change b < ((g i).val.toOrd : Ordinal)
  rw [hi]
  exact (lt_add_one b).trans_le hle

end Params

/-! ## The stage index type of length `κ⁺` -/

/-- The stage index type has cardinality `κ⁺`. -/
theorem mk_stage (κ : Cardinal.{0}) : #(Stage κ) = Order.succ κ := Cardinal.mk_ord_toType _

/-- A proper initial segment of the stage index type has at most `κ` elements. -/
theorem mk_Iio_stage_le {κ : Cardinal.{0}} (a : Stage κ) : #(Iio a) ≤ κ :=
  Order.lt_succ_iff.1 (mk_Iio_ord_toType_lt _ a)

/-- At most `κ` stages are strictly bounded above by a stage. -/
theorem exists_stage_above {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {ι : Type} (hι : #ι ≤ κ)
    (f : ι → Stage κ) : ∃ a, ∀ i, f i < a :=
  exists_toType_above_of_lt_cof
    (by rw [(Cardinal.isRegular_succ hκ).cof_ord]; exact Order.lt_succ_of_le hι) f

instance (κ : Cardinal.{0}) : Nonempty (Stage κ) :=
  Ordinal.nonempty_toType_iff.2 (Cardinal.ord_eq_zero.not.2 (Order.bot_lt_succ κ).ne')

/-- The stage index type has no maximal element. -/
theorem noMaxOrder_stage {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : NoMaxOrder (Stage κ) where
  exists_gt a := by
    obtain ⟨b, hb⟩ := exists_stage_above hκ (ι := Unit)
      (by simpa using Cardinal.one_lt_aleph0.le.trans hκ) fun _ ↦ a
    exact ⟨b, hb ()⟩

end TopologyByExample.KappaDowker

end
end
end _Consolidated_002
