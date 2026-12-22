/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseOrbit
public import TopologyByExample.Theorems.ArtinianMarkedCutBase

/-!
# Finitely many exceptional fibres and prescribed endpoint types

A finite homeomorphism group on the quotient allows one to force a
fixed point without retaining any isolated or closed point. Two
further exceptional orbits ensure nontrivial point stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [ArtinianSpace X] [Infinite X] [FiniteHomeomorphismGroup X]

/-- Keep all but finitely many fibres singleton. The exceptional set
selects the endpoint types and ensures nontrivial point stabilizers.
The fixed-point condition can be enforced independently of these
choices by retaining just one singleton in a suitable orbit. -/
theorem realize_sparse {n : ℕ} (hn : 2 ≤ n) (A B P H : Prop)
    (hbad : P → ¬CollectionwiseHausdorffSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Sparse X Y n ∧
      (A → IsolatedCuts X → HasCutPoint X → HasCutPoint Y) ∧
      (HasIsolatedPoint Y ↔ A ∨ (B ∧ ∃ x, IsClopen ({x} : Set X))) ∧
      (HasClosedPoint Y ↔ (B ∧ HasClosedPoint X) ∨ P) ∧
      (VanDouwenDSpace Y ↔ B ∧ VanDouwenDSpace X) ∧
      (CollectionwiseHausdorffSpace Y ↔ ¬B ∨ CollectionwiseHausdorffSpace X) ∧
      (∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      (H → HomeomorphismFixedPointProperty Y) ∧
      (¬H → ¬P → HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty X) := by
  classical
  obtain ⟨E, d, e, hE, hd, he, hed, hmid, hinv, hfix⟩ := orbit_marks (X := X) H
  obtain ⟨a, b, c, ha, hna, hpair⟩ := choose (hmid d hd).1
  have hb (hP : P) := (hpair (hbad hP)).1
  have hnb (hP : P) := (hpair (hbad hP)).2.2.2.2.1
  let S (x : X) := (A ∧ IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) ∨
    (B ∧ IsClosed ({x} : Set X)) ∨ (P ∧ x = b) ∨
      (¬IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X) ∧ x ∉ E)
  have h₂ : (2 : Cardinal.{u}) ≤ n := by exact_mod_cast hn
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ := with_marks S (Cardinal.one_lt_two.trans_le h₂)
  have middle (x : X) (ho : ¬IsOpen ({x} : Set X)) (hc : ¬IsClosed ({x} : Set X)) :
      m x = 1 ↔ x ∉ E := by
    have hn' : ¬(P ∧ x = b) := fun h' ↦ hc (h'.2.symm ▸ hb h'.1)
    simp [hs, S, ho, hc, hn']
  have hthick (x) (hx : x ∈ E) : m x ≠ 1 :=
    fun h' ↦ (middle _ (hmid _ hx).1 (hmid _ hx).2).mp h' hx
  have hf : {x | m x ≠ 1}.Finite := by
    apply (hE.union (finite_ends X)).subset
    intro x hx
    by_contra hh
    have hxo : ¬IsOpen ({x} : Set X) := fun ho ↦ hh (Or.inr (Or.inl ho))
    have hxc : ¬IsClosed ({x} : Set X) := fun hc ↦ hh (Or.inr (Or.inr hc))
    exact hx ((middle x hxo hxc).mpr fun h' ↦ hh (Or.inl h'))
  have hc (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B ∨ (P ∧ x = b) := by
    simp [hs, S, hx]
  have hC (hB : B) (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B :=
    iff_of_true ((hc x hx).mpr (Or.inl hB)) hB
  refine ⟨Y, t, sparse h hn hr hf (hthick _ hd),
    keep_isolated_cut h (fun x hA ho hn ↦ (hs x).mpr (Or.inl ⟨hA, ho, hn⟩)), ?_, ?_, ?_, ?_,
    two_nontrivial h (hthick _ hd) (hthick _ he) hed, ?_, ?_⟩
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨x, hx, h₁⟩
      rcases (hs _).mp h₁ with ⟨hA, -⟩ | ⟨hB, h'⟩ | ⟨hP, h'⟩ | ⟨h', -⟩
      · exact Or.inl hA
      · exact Or.inr ⟨hB, x, h', hx⟩
      · exact False.elim (hnb hP (h' ▸ hx))
      exact False.elim (h' hx)
    rintro (hA | ⟨hB, x, h'⟩)
    · exact ⟨a, ha, (hs a).mpr (Or.inl ⟨hA, ha, hna⟩)⟩
    exact ⟨x, h'.2, (hc _ h'.1).mpr (Or.inl hB)⟩
  · rw [h.endpoints.2]
    constructor
    · rintro ⟨x, hx, h₁⟩
      exact ((hc x hx).mp h₁).imp (fun hB ↦ ⟨hB, ⟨x, hx⟩⟩) And.left
    rintro (⟨hB, hX⟩ | hP)
    · obtain ⟨x, hx⟩ := hX.exists_isClosed
      exact ⟨x, hx, (hc _ hx).mpr (Or.inl hB)⟩
    exact ⟨b, hb hP, (hc _ (hb hP)).mpr (Or.inr ⟨hP, rfl⟩)⟩
  · by_cases hB : B
    · exact dSpace_all h (hC hB)
    refine iff_of_false ?_ (fun h' ↦ hB h'.1)
    apply not_dSpace h (a := a) (b := b) (c := c) (B := P)
    · exact fun x hx ↦ (hc x hx).trans (or_iff_right hB)
    intro hP
    obtain ⟨-, hcl, -, -, -, hcb⟩ := hpair (hbad hP)
    exact ⟨hcl, hcb⟩
  · by_cases hB : B
    · exact cwh_all h (hC hB)
    refine iff_of_true (h.collectionwiseHausdorff_iff.mpr ?_) (Or.inl hB)
    intro x y z _ _ hy h₁ hz h₂
    exact (((hc y hy).mp h₁).resolve_left hB).2.trans
      (((hc z hz).mp h₂).resolve_left hB).2.symm
  · intro hH
    obtain ⟨z, hz, hzo, hzc, hforce⟩ := hfix hH
    have hm := (middle z hzo hzc).mpr hz
    apply h.hfpp_iff.mpr
    intro f hsize
    obtain ⟨ho, hcl⟩ := endpoint_image f z
    refine ⟨z, hforce f ?_, hm⟩
    exact (middle _ (mt ho.mp hzo) (mt hcl.mp hzc)).mp ((hsize _).symm.trans hm)
  intro hH hP
  apply fixed_descends h hr
  intro f x
  obtain ⟨ho, hcl⟩ := endpoint_image f x
  have hm := hinv hH f x
  simp [hs, S, hP, ho, hcl, hm]

end TopologyByExample.MarkedFibres.InfiniteBase
