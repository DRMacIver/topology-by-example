/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointMixed
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Cardinals.OpenAlgebras

/-!
# Disconnected target groups in the ranked function space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.IdealPoint

namespace Ranked

variable (G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
    [MetrizableSpace G]

/-- An open component would map onto the entire factor by some projection. -/
theorem no_open_components (h : ¬PreconnectedSpace G) : ¬LocalHomotopy.OpenComponents (Cp G) := by
  have := domain_uncountable
  let M := family.functionModel G
  obtain ⟨x, _⟩ := M.origin
  intro hc
  let W := connectedComponent x
  obtain ⟨F, hf⟩ := M.free (W := W) (LocalHomotopy.components_iff.mp hc x)
    ⟨x, mem_connectedComponent⟩
  obtain ⟨d, hd⟩ := F.finite_toSet.exists_notMem
  have he : (fun z ↦ M.f z d) '' W = univ := eq_univ_of_forall (hf d hd)
  exact h ⟨he ▸ isPreconnected_connectedComponent.image _ (M.eval d).continuousOn⟩

/-- Taking a fixed nontrivial clopen test at different coordinates gives
distinct clopen subsets of the function group. -/
theorem many_clopen (h : ¬PreconnectedSpace G) : ¬CountablyManyClopenSets (Cp G) := by
  classical
  rw [preconnectedSpace_iff_clopen] at h
  push Not at h
  obtain ⟨S, hs, ha, hb⟩ := h
  obtain ⟨a, ha⟩ := ha
  obtain ⟨b, hb⟩ := nonempty_compl.mpr hb
  let M := family.functionModel G
  let f (d : family.Domain) : {U : Set (Cp G) | IsClopen U} :=
    ⟨(fun z ↦ M.f z d) ⁻¹' S, hs.preimage (M.eval d)⟩
  have hi : Injective f := by
    intro i j e
    by_contra hn
    obtain ⟨x, hx⟩ := M.realize (update (fun _ ↦ b) i a) {i, j}
    have hx' : x ∈ (f i).val := by
      change M.f x i ∈ S
      rwa [hx (by simp : i ∈ (↑({i, j} : Finset family.Domain) : Set family.Domain)), update_self]
    rw [e] at hx'
    change M.f x j ∈ S at hx'
    rw [hx (by simp : j ∈ (↑({i, j} : Finset family.Domain) : Set family.Domain)),
      update_of_ne (Ne.symm hn)] at hx'
    exact hb hx'
  intro hcount
  have := domain_uncountable
  exact not_countable hi.countable

/-- The product of the integer-valued and real-valued groups separates
its different components by clopen sets. -/
theorem mixed_quasi : ConnectedQuasicomponents (Cp Mixed) := by
  have hz : ZeroDimensionalSpace (Cp ℤ) := family.function_zero
  have := real_contractible
  have : ConnectedQuasicomponents (Cp ℤ) := ConnectedQuasicomponents.of_zeroDimensional
  have : ConnectedQuasicomponents (Cp ℝ) :=
    ConnectedQuasicomponents.of_openComponents LocalHomotopy.components_of_connected
  have : ConnectedQuasicomponents (Cp ℤ × Cp ℝ) := ConnectedQuasicomponents.prod
  exact ConnectedQuasicomponents.of_homeomorph (family.targetProduct ℤ ℝ)

end Ranked

end TopologyByExample.IdealPoint
