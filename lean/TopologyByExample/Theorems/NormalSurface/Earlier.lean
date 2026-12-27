/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Enumeration
public import TopologyByExample.Theorems.NormalSurface.Union
public import TopologyByExample.Theorems.NormalSurface.Capture

/-!
# Assembling all the charts before a given stage

The earlier charts need not have a last member. We include the lower
half-plane at every step so that the construction works unchanged at
the first ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable {e : Plan} {i : Stage}

/-- Requirements on a chart at a stage. -/
structure Entry (e : Plan) (i : Stage) (g : Chart) : Prop where
  domain : g.domain = e.seen i
  extendsBase : g.Extends base
  captures : ∀ D ∈ e.sets i, D ⊆ e.prior i → (∀ p ∈ D, p.x ≠ e.rank.symm i) →
    (e.rank.symm i, 1) ∈ closure (collapse '' D) → Captures g (e.rank.symm i) D

/-- A coherent family of earlier charts. -/
structure History (e : Plan) (i : Stage) (H : Iio i → Chart) : Prop where
  entry : ∀ j : Iio i, e.Entry j (H j)
  mono : ∀ j k, j < k → (H k).Extends (H j)

variable {H : Iio i → Chart}

private def prev (H : Iio i → Chart) : Option (Iio i) → Chart
  | none => base
  | some j => H j

private theorem compatible (h : e.History i H) (a b : Option (Iio i)) :
    Continuous ((prev H a).z ∘ (prev H b).read) := by
  match a, b with
  | none, none => exact base.extends_self.cont
  | none, some b => exact (h.entry b).extendsBase.reverse
  | some a, none => exact (h.entry a).extendsBase.cont
  | some a, some b =>
    rcases lt_trichotomy a b with hl | rfl | hl
    · exact (h.mono _ _ hl).reverse
    · exact (H a).extends_self.cont
    exact (h.mono _ _ hl).cont

theorem earlier (h : e.History i H) :
    ∃ f : Chart, f.domain = e.prior i ∧ f.Extends base ∧ ∀ j, f.Extends (H j) := by
  have := (CountableStages.countable_Iio i).to_subtype
  obtain ⟨d, hd⟩ := exists_surjective_nat (Option (Iio i))
  let F := prev H ∘ d
  have ha (a) : (Chart.joint F).Extends (prev H a) := by
    apply Chart.joint_extends F _ (fun n ↦ compatible h (d n) a)
    obtain ⟨n, rfl⟩ := hd a
    exact ⟨n, rfl⟩
  refine ⟨Chart.joint F, ?_, ha none, fun j ↦ ha (some j)⟩
  apply Subset.antisymm
  · intro p hp
    obtain ⟨n, hn⟩ := (Chart.joint_domain F p).mp hp
    change p ∈ (prev H (d n)).domain at hn
    generalize d n = b at hn
    cases b with
    | none => exact Or.inl (base_mem.mp hn)
    | some j =>
      apply e.seen_later j.property
      rw [← (h.entry j).domain]
      exact hn
  intro p hp
  rcases hp with hy | hr
  · exact (ha none).sub (base_mem.mpr hy)
  let j : Iio i := ⟨e.rank p.x, hr⟩
  apply (ha (some j)).sub
  rw [prev, (h.entry j).domain]
  exact Or.inr le_rfl

end Plan

end TopologyByExample.NormalSurface
