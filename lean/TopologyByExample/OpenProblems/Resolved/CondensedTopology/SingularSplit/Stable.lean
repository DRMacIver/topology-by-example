/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.TwoStep
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Forces.Semantic
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting a ground automorphism through a stable iterand

The carrier and order names need only be invariant up to forced equality.
The name pool is closed under the automorphism and its inverse and the
chosen top name is fixed syntactically. These hypotheses suffice for the
literal action on pairs of conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Successor

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
  {π : PosetAutomorphism P} {p q σ τ f : ZFSet.{u}}

/-- Stability under one automorphism. -/
structure Stable (Q : ForcedPosetData M P) (π : PosetAutomorphism P) : Prop where
  /-- Closure of the name pool. -/
  pool : ∀ σ ∈ Q.B, π.autName σ ∈ Q.B
  /-- Closure in the opposite direction. -/
  inverse : ∀ σ ∈ Q.B, π.symm.autName σ ∈ Q.B
  /-- The distinguished top name is fixed. -/
  top : π.autName Q.qOne = Q.qOne
  /-- Invariance of the carrier. -/
  carrier : ∀ G, IsGeneric P G → val G (π.autName Q.qP) = val G Q.qP
  /-- Invariance of the order. -/
  order : ∀ G, IsGeneric P G → val G (π.autName Q.qLe) = val G Q.qLe

namespace Stable

variable (h : Stable Q π)
include h

theorem mem_iff (hp : p ∈ P.P) (hσ : σ ∈ Q.B) :
    ZFSet.pair p σ ∈ twoStepP M P Q ↔
      ZFSet.pair (apply π.fn p) (π.autName σ) ∈ twoStepP M P Q := by
  have hp' := π.apply_mem_P hp
  have hσ' := π.autName_mem (trans Q.B_mem hσ)
  have hn := π.isName_autName (Q.B_names _ hσ)
  rw [mem_twoStepP, mem_twoStepP, and_iff_right hp, and_iff_right hp',
    and_iff_right hσ, and_iff_right (h.pool _ hσ),
    π.forcesMem_autName_iff hp (Q.B_names _ hσ) Q.Q_P_name,
    forcesMem_iff_forall_generic M P hp' hσ' (π.autName_mem Q.Q_P_mem) hn
      (π.isName_autName Q.Q_P_name),
    forcesMem_iff_forall_generic M P hp' hσ' Q.Q_P_mem hn Q.Q_P_name]
  exact forall_congr' fun G ↦ forall_congr' fun hG ↦ by rw [h.carrier G hG]

theorem moves (hp : ZFSet.pair p σ ∈ twoStepP M P Q) :
    ZFSet.pair (apply π.fn p) (π.autName σ) ∈ twoStepP M P Q :=
  (h.mem_iff (mem_twoStepP.1 hp).1 (mem_twoStepP.1 hp).2.1).1 hp

theorem le_iff (hp : ZFSet.pair p σ ∈ twoStepP M P Q)
    (hq : ZFSet.pair q τ ∈ twoStepP M P Q) :
    (twoStepPoset M P Q).Le (ZFSet.pair p σ) (ZFSet.pair q τ) ↔
      (twoStepPoset M P Q).Le (ZFSet.pair (apply π.fn p) (π.autName σ))
        (ZFSet.pair (apply π.fn q) (π.autName τ)) := by
  obtain ⟨hpp, hs, _⟩ := mem_twoStepP.1 hp
  obtain ⟨hqq, ht, _⟩ := mem_twoStepP.1 hq
  have h1 := Q.B_names _ hs
  have h2 := Q.B_names _ ht
  have h3 := isName_opairName P.one_mem_P h1 h2
  have hm := trans Q.B_mem hs
  have hn := trans Q.B_mem ht
  have hp' := π.apply_mem_P hpp
  rw [twoStepPoset_le_iff, twoStepPoset_le_iff, and_iff_right hp, and_iff_right hq,
    and_iff_right (h.moves hp), and_iff_right (h.moves hq), π.le_iff _ hpp _ hqq,
    π.forcesMem_autName_iff hpp h3 Q.Q_le_name,
    forcesMem_iff_forall_generic M P hp' (π.autName_mem (opairName_mem P.one_mem hm hn))
      (π.autName_mem Q.Q_le_mem) (π.isName_autName h3) (π.isName_autName Q.Q_le_name),
    forcesMem_iff_forall_generic M P hp'
      (opairName_mem P.one_mem (π.autName_mem hm) (π.autName_mem hn))
      Q.Q_le_mem (isName_opairName P.one_mem_P (π.isName_autName h1) (π.isName_autName h2))
      Q.Q_le_name]
  refine and_congr_right fun _ ↦ forall_congr' fun G ↦ forall_congr' fun hG ↦ ?_
  rw [h.order G hG, val_opairName hG.one_mem]
  unfold PosetAutomorphism.autName
  rw [π.toCompleteEmbedding.val_mapName h3, π.toCompleteEmbedding.val_mapName h1,
    π.toCompleteEmbedding.val_mapName h2,
    val_opairName (π.toCompleteEmbedding.preimage_isGeneric hG).one_mem]

omit h in
/-- Relation describing the action on a condition, using its ground function f. -/
def Acts (Q : ForcedPosetData M P) (f v w : ZFSet.{u}) : Prop :=
  ∃ p ∈ P.P, ∃ σ ∈ Q.B, v = ZFSet.pair p σ ∧ ∃ τ ∈ Q.B,
    Translate.Rel P f σ τ ∧ w = ZFSet.pair (apply f p) τ

omit h in
theorem def_acts (Q : ForcedPosetData M P) : Definable3 M.carrier (Acts Q) := by
  have hP := P.P_mem
  have hB := Q.B_mem
  unfold Acts
  zfdef [Translate.def_rel P]

omit h in
/-- The lift, coded as a graph on the two-step forcing. -/
def graph (Q : ForcedPosetData M P) (f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (Acts Q f) (twoStepP M P Q) (twoStepP M P Q)

omit h in
theorem graph_mem (Q : ForcedPosetData M P) (hf : f ∈ M.carrier) :
    graph Q f ∈ M.carrier :=
  pairSep_mem (P := Acts Q f) (by zfdef [def_acts Q]) (twoStepP_mem M P Q) (twoStepP_mem M P Q)

omit h in
theorem def_graph (Q : ForcedPosetData M P) :
    Definable2 M.carrier fun f g ↦ g = graph Q f := by
  let T := twoStepP M P Q
  have hT : T ∈ M.carrier := twoStepP_mem M P Q
  have hd : Definable2 M.carrier fun f g ↦ ∀ z ∈ M.carrier, z ∈ g ↔
      ∃ v ∈ T, ∃ w ∈ T, z = ZFSet.pair v w ∧ Acts Q f v w := by zfdef [def_acts Q]
  refine hd.of_iff fun ρ hρ ↦ ?_
  exact (forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm).trans
    (eq_iff_forall_mem (hρ 1) (graph_mem Q (hρ 0))).symm

theorem entry (hp : ZFSet.pair p σ ∈ twoStepP M P Q) :
    ZFSet.pair (ZFSet.pair p σ) (ZFSet.pair (apply π.fn p) (π.autName σ)) ∈ graph Q π.fn :=
  let ⟨hp', hs, _⟩ := mem_twoStepP.1 hp
  pair_mem_pairSep.2 ⟨hp, h.moves hp, p, hp', σ, hs, rfl, _, h.pool _ hs,
    Translate.exists_rel π.toCompleteEmbedding (trans Q.B_mem hs), rfl⟩

theorem func : ZFSet.IsFunc (twoStepP M P Q) (twoStepP M P Q) (graph Q π.fn) := by
  constructor
  · intro z hz
    obtain ⟨v, hv, w, hw, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hv, hw⟩
  intro v hv
  obtain ⟨p, _, σ, _, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
  refine ⟨_, h.entry hv, fun w hw ↦ ?_⟩
  obtain ⟨_, _, t, _, s, hs, he, u, hu, hr, rfl⟩ := pair_mem_pairSep.1 hw
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  have ht : u = π.autName σ := Translate.unique π.toCompleteEmbedding
    (trans Q.B_mem hs) (trans Q.B_mem hu) hr
  rw [ht]

theorem apply_pair (hp : ZFSet.pair p σ ∈ twoStepP M P Q) :
    apply (graph Q π.fn) (ZFSet.pair p σ) = ZFSet.pair (apply π.fn p) (π.autName σ) :=
  (pair_mem_iff_apply_eq h.func hp).1 (h.entry hp)

/-- The literal action on pairs. -/
def lift (h : Stable Q π) : PosetAutomorphism (twoStepPoset M P Q) where
  fn := graph Q π.fn
  fn_mem := graph_mem Q π.fn_mem
  isBij := by
    refine ⟨⟨h.func, ?_⟩, h.func, ?_⟩
    · intro v hv w hw u _ hvu hwu
      change v ∈ twoStepP M P Q at hv
      change w ∈ twoStepP M P Q at hw
      obtain ⟨p, hp, σ, hs, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
      obtain ⟨q, hq, τ, ht, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hw)
      have he := (apply_eq_of_mem (isFunction_of_isFunc h.func) hvu).trans
        (apply_eq_of_mem (isFunction_of_isFunc h.func) hwu).symm
      rw [h.apply_pair hv, h.apply_pair hw] at he
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.1 he
      have h3 := congrArg (apply π.symm.fn) h1
      have h4 := congrArg π.symm.autName h2
      rw [π.apply_symm_apply hp, π.apply_symm_apply hq] at h3
      rw [π.autName_symm_autName (Q.B_names _ hs), π.autName_symm_autName (Q.B_names _ ht)] at h4
      rw [h3, h4]
    intro w hw
    change w ∈ twoStepP M P Q at hw
    obtain ⟨p, hp, σ, hs, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hw)
    have he := h.mem_iff (π.symm.apply_mem_P hp) (h.inverse _ hs)
    rw [π.apply_apply_symm hp, π.autName_autName_symm (Q.B_names _ hs)] at he
    have ht := h.entry (he.2 hw)
    rw [π.apply_apply_symm hp, π.autName_autName_symm (Q.B_names _ hs)] at ht
    exact ⟨_, he.2 hw, ht⟩
  map_one := by
    have ho : ZFSet.pair P.one Q.qOne ∈ twoStepP M P Q := (twoStepPoset M P Q).one_mem_P
    exact (h.apply_pair ho).trans (by rw [π.map_one, h.top]; rfl)
  le_iff := by
    intro v hv w hw
    change v ∈ twoStepP M P Q at hv
    change w ∈ twoStepP M P Q at hw
    obtain ⟨p, _, σ, _, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
    obtain ⟨q, _, τ, _, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hw)
    rw [h.apply_pair hv, h.apply_pair hw]
    exact h.le_iff hv hw

end Stable

/-- The lifted action and its agreement with the first-coordinate embedding. -/
theorem exists_action (A : Symmetries P) (Q : ForcedPosetData M P)
    (hs : ∀ n, Stable Q (A.move n))
    (ha : ∀ G, ∀ hG : IsGeneric P G, Absorbs A G (Q.eval hG)) :
    ∃ B : Symmetries (twoStepPoset M P Q),
      (∀ n, ∀ p ∈ P.P, apply (B.move n).fn (apply (twoStepFstEmbedding M P Q).fn p) =
        apply (twoStepFstEmbedding M P Q).fn (apply (A.move n).fn p)) ∧
      (∀ n p σ, ZFSet.pair p σ ∈ twoStepP M P Q →
        apply (B.move n).fn (ZFSet.pair p σ) =
          ZFSet.pair (apply (A.move n).fn p) ((A.move n).autName σ)) := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hcode := A.mem
  have hd : Definable2 M.carrier fun n g ↦ g = Stable.graph Q (apply A.code n) := by
    zfdef [Stable.def_graph Q]
  obtain ⟨c, hc, _, _, hv⟩ := mkFuncIn_mem hw
    (fun _ hn ↦ Stable.graph_mem Q (apply_mem hcode (trans hw hn))) hd
  refine ⟨⟨fun n ↦ (hs n).lift, c, hc, ?_, ?_⟩, ?_, ?_⟩
  · intro n
    rw [hv _ (zfNat_mem_omega n), A.at_nat]
    rfl
  · intro v hv
    change v ∈ twoStepP M P Q at hv
    obtain ⟨p, _, σ, _, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.sep_subset hv)
    obtain ⟨q, hq, he⟩ := lower A Q ha hv fun n ↦ (hs n).moves hv
    refine ⟨q, hq, ?_⟩
    filter_upwards [he] with n hn
    change (twoStepPoset M P Q).Le q (apply (Stable.graph Q (A.move n).fn) _)
    rwa [(hs n).apply_pair hv]
  · intro n p hp
    change apply (Stable.graph Q (A.move n).fn) _ = _
    rw [twoStepFstEmbedding_apply hp, (hs n).apply_pair (pair_one_mem_twoStepP hp),
      (hs n).top, twoStepFstEmbedding_apply ((A.move n).apply_mem_P hp)]
  exact fun n _ _ hp ↦ (hs n).apply_pair hp

assert_standard_axioms exists_action

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Successor
