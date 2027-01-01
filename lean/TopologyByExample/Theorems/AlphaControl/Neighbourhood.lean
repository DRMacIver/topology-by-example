/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Grid
public import TopologyByExample.Theorems.AlphaPairedFour
import all TopologyByExample.Theorems.AlphaProperties

/-!
# When one test suffices

On a Fréchet–Urysohn space a single test exists precisely when the
trace of some neighbourhood on the support converges to the point.
In a Hausdorff space a converging open neighbourhood is compact and
clopen, and all its other points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Control

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- The support supplies an infinite converging set whose points can
each individually be omitted by some neighbourhood of x. -/
def HasConvergentOffKernel (x : X) (D : Set X) : Prop :=
  ∃ A ⊆ D \ (𝓝 x).ker, A.Infinite ∧ Converges x A

/-- A convergent sequence eventually avoids any finite collection of
points which are individually avoidable. -/
theorem eventually_avoids {u : ℕ → X} (hu : Tendsto u atTop (𝓝 x)) {B : Set X}
    (hb : B.Finite) (hs : ∀ z ∈ B, z ∉ (𝓝 x).ker) : ∀ᶠ n in atTop, u n ∉ B := by
  have he : ∀ᶠ n in atTop, ∀ z ∈ B, u n ≠ z := by
    refine (eventually_all_finite hb).mpr fun z hz ↦ ?_
    have hn := hs z hz
    rw [mem_ker] at hn
    push Not at hn
    obtain ⟨U, hv, hn⟩ := hn
    exact (hu.eventually hv).mono fun n h he ↦ hn (he ▸ h)
  exact he.mono fun n hn h ↦ hn _ h rfl

/-- On Fréchet–Urysohn spaces existence of such a set is a closure
condition, without any separation assumption. -/
theorem hasConvergentOffKernel_iff_closure [FrechetUrysohnSpace X] :
    HasConvergentOffKernel x D ↔ x ∈ closure (D \ (𝓝 x).ker) := by
  constructor
  · rintro ⟨A, ha, hi, hc⟩
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, hy, hy'⟩ := (hi.sdiff (hc U hu)).nonempty
    exact ⟨y, by_contra (fun h ↦ hy' ⟨hy, h⟩), ha hy⟩
  intro h
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ h
  refine ⟨range u, range_subset_iff.mpr hu, ?_, converges_range_of_tendsto ht⟩
  intro hf
  obtain ⟨n, hn⟩ := (eventually_avoids ht hf fun _ hz ↦
    ((range_subset_iff.mpr hu) hz).2).exists
  exact hn (mem_range_self _)

/-- A converging trace of a neighbourhood gives a single test. -/
theorem oneTest_of_neighbourhood {U : Set X} (hu : U ∈ 𝓝 x)
    (hc : Converges x (D ∩ U)) : OneTest x D := by
  refine ⟨D \ U, sdiff_subset, fun A ha ↦ ⟨fun h ↦ (h U hu).subset fun _ hy ↦
    ⟨hy.1, hy.2.2⟩, fun h V hv ↦ (h.union (hc V hv)).subset ?_⟩⟩
  rintro y ⟨hy, hn⟩
  by_cases hm : y ∈ U
  · exact .inr ⟨⟨ha hy, hm⟩, hn⟩
  exact .inl ⟨hy, ha hy, hm⟩

/-- In a Fréchet–Urysohn space the existence of a single test is
equivalent to convergence on the trace of some neighbourhood. -/
theorem oneTest_iff_neighbourhood [FrechetUrysohnSpace X] :
    OneTest x D ↔ ∃ U ∈ 𝓝 x, Converges x (D ∩ U) := by
  refine ⟨?_, fun ⟨_, hu, hc⟩ ↦ oneTest_of_neighbourhood hu hc⟩
  rintro ⟨E, hs, he⟩
  have hn : ¬ HasConvergentOffKernel x E := by
    rintro ⟨A, ha, hi, hc⟩
    have hs' : A ⊆ E := ha.trans sdiff_subset
    exact hi (((he A (hs'.trans hs)).mp hc).subset (subset_inter Subset.rfl hs'))
  have hu : (E \ (𝓝 x).ker)ᶜ ∈ 𝓝 x := by
    rw [← mem_interior_iff_mem_nhds, interior_compl, mem_compl_iff]
    exact mt hasConvergentOffKernel_iff_closure.mpr hn
  have hc : Converges x (D ∩ (𝓝 x).ker) :=
    fun U hv ↦ finite_empty.subset fun _ hy ↦ (hy.2 (mem_ker.mp hy.1.2 U hv)).elim
  refine ⟨_, hu, (he _ inter_subset_left).mpr
    (((he _ inter_subset_left).mp hc).subset ?_)⟩
  exact fun _ hy ↦ ⟨⟨hy.1.1, by_contra fun h ↦ hy.1.2 ⟨hy.2, h⟩⟩, hy.2⟩

/-- For the full space a converging neighbourhood can be taken compact
and clopen, with all points other than x isolated. -/
theorem oneTest_iff_compact_neighbourhood [FrechetUrysohnSpace X] [T2Space X] :
    OneTest x univ ↔ ∃ V, x ∈ V ∧ IsClopen V ∧ IsCompact V ∧
      ∀ y ∈ V, y ≠ x → IsOpen ({y} : Set X) := by
  rw [oneTest_iff_neighbourhood]
  simp only [univ_inter]
  constructor
  · rintro ⟨U, hu, hc⟩
    obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    have hv : Converges x V :=
      fun W hw ↦ (hc W hw).subset (sdiff_subset_sdiff hs Subset.rfl)
    have ht : Tendsto (Subtype.val : V → X) cofinite (𝓝 x) := by
      intro W hw
      exact mem_cofinite.mpr (((hv W hw).preimage Subtype.val_injective.injOn).subset
        fun y hy ↦ ⟨y.property, hy⟩)
    have hk : IsCompact V := by
      simpa only [Subtype.range_coe, insert_eq_of_mem hx] using
        ht.isCompact_insert_range_of_cofinite
    refine ⟨V, hx, ⟨hk.isClosed, ho⟩, hk, fun y hy hn ↦ ?_⟩
    obtain ⟨S, T, hS, hT, hys, hxt, hd⟩ := t2_separation hn
    have he : {y} = (S ∩ V) ∩ ((V \ T) \ {y})ᶜ := by
      ext z
      refine ⟨fun hz ↦ ?_, fun hz ↦ by_contra fun h ↦ hz.2 ⟨⟨hz.1.2,
        disjoint_left.mp hd hz.1.1⟩, h⟩⟩
      obtain rfl : z = y := hz
      exact ⟨⟨hys, hy⟩, fun h ↦ h.2 rfl⟩
    rw [he]
    exact (hS.inter ho).inter ((hv T (hT.mem_nhds hxt)).sdiff.isClosed.isOpen_compl)
  rintro ⟨V, hx, hv, hk, hi⟩
  refine ⟨V, hv.2.mem_nhds hx, fun U hu ↦ ?_⟩
  obtain ⟨W, hs, ho, hw⟩ := mem_nhds_iff.mp hu
  refine ((hk.diff ho).finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)).subset
    (sdiff_subset_sdiff Subset.rfl hs)
  exact fun y hy ↦ ⟨{y}, hi y hy.1 (fun h ↦ hy.2 (h.symm ▸ hw)),
    inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩

end TopologyByExample.Alpha.Control
