/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Solutions.TbeOp2252.Refinement

/-!
# TBE-OP-2252: a nearly metacompact countably compact Hausdorff space that is not compact

We disprove `QagtPartQ2.TartirNearlyMetacompactCountablyCompactIsCompact`. Let `J = 2^ℝ` and
`K = 2^J × J`, a compact Hausdorff space, and let `A ⊆ K` be the set of points whose first
coordinate is constantly `1` and whose second coordinate has countable support. Refine the
topology of `K` by declaring `A` closed (`Adjoined`). The refinement is Hausdorff; it is
countably compact because `A` is countably compact and every open cover covers `K \ A` by
finitely many members; it is not compact because `A` is not closed in `K`. The points whose first
coordinate has finite support form a dense set on which the refinement obtained by cutting each
member through the coordinate indexed by a point of `A` is point-finite.

The space is Hausdorff but not regular, which the question as stated allows; for regular spaces
the answer is yes by an elementary argument (a refinement point-finite on a dense set has a finite
subfamily covering that dense set). The construction was proposed by OpenAI's Codex; no published
source recording this answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2252

private abbrev Cube (I : Type) := I → Fin 2
private abbrev J := Cube ℝ
private abbrev K := Cube J × J
private abbrev ones (I : Type) : Cube I := fun _ => 1
private abbrev supp {I : Type} (v : Cube I) : Set I := {i | v i ≠ 0}
private abbrev A : Set K := {x | x.1 = ones J ∧ (supp x.2).Countable}
private abbrev X := Adjoined A
private abbrev D : Set X := {x | (supp x.val.1).Finite}

private theorem dense_finite_support (I : Type) : Dense {v : Cube I | (supp v).Finite} := by
  classical
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ => ?_
  obtain ⟨_, ⟨V, F, _, rfl⟩, hxF, hFU⟩ :=
    (isTopologicalBasis_pi fun _ : I => isTopologicalBasis_opens).exists_subset_of_mem_open hx hU
  let y : Cube I := fun i => if i ∈ F then x i else 0
  refine ⟨y, hFU (fun i hi => ?_), F.finite_toSet.subset fun i hi => ?_⟩
  · change i ∈ F at hi
    simpa [y, hi] using hxF i hi
  · by_contra h
    change i ∉ F at h
    exact hi (ite_eq_right h)

private theorem countablyCompact_A : IsCountablyCompact A := by
  refine IsCountablyCompact.of_seq_clusterPt fun u hu => ?_
  let B := ⋃ n ∈ {n | u n ∈ A}, supp (u n).2
  have hB : B.Countable := (to_countable _).biUnion fun n hn => hn.2
  let C : Set J := ⋂ i ∈ Bᶜ, (Function.eval i) ⁻¹' {0}
  have hC : IsClosed C :=
    isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_singleton.preimage (continuous_apply i)
  have hcompact : IsCompact ({ones J} ×ˢ C) := isCompact_singleton.prod hC.isCompact
  have hsub : {ones J} ×ˢ C ⊆ A := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    refine ⟨ha, hB.mono fun i hi => ?_⟩
    by_contra hiB
    exact hi (mem_iInter₂.mp hb i hiB)
  obtain ⟨p, hp, hpu⟩ := hcompact.isCountablyCompact.seq_clusterPt u (hu.mono fun n hn => by
    refine ⟨hn.1, mem_iInter₂.mpr fun i hi => ?_⟩
    change (u n).2 i = 0
    by_contra h
    exact hi (mem_iUnion₂.mpr ⟨n, hn, h⟩))
  exact ⟨p, hsub hp, hpu⟩

private theorem not_closed_A : ¬IsClosed A := by
  intro h
  let f (b : J) : K := (ones J, b)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  have hd : Dense (f ⁻¹' A) := (dense_finite_support ℝ).mono (by
    intro b hb
    exact ⟨rfl, Set.Finite.countable hb⟩)
  have hh : ones ℝ ∈ f ⁻¹' A := (h.preimage hf).closure_subset (hd _)
  have hu : (supp (ones ℝ)) = univ := by ext i; simp [supp, ones]
  exact not_countable_univ (α := ℝ) (hu ▸ hh.2)

private theorem dense_D : Dense D := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨x, hx⟩
  obtain ⟨V, hV, hxV, hVU⟩ := hU x hx
  obtain ⟨V₁, V₂, ho₁, _, hx₁, hx₂, hsub⟩ := isOpen_prod_iff.mp hV _ _ hxV
  obtain ⟨b, hb, hbf⟩ := dense_iff_inter_open.mp (dense_finite_support J) V₁ ho₁ ⟨_, hx₁⟩
  have hne : b ≠ ones J := by
    rintro rfl
    have hu : supp (ones J) = univ := by ext j; simp [supp, ones]
    change (supp (ones J)).Finite at hbf
    exact infinite_univ (hu ▸ hbf)
  let y : X := ⟨(b, x.val.2)⟩
  exact ⟨y, hVU y (hsub ⟨hb, hx₂⟩) (.inr fun ha => hne ha.1), hbf⟩

private theorem nearlyOn : IsNearlyMetacompactOn X D := by
  classical
  refine ⟨dense_D, fun U hU hcover => ?_⟩
  have hfull : ∀ x : X, ∃ u : U, x ∈ u.val := by
    intro x
    obtain ⟨u, hu, hxu⟩ := sUnion_eq_univ_iff.mp hcover x
    exact ⟨⟨u, hu⟩, hxu⟩
  obtain ⟨s, hs⟩ := Adjoined.outside_finite_cover (fun u : U => u.val)
    (fun u => hU u u.property) hfull
  choose c hc using hfull
  let p (j : J) : X := ⟨(ones J, j)⟩
  let V (j : J) : Set X := (c (p j)).val ∩ {x | x.val.1 j = 1}
  have ho (j : J) : IsOpen (V j) := by
    have hbit : IsOpen ({1} : Set (Fin 2)) := isOpen_discrete _
    apply (hU _ (c (p j)).property).inter
    change IsOpen ((fun x : X => x.val.1 j) ⁻¹' {1})
    exact hbit.preimage ((continuous_apply j).comp (continuous_fst.comp Adjoined.continuous_val))
  let T := Subtype.val '' (s : Set U)
  refine ⟨T ∪ range V, ?_, ?_, ?_⟩
  · rintro Z (⟨u, _, rfl⟩ | ⟨j, rfl⟩)
    · exact ⟨hU _ u.property, u, u.property, Subset.rfl⟩
    · exact ⟨ho j, c (p j), (c (p j)).property, inter_subset_left⟩
  · apply sUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x.val ∈ A
    · have he : p x.val.2 = x := by cases x with | mk x => cases x; simp_all [p, A]
      exact ⟨V x.val.2, .inr (mem_range_self _), he ▸ hc (p x.val.2), by simp [hx.1]⟩
    · obtain ⟨u, hu, hxU⟩ := hs x hx
      exact ⟨u.val, .inl ⟨u, hu, rfl⟩, hxU⟩
  · intro x hx
    apply ((s.finite_toSet.image Subtype.val).union (hx.image V)).subset
    rintro Z ⟨hZ, hxZ⟩
    rcases hZ with h | ⟨j, rfl⟩
    · exact .inl h
    · have hj : x.val.1 j = 1 := hxZ.2
      exact .inr ⟨j, by change x.val.1 j ≠ 0; rw [hj]; decide, rfl⟩

private theorem nearly : IsNearlyMetacompact X := fun U hU hcover => by
  obtain ⟨V, hV, hcov, hfin⟩ := nearlyOn.2 U hU hcover
  exact ⟨D, V, nearlyOn.1, hV, hcov, hfin⟩

/-- There is a countably compact Hausdorff space, nearly metacompact on a fixed dense set, that is
not compact. -/
theorem exists_nearlyMetacompactOn_not_compactSpace :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CountablyCompactSpace Y ∧
      (∃ E : Set Y, IsNearlyMetacompactOn Y E) ∧ ¬ CompactSpace Y :=
  ⟨X, inferInstance, inferInstance, Adjoined.countablyCompactSpace countablyCompact_A,
    ⟨D, nearlyOn⟩, Adjoined.not_compactSpace not_closed_A⟩

/-- Tartir's compactness implication fails for a Hausdorff refinement of a product of cubes. -/
theorem disproved : ¬ TartirNearlyMetacompactCountablyCompactIsCompact := by
  intro h
  exact Adjoined.not_compactSpace not_closed_A
    (h X inferInstance (Adjoined.countablyCompactSpace countablyCompact_A) nearly)

end TopologyByExample.OpenProblems.Solutions.TbeOp2252
