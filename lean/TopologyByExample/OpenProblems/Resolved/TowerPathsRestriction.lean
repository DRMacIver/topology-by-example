/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Layer028
public import TopologyByExample.OpenProblems.Resolved.TowerPathsNames
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Restricting a σ-centred order

For the order of Nyikos, Soukup and Veličković, the restriction to permitted
triples on each side retains centredness by intersecting both coordinates
of any common refinement with their permitted sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace IntervalOrder

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {S A C X Y : ZFSet.{u}}

/-- The induced forcing order on a subset containing the weakest condition. -/
@[expose] noncomputable def suborder (P : ForcingPoset N) (S : ZFSet.{u}) (hm : S ∈ N)
    (hs : S ⊆ P.P) (ht : P.one ∈ S) : ForcingPoset N where
  P := S
  P_mem := hm
  one := P.one
  one_mem := P.one_mem
  one_mem_P := ht
  le := ZFSet.prod S S ∩ P.le
  le_mem := inter_mem (prod_mem hm hm) P.le_mem
  le_subset := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  le_refl := fun _ hp ↦ ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, P.le_refl _ (hs hp)⟩
  le_trans := fun _ _ _ h h' ↦ ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h).1).1,
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h').1).2⟩,
    P.le_trans (ZFSet.mem_inter.mp h).2 (ZFSet.mem_inter.mp h').2⟩
  le_one := fun _ hp ↦ ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, P.le_one _ (hs hp)⟩

private theorem centres (hm : S ∈ N) (hs : S ⊆ P.P) (ht : P.one ∈ S)
    (hr : ∀ q ∈ P.P, ∃ r ∈ S, ∀ p ∈ S, P.Le q p → P.Le r p)
    (hc : nsvIsSigmaCentredIn N P) : IsSigmaCentredIn N (suborder P S hm hs ht) := by
  obtain ⟨c, hcm, hcf, h⟩ := hc
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hd : Definable2 N (fun n B ↦ ∀ p ∈ S, p ∈ B ↔ ZFSet.pair p n ∈ c) := by zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hw (powersetIn_mem hm) hd
    fun n hn ↦ by
      have hn' := trans hw hn
      exact ⟨ZFSet.sep (fun p ↦ ZFSet.pair p n ∈ c) S, (mem_powersetIn hm).mpr
        ⟨sep_mem_of_definable (by zfdef) hm, ZFSet.sep_subset⟩,
          fun p hp ↦ by simp [ZFSet.mem_sep, hp]⟩
  have hfn := isFunction_of_isFunc hff
  refine ⟨ran f, ran_mem hf, hasInjectionIn_ran_of_func hw hf hff, fun B hb ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_ran.mp hb
    obtain ⟨hnw, hB⟩ := ZFSet.pair_mem_prod.mp (hff.1 hn)
    have hbs := ((mem_powersetIn hm).mp hB).2
    have hbn := he n hnw
    rw [apply_eq_of_mem hfn hn] at hbn
    refine ⟨hbs, fun F hF hfb hfin ↦ ?_⟩
    obtain ⟨q, hq, hl⟩ := h n hnw F ((mem_nsvFinSubsetsIn P.P_mem).mpr
      ⟨hF, (hfb.trans hbs).trans hs, hfin⟩) fun p hp ↦ (hbn p (hbs (hfb hp))).mp (hfb hp)
    obtain ⟨r, hsr, hrl⟩ := hr q hq
    exact ⟨r, hsr, fun p hp ↦ ZFSet.mem_inter.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsr, hbs (hfb hp)⟩, hrl p (hbs (hfb hp)) (hl p hp)⟩⟩
  · obtain ⟨n, hn, -⟩ := hcf.2 p (hs hp)
    have hnw := (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
    exact ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hnw)⟩,
      (he n hnw p hp).mpr hn⟩

/-- Permitted finite lists on each side. -/
@[expose] def Allowed (X F : ZFSet.{u}) : Prop :=
  F ⊆ ZFSet.prod X ZFSet.omega

/-- The restricted order, with the description used for density and filter arguments. -/
theorem restrict_order (ha : A ∈ N) (hc : C ∈ N) (hx : X ∈ N) (hy : Y ∈ N)
    (hsc : nsvIsSigmaCentredIn N (nsvPoset N A C ha hc)) :
    ∃ Q : ForcingPoset N, IsSigmaCentredIn N Q ∧
      (∀ p, p ∈ Q.P ↔ ∃ F ∈ nsvFinSubsetsIn N (nsvTriplesIn N C),
        ∃ G ∈ nsvFinSubsetsIn N (nsvTriplesIn N C),
          p = ZFSet.pair F G ∧ NSVDisjoint A F G ∧ Allowed X F ∧ Allowed Y G) ∧
      ∀ F G H J, ZFSet.pair F G ∈ Q.P → ZFSet.pair H J ∈ Q.P →
        (Q.Le (ZFSet.pair F G) (ZFSet.pair H J) ↔ H ⊆ F ∧ J ⊆ G) := by
  let P := nsvPoset N A C ha hc
  let L := nsvFinSubsetsIn N (nsvTriplesIn N C)
  let S := ZFSet.sep (fun p ↦ ∃ F ∈ L, ∃ G ∈ L, p = ZFSet.pair F G ∧
    Allowed X F ∧ Allowed Y G) P.P
  have hT := nsvTriplesIn_mem hc
  have hL : L ∈ N := nsvFinSubsetsIn_mem hT
  have hx' := prod_mem hx omega_mem
  have hy' := prod_mem hy omega_mem
  have hm : S ∈ N := sep_mem_of_definable (by unfold Allowed; zfdef) P.P_mem
  have hs : S ⊆ P.P := ZFSet.sep_subset
  have ht : P.one ∈ S := by
    have hz : ∅ ∈ L := (mem_nsvFinSubsetsIn hT).mpr
      ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨P.one_mem_P, ∅, hz, ∅, hz, rfl, ZFSet.empty_subset _,
      ZFSet.empty_subset _⟩
  let Q := suborder P S hm hs ht
  refine ⟨Q, centres hm hs ht ?_ hsc, fun p ↦ ?_, fun F G H J hp hq ↦ ?_⟩
  · intro q hq
    obtain ⟨F, hf, G, hg, rfl, hd⟩ := (mem_nsvPoset_P ha hc).mp hq
    have aux {Z U : ZFSet.{u}} (hz : Z ∈ N) (hu : U ∈ L) : U ∩ Z ∈ L := by
      obtain ⟨hu, hs, hf⟩ := (mem_nsvFinSubsetsIn hT).mp hu
      have hi : U ∩ Z ⊆ U := fun _ h ↦ (ZFSet.mem_inter.mp h).1
      exact (mem_nsvFinSubsetsIn hT).mpr ⟨inter_mem hu hz, hi.trans hs,
        isFiniteIn_of_subset (inter_mem hu hz) hu hi hf⟩
    have h1 := aux hx' hf
    have h2 := aux hy' hg
    have hr := (mem_nsvPoset_P ha hc).mpr ⟨_, h1, _, h2, rfl, fun t ht s hs ↦
      hd t (ZFSet.mem_inter.mp ht).1 s (ZFSet.mem_inter.mp hs).1⟩
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hr, _, h1, _, h2, rfl, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, ?_⟩
    intro p hp hl
    obtain ⟨hp, U, -, V, -, rfl, hu, hv⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨h₁, h₂⟩ := (nsvPoset_le_iff ha hc hq hp).mp hl
    exact (nsvPoset_le_iff ha hc hr hp).mpr ⟨fun _ h ↦ ZFSet.mem_inter.mpr ⟨h₁ h, hu h⟩,
      fun _ h ↦ ZFSet.mem_inter.mpr ⟨h₂ h, hv h⟩⟩
  · change p ∈ S ↔ _
    constructor
    · intro hp
      obtain ⟨hp, U, hu, V, hv, rfl, hU, hV⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨F, -, G, -, h, hd⟩ := (mem_nsvPoset_P ha hc).mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨_, hu, _, hv, rfl, hd, hU, hV⟩
    · rintro ⟨F, hf, G, hg, rfl, hd, hF, hG⟩
      exact ZFSet.mem_sep.mpr ⟨(mem_nsvPoset_P ha hc).mpr ⟨_, hf, _, hg, rfl, hd⟩,
        _, hf, _, hg, rfl, hF, hG⟩
  · exact ⟨fun h ↦ (nsvPoset_le_iff ha hc (hs hp) (hs hq)).mp (ZFSet.mem_inter.mp h).2,
      fun h ↦ ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩,
        (nsvPoset_le_iff ha hc (hs hp) (hs hq)).mpr h⟩⟩

end IntervalOrder

end TopologyByExample.Forcing.Dow
