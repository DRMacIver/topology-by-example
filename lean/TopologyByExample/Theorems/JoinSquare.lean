/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JoinOpen

/-!
# Open square quotients throughout a topology interval

Two continuous independent tests suffice. Every intermediate topology up
to the join of the entire family has the same open square quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FrechetJoin

open OpenProblems.Solutions.OkunevProduct

variable {I G : Type} [AddCommGroup G] [TopologicalSpace G]

/-- Read two tests at once. -/
def readPair (A B : Set I) : Carrier I G →+ G × G :=
  (value (test A)).prod (value (test B))

omit [TopologicalSpace G] in
/-- The two indicated values can always be realised. -/
theorem pair_onto {A B : Set I} (hab : A ≠ B) :
    Surjective (readPair (G := G) A B) := by
  classical
  rintro ⟨a, b⟩
  obtain ⟨l, hl⟩ := interpolate {A, B} (fun C ↦ if C = A then a else b)
  obtain ⟨e, he⟩ := surjective_proj l
  change e.val.1 = l at he
  refine ⟨e, Prod.ext ?_ ?_⟩
  · change test A e.val.1 = a
    rw [he, hl A (by simp)]
    simp
  change test B e.val.1 = b
  rw [he, hl B (by simp)]
  simp [hab.symm]

/-- Every topology coarser than the full join gives an open projection. -/
theorem pair_open {A B : Set I} (hab : A ≠ B) {t : TopologicalSpace (Carrier I G)}
    (ht : joinOn (family G) univ ≤ t) :
    IsOpenMap (readPair (G := G) A B) := by
  classical
  intro O ho
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨e, he, rfl⟩
  obtain ⟨F, _, U, hu, hx⟩ := joined_box (ht O ho) he
  refine mem_of_superset (prod_mem_nhds (hu A) (hu B)) ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  let y (C : Set I) := if C = A then a else if C = B then b else value (test C) e
  have hy (C) (_ : C ∈ F) : y C ∈ U C := by
    by_cases h : C = A
    · simpa [y, h] using ha
    by_cases h' : C = B
    · simpa [y, h', hab.symm] using hb
    simpa [y, h, h'] using mem_of_mem_nhds (hu C)
  obtain ⟨z, hz, hv⟩ := hx y hy {A, B}
  refine ⟨z, hz, Prod.ext ?_ ?_⟩
  · change value (test A) z = a
    simpa [y] using hv A (by simp)
  change value (test B) z = b
  simpa [y, hab.symm] using hv B (by simp)

/-- An interval of topologies with the same open square quotient. -/
theorem pair_quotient {A B : Set I} (hab : A ≠ B) {t : TopologicalSpace (Carrier I G)}
    (ht : joinOn (family G) univ ≤ t) (ha : t ≤ family G A) (hb : t ≤ family G B) :
    Continuous (readPair (G := G) A B) ∧ IsOpenMap (readPair (G := G) A B) ∧
      Surjective (readPair (G := G) A B) := by
  have hc (C : Set I) (h : t ≤ family G C) : Continuous (value (test C) : Carrier I G →+ G) :=
    continuous_iff_le_induced.mpr
      (h.trans (tested_continuous (test C : Letters I G →+ G)).1.le_induced)
  exact ⟨(hc A ha).prodMk (hc B hb), pair_open hab ht, pair_onto hab⟩

/-- The failure of countable o-tightness fills the entire interval. -/
theorem interval_failure (h : ¬CountablyOTight (G × G)) {A B : Set I} (hab : A ≠ B)
    {t : TopologicalSpace (Carrier I G)}
    (ht : joinOn (family G) univ ≤ t) (ha : t ≤ family G A) (hb : t ≤ family G B) :
    ¬CountablyOTight (Carrier I G) := by
  obtain ⟨hc, ho, hs⟩ := pair_quotient hab ht ha hb
  exact fun hn ↦ h (CountablyOTight.image hn hc ho hs)

/-- Every join of two or more members fails countable o-tightness. -/
theorem joined_failure (h : ¬CountablyOTight (G × G)) {S : Set (Set I)} (hs : S.Nontrivial) :
    letI := joinOn (family G) S
    ¬CountablyOTight (Carrier I G) := by
  let := joinOn (family G) S
  obtain ⟨A, ha, B, hb, hab⟩ := hs
  exact interval_failure h hab (le_iInf₂ fun C _ ↦ iInf₂_le C (mem_univ C))
    (iInf₂_le A ha) (iInf₂_le B hb)

end TopologyByExample.FrechetJoin
