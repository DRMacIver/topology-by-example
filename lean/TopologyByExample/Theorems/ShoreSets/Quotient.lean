/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Folds
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.TinyBundle020
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.ProjIcc

/-!
# A compact metrizable quotient of a family of intervals

All the left endpoints are identified. Each arm has at most one reflection on
a closed subinterval, with radius depending on the index. The graph of this
equivalence relation is closed, so the quotient is compact and metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A closed equivalence relation on a second-countable compact Hausdorff space
has metrizable quotient. -/
theorem metrizable_quotient_of_closed_graph {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SecondCountableTopology X] (r : Setoid X)
    (hr : IsClosed {p : X × X | r p.1 p.2}) : MetrizableSpace (Quotient r) := by
  let q := Quotient.mk r
  have hs : Surjective q := Quotient.mk_surjective
  have hq : IsClosedMap q := by
    intro K hK
    change IsClosed (Quotient.mk r '' K)
    apply isQuotientMap_quotient_mk'.isClosed_preimage.mp
    have he : q ⁻¹' (q '' K) = Prod.snd '' ((Prod.fst ⁻¹' K) ∩ {p : X × X | r p.1 p.2}) := by
      ext t
      constructor
      · rintro ⟨x, hx, hxt⟩
        exact ⟨(x, t), ⟨hx, Quotient.exact hxt⟩, rfl⟩
      · rintro ⟨⟨x, y⟩, ⟨hx, hxy⟩, rfl⟩
        exact ⟨x, hx, Quotient.sound hxy⟩
    change IsClosed (q ⁻¹' (q '' K))
    rw [he]
    exact (((hK.preimage continuous_fst).inter hr).isCompact.image continuous_snd).isClosed
  have : T1Space (Quotient r) := by
    refine ⟨fun z ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hs z
    simpa only [image_singleton] using hq {x} isClosed_singleton
  have : NormalSpace (Quotient r) :=
    normalSpace_of_closed_continuous_surjective continuous_quotient_mk' hq hs
  have : T4Space (Quotient r) := ⟨⟩
  have : SecondCountableTopology (Quotient r) :=
    secondCountable_of_compact_surjection continuous_quotient_mk' hs
  exact metrizableSpace_of_t3_secondCountable _

namespace ShoreSets

/-- Each arm starts at zero and ends at four. -/
abbrev Parameter := Icc (0 : ℝ) 4

/-- Before identification the space is a product of Cantor space and a closed interval. -/
abbrev Domain := Index × ↥Parameter

/-- Both parameters of a reflection are strictly between the root and the tip. -/
theorem Reflected.bounds {s : Index} {t u : ℝ} (h : Reflected s t u) :
    1 / 2 ≤ t ∧ t ≤ 7 / 2 := by
  obtain ⟨b, -, hb⟩ := h
  obtain ⟨h₁, h₂⟩ := abs_le.mp hb.1
  obtain ⟨h₃, h₄⟩ := level_bounds b
  constructor <;> linarith

/-- Identify the roots and the prescribed opposite pairs on each arm. -/
def Rel (p q : Domain) : Prop :=
  ((p.2 : ℝ) = 0 ∧ (q.2 : ℝ) = 0) ∨
  p.1 = q.1 ∧ ((p.2 : ℝ) = q.2 ∨ Reflected p.1 p.2 q.2)

/-- Only roots are identified with roots. -/
theorem Rel.zero {p q : Domain} (h : Rel p q) (hp : (p.2 : ℝ) = 0) : (q.2 : ℝ) = 0 := by
  rcases h with h | ⟨-, he | hr⟩
  · exact h.2
  · exact he.symm.trans hp
  · linarith [hr.bounds.1]

/-- The identifications are symmetric. -/
theorem Rel.symm {p q : Domain} (h : Rel p q) : Rel q p := by
  rcases h with h | ⟨he, ht | hr⟩
  · exact Or.inl h.symm
  · exact Or.inr ⟨he.symm, Or.inl ht.symm⟩
  · exact Or.inr ⟨he.symm, Or.inr (he ▸ hr.symm)⟩

/-- No equivalence closure adds extra identifications. -/
theorem Rel.trans {p q w : Domain} (h : Rel p q) (k : Rel q w) : Rel p w := by
  rcases h with h | ⟨hp, ht⟩
  · exact Or.inl ⟨h.1, k.zero h.2⟩
  rcases k with k | ⟨hq, hu⟩
  · exact Or.inl ⟨(Rel.symm (Or.inr ⟨hp, ht⟩) : Rel q p).zero k.1, k.2⟩
  refine Or.inr ⟨hp.trans hq, ?_⟩
  obtain ⟨c, r, -, -, -, -, he⟩ := exists_fold p.1
  rw [← hp] at hu
  rw [he] at ht hu ⊢
  rcases ht with ht | ⟨ht, hd⟩
  · rw [ht]
    exact hu
  rcases hu with hu | ⟨hu, -⟩
  · exact Or.inr ⟨by linarith, hd⟩
  · exact Or.inl (by linarith)

/-- The equivalence relation on the parameter space. -/
def relation : Setoid Domain where
  r := Rel
  iseqv := ⟨fun _ ↦ Or.inr ⟨rfl, Or.inl rfl⟩, fun h ↦ Rel.symm h, fun h k ↦ Rel.trans h k⟩

/-- The graph is closed despite the jumps in the lengths of the folds. -/
theorem isClosed_relation : IsClosed {p : Domain × Domain | relation p.1 p.2} := by
  change IsClosed {p : Domain × Domain | Rel p.1 p.2}
  simp only [Rel, Reflected, ofPred_or, ofPred_and, ofPred_exists]
  refine IsClosed.union (IsClosed.inter (isClosed_eq ?_ ?_) (isClosed_eq ?_ ?_))
    (IsClosed.inter (isClosed_eq ?_ ?_) (IsClosed.union (isClosed_eq ?_ ?_)
      (isClosed_iUnion_of_finite fun b ↦
        IsClosed.inter (isClosed_eq ?_ ?_) (isClosed_allowed ?_ ?_ b)))) <;> fun_prop

/-- The quotient of the intervals by the prescribed identifications. -/
abbrev Space := Quotient relation

instance : MetrizableSpace Space :=
  metrizable_quotient_of_closed_graph relation isClosed_relation

/-- The quotient projection. -/
abbrev quotient : Domain → Space := Quotient.mk relation

/-- Parameterization on all real numbers, constant beyond both ends of the interval. -/
def point (s : Index) (t : ℝ) : Space :=
  quotient (s, projIcc 0 4 (by norm_num) t)

/-- The arm parameterization is jointly continuous. -/
theorem continuous_point : Continuous (fun p : Index × ℝ ↦ point p.1 p.2) :=
  continuous_quotient_mk'.comp
    (continuous_fst.prodMk (continuous_projIcc.comp continuous_snd))

/-- On the parameter interval, equality is precisely one of the prescribed pairs. -/
theorem point_eq_iff {s z : Index} {t u : ℝ} (ht : t ∈ Parameter) (hu : u ∈ Parameter) :
    point s t = point z u ↔ (t = 0 ∧ u = 0) ∨ s = z ∧ (t = u ∨ Reflected s t u) := by
  unfold point
  rw [projIcc_of_mem _ ht, projIcc_of_mem _ hu]
  exact Quotient.eq (r := relation)

/-- Every point is on one of the arms. -/
theorem exists_point (x : Space) : ∃ s : Index, ∃ t ∈ Parameter, x = point s t := by
  obtain ⟨⟨s, t⟩, rfl⟩ := (Quotient.mk_surjective x)
  exact ⟨s, t, t.property, by rw [point, projIcc_val]⟩

end ShoreSets
end TopologyByExample
