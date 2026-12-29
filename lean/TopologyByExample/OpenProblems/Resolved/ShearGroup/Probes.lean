/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ShearGroup.Rectangles

/-!
# Continuous multiplication detected by compact probes

A countable family of continuous maps from a compact Hausdorff space
determines the topology on a Hausdorff target. To test joint continuity
it suffices to test each product of two maps in this family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ShearGroup

open TopologicalSpace

variable {X P I : Type} [TopologicalSpace P] [CompactSpace P] [Countable I]
  [Nonempty I] [TopologicalSpace X] [T2Space X] {f : I → P → X}

/-- A countable covering family of compact probes detecting openness. -/
structure Probes (f : I → P → X) : Prop where
  cover : ∀ x, ∃ i, x ∈ range (f i)
  opens : ∀ U : Set X, IsOpen U ↔ ∀ i, IsOpen (f i ⁻¹' U)

omit [CompactSpace P] [Countable I] [Nonempty I] [T2Space X] in
theorem Probes.continuous (h : Probes f) (i : I) : Continuous (f i) :=
  continuous_def.mpr fun U hu ↦ (h.opens U).mp hu i

omit [CompactSpace P] [Countable I] [Nonempty I] [T2Space X] in
theorem Probes.test (h : Probes f) {Y : Type} [TopologicalSpace Y] {g : X → Y}
    (hg : ∀ i, Continuous (fun p ↦ g (f i p))) : Continuous g :=
  continuous_def.mpr fun _ hu ↦ (h.opens _).mpr fun i ↦ hu.preimage (hg i)

omit [T2Space X] in
theorem Probes.sigma (h : Probes f) : SigmaCompactSpace X := by
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ range (f (e n)), fun n ↦ isCompact_range (h.continuous _), ?_⟩
  apply eq_univ_of_forall
  intro x
  obtain ⟨i, hi⟩ := h.cover x
  obtain ⟨n, rfl⟩ := he i
  exact mem_iUnion.mpr ⟨n, hi⟩

theorem Probes.square (h : Probes f) {Y : Type} [TopologicalSpace Y] {g : X × X → Y}
    (hg : ∀ i j, Continuous (fun z : P × P ↦ g (f i z.1, f j z.2))) : Continuous g := by
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let K (n : ℕ) := ⋃ i : Iic n, range (f (e i.val))
  have hm : Monotone K := by
    intro a b hab x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨⟨i.val, le_trans i.property hab⟩, hi⟩
  have hc (n) : IsCompact (K n) := isCompact_iUnion fun i ↦ isCompact_range (h.continuous _)
  have ha (x : X) : ∃ n, x ∈ K n := by
    obtain ⟨i, hi⟩ := h.cover x
    obtain ⟨n, rfl⟩ := he i
    exact ⟨n, mem_iUnion.mpr ⟨⟨n, mem_Iic.mpr le_rfl⟩, hi⟩⟩
  rw [continuous_def]
  intro U hu
  apply open_square hm hc ha
  · intro V hv
    apply (h.opens V).mpr
    intro i
    obtain ⟨n, rfl⟩ := he i
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    obtain ⟨W, hw, hx, hs⟩ := hv _ hp n
    exact ⟨_, fun q hq ↦ hs ⟨hq, mem_iUnion.mpr ⟨⟨n, mem_Iic.mpr le_rfl⟩, mem_range_self q⟩⟩,
      hw.preimage (h.continuous _), hx⟩
  intro n
  let R (a b : Iic n) := range (f (e a)) ×ˢ range (f (e b)) \ g ⁻¹' U
  have hR (a b : Iic n) : IsCompact (R a b) := by
    let φ : P × P → X × X := fun z ↦ (f (e a) z.1, f (e b) z.2)
    have ht : Continuous φ :=
      ((h.continuous _).comp continuous_fst).prodMk ((h.continuous _).comp continuous_snd)
    have he' : R a b = φ '' ((fun z ↦ g (φ z)) ⁻¹' Uᶜ) := by
      ext ⟨x,y⟩
      constructor
      · rintro ⟨⟨⟨p, rfl⟩, ⟨q, rfl⟩⟩, hn⟩
        exact ⟨(p,q), hn, rfl⟩
      rintro ⟨z, hz, hz'⟩
      rw [← hz']
      exact ⟨⟨mem_range_self _, mem_range_self _⟩, hz⟩
    rw [he']
    exact (hu.isClosed_compl.preimage (hg _ _)).isCompact.image ht
  have he' : K n ×ˢ K n \ g ⁻¹' U = ⋃ a, ⋃ b, R a b := by
    ext ⟨x,y⟩
    simp only [K, R, Set.mem_sdiff, Set.mem_prod, mem_iUnion]
    grind
  rw [he']
  exact isCompact_iUnion fun a ↦ isCompact_iUnion (hR a)

end TopologyByExample.OpenProblems.Resolved.ShearGroup
