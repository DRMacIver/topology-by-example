/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Uniform choices at the points of a submodel

A bounded relation gives a choice function on its domain. At arguments
belonging to the submodel, read the choices and their graph there. No
assumption about how the arguments have been indexed is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ X A : ZFSet.{u}}

/-- Select values with graph in N at any indexed family of arguments in N. -/
theorem select_in_model {ι : Type*} (hm : Model V θ N) (hA : A ∈ N) (hX : X ∈ N)
    (a : ι → ZFSet.{u}) (ha : ∀ i, a i ∈ A ∧ a i ∈ N)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : ∀ i j, BDef N fun ρ ↦ R (ρ i) (ρ j))
    (h : ∀ i, ∃ x ∈ X, R (a i) x) :
    ∃ F ∈ N, ∃ f : ι → ZFSet.{u}, (∀ i, f i ∈ X ∧ f i ∈ N ∧ R (a i) (f i)) ∧
      ∀ i, ∀ x ∈ X, ZFSet.pair (a i) x ∈ F ↔ x = f i := by
  have hne : ∃ z, z ∈ N := ⟨_, hA⟩
  let B := ZFSet.sep (fun z ↦ ∃ i ∈ A, ∃ x ∈ X, z = ZFSet.pair i x ∧ R i x) (ZFSet.prod A X)
  have hb : B ∈ N := sep_mem_model hm (hm.prod_mem hA hX) (by bdef hne [hR _ _])
  obtain ⟨F, hF, hs, hc, hu⟩ := exists_uniformization hm hA hX hb
  have h' (i) : ∃ x ∈ X, x ∈ N ∧ ZFSet.pair (a i) x ∈ F := by
    obtain ⟨x, hx, hr⟩ := h i
    obtain ⟨x, hx, hf⟩ := hc _ (ha i).1 _ hx (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ha i).1, hx⟩, _, (ha i).1, _, hx, rfl, hr⟩)
    obtain ⟨x, hn, hx⟩ := hm.pick (hm.section_mem hX hF (ha i).2) ⟨x,
      ZFSet.mem_sep.mpr ⟨hx, hf⟩⟩
    exact ⟨x, (ZFSet.mem_sep.mp hx).1, hn, (ZFSet.mem_sep.mp hx).2⟩
  choose f hf hn hg using h'
  refine ⟨F, hF, f, fun i ↦ ⟨hf i, hn i, ?_⟩, fun i x hx ↦ ⟨fun hh ↦
    hu _ (ha i).1 _ hx _ (hf i) hh (hg i), fun he ↦ he.symm ▸ hg i⟩⟩
  obtain ⟨-, b, -, x, -, e, h⟩ := ZFSet.mem_sep.mp (hs _ (hg i))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact h

end TopologyByExample.Forcing.PartitionTight
