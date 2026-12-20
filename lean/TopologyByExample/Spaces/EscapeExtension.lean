/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeFusion

/-!
# Answering the four kinds of requests

An escaping sequence is recorded as a closed discrete set, while a
sequence for a closure request is thickened into compact neighbourhoods.
A covering request itself only introduces an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Escaping

variable {a : I} {A : Iio a → Row}

private def half : Height := ⟨1/2, by norm_num, by norm_num⟩

private def isolated (E : Set I := ∅) (S : ℕ → Set I := fun _ ↦ ∅) : Row :=
  ⟨fun _ ↦ ∅, E, half, S⟩

private theorem iso_g (E : Set I) (S : ℕ → Set I) :
    (isolated E S).G a = insert a E := by
  simp [Row.G, Row.D, Row.N, isolated]

private theorem iso_shape (A : Iio a → Row) {E : Set I} (hE : E ⊆ Iio a)
    (hf : ∀ i : Iio a, (E ∩ (A i).D i).Finite) (S : ℕ → Set I) :
    Shape a A (isolated E S) where
  below := by
    rw [iso_g]
    exact insert_subset (mem_Iic.mpr le_rfl) (hE.trans Iio_subset_Iic_self)
  piece := fun _ ↦ Or.inl rfl
  late := by simp [isolated]
  prior := hE
  finite := hf
  separate := Or.inr fun _ ↦ rfl

private theorem empty_shape (A : Iio a → Row) (S : ℕ → Set I) :
    Shape a A (isolated ∅ S) :=
  iso_shape A (empty_subset _) (by simp) S

private theorem escape_step (hp : Prepared A) (B : Set I) :
    ∃ r, Step A (.escape B) r := by
  classical
  by_cases hb : Wide A B
  · obtain ⟨p⟩ := exists_pieces (B := fun _ ↦ B) hp (fun _ ↦ hb)
    let f (k : ℕ) := (p.t k).val
    have hf : Function.Injective f := by
      intro i j he
      rcases lt_trichotomy i j with hij | hij | hji
      · exact (p.distinct i j hij he).elim
      · exact hij
      exact (p.distinct j i hji he.symm).elim
    have hfin (i : Iio a) : (range f ∩ (A i).D i).Finite := by
      obtain ⟨n, hn⟩ := p.late i
      refine ((finite_lt_nat n).image f).subset ?_
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, show k < n from lt_of_not_ge fun h ↦ ?_, rfl⟩
      exact disjoint_left.mp (hn k h) ((A (p.t k)).mem (p.t k) (p.d k)) (Or.inl hk)
    refine ⟨isolated (range f) (fun _ ↦ ∅),
      iso_shape A (range_subset_iff.mpr fun k ↦ (p.t k).property) hfin _,
      ?_, ?_, by simp, by simp, by simp⟩
    · rw [iso_g]
      refine p.keeps.mono (insert_subset_insert ?_)
      exact range_subset_iff.mpr fun k ↦ mem_iUnion.mpr
        ⟨k, (A (p.t k)).mem (p.t k) (p.d k)⟩
    rintro _ he _
    cases he
    exact ⟨range_subset_iff.mpr p.visit, infinite_range_of_injective hf⟩
  refine ⟨isolated ∅ (fun _ ↦ ∅), empty_shape A _, ?_, ?_, by simp, by simp, by simp⟩
  · rw [iso_g]
    simpa using hp.single
  rintro _ he hw
  cases he
  exact (hb hw).elim

private theorem attach (hp : Prepared A) (h : Height) (B : ℕ → Set I) :
    ∃ r, Shape a A r ∧ Keeps A (r.G a) ∧
      ((∀ n, Wide A (B n)) → r.d = h ∧ ∀ n k, (r.N a k ∩ B n).Nonempty) := by
  classical
  by_cases hb : ∀ n, Wide A (B n)
  · obtain ⟨p⟩ := exists_pieces (B := fun k ↦ B k.unpair.1) hp (fun k ↦ hb k.unpair.1)
    let P (k : ℕ) := (A (p.t k)).N (p.t k) (p.d k)
    let r : Row := ⟨P, ∅, h, fun _ ↦ ∅⟩
    have hg : r.G a = insert a (⋃ k, P k) := by simp [r, Row.G, Row.D, Row.N]
    refine ⟨r, ⟨?_, fun k ↦ Or.inr ⟨p.t k, p.d k, rfl⟩, p.late, empty_subset _,
      by simp [r], Or.inl rfl⟩, ?_, fun _ ↦ ⟨rfl, ?_⟩⟩
    · rw [hg]
      refine insert_subset (mem_Iic.mpr le_rfl) (iUnion_subset fun k x hx ↦ ?_)
      have hx' : x ∈ (A (p.t k)).D (p.t k) :=
        (A (p.t k)).anti (p.t k) (Nat.zero_le (p.d k)) hx
      exact mem_Iic.mpr ((mem_Iic.mp (hp.below (p.t k) (Or.inl hx'))).trans
        (mem_Iio.mp (p.t k).property).le)
    · rw [hg]
      exact p.keeps
    intro n k
    let j := Nat.pair n k
    have hkj : k ≤ j := by simpa only [j, Nat.unpair_pair] using Nat.unpair_right_le j
    refine ⟨(p.t j).val, Or.inr (mem_iUnion₂.mpr ⟨j, hkj,
      (A (p.t j)).mem (p.t j) (p.d j)⟩), ?_⟩
    simpa only [j, Nat.unpair_pair] using p.visit j
  refine ⟨isolated ∅ (fun _ ↦ ∅), empty_shape A _, ?_, fun h' ↦ (hb h').elim⟩
  rw [iso_g]
  simpa using hp.single

private theorem cover_step (hp : Prepared A) (U : ℕ → Set (Set I)) :
    ∃ r, Step A (.covers U) r := by
  classical
  by_cases h : ∀ (m : ℕ) (F : Finset (Iio a)), ∃ C ∈ U m,
      (∃ P : Finset (Iio a), C ⊆ ⋃ i ∈ P, (A i).G i) ∧
      ∀ i ∈ F, Disjoint C ((A i).G i)
  · obtain ⟨f, hf⟩ := exists_surjective_nat (Finset (Iio a))
    let P (m : ℕ) := (Finset.range (m + 1)).biUnion f
    choose S hs hc hd using fun m ↦ h m (P m)
    refine ⟨isolated ∅ S, empty_shape A _, ?_, by simp, by simp, by simp, ?_⟩
    · rw [iso_g]
      simpa using hp.single
    rintro _ he _
    cases he
    refine ⟨hs, hc, ?_, ?_⟩
    · intro F n
      obtain ⟨k, hk⟩ := hf F
      refine ⟨max k n, le_max_right _ _, fun j hj ↦ hd _ j ?_⟩
      exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr (by omega), hk.symm ▸ hj⟩
    intro m
    rw [iso_g]
    simpa [isolated] using (Confined.miss (S := S) hc hp m)
  refine ⟨isolated ∅ (fun _ ↦ ∅), empty_shape A _, ?_, by simp, by simp, by simp, ?_⟩
  · rw [iso_g]
    simpa using hp.single
  rintro _ he hu
  cases he
  exact (h hu).elim

/-- Answer the current request while preserving all earlier selections. -/
theorem extend (A : Iio a → Row) (g : Guess) : ∃ r, Prepared A → Step A g r := by
  by_cases hp : Prepared A
  · suffices ∃ r, Step A g r from this.imp fun _ hr _ ↦ hr
    cases g with
    | escape B => exact escape_step hp B
    | covers U => exact cover_step hp U
    | hit B =>
      obtain ⟨r, hs, hk, he⟩ := attach hp half (fun _ ↦ B)
      refine ⟨r, hs, hk, by simp, ?_, by simp, by simp⟩
      rintro _ h hb
      cases h
      exact (he (fun _ ↦ hb)).2 0
    | height h B =>
      obtain ⟨r, hs, hk, he⟩ := attach hp h B
      refine ⟨r, hs, hk, by simp, by simp, ?_, by simp⟩
      rintro _ _ eq
      cases eq
      exact he
  exact ⟨isolated ∅ (fun _ ↦ ∅), fun h ↦ (hp h).elim⟩

end TopologyByExample.Escaping
