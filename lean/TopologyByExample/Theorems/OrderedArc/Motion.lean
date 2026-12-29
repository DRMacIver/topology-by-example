/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedArc.Product
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising a motion whose returns go forward in time

A motion that can be implemented locally inside every open
neighbourhood of its active traces can be implemented using
time-ordered supports. No global separation of the traces
from their images under the homeomorphism is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open scoped unitInterval
open Crossing

variable {X : Type} [MetricSpace X] {β : I → ℝ → X} {G : Set (I × X)}
  {O : Set X} {f : X → X} {V : Set (I × X)}

/-- Over any sufficiently short time interval about a specified
time one can implement the change in any prescribed open
neighbourhood of the positions marked at that time. -/
def LocalMotion (β : I → ℝ → X) (G : Set (I × X)) : Prop :=
  ∀ t : I, ∀ S : Set X, IsOpen S → (∀ x, (t, x) ∈ G → x ∈ S) →
    ∃ W : Set I, IsOpen W ∧ t ∈ W ∧
      ∀ a b, a ≤ b → Icc a b ⊆ W → Carries S (β a) (β b)

private theorem subdivide (hm : LocalMotion β G) (hg : IsCompact G)
    (hv : IsOpen V) (h : G ⊆ V) :
    ∃ t : ℕ → I, t 0 = 0 ∧ Monotone t ∧ (∃ n, t n = 1) ∧
      ∀ n, ∃ S : Set X, (∀ x ∈ S, (t n, x) ∈ V) ∧ Carries S (β (t n)) (β (t (n + 1))) := by
  choose U S hu hU hs hsub hact using open_slice hv hg h
  choose W hw hW hcar using fun i ↦ hm i (S i) (hs i) (hact i)
  obtain ⟨t, ht, ht', ⟨n, hn⟩, hcov⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval (fun i ↦ (hu i).inter (hw i))
      (fun u _ ↦ mem_iUnion.mpr ⟨u, hU u, hW u⟩)
  refine ⟨t, ht, ht', ⟨n, hn n le_rfl⟩, fun k ↦ ?_⟩
  obtain ⟨i, hi⟩ := hcov k
  have hle := ht' (Nat.le_succ k)
  exact ⟨S i, fun _ hx ↦ hsub i ⟨(hi (left_mem_Icc.mpr hle)).1, hx⟩,
    hcar i _ _ hle (hi.trans inter_subset_right)⟩

private theorem follow (hm : LocalMotion β G) (hg : IsCompact G)
    (hv : IsOpen V) (h : G ⊆ V) :
    ∃ J : Isotopy X, Supported J (Prod.snd '' V) ∧ Tagged V 1 J ∧
      ∀ s ∈ Icc (0 : ℝ) 1, J.map 1 (β 0 s) = β 1 s := by
  obtain ⟨t, ht, ht', ⟨n, hn⟩, hs⟩ := subdivide hm hg hv h
  suffices hh : ∀ k, ∃ J : Isotopy X, Supported J (Prod.snd '' V) ∧ Tagged V (t k) J ∧
      ∀ s ∈ Icc (0 : ℝ) 1, J.map 1 (β 0 s) = β (t k) s by
    simpa only [hn] using hh n
  intro k
  induction k with
  | zero =>
    rw [ht]
    exact ⟨.refl X, ⟨∅, isCompact_empty, empty_subset _, fun _ _ _ ↦ rfl⟩,
      fun _ _ h ↦ (h rfl).elim, fun _ _ ↦ rfl⟩
  | succ k ih =>
    obtain ⟨J, hj, htag, heq⟩ := ih
    obtain ⟨S, hs', K, hk, hk'⟩ := hs k
    have hle := ht' (Nat.le_succ k)
    exact ⟨J.trans K, hj.trans (hk.mono fun x hx ↦ ⟨(t k, x), hs' x hx, rfl⟩),
      htag.trans hle hk hs', fun s h ↦
        (congrArg (K.map 1) (heq s h)).trans (hk' s h)⟩

/-- Use the local changes in chronological order to realise the
motion by an isotopy, preserving the fixed set and fixed germs. -/
theorem LocalMotion.realize (hm : LocalMotion β G) (hg : IsCompact G)
    (ho : IsOpen O) (hs : ∀ p ∈ G, p.2 ∈ O) (hf : Continuous f)
    (h : OrderedBy f G) :
    ∃ J : Isotopy X, Supported J O ∧
      (∀ s ∈ Icc (0 : ℝ) 1, J.map 1 (β 0 s) = β 1 s) ∧
      (∀ v x, J.map v (f x) = x ↔ f x = x) ∧
      ∀ x, f x = x → ∀ᶠ y in 𝓝 x, ∀ v, J.map v y = y := by
  obtain ⟨V, hv, hsub, hv', hd⟩ := h.thicken hg hf ho hs
  obtain ⟨J, hj, ht, heq⟩ := follow hm hg hv hsub
  exact ⟨J, hj.mono (image_subset_iff.mpr fun p hp ↦ hv' p hp), heq, ht.preserves hj hd⟩

assert_standard_axioms LocalMotion.realize

end TopologyByExample.FixedPointIndex.OrderedArc
