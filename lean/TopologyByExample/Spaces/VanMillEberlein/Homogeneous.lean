/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.VanMillEberlein.Clopen
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Van Mill's space is homogeneous

Every point `s` has a strictly decreasing sequence of clopen neighbourhoods `nbhdSeq s k`, starting
at the whole space and forming a neighbourhood base (first countability, zero-dimensionality and
the absence of isolated points). Each annulus `nbhdSeq s k \ nbhdSeq s (k + 1)` is a nonempty
clopen set, hence homeomorphic to the whole space. Gluing homeomorphisms between corresponding
annuli at two points gives an autohomeomorphism carrying one point to the other (van Mill's
argument for first-countable, zero-dimensional, strongly homogeneous spaces).

## Main declarations

* `VanMillEberlein.homogeneousSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.VanMillEberlein

/-- Finite intersections of the countable family of neighbourhoods `localNbhd s`. -/
noncomputable def basicNbhd (s : Space) (k : ℕ) : Set Space :=
  ⋂ j ∈ Finset.range k, localNbhd s (Nat.unpair j).1 (Nat.unpair j).2

theorem isClopen_basicNbhd (s : Space) (k : ℕ) : IsClopen (basicNbhd s k) :=
  isClopen_biInter_finset fun _ _ => isClopen_localNbhd _ _ _

theorem mem_basicNbhd (s : Space) (k : ℕ) : s ∈ basicNbhd s k :=
  mem_iInter₂.2 fun _ _ => mem_localNbhd _ _ _

theorem basicNbhd_zero (s : Space) : basicNbhd s 0 = univ := by
  simp [basicNbhd]

theorem basicNbhd_anti (s : Space) : Antitone (basicNbhd s) := fun _ _ hab =>
  biInter_subset_biInter_left (Finset.coe_subset.2 (Finset.range_subset_range.2 hab))

theorem exists_basicNbhd_subset {s : Space} {U : Set Space} (hU : U ∈ 𝓝 s) :
    ∃ k, basicNbhd s k ⊆ U := by
  rw [nhds_eq_iInf_localNbhd] at hU
  obtain ⟨I, hIfin, hIU⟩ := (hasBasis_iInf_principal_finite _).mem_iff.1 hU
  obtain ⟨M, hM⟩ := (hIfin.image fun p : ℕ × ℕ => Nat.pair p.1 p.2).bddAbove
  refine ⟨M + 1, fun t ht => hIU (mem_iInter₂.2 fun p hp => ?_)⟩
  have hlt : Nat.pair p.1 p.2 < M + 1 := Nat.lt_succ_of_le (hM ⟨p, hp, rfl⟩)
  have := mem_iInter₂.1 ht (Nat.pair p.1 p.2) (Finset.mem_range.2 hlt)
  simpa [Nat.unpair_pair] using this

theorem exists_gt_basicNbhd_diff_nonempty (s : Space) (j : ℕ) :
    ∃ j', j < j' ∧ basicNbhd s j' ⊆ basicNbhd s j ∧ (basicNbhd s j \ basicNbhd s j').Nonempty := by
  obtain ⟨z, hz, hzs⟩ :=
    exists_ne_mem_of_isOpen (isClopen_basicNbhd s j).isOpen (mem_basicNbhd s j)
  obtain ⟨k, hk⟩ := exists_basicNbhd_subset
    (isOpen_compl_singleton.mem_nhds (mem_compl_singleton_iff.2 hzs.symm) : {z}ᶜ ∈ 𝓝 s)
  refine ⟨max k (j + 1), by omega, basicNbhd_anti s (by omega), z, hz, fun h => ?_⟩
  exact hk (basicNbhd_anti s (le_max_left _ _) h) rfl

/-- A strictly increasing sequence of indices. -/
noncomputable def nbhdIdx (s : Space) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Classical.choose (exists_gt_basicNbhd_diff_nonempty s (nbhdIdx s k))

theorem nbhdIdx_succ_spec (s : Space) (k : ℕ) :
    nbhdIdx s k < nbhdIdx s (k + 1) ∧ basicNbhd s (nbhdIdx s (k + 1)) ⊆ basicNbhd s (nbhdIdx s k) ∧
      (basicNbhd s (nbhdIdx s k) \ basicNbhd s (nbhdIdx s (k + 1))).Nonempty :=
  Classical.choose_spec (exists_gt_basicNbhd_diff_nonempty s (nbhdIdx s k))

theorem le_nbhdIdx (s : Space) (k : ℕ) : k ≤ nbhdIdx s k := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (nbhdIdx_succ_spec s k).1)

/-- A strictly decreasing clopen neighbourhood base at `s`, starting at the whole space. -/
noncomputable def nbhdSeq (s : Space) (k : ℕ) : Set Space := basicNbhd s (nbhdIdx s k)

theorem nbhdSeq_zero (s : Space) : nbhdSeq s 0 = univ := basicNbhd_zero s

theorem nbhdSeq_anti (s : Space) : Antitone (nbhdSeq s) :=
  antitone_nat_of_succ_le fun k => (nbhdIdx_succ_spec s k).2.1

theorem isClopen_nbhdSeq (s : Space) (k : ℕ) : IsClopen (nbhdSeq s k) :=
  isClopen_basicNbhd s _

theorem mem_nbhdSeq (s : Space) (k : ℕ) : s ∈ nbhdSeq s k := mem_basicNbhd s _

theorem exists_nbhdSeq_subset {s : Space} {U : Set Space} (hU : U ∈ 𝓝 s) :
    ∃ k, nbhdSeq s k ⊆ U := by
  obtain ⟨k, hk⟩ := exists_basicNbhd_subset hU
  exact ⟨k, (basicNbhd_anti s (le_nbhdIdx s k)).trans hk⟩

theorem nonempty_homeomorph_annulus (s : Space) (k : ℕ) :
    Nonempty (↥(nbhdSeq s k \ nbhdSeq s (k + 1)) ≃ₜ Space) :=
  nonempty_homeomorph_of_isClopen ((isClopen_nbhdSeq s k).diff (isClopen_nbhdSeq s (k + 1)))
    (nbhdIdx_succ_spec s k).2.2

/-- Van Mill's space is homogeneous. -/
instance homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun x y => ?_⟩
  have hf : ∀ k, Nonempty (↥(nbhdSeq x k \ nbhdSeq x (k + 1)) ≃ₜ
      ↥(nbhdSeq y k \ nbhdSeq y (k + 1))) := fun k => by
    obtain ⟨ex⟩ := nonempty_homeomorph_annulus x k
    obtain ⟨ey⟩ := nonempty_homeomorph_annulus y k
    exact ⟨ex.trans ey.symm⟩
  exact exists_homeomorph_of_annuli (nbhdSeq_zero x) (nbhdSeq_zero y) (nbhdSeq_anti x)
    (nbhdSeq_anti y) (isClopen_nbhdSeq x) (mem_nbhdSeq x) (mem_nbhdSeq y)
    (fun _ hU => exists_nbhdSeq_subset hU) (fun _ hU => exists_nbhdSeq_subset hU)
    fun k => (hf k).some

end TopologyByExample.VanMillEberlein
