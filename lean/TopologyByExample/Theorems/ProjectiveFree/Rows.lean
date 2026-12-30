/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond

/-!
# Integer-valued trees with reflection for pairs of nodes

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
extracted and reorganized this argument for the main library.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The rows of a level. -/
abbrev Row : Type := ℕ → Ω₁ → ℤ

/-- A node is given by its level and its number. -/
abbrev Node : Type := Ω₁ × ℕ

/-- Two functions agree below `β`. -/
@[expose] def Agree (β : Ω₁) (x y : Ω₁ → ℤ) : Prop := ∀ γ < β, x γ = y γ

/-- Agreement on an initial segment is symmetric. -/
theorem Agree.symm {β : Ω₁} {x y : Ω₁ → ℤ} (h : Agree β x y) : Agree β y x :=
  fun γ hγ => (h γ hγ).symm

/-- Agreement on an initial segment is transitive. -/
theorem Agree.trans {β : Ω₁} {x y z : Ω₁ → ℤ} (h : Agree β x y) (h' : Agree β y z) :
    Agree β x z := fun γ hγ => (h γ hγ).trans (h' γ hγ)

/-- Agreement restricts to shorter initial segments. -/
theorem Agree.mono {β γ : Ω₁} {x y : Ω₁ → ℤ} (h : Agree β x y) (hγ : γ ≤ β) : Agree γ x y :=
  fun δ hδ => h δ (hδ.trans_le hγ)

/-- The function `x` extends the node `u`. -/
@[expose] def On (f : Ω₁ → Row) (u : Node) (x : Ω₁ → ℤ) : Prop := Agree u.1 x (f u.1 u.2)

/-- The node `v` extends the node `u`. -/
@[expose] def Le (f : Ω₁ → Row) (u v : Node) : Prop := u.1 ≤ v.1 ∧ On f u (f v.1 v.2)

/-- A node extends itself. -/
theorem Le.refl {f : Ω₁ → Row} (u : Node) : Le f u u := ⟨le_rfl, fun _ _ => rfl⟩

/-- A function on a node extends each of its predecessors. -/
theorem Le.on {f : Ω₁ → Row} {u v : Node} (h : Le f u v) {x : Ω₁ → ℤ} (hx : On f v x) :
    On f u x := (hx.mono h.1).trans h.2

/-- The extension relation is transitive. -/
theorem Le.trans {f : Ω₁ → Row} {u v w : Node} (h : Le f u v) (h' : Le f v w) : Le f u w :=
  ⟨h.1.trans h'.1, h.on h'.2⟩

/-- Two prefixes of a function compare in the order of their heights. -/
theorem On.le {f : Ω₁ → Row} {u v : Node} {x : Ω₁ → ℤ} (hu : On f u x) (hv : On f v x)
    (h : u.1 ≤ v.1) : Le f u v := ⟨h, (hv.mono h).symm.trans hu⟩

/-- The function `x` extends a node of level `α`. -/
@[expose] def InTree (f : Ω₁ → Row) (α : Ω₁) (x : Ω₁ → ℤ) : Prop := ∃ m, On f (α, m) x

/-- A normal tree of functions with integer splitting in which sets of pairs are reflected. -/
structure Free (f : Ω₁ → Row) : Prop where
  /-- Restrictions of nodes are nodes. -/
  initial : ∀ α n, ∀ β < α, InTree f β (f α n)
  /-- Every node extends to all higher levels. -/
  extend : ∀ α, ∀ β < α, ∀ m, ∃ n, On f (β, m) (f α n)
  /-- Every node has a successor for each integer. -/
  split : ∀ β m k, ∃ α n, β < α ∧ On f (β, m) (f α n) ∧ f α n β = k
  /-- A set of pairs of nodes is reflected at arbitrarily high levels. -/
  reflect : ∀ (𝒰 : Set (Node × Node)) (α₀ : Ω₁), ∃ α > α₀, ∀ x y, InTree f α x → InTree f α y →
    ¬ Agree α x y → ∀ p ∈ 𝒰, On f p.1 x → On f p.2 y →
      ∃ q ∈ 𝒰, (q.1.1 < α ∧ q.2.1 < α) ∧ On f q.1 x ∧ On f q.2 y

variable {f : Ω₁ → Row}

/-- Membership at a level depends only on the letters before that level. -/
theorem InTree.congr {α : Ω₁} {x y : Ω₁ → ℤ} (h : InTree f α x) (hx : Agree α x y) :
    InTree f α y := by
  obtain ⟨m, hm⟩ := h
  exact ⟨m, hx.symm.trans hm⟩

/-- A row is in the tree at its own level. -/
theorem inTree_row (α : Ω₁) (n : ℕ) : InTree f α (f α n) := ⟨n, fun _ _ => rfl⟩

/-- Every function extending a node belongs to the tree at that level. -/
theorem On.inTree {u : Node} {x : Ω₁ → ℤ} (h : On f u x) : InTree f u.1 x := ⟨u.2, h⟩

/-- Membership at a level implies membership at all earlier levels. -/
theorem Free.mono (hf : Free f) {α β : Ω₁} {x : Ω₁ → ℤ} (h : InTree f α x) (hβ : β ≤ α) :
    InTree f β x := by
  rcases hβ.eq_or_lt with rfl | hβ
  · exact h
  · obtain ⟨m, hm⟩ := h
    exact (hf.initial α m β hβ).congr (Agree.mono hm hβ.le).symm

/-- Every node lies on a function which belongs to the tree at a given level. -/
theorem Free.exists_inTree (hf : Free f) (u : Node) (α : Ω₁) : ∃ x, InTree f α x ∧ On f u x := by
  rcases le_or_gt α u.1 with h | h
  · exact ⟨f u.1 u.2, hf.mono (inTree_row _ _) h, fun _ _ => rfl⟩
  · obtain ⟨n, hn⟩ := hf.extend α u.1 h u.2
    exact ⟨f α n, inTree_row _ _, hn⟩

/-- A set of nodes is reflected at arbitrarily high levels. -/
theorem Free.reflect_one (hf : Free f) (𝒱 : Set Node) (α₀ : Ω₁) : ∃ α > α₀, ∀ y, InTree f α y →
    ∀ b ∈ 𝒱, On f b y → ∃ b' ∈ 𝒱, b'.1 < α ∧ On f b' y := by
  obtain ⟨α, hα, h⟩ := hf.reflect {p | p.2 ∈ 𝒱} α₀
  refine ⟨α, hα, fun y hy b hb hby => ?_⟩
  obtain ⟨m, hm⟩ := hf.mono hy hα.le
  obtain ⟨α', n, h1, h2, h3⟩ := hf.split α₀ m (y α₀ + 1)
  obtain ⟨x, hx, hx'⟩ := hf.exists_inTree (α', n) α
  have hxy : ¬ Agree α x y := fun H => by
    have h4 : x α₀ = f α' n α₀ := hx' α₀ h1
    have h5 := H α₀ hα
    lia
  obtain ⟨k, hk⟩ := hf.mono hx hα.le
  obtain ⟨q, hq, h4, h5, h6⟩ := h x y hx hy hxy ((α₀, k), b) hb hk hby
  exact ⟨q.2, hq, h4.2, h6⟩

end TopologyByExample.OpenProblems.Resolved.FreeTree
