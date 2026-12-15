/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchCore

/-!
# Prescribing character at a single point

Start with countably many copies of a separable Lindelöf space of cardinality
continuum, with a discrete subset of that size. At a new point use tails of
the sequence of copies, restricted by finite intersections from an independent
family of open sets. Choosing just μ members of the family gives character μ
for every μ from the continuum through its power set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Cardinals

namespace PartialApex

open IndepTailApex

variable {Y : Type} [TopologicalSpace Y] {w : DiscreteWitness Y}

/-- The same underlying points as the full independent-tail construction,
with a prescribed collection of tests at the apex. -/
structure Point (w : DiscreteWitness Y) (F : Set (Set w.idx)) where
  /-- The corresponding point of the full space. -/
  val : IndepTailApex Y w

variable {F : Set (Set w.idx)}

/-- A copy of the new point. -/
def top : Point w F := ⟨apex⟩

/-- The copy of a point in a numbered slice. -/
def atLevel (n : ℕ) (y : Y) : Point w F := ⟨ofPair (n, y)⟩

/-- The allowed finite tests control the tail in all sufficiently late slices. -/
instance : TopologicalSpace (Point w F) where
  IsOpen U := IsOpen (Point.mk ⁻¹' U) ∧
    (top ∈ U → ∃ (N : ℕ) (P : Finset F),
      ∀ n ≥ N, ∀ y, (∀ s ∈ P, y ∈ openIndep w s.val) → atLevel n y ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, ∅, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    classical
    refine ⟨hU.1.inter hV.1, fun ht ↦ ?_⟩
    obtain ⟨N, P, hp⟩ := hU.2 ht.1
    obtain ⟨M, Q, hq⟩ := hV.2 ht.2
    exact ⟨max N M, P ∪ Q, fun n hn y hy ↦
      ⟨hp n ((le_max_left _ _).trans hn) y (fun s hs ↦ hy s (Finset.mem_union_left _ hs)),
       hq n ((le_max_right _ _).trans hn) y (fun s hs ↦ hy s (Finset.mem_union_right _ hs))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ht ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hu, ht⟩ := mem_sUnion.mp ht
      obtain ⟨N, P, hp⟩ := (hS U hu).2 ht
      exact ⟨N, P, fun n hn y hy ↦ mem_sUnion.mpr ⟨U, hu, hp n hn y hy⟩⟩

theorem open_iff {U : Set (Point w F)} :
    IsOpen U ↔ IsOpen (Point.mk ⁻¹' U) ∧
      (top ∈ U → ∃ (N : ℕ) (P : Finset F),
        ∀ n ≥ N, ∀ y, (∀ s ∈ P, y ∈ openIndep w s.val) → atLevel n y ∈ U) := Iff.rfl

theorem continuous_mk : Continuous (Point.mk (w := w) (F := F)) :=
  continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).1

theorem bijective_mk : Bijective (Point.mk (w := w) (F := F)) :=
  ⟨fun _ _ h ↦ congrArg Point.val h, fun x ↦ ⟨x.val, rfl⟩⟩

theorem open_slice (n : ℕ) {V : Set Y} (hv : IsOpen V) :
    IsOpen (atLevel (w := w) (F := F) n '' V) := by
  rw [open_iff]
  refine ⟨?_, ?_⟩
  · have he : atLevel (w := w) (F := F) n '' V =
        Point.mk '' ((fun y ↦ ofPair (n, y)) '' V) := by
      rw [image_image]
      rfl
    rw [he, preimage_image_eq _ bijective_mk.injective]
    exact isOpen_slice n hv
  · rintro ⟨y, -, h⟩
    exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)

/-- A basic neighbourhood at the new point. -/
def tail (N : ℕ) (P : Finset F) : Set (Point w F) :=
  insert top {x | ∃ n ≥ N, ∃ y, (∀ s ∈ P, y ∈ openIndep w s.val) ∧ x = atLevel n y}

theorem open_tail (N : ℕ) (P : Finset F) : IsOpen (tail (w := w) N P) := by
  classical
  rw [open_iff]
  refine ⟨IndepTailApex.isOpen_iff.mpr ⟨?_, ?_⟩, fun _ ↦
    ⟨N, P, fun n hn y hy ↦ Or.inr ⟨n, hn, y, hy, rfl⟩⟩⟩
  · intro m
    have he : {y : Y | ofPair (m, y) ∈ Point.mk ⁻¹' tail (w := w) N P} =
        if N ≤ m then ⋂ s ∈ P, openIndep w s.val else ∅ := by
      ext y
      constructor
      · rintro (h | ⟨n, hn, z, hz, h⟩)
        · exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)
        · have hpair : (m, y) = (n, z) := ofPair_injective (congrArg Point.val h)
          obtain ⟨rfl, rfl⟩ := Prod.mk.inj hpair
          rw [ite_eq_left hn]
          exact mem_iInter₂.mpr hz
      · split
        · exact fun hy ↦ Or.inr ⟨m, by assumption, y, mem_iInter₂.mp hy, rfl⟩
        · simp
    rw [he]
    split
    · exact isOpen_biInter_finset fun s _ ↦ isOpen_openIndep w s.val
    · exact isOpen_empty
  · intro _
    refine ⟨N, P.image Subtype.val, fun n hn y hy ↦
      Or.inr ⟨n, hn, y, fun s hs ↦ ?_, rfl⟩⟩
    exact mem_iInter₂.mp hy s.val (Finset.mem_image_of_mem _ hs)

private theorem separate (n : ℕ) :
    Disjoint (tail (w := w) (F := F) (n + 1) ∅) (atLevel n '' univ) := by
  rw [Set.disjoint_left]
  rintro _ (rfl | ⟨m, hm, y, -, rfl⟩) ⟨z, -, h⟩
  · exact absurd (congrArg Point.val h.symm) (apex_ne_ofPair _)
  · have hnm : n = m := congrArg Prod.fst (ofPair_injective (congrArg Point.val h))
    omega

instance [T2Space Y] : T2Space (Point w F) where
  t2 := by
    rintro ⟨⟨_ | ⟨n, y⟩⟩⟩ ⟨⟨_ | ⟨m, z⟩⟩⟩ hne
    · exact absurd rfl hne
    · exact ⟨_, _, open_tail (m + 1) ∅, open_slice m isOpen_univ,
        mem_insert _ _, ⟨z, trivial, rfl⟩, separate m⟩
    · exact ⟨_, _, open_slice n isOpen_univ, open_tail (n + 1) ∅,
        ⟨y, trivial, rfl⟩, mem_insert _ _, (separate n).symm⟩
    · have hpair : (n, y) ≠ (m, z) := fun he ↦
        hne (congrArg (fun p ↦ Point.mk (ofPair p)) he)
      obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation
        (show (ofPair (w := w) (n, y)) ≠ ofPair (m, z) from fun he ↦ hpair (ofPair_injective he))
      rw [IndepTailApex.isOpen_iff] at hu hv
      refine ⟨_, _, open_slice n (hu.1 n), open_slice m (hv.1 m),
        ⟨y, hy, rfl⟩, ⟨z, hz, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
      have he' : ofPair (w := w) (m, b) = ofPair (n, a) := congrArg Point.val he
      exact Set.disjoint_left.mp hd ha (he' ▸ hb)

instance : Infinite (Point w F) :=
  Infinite.of_injective _ bijective_mk.injective

/-- Basic sets in the slices and finite tests at the apex bound the character. -/
theorem character_le {μ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ)
    (hy : character Y ≤ μ) (hF : #F ≤ μ) : character (Point w F) ≤ μ := by
  rw [character_le_iff hμ]
  rintro ⟨⟨_ | ⟨n, y⟩⟩⟩
  · let f : ℕ × Finset F → Set (Point w F) := fun p ↦ tail p.1 p.2
    refine ⟨range f, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨⟨m, P⟩, rfl⟩
      exact ⟨open_tail m P, mem_insert _ _⟩
    · intro U hu ht
      obtain ⟨N, P, hp⟩ := (open_iff.mp hu).2 ht
      refine ⟨_, ⟨(N, P), rfl⟩, ?_⟩
      rintro _ (rfl | ⟨m, hm, z, hz, rfl⟩)
      · exact ht
      · exact hp m hm z hz
    · rw [mk_prod, lift_id, lift_id, mk_nat]
      have hfin := (mk_finset_le_max_aleph0 F).trans (max_le hμ hF)
      exact (mul_le_mul' hμ hfin).trans (mul_eq_self hμ).le
  · obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hμ).mp hy y
    let f : Set Y → Set (Point w F) := fun U ↦ atLevel n '' U
    refine ⟨f '' B, ?_, ?_, mk_image_le.trans hc⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨open_slice n (ho _ hv).1, y, (ho _ hv).2, rfl⟩
    · intro U hu hx
      obtain ⟨V, hv, hs⟩ := hb _ ((IndepTailApex.isOpen_iff.mp (open_iff.mp hu).1).1 n) hx
      refine ⟨f V, ⟨V, hv, rfl⟩, ?_⟩
      rintro _ ⟨z, hz, rfl⟩
      exact hs hz

/-- Independence forces a local base at the apex to mention every test. -/
theorem le_character : #F ≤ character (Point w F) := by
  classical
  have := w.infinite
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter (top (w := w) (F := F))
  choose N P hP using fun b : B ↦ (open_iff.mp (ho b.val b.property).1).2 (ho b.val b.property).2
  have hcov : (univ : Set F) ⊆ ⋃ b : B, (P b : Set F) := by
    intro s _
    obtain ⟨b, hB, hsub⟩ := hb _ (open_tail 0 {s}) (mem_insert _ _)
    let u : B := ⟨b, hB⟩
    refine mem_iUnion.mpr ⟨u, ?_⟩
    by_contra hs
    have hdis : Disjoint ((P u).image Subtype.val) {s.val} := by
      rw [Finset.disjoint_singleton_right]
      intro h
      obtain ⟨t, ht, he⟩ := Finset.mem_image.mp h
      have ht' : t = s := Subtype.ext he
      exact hs (ht' ▸ ht)
    obtain ⟨p, hp, hn⟩ := (indepSet_bool_comb_infinite _ _ hdis).nonempty
    have hm (t : F) (ht : t ∈ P u) : w.pt (indepEquiv w p) ∈ openIndep w t.val :=
      (pt_mem_openIndep_iff w p t.val).mpr (mem_iInter₂.mp hp _ (Finset.mem_image_of_mem _ ht))
    rcases hsub (hP u (N u) le_rfl _ hm) with he | ⟨n, -, y, hy, he⟩
    · exact absurd (congrArg Point.val he.symm) (apex_ne_ofPair _)
    · have he' : w.pt (indepEquiv w p) = y :=
        congrArg Prod.snd (ofPair_injective (congrArg Point.val he))
      have ht := hy s (Finset.mem_singleton_self _)
      exact mem_iInter₂.mp hn s.val (Finset.mem_singleton_self _)
        ((pt_mem_openIndep_iff w p s.val).mp (he'.symm ▸ ht))
  calc
    #F = #(univ : Set F) := mk_univ.symm
    _ ≤ #(⋃ b : B, (P b : Set F)) := mk_le_mk_of_subset hcov
    _ ≤ Cardinal.sum (fun b : B ↦ #(P b : Set F)) := mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : B ↦ ℵ₀) :=
      Cardinal.sum_le_sum _ _ fun b ↦ (lt_aleph0_of_finite _).le
    _ = #B * ℵ₀ := by rw [Cardinal.sum_const, lift_id, lift_id]
    _ ≤ character (Point w F) * ℵ₀ :=
      mul_le_mul' (hc.symm ▸ localCharacter_le_character top) le_rfl
    _ = character (Point w F) := by
      rw [mul_eq_max (aleph0_le_character _) le_rfl, max_eq_left (aleph0_le_character _)]

end PartialApex

/-- A separable Lindelöf space of size continuum with weight and character
equal to any prescribed cardinal between the continuum and its power set. -/
theorem exists_partialApex {μ : Cardinal.{0}} (hμ : 𝔠 ≤ μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, ℵ₀, μ, 𝔠] := by
  let Y := DenseOnePoint (ℵ₀ : Cardinal.{0})
  let w := DenseOnePoint.discreteWitness (κ := (ℵ₀ : Cardinal.{0})) le_rfl
  have : Infinite Y := w.infinite
  have hY : card Y = 𝔠 := (DenseOnePoint.card_eq le_rfl).trans Cardinal.two_power_aleph0
  have hmk : μ ≤ #(Set w.idx) := by
    rw [mk_set, w.mk_idx_eq, ← card_eq_mk, hY]
    exact hs
  obtain ⟨F, hF⟩ := le_mk_iff_exists_set.mp hmk
  let X := PartialApex.Point w F
  have hχ : character Y ≤ 𝔠 := by
    refine (character_le_weight _).trans ((weight_subtype_le _).trans ?_)
    rw [CantorCube.weight_eq (aleph0_le_continuum.trans Cardinal.two_power_aleph0.ge),
      Cardinal.two_power_aleph0]
  have hx : character X = μ := le_antisymm
    (PartialApex.character_le (aleph0_le_continuum.trans hμ) (hχ.trans hμ) hF.le)
    (hF.ge.trans PartialApex.le_character)
  have hsurj : Surjective (PartialApex.Point.mk (w := w) (F := F)) :=
    PartialApex.bijective_mk.surjective
  have hv := classicSixVec_indepTailApex_denseOnePoint_aleph0
  have hd : density X = ℵ₀ :=
    le_antisymm ((density_le_of_continuous_surjective PartialApex.continuous_mk hsurj).trans
      (congrFun hv 1).le) (aleph0_le_density _)
  have hc : cellularity X = ℵ₀ :=
    le_antisymm ((cellularity_le_density X).trans hd.le) (aleph0_le_cellularity _)
  have hL : lindelofDegree X = ℵ₀ :=
    le_antisymm ((lindelofDegree_le_of_continuous_surjective PartialApex.continuous_mk hsurj).trans
      (congrFun hv 3).le) (aleph0_le_lindelofDegree _)
  have hcard : card X = 𝔠 := by
    have he : #(IndepTailApex Y w) = #X :=
      Cardinal.mk_congr (Equiv.ofBijective _ PartialApex.bijective_mk)
    rw [card_eq_mk, ← he, ← card_eq_mk]
    exact congrFun hv 5
  have hw : weight X = μ := by
    refine le_antisymm ((weight_le_max_card_character X).trans ?_)
      (hx.ge.trans (character_le_weight X))
    rw [hcard, hx, max_eq_right hμ]
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hx, hcard]

end TopologyByExample.Cardinals
