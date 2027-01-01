/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Matches

/-!
# The generic bounds

Any listed label past its delay is already in the finite initial
segment. At every other label, neither of the two possible excuses
for a reversed inequality is available at the required arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : System V}
  {G : Set ZFSet.{u}} {F i M H n A g d b s : ZFSet.{u}}

private theorem below {n w : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hw : w ∈ ZFSet.omega)
    (h : n ∉ w) : w ⊆ n := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
  exact zfNat_subset_iff.mpr (le_of_not_gt fun h' ↦ h (zfNat_mem_iff.mpr h'))

theorem outside (hG : IsGeneric S.poset G) (hi : i ∈ aleph2In V) (hs : s ∈ aleph2In V)
    (hn : n ∈ ZFSet.omega) (hA : Initial S.e i n A) (hsa : s ∉ A)
    {w : ZFSet.{u}} (hw : Seen G i s (zfNat 2) w) (h : n ∉ w) : Outside S.e i s := by
  obtain ⟨p, hp, hp'⟩ := hw
  have hm := S.mem_iff.mp (hG.subset hp)
  have hw' := (hm.data hp').2.2.2
  rcases hm.delayed _ hi _ hs _ hw' hp' with ho | ⟨j, -, hj, he⟩
  · exact ho
  exact (hsa (he ▸ hA.1 _ (below hn hw' h hj))).elim

theorem ClosedRow.succeeds (h : S.ClosedRow F i M) (hG : IsGeneric S.poset G)
    (hb : ∀ j ∈ ZFSet.omega, apply b j = j)
    (hg : ∀ s ∈ aleph2In V, ∀ k ∈ ZFSet.omega,
      Seen G s k (zfNat 1) (apply g (ZFSet.pair s k)))
    (hd : ∀ s ∈ aleph2In V, Seen G i s (zfNat 2) (apply d s))
    (hn : n ∈ ZFSet.omega) (hA : Initial S.e i n A)
    (ht : Seen G i n (zfNat 0) (apply H (ZFSet.pair n A))) :
    Succeeds (aleph2In V) b S.e g H d n A := by
  intro s hs hd' hs'
  have ho := outside hG h.index hs hn hA hs' (hd s hs) hd'
  constructor
  · intro j hj he
    obtain ⟨k, hk, he'⟩ := (h.listed _).mp (h.base hj)
    exact ho k hk (he'.trans ((hb _ hj).symm.trans he))
  intro k hk hwhen hlt
  obtain ⟨p, hp, ht⟩ := ht
  obtain ⟨q, hq, hu⟩ := hg s hs k hk
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  have hm := S.mem_iff.mp (hG.subset hr)
  have ht' := (S.le_iff.mp hrp).2.2 ht
  have hu' := (S.le_iff.mp hrq).2.2 hu
  rcases hm.compare _ h.index _ hn _ hs _ hk _ (hm.data ht').2.2.2 _
      (hm.data hu').2.2.2 ht' hu' hlt ho with ⟨w, -, hw, hnw⟩ | ⟨hne, w, -, hw, hnw⟩
  · exact hd' (S.unique hG ⟨r, hr, hw⟩ (hd s hs) ▸ hnw)
  have he := S.unique hG (hd _ (S.at_mem hs hk)) ⟨r, hr, hw⟩
  exact hnw (he ▸ hwhen.resolve_left hne)

/-- The generic upper bounds work against all functions in the extension. -/
theorem bounds (N : CTM.{u}) (S : System N.carrier)
    (hex : ExactIn N.carrier (aleph2In N.carrier) S.e)
    (hb : ∀ j ∈ ZFSet.omega, apply b j = j) (hG : IsGeneric S.poset G) :
    let W := (N.extend S.poset hG).carrier
    let κ := aleph2In N.carrier
    ∃ g ∈ funsIn W (ZFSet.prod κ ZFSet.omega) ZFSet.omega, BoundsIn W κ b S.e g := by
  intro W κ
  have hVW : N.carrier ⊆ W := subset_genericExtension S.poset hG.one_mem
  have hκ : κ ∈ W := hVW aleph2In_mem
  have hgen : genericSet S.poset G ∈ W := genericSet_mem_genericExtension S.poset hG.toIsFilter
  obtain ⟨g, hg, hg'⟩ := S.upper hG hVW hgen
  refine ⟨g, hg, fun H hH ↦ ?_⟩
  obtain ⟨hHW, hHf⟩ :=
    (mem_funsIn (prod_mem omega_mem (finSubsetsIn_mem hκ)) omega_mem).mp hH
  have heq := finSubsetsIn_eq_of_subset hVW aleph2In_mem
  rw [heq] at hHf
  obtain ⟨F, hf, hr⟩ := codes_of_extension N S hG hHW
  obtain ⟨i, M, hi⟩ := hf.exists_closed hex
  obtain ⟨d, hd, hd'⟩ := S.delays hG hVW hgen hi.index
  refine ⟨d, hd, fun m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, A, ha, hA, ht⟩ := hi.hits hf hG hr hHf hm
  exact ⟨n, hn, hmn, A, heq.symm ▸ ha, hi.succeeds hG hb hg' hd' hn hA ht⟩

end System

end TopologyByExample.Forcing.RowBounds

end
