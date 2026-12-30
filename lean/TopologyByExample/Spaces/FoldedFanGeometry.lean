/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan
public import TopologyByExample.Spaces.FoldedFanContraction
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DendroidFixedPoint
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Fixed points and the size of dispersion sets in the folded fan

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open TopologyByExample.FoldedFan

/-- Every subcontinuum of the folded fan has the fixed point property. -/
theorem folded_subproperty {K : Set Space} (hk : IsCompact K) (hc : IsConnected K) :
    FixedPointProperty K :=
  dendroid_subproperty dendroid hk hc

/-- A countable set misses a whole nondegenerate compact connected
subset on some spoke of the folded fan. -/
theorem folded_missed {D : Set Space} (hd : D.Countable) :
    ∃ A : Set Space, A ⊆ Dᶜ ∧ IsCompact A ∧ IsConnected A ∧ A.Nontrivial := by
  let : Countable D := hd
  let : Uncountable Address := Cardinal.aleph0_lt_mk_iff.mp (by
    simpa [Address] using Cardinal.aleph0_lt_continuum)
  choose c s he using fun x : D ↦ exists_rep x.val
  have hn : ¬Surjective c := fun hs ↦ not_countable (α := Address) hs.countable
  rw [Surjective] at hn
  push Not at hn
  obtain ⟨a, ha⟩ := hn
  let J := Icc (1 / 4 : ℝ) (1 / 2)
  let : ConnectedSpace J := isConnected_iff_connectedSpace.mp (isConnected_Icc (by norm_num))
  let p (t : J) : Height := ⟨t.val, by
    have h := t.property
    simp only [J, mem_Icc] at h
    exact ⟨by linarith, by linarith⟩⟩
  let l : J := ⟨1 / 4, by norm_num [J]⟩
  let r : J := ⟨1 / 2, by norm_num [J]⟩
  have hf : Continuous (fun t ↦ point a (p t)) :=
    (continuous_point a).comp (continuous_subtypeVal.subtype_mk _)
  refine ⟨_, ?_, isCompact_range hf, isConnected_range hf,
    _, mem_range_self l, _, mem_range_self r, ?_⟩
  · rintro _ ⟨t, rfl⟩ ht'
    have hp : 0 < (p t).val := lt_of_lt_of_le (by norm_num) t.property.1
    exact ha ⟨_, ht'⟩ (address_eq (he ⟨_, ht'⟩).symm (point_ne_apex a hp)).symm
  intro h
  rcases equal_height h with h | h
  · norm_num [p, l, r] at h
  have ht := h.1
  rcases level_cases a with e | e <;> norm_num [p, l, r, e] at ht

/-- No countable set disperses the folded fan. -/
theorem folded_no_dispersion : ¬HasCountableDispersionSet Space := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨A, ha, -, hc, hn⟩ := folded_missed hd
  exact hn.not_subsingleton (ht A ha hc.isPreconnected)

/-- Every connected neighbourhood of any point contains the vertex. -/
theorem folded_neighbourhood {x : Space} {U : Set Space} (hu : U ∈ 𝓝 x)
    (hc : IsPreconnected U) : apex ∈ U := by
  by_contra hn
  obtain ⟨c, t, rfl⟩ := exists_rep x
  have hs := one_spoke hc hn (mem_of_mem_nhds hu)
  have hm (b : Bool) : level c = mark b := by
    have h : Tendsto (fun n ↦ point (near c b n) t) atTop (𝓝 (point c t)) :=
      (continuous_quot.tendsto (c, t)).comp ((near_tendsto c b).prodMk_nhds tendsto_const_nhds)
    obtain ⟨n, hn'⟩ := (h.eventually hu).exists
    obtain ⟨s, he⟩ := hs hn'
    have he' := address_eq he.symm (fun he'' ↦ hn (he'' ▸ hn'))
    exact he' ▸ level_near c b n
  exact (by norm_num [mark] : mark false ≠ mark true) ((hm false).symm.trans (hm true))

/-- The folded fan is not locally connected. -/
theorem folded_not_locallyConnected : ¬LocallyConnectedSpace Space := by
  intro h
  let x := point (fun _ ↦ false) (height false)
  have hx : x ≠ apex := point_ne_apex _ (by norm_num [height, mark])
  obtain ⟨U, ⟨ho, hu, hc⟩, hs⟩ := (h.open_connected_basis x).mem_iff.mp
    (isClosed_singleton.isOpen_compl.mem_nhds hx)
  exact hs (folded_neighbourhood (ho.mem_nhds hu) hc.isPreconnected) rfl

end TopologyByExample.PlanarLipschitz
