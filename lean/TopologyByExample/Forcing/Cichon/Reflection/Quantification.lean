/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Interpret

/-!
# Quantification at a generic point

To read a universal quantifier it is sufficient to detect a visible
witness to any failure. For set inclusion this reduces the comparison
of all names to a comparison on the visible real names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v w

open Filter hiding map_inf map_bot map_top map_sup
open Preparation

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

theorem eventually_inf_visible {A : Type v} {I : Type w} (hc : BooleanCCC B)
    (e : A ↪ ZFSet.{u}) (d : I → ZFSet.{u}) (F : A → I → B) :
    ∀ᶠ t in frames B, ∀ a, e a ∈ t.s.carrier →
      (t.w (⨅ i, F a i) ↔ ∀ i, d i ∈ t.s.carrier → t.w (F a i)) := by
  filter_upwards [eventually_join_visible hc e d fun a i => (F a i)ᶜ] with t ht a ha
  refine ⟨fun h i _ => OrderHomClass.mono t.w (iInf_le _ i) h, fun h => ?_⟩
  by_contra hn
  have hw : t.w (⨆ i, (F a i)ᶜ) := by
    rw [← compl_iInf, map_compl']
    exact hn
  obtain ⟨i, hi, hw'⟩ := (ht a ha).mp hw
  rw [map_compl'] at hw'
  exact hw' (h i hi)

theorem eventually_inclusion (hc : BooleanCCC B) (R : RealName B → RealName B → B) :
    ∀ᶠ t in frames B, ∀ x z, t.visible x → t.visible z →
      (t.w (⨅ y, R x y ⇨ R z y) ↔ ∀ y, t.visible y → t.w (R x y) → t.w (R z y)) := by
  filter_upwards [eventually_inf_visible hc (paired (nameCode B) (nameCode B)) (nameCode B)
    fun a y => R a.1 y ⇨ R a.2 y] with t ht x z hx hz
  refine (ht (x, z) (t.s.pair_mem hx hz)).trans ?_
  refine forall_congr' fun y => imp_congr_right fun _ => ?_
  rw [himp_eq, map_sup, map_compl']
  change (t.w (R z y) ∨ ¬ t.w (R x y)) ↔ _
  rw [or_comm, ← imp_iff_not_or]

end TopologyByExample.Forcing.Reflection
