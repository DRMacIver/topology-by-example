/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerGraphPerturbations
public import Mathlib.Topology.GDelta.Basic

/-!
# Avoiding closed sets with thin vertical sections

A continuous real graph on a compact zero-dimensional space can be perturbed
to miss a closed set with nowhere-dense vertical sections, while retaining
finitely many graph points that already miss the closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X]

/-- A finite clopen partition turns compatible local constant choices into a continuous map. -/
theorem exists_map_of_local_choices (f : C(X, ℝ)) (F : Finset (X × ℝ))
    (E : Set (X × ℝ)) (hE : IsClosed E) {ε : ℝ} (hε : 0 < ε)
    (hy : ∀ x : X, ∃ y : ℝ, dist y (f x) < ε ∧ (x, y) ∉ E ∧
      ∀ p ∈ F, p.1 = x → y = p.2) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ x, (x, g x) ∉ E) ∧
      ∀ p ∈ F, g p.1 = p.2 := by
  classical
  choose y hyd hyE hyp using hy
  let A (x : X) : Set X :=
    Prod.fst '' {p : X × ℝ | p ∈ F ∧ y x ≠ p.2}
  have hAc (x : X) : IsClosed (A x) :=
    ((show {p : X × ℝ | p ∈ F ∧ y x ≠ p.2}.Finite from
      F.finite_toSet.subset fun _ h ↦ h.1).image Prod.fst).isClosed
  have hxA (x : X) : x ∉ A x := by
    rintro ⟨p, ⟨hp, hpy⟩, hpx⟩
    exact hpy (hyp x p hp hpx)
  let V (x : X) : Set X :=
    {z | (z, y x) ∉ E} ∩ {z | dist (y x) (f z) < ε} ∩ (A x)ᶜ
  have hVo (x : X) : IsOpen (V x) :=
    ((hE.isOpen_compl.preimage (continuous_id.prodMk continuous_const)).inter
      (isOpen_lt (continuous_const.dist f.continuous) continuous_const)).inter
        (hAc x).isOpen_compl
  have hxV (x : X) : x ∈ V x := ⟨⟨hyE x, hyd x⟩, hxA x⟩
  choose U hUc hxU hUV using fun x ↦ exists_isClopen_mem_of_isOpen (hVo x) (hxV x)
  obtain ⟨I, hI⟩ := isCompact_univ.elim_finite_subcover U (fun x ↦ (hUc x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  let D : I → Set X := fun i ↦ U i
  obtain ⟨C, hCc, _, hCD, hcover, hdis⟩ := exists_clopen_partition_of_clopen_cover
    (Z := fun _ : I ↦ (∅ : Set X)) (D := D) (fun _ ↦ isClosed_empty)
    (fun i ↦ hUc i) (fun _ ↦ empty_subset _)
    (by intro i hi j hj hij; simp)
  have hcont (i : I) : Continuous ((C i).indicator (fun _ ↦ y i)) :=
    (hCc i).continuous_indicator continuous_const
  let g : C(X, ℝ) := ⟨fun x ↦ ∑ i : I, (C i).indicator (fun _ ↦ y i) x,
    by fun_prop⟩
  have hchoose (x : X) : ∃ i : I, x ∈ C i := by
    have hx : x ∈ ⋃ i : I, D i := by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hI (mem_univ x))
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩
    exact mem_iUnion.mp (hcover hx)
  have hvalue (x : X) (i : I) (hxi : x ∈ C i) : g x = y i := by
    change (∑ j : I, (C j).indicator (fun _ ↦ y j) x) = y i
    rw [Finset.sum_eq_single i]
    · exact indicator_of_mem hxi _
    · intro j _ hji
      apply indicator_of_notMem
      intro hxj
      exact Set.disjoint_left.mp (hdis (mem_univ j) (mem_univ i) hji) hxj hxi
    · simp
  refine ⟨g, (ContinuousMap.dist_lt_iff hε).mpr ?_, ?_, ?_⟩
  · intro x
    obtain ⟨i, hxi⟩ := hchoose x
    rw [hvalue x i hxi]
    exact (hUV i (hCD i hxi)).1.2
  · intro x
    obtain ⟨i, hxi⟩ := hchoose x
    rw [hvalue x i hxi]
    exact (hUV i (hCD i hxi)).1.1
  · intro p hp
    obtain ⟨i, hpi⟩ := hchoose p.1
    rw [hvalue p.1 i hpi]
    by_contra hne
    exact (hUV i (hCD i hpi)).2 ⟨p, ⟨hp, hne⟩, rfl⟩

/-- A thin closed obstacle can be avoided while preserving finitely many safe graph points. -/
theorem exists_pinned_avoid_closed (f : C(X, ℝ)) (F : Finset (X × ℝ))
    (hF : ∀ p ∈ F, f p.1 = p.2) (E : Set (X × ℝ)) (hE : IsClosed E)
    (hthin : ∀ x : X, IsNowhereDense {y : ℝ | (x, y) ∈ E})
    (hFE : ∀ p ∈ F, p ∉ E) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ x, (x, g x) ∉ E) ∧
      ∀ p ∈ F, g p.1 = p.2 := by
  apply exists_map_of_local_choices f F E hE hε
  intro x
  by_cases hx : ∃ p ∈ F, p.1 = x
  · obtain ⟨p, hp, hpx⟩ := hx
    refine ⟨f x, by simpa using hε, ?_, ?_⟩
    · simpa only [← hpx, hF p hp, Prod.eta] using hFE p hp
    · intro q hq hqx
      simpa only [← hqx] using hF q hq
  · have hc : IsClosed {y : ℝ | (x, y) ∈ E} :=
      hE.preimage (continuous_const.prodMk continuous_id)
    have hd : Dense {y : ℝ | (x, y) ∉ E} :=
      interior_eq_empty_iff_dense_compl.mp (hc.isNowhereDense_iff.mp (hthin x))
    obtain ⟨y, hyb, hyE⟩ := hd.inter_open_nonempty (Metric.ball (f x) ε)
      Metric.isOpen_ball ⟨f x, by simpa using hε⟩
    exact ⟨y, hyb, hyE, fun p hp hpx ↦ False.elim (hx ⟨p, hp, hpx⟩)⟩

omit [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X] in
/-- Dense complements of all vertical sections give a dense complement in the product. -/
theorem dense_compl_of_dense_sections (E : Set (X × ℝ))
    (hE : ∀ x : X, Dense {y : ℝ | (x, y) ∉ E}) : Dense Eᶜ := by
  rintro ⟨x, y⟩
  have hc : Continuous (fun z : ℝ ↦ (x, z)) := continuous_const.prodMk continuous_id
  apply closure_mono (show (fun z : ℝ ↦ (x, z)) '' {z | (x, z) ∉ E} ⊆ Eᶜ from ?_)
    (mem_closure_image hc.continuousAt (hE x y))
  rintro _ ⟨z, hz, rfl⟩
  exact hz

omit [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X] in
/-- A dense set remains dense after deleting a closed set with nowhere-dense sections. -/
theorem dense_sdiff_of_thin_closed {T E : Set (X × ℝ)} (hT : Dense T) (hE : IsClosed E)
    (hthin : ∀ x : X, IsNowhereDense {y : ℝ | (x, y) ∈ E}) : Dense (T \ E) := by
  have hd : Dense Eᶜ := dense_compl_of_dense_sections E fun x ↦
    interior_eq_empty_iff_dense_compl.mp
      ((hE.preimage (continuous_const.prodMk continuous_id)).isNowhereDense_iff.mp (hthin x))
  exact hT.inter_of_isOpen_right hd hE.isOpen_compl

omit [ZeroDimensionalSpace X] [T1Space X] in
/-- Avoidance of a closed obstacle by a graph has a positive uniform stability margin. -/
theorem exists_avoidance_radius (f : C(X, ℝ)) (E : Set (X × ℝ))
    (hE : IsClosed E) (hf : ∀ x, (x, f x) ∉ E) :
    ∃ r : ℝ, 0 < r ∧ ∀ g : C(X, ℝ), dist g f ≤ 2 * r → ∀ x, (x, g x) ∉ E := by
  have he : ∀ᶠ g : C(X, ℝ) in 𝓝 f, ∀ x, (x, g x) ∉ E := by
    have h := isCompact_univ.eventually_forall_of_forall_eventually
      (x₀ := f) (P := fun g x ↦ (x, g x) ∉ E) fun x _ ↦ ?_
    · simpa only [mem_univ, forall_true_left] using h
    · have hc : Continuous (fun p : C(X, ℝ) × X ↦ (p.2, p.1 p.2)) :=
        continuous_snd.prodMk continuous_eval
      exact (hE.isOpen_compl.preimage hc).mem_nhds (hf x)
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp he
  refine ⟨δ / 4, by positivity, ?_⟩
  intro g hg
  exact hsub (show dist g f < δ by linarith)

/-- A dense-set hit can reuse an old pin, even when the old pins lie outside the new dense set. -/
theorem exists_pinned_hit_or_old (T : Set (X × ℝ)) (hT : Dense T) (f : C(X, ℝ))
    (F : Finset (X × ℝ)) (hF : ∀ p ∈ F, f p.1 = p.2)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), ∃ p, (p ∈ F ∨ p ∈ T) ∧ p.1 ∈ U ∧ g p.1 = p.2 ∧
      dist g f < ε ∧ ∀ q ∈ F, g q.1 = q.2 := by
  classical
  by_cases hp : ∃ p ∈ F, p.1 ∈ U
  · obtain ⟨p, hpF, hpU⟩ := hp
    exact ⟨f, p, Or.inl hpF, hpU, hF p hpF, by simpa using hε, hF⟩
  · let V : Set (X × ℝ) := {p | p.1 ∈ U ∧ dist p.2 (f p.1) < ε}
    have hVo : IsOpen V := (hU.preimage continuous_fst).inter
      (isOpen_lt (continuous_snd.dist (f.continuous.comp continuous_fst)) continuous_const)
    obtain ⟨x, hx⟩ := hUne
    have hVne : V.Nonempty := ⟨(x, f x), hx, by simpa using hε⟩
    obtain ⟨p, hpV, hpT⟩ := hT.inter_open_nonempty V hVo hVne
    have hnew : ∀ q ∈ F, q.1 ≠ p.1 := by
      intro q hq he
      exact hp ⟨q, hq, he ▸ hpV.1⟩
    obtain ⟨g, hgdist, hgp, hgF⟩ := exists_pinned_modification f F hε hnew hpV.2
    exact ⟨g, p, Or.inr hpT, hpV.1, hgp, hgdist,
      fun q hq ↦ (hgF q hq).trans (hF q hq)⟩

end TopologyByExample.MillerGraphs
