/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Absolute
public import TopologyByExample.Forcing.Boolean.ChangeGround.Replay

/-!
# Comparing forcing on the same names

There are two ways to keep using old names. Use the same order in
the larger ground, or include old Boolean labels in the new completion.
In both cases truth values agree exactly under semantic absoluteness
on the paired extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

open CompleteEmbedding

variable {M : Set ZFSet.{u}} [TransitiveModel M] {N : CTM.{u}}
  {P : ForcingPoset M} (h : M ⊆ N.carrier) {p : ZFSet.{u}} {φ : ZFFormula}
  {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M)

section Unchanged

variable (hn : ∀ n, IsName P.P (ρ n))

include hn

theorem groundHom_truthValue_iff :
    P.groundHom h (P.truthValue φ hm) =
      (P.over h).truthValue φ (ρ := ρ) (fun n => h (hm n)) ↔
    ∀ G, IsGeneric (P.over h) G →
      (Realize (genericExtension M P.P G) φ (val G ∘ ρ) ↔
        Realize (genericExtension N.carrier P.P G) φ (val G ∘ ρ)) := by
  have he (G) (hg : IsGeneric (P.over h) G) :
      hg.point (P.groundHom h (P.truthValue φ hm)) ↔
        Realize (genericExtension M P.P G) φ (val G ∘ ρ) :=
    P.point_truthValue φ hm hn hg.ground
  constructor
  · intro hv G hg
    rw [← he _ hg, hv]
    exact (P.over h).point_truthValue φ _ hn hg
  · intro ha
    apply eq_of_point
    intro G hg
    exact (he _ hg).trans ((ha _ hg).trans ((P.over h).point_truthValue φ _ hn hg).symm)

theorem groundHom_truthValue_delta0 (hd : ZFFormula.IsDelta0Formula φ) :
    P.groundHom h (P.truthValue φ hm) =
      (P.over h).truthValue φ (ρ := ρ) (fun n => h (hm n)) := by
  apply (groundHom_truthValue_iff h hm hn).mpr
  intro G _
  exact realize_delta0_iff
    (isTransitiveClass_genericExtension TransitiveModel.trans _ _)
    (isTransitiveClass_genericExtension TransitiveModel.trans _ _)
    (genericExtension_subset_over h P G) hd (fun n => ⟨_, hm n, hn n, rfl⟩)

end Unchanged

section Recompletion

variable (hn : ∀ n, IsName P.booleanPoset.P (ρ n))

include hn

/-- An old name is literally reused on the new Boolean conditions. The
criterion compares the two extensions on the same evaluated arguments. -/
theorem recompletion_truthValue_iff :
    (P.recompletion h).transport (P.booleanPoset.truthValue φ hm) =
      (P.over h).booleanPoset.truthValue φ (ρ := ρ) (fun n => h (hm n)) ↔
    ∀ H, IsGeneric (P.over h).booleanPoset H →
      (Realize (genericExtension M P.positive (H ∩ M)) φ (val H ∘ ρ) ↔
        Realize (genericExtension N.carrier (P.over h).positive H) φ (val H ∘ ρ)) := by
  have he : (P.recompletion h).mapName ∘ ρ = ρ :=
    funext fun n => recompletion_mapName h (hn n)
  have hv := (P.recompletion h).transport_truthValue_iff (φ := φ) hm hn
  have ha : (P.over h).booleanPoset.truthValue φ ((P.recompletion h).mapName_env_mem hm) =
      (P.over h).booleanPoset.truthValue φ (ρ := ρ) (fun n => h (hm n)) := by
    congr 1
  rw [ha] at hv
  rw [hv]
  refine forall_congr' fun H => forall_congr' fun hh => ?_
  have hc : val ((P.recompletion h).preimage H) ∘ ρ = val H ∘ ρ :=
    funext fun n => (recompletion_val h (hn n) H).symm
  rw [hc, recompletion_trace h hh]
  rfl

theorem recompletion_truthValue_delta0 (hd : ZFFormula.IsDelta0Formula φ) :
    (P.recompletion h).transport (P.booleanPoset.truthValue φ hm) =
      (P.over h).booleanPoset.truthValue φ (ρ := ρ) (fun n => h (hm n)) := by
  have he : (P.recompletion h).mapName ∘ ρ = ρ :=
    funext fun n => recompletion_mapName h (hn n)
  exact ((P.recompletion h).transport_truthValue_delta0 hm hn hd).trans (by congr 1)

include hm in
theorem recompletion_forces_delta0 (hd : ZFFormula.IsDelta0Formula φ) (hp : p ∈ P.positive) :
    Forces P.booleanPoset φ p ρ ↔ Forces (P.over h).booleanPoset φ p ρ := by
  have hv := (P.recompletion h).forces_delta0_iff hm hn hd hp
  have he : (P.recompletion h).mapName ∘ ρ = ρ :=
    funext fun n => recompletion_mapName h (hn n)
  rwa [recompletion_apply h hp, he] at hv

end Recompletion

end TopologyByExample.Forcing.ForcingPoset
