/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Lifts

/-!
# The vertical table inside the horizontal lift

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}


namespace Layout

variable {L : Layout M}

/-- The ground table of names is a function on the cuts. -/
theorem code_iff (L : Layout M) (hi : i ∈ L.δ) : ZFSet.pair i x ∈ L.names ↔ x = L.code i := by
  constructor
  · intro h
    obtain ⟨y, -, h⟩ := mem_wfRecGraph.mp h
    obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp h
    exact h
  rintro rfl
  exact mem_wfRecGraph.mpr ⟨_, hi, rfl⟩

/-- The set of names up to a model cut is in the model. -/
theorem earlier_codes (L : Layout M) (hi : i ∈ L.δ)
    (hk : Model M.carrier θ K) (hn : L.names ∈ K) (hik : i ∈ K) :
    ∃ A ∈ K, (∀ x ∈ A, IsName (L.hor hi).P x) ∧ ∀ j ∈ i, L.code j ∈ A := by
  let A := ZFSet.sep (fun x ↦ ∃ j ∈ i, ZFSet.pair j x ∈ L.names)
    (ZFSet.sUnion (ZFSet.sUnion L.names))
  have ha : A ∈ K := hk.sep (hk.sUnion_mem (hk.sUnion_mem hn))
    (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)) [i, L.names]
    (by simp [hik, hn]) (fun _ _ ↦ Iff.rfl)
  refine ⟨_, ha, ?_, ?_⟩
  · intro x hx
    obtain ⟨j, hj, he⟩ := (ZFSet.mem_sep.mp hx).2
    have hj' := L.ord.mem_trans hj hi
    rw [(L.code_iff hj').mp he]
    exact L.name_before hi hj' fun _ hz ↦
      ZFSet.mem_insert_of_mem _ ((L.ord.mem hi).isTransitive _ hj hz)
  intro j hj
  have he := (L.code_iff (L.ord.mem_trans hj hi)).mpr rfl
  exact ZFSet.mem_sep.mpr ⟨snd_mem_sUnion_sUnion he, _, hj, he⟩

/-- The complete table of earlier vertical orders belongs to the lift.
This is stronger than having the individual entries at model cuts. -/
theorem Context.previous {hi : i ∈ L.δ} (h : L.Context X) (hg : IsGeneric (L.hor hi) G)
    (hk : Model M.carrier θ K) (hx : X ⊆ K) (hik : i ∈ K) :
    val G (L.previousNames i) ∈ L.view hg K := by
  have hn := (h.tables hx).2.2.2
  obtain ⟨A, ha, hn', hh⟩ := L.earlier_codes hi hk hn hik
  obtain ⟨F, hf, he⟩ := (h.knows hk hx hi hik).evaluation hg ha hn'
  have hm := h.model hg hk hx hik
  have hs := h.sub hg hk hx hik
  let B := ZFSet.sUnion (ZFSet.sUnion F)
  have hb : B ∈ L.view hg K := hm.sUnion_mem (hm.sUnion_mem hf)
  let R z := ∃ j ∈ i, ∃ a ∈ A, ∃ r ∈ B,
    ZFSet.pair j a ∈ L.names ∧ ZFSet.pair a r ∈ F ∧ z = ZFSet.pair j r
  have hv : val G (L.previousNames i) = ZFSet.sep R (ZFSet.prod i B) := by
    ext z
    rw [previousNames, mem_values (L.empty hg), ZFSet.mem_sep]
    constructor
    · rintro ⟨j, hj, rfl⟩
      rw [table_apply _ _ _ hj]
      have he' := (he _ (hh _ hj) _).mpr rfl
      have hb' := snd_mem_sUnion_sUnion he'
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hb'⟩, _, hj, _, hh _ hj, _, hb',
        (L.code_iff (L.ord.mem_trans hj hi)).mpr rfl, he', rfl⟩
    rintro ⟨-, j, hj, a, ha', r, -, hja, har, rfl⟩
    refine ⟨_, hj, ?_⟩
    rw [table_apply _ _ _ hj, ← (he _ ha' _).mp har, (L.code_iff (L.ord.mem_trans hj hi)).mp hja]
  rw [hv]
  exact hm.sep (model_prod_mem hm (hs hik) hb)
    (PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.pair_mem 2 1 7).and
        ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.isPair 2 0 3))))))
    [i, A, B, L.names, F] (by simp [hs hik, hs ha, hb, hs hn, hf]) (fun _ _ ↦ Iff.rfl)

end Layout

end TopologyByExample.Forcing.CaptureMixed
