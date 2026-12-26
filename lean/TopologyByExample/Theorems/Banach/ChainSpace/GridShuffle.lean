/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.Shuffle
public import TopologyByExample.Theorems.Banach.ChainSpace.ChainBlock
import TopologyByExample.Theorems.Banach.ChainSpace.GridZip

/-!
# Failure of the permutation test on the grid

Select a point from each of several rows of the grid using strictly
increasing column indices. Reversing the order of the rows changes a
chain into an antichain. The norm ratio is unbounded as the number of
rows increases. The permutation test therefore excludes strong operator
embeddings of the additive group on reflexive spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Multiplicative Metric
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.ChainSpace

/-- A letter selects a scaled unit vector from a row of the grid. -/
def letter (c : ℝ) (i n : ℕ) : Multiplicative (ChainSpace (ℕ × ℕ)) :=
  ofAdd (c • single (i, n))

/-- A word evaluated at increasing indices gives a block on the selected points. -/
theorem wordProd_letter (c : ℝ) (l : List ℕ) {m : List ℕ} (hm : m.Pairwise (· < ·)) :
    (wordProd (l.map (letter c)) m).toAdd = block (l.zip m).toFinset c := by
  induction l generalizing m with
  | nil =>
    change (0 : ChainSpace (ℕ × ℕ)) = _
    simp [block]
  | cons i l ih =>
    cases m with
    | nil =>
      change (0 : ChainSpace (ℕ × ℕ)) = _
      simp [block]
    | cons j m =>
      rw [List.map_cons, wordProd_cons_cons, List.zip_cons_cons, List.toFinset_cons]
      have hne : (i, j) ∉ (l.zip m).toFinset := fun h ↦ lt_irrefl j
        (List.rel_of_pairwise_cons hm (List.of_mem_zip (List.mem_toFinset.mp h)).2)
      rw [toAdd_mul, ih hm.of_cons, block, block, Finset.sum_insert hne]
      rfl

/-- The additive group of the grid chain space has no strong operator
embedding as a group of isometries of a reflexive real normed space. -/
theorem not_isEmbedding_grid {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hV : IsReflexive V) (π : StrongLinearAction (Multiplicative (ChainSpace (ℕ × ℕ))) V) :
    ¬ IsEmbedding (fun g v ↦ π.act g v) := by
  intro he
  let E := ChainSpace (ℕ × ℕ)
  let U := toAdd ⁻¹' ball (0 : E) 1
  have hU : U ∈ 𝓝 (1 : Multiplicative E) := ball_mem_nhds (0 : E) one_pos
  obtain ⟨N, hN, hp⟩ := π.exists_mem_nhds_permutation (κ := ℕ) hV he hU
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp (show ofAdd ⁻¹' N ∈ 𝓝 (0 : E) from hN)
  let c := ε / 2
  have hc : 0 < c := half_pos hε
  obtain ⟨k, hk⟩ := exists_nat_ge (1 / c ^ 2)
  have hlarge : 1 ≤ (k : ℝ) * c ^ 2 := (div_le_iff₀ (pow_pos hc 2)).mp hk
  let l := List.range k
  have hl : l.Pairwise (· < ·) := List.pairwise_lt_range
  have hr : l.reverse.Pairwise (· > ·) := List.pairwise_reverse.mpr hl
  have hs (ns : List ℕ) (_ : ns.length = l.reverse.length) (hn : ns.Pairwise (· < ·)) :
      wordProd (l.reverse.map (letter c)) ns ∈ N := by
    apply hb
    change (wordProd (l.reverse.map (letter c)) ns).toAdd ∈ ball (0 : E) ε
    rw [mem_ball_zero_iff, wordProd_letter _ _ hn]
    exact (norm_block_of_isAntichain (isAntichain_zip hr hn) c).trans_lt
      ((abs_of_pos hc).trans_lt (half_lt_self hε))
  obtain ⟨ms, hm, hm', hmU⟩ := hp (letter c) (fun _ _ _ _ ↦ Commute.all ..)
    _ _ (List.reverse_perm l) hs
  change (wordProd (l.map (letter c)) ms).toAdd ∈ ball (0 : E) 1 at hmU
  rw [mem_ball_zero_iff, wordProd_letter _ _ hm'] at hmU
  have hsmall := pow_lt_pow_left₀ hmU (norm_nonneg _) (by decide : 2 ≠ 0)
  rw [norm_sq_block_of_isChain (isChain_zip hl hm'), List.toFinset_card_of_nodup (nodup_zip l hm'),
    List.length_zip, hm, min_self, one_pow] at hsmall
  exact hlarge.not_gt (by simpa only [l, List.length_range] using hsmall)

end TopologyByExample.Banach.ChainSpace
