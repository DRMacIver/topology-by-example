/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.FreeQSet.Common

/-!
# Blocking a family of stems outside the designated reals

If the excluded reals are confined to a designated set, a reflection property
of that set allows us to meet requirements involving external promises.
Only the family of stems and the current stem enter the reflection property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

/-- Matching conditions of the separation orders have identical stems. -/
def MatchQ (_V _W : Set ZFSet.{u}) (e e' p q : ZFSet.{u}) : Prop :=
  FarRelationRows.fst (apply e p) = FarRelationRows.fst (apply e' q)

/-- A family admitting a finite blocker outside each countable set also has
a blocker outside the designated set. -/
def NoBlockers (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ sepA V → ∀ a ∈ sepA V,
    (∀ Z ∈ V, IsCountableIn V Z → ∃ E ∈ sepB V (cantorRealsIn V \ Z),
      NoConflict a E ∧ ∀ d ∈ D, ¬ NoConflict d E) →
    ∃ E ∈ sepB V (cantorRealsIn V \ U), NoConflict a E ∧ ∀ d ∈ D, ¬ NoConflict d E

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U Y a D E : ZFSet.{u}}

/-- If every allowed list of promises can be met, the same holds for each
finite list of external reals compatible with the starting stem. -/
theorem NoBlockers.external (hn : NoBlockers V U) (hu : U ∈ V) (hY : Y ∈ V)
    (hs : cantorRealsIn V \ U ⊆ Y) (hd : D ∈ V) (hD : D ⊆ sepA V) (ha : a ∈ sepA V)
    (hdense : ∀ F ∈ sepB V Y, NoConflict a F → ∃ d ∈ D, NoConflict d F)
    (hefin : Set.Finite {p | p ∈ E})
    (hsub : ∀ p ∈ E, ∃ n ∈ ZFSet.omega, ∃ x,
      ZFSet.IsFunc ZFSet.omega (zfNat 2) x ∧ x ∉ V ∧ p = ZFSet.pair n x)
    (haE : NoConflict a E) : ∃ d ∈ D, NoConflict d E := by
  by_contra! hDE
  have hb (Z) (hz : Z ∈ V) (hZ : IsCountableIn V Z) :
      ∃ F ∈ sepB V (cantorRealsIn V \ Z), NoConflict a F ∧ ∀ d ∈ D, ¬ NoConflict d F := by
    refine reflect hD hd ha hz hZ hefin (fun p hp ↦ ?_) haE hDE
    obtain ⟨n, hω, x, hx, hxv, he⟩ := hsub p hp
    exact ⟨n, hω, x, hx, fun hxz ↦ hxv (trans hz hxz), he⟩
  obtain ⟨F, hF, hc, hblock⟩ := hn D hd hD a ha hb
  obtain ⟨hf, hfin⟩ :=
    (mem_finSubsetsIn_iff (prod_mem omega_mem (sdiff_mem cantorRealsIn_mem hu))).mp hF
  have hFY : F ∈ sepB V Y := by
    refine (mem_finSubsetsIn_iff (prod_mem omega_mem hY)).mpr ⟨fun p hp ↦ ?_, hfin⟩
    obtain ⟨n, hω, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hω, hs hx⟩
  obtain ⟨d, hd, h⟩ := hdense F hFY hc
  exact hblock d hd h

end TopologyByExample.Forcing.FreeQSet
