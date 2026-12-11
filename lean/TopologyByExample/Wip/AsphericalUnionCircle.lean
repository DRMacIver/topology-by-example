/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import TopologyByExample.Wip.AsphericalUnionHolonomy

/-!
# `π₁`-injectivity of pieces with cyclic fundamental groups

Whitehead's union theorem (`Wip/AsphericalUnion.lean`) needs each piece of an open cover to be
`π₁`-injective. For the pieces of a mapping-torus model of a Baumslag–Solitar group, every path
component has an infinite cyclic fundamental group. This file reduces `π₁`-injectivity of such a
piece to finitely many checks:

* a homomorphism from a cyclic group is injective as soon as some element has an image of
  infinite order (`TopologyByExample.AsphericalUnion.injective_of_isCyclic`);
* the holonomy of a cocycle gives a homomorphism on each fundamental group
  (`TopologyByExample.AsphericalUnion.loopHom`);
* a covering map is injective on fundamental groups
  (`TopologyByExample.AsphericalUnion.fundamentalGroup_map_injective`), which, with a covering
  of the four-point circle, shows that a fundamental group is cyclic;
* comparable points of a poset are joined by a path, so a chain of comparabilities joins its
  ends (`TopologyByExample.AsphericalUnion.joined_of_chain`).

The main result, `TopologyByExample.AsphericalUnion.piOneInjective_of_isCyclic`, assembles them:
a subset `S` is `π₁`-injective if every point of `S` is joined in `S` to a point at which the
fundamental group of `S` is cyclic and the holonomy of a cocycle of the whole poset takes a value
of infinite order on some loop in `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.AsphericalUnion

open FinitePoset FinitePoset.EdgePath

universe u v

section Cyclic

variable {Γ G : Type*} [Group Γ] [Group G]

/-- A homomorphism from a cyclic group is injective as soon as the image of some element has
infinite order. -/
theorem injective_of_isCyclic [IsCyclic Γ] (ρ : Γ →* G) (δ : Γ) (hδ : ¬ IsOfFinOrder (ρ δ)) :
    Function.Injective ρ := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := Γ)
  rw [injective_iff_map_eq_one]
  intro γ hγ
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg γ)
  obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg δ)
  rcases eq_or_ne n 0 with rfl | hn
  · exact zpow_zero g
  refine absurd ?_ hδ
  rw [map_zpow] at hγ ⊢
  have hfin : IsOfFinOrder (ρ g) := isOfFinOrder_iff_zpow_eq_one.mpr ⟨n, hn, hγ⟩
  exact hfin.zpow

end Cyclic

section Loop

variable {X : Type u} [TopologicalSpace X] {G : Type v} [Group G]

/-- A functor from the fundamental groupoid to a group, restricted to the loops at a point. -/
def loopHom (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X) : FundamentalGroup X x →* G where
  toFun p := F.map p.asHom
  map_one' := F.map_id _
  map_mul' p q := by
    change F.map (q.asHom ≫ p.asHom) = _
    rw [F.map_comp, SingleObj.comp_as_mul]

theorem loopHom_apply (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X)
    (p : FundamentalGroup X x) : loopHom F x p = F.map p.asHom :=
  rfl

end Loop

section Covering

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X]

/-- A covering map is injective on fundamental groups. -/
theorem fundamentalGroup_map_injective (p : C(E, X)) (hp : IsCoveringMap p) (e : E) :
    Function.Injective (FundamentalGroup.map p e) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk γ =>
  induction b using Path.Homotopic.Quotient.ind with | mk δ =>
  have h : (γ.map p.continuous).Homotopic (δ.map p.continuous) :=
    Path.Homotopic.Quotient.exact hab
  exact Path.Homotopic.Quotient.eq.mpr <| (hp.homotopicRel_iff_comp
    (f₀ := γ.toContinuousMap) (f₁ := δ.toContinuousMap) (S := {0, 1})
    ⟨0, Or.inl rfl, by simp⟩).mpr h

/-- A space with a covering map to a space with cyclic fundamental groups has cyclic
fundamental groups. -/
theorem isCyclic_of_isCoveringMap (p : C(E, X)) (hp : IsCoveringMap p) (e : E)
    [IsCyclic (FundamentalGroup X (p e))] : IsCyclic (FundamentalGroup E e) :=
  isCyclic_of_injective _ (fundamentalGroup_map_injective p hp e)

end Covering

section Joined

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- Comparable points of a poset with the upper-set topology are joined by a path. -/
theorem joined_of_le {x y : X} (h : x ≤ y) : Joined x y :=
  ⟨chartPath x le_rfl h⟩

/-- Comparable points are joined by a path. -/
theorem joined_of_comparable {x y : X} (h : x ≤ y ∨ y ≤ x) : Joined x y :=
  h.elim joined_of_le fun h ↦ (joined_of_le h).symm

/-- Every point of a chain of comparabilities is joined to its first point. -/
theorem joined_of_chain : ∀ (x : X) (l : List X),
    List.IsChain (fun a b ↦ a ≤ b ∨ b ≤ a) (x :: l) → ∀ y ∈ x :: l, Joined x y
  | x, [], _, y, hy => by
    rw [List.mem_singleton.mp hy]
  | x, z :: l, h, y, hy => by
    rw [List.isChain_cons_cons] at h
    have hz := joined_of_comparable h.1
    rcases List.mem_cons.mp hy with rfl | hy
    · exact Joined.refl _
    exact hz.trans (joined_of_chain z l h.2 y hy)

end Joined

section Piece

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {G : Type v} [Group G] {L : Edge X → G}

/-- **`π₁`-injectivity from cyclic fundamental groups.** A subset `S` is `π₁`-injective if every
point of `S` is joined in `S` to a point `s` at which the fundamental group of `S` is cyclic and
the holonomy of the restriction of a cocycle has a value of infinite order on some loop. -/
theorem piOneInjective_of_isCyclic (hL : IsCocycle L) (S : Set X)
    (h : ∀ y : S, ∃ s : S, Joined s y ∧ IsCyclic (FundamentalGroup S s) ∧
      ∃ δ : FundamentalGroup S s,
        ¬ IsOfFinOrder (loopHom (holonomy (isCocycle_restrictLabel hL S)) s δ)) :
    PiOneInjective S := by
  have : (holonomy (isCocycle_restrictLabel hL S)).Faithful := by
    refine faithful_of_injective _ fun y ↦ ?_
    obtain ⟨s, hs, hcyc, δ, hδ⟩ := h y
    refine ⟨s, hs, fun f g hfg ↦ ?_⟩
    have := injective_of_isCyclic _ δ hδ (a₁ := .of f) (a₂ := .of g) hfg
    exact congrArg End.asHom this
  exact piOneInjective_of_faithful hL S

end Piece

end TopologyByExample.AsphericalUnion
