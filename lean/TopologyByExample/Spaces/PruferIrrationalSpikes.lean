/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferHalfPlane
public import TopologyByExample.Theorems.CompactPartitionReal
public import TopologyByExample.Theorems.FunctionallyCountableGames
public import TopologyByExample.Theorems.MengerProductReal
public import TopologyByExample.Theorems.ProjectiveProperties

/-!
# The Prüfer half-plane with spikes at irrational coordinates

Attach a real line at one boundary point over each irrational coordinate.
An image in the ordinary plane has a closed section homeomorphic to the
irrationals, so this locally compact path connected space is not
projectively Menger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PruferIrrationalSpikes

open OpenProblems.Solutions.Sweep30E1
open PruferHalf

/-- One distinguished boundary point over each irrational coordinate. -/
def feet : Set PruferHalf := {p | ∃ a, Irrational a ∧ p = bdy a 0}

private theorem closed_feet : IsClosed feet := by
  apply isOpen_compl_iff.mp
  intro a
  have hs : chart a ⁻¹' feet ⊆ {(0, (⟨0, le_rfl⟩ : Ici (0 : ℝ)))} := by
    rintro p ⟨b, _, he⟩
    by_cases h : 0 < (p.2 : ℝ)
    · simp [chart, h] at he
    have hy : (p.2 : ℝ) = 0 := le_antisymm (not_lt.mp h) p.2.property
    have hx : p.1 = 0 := (PruferHalf.bdy.inj (by simpa only [chart, dite_eq_right h]
      using he : bdy a p.1 = bdy b 0)).2
    exact Prod.ext hx (Subtype.ext hy)
  rw [preimage_compl]
  exact ((finite_singleton _).subset hs).isClosed.isOpen_compl

/-- The base at height zero and all vertical lines above the specified feet. -/
def spikes : Set (PruferHalf × ℝ) := {p | p.2 = 0 ∨ p.1 ∈ feet}

/-- The subspace of the product with the real line. -/
abbrev Space := spikes

/-- A single attached line contains distinct points. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨a, ha⟩ := dense_irrational.nonempty
  have hf : bdy a 0 ∈ feet := ⟨a, ha, rfl⟩
  exact ⟨⟨(bdy a 0, 0), Or.inr hf⟩, ⟨(bdy a 0, 1), Or.inr hf⟩,
    fun h ↦ zero_ne_one (congrArg (fun p : Space ↦ p.val.2) h)⟩

/-- A closed subspace of the product is locally compact. -/
theorem locallyCompact : LocallyCompactSpace Space := by
  have := PruferHalf.t2Space
  have := PruferHalf.weaklyLocallyCompactSpace
  have hc : IsClosed spikes :=
    (isClosed_singleton.preimage continuous_snd).union (closed_feet.preimage continuous_fst)
  have := hc.weaklyLocallyCompactSpace
  infer_instance

private def base (p : PruferHalf) : Space := ⟨(p, 0), Or.inl rfl⟩

private theorem continuous_base : Continuous base :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem to_base (x : Space) : Joined x (base x.val.1) := by
  rcases x.property with hx | hx
  · have he : x = base x.val.1 := Subtype.ext (Prod.ext rfl hx)
    exact he.symm ▸ Joined.refl x
  let g (t : ℝ) : Space := ⟨(x.val.1, t), Or.inr hx⟩
  have hg : Continuous g := (continuous_const.prodMk continuous_id).subtype_mk _
  exact (PathConnectedSpace.joined x.val.2 (0 : ℝ)).map hg

/-- All the attached lines meet the path connected base. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have := PruferHalf.pathConnectedSpace
  constructor
  intro x y
  exact (to_base x).trans (((PathConnectedSpace.joined x.val.1 y.val.1).map
    continuous_base).trans (to_base y).symm)

/-- The horizontal coordinate, constant along each boundary line. -/
def horizontal : PruferHalf → ℝ
  | PruferHalf.upper x _ _ => x
  | bdy a _ => a

private theorem continuous_horizontal : Continuous horizontal := by
  rw [continuous_def]
  intro U hu a
  have he : horizontal ∘ chart a =
      fun p : ℝ × Ici (0 : ℝ) ↦ a + p.1 * (p.2 : ℝ) := by
    ext p
    by_cases h : 0 < (p.2 : ℝ)
    · simp [chart, horizontal, h]
    have hy : (p.2 : ℝ) = 0 := le_antisymm (not_lt.mp h) p.2.property
    simp [chart, horizontal, hy]
  rw [← preimage_comp, he]
  exact hu.preimage (by fun_prop)

/-- A map to the plane whose section at first coordinate one is irrational. -/
def plane (x : Space) : ℝ × ℝ := (x.val.2, x.val.2 * horizontal x.val.1)

private theorem continuous_plane : Continuous plane :=
  (continuous_snd.comp continuous_subtypeVal).prodMk
    ((continuous_snd.comp continuous_subtypeVal).mul
      (continuous_horizontal.comp (continuous_fst.comp continuous_subtypeVal)))

private theorem irrational_section {p : ℝ × ℝ} (hp : p ∈ range plane) (he : p.1 = 1) :
    Irrational p.2 := by
  obtain ⟨x, rfl⟩ := hp
  change x.val.2 = 1 at he
  have hf := x.property.resolve_left (he.trans_ne one_ne_zero)
  obtain ⟨a, ha, hm⟩ := hf
  change Irrational (x.val.2 * horizontal x.val.1)
  rw [he, one_mul, hm]
  exact ha

/-- Restricting the Menger property to that closed section would give
the Menger property of Baire space. -/
theorem not_projectivelyMenger : ¬ProjectivelyMenger Space := by
  intro h
  have hm : CoverGames.Wins .point .fin .sequence (range plane) :=
    Projectively.range_image h continuous_plane
  let S := {p : range plane | p.val.1 = 1}
  have hs : IsClosed S :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  let g (p : S) : {x : ℝ | Irrational x} :=
    ⟨p.val.val.2, irrational_section p.val.property p.property⟩
  have hg : Continuous g :=
    (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  have hsurj : Function.Surjective g := by
    intro a
    let x : Space := ⟨(bdy a.val 0, 1), Or.inr ⟨a.val, a.property, rfl⟩⟩
    refine ⟨⟨⟨plane x, mem_range_self x⟩, rfl⟩, Subtype.ext ?_⟩
    exact one_mul a.val
  obtain ⟨e⟩ := CompactPartitions.irrational_homeomorph
  have hb := (hm.closed_subspace hs).point_image
    (e.continuous.comp hg) (e.surjective.comp hsurj)
  exact (not_compactSpace_iff.mpr inferInstance) (CoverGames.compact_of_power hb)

end TopologyByExample.PruferIrrationalSpikes
