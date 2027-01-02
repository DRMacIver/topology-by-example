/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPsi
public import TopologyByExample.Theorems.TsabanSelection.Gaps
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Finite sets supported on an unbounded tower

Let F(k) be finite sets of integers, with each integer in only finitely many
of them. Along an almost decreasing tower of sets of indices Tᵢ, choose traces
Aᵢ contained in the union of the F(k) for k in Tᵢ. If the tower is unbounded
and its proper initial segments have size below the bounding number, then
the sets meeting each trace finitely have the α₂ amalgamation property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha.Orthogonal

open CardinalCharacteristics

variable {I : Type} {f : I → ℕ → ℕ} {F : ℕ → Set ℕ} {s : ℕ → Set ℕ}

/-- A single member of an unbounded family of increasing enumerations
leaves infinitely many choices in each row. -/
theorem simultaneous_gaps (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hF : ∀ k, (F k).Finite) (hp : ∀ p, {k | p ∈ F k}.Finite)
    (hs : ∀ n, (s n).Infinite) :
    ∃ i, ∀ n, (s n \ ⋃ k ∈ range (f i), F k).Infinite := by
  have he (n m : ℕ) : ∃ p ∈ s n, m < p ∧ ∀ k, p ∈ F k → m ≤ k := by
    obtain ⟨p, h, ha⟩ := (hs n).exists_notMem_finite
      ((finite_Iic m).union ((finite_Iio m).biUnion (fun k _ ↦ hF k)))
    exact ⟨p, h, lt_of_not_ge fun h' ↦ ha (.inl h'), fun k hk ↦
      le_of_not_gt fun h' ↦ ha (.inr (mem_iUnion₂.mpr ⟨k, h', hk⟩))⟩
  choose p hrow hlt hlo using he
  choose b hb using fun m ↦ ((finite_Iic m).biUnion
    (t := fun n ↦ {k | p n m ∈ F k}) (fun n _ ↦ hp (p n m))).bddAbove
  obtain ⟨i, hi⟩ := ScaleSets.exists_frequent_gaps hf hu (fun m ↦ b m + 1)
  refine ⟨i, fun n h ↦ ?_⟩
  obtain ⟨N, hn⟩ := h.bddAbove
  obtain ⟨m, hm, hnm, hmN⟩ := (hi.and_eventually
    ((eventually_ge_atTop n).and (eventually_ge_atTop N))).exists
  refine (hmN.trans_lt (hlt n m)).not_ge (hn (a := p n m) ⟨hrow n m, ?_⟩)
  intro hmem
  obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp hmem
  exact hm k hk (hlo n m k hk')
    (Nat.lt_succ_of_le (hb m (mem_iUnion₂.mpr ⟨n, hnm, hk'⟩)))

variable [LinearOrder I] {A : I → Set ℕ}

/-- For the earlier traces a single eventual bound suffices. Later traces
are dealt with together by the gaps in one tower member. -/
theorem amalgamate_of_tower
    (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : ∀ i j, i < j → range (f j) ⊆* range (f i))
    (hc : ∀ i : I, #(Iio i) < boundingNumber)
    (hF : ∀ k, (F k).Finite) (hp : ∀ p, {k | p ∈ F k}.Finite)
    (ha : ∀ i, A i ⊆ ⋃ k ∈ range (f i), F k)
    (hs : ∀ n, (s n).Infinite) (hs' : ∀ n, Avoids (range A) (s n)) :
    ∃ B ⊆ ⋃ n, s n, Avoids (range A) B ∧ ∀ n, (s n ∩ B).Infinite := by
  obtain ⟨i, hi⟩ := simultaneous_gaps hf hu hF hp hs
  choose b hb using fun j n ↦ (hs' n _ (mem_range_self j)).bddAbove
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := b '' Iio i)
    (mk_image_le.trans_lt (hc i))
  let C (n : ℕ) := s n \ ⋃ k ∈ range (f i), F k
  let B := ⋃ n, C n \ Iic (g n)
  refine ⟨B, iUnion_mono (fun n ↦ sdiff_subset.trans sdiff_subset), ?_, fun n ↦ ?_⟩
  · rintro _ ⟨j, rfl⟩
    rcases lt_or_ge j i with hj | hj
    · obtain ⟨N, hn⟩ := eventually_atTop.mp (hg _ (mem_image_of_mem b hj))
      refine ((finite_Iio N).biUnion fun n _ ↦ hs' n _ (mem_range_self j)).subset ?_
      intro p h
      obtain ⟨n, hpn, hgt⟩ := mem_iUnion.mp h.1
      have hm : p ∈ s n ∩ A j := ⟨hpn.1, h.2⟩
      exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h' ↦ hgt ((hb j n hm).trans (hn n h')), hm⟩
    have hsub : range (f j) ⊆* range (f i) := by
      rcases hj.eq_or_lt with rfl | h
      · exact AlmostSubset.rfl
      exact hd i j h
    refine ((almostSubset_iff.mp hsub).biUnion fun k _ ↦ hF k).subset ?_
    intro p h
    obtain ⟨n, hpn, _⟩ := mem_iUnion.mp h.1
    obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp (ha j h.2)
    exact mem_iUnion₂.mpr ⟨k, ⟨hk, fun h' ↦ hpn.2 (mem_iUnion₂.mpr ⟨k, h', hk'⟩)⟩, hk'⟩
  refine ((hi n).sdiff (finite_Iic (g n))).mono ?_
  exact fun _ h ↦ ⟨h.1.1, mem_iUnion.mpr ⟨n, h⟩⟩

/-- Finite sets with a point-finite incidence relation on an unbounded tower
suffice for α₂ in a compactified Ψ-space. -/
theorem two_of_tower
    (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : ∀ i j, i < j → range (f j) ⊆* range (f i))
    (hc : ∀ i : I, #(Iio i) < boundingNumber)
    (hF : ∀ k, (F k).Finite) (hp : ∀ p, {k | p ∈ F k}.Finite)
    (ha : ∀ i, A i ⊆ ⋃ k ∈ range (f i), F k)
    (had : IsAlmostDisjointFamily (range A)) :
    Space .two (OnePoint (PsiSpace (range A))) := by
  refine (Psi.space_iff_selects had (converges_iff (range A))).mpr ?_
  intro s hs _
  obtain ⟨B, hb, h, hm⟩ := amalgamate_of_tower hf hu hd hc hF hp ha
    (s := s) (fun n ↦ (hs n).2.1)
    (fun n ↦ (converges_iff _ _).mp (hs n).2.2)
  exact ⟨B, hb, to_countable _, (hm 0).mono inter_subset_right, (converges_iff _ _).mpr h, hm⟩

end TopologyByExample.Alpha.Orthogonal
