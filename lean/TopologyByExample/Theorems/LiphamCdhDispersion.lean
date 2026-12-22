/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousDispersion
import TopologyByExample.Theorems.CdhPairsStabilizers

/-!
# Countable dispersion in countable dense homogeneous spaces

In a connected separable CDH space with no countable dispersion set, every point
outside a countable set lies in a nondegenerate connected set missing that set.
This supplies the survival hypothesis of the biconnected dispersion argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableDenseHomogeneousSpace

universe u

variable {X : Type u} [TopologicalSpace X] [T1Space X] [SeparableSpace X]
  [CountableDenseHomogeneousSpace X]

/-- If there is no countable dispersion set, nontrivial connected subsets persist
through each remaining point after any countable deletion. -/
theorem survives_at [PreconnectedSpace X] (h : ¬HasCountableDispersionSet X)
    {D : Set X} (hd : D.Countable) {x : X} (hx : x ∉ D) :
    ∃ C : Set X, C ⊆ Dᶜ ∧ IsPreconnected C ∧ C.Nontrivial ∧ x ∈ C := by
  classical
  obtain ⟨E, hc, he⟩ := exists_countable_dense X
  have hn : ¬IsTotallyDisconnected Eᶜ := fun ht ↦ h ⟨E, hc, ht⟩
  rw [IsTotallyDisconnected] at hn
  push Not at hn
  obtain ⟨B, hb, hbc, hbn⟩ := hn
  obtain ⟨y, hy⟩ := hbn.nonempty
  obtain ⟨z, -, hzy⟩ := hbn.exists_ne y
  have : Nontrivial X := ⟨⟨z, y, hzy⟩⟩
  have : ConnectedSpace X := { ‹PreconnectedSpace X› with toNonempty := ⟨x⟩ }
  obtain ⟨f, -, hxy⟩ := CdhStabilizer.exists_homeomorph_fixing_of_mem_preconnected ∅
    isPreconnected_univ (by rw [Finset.coe_empty, compl_empty]) (mem_univ x) (mem_univ y)
  have hyf : f '' D ⊆ (↑({y} : Finset X) : Set X)ᶜ := by
    rw [Finset.coe_singleton]
    rintro _ ⟨z, hz, rfl⟩ heq
    exact hx (f.injective ((show f z = y from heq).trans hxy.symm) ▸ hz)
  obtain ⟨g, hg, hge⟩ := CdhStabilizer.exists_homeomorph_fixing_finset_subset {y}
    (hd.image f) hyf hc he
  let e := f.trans g
  have hex : e x = y := by
    change g (f x) = y
    rw [hxy, hg y (Finset.mem_singleton_self y)]
  refine ⟨e.symm '' B, ?_, hbc.image _ e.symm.continuous.continuousOn,
    hbn.image e.symm.injective, y, hy, e.symm_apply_eq.mpr hex.symm⟩
  rintro _ ⟨w, hw, rfl⟩ hwd
  have hm : e (e.symm w) ∈ E := hge (mem_image_of_mem g (mem_image_of_mem f hwd))
  exact hb hw (by rwa [e.apply_symm_apply] at hm)

/-- Under CH every separable biconnected CDH T₁ space has a countable dispersion set. -/
theorem countable_dispersion_ch [BiconnectedSpace X] (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet X := by
  apply HomogeneousDispersion.dispersion_of_survival hCH
  intro h D U hd ho hu
  obtain ⟨x, hx⟩ := hu
  obtain ⟨C, hs, hc, hn, hxC⟩ := survives_at h (hd.mono sdiff_subset)
    (show x ∉ D \ {x} from fun h ↦ h.2 rfl)
  obtain ⟨y, hy, hyx⟩ := hn.exists_ne x
  obtain ⟨z, hz, hzu, hzx⟩ := hc U {x}ᶜ ho isClosed_singleton.isOpen_compl
    (fun a _ ↦ or_iff_not_imp_right.mpr fun ha ↦
      (show a = x from not_not.mp ha).symm ▸ hx)
    ⟨x, hxC, hx⟩ ⟨y, hy, hyx⟩
  obtain ⟨B, hb, hbc, hbn, hzB⟩ := survives_at h hd (show z ∉ D from fun hd ↦ hs hz ⟨hd, hzx⟩)
  exact ⟨B, hb, hbc, hbn, z, hzB, hzu⟩

end TopologyByExample.CountableDenseHomogeneousSpace
