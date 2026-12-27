/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import TopologyByExample.Theorems.CpFan
import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact-finite families and countable fan tightness

In a compactly coherent space with countable fan tightness, a family
meeting every compact set in just finitely many members is locally finite.

The proof uses countable tightness to arrange the potential witnesses
to failure of local finiteness in rows. Avoiding progressively longer
initial segments of the preceding rows ensures that each label occurs
in just finitely many rows. Taking the closure of each selected singleton
preserves compact-finiteness because the saturation of a compact set is
compact. No separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

/-- A compact-finite family of closed sets has closed union in a k-space. -/
theorem isClosed_iUnion_of_compact_finite [CompactlyCoherentSpace X] {A : ι → Set X}
    (h : ∀ i, IsClosed (A i))
    (hc : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite) :
    IsClosed (⋃ i, A i) := by
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hK ↦ ?_
  let J := {i | (K ∩ A i).Nonempty}
  have hJ : J.Finite := hc K hK
  have he : (Subtype.val : K → X) ⁻¹' (⋃ i, A i) =
      (Subtype.val : K → X) ⁻¹' (⋃ i ∈ J, A i) := by
    ext z
    constructor
    · intro hz
      obtain ⟨i, hi⟩ := mem_iUnion.mp hz
      exact mem_iUnion₂.mpr ⟨i, ⟨z, z.property, hi⟩, hi⟩
    · intro hz
      obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
      exact mem_iUnion.mpr ⟨i, hi⟩
  rw [he]
  exact (hJ.isClosed_biUnion (fun i _ ↦ h i)).preimage continuous_subtypeVal

namespace FanTightness

/-- Failure of local finiteness at `x` gives a sequence of rows accumulating at
`x`. Each row misses the saturation of `{x}`, and every compact set meets only
finitely many rows. -/
private theorem exists_rows (h : CountablyTightSpace X) (A : ι → Set X)
    (hc : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite)
    (x : X) (hx : ∀ U ∈ 𝓝 x, {i | (A i ∩ U).Nonempty}.Infinite) :
    ∃ S : ℕ → Set X, (∀ n, x ∈ closure (S n)) ∧ (∀ n, ∀ y ∈ S n, x ∉ closure {y}) ∧
      ∀ K : Set X, IsCompact K → {n | (K ∩ S n).Nonempty}.Finite := by
  classical
  let P (p : ℕ × (ℕ → X × ι)) := x ∈ closure (range (Prod.fst ∘ p.2)) ∧
    ∀ k, (p.2 k).1 ∈ A (p.2 k).2 ∧ x ∉ closure {(p.2 k).1}
  let R (p q : ℕ × (ℕ → X × ι)) := p.1 < q.1 ∧
    ∀ j < q.1, ∀ k, (q.2 k).2 ≠ (p.2 j).2
  have step (s : Finset (ℕ × (ℕ → X × ι))) (_ : ∀ p ∈ s, P p) :
      ∃ q, P q ∧ ∀ p ∈ s, R p q := by
    let n := s.sup Prod.fst + 1
    let J := {i | (saturation {x} ∩ A i).Nonempty} ∪
      ⋃ p ∈ (s : Set (ℕ × (ℕ → X × ι))), (Prod.snd ∘ p.2) '' Iio n
    have hJ : J.Finite := (hc _ (IsCompact.saturation isCompact_singleton)).union
      (s.finite_toSet.biUnion fun p _ ↦ (finite_Iio n).image (Prod.snd ∘ p.2))
    let B := {y | ∃ i, i ∉ J ∧ y ∈ A i}
    have hB : x ∈ closure B := by
      refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
      obtain ⟨i, ⟨y, hi, hy⟩, hij⟩ := (hx U hU).exists_notMem_finite hJ
      exact ⟨y, hy, i, hij, hi⟩
    obtain ⟨D, hD, hd, hd'⟩ := h.out B x hB
    obtain ⟨u, rfl⟩ := hd.exists_eq_range
      ((mem_closure_iff_nhds.mp hd' univ univ_mem).mono inter_subset_right)
    choose i hi hi' using fun k ↦ hD (mem_range_self k)
    refine ⟨(n, fun k ↦ (u k, i k)), ⟨hd', fun k ↦ ⟨hi' k, ?_⟩⟩, fun p hp ↦
      ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), ?_⟩⟩
    · intro he
      exact hi k (Or.inl ⟨u k, mem_saturation_iff.mpr ⟨x, rfl, he⟩, hi' k⟩)
    · intro j hj k e
      exact hi k (Or.inr (mem_iUnion₂.mpr ⟨p, hp, j, hj, e.symm⟩))
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P R step
  have hm : StrictMono (fun n ↦ (f n).1) := fun m n hmn ↦ (hr m n hmn).1
  let rows (i : ι) := {n | ∃ k, ((f n).2 k).2 = i}
  have hrows (i : ι) : (rows i).Finite := by
    rcases (rows i).eq_empty_or_nonempty with e | ⟨n, j, hj⟩
    · rw [e]
      exact finite_empty
    · refine (finite_Iic (n + j)).subset ?_
      rintro m ⟨k, hk⟩
      refine mem_Iic.mpr (le_of_not_gt fun hgt ↦ ?_)
      have hnm : n < m := (Nat.le_add_right n j).trans_lt hgt
      have hjm : j < m := (Nat.le_add_left j n).trans_lt hgt
      exact (hr n m hnm).2 j (hjm.trans_le (hm.id_le m)) k (hk.trans hj.symm)
  refine ⟨fun n ↦ range (Prod.fst ∘ (f n).2), fun n ↦ (hf n).1, ?_, ?_⟩
  · rintro n _ ⟨k, rfl⟩
    exact ((hf n).2 k).2
  · intro K hK
    refine ((hc _ hK).biUnion (fun i _ ↦ hrows i)).subset ?_
    rintro n ⟨y, hy, k, rfl⟩
    exact mem_iUnion₂.mpr ⟨_, ⟨_, hy, ((hf n).2 k).1⟩, k, rfl⟩

/-- In a compactly coherent space with countable fan tightness, every
compact-finite family is locally finite. -/
theorem locallyFinite_of_compact_finite [CompactlyCoherentSpace X]
    (h : FanTightness .fin X) (A : ι → Set X)
    (hc : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite) :
    LocallyFinite A := by
  intro x
  by_contra! hx
  obtain ⟨S, hs, hmiss, hfin⟩ := exists_rows h.countablyTight A hc x hx
  obtain ⟨B, hb, hsize, hacc⟩ := h.out x S hs
  let C (n : ℕ) := ⋃ y ∈ B n, closure ({y} : Set X)
  have hBC (n : ℕ) : B n ⊆ C n := fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, subset_closure rfl⟩
  have hclosed : IsClosed (⋃ n, C n) := by
    refine isClosed_iUnion_of_compact_finite (fun n ↦
      (show (B n).Finite from hsize n).isClosed_biUnion fun _ _ ↦ isClosed_closure)
      fun K hK ↦ (hfin _ (IsCompact.saturation hK)).subset ?_
    rintro n ⟨z, hz, hzc⟩
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp hzc
    exact ⟨y, mem_saturation_iff.mpr ⟨z, hz, he⟩, hb n hy⟩
  obtain ⟨n, hy⟩ := mem_iUnion.mp (hclosed.closure_subset (closure_mono (iUnion_mono hBC) hacc))
  obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp hy
  exact hmiss n y (hb n hy) he

/-- A compact-finite cover by relatively compact sets gives compact neighbourhoods
under countable fan tightness in a k-space. -/
theorem weaklyLocallyCompact_of_compact_finite_cover [CompactlyCoherentSpace X]
    (h : FanTightness .fin X) (A : ι → Set X) (ha : ∀ x, ∃ i, x ∈ A i)
    (hk : ∀ i, IsCompact (closure (A i)))
    (hc : ∀ K : Set X, IsCompact K → {i | (K ∩ A i).Nonempty}.Finite) :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hf⟩ := h.locallyFinite_of_compact_finite A hc x
  refine ⟨_, hf.isCompact_biUnion (fun i _ ↦ hk i), mem_of_superset hu ?_⟩
  intro y hy
  obtain ⟨i, hi⟩ := ha y
  exact mem_biUnion (x := i) ⟨y, hi, hy⟩ (subset_closure hi)

/-- In a k-space with countable fan tightness, a sequence of sets
eventually containing each compact subset eventually contains a fixed
neighbourhood of each point. -/
theorem exists_nhds_eventually_subset_of_absorbs_compact
    [CompactlyCoherentSpace X] (h : FanTightness .fin X) {F : ℕ → Set X}
    (ha : ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ F n) (x : X) :
    ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, U ⊆ F n := by
  have hc (K : Set X) (hk : IsCompact K) : {n | (K ∩ (F n)ᶜ).Nonempty}.Finite := by
    obtain ⟨m, hm⟩ := eventually_atTop.mp (ha K hk)
    refine (finite_Iio m).subset ?_
    rintro n ⟨y, hy, hy'⟩
    exact lt_of_not_ge fun hmn ↦ hy' (hm n hmn hy)
  obtain ⟨U, hu, hf⟩ := h.locallyFinite_of_compact_finite (fun n ↦ (F n)ᶜ) hc x
  refine ⟨U, hu, ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hf.compl_mem_cofinite] with n hn
  exact fun y hy ↦ of_not_not fun hy' ↦ hn ⟨y, hy', hy⟩

end FanTightness

end TopologyByExample
