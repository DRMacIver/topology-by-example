/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Coding countably many coordinate values

There are continuum many points and two to the continuum many coordinates. The codes use
countable traces as in the constructions of Rudin and Balogh. Base coordinates use their
own names to keep the set of nonzero base values countable at each point.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- Points in their auxiliary well-order. -/
abbrev Pt := continuum.{0}.ord.ToType

/-- Coordinates in order of construction. -/
abbrev Idx := ((2 : Cardinal.{0}) ^ 𝔠).ord.ToType

/-- Real and discrete components of a coordinate. -/
abbrev Value := ℝ × Option Pt

/-- The three kinds of late requirements, for zero sets, discrete families and closures. -/
abbrev Task := Set Pt ⊕ (Pt → Option Pt) ⊕ Set Pt

/-- The underlying set has size continuum. -/
theorem sizePt : #Pt = 𝔠 := mk_ord_toType _

/-- There are two to the continuum many coordinates. -/
theorem sizeIdx : #Idx = 2 ^ 𝔠 := mk_ord_toType _

instance : Nonempty Pt := Cardinal.mk_ne_zero_iff.mp (by rw [sizePt]; exact continuum_ne_zero)

/-- Any countable set of points omits a point. -/
theorem manyPt (C : Set Pt) (hc : C.Countable) : ∃ x, x ∉ C := by
  by_contra! h
  rw [eq_univ_of_forall h] at hc
  have hsmall := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [mk_univ, sizePt] at hsmall
  exact aleph0_lt_continuum.not_ge hsmall

private theorem big : ℵ₀ ≤ 2 ^ (𝔠 : Cardinal.{0}) :=
  aleph0_le_continuum.trans (cantor _).le

/-- A listing with each late requirement repeated on a cofinal set. -/
def listing : Idx ≃ Pt ⊕ Idx × Task := Classical.choice (Cardinal.eq.mp (by
  have h : (𝔠 : Cardinal.{0}) ^ 𝔠 = 2 ^ 𝔠 := by
    calc
      _ = (2 ^ ℵ₀ : Cardinal) ^ 𝔠 := by rw [two_power_aleph0]
      _ = _ := by rw [← power_mul, aleph0_mul_continuum]
  simp only [Task, mk_sum, mk_prod, mk_set, mk_arrow, mk_option, lift_id, sizePt, sizeIdx,
    add_one_eq aleph0_le_continuum, h, add_eq_self big, mul_eq_self big,
    add_eq_right big (cantor (𝔠 : Cardinal)).le]))

/-- Base coordinate with name x. -/
def b (x : Pt) : Idx := listing.symm (.inl x)

/-- Distinct base names request distinct coordinates. -/
theorem b_inj : Injective b := listing.symm.injective.comp Sum.inl_injective

/-- Reading the request at a base coordinate recovers its name. -/
@[simp] theorem listing_b (x : Pt) : listing (b x) = .inl x := listing.apply_symm_apply _

/-- Every continuum-sized set of coordinates occurs strictly before a given task. -/
theorem later (S : Set Idx) (hs : #S ≤ 𝔠) (t : Task) :
    ∃ i j, listing i = .inr (j, t) ∧ ∀ k ∈ S, k < i := by
  have nc : ¬IsCofinal S := by
    intro h
    have h' := (Order.cof_le h).trans hs
    rw [Ordinal.cof_toType] at h'
    exact (lt_cof_ord_power aleph0_le_continuum one_lt_two).not_ge h'
  unfold IsCofinal at nc
  push Not at nc
  obtain ⟨a, ha⟩ := nc
  let f (j : Idx) := listing.symm (.inr (j, t))
  have hf : Injective f := fun j k e => (Prod.mk.inj (Sum.inr.inj (listing.symm.injective e))).1
  have ex : ∃ j, a ≤ f j := by
    by_contra! hn
    have hh : #Idx ≤ #(Iio a) := mk_le_of_injective
      (f := fun j => (⟨f j, hn j⟩ : Iio a)) fun _ _ e => hf (congrArg Subtype.val e)
    exact (mk_Iio_lt a (by rw [sizeIdx]; exact (Ordinal.type_toType _).symm)).not_ge hh
  obtain ⟨j, hj⟩ := ex
  exact ⟨f j, j, listing.apply_symm_apply _, fun k hk => (ha k hk).trans_le hj⟩

/-- A base name or the trace of a later name on a countable list. -/
abbrev Key := Pt ⊕ Set ℕ

/-- A sampling sequence and a countable table of keys and values. -/
abbrev Code := (ℕ → Pt) × (ℕ → Key) × (ℕ → Value)

/-- Each tag and table occur together at continuum many points. -/
def book : Pt ≃ Option Pt × Code × Pt := Classical.choice (Cardinal.eq.mp (by
  simp only [Code, Key, Value, mk_prod, mk_sum, mk_option, mk_arrow, mk_nat, mk_set_nat,
    mk_real, sizePt, lift_id, add_one_eq aleph0_le_continuum, continuum_add_self,
    continuum_mul_self, continuum_power_aleph0]))

/-- An independent tag for each copy of the coding space. -/
def tag (x : Pt) : Option Pt := (book x).1

/-- Name each coordinate by a different subset of the underlying set. -/
def names : Idx ≃ Set Pt := Classical.choice
  (Cardinal.eq.mp (by rw [sizeIdx, mk_set, sizePt]))

/-- Look up base coordinates directly and later coordinates by their traces. -/
def key (a : ℕ → Pt) (i : Idx) : Key :=
  match listing i with
  | .inl x => .inl x
  | .inr _ => .inr (a ⁻¹' names i)

/-- Use the table when the key occurs and the neutral value otherwise. -/
def readCode (c : Code) (i : Idx) : Value := by
  classical
  exact if key c.1 i ∈ range c.2.1 then c.2.2 (invFun c.2.1 (key c.1 i)) else (0, none)

/-- The freely prescribed value, before imposing any topological conditions. -/
def free (i : Idx) (x : Pt) : Value := readCode (book x).2.1 i

/-- Each point has only countably many nonzero free base values. -/
theorem base_countable (z : Pt) : {x | (free (b x) z).1 ≠ 0}.Countable := by
  classical
  let c := (book z).2.1
  refine ((countable_range c.2.1).preimage (f := Sum.inl) Sum.inl_injective).mono ?_
  intro x hx
  change (readCode c (b x)).1 ≠ 0 at hx
  by_contra h
  change Sum.inl x ∉ range c.2.1 at h
  simp [readCode, key, h] at hx

private theorem trace (C : Set Idx) (hc : C.Countable) :
    ∃ a : ℕ → Pt, InjOn (key a) C := by
  classical
  have diff (p : Idx × Idx) : ∃ x : Pt, (x ∈ names p.1 ↔ x ∈ names p.2) → p.1 = p.2 := by
    by_contra! h
    exact (h (Classical.arbitrary Pt)).2 (names.injective (Set.ext fun x => (h x).1))
  choose d hd using diff
  obtain ⟨a, ha⟩ := countable_iff_exists_subset_range.mp ((hc.prod hc).image d)
  refine ⟨a, fun i hi j hj he => ?_⟩
  unfold key at he
  split at he <;> split at he
  · apply listing.injective
    grind
  · contradiction
  · contradiction
  · obtain ⟨n, hn⟩ := ha (mem_image_of_mem d (mk_mem_prod hi hj))
    apply hd (i, j)
    rw [← hn]
    exact Set.ext_iff.mp (Sum.inr.inj he) n

private theorem writeCode (C : Set Idx) (hc : C.Countable) (v : Idx → Value) :
    ∃ c : Code, ∀ i ∈ C, readCode c i = v i := by
  classical
  obtain ⟨a, ha⟩ := trace C hc
  obtain ⟨u, hu⟩ := countable_iff_exists_subset_range.mp (hc.image (key a))
  let w (n : ℕ) := if h : ∃ i ∈ C, key a i = u n then v h.choose else (0, none)
  refine ⟨(a, u, w), fun i hi => ?_⟩
  have hm := hu (mem_image_of_mem (key a) hi)
  change (if key a i ∈ range u then w (invFun u (key a i)) else _) = _
  rw [ite_eq_left hm]
  have he := invFun_eq hm
  unfold w
  split
  next h => exact congrArg v (ha h.choose_spec.1 hi (h.choose_spec.2.trans he))
  next h => exact (h ⟨i, hi, he.symm⟩).elim

/-- Realize any countable list on any fibre above an arbitrary countable set of points. -/
theorem realize (C : Set Idx) (hc : C.Countable) (v : Idx → Value)
    (t : Option Pt) (S : Set Pt) (hs : S.Countable) :
    ∃ z : Pt, tag z = t ∧ (∀ x ∈ S, x < z) ∧ ∀ i ∈ C, free i z = v i := by
  obtain ⟨c, h⟩ := writeCode C hc v
  have nc : ¬IsCofinal S := by
    intro ho
    have he := (Order.cof_le ho).trans (mk_le_aleph0_iff.mpr hs.to_subtype)
    rw [Ordinal.cof_toType] at he
    exact (lt_cof_ord_power le_rfl one_lt_two).not_ge he
  unfold IsCofinal at nc
  push Not at nc
  obtain ⟨a, ha⟩ := nc
  let f (y : Pt) := book.symm (t, c, y)
  have hf : Injective f := fun _ _ e => (Prod.mk.inj (Prod.mk.inj (book.symm.injective e)).2).2
  have ex : ∃ y, a ≤ f y := by
    by_contra! hn
    have hh : #Pt ≤ #(Iio a) := mk_le_of_injective
      (f := fun y => (⟨f y, hn y⟩ : Iio a)) fun _ _ e => hf (congrArg Subtype.val e)
    exact (mk_Iio_lt a (by rw [sizePt]; exact (Ordinal.type_toType _).symm)).not_ge hh
  obtain ⟨y, hy⟩ := ex
  refine ⟨f y, by simp [tag, f], fun x hx => (ha x hx).trans_le hy, fun i hi => ?_⟩
  simpa [free, f] using h i hi

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
