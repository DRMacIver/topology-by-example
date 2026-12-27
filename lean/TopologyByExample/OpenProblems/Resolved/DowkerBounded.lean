/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Stationary
public import TopologyByExample.OpenProblems.Resolved.SetTheoreticFlagship

/-!
# The simultaneous-hit criterion for the small Dowker problem

The countable clopen separators of the existing layered construction give normality
directly. Its cardinality is exactly ℵ₁. We state both the unrestricted criterion and
the conditional consequence of the known CH system.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.SeparableDowker.Trace

theorem normal_point (s : System) : NormalSpace (Point s) := by
  constructor
  intro F G hF hG hd
  rcases countable_or hF hG hd with h | h
  · obtain ⟨C, _, hc, hs, hu⟩ := countable_separator hF hG hd h
    exact ⟨C, Cᶜ, hc.isOpen, hc.isClosed.isOpen_compl, hs,
      fun _ hx hy ↦ disjoint_left.mp hu hy hx, disjoint_compl_right⟩
  obtain ⟨C, _, hc, hs, hu⟩ := countable_separator hG hF hd.symm h
  exact ⟨Cᶜ, C, hc.isClosed.isOpen_compl, hc.isOpen,
    fun _ hx hy ↦ disjoint_left.mp hu hy hx, hs, disjoint_compl_left⟩

theorem mk_point (s : System) : #(Point s) = ℵ₁ := by
  let e : Point s ≃ OmegaOne × ℕ :=
    ⟨fun p ↦ (p.o, p.n), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, mk_omega, mk_nat,
    mul_aleph0_eq aleph0_lt_aleph_one.le]

/-- The original layered space has cardinality ℵ₁, prior to any separable extension. -/
theorem small_of_system (s : System) :
    OpenProblems.SetTheoreticFlagship.MeRudinDowkerSizeAlephOne :=
  ⟨Point s, inferInstance, ⟨normal_point s, inferInstance, not_countablyParacompact s⟩,
    mk_point s⟩

end TopologyByExample.SeparableDowker.Trace

namespace TopologyByExample.OpenProblems

open DowkerBounded SetTheoreticFlagship

/-- A single system meeting every pair of unbounded sets simultaneously would suffice. -/
theorem smallDowker_of_simultaneous {A : OmegaOne → Set OmegaOne} (ha : ∀ b, A b ⊆ Iio b)
    (h : Simultaneous A) : MeRudinDowkerSizeAlephOne :=
  SeparableDowker.Trace.small_of_system ⟨A, ha, h⟩

/-- The existing CH system suffices for the exact small Dowker target. -/
theorem smallDowker_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : MeRudinDowkerSizeAlephOne :=
  SeparableDowker.Trace.small_of_system (SeparableDowker.Trace.exists_system h).some

end TopologyByExample.OpenProblems
