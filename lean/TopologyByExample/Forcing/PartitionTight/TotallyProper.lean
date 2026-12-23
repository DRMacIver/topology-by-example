/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.PartitionTight.Join
public import TopologyByExample.Forcing.PartitionTight.Reading
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.PartitionQSet.Preserve
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Totally proper forcings preserve lines

A totally proper forcing has the one-step preservation property for lines. Below each condition
there is one which decides the tree given by a table, and by the lemma on joins such a condition can
be chosen in the submodel in such a way that the decided tree still meets the line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit Encodable PartitionForcing
open RowHitting (TotallyProper)

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {C Ω B X T d p q r θ N : ZFSet.{u}}
  {G : Set ZFSet.{u}} {ℓ : Line.{u}} {u v w w₀ : Node}

/-- If the trees given by the full tables in the submodel meet the line, then all positive trees in
the generic extension of the submodel meet the line. The weakest condition need not belong to the
submodel. -/
theorem fast_of_fullTables (h : ArithModel M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (hC : C ∈ N) (hΩ : Ω ∈ N) (hG : IsGeneric Q G)
    (hT : ∀ T ∈ N, FullTable Q C Ω T → ∃ v, Meets C ℓ (genTree G T) v) :
    Fast C Ω ℓ (reals (genericSubmodel Q N G)) := by
  have hne := h.nonempty
  obtain ⟨o, ho, ho'⟩ := h.model.pick (sep_mem_model h.model hP
    (R := fun p ↦ ∀ r ∈ Q.P, ZFSet.pair r p ∈ Q.le) (by bdef hne))
    ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_one⟩⟩
  obtain ⟨hoP, hoT⟩ := ZFSet.mem_sep.mp ho'
  -- Use a weakest condition from the submodel.
  let Q' : ForcingPoset M.carrier := { Q with
    one := o
    one_mem := h.model.trans ho
    one_mem_P := hoP
    le_one := hoT }
  have hoG : o ∈ G := hG.upward hG.one_mem hoP (hoT _ Q.one_mem_P)
  have hG' : IsGeneric Q' G := ⟨⟨hG.subset, hoG, hG.upward, hG.directed⟩, hG.meets_dense⟩
  have he : genericSubmodel Q' N G = genericSubmodel Q N G := by
    ext x
    rw [mem_genericSubmodel_iff Q' hG'.one_mem, mem_genericSubmodel_iff Q hG.one_mem]
  rw [← he]
  refine PartitionQSet.fast_of_tables (Q := Q') h hpow hP hl ho hC hΩ hG' fun T hTN hf ↦
    hT T hTN ⟨⟨fun r hr r' hr' w _ ↦ hf.table.down r hr r' hr' w (hoT r hr),
      fun r hr w x _ ↦ hf.table.closed r hr w x (hoT r hr),
      fun r hr w _ ↦ hf.table.ext r hr w (hoT r hr)⟩, hf.root⟩

/-- The condition decides the nodes in the table. -/
private def Dec (Q : ForcingPoset M.carrier) (T d : ZFSet.{u}) : Prop :=
  ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair d u ∈ T ∨ ∀ a ∈ Q.P, ZFSet.pair a d ∈ Q.le → ZFSet.pair a u ∉ T

private theorem Dec.iff (h : Dec Q T d) (hr : Q.Le r d) (hT : ZFSet.pair r (nd w) ∈ T) :
    ZFSet.pair d (nd w) ∈ T :=
  (h _ (nd_mem_omega w)).resolve_right fun h ↦ h r hr.mem_left hr hT

/-- The conditions deciding a positive table are dense. -/
private theorem exists_dec (h : TotallyProper M.carrier Q) (hTM : T ∈ M.carrier)
    (hT : PosTable C Ω Q.P Q.le T p w₀) (hr : Q.Le r p) : ∃ d, Q.Le d r ∧ Dec Q T d := by
  have h1 := Q.P_mem
  have h2 := Q.le_mem
  have h3 := omega_mem (M := M.carrier)
  have hp := trans h1 hr.mem_right
  have hD : ZFSet.sep (fun z ↦ ∃ a ∈ Q.P, ∃ u ∈ ZFSet.omega.{u}, z = ZFSet.pair a u ∧
      ZFSet.pair a p ∈ Q.le) T ∈ M.carrier := sep_mem_of_definable (by zfdef) hTM
  have hi {a : ZFSet.{u}} {w : Node} (ha : Q.Le a p) (hw : ZFSet.pair a (nd w) ∈ T) :
      ZFSet.pair a (nd w) ∈ ZFSet.sep (fun z ↦ ∃ a ∈ Q.P, ∃ u ∈ ZFSet.omega.{u},
        z = ZFSet.pair a u ∧ ZFSet.pair a p ∈ Q.le) T :=
    ZFSet.mem_sep.mpr ⟨hw, a, ha.mem_left, _, nd_mem_omega w, rfl, ha⟩
  obtain ⟨d, hd, hs⟩ := h.exists_settles hD hr.mem_left
  refine ⟨d, hd, forall_node.mpr fun w ↦ (hs _ (nd_mem_omega w)).imp ?_ fun hn a ha hle hw ↦
    hn a ha hle (hi (ForcingPoset.Le.trans (poset := Q) hle (hd.trans hr)) hw)⟩
  rintro ⟨a, ha, hda, hz⟩
  obtain ⟨hz, a', -, u, -, he, hle⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hT.down a ha d hd.mem_left w hle hda hz

/-- **Totally proper forcings** have the one-step preservation property for lines. -/
theorem preservesLines_of_totallyProper (h : TotallyProper M.carrier Q) :
    PreservesLines M.carrier Q C Ω B X := by
  intro θ N ℓ A hpow hP hL hC hΩ hB hX hℓ hF p hpN hp T hT w₀ hpos hmeet
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  have hdec {U : ZFSet.{u}} (hU : U ∈ N) : ZFSet.sep (Dec Q U) Q.P ∈ N :=
    sep_mem_model hm hP (by unfold Dec; bdef hne)
  -- A condition in the submodel which decides the tree such that the decided tree meets the line.
  obtain ⟨r, hrN, hr, hrD, hrp, w, s, h0w, -, hon, -, hrw, -, hmw⟩ := join A hF hℓ.steep
    ⟨_, hℓ.idx 0⟩ (preord_poset Q) hP hL hT (ProperIteration.prod_mem_submodel hm hP hω) (hdec hT)
    (fun _ h ↦ h) hp hpN hpos hmeet (posTable_full Q.le_refl fun _ h ↦ h)
    (fun r hr _ ↦ ⟨r, hr, Q.le_refl r hr, ZFSet.pair_mem_prod.mpr ⟨hr, nd_mem_omega _⟩⟩)
    (fun r hr hrp ↦ by
      obtain ⟨d, hd, hd'⟩ := exists_dec h (hm.trans hT) hpos hrp
      exact ⟨d, hd.mem_left, ZFSet.mem_sep.mpr ⟨hd.mem_left, hd'⟩, hd⟩) 0
  have hrD := (ZFSet.mem_sep.mp hrD).2
  obtain ⟨y, hyr, hy⟩ := h θ hm.mem hm.regular hm.large hpow N hm.elem hP hL r hr hrN
  refine ⟨y, ForcingPoset.Le.trans (poset := Q) hyr hrp, ⟨hyr.mem_left, fun D hD hs hden v hv ↦ ?_⟩,
    fun G hG hyG ↦ ⟨fast_of_fullTables A hpow hP hL hC hΩ hG fun U hU hfull ↦ ?_, fun l ↦ ?_⟩⟩
  · obtain ⟨d, hd, hdN, hyd⟩ := hy D hD hs hden
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, v, hv.mem_left, .refl hv.mem_left, hv.trans hyd⟩
  · -- The generic condition is below one which decides the table.
    have h0 : nd.{u} [] ∈ N := A.nat _
    obtain ⟨d, hd, hdN, hyd⟩ := hy _ (sep_mem_model hm (hdec hU)
      (R := fun d ↦ ZFSet.pair d (nd []) ∈ U) (by bdef hne))
      (fun d hd ↦ ZFSet.sep_subset (ZFSet.sep_subset hd)) fun a ha ↦ by
        obtain ⟨a₁, h1, h2⟩ := hfull.root a ha
        have h3 := Q.le_one a₁ h1.mem_left
        obtain ⟨d, hd, hd'⟩ := exists_dec h (hm.trans hU) hfull.table h3
        exact ⟨d, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hd.mem_left, hd'⟩,
          hfull.table.down a₁ h1.mem_left d hd.mem_left [] h3 hd h2⟩, hd.trans h1⟩
    obtain ⟨hd, hd0⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨hdP, hd'⟩ := ZFSet.mem_sep.mp hd
    have hd1 := Q.le_one d hdP
    have hdG : d ∈ G := hG.upward hyG hdP hyd
    obtain ⟨v, -, hv⟩ := hF {w | ZFSet.pair d (nd w) ∈ U}
      (ar_iff.mp (A.ar (R := fun x ↦ ZFSet.pair d x ∈ U) (by bdef hne) fun _ ↦ Iff.rfl))
      ⟨hd0, fun w x hw h ↦ hfull.table.closed d hdP w x hd1 hw h, fun w h hw b hb m ↦ by
        obtain ⟨a, -, ha, x, hx, h'⟩ := hfull.table.ext d hdP w hd1 hw h b hb m
        exact ⟨x, hx, hd'.iff ha h'⟩⟩
    refine ⟨v, fun l ↦ ?_⟩
    obtain ⟨w, hw, h1⟩ := hv l
    exact ⟨w, ⟨d, hdG, hw⟩, h1⟩
  · obtain ⟨u, ⟨a, ha, har, hu⟩, hwu, hl, hou⟩ := hmw l
    obtain ⟨-, -, v, v', hmix, h1, -⟩ := mem_joined.mp hu
    exact ⟨v, ⟨r, hG.upward hyG hr hyr, hrD.iff har h1⟩, h0w.trans hmix.left, hmix.under.1 ▸ hl,
      hon.glue hou hmix.left hmix.under⟩

end TopologyByExample.Forcing.PartitionTight
