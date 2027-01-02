/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Vertical
import TopologyByExample.Forcing.Names.Relation
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Cardinals.Cardinality
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Scheduling small sets of conditions

A single small set of conditions supports all the sections of a given
ground relation, uniformly over all generics. It suffices to place just
these conditions in the fixed part of a temporary forcing. No regularity
assumption on the target cardinal enters the argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {κ η R S F B : ZFSet.{u}}

/-- A reading of the sections using only conditions from S. -/
structure Reads (P : ForcingPoset M.carrier) (η R S F : ZFSet.{u}) : Prop where
  /-- The antichain table is in the model. -/
  mem : F ∈ M.carrier
  /-- Every relevant condition belongs to S. -/
  support : ∀ i ∈ η, ∀ s ∈ rndBinSeqs, apply F (ZFSet.pair i s) ⊆ S
  /-- The same table works for all generics. -/
  read : ∀ G, IsGeneric P G → ∀ i ∈ η, ∀ s, s ∈ sectionCode P G η R i ↔
    s ∈ rndBinSeqs ∧ ∃ p ∈ G, p ∈ apply F (ZFSet.pair i s)

private theorem read_dense {X : ZFSet.{u}} (hB : B ∈ M.carrier) (hs : B ⊆ P.P)
    (hd : P.IsDense B) (hX : X ∈ M.carrier) (hR : R ∈ M.carrier) :
    ∃ F ∈ funsIn M.carrier X (antichainsIn M.carrier P), (∀ x ∈ X, apply F x ⊆ B) ∧
      ∀ x ∈ X, ∀ G, IsGeneric P G →
        (x ∈ P.readRelation G X R ↔ ∃ q ∈ apply F x, q ∈ G) := by
  let pos (x q : ZFSet.{u}) := q ∈ B ∧ ∃ p ∈ P.P, ZFSet.pair p x ∈ R ∧ P.Le q p
  have hP := P.P_mem
  have hle := definable_le P
  have hp : Definable2 M.carrier pos := by unfold pos; zfdef [hle]
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable hX (antichainsIn_mem P)
    (P := fun x A ↦ (∀ p ∈ A, pos x p) ∧
      ∀ p ∈ P.P, pos x p → ∃ q ∈ A, ∃ r ∈ P.P, P.Le r p ∧ P.Le r q)
    (by zfdef [hp, hle]) (by
      intro x hx
      have hm := trans hX hx
      obtain ⟨A, ha, hsub, hmax⟩ := exists_max_antichain_in_subset P
        (S := ZFSet.sep (pos x) P.P) (sep_mem_of_definable (by zfdef [hp]) hP) ZFSet.sep_subset
      exact ⟨A, ha, fun _ hq ↦ (ZFSet.mem_sep.1 (hsub hq)).2, fun p hq ht ↦
        hmax _ (ZFSet.mem_sep.2 ⟨hq, ht⟩)⟩)
  refine ⟨F, (mem_funsIn hX (antichainsIn_mem P)).2 ⟨hF, hFf⟩,
    fun x hx p hq ↦ ((h x hx).1 p hq).1, fun x hx G hG ↦ ?_⟩
  rw [ForcingPoset.mem_readRelation hG.subset]
  constructor
  · rintro ⟨_, p, hpg, hpr⟩
    have hm := apply_mem hF (trans hX hx)
    obtain ⟨r, hr, ⟨q, hq, hrq⟩, _⟩ := hG.meets_definable_denseBelow hpg
      (Q := fun r ↦ ∃ q ∈ apply F x, P.Le r q) (by zfdef [hle]) (by
        intro v hv hvp
        obtain ⟨u, hu, huv⟩ := hd v hv
        obtain ⟨q, hq, r, hr, hru, hrq⟩ :=
          (h x hx).2 u (hs hu) ⟨hu, p, hG.subset hpg, hpr, huv.trans hvp⟩
        exact ⟨r, hr, hru.trans huv, q, hq, hrq⟩)
    exact ⟨q, hq, hG.upward hr hrq.mem_right hrq⟩
  rintro ⟨q, hq, hqg⟩
  obtain ⟨_, p, hp, hpr, hqp⟩ := (h x hx).1 q hq
  exact ⟨hx, p, hG.upward hqg hp hqp, hpr⟩

/-- The fixed set of conditions can be taken from any prescribed dense
subset. Its size is at most the cardinality of the index set times ℵ₀. -/
theorem small_support (hcc : HasCCC M.carrier P) (hB : B ∈ M.carrier) (hs : B ⊆ P.P)
    (hdense : P.IsDense B) (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (hω : ZFSet.omega ∈ κ) (hη : η ∈ κ) (hR : R ∈ M.carrier) :
    ∃ S ∈ M.carrier, S ⊆ B ∧ (∃ μ ∈ κ, HasInjectionIn M.carrier S μ) ∧
      ∃ F, Reads P η R S F := by
  have hηM := trans hκ hη
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hX := prod_mem hηM (rndBinSeqs_mem (M := M.carrier))
  obtain ⟨F, hF, hFB, hev⟩ := read_dense hB hs hdense hX hR
  obtain ⟨hFm, hFf⟩ := (mem_funsIn hX (antichainsIn_mem P)).1 hF
  have hfn := isFunction_of_isFunc hFf
  have hd := dom_eq_of_isFunc hFf
  let S := ZFSet.sUnion (ran F)
  have hS : S ∈ M.carrier := sUnion_mem (ran_mem hFm)
  have hsupport (x) (hx : x ∈ ZFSet.prod η rndBinSeqs) : apply F x ⊆ S := fun _ hp ↦
    ZFSet.mem_sUnion.2 ⟨_, mem_ran.2 ⟨x, pair_apply_mem hfn (hd.symm ▸ hx)⟩, hp⟩
  refine ⟨S, hS, ?_, ?_, F, hFm, fun i hi s hs ↦
    hsupport _ (ZFSet.pair_mem_prod.2 ⟨hi, hs⟩), ?_⟩
  · intro p hp
    obtain ⟨A, hA, hpa⟩ := ZFSet.mem_sUnion.1 hp
    obtain ⟨x, hx⟩ := mem_ran.1 hA
    exact hFB x (ZFSet.pair_mem_prod.1 (hFf.1 hx)).1
      ((apply_eq_of_mem hfn hx).symm ▸ hpa)
  · obtain ⟨μ, hμ, hm, hc, hu, hi⟩ := exists_infinite_cardinal_mem hκ ho
      (union_mem_of_isOrdinal ho hη hω) (fun _ h ↦ ZFSet.mem_union.2 (Or.inr h))
    have hην := hasInjectionIn_trans hηM (union_mem hηM hw) hm
      (hasInjectionIn_of_subset hηM (fun _ h ↦ ZFSet.mem_union.2 (Or.inl h))) hi
    have hωμ := hasInjectionIn_of_subset hw hu
    have hsμ := hasInjectionIn_trans rndBinSeqs_mem hw hm isCountableIn_rndBinSeqs hωμ
    have hXμ := hasInjectionIn_prod_of_bounds hm hc hu hηM rndBinSeqs_mem hην hsμ
    refine ⟨μ, hμ, hasInjectionIn_sUnion_of_indexed_card hm hc hu hX hXμ hFm hfn hd ?_⟩
    intro x hx
    obtain ⟨hA, ha⟩ := (mem_antichainsIn P).1 (apply_mem_codomain hFf hx)
    exact hasInjectionIn_trans hA hw hm (hcc _ hA ha) hωμ
  intro G hG i hi s
  rw [sectionCode, ZFSet.mem_sep]
  refine and_congr_right fun hs ↦ ?_
  have hx := ZFSet.pair_mem_prod.2 ⟨hi, hs⟩
  rw [hev _ hx G hG]
  exact exists_congr fun _ ↦ and_comm

/-- A common suborder of the final and temporary forcings containing a
fixed representative for each designated condition. -/
structure Span (P : ForcingPoset M.carrier) (S : ZFSet.{u}) where
  /-- Common suborder. -/
  D : ForcingPoset M.carrier
  /-- Auxiliary symmetric poset. -/
  T : ForcingPoset M.carrier
  /-- Embedding into the final forcing. -/
  final : CompleteEmbedding D P
  /-- Embedding into the auxiliary one. -/
  temp : CompleteEmbedding D T
  /-- The group action used in the temporary extension. -/
  action : Symmetries T
  /-- A common name for a binary real. -/
  x : ZFSet.{u}
  /-- The name belongs to the ground model. -/
  mem : x ∈ M.carrier
  /-- The name uses only conditions of D. -/
  name : IsName D.P x
  /-- The action on this name is a bit change. -/
  bit : ∀ H, IsGeneric T H →
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (val H (temp.mapName x)) ∧
    ∀ n, ZFSet.IsFunc ZFSet.omega (zfNat 2) (val H ((action.move n).autName (temp.mapName x))) ∧
      Changes (zfNat n) (val H (temp.mapName x))
        (val H ((action.move n).autName (temp.mapName x)))
  /-- One fixed representative for each condition in the small set. -/
  fixed : ∀ p ∈ S, ∃ d ∈ D.P, apply final.fn d = p ∧
    ∀ n, apply (action.move n).fn (apply temp.fn d) = apply temp.fn d

namespace Span

variable (B : Span P S)

/-- A condition fixed in the temporary forcing. -/
def Fixed (d : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, apply (apply B.action.code n) (apply B.temp.fn d) = apply B.temp.fn d

theorem def_fixed : Definable1 M.carrier B.Fixed := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hc := B.action.mem
  have ht := B.temp.fn_mem
  unfold Fixed
  zfdef

theorem representative {p : ZFSet.{u}} (hp : p ∈ S) :
    ∃ d ∈ B.D.P, apply B.final.fn d = p ∧ B.Fixed d := by
  obtain ⟨d, hd, he, hf⟩ := B.fixed _ hp
  refine ⟨d, hd, he, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
  rw [B.action.at_nat]
  exact hf n

/-- The fixed representatives support names for all sections. -/
def bridge (hη : η ∈ M.carrier) (h : Reads P η R S F) : Bridge P η R where
  D := B.D
  T := B.T
  final := B.final
  temp := B.temp
  action := B.action
  x := B.x
  mem := B.mem
  name := B.name
  bit := B.bit
  sections := by
    intro i hi
    have hiM := trans hη hi
    have hFm := h.mem
    have hfn := B.final.fn_mem
    let rel (s d : ZFSet.{u}) := B.Fixed d ∧ apply B.final.fn d ∈ apply F (ZFSet.pair i s)
    have hr : Definable2 M.carrier rel := by unfold rel; zfdef [B.def_fixed]
    obtain ⟨σ, hσ, hn, hv⟩ := exists_name_of_relation (Q := B.D) rndBinSeqs_mem hr
    refine ⟨σ, hσ, hn, fun G hG ↦ ?_, fun H hH n ↦ ?_⟩
    · ext s
      rw [hv _ (B.final.preimage_isGeneric hG), h.read _ hG i hi]
      refine and_congr_right fun hs ↦ ⟨?_, ?_⟩
      · rintro ⟨d, hd, _, hF⟩
        exact ⟨_, hd.2, hF⟩
      rintro ⟨p, hp, hpF⟩
      obtain ⟨d, hd, rfl, hf⟩ := B.representative (h.support i hi s hs hpF)
      exact ⟨d, ⟨hd, hp⟩, hf, hpF⟩
    let π := (B.action.move n).toCompleteEmbedding
    change val H (π.mapName (B.temp.mapName σ)) = val H (B.temp.mapName σ)
    rw [π.val_mapName (B.temp.isName_mapName hn), B.temp.val_mapName hn, B.temp.val_mapName hn]
    ext s
    rw [hv _ (B.temp.preimage_isGeneric (π.preimage_isGeneric hH)),
      hv _ (B.temp.preimage_isGeneric hH)]
    refine and_congr_right fun _ ↦ exists_congr fun d ↦ and_congr_left fun hr ↦ ?_
    have he := hr.1 _ (zfNat_mem_omega n)
    rw [B.action.at_nat] at he
    exact ⟨fun hd ↦ ⟨hd.1, he ▸ hd.2.2⟩, fun hd ↦
      ⟨hd.1, B.temp.apply_mem_P hd.1, he.symm ▸ hd.2⟩⟩

end Span

/-- The horizontal construction needs only cover small sets of conditions. -/
def Supported (P : ForcingPoset M.carrier) (κ B : ZFSet.{u}) : Prop :=
  ∀ S ∈ M.carrier, S ⊆ B → (∃ μ ∈ κ, HasInjectionIn M.carrier S μ) → Nonempty (Span P S)

/-- Small condition sets suffice, even for a singular κ. -/
theorem Supported.scheduled (h : Supported P κ B) (hcc : HasCCC M.carrier P)
    (hB : B ∈ M.carrier) (hs : B ⊆ P.P) (hd : P.IsDense B)
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) (hω : ZFSet.omega ∈ κ) : Scheduled P κ := by
  intro η hη R hR
  obtain ⟨S, hS, hs, hsmall, F, hr⟩ := small_support hcc hB hs hd hκ ho hω hη hR
  obtain ⟨B⟩ := h S hS hs hsmall
  exact ⟨B.bridge (trans hκ hη) hr⟩

assert_standard_axioms Supported.scheduled

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
