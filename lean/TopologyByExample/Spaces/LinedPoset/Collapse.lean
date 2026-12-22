/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinedPoset.Properties
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.TinyBundle046

/-!
# Collapsing attached lines

A map from an ordered set with lines attached which collapses each line to a point, and the
homotopy from the identity which pushes each line to its limit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open ContinuousMap (HomotopicRel)
open scoped Filter unitInterval

namespace TopologyByExample.LinedPoset

open Space

/-- Maps which specialize pointwise to one another are homotopic relative to any point where they
agree. -/
theorem homotopicRel_of_specializes {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f g : C(X, Y)} (x : X) (h : ∀ y, f y ⤳ g y) (hx : f x = g x) : HomotopicRel f g {x} := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun p ↦ h p.2)
    map_zero_left := fun y ↦ by simp [S, Set.piecewise]
    map_one_left := fun y ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise, hx] }⟩

/-- A contraction relative to a point gives a contractible space with a homotopy unit. -/
theorem contractible_hSpace_of {X : Type*} [TopologicalSpace X] (x : X)
    (h : HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    ContractibleSpace X ∧ AdmitsHSpaceStructure X := by
  obtain ⟨H⟩ := h
  exact ⟨(contractible_iff_id_nullhomotopic X).mpr ⟨x, ⟨H.toHomotopy⟩⟩,
    admitsHSpace_of_pointed_contraction x H.symm⟩

variable {A P : Type} [PartialOrder P] {R : A → UpperSet P}

/-- The map which is `F` on `P` and sends the line with index `a` to `G a`. -/
def desc {Y : Type*} [TopologicalSpace Y] (F : P → Y) (G : A → Y)
    (h1 : ∀ p q, p ≤ q → F q ⤳ F p) (h2 : ∀ a, ∀ p ∈ R a, F p ⤳ G a) : C(Space R, Y) where
  toFun
    | pt p => F p
    | low a _ => G a
    | sup a => G a
    | top a _ => G a
  continuous_toFun := by
    refine continuous_of h1 ?_ fun a U _ h ↦ ⟨0, h⟩
    rintro a n (p | ⟨b, m⟩ | b | ⟨b, m⟩) hx
    · exact h2 a p hx
    · obtain ⟨rfl, -⟩ := low_mem_ray.1 hx
      exact specializes_rfl
    · obtain rfl := sup_mem_ray.1 hx
      exact specializes_rfl
    · obtain ⟨rfl, -⟩ := top_mem_ray.1 hx
      exact specializes_rfl

section

variable {Y : Type*} [TopologicalSpace Y] {F : P → Y} {G : A → Y}
  (h1 : ∀ p q, p ≤ q → F q ⤳ F p) (h2 : ∀ a, ∀ p ∈ R a, F p ⤳ G a)

@[simp] theorem desc_pt (p : P) : desc (R := R) F G h1 h2 (pt p) = F p := rfl
@[simp] theorem desc_low (a : A) (n : ℤ) : desc (R := R) F G h1 h2 (low a n) = G a := rfl
@[simp] theorem desc_sup (a : A) : desc (R := R) F G h1 h2 (sup a) = G a := rfl
@[simp] theorem desc_top (a : A) (n : ℤ) : desc (R := R) F G h1 h2 (top a n) = G a := rfl

/-- Compare two maps which collapse the lines. -/
theorem desc_specializes {F' : P → Y} {G' : A → Y} (h1' : ∀ p q, p ≤ q → F' q ⤳ F' p)
    (h2' : ∀ a, ∀ p ∈ R a, F' p ⤳ G' a) (hF : ∀ p, F p ⤳ F' p) (hG : ∀ a, G a ⤳ G' a)
    (x : Space R) : desc F G h1 h2 x ⤳ desc F' G' h1' h2' x := by
  rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
  exacts [hF p, hG a, hG a, hG a]

end

/-- Move each line to its limit. -/
def collapse (R : A → UpperSet P) : C(Space R, Space R) :=
  desc pt sup (fun _ _ ↦ pt_specializes_pt.2) fun _ _ ↦ pt_specializes_sup

private def lower : C(Space R, Space R) where
  toFun
    | pt p => pt p
    | low a n => low a n
    | sup a => sup a
    | top a n => low a n
  continuous_toFun := by
    refine continuous_of (fun _ _ ↦ pt_specializes_pt.2) ?_ fun a U hU h ↦ ?_
    · rintro a n (p | ⟨b, m⟩ | b | ⟨b, m⟩) hx
      · exact specializes_low.2 hx
      · exact specializes_low.2 hx
      · exact specializes_low.2 hx
      · exact specializes_low.2 (low_mem_ray.2 (top_mem_ray.1 hx))
    · obtain ⟨n, hn⟩ := (isOpen_iff.1 hU).2.2 a h
      exact ⟨n, hn (low_mem_ray.2 ⟨rfl, le_rfl⟩)⟩

/-- The lines can be pushed to their limits, fixing `P` and the limits. -/
theorem homotopicRel_collapse (x : Space R) (hx : collapse R x = x) :
    HomotopicRel (ContinuousMap.id (Space R)) (collapse R) {x} := by
  have hl : lower x = x := by
    rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
    · rfl
    · rfl
    · rfl
    · exact absurd hx fun h ↦ nomatch h
  refine (homotopicRel_of_specializes (g := lower) x ?_ hl.symm).trans
    (homotopicRel_of_specializes x ?_ (hx.trans hl.symm)).symm
  · rintro (p | ⟨a, n⟩ | a | ⟨a, n⟩)
    exacts [specializes_rfl, specializes_rfl, specializes_rfl, top_specializes_low a n]
  · rintro (p | ⟨a, n⟩ | a | ⟨a, n⟩)
    exacts [specializes_rfl, sup_specializes_low a n, specializes_rfl, sup_specializes_low a n]

/-- Infinitely many points lie above each point of a line, and above its successor. -/
theorem infinite_low (a : A) (n : ℤ) : {z : Space R | z ⤳ low a n}.Infinite := by
  refine infinite_of_injective_forall_mem (f := fun k : ℕ ↦ (low a (n + k) : Space R)) ?_
    fun k ↦ low_specializes_low (by omega)
  intro j k h
  simpa using h

/-- Bound the number of points by an infinite cardinal bounding the ingredients. -/
theorem mk_le {κ : Cardinal.{0}} (hκ : Cardinal.aleph0 ≤ κ) (hP : Cardinal.mk P ≤ κ)
    (hA : Cardinal.mk A ≤ κ) : Cardinal.mk (Space R) ≤ κ := by
  let f : (P ⊕ A) ⊕ (A × ℤ ⊕ A × ℤ) → Space R
    | .inl (.inl p) => pt p
    | .inl (.inr a) => sup a
    | .inr (.inl x) => low x.1 x.2
    | .inr (.inr x) => top x.1 x.2
  have hf : Function.Surjective f := by
    rintro (p | ⟨a, n⟩ | a | ⟨a, n⟩)
    exacts [⟨.inl (.inl p), rfl⟩, ⟨.inr (.inl (a, n)), rfl⟩, ⟨.inl (.inr a), rfl⟩,
      ⟨.inr (.inr (a, n)), rfl⟩]
  refine (Cardinal.mk_le_of_surjective hf).trans ?_
  have hline : Cardinal.mk (A × ℤ) ≤ κ := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_int]
    exact Cardinal.mul_le_of_le hκ hA hκ
  simp only [Cardinal.mk_sum, Cardinal.lift_id]
  exact Cardinal.add_le_of_le hκ (Cardinal.add_le_of_le hκ hP hA)
    (Cardinal.add_le_of_le hκ hline hline)

/-- A bounded strictly increasing rank rules out infinite increasing sequences. -/
theorem wellFoundedGT_of_rank (r : P → ℕ) (N : ℕ) (h : StrictMono r) (hN : ∀ p, r p ≤ N) :
    WellFoundedGT P := by
  refine StrictAnti.wellFoundedGT (f := fun p ↦ N - r p) fun p q hpq ↦ ?_
  have := h hpq
  have := hN q
  change N - r q < N - r p
  omega

end TopologyByExample.LinedPoset
