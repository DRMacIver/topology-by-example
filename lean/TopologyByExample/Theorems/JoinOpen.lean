/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JoinTests
public import TopologyByExample.Theorems.JoinInterpolation

/-!
# Subfamilies of independent Fréchet topologies

The join remembers exactly the selected tests. Its neighbourhoods allow
arbitrary finite interpolation subject to finitely many open conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FrechetJoin

open OpenProblems.Solutions.OkunevProduct

variable {I G : Type} [AddCommGroup G] [TopologicalSpace G]

/-- Conventional join of a subfamily, in the reverse-inclusion order of topologies. -/
abbrev joinOn {K : Type} (τ : Set I → TopologicalSpace K) (S : Set (Set I)) :=
  ⨅ A ∈ S, τ A

/-- The group of eventually constant sequences of letters. -/
abbrev Carrier (I G : Type) [AddCommGroup G] := ↥(Egrp (Letters I G))

/-- The topology with the additional observation indexed by A. -/
abbrev family (G : Type) [AddCommGroup G] [TopologicalSpace G] (A : Set I) :
    TopologicalSpace (Carrier I G) := tested (test A)

/-- The group laws remain continuous for every subfamily. -/
theorem joined_group [IsTopologicalAddGroup G] (S : Set (Set I)) :
    letI := joinOn (family G) S
    IsTopologicalAddGroup (Carrier I G) :=
  isTopologicalAddGroup_iInf fun A ↦ isTopologicalAddGroup_iInf fun _ ↦
    isTopologicalAddGroup_induced ((value (test A : Letters I G →+ G)).prod terms)

/-- The selected test is continuous. -/
theorem joined_continuous {S : Set (Set I)} {A : Set I} (ha : A ∈ S) :
    letI := joinOn (family G) S
    Continuous (value (test A) : Carrier I G →+ G) := by
  let := joinOn (family G) S
  have h := (tested_continuous (test A : Letters I G →+ G)).1
  have ht : joinOn (family G) S ≤ family G A := iInf₂_le A ha
  exact continuous_iff_le_induced.mpr (ht.trans h.le_induced)

private def observe (S : Set (Set I)) (e : Carrier I G) : (S → G) × (ℕ → Disc (Letters I G)) :=
  (fun A ↦ value (test A.val) e, terms e)

private theorem observe_le (S : Set (Set I)) :
    induced (observe (G := G) S) inferInstance ≤ joinOn (family G) S := by
  let := induced (observe (G := G) S) inferInstance
  apply le_iInf₂
  intro A ha
  have h : Continuous (observe (G := G) S) := continuous_induced_dom
  have hf := (continuous_apply (⟨A, ha⟩ : S)).comp (continuous_fst.comp h)
  have hs := continuous_snd.comp h
  exact (hf.prodMk hs).le_induced

/-- In any open set, finitely many test conditions suffice to guarantee
realisation of every finite selection of prescribed values. -/
theorem joined_box {S : Set (Set I)} {O : Set (Carrier I G)}
    (ho : IsOpen[joinOn (family G) S] O) {e} (he : e ∈ O) :
    ∃ F : Finset (Set I), (↑F : Set (Set I)) ⊆ S ∧
      ∃ U : Set I → Set G, (∀ A, U A ∈ 𝓝 (value (test A) e)) ∧
        ∀ y : Set I → G, (∀ A ∈ F, y A ∈ U A) → ∀ K : Finset (Set I),
          ∃ z ∈ O, ∀ A ∈ K, value (test A) z = y A := by
  classical
  obtain ⟨V, hv, rfl⟩ := observe_le S O ho
  have h := hv.mem_nhds (show observe S e ∈ V from he)
  rw [nhds_prod_eq, mem_prod_iff] at h
  obtain ⟨N, hn, M, hm, hnm⟩ := h
  rw [nhds_pi, mem_pi'] at hn
  obtain ⟨D, U, hu, hD⟩ := hn
  obtain ⟨J, hj⟩ := exists_finset_of_mem_nhds hm
  let F := D.image Subtype.val
  refine ⟨F, ?_, fun A ↦ if ha : A ∈ S then U ⟨A, ha⟩ else univ, ?_, ?_⟩
  · intro A ha
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp ha
    exact a.property
  · intro A
    dsimp only
    split
    · rename_i ha
      exact hu ⟨A, ha⟩
    exact univ_mem
  intro y hy K
  obtain ⟨l, hl⟩ := interpolate (F ∪ K) y
  obtain ⟨z, hz, hz'⟩ := prescribe (terms e) J l
  have ht (A) (ha : A ∈ F ∪ K) : value (test A) z = y A := by
    change test A z.val.1 = _
    rw [hz, hl A ha]
  refine ⟨z, hnm ⟨hD ?_, hj _ hz'⟩, fun A ha ↦ ht A (Finset.mem_union_right _ ha)⟩
  intro a ha
  have haf : a.val ∈ F := Finset.mem_image_of_mem _ ha
  change value (test a.val) z ∈ U a
  rw [ht _ (Finset.mem_union_left _ haf)]
  simpa only [a.property, ↓reduceDIte] using hy a.val haf

/-- No missing test is continuous, even in the join of all the others. -/
theorem joined_iff [T1Space G] [Nontrivial G] {S T : Set (Set I)} :
    joinOn (family G) S ≤ joinOn (family G) T ↔ T ⊆ S := by
  classical
  refine ⟨fun h A ha ↦ ?_, fun h ↦ le_iInf₂ fun B hb ↦ iInf₂_le B (h hb)⟩
  by_contra hn
  obtain ⟨b, hb⟩ := exists_ne (0 : G)
  let f : Carrier I G →+ G := value (test A)
  let := joinOn (family G) T
  have ho := h _ ((isClosed_singleton (x := b)).isOpen_compl.preimage
    (joined_continuous (G := G) ha))
  obtain ⟨F, hF, U, hu, hx⟩ := joined_box ho (e := 0) (by simp [hb.symm])
  let y (C : Set I) := if C = A then b else (0 : G)
  have hy (C) (hc : C ∈ F) : y C ∈ U C := by
    have hne : C ≠ A := fun e ↦ hn (e ▸ hF hc)
    simpa [y, hne] using mem_of_mem_nhds (hu C)
  obtain ⟨z, hz, hza⟩ := hx y hy {A}
  exact hz (show f z = b by simpa [y] using hza A (by simp))

end TopologyByExample.FrechetJoin
