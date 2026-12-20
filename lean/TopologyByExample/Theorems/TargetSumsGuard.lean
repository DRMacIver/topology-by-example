/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TargetSumsTree
public import TopologyByExample.Theorems.TargetSumsUpper
import all TopologyByExample.Theorems.TargetSums
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.TargetFamilies

/-!
# Markov factors with the original observation relation

A finite subset of an upper space has a common specialization if the underlying target
family is directed by inclusion. In any space with this property, successful replies to
proper offers hit every point arbitrarily late. This permits products with a Markov factor
without reindexing the innings of the given strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {k : Kind} {r : Size} {H : ℕ → ℕ → Prop}

/-- Every finite subset, including the empty set, has a common specialization. -/
def CommonSpecializations (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, S.Finite → ∃ x, ∀ U, IsOpen U → x ∈ U → S ⊆ U

/-- Finite and compact targets are closed under finite unions. -/
theorem Targets.common (hk : k ≠ .point) :
    CommonSpecializations (Targets.Space k X) := by
  intro S hs
  have h : k.target (⋃ K ∈ S, K.val) := by
    induction S, hs using Set.Finite.induction_on with
    | empty => rw [biUnion_empty]; exact Targets.empty hk
    | @insert K S _ _ ih =>
      rw [biUnion_insert]
      exact Targets.union hk K.mem ih
  refine ⟨⟨_, h⟩, fun U hU hm ↦ ?_⟩
  obtain ⟨V, -, hv, hb⟩ := hU _ hm
  exact fun K hK ↦ hb (fun _ hx ↦ hv (mem_iUnion₂.mpr ⟨K, hK, hx⟩))

namespace Rule

private theorem late (hx : CommonSpecializations X) (V : ℕ → Offer X)
    (hp : ∀ n, univ ∉ (V n).val) (A : ℕ → Set (Set X))
    (hs : ∀ n, A n ⊆ (V n).val ∧ r.allows (A n))
    (ha : ∀ x, ∃ n, x ∈ ⋃₀ A n) (x : X) (n : ℕ) :
    ∃ i ≥ n, x ∈ ⋃₀ A i := by
  classical
  let S := ⋃ i < n, A i
  have hS : S.Finite := (finite_lt_nat n).biUnion fun i _ ↦ Size.finite (hs i).2
  have miss (u) (hu : u ∈ S) : ∃ z, z ∉ u := by
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hu
    exact nonempty_compl.mpr fun he ↦ hp i (he ▸ (hs i).1 hi)
  have : Nonempty X := ⟨x⟩
  choose! z hz using miss
  obtain ⟨p, h⟩ := hx (insert x (z '' S)) ((hS.image z).insert _)
  obtain ⟨i, hi⟩ := ha p
  obtain ⟨u, hu, hp'⟩ := mem_sUnion.mp hi
  have hsub := h u ((V i).property.2.1 _ ((hs i).1 hu)) hp'
  refine ⟨i, le_of_not_gt fun hlt ↦ ?_, mem_sUnion.mpr ⟨u, hu, hsub (mem_insert _ _)⟩⟩
  have hm : u ∈ S := mem_iUnion₂.mpr ⟨i, hlt, hu⟩
  exact hz u hm (hsub (mem_insert_of_mem _ (mem_image_of_mem _ hm)))

/-- A rule that covers each point arbitrarily late. -/
def Frequent (r : Size) (H : ℕ → ℕ → Prop) (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : (ℕ → Offer X) → ℕ → Set (Set X),
      (∀ U V n, (∀ i, H n i → U i = V i) → F U n = F V n) ∧
      (∀ U n, F U n ⊆ (U n).val ∧ r.allows (F U n)) ∧
      ∀ U x n, ∃ i ≥ n, x ∈ ⋃₀ (F U i)

/-- With common specializations one can require each point to be hit arbitrarily
late while keeping all information restrictions unchanged. -/
theorem frequent (h : Rule .point (.bounded r) H X) (hc : ∀ n, H n n)
    (hx : CommonSpecializations X) : Frequent r H X := by
  classical
  by_cases hp : ∃ V : Offer X, univ ∉ V.val
  · obtain ⟨D, hd⟩ := hp
    obtain ⟨F, hg, hf, ht⟩ := typed.mp h
    let A (U : Offer X) := if univ ∈ U.val then D else U
    have proper (U) : univ ∉ (A U).val := by
      unfold A
      split
      · exact hd
      assumption
    refine ⟨fun U n ↦ if univ ∈ (U n).val then {univ} else F (A ∘ U) n,
      fun U V n he ↦ ?_, fun U n ↦ ?_, fun U x n ↦ ?_⟩
    · dsimp only
      rw [he n (hc n), hg (A ∘ U) (A ∘ V) n fun i hi ↦ congrArg A (he i hi)]
    · dsimp only
      split
      · exact ⟨singleton_subset_iff.mpr (by assumption), (Quota.bounded r).singleton _⟩
      next hn =>
        exact ⟨(hf _ _).1.trans (subset_of_eq (congrArg Subtype.val
          (show A (U n) = U n from ite_eq_right hn))), (hf _ _).2⟩
    obtain ⟨i, hi, hxi⟩ := late hx (A ∘ U) (fun _ ↦ proper _) _ (hf _) (ht _) x n
    refine ⟨i, hi, ?_⟩
    dsimp only
    split
    · exact mem_sUnion.mpr ⟨univ, mem_singleton _, mem_univ _⟩
    exact hxi
  push Not at hp
  exact ⟨fun _ _ ↦ {univ}, fun _ _ _ _ ↦ rfl,
    fun U n ↦ ⟨singleton_subset_iff.mpr (hp (U n)), (Quota.bounded r).singleton _⟩,
    fun _ x n ↦ ⟨n, le_rfl, mem_sUnion.mpr ⟨univ, mem_singleton _, mem_univ _⟩⟩⟩

/-- A region which can be covered in one response to every offer. -/
def Region (r : Size) (E : Set X) : Prop :=
  ∀ W : Offer X, ∃ D ⊆ W.val, r.allows D ∧ E ⊆ ⋃₀ D

/-- Regions cover the space countably exactly when there is a Markov strategy. -/
theorem regions :
    Wins .point r .current X ↔
      ∃ E : ℕ → Set X, (∀ x, ∃ n, x ∈ E n) ∧ ∀ n, Region r (E n) := by
  classical
  rw [← wins, typed]
  constructor
  · rintro ⟨F, hg, hf, ht⟩
    let E (n : ℕ) := {x | ∀ U : Offer X, x ∈ ⋃₀ F (fun _ ↦ U) n}
    refine ⟨E, fun x ↦ ?_, fun n W ↦
      ⟨_, (hf (fun _ ↦ W) n).1, (hf _ _).2, fun _ h ↦ h W⟩⟩
    by_contra h
    simp only [E, mem_ofPred_eq] at h
    push Not at h
    choose U hu using h
    obtain ⟨n, hn⟩ := ht U x
    rw [hg U (fun _ ↦ U n) n (fun i hi ↦ congrArg U hi)] at hn
    exact hu n hn
  rintro ⟨E, he, hE⟩
  choose D hD hf hs using fun n ↦ hE n
  refine ⟨fun U n ↦ D n (U n), fun U V n h ↦ congrArg (D n) (h n rfl),
    fun _ _ ↦ ⟨hD _ _, hf _ _⟩, fun U x ↦ ?_⟩
  obtain ⟨n, hn⟩ := he x
  exact ⟨n, hs n _ hn⟩

private theorem dominates {E : Set X} (h : Region .one E) [Nonempty X] :
    ∃ x : X, ∀ U, IsOpen U → x ∈ U → E ⊆ U := by
  by_contra! hn
  let V := {U : Set X | IsOpen U ∧ ¬ E ⊆ U}
  have hv : Legal .point V := by
    refine ⟨?_, fun _ hu ↦ hu.1, fun h ↦ (h rfl).elim, ?_⟩
    · obtain ⟨u, hu, -, hs⟩ := hn (Classical.arbitrary _)
      exact ⟨u, hu, hs⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu, hx, hs⟩ := hn x
    exact ⟨u, ⟨hu, hs⟩, singleton_subset_iff.mpr hx⟩
  obtain ⟨_, hs, ⟨u, rfl⟩, he⟩ := h ⟨V, hv⟩
  exact (hs (mem_singleton u)).2 (by simpa only [sUnion_singleton] using he)

/-- In the presence of common specializations, the regions may be taken increasing
even for a single-choice Markov rule. -/
theorem increasing (h : Wins .point r .current Y) (hy : r = .one → CommonSpecializations Y) :
    ∃ E : ℕ → Set Y, (∀ y, ∃ n, ∀ i ≥ n, y ∈ E i) ∧ ∀ n, Region r (E n) := by
  classical
  obtain ⟨E, he, hE⟩ := regions.mp h
  refine ⟨fun n ↦ ⋃ i ≤ n, E i, fun y ↦ ?_, fun n W ↦ ?_⟩
  · obtain ⟨n, hn⟩ := he y
    exact ⟨n, fun i hi ↦ mem_iUnion₂.mpr ⟨n, hi, hn⟩⟩
  cases r with
  | one =>
    obtain ⟨p, -⟩ := hy rfl ∅ finite_empty
    have : Nonempty Y := ⟨p⟩
    choose z hz using fun i ↦ dominates (hE i)
    obtain ⟨x, hx⟩ := hy rfl _ ((finite_le_nat n).image z)
    obtain ⟨u, hu, hxu⟩ := pick x _ W.property
    have ho := W.property.2.1 _ hu
    refine ⟨{u}, singleton_subset_iff.mpr hu, ⟨u, rfl⟩, ?_⟩
    rw [sUnion_singleton]
    exact iUnion₂_subset fun i hi ↦ hz i u ho (hx u ho hxu (mem_image_of_mem _ hi))
  | fin =>
    choose D hd hf hs using fun i ↦ hE i W
    refine ⟨⋃ i ≤ n, D i, iUnion₂_subset (fun i _ ↦ hd i),
      (finite_le_nat n).biUnion (fun i _ ↦ hf i), iUnion₂_subset (fun i hi ↦ ?_)⟩
    exact (hs i).trans (sUnion_mono (fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩))

/-- A one-turn region can be covered uniformly on a neighbourhood of each
horizontal point. -/
private theorem horizontal {E : Set Y} (h : Region r E) (W : Offer (X × Y)) :
    ∃ A : Offer X, ∀ u ∈ A.val, ∃ D ⊆ W.val, r.allows D ∧ u ×ˢ E ⊆ ⋃₀ D := by
  classical
  let A := {u : Set X | IsOpen u ∧ ∃ D ⊆ W.val, r.allows D ∧ u ×ˢ E ⊆ ⋃₀ D}
  obtain ⟨w, hw⟩ := W.property.1
  have hA : Legal .point A := by
    refine ⟨⟨∅, isOpen_empty, {w}, singleton_subset_iff.mpr hw, (Quota.bounded r).singleton _,
      fun _ h ↦ (notMem_empty _ h.1).elim⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    let B := {v : Set Y | IsOpen v ∧
      ∃ u : Set X, IsOpen u ∧ x ∈ u ∧ ∃ w ∈ W.val, u ×ˢ v ⊆ w}
    have hB : Legal .point B := by
      refine ⟨⟨∅, isOpen_empty, univ, isOpen_univ, mem_univ _, w, hw,
        fun _ h ↦ (notMem_empty _ h.2).elim⟩, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨y, rfl⟩
      obtain ⟨w, hw, hm⟩ := pick (x, y) _ W.property
      obtain ⟨u, v, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp (W.property.2.1 _ hw) _ _ hm
      exact ⟨v, ⟨hv, u, hu, hx, w, hw, hs⟩, singleton_subset_iff.mpr hy⟩
    obtain ⟨F, hs, hf, ht⟩ := h ⟨_, hB⟩
    choose! U ho hx D hd he using fun v (hv : v ∈ F) ↦ (show v ∈ B from hs hv).2
    refine ⟨⋂ v ∈ F, U v, ⟨(Size.finite hf).isOpen_biInter ho, D '' F,
      image_subset_iff.mpr (fun v hv ↦ hd v hv), push_size _ hf, ?_⟩,
      singleton_subset_iff.mpr (mem_iInter₂.mpr hx)⟩
    rintro ⟨x', y⟩ ⟨hx', hy⟩
    obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (ht hy)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv, he v hv ⟨mem_iInter₂.mp hx' v hv, hyv⟩⟩
  exact ⟨⟨_, hA⟩, fun _ h ↦ h.2⟩

private theorem covers_rect {E : Set Y} (W : Offer (X × Y)) (A : Offer X)
    (D : Set X → Set (Set (X × Y)))
    (hd : ∀ u ∈ A.val, D u ⊆ W.val ∧ r.allows (D u) ∧ u ×ˢ E ⊆ ⋃₀ D u)
    {F : Set (Set X)} (hs : F ⊆ A.val) (hf : r.allows F) :
    (⋃ u ∈ F, D u) ⊆ W.val ∧ r.allows (⋃ u ∈ F, D u) ∧
      (⋃₀ F) ×ˢ E ⊆ ⋃₀ (⋃ u ∈ F, D u) := by
  refine ⟨iUnion₂_subset (fun u hu ↦ (hd _ (hs hu)).1),
    Quota.biUnion (q := .bounded r) hf (fun u hu ↦ (hd _ (hs hu)).2.1), ?_⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
  exact sUnion_mono (fun _ h ↦ mem_iUnion₂.mpr ⟨u, hu, h⟩)
    ((hd u (hs hu)).2.2 (show (x, y) ∈ _ from ⟨hxu, hy⟩))

/-- Products of one-turn regions are one-turn regions for the same reply size. -/
theorem Region.prod {D : Set X} {E : Set Y} (hd : Region r D) (he : Region r E) :
    Region r (D ×ˢ E) := by
  classical
  intro W
  obtain ⟨A, ha⟩ := horizontal he W
  choose! F hF hf ht using ha
  obtain ⟨G, hs, hg, hd'⟩ := hd A
  obtain ⟨hu, hv, hw⟩ := covers_rect W A F (fun u h ↦ ⟨hF u h, hf u h, ht u h⟩) hs hg
  exact ⟨_, hu, hv, (Set.prod_mono hd' subset_rfl).trans hw⟩

/-- A pair of Markov strategies gives a Markov strategy on the product. -/
theorem markov_prod (hx : Wins .point r .current X) (hy : Wins .point r .current Y) :
    Wins .point r .current (X × Y) := by
  obtain ⟨D, hd, hD⟩ := regions.mp hx
  obtain ⟨E, he, hE⟩ := regions.mp hy
  refine regions.mpr ⟨fun n ↦ D n.unpair.1 ×ˢ E n.unpair.2, fun p ↦ ?_,
    fun n ↦ (hD _).prod (hE _)⟩
  obtain ⟨i, hi⟩ := hd p.1
  obtain ⟨j, hj⟩ := he p.2
  exact ⟨Nat.pair i j, by simp only [Nat.unpair_pair]; exact ⟨hi, hj⟩⟩

/-- Use the given rule on horizontal neighbourhoods. When it hits a point
sufficiently late, the corresponding Markov region covers the desired vertical point. -/
theorem Frequent.guard (h : Frequent r H X) (hc : ∀ n, H n n)
    (hy : Wins .point r .current Y) (hy' : r = .one → CommonSpecializations Y) :
    Rule .point (.bounded r) H (X × Y) := by
  classical
  obtain ⟨E, he, hE⟩ := increasing hy hy'
  obtain ⟨F, hg, hf, ht⟩ := h
  choose A ha using fun n (W : Offer (X × Y)) ↦ horizontal (hE n) W
  choose! D hd hd' hd'' using ha
  let T (W : ℕ → Offer (X × Y)) (n : ℕ) := A n (W n)
  have good (W : ℕ → Offer (X × Y)) (n : ℕ) :=
    covers_rect (W n) (A n (W n)) (D n (W n))
      (fun u hu ↦ ⟨hd n _ u hu, hd' n _ u hu, hd'' n _ u hu⟩)
      (hf (T W) n).1 (hf (T W) n).2
  refine typed.mpr ⟨fun W n ↦ ⋃ u ∈ F (T W) n, D n (W n) u, fun W V n h ↦ ?_,
    fun W n ↦ ⟨(good W n).1, (good W n).2.1⟩, fun W p ↦ ?_⟩
  · dsimp only
    rw [h n (hc n), hg (T W) (T V) n fun i hi ↦ congrArg (A i) (h i hi)]
  obtain ⟨n, hn⟩ := he p.2
  obtain ⟨i, hi, hx⟩ := ht (T W) p.1 n
  exact ⟨i, (good W i).2.2 ⟨hx, hn i hi⟩⟩

/-- A Markov factor preserves the entire observation rule when both spaces
have common specializations for finite sets. -/
theorem guard (h : Rule .point (.bounded r) H X) (hc : ∀ n, H n n)
    (hy : Wins .point r .current Y) (hx' : CommonSpecializations X)
    (hy' : CommonSpecializations Y) : Rule .point (.bounded r) H (X × Y) :=
  (h.frequent hc hx').guard hc hy (fun _ ↦ hy')

/-- With finite responses and a shift-stable observation relation, one can
run the strategy on every tail simultaneously. -/
theorem frequent_of_shift (h : Rule .point (.bounded .fin) H X)
    (hs : ∀ n i j, H n i → H (n + j) (i + j)) : Frequent .fin H X := by
  obtain ⟨F, hg, hf, ht⟩ := typed.mp h
  let T (U : ℕ → Offer X) (j i : ℕ) := U (i + j)
  refine ⟨fun U n ↦ ⋃ j ≤ n, F (T U j) (n - j), fun U V n he ↦ ?_, fun U n ↦ ?_,
    fun U x j ↦ ?_⟩
  · refine iUnion_congr fun j ↦ iUnion_congr fun hj ↦ hg _ _ _ fun i hi ↦ ?_
    have h' := hs _ _ j hi
    rw [Nat.sub_add_cancel hj] at h'
    exact he _ h'
  · refine ⟨iUnion₂_subset (fun j hj ↦ ?_),
      (finite_le_nat n).biUnion (fun j _ ↦ (hf _ _).2)⟩
    have h' := (hf (T U j) (n - j)).1
    simpa only [T, Nat.sub_add_cancel hj] using h'
  obtain ⟨n, hn⟩ := ht (T U j) x
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hn
  have hj := Nat.le_add_left j n
  exact ⟨n + j, hj, mem_sUnion.mpr ⟨u, mem_iUnion₂.mpr
    ⟨j, hj, by simpa only [Nat.add_sub_cancel] using hu⟩, hxu⟩⟩

/-- A Markov Menger factor preserves every finite-choice point win whose
observation relation is reflexive and stable under simultaneous shifts. -/
theorem finite_guard_of_shift (h : Rule .point (.bounded .fin) H X) (hc : ∀ n, H n n)
    (hs : ∀ n i j, H n i → H (n + j) (i + j)) (hy : Wins .point .fin .current Y) :
    Rule .point (.bounded .fin) H (X × Y) :=
  (h.frequent_of_shift hs).guard hc hy (by simp)

/-- All standard memories for finite choices survive multiplication by
a Markov Menger factor. This includes the last-two rule. -/
theorem finite_guard {m : Memory} (h : Wins .point .fin m X)
    (hy : Wins .point .fin .current Y) : Wins .point .fin m (X × Y) := by
  have hs (n i j) : m.sees n i → m.sees (n + j) (i + j) := by
    cases m <;> simp [Memory.sees]
    omega
  exact wins.mp ((wins.mpr h).finite_guard_of_shift m.self hs hy)

end Rule

end TopologyByExample.CoverGames
