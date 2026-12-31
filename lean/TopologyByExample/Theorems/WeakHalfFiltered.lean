/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakHalfLimits
public import TopologyByExample.Theorems.ParacompactLimits
import all TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.WeakFiniteLimits

/-!
# Filtered families of tails at closed limits

In a T₁⁄₂ space a generalisation of two distinct points must be
isolated. Well-filteredness therefore forces a tail into the open
set of common generalisations when coherence is available.
Hereditary paracompactness gives a different finiteness argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.WeakLimits

variable {X : Type*} [TopologicalSpace X] [WellFilteredSpace X]


private theorem tail_mem {K : Finset X → Set X} (hm : Antitone K)
    (hk : ∀ i, IsCompact (K i) ∧ IsSaturated (K i)) {U : Set X} (ho : IsOpen U)
    (hu : ∀ z, (∀ i, z ∈ K i) → z ∈ U) : ∃ i, K i ⊆ U := by
  classical
  obtain ⟨_, ⟨i, rfl⟩, he⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
    (range_nonempty _) hm.directed_ge.directedOn_range
    (by rintro _ ⟨i, rfl⟩; exact hk i) U ho
    (fun z hz ↦ hu z fun i ↦ mem_sInter.mp hz _ (mem_range_self i))
  exact ⟨i, he⟩

/-- In the hereditarily paracompact case a proper filter cannot have infinitely
many nonisolated limits in a well-filtered T₁⁄₂ space. -/
theorem finite_nonisolated [HereditarilyParacompactSpace X] (h : THalfSpace X)
    (p : Filter X) [p.NeBot] :
    {x | p ≤ 𝓝 x ∧ ¬ IsOpen ({x} : Set X)}.Finite := by
  classical
  let A := {x | p ≤ 𝓝 x ∧ ¬ IsOpen ({x} : Set X)}
  let K (i : Finset X) := saturation (A \ i)
  have hk (i : Finset X) : IsCompact (K i) ∧ IsSaturated (K i) := by
    refine ⟨IsCompact.saturation (compact_of_meeting ?_), isSaturated_saturation _⟩
    exact fun _ ha _ hb ↦ (inferInstance : p.NeBot).mono (le_inf ha.1.1 hb.1.1)
  have hm : Antitone K := fun _ _ e ↦ sat_mono (sdiff_subset_sdiff_right e)
  let U := {x : X | IsOpen ({x} : Set X)}
  have ho : IsOpen U := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset ((show IsOpen ({x} : Set X) from hx).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  obtain ⟨i, hi⟩ := tail_mem hm hk ho fun z hz ↦ (h z).resolve_right fun hc ↦ by
    obtain ⟨x, hx, he⟩ := mem_saturation_iff.mp (hz {z})
    exact hx.2 (Finset.mem_singleton.mpr (show x ∈ ({z} : Set X) from hc.closure_eq ▸ he))
  exact i.finite_toSet.subset fun x hx ↦
    by_contra fun e ↦ hx.2 (hi (subset_saturation _ ⟨hx, e⟩))

/-- Hereditary paracompactness suffices for the thinning criterion. -/
theorem isolates_half_of_paracompact [HereditarilyParacompactSpace X] (h : THalfSpace X) :
    IsolatesLimits X := by
  apply isolates_half_of_finite h
  intro S hi
  have : (cofinite ⊓ 𝓟 S).NeBot := hi.cofinite_inf_principal_neBot
  refine (finite_nonisolated h (cofinite ⊓ 𝓟 S)).subset ?_
  intro x hx
  refine ⟨fun U hu ↦ ?_, fun ho ↦ (hi.sdiff (finite_singleton x)) (hx _ (ho.mem_nhds rfl))⟩
  rw [mem_inf_principal, mem_cofinite]
  exact (hx U hu).subset fun y hy ↦
    ⟨by_contra fun hs ↦ hy fun he ↦ (hs he).elim, fun he ↦ hy fun _ ↦ he⟩

omit [WellFilteredSpace X] in
private theorem compact_insert {x : X} {S : Set X} (hc : Alpha.Converges x S) :
    IsCompact (insert x S) := by
  have ht : Tendsto (Subtype.val : S → X) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((hc U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using
    ht.isCompact_insert_range_of_cofinite

omit [WellFilteredSpace X] in
private theorem upper {x z : X} {S : Set X} (hc : Alpha.Converges x S)
    (hz : ∀ i : Finset X, z ∈ saturation (insert x (S \ i))) :
    z ∈ saturation {x} := by
  classical
  apply mem_sInter.mpr
  rintro U ⟨ho, hu⟩
  have hf := hc U (ho.mem_nhds (hu rfl))
  refine mem_sInter.mp (hz hf.toFinset) U ⟨ho, insert_subset (hu rfl) ?_⟩
  exact fun _ h ↦ by_contra fun he ↦ h.2 (hf.mem_toFinset.mpr ⟨h.1, he⟩)

/-- A set converging to distinct points almost consists of common generalisations.
Here the set need not be countable. -/
theorem common_tail [CoherentSpace X] (h : THalfSpace X) {x y : X} (hne : x ≠ y)
    {S : Set X} (hx : Alpha.Converges x S) (hy : Alpha.Converges y S) :
    (S \ (saturation {x} ∩ saturation {y})).Finite := by
  classical
  let B (z : X) (i : Finset X) := saturation (insert z (S \ i))
  let K (i : Finset X) := B x i ∩ B y i
  have hm : Antitone K := fun _ _ e ↦ inter_subset_inter
    (sat_mono (insert_subset_insert (sdiff_subset_sdiff_right e)))
    (sat_mono (insert_subset_insert (sdiff_subset_sdiff_right e)))
  have hk (i : Finset X) : IsCompact (K i) ∧ IsSaturated (K i) := by
    have c (z : X) (hz : Alpha.Converges z S) : IsCompact (B z i) :=
      IsCompact.saturation (compact_insert
        (fun U hu ↦ (hz U hu).subset (sdiff_subset_sdiff_left sdiff_subset)))
    exact ⟨CoherentSpace.isCompact_inter _ _ (c x hx) (isSaturated_saturation _)
      (c y hy) (isSaturated_saturation _),
      (isSaturated_saturation _).inter (isSaturated_saturation _)⟩
  have ho : IsOpen (saturation {x} ∩ saturation {y}) := by
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    have he : IsOpen ({z} : Set X) := (h z).resolve_right fun hc ↦ by
      obtain ⟨a, ha, hxz⟩ := mem_saturation_iff.mp hz.1
      have ea : a = x := ha
      subst a
      obtain ⟨b, hb, hyz⟩ := mem_saturation_iff.mp hz.2
      have eb : b = y := hb
      subst b
      exact hne ((show x ∈ ({z} : Set X) from hc.closure_eq ▸ hxz).trans
        (show y ∈ ({z} : Set X) from hc.closure_eq ▸ hyz).symm)
    exact mem_of_superset (he.mem_nhds rfl) (singleton_subset_iff.mpr hz)
  obtain ⟨i, hi⟩ := tail_mem hm hk ho fun z hz ↦
    ⟨upper hx (fun i ↦ (hz i).1), upper hy (fun i ↦ (hz i).2)⟩
  refine i.finite_toSet.subset fun z hz ↦ by_contra fun hn ↦ hz.2 (hi ?_)
  exact ⟨subset_saturation _ (.inr ⟨hz.1, hn⟩), subset_saturation _ (.inr ⟨hz.1, hn⟩)⟩

/-- Coherence gives the thinning criterion without thinning. -/
theorem isolates_half_of_coherent [CoherentSpace X] (h : THalfSpace X) :
    IsolatesLimits X := by
  intro x S hi hc hd
  refine ⟨S, subset_rfl, hi, univ, isOpen_univ, mem_univ _, fun y _ V hv hv' hy ↦ ?_⟩
  by_contra hne
  have hx : Alpha.Converges x V := fun U hu ↦ (hc U hu).subset (sdiff_subset_sdiff_left hv)
  exact hv' ((common_tail h (Ne.symm hne) hx hy).subset
    fun z hz ↦ ⟨hz, fun he ↦ disjoint_left.mp hd (hv hz) he.1⟩)

end TopologyByExample.WeakLimits
