/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Band

/-!
# Sign requirements and coding prescriptions

For any fixed finite group of label and residual requirements, countably
many coefficientwise limits and countably many thin lists of exceptional
columns suffice. These are chosen without reference to the row of signs,
the future indices or their desired answers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh Filter

variable {β γ κ : Type*} [Fintype β] [Fintype γ] [DecidableEq κ]
  {L : ZFSet.{u}} {R : ZFSet.{u} → Prop} {x : ZFSet.{u} → β → κ}
  {F : ZFSet.{u} → γ → Series κ} {n t d : ℕ} {C δ : ℝ}

theorem Band.pick (a : Band L R x F n t) (hl : Letters V L)
    (hx : ∀ l, R l → Function.Injective (x l)) (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) (e : β → Bool) :
    ∃ G : Series κ, ∃ c : Challenge κ, ∃ K : Obstacles,
      Weight G (d + d) (charge δ (Fintype.card γ) C C) ∧
      (∀ i, |G i| ≤ charge δ (Fintype.card γ) C (threshold n)) ∧
      c.target = net (quota (Fintype.card β) t) (trigger a.frozen a.labels e) G ∧
      ∀ z, c.Met z → 0 < value c.target z →
        ∀ P Y b, Data V L P Y → Small (aleph1In V) b → {α | α ∈ b}.ncard ≤ t →
          K.Clear P b → Recurs L a.order (fun l ↦ Pass R x e F δ z l ∧ Mask L P Y b l) := by
  have hh (k : ℕ) := a.room k
  have ht : t ≤ a.order := (le_max_right _ _).trans a.high
  have hp (k : ℕ) := (a.trial k).prepare hl (by have := hh k; omega)
    (by have := hh k; omega) (by have := hh k; omega) ht (F := F)
    (fun l h ↦ hx l h.1) (fun l h ↦ hf l h.1) (fun _ h ↦ h.2.2)
    (threshold_pos n).le hδ e
  choose H E B hB using hp
  obtain ⟨G, c, hg, hb, hc, hs⟩ := Prepared.collect hB a.grows
  obtain ⟨K, hk⟩ := a.obstacles
  refine ⟨G, c, K, hg, hb, hc, fun z hz hv P Y b hD hsmall hcard hclear ↦ ?_⟩
  have hr := Prepared.apply hB (fun k ↦ (a.trial k).valid) a.grows hD hsmall hcard
    (hk P b hclear) (hs z hz hv)
  exact hr.mono fun _ h ↦ ⟨⟨h.1.1.1, h.1.2⟩, h.2⟩

omit [Fintype γ] in
theorem intersections [Finite γ] (hl : Letters V L) (h : ∀ n, Big L (Screen R x F n))
    (hx : ∀ l, R l → Function.Injective (x l)) (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) (e : β → Bool) (t : ℕ) :
    ∃ c : ℕ → Challenge κ, ∃ K : ℕ → Obstacles,
      ∀ z, (∀ n, (c n).Met z) →
        ∀ P Y b, Data V L P Y → Small (aleph1In V) b → {α | α ∈ b}.ncard ≤ t →
          (∀ n, (K n).Clear P b) → Big L (fun l ↦ Pass R x e F δ z l ∧ Mask L P Y b l) := by
  let := Fintype.ofFinite γ
  let a (n) := Classical.choice (exists_band (h n) t)
  choose G c K hg hb hc hs using fun n ↦ (a n).pick hl hx hf hδ e
  obtain ⟨c', h'⟩ := outer (fun n ↦ (a n).early hl) hg hb hc
  refine ⟨(Nat.casesOn · c' c), K, fun z hz P Y b hD hsmall hcard hclear ↦ ?_⟩
  apply frequently_atTop.mpr
  intro N
  obtain ⟨n, hn, hv⟩ := frequently_atTop.mp (h' z (hz 0)) N
  have hh := hn.trans ((le_max_left n t).trans (a n).high)
  exact ⟨_, hh, hs n z (hz (n + 1)) hv P Y b hD hsmall hcard (hclear n)⟩

end TopologyByExample.Forcing.CaptureSmall
