/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Quotient

/-!
# Reassembling the quotient and prefix filters

Every dense subset in the ground model remains dense after taking
the quotient, when restricted to the remaining conditions. This also
identifies the model obtained by consecutive forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {G H : Set ZFSet.{u}}
variable {i j f p q : ZFSet.{u}}

/-- A condition compatible with every member of a generic filter belongs to it. -/
theorem mem_of_compat (hG : IsGeneric P G) (hp : p ∈ P.P)
    (h : ∀ q ∈ G, P.Compat p q) : p ∈ G := by
  have hp' := trans P.P_mem hp
  obtain ⟨q, hq, hl⟩ := generic_hit hG (R := fun q ↦ P.Le q p) (by zfdef [definable_le P])
    (fun q hq ↦ by
      obtain ⟨r, -, hrp, hrq⟩ := h q hq
      exact ⟨r, hrq, hrp⟩)
  exact hG.upward hq hp hl

namespace Plan.Iter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
variable (I : C.Iter f i) (J : C.Iter f j)

/-- A ground-model dense set is still dense in the quotient in the sense that
every remaining condition has a remaining extension in it. -/
theorem quotient_dense (h : j ⊆ i) (hG : IsGeneric J.poset G)
    {D : ZFSet.{u}} (hD : D ∈ M.carrier) (hd : I.poset.IsDense D) :
    (I.quotient J hG).IsDense D := by
  intro p hp
  obtain ⟨hp', hpG⟩ := (I.mem_quotient J hG).mp hp
  let R (u : ZFSet.{u}) := ∃ r ∈ D, I.poset.Le r p ∧ u = restrict r j
  have hpm := hp'.mem
  have hj := J.mem
  have hR : Definable1 M.carrier R := by unfold R; zfdef [definable_le I.poset]
  obtain ⟨u, hu, ⟨r, hr, hl, he⟩, -⟩ := hG.meets_definable_denseBelow hpG hR (by
    intro v _ hv
    have hsplice := I.splice_le J h hp' hv
    obtain ⟨r, hr, hrs⟩ := hd _ hsplice.mem_left
    have hcut := I.cut_le J hrs
    rw [splice_cut (J.mem_iff.mp hv.mem_left)] at hcut
    exact ⟨_, hcut.mem_left, hcut, r, hr, I.poset.le_trans hrs hsplice, rfl⟩)
  exact ⟨r, hr, (I.quotient_le J hG).mpr ⟨(I.mem_quotient J hG).mpr
    ⟨I.mem_iff.mp hl.mem_left, he ▸ hu⟩, hp, hl⟩⟩

/-- A quotient generic over the intermediate extension is generic for the full iteration. -/
theorem from_quotient (h : j ⊆ i) (hG : IsGeneric J.poset G)
    (hH : IsGeneric (I.quotient J hG) H) : IsGeneric I.poset H := by
  refine ⟨⟨fun _ hp ↦ I.mem_iff.mpr ((I.mem_quotient J hG).mp (hH.subset hp)).1, hH.one_mem,
    ?_, ?_⟩, ?_⟩
  · intro p q hp hq hl
    have hcut := I.cut_le J hl
    have hpG := ((I.mem_quotient J hG).mp (hH.subset hp)).2
    have hq' := (I.mem_quotient J hG).mpr
      ⟨I.mem_iff.mp hq, hG.upward hpG hcut.mem_right hcut⟩
    exact hH.upward hp hq' ((I.quotient_le J hG).mpr ⟨hH.subset hp, hq', hl⟩)
  · intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq
    exact ⟨r, hr, ((I.quotient_le J hG).mp hrp).2.2, ((I.quotient_le J hG).mp hrq).2.2⟩
  intro D hD hd
  exact hH.meets_dense D (subset_genericExtension _ hG.one_mem hD) (I.quotient_dense J h hG hD hd)

/-- The projection of a quotient generic recovers exactly the original prefix filter. -/
theorem project_from_quotient (h : j ⊆ i) (hG : IsGeneric J.poset G)
    (hH : IsGeneric (I.quotient J hG) H) : C.project j H = G := by
  have hs : C.project j H ⊆ G := by
    rintro p ⟨hp, hp'⟩
    have hpG := ((I.mem_quotient J hG).mp (hH.subset hp')).2
    rw [(mem_pool.mp hp).cut_eq fun _ h ↦ h] at hpG
    exact hpG
  have hh := I.project_generic J h (I.from_quotient J h hG hH)
  exact Set.Subset.antisymm hs fun _ hp ↦
    mem_of_compat hh (hG.subset hp) fun _ hq ↦ hG.compat hp (hs hq)

/-- Forcing first with the prefix then with the quotient produces exactly the
same extension as the generic for the longer iteration. -/
theorem quotient_extension (h : j ⊆ i) (hH : IsGeneric I.poset H) :
    (M.extend I.poset hH).carrier =
      ((M.extend J.poset (I.project_generic J h hH)).extend _
        (I.quotient_generic J h hH)).carrier := by
  have hG := I.project_generic J h hH
  have hh := I.quotient_generic J h hH
  let N := M.extend J.poset hG
  let Q : ForcingPoset N.carrier := I.quotient J hG
  have he : genericSet I.poset H = genericSet Q H := by
    ext p
    rw [mem_genericSet hH.subset, mem_genericSet hh.subset]
  have hN : N.carrier ⊆ (M.extend I.poset hH).carrier := I.project_subset J h
  have hW : N.carrier ⊆ (N.extend Q hh).carrier := subset_genericExtension _ hh.one_mem
  refine Set.Subset.antisymm (genericExtension_subset_of_mem I.poset hH.subset
    (Set.Subset.trans (subset_genericExtension _ hG.one_mem) hW) ?_)
    (genericExtension_subset_of_mem Q hh.subset hN ?_)
  · rw [he]
    exact genericSet_mem_genericExtension Q hh.toIsFilter
  rw [← he]
  exact genericSet_mem_genericExtension I.poset hH.toIsFilter

end Plan.Iter

end TopologyByExample.Forcing.CaptureIteration
