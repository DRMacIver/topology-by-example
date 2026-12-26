/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Layer012

/-!
# Predicting binary relations at heights of elementary models

A single diamond sequence guesses any countable list of definable
binary relations on the first uncountable ordinal. Use a pairing
function in the model to encode the list. The codes for all indices
in the model then lie below its height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Elementary CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {p d α β ξ η n m θ K Ω : ZFSet.{u}}

/-- A diamond sequence with a pairing function on the first uncountable ordinal. -/
structure DiamondTable (V : Set ZFSet.{u}) [TransitiveModel V] (d p : ZFSet.{u}) : Prop where
  /-- The sequence is internal. -/
  sequence : d ∈ V
  /-- The pairing function is internal. -/
  pairing : p ∈ V
  /-- The pairing function distinguishes pairs of countable ordinals. -/
  inj : IsInjection (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) p
  /-- The sequence predicts each subset stationarily often. -/
  predicts : ∀ A ∈ powersetIn V (aleph1In V),
    IsStationaryIn V (ZFSet.sep (fun δ ↦ apply d δ = A ∩ δ) (aleph1In V))

namespace DiamondTable

theorem exists_table (h : DiamondIn V) : ∃ d p, DiamondTable V d p := by
  obtain ⟨d, hd, -, -, h⟩ := h
  obtain ⟨p, hp, hi⟩ := hasInjectionIn_card_prod_self (aleph1In_mem (M := V))
    isCardinalIn_aleph1In omega_subset_aleph1In
  exact ⟨d, p, hd, hp, hi, h⟩

/-- Code for an entry in a countable list of relations. -/
def code (p n α β : ZFSet.{u}) := apply p (ZFSet.pair n (apply p (ZFSet.pair α β)))

theorem code_mem (hp : IsInjection (ZFSet.prod Ω Ω) Ω p) (hn : n ∈ Ω)
    (ha : α ∈ Ω) (hb : β ∈ Ω) : code p n α β ∈ Ω :=
  apply_mem_codomain hp.1 (ZFSet.pair_mem_prod.mpr
    ⟨hn, apply_mem_codomain hp.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)⟩)

theorem code_inj (hp : IsInjection (ZFSet.prod Ω Ω) Ω p) (hn : n ∈ Ω)
    (ha : α ∈ Ω) (hb : β ∈ Ω) (hm : m ∈ Ω) (hx : ξ ∈ Ω) (hy : η ∈ Ω)
    (he : code p n α β = code p m ξ η) : n = m ∧ α = ξ ∧ β = η := by
  have h₁ := ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have h₂ := ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  obtain ⟨h, h'⟩ := ZFSet.pair_inj.mp (hp.apply_inj
    (ZFSet.pair_mem_prod.mpr ⟨hn, apply_mem_codomain hp.1 h₁⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hm, apply_mem_codomain hp.1 h₂⟩) he)
  exact ⟨h, ZFSet.pair_inj.mp (hp.apply_inj h₁ h₂ h')⟩

/-- The relation predicted at row δ. -/
def entry (d p δ n α β : ZFSet.{u}) : Prop := code p n α β ∈ apply d δ

/-- Predict all the relations simultaneously on the height of the model. -/
theorem guess (h : DiamondTable V d p) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable3 V R) :
    ∃ σ ∈ V, IsStationaryIn V σ ∧
      ∀ θ K, ElemModel V θ K → p ∈ K → K ∩ aleph1In V ∈ σ →
        let δ := K ∩ aleph1In V
        ∀ n ∈ ZFSet.omega, ∀ α ∈ δ, ∀ β ∈ δ, entry d p δ n α β ↔ R n α β := by
  let Ω := aleph1In V
  let C := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ α ∈ Ω, ∃ β ∈ Ω,
    z = code p n α β ∧ R n α β) Ω
  have ho : Ω ∈ V := aleph1In_mem
  have hp := h.pairing
  have hd := h.sequence
  have hw := omega_mem (M := V)
  have hc : C ∈ V := by
    unfold C code
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, hr]) ho
  have hm := h.predicts C ((mem_powersetIn ho).mpr ⟨hc, ZFSet.sep_subset⟩)
  refine ⟨_, ?_, hm, fun θ K hk hpk hδ n hn α ha β hb ↦ ?_⟩
  · have hi := definable_op₂ (V := V) (· ∩ ·) (fun _ h _ h' ↦ inter_mem h h')
      (by simp_rw [ZFSet.mem_inter]; zfdef)
    exact sep_mem_of_definable (by zfdef [def_app, app_mem, hi]) ho
  obtain ⟨hak, ha⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨hbk, hb⟩ := ZFSet.mem_inter.mp hb
  have hn' := omega_subset_aleph1In (M := V) hn
  have hmem := code_mem h.inj hn' ha hb
  have hK : code p n α β ∈ K :=
    hk.lookup hpk (hk.pair (hk.omega_sub hn) (hk.lookup hpk (hk.pair hak hbk)))
  dsimp only [entry]
  rw [(ZFSet.mem_sep.mp hδ).2, ZFSet.mem_inter, and_iff_left (ZFSet.mem_inter.mpr ⟨hK, hmem⟩)]
  constructor
  · intro hz
    obtain ⟨-, m, hm, ξ, hx, η, hy, he, ht⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl, rfl⟩ := code_inj h.inj hn' ha hb (omega_subset_aleph1In hm) hx hy he
    exact ht
  exact fun ht ↦ ZFSet.mem_sep.mpr ⟨hmem, n, hn, α, ha, β, hb, rfl, ht⟩

end DiamondTable

end TopologyByExample.Forcing
