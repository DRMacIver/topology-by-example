/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.UniformOrder

/-!
# A formula specifying each neighbourhood stage

The initial filter determines both the earlier rows and the name
for a proposed set of centres. The formula for the order is total,
even when no induction hypotheses on the earlier rows are assumed.
This allows the choice of names to precede the ccc argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel TreePoset

/-- The local rule at each stage that is not reserved for the forcing axiom. -/
def Rule (V : Set ZFSet.{u}) [TransitiveModel V] (W v B m d g Z R : ZFSet.{u}) : Prop :=
  let H := square W v B g d
  let D := targets d (apply v (apply m d)) Z
  (d ∈ B → BlockRule V W d H D (apply v d) R) ∧
    (d ∉ B → ColourRule V W d H (apply v d) R)

/-- The variables arrive in the order used by the maximum principle for iterands. -/
theorem uniform_rule : Uniform.{u} fun V _ ρ ↦
    Rule V (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 3) (ρ 2) (ρ 1) (ρ 0) := by
  dsimp only [Rule]
  uform_auto [term_targets, term_square, uniform_blockRule, uniform_colourRule]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W v B m d g Z R : ZFSet.{u}}

theorem exists_rule (hw : W ∈ V) (hv : v ∈ V) (hB : B ∈ V) (hm : m ∈ V)
    (hd : d ∈ V) (hg : g ∈ V) (hz : Z ∈ V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Rule V W v B m d g Z R := by
  have hh := square_mem hw hv hB hg hd
  have ht := targets_mem hd (apply_mem hv (apply_mem hm hd)) hz
  have he := apply_mem hv hd
  by_cases hb : d ∈ B
  · obtain ⟨R, hr, hs, hp⟩ := exists_presentation (blockOrder hd hh ht) hw he
    exact ⟨_, hr, hs, fun _ ↦ (blockRule_iff hd hh ht).mpr hp, fun hn ↦ (hn hb).elim⟩
  obtain ⟨R, hr, hs, hp⟩ := exists_presentation (colourOrder hd hh) hw he
  exact ⟨_, hr, hs, fun h ↦ (hb h).elim, fun _ ↦ (colourRule_iff hd hh).mpr hp⟩

theorem Rule.bounded (h : Rule V W v B m d g Z R) (hw : W = aleph1In V)
    (hv : v ∈ V) (hB : B ∈ V) (hm : m ∈ V) (hd : d ∈ V) (hg : g ∈ V) (hz : Z ∈ V)
    (he : Labels V d W (apply v d)) (o : ZFSet.IsOrdinal d)
    (hs : Sound V d (square W v B g d)) : BoundedPreorder V W R := by
  have hh := square_mem he.width hv hB hg hd
  by_cases hb : d ∈ B
  · have ht := apply_mem hv (apply_mem hm hd)
    have hb' := (blockRule_iff hd hh (targets_mem hd ht hz)).mp (h.1 hb)
    exact hb'.block_bounded he hw o hs targets_sub (targets_countable hd ht hz)
  exact ((colourRule_iff hd hh).mp (h.2 hb)).colour_bounded he hw hs

end TopologyByExample.Forcing.DowCompacta
