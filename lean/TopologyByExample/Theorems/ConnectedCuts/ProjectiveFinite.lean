/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.BorelConditions

/-!
# Finite operations at the second projective level

For a union of projections with nonempty witness spaces we may
retain a witness for each side and test the disjunction. The empty
witness cases reduce to the other projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

open MeasureTheory TopologicalSpace

namespace TopologyByExample.DescriptiveSetTheory

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] {A B : Set X}

theorem Sigma12.of_coanalytic (h : AnalyticSet Aᶜ) : Sigma12 A := by
  refine ⟨Unit, inferInstance, Prod.fst ⁻¹' A, inferInstance,
    coanalytic_preimage_of_continuous continuous_fst h, ?_⟩
  exact fun x ↦ ⟨fun hx ↦ ⟨(), hx⟩, fun ⟨_, hx⟩ ↦ hx⟩

theorem Pi12.of_analytic (h : AnalyticSet A) : Pi12 A :=
  Sigma12.of_coanalytic (by rwa [compl_compl])

theorem Pi12.of_borel (h : MeasurableSet[borel X] A) : Pi12 A :=
  Pi12.of_coanalytic (borel_coanalytic h)

theorem Sigma12.union (ha : Sigma12 A) (hb : Sigma12 B) : Sigma12 (A ∪ B) := by
  by_cases he : A.Nonempty
  swap
  · rwa [not_nonempty_iff_eq_empty.mp he, empty_union]
  by_cases he' : B.Nonempty
  swap
  · rwa [not_nonempty_iff_eq_empty.mp he', union_empty]
  obtain ⟨P, _, R, hp, hr, ha⟩ := ha
  obtain ⟨Q, _, S, hq, hs, hb⟩ := hb
  obtain ⟨x, hx⟩ := he
  obtain ⟨y, hy⟩ := he'
  obtain ⟨p, _⟩ := (ha x).mp hx
  obtain ⟨q, _⟩ := (hb y).mp hy
  let f := fun t : X × P × Q ↦ (t.1, t.2.1)
  let g := fun t : X × P × Q ↦ (t.1, t.2.2)
  have hf : Continuous f := continuous_fst.prodMk (continuous_fst.comp continuous_snd)
  have hg : Continuous g := continuous_fst.prodMk (continuous_snd.comp continuous_snd)
  refine ⟨P × Q, inferInstance, f ⁻¹' R ∪ g ⁻¹' S, inferInstance,
    coanalytic_union (coanalytic_preimage_of_continuous hf hr)
      (coanalytic_preimage_of_continuous hg hs), ?_⟩
  intro z
  rw [mem_union, ha, hb]
  constructor
  · rintro (⟨u, hu⟩ | ⟨v, hv⟩)
    · exact ⟨(u, q), .inl hu⟩
    exact ⟨(p, v), .inr hv⟩
  rintro ⟨⟨u, v⟩, hu | hv⟩
  · exact .inl ⟨u, hu⟩
  exact .inr ⟨v, hv⟩

theorem Pi12.inter (ha : Pi12 A) (hb : Pi12 B) : Pi12 (A ∩ B) := by
  rw [Pi12, compl_inter]
  exact Sigma12.union ha hb

theorem Pi12.union (ha : Pi12 A) (hb : Pi12 B) : Pi12 (A ∪ B) := by
  rw [Set.union_eq_iUnion]
  apply Pi12.iUnion
  rintro (_ | _)
  · exact hb
  exact ha

end TopologyByExample.DescriptiveSetTheory
