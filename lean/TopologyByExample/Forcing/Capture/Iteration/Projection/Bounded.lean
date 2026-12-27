/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Earlier
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Depends

/-!
# All prefix Borel tests depend on countably many coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η l v α β δ d e U : ZFSet.{u}}

open CaptureLocate CaptureRecurrence
open CaptureIteration CaptureIteration.Plan CaptureWide

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f δ}

/-- The conditions in a countable maximal antichain inside an open region
suffice to transfer membership in that region to a second generic. -/
theorem region_support (hc : HasCCC M.carrier K.poset) (hd : Region K.poset D) :
    ∃ U ∈ M.carrier, U ⊆ δ ∧ IsCountableIn M.carrier U ∧
      ∀ j ∈ δ, U ⊆ j → ∀ G H, IsGeneric K.poset G → C.project j G = C.project j H →
        (∃ p ∈ G, p ∈ D) → ∃ p ∈ H, p ∈ D := by
  obtain ⟨A, ha, hs, hm⟩ := exists_max_antichain_in_subset K.poset hd.mem hd.sub
  obtain ⟨ha', ht⟩ := (mem_antichainsIn K.poset).mp ha
  have hv p (hp : p ∈ A) := K.mem_iff.mp (ht.1 hp)
  have hu : support A ⊆ δ := by
    intro k hk
    obtain ⟨p, hp, h⟩ := mem_support.mp hk
    exact (hv _ hp).bound h
  refine ⟨_, support_mem ha', hu, hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) ha' (hc _ ha' ht) (fun _ h ↦ (hv _ h).countable), ?_⟩
  rintro j _ hsub G H hg h ⟨p, hp, he⟩
  have hd' : Definable1 M.carrier fun q ↦ ∃ a ∈ A, K.poset.Le q a := by
    zfdef [definable_le K.poset]
  obtain ⟨q, hq, ⟨a, ha, he⟩, -⟩ := hg.meets_definable_denseBelow hp hd' (by
    intro r hr hl
    obtain ⟨a, ha, b, hb, h₁, h₂⟩ := hm r (hd.down hl he)
    exact ⟨b, hb, h₁, a, ha, h₂⟩)
  have hv' : C.Valid j a := { hv _ ha with
    bound := fun _ hk ↦ hsub (mem_support.mpr ⟨_, ha, hk⟩) }
  have h' : a ∈ C.project j G := ⟨mem_pool.mpr hv', hg.upward hq he.mem_right he⟩
  rw [h] at h'
  exact ⟨_, h'.2, hs ha⟩

/-- Uniformly over all tuples a name for a Borel test only needs
countably many coordinates of the iteration. -/
theorem bounded (hc : HasCCC M.carrier K.poset) (hb : Basis M.carrier T X)
    (he : Named K.poset T X E) : Bounded K T E := by
  have ht := hb.domain
  refine he.induction hc hb ?_ ?_ ?_ ?_ ?_
  · intro A ha
    refine ⟨_, empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
      (depends_iff ht (const_code K.poset (trans hb.mem ha) (hb.sub _ ha))).mpr ?_⟩
    intro _ _ _ _ _ hg hh _ _ _
    rw [happens_const hg.toIsFilter, happens_const hh.toIsFilter]
  · rintro D hd F hf ⟨U, hu, hs, huc, h⟩
    obtain ⟨Y, hy, hys, hyc, ha⟩ := region_support (K := K) hc hd
    refine ⟨_, union_mem hu hy, fun _ hk ↦ (ZFSet.mem_union.mp hk).elim (fun h ↦ hs h)
      (fun h ↦ hys h), isCountableIn_union hu hy huc hyc,
      (depends_iff ht (mask_code ht hd hf.toCode)).mpr ?_⟩
    intro j hj hsub G H hg hh eq t ht'
    have h' := ha j hj (fun _ hk ↦ hsub (ZFSet.mem_union.mpr (.inr hk)))
    rw [happens_mask hg.toIsFilter hd hf.toCode, happens_mask hh.toIsFilter hd hf.toCode]
    exact and_congr ⟨h' _ _ hg eq, h' _ _ hh eq.symm⟩ ((depends_iff ht hf.toCode).mp h j hj
      (fun _ hk ↦ hsub (ZFSet.mem_union.mpr (.inl hk))) G H hg hh eq t ht')
  · rintro F hf ⟨U, hu, hs, huc, h⟩
    refine ⟨_, hu, hs, huc, (depends_iff ht (opposite_code _ ht hf.mem)).mpr ?_⟩
    intro j hj hsub G H hg hh eq t ht'
    rw [happens_opposite ht hf.toCode hg ht', happens_opposite ht hf.toCode hh ht']
    exact not_congr ((depends_iff ht hf.toCode).mp h j hj hsub G H hg hh eq t ht')
  · intro D hd hcnt hf ih
    obtain ⟨U, hu, hs, huc, h⟩ := common_support ht hd hcnt ih
    refine ⟨_, hu, hs, huc,
      (depends_iff ht (Code.union hd fun _ h ↦ (hf _ h).toCode)).mpr ?_⟩
    intro j hj hsub G H hg hh eq t ht'
    rw [happens_union, happens_union]
    exact exists_congr fun F ↦ and_congr_right fun hF ↦
      (depends_iff ht (hf _ hF).toCode).mp (h _ hF) j hj hsub G H hg hh eq t ht'
  rintro F hf eq ⟨U, hu, hs, huc, h⟩
  refine ⟨_, hu, hs, huc, (depends_iff ht he.toCode).mpr ?_⟩
  intro j hj hsub G H hg hh hgh t ht'
  have hsame := (same_happens ht he.toCode hf.toCode).mp eq
  rw [hsame _ hg _ ht', hsame _ hh _ ht']
  exact (depends_iff ht hf.toCode).mp h j hj hsub G H hg hh hgh t ht'

end TopologyByExample.Forcing.CaptureProjection
