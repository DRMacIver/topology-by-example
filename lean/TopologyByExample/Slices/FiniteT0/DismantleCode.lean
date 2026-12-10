/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.GetD
public import TopologyByExample.Slices.FiniteT0.Code
public import TopologyByExample.Slices.FiniteT0.Stong

/-!
# Dismantling certificates on poset codes

A subset of the points of a poset code is held as a bit mask. A *dismantling certificate* lists
pairs `(x, y)`: each `x` is a beat point of the current subset, with `y` the greatest point
strictly below it (when `y < x` as labels) or the least point strictly above it (otherwise), and
is removed. The checks use the down masks of the code and a list `ups` of its up masks, checked
once against the code (`Code.upsOK`), so that every test is a bounded number of operations on
numerals and runs under `decide +kernel`.

From a dismantling of the whole space onto a subset `t` the file derives:

* the fixed-point property, from the order fixed-point property of a second code `k` matched
  with `t` by an order isomorphism given as a list of labels (`Code.embedCheck`), or directly
  when `t` is a single point;
* an H-space structure when `t` has a point comparable with no other point of `t`;
* the absence of an H-space structure when `t` has no beat point (`Code.coreCheck`) and no such
  point (`Code.noIsolated`), by Stong's description of finite H-spaces.

## Main results

* `TopologyByExample.FinitePoset.Code.dismantles_of_checkDismantle`: soundness of the
  dismantling check.
* `TopologyByExample.FinitePoset.Code.fixedPointProperty_of_core`,
  `TopologyByExample.FinitePoset.Code.fixedPointProperty_of_dismantle_point`.
* `TopologyByExample.FinitePoset.Code.admitsHSpaceStructure_of_check`,
  `TopologyByExample.FinitePoset.Code.not_admitsHSpaceStructure_of_check`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

/-- A bijection that preserves and reflects the order transfers the order fixed-point
property. -/
theorem orderFixedPointProperty_of_equiv {α β : Type*} [Preorder α] [Preorder β] (e : α ≃ β)
    (he : ∀ a b, e a ≤ e b ↔ a ≤ b) (h : OrderFixedPointProperty α) :
    OrderFixedPointProperty β := by
  intro f hf
  obtain ⟨a, ha⟩ := h (fun a ↦ e.symm (f (e a))) fun a b hab ↦ by
    rw [← he, e.apply_symm_apply, e.apply_symm_apply]
    exact hf _ _ ((he a b).2 hab)
  exact ⟨e a, e.symm_apply_eq.mp ha⟩

/-- Whether every bit of `a` is a bit of `b`. -/
def subMask (a b : ℕ) : Bool := Nat.beq (Nat.land a b) a

theorem subMask_eq_true {a b : ℕ} :
    subMask a b = true ↔ ∀ j, a.testBit j = true → b.testBit j = true := by
  rw [subMask, Nat.beq_eq]
  change a &&& b = a ↔ _
  constructor
  · intro h j hj
    have := congrArg (fun m ↦ m.testBit j) h
    simp only [Nat.testBit_land, hj, Bool.true_and] at this
    exact this
  · intro h
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rw [Nat.testBit_land]
    cases ha : a.testBit j
    · rfl
    · rw [h j ha]; rfl

/-- The bits of a conjunction of masks. -/
theorem testBit_land' (a b j : ℕ) : (Nat.land a b).testBit j = (a.testBit j && b.testBit j) :=
  Nat.testBit_land a b j

/-- The bits of `s` other than `x`, when `x` is a bit of `s`. -/
theorem testBit_xor_two_pow {s x j : ℕ} (hs : s.testBit x = true) :
    (Nat.xor s (2 ^ x)).testBit j = (s.testBit j && !decide (x = j)) := by
  change (s ^^^ 2 ^ x).testBit j = _
  rw [Nat.testBit_xor, Nat.testBit_two_pow]
  by_cases h : x = j
  · subst h
    simp [hs]
  · simp [h]

/-- The bits of `m` and `s` other than `x`, when `x` is a bit of both. -/
theorem testBit_land_xor {m s x j : ℕ} (hm : m.testBit x = true) (hs : s.testBit x = true) :
    (Nat.xor (Nat.land m s) (2 ^ x)).testBit j =
      (m.testBit j && s.testBit j && !decide (x = j)) := by
  rw [testBit_xor_two_pow (by rw [testBit_land', hm, hs]; rfl), testBit_land']

namespace Code

variable (c : Code)

/-- The points of `c` whose labels are bits of the mask `m`. -/
def maskSet (m : ℕ) : Finset c.Space := Finset.univ.filter fun x ↦ m.testBit x.val = true

/-- Whether `ups` lists the up masks of the points of `c`. -/
def upsOK (ups : List ℕ) : Bool :=
  Nat.beq ups.length c.n && allIdx (fun i u ↦ Nat.beq u (c.up i)) ups 0

/-- Whether `x` is a down beat point of the points of the mask `s`, with `y` the greatest point
of `s` strictly below it. -/
def downBeat (s x y : ℕ) : Bool :=
  bit s x && bit s y && Nat.blt y x && bit (c.row x) y &&
    subMask (Nat.xor (Nat.land (c.row x) s) (2 ^ x)) (c.row y)

/-- Whether `x` is an up beat point of the points of the mask `s`, with `y` the least point of
`s` strictly above it; `ux` and `uy` are the up masks of `x` and `y`. -/
def upBeat (ux uy s x y : ℕ) : Bool :=
  bit s x && bit s y && Nat.blt x y && bit ux y &&
    subMask (Nat.xor (Nat.land ux s) (2 ^ x)) uy

/-- Whether `x` is a beat point of the points of the mask `s` with neighbour `y`: a down beat
point when `y < x` as labels, an up beat point otherwise. -/
def beatStep (ups : List ℕ) (s x y : ℕ) : Bool :=
  bif Nat.blt y x then c.downBeat s x y else upBeat (ups.getD x 0) (ups.getD y 0) s x y

/-- Whether removing the listed beat points one after another dismantles the points of the
mask `s` onto those of the mask `t`. -/
def checkDismantle (ups : List ℕ) : ℕ → List (ℕ × ℕ) → ℕ → Bool
  | s, [], t => Nat.beq s t
  | s, (x, y) :: l, t => c.beatStep ups s x y && checkDismantle ups (Nat.xor s (2 ^ x)) l t

/-- No point of `c` is the greatest element of the set `D`. -/
def noTopIn (D : ℕ) : Bool :=
  allIdx (fun y r ↦ !bit D y || !subMask D r) c.rows 0

/-- No point of `ups` is the least element of the set `U`, the masks being up masks. -/
def noBottomIn (ups : List ℕ) (U : ℕ) : Bool :=
  allIdx (fun y u ↦ !bit U y || !subMask U u) ups 0

/-- Whether the points of the mask `t` have no beat point. -/
def coreCheck (ups : List ℕ) (t : ℕ) : Bool :=
  allIdx (fun x r ↦ !bit t x || (c.noTopIn (Nat.xor (Nat.land r t) (2 ^ x)) &&
    noBottomIn ups (Nat.xor (Nat.land (ups.getD x 0) t) (2 ^ x)))) c.rows 0

/-- Whether `q` is a point of the mask `t` comparable with no other point of `t`. -/
def isolated (ups : List ℕ) (t q : ℕ) : Bool :=
  bit t q && Nat.beq (Nat.land (c.row q) t) (2 ^ q) &&
    Nat.beq (Nat.land (ups.getD q 0) t) (2 ^ q)

/-- Whether no point of the mask `t` is comparable with no other point of `t`. -/
def noIsolated (ups : List ℕ) (t : ℕ) : Bool :=
  allIdx (fun q _ ↦ !c.isolated ups t q) c.rows 0

/-- Whether the list `emb` of labels of `c` matches the points of the code `k` with the points
of the mask `t`, preserving and reflecting the order: the point `i` of `k` is the point
`emb[i]` of `c`. -/
def embedCheck (k : Code) (emb : List ℕ) (t : ℕ) : Bool :=
  Nat.beq emb.length k.n && allIdx (fun _ e ↦ Nat.blt e c.n) emb 0 &&
    Nat.beq (orIdx (fun _ e ↦ 2 ^ e) emb 0) t &&
    allIdx (fun i e ↦ allIdx (fun j f ↦ Nat.beq i j || !Nat.beq e f) emb 0) emb 0 &&
    allIdx (fun j r ↦ allIdx (fun i e ↦ bit r i == bit (c.row (emb.getD j 0)) e) emb 0)
      k.rows 0

variable {c}

@[simp] theorem mem_maskSet {m : ℕ} {x : c.Space} :
    x ∈ c.maskSet m ↔ m.testBit x.val = true := by
  simp [maskSet]

/-- The mask of all labels gives all points. -/
theorem maskSet_full : c.maskSet (2 ^ c.n - 1) = Finset.univ := by
  ext x
  simp [Nat.testBit_two_pow_sub_one, x.lt]

/-- Removing a bit removes the point. -/
theorem maskSet_xor {s : ℕ} (x : c.Space) (hs : s.testBit x.val = true) :
    c.maskSet (Nat.xor s (2 ^ x.val)) = (c.maskSet s).erase x := by
  ext z
  simp only [mem_maskSet, testBit_xor_two_pow hs, Finset.mem_erase, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_false_iff_not, ne_eq]
  constructor
  · rintro ⟨h, hne⟩
    exact ⟨fun hz ↦ hne (by rw [hz]), h⟩
  · rintro ⟨hne, h⟩
    exact ⟨h, fun hz ↦ hne (Space.ext hz.symm)⟩

/-- A mask of one label gives one point. -/
theorem maskSet_two_pow (x : c.Space) : c.maskSet (2 ^ x.val) = {x} := by
  ext z
  simp only [mem_maskSet, Nat.testBit_two_pow, decide_eq_true_eq, Finset.mem_singleton]
  exact ⟨fun h ↦ Space.ext h.symm, fun h ↦ by rw [h]⟩

theorem lt_of_bit_row {x y : ℕ} (h : (c.row x).testBit y = true) : x < c.n := by
  by_contra hx
  rw [c.row_of_le (not_lt.mp hx), Nat.zero_testBit] at h
  exact Bool.false_ne_true h

/-- The up masks of a checked list. -/
theorem getD_of_upsOK {ups : List ℕ} (h : c.upsOK ups = true) (x : c.Space) :
    ups.getD x.val 0 = c.up x.val := by
  simp only [upsOK, Bool.and_eq_true, Nat.beq_eq] at h
  have hx : x.val < ups.length := h.1 ▸ x.lt
  have := allIdx_eq_true.mp h.2 x.val hx
  rw [Nat.zero_add, Nat.beq_eq] at this
  rw [List.getD_eq_getElem _ _ hx, this]

/-- A checked list of up masks has one entry for each point. -/
theorem length_of_upsOK {ups : List ℕ} (h : c.upsOK ups = true) : ups.length = c.n := by
  simp only [upsOK, Bool.and_eq_true, Nat.beq_eq] at h
  exact h.1

/-- The bits of a checked up mask are the points above. -/
theorem testBit_getD_of_upsOK {ups : List ℕ} (h : c.upsOK ups = true) (x : c.Space) {j : ℕ} :
    (ups.getD x.val 0).testBit j = true ↔ ∃ hj : j < c.n, x ≤ (⟨j, hj⟩ : c.Space) := by
  rw [getD_of_upsOK h, testBit_up_iff]

theorem isDownBeatPointIn_of_downBeat {s x y : ℕ} (h : c.downBeat s x y = true) :
    ∃ hx : x < c.n, IsDownBeatPointIn (c.maskSet s) (⟨x, hx⟩ : c.Space) := by
  simp only [downBeat, Bool.and_eq_true, bit_eq_testBit, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨hxs, hys⟩, hyx⟩, hrow⟩, hsub⟩ := h
  have hx : x < c.n := lt_of_bit_row hrow
  have hy : y < c.n := c.lt_of_testBit_row hrow
  refine ⟨hx, by simpa using hxs, ⟨y, hy⟩, by simpa using hys, ?_, fun z hz hzx ↦ ?_⟩
  · refine lt_of_le_of_ne hrow fun he ↦ ?_
    have := congrArg Space.val he
    simp only at this
    omega
  · rw [subMask_eq_true] at hsub
    refine hsub z.val ?_
    have hzx' : z ≤ (⟨x, hx⟩ : c.Space) := hzx.le
    rw [testBit_land_xor (c.wf_spec hx).1 hxs, hzx', (mem_maskSet).mp hz]
    simp only [Bool.and_self, Bool.true_and, Bool.not_eq_eq_eq_not, Bool.not_true,
      decide_eq_false_iff_not]
    intro he
    exact hzx.ne (Space.ext he.symm)

theorem isUpBeatPointIn_of_upBeat {ups : List ℕ} (hups : c.upsOK ups = true) {s x y : ℕ}
    (hx : x < c.n) (hy : y < c.n)
    (h : upBeat (ups.getD x 0) (ups.getD y 0) s x y = true) :
    IsUpBeatPointIn (c.maskSet s) (⟨x, hx⟩ : c.Space) := by
  simp only [upBeat, Bool.and_eq_true, bit_eq_testBit, Nat.blt_eq] at h
  obtain ⟨⟨⟨⟨hxs, hys⟩, hxy⟩, hup⟩, hsub⟩ := h
  obtain ⟨_, hle⟩ := (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mp hup
  have hxx : (ups.getD x 0).testBit x = true :=
    (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mpr ⟨hx, le_rfl⟩
  refine ⟨by simpa using hxs, ⟨y, hy⟩, by simpa using hys, ?_, fun z hz hxz ↦ ?_⟩
  · refine lt_of_le_of_ne hle fun he ↦ ?_
    have := congrArg Space.val he
    simp only at this
    omega
  · rw [subMask_eq_true] at hsub
    have := hsub z.val ?_
    · obtain ⟨_, h⟩ := (testBit_getD_of_upsOK hups (⟨y, hy⟩ : c.Space)).mp this
      exact h
    rw [testBit_land_xor hxx hxs,
      (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mpr ⟨z.lt, hxz.le⟩, (mem_maskSet).mp hz]
    simp only [Bool.and_self, Bool.true_and, Bool.not_eq_eq_eq_not, Bool.not_true,
      decide_eq_false_iff_not]
    intro he
    exact hxz.ne (Space.ext he)

theorem isBeatPointIn_of_beatStep {ups : List ℕ} (hups : c.upsOK ups = true) {s x y : ℕ}
    (h : c.beatStep ups s x y = true) :
    ∃ hx : x < c.n, IsBeatPointIn (c.maskSet s) (⟨x, hx⟩ : c.Space) := by
  unfold beatStep at h
  cases hyx : Nat.blt y x
  · rw [hyx, Bool.cond_false] at h
    have h' := h
    simp only [upBeat, Bool.and_eq_true, bit_eq_testBit] at h'
    obtain ⟨⟨⟨⟨-, -⟩, hxy⟩, hup⟩, -⟩ := h'
    have hx : x < c.n := by
      by_contra hx
      have : ups.getD x 0 = 0 := by
        rw [List.getD_eq_default _ _ (by rw [length_of_upsOK hups]; omega)]
      rw [this, Nat.zero_testBit] at hup
      exact Bool.false_ne_true hup
    have hy : y < c.n := by
      obtain ⟨hy, -⟩ := (testBit_getD_of_upsOK hups (⟨x, hx⟩ : c.Space)).mp hup
      exact hy
    exact ⟨hx, Or.inr (isUpBeatPointIn_of_upBeat hups hx hy h)⟩
  · rw [hyx, Bool.cond_true] at h
    obtain ⟨hx, hb⟩ := isDownBeatPointIn_of_downBeat h
    exact ⟨hx, Or.inl hb⟩

/-- **Soundness of the dismantling check.** -/
theorem dismantles_of_checkDismantle {ups : List ℕ} (hups : c.upsOK ups = true) :
    ∀ (l : List (ℕ × ℕ)) (s t : ℕ), c.checkDismantle ups s l t = true →
      Dismantles (c.maskSet s) (c.maskSet t)
  | [], s, t, h => by
    rw [checkDismantle, Nat.beq_eq] at h
    rw [h]
    exact .refl _
  | (x, y) :: l, s, t, h => by
    rw [checkDismantle, Bool.and_eq_true] at h
    obtain ⟨hx, hb⟩ := isBeatPointIn_of_beatStep hups h.1
    have ih := dismantles_of_checkDismantle hups l _ t h.2
    rw [maskSet_xor (⟨x, hx⟩ : c.Space) (mem_maskSet.mp (hb.elim (·.1) (·.1)))] at ih
    exact .erase hb ih

/-- A checked dismantling of the whole space. -/
theorem dismantles_univ {ups : List ℕ} (hups : c.upsOK ups = true) {l : List (ℕ × ℕ)} {t : ℕ}
    (h : c.checkDismantle ups (2 ^ c.n - 1) l t = true) :
    Dismantles Finset.univ (c.maskSet t) :=
  maskSet_full (c := c) ▸ dismantles_of_checkDismantle hups l _ t h

/-- **Soundness of the core check.** -/
theorem hasNoBeatPointIn_of_coreCheck {ups : List ℕ} (hups : c.upsOK ups = true) {t : ℕ}
    (h : c.coreCheck ups t = true) : HasNoBeatPointIn (c.maskSet t) := by
  have hlen : ups.length = c.n := by
    simp only [upsOK, Bool.and_eq_true, Nat.beq_eq] at hups
    exact hups.1
  intro x hx hbeat
  have hxt : t.testBit x.val = true := mem_maskSet.mp hx
  have hcx := (allIdx_points (P := fun x : c.Space ↦ t.testBit x.val = true →
      c.noTopIn (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)) = true ∧
      noBottomIn ups (Nat.xor (Nat.land (ups.getD x.val 0) t) (2 ^ x.val)) = true)
    fun x ↦ by
      simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
        Bool.and_eq_true]
      cases t.testBit x.val <;> simp).mp h x hxt
  rcases hbeat with ⟨-, y, hy, hyx, hmax⟩ | ⟨-, y, hy, hxy, hmin⟩
  · have hn := hcx.1
    rw [noTopIn, allIdx_points (P := fun y : c.Space ↦
        (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)).testBit y.val = true →
        subMask (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)) (c.row y.val) = false)
      fun y ↦ by
        simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true]
        cases (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)).testBit y.val <;> simp] at hn
    have hD (z : c.Space) :
        (Nat.xor (Nat.land (c.row x.val) t) (2 ^ x.val)).testBit z.val = true ↔
          z ∈ c.maskSet t ∧ z < x := by
      rw [testBit_land_xor (c.wf_spec x.lt).1 hxt, mem_maskSet, lt_iff_le_and_ne]
      simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
        decide_eq_false_iff_not]
      constructor
      · rintro ⟨⟨hzx, hzt⟩, hne⟩
        exact ⟨hzt, hzx, fun he ↦ hne (by rw [he])⟩
      · rintro ⟨hzt, hzx, hne⟩
        exact ⟨⟨hzx, hzt⟩, fun he ↦ hne (Space.ext he.symm)⟩
    have := hn y ((hD y).mpr ⟨hy, hyx⟩)
    rw [← Bool.not_eq_true, subMask_eq_true] at this
    refine this fun j hj ↦ ?_
    have hjn : j < c.n := by
      rw [testBit_land_xor (c.wf_spec x.lt).1 hxt] at hj
      simp only [Bool.and_eq_true] at hj
      exact c.lt_of_testBit_row hj.1.1
    exact hmax ⟨j, hjn⟩ ((hD ⟨j, hjn⟩).mp hj).1 ((hD ⟨j, hjn⟩).mp hj).2
  · have hn := hcx.2
    have hxx : (ups.getD x.val 0).testBit x.val = true :=
      (testBit_getD_of_upsOK hups x).mpr ⟨x.lt, le_rfl⟩
    rw [noBottomIn, allIdx_eq_true] at hn
    have hU (z : c.Space) :
        (Nat.xor (Nat.land (ups.getD x.val 0) t) (2 ^ x.val)).testBit z.val = true ↔
          z ∈ c.maskSet t ∧ x < z := by
      rw [testBit_land_xor hxx hxt, mem_maskSet, lt_iff_le_and_ne, getD_of_upsOK hups]
      simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
        decide_eq_false_iff_not, testBit_up_iff_le]
      constructor
      · rintro ⟨⟨hxz, hzt⟩, hne⟩
        exact ⟨hzt, hxz, fun he ↦ hne (by rw [he])⟩
      · rintro ⟨hzt, hxz, hne⟩
        exact ⟨⟨hxz, hzt⟩, fun he ↦ hne (Space.ext he)⟩
    have hyl : y.val < ups.length := hlen ▸ y.lt
    have := hn y.val hyl
    rw [Nat.zero_add, ← List.getD_eq_getElem _ 0 hyl] at this
    simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at this
    rcases this with h1 | h1
    · rw [(hU y).mpr ⟨hy, hxy⟩] at h1
      exact Bool.false_ne_true h1.symm
    · rw [← Bool.not_eq_true, subMask_eq_true] at h1
      refine h1 fun j hj ↦ ?_
      have hjn : j < c.n := by
        rw [testBit_land_xor hxx hxt] at hj
        simp only [Bool.and_eq_true] at hj
        exact ((testBit_getD_of_upsOK hups x).mp hj.1.1).1
      rw [testBit_getD_of_upsOK hups y]
      exact ⟨hjn, hmin ⟨j, hjn⟩ ((hU ⟨j, hjn⟩).mp hj).1 ((hU ⟨j, hjn⟩).mp hj).2⟩

theorem isolated_iff {ups : List ℕ} (hups : c.upsOK ups = true) (t : ℕ) (q : c.Space) :
    c.isolated ups t q.val = true ↔ IsIsolatedIn (c.maskSet t) q := by
  simp only [isolated, Bool.and_eq_true, bit_eq_testBit, Nat.beq_eq, IsIsolatedIn, mem_maskSet]
  have hrow (j : ℕ) : (Nat.land (c.row q.val) t).testBit j = true ↔
      ∃ hj : j < c.n, (⟨j, hj⟩ : c.Space) ≤ q ∧ t.testBit j = true := by
    change (c.row q.val &&& t).testBit j = true ↔ _
    rw [Nat.testBit_land, Bool.and_eq_true, testBit_row_iff]
    exact ⟨fun ⟨⟨hj, h⟩, h'⟩ ↦ ⟨hj, h, h'⟩, fun ⟨hj, h, h'⟩ ↦ ⟨⟨hj, h⟩, h'⟩⟩
  have hup (j : ℕ) : (Nat.land (ups.getD q.val 0) t).testBit j = true ↔
      ∃ hj : j < c.n, q ≤ (⟨j, hj⟩ : c.Space) ∧ t.testBit j = true := by
    change (ups.getD q.val 0 &&& t).testBit j = true ↔ _
    rw [Nat.testBit_land, Bool.and_eq_true, testBit_getD_of_upsOK hups]
    exact ⟨fun ⟨⟨hj, h⟩, h'⟩ ↦ ⟨hj, h, h'⟩, fun ⟨hj, h, h'⟩ ↦ ⟨⟨hj, h⟩, h'⟩⟩
  constructor
  · rintro ⟨⟨hq, hd⟩, hu⟩
    refine ⟨hq, fun z hz hc ↦ ?_⟩
    rcases hc with hc | hc
    · have := (hrow z.val).mpr ⟨z.lt, hc, hz⟩
      rw [hd, Nat.testBit_two_pow, decide_eq_true_eq] at this
      exact Space.ext this.symm
    · have := (hup z.val).mpr ⟨z.lt, hc, hz⟩
      rw [hu, Nat.testBit_two_pow, decide_eq_true_eq] at this
      exact Space.ext this.symm
  · rintro ⟨hq, h⟩
    refine ⟨⟨hq, Nat.eq_of_testBit_eq fun j ↦ ?_⟩, Nat.eq_of_testBit_eq fun j ↦ ?_⟩
    · rw [Nat.testBit_two_pow]
      by_cases hj : (Nat.land (c.row q.val) t).testBit j = true
      · obtain ⟨hjn, hle, hjt⟩ := (hrow j).mp hj
        have := h ⟨j, hjn⟩ hjt (Or.inl hle)
        rw [hj, show q.val = j from congrArg Space.val this.symm]
        simp
      · rw [Bool.not_eq_true] at hj
        rw [hj]
        symm
        rw [decide_eq_false_iff_not]
        rintro rfl
        exact absurd ((hrow q.val).mpr ⟨q.lt, le_rfl, hq⟩) (by rw [hj]; decide)
    · rw [Nat.testBit_two_pow]
      by_cases hj : (Nat.land (ups.getD q.val 0) t).testBit j = true
      · obtain ⟨hjn, hle, hjt⟩ := (hup j).mp hj
        have := h ⟨j, hjn⟩ hjt (Or.inr hle)
        rw [hj, show q.val = j from congrArg Space.val this.symm]
        simp
      · rw [Bool.not_eq_true] at hj
        rw [hj]
        symm
        rw [decide_eq_false_iff_not]
        rintro rfl
        exact absurd ((hup q.val).mpr ⟨q.lt, le_rfl, hq⟩) (by rw [hj]; decide)

/-- An order isomorphism from a checked embedding. -/
theorem exists_equiv_of_embedCheck {k : Code} {emb : List ℕ} {t : ℕ}
    (h : c.embedCheck k emb t = true) :
    ∃ e : k.Space ≃ c.maskSet t, ∀ a b, e a ≤ e b ↔ a ≤ b := by
  simp only [embedCheck, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨⟨⟨⟨hlen, hlt⟩, hor⟩, hnd⟩, hord⟩ := h
  have hlt' (i : ℕ) (hi : i < emb.length) : emb[i] < c.n := by
    have := allIdx_eq_true.mp hlt i hi
    simpa using this
  have hmem (a : k.Space) : (emb.getD a.val 0) < c.n ∧
      t.testBit (emb.getD a.val 0) = true := by
    have ha : a.val < emb.length := hlen ▸ a.lt
    rw [List.getD_eq_getElem _ _ ha]
    refine ⟨hlt' _ ha, ?_⟩
    rw [← hor, testBit_orIdx]
    exact ⟨a.val, ha, by simp⟩
  let f : k.Space → c.maskSet t := fun a ↦
    ⟨⟨emb.getD a.val 0, (hmem a).1⟩, mem_maskSet.mpr (hmem a).2⟩
  have hf (a b : k.Space) : f a ≤ f b ↔ a ≤ b := by
    change (c.row (emb.getD b.val 0)).testBit (emb.getD a.val 0) = true ↔
      (k.row b.val).testBit a.val = true
    have hb := allIdx_eq_true.mp hord b.val b.lt
    rw [Nat.zero_add, ← k.row_eq_getElem b.lt] at hb
    have ha : a.val < emb.length := hlen ▸ a.lt
    have := allIdx_eq_true.mp hb a.val ha
    rw [Nat.zero_add, beq_iff_eq, bit_eq_testBit, bit_eq_testBit,
      ← List.getD_eq_getElem _ 0 ha] at this
    rw [this]
  have hinj : Function.Injective f := by
    intro a b hab
    have hv : emb.getD a.val 0 = emb.getD b.val 0 := congrArg (fun x ↦ x.val.val) hab
    have ha : a.val < emb.length := hlen ▸ a.lt
    have hb : b.val < emb.length := hlen ▸ b.lt
    have := allIdx_eq_true.mp (allIdx_eq_true.mp hnd a.val ha) b.val hb
    simp only [Nat.zero_add, Bool.or_eq_true, Nat.beq_eq, Bool.not_eq_eq_eq_not,
      Bool.not_true] at this
    rcases this with h | h
    · exact Space.ext h
    · rw [List.getD_eq_getElem _ _ ha, List.getD_eq_getElem _ _ hb] at hv
      rw [hv] at h
      simp at h
  have hsurj : Function.Surjective f := by
    rintro ⟨x, hx⟩
    have := mem_maskSet.mp hx
    rw [← hor, testBit_orIdx] at this
    obtain ⟨i, hi, hb⟩ := this
    rw [Nat.testBit_two_pow, decide_eq_true_eq] at hb
    refine ⟨⟨i, hlen ▸ hi⟩, Subtype.ext (Space.ext ?_)⟩
    change emb.getD i 0 = x.val
    rw [List.getD_eq_getElem _ _ hi, hb]
  exact ⟨Equiv.ofBijective f ⟨hinj, hsurj⟩, hf⟩

/-- **The fixed-point property from a dismantling onto a matched code.** -/
theorem fixedPointProperty_of_core {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {t : ℕ} (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    {k : Code} {emb : List ℕ} (he : c.embedCheck k emb t = true)
    (hk : OrderFixedPointProperty k.Space) : FixedPointProperty c.Space := by
  rw [fixedPointProperty_iff_of_dismantles (dismantles_univ hups hd)]
  obtain ⟨e, he⟩ := exists_equiv_of_embedCheck he
  exact orderFixedPointProperty_of_equiv e he hk

/-- **The fixed-point property from a dismantling onto a point.** -/
theorem fixedPointProperty_of_dismantle_point {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {q : ℕ} (hq : q < c.n)
    (hd : c.checkDismantle ups (2 ^ c.n - 1) l (2 ^ q) = true) : FixedPointProperty c.Space := by
  have := dismantles_univ hups hd
  rw [show q = (⟨q, hq⟩ : c.Space).val from rfl, maskSet_two_pow] at this
  exact fixedPointProperty_of_dismantles this

/-- **An H-space structure from a dismantling onto a set with an isolated point.** -/
theorem admitsHSpaceStructure_of_check {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {t q : ℕ} (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    (hq : c.isolated ups t q = true) : AdmitsHSpaceStructure c.Space := by
  have hqn : q < c.n := by
    simp only [isolated, Bool.and_eq_true, Nat.beq_eq] at hq
    have := congrArg (fun m ↦ m.testBit q) hq.1.2
    simp only [Nat.testBit_two_pow_self] at this
    change (c.row q &&& t).testBit q = true at this
    rw [Nat.testBit_land, Bool.and_eq_true] at this
    exact lt_of_bit_row this.1
  exact admitsHSpaceStructure_of_isIsolatedIn (dismantles_univ hups hd)
    ((isolated_iff hups t ⟨q, hqn⟩).mp hq)

/-- **No H-space structure from a dismantling onto a core without isolated points.** -/
theorem not_admitsHSpaceStructure_of_check {ups : List ℕ} (hups : c.upsOK ups = true)
    {l : List (ℕ × ℕ)} {t : ℕ} (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    (hc : c.coreCheck ups t = true) (hn : c.noIsolated ups t = true) :
    ¬AdmitsHSpaceStructure c.Space := by
  refine not_admitsHSpaceStructure_of_dismantles (dismantles_univ hups hd)
    (hasNoBeatPointIn_of_coreCheck hups hc) fun q _ hq ↦ ?_
  rw [noIsolated, allIdx_points (P := fun q : c.Space ↦ c.isolated ups t q.val = false)
    fun q ↦ by simp] at hn
  rw [← isolated_iff hups, hn q] at hq
  exact Bool.false_ne_true hq

end Code

end TopologyByExample.FinitePoset
