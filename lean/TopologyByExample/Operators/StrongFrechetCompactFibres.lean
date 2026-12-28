/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongFrechetUrysohn
public import TopologyByExample.Theorems.MetacompactEscape
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.TypeStar

/-!
# Strong Fréchet selection via compact fibres

If the image filter has a cluster point, keep the selection outside
a compact neighbourhood of the corresponding fibre. Otherwise
metacompactness lets the images escape all compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map with compact fibres into a first-countable metacompact
Hausdorff
space makes strong selection extend across infinity. -/
theorem StronglyFrechetUrysohn.onePoint_of_metacompact_fibres [LocallyCompactSpace X] [T2Space X]
    [Nonempty Y] [MetacompactSpace Y] [FirstCountableTopology Y] [T2Space Y]
    (h : StronglyFrechetUrysohn X) {f : X → Y} (hf : Continuous f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) : StronglyFrechetUrysohn (OnePoint X) := by
  intro A z hd hz
  induction z using OnePoint.rec with
  | coe x => exact h.at_open_image continuous_coe isOpenMap_coe A x hd hz
  | infty =>
    let F := ⨅ n, 𝓝[A n] (∞ : OnePoint X)
    have hF (n : ℕ) : F ≤ 𝓝[A n] ∞ := iInf_le _ n
    have : F.NeBot := iInf_neBot_of_directed'
      (fun m n ↦ ⟨max m n, nhdsWithin_mono _ (hd (le_max_left _ _)),
        nhdsWithin_mono _ (hd (le_max_right _ _))⟩)
      fun n ↦ mem_closure_iff_nhdsWithin_neBot.mp (hz n)
    let g : OnePoint X → Y := fun p ↦ p.elim (Classical.arbitrary Y) f
    by_cases hcl : ∃ y, ClusterPt y (map g F)
    · obtain ⟨y, hy⟩ := hcl
      obtain ⟨K, hk, hsub, -⟩ := exists_compact_between (hc y) isOpen_univ (subset_univ _)
      obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
      have havoid : ∀ᶠ p in F, p ∉ OnePoint.some '' K :=
        ((hF 0).trans nhdsWithin_le_nhds)
          ((isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩).mem_nhds infty_notMem_image_coe)
      have hsel (n : ℕ) : ∃ p, g p ∈ V n ∧ p ∈ A n ∧ p ∉ OnePoint.some '' K := by
        have hm : ∀ᶠ p in F, p ∈ A n := hF n self_mem_nhdsWithin
        have hfreq : ∃ᶠ p in F, g p ∈ V n := MapClusterPt.frequently hy (hv.mem n)
        exact (hfreq.and_eventually (hm.and havoid)).exists
      choose a ha hm he using hsel
      have ht : Tendsto (g ∘ a) atTop (𝓝 y) := by
        refine hv.toHasBasis.tendsto_right_iff.mpr fun n _ ↦ ?_
        exact (eventually_ge_atTop n).mono fun i hi ↦ hv.antitone hi (ha i)
      refine ⟨a, hm, hasBasis_nhds_infty.tendsto_right_iff.mpr fun L hL ↦ ?_⟩
      have ho : IsOpen (f '' (L \ interior K))ᶜ :=
        ((hL.2.diff isOpen_interior).image hf).isClosed.isOpen_compl
      have hmiss : y ∈ (f '' (L \ interior K))ᶜ := by
        rintro ⟨x, hx, hy⟩
        exact hx.2 (hsub hy)
      filter_upwards [ht (ho.mem_nhds hmiss)] with n hn
      cases e : a n using OnePoint.rec with
      | infty => exact Or.inr rfl
      | coe x =>
        refine Or.inl ⟨x, fun hx ↦ ?_, rfl⟩
        change g (a n) ∉ f '' (L \ interior K) at hn
        rw [e] at hn
        exact hn ⟨x, ⟨hx, fun hi ↦ he n ⟨x, interior_subset hi, e.symm⟩⟩, rfl⟩
    obtain ⟨a, ha, he⟩ := MetacompactSpace.select_escaping hcl hd
      (fun n ↦ hF n self_mem_nhdsWithin)
    refine ⟨a, ha, hasBasis_nhds_infty.tendsto_right_iff.mpr fun L hL ↦ ?_⟩
    filter_upwards [he (f '' L) (hL.2.image hf)] with n hn
    cases e : a n using OnePoint.rec with
    | infty => exact Or.inr rfl
    | coe x =>
      rw [e] at hn
      exact Or.inl ⟨x, fun hx ↦ hn ⟨x, hx, rfl⟩, rfl⟩

/-- A continuous map with compact fibres into a first-countable compact Hausdorff
space makes strong selection extend across infinity. -/
theorem StronglyFrechetUrysohn.onePoint_of_compact_fibres [LocallyCompactSpace X] [T2Space X]
    [Nonempty Y] [CompactSpace Y] [FirstCountableTopology Y] [T2Space Y]
    (h : StronglyFrechetUrysohn X) {f : X → Y} (hf : Continuous f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) : StronglyFrechetUrysohn (OnePoint X) :=
  h.onePoint_of_metacompact_fibres hf hc

end TopologyByExample
