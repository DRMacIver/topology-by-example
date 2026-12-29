/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Formula
public import TopologyByExample.Forcing.ThinSets.Reflect
public import TopologyByExample.Forcing.ThinSets.Small
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.ThinSets.Generic

/-!
# Forcing a thin set for a guessed family

A single guess recovers the whole relation on the fixed index set, as well
as enough information to reflect all the hypotheses. One small-condition
totally proper poset adds an uncountable thin set, which stays uncountable
and thin in any larger model with the same first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel CompactPoints
open PartitionForcing (not_isCountableIn_of_aleph1_eq)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X R C : ZFSet.{u}}

/-- An uncountable thin set stays uncountable and thin if `ω₁` is preserved. -/
theorem HasThinSet.mono (h : HasThinSet V X R) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (hX : X ∈ V) : HasThinSet W X R := by
  obtain ⟨b, hb, hu, ht⟩ := h
  obtain ⟨hb, hs⟩ := (mem_powersetIn hX).mp hb
  refine ⟨_, (mem_powersetIn (hVW hX)).mpr ⟨hVW hb, hs⟩,
    not_isCountableIn_of_aleph1_eq hVW h1 hb hu, ?_⟩
  rwa [finSubsetsIn_eq_of_subset hVW hX]

/-- Every row is orthogonal to the ideal, so a set orthogonal to all old
orthogonal sets is thin. -/
theorem hasThinSet_of_orthogonal {b : ZFSet.{u}} (hVW : V ⊆ W)
    (hX : X ∈ V) (hR : R ∈ V) (hb : b ∈ W) (hbs : b ⊆ X) (hc : ¬ IsCountableIn W b)
    (h : ∀ A ∈ V, A ⊆ X → (∀ a ∈ ideal V X R, a ∩ A ∈ finSubsetsIn V X) →
      b ∩ A ∈ finSubsetsIn V X) : HasThinSet W X R := by
  refine ⟨_, (mem_powersetIn (hVW hX)).mpr ⟨hb, hbs⟩, hc, ?_⟩
  rw [finSubsetsIn_eq_of_subset hVW hX]
  intro i hi
  let A := ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ R) X
  have him := trans hX hi
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hX
  refine ⟨_, h A hA ZFSet.sep_subset (fun a ha ↦ ?_), fun x hx hr ↦
    ZFSet.mem_inter.mpr ⟨hx, ZFSet.mem_sep.mpr ⟨hbs hx, hr⟩⟩⟩
  obtain ⟨t, ht, h⟩ := ((mem_ideal hX).mp ha).2.2.2 _ hi
  exact mem_finSubsetsIn_of_subset hX ht fun x hx ↦ h _ (ZFSet.mem_inter.mp hx).1
    (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hx).2).2

/-- Use the ideal of countable thin sets. Every row is
orthogonal to the ideal, so the generic union meets it finitely. -/
theorem Admits.hasThinSet_of_generic {N : CTM.{u}} (h : Admits N.carrier X R)
    (hX : X ∈ N.carrier) (hR : R ∈ N.carrier) (hs : X ⊆ realsIn N.carrier)
    (hi : HasBijectionIn N.carrier (aleph1In N.carrier) X) {H : Set ZFSet.{u}}
    (hH : IsGeneric (isPIdeal hX hR h.upper).poset H) :
    HasThinSet (N.extend _ hH).carrier X R := by
  let S := isPIdeal hX hR h.upper
  obtain ⟨e, he, hei, -⟩ := hi
  have hu : ¬ IsCountableIn N.carrier X := fun hc ↦ not_isCountableIn_aleph1In
    (hasInjectionIn_trans aleph1In_mem hX omega_mem ⟨e, he, hei⟩ hc)
  obtain ⟨b, hb, hbs, hc, h⟩ := S.exists_uncountable
    (fun _ hx ↦ PartitionForcing.real_mem_heredCardLtIn (hs hx)) hu (h.orthogonal hX) hH
  have hNW : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  exact hasThinSet_of_orthogonal hNW hX hR hb hbs hc fun _ hA _ ↦ h _ hA

/-- Under CH this order is small, totally proper and satisfies the isomorphism condition. -/
theorem Admits.exists_step {N : CTM.{u}} (h : Admits N.carrier X R)
    (hCH : CHIn N.carrier) (hX : X ∈ N.carrier) (hR : R ∈ N.carrier)
    (hs : X ⊆ realsIn N.carrier) (hi : HasBijectionIn N.carrier (aleph1In N.carrier) X) :
    ∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), HasThinSet (N.extend Q hH).carrier X R :=
  ⟨_, (isPIdeal hX hR h.upper).goodPoset hCH hs,
    fun _ hH ↦ h.hasThinSet_of_generic hX hR hs hi hH⟩

/-- Record a given relation and witnesses for its countable tests in a single
binary relation. Any model with the trace can perform the forcing step. -/
theorem Admits.exists_guess (h : Admits W X R) (hX : X ∈ W) (hR : R ∈ W)
    (hr : R ⊆ ZFSet.prod X X) :
    ∃ T ∈ W, T ⊆ ZFSet.prod (realsIn W) (realsIn W) ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], V ⊆ W → aleph1In W = aleph1In V →
      X ∈ V → X ⊆ realsIn V → HasBijectionIn V (aleph1In V) X →
      ∀ C ∈ V, (∀ z, z ∈ C ↔ z ∈ T ∧ z ∈ V) → relOf (realsIn V) C = R ∧ Admits V X R := by
  obtain ⟨H, hH, ha⟩ := h.exists_record hX hR
  refine ⟨_, codeRel_mem hR hH (empty_mem W), codeRel_subset, ?_⟩
  intro V _ hVW h1 hx hs hi C hC hc
  have he : relOf (realsIn V) C = R := by
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact (mem_restrict_codeRel hVW hc ha hb).1.mp hz
    · intro hz
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hr hz)
      exact (mem_restrict_codeRel hVW hc (hs ha) (hs hb)).1.mpr hz
  have hrV : R ∈ V := he ▸ relOf_mem hC
  exact ⟨he, ha V hVW h1 hx hrV (fun _ hy ↦ PartitionForcing.real_mem_heredCardLtIn (hs hy)) hi _
    (famOf_mem hC) fun _ hu _ hy ↦ (mem_restrict_codeRel hVW hc hu (hs hy)).2.1⟩

end TopologyByExample.Forcing.ThinSets
