/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Fintype.Order
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.OrderJumps
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.OpenProblems.Solutions.TbeOp2241.Data

/-!
# The space of Nikiel, Purisch and Treybig

We build the compact separable zero-dimensional space of J. Nikiel, S. Purisch and
L. B. Treybig, *Separable zero-dimensional spaces which are continuous images of ordered
compacta*, Houston J. Math. 24 (1998), no. 1, 45–56, Section 4, as a quotient of the compact
linearly ordered space `Base = [0, 1] ×ₗ {0, 1, 2}` (lexicographic order, order topology).

The quotient identifies points with the same normal form `code`:

* over an irrational `t`, the points `(t, 1)` and `(t, 2)` are identified, and `(t, 0)` stays
  alone;
* over a rational `t ∈ (0, 1)`, the points `(t, 0)` and `(t, 2)` are identified, and the isolated
  point `(t, 1)` stays alone;
* over `t = 0` and `t = 1`, all three points are identified.

The isolated points of the quotient are the classes of `(q, 1)`, `q ∈ ℚ ∩ (0, 1)`; the remaining
points form a closed set `Y`, a copy of `[0, 1] × {0} ∪ P × {1}` (`P` the irrationals). For each
irrational `p ∈ (0, 1)` the image of the clopen ray `(-∞, (p, 0)]` is clopen. This is the
presentation of the paper's Construction 5 used here; the paper defines the space directly.

## Main definitions

* `TopologyByExample.NikielPurischTreybig.Base`: `[0, 1] ×ₗ {0, 1, 2}` with its order topology.
* `TopologyByExample.NikielPurischTreybig.code`: the normal form.
* `TopologyByExample.NikielPurischTreybig.Space`: the quotient of `Base` by the kernel of `code`.
* `TopologyByExample.NikielPurischTreybig.nptData`: the data used by the non-orderability argument.

## Main statements

* `TopologyByExample.NikielPurischTreybig.Space.instCompactSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instT2Space`,
  `TopologyByExample.NikielPurischTreybig.Space.instSeparableSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instTotallySeparatedSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instTotallyDisconnectedSpace`.
* `TopologyByExample.NikielPurischTreybig.continuous_mk`,
  `TopologyByExample.NikielPurischTreybig.surjective_mk`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NikielPurischTreybig

/-! ### The base space -/

/-- The compact linearly ordered space `[0, 1] ×ₗ {0, 1, 2}`, with its order topology (via
`TopologyByExample.NikielPurischTreybig.instBaseTopologicalSpace`). -/
abbrev Base : Type := unitInterval ×ₗ Fin 3

/-- `Base` carries the order topology. The instance is scoped to the namespace
`TopologyByExample.NikielPurischTreybig`, since `Base` unfolds to `unitInterval ×ₗ Fin 3`. -/
scoped instance instBaseTopologicalSpace : TopologicalSpace Base := Preorder.topology _

/-- The topology of `Base` is its order topology. -/
scoped instance instBaseOrderTopology : OrderTopology Base := ⟨rfl⟩

/-- `Base` is compact, being a complete linear order with its order topology. -/
scoped instance instBaseCompactSpace : CompactSpace Base := inferInstance

/-- The point `(t, i)` of `Base`. -/
abbrev pt (t : unitInterval) (i : Fin 3) : Base := toLex (t, i)

/-- Every point of `Base` is `pt` of its coordinates. -/
theorem pt_ofLex (z : Base) : pt (ofLex z).1 (ofLex z).2 = z := rfl

/-- `(t, 0) ⋖ (t, 1)` in `Base`. -/
theorem pt_zero_covBy_pt_one (t : unitInterval) : pt t 0 ⋖ pt t 1 :=
  Prod.Lex.toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by decide⟩)

/-- `(t, 1) ⋖ (t, 2)` in `Base`. -/
theorem pt_one_covBy_pt_two (t : unitInterval) : pt t 1 ⋖ pt t 2 :=
  Prod.Lex.toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by decide⟩)

/-- The middle points `(t, 1)` are isolated in `Base`. -/
theorem isOpen_singleton_pt_one (t : unitInterval) : IsOpen ({pt t 1} : Set Base) := by
  rw [← Icc_self, ← Ici_inter_Iic, ← (pt_zero_covBy_pt_one t).Ioi_eq,
    ← (pt_one_covBy_pt_two t).Iio_eq]
  exact isOpen_Ioi.inter isOpen_Iio

/-! ### The normal form -/

open scoped Classical in
/-- The normal form of a point of `Base`: over an irrational `t`, `(t, 1)` and `(t, 2)` go to
`(t, 1)`; over a rational `t ∈ (0, 1)`, `(t, 0)` and `(t, 2)` go to `(t, 0)`; over `0` and `1`
everything goes to `(t, 0)`; all other points are fixed. -/
noncomputable def code (z : Base) : unitInterval × Fin 3 :=
  if (ofLex z).1 = 0 ∨ (ofLex z).1 = 1 then ((ofLex z).1, 0)
  else if Irrational ((ofLex z).1 : ℝ) then ((ofLex z).1, if (ofLex z).2 = 0 then 0 else 1)
  else ((ofLex z).1, if (ofLex z).2 = 1 then 1 else 0)

/-- The normal form keeps the first coordinate. -/
theorem code_fst (z : Base) : (code z).1 = (ofLex z).1 := by
  unfold code; split_ifs <;> rfl

/-- The normal form over the endpoints `0` and `1`. -/
theorem code_of_end {z : Base} (h : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1) :
    code z = ((ofLex z).1, 0) := by
  unfold code; rw [ite_eq_left h]

/-- An irrational point of `[0, 1]` is not `0`. -/
theorem ne_zero_of_irrational {t : unitInterval} (h : Irrational (t : ℝ)) : t ≠ 0 := by
  rintro rfl; exact h.ne_zero rfl

/-- An irrational point of `[0, 1]` is not `1`. -/
theorem ne_one_of_irrational {t : unitInterval} (h : Irrational (t : ℝ)) : t ≠ 1 := by
  rintro rfl; exact h.ne_one rfl

/-- The normal form over an irrational first coordinate. -/
theorem code_of_irrational {z : Base} (h : Irrational ((ofLex z).1 : ℝ)) :
    code z = ((ofLex z).1, if (ofLex z).2 = 0 then 0 else 1) := by
  unfold code
  rw [ite_eq_right (not_or.2 ⟨ne_zero_of_irrational h, ne_one_of_irrational h⟩), ite_eq_left h]

/-- The normal form over a rational first coordinate in `(0, 1)`. -/
theorem code_of_rat {z : Base} (h0 : (ofLex z).1 ≠ 0) (h1 : (ofLex z).1 ≠ 1)
    (h : ¬Irrational ((ofLex z).1 : ℝ)) :
    code z = ((ofLex z).1, if (ofLex z).2 = 1 then 1 else 0) := by
  unfold code
  rw [ite_eq_right (not_or.2 ⟨h0, h1⟩), ite_eq_right h]

/-! ### The quotient -/

/-- The Nikiel–Purisch–Treybig space: `Base` modulo "same normal form", with the quotient
topology. -/
def Space : Type := Quotient (Setoid.ker code)

namespace Space

/-- The quotient topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (Quotient _))

/-- `Space` is compact, being a quotient of a compact space. -/
instance instCompactSpace : CompactSpace Space :=
  inferInstanceAs (CompactSpace (Quotient _))

end Space

/-- The quotient map `Base → Space`. -/
noncomputable def mk : Base → Space := Quotient.mk _

/-- `mk` is the quotient map `Quotient.mk`. -/
theorem mk_eq_quotientMk : mk = Quotient.mk (Setoid.ker code) := rfl

/-- Two points have the same class iff they have the same normal form. -/
theorem mk_eq_mk {z w : Base} : mk z = mk w ↔ code z = code w := Quotient.eq

/-- `mk` is a quotient map. -/
theorem isQuotientMap_mk : IsQuotientMap mk := isQuotientMap_quotient_mk'

/-- The quotient map `Base → Space` is continuous. -/
theorem continuous_mk : Continuous mk := isQuotientMap_mk.continuous

/-- The quotient map `Base → Space` is surjective. -/
theorem surjective_mk : Function.Surjective mk := isQuotientMap_mk.surjective

/-- For a set `S` saturated with respect to `code`, `mk z ∈ mk '' S ↔ z ∈ S`. -/
theorem mk_mem_image_mk {S : Set Base} (hS : ∀ z w, code z = code w → z ∈ S → w ∈ S)
    {z : Base} : mk z ∈ mk '' S ↔ z ∈ S :=
  ⟨fun ⟨w, hw, h⟩ ↦ hS w z (mk_eq_mk.1 h) hw, fun h ↦ mem_image_of_mem _ h⟩

/-- A saturated set is the preimage of its image under `mk`. -/
theorem preimage_image_mk {S : Set Base} (hS : ∀ z w, code z = code w → z ∈ S → w ∈ S) :
    mk ⁻¹' (mk '' S) = S :=
  ext fun _ ↦ mk_mem_image_mk hS

/-- Points with the same normal form have the same first coordinate. -/
theorem fst_eq_of_code_eq {z w : Base} (h : code z = code w) : (ofLex z).1 = (ofLex w).1 := by
  rw [← code_fst, ← code_fst w, h]

/-- The points over the endpoints are all identified. -/
theorem mk_pt_of_end {t : unitInterval} (ht : t = 0 ∨ t = 1) (i j : Fin 3) :
    mk (pt t i) = mk (pt t j) :=
  mk_eq_mk.2 (by rw [code_of_end (z := pt t i) ht, code_of_end (z := pt t j) ht]; rfl)

/-- Over an irrational `t`, `(t, 1)` and `(t, 2)` are identified. -/
theorem mk_pt_one_eq_mk_pt_two {t : unitInterval} (ht : Irrational (t : ℝ)) :
    mk (pt t 1) = mk (pt t 2) :=
  mk_eq_mk.2 (by rw [code_of_irrational (z := pt t 1) ht, code_of_irrational (z := pt t 2) ht]; rfl)

/-- Over a rational `t ∈ (0, 1)`, `(t, 0)` and `(t, 2)` are identified. -/
theorem mk_pt_zero_eq_mk_pt_two {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1)
    (ht : ¬Irrational (t : ℝ)) : mk (pt t 0) = mk (pt t 2) :=
  mk_eq_mk.2 (by rw [code_of_rat (z := pt t 0) h0 h1 ht, code_of_rat (z := pt t 2) h0 h1 ht]; rfl)

/-- Over `t ∈ (0, 1)`, the classes of `(t, 0)` and `(t, 1)` differ. -/
theorem mk_pt_zero_ne_mk_pt_one {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    mk (pt t 0) ≠ mk (pt t 1) := by
  rw [Ne, mk_eq_mk]
  by_cases ht : Irrational (t : ℝ)
  · rw [code_of_irrational (z := pt t 0) ht, code_of_irrational (z := pt t 1) ht]; simp
  · rw [code_of_rat (z := pt t 0) h0 h1 ht, code_of_rat (z := pt t 1) h0 h1 ht]; simp

/-- Every point of `Space` is the class of `(t, 0)` or of `(t, 1)` for some `t`. -/
theorem mk_eq_or (z : Base) :
    mk z = mk (pt (ofLex z).1 0) ∨ mk z = mk (pt (ofLex z).1 1) := by
  obtain ⟨⟨t, i⟩, rfl⟩ := toLex.surjective z
  change mk (pt t i) = mk (pt t 0) ∨ mk (pt t i) = mk (pt t 1)
  by_cases he : t = 0 ∨ t = 1
  · exact Or.inl (mk_pt_of_end he _ _)
  obtain ⟨h0, h1⟩ := not_or.1 he
  by_cases ht : Irrational (t : ℝ)
  · fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inr (mk_pt_one_eq_mk_pt_two ht).symm
  · fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inl (mk_pt_zero_eq_mk_pt_two h0 h1 ht).symm

/-! ### The first coordinate -/

/-- The first coordinate of a point of `Space`, as a real number. -/
noncomputable def proj : Space → ℝ :=
  Quotient.lift (fun z : Base ↦ ((ofLex z).1 : ℝ)) fun _ _ h ↦ by
    simp only [fst_eq_of_code_eq h]

/-- The first coordinate of the class of `z`. -/
@[simp] theorem proj_mk (z : Base) : proj (mk z) = (ofLex z).1 := rfl

/-! ### The isolated points -/

/-- The points `(q, 1)` of `Base` with `q ∈ (0, 1)` rational. -/
def IsoSet : Set Base :=
  {z | (ofLex z).2 = 1 ∧ ¬Irrational ((ofLex z).1 : ℝ) ∧ (ofLex z).1 ≠ 0 ∧ (ofLex z).1 ≠ 1}

/-- The class of a point of `IsoSet` is a singleton. -/
theorem eq_of_mem_isoSet {z w : Base} (hz : z ∈ IsoSet) (h : code w = code z) : w = z := by
  obtain ⟨hz1, hzq, hz0, hz1'⟩ := hz
  have hf := fst_eq_of_code_eq h
  rw [code_of_rat hz0 hz1' hzq, code_of_rat (hf ▸ hz0) (hf ▸ hz1') (hf ▸ hzq), hz1] at h
  have h2 : (ofLex w).2 = 1 := by
    by_contra hw; rw [ite_eq_right hw] at h; exact absurd (congrArg Prod.snd h) (by simp)
  exact ofLex.injective (Prod.ext hf (h2.trans hz1.symm))

/-- `IsoSet` is saturated. -/
theorem isoSet_saturated : ∀ z w, code z = code w → z ∈ IsoSet → w ∈ IsoSet :=
  fun _ _ h hz ↦ (eq_of_mem_isoSet hz h.symm) ▸ hz

/-- `(t, 1)` lies in `IsoSet` for rational `t ∈ (0, 1)`. -/
theorem pt_mem_isoSet {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) (ht : ¬Irrational (t : ℝ)) :
    pt t 1 ∈ IsoSet :=
  ⟨rfl, ht, h0, h1⟩

/-- No point `(t, 0)` lies in `IsoSet`. -/
theorem pt_zero_not_mem_isoSet (t : unitInterval) : pt t 0 ∉ IsoSet :=
  fun h ↦ absurd h.1 (by simp)

/-- The class of a point of `IsoSet` is an isolated point. -/
theorem isOpen_singleton_mk_of_mem {z : Base} (hz : z ∈ IsoSet) : IsOpen ({mk z} : Set Space) := by
  rw [← isQuotientMap_mk.isOpen_preimage]
  have : mk ⁻¹' {mk z} = {pt (ofLex z).1 1} := by
    ext w
    simp only [mem_preimage, mem_singleton_iff, mk_eq_mk]
    have hz' : z = pt (ofLex z).1 1 := by rw [← hz.1]; exact (pt_ofLex z).symm
    rw [← hz']
    exact ⟨eq_of_mem_isoSet hz, fun h ↦ h ▸ rfl⟩
  rw [this]
  exact isOpen_singleton_pt_one _

/-- The non-isolated part of `Space`. -/
noncomputable def Y : Set Space := (mk '' IsoSet)ᶜ

/-- The complement of `Y` is the image of `IsoSet`. -/
theorem compl_Y : Yᶜ = mk '' IsoSet := compl_compl _

/-- The class of `z` lies in `Y` iff `z ∉ IsoSet`. -/
theorem mk_mem_Y {z : Base} : mk z ∈ Y ↔ z ∉ IsoSet :=
  not_congr (mk_mem_image_mk isoSet_saturated)

/-- The class of `(t, 0)` lies in `Y`. -/
theorem mk_pt_zero_mem_Y (t : unitInterval) : mk (pt t 0) ∈ Y :=
  mk_mem_Y.2 (pt_zero_not_mem_isoSet t)

/-- The points outside `Y` are isolated. -/
theorem isOpen_singleton_of_not_mem_Y {x : Space} (hx : x ∉ Y) : IsOpen ({x} : Set Space) := by
  obtain ⟨z, hz, rfl⟩ := (not_not.1 hx : x ∈ mk '' IsoSet)
  exact isOpen_singleton_mk_of_mem hz

/-- `Y` is closed. -/
theorem isClosed_Y : IsClosed Y :=
  isOpen_compl_iff.1 <| isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨{x}, singleton_subset_iff.2 hx, isOpen_singleton_of_not_mem_Y hx, rfl⟩

/-- `IsoSet` is countable. -/
theorem countable_isoSet : IsoSet.Countable := by
  refine (countable_range fun q : ℚ ↦ pt (projIcc 0 1 zero_le_one (q : ℝ)) 1).mono ?_
  rintro z ⟨hz1, hzq, -, -⟩
  obtain ⟨q, hq⟩ := not_not.1 hzq
  refine ⟨q, ?_⟩
  rw [← pt_ofLex z, hz1]
  change pt (projIcc 0 1 zero_le_one (q : ℝ)) 1 = _
  rw [hq, projIcc_val]

/-- There are countably many points outside `Y`. -/
theorem countable_compl_Y : Yᶜ.Countable := by
  rw [compl_Y]; exact countable_isoSet.image _

/-! ### Separation -/

/-- The classes are finite, so `Space` is T1. -/
instance Space.instT1Space : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨z, rfl⟩ := surjective_mk x
  rw [← isQuotientMap_mk.isClosed_preimage]
  refine ((finite_range fun i : Fin 3 ↦ pt (ofLex z).1 i).subset ?_).isClosed
  intro w hw
  refine ⟨(ofLex w).2, ?_⟩
  rw [← fst_eq_of_code_eq (mk_eq_mk.1 hw)]
  exact pt_ofLex w

/-- The points of `Base` below the cut at `p`: first coordinate `< p`, or `(p, 0)`. -/
def S (p : ℝ) : Set Base := {z | ((ofLex z).1 : ℝ) < p ∨ ((ofLex z).1 : ℝ) = p ∧ (ofLex z).2 = 0}

/-- The cut of `Space` at `p`: the image of `S p`. For irrational
`p ∈ (0, 1)` it is the image of the clopen ray `(-∞, (p, 0)]`. -/
noncomputable def K (p : ℝ) : Set Space := mk '' S p

/-- Points of the cut `K p` lie over `(-∞, p]`. -/
theorem proj_le_of_mem_K {p : ℝ} {x : Space} (hx : x ∈ K p) : proj x ≤ p := by
  obtain ⟨z, hz, rfl⟩ := hx
  rcases hz with h | ⟨h, -⟩
  exacts [h.le, h.le]

/-- For irrational `p`, the set `S p` is saturated. -/
theorem S_saturated {p : ℝ} (hp : Irrational p) :
    ∀ z w, code z = code w → z ∈ S p → w ∈ S p := by
  intro z w h hz
  have hf := fst_eq_of_code_eq h
  rcases hz with hz | ⟨hz, hz0⟩
  · exact Or.inl (hf ▸ hz)
  · have hi : Irrational ((ofLex z).1 : ℝ) := hz ▸ hp
    refine Or.inr ⟨hf ▸ hz, ?_⟩
    rw [code_of_irrational hi, code_of_irrational (hf ▸ hi), hz0] at h
    by_contra hw; rw [ite_eq_right hw] at h; exact absurd (congrArg Prod.snd h) (by simp)

/-- For `p ∈ [0, 1]`, `S p` is the ray `(-∞, (p, 0)]`. -/
theorem S_eq_Iic {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : S p = Iic (pt ⟨p, hp0, hp1⟩ 0) := by
  ext z
  simp only [S, mem_ofPred_eq, mem_Iic, Prod.Lex.le_iff, ofLex_toLex, nonpos_iff_eq_zero,
    Subtype.ext_iff]
  rfl

/-- For irrational `p ∈ (0, 1)`, the cut `K p` is clopen. -/
theorem isClopen_K {p : ℝ} (hp : Irrational p) (hp0 : 0 < p) (hp1 : p < 1) : IsClopen (K p) := by
  rw [← isQuotientMap_mk.isClopen_preimage, K, preimage_image_mk (S_saturated hp),
    S_eq_Iic hp0.le hp1.le]
  exact isClopen_Iic_of_covBy (pt_zero_covBy_pt_one _)

/-- A nonzero point of `[0, 1]` is positive. -/
theorem coe_pos_of_ne {t : unitInterval} (h0 : t ≠ 0) : 0 < (t : ℝ) :=
  lt_of_le_of_ne t.property.1 fun h ↦ h0 (Subtype.ext h.symm)

/-- A point of `[0, 1]` other than `1` is less than `1`. -/
theorem coe_lt_one_of_ne {t : unitInterval} (h1 : t ≠ 1) : (t : ℝ) < 1 :=
  lt_of_le_of_ne t.property.2 fun h ↦ h1 (Subtype.ext h)

/-- Over an interior point `t`, the classes of `(t, 0)` and `(t, 1)` are split by a clopen set. -/
theorem exists_isClopen_pt {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    ∃ U : Set Space, IsClopen U ∧ mk (pt t 0) ∈ U ∧ mk (pt t 1) ∉ U := by
  by_cases ht : Irrational (t : ℝ)
  · refine ⟨K t, isClopen_K ht (coe_pos_of_ne h0) (coe_lt_one_of_ne h1),
      mem_image_of_mem _ (Or.inr ⟨rfl, rfl⟩), ?_⟩
    rw [K, mk_mem_image_mk (S_saturated ht)]
    rintro (h | ⟨-, h⟩)
    · exact lt_irrefl _ h
    · exact absurd h (by simp)
  · refine ⟨{mk (pt t 1)}ᶜ, ⟨?_, ?_⟩, (mk_pt_zero_ne_mk_pt_one h0 h1), fun h ↦ h rfl⟩
    · exact (isOpen_singleton_mk_of_mem (pt_mem_isoSet h0 h1 ht)).isClosed_compl
    · exact isClosed_singleton.isOpen_compl

/-- `Space` is totally separated: distinct points are split by a cut `K p` or an isolated
point. -/
instance Space.instTotallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨z, rfl⟩ := surjective_mk x
  obtain ⟨w, rfl⟩ := surjective_mk y
  have cut : ∀ z w : Base, proj (mk z) < proj (mk w) →
      ∃ U : Set Space, IsClopen U ∧ mk z ∈ U ∧ mk w ∉ U := by
    intro z w h
    obtain ⟨p, hp, hzp, hpw⟩ := exists_irrational_btwn h
    refine ⟨K p, isClopen_K hp ((ofLex z).1.property.1.trans_lt hzp)
      (hpw.trans_le (ofLex w).1.property.2),
      mem_image_of_mem _ (Or.inl hzp), fun hw ↦ (proj_le_of_mem_K hw).not_gt hpw⟩
  rcases lt_trichotomy (proj (mk z)) (proj (mk w)) with h | h | h
  · exact cut z w h
  · have hf : (ofLex w).1 = (ofLex z).1 := Subtype.ext h.symm
    by_cases he : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1
    · refine absurd ?_ hxy
      rcases mk_eq_or z with hz | hz <;> rcases mk_eq_or w with hw | hw <;>
        rw [hz, hw, hf] <;> exact mk_pt_of_end he _ _
    obtain ⟨h0, h1⟩ := not_or.1 he
    obtain ⟨U, hU, h0U, h1U⟩ := exists_isClopen_pt h0 h1
    rcases mk_eq_or z with hz | hz <;> rcases mk_eq_or w with hw | hw <;> rw [hz, hw, hf] <;>
      rw [hz, hw, hf] at hxy
    · exact absurd rfl hxy
    · exact ⟨U, hU, h0U, h1U⟩
    · exact ⟨Uᶜ, hU.compl, h1U, fun h ↦ h h0U⟩
    · exact absurd rfl hxy
  · obtain ⟨U, hU, hwU, hzU⟩ := cut w z h
    exact ⟨Uᶜ, hU.compl, hzU, fun h ↦ h hwU⟩

/-- `Space` is Hausdorff. -/
instance Space.instT2Space : T2Space Space := inferInstance

/-- `Space` is totally disconnected. -/
instance Space.instTotallyDisconnectedSpace : TotallyDisconnectedSpace Space := inferInstance

/-! ### Separability -/

/-- `(q, 1)` lies in `IsoSet` for rational `q ∈ (0, 1)`. -/
theorem pt_rat_mem_isoSet {q : ℚ} (h0 : 0 < (q : ℝ)) (h1 : (q : ℝ) < 1) :
    pt ⟨q, h0.le, h1.le⟩ 1 ∈ IsoSet :=
  pt_mem_isoSet (fun h ↦ h0.ne' (congrArg Subtype.val h)) (fun h ↦ h1.ne (congrArg Subtype.val h))
    (Rat.not_irrational q)

/-- For `t > 0`, the class of `(t, 0)` is a limit of isolated points. -/
theorem mk_pt_zero_mem_closure {t : unitInterval} (ht : 0 < (t : ℝ)) :
    mk (pt t 0) ∈ closure Yᶜ := by
  rw [mem_closure_iff]
  intro o ho hx
  have hV : IsOpen (mk ⁻¹' o) := ho.preimage continuous_mk
  obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds (hV.mem_nhds hx)
    ⟨pt 0 0, Prod.Lex.toLex_lt_toLex.2 (Or.inl (show (0 : ℝ) < t from ht))⟩
  have hs : ((ofLex l).1 : ℝ) < t := by
    rcases Prod.Lex.lt_iff.1 hl with h | ⟨-, h⟩
    · exact h
    · exact absurd h (by simp)
  obtain ⟨q, hsq, hqt⟩ := exists_rat_btwn hs
  have hq0 : 0 < (q : ℝ) := (ofLex l).1.property.1.trans_lt hsq
  have hq1 : (q : ℝ) < 1 := hqt.trans_le t.property.2
  refine ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), hlV ⟨?_, ?_⟩, ?_⟩
  · exact Prod.Lex.lt_iff.2 (Or.inl hsq)
  · exact Prod.Lex.le_iff.2 (Or.inl hqt)
  · rw [compl_Y]; exact mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)

/-- For `t < 1`, the class of `(t, 2)` is a limit of isolated points. -/
theorem mk_pt_two_mem_closure {t : unitInterval} (ht : (t : ℝ) < 1) :
    mk (pt t 2) ∈ closure Yᶜ := by
  rw [mem_closure_iff]
  intro o ho hx
  have hV : IsOpen (mk ⁻¹' o) := ho.preimage continuous_mk
  obtain ⟨u, hu, huV⟩ := exists_Ico_subset_of_mem_nhds (hV.mem_nhds hx)
    ⟨pt 1 0, Prod.Lex.toLex_lt_toLex.2 (Or.inl (show (t : ℝ) < 1 from ht))⟩
  have hs : (t : ℝ) < (ofLex u).1 := by
    rcases Prod.Lex.lt_iff.1 hu with h | ⟨-, h⟩
    · exact h
    · exact absurd h (by simp only [ofLex_toLex]; omega)
  obtain ⟨q, htq, hqs⟩ := exists_rat_btwn hs
  have hq0 : 0 < (q : ℝ) := t.property.1.trans_lt htq
  have hq1 : (q : ℝ) < 1 := hqs.trans_le (ofLex u).1.property.2
  refine ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), huV ⟨?_, ?_⟩, ?_⟩
  · exact Prod.Lex.le_iff.2 (Or.inl htq)
  · exact Prod.Lex.lt_iff.2 (Or.inl hqs)
  · rw [compl_Y]; exact mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)

/-- The isolated points are dense. -/
theorem dense_compl_Y : Dense Yᶜ := by
  have hA : ∀ t : unitInterval, mk (pt t 0) ∈ closure Yᶜ := by
    intro t
    by_cases ht : t = 0
    · rw [mk_pt_of_end (Or.inl ht) 0 2]
      exact mk_pt_two_mem_closure (by simp [ht])
    · exact mk_pt_zero_mem_closure (coe_pos_of_ne ht)
  intro x
  obtain ⟨z, rfl⟩ := surjective_mk x
  rcases mk_eq_or z with hz | hz <;> rw [hz]
  · exact hA _
  by_cases he : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1
  · rw [mk_pt_of_end he 1 0]; exact hA _
  obtain ⟨h0, h1⟩ := not_or.1 he
  by_cases ht : Irrational ((ofLex z).1 : ℝ)
  · rw [mk_pt_one_eq_mk_pt_two ht]; exact mk_pt_two_mem_closure (coe_lt_one_of_ne h1)
  · exact subset_closure (by rw [compl_Y]; exact mem_image_of_mem _ (pt_mem_isoSet h0 h1 ht))

/-- `Space` is separable: its countably many isolated points are dense. -/
instance Space.instSeparableSpace : SeparableSpace Space :=
  ⟨⟨Yᶜ, countable_compl_Y, dense_compl_Y⟩⟩

/-! ### The data of the non-orderability argument -/

/-- The point of `Y` over the same first coordinate: the class of `(proj x, 0)`. -/
noncomputable def γ : Space → Space :=
  Quotient.lift (fun z : Base ↦ mk (pt (ofLex z).1 0)) fun _ _ h ↦ by
    simp only [fst_eq_of_code_eq h]

/-- `γ` on the class of `z`. -/
@[simp] theorem γ_mk (z : Base) : γ (mk z) = mk (pt (ofLex z).1 0) := rfl

/-- A point outside `Y` is the class of a point of `IsoSet`. -/
theorem exists_mk_of_not_mem_Y {x : Space} (hx : x ∉ Y) : ∃ z ∈ IsoSet, mk z = x := by
  exact (not_not.1 hx : x ∈ mk '' IsoSet)

/-- The Nikiel–Purisch–Treybig space carries the data of the non-orderability argument. -/
noncomputable def nptData : NptData Space where
  Y := Y
  isClosed_Y := isClosed_Y
  isOpen_singleton _ hx := isOpen_singleton_of_not_mem_Y hx
  countable_compl := countable_compl_Y
  proj := proj
  K := K
  isClopen_K _ hp hp0 hp1 := isClopen_K hp hp0 hp1
  mem_K_of_lt p _ _ _ y _ hy := by
    obtain ⟨w, rfl⟩ := surjective_mk y
    exact mem_image_of_mem _ (Or.inl hy)
  not_mem_K_of_gt _ _ _ _ _ _ hy hK := (proj_le_of_mem_K hK).not_gt hy
  mem_K_iff p hp _ _ x hx := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    refine ⟨fun hK ↦ (proj_le_of_mem_K hK).lt_of_ne fun h ↦ hz.2.1 ?_,
      fun h ↦ mem_image_of_mem _ (Or.inl h)⟩
    rw [← proj_mk, h]; exact hp
  injOn_proj := by
    intro x hx y hy h
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨w, hw, rfl⟩ := exists_mk_of_not_mem_Y hy
    have : z = w := ofLex.injective (Prod.ext (Subtype.ext h) (hz.1.trans hw.1.symm))
    rw [this]
  proj_compl_rat x hx := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨q, hq⟩ := not_not.1 hz.2.1
    exact ⟨q, hq.symm⟩
  exists_compl q hq0 hq1 :=
    ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), fun h ↦ h (mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)),
      rfl⟩
  γ := γ
  γ_mem x _ := by
    obtain ⟨z, rfl⟩ := surjective_mk x
    exact mk_pt_zero_mem_Y _
  proj_γ x _ := by
    obtain ⟨z, rfl⟩ := surjective_mk x
    rfl
  eq_γ x hx y hy h := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨w, rfl⟩ := surjective_mk y
    have hf : (ofLex w).1 = (ofLex z).1 := Subtype.ext h
    rw [γ_mk, ← hf]
    rcases mk_eq_or w with hw | hw
    · exact hw
    · rw [hw, mk_mem_Y, hf] at hy
      exact absurd (pt_mem_isoSet hz.2.2.1 hz.2.2.2 hz.2.1) hy
  two_points := ⟨mk (pt 0 0), mk_pt_zero_mem_Y 0, mk (pt 1 0), mk_pt_zero_mem_Y 1, fun h ↦ by
    simpa using congrArg proj h⟩

end TopologyByExample.NikielPurischTreybig
