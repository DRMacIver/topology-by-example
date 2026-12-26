/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Single
public import TopologyByExample.Forcing.NoNewReals.Induct

/-!
# Preservation of countable sets

The lower bound of the single-model series is below an element of
each dense set in the submodel. In particular the marking forcing
adds no countable subsets of ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The marking order has total master conditions. -/
theorem Sound.masters (h : Sound P A) (hf : Quiet P) :
    NoNewReals.HasMasters (poset P h.mem) := by
  intro p hp l hl
  obtain ⟨θ, K, hk, h'⟩ := exists_model_list (V := M.carrier) (p :: l) fun x hx ↦ by
    rcases List.mem_cons.mp hx with rfl | hx
    · exact trans (conditions_mem P h.mem) hp
    exact hl _ hx
  have hpk := h' _ List.mem_cons_self
  obtain ⟨Q, hQ⟩ := h.single hf hk hp hpk paths_empty (empty_mem _) (clear_empty hp)
  refine ⟨_, _, hk, fun _ hx ↦ h' _ (List.mem_cons_of_mem _ hx), _, hQ.below hQ.start,
    fun D hd hs hd' ↦ ?_⟩
  obtain ⟨q, hq, -, hq'⟩ := hQ.full D hd hs hd'
  exact ⟨_, hq, hQ.below hq'⟩

/-- The marking order adds no countable subsets of old sets. -/
theorem Sound.quiet (h : Sound P A) (hf : Quiet P) : Quiet (poset P h.mem) :=
  fun _ hg ↦ ⟨subset_genericExtension _ hg.one_mem, (h.masters hf).noNew _ hg⟩

end TopologyByExample.Forcing.CaptureMarks
