/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Tables

/-!
# Existence of the simultaneous tables

Build all four sets by separation on the products of their index
sets. Their defining equations will also apply on smaller domains.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

/-- The defining equations are realized by sets in the ground model. -/
theorem table_set (hi : I ∈ V) (hg : g ∈ V) (ho : ZFSet.IsOrdinal I) :
    ∃ T : SpaceData V, T.I = I ∧ Tables V I g T.core T.ideal T.rules T.inner := by
  let X := ZFSet.prod I (aleph1In V)
  let Z := powersetIn V X
  let S := b3FinSubsetsIn V I
  let Y := ZFSet.prod (aleph1In V) (aleph1In V)
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hw : ZFSet.omega ∈ V := omega_mem
  have hz : Z ∈ V := powersetIn_mem (prod_mem hi h1)
  have hs : S ∈ V := b3FinSubsetsIn_mem hi
  have hy : Y ∈ V := prod_mem h1 h1
  have hb : bases V ∈ V := bases_mem
  have hf : filters V ∈ V := filters_mem
  have ht : choices V ∈ V := choices_mem
  have hr : sections V ∈ V := sections_mem
  have hq : sequences V ∈ V := sequences_mem
  let C := ZFSet.pairSep (fun i t ↦ Read V g i fun _ F _ ↦ t ∈ F) I Y
  let E := ZFSet.pairSep (fun i s ↦ Read V g i fun D F _ ↦ Tiny (aleph1In V) D F s) I (sections V)
  let R := ZFSet.pairSep (fun u t ↦ ∃ β ∈ aleph1In V, ∃ z ∈ Z,
    t = ZFSet.pair β z ∧ Allowed V g u β z) S (ZFSet.prod (aleph1In V) Z)
  let L := ZFSet.pairSep (fun t r ↦ ∃ u ∈ S, ∃ β ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ z ∈ Z,
    t = ZFSet.pair u β ∧ r = ZFSet.pair n z ∧ Specified V g u β n z)
    (ZFSet.prod S (aleph1In V)) (ZFSet.prod ZFSet.omega Z)
  have hc : C ∈ V := pairSep_mem (by unfold Read; zfdef) hi hy
  have he : E ∈ V := pairSep_mem (by unfold Read Tiny BasicSpace.Miss; zfdef) hi hr
  have hprod {u z : ZFSet.{u}} : z ⊆ ZFSet.prod u (aleph1In V) ↔
      ∀ t ∈ z, ∃ i ∈ u, ∃ x ∈ aleph1In V, t = ZFSet.pair i x :=
    ⟨fun h _ ht ↦ ZFSet.mem_prod.mp (h ht), fun h _ ht ↦ ZFSet.mem_prod.mpr (h _ ht)⟩
  have hR : R ∈ V := by
    refine pairSep_mem ?_ hs (prod_mem h1 hz)
    unfold Allowed Read Complement
    simp only [hprod]
    zfdef
  have hL : L ∈ V := by
    refine pairSep_mem ?_ (prod_mem hs h1) (prod_mem hw hz)
    unfold Specified TermAt Read Complement
    simp only [hprod]
    zfdef
  refine ⟨⟨I, hi, fun _ h ↦ ho.mem h, C, hc, E, he, R, hR, L, hL⟩, rfl, ?_, ?_, ?_, ?_⟩
  · intro i hi t ht
    exact pair_mem_sep.trans (and_iff_right hi |>.trans (and_iff_right ht))
  · intro i hi s hs
    exact pair_mem_sep.trans (and_iff_right hi |>.trans (and_iff_right hs))
  · intro u hu β hb z hz'
    refine pair_mem_sep.trans ⟨?_, fun h ↦ ⟨hu, ZFSet.pair_mem_prod.mpr ⟨hb, hz'⟩,
      β, hb, z, hz', rfl, h⟩⟩
    rintro ⟨_, _, γ, _, y, _, e, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h
  intro u hu β hb n hn z hz'
  refine pair_mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hb⟩,
    ZFSet.pair_mem_prod.mpr ⟨hn, hz'⟩, u, hu, β, hb, n, hn, z, hz', rfl, rfl, h⟩⟩
  rintro ⟨_, _, v, _, γ, _, m, _, y, _, e, e', h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  exact h

end Catalogue

end TopologyByExample.Forcing.ENS
