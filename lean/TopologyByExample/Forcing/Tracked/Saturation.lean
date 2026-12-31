/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OneStep
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closures of the guessed sets

Once a set has been guessed, no later coordinate can separate a point
adherent to it from all of its members. At a split into a convergent sequence
of options it suffices to require adherence at each isolated option.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a b g x y D p : ZFSet.{u}}

theorem near_congr (h : Splits V H a) (ha : a ∈ V) (ho : ZFSet.IsOrdinal a)
    (hx : x ∈ paths V) (hy : y ∈ paths V) (he : restrict x a = restrict y a)
    (hn : Near V H a D x) : Near V H a D y :=
  fun A hA hyA ↦ hn A hA (h.agree ha ho hy hx he.symm hA hyA)

theorem near_down (hH : H ∈ V) (ha : a ∈ V) (hb : b ∈ V) (hs : a ⊆ b)
    (hn : Near V H b D x) : Near V H a D x :=
  fun A hA ↦ hn A (base_mono hH ha hb hs hA)

theorem near_up (h : Splits V H (aleph1In V)) (ht : Distributes V g H (aleph1In V))
    (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V) (hs : a ⊆ b)
    (hx : x ∈ paths V) (hn : Near V H b (apply g a) x) :
    Near V H (insert b b) (apply g a) x := by
  have ho := isOrdinal_aleph1In (M := V)
  have hbo := ho.mem hb
  have hm := trans aleph1In_mem hb
  intro A hA hxA
  obtain ⟨B, hB, hxB, E, he, hw, hu⟩ :=
    (h.sub (ho.subset_of_mem (isLimitOrdinal_aleph1In.2.2 _ hb))).one_step hm hA hxA
  by_cases hl : restrict x b ∈ nodes V b
  · have hp := mem_paths.mpr (nodes_path hl)
    have h' := h.sub (ho.subset_of_mem hb)
    have eq := (nodes_full hl).symm
    have hn' := near_congr h' hm hbo hx hp eq hn
    have hab := ZFSet.mem_insert_iff.mpr (((ho.mem ha).subset_iff_eq_or_mem hbo).mp hs)
    have hh := ht b hb _ hl a hab hn' B hB (h'.agree hm hbo hx hp eq hB hxB)
    have hi : ∃ i ∈ ZFSet.omega, ∀ j ∈ E, i = j ↔ apply x b = j := by
      rcases ZFSet.mem_insert_iff.mp ((mem_paths.mp hx).value b) with hev | hv
      · obtain ⟨m, hm, hu⟩ := exists_omega_bound_finite he hw
        refine ⟨m, hm, fun j hj ↦ iff_of_false (fun h ↦ ZFSet.mem_irrefl m (h ▸ hu j hj)) ?_⟩
        exact fun h ↦ ZFSet.mem_irrefl ZFSet.omega ((hev.symm.trans h).symm ▸ hw j hj)
      exact ⟨_, hv, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨i, hi, heq⟩ := hi
    obtain ⟨y, hy, hyB, hyi⟩ := hh i hi
    exact ⟨y, hy, hu y hyB fun _ j hj ↦ by rw [hyi]; exact heq j hj⟩
  · obtain ⟨y, hy, hyB⟩ := hn _ hB hxB
    exact ⟨y, hy, hu y hyB fun he ↦ (hl he).elim⟩

theorem Distributes.adheres (ht : Distributes V g H (aleph1In V))
    (h : Splits V H (aleph1In V)) (ha : a ∈ aleph1In V) (hx : x ∈ paths V)
    (hn : Near V H a (apply g a) x) : (space V H).Adh (apply g a) x := by
  have ho := isOrdinal_aleph1In (M := V)
  refine climb (P := fun b ↦ Near V H b (apply g a) x) (ho.mem ha) ho
    (ho.subset_of_mem ha) hn (fun _ hb hs ↦ near_up h ht ha hb hs hx) ?_
  intro b hb hl _ ih B hB hxb
  have hm : b ∈ V := by
    rcases (hl.1.subset_iff_eq_or_mem ho).mp hb with rfl | he
    · exact aleph1In_mem
    exact trans aleph1In_mem he
  obtain ⟨c, hc, hC⟩ := base_limit h.mem hm hl hB
  rcases (ho.mem ha).subset_total (hl.1.mem hc) with h' | h'
  · exact ih c hc h' B hC hxb
  exact hn _ (base_mono h.mem (trans hm hc) (trans aleph1In_mem ha) h' hC) hxb

theorem Guesses.saturated (hg : Guesses V g) (h : Splits V H (aleph1In V))
    (ht : Distributes V g H (aleph1In V)) : Saturated V H := by
  intro D hD hs hc
  obtain ⟨a, ha, rfl⟩ := hg.lists D hD hs hc
  exact ⟨a, ha, fun _ hx ↦ ht.adheres h ha hx⟩

theorem fibres_mem : fibres V ∈ V := by
  have hr := branches_mem (V := V)
  have ho := aleph1In_mem (M := V)
  exact pairSep_mem (by zfdef) (prod_mem hr ho) ends_mem

theorem at_iff : (space V H).At p a x ↔ p ∈ branches V ∧ a ∈ aleph1In V ∧
    x ∈ ends V ∧ restrict x a = restrict p a := by
  change ZFSet.pair (ZFSet.pair p a) x ∈ fibres V ↔ _
  rw [fibres, pair_mem_pairSep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, ha⟩, hx, q, _, b, _, he, hn⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, ha, hx, hn⟩
  · exact fun ⟨hp, ha, hx, he⟩ ↦ ⟨⟨hp, ha⟩, hx, p, hp, a, ha, rfl, he⟩

theorem Guesses.close (hg : Guesses V g) (h : Splits V H (aleph1In V))
    (ht : Distributes V g H (aleph1In V)) : (space V H).Close V := by
  intro D hD hs p hp hreach
  obtain ⟨a, ha, hl, hsub, hh⟩ := hg.follows D hD hs p hp fun b hb ↦ by
    obtain ⟨x, hx, he⟩ := hreach b hb
    exact ⟨x, hx, (at_iff.mp he).2.2.2⟩
  have hp' := mem_paths.mpr (mem_branches.mp hp).1
  refine ⟨_, (hg.entry ha).1, hsub, (hg.entry ha).2.2, ht.adheres h ha hp' ?_⟩
  intro B hB hpb
  obtain ⟨b, hb, hB'⟩ := base_limit h.mem (trans aleph1In_mem ha) hl hB
  obtain ⟨x, hx, he⟩ := hh b hb
  have hx' := mem_paths.mpr (mem_ends.mp ((hg.entry ha).2.1 hx)).1
  have hb' := mem_aleph1_trans hb ha
  exact ⟨x, hx, (h.sub (isOrdinal_aleph1In.subset_of_mem hb')).agree
    (trans aleph1In_mem hb') (hl.1.mem hb) hp' hx' he.symm hB' hpb⟩

end TopologyByExample.Forcing.Tracked
