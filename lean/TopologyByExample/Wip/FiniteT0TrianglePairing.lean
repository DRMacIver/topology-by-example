/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReflectFilling
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Evaluating triangle cocycles on order chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.FiniteT0.Lefschetz (Chain)

namespace TopologyByExample.OrderHomologyR

noncomputable section

variable {P : Type*} [PartialOrder P]

open Classical in
private theorem split_min {n : ℕ} (s : Chain P (n + 1)) :
    ∃ (a : P) (t : Chain P n), s.carrier = insert a t.carrier ∧ ∀ b ∈ t.carrier, a < b := by
  obtain ⟨a, ha⟩ := s.carrier.exists_minimal (Finset.card_pos.mp (by rw [s.card_eq]; omega))
  refine ⟨a, ⟨s.carrier.erase a, s.isChain.mono (Finset.erase_subset _ _),
    by rw [Finset.card_erase_of_mem ha.1, s.card_eq]; rfl⟩,
    (Finset.insert_erase ha.1).symm, ?_⟩
  intro b hb
  obtain ⟨hne, hm⟩ := Finset.mem_erase.mp hb
  exact lt_of_le_of_ne ((s.isChain.total ha.1 hm).elim id (ha.2 hm)) hne.symm

open Classical in
theorem ordered_triangle (s : Chain P 3) :
    ∃ a b c : P, a < b ∧ b < c ∧ s.carrier = {a, b, c} := by
  obtain ⟨a, t, ha, la⟩ := split_min s
  obtain ⟨b, u, hb, lb⟩ := split_min t
  obtain ⟨c, hc⟩ := Finset.card_eq_one.mp u.card_eq
  exact ⟨a, b, c, la _ (by simp [hb]), lb _ (by simp [hc]), by rw [ha, hb, hc]⟩

open Classical in
theorem ordered_tetrahedron (s : Chain P 4) :
    ∃ a b c d : P, a < b ∧ b < c ∧ c < d ∧ s.carrier = {a, b, c, d} := by
  obtain ⟨a, t, ha, la⟩ := split_min s
  obtain ⟨b, c, d, bc, cd, ht⟩ := ordered_triangle t
  exact ⟨a, b, c, d, la _ (by simp [ht]), bc, cd, by rw [ha, ht]⟩

open Classical in
private theorem triple_chain {a b c : P} (ab : a < b) (bc : b < c) :
    IsChain (· ≤ ·) (↑({a,b,c} : Finset P) : Set P) := by
  simp only [Finset.coe_insert, Finset.coe_singleton]
  apply IsChain.insert
  · apply IsChain.insert
    · exact Set.Subsingleton.isChain Set.subsingleton_singleton
    · simp [bc.le]
  · simp [ab.le, (ab.trans bc).le]

open Classical in
theorem triangle_boundary {a b c : P} (ab : a < b) (bc : b < c) :
    boundary ℤ P 2 (vec ℤ 3 {a,b,c}) =
      vec ℤ 2 {b,c} - vec ℤ 2 {a,c} + vec ℤ 2 {a,b} := by
  have ac := ab.trans bc
  rw [boundary_vec ℤ (triple_chain ab bc) (by simp [ab.ne, ac.ne, bc.ne])]
  simp [sign, Finset.filter_insert, Finset.erase_insert_of_ne, ab.ne, ac.ne, bc.ne,
    Finset.filter_singleton, ab, ac, bc, ab.not_gt, ac.not_gt, bc.not_gt, sub_eq_add_neg, add_assoc]

open Classical in
theorem tetrahedron_boundary (s : Chain P 4) {a b c d : P}
    (ab : a < b) (bc : b < c) (cd : c < d) (hs : s.carrier = {a,b,c,d}) :
    boundary ℤ P 3 (Finsupp.single s 1) =
      vec ℤ 3 {b,c,d} - vec ℤ 3 {a,c,d} + vec ℤ 3 {a,b,d} - vec ℤ 3 {a,b,c} := by
  have ac := ab.trans bc
  have bd := bc.trans cd
  have ad := ac.trans cd
  rw [boundary_single, hs]
  simp [sign, Finset.filter_insert, Finset.erase_insert_of_ne, Finset.filter_singleton,
    ab.ne, ac.ne, ad.ne, bc.ne, bd.ne, cd.ne, ab, ac, ad, bc, bd, cd,
    ab.not_gt, ac.not_gt, ad.not_gt, bc.not_gt, bd.not_gt, cd.not_gt, sub_eq_add_neg, add_assoc]

variable {M : Type*} [AddCommGroup M]

open Classical in
private theorem unique_order {a b c x y z : P} (ab : a < b) (bc : b < c)
    (xy : x < y) (yz : y < z) (eq : ({a,b,c} : Finset P) = {x,y,z}) :
    a = x ∧ b = y ∧ c = z := by
  have h : ∀ t, t = a ∨ t = b ∨ t = c ↔ t = x ∨ t = y ∨ t = z := by
    intro t
    simpa using (show t ∈ ({a,b,c} : Finset P) ↔ t ∈ ({x,y,z} : Finset P) by rw [eq])
  have ha := h a
  have hb := h b
  have hc := h c
  have hx := h x
  have hy := h y
  have hz := h z
  grind

open Classical in
/-- A triangle weight satisfying the alternating face relation annihilates
all boundaries, even when the ambient order is infinite. -/
theorem triangle_pairing (w : P → P → P → M)
    (hw : ∀ a b c d, a < b → b < c → c < d →
      w b c d - w a c d + w a b d - w a b c = 0) :
    ∃ L : ChainSpace ℤ P 3 →ₗ[ℤ] M,
      (∀ a b c, a < b → b < c → L (vec ℤ 3 {a,b,c}) = w a b c) ∧
      ∀ y, L (boundary ℤ P 3 y) = 0 := by
  choose x y z h using (ordered_triangle (P := P))
  let L := Finsupp.linearCombination ℤ (fun s ↦ w (x s) (y s) (z s))
  have val : ∀ a b c, a < b → b < c → L (vec ℤ 3 {a,b,c}) = w a b c := by
    intro a b c ab bc
    have ac := ab.trans bc
    have ht := triple_chain ab bc
    let s : Chain P 3 := ⟨{a,b,c}, ht, by simp [ab.ne, ac.ne, bc.ne]⟩
    obtain ⟨xy, yz, eq⟩ := h s
    obtain ⟨ea, eb, ec⟩ := unique_order ab bc xy yz eq
    change L (vec ℤ 3 s.carrier) = _
    rw [vec_eq_single]
    simp [L, ea, eb, ec]
  refine ⟨L, val, ?_⟩
  have zero : L ∘ₗ boundary ℤ P 3 = 0 := by
    refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
    obtain ⟨a,b,c,d,ab,bc,cd,eq⟩ := ordered_tetrahedron s
    change L (boundary ℤ P 3 (Finsupp.single s 1)) = 0
    rw [tetrahedron_boundary s ab bc cd eq, map_sub, map_add, map_sub, val _ _ _ bc cd,
      val _ _ _ (ab.trans bc) cd, val _ _ _ ab (bc.trans cd), val _ _ _ ab bc]
    exact hw a b c d ab bc cd
  exact fun y ↦ DFunLike.congr_fun zero y

assert_standard_axioms triangle_pairing

universe v

open Classical in
private theorem map_triangle {A B : Type v} [PartialOrder A] [PartialOrder B]
    (e : A ↪o B) {a b c : A} (ab : a < b) (bc : b < c) :
    mapChainSpace ℤ e 3 (vec ℤ 3 {a,b,c}) = vec ℤ 3 {e a,e b,e c} := by
  have ac := ab.trans bc
  have ht := triple_chain ab bc
  rw [mapChainSpace_vec ℤ e ht (by simp [ab.ne, ac.ne, bc.ne])]
  simp

/-- The alternating sum of the eight faces of an octahedron detects
nonvanishing second homology when a cocycle evaluates nontrivially on it. -/
theorem octahedron_obstruction {X : Type v} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (hfin : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V.Finite)
    {A : Type v} [PartialOrder A] [Finite A] (e : A ↪o X)
    (a b c : Bool → A) (ab : ∀ i j, a i < b j) (bc : ∀ j k, b j < c k)
    (w : X → X → X → M) (hw : ∀ p q r s, p < q → q < r → r < s →
      w q r s - w p r s + w p q s - w p q r = 0)
    (v : M) (hv : v ≠ 0)
    (hit : ∀ i j k, w (e (a i)) (e (b j)) (e (c k)) = if i && j && k then v else 0) :
    ¬ Subsingleton (SingularHomology ℤ X 2) := by
  classical
  intro hs
  let t := fun i j k ↦ vec ℤ 3 {a i, b j, c k}
  let z := t true true true - t true true false - t true false true + t true false false -
    t false true true + t false true false + t false false true - t false false false
  have face : ∀ i j k, boundary ℤ A 2 (t i j k) =
      vec ℤ 2 {b j,c k} - vec ℤ 2 {a i,c k} + vec ℤ 2 {a i,b j} :=
    fun i j k ↦ triangle_boundary (ab i j) (bc j k)
  have hz : boundary ℤ A 2 z = 0 := by
    simp only [z, map_sub, map_add, face]
    abel
  obtain ⟨y, hy⟩ := fill_embedded ℤ hfin 1 e z hz
  obtain ⟨L, val, zero⟩ := triangle_pairing w hw
  have wt : ∀ i j k, L (mapChainSpace ℤ e 3 (t i j k)) =
      if i && j && k then v else 0 := by
    intro i j k
    unfold t
    rw [map_triangle e (ab i j) (bc j k),
      val _ _ _ (e.strictMono (ab i j)) (e.strictMono (bc j k)), hit]
  have eq := zero y
  rw [hy] at eq
  change L (mapChainSpace ℤ e 3 z) = 0 at eq
  exact hv (by simpa [z, wt] using eq)

assert_standard_axioms octahedron_obstruction

end

end TopologyByExample.OrderHomologyR
