/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Bounds

/-!
# The boundary levels of a puncture

Use closure points of the growth function as the cuts in the increasing
cover by initial segments. At each cut, retain boundary points other
than the center. Each boundary lies strictly before the next cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- An increasing family of initial segments given by coordinates in a
Σ-product, with a bound on the closure of each away from the center. -/
structure Stages (Γ X : Type) [TopologicalSpace X] where
  /-- The coordinates of the embedding. -/
  e : X → Γ → ℝ
  /-- The numbering of the coordinates. -/
  r : Γ ↪ Ω
  /-- The deleted point. -/
  t : X
  /-- The compact set being punctured. -/
  B : Set X
  /-- Closure at stage `a` adds only points visible by stage `g a`, away from `t`. -/
  g : Ω → Ω
  emb : IsEmbedding e
  supp : ∀ x, {i | e x i ≠ 0}.Countable
  compact : IsCompact B
  growth : ∀ a, closure (B ∩ prior e r t a) \ {t} ⊆ prior e r t (g a)

namespace Stages

variable {Γ X : Type} [TopologicalSpace X] (D : Stages Γ X) {a b : Ω} {x : X}

/-- The open condition of having a difference before the cut. -/
def U (a : Ω) := prior D.e D.r D.t a

/-- The corresponding piece of the puncture. -/
def V (a : Ω) := D.B ∩ D.U a

/-- The puncture. -/
def Y := D.B \ {D.t}

/-- Boundary points at a closure point of the growth function. -/
def level (a : Ω) := {x | ClosedAt D.g a ∧ x ∈ D.Y ∧ x ∈ closure (D.V a) ∧ x ∉ D.U a}

/-- The part of the puncture on a boundary. -/
def W := ⋃ a, D.level a

/-- All boundary points at strictly earlier levels. -/
def earlier (a : Ω) := ⋃ b < a, D.level b

theorem open_U (a : Ω) : IsOpen (D.U a) := isOpen_prior D.emb.continuous _ _ _

theorem mono_U : Monotone D.U := prior_mono _ _ _

theorem mono_V : Monotone D.V := fun _ _ h ↦ inter_subset_inter_right _ (D.mono_U h)

theorem sigma_V (a : Ω) : IsSigmaCompact (D.V a) :=
  compact_prior D.emb.continuous D.r D.t D.compact a

theorem notMem_V (a : Ω) : D.t ∉ D.V a := fun h ↦ notMem_prior _ _ h.2

theorem sub_W : D.W ⊆ D.Y := iUnion_subset fun _ _ h ↦ h.2.1

variable {D}

/-- The closure through any earlier stage lies below the cut away from the center. -/
theorem closure_sub (ha : ClosedAt D.g a) (hba : b < a) (hx : x ∈ D.Y)
    (h : x ∈ closure (D.V b)) : x ∈ D.V a :=
  ⟨hx.1, D.mono_U (ha b hba).le (D.growth b ⟨h, hx.2⟩)⟩

theorem earlier_sub (ha : ClosedAt D.g a) : D.earlier a ⊆ D.V a := by
  intro x hx
  obtain ⟨b, hba, hb⟩ := mem_iUnion₂.mp hx
  exact closure_sub ha hba hb.2.1 hb.2.2.1

theorem lt_of_mem (hb : x ∈ D.level b) (hx : x ∈ D.U a) : b < a :=
  lt_of_not_ge fun h ↦ hb.2.2.2 (D.mono_U h hx)

theorem mem_after (ha : x ∈ D.level a) : x ∈ D.V (after D.g a) :=
  closure_sub (closedAt_after _ _) (lt_after _ _) ha.2.1 ha.2.2.1

/-- If a boundary point is approached from earlier levels at a closure point,
it is itself on that boundary or on an earlier one. -/
theorem level_le (ha : ClosedAt D.g a) (hb : x ∈ D.level b)
    (hx : x ∈ closure (D.earlier a)) : b ≤ a := by
  by_contra! hab
  exact hb.2.2.2 (closure_sub hb.1 hab hb.2.1
    (closure_mono (earlier_sub ha) hx)).2

end Stages

end TopologyByExample.CoherentNormality.Punctures
