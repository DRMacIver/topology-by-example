/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Labels
public import TopologyByExample.Forcing.Capture.Steps.Wide.Possible

/-!
# Countable support of an event with countable interpretations

First cover all labels that can appear by one old countable set.
For each such label choose a maximal antichain in the positive column.
The union of their supports works for all generic filters at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

open CaptureEvents

/-- Positive decisions can be witnessed on countably many conditions. -/
theorem thin_columns (hc : HasCCC M.carrier P) (he : Code P X E)
    (hy : Y ∈ M.carrier) (hc' : IsCountableIn M.carrier Y) :
    ∃ S ∈ M.carrier, S ⊆ P.P ∧ IsCountableIn M.carrier S ∧
      ∀ G, IsGeneric P G → ∀ t ∈ Y, Happens E G t → ∃ p ∈ S, p ∈ G ∧ At E p t := by
  have hP := P.P_mem
  have hE := he.mem
  let R (t A : ZFSet.{u}) := (∀ p ∈ A, At E p t) ∧
    ∀ p ∈ P.P, At E p t → ∃ q ∈ A, P.Compat p q
  have hcomp : Definable2 M.carrier P.Compat := (P.delta0_compat 0 1).toDefinable
  have hd : Definable2 M.carrier R := by unfold R; zfdef [def_at, hcomp]
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hy (antichainsIn_mem P) hd (by
    intro t ht
    have htv := trans hy ht
    have hm : ZFSet.sep (fun p ↦ At E p t) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [def_at]) hP
    obtain ⟨A, ha, hs, h⟩ := exists_max_antichain_in_subset P hm ZFSet.sep_subset
    exact ⟨_, ha, fun _ hp ↦ (ZFSet.mem_sep.mp (hs hp)).2,
      fun _ hp ht ↦ h _ (ZFSet.mem_sep.mpr ⟨hp, ht⟩)⟩)
  have hanti : ∀ A ∈ ran f, A ∈ M.carrier ∧ P.IsAntichain A := by
    intro A ha
    exact (mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hff.1 (mem_ran.mp ha).choose_spec)).2
  have hr := ran_mem hf
  refine ⟨_, sUnion_mem hr, ?_, isCountableIn_sUnion_of_isCountableIn hr
    (countable_range hy hc' hf hff)
    (fun _ ha ↦ hc _ (hanti _ ha).1 (hanti _ ha).2), ?_⟩
  · intro p hp
    obtain ⟨A, ha, hh⟩ := ZFSet.mem_sUnion.mp hp
    exact (hanti _ ha).2.1 hh
  rintro G hg t ht ⟨p, hp, hp'⟩
  have hr := mem_ran.mpr ⟨_, graph hff ht⟩
  obtain ⟨ha, hs⟩ := hanti _ hr
  have hq : Definable1 M.carrier fun q ↦ ∃ r ∈ apply f t, P.Le q r := by
    zfdef [le_def P]
  obtain ⟨q, hq, ⟨r, hr', hqr⟩, -⟩ := hg.meets_definable_denseBelow hp hq (by
    intro u hu hup
    obtain ⟨r, hr, v, hv, hvu, hvr⟩ := (hh _ ht).2 _ hu (he.down hup hp')
    exact ⟨_, hv, hvu, _, hr, hvr⟩)
  exact ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hr, hr'⟩, hg.upward hq (hs.1 hr') hqr, (hh _ ht).1 _ hr'⟩

/-- Write an event as a name using the indicated labels and conditions. -/
theorem write_name (ho : P.one = ∅) (he : Code P X E)
    (hy : Y ∈ M.carrier) (hxy : Y ⊆ X) (hs : S ∈ M.carrier) (hs' : S ⊆ P.P)
    (h : ∀ G, IsGeneric P G → ∀ t, Happens E G t → t ∈ Y ∧ ∃ p ∈ S, p ∈ G ∧ At E p t) :
    ∃ a ∈ M.carrier, a ⊆ ZFSet.prod (checks ∅ Y) S ∧
      (∀ G, IsGeneric P G → val G a = eval X E G) ∧ a ⊆ ZFSet.prod (checks ∅ X) P.P := by
  have hE := he.mem
  let R z p := ∃ t ∈ Y, z = check ∅ t ∧ At E p t
  have hd : Definable2 M.carrier R := by
    have hc : Definable2 M.carrier (fun c x ↦ c = check ∅ x) :=
      ((definable2_check (M := M.carrier) (empty_mem _)).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    unfold R
    zfdef [hc, def_at]
  refine ⟨_, pairSep_mem hd (checks_mem (empty_mem _) hy) hs, Filling.pairSep_subset, ?_, ?_⟩
  · intro G hg
    have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
    apply ZFSet.ext
    intro t
    rw [he.eval_iff, mem_val]
    constructor
    · rintro ⟨z, p, hp, hp', rfl⟩
      obtain ⟨-, -, t, -, rfl, ht⟩ := Filling.pair_mem_pairSep.mp hp
      rw [val_check h0]
      exact ⟨_, hp', ht⟩
    intro ht
    obtain ⟨ht, p, hp, hp', hh⟩ := h _ hg t ht
    exact ⟨_, p, Filling.pair_mem_pairSep.mpr ⟨mem_checks.mpr ⟨_, ht, rfl⟩, hp, _, ht, rfl, hh⟩,
      hp', val_check h0 t⟩
  intro z hz
  obtain ⟨_, _, p, hp, rfl, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨mem_checks.mpr ⟨_, hxy ht, rfl⟩, hs' hp⟩


end TopologyByExample.Forcing.CaptureBranch
