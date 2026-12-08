/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0361.Whitman

/-!
# Every bounded lattice embeds in a lattice of topologies, preserving `0` and `1`

We prove
`TopologyByExample.OpenProblems.Opit1SetTheoretic.WatsonBoundedLatticeEmbedsTopologyLattice`
(Watson's Problem 104 in *Open Problems in Topology*): every bounded lattice `L` has a lattice
embedding into the lattice of topologies on some set, sending `0` to the indiscrete topology and
`1` to the discrete topology. This was proved by J. Harding and A. Pogel (Topology Appl. 105
(2000)).

Mathlib orders topologies by reverse inclusion (finer topologies are smaller), so in the statement
`0` goes to `⊤`, `1` to `⊥`, and meets and joins are exchanged.

## Proof

To an equivalence relation `E` on `X` attach the topology `satTop E` whose open sets are the
`E`-saturated sets. In Mathlib's orders this is monotone and turns `⊔` and `⊓` of equivalence
relations into `⊔` and `⊓` of topologies (a set is saturated for `E ⊔ F` iff it is saturated for
both; and the `E ⊓ F`-classes are intersections of an `E`-class and an `F`-class), sends the
identity relation to the discrete topology and the total relation to the indiscrete one, and is
injective. Composing with Whitman's theorem for the order dual of `L`
(`TbeOp0361.exists_setoid_embedding`) gives the embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0361

variable {X : Type}

/-- The topology whose open sets are the sets saturated for the equivalence relation `E`. -/
@[instance_reducible]
def satTop (E : Setoid X) : TopologicalSpace X where
  IsOpen U := ∀ x y, E x y → x ∈ U → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV x y h hx := ⟨hU x y h hx.1, hV x y h hx.2⟩
  isOpen_sUnion S hS x y h := by
    rintro ⟨U, hU, hx⟩
    exact ⟨U, hU, hS U hU x y h hx⟩

lemma isOpen_satTop {E : Setoid X} {U : Set X} :
    IsOpen[satTop E] U ↔ ∀ x y, E x y → x ∈ U → y ∈ U := Iff.rfl

/-- An equivalence class is open for `satTop`. -/
lemma isOpen_satTop_class (E : Setoid X) (x : X) : IsOpen[satTop E] {y | E x y} :=
  fun _ _ h hy => E.trans hy h

lemma satTop_mono {E F : Setoid X} (h : E ≤ F) : satTop E ≤ satTop F :=
  TopologicalSpace.le_def.2 fun _ hU x y hxy hx => hU x y (h hxy) hx

lemma satTop_sup (E F : Setoid X) : satTop (E ⊔ F) = satTop E ⊔ satTop F := by
  rw [TopologicalSpace.ext_iff]
  intro U
  rw [isOpen_sup, isOpen_satTop, isOpen_satTop, isOpen_satTop]
  constructor
  · intro h
    exact ⟨fun x y hxy => h x y (le_sup_left (a := E) hxy),
      fun x y hxy => h x y (le_sup_right (a := E) hxy)⟩
  · rintro ⟨hE, hF⟩ x y hxy
    have hgen : Relation.EqvGen (fun x y => E x y ∨ F x y) x y := by
      rw [Setoid.sup_eq_eqvGen] at hxy
      exact hxy
    have key : ∀ x y, Relation.EqvGen (fun x y => E x y ∨ F x y) x y → (x ∈ U ↔ y ∈ U) := by
      intro x y h
      induction h with
      | rel x y h =>
        rcases h with h | h
        · exact ⟨hE x y h, hE y x (E.symm h)⟩
        · exact ⟨hF x y h, hF y x (F.symm h)⟩
      | refl => exact Iff.rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
    exact (key x y hgen).1

lemma satTop_inf (E F : Setoid X) : satTop (E ⊓ F) = satTop E ⊓ satTop F := by
  refine le_antisymm (le_inf (satTop_mono inf_le_left) (satTop_mono inf_le_right)) ?_
  refine TopologicalSpace.le_def.2 fun U hU => ?_
  let _ : TopologicalSpace X := satTop E ⊓ satTop F
  refine isOpen_iff_forall_mem_open.2 fun x hx => ⟨{y | E x y} ∩ {y | F x y}, ?_, ?_, ?_⟩
  · rintro y ⟨hy₁, hy₂⟩
    exact hU x y (Setoid.inf_iff_and.2 ⟨hy₁, hy₂⟩) hx
  · exact IsOpen.inter (TopologicalSpace.le_def.1 inf_le_left _ (isOpen_satTop_class E x))
      (TopologicalSpace.le_def.1 inf_le_right _ (isOpen_satTop_class F x))
  · exact ⟨E.refl x, F.refl x⟩

lemma satTop_bot : satTop (⊥ : Setoid X) = ⊥ := by
  refine le_antisymm (TopologicalSpace.le_def.2 fun U _ x y hxy hx => ?_) bot_le
  have : x = y := by simpa [Setoid.bot_def] using hxy
  exact this ▸ hx

lemma satTop_top : satTop (⊤ : Setoid X) = ⊤ := by
  refine le_antisymm le_top (TopologicalSpace.le_def.2 fun U hU => ?_)
  rw [TopologicalSpace.isOpen_top_iff]
  rcases U.eq_empty_or_nonempty with h | ⟨x, hx⟩
  · exact Or.inl h
  · exact Or.inr (Set.eq_univ_of_forall fun y => hU x y trivial hx)

lemma satTop_injective : Function.Injective (satTop (X := X)) := by
  intro E F h
  have key : ∀ {E F : Setoid X}, satTop E = satTop F → E ≤ F := by
    intro E F h x y hxy
    have : IsOpen[satTop E] {z | F x z} := h ▸ isOpen_satTop_class F x
    exact this x y hxy (F.refl x)
  exact le_antisymm (key h) (key h.symm)

/-- **Watson's Problem 104** (Harding–Pogel): every bounded lattice embeds in the lattice of
topologies on some set, sending `0` to the indiscrete and `1` to the discrete topology. -/
theorem proved : Opit1SetTheoretic.WatsonBoundedLatticeEmbedsTopologyLattice := by
  intro L _ _
  obtain ⟨X, e, he, h0, h1, hinf, hsup⟩ := exists_setoid_embedding Lᵒᵈ
  refine ⟨X, fun a => satTop (e (OrderDual.toDual a)), ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    exact OrderDual.toDual.injective (he (satTop_injective hab))
  · change satTop (e ⊤) = ⊤
    rw [h1, satTop_top]
  · change satTop (e ⊥) = ⊥
    rw [h0, satTop_bot]
  · intro a b
    change satTop (e (OrderDual.toDual a ⊔ OrderDual.toDual b)) = _
    rw [hsup, satTop_sup]
  · intro a b
    change satTop (e (OrderDual.toDual a ⊓ OrderDual.toDual b)) = _
    rw [hinf, satTop_inf]

end TopologyByExample.OpenProblems.Solutions.TbeOp0361
