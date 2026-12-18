/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeBundle

/-!
# Extending finite families of nested bundles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

attribute [local instance] cc td pe ne

namespace Growth

/-- A strict thin extension. -/
def Below (A B : Bundle) : Prop := A.plane ⊆ B.plane ∧ B.Sparse A.plane

/-- Non-nested pairs may only meet on the current pins. -/
def Compatible (D : Core) (A B : Bundle) : Prop :=
  A = B ∨ Below A B ∨ Below B A ∨ A.plane ∩ B.plane ⊆ pins D

/-- Compatibility is symmetric. -/
theorem Compatible.symm {D : Core} {A B : Bundle} (h : Compatible D A B) :
    Compatible D B A := by
  unfold Compatible at *
  rw [inter_comm, eq_comm]
  tauto

/-- Partial construction with finitely many bundles. -/
structure Stage (R : Bundle) where
  /-- A dense transversal extended during the construction. -/
  core : Core
  /-- Bundles so far. -/
  nodes : Set Bundle
  /-- The list is finite at each stage. -/
  fin : nodes.Finite
  /-- Root containment. -/
  sub : ∀ B ∈ nodes, B.plane ⊆ R.plane
  /-- The nesting invariant. -/
  ok : ∀ A ∈ nodes, ∀ B ∈ nodes, Compatible core A B

variable {R : Bundle}

instance : Preorder (Stage R) where
  le s t := s.core.points ⊆ t.core.points ∧ s.nodes ⊆ t.nodes
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

/-- Pins increase with the core. -/
theorem pins_mono {D E : Core} (h : D.points ⊆ E.points) : pins D ⊆ pins E :=
  image_mono h

/-- Add a new bundle meeting the invariant. -/
theorem Stage.adjoin (s : Stage R) {A : Bundle} (ha : A.plane ⊆ R.plane)
    (h : ∀ B ∈ s.nodes, Compatible s.core A B) :
    ∃ t : Stage R, s ≤ t ∧ A ∈ t.nodes := by
  refine ⟨⟨s.core, insert A s.nodes, s.fin.insert _, ?_, ?_⟩,
    ⟨Subset.rfl, subset_insert _ _⟩, mem_insert _ _⟩
  · rintro B (rfl | hb)
    · exact ha
    exact s.sub _ hb
  · rintro B (rfl | hb) C (rfl | hc)
    · exact Or.inl rfl
    · exact h C hc
    · exact (h B hb).symm
    exact s.ok B hb C hc

/-- Avoid the union of all old thin obstacles. -/
theorem sparse_family (B : Bundle) {N : Set Bundle} (hN : N.Finite) :
    ∃ K, B.Sparse K ∧ ∀ E ∈ N, B.Sparse E.plane → E.plane ⊆ K := by
  classical
  induction N, hN using Set.Finite.induction_on with
  | empty => exact ⟨∅, B.sparse_empty, by simp⟩
  | @insert E s _ _ ih =>
    obtain ⟨K, hk, h⟩ := ih
    by_cases he : B.Sparse E.plane
    · refine ⟨K ∪ E.plane, B.sparse_union hk he, ?_⟩
      rintro N (rfl | hn) hh
      · exact subset_union_right
      exact (h N hn hh).trans subset_union_left
    refine ⟨K, hk, ?_⟩
    rintro N (rfl | hn) hh
    · contradiction
    exact h N hn hh

/-- Insert a child respecting all older bundles, with optional extra obstacles. -/
theorem Stage.child (s : Stage R) {B : Bundle} (hb : B ∈ s.nodes)
    {K F : Set (ℝ × ℝ)} (hk : B.Sparse K) (hf : F.Finite) (hfb : F ⊆ B.plane ∩ pins s.core)
    (f : C(cantorSet, cantorSet)) (hpin : ∀ x t, B.pt (x, t) ∈ F → f x = t)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ t ≥ s, ∃ A ∈ t.nodes, Below A B ∧ F ⊆ A.plane ∧
      A.plane ∩ K ⊆ F ∧ Thin A.plane ε ∧
      ∀ p, dist (A.h p) (B.h (p.1, f p.1)) < ε := by
  obtain ⟨L, hl, hL⟩ := sparse_family B s.fin
  obtain ⟨A, ha, hs, hfa, hav, ht, hd⟩ :=
    Bundle.child (B.sparse_union hk hl) hf (hfb.trans inter_subset_left) f hpin hε
  have ho : ∀ E ∈ s.nodes, Compatible s.core A E := by
    intro E he
    have hu (h : B.plane ⊆ E.plane) (h' : E.Sparse A.plane) :
        Compatible s.core A E := Or.inr (Or.inl ⟨ha.trans h, h'⟩)
    rcases s.ok B hb E he with rfl | h | h | h
    · exact hu Subset.rfl hs
    · exact hu h.1 (E.sparse_sub h.2 A.compact.isClosed ha)
    · exact Or.inr (Or.inr (Or.inr fun _ hp ↦
        (hfb (hav ⟨hp.1, Or.inr (hL E he h.2 hp.2)⟩)).2))
    exact Or.inr (Or.inr (Or.inr fun _ hp ↦ h ⟨ha hp.1, hp.2⟩))
  obtain ⟨t, hst, hat⟩ := s.adjoin (ha.trans (s.sub B hb)) ho
  exact ⟨t, hst, A, hat, ⟨ha, hs⟩, hfa, fun _ h ↦ hav ⟨h.1, Or.inl h.2⟩, ht, hd⟩

/-- Two children of small vertical diameter meeting exactly on the prescribed pins. -/
def Fork (N : Set Bundle) (B : Bundle) (F H : Set (ℝ × ℝ)) (ε : ℝ) : Prop :=
  ∃ A ∈ N, ∃ E ∈ N, A.plane ⊆ B.plane ∧ E.plane ⊆ B.plane ∧ F ⊆ A.plane ∩ E.plane ∧
    Disjoint (A.plane ∪ E.plane) H ∧ Thin A.plane ε ∧ Thin E.plane ε ∧ A.plane ∩ E.plane ⊆ F

/-- Realize a fork request. -/
theorem Stage.fork (s : Stage R) {B : Bundle} (hb : B ∈ s.nodes)
    {F H : Set (ℝ × ℝ)} (hf : F.Finite) (hfb : F ⊆ B.plane ∩ pins s.core)
    (hi : InjOn Prod.fst F) (hh : H.Finite) (hd : Disjoint F H)
    {ε : ℝ} (hε : 0 < ε) : ∃ t ≥ s, Fork t.nodes B F H ε := by
  obtain ⟨f, hpin⟩ := Bundle.section_pins (B := B) hf hi
  obtain ⟨t, hst, A, ha, hab, hfa, hav, hat, -⟩ :=
    s.child hb (B.sparse_finite hh) hf hfb f hpin hε
  obtain ⟨u, htu, E, he, heb, hfe, hev, het, -⟩ :=
    t.child (hst.2 hb) (B.sparse_union (B.sparse_finite hh) hab.2)
      hf (fun _ h ↦ ⟨(hfb h).1, pins_mono hst.1 (hfb h).2⟩) f hpin hε
  refine ⟨u, hst.trans htu, A, htu.2 ha, E, he, hab.1, heb.1, subset_inter hfa hfe, ?_,
    hat, het, fun _ hp ↦ hev ⟨hp.2, Or.inr hp.1⟩⟩
  apply disjoint_left.mpr
  rintro p (hp | hp) h
  · exact hd.notMem_of_mem_left (hav ⟨hp, h⟩) h
  exact hd.notMem_of_mem_left (hev ⟨hp, Or.inl h⟩) h

/-- Ordered children on part of the requested window. -/
def Split (N : Set Bundle) (B : Bundle) (U : Set cantorSet) : Prop :=
  ∃ A ∈ N, ∃ E ∈ N, A.plane ⊆ B.plane ∧ E.plane ⊆ B.plane ∧
    ∃ V : Set cantorSet, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧
    ∃ q : ℝ, ∀ x ∈ V, ∀ y : ℝ,
      ((x.val, y) ∈ A.plane → y < q) ∧ ((x.val, y) ∈ E.plane → q < y)

/-- Realize a split request. -/
theorem Stage.split (s : Stage R) {B : Bundle} (hb : B ∈ s.nodes)
    {U : Set cantorSet} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ t ≥ s, Split t.nodes B U := by
  obtain ⟨x, hx⟩ := hn
  let a : cantorSet := ⟨0, zero_mem_cantorSet⟩
  obtain ⟨b, _, hb'⟩ := Conj5CantorCenters.exists_cantor_point_avoiding_countable
    (countable_singleton a) isOpen_univ univ_nonempty
  have hne : B.h (x, a) ≠ B.h (x, b) := fun h ↦ hb' (B.inj x h).symm
  have hp : ∃ c d : cantorSet, B.h (x, c) < B.h (x, d) := by
    rcases hne.lt_or_gt with h | h
    · exact ⟨a,b,h⟩
    exact ⟨b,a,h⟩
  obtain ⟨c, d, hcd⟩ := hp
  obtain ⟨q, hc, hd⟩ := exists_between hcd
  let ε := min (q - B.h (x,c)) (B.h (x,d) - q) / 2
  have hε : 0 < ε := half_pos (lt_min (sub_pos.mpr hc) (sub_pos.mpr hd))
  have hε' : ε < min (q - B.h (x,c)) (B.h (x,d) - q) :=
    half_lt_self (lt_min (sub_pos.mpr hc) (sub_pos.mpr hd))
  obtain ⟨t, hst, A, ha, hab, -, -, -, hl⟩ :=
    s.child hb B.sparse_empty finite_empty (empty_subset _) (.const _ c)
      (by simp) hε
  obtain ⟨u, htu, E, he, heb, -, -, -, hr⟩ :=
    t.child (hst.2 hb) B.sparse_empty finite_empty (empty_subset _) (.const _ d)
      (by simp) hε
  let V := U ∩ {z : cantorSet | B.h (z,c) < q - ε} ∩ {z : cantorSet | q + ε < B.h (z,d)}
  refine ⟨u, hst.trans htu, A, htu.2 ha, E, he, hab.1, heb.1, V,
    (ho.inter (isOpen_lt (by fun_prop) continuous_const)).inter
      (isOpen_lt continuous_const (by fun_prop)),
    ⟨x, ⟨hx, ?_⟩, ?_⟩, fun _ h ↦ h.1.1, q, ?_⟩
  · change B.h (x,c) < q - ε
    linarith [(lt_min_iff.mp hε').1]
  · change q + ε < B.h (x,d)
    linarith [(lt_min_iff.mp hε').2]
  rintro z ⟨⟨-, h1⟩, h2⟩ y
  change B.h (z,c) < q - ε at h1
  change q + ε < B.h (z,d) at h2
  constructor
  · intro h
    obtain ⟨w, rfl⟩ := A.mem.mp h
    have hh : dist (A.h (z,w)) (B.h (z,c)) < ε := hl (z,w)
    rw [Real.dist_eq] at hh
    linarith [(abs_lt.mp hh).2]
  intro h
  obtain ⟨w, rfl⟩ := E.mem.mp h
  have hh : dist (E.h (z,w)) (B.h (z,d)) < ε := hr (z,w)
  rw [Real.dist_eq] at hh
  linarith [(abs_lt.mp hh).1]

end Growth
end TopologyByExample.MetricZFC
