/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Compact
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Totally disconnected subspaces and dispersion sets in row spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

variable {X I : Type*} [TopologicalSpace X] {p : X → I}

namespace Rows

/-- A subspace either occupies finitely many rows and is discrete,
or has infinitely many rows and is hyperconnected. -/
theorem totally_disconnected_iff (h : Rows p) (S : Set X) :
    IsTotallyDisconnected S ↔ (p '' S).Finite := by
  constructor
  · intro ht
    by_contra hi
    let q := fun x : S ↦ p x.val
    have he : range q = p '' S := by
      ext i
      constructor
      · rintro ⟨x, rfl⟩
        exact mem_image_of_mem p x.property
      rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    have hh := (h.subspace S).hyperconnected (show (range q).Infinite from he.symm ▸ hi)
    have hs : IsPreconnected S := isPreconnected_iff_preconnectedSpace.mpr inferInstance
    exact hi ((ht S Subset.rfl hs).finite.image p)
  intro hf D hd hc
  exact hc.isDiscrete_iff_subsingleton.mp (h.discrete_on (hf.subset (image_mono hd)))

/-- Countable dispersion is equivalent to covering all but countably
many points by finitely many rows. -/
theorem dispersion_iff (h : Rows p) :
    HasCountableDispersionSet X ↔ ∃ J : Set I, J.Finite ∧ (p ⁻¹' J)ᶜ.Countable := by
  constructor
  · rintro ⟨D, hd, ht⟩
    refine ⟨_, (h.totally_disconnected_iff _).mp ht, hd.mono fun x hx ↦ ?_⟩
    exact by_contra fun he ↦ hx (mem_image_of_mem _ he)
  rintro ⟨J, hj, hc⟩
  refine ⟨_, hc, (h.totally_disconnected_iff _).mpr ?_⟩
  rw [compl_compl]
  exact hj.subset (image_preimage_subset _ _)

/-- Uncountably many occupied rows rule out countable dispersion. -/
theorem no_dispersion (h : Rows p) (hi : ¬(range p).Countable) :
    ¬ HasCountableDispersionSet X := by
  intro hd
  obtain ⟨J, hj, hc⟩ := h.dispersion_iff.mp hd
  refine hi ((hj.countable.union (hc.image p)).mono ?_)
  rintro _ ⟨x, rfl⟩
  exact or_iff_not_imp_left.mpr fun he ↦ mem_image_of_mem p he

end Rows

end TopologyByExample.FiniteRows
