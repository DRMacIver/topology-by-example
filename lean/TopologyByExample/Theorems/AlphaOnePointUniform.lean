/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.AlphaProperties
public import Mathlib.Topology.Compactification.OnePoint.Basic
import all TopologyByExample.Theorems.AlphaThreeSelection
import all TopologyByExample.Operators.AlphaTransfers
import Mathlib.Topology.UniformSpace.Cauchy

/-!
# The third α-property at infinity from a complete uniformity

A countably supported ultrafilter going to infinity cannot be Cauchy
when each point has a compact neighbourhood. The complements of small
balls centred on its support generate a countable filter base avoiding
every compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*}

/-- A non-Cauchy ultrafilter on a countable support contains a countably
generated filter eventually outside every compact set. -/
private theorem uniform_filter [UniformSpace X] {p : Ultrafilter X}
    (hn : ¬ Cauchy (p : Filter X)) {C : Set X} (hc : C.Countable) (hpc : C ∈ p) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ (p : Filter X) ≤ f ∧ f ≤ coclosedCompact X := by
  rw [cauchy_iff, and_iff_right (inferInstance : (p : Filter X).NeBot)] at hn
  push Not at hn
  obtain ⟨D, hd, hn⟩ := hn
  obtain ⟨R, hr, hsym, hsub⟩ := comp_symm_of_uniformity hd
  let G (y : X) := {x | (x, y) ∈ R}ᶜ
  have hg (y : X) : G y ∈ p := by
    apply Ultrafilter.compl_mem_iff_notMem.mpr
    intro hm
    exact hn _ hm fun q hq ↦ hsub ⟨y, hq.1, hsym hq.2⟩
  let f := generate (insert C (G '' C))
  refine ⟨f, ⟨_, (hc.image G).insert _, rfl⟩, le_generate_iff.mpr ?_,
    hasBasis_coclosedCompact.ge_iff.mpr ?_⟩
  · rintro P (rfl | ⟨y, -, rfl⟩)
    · exact hpc
    exact hg y
  intro K hk
  obtain ⟨T, ht, hfin, hcov⟩ :=
    (hk.2.totallyBounded.subset (inter_subset_right (s := C))).exists_subset hr
  have hft : (⋂ y ∈ T, G y) ∈ f := (biInter_mem hfin).mpr fun y hy ↦
    mem_generate_of_mem (mem_insert_of_mem _ ⟨y, (ht hy).1, rfl⟩)
  have hfc : C ∈ f := mem_generate_of_mem (mem_insert _ _)
  refine mem_of_superset (inter_mem hfc hft) fun x hx hxk ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov ⟨hx.1, hxk⟩)
  exact mem_iInter₂.mp hx.2 y hy hxy

/-- The trace of an ultrafilter at infinity is not Cauchy, since otherwise
it would converge to a point having a compact neighbourhood. -/
private theorem filter_at_infinity [UniformSpace X] [CompleteSpace X]
    [WeaklyLocallyCompactSpace X] {p : Ultrafilter (OnePoint X)}
    (hp : (p : Filter (OnePoint X)) ≤ 𝓝 ∞) (hr : range ((↑) : X → OnePoint X) ∈ p)
    {C : Set (OnePoint X)} (hc : C.Countable) (hpc : C ∈ p) :
    ∃ f : Filter (OnePoint X), f.IsCountablyGenerated ∧ (p : Filter (OnePoint X)) ≤ f ∧
      f ≤ 𝓝 ∞ := by
  let j := ((↑) : X → OnePoint X)
  let q := p.comap coe_injective hr
  have hn : ¬ Cauchy (q : Filter X) := by
    intro h
    obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp h
    obtain ⟨K, hk, hkn⟩ := exists_compact_mem_nhds x
    have hm : closure K ∈ q := hx (mem_of_superset hkn subset_closure)
    exact ultrafilter_le_nhds_infty.mp hp _ isClosed_closure hk.closure
      ((p.mem_comap coe_injective hr).mp hm)
  have hqc : j ⁻¹' C ∈ q := preimage_mem_comap hpc
  obtain ⟨f, hf, hqf, hfi⟩ := uniform_filter hn (hc.preimage coe_injective) hqc
  refine ⟨map j f, inferInstance, ?_, tendsto_coe_infty.mono_left hfi⟩
  rw [← map_comap_of_mem (show range j ∈ (p : Filter (OnePoint X)) from hr)]
  exact map_mono hqf

/-- A witness to the third α-property gives a countably generated filter
meeting the same rows infinitely. -/
private theorem filter_of_selection [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    {A : Set X} (hc : A.Countable) (ha : Converges x A) (hk : Captures s A .three) :
    ∃ f : Filter X, f.IsCountablyGenerated ∧ f ≤ 𝓝 x ∧
      ∀ P ∈ f, ∀ j : ℕ, ∃ n > j, (s n ∩ P).Infinite := by
  have : Countable A := hc.to_subtype
  let f := map (Subtype.val : A → X) cofinite
  refine ⟨f, inferInstance, ?_, ?_⟩
  · intro W hw
    apply mem_cofinite.mpr
    exact ((ha W hw).preimage Subtype.val_injective.injOn).subset fun a h ↦ ⟨a.property, h⟩
  intro P hP j
  have hfin : (A \ P).Finite := by
    have ht : ((Subtype.val : A → X) ⁻¹' P)ᶜ.Finite := mem_cofinite.mp hP
    exact (ht.image Subtype.val).subset fun y hy ↦ ⟨⟨y, hy.1⟩, hy.2, rfl⟩
  have hmany : {n | (s n ∩ A).Infinite}.Infinite := hk
  obtain ⟨n, hn, hj⟩ := hmany.exists_gt j
  exact ⟨n, hj, (hn.inter_of_finite_sdiff (t := P)
    (hfin.subset (sdiff_subset_sdiff_left inter_subset_right))).mono
      (inter_subset_inter_left _ inter_subset_left)⟩

/-- Dieudonné completeness and weak local compactness suffice for preservation
of the third α-property under one-point compactification. -/
theorem three_onePoint_dieudonne [t : TopologicalSpace X] [DieudonneCompleteSpace X]
    [WeaklyLocallyCompactSpace X] [h : Space .three X] : Space .three (OnePoint X) := by
  obtain ⟨u, he, hu⟩ := DieudonneCompleteSpace.out (X := X)
  subst t
  apply three_of_row_filters
  intro x s hs
  cases x with
  | coe x =>
    obtain ⟨A, -, hc, -, ha, hk⟩ := amalgamate OnePoint.isOpenEmbedding_coe h x s hs
      (fun he ↦ nomatch he)
    exact filter_of_selection hc ha hk
  | infty =>
    have hv (n : ℕ) : (s n \ range ((↑) : X → OnePoint X)).Finite :=
      (finite_singleton _).subset fun _ hy ↦ OnePoint.notMem_range_coe_iff.mp hy.2
    obtain ⟨p, hp, hc, hr, hit⟩ := row_ultrafilter hs hv
    obtain ⟨f, hf, hpf, hfx⟩ := filter_at_infinity hp hr (countable_iUnion fun n ↦
      (hs n).1) hc
    exact ⟨f, hf, hfx, fun P hP ↦ hit P (hpf hP)⟩

end TopologyByExample.Alpha
