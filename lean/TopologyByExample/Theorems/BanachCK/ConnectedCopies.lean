/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Homeomorphisms of sums of copies of connected spaces

A homeomorphism of two discrete sums with connected summands permutes
the components and induces a homeomorphism of each pair of corresponding
components. No separation or compactness is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ConnectedCopies

variable {I J K L : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace J] [DiscreteTopology J] [TopologicalSpace K] [ConnectedSpace K]
  [TopologicalSpace L] [ConnectedSpace L]

/-- A homeomorphism of unions of connected copies is given by a permutation
and a homeomorphism on every copy. -/
theorem exists_equiv (e : I × K ≃ₜ J × L) :
    ∃ (σ : I ≃ J) (g : I → K ≃ₜ L), ∀ i x, e (i, x) = (σ i, g i x) := by
  obtain ⟨a⟩ := (inferInstance : Nonempty K)
  obtain ⟨b⟩ := (inferInstance : Nonempty L)
  let u (i : I) := (e (i, a)).1
  let v (j : J) := (e.symm (j, b)).1
  have hu (i : I) (x : K) : (e (i, x)).1 = u i := by
    have hc : Continuous (fun x : K ↦ (e (i, x)).1) :=
      (e.continuous.comp (continuous_const.prodMk continuous_id)).fst
    exact hc.isConst_of_preconnectedSpace x a
  have hv (j : J) (y : L) : (e.symm (j, y)).1 = v j := by
    have hc : Continuous (fun y : L ↦ (e.symm (j, y)).1) :=
      (e.symm.continuous.comp (continuous_const.prodMk continuous_id)).fst
    exact hc.isConst_of_preconnectedSpace y b
  have hu' (i) : v (u i) = i := by
    rw [← hu i a, ← hv _ (e (i, a)).2, Prod.mk.eta, e.symm_apply_apply]
  have hv' (j) : u (v j) = j := by
    rw [← hv j b, ← hu _ (e.symm (j, b)).2, Prod.mk.eta, e.apply_symm_apply]
  let g (i : I) : K ≃ₜ L :=
    { toFun := fun x ↦ (e (i, x)).2
      invFun := fun y ↦ (e.symm (u i, y)).2
      left_inv := fun x ↦ by
        change (e.symm (u i, (e (i, x)).2)).2 = x
        rw [← hu i x, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun y ↦ by
        have he : (e.symm (u i, y)).1 = i := (hv _ _).trans (hu' i)
        exact (congrArg Prod.snd (congrArg e (show (i, (e.symm (u i, y)).2) = e.symm (u i, y)
          from Prod.ext he.symm rfl))).trans (congrArg Prod.snd (e.apply_symm_apply _))
      continuous_toFun := (e.continuous.comp (continuous_const.prodMk continuous_id)).snd
      continuous_invFun := (e.symm.continuous.comp (continuous_const.prodMk continuous_id)).snd }
  exact ⟨⟨u, v, hu', hv'⟩, g, fun i x ↦ Prod.ext (hu i x) rfl⟩

/-- A nonempty sum of copies of a connected space determines the summand
and the cardinality of the discrete index set. -/
theorem nonempty_homeomorph_iff [Nonempty I] :
    Nonempty (I × K ≃ₜ J × L) ↔ Nonempty (I ≃ J) ∧ Nonempty (K ≃ₜ L) := by
  constructor
  · rintro ⟨e⟩
    obtain ⟨σ, g, -⟩ := exists_equiv e
    obtain ⟨i⟩ := ‹Nonempty I›
    exact ⟨⟨σ⟩, ⟨g i⟩⟩
  rintro ⟨⟨σ⟩, ⟨g⟩⟩
  let e : I ≃ₜ J := ⟨σ, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  exact ⟨e.prodCongr g⟩

end TopologyByExample.ConnectedCopies
