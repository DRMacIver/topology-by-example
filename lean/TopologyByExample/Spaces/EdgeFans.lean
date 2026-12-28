/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.BasisMultiplicity
import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Sequences between pairs of vertices

Each edge at each height has a centre and two sequences tending to it.
Neighbourhoods of a vertex include all the terms on its side beyond a
chosen height. Basic neighbourhoods of two vertices have closures
meeting at the centres of all sufficiently high edges joining them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology Function

namespace TopologyByExample.EdgeFans

/-- The uncountable set of vertices. -/
abbrev Vertex := Set ℕ

/-- An edge records its height and both (possibly equal) endpoints. -/
abbrev Edge := ℕ × (Bool → Vertex)

/-- Each edge carries the common limit of two convergent sequences. -/
inductive Space
  | vertex (x : Vertex)
  | centre (e : Edge)
  | term (e : Edge) (b : Bool) (k : ℕ)

open Space

instance : Nontrivial Space :=
  ⟨vertex ∅, centre (0, fun _ ↦ ∅), by simp⟩

/-- The extra points included by the cut at a vertex or a centre. -/
def incident : Space → ℕ → Space → Prop
  | vertex x, n, term e b _ => n ≤ e.1 ∧ e.2 b = x
  | centre e, n, term f _ k => e = f ∧ n ≤ k
  | _, _, _ => False

/-- A basic neighbourhood, cut off by height at a vertex and by
sequence index at a centre. -/
def basic (x : Space) (n : ℕ) : Set Space := {z | z = x ∨ incident x n z}

private theorem mem (x : Space) (n : ℕ) : x ∈ basic x n := Or.inl rfl

private theorem nested (x : Space) {n m : ℕ} (h : n ≤ m) : basic x m ⊆ basic x n := by
  intro z hz
  exact Or.imp_right (by cases x <;> cases z <;> simp [incident] <;> grind) hz

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ n, basic x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter := by
    rintro U V ho hp x ⟨hu, hv⟩
    obtain ⟨n, hn⟩ := ho x hu
    obtain ⟨m, hm⟩ := hp x hv
    exact ⟨max n m, subset_inter ((nested _ (le_max_left _ _)).trans hn)
      ((nested _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion := by
    rintro S hs x ⟨U, hu, hx⟩
    obtain ⟨n, hn⟩ := hs U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

private theorem isOpen_basic (x : Space) (n : ℕ) : IsOpen (basic x n) := by
  rintro z (rfl | hz)
  · exact ⟨n, Subset.rfl⟩
  refine ⟨0, ?_⟩
  rintro w (rfl | hw)
  · exact Or.inr hz
  cases z <;> cases x <;> cases w <;> simp [incident] at hz hw

private def height : Space → ℕ
  | vertex _ => 0
  | centre e => e.1
  | term e _ k => max e.1 k

instance : T2Space Space where
  t2 x y h := by
    let n := max (height x) (height y) + 1
    have hx : height x < n := Nat.lt_succ_of_le (le_max_left _ _)
    have hy : height y < n := Nat.lt_succ_of_le (le_max_right _ _)
    refine ⟨_, _, isOpen_basic x n, isOpen_basic y n, mem _ _, mem _ _, disjoint_left.mpr ?_⟩
    rintro z (rfl | hz) (he | hw)
    · exact h he
    · cases z <;> cases y <;> simp [incident] at hw <;> simp [height] at hx <;> grind
    · subst y
      cases x <;> cases z <;> simp [incident] at hz <;> simp [height] at hy <;> grind
    cases x <;> cases y <;> cases z <;> simp [incident] at hz hw <;>
      simp [height] at hx hy <;> grind

private def layer : ℕ ⊕ (ℕ × ℕ) ⊕ (ℕ × Bool × ℕ) → Set (Set Space)
  | .inl n => range (fun x ↦ basic (vertex x) n)
  | .inr (.inl (m, n)) => range (fun f ↦ basic (centre (m, f)) n)
  | .inr (.inr (m, b, k)) => range (fun f ↦ basic (term (m, f) b k) 0)

private theorem vertex_layer (n : ℕ) (p : Space) :
    ∃ V ∈ 𝓝 p, {U ∈ layer (.inl n) | (U ∩ V).Nonempty}.Finite := by
  refine ⟨_, (isOpen_basic p 0).mem_nhds (mem _ _), ?_⟩
  cases p with
  | vertex x =>
    apply (finite_singleton (basic (vertex x) n)).subset
    rintro _ ⟨⟨y, rfl⟩, z, hz, hx⟩
    cases z <;> simp [basic, incident] at hx hz ⊢ <;> grind
  | centre e =>
    apply (finite_range (fun b ↦ basic (vertex (e.2 b)) n)).subset
    rintro _ ⟨⟨y, rfl⟩, z, hz, hx⟩
    rcases z with x | d | ⟨d, b, k⟩ <;>
      simp only [basic, incident, mem_ofPred_eq, reduceCtorEq, or_self, zero_le, and_true,
        false_or] at hx hz
    exact ⟨b, by simp [hx, hz.2]⟩
  | term e b k =>
    apply (finite_singleton (basic (vertex (e.2 b)) n)).subset
    rintro _ ⟨⟨y, rfl⟩, z, hz, hx⟩
    have he : z = term e b k := by cases z <;> simp_all [basic, incident]
    subst z
    simp only [basic, incident, mem_ofPred_eq, reduceCtorEq, false_or] at hz
    rw [hz.2]
    exact mem_singleton _

private theorem edge_layer (m : ℕ) (B : (Bool → Vertex) → Set Space)
    (h : ∀ f z, z ∈ B f → z = centre (m, f) ∨ ∃ b k, z = term (m, f) b k)
    (p : Space) : ∃ V ∈ 𝓝 p, {U ∈ range B | (U ∩ V).Nonempty}.Finite := by
  refine ⟨_, (isOpen_basic p (m + 1)).mem_nhds (mem _ _), ?_⟩
  rcases p with x | e | ⟨e, b, k⟩
  · apply finite_empty.subset
    rintro _ ⟨⟨f, rfl⟩, z, hz, hx⟩
    rcases h f z hz with rfl | ⟨b, k, rfl⟩ <;> simp [basic, incident] at hx
  · apply (finite_singleton (B e.2)).subset
    rintro _ ⟨⟨f, rfl⟩, z, hz, hx⟩
    rcases h f z hz with rfl | ⟨b, k, rfl⟩ <;> simp [basic, incident] at hx <;> grind
  apply (finite_singleton (B e.2)).subset
  rintro _ ⟨⟨f, rfl⟩, z, hz, hx⟩
  rcases h f z hz with rfl | ⟨c, j, rfl⟩ <;> simp [basic, incident] at hx
  grind

/-- Fix the depth at vertices, the height and depth at centres, and
the height, side and index at isolated terms. -/
theorem sigmaLocallyFinite : SigmaLocallyFiniteBase Space := by
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ ⊕ (ℕ × ℕ) ⊕ (ℕ × Bool × ℕ))
  refine ⟨⟨fun i ↦ layer (g i), ?_, ?_⟩⟩
  · rw [hg.iUnion_comp]
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro U hU
      obtain ⟨i, hi⟩ := mem_iUnion.mp hU
      rcases i with n | (⟨m, n⟩ | ⟨m, b, k⟩) <;> obtain ⟨f, rfl⟩ := hi <;>
        exact isOpen_basic _ _
    intro p U hx ho
    obtain ⟨n, hn⟩ := ho p hx
    rcases p with x | ⟨m, f⟩ | ⟨⟨m, f⟩, b, k⟩
    · exact ⟨_, mem_iUnion.mpr ⟨.inl n, mem_range_self x⟩, mem _ _, hn⟩
    · exact ⟨_, mem_iUnion.mpr ⟨.inr (.inl (m, n)), mem_range_self f⟩, mem _ _, hn⟩
    refine ⟨_, mem_iUnion.mpr ⟨.inr (.inr (m, b, k)), mem_range_self f⟩, mem _ _, ?_⟩
    rintro z (rfl | hz)
    · exact hx
    cases z <;> simp [incident] at hz
  intro i
  apply BasisMultiplicity.locallyFinite_iff.mp
  intro p
  change ∃ V ∈ 𝓝 p, {U ∈ layer (g i) | (U ∩ V).Nonempty}.Finite
  rcases g i with n | (⟨m, n⟩ | ⟨m, b, k⟩)
  · exact vertex_layer n p
  · refine edge_layer m (fun f ↦ basic (centre (m, f)) n) ?_ p
    rintro f z (rfl | hz)
    · exact Or.inl rfl
    rcases z with x | e | ⟨e, b, k⟩ <;> simp only [incident] at hz
    exact Or.inr ⟨b, k, by rw [hz.1]⟩
  refine edge_layer m (fun f ↦ basic (term (m, f) b k) 0) ?_ p
  rintro f z (rfl | hz)
  · exact Or.inr ⟨b, k, rfl⟩
  cases z <;> simp [incident] at hz

/-- Distinct vertices require distinct layers in any σ-discrete basis. -/
theorem not_sigmaDiscrete : ¬SigmaDiscreteBase Space := by
  rintro ⟨B, hb, hd⟩
  choose U hu hx hs using fun x ↦ hb.mem_nhds_iff.mp
    ((isOpen_basic (vertex x) 0).mem_nhds (mem _ _))
  choose a ha using fun x ↦ mem_iUnion.mp (hu x)
  choose d h using fun x ↦ (hb.isOpen (hu x)) (vertex x) (hx x)
  have inj : Injective a := by
    intro x y he
    let m := max (d x) (d y)
    let e : Edge := (m, fun b ↦ if b then x else y)
    obtain ⟨V, ho, hp, hf⟩ := hd (a x) (centre e)
    obtain ⟨n, hn⟩ := ho _ hp
    have hi : U x = U y := by
      refine congr_arg Subtype.val (hf ⟨U x, ha x⟩ ⟨U y, he.symm ▸ ha y⟩
        ⟨term e true n, hn (Or.inr ⟨rfl, le_rfl⟩), h x (Or.inr ⟨le_max_left _ _, rfl⟩)⟩
        ⟨term e false n, hn (Or.inr ⟨rfl, le_rfl⟩), h y (Or.inr ⟨le_max_right _ _, rfl⟩)⟩)
    simpa [basic, incident] using hs y (hi ▸ hx x : vertex x ∈ U y)
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set]
    exact (Cardinal.aleph0_le_mk ℕ).trans_lt (Cardinal.cantor _)
  exact not_countable (α := Set ℕ) inj.countable

end TopologyByExample.EdgeFans
