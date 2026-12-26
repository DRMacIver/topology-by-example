/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Successor
public import TopologyByExample.Forcing.NoNewReals.Induct

/-!
# Starting with the trivial trace

Choose the base model in the ground so its lift contains prescribed
parameters in a horizontal extension. At the initial vertical order
the singleton trace and all its master requirements are automatic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages

/-- A list of parameters in an extension can be covered by the
interpretations of a list of ground names. -/
theorem list_names {P : ForcingPoset M.carrier} (hg : IsGeneric P G)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ (M.extend _ hg).carrier) :
    ∃ d : List ZFSet.{u}, (∀ x ∈ d, x ∈ M.carrier) ∧
      ∀ K, (∀ x ∈ d, x ∈ K) → ∀ x ∈ l, x ∈ genericSubmodel P K G := by
  induction l with
  | nil => exact ⟨[], by simp, by simp⟩
  | cons x l ih =>
    obtain ⟨τ, ht, hn, he⟩ := hl x (by simp)
    obtain ⟨d, hd, hh⟩ := ih fun _ h ↦ hl _ (List.mem_cons_of_mem _ h)
    refine ⟨τ :: d, ?_, ?_⟩
    · intro t h
      rcases List.mem_cons.mp h with rfl | h
      exacts [ht, hd _ h]
    intro K hk y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hk τ (by simp), hn, he⟩
    exact hh K (fun _ h ↦ hk _ (List.mem_cons_of_mem _ h)) _ hy

/-- Choose a base model and outer tower covering the prescribed list. -/
theorem choose_bundle (hx : Λ.Context X) {hi : i ∈ Λ.δ}
    (hg : IsGeneric (Λ.hor hi) G) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ (Λ.world hg).carrier) :
    ∃ θ θ' K n, Bundle Λ X θ θ' K n ∧ ∅ ∈ K ∧ i ∈ K ∧ ∀ x ∈ l, x ∈ Λ.view hg K := by
  obtain ⟨d, hd, hh⟩ := list_names hg l hl
  obtain ⟨θ, K, hk, hv⟩ := exists_model_list (V := M.carrier) (X :: ∅ :: i :: d) (by
    intro x hx'
    simp only [List.mem_cons] at hx'
    rcases hx' with rfl | rfl | rfl | h
    exacts [hx.mem, empty_mem _, trans Λ.mem hi, hd _ h])
  have hxk := hk.countable_subset (hv X (by simp)) hx.countable
  have hkm := hk.elem.1
  obtain ⟨θ', N, hn, hv'⟩ := exists_model_list (V := M.carrier) [K, X] (by simp [hkm, hx.mem])
  have hkn := hn.hered (hv' K (by simp))
  have hxn := hn.countable_subset (hv' X (by simp)) hx.countable
  have hs : insert K X ⊆ heredCardLtIn M.carrier θ' := by
    intro x h
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    exacts [hkn, hn.hered (hxn h)]
  obtain ⟨n, ht⟩ := NoNewReals.exists_tower hn.mem hn.regular hn.large Λ.mem Λ.ord
    hkm hk.elem.2.1 hkn (insert_mem hkm hx.mem) (isCountableIn_insert hkm hx.mem hx.countable) hs
  exact ⟨θ, θ', K, n, ⟨hx, hk, hxk, ht⟩, hv ∅ (by simp), hv i (by simp),
    hh _ (fun x h ↦ hv x (by simp [h]))⟩

/-- All conditions of the initial order form a trace. -/
theorem initial_trace (hk : ∅ ∈ K) : Trace (start V) K {∅} := by
  refine ⟨fun _ h ↦ ⟨h, (ZFSet.mem_singleton.mp h).symm ▸ hk⟩,
    fun _ _ _ _ h ↦ h.mem_right, fun D _ hs hd ↦ ?_⟩
  obtain ⟨d, h, -⟩ := hd _ (start V).one_mem_P
  exact ⟨_, h, hs h⟩

/-- The empty condition is simultaneously a bound and a master. -/
theorem initial_positive (ht : ∀ N ∈ T, ∅ ∈ N) : Positive (start V) T {∅} := by
  have hp : ∅ ∈ (start V).P := (start V).one_mem_P
  refine ⟨∅, ZFSet.mem_inter.mpr ⟨mem_masters.mpr ⟨hp, fun N hn ↦ ⟨hp, ?_⟩⟩,
    mem_bounds.mpr ⟨hp, fun q hq ↦ ?_⟩⟩⟩
  · intro D _ hs hd r hr
    obtain ⟨d, h, -⟩ := hd _ hp
    have he : d = ∅ := ZFSet.mem_singleton.mp (hs h)
    subst d
    exact ⟨_, ZFSet.mem_inter.mpr ⟨h, ht N hn⟩, _, hr.mem_left, .refl hr.mem_left, hr⟩
  rw [ZFSet.mem_singleton.mp hq]
  exact .refl hp

/-- The first order has the singleton trace as an admissible starting point. -/
theorem Bundle.initial (h : Bundle Λ X θ θ' K n) {h₀ : ∅ ∈ Λ.δ}
    (hg : IsGeneric (Λ.hor h₀) G) (h0 : ∅ ∈ K) (i : ZFSet.{u}) :
    Seed hg K n i {∅} := by
  have hm := h.base.sub hg h.model h.sub h0 h0
  have hs := h.lift_subset hg h0 hm
  have he : Λ.order hg = start (Λ.world hg).carrier :=
    record_inj ((Λ.live hg).code.symm.trans (Λ.at_zero (Λ.empty hg)).code)
  refine ⟨(h.lift_aux hg h0).finite_mem hs
    (Set.finite_singleton ∅ |>.subset fun _ h ↦ ZFSet.mem_singleton.mp h)
    (fun _ ht ↦ (ZFSet.mem_singleton.mp ht).symm ▸ hs), ?_, ?_⟩
  · rw [he]
    exact initial_trace hm
  rw [he]
  apply initial_positive
  intro N hn
  obtain ⟨N', hv, rfl⟩ := (lifts_family _ _ _ _).mp hn
  exact view_mono _ hg.one_mem (h.member hv).2 hm

end TopologyByExample.Forcing.CaptureNoNew
