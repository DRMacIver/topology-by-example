/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Constructions

/-!
# The topology of finite row complements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

universe u v

variable {X : Type u} {I : Type v}

/-- A nonempty open set may omit arbitrary points from finitely many rows. -/
@[instance_reducible]
def topology (p : X → I) : TopologicalSpace X where
  IsOpen U := U.Nonempty → (p '' Uᶜ).Finite
  isOpen_univ := by simp
  isOpen_inter := by
    rintro U V hu hv ⟨x, hx, hy⟩
    rw [compl_inter, image_union]
    exact (hu ⟨x, hx⟩).union (hv ⟨x, hy⟩)
  isOpen_sUnion := by
    rintro 𝒰 hu ⟨x, hx⟩
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    exact (hu U hU ⟨x, hx⟩).subset (image_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU)))

variable [TopologicalSpace X] {p : X → I}

/-- The topology of the space is given by finite row complements for the
partition labelled by p. -/
def Rows (p : X → I) : Prop := ∀ U : Set X, IsOpen U ↔ U.Nonempty → (p '' Uᶜ).Finite

omit [TopologicalSpace X] in
/-- The topology defined above is given by finite row complements. -/
theorem rows_topology (p : X → I) : @Rows X I (topology p) p :=
  fun _ ↦ Iff.rfl

namespace Rows

/-- A set contained in finitely many rows is closed. -/
theorem closed (h : Rows p) {F : Set X} (hf : (p '' F).Finite) : IsClosed F := by
  apply isOpen_compl_iff.mp
  exact (h Fᶜ).mpr fun _ ↦ by rwa [compl_compl]

/-- The proper closed sets are precisely those supported on finitely many rows. -/
theorem closed_iff (h : Rows p) (F : Set X) :
    IsClosed F ↔ F = univ ∨ (p '' F).Finite := by
  constructor
  · intro hf
    by_cases he : F = univ
    · exact Or.inl he
    have := (h Fᶜ).mp hf.isOpen_compl (by
      by_contra hn
      exact he (eq_univ_of_forall fun x ↦ by_contra fun hx ↦ hn ⟨x, hx⟩))
    exact Or.inr (by rwa [compl_compl] at this)
  · rintro (rfl | hf)
    exacts [isClosed_univ, h.closed hf]

/-- Every subspace is given by the same rule on the restricted labelling. -/
theorem subspace (h : Rows p) (S : Set X) : Rows (fun x : S ↦ p x.val) := by
  intro U
  constructor
  · rintro ho ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    refine ((h V).mp hv ⟨x.val, hx⟩).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact mem_image_of_mem p hx
  · intro hu
    rcases U.eq_empty_or_nonempty with rfl | hU
    · exact isOpen_empty
    have hc : IsClosed (Subtype.val '' Uᶜ : Set X) :=
      h.closed (by rw [image_image]; exact hu hU)
    have he := hc.isOpen_compl.preimage (continuous_subtypeVal (p := (· ∈ S)))
    rwa [preimage_compl, preimage_image_eq _ Subtype.val_injective, compl_compl] at he

/-- All singletons are closed. -/
theorem t1 (h : Rows p) : T1Space X :=
  ⟨fun x ↦ h.closed ((finite_singleton x).image p)⟩

/-- Finitely many occupied rows give the discrete topology. -/
theorem discrete (h : Rows p) (hf : (range p).Finite) : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    (h {x}).mpr fun _ ↦ hf.subset (image_subset_range _ _)

/-- Infinitely many occupied rows give a hyperconnected space. -/
theorem hyperconnected (h : Rows p) (hi : (range p).Infinite) : PreirreducibleSpace X := by
  refine ⟨fun U V hu hv hU hV ↦ ?_⟩
  have hf := ((h U).mp hu (hU.mono inter_subset_right)).union
    ((h V).mp hv (hV.mono inter_subset_right))
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_subset.mp (show ¬ range p ⊆ _ from fun hs ↦ hi (hf.subset hs))
  exact ⟨x, trivial, by_contra fun hn ↦ hx (Or.inl (mem_image_of_mem p hn)),
    by_contra fun hn ↦ hx (Or.inr (mem_image_of_mem p hn))⟩

/-- Closure does nothing on sets supported on finitely many rows and
fills the whole space on every other set. -/
theorem dense (h : Rows p) {S : Set X} (hs : (p '' S).Infinite) : Dense S := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_contra hd
  exact hs (((h U).mp hu hn).subset (image_mono fun x hx hy ↦ hd ⟨x, hy, hx⟩))

/-- A sequence visiting distinct rows converges to every point. -/
theorem tendsto (h : Rows p) {f : ℕ → X} (hf : Injective (p ∘ f)) (x : X) :
    Tendsto f atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  apply atTop_le_cofinite
  exact (((h U).mp hu ⟨x, hx⟩).preimage hf.injOn).subset
    fun i hi ↦ mem_image_of_mem p hi

end Rows

end TopologyByExample.FiniteRows
