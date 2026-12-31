/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Recursion
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Directed unions in the matrix forcing

Functionality and the hit requirement hold for arbitrary directed unions.
In the latter case, take the promise and finitely many active rows together
at one stage. Countable unions inside the model also satisfy the size bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y D f x p q : ZFSet.{u}} {hy : Y ∈ V}

/-- A directed family of conditions, possibly external to the model. -/
structure Systems (hy : Y ∈ V) (D : ZFSet.{u}) : Prop where
  /-- Members are conditions. -/
  sub : D ⊆ (order hy).P
  /-- Any two members have a common extension in the family. -/
  directed : ∀ p ∈ D, ∀ q ∈ D, ∃ r ∈ D, (order hy).Le r p ∧ (order hy).Le r q

namespace Systems

theorem of_sequence (hf : ZFSet.IsFunc ZFSet.omega (order hy).P f)
    (hd : ∀ i j : ℕ, i ≤ j → (order hy).Le (apply f (zfNat j)) (apply f (zfNat i))) :
    Systems hy (ran f) := by
  refine ⟨fun a ha ↦ ?_, fun a ha b hb ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := (ran_omega hf).mp ha
    exact apply_mem_codomain hf (zfNat_mem_omega i)
  obtain ⟨i, rfl⟩ := (ran_omega hf).mp ha
  obtain ⟨j, rfl⟩ := (ran_omega hf).mp hb
  exact ⟨_, (ran_omega hf).mpr ⟨max i j, rfl⟩,
    hd _ _ (le_max_left _ _), hd _ _ (le_max_right _ _)⟩

variable (h : Systems hy D)
include h

theorem graph (hp : p ∈ D) : fst p ⊆ ZFSet.sUnion (dom D) :=
  fun _ hx ↦ ZFSet.mem_sUnion.mpr
    ⟨_, mem_dom.mpr ⟨_, (pair_eq (h.sub hp)).symm ▸ hp⟩, hx⟩

theorem promises (hp : p ∈ D) : snd p ⊆ ZFSet.sUnion (ran D) :=
  fun _ hx ↦ ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, (pair_eq (h.sub hp)).symm ▸ hp⟩, hx⟩

theorem fn : IsFunction (ZFSet.sUnion (dom D)) := by
  constructor
  · intro z hz
    obtain ⟨F, hF, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨B, hp⟩ := mem_dom.mp hF
    exact ((pair_mem_conditions hy).mp (h.sub hp)).fn.1 z hz
  intro x b c hb hc
  obtain ⟨F, hF, hb⟩ := ZFSet.mem_sUnion.mp hb
  obtain ⟨B, hp⟩ := mem_dom.mp hF
  obtain ⟨F', hF', hc⟩ := ZFSet.mem_sUnion.mp hc
  obtain ⟨B', hq⟩ := mem_dom.mp hF'
  obtain ⟨r, hr, hl, hl'⟩ := h.directed _ hp _ hq
  have hs := graph_sub hl
  have hs' := graph_sub hl'
  rw [fst_pair] at hs hs'
  exact (good (h.sub hr)).fn.2 x b c (hs hb) (hs' hc)

theorem sub_graph :
    ZFSet.sUnion (dom D) ⊆ ZFSet.prod (ZFSet.prod (aleph1In V) Y) (zfNat 2) := by
  intro z hz
  obtain ⟨F, hF, hz⟩ := ZFSet.mem_sUnion.mp hz
  obtain ⟨B, hp⟩ := mem_dom.mp hF
  exact ((pair_mem_conditions hy).mp (h.sub hp)).sub hz

theorem gather (hp : p ∈ D) {s : Set ZFSet.{u}} (hs : s.Finite)
    (ha : ∀ z ∈ s, Active (ZFSet.sUnion (dom D)) (fst z)) :
    ∃ q ∈ D, (order hy).Le q p ∧ ∀ z ∈ s, Active (fst q) (fst z) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, (order hy).le_refl _ (h.sub hp), by simp⟩
  | @insert z s _ _ ih =>
    obtain ⟨q, hq, hl, hq'⟩ := ih fun t ht ↦ ha _ (Set.mem_insert_of_mem z ht)
    obtain ⟨u, hu, he⟩ := ha z (Set.mem_insert _ _)
    obtain ⟨F, hF, hu⟩ := ZFSet.mem_sUnion.mp hu
    obtain ⟨B, hb⟩ := mem_dom.mp hF
    obtain ⟨r, hr, ht, ht'⟩ := h.directed _ hq _ hb
    refine ⟨r, hr, ht.trans hl, fun t hts ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hts with rfl | hm
    · have hh := graph_sub ht'
      rw [fst_pair] at hh
      exact ⟨_, hh hu, he⟩
    exact (hq' t hm).mono (graph_sub ht)

theorem valid : Valid (assignments V Y) (ZFSet.sUnion (dom D)) (ZFSet.sUnion (ran D)) := by
  intro b hb a ha he k hk
  obtain ⟨B, hB, hb⟩ := ZFSet.mem_sUnion.mp hb
  obtain ⟨F, hp⟩ := mem_ran.mp hB
  obtain ⟨hm, -, hf, hd⟩ :=
    (mem_finPartialFunsIn aleph1In_mem (lists_mem (patterns_mem hy))).mp ha
  obtain ⟨q, hq, hl, hq'⟩ := h.gather hp
    (isFiniteIn_of_isFunction_dom_finite hm hf hd).finite fun z hz ↦ (he z hz).1
  have hs := promises_sub hl
  rw [snd_pair] at hs
  obtain ⟨n, hn, hkn, ht⟩ := (good (h.sub hq)).valid b (hs hb) a ha
    (fun z hz ↦ ⟨hq' z hz, (he z hz).2⟩) k hk
  exact ⟨n, hn, hkn, ht.mono (h.graph hq)⟩

theorem mem (hm : D ∈ V) (hc : IsCountableIn V D) :
    ZFSet.pair (ZFSet.sUnion (dom D)) (ZFSet.sUnion (ran D)) ∈ (order hy).P := by
  apply Good.mem
  refine ⟨sUnion_mem (dom_mem hm), h.sub_graph, h.fn,
    dom_countable (sUnion_mem (dom_mem hm)) ?_, sUnion_mem (ran_mem hm), ?_, ?_, h.valid⟩
  · refine isCountableIn_sUnion_of_isCountableIn (dom_mem hm) (dom_countable hm hc) ?_
    intro F hF
    obtain ⟨B, hp⟩ := mem_dom.mp hF
    exact ((pair_mem_conditions hy).mp (h.sub hp)).countable
  · intro z hz
    obtain ⟨B, hB, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨F, hp⟩ := mem_ran.mp hB
    exact ((pair_mem_conditions hy).mp (h.sub hp)).bp hz
  · refine isCountableIn_sUnion_of_isCountableIn (ran_mem hm) (ran_countable hm hc) ?_
    intro B hB
    obtain ⟨F, hp⟩ := mem_ran.mp hB
    exact ((pair_mem_conditions hy).mp (h.sub hp)).bc

theorem le (hm : D ∈ V) (hc : IsCountableIn V D) (hp : p ∈ D) :
    (order hy).Le (ZFSet.pair (ZFSet.sUnion (dom D)) (ZFSet.sUnion (ran D))) p := by
  refine le_iff.mpr ⟨h.mem hm hc, h.sub hp, ?_⟩
  rw [fst_pair, snd_pair]
  exact ⟨h.graph hp, h.promises hp⟩

end Systems

/-- Decreasing countable chains have a lower bound given by their union. -/
theorem closed (hy : Y ∈ V) : IsCountablyClosedIn V (order hy) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hfun hd
  have h : Systems hy (ran f) := by
    refine Systems.of_sequence hfun ?_
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact (order hy).le_refl _ (hd i).mem_right
    | succ j _ ih => exact (hd j).trans ih
  have hc := hasInjectionIn_ran_of_func omega_mem hf hfun
  exact ⟨_, h.mem (ran_mem hf) hc, fun n ↦ h.le (ran_mem hf) hc ((ran_omega hfun).mpr ⟨n, rfl⟩)⟩

end TopologyByExample.Forcing.FinalRows
