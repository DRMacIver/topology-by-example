/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Definability.InductiveClosure
import TopologyByExample.Forcing.Definability.Choice

/-!
# Inductive closures with chosen derivations

An inductive closure inside a transitive model can be equipped with a function of the model which
assigns to every member the premises of its last inference, together with a function to the
ordinals which decreases along the premises. Thus induction is available also for predicates
outside the model. A submodel containing the choice of premises can follow the derivations, even
when it does not contain the predicate being proved.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A set closed under a rule with a chosen well-founded system of derivations. -/
structure RankedClosure (V : Set ZFSet.{u}) (I : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (B g ρ : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : B ∈ V
  /-- The set lies in the specified domain. -/
  sub : B ⊆ I
  /-- Any internal subset may supply the premises of a rule. -/
  step : ∀ C ∈ V, C ⊆ B → ∀ x ∈ I, R C x → x ∈ B
  /-- The choice of derivations belongs to the model. -/
  graph : g ∈ V
  /-- The ranks belong to the model. -/
  rank_mem : ρ ∈ V
  /-- The premises chosen for a member. -/
  premises : ∀ x ∈ B, apply g x ⊆ B ∧ R (apply g x) x
  /-- The ranks decrease along the chosen derivations. -/
  rank : ∀ x ∈ B, ∀ y ∈ apply g x, apply ρ y ∈ apply ρ x

/-- Induction along premises with decreasing ranks, for arbitrary external predicates. -/
theorem induction_of_rank {B g ρ : ZFSet.{u}} (hs : ∀ x ∈ B, apply g x ⊆ B)
    (hr : ∀ x ∈ B, ∀ y ∈ apply g x, apply ρ y ∈ apply ρ x) (P : ZFSet.{u} → Prop)
    (h : ∀ x ∈ B, (∀ y ∈ apply g x, P y) → P x) : ∀ x ∈ B, P x := by
  suffices ∀ α x, x ∈ B → apply ρ x = α → P x from fun x hx ↦ this _ x hx rfl
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    rintro x hx rfl
    exact h x hx fun y hy ↦ ih _ (hr x hx y hy) y (hs x hx hy) rfl

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every definable rule has a closure with a well-founded choice of derivations in the model. -/
theorem exists_rankedClosure (hi : I ∈ V) (hr : Definable2 V R) :
    ∃ B g ρ, RankedClosure V I R B g ρ := by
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
  -- the first stage where a member appears, and the premises chosen there
  have hle (β) (hβ : β ∈ κ) (γ) (hγ : γ ∈ κ) (x) (hx : x ∈ apply f β)
      (hmin : ∀ δ ∈ γ, x ∉ apply f δ) : γ ⊆ β :=
    ((ho.mem hβ).mem_or_subset (ho.mem hγ)).elim (fun h ↦ (hmin _ h hx).elim) id
  obtain ⟨ρ, hρ, hρf, hρv⟩ := exists_selector_of_definable (hs _ hα).1 hk
    (P := fun x γ ↦ x ∈ apply f γ ∧ ∀ δ ∈ γ, x ∉ apply f δ) (by zfdef) fun x hx ↦ by
      have hx' : ∃ γ, γ ∈ κ ∧ x ∈ apply f γ := ⟨α, hα, hx⟩
      obtain ⟨γ, ⟨hγ, hxγ⟩, hmin⟩ := ZFSet.mem_wf.has_min {γ | γ ∈ κ ∧ x ∈ apply f γ} hx'
      exact ⟨γ, hγ, hxγ, fun δ hδ hm ↦ hmin δ ⟨ho.isTransitive _ hγ hδ, hm⟩ hδ⟩
  obtain ⟨g, hg, hgf, hgP⟩ := exists_selector_of_definable (hs _ hα).1 (powersetIn_mem hi)
    (P := fun x C ↦ ∃ β ∈ apply ρ x, C ⊆ apply f β ∧ R C x) (by zfdef [hr]) fun x hx ↦ by
      have hγ := apply_mem_codomain hρf hx
      obtain ⟨β, hβ, C, hC, hCs, hCx⟩ :=
        (he _ hγ _ ((hs _ hα).2 hx)).mp (hρv x hx).1
      exact ⟨C, (mem_powersetIn hi).mpr
        ⟨hC, hCs.trans (hs _ (ho.isTransitive _ hγ hβ)).2⟩, β, hβ, hCs, hCx⟩
  have hsub (x) (hx : x ∈ apply f α) (β) (hβ : β ∈ apply ρ x) : apply f β ⊆ apply f α :=
    mono _ hα _ (hle α hα _ (apply_mem_codomain hρf hx) x hx (hρv x hx).2 hβ)
  refine ⟨apply f α, g, ρ, (hs _ hα).1, (hs _ hα).2, ?_, hg, hρ, fun x hx ↦ ?_,
    fun x hx y hy ↦ ?_⟩
  · intro C hc hsub x hx hr
    rw [e]
    exact (he _ hβ x hx).mpr ⟨_, hab, _, hc, hsub, hr⟩
  · obtain ⟨β, hβ, hC, hR⟩ := hgP x hx
    exact ⟨hC.trans (hsub x hx β hβ), hR⟩
  obtain ⟨β, hβ, hC, -⟩ := hgP x hx
  have hγ := apply_mem_codomain hρf hx
  have hβk := ho.isTransitive _ hγ hβ
  have hy' := hsub x hx β hβ (hC hy)
  have hyk := apply_mem_codomain hρf hy'
  rcases (ho.mem hyk).mem_or_subset (ho.mem hγ) with h' | h'
  · exact h'
  exact (ZFSet.mem_irrefl _ (hle β hβk _ hyk y (hC hy) (hρv y hy').2 (h' hβ))).elim

end TopologyByExample.Forcing
