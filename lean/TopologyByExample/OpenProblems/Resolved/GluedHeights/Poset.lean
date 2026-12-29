/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Finite
import Mathlib.Tactic

/-!
# A finite-conditions poset for almost disjoint refinement

A condition commits to finitely many members of the new set and
finitely many obstacles to be avoided by all further members.
The finite-petal separation lemma gives the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

variable {E I : Type} (A : I → Set E)

/-- A finite union of previously prescribed countable sets. -/
def ban (f : Finset I) := ⋃ i ∈ f, A i

/-- A condition chooses finitely many points and forbids future additions in
finitely many prescribed sets. -/
structure Pos (A : I → Set E) where
  /-- Points already included. -/
  x : Finset E
  /-- Forbidden sets for further additions. -/
  f : Finset I

namespace Pos

variable {A}

instance : Nonempty (Pos A) := ⟨∅, ∅⟩

instance : Preorder (Pos A) where
  le p q := p.x ⊆ q.x ∧ p.f ⊆ q.f ∧ ∀ e ∈ q.x, e ∈ ban A p.f → e ∈ p.x
  le_refl _ := ⟨Finset.Subset.refl _, Finset.Subset.refl _, fun _ h _ ↦ h⟩
  le_trans _ _ _ hp hq := by
    refine ⟨hp.1.trans hq.1, hp.2.1.trans hq.2.1, fun e he hb ↦ hp.2.2 e (hq.2.2 e he ?_) hb⟩
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp hb
    exact mem_biUnion (hp.2.1 hi) h

theorem compatible (p q : Pos A) (hp : ∀ e ∈ q.x, e ∈ ban A p.f → e ∈ p.x)
    (hq : ∀ e ∈ p.x, e ∈ ban A q.f → e ∈ q.x) : SetTheory.Compatible p q := by
  classical
  refine ⟨⟨p.x ∪ q.x, p.f ∪ q.f⟩,
    ⟨Finset.subset_union_left, Finset.subset_union_left, fun e he hb ↦ ?_⟩,
    ⟨Finset.subset_union_right, Finset.subset_union_right, fun e he hb ↦ ?_⟩⟩
  · exact (Finset.mem_union.mp he).elim id fun h ↦ hp e h hb
  · exact (Finset.mem_union.mp he).elim (fun h ↦ hq e h hb) id

theorem ccc (hc : ∀ i, (A i).Countable) (hf : Pairwise fun i j ↦ (A i ∩ A j).Finite) :
    SetTheory.CCC (Pos A) := by
  classical
  intro S ha
  by_contra hs
  obtain ⟨T, u, v, n, ht, hu, h, hx, hv⟩ := roots hs Pos.x Pos.f
  let X (p : Pos A) : Set E := ↑(p.x \ u)
  let F (p : Pos A) := ban A (p.f \ v)
  have hd : T.Pairwise (fun p q ↦ Disjoint (X p) (X q)) :=
    fun _ hp _ hq hne ↦ Finset.disjoint_coe.mpr (hx hp hq hne)
  have he : T.Pairwise (fun p q ↦ (F p ∩ F q).Finite) := by
    intro p hp q hq hne
    refine (((p.f \ v).finite_toSet.biUnion fun i hi ↦ (q.f \ v).finite_toSet.biUnion
      fun j hj ↦ hf (show i ≠ j from fun e ↦
        Finset.disjoint_left.mp (hv hp hq hne) hi (e.symm ▸ hj))).subset ?_)
    rintro e ⟨he, he'⟩
    obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp he
    obtain ⟨j, hj, haj⟩ := mem_iUnion₂.mp he'
    exact mem_biUnion hi (mem_biUnion hj ⟨hai, haj⟩)
  let U := {p ∈ T | Disjoint (X p) (ban A v)}
  have hU : U ⊆ T := fun _ hp ↦ hp.1
  have huc : ¬ U.Countable := avoid_countable hu hd (v.countable_toSet.biUnion fun i _ ↦ hc i)
  have good {p q} (hp : p ∈ U) (hq : q ∈ U) (hD : Disjoint (X p) (F q)) :
      ∀ e ∈ p.x, e ∈ ban A q.f → e ∈ q.x := by
    intro e he hb
    by_cases hu : e ∈ u
    · exact (h q hq.1).1 hu
    have hX : e ∈ X p := Finset.mem_sdiff.mpr ⟨he, hu⟩
    obtain ⟨i, hi, hA⟩ := mem_iUnion₂.mp hb
    by_cases hi' : i ∈ v
    · exact False.elim (Set.disjoint_left.mp hp.2 hX (mem_biUnion hi' hA))
    exact False.elim (Set.disjoint_left.mp hD hX
      (mem_biUnion (Finset.mem_sdiff.mpr ⟨hi, hi'⟩) hA))
  obtain ⟨p, hp, q, hq, hn, h₁, h₂⟩ := separate huc (hd.mono hU)
    (fun p _ ↦ (p.f \ v).countable_toSet.biUnion fun i _ ↦ hc i) (he.mono hU)
    (x := Pos.x) (n := n) fun p hp ↦
      ⟨fun _ he ↦ (Finset.mem_sdiff.mp he).1, (h p hp.1).2.2⟩
  exact ha _ (ht hp.1) _ (ht hq.1) hn (compatible p q (good hq hp h₂) (good hp hq h₁))

end Pos

end TopologyByExample.OpenProblems.Resolved.GluedHeights
