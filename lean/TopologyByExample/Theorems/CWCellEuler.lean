/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCoverEuler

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
