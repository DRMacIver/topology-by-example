/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable unions given by a definable relation

A union of countably many countable sets given by a definable relation of a transitive model is
countable in the model (`isCountableIn_biUnion`), and so is a set which is covered by countably many
countable sets of this kind (`isCountableIn_of_cover`). A set is countable if a definable relation
gives each of its members a member of a countable set, and no two members the same one
(`isCountableIn_of_injective`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A union of countably many countable sets given by a definable relation is countable. -/
theorem isCountableIn_biUnion {A E : ZFSet.{u}} (hA : A ∈ M) (hE : E ∈ M)
    (hAc : IsCountableIn M A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ x ∈ A, IsCountableIn M (ZFSet.sep (R x) E)) :
    IsCountableIn M (ZFSet.sep (fun e ↦ ∃ x ∈ A, R x e) E) := by
  have hpE := powersetIn_mem (M := M) hE
  let S (x B : ZFSet.{u}) : Prop := B ⊆ E ∧ ∀ e ∈ E, e ∈ B ↔ R x e
  have hS : Definable2 M S := by zfdef [hR]
  have hSe {x B : ZFSet.{u}} (h : S x B) : B = ZFSet.sep (R x) E := by
    ext e
    rw [ZFSet.mem_sep]
    exact ⟨fun he ↦ ⟨h.1 he, (h.2 e (h.1 he)).mp he⟩, fun he ↦ (h.2 e he.1).mpr he.2⟩
  have hSs (x : ZFSet.{u}) : S x (ZFSet.sep (R x) E) :=
    ⟨ZFSet.sep_subset, fun e he ↦ by simp [ZFSet.mem_sep, he]⟩
  let F := ZFSet.sep (fun B ↦ ∃ x ∈ A, S x B) (powersetIn M E)
  have hF : F ∈ M := sep_mem_of_definable (by zfdef [hS]) hpE
  have hmem (x : ZFSet.{u}) (hx : x ∈ A) : ZFSet.sep (R x) E ∈ F :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hE).mpr ⟨have hxM := trans hA hx
      sep_mem_of_definable (by zfdef [hR]) hE, ZFSet.sep_subset⟩,
      x, hx, hSs x⟩
  have hFc : IsCountableIn M F := by
    refine isCountableIn_of_hasSurjectionIn hF hA ⟨ZFSet.pairSep S A F, pairSep_mem hS hA hF,
      ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨ZFSet.sep (R x) E, ?_, fun B hB ↦ ?_⟩⟩, fun B hB ↦ ?_⟩ hAc
    · obtain ⟨x, hx, B, hB, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hB⟩
    · exact ZFSet.mem_pairSep.mpr ⟨x, hx, _, hmem x hx, rfl, hSs x⟩
    · obtain ⟨x', -, B', -, he, hB'⟩ := ZFSet.mem_pairSep.mp hB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hSe hB'
    · obtain ⟨-, x, hx, hB'⟩ := ZFSet.mem_sep.mp hB
      exact ⟨x, hx, ZFSet.mem_pairSep.mpr ⟨x, hx, B, hB, rfl, hB'⟩⟩
  have hU : ZFSet.sep (fun e ↦ ∃ x ∈ A, R x e) E = ZFSet.sUnion F := by
    ext e
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨he, x, hx, h⟩
      exact ⟨_, hmem x hx, ZFSet.mem_sep.mpr ⟨he, h⟩⟩
    · rintro ⟨B, hB, he⟩
      obtain ⟨-, x, hx, hB'⟩ := ZFSet.mem_sep.mp hB
      rw [hSe hB'] at he
      exact ⟨(ZFSet.mem_sep.mp he).1, x, hx, (ZFSet.mem_sep.mp he).2⟩
  rw [hU]
  refine isCountableIn_sUnion_of_isCountableIn hF hFc fun B hB ↦ ?_
  obtain ⟨-, x, hx, hB'⟩ := ZFSet.mem_sep.mp hB
  exact hSe hB' ▸ h x hx

/-- A set covered by countably many countable sets given by a definable relation is countable. -/
theorem isCountableIn_of_cover {A E : ZFSet.{u}} (hA : A ∈ M) (hE : E ∈ M)
    (hAc : IsCountableIn M A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ x ∈ A, IsCountableIn M (ZFSet.sep (R x) E)) (hc : ∀ e ∈ E, ∃ x ∈ A, R x e) :
    IsCountableIn M E := by
  have he : ZFSet.sep (fun e ↦ ∃ x ∈ A, R x e) E = E :=
    ZFSet.ext fun e ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun h ↦ ZFSet.mem_sep.mpr ⟨h, hc e h⟩⟩
  exact he ▸ isCountableIn_biUnion hA hE hAc hR h

/-- A set is countable if each of its members is related to a member of a countable set, and no
two different members are related to the same one. -/
theorem isCountableIn_of_injective {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M)
    (hBc : IsCountableIn M B) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ a ∈ A, ∃ b ∈ B, R b a) (hi : ∀ b ∈ B, ∀ a ∈ A, ∀ a' ∈ A, R b a → R b a' → a = a') :
    IsCountableIn M A := by
  refine isCountableIn_of_cover hB hA hBc hR (fun b hb ↦ ?_) h
  have hbM := trans hB hb
  have hX : ZFSet.sep (R b) A ∈ M := sep_mem_of_definable (by zfdef [hR]) hA
  refine isCountableIn_of_isFiniteIn hX (isFiniteIn_of_finite hX
    (Set.Subsingleton.finite fun a ha a' ha' ↦ ?_))
  have h1 := ZFSet.mem_sep.mp ha
  have h2 := ZFSet.mem_sep.mp ha'
  exact hi b hb a h1.1 a' h2.1 h1.2 h2.2

end TopologyByExample.Forcing
