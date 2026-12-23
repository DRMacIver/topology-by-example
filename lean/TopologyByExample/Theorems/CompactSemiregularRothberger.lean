/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Baire.Lemmas

/-!
# Compact semiregular Rothberger spaces

In a compact semiregular T₁ Rothberger space the isolated points are dense, so the space is Baire.
Otherwise some nonempty open set has no isolated point. Every point then has a neighbourhood that
is not dense in a given smaller open set, and compactness makes it possible to handle finitely many
such open sets with one finite cover. This gives a sequence of finite covers such that for every
choice of one member from each there is a decreasing sequence of nonempty open sets, the
`n + 1`st of which is disjoint from the `n`th choice.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactSemiregularRothberger

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty open set without isolated points contains a nonempty open set missing some
neighbourhood of a given point. -/
private theorem miss [T1Space X] [SemiregularSpace X] {G V : Set X}
    (hG : ∀ x ∈ G, ¬ IsOpen {x}) (hV : IsOpen V) (hne : V.Nonempty) (hs : V ⊆ G) (x : X) :
    ∃ O W, IsOpen O ∧ x ∈ O ∧ IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧ Disjoint O W := by
  obtain ⟨y, hy, hyx⟩ : ∃ y ∈ V, y ≠ x := by
    by_contra! h
    obtain ⟨z, hz⟩ := hne
    have hx : x ∈ V := h z hz ▸ hz
    exact hG x (hs hx) (subset_antisymm h (singleton_subset_iff.mpr hx) ▸ hV)
  obtain ⟨O, hO, hxO, hOy⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp
    (isOpen_compl_singleton.mem_nhds hyx.symm)
  have hO' : interior (closure O) = O := hO
  have ho : IsOpen O := hO' ▸ isOpen_interior
  refine ⟨O, V \ closure O, ho, hxO, hV.sdiff isClosed_closure, ?_, sdiff_subset,
    disjoint_left.mpr fun z hz h ↦ h.2 (subset_closure hz)⟩
  by_contra he
  have hsub : V ⊆ closure O := sdiff_eq_empty.mp (not_nonempty_iff_eq_empty.mp he)
  exact hOy (hO'.subset (interior_maximal hsub hV hy)) rfl

/-- One finite cover handles finitely many open sets at once. -/
private theorem step [CompactSpace X] [T1Space X] [SemiregularSpace X] [Nonempty X] {G : Set X}
    (hG : ∀ x ∈ G, ¬ IsOpen {x}) {F : Set (Set X)} (hF : F.Finite)
    (h : ∀ V ∈ F, IsOpen V ∧ V.Nonempty ∧ V ⊆ G) :
    ∃ (U F' : Set (Set X)), Legal .point U ∧ F'.Finite ∧
      (∀ V ∈ F', IsOpen V ∧ V.Nonempty ∧ V ⊆ G) ∧
      ∀ V ∈ F, ∀ O ∈ U, ∃ W ∈ F', W ⊆ V ∧ Disjoint O W := by
  classical
  have := hF.to_subtype
  choose O W hO hx hW hne hs hd using fun (V : F) (x : X) ↦
    miss hG (h V V.property).1 (h V V.property).2.1 (h V V.property).2.2 x
  let A (x : X) := ⋂ V : F, O V x
  have hA (x : X) : IsOpen (A x) := isOpen_iInter_of_finite fun V ↦ hO V x
  have hxA (x : X) : x ∈ A x := mem_iInter.mpr fun V ↦ hx V x
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover A hA
    fun x _ ↦ mem_iUnion.mpr ⟨x, hxA x⟩
  have hcov (x : X) : ∃ y ∈ t, x ∈ A y := by simpa using ht (mem_univ x)
  have hl : Legal .point (A '' t) := by
    refine And.intro ?_ (And.intro ?_ (And.intro (fun h ↦ (h rfl).elim) ?_))
    · obtain ⟨y, hy, -⟩ := hcov (Classical.arbitrary X)
      exact ⟨_, mem_image_of_mem _ hy⟩
    · rintro _ ⟨x, -, rfl⟩
      exact hA x
    · rintro _ ⟨x, rfl⟩
      obtain ⟨y, hy, h⟩ := hcov x
      exact ⟨_, mem_image_of_mem _ hy, singleton_subset_iff.mpr h⟩
  refine ⟨A '' t, range fun p : F × t ↦ W p.1 p.2, hl, finite_range _, ?_, ?_⟩
  · rintro _ ⟨⟨V, x⟩, rfl⟩
    exact ⟨hW V x, hne V x, (hs V x).trans (h V V.property).2.2⟩
  · rintro V hV _ ⟨x, hxt, rfl⟩
    exact ⟨_, ⟨(⟨V, hV⟩, ⟨x, hxt⟩), rfl⟩, hs _ _,
      (hd ⟨V, hV⟩ x).mono_left (iInter_subset _ (⟨V, hV⟩ : F))⟩

/-- Every nonempty open set in a compact semiregular T₁ Rothberger space has an isolated point. -/
theorem exists_isolated [CompactSpace X] [T1Space X] [SemiregularSpace X]
    (hw : Wins .point .one .sequence X) {G : Set X} (ho : IsOpen G) (hne : G.Nonempty) :
    ∃ x ∈ G, IsOpen {x} := by
  classical
  by_contra! hG
  have : Nonempty X := ⟨hne.some⟩
  let S := {F : Set (Set X) // F.Finite ∧ ∀ V ∈ F, IsOpen V ∧ V.Nonempty ∧ V ⊆ G}
  choose U N hU hf hN hmem using fun F : S ↦ step hG F.property.1 F.property.2
  let s : ℕ → S := Nat.rec ⟨{G}, finite_singleton _, by simp [ho, hne]⟩
    fun _ F ↦ ⟨N F, hf F, hN F⟩
  obtain ⟨A, -, hA⟩ := hw.out
  obtain ⟨hsel, hcov⟩ := hA (fun n ↦ U (s n)) fun n ↦ hU _
  have hone (n : ℕ) : ∃ O, A (fun n ↦ U (s n)) n = {O} := (hsel n).2
  choose O hOA using hone
  have hO (n : ℕ) : O n ∈ U (s n) := (hsel n).1 (hOA n ▸ mem_singleton _)
  choose W hWN hWs hWd using fun (n : ℕ) (V : (s n).val) ↦
    hmem (s n) V V.property (O n) (hO n)
  let V : (n : ℕ) → (s n).val := fun n ↦ Nat.rec (motive := fun n ↦ (s n).val)
    ⟨G, mem_singleton G⟩ (fun n V ↦ ⟨W n V, hWN n V⟩) n
  have hV (n : ℕ) : (V (n + 1)).val = W n (V n) := rfl
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ closure (V n).val) (fun n ↦ closure_mono (hWs n (V n)))
    (fun n ↦ ((s n).property.2 _ (V n).property).2.1.closure) isClosed_closure.isCompact
    fun _ ↦ isClosed_closure
  obtain ⟨o, hom, hxo⟩ := hcov {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hom
  rw [hOA n] at hn
  have hd : Disjoint (O n) (closure (V (n + 1)).val) :=
    (hWd n (V n)).closure_right ((hU _).2.1 _ (hO n))
  exact disjoint_left.mp hd (hn ▸ singleton_subset_iff.mp hxo) (mem_iInter.mp hx (n + 1))

/-- A compact semiregular T₁ Rothberger space is Baire. -/
theorem baireSpace [CompactSpace X] [T1Space X] [SemiregularSpace X]
    (hw : Wins .point .one .sequence X) : BaireSpace X := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun G hG hne ↦ ?_⟩
  obtain ⟨x, hx, hi⟩ := exists_isolated hw hG hne
  refine ⟨x, hx, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨_, rfl, h⟩ := (hd n).inter_open_nonempty _ hi (singleton_nonempty x)
  exact h

end TopologyByExample.CompactSemiregularRothberger
