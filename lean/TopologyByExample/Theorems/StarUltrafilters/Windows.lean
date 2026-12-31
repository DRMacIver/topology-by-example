/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Bases

/-!
# Finite coordinate tests and open saturations in products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

variable {K J : Type} [TopologicalSpace K]

/-- Membership in an open set can be certified by keeping the first
coordinate and finitely many Boolean entries. -/
theorem window {U : Set (K × (J → Bool))} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ F : Set J, F.Finite ∧ ∀ y : K × (J → Bool),
      y.1 = x.1 → (∀ j ∈ F, y.2 j = x.2 j) → y ∈ U := by
  obtain ⟨V, W, -, hw, hv, hxw, hs⟩ := isOpen_prod_iff.mp ho x.1 x.2 hx
  have ht := hw.mem_nhds hxw
  rw [nhds_pi] at ht
  obtain ⟨F, hf, R, hr, hm⟩ := Filter.mem_pi.mp ht
  refine ⟨F, hf, fun y he h ↦ hs ⟨he.symm ▸ hv, hm ?_⟩⟩
  intro j hj
  change y.2 j ∈ R j
  rw [h j hj]
  exact mem_of_mem_nhds (hr j)

/-- Saturate a set by allowing changes outside the indicated coordinates. -/
def saturate (F : Set J) (U : Set (K × (J → Bool))) :=
  {x : K × (J → Bool) | ∃ y ∈ U, y.1 = x.1 ∧ ∀ j ∈ F, y.2 j = x.2 j}

theorem open_saturate (F : Set J) {U : Set (K × (J → Bool))} (ho : IsOpen U) :
    IsOpen (saturate F U) := by
  classical
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨y, hy, h, he⟩
  let f (z : K × (J → Bool)) := (z.1, fun j ↦ if j ∈ F then z.2 j else y.2 j)
  have hc : Continuous f := by
    refine continuous_fst.prodMk (continuous_pi fun j ↦ ?_)
    by_cases hj : j ∈ F
    · simp only [ite_eq_left hj]
      exact (continuous_apply j).comp continuous_snd
    simp only [ite_eq_right hj]
    exact continuous_const
  have hxy : f x = y := by
    refine Prod.ext h.symm (funext fun j ↦ ?_)
    change (if j ∈ F then x.2 j else y.2 j) = y.2 j
    split
    · exact (he _ ‹_›).symm
    · rfl
  exact mem_of_superset ((ho.preimage hc).mem_nhds (show f x ∈ U by rwa [hxy]))
    fun z hz ↦ ⟨f z, hz, rfl, fun _ hj ↦ ite_eq_left hj⟩

end

end TopologyByExample.StarUltrafilters
