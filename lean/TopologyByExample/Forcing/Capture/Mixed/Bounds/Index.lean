/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Across

/-!
# Finding an earlier cut inside an elementary model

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

/-- Read membership in the first component of a record in a table.
Using a singleton member of the record also works if the two
components of the ordered pair coincide. -/
def AtIndex (E B x i : ZFSet.{u}) :=
  ∃ b ∈ B, ZFSet.pair i b ∈ E ∧ ∃ d ∈ b, ∃ a ∈ d, x ∈ a ∧ ∀ u ∈ d, u = a

/-- The bounded formula for this test. -/
theorem index_test : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    AtIndex (ρ 1) (ρ 2) (ρ 3) (ρ 0) :=
  PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 0 (PureDelta0.bex 0
    ((PureDelta0.mem 6 0).and (PureDelta0.ball 1 (PureDelta0.eq 0 1))))))

/-- The membership test reads the intended component. -/
theorem index_iff (he : apply E i = record P) :
    AtIndex E (ZFSet.sUnion (ZFSet.sUnion E)) x i ↔ x ∈ P.P := by
  constructor
  · rintro ⟨b, -, hb, d, hd, a, ha, hxa, hs⟩
    have hm : d ∈ record P := he ▸ (show d ∈ apply E i from
      ZFSet.mem_sUnion.mpr ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hb⟩, hb⟩, hd⟩)
    have hp : P.P ∈ d := by
      rcases ZFSet.mem_pair.mp hm with h | h <;> rw [h] <;> simp
    rwa [hs _ hp]
  intro hx
  have hm : ({P.P} : ZFSet) ∈ apply E i := by rw [he]; exact ZFSet.mem_insert _ _
  obtain ⟨b, hb, hh⟩ := ZFSet.mem_sUnion.mp hm
  have hu := (ZFSet.mem_sep.mp hb).2
  exact ⟨_, snd_mem_sUnion_sUnion hu, hu, _, hh, _, ZFSet.mem_singleton.mpr rfl, hx,
    fun _ h ↦ ZFSet.mem_singleton.mp h⟩

/-- If a condition lies in the union and the table is in the model,
an index witnessing membership can be taken inside the model. -/
theorem find_index (hk : Model V θ K) (he : E ∈ K) (hx : x ∈ K) (hi : i ∈ K)
    (R : ∀ j, j ∈ i → ForcingPoset W)
    (hr : ∀ j, ∀ hj : j ∈ i, apply E j = record (R j hj))
    (h : ∃ j, ∃ hj : j ∈ i, x ∈ (R j hj).P) :
    ∃ j ∈ K, ∃ hj : j ∈ i, x ∈ (R j hj).P := by
  obtain ⟨j, hj, hmem⟩ := h
  have hb := hk.sUnion_mem (hk.sUnion_mem he)
  obtain ⟨l, hl, hl', hv⟩ := hk.witness hi index_test [E, ZFSet.sUnion (ZFSet.sUnion E), x]
    (by simp [he, hx, hb]) (P := AtIndex E (ZFSet.sUnion (ZFSet.sUnion E)) x)
    (fun _ _ ↦ Iff.rfl) ⟨_, hj, (index_iff (hr j hj)).mpr hmem⟩
  exact ⟨_, hl, hl', (index_iff (hr l hl')).mp hv⟩

end TopologyByExample.Forcing.CaptureMixed
