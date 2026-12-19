/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Cardinality of spaces with a Gδ diagonal and countable extent

Close a small subset under witnesses missed by countable families of
diagonal sections. A point outside the resulting set would give such a
family covering the set, using maximal separated families of centres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.DiagonalExtent

variable {X : Type*} [TopologicalSpace X]

private theorem cover [T1Space X] (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s))
    (B : X → Set X) (hs : ∀ x y, y ∈ B x → x ∈ B y)
    (ho : ∀ x : X, ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ z ∈ U, z ∈ B y) (A : Set X) :
    ∃ D ⊆ A, D.Countable ∧ ∀ x ∈ A, ∃ y ∈ D, x ∈ B y := by
  let P : Set (Set X) := {D | D ⊆ A ∧ D.Pairwise fun x y ↦ y ∉ B x}
  obtain ⟨D, ⟨hd, hp⟩, hm⟩ := zorn_subset P fun c hc hh ↦
    ⟨⋃₀ c, ⟨sUnion_subset fun d h ↦ (hc h).1,
      (pairwise_sUnion hh.directedOn).mpr fun d h ↦ (hc h).2⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  refine ⟨D, hd, ?_, fun x hx ↦ ?_⟩
  · by_contra hn
    obtain ⟨x, h⟩ := he _ hn
    obtain ⟨U, hu, hb⟩ := ho x
    obtain ⟨y, ⟨hy, hyD⟩, hyx⟩ := accPt_iff_nhds.mp h U hu
    obtain ⟨z, ⟨⟨hz, hzy⟩, hzD⟩, -⟩ := accPt_iff_nhds.mp h _
      (inter_mem hu (isClosed_singleton.isOpen_compl.mem_nhds (show x ∉ {y} from hyx.symm)))
    exact hp hzD hyD hzy (hb z hz y hy)
  · by_contra! h
    have hi : insert x D ∈ P := by
      refine ⟨insert_subset hx hd, ?_⟩
      rintro y (rfl | hy) z (rfl | hz) hne
      · exact (hne rfl).elim
      · exact fun h' ↦ h z hz (hs _ _ h')
      · exact h y hy
      · exact hp hy hz hne
    obtain ⟨U, hu, hb⟩ := ho x
    exact h x (hm hi (subset_insert x D) (mem_insert x D))
      (hb x (mem_of_mem_nhds hu) x (mem_of_mem_nhds hu))

/-- Countable extent and a Gδ diagonal bound the cardinality by the continuum. -/
theorem bound (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s))
    (hg : IsGδ (diagonal X)) : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with h | ⟨⟨x₀⟩⟩
  · simp
  have := t1Space_of_gdeltaPoints (gdeltaPoints_of_gdeltaDiagonal hg)
  obtain ⟨W, hw, hd⟩ := hg.eq_iInter_nat
  let B (n : ℕ) (x : X) := {y | (x, y) ∈ W n ∧ (y, x) ∈ W n}
  have ho (n) (x : X) : ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ z ∈ U, z ∈ B n y := by
    have hx : (x, x) ∈ W n := mem_iInter.mp (hd ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp ((hw n).mem_nhds hx)
    exact ⟨U ∩ V, inter_mem hu hv, fun y hy z hz ↦
      ⟨hs (show (y, z) ∈ U ×ˢ V from ⟨hy.1, hz.2⟩),
       hs (show (z, y) ∈ U ×ˢ V from ⟨hz.1, hy.2⟩)⟩⟩
  let F (s : ℕ → X) (i : ℕ → ℕ) := (⋃ n, B (i n) (s n))ᶜ
  let pick (s : ℕ → X) (i : ℕ → ℕ) :=
    if h : (F s i).Nonempty then h.choose else x₀
  have hf (s : ℕ → X) : #(range (pick s)) ≤ 𝔠 := by
    simpa [aleph0_power_aleph0] using mk_range_le_lift (f := pick s)
  obtain ⟨H, h₀, hsize, hclosed⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 (fun s ↦ range (pick s)) hf x₀
  suffices H = univ by simpa [this] using hsize
  refine eq_univ_of_forall fun p ↦ ?_
  by_contra hp
  let A (n : ℕ) := {x ∈ H | p ∉ B n x}
  choose D hs hc hcov using fun n ↦ cover he (B n) (fun _ _ h ↦ h.symm) (ho n) (A n)
  let P := ⋃ n : ℕ, (fun x ↦ (x, n)) '' D n
  have hP : P.Countable := countable_iUnion fun n ↦ (hc n).image _
  have hmem (x : X) (hx : x ∈ H) : ∃ a ∈ P, x ∈ B a.2 a.1 := by
    have h : (x, p) ∉ ⋂ n, W n := by
      rw [← hd]
      exact fun e ↦ hp ((show x = p from e) ▸ hx)
    rw [mem_iInter, not_forall] at h
    obtain ⟨n, hn⟩ := h
    obtain ⟨y, hy, hxy⟩ := hcov n x ⟨hx, fun h ↦ hn h.1⟩
    exact ⟨(y, n), mem_iUnion.mpr ⟨n, y, hy, rfl⟩, hxy⟩
  obtain ⟨a, ha, -⟩ := hmem x₀ h₀
  obtain ⟨u, hu⟩ := hP.exists_eq_range ⟨a, ha⟩
  let s := fun n ↦ (u n).1
  let i := fun n ↦ (u n).2
  have hs' (n) : s n ∈ H ∧ p ∉ B (i n) (s n) := by
    obtain ⟨m, y, hy, heq⟩ := mem_iUnion.mp (show u n ∈ P from hu ▸ mem_range_self n)
    unfold s i
    rw [← heq]
    exact hs m hy
  have hmiss : (F s i).Nonempty := ⟨p, fun h ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (hs' n).2 hn⟩
  obtain ⟨b, hb, hbp⟩ := hmem (pick s i)
    (hclosed s (fun n ↦ (hs' n).1) (mem_range_self i))
  obtain ⟨n, rfl⟩ := (show b ∈ range u from hu ▸ hb)
  have hh : pick s i ∈ F s i := by
    rw [show pick s i = hmiss.choose from dite_eq_left hmiss]
    exact hmiss.choose_spec
  exact hh (mem_iUnion.mpr ⟨n, hbp⟩)

end TopologyByExample.DiagonalExtent
