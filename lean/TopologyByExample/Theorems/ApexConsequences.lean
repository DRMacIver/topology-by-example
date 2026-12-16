/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Separation.AlexandrovDiscrete
public import TopologyByExample.Theorems.CountableClosed

/-!
# Obstructions in one-point extensions

The open copy of the original space retains its disjoint open sets and its
lack of isolated points. If the added point cannot be separated by open sets
from any other point, then every neighbourhood of it meets every nonempty
open set. Consequently a locally finite open cover has only finitely many
nonempty members.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Apex

variable {X Y : Type*} [TopologicalSpace Y]

section Core

variable [TopologicalSpace X] (f : X → Y) (hf : IsOpenEmbedding f)
include hf

/-- The open copy contains two disjoint nonempty open sets. -/
theorem notPreirreducible [Nontrivial X] [T2Space X] : ¬PreirreducibleSpace Y := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, he⟩ := nonempty_preirreducible_inter
    (hf.isOpenMap _ hu) (hf.isOpenMap _ hv) ⟨_, x, hx, rfl⟩ ⟨_, y, hy, rfl⟩
  exact disjoint_left.mp hd ha (hf.injective he ▸ hb)

/-- Noetherianity would make the open copy compact. -/
theorem notNoetherian [Uncountable X] (hc : ∀ S : Set X, S.Countable → IsClosed S) :
    ¬NoetherianSpace Y := by
  intro h
  apply CountableClosed.notCompact hc
  apply isCompact_univ_iff.mp
  exact hf.toIsEmbedding.isCompact_iff.mpr (NoetherianSpace.isCompact _)

variable [Nonempty X] (hd : ∀ x : X, ¬IsOpen ({x} : Set X))
include hd

/-- The open copy is a nonempty preperfect set. -/
theorem notScattered : ¬ScatteredSpace Y := by
  intro h
  apply (range_nonempty f).ne_empty
  apply h.eq_empty_of_preperfect
  rw [preperfect_iff_nhds]
  rintro _ ⟨x, rfl⟩ U hu
  by_contra hn
  apply hd x
  apply isOpen_iff_mem_nhds.mpr
  rintro _ rfl
  apply mem_of_superset (mem_map.mp (hf.continuous.continuousAt hu))
  intro y hy
  exact by_contra fun he ↦ hn ⟨f y, ⟨hy, mem_range_self y⟩, hf.injective.ne he⟩

variable [TotallyDisconnectedSpace X]

/-- A connected open neighbourhood inside the original space would isolate its centre. -/
theorem notLocallyConnected : ¬LocallyConnectedSpace Y := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, hs, ho, hx, hv⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (f x) _ (hf.isOpen_range.mem_nhds (mem_range_self x))
  have hpre : IsPreconnected (f ⁻¹' V) := by
    rw [← hf.toIsEmbedding.isInducing.isPreconnected_image, image_preimage_eq_of_subset hs]
    exact hv.isPreconnected
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre
  apply hd x
  rw [← hsub.eq_singleton_of_mem (show x ∈ f ⁻¹' V from hx)]
  exact ho.preimage hf.continuous

/-- Local path connectedness implies local connectedness. -/
theorem notLocPathConnected : ¬LocallyPathConnectedSpace Y :=
  fun _ ↦ notLocallyConnected f hf hd inferInstance

end Core

section AddedPoint

variable (p : Y) (f : X → Y) (hr : range f = {p}ᶜ)
  (hm : ∀ x, ¬Disjoint (𝓝 p) (𝓝 (f x)))
include hr hm

private theorem notHausdorff [Nonempty X] : ¬T2Space Y := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hx : f x ∈ ({p} : Set Y)ᶜ := hr ▸ mem_range_self x
  exact hm x (disjoint_nhds_nhds.mpr (Ne.symm hx))

/-- Normality and the T₁ axiom would imply the Hausdorff axiom. -/
theorem notNormal [Nonempty X] [T1Space Y] : ¬NormalSpace Y :=
  fun _ ↦ notHausdorff p f hr hm inferInstance

/-- An Alexandrov T₁ space would be discrete. -/
theorem notAlexandrov [Nonempty X] [T1Space Y] : ¬AlexandrovDiscrete Y :=
  fun _ ↦ notHausdorff p f hr hm inferInstance

/-- A locally finite open refinement would give a finite subcover. -/
theorem notParacompact (hn : ¬CompactSpace Y) : ¬ParacompactSpace Y := by
  classical
  intro h
  apply hn
  apply isCompact_univ_iff.mp
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨V, hv, he, hlf, hs⟩ := precise_refinement U ho (univ_subset_iff.mp hcov)
  obtain ⟨W, hw, hfin⟩ := hlf p
  refine ⟨hfin.toFinset, fun y _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he y
  refine mem_iUnion₂.mpr ⟨i, hfin.mem_toFinset.mpr ?_, hs i hi⟩
  change (V i ∩ W).Nonempty
  by_cases hy : y = p
  · exact ⟨y, hi, hy.symm ▸ mem_of_mem_nhds hw⟩
  obtain ⟨x, rfl⟩ : y ∈ range f := by rw [hr]; exact hy
  exact Set.not_disjoint_iff_nonempty_inter.mp fun hd ↦
    hm x (Filter.disjoint_of_disjoint_of_mem hd.symm hw ((hv i).mem_nhds hi))

/-- The full space already witnesses failure of hereditary paracompactness. -/
theorem notHereditarilyParacompact (hn : ¬CompactSpace Y) :
    ¬HereditarilyParacompactSpace Y :=
  fun h ↦ notParacompact p f hr hm hn ((Homeomorph.Set.univ Y).paracompactSpace_iff.mp
    (h.out univ))

end AddedPoint

end TopologyByExample.Apex
