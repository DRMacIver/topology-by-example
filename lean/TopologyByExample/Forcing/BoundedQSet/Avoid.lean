/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.PartitionForcing.Rows

/-!
# Point-countable families and partitions

If point-countable families of `ℵ₁` closed sets omit points, then Cantor space is not a union of
`ℵ₁` disjoint nonempty closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

/-- Cantor space has no partition into `ℵ₁` closed sets if point-countable families omit points. -/
theorem not_closedPartitionIn_of_avoiding {W : Set ZFSet.{u}} [TransitiveModel W]
    (h : Avoiding W) : ¬ClosedPartitionIn W := by
  intro hP
  obtain ⟨R, T, hRT⟩ := exists_partitions hP
  have h1 := aleph1In_mem (M := W)
  have hB := rndBinSeqs_mem (M := W)
  have hR := hRT.mem
  let R' := ZFSet.pairSep (fun i t ↦ ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i s ∈ R)
    (aleph1In W) rndBinSeqs.{u}
  have hR' : R' ∈ W := pairSep_mem (by zfdef) h1 hB
  have hRi {i t} : ZFSet.pair i t ∈ R' ↔ i ∈ aleph1In W ∧ t ∈ rndBinSeqs.{u} ∧
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i s ∈ R := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, h⟩
  have hrow {i x} (h : RowBranch R' i x) : RowBranch R i x := fun t ht htx ↦
    (hRi.mp (h t ht htx)).2.2 t ht fun _ h ↦ h
  have hrow' {i x} (hi : i ∈ aleph1In W) (h : RowBranch R i x) : RowBranch R' i x :=
    fun t ht htx ↦ hRi.mpr ⟨hi, ht, fun s hs hst ↦ h s hs fun _ hz ↦ htx (hst hz)⟩
  have hpc : PointCountable W (aleph1In W) R' := by
    refine ⟨fun i hi t ht s hs hst hit ↦ ?_, fun x hx hxp ↦ ?_⟩
    · exact hRi.mpr ⟨hi, hs, fun r hr hrs ↦ (hRi.mp hit).2.2 r hr fun _ hz ↦ hst (hrs hz)⟩
    · obtain ⟨i, hi, hix⟩ := hRT.cover x hx hxp
      refine ⟨ZFSet.prod ZFSet.omega {i}, prod_mem omega_mem (singleton_mem (trans h1 hi)),
        ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨i, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
          fun k hk ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hk).2⟩⟩, fun k _ hk ↦ ?_⟩
      · obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hk ▸ hi⟩
      · obtain rfl := hRT.uniq x hx hxp _ _ hix (hrow hk)
        exact ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.omega_zero, ZFSet.mem_singleton.mpr rfl⟩⟩
  obtain ⟨y, hy, hyp, hn⟩ := h R' hR' hpc ⟨T, hRT.thin.1, fun i hi t ht ↦ by
    obtain ⟨s, hs, hts, hsR⟩ := hRT.thin.2 i hi t ht
    exact ⟨s, hs, hts, fun h ↦ hsR ((hRi.mp h).2.2 s (hRi.mp h).2.1 fun _ h ↦ h)⟩⟩
  obtain ⟨i, hi, hiy⟩ := hRT.cover y hy hyp
  exact hn i hi (hrow' hi hiy)

end TopologyByExample.Forcing.BoundedQSet
