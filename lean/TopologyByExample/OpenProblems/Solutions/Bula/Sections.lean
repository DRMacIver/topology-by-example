/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bula.Assembly
public import TopologyByExample.OpenProblems.Solutions.Bula.Stage

/-!
# Two disjoint closed sections for an open map

This is the crowded metrizable case of the Buła property theorem of V. Gutev and
V. Valov, *Open maps having the Bula property*, Fund. Math. 205 (2009), Theorem 1.1.
Repeated finite splitting produces open covers with compatible choices over the fibers.
Applying property C to this sequence gives two disjoint closed sections.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem layers [T4Space X] [ParacompactSpace Y] [RegularSpace Y] (hf : IsOpenMap f)
    (hs : Function.Surjective f) (hc : CrowdedFibers f) :
    ∃ L : ℕ → Layer X Y, ∀ n, Good f L n := by
  classical
  obtain ⟨V,hV,hcov,hfin,_⟩ := precise_refinement (fun _ : Y ↦ (univ : Set Y))
    (fun _ ↦ isOpen_univ) (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y,mem_univ _⟩)
  let blank : Layer X Y := ⟨V,fun _ _ ↦ ∅,hV,hcov,hfin,fun _ _ ↦ isOpen_empty,by simp⟩
  have hz : Good f (fun _ ↦ blank) 0 := by
    intro T ht _ y _ _
    obtain ⟨x,hx⟩ := hs y
    exact ⟨x,hx,fun p hp ↦ (Nat.not_lt_zero _ (ht p hp)).elim⟩
  let S (n : ℕ) := {L : ℕ → Layer X Y // Good f L n}
  choose next hkeep hgood using fun n (v : S n) ↦ extend hf hc v.val n v.property
  let seq : (n : ℕ) → S n := Nat.rec (⟨_,hz⟩ : S 0)
    (fun n v ↦ ⟨next n v,hgood n v⟩)
  let L (i : ℕ) := (seq (i+1)).val i
  have he (i k : ℕ) (hk : i+1 ≤ k) : (seq k).val i = L i := by
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (hkeep k (seq k) i hk).trans ih
  refine ⟨L,?_⟩
  intro n T ht hi y hy c
  obtain ⟨x,hx,hsx⟩ := (seq n).property T ht hi y
    (fun p hp ↦ (he p.1 n (ht p hp)).symm ▸ hy p hp) c
  exact ⟨x,hx,fun p hp ↦ he p.1 n (ht p hp) ▸ hsx p hp⟩

/-- Two disjoint closed sets map onto the base of an open surjection between metrizable
spaces if the base is a C-space and each fiber has no isolated point. -/
theorem sections [MetrizableSpace X] [MetrizableSpace Y] (hcY : Opit2Ch57To70.IsCSpace Y)
    (hf : Continuous f) (ho : IsOpenMap f) (hs : Function.Surjective f) (hc : CrowdedFibers f) :
    ∃ F H : Set X, IsClosed F ∧ IsClosed H ∧ Disjoint F H ∧ f '' F = univ ∧ f '' H = univ := by
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  obtain ⟨L,hL⟩ := layers ho hs hc
  exact assemble hf hcY L hL

end TopologyByExample.OpenProblems.Solutions.Bula
