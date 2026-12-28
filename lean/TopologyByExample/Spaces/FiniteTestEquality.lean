/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestOrdinal
public import TopologyByExample.Spaces.FiniteTestTraces

/-!
# The cuts detected by equality tests

With uncountably many tips, one side of a separated cut must fit
into the finite test set at a carefully chosen tip.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set

variable {Y : Type}

theorem equality_cut {A : Set Y} (ha : A.Finite) : (equalities Y).LocalCut A := by
  refine ⟨fun _ ↦ ha.toFinset, fun x hx z hz ↦ ⟨x, ha.mem_toFinset.mpr hx,
    ha.mem_toFinset.mpr hx, bit_reads {x} x rfl z ?_⟩⟩
  exact fun e ↦ hz ((show z = x from e).symm ▸ hx)

variable [Uncountable Y]

theorem equality_iff (A : Set Y) :
    (equalities Y).LocalCut A ↔ A.Finite ∨ Aᶜ.Finite := by
  classical
  constructor
  · intro ha
    have hc : (equalities Y).SmallColumns := fun _ ↦ Set.to_countable (α := Bool) _
    obtain ⟨L, hl, hh⟩ := hc.traces ha
    obtain ⟨x, hx⟩ : ∃ x, x ∉ L := by
      by_contra! h
      exact not_countable_univ (α := Y) (hl.mono fun _ _ ↦ h _)
    obtain ⟨J, hj, he⟩ := hh x
    have ht (z : Y) (hz : z ∉ J) : x ∈ A ↔ z ∈ A := by
      apply he z
      intro i hi
      change Y at x i
      have nx : x ≠ i := fun e ↦ hx (e.symm ▸ hj hi)
      have nz : z ≠ i := fun e ↦ hz (e.symm ▸ hi)
      change bit ({i} : Set Y) x = bit {i} z
      simp [bit, nx, nz]
    by_cases hy : x ∈ A
    · exact Or.inr (J.finite_toSet.subset (fun z hz ↦
        Classical.byContradiction fun he ↦ hz ((ht z he).mp hy)))
    exact Or.inl (J.finite_toSet.subset (fun z hz ↦
      Classical.byContradiction fun he ↦ hy ((ht z he).mpr hz)))
  rintro (ha | ha)
  · exact equality_cut ha
  have h := (equality_cut ha).compl
  change (equalities Y).LocalCut (Aᶜᶜ : Set Y) at h
  rwa [compl_compl] at h

theorem equalities_not_pseudo : ¬ PseudonormalSpace (equalities Y).Space := by
  let e := Infinite.natEmbedding Y
  intro h
  rcases (equality_iff (range e)).mp ((equalities Y).pseudo_iff.mp h _ (countable_range e))
    with hs | hs
  · exact infinite_range_of_injective e.injective hs
  exact not_countable_univ (α := Y) (((countable_range e).union hs.countable).mono
    fun x _ ↦ em (x ∈ range e))

end TopologyByExample.FiniteTests
