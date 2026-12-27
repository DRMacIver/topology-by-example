/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.Closed
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Distinguished

/-!
# Genericity of distinguished assignments

A thread through the generic family and the preparation filter determine
a generic for the closed marked order. A dense set of pairs yields a
dense set of assignments by taking its section at the preparation filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {D E F X Y B a b c s t r p q j i f : ZFSet.{u}}

variable {hD : D ∈ M.carrier}
variable (hG : IsGeneric (prep hD true) G)

/-- The order of patterns on the entire coordinate set. -/
abbrev threads := (generic_system hG).poset (generic_system hG).coords

/-- The full pattern order consists exactly of the generic assignments. -/
theorem threads_P : (threads hG).P = anchors hG := by
  ext s
  rw [System.mem_poset, patterns_eq_anchors hG]
  exact and_iff_left_of_imp fun h ↦ dom_sub hD (anchors_sub hG h)

variable (hH : IsGeneric (threads hG) H)
include hH

/-- Each generic thread condition occurs in a preparation condition. -/
theorem in_generic (hs : s ∈ H) : s ∈ anchors hG := threads_P hG ▸ hH.subset hs

/-- The distinguished assignment may be required to cover the support of
any preparation condition in the filter. -/
theorem span (ha : a ∈ G) (hs : s ∈ H) :
    ∃ t ∈ H, s ⊆ t ∧ Marked hD a t true := by
  have hp := hG.subset ha
  have hm := (mem_prep.mp hp).1
  have hfix := fixed_closed (chain_prep hD) hG
  obtain ⟨u, hu, he⟩ := System.covers hH (hfix.sub (support_mem hm))
    (support_sub hp) (support_sub hp) (hfix.up (support_countable hp))
  obtain ⟨t, ht, ht', ht''⟩ := hH.directed hs hu
  have hta := in_generic hG hH ht
  refine ⟨t, ht, (System.le_iff.mp ht').2.2,
    hp, anchors_sub hG hta, fun x hx i hi ↦ ?_, fun x hx ↦
      (generic_system hG).coh t hta x (mem_anchors.mpr ⟨a, ha, hx⟩)⟩
  obtain ⟨j, hj⟩ := mem_dom.mp (he (mem_support.mpr ⟨x, hx, hi⟩))
  exact mem_dom.mpr ⟨j, (System.le_iff.mp ht'').2.2 hj⟩

/-- The generic pairs form a filter in the marked order. -/
theorem paired_filter : IsFilter (distinguished hD) (paired hD G H) where
  subset _ hx := hx.1
  one_mem := ⟨marked_one hD, mem_joint.mpr ⟨hG.one_mem, hH.one_mem⟩⟩
  upward := by
    intro x y hx hy hl
    obtain ⟨a, s, rfl, hm, ha, hs⟩ := paired_cases hx
    obtain ⟨b, t, rfl, hn⟩ := marked_cases hy
    obtain ⟨hb, ht⟩ := (marked_le hm hn).mp hl
    have hb' := hG.upward ha hn.family (prep_le.mpr ⟨hm.family, hn.family, hb⟩)
    have ht' : t ∈ (threads hG).P := by
      rw [threads_P]
      refine mem_anchors_of_coherent hn.assignment (fun x hx ↦ ?_)
      exact ((generic_system hG).coh _ (in_generic hG hH hs) _ hx).mono ht (fun _ h ↦ h)
    exact mem_paired.mpr ⟨hn, hb', hH.upward hs ht'
      (System.le_iff.mpr ⟨hH.subset hs, ht', ht⟩)⟩
  directed := by
    intro x y hx hy
    obtain ⟨a, s, rfl, hm, ha, hs⟩ := paired_cases hx
    obtain ⟨b, t, rfl, hn, hb, ht⟩ := paired_cases hy
    obtain ⟨c, hc, hca, hcb⟩ := hG.directed ha hb
    obtain ⟨u, hu, hus, hut⟩ := hH.directed hs ht
    obtain ⟨v, hv, huv, hl⟩ := span hG hH hc hu
    exact ⟨_, mem_paired.mpr ⟨hl, hc, hv⟩,
      (marked_le hl hm).mpr ⟨(prep_le.mp hca).2.2, fun _ h ↦ huv ((System.le_iff.mp hus).2.2 h)⟩,
      (marked_le hl hn).mpr ⟨(prep_le.mp hcb).2.2, fun _ h ↦ huv ((System.le_iff.mp hut).2.2 h)⟩⟩

omit hH in
/-- A dense subset of the marked order gives a dense set of assignments in
the first extension. -/
theorem section_dense (hX : X ∈ M.carrier) (hd : (distinguished hD).IsDense X)
    (hs : s ∈ (threads hG).P) : ∃ t ∈ (threads hG).P, s ⊆ t ∧ ∃ a ∈ G,
      ZFSet.pair a t ∈ X ∧ Marked hD a t true := by
  rw [threads_P] at hs ⊢
  have hs' := anchors_sub hG hs
  have hsm := trans (assignments_mem hD) hs'
  obtain ⟨a, ha, hsa⟩ := mem_anchors.mp hs
  have hP := (prep hD true).P_mem
  have hA := assignments_mem (wide := true) hD
  have hM := marked_mem hD true
  have hr : Definable1 M.carrier fun c ↦ ∃ b ∈ (prep hD true).P, ∃ t ∈ assignments M.carrier D true,
      b ⊆ c ∧ t ∈ c ∧ s ⊆ t ∧ ZFSet.pair b t ∈ X ∧ ZFSet.pair b t ∈ marked hD true := by zfdef
  obtain ⟨c, hc, ⟨b, hb, t, _, hbc, ht, hst, hx, hm⟩, -⟩ :=
    hG.meets_definable_denseBelow ha hr (by
      intro c hc hl
      obtain ⟨u, hu, hsu⟩ := exists_marked hc hs'
         ((mem_prep.mp hc).2.2.2 _ ((prep_le.mp hl).2.2 hsa))
      obtain ⟨x, hx, hx'⟩ := hd _ (mem_marked.mpr hu)
      obtain ⟨b, t, rfl, hm⟩ := marked_cases hx'.mem_left
      obtain ⟨hcb, hut⟩ := (marked_le hm hu).mp hx'
      refine ⟨_, hm.insert.mem_left, hm.insert.trans (prep_le.mpr ⟨hm.family, hc, hcb⟩),
        b, hm.family, t, hm.assignment, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
        ZFSet.mem_insert _ _, fun _ h ↦ hut (hsu h), hx, mem_marked.mpr hm⟩)
  exact ⟨t, mem_anchors.mpr ⟨_, hc, ht⟩, hst, b,
    hG.upward hc hb (prep_le.mpr ⟨hG.subset hc, hb, hbc⟩), hx, mem_marked.mp hm⟩

/-- The marked filter meets every dense set of the original model. -/
theorem paired_generic : IsGeneric (distinguished hD) (paired hD G H) := by
  refine ⟨paired_filter hG hH, ?_⟩
  intro X hX hd
  have hV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hX' := hV hX
  have hA := hV (marked_mem hD true)
  have hg : genericSet (prep hD true) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hr : Definable1 (M.extend _ hG).carrier fun t ↦ ∃ a ∈ genericSet (prep hD true) G,
      ZFSet.pair a t ∈ X ∧ ZFSet.pair a t ∈ marked hD true := by zfdef
  obtain ⟨t, ht, ⟨a, ha, hx, hm⟩, -⟩ := hH.meets_definable_denseBelow hH.one_mem hr (by
    intro s hs _
    obtain ⟨t, ht, hst, a, ha, hx, hm⟩ := section_dense hG hX hd hs
    exact ⟨t, ht, System.le_iff.mpr ⟨ht, hs, hst⟩, a, (mem_genericSet hG.subset).mpr ha,
      hx, mem_marked.mpr hm⟩)
  exact ⟨_, mem_paired.mpr ⟨mem_marked.mp hm, (mem_genericSet hG.subset).mp ha, ht⟩, hx⟩

end TopologyByExample.Forcing.CaptureWide
