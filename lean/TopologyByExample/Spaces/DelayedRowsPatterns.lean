/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DelayedRowsLimits
public import TopologyByExample.Spaces.DiamondRowsPatterns

/-!
# Realizing all finite patterns above a support bound

Thin the family first, then choose an approximation ordinal δ.
Wait for the schedule to request the whole family of tuples below δ.
Only now pick a tuple for which each entry has support below δ or
extending past the registration stage. The resulting truncated limits
verify that some admissible sample was available at that stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DelayedRows

open Tsaban DiamondRows

/-- Each uncountable disjoint family has a countable subfamily realizing
all finite patterns on rows not supported below a fixed ordinal. -/
def Eventual (X : Set Cantor) : Prop :=
  ∀ ⦃m : ℕ⦄, 0 < m → ∀ F : Set (Fin m → Ω), (¬ F.Countable) →
    (∀ s ∈ F, Function.Injective s) → PairwiseDisjointTuples F →
    ∃ a : Ω, ∃ G ⊆ F, G.Countable ∧
      ∀ A ⊆ X \ PowBelow a, A.Finite → ∀ u : Cantor → Fin m → Bool,
        ∃ s ∈ G, ∀ y ∈ A, y ∈ cyl (u y) s

namespace Construction

variable (C : Construction)

/-- A test realized anywhere in the recursion provides a countable selection
from that stage's family. -/
theorem covers {a : Ω} {T : Test} (ht : (C.blocks a).test = some T) :
    ∃ G ⊆ C.cofinal.schedule.tuples a T.m, G.Countable ∧
      ∀ A ⊆ range C.x \ PowBelow a, A.Finite → ∀ u : Cantor → Fin T.m → Bool,
        ∃ s ∈ G, ∀ y ∈ A, y ∈ cyl (u y) s := by
  obtain ⟨-, hs, v, -, hv, -⟩ := (C.legal a).valid T ht
  refine ⟨T.family, hs, hv ▸ countable_range _, ?_⟩
  intro A hA hf u
  obtain ⟨s, hm, hp⟩ := (C.full ht A hA hf u).nonempty
  exact ⟨s, hm, hp⟩

/-- The eventual pattern property holds without any prediction assumption
on the schedule. -/
theorem eventual : Eventual (range C.x) := by
  intro m hm F hu hi hd
  obtain ⟨S, hs, hS, c, hc⟩ := thin_supports hu (fun t i ↦ C.x (t i))
  obtain ⟨δ, hδ, hp⟩ := exists_approx_ordinal hm F C.x C.toRun.small c
  obtain ⟨a, ha, he, hg⟩ := C.cofinal.tuples F δ
  obtain ⟨t, ht, hn⟩ := not_subset.mp (fun hh ↦
    hS (((countable_below m δ).union (hc a)).mono hh))
  have late (i) (h : C.x (t i) ∈ PowBelow a) : C.x (t i) ∈ PowBelow δ := by
    apply below_mono hδ.le
    exact Classical.byContradiction fun h' ↦ hn (Or.inr ⟨ht, i, h, h'⟩)
  obtain ⟨v, hv, hF, hv'⟩ := hp t (hs ht) (fun h ↦ hn (Or.inl h))
  have hvF : range v ⊆ F := range_subset_iff.mpr fun n ↦ (hF n).1
  let T : Test := ⟨m, hm, range v, fun s h ↦ hi s (hvF h), hd.mono hvF,
    infinite_range_of_injective hv⟩
  let j (n : ℕ) : Fin m := if h : n < m then ⟨n, h⟩ else ⟨0, hm⟩
  let u (n : ℕ) := trunc δ (C.x (t (j n)))
  have hsample : Sample C.cofinal.schedule C.labels C.blocks a u T := by
    refine ⟨he, ?_, v, hv, rfl, ?_⟩
    · change range v ⊆ C.cofinal.schedule.tuples a m
      rw [hg]
      exact range_subset_iff.mpr hF
    intro i
    have hj : j i.val = i := dite_eq_left i.isLt
    change Tendsto _ atTop (𝓝 (trunc δ (C.x (t (j i.val)))))
    rw [hj]
    exact hv' i
  obtain ⟨P, hP⟩ := (C.legal a).active u T
    (C.admits_trunc ha (q := t ∘ j) fun n ↦ late (j n)) hsample
  have hsize := ((C.legal a).valid P hP).1.symm.trans he
  have H := C.covers hP
  rw [hsize, hg] at H
  obtain ⟨G, hG, hGc, h⟩ := H
  exact ⟨a, G, fun _ h ↦ (hG h).1, hGc, h⟩

end Construction

end TopologyByExample.DelayedRows
