/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.FusionSteps
public import TopologyByExample.Forcing.PartitionTight.Wide
public import TopologyByExample.Forcing.SouslinFree.Countable.Chains
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Countable.Requirements

/-!
# Fusion and chains of tests

A finite set of pieces of a condition decides finitely many possible
answers on a row. Take a common refinement on the row to get a test
in the elementary submodel. After the test is hit one can stay in the
submodel while making all answers good.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit IndexedRows
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {θ N J e r L K I H D p d : ZFSet.{u}}

/-- Below `q` it is predense to give an answer weakened from `i`. -/
private def Covers (P le D r i q : ZFSet.{u}) : Prop :=
  ∀ s ∈ P, ZFSet.pair s q ∈ le → ∃ a ∈ P, ∃ j ∈ ZFSet.omega, ZFSet.pair i j ∈ r ∧
    ZFSet.pair a j ∈ D ∧ ∃ t ∈ P, ZFSet.pair t s ∈ le ∧ ZFSet.pair t a ∈ le

/-- Fuse one table requirement at the prescribed level. -/
private theorem Fusing.covers (h : Fusing V Q L K I)
    (he : e ∈ V) (hr : IndexedRows.Transitive r) (hc : Chains ZFSet.omega J e r)
    (hD : D ∈ V) (hd : SetTable J Q e D) (n : ℕ) (hp : p ∈ Q.P)
    (m : ZFSet.{u}) (hm : m ∈ J) :
    ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧ ∃ q ∈ Q.P,
      ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ∧ Covers Q.P Q.le D r i q := by
  let E := ZFSet.sep (fun u ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧
    ∃ a ∈ Q.P, ZFSet.pair a i ∈ D ∧ ZFSet.pair u a ∈ Q.le) Q.P
  have hP := Q.P_mem
  have hl := Q.le_mem
  have hw := omega_mem (M := V)
  obtain ⟨i, _, hie, _⟩ := hd p hp m hm
  have hmV := TransitiveModel.trans (dom_mem he) (mem_dom.mpr ⟨i, hie⟩)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨q, hq, F, hf, hF, hpre⟩ := h.fin E hE ZFSet.sep_subset (fun u hu v hv ↦ by
    obtain ⟨-, i, hi, hie, a, ha, haD, hua⟩ := ZFSet.mem_sep.mp hu
    exact ZFSet.mem_sep.mpr ⟨hv.mem_left, i, hi, hie, a, ha, haD, hv.trans hua⟩)
    p hp (fun u hu ↦ by
      obtain ⟨i, hi, hie, a, ha, hau, haD⟩ := hd u hu.mem_left m hm
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hi, hie, a, ha, haD, Q.le_refl _ ha⟩, hau⟩) n
  have hqP := (h.le n q p hq).mem_left
  have hne : F.Nonempty := by
    obtain ⟨u, hu, _⟩ := hpre q (.refl hqP)
    exact ⟨u, hu⟩
  choose! f hω he' ha using fun u hu ↦ (ZFSet.mem_sep.mp (hF u hu).1).2
  obtain ⟨b, hb, hbest⟩ := hc.finite (f := f) hr hm hf hne fun u hu ↦ ⟨hω u hu, he' u hu⟩
  refine ⟨_, hω b hb, he' b hb, q, hqP, hq, fun s _ hs ↦ ?_⟩
  obtain ⟨u, hu, t, hts, htu⟩ := hpre s hs
  obtain ⟨a, haP, hD', hua⟩ := ha u hu
  exact ⟨a, haP, f u, hω u hu, hbest u hu, hD', t, hts.mem_left, hts, htu.trans hua⟩

/-- Select a condition in the submodel to meet one table. -/
private theorem Fusing.table (h : Fusing V Q L K I) (A : ArithModel V θ N)
    (hP : Q.P ∈ N) (hl : Q.le ∈ N) (hL : L ∈ N) (he : e ∈ N) (hr : r ∈ N)
    (ht : IndexedRows.Transitive r) (hc : Chains ZFSet.omega J e r)
    (hH : ProperPreservation.ClosedUnder r H)
    (hit : ∀ W ∈ N, MeetsSet J e W → ∃ i ∈ W, i ∈ H)
    (hD : D ∈ N) (hd : SetTable J Q e D) (n : ℕ) (hpN : p ∈ N) (hp : p ∈ Q.P) :
    ∃ q ∈ N, ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ∧ IsPredenseBelow Q (choices Q D H) q := by
  have hne := A.nonempty
  have hn := A.nat n
  have hw := A.omega
  let R (i q : ZFSet.{u}) := ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ L ∧ Covers Q.P Q.le D r i q
  let W := ZFSet.sep (fun i ↦ ∃ q ∈ Q.P, R i q) ZFSet.omega
  have hW : W ∈ N := sep_mem_model A.model hw (by unfold R Covers; bdef hne)
  obtain ⟨i, hi, hiH⟩ := hit W hW ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨j, hj, hje, hq⟩ := h.covers (A.model.trans he) ht hc (A.model.trans hD) hd n hp m hm
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hq⟩, hje⟩⟩
  obtain ⟨hiω, b, hb, hR⟩ := ZFSet.mem_sep.mp hi
  have hiN := elemSubmodel_omega_subset A.model.mem A.model.regular A.model.omega
    A.model.elem.2.2 hne hiω
  obtain ⟨q, hq, hq'⟩ := A.model.pick (sep_mem_model A.model hP (R := R i)
    (by unfold R Covers; bdef hne)) ⟨b, ZFSet.mem_sep.mpr ⟨hb, hR⟩⟩
  obtain ⟨_, hqp, hc'⟩ := ZFSet.mem_sep.mp hq'
  refine ⟨q, hq, hqp, fun s hs ↦ ?_⟩
  obtain ⟨a, ha, j, hj, hij, haj, hcompat⟩ := hc' s hs.mem_left hs
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, j, hH i hiω j hj hij hiH, haj⟩, hcompat⟩

/-- Posets with fusion and finitely many pieces preserve chains. -/
theorem Fusing.chainPreserving (h : Fusing V Q L K I)
    (hN : ∀ θ N, ArithModel V θ N → Q.P ∈ N → Q.le ∈ N → d ∈ N →
      L ∈ N ∧ K ∈ N ∧ I ∈ N ∧ ∀ t ∈ I, t ∈ N) :
    ChainPreserving V Q (ZFSet.pair primSet d) := by
  intro J e r H ht hc hH θ N p hθ hθr h1 _ hn hP hl hj he hrd _ hHV hit hpN hp
  obtain ⟨hr, hd⟩ := elemSubmodel_pair_proj_mem hθ hθr hn.2.2 hrd
  obtain ⟨hprim, hd⟩ := elemSubmodel_pair_proj_mem hθ hθr hn.2.2 hd
  have A : ArithModel V θ N := ⟨⟨hθ, hθr, h1, hn⟩, hprim⟩
  obtain ⟨hL, hK, hI, hIN⟩ := hN θ N A hP hl hd
  obtain ⟨B, hb, hcb, hB⟩ := LaverHitting.collect_dense Q hn.1 hn.2.1
  obtain ⟨C, ha, hca, hC⟩ := collect_setTables (Q := Q) hn.1 hn.2.1
    (A.model.trans hj) (A.model.trans he) hHV
  obtain ⟨q, hq, hall⟩ := h.fusion hn.1 (union_mem hb ha)
    (isCountableIn_union hb ha hcb hca) hpN hp (fun E hE n x hx hxp ↦ by
      rcases ZFSet.mem_union.mp hE with hE | hE
      · obtain ⟨D, hD, ⟨_, hd⟩, rfl⟩ := (hB _).mp hE
        exact h.trace A hP hl hL hK hI hIN hD hd n hx hxp
      obtain ⟨D, hD, htab, rfl⟩ := (hC _).mp hE
      exact h.table A hP hl hL he hr ht hc hH hit hD htab n hx hxp)
  exact ⟨q, hq, ⟨hq.mem_left, fun D hD hsub hd ↦ hall _
    (ZFSet.mem_union.mpr (.inl ((hB _).mpr ⟨D, hD, ⟨hsub, hd⟩, rfl⟩)))⟩,
    fun D hD htab ↦ hall _ (ZFSet.mem_union.mpr (.inr ((hC _).mpr ⟨D, hD, htab, rfl⟩)))⟩

open PartitionForcing PartitionForcing.Different ProperIteration

/-- Wide trees preserve chains. -/
theorem supplies_wide_chainPreserving (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (wideSpec M hκ ho) fun N Q ↦
      ChainPreserving N.carrier Q (ZFSet.pair primSet (nodeCode M)) := by
  obtain ⟨a, b, hab⟩ := exists_programs.{u}
  refine BoundedPoset.supplies _ hκ ho fun N hN ↦ ?_
  have h := isCoded (isInjection_nodeCode M) (nodeCode_mem M) hN
  exact (h.fusing hab).chainPreserving fun _ _ A hP hl hJ ↦ wide_mem_submodel A hP hl hJ

end TopologyByExample.Forcing.PartitionTight
