/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Separating closed sets by a discrete frontier

Work with a basis having discrete frontiers. A countable cover by such
open sets distinguishes a given pair of disjoint closed sets. Give earlier
sets priority. Locally only finitely many of their frontiers can then
contribute to the new frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

variable {X : Type} [TopologicalSpace X] {S T : Set X}

/-- A set which meets a neighbourhood of each point in finitely many points. -/
def Thin (S : Set X) : Prop := ∀ x, ∃ U ∈ 𝓝 x, (S ∩ U).Finite

theorem thin_empty : Thin (∅ : Set X) :=
  fun _ ↦ ⟨univ, univ_mem, finite_empty.subset inter_subset_left⟩

theorem Thin.mono (ht : Thin T) (h : S ⊆ T) : Thin S := by
  intro x
  obtain ⟨U, hu, hfin⟩ := ht x
  exact ⟨U, hu, hfin.subset (inter_subset_inter_left _ h)⟩

theorem Thin.union (hs : Thin S) (ht : Thin T) : Thin (S ∪ T) := by
  intro x
  obtain ⟨U, hu, hfin⟩ := hs x
  obtain ⟨V, hv, hfin'⟩ := ht x
  refine ⟨U ∩ V, inter_mem hu hv, (hfin.union hfin').subset ?_⟩
  rintro y ⟨hy | hy, hu', hv'⟩
  · exact Or.inl ⟨hy, hu'⟩
  exact Or.inr ⟨hy, hv'⟩

theorem thin_biUnion {ι : Type} {A : Set ι} (ha : A.Finite) {U : ι → Set X}
    (h : ∀ i ∈ A, Thin (U i)) : Thin (⋃ i ∈ A, U i) := by
  induction A, ha using Set.Finite.induction_on with
  | empty => simpa using (thin_empty (X := X))
  | @insert i A hi ha ih =>
    rw [biUnion_insert]
    exact (h i (mem_insert _ _)).union (ih fun j hj ↦ h j (mem_insert_of_mem _ hj))

theorem Thin.closed [T1Space X] (hs : Thin S) : IsClosed S := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hf⟩ := hs x
  refine mem_of_superset (inter_mem hu (hf.isClosed.isOpen_compl.mem_nhds
    (show x ∉ S ∩ U from fun h ↦ hx h.1))) ?_
  exact fun y hy h ↦ hy.2 ⟨h, hy.1⟩

theorem Thin.countable [SecondCountableTopology X] (hs : Thin S) : S.Countable := by
  choose U hu hfin using hs
  obtain ⟨A, ha, he⟩ := countable_cover_nhds hu
  refine (ha.biUnion fun x _ ↦ (hfin x).countable).mono ?_
  intro x hx
  have h : x ∈ ⋃ y ∈ A, U y := he.symm ▸ mem_univ x
  obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨y, hy, hx, hy'⟩

/-- A basis with discrete frontiers and arbitrarily small closures. -/
def Rim (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ W ∈ 𝓝 x, ∃ U, IsOpen U ∧ x ∈ U ∧ closure U ⊆ W ∧ Thin (frontier U)

private def piece (U : ℕ → Set X) (c : ℕ → Bool) (b : Bool) : Set X :=
  {x | ∃ n, c n = b ∧ x ∈ U n ∧ ∀ i < n, x ∈ closure (U i) → c i = b}

private theorem piece_open {U : ℕ → Set X} (h : ∀ n, IsOpen (U n)) (c : ℕ → Bool)
    (b : Bool) : IsOpen (piece U c b) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨n, hc, hx, hp⟩
  let A := {i : ℕ | i < n ∧ c i ≠ b}
  have ha : A.Finite := (finite_Iio n).subset fun _ hi ↦ hi.1
  have hn : (⋃ i ∈ A, closure (U i))ᶜ ∈ 𝓝 x := by
    refine (ha.isClosed_biUnion (fun _ _ ↦ isClosed_closure)).isOpen_compl.mem_nhds ?_
    intro hm
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hm
    exact hi.2 (hp i hi.1 hi')
  filter_upwards [(h n).mem_nhds hx, hn] with y hy hy'
  exact ⟨n, hc, hy, fun i hi hi' ↦ Classical.byContradiction fun he ↦
    hy' (mem_iUnion₂.mpr ⟨i, ⟨hi, he⟩, hi'⟩)⟩

private theorem piece_disjoint (U : ℕ → Set X) (c : ℕ → Bool) :
    Disjoint (piece U c true) (piece U c false) := by
  apply disjoint_left.mpr
  rintro x ⟨i, hi, hx, h⟩ ⟨j, hj, hx', h'⟩
  rcases lt_trichotomy i j with hlt | rfl | hlt
  · exact Bool.false_ne_true ((h' i hlt (subset_closure hx)).symm.trans hi)
  · exact Bool.false_ne_true (hj.symm.trans hi)
  exact Bool.false_ne_true (hj.symm.trans (h j hlt (subset_closure hx')))

private theorem piece_thin {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n))
    (ht : ∀ n, Thin (frontier (U n))) (hu : ∀ x, ∃ n, x ∈ U n) (c : ℕ → Bool) :
    Thin (frontier (piece U c true)) := by
  classical
  intro x
  obtain ⟨n, hn⟩ := hu x
  obtain ⟨W, hw, hf⟩ := thin_biUnion (finite_Iic n) (fun i _ ↦ ht i) x
  refine ⟨U n ∩ W, inter_mem ((ho n).mem_nhds hn) hw, hf.subset ?_⟩
  rintro y ⟨hy, hn', hw'⟩
  refine ⟨?_, hw'⟩
  by_contra he
  let k := Nat.find (hu y)
  have hk : k ≤ n := Nat.find_min' (hu y) hn'
  have hp : y ∈ piece U c (c k) := by
    refine ⟨k, rfl, Nat.find_spec (hu y), ?_⟩
    intro i hi hy'
    have hf' : y ∈ frontier (U i) := by
      rw [(ho i).frontier_eq]
      exact ⟨hy', Nat.find_min (hu y) hi⟩
    exact (he (mem_iUnion₂.mpr ⟨i, hi.le.trans hk, hf'⟩)).elim
  rw [(piece_open ho c true).frontier_eq] at hy
  cases h : c k <;> rw [h] at hp
  · exact disjoint_left.mp ((piece_disjoint U c).closure_left (piece_open ho c false)) hy.1 hp
  exact hy.2 hp

variable [SecondCountableTopology X] [Nonempty X]

theorem Rim.separate (hr : Rim X) (hs : IsClosed S) (ht : IsClosed T) (hd : Disjoint S T) :
    ∃ U, IsOpen U ∧ S ⊆ U ∧ Disjoint (closure U) T ∧ Thin (frontier U) := by
  classical
  have h (x : X) : ∃ U, IsOpen U ∧ x ∈ U ∧ Thin (frontier U) ∧
      (Disjoint (closure U) T ∨ Disjoint (closure U) S) := by
    by_cases hx : x ∈ T
    · obtain ⟨U, ho, hu, hsub, hf⟩ := hr x Sᶜ
        (hs.isOpen_compl.mem_nhds (show x ∉ S from fun h ↦ disjoint_left.mp hd h hx))
      exact ⟨U, ho, hu, hf, Or.inr (disjoint_left.mpr (fun _ h₁ h₂ ↦ hsub h₁ h₂))⟩
    obtain ⟨U, ho, hu, hsub, hf⟩ := hr x Tᶜ (ht.isOpen_compl.mem_nhds hx)
    exact ⟨U, ho, hu, hf, Or.inl (disjoint_left.mpr (fun _ h₁ h₂ ↦ hsub h₁ h₂))⟩
  choose V hv hx hfin hd' using h
  obtain ⟨A, ha, he⟩ := countable_cover_nhds fun x ↦ (hv x).mem_nhds (hx x)
  have he' (x : X) : ∃ a ∈ A, x ∈ V a := by
    have hm : x ∈ ⋃ y ∈ A, V y := he.symm ▸ mem_univ x
    obtain ⟨a, ha', hxa⟩ := mem_iUnion₂.mp hm
    exact ⟨a, ha', hxa⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨a, ha', _⟩ := he' x
  obtain ⟨f, hf⟩ := ha.exists_eq_range ⟨a, ha'⟩
  let U := V ∘ f
  have hu (y : X) : ∃ n, y ∈ U n := by
    obtain ⟨b, hb, hy⟩ := he' y
    rw [hf] at hb
    obtain ⟨n, rfl⟩ := hb
    exact ⟨n, hy⟩
  let c (n : ℕ) := decide (Disjoint (closure (U n)) T)
  have ho (n) : IsOpen (U n) := hv (f n)
  have hc (n) : c n = true ↔ Disjoint (closure (U n)) T := decide_eq_true_iff
  refine ⟨piece U c true, piece_open ho _ _, ?_, ?_,
    piece_thin ho (fun n ↦ hfin (f n)) hu c⟩
  · intro y hy
    have hgood (i) (h : y ∈ closure (U i)) : c i = true :=
      (hc i).mpr ((hd' (f i)).resolve_right fun h' ↦ disjoint_left.mp h' h hy)
    obtain ⟨n, hn⟩ := hu y
    exact ⟨n, hgood n (subset_closure hn), hn, fun i _ ↦ hgood i⟩
  refine ((piece_disjoint U c).closure_left (piece_open ho c false)).mono_right ?_
  intro y hy
  have hgood (i) (h : y ∈ closure (U i)) : c i = false :=
    Bool.eq_false_iff.mpr fun h' ↦ disjoint_left.mp ((hc i).mp h') h hy
  obtain ⟨n, hn⟩ := hu y
  exact ⟨n, hgood n (subset_closure hn), hn, fun i _ ↦ hgood i⟩

end TopologyByExample.RationalDispersion
