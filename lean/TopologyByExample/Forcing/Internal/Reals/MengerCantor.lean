/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerCylinders
public import TopologyByExample.Theorems.MengerProduct
import TopologyByExample.Theorems.MengerProductReal
import TopologyByExample.Theorems.UniversalSpaces
import TopologyByExample.Theorems.HahnMazurkiewicz
import TopologyByExample.Theorems.LeafBundle006

/-!
# Testing Menger productivity on subspaces of Cantor space

Embed a separable metrizable Menger space in the Hilbert cube, and pull back a
surjection of Cantor space onto the cube. The pullback is closed in the product of
the original space with Cantor space. Its projection onto the second factor is a
Menger subspace of Cantor space mapping continuously onto the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open Set TopologicalSpace Topology CoverGames

/-- A second countable metrizable Menger space is the continuous image of a Menger
subspace of Cantor space. -/
theorem exists_menger_cantor_surjection {X : Type} [TopologicalSpace X]
    [MetrizableSpace X] [SeparableSpace X] (h : Wins .point .fin .sequence X) :
    ∃ D : Set (ℕ → Bool), Wins .point .fin .sequence D ∧
      ∃ f : D → X, Continuous f ∧ Function.Surjective f := by
  let := metrizableSpaceMetric X
  obtain ⟨e, he⟩ := UniversalSpaces.exists_isEmbedding_hilbertCube (X := X)
  let := PiCountable.metricSpace (F := fun _ : ℕ ↦ unitInterval)
  obtain ⟨q, hq⟩ := Peano.exists_cantor_surjection (X := ℕ → unitInterval)
  let p := q ∘ cantorSetHomeomorphNatToBool.symm
  have hp : Continuous p := q.continuous.comp cantorSetHomeomorphNatToBool.symm.continuous
  have hps : Function.Surjective p := hq.comp cantorSetHomeomorphNatToBool.symm.surjective
  let R := {z : X × (ℕ → Bool) | e z.1 = p z.2}
  have hc : IsClosed R := isClosed_eq (he.continuous.comp continuous_fst) (hp.comp continuous_snd)
  have hR := (SatX3.wins_prod_compact h).closed_subspace hc
  let D := p ⁻¹' range e
  let π (z : R) : D := ⟨z.val.2, z.val.1, z.property⟩
  have hπ : Continuous π := (continuous_snd.comp continuous_subtypeVal).subtype_mk _
  have hs : Function.Surjective π := by
    rintro ⟨c, x, hx⟩
    exact ⟨⟨(x, c), hx⟩, rfl⟩
  let g (c : D) : range e := ⟨p c, c.property⟩
  have hg : Continuous g := (hp.comp continuous_subtypeVal).subtype_mk _
  have hgs : Function.Surjective g := by
    intro z
    obtain ⟨c, hc⟩ := hps z.val
    exact ⟨⟨c, show p c ∈ range e from hc.symm ▸ z.property⟩, Subtype.ext hc⟩
  exact ⟨D, SatX3.wins_of_surjective hπ hs hR, he.toHomeomorph.symm ∘ g,
    he.toHomeomorph.symm.continuous.comp hg, he.toHomeomorph.symm.surjective.comp hgs⟩

/-- In the universe the coded test gives productivity for all separable metrizable spaces. -/
theorem Mp.univ_iff_mengerProductive : Mp (Set.univ : Set ZFSet.{0}) ↔ MengerProductive := by
  rw [univ_iff_cantor]
  refine ⟨?_, fun hp _ _ ↦ hp.product⟩
  intro h X Y _ _ _ _ _ _ hx hy
  obtain ⟨A, ha, f, hf, hfs⟩ := exists_menger_cantor_surjection hx
  obtain ⟨B, hb, g, hg, hgs⟩ := exists_menger_cantor_surjection hy
  exact SatX3.wins_of_surjective (hf.prodMap hg) (hfs.prodMap hgs) (h A B ha hb)

end TopologyByExample.Forcing.Internal
