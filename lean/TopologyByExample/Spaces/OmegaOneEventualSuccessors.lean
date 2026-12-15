/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The countable ordinals with eventually-successor open sets

The space is the set of countable ordinals; its open sets are the sets open in the order
topology that, when nonempty, contain every successor ordinal above some countable ordinal.

* Any two nonempty open sets meet, and points are closed, so the whole space is an irreducible
  closed set without a generic point: the space is not sober.
* Open sets are open in the order topology, which is countably compact, so countable open covers
  have finite subcovers and the space is countably paracompact.
* A compact set is bounded: its non-successor points are bounded, by the cover by the sets of
  successor ordinals together with an initial segment; and an increasing sequence of successor
  points above that bound has a limit outside the set, which yields an open cover without a
  finite subcover. Each closed initial segment `[0, γ]` carries its order topology and is closed,
  so a compact subset of the square lies in a compact Hausdorff closed subspace `[0, γ]²` and is
  closed.

The declarations are in the namespace `TopologyByExample.OmegaOneEventualSuccessors`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OmegaOneEventualSuccessors

/-- A countable ordinal is a successor point if it is the successor of some ordinal. -/
def IsSuccPt (x : OmegaOne) : Prop := ∃ y, Order.succ y = x

/-- Successor points are isolated in the order topology. -/
theorem isOpenSingletonSucc (y : OmegaOne) : IsOpen ({Order.succ y} : Set OmegaOne) := by
  have : ({Order.succ y} : Set OmegaOne) = Ioi y ∩ Iic (Order.succ y) := by
    ext z
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
    constructor
    · rintro rfl; exact ⟨Order.lt_succ y, le_rfl⟩
    · rintro ⟨h1, h2⟩; exact le_antisymm h2 (Order.succ_le_of_lt h1)
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- The set of successor points is open in the order topology. -/
theorem isOpenSucc : IsOpen {x : OmegaOne | IsSuccPt x} := by
  have : {x : OmegaOne | IsSuccPt x} = ⋃ y, {Order.succ y} := by
    ext x; simp [IsSuccPt]
  rw [this]
  exact isOpen_iUnion isOpenSingletonSucc

/-- The open sets of the space: order-open sets that, when nonempty, contain every successor
point above some countable ordinal. -/
def Good (U : Set OmegaOne) : Prop :=
  IsOpen U ∧ (U.Nonempty → ∃ α, ∀ x, α < x → IsSuccPt x → x ∈ U)

/-- The countable ordinals with the topology of `Good` sets. -/
def Space : Type := OmegaOne

/-- The point of `Space` given by a countable ordinal. -/
def ofO (x : OmegaOne) : Space := x

/-- The countable ordinal of a point of `Space`. -/
def toO (x : Space) : OmegaOne := x

/-- The topology of `Good` sets. -/
instance : TopologicalSpace Space where
  IsOpen U := Good (ofO ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ => ⟨⊥, fun _ _ _ => mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨x, hxU, hxV⟩ => ?_⟩
    obtain ⟨α, hα⟩ := hU.2 ⟨x, hxU⟩
    obtain ⟨β, hβ⟩ := hV.2 ⟨x, hxV⟩
    exact ⟨max α β, fun z hz hs => ⟨hα z ((le_max_left _ _).trans_lt hz) hs,
      hβ z ((le_max_right _ _).trans_lt hz) hs⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨x, hx⟩ => ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU => (hS U hU).1
    · rw [preimage_sUnion, mem_iUnion₂] at hx
      obtain ⟨U, hU, hxU⟩ := hx
      obtain ⟨α, hα⟩ := (hS U hU).2 ⟨x, hxU⟩
      refine ⟨α, fun z hz hs => ?_⟩
      rw [preimage_sUnion]
      exact mem_biUnion hU (hα z hz hs)

/-- Open sets of the space. -/
theorem isOpenIff {U : Set Space} : IsOpen U ↔ Good (ofO ⁻¹' U) := Iff.rfl

/-- Unions of an order-open set with a final ray are open. -/
theorem goodUnionIoi {V : Set OmegaOne} (hV : IsOpen V) (γ : OmegaOne) : Good (V ∪ Ioi γ) :=
  ⟨hV.union isOpen_Ioi, fun _ => ⟨γ, fun _ hz _ => Or.inr hz⟩⟩

/-- Every open set is order-open. -/
theorem isOpenOrd {U : Set Space} (hU : IsOpen U) : IsOpen (ofO ⁻¹' U) := hU.1

/-- The space is countably paracompact: countable open covers have finite subcovers. -/
theorem countablyParacompact : CountablyParacompactSpace Space := by
  refine ⟨fun U hUc hUo hcov => ?_⟩
  obtain ⟨t, htU, htf, hcovt⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := OmegaOne)).elim_finite_subcover_image
      hUc (U := fun u => ofO ⁻¹' u) (fun u hu => (hUo u hu).1) (by
        intro x _
        have hx : ofO x ∈ ⋃₀ U := hcov ▸ mem_univ _
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 hx
        exact mem_biUnion hu hxu)
  have := htf.to_subtype
  refine ⟨t, fun v hv => hUo v (htU hv), ?_, locallyFinite_of_finite _,
    fun v hv => ⟨v, htU hv, subset_rfl⟩⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 (hcovt (mem_univ (toO x)))
  exact mem_sUnion_of_mem hxu hu

/-- The non-successor points of a compact set are bounded. -/
theorem boundedNonSucc {K : Set Space} (hK : IsCompact K) :
    ∃ β : OmegaOne, ∀ x ∈ K, ¬ IsSuccPt (toO x) → toO x < β := by
  let W : OmegaOne → Set Space := fun γ => toO ⁻¹' ({x | IsSuccPt x} ∪ Iio γ)
  have hW : ∀ γ, IsOpen (W γ) := fun γ =>
    ⟨isOpenSucc.union isOpen_Iio, fun _ => ⟨⊥, fun _ _ hs => Or.inl hs⟩⟩
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK W hW (fun x _ =>
    mem_iUnion.2 ⟨Order.succ (toO x),
      Or.inr (show toO x < Order.succ (toO x) from Order.lt_succ _)⟩)
  refine ⟨t.sup id, fun x hx hns => ?_⟩
  obtain ⟨γ, hγ, hxγ⟩ := mem_iUnion₂.1 (ht hx)
  rcases hxγ with h | h
  · exact absurd h hns
  · exact lt_of_lt_of_le h (Finset.le_sup (f := id) hγ)

/-- Compact sets are bounded. -/
theorem bounded {K : Set Space} (hK : IsCompact K) : ∃ γ : OmegaOne, ∀ x ∈ K, toO x ≤ γ := by
  classical
  obtain ⟨β, hβ⟩ := boundedNonSucc hK
  by_contra hunb
  push Not at hunb
  choose f hfK hf using hunb
  let k : ℕ → OmegaOne := fun n =>
    Nat.rec (motive := fun _ => OmegaOne) (toO (f β)) (fun _ y => toO (f y)) n
  have hkK : ∀ n, ofO (k n) ∈ K := fun n => by cases n <;> exact hfK _
  have hk0 : β < k 0 := hf β
  have hmono : StrictMono k := strictMono_nat_of_lt_succ fun n => hf (k n)
  have hβk : ∀ n, β < k n := fun n => hk0.trans_le (hmono.monotone (Nat.zero_le n))
  have hsucc : ∀ n, IsSuccPt (k n) := fun n => by
    by_contra h
    exact (hβ _ (hkK n) h).not_gt (hβk n)
  have hbdd : BddAbove (range k) := OmegaOne.bddAbove_of_countable (countable_range k)
  set lam := ⨆ n, k n with hlam
  have hklt : ∀ n, k n < lam := fun n =>
    (hmono (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))
  have hlamK : ofO lam ∉ K := by
    intro hl
    have hns : IsSuccPt lam := by
      by_contra h
      exact (hβ _ hl h).not_gt (hβk 0 |>.trans (hklt 0))
    obtain ⟨y, hy⟩ := hns
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup (hy ▸ Order.lt_succ y : y < lam)
    exact (Order.succ_le_of_lt hn).not_gt (hy ▸ hklt n)
  let U0 : Set OmegaOne := Iio (k 0) ∪ (⋃ n, Ioo (k n) (k (n + 1))) ∪ Ioi lam
  let U : ℕ → Set Space := fun i => match i with
    | 0 => toO ⁻¹' U0
    | n + 1 => toO ⁻¹' ({k n} ∪ Ioi lam)
  have hUo : ∀ i, IsOpen (U i) := by
    intro i
    cases i with
    | zero =>
      exact goodUnionIoi (isOpen_Iio.union (isOpen_iUnion fun _ => isOpen_Ioo)) lam
    | succ n =>
      obtain ⟨y, hy⟩ := hsucc n
      exact goodUnionIoi (hy ▸ isOpenSingletonSucc y) lam
  have hcov : K ⊆ ⋃ i, U i := by
    intro x hx
    rcases lt_trichotomy (toO x) lam with h | h | h
    · have hex : ∃ n, toO x < k n := exists_lt_of_lt_ciSup h
      rcases hn : Nat.find hex with _ | m
      · exact mem_iUnion.2 ⟨0, Or.inl (Or.inl (hn ▸ Nat.find_spec hex))⟩
      · have h1 : toO x < k (m + 1) := hn ▸ Nat.find_spec hex
        have h2 : k m ≤ toO x := not_lt.1 (Nat.find_min hex (by omega))
        rcases h2.lt_or_eq with h2 | h2
        · exact mem_iUnion.2 ⟨0, Or.inl (Or.inr (mem_iUnion.2 ⟨m, h2, h1⟩))⟩
        · exact mem_iUnion.2 ⟨m + 1, Or.inl h2.symm⟩
    · exact absurd (show ofO lam ∈ K from h ▸ hx) hlamK
    · exact mem_iUnion.2 ⟨0, Or.inr h⟩
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK U hUo hcov
  set m := t.sup id
  obtain ⟨i, hi, hki⟩ := mem_iUnion₂.1 (ht (hkK m))
  cases i with
  | zero =>
    rcases hki with (h | h) | h
    · exact (hmono.monotone (Nat.zero_le m)).not_gt h
    · obtain ⟨j, hj1, hj2⟩ := mem_iUnion.1 h
      have a1 := (hmono.lt_iff_lt (a := j) (b := m)).1 hj1
      have a2 := (hmono.lt_iff_lt (a := m) (b := j + 1)).1 hj2
      omega
    · exact (hklt m).not_gt h
  | succ j =>
    rcases hki with h | h
    · have hjm : m = j := hmono.injective h
      have := Finset.le_sup (f := id) hi
      simp only [id] at this
      omega
    · exact (hklt m).not_gt h

/-- The inclusion of a closed initial segment, with its order topology. -/
def incl (γ : OmegaOne) : Iic γ → Space := fun x => ofO x.val

/-- The inclusion of a closed initial segment is a closed embedding. -/
theorem inclClosedEmbedding (γ : OmegaOne) : IsClosedEmbedding (incl γ) := by
  refine ⟨⟨⟨?_⟩, fun a b h => Subtype.ext h⟩, ?_⟩
  · ext s
    rw [isOpen_induced_iff, isOpen_induced_iff]
    constructor
    · rintro ⟨t, ht, rfl⟩
      refine ⟨toO ⁻¹' (t ∪ Ioi γ), goodUnionIoi ht γ, ?_⟩
      ext x
      change (x.val ∈ t ∨ γ < x.val) ↔ x.val ∈ t
      exact ⟨fun h => h.resolve_right (not_lt.2 (x.property : x.val ≤ γ)), Or.inl⟩
    · rintro ⟨t, ht, rfl⟩
      exact ⟨ofO ⁻¹' t, ht.1, rfl⟩
  · have : range (incl γ) = toO ⁻¹' Iic γ := by
      ext x
      exact ⟨fun ⟨y, hy⟩ => hy ▸ y.property, fun hx => ⟨⟨toO x, hx⟩, rfl⟩⟩
    rw [this, ← isOpen_compl_iff, ← preimage_compl, compl_Iic]
    exact ⟨isOpen_Ioi, fun _ => ⟨γ, fun _ hz _ => hz⟩⟩

/-- The square of the space is KC. -/
theorem kcSquare : KCSquare Space := by
  refine ⟨⟨fun K hK => ?_⟩⟩
  obtain ⟨γ1, h1⟩ := bounded (hK.image continuous_fst)
  obtain ⟨γ2, h2⟩ := bounded (hK.image continuous_snd)
  have he := (inclClosedEmbedding (max γ1 γ2)).prodMap (inclClosedEmbedding (max γ1 γ2))
  have hcl := he.isClosedMap _ (he.isCompact_preimage hK).isClosed
  rwa [image_preimage_eq_of_subset] at hcl
  rintro ⟨a, b⟩ hab
  exact ⟨(⟨toO a, (h1 _ ⟨_, hab, rfl⟩).trans (le_max_left _ _)⟩,
    ⟨toO b, (h2 _ ⟨_, hab, rfl⟩).trans (le_max_right _ _)⟩), rfl⟩

/-- Points are closed. -/
theorem isClosedSingleton (x : Space) : IsClosed ({x} : Set Space) := by
  rw [← isOpen_compl_iff]
  refine ⟨(isClosed_singleton (x := toO x)).isOpen_compl, fun _ => ⟨toO x, fun z hz _ => ?_⟩⟩
  exact fun h => hz.ne' h

/-- The space is not sober: it is irreducible but has no generic point. -/
theorem notSober : ¬ SoberSpace Space := by
  intro h
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨⟨ofO ⊥, mem_univ _⟩, fun u v hu hv hxu hyv => ?_⟩
    obtain ⟨x, -, hx⟩ := hxu
    obtain ⟨y, -, hy⟩ := hyv
    obtain ⟨α, hα⟩ := hu.2 ⟨x, hx⟩
    obtain ⟨β, hβ⟩ := hv.2 ⟨y, hy⟩
    refine ⟨ofO (Order.succ (max α β)), mem_univ _, ?_, ?_⟩
    · exact hα _ ((le_max_left _ _).trans_lt (Order.lt_succ _)) ⟨_, rfl⟩
    · exact hβ _ ((le_max_right _ _).trans_lt (Order.lt_succ _)) ⟨_, rfl⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_univ
  rw [IsGenericPoint, (isClosedSingleton x).closure_eq] at hx
  have hy : ofO (Order.succ (toO x)) ∈ ({x} : Set Space) := hx ▸ mem_univ _
  exact (Order.lt_succ (toO x)).ne' hy

end TopologyByExample.OmegaOneEventualSuccessors
