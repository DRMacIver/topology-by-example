/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Sequences

/-!
# One-point extension by the closed subsets of a Bernstein set

Isolate the points of a Bernstein set and let the new point avoid exactly the
subsets whose real closure stays in the Bernstein set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

open BernsteinUncountableClosed

/-- A discrete Bernstein set with one additional point. -/
def BernsteinFort := Option bern

namespace BernsteinFort

/-- The nonisolated point. -/
def p : BernsteinFort := (none : Option bern)

/-- The isolated point indexed by a member of the Bernstein set. -/
def pt (x : bern) : BernsteinFort := (some x : Option bern)

instance : Inhabited BernsteinFort := ⟨p⟩

private theorem cases_pt (x : BernsteinFort) : x = p ∨ ∃ y, x = pt y := by
  cases (show Option bern from x) with
  | none => exact Or.inl rfl
  | some y => exact Or.inr ⟨y, rfl⟩

private theorem ne_p (x : bern) : pt x ≠ p := Option.some_ne_none x

instance : TopologicalSpace BernsteinFort where
  IsOpen U := p ∈ U → ∃ C : Set ℝ, IsClosed C ∧ C ⊆ bern ∧ ∀ x : bern, x.val ∉ C → pt x ∈ U
  isOpen_univ _ := ⟨∅, isClosed_empty, empty_subset _, fun _ _ ↦ trivial⟩
  isOpen_inter U V hu hv hp := by
    obtain ⟨C, hc, hs, hm⟩ := hu hp.1
    obtain ⟨D, hd, ht, hn⟩ := hv hp.2
    exact ⟨C ∪ D, hc.union hd, union_subset hs ht, fun x h ↦
      ⟨hm x (fun c ↦ h (Or.inl c)), hn x (fun d ↦ h (Or.inr d))⟩⟩
  isOpen_sUnion S ho hp := by
    obtain ⟨U, hu, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨C, hc, hs, hm⟩ := ho U hu hpU
    exact ⟨C, hc, hs, fun x h ↦ mem_sUnion.mpr ⟨U, hu, hm x h⟩⟩

private theorem countable_closed {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) : C.Countable := by
  by_contra h
  obtain ⟨_, hx, hn⟩ := meets_compl hc h
  exact hn (hs hx)

private theorem isolated (x : bern) : IsOpen ({pt x} : Set BernsteinFort) :=
  fun h ↦ ((ne_p x) (Eq.symm h)).elim

instance : AlmostDiscreteSpace BernsteinFort := by
  refine ⟨p, ?_, fun x hx ↦ ?_⟩
  · intro h
    obtain ⟨C, hc, hs, hm⟩ := h rfl
    refine not_countable_bern ((countable_closed hc hs).mono fun x hx ↦ ?_)
    by_contra hn
    exact ne_p ⟨x, hx⟩ (hm ⟨x, hx⟩ hn)
  · obtain ⟨y, rfl⟩ := (cases_pt x).resolve_left hx
    exact isolated y

instance : T1Space BernsteinFort where
  t1 x := by
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact ⟨fun h ↦ (h rfl).elim⟩
    · refine ⟨fun _ ↦ ⟨{y.val}, isClosed_singleton, singleton_subset_iff.mpr y.property,
        fun z hz he ↦ hz ?_⟩⟩
      exact congrArg Subtype.val (Option.some.inj he)

instance : LindelofSpace BernsteinFort := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨C, hc, hs, hm⟩ := ho i hi
  have hv : (U i)ᶜ.Countable := by
    refine (((countable_closed hc hs).preimage
      (show Function.Injective (Subtype.val : bern → ℝ) from
        Subtype.val_injective)).image pt).mono ?_
    intro z hz
    obtain ⟨x, rfl⟩ := (cases_pt z).resolve_left fun h ↦ hz (h.symm ▸ hi)
    exact ⟨x, by by_contra h; exact hz (hm x h), rfl⟩
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

private def coords (A : Set BernsteinFort) : Set ℝ := Subtype.val '' (pt ⁻¹' A)

instance : FrechetUrysohnSpace BernsteinFort := by
  refine ⟨fun A x hx ↦ ?_⟩
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · by_cases hp : p ∈ A
    · exact subset_seqClosure hp
    have hn : ¬closure (coords A) ⊆ bern := by
      intro hs
      have ho : IsOpen Aᶜ := fun _ ↦ ⟨_, isClosed_closure, hs, fun x h hx ↦
        h (subset_closure ⟨x, hx, rfl⟩)⟩
      rw [(isOpen_compl_iff.mp ho).closure_eq] at hx
      exact hp hx
    obtain ⟨y, hy, hny⟩ := not_subset.mp hn
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose v hv he using hu
    refine ⟨pt ∘ v, hv, tendsto_def.mpr fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, ho, hpV⟩ := mem_nhds_iff.mp hU
    obtain ⟨C, hc, hs, hm⟩ := ho hpV
    have hyC : y ∈ Cᶜ := fun h ↦ hny (hs h)
    exact (ht.eventually (hc.isOpen_compl.mem_nhds hyC)).mono fun n h ↦
      hVU (hm (v n) (by rw [he]; exact h))
  · obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ (isolated b) rfl
    exact subset_seqClosure ((mem_singleton_iff.mp hy) ▸ hm)

/-- The Bernstein set and its one-point extension both have cardinality continuum. -/
theorem cardinal : #BernsteinFort = 𝔠 := by
  have h : #bern = 𝔠 := by
    exact (mk_range_eq _ (BernsteinRecursion.first_injective
      (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _))).trans
        BernsteinRecursion.cardinal_index
  change #(Option bern) = _
  rw [mk_option, h]
  simpa using continuum_add_nat 1

private theorem finite_inter {K : Set BernsteinFort} (hK : IsCompact K)
    {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) :
    (coords K ∩ C).Finite := by
  let S := pt '' (Subtype.val ⁻¹' C : Set bern)
  have hsc : IsClosed S := by
    refine ⟨fun _ ↦ ⟨C, hc, hs, fun x h hx ↦ ?_⟩⟩
    obtain ⟨y, hy, he⟩ := hx
    exact h ((show y = x from Option.some.inj he) ▸ hy)
  have hf : (K ∩ S).Finite := by
    apply (hK.inter_right hsc).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    obtain ⟨y, _, rfl⟩ := hx.2
    exact ⟨_, isolated y, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have hpi : Function.Injective pt := fun _ _ h ↦ Option.some.inj h
  refine ((hf.preimage hpi.injOn).image (Subtype.val : bern → ℝ)).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hc'⟩
  exact ⟨x, ⟨hx, x, hc', rfl⟩, rfl⟩

private theorem countable_coords {K : Set BernsteinFort} (hK : IsCompact K) :
    (coords K).Countable := by
  have hd : IsDiscrete (coords K) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    have hs : coords K ⊆ bern := image_subset_iff.mpr fun y _ ↦ y.property
    have hn : x ∉ closure (coords K \ {x}) := by
      intro h
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
      have he : insert x (range u) ⊆ coords K :=
        insert_subset hx (range_subset_iff.mpr fun n ↦ (hu n).1)
      have hf := finite_inter hK ht.isCompact_insert_range.isClosed (he.trans hs)
      rw [inter_eq_right.mpr he] at hf
      have hcl : IsClosed (range u) := (hf.subset (subset_insert _ _)).isClosed
      obtain ⟨n, hn⟩ := hcl.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
      exact (hu n).2 hn
    refine ⟨(closure (coords K \ {x}))ᶜ, isClosed_closure.isOpen_compl, Set.ext fun y ↦ ?_⟩
    exact ⟨fun h ↦ by by_contra hy; exact h.1 (subset_closure ⟨h.2, hy⟩),
      fun h ↦ (mem_singleton_iff.mp h).symm ▸ ⟨hn, hx⟩⟩
  exact (HereditarilyLindelofSpace.isLindelof (coords K)).countable_of_isDiscrete hd

/-- Every compact set has only countably many isolated coordinates. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace BernsteinFort := by
  rintro ⟨⟨K, hk, he⟩⟩
  refine not_countable_bern ((countable_iUnion fun n ↦ countable_coords (hk n)).mono ?_)
  intro x hx
  have hm : pt ⟨x, hx⟩ ∈ ⋃ n, K n := by rw [he]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact mem_iUnion.mpr ⟨n, ⟨x, hx⟩, hn, rfl⟩

end BernsteinFort

end TopologyByExample
