/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarThin
public import TopologyByExample.Spaces.CanjarPPoint
public import TopologyByExample.Spaces.CanjarRapid

/-!
# A rapid P-point from a tower

When the tower number equals the continuum, one can list all decisions
and domination targets along a single tower. The resulting ultrafilter
has pseudointersections for all countable families of members.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Canjar

open Cardinal TowerUltrafilter

private theorem generated {A : Idx → Set ℕ}
    (hi : ∀ i, (A i).Infinite)
    (hd : ∀ i j, i < j → A j ⊆* A i ∧ (A i \ A j).Infinite)
    (he : ∀ D : Set ℕ, ∃ i, A i ⊆ D ∨ A i ⊆ Dᶜ) :
    ∃ p : Ultrafilter ℕ, IsTowerGenerated p A := by
  have hl {i j : Idx} (h : i ≤ j) : A j ⊆* A i := by
    rcases h.eq_or_lt with rfl | h
    · exact AlmostSubset.refl _
    · exact (hd i j h).1
  let F : Filter ℕ := {
    sets := {s | ∃ i, A i ⊆* s}
    univ_sets := ⟨Classical.arbitrary Idx, almostSubset_of_subset (subset_univ _)⟩
    sets_of_superset := fun ⟨i, h⟩ hst ↦ ⟨i, h.trans_subset hst⟩
    inter_sets := fun ⟨i, hs⟩ ⟨j, ht⟩ ↦
      ⟨max i j, almostSubset_inter ((hl (le_max_left _ _)).trans hs)
        ((hl (le_max_right _ _)).trans ht)⟩ }
  have hf (s) : s ∈ F ↔ ∃ i, A i ⊆* s := Iff.rfl
  have : F.NeBot := by
    constructor
    intro h
    obtain ⟨i, hi'⟩ := (hf ∅).mp (by rw [h]; simp)
    exact hi i (by simpa [AlmostSubset] using hi')
  let p := Ultrafilter.of F
  have hp : p.toFilter ≤ F := Ultrafilter.of_le _
  refine ⟨p, hi, fun _ _ ↦ hd _ _, fun s ↦ ⟨fun hs ↦ ?_, fun h ↦ hp ((hf s).mpr h)⟩⟩
  obtain ⟨i, h | h⟩ := he s
  · exact ⟨i, almostSubset_of_subset h⟩
  have hc : sᶜ ∈ p.toFilter := hp ((hf _).mpr ⟨i, almostSubset_of_subset h⟩)
  obtain ⟨k, hk, hkc⟩ := Filter.nonempty_of_mem (inter_mem hs hc)
  exact (hkc hk).elim

/-- If the tower number equals the continuum there is a rapid free P-point. -/
theorem exists_rapid (ht : 𝔠 ≤ 𝔱) :
    ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ Rapid p ∧ PPoint p := by
  obtain ⟨d⟩ : Nonempty (Set ℕ ↪ Idx) := by
    apply (le_def _ _).mp
    rw [mk_set, mk_nat, two_power_aleph0, Idx, mk_toType_towerLength]
    exact ht
  obtain ⟨g⟩ : Nonempty ((ℕ → ℕ) ↪ Idx) := by
    apply (le_def _ _).mp
    rw [Idx, mk_toType_towerLength]
    exact le_trans (by simp : #(ℕ → ℕ) ≤ 𝔠) ht
  obtain ⟨A, hi, hd, he, hb⟩ := fast_tower (invFun d) (invFun g)
  have hh (s : Set ℕ) : ∃ i, A i ⊆ s ∨ A i ⊆ sᶜ := by
    obtain ⟨i, rfl⟩ := invFun_surjective d.injective s
    exact ⟨i, he i⟩
  obtain ⟨p, hp⟩ := generated hi hd hh
  refine ⟨p, hp.le_cofinite, fun h ↦ ?_, fun B ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := invFun_surjective g.injective h
    obtain ⟨f, hf, ha, hh⟩ := hb i
    exact ⟨f, hf, (hp.mem_iff _).mpr ⟨i, ha.symm ▸ AlmostSubset.refl _⟩, hh⟩
  · exact hp.exists_pseudoIntersection B (mk_nat.trans_lt aleph0_lt_towerNumber)

/-- CH gives the needed lower bound on the tower number. -/
theorem rapid_of_ch (h : continuum.{0} = ℵ₁) :
    ∃ p : Ultrafilter ℕ, p.toFilter ≤ cofinite ∧ Rapid p ∧ PPoint p :=
  exists_rapid (h.trans_le (aleph_one_le_iff.mpr aleph0_lt_towerNumber))

end TopologyByExample.Canjar
