/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Coded fences

There is a ray for every subset of the natural numbers. Isolated vertices are
joined by points whose least neighbourhoods contain the two endpoints. A leaf
below a single vertex records membership of its index in the subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CodedFences

/-- Vertices and edges of rays indexed by subsets of ℕ, with one leaf at each marked vertex. -/
inductive Space
  | vertex (b : Set ℕ) (n : ℕ)
  | edge (b : Set ℕ) (n : ℕ)
  | leaf (b : Set ℕ) (n : ℕ) (h : n ∈ b)

open Space

instance : Nontrivial Space := ⟨⟨vertex ∅ 0, edge ∅ 0, by simp⟩⟩

/-- A point together with its incident vertices. -/
def block : Space → Set Space
  | vertex b n => {vertex b n}
  | edge b n => {edge b n, vertex b n, vertex b (n + 1)}
  | leaf b n h => {leaf b n h, vertex b n}

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, block x ⊆ U
  isOpen_univ _ _ := subset_univ _
  isOpen_inter _ _ hu hv x hx := subset_inter (hu x hx.1) (hv x hx.2)
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    exact (h U hu x hxu).trans (subset_sUnion_of_mem hu)

private theorem mem_block (x : Space) : x ∈ block x := by
  cases x with
  | vertex _ _ => rfl
  | edge _ _ | leaf _ _ _ => exact Or.inl rfl

private theorem vertex_in_block (x : Space) : ∃ b n, vertex b n ∈ block x := by
  cases x with
  | vertex b n => exact ⟨b, n, rfl⟩
  | edge b n => exact ⟨b, n, Or.inr (Or.inl rfl)⟩
  | leaf b n _ => exact ⟨b, n, Or.inr rfl⟩

private theorem eq_or_vertex {x y : Space} (h : y ∈ block x) :
    y = x ∨ ∃ b n, y = vertex b n := by
  cases x with
  | vertex _ _ => exact Or.inl h
  | edge b n =>
    rcases h with he | he | he
    · exact Or.inl he
    · exact Or.inr ⟨b, n, he⟩
    exact Or.inr ⟨b, n + 1, he⟩
  | leaf b n _ =>
    exact Or.imp_right (fun he ↦ ⟨b, n, he⟩) h

/-- Each block is the least open neighbourhood of its point. -/
theorem isOpen_block (x : Space) : IsOpen (block x) := by
  intro y hy
  rcases eq_or_vertex hy with rfl | ⟨b, n, rfl⟩
  · exact Subset.rfl
  exact singleton_subset_iff.mpr hy

private theorem finite_block (x : Space) : (block x).Finite := by
  cases x with
  | vertex _ _ => exact finite_singleton _
  | edge _ _ => exact ((finite_singleton _).insert _).insert _
  | leaf _ _ _ => exact (finite_singleton _).insert _

private theorem incident {b : Set ℕ} {n : ℕ} {x : Space} (h : vertex b n ∈ block x) :
    x = vertex b n ∨ x = edge b n ∨ (∃ k, n = k + 1 ∧ x = edge b k) ∨
      ∃ hn : n ∈ b, x = leaf b n hn := by
  cases x with
  | vertex _ _ => exact Or.inl (Eq.symm h)
  | edge c k =>
    rcases h with h | h | h
    · cases h
    · cases h
      exact Or.inr (Or.inl rfl)
    cases h
    exact Or.inr (Or.inr (Or.inl ⟨k, rfl, rfl⟩))
  | leaf c k hk =>
    rcases h with h | h
    · cases h
    cases h
    exact Or.inr (Or.inr (Or.inr ⟨hk, rfl⟩))

private theorem finite_at_vertex (b : Set ℕ) (n : ℕ) :
    {x | vertex b n ∈ block x}.Finite := by
  let L := {x | ∃ hn : n ∈ b, x = leaf b n hn}
  have hl : L.Subsingleton := by
    rintro _ ⟨_, rfl⟩ _ ⟨_, rfl⟩
    rfl
  refine (((hl.finite.insert (edge b (n - 1))).insert (edge b n)).insert (vertex b n)).subset ?_
  intro x hx
  rcases incident hx with h | h | ⟨k, rfl, h⟩ | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  exact Or.inr (Or.inr (Or.inr h))

private theorem finite_at (x : Space) : {U ∈ range block | x ∈ U}.Finite := by
  obtain ⟨b, n, hn⟩ := vertex_in_block x
  refine ((finite_at_vertex b n).image block).subset ?_
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  exact ⟨y, isOpen_block y x hy hn, rfl⟩

/-- The finite blocks form a locally finite base. -/
theorem locallyFiniteBase : HasLocallyFiniteBase Space := by
  refine ⟨range block, isTopologicalBasis_of_isOpen_of_nhds
    (forall_mem_range.mpr isOpen_block) (fun x U hx hu ↦
      ⟨_, mem_range_self x, mem_block x, hu x hx⟩), BasisMultiplicity.locallyFinite_iff.mp ?_⟩
  intro x
  refine ⟨block x, (isOpen_block x).mem_nhds (mem_block x),
    ((finite_block x).biUnion (t := fun y ↦ {U ∈ range block | y ∈ U})
      fun y _ ↦ finite_at y).subset ?_⟩
  rintro U ⟨hu, y, hy, hyx⟩
  exact mem_iUnion₂.mpr ⟨y, hyx, hu, hy⟩

/-- Each subset of ℕ gives a different initial vertex. -/
theorem uncountable : ¬ Countable Space := by
  intro hc
  have hi : Function.Injective (fun b : Set ℕ ↦ vertex b 0) :=
    fun _ _ he ↦ (vertex.inj he).1
  have h := Cardinal.mk_le_aleph0_iff.mpr hi.countable
  rw [Cardinal.mk_set_nat] at h
  exact Cardinal.aleph0_lt_continuum.not_ge h

private theorem map_mem (e : Space ≃ₜ Space) {x y : Space} (h : x ∈ block y) :
    e x ∈ block (e y) :=
  (isOpen_block (e y)).preimage e.continuous y (mem_block (e y)) h

private theorem map_vertex (e : Space ≃ₜ Space) (b : Set ℕ) (n : ℕ) :
    ∃ c m, e (vertex b n) = vertex c m := by
  obtain ⟨c, m, hm⟩ := vertex_in_block (e (vertex b n))
  have h := map_mem e.symm hm
  rw [e.symm_apply_apply] at h
  exact ⟨c, m, (e.symm_apply_eq.mp h).symm⟩

private theorem common_block {b c : Set ℕ} {n m : ℕ} {z : Space}
    (hne : vertex b n ≠ vertex c m) (hx : vertex b n ∈ block z)
    (hy : vertex c m ∈ block z) :
    b = c ∧ ((m = n + 1 ∧ z = edge b n) ∨ (n = m + 1 ∧ z = edge b m)) := by
  rcases incident hx with rfl | rfl | ⟨k, rfl, rfl⟩ | ⟨_, rfl⟩
  · exact (hne (Eq.symm hy)).elim
  · rcases hy with h | h | h
    · cases h
    · exact (hne (Eq.symm h)).elim
    cases h
    exact ⟨rfl, Or.inl ⟨rfl, rfl⟩⟩
  · rcases hy with h | h | h
    · cases h
    · cases h
      exact ⟨rfl, Or.inr ⟨rfl, rfl⟩⟩
    exact (hne (Eq.symm h)).elim
  rcases hy with h | h
  · cases h
  exact (hne (Eq.symm h)).elim

private def Adjacent (x y : Space) : Prop :=
  x ≠ y ∧ ∃ z, x ∈ block z ∧ y ∈ block z

private theorem adjacent_succ (b : Set ℕ) (n : ℕ) :
    Adjacent (vertex b n) (vertex b (n + 1)) :=
  ⟨fun h ↦ Nat.succ_ne_self n (vertex.inj h).2.symm, edge b n,
    Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)⟩

private theorem Adjacent.symm {x y} (h : Adjacent x y) : Adjacent y x := by
  obtain ⟨hne, z, hx, hy⟩ := h
  exact ⟨hne.symm, z, hy, hx⟩

private theorem Adjacent.map {x y} (h : Adjacent x y) (e : Space ≃ₜ Space) :
    Adjacent (e x) (e y) := by
  obtain ⟨hne, z, hx, hy⟩ := h
  exact ⟨fun he ↦ hne (e.injective he), e z, map_mem e hx, map_mem e hy⟩

private theorem adjacent_cases {b c : Set ℕ} {n m : ℕ}
    (h : Adjacent (vertex b n) (vertex c m)) : b = c ∧ (m = n + 1 ∨ n = m + 1) := by
  obtain ⟨hne, z, hx, hy⟩ := h
  obtain ⟨he, hstep⟩ := common_block hne hx hy
  exact ⟨he, hstep.imp And.left And.left⟩

private theorem map_initial (e : Space ≃ₜ Space) (b : Set ℕ) :
    ∃ c, e (vertex b 0) = vertex c 0 := by
  obtain ⟨c, n, he⟩ := map_vertex e b 0
  cases n with
  | zero => exact ⟨c, he⟩
  | succ n =>
    have unique (k : ℕ) (hk : Adjacent (vertex c (n + 1)) (vertex c k)) :
        e.symm (vertex c k) = vertex b 1 := by
      obtain ⟨d, m, hd⟩ := map_vertex e.symm c k
      have h := hk.map e.symm
      rw [← he, e.symm_apply_apply, hd] at h
      obtain ⟨rfl, hm | hm⟩ := adjacent_cases h
      · rw [hd, hm]
      omega
    have heq := e.symm.injective ((unique n (adjacent_succ c n).symm).trans
      (unique _ (adjacent_succ c (n + 1))).symm)
    have h := (vertex.inj heq).2
    omega

private theorem map_ray (e : Space ≃ₜ Space) (b : Set ℕ) :
    ∃ c, ∀ n, e (vertex b n) = vertex c n := by
  obtain ⟨c, hc⟩ := map_initial e b
  refine ⟨c, fun n ↦ ?_⟩
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => exact hc
    | succ n =>
      obtain ⟨d, m, hd⟩ := map_vertex e b (n + 1)
      have h := (adjacent_succ b n).map e
      rw [ih n (Nat.lt_succ_self n), hd] at h
      obtain ⟨rfl, hm | hm⟩ := adjacent_cases h
      · rw [hd, hm]
      have heq := e.injective (hd.trans (ih m (by omega)).symm)
      have hmn := (vertex.inj heq).2
      omega

private theorem map_edge (e : Space ≃ₜ Space) {b c : Set ℕ}
    (hv : ∀ n, e (vertex b n) = vertex c n) (n : ℕ) :
    e (edge b n) = edge c n := by
  have h₁ : vertex c n ∈ block (e (edge b n)) := by
    rw [← hv]
    exact map_mem e (Or.inr (Or.inl rfl))
  have h₂ : vertex c (n + 1) ∈ block (e (edge b n)) := by
    rw [← hv]
    exact map_mem e (Or.inr (Or.inr rfl))
  obtain ⟨-, ⟨-, he⟩ | ⟨h, -⟩⟩ := common_block (adjacent_succ c n).1 h₁ h₂
  · exact he
  omega

private theorem map_leaf (e : Space ≃ₜ Space) {b c : Set ℕ}
    (hv : ∀ n, e (vertex b n) = vertex c n) (n : ℕ) (h : n ∈ b) :
    ∃ h' : n ∈ c, e (leaf b n h) = leaf c n h' := by
  have hm : vertex c n ∈ block (e (leaf b n h)) := by
    rw [← hv]
    exact map_mem e (Or.inr rfl)
  rcases incident hm with he | he | ⟨k, -, he⟩ | he
  · cases e.injective (he.trans (hv n).symm)
  · cases e.injective (he.trans (map_edge e hv n).symm)
  · cases e.injective (he.trans (map_edge e hv k).symm)
  exact he

private theorem fixed_vertices (e : Space ≃ₜ Space) (b : Set ℕ) :
    ∀ n, e (vertex b n) = vertex b n := by
  obtain ⟨c, hc⟩ := map_ray e b
  have hbc : b = c := by
    apply Subset.antisymm
    · exact fun n hn ↦ (map_leaf e hc n hn).choose
    have hi (n : ℕ) : e.symm (vertex c n) = vertex b n := e.symm_apply_eq.mpr (hc n).symm
    exact fun n hn ↦ (map_leaf e.symm hi n hn).choose
  rwa [← hbc] at hc

/-- Each homeomorphism fixes each ray index by the positions of its leaves. -/
theorem rigid : RigidSpace Space := by
  refine ⟨fun e ↦ Homeomorph.ext fun x ↦ ?_⟩
  change e x = x
  cases x with
  | vertex b n => exact fixed_vertices e b n
  | edge b n => exact map_edge e (fixed_vertices e b) n
  | leaf b n h => exact (map_leaf e (fixed_vertices e b) n h).choose_spec

end TopologyByExample.CodedFences
