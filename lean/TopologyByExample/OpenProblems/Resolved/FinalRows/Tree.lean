/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.SparseTwin022

/-!
# Simultaneous separation along a binary tree

If each of countably many continuous maps takes infinitely many values
on each nonempty open set, arrange distinct values at every sufficiently
late stage for each pair of distinct branches. Countable compactness
supplies a point common to the nested neighbourhoods on each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

theorem size_bound (G : Type) [TopologicalSpace G] [T2Space G]
    [TopologicalSpace.SeparableSpace G] : #G ≤ 2 ^ 𝔠 :=
  cardinalityAtMostTwoToContinuum_of_separable_t2

namespace Tree

variable {X Y : Type}

theorem select {I : Type} [Finite I] [Nonempty Y] (S : I → Set Y) (h : ∀ i, (S i).Infinite) :
    ∃ y : I → Y, Injective y ∧ ∀ i, y i ∈ S i := by
  classical
  have aux (T : Finset I) : ∃ y : I → Y, InjOn y T ∧ ∀ i ∈ T, y i ∈ S i := by
    induction T using Finset.induction_on with
    | empty => exact ⟨fun _ ↦ Classical.arbitrary Y, by simp, by simp⟩
    | @insert i T hi ih =>
      obtain ⟨y, hy, hm⟩ := ih
      obtain ⟨z, hz, hz'⟩ := (h i).exists_notMem_finite (T.finite_toSet.image y)
      have he : ∀ j ∈ T, update y i z j = y j := by
        intro j hj
        exact update_of_ne (show j ≠ i by rintro rfl; exact hi hj) _ _
      refine ⟨update y i z, ?_, ?_⟩
      · rw [Finset.coe_insert, injOn_insert (show i ∉ (T : Set I) from hi)]
        refine ⟨fun j hj k hk h ↦ hy hj hk ((he j hj).symm.trans (h.trans (he k hk))), ?_⟩
        rw [update_self]
        rintro ⟨j, hj, hj'⟩
        exact hz' ⟨j, hj, (he j hj).symm.trans hj'⟩
      · intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · simpa using hz
        · rw [he _ hj]
          exact hm _ hj
  let := Fintype.ofFinite I
  simpa using aux Finset.univ

/-- A binary word of length `n`. -/
abbrev Word (n : ℕ) := Fin n → Bool

/-- The length `n` initial segment of a branch. -/
def init (a : ℕ → Bool) (n : ℕ) : Word n := fun i ↦ a i

/-- A level of the tree of nonempty open sets. -/
abbrev Level (X : Type) [TopologicalSpace X] (n : ℕ) :=
  Word n → {U : Set X // IsOpen U ∧ U.Nonempty}

variable [TopologicalSpace X] [RegularSpace X] [TopologicalSpace Y] [T2Space Y] [Nonempty Y]

theorem step (f : X → Y) (hf : Continuous f)
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → (f '' U).Infinite)
    (n : ℕ) (U : Level X n) :
    ∃ V : Level X (n + 1), (∀ i, closure (V i).val ⊆ (U (i ∘ Fin.castSucc)).val) ∧
      ∀ i j, i ≠ j → ∀ x ∈ (V i).val, ∀ y ∈ (V j).val, f x ≠ f y := by
  let P (i : Word (n + 1)) := U (i ∘ Fin.castSucc)
  obtain ⟨a, ha, hm⟩ := select (fun i ↦ f '' (P i).val)
    (fun i ↦ h _ (P i).property.1 (P i).property.2)
  obtain ⟨W, ho, hd⟩ := (finite_range a).t2_separation
  have hv (i) : ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ (P i).val ∧
      V ⊆ f ⁻¹' W (a i) := by
    obtain ⟨x, hx, he⟩ := hm i
    have hn : (P i).val ∩ f ⁻¹' W (a i) ∈ 𝓝 x :=
      inter_mem ((P i).property.1.mem_nhds hx)
        (hf.continuousAt ((ho _).2.mem_nhds (he.symm ▸ (ho (a i)).1)))
    obtain ⟨C, hc, hcl, hi⟩ := exists_mem_nhds_isClosed_subset hn
    exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hc⟩,
      (closure_minimal interior_subset hcl).trans (hi.trans inter_subset_left),
      interior_subset.trans (hi.trans inter_subset_right)⟩
  choose V hopen hne hsub hw using hv
  refine ⟨fun i ↦ ⟨V i, hopen i, hne i⟩, hsub, fun i j hij x hx y hy he ↦ ?_⟩
  have hsep := hd (mem_range_self i) (mem_range_self j) (ha.ne hij)
  exact disjoint_left.mp hsep (hw i hx) (show f x ∈ W (a j) by rw [he]; exact hw j hy)

theorem separated [Nonempty X] [CountablyCompactSpace X]
    (f : ℕ → X → Y) (hf : ∀ n, Continuous (f n))
    (h : ∀ n (U : Set X), IsOpen U → U.Nonempty → (f n '' U).Infinite) :
    ∃ g : (ℕ → Bool) → X, ∀ a b, a ≠ b → ∀ᶠ n in atTop, f n (g a) ≠ f n (g b) := by
  choose V hsub hd using fun n ↦ step (f n) (hf n) (h n) n
  let L : ∀ n, Level X n := Nat.rec (motive := Level X)
    (fun _ ↦ ⟨Set.univ, isOpen_univ, univ_nonempty⟩) V
  let U (a : ℕ → Bool) (n : ℕ) := (L n (init a n)).val
  have hcl (a n) : closure (U a (n + 1)) ⊆ U a n := hsub n (L n) (init a (n + 1))
  have hi (a) : Antitone (U a) := antitone_nat_of_succ_le fun n ↦
    subset_closure.trans (hcl a n)
  have hpt (a) : ∃ x, ∀ n, x ∈ U a n := by
    choose u hu using fun n ↦ (L n (init a n)).property.2
    obtain ⟨x, _, hx⟩ := isClosed_univ.isCountablyCompact.seq_clusterPt u (by simp)
    refine ⟨x, fun n ↦ hcl a n ?_⟩
    apply ClusterPt.mem_closure_of_mem hx
    exact mem_map.mpr (mem_of_superset (Ici_mem_atTop (n + 1)) (fun k hk ↦ hi a hk (hu k)))
  choose g hg using hpt
  refine ⟨g, fun a b hab ↦ ?_⟩
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hab
  filter_upwards [eventually_ge_atTop k] with n hn
  have he : init a (n + 1) ≠ init b (n + 1) :=
    fun h ↦ hk (congrFun h ⟨k, Nat.lt_succ_of_le hn⟩)
  exact hd n (L n) _ _ he _ (hg a (n + 1)) _ (hg b (n + 1))

end Tree

end TopologyByExample.OpenProblems.Resolved.FinalRows
