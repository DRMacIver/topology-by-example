/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Roots
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.BaireIsolated
import TopologyByExample.Theorems.ChoquetCharacterization
import TopologyByExample.Theorems.LocallyCountableClopens
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The initial patches in locally countable spaces

A locally compact Hausdorff space with countable neighbourhoods is scattered by
singletons, since each nonempty closed subspace is Baire. The corresponding
rank lets us choose compact open neighbourhoods with a unique highest point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Roots

variable {X : Type} [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    [LocallyCountableSpace X]

private theorem scattered : ScatteredBy (Set.Subsingleton (α := X)) := by
  intro A hc hn
  have : Nonempty A := hn.to_subtype
  have : LocallyCompactSpace A := hc.locallyCompactSpace
  have : TDSpace A := ⟨fun x ↦ (isClosed_singleton (x := x)).isLocallyClosed⟩
  have : LocallyCountableSpace A := LocallyCountableSpace.of_embedding IsEmbedding.subtypeVal
  obtain ⟨x, hx⟩ := TDSpace.dense_isolated_of_baire_locallyCountable.nonempty (X := A)
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hx
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rw [he]; exact rfl
  refine ⟨U, hu, ⟨x.val, hxU, x.property⟩, {x.val}, subsingleton_singleton, ?_⟩
  rintro y ⟨hy, hyA⟩
  let z : A := ⟨y, hyA⟩
  have hz : z ∈ ({x} : Set A) := he ▸ (show z ∈ Subtype.val ⁻¹' U from hy)
  exact congrArg Subtype.val (mem_singleton_iff.mp hz)

theorem available : Nonempty (Roots X) := by
  have : ZeroDimensionalSpace X := zeroDimensional_of_regular_locallyCountable
  obtain ⟨r, hr⟩ := scatteredBy_iff_rank.mp (scattered (X := X))
  have aux : ∀ x, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ IsCompact U ∧ U.Countable ∧
      ∀ y ∈ U, y ≠ x → r y < r x := by
    intro x
    obtain ⟨W, hw, S, hs, hm⟩ := hr x
    obtain ⟨V, hv, hvc⟩ := LocallyCountableSpace.out x
    obtain ⟨K, hk, hsub, hkc⟩ := LocallyCompactSpace.local_compact_nhds x _ (inter_mem hw hv)
    obtain ⟨U, hu, hx, hus⟩ := exists_isClopen_mem_of_isOpen isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hk)
    have hU := hus.trans interior_subset
    refine ⟨U, hx, hu.isOpen, hkc.of_isClosed_subset hu.isClosed hU,
      hvc.mono (hU.trans (hsub.trans inter_subset_right)), fun y hy he ↦ ?_⟩
    exact lt_of_not_ge (fun hh ↦ he (hs (hm y (hsub (hU hy)).1 hh)
      (hm x (mem_of_mem_nhds hw) le_rfl)))
  choose U hm ho hk hc hl using aux
  exact ⟨⟨fun y x ↦ r y < r x, InvImage.wf r Ordinal.lt_wf, U, hm, ho, hk, hc, hl⟩⟩

end Roots

end TopologyByExample.HalfLineBridges
