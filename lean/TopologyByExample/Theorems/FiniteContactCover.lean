/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Data.Finset.Card

/-!
# Induction on finite covers with finite pairwise intersections

In a connected space covered by finitely many closed path-connected sets,
one can repeatedly replace two intersecting sets by their union. Finiteness
of pairwise intersections is preserved by the replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [ConnectedSpace X]

private theorem exists_neighbor (s : Finset (Set X)) (hc : ∀ A ∈ s, IsClosed A)
    (hu : ∀ x : X, ∃ A ∈ s, x ∈ A) {A : Set X} (ha : A ∈ s)
    (hp : A.Nonempty) (hne : A ≠ univ) : ∃ B ∈ s, B ≠ A ∧ (A ∩ B).Nonempty := by
  classical
  let C := ⋃ B ∈ s.erase A, B
  have hC : IsClosed C :=
    isClosed_biUnion_finset fun B hb ↦ hc B (Finset.mem_erase.mp hb).2
  have cov : (univ : Set X) ⊆ A ∪ C := by
    intro z _
    obtain ⟨B, hb, hz⟩ := hu z
    by_cases h : B = A
    · exact Or.inl (h ▸ hz)
    exact Or.inr (mem_iUnion₂.mpr ⟨B, Finset.mem_erase.mpr ⟨h, hb⟩, hz⟩)
  have hneC : C.Nonempty := by
    by_contra hn
    exact hne (eq_univ_of_forall (fun z ↦ (cov (mem_univ z)).resolve_right
      (fun hz ↦ hn ⟨z, hz⟩)))
  obtain ⟨z, _, hz, hz'⟩ := isPreconnected_closed_iff.mp isPreconnected_univ
    A C (hc A ha) hC cov (by rwa [univ_inter]) (by rwa [univ_inter])
  obtain ⟨B, hb, hzB⟩ := mem_iUnion₂.mp hz'
  exact ⟨B, (Finset.mem_erase.mp hb).2, (Finset.mem_erase.mp hb).1, z, hz, hzB⟩

private theorem merge_cover (P : Set X → Prop)
    (join : ∀ A B : Set X, IsClosed A → IsClosed B → IsPathConnected A →
      IsPathConnected B → (A ∩ B).Nonempty → (A ∩ B).Finite → P A → P B → P (A ∪ B))
    (s : Finset (Set X)) (hu : ∀ x : X, ∃ A ∈ s, x ∈ A)
    (hs : ∀ A ∈ s, IsClosed A ∧ IsPathConnected A ∧ P A)
    (hd : ∀ A ∈ s, ∀ B ∈ s, A ≠ B → (A ∩ B).Finite) : P univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨A, ha, hx⟩ := hu x
  obtain ⟨ca, pa, qa⟩ := hs A ha
  by_cases he : A = univ
  · exact he ▸ qa
  obtain ⟨B, hb, hne, hm⟩ := exists_neighbor s (fun C hc ↦ (hs C hc).1) hu ha ⟨x, hx⟩ he
  obtain ⟨cb, pb, qb⟩ := hs B hb
  let t := (s.erase A).erase B
  have mem (C : Set X) : C ∈ t ↔ C ≠ B ∧ C ≠ A ∧ C ∈ s := by
    simp only [t, Finset.mem_erase]
  have hfin (C : Set X) (hc : C ∈ t) : (C ∩ (A ∪ B)).Finite := by
    obtain ⟨h₁, h₂, h₃⟩ := (mem C).mp hc
    rw [inter_union_distrib_left]
    exact (hd C h₃ A ha h₂).union (hd C h₃ B hb h₁)
  refine merge_cover P join (insert (A ∪ B) t) ?_ ?_ ?_
  · intro z
    obtain ⟨C, hc, hz⟩ := hu z
    by_cases h : C = A
    · exact ⟨_, Finset.mem_insert_self _ _, Or.inl (h ▸ hz)⟩
    by_cases h' : C = B
    · exact ⟨_, Finset.mem_insert_self _ _, Or.inr (h' ▸ hz)⟩
    exact ⟨C, Finset.mem_insert_of_mem ((mem C).mpr ⟨h', h, hc⟩), hz⟩
  · intro C hc
    rcases Finset.mem_insert.mp hc with rfl | hc
    · exact ⟨ca.union cb, pa.union pb hm, join _ _ ca cb pa pb hm (hd A ha B hb hne.symm) qa qb⟩
    exact hs _ ((mem _).mp hc).2.2
  · intro C hc D hd' hn
    rcases Finset.mem_insert.mp hc with rfl | hc <;>
      rcases Finset.mem_insert.mp hd' with rfl | hd'
    · exact (hn rfl).elim
    · rw [inter_comm]
      exact hfin _ hd'
    · exact hfin _ hc
    exact hd _ ((mem _).mp hc).2.2 _ ((mem _).mp hd').2.2 hn
termination_by s.card
decreasing_by
  have hb' : B ∈ s.erase A := Finset.mem_erase.mpr ⟨hne, hb⟩
  have h₀ : 0 < (s.erase A).card := Finset.card_pos.mpr ⟨B, hb'⟩
  have h₁ := Finset.card_insert_le (A ∪ B) t
  have h₂ : t.card = (s.erase A).card - 1 := Finset.card_erase_of_mem hb'
  have h₃ := Finset.card_erase_of_mem ha
  exact Nat.lt_of_le_of_lt h₁ (by omega)

/-- Induction over a finite closed cover by path-connected sets meeting
pairwise in finite sets. The induction step may assume that the two sets
intersect. -/
theorem finite_cover_induction {ι : Type*} [Finite ι] (A : ι → Set X)
    (hc : ∀ i, IsClosed (A i)) (hp : ∀ i, IsPathConnected (A i)) (hu : ⋃ i, A i = univ)
    (hd : Pairwise fun i j ↦ (A i ∩ A j).Finite) (P : Set X → Prop)
    (base : ∀ i, P (A i))
    (join : ∀ S T : Set X, IsClosed S → IsClosed T → IsPathConnected S →
      IsPathConnected T → (S ∩ T).Nonempty → (S ∩ T).Finite → P S → P T → P (S ∪ T)) :
    P univ := by
  classical
  let := Fintype.ofFinite ι
  refine merge_cover P join (Finset.univ.image A) ?_ ?_ ?_
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, A i by rw [hu]; trivial)
    exact ⟨A i, Finset.mem_image_of_mem A (Finset.mem_univ i), hi⟩
  · intro S hs
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    exact ⟨hc i, hp i, base i⟩
  · intro S hs T ht h
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp ht
    exact hd (fun he ↦ h (congrArg A he))

end TopologyByExample
