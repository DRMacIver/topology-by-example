/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Models
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Conclusion
public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.ProperIteration.Lift

/-!
# Isomorphisms on tables and orders

The tables of orders and names need not be graphs of functions
outside their prescribed domains. We use the total application
operation when transporting their entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- Reading an arbitrary table is a bounded operation. -/
theorem apply_test : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 2 = apply (ρ 0) (ρ 1) := by
  refine ((PureDelta0.ball 2 (PureDelta0.bex_pair_mem 1
    ((PureDelta0.eq 1 4).and (PureDelta0.mem 2 0)))).and
    (PureDelta0.ball 0 (PureDelta0.ball_pair 0
      ((PureDelta0.eq 1 4).imp (PureDelta0.ball 0 (PureDelta0.mem 0 6)))))).of_iff ?_
  intro ρ
  change ((∀ x ∈ ρ 2, ∃ i y, ZFSet.pair i y ∈ ρ 0 ∧ i = ρ 1 ∧ x ∈ y) ∧
    ∀ z ∈ ρ 0, ∀ i y, z = ZFSet.pair i y → i = ρ 1 → ∀ x ∈ y, x ∈ ρ 2) ↔ _
  have hm (x) : x ∈ apply (ρ 0) (ρ 1) ↔ ∃ y, ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ x ∈ y := by
    rw [apply, ZFSet.mem_sUnion]
    exact ⟨fun ⟨_, h, hz⟩ ↦ ⟨_, (ZFSet.mem_sep.mp h).2, hz⟩, fun ⟨_, h, hz⟩ ↦
      ⟨_, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, h⟩, h⟩, hz⟩⟩
  constructor
  · rintro ⟨h₁, h₂⟩
    ext x
    rw [hm]
    constructor
    · intro hx
      obtain ⟨i, y, h, rfl, hz⟩ := h₁ x hx
      exact ⟨_, h, hz⟩
    rintro ⟨_, h, hz⟩
    exact h₂ _ h _ _ rfl rfl _ hz
  intro he
  rw [he]
  refine ⟨fun x hx ↦ ?_, ?_⟩
  · obtain ⟨_, h, hz⟩ := (hm x).mp hx
    exact ⟨_, _, h, rfl, hz⟩
  rintro _ h _ _ rfl rfl x hx
  exact (hm x).mpr ⟨_, h, hx⟩

/-- An isomorphism respects application, including the empty default. -/
theorem map_apply (H₀ : IsoPair V θ K N h) (hf : f ∈ K) (hi : i ∈ K) :
    apply h (apply f i) = apply (apply h f) (apply h i) :=
  (H₀.transfer_list apply_test [f, i, apply f i]
    (by simp [hf, hi, model_apply H₀.model₁ hf hi]) hf).mp rfl

/-- The three fields of a coded order move separately. -/
theorem map_record (H₀ : IsoPair V θ K N h) (hp : record P ∈ K)
    (he : apply h (record P) = record Q) :
    apply h P.P = Q.P ∧ apply h P.le = Q.le ∧ apply h P.one = Q.one := by
  obtain ⟨hb, hl, ho⟩ := model_record H₀.model₁ hp
  unfold record triple at he
  rw [H₀.map_pair hb (H₀.model₁.pair hl ho), H₀.map_pair hl ho,
    ZFSet.pair_inj, ZFSet.pair_inj] at he
  exact he

/-- The model image of an element of a small set is fixed when
an injection into the countable ordinals is fixed. -/
theorem fixed_of_small (H₀ : IsoPair V θ K N h) (hd : D ∈ K) (hf : f ∈ K)
    (he : apply h D = D) (he' : apply h f = f)
    (hi : IsInjection D (aleph1In V) f) (hx : x ∈ K) (hxd : x ∈ D) : apply h x = x := by
  have hxy := (H₀.mem_iff hx hd).mp hxd
  rw [he] at hxy
  apply hi.apply_inj hxy hxd
  rw [← he', ← map_apply H₀ hf hx, he']
  exact H₀.fix (model_apply H₀.model₁ hf hx)
    (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In
      (apply_mem_codomain hi.1 hxd))

/-- A table with selected entries for a total definable relation. -/
theorem choose_table {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ V) (hr : Definable2 V R) (h : ∀ i ∈ I, ∃ y ∈ V, R i y) :
    ∃ F ∈ V, ∀ i ∈ I, R i (apply F i) := by
  obtain ⟨B, hb, hB⟩ := collection_of_definable hr hi h
  obtain ⟨F, hf, -, hv⟩ := exists_selector_of_definable hi hb hr hB
  exact ⟨_, hf, hv⟩

end TopologyByExample.Forcing.CapturePairing
