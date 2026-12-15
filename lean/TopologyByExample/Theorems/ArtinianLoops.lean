/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.FiniteCovers

/-!
# Fundamental groups of Artinian spaces

In the specialisation preorder every subset of an Artinian space has a
finite cofinal set. For each pair of points of one such set for the whole
space, take a finite cofinal family of common lower bounds. Steps through
these bounds suffice to generate the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every subset of an Artinian space admits a finite cofinal set for the
specialisation preorder. -/
theorem finite_cofinal [ArtinianSpace X] (S : Set X) :
    ∃ F : Set X, F.Finite ∧ F ⊆ S ∧ ∀ x ∈ S, ∃ y : F, y.val ⤳ x := by
  have := alexandrov (X := X)
  obtain ⟨F, hF, hfin, hd⟩ := finite_dense S
  refine ⟨F, hfin, hF, fun x hx ↦ ?_⟩
  have ho : IsOpen {y | y ⤳ x} :=
    isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  obtain ⟨y, hy, h⟩ := mem_closure_iff.mp (hd hx) _ ho specializes_rfl
  exact ⟨⟨y, h⟩, hy⟩

open AlexandrovLoops Path.Homotopic.Quotient

variable {x y z a b q : X}

private theorem step_trans (h : y ⤳ x) (k : z ⤳ y) :
    (step h).trans (step k) = step (k.trans h) := by
  let p := (h.joinedIn (F := {u | u ⤳ x}) h specializes_rfl).symm
  let r := (k.joinedIn (F := {u | u ⤳ y}) k specializes_rfl).symm
  change Path.Homotopic.Quotient.mk (p.somePath.trans r.somePath) = _
  apply AlexandrovLoops.unique
  intro t
  have ht := mem_range_self (f := p.somePath.trans r.somePath) t
  rw [Path.trans_range] at ht
  rcases ht with ⟨s, hs⟩ | ⟨s, hs⟩
  · exact hs ▸ p.somePath_mem s
  exact hs ▸ (show r.somePath s ⤳ y from r.somePath_mem s).trans h

private theorem reverse_access (p : Path.Homotopic.Quotient x a)
    (r : Path.Homotopic.Quotient y a) :
    (p.trans r.symm).symm = r.trans p.symm := by
  have h : (p.trans r.symm).trans (r.trans p.symm) = Path.Homotopic.Quotient.refl x := by
    rw [trans_assoc, ← trans_assoc r.symm, symm_trans, refl_trans, trans_symm]
  rw [← trans_refl (p.trans r.symm).symm, ← h, ← trans_assoc, symm_trans, refl_trans]

private theorem via_bound (h : z ⤳ y) (ha : a ⤳ y) (hb : b ⤳ z) (hq : q ⤳ y)
    (qa : a ⤳ q) (qb : b ⤳ q) (u : Path.Homotopic.Quotient x a)
    (v : Path.Homotopic.Quotient x b) :
    (((u.trans (step ha).symm).trans (step h)).trans (v.trans (step hb).symm).symm) =
      (((u.trans (step qa).symm).trans (step qb)).trans v.symm) := by
  have cancel : (step ha).symm.trans (step hq) = (step qa).symm := by
    rw [← trans_refl (step hq), ← trans_symm (step qa), ← trans_assoc (step hq),
      step_trans, ← trans_assoc, symm_trans, refl_trans]
  rw [reverse_access, ← trans_assoc _ (step hb), trans_assoc _ (step h),
    step_trans, ← step_trans hq qb, ← trans_assoc _ (step hq),
    trans_assoc u (step ha).symm, cancel]

/-- All fundamental groups of an Artinian space are finitely generated. -/
theorem fgFundamentalGroup [ArtinianSpace X] : FinitelyGeneratedFundamentalGroupSpace X := by
  classical
  have := alexandrov (X := X)
  constructor
  intro x
  obtain ⟨P, hfin, -, hP⟩ := finite_cofinal (univ : Set X)
  have : Finite P := hfin
  choose p hp using fun y ↦ hP y (mem_univ y)
  let lower (d : P × P) := {v : X | d.1.val ⤳ v ∧ d.2.val ⤳ v}
  choose Q hq hs hQ using fun d ↦ finite_cofinal (lower d)
  have : ∀ d, Finite (Q d) := hq
  let D := {d : Σ e : P × P, Q e //
    Nonempty (Path.Homotopic.Quotient x d.1.1.val) ∧
    Nonempty (Path.Homotopic.Quotient x d.1.2.val)}
  let t (a : P) (h : Nonempty (Path.Homotopic.Quotient x a.val)) := Classical.choice h
  let f (d : D) : FundamentalGroup X x :=
    let h := hs d.val.1 d.val.2.property
    FundamentalGroup.fromPath
      ((((t _ d.property.1).trans (step h.1).symm).trans (step h.2)).trans (t _ d.property.2).symm)
  let access (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) :
      Nonempty (Path.Homotopic.Quotient x (p y).val) := ⟨(Classical.choice h).trans (step (hp y))⟩
  let s (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) :=
    (t (p y) (access y h)).trans (step (hp y)).symm
  refine Group.fg_iff.mpr ⟨range f, generate s _ ?_, finite_range f⟩
  intro y z hy h
  let e := (p y, p z)
  obtain ⟨q, hqy⟩ := hQ e y ⟨hp y, (hp z).trans h⟩
  have hz : Nonempty (Path.Homotopic.Quotient x z) := ⟨(s y hy).trans (step h)⟩
  have hq' := hs e q.property
  apply Subgroup.subset_closure
  refine ⟨⟨⟨e, q⟩, access y hy, access z hz⟩, ?_⟩
  exact congrArg FundamentalGroup.fromPath
    (via_bound h (hp y) (hp z) hqy hq'.1 hq'.2
      (t _ (access y hy)) (t _ (access z hz))).symm

end TopologyByExample.ArtinianSpace
