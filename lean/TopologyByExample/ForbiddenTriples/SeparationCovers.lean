/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Compactness.Bundle07

/-!
# Star-finite refinements of open covers

Between a countable closed cover and the corresponding open cover insert an
increasing sequence of open sets, each with closure inside the next. Removing
all but the last layer of earlier closures limits intersections to adjacent levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem nestedOpens [NormalSpace X] (V U : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n)) (hsub : ∀ n, closure (V n) ⊆ U n) :
    ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, V n ⊆ G n) ∧
      (∀ n, G n ⊆ ⋃ i ∈ Iic n, U i) ∧ ∀ n, closure (G n) ⊆ G (n + 1) := by
  let W (n : ℕ) := ⋃ i ∈ Iic n, U i
  have hw (n) : IsOpen (W n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
  have hm : Monotone W := fun _ _ h ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr h)
  have hv (n) : closure (V n) ⊆ W n := fun x hx ↦
    mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, hsub n hx⟩
  let S (n : ℕ) := {g : Set X // IsOpen g ∧ V n ⊆ g ∧ closure g ⊆ W n}
  have step (n) (g : S n) : ∃ t : S (n + 1), closure g.val ⊆ t.val := by
    obtain ⟨t, ht, hs, hc⟩ := normal_exists_closure_subset
      (isClosed_closure.union isClosed_closure) (hw (n + 1))
      (union_subset (hv _) (g.property.2.2.trans (hm (Nat.le_succ _))))
    exact ⟨⟨t, ht, subset_closure.trans (subset_union_left.trans hs), hc⟩,
      subset_union_right.trans hs⟩
  obtain ⟨g, hg, hs, hc⟩ := normal_exists_closure_subset isClosed_closure (hw 0) (hv 0)
  let G : ∀ n, S n := Nat.rec (motive := S) ⟨g, hg, subset_closure.trans hs, hc⟩
    fun n t ↦ (step n t).choose
  exact ⟨fun n ↦ (G n).val, fun n ↦ (G n).property.1, fun n ↦ (G n).property.2.1,
    fun n ↦ subset_closure.trans (G n).property.2.2, fun n ↦ (step n (G n)).choose_spec⟩

private theorem starRefinement {𝒰 : Set (Set X)} (ho : ∀ u ∈ 𝒰, IsOpen u)
    (U G : ℕ → Set X) (hu : ∀ n, U n ∈ 𝒰) (hg : ∀ n, IsOpen (G n))
    (hgx : ∀ x, ∃ n, x ∈ G n) (hgu : ∀ n, G n ⊆ ⋃ i ∈ Iic n, U i)
    (hn : ∀ n, closure (G n) ⊆ G (n + 1)) :
    ∃ 𝒱 : Set (Set X), OpenRefinement 𝒰 𝒱 ∧
      ∀ t ∈ 𝒱, {v ∈ 𝒱 | (v ∩ t).Nonempty}.Finite := by
  classical
  let B (n : ℕ) := G n \ ⋃ k ∈ Iio (n - 1), closure (G k)
  have hb (n) : IsOpen (B n) :=
    (hg n).sdiff ((finite_Iio _).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  let r (p : ℕ × ℕ) := B p.1 ∩ U p.2
  let 𝒱 := r '' {p | p.2 ≤ p.1}
  refine ⟨𝒱, ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨⟨n, i⟩, _, rfl⟩
    exact (hb n).inter (ho _ (hu i))
  · refine eq_univ_of_forall fun x ↦ ?_
    let n := Nat.find (hgx x)
    have hx : x ∈ G n := Nat.find_spec (hgx x)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hgu n hx)
    refine mem_sUnion.mpr ⟨r (n, i), ⟨(n, i), hi, rfl⟩, ⟨hx, ?_⟩, hxi⟩
    intro hm
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hm
    have hl : k < n - 1 := hk
    exact Nat.find_min (hgx x) (show k + 1 < n by omega) (hn k hxk)
  · rintro _ ⟨⟨n, i⟩, _, rfl⟩
    exact ⟨U i, hu i, inter_subset_right⟩
  · rintro _ ⟨⟨n, i⟩, _, rfl⟩
    apply (((finite_Iic (n + 1)).prod (finite_Iic (n + 1))).image r).subset
    rintro _ ⟨⟨⟨m, j⟩, hj, rfl⟩, x, ⟨⟨_, hx⟩, _⟩, ⟨hxn, _⟩, _⟩
    have hm : m ≤ n + 1 := by
      by_contra! h
      exact hx (mem_iUnion₂.mpr ⟨n, (show n < m - 1 by omega), subset_closure hxn⟩)
    exact ⟨(m, j), ⟨hm, le_trans hj hm⟩, rfl⟩

/-- Every regular Lindelöf space admits star-finite open refinements. -/
theorem f8_1 (X : Type u) [TopologicalSpace X] (hr : RegularSpace X)
    (hl : LindelofSpace X) (hn : ¬StronglyParacompactSpace X) : False := by
  classical
  have := normalSpace_of_paracompactSpace_of_regularSpace (X := X)
  apply hn
  constructor
  intro 𝒰 ho hc
  rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
  · refine ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, ?_, by simp⟩, by simp⟩
    rw [sUnion_empty, univ_eq_empty_iff.mpr he]
  have hex (x : X) : ∃ u ∈ 𝒰, ∃ v : Set X, v ∈ 𝓝 x ∧ closure v ⊆ u := by
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    obtain ⟨v, hv, hvc, hvu⟩ := exists_mem_nhds_isClosed_subset ((ho _ hu).mem_nhds hx)
    exact ⟨u, hu, v, hv, hvc.closure_subset.trans hvu⟩
  choose U hu V hv hsub using hex
  obtain ⟨c, hcc, hcov⟩ := LindelofSpace.elim_nhds_subcover V hv
  have hcne : c.Nonempty := by
    have hx₀ : x₀ ∈ ⋃ x ∈ c, V x := by rw [hcov]; exact mem_univ _
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.mp hx₀
    exact ⟨x, hx⟩
  obtain ⟨e, rfl⟩ := hcc.exists_eq_range hcne
  obtain ⟨G, hg, hvg, hgu, hng⟩ := nestedOpens (V ∘ e) (U ∘ e)
    (fun n ↦ ho _ (hu _)) (fun n ↦ hsub _)
  have hgx (x : X) : ∃ n, x ∈ G n := by
    obtain ⟨y, ⟨n, rfl⟩, hx⟩ := mem_iUnion₂.mp
      (hcov.symm ▸ mem_univ x : x ∈ ⋃ y ∈ range e, V y)
    exact ⟨n, hvg n hx⟩
  obtain ⟨𝒱, hV, hs⟩ := starRefinement ho (U ∘ e) G (fun _ ↦ hu _) hg hgx hgu hng
  exact ⟨fun _ ↦ 𝒱, fun _ ↦ hV, hs⟩

end TopologyByExample.ForbiddenTriples
