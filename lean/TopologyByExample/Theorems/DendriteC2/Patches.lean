/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Stars
public import TopologyByExample.Theorems.DendriteC2.Anchors

/-!
# Cubes of continua meeting finite open requirements

An open connected neighborhood of a branch point supports a three-cube
of continua meeting finitely many specified open sets. At an ordinary
point two directions suffice for a two-cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {p : X} {V : Set X} {k : ℕ} {S : Set (Set X)}

/-- A cube of continua inside one region meeting all specified tests. -/
structure Patch (V : Set X) (S : Set (Set X)) (F : Cube k → Set X) : Prop extends Family F where
  /-- Distinct parameters give distinct members. -/
  injective : Injective F
  /-- Every member stays in the chosen region. -/
  subset : ∀ p, F p ⊆ V
  /-- Every member meets each required open set. -/
  hits : ∀ p, ∀ U ∈ S, (F p ∩ U).Nonempty

variable [ClosedEnds X] [Nontrivial X]

/-- A star of prescribed valence inside a connected neighborhood, with
each of the finitely many requested open sets meeting the core. -/
theorem star_exists (ho : IsOpen V) (hv : IsConnected V)
    (hs : S.Finite) (hu : ∀ U ∈ S, IsOpen U ∧ (V ∩ U).Nonempty)
    (hp : p ∈ V) (i₀ : Fin k) (d : Fin k → X) (hd : ∀ i, d i ≠ p)
    (he : Pairwise fun i j ↦ p ∈ arcHull (d i) (d j)) :
    ∃ s : Star V k, ∀ U ∈ S, (s.core ∩ U).Nonempty := by
  let T := S ∪ range (fun i ↦ side p (d i))
  have ht : T.Finite := hs.union (finite_range _)
  have ht' : ∀ U ∈ T, IsOpen U ∧ (V ∩ U).Nonempty := by
    rintro U (h | ⟨i, rfl⟩)
    · exact hu U h
    · exact ⟨side_open _ _, mem_closure_iff.mp (side_closure (hd i)) V ho hp⟩
  obtain ⟨A, ha, hav, hl, hA⟩ := anchors ho ht ht'
  have hm (i) : (A ∩ side p (d i)).Nonempty := hA _ (.inr (mem_range_self i))
  have hne := (hm i₀).mono inter_subset_left
  choose g hg hgv hroot hsub using fun i ↦ outward ho hv.isPreconnected ha hav hl (hm i)
  let s : Star V k :=
    { core := fan p A
      compact := fan_compact p ha
      connected := fan_connected p hne
      subset := fan_subset hp hv.isPreconnected hav
      ray := g
      continuous := fun i ↦ (hg i).continuous
      injective := fun i ↦ (hg i).injective
      within := hgv
      root := hroot
      apart := fun i j hij ↦ (side_disjoint (he hij)).mono (hsub i) (hsub j) }
  exact ⟨s, fun U h ↦ (hA _ (.inl h)).mono (inter_subset_inter (into_fan p A) subset_rfl)⟩

omit [ClosedEnds X] [Nontrivial X] in
/-- Two directions at an arbitrary nonleaf. -/
theorem two_directions (h : ¬ Leaf p) :
    ∃ d : Fin 2 → X, (∀ i, d i ≠ p) ∧ Pairwise fun i j ↦ p ∈ arcHull (d i) (d j) := by
  unfold Leaf at h
  push Not at h
  obtain ⟨x, y, hp, hx, hy⟩ := h
  refine ⟨![x, y], ?_, ?_⟩
  · intro i
    fin_cases i
    · exact hx.symm
    · exact hy.symm
  · intro i j hij
    have h' : p ∈ arcHull y x := by rwa [arcHull_comm]
    fin_cases i <;> fin_cases j <;> first | exact (hij rfl).elim | exact hp | exact h'

/-- A two-cube inside any nonempty open connected set. -/
theorem two_patch (ho : IsOpen V) (hv : IsConnected V)
    (hs : S.Finite) (hu : ∀ U ∈ S, IsOpen U ∧ (V ∩ U).Nonempty) :
    ∃ F : Cube 2 → Set X, Patch V S F := by
  obtain ⟨x, hx, h, -⟩ := ordinary ho hv.nonempty
  obtain ⟨d, hd, he⟩ := two_directions h
  obtain ⟨s, h⟩ := star_exists ho hv hs hu hx 0 d hd he
  exact ⟨s.set, s.family, s.distinguishes, s.bounded,
    fun _ U hU ↦ (h U hU).mono (inter_subset_inter core_subset subset_rfl)⟩

/-- A three-cube inside an open connected neighborhood of a branch point.
The entire sweep misses at least one point of the neighborhood. -/
theorem three_patch (ho : IsOpen V) (hv : IsConnected V)
    (hs : S.Finite) (hu : ∀ U ∈ S, IsOpen U ∧ (V ∩ U).Nonempty)
    (hp : p ∈ V) (hb : p ∈ branches X) :
    ∃ F : Cube 3 → Set X, Patch V S F ∧ ∃ x ∈ V, x ∉ sweep F univ := by
  obtain ⟨d, hd, he⟩ := hb
  obtain ⟨s, h⟩ := star_exists ho hv hs hu hp 0 d hd he
  obtain ⟨F, hf, hi, hc, hm, x, hx, hn⟩ := s.shrink 0
  refine ⟨F, ⟨hf, hi, hm, fun t U hU ↦
    (h U hU).mono (inter_subset_inter (hc t) subset_rfl)⟩, x, hx, ?_⟩
  rintro ⟨t, -, ht⟩
  exact hn t ht

end TopologyByExample.DendriteC2
