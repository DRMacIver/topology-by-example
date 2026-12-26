/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Order
public import Mathlib.Order.CompleteLattice.PiLex
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Theorems.SparseTwin006

/-!
# Selecting from ω₁ open covers of the lexicographic binary cube

A closed subset avoiding the eventually constant sequences is finite.
Indeed, each countable collection of distinct sequences has its members
distinguished by one countable initial segment. Near a sequence which
is not eventually constant that initial segment is fixed.

This construction is due to Dias and Tall, *Indestructibility of compact
spaces*, arXiv:1211.1719v2, Theorem 1.9, Corollary 3.11 and Proposition 3.14.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.LexicographicOmegaOne

open SelectionPrinciples

/-- The stages of a play of length ω₁. -/
abbrev Index := OrdinalCombinatorics.OmegaOne

/-- Binary sequences indexed by the countable ordinals, with lexicographic order. -/
def Space := Lex (Index → Bool)

instance : CompleteLinearOrder Space :=
  inferInstanceAs (CompleteLinearOrder (Lex (Index → Bool)))

instance : TopologicalSpace Space := Preorder.topology _

instance : OrderTopology Space := ⟨rfl⟩

instance : CompactSpace Space := inferInstance

instance : T2Space Space := inferInstance

/-- Replace every bit from a given stage onwards by a constant. -/
def endpoint (x : Space) (a : Index) (b : Bool) : Space :=
  toLex fun i ↦ if i < a then x i else b

private theorem between {x : Space} {a : Index} (hl : x ≠ endpoint x a false)
    (hr : x ≠ endpoint x a true) :
    x ∈ Ioo (endpoint x a false) (endpoint x a true) := by
  constructor
  · refine lt_of_le_of_ne (not_lt.mp ?_) hl.symm
    rintro ⟨i, _, hi⟩
    change x i < if i < a then x i else false at hi
    split at hi
    · exact lt_irrefl _ hi
    · exact not_lt_bot hi
  · refine lt_of_le_of_ne (not_lt.mp ?_) hr
    rintro ⟨i, _, hi⟩
    change (if i < a then x i else true) < x i at hi
    split at hi
    · exact lt_irrefl _ hi
    · exact not_top_lt hi

private theorem fixed_before {x y : Space} {a : Index}
    (hy : y ∈ Ioo (endpoint x a false) (endpoint x a true)) :
    ∀ i < a, y i = x i := by
  obtain ⟨⟨j, hj, hj'⟩, ⟨k, hk, hk'⟩⟩ := hy
  intro i hi
  by_cases hij : i < j
  · simpa [endpoint, hi] using (hj i hij).symm
  have hja := (le_of_not_gt hij).trans_lt hi
  change (if j < a then x j else false) < y j at hj'
  rw [ite_eq_left hja] at hj'
  rcases lt_trichotomy j k with hjk | rfl | hkj
  · exact (hj'.ne (by simpa [endpoint, hja] using (hk j hjk).symm)).elim
  · change y j < (if j < a then x j else true) at hk'
    rw [ite_eq_left hja] at hk'
    exact (hj'.asymm hk').elim
  · have hka := hkj.trans hja
    change y k < (if k < a then x k else true) at hk'
    rw [ite_eq_left hka] at hk'
    exact (hk'.ne (by simpa [endpoint, hka] using (hj k hkj).symm)).elim

/-- A closed set containing no eventually constant sequence is finite. -/
theorem finite_of_avoids_endpoints {K : Set Space} (hK : IsClosed K)
    (h : ∀ x a b, endpoint x a b ∉ K) : K.Finite := by
  classical
  by_contra hi
  obtain ⟨S, hS, hc, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  have := hc.to_subtype
  have sep (x y : S) (hxy : x ≠ y) : ∃ i, x.val i ≠ y.val i := by
    apply Function.ne_iff.mp
    exact fun he ↦ hxy (Subtype.ext (ofLex.injective he))
  choose! d hd using sep
  obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable
    (countable_range (Function.uncurry d))
  let U (x : K) := Ioo (endpoint x.val a false) (endpoint x.val a true)
  have hu : K ⊆ ⋃ x, U x := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, between
    (fun he ↦ h x a false (he ▸ hx)) (fun he ↦ h x a true (he ▸ hx))⟩
  obtain ⟨F, hf⟩ := hK.isCompact.elim_finite_subcover U (fun _ ↦ isOpen_Ioo) hu
  have hs (x : K) : (S ∩ U x).Subsingleton := by
    rintro y ⟨hy, hy'⟩ z ⟨hz, hz'⟩
    let p : S := ⟨y, hy⟩
    let q : S := ⟨z, hz⟩
    have hlt : d p q < a := ha ⟨(p, q), rfl⟩
    by_contra hne
    exact hd p q (fun he ↦ hne (congrArg Subtype.val he))
      ((fixed_before hy' _ hlt).trans (fixed_before hz' _ hlt).symm)
  refine hinf ((F.finite_toSet.biUnion fun x _ ↦ (hs x).finite).subset fun y hy ↦ ?_)
  obtain ⟨x, hx, hy'⟩ := mem_iUnion₂.mp (hf (hS hy))
  exact mem_iUnion₂.mpr ⟨x, hx, hy, hy'⟩

private abbrev Code := (Index × ℕ) × Set ℕ

private def number (a : Index) : Iio a ↪ ℕ := by
  letI := Encodable.ofCountable (Iio a)
  exact ⟨Encodable.encode, Encodable.encode_injective⟩

private def decode (c : Code) : Space := by
  classical
  exact toLex fun i ↦ if hi : i < c.1.1 then decide (number _ ⟨i, hi⟩ ∈ c.2)
    else decide (c.1.2 = 1)

private theorem endpoint_code (x : Space) (a : Index) (b : Bool) :
    ∃ c, decode c = endpoint x a b := by
  classical
  let A := number a '' {i | x i.val = true}
  refine ⟨((a, if b then 1 else 0), A), ofLex.injective (funext fun i ↦ ?_)⟩
  by_cases hi : i < a
  · simp [decode, endpoint, hi, A]
  cases b <;> simp [decode, endpoint, hi]

/-- Under CH one can choose a cover by taking one member of each of ω₁ given
open covers. First cover the eventually constant points, then the finite remainder. -/
theorem select (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) (U : Index → Set (Set Space))
    (ho : ∀ i, U i ∈ openCovers Space) :
    ∃ V : Index → Set Space, (∀ i, V i ∈ U i) ∧ ⋃ i, V i = Set.univ := by
  classical
  obtain ⟨e⟩ : Nonempty (Code ⊕ ℕ ≃ Index) := Cardinal.eq.mp (by
    simp only [Code, Index, OrdinalCombinatorics.OmegaOne, mk_sum, mk_prod, lift_id,
      mk_nat, mk_set_nat, RudinDowker.cardinal_index, Nat.cast_zero, zero_add, ch,
      aleph_mul_aleph0, aleph_mul_aleph, max_self]
    exact add_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _))
  choose V hv hm using fun i x ↦ (ho i).covers x
  let W (c : Code) := V (e (.inl c)) (decode c)
  have hw (c) : IsOpen (W c) := (ho _).isOpen _ (hv _ _)
  have hf : (⋃ c, W c)ᶜ.Finite := by
    apply finite_of_avoids_endpoints (isOpen_iUnion hw).isClosed_compl
    intro x a b
    obtain ⟨c, he⟩ := endpoint_code x a b
    exact fun hn ↦ hn (mem_iUnion.mpr ⟨c, he ▸ hm (e (.inl c)) (decode c)⟩)
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hf.countable
  let f : Code ⊕ ℕ → Space := Sum.elim decode g
  refine ⟨fun i ↦ V i (f (e.symm i)), fun _ ↦ hv _ _, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases h : x ∈ ⋃ c, W c
  · obtain ⟨c, hc⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨e (.inl c), by simpa [f, W] using hc⟩
  obtain ⟨n, rfl⟩ := hg h
  exact mem_iUnion.mpr ⟨e (.inr n), by simpa [f] using hm (e (.inr n)) (g n)⟩

end TopologyByExample.LexicographicOmegaOne
