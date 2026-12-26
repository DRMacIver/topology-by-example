/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Unpack
import Mathlib.Tactic.Linarith

/-!
# The sign argument for ordinary letters

Without additional columns a single limit suffices. This argument also
works for a positive piece of a vertex algebra on which the labels and
the finite approximations to all residuals are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh Filter Topology

variable {β γ κ : Type*} [Fintype β] [DecidableEq κ]
  {d : ℕ} {C δ ε : ℝ}

omit [DecidableEq κ] in
theorem single [Fintype γ] {F : γ → Series κ} (hf : ∀ a, Weight (F a) d C)
    (hd : ∀ a i, |F a i| ≤ ε) (he : 0 ≤ ε) (hδ : 0 < δ) :
    ∃ G : Series κ, Weight G (d + d) (charge δ (Fintype.card γ) C C) ∧
      (∀ i, |G i| ≤ charge δ (Fintype.card γ) C ε) ∧
      ∀ z, bit (¬∀ a, |value (F a) z| < δ) ≤ value G z := by
  classical
  have hδ' := half_pos hδ
  obtain ⟨T, hT⟩ := approx_family F hf hδ'
  let t := Function.Embedding.subtype (· ∈ T)
  let R a := cut t (F a)
  have hr (a) : Limited (R a) d C := (hf a).cut t
  have hs (a i) : |coeff (R a) i| ≤ ε := by
    unfold R
    rw [coeff_cut]
    exact hd _ _
  refine ⟨carry t (coeff (penalty R (δ/2))), (limited_penalty hr _).weight.carry t,
    carry_abs t (coeff_penalty hr he hs _), fun z ↦ ?_⟩
  rw [value_carry, value_coeff]
  refine le_trans (bit_imp ?_) (payment hδ' _)
  intro hbad hgood
  refine hbad fun a ↦ ?_
  have h₁ := hT T (Finset.Subset.refl _) a z
  have h₂ := hgood a
  change |value (F a) z - R a (z ∘ t)| < δ / 2 at h₁
  linarith [abs_sub_abs_le_abs_sub (value (F a) z) (R a (z ∘ t))]

variable {R : ZFSet.{u} → Prop} {x : ZFSet.{u} → β → κ} {F : ZFSet.{u} → γ → Series κ}

/-- A single probe and its chosen letters. -/
def CertifiesOrdinary (R : ZFSet.{u} → Prop)
    (x : ZFSet.{u} → β → κ) (e : β → Bool) (F : ZFSet.{u} → γ → Series κ)
    (δ : ℝ) (p : Probe κ) (w : ℕ → ℕ) : Prop :=
  ∀ n U, Above (Fintype.card β) p n (finiteSigns U) →
    Pass R x e F (δ / 2) (finiteSigns U) (zfNat (w n))

theorem exists_ordinary [Finite γ] (h : ∀ n, ∃ l ∈ ZFSet.omega, Screen R x F n l)
    (hx : ∀ l, R l → Function.Injective (x l)) (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) (e : β → Bool) :
    ∃ p w, CertifiesOrdinary R x e F δ p w := by
  let := Fintype.ofFinite γ
  choose l hl hp using h
  choose G hg hc hs using fun n ↦ single (hf _ (hp n).1) (hp n).2.2
    (threshold_pos n).le (half_pos hδ)
  let H n := trigger Finset.univ (x (l n)) e
  have hw (n) : Weight (H n) (Fintype.card β) 1 := weight_trigger ..
  have hesc n : ∃ a ∈ ZFSet.omega, (∀ i ∈ Finset.univ, x a i = x (l n) i) ∧
      ∀ i, x a i ∉ past x n := ⟨_, hl n, fun _ _ ↦ rfl, (hp n).2.1⟩
  let c : Challenge κ := {
    tests := fun n ↦ net 1 (H n) (G n)
    target := trigger ∅ (x (l 0)) e
    limit := fun i ↦ net_limit _ _ (trigger_escapes hesc e i)
      (vanish (charge_zero ..) (fun n ↦ hc n i))
    bounded := ⟨_, _, fun n ↦ weight_net _ (hw n) (hg n)⟩
  }
  obtain ⟨p, φ, hφ, he⟩ := c.differences
  choose w hw' using fun n ↦ mem_omega_iff.mp (hl n)
  refine ⟨p, w ∘ φ, fun k U hk ↦ ?_⟩
  let n := φ k
  let z := finiteSigns U
  have ht : value c.target z = prob (Fintype.card β) := by
    change value (trigger ∅ (x (l 0)) e) z = _
    rw [trigger, normalized_eq, value_scale, value_indicator]
    simp [show prob 0 = 1 by simp [prob]]
  change -prob (Fintype.card β + 2) < value (p.tests k) z at hk
  rw [he, ht] at hk
  have hn : 0 < value (c.tests n) z := by
    unfold n
    linarith [prob_margin (Fintype.card β), prob_pos (Fintype.card β + 2)]
  change Pass R x e F (δ/2) z (zfNat (w n))
  rw [← hw']
  refine ⟨(hp n).1, ?_⟩
  change 0 < value (net 1 (H n) (G n)) z at hn
  unfold net at hn
  rw [inv_one] at hn
  simp only [one_mul] at hn
  rw [(hw n).value_sub (hg n)] at hn
  have hh : 0 < value (H n) z :=
    ((bit_nonneg _).trans (hs n z)).trans_lt (sub_pos.mp hn)
  refine ⟨fun i ↦ (trigger_pos _ _ _ (hx _ (hp n).1).injOn z).mp hh _ (Finset.mem_univ i), ?_⟩
  by_contra hbad
  have hh' := hs n z
  rw [bit_true hbad] at hh'
  exact ((le_abs_self _).trans ((hw n).bound z)).not_gt (hh'.trans_lt (sub_pos.mp hn))

theorem CertifiesOrdinary.witness [Finite γ] {e : β → Bool} {p : Probe κ} {w : ℕ → ℕ}
    (h : CertifiesOrdinary R x e F δ p w) (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) {z : κ → Bool} (hz : p.Met z) :
    ∃ l ∈ ZFSet.omega, Pass R x e F δ z l := by
  obtain ⟨n, hn⟩ := (hz _ (prob_pos (Fintype.card β + 2))).exists
  obtain ⟨U, h₁, h₂⟩ := ((Above.piece hn).and
    (pass_piece (x := x) hf hδ e z (zfNat (w n)))).exists
  exact ⟨_, zfNat_mem_omega _, h₂ (h n _ h₁)⟩

end TopologyByExample.Forcing.CaptureSmall
