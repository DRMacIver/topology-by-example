/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphInvolutions.Projections

/-!
# Factoring connected graph projections

A connected fibre with two or more vertices contains an edge between distinct vertices.
Contracting this edge gives a smaller projection with connected fibres, so every connected
projection factors into elementary contractions and a relabelling.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.GraphInvolutions

namespace Graph.Proj

variable {G H K : Graph}

/-- Projections are determined by their vertex maps. -/
@[ext] theorem ext {π ρ : Proj G H} (h : ∀ x, π x = ρ x) : π = ρ := by
  have h' : π.toFun = ρ.toFun := funext h
  cases π
  cases ρ
  cases h'
  rfl

/-- The inverse to a bijective projection is also a projection. -/
def inverse (π : Proj G H) (hi : Injective π) : Proj H G where
  toFun u := (π.onto u).choose
  map {x y} he := by
    obtain ⟨u, v, hu, hv, huv⟩ := π.lift he
    rwa [hi ((π.onto x).choose_spec.trans hu.symm), hi ((π.onto y).choose_spec.trans hv.symm)]
  lift {x y} he := ⟨π x, π y, hi (π.onto _).choose_spec, hi (π.onto _).choose_spec, π.map he⟩
  fibre x := by
    apply linked_of_complete
    intro u hu v hv
    have hu' : (π.onto u).choose = x := hu
    have hv' : (π.onto v).choose = x := hv
    have he : u = v := (π.onto u).choose_spec.symm.trans
      ((congrArg π (hu'.trans hv'.symm)).trans (π.onto v).choose_spec)
    exact he ▸ H.loop _

/-- An elementary contraction identifies just two adjacent vertices. -/
structure Contracts (π : Proj G H) (a b : G.V) : Prop where
  /-- Distinct endpoints. -/
  ne : a ≠ b
  /-- The edge contracted. -/
  edge : G.edge a b
  /-- The two endpoints have the same image. -/
  eq : π a = π b
  /-- No other identifications are made. -/
  only : ∀ {x y}, π x = π y → x = y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a)

/-- The double fibre is exactly the given pair. -/
theorem Contracts.pair {π : Proj G H} {a b : G.V} (hc : π.Contracts a b) {x : G.V}
    (he : π x = π a) : x = a ∨ x = b :=
  (hc.only he).elim Or.inl fun h ↦ h.imp And.left And.left

/-- Every other fibre is a singleton. -/
theorem Contracts.unique {π : Proj G H} {a b : G.V} (hc : π.Contracts a b) {x y : G.V}
    (hx : π x ≠ π a) (he : π x = π y) : x = y := by
  rcases hc.only he with he | ⟨rfl, _⟩ | ⟨rfl, _⟩
  · exact he
  · exact (hx rfl).elim
  · exact (hx hc.eq.symm).elim

/-- Cancelling a projection on the domain side preserves the projection property. -/
def descend (π : Proj G H) (q : Proj G K) (f : K.V → H.V)
    (hf : ∀ x, f (q x) = π x) : Proj K H where
  toFun := f
  map he := by
    obtain ⟨x, y, rfl, rfl, hxy⟩ := q.lift he
    rw [hf, hf]
    exact π.map hxy
  lift he := by
    obtain ⟨x, y, rfl, rfl, hxy⟩ := π.lift he
    exact ⟨q x, q y, hf x, hf y, q.map hxy⟩
  fibre u := by
    have he : {k | f k = u} = q '' {x | π x = u} := by
      ext k
      obtain ⟨x, rfl⟩ := q.onto k
      rw [mem_ofPred, hf]
      exact ⟨fun h ↦ ⟨x, h, rfl⟩, fun ⟨y, hy, he⟩ ↦ by rw [← hf, ← he, hf]; exact hy⟩
    rw [he]
    exact q.image (π.fibre u)

private theorem collapsed_edge (π : Proj G H) (hi : ¬Injective π) :
    ∃ a b, a ≠ b ∧ G.edge a b ∧ π a = π b := by
  by_contra hn
  apply hi
  intro x y he
  refine π.fibre (π x) (x = ·) ?_ x rfl y he.symm rfl
  intro u hu v hv huv hxu
  exact hxu.trans (by_contra fun h ↦ hn ⟨u, v, h, huv, Eq.trans hu (Eq.symm hv)⟩)

/-- Contracting one edge in a fibre of a noninjective projection factors the projection
through a graph with fewer vertices. -/
theorem factor (π : Proj G H) (hi : ¬Injective π) :
    ∃ (K : Graph) (q : Proj G K) (r : Proj K H) (a b : G.V),
      q.Contracts a b ∧ Nat.card K.V < Nat.card G.V ∧ r.comp q = π := by
  classical
  obtain ⟨a, b, hn, he, hab⟩ := π.collapsed_edge hi
  let v (x : G.V) := if x = b then a else x
  have hsep (x y : G.V) (h : v x = v y) :
      x = y ∨ (x = a ∧ y = b) ∨ (x = b ∧ y = a) := by
    by_cases hx : x = b <;> by_cases hy : y = b <;> simp [v, hx, hy] at h ⊢ <;> aesop
  let w := rangeFactorization v
  let K : Graph :=
    { V := range v
      finite := inferInstance
      edge := fun u t ↦ ∃ x y, w x = u ∧ w y = t ∧ G.edge x y
      loop := by
        intro u
        obtain ⟨x, rfl⟩ := rangeFactorization_surjective u
        exact ⟨x, x, rfl, rfl, G.loop x⟩
      flip := by
        rintro _ _ ⟨x, y, hx, hy, hxy⟩
        exact ⟨y, x, hy, hx, G.flip hxy⟩ }
  let q : Proj G K :=
    { toFun := w
      map := fun {x y} h ↦ ⟨x, y, rfl, rfl, h⟩
      lift := fun h ↦ h
      fibre := by
        intro u
        apply linked_of_complete
        intro x hx y hy
        have heq : w x = w y := Eq.trans hx (Eq.symm hy)
        rcases hsep x y (congrArg Subtype.val heq) with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact G.loop _
        · exact he
        · exact G.flip he }
  have hc : q.Contracts a b :=
    ⟨hn, he, Subtype.ext (show v a = v b by simp [v]),
      fun {x y} h ↦ hsep x y (congrArg Subtype.val (show w x = w y from h))⟩
  have hf (x : G.V) : π (w x).val = π x := by
    change π (v x) = π x
    by_cases hx : x = b <;> simp [v, hx, hab]
  refine ⟨K, q, π.descend q (fun k : range v ↦ π k.val) hf, a, b, hc, ?_, ?_⟩
  · refine (Nat.card_le_card_of_surjective q q.onto).lt_of_ne fun h ↦ hn ?_
    exact ((Nat.bijective_iff_surjective_and_card q).mpr ⟨q.onto, h.symm⟩).1 hc.eq
  · exact Proj.ext hf

/-- Prove a property of projections by relabelling and elementary contractions. -/
theorem induction_on (π : Proj G H) (P : ∀ {G : Graph}, Proj G H → Prop)
    (base : ∀ {G : Graph} (π : Proj G H), Injective π → P π)
    (step : ∀ {G K : Graph} (q : Proj G K) (r : Proj K H) (a b : G.V),
      q.Contracts a b → P r → P (r.comp q)) : P π := by
  induction h : Nat.card G.V using Nat.strong_induction_on generalizing G with
  | ind n ih =>
    by_cases hi : Injective π
    · exact base π hi
    obtain ⟨K, q, r, a, b, hc, hlt, rfl⟩ := π.factor hi
    exact step q r a b hc (ih _ (hlt.trans_eq h) r rfl)

end Graph.Proj

end TopologyByExample.GraphInvolutions
