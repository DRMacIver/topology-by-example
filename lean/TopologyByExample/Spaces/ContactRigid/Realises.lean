/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Spaces whose homeomorphisms are the elements of a given group

Suppose a group acts on a space by homeomorphisms and every homeomorphism is the action of some
element. The properties of the homeomorphism group and of its action on points can then be read
off from the given action.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ContactRigid

/-- The group acts by homeomorphisms, and there are no other homeomorphisms. -/
class Realises (G X : Type*) [Group G] [MulAction G X] [TopologicalSpace X] : Prop where
  /-- Every element acts continuously. -/
  continuous_smul : ∀ g : G, Continuous (fun x : X ↦ g • x)
  /-- Every homeomorphism is the action of an element. -/
  eq_smul : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x

namespace Realises

variable {G X : Type*} [Group G] [MulAction G X] [TopologicalSpace X]

/-- The homeomorphism given by an element of the group. -/
def homeo [h : Realises G X] (g : G) : X ≃ₜ X where
  toFun x := g • x
  invFun x := g⁻¹ • x
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := h.continuous_smul g
  continuous_invFun := h.continuous_smul g⁻¹

theorem homeo_apply [Realises G X] (g : G) (x : X) : homeo g x = g • x := rfl

variable (G)
variable [h : Realises G X]
include h

/-- A countable group gives a countable homeomorphism group. -/
theorem countable [Countable G] : CountableHomeomorphismGroup X := by
  refine ⟨Function.Surjective.countable (f := homeo (G := G) (X := X)) fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := h.eq_smul e
  exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩

/-- A transitive action gives a homogeneous space. -/
theorem homogeneous (trans : ∀ x y : X, ∃ g : G, g • x = y) : HomogeneousSpace X :=
  ⟨fun x y ↦ (trans x y).imp' homeo fun _ hg ↦ hg⟩

/-- An action interchanging any two points gives a bihomogeneous space. -/
theorem bihomogeneous (swap : ∀ x y : X, ∃ g : G, g • x = y ∧ g • y = x) :
    BihomogeneousSpace X :=
  ⟨fun x y ↦ (swap x y).imp' homeo fun _ hg ↦ hg⟩

/-- A pair which the action cannot interchange obstructs bihomogeneity. -/
theorem not_bihomogeneous (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x) :
    ¬ BihomogeneousSpace X := by
  obtain ⟨x, y, hn⟩ := no
  intro hb
  obtain ⟨e, hx, hy⟩ := hb.out x y
  obtain ⟨g, hg⟩ := h.eq_smul e
  exact hn g ((hg x).symm.trans hx) ((hg y).symm.trans hy)

/-- A doubly transitive action gives a strongly 2-homogeneous space. -/
theorem strongly_two
    (two : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v) :
    StronglyTwoHomogeneousSpace X :=
  ⟨fun x y u v hxy huv ↦ (two x y u v hxy huv).imp' homeo fun _ hg ↦ hg⟩

/-- Two pairs not related by the action obstruct strong 2-homogeneity. -/
theorem not_strongly_two
    (no : ∃ x y u v : X, x ≠ y ∧ u ≠ v ∧ ∀ g : G, g • x = u → g • y ≠ v) :
    ¬ StronglyTwoHomogeneousSpace X := by
  obtain ⟨x, y, u, v, hxy, huv, hn⟩ := no
  intro hb
  obtain ⟨e, hx, hy⟩ := hb.out x y u v hxy huv
  obtain ⟨g, hg⟩ := h.eq_smul e
  exact hn g ((hg x).symm.trans hx) ((hg y).symm.trans hy)

/-- If each element fixes a point then so does each homeomorphism. -/
theorem fixed_point (fix : ∀ g : G, ∃ x : X, g • x = x) : HomeomorphismFixedPointProperty X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := h.eq_smul e
  obtain ⟨x, hx⟩ := fix g
  exact ⟨x, (hg x).trans hx⟩

/-- An element moving every point is a homeomorphism without fixed points. -/
theorem not_fixed_point (free : ∃ g : G, ∀ x : X, g • x ≠ x) :
    ¬ HomeomorphismFixedPointProperty X := by
  obtain ⟨g, hg⟩ := free
  intro hf
  obtain ⟨x, hx⟩ := hf.out (homeo g)
  exact hg x hx

/-- A periodic group gives a torsion homeomorphism group. -/
theorem torsion (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) : TorsionHomeomorphismGroup X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := h.eq_smul e
  obtain ⟨n, hn, he⟩ := per g
  refine ⟨n, hn, ?_⟩
  rw [show (e : X → X) = (g • ·) from funext hg, smul_iterate, he, one_smul_eq_id]

/-- An element of infinite order of a faithful action is a homeomorphism of infinite order. -/
theorem not_torsion (faithful : ∀ g : G, (∀ x : X, g • x = x) → g = 1)
    (inf : ∃ g : G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) : ¬ TorsionHomeomorphismGroup X := by
  obtain ⟨g, hg⟩ := inf
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (homeo g)
  rw [show (homeo g : X → X) = (g • ·) from rfl, smul_iterate] at he
  exact hg n hn (faithful _ fun x ↦ congrFun he x)

end Realises

end TopologyByExample.ContactRigid
