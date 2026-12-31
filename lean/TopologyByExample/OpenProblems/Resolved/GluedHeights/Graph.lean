/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Refine
import Mathlib.Tactic

/-!
# Adding a partial graph almost disjoint from earlier ones

Label the earlier graphs by countable ordinals. In each row choose
a value missing every graph with smaller label. Intersections with
the earlier graphs are countable and almost disjoint, so we can
thin to uncountably many rows with only finite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

open SetTheory

/-- A partial graph on the first uncountable ordinal. -/
def Thin (B : Set (W × W)) : Prop :=
  ∀ x, {y | (x, y) ∈ B}.Subsingleton

theorem candidate {I : Type} (hi : #I ≤ ℵ₁) (B : I → Set (W × W)) (h : ∀ i, Thin (B i)) :
    ∃ g : W → W, ∀ i, {x | (x, g x) ∈ B i}.Countable := by
  obtain ⟨e⟩ := (Cardinal.le_def I W).mp (hi.trans_eq size_W.symm)
  have small (x : W) : (Iio x).Countable := countable_coe_iff.mp inferInstance
  have hh (x : W) : ∃ y : W, ∀ i, e i < x → (x, y) ∉ B i := by
    have hidx : {i | e i < x}.Countable := (small x).preimage e.injective
    obtain ⟨y, hy⟩ := outside (hidx.biUnion fun i _ ↦ (h i x).countable)
    exact ⟨y, fun i hi h ↦ hy (mem_biUnion hi h)⟩
  choose g hg using hh
  refine ⟨g, fun i ↦ ((small (e i)).insert (e i)).mono fun x hx ↦ ?_⟩
  exact (le_of_not_gt fun h ↦ hg x i h hx).eq_or_lt

theorem add_graph (hMA : MartinsAxiomKappa ℵ₁) {I : Type} (hi : #I ≤ ℵ₁)
    (B : I → Set (W × W)) (h : ∀ i, Thin (B i))
    (hf : Pairwise fun i j ↦ (B i ∩ B j).Finite) :
    ∃ C : Set (W × W), Thin C ∧ ℵ₁ ≤ #C ∧ ∀ i, (B i ∩ C).Finite := by
  obtain ⟨g, hg⟩ := candidate hi B h
  let e (x : W) := (x, g x)
  have he : Function.Injective e := fun _ _ h ↦ congrArg Prod.fst h
  obtain ⟨D, hd, hd'⟩ := refine_set hMA hi (fun i ↦ e ⁻¹' B i) hg
    fun _ _ hne ↦ (hf hne).preimage he.injOn
  refine ⟨e '' D, ?_, uncountable_iff.mp fun hc ↦
    hd (countable_of_injective_of_countable_image he.injOn hc), fun i ↦ ?_⟩
  · rintro x y ⟨r, _, hr⟩ z ⟨t, _, ht⟩
    simp only [e, Prod.mk.injEq] at hr ht
    exact hr.2.symm.trans ((congrArg g (hr.1.trans ht.1.symm)).trans ht.2)
  apply ((hd' i).image e).subset
  rintro _ ⟨hx, r, hr, rfl⟩
  exact ⟨r, ⟨hx, hr⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.GluedHeights
