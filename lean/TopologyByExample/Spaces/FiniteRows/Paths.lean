/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Extension
public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Analysis.Real.Cardinality

/-!
# Injective paths without arcs

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal

universe u v w

variable {X : Type u} [TopologicalSpace X]

namespace Rows

section Separation

variable {I : Type v} {p : X → I}

/-- Every Hausdorff subspace for finite row complements is discrete. -/
theorem discrete_embedding (h : Rows p) {Y : Type w} [TopologicalSpace Y]
    [T2Space Y] {f : Y → X} (hf : IsEmbedding f) : DiscreteTopology Y := by
  have hr : Rows (p ∘ f) := by
    intro U
    constructor
    · rintro ho ⟨x, hx⟩
      obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
      refine ((h V).mp hv ⟨f x, hx⟩).subset ?_
      rintro _ ⟨y, hy, rfl⟩
      exact mem_image_of_mem p hy
    · intro hu
      rcases U.eq_empty_or_nonempty with rfl | hn
      · exact isOpen_empty
      have hc : IsClosed (f '' Uᶜ) := h.closed (by rw [image_image]; exact hu hn)
      have he := hc.isOpen_compl.preimage hf.continuous
      rwa [preimage_compl, preimage_image_eq _ hf.injective, compl_compl] at he
  rcases subsingleton_or_nontrivial Y with hY | hY
  · infer_instance
  apply hr.discrete
  by_contra hn
  have := hr.hyperconnected hn
  exact not_preirreducible_nontrivial_t2 Y

/-- No such space with two distinct points is arc-connected. -/
theorem not_arc (h : Rows p) [Nontrivial X] : ¬ArcConnectedSpace X := by
  intro ha
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨f, hf⟩ := ha.exists_arc x y hxy
  have := h.discrete_embedding hf
  have hc : IsClopen ({0} : Set unitInterval) := ⟨isClosed_singleton, isOpen_discrete _⟩
  have he := hc.eq_univ ⟨0, rfl⟩
  exact one_ne_zero (α := unitInterval) (show (1 : unitInterval) ∈ ({0} : Set unitInterval)
    by rw [he]; trivial)

end Separation

variable {I : Type} {p : X → I}

/-- With at least continuum many rows, every pair of distinct points
can be joined by an injective path. -/
theorem injective_paths (h : Rows p) (hs : 𝔠 ≤ #(range p)) :
    InjectivelyPathConnectedSpace X := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  let f := fun t : unitInterval ↦ if t = 0 then x else y
  let A : Set unitInterval := {0, 1}
  have hf : A.Finite := (finite_singleton _).insert _
  have hi : InjOn f A := by
    rintro s (rfl | rfl) t (rfl | rfl) <;> simp [f, hxy, hxy.symm]
  have hinf : (range p).Infinite := aleph0_le_mk_set.mp (aleph0_le_continuum.trans hs)
  have hsize : #unitInterval ≤ #(range p \ p '' (f '' A) : Set I) := by
    rwa [mk_unitInterval, mk_sdiff_eq_left_of_finite hinf ((hf.image _).image _)]
  obtain ⟨g, he, hg⟩ := h.extend_injection hf.isClosed (hf.continuousOn f) hi hsize
  refine ⟨⟨g, ?_, ?_⟩, hg⟩
  · exact (he (show (0 : unitInterval) ∈ A from Or.inl rfl)).trans (ite_eq_left rfl)
  · exact (he (show (1 : unitInterval) ∈ A from Or.inr rfl)).trans (ite_eq_right one_ne_zero)

end Rows

end TopologyByExample.FiniteRows
