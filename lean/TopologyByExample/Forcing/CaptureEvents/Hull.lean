/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTraces.Ground
public import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Induction over an internal countably generated closure

A rule can use any countable set of previous results as premises. Iterate
through the countable ordinals of the model to obtain the least closed
subset of a prescribed set. The resulting induction principle also applies
to external predicates, for example truth in every generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}

variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A closed subset together with its unrestricted induction principle. -/
structure Hull (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u}) : Prop where
  /-- The hull belongs to the ground model. -/
  mem : B ∈ V
  /-- The domain. -/
  sub : B ⊆ I
  /-- Closure under the rule. -/
  step : ∀ C ∈ V, C ⊆ B → IsCountableIn V C → ∀ x ∈ I, R C x → x ∈ B
  /-- Induction on the formation of the elements. -/
  ind : ∀ P : ZFSet.{u} → Prop, (∀ C ∈ V, C ⊆ B → IsCountableIn V C →
    (∀ y ∈ C, P y) → ∀ x ∈ I, R C x → P x) → ∀ x ∈ B, P x

/-- The empty set of premises is available for a generator. -/
theorem Hull.base (h : Hull V I R B) (hx : x ∈ I) (hr : R ∅ x) : x ∈ B :=
  h.step _ (empty_mem V) (ZFSet.empty_subset _) isCountableIn_empty _ hx hr

/-- A rule with one premise may use the singleton of that premise. -/
theorem Hull.one (h : Hull V I R B) (hy : y ∈ B) (hx : x ∈ I) (hr : R {y} x) : x ∈ B :=
  h.step _ (singleton_mem (trans h.mem hy)) (fun _ he ↦ (ZFSet.mem_singleton.mp he).symm ▸ hy)
    (isCountableIn_singleton (trans h.mem hy)) _ hx hr

/-- Construct a hull for any definable rule. -/
theorem hull (hi : I ∈ V) (hr : Definable2 V R) : ∃ B, Hull V I R B := by
  let Add (f α x : ZFSet.{u}) := ∃ β ∈ α, ∃ C ∈ V, C ⊆ apply f β ∧ IsCountableIn V C ∧ R C x
  have had : Definable3 V Add := by
    unfold Add
    zfdef [hr, def_app, app_mem, definable1_isCountableIn]
  let Next (α f Y : ZFSet.{u}) := ∀ x ∈ I, x ∈ Y ↔ Add f α x
  have hd : Definable3 V Next := by unfold Next; zfdef [had]
  have h1 := aleph1In_mem (M := V)
  obtain ⟨f, hf, hff, h⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In
    (powersetIn_mem hi) ((mem_powersetIn hi).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hd
  have he (α) (hα : α ∈ aleph1In V) (x) (hx : x ∈ I) : x ∈ apply f α ↔ Add f α x := by
    have hαv := trans h1 hα
    have hsv := restrict_mem hf hαv
    have ha : Definable1 V (Add (restrict f α) α) := by zfdef [had]
    have he' : Next α (restrict f α) (apply f α) := h α hα
      ⟨_, (mem_powersetIn hi).mpr ⟨sep_mem_of_definable ha hi, ZFSet.sep_subset⟩, fun _ hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩
    refine (he' x hx).trans (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)
    rw [apply_restrict (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ smaller hα hβ) hβ]
  let B := ZFSet.sUnion (ran f)
  have hm (x) : x ∈ B ↔ ∃ α ∈ aleph1In V, x ∈ apply f α := by
    rw [show B = ZFSet.sUnion (ran f) from rfl, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨a, ha, h⟩
      obtain ⟨α, hα, rfl⟩ := (CohenSymmetry.range_iff hff).mp ha
      exact ⟨_, hα, h⟩
    · rintro ⟨α, hα, h⟩
      exact ⟨_, mem_ran.mpr ⟨_, graph hff hα⟩, h⟩
  have hs : B ⊆ I := by
    intro x hx
    obtain ⟨α, hα, h⟩ := (hm _).mp hx
    exact ((mem_powersetIn hi).mp (apply_mem_codomain hff hα)).2 h
  refine ⟨B, sUnion_mem (ran_mem hf), hs, ?_, ?_⟩
  · intro C hc hcb hcnt x hx hcx
    have hdef : Definable2 V fun y α ↦ y ∈ apply f α := by zfdef [def_app, app_mem]
    obtain ⟨β, hβ, hh⟩ := bound_requests hc hcnt hdef (fun _ hy ↦ (hm _).mp (hcb hy))
    have hβ' := (isLimitOrdinal_aleph1In (M := V)).2.2 _ hβ
    refine (hm x).mpr ⟨_, hβ', (he _ hβ' x hx).mpr
      ⟨_, ZFSet.mem_insert _ _, C, hc, ?_, hcnt, hcx⟩⟩
    intro y hy
    obtain ⟨α, hα, ha⟩ := hh y hy
    have hy' := hs (hcb hy)
    obtain ⟨γ, hγ, hh⟩ := (he α (smaller hβ hα) y hy').mp ha
    exact (he _ hβ y hy').mpr ⟨_, sub_stage hβ hα hγ, hh⟩
  · intro P hp x hx
    obtain ⟨α, hα, h⟩ := (hm _).mp hx
    clear hx
    revert hα h
    induction α using ZFSet.inductionOn generalizing x with
    | h α ih =>
      intro hα ha
      have hx := hs ((hm x).mpr ⟨_, hα, ha⟩)
      obtain ⟨β, hβ, C, hc, hsub, hcnt, he⟩ := (he α hα x hx).mp ha
      exact hp _ hc (fun _ h ↦ (hm _).mpr ⟨_, smaller hα hβ, hsub h⟩) hcnt
        (fun _ h ↦ ih _ hβ _ (smaller hα hβ) (hsub h)) x hx he

end TopologyByExample.Forcing.CaptureEvents
