/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClosureWitness
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.MonotoneContractionSelection
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness on traces of a weak base

To obtain a local base on a trace, one can use weak basic sets at
sequential limits of the trace. The finite selections can be made
inside any prescribed sequence of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [hf : FanTightness .fin X]

/-- If a countable family of closed neighbourhoods leaves only countably
many nonisolated limits from C, then the trace on C has a countable base. -/
theorem countable_fan_trace {x : X} {C : Set X} {V : ℕ → Set X} (hv : ∀ n, V n ∈ 𝓝 x)
    (hc : {y ∈ seqClosure C | (∀ n, y ∈ closure (V n)) ∧ ¬IsOpen ({y} : Set X)}.Countable) :
    (𝓝[C] x).IsCountablyGenerated := by
  obtain ⟨L, hl, hw⟩ := witnesses hc
  let A := {F : Set (Set X) | F.Finite ∧ F ⊆ L}
  have : Countable A := (countable_ofPred_finite_subset hl).to_subtype
  let T (F : Set (Set X)) := (saturation {x} ∪ ⋃₀ F) ∩ C
  suffices (𝓝[C] x).HasBasis (fun F : A ↦ T F.val ∈ 𝓝[C] x) (fun F ↦ T F.val) from
    this.isCountablyGenerated
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hn, hs⟩ ↦ mem_of_superset hn hs⟩⟩
  obtain ⟨W, hW, hU⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
  obtain ⟨O, ho, hopen, hxo⟩ := mem_nhds_iff.mp hW
  obtain ⟨e, he⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
  let G (n : ℕ) := (e '' Iic n) ∩ {K | K ∈ L ∧ K ⊆ O}
  have good (n : ℕ) : G n ∈ A :=
    ⟨((finite_Iic n).image e).inter_of_left _, fun _ h ↦ h.2.1⟩
  suffices ∃ n, T (G n) ∈ 𝓝[C] x by
    obtain ⟨n, hn⟩ := this
    have hsub : saturation {x} ∪ ⋃₀ G n ⊆ O :=
      union_subset (sInter_subset_of_mem ⟨hopen, singleton_subset_iff.mpr hxo⟩)
        (sUnion_subset fun _ h ↦ h.2.2)
    exact ⟨⟨G n, good n⟩, hn, (inter_subset_inter (hsub.trans ho) Subset.rfl).trans hU⟩
  by_contra! hn
  let R (n : ℕ) := ⋂ i ∈ Iic n, V i
  have hcl (n) : x ∈ closure ((R n ∩ C) \ T (G n)) := by
    refine mem_closure_iff_nhds.mpr fun K hk ↦ ?_
    have hr : R n ∈ 𝓝 x := (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hv i
    obtain ⟨z, hz, hz'⟩ := not_subset.mp
      (show ¬ (K ∩ R n) ∩ C ⊆ T (G n) from fun h ↦ hn n
        (mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, inter_mem hk hr, h⟩))
    exact ⟨z, hz.1.1, ⟨hz.1.2, hz.2⟩, hz'⟩
  obtain ⟨P, hp, hfin, hP⟩ := hf.out x _ hcl
  have early (k : ℕ) : (⋃ i ∈ Iio k, P i).Finite :=
    (finite_Iio k).biUnion fun i _ ↦ hfin i
  have hs : (⋃ i, P i) ⊆ C := iUnion_subset fun i _ h ↦ (hp i h).1.2
  have hd : Disjoint (⋃ i, P i) (saturation {x}) := by
    apply disjoint_left.mpr
    intro z hz hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact (hp i hi).2 ⟨.inl hx, (hp i hi).1.2⟩
  have ht (k : ℕ) : ((⋃ i, P i) \ V k).Finite := by
    refine (early k).subset fun z hz ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz.1
    exact mem_iUnion₂.mpr ⟨i, mem_Iio.mpr (lt_of_not_ge fun hle ↦
      hz.2 (mem_iInter₂.mp (hp i hi).1.1 k hle)), hi⟩
  obtain ⟨B, hb, hbo, hi⟩ := hw x O hopen hxo _ hs hP hd ht
  obtain ⟨k, hk⟩ := show B ∈ range e by rw [← he]; exact .inr hb
  apply hi
  refine (early k).subset fun z hz ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hz.2
  refine mem_iUnion₂.mpr ⟨i, mem_Iio.mpr (lt_of_not_ge fun hle ↦
    (hp i hi).2 ⟨.inr ?_, hs hz.2⟩), hi⟩
  exact mem_sUnion.mpr ⟨B, ⟨⟨k, hle, hk⟩, hb, hbo⟩, hz.1⟩

/-- Without restricting the trace this is a first countability test. -/
theorem first_of_intersections
    (h : ∀ x : X, ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝓝 x) ∧
      {y | (∀ n, y ∈ closure (V n)) ∧ ¬IsOpen ({y} : Set X)}.Countable) :
    FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨V, hv, hc⟩ := h x
    rw [← nhdsWithin_univ]
    exact countable_fan_trace hv (hc.mono fun _ h ↦ h.2)

/-- On countable traces the sequential closure alone suffices. -/
theorem strict_of_seqClosure (h : ∀ C : Set X, C.Countable → (seqClosure C).Countable) :
    StrictlyFrechetUrysohn X := by
  have := hf.countablyTight
  refine MonotoneContraction.strict_of_countable_traces fun x C hc ↦ ?_
  exact countable_fan_trace (V := fun _ ↦ univ) (fun _ ↦ univ_mem) ((h C hc).mono fun _ he ↦ he.1)

end TopologyByExample.RadialMore.Weak
