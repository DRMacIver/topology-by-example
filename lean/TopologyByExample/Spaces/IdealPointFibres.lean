/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRanks
public import TopologyByExample.Spaces.IdealPointOrthogonal

/-!
# Orthogonal sets from pointwise limits of codes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- Test orthogonality one admissible piece at a time. -/
theorem orthogonal_of_pieces {S : Set Index}
    (h : ∀ P : Piece, P.Good RankedIdeal.Valid → {d ∈ S | d.val ∈ P.carrier}.Finite) :
    family.Orthogonal S := by
  rintro A ⟨a, ha, he⟩
  obtain ⟨F, hf, hg, hc⟩ := RankedIdeal.rules.pieces ha
  have hu := hf.biUnion fun P hp ↦ h P (hg P hp)
  refine hu.subset fun d hd ↦ ?_
  obtain ⟨P, hp, hd'⟩ := hc d.val (he d hd.2)
  exact mem_iUnion₂.mpr ⟨P, hp, hd.1, hd'⟩

/-- A support meets each fibre of the coding map in a finite set. -/
theorem orthogonal_fibre (T : Set Label) :
    family.Orthogonal {d | supp d.val = T} := by
  refine orthogonal_of_pieces fun P hp ↦ ?_
  by_cases h : ∃ d : Index, supp d.val = T ∧ d.val ∈ P.carrier
  · obtain ⟨d, hd, hd'⟩ := h
    obtain ⟨K, hk, he⟩ := hp.2 _ (hp.1 _ hd') d.property
    refine (hk.preimage Subtype.val_injective.injOn).subset ?_
    rintro e ⟨(he' : supp e.val = T), h'⟩
    exact he _ h' fun i _ ↦ by simp [RankedSupports.code, he', hd]
  exact (finite_empty (α := Index)).subset fun d hd ↦ (h ⟨d, hd⟩).elim

/-- If all but finitely many codes agree with the limiting code at each coordinate
and the limiting label has low enough rank, the set of labels is orthogonal. -/
theorem orthogonal_limit {S : Set Index} (b : Index)
    (hr : ∀ d ∈ S, rank b.val ≤ rank d.val)
    (hl : ∀ j, {d ∈ S | code d.val j ≠ code b.val j}.Finite) : family.Orthogonal S := by
  refine orthogonal_of_pieces fun P hp ↦ ?_
  by_cases h : ∃ d ∈ S, d.val ∈ P.carrier
  · obtain ⟨d, hd, hd'⟩ := h
    obtain ⟨K, hk, he⟩ := hp.2 _ ((hr d hd).trans_lt (hp.1 _ hd')) b.property
    have hu := hk.biUnion fun j _ ↦ hl j
    refine (hu.union (hk.preimage Subtype.val_injective.injOn)).subset ?_
    rintro e ⟨he', h'⟩
    refine or_iff_not_imp_left.mpr fun hn ↦ he _ h' fun j hj ↦ ?_
    exact by_contra fun hm ↦ hn (mem_iUnion₂.mpr ⟨j, hj, he', hm⟩)
  exact (finite_empty (α := Index)).subset fun d hd ↦ (h ⟨d, hd⟩).elim

/-- Realise countably many finite initial segments by distinct labels. -/
theorem make_rows {ι : Type} [Countable ι] (l : ι → ℕ) :
    ∃ f : ι → Index, Injective f ∧ ∀ i, supp (f i).val = initial (l i) := by
  obtain ⟨B, -⟩ := Block.above ⊥
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat ι
  choose f hr he using fun i ↦ finite_admit (B.high (g i)) (l i) (finite_empty (α := Label))
    (by simp)
  refine ⟨f, fun i j h ↦ hg (B.mono.injective ?_), fun i ↦ by simpa using he i⟩
  exact (hr i).symm.trans ((congrArg (fun x : Index ↦ rank x.val) h).trans (hr j))

end Ranked

end TopologyByExample.IdealPoint
