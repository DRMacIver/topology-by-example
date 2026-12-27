/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.TotallyCountablyCompactProducts
import Mathlib.Tactic.TypeStar

/-!
# Products with compactness assumptions on selections

Choose rectangles in the given open sets. Thinning first in the
stronger factor lets the second selection use a weaker hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem rectangles {W : ℕ → Set (X × Y)} (ho : ∀ n, IsOpen (W n))
    (hn : ∀ n, (W n).Nonempty) :
    ∃ U : ℕ → Set X, ∃ V : ℕ → Set Y, (∀ n, IsOpen (U n)) ∧ (∀ n, (U n).Nonempty) ∧
      (∀ n, IsOpen (V n)) ∧ (∀ n, (V n).Nonempty) ∧ ∀ n, U n ×ˢ V n ⊆ W n := by
  choose a ha using hn
  choose U V hu hU hv hV hs using fun n ↦ mem_nhds_prod_iff'.mp ((ho n).mem_nhds (ha n))
  exact ⟨U, V, hu, fun n ↦ ⟨_, hU n⟩, hv, fun n ↦ ⟨_, hV n⟩, hs⟩

/-- Countable pracompactness is preserved on multiplying by a totally countably compact space. -/
theorem CountablyPracompactSpace.prod_totally (hx : CountablyPracompactSpace X)
    (hy : TotallyCountablyCompactSpace Y) : CountablyPracompactSpace (X × Y) := by
  obtain ⟨D, hd, h⟩ := hx
  refine ⟨D ×ˢ univ, hd.prod dense_univ, fun u hu ↦ ?_⟩
  obtain ⟨K, hk, φ, hφ, hv⟩ := TotallyCountablyCompactSpace.iff_subseq.mp hy (Prod.snd ∘ u)
  obtain ⟨x, hx⟩ := h (Prod.fst ∘ u ∘ φ) (fun n ↦ (hu (φ n)).1)
  obtain ⟨y, hp⟩ := TotallyCountablyCompactSpace.lift_cluster (v := Prod.snd ∘ u ∘ φ) hx hk hv
  exact ⟨(x, y), .of_comp hφ.tendsto_atTop hp⟩

private theorem select_pair {W : ℕ → Set (X × Y)} (hn : ∀ n, (W n).Nonempty)
    {φ : ℕ → ℕ} (hφ : StrictMono φ) {u : ℕ → X} {v : ℕ → Y}
    (hm : ∀ n, (u n, v n) ∈ W (φ n)) {x : X} {y : Y}
    (h : MapClusterPt (x, y) atTop fun n ↦ (u n, v n)) :
    ∃ w : ℕ → X × Y, (∀ n, w n ∈ W n) ∧ ∃ z, MapClusterPt z atTop w := by
  obtain ⟨w, hw, he⟩ := SelectivelySequentiallyPseudocompactSpace.extend_choice
    (v := fun n ↦ (u n, v n)) hn hφ hm
  exact ⟨w, hw, (x, y), .of_comp hφ.tendsto_atTop (he.symm ▸ h)⟩

/-- The second choices can be kept in a compact set along an infinite subsequence. -/
theorem SelectivelyPseudocompactSpace.prod_totally (hx : SelectivelyPseudocompactSpace X)
    (hy : TotallyCountablyCompactSpace Y) : SelectivelyPseudocompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, _, hV, hs⟩ := rectangles ho hn
  choose v hv using hV
  obtain ⟨K, hk, φ, hφ, hm⟩ := TotallyCountablyCompactSpace.iff_subseq.mp hy v
  obtain ⟨u, hu', x, h⟩ := hx (U ∘ φ) (fun _ ↦ hu _) (fun _ ↦ hU _)
  obtain ⟨y, hp⟩ := TotallyCountablyCompactSpace.lift_cluster (v := v ∘ φ) h hk hm
  exact select_pair hn hφ (u := u) (v := v ∘ φ) (fun n ↦ hs _ ⟨hu' n, hv _⟩) hp

/-- The second choices can instead be made convergent along a subsequence. -/
theorem SelectivelyPseudocompactSpace.prod_selectivelySequentially
    (hx : SelectivelyPseudocompactSpace X) (hy : SelectivelySequentiallyPseudocompactSpace Y) :
    SelectivelyPseudocompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, hv, hV, hs⟩ := rectangles ho hn
  obtain ⟨v, hv', y, φ, hφ, ht⟩ := hy V hv hV
  obtain ⟨u, hu', x, h⟩ := hx (U ∘ φ) (fun _ ↦ hu _) (fun _ ↦ hU _)
  refine select_pair hn hφ (u := u) (v := v ∘ φ) (x := x) (y := y)
    (fun n ↦ hs _ ⟨hu' n, hv' _⟩) (mapClusterPt_iff_frequently.mpr fun S hS ↦ ?_)
  obtain ⟨A, B, ha, hxa, hb, hyb, hsub⟩ := mem_nhds_prod_iff'.mp hS
  exact ((mapClusterPt_iff_frequently.mp h A (ha.mem_nhds hxa)).and_eventually
    (ht.eventually (hb.mem_nhds hyb))).mono fun _ h ↦ hsub h

/-- Eventual neighbourhood hits in the second factor suffice to preserve feeble compactness. -/
theorem FeeblyCompactSpace.prod_sequentiallyPseudocompact (hx : FeeblyCompactSpace X)
    (hy : SequentiallyPseudocompactSpace Y) : FeeblyCompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, hv, hV, hs⟩ := rectangles ho hn
  obtain ⟨y, φ, hφ, hy'⟩ := hy V hv hV
  obtain ⟨x, hx'⟩ := hx (U ∘ φ) (fun _ ↦ hu _) (fun _ ↦ hU _)
  refine ⟨(x, y), fun S hS ↦ hφ.tendsto_atTop.frequently ?_⟩
  obtain ⟨A, B, ha, hxa, hb, hyb, hsub⟩ := mem_nhds_prod_iff'.mp hS
  refine ((hx' A (ha.mem_nhds hxa)).and_eventually (hy' B (hb.mem_nhds hyb))).mono ?_
  rintro n ⟨⟨a, ha, hua⟩, b, hb, hvb⟩
  exact ⟨(a, b), hsub ⟨ha, hb⟩, hs _ ⟨hua, hvb⟩⟩

/-- Two coordinates with eventual neighbourhood hits admit a common subsequence. -/
theorem SequentiallyPseudocompactSpace.prod (hx : SequentiallyPseudocompactSpace X)
    (hy : SequentiallyPseudocompactSpace Y) : SequentiallyPseudocompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, hv, hV, hs⟩ := rectangles ho hn
  obtain ⟨y, φ, hφ, hy'⟩ := hy V hv hV
  obtain ⟨x, ψ, hψ, hx'⟩ := hx (U ∘ φ) (fun _ ↦ hu _) (fun _ ↦ hU _)
  refine ⟨(x, y), φ ∘ ψ, hφ.comp hψ, fun S hS ↦ ?_⟩
  obtain ⟨A, B, ha, hxa, hb, hyb, hsub⟩ := mem_nhds_prod_iff'.mp hS
  refine ((hx' A (ha.mem_nhds hxa)).and
    (hψ.tendsto_atTop.eventually (hy' B (hb.mem_nhds hyb)))).mono ?_
  rintro n ⟨⟨a, ha, hua⟩, b, hb, hvb⟩
  exact ⟨(a, b), hsub ⟨ha, hb⟩, hs _ ⟨hua, hvb⟩⟩

/-- Point selections in two factors admit a common convergent subsequence. -/
theorem SelectivelySequentiallyPseudocompactSpace.prod
    (hx : SelectivelySequentiallyPseudocompactSpace X)
    (hy : SelectivelySequentiallyPseudocompactSpace Y) :
    SelectivelySequentiallyPseudocompactSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, hv, hV, hs⟩ := rectangles ho hn
  obtain ⟨v, hv', y, φ, hφ, ht⟩ := hy V hv hV
  obtain ⟨u, hu', x, ψ, hψ, ht'⟩ := hx (U ∘ φ) (fun _ ↦ hu _) (fun _ ↦ hU _)
  obtain ⟨w, hw, he⟩ := extend_choice (v := fun n ↦ (u n, v (φ n))) hn hφ
    (fun n ↦ hs _ ⟨hu' n, hv' _⟩)
  refine ⟨w, hw, (x, y), φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [← Function.comp_assoc, he]
  exact ht'.prodMk_nhds (ht.comp hψ.tendsto_atTop)

end TopologyByExample
