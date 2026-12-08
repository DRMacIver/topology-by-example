/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Order

/-!
# Binary sequences of ordinal length: `ZFSet` functions against integer codes

The forcing library represents a binary sequence of ordinal length `α` as a `ZFSet` function
`t : α → 2` (a set of pairs), with initial segments given by `⊆`. Elsewhere such a sequence is
coded by a function `o.ToType → ℤ` taking the values `-1` and `1` below its length and `0` from
its length on. This file translates between the two codings, for lengths below a fixed ordinal
`o`, along `toZFSetOrderIso`.

## Main definitions

* `binaryCode o t`: the integer code of a `ZFSet` binary sequence `t`.
* `binaryDecode o h f`: the `ZFSet` binary sequence of length `h` whose code is `f`.

## Main results

* `binaryCode_eq_zero_iff`, `binaryCode_of_lt`: the code of a sequence of length `h` vanishes
  exactly from `h` on, and is `±1` below `h`.
* `binaryCode_binaryDecode`: decoding then coding is the identity on codes.
* `subset_iff_binaryCode`: inclusion of sequences is extension of codes.
* `eq_of_binaryCode_eq_of_lt`: two sequences of the same length with the same code are equal.
* `isFunc_sep_restrict`, `isFunc_insert_pair`, `binaryCode_insert_pair_self`: restriction to an
  initial segment and one-letter extension.
* `toZFSetOrderIso_eq_insert_of_covBy`: an immediate successor corresponds to `insert x x`.
* `card_le_aleph0_iff_countable`: a `ZFSet` has cardinality at most `ℵ₀` iff its set of elements
  is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

variable {o : Ordinal.{u}}

/-! ### Preliminaries -/

/-- The elements of the von Neumann `2` are `0` and `1`. -/
theorem mem_zfNat_two {x : ZFSet.{u}} : x ∈ zfNat.{u} 2 ↔ x = zfNat 0 ∨ x = zfNat 1 := by
  change x ∈ insert (zfNat.{u} 1) (zfNat.{u} 1) ↔ _
  rw [ZFSet.mem_insert_iff]
  change _ ∨ x ∈ insert (zfNat.{u} 0) (zfNat.{u} 0) ↔ _
  rw [ZFSet.mem_insert_iff]
  change x = zfNat 1 ∨ x = zfNat 0 ∨ x ∈ (∅ : ZFSet.{u}) ↔ _
  simp only [ZFSet.notMem_empty, or_false]
  exact or_comm

theorem zfNat_zero_ne_zfNat_one : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
  have := zfNat_injective h
  omega

/-- A `ZFSet` has cardinality at most `ℵ₀` iff its set of elements is countable. -/
theorem card_le_aleph0_iff_countable {A : ZFSet.{u}} :
    ZFSet.card A ≤ ℵ₀ ↔ (A : Set ZFSet.{u}).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  change _ ↔ #A ≤ ℵ₀
  rw [ZFSet.cardinalMk_coe_sort, Cardinal.lift_le_aleph0]

/-- The von Neumann ordinal of an immediate successor `b` of `a` is `insert x x`, where `x` is
the von Neumann ordinal of `a`. -/
theorem toZFSetOrderIso_eq_insert_of_covBy {a b : o.ToType} (h : a ⋖ b) :
    (toZFSetOrderIso o b : ZFSet.{u}) =
      insert (toZFSetOrderIso o a : ZFSet.{u}) (toZFSetOrderIso o a : ZFSet.{u}) := by
  ext x
  rw [ZFSet.mem_insert_iff, mem_toZFSetOrderIso_iff, mem_toZFSetOrderIso_iff]
  constructor
  · rintro ⟨c, hc, rfl⟩
    rcases (h.le_of_lt hc).lt_or_eq with hca | rfl
    · exact Or.inr ⟨c, hca, rfl⟩
    · exact Or.inl rfl
  · rintro (rfl | ⟨c, hc, rfl⟩)
    · exact ⟨a, h.lt, rfl⟩
    · exact ⟨c, hc.trans h.lt, rfl⟩

/-! ### Codes -/

open Classical in
/-- The integer code of a `ZFSet` binary sequence `t`: at a position of its domain, `1` if `t`
takes the value `1` there and `-1` otherwise; outside its domain, `0`. -/
def binaryCode (o : Ordinal.{u}) (t : ZFSet.{u}) (a : o.ToType) : ℤ :=
  if (toZFSetOrderIso o a : ZFSet.{u}) ∈ dom t then
    if apply t (toZFSetOrderIso o a) = zfNat 1 then 1 else -1
  else 0

variable {h k a : o.ToType} {t s : ZFSet.{u}}

open scoped Classical in
theorem binaryCode_of_lt (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (ha : a < h) :
    binaryCode o t a = if apply t (toZFSetOrderIso o a) = zfNat 1 then 1 else -1 := by
  classical
  rw [binaryCode, dom_eq_of_isFunc ht]
  exact ite_eq_left_of_eq_true _ _ (eq_true (toZFSetOrderIso_mem_iff.2 ha))

theorem binaryCode_of_le (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (ha : h ≤ a) :
    binaryCode o t a = 0 := by
  classical
  rw [binaryCode, dom_eq_of_isFunc ht]
  exact ite_eq_right_of_eq_false _ _ (eq_false fun hm => (toZFSetOrderIso_mem_iff.1 hm).not_ge ha)

/-- Below its length, the code of a sequence takes the values `-1` and `1`. -/
theorem binaryCode_eq_neg_one_or_one (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (ha : a < h) : binaryCode o t a = -1 ∨ binaryCode o t a = 1 := by
  rw [binaryCode_of_lt ht ha]
  split_ifs
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- The code of a sequence of length `h` vanishes exactly from `h` on. -/
theorem binaryCode_eq_zero_iff (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) :
    binaryCode o t a = 0 ↔ h ≤ a := by
  refine ⟨fun h0 => not_lt.1 fun ha => ?_, binaryCode_of_le ht⟩
  rcases binaryCode_eq_neg_one_or_one ht ha with h1 | h1 <;> omega

/-- Two positions of sequences with the same code carry the same value. -/
theorem apply_eq_of_binaryCode_eq (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s) (hah : a < h) (hak : a < k)
    (he : binaryCode o t a = binaryCode o s a) :
    apply t (toZFSetOrderIso o a) = apply s (toZFSetOrderIso o a) := by
  rw [binaryCode_of_lt ht hah, binaryCode_of_lt hs hak] at he
  have hvt := mem_zfNat_two.1 (apply_mem_codomain ht (toZFSetOrderIso_mem_iff.2 hah))
  have hvs := mem_zfNat_two.1 (apply_mem_codomain hs (toZFSetOrderIso_mem_iff.2 hak))
  have h01 := zfNat_zero_ne_zfNat_one.{u}
  rcases hvt with h1 | h1 <;> rcases hvs with h2 | h2 <;> rw [h1, h2] at he ⊢ <;>
    simp_all

/-- Inclusion of binary sequences is extension of their codes. -/
theorem subset_iff_binaryCode (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s) :
    t ⊆ s ↔ h ≤ k ∧ ∀ a < h, binaryCode o t a = binaryCode o s a := by
  have htf := isFunction_of_isFunc ht
  have hsf := isFunction_of_isFunc hs
  constructor
  · intro hts
    have hle : h ≤ k := by
      rw [← toZFSetOrderIso_subset_iff, ← dom_eq_of_isFunc ht, ← dom_eq_of_isFunc hs]
      intro x hx
      obtain ⟨y, hy⟩ := mem_dom.1 hx
      exact mem_dom.2 ⟨y, hts hy⟩
    refine ⟨hle, fun a ha => ?_⟩
    have hmem : (toZFSetOrderIso o a : ZFSet.{u}) ∈ dom t := by
      rw [dom_eq_of_isFunc ht]; exact toZFSetOrderIso_mem_iff.2 ha
    rw [binaryCode_of_lt ht ha, binaryCode_of_lt hs (ha.trans_le hle),
      apply_eq_of_mem hsf (hts (pair_apply_mem htf hmem))]
  · rintro ⟨hle, he⟩ p hp
    obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (ht.1 hp)
    have hx : x ∈ (toZFSetOrderIso o h : ZFSet.{u}) := (ZFSet.pair_mem_prod.1 (ht.1 hp)).1
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hx
    have hy := apply_eq_of_mem htf hp
    rw [← hy, apply_eq_of_binaryCode_eq ht hs ha (ha.trans_le hle) (he a ha)]
    refine pair_apply_mem hsf ?_
    rw [dom_eq_of_isFunc hs]
    exact toZFSetOrderIso_mem_iff.2 (ha.trans_le hle)

/-- Two binary sequences of the same length whose codes agree below that length are equal. -/
theorem eq_of_binaryCode_eq_of_lt (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) s)
    (he : ∀ a < h, binaryCode o t a = binaryCode o s a) : t = s := by
  have h1 := (subset_iff_binaryCode ht hs).2 ⟨le_rfl, he⟩
  have h2 := (subset_iff_binaryCode hs ht).2 ⟨le_rfl, fun a ha => (he a ha).symm⟩
  exact ZFSet.ext fun x => ⟨fun hx => h1 hx, fun hx => h2 hx⟩

/-- Binary sequences with the same code are equal. -/
theorem eq_of_binaryCode_eq (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hs : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) s)
    (he : binaryCode o t = binaryCode o s) : t = s := by
  have hhk : h = k := le_antisymm
    ((binaryCode_eq_zero_iff ht).1 (by rw [he]; exact binaryCode_of_le hs le_rfl))
    ((binaryCode_eq_zero_iff hs).1 (by rw [← he]; exact binaryCode_of_le ht le_rfl))
  subst hhk
  exact eq_of_binaryCode_eq_of_lt ht hs fun a _ => congrFun he a

/-! ### Decoding -/

open Classical in
/-- The `ZFSet` binary sequence of length `h` read off a code `f`: the value `1` where `f` is `1`,
and `0` elsewhere. -/
def binaryDecode (o : Ordinal.{u}) (h : o.ToType) (f : o.ToType → ℤ) : ZFSet.{u} :=
  funGraph (toZFSetOrderIso o h) fun x =>
    if f ((toZFSetOrderIso o).symm ⟨x.val, toZFSetOrderIso_subset h x.property⟩) = 1 then
      zfNat 1
    else zfNat 0

theorem isFunc_binaryDecode (h : o.ToType) (f : o.ToType → ℤ) :
    ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) (binaryDecode o h f) := by
  classical
  refine isFunc_funGraph fun x => ?_
  split_ifs
  · exact mem_zfNat_two.2 (Or.inr rfl)
  · exact mem_zfNat_two.2 (Or.inl rfl)

/-- Decoding a code that takes the values `±1` below `h` and `0` from `h` on, then coding the
result, gives the code back. -/
theorem binaryCode_binaryDecode {f : o.ToType → ℤ} (hb : ∀ a < h, f a = -1 ∨ f a = 1)
    (hz : ∀ a, h ≤ a → f a = 0) : binaryCode o (binaryDecode o h f) = f := by
  classical
  funext a
  rcases lt_or_ge a h with ha | ha
  · rw [binaryCode_of_lt (isFunc_binaryDecode h f) ha]
    unfold binaryDecode
    rw [apply_funGraph _ (toZFSetOrderIso_mem_iff.2 ha)]
    simp only [Subtype.coe_eta, OrderIso.symm_apply_apply]
    have h01 := zfNat_zero_ne_zfNat_one.{u}
    rcases hb a ha with h1 | h1 <;> simp [h1, h01]
  · rw [binaryCode_of_le (isFunc_binaryDecode h f) ha, hz a ha]

/-! ### Restriction and extension -/

/-- Restricting a binary sequence to an initial segment of its length gives a binary sequence of
that length. -/
theorem isFunc_sep_restrict (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (hk : k ≤ h) :
    ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2)
      (ZFSet.sep (fun p => ∃ γ ∈ (toZFSetOrderIso o k : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
        p = ZFSet.pair γ b) t) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨-, γ, hγ, b, hb, rfl⟩ := ZFSet.mem_sep.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨hγ, hb⟩
  · have hxh : x ∈ (toZFSetOrderIso o h : ZFSet.{u}) := toZFSetOrderIso_subset_iff.2 hk hx
    obtain ⟨y, hy, huniq⟩ := ht.2 x hxh
    have hy2 := (ZFSet.pair_mem_prod.1 (ht.1 hy)).2
    refine ⟨y, ZFSet.mem_sep.2 ⟨hy, x, hx, y, hy2, rfl⟩, fun y' hy' => ?_⟩
    exact huniq y' (ZFSet.mem_sep.1 hy').1

/-- Adding one letter at the end of a binary sequence of length `h` gives a binary sequence of
length `k`, for `k` the immediate successor of `h`. -/
theorem isFunc_insert_pair (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) (hk : h ⋖ k)
    {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2)
      (insert (ZFSet.pair (toZFSetOrderIso o h : ZFSet.{u}) c) t) := by
  rw [toZFSetOrderIso_eq_insert_of_covBy hk]
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.1 hp with rfl | hp
    · exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_insert _ _, hc⟩
    · obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (ht.1 hp)
      obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.1 (ht.1 hp)
      exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_insert_of_mem _ hx, hy⟩
  · have hnot : (toZFSetOrderIso o h : ZFSet.{u}) ∉ dom t := by
      rw [dom_eq_of_isFunc ht]; exact ZFSet.mem_irrefl _
    rcases ZFSet.mem_insert_iff.1 hx with rfl | hx
    · refine ⟨c, ZFSet.mem_insert _ _, fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.1 hy with he | hy
      · exact (ZFSet.pair_inj.1 he).2
      · exact absurd (mem_dom.2 ⟨y, hy⟩) hnot
    · obtain ⟨y, hy, huniq⟩ := ht.2 x hx
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.1 hy' with he | hy'
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.1 he
        exact absurd (mem_dom.2 ⟨y, hy⟩) hnot
      · exact huniq y' hy'

open scoped Classical in
/-- The letter added at the end of a binary sequence is read off its code. -/
theorem binaryCode_insert_pair_self (ht : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t)
    (hk : h ⋖ k) {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
    binaryCode o (insert (ZFSet.pair (toZFSetOrderIso o h : ZFSet.{u}) c) t) h =
      if c = zfNat 1 then 1 else -1 := by
  have hs := isFunc_insert_pair ht hk hc
  rw [binaryCode_of_lt hs hk.lt,
    apply_eq_of_mem (isFunction_of_isFunc hs) (ZFSet.mem_insert _ _)]

end TopologyByExample.Forcing
