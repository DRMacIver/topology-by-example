/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Closed
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selections on tails of a marked sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] [T1Space K] {p : Ultrafilter ℕ} {a : ℕ → K}

/-- A set meeting each row in finitely many points and missing every mark
is closed. -/
theorem closed_of_finite_sections {B : Set (Space p a)}
    (hf : ∀ i, {y : K | put p a (i, y) ∈ B}.Finite)
    (hm : ∀ i, mark p a i ∉ B) : IsClosed B := by
  apply closed_of_small
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro ⟨i, x⟩ hx
    let C := {y : K | put p a (i, y) ∈ B}
    have hs : Cᶜ ∈ 𝓝 x := (hf i).isClosed.isOpen_compl.mem_nhds
      (show x ∉ C from fun h ↦ hx ⟨_, h, rfl⟩)
    refine mem_of_superset (prod_mem_nhds ((isOpen_discrete {i}).mem_nhds
      (mem_singleton i)) hs) ?_
    rintro _ ⟨hi, hc⟩ ⟨y, hy, rfl⟩
    change (val y).1 = i at hi
    subst i
    exact hc hy
  · intro h
    obtain ⟨i, hi⟩ := Ultrafilter.nonempty_of_mem h
    exact hm i hi

/-- Nonmarks on successive tails are dense, but any sequence of finite
selections has closed union disjoint from all marks. -/
theorem not_fan (hp : (p : Filter ℕ) ≤ cofinite)
    (ha : ∀ i, NeBot (𝓝[≠] (a i))) : ¬FanTightness .fin (Space p a) := by
  intro h
  let A (n : ℕ) := {x : Space p a | n ≤ row x ∧ (val x).2 ≠ a (row x)}
  have hd (n : ℕ) : Dense (A n) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    have ht : (Iic n).Finite := finite_Iic _
    obtain ⟨i, hi, hi'⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem ((open_iff.mp hu).2 hn) (hp ht.compl_mem_cofinite))
    let f := fun x : K ↦ put p a (i, x)
    have hc : Continuous f := continuous_put.comp (continuous_const.prodMk continuous_id)
    have : NeBot (𝓝[≠] (a i)) := ha i
    obtain ⟨x, hx, he⟩ := dense_iff_inter_open.mp (dense_compl_singleton (a i)) _
      (hu.preimage hc) ⟨a i, hi⟩
    exact ⟨f x, hx, (lt_of_not_ge hi').le, he⟩
  obtain ⟨B, hb, hf, hx⟩ := h.out (mark p a 0) A (fun n ↦ hd n _)
  have hm (i : ℕ) : mark p a i ∉ ⋃ n, B n := by
    intro h'
    obtain ⟨n, hn⟩ := mem_iUnion.mp h'
    exact (hb n hn).2 rfl
  have hc : IsClosed (⋃ n, B n) := by
    refine closed_of_finite_sections (fun i ↦ ?_) hm
    have ht : (⋃ n ∈ Iic i, B n).Finite :=
      (finite_Iic i).biUnion fun n _ ↦ hf n
    refine (ht.image (fun x ↦ (val x).2)).subset ?_
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact ⟨put p a (i, y), mem_biUnion (mem_Iic.mpr (hb n hn).1) hn, rfl⟩
  rw [hc.closure_eq] at hx
  exact hm 0 hx

end

end TopologyByExample.SectionSum
