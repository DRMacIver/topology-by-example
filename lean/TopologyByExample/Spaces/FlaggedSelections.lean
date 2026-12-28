/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FlaggedAlmostP
import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.Basic

/-!
# Sequential pseudocompactness with countably supported tests

A countable sequence of open sets allows restriction of all its
witnesses to a common countable set of flags. The dependencies then
involve countably many array entries. Thin first on the flags and
then on the array blocks that contain these entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.FlaggedCube

open ArrayCube

private theorem thin_trim {D : Set Key} (hc : D.Countable) (t : ℕ → Grid) :
    ∃ (φ : ℕ → ℕ) (s : Grid), StrictMono φ ∧
      Tendsto (fun k ↦ trim D (t (φ k))) atTop (𝓝 s) := by
  classical
  have : Countable D := hc.to_subtype
  let f (n : ℕ) : D → Bool := fun i ↦ t n i.val
  obtain ⟨g, φ, hφ, hg⟩ := SeqCompactSpace.tendsto_subseq f
  let s : Grid := fun i ↦ if h : i ∈ D then g ⟨i, h⟩ else false
  refine ⟨φ, s, hφ, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  by_cases h : i ∈ D
  · simpa only [trim, h, ite_true, s, dite_eq_left, f, Function.comp_def] using
      tendsto_pi_nhds.mp hg ⟨i, h⟩
  simp only [trim, h, ite_false, s]
  exact tendsto_const_nhds

private def fibre (D : Set Key) (p : Base) :=
  {q : Base | p.val.1 = q.val.1 ∧ EqOn p.val.2 q.val.2 D}

private theorem finite_levels {D : Set Key} (hc : D.Countable) (p : ℕ → Base)
    (hl : ∀ n, (p n).val.1 ≠ ∞) :
    ∃ (w : Base) (φ : ℕ → ℕ), StrictMono φ ∧
      ∀ V ∈ 𝓝 w, ∀ᶠ k in atTop, (V ∩ fibre D (p (φ k))).Nonempty := by
  choose l he using fun n ↦ OnePoint.ne_infty_iff_exists.mp (hl n)
  let x n := (p n).val.2
  have hv (n) : Valid PrefixCube.rules (l n) (x n) := (p n).property _ (he n).symm
  have hfin (n b) : (exceptions (l n) (x n) b).Finite :=
    Set.Finite.of_finite_image (Set.toFinite _) (hv n b)
  refine extract_supported (U := fun n ↦ fibre D (p n)) hv hfin (hc.image Prod.fst) ?_
  exact fun n _ _ h ↦ ⟨(he n).symm, fun i hi ↦ (h i (mem_image_of_mem _ hi)).symm⟩

private theorem array_subseq {D : Set Key} (hc : D.Countable) (p : ℕ → Base) :
    ∃ (w : Base) (φ : ℕ → ℕ), StrictMono φ ∧
      ∀ V ∈ 𝓝 w, ∀ᶠ k in atTop, (V ∩ fibre D (p (φ k))).Nonempty := by
  by_cases h : ∃ᶠ n in atTop, (p n).val.1 = ∞
  · obtain ⟨φ, hφ, hl⟩ := extraction_of_frequently_atTop h
    obtain ⟨ψ, z, hψ, hz⟩ := thin_trim hc fun k ↦ (p (φ k)).val.2
    have ht : Continuous (topPoint PrefixCube.rules) :=
      (continuous_const.prodMk continuous_id).subtype_mk _
    refine ⟨topPoint PrefixCube.rules z, φ ∘ ψ, hφ.comp hψ, fun V hv ↦ ?_⟩
    refine ((ht.continuousAt.tendsto.comp hz).eventually hv).mono fun k hk ↦ ?_
    exact ⟨_, hk, hl _, fun _ hi ↦ (trim_eq hi _).symm⟩
  obtain ⟨φ, hφ, hl⟩ := extraction_of_frequently_atTop (not_frequently.mp h).frequently
  obtain ⟨w, ψ, hψ, hw⟩ := finite_levels hc (p ∘ φ) hl
  exact ⟨w, φ ∘ ψ, hφ.comp hψ, hw⟩

/-- The countably supported demands preserve sequential pseudocompactness. -/
theorem sequentiallyPseudocompact : SequentiallyPseudocompactSpace Space := by
  intro U ho hn
  choose p hp using hn
  choose S hc hs using fun n ↦ cylinder ((ho n).mem_nhds (hp n))
  obtain ⟨D, hd, hD, ht⟩ := enlarge (countable_iUnion hc)
  obtain ⟨φ, t, hφ, hlim⟩ := thin_trim hD fun n ↦ (p n).val.2
  obtain ⟨w, ψ, hψ, hw⟩ := array_subseq hD fun k ↦ (p (φ k)).val.1
  let f := φ ∘ ψ
  have h : ∀ V ∈ 𝓝 (w, t), ∀ᶠ k in atTop, ∃ q : Space, q.val ∈ V ∧ q ∈ U (f k) := by
    intro V hv
    obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp hv
    filter_upwards [hw A ha, (hlim.comp hψ.tendsto_atTop).eventually hb] with k hk hm
    obtain ⟨z, hz, hl, he⟩ := hk
    let q : Space := ⟨(z, trim D (p (f k)).val.2), valid_trim ht (p (f k)) z hl he⟩
    refine ⟨q, hsub ⟨hz, hm⟩, hs (f k) q ⟨hl, fun i hi ↦ ?_⟩⟩
    have hi' := hd (mem_iUnion.mpr ⟨f k, hi⟩)
    exact ⟨he hi', (trim_eq hi' _).symm⟩
  have hm : (w, t) ∈ carrier := by
    rw [← FlaggedCube.isClosed_carrier.closure_eq]
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    obtain ⟨_, q, hq, -⟩ := (h V (hv.mem_nhds hx)).exists
    exact ⟨q.val, hq, q.property⟩
  refine ⟨⟨(w, t), hm⟩, f, hφ.comp hψ, fun V hv ↦ ?_⟩
  obtain ⟨W, hwv, hwo, hwx⟩ := mem_nhds_iff.mp hv
  obtain ⟨A, ha, rfl⟩ := isOpen_induced_iff.mp hwo
  refine (h A (ha.mem_nhds hwx)).mono ?_
  rintro k ⟨q, hq, hu⟩
  exact ⟨q, hwv hq, hu⟩

end TopologyByExample.FlaggedCube
