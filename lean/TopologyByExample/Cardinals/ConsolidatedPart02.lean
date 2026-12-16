/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.Sum
public import Mathlib.Data.Set.Card
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Cardinals.ConsolidatedPart01
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.SorgenfreyLine
import TopologyByExample.Theorems.BernsteinRecursion

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart02`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.LargePowerMarkedBounds
section _Consolidated_001

/-!
# Bounds for subspaces of marked finite subsets of a cube

We may restrict supports to an arbitrary subspace and allow markings only on a
further subset. Separating finitely many vertices by finitely many coordinates
means that a point only needs to check the marks on its own support. In a
disjoint family we can record the projections of both the support and the
markings. Two points with identical records can be combined by union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type}

/-- Any finite family of vertices becomes distinguishable on sufficiently many coordinates. -/
private theorem separates (t : Finset I) (F : Finset (I → Bool)) :
    ∃ u : Finset I, t ⊆ u ∧ InjOn (restrict u) (↑F) := by
  classical
  let P := {p : F × F // p.1 ≠ p.2}
  have h (p : P) : ∃ i, p.val.1.val i ≠ p.val.2.val i :=
    Function.ne_iff.mp fun e ↦ p.property (Subtype.ext e)
  choose f hf using h
  refine ⟨t ∪ Finset.univ.image f, Finset.subset_union_left, ?_⟩
  intro x hx y hy he
  by_contra hne
  let p : P := ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun e ↦ hne (congrArg Subtype.val e)⟩
  exact hf p (congrFun he ⟨f p, Finset.mem_union_right _
    (Finset.mem_image_of_mem f (Finset.mem_univ p))⟩)

private theorem mem_of_trace {t : Finset I} {F S : Finset (I → Bool)}
    (hi : InjOn (restrict t) (↑F)) (hs : S ⊆ F) {x : I → Bool} (hx : x ∈ F)
    (hm : restrict t x ∈ trace t S) : x ∈ S := by
  classical
  obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hm
  exact hi (hs hy) hx he ▸ hy

instance : T2Space (Point I) where
  t2 p q hne := by
    classical
    let F := p.support ∪ q.support
    obtain ⟨t, -, hi⟩ := separates ∅ F
    refine ⟨basic p t F, basic q t F, isOpen_basic p t F, isOpen_basic q t F, mem_basic ..,
      mem_basic .., disjoint_left.mpr fun r h₁ h₂ ↦ hne ?_⟩
    have he := h₁.1.trans h₂.1.symm
    apply Point.ext
    · ext x
      constructor
      · intro hx
        apply mem_of_trace hi Finset.subset_union_right (Finset.mem_union_left _ hx)
        rw [← he]
        exact Finset.mem_image_of_mem _ hx
      · intro hx
        apply mem_of_trace hi Finset.subset_union_left (Finset.mem_union_right _ hx)
        rw [he]
        exact Finset.mem_image_of_mem _ hx
    · ext x
      by_cases hx : x ∈ F
      · exact (h₁.2 x hx).trans (h₂.2 x hx).symm
      exact iff_of_false (fun h ↦ hx (Finset.mem_union_left _ (p.sub h)))
        (fun h ↦ hx (Finset.mem_union_right _ (q.sub h)))

/-- Points whose supports lie in B and whose marks lie in A. -/
def carrier (B A : Set (I → Bool)) : Set (Point I) :=
  {p | (↑p.support : Set (I → Bool)) ⊆ B ∧ (↑p.marks : Set (I → Bool)) ⊆ A}

variable {B A : Set (I → Bool)}

/-- At a point it suffices to test the marks on its support. -/
private theorem refine_basic {U : Set (carrier B A)} (hU : IsOpen U)
    {p : carrier B A} (hp : p ∈ U) :
    ∃ t : Finset I, InjOn (restrict t) (↑p.val.support) ∧
      Subtype.val ⁻¹' basic p.val t p.val.support ⊆ U := by
  classical
  obtain ⟨V, ho, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨u, F, h⟩ := isOpen_iff.mp ho p.val hp
  obtain ⟨t, ht, hi⟩ := separates u (p.val.support ∪ F)
  refine ⟨t, hi.mono (fun _ hx ↦ Finset.mem_union_left _ hx), fun q hq ↦ ?_⟩
  apply h
  apply basic_mono ht (Finset.Subset.refl F)
  refine ⟨hq.1, fun x hx ↦ ?_⟩
  by_cases hs : x ∈ p.val.support
  · exact hq.2 x hs
  refine iff_of_false (fun hm ↦ hs (p.val.sub hm)) fun hm ↦ hs ?_
  apply mem_of_trace hi Finset.subset_union_left (Finset.mem_union_right _ hx)
  rw [hq.1]
  exact Finset.mem_image_of_mem _ (q.val.sub hm)

theorem character_le (B A : Set (I → Bool)) [Infinite I] :
    character (carrier B A) ≤ #I := by
  refine (character_le_iff (aleph0_le_mk I)).mpr fun p ↦ ?_
  let f (t : Finset I) : Set (carrier B A) := Subtype.val ⁻¹' basic p.val t p.val.support
  refine ⟨range f, ?_, ?_, mk_range_le.trans_eq (mk_finset_of_infinite I)⟩
  · rintro _ ⟨t, rfl⟩
    exact ⟨(isOpen_basic p.val t _).preimage continuous_subtypeVal, mem_basic p.val t _⟩
  · intro U ho hp
    obtain ⟨t, -, ht⟩ := refine_basic ho hp
    exact ⟨f t, mem_range_self t, ht⟩

/-- The choice of coordinates and the two traces on them. -/
private abbrev Code (I : Type) :=
  Σ t : Finset I, Finset (↥t → Bool) × Finset (↥t → Bool)

private theorem mk_codes_le (I : Type) [Infinite I] (P : Finset I → Type)
    [∀ t, Finite (P t)] : #(Σ t : Finset I, P t) ≤ #I := by
  have hI := aleph0_le_mk I
  calc
    #(Σ t : Finset I, P t) = Cardinal.sum (fun t : Finset I ↦ #(P t)) := mk_sigma _
    _ ≤ Cardinal.sum (fun _ : Finset I ↦ ℵ₀) :=
      Cardinal.sum_le_sum _ _ fun t ↦ (lt_aleph0_of_finite _).le
    _ = #I * ℵ₀ := by rw [sum_const, lift_id, lift_id, mk_finset_of_infinite]
    _ = #I := Cardinal.mul_eq_left hI hI aleph0_ne_zero

private def code (p : Point I) (t : Finset I) : Code I :=
  ⟨t, trace t p.support, trace t p.marks⟩

private theorem compatible {p q : Point I} {t u : Finset I}
    (hp : InjOn (restrict t) (↑p.support)) (he : code p t = code q u) :
    join p q ∈ basic p t p.support := by
  classical
  obtain ⟨rfl, he'⟩ := Sigma.mk.inj he
  obtain ⟨hs, hm⟩ := Prod.mk.inj (eq_of_heq he')
  refine ⟨?_, fun x hx ↦ ?_⟩
  · simp only [join_support, trace, Finset.image_union] at hs ⊢
    rw [hs, Finset.union_self]
  · rw [join_marks, Finset.mem_union]
    refine ⟨Or.inl, fun h ↦ h.elim id fun hq ↦ mem_of_trace hp p.sub hx ?_⟩
    rw [hm]
    exact Finset.mem_image_of_mem _ hq

/-- A disjoint family is bounded by the number of codes, since equal codes give
a common refinement at the union of the two marked pairs. -/
theorem cellularity_le (B A : Set (I → Bool)) [Infinite I] :
    cellularity (carrier B A) ≤ #I := by
  classical
  refine (cellularity_le_iff (aleph0_le_mk I)).mpr fun S ho hd ↦ ?_
  have h (U : S) : ∃ (p : carrier B A) (t : Finset I),
      InjOn (restrict t) (↑p.val.support) ∧
      Subtype.val ⁻¹' basic p.val t p.val.support ⊆ U.val := by
    obtain ⟨po, x, hx⟩ := ho _ U.property
    exact ⟨x, refine_basic po hx⟩
  choose p t hi hs using h
  refine (mk_le_of_injective (f := fun U ↦ code (p U).val (t U)) ?_).trans
    (mk_codes_le I (fun t ↦ Finset (↥t → Bool) × Finset (↥t → Bool)))
  intro U V he
  by_contra hne
  have hd' := disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
  have hmem : join (p U).val (p V).val ∈ carrier B A := by
    refine ⟨fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · exact (Finset.mem_union.mp hx).elim (fun h ↦ (p U).property.1 h)
        (fun h ↦ (p V).property.1 h)
    · exact (Finset.mem_union.mp hx).elim (fun h ↦ (p U).property.2 h)
        (fun h ↦ (p V).property.2 h)
  apply hd' (show (⟨_, hmem⟩ : carrier B A) ∈ U.val from hs U (compatible (hi U) he))
  apply hs V
  have hcomm : join (p U).val (p V).val = join (p V).val (p U).val :=
    Point.ext (Finset.union_comm ..) (Finset.union_comm ..)
  change join (p U).val (p V).val ∈ basic (p V).val (t V) (p V).val.support
  rw [hcomm]
  exact compatible (hi V) he.symm

private abbrev Shape (I : Type) := Σ t : Finset I, Finset (↥t → Bool)

/-- A trace together with a finite domain of marking tests and the required positive tests. -/
private def test (B A : Set (I → Bool)) (c : Shape I × Finset A × Finset A) :
    Set (carrier B A) :=
  {q | c.1.2 = trace c.1.1 q.val.support ∧
    ∀ x ∈ c.2.1, x ∈ c.2.2 ↔ x.val ∈ q.val.marks}

private theorem isOpen_test (B A : Set (I → Bool)) (c : Shape I × Finset A × Finset A) :
    IsOpen (test B A c) := by
  classical
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  let F := c.2.1.image Subtype.val
  refine ⟨Subtype.val ⁻¹' basic p.val c.1.1 F, fun q hq ↦ ?_,
    (isOpen_basic p.val _ _).preimage continuous_subtypeVal, mem_basic p.val _ _⟩
  exact ⟨hp.1.trans hq.1, fun x hx ↦ (hp.2 x hx).trans
    (hq.2 x.val (Finset.mem_image_of_mem _ hx))⟩

/-- Only the permitted marks need to be included in the tests of a base. -/
theorem weight_le (B A : Set (I → Bool)) [Infinite I] (hIA : #I ≤ #A) :
    weight (carrier B A) ≤ #A := by
  classical
  have hA := (aleph0_le_mk I).trans hIA
  have : Infinite A := aleph0_le_mk_iff.mp hA
  refine (weight_le_iff hA).mpr ⟨range (test B A), ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨c, rfl⟩
      exact isOpen_test B A c
    · intro p U hp hU
      obtain ⟨t, -, hs⟩ := refine_basic hU hp
      let c : Shape I × Finset A × Finset A :=
        (⟨t, trace t p.val.support⟩, p.val.support.subtype (· ∈ A), p.val.marks.subtype (· ∈ A))
      refine ⟨test B A c, mem_range_self c, ⟨rfl, fun _ _ ↦ Finset.mem_subtype⟩,
        fun q hq ↦ hs ⟨hq.1, fun x hx ↦ ?_⟩⟩
      by_cases ha : x ∈ A
      · exact Finset.mem_subtype.symm.trans (hq.2 ⟨x, ha⟩ (Finset.mem_subtype.mpr hx))
      exact iff_of_false (fun h ↦ ha (p.property.2 h)) (fun h ↦ ha (q.property.2 h))
  · refine mk_range_le.trans ?_
    simp only [mk_prod, lift_id, mk_finset_of_infinite, Cardinal.mul_eq_self hA]
    have hc : #(Shape I) ≤ #A := (mk_codes_le I (fun t ↦ Finset (↥t → Bool))).trans hIA
    exact (mul_le_mul' hc le_rfl).trans_eq (Cardinal.mul_eq_self hA)

/-- Positive marking tests force every allowed vertex into the union of the marks
of any dense subfamily. -/
theorem le_density (hAB : A ⊆ B) : #A ≤ density (carrier B A) := by
  classical
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (carrier B A)
  have hcov : A ⊆ ⋃ x : D, (x.val.val.marks : Set (I → Bool)) := by
    intro a ha
    let p : carrier B A := ⟨⟨{a}, {a}, Finset.Subset.refl _⟩,
      by simp [carrier, hAB ha, ha]⟩
    let U : Set (carrier B A) := Subtype.val ⁻¹' basic p.val ∅ {a}
    have hU : IsOpen U := (isOpen_basic p.val _ _).preimage continuous_subtypeVal
    obtain ⟨x, hx, hxD⟩ := dense_iff_inter_open.mp hd U hU ⟨p, mem_basic p.val _ _⟩
    exact mem_iUnion.mpr ⟨⟨x, hxD⟩, (hx.2 a (Finset.mem_singleton_self _)).mp
      (Finset.mem_singleton_self _)⟩
  calc
    #A ≤ #(⋃ x : D, (x.val.val.marks : Set (I → Bool))) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x ↦ (lt_aleph0_of_finite _).le))
    _ ≤ density (carrier B A) * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density (carrier B A) := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

/-- All singleton supports occur, and two finite subsets of the permitted support
determine the point. -/
theorem card_eq (B A : Set (I → Bool)) [Infinite B] : card (carrier B A) = #B := by
  classical
  let f (p : carrier B A) : Finset B × Finset B :=
    (p.val.support.subtype (· ∈ B), p.val.marks.subtype (· ∈ B))
  have hf : Function.Injective f := by
    intro p q he
    obtain ⟨hs, hm⟩ := Prod.mk.inj he
    apply Subtype.ext
    apply Point.ext
    · refine (Finset.subtype_map_of_mem (p := (· ∈ B))
        (s := p.val.support) (fun _ h ↦ p.property.1 h)).symm.trans ?_
      rw [hs]
      exact Finset.subtype_map_of_mem (fun _ h ↦ q.property.1 h)
    · refine (Finset.subtype_map_of_mem (p := (· ∈ B))
        (s := p.val.marks) (fun _ h ↦ p.property.1 (p.val.sub h))).symm.trans ?_
      rw [hm]
      exact Finset.subtype_map_of_mem (fun _ h ↦ q.property.1 (q.val.sub h))
  refine le_antisymm ((card_le_iff (aleph0_le_mk B)).mpr
    ((mk_le_of_injective hf).trans ?_)) ?_
  · simp only [mk_prod, lift_id, mk_finset_of_infinite, Cardinal.mul_eq_self (aleph0_le_mk B)]
    exact le_rfl
  · let g (x : B) : carrier B A :=
      ⟨⟨{x.val}, ∅, Finset.empty_subset _⟩, by simp [carrier, x.property]⟩
    refine (mk_le_of_injective (f := g) ?_).trans (mk_le_card _)
    intro x y he
    apply Subtype.ext
    exact Finset.singleton_injective (congrArg (fun p : carrier B A ↦ p.val.support) he)

assert_standard_axioms character_le
assert_standard_axioms cellularity_le
assert_standard_axioms weight_le
assert_standard_axioms le_density
assert_standard_axioms card_eq

end TopologyByExample.Cardinals.MarkedCube

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerMarkedVec
section _Consolidated_002

/-!
# Lindelöf spaces of prescribed high density

Restricting the allowed marks to any subset of a binary cube gives a closed
subspace. The support itself may be restricted to a closed set in the cube.
A Fort summand gives the desired lower bounds for cellularity and character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type} {B A : Set (I → Bool)}

/-- A forbidden mark can be witnessed by a single test. A support meeting the
open complement of B can be detected by a single finite projection. -/
theorem isClosed_carrier (hB : IsClosed B) (A : Set (I → Bool)) :
    IsClosed (carrier B A) := by
  classical
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun p hp ↦ ?_)
  change ¬ ((↑p.support : Set (I → Bool)) ⊆ B ∧ (↑p.marks : Set (I → Bool)) ⊆ A) at hp
  by_cases h : (↑p.support : Set (I → Bool)) ⊆ B
  · obtain ⟨x, hx, hxa⟩ := not_subset.mp (fun k ↦ hp ⟨h, k⟩)
    refine ⟨∅, {x}, fun q hq hmem ↦ hxa (hmem.2 ?_)⟩
    exact (hq.2 x (Finset.mem_singleton_self _)).mp hx
  obtain ⟨x, hx, hxb⟩ := not_subset.mp h
  obtain ⟨t, V, hv, hs⟩ := isOpen_pi_iff.mp hB.isOpen_compl x hxb
  refine ⟨t, ∅, fun q hq hmem ↦ ?_⟩
  have hm : restrict t x ∈ trace t q.support := by
    rw [← hq.1]
    exact Finset.mem_image_of_mem _ hx
  obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hm
  have hn : y ∈ Bᶜ := hs fun i hi ↦ by
    rw [show y i = x i from congrFun he ⟨i, hi⟩]
    exact (hv i hi).2
  exact hn (hmem.1 hy)

/-- The Classic Six for marked pairs over any Lindelöf carrier, with a Fort
summand bringing both cellularity and character up to the width of the cube. -/
theorem vec [Infinite I] (hIA : #I ≤ #A) (hAB : A ⊆ B)
    (hL : LindelofSpace (carrier B A)) :
    classicSixVec (carrier B A ⊕ FortCard #I) = ![#I, #A, #A, ℵ₀, #I, #B] := by
  have hI := aleph0_le_mk I
  have hIB := hIA.trans (mk_le_mk_of_subset hAB)
  have : Infinite B := aleph0_le_mk_iff.mp (hI.trans hIB)
  have hw := weight_le B A hIA
  have hd := le_density hAB
  have hD := le_antisymm ((density_le_weight _).trans hw) hd
  have hW := le_antisymm hw (hd.trans (density_le_weight _))
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_sum, density_sum, weight_sum, lindelofDegree_sum,
    character_sum, card_sum, FortCard.cellularity_eq hI, FortCard.density_eq hI,
    FortCard.weight_eq hI, FortCard.lindelofDegree_eq, FortCard.character_eq hI,
    FortCard.card_eq hI, max_eq_right (cellularity_le B A), hD, hW,
    lindelofDegree_eq_aleph0_iff.mpr hL, max_eq_right (character_le B A), card_eq B A,
    max_eq_left hIA, max_eq_left hIB]

/-- For every intermediate cardinal we can restrict the marks to exactly that
many vertices, prescribing both density and weight. -/
theorem exists_vec_of_le {κ μ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ 2 ^ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, μ, μ, ℵ₀, κ, 2 ^ κ] := by
  have : Infinite κ.out := aleph0_le_mk_iff.mp (hκ.trans_eq (mk_out κ).symm)
  have hm : #(κ.out → Bool) = 2 ^ κ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hμ.trans_eq hm.symm)
  have hi : #κ.out ≤ #A := by rw [mk_out, hA]; exact hκμ
  have : LindelofSpace (Point κ.out) := lindelofDegree_eq_aleph0_iff.mp (lindelof_eq κ.out)
  have hl := isLindelof_iff_lindelofSpace.mp (isClosed_carrier isClosed_univ A).isLindelof
  have hv := vec hi (subset_univ A) hl
  have : Infinite (FortCard #κ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨carrier univ A ⊕ FortCard #κ.out, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [hv, mk_univ, hm, hA, mk_out]

/-- A Lindelöf Hausdorff space with character and cellularity κ and maximal
possible size, density and weight at this character. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 2 ^ κ, 2 ^ κ, ℵ₀, κ, 2 ^ κ] :=
  exists_vec_of_le hκ (Cardinal.cantor κ).le le_rfl

assert_standard_axioms vec
assert_standard_axioms exists_vec_of_le
assert_standard_axioms exists_vec

end TopologyByExample.Cardinals.MarkedCube

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerPeakTraceBounds
section _Consolidated_003

/-!
# Bounds for the space of finite unions of delayed paths

A single finite prefix can be recorded in isolation by delaying the
start until its length, then stopping immediately. Further paths started
late enough can supply any finite list of marks. Thus disjoint basic
opens have disjoint ordinary tests. Each point has finitely many marks,
giving both the lower bound for density and the upper bound for weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

open Cardinal

variable {I L : Type}

/-- The word stops immediately after t. -/
private def stop (t : Test I) (n : ℕ) : OnePoint I :=
  if h : n < t.1 then (t.2 ⟨n, h⟩ : OnePoint I) else OnePoint.infty

private theorem passes_stop (t v : Test I) :
    passes t.1 (stop t) v ↔ t = v := by
  constructor
  · rintro ⟨hle, h⟩
    have he : t.1 = v.1 := by
      refine hle.eq_or_lt.resolve_right fun hlt => ?_
      have h' := h ⟨t.1, hlt⟩
      simp only [stop, lt_self_iff_false, dite_false] at h'
      exact OnePoint.infty_ne_coe _ h'
    obtain ⟨n, t⟩ := t
    obtain ⟨m, v⟩ := v
    change n = m at he
    subst m
    refine congrArg (Sigma.mk n) (funext fun k => OnePoint.coe_injective ?_)
    simpa only [stop, k.isLt, dite_true, Fin.eta] using h k
  · rintro rfl
    exact ⟨le_rfl, fun k => by simp [stop, k.isLt]⟩

/-- Every ordinary open set meets every prescribed finite list of marks. -/
theorem meets (b : L → ℕ → I) {V : Set (Test I → Bool)} (hv : IsOpen V) (hn : V.Nonempty)
    {F : Set L} (hF : F.Finite) : ∃ y : Point b, y.val ∈ V ∧ F ⊆ marks b y.val := by
  classical
  obtain ⟨a, ha⟩ := hn
  obtain ⟨T, W, hw, hsub⟩ := isOpen_pi_iff.mp hv a ha
  obtain ⟨N, hN⟩ := (T.finite_toSet.image (fun t : Test I => t.1)).bddAbove
  let P := {t : Test I | t ∈ T ∧ a t = true}
  have hp : P.Finite := T.finite_toSet.subset fun _ h => h.1
  let instP := hp.fintype
  let instF := hF.fintype
  let s : P ⊕ F → ℕ := Sum.elim (fun t => t.val.1) (fun _ => N+1)
  let x : P ⊕ F → Word I := Sum.elim (fun t => stop t.val) (fun α => plain (b α.val))
  refine ⟨pointOf b s x, hsub (fun t ht => ?_), fun α hα =>
    mem_marks_merge.mpr ⟨Sum.inr ⟨α, hα⟩, rfl⟩⟩
  have he : merge s x t = a t := by
    rw [Bool.eq_iff_iff, merge_eq_true]
    constructor
    · rintro ⟨p | α, h⟩
      · have hpt := (passes_stop p.val t).mp h
        exact hpt ▸ p.property.2
      · exact ((Nat.not_succ_le_self N) (le_trans h.1 (hN (mem_image_of_mem _ ht)))).elim
    · intro h
      exact ⟨Sum.inl ⟨t, ht, h⟩, (passes_stop t t).mpr rfl⟩
  rw [pointOf_val, he]
  exact (hw t ht).2

variable {b : L → ℕ → I}

private theorem mk_test [Infinite I] : #(Test I) = #I := by
  have h := aleph0_le_mk I
  refine le_antisymm ?_ (mk_le_of_injective (f := fun i => (⟨1, fun _ => i⟩ : Test I)) ?_)
  · calc
      #(Test I) = Cardinal.sum (fun n : ℕ => #(Fin n → I)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ => #I) := by
        refine Cardinal.sum_le_sum _ _ fun n => ?_
        rw [mk_arrow, lift_id, lift_id, mk_fintype (Fin n), Fintype.card_fin]
        exact Cardinal.power_nat_le h
      _ = ℵ₀ * #I := by rw [Cardinal.sum_const, lift_id, lift_id, mk_nat]
      _ = #I := (Cardinal.mul_eq_max le_rfl h).trans (max_eq_right h)
  · intro i j he
    exact congrFun (eq_of_heq (Sigma.mk.inj he).2) 0

private theorem cube_weight [Infinite I] : weight (Test I → Bool) = #I := by
  have ht : ℵ₀ ≤ #(Test I) := (mk_test (I := I)).symm ▸ aleph0_le_mk I
  have e : (Test I → Bool) ≃ₜ CantorCube (#(Test I)) :=
    Homeomorph.piCongrLeft (Y := fun _ => Bool) Cardinal.outMkEquiv.symm
  exact (weight_homeomorph e).trans ((CantorCube.weight_eq ht).trans mk_test)

theorem card_le [Infinite I] (b : L → ℕ → I) : card (Point b) ≤ 2 ^ #I := by
  apply (card_le_iff ((aleph0_le_mk I).trans (cantor _).le)).mpr
  refine (mk_le_of_injective (f := Point.val) (fun _ _ => Point.ext)).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_test]

theorem cellularity_eq [LinearOrder I] [LinearOrder L] (hb : Increasing b) :
    cellularity (Point b) = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro S ho hd
  have h (U : S) : ∃ (x : Point b) (V : Set (Test I → Bool)), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, isOpen_iff.mp (ho _ U.property).1 x hx⟩
  choose x V hv hx hs using h
  have hdisj {U W : S} (hne : U ≠ W) : Disjoint (V U) (V W) := by
    refine disjoint_left.mpr fun z hz hz' => ?_
    obtain ⟨y, hy, hyF⟩ := meets b ((hv U).inter (hv W)) ⟨z, hz, hz'⟩
      ((marks_finite hb (x U)).union (marks_finite hb (x W)))
    have h₁ := hs U y (subset_union_left.trans hyF) hy.1
    have h₂ := hs W y (subset_union_right.trans hyF) hy.2
    exact disjoint_left.mp (hd U.property W.property (fun he => hne (Subtype.ext he))) h₁ h₂
  have hinj : Injective V := by
    intro U W he
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hx U) (he ▸ hx U)
  have e : (Test I → Bool) ≃ₜ CantorCube (#(Test I)) :=
    Homeomorph.piCongrLeft (Y := fun _ => Bool) Cardinal.outMkEquiv.symm
  have hcc := (cellularity_homeomorph e).trans (CantorCube.cellularity_eq _)
  rw [← mk_range_eq V hinj]
  refine (cellularity_le_iff le_rfl).mp hcc.le (range V) ?_ ?_
  · rintro _ ⟨U, rfl⟩
    exact ⟨hv U, (x U).val, hx U⟩
  · rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ hne
    exact hdisj (fun h => hne (congrArg V h))

theorem character_le [Infinite I] (b : L → ℕ → I) : character (Point b) ≤ #I := by
  refine (character_le_iff (aleph0_le_mk I)).mpr fun x => ?_
  have hr := (character_le_weight (Test I → Bool)).trans_eq cube_weight
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff (aleph0_le_mk I)).mp hr x.val
  let cut := cone b (marks b x.val)
  refine ⟨cut '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact ⟨isOpen_cone _ _ (ho v hv).1, Subset.rfl, (ho v hv).2⟩
  · intro U hU hxU
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨v, hv', hvv⟩ := hb V hv hxv
    exact ⟨cut v, mem_image_of_mem cut hv', fun y hy => hs y hy.1 (hvv hy.2)⟩

theorem weight_le [LinearOrder I] [LinearOrder L] [Infinite I] (hb : Increasing b) (hIL : #I ≤ #L) :
    weight (Point b) ≤ #L := by
  have hL := (aleph0_le_mk I).trans hIL
  have : Infinite L := aleph0_le_mk_iff.mp hL
  obtain ⟨B, hbasis, hm⟩ := (weight_le_iff (aleph0_le_mk I)).mp cube_weight.le
  let basic (p : B × Finset L) := cone b (p.2 : Set L) p.1.val
  refine (weight_le_iff hL).mpr ⟨range basic, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact isOpen_cone _ _ (hbasis.isOpen p.1.property)
    · intro x U hx hU
      obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU _ hx
      obtain ⟨W, hw, hxw, hwv⟩ := hbasis.exists_subset_of_mem_open hxv hv
      let p : B × Finset L := (⟨W, hw⟩, (marks_finite hb x).toFinset)
      refine ⟨_, mem_range_self p, ?_, ?_⟩
      · exact ⟨(marks_finite hb x).coe_toFinset.subset, hxw⟩
      · exact fun y hy => hs y ((marks_finite hb x).coe_toFinset.ge.trans hy.1) (hwv hy.2)
  · refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' (hm.trans hIL) le_rfl).trans_eq (Cardinal.mul_eq_self hL)

theorem le_density [LinearOrder I] [LinearOrder L] (hb : Increasing b) :
    #L ≤ density (Point b) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Point b)
  have hcov : (univ : Set L) ⊆ ⋃ x : D, marks b x.val.val := by
    intro a _
    obtain ⟨p, hp, hpa⟩ := meets b isOpen_univ univ_nonempty (finite_singleton a)
    obtain ⟨y, hy, hyD⟩ := dense_iff_inter_open.mp hd _ (isOpen_cone b {a} isOpen_univ)
      ⟨p, hpa, hp⟩
    exact mem_iUnion.mpr ⟨⟨y, hyD⟩, hy.1 (mem_singleton a)⟩
  calc
    #L = #(univ : Set L) := mk_univ.symm
    _ ≤ #(⋃ x : D, marks b x.val.val) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x => by
        have : Finite (marks b x.val.val) := marks_finite hb x.val
        exact (lt_aleph0_of_finite _).le))
    _ ≤ density (Point b) * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density (Point b) := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

assert_standard_axioms cellularity_eq
assert_standard_axioms le_density

end ScaleCone

end TopologyByExample.Cardinals

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerPlateauDense
section _Consolidated_004

/-!
# Large Lindelöf degree at small character in a separable space

In a separable binary cube retain a countable dense set and a prescribed
number of points. At each point refine neighbourhoods by discarding all other
points outside the dense set. The refinement preserves the character bound
and separability. Each point outside the dense set then needs its own member
of a suitable open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals

namespace PlateauDense

variable {X : Type}

/-- A point of the refinement retaining only itself and points of D nearby. -/
@[ext] structure Point (D : Set X) where
  /-- The original point. -/
  val : X

variable [TopologicalSpace X] {D : Set X}

/-- At x retain the ambient neighbourhood inside D as well as x itself. -/
def cut (x : Point D) (V : Set X) := insert x (Point.val ⁻¹' (V ∩ D))

instance : TopologicalSpace (Point D) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨V, hv, hxv, hvs⟩ := hU x hx.1
    obtain ⟨Z, hz, hxz, hzs⟩ := hW x hx.2
    refine ⟨V ∩ Z, hv.inter hz, ⟨hxv, hxz⟩, ?_⟩
    rintro y (rfl | ⟨⟨hy, hy'⟩, hd⟩)
    · exact hx
    exact ⟨hvs (Or.inr ⟨hy, hd⟩), hzs (Or.inr ⟨hy', hd⟩)⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hvs⟩ := hF U hu x hxu
    exact ⟨V, hv, hxv, hvs.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point D)} : IsOpen U ↔
    ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x.val ∈ V ∧ cut x V ⊆ U := Iff.rfl

theorem open_cut (x : Point D) {V : Set X} (hv : IsOpen V) (hx : x.val ∈ V) :
    IsOpen (cut x V) := by
  refine open_iff.mpr fun y hy ↦ ⟨V, hv, ?_, ?_⟩
  · exact hy.elim (fun e ↦ e.symm ▸ hx) fun h ↦ h.1
  · rintro z (rfl | hz)
    · exact hy
    exact Or.inr hz

instance [T2Space X] : T2Space (Point D) := by
  refine T2Space.of_injective_continuous (f := Point.val)
    (fun _ _ h ↦ Point.ext h) (continuous_def.mpr ?_)
  intro V hv
  refine open_iff.mpr fun x hx ↦ ⟨V, hv, hx, ?_⟩
  rintro y (rfl | hy)
  · exact hx
  exact hy.1

theorem character_le (D : Set X) : character (Point D) ≤ character X := by
  refine (character_le_iff (aleph0_le_character X)).mpr fun x ↦ ?_
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff (aleph0_le_character X)).mp le_rfl x.val
  refine ⟨cut x '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨open_cut x (ho _ hv).1 (ho _ hv).2, Or.inl rfl⟩
  · intro U hu hx
    obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp hu x hx
    obtain ⟨W, hw, hwv⟩ := hb V hv hxv
    refine ⟨cut x W, mem_image_of_mem _ hw, fun y hy ↦ hvs ?_⟩
    exact hy.imp_right fun h ↦ ⟨hwv h.1, h.2⟩

theorem density_eq (hd : Dense D) (hD : #D ≤ ℵ₀) : density (Point D) = ℵ₀ := by
  refine le_antisymm ((density_le_iff le_rfl).mpr
    ⟨Point.mk '' D, ?_, mk_image_le.trans hD⟩) (aleph0_le_density _)
  rw [dense_iff_inter_open]
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvs⟩ := open_iff.mp ho x hx
  obtain ⟨z, hz, hzd⟩ := hd.inter_open_nonempty V hv ⟨_, hxv⟩
  exact ⟨⟨z⟩, hvs (Or.inr ⟨hz, hzd⟩), z, hzd, rfl⟩

theorem le_lindelofDegree (hD : #D ≤ ℵ₀) : #X ≤ lindelofDegree (Point D) := by
  let U : Point D → Set (Point D) := fun x ↦ cut x univ
  have hu (x : Point D) : IsOpen (U x) := open_cut x isOpen_univ trivial
  have hcov : (⋃ x, U x) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, Or.inl rfl⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  simp only [lift_id] at hj
  have hsub : (univ : Set X) ⊆ D ∪ Point.val '' J := by
    intro x _
    have hmem : (⟨x⟩ : Point D) ∈ ⋃ j ∈ J, U j := hJ.symm ▸ mem_univ _
    obtain ⟨j, hjJ, h⟩ := mem_iUnion₂.mp hmem
    exact h.elim (fun he ↦ Or.inr ⟨j, hjJ, congrArg Point.val he.symm⟩) fun hx ↦ Or.inl hx.2
  rw [← mk_univ (α := X)]
  refine (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans ?_)
  exact (add_le_add (hD.trans (aleph0_le_lindelofDegree _)) (mk_image_le.trans hj)).trans
    (add_eq_self (aleph0_le_lindelofDegree _)).le

end PlateauDense

open PlateauDense in
/-- Prescribe the size and Lindelöf degree together, leaving character at
any chosen infinite cardinal up to the continuum. -/
theorem exists_plateauDense {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, μ, θ, μ] := by
  have hω := hθ.trans hμ.le
  have : Infinite (CantorCube θ) := CantorCube.infinite hθ
  have hmk : μ ≤ #(CantorCube θ) := by
    rw [← card_eq_mk, CantorCube.card_eq hθ]
    exact hs
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp hmk
  obtain ⟨D, hd, hD⟩ := (density_le_iff le_rfl).mp
    (CantorCube.density_le_of_le_two_pow le_rfl (hc.trans two_power_aleph0.ge))
  let Y := D ∪ A
  let E : Set Y := Subtype.val ⁻¹' D
  have he : Dense E := by
    rw [dense_iff_inter_open]
    rintro W hw ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
    obtain ⟨y, hy, hyd⟩ := hd.inter_open_nonempty V hv ⟨x.val, hx⟩
    exact ⟨⟨y, Or.inl hyd⟩, hy, hyd⟩
  have hE : #E ≤ ℵ₀ := by
    rw [← mk_image_eq_of_injOn _ E Subtype.val_injective.injOn]
    exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans hD
  have hY : #Y = μ := by
    refine le_antisymm ((mk_union_le _ _).trans ?_)
      (hA.ge.trans (mk_le_mk_of_subset subset_union_right))
    exact (add_le_add (hD.trans hω) hA.le).trans (add_eq_self hω).le
  let e : Point E ≃ Y := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hm := (mk_congr e).trans hY
  have : Infinite (Point E) := aleph0_le_mk_iff.mp (hm.symm ▸ hω)
  have hcard := (card_eq_mk (Point E)).trans hm
  have hd' := density_eq he hE
  have hcell := le_antisymm ((cellularity_le_density _).trans hd'.le) (aleph0_le_cellularity _)
  have hL := le_antisymm ((lindelofDegree_le_card _).trans hcard.le)
    (hY.ge.trans (le_lindelofDegree hE))
  have hχ := (character_le E).trans ((character_subtype_le Y).trans (CantorCube.character_eq hθ).le)
  have hw := le_antisymm ((weight_le_max_card_character _).trans
    (max_le hcard.le (hχ.trans hμ.le))) (hL.ge.trans (lindelofDegree_le_weight _))
  refine ⟨Point E ⊕ CountableDenseCube θ hc, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, hcell, hd', hw, hL, hχ, hcard, hω, hμ.le,
    CountableDenseCube.cellularity_eq hc, CountableDenseCube.density_eq hc,
    CountableDenseCube.weight_eq hθ hc, CountableDenseCube.lindelofDegree_eq hc,
    CountableDenseCube.character_eq hθ hc, CountableDenseCube.card_eq hc]

assert_standard_axioms exists_plateauDense

end TopologyByExample.Cardinals

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerDense
section _Consolidated_005

/-!
# Lindelöf degree in a separable space of character continuum

The refinement of a subspace of a separable cube at a countable dense
set gives the prescribed Lindelöf degree up to the power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Intermediate Lindelöf degree and weight at density ℵ₀ and character continuum. -/
theorem exists_wideDense {μ : Cardinal.{0}} (hμ : 𝔠 < μ) (hs : μ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, μ, μ, 𝔠, μ] :=
  exists_plateauDense aleph0_le_continuum le_rfl hμ hs

assert_standard_axioms exists_wideDense

end TopologyByExample.Cardinals

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerPlateauPartialAD
section _Consolidated_006

/-!
# Prescribing cellularity in a Lindelöf subspace of the marked cube

Restricting a marked pair to at most one mark gives a closed subspace.
As with a partial Alexandroff duplicate, different allowed marks give
disjoint nonempty open sets. The earlier weight bound from the number
of permitted marks still applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals

namespace MarkedCube

variable {I : Type} (A : Set (I → Bool))

/-- Restrict the permitted markings to the empty set or a singleton. -/
def singleMark : Set (carrier univ A) :=
  {p | (↑p.val.marks : Set (I → Bool)).Subsingleton}

theorem isClosed_singleMark : IsClosed (singleMark A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_)
  let U : Set (carrier univ A) := Subtype.val ⁻¹' basic p.val ∅ p.val.marks
  refine ⟨U, fun q hq hq' ↦ hp ?_, (isOpen_basic p.val _ _).preimage continuous_subtypeVal,
    mem_basic _ _ _⟩
  intro x hx y hy
  exact hq' ((hq.2 x hx).mp hx) ((hq.2 y hy).mp hy)

private theorem le_cellularity_singleMark : #A ≤ cellularity (singleMark A) := by
  classical
  let U (a : A) : Set (singleMark A) := {p | a.val ∈ p.val.val.marks}
  have hopen (a : A) : IsOpen (U a) := by
    refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    let f (q : singleMark A) := q.val.val
    have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
    refine ⟨f ⁻¹' basic (f p) ∅ {a.val}, fun q hq ↦ ?_,
      (isOpen_basic _ _ _).preimage hf, mem_basic _ _ _⟩
    exact (hq.2 a.val (Finset.mem_singleton_self _)).mp hp
  have hn (a : A) : (U a).Nonempty := by
    let p : carrier univ A := ⟨⟨{a.val}, {a.val}, Finset.Subset.refl _⟩,
      by simp [carrier, a.property]⟩
    have hp : p ∈ singleMark A := by simp [singleMark, p]
    exact ⟨⟨p, hp⟩, Finset.mem_singleton_self _⟩
  have he {a b : A} {p : singleMark A} (ha : p ∈ U a) (hb : p ∈ U b) : a = b :=
    Subtype.ext (p.property ha hb)
  have hi : Function.Injective U := by
    intro a b h
    obtain ⟨p, hp⟩ := hn a
    exact he hp (h ▸ hp)
  rw [← mk_range_eq U hi]
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨hopen a, hn a⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_left.mpr fun p ha hb ↦ hne (congrArg U (he ha hb))

/-- Prescribed cellularity up to the full size of a cube, keeping the space Lindelöf. -/
theorem vec_singleMark [Infinite I] (hIA : #I ≤ #A) :
    classicSixVec (singleMark A ⊕ FortCard #I) = ![#A, #A, #A, ℵ₀, #I, 2 ^ #I] := by
  have hI := aleph0_le_mk I
  have : LindelofSpace (Point I) := lindelofDegree_eq_aleph0_iff.mp (lindelof_eq I)
  have : LindelofSpace (carrier univ A) :=
    isLindelof_iff_lindelofSpace.mp (isClosed_carrier isClosed_univ A).isLindelof
  have hL := lindelofDegree_eq_aleph0_iff.mpr
    (isLindelof_iff_lindelofSpace.mp (isClosed_singleMark A).isLindelof)
  have hw := (weight_subtype_le (singleMark A)).trans (weight_le univ A hIA)
  have hc := le_cellularity_singleMark A
  have hχ := (character_subtype_le (singleMark A)).trans (character_le univ A)
  have hcd := cellularity_le_density (singleMark A)
  have hdw := density_le_weight (singleMark A)
  have hC := le_antisymm ((hcd.trans hdw).trans hw) hc
  have hD := le_antisymm (hdw.trans hw) (hc.trans hcd)
  have hW := le_antisymm hw ((hc.trans hcd).trans hdw)
  have hm : #(I → Bool) = 2 ^ #I := by rw [mk_arrow, lift_id, lift_id, mk_bool]
  have hcard : card (singleMark A) = 2 ^ #I := by
    have : Infinite (univ : Set (I → Bool)) := aleph0_le_mk_iff.mp (by
      rw [mk_univ, hm]; exact hI.trans (cantor _).le)
    refine le_antisymm ((max_le_max le_rfl (mk_set_le (singleMark A))).trans ?_) ?_
    · change card (carrier univ A) ≤ _
      rw [card_eq univ A, mk_univ, hm]
    · let g (x : I → Bool) : singleMark A :=
        ⟨⟨⟨{x}, ∅, Finset.empty_subset _⟩, by simp [carrier]⟩, by simp [singleMark]⟩
      refine hm.ge.trans ((mk_le_of_injective (f := g) ?_).trans (mk_le_card _))
      exact fun _ _ h ↦ Finset.singleton_injective
        (congrArg (fun p : singleMark A ↦ p.val.val.support) h)
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_sum, density_sum, weight_sum, lindelofDegree_sum,
    character_sum, card_sum, FortCard.cellularity_eq hI, FortCard.density_eq hI,
    FortCard.weight_eq hI, FortCard.lindelofDegree_eq, FortCard.character_eq hI,
    FortCard.card_eq hI, hC, hD, hW, hL, max_eq_right hχ, hcard,
    max_eq_left hIA, max_eq_left (cantor #I).le]

end MarkedCube

/-- The partial duplicate vector for a prescribed number of disjoint open sets. -/
theorem exists_plateauPartialAD {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (_hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite θ.out := aleph0_le_mk_iff.mp (hθ.trans_eq (mk_out θ).symm)
  have hm : #(θ.out → Bool) = 2 ^ θ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hs.trans_eq hm.symm)
  have hi : #θ.out ≤ #A := by rw [mk_out, hA]; exact hμ.le
  have : Infinite (FortCard #θ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨MarkedCube.singleMark A ⊕ FortCard #θ.out, inferInstance, inferInstance,
    inferInstance, ?_⟩
  rw [MarkedCube.vec_singleMark A hi, hA, mk_out]

assert_standard_axioms exists_plateauPartialAD

end TopologyByExample.Cardinals

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.SpacesAdvanced
section _Consolidated_007

/-!
# Advanced parameterized families of infinite Hausdorff spaces

This module extends `SpacesCore` with the remaining parameterized infinite `T₂` families needed
to separate all independent cardinal-function coordinates across both the ZFC core and the
`ℵ_ω ≤ 𝔠` gap strata:

1. `FilterSpace κ`: discrete `IndepCarrier κ.out` plus one non-isolated point with the independent
   filter of character `2 ^ κ`; exact vector `(κ, κ, 2 ^ κ, κ, 2 ^ κ, κ)`.
2. `KatetovDiscrete κ`: the Katětov extension of discrete `κ.out`; exact `c = d = κ`,
   `L = w = |X| = 2 ^ (2 ^ κ)`, and `χ ≤ 2 ^ κ`.
3. `AlexandroffDup X`: the general Alexandroff duplicate of any `T₂` space `X`.
4. `PixleyRoy X`: the general Pixley–Roy hyperspace of any infinite `T₁` space `X`.
5. `SorgenfreySub κ` (`ℵ₀ ≤ κ ≤ 𝔠`): `(ℵ₀, ℵ₀, κ, ℵ₀, ℵ₀, κ)` (in `Type 0`).
6. `NiemytzkiSub κ` (`ℵ₀ ≤ κ ≤ 𝔠`): `(ℵ₀, ℵ₀, κ, κ, ℵ₀, κ)` (in `Type 0`).
7. `SeparableFilterSpace` (in `Type 0`): a separable `T₂` space of size `𝔠` with character and
   weight `2 ^ 𝔠` and Lindelöf degree `𝔠`, giving `(ℵ₀, ℵ₀, 2 ^ 𝔠, 𝔠, 2 ^ 𝔠, 𝔠)`.

It also records exact Classic Six vectors for the composite products and sums built from these
families and `SpacesCore`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

/-! ### Family 7: Independent-filter space `FilterSpace κ` -/

/-- A subset of `IndepCarrier α` is in the independent cofinite filter if it contains a finite
intersection of members `indepSet s` minus a finite set. -/
def InIndepFilter {α : Type u} (A : Set (IndepCarrier α)) : Prop :=
  ∃ (P : Finset (Set α)) (E : Finset (IndepCarrier α)),
    (⋂ s ∈ P, indepSet s) \ (E : Set (IndepCarrier α)) ⊆ A

/-- The space `Option (IndepCarrier κ.out)` where points of `IndepCarrier κ.out` are isolated
and neighborhoods of `none` belong to the independent cofinite filter. Its exact Classic Six
vector is `(κ, κ, 2 ^ κ, κ, 2 ^ κ, κ)`. -/
def FilterSpace (κ : Cardinal.{u}) : Type u := Option (IndepCarrier κ.out)

namespace FilterSpace

instance (κ : Cardinal.{u}) : TopologicalSpace (FilterSpace κ) where
  IsOpen U := (none : FilterSpace κ) ∈ U →
    InIndepFilter ((Option.some : IndepCarrier κ.out → FilterSpace κ) ⁻¹' U)
  isOpen_univ := fun _ ↦ ⟨∅, ∅, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV hmem := by
    obtain ⟨P₁, E₁, h₁⟩ := hU hmem.1
    obtain ⟨P₂, E₂, h₂⟩ := hV hmem.2
    classical
    refine ⟨P₁ ∪ P₂, E₁ ∪ E₂, fun p hp ↦ ?_⟩
    have hp₁ : p ∈ (⋂ s ∈ P₁, indepSet s) \ (E₁ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_left P₂ hs),
        fun hE ↦ hp.2 (Finset.mem_union_left E₂ hE)⟩
    have hp₂ : p ∈ (⋂ s ∈ P₂, indepSet s) \ (E₂ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_right P₁ hs),
        fun hE ↦ hp.2 (Finset.mem_union_right E₁ hE)⟩
    exact ⟨h₁ hp₁, h₂ hp₂⟩
  isOpen_sUnion S hS hmem := by
    rcases mem_sUnion.mp hmem with ⟨U, hUS, hnU⟩
    obtain ⟨P, E, hPE⟩ := hS U hUS hnU
    exact ⟨P, E, hPE.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {κ : Cardinal.{u}} {U : Set (FilterSpace κ)} :
    IsOpen U ↔ ((none : FilterSpace κ) ∈ U →
      InIndepFilter ((Option.some : IndepCarrier κ.out → FilterSpace κ) ⁻¹' U)) := Iff.rfl

instance (κ : Cardinal.{u}) : T2Space (FilterSpace κ) where
  t2 := by
    rintro (a | a) (b | b) hne
    · exact absurd rfl hne
    · refine ⟨({some b} : Set (FilterSpace κ))ᶜ, {some b}, ?_, ?_,
        (fun h ↦ by cases mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      · rw [isOpen_iff]; intro _
        refine ⟨∅, {b}, fun p hp hmem ↦ hp.2 ?_⟩
        exact Finset.mem_coe.mpr (Finset.mem_singleton.mpr
          (Option.some_injective _ (mem_singleton_iff.mp hmem)))
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
    · refine ⟨{some a}, ({some a} : Set (FilterSpace κ))ᶜ, ?_, ?_,
        rfl, (fun h ↦ by cases mem_singleton_iff.mp h), disjoint_compl_right⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro _
        refine ⟨∅, {a}, fun p hp hmem ↦ hp.2 ?_⟩
        exact Finset.mem_coe.mpr (Finset.mem_singleton.mpr
          (Option.some_injective _ (mem_singleton_iff.mp hmem)))
    · refine ⟨{some a}, {some b}, ?_, ?_, rfl, rfl, Set.disjoint_singleton.mpr hne⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (FilterSpace κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Infinite (IndepCarrier κ.out) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_indepCarrier, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (Option.some : IndepCarrier κ.out → FilterSpace κ)
    (Option.some_injective _)

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (FilterSpace κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Infinite (FilterSpace κ) := infinite hκ
  rw [card_eq_mk]
  change #(Option (IndepCarrier κ.out)) = κ
  rw [Cardinal.mk_option, mk_indepCarrier, Cardinal.mk_out]
  exact (Cardinal.add_eq_max hκ).trans (max_eq_left (Cardinal.one_le_aleph0.trans hκ))

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (FilterSpace κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  refine le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) ?_
  let φ : IndepCarrier κ.out → Set (FilterSpace κ) := fun p ↦ {some p}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h), ⟨some p, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ (Option.some_injective _ h)))
  have hinj : Injective φ := fun _ _ h ↦ Option.some_injective _ (singleton_injective h)
  calc
    κ = #(IndepCarrier κ.out) := by rw [mk_indepCarrier, Cardinal.mk_out]
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (FilterSpace κ) := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (FilterSpace κ) = κ :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le)
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    lindelofDegree (FilterSpace κ) = κ := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  let D : Set (FilterSpace κ) :=
    range fun x : κ.out ↦ (some (({x}, ∅), ULift.up 0) : FilterSpace κ)
  have hDdisj : ∀ x : κ.out, (({x}, ∅), ULift.up 0) ∉ indepSet (∅ : Set κ.out) := by
    intro x hx; simp [indepSet] at hx
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff]
    intro _
    refine ⟨{∅}, ∅, fun p hp hmem ↦ ?_⟩
    rcases hmem with ⟨x, hx⟩
    have hpx : p = (({x}, ∅), ULift.up 0) := Option.some_injective _ hx.symm
    have hpin : p ∈ indepSet (∅ : Set κ.out) := mem_iInter₂.mp hp.1 ∅ (Finset.mem_singleton_self _)
    exact hDdisj x (hpx ▸ hpin)
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨{some (({x}, ∅), ULift.up 0)}, isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h),
      ?_⟩
    ext ⟨_, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  have hDinj : Injective (fun x : κ.out ↦ (some (({x}, ∅), ULift.up 0) : FilterSpace κ)) := by
    intro x y h
    have h1 := congrArg (fun p : IndepCarrier κ.out ↦ p.1.1) (Option.some_injective _ h)
    exact Finset.singleton_injective h1
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ E : Set (FilterSpace κ),
      IsClosed E ∧ DiscreteTopology E ∧ #E = μ} :=
    ⟨#(FilterSpace κ), by rintro _ ⟨E, -, -, rfl⟩; exact Cardinal.mk_set_le E⟩
  calc
    κ = #κ.out := (Cardinal.mk_out κ).symm
    _ = #D := (Cardinal.mk_range_eq _ hDinj).symm
    _ ≤ extent (FilterSpace κ) :=
      (le_csSup hbdd ⟨D, hDclosed, hDdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (FilterSpace κ) := extent_le_lindelofDegree _

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (FilterSpace κ) = (2 : Cardinal.{u}) ^ κ := by
  refine le_antisymm ((character_le_weight _).trans ((weight_le_two_pow_card _).trans
    (Cardinal.power_le_power_left (by norm_num) (card_eq hκ).le))) ?_
  obtain ⟨B, hopen, hbase, hcard⟩ :=
    exists_nhds_basis_mk_eq_localCharacter (X := FilterSpace κ) (none : FilterSpace κ)
  choose P E hPE using fun b : B ↦
    (isOpen_iff.mp (hopen b.val b.property).1) (hopen b.val b.property).2
  have hcov : (Set.univ : Set (Set κ.out)) ⊆ ⋃ b : B, (P b : Set (Set κ.out)) := by
    intro s _
    let U : Set (FilterSpace κ) := insert none (Option.some '' indepSet s)
    have hUopen : IsOpen U := by
      rw [isOpen_iff]; intro _
      refine ⟨{s}, ∅, fun p hp ↦ ?_⟩
      exact Or.inr ⟨p, mem_iInter₂.mp hp.1 s (Finset.mem_singleton_self s), rfl⟩
    obtain ⟨b, hbB, hbU⟩ := hbase U hUopen (mem_insert _ _)
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hsnot
    classical
    have hdisj : Disjoint (P ⟨b, hbB⟩) {s} := by
      rw [Finset.disjoint_singleton_right]; exact hsnot
    have hinf := indepSet_bool_comb_infinite (P ⟨b, hbB⟩) {s} hdisj
    have hdiff_ne : (((⋂ t ∈ P ⟨b, hbB⟩, indepSet t) ∩ (⋂ t ∈ ({s} : Finset (Set κ.out)),
        (indepSet t)ᶜ)) \ (E ⟨b, hbB⟩ : Set (IndepCarrier κ.out))).Nonempty :=
      (hinf.sdiff (E ⟨b, hbB⟩).finite_toSet).nonempty
    obtain ⟨p, ⟨hpP, hpN⟩, hpE⟩ := hdiff_ne
    have hpb : some p ∈ b := hPE ⟨b, hbB⟩ ⟨hpP, hpE⟩
    have hpU : some p ∈ U := hbU hpb
    rcases hpU with hnone | ⟨q, hqs, hqp⟩
    · cases hnone
    · have hps : p ∈ indepSet s := (Option.some_injective _ hqp) ▸ hqs
      exact mem_iInter₂.mp hpN s (Finset.mem_singleton_self s) hps
  have hfinP : ∀ b : B, #(P b : Set (Set κ.out)) ≤ (ℵ₀ : Cardinal.{u}) :=
    fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : (2 : Cardinal.{u}) ^ κ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
    calc
      (2 : Cardinal.{u}) ^ κ = #(Set κ.out) := by rw [Cardinal.mk_set, Cardinal.mk_out]
      _ = #(Set.univ : Set (Set κ.out)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (P b : Set (Set κ.out))) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ b : B, (P b : Set (Set κ.out))) → (⋃ b : B, (P b : Set (Set κ.out))) :=
          fun q ↦ ⟨q.2.val, mem_iUnion.mpr ⟨q.1, q.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨b, hb⟩
          exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
        calc
          #(⋃ b : B, (P b : Set (Set κ.out))) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun b : B ↦ #(P b : Set (Set κ.out))) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinP
          _ = #B * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    (2 : Cardinal.{u}) ^ κ ≤ #B * (ℵ₀ : Cardinal.{u}) := hle
    _ ≤ character (FilterSpace κ) * (ℵ₀ : Cardinal.{u}) :=
      mul_le_mul' (hcard.symm ▸ localCharacter_le_character (X := FilterSpace κ)
        (none : FilterSpace κ)) le_rfl
    _ = character (FilterSpace κ) :=
      (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
        (max_eq_left (aleph0_le_character _))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (FilterSpace κ) = (2 : Cardinal.{u}) ^ κ :=
  le_antisymm ((weight_le_two_pow_card _).trans
      (Cardinal.power_le_power_left (by norm_num) (card_eq hκ).le))
    ((character_eq hκ).ge.trans (character_le_weight _))

end FilterSpace

/-! ### Family 8: Katětov extension of discrete `κ` (`KatetovDiscrete κ`) -/

/-- The Katětov extension of the discrete space `κ.out`: points are ultrafilters on `κ.out`,
wrapped in a structure so the topology is distinct from the compact Stone–Čech topology. -/
structure KatetovDiscrete (κ : Cardinal.{u}) : Type u where
  /-- The underlying ultrafilter on `κ.out`. -/
  toUltrafilter : Ultrafilter κ.out

namespace KatetovDiscrete

/-- The principal ultrafilter point in `KatetovDiscrete κ`. -/
def ofPure {κ : Cardinal.{u}} (x : κ.out) : KatetovDiscrete κ := ⟨pure x⟩

theorem ofPure_injective {κ : Cardinal.{u}} : Injective (ofPure (κ := κ)) := fun _ _ h ↦
  Ultrafilter.pure_injective (congrArg toUltrafilter h)

theorem toUltrafilter_injective {κ : Cardinal.{u}} :
    Injective (toUltrafilter (κ := κ)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

instance (κ : Cardinal.{u}) : TopologicalSpace (KatetovDiscrete κ) where
  IsOpen U := ∀ u ∈ U, (∃ x : κ.out, u = ofPure x) ∨ (ofPure ⁻¹' U) ∈ u.toUltrafilter
  isOpen_univ := fun _ _ ↦ Or.inr Filter.univ_mem
  isOpen_inter U V hU hV u hu := by
    rcases hU u hu.1 with hx | hUu
    · exact Or.inl hx
    · rcases hV u hu.2 with hx | hVu
      · exact Or.inl hx
      · exact Or.inr (Filter.inter_mem hUu hVu)
  isOpen_sUnion S hS u hu := by
    rcases mem_sUnion.mp hu with ⟨U, hUS, huU⟩
    rcases hS U hUS u huU with hx | hUu
    · exact Or.inl hx
    · exact Or.inr (Filter.mem_of_superset hUu (preimage_mono (subset_sUnion_of_mem hUS)))

theorem isOpen_iff {κ : Cardinal.{u}} {U : Set (KatetovDiscrete κ)} :
    IsOpen U ↔ ∀ u ∈ U, (∃ x : κ.out, u = ofPure x) ∨ (ofPure ⁻¹' U) ∈ u.toUltrafilter := Iff.rfl

/-- Every set of the form `{u | A ∈ u.toUltrafilter}` is open in `KatetovDiscrete κ`. -/
theorem isOpen_basic {κ : Cardinal.{u}} (A : Set κ.out) :
    IsOpen ({u : KatetovDiscrete κ | A ∈ u.toUltrafilter}) := by
  rw [isOpen_iff]
  intro u hu
  right
  have heq : (ofPure (κ := κ)) ⁻¹' {v | A ∈ v.toUltrafilter} = A := by
    ext x; simp [ofPure]
  rw [heq]
  exact hu

instance (κ : Cardinal.{u}) : T2Space (KatetovDiscrete κ) where
  t2 u v hne := by
    have hne' : u.toUltrafilter ≠ v.toUltrafilter := fun h ↦ hne (toUltrafilter_injective h)
    have hex : ∃ A : Set κ.out, A ∈ u.toUltrafilter ∧ A ∉ v.toUltrafilter := by
      by_contra hall
      push Not at hall
      apply hne'
      exact Ultrafilter.ext fun A ↦ ⟨hall A, fun hAv ↦ by
        by_contra hAu
        have hAcu : Aᶜ ∈ u.toUltrafilter := (Ultrafilter.compl_mem_iff_notMem).mpr hAu
        exact (Ultrafilter.compl_mem_iff_notMem.mp (hall Aᶜ hAcu)) hAv⟩
    obtain ⟨A, hAu, hAv⟩ := hex
    refine ⟨{w | A ∈ w.toUltrafilter}, {w | Aᶜ ∈ w.toUltrafilter},
      isOpen_basic A, isOpen_basic Aᶜ, hAu, Ultrafilter.compl_mem_iff_notMem.mpr hAv, ?_⟩
    rw [Set.disjoint_left]
    intro w hwA hwAc
    exact (Ultrafilter.compl_mem_iff_notMem.mp hwAc) hwA

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    Infinite (KatetovDiscrete κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (ofPure (κ := κ)) ofPure_injective

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  have : Infinite (KatetovDiscrete κ) := infinite hκ
  rw [card_eq_mk]
  have e : KatetovDiscrete κ ≃ Ultrafilter κ.out :=
    ⟨toUltrafilter, KatetovDiscrete.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_out]

theorem dense_ofPure (κ : Cardinal.{u}) :
    Dense (range (ofPure (κ := κ))) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨u, huU⟩
  rcases isOpen_iff.mp hU u huU with ⟨x, rfl⟩ | hmem
  · exact ⟨ofPure x, huU, ⟨x, rfl⟩⟩
  · obtain ⟨x, hx⟩ := u.toUltrafilter.nonempty_of_mem hmem
    exact ⟨ofPure x, hx, ⟨x, rfl⟩⟩

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (KatetovDiscrete κ) = κ := by
  have hκinf : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  let D : Set (KatetovDiscrete κ) := range (ofPure (κ := κ))
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨{ofPure x}, isOpen_iff.mpr (by rintro u hu; exact Or.inl ⟨x, mem_singleton_iff.mp hu⟩),
      ?_⟩
    ext ⟨_, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  have hDinf : Infinite D :=
    Infinite.of_injective (fun x : κ.out ↦ (⟨ofPure x, ⟨x, rfl⟩⟩ : D))
      fun _ _ h ↦ ofPure_injective (congrArg Subtype.val h)
  have hDmk : #D = κ := by
    rw [Cardinal.mk_range_eq _ ofPure_injective, Cardinal.mk_out]
  have hDcard : card D = κ := by rw [card_eq_mk, hDmk]
  rw [← cellularity_dense_subtype (dense_ofPure κ)]
  refine le_antisymm ((cellularity_le_card D).trans hDcard.le) ?_
  let φ : D → Set D := fun d ↦ {d}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨d, rfl⟩; exact ⟨isOpen_discrete {d}, ⟨d, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ h))
  calc
    κ = #D := hDmk.symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ singleton_injective).symm
    _ ≤ cellularity D := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (KatetovDiscrete κ) = κ := by
  refine le_antisymm ?_ ((cellularity_eq hκ).ge.trans (cellularity_le_density _))
  rw [density_le_iff hκ]
  exact ⟨range (ofPure (κ := κ)), dense_ofPure κ,
    Cardinal.mk_range_le.trans (Cardinal.mk_out κ).le⟩

theorem character_le {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (KatetovDiscrete κ) ≤ (2 : Cardinal.{u}) ^ κ := by
  rw [character_le_iff (hκ.trans (Cardinal.cantor κ).le)]
  intro u
  by_cases hpure : ∃ x : κ.out, u = ofPure x
  · rcases hpure with ⟨x, rfl⟩
    refine ⟨{ {ofPure x} }, ?_, ?_, ?_⟩
    · rintro _ rfl
      exact ⟨isOpen_iff.mpr (by rintro v hv; exact Or.inl ⟨x, mem_singleton_iff.mp hv⟩), rfl⟩
    · intro U _ hxU; exact ⟨{ofPure x}, rfl, singleton_subset_iff.mpr hxU⟩
    · simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
      exact Cardinal.one_le_aleph0.trans (hκ.trans (Cardinal.cantor κ).le)
  · let B : Set (Set (KatetovDiscrete κ)) :=
      range fun A : {A : Set κ.out | A ∈ u.toUltrafilter} ↦
        insert u ((ofPure (κ := κ)) '' A.val)
    refine ⟨B, ?_, ?_, ?_⟩
    · rintro _ ⟨A, rfl⟩
      refine ⟨isOpen_iff.mpr fun v hv ↦ ?_, mem_insert _ _⟩
      rcases hv with rfl | ⟨x, _, rfl⟩
      · right
        exact Filter.mem_of_superset A.property (fun x hx ↦ Or.inr ⟨x, hx, rfl⟩)
      · exact Or.inl ⟨x, rfl⟩
    · intro U hU huU
      rcases isOpen_iff.mp hU u huU with hx | hmem
      · exact absurd hx hpure
      · refine ⟨insert u (ofPure '' (ofPure ⁻¹' U)), ⟨⟨ofPure ⁻¹' U, hmem⟩, rfl⟩, ?_⟩
        rintro v (rfl | ⟨x, hx, rfl⟩)
        · exact huU
        · exact hx
    · calc
        #B ≤ #{A : Set κ.out | A ∈ u.toUltrafilter} := Cardinal.mk_range_le
        _ ≤ #(Set κ.out) := Cardinal.mk_set_le _
        _ = 2 ^ κ := by rw [Cardinal.mk_set, Cardinal.mk_out]

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    lindelofDegree (KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  let F : Set (KatetovDiscrete κ) := (range (ofPure (κ := κ)))ᶜ
  have hFclosed : IsClosed F := by
    rw [← isOpen_compl_iff, compl_compl, isOpen_iff]
    rintro u ⟨x, rfl⟩; exact Or.inl ⟨x, rfl⟩
  have hFdisc : DiscreteTopology F := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨u, huF⟩
    rw [isOpen_induced_iff]
    let U : Set (KatetovDiscrete κ) := insert u (range (ofPure (κ := κ)))
    have hUopen : IsOpen U := by
      rw [isOpen_iff]
      rintro v (rfl | ⟨x, rfl⟩)
      · right
        have heq : (ofPure (κ := κ)) ⁻¹' U = Set.univ := by
          ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨x, rfl⟩⟩
        rw [heq]; exact Filter.univ_mem
      · exact Or.inl ⟨x, rfl⟩
    refine ⟨U, hUopen, ?_⟩
    ext ⟨v, hvF⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, U, mem_insert_iff]
    exact ⟨fun h ↦ h.resolve_right hvF, Or.inl⟩
  have hFcard : #F = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    have hsum : #(range (ofPure (κ := κ))) + #F = #(KatetovDiscrete κ) :=
      Cardinal.mk_sum_compl _
    have hDle : #(range (ofPure (κ := κ))) = κ := by
      rw [Cardinal.mk_range_eq _ ofPure_injective, Cardinal.mk_out]
    have htotal : #(KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
      have : Infinite (KatetovDiscrete κ) := infinite hκ
      rw [← card_eq_mk, card_eq hκ]
    rw [hDle, htotal] at hsum
    by_contra hne
    have hlt : #F < (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
      lt_of_le_of_ne ((Cardinal.mk_set_le F).trans htotal.le) hne
    have hκlt : κ < (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
      (Cardinal.cantor κ).trans (Cardinal.cantor _)
    have hadd : κ + #F < (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
      Cardinal.add_lt_of_lt (hκ.trans hκlt.le) hκlt hlt
    exact hadd.ne hsum
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ E : Set (KatetovDiscrete κ),
      IsClosed E ∧ DiscreteTopology E ∧ #E = μ} :=
    ⟨#(KatetovDiscrete κ), by rintro _ ⟨E, -, -, rfl⟩; exact Cardinal.mk_set_le E⟩
  calc
    (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) = #F := hFcard.symm
    _ ≤ extent (KatetovDiscrete κ) :=
      (le_csSup hbdd ⟨F, hFclosed, hFdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (KatetovDiscrete κ) := extent_le_lindelofDegree _

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (KatetovDiscrete κ) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
  refine le_antisymm ?_ ((lindelofDegree_eq hκ).ge.trans (lindelofDegree_le_weight _))
  refine (weight_le_max_card_character _).trans (max_le (card_eq hκ).le ?_)
  exact (character_le hκ).trans (Cardinal.cantor _).le

end KatetovDiscrete

/-! ### Family 9: General Alexandroff duplicate `AlexandroffDup X` -/

/-- The Alexandroff duplicate `AD(X)` of a space `X`: two copies of `X` (`inl x` and `inr x`),
where the right copy is isolated and a basic neighborhood of `inl x` is
`(inl '' V) ∪ (inr '' (V \ {x}))` for open `V ∋ x`. -/
structure AlexandroffDup (X : Type u) : Type u where
  /-- The underlying point in `X ⊕ X`. -/
  toSum : X ⊕ X

namespace AlexandroffDup

/-- The left (non-isolated) copy of `X` in `AlexandroffDup X`. -/
def inl {X : Type u} (x : X) : AlexandroffDup X := ⟨Sum.inl x⟩

/-- The right (isolated) copy of `X` in `AlexandroffDup X`. -/
def inr {X : Type u} (x : X) : AlexandroffDup X := ⟨Sum.inr x⟩

/-- The projection `AlexandroffDup X → X`. -/
def proj {X : Type u} (p : AlexandroffDup X) : X := Sum.elim id id p.toSum

theorem inl_injective {X : Type u} : Injective (inl (X := X)) :=
  fun _ _ h ↦ Sum.inl_injective (congrArg toSum h)

theorem inr_injective {X : Type u} : Injective (inr (X := X)) :=
  fun _ _ h ↦ Sum.inr_injective (congrArg toSum h)

theorem inl_ne_inr {X : Type u} (x y : X) : inl x ≠ inr y := by
  intro h; cases congrArg toSum h

theorem infinite {X : Type u} [Infinite X] : Infinite (AlexandroffDup X) :=
  Infinite.of_injective (inl (X := X)) inl_injective

variable {X : Type u} [TopologicalSpace X]

instance : TopologicalSpace (AlexandroffDup X) where
  IsOpen U := ∀ x : X, inl x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      (∀ y ∈ V, inl y ∈ U) ∧ (∀ y ∈ V, y ≠ x → inr y ∈ U)
  isOpen_univ := fun x _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hxV₁, hL₁, hR₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hxV₂, hL₂, hR₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hxV₁, hxV₂⟩,
      fun y hy ↦ ⟨hL₁ y hy.1, hL₂ y hy.2⟩,
      fun y hy hne ↦ ⟨hR₁ y hy.1 hne, hR₂ y hy.2 hne⟩⟩
  isOpen_sUnion S hS x hx := by
    rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
    obtain ⟨V, hV, hxV, hL, hR⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hy ↦ mem_sUnion.mpr ⟨U, hUS, hL y hy⟩,
      fun y hy hne ↦ mem_sUnion.mpr ⟨U, hUS, hR y hy hne⟩⟩

theorem isOpen_iff {U : Set (AlexandroffDup X)} :
    IsOpen U ↔ ∀ x : X, inl x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
        (∀ y ∈ V, inl y ∈ U) ∧ (∀ y ∈ V, y ≠ x → inr y ∈ U) := Iff.rfl

/-- Basic neighborhood of `inl x` determined by an open `V ∋ x`. -/
def basicNbhd (x : X) (V : Set X) : Set (AlexandroffDup X) :=
  (inl '' V) ∪ (inr '' (V \ {x}))

theorem isOpen_basicNbhd [T1Space X] {x : X} {V : Set X} (hV : IsOpen V) :
    IsOpen (basicNbhd x V) := by
  rw [isOpen_iff]
  rintro y (⟨z, hzV, hzy⟩ | ⟨z, -, hzy⟩)
  · have hEq : z = y := inl_injective hzy
    subst hEq
    by_cases hzx : z = x
    · subst hzx
      exact ⟨V, hV, hzV, fun w hw ↦ Or.inl ⟨w, hw, rfl⟩,
        fun w hw hne ↦ Or.inr ⟨w, ⟨hw, hne⟩, rfl⟩⟩
    · refine ⟨V \ {x}, hV.sdiff isClosed_singleton, ⟨hzV, hzx⟩,
        fun w hw ↦ Or.inl ⟨w, hw.1, rfl⟩, fun w hw _ ↦ Or.inr ⟨w, hw, rfl⟩⟩
  · exact absurd hzy (inl_ne_inr _ _).symm

theorem isOpen_singleton_inr (x : X) : IsOpen ({inr x} : Set (AlexandroffDup X)) := by
  rw [isOpen_iff]
  intro y hy
  exact absurd (mem_singleton_iff.mp hy) (inl_ne_inr y x)

instance [T2Space X] : T2Space (AlexandroffDup X) where
  t2 := by
    rintro ⟨x | x⟩ ⟨y | y⟩ hne
    · have hxy : x ≠ y := fun h ↦ hne (by subst h; rfl)
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
      refine ⟨basicNbhd x U, basicNbhd y V, isOpen_basicNbhd hU, isOpen_basicNbhd hV,
        Or.inl ⟨x, hxU, rfl⟩, Or.inl ⟨y, hyV, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro ⟨z | z⟩ hz₁ hz₂
      · rcases hz₁ with ⟨w₁, hw₁, h₁⟩ | ⟨_, _, h₁⟩
        · rcases hz₂ with ⟨w₂, hw₂, h₂⟩ | ⟨_, _, h₂⟩
          · have h1 : w₁ = z := inl_injective h₁
            have h2 : w₂ = z := inl_injective h₂
            exact Set.disjoint_left.mp hUV (h1 ▸ hw₁) (h2 ▸ hw₂)
          · exact absurd h₂ (inl_ne_inr _ _).symm
        · exact absurd h₁ (inl_ne_inr _ _).symm
      · rcases hz₁ with ⟨_, _, h₁⟩ | ⟨w₁, hw₁, h₁⟩
        · exact absurd h₁ (inl_ne_inr _ _)
        · rcases hz₂ with ⟨_, _, h₂⟩ | ⟨w₂, hw₂, h₂⟩
          · exact absurd h₂ (inl_ne_inr _ _)
          · have h1 : w₁ = z := inr_injective h₁
            have h2 : w₂ = z := inr_injective h₂
            exact Set.disjoint_left.mp hUV (h1 ▸ hw₁.1) (h2 ▸ hw₂.1)
    · by_cases hxy : x = y
      · subst hxy
        refine ⟨basicNbhd x Set.univ, {inr x}, isOpen_basicNbhd isOpen_univ,
          isOpen_singleton_inr x, Or.inl ⟨x, trivial, rfl⟩, rfl, ?_⟩
        rw [Set.disjoint_singleton_right]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.2 (inr_injective h)
      · refine ⟨basicNbhd x ({y}ᶜ), {inr y}, isOpen_basicNbhd isClosed_singleton.isOpen_compl,
          isOpen_singleton_inr y, Or.inl ⟨x, hxy, rfl⟩, rfl, ?_⟩
        rw [Set.disjoint_singleton_right]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.1 (inr_injective h)
    · by_cases hxy : y = x
      · subst hxy
        refine ⟨{inr y}, basicNbhd y Set.univ, isOpen_singleton_inr y,
          isOpen_basicNbhd isOpen_univ, rfl, Or.inl ⟨y, trivial, rfl⟩, ?_⟩
        rw [Set.disjoint_singleton_left]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.2 (inr_injective h)
      · refine ⟨{inr x}, basicNbhd y ({x}ᶜ), isOpen_singleton_inr x,
          isOpen_basicNbhd isClosed_singleton.isOpen_compl, rfl, Or.inl ⟨y, hxy, rfl⟩, ?_⟩
        rw [Set.disjoint_singleton_left]
        rintro (⟨_, _, h⟩ | ⟨z, hz, h⟩)
        · exact absurd h (inl_ne_inr _ _)
        · exact hz.1 (inr_injective h)
    · exact ⟨{inr x}, {inr y}, isOpen_singleton_inr x, isOpen_singleton_inr y,
        rfl, rfl, Set.disjoint_singleton.mpr hne⟩

omit [TopologicalSpace X] in
theorem card_eq [Infinite X] : card (AlexandroffDup X) = card X := by
  have : Infinite (AlexandroffDup X) := infinite
  rw [card_eq_mk, card_eq_mk]
  have e : AlexandroffDup X ≃ X ⊕ X := ⟨toSum, AlexandroffDup.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id,
    Cardinal.add_eq_max (Cardinal.aleph0_le_mk X), max_self]

theorem cellularity_eq [Infinite X] : cellularity (AlexandroffDup X) = card X := by
  refine le_antisymm ((cellularity_le_card _).trans card_eq.le) ?_
  let φ : X → Set (AlexandroffDup X) := fun x ↦ {inr x}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨x, rfl⟩; exact ⟨isOpen_singleton_inr x, ⟨inr x, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ (inr_injective h)))
  have hinj : Injective φ := fun _ _ h ↦ inr_injective (singleton_injective h)
  rw [card_eq_mk]
  calc
    #X = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (AlexandroffDup X) := mk_le_cellularity hopen hdisj

theorem density_eq [Infinite X] : density (AlexandroffDup X) = card X :=
  le_antisymm ((density_le_card _).trans card_eq.le)
    (cellularity_eq.ge.trans (cellularity_le_density _))

theorem continuous_proj : Continuous (proj (X := X)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  intro x hx
  exact ⟨V, hV, hx, fun y hy ↦ hy, fun y hy _ ↦ hy⟩

theorem lindelofDegree_eq : lindelofDegree (AlexandroffDup X) = lindelofDegree X := by
  refine le_antisymm ?_
    (lindelofDegree_le_of_continuous_surjective continuous_proj (fun x ↦ ⟨inl x, rfl⟩))
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree X)]
  intro 𝒰 h𝒰 hcov
  have hmem : ∀ x : X, ∃ u ∈ 𝒰, inl x ∈ u := fun x ↦
    mem_sUnion.mp (hcov.symm ▸ mem_univ (inl x))
  choose u₀ hu₀𝒰 hx₀ using hmem
  have hnbhd : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      (∀ y ∈ V, inl y ∈ u₀ x) ∧ (∀ y ∈ V, y ≠ x → inr y ∈ u₀ x) :=
    fun x ↦ isOpen_iff.mp (h𝒰 (u₀ x) (hu₀𝒰 x)) x (hx₀ x)
  choose V hV hxV hL hR using hnbhd
  have hVcov : ⋃₀ range V = Set.univ := by
    ext x; simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨V x, ⟨x, rfl⟩, hxV x⟩
  have hVopen : ∀ v ∈ range V, IsOpen v := by rintro _ ⟨x, rfl⟩; exact hV x
  obtain ⟨𝒲, h𝒲sub, h𝒲card, h𝒲cov⟩ := exists_subcover_mk_le_lindelofDegree hVopen hVcov
  choose pick hpick using fun w : 𝒲 ↦ h𝒲sub w.property
  let S : Set X := range pick
  have hScard : #S ≤ lindelofDegree X := Cardinal.mk_range_le.trans h𝒲card
  have hrmem : ∀ x : X, ∃ u ∈ 𝒰, inr x ∈ u := fun x ↦
    mem_sUnion.mp (hcov.symm ▸ mem_univ (inr x))
  choose u₁ hu₁𝒰 hx₁ using hrmem
  refine ⟨(u₀ '' S) ∪ (u₁ '' S), ?_, ?_, ?_⟩
  · refine union_subset ?_ ?_
    · rintro _ ⟨x, _, rfl⟩; exact hu₀𝒰 x
    · rintro _ ⟨x, _, rfl⟩; exact hu₁𝒰 x
  · calc
      #((u₀ '' S) ∪ (u₁ '' S) : Set (Set (AlexandroffDup X))) ≤ #(u₀ '' S) + #(u₁ '' S) :=
        Cardinal.mk_union_le _ _
      _ ≤ #S + #S := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
      _ ≤ lindelofDegree X + lindelofDegree X := add_le_add hScard hScard
      _ = lindelofDegree X :=
        (Cardinal.add_eq_max (aleph0_le_lindelofDegree X)).trans (max_self _)
  · ext ⟨y | y⟩
    · simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨w, hw𝒲, hyw⟩ := mem_sUnion.mp (h𝒲cov.symm ▸ mem_univ y)
      have hVw : V (pick ⟨w, hw𝒲⟩) = w := hpick ⟨w, hw𝒲⟩
      exact ⟨u₀ (pick ⟨w, hw𝒲⟩), Or.inl ⟨pick ⟨w, hw𝒲⟩, ⟨⟨w, hw𝒲⟩, rfl⟩, rfl⟩,
        hL _ y (hVw.symm ▸ hyw)⟩
    · simp only [mem_sUnion, mem_univ, iff_true]
      by_cases hyS : y ∈ S
      · exact ⟨u₁ y, Or.inr ⟨y, hyS, rfl⟩, hx₁ y⟩
      · obtain ⟨w, hw𝒲, hyw⟩ := mem_sUnion.mp (h𝒲cov.symm ▸ mem_univ y)
        have hVw : V (pick ⟨w, hw𝒲⟩) = w := hpick ⟨w, hw𝒲⟩
        have hyx : y ≠ pick ⟨w, hw𝒲⟩ := fun h ↦ hyS (h ▸ ⟨⟨w, hw𝒲⟩, rfl⟩)
        exact ⟨u₀ (pick ⟨w, hw𝒲⟩), Or.inl ⟨pick ⟨w, hw𝒲⟩, ⟨⟨w, hw𝒲⟩, rfl⟩, rfl⟩,
          hR _ y (hVw.symm ▸ hyw) hyx⟩

theorem character_eq [T1Space X] : character (AlexandroffDup X) = character X := by
  refine le_antisymm ?_ ?_
  · rw [character_le_iff (aleph0_le_character X)]
    rintro ⟨x | x⟩
    · obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := X) x
      refine ⟨basicNbhd x '' B, ?_, ?_, ?_⟩
      · rintro _ ⟨V, hVB, rfl⟩
        exact ⟨isOpen_basicNbhd (hopen V hVB).1, Or.inl ⟨x, (hopen V hVB).2, rfl⟩⟩
      · intro U hU hxU
        obtain ⟨W, hW, hxW, hL, hR⟩ := isOpen_iff.mp hU x hxU
        obtain ⟨V, hVB, hVW⟩ := hbase W hW hxW
        refine ⟨basicNbhd x V, ⟨V, hVB, rfl⟩, ?_⟩
        rintro _ (⟨y, hyV, rfl⟩ | ⟨y, hyV, rfl⟩)
        · exact hL y (hVW hyV)
        · exact hR y (hVW hyV.1) hyV.2
      · exact Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character x)
    · refine ⟨{ {inr x} }, ?_, ?_, ?_⟩
      · rintro _ rfl; exact ⟨isOpen_singleton_inr x, rfl⟩
      · intro U _ hxU; exact ⟨{inr x}, rfl, singleton_subset_iff.mpr hxU⟩
      · simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
        exact Cardinal.one_le_aleph0.trans (aleph0_le_character X)
  · rw [character_le_iff (aleph0_le_character (AlexandroffDup X))]
    intro x
    obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := AlexandroffDup X) (inl x)
    have hpre_open : ∀ U : Set (AlexandroffDup X), IsOpen U →
        IsOpen ((inl (X := X)) ⁻¹' U) := by
      intro U hU
      rw [isOpen_iff_forall_mem_open]
      intro y hy
      obtain ⟨V, hV, hyV, hL, -⟩ := isOpen_iff.mp hU y hy
      exact ⟨V, fun z hz ↦ hL z hz, hV, hyV⟩
    refine ⟨(fun U ↦ (inl (X := X)) ⁻¹' U) '' B, ?_, ?_, ?_⟩
    · rintro _ ⟨U, hUB, rfl⟩
      exact ⟨hpre_open U (hopen U hUB).1, (hopen U hUB).2⟩
    · intro V hV hxV
      have hWopen : IsOpen ((proj (X := X)) ⁻¹' V) := hV.preimage continuous_proj
      obtain ⟨U, hUB, hUW⟩ := hbase _ hWopen hxV
      exact ⟨inl ⁻¹' U, ⟨U, hUB, rfl⟩, fun y hy ↦ hUW hy⟩
    · exact Cardinal.mk_image_le.trans (hcard.symm ▸ localCharacter_le_character (inl x))

theorem weight_eq [T1Space X] [Infinite X] :
    weight (AlexandroffDup X) = max (card X) (weight X) := by
  refine le_antisymm ?_
    (max_le (cellularity_eq.ge.trans ((cellularity_le_density _).trans (density_le_weight _))) ?_)
  · obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
    let B₁ : Set (Set (AlexandroffDup X)) := range fun x : X ↦ {inr x}
    let B₂ : Set (Set (AlexandroffDup X)) := range fun p : X × B ↦ basicNbhd p.1 p.2.val
    rw [weight_le_iff ((aleph0_le_card X).trans (le_max_left _ _))]
    refine ⟨B₁ ∪ B₂, ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · rintro U (⟨x, rfl⟩ | ⟨⟨x, V⟩, rfl⟩)
        · exact isOpen_singleton_inr x
        · exact isOpen_basicNbhd (hB.isOpen V.property)
      · rintro ⟨x | x⟩ U hxU hU
        · obtain ⟨W, hW, hxW, hL, hR⟩ := isOpen_iff.mp hU x hxU
          obtain ⟨V, hVB, hxV, hVW⟩ := hB.exists_subset_of_mem_open hxW hW
          refine ⟨basicNbhd x V, Or.inr ⟨(x, ⟨V, hVB⟩), rfl⟩, Or.inl ⟨x, hxV, rfl⟩, ?_⟩
          rintro _ (⟨y, hyV, rfl⟩ | ⟨y, hyV, rfl⟩)
          · exact hL y (hVW hyV)
          · exact hR y (hVW hyV.1) hyV.2
        · exact ⟨{inr x}, Or.inl ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
    · have hB₁ : #B₁ ≤ card X := by rw [card_eq_mk]; exact Cardinal.mk_range_le
      have hB₂ : #B₂ ≤ max (card X) (weight X) := by
        calc
          #B₂ ≤ #(X × B) := Cardinal.mk_range_le
          _ = #X * #B := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
          _ ≤ card X * weight X := mul_le_mul' (card_eq_mk (X := X)).ge hBcard
          _ = max (card X) (weight X) :=
            Cardinal.mul_eq_max (aleph0_le_card X) (aleph0_le_weight X)
      calc
        #(B₁ ∪ B₂ : Set (Set (AlexandroffDup X))) ≤ #B₁ + #B₂ := Cardinal.mk_union_le _ _
        _ ≤ max (card X) (weight X) + max (card X) (weight X) :=
          add_le_add (hB₁.trans (le_max_left _ _)) hB₂
        _ = max (card X) (weight X) :=
          (Cardinal.add_eq_max ((aleph0_le_card X).trans (le_max_left _ _))).trans (max_self _)
  · obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (AlexandroffDup X)
    have hpre_open : ∀ U : Set (AlexandroffDup X), IsOpen U →
        IsOpen ((inl (X := X)) ⁻¹' U) := by
      intro U hU
      rw [isOpen_iff_forall_mem_open]
      intro y hy
      obtain ⟨V, hV, hyV, hL, -⟩ := isOpen_iff.mp hU y hy
      exact ⟨V, fun z hz ↦ hL z hz, hV, hyV⟩
    rw [weight_le_iff (aleph0_le_weight (AlexandroffDup X))]
    refine ⟨(fun U ↦ (inl (X := X)) ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBcard⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hUB, rfl⟩; exact hpre_open U (hB.isOpen hUB)
    · intro x V hxV hV
      have hWopen : IsOpen ((proj (X := X)) ⁻¹' V) := hV.preimage continuous_proj
      obtain ⟨U, hUB, hxU, hUW⟩ :=
        hB.exists_subset_of_mem_open (show inl x ∈ proj ⁻¹' V from hxV) hWopen
      exact ⟨inl ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, fun y hy ↦ hUW hy⟩

end AlexandroffDup

/-! ### Family 10: General Pixley–Roy hyperspace `PixleyRoy X` -/

/-- For any type `α`, `#(Finset α) ≤ max ℵ₀ #α`. -/
theorem mk_finset_le_max_aleph0 (α : Type u) : #(Finset α) ≤ max (ℵ₀ : Cardinal.{u}) #α := by
  classical
  have hsurj : Surjective (List.toFinset : List α → Finset α) := fun F ↦ ⟨F.toList, by simp⟩
  by_cases hinf : Infinite α
  · calc
      #(Finset α) ≤ #(List α) := Cardinal.mk_le_of_surjective hsurj
      _ = #α := Cardinal.mk_list_eq_mk α
      _ ≤ max ℵ₀ #α := le_max_right _ _
  · have hfin : Finite α := not_infinite_iff_finite.mp hinf
    let : Fintype α := Fintype.ofFinite α
    exact (Cardinal.lt_aleph0_of_finite _).le.trans (le_max_left _ _)

/-- The Pixley–Roy hyperspace of `X`: underlying points are finite subsets of `X`, with basic
open neighborhoods `[F, V] = {G | F ⊆ G ∧ (G : Set X) ⊆ V}` for open `V ⊇ F`. -/
structure PixleyRoy (X : Type u) : Type u where
  /-- The underlying finite subset of `X`. -/
  toFinset : Finset X

namespace PixleyRoy

/-- The singleton point `{x}` in `PixleyRoy X`. -/
def single {X : Type u} (x : X) : PixleyRoy X := ⟨{x}⟩

theorem single_injective {X : Type u} : Injective (single (X := X)) :=
  fun _ _ h ↦ Finset.singleton_injective (congrArg toFinset h)

theorem infinite {X : Type u} [Infinite X] : Infinite (PixleyRoy X) :=
  Infinite.of_injective (single (X := X)) single_injective

variable {X : Type u} [TopologicalSpace X]

/-- The basic Pixley–Roy interval `[F, V]`. -/
def interval (F : Finset X) (V : Set X) : Set (PixleyRoy X) :=
  {G : PixleyRoy X | F ⊆ G.toFinset ∧ (G.toFinset : Set X) ⊆ V}

instance : TopologicalSpace (PixleyRoy X) where
  IsOpen U := ∀ F ∈ U, ∃ V : Set X, IsOpen V ∧ (F.toFinset : Set X) ⊆ V ∧
    interval F.toFinset V ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨Set.univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ F hF := by
    obtain ⟨V₁, hV₁, hFV₁, hI₁⟩ := h₁ F hF.1
    obtain ⟨V₂, hV₂, hFV₂, hI₂⟩ := h₂ F hF.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, subset_inter hFV₁ hFV₂, fun G hG ↦ ?_⟩
    exact ⟨hI₁ ⟨hG.1, hG.2.trans inter_subset_left⟩, hI₂ ⟨hG.1, hG.2.trans inter_subset_right⟩⟩
  isOpen_sUnion S hS F hF := by
    rcases mem_sUnion.mp hF with ⟨U, hUS, hFU⟩
    obtain ⟨V, hV, hFV, hIU⟩ := hS U hUS F hFU
    exact ⟨V, hV, hFV, hIU.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {U : Set (PixleyRoy X)} :
    IsOpen U ↔ ∀ F ∈ U, ∃ V : Set X, IsOpen V ∧ (F.toFinset : Set X) ⊆ V ∧
      interval F.toFinset V ⊆ U := Iff.rfl

theorem isOpen_interval (F : Finset X) {V : Set X} (hV : IsOpen V) :
    IsOpen (interval F V) := by
  rw [isOpen_iff]
  intro G hG
  exact ⟨V, hV, hG.2, fun H hH ↦ ⟨hG.1.trans hH.1, hH.2⟩⟩

instance [T1Space X] : T2Space (PixleyRoy X) where
  t2 F G hne := by
    have hdiff : (∃ x ∈ F.toFinset, x ∉ G.toFinset) ∨ (∃ x ∈ G.toFinset, x ∉ F.toFinset) := by
      by_contra hall
      push Not at hall
      apply hne
      cases F; cases G
      congr 1
      ext x
      exact ⟨hall.1 x, hall.2 x⟩
    rcases hdiff with ⟨x, hxF, hxG⟩ | ⟨x, hxG, hxF⟩
    · refine ⟨interval F.toFinset Set.univ, interval G.toFinset ({x}ᶜ),
        isOpen_interval _ isOpen_univ, isOpen_interval _ isClosed_singleton.isOpen_compl,
        ⟨Subset.rfl, subset_univ _⟩, ⟨Subset.rfl, fun y hy hyx ↦ hxG (hyx ▸ hy)⟩, ?_⟩
      rw [Set.disjoint_left]
      intro H hHF hHG
      exact hHG.2 (hHF.1 hxF) rfl
    · refine ⟨interval F.toFinset ({x}ᶜ), interval G.toFinset Set.univ,
        isOpen_interval _ isClosed_singleton.isOpen_compl, isOpen_interval _ isOpen_univ,
        ⟨Subset.rfl, fun y hy hyx ↦ hxF (hyx ▸ hy)⟩, ⟨Subset.rfl, subset_univ _⟩, ?_⟩
      rw [Set.disjoint_left]
      intro H hHF hHG
      exact hHF.2 (hHG.1 hxG) rfl

omit [TopologicalSpace X] in
theorem card_eq [Infinite X] : card (PixleyRoy X) = card X := by
  have : Infinite (PixleyRoy X) := infinite
  rw [card_eq_mk, card_eq_mk]
  have e : PixleyRoy X ≃ Finset X := ⟨toFinset, PixleyRoy.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e]
  exact le_antisymm
    ((mk_finset_le_max_aleph0 X).trans (max_le (Cardinal.aleph0_le_mk X) le_rfl))
    (Cardinal.mk_le_of_injective (f := (fun x : X ↦ ({x} : Finset X))) Finset.singleton_injective)

theorem character_le : character (PixleyRoy X) ≤ weight X := by
  classical
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  rw [character_le_iff (aleph0_le_weight X)]
  intro F
  let idx : Set (Finset B) := {S : Finset B | (F.toFinset : Set X) ⊆ ⋃ b ∈ S, b.val}
  let φ : idx → Set (PixleyRoy X) := fun S ↦ interval F.toFinset (⋃ b ∈ S.val, b.val)
  refine ⟨range φ, ?_, ?_, ?_⟩
  · rintro _ ⟨S, rfl⟩
    exact ⟨isOpen_interval F.toFinset (isOpen_biUnion fun b _ ↦ hB.isOpen b.property),
      ⟨Subset.rfl, S.property⟩⟩
  · intro U hU hFU
    obtain ⟨V, hV, hFV, hIV⟩ := isOpen_iff.mp hU F hFU
    have hcov : ∀ x : F.toFinset, ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ V := fun x ↦ by
      obtain ⟨b, hbB, hxb, hbV⟩ := hB.exists_subset_of_mem_open (hFV x.property) hV
      exact ⟨⟨b, hbB⟩, hxb, hbV⟩
    choose b hxb hbV using hcov
    let S : Finset B := F.toFinset.attach.image b
    have hFS : (F.toFinset : Set X) ⊆ ⋃ c ∈ S, c.val := by
      intro x hx
      exact mem_iUnion₂.mpr ⟨b ⟨x, hx⟩, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩,
        hxb ⟨x, hx⟩⟩
    have hSV : (⋃ c ∈ S, c.val) ⊆ V := by
      refine iUnion₂_subset fun c hc ↦ ?_
      rcases Finset.mem_image.mp hc with ⟨x, _, rfl⟩
      exact hbV x
    refine ⟨φ ⟨S, hFS⟩, ⟨⟨S, hFS⟩, rfl⟩, ?_⟩
    exact fun G hG ↦ hIV ⟨hG.1, hG.2.trans hSV⟩
  · calc
      #(range φ) ≤ #idx := Cardinal.mk_range_le
      _ ≤ #(Finset B) := Cardinal.mk_set_le _
      _ ≤ max ℵ₀ #B := mk_finset_le_max_aleph0 B
      _ ≤ weight X := max_le (aleph0_le_weight X) hBcard

theorem cellularity_le : cellularity (PixleyRoy X) ≤ weight X := by
  classical
  obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight X
  rw [cellularity_le_iff (aleph0_le_weight X)]
  intro 𝒰 hopen hdisj
  have hwit : ∀ U : 𝒰, ∃ (F : Finset X) (S : Finset B),
      (F : Set X) ⊆ (⋃ b ∈ S, b.val) ∧ interval F (⋃ b ∈ S, b.val) ⊆ U.val := by
    intro U
    obtain ⟨F, hFU⟩ := (hopen U.val U.property).2
    obtain ⟨V, hV, hFV, hIV⟩ := isOpen_iff.mp (hopen U.val U.property).1 F hFU
    have hcov : ∀ x : F.toFinset, ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ V := fun x ↦ by
      obtain ⟨b, hbB, hxb, hbV⟩ := hB.exists_subset_of_mem_open (hFV x.property) hV
      exact ⟨⟨b, hbB⟩, hxb, hbV⟩
    choose b hxb hbV using hcov
    let S : Finset B := F.toFinset.attach.image b
    have hFS : (F.toFinset : Set X) ⊆ ⋃ c ∈ S, c.val := by
      intro x hx
      exact mem_iUnion₂.mpr ⟨b ⟨x, hx⟩, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩,
        hxb ⟨x, hx⟩⟩
    have hSV : (⋃ c ∈ S, c.val) ⊆ V := by
      refine iUnion₂_subset fun c hc ↦ ?_
      rcases Finset.mem_image.mp hc with ⟨x, _, rfl⟩
      exact hbV x
    exact ⟨F.toFinset, S, hFS, fun G hG ↦ hIV ⟨hG.1, hG.2.trans hSV⟩⟩
  choose F S hFS hIS using hwit
  have hinj : Injective S := by
    intro U₁ U₂ hEq
    by_contra hne
    have hdisj12 : Disjoint U₁.val U₂.val :=
      hdisj U₁.property U₂.property (fun h ↦ hne (Subtype.ext h))
    let H : PixleyRoy X := ⟨F U₁ ∪ F U₂⟩
    have hH1 : H ∈ interval (F U₁) (⋃ b ∈ S U₁, b.val) := by
      refine ⟨Finset.subset_union_left, ?_⟩
      change ((F U₁ ∪ F U₂ : Finset X) : Set X) ⊆ _
      rw [Finset.coe_union]
      exact union_subset (hFS U₁) (hEq ▸ hFS U₂)
    have hH2 : H ∈ interval (F U₂) (⋃ b ∈ S U₂, b.val) := by
      refine ⟨Finset.subset_union_right, ?_⟩
      change ((F U₁ ∪ F U₂ : Finset X) : Set X) ⊆ _
      rw [Finset.coe_union]
      exact union_subset (hEq ▸ hFS U₁) (hFS U₂)
    exact Set.disjoint_left.mp hdisj12 (hIS U₁ hH1) (hIS U₂ hH2)
  calc
    #𝒰 ≤ #(Finset B) := Cardinal.mk_le_of_injective hinj
    _ ≤ max ℵ₀ #B := mk_finset_le_max_aleph0 B
    _ ≤ weight X := max_le (aleph0_le_weight X) hBcard

theorem density_eq [Infinite X] : density (PixleyRoy X) = card X := by
  refine le_antisymm ((density_le_card _).trans card_eq.le) ?_
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_mk_le_density (PixleyRoy X)
  have hcov : (Set.univ : Set X) ⊆ ⋃ G : D, (G.val.toFinset : Set X) := by
    intro x _
    have hne : (D ∩ interval {x} Set.univ).Nonempty := by
      have h := dense_iff_inter_open.mp hDdense (interval {x} Set.univ)
        (isOpen_interval {x} isOpen_univ) ⟨single x, Subset.rfl, subset_univ _⟩
      simpa only [Set.inter_comm] using h
    obtain ⟨G, hGD, hGI⟩ := hne
    exact mem_iUnion.mpr ⟨⟨G, hGD⟩, hGI.1 (Finset.mem_singleton_self x)⟩
  have hfin : ∀ G : D, #(G.val.toFinset : Set X) ≤ (ℵ₀ : Cardinal.{u}) :=
    fun G ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : #X ≤ #D * (ℵ₀ : Cardinal.{u}) := by
    calc
      #X = #(Set.univ : Set X) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ G : D, (G.val.toFinset : Set X)) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #D * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ G : D, (G.val.toFinset : Set X)) → (⋃ G : D, (G.val.toFinset : Set X)) :=
          fun q ↦ ⟨q.2.val, mem_iUnion.mpr ⟨q.1, q.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨x, hx⟩
          rcases mem_iUnion.mp hx with ⟨G, hG⟩
          exact ⟨⟨G, ⟨x, hG⟩⟩, rfl⟩
        calc
          #(⋃ G : D, (G.val.toFinset : Set X)) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun G : D ↦ #(G.val.toFinset : Set X)) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfin
          _ = #D * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  rw [card_eq_mk]
  calc
    #X ≤ #D * (ℵ₀ : Cardinal.{u}) := hle
    _ ≤ density (PixleyRoy X) * (ℵ₀ : Cardinal.{u}) := mul_le_mul' hDcard le_rfl
    _ = density (PixleyRoy X) :=
      (Cardinal.mul_eq_max (aleph0_le_density _) le_rfl).trans (max_eq_left (aleph0_le_density _))

theorem lindelofDegree_eq [Infinite X] : lindelofDegree (PixleyRoy X) = card X := by
  refine le_antisymm ((lindelofDegree_le_card _).trans card_eq.le) ?_
  let E : Set (PixleyRoy X) := range (single (X := X))
  have hEclosed : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff]
    intro G hG
    by_cases hGempty : G.toFinset = ∅
    · refine ⟨∅, isOpen_empty, by simp [hGempty], fun H hH hHE ↦ ?_⟩
      rcases hHE with ⟨x, hx⟩
      have hxH : x ∈ (H.toFinset : Set X) := by
        rw [← hx]; exact Finset.mem_singleton_self x
      exact hH.2 hxH
    · refine ⟨Set.univ, isOpen_univ, subset_univ _, fun H hH hHE ↦ ?_⟩
      rcases hHE with ⟨x, hx⟩
      have hGsub : G.toFinset ⊆ {x} := by rw [← hx] at hH; exact hH.1
      rcases Finset.subset_singleton_iff.mp hGsub with h0 | h1
      · exact hGempty h0
      · exact hG ⟨x, by cases G; simp only [single]; exact congrArg PixleyRoy.mk h1.symm⟩
  have hEdisc : DiscreteTopology E := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨interval {x} Set.univ, isOpen_interval {x} isOpen_univ, ?_⟩
    ext ⟨_, y, rfl⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, interval, mem_ofPred_eq, single,
      Finset.singleton_subset_iff, Finset.mem_singleton, subset_univ, and_true]
    constructor
    · rintro rfl; rfl
    · intro h; exact (Finset.singleton_injective (congrArg toFinset h)).symm
  have hbdd : BddAbove {μ : Cardinal.{u} | ∃ F : Set (PixleyRoy X),
      IsClosed F ∧ DiscreteTopology F ∧ #F = μ} :=
    ⟨#(PixleyRoy X), by rintro _ ⟨F, -, -, rfl⟩; exact Cardinal.mk_set_le F⟩
  rw [card_eq_mk]
  calc
    #X = #E := (Cardinal.mk_range_eq _ single_injective).symm
    _ ≤ extent (PixleyRoy X) := (le_csSup hbdd ⟨E, hEclosed, hEdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (PixleyRoy X) := extent_le_lindelofDegree _

theorem weight_eq_of_weight_le_card [Infinite X] (h : weight X ≤ card X) :
    weight (PixleyRoy X) = card X :=
  le_antisymm
    ((weight_le_max_card_character _).trans (max_le card_eq.le (character_le.trans h)))
    (density_eq.ge.trans (density_le_weight _))

end PixleyRoy

/-! ### Family 11: Subspaces of the Sorgenfrey line `SorgenfreySub κ` (in `Type 0`) -/

section SorgenfreyAndNiemytzki

open scoped SorgenfreyLine

/-- Chosen subset of `SorgenfreyLine` of cardinality `κ` for `κ ≤ 𝔠`. -/
noncomputable def sorgenfreySubset (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) :
    Set ℝₗ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝₗ by simpa [SorgenfreyLine, Cardinal.mk_real] using hκ)).choose

theorem mk_sorgenfreySubset {κ : Cardinal.{0}} (hκ : κ ≤ Cardinal.continuum) :
    #(sorgenfreySubset κ hκ) = κ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝₗ by simpa [SorgenfreyLine, Cardinal.mk_real] using hκ)).choose_spec

/-- Carrier of `SorgenfreySub κ`: `ℚ` together with a `κ`-sized subset of `ℝₗ`. -/
noncomputable def sorgenfreySubCarrier (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) :
    Set ℝₗ :=
  range ((↑) : ℚ → ℝₗ) ∪ sorgenfreySubset κ hκ

/-- A subspace of the Sorgenfrey line of cardinality `κ` (`ℵ₀ ≤ κ ≤ 𝔠`), with exact Classic Six
vector `(ℵ₀, ℵ₀, κ, ℵ₀, ℵ₀, κ)`. -/
abbrev SorgenfreySub (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) : Type :=
  sorgenfreySubCarrier κ hκ

namespace SorgenfreySub

theorem infinite {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    Infinite (SorgenfreySub κ hκ₂) := by
  refine Infinite.of_injective
    (fun q : ℚ ↦ (⟨(q : ℝₗ), Or.inl ⟨q, rfl⟩⟩ : SorgenfreySub κ hκ₂)) ?_
  intro a b h
  exact Rat.cast_injective (congrArg Subtype.val h)

theorem card_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : card (SorgenfreySub κ hκ₂) = κ := by
  have : Infinite (SorgenfreySub κ hκ₂) := infinite hκ₂
  rw [card_eq_mk]
  refine le_antisymm ?_ ?_
  · calc
      #(sorgenfreySubCarrier κ hκ₂) ≤ #(range ((↑) : ℚ → ℝₗ)) + #(sorgenfreySubset κ hκ₂) :=
        Cardinal.mk_union_le _ _
      _ ≤ #ℚ + κ := add_le_add Cardinal.mk_range_le (mk_sorgenfreySubset hκ₂).le
      _ ≤ ℵ₀ + κ := add_le_add (Cardinal.mk_le_aleph0 (α := ℚ)) le_rfl
      _ = κ := (Cardinal.add_eq_max le_rfl).trans (max_eq_right hκ₁)
  · calc
      κ = #(sorgenfreySubset κ hκ₂) := (mk_sorgenfreySubset hκ₂).symm
      _ ≤ #(sorgenfreySubCarrier κ hκ₂) := Cardinal.mk_le_mk_of_subset subset_union_right

theorem density_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    density (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_density _)
  rw [density_le_iff le_rfl]
  let D : Set (SorgenfreySub κ hκ₂) :=
    range fun q : ℚ ↦ (⟨(q : ℝₗ), Or.inl ⟨q, rfl⟩⟩ : SorgenfreySub κ hκ₂)
  refine ⟨D, ?_, Cardinal.mk_range_le.trans (Cardinal.mk_le_aleph0 (α := ℚ))⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
  obtain ⟨y, hxy, hyV⟩ := SorgenfreyLine.isOpen_iff.mp hV x.val hxU
  obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
  exact ⟨⟨(q : ℝₗ), Or.inl ⟨q, rfl⟩⟩, hyV ⟨hxq.le, hqy⟩, ⟨q, rfl⟩⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    cellularity (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans (density_eq hκ₂).le) (aleph0_le_cellularity _)

theorem character_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    character (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  character_eq_aleph0_iff.mpr inferInstance

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    lindelofDegree (SorgenfreySub κ hκ₂) = (ℵ₀ : Cardinal.{0}) := by
  have hL : IsLindelof (sorgenfreySubCarrier κ hκ₂) :=
    SorgenfreyLine.instHereditarilyLindelofSpace.isHereditarilyLindelof_univ _ (subset_univ _)
  have : LindelofSpace (SorgenfreySub κ hκ₂) := isLindelof_iff_lindelofSpace.mp hL
  exact lindelofDegree_eq_aleph0_iff.mpr this

theorem weight_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : weight (SorgenfreySub κ hκ₂) = κ := by
  refine le_antisymm ?_ ?_
  · calc
      weight (SorgenfreySub κ hκ₂) ≤ max (card (SorgenfreySub κ hκ₂))
          (character (SorgenfreySub κ hκ₂)) := weight_le_max_card_character _
      _ = max κ ℵ₀ := by rw [card_eq hκ₁ hκ₂, character_eq hκ₂]
      _ = κ := max_eq_left hκ₁
  · obtain ⟨B, hB, hBcard⟩ := exists_basis_mk_le_weight (SorgenfreySub κ hκ₂)
    have hchoose : ∀ x : SorgenfreySub κ hκ₂, ∃ b : B,
        x ∈ b.val ∧ b.val ⊆ Subtype.val ⁻¹' Ico x.val (x.val + 1) := by
      intro x
      have hopen : IsOpen (Subtype.val ⁻¹' Ico x.val (x.val + 1) : Set (SorgenfreySub κ hκ₂)) :=
        (SorgenfreyLine.isClopen_Ico x.val (x.val + 1)).isOpen.preimage continuous_subtypeVal
      have hxmem : x ∈ Subtype.val ⁻¹' Ico x.val (x.val + 1) :=
        ⟨le_rfl, lt_add_one x.val⟩
      obtain ⟨b, hbB, hxb, hbsub⟩ := hB.exists_subset_of_mem_open hxmem hopen
      exact ⟨⟨b, hbB⟩, hxb, hbsub⟩
    choose f hxf hfsub using hchoose
    have hinj : Injective f := by
      intro x y hEq
      have hx_in_y : x ∈ (f y).val := hEq ▸ hxf x
      have hy_in_x : y ∈ (f x).val := hEq.symm ▸ hxf y
      have hle1 : y.val ≤ x.val := (hfsub y hx_in_y).1
      have hle2 : x.val ≤ y.val := (hfsub x hy_in_x).1
      exact Subtype.ext (le_antisymm hle2 hle1)
    have : Infinite (SorgenfreySub κ hκ₂) := infinite hκ₂
    calc
      κ = #(SorgenfreySub κ hκ₂) := by rw [← card_eq_mk, card_eq hκ₁ hκ₂]
      _ ≤ #B := Cardinal.mk_le_of_injective hinj
      _ ≤ weight (SorgenfreySub κ hκ₂) := hBcard

end SorgenfreySub

/-! ### Family 12: Subspaces of the Niemytzki plane `NiemytzkiSub κ` (in `Type 0`) -/

/-- Chosen subset of `ℝ` of cardinality `κ` for `κ ≤ 𝔠`. -/
noncomputable def realSubset (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) : Set ℝ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝ by simpa [Cardinal.mk_real] using hκ)).choose

theorem mk_realSubset {κ : Cardinal.{0}} (hκ : κ ≤ Cardinal.continuum) :
    #(realSubset κ hκ) = κ :=
  (Cardinal.le_mk_iff_exists_set.mp
    (show κ ≤ #ℝ by simpa [Cardinal.mk_real] using hκ)).choose_spec

/-- The countable dense set of rational points in the open upper half-plane of `Niemytzki`. -/
noncomputable def niemytzkiRatUpper : Set Niemytzki :=
  range fun q : ℚ × {r : ℚ // (0 : ℚ) < r} ↦ Niemytzki.ofPlane ((q.1 : ℝ), (q.2.val : ℝ))

theorem dense_niemytzkiRatUpper : Dense niemytzkiRatUpper := by
  rw [dense_iff_inter_open]
  intro U hU ⟨p, hpU⟩
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt hp⟩
    obtain ⟨r, hr, hsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hpU)
    have hDopen : IsOpen (Niemytzki.planeDisc x r) := Niemytzki.isOpen_planeDisc x r
    have hDmem : (x, r) ∈ Niemytzki.planeDisc x r := by
      simp only [Niemytzki.planeDisc, mem_ofPred_eq, sub_self, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow, zero_add]
      nlinarith
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hDopen (x, r) hDmem
    have hδ : 0 < min ε (r / 2) := lt_min hε (half_pos hr)
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show x - ε / 2 < x + ε / 2 by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show r - min ε (r / 2) / 2 < r by linarith)
    have hbreal : (0 : ℝ) < (b : ℝ) := by linarith [min_le_right ε (r / 2)]
    have hbpos : (0 : ℚ) < b := by exact_mod_cast hbreal
    have hdist : dist ((a : ℝ), (b : ℝ)) (x, r) < ε := by
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      refine max_lt (abs_lt.mpr ⟨by linarith, by linarith⟩) ?_
      have h1 : r - (b : ℝ) < ε := by linarith [min_le_left ε (r / 2)]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    have hqdisc : Niemytzki.ofPlane ((a : ℝ), (b : ℝ)) ∈ Niemytzki.disc x r := by
      rw [Niemytzki.ofPlane_mem_disc_iff (show (0 : ℝ) ≤ ((a : ℝ), (b : ℝ)).2 from hbreal.le)]
      exact hball hdist
    exact ⟨Niemytzki.ofPlane ((a : ℝ), (b : ℝ)), hsub (Or.inr hqdisc), ⟨(a, ⟨b, hbpos⟩), rfl⟩⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)
    have hmem : U ∈ Filter.comap Niemytzki.toPlane (𝓝 p.toPlane) := by
      rw [← Niemytzki.nhds_of_pos hpos]; exact hU.mem_nhds hpU
    obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.mp hmem
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hV
    have hδ : 0 < min ε (p.toPlane.2 / 2) := lt_min hε (half_pos hpos)
    obtain ⟨a, ha1, ha2⟩ :=
      exists_rat_btwn (show p.toPlane.1 - ε / 2 < p.toPlane.1 + ε / 2 by linarith)
    obtain ⟨b, hb1, hb2⟩ :=
      exists_rat_btwn (show p.toPlane.2 - min ε (p.toPlane.2 / 2) / 2 < p.toPlane.2 by linarith)
    have hbreal : (0 : ℝ) < (b : ℝ) := by linarith [min_le_right ε (p.toPlane.2 / 2)]
    have hbpos : (0 : ℚ) < b := by exact_mod_cast hbreal
    have hdist : dist ((a : ℝ), (b : ℝ)) p.toPlane < ε := by
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      refine max_lt (abs_lt.mpr ⟨by linarith, by linarith⟩) ?_
      have h1 : p.toPlane.2 - (b : ℝ) < ε := by linarith [min_le_left ε (p.toPlane.2 / 2)]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    refine ⟨Niemytzki.ofPlane ((a : ℝ), (b : ℝ)), ?_, ⟨(a, ⟨b, hbpos⟩), rfl⟩⟩
    apply hVU
    change (Niemytzki.ofPlane ((a : ℝ), (b : ℝ))).toPlane ∈ V
    rw [Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ ((a : ℝ), (b : ℝ)).2 from hbreal.le)]
    exact hball hdist

/-- Carrier of `NiemytzkiSub κ`: rational upper-half-plane points plus `κ` points on the axis. -/
noncomputable def niemytzkiSubCarrier (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) :
    Set Niemytzki :=
  niemytzkiRatUpper ∪ (Niemytzki.axisPt '' realSubset κ hκ)

/-- A subspace of the Niemytzki plane of cardinality `κ` (`ℵ₀ ≤ κ ≤ 𝔠`), with exact Classic Six
vector `(ℵ₀, ℵ₀, κ, κ, ℵ₀, κ)`. -/
abbrev NiemytzkiSub (κ : Cardinal.{0}) (hκ : κ ≤ Cardinal.continuum) : Type :=
  niemytzkiSubCarrier κ hκ

namespace NiemytzkiSub

theorem infinite {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    Infinite (NiemytzkiSub κ hκ₂) := by
  refine Infinite.of_injective
    (fun n : ℕ ↦ (⟨Niemytzki.ofPlane ((n : ℝ), 1),
      Or.inl ⟨((n : ℚ), ⟨1, zero_lt_one⟩), by simp⟩⟩ : NiemytzkiSub κ hκ₂)) ?_
  intro a b h
  have h1 := congrArg (fun p : NiemytzkiSub κ hκ₂ ↦ p.val.toPlane.1) h
  have h2 : (Niemytzki.ofPlane ((a : ℝ), 1)).toPlane = ((a : ℝ), 1) :=
    Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ ((a : ℝ), (1 : ℝ)).2 from zero_le_one)
  have h3 : (Niemytzki.ofPlane ((b : ℝ), 1)).toPlane = ((b : ℝ), 1) :=
    Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ ((b : ℝ), (1 : ℝ)).2 from zero_le_one)
  simp only [h2, h3] at h1
  exact Nat.cast_injective h1

theorem mk_niemytzkiRatUpper_le : #niemytzkiRatUpper ≤ (ℵ₀ : Cardinal.{0}) := by
  have hQ : #ℚ ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_le_aleph0
  calc
    #niemytzkiRatUpper ≤ #(ℚ × {r : ℚ // (0 : ℚ) < r}) := Cardinal.mk_range_le
    _ = #ℚ * #{r : ℚ // (0 : ℚ) < r} := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ #ℚ * #ℚ := mul_le_mul' le_rfl (Cardinal.mk_subtype_le _)
    _ ≤ ℵ₀ * ℵ₀ := mul_le_mul' hQ hQ
    _ = ℵ₀ := Cardinal.mul_aleph0_eq le_rfl

theorem card_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : card (NiemytzkiSub κ hκ₂) = κ := by
  have : Infinite (NiemytzkiSub κ hκ₂) := infinite hκ₂
  rw [card_eq_mk]
  have haxinj : Injective Niemytzki.axisPt := fun a b h ↦ by
    simpa using congrArg (fun p ↦ p.toPlane.1) h
  refine le_antisymm ?_ ?_
  · calc
      #(niemytzkiSubCarrier κ hκ₂)
          ≤ #niemytzkiRatUpper + #(Niemytzki.axisPt '' realSubset κ hκ₂) :=
        Cardinal.mk_union_le _ _
      _ ≤ ℵ₀ + #(realSubset κ hκ₂) := add_le_add mk_niemytzkiRatUpper_le Cardinal.mk_image_le
      _ = ℵ₀ + κ := by rw [mk_realSubset hκ₂]
      _ = κ := (Cardinal.add_eq_max le_rfl).trans (max_eq_right hκ₁)
  · calc
      κ = #(realSubset κ hκ₂) := (mk_realSubset hκ₂).symm
      _ = #(Niemytzki.axisPt '' realSubset κ hκ₂) := (Cardinal.mk_image_eq haxinj).symm
      _ ≤ #(niemytzkiSubCarrier κ hκ₂) := Cardinal.mk_le_mk_of_subset subset_union_right

theorem density_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    density (NiemytzkiSub κ hκ₂) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_density _)
  rw [density_le_iff le_rfl]
  let D : Set (NiemytzkiSub κ hκ₂) := Subtype.val ⁻¹' niemytzkiRatUpper
  have hDcard : #D ≤ (ℵ₀ : Cardinal.{0}) := by
    have hinj : Injective (fun d : D ↦ (⟨d.val.val, d.property⟩ : niemytzkiRatUpper)) := by
      rintro ⟨⟨a, _⟩, _⟩ ⟨⟨b, _⟩, _⟩ h
      have hEq : a = b := congrArg Subtype.val h
      subst hEq; rfl
    exact (Cardinal.mk_le_of_injective hinj).trans mk_niemytzkiRatUpper_le
  refine ⟨D, ?_, hDcard⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases isOpen_induced_iff.mp hU with ⟨V, hV, rfl⟩
  obtain ⟨y, hyV, hyQ⟩ := dense_iff_inter_open.mp dense_niemytzkiRatUpper V hV ⟨x.val, hxU⟩
  exact ⟨⟨y, Or.inl hyQ⟩, hyV, hyQ⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    cellularity (NiemytzkiSub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans (density_eq hκ₂).le) (aleph0_le_cellularity _)

theorem character_eq {κ : Cardinal.{0}} (hκ₂ : κ ≤ Cardinal.continuum) :
    character (NiemytzkiSub κ hκ₂) = (ℵ₀ : Cardinal.{0}) :=
  character_eq_aleph0_iff.mpr inferInstance

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : lindelofDegree (NiemytzkiSub κ hκ₂) = κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ₁ hκ₂).le) ?_
  let E : Set (NiemytzkiSub κ hκ₂) := Subtype.val ⁻¹' Niemytzki.axis
  have hEclosed : IsClosed E := Niemytzki.isClosed_axis.preimage continuous_subtypeVal
  have hEdisc : DiscreteTopology E := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hpax⟩
    obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt hpax⟩
    rw [isOpen_induced_iff]
    refine ⟨Subtype.val ⁻¹' insert (Niemytzki.axisPt x) (Niemytzki.disc x 1),
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal, ?_⟩
    ext ⟨q, hqax⟩
    simp only [mem_preimage, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro (hqx | hqdisc)
      · exact Subtype.ext (hqx.trans hx.symm)
      · exact absurd hqdisc (Niemytzki.notMem_disc_of_mem_axis hqax)
    · rintro rfl; exact Or.inl hx
  have haxinj : Injective (fun x : realSubset κ hκ₂ ↦
      (⟨⟨Niemytzki.axisPt x.val, Or.inr ⟨x.val, x.property, rfl⟩⟩,
        by change (Niemytzki.axisPt x.val).toPlane.2 = 0; rw [Niemytzki.toPlane_axisPt]⟩ : E)) := by
    intro a b h
    have h1 := congrArg (fun e : E ↦ e.val.val.toPlane.1) h
    simpa using Subtype.ext h1
  have hbdd : BddAbove {μ : Cardinal.{0} | ∃ F : Set (NiemytzkiSub κ hκ₂),
      IsClosed F ∧ DiscreteTopology F ∧ #F = μ} :=
    ⟨#(NiemytzkiSub κ hκ₂), by rintro _ ⟨F, -, -, rfl⟩; exact Cardinal.mk_set_le F⟩
  calc
    κ = #(realSubset κ hκ₂) := (mk_realSubset hκ₂).symm
    _ ≤ #E := Cardinal.mk_le_of_injective haxinj
    _ ≤ extent (NiemytzkiSub κ hκ₂) :=
      (le_csSup hbdd ⟨E, hEclosed, hEdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree (NiemytzkiSub κ hκ₂) := extent_le_lindelofDegree _

theorem weight_eq {κ : Cardinal.{0}} (hκ₁ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hκ₂ : κ ≤ Cardinal.continuum) : weight (NiemytzkiSub κ hκ₂) = κ := by
  refine le_antisymm ?_ ((lindelofDegree_eq hκ₁ hκ₂).ge.trans (lindelofDegree_le_weight _))
  calc
    weight (NiemytzkiSub κ hκ₂) ≤ max (card (NiemytzkiSub κ hκ₂))
        (character (NiemytzkiSub κ hκ₂)) := weight_le_max_card_character _
    _ = max κ ℵ₀ := by rw [card_eq hκ₁ hκ₂, character_eq hκ₂]
    _ = κ := max_eq_left hκ₁

end NiemytzkiSub

/-! ### Family 13: Non-regular separable high-character `T₂` space `SeparableFilterSpace` -/

/-- A fixed bijection `IndepCarrier ℝ ≃ ℝ`, used to transfer the independent cofinite filter
to the `x`-axis of the Niemytzki plane. -/
noncomputable def indepRealEquiv : IndepCarrier ℝ ≃ ℝ :=
  Classical.choice (Cardinal.eq.mp (by rw [mk_indepCarrier]))

/-- `SeparableFilterSpace` is `Option Niemytzki` wrapped in a structure, where `ofNiemytzki ⁻¹' U`
must be open in `Niemytzki` and, when `pt ∈ U`, the set of axis points in `U` (pulled back along
`indepRealEquiv`) must belong to the independent cofinite filter on `IndepCarrier ℝ`.
It is an infinite Hausdorff space with exact Classic Six vector `(ℵ₀, ℵ₀, 2 ^ 𝔠, 𝔠, 2 ^ 𝔠, 𝔠)`. -/
structure SeparableFilterSpace : Type where
  /-- The underlying point in `Option Niemytzki`. -/
  toOption : Option Niemytzki

namespace SeparableFilterSpace

/-- The extra non-regular limit point of `SeparableFilterSpace`. -/
def pt : SeparableFilterSpace := ⟨none⟩

/-- Embedding of `Niemytzki` into `SeparableFilterSpace`. -/
def ofN (p : Niemytzki) : SeparableFilterSpace := ⟨some p⟩

theorem ofN_injective : Injective ofN := fun _ _ h ↦
  Option.some_injective _ (congrArg toOption h)

theorem pt_ne_ofN (p : Niemytzki) : pt ≠ ofN p := by
  intro h; cases congrArg toOption h

/-- Helper embedding `IndepCarrier ℝ → SeparableFilterSpace` onto the `x`-axis. -/
noncomputable def axisMap (p : IndepCarrier ℝ) : SeparableFilterSpace :=
  ofN (Niemytzki.axisPt (indepRealEquiv p))

theorem axisMap_injective : Injective axisMap := fun _ _ h ↦ by
  have h1 := ofN_injective h
  have h2 := congrArg (fun q : Niemytzki ↦ q.toPlane.1) h1
  exact indepRealEquiv.injective (by simpa using h2)

theorem preimage_insert_pt_image_ofN (W : Set Niemytzki) :
    ofN ⁻¹' insert pt (ofN '' W) = W := by
  ext p
  simp only [mem_preimage, mem_insert_iff, mem_image]
  constructor
  · rintro (h | ⟨q, hq, hEq⟩)
    · exact absurd h.symm (pt_ne_ofN p)
    · exact (ofN_injective hEq) ▸ hq
  · intro hp; exact Or.inr ⟨p, hp, rfl⟩

instance : TopologicalSpace SeparableFilterSpace where
  IsOpen U :=
    IsOpen (ofN ⁻¹' U) ∧ (pt ∈ U → InIndepFilter (axisMap ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, ∅, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun hmem ↦ ?_⟩
    obtain ⟨P₁, E₁, h₁⟩ := hU.2 hmem.1
    obtain ⟨P₂, E₂, h₂⟩ := hV.2 hmem.2
    classical
    refine ⟨P₁ ∪ P₂, E₁ ∪ E₂, fun p hp ↦ ?_⟩
    have hp₁ : p ∈ (⋂ s ∈ P₁, indepSet s) \ (E₁ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_left P₂ hs),
        fun hE ↦ hp.2 (Finset.mem_union_left E₂ hE)⟩
    have hp₂ : p ∈ (⋂ s ∈ P₂, indepSet s) \ (E₂ : Set _) :=
      ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_right P₁ hs),
        fun hE ↦ hp.2 (Finset.mem_union_right E₁ hE)⟩
    exact ⟨h₁ hp₁, h₂ hp₂⟩
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1, fun hmem ↦ ?_⟩
    rcases mem_sUnion.mp hmem with ⟨U, hUS, hnU⟩
    obtain ⟨P, E, hPE⟩ := (hS U hUS).2 hnU
    exact ⟨P, E, hPE.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {U : Set SeparableFilterSpace} :
    IsOpen U ↔ IsOpen (ofN ⁻¹' U) ∧ (pt ∈ U → InIndepFilter (axisMap ⁻¹' U)) := Iff.rfl

theorem isOpen_ofN_image {V : Set Niemytzki} (hV : IsOpen V) :
    IsOpen (ofN '' V) := by
  rw [isOpen_iff]
  refine ⟨by rwa [preimage_image_eq _ ofN_injective], fun h ↦ ?_⟩
  rcases h with ⟨p, _, hp⟩
  exact absurd hp.symm (pt_ne_ofN p)

/-- Disjointness of `insert (axisPt x₀) (disc x₀ 1)` from `insert (axisPt x) (disc x r)` for
distinct `x ≠ x₀` and sufficiently small radius `r`. -/
theorem disjoint_insert_disc_of_ne {x₀ x : ℝ} (hne : x ≠ x₀) :
    Disjoint (insert (Niemytzki.axisPt x₀) (Niemytzki.disc x₀ 1))
      (insert (Niemytzki.axisPt x)
        (Niemytzki.disc x (min ((x - x₀) ^ 2 / 16) (|x - x₀| / 4)))) := by
  set r : ℝ := min ((x - x₀) ^ 2 / 16) (|x - x₀| / 4)
  have hsub_ne : x - x₀ ≠ 0 := sub_ne_zero.mpr hne
  have hdiff : 0 < |x - x₀| := abs_pos.mpr hsub_ne
  have hsq_pos : 0 < (x - x₀) ^ 2 := sq_pos_of_ne_zero hsub_ne
  have hrpos : 0 < r := lt_min (by positivity) (by positivity)
  rw [Set.disjoint_left]
  intro p hp₁ hp₂
  rcases hp₁ with rfl | hp₁
  · rcases hp₂ with hEq | hp₂
    · exact hne (by simpa using congrArg (fun q : Niemytzki ↦ q.toPlane.1) hEq.symm)
    · exact Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]) hp₂
  · rcases hp₂ with rfl | hp₂
    · exact Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]) hp₁
    · have h1 := Niemytzki.lt_of_mem_planeDisc hp₂ hrpos.le
      have hr1 : r ≤ (x - x₀) ^ 2 / 16 := min_le_left _ _
      have hr2 : r ≤ |x - x₀| / 4 := min_le_right _ _
      have hv_lt : p.toPlane.2 < (x - x₀) ^ 2 / 8 := by linarith [h1.1]
      have hu_close : |p.toPlane.1 - x| < |x - x₀| / 2 := by linarith [h1.2]
      have htri : |x - x₀| ≤ |p.toPlane.1 - x| + |p.toPlane.1 - x₀| := by
        calc
          |x - x₀| = |(x - p.toPlane.1) + (p.toPlane.1 - x₀)| := by ring_nf
          _ ≤ |x - p.toPlane.1| + |p.toPlane.1 - x₀| := abs_add_le _ _
          _ = |p.toPlane.1 - x| + |p.toPlane.1 - x₀| := by rw [abs_sub_comm]
      have hu_far : |x - x₀| / 2 ≤ |p.toPlane.1 - x₀| := by linarith
      have hsq : (x - x₀) ^ 2 / 4 ≤ (p.toPlane.1 - x₀) ^ 2 := by
        have hsq1 : (|x - x₀| / 2) ^ 2 ≤ |p.toPlane.1 - x₀| ^ 2 := by
          nlinarith [abs_nonneg (x - x₀), abs_nonneg (p.toPlane.1 - x₀)]
        rw [sq_abs] at hsq1
        have hsq2 : |x - x₀| ^ 2 = (x - x₀) ^ 2 := sq_abs _
        nlinarith
      simp only [Niemytzki.disc, mem_ofPred_eq, mul_one] at hp₁
      nlinarith [sq_nonneg p.toPlane.2]

/-- Separate `pt` from `ofN b` by disjoint open neighborhoods in `SeparableFilterSpace`. -/
private theorem sep_pt_ofN (b : Niemytzki) :
    ∃ U V : Set SeparableFilterSpace, IsOpen U ∧ IsOpen V ∧
      pt ∈ U ∧ ofN b ∈ V ∧ Disjoint U V := by
  by_cases hb : b.toPlane.2 = 0
  · obtain ⟨x₀, rfl⟩ : ∃ x₀, b = Niemytzki.axisPt x₀ := ⟨_, Niemytzki.eq_axisPt hb⟩
    let r : ℝ → ℝ := fun x ↦ min ((x - x₀) ^ 2 / 16) (|x - x₀| / 4)
    let W : Set Niemytzki :=
      ⋃ x ∈ ({x₀}ᶜ : Set ℝ), insert (Niemytzki.axisPt x) (Niemytzki.disc x (r x))
    have hWopen : IsOpen W := isOpen_biUnion fun x hx ↦ by
      have hsub_ne : x - x₀ ≠ 0 := sub_ne_zero.mpr hx
      have hdiff : 0 < |x - x₀| := abs_pos.mpr hsub_ne
      have hsq : 0 < (x - x₀) ^ 2 := sq_pos_of_ne_zero hsub_ne
      exact Niemytzki.isOpen_insert_disc x (lt_min (by positivity) (by positivity))
    let U : Set SeparableFilterSpace := insert pt (ofN '' W)
    let V : Set SeparableFilterSpace :=
      ofN '' insert (Niemytzki.axisPt x₀) (Niemytzki.disc x₀ 1)
    refine ⟨U, V, ?_, isOpen_ofN_image (Niemytzki.isOpen_insert_disc x₀ one_pos),
      mem_insert _ _, ⟨Niemytzki.axisPt x₀, mem_insert _ _, rfl⟩, ?_⟩
    · rw [isOpen_iff]
      refine ⟨by dsimp only [U]; rw [preimage_insert_pt_image_ofN]; exact hWopen, fun _ ↦ ?_⟩
      refine ⟨∅, {indepRealEquiv.symm x₀}, fun p hp ↦ ?_⟩
      have hpx : indepRealEquiv p ≠ x₀ := by
        intro hEq
        apply hp.2
        exact Finset.mem_coe.mpr (Finset.mem_singleton.mpr
          (indepRealEquiv.injective (by simpa using hEq)))
      exact Or.inr ⟨Niemytzki.axisPt (indepRealEquiv p),
        mem_iUnion₂.mpr ⟨indepRealEquiv p, hpx, mem_insert _ _⟩, rfl⟩
    · rw [Set.disjoint_left]
      rintro _ (rfl | ⟨p, hpW, rfl⟩) ⟨q, hqV, hEq⟩
      · exact absurd hEq.symm (pt_ne_ofN q)
      · have hpq : q = p := ofN_injective hEq
        subst hpq
        rcases mem_iUnion₂.mp hpW with ⟨x, hxne, hpx⟩
        exact Set.disjoint_left.mp (disjoint_insert_disc_of_ne hxne) hqV hpx
  · have hpos : 0 < b.toPlane.2 := lt_of_le_of_ne b.snd_nonneg (Ne.symm hb)
    let r : ℝ := b.toPlane.2 / 4
    have hrpos : 0 < r := by positivity
    let B : Set Niemytzki := Niemytzki.toPlane ⁻¹' {q : ℝ × ℝ | 2 * r < q.2}
    have hBopen : IsOpen B :=
      Niemytzki.isOpen_preimage_toPlane (isOpen_lt continuous_const continuous_snd)
        (fun q hq ↦ by simp only [mem_ofPred_eq] at hq; linarith)
    have hbB : b ∈ B := by simp only [B, mem_preimage, mem_ofPred_eq, r]; linarith
    let W : Set Niemytzki := ⋃ x : ℝ, insert (Niemytzki.axisPt x) (Niemytzki.disc x r)
    have hWopen : IsOpen W := isOpen_iUnion fun x ↦ Niemytzki.isOpen_insert_disc x hrpos
    let U : Set SeparableFilterSpace := insert pt (ofN '' W)
    let V : Set SeparableFilterSpace := ofN '' B
    refine ⟨U, V, ?_, isOpen_ofN_image hBopen, mem_insert _ _, ⟨b, hbB, rfl⟩, ?_⟩
    · rw [isOpen_iff]
      refine ⟨by dsimp only [U]; rw [preimage_insert_pt_image_ofN]; exact hWopen, fun _ ↦ ?_⟩
      refine ⟨∅, ∅, fun p _ ↦ ?_⟩
      exact Or.inr ⟨Niemytzki.axisPt (indepRealEquiv p),
        mem_iUnion.mpr ⟨indepRealEquiv p, mem_insert _ _⟩, rfl⟩
    · rw [Set.disjoint_left]
      rintro _ (rfl | ⟨p, hpW, rfl⟩) ⟨q, hqB, hEq⟩
      · exact absurd hEq.symm (pt_ne_ofN q)
      · have hpq : q = p := ofN_injective hEq
        subst hpq
        rcases mem_iUnion.mp hpW with ⟨x, hpx⟩
        simp only [B, mem_preimage, mem_ofPred_eq] at hqB
        rcases hpx with rfl | hpx
        · simp only [Niemytzki.toPlane_axisPt] at hqB; linarith
        · have hlt := (Niemytzki.lt_of_mem_planeDisc hpx hrpos.le).1
          linarith

instance : T2Space SeparableFilterSpace where
  t2 := by
    rintro ⟨a | a⟩ ⟨b | b⟩ hne
    · exact absurd rfl hne
    · exact sep_pt_ofN b
    · obtain ⟨U, V, hU, hV, hnU, haV, hUV⟩ := sep_pt_ofN a
      exact ⟨V, U, hV, hU, haV, hnU, hUV.symm⟩
    · have hab : a ≠ b := fun h ↦ hne (by subst h; rfl)
      obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
      exact ⟨ofN '' U, ofN '' V, isOpen_ofN_image hU, isOpen_ofN_image hV,
        ⟨a, haU, rfl⟩, ⟨b, hbV, rfl⟩, Set.disjoint_image_of_injective ofN_injective hUV⟩

theorem infinite : Infinite SeparableFilterSpace :=
  Infinite.of_injective (fun x : ℝ ↦ ofN (Niemytzki.axisPt x))
    fun _ _ h ↦ by
      simpa using congrArg (fun p : Niemytzki ↦ p.toPlane.1) (ofN_injective h)

theorem card_eq : card SeparableFilterSpace = Cardinal.continuum := by
  have : Infinite SeparableFilterSpace := infinite
  rw [card_eq_mk]
  have e : SeparableFilterSpace ≃ Option Niemytzki :=
    ⟨toOption, SeparableFilterSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hN : #Niemytzki = Cardinal.continuum := by
    refine le_antisymm ?_ ?_
    · calc
        #Niemytzki ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Niemytzki.toPlane_injective
        _ = Cardinal.continuum * Cardinal.continuum := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real]
        _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    · have hinj : Injective Niemytzki.axisPt := fun a b h ↦ by
        simpa using congrArg (fun p : Niemytzki ↦ p.toPlane.1) h
      calc
        Cardinal.continuum = #ℝ := Cardinal.mk_real.symm
        _ ≤ #Niemytzki := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_congr e, Cardinal.mk_option, hN]
  exact (Cardinal.add_eq_max Cardinal.aleph0_le_continuum).trans
    (max_eq_left (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum))

theorem density_eq : density SeparableFilterSpace = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_density _)
  rw [density_le_iff le_rfl]
  refine ⟨ofN '' niemytzkiRatUpper, ?_,
    Cardinal.mk_image_le.trans NiemytzkiSub.mk_niemytzkiRatUpper_le⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨z⟩, hzU⟩
  have hpre_ne : (ofN ⁻¹' U).Nonempty := by
    rcases z with _ | p
    · obtain ⟨P, E, hPE⟩ := (isOpen_iff.mp hU).2 hzU
      classical
      have hinf := indepSet_bool_comb_infinite P ∅ (Finset.disjoint_empty_right P)
      obtain ⟨p, ⟨hpP, -⟩, hpE⟩ := (hinf.sdiff E.finite_toSet).nonempty
      exact ⟨Niemytzki.axisPt (indepRealEquiv p), hPE ⟨hpP, hpE⟩⟩
    · exact ⟨p, hzU⟩
  obtain ⟨q, hqU, hqQ⟩ :=
    dense_iff_inter_open.mp dense_niemytzkiRatUpper _ (isOpen_iff.mp hU).1 hpre_ne
  exact ⟨ofN q, hqU, ⟨q, hqQ, rfl⟩⟩

theorem cellularity_eq : cellularity SeparableFilterSpace = (ℵ₀ : Cardinal.{0}) :=
  le_antisymm ((cellularity_le_density _).trans density_eq.le) (aleph0_le_cellularity _)

/-- For any `S : Set (IndepCarrier ℝ)`, the set `axisᶜ ∪ axisPt '' (e '' S)` is open in
`Niemytzki`. -/
theorem isOpen_upperUnionAxis (S : Set (IndepCarrier ℝ)) :
    IsOpen (Niemytzki.axisᶜ ∪ (Niemytzki.axisPt '' (indepRealEquiv '' S))) := by
  rw [isOpen_iff_forall_mem_open]
  rintro p (hp | ⟨x, hx, rfl⟩)
  · exact ⟨Niemytzki.axisᶜ, subset_union_left, Niemytzki.isOpen_compl_axis, hp⟩
  · refine ⟨insert (Niemytzki.axisPt x) (Niemytzki.disc x 1), ?_,
      Niemytzki.isOpen_insert_disc x one_pos, mem_insert _ _⟩
    rintro q (rfl | hqdisc)
    · exact Or.inr ⟨x, hx, rfl⟩
    · exact Or.inl (fun hax ↦ Niemytzki.notMem_disc_of_mem_axis hax hqdisc)

theorem lindelofDegree_eq : lindelofDegree SeparableFilterSpace = Cardinal.continuum := by
  refine le_antisymm ((lindelofDegree_le_card _).trans card_eq.le) ?_
  let E : Set SeparableFilterSpace :=
    range fun x : ℝ ↦ axisMap (({x}, ∅), ULift.up 0)
  have hEdisj : ∀ x : ℝ, (({x}, ∅), ULift.up 0) ∉ indepSet (∅ : Set ℝ) := by
    intro x hx; simp [indepSet] at hx
  have hEclosed : IsClosed E := by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun _ ↦ ?_⟩
    · have hsub : ofN ⁻¹' Eᶜ =
          Niemytzki.axisᶜ ∪
            (Niemytzki.axisPt '' (indepRealEquiv ''
              {p : IndepCarrier ℝ | axisMap p ∉ E})) := by
        ext q
        simp only [mem_preimage, mem_compl_iff, mem_union, mem_image, mem_ofPred_eq]
        constructor
        · intro hqE
          by_cases hax : q ∈ Niemytzki.axis
          · right
            refine ⟨q.toPlane.1, ⟨indepRealEquiv.symm q.toPlane.1, ?_, by simp⟩,
              (Niemytzki.eq_axisPt hax).symm⟩
            simpa [axisMap, ← Niemytzki.eq_axisPt hax] using hqE
          · exact Or.inl hax
        · rintro (hax | ⟨x, ⟨p, hpE, rfl⟩, rfl⟩)
          · rintro ⟨y, hy⟩
            have hyax : q ∈ Niemytzki.axis := by
              have h1 := ofN_injective hy.symm
              rw [h1]; simp [Niemytzki.axis]
            exact hax hyax
          · exact hpE
      rw [hsub]
      exact isOpen_upperUnionAxis _
    · refine ⟨{∅}, ∅, fun p hp hmem ↦ ?_⟩
      rcases hmem with ⟨x, hx⟩
      have hpin : p ∈ indepSet (∅ : Set ℝ) := mem_iInter₂.mp hp.1 ∅ (Finset.mem_singleton_self _)
      have hpx : p = (({x}, ∅), ULift.up 0) := axisMap_injective hx.symm
      exact hEdisj x (hpx ▸ hpin)
  have hEdisc : DiscreteTopology E := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, x, rfl⟩
    rw [isOpen_induced_iff]
    let y : ℝ := indepRealEquiv (({x}, ∅), ULift.up 0)
    refine ⟨ofN '' insert (Niemytzki.axisPt y) (Niemytzki.disc y 1),
      isOpen_ofN_image (Niemytzki.isOpen_insert_disc y one_pos), ?_⟩
    ext ⟨_, z, rfl⟩
    simp only [mem_preimage, mem_image, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq,
      axisMap]
    constructor
    · rintro ⟨q, hq | hqdisc, hEq⟩
      · have h1 := ofN_injective hEq
        have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.1) (hq ▸ h1)
        simp only [Niemytzki.toPlane_axisPt, y] at h2
        have h3 := congrArg (fun p : IndepCarrier ℝ ↦ p.1.1) (indepRealEquiv.injective h2)
        have hzx : z = x := Finset.singleton_injective h3.symm
        subst hzx; rfl
      · have h1 := ofN_injective hEq
        exact absurd (h1 ▸ hqdisc) (Niemytzki.notMem_disc_of_mem_axis (by simp [Niemytzki.axis]))
    · intro hEq
      have h1 := ofN_injective hEq
      exact ⟨Niemytzki.axisPt y, Or.inl rfl, congrArg ofN h1.symm⟩
  have hEinj : Injective (fun x : ℝ ↦ axisMap (({x}, ∅), ULift.up 0)) := fun _ _ h ↦
    Finset.singleton_injective (congrArg (fun p : IndepCarrier ℝ ↦ p.1.1) (axisMap_injective h))
  have hbdd : BddAbove {μ : Cardinal.{0} | ∃ F : Set SeparableFilterSpace,
      IsClosed F ∧ DiscreteTopology F ∧ #F = μ} :=
    ⟨#SeparableFilterSpace, by rintro _ ⟨F, -, -, rfl⟩; exact Cardinal.mk_set_le F⟩
  calc
    Cardinal.continuum = #ℝ := Cardinal.mk_real.symm
    _ = #E := (Cardinal.mk_range_eq _ hEinj).symm
    _ ≤ extent SeparableFilterSpace :=
      (le_csSup hbdd ⟨E, hEclosed, hEdisc, rfl⟩).trans (le_max_right _ _)
    _ ≤ lindelofDegree SeparableFilterSpace := extent_le_lindelofDegree _

theorem character_eq :
    character SeparableFilterSpace = (2 : Cardinal.{0}) ^ Cardinal.continuum := by
  refine le_antisymm ((character_le_weight _).trans ((weight_le_two_pow_card _).trans
    (Cardinal.power_le_power_left (by norm_num) card_eq.le))) ?_
  obtain ⟨B, hopen, hbase, hcard⟩ :=
    exists_nhds_basis_mk_eq_localCharacter (X := SeparableFilterSpace) pt
  choose P E hPE using fun b : B ↦
    (isOpen_iff.mp (hopen b.val b.property).1).2 (hopen b.val b.property).2
  have hcov : (Set.univ : Set (Set ℝ)) ⊆ ⋃ b : B, (P b : Set (Set ℝ)) := by
    intro s _
    let W : Set Niemytzki :=
      Niemytzki.axisᶜ ∪ (Niemytzki.axisPt '' (indepRealEquiv '' indepSet s))
    let U : Set SeparableFilterSpace := insert pt (ofN '' W)
    have hUopen : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨?_, fun _ ↦ ?_⟩
      · dsimp only [U]
        rw [preimage_insert_pt_image_ofN]
        exact isOpen_upperUnionAxis (indepSet s)
      · refine ⟨{s}, ∅, fun p hp ↦ ?_⟩
        refine Or.inr ⟨Niemytzki.axisPt (indepRealEquiv p),
          Or.inr ⟨indepRealEquiv p, ⟨p, mem_iInter₂.mp hp.1 s (Finset.mem_singleton_self s), rfl⟩,
            rfl⟩, rfl⟩
    obtain ⟨b, hbB, hbU⟩ := hbase U hUopen (mem_insert _ _)
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hsnot
    classical
    have hdisj : Disjoint (P ⟨b, hbB⟩) {s} := by
      rw [Finset.disjoint_singleton_right]; exact hsnot
    have hinf := indepSet_bool_comb_infinite (P ⟨b, hbB⟩) {s} hdisj
    have hdiff_ne : (((⋂ t ∈ P ⟨b, hbB⟩, indepSet t) ∩ (⋂ t ∈ ({s} : Finset (Set ℝ)),
        (indepSet t)ᶜ)) \ (E ⟨b, hbB⟩ : Set (IndepCarrier ℝ))).Nonempty :=
      (hinf.sdiff (E ⟨b, hbB⟩).finite_toSet).nonempty
    obtain ⟨p, ⟨hpP, hpN⟩, hpE⟩ := hdiff_ne
    have hpb : axisMap p ∈ b := hPE ⟨b, hbB⟩ ⟨hpP, hpE⟩
    have hpU : axisMap p ∈ U := hbU hpb
    rcases hpU with hnone | ⟨q, hqW, hqp⟩
    · exact absurd hnone.symm (pt_ne_ofN _)
    · have h1 : q = Niemytzki.axisPt (indepRealEquiv p) := ofN_injective hqp
      subst h1
      rcases hqW with hnotax | ⟨x, ⟨r, hrs, rfl⟩, hxEq⟩
      · exact hnotax (by simp [Niemytzki.axis])
      · have h2 := congrArg (fun v : Niemytzki ↦ v.toPlane.1) hxEq
        have hrp : r = p := indepRealEquiv.injective (by simpa using h2)
        exact mem_iInter₂.mp hpN s (Finset.mem_singleton_self s) (hrp ▸ hrs)
  have hfinP : ∀ b : B, #(P b : Set (Set ℝ)) ≤ (ℵ₀ : Cardinal.{0}) :=
    fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : (2 : Cardinal.{0}) ^ Cardinal.continuum ≤ #B * (ℵ₀ : Cardinal.{0}) := by
    calc
      (2 : Cardinal.{0}) ^ Cardinal.continuum = #(Set ℝ) := by
        rw [Cardinal.mk_set, Cardinal.mk_real]
      _ = #(Set.univ : Set (Set ℝ)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (P b : Set (Set ℝ))) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #B * (ℵ₀ : Cardinal.{0}) := by
        let g : (Σ b : B, (P b : Set (Set ℝ))) → (⋃ b : B, (P b : Set (Set ℝ))) :=
          fun q ↦ ⟨q.2.val, mem_iUnion.mpr ⟨q.1, q.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨b, hb⟩
          exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
        calc
          #(⋃ b : B, (P b : Set (Set ℝ))) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun b : B ↦ #(P b : Set (Set ℝ))) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{0})) := Cardinal.sum_le_sum _ _ hfinP
          _ = #B * (ℵ₀ : Cardinal.{0}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    (2 : Cardinal.{0}) ^ Cardinal.continuum ≤ #B * (ℵ₀ : Cardinal.{0}) := hle
    _ ≤ character SeparableFilterSpace * (ℵ₀ : Cardinal.{0}) :=
      mul_le_mul' (hcard.symm ▸ localCharacter_le_character (X := SeparableFilterSpace) pt) le_rfl
    _ = character SeparableFilterSpace :=
      (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
        (max_eq_left (aleph0_le_character _))

theorem weight_eq :
    weight SeparableFilterSpace = (2 : Cardinal.{0}) ^ Cardinal.continuum :=
  le_antisymm ((weight_le_two_pow_card _).trans
      (Cardinal.power_le_power_left (by norm_num) card_eq.le))
    (character_eq.ge.trans (character_le_weight _))

end SeparableFilterSpace

end SorgenfreyAndNiemytzki

/-! ### Exact Classic Six vectors for composite products and sums -/

section CompositeVectors

/-- `FortCard κ × CantorCube (2 ^ κ)` has the exact Classic Six vector of `βD(κ)`:
`![κ, κ, 2 ^ κ, ℵ₀, 2 ^ κ, 2 ^ (2 ^ κ)]`. -/
theorem classicSixVec_fort_prod_cantorTwoPow {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      ![κ, κ, (2 : Cardinal.{u}) ^ κ, (ℵ₀ : Cardinal.{u}),
        (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ)] := by
  have h2κ : (ℵ₀ : Cardinal.{u}) ≤ (2 : Cardinal.{u}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have : Infinite (FortCard κ) := FortCard.infinite hκ
  have : Infinite (CantorCube ((2 : Cardinal.{u}) ^ κ)) := CantorCube.infinite h2κ
  have hc : cellularity (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) = κ := by
    refine le_antisymm ?_ ?_
    · calc
        cellularity (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ))
            ≤ density (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) := cellularity_le_density _
        _ ≤ max (density (FortCard κ)) (density (CantorCube ((2 : Cardinal.{u}) ^ κ))) :=
          density_prod_le _ _
        _ ≤ κ := max_le (FortCard.density_eq hκ).le (CantorCube.density_le_of_le_two_pow hκ le_rfl)
    · let φ : κ.out → Set (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) :=
        fun x ↦ {(some x : FortCard κ)} ×ˢ Set.univ
      have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
        rintro _ ⟨x, rfl⟩
        exact ⟨(FortCard.isOpen_iff.mpr fun h ↦ by cases mem_singleton_iff.mp h).prod isOpen_univ,
          ⟨((some x : FortCard κ), fun _ ↦ false), rfl, trivial⟩⟩
      have hdisj : (range φ).PairwiseDisjoint id := by
        rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
        change Disjoint (φ x) (φ y)
        rw [Set.disjoint_left]
        rintro ⟨p, q⟩ hp hq
        exact hne (congrArg φ (Option.some_injective _ (hp.1.symm.trans hq.1)))
      have hinj : Injective φ := fun x y h ↦ by
        have hmem : ((some x : FortCard κ), fun _ ↦ false) ∈ φ y := h ▸ ⟨rfl, trivial⟩
        exact Option.some_injective _ hmem.1
      calc
        κ = #κ.out := (Cardinal.mk_out κ).symm
        _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
        _ ≤ cellularity (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) :=
          mk_le_cellularity hopen hdisj
  have hd : density (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) = κ := by
    refine le_antisymm ?_ (hc.ge.trans (cellularity_le_density _))
    exact (density_prod_le _ _).trans
      (max_le (FortCard.density_eq hκ).le (CantorCube.density_le_of_le_two_pow hκ le_rfl))
  have hw : weight (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) = (2 : Cardinal.{u}) ^ κ := by
    rw [weight_prod, FortCard.weight_eq hκ, CantorCube.weight_eq h2κ]
    exact max_eq_right (Cardinal.cantor κ).le
  have hL : lindelofDegree (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      (ℵ₀ : Cardinal.{u}) :=
    lindelofDegree_compact _
  have hχ : character (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      (2 : Cardinal.{u}) ^ κ := by
    rw [character_prod, FortCard.character_eq hκ, CantorCube.character_eq h2κ]
    exact max_eq_right (Cardinal.cantor κ).le
  have hcard : card (FortCard κ × CantorCube ((2 : Cardinal.{u}) ^ κ)) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [card_prod, FortCard.card_eq hκ, CantorCube.card_eq h2κ]
    exact max_eq_right ((Cardinal.cantor κ).le.trans (Cardinal.cantor _).le)
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `KatetovDiscrete κ ⊕ FilterSpace κ` fixes the character of `KatetovDiscrete κ` to exactly
`2 ^ κ`, yielding `![κ, κ, 2 ^ (2 ^ κ), 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ)]`. -/
theorem classicSixVec_katetov_sum_filter {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (KatetovDiscrete κ ⊕ FilterSpace κ) =
      ![κ, κ, (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ),
        (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ),
        (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ)] := by
  have h2κ : κ ≤ (2 : Cardinal.{u}) ^ κ := (Cardinal.cantor κ).le
  have h22κ : (2 : Cardinal.{u}) ^ κ ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) :=
    (Cardinal.cantor _).le
  have : Infinite (KatetovDiscrete κ) := KatetovDiscrete.infinite hκ
  have : Infinite (FilterSpace κ) := FilterSpace.infinite hκ
  have hc : cellularity (KatetovDiscrete κ ⊕ FilterSpace κ) = κ := by
    rw [cellularity_sum, KatetovDiscrete.cellularity_eq hκ, FilterSpace.cellularity_eq hκ, max_self]
  have hd : density (KatetovDiscrete κ ⊕ FilterSpace κ) = κ := by
    rw [density_sum, KatetovDiscrete.density_eq hκ, FilterSpace.density_eq hκ, max_self]
  have hw : weight (KatetovDiscrete κ ⊕ FilterSpace κ) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [weight_sum, KatetovDiscrete.weight_eq hκ, FilterSpace.weight_eq hκ, max_eq_left h22κ]
  have hL : lindelofDegree (KatetovDiscrete κ ⊕ FilterSpace κ) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [lindelofDegree_sum, KatetovDiscrete.lindelofDegree_eq hκ, FilterSpace.lindelofDegree_eq hκ,
      max_eq_left (h2κ.trans h22κ)]
  have hχ : character (KatetovDiscrete κ ⊕ FilterSpace κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [character_sum, FilterSpace.character_eq hκ]
    exact max_eq_right (KatetovDiscrete.character_le hκ)
  have hcard : card (KatetovDiscrete κ ⊕ FilterSpace κ) =
      (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ κ) := by
    rw [card_sum, KatetovDiscrete.card_eq hκ, FilterSpace.card_eq hκ,
      max_eq_left (h2κ.trans h22κ)]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- For `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ`, `DiscreteCard κ × CantorCube μ` has exact vector
`![κ, κ, μ, κ, μ, 2 ^ μ]`. -/
theorem classicSixVec_discrete_prod_cantor {κ μ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{u}) ^ κ) :
    classicSixVec (DiscreteCard κ × CantorCube μ) =
      ![κ, κ, μ, κ, μ, (2 : Cardinal.{u}) ^ μ] := by
  have hμ0 : (ℵ₀ : Cardinal.{u}) ≤ μ := hκ.trans hκμ
  have : Infinite (DiscreteCard κ) := DiscreteCard.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hc : cellularity (DiscreteCard κ × CantorCube μ) = κ := by
    rw [cellularity_prod_discrete_left (DiscreteCard κ) (CantorCube μ),
      DiscreteCard.card_eq hκ, CantorCube.cellularity_eq μ]
    exact max_eq_left hκ
  have hd : density (DiscreteCard κ × CantorCube μ) = κ := by
    rw [density_prod_discrete_left (DiscreteCard κ) (CantorCube μ), DiscreteCard.card_eq hκ]
    exact max_eq_left (CantorCube.density_le_of_le_two_pow hκ hμ)
  have hw : weight (DiscreteCard κ × CantorCube μ) = μ := by
    rw [weight_prod, DiscreteCard.weight_eq hκ, CantorCube.weight_eq hμ0]
    exact max_eq_right hκμ
  have hL : lindelofDegree (DiscreteCard κ × CantorCube μ) = κ := by
    rw [lindelofDegree_prod_discrete_left (DiscreteCard κ) (CantorCube μ),
      DiscreteCard.card_eq hκ, CantorCube.lindelofDegree_eq μ]
    exact max_eq_left hκ
  have hχ : character (DiscreteCard κ × CantorCube μ) = μ := by
    rw [character_prod, DiscreteCard.character_eq κ, CantorCube.character_eq hμ0]
    exact max_eq_right hμ0
  have hcard : card (DiscreteCard κ × CantorCube μ) = (2 : Cardinal.{u}) ^ μ := by
    rw [card_prod, DiscreteCard.card_eq hκ, CantorCube.card_eq hμ0]
    exact max_eq_right (hκμ.trans (Cardinal.cantor μ).le)
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `DiscreteCard μ × SigmaZero κ` for `ℵ₀ ≤ μ ≤ κ` has exact vector `![μ, κ, κ, μ, κ, κ]`. -/
theorem classicSixVec_sigmaZero_prod_discrete {κ μ : Cardinal.{u}}
    (hμ : (ℵ₀ : Cardinal.{u}) ≤ μ) (hμκ : μ ≤ κ) :
    classicSixVec (DiscreteCard μ × SigmaZero κ) = ![μ, κ, κ, μ, κ, κ] := by
  have hκ : (ℵ₀ : Cardinal.{u}) ≤ κ := hμ.trans hμκ
  have : Infinite (DiscreteCard μ) := DiscreteCard.infinite hμ
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have hc : cellularity (DiscreteCard μ × SigmaZero κ) = μ := by
    rw [cellularity_prod_discrete_left (DiscreteCard μ) (SigmaZero κ),
      DiscreteCard.card_eq hμ, SigmaZero.cellularity_eq κ, max_eq_left hμ]
  have hd : density (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [density_prod_discrete_left (DiscreteCard μ) (SigmaZero κ),
      DiscreteCard.card_eq hμ, SigmaZero.density_eq hκ, max_eq_right hμκ]
  have hw : weight (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [weight_prod, DiscreteCard.weight_eq hμ, SigmaZero.weight_eq hκ, max_eq_right hμκ]
  have hL : lindelofDegree (DiscreteCard μ × SigmaZero κ) = μ := by
    rw [lindelofDegree_prod_discrete_left (DiscreteCard μ) (SigmaZero κ),
      DiscreteCard.card_eq hμ, SigmaZero.lindelofDegree_eq κ, max_eq_left hμ]
  have hχ : character (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [character_prod, DiscreteCard.character_eq μ, SigmaZero.character_eq hκ, max_eq_right hκ]
  have hcard : card (DiscreteCard μ × SigmaZero κ) = κ := by
    rw [card_prod, DiscreteCard.card_eq hμ, SigmaZero.card_eq hκ, max_eq_right hμκ]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- The product of two Cantor cubes `CantorCube κ × CantorCube μ` is homeomorphic to
`CantorCube (κ + μ)`. -/
noncomputable def cantorCubeProdHomeomorph (κ μ : Cardinal.{u}) :
    (CantorCube κ × CantorCube μ) ≃ₜ CantorCube (κ + μ) := by
  have e : (κ.out ⊕ μ.out) ≃ (κ + μ).out :=
    Classical.choice (Cardinal.eq.mp (by
      rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.mk_out, Cardinal.mk_out, Cardinal.mk_out]))
  exact
    { toFun := fun p j ↦ Sum.elim p.1 p.2 (e.symm j)
      invFun := fun f ↦ (fun x ↦ f (e (Sum.inl x)), fun y ↦ f (e (Sum.inr y)))
      left_inv := fun ⟨_, _⟩ ↦
        Prod.ext (funext fun x ↦ by simp [Sum.elim]) (funext fun y ↦ by simp [Sum.elim])
      right_inv := fun f ↦ funext fun j ↦ by
        rcases h : e.symm j with x | y
        · have hj : j = e (Sum.inl x) := e.symm_apply_eq.mp h
          simp [hj, Sum.elim]
        · have hj : j = e (Sum.inr y) := e.symm_apply_eq.mp h
          simp [hj, Sum.elim]
      continuous_toFun := continuous_pi fun j ↦ by
        rcases h : e.symm j with x | y
        · exact (continuous_apply x).comp continuous_fst
        · exact (continuous_apply y).comp continuous_snd
      continuous_invFun := (continuous_pi fun x ↦ continuous_apply (e (Sum.inl x))).prodMk
        (continuous_pi fun y ↦ continuous_apply (e (Sum.inr y))) }

/-- `SigmaZero κ × CantorCube μ` for `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ` has exact vector
`![ℵ₀, κ, μ, ℵ₀, μ, 2 ^ μ]`. -/
theorem classicSixVec_sigmaZero_prod_cantor {κ μ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{u}) ^ κ) :
    classicSixVec (SigmaZero κ × CantorCube μ) =
      ![(ℵ₀ : Cardinal.{u}), κ, μ, (ℵ₀ : Cardinal.{u}), μ, (2 : Cardinal.{u}) ^ μ] := by
  have hμ0 : (ℵ₀ : Cardinal.{u}) ≤ μ := hκ.trans hκμ
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hc : cellularity (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) := by
    let S : Set (CantorCube κ × CantorCube μ) :=
      {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} ×ˢ Set.univ
    have hSdense : Dense S := (SigmaZero.dense κ).prod dense_univ
    let eS : (SigmaZero κ × CantorCube μ) ≃ₜ S :=
      { toFun := fun p ↦ ⟨(p.1.val, p.2), ⟨p.1.property, trivial⟩⟩
        invFun := fun q ↦ (⟨q.val.1, q.property.1⟩, q.val.2)
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun :=
          ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _
        continuous_invFun :=
          ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
            (continuous_snd.comp continuous_subtypeVal) }
    rw [cellularity_homeomorph eS, cellularity_dense_subtype hSdense,
      cellularity_homeomorph (cantorCubeProdHomeomorph κ μ),
      CantorCube.cellularity_eq (κ + μ)]
  have hd : density (SigmaZero κ × CantorCube μ) = κ := by
    refine le_antisymm ?_ ?_
    · exact (density_prod_le _ _).trans
        (max_le (SigmaZero.density_eq hκ).le (CantorCube.density_le_of_le_two_pow hκ hμ))
    · have hsurj : Surjective (Prod.fst : SigmaZero κ × CantorCube μ → SigmaZero κ) :=
        fun x ↦ ⟨(x, fun _ ↦ false), rfl⟩
      exact (SigmaZero.density_eq hκ).ge.trans
        (density_le_of_continuous_surjective continuous_fst hsurj)
  have hw : weight (SigmaZero κ × CantorCube μ) = μ := by
    rw [weight_prod, SigmaZero.weight_eq hκ, CantorCube.weight_eq hμ0, max_eq_right hκμ]
  have hL : lindelofDegree (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) := by
    rw [lindelofDegree_prod_compact_right, SigmaZero.lindelofDegree_eq κ]
  have hχ : character (SigmaZero κ × CantorCube μ) = μ := by
    rw [character_prod, SigmaZero.character_eq hκ, CantorCube.character_eq hμ0, max_eq_right hκμ]
  have hcard : card (SigmaZero κ × CantorCube μ) = (2 : Cardinal.{u}) ^ μ := by
    rw [card_prod, SigmaZero.card_eq hκ, CantorCube.card_eq hμ0,
      max_eq_right (hκμ.trans (Cardinal.cantor μ).le)]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `DiscreteCard ν × (SigmaZero κ × CantorCube μ)` for `ℵ₀ ≤ ν ≤ κ ≤ μ ≤ 2 ^ κ` has exact
vector `![ν, κ, μ, ν, μ, 2 ^ μ]`. -/
theorem classicSixVec_discrete_prod_sigmaZero_prod_cantor {ν κ μ : Cardinal.{u}}
    (hν : (ℵ₀ : Cardinal.{u}) ≤ ν) (hνκ : ν ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{u}) ^ κ) :
    classicSixVec (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) =
      ![ν, κ, μ, ν, μ, (2 : Cardinal.{u}) ^ μ] := by
  have hκ : (ℵ₀ : Cardinal.{u}) ≤ κ := hν.trans hνκ
  have hμ0 : (ℵ₀ : Cardinal.{u}) ≤ μ := hκ.trans hκμ
  have hSC := classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ
  have hcSC : cellularity (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) :=
    congrFun hSC 0
  have hdSC : density (SigmaZero κ × CantorCube μ) = κ := congrFun hSC 1
  have hwSC : weight (SigmaZero κ × CantorCube μ) = μ := congrFun hSC 2
  have hLSC : lindelofDegree (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{u}) :=
    congrFun hSC 3
  have hχSC : character (SigmaZero κ × CantorCube μ) = μ := congrFun hSC 4
  have hcardSC : card (SigmaZero κ × CantorCube μ) = (2 : Cardinal.{u}) ^ μ := congrFun hSC 5
  have : Infinite (DiscreteCard ν) := DiscreteCard.infinite hν
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hc : cellularity (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = ν := by
    rw [cellularity_prod_discrete_left (DiscreteCard ν) (SigmaZero κ × CantorCube μ),
      DiscreteCard.card_eq hν, hcSC, max_eq_left hν]
  have hd : density (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = κ := by
    rw [density_prod_discrete_left (DiscreteCard ν) (SigmaZero κ × CantorCube μ),
      DiscreteCard.card_eq hν, hdSC, max_eq_right hνκ]
  have hw : weight (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = μ := by
    rw [weight_prod, DiscreteCard.weight_eq hν, hwSC, max_eq_right (hνκ.trans hκμ)]
  have hL : lindelofDegree (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = ν := by
    rw [lindelofDegree_prod_discrete_left (DiscreteCard ν) (SigmaZero κ × CantorCube μ),
      DiscreteCard.card_eq hν, hLSC, max_eq_left hν]
  have hχ : character (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = μ := by
    rw [character_prod, DiscreteCard.character_eq ν, hχSC, max_eq_right hμ0]
  have hcard : card (DiscreteCard ν × (SigmaZero κ × CantorCube μ)) = (2 : Cardinal.{u}) ^ μ := by
    rw [card_prod, DiscreteCard.card_eq hν, hcardSC,
      max_eq_right ((hνκ.trans hκμ).trans (Cardinal.cantor μ).le)]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `PixleyRoy (CantorCube κ) ⊕ FortCard κ` fixes `c` and `χ` to exactly `κ`, yielding
`![κ, 2 ^ κ, 2 ^ κ, 2 ^ κ, κ, 2 ^ κ]`. -/
theorem classicSixVec_pixleyRoy_cantor_sum_fort {κ : Cardinal.{u}}
    (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (PixleyRoy (CantorCube κ) ⊕ FortCard κ) =
      ![κ, (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ,
        κ, (2 : Cardinal.{u}) ^ κ] := by
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  have : Infinite (PixleyRoy (CantorCube κ)) := PixleyRoy.infinite
  have : Infinite (FortCard κ) := FortCard.infinite hκ
  have hκ2κ : κ ≤ (2 : Cardinal.{u}) ^ κ := (Cardinal.cantor κ).le
  have hwc : weight (CantorCube κ) ≤ card (CantorCube κ) := by
    rw [CantorCube.weight_eq hκ, CantorCube.card_eq hκ]; exact hκ2κ
  have hc : cellularity (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = κ := by
    rw [cellularity_sum, FortCard.cellularity_eq hκ]
    exact max_eq_right (PixleyRoy.cellularity_le.trans (CantorCube.weight_eq hκ).le)
  have hd : density (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [density_sum, PixleyRoy.density_eq, CantorCube.card_eq hκ, FortCard.density_eq hκ,
      max_eq_left hκ2κ]
  have hw : weight (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [weight_sum, PixleyRoy.weight_eq_of_weight_le_card hwc, CantorCube.card_eq hκ,
      FortCard.weight_eq hκ, max_eq_left hκ2κ]
  have hL : lindelofDegree (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [lindelofDegree_sum, PixleyRoy.lindelofDegree_eq, CantorCube.card_eq hκ,
      FortCard.lindelofDegree_eq κ, max_eq_left (hκ.trans hκ2κ)]
  have hχ : character (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = κ := by
    rw [character_sum, FortCard.character_eq hκ]
    exact max_eq_right (PixleyRoy.character_le.trans (CantorCube.weight_eq hκ).le)
  have hcard : card (PixleyRoy (CantorCube κ) ⊕ FortCard κ) = (2 : Cardinal.{u}) ^ κ := by
    rw [card_sum, PixleyRoy.card_eq, CantorCube.card_eq hκ, FortCard.card_eq hκ, max_eq_left hκ2κ]
  ext i; fin_cases i <;> simp [classicSixVec, hc, hd, hw, hL, hχ, hcard]

/-- `AlexandroffDup (CantorCube κ)` has exact vector
`![2 ^ κ, 2 ^ κ, 2 ^ κ, ℵ₀, κ, 2 ^ κ]`. -/
theorem classicSixVec_alexandroffDup_cantor {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    classicSixVec (AlexandroffDup (CantorCube κ)) =
      ![(2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ, (2 : Cardinal.{u}) ^ κ,
        (ℵ₀ : Cardinal.{u}), κ, (2 : Cardinal.{u}) ^ κ] := by
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  ext i; fin_cases i <;>
    simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
      AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
      AlexandroffDup.card_eq, CantorCube.card_eq hκ, CantorCube.weight_eq hκ,
      CantorCube.lindelofDegree_eq κ, CantorCube.character_eq hκ,
      max_eq_left (Cardinal.cantor κ).le]

/-- `AlexandroffDup (SubspaceCantor κ hκ₂)` has exact vector `![κ, κ, κ, ℵ₀, ℵ₀, κ]` for
`ℵ₀ ≤ κ ≤ 𝔠`. -/
theorem classicSixVec_alexandroffDup_subspaceCantor {κ : Cardinal.{u}}
    (hκ₁ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκ₂ : κ ≤ (𝔠 : Cardinal.{u})) :
    classicSixVec (AlexandroffDup (SubspaceCantor κ hκ₂)) =
      ![κ, κ, κ, (ℵ₀ : Cardinal.{u}), (ℵ₀ : Cardinal.{u}), κ] := by
  have : Infinite (SubspaceCantor κ hκ₂) := SubspaceCantor.infinite hκ₁ hκ₂
  ext i; fin_cases i <;>
    simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
      AlexandroffDup.weight_eq, AlexandroffDup.lindelofDegree_eq, AlexandroffDup.character_eq,
      AlexandroffDup.card_eq, SubspaceCantor.card_eq hκ₁ hκ₂, SubspaceCantor.weight_eq hκ₂,
      SubspaceCantor.lindelofDegree_eq hκ₂, SubspaceCantor.character_eq hκ₂,
      max_eq_left hκ₁]

/-- `PixleyRoy (SubspaceCantor κ hκ₂)` has exact vector `![ℵ₀, κ, κ, κ, ℵ₀, κ]` for
`ℵ₀ ≤ κ ≤ 𝔠`. -/
theorem classicSixVec_pixleyRoy_subspaceCantor {κ : Cardinal.{u}}
    (hκ₁ : (ℵ₀ : Cardinal.{u}) ≤ κ) (hκ₂ : κ ≤ (𝔠 : Cardinal.{u})) :
    classicSixVec (PixleyRoy (SubspaceCantor κ hκ₂)) =
      ![(ℵ₀ : Cardinal.{u}), κ, κ, κ, (ℵ₀ : Cardinal.{u}), κ] := by
  have : Infinite (SubspaceCantor κ hκ₂) := SubspaceCantor.infinite hκ₁ hκ₂
  have hwc : weight (SubspaceCantor κ hκ₂) ≤ card (SubspaceCantor κ hκ₂) := by
    rw [SubspaceCantor.weight_eq hκ₂, SubspaceCantor.card_eq hκ₁ hκ₂]; exact hκ₁
  have hc : cellularity (PixleyRoy (SubspaceCantor κ hκ₂)) = (ℵ₀ : Cardinal.{u}) :=
    le_antisymm (PixleyRoy.cellularity_le.trans (SubspaceCantor.weight_eq hκ₂).le)
      (aleph0_le_cellularity _)
  have hχ : character (PixleyRoy (SubspaceCantor κ hκ₂)) = (ℵ₀ : Cardinal.{u}) :=
    le_antisymm (PixleyRoy.character_le.trans (SubspaceCantor.weight_eq hκ₂).le)
      (aleph0_le_character _)
  ext i; fin_cases i <;>
    simp [classicSixVec, hc, hχ, PixleyRoy.density_eq, PixleyRoy.weight_eq_of_weight_le_card hwc,
      PixleyRoy.lindelofDegree_eq, PixleyRoy.card_eq, SubspaceCantor.card_eq hκ₁ hκ₂]

end CompositeVectors

end TopologyByExample.Cardinals

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.ClassicSix
section _Consolidated_008

/-!
# The Classic Six binary classification framework and ZFC / CH / GCH upper bounds

This module formalizes the 40-property binary order classification of the Classic Six cardinal
functions `(c, d, w, L, χ, |X|)` together with the two benchmark cardinals `(ℵ₀, 𝔠)` on infinite
Hausdorff spaces (`X : Type`).

## Main definitions

* `classicEightVec X`: the 8-tuple `![ℵ₀, 𝔠, c(X), d(X), w(X), L(X), χ(X), |X|]`.
* `classicSixPairs`: the exact 40 ordered pairs `(i, j) : Fin 8 × Fin 8` that are not resolved
  by the ZFC Hasse order (`ℵ₀ ≤ ·`, `ℵ₀ < 𝔠`, `c ≤ d ≤ w`, `L ≤ w`, `χ ≤ w`, `d ≤ |X|`, `L ≤ |X|`).
* `classicSixProp k X` and `classicSixRow X`: the 40 binary `a ≤ b` properties and the resulting
  40-bit profile of a topological space `X`.
* `Rank8`, `denseRank8`: the canonical dense weak-order rank vector of an 8-tuple of cardinals.
* `zfcCandidates`, `chCandidates`, `gchCandidates`: computable lists of all ZFC-valid (`2854`),
  CH-valid (`699`), and GCH-valid (`304`) Classic Six weak-order profiles.

## Main statements

* `zfcCandidates_length` (`2854`), `chCandidates_length` (`699`), `gchCandidates_length` (`304`),
  `gapCandidates_length` (`2155`), `nonGchCandidates_length` (`2550`).
* `row_injective_of_valid`: the 40-bit binary row uniquely determines a valid dense weak-order
  rank vector.
* `denseRank8_mem_zfcCandidates`: every infinite `T₂` space lies in `zfcCandidates`.
* `denseRank8_mem_chCandidates`: under `CH`, every infinite `T₂` space lies in `chCandidates`,
  refuting all `2155` gap profiles (`gapProfile_not_realised_of_ch`).
* `denseRank8_mem_gchCandidates`: under `GCH`, every infinite `T₂` space lies in `gchCandidates`,
  refuting all `2550` non-GCH profiles (`nonGchProfile_not_realised_of_gch`).
* `realisedRows_ncard_le_zfc` (`≤ 2854`), `realisedRows_ncard_le_ch` (`≤ 699`),
  `realisedRows_ncard_le_gch` (`≤ 304`).

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.Cardinals

/-! ### The 8-tuple of cardinals and the 40 binary `a ≤ b` properties -/

/-- The 8 benchmark and Classic Six cardinals of a space `X : Type`, indexed in order
`0 = ℵ₀, 1 = 𝔠, 2 = c, 3 = d, 4 = w, 5 = L, 6 = χ, 7 = |X|`. -/
noncomputable def classicEightVec (X : Type) [TopologicalSpace X] : Fin 8 → Cardinal.{0} :=
  ![(ℵ₀ : Cardinal.{0}), (𝔠 : Cardinal.{0}),
    cellularity X, density X, weight X, lindelofDegree X, character X, card X]

/-- Ordered pairs `(i, j)` of indices in `Fin 8` whose inequality `v i ≤ v j` is always forced
by the ZFC Hasse poset (including reflexivity `i = j`). -/
def isHasseForcedTrue (i j : Nat) : Bool :=
  i == j || i == 0 ||
  (i == 2 && (j == 3 || j == 4 || j == 7)) ||
  (i == 3 && (j == 4 || j == 7)) ||
  (i == 5 && (j == 4 || j == 7)) ||
  (i == 6 && j == 4)

/-- The single ordered pair `(1, 0)` (`𝔠 ≤ ℵ₀`) that is always false in ZFC. -/
def isHasseForcedFalse (i j : Nat) : Bool :=
  i == 1 && j == 0

/-- The canonical list of all 40 unresolved ordered pairs `(i, j)` for `a ≤ b`. -/
def classicSixPairsList : List (Fin 8 × Fin 8) :=
  (List.finRange 8).flatMap fun i ↦
    (List.finRange 8).filterMap fun j ↦
      if isHasseForcedTrue i.val j.val || isHasseForcedFalse i.val j.val then none
      else some (i, j)

theorem classicSixPairsList_length : classicSixPairsList.length = 40 := by decide

/-- The 40 unresolved binary comparison pairs `(i, j) : Fin 8 × Fin 8`. -/
def classicSixPairs (k : Fin 40) : Fin 8 × Fin 8 :=
  classicSixPairsList.get ⟨k.val, classicSixPairsList_length.symm ▸ k.isLt⟩

theorem mem_classicSixPairs_of_unresolved (i j : Fin 8)
    (h1 : isHasseForcedTrue i.val j.val = false)
    (h2 : isHasseForcedFalse i.val j.val = false) :
    ∃ k : Fin 40, classicSixPairs k = (i, j) := by
  have hmem : (i, j) ∈ classicSixPairsList := by
    unfold classicSixPairsList
    rw [List.mem_flatMap]
    refine ⟨i, List.mem_finRange i, ?_⟩
    rw [List.mem_filterMap]
    refine ⟨j, List.mem_finRange j, ?_⟩
    simp [h1, h2]
  obtain ⟨idx, hidx⟩ := List.get_of_mem hmem
  exact ⟨⟨idx.val, classicSixPairsList_length ▸ idx.isLt⟩, hidx⟩

/-- The `k`-th binary `a ≤ b` property in the Classic Six framework. -/
def classicSixProp (k : Fin 40) (X : Type) [TopologicalSpace X] : Prop :=
  classicEightVec X (classicSixPairs k).1 ≤ classicEightVec X (classicSixPairs k).2

/-- The 40-bit Boolean profile of `X` over the Classic Six binary properties. -/
noncomputable def classicSixRow (X : Type) [TopologicalSpace X] : Fin 40 → Bool :=
  fun k ↦ Classical.propDecidable (classicSixProp k X) |>.decide

/-! ### Dense weak-order ranks on 8 elements -/

/-- A rank vector assigning natural-number levels to the 8 quantities
`(ℵ₀, 𝔠, c, d, w, L, χ, |X|)`. -/
structure Rank8 where
  /-- Rank of `ℵ₀`. -/
  a0 : Nat
  /-- Rank of `𝔠 = 2 ^ ℵ₀`. -/
  cont : Nat
  /-- Rank of cellularity `c(X)`. -/
  c : Nat
  /-- Rank of density `d(X)`. -/
  d : Nat
  /-- Rank of weight `w(X)`. -/
  w : Nat
  /-- Rank of Lindelöf degree `L(X)`. -/
  L : Nat
  /-- Rank of character `χ(X)`. -/
  chi : Nat
  /-- Rank of cardinality `|X|`. -/
  card : Nat
  deriving DecidableEq, Repr

namespace Rank8

/-- Coordinate accessor `Fin 8 → Nat`. -/
def get (r : Rank8) : Fin 8 → Nat
  | ⟨0, _⟩ => r.a0
  | ⟨1, _⟩ => r.cont
  | ⟨2, _⟩ => r.c
  | ⟨3, _⟩ => r.d
  | ⟨4, _⟩ => r.w
  | ⟨5, _⟩ => r.L
  | ⟨6, _⟩ => r.chi
  | ⟨7, _⟩ => r.card

@[ext]
theorem ext_get {r₁ r₂ : Rank8} (h : ∀ i : Fin 8, r₁.get i = r₂.get i) : r₁ = r₂ := by
  cases r₁; cases r₂
  congr 1
  · exact h 0
  · exact h 1
  · exact h 2
  · exact h 3
  · exact h 4
  · exact h 5
  · exact h 6
  · exact h 7

/-- All 8 rank values as a list. -/
def toList (r : Rank8) : List Nat :=
  [r.a0, r.cont, r.c, r.d, r.w, r.L, r.chi, r.card]

theorem mem_toList_iff (r : Rank8) (n : Nat) :
    n ∈ r.toList ↔ ∃ i : Fin 8, r.get i = n := by
  simp only [toList, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
    · exact ⟨2, rfl⟩
    · exact ⟨3, rfl⟩
    · exact ⟨4, rfl⟩
    · exact ⟨5, rfl⟩
    · exact ⟨6, rfl⟩
    · exact ⟨7, rfl⟩
  · rintro ⟨i, rfl⟩
    fin_cases i <;> simp [get]

/-- The 40-bit Boolean profile induced by a `Rank8`. -/
def row (r : Rank8) : Fin 40 → Bool :=
  fun k ↦ decide (r.get (classicSixPairs k).1 ≤ r.get (classicSixPairs k).2)

/-- Number of strict gap levels strictly between `ℵ₀` and `𝔠`. -/
def gapCount (r : Rank8) : Nat := r.cont - r.a0 - 1

/-- Check that `r` is a dense rank vector (its set of values is `{0, ..., m}` for some `m ≤ 7`). -/
def isDense (r : Rank8) : Bool :=
  r.toList.all fun x ↦ x < 8 && (List.range x).all fun y ↦ r.toList.contains y

/-- The ZFC Hasse + join + 6 exponential rules at `ℵ₀` on a `Rank8`. -/
def isZfcCore (r : Rank8) : Bool :=
  r.a0 == 0 && 1 ≤ r.cont &&
  r.c ≤ r.d && r.d ≤ r.w && r.L ≤ r.w && r.chi ≤ r.w &&
  r.d ≤ r.card && r.L ≤ r.card &&
  r.w ≤ max r.card r.chi &&
  !(r.w == 0 && r.cont < r.card) &&
  !(r.card == 0 && r.cont < r.w) &&
  !(r.d ≤ r.cont && r.chi == 0 && r.cont < r.card) &&
  !(r.chi == 0 && r.L == 0 && r.cont < r.card) &&
  !(r.c == 0 && r.chi == 0 && r.cont < r.card) &&
  !(r.c == 0 && r.L == 0 && r.chi ≤ r.cont && r.cont < r.d)

/-- `CH` condition on a dense rank vector: no invariant lies strictly between `ℵ₀` and `𝔠`. -/
def isChRule (r : Rank8) : Bool :=
  r.cont == 1

/-- `GCH` condition on a dense rank vector: `CH` plus no strict intermediate cardinal inside
`|X| ≤ 2^w`, `w ≤ 2^|X|`, `|X| ≤ 2^(c·χ)`, `|X| ≤ 2^(L·χ)`, and no pair `u < v` inside
Pospíšil's `|X| ≤ 2^(2^d)` or the network bound `w ≤ 2^(2^(d·L))`. -/
def isGchRule (r : Rank8) : Bool :=
  r.cont == 1 &&
  !(r.toList.any fun u ↦ r.w < u && u < r.card) &&
  !(r.toList.any fun u ↦ r.card < u && u < r.w) &&
  !(r.toList.any fun u ↦ max r.c r.chi < u && u < r.card) &&
  !(r.toList.any fun u ↦ max r.L r.chi < u && u < r.card) &&
  !(r.toList.any fun u ↦ r.toList.any fun v ↦ r.d < u && u < v && v < r.card) &&
  !(r.toList.any fun u ↦ r.toList.any fun v ↦ max r.d r.L < u && u < v && v < r.w)

/-- If two dense `Rank8` vectors induce the same preorder on `Fin 8`, they are equal. -/
theorem eq_of_le_iff {r₁ r₂ : Rank8} (hd₁ : r₁.isDense = true) (hd₂ : r₂.isDense = true)
    (hle : ∀ i j : Fin 8, r₁.get i ≤ r₁.get j ↔ r₂.get i ≤ r₂.get j) : r₁ = r₂ := by
  have hlt : ∀ i j : Fin 8, r₁.get i < r₁.get j ↔ r₂.get i < r₂.get j := fun i j ↦ by
    rw [← not_le, ← not_le, hle]
  have hdense : ∀ {r : Rank8}, r.isDense = true → ∀ (i : Fin 8) (y : Nat),
      y < r.get i → ∃ j : Fin 8, r.get j = y := by
    intro r hd i y hy
    simp only [isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
      List.contains_eq_mem, List.mem_range] at hd
    have hi : r.get i ∈ r.toList := (mem_toList_iff r _).mpr ⟨i, rfl⟩
    exact (mem_toList_iff r y).mp ((hd (r.get i) hi).2 y hy)
  have hbound : ∀ k : Nat, ∀ i : Fin 8, r₁.get i ≤ k → r₂.get i ≤ k := by
    intro k
    induction k with
    | zero =>
      intro i hi
      by_contra hpos
      have h0lt : 0 < r₂.get i := Nat.pos_of_ne_zero (by omega)
      obtain ⟨j, hj⟩ := hdense hd₂ i 0 h0lt
      have hlt2 : r₂.get j < r₂.get i := by omega
      have hlt1 : r₁.get j < r₁.get i := (hlt j i).mpr hlt2
      omega
    | succ k ih =>
      intro i hi
      by_contra hgt
      have hlt2 : k + 1 < r₂.get i := Nat.lt_of_not_ge hgt
      obtain ⟨j, hj⟩ := hdense hd₂ i (k + 1) hlt2
      have hlt1 : r₁.get j < r₁.get i := (hlt j i).mpr (by omega)
      have hj1 : r₁.get j ≤ k := by omega
      have hj2 : r₂.get j ≤ k := ih j hj1
      omega
  have hbound' : ∀ k : Nat, ∀ i : Fin 8, r₂.get i ≤ k → r₁.get i ≤ k := by
    intro k
    induction k with
    | zero =>
      intro i hi
      by_contra hpos
      have h0lt : 0 < r₁.get i := Nat.pos_of_ne_zero (by omega)
      obtain ⟨j, hj⟩ := hdense hd₁ i 0 h0lt
      have hlt1 : r₁.get j < r₁.get i := by omega
      have hlt2 : r₂.get j < r₂.get i := (hlt j i).mp hlt1
      omega
    | succ k ih =>
      intro i hi
      by_contra hgt
      have hlt1 : k + 1 < r₁.get i := Nat.lt_of_not_ge hgt
      obtain ⟨j, hj⟩ := hdense hd₁ i (k + 1) hlt1
      have hlt2 : r₂.get j < r₂.get i := (hlt j i).mp (by omega)
      have hj2 : r₂.get j ≤ k := by omega
      have hj1 : r₁.get j ≤ k := ih j hj2
      omega
  exact ext_get fun i ↦ le_antisymm (hbound' (r₂.get i) i le_rfl) (hbound (r₁.get i) i le_rfl)

/-- Every valid ZFC `Rank8` satisfies the forced Hasse inequalities. -/
theorem hasse_of_isZfcCore {r : Rank8} (hz : r.isZfcCore = true) :
    (∀ i j : Fin 8, isHasseForcedTrue i.val j.val = true → r.get i ≤ r.get j) ∧
    (∀ i j : Fin 8, isHasseForcedFalse i.val j.val = true → ¬ r.get i ≤ r.get j) := by
  simp only [isZfcCore, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hz
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha0, hcont⟩, hcd⟩, hdw⟩, hLw⟩, hchiw⟩, hdcard⟩, hLcard⟩, _⟩,
    _⟩, _⟩, _⟩, _⟩, _⟩ := hz
  constructor
  · intro i j h
    fin_cases i <;> fin_cases j <;> simp [isHasseForcedTrue, get] at h ⊢ <;> omega
  · intro i j h
    fin_cases i <;> fin_cases j <;> simp [isHasseForcedFalse, get] at h ⊢; omega

/-- **Injectivity of the 40-bit encoding**: on valid dense ZFC profiles, `Rank8.row` is
injective, so the 40 binary `a ≤ b` properties determine the weak order uniquely. -/
theorem row_injective_of_valid {r₁ r₂ : Rank8}
    (hd₁ : r₁.isDense = true) (hz₁ : r₁.isZfcCore = true)
    (hd₂ : r₂.isDense = true) (hz₂ : r₂.isZfcCore = true)
    (hrow : r₁.row = r₂.row) : r₁ = r₂ := by
  refine eq_of_le_iff hd₁ hd₂ fun i j ↦ ?_
  by_cases ht : isHasseForcedTrue i.val j.val = true
  · exact iff_of_true ((hasse_of_isZfcCore hz₁).1 i j ht) ((hasse_of_isZfcCore hz₂).1 i j ht)
  · by_cases hf : isHasseForcedFalse i.val j.val = true
    · exact iff_of_false ((hasse_of_isZfcCore hz₁).2 i j hf) ((hasse_of_isZfcCore hz₂).2 i j hf)
    · have ht' : isHasseForcedTrue i.val j.val = false := Bool.eq_false_iff.mpr ht
      have hf' : isHasseForcedFalse i.val j.val = false := Bool.eq_false_iff.mpr hf
      obtain ⟨k, hk⟩ := mem_classicSixPairs_of_unresolved i j ht' hf'
      have hfun := congrFun hrow k
      simp only [row, hk] at hfun
      simpa using hfun

end Rank8

/-! ### Dense rank of an arbitrary 8-tuple of cardinals -/

/-- The dense rank of coordinate `i` in `v : Fin 8 → Cardinal.{0}`: the number of distinct
values of `v` strictly smaller than `v i`. -/
noncomputable def denseRankCoord (v : Fin 8 → Cardinal.{0}) (i : Fin 8) : Nat :=
  ({x ∈ range v | x < v i}).ncard

theorem finite_below_range (v : Fin 8 → Cardinal.{0}) (i : Fin 8) :
    ({x ∈ range v | x < v i}).Finite :=
  (Set.finite_range v).subset fun _ hx ↦ hx.1

theorem denseRankCoord_le_iff (v : Fin 8 → Cardinal.{0}) (i j : Fin 8) :
    denseRankCoord v i ≤ denseRankCoord v j ↔ v i ≤ v j := by
  unfold denseRankCoord
  constructor
  · intro hle
    by_contra hnot
    have hlt : v j < v i := not_le.mp hnot
    have hssub : {x ∈ range v | x < v j} ⊂ {x ∈ range v | x < v i} := by
      refine ⟨fun x hx ↦ ⟨hx.1, hx.2.trans hlt⟩, fun hsub ↦ ?_⟩
      exact lt_irrefl _ (hsub ⟨⟨j, rfl⟩, hlt⟩).2
    exact not_lt.mpr hle (Set.ncard_lt_ncard hssub (finite_below_range v i))
  · intro hle
    exact Set.ncard_le_ncard (fun _ hx ↦ ⟨hx.1, lt_of_lt_of_le hx.2 hle⟩)
      (finite_below_range v j)

theorem denseRankCoord_lt_iff (v : Fin 8 → Cardinal.{0}) (i j : Fin 8) :
    denseRankCoord v i < denseRankCoord v j ↔ v i < v j := by
  rw [← not_le, ← not_le, denseRankCoord_le_iff]

theorem denseRankCoord_eq_iff (v : Fin 8 → Cardinal.{0}) (i j : Fin 8) :
    denseRankCoord v i = denseRankCoord v j ↔ v i = v j := by
  rw [le_antisymm_iff, le_antisymm_iff, denseRankCoord_le_iff, denseRankCoord_le_iff]

theorem denseRankCoord_lt_eight (v : Fin 8 → Cardinal.{0}) (i : Fin 8) :
    denseRankCoord v i < 8 := by
  unfold denseRankCoord
  have hssub : {x ∈ range v | x < v i} ⊂ range v := by
    refine ⟨fun _ hx ↦ hx.1, fun hsub ↦ ?_⟩
    exact lt_irrefl _ (hsub ⟨i, rfl⟩).2
  calc
    ({x ∈ range v | x < v i}).ncard < (range v).ncard :=
      Set.ncard_lt_ncard hssub (Set.finite_range v)
    _ ≤ (Set.univ : Set (Fin 8)).ncard := by
      rw [← image_univ]; exact Set.ncard_image_le (Set.finite_univ)
    _ = 8 := by simp

theorem denseRankCoord_surj_below (v : Fin 8 → Cardinal.{0}) :
    ∀ (k : Nat) (i : Fin 8), denseRankCoord v i = k → ∀ {m : Nat}, m < k →
      ∃ j : Fin 8, denseRankCoord v j = m := by
  intro k
  induction k with
  | zero => intro _ _ _ hm; exact absurd hm (Nat.not_lt_zero _)
  | succ k ih =>
    intro i hi m hm
    set M : Set Cardinal.{0} := {x ∈ range v | x < v i}
    have hMfin : M.Finite := finite_below_range v i
    have hMcard : M.ncard = k + 1 := hi
    have hMne : M.Nonempty := Set.nonempty_of_ncard_ne_zero (by omega)
    let MF : Finset Cardinal.{0} := hMfin.toFinset
    have hMFne : MF.Nonempty := hMfin.toFinset_nonempty.mpr hMne
    let y := MF.max' hMFne
    have hyM : y ∈ M := hMfin.mem_toFinset.mp (Finset.max'_mem MF hMFne)
    obtain ⟨j, hjy⟩ := hyM.1
    have hfilt : {x ∈ range v | x < v j} = M \ {y} := by
      ext x
      simp only [mem_ofPred_eq, mem_sdiff, mem_singleton_iff, hjy, M]
      constructor
      · rintro ⟨hxR, hxy⟩
        exact ⟨⟨hxR, hxy.trans hyM.2⟩, hxy.ne⟩
      · rintro ⟨⟨hxR, hxvi⟩, hne⟩
        have hle : x ≤ y := Finset.le_max' MF x (hMfin.mem_toFinset.mpr ⟨hxR, hxvi⟩)
        exact ⟨hxR, lt_of_le_of_ne hle hne⟩
    have hjrank : denseRankCoord v j = k := by
      unfold denseRankCoord
      rw [hfilt, Set.ncard_sdiff_singleton_of_mem hyM, hMcard]
      exact Nat.add_sub_cancel k 1
    rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hlt | rfl
    · exact ih j hjrank hlt
    · exact ⟨j, hjrank⟩

/-- The canonical dense `Rank8` of an 8-tuple of cardinals. -/
noncomputable def denseRank8 (v : Fin 8 → Cardinal.{0}) : Rank8 where
  a0 := denseRankCoord v 0
  cont := denseRankCoord v 1
  c := denseRankCoord v 2
  d := denseRankCoord v 3
  w := denseRankCoord v 4
  L := denseRankCoord v 5
  chi := denseRankCoord v 6
  card := denseRankCoord v 7

theorem denseRank8_get (v : Fin 8 → Cardinal.{0}) (i : Fin 8) :
    (denseRank8 v).get i = denseRankCoord v i := by
  fin_cases i <;> rfl

theorem denseRank8_isDense (v : Fin 8 → Cardinal.{0}) : (denseRank8 v).isDense = true := by
  simp only [Rank8.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    List.contains_eq_mem, List.mem_range]
  intro x hx
  obtain ⟨i, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hx
  rw [denseRank8_get]
  refine ⟨denseRankCoord_lt_eight v i, fun y hy ↦ ?_⟩
  obtain ⟨j, hj⟩ := denseRankCoord_surj_below v (denseRankCoord v i) i rfl hy
  exact (Rank8.mem_toList_iff _ _).mpr ⟨j, by rw [denseRank8_get, hj]⟩

theorem classicSixRow_eq_rank_row (X : Type) [TopologicalSpace X] :
    classicSixRow X = (denseRank8 (classicEightVec X)).row := by
  funext k
  simp only [classicSixRow, classicSixProp, Rank8.row, denseRank8_get]
  by_cases h : classicEightVec X (classicSixPairs k).1 ≤ classicEightVec X (classicSixPairs k).2
  · have h' : denseRankCoord (classicEightVec X) (classicSixPairs k).1 ≤
        denseRankCoord (classicEightVec X) (classicSixPairs k).2 :=
      (denseRankCoord_le_iff _ _ _).mpr h
    simp [h, h']
  · have h' : ¬ denseRankCoord (classicEightVec X) (classicSixPairs k).1 ≤
        denseRankCoord (classicEightVec X) (classicSixPairs k).2 := by
      rwa [denseRankCoord_le_iff]
    simp [h, h']

/-! ### Exact enumeration of all 2862 ZFC, 703 CH, and 306 GCH profiles -/

/-- A 6-tuple of dense ranks for `(c, d, w, L, χ, |X|)` relative to `ℵ₀ = 0` (without `𝔠`). -/
structure Rank6 where
  /-- Rank of `c(X)`. -/
  c : Nat
  /-- Rank of `d(X)`. -/
  d : Nat
  /-- Rank of `w(X)`. -/
  w : Nat
  /-- Rank of `L(X)`. -/
  L : Nat
  /-- Rank of `χ(X)`. -/
  chi : Nat
  /-- Rank of `|X|`. -/
  card : Nat
  deriving DecidableEq, Repr

namespace Rank6

/-- List of values `{0, c, d, w, L, χ, |X|}`. -/
def toList (s : Rank6) : List Nat :=
  [0, s.c, s.d, s.w, s.L, s.chi, s.card]

/-- Maximum rank value attained in `s`. -/
def maxVal (s : Rank6) : Nat :=
  max s.c (max s.d (max s.w (max s.L (max s.chi s.card))))

/-- Check that `{0, c, d, w, L, χ, |X|}` is a dense initial segment `{0, ..., m}` with `m ≤ 6`. -/
def isDense (s : Rank6) : Bool :=
  s.toList.all fun x ↦ x < 7 && (List.range x).all fun y ↦ s.toList.contains y

/-- Check the dense initial segment once, at its largest value. -/
def isDenseFast (s : Rank6) : Bool :=
  s.maxVal < 7 && (List.range (s.maxVal + 1)).all fun y ↦ s.toList.contains y

/-- The faster density test checks exactly the original condition. -/
theorem isDenseFast_eq (s : Rank6) : s.isDenseFast = s.isDense := by
  have hmax : s.maxVal ∈ s.toList := by
    simp only [maxVal, toList, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have hle : ∀ x ∈ s.toList, x ≤ s.maxVal := by
    intro x hx
    simp only [toList, List.mem_cons, List.not_mem_nil, or_false] at hx
    simp only [maxVal]
    omega
  apply Bool.eq_iff_iff.mpr
  simp only [isDenseFast, isDense, List.all_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, List.contains_eq_mem, List.mem_range]
  constructor
  · rintro ⟨hb, hd⟩ x hx
    exact ⟨(hle x hx).trans_lt hb, fun y hy ↦ hd y (by have := hle x hx; omega)⟩
  · intro h
    refine ⟨(h _ hmax).1, fun y hy ↦ ?_⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hy) with hlt | rfl
    · exact (h _ hmax).2 y hlt
    · exact hmax

/-- Insert `cont` at an existing level `1 ≤ cont ≤ s.maxVal`. -/
def insertShared (s : Rank6) (cont : Nat) : Rank8 :=
  ⟨0, cont, s.c, s.d, s.w, s.L, s.chi, s.card⟩

/-- Insert `cont = k + 1` as a new level strictly above `k`, shifting values `> k` up by `1`. -/
def insertUnique (s : Rank6) (k : Nat) : Rank8 :=
  let sh (x : Nat) : Nat := if k < x then x + 1 else x
  ⟨0, k + 1, sh s.c, sh s.d, sh s.w, sh s.L, sh s.chi, sh s.card⟩

end Rank6

/-- Closed interval `[lo, hi]` as a list of natural numbers (empty when `hi < lo`). -/
def natRange (lo hi : Nat) : List Nat :=
  (List.range (hi + 1 - lo)).map (· + lo)

theorem mem_natRange {lo hi x : Nat} : x ∈ natRange lo hi ↔ lo ≤ x ∧ x ≤ hi := by
  unfold natRange
  rw [List.mem_map]
  constructor
  · rintro ⟨k, hk, rfl⟩
    have hlt := List.mem_range.mp hk
    omega
  · rintro ⟨h1, h2⟩
    refine ⟨x - lo, List.mem_range.mpr (by omega), by omega⟩

/-- Computable list of all `384` dense Hasse + join-law 6-tuples `(c, d, w, L, χ, |X|)`. -/
def dense6List : List Rank6 :=
  (natRange 0 6).flatMap fun c ↦
    (natRange c 6).flatMap fun d ↦
      (natRange 0 6).flatMap fun L ↦
        (natRange 0 6).flatMap fun chi ↦
          (natRange (max d L) 6).flatMap fun card ↦
            (natRange (max d (max L chi)) (min 6 (max card chi))).filterMap fun w ↦
              let s : Rank6 := ⟨c, d, w, L, chi, card⟩
              if Rank6.isDenseFast s then some s else none

theorem dense6List_length : dense6List.length = 384 := by decide +kernel

theorem mem_dense6List_of_valid (s : Rank6)
    (hc : s.c < 7) (hd : s.d < 7) (hw : s.w < 7) (hL : s.L < 7) (hchi : s.chi < 7)
    (hcard : s.card < 7) (hcd : s.c ≤ s.d) (hdcard : s.d ≤ s.card) (hLcard : s.L ≤ s.card)
    (hdw : s.d ≤ s.w) (hLw : s.L ≤ s.w) (hchiw : s.chi ≤ s.w)
    (hjoin : s.w ≤ max s.card s.chi) (hdense : s.isDense = true) :
    s ∈ dense6List := by
  rcases s with ⟨c, d, w, L, chi, card⟩
  dsimp only at *
  unfold dense6List
  rw [List.mem_flatMap]
  refine ⟨c, mem_natRange.mpr ⟨Nat.zero_le _, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨d, mem_natRange.mpr ⟨hcd, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨L, mem_natRange.mpr ⟨Nat.zero_le _, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨chi, mem_natRange.mpr ⟨Nat.zero_le _, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨card, mem_natRange.mpr ⟨max_le hdcard hLcard, by omega⟩, ?_⟩
  rw [List.mem_filterMap]
  refine ⟨w, mem_natRange.mpr ⟨max_le hdw (max_le hLw hchiw), le_min (by omega) hjoin⟩, ?_⟩
  simp [Rank6.isDenseFast_eq, hdense]

/-- All `2854` ZFC-valid Classic Six dense weak-order profiles. -/
def zfcCandidates : List Rank8 :=
  dense6List.flatMap fun s ↦
    let m := s.maxVal
    let shared := (List.range m).filterMap fun i ↦
      let r := s.insertShared (i + 1)
      if r.isZfcCore then some r else none
    let unique := (List.range (m + 1)).filterMap fun k ↦
      let r := s.insertUnique k
      if r.isZfcCore then some r else none
    shared ++ unique

/-- All `699` CH-valid (0-gap) Classic Six dense weak-order profiles. -/
def chCandidates : List Rank8 :=
  zfcCandidates.filter Rank8.isChRule

/-- All `304` GCH-valid Classic Six dense weak-order profiles. -/
def gchCandidates : List Rank8 :=
  zfcCandidates.filter Rank8.isGchRule

/-- Joint summary of all 5 exact candidate counts, checked in a single kernel reduction pass. -/
theorem candidates_counts :
    zfcCandidates.length = 2854 ∧
    chCandidates.length = 699 ∧
    gchCandidates.length = 304 ∧
    (zfcCandidates.filter fun r ↦ !r.isChRule).length = 2155 ∧
    (zfcCandidates.filter fun r ↦ !r.isGchRule).length = 2550 := by
  decide +kernel

/-- Exact count of ZFC-valid Classic Six profiles: `2854`. -/
theorem zfcCandidates_length : zfcCandidates.length = 2854 := candidates_counts.1

/-- Exact count of CH-valid (0-gap) Classic Six profiles: `699`. -/
theorem chCandidates_length : chCandidates.length = 699 := candidates_counts.2.1

/-- Exact count of GCH-valid Classic Six profiles: `304`. -/
theorem gchCandidates_length : gchCandidates.length = 304 := candidates_counts.2.2.1

/-- Exact count of gap profiles (`cont > 1`) refuted by `CH`: `2155`. -/
theorem gapCandidates_length :
    (zfcCandidates.filter fun r ↦ !r.isChRule).length = 2155 := candidates_counts.2.2.2.1

/-- Exact count of non-GCH profiles refuted by `GCH`: `2550`. -/
theorem nonGchCandidates_length :
    (zfcCandidates.filter fun r ↦ !r.isGchRule).length = 2550 := candidates_counts.2.2.2.2

/-- Every dense `Rank8` satisfying `isZfcCore` belongs to `zfcCandidates`. -/
theorem mem_zfcCandidates_of_valid (r : Rank8) (hdense : r.isDense = true)
    (hzfc : r.isZfcCore = true) : r ∈ zfcCandidates := by
  have hz := hzfc
  simp only [Rank8.isZfcCore, Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff,
    beq_iff_eq, decide_eq_true_eq, decide_eq_false_iff_not] at hz
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha0, hcont1⟩, hcd⟩, hdw⟩, hLw⟩, hchiw⟩, hdcard⟩, hLcard⟩, hjoin⟩,
    _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hz
  have hdense' : ∀ x ∈ r.toList, x < 8 ∧ ∀ y < x, y ∈ r.toList := by
    simp only [Rank8.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
      List.contains_eq_mem, List.mem_range] at hdense
    exact hdense
  rcases Bool.eq_false_or_eq_true ([r.c, r.d, r.w, r.L, r.chi, r.card].contains r.cont) with
    hshared | hunique
  swap
  · -- Case 1: `r.cont` does NOT appear among `{c, d, w, L, chi, card}`.
    have hcont_not6 : r.cont ∉ [r.c, r.d, r.w, r.L, r.chi, r.card] := by
      simpa [List.contains_eq_mem] using hunique
    let dec (x : Nat) : Nat := if r.cont < x then x - 1 else x
    let s : Rank6 := ⟨dec r.c, dec r.d, dec r.w, dec r.L, dec r.chi, dec r.card⟩
    have hdec_mono : ∀ {a b : Nat}, a ≤ b → dec a ≤ dec b := by
      intro a b hab; dsimp only [dec]; split_ifs <;> omega
    have hdec_max : ∀ a b : Nat, dec (max a b) = max (dec a) (dec b) := by
      intro a b; dsimp only [dec]; split_ifs <;> omega
    have hdec_sh : ∀ x : Nat, x ≠ r.cont →
        (if r.cont - 1 < dec x then dec x + 1 else dec x) = x := by
      intro x hne; dsimp only [dec]; split_ifs <;> omega
    have hne6 : r.c ≠ r.cont ∧ r.d ≠ r.cont ∧ r.w ≠ r.cont ∧
        r.L ≠ r.cont ∧ r.chi ≠ r.cont ∧ r.card ≠ r.cont := by
      simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hcont_not6
      refine ⟨Ne.symm hcont_not6.1, Ne.symm hcont_not6.2.1, Ne.symm hcont_not6.2.2.1,
        Ne.symm hcont_not6.2.2.2.1, Ne.symm hcont_not6.2.2.2.2.1, Ne.symm hcont_not6.2.2.2.2.2⟩
    have hr_eq : s.insertUnique (r.cont - 1) = r := by
      cases r
      simp only [Rank6.insertUnique, s] at *
      congr 1
      · exact ha0.symm
      · omega
      · exact hdec_sh _ hne6.1
      · exact hdec_sh _ hne6.2.1
      · exact hdec_sh _ hne6.2.2.1
      · exact hdec_sh _ hne6.2.2.2.1
      · exact hdec_sh _ hne6.2.2.2.2.1
      · exact hdec_sh _ hne6.2.2.2.2.2
    have hdec_lt7 : ∀ x ∈ [r.c, r.d, r.w, r.L, r.chi, r.card], dec x < 7 := by
      intro x hx
      have hx8 : x < 8 := (hdense' x (by
        simp only [Rank8.toList, List.mem_cons] at hx ⊢
        exact Or.inr (Or.inr hx))).1
      have hxne : x ≠ r.cont := fun h ↦ hcont_not6 (h ▸ hx)
      have hcont8 : r.cont < 8 := (hdense' r.cont (by simp [Rank8.toList])).1
      dsimp only [dec]
      split_ifs <;> omega
    have hmem_s : ∀ x ∈ s.toList, x < 7 ∧ ∀ y < x, y ∈ s.toList := by
      intro x hx
      have h0 : dec 0 = 0 := by dsimp only [dec]; split_ifs <;> omega
      have hmem_orig : ∃ z ∈ [0, r.c, r.d, r.w, r.L, r.chi, r.card], dec z = x := by
        simp only [Rank6.toList, s, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact ⟨0, by simp, h0⟩
        · exact ⟨r.c, by simp, rfl⟩
        · exact ⟨r.d, by simp, rfl⟩
        · exact ⟨r.w, by simp, rfl⟩
        · exact ⟨r.L, by simp, rfl⟩
        · exact ⟨r.chi, by simp, rfl⟩
        · exact ⟨r.card, by simp, rfl⟩
      obtain ⟨z, hz, rfl⟩ := hmem_orig
      have hz_lt7 : dec z < 7 := by
        rcases List.mem_cons.mp hz with rfl | hz6
        · rw [h0]; omega
        · exact hdec_lt7 z hz6
      refine ⟨hz_lt7, fun y hy ↦ ?_⟩
      let z' : Nat := if y < r.cont then y else y + 1
      have hz'_lt : z' < z := by
        have hzne : z ≠ r.cont := by
          rcases List.mem_cons.mp hz with rfl | hz6
          · omega
          · exact fun h ↦ hcont_not6 (h ▸ hz6)
        dsimp only [z', dec] at hy ⊢
        split_ifs at hy ⊢ <;> omega
      have hz'_in_r : z' ∈ r.toList := by
        have hz_in_r : z ∈ r.toList := by
          simp only [Rank8.toList, ha0, List.mem_cons] at hz ⊢
          rcases hz with rfl | hz6
          · exact Or.inl rfl
          · exact Or.inr (Or.inr hz6)
        exact (hdense' z hz_in_r).2 z' hz'_lt
      have hz'_ne : z' ≠ r.cont := by dsimp only [z']; split_ifs <;> omega
      have hdec_z' : dec z' = y := by dsimp only [dec, z']; split_ifs <;> omega
      rw [← hdec_z']
      simp only [Rank8.toList, ha0, List.mem_cons, List.not_mem_nil, or_false] at hz'_in_r
      simp only [Rank6.toList, s, List.mem_cons, List.not_mem_nil, or_false]
      rcases hz'_in_r with h | h | h | h | h | h | h | h
      · exact Or.inl (by rw [h, h0])
      · exact absurd h hz'_ne
      · exact Or.inr (Or.inl (congrArg dec h))
      · exact Or.inr (Or.inr (Or.inl (congrArg dec h)))
      · exact Or.inr (Or.inr (Or.inr (Or.inl (congrArg dec h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (congrArg dec h)))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (congrArg dec h))))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (congrArg dec h))))))
    have hs_dense : s.isDense = true := by
      simp only [Rank6.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
        List.contains_eq_mem, List.mem_range]
      exact hmem_s
    have hs_mem : s ∈ dense6List :=
      mem_dense6List_of_valid s
        (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp))
        (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp))
        (hdec_mono hcd) (hdec_mono hdcard) (hdec_mono hLcard)
        (hdec_mono hdw) (hdec_mono hLw) (hdec_mono hchiw)
        (by rw [← hdec_max]; exact hdec_mono hjoin) hs_dense
    have hk_le : r.cont - 1 ≤ s.maxVal := by
      have hprev : r.cont - 1 ∈ r.toList :=
        (hdense' r.cont (by simp [Rank8.toList])).2 (r.cont - 1) (by omega)
      simp only [Rank8.toList, ha0, List.mem_cons, List.not_mem_nil, or_false] at hprev
      have hdec_prev : dec (r.cont - 1) = r.cont - 1 := by
        dsimp only [dec]; split_ifs <;> omega
      simp only [Rank6.maxVal, s]
      rcases hprev with h | h | h | h | h | h | h | h
      · omega
      · omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
    unfold zfcCandidates
    rw [List.mem_flatMap]
    refine ⟨s, hs_mem, List.mem_append_right _ ?_⟩
    rw [List.mem_filterMap]
    refine ⟨r.cont - 1, List.mem_range.mpr (by omega), ?_⟩
    rw [hr_eq, ite_eq_left hzfc]
  · -- Case 2: `r.cont` appears among `{c, d, w, L, chi, card}`.
    let s : Rank6 := ⟨r.c, r.d, r.w, r.L, r.chi, r.card⟩
    have hcont_in_6 : r.cont ∈ [r.c, r.d, r.w, r.L, r.chi, r.card] := by
      simpa [List.contains_eq_mem] using hshared
    have htoList_eq : ∀ x, x ∈ r.toList ↔ x ∈ s.toList := by
      intro x
      simp only [Rank8.toList, Rank6.toList, s, ha0, List.mem_cons, List.not_mem_nil, or_false]
      constructor
      · rintro (rfl | rfl | hrest)
        · exact Or.inl rfl
        · right; simpa [List.mem_cons] using hcont_in_6
        · exact Or.inr hrest
      · rintro (rfl | hrest)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr hrest)
    have hmax_lt7 : ∀ x ∈ s.toList, x < 7 := by
      intro x hx
      have hsub : ∀ y < x + 1, y ∈ s.toList := by
        intro y hy
        rcases Nat.lt_succ_iff_lt_or_eq.mp hy with hlt | rfl
        · exact (htoList_eq y).mp ((hdense' x ((htoList_eq x).mpr hx)).2 y hlt)
        · exact hx
      have hcard : (List.range (x + 1)).length ≤ s.toList.length := by
        have hnd : (List.range (x + 1)).Nodup := List.nodup_range
        have hfin := Finset.card_le_card
          (show (List.range (x + 1)).toFinset ⊆ s.toList.toFinset by
            intro y hy
            rw [List.mem_toFinset] at hy ⊢
            exact hsub y (List.mem_range.mp hy))
        rw [List.toFinset_card_of_nodup hnd] at hfin
        exact hfin.trans (List.toFinset_card_le s.toList)
      simp only [List.length_range, Rank6.toList, List.length_cons, List.length_nil] at hcard
      omega
    have hs_dense : s.isDense = true := by
      simp only [Rank6.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
        List.contains_eq_mem, List.mem_range]
      intro x hx
      refine ⟨hmax_lt7 x hx,
        fun y hy ↦ (htoList_eq y).mp ((hdense' x ((htoList_eq x).mpr hx)).2 y hy)⟩
    have hs_mem : s ∈ dense6List :=
      mem_dense6List_of_valid s
        (hmax_lt7 _ (by simp [Rank6.toList, s])) (hmax_lt7 _ (by simp [Rank6.toList, s]))
        (hmax_lt7 _ (by simp [Rank6.toList, s])) (hmax_lt7 _ (by simp [Rank6.toList, s]))
        (hmax_lt7 _ (by simp [Rank6.toList, s])) (hmax_lt7 _ (by simp [Rank6.toList, s]))
        hcd hdcard hLcard hdw hLw hchiw hjoin hs_dense
    have hcont_le_max : r.cont ≤ s.maxVal := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hcont_in_6
      simp only [Rank6.maxVal, s]
      rcases hcont_in_6 with h | h | h | h | h | h <;> rw [h] <;> omega
    have hr_eq : s.insertShared (r.cont - 1 + 1) = r := by
      cases r
      simp only [Rank6.insertShared, s] at *
      congr 1 <;> omega
    unfold zfcCandidates
    rw [List.mem_flatMap]
    refine ⟨s, hs_mem, List.mem_append_left _ ?_⟩
    rw [List.mem_filterMap]
    refine ⟨r.cont - 1, List.mem_range.mpr (by omega), ?_⟩
    rw [hr_eq, ite_eq_left hzfc]

/-! ### ZFC, CH, and GCH cover theorems for infinite Hausdorff spaces -/

/-- Every Hausdorff space `X` satisfies all ZFC Classic Six rank rules (with the `ℵ₀`-floor). -/
theorem denseRank8_isZfcCore (X : Type) [TopologicalSpace X] [T2Space X] :
    (denseRank8 (classicEightVec X)).isZfcCore = true := by
  let v := classicEightVec X
  have ha0_min : ∀ i : Fin 8, v 0 ≤ v i := by
    intro i; fin_cases i
    · exact le_rfl
    · exact Cardinal.aleph0_lt_continuum.le
    · exact aleph0_le_cellularity X
    · exact aleph0_le_density X
    · exact aleph0_le_weight X
    · exact aleph0_le_lindelofDegree X
    · exact aleph0_le_character X
    · exact aleph0_le_card X
  have ha0 : denseRankCoord v 0 = 0 := by
    unfold denseRankCoord
    have hemp : {x ∈ range v | x < v 0} = ∅ := by
      ext x
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      rintro ⟨i, rfl⟩
      exact not_lt.mpr (ha0_min i)
    rw [hemp, Set.ncard_empty]
  have hcont : 1 ≤ denseRankCoord v 1 := by
    have hlt : denseRankCoord v 0 < denseRankCoord v 1 :=
      (denseRankCoord_lt_iff v 0 1).mpr Cardinal.aleph0_lt_continuum
    omega
  have hcd : denseRankCoord v 2 ≤ denseRankCoord v 3 :=
    (denseRankCoord_le_iff v 2 3).mpr (cellularity_le_density X)
  have hdw : denseRankCoord v 3 ≤ denseRankCoord v 4 :=
    (denseRankCoord_le_iff v 3 4).mpr (density_le_weight X)
  have hLw : denseRankCoord v 5 ≤ denseRankCoord v 4 :=
    (denseRankCoord_le_iff v 5 4).mpr (lindelofDegree_le_weight X)
  have hchiw : denseRankCoord v 6 ≤ denseRankCoord v 4 :=
    (denseRankCoord_le_iff v 6 4).mpr (character_le_weight X)
  have hdcard : denseRankCoord v 3 ≤ denseRankCoord v 7 :=
    (denseRankCoord_le_iff v 3 7).mpr (density_le_card X)
  have hLcard : denseRankCoord v 5 ≤ denseRankCoord v 7 :=
    (denseRankCoord_le_iff v 5 7).mpr (lindelofDegree_le_card X)
  have hjoin : denseRankCoord v 4 ≤ max (denseRankCoord v 7) (denseRankCoord v 6) := by
    rcases le_max_iff.mp (weight_le_max_card_character X) with h1 | h2
    · exact le_max_of_le_left ((denseRankCoord_le_iff v 4 7).mpr h1)
    · exact le_max_of_le_right ((denseRankCoord_le_iff v 4 6).mpr h2)
  have hexp1 : ¬ (denseRankCoord v 4 = 0 ∧ denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hw0, hgt⟩
    have hw : weight X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 4 0).mp (hw0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) := card_le_continuum_of_weight_le_aleph0 hw
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp2 : ¬ (denseRankCoord v 7 = 0 ∧ denseRankCoord v 1 < denseRankCoord v 4) := by
    rintro ⟨hc0, hgt⟩
    have hc : card X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 7 0).mp (hc0.trans ha0.symm)).le
    have hle : weight X ≤ (𝔠 : Cardinal.{0}) := weight_le_continuum_of_card_le_aleph0 hc
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 4).mp hgt) hle
  have hexp3 : ¬ (denseRankCoord v 3 ≤ denseRankCoord v 1 ∧ denseRankCoord v 6 = 0 ∧
      denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hd, hchi0, hgt⟩
    have hd' : density X ≤ (𝔠 : Cardinal.{0}) := (denseRankCoord_le_iff v 3 1).mp hd
    have hchi' : character X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 6 0).mp (hchi0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_density_le_continuum_of_character_le_aleph0 hd' hchi'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp4 : ¬ (denseRankCoord v 6 = 0 ∧ denseRankCoord v 5 = 0 ∧
      denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hchi0, hL0, hgt⟩
    have hchi' : character X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 6 0).mp (hchi0.trans ha0.symm)).le
    have hL' : lindelofDegree X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 5 0).mp (hL0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0 hchi' hL'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp5 : ¬ (denseRankCoord v 2 = 0 ∧ denseRankCoord v 6 = 0 ∧
      denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hc0, hchi0, hgt⟩
    have hc' : cellularity X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 2 0).mp (hc0.trans ha0.symm)).le
    have hchi' : character X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 6 0).mp (hchi0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0 hc' hchi'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp6 : ¬ (denseRankCoord v 2 = 0 ∧ denseRankCoord v 5 = 0 ∧
      denseRankCoord v 6 ≤ denseRankCoord v 1 ∧ denseRankCoord v 1 < denseRankCoord v 3) := by
    rintro ⟨hc0, hL0, hchi, hgt⟩
    have hc' : cellularity X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 2 0).mp (hc0.trans ha0.symm)).le
    have hL' : lindelofDegree X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 5 0).mp (hL0.trans ha0.symm)).le
    have hchi' : character X ≤ (𝔠 : Cardinal.{0}) := (denseRankCoord_le_iff v 6 1).mp hchi
    have hle : density X ≤ (𝔠 : Cardinal.{0}) :=
      density_le_continuum_of_ccc_lindelof_character_le_continuum hc' hL' hchi'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 3).mp hgt) hle
  simp only [Rank8.isZfcCore, denseRank8, Bool.and_eq_true, Bool.not_eq_true',
    Bool.and_eq_false_iff, beq_iff_eq, beq_eq_false_iff_ne]
  refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha0, decide_eq_true hcont⟩, decide_eq_true hcd⟩, decide_eq_true hdw⟩,
    decide_eq_true hLw⟩, decide_eq_true hchiw⟩, decide_eq_true hdcard⟩, decide_eq_true hLcard⟩,
    decide_eq_true hjoin⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · by_cases h : denseRankCoord v 4 = 0
    · exact Or.inr (decide_eq_false fun hgt ↦ hexp1 ⟨h, hgt⟩)
    · exact Or.inl h
  · by_cases h : denseRankCoord v 7 = 0
    · exact Or.inr (decide_eq_false fun hgt ↦ hexp2 ⟨h, hgt⟩)
    · exact Or.inl h
  · by_cases h1 : denseRankCoord v 3 ≤ denseRankCoord v 1
    · by_cases h2 : denseRankCoord v 6 = 0
      · exact Or.inr (decide_eq_false fun hgt ↦ hexp3 ⟨h1, h2, hgt⟩)
      · exact Or.inl (Or.inr h2)
    · exact Or.inl (Or.inl (decide_eq_false h1))
  · by_cases h1 : denseRankCoord v 6 = 0
    · by_cases h2 : denseRankCoord v 5 = 0
      · exact Or.inr (decide_eq_false fun hgt ↦ hexp4 ⟨h1, h2, hgt⟩)
      · exact Or.inl (Or.inr h2)
    · exact Or.inl (Or.inl h1)
  · by_cases h1 : denseRankCoord v 2 = 0
    · by_cases h2 : denseRankCoord v 6 = 0
      · exact Or.inr (decide_eq_false fun hgt ↦ hexp5 ⟨h1, h2, hgt⟩)
      · exact Or.inl (Or.inr h2)
    · exact Or.inl (Or.inl h1)
  · by_cases h1 : denseRankCoord v 2 = 0
    · by_cases h2 : denseRankCoord v 5 = 0
      · by_cases h3 : denseRankCoord v 6 ≤ denseRankCoord v 1
        · exact Or.inr (decide_eq_false fun hgt ↦ hexp6 ⟨h1, h2, h3, hgt⟩)
        · exact Or.inl (Or.inr (decide_eq_false h3))
      · exact Or.inl (Or.inl (Or.inr h2))
    · exact Or.inl (Or.inl (Or.inl h1))

/-- **ZFC upper-bound cover theorem**: every Hausdorff space has its Classic Six rank
in the `2854`-element list `zfcCandidates`. -/
theorem denseRank8_mem_zfcCandidates (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ∈ zfcCandidates :=
  mem_zfcCandidates_of_valid _ (denseRank8_isDense _) (denseRank8_isZfcCore X)

/-- Under `CH` (`𝔠 = ℵ₁`), every Hausdorff space has `cont = 1` (zero gap levels),
hence belongs to the `699`-element list `chCandidates`. -/
theorem denseRank8_mem_chCandidates (X : Type) [TopologicalSpace X] [T2Space X]
    (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1) :
    denseRank8 (classicEightVec X) ∈ chCandidates := by
  rw [chCandidates, List.mem_filter]
  refine ⟨denseRank8_mem_zfcCandidates X, ?_⟩
  simp only [Rank8.isChRule, beq_iff_eq, denseRank8]
  let v := classicEightVec X
  have h1 : 1 ≤ denseRankCoord v 1 := by
    have hlt : denseRankCoord v 0 < denseRankCoord v 1 :=
      (denseRankCoord_lt_iff v 0 1).mpr Cardinal.aleph0_lt_continuum
    omega
  by_contra hne
  have hgt : 1 < denseRankCoord v 1 := lt_of_le_of_ne h1 (Ne.symm hne)
  obtain ⟨j, hj⟩ := denseRankCoord_surj_below v (denseRankCoord v 1) 1 rfl hgt
  have ha0 : denseRankCoord v 0 = 0 := by
    have hz := denseRank8_isZfcCore X
    simp only [Rank8.isZfcCore, Bool.and_eq_true, beq_iff_eq, denseRank8] at hz
    exact hz.1.1.1.1.1.1.1.1.1.1.1.1.1.1
  have hlt1 : v 0 < v j := (denseRankCoord_lt_iff v 0 j).mp (by omega)
  have hlt2 : v j < v 1 := (denseRankCoord_lt_iff v j 1).mp (by omega)
  exact not_strict_between_aleph0_continuum_of_ch hCH hlt1 hlt2

/-- Every one of the `2155` gap profiles is formally impossible under `CH`. -/
theorem gapProfile_not_realised_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1)
    {r : Rank8} (hgap : r.isChRule = false) (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ≠ r := by
  intro hEq
  have hmem := denseRank8_mem_chCandidates X hCH
  rw [hEq, chCandidates, List.mem_filter] at hmem
  rw [hgap] at hmem
  exact Bool.false_ne_true hmem.2

/-- Under `GCH`, every Hausdorff space belongs to the `304`-element list
`gchCandidates`. -/
theorem denseRank8_mem_gchCandidates (X : Type) [TopologicalSpace X] [T2Space X]
    (hGCH : GCH.{0}) :
    denseRank8 (classicEightVec X) ∈ gchCandidates := by
  rw [gchCandidates, List.mem_filter]
  refine ⟨denseRank8_mem_zfcCandidates X, ?_⟩
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1 := ch_of_gch hGCH
  have hch_mem := denseRank8_mem_chCandidates X hCH
  rw [chCandidates, List.mem_filter] at hch_mem
  have hcont1 : (denseRank8 (classicEightVec X)).cont = 1 := by
    simpa [Rank8.isChRule] using hch_mem.2
  let v := classicEightVec X
  have hno_between : ∀ (a b : Fin 8), (ℵ₀ : Cardinal.{0}) ≤ v a → v b ≤ (2 : Cardinal.{0}) ^ v a →
      ∀ u ∈ (denseRank8 v).toList, ¬ ((denseRank8 v).get a < u ∧ u < (denseRank8 v).get b) := by
    intro a b ha hle u hu ⟨h1, h2⟩
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    rw [denseRank8_get, denseRank8_get] at h1 h2
    have hlt1 : v a < v j := (denseRankCoord_lt_iff v a j).mp h1
    have hlt2 : v j < v b := (denseRankCoord_lt_iff v j b).mp h2
    exact not_strict_between_of_gch hGCH ha hlt1 (lt_of_lt_of_le hlt2 hle)
  have hno1 : ∀ u ∈ (denseRank8 v).toList,
      ¬ ((denseRank8 v).w < u ∧ u < (denseRank8 v).card) :=
    hno_between 4 7 (aleph0_le_weight X) (card_le_two_pow_weight X)
  have hno2 : ∀ u ∈ (denseRank8 v).toList,
      ¬ ((denseRank8 v).card < u ∧ u < (denseRank8 v).w) :=
    hno_between 7 4 (aleph0_le_card X) (weight_le_two_pow_card X)
  have hno3 : ∀ u ∈ (denseRank8 v).toList,
      ¬ (max (denseRank8 v).c (denseRank8 v).chi < u ∧ u < (denseRank8 v).card) := by
    intro u hu ⟨h1, h2⟩
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    rw [denseRank8_get] at h1 h2
    have hlt1 : max (cellularity X) (character X) < v j :=
      max_lt ((denseRankCoord_lt_iff v 2 j).mp (lt_of_le_of_lt (le_max_left _ _) h1))
        ((denseRankCoord_lt_iff v 6 j).mp (lt_of_le_of_lt (le_max_right _ _) h1))
    have hlt2 : v j < card X := (denseRankCoord_lt_iff v j 7).mp h2
    have hbound : card X ≤ (2 : Cardinal.{0}) ^ max (cellularity X) (character X) := by
      calc
        card X ≤ (2 : Cardinal.{0}) ^ (cellularity X * character X) :=
          card_le_two_pow_cellularity_mul_character X
        _ = (2 : Cardinal.{0}) ^ max (cellularity X) (character X) := by
          rw [Cardinal.mul_eq_max (aleph0_le_cellularity X) (aleph0_le_character X)]
    exact not_strict_between_of_gch hGCH ((aleph0_le_cellularity X).trans (le_max_left _ _))
      hlt1 (lt_of_lt_of_le hlt2 hbound)
  have hno4 : ∀ u ∈ (denseRank8 v).toList,
      ¬ (max (denseRank8 v).L (denseRank8 v).chi < u ∧ u < (denseRank8 v).card) := by
    intro u hu ⟨h1, h2⟩
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    rw [denseRank8_get] at h1 h2
    have hlt1 : max (lindelofDegree X) (character X) < v j :=
      max_lt ((denseRankCoord_lt_iff v 5 j).mp (lt_of_le_of_lt (le_max_left _ _) h1))
        ((denseRankCoord_lt_iff v 6 j).mp (lt_of_le_of_lt (le_max_right _ _) h1))
    have hlt2 : v j < card X := (denseRankCoord_lt_iff v j 7).mp h2
    have hbound : card X ≤ (2 : Cardinal.{0}) ^ max (lindelofDegree X) (character X) := by
      calc
        card X ≤ (2 : Cardinal.{0}) ^ (character X * lindelofDegree X) :=
          card_le_two_pow_character_mul_lindelofDegree X
        _ = (2 : Cardinal.{0}) ^ max (lindelofDegree X) (character X) := by
          rw [Cardinal.mul_eq_max (aleph0_le_character X) (aleph0_le_lindelofDegree X), max_comm]
    exact not_strict_between_of_gch hGCH ((aleph0_le_lindelofDegree X).trans (le_max_left _ _))
      hlt1 (lt_of_lt_of_le hlt2 hbound)
  have hno5 : ∀ u ∈ (denseRank8 v).toList, ∀ w ∈ (denseRank8 v).toList,
      ¬ ((denseRank8 v).d < u ∧ u < w ∧ w < (denseRank8 v).card) := by
    intro u hu w hw ⟨hdu, huw, hwcard⟩
    obtain ⟨i, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hw
    rw [denseRank8_get] at hdu huw hwcard
    rw [denseRank8_get] at huw
    have h1 : density X < v i := (denseRankCoord_lt_iff v 3 i).mp hdu
    have h2 : v i < v j := (denseRankCoord_lt_iff v i j).mp huw
    have h3 : v j < card X := (denseRankCoord_lt_iff v j 7).mp hwcard
    have h2d_le_vi : (2 : Cardinal.{0}) ^ density X ≤ v i := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH (aleph0_le_density X) h1 (not_le.mp hnot)
    have h2vi_le_vj : (2 : Cardinal.{0}) ^ v i ≤ v j := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH ((aleph0_le_density X).trans h1.le) h2 (not_le.mp hnot)
    have h22d_le_vj : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ density X) ≤ v j :=
      (Cardinal.power_le_power_left (by norm_num) h2d_le_vi).trans h2vi_le_vj
    exact not_le.mpr (lt_of_le_of_lt h22d_le_vj h3) (card_le_two_pow_two_pow_density X)
  have hno6 : ∀ u ∈ (denseRank8 v).toList, ∀ w ∈ (denseRank8 v).toList,
      ¬ (max (denseRank8 v).d (denseRank8 v).L < u ∧ u < w ∧ w < (denseRank8 v).w) := by
    intro u hu w hw ⟨hdLu, huw, hww⟩
    obtain ⟨i, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hw
    rw [denseRank8_get] at hdLu huw hww
    rw [denseRank8_get] at huw
    have h1 : max (density X) (lindelofDegree X) < v i :=
      max_lt ((denseRankCoord_lt_iff v 3 i).mp (lt_of_le_of_lt (le_max_left _ _) hdLu))
        ((denseRankCoord_lt_iff v 5 i).mp (lt_of_le_of_lt (le_max_right _ _) hdLu))
    have h2 : v i < v j := (denseRankCoord_lt_iff v i j).mp huw
    have h3 : v j < weight X := (denseRankCoord_lt_iff v j 4).mp hww
    have hdL_inf : (ℵ₀ : Cardinal.{0}) ≤ max (density X) (lindelofDegree X) :=
      (aleph0_le_density X).trans (le_max_left _ _)
    have h2dL_le_vi : (2 : Cardinal.{0}) ^ max (density X) (lindelofDegree X) ≤ v i := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH hdL_inf h1 (not_le.mp hnot)
    have h2vi_le_vj : (2 : Cardinal.{0}) ^ v i ≤ v j := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH (hdL_inf.trans h1.le) h2 (not_le.mp hnot)
    have h22dL_le_vj :
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (density X * lindelofDegree X)) ≤ v j := by
      rw [Cardinal.mul_eq_max (aleph0_le_density X) (aleph0_le_lindelofDegree X)]
      exact (Cardinal.power_le_power_left (by norm_num) h2dL_le_vi).trans h2vi_le_vj
    exact not_le.mpr (lt_of_le_of_lt h22dL_le_vj h3)
      (weight_le_two_pow_two_pow_density_mul_lindelofDegree X)
  simp only [Rank8.isGchRule, Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false,
    beq_iff_eq, decide_eq_true_eq]
  refine ⟨⟨⟨⟨⟨⟨hcont1, hno1⟩, hno2⟩, hno3⟩, hno4⟩, ?_⟩, ?_⟩
  · intro u hu hne
    rcases List.any_eq_true.mp hne with ⟨w, hw, hpred⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hpred
    exact hno5 u hu w hw ⟨hpred.1.1, hpred.1.2, hpred.2⟩
  · intro u hu hne
    rcases List.any_eq_true.mp hne with ⟨w, hw, hpred⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hpred
    exact hno6 u hu w hw ⟨hpred.1.1, hpred.1.2, hpred.2⟩

/-- Every one of the `2550` non-GCH profiles is formally impossible under `GCH`. -/
theorem nonGchProfile_not_realised_of_gch (hGCH : GCH.{0})
    {r : Rank8} (hng : r.isGchRule = false) (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ≠ r := by
  intro hEq
  have hmem := denseRank8_mem_gchCandidates X hGCH
  rw [hEq, gchCandidates, List.mem_filter] at hmem
  rw [hng] at hmem
  exact Bool.false_ne_true hmem.2

/-! ### Exact `Set.ncard` upper bounds on realised 40-bit rows -/

/-- The set of all 40-bit Classic Six binary profiles realised by some infinite Hausdorff space. -/
def realisedRows : Set (Fin 40 → Bool) :=
  {row | ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧ classicSixRow X = row}

theorem realisedRows_subset_list (L : List Rank8)
    (hcover : ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ∈ L) :
    realisedRows ⊆ (L.map Rank8.row).toFinset := by
  rintro row ⟨X, tX, hinf, ht2, rfl⟩
  rw [Finset.mem_coe, List.mem_toFinset, classicSixRow_eq_rank_row]
  exact List.mem_map_of_mem (hcover X)

/-- **ZFC cardinality upper bound**: at most `2854` of the `2^40` binary profiles can be realised
by an infinite Hausdorff space. -/
theorem realisedRows_ncard_le_zfc : realisedRows.ncard ≤ 2854 := by
  calc
    realisedRows.ncard ≤ ((zfcCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list zfcCandidates fun X ↦ denseRank8_mem_zfcCandidates X)
        (Finset.finite_toSet _)
    _ = (zfcCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (zfcCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 2854 := by rw [List.length_map, zfcCandidates_length]

/-- **CH cardinality upper bound**: under `CH`, at most `699` profiles are realised. -/
theorem realisedRows_ncard_le_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1) :
    realisedRows.ncard ≤ 699 := by
  calc
    realisedRows.ncard ≤ ((chCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list chCandidates fun X ↦ denseRank8_mem_chCandidates X hCH)
        (Finset.finite_toSet _)
    _ = (chCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (chCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 699 := by rw [List.length_map, chCandidates_length]

/-- **GCH cardinality upper bound**: under `GCH`, at most `304` profiles are realised. -/
theorem realisedRows_ncard_le_gch (hGCH : GCH.{0}) :
    realisedRows.ncard ≤ 304 := by
  calc
    realisedRows.ncard ≤ ((gchCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list gchCandidates fun X ↦ denseRank8_mem_gchCandidates X hGCH)
        (Finset.finite_toSet _)
    _ = (gchCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (gchCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 304 := by rw [List.length_map, gchCandidates_length]

end TopologyByExample.Cardinals

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargeContinuumBernstein
section _Consolidated_009

/-!
# A first-countable Lindelöf ccc space of density continuum

Label reals by finite subsets of the line, with every label occurring in every
uncountable closed set. At each real retain only those points of its ordinary
neighbourhoods whose labels extend its own. The empty label ensures Lindelöfness,
finite unions give the countable chain condition, and the singleton labels force
density continuum even when the continuum is singular.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.Cardinals.BernsteinLabels

/-- A request specifies a finite label and a closed set via a dense sequence. -/
private abbrev Request := Finset ℝ × (ℕ → ℝ)

private theorem mk_request : #Request = 𝔠 := by
  simp only [Request, mk_prod, mk_finset_of_infinite, mk_arrow, lift_id, mk_nat, mk_real,
    continuum_power_aleph0, continuum_mul_self]

private theorem mk_closed {K : Set ℝ} (hK : IsClosed K) (hu : ¬K.Countable) : #K = 𝔠 := by
  refine le_antisymm ((mk_set_le K).trans_eq mk_real) ?_
  obtain ⟨f, hf, -, hinj⟩ := hK.exists_nat_bool_injection_of_not_countable hu
  let g : (ℕ → Bool) → K := fun v ↦ ⟨f v, hf (mem_range_self v)⟩
  have hg : Function.Injective g := fun _ _ h ↦ hinj (congrArg Subtype.val h)
  have hc : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
  exact hc.ge.trans (mk_le_of_injective hg)

/-- Choose a fresh real for each request, then extend the prescribed labels to the line. -/
theorem exists_label : ∃ L : ℝ → Finset ℝ, ∀ K : Set ℝ, IsClosed K → ¬K.Countable →
    ∀ F : Finset ℝ, ∃ x ∈ K, L x = F := by
  classical
  let e : Request ≃ BernsteinRecursion.Index :=
    (Cardinal.eq.mp (mk_request.trans BernsteinRecursion.cardinal_index.symm)).some
  let C (i : Request) : Set ℝ :=
    if (closure (range i.2)).Countable then univ else closure (range i.2)
  have hc (i : Request) : #(C i) = 𝔠 := by
    unfold C
    split
    · rw [mk_univ, mk_real]
    · exact mk_closed isClosed_closure ‹_›
  let T := C ∘ e.symm
  have hT : ∀ a, #(T a) = 𝔠 := fun a ↦ hc (e.symm a)
  let p (i : Request) := (BernsteinRecursion.pairs T hT (e i)).1
  have hp : Function.Injective p :=
    (BernsteinRecursion.first_injective T hT).comp e.injective
  refine ⟨Function.extend p Prod.fst (fun _ ↦ ∅), ?_⟩
  intro K hK hu F
  obtain ⟨s, hs, hsk, hks⟩ := exists_countable_dense_subset K
  have he : closure s = K := (closure_minimal hsk hK).antisymm hks
  have hn : s.Nonempty := by
    by_contra! h
    exact hu (by rw [← he, h, closure_empty]; exact countable_empty)
  obtain ⟨f, rfl⟩ := hs.exists_eq_range hn
  refine ⟨p (F, f), ?_, hp.extend_apply _ _ _⟩
  simpa only [p, T, Function.comp_apply, Equiv.symm_apply_apply, C, he, hu, ↓reduceIte] using
    (BernsteinRecursion.pairs_spec T hT (e (F, f))).1

/-- The finite label of a real. -/
def label : ℝ → Finset ℝ := exists_label.choose

/-- Every label occurs in every uncountable closed set. -/
theorem label_closed {K : Set ℝ} (hK : IsClosed K) (hu : ¬K.Countable) (F : Finset ℝ) :
    ∃ x ∈ K, label x = F := exists_label.choose_spec K hK hu F

/-- Every label occurs in every nonempty open interval. -/
theorem label_open {U : Set ℝ} (hU : IsOpen U) (hn : U.Nonempty) (F : Finset ℝ) :
    ∃ x ∈ U, label x = F := by
  obtain ⟨a, ha⟩ := hn
  obtain ⟨b, hab, hsub⟩ := mem_nhdsGE_iff_exists_Icc_subset.mp
    (nhdsWithin_le_nhds (hU.mem_nhds ha))
  have hu : ¬(Icc a b).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_Icc_real hab]
    exact aleph0_lt_continuum.not_ge
  obtain ⟨x, hx, h⟩ := label_closed isClosed_Icc hu F
  exact ⟨x, hsub hx, h⟩

/-- The real line with its topology refined by inclusion of the finite labels. -/
structure Point where
  /-- The underlying real. -/
  val : ℝ

/-- Forgetting the refinement gives a bijection with the ordinary real line. -/
def equiv : Point ≃ ℝ := ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance : Infinite Point := Infinite.of_injective _ equiv.symm.injective

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Point, label x.val ⊆ label y.val → y.val ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy ↦ ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy ↦ mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

/-- A neighbourhood requires an ordinary neighbourhood and extension of the label. -/
theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point, label x.val ⊆ label y.val → y.val ∈ V → y ∈ U := Iff.rfl

/-- Restricting an ordinary open set to the labels containing a given finite set is open. -/
theorem isOpen_cone (F : Finset ℝ) {V : Set ℝ} (hV : IsOpen V) :
    IsOpen {y : Point | F ⊆ label y.val ∧ y.val ∈ V} :=
  isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx.2, fun _ hxy hy ↦ ⟨hx.1.trans hxy, hy⟩⟩

/-- The projection to the ordinary line is continuous. -/
theorem continuous_val : Continuous Point.val :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ _ hy ↦ hy⟩

instance : T2Space Point where
  t2 a b hne := by
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation (equiv.injective.ne hne)
    exact ⟨Point.val ⁻¹' U, Point.val ⁻¹' V, hU.preimage continuous_val, hV.preimage continuous_val,
      ha, hb, hdisj.preimage _⟩

/-- At the points labelled by the empty set the local topology is unchanged.
An ordinary open cover there leaves at most countably many points. -/
instance : LindelofSpace Point := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  let Y := {x : ℝ | label x = ∅}
  have h (x : Y) : ∃ (i : ι) (V : Set ℝ), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point, y.val ∈ V → y ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (Point.mk x.val)))
    obtain ⟨V, hv, hx, hs⟩ := isOpen_iff.mp (hU i) _ hi
    exact ⟨i, V, hv, hx, fun y ↦ hs y (show label x.val ⊆ _ from
      x.property.symm ▸ Finset.empty_subset _)⟩
  choose i V hV hx hs using h
  have hY : Y ⊆ ⋃ x, V x := fun x hxy ↦ mem_iUnion.mpr ⟨⟨x, hxy⟩, hx _⟩
  obtain ⟨t, ht, htY⟩ := (HereditarilyLindelofSpace.isLindelof Y).elim_countable_subcover
    V hV hY
  let K := (⋃ x ∈ t, V x)ᶜ
  have hK : K.Countable := by
    by_contra hu
    have hc : IsClosed K := (isOpen_biUnion fun x _ ↦ hV x).isClosed_compl
    obtain ⟨y, hy, hyY⟩ := label_closed hc hu ∅
    exact hy (htY hyY)
  obtain ⟨s, hs', hsc⟩ := (hK.image Point.mk).isLindelof.elim_countable_subcover U hU
    ((subset_univ _).trans hcov)
  refine ⟨i '' t ∪ s, (ht.image _).union hs', ?_⟩
  intro y _
  by_cases hy : y.val ∈ K
  · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hsc (mem_image_of_mem Point.mk hy))
    exact mem_biUnion (Or.inr hj : j ∈ i '' t ∪ s) hyj
  · obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (not_not.mp hy)
    exact mem_biUnion (Or.inl (mem_image_of_mem i hxt) : i x ∈ i '' t ∪ s) (hs x y hyx)

/-- Intersecting a countable local base with a fixed label cone suffices. -/
theorem character_eq : character Point = ℵ₀ := by
  have hr : character ℝ ≤ ℵ₀ := (character_eq_aleph0_iff.mpr inferInstance).le
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro x
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff le_rfl).mp hr x.val
  let cut (V : Set ℝ) := {y : Point | label x.val ⊆ label y.val ∧ y.val ∈ V}
  refine ⟨cut '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨b, hb', rfl⟩
    exact ⟨isOpen_cone _ (ho b hb').1, Finset.Subset.refl _, (ho b hb').2⟩
  · intro U hU hxU
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨b, hb', hbv⟩ := hb V hv hxv
    exact ⟨cut b, mem_image_of_mem cut hb', fun y hy ↦ hs y hy.1 (hbv hy.2)⟩

/-- Two cones over the same ordinary basic set meet at a point labelled by the union. -/
theorem cellularity_eq : cellularity Point = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro S ho hd
  have hr : weight ℝ ≤ ℵ₀ := (weight_eq_aleph0_iff.mpr inferInstance).le
  obtain ⟨B, hb, hc⟩ := (weight_le_iff le_rfl).mp hr
  have h (U : S) : ∃ (F : Finset ℝ) (b : B), b.val.Nonempty ∧
      ∀ y : Point, F ⊆ label y.val → y.val ∈ b.val → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp (ho _ U.property).1 x hx
    obtain ⟨b, hB, hxb, hbv⟩ := hb.exists_subset_of_mem_open hxv hv
    exact ⟨label x.val, ⟨b, hB⟩, ⟨x.val, hxb⟩, fun y hy hyb ↦ hs y hy (hbv hyb)⟩
  choose F b hn hs using h
  refine (mk_le_of_injective (f := b) ?_).trans hc
  intro U V he
  by_contra hne
  have hd' := disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
  obtain ⟨y, hy, hyF⟩ := label_open (hb.isOpen (b U).property) (hn U) (F U ∪ F V)
  have h₁ : F U ⊆ label y := by rw [hyF]; exact Finset.subset_union_left
  have h₂ : F V ⊆ label y := by rw [hyF]; exact Finset.subset_union_right
  exact hd' (hs U ⟨y⟩ h₁ hy) (hs V ⟨y⟩ h₂ (he ▸ hy))

/-- The set of points has cardinality continuum. -/
theorem card_eq : card Point = 𝔠 := by
  rw [card_eq_mk, mk_congr equiv, mk_real]

/-- The union of the finite labels on a dense subset must contain every real. -/
theorem density_eq : density Point = 𝔠 := by
  refine le_antisymm ((density_le_card _).trans_eq card_eq) ?_
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density Point
  have hcov : (univ : Set ℝ) ⊆ ⋃ x : D, (label x.val.val : Set ℝ) := by
    intro a _
    obtain ⟨x, _, hx⟩ := label_open isOpen_univ univ_nonempty {a}
    have hne : {y : Point | {a} ⊆ label y.val ∧ y.val ∈ (univ : Set ℝ)}.Nonempty :=
      ⟨⟨x⟩, by simp [hx]⟩
    obtain ⟨y, hy, hyD⟩ := dense_iff_inter_open.mp hd _ (isOpen_cone {a} isOpen_univ) hne
    exact mem_iUnion.mpr ⟨⟨y, hyD⟩, hy.1 (Finset.mem_singleton_self _)⟩
  calc
    𝔠 = #(univ : Set ℝ) := by rw [mk_univ, mk_real]
    _ ≤ #(⋃ x : D, (label x.val.val : Set ℝ)) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x ↦ (lt_aleph0_of_finite _).le))
    _ ≤ density Point * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density Point := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

/-- The local bases give the matching upper bound on weight. -/
theorem weight_eq : weight Point = 𝔠 := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (density_eq.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left aleph0_lt_continuum.le]

/-- There is a first-countable ccc Lindelöf Hausdorff space of density continuum in ZFC. -/
theorem exists_vec :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠] := by
  refine ⟨Point, inferInstance, inferInstance, inferInstance, ?_⟩
  have hL : lindelofDegree Point = ℵ₀ := lindelofDegree_eq_aleph0_iff.mpr inferInstance
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq, hL,
    character_eq, card_eq]

assert_standard_axioms exists_vec

end TopologyByExample.Cardinals.BernsteinLabels

end

end _Consolidated_009
