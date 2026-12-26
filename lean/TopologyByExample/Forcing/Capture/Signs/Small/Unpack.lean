/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Bundle
public import TopologyByExample.Forcing.Capture.Signs.Small.FiniteSigns
import Mathlib.Tactic.Linarith

/-!
# Passing from finite tests to arbitrary assignments

Evaluation is continuous in the sign variables. At any given block there
are only finitely many possible letters, so we may check all its required
implications on finite assignments with half the tolerance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh Filter Topology

variable {β γ κ : Type*} [Finite β] [Finite γ] [DecidableEq κ]
  {L P Y b : ZFSet.{u}} {R : ZFSet.{u} → Prop} {x : ZFSet.{u} → β → κ}
  {e : β → Bool} {F : ZFSet.{u} → γ → Series κ} {n t d : ℕ} {C δ : ℝ}
  {z : κ → Bool} {v : Bundle κ}

/-- Restriction to a finite set of variables. -/
def piece (z : κ → Bool) (U : Finset κ) : κ → Bool :=
  finiteSigns (U.filter fun i ↦ z i = true)

theorem piece_eq (z : κ → Bool) (U : Finset κ) : ∀ i ∈ U, piece z U i = z i := by
  intro i hi
  simp [piece, finiteSigns, hi]

theorem piece_tendsto {f : Series κ} (hf : Weight f d C) (z : κ → Bool) :
    Tendsto (fun U ↦ value f (piece z U)) atTop (𝓝 (value f z)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨s, hs⟩ := hf.trunc (half_pos hε)
  filter_upwards [eventually_ge_atTop s] with U hU
  have h₁ := hs U hU (piece z U)
  rw [trunc_congr (piece_eq z U)] at h₁
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [abs_lt.mp h₁, abs_lt.mp (hs U hU z)]

theorem Above.piece {p : Probe κ} {m : ℕ} (h : Above m p n z) :
    ∀ᶠ U in atTop, Above m p n (CaptureSmall.piece z U) :=
  (piece_tendsto (p.limited n) z).eventually (lt_mem_nhds h)

theorem pass_piece (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) (e : β → Bool) (z : κ → Bool) (l : ZFSet.{u}) :
    ∀ᶠ U in atTop, Pass R x e F (δ/2) (piece z U) l → Pass R x e F δ z l := by
  by_cases hr : R l
  · have hs : ∀ᶠ U in atTop, ∀ i, piece z U (x l i) = z (x l i) :=
      eventually_all.mpr fun i ↦ (eventually_ge_atTop {x l i}).mono fun _ hu ↦
        piece_eq z _ _ (hu (Finset.mem_singleton_self _))
    have ht : ∀ᶠ U in atTop, ∀ i, |value (F l i) (piece z U)| < δ/2 →
        |value (F l i) z| < δ := by
      apply eventually_all.mpr
      intro i
      by_cases hi : |value (F l i) z| < δ
      · exact .of_forall fun _ _ ↦ hi
      have hh : δ/2 < |value (F l i) z| := lt_of_lt_of_le (half_lt_self hδ) (le_of_not_gt hi)
      exact ((piece_tendsto (hf l hr i) z).abs.eventually (lt_mem_nhds hh)).mono
        fun _ he h ↦ (he.not_ge h.le).elim
    filter_upwards [hs, ht] with U hu hv h
    exact ⟨hr, fun i ↦ (hu i).symm.trans (h.2.1 i), fun i ↦ hv i (h.2.2 i)⟩
  exact .of_forall fun _ h ↦ (hr h.1).elim

variable [Fintype β]

omit [TransitiveModel V] [Finite β] in
theorem Certifies.works (h : Certifies L R x e F δ t v)
    (hf : ∀ l, R l → ∀ i, Weight (F l i) d C) (hδ : 0 < δ)
    (hn : Above (Fintype.card β) v.main n z) {k : ℕ}
    (hk : Above (Fintype.card β) (v.inner n) k z) (hl : Letters V L) :
    Works L t (v.order n) (v.depth n) (v.index n k)
      (((v.obstacles n).list (v.index n k)).image Fin.val) (Pass R x e F δ z) := by
  have hh : ∀ᶠ U in atTop, ∀ r : Finset (Col (v.index n k)),
      Pass R x e F (δ/2) (piece z U) (letter L (v.index n k) r) →
      Pass R x e F δ z (letter L (v.index n k) r) :=
    eventually_all.mpr fun _ ↦ pass_piece hf hδ e z _
  obtain ⟨U, h₁, h₂, h₃⟩ := (hn.piece.and (hk.piece.and hh)).exists
  exact ((finite_witness hl).mpr (h.2.2 n k _ h₁ h₂)).mono h₃

omit [Finite β] in
theorem Certifies.big (h : Certifies L R x e F δ t v)
    (hf : ∀ l, R l → ∀ i, Weight (F l i) d C) (hδ : 0 < δ)
    (hz : v.main.Met z) (hz' : ∀ n, (v.inner n).Met z)
    (hD : Data V L P Y) (hb : Small (aleph1In V) b) (ht : {a | a ∈ b}.ncard ≤ t)
    (he : ∀ n, (v.obstacles n).Clear P b) :
    Big L (fun l ↦ Pass R x e F δ z l ∧ Mask L P Y b l) := by
  have hprob := prob_pos (Fintype.card β + 2)
  apply frequently_atTop.mpr
  intro N
  obtain ⟨n, hn, hn'⟩ := frequently_atTop.mp (hz _ hprob) N
  refine ⟨v.order n, hn.trans (h.1 n), v.depth n, frequently_atTop.mpr fun J ↦ ?_⟩
  have hj := tendsto_atTop_mono (h.2.1 n) tendsto_id
  obtain ⟨k, hk, hk', hd, he'⟩ := ((hz' n _ hprob).and_eventually
    ((eventually_ge_atTop J).and (hj.eventually ((hD.distinct hb).and (he n))))).exists
  refine ⟨_, hk'.trans (h.2.1 n k), (h.works hf hδ hn' hk hD.letters).mask hD hb ht hd ?_⟩
  intro α hα he
  obtain ⟨a, ha, ha'⟩ := Finset.mem_image.mp he
  exact he' α hα (Fin.ext ha' ▸ ha)

end TopologyByExample.Forcing.CaptureSmall
