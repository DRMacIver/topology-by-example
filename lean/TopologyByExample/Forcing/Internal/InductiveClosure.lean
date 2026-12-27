/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Successor
public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Internal inductive closure with unrestricted arities

A definable rule on a set in a transitive model can take an arbitrary
internal set of premises. Iterate the cumulative rule up to the Hartogs
ordinal of the internal powerset. Two stages agree, giving closure,
while induction over the stages applies to external predicates as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An internal set closed under a rule and admitting induction on its derivations. -/
structure InductiveClosure (V : Set ZFSet.{u}) (I : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : B ∈ V
  /-- The set lies in the specified domain. -/
  sub : B ⊆ I
  /-- Any internal subset may supply the premises of a rule. -/
  step : ∀ C ∈ V, C ⊆ B → ∀ x ∈ I, R C x → x ∈ B
  /-- Induct on the formation of a member, including for external predicates. -/
  ind : ∀ P : ZFSet.{u} → Prop, (∀ C ∈ V, C ⊆ B →
    (∀ y ∈ C, P y) → ∀ x ∈ I, R C x → P x) → ∀ x ∈ B, P x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every internally definable rule admits an internal inductive closure. -/
theorem inductiveClosure (hi : I ∈ V) (hr : Definable2 V R) :
    ∃ B, InductiveClosure V I R B := by
  let Add (f α x : ZFSet.{u}) := ∃ β ∈ α, ∃ D ∈ V, ZFSet.pair β D ∈ f ∧
    ∃ C ∈ V, C ⊆ D ∧ R C x
  have had : Definable3 V Add := by unfold Add; zfdef [hr]
  let Next (α f Y : ZFSet.{u}) := ∀ x ∈ I, x ∈ Y ↔ Add f α x
  have hd : Definable3 V Next := by unfold Next; zfdef [had]
  let κ := cardSuccIn V (powersetIn V I)
  have hk : κ ∈ V := cardSuccIn_mem (powersetIn_mem hi)
  have ho : ZFSet.IsOrdinal κ := isOrdinal_cardSuccIn (powersetIn_mem hi)
  obtain ⟨f, hf, hff, h⟩ := exists_recursion_of_definable hk ho (powersetIn_mem hi)
    ((mem_powersetIn hi).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hd
  have hs (α) (hα : α ∈ κ) := (mem_powersetIn hi).mp (apply_mem_codomain hff hα)
  have he (α) (hα : α ∈ κ) (x) (hx : x ∈ I) : x ∈ apply f α ↔
      ∃ β ∈ α, ∃ C ∈ V, C ⊆ apply f β ∧ R C x := by
    have hαv := trans hk hα
    have hsv := restrict_mem hf hαv
    have ha : Definable1 V (Add (restrict f α) α) := by zfdef [had]
    have he' : Next α (restrict f α) (apply f α) := h α hα
      ⟨_, (mem_powersetIn hi).mpr ⟨sep_mem_of_definable ha hi, ZFSet.sep_subset⟩, fun _ hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩
    refine (he' x hx).trans (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)
    have hβk := ho.isTransitive _ hα hβ
    constructor
    · rintro ⟨D, -, hp, hh⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_restrict.mp hp).1]
      exact hh
    exact fun hh ↦ ⟨_, (hs _ hβk).1, pair_mem_restrict.mpr ⟨pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hβk), hβ⟩, hh⟩
  have mono (α) (hα : α ∈ κ) (β) (hβ : β ∈ α) : apply f β ⊆ apply f α := by
    intro x hx
    have hβk := ho.isTransitive _ hα hβ
    have hxi := (hs _ hβk).2 hx
    obtain ⟨γ, hγ, hh⟩ := (he _ hβk _ hxi).mp hx
    exact (he _ hα _ hxi).mpr ⟨_, (ho.mem hα).isTransitive _ hβ hγ, hh⟩
  have hex : ∃ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply f α = apply f β := by
    by_contra hn
    refine not_hasInjectionIn_cardSuccIn (powersetIn_mem hi)
      ⟨_, hf, isInjection_of_apply_inj hff ?_⟩
    intro α hα β hβ e
    have h₁ := ((ho.mem hα).mem_or_subset (ho.mem hβ)).resolve_left
      fun h ↦ hn ⟨_, hα, _, hβ, h, e⟩
    have h₂ := ((ho.mem hβ).mem_or_subset (ho.mem hα)).resolve_left
      fun h ↦ hn ⟨_, hβ, _, hα, h, e.symm⟩
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ h₂ h, fun h ↦ h₁ h⟩
  obtain ⟨α, hα, β, hβ, hab, e⟩ := hex
  refine ⟨_, (hs _ hα).1, (hs _ hα).2, ?_, ?_⟩
  · intro C hc hsub x hx hr
    rw [e]
    exact (he _ hβ x hx).mpr ⟨_, hab, _, hc, hsub, hr⟩
  intro P hp
  suffices ∀ γ ∈ κ, apply f γ ⊆ apply f α → ∀ x ∈ apply f γ, P x from
    this _ hα (fun _ h ↦ h)
  intro γ
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    intro hγ hsub x hx
    have hxi := (hs _ hγ).2 hx
    obtain ⟨η, hη, C, hc, hcs, hcx⟩ := (he _ hγ _ hxi).mp hx
    have hηs : apply f η ⊆ apply f α := fun _ h ↦ hsub (mono _ hγ _ hη h)
    exact hp C hc (fun _ h ↦ hηs (hcs h))
      (fun _ h ↦ ih _ hη (ho.isTransitive _ hγ hη) hηs _ (hcs h)) _ hxi hcx

end TopologyByExample.Forcing
