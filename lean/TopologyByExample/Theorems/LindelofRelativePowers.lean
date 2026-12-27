/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofRelative

/-!
# Lindelöf products from σ-relative compactness

Refine a countably complete filter by one relative piece
per coordinate. Every ultrafilter extending the resulting
filter converges coordinatewise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.CoverGames.SigmaRelative

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Adjoining one inverse image of a relatively compact set
forces convergence after every ultrafilter refinement. -/
theorem refine_map [SigmaRelative X] {A : Type*} (l : Filter A) [l.NeBot]
    [CountableInterFilter l] (p : A → X) :
    ∃ m : Filter A, m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
      ∀ u : Ultrafilter A, (u : Filter A) ≤ m → ∃ x, Tendsto p u (𝓝 x) := by
  obtain ⟨s, he, hc⟩ := SigmaRelative.out (X := X)
  obtain ⟨n, hn⟩ : ∃ n, (l ⊓ 𝓟 (p ⁻¹' s n)).NeBot := by
    by_contra! hh
    have hmem (n) : (p ⁻¹' s n)ᶜ ∈ l :=
      inf_principal_eq_bot.mp (by simpa only [neBot_iff, not_not] using hh n)
    have h := countable_iInter_mem.mpr hmem
    rw [← compl_iUnion, ← preimage_iUnion, he, preimage_univ] at h
    exact compl_notMem univ_mem h
  refine ⟨_, inf_le_left, hn, inferInstance, fun u hu ↦ ?_⟩
  have hs : p ⁻¹' s n ∈ (u : Filter A) := le_principal_iff.mp (hu.trans inf_le_right)
  exact RelativePiece.exists_limit (hc n) (u.map p) hs

/-- A σ-relatively compact factor preserves Lindelöfness. -/
theorem prod_lindelof [SigmaRelative X] [LindelofSpace Y] : LindelofSpace (X × Y) := by
  constructor
  intro l _ _ _
  obtain ⟨m, hm, _, _, hc⟩ := refine_map l Prod.fst
  obtain ⟨y, hy⟩ := cluster_point_of_Lindelof (map Prod.snd m)
  obtain ⟨u, hu, hu'⟩ := mapClusterPt_iff_ultrafilter.mp
    (show MapClusterPt y m Prod.snd from hy)
  obtain ⟨x, hx⟩ := hc u hu
  exact ⟨(x, y), trivial, clusterPt_iff_ultrafilter.mpr
    ⟨u, hu.trans hm, tendsto_id'.mp (hx.prodMk_nhds hu')⟩⟩

/-- σ-relatively compact spaces are productively Lindelöf. -/
theorem productive [SigmaRelative X] : ProductivelyLindelof X :=
  fun _ _ _ ↦ prod_lindelof

/-- Countable products of σ-relatively compact factors are Lindelöf. -/
theorem pi_nat {B : ℕ → Type*} [∀ n, TopologicalSpace (B n)] [∀ n, SigmaRelative (B n)] :
    LindelofSpace (∀ n, B n) := by
  classical
  constructor
  intro l hl hi _
  let F := {m : Filter (∀ n, B n) // m.NeBot ∧ CountableInterFilter m}
  let step (n : ℕ) (m r : F) := r.val ≤ m.val ∧
    ∀ u : Ultrafilter (∀ i, B i), (u : Filter (∀ i, B i)) ≤ r.val →
      ∃ x, Tendsto (fun (z : ∀ i, B i) ↦ z n) u (𝓝 x)
  have hs (n : ℕ) (m : F) : ∃ r, step n m r := by
    have := m.property.1
    have := m.property.2
    obtain ⟨f, hf, hf', hf'', hc⟩ := refine_map m.val (fun x ↦ x n)
    exact ⟨⟨f, hf', hf''⟩, hf, hc⟩
  choose next hn using hs
  let f : ℕ → F := Nat.rec ⟨l, hl, hi⟩ next
  have hstep (n) : step n (f n) (f (n + 1)) := hn _ _
  have hd : Antitone (fun n ↦ (f n).val) := antitone_nat_of_succ_le fun n ↦ (hstep n).1
  have hb : NeBot (⨅ n, (f n).val) :=
    iInf_neBot_of_directed' hd.directed_ge fun n ↦ (f n).property.1
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr hb
  have hle (n) : (u : Filter (∀ i, B i)) ≤ (f n).val := hu.trans (iInf_le _ n)
  choose x hx using fun n ↦ (hstep n).2 u (hle (n + 1))
  exact ⟨x, trivial, clusterPt_iff_ultrafilter.mpr
    ⟨u, hle 0, tendsto_id'.mp (tendsto_pi_nhds.mpr hx)⟩⟩

/-- σ-relatively compact spaces are powerfully Lindelöf. -/
theorem powerful [SigmaRelative X] : PowerfullyLindelof X :=
  pi_nat (B := fun _ ↦ X)

end TopologyByExample.CoverGames.SigmaRelative
