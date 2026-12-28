/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.ChainStates
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Complete
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Recording a chain meeting dense tasks

At each countable ordinal allow a definable request for the next scheme
depending on all the schemes already chosen. Impose such a request if a
common refinement meeting it is possible. Dense tasks can then be met
by further refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace.Chain

open TransitiveModel
open CaptureGuides (Schedule total)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B I Y C J b f δ : ZFSet.{u}}
  {P : (ZFSet.{u} → Prop) → Prop} {Δ : ZFSet.{u} → ZFSet.{u} → Prop}
  {Act : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Ask the schedule to include a single additional scheme. -/
def request (B : ZFSet.{u}) (Act : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (δ C H : ZFSet.{u}) : Prop :=
  ∃ b ∈ B, b ∈ H ∧ Act δ C b

/-- The stages of a chain with a prescribed additional task. -/
abbrev Stages (V : Set ZFSet.{u}) [TransitiveModel V] (S B : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (Y C : ZFSet.{u})
    (Act : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (f : ZFSet.{u}) :=
  Schedule V (states V S B P Y) C (request B Act) f

/-- If a scheme satisfying the request can be adjoined, one is adjoined. -/
theorem Stages.accept (h : Stages V S B P Y C Act f) (hs : Stored V S B)
    (hδ : δ ∈ aleph1In V) (hb : b ∈ B) (hv : Scheme S B P (row b))
    (he : ∀ g ∈ apply f δ, Stronger S b g Y) (ha : Act δ (apply f δ) b) :
    ∃ b ∈ apply f (insert δ δ), Act δ (apply f δ) b := by
  obtain ⟨_, _, ⟨b', _, hb', ha⟩, hh⟩ := h.chosen _ hδ _
    (singleton_mem (trans hs.tests hb)) ⟨b, hb, ZFSet.mem_singleton.mpr rfl, ha⟩
    ⟨_, extend_state hs (h.state hδ) hb hv he, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
      fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inl (ZFSet.mem_singleton.mp h))⟩
  exact ⟨b', hh hb', ha⟩

/-- The entire sequence generates a single chain. -/
theorem Stages.chain (h : Stages V S B P Y C Act f) (hs : Stored V S B) :
    Chain S B P (total f) Y := by
  have hr {p} (hp : p ∈ ran f) : ∃ α ∈ aleph1In V, apply f α = p := by
    obtain ⟨α, he⟩ := mem_ran.mp hp
    exact ⟨α, (ZFSet.pair_mem_prod.mp (h.func.1 he)).1,
      apply_eq_of_mem (isFunction_of_isFunc h.func) he⟩
  have hz := omega_subset_aleph1In (M := V) ZFSet.omega_zero
  refine union_of_states hs ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc h.func hz⟩⟩ ?_ ?_
  · intro p hp
    obtain ⟨α, hα, rfl⟩ := hr hp
    exact h.state hα
  intro p hp q hq
  obtain ⟨α, hα, rfl⟩ := hr hp
  obtain ⟨β, hβ, rfl⟩ := hr hq
  exact h.comparable hα hβ

private theorem dense_def (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (ht : Tasks V J Δ) :
    Definable1 V fun j ↦ Dense S B P (Δ j) Y := by
  let Good g := g ∈ B ∧ Scheme S B P (row g)
  have hB := hs.tests
  have hg : Definable1 V Good := scheme_def F hs hP hi
  have hr := stronger_def hs.domain (trans hB hP.letters)
  have hd : Definable1 V fun j ↦ ∀ g ∈ B, Good g →
      ∃ b ∈ B, Good b ∧ Stronger S b g Y ∧ Δ j b := by zfdef [hg, hr, ht.defn]
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · intro h g hg hv
    obtain ⟨b, hb, hh, he⟩ := h g hg ⟨hg, hv⟩
    exact ⟨b, hb, hh.2, he⟩
  intro h g hg hv
  obtain ⟨b, hb, hh, he⟩ := h g hg hv.2
  exact ⟨b, hb, ⟨hb, hh⟩, he⟩

/-- Schedule ordinary dense tasks and the additional requests in one recursion. -/
theorem schedule (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hc : C ∈ states V S B P Y)
    (hd : Definable3 V Act) (ht : Tasks V J Δ) :
    ∃ f, Stages V S B P Y C Act f ∧ Meets S B P (total f) J Δ Y := by
  have hB := hs.tests
  have ha : Definable3 V (request B Act) := by unfold request; zfdef [hd]
  let T (j D : ZFSet.{u}) := Dense S B P (Δ j) Y → ∃ b ∈ D, Δ j b
  have ht' : Tasks V J T :=
    ⟨ht.mem, ht.some, ht.size, by unfold T; zfdef [dense_def F hs hP hi ht, ht.defn]⟩
  obtain ⟨f, hf, hh⟩ := CaptureGuides.schedule (states_mem F hs hP hi) hc ha
    (fun _ ↦ union_state hs) ht' (by
      intro A hA j _
      by_cases h : Dense S B P (Δ j) Y
      · obtain ⟨hm, ht, hh⟩ := (state_iff hs).mp hA
        obtain ⟨b, hb, hv, he⟩ := hh.limit F.alg hs hP hm ht
        obtain ⟨d, hd, hv, hr, hΔ⟩ := h b hb hv
        exact ⟨_, extend_state hs hA hd hv (fun _ h ↦ Refines.trans hr (he _ h)),
          fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ ↦ ⟨d, ZFSet.mem_insert _ _, hΔ⟩⟩
      exact ⟨A, hA, fun _ h ↦ h, fun h' ↦ (h h').elim⟩)
  refine ⟨f, hf, fun j hj h ↦ ?_⟩
  obtain ⟨δ, hδ, hh⟩ := hh j hj
  obtain ⟨b, hb, he⟩ := hh h
  exact ⟨b, hf.subset hδ hb, he⟩

end TopologyByExample.Forcing.Capture.Trace.Chain
