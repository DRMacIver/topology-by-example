/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin029
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin030`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWCellEuler
section _Consolidated_001

/-!
# Euler characteristic by alternating cell count

Mayer–Vietoris for the open cell and the complement of its centre computes
the change in Euler characteristic under a single cell attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes
universe u

private lemma euler_equiv {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) {z : ℤ} (h : HasEuler Y z) : HasEuler X z :=
  HasEulerOver.of_equiv (TopologyByExample.homotopyEquivSingularHomologyEquiv ℚ e) h

private lemma euler_contractible (X : Type*) [TopologicalSpace X] [ContractibleSpace X] :
    HasEuler X 1 := by
  have := contractible_rationallyAcyclic (X := X)
  exact HasEulerOver.of_acyclic

private lemma euler_empty (X : Type*) [TopologicalSpace X] [IsEmpty X] :
    HasEuler X 0 := by
  simpa using HasEulerOver.of_discrete (K := ℚ) (Z := X)

private lemma euler_sphere (k : ℕ) : HasEuler (EuclSphere k) (1 + (-1) ^ k) := by
  induction k with
  | zero =>
    apply HasEulerOver.of_homeomorph euclSphereZeroHomeomorphBool
    simpa [Nat.card_eq_fintype_card] using HasEulerOver.of_discrete (K := ℚ) (Z := Bool)
  | succ k ih =>
    have := euclSphereLower_contractible k
    have := euclSphereUpper_contractible k
    rw [show (1 : ℤ) + (-1) ^ (k+1) = 1 + 1 - (1 + (-1) ^ k) by ring]
    exact HasEulerOver.union (isOpen_euclSphereLower k) (isOpen_euclSphereUpper k)
      (euclSphereLower_union_upper k) (euler_contractible _) (euler_contractible _)
      (euler_equiv (euclSphereInterHomotopyEquiv k) ih)

private lemma euler_attach {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d : ℕ} (ca : CellAttach Y A d) {z : ℤ} (hA : HasEuler A z) :
    HasEuler Y (z + (-1) ^ d) := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := euler_contractible (Aᶜ : Set Y)
  cases d with
  | zero =>
    have hu : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
    have : IsEmpty ↥(A ∩ Aᶜ : Set Y) := ⟨fun z ↦ z.property.2 z.property.1⟩
    simpa only [pow_zero, sub_zero] using
      HasEulerOver.union hu hv (union_compl_self A) hA hg (euler_empty _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set Y) := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = ca.center
      · subst y; exact Or.inr ca.center_mem_compl
      exact Or.inl hy
    rw [show z + (-1) ^ (k+1) = z + 1 - (1 + (-1) ^ k) by ring]
    refine HasEulerOver.union isClosed_singleton.isOpen_compl hv hc
      (euler_equiv ca.puncturedHomotopyEquiv hA) hg ?_
    exact HasEulerOver.of_homeomorph ca.interHomeomorphPuncturedBall
      (euler_equiv (puncturedBallHomotopyEquivSphere k)
        (HasEulerOver.of_homeomorph (piSphereHomeomorphEuclSphere k) (euler_sphere k)))

/-- The rational Euler characteristic of a finite CW complex is the alternating
sum of the numbers of cells. -/
theorem cw_euler_cell_count {X : Type*} [TopologicalSpace X] [T2Space X]
    [cw : CWComplex (univ : Set X)] [Fintype (Σ n, cw.cell n)] :
    HasEuler X (∑ c : Σ n, cw.cell n, (-1 : ℤ) ^ c.1) := by
  classical
  let cells (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → HasEuler (cells S) (∑ c ∈ S, (-1 : ℤ) ^ c.1) := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hc
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        rw [Finset.sum_empty]
        exact euler_empty _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hc
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      have h := ih _ (Finset.erase_ssubset hcs) hclosed
      rw [← Finset.sum_erase_add _ _ hcs]
      exact euler_attach ca (HasEulerOver.of_homeomorph (subcomplexSubtypeHomeomorph hsub) h)
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, cw.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact HasEulerOver.of_homeomorph e.symm (aux _ (hall.symm ▸ isClosed_univ))

theorem HasEulerOver.euler_zero {X : Type*} [TopologicalSpace X] (h : HasEuler X 0) :
    EulerCharacteristicZeroSpace X := by
  obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp h.bounded
  obtain ⟨n, hn, he⟩ := ((Filter.eventually_ge_atTop m).and h.value).exists
  exact ⟨n + 1, fun k hk ↦ hm k (by omega), h.finite, he⟩

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWEulerProduct
section _Consolidated_002

/-!
# The Euler characteristic of a product with a compact CW complex

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes

namespace EulerProduct


variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {K : Type} [Field K] {z : ℤ}

private def Good (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (K : Type) [Field K] (z : ℤ) :=
  ∃ a : ℤ, HasEulerOver K X a ∧ HasEulerOver K (X × Y) (a * z)

private theorem equiv (f : ContinuousMap.HomotopyEquiv X Z) (h : Good Z Y K z) :
    Good X Y K z := by
  obtain ⟨a, ha, hp⟩ := h
  exact ⟨a, HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv K f) ha,
    HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv K (homotopyEquivProdRight f)) hp⟩

private theorem empty (X : Type) [TopologicalSpace X] [IsEmpty X] : Good X Y K z := by
  refine ⟨0, ?_, ?_⟩
  · simpa using HasEulerOver.of_discrete (K := K) (Z := X)
  · simpa using HasEulerOver.of_discrete (K := K) (Z := X × Y)

private theorem contractible (X : Type) [TopologicalSpace X] [ContractibleSpace X]
    (h : HasEulerOver K Y z) : Good X Y K z := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X Unit
  refine ⟨1, HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv K e) ?_, ?_⟩
  · simpa using HasEulerOver.of_discrete (K := K) (Z := Unit)
  · rw [one_mul]
    exact HasEulerOver.of_equiv
      (homotopyEquivSingularHomologyEquiv K (prodContractibleSndHomotopyEquiv X Y)) h

private theorem union {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hU : Good U Y K z) (hV : Good V Y K z) (hI : Good (U ∩ V : Set X) Y K z) :
    Good X Y K z := by
  obtain ⟨a, ha, hp⟩ := hU
  obtain ⟨b, hb, hq⟩ := hV
  obtain ⟨c, hh, hr⟩ := hI
  refine ⟨a + b - c, HasEulerOver.union hu hv hc ha hb hh, ?_⟩
  rw [sub_mul, add_mul]
  have hu' : IsOpen (U ×ˢ (univ : Set Y)) := hu.prod isOpen_univ
  have hv' : IsOpen (V ×ˢ (univ : Set Y)) := hv.prod isOpen_univ
  refine HasEulerOver.union hu' hv' ?_ (HasEulerOver.of_homeomorph (prodSetUnivHomeomorph U) hp)
    (HasEulerOver.of_homeomorph (prodSetUnivHomeomorph V) hq) ?_
  · rw [← union_prod, hc, univ_prod_univ]
  · rw [prod_inter_prod, inter_self]
    exact HasEulerOver.of_homeomorph (prodSetUnivHomeomorph _) hr

private theorem sphere (h : HasEulerOver K Y z) (k : ℕ) : Good (EuclSphere k) Y K z := by
  induction k with
  | zero =>
    apply equiv euclSphereZeroHomeomorphBool.toHomotopyEquiv
    let U := ({false} : Set Bool)
    let V := ({true} : Set Bool)
    have : IsEmpty ↥(U ∩ V) := ⟨fun x ↦ Bool.false_ne_true
      (Eq.trans (Eq.symm (show x.val = false from x.property.1)) x.property.2)⟩
    refine union (isOpen_discrete U) (isOpen_discrete V) ?_ (contractible _ h)
      (contractible _ h) (empty _)
    exact eq_univ_of_forall fun b ↦ by cases b <;> simp [U, V]
  | succ n ih =>
    have := euclSphereLower_contractible n
    have := euclSphereUpper_contractible n
    exact union (isOpen_euclSphereLower n) (isOpen_euclSphereUpper n)
      (euclSphereLower_union_upper n) (contractible _ h) (contractible _ h)
      (equiv (euclSphereInterHomotopyEquiv n) ih)

private theorem attach [T2Space X] {A : Set X} {d : ℕ} (ca : CellAttach X A d)
    (hA : Good A Y K z) (h : HasEulerOver K Y z) : Good X Y K z := by
  have hv := ca.isClosed_A.isOpen_compl
  have := ca.openCell_contractible
  have hg := contractible (Aᶜ : Set X) h
  cases d with
  | zero =>
    have hu : IsOpen A := isClosed_compl_iff.mp (by rw [ca.compl_eq_singleton_zero]; simp)
    have : IsEmpty ↥(A ∩ Aᶜ : Set X) := ⟨fun t ↦ t.property.2 t.property.1⟩
    exact union hu hv (union_compl_self A) hA hg (empty _)
  | succ k =>
    have hc : {ca.center}ᶜ ∪ Aᶜ = (univ : Set X) := by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x = ca.center
      · subst x; exact Or.inr ca.center_mem_compl
      exact Or.inl hx
    refine union isClosed_singleton.isOpen_compl hv hc (equiv ca.puncturedHomotopyEquiv hA) hg ?_
    exact equiv ca.interHomeomorphPuncturedBall.toHomotopyEquiv
      (equiv (puncturedBallHomotopyEquivSphere k)
        (equiv (piSphereHomeomorphEuclSphere k).toHomotopyEquiv (sphere h k)))

private theorem finiteCW [hX : CWComplexSpace X] [CompactSpace X] (h : HasEulerOver K Y z) :
    Good X Y K z := by
  classical
  have : T2Space X := hX.t2
  obtain ⟨hCW⟩ := hX.cw
  let cw : CWComplex (Set.univ : Set X) := hCW
  have hc := cw_compact_finiteCells (X := X)
  rw [CWComplex.finite_iff_finite_cells] at hc
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let cells (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux : ∀ S, IsClosed (cells S) → Good (cells S) Y K z := by
    intro S
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      intro hS
      rcases S.eq_empty_or_nonempty with rfl | hs
      · have : IsEmpty ↥(cells ∅) := ⟨fun z ↦ by simpa [cells] using z.property⟩
        exact empty _
      obtain ⟨c, hcs, _, hclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hs hS
      have hsub : cells (S.erase c) ⊆ cells S :=
        iUnion₂_subset fun _ ht _ hx ↦ mem_biUnion (Finset.mem_of_mem_erase ht) hx
      have hi := ih _ (Finset.erase_ssubset hcs) hclosed
      exact attach ca (equiv (subcomplexSubtypeHomeomorph hsub).toHomotopyEquiv hi) h
  have hall : cells Finset.univ = univ := by
    have he : (⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ (n : ℕ) (i : cw.cell n), cwOpenCell n i := by rw [he]; trivial
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hx
    exact mem_biUnion (Finset.mem_univ (⟨n, i⟩ : Σ n, cw.cell n)) hi
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact equiv e.symm.toHomotopyEquiv (aux _ (hall.symm ▸ isClosed_univ))

end EulerProduct

/-- Multiplicativity of Euler characteristic when one factor is a compact CW complex. -/
theorem HasEulerOver.prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [CompactSpace X] {K : Type} [Field K] {a b : ℤ}
    (hx : HasEulerOver K X a) (hy : HasEulerOver K Y b) :
    HasEulerOver K (X × Y) (a * b) := by
  obtain ⟨c, hc, h⟩ := EulerProduct.finiteCW (X := X) hy
  rwa [hx.unique hc]


/-- Rational Euler zero agrees with vanishing of the stable alternating sum. -/
theorem HasEulerOver.zero_iff {X : Type*} [TopologicalSpace X] {z : ℤ} (h : HasEuler X z) :
    EulerCharacteristicZeroSpace X ↔ z = 0 := by
  constructor
  · intro he
    obtain ⟨N, hN, _, hs⟩ := he.out
    obtain ⟨n, hn, hval⟩ := ((Filter.eventually_ge_atTop N).and h.value).exists
    rw [← hval, ← hs]
    symm
    apply Finset.sum_subset (Finset.range_mono (show N ≤ n + 1 by omega))
    intro k _ hk
    have : Subsingleton (SingularHomology ℚ X k) := hN k (not_lt.mp (mt Finset.mem_range.mpr hk))
    simp [Module.finrank_zero_of_subsingleton]
  · rintro rfl
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp h.bounded
    obtain ⟨n, hn, he⟩ := ((Filter.eventually_ge_atTop m).and h.value).exists
    exact ⟨n + 1, fun k hk ↦ hm k (by omega), h.finite, he⟩

/-- A product of compact CW complexes has Euler characteristic zero if and only
if one of its factors does. -/
theorem prod_euler_iff (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [CWComplexSpace X] [CWComplexSpace Y] [CompactSpace X] [CompactSpace Y] :
    EulerCharacteristicZeroSpace (X × Y) ↔
      EulerCharacteristicZeroSpace X ∨ EulerCharacteristicZeroSpace Y := by
  obtain ⟨a, hx⟩ := cw_compact_hasEuler_all X
  obtain ⟨b, hy⟩ := cw_compact_hasEuler_all Y
  rw [((hx ℚ).prod (hy ℚ)).zero_iff, (hx ℚ).zero_iff, (hy ℚ).zero_iff, mul_eq_zero]

end TopologyByExample.CWComplexes

end
end _Consolidated_002
