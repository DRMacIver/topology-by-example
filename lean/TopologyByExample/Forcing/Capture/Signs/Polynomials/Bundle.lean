/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Inner
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Subsequence
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Works
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Countable data certifying the sign argument

The witnesses consist of an outer probe, inner probes, their numerical
parameters and thin exceptional sets. Their required implications involve
only finite assignments of signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

open Walsh Filter

variable {β γ κ : Type*} [Fintype β] [Fintype γ] [DecidableEq κ]
  {L : ZFSet.{u}} {R : ZFSet.{u} → Prop} {x : ZFSet.{u} → β → κ}
  {e : β → Bool} {F : ZFSet.{u} → γ → Series κ} {n t d : ℕ} {C δ : ℝ}

/-- The first coordinate is the outer probe. The second one is an array
of inner probes indexed by tests of the first. -/
structure Bundle (κ : Type*) where
  /-- Comparing the limiting scores across the orders. -/
  main : Probe κ
  /-- Comparing the scores within a single order. -/
  inner : ℕ → Probe κ
  /-- Order of each row of blocks. -/
  order : ℕ → ℕ
  /-- Root index for each row. -/
  depth : ℕ → ℕ
  /-- Block positions for each row. -/
  index : ℕ → ℕ → ℕ
  /-- Exceptional columns for each row. -/
  obstacles : ℕ → Obstacles

/-- A finite assignment, with all remaining entries set to false. -/
def finiteSigns (U : Finset κ) (i : κ) := decide (i ∈ U)

/-- Comparison with a fixed negative threshold. -/
def Above (b : ℕ) (p : Probe κ) (n : ℕ) (z : κ → Bool) :=
  -prob (b + 2) < value (p.tests n) z

/-- The numerical conditions and countably many implications required of the data. -/
def Certifies (L : ZFSet.{u}) (R : ZFSet.{u} → Prop)
    (x : ZFSet.{u} → β → κ) (e : β → Bool) (F : ZFSet.{u} → γ → Series κ)
    (δ : ℝ) (t : ℕ) (v : Bundle κ) : Prop :=
  (∀ n, n ≤ v.order n) ∧ (∀ n k, k ≤ v.index n k) ∧
  ∀ n k U, Above (Fintype.card β) v.main n (finiteSigns U) →
    Above (Fintype.card β) (v.inner n) k (finiteSigns U) →
    ∃ W, Static L t (v.order n) (v.depth n) (v.index n k)
      (((v.obstacles n).list (v.index n k)).image Fin.val) W ∧
        ∀ l ∈ W, Pass R x e F (δ / 2) (finiteSigns U) (zfNat l)

omit [TransitiveModel V] in
theorem Band.bundle (a : Band L R x F n t) (hl : Letters V L)
    (hx : ∀ l, R l → Function.Injective (x l)) (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) (e : β → Bool) :
    ∃ G : Series κ, ∃ c : Challenge κ, ∃ p : Probe κ, ∃ K : Obstacles, ∃ f : ℕ → ℕ,
      Weight G (d + d) (charge δ (Fintype.card γ) C C) ∧
      (∀ i, |G i| ≤ charge δ (Fintype.card γ) C (threshold n)) ∧
      c.target = net (quota (Fintype.card β) t) (trigger a.frozen a.labels e) G ∧
      (∀ k, k ≤ f k) ∧
      ∀ k z, prob (Fintype.card β + 2) < value c.target z → Above (Fintype.card β) p k z →
        Works L t a.order (a.depth + 1) (f k) ((K.list (f k)).image Fin.val)
          (Pass R x e F δ z) := by
  have hh (k : ℕ) := a.room k
  have ht : t ≤ a.order := (le_max_right _ _).trans a.high
  have hp (k : ℕ) := (a.trial k).prepare hl (by have := hh k; omega)
    (by have := hh k; omega) (by have := hh k; omega) ht (F := F)
    (fun l h ↦ hx l h.1) (fun l h ↦ hf l h.1) (fun _ h ↦ h.2.2)
    (threshold_pos n).le hδ e
  choose H E B hB using hp
  obtain ⟨G, c, hg, hb, hc, φ, hφ, hs⟩ := Prepared.sequence hB a.grows
  obtain ⟨p, ψ, hψ, he⟩ := c.differences
  obtain ⟨K, hk⟩ := a.cover
  let f k := a.index (φ (ψ k))
  refine ⟨G, c, p, K, f, hg, hb, hc, fun k ↦ ?_, fun k z hz hv ↦ ?_⟩
  · exact ((hψ.id_le k).trans (hφ.id_le (ψ k))).trans
      ((Nat.le_add_right _ _).trans ((Nat.le_add_right _ _).trans
        ((Nat.le_add_right _ _).trans (hh (φ (ψ k))))))
  let i := φ (ψ k)
  have h₁ : a.depth + 1 ≤ a.index i := by have := hh i; omega
  have h₂ : 2 ^ (Fintype.card β + t + 3) ≤ w (a.depth + 1) (a.index i) :=
    (Nat.le_add_left _ _).trans ((a.large i).trans
      ((Nat.le_add_right _ 2).trans (add_two_le_w h₁)))
  unfold Above at hv
  rw [he, hs] at hv
  have hw := (hB i).works (a.trial i).valid h₁ h₂
    (z := z) (by unfold i; linarith)
  exact fun S hS hdis ↦ hw S hS fun _ h he ↦ hdis _ h (Finset.image_mono _ (hk i) he)

theorem prob_margin (b : ℕ) : prob (b+2) + prob (b+2) < prob b := by
  rw [prob_add, show prob 2 = 1 / 4 by norm_num [prob]]
  linarith [prob_pos b]

omit [TransitiveModel V] [Fintype γ] in
theorem exists_bundle [Finite γ] (hl : Letters V L) (h : ∀ n, Big L (Screen R x F n))
    (hx : ∀ l, R l → Function.Injective (x l)) (hf : ∀ l, R l → ∀ i, Weight (F l i) d C)
    (hδ : 0 < δ) (e : β → Bool) (t : ℕ) :
    ∃ v, Certifies L R x e F δ t v := by
  let := Fintype.ofFinite γ
  let a (n) := Classical.choice (exists_band (h n) t)
  choose G c p K f hg hb hc hj hs using fun n ↦ (a n).bundle hl hx hf (half_pos hδ) e
  obtain ⟨c', hc', ht⟩ := outer_sequence (fun n ↦ (a n).early hl) hg hb hc
  obtain ⟨p', φ, hφ, he⟩ := c'.differences
  refine ⟨⟨p', p ∘ φ, fun n ↦ (a (φ n)).order, fun n ↦ (a (φ n)).depth + 1, f ∘ φ, K ∘ φ⟩,
    fun n ↦ (hφ.id_le n).trans ((le_max_left _ t).trans (a (φ n)).high),
    fun n ↦ hj _, fun n k U h₁ h₂ ↦ ?_⟩
  apply (finite_witness hl).mp
  apply hs (φ n) k _ _ h₂
  change -prob (Fintype.card β + 2) < value (p'.tests n) (finiteSigns U) at h₁
  rw [he, ht, hc'] at h₁
  linarith [prob_margin (Fintype.card β)]

end TopologyByExample.Forcing.CaptureSmall
