/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FaceDiscPaths
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Spaces.FaceDiscLoopsTree
import Mathlib.Tactic.FinCases

/-!
# The fundamental group of the triangulated disc with identified boundary

After changing vertex factors, two known sides of each triangle propagate
membership in a cyclic subgroup to the third. The integer cocycle on the
disc detects infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FaceDisc

open FinitePoset.EdgePath

private theorem subset_face {s : Space} {a b c : V}
    (ha : a ∈ s.val) (hb : b ∈ s.val) (hc : c ∈ s.val) : Face {a, b, c} := by
  obtain ⟨t, ht⟩ := s.property.2
  exact ⟨⟨_, Finset.mem_insert_self _ _⟩, t, by
    simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff]
    exact ⟨ht ha, ht hb, ht hc⟩⟩

private def pick (s : Space) : V := s.property.1.choose

private theorem pick_mem (s : Space) : pick s ∈ s.val := s.property.1.choose_spec

private theorem pick_vertex (a : V) : pick (vertex a) = a :=
  Finset.mem_singleton.mp (pick_mem (vertex a))

private theorem pair_face {s : Space} {a b : V} (ha : a ∈ s.val) (hb : b ∈ s.val) :
    Face {a, b} := by
  simpa using subset_face ha hb hb

/-! ### Propagation from the cone to the boundary -/

private theorem strip {R : V → V → Prop}
    (hrefl : ∀ a, R a a) (hsym : ∀ {a b}, R a b → R b a)
    (hmul : ∀ {a b c}, Face {a, b, c} → R a b → R b c → R a c)
    (h01 : R 0 1) (h12 : R 1 2) (h20 : R 2 0) (h03 : R 0 3) (h34 : R 3 4)
    (h0 : R 0 (w 0)) (hspoke : ∀ i, R 14 (w i)) :
    ∀ (s : Space) (a b : V), a ∈ s.val → b ∈ s.val → R a b := by
  have hub {a b c : V} (hf : Face {a, b, c}) (hab : R a b) (hac : R a c) :
      ∀ u ∈ ({a, b, c} : Finset V), ∀ v ∈ ({a, b, c} : Finset V), R u v := by
    have hbc := hmul (show Face {b, a, c} by rw [Finset.insert_comm]; exact hf)
      (hsym hab) hac
    intro u hu v hv
    simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv
    rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl <;>
      first | exact hrefl _ | assumption | apply hsym; assumption
  have outer : ∀ i, Face {x i, x (i + 1), w i} := by decide
  have inner : ∀ i, Face {x (i + 1), w (i + 1), w i} := by decide
  have cone : ∀ i, Face {14, w i, w (i + 1)} := by decide
  have ring (i) : R (w i) (w (i + 1)) :=
    hub (cone i) (hspoke i) (hspoke (i + 1)) _ (by simp) _ (by simp)
  have boundary (i : Fin 8) : R (x i.castSucc) (x i.succ) := by
    fin_cases i <;> first | exact h01 | exact h12 | exact h20 | exact h03 | exact h34
  have radial (i) : R (x i) (w i) := by
    induction i using Fin.induction with
    | zero => exact h0
    | succ i ih =>
      have hi : i.castSucc + 1 = i.succ := Fin.coeSucc_eq_succ
      have h := hub (outer i.castSucc) (by rw [hi]; exact boundary i) ih
      have h' : R (x (i.castSucc + 1)) (w i.castSucc) := h _ (by simp) _ (by simp)
      have hr := hmul (show Face {x (i.castSucc + 1), w i.castSucc, w (i.castSucc + 1)}
          by simpa [Finset.pair_comm] using inner i.castSucc) h' (ring _)
      rwa [hi] at hr
  have diagonal (i) : R (x (i + 1)) (w i) :=
    hmul (inner i) (radial (i + 1)) (hsym (ring i))
  have circuit (i) : R (x i) (x (i + 1)) :=
    hmul (show Face {x i, w i, x (i + 1)} by simpa [Finset.pair_comm] using outer i)
      (radial i) (hsym (diagonal i))
  have cases_tri : ∀ t, ∃ i, tri t = (x i, x (i + 1), w i) ∨
      tri t = (x (i + 1), w (i + 1), w i) ∨ tri t = (14, w i, w (i + 1)) := by decide
  intro s a b ha hb
  obtain ⟨t, ht⟩ := s.property.2
  suffices ∀ u ∈ triangle t, ∀ v ∈ triangle t, R u v from this a (ht ha) b (ht hb)
  obtain ⟨i, hi | hi | hi⟩ := cases_tri t <;> unfold triangle <;> rw [hi]
  · exact hub (outer i) (circuit i) (radial i)
  · exact hub (inner i) (radial _) (diagonal i)
  · exact hub (cone i) (hspoke _) (hspoke _)

/-! ### The integer cocycle -/

private theorem φ_add {s : Space} {a b c : V}
    (ha : a ∈ s.val) (hb : b ∈ s.val) (hc : c ∈ s.val) :
    φ a b + φ b c = φ a c := by
  have h := φ_triangle (subset_face ha hb hc)
  rw [φ_antisymm c a] at h
  omega

private def label (e : Edge Space) : Multiplicative ℤ :=
  Multiplicative.ofAdd (φ (pick e.val.1) (pick e.val.2))

private theorem label_cocycle : IsCocycle label := by
  intro a b c hab hbc
  exact congrArg Multiplicative.ofAdd
    (φ_add (le_iff.mp (hab.trans hbc).le (pick_mem a))
      (le_iff.mp hbc.le (pick_mem b)) (pick_mem c))

private theorem label_value {s t : Space} (h : s ≤ t) :
    (eps label s t).toAdd = φ (pick s) (pick t) := by
  rcases h.eq_or_lt with rfl | h
  · rw [eps_self]
    simp [φ]
  rw [eps_of_lt label h]
  rfl

/-- The label around the triangle on vertices 0, 1, 2 sums to one.
This would be impossible for a finite fundamental group. -/
theorem infinite_fundamentalGroup (p : Space) : Infinite (FundamentalGroup Space p) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨T⟩ := nonempty_rootedTree p
  obtain ⟨F, hF⟩ := exact_of_finite T label_cocycle
  have diff (a b : V) (hab : Face {a, b}) :
      φ a b = F (vertex a) - F (vertex b) := by
    let s : Space := ⟨{a, b}, hab⟩
    have ha : a ∈ s.val := by simp [s]
    have hb : b ∈ s.val := by simp [s]
    have val (u : V) (hu : u ∈ s.val) :
        φ u (pick s) = F (vertex u) - F s := by
      have hk := hF _ _ (vertex_le.mpr hu)
      rwa [label_value (vertex_le.mpr hu), pick_vertex] at hk
    have hsum := φ_add ha hb (pick_mem s)
    rw [val a ha, val b hb] at hsum
    omega
  have hsum : φ 0 1 + φ 1 2 + φ 2 0 = 1 := by decide
  rw [diff 0 1 (by decide), diff 1 2 (by decide), diff 2 0 (by decide)] at hsum
  omega

/-! ### Reduction to a single generator -/

section Reduction

variable {G : Type} [Group G] (L : Edge Space → G)

private def move (a b : V) : G :=
  if h : Face {a, b} then
    let s : Space := ⟨{a, b}, h⟩
    eps L (vertex a) s * (eps L (vertex b) s)⁻¹
  else 1

private theorem move_eq (hl : IsCocycle L) {s : Space} {a b : V}
    (ha : a ∈ s.val) (hb : b ∈ s.val) :
    move L a b = eps L (vertex a) s * (eps L (vertex b) s)⁻¹ := by
  rw [move, dite_eq_left (pair_face ha hb)]
  let p : Space := ⟨{a, b}, pair_face ha hb⟩
  have hp : p ≤ s := le_iff.mpr (Finset.insert_subset_iff.mpr ⟨ha,
    Finset.singleton_subset_iff.mpr hb⟩)
  have h1 : vertex a ≤ p := by simp [p]
  have h2 : vertex b ≤ p := by simp [p]
  rw [← eps_mul hl h1 hp, ← eps_mul hl h2 hp]
  simp only [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right]
  rfl

private def centreFactor : G := move L 0 (w 0) * move L (w 0) 14

private def gauge (a : V) : G :=
  match a.val with
  | 0 => 1
  | 1 => move L 0 1
  | 2 => move L 0 1 * move L 1 2
  | 3 => move L 0 3
  | 4 => move L 0 3 * move L 3 4
  | 14 => centreFactor L
  | _ => centreFactor L * move L 14 a

private def reduced (a b : V) : G := gauge L a * move L a b * (gauge L b)⁻¹

private def arrival (s : Space) (a : V) : G := gauge L a * eps L (vertex a) s

private theorem reduced_eq (hl : IsCocycle L) {s : Space} {a b : V}
    (ha : a ∈ s.val) (hb : b ∈ s.val) :
    reduced L a b = arrival L s a * (arrival L s b)⁻¹ := by
  simp only [reduced, move_eq L hl ha hb, arrival, mul_inv_rev, mul_assoc]

private theorem reduced_inv (hl : IsCocycle L) (a b : V) :
    reduced L b a = (reduced L a b)⁻¹ := by
  by_cases h : Face {a, b}
  · let s : Space := ⟨{a, b}, h⟩
    have ha : a ∈ s.val := by simp [s]
    have hb : b ∈ s.val := by simp [s]
    rw [reduced_eq L hl ha hb, reduced_eq L hl hb ha, mul_inv_rev, inv_inv]
  have h' : ¬ Face {b, a} := by rwa [Finset.pair_comm]
  simp [reduced, move, h, h', mul_inv_rev]

private theorem reduced_mem (hl : IsCocycle L) (H : Subgroup G)
    (hg : reduced L 2 0 ∈ H) :
    ∀ (s : Space) (a b : V), a ∈ s.val → b ∈ s.val → reduced L a b ∈ H := by
  have tree {a b : V} (h : gauge L a * move L a b = gauge L b) : reduced L a b ∈ H := by
    rw [reduced, h, mul_inv_cancel]
    exact H.one_mem
  apply strip (R := fun a b ↦ reduced L a b ∈ H)
  · intro a
    have ha : a ∈ (vertex a).val := by simp [vertex]
    rw [reduced_eq L hl ha ha, mul_inv_cancel]
    exact H.one_mem
  · intro a b h
    rw [reduced_inv L hl a b]
    exact H.inv_mem h
  · intro a b c hf hab hbc
    let s : Space := ⟨{a, b, c}, hf⟩
    have ha : a ∈ s.val := by simp [s]
    have hb : b ∈ s.val := by simp [s]
    have hc : c ∈ s.val := by simp [s]
    rw [reduced_eq L hl ha hb] at hab
    rw [reduced_eq L hl hb hc] at hbc
    rw [reduced_eq L hl ha hc]
    simpa [mul_assoc] using H.mul_mem hab hbc
  · exact tree (one_mul _)
  · exact tree rfl
  · exact hg
  · exact tree (one_mul _)
  · exact tree rfl
  · apply tree
    have hf : Face {w 0, 14} := by decide
    let s : Space := ⟨{w 0, 14}, hf⟩
    have ha : w 0 ∈ s.val := by simp [s]
    have hb : (14 : V) ∈ s.val := by simp [s]
    change 1 * move L 0 (w 0) =
      move L 0 (w 0) * move L (w 0) 14 * move L 14 (w 0)
    rw [one_mul, move_eq L hl ha hb, move_eq L hl hb ha]
    simp [mul_assoc]
  intro i
  apply tree
  fin_cases i <;> rfl

private def factor (s : Space) : G := arrival L s (pick s)

private theorem factor_zero : factor L (vertex 0) = 1 := by
  rw [factor, pick_vertex, arrival, eps_self, mul_one]
  rfl

private theorem factor_mem (hl : IsCocycle L) (H : Subgroup G)
    (hg : reduced L 2 0 ∈ H) (s t : Space) (hst : s ≤ t) :
    factor L s * eps L s t * (factor L t)⁻¹ ∈ H := by
  have hs := le_iff.mp hst (pick_mem s)
  have h := reduced_mem L hl H hg t _ _ hs (pick_mem t)
  rw [reduced_eq L hl hs (pick_mem t)] at h
  unfold factor arrival
  unfold arrival at h
  rwa [mul_assoc (gauge L (pick s)), eps_mul hl (vertex_le.mpr (pick_mem s)) hst]

end Reduction

open scoped Classical in
private theorem cyclic (T : RootedTree (vertex 0)) : IsCyclic (EdgePathGroup T) := by
  apply isCyclic_iff_exists_zpowers_eq_top.mpr
  refine ⟨reduced (gen T) 2 0, ?_⟩
  exact eq_top_of_vertex_factors T _ _ (factor_zero _)
    (factor_mem _ (isCocycle_gen T) _ (Subgroup.mem_zpowers _))

/-- The fundamental group at each basepoint is infinite cyclic. -/
theorem fundamentalGroup (p : Space) :
    Nonempty (FundamentalGroup Space p ≃* Multiplicative ℤ) := by
  classical
  obtain ⟨T⟩ := nonempty_rootedTree (vertex 0)
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p (vertex 0)).trans
    (fundamentalGroupMulEquiv T)
  have := infinite_fundamentalGroup p
  have : Infinite (EdgePathGroup T) := e.toEquiv.infinite_iff.mp inferInstance
  have := cyclic T
  exact ⟨e.trans intCyclicMulEquiv.symm⟩

/-- The space has torsion-free fundamental groups. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space := by
  refine ⟨fun p g n hn he ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup p
  apply e.injective
  rw [map_one]
  exact (isOfFinOrder_iff_eq_one _).mp
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn,
      by rw [← map_pow, he, map_one]⟩)

/-- The space is not simply connected. -/
theorem not_simplyConnected : ¬ SimplyConnectedSpace Space := by
  intro h
  obtain ⟨e⟩ := fundamentalGroup (vertex 0)
  exact not_subsingleton (Multiplicative ℤ) e.symm.injective.subsingleton

end TopologyByExample.FaceDisc
