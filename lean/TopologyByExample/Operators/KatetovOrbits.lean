/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovSequences
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore

/-!
# Orbits in Katětov extensions

When every orbit meets a first countable original space, the
extension itself is first countable. A countable original space
also yields a countable partition into closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

/-- Local connectedness passes to the original open subspace. -/
theorem reflect_locallyConnected [LocallyConnectedSpace (KatetovExtension X)] :
    LocallyConnectedSpace X := embedding.locallyConnectedSpace

/-- The old singletons and the remainder form a countable closed partition. -/
theorem subsingleton_of_sigmaConnected [T2Space X] [Countable X]
    [h : RadialMore.SigmaConnected (KatetovExtension X)] : Subsingleton X := by
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat X
  let f : KatetovExtension X → ℕ
    | base x => g x + 1
    | added _ => 0
  have hc (n) : IsClosed {z | f z = n} := by
    cases n with
    | zero =>
      have he : {z | f z = 0} = (range base)ᶜ := by
        ext z
        cases z <;> simp [f]
      exact he.symm ▸ embedding.isOpen_range.isClosed_compl
    | succ n =>
      apply Set.Subsingleton.isClosed
      rintro (x | p) hx (y | q) hy
      · exact congrArg base (hg (Nat.succ.inj (Eq.trans hx (Eq.symm hy))))
      · cases hy
      · cases hx
      cases hx
  exact ⟨fun x y ↦ hg (Nat.succ.inj (h.out f hc (base x) (base y)))⟩

variable [T1Space X] [FirstCountableTopology X]

private theorem of_meets (h : ∀ z : KatetovExtension X, ∃ x : X,
    ∃ e : KatetovExtension X ≃ₜ KatetovExtension X, e (base x) = z) :
    QuasiHClosedSpace X := by
  have : FirstCountableTopology (KatetovExtension X) := by
    refine ⟨fun z ↦ ?_⟩
    obtain ⟨x, e, rfl⟩ := h z
    rw [← e.map_nhds_eq, ← embedding.map_nhds_eq]
    infer_instance
  exact quasiHClosed_of_sequential_t1

/-- Every open orbit meets the dense original copy. -/
theorem of_openOrbits [h : OpenOrbitsSpace (KatetovExtension X)] : QuasiHClosedSpace X := by
  refine of_meets fun z ↦ ?_
  obtain ⟨x, e, he⟩ := dense.exists_mem_open (h.out z) ⟨z, Homeomorph.refl _, rfl⟩
  exact ⟨x, e.symm, e.symm_apply_eq.mpr he.symm⟩

/-- Adjoin a single point to a countable dense subset of the original copy. -/
theorem of_cdh [SeparableSpace X] [h : CountableDenseHomogeneousSpace (KatetovExtension X)] :
    QuasiHClosedSpace X := by
  obtain ⟨D, hd, hd'⟩ := exists_countable_dense X
  have he := dense.dense_image embedding.continuous hd'
  refine of_meets fun z ↦ ?_
  obtain ⟨e, heq⟩ := h.out _ _ (hd.image base) he ((hd.image base).insert z)
    (he.mono (subset_insert _ _))
  obtain ⟨_, ⟨x, -, rfl⟩, hx⟩ := heq.symm.subset (mem_insert z _)
  exact ⟨x, e, hx⟩

end TopologyByExample.KatetovExtension
