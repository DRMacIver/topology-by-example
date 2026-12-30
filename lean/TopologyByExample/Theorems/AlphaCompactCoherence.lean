/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactLimits
public import TopologyByExample.Theorems.AlphaGenericPoint
public import TopologyByExample.Theorems.CoherentProductLimits

/-!
# Compact witnesses from directed ultrafilter limits

A nonempty directed set of limits is irreducible. In a well-filtered
locally compact space this gives a greatest limit up to indistinguishability.
If countably many open conditions separate this point inside its closure,
we can reduce the set of limits using compact members of the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.CapturesLimits

variable {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X] [WellFilteredSpace X]

/-- A greatest limit exists even if points are not distinguishable. -/
theorem greatest [CoherentSpace X] {p : Ultrafilter X} {x : X}
    (hp : (p : Filter X) ≤ 𝓝 x) :
    ∃ z : X, (p : Filter X) ≤ 𝓝 z ∧ {y | (p : Filter X) ≤ 𝓝 y} = closure {z} := by
  let C := {y | (p : Filter X) ≤ 𝓝 y}
  have hc : IsClosed C := by
    simpa only [Ultrafilter.clusterPt_iff, C] using
      (isClosed_setOfPred_clusterPt (f := p.toFilter))
  have hi : IsIrreducible C := by
    refine ⟨⟨x, hp⟩, ?_⟩
    rintro U V hu hv ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
    obtain ⟨z, hz, hza, hzb⟩ :=
      directedUltrafilterLimits_of_locallyCompact_wellFiltered p a b ha hb
    exact ⟨z, hz, (specLE_iff_specializes.mp hza).mem_open hu hau,
      (specLE_iff_specializes.mp hzb).mem_open hv hbv⟩
  have : QuasiSober X := quasiSober_of_wellFiltered_of_locallyCompact
  obtain ⟨z, hz⟩ := QuasiSober.sober hi hc
  exact ⟨z, hz.mem, hz.def.symm⟩

omit [WellFilteredSpace X] in
/-- Compact saturated neighbourhoods can be decreased along countably
many prescribed open conditions. -/
private theorem decrease (z : X) {V : ℕ → Set X} (ho : ∀ n, IsOpen (V n) ∧ z ∈ V n) :
    ∃ K : ℕ → Set X, Antitone K ∧ (∀ n, IsCompact (K n) ∧ IsSaturated (K n) ∧ K n ∈ 𝓝 z) ∧
      (⋂₀ range K) ⊆ ⋂ n, V n := by
  let P := {L : Set X // IsCompact L ∧ IsSaturated L ∧ L ∈ 𝓝 z}
  have shrink (U : Set X) (hu : U ∈ 𝓝 z) : ∃ L : P, L.val ⊆ U := by
    obtain ⟨W, hw, hwU, hc⟩ := LocallyCompactSpace.local_compact_nhds z (interior U)
      (interior_mem_nhds.mpr hu)
    exact ⟨⟨saturation W, IsCompact.saturation hc, isSaturated_saturation W,
      mem_of_superset hw (subset_saturation W)⟩, fun _ h ↦
        interior_subset (h _ ⟨isOpen_interior, hwU⟩)⟩
  choose k hk using fun (n : ℕ) (L : P) ↦
    shrink (L.val ∩ V n) (inter_mem L.property.2.2 ((ho n).1.mem_nhds (ho n).2))
  let f : ℕ → P := Nat.rec (shrink univ univ_mem).choose k
  let K (n : ℕ) := (f n).val
  have hstep (n) : K (n + 1) ⊆ K n ∩ V n := hk n (f n)
  exact ⟨K, antitone_nat_of_succ_le fun i ↦ (hstep i).trans inter_subset_left,
    fun n ↦ (f n).property,
    subset_iInter fun i _ hy ↦ (hstep i (hy _ (mem_range_self (i + 1)))).2⟩

/-- Countable relative pseudocharacter at generic points reduces the
ultrafilter limits to a prescribed neighbourhood. -/
theorem of_coherent [CoherentSpace X] (h : GenericGDelta X) : CapturesLimits X := by
  intro x p hp
  obtain ⟨z, hz, he⟩ := greatest hp
  obtain ⟨V, ho, hs⟩ := h z
  obtain ⟨K, ha, hk, hi⟩ := decrease z ho
  refine ⟨K, ha, fun n ↦ ⟨(hk n).1, hz (hk n).2.2⟩, fun U hu hx ↦ ?_⟩
  have hzu := (specializes_iff_mem_closure.mpr (he.subset hp)).mem_open hu hx
  have hsub : ⋂₀ range K ⊆ U ∪ (closure ({z} : Set X))ᶜ := by
    intro y hy
    exact or_iff_not_imp_right.mpr fun h' ↦
      (hs y (not_not.mp h') (mem_iInter.mp (hi hy))).mem_open hu hzu
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
    (range_nonempty _) ha.directed_ge.directedOn_range
    (by rintro _ ⟨i, rfl⟩; exact ⟨(hk i).1, (hk i).2.1⟩) _
    (hu.union isClosed_closure.isOpen_compl) hsub
  exact ⟨n, fun _ hy hp' ↦ (hn hy).resolve_right fun hn' ↦ hn' (he.subset hp')⟩

end TopologyByExample.Alpha.CapturesLimits
