/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.LeafBundle001

/-!
# Loops in compact coherent Alexandrov spaces

Choose finitely many principal upper sets covering the space. Coherence
gives finite covers of their intersections by principal upper sets as
well. The corresponding two sets of generators suffice to describe the
loops associated to all upwards steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlexandrovLoops

variable {X : Type*} [TopologicalSpace X]

private theorem finite_lower [AlexandrovDiscrete X] (S : Set X) (hs : IsCompact S) :
    ∃ F : Set X, F.Finite ∧ F ⊆ S ∧ ∀ x ∈ S, ∃ y : F, x ⤳ y.val := by
  let U := fun y : X ↦ {x | x ⤳ y}
  have ho (y) : IsOpen (U y) := isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  obtain ⟨F, hf, hfin, hcov⟩ := hs.elim_finite_subcover_image (c := U) (fun y _ ↦ ho y)
    (fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, specializes_rfl⟩)
  refine ⟨F, hfin, hf, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hx)
  exact ⟨⟨y, hy⟩, hxy⟩

open Path.Homotopic.Quotient

variable {x y z a b q : X}

private theorem reverse_step (p : Path.Homotopic.Quotient x y)
    (r : Path.Homotopic.Quotient y z) :
    (p.trans r).symm = r.symm.trans p.symm := by
  have h : (p.trans r).trans (r.symm.trans p.symm) = Path.Homotopic.Quotient.refl x := by
    rw [trans_assoc, ← trans_assoc r, trans_symm, refl_trans, trans_symm]
  rw [← trans_refl (p.trans r).symm, ← h, ← trans_assoc, symm_trans, refl_trans]

private theorem via_lower (h : z ⤳ y) (ha : y ⤳ a) (hb : z ⤳ b) (hq : z ⤳ q)
    (qa : q ⤳ a) (qb : q ⤳ b) (u : Path.Homotopic.Quotient x a)
    (v : Path.Homotopic.Quotient x b) :
    (((u.trans (step ha)).trans (step h)).trans (v.trans (step hb)).symm) =
      (((u.trans (step qa)).trans (step qb).symm).trans v.symm) := by
  rw [trans_assoc u (step ha), ArtinianSpace.step_trans,
    ← ArtinianSpace.step_trans qa hq, ← ArtinianSpace.step_trans qb hq,
    ← trans_assoc u, ← trans_assoc v, reverse_step, trans_assoc _ (step hq),
    ← trans_assoc (step hq), trans_symm, refl_trans, reverse_step, ← trans_assoc]

private theorem upper_compact [CoherentSpace X] (a b : X) :
    IsCompact {v : X | v ⤳ a ∧ v ⤳ b} := by
  have eq (y : X) : saturation {y} = {v | v ⤳ y} := by
    rw [saturation_singleton_eq]
    exact Set.ext fun _ ↦ specLE_iff_specializes
  have h := CoherentSpace.isCompact_inter _ _ (isCompact_saturation_singleton a)
    (isSaturated_saturation _) (isCompact_saturation_singleton b) (isSaturated_saturation _)
  rw [eq, eq] at h
  exact h

/-- Fundamental groups are finitely generated in compact coherent
Alexandrov spaces. -/
theorem fg_of_compact_coherent [CompactSpace X] [CoherentSpace X] [AlexandrovDiscrete X] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  classical
  constructor
  intro x
  obtain ⟨P, hfin, -, hP⟩ := finite_lower (univ : Set X) isCompact_univ
  have : Finite P := hfin
  choose p hp using fun y ↦ hP y (mem_univ y)
  choose Q hq hs hQ using fun d : P × P ↦ finite_lower _ (upper_compact d.1.val d.2.val)
  have : ∀ d, Finite (Q d) := hq
  let D := {d : Σ e : P × P, Q e //
    Nonempty (Path.Homotopic.Quotient x d.1.1.val) ∧
    Nonempty (Path.Homotopic.Quotient x d.1.2.val)}
  let t (a : P) (h : Nonempty (Path.Homotopic.Quotient x a.val)) := Classical.choice h
  let f (d : D) : FundamentalGroup X x :=
    let h := hs d.val.1 d.val.2.property
    FundamentalGroup.fromPath
      ((((t _ d.property.1).trans (step h.1)).trans (step h.2).symm).trans (t _ d.property.2).symm)
  let access (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) :
      Nonempty (Path.Homotopic.Quotient x (p y).val) :=
    ⟨(Classical.choice h).trans (step (hp y)).symm⟩
  let s (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) :=
    (t (p y) (access y h)).trans (step (hp y))
  refine Group.fg_iff.mpr ⟨range f, generate s _ ?_, finite_range f⟩
  intro y z hy h
  let e := (p y, p z)
  obtain ⟨q, hqz⟩ := hQ e z ⟨h.trans (hp y), hp z⟩
  have hz : Nonempty (Path.Homotopic.Quotient x z) := ⟨(s y hy).trans (step h)⟩
  have hq' := hs e q.property
  apply Subgroup.subset_closure
  refine ⟨⟨⟨e, q⟩, access y hy, access z hz⟩, ?_⟩
  exact congrArg FundamentalGroup.fromPath
    (via_lower h (hp y) (hp z) hqz hq'.1 hq'.2
      (t _ (access y hy)) (t _ (access z hz))).symm

end TopologyByExample.AlexandrovLoops
