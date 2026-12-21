/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Space
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Eberlein compactifications of spaces with ladders of cones

The one-point compactification of a space from `LadderCones.Space` is
completely normal, and has a nonparacompact subspace. If the cones on each level are point-finite,
then the compactification is an Eberlein compactum. The proofs are adapted from
`TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Compact`, written by Codex.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample.LadderCones

variable {A I : Type} {G : LSys A I}

namespace Sp

/-- Index set for the separating family. -/
abbrev Index (G : LSys A I) := A ⊕ (I × G.Label)

/-- Use the full tail of each tip and every cone in each level. -/
noncomputable def patch (G : LSys A I) : Index G → Set (Sp G)
  | .inl a => tail G a 0
  | .inr (n, w) => node n '' (G.L n).cone w

theorem patch_open : ∀ i, IsOpen (patch G i)
  | .inl _ => tail_open _ _
  | .inr (n, w) => node_open n _ ((G.L n).clopen w).isOpen

theorem patch_compact : ∀ i, IsCompact (patch G i)
  | .inl _ => tail_compact _ _
  | .inr (n, w) => ((G.L n).clopen w).isClosed.isCompact.image (node_cont _)

theorem node_root (n : I) (x : (G.L n).Pt) :
    node n x ∈ patch G (.inr (n, (G.L n).base)) :=
  ⟨x, (G.L n).root.symm ▸ mem_univ x, rfl⟩

theorem patch_cover : ∀ z : Sp G, ∃ i, z ∈ patch G i
  | tip a => ⟨.inl a, rfl⟩
  | node n x => ⟨_, node_root n x⟩

theorem patch_separates (x y : Sp G) (h : ∀ i, x ∈ patch G i ↔ y ∈ patch G i) :
    x = y := by
  rcases x with a | ⟨n, x⟩
  · rcases y with b | ⟨n, y⟩
    · exact congrArg tip ((tip_mem _ _ _).1 ((h (.inl b)).2 rfl))
    · obtain ⟨_, -, he⟩ := (h _).2 (node_root n y)
      cases he
  · obtain ⟨z, -, rfl⟩ := (h _).1 (node_root n x)
    refine congrArg (node n) ((G.L n).separates x z fun w ↦ ?_)
    have he := h (.inr (n, w))
    exact (node_inj n).mem_set_image.symm.trans (he.trans (node_inj n).mem_set_image)

theorem finite_tips (n : I) (x : (G.L n).Pt) (hf : {w | x ∈ (G.L n).cone w}.Finite) :
    {a | node n x ∈ tail G a 0}.Finite := by
  refine Set.Finite.of_finite_image (f := fun a ↦ G.word a n)
    (hf.subset ?_) ((G.inj n).mono fun _ h ↦ h.2.1)
  rintro _ ⟨a, ha, rfl⟩
  exact ha.2.2

theorem patch_tip (a : A) : {i | tip a ∈ patch G i}.Finite := by
  refine (finite_singleton (Sum.inl a : Index G)).subset ?_
  rintro (b | ⟨m, w⟩) h
  · exact congrArg Sum.inl ((tip_mem (G := G) b a 0).1 h).symm
  · obtain ⟨_, -, he⟩ := h
    cases he

theorem patch_node (n : I) (x : (G.L n).Pt) : {i | node n x ∈ patch G i} ⊆
    Sum.inl '' {a | node n x ∈ tail G a 0} ∪
      (fun w ↦ Sum.inr (n, w)) '' {w | x ∈ (G.L n).cone w} := by
  rintro (a | ⟨m, w⟩) h
  · exact Or.inl ⟨a, h, rfl⟩
  · obtain ⟨y, hy, he⟩ := h
    cases he
    exact Or.inr ⟨w, hy, rfl⟩

theorem patch_finite (hf : ∀ n x, {w | x ∈ (G.L n).cone w}.Finite) (x : Sp G) :
    {i | x ∈ patch G i}.Finite := by
  rcases x with a | ⟨n, x⟩
  · exact patch_tip a
  · exact (((finite_tips n x (hf n x)).image Sum.inl).union
      ((hf n x).image (fun w ↦ Sum.inr (n, w)))).subset (patch_node n x)

end Sp

open Sp

/-- The same patches in the compactification. -/
noncomputable def clopens (G : LSys A I) (i : Index G) : Set (OnePoint (Sp G)) :=
  (↑) '' patch G i

theorem clopens_isClopen (i : Index G) : IsClopen (clopens G i) :=
  ⟨((patch_compact i).image isOpenEmbedding_coe.continuous).isClosed,
    isOpenEmbedding_coe.isOpenMap _ (patch_open _)⟩

theorem clopens_mem (x : Sp G) (i : Index G) : ↑x ∈ clopens G i ↔ x ∈ patch G i :=
  OnePoint.coe_injective.mem_set_image

theorem infty_notMem (i : Index G) : ∞ ∉ clopens G i := by
  rintro ⟨x, -, h⟩
  exact coe_ne_infty x h

theorem clopens_separate (x y : OnePoint (Sp G))
    (h : ∀ i, x ∈ clopens G i ↔ y ∈ clopens G i) : x = y := by
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe y =>
      obtain ⟨i, hi⟩ := patch_cover y
      exact (infty_notMem i ((h i).2 ((clopens_mem _ _).2 hi))).elim
  | coe x =>
    induction y using OnePoint.rec with
    | infty =>
      obtain ⟨i, hi⟩ := patch_cover x
      exact (infty_notMem i ((h i).1 ((clopens_mem _ _).2 hi))).elim
    | coe y =>
      exact congrArg ((↑) : Sp G → OnePoint (Sp G)) (patch_separates x y fun i ↦
        (clopens_mem _ _).symm.trans ((h i).trans (clopens_mem _ _)))

theorem clopens_finite (hf : ∀ n x, {w | x ∈ (G.L n).cone w}.Finite)
    (x : OnePoint (Sp G)) : {i | x ∈ clopens G i}.Finite := by
  induction x using OnePoint.rec with
  | infty => exact finite_empty.subset fun i h ↦ (infty_notMem i h).elim
  | coe x => exact (patch_finite hf x).subset fun i h ↦ (clopens_mem _ _).1 h

/-- Embed the compactification by the indicators of its clopen sets. -/
theorem embed (G : LSys A I) :
    ∃ e : OnePoint (Sp G) → Index G → ℝ, IsEmbedding e ∧
      ∀ x, {i | e x i ≠ 0} ⊆ {i | x ∈ clopens G i} := by
  classical
  let e := fun (x : OnePoint (Sp G)) (i : Index G) ↦
    (clopens G i).indicator (fun _ ↦ (1 : ℝ)) x
  have hc : Continuous e :=
    continuous_pi fun i ↦ (clopens_isClopen i).continuous_indicator continuous_const
  have hm (x : OnePoint (Sp G)) (i : Index G) : e x i ≠ 0 ↔ x ∈ clopens G i := by
    by_cases h : x ∈ clopens G i <;> simp [e, h]
  refine ⟨e, (hc.isClosedEmbedding ?_).isEmbedding, fun x i h ↦ (hm x i).1 h⟩
  intro x y he
  refine clopens_separate x y fun i ↦ ?_
  rw [← hm, ← hm, he]

/-- Point-finite levels give an Eberlein compactification. -/
theorem eberlein (G : LSys A I) (h : ∀ n x, {w | x ∈ (G.L n).cone w}.Finite) :
    EberleinCompactSpace (OnePoint (Sp G)) := by
  obtain ⟨e, he, hs⟩ := embed G
  refine ⟨inferInstance, inferInstance, Index G, e, he, fun x ε hε ↦ ?_⟩
  refine ((clopens_finite h x).subset (hs x)).subset fun i hi heq ↦ ?_
  exact hε.not_ge (by simpa only [heq, abs_zero] using (show ε ≤ |e x i| from hi))

/-- The compactification is completely normal. -/
theorem completelyNormal (G : LSys A I) : CompletelyNormalSpace (OnePoint (Sp G)) :=
  completelyNormalSpace_onePoint

/-- The open copy of the original space rules out hereditary paracompactness. -/
theorem not_hereditarilyParacompact (G : LSys A I) :
    ¬ HereditarilyParacompactSpace (OnePoint (Sp G)) := by
  intro h
  have e := (isOpenEmbedding_coe (X := Sp G)).isEmbedding.toHomeomorph
  exact not_paracompact ((Homeomorph.paracompactSpace_iff e).mpr (h.out _))

end TopologyByExample.LadderCones
