/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Detecting adherence by old clopen sets

A compact set in the completion of a ground space can be represented by the
old basic clopens which it meets. The representation uses just a finite cover
test. Even when new points are added, adherence outside a collection of
exceptional closed sets can be expressed with the old parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

/-- A compactification together with a collection of closed sets in its remainder. -/
structure Boundary where
  /-- The ground compactification. -/
  T : Space.{u}
  /-- The exceptional sets. -/
  J : ZFSet.{u}

namespace Boundary

variable (A : Boundary.{u})

/-- A family of clopens meeting a fixed closed set, expressed by a finite cover test. -/
def Hit (E : ZFSet.{u}) : Prop :=
  E ⊆ A.T.B ∧ ∀ b ∈ E, ∀ F : ZFSet.{u}, {c | c ∈ F}.Finite → F ⊆ A.T.B →
    b ⊆ ZFSet.sUnion F → ∃ c ∈ F, c ∈ E

/-- Every neighbourhood contains a hit outside each prescribed exception. -/
def Reaches (p E : ZFSet.{u}) : Prop :=
  ∀ U ∈ A.T.B, p ∈ U → ∀ J ∈ A.J, ∃ b ∈ E, b ⊆ U \ J

/-- The closed set contains a fibre of old terminal points. -/
def Saturates (p E a : ZFSet.{u}) : Prop :=
  ∀ x ∈ A.T.X, A.T.At p a x → ∀ b ∈ A.T.B, x ∈ b → b ∈ E

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- Closed sets approaching a remainder point outside the exceptions contain a late fibre. -/
def Holds : Prop :=
  ∀ E ∈ V, A.Hit E → ∀ p ∈ A.T.R, A.Reaches p E →
    ∃ a ∈ aleph1In V, A.Saturates p E a

/-- In any sequence of closed sets meeting a basic set outside one exception,
a fixed smaller basic set outside the exception meets infinitely many of the sets. -/
def Cluster : Prop :=
  ∀ U ∈ A.T.B, ∀ J ∈ A.J, ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (powersetIn V A.T.B) f →
    (∀ i ∈ ZFSet.omega, A.Hit (apply f i) ∧ ∃ b ∈ apply f i, b ⊆ U \ J) →
      ∃ b ∈ A.T.B, b ⊆ U \ J ∧ ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ b ∈ apply f m

variable {A V} {E b c : ZFSet.{u}}

theorem hit_iff (hB : A.T.B ∈ V) : A.Hit E ↔ E ⊆ A.T.B ∧
    ∀ b ∈ E, ∀ F ∈ finSubsetsIn V A.T.B, b ⊆ ZFSet.sUnion F → ∃ c ∈ F, c ∈ E := by
  refine and_congr_right fun _ ↦ ⟨fun h b hb F hF ↦ ?_, fun h b hb F hf hs ↦ ?_⟩
  · exact h b hb F (finite_of_mem_finSubsetsIn hB hF) (subset_of_mem_finSubsetsIn hB hF)
  · exact h b hb F (mem_finSubsetsIn_of_finite hB hf hs)

theorem Hit.mono (h : A.Hit E) (hb : b ∈ E) (hc : c ∈ A.T.B) (hs : b ⊆ c) : c ∈ E := by
  obtain ⟨d, hd, he⟩ := h.2 b hb {c}
    ((Set.finite_singleton c).subset fun _ hx ↦ ZFSet.mem_singleton.mp hx)
    (fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ hc)
    (fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨c, ZFSet.mem_singleton.mpr rfl, hs hx⟩)
  exact ZFSet.mem_singleton.mp hd ▸ he

end Boundary

end TopologyByExample.Forcing.Tracked
