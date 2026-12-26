/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Run

/-!
# Paired total masters by shrinking bounds

We verify the fusion criterion for the promise method of Eisworth, Nyikos
and Shelah. Every entry in the union occurs as a requirement after its
first appearance, and from that visit on a single bound guarantees its
test for the whole union.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S : System V} {θ K L h U p A : ZFSet.{u}}

/-- The union of the run is a condition below both sequences. -/
theorem Bounds.master (B : Bounds S θ K L h U) (hp : p ∈ side S K) :
    ∃ q, S.poset.Le q p ∧ PairedMaster S.poset K h q := by
  obtain ⟨P, F, W, q, hv, hs, he, hz, hc, hf, hb, ht, hw⟩ := B.run hp
  have grow (i j : ℕ) (hij : i ≤ j) : both h (P i) ⊆ both h (P j) := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ hx ↦ hx
    | succ j _ ih =>
      exact fun _ hx ↦ B.both_mono (hc j) (hc (j + 1)) (ht j).1 (ih hx)
  have shrink (i j : ℕ) (hij : i ≤ j) : F j ⊆ F i := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ hx ↦ hx
    | succ j _ ih => exact fun _ hx ↦ ih ((ht j).2.1 hx)
  have inside (i : ℕ) : q ⊆ F i := by
    intro x hx
    obtain ⟨j, hj⟩ := (he x).mp hx
    rcases le_total i j with hij | hji
    · exact shrink i j hij (hb j hj)
    exact hb i (grow j i hji hj)
  have hK := B.iso.left
  have hL := B.iso.right
  have hq : q ∈ S.poset.P := by
    refine S.mem_conds.mpr ⟨hv, ?_, isCountableIn_of_subset hv (union_mem hK.1 hL.1) hs
      (isCountableIn_union hK.1 hL.1 hK.2.1 hL.2.1), ?_⟩
    · intro x hx
      obtain ⟨n, hn⟩ := (he x).mp hx
      exact B.subset_base (hc n) hn
    intro x hx
    obtain ⟨i, hi⟩ := (he x).mp hx
    obtain ⟨j, hj, hjx⟩ := hw x (hs hx) i
    have hgood := (ht j).2.2.1
    rw [hjx] at hgood
    exact S.mono hv (trans B.mem (hf (j + 1))) (inside (j + 1)) hx
      (hgood (grow i j hj.le hi))
  have below (i : ℕ) : S.poset.Le q (P i) ∧ S.poset.Le q (apply h (P i)) :=
    ⟨S.le_iff.mpr ⟨hq, (ZFSet.mem_inter.mp (hc i)).2,
      fun x hx ↦ (he x).mpr ⟨i, ZFSet.mem_union.mpr (.inl hx)⟩⟩,
     S.le_iff.mpr ⟨hq, B.image (hc i),
      fun x hx ↦ (he x).mpr ⟨i, ZFSet.mem_union.mpr (.inr hx)⟩⟩⟩
  refine ⟨q, hz ▸ (below 0).1, fun D hd hsub hden ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hw D (ZFSet.mem_union.mpr (.inl hd)) 0
  have hm := (ht n).2.2.2
  rw [hn] at hm
  exact ⟨_, hm hd hsub hden, (ZFSet.mem_inter.mp (hc (n + 1))).1, below (n + 1)⟩

/-- It suffices to supply an internal family of bounds for each isomorphic pair. -/
theorem totalPicOn_of_bounds
    (hb : ∀ θ K L h, IsoPair V θ K L h → FixesLabels A K L h →
      powersetIn V S.poset.P ∈ heredCardLtIn V θ →
      S.poset.P ∈ K → S.poset.le ∈ K → apply h S.poset.P = S.poset.P →
      apply h S.poset.le = S.poset.le → ∃ U, Bounds S θ K L h U) :
    TotalPicOn A S.poset := by
  intro θ K L h hi hf hp hP hl hfix hfl p hc hk
  obtain ⟨U, B⟩ := hb θ K L h hi hf hp hP hl hfix hfl
  exact B.master (ZFSet.mem_inter.mpr ⟨hk, hc⟩)

end TopologyByExample.Forcing.ENS
