/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderExtra
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Ordinal spaces of finite Cantor–Bendixson rank

The nonzero multiples of `ω ^ n` belong to the `n`-th derived set. An ordinal space of finite rank
is therefore an ordinal at most some `ω ^ n`, so it is countable. Each of its nonzero points is
`β + ω ^ i` for some `i < n`, and exchanging two clopen intervals moves the point `ω ^ i` to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal Ordinal

namespace TopologyByExample

universe u

namespace OrdinalRank

variable {X : Type u} [TopologicalSpace X]

section
variable [LinearOrder X] [WellFoundedLT X]

/-- The ordinal position of a point of a well order. -/
private noncomputable def pos (x : X) : Ordinal.{u} := typein ((· < ·) : X → X → Prop) x

omit [TopologicalSpace X] in
private theorem pos_lt {x y : X} : pos x < pos y ↔ x < y :=
  typein_lt_typein ((· < ·) : X → X → Prop)
omit [TopologicalSpace X] in
private theorem pos_le {x y : X} : pos x ≤ pos y ↔ x ≤ y :=
  (typein_le_typein ((· < ·) : X → X → Prop)).trans not_lt
omit [TopologicalSpace X] in
private theorem pos_inj : Function.Injective (pos (X := X)) :=
  typein_injective ((· < ·) : X → X → Prop)
omit [TopologicalSpace X] in
private theorem exists_pos {o : Ordinal.{u}} {x : X} (h : o ≤ pos x) : ∃ y : X, pos y = o :=
  typein_surj ((· < ·) : X → X → Prop) (h.trans_lt (typein_lt_type _ x))

variable [OrderTopology X]

private theorem mem_iter (n : ℕ) : ∀ (x : X) (k : Ordinal.{u}), k ≠ 0 → pos x = ω ^ n * k →
    x ∈ cbDerivedSetIter n (Set.univ : Set X) := by
  induction n with
  | zero => exact fun _ _ _ _ ↦ mem_univ _
  | succ n ih =>
    intro x k hk hx
    rw [pow_succ, mul_assoc] at hx
    have hl : Order.IsSuccLimit (ω * k) :=
      isSuccLimit_mul_left isSuccLimit_omega0 (pos_iff_ne_zero.mpr hk)
    refine ⟨ih x (ω * k) (mul_ne_zero omega0_ne_zero hk) hx, ?_⟩
    rw [mem_closure_iff_nhds]
    intro U hU
    have hp : ∃ a, a < x := by
      obtain ⟨y, hy⟩ := exists_pos (x := x) (zero_le (a := pos x))
      refine ⟨y, pos_lt.mp ?_⟩
      rw [hy, hx]
      exact pos_iff_ne_zero.mpr
        (mul_ne_zero (pow_ne_zero _ omega0_ne_zero) (mul_ne_zero omega0_ne_zero hk))
    obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds hU hp
    have hlt := pos_lt.mpr ha
    rw [hx, lt_mul_iff_of_isSuccLimit hl] at hlt
    obtain ⟨c, hc, hac⟩ := hlt
    have hcx : ω ^ n * c < pos x := by
      rw [hx]
      exact mul_lt_mul_of_pos_left hc (pos_iff_ne_zero.mpr (pow_ne_zero _ omega0_ne_zero))
    obtain ⟨y, hy⟩ := exists_pos hcx.le
    have hyx : y < x := pos_lt.mp (hy ▸ hcx)
    have hc0 : c ≠ 0 := by
      rintro rfl
      simp at hac
    exact ⟨y, hs ⟨pos_lt.mp (hy ▸ hac), hyx.le⟩, ih y c hc0 hy, hyx.ne⟩

private theorem pos_lt_pow {n : ℕ} (hn : cbDerivedSetIter n (Set.univ : Set X) = ∅) (x : X) :
    pos x < ω ^ n := by
  by_contra! h
  obtain ⟨y, hy⟩ := exists_pos h
  have := mem_iter n y 1 one_ne_zero (by rw [hy, mul_one])
  simp [hn] at this

private theorem countable_of_rank {n : ℕ} (hn : cbDerivedSetIter n (Set.univ : Set X) = ∅) :
    Countable X := by
  have hc : (Iio ((ω : Ordinal.{u}) ^ n)).Countable := by
    rw [← le_aleph0_iff_set_countable, cardinalMk_Iio, ← lift_aleph0.{u+1, u}, Cardinal.lift_le,
      ← opow_natCast]
    refine (card_opow_le _ _).trans ?_
    simp [natCast_le_aleph0]
  have := hc.to_subtype
  exact Function.Injective.countable (f := fun x : X ↦ (⟨pos x, pos_lt_pow hn x⟩ : Iio _))
    fun a b h ↦ pos_inj (congrArg Subtype.val h)
end

private theorem last_exponent (o : Ordinal.{u}) (ho : o ≠ 0) :
    ∃ β i : Ordinal.{u}, o = β + ω ^ i := by
  induction o using WellFoundedLT.induction with
  | ind o ih =>
    have hd := Ordinal.div_add_mod o (ω ^ log ω o)
    by_cases hr : o % ω ^ log ω o = 0
    · obtain ⟨m, hm⟩ := lt_omega0.mp (div_opow_log_lt o one_lt_omega0)
      rw [hr, add_zero, hm] at hd
      cases m with
      | zero => simp at hd; exact absurd hd.symm ho
      | succ m => exact ⟨ω ^ log ω o * m, log ω o,
          hd.symm.trans (by push_cast; rw [mul_add, mul_one])⟩
    · obtain ⟨β, i, h⟩ := ih _ (mod_opow_log_lt_self ω ho) hr
      exact ⟨ω ^ log ω o * (o / ω ^ log ω o) + β, i, by rw [add_assoc, ← h, hd]⟩

private theorem swap {A B : Set X} (hA : IsClopen A) (hB : IsClopen B) (hd : Disjoint A B)
    (e : A ≃ₜ B) :
    ∃ f : X ≃ₜ X, ∀ a : A, f a = e a := by
  classical
  let f (z : X) : X := if h : z ∈ A then e ⟨z, h⟩ else if h : z ∈ B then e.symm ⟨z, h⟩ else z
  have fA (a : A) : f a = e a := by simp [f]
  have fB (b : B) : f b = e.symm b := by
    have : (b : X) ∉ A := fun h ↦ disjoint_left.mp hd h b.property
    simp [f, this]
  have fC (z : X) (h : z ∉ A) (h' : z ∉ B) : f z = z := by simp [f, h, h']
  have hf : Function.Involutive f := by
    intro z
    by_cases h : z ∈ A
    · rw [show f z = _ from fA ⟨z, h⟩, fB, e.symm_apply_apply]
    by_cases h' : z ∈ B
    · rw [show f z = _ from fB ⟨z, h'⟩, fA, e.apply_symm_apply]
    · rw [fC z h h', fC z h h']
  have hc : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases h : z ∈ A
    · refine (continuousOn_iff_continuous_domRestrict.mpr ?_).continuousAt (hA.isOpen.mem_nhds h)
      exact (continuous_subtypeVal.comp e.continuous).congr fun a ↦ (fA a).symm
    by_cases h' : z ∈ B
    · refine (continuousOn_iff_continuous_domRestrict.mpr ?_).continuousAt (hB.isOpen.mem_nhds h')
      exact (continuous_subtypeVal.comp e.symm.continuous).congr fun a ↦ (fB a).symm
    · refine continuousAt_id.congr ?_
      filter_upwards [hA.compl.isOpen.mem_nhds h, hB.compl.isOpen.mem_nhds h'] with y h1 h2
      exact (fC y h1 h2).symm
  exact ⟨⟨hf.toPerm f, hc, hc⟩, fA⟩

private theorem move [LinearOrder X] [WellFoundedLT X] [OrderTopology X] {x y b m : X}
    (hm : pos m = 0) (hyb : y ≤ b) (hy : m < y) (hx : pos x = pos b + pos y) :
    ∃ f : X ≃ₜ X, f y = x := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  have clop (a c : X) : IsClopen (Ioc a c) := ⟨by
    have : IsClosed (Iic a)ᶜ := (SuccOrder.isOpen_Iic (a := a)).isClosed_compl
    convert this.inter (isClosed_Iic (a := c)) using 1
    ext; simp, SuccOrder.isOpen_Ioc⟩
  have hbx : b < x := by
    rw [← pos_lt, hx]
    exact lt_add_of_pos_right _ (hm ▸ pos_lt.mpr hy)
  have hg (z : Ioc m y) : ∃ w : Ioc b x, pos w.val = pos b + pos z.val := by
    have hz : pos b + pos z.val ≤ pos x := hx ▸ add_le_add_right (pos_le.mpr z.property.2) _
    obtain ⟨w, hw⟩ := exists_pos hz
    refine ⟨⟨w, pos_lt.mp ?_, pos_le.mp (hw ▸ hz)⟩, hw⟩
    rw [hw]; exact lt_add_of_pos_right _ (hm ▸ pos_lt.mpr z.property.1)
  choose g hg using hg
  have hmono : StrictMono g := fun u v h ↦ by
    change (g u).val < (g v).val
    rw [← pos_lt, hg, hg]
    exact (add_lt_add_iff_left _).mpr (pos_lt.mpr h)
  have hsurj : Function.Surjective g := by
    intro w
    have h1 : pos b + (pos w.val - pos b) = pos w.val :=
      Ordinal.add_sub_cancel_of_le (pos_le.mpr w.property.1.le)
    have h2 : pos w.val - pos b ≤ pos y := by
      exact Ordinal.sub_le.mpr ((pos_le.mpr w.property.2).trans_eq hx)
    obtain ⟨z, hz⟩ := exists_pos h2
    refine ⟨⟨z, pos_lt.mp ?_, pos_le.mp (hz ▸ h2)⟩, Subtype.ext (pos_inj ?_)⟩
    · rw [hm, hz, pos_iff_ne_zero]
      intro h0
      rw [h0, add_zero] at h1
      exact (pos_lt.mpr w.property.1).ne h1
    · rw [hg, hz, h1]
  have hd : Disjoint (Ioc m y) (Ioc b x) :=
    disjoint_left.mpr fun z h h' ↦ (h.2.trans hyb).not_gt h'.1
  obtain ⟨f, hf⟩ := swap (clop m y) (clop b x) hd (hmono.orderIsoOfSurjective g hsurj).toHomeomorph
  refine ⟨f, (hf ⟨y, hy, le_rfl⟩).trans (pos_inj ?_)⟩
  exact (hg ⟨y, hy, le_rfl⟩).trans hx.symm

private theorem reps [LinearOrder X] [WellFoundedLT X] [OrderTopology X] {n : ℕ}
    (hn : cbDerivedSetIter n (Set.univ : Set X) = ∅) :
    ∃ s : Set X, s.Finite ∧ ∀ x, ∃ y ∈ s, ∃ f : X ≃ₜ X, f y = x := by
  refine ⟨{x | pos x = 0 ∨ ∃ i < n, pos x = ω ^ i}, ?_, fun x ↦ ?_⟩
  · refine Finite.subset (((finite_singleton (0 : Ordinal.{u})).union
      ((finite_Iio n).image fun i ↦ (ω : Ordinal.{u}) ^ i)).preimage pos_inj.injOn) ?_
    rintro x (h | ⟨i, hi, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨i, hi, h.symm⟩
  by_cases h0 : pos x = 0
  · exact ⟨x, Or.inl h0, Homeomorph.refl X, rfl⟩
  obtain ⟨β, i, h⟩ := last_exponent (pos x) h0
  have hi : ω ^ i ≤ pos x := h ▸ le_add_self
  have hin : i < (n : Ordinal.{u}) := (opow_lt_opow_iff_right one_lt_omega0).mp
    ((hi.trans_lt (pos_lt_pow hn x)).trans_eq (opow_natCast _ _).symm)
  obtain ⟨j, rfl⟩ := lt_omega0.mp (hin.trans (natCast_lt_omega0 n))
  have hj : j < n := by exact_mod_cast hin
  obtain ⟨y, hy⟩ := exists_pos hi
  refine ⟨y, Or.inr ⟨j, hj, by rw [hy, opow_natCast]⟩, ?_⟩
  by_cases hb : β < ω ^ (j : Ordinal.{u})
  · refine ⟨Homeomorph.refl X, pos_inj ?_⟩
    change pos y = pos x
    rw [hy, h, add_omega0_opow hb]
  · obtain ⟨b, hb'⟩ := exists_pos (x := x) (o := β) (h ▸ le_self_add)
    obtain ⟨m, hm⟩ := exists_pos (x := x) (zero_le (a := pos x))
    refine move hm (b := b) (pos_le.mp ?_) (pos_lt.mp ?_) ?_
    · rw [hy, hb']; exact not_lt.mp hb
    · rw [hm, hy]; exact opow_pos _ omega0_pos
    · rw [hb', hy, h]

end OrdinalRank

namespace OrdinalTopologySpace

variable {X : Type u} [TopologicalSpace X]

/-- An ordinal space of finite Cantor–Bendixson rank is countable. -/
theorem countable_of_finite_rank [h : OrdinalTopologySpace X]
    [hr : FiniteCantorBendixsonRankSpace X] : Countable X := by
  obtain ⟨_, _, _⟩ := h.out
  obtain ⟨_, hn⟩ := hr.exists_cbDerivedSetIter_eq_empty
  exact OrdinalRank.countable_of_rank hn

/-- An ordinal space of finite Cantor–Bendixson rank has finitely many orbits. -/
theorem finitelyManyOrbits_of_finite_rank [h : OrdinalTopologySpace X]
    [hr : FiniteCantorBendixsonRankSpace X] : FinitelyManyOrbitsSpace X := by
  obtain ⟨_, _, _⟩ := h.out
  obtain ⟨_, hn⟩ := hr.exists_cbDerivedSetIter_eq_empty
  exact finitelyManyOrbitsSpace_iff_exists_finite_set.mpr (OrdinalRank.reps hn)

end OrdinalTopologySpace

end TopologyByExample
