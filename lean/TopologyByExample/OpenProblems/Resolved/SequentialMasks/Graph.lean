/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialMasks.Family
public import TopologyByExample.OpenProblems.TopologicalGroups
import all TopologyByExample.OpenProblems.Resolved.RowFormsFrechet

/-!
# A graph group of sequential order two

A countable exceptional set of coordinates does not obstruct subsequential
convergence. Taking sequential limits first above a fixed point in the
metrizable base and then in the Σ-product fiber recovers the closure.
The array of unit vectors, with markers on a reserved row, witnesses the
failure of the Fréchet property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SequentialMasks

open RowForms Masks

variable {χ : Family}

private theorem converges (h : Good χ) (a : ℕ → group χ) :
    ∃ (t : ℕ → ℕ) (y : group χ), Tendsto t atTop atTop ∧ Tendsto (a ∘ t) atTop (𝓝 y) := by
  classical
  let b (n) := (a n).val.1
  obtain ⟨x, φ, hφ, hx⟩ := CompactSpace.tendsto_subseq b
  let z (n) := b (φ n) - x
  have hz : Tendsto z atTop (𝓝 0) := by
    simpa only [sub_self, z, comp_apply] using hx.sub (tendsto_const_nhds (x := x))
  obtain ⟨g, E, hg, he, ht⟩ := h.tail z hz
  let D := E ∪ ⋃ n, {i | (a n).val.2 i ≠ χ i (a n).val.1}
  have hd : D.Countable := he.union (countable_iUnion fun n ↦ (a n).property)
  have : Countable D := hd.to_subtype
  let v (n : ℕ) (i : D) := (a (φ (g n))).val.2 i
  obtain ⟨w, ψ, hψ, hw⟩ := CompactSpace.tendsto_subseq v
  let y (i : OmegaOne) := if hi : i ∈ D then w ⟨i,hi⟩ else χ i x
  have hy : (x,y) ∈ group χ :=
    hd.mono fun i hi ↦ by_contra fun hn ↦ hi (dite_eq_right hn)
  let t := φ ∘ g ∘ ψ
  have hl := hg.comp hψ.tendsto_atTop
  refine ⟨t, ⟨_,hy⟩, hφ.tendsto_atTop.comp hl, tendsto_subtype_rng.mpr
    (Tendsto.prodMk_nhds (hx.comp hl) (tendsto_pi_nhds.mpr ?_))⟩
  intro i
  change Tendsto (fun n ↦ (a (t n)).val.2 i) atTop (𝓝 (y i))
  by_cases hi : i ∈ D
  · rw [show y i = w ⟨i,hi⟩ from dite_eq_left hi]
    exact tendsto_pi_nhds.mp hw ⟨i,hi⟩
  rw [show y i = χ i x from dite_eq_right hi]
  have heq (n) : (a n).val.2 i = χ i (b n) :=
    by_contra fun h ↦ hi (.inr (mem_iUnion.mpr ⟨n,h⟩))
  apply tendsto_const_nhds.congr'
  filter_upwards [hψ.tendsto_atTop.eventually (ht i fun h ↦ hi (.inl h))] with n hn
  rw [heq]
  exact (sub_eq_zero.mp ((map_sub (χ i) _ _).symm.trans hn)).symm

theorem compact_graph (h : Good χ) : CountablyCompactSpace (group χ) := by
  apply isCountablyCompact_univ_iff.mp
  refine IsCountablyCompact.of_seq_clusterPt fun a _ ↦ ?_
  obtain ⟨t,y,ht,hy⟩ := converges h a
  exact ⟨y, mem_univ _, MapClusterPt.of_comp ht hy.mapClusterPt⟩

theorem order_two (h : Good χ) : HasFiniteSequentialOrderLe (group χ) 2 := by
  intro A
  change seqClosure (seqClosure A) = closure A
  refine subset_antisymm
    (seqClosure_subset_closure.trans
      (closure_minimal seqClosure_subset_closure isClosed_closure)) ?_
  intro x hx
  let B := {y : group χ | y.val.1 = x.val.1 ∧ y ∈ seqClosure A}
  have hb : x ∈ closure B := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
    let g (y : group χ) := y.val.1
    have hg : Continuous g := continuous_fst.comp continuous_subtypeVal
    have hA : x ∈ closure (A ∩ V) := by
      refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨y, ⟨hy, hyV⟩, hyA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hv)
      exact ⟨y, hy, hyA, hyV⟩
    have hcl := image_closure_subset_closure_image hg (mem_image_of_mem _ hA)
    obtain ⟨a, ha, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hcl
    choose u hu he using ha
    obtain ⟨t, y, ht', hy⟩ := converges h u
    refine ⟨y, hs (hc.mem_of_tendsto hy (Eventually.of_forall fun n ↦ (hu (t n)).2)),
      tendsto_nhds_unique ((hg.tendsto _).comp hy) ?_, u ∘ t, fun n ↦ (hu (t n)).1, hy⟩
    exact (ht.comp ht').congr fun n ↦ (he (t n)).symm
  obtain ⟨u, hu, ht⟩ := RowForms.fiber hb (fun _ hy ↦ hy.1)
  exact ⟨u, fun n ↦ (hu n).2, ht⟩

theorem sequential (h : Good χ) : SequentialSpace (group χ) := by
  refine ⟨fun A ha ↦ ?_⟩
  have he : seqClosure (seqClosure A) = closure A := order_two h A
  rw [ha.seqClosure_eq, ha.seqClosure_eq] at he
  exact he.symm ▸ isClosed_closure

private def spike (χ : Family) (r k : ℕ) : group χ :=
  ⟨(unit r k, fun i ↦ χ i (unit r k)), show {i | χ i (unit r k) ≠ χ i (unit r k)}.Countable
    by simp⟩

private theorem row_null (h : Good χ) (r : ℕ) : Tendsto (spike χ r) atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (unit_null r) (tendsto_pi_nhds.mpr ?_))
  exact fun i ↦ tendsto_const_nhds.congr' ((h.rows i r).mono fun _ he ↦ he.symm)

private def tagged (χ : Family) (i : I) := spike χ 0 i.1 + spike χ (i.1+1) i.2

theorem not_frechet (h : Good χ) : ¬ FrechetUrysohnSpace (group χ) := by
  intro hf
  have hc : (0 : group χ) ∈ closure (range (tagged χ)) := by
    refine isClosed_closure.mem_of_tendsto (row_null h 0) (.of_forall fun r ↦ ?_)
    have ht : Tendsto (fun n ↦ tagged χ (r,n)) atTop (𝓝 (spike χ 0 r)) := by
      simpa only [add_zero, tagged] using
        (tendsto_const_nhds (x := spike χ 0 r)).add (row_null h (r+1))
    exact mem_closure_of_tendsto ht (.of_forall fun n ↦ mem_range_self (r,n))
  obtain ⟨u, hu, ht⟩ := hf.closure_subset_seqClosure _ hc
  choose a ha using hu
  have htag : Tendsto (tagged χ ∘ a) atTop (𝓝 0) := ht.congr fun n ↦ (ha n).symm
  have he (r) : ∀ᶠ n in atTop, (a n).1 ≠ r := by
    have h0 := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp htag).fst_nhds (0,r)
    have hh : ∀ᶠ n in atTop, (tagged χ (a n)).val.1 (0,r) = 0 :=
      h0.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [hh] with n hn hr
    change unit 0 (a n).1 (0,r) + unit ((a n).1+1) (a n).2 (0,r) = 0 at hn
    rw [hr] at hn
    simp [unit] at hn
  have hr : Tendsto (fun n ↦ (a n).1) atTop atTop := by
    refine tendsto_atTop.mpr fun k ↦ ?_
    filter_upwards [(eventually_all_finite (finite_Iio k)).mpr (fun r _ ↦ he r)] with n hn
    exact le_of_not_gt fun h ↦ hn _ h rfl
  let b (n) : I := ((a n).1+1, (a n).2)
  have hb : Tendsto (fun n ↦ spike χ (b n).1 (b n).2) atTop (𝓝 0) := by
    simpa only [comp_def, tagged, add_sub_cancel_left, sub_zero] using
      htag.sub ((row_null h 0).comp hr)
  have hfin (i) : (range b ∩ hits (χ i)).Finite := by
    have hh : ∀ᶠ n in atTop, χ i (unit (b n).1 (b n).2) = 0 :=
      (tendsto_pi_nhds.mp (tendsto_subtype_rng.mp hb).snd_nhds i).eventually
        ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    obtain ⟨N,hN⟩ := eventually_atTop.mp hh
    apply ((finite_Iio N).image b).subset
    rintro _ ⟨⟨n,rfl⟩,hne⟩
    exact ⟨n, lt_of_not_ge (fun h ↦ hne (hN _ h)), rfl⟩
  obtain ⟨n, hn⟩ := h.detects _ hfin
  obtain ⟨m, hm⟩ := (hr.eventually (eventually_ge_atTop n)).exists
  exact (Nat.not_succ_le_self _)
    ((hn (mem_image_of_mem Prod.fst (mem_range_self m))).trans hm)

end TopologyByExample.OpenProblems.Resolved.SequentialMasks
