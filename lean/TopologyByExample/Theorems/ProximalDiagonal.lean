/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProximalCovers
import all TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Topology.ShrinkingLemma

/-!
# Proximal spaces are strongly collectionwise normal

Run the winning strategy on two plays which agree in every even round.
A locally finite splitting can stop when a set has its square inside the
given diagonal neighbourhood. On an infinite branch the two plays must
have a common limit, which rules out bad pairs on every odd round.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

noncomputable section

open Filter Set Topology TopologicalSpace UniformSpace
open scoped Uniformity

namespace TopologyByExample.ProximalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem root_of_small_cover {ι : Type*} [NormalSpace X] (R : X → X → Prop)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hu : ⋃ i, U i = univ)
    (hf : LocallyFinite U) (hs : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y) :
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z := by
  obtain ⟨C, hc, hC, hsub⟩ := exists_iUnion_eq_closed_subset ho hf.point_finite hu
  let S (x y : X) := ∀ i, (x ∈ C i → y ∈ U i) ∧ (y ∈ C i → x ∈ U i)
  refine ⟨S, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · let A := {i | x ∈ C i}
    let W := (⋂ i ∈ A, U i) ∩ (⋃ i : ↥(Aᶜ), C i)ᶜ
    have hf' := hf.subset hsub
    have hw : IsOpen W := ((hf'.point_finite x).isOpen_biInter fun i _ ↦ ho i).inter
      (((hf'.comp_injective (g := fun i : ↥(Aᶜ) ↦ i.val) Subtype.val_injective).isClosed_iUnion
        (fun _ ↦ hC _)).isOpen_compl)
    refine ⟨W, hw, ⟨mem_iInter₂.mpr (fun i hi ↦ hsub i hi), ?_⟩, fun y hy z hz i ↦ ?_⟩
    · exact fun h ↦ by obtain ⟨i, hi⟩ := mem_iUnion.mp h; exact i.property hi
    have aux (a b : X) (ha : a ∈ W) (hb : b ∈ W) (h : a ∈ C i) : b ∈ U i := by
      have hi : i ∈ A := by_contra fun hn ↦ ha.2 (mem_iUnion.mpr ⟨⟨i, hn⟩, h⟩)
      exact mem_iInter₂.mp hb.1 i hi
    exact ⟨aux y z hy hz, aux z y hz hy⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc y
  exact hs i x ((hxy i).2 hi) z ((hyz i).1 hi)

private def mix (s : ℕ → X × X) (n : ℕ) : X :=
  if n % 2 = 0 then (s n).1 else (s n).2

private theorem common [RegularSpace X] (R : X → X → Prop) (hr : DiagonalNeighbourhood R)
    (s : ℕ → X × X) {a b : X}
    (ha : Tendsto (fun n ↦ (s n).1) atTop (𝓝 a))
    (hb : Tendsto (mix s) atTop (𝓝 b)) : ∃ n, R (s n).1 (s n).2 := by
  have ht : Tendsto (fun n : ℕ ↦ 2 * n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by change n ≤ 2 * n; omega) tendsto_id
  have he : (fun n : ℕ ↦ (s n).1) ∘ (fun n ↦ 2 * n) = mix s ∘ (fun n ↦ 2 * n) := by
    ext n
    simp [mix]
  have h := ha.comp ht
  rw [he] at h
  have heq : 𝓝 a = 𝓝 b := tendsto_nhds_unique_inseparable h (hb.comp ht)
  rw [← heq] at hb
  obtain ⟨U, ho, hu, hU⟩ := hr a
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((ha.eventually (ho.eventually_mem hu)).and (hb.eventually (ho.eventually_mem hu)))
  let n := 2 * k + 1
  obtain ⟨h₁, h₂⟩ := hk n (by unfold n; omega)
  rw [mix, ite_eq_right (by unfold n; omega)] at h₂
  exact ⟨n, hU _ h₁ _ h₂⟩

private theorem prod_finite {V : X → Set X} (hf : LocallyFinite V) :
    LocallyFinite (fun i : X × X ↦ V i.1 ×ˢ V i.2) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, hU⟩ := hf x
  obtain ⟨W, hw, hW⟩ := hf y
  refine ⟨U ×ˢ W, prod_mem_nhds hu hw, (hU.prod hW).subset ?_⟩
  rintro i ⟨p, hp, hp'⟩
  exact ⟨⟨p.1, hp.1, hp'.1⟩, ⟨p.2, hp.2, hp'.2⟩⟩

private def diag (L : Set (X × X)) : Set X := {x | (x, x) ∈ L}

/-- Every diagonal neighbourhood on a proximal space admits a locally finite
open cover by sets whose squares are inside the neighbourhood. -/
public theorem diagonal_cover [h : ProximalSpace X] (R : X → X → Prop)
    (hr : DiagonalNeighbourhood R) :
    ∃ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) ∧ ⋃ i, U i = univ ∧
      LocallyFinite U ∧ ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, R x y := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨X, fun _ ↦ ∅, fun _ ↦ isOpen_empty, eq_univ_of_forall fun x ↦ isEmptyElim x,
      fun x ↦ isEmptyElim x, fun i ↦ isEmptyElim i⟩
  | inr he =>
  let x₀ := he.some
  obtain ⟨u, heq, D, hu, win⟩ := h.out
  subst_vars
  choose V ho hv hf hs using fun n (t : ℕ → X × X) ↦ small_cover
    (inter_mem (hu n (past (fun k ↦ (t k).1) n)) (hu n (past (mix t) n)))
  let stop (L : Set (X × X)) := ∀ x ∈ diag L, ∀ y ∈ diag L, R x y
  have ex (L : Set (X × X)) : ∃ p : X × X, ¬stop L →
      p.1 ∈ diag L ∧ p.2 ∈ diag L ∧ ¬R p.1 p.2 := by
    by_cases hl : stop L
    · exact ⟨(x₀, x₀), fun hn ↦ (hn hl).elim⟩
    unfold stop at hl
    push Not at hl
    obtain ⟨x, hx, y, hy, hn⟩ := hl
    exact ⟨(x, y), fun _ ↦ ⟨hx, hy, hn⟩⟩
  choose pick hp using ex
  let T : Splitting (X × X) :=
    ⟨fun n t i ↦ V n t i.1 ×ˢ V n t i.2, stop, fun _ ↦ pick,
      fun n t i ↦ (ho n t i.1).prod (ho n t i.2),
      fun n t ↦ iUnion_eq_univ_iff.mpr fun p ↦ by
        obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (hv n t) p.1
        obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp (hv n t) p.2
        exact ⟨(i, j), hi, hj⟩, fun n t ↦ prod_finite (hf n t)⟩
  let t₀ : ℕ → X × X := fun _ ↦ (x₀, x₀)
  have good (z : X) : T.Good (z, z) 0 t₀ univ := by
    by_contra hb
    obtain ⟨s, U, hall⟩ := T.branch hb
    let a (n : ℕ) := (s n).1
    let b := mix s
    have pair (n : ℕ) :
        a n ∈ diag (U (n + 1)) ∧ b n ∈ diag (U (n + 1)) ∧ ¬R (s n).1 (s n).2 := by
      obtain ⟨hn, _, _, _, he⟩ := hall n
      have hh := hp _ hn
      change s n = pick _ at he
      unfold a b mix
      rw [he]
      split <;> exact ⟨hh.1, by tauto, hh.2.2⟩
    have legal (n : ℕ) (x y : X) (hx : x ∈ diag (U (n + 1)))
        (hy : (y, y) ∈ closure (U (n + 1))) :
        (x, y) ∈ D n (past a n) ∩ D n (past b n) := by
      obtain ⟨i, hi⟩ := (hall n).2.2.2.1
      let t := fun k ↦ if k < n then s k else t₀ k
      have ha : past (fun k ↦ (t k).1) n = past a n := by
        ext k
        simp [past, t, a]
      have hb : past (mix t) n = past b n := by
        ext k
        simp [past, t, b, mix]
      rw [← ha, ← hb]
      have hy' : (y, y) ∈ closure (V n t i.1 ×ˢ V n t i.2) := closure_mono hi hy
      rw [closure_prod_eq] at hy'
      exact hs n t i.1 _ (subset_closure (hi (a := (x, x)) hx).1) _ hy'.1
    obtain ⟨x, hx⟩ := win a (fun n ↦ (legal n _ _ (pair n).1
      (subset_closure ((hall (n + 1)).2.2.1 (pair (n + 1)).1))).1) z
      fun n ↦ (legal n _ _ (pair n).1 (hall n).2.1).1
    obtain ⟨y, hy⟩ := win b (fun n ↦ (legal n _ _ (pair n).2.1
      (subset_closure ((hall (n + 1)).2.2.1 (pair (n + 1)).2.1))).2) z
      fun n ↦ (legal n _ _ (pair n).2.1 (hall n).2.1).2
    obtain ⟨n, hn⟩ := common R hr s hx hy
    exact (pair n).2.2 hn
  let F := {L | T.Leaf 0 t₀ univ L}
  refine ⟨F, fun L ↦ diag L.val, fun L ↦ ?_, iUnion_eq_univ_iff.mpr fun z ↦ ?_,
    fun z ↦ ?_, fun L ↦ (T.leaf_spec L.property isOpen_univ).2.2⟩
  · exact (T.leaf_spec L.property isOpen_univ).2.1.preimage (continuous_id.prodMk continuous_id)
  · obtain ⟨L, hL, hz⟩ := (good z).1 trivial
    exact ⟨⟨L, hL⟩, hz⟩
  obtain ⟨W, hw, hfin⟩ := (good z).2
  refine ⟨diag W, (continuous_id.prodMk continuous_id).continuousAt hw,
    (hfin.preimage (f := fun L : F ↦ L.val) Subtype.val_injective.injOn).subset ?_⟩
  rintro L ⟨p, hp, hp'⟩
  exact ⟨L.property, (p, p), hp, hp'⟩

/-- Proximal spaces are strongly collectionwise normal. -/
public theorem stronglyCollectionwiseNormal [ProximalSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  have := collectionwiseNormal (X := X)
  constructor
  intro R hr
  obtain ⟨_, U, ho, hu, hf, hs⟩ := diagonal_cover R hr
  exact root_of_small_cover R U ho hu hf hs

end TopologyByExample.ProximalSpace
