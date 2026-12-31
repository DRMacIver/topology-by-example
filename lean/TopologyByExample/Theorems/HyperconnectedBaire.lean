/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Constructions

/-!
# Products of hyperconnected Baire spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HyperconnectedBaire

noncomputable section

/-- In a hyperconnected Baire space any countable family of nonempty open
sets meets every nonempty open set simultaneously. -/
theorem meets {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X] [BaireSpace X]
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hn : ∀ n, (U n).Nonempty)
    {W : Set X} (hw : IsOpen W) (hne : W.Nonempty) :
    ∃ x ∈ W, ∀ n, x ∈ U n := by
  obtain ⟨x, hx, hu⟩ := dense_iff_inter_open.mp
    (BaireSpace.baire_property U ho fun n ↦ (ho n).dense (hn n)) W hw hne
  exact ⟨x, hx, mem_iInter.mp hu⟩

/-- Hyperconnected Baire spaces are productively Baire. -/
theorem prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PreirreducibleSpace X] [BaireSpace X] [BaireSpace Y] :
    BaireSpace (X × Y) := by
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr fun W hw hn ↦ ?_⟩
  let E (n : ℕ) := Prod.snd '' D n
  have he : ∀ n, IsOpen (E n) := fun n ↦ isOpenMap_snd _ (ho n)
  have he' : ∀ n, Dense (E n) := fun n ↦ dense_iff_inter_open.mpr fun U hu hne ↦ by
    obtain ⟨p, _⟩ := hn
    obtain ⟨q, hq⟩ := hne
    obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp (hd n) _ (hu.preimage continuous_snd)
      ⟨(p.1, q), hq⟩
    exact ⟨z.2, hz, z, hz', rfl⟩
  obtain ⟨y, ⟨p, hp, rfl⟩, hy⟩ := dense_iff_inter_open.mp
    (BaireSpace.baire_property E he he') _ (isOpenMap_snd _ hw) (hn.image Prod.snd)
  let f : X → X × Y := fun t ↦ (t, p.2)
  have hc : Continuous f := continuous_id.prodMk continuous_const
  have hne : ∀ n, (f ⁻¹' D n).Nonempty := fun n ↦ by
    obtain ⟨q, hq, e⟩ := mem_iInter.mp hy n
    exact ⟨q.1, show (q.1, p.2) ∈ D n by rw [← e]; exact hq⟩
  obtain ⟨t, ht, ht'⟩ := meets _ (fun n ↦ (ho n).preimage hc) hne (hw.preimage hc) ⟨p.1, hp⟩
  exact ⟨f t, ht, mem_iInter.mpr ht'⟩

/-- A product of any family of hyperconnected Baire spaces is Baire. -/
theorem pi {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]
    [∀ i, PreirreducibleSpace (X i)] [∀ i, BaireSpace (X i)] :
    BaireSpace (∀ i, X i) := by
  classical
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr fun W hw hn ↦ ?_⟩
  choose x hx using fun n ↦ dense_iff_inter_open.mp (hd n) W hw hn
  choose I U hu hs using fun n ↦ isOpen_pi_iff.mp (hw.inter (ho n)) (x n) (hx n)
  let V (i : ι) (n : ℕ) := if i ∈ I n then U n i else univ
  have hv (i : ι) (n : ℕ) : IsOpen (V i n) ∧ x n i ∈ V i n := by
    unfold V
    split
    · exact hu n i ‹_›
    · exact ⟨isOpen_univ, mem_univ _⟩
  choose y _ hy using fun i ↦ meets (V i) (fun n ↦ (hv i n).1)
    (fun n ↦ ⟨_, (hv i n).2⟩) isOpen_univ ⟨x 0 i, mem_univ _⟩
  have h (n : ℕ) : y ∈ W ∩ D n := by
    refine hs n (fun i hi ↦ ?_)
    simpa [V, show i ∈ I n from hi] using hy i n
  exact ⟨y, (h 0).1, mem_iInter.mpr fun n ↦ (h n).2⟩

theorem countablePower {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X]
    [BaireSpace X] : BaireSpace (ℕ → X) := pi

end

end TopologyByExample.HyperconnectedBaire
