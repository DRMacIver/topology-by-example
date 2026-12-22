/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparableCdhOrbits

/-!
# Homeomorphism orbits from countable tightness

In a separable space of countable tightness every dense set contains a countable
dense subset. In a countable dense homogeneous space this prevents the complement
of an orbit from being dense.

The tightness hypothesis is not needed: `openOrbits` is the special case of
`SeparableCdhOrbits.openOrbits`, which proves it for every separable countable dense homogeneous
space.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. The derivation of `openOrbits` from `SeparableCdhOrbits.openOrbits` was
written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightCdhOrbits

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a separable countably tight space one can thin any dense set to a countable one. -/
theorem thin [SeparableSpace X] [CountablyTightSpace X] {A : Set X} (hA : Dense A) :
    ∃ E ⊆ A, E.Countable ∧ Dense E := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  choose C hsub hcount hcl using fun x : D ↦ CountablyTightSpace.out A x.val (hA x.val)
  refine ⟨⋃ x : D, C x, iUnion_subset hsub, countable_iUnion hcount, ?_⟩
  have h : D ⊆ closure (⋃ x : D, C x) := by
    intro x hx
    let d : D := ⟨x, hx⟩
    exact closure_mono (subset_iUnion C d) (hcl d)
  exact fun x ↦ closure_minimal h isClosed_closure (hd x)

/-- Dense sets containing countable dense subsets suffice for open orbits under CDH. -/
theorem of_dense_subsets [CountableDenseHomogeneousSpace X]
    (h : ∀ A : Set X, Dense A → ∃ E ⊆ A, E.Countable ∧ Dense E) : OpenOrbitsSpace X := by
  constructor
  intro x
  let O := {y : X | ∃ e : X ≃ₜ X, e x = y}
  have hi : (interior O).Nonempty := by
    by_contra hn
    have hd : Dense Oᶜ :=
      interior_eq_empty_iff_dense_compl.mp (not_nonempty_iff_eq_empty.mp hn)
    obtain ⟨E, hE, hc, he⟩ := h _ hd
    obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out E (insert x E)
      hc he (hc.insert x) (he.mono (subset_insert x E))
    obtain ⟨y, hy, hyx⟩ := (show x ∈ f '' E by rw [hf]; exact mem_insert _ _)
    exact hE hy ⟨f.symm, by rw [← hyx, f.symm_apply_apply]⟩
  obtain ⟨z, hz⟩ := hi
  obtain ⟨e, he⟩ := (show ∃ e : X ≃ₜ X, e x = z from interior_subset hz)
  rw [← he] at hz
  change IsOpen O
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨g, rfl⟩
  let f := e.symm.trans g
  have hmap := f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hz)
  rw [show f (e x) = g x by simp [f]] at hmap
  apply Filter.mem_of_superset hmap
  rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
  exact ⟨k.trans f, rfl⟩

/-- Separable countable dense homogeneous spaces of countable tightness have open orbits. This is
a special case of `SeparableCdhOrbits.openOrbits`, which needs no tightness; the tightness argument
is kept so that the statement matches its theorem record. -/
@[nolint unusedArguments]
theorem openOrbits [SeparableSpace X] [CountableDenseHomogeneousSpace X]
    [CountablyTightSpace X] : OpenOrbitsSpace X :=
  SeparableCdhOrbits.openOrbits

end TopologyByExample.TightCdhOrbits
