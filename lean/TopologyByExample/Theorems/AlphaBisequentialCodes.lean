/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUltrafilterTests
public import TopologyByExample.Theorems.AlphaOpenCodes
public import TopologyByExample.Theorems.AlphaTwoBisequential
import all TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.CpFanAlpha

/-!
# Analytic negative codes and bisequentiality

For a countably supported ultrafilter at an α₄ point of a Fréchet–Urysohn
space, analytic neighbourhood tests give a decreasing sequence of members
of the ultrafilter converging to the point. A countable space with analytic
topology therefore has α₄ and the Fréchet–Urysohn property exactly when it
is bisequential.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology Function TopologicalSpace MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X} {x : X}

/-- An individual ultrafilter only needs an analytic avoidance ideal
on one support. -/
theorem SelectsOn.ultrafilter_of_analytic [FrechetUrysohnSpace X]
    (h : SelectsOn .four x (range f)) (ha : AnalyticSet (codes (avoidingFamily x f)))
    (p : Ultrafilter X) (hp : (p : Filter X) ≤ 𝓝 x) (hr : range f ∈ p) :
    ∃ B : ℕ → Set X, (∀ n, B n ∈ p) ∧ Antitone B ∧ ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
  let L := {y : X | x ∈ closure {y}}
  by_cases hl : L ∈ p
  · refine ⟨fun _ ↦ L, fun _ ↦ hl, antitone_const, fun V hv ↦ ⟨0, fun y hy ↦ ?_⟩⟩
    obtain ⟨_, hm, rfl⟩ := mem_closure_iff_nhds.mp hy V hv
    exact hm
  have hp' (U : Set X) (hu : U ∈ p) : U ∉ Tests.testFamily x (range f) := by
    have hm : (range f ∩ U) ∩ Lᶜ ∈ p :=
      inter_mem (inter_mem hr hu) (Ultrafilter.compl_mem_iff_notMem.mpr hl)
    have hx : x ∈ closure ((range f ∩ U) ∩ Lᶜ) := mem_closure_iff_ultrafilter.mpr ⟨p, hm, hp⟩
    obtain ⟨A, hA, he⟩ := FanTightness.convergent_subset hx fun _ hy ↦ hy.2
    exact Tests.not_mem_iff.mpr ⟨A, hA.trans inter_subset_left, he⟩
  obtain ⟨P, t, hP, T, ho, he⟩ := Tests.analytic_family f ha
  have ht (q) : T q ∈ Tests.testFamily x (range f) := by
    obtain ⟨I, hi, he⟩ := he.subset (mem_range_self q)
    rw [← he]
    exact fun A hd ha ↦ (testedBy_avoidingFamily x f A hd).mp ha ⟨I, hi⟩
  obtain ⟨E, hE, hc⟩ := h.cover_away hp' (fun K hk ↦ by
    have : PolishSpace K := hk.polishSpace
    infer_instance) T (fun z _ ↦ ho z) ht
  let B (n : ℕ) := range f ∩ ⋂ j ≤ n, (E j)ᶜ
  have hm (n) : B n ∈ p :=
    inter_mem hr ((biInter_mem (finite_Iic n)).mpr fun j _ ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (hE j))
  have hd : Antitone B := fun _ _ h _ hy ↦
    ⟨hy.1, mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hy.2 j (hj.trans h)⟩
  refine ⟨B, hm, hd, fun V hv ↦ ?_⟩
  have hI : f ⁻¹' Vᶜ ∈ avoidingFamily x f := ⟨V, hv, fun _ hy ↦ hy⟩
  obtain ⟨q, hq⟩ := he.symm.subset (mem_image_of_mem (Set.image f) hI)
  obtain ⟨n, hn⟩ := hc q
  refine ⟨n, fun z hz ↦ by_contra fun h ↦ ?_⟩
  refine mem_iInter₂.mp hz.2 n le_rfl (hn ⟨hz.1, ?_⟩)
  rw [hq]
  obtain ⟨i, rfl⟩ := hz.1
  exact ⟨i, h, rfl⟩

/-- Analyticity on each countable support gives the ultrafilter
criterion on every countably supported ultrafilter. -/
theorem Selects.ultrafilter_of_analytic [FrechetUrysohnSpace X] (h : Selects .four x)
    (ha : ∀ f : ℕ → X, x ∈ range f → AnalyticSet (codes (avoidingFamily x f)))
    (p : Ultrafilter X) (hp : (p : Filter X) ≤ 𝓝 x) (C : Set X) (hc : C.Countable)
    (hm : C ∈ p) :
    ∃ B : ℕ → Set X, (∀ n, B n ∈ p) ∧ Antitone B ∧ ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
  obtain ⟨g, hg⟩ := (hc.insert x).exists_eq_range (insert_nonempty _ _)
  have hr := hg.subset (mem_insert x C)
  exact (h.on _).ultrafilter_of_analytic (ha g hr) p hp
    (mem_of_superset hm ((subset_insert _ _).trans hg.subset))

/-- Analytic topology turns the conjunction of Fréchet selection and
α₄ into bisequentiality. -/
theorem bisequential_iff_of_analytic_opens (hf : Surjective f)
    (ha : AnalyticSet (openCodes f)) :
    Bisequential X ↔ FrechetUrysohnSpace X ∧ Space .four X := by
  refine ⟨fun h ↦ ⟨h.frechet, three_four h.ramsey.three⟩, ?_⟩
  rintro ⟨ht, h⟩ x p hp
  exact ((show Selects .four x from h.out x).on _).ultrafilter_of_analytic
    (analytic_avoidingFamily_of_openCodes (hf x) ha) p hp (hf.range_eq.symm ▸ univ_mem)

end TopologyByExample.Alpha
