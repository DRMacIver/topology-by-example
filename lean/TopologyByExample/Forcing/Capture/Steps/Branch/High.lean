/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Marks
public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# High levels meet countably many dense requirements

Take a maximal antichain of witnesses for each requirement. Above the
levels defining all its members, each cone refines a member. The levels
needed for countably many requirements have a countable upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

open CaptureVertices

/-- A system of height ω₁ whose forcing has the countable chain condition. -/
structure Tall (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π : ZFSet.{u}) : Prop where
  /-- The levels are numbered and connected by commuting surjections. -/
  levels : Levels V Ω π
  /-- The height is ω₁. -/
  height : Ω = aleph1In V
  /-- All internal antichains are countable in the model. -/
  ccc : HasCCC V (order levels)

namespace Tall

variable (H : Tall V Ω π)
include H

/-- The region order. -/
abbrev poset := order H.levels

/-- A countable collection of regions has bounded determining levels. -/
theorem bound (hx : X ∈ V) (hc : IsCountableIn V X) (hs : X ⊆ H.poset.P) :
    ∃ α ∈ Ω, ∀ p ∈ X, ∃ β ∈ Ω, β ⊆ α ∧ From Ω π p β := by
  have ho := H.levels.indices
  have hp := H.levels.mem
  have hd : Definable2 V (From Ω π) := by
    unfold From down
    zfdef [def_app, app_mem]
  obtain ⟨α, ha, h⟩ := exists_countable_bound hx hc hd (by
    intro p hp
    obtain ⟨-, -, β, hb, -, hf⟩ := (mem_order H.levels).mp (hs hp)
    exact ⟨_, H.levels.small hb, hf⟩)
  rw [← H.height] at ha
  refine ⟨_, ha, ?_⟩
  intro p hp
  obtain ⟨β, hb, hf⟩ := h _ hp
  have hβ := (isOrdinal_aleph1In (M := V)).isTransitive α (H.levels.small ha) hb
  exact ⟨_, H.height.symm ▸ hβ, (H.levels.ord ha).isTransitive β hb, hf⟩

/-- A property is witnessed at every node from some level on. -/
theorem high {P : ZFSet.{u} → Prop} (hp : Definable1 V P)
    (hd : ∀ p ∈ H.poset.P, ∃ q ∈ H.poset.P, H.poset.Le q p ∧ P q) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∀ l ∈ ZFSet.omega,
      ∃ q ∈ H.poset.P, ZFSet.pair β l ∈ q ∧ P q := by
  have he := sep_mem_of_definable hp H.poset.P_mem
  obtain ⟨A, ha, hs, hm⟩ := exists_max_antichain_in_subset H.poset he ZFSet.sep_subset
  obtain ⟨ha', hanti⟩ := (mem_antichainsIn H.poset).mp ha
  obtain ⟨α, ha, h⟩ := H.bound ha' (H.ccc _ ha' hanti) hanti.1
  refine ⟨_, ha, ?_⟩
  intro β hb hab l hl
  obtain ⟨q, hq, he, hh⟩ := hd _ (mem_cones H.levels hb hl)
  obtain ⟨r, hr, s, hs', hsq, hsr⟩ := hm _ (ZFSet.mem_sep.mpr ⟨hq, hh⟩)
  obtain ⟨γ, hg, hga, hf⟩ := h _ hr
  obtain ⟨hr', ht⟩ := ZFSet.mem_sep.mp (hs hr)
  exact ⟨_, hr', compat_cone H.levels hr' hg hf hb (fun _ hx ↦ hab (hga hx)) hl
    ⟨_, hs', hsq.trans he, hsr⟩, ht⟩

/-- Every cone high enough satisfies countably many open dense requirements. -/
theorem common (hx : X ∈ V) (hc : IsCountableIn V X) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : Definable2 V P)
    (hd : ∀ x ∈ X, ∀ p ∈ H.poset.P, ∃ q ∈ H.poset.P, H.poset.Le q p ∧ P x q)
    (hm : ∀ x ∈ X, ∀ p q, H.poset.Le q p → P x p → P x q) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∀ l ∈ ZFSet.omega, ∀ x ∈ X, P x (cone Ω π β l) := by
  have ho := H.levels.indices
  have hP := H.poset.P_mem
  have he : Definable2 V fun x α ↦ ∀ β ∈ Ω, α ⊆ β → ∀ l ∈ ZFSet.omega,
      ∃ q ∈ H.poset.P, ZFSet.pair β l ∈ q ∧ P x q := by zfdef [hp]
  obtain ⟨α, ha, h⟩ := exists_countable_bound hx hc he (by
    intro x hx'
    obtain ⟨γ, hg, hh⟩ := H.high (P := P x)
      ((hp.spec (trans hx hx')).of_iff fun _ _ ↦ Iff.rfl) (hd _ hx')
    exact ⟨_, H.levels.small hg, hh⟩)
  rw [← H.height] at ha
  refine ⟨_, ha, ?_⟩
  intro β hb hab l hl x hx'
  obtain ⟨γ, hg, hh⟩ := h _ hx'
  obtain ⟨q, hq, hn, ht⟩ := hh _ hb (fun _ he ↦ hab ((H.levels.ord ha).isTransitive _ hg he)) _ hl
  exact hm x hx' _ _ (cone_le H.levels hq hn) ht

end Tall


end TopologyByExample.Forcing.CaptureBranch
