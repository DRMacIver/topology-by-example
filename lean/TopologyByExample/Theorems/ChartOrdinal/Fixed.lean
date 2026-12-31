/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Cuts

/-!
# Stationary fixed points of continuous injections

If proper initial segments of an enumeration by the first
uncountable ordinal are closed, every continuous self-injection
preserves them in both directions on a club. At an accumulation
point of its predecessors this forces a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

variable {X : Type*} [TopologicalSpace X] (a : Index ≃ X)
  (hc : ∀ c, IsClosed (a '' Iic c))

include hc

/-- At any cut from a suitable club, a continuous self-injection
fixes the point if it is a limit point of its predecessors. -/
theorem fixed_club {f : X → X} (hf : Continuous f) (hi : Injective f) :
    ∃ C : Set Index, IsClub C ∧ ∀ c ∈ C, a c ∈ closure (a '' Iio c) → f (a c) = a c := by
  let g : Index → Index := a.symm ∘ f ∘ a
  have hg : Injective g := a.symm.injective.comp (hi.comp a.injective)
  obtain ⟨C,hC,hC'⟩ := closure_club g
  obtain ⟨D,hD,hD'⟩ := closure_club (invFun g)
  have he (x : Index) : a (g x) = f (a x) := a.apply_symm_apply _
  refine ⟨_, hC.inter omegaOne_cof_ne_aleph0 hD, fun c h hp ↦ ?_⟩
  have hup : g c ≤ c := by
    have hm : MapsTo f (a '' Iio c) (a '' Iic c) := by
      rintro _ ⟨x,hx,rfl⟩
      exact ⟨g x,(hC' c h.1 x hx).le,he x⟩
    obtain ⟨x,hx,hx'⟩ := closure_minimal (image_subset_iff.mpr hm) (hc c)
      (image_closure_subset_closure_image hf ⟨_,hp,rfl⟩)
    exact (a.injective ((he c).trans hx'.symm)).trans_le hx
  have hlo : c ≤ g c := by
    by_contra! hn
    exact (hD' c h.2 (g c) hn).ne (leftInverse_invFun hg c)
  exact (he c).symm.trans (congrArg a (le_antisymm hup hlo))

/-- A stationary set of points approached by earlier points yields
a stationary set of common fixed points of every countable family
of continuous self-injections. -/
theorem stationary_fixed (hs : IsStationary {c | a c ∈ closure (a '' Iio c)})
    {ι : Type*} [Countable ι] (f : ι → X → X)
    (hf : ∀ i, Continuous (f i)) (hi : ∀ i, Injective (f i)) :
    IsStationary {c | ∀ i, f i (a c) = a c} := by
  choose C hC he using fun i ↦ fixed_club a hc (hf i) (hi i)
  have h := IsClub.iInter_of_countable omegaOne_cof_ne_aleph0 hC
  exact (isStationary_inter_club hs h).mono fun c h i ↦ he i c (mem_iInter.mp h.2 i) h.1

end TopologyByExample.ChartOrdinal
