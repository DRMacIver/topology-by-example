/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupAdjoin
public import TopologyByExample.Spaces.BernsteinGroupLimit
public import TopologyByExample.Spaces.BernsteinGroupInterpolation

/-!
# Finite matching stages on an increasing subgroup

The old generators and forbidden set remain fixed during this part
of the construction. Both sides of each recorded pair belong to the
current subgroup, with membership in the marked dense sets aligned.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

/-- The fixed data of a single countable matching problem. -/
structure Task where
  /-- The analytic functions under which the subgroup must stay closed. -/
  G : Set (ℝ → ℝ)
  /-- The forbidden set. -/
  Y : Set ℝ
  /-- Dense set to be mapped onto the target. -/
  D : Set ℝ
  /-- Target dense set. -/
  E : Set ℝ
  generators : G.Countable
  forbidden : Y.Countable
  denseD : Dense D
  denseE : Dense E

/-- A countable subgroup with the required closure and avoidance. -/
def Task.allowed (A : Task) (X : Set ℝ) : Prop :=
  X.Countable ∧ Stable X A.G ∧ Disjoint X A.Y

/-- A finite record of matches inside a growing allowed subgroup. -/
structure Stage (A : Task) (n : ℕ) where
  /-- Current subgroup. -/
  X : Set ℝ
  ok : A.allowed X
  source : A.D ⊆ X
  target : A.E ⊆ X
  /-- Current homeomorphism. -/
  h : ℝ ≃ₜ ℝ
  cost : Bound (total n) (fun x ↦ h x - x)
  /-- Inputs whose images have been fixed. -/
  P : Set ℝ
  finite : P.Finite
  inputs : P ⊆ X
  outputs : ∀ x ∈ P, h x ∈ X
  aligned : ∀ x ∈ P, x ∈ A.D ↔ h x ∈ A.E

namespace Stage

variable {A : Task} {m n : ℕ}

/-- Monotonicity of the subgroup and the recorded matching. -/
def Keeps (p : Stage A m) (q : Stage A n) : Prop :=
  p.X ⊆ q.X ∧ p.P ⊆ q.P ∧ ∀ x ∈ p.P, q.h x = p.h x

theorem Keeps.trans {k : ℕ} {p : Stage A k} {q : Stage A m} {r : Stage A n}
    (hp : Keeps p q) (hq : Keeps q r) : Keeps p r :=
  ⟨hp.1.trans hq.1, hp.2.1.trans hq.2.1,
    fun x hx ↦ (hq.2.2 x (hp.2.1 hx)).trans (hp.2.2 x hx)⟩

/-- One step adds only a bounded analytic perturbation. -/
def Next (p : Stage A n) (q : Stage A (n + 1)) : Prop :=
  Keeps p q ∧ Bound (size n) (fun x ↦ q.h x - p.h x)

/-- A request to record an input or an output. -/
def Covers (p : Stage A n) (back : Bool) (x : ℝ) : Prop :=
  if back then x ∈ p.h '' p.P else x ∈ p.P

theorem Keeps.covers {p : Stage A m} {q : Stage A n} (hk : Keeps p q)
    {back : Bool} {x : ℝ} (hx : p.Covers back x) : q.Covers back x := by
  cases back
  · exact hk.2.1 hx
  · obtain ⟨y, hy, rfl⟩ := show x ∈ p.h '' p.P from hx
    exact ⟨y, hk.2.1 hy, hk.2.2 y hy⟩

/-- Begin with the given subgroup and the identity. -/
noncomputable def start {X : Set ℝ} (ho : A.allowed X) (hd : A.D ⊆ X) (he : A.E ⊆ X) :
    Stage A 0 where
  X := X
  ok := ho
  source := hd
  target := he
  h := Homeomorph.refl _
  cost := by simpa [total] using Bound.zero
  P := ∅
  finite := finite_empty
  inputs := empty_subset _
  outputs _ h := h.elim
  aligned _ h := h.elim

/-- Leave the record unchanged at this step. -/
noncomputable def idle (p : Stage A n) : Stage A (n + 1) :=
  { p with cost := p.cost.mono (by rw [total_succ]; exact le_add_of_nonneg_right (size_pos n).le) }

theorem next_idle (p : Stage A n) : Next p p.idle := by
  refine ⟨⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl⟩, ?_⟩
  simpa [idle] using Bound.zero.mono (size_pos n).le

end Stage

end TopologyByExample.BernsteinGroup
