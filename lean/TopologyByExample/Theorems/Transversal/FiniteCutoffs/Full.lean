/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Space
public import TopologyByExample.Theorems.Transversal.Product.AllRows
import all TopologyByExample.Theorems.Transversal.Paths.Full
import all TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Full selection on the tagged grid

Full hits force a common depth at which each obstruction has
finite intersection with every row. Within each tag, apply the
diagonal argument for the word grid with a single selected
obstruction per prefix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

/-- When every thinning has a full hit, an obstruction which each
converging set eventually avoids meets every row finitely at a
common depth. Pulling the rows back along an injection allows
finite or empty traces. -/
private theorem common_depth {X W : Type} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    (hs : Rows x s) (ht : HasFull x s) {p : W → X} (hp : Injective p)
    (E : ℕ → Set W) (ha : Antitone E)
    (hu : ∀ A, Converges x A → ∃ n, Disjoint (p ⁻¹' A) (E n)) :
    ∃ n, ∀ r, (p ⁻¹' s r ∩ E n).Finite := by
  classical
  have ex (r) : ∃ n, (p ⁻¹' s r ∩ E n).Finite := by
    obtain ⟨n, hn⟩ := hu _ (hs r).2.2
    exact ⟨n, hn.inter_eq ▸ finite_empty⟩
  let k (r : ℕ) := Nat.find (ex r)
  let t (r) := if k r = 0 then s r else p '' (p ⁻¹' s r ∩ E (k r - 1))
  have sub (r) : t r ⊆ s r ∧ (t r).Infinite := by
    dsimp only [t]
    split
    · exact ⟨Subset.rfl, (hs r).2.1⟩
    next h =>
      have hi : (p ⁻¹' s r ∩ E (k r - 1)).Infinite :=
        Nat.find_min (ex r) (show k r - 1 < k r by omega)
      exact ⟨image_subset_iff.mpr inter_subset_left, hi.image hp.injOn⟩
  obtain ⟨A, ha', hm⟩ := ht t (fun r ↦ (sub r).1) (fun r ↦ (sub r).2)
  obtain ⟨n, hn⟩ := hu A ha'
  refine ⟨n, fun r ↦ ?_⟩
  have hle : k r ≤ n := by
    by_contra! h
    obtain ⟨y, hy, hyA⟩ := hm r (mem_univ _)
    simp only [t, ite_eq_right (show k r ≠ 0 by omega)] at hy
    obtain ⟨w, hw, rfl⟩ := hy
    exact disjoint_left.mp hn hyA (ha (show n ≤ k r - 1 by omega) hw.2)
  exact (Nat.find_spec (ex r)).subset (inter_subset_inter Subset.rfl (ha hle))

namespace Model

variable {k : ℕ} (M : Model k)

/-- Capture almost all of every row inside one fixed tag. -/
private theorem capture_tag {s : ℕ → Set M.X} (hs : Rows M.apex s) (ht : HasFull M.apex s)
    (j : Fin k) :
    ∃ A, M.Good (M.tag j '' A) ∧ ∀ r, (M.tag j ⁻¹' s r \ A).Finite := by
  let R (r : ℕ) := M.tag j ⁻¹' s r
  choose T hT hU hE using fun p ↦ Paths.select_test M.scale R (Paths.region p)
  obtain ⟨A, ha, hr⟩ := Paths.diagonal R T hT
  refine ⟨A, fun z ↦ ?_, hr⟩
  let E (n) := {d ∈ cone z n | M.tag j d ∉ M.accept z}
  have anti : Antitone E := fun _ _ h _ hd ↦ ⟨cone_anti _ h hd.1, hd.2⟩
  obtain ⟨n, hn⟩ := common_depth hs ht (M.tag_injective j) E anti fun B hb ↦ by
    obtain ⟨n, hn⟩ := M.converges_iff.mp hb z
    exact ⟨n, disjoint_left.mpr fun d hd he ↦ he.2 (hn _ hd he.1)⟩
  have select : ∃ N, ∀ d ∈ E n, N ≤ d.1.1 → d ∈ T (word z n) := by
    cases hc : M.colour z with
    | inl a =>
      by_cases hj : j = a
      · have fin (r) : (R r ∩ Paths.region (word z n)).Finite := by
          rw [Paths.region_word]
          refine (hn r).subset fun d hd ↦ ⟨hd.1, hd.2, ?_⟩
          rw [M.accept_tag hc]
          exact fun h ↦ h hj
        have h := hU (word z n) fin
        rw [Paths.region_word] at h
        exact ⟨0, fun _ hd _ ↦ h hd.1⟩
      refine ⟨0, fun d hd _ ↦ (hd.2 ?_).elim⟩
      rw [M.accept_tag hc]
      exact hj
    | inr i =>
      have he : Paths.excess (M.f i) (Paths.region (word z n)) = E n := by
        rw [Paths.region_word]
        ext d
        change d ∈ cone z n ∧ M.f i d.1.1 < d.2 ↔ d ∈ cone z n ∧ M.tag j d ∉ M.accept z
        rw [M.accept_scale hc]
        exact and_congr_right fun _ ↦ lt_iff_not_ge
      have hv := hE (word z n) i (by rwa [he])
      rwa [he] at hv
  obtain ⟨N, hN⟩ := select
  obtain ⟨l, hl⟩ := Paths.finite_misses_cone (ha (word z n)) z
  refine ⟨max n (max N l), ?_⟩
  rintro _ ⟨d, hd, rfl⟩ hw
  have hw' := cone_anti z (le_max_right n (max N l)) hw
  by_contra h
  exact disjoint_left.mp hl ⟨hd, hN _ ⟨cone_anti z (le_max_left n _) hw, h⟩
    ((le_max_left N l).trans hw'.1)⟩ (cone_anti z (le_max_right N l) hw')

/-- Arbitrary rows admitting full hits after all thinnings can be
captured cofinitely in every row. -/
theorem all_rows (x : M.X) : AllRowsAt x := by
  intro s hs ht
  by_cases hx : x = M.apex
  · subst x
    choose A ha hr using M.capture_tag hs ht
    refine ⟨⋃ j, M.tag j '' A j, ?_, fun r ↦ ?_⟩
    · intro U hu
      refine (finite_iUnion fun j ↦ (M.converges_iff.mpr (ha j)) U hu).subset fun y hy ↦ ?_
      obtain ⟨j, hj⟩ := mem_iUnion.mp hy.1
      exact mem_iUnion.mpr ⟨j, hj, hy.2⟩
    refine (finite_iUnion fun j ↦ (hr j r).image (M.tag j)).subset ?_
    rintro ⟨j, d⟩ hd
    exact mem_iUnion.mpr ⟨j, d, ⟨hd.1, fun h ↦ hd.2 (mem_iUnion.mpr
      ⟨j, mem_image_of_mem _ h⟩)⟩, rfl⟩
  have ho := M.isolated x hx
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton _))).elim

end Model

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
