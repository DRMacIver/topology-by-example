/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsModel
import Mathlib.Tactic

/-!
# Pairs of open supports with small components

A finite set of cuts makes the components small. We thicken the cuts together with
all previous frontiers of the same colour, keeping the two thickenings disjoint.
This adapts the two sequences of supports of Lucas Wiman's dimension gap construction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Resolved.Tagged

local notation "I" => unitInterval

/-- Bounds on the diameters of connected pieces. -/
@[expose] def Mesh (ε : ℝ) (U : Set I) : Prop :=
  ∀ K ⊆ U, IsPreconnected K → ∀ x ∈ K, ∀ y ∈ K, dist x y < ε

private theorem cuts {ε : ℝ} (he : 0 < ε) {D : Set I} (hd : D.Finite) :
    ∃ P : Set I, P.Finite ∧ Disjoint P D ∧ Mesh ε Pᶜ := by
  let K : Set (I × I) := {p | ε ≤ dist p.1 p.2 ∧ p.1 ≤ p.2}
  have hc : IsCompact K :=
    ((isClosed_le continuous_const (continuous_fst.dist continuous_snd)).inter
      (isClosed_le continuous_fst continuous_snd)).isCompact
  let U (z : ↥Dᶜ) := Iio z.val ×ˢ Ioi z.val
  have h : K ⊆ ⋃ z, U z := by
    rintro ⟨x,y⟩ ⟨hx, hy⟩
    have hxy : x < y := lt_of_le_of_ne hy (dist_pos.mp (he.trans_le hx))
    obtain ⟨z, hz, hzd⟩ := (Ioo_infinite hxy).exists_notMem_finite hd
    exact mem_iUnion.mpr ⟨⟨z, hzd⟩, hz⟩
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover U (fun _ ↦ isOpen_Iio.prod isOpen_Ioi) h
  let P := Subtype.val '' (F : Set ↥Dᶜ)
  refine ⟨P, F.finite_toSet.image _, disjoint_left.mpr ?_, ?_⟩
  · rintro _ ⟨z, _, rfl⟩ h
    exact z.property h
  intro S hS hs x hx y hy
  have aux (a b : I) (ha : a ∈ S) (hb : b ∈ S) (hab : a ≤ b) : dist a b < ε := by
    by_contra! hh
    obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (hF (show (a,b) ∈ K from ⟨hh, hab⟩))
    exact hS (hs.Icc_subset ha hb (show z.val ∈ Icc a b from
      ⟨le_of_lt hz'.1, le_of_lt hz'.2⟩)) ⟨z, hz, rfl⟩
  rcases le_total x y with h | h
  · exact aux x y hx hy h
  rw [dist_comm]
  exact aux y x hy hx h

private theorem thicken {P V : Set I} (hp : P.Finite) (hv : IsOpen V) (h : P ⊆ V) :
    ∃ W : Set I, IsClosed W ∧ P ⊆ interior W ∧ W ⊆ V ∧ (frontier W).Finite := by
  have := hp.to_subtype
  choose δ hδ hsub using fun x : P ↦
    nhds_basis_closedBall.mem_iff.mp (hv.mem_nhds (h x.property))
  let W (x : P) := closedBall x.val (δ x)
  refine ⟨⋃ x, W x, isClosed_iUnion_of_finite (fun _ ↦ isClosed_closedBall), ?_,
    iUnion_subset hsub, ?_⟩
  · intro x hx
    exact mem_interior_iff_mem_nhds.mpr
      (Filter.mem_of_superset (closedBall_mem_nhds _ (hδ ⟨x, hx⟩)) (subset_iUnion W ⟨x, hx⟩))
  have hf (x : P) : (frontier (W x)).Finite := by
    apply Set.Finite.subset _ frontier_closedBall_subset_sphere
    have hr : (sphere (x.val : ℝ) (δ x)).Finite := by
      rw [Real.sphere_eq_pair _ (hδ x).le]
      exact (finite_singleton _).insert _
    exact hr.preimage Subtype.val_injective.injOn
  have hh := (finite_univ (α := P)).frontier_biUnion_subset W
  simp only [mem_univ, iUnion_true] at hh
  exact (finite_iUnion hf).subset hh

private structure Walls where
  F : Bool → Set I
  fin : ∀ b, (F b).Finite
  sep : Disjoint (F false) (F true)

private theorem step (w : Walls) {ε : ℝ} (he : 0 < ε) :
    ∃ (w' : Walls) (U : Bool → Set I),
      (∀ b, IsOpen (U b) ∧ Disjoint (w.F b) (closure (U b)) ∧ w.F b ⊆ w'.F b ∧
        frontier (U b) ⊆ w'.F b ∧ Mesh ε (U b)) ∧ ∀ x, x ∈ U false ∨ x ∈ U true := by
  obtain ⟨P, hp, hp', mp⟩ := cuts he (w.fin true)
  obtain ⟨Q, hq, hq', mq⟩ := cuts he ((w.fin false).union hp)
  have hd : Disjoint (w.F false ∪ P) (w.F true ∪ Q) :=
    disjoint_union_right.mpr ⟨disjoint_union_left.mpr ⟨w.sep, hp'⟩, hq'.symm⟩
  obtain ⟨V, hv, hvp, hvq, hfv⟩ := thicken ((w.fin false).union hp)
    ((w.fin true).union hq).isClosed.isOpen_compl (subset_compl_iff_disjoint_right.mpr hd)
  obtain ⟨W, hw, hwq, hwp, hfw⟩ := thicken ((w.fin true).union hq)
    hv.isOpen_compl (subset_compl_comm.mp hvq)
  let L (b : Bool) := if b then W else V
  have hl (b : Bool) : IsClosed (L b) := by
    cases b
    · exact hv
    · exact hw
  have hi (b : Bool) : w.F b ⊆ interior (L b) := by
    cases b
    · exact subset_union_left.trans hvp
    · exact subset_union_left.trans hwq
  let F (b : Bool) := w.F b ∪ frontier (L b)
  have hf (b : Bool) : (F b).Finite := by
    cases b
    · exact (w.fin _).union hfv
    · exact (w.fin _).union hfw
  have hs (b : Bool) : F b ⊆ L b := union_subset ((hi b).trans interior_subset)
    (frontier_subset_closure.trans (hl b).closure_subset)
  have hd' : Disjoint V W := (subset_compl_iff_disjoint_right.mp hwp).symm
  refine ⟨⟨F, hf, hd'.mono (hs false) (hs true)⟩, fun b ↦ (L b)ᶜ,
    fun b ↦ ⟨(hl b).isOpen_compl, ?_, subset_union_left, ?_, ?_⟩, ?_⟩
  · rw [closure_compl]
    exact disjoint_compl_right_iff_subset.mpr (hi b)
  · rw [frontier_compl]
    exact subset_union_right
  · intro K hK
    cases b
    · exact mp K (hK.trans (compl_subset_compl.mpr (subset_union_right.trans
        (hvp.trans interior_subset))))
    · exact mq K (hK.trans (compl_subset_compl.mpr (subset_union_right.trans
        (hwq.trans interior_subset))))
  · intro x
    by_cases h : x ∈ V
    · exact Or.inr (disjoint_left.mp hd' h)
    exact Or.inl h

/-- Conditions on two sequences of supports. -/
structure Grid (s r : Row) : Prop where
  /-- Frontiers of different colours never coincide. -/
  sep : ∀ n m, Disjoint (frontier (s.U n)) (frontier (r.U m))
  /-- At each level both colours together cover the interval. -/
  cover : ∀ n x, x ∈ s.U n ∨ x ∈ r.U n
  /-- First colour mesh. -/
  left : ∀ n : ℕ, Mesh (1 / (n + 1 : ℝ)) (s.U n)
  /-- Second colour mesh. -/
  right : ∀ n : ℕ, Mesh (1 / (n + 1 : ℝ)) (r.U n)

/-- Two rows satisfying the mesh and separation requirements exist. -/
theorem grid_exists : ∃ s r : Row, Grid s r := by
  choose next V hV hc using fun n : ℕ ↦ fun w : Walls ↦
    step w (show 0 < 1 / (n + 1 : ℝ) by positivity)
  let w : ℕ → Walls := Nat.rec ⟨fun _ ↦ ∅, fun _ ↦ finite_empty, disjoint_empty _⟩ next
  let U (b : Bool) (n : ℕ) := V n (w n) b
  have hm (b : Bool) : Monotone fun n ↦ (w n).F b :=
    monotone_nat_of_le_succ fun n ↦ (hV n (w n) b).2.2.1
  have hsub (b : Bool) (n : ℕ) : frontier (U b n) ⊆ (w (n + 1)).F b :=
    (hV n (w n) b).2.2.2.1
  choose S hS using fun b ↦ DimensionGap.Supports.of_open (U b)
    (fun n ↦ (hV n (w n) b).1) (fun i j hij ↦
      ((hV j (w j) b).2.1).mono_left ((hsub b i).trans (hm b hij)))
  let row (b : Bool) : Row := ⟨S b, fun n ↦ by
    rw [hS]
    exact ((w (n+1)).fin b).subset (hsub b n)⟩
  have he (b : Bool) : (row b).U = U b := hS b
  refine ⟨row false, row true, ?_, ?_, ?_, ?_⟩
  · intro n m
    rw [he, he]
    exact ((w (n + m + 1)).sep).mono
      ((hsub false n).trans (hm false (show n + 1 ≤ n + m + 1 by omega)))
      ((hsub true m).trans (hm true (show m + 1 ≤ n + m + 1 by omega)))
  · rw [he, he]
    exact fun n ↦ hc n (w n)
  · rw [he]
    exact fun n ↦ (hV n (w n) false).2.2.2.2
  · rw [he]
    exact fun n ↦ (hV n (w n) true).2.2.2.2

end TopologyByExample.OpenProblems.Resolved.Tagged
