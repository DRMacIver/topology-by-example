/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicRationals.Basic
public import TopologyByExample.Theorems.SparseTwin006

/-!
# Single choices in the lexicographic rational power

A closed set missing the eventually zero strings has size at most the
continuum, because each of its points is its least element in some cylinder
and so is determined by a countable prefix. Under CH we can first cover the
eventually zero strings and then the remaining closed set, using just one
member of each given cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.LexicographicRationals

open SelectionPrinciples

private theorem least_in_cylinder {K : Set Space} (hK : IsClosed K)
    (he : ∀ x a, truncate x a ∉ K) (x : K) :
    ∃ a, ∀ y ∈ K, y ∈ cylinder x.val a → x.val ≤ y := by
  by_contra! h
  have hit (b : Index) : ∃ i > b, (left x.val i ∩ K).Nonempty := by
    obtain ⟨c, hc⟩ := exists_gt b
    obtain ⟨y, hy, hs, i, hi, hlt⟩ := h c
    have hci : c ≤ i := le_of_not_gt fun h' ↦ hlt.ne (hs _ h')
    exact ⟨i, hc.trans_le hci, y, ⟨hi, hlt⟩, hy⟩
  choose jump hj hh using hit
  let a : ℕ → Index := Nat.rec (Classical.arbitrary Index) fun _ b ↦ jump b
  have ha : StrictMono (fun n ↦ a (n+1)) := strictMono_nat_of_lt_succ fun n ↦ hj (a (n+1))
  obtain ⟨b, hb⟩ := left_limit x.val ha
  obtain ⟨n, hn⟩ := hb _ (hK.isOpen_compl.mem_nhds (he x.val b))
  obtain ⟨y, hy, hy'⟩ := hh (a n)
  exact hn hy hy'

private abbrev Code := Index × (ℕ → ℚ≥0)

private def number (a : Index) : Iio a ↪ ℕ := by
  letI := Encodable.ofCountable (Iio a)
  exact ⟨Encodable.encode, Encodable.encode_injective⟩

private def code (x : Space) (a : Index) : Code :=
  (a, Function.extend (number a) (fun i ↦ x i.val) (fun _ ↦ 0))

private def decode (c : Code) : Space :=
  toLex fun i ↦ if hi : i < c.1 then c.2 (number _ ⟨i, hi⟩) else 0

private theorem decode_code (x : Space) (a : Index) :
    decode (code x a) = truncate x a := by
  refine ofLex.injective (funext fun i ↦ ?_)
  by_cases hi : i < a
  · simpa [decode, code, truncate, hi] using! (number a).injective.extend_apply
      (fun j : Iio a ↦ x j.val) (fun _ ↦ 0) ⟨i, hi⟩
  simp [decode, code, truncate, hi]

private theorem embed_remainder {K : Set Space} (hK : IsClosed K)
    (he : ∀ x a, truncate x a ∉ K) : Nonempty (K ↪ Code) := by
  classical
  choose a ha using least_in_cylinder hK he
  refine ⟨⟨fun x ↦ code x.val (a x), fun x y h ↦ Subtype.ext ?_⟩⟩
  have hxy : a x = a y := congrArg Prod.fst h
  have eq : truncate x.val (a x) = truncate y.val (a y) :=
    (decode_code _ _).symm.trans ((congrArg decode h).trans (decode_code _ _))
  have agree (i) (hi : i < a x) : x.val i = y.val i := by
    have hi' := hi.trans_eq hxy
    simpa [truncate, hi, hi'] using congrArg (fun z : Space ↦ z i) eq
  exact le_antisymm (ha x y.val y.property fun i hi ↦ (agree i hi).symm)
    (ha y x.val x.property fun i hi ↦ agree i (hi.trans_eq hxy.symm))

/-- Under CH one member from each of ω₁ open covers suffices to cover the
lexicographic power of the nonnegative rationals. -/
theorem select (ch : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (U : Index → Set (Set Space)) (ho : ∀ i, U i ∈ openCovers Space) :
    ∃ V : Index → Set Space, (∀ i, V i ∈ U i) ∧ ⋃ i, V i = Set.univ := by
  classical
  obtain ⟨e⟩ : Nonempty (Code ⊕ Code ≃ Index) := Cardinal.eq.mp (by
    simp only [Code, Index, OrdinalCombinatorics.OmegaOne, mk_sum, mk_prod, mk_arrow,
      lift_id, mk_nat, mk_eq_aleph0 ℚ≥0, aleph0_power_aleph0, ch, RudinDowker.cardinal_index,
      Nat.cast_zero, zero_add, aleph_mul_aleph, aleph_add_aleph, max_self])
  choose V hv hm using fun i x ↦ (ho i).covers x
  let W (c : Code) := V (e (.inl c)) (decode c)
  have hw (c) : IsOpen (W c) := (ho _).isOpen _ (hv _ _)
  let K := (⋃ c, W c)ᶜ
  have he (x a) : truncate x a ∉ K := by
    rw [← decode_code]
    exact fun hn ↦ hn (mem_iUnion.mpr ⟨code x a, hm _ _⟩)
  obtain ⟨d⟩ := embed_remainder (isOpen_iUnion hw).isClosed_compl he
  let g := Function.extend d (fun x : K ↦ x.val) decode
  let f : Code ⊕ Code → Space := Sum.elim decode g
  refine ⟨fun i ↦ V i (f (e.symm i)), fun _ ↦ hv _ _, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases h : x ∈ ⋃ c, W c
  · obtain ⟨c, hc⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨e (.inl c), by simpa [f, W] using hc⟩
  let c := d ⟨x, h⟩
  have hg : g c = x := d.injective.extend_apply _ _ _
  exact mem_iUnion.mpr ⟨e (.inr c), by simpa [f, hg] using hm (e (.inr c)) x⟩

end TopologyByExample.LexicographicRationals
