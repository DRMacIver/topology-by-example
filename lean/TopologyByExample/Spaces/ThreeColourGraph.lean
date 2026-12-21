/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sets.Opens
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# A graph with three cofinite vertex colours

The edges from vertex k end at k+1 and k+4. The vertices in any
one congruence class modulo three converge cofinitely to all their
own points and to a further common limit. Neighbourhoods also contain
all but finitely many edges and respect the incidence order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace ThreeColourGraph

/-- The points are the vertices, edges and a common limit. -/
inductive Space where
  /-- Vertex number k. -/
  | vertex (k : ℕ)
  /-- Edge of length one or four, starting at vertex k. -/
  | edge (k : ℕ) (b : Bool)
  /-- An extra point, incomparable with all vertices and edges. -/
  | limit
  deriving DecidableEq

open Space

instance : Countable Space :=
  Function.Surjective.countable (f := Sum.elim vertex
    (Option.elim · limit fun p : ℕ × Bool ↦ edge p.1 p.2)) (by
      rintro (k | ⟨k, b⟩ | _)
      · exact ⟨.inl k, rfl⟩
      · exact ⟨.inr (some (k, b)), rfl⟩
      exact ⟨.inr none, rfl⟩)

instance : Infinite Space :=
  Infinite.of_injective vertex (by simp [Function.Injective])

/-- The terminal vertex of an edge. -/
def target (k : ℕ) (b : Bool) := k + 1 + 3 * b.toNat

/-- Incidence lower sets. -/
def down : Space → Set Space
  | vertex k => {vertex k}
  | edge k b => {edge k b, vertex k, vertex (target k b)}
  | limit => {limit}

/-- The closed colour class, including its common limit. -/
def colour (i : Fin 3) : Set Space :=
  insert limit (range fun n : ℕ ↦ vertex (3 * n + i.val))

/-- Membership of a vertex in a closed colour. -/
theorem vertex_mem_colour {k : ℕ} {i : Fin 3} :
    vertex k ∈ colour i ↔ k % 3 = i.val := by
  simp only [colour, mem_insert_iff, reduceCtorEq, false_or, mem_range, vertex.injEq]
  constructor
  · rintro ⟨n, rfl⟩
    omega
  exact fun _ ↦ ⟨k / 3, by omega⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (U.Nonempty → ∀ b, ∀ᶠ k in atTop, edge k b ∈ U) ∧
    (∀ i : Fin 3, limit ∈ U ∨ (∃ n : ℕ, vertex (3 * n + i.val) ∈ U) →
      ∀ᶠ n in atTop, vertex (3 * n + i.val) ∈ U) ∧
    ∀ k b, vertex k ∈ U ∨ vertex (target k b) ∈ U → edge k b ∈ U
  isOpen_univ := ⟨by simp, by simp, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun h b ↦ (hu.1 h.left b).and (hv.1 h.right b), fun i h ↦ ?_, fun k b h ↦ ?_⟩
    · refine (hu.2.1 i ?_).and (hv.2.1 i ?_)
      · exact h.imp And.left (fun ⟨n, hn⟩ ↦ ⟨n, hn.1⟩)
      exact h.imp And.right (fun ⟨n, hn⟩ ↦ ⟨n, hn.2⟩)
    exact ⟨hu.2.2 k b (h.imp And.left And.left), hv.2.2 k b (h.imp And.right And.right)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨x, U, hU, hx⟩ b
      exact ((hs U hU).1 ⟨x, hx⟩ b).mono fun _ h ↦ mem_sUnion_of_mem h hU
    · rintro i (⟨U, hU, hx⟩ | ⟨n, U, hU, hx⟩)
      · exact ((hs U hU).2.1 i (.inl hx)).mono fun _ h ↦ mem_sUnion_of_mem h hU
      exact ((hs U hU).2.1 i (.inr ⟨n, hx⟩)).mono fun _ h ↦ mem_sUnion_of_mem h hU
    rintro k b (⟨U, hU, hx⟩ | ⟨U, hU, hx⟩)
    · exact mem_sUnion_of_mem ((hs U hU).2.2 k b (.inl hx)) hU
    exact mem_sUnion_of_mem ((hs U hU).2.2 k b (.inr hx)) hU

/-- The open sets respect incidence and the three cofinite convergence conditions. -/
theorem op {U : Set Space} : IsOpen U ↔
    (U.Nonempty → ∀ b, ∀ᶠ k in atTop, edge k b ∈ U) ∧
    (∀ i : Fin 3, limit ∈ U ∨ (∃ n : ℕ, vertex (3 * n + i.val) ∈ U) →
      ∀ᶠ n in atTop, vertex (3 * n + i.val) ∈ U) ∧
    ∀ k b, vertex k ∈ U ∨ vertex (target k b) ∈ U → edge k b ∈ U := Iff.rfl

/-- Each colour together with the common limit is closed. -/
theorem closed_colour (i : Fin 3) : IsClosed (colour i) := by
  have he (k b) : edge k b ∉ colour i := by simp [colour]
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ b ↦ Eventually.of_forall fun k ↦ he k b,
    fun j h ↦ ?_, fun k b _ ↦ he k b⟩)
  rcases h with hl | ⟨n, hn⟩
  · exact (hl (mem_insert _ _)).elim
  simp only [mem_compl_iff, vertex_mem_colour] at hn
  exact Eventually.of_forall fun _ ↦ fun h ↦ hn (by have := vertex_mem_colour.mp h; omega)

/-- An infinite closed trace on a colour forces inclusion of the whole colour. -/
theorem entire {C : Set Space} (hc : IsClosed C) {i : Fin 3}
    (hi : {k : ℕ | k % 3 = i.val ∧ vertex k ∈ C}.Infinite) : colour i ⊆ C := by
  intro z hz
  by_contra hn
  have h : limit ∈ Cᶜ ∨ ∃ n, vertex (3 * n + i.val) ∈ Cᶜ := by
    rcases hz with rfl | ⟨n, rfl⟩
    · exact .inl hn
    exact .inr ⟨n, hn⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((op.mp hc.isOpen_compl).2.1 i h)
  apply hi
  apply (finite_Iic (3 * N + 2)).subset
  rintro k ⟨hk, hx⟩
  by_contra he
  exact hN (k / 3) (by simp at he; omega) ((show k = 3 * (k / 3) + i.val by omega) ▸ hx)

/-- Every incidence lower set is closed. -/
theorem closed (x : Space) : IsClosed (down x) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ b ↦ ?_, fun i _ ↦ ?_, ?_⟩)
  · cases x with
    | vertex k | limit => simp [down]
    | edge k a =>
      filter_upwards [eventually_gt_atTop k] with m hm
      simp [down, hm.ne']
  · cases x with
    | limit => simp [down]
    | vertex k =>
      filter_upwards [eventually_gt_atTop k] with m hm
      simp [down]; omega
    | edge k b =>
      filter_upwards [eventually_gt_atTop (target k b)] with m hm
      unfold target at hm
      simp only [mem_compl_iff, down, mem_insert_iff, mem_singleton_iff, vertex.injEq,
        reduceCtorEq, false_or, target]
      omega
  intro k b h
  cases x with
  | limit => simp [down]
  | vertex m => simp [down]
  | edge m c =>
    by_contra hn
    obtain ⟨rfl, rfl⟩ : k = m ∧ b = c := by simpa [down] using hn
    simp [down] at h

/-- The closure of a singleton is its incidence lower set. -/
theorem closure_singleton (x : Space) : closure {x} = down x := by
  apply Subset.antisymm
  · exact closure_minimal (singleton_subset_iff.mpr (by cases x <;> simp [down])) (closed x)
  intro y hy
  refine mem_closure_iff.mpr fun U hu hy' ↦ ⟨x, ?_, rfl⟩
  cases x with
  | vertex k | limit => rwa [← show y = _ from hy]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl
    · exact hy'
    · exact (op.mp hu).2.2 k b (.inl hy')
    exact (op.mp hu).2.2 k b (.inr hy')

/-- Specialisation is precisely incidence. -/
theorem spec {x y : Space} : y ⤳ x ↔ x ∈ down y := by
  rw [specializes_iff_mem_closure, closure_singleton]

/-- Continuous self-maps respect incidence. -/
theorem monotone {f : Space → Space} (hf : Continuous f) {x y : Space}
    (h : x ∈ down y) : f x ∈ down (f y) :=
  spec.mp ((spec.mpr h).map hf)


private theorem finite_edges {C : Set Space} (hc : IsClosed C) (hne : C ≠ univ)
    (b : Bool) : {k | edge k b ∈ C}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((op.mp hc.isOpen_compl).1
    (nonempty_compl.mpr hne) b)
  exact (finite_Iio N).subset fun k hk ↦ lt_of_not_ge fun he ↦ hN k he hk

private theorem finite_exception {C : Set Space} (hc : IsClosed C) (hne : C ≠ univ) :
    (C \ ⋃ i : {i : Fin 3 // colour i ⊆ C}, colour i.val).Finite := by
  let T := C \ ⋃ i : {i : Fin 3 // colour i ⊆ C}, colour i.val
  have he (b : Bool) : {x ∈ T | ∃ k, x = edge k b}.Finite := by
    apply ((finite_edges hc hne b).image (fun k ↦ edge k b)).subset
    rintro _ ⟨h, k, rfl⟩
    exact ⟨k, h.1, rfl⟩
  have hv (i : Fin 3) : {k : ℕ | k % 3 = i.val ∧ vertex k ∈ T}.Finite := by
    by_contra h
    have hall := entire hc (i := i) (Set.Infinite.mono
      (show {k : ℕ | k % 3 = i.val ∧ vertex k ∈ T} ⊆ {k | k % 3 = i.val ∧ vertex k ∈ C}
        from fun _ hh ↦ ⟨hh.1, hh.2.1⟩) h)
    obtain ⟨k, hk, hk'⟩ := Set.Infinite.nonempty h
    exact hk'.2 (mem_iUnion.mpr ⟨⟨i, hall⟩, vertex_mem_colour.mpr hk⟩)
  apply ((finite_singleton limit).union ((finite_iUnion he).union
    (finite_iUnion fun i ↦ (hv i).image vertex))).subset
  rintro (k | ⟨k, b⟩ | _) h
  · exact .inr (.inr (mem_iUnion.mpr ⟨⟨k % 3, by omega⟩, k, ⟨rfl, h⟩, rfl⟩))
  · exact .inr (.inl (mem_iUnion.mpr ⟨b, h, k, rfl⟩))
  exact .inl rfl

private def decode : Option (Set (Fin 3) × Finset Space) → Set Space
  | none => univ
  | some (I, S) => (S : Set Space) ∪ ⋃ i : I, colour i.val

/-- A proper closed set is a union of whole colours and a finite set. -/
theorem closed_form {C : Set Space} (hc : IsClosed C) (hne : C ≠ univ) :
    ∃ (I : Set (Fin 3)) (S : Finset Space), C = (S : Set Space) ∪ ⋃ i : I, colour i.val := by
  classical
  refine ⟨{i | colour i ⊆ C}, (finite_exception hc hne).toFinset, ?_⟩
  rw [Set.Finite.coe_toFinset]
  exact (sdiff_union_of_subset (show (⋃ i : {i : Fin 3 // colour i ⊆ C}, colour i.val) ⊆ C
    from iUnion_subset fun i ↦ i.property)).symm

instance : Countable (Opens Space) := by
  have hs (U : Opens Space) : ∃ d, decode d = (U : Set Space)ᶜ := by
    by_cases h : (U : Set Space)ᶜ = univ
    · exact ⟨none, h.symm⟩
    obtain ⟨I, S, he⟩ := closed_form U.isOpen.isClosed_compl h
    exact ⟨some (I, S), he.symm⟩
  choose d hd using hs
  exact Function.Injective.countable (f := d) fun U V he ↦
    SetLike.coe_injective (compl_injective ((hd U).symm.trans ((congrArg decode he).trans (hd V))))

/-- All the opens together give a countable basis. -/
theorem secondCountable : SecondCountableTopology Space := by
  apply isTopologicalBasis_opens.secondCountableTopology
  apply Set.Countable.mono _ (Set.countable_range (fun U : Opens Space ↦ (U : Set Space)))
  exact fun U hu ↦ ⟨⟨U, hu⟩, rfl⟩

end ThreeColourGraph

end TopologyByExample
