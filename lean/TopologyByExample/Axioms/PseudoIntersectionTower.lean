/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Assignments
import TopologyByExample.Axioms.PseudoIntersectionTower.Cofinality
import TopologyByExample.Axioms.PseudoIntersectionTower.Colouring

/-!
# The pseudointersection number equals the tower number

We prove the Malliaris–Shelah theorem `𝔭 = 𝔱` directly for subsets of the integers.
If `𝔭 < 𝔱`, a family witnessing `𝔭` gives a gap in finite intervals modulo finite sets,
persistent on every infinite subsequence. The lower side has cofinality κ less than `𝔭`.
Colour pairs of upper endpoints by κ colours. The finite assignment lemma supplies
values below every upper endpoint, with the larger value on each pair required to
reach a lower endpoint determined by its colour. Every value is bounded by a member
of the cofinal family, after simultaneous thinning. The colouring precludes this.

## References

* M. Malliaris and S. Shelah, *Cofinality spectrum theorems in model theory,
  set theory, and general topology*, J. Amer. Math. Soc. 29 (2016), 237–297.
* D. Ulrich, *A streamlined proof of `𝔭 = 𝔱`*, arXiv:1810.09426, §§2–4.
  We use finite rows and thin their index sets by the definition of `𝔱` throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics

open TowerArgument

private theorem no_gap {I : Set ℕ} {a b : Stage → ℕ → ℕ}
    (hp : pseudoIntersectionNumber < 𝔱) (h : Gap I a b) : False := by
  obtain ⟨κ, hκ, hk, c, d, hc, hd⟩ := h.basis hp
  obtain ⟨col, hcol⟩ := pair_colours hκ (hk.trans_eq mk_stage.symm)
  let q i j := a (d (col i j))
  obtain ⟨J, t, hJ, hJI, ht, hq⟩ := Assignments.select (q := q) h hp
    (fun i j k ↦ (h.between (d (col i j)) k).mono fun _ he ↦ he.le)
  obtain ⟨L, hL, hLJ, hcmp⟩ := decide_many hJ (stage_pairs_lt hp)
    (fun p n ↦ t p.1 n ≤ a p.2 n)
  have hLI := hLJ.trans hJI
  have hbound (i : Stage) : ∃ k, ∀ᶠ n in along L, t i n ≤ a (c k) n := by
    by_contra hn
    refine h.empty L hL hLI (t i) (fun j ↦ ?_)
      (fun j ↦ (ht i j).filter_mono (along_mono hLJ))
    obtain ⟨k, he⟩ := hc j
    have hlt := (hcmp (i, c k)).resolve_left (fun h ↦ hn ⟨k, h⟩)
    filter_upwards [hlt, he.filter_mono (along_mono hLI)] with n hn he
    exact he.trans_lt (lt_of_not_ge hn)
  choose f hf using hbound
  obtain ⟨i, j, _, he, hle⟩ := hcol f
  have := hL.cofinite_inf_principal_neBot
  have hj := hf j
  rw [← he] at hj
  obtain ⟨n, hi, hj, hlo, hhi⟩ := ((hf i).and (hj.and
    (((hd _ _ hle).filter_mono (along_mono hLI)).and
      ((hq i j).filter_mono (along_mono hLJ))))).exists
  exact hlo.not_ge (hhi.trans (max_le hi hj))

/-- **Malliaris–Shelah, `𝔭 = 𝔱`.** The least size of a family with the strong finite
intersection property and no infinite pseudointersection is the least length of a tower. -/
theorem pseudoIntersectionNumber_eq_towerNumber : pseudoIntersectionNumber = 𝔱 := by
  refine pseudoIntersectionNumber_le_towerNumber.antisymm ?_
  by_contra! hp
  obtain ⟨_, _, _, h⟩ := exists_gap hp
  exact no_gap hp h

/-- The pseudointersection number is regular. -/
theorem isRegular_pseudoIntersectionNumber : Cardinal.IsRegular pseudoIntersectionNumber :=
  pseudoIntersectionNumber_eq_towerNumber.symm ▸ isRegular_towerNumber

/-- A maximal tower number is equivalent to a maximal pseudointersection number. -/
theorem pseudoIntersectionNumber_eq_continuum_iff_towerNumber_eq :
    pseudoIntersectionNumber = 𝔠 ↔ 𝔱 = 𝔠 := by
  rw [pseudoIntersectionNumber_eq_towerNumber]

/-- The implication from the tower assumption to the pseudointersection assumption. -/
theorem pseudoIntersectionNumber_eq_continuum_of_t_eq_c (h : 𝔱 = 𝔠) :
    pseudoIntersectionNumber = 𝔠 :=
  pseudoIntersectionNumber_eq_towerNumber.trans h

end TopologyByExample.CardinalCharacteristics
