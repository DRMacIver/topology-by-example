/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Family
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# One system for all omitted points

For each relation of being far without a free sequence, include every
sequentially compact family and every ultrafilter giving a point it
omits. Membership in the ultrafilter is only tested on reals, and
membership in the family only on pairs of reals. Restricting to those
domains gives a set of indices whose individual components are sets of
hereditarily countable objects.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

/-- A single formula expresses that the ultrafilter gives an omitted point. -/
theorem uniform_omits : Uniform.{u} fun V _ ρ ↦ Omits V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      IsFarOn ZFSet.omega (realsIn V) (ρ 0) ∧
      (∀ x ∈ realsIn V, IsUltraOn ZFSet.omega (realsIn V) fun A ↦ ZFSet.pair x A ∈ ρ 1) ∧
      IsSeqCompactFamilyOn V ZFSet.omega (realsIn V) (ρ 0) (ρ 1) ∧
      IsUltraOn ZFSet.omega (realsIn V) (· ∈ ρ 2) ∧ ¬ IsPointOn (realsIn V) (ρ 0) (ρ 1) (ρ 2) := by
    have hfar := Uniform.bounded (isFarOn_def.{u} 0 1 2)
    unfold IsUltraOn IsSeqCompactFamilyOn IsPointOn realsIn
    uform_auto [hfar]
  exact h.of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨hf, hu, hc, hu', hp⟩ ↦ ⟨⟨hρ 0, hf⟩, hρ 1, hu, hc, hρ 2, hu', hp⟩,
      fun h ↦ ⟨h.far, h.fam_ultra, h.compact, h.set_ultra, h.not_point⟩⟩

namespace Joint

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R F z : ZFSet.{u}}

private theorem ultra_congr {U U' : ZFSet.{u} → Prop}
    (h : IsUltraOn ZFSet.omega (realsIn V) U) (he : ∀ A ∈ realsIn V, U' A ↔ U A) :
    IsUltraOn ZFSet.omega (realsIn V) U' := by
  refine ⟨fun A ha B hb hs hA ↦ (he B hb).mpr (h.1 A ha B hb hs ((he A ha).mp hA)),
    fun A ha B hb C hc hs hA hB ↦ (he C hc).mpr
      (h.2.1 A ha B hb C hc hs ((he A ha).mp hA) ((he B hb).mp hB)), fun A ha B hb hs ↦ ?_⟩
  rw [he A ha, he B hb]
  exact h.2.2 A ha B hb hs

private theorem trim (h : Omits V R F z) :
    Omits V R (F ∩ ZFSet.prod (realsIn V) (realsIn V)) (z ∩ realsIn V) := by
  have hf (x) (hx : x ∈ realsIn V) (A) (ha : A ∈ realsIn V) :
      ZFSet.pair x A ∈ F ∩ ZFSet.prod (realsIn V) (realsIn V) ↔ ZFSet.pair x A ∈ F :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩))
  have hz (A) (ha : A ∈ realsIn V) : A ∈ z ∩ realsIn V ↔ A ∈ z :=
    ZFSet.mem_inter.trans (and_iff_left ha)
  refine ⟨h.toFarRel, inter_mem h.fam_mem (prod_mem realsIn_mem realsIn_mem),
    fun x hx ↦ ultra_congr (h.fam_ultra x hx) (hf x hx), ⟨?_, ?_⟩,
    inter_mem h.set_mem realsIn_mem, ultra_congr h.set_ultra hz, ?_⟩
  · intro n hn
    obtain ⟨x, hx, h⟩ := h.compact.1 n hn
    exact ⟨x, hx, fun A ha B hb hr hn h' ↦ h A ha B hb hr hn ((hf x hx B hb).mp h')⟩
  · intro s hs
    obtain ⟨b, hb, hbu, x, hx, h⟩ := h.compact.2 s hs
    refine ⟨b, hb, hbu, x, hx, fun A ha B hb hr hA ↦ ?_⟩
    obtain ⟨k, hk, h⟩ := h A ha B hb hr ((hf x hx A ha).mp hA)
    exact ⟨k, hk, fun n hn hkn t ht he h' ↦ h n hn hkn t ht he ((hf t ht B hb).mp h')⟩
  · rintro ⟨x, hx, h'⟩
    exact h.not_point ⟨x, hx, fun A ha B hb hr hA hB ↦
      h' A ha B hb hr ((hz A ha).mpr hA) ((hf x hx B hb).mpr hB)⟩

/-- All the omitted points of all the relations without a free sequence
can be handled by a single system. -/
theorem exists_system (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ I, System V I ∧ ∀ R F z, R ⊆ ZFSet.prod (realsIn V) (realsIn V) →
      Omits V R F z → NoFree V R → ∃ i ∈ I, rel i = R := by
  let p := realsIn V
  let d := ZFSet.prod p p
  let A := powersetIn V d
  let B := powersetIn V p
  let I := ZFSet.sep (fun i ↦ Omits V (rel i) (fam i) (omitted i) ∧ NoFree V (rel i))
    (ZFSet.prod A (ZFSet.prod A B))
  have hp := realsIn_mem (V := V)
  have hd := prod_mem hp hp
  have ha := powersetIn_mem hd
  have hi : I ∈ V := by
    have ho : Definable3 V (Omits V) := FormulaMeta.uniform_toDefinablePred uniform_omits V
    have hn : Definable1 V (NoFree V) := by
      have h1 := aleph1In_mem (M := V)
      unfold NoFree IsFreeSequenceOn HasInjectionIn IsInjection
      zfdef
    refine sep_mem_of_definable ?_ (prod_mem ha (prod_mem ha (powersetIn_mem hp)))
    exact .and (ho.app (defTerm_fst (.var 0)) (defTerm_fst (defTerm_snd (.var 0)))
      (defTerm_snd (defTerm_snd (.var 0)))) (hn.app (defTerm_fst (.var 0)))
  have hm (i) (hi : i ∈ I) : i = ZFSet.pair (rel i) (ZFSet.pair (fam i) (omitted i)) ∧
      rel i ⊆ d ∧ fam i ⊆ d ∧ omitted i ⊆ p := by
    obtain ⟨R, hR, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hi).1
    obtain ⟨F, hF, z, hz, rfl⟩ := ZFSet.mem_prod.mp ht
    simp only [rel, fam, omitted, fst_pair, snd_pair]
    exact ⟨trivial, ((mem_powersetIn hd).mp hR).2, ((mem_powersetIn hd).mp hF).2,
      ((mem_powersetIn hp).mp hz).2⟩
  refine ⟨I, ⟨hi, fun i h ↦ (hm i h).1, fun i h ↦ (hm i h).2.1, fun i h ↦ (hm i h).2.2.1,
    fun i h ↦ (hm i h).2.2.2, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2.2⟩, fun R F z hR h hn ↦ ?_⟩
  have hs := trim h
  refine ⟨ZFSet.pair R (ZFSet.pair (F ∩ d) (z ∩ p)), ZFSet.mem_sep.mpr ⟨?_, ?_⟩, ?_⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hd).mpr ⟨h.rel_mem, hR⟩,
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hd).mpr
        ⟨hs.fam_mem, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩,
        (mem_powersetIn hp).mpr ⟨hs.set_mem, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩⟩
  · simp only [rel, fam, omitted, fst_pair, snd_pair]
    exact ⟨hs, hn⟩
  · exact fst_pair

end Joint

end TopologyByExample.Forcing.CompactPoints
