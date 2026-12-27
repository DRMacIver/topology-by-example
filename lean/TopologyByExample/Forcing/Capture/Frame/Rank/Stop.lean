/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Approximate
public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin

/-!
# Countably many simultaneous Borel recurrences

For a monotone operator acting separately on each parameter, lack of
change at one parameter persists. On a countable set of indices, if
the operator preserves measurability of the sections, the trace chain
condition then gives uniform closure at a countable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m n l f g t A B C D σ α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
variable {T H s : ZFSet.{u}} {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Monotonicity tested at one parameter at a time. -/
def Pointwise (V : Set ZFSet.{u}) (I T : ZFSet.{u})
    (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ A ∈ V, ∀ B ∈ V, ∀ t ∈ T, (∀ s ∈ I, ZFSet.pair s t ∈ A → ZFSet.pair s t ∈ B) →
    ∀ s ∈ I, F A s t → F B s t

/-- A coordinate that changes at a given stage. -/
def Change (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (H s α t : ZFSet.{u}) : Prop :=
  F (apply H α) s t ∧ ZFSet.pair s t ∉ apply H α

namespace Chain

variable (h : Chain V I T F H)
include h

/-- A given coordinate changes at most once. -/
theorem disjoint (hs : s ∈ I) (ht : t ∈ T) (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V)
    (ha : Change F H s α t) (hb : Change F H s β t) : α = β := by
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ)
    with e | e | e
  · exact (hb.2 ((h.iff _ hβ _ hs _ ht).mpr ⟨_, e, ha.1⟩)).elim
  · exact e
  · exact (ha.2 ((h.iff _ hα _ hs _ ht).mpr ⟨_, e, hb.1⟩)).elim

/-- Any closed slice contains all the approximations at that parameter. -/
theorem bound (hp : Pointwise V I T F) (ha : A ∈ V) (ht : t ∈ T)
    (hc : ∀ s ∈ I, F A s t → ZFSet.pair s t ∈ A) (hβ : β ∈ aleph1In V) :
    ∀ s ∈ I, ZFSet.pair s t ∈ apply H β → ZFSet.pair s t ∈ A := by
  revert hβ
  induction β using ZFSet.inductionOn with
  | h β ih =>
    intro hβ s hs he
    obtain ⟨γ, hγ, hh⟩ := (h.iff _ hβ _ hs _ ht).mp he
    have hv := smaller hβ hγ
    exact hc s hs (hp _ (h.stage hv) _ ha _ ht (ih _ hγ hv) s hs hh)

/-- If there is a change at a parameter, there was some change at every earlier stage. -/
theorem earlier (hp : Pointwise V I T F) (ht : t ∈ T)
    (hβ : β ∈ aleph1In V) (hα : α ∈ β) (hb : ∃ s ∈ I, Change F H s β t) :
    ∃ s ∈ I, Change F H s α t := by
  by_contra hn
  obtain ⟨s, hs, hf, hh⟩ := hb
  have ha := h.stage (smaller hβ hα)
  have hc : ∀ s ∈ I, F (apply H α) s t → ZFSet.pair s t ∈ apply H α :=
    fun s hs he ↦ by_contra fun h ↦ hn ⟨s, hs, he, h⟩
  exact hh (h.mono hβ hα (hc _ hs
    (hp _ (h.stage hβ) _ ha _ ht (h.bound hp ha ht hc hβ) _ hs hf)))

/-- A countable stage closes the recurrence simultaneously along a chart.
The full parameter set need not be a finite power. It suffices to check
Borel measurability of changes after pulling them back along the chart. -/
theorem stabilizesAlong (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hc : TraceCCC V X)
    (hi : IsCountableIn V I) (hp : Pointwise V I T F)
    {b : ZFSet.{u} → ZFSet.{u}} (db : Definable2 V fun y t ↦ y = b t)
    (mb : ∀ t ∈ V, b t ∈ V) (bt : ∀ t ∈ tuples V X m, b t ∈ T)
    (hb : ∀ α ∈ aleph1In V, ∀ s ∈ I, Test V X m fun t ↦ Change F H s α (b t)) :
    ∃ α ∈ aleph1In V, ∀ t ∈ tuples V X m, ∀ s ∈ I, F (apply H α) s (b t) →
      ZFSet.pair s (b t) ∈ apply H α := by
  have hv := trans (omega_mem (M := V)) hm
  have hf := h.step
  have hh := h.mem
  have hi' := h.indices
  have hd : Definable3 V (Change F H) := by unfold Change; zfdef [hf, def_app, app_mem]
  have hr : Definable2 V fun α t ↦ ∃ s ∈ I, Change F H s α (b t) := by zfdef [hd, db, mb]
  suffices he : ∃ α ∈ aleph1In V, ∀ t ∈ tuples V X m, ¬ ∃ s ∈ I, Change F H s α (b t) by
    obtain ⟨α, hα, ha⟩ := he
    exact ⟨_, hα, fun _ ht s hs h ↦ by_contra fun hn ↦ ha _ ht ⟨s, hs, h, hn⟩⟩
  refine stop hx hm hr (fun _ hβ _ hα _ ht ↦ h.earlier hp (bt _ ht) hβ hα) fun n hn f hg ↦ ?_
  have hnv := trans (omega_mem (M := V)) hn
  have hfv := hg.mem
  have he : Definable3 V fun s α t ↦ Change F H s α (b (apply f t)) := by
    zfdef [hd, db, mb, def_app, app_mem]
  suffices ht : EventuallyThin V X n fun α t ↦ ∃ s ∈ I, Change F H s α (b (apply f t)) by
    obtain ⟨α, hα, h⟩ := ht
    exact ⟨_, hα, h _ hα (fun _ h ↦ h)⟩
  apply CaptureRank.union hx hnv hi' hi he
  intro s hs
  have hsv := trans hi' hs
  have hd' : Definable2 V fun α t ↦ Change F H s α (b (apply f t)) := by zfdef [he]
  exact of_disjoint hx hn hc hd' (fun α hα ↦ hg.pull hx hv hnv (hb _ hα s hs))
    fun _ hα _ hβ _ ht ↦ h.disjoint hs (bt _ (apply_mem_codomain hg.func ht)) hα hβ

end Chain

/-- Borel measurability in the tuple at each index. -/
def Slices (V : Set ZFSet.{u}) [TransitiveModel V] (X m I A : ZFSet.{u}) : Prop :=
  ∀ s ∈ I, Test V X m fun t ↦ ZFSet.pair s t ∈ A

namespace Chain

variable (h : Chain V I (tuples V X m) F H)
include h

/-- Every countable approximation has measurable slices. -/
theorem slices (hx : X ∈ V) (hm : m ∈ V)
    (hb : ∀ A ∈ V, Slices V X m I A → ∀ s ∈ I, Test V X m (F A s))
    (hα : α ∈ aleph1In V) : Slices V X m I (apply H α) := by
  have hf := h.step
  have hh := h.mem
  have hi := h.indices
  refine Chain.induction (P := Slices V X m I) hα fun β hβ ih s hs ↦ ?_
  have hys := trans hi hs
  have hd : Definable2 V fun γ t ↦ F (apply H γ) s t := by zfdef [hf, def_app, app_mem]
  exact (Test.ex hx hm (trans aleph1In_mem hβ) (isCountableIn_of_mem_aleph1In hβ)
    hd fun _ hγ ↦ hb _ (h.stage (smaller hβ hγ)) (ih _ hγ) s hs).of_iff
      fun _ ht ↦ (h.iff _ hβ _ hs _ ht).symm

/-- There is a countable rank at which the step adds no pair. -/
theorem stabilizes (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hc : TraceCCC V X)
    (hi : IsCountableIn V I) (hp : Pointwise V I (tuples V X m) F)
    (hb : ∀ A ∈ V, Slices V X m I A → ∀ s ∈ I, Test V X m (F A s)) :
    ∃ α ∈ aleph1In V, ∀ t ∈ tuples V X m, ∀ s ∈ I, F (apply H α) s t →
      ZFSet.pair s t ∈ apply H α := by
  have hv := trans (omega_mem (M := V)) hm
  refine h.stabilizesAlong hx hm hc hi hp (b := id) (by unfold id; zfdef)
    (fun _ ht ↦ ht) (fun _ ht ↦ ht) fun α hα s hs ↦ ?_
  have ha := h.slices hx hv hb hα
  exact (hb _ (h.stage hα) ha s hs).and ((ha s hs).not hx hv) hx hv

end Chain

end TopologyByExample.Forcing.CaptureRank
