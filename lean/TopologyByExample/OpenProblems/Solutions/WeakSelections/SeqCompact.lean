/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakSelections.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp3455

/-!
# Countably compact spaces with a continuous weak selection are sequentially compact

This is van Douwen's theorem (*Mappings from hyperspaces and convergent sequences*, Topology
Appl. 34 (1990), Thm 2), as quoted by Motooka (*Weak selections and countable compactness*,
Topology Proc. 53 (2019), Thm 2.3). Van Douwen's paper was not read; the proof below is a
reconstruction made for this file, for an abstract tournament with the separation property
(`Basic.lean`), and may differ from van Douwen's. The infinite Ramsey theorem for pairs is
`TbeOp3455.exists_strictMono_const`.

* By the infinite Ramsey theorem for pairs, every sequence has a subsequence that is constant,
  strictly increasing or strictly decreasing for the tournament.
* A strictly increasing sequence has at most one cluster point: if `s ≠ t` were cluster points
  with `R s t`, take neighbourhoods `G` of `s` and `H` of `t` with `G` below `H`, a term in `H`
  and a later term in `G`; the later term would be both above and below the earlier one.
* In a countably compact space a sequence with exactly one cluster point converges to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X] {R : X → X → Prop}

/-- A strictly increasing sequence for a tournament with the separation property has at most one
cluster point. -/
theorem eq_of_mapClusterPt (hR : IsTourn R) (hS : Sep R) {z : ℕ → X}
    (hz : ∀ i j, i < j → R (z i) (z j) ∧ z i ≠ z j) {s t : X}
    (hs : MapClusterPt s atTop z) (ht : MapClusterPt t atTop z) : s = t := by
  by_contra hne
  wlog hst : R s t generalizing s t
  · exact this ht hs (Ne.symm hne) ((hR.total s t).resolve_left hst)
  obtain ⟨G, hG, H, hH, hGH⟩ := hS s t hst hne
  obtain ⟨n, hn⟩ := (ht.frequently hH).exists
  obtain ⟨m, hmG, hm⟩ := ((hs.frequently hG).and_eventually (eventually_gt_atTop n)).exists
  have h1 := hGH _ hmG _ hn
  exact h1.2 (hR.antisymm _ _ h1.1 (hz n m hm).1)

/-- In a countably compact space, a strictly increasing sequence for a tournament with the
separation property converges. -/
theorem exists_tendsto_of_increasing [CountablyCompactSpace X] (hR : IsTourn R) (hS : Sep R)
    {z : ℕ → X} (hz : ∀ i j, i < j → R (z i) (z j) ∧ z i ≠ z j) :
    ∃ a, Tendsto z atTop (𝓝 a) := by
  have hcc := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
  obtain ⟨a, -, ha⟩ := hcc z (Eventually.of_forall fun _ => mem_univ _)
  refine ⟨a, ?_⟩
  by_contra hnot
  rw [tendsto_nhds] at hnot
  push Not at hnot
  obtain ⟨W, hWo, haW, hW⟩ := hnot
  have hfr : ∃ᶠ n in atTop, z n ∈ Wᶜ := by
    rw [Filter.Frequently]
    intro h
    exact hW (h.mono fun n hn => not_not.1 hn)
  obtain ⟨φ, hφ, hφW⟩ := extraction_of_frequently_atTop hfr
  obtain ⟨b, -, hb⟩ := hcc (z ∘ φ) (Eventually.of_forall fun _ => mem_univ _)
  have hb' : MapClusterPt b atTop z := hb.of_comp hφ.tendsto_atTop
  have hbW : b ∈ Wᶜ := hWo.isClosed_compl.mem_of_mapClusterPt hb (Eventually.of_forall hφW)
  exact hbW (eq_of_mapClusterPt hR hS hz ha hb' ▸ haW)

/-- **Van Douwen.** A countably compact space carrying a tournament with the separation property
is sequentially compact. -/
theorem seqCompactSpace_of_tourn [CountablyCompactSpace X] (hR : IsTourn R) (hS : Sep R) :
    SeqCompactSpace X := by
  classical
  refine ⟨fun x _ => ?_⟩
  let c : ℕ → ℕ → Bool × Bool := fun i j => (decide (x i = x j), decide (R (x i) (x j)))
  obtain ⟨φ, ⟨b₁, b₂⟩, hφ, hk⟩ := TbeOp3455.exists_strictMono_const c
  suffices h : ∃ a, Tendsto (x ∘ φ) atTop (𝓝 a) by
    obtain ⟨a, ha⟩ := h
    exact ⟨a, mem_univ _, φ, hφ, ha⟩
  have hk' : ∀ i j, i < j → decide (x (φ i) = x (φ j)) = b₁ ∧
      decide (R (x (φ i)) (x (φ j))) = b₂ := fun i j h => Prod.mk.inj (hk i j h)
  cases b₁ with
  | true =>
    refine ⟨x (φ 0), tendsto_atTop_of_eventually_const (i₀ := 1) fun i hi => ?_⟩
    have := (hk' 0 i (by omega)).1
    simp only [decide_eq_true_eq] at this
    exact this.symm
  | false =>
    cases b₂ with
    | true =>
      refine exists_tendsto_of_increasing hR hS fun i j h => ?_
      have := hk' i j h
      simp only [decide_eq_false_iff_not, decide_eq_true_eq] at this
      exact ⟨this.2, this.1⟩
    | false =>
      refine exists_tendsto_of_increasing hR.flip hS.flip fun i j h => ?_
      have := hk' i j h
      simp only [decide_eq_false_iff_not] at this
      exact ⟨((hR.total _ _).resolve_left this.2 : R (x (φ j)) (x (φ i))), this.1⟩

/-- **Van Douwen.** A countably compact Hausdorff space with a continuous weak selection is
sequentially compact. -/
theorem seqCompactSpace_of_hasWeakSelection [T2Space X] [CountablyCompactSpace X]
    (h : TopologyByExample.OpenProblems.HasWeakSelection X) : SeqCompactSpace X := by
  obtain ⟨R, hR, hS⟩ := exists_tourn_sep h
  exact seqCompactSpace_of_tourn hR hS

end TopologyByExample.OpenProblems.Solutions.WeakSelections
