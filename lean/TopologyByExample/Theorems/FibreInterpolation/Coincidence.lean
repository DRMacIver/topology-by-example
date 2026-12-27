/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Matching

/-!
# Coincidences for maps to chainable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X : Type*} [MetricSpace X] {F : Set X}

/-- A surjection from a continuum to a chainable metric compactum has a coincidence
with every continuous map to the same space. -/
theorem coincidence_of_fine {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] (hf : FineChains X) {u v : Y → X} (hu : Continuous u)
    (hv : Continuous v) (hs : Function.Surjective u) : ∃ x, u x = v x := by
  by_contra! h
  obtain ⟨a, -, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty (hu.dist hv).continuousOn
  obtain ⟨C, hm⟩ := taut_chains hf _ (dist_pos.mpr (h a))
  have sep (x : Y) (i j : Fin C.length) (hi : u x ∈ C.link i) (hj : v x ∈ C.link j) :
      i.val ≠ j.val := by
    intro he
    obtain rfl := Fin.ext he
    exact (hm _ _ hi _ hj).not_ge (ha (mem_univ x))
  let U (f g : Y → X) :=
    ⋃ i : Fin C.length, ⋃ j : Fin C.length, ⋃ (_ : i.val < j.val), (f ⁻¹' C.link i ∩ g ⁻¹' C.link j)
  have ho {f g : Y → X} (hf : Continuous f) (hg : Continuous g) : IsOpen (U f g) :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
      ((C.isOpen_link i).preimage hf).inter ((C.isOpen_link j).preimage hg)
  have hcov : univ ⊆ U u v ∪ U v u := by
    intro x _
    obtain ⟨i, hi⟩ := C.exists_mem (u x)
    obtain ⟨j, hj⟩ := C.exists_mem (v x)
    rcases lt_or_gt_of_ne (sep x i j hi hj) with he | he
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, j, mem_iUnion.mpr ⟨he, hi, hj⟩⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨j, i, mem_iUnion.mpr ⟨he, hj, hi⟩⟩)
  have hit (i : Fin C.length) : ∃ x, u x ∈ C.link i := by
    obtain ⟨z, hz, -⟩ := (C.inter_nonempty i i).mpr (by omega)
    obtain ⟨x, rfl⟩ := hs z
    exact ⟨x, hz⟩
  have h₀ : (univ ∩ U u v).Nonempty := by
    obtain ⟨x, hx⟩ := hit ⟨0, C.length_pos⟩
    obtain ⟨j, hj⟩ := C.exists_mem (v x)
    have e := sep _ _ _ hx hj
    refine ⟨x, trivial, mem_iUnion₂.mpr ⟨_, j, mem_iUnion.mpr ⟨?_, hx, hj⟩⟩⟩
    dsimp only at e ⊢
    omega
  have h₁ : (univ ∩ U v u).Nonempty := by
    have := C.length_pos
    obtain ⟨x, hx⟩ := hit ⟨C.length - 1, by omega⟩
    obtain ⟨j, hj⟩ := C.exists_mem (v x)
    have e := sep _ _ _ hx hj
    refine ⟨x, trivial, mem_iUnion₂.mpr ⟨j, _, mem_iUnion.mpr ⟨?_, hj, hx⟩⟩⟩
    dsimp only at e ⊢
    omega
  obtain ⟨x, -, h₁, h₂⟩ := isPreconnected_univ _ _ (ho hu hv) (ho hv hu) hcov h₀ h₁
  obtain ⟨i, j, hij⟩ := mem_iUnion₂.mp h₁
  obtain ⟨k, l, hkl⟩ := mem_iUnion₂.mp h₂
  obtain ⟨hij, hi, hj⟩ := mem_iUnion.mp hij
  obtain ⟨hkl, hk, hl⟩ := mem_iUnion.mp hkl
  have hil := (C.inter_nonempty i l).mp ⟨u x, hi, hl⟩
  have hjk := (C.inter_nonempty j k).mp ⟨v x, hj, hk⟩
  exact sep x i k hi hk (by omega)

theorem Fibre.coincidence {G : Set X} (hf : Fibre F) (hg : Fibre G) (u v : F ≃ₜ G) :
    ∃ x, u x = v x := by
  let := isCompact_iff_compactSpace.mp hf.compact
  let := isConnected_iff_connectedSpace.mp hf.connected
  exact coincidence_of_fine hg.fine u.continuous v.continuous u.surjective

end TopologyByExample.FibreInterpolation
