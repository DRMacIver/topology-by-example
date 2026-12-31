/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.PseudoProperties

/-!
# Local developments on submetacompact spaces

Refine the open chart cover so that each point meets only finitely many
charts at some stage. Give each chart a decreasing development. A common
level works at the given point for the finitely many charts containing it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X : Type*} [TopologicalSpace X]

/-- Convert a local hereditary property into open covers attaining finite
multiplicity at every point at some stage. -/
theorem refinement [h : SubmetacompactSpace X] (P : Set X → Prop)
    (sub : ∀ {U V}, V ⊆ U → P U → P V) (loc : ∀ x, ∃ U ∈ 𝓝 x, P U) :
    ∃ V : ℕ → Set (Set X), (∀ n v, v ∈ V n → IsOpen v ∧ P v) ∧
      (∀ n, ⋃₀ V n = univ) ∧ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite := by
  choose U hu hp using loc
  let A := range (fun x ↦ interior (U x))
  have ho : ∀ u ∈ A, IsOpen u := by rintro _ ⟨x, rfl⟩; exact isOpen_interior
  have hc : ⋃₀ A = univ := univ_subset_iff.mp fun x _ ↦
    mem_sUnion.mpr ⟨_, mem_range_self x, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover A ho hc
  refine ⟨V, fun n v h ↦ ⟨(hv n).isOpen v h, ?_⟩, fun n ↦ (hv n).cover, hf⟩
  obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv n).refines v h
  exact sub (hs.trans interior_subset) (hp x)

/-- Open chart covers with finite order at each point suffice to combine
the local developments. -/
theorem develop [SubmetacompactSpace X] (loc : ∀ x : X, ∃ U ∈ 𝓝 x, Develop.Developable U) :
    Develop.Developable X := by
  classical
  obtain ⟨V, hv, hc, hf⟩ := refinement (fun U : Set X ↦ Develop.Developable U)
    (fun h _ ↦ Develop.embedding (IsEmbedding.inclusion h)) loc
  choose D hd hb using fun n v h ↦ (hv n v h).2.out
  let B (n : ℕ) (v : Set X) (h : v ∈ V n) (k : ℕ) (y : v) :=
    Subtype.val '' (⋂ m ≤ k, D n v h m y)
  have ho (n v h k y) : IsOpen (B n v h k y) ∧ y.val ∈ B n v h k y :=
    ⟨(hv n v h).1.isOpenMap_subtypeVal _ ((finite_Iic k).isOpen_biInter
      fun m _ ↦ (hd n v h m y).1),
      mem_image_of_mem _ (mem_iInter₂.mpr fun m _ ↦ (hd n v h m y).2)⟩
  choose s hs hm using fun n (x : X) ↦ Refinements.member (hc n) x
  let W (n k : ℕ) (x : X) := B n (s n x) (hs n x) k ⟨x, hm n x⟩
  refine ⟨fun i ↦ W i.unpair.1 i.unpair.2, fun i x ↦ ho _ _ _ _ _, ?_⟩
  intro x U hu
  obtain ⟨n, hn⟩ := hf x
  have hh : ∀ᶠ k in atTop, ∀ v ∈ {v ∈ V n | x ∈ v}, ∀ h : v ∈ V n,
      ∀ y : v, x ∈ B n v h k y → B n v h k y ⊆ U := by
    refine (eventually_all_finite hn).mpr fun v hv ↦ ?_
    let a : v := ⟨x, hv.2⟩
    have ha : Subtype.val ⁻¹' U ∈ 𝓝 a := continuous_subtypeVal.continuousAt.preimage_mem_nhds hu
    obtain ⟨m, hm⟩ := hb n v hv.1 a _ ha
    filter_upwards [eventually_ge_atTop m] with k hk
    rintro h y ⟨z, hz, he⟩
    have he' : z = a := Subtype.ext he
    subst z
    exact image_subset_iff.mpr ((iInter₂_subset m hk).trans
      (hm y (mem_iInter₂.mp hz m hk)))
  obtain ⟨k, hk⟩ := hh.exists
  refine ⟨Nat.pair n k, ?_⟩
  simp only [Nat.unpair_pair]
  intro y hy
  have hx : x ∈ s n y := by
    obtain ⟨z, -, hz⟩ := hy
    exact hz ▸ z.property
  exact hk _ ⟨hs n y, hx⟩ _ _ hy

/-- Local pseudometrizability is enough, with no separation assumptions. -/
theorem pseudo [SubmetacompactSpace X] [LocallyPseudoMetrizableSpace X] :
    Develop.Developable X := by
  apply develop
  intro x
  obtain ⟨U, hu, _⟩ := LocallyPseudoMetrizableSpace.out x
  exact ⟨U, hu, Develop.pseudometric⟩

end TopologyByExample.HalfLineBridges
