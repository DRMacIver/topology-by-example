/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Connected second-countable countable dense homogeneous spaces are homogeneous

Problem TBE-OP-4916 asks whether every preconnected, second-countable, countable dense
homogeneous space is homogeneous, without a Baire category hypothesis and without any separation
axiom. The answer is yes.

Fix `x` and let `O` be its orbit under the autohomeomorphisms. If `O` had empty interior, its
complement would be dense, and by second countability it would contain a countable dense set `D`.
An autohomeomorphism carrying the countable dense set `insert x D` onto `D` would send `x` into
`D`, outside the orbit of `x`, which is absurd. So `O` has an interior point, and translating
it by autohomeomorphisms shows that `O` is open. Every orbit is open, so `O` is also closed, and
preconnectedness gives `O = univ`.

## References and sources

* J. van Mill, "On countable dense and n-homogeneity", *Canad. Math. Bull.* 56 (2013),
  860–869, Introduction, Theorem 3.1 and Corollary 3.2 (read): for Tychonoff spaces, with
  separability included in the definition of countable dense homogeneity, every connected
  countable dense homogeneous space is homogeneous; van Mill attributes this to Fitzpatrick and
  Lauer, and the first countable case to Bennett. The statement proved here assumes no separation
  axiom.

The argument, which uses no separation axiom, was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean. The last step is
the library's `TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous`. Not claimed as
new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4916

variable {X : Type} [TopologicalSpace X]

/-- The orbit of `x` under the autohomeomorphisms of `X`. -/
def orbit (x : X) : Set X := {y | ∃ h : X ≃ₜ X, h x = y}

/-- An orbit with an interior point is open. -/
theorem isOpen_orbit_of_nonempty_interior {x : X} (hx : (interior (orbit x)).Nonempty) :
    IsOpen (orbit x) := by
  obtain ⟨z, hz⟩ := hx
  have hzO : z ∈ orbit x := interior_subset hz
  obtain ⟨m, rfl⟩ := hzO
  refine isOpen_iff_forall_mem_open.2 ?_
  rintro _ ⟨k, rfl⟩
  let φ : X ≃ₜ X := m.symm.trans k
  refine ⟨φ '' interior (orbit x), ?_, φ.isOpenMap _ isOpen_interior, ⟨m x, hz, by simp [φ]⟩⟩
  rintro _ ⟨_, hw, rfl⟩
  obtain ⟨j, rfl⟩ := interior_subset hw
  exact ⟨j.trans φ, rfl⟩

/-- In a second-countable countable dense homogeneous space every orbit has an interior point. -/
theorem nonempty_interior_orbit [SecondCountableTopology X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] (x : X) :
    (interior (orbit x)).Nonempty := by
  by_contra hne
  rw [not_nonempty_iff_eq_empty, interior_eq_empty_iff_dense_compl] at hne
  obtain ⟨D, hDsub, hDc, hDd⟩ := hne.exists_countable_dense_subset
  obtain ⟨h, hh⟩ := TopologyByExample.CountableDenseHomogeneousSpace.out (insert x D) D
    (hDc.insert x) (hDd.mono (subset_insert _ _)) hDc hDd
  have : h x ∈ D := hh ▸ mem_image_of_mem h (mem_insert x D)
  exact hDsub this ⟨h, rfl⟩

/-- In a second-countable countable dense homogeneous space every orbit is open. -/
theorem openOrbitsSpace [SecondCountableTopology X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] : TopologyByExample.OpenOrbitsSpace X :=
  ⟨fun x => isOpen_orbit_of_nonempty_interior (nonempty_interior_orbit x)⟩

/-- Every preconnected, second-countable, countable dense homogeneous space is homogeneous. -/
theorem homogeneousSpace [PreconnectedSpace X] [SecondCountableTopology X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  have := openOrbitsSpace (X := X)
  TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous

/-- The answer to the problem is positive. -/
theorem proved : FrontierMined.SharpnessConnectedSecondCountableCdhHomogeneousNoBaire :=
  fun _ _ _ _ _ => homogeneousSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4916
