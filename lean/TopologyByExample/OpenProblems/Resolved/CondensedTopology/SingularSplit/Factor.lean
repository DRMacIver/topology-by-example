/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Codes
public import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# A forcing factor with compact promises

Conditions give finitely many cylinders to include and finitely many
compact promises to exclude, at specified positions. The order permits
a promise to be replaced by a larger one. In particular a single promise
can absorb an entire tail of translates of an earlier one.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor

open Forcing Forcing.TransitiveModel Forcing.OpenSplit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X a E b D i x : ZFSet.{u}}

/-- The point x is protected by one of the promises at position i. -/
def Keeps (X E i x : ZFSet.{u}) : Prop :=
  ∃ F ∈ X, ZFSet.pair i F ∈ E ∧ x ∈ F

/-- All protected points are outside the indicated basic opens. -/
def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (X a E : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ x ∈ cantorRealsIn V, Keeps X E i x → ¬ Covered a i x

/-- The conditions on a single label. -/
def conditions (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (Valid V X) (sepA V) (sepB V X)

/-- Both the inclusions of cylinders and the exclusions of points persist. -/
def Stronger (V : Set ZFSet.{u}) [TransitiveModel V] (X p q : ZFSet.{u}) : Prop :=
  ∃ a ∈ sepA V, ∃ E ∈ sepB V X, ∃ b ∈ sepA V, ∃ D ∈ sepB V X,
    p = ZFSet.pair a E ∧ q = ZFSet.pair b D ∧ b ⊆ a ∧
    ∀ i ∈ ZFSet.omega, ∀ x ∈ cantorRealsIn V, Keeps X D i x → Keeps X E i x

theorem def_keeps (hX : X ∈ V) : Definable3 V (Keeps X) := by
  unfold Keeps
  zfdef

theorem mem_conditions :
    ZFSet.pair a E ∈ conditions V X ↔ a ∈ sepA V ∧ E ∈ sepB V X ∧ Valid V X a E :=
  pair_mem_pairSep

theorem conditions_mem (hX : X ∈ V) : conditions V X ∈ V := by
  have hω : ZFSet.omega ∈ V := omega_mem
  have hC : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hs : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  refine pairSep_mem ?_ sepA_mem (sepB_mem hX)
  unfold Valid Covered
  zfdef [def_keeps hX]

theorem def_stronger (hX : X ∈ V) : Definable2 V (Stronger V X) := by
  have hω : ZFSet.omega ∈ V := omega_mem
  have hC : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hA : sepA V ∈ V := sepA_mem
  have hB := sepB_mem hX
  unfold Stronger
  zfdef [def_keeps hX]

theorem top_mem (hX : X ∈ V) : ZFSet.pair ∅ ∅ ∈ conditions V X :=
  mem_conditions.2 ⟨empty_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem),
    empty_mem_finSubsetsIn (prod_mem omega_mem hX), fun _ _ _ _ ↦ by
      rintro ⟨_, _, h, _⟩
      exact (ZFSet.notMem_empty _ h).elim⟩

/-- The compact-promise preorder over V for the family X. -/
def poset (hX : X ∈ V) : ForcingPoset V :=
  ForcingPoset.ofRelation (conditions_mem hX) (top_mem hX) (def_stronger hX)
    (by
      intro p hp
      obtain ⟨a, ha, E, hE, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
      exact ⟨a, ha, E, hE, a, ha, E, hE, rfl, rfl, fun _ h ↦ h, fun _ _ _ _ h ↦ h⟩)
    (by
      rintro _ _ _ _ _ _ ⟨a, ha, E, hE, b, _, D, _, rfl, rfl, hab, hED⟩
        ⟨b', _, D', _, c, hc, F, hF, he, rfl, hbc, hDF⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      exact ⟨a, ha, E, hE, c, hc, F, hF, rfl, rfl, fun _ h ↦ hab (hbc h),
        fun i hi x hx h ↦ hED i hi x hx (hDF i hi x hx h)⟩)
    (by
      intro p hp
      obtain ⟨a, ha, E, hE, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
      obtain ⟨he, hd, _⟩ := mem_conditions.1 (top_mem hX)
      refine ⟨a, ha, E, hE, ∅, he, ∅, hd, rfl, rfl, ZFSet.empty_subset _, ?_⟩
      rintro _ _ _ _ ⟨_, _, h, _⟩
      exact (ZFSet.notMem_empty _ h).elim)

theorem le_iff {hX : X ∈ V} :
    (poset hX).Le (ZFSet.pair a E) (ZFSet.pair b D) ↔
      ZFSet.pair a E ∈ conditions V X ∧ ZFSet.pair b D ∈ conditions V X ∧ b ⊆ a ∧
      ∀ i ∈ ZFSet.omega, ∀ x ∈ cantorRealsIn V, Keeps X D i x → Keeps X E i x := by
  refine ForcingPoset.mem_relation.trans ?_
  constructor
  · rintro ⟨hp, hq, _, _, _, _, _, _, _, _, he, hf, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hf
    exact ⟨hp, hq, h⟩
  rintro ⟨hp, hq, h⟩
  obtain ⟨ha, hE, _⟩ := mem_conditions.1 hp
  obtain ⟨hb, hD, _⟩ := mem_conditions.1 hq
  exact ⟨hp, hq, a, ha, E, hE, b, hb, D, hD, rfl, rfl, h⟩

theorem Keeps.mono (h : Keeps X E i x) (hs : E ⊆ D) : Keeps X D i x :=
  let ⟨F, hf, hi, hx⟩ := h
  ⟨F, hf, hs hi, hx⟩

theorem le_of_subset {hX : X ∈ V} (hp : ZFSet.pair a E ∈ conditions V X)
    (hq : ZFSet.pair b D ∈ conditions V X) (ha : b ⊆ a) (hd : D ⊆ E) :
    (poset hX).Le (ZFSet.pair a E) (ZFSet.pair b D) :=
  le_iff.2 ⟨hp, hq, ha, fun _ _ _ _ h ↦ h.mono hd⟩

/-- The clopen lists alone are a countable coloring into centered classes,
even when X contains arbitrary sets of points. -/
theorem centred (hX : X ∈ V) : IsSigmaCentredIn V (poset hX) := by
  have hA : sepA V ∈ V := sepA_mem
  have hB := sepB_mem hX
  have hY := prod_mem (M := V) omega_mem hX
  have hc : IsCountableIn V (sepA V) :=
    isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
      (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)
  refine isSigmaCentredIn_of_stems hA hc
    (R := fun a p ↦ ∃ E ∈ sepB V X, p = ZFSet.pair a E)
    (by zfdef) (fun p hp ↦ ?_) fun a ha F hF h ↦ ?_
  · obtain ⟨a, ha, E, hE, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
    exact ⟨a, ha, E, hE, rfl⟩
  obtain ⟨hsub, hf⟩ := (mem_finSubsetsIn_iff (poset hX).P_mem).1 hF
  let S (p : ZFSet.{u}) := {z | ∃ D, p = ZFSet.pair a D ∧ z ∈ D}
  have hs : (⋃ p ∈ {p | p ∈ F}, S p).Finite := by
    refine hf.biUnion fun p hp ↦ ?_
    obtain ⟨E, hE, rfl⟩ := h p hp
    refine (finite_of_mem_finSubsetsIn hY hE).subset ?_
    rintro z ⟨D, he, hz⟩
    exact (ZFSet.pair_inj.1 he).2.symm ▸ hz
  obtain ⟨E, hE, he⟩ := exists_mem_finSubsetsIn hY hs (by
    intro z hz
    obtain ⟨p, hp, D, rfl, hz⟩ := Set.mem_iUnion₂.1 hz
    exact subset_of_mem_finSubsetsIn hY (mem_conditions.1 (hsub hp)).2.1 hz)
  have hp : ZFSet.pair a E ∈ conditions V X := by
    refine mem_conditions.2 ⟨ha, hE, ?_⟩
    rintro i hi x hx ⟨K, hk, hK, hxK⟩
    obtain ⟨p, hp, D, rfl, hD⟩ := Set.mem_iUnion₂.1 ((he _).1 hK)
    exact (mem_conditions.1 (hsub hp)).2.2 i hi x hx ⟨K, hk, hD, hxK⟩
  refine ⟨_, hp, fun p hq ↦ ?_⟩
  obtain ⟨D, _, rfl⟩ := h p hq
  exact le_of_subset hp (hsub hq) (fun _ hz ↦ hz)
    (fun z hz ↦ (he z).2 (Set.mem_biUnion hq ⟨D, rfl, hz⟩))

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor
