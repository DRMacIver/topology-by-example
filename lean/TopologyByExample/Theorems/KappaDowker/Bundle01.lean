/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Logic.Small.Defs
public import Mathlib.Logic.Small.Set
public import Mathlib.Order.Monotone.Defs
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.FixedPoint
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Basic
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.KappaDowker.Bundle01`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.KappaDowker.Defs
section _Consolidated_001

/-!
# κ-Dowker families

A family `D` of subsets of a topological space indexed by a preorder `ι` is a *κ-Dowker family*
(for `ι` of order type `κ`) if it is decreasing, consists of closed sets, has empty intersection,
and cannot be expanded to open sets with empty intersection: whenever `D i ⊆ U i` with every
`U i` open, the sets `U i` have a common point. A normal space carrying such a family indexed by
the initial ordinal of `κ` is a *κ-Dowker space*; for `κ = ℵ₀` these are exactly the Dowker
spaces (normal spaces that are not countably paracompact).

## Main definitions

* `TopologyByExample.KappaDowker.IsKappaDowkerFamily`: the defining property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.KappaDowker

/-- A decreasing family of closed sets with empty intersection whose every open expansion has
nonempty intersection. -/
def IsKappaDowkerFamily {ι Y : Type*} [Preorder ι] [TopologicalSpace Y] (D : ι → Set Y) :
    Prop :=
  Antitone D ∧ (∀ i, IsClosed (D i)) ∧ ⋂ i, D i = ∅ ∧
    ∀ U : ι → Set Y, (∀ i, IsOpen (U i)) → (∀ i, D i ⊆ U i) → (⋂ i, U i).Nonempty

end TopologyByExample.KappaDowker

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.KappaDowker.Params
section _Consolidated_002

/-!
# Cardinal parameters for Rudin's κ-Dowker spaces

Rudin's construction of a κ-Dowker space uses a strictly increasing family `(λ_α)_{α < κ}` of
regular cardinals above `κ` with `λ_α ^ κ = λ_α`. This file packages these requirements as the
structure `Params κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.KappaDowker

/-- The coordinate index type of the construction: the initial ordinal of `κ`, as a type. -/
abbrev Idx (κ : Cardinal.{0}) : Type := κ.ord.ToType

/-- Cardinal data for Rudin's κ-Dowker space: an infinite cardinal `κ` and a strictly increasing
family of regular cardinals `λ_α > κ`, indexed by `α < κ`, with `λ_α ^ κ = λ_α`. -/
structure Params (κ : Cardinal.{0}) where
  /-- The cardinal `λ_α`. -/
  lam : Idx κ → Cardinal.{0}
  /-- `κ` is infinite. -/
  aleph0_le : ℵ₀ ≤ κ
  /-- The cardinals increase strictly. -/
  lam_strictMono : StrictMono lam
  /-- Each `λ_α` is regular. -/
  lam_isRegular : ∀ α, (lam α).IsRegular
  /-- Each `λ_α` is above `κ`. -/
  lt_lam : ∀ α, κ < lam α
  /-- `λ_α ^ κ = λ_α`. -/
  lam_power : ∀ α, lam α ^ κ = lam α

/-- The stage index type of length `κ⁺` used for transfinite refinements. -/
abbrev Stage (κ : Cardinal.{0}) : Type := (Order.succ κ).ord.ToType

namespace Params

variable {κ : Cardinal.{0}} (P : Params κ)

/-- The regular index type of length `λ_α` used for chains. -/
abbrev Index (α : Idx κ) : Type := (P.lam α).ord.ToType

/-- The top value `λ_α` of the `α`th coordinate, as an ordinal. -/
noncomputable def top (α : Idx κ) : Ordinal.{0} := (P.lam α).ord

end Params

end TopologyByExample.KappaDowker

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.KappaDowker.Basic
section _Consolidated_003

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

end _Consolidated_003

-- Source: TopologyByExample.Theorems.KappaDowker.Cardinals
section _Consolidated_004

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

end _Consolidated_004

-- Source: TopologyByExample.Theorems.KappaDowker.Limit
section _Consolidated_005

/-!
# Chains of length `λ_α` and their limits in Rudin's κ-Dowker space

Rudin's proofs of the main lemmas about the κ-Dowker space `Space P` share one pattern. The
coordinates are split into a set `N` of "low" coordinates and its complement. If a property can
always be realised above any point strictly below a bound `t`, a transfinite recursion of length
`λ_α` produces a chain of witnesses that increases strictly on the coordinates outside `N`, while
on `N` the witnesses lie above a prescribed cofinal sequence of bounds. The chain then has a limit
point: it equals `t` on `N` and the supremum of the chain elsewhere, and every neighbourhood of it
contains an entire stage of the chain.

The cofinal bounds on `N` are organised by a recurrent enumeration of the `κ`-tuples of indices
below `λ_α` (there are only `λ_α` of them, as `λ_α ^ κ = λ_α`): each tuple recurs arbitrarily late,
so whichever tuple of bounds a neighbourhood demands is eventually met.

## Main results

* `TopologyByExample.KappaDowker.exists_chain`: the transfinite recursion of length `λ_α`.
* `TopologyByExample.KappaDowker.exists_mixed_limit`: the limit point of such a chain.
* `TopologyByExample.KappaDowker.exists_recurrent_tuple`: a recurrent enumeration of the
  `κ`-tuples of indices.
* `TopologyByExample.KappaDowker.exists_cofinal_family`: cofinal coordinate maps for the low
  coordinates.

This file follows the plan of, and generalises, the strict tail chains and their limits in
`TopologyByExample.Spaces.RudinPart01` and `TopologyByExample.Spaces.RudinPart02`,
which formalize Rudin's original Dowker space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.KappaDowker

variable {κ : Cardinal.{0}} {P : Params κ}

/-- **Chain lemma.** If witnesses of a property `Good` of `J`-indexed families of points exist
strictly above every point strictly below `t`, with coordinates outside `N` staying below `t`, then
there is a chain of such families of length `λ_α` lying above the prescribed bounds `g0` on `N`
and increasing strictly outside `N`. -/
theorem exists_chain (α : Idx κ) {N : Set (Idx κ)} {t : Idx κ → Ordinal.{0}} {J : Type}
    (hJ : #J ≤ κ) (Good : (J → Space P) → Prop) (g0 : P.Index α → Idx κ → Ordinal.{0})
    (hg0 : ∀ δ, ∀ β ∈ N, g0 δ β < t β) (hM : ∀ β ∉ N, P.lam α < (t β).cof)
    (hext : ∀ f : Idx κ → Ordinal.{0}, (∀ β, f β < t β) → ∃ p : J → Space P, Good p ∧
      (∀ j β, f β < (p j).coord β) ∧ ∀ j, ∀ β ∉ N, (p j).coord β < t β) :
    ∃ q : P.Index α → J → Space P, (∀ δ, Good (q δ)) ∧
      (∀ δ j, ∀ β ∈ N, g0 δ β < (q δ j).coord β) ∧
      (∀ δ δ', δ < δ' → ∀ j j', ∀ β ∉ N, (q δ j).coord β < (q δ' j').coord β) ∧
      ∀ δ j, ∀ β ∉ N, (q δ j).coord β < t β := by
  classical
  let T := {p : J → Space P // Good p ∧ ∀ j, ∀ β ∉ N, (p j).coord β < t β}
  have hsize (δ : P.Index α) : #(Iio δ × J) < P.lam α := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    exact Cardinal.mul_lt_of_lt (P.aleph0_le_lam α) (P.mk_Iio_index_lt α δ)
      (hJ.trans_lt (P.lt_lam α))
  have stage (δ : P.Index α) (prev : ∀ γ, γ < δ → T) : ∃ p : T,
      (∀ j, ∀ β ∈ N, g0 δ β < (p.val j).coord β) ∧
      ∀ γ (hγ : γ < δ) j j', ∀ β ∉ N, ((prev γ hγ).val j).coord β < (p.val j').coord β := by
    let f : Idx κ → Ordinal.{0} := fun β ↦ if β ∈ N then g0 δ β else
      ⨆ z : Iio δ × J, ((prev z.1.val z.1.property).val z.2).coord β
    have hf (β : Idx κ) : f β < t β := by
      by_cases hβ : β ∈ N
      · simpa only [f, hβ, ↓reduceIte] using hg0 δ β hβ
      · simp only [f, hβ, ↓reduceIte]
        exact Ordinal.iSup_lt_of_lt_cof ((hsize δ).trans (hM β hβ))
          fun z ↦ (prev z.1.val z.1.property).property.2 z.2 β hβ
    obtain ⟨p, hgood, hlow, hpM⟩ := hext f hf
    refine ⟨⟨p, hgood, hpM⟩, fun j β hβ ↦ ?_, fun γ hγ j j' β hβ ↦ ?_⟩
    · simpa only [f, hβ, ↓reduceIte] using hlow j β
    · have h := hlow j' β
      simp only [f, hβ, ↓reduceIte] at h
      exact (Ordinal.le_iSup (fun z : Iio δ × J ↦ ((prev z.1.val z.1.property).val z.2).coord β)
        (⟨γ, hγ⟩, j)).trans_lt h
  let q : P.Index α → T := wellFounded_lt.fix fun δ prev ↦ (stage δ prev).choose
  have hq (δ : P.Index α) :
      (∀ j, ∀ β ∈ N, g0 δ β < ((q δ).val j).coord β) ∧
      ∀ γ, γ < δ → ∀ j j', ∀ β ∉ N, ((q γ).val j).coord β < ((q δ).val j').coord β := by
    have he : q δ = (stage δ (fun γ _ ↦ q γ)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage δ (fun γ _ ↦ q γ)).choose_spec
  exact ⟨fun δ ↦ (q δ).val, fun δ ↦ (q δ).property.1, fun δ ↦ (hq δ).1,
    fun δ δ' h ↦ (hq δ').2 δ h, fun δ ↦ (q δ).property.2⟩

/-- **Mixed limit.** A chain of length `λ_α` that increases strictly outside `N`, lies below `t`
on `N`, and lies above the recurrently enumerated cofinal bounds `s β (r δ β)` on `N`, has a limit
point: it equals `t` on `N`, lies above the whole chain outside `N`, and each of its
neighbourhoods contains a whole stage of the chain. -/
theorem exists_mixed_limit {α : Idx κ} {N : Set (Idx κ)} {t : Idx κ → Ordinal.{0}} {J : Type}
    [Nonempty J] (r : P.Index α → Idx κ → P.Index α) (hr : ∀ a b, ∃ c, a < c ∧ r c = b)
    (s : Idx κ → P.Index α → Ordinal.{0}) (hs : ∀ β ∈ N, ∀ b < t β, ∃ i, b < s β i)
    (hN : ∀ β ∈ N, κ < (t β).cof ∧ (t β).cof ≤ P.lam α ∧ t β ≤ P.top β)
    (q : P.Index α → J → Space P) (hqN : ∀ δ j, ∀ β ∈ N, (q δ j).coord β ≤ t β)
    (hqs : ∀ δ j, ∀ β ∈ N, s β (r δ β) < (q δ j).coord β)
    (hstrict : ∀ δ δ', δ < δ' → ∀ j j', ∀ β ∉ N, (q δ j).coord β < (q δ' j').coord β) :
    ∃ x : Space P, (∀ β ∈ N, x.coord β = t β) ∧
      (∀ β ∉ N, ∀ δ j, (q δ j).coord β ≤ x.coord β) ∧
      ∀ U : Set (Space P), IsOpen U → x ∈ U → ∃ δ, ∀ j, q δ j ∈ U := by
  classical
  let j0 : J := Classical.arbitrary J
  let sup : Idx κ → Ordinal.{0} := fun β ↦ ⨆ δ, (q δ j0).coord β
  have hsupcof (β : Idx κ) (hβ : β ∉ N) : (sup β).cof = P.lam α := by
    rw [Ordinal.cof_iSup (fun δ δ' h ↦ hstrict δ δ' h j0 j0 β hβ), Ordinal.cof_toType,
      (P.lam_isRegular α).cof_ord]
  let c : Idx κ → Ordinal.{0} := fun β ↦ if β ∈ N then t β else sup β
  have hcN (β : Idx κ) (hβ : β ∈ N) : c β = t β := by simp only [c, hβ, ↓reduceIte]
  have hcM (β : Idx κ) (hβ : β ∉ N) : c β = sup β := by simp only [c, hβ, ↓reduceIte]
  have hle (β : Idx κ) : c β ≤ P.top β := by
    by_cases hβ : β ∈ N
    · rw [hcN β hβ]
      exact (hN β hβ).2.2
    · rw [hcM β hβ]
      exact Ordinal.iSup_le fun δ ↦ (q δ j0).le_top β
  have hcof (β : Idx κ) : κ < (c β).cof ∧ (c β).cof ≤ P.lam α := by
    by_cases hβ : β ∈ N
    · rw [hcN β hβ]
      exact ⟨(hN β hβ).1, (hN β hβ).2.1⟩
    · rw [hcM β hβ, hsupcof β hβ]
      exact ⟨P.lt_lam α, le_rfl⟩
  let x : Space P := ⟨c, hle, fun β ↦ (hcof β).1, ⟨α, fun β ↦ (hcof β).2⟩⟩
  have hqx (δ : P.Index α) (j : J) (β : Idx κ) (hβ : β ∉ N) : (q δ j).coord β ≤ x.coord β := by
    change _ ≤ c β
    rw [hcM β hβ]
    obtain ⟨δ', hδ'⟩ := exists_gt δ
    exact (hstrict δ δ' hδ' j j0 β hβ).le.trans
      (Ordinal.le_iSup (fun δ ↦ (q δ j0).coord β) δ')
  refine ⟨x, hcN, fun β hβ δ j ↦ hqx δ j β hβ, ?_⟩
  intro U hU hxU
  obtain ⟨l, hl, hlU⟩ := Space.exists_box_self_subset hU hxU
  have tuple_exists (β : Idx κ) : ∃ i : P.Index α, β ∈ N → l β < s β i := by
    by_cases hβ : β ∈ N
    · obtain ⟨i, hi⟩ := hs β hβ (l β) (by simpa only [x, hcN β hβ] using hl β)
      exact ⟨i, fun _ ↦ hi⟩
    · exact ⟨Classical.arbitrary _, fun h ↦ (hβ h).elim⟩
  choose R hR using tuple_exists
  have stage_exists (β : Idx κ) : ∃ δ : P.Index α, β ∉ N → l β < (q δ j0).coord β := by
    by_cases hβ : β ∈ N
    · exact ⟨Classical.arbitrary _, fun h ↦ (h hβ).elim⟩
    · have h : l β < sup β := by simpa only [x, hcM β hβ] using hl β
      obtain ⟨δ, hδ⟩ := Ordinal.lt_iSup_iff.1 h
      exact ⟨δ, fun _ ↦ hδ⟩
  choose a ha using stage_exists
  obtain ⟨b, hb⟩ := P.exists_index_above α (by rw [Params.mk_idx]; exact P.lt_lam α) a
  obtain ⟨d, hbd, hrd⟩ := hr b R
  refine ⟨d, fun j ↦ hlU fun β ↦ ⟨?_, ?_⟩⟩
  · by_cases hβ : β ∈ N
    · have h := hqs d j β hβ
      rw [hrd] at h
      exact (hR β hβ).trans h
    · exact (ha β hβ).trans (hstrict (a β) d ((hb β).trans hbd) j0 j β hβ)
  · by_cases hβ : β ∈ N
    · change _ ≤ c β
      rw [hcN β hβ]
      exact hqN d j β hβ
    · exact hqx d j β hβ

/-- The `κ`-tuples of indices below `λ_α` admit a recurrent enumeration of length `λ_α`. -/
theorem exists_recurrent_tuple (P : Params κ) (α : Idx κ) :
    ∃ r : P.Index α → Idx κ → P.Index α, ∀ a b, ∃ c, a < c ∧ r c = b :=
  P.exists_recurrent_map α _ (P.mk_tuple_le α)

/-- Each coordinate whose bound `t β` has cofinality in `(κ, λ_α]` carries a cofinal map
from the index type of length `λ_α`. -/
theorem exists_cofinal_family (P : Params κ) (α : Idx κ) {N : Set (Idx κ)}
    {t : Idx κ → Ordinal.{0}} (hN : ∀ β ∈ N, κ < (t β).cof ∧ (t β).cof ≤ P.lam α) :
    ∃ s : Idx κ → P.Index α → Ordinal.{0}, ∀ β ∈ N,
      (∀ i, s β i < t β) ∧ ∀ b < t β, ∃ i, b < s β i := by
  classical
  have h (β : Idx κ) : ∃ s : P.Index α → Ordinal.{0}, β ∈ N →
      (∀ i, s i < t β) ∧ ∀ b < t β, ∃ i, b < s i := by
    by_cases hβ : β ∈ N
    · have hlim : Order.IsSuccLimit (t β) := Ordinal.one_lt_cof_iff.1
        ((Cardinal.one_lt_aleph0.trans_le P.aleph0_le).trans (hN β hβ).1)
      obtain ⟨s, hs⟩ := P.exists_cofinal_map α hlim (hN β hβ).2
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨fun _ ↦ 0, fun h ↦ (hβ h).elim⟩
  choose s hs using h
  exact ⟨s, hs⟩

end TopologyByExample.KappaDowker

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.KappaDowker.Closed
section _Consolidated_006

/-!
# The κ-Dowker family of Rudin's κ-Dowker space

For `α < κ` let `D α` be the set of points of `Space P` whose coordinates `β ≤ α` all take their
largest possible value `λ_β`. These sets decrease, are closed, and have empty intersection: a
point in all of them would have every coordinate of cofinality `λ_β`, which no single `λ_γ`
bounds. The heart of the matter is that open sets `U α ⊇ D α` always have a common point.

The first step (Rudin's Lemma 2) shows that an open set containing `D α` contains a whole cone
`{x | g < x}` of points whose coordinates lie strictly below the top. Otherwise a chain of length
`λ_α` of points outside the open set, with coordinates `β ≤ α` climbing cofinally towards `λ_β`,
would have a limit point in `D α`, all of whose neighbourhoods meet the chain. The second step
(Rudin's Lemma 3) takes a point above the `κ` many cones.

When `λ_β = κ⁺` no ordinal below `λ_β` has cofinality above `κ`, so every point has `β`th
coordinate `λ_β`; the cone condition is therefore only imposed on the coordinates with
`κ⁺ < λ_β` (at most one coordinate is excluded).

## Main results

* `TopologyByExample.KappaDowker.D`: the sets `D α`.
* `TopologyByExample.KappaDowker.exists_cone_subset`: an open set containing `D α` contains a
  cone.
* `TopologyByExample.KappaDowker.isKappaDowkerFamily_D`: the sets `D α` form a κ-Dowker family.

The sets `D α` and the statement of Lemma 3 generalise the decreasing closed sets of
`TopologyByExample.Spaces.RudinPart01` and `TopologyByExample.Spaces.RudinPart02`; the proof of
Lemma 2 follows Rudin's 1978 paper rather than the finite descent used there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.KappaDowker

variable {κ : Cardinal.{0}}

/-- The points whose coordinates `β ≤ α` all take the top value `λ_β`. -/
def D (P : Params κ) (α : Idx κ) : Set (Space P) := {x | ∀ β ≤ α, x.coord β = P.top β}

variable (P : Params κ)

/-- The sets `D α` decrease. -/
theorem antitone_D : Antitone (D P) :=
  fun _ _ hαα' _ hx β hβ ↦ hx β (hβ.trans hαα')

/-- Each set `D α` is closed. -/
theorem isClosed_D (α : Idx κ) : IsClosed (D P α) := by
  rw [← isOpen_compl_iff]
  apply Space.isOpen_of_forall_box
  intro x hx
  change ¬ ∀ β ≤ α, x.coord β = P.top β at hx
  push Not at hx
  obtain ⟨β, hβ, hne⟩ := hx
  refine ⟨0, x.coord_pos, fun y hy hyD ↦ hne ?_⟩
  exact le_antisymm (x.le_top β) ((hyD β hβ).symm.le.trans (hy β).2)

/-- The sets `D α` have empty intersection. -/
theorem iInter_D : ⋂ α, D P α = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
  have htop (β : Idx κ) : x.coord β = P.top β := mem_iInter.1 hx β β le_rfl
  obtain ⟨γ, hγ⟩ := x.bounded
  have := Cardinal.noMaxOrder P.aleph0_le
  obtain ⟨β, hβ⟩ := exists_gt γ
  have h := hγ β
  rw [htop β, P.cof_top β] at h
  exact (P.lam_strictMono hβ).not_ge h

/-- Above the coordinates `β ≤ α`, the cardinal `λ_β` exceeds `κ⁺`. -/
theorem succ_lt_lam_of_lt {α β : Idx κ} (h : α < β) : Order.succ κ < P.lam β :=
  (Order.succ_le_of_lt (P.lt_lam α)).trans_lt (P.lam_strictMono h)

/-- **Rudin's Lemma 2.** An open set containing `D α` contains a cone of points: every point lying
above some `g < λ` and strictly below the top in each coordinate with `κ⁺ < λ_β` belongs to it. -/
theorem exists_cone_subset (α : Idx κ) {U : Set (Space P)} (hU : IsOpen U) (hD : D P α ⊆ U) :
    ∃ g : Idx κ → Ordinal.{0}, (∀ β, g β < P.top β) ∧
      ∀ x : Space P, (∀ β, Order.succ κ < P.lam β → x.coord β < P.top β) →
        (∀ β, g β < x.coord β) → x ∈ U := by
  classical
  by_contra! h
  have hN : ∀ β ∈ Iic α, κ < (P.top β).cof ∧ (P.top β).cof ≤ P.lam α ∧ P.top β ≤ P.top β :=
    fun β hβ ↦ ⟨P.lt_cof_top β, (P.cof_top β).le.trans (P.lam_strictMono.monotone hβ),
      le_rfl⟩
  obtain ⟨r, hr⟩ := exists_recurrent_tuple P α
  obtain ⟨s, hs⟩ := exists_cofinal_family P α fun β hβ ↦ ⟨(hN β hβ).1, (hN β hβ).2.1⟩
  have hM : ∀ β ∉ Iic α, P.lam α < (P.top β).cof := fun β hβ ↦ by
    rw [P.cof_top β]
    exact P.lam_strictMono (lt_of_not_ge hβ)
  have hJ : #Unit ≤ κ := by
    rw [Cardinal.mk_fintype, Fintype.card_unit, Nat.cast_one]
    exact Cardinal.one_le_aleph0.trans P.aleph0_le
  let Good : (Unit → Space P) → Prop := fun p ↦
    p () ∉ U ∧ ∀ β, Order.succ κ < P.lam β → (p ()).coord β < P.top β
  obtain ⟨q, hgood, hlow, hstrict, -⟩ := exists_chain α hJ Good (fun δ β ↦ s β (r δ β))
    (fun δ β hβ ↦ (hs β hβ).1 _) hM fun f hf ↦ by
      obtain ⟨x, hx1, hx2, hx3⟩ := h f hf
      exact ⟨fun _ ↦ x, ⟨hx3, hx1⟩, fun _ β ↦ hx2 β,
        fun _ β hβ ↦ hx1 β (succ_lt_lam_of_lt P (lt_of_not_ge hβ))⟩
  obtain ⟨x, hxN, -, hnhds⟩ := exists_mixed_limit r hr s (fun β hβ ↦ (hs β hβ).2) hN q
    (fun δ j β _ ↦ (q δ j).le_top β) hlow hstrict
  obtain ⟨δ, hδ⟩ := hnhds U hU (hD fun β hβ ↦ hxN β hβ)
  exact (hgood δ).1 (hδ ())

/-- **Rudin's Lemma 3.** The sets `D α` form a κ-Dowker family. -/
theorem isKappaDowkerFamily_D : IsKappaDowkerFamily (D P) := by
  classical
  refine ⟨antitone_D P, isClosed_D P, iInter_D P, fun U hU hDU ↦ ?_⟩
  choose g hg hgU using fun α ↦ exists_cone_subset P α (hU α) (hDU α)
  let m : Idx κ → Ordinal.{0} := fun β ↦ ⨆ α, g α β
  have hm (β : Idx κ) : m β < P.top β :=
    iSup_lt_of_mk_le Params.mk_idx.le (P.lt_cof_top β) fun α ↦ hg α β
  have hgm (α β : Idx κ) : g α β ≤ m β := Ordinal.le_iSup (fun α ↦ g α β) α
  have hsucc0 : (Order.succ κ).ord ≠ 0 :=
    Cardinal.ord_eq_zero.not.2 (Order.bot_lt_succ κ).ne'
  let c : Idx κ → Ordinal.{0} := fun β ↦
    if Order.succ κ < P.lam β then m β + (Order.succ κ).ord else P.top β
  have hc (β : Idx κ) : c β ≤ P.top β ∧ (Order.succ κ < P.lam β → c β < P.top β) ∧
      (c β).cof = Order.succ κ ∧ ∀ α, g α β < c β := by
    by_cases hβ : Order.succ κ < P.lam β
    · have hlt : c β < P.top β := by
        simp only [c, hβ, ↓reduceIte]
        refine Cardinal.lt_ord.2 ?_
        rw [Ordinal.card_add, Cardinal.card_ord]
        exact Cardinal.add_lt_of_lt (P.aleph0_le_lam β) (Cardinal.lt_ord.1 (hm β)) hβ
      refine ⟨hlt.le, fun _ ↦ hlt, ?_, fun α ↦ ?_⟩
      · simp only [c, hβ, ↓reduceIte]
        rw [Ordinal.cof_add _ hsucc0, (Cardinal.isRegular_succ P.aleph0_le).cof_ord]
      · simp only [c, hβ, ↓reduceIte]
        exact (hgm α β).trans_lt (lt_add_of_pos_right _ (pos_iff_ne_zero.2 hsucc0))
    · have heq : P.lam β = Order.succ κ :=
        le_antisymm (not_lt.1 hβ) (Order.succ_le_of_lt (P.lt_lam β))
      simp only [c, hβ, ↓reduceIte]
      exact ⟨le_rfl, fun h ↦ h.elim, (P.cof_top β).trans heq, fun α ↦ hg α β⟩
  have hne : Nonempty (Idx κ) := Ordinal.nonempty_toType_iff.2
    (Cardinal.ord_eq_zero.not.2 (Cardinal.aleph0_pos.trans_le P.aleph0_le).ne')
  let β₀ : Idx κ := Classical.arbitrary _
  let x : Space P := ⟨c, fun β ↦ (hc β).1, fun β ↦ by rw [(hc β).2.2.1]; exact Order.lt_succ κ,
    ⟨β₀, fun β ↦ by rw [(hc β).2.2.1]; exact Order.succ_le_of_lt (P.lt_lam β₀)⟩⟩
  exact ⟨x, mem_iInter.2 fun α ↦ hgU α x (fun β ↦ (hc β).2.1) fun β ↦ (hc β).2.2.2 α⟩

end TopologyByExample.KappaDowker

end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.KappaDowker.Cone
section _Consolidated_007

/-!
# Separation cones in Rudin's κ-Dowker space

Let `t` be a coordinate bound all of whose values have cofinality above `κ`, and let `H` be a
discrete family of subsets of `Space P`. Rudin's Lemma 5 provides `f < t` such that the points
`x` with `f < x ≤ t` meet at most one member of `H`. This is the key step of the proof that the
space is collectionwise normal.

The proof first fixes `α < κ` and considers only points all of whose coordinates have cofinality at
most `λ_α` (Rudin's Lemma 6). The low coordinates are those `β` where `t β` itself has cofinality
at most `λ_α`; on the others such points lie strictly below `t`. If no cone works, a chain of
length `λ_α` of pairs of points in different members of `H` has a limit point, every neighbourhood
of which contains a whole pair: this contradicts discreteness. Lemma 5 follows by taking the
coordinatewise supremum of the `κ` many cones obtained for the various `α`.

## Main results

* `TopologyByExample.KappaDowker.exists_discrete_family_cone_of_cof_le`: Rudin's Lemma 6.
* `TopologyByExample.KappaDowker.exists_discrete_family_cone`: Rudin's Lemma 5.

This file follows the plan of, and generalises, the pair-free cone lemmas of
`TopologyByExample.Spaces.RudinPart02`, which formalizes Rudin's original Dowker space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.KappaDowker

variable {κ : Cardinal.{0}} {P : Params κ}

/-- **Rudin's Lemma 6.** For fixed `α`, some `f < t` has the property that the points `x` with
`f < x ≤ t` all of whose coordinates have cofinality at most `λ_α` meet at most one member of a
discrete family. -/
theorem exists_discrete_family_cone_of_cof_le {ι : Type*} (H : ι → Set (Space P))
    (hH : IsDiscreteFamily H) (α : Idx κ) (t : Idx κ → Ordinal.{0})
    (ht : ∀ i, κ < (t i).cof) (htop : ∀ i, t i ≤ P.top i) :
    ∃ f : Idx κ → Ordinal.{0}, (∀ i, f i < t i) ∧
      ∀ j j', ∀ x ∈ H j, ∀ y ∈ H j',
        (∀ i, x.coord i ≤ t i) → (∀ i, y.coord i ≤ t i) →
        (∀ i, (x.coord i).cof ≤ P.lam α) → (∀ i, (y.coord i).cof ≤ P.lam α) →
        (∀ i, f i < x.coord i) → (∀ i, f i < y.coord i) → j = j' := by
  classical
  by_contra! h
  let N : Set (Idx κ) := {β | (t β).cof ≤ P.lam α}
  have hN : ∀ β ∈ N, κ < (t β).cof ∧ (t β).cof ≤ P.lam α ∧ t β ≤ P.top β :=
    fun β hβ ↦ ⟨ht β, hβ, htop β⟩
  have hM : ∀ β ∉ N, P.lam α < (t β).cof := fun β hβ ↦ lt_of_not_ge hβ
  have hlt (z : Space P) (hz : ∀ i, z.coord i ≤ t i) (hzc : ∀ i, (z.coord i).cof ≤ P.lam α)
      (β : Idx κ) (hβ : β ∉ N) : z.coord β < t β :=
    lt_of_le_of_ne (hz β) fun he ↦ hβ (show (t β).cof ≤ P.lam α by rw [← he]; exact hzc β)
  obtain ⟨r, hr⟩ := exists_recurrent_tuple P α
  obtain ⟨s, hs⟩ := exists_cofinal_family P α fun β hβ ↦ ⟨(hN β hβ).1, (hN β hβ).2.1⟩
  have hJ : #Bool ≤ κ := by
    rw [Cardinal.mk_fintype, Fintype.card_bool]
    exact (Cardinal.natCast_lt_aleph0 (n := 2)).le.trans P.aleph0_le
  let Good : (Bool → Space P) → Prop := fun p ↦
    (∃ j j', p false ∈ H j ∧ p true ∈ H j' ∧ j ≠ j') ∧
      ∀ c i, (p c).coord i ≤ t i ∧ ((p c).coord i).cof ≤ P.lam α
  obtain ⟨q, hgood, hlow, hstrict, -⟩ := exists_chain α hJ Good (fun δ β ↦ s β (r δ β))
    (fun δ β hβ ↦ (hs β hβ).1 _) hM fun f hf ↦ by
      obtain ⟨j, j', x, hx, y, hy, hxt, hyt, hxc, hyc, hfx, hfy, hne⟩ := h f hf
      refine ⟨fun c ↦ cond c y x, ⟨⟨j, j', hx, hy, hne⟩, fun c i ↦ ?_⟩, fun c β ↦ ?_,
        fun c β hβ ↦ ?_⟩
      · cases c
        · exact ⟨hxt i, hxc i⟩
        · exact ⟨hyt i, hyc i⟩
      · cases c
        · exact hfx β
        · exact hfy β
      · cases c
        · exact hlt x hxt hxc β hβ
        · exact hlt y hyt hyc β hβ
  obtain ⟨x, -, -, hnhds⟩ := exists_mixed_limit r hr s (fun β hβ ↦ (hs β hβ).2) hN q
    (fun δ c β _ ↦ ((hgood δ).2 c β).1) hlow hstrict
  obtain ⟨U, hU, hxU, hUi⟩ := hH x
  obtain ⟨δ, hδ⟩ := hnhds U hU hxU
  obtain ⟨⟨j, j', h1, h2, hne⟩, -⟩ := hgood δ
  exact hne (hUi j j' ⟨_, hδ false, h1⟩ ⟨_, hδ true, h2⟩)

/-- **Rudin's Lemma 5.** Below a bound `t` all of whose values have cofinality above `κ`, some
`f < t` has the property that the points `x` with `f < x ≤ t` meet at most one member of a
discrete family. -/
theorem exists_discrete_family_cone {ι : Type*} (H : ι → Set (Space P))
    (hH : IsDiscreteFamily H) (t : Idx κ → Ordinal.{0})
    (ht : ∀ i, κ < (t i).cof) (htop : ∀ i, t i ≤ P.top i) :
    ∃ f : Idx κ → Ordinal.{0}, (∀ i, f i < t i) ∧
      ∀ j j', ∀ x ∈ H j, ∀ y ∈ H j',
        (∀ i, x.coord i ≤ t i) → (∀ i, y.coord i ≤ t i) →
        (∀ i, f i < x.coord i) → (∀ i, f i < y.coord i) → j = j' := by
  classical
  choose f hf hfree using fun α ↦ exists_discrete_family_cone_of_cof_le H hH α t ht htop
  refine ⟨fun i ↦ ⨆ α, f α i, fun i ↦ iSup_lt_of_mk_le Params.mk_idx.le (ht i) fun α ↦ hf α i,
    ?_⟩
  intro j j' x hx y hy hxt hyt hfx hfy
  obtain ⟨γ₁, h₁⟩ := x.bounded
  obtain ⟨γ₂, h₂⟩ := y.bounded
  have hle (α i : Idx κ) : f α i ≤ ⨆ α, f α i := Ordinal.le_iSup (fun α ↦ f α i) α
  exact hfree (max γ₁ γ₂) j j' x hx y hy hxt hyt
    (fun i ↦ (h₁ i).trans (P.lam_strictMono.monotone (le_max_left _ _)))
    (fun i ↦ (h₂ i).trans (P.lam_strictMono.monotone (le_max_right _ _)))
    (fun i ↦ (hle _ i).trans_lt (hfx i)) fun i ↦ (hle _ i).trans_lt (hfy i)

end TopologyByExample.KappaDowker

end
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.KappaDowker.Normal
section _Consolidated_008

/-!
# Rudin's κ-Dowker space is collectionwise normal

Let `H` be a discrete family of subsets of Rudin's κ-Dowker space. We build, by transfinite
recursion along `κ⁺`, a sequence of open partitions of a neighbourhood of `⋃ i, H i`. At each
stage, each cell `U` is refined into disjoint open pieces, and every piece that still meets two
members of `H` has a strictly smaller coordinatewise supremum than `U` in some coordinate. If
some coordinate supremum `a` of `U` has cofinality at most `κ`, the pieces are strips cut out by
a cofinal family of size at most `κ` below `a`; otherwise the cone lemma supplies a bound `f`
below the suprema and the pieces are the cells of equal coordinate pattern relative to `f`.
At limit stages one intersects the earlier partitions, which stays open since intersections of
at most `κ` open sets are open. Since ordinals are well-founded and there are only `κ`
coordinates, every point eventually lies in a cell meeting a single member of `H`; the unions of
such cells are the required disjoint open expansions.

## Main results

* `TopologyByExample.KappaDowker.Space.collectionwise_normal`: every discrete family has
  pairwise disjoint open expansions.
* the space is normal (and hence, being Hausdorff, `T4`).

This file is adapted from the library's proof that Rudin's Dowker space is collectionwise
normal, in `TopologyByExample.Spaces.RudinPart02` (`upper`, `coordinatePattern`, `GoodCell`,
`CellRefinement`, `OpenPartition`, `commonPartition`, `refinePartition`, `partitionSequence`,
`goodNeighbourhood` and `collectionwise_normal` there), generalised from countable to `κ`-sized
intersections and from a recursion through `ω₁` to one through `κ⁺`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.KappaDowker

variable {κ : Cardinal.{0}} {P : Params κ}

namespace Space

/-! ## Coordinate suprema -/

/-- The set of `i`th coordinates of the points of a set is bounded above. -/
theorem bddAbove_coord_image (U : Set (Space P)) (i : Idx κ) :
    BddAbove ((fun x : Space P ↦ x.coord i) '' U) :=
  ⟨P.top i, by rintro _ ⟨x, -, rfl⟩; exact x.le_top i⟩

/-- The coordinatewise supremum of a set of points. -/
def upper (U : Set (Space P)) (i : Idx κ) : Ordinal.{0} :=
  sSup ((fun x : Space P ↦ x.coord i) '' U)

/-- Any coordinate bound for every point bounds the coordinate supremum. -/
theorem upper_le_of_forall {U : Set (Space P)} {i : Idx κ} {a : Ordinal.{0}}
    (h : ∀ x ∈ U, x.coord i ≤ a) : upper U i ≤ a :=
  csSup_le' (by rintro _ ⟨x, hx, rfl⟩; exact h x hx)

/-- The coordinate supremum stays below the top value. -/
theorem upper_le_top (U : Set (Space P)) (i : Idx κ) : upper U i ≤ P.top i :=
  upper_le_of_forall fun x _ ↦ x.le_top i

/-- Every point of a set lies below its coordinatewise supremum. -/
theorem coord_le_upper {U : Set (Space P)} {x : Space P} (hx : x ∈ U) (i : Idx κ) :
    x.coord i ≤ upper U i :=
  le_csSup (bddAbove_coord_image U i) ⟨x, hx, rfl⟩

/-- Coordinatewise suprema respect inclusion. -/
theorem upper_mono {U V : Set (Space P)} (hUV : U ⊆ V) (i : Idx κ) : upper U i ≤ upper V i :=
  upper_le_of_forall fun _ hx ↦ coord_le_upper (hUV hx) i

/-! ## Coordinate patterns -/

/-- The points with the same pattern of weak coordinate cuts at `f` as `x`. -/
def coordPattern (f : Idx κ → Ordinal.{0}) (x : Space P) : Set (Space P) :=
  {y | ∀ i, y.coord i ≤ f i ↔ x.coord i ≤ f i}

/-- Coordinate pattern cells are open. -/
theorem isOpen_coordPattern (f : Idx κ → Ordinal.{0}) (x : Space P) :
    IsOpen (coordPattern f x) := by
  classical
  have he : coordPattern f x = ⋂ i,
      if x.coord i ≤ f i then {y : Space P | y.coord i ≤ f i}
        else {y : Space P | y.coord i ≤ f i}ᶜ := by
    ext y
    simp only [coordPattern, mem_ofPred_eq, mem_iInter]
    apply forall_congr'
    intro i
    by_cases hi : x.coord i ≤ f i <;> simp [hi]
  rw [he]
  refine isOpen_iInter_of_mk_le (Cardinal.mk_ord_toType κ).le fun i ↦ ?_
  split_ifs
  · exact (isClopen_coord_le _ _).isOpen
  · exact (isClopen_coord_le _ _).isClosed.isOpen_compl

/-- Each point belongs to its own pattern cell. -/
theorem mem_coordPattern (f : Idx κ → Ordinal.{0}) (x : Space P) : x ∈ coordPattern f x :=
  fun _ ↦ Iff.rfl

/-- Coordinate pattern cells are equal or disjoint. -/
theorem coordPattern_eq_or_disjoint (f : Idx κ → Ordinal.{0}) (x y : Space P) :
    coordPattern f x = coordPattern f y ∨ Disjoint (coordPattern f x) (coordPattern f y) := by
  by_cases h : (coordPattern f x ∩ coordPattern f y).Nonempty
  · obtain ⟨z, hz, hz'⟩ := h
    left
    ext w
    constructor
    · intro hw i
      exact (hw i).trans ((hz i).symm.trans (hz' i))
    · intro hw i
      exact (hw i).trans ((hz' i).symm.trans (hz i))
  · right
    exact disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 h)

/-! ## Local disjoint refinements -/

section Refinement

variable {ι : Type*} (H : ι → Set (Space P))

/-- A set meets at most one member of the indexed family. -/
def GoodCell (U : Set (Space P)) : Prop :=
  ∀ i j, (U ∩ H i).Nonempty → (U ∩ H j).Nonempty → i = j

/-- A disjoint open refinement of an open cell, selected by its points in the union of the
family, such that each piece meeting two members has a smaller coordinate supremum. -/
structure CellRefinement (U : Set (Space P)) where
  /-- The open piece selected by a point that needs covering. -/
  cell : ↥(U ∩ ⋃ i, H i) → Set (Space P)
  /-- Each selected piece is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Each piece contains its selecting point. -/
  mem : ∀ x, x.val ∈ cell x
  /-- Each piece lies in the original cell. -/
  subset : ∀ x, cell x ⊆ U
  /-- Selected pieces are equal or disjoint. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)
  /-- A piece that meets two members has a strictly smaller coordinate supremum. -/
  progress : ∀ x, ¬GoodCell H (cell x) → ∃ i, upper (cell x) i < upper U i

/-- If every coordinate supremum of an open set has cofinality above `κ`, the coordinate
patterns relative to the cone of the discrete family give the required refinement. -/
theorem nonempty_cellRefinement_of_lt_cof {U : Set (Space P)} (hU : IsOpen U)
    (hH : IsDiscreteFamily H) (ht : ∀ i, κ < (upper U i).cof) :
    Nonempty (CellRefinement H U) := by
  classical
  obtain ⟨f, hft, hcone⟩ :=
    exists_discrete_family_cone H hH (upper U) ht (upper_le_top U)
  let V : ↥(U ∩ ⋃ i, H i) → Set (Space P) := fun x ↦ U ∩ coordPattern f x.val
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (isOpen_coordPattern f x.val)
    mem := fun x ↦ ⟨x.property.1, mem_coordPattern f x.val⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    rcases coordPattern_eq_or_disjoint f x.val y.val with he | hd
    · exact Or.inl (congrArg (U ∩ ·) he)
    · exact Or.inr (hd.mono inter_subset_right inter_subset_right)
  · intro x hbad
    have hsome : ∃ k, x.val.coord k ≤ f k := by
      by_contra! hnone
      apply hbad
      intro i j hi hj
      obtain ⟨y, hy, hyi⟩ := hi
      obtain ⟨z, hz, hzj⟩ := hj
      refine hcone i j y hyi z hzj (coord_le_upper hy.1) (coord_le_upper hz.1) ?_ ?_
      · intro k
        exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hy.2 k).1 h))
      · intro k
        exact lt_of_not_ge (fun h ↦ (hnone k).not_ge ((hz.2 k).1 h))
    obtain ⟨k, hk⟩ := hsome
    exact ⟨k, (upper_le_of_forall (fun y hy ↦ (hy.2 k).2 hk)).trans_lt (hft k)⟩

/-- If some coordinate supremum of an open set has cofinality at most `κ`, the strips cut out
by a cofinal family of at most `κ` values below it give the required refinement. -/
theorem nonempty_cellRefinement_of_cof_le {U : Set (Space P)} (hU : IsOpen U) (k : Idx κ)
    (hcof : (upper U k).cof ≤ κ) : Nonempty (CellRefinement H U) := by
  classical
  set a := upper U k
  obtain ⟨S, hS, hSc⟩ := Order.exists_cof_eq a.ToType
  rw [Ordinal.cof_toType] at hSc
  have hSκ : #S ≤ κ := hSc.le.trans hcof
  let b : S → Ordinal.{0} := fun η ↦ (η.val.toOrd : Ordinal)
  have hb (η : S) : b η < a := η.val.toOrd.property
  have hlt (x : U) : x.val.coord k < a := by
    refine lt_of_le_of_ne (coord_le_upper x.property k) fun hxeq ↦ ?_
    have hc := x.val.lt_cof k
    rw [hxeq] at hc
    exact hc.not_ge hcof
  have hcover (x : U) : {η : S | x.val.coord k ≤ b η}.Nonempty := by
    obtain ⟨y, hy, hxy⟩ := hS (Ordinal.ToType.mk ⟨x.val.coord k, hlt x⟩)
    refine ⟨⟨y, hy⟩, ?_⟩
    have hle : (⟨x.val.coord k, hlt x⟩ : Iio a) ≤ y.toOrd := by
      simpa only [Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] using
        (Ordinal.ToType.mk (o := a)).symm.monotone hxy
    exact hle
  let index (x : U) : S := wellFounded_lt.min _ (hcover x)
  let strip (η : S) : Set (Space P) :=
    {x | x.coord k ≤ b η} ∩ ⋂ η' : Iio η, {x | x.coord k ≤ b η'.val}ᶜ
  have hstripOpen (η : S) : IsOpen (strip η) :=
    (isClopen_coord_le k (b η)).isOpen.inter (isOpen_iInter_of_mk_le
      ((Cardinal.mk_set_le _).trans hSκ)
      (fun η' ↦ (isClopen_coord_le k (b η'.val)).isClosed.isOpen_compl))
  have hxstrip (x : U) : x.val ∈ strip (index x) := by
    refine ⟨wellFounded_lt.min_mem _ (hcover x), mem_iInter.2 fun η' h ↦ ?_⟩
    exact wellFounded_lt.not_lt_min {η : S | x.val.coord k ≤ b η} (x := η'.val) h η'.property
  have hdisj {η η' : S} (hne : η ≠ η') : Disjoint (strip η) (strip η') := by
    rw [disjoint_left]
    intro x hx hy
    rcases lt_or_gt_of_ne hne with h | h
    · exact (mem_iInter.1 hy.2 ⟨η, h⟩) hx.1
    · exact (mem_iInter.1 hx.2 ⟨η', h⟩) hy.1
  let V : ↥(U ∩ ⋃ i, H i) → Set (Space P) := fun x ↦ U ∩ strip (index ⟨x.val, x.property.1⟩)
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (hstripOpen _)
    mem := fun x ↦ ⟨x.property.1, hxstrip ⟨x.val, x.property.1⟩⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    by_cases he : index ⟨x.val, x.property.1⟩ = index ⟨y.val, y.property.1⟩
    · exact Or.inl (congrArg (fun η ↦ U ∩ strip η) he)
    · exact Or.inr ((hdisj he).mono inter_subset_right inter_subset_right)
  · intro x _
    have hbound : upper (V x) k ≤ b (index ⟨x.val, x.property.1⟩) :=
      upper_le_of_forall (fun _ hy ↦ hy.2.1)
    exact ⟨k, hbound.trans_lt (hb _)⟩

/-- Every open cell admits a local disjoint open refinement. -/
theorem nonempty_cellRefinement (hH : IsDiscreteFamily H) {U : Set (Space P)} (hU : IsOpen U) :
    Nonempty (CellRefinement H U) := by
  by_cases hcof : ∃ k, (upper U k).cof ≤ κ
  · obtain ⟨k, hk⟩ := hcof
    exact nonempty_cellRefinement_of_cof_le H hU k hk
  · push Not at hcof
    exact nonempty_cellRefinement_of_lt_cof H hU hH hcof

end Refinement

/-! ## Open partitions and their common refinements -/

/-- Open cells partitioning a neighbourhood of a set `K`, selected by the points of `K`. -/
structure OpenPartition (K : Set (Space P)) where
  /-- The cell selected by a covered point. -/
  cell : K → Set (Space P)
  /-- Every selected cell is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Every covered point belongs to its selected cell. -/
  mem : ∀ x, x.val ∈ cell x
  /-- Selected cells are equal or disjoint. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)

/-- At most `κ` open partitions have an open common refinement. -/
def commonPartition {K : Set (Space P)} {ι : Type} (hι : #ι ≤ κ)
    (p : ι → OpenPartition K) : OpenPartition K where
  cell x := ⋂ i, (p i).cell x
  isOpen x := isOpen_iInter_of_mk_le hι (fun i ↦ (p i).isOpen x)
  mem x := mem_iInter.2 (fun i ↦ (p i).mem x)
  eq_or_disjoint x y := by
    classical
    by_cases h : ∀ i, (p i).cell x = (p i).cell y
    · exact Or.inl (iInter_congr h)
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rcases (p i).eq_or_disjoint x y with he | hd
      · exact False.elim (hi he)
      · exact Or.inr (hd.mono (iInter_subset _ i) (iInter_subset _ i))

/-- The common refinement lies in each original selected cell. -/
theorem commonPartition_subset {K : Set (Space P)} {ι : Type} (hι : #ι ≤ κ)
    (p : ι → OpenPartition K) (x : K) (i : ι) :
    (commonPartition hι p).cell x ⊆ (p i).cell x := iInter_subset _ i

section Sequence

variable {ι : Type*} (H : ι → Set (Space P)) (hH : IsDiscreteFamily H)

/-- A fixed choice of local refinement for each open set. -/
def chosenCellRefinement (U : Set (Space P)) (hU : IsOpen U) : CellRefinement H U :=
  Classical.choice (nonempty_cellRefinement H hH hU)

/-- The local refinement of the cell selected by a point. -/
def refinedCell (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i)) : Set (Space P) :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).cell ⟨x.val, p.mem x, x.property⟩

/-- Refining each cell by its local refinement gives an open partition. -/
def refinePartition (p : OpenPartition (⋃ i, H i)) : OpenPartition (⋃ i, H i) where
  cell := refinedCell H hH p
  isOpen x := (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).isOpen _
  mem x := (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).mem _
  eq_or_disjoint x y := by
    rcases p.eq_or_disjoint x y with he | hd
    · have same {U V : Set (Space P)} (hU : IsOpen U) (hV : IsOpen V) (hUV : U = V)
          (u : ↥(U ∩ ⋃ i, H i)) (v : ↥(V ∩ ⋃ i, H i)) :
          (chosenCellRefinement H hH U hU).cell u =
              (chosenCellRefinement H hH V hV).cell v ∨
            Disjoint ((chosenCellRefinement H hH U hU).cell u)
              ((chosenCellRefinement H hH V hV).cell v) := by
        subst V
        exact (chosenCellRefinement H hH U hU).eq_or_disjoint u v
      exact same (p.isOpen x) (p.isOpen y) he
        ⟨x.val, p.mem x, x.property⟩ ⟨y.val, p.mem y, y.property⟩
    · exact Or.inr (hd.mono
        ((chosenCellRefinement H hH (p.cell x) (p.isOpen x)).subset _)
        ((chosenCellRefinement H hH (p.cell y) (p.isOpen y)).subset _))

/-- A refined cell stays inside its original cell. -/
theorem refinePartition_subset (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i)) :
    (refinePartition H hH p).cell x ⊆ p.cell x :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).subset _

/-- A refined cell meeting two members has a strictly smaller coordinate supremum. -/
theorem refinePartition_progress (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i))
    (hbad : ¬GoodCell H ((refinePartition H hH p).cell x)) :
    ∃ k, upper ((refinePartition H hH p).cell x) k < upper (p.cell x) k :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).progress _ hbad

/-- The open partitions indexed by the stages below `κ⁺`: each refines the common refinement of
all earlier ones. -/
def partitionSequence : Stage κ → OpenPartition (⋃ i, H i) :=
  wellFounded_lt.fix fun a prev ↦ refinePartition H hH
    (commonPartition (mk_Iio_stage_le a) (fun b : Iio a ↦ prev b.val b.property))

/-- The defining recursion equation of the partitions. -/
theorem partitionSequence_eq (a : Stage κ) :
    partitionSequence H hH a = refinePartition H hH
      (commonPartition (mk_Iio_stage_le a) (fun b : Iio a ↦ partitionSequence H hH b.val)) := by
  rw [partitionSequence, WellFounded.fix_eq]

/-- A later cell lies inside every earlier cell selected by the same point. -/
theorem partitionSequence_subset {a b : Stage κ} (hba : b < a) (x : ↥(⋃ i, H i)) :
    (partitionSequence H hH a).cell x ⊆ (partitionSequence H hH b).cell x := by
  rw [partitionSequence_eq H hH a]
  exact (refinePartition_subset H hH _ x).trans
    (commonPartition_subset (mk_Iio_stage_le a)
      (fun c : Iio a ↦ partitionSequence H hH c.val) x ⟨b, hba⟩)

/-- If a later cell meets two members, some coordinate supremum is strictly smaller than that of
every earlier cell selected by the same point. -/
theorem partitionSequence_progress {a b : Stage κ} (hba : b < a) (x : ↥(⋃ i, H i))
    (hbad : ¬GoodCell H ((partitionSequence H hH a).cell x)) :
    ∃ k, upper ((partitionSequence H hH a).cell x) k <
      upper ((partitionSequence H hH b).cell x) k := by
  rw [partitionSequence_eq H hH a] at hbad ⊢
  obtain ⟨k, hk⟩ := refinePartition_progress H hH _ x hbad
  exact ⟨k, hk.trans_le (upper_mono
    (commonPartition_subset (mk_Iio_stage_le a)
      (fun c : Iio a ↦ partitionSequence H hH c.val) x ⟨b, hba⟩) k)⟩

/-- Every point eventually lies in a cell meeting at most one member of the family. -/
theorem exists_good_partition_cell (x : ↥(⋃ i, H i)) :
    ∃ a : Stage κ, GoodCell H ((partitionSequence H hH a).cell x) := by
  classical
  let rank : Stage κ → Idx κ → Ordinal.{0} := fun a k ↦
    upper ((partitionSequence H hH a).cell x) k
  have minima (k : Idx κ) : ∃ a : Stage κ, ∀ b, rank a k ≤ rank b k := by
    obtain ⟨v, ⟨a, rfl⟩, hmin⟩ := wellFounded_lt.has_min
      (range (fun a ↦ rank a k)) (range_nonempty _)
    exact ⟨a, fun b ↦ le_of_not_gt (hmin _ (mem_range_self b))⟩
  choose a ha using minima
  obtain ⟨b, hb⟩ := exists_stage_above P.aleph0_le (Cardinal.mk_ord_toType κ).le a
  have := noMaxOrder_stage P.aleph0_le
  obtain ⟨c, hbc⟩ := exists_gt b
  refine ⟨c, ?_⟩
  by_contra hbad
  obtain ⟨k, hk⟩ := partitionSequence_progress H hH hbc x hbad
  have hba : rank b k ≤ rank (a k) k :=
    upper_mono (partitionSequence_subset H hH (hb k) x) k
  exact hk.not_ge (hba.trans (ha k c))

/-- A cell at a later stage lies inside an earlier selected cell or is disjoint from it. -/
theorem partitionSequence_subset_or_disjoint {a b : Stage κ} (hab : a ≤ b)
    (x y : ↥(⋃ i, H i)) :
    (partitionSequence H hH b).cell y ⊆ (partitionSequence H hH a).cell x ∨
      Disjoint ((partitionSequence H hH a).cell x) ((partitionSequence H hH b).cell y) := by
  have hsub : (partitionSequence H hH b).cell y ⊆ (partitionSequence H hH a).cell y := by
    rcases lt_or_eq_of_le hab with hlt | rfl
    · exact partitionSequence_subset H hH hlt y
    · exact subset_rfl
  rcases (partitionSequence H hH a).eq_or_disjoint x y with he | hd
  · exact Or.inl (he.symm ▸ hsub)
  · exact Or.inr (hd.mono_right hsub)

/-! ## Collectionwise normality -/

/-- The union of the cells meeting at most one member of the family and meeting `H i`. -/
def goodNeighbourhood (i : ι) : Set (Space P) :=
  ⋃ a : Stage κ, ⋃ x : ↥(⋃ j, H j),
    ⋃ (_ : GoodCell H ((partitionSequence H hH a).cell x)),
    ⋃ (_ : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty),
      (partitionSequence H hH a).cell x

/-- The expansion of a family member is open. -/
theorem isOpen_goodNeighbourhood (i : ι) : IsOpen (goodNeighbourhood H hH i) :=
  isOpen_iUnion fun a ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun _ ↦ (partitionSequence H hH a).isOpen x

/-- Every member is contained in its expansion. -/
theorem subset_goodNeighbourhood (i : ι) : H i ⊆ goodNeighbourhood H hH i := by
  intro x hx
  let y : ↥(⋃ j, H j) := ⟨x, mem_iUnion.2 ⟨i, hx⟩⟩
  obtain ⟨a, ha⟩ := exists_good_partition_cell H hH y
  have hy := (partitionSequence H hH a).mem y
  exact mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨y, mem_iUnion.2 ⟨ha,
    mem_iUnion.2 ⟨⟨x, hy, hx⟩, hy⟩⟩⟩⟩

/-- Intersecting good cells cannot be assigned to different members. -/
theorem good_cells_same_member {a b : Stage κ} (x y : ↥(⋃ j, H j))
    (hxgood : GoodCell H ((partitionSequence H hH a).cell x))
    (hygood : GoodCell H ((partitionSequence H hH b).cell y)) {i j : ι}
    (hxi : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty)
    (hyj : (((partitionSequence H hH b).cell y) ∩ H j).Nonempty)
    (hint : (((partitionSequence H hH a).cell x) ∩
      ((partitionSequence H hH b).cell y)).Nonempty) : i = j := by
  have ordered {a b : Stage κ} (hab : a ≤ b) (x y : ↥(⋃ j, H j))
      (hg : GoodCell H ((partitionSequence H hH a).cell x)) {i j : ι}
      (hi : (((partitionSequence H hH a).cell x) ∩ H i).Nonempty)
      (hj : (((partitionSequence H hH b).cell y) ∩ H j).Nonempty)
      (he : (((partitionSequence H hH a).cell x) ∩
        ((partitionSequence H hH b).cell y)).Nonempty) : i = j := by
    rcases partitionSequence_subset_or_disjoint H hH hab x y with hsub | hd
    · exact hg i j hi (hj.mono (inter_subset_inter_left _ hsub))
    · obtain ⟨z, hza, hzb⟩ := he
      exact False.elim (disjoint_left.1 hd hza hzb)
  rcases le_total a b with hab | hba
  · exact ordered hab x y hxgood hxi hyj hint
  · exact (ordered hba y x hygood hyj hxi (by simpa only [inter_comm] using hint)).symm

/-- The expansions of distinct family members are disjoint. -/
theorem pairwiseDisjoint_goodNeighbourhood :
    Pairwise (fun i j ↦ Disjoint (goodNeighbourhood H hH i) (goodNeighbourhood H hH j)) := by
  intro i j hij
  rw [disjoint_left]
  intro z hzi hzj
  obtain ⟨a, hz⟩ := mem_iUnion.1 hzi
  obtain ⟨x, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hxgood, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hxi, hzx⟩ := mem_iUnion.1 hz
  obtain ⟨b, hz⟩ := mem_iUnion.1 hzj
  obtain ⟨y, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hygood, hz⟩ := mem_iUnion.1 hz
  obtain ⟨hyj, hzy⟩ := mem_iUnion.1 hz
  exact hij (good_cells_same_member H hH x y hxgood hygood hxi hyj ⟨z, hzx, hzy⟩)

end Sequence

/-- **Collectionwise normality.** Every discrete family of subsets of Rudin's κ-Dowker space
has pairwise disjoint open expansions. -/
theorem collectionwise_normal {ι : Type*} (H : ι → Set (Space P)) (hH : IsDiscreteFamily H) :
    ∃ U : ι → Set (Space P), (∀ i, IsOpen (U i)) ∧ (∀ i, H i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) :=
  ⟨goodNeighbourhood H hH, isOpen_goodNeighbourhood H hH,
    subset_goodNeighbourhood H hH, pairwiseDisjoint_goodNeighbourhood H hH⟩

instance : NormalSpace (Space P) where
  normal A B hA hB hAB := by
    let H : Bool → Set (Space P) := fun i ↦ if i then B else A
    have hpair : Pairwise (fun i j ↦ Disjoint (H i) (H j)) := by
      intro i j hij
      cases i <;> cases j
      · exact False.elim (hij rfl)
      · exact hAB
      · exact hAB.symm
      · exact False.elim (hij rfl)
    have hclosed : ∀ J : Set Bool, IsClosed (⋃ i ∈ J, H i) := by
      intro J
      have h : IsClosed (⋃ i : J, H i.val) := isClosed_iUnion_of_finite (fun i ↦ by
        cases i.val <;> assumption)
      simpa only [iUnion_subtype] using h
    have hdisc := isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion hpair hclosed
    obtain ⟨U, hUo, hHU, hUU⟩ := collectionwise_normal H hdisc
    exact ⟨U false, U true, hUo false, hUo true, hHU false, hHU true,
      hUU (by decide : false ≠ true)⟩

example : T1Space (Space P) := inferInstance

example : T4Space (Space P) := inferInstance

end Space

end TopologyByExample.KappaDowker

end
end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.KappaDowker.Reduction
section _Consolidated_009

/-!
# Atsuji's reduction of Morita's conjecture to κ-Dowker spaces

Morita conjectured that a space `X` is discrete if `X × Y` is normal for every normal space `Y`.
Atsuji reduced this to κ-Dowker spaces (M. Atsuji, "On normality of the product of two spaces",
Fourth Prague Topological Symposium, 1976, Part B (1977), 25–27; the reduction is also recalled in
M. E. Rudin, "κ-Dowker spaces", Czechoslovak Math. J. 28 (1978)): if a T₁ space `X` is not
discrete, then there is an infinite cardinal `κ` such that `X × Y` is not normal for any space
`Y` carrying a κ-Dowker family indexed by the initial ordinal of `κ`. The proof below is our own
write-up of Atsuji's argument.

The cardinal `κ` is the least cardinality of a set `A` not containing a non-isolated point `p`
but having `p` in its closure. Enumerating `A` along the initial ordinal of `κ` as `(a α)` and
given a κ-Dowker family `(D α)` in `Y`, the closure of `⋃ α, {a α} × D α` is disjoint from the
closed set `{p} × Y`, and an open set separating them would give an open expansion of `(D α)`
with empty intersection.

## Main results

* `TopologyByExample.KappaDowker.exists_card_not_normal_prod`: for a non-isolated point `p` of a
  T₁ space `X`, some infinite `κ` makes `X × Y` non-normal whenever `Y` has a κ-Dowker family.
* `TopologyByExample.KappaDowker.discreteTopology_of_forall_normal_prod`: if for every infinite
  `κ` some `Y` with a κ-Dowker family has `X × Y` normal, then the T₁ space `X` is discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.KappaDowker

universe u v

/-- **Atsuji's reduction.** If a point `p` of a T₁ space `X` is not isolated, there is an infinite
cardinal `κ` such that `X × Y` is not normal for any space `Y` carrying a κ-Dowker family indexed
by the initial ordinal of `κ`. -/
theorem exists_card_not_normal_prod {X : Type u} [TopologicalSpace X] [T1Space X] {p : X}
    (hp : ¬ IsOpen ({p} : Set X)) :
    ∃ κ : Cardinal.{u}, ℵ₀ ≤ κ ∧
      ∀ (Y : Type v) [TopologicalSpace Y] (D : κ.ord.ToType → Set Y),
        IsKappaDowkerFamily D → ¬ NormalSpace (X × Y) := by
  -- `κ` is the least cardinality of a set `A ⊆ X \ {p}` with `p` in its closure.
  set C : Set Cardinal.{u} := {c | ∃ A : Set X, A ⊆ {p}ᶜ ∧ p ∈ closure A ∧ #A = c}
  have hne : C.Nonempty := by
    refine ⟨_, {p}ᶜ, subset_rfl, ?_, rfl⟩
    exact (dense_compl_singleton_iff_not_open.2 hp) p
  obtain ⟨A, hAp, hpA, hAκ⟩ := csInf_mem hne
  set κ := sInf C
  have hmin : ∀ B : Set X, B ⊆ {p}ᶜ → #B < κ → p ∉ closure B := fun B hB hlt hcl =>
    lt_irrefl κ (lt_of_le_of_lt (csInf_le' (show #B ∈ C from ⟨B, hB, hcl, rfl⟩)) hlt)
  refine ⟨κ, ?_, ?_⟩
  · by_contra hlt
    push Not at hlt
    have hfin : A.Finite := lt_aleph0_iff_set_finite.mp (hAκ ▸ hlt)
    have : p ∈ A := by rwa [hfin.isClosed.closure_eq] at hpA
    exact hAp this rfl
  intro Y _ D ⟨hanti, hclosed, hempty, hdowker⟩ _
  have hcard : #(κ.ord.ToType) = #A := by rw [mk_ord_toType, hAκ]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  set a : κ.ord.ToType → X := fun i => (e i : X)
  have haA : ∀ i, a i ∈ A := fun i => (e i).property
  have hIio : ∀ β, p ∉ closure (a '' Iio β) := by
    intro β
    refine hmin _ ?_ ?_
    · rintro _ ⟨i, -, rfl⟩
      exact hAp (haA i)
    · calc #(a '' Iio β) ≤ #(Iio β) := mk_image_le
        _ < #(κ.ord.ToType) := mk_Iio_lt β (by rw [mk_ord_toType, Ordinal.type_toType])
        _ = κ := mk_ord_toType κ
  set S : Set (X × Y) := ⋃ α, {a α} ×ˢ D α
  have hK : IsClosed ({p} ×ˢ Set.univ : Set (X × Y)) := isClosed_singleton.prod isClosed_univ
  have hdisj : Disjoint (closure S) ({p} ×ˢ Set.univ) := by
    rw [disjoint_iff_forall_ne]
    rintro _ hz ⟨q, y⟩ ⟨hq, -⟩ rfl
    obtain rfl : q = p := hq
    have : y ∉ ⋂ i, D i := by rw [hempty]; exact notMem_empty y
    obtain ⟨β, hyβ⟩ : ∃ β, y ∉ D β := by simpa only [mem_iInter, not_forall] using this
    have hβ := hIio β
    rw [mem_closure_iff_nhds] at hβ
    push Not at hβ
    obtain ⟨V, hV, hVd⟩ := hβ
    have hW : (D β)ᶜ ∈ 𝓝 y := (hclosed β).isOpen_compl.mem_nhds hyβ
    obtain ⟨z, hzVW, hzS⟩ := mem_closure_iff_nhds.mp hz _ (prod_mem_nhds hV hW)
    obtain ⟨α, hα⟩ := mem_iUnion.mp hzS
    obtain ⟨hz1, hz2⟩ := hα
    rcases lt_or_ge α β with h | h
    · refine (eq_empty_iff_forall_notMem.mp hVd) (a α) ⟨?_, α, h, rfl⟩
      rw [← mem_singleton_iff.mp hz1]; exact hzVW.1
    · exact hzVW.2 (hanti h hz2)
  obtain ⟨G, H, hG, hH, hFG, hKH, hGH⟩ :=
    normal_separation isClosed_closure hK hdisj
  set U : κ.ord.ToType → Set Y := fun α => (fun y => (a α, y)) ⁻¹' G
  obtain ⟨y, hy⟩ := hdowker U
    (fun α => hG.preimage (Continuous.prodMk_right (a α)))
    (fun α y hy => hFG (subset_closure (mem_iUnion.mpr ⟨α, rfl, hy⟩)))
  obtain ⟨V, W, hV, hW, hpV, hyW, hVW⟩ :=
    isOpen_prod_iff.mp hH p y (hKH ⟨rfl, trivial⟩)
  obtain ⟨x, hxV, hxA⟩ := mem_closure_iff.mp hpA V hV hpV
  obtain ⟨α, rfl⟩ : ∃ α, a α = x := ⟨e.symm ⟨x, hxA⟩, by simp [a]⟩
  exact hGH.ne_of_mem (mem_iInter.mp hy α) (hVW ⟨hxV, hyW⟩) rfl

/-- If for every infinite cardinal `κ` some space `Y` carrying a κ-Dowker family has `X × Y`
normal, then the T₁ space `X` is discrete. -/
theorem discreteTopology_of_forall_normal_prod {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ κ : Cardinal.{u}, ℵ₀ ≤ κ → ∃ (Y : Type v) (_ : TopologicalSpace Y)
      (D : κ.ord.ToType → Set Y), IsKappaDowkerFamily D ∧ NormalSpace (X × Y)) :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun p => ?_
  by_contra hp
  obtain ⟨κ, hκ, hnot⟩ := exists_card_not_normal_prod.{u, v} hp
  obtain ⟨Y, _, D, hD, hN⟩ := h κ hκ
  exact hnot Y D hD hN

end TopologyByExample.KappaDowker

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.KappaDowker.Transfer
section _Consolidated_010

/-!
# Transporting κ-Dowker families along homeomorphisms

A κ-Dowker family is carried to a κ-Dowker family by a homeomorphism. In particular a small
normal `T₁` space with a κ-Dowker family yields one in the smaller universe, through `Shrink`.

## Main results

* `TopologyByExample.KappaDowker.IsKappaDowkerFamily.image_homeomorph`: transport along a
  homeomorphism.
* `TopologyByExample.KappaDowker.exists_small_of_small`: a small normal `T₁` space with a
  κ-Dowker family gives such a space in `Type u`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.KappaDowker

/-- A homeomorphism carries a κ-Dowker family to a κ-Dowker family. -/
theorem IsKappaDowkerFamily.image_homeomorph {ι Y Z : Type*} [Preorder ι] [TopologicalSpace Y]
    [TopologicalSpace Z] {D : ι → Set Y} (hD : IsKappaDowkerFamily D) (e : Y ≃ₜ Z) :
    IsKappaDowkerFamily (fun i ↦ e '' D i) := by
  obtain ⟨hanti, hclosed, hempty, hexp⟩ := hD
  refine ⟨fun i j hij ↦ image_mono (hanti hij), fun i ↦ e.isClosedMap _ (hclosed i), ?_, ?_⟩
  · rw [← image_iInter e.bijective, hempty, image_empty]
  · intro U hU hDU
    obtain ⟨y, hy⟩ := hexp (fun i ↦ e ⁻¹' U i) (fun i ↦ (hU i).preimage e.continuous)
      (fun i ↦ by
        intro x hx
        exact hDU i ⟨x, hx, rfl⟩)
    exact ⟨e y, mem_iInter.2 fun i ↦ mem_iInter.1 hy i⟩

universe u v w

/-- A small normal `T₁` space with a κ-Dowker family gives a normal `T₁` space with a κ-Dowker
family in the universe `u`. -/
theorem exists_small_of_small {ι : Type w} [Preorder ι] {Y : Type v} [TopologicalSpace Y]
    [NormalSpace Y] [T1Space Y] [Small.{u} Y] {D : ι → Set Y} (hD : IsKappaDowkerFamily D) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (D' : ι → Set Z),
      NormalSpace Z ∧ T1Space Z ∧ IsKappaDowkerFamily D' := by
  let e := equivShrink.{u} Y
  let _ : TopologicalSpace (Shrink.{u} Y) := TopologicalSpace.induced e.symm inferInstance
  let h : Shrink.{u} Y ≃ₜ Y := e.symm.toHomeomorphOfIsInducing ⟨rfl⟩
  refine ⟨Shrink.{u} Y, inferInstance, fun i ↦ h.symm '' D i, ?_, ?_,
    hD.image_homeomorph h.symm⟩
  · exact h.isClosedEmbedding.normalSpace
  · exact h.isEmbedding.t1Space

end TopologyByExample.KappaDowker

end

end _Consolidated_010
