/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Renumber.Values
public import TopologyByExample.Forcing.Cichon.Easton.Sequences

/-!
# Applying the ground collapse after ccc forcing

The old collapse still has its size bound after ccc forcing. Its
generic still gives an injection from the upper endpoint into the
lower one, and Easton's argument gives preservation of short sequences.
In particular the power bound for constructing the collapse is needed
only before the ccc forcing. The intermediate model may have many more
reals than the original ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet Thinning Cichon

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {μ κ θ : ZFSet.{u}} {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

theorem IntervalCollapse.over (h : IntervalCollapse M Q κ θ) (hq : ClosedBelow Q κ)
    (hp : HasCCC M.carrier P) (hg : IsGeneric P G) :
    IntervalCollapse (M.extend P hg) (Q.over hg.base_subset) κ θ := by
  have hs := hg.base_subset
  obtain ⟨f, hf, hu⟩ := h.bound.size
  refine ⟨⟨hs h.bound.mem, ccc_preserves_cardinals M P hp hg h.bound.mem h.bound.cardinal,
      h.bound.infinite, f, hs hf, hu⟩, hs h.mem, ccc_preserves_cardinals M P hp hg h.mem h.cardinal,
    h.uncountable, fun _ hh => hg.easton_sequences hh hp hq h.mem h.cardinal.1 h.uncountable,
    fun H hh => ?_⟩
  obtain ⟨g, hgm, hi⟩ := h.reduces _ hh.ground
  exact ⟨g, genericExtension_subset_over hs Q H hgm, hi⟩

/-- An individual interval in the diagram of a ccc extension can be
collapsed in one further forcing step, constructible already from the
ground cardinals and the single ground power bound. -/
theorem collapse_interval_step (hm : μ ∈ M.carrier) (hu : IsCardinalIn M.carrier μ)
    (hw : omega ⊆ μ) (ht : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ) (hl : μ ∈ θ)
    (hb : HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier μ θ) θ)
    (hp : HasCCC M.carrier P) (hg : IsGeneric P G)
    (hs : HasTables (M.extend P hg).carrier) (ho : ExactIn (M.extend P hg).carrier v)
    (he : Gaps v e) (hne : intervalGaps (cardSuccIn M.carrier μ) θ v e ≠ e) :
    let κ := cardSuccIn M.carrier μ
    let Q := Collapse.poset (cardSuccIn_mem hm) (isRegularCardinalIn_cardSuccIn hm hu hw).1 ht
    IntervalCollapse (M.extend P hg) (Q.over hg.base_subset) κ θ ∧
      DiagramStep (M.extend P hg) (Q.over hg.base_subset)
        (intervalValue κ θ ∘ v) (intervalGaps κ θ v e) := by
  obtain ⟨hq, h⟩ := collapse_interval hm hu hw ht hc hl hb
  have hi := h.over hq hp hg
  exact ⟨hi, hi.step hs ho he hne⟩

end TopologyByExample.Forcing.Reflection
