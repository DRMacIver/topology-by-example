/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.LocallyCompactRegular
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A nonmeagre P-filter when the dominating number is the continuum

Ketonen's P-point theorem supplies the ultrafilter. We turn its partition
property into pseudointersections and prove nonmeagreness by flipping all
the bits of Cantor space. See Kunen, Medini and Zdomskyy,
*Seven characterizations of non-meager P-filters*, §1, arXiv:1311.1677.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

namespace TopologyByExample.OpenProblems.Resolved.NonmeagrePFilter

open Set RecentProgress2 TopologyByExample.SetTheory

/-- Assign each integer to the first set in the sequence that misses it.
Intersecting each set with a tail ensures the assignment is total. -/
private theorem pfilter {u : Ultrafilter ℕ} (hu : IsPPointUltrafilter u) :
    IsPFilterOnNat (u : Filter ℕ) := by
  classical
  have tail (n : ℕ) : {k | n ≤ k} ∈ u :=
    hu.1 (show {k : ℕ | n ≤ k} ∈ Filter.cofinite from
      (finite_Iio n).subset (fun k hx ↦ show k < n from lt_of_not_ge (show ¬ n ≤ k from hx)))
  refine ⟨inferInstance, tail, ?_⟩
  intro A hA
  let S (n : ℕ) := A n ∩ Ici n
  have hs (n : ℕ) : S n ∈ u := Filter.inter_mem (hA n) (tail n)
  have miss (k : ℕ) : ∃ n, k ∉ S n :=
    ⟨k + 1, fun h ↦ (Nat.not_succ_le_self k) h.2⟩
  let f (k : ℕ) := Nat.find (miss k)
  let P (n : ℕ) := {k | f k = n}
  have part : IsIndexedPartition P := by
    refine ⟨eq_univ_of_forall fun k ↦ mem_iUnion.mpr ⟨f k, rfl⟩, ?_⟩
    intro i j hne
    exact eq_empty_of_forall_notMem fun k hk ↦ hne ((show f k = i from hk.1).symm.trans hk.2)
  rcases hu.2 P part with ⟨n, hn, _⟩ | ⟨B, hB, hfin⟩
  · obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (Filter.inter_mem hn (hs n))
    have hmiss : k ∉ S (f k) := Nat.find_spec (miss k)
    exact (hmiss ((show f k = n from hk).symm ▸ hk')).elim
  · refine ⟨B, hB, fun n ↦ ?_⟩
    apply ((finite_Iic n).biUnion fun i _ ↦ hfin i).subset
    rintro k ⟨hk, hk'⟩
    have hle : f k ≤ n := Nat.find_min' (miss k) (show k ∉ S n from fun h ↦ hk' h.1)
    exact mem_iUnion₂.mpr ⟨f k, hle, hk, rfl⟩

/-- The bit flip carries the ultrafilter onto its complement. -/
private theorem nonmeagre (u : Ultrafilter ℕ) : ¬ IsMeagre (filterAsSubspace u) := by
  let flip (x : ℕ → Bool) (n : ℕ) := !(x n)
  have hc : Continuous flip := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply n)
  have inv : Function.Involutive flip := fun x ↦ funext fun n ↦ Bool.not_not (x n)
  let e : (ℕ → Bool) ≃ₜ (ℕ → Bool) := ⟨⟨flip, flip, inv, inv⟩, hc, hc⟩
  intro hm
  have hu : filterAsSubspace u ∪ e ⁻¹' filterAsSubspace u = univ := by
    apply eq_univ_of_forall
    intro x
    rcases u.mem_or_compl_mem {n | x n = true} with h | h
    · exact Or.inl h
    · right
      change {n | !(x n) = true} ∈ u
      exact Filter.mem_of_superset h fun n hn ↦ by
        simpa using (show x n ≠ true from hn)
  have hall := hm.union (hm.preimage_of_isOpenMap e.continuous e.isOpenMap)
  rw [hu] at hall
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hall

/-- The positive direction of TBE-OP-0188 follows from Ketonen's hypothesis. -/
public theorem of_d_eq_c
    (hd : TopologyByExample.CardinalCharacteristics.dominatingNumber = Cardinal.continuum) :
    MarciszewskiZfcNonMeagrePFilterOnNat := by
  obtain ⟨u, hu⟩ := existsPPointUltrafilter_of_dominatingNumber_eq_continuum hd
  exact ⟨u, pfilter hu, nonmeagre u⟩

/-- TBE-OP-0188 under a hypothesis with a consistency certificate. -/
public theorem of_ma (h : MartinsAxiomSigmaCentredFull) :
    MarciszewskiZfcNonMeagrePFilterOnNat := by
  obtain ⟨u, hu⟩ := existsPPointUltrafilter_of_maSigmaCentred h
  exact ⟨u, pfilter hu, nonmeagre u⟩

assert_standard_axioms of_d_eq_c
assert_standard_axioms of_ma

end TopologyByExample.OpenProblems.Resolved.NonmeagrePFilter
