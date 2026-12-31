/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import Mathlib.Data.Fintype.Lattice
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending a family without a finite subcover

Well-order the available sets in the transitive model. Accept the set at each
step precisely when the enlarged family still has no finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FiniteCover

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E X J A : ZFSet.{u}}

/-- A maximal family of sets in `E` such that no finitely many cover `X`. -/
structure Maximal (V : Set ZFSet.{u}) [TransitiveModel V] (X E J : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : J ∈ V
  /-- Only available sets are used. -/
  sub : J ⊆ E
  /-- No finite subcover. -/
  avoids : ∀ F ∈ finSubsetsIn V E, F ⊆ J → ∃ x ∈ X, ∀ U ∈ F, x ∉ U
  /-- Every further set gives a finite subcover. -/
  covers : ∀ U ∈ E, U ∉ J → ∃ F ∈ finSubsetsIn V E, F ⊆ J ∧
    ∀ x ∈ X, x ∉ U → ∃ W ∈ F, x ∈ W

/-- A given family without a finite subcover extends to a maximal one. -/
theorem exists_maximal (hX : X ∈ V) (hE : E ∈ V) (ha : A ∈ V) (hs : A ⊆ E)
    (hn : ∀ F ∈ finSubsetsIn V E, F ⊆ A → ∃ x ∈ X, ∀ U ∈ F, x ∉ U) :
    ∃ J, Maximal V X E J ∧ A ⊆ J := by
  obtain ⟨γ, hγ, ho, e, he, hef, hes⟩ := TransitiveModel.choice hE
  have hF := finSubsetsIn_mem hE
  have h2 := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  have h1 := trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  have h0 := trans (omega_mem (M := V)) (zfNat_mem_omega 0)
  let Ok (α r : ZFSet.{u}) : Prop :=
    ∀ F ∈ finSubsetsIn V E, (∀ U ∈ F, U = apply e α ∨ U ∈ A ∨
      ∃ β ∈ α, apply r β = zfNat 1 ∧ apply e β = U) → ∃ x ∈ X, ∀ U ∈ F, x ∉ U
  have hOk : Definable2 V Ok := by zfdef
  obtain ⟨r, hr, hstep⟩ := exists_ord_seq_of_step hγ ho h2 (zfNat_mem_iff.mpr Nat.zero_lt_two)
    (Step := fun α r y ↦ (y = zfNat 1 ∧ Ok α r) ∨ (y = zfNat 0 ∧ ¬ Ok α r))
    (by zfdef [hOk]) fun α _ r _ _ _ ↦ by
      by_cases h : Ok α r
      · exact ⟨_, zfNat_mem_iff.mpr Nat.one_lt_two, .inl ⟨rfl, h⟩⟩
      · exact ⟨_, zfNat_mem_iff.mpr Nat.zero_lt_two, .inr ⟨rfl, h⟩⟩
  obtain ⟨hr, hrf⟩ := (mem_funsIn hγ h2).mp hr
  have hacc (α) (hα : α ∈ γ) : apply r α = zfNat 1 ↔ Ok α r := by
    have he : Ok α (restrict r α) ↔ Ok α r := by
      refine forall₂_congr fun _ _ ↦ imp_congr_left (forall₂_congr fun _ _ ↦
        or_congr_right (or_congr_right (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)))
      rw [apply_restrict (isFunction_of_isFunc hrf)
        ((dom_eq_of_isFunc hrf).symm ▸ ho.isTransitive _ hα hβ) hβ]
    rw [← he]
    rcases hstep α hα with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact iff_of_true h h'
    · exact iff_of_false (fun h1 ↦ absurd (zfNat_injective (h1.symm.trans h)) one_ne_zero) h'
  let J := ZFSet.sep (fun U ↦ U ∈ A ∨ ∃ α ∈ γ, apply r α = zfNat 1 ∧ apply e α = U) E
  have haJ : A ⊆ J := fun _ h ↦ ZFSet.mem_sep.mpr ⟨hs h, .inl h⟩
  refine ⟨J, ⟨sep_mem_of_definable (by zfdef) hE, ZFSet.sep_subset, ?_, ?_⟩, haJ⟩
  · intro F hf hJ
    by_cases h : F ⊆ A
    · exact hn F hf h
    have he : ∀ U : {U // U ∈ F ∧ U ∉ A}, ∃ α ∈ γ, apply r α = zfNat 1 ∧ apply e α = U.val :=
      fun U ↦ (ZFSet.mem_sep.mp (hJ U.property.1)).2.resolve_left U.property.2
    choose i hi hir hie using he
    have : Finite {U // U ∈ F ∧ U ∉ A} :=
      (finite_of_mem_finSubsetsIn hE hf).subset (t := {U | U ∈ F ∧ U ∉ A}) fun _ h ↦ h.1
    have : Nonempty {U // U ∈ F ∧ U ∉ A} := by
      by_contra hempty
      exact h fun U hU ↦ Classical.byContradiction fun h' ↦ hempty ⟨⟨U, hU, h'⟩⟩
    obtain ⟨m, hm⟩ := Finite.exists_max fun U ↦ (i U).rank
    refine (hacc _ (hi m)).mp (hir m) F hf fun U hU ↦ ?_
    by_cases h : U ∈ A
    · exact .inr (.inl h)
    let u := (⟨U, hU, h⟩ : {U // U ∈ F ∧ U ∉ A})
    rcases (ho.mem (hi u)).mem_trichotomous (ho.mem (hi m)) with h | h | h
    · exact .inr (.inr ⟨i u, h, hir u, hie u⟩)
    · exact .inl ((hie u).symm.trans (congrArg (apply e) h))
    · exact ((ZFSet.rank_lt_of_mem h).not_ge (hm _)).elim
  · intro U hU hJ
    obtain ⟨α, hα, he⟩ := hes U hU
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) he
    have h : ¬ Ok α r := fun h ↦ hJ (ZFSet.mem_sep.mpr
      ⟨hU, .inr ⟨α, hα, (hacc _ hα).mpr h, rfl⟩⟩)
    unfold Ok at h
    push Not at h
    obtain ⟨F, hf, hp, h⟩ := h
    let G := F \ {apply e α}
    refine ⟨G, mem_finSubsetsIn_of_subset hE hf (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1),
      fun W hw ↦ ?_, fun x hx h' ↦ ?_⟩
    · obtain ⟨hw, hn⟩ := ZFSet.mem_sdiff.mp hw
      rcases (hp W hw).resolve_left (fun he ↦ hn (ZFSet.mem_singleton.mpr he)) with
        ha | ⟨β, hβ, hr, he⟩
      · exact haJ ha
      · exact ZFSet.mem_sep.mpr ⟨subset_of_mem_finSubsetsIn hE hf hw, .inr
          ⟨β, ho.isTransitive _ hα hβ, hr, he⟩⟩
    · obtain ⟨W, hw, h⟩ := h x hx
      exact ⟨W, ZFSet.mem_sdiff.mpr ⟨hw, fun he ↦ h' (ZFSet.mem_singleton.mp he ▸ h)⟩, h⟩

end TopologyByExample.Forcing.FiniteCover
