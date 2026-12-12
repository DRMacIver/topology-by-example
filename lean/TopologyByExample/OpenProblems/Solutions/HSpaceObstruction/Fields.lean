/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Euler characteristic of a compact CW-complex over any field

The Mayer–Vietoris sequence gives additivity of the Euler characteristic over an open cover.
For a cell attachment, the pieces are homotopy equivalent to the preceding subcomplex, a point,
and (for their intersection) either the empty space or a sphere. This gives the same increment
over every field.

The cell-peeling induction adapts the proof of finite generation of integral homology written by
Gemini (Google's AI model) under the direction of David R. MacIver, who reviews it and is
responsible for it.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology TopologyByExample.CWComplexes
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

private def eulerSum (K X : Type) [Field K] [TopologicalSpace X] (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank K (SingularHomology K X n) : ℤ)

private theorem eulerSum_succ (K X : Type) [Field K] [TopologicalSpace X] (n : ℕ) :
    eulerSum K X (n + 1) = eulerSum K X n +
      (-1 : ℤ) ^ n * (Module.finrank K (SingularHomology K X n) : ℤ) :=
  Finset.sum_range_succ _ _

private structure EulerData (K X : Type) [Field K] [TopologicalSpace X] (N : ℕ) (χ : ℤ) :
    Prop where
  vanish : ∀ n, N ≤ n → Subsingleton (SingularHomology K X n)
  finite : ∀ n, Module.Finite K (SingularHomology K X n)
  euler : eulerSum K X N = χ

private theorem EulerData.euler_eq_of_le {K X : Type} [Field K] [TopologicalSpace X]
    {N M : ℕ} {χ : ℤ} (h : EulerData K X N χ) (hNM : N ≤ M) : eulerSum K X M = χ := by
  induction M, hNM using Nat.le_induction with
  | base => exact h.euler
  | succ m hm ih =>
    have : Subsingleton (SingularHomology K X m) := h.vanish m hm
    rw [eulerSum_succ, Module.finrank_eq_zero_of_subsingleton, Nat.cast_zero, mul_zero, add_zero,
      ih]

private theorem EulerData.of_equiv {K X Y : Type} [Field K] [TopologicalSpace X]
    [TopologicalSpace Y] {N : ℕ} {χ : ℤ} (h : EulerData K X N χ)
    (e : ∀ n, SingularHomology K X n ≃ₗ[K] SingularHomology K Y n) :
    EulerData K Y N χ where
  vanish n hn := by
    have := h.vanish n hn
    exact (e n).symm.toEquiv.subsingleton
  finite n := by
    have := h.finite n
    exact Module.Finite.equiv (e n)
  euler := (Finset.sum_congr rfl fun n _ ↦ by rw [← (e n).finrank_eq]).trans h.euler

private theorem eulerData_empty (K X : Type) [Field K] [TopologicalSpace X] [IsEmpty X] :
    EulerData K X 0 0 where
  vanish n _ := isEmpty_singularHomology_subsingleton K n
  finite n := by
    have := isEmpty_singularHomology_subsingleton K (X := X) n
    exact module_finite_of_subsingleton
  euler := by simp [eulerSum]

private theorem eulerData_contractible (K X : Type) [Field K] [TopologicalSpace X]
    [ContractibleSpace X] : EulerData K X 1 1 := by
  let e : SingularHomology K X 0 ≃ₗ[K] K := pathConnectedSingularHomologyZeroEquiv K
  refine ⟨fun _ hn ↦ contractible_singularHomology_subsingleton K hn, ?_, ?_⟩
  · intro n
    cases n with
    | zero => exact Module.Finite.equiv e.symm
    | succ n =>
      have := contractible_singularHomology_subsingleton K (X := X) (Nat.succ_pos n)
      exact module_finite_of_subsingleton
  · simp [eulerSum, e.finrank_eq]

private theorem eulerData_euclSphere (K : Type) [Field K] (k : ℕ) :
    EulerData K (EuclSphere k) (k + 1) (1 + (-1 : ℤ) ^ k) := by
  classical
  cases k with
  | zero =>
    suffices EulerData K Bool 1 (1 + (-1 : ℤ) ^ 0) from
      this.of_equiv (fun n ↦ Homeomorph.singularHomologyEquiv K euclSphereZeroHomeomorphBool.symm n)
    let e := singularHomologyBoolZeroEquiv K
    refine ⟨fun _ hn ↦ totallyDisconnected_singularHomology_subsingleton K hn, ?_, ?_⟩
    · intro n
      cases n with
      | zero => exact Module.Finite.equiv e
      | succ n =>
        have := totallyDisconnected_singularHomology_subsingleton K (X := Bool) (Nat.succ_pos n)
        exact module_finite_of_subsingleton
    · simp [eulerSum, ← e.finrank_eq, Module.finrank_prod]
  | succ k =>
    let e₀ := singularHomologyEuclSphereZeroEquiv K (k + 1) (Nat.succ_pos k)
    let eₖ := singularHomologyEuclSphereTopEquiv K (k + 1) (Nat.succ_pos k)
    have hzero := singularHomology_euclSphere_subsingleton K (k + 1) (Nat.succ_pos k)
    refine ⟨fun n hn ↦ hzero n (by omega) (by omega), ?_, ?_⟩
    · intro n
      by_cases h₀ : n = 0
      · subst n
        exact Module.Finite.equiv e₀.symm
      by_cases hₖ : n = k + 1
      · subst n
        exact Module.Finite.equiv eₖ.symm
      have := hzero n h₀ hₖ
      exact module_finite_of_subsingleton
    · have hrank (n : ℕ) :
          Module.finrank K (SingularHomology K (EuclSphere (k + 1)) n) =
            (if n = 0 then 1 else 0) + (if n = k + 1 then 1 else 0) := by
        by_cases h₀ : n = 0
        · subst n
          simp [e₀.finrank_eq]
        by_cases hₖ : n = k + 1
        · subst n
          simp [eₖ.finrank_eq]
        have := hzero n h₀ hₖ
        simp [h₀, hₖ, Module.finrank_eq_zero_of_subsingleton]
      simp only [eulerSum, hrank, Nat.cast_add, mul_add, Finset.sum_add_distrib]
      push_cast
      simp [mul_ite]

private theorem eulerData_openCover (K : Type) [Field K] {X : Type} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    {NU NV NI M : ℕ} {χU χV χI : ℤ}
    (hUData : EulerData K U NU χU) (hVData : EulerData K V NV χV)
    (hIData : EulerData K (U ∩ V : Set X) NI χI)
    (hMU : NU ≤ M) (hMV : NV ≤ M) (hMI : NI < M) :
    EulerData K X M (χU + χV - χI) := by
  have hvanish (n : ℕ) (hn : M ≤ n) : Subsingleton (SingularHomology K X n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have := hUData.vanish (m + 1) (by omega)
    have := hVData.vanish (m + 1) (by omega)
    have := hIData.vanish m (by omega)
    refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
    have hδ : mayerVietorisBoundary K hU hV hUV m (x - y) = 0 := Subsingleton.elim _ _
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right K hU hV hUV m (x - y)).mp hδ
    rw [Subsingleton.elim p 0, map_zero] at hp
    exact hp.symm
  have hfinite (n : ℕ) : Module.Finite K (SingularHomology K X n) := by
    have := hUData.finite n
    have := hVData.finite n
    cases n with
    | zero =>
      exact module_finite_prod_surjective (mayerVietorisOut K U V 0)
        (mayerVietoris_surjective_zero K hU hV hUV)
    | succ m =>
      have := hIData.finite m
      exact module_finite_prod_exact (mayerVietorisOut K U V (m + 1))
        (mayerVietorisBoundary K hU hV hUV m) (mayerVietoris_exact_right K hU hV hUV m)
  refine ⟨hvanish, hfinite, ?_⟩
  let incoming (n : ℕ) : ℤ := Module.finrank K (LinearMap.range (mayerVietorisIn K U V n))
  let outgoing (n : ℕ) : ℤ := Module.finrank K (LinearMap.range (mayerVietorisOut K U V n))
  let boundary (n : ℕ) : ℤ :=
    Module.finrank K (LinearMap.range (mayerVietorisBoundary K hU hV hUV n))
  have hleft (n : ℕ) :
      incoming n + boundary n = Module.finrank K (SingularHomology K (U ∩ V : Set X) n) := by
    have := hIData.finite n
    have hrank := LinearMap.finrank_range_add_finrank_ker (mayerVietorisIn K U V n)
    rw [(mayerVietoris_exact_left K hU hV hUV n).linearMap_ker_eq] at hrank
    dsimp only [incoming, outgoing, boundary]
    exact_mod_cast hrank
  have hmid (n : ℕ) : outgoing n + incoming n =
      (Module.finrank K (SingularHomology K U n) : ℤ) +
        Module.finrank K (SingularHomology K V n) := by
    have := hUData.finite n
    have := hVData.finite n
    have hrank := LinearMap.finrank_range_add_finrank_ker (mayerVietorisOut K U V n)
    rw [(mayerVietoris_exact_mid K hU hV hUV n).linearMap_ker_eq, Module.finrank_prod] at hrank
    dsimp only [incoming, outgoing, boundary]
    exact_mod_cast hrank
  have hright (n : ℕ) :
      boundary n + outgoing (n + 1) = Module.finrank K (SingularHomology K X (n + 1)) := by
    have := hfinite (n + 1)
    have hrank := LinearMap.finrank_range_add_finrank_ker (mayerVietorisBoundary K hU hV hUV n)
    rw [(mayerVietoris_exact_right K hU hV hUV n).linearMap_ker_eq] at hrank
    dsimp only [incoming, outgoing, boundary]
    exact_mod_cast hrank
  have hright₀ : outgoing 0 = Module.finrank K (SingularHomology K X 0) := by
    dsimp only [outgoing]
    rw [LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero K hU hV hUV), finrank_top]
  have hsum (n : ℕ) : eulerSum K (U ∩ V : Set X) (n + 1) + eulerSum K X (n + 1) -
      eulerSum K U (n + 1) - eulerSum K V (n + 1) = (-1 : ℤ) ^ n * boundary n := by
    induction n with
    | zero =>
      simp only [eulerSum, Nat.zero_add, Finset.sum_range_one, pow_zero, one_mul]
      linear_combination hmid 0 - hleft 0 - hright₀
    | succ n ih =>
      simp only [eulerSum_succ, pow_succ] at ih ⊢
      linear_combination ih +
        (-1 : ℤ) ^ n * (hleft (n + 1) + hright n - hmid (n + 1))
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : M ≠ 0)
  have : Subsingleton (SingularHomology K (U ∩ V : Set X) m) := hIData.vanish m (by omega)
  have hb : boundary m = 0 := by
    unfold boundary
    rw [Module.finrank_eq_zero_of_subsingleton, Nat.cast_zero]
  have he := hsum m
  rw [hb, mul_zero, hIData.euler_eq_of_le (by omega : NI ≤ m + 1),
    hUData.euler_eq_of_le hMU, hVData.euler_eq_of_le hMV] at he
  change eulerSum K X (m + 1) = _
  omega

/-- Attaching a cell changes the Euler characteristic by a number independent of the field. -/
private theorem eulerData_cellAttach {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {A : Set Y} {d N : ℕ} {χ : ℤ} (ca : CellAttach Y A d)
    (hA : ∀ (K : Type) [Field K], EulerData K A N χ) :
    ∃ (M : ℕ) (χ' : ℤ), ∀ (K : Type) [Field K], EulerData K Y M χ' := by
  have : ContractibleSpace (Aᶜ : Set Y) := ca.openCell_contractible
  cases d with
  | zero =>
    have hVclosed : IsClosed (Aᶜ : Set Y) :=
      ca.compl_eq_singleton_zero.symm ▸ isClosed_singleton
    have hU : IsOpen A := by simpa using hVclosed.isOpen_compl
    have : IsEmpty (A ∩ Aᶜ : Set Y) := ⟨fun ⟨_, ha, hc⟩ ↦ hc ha⟩
    refine ⟨max N 1, χ + 1, fun K _ ↦ ?_⟩
    simpa only [sub_zero] using eulerData_openCover K hU ca.isClosed_A.isOpen_compl
      (Set.union_compl_self A) (hA K) (eulerData_contractible K _) (eulerData_empty K _)
      (Nat.le_max_left _ _) (Nat.le_max_right _ _) (by omega)
  | succ k =>
    let U : Set Y := {ca.center}ᶜ
    let V : Set Y := Aᶜ
    have hU : IsOpen U := isClosed_singleton.isOpen_compl
    have hV : IsOpen V := ca.isClosed_A.isOpen_compl
    have hUV : U ∪ V = univ := by
      rw [eq_univ_iff_forall]
      intro y
      by_cases hy : y = ca.center
      · exact Or.inr (hy ▸ ca.center_mem_compl)
      · exact Or.inl hy
    refine ⟨max N (k + 2), χ + 1 - (1 + (-1 : ℤ) ^ k), fun K _ ↦ ?_⟩
    have hUData := (hA K).of_equiv fun n ↦
      homotopyEquivSingularHomologyEquiv K ca.puncturedHomotopyEquiv.symm n
    have hIData := (eulerData_euclSphere K k).of_equiv fun n ↦
      (Homeomorph.singularHomologyEquiv K (piSphereHomeomorphEuclSphere k).symm n).trans <|
        (homotopyEquivSingularHomologyEquiv K (puncturedBallHomotopyEquivSphere k).symm n).trans <|
          Homeomorph.singularHomologyEquiv K ca.interHomeomorphPuncturedBall.symm n
    exact eulerData_openCover K hU hV hUV hUData (eulerData_contractible K V) hIData
      (Nat.le_max_left _ _) (by omega) (by omega)

private theorem eulerData_compactCW {X : Type} [TopologicalSpace X]
    [h : CWComplexSpace X] [CompactSpace X] :
    ∃ (N : ℕ) (χ : ℤ), ∀ (K : Type) [Field K], EulerData K X N χ := by
  have : T2Space X := h.t2
  obtain ⟨hCW⟩ := h.cw
  let : CWComplex (univ : Set X) := hCW
  classical
  have hfin : Finite (Σ n, hCW.cell n) :=
    (CWComplex.finite_iff_finite_cells).mp cw_compact_finiteCells
  have : Fintype (Σ n, hCW.cell n) := Fintype.ofFinite _
  let carrier (S : Finset (Σ n, hCW.cell n)) : Set X := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have haux (S : Finset (Σ n, hCW.cell n)) : IsClosed (carrier S) →
      ∃ (N : ℕ) (χ : ℤ), ∀ (K : Type) [Field K], EulerData K (carrier S) N χ := by
    refine S.strongInductionOn ?_
    intro S ih hS
    by_cases hSne : S.Nonempty
    · obtain ⟨c, hcS, _, hSclosed, ⟨ca⟩⟩ := cw_peel_max_cell S hSne hS
      have hsub : carrier (S.erase c) ⊆ carrier S :=
        Set.iUnion₂_subset fun _ hc _ hx ↦ Set.mem_biUnion (Finset.mem_of_mem_erase hc) hx
      obtain ⟨N, χ, hprev⟩ := ih (S.erase c) (Finset.erase_ssubset hcS) hSclosed
      exact eulerData_cellAttach ca fun K _ ↦ (hprev K).of_equiv
        (Homeomorph.singularHomologyEquiv K (subcomplexSubtypeHomeomorph hsub).symm)
    · rw [Finset.not_nonempty_iff_eq_empty.mp hSne]
      have : IsEmpty (carrier ∅) := ⟨fun ⟨_, hx⟩ ↦ by simp [carrier] at hx⟩
      exact ⟨0, 0, fun K _ ↦ eulerData_empty K _⟩
  have hall : carrier Finset.univ = univ := by
    rw [show carrier Finset.univ = ⋃ (n : ℕ) (i : hCW.cell n), cwOpenCell n i by
      simp [carrier, Set.iUnion_sigma]]
    exact CWComplex.iUnion_openCell_eq_complex
  obtain ⟨N, χ, hdata⟩ := haux Finset.univ (hall.symm ▸ isClosed_univ)
  let e := (Homeomorph.setCongr hall).trans (Homeomorph.Set.univ X)
  exact ⟨N, χ, fun K _ ↦ (hdata K).of_equiv (Homeomorph.singularHomologyEquiv K e)⟩

/-- Singular homology of a compact CW-complex is bounded and finite-dimensional over any field,
and its integer Euler characteristic is independent of the coefficient field. -/
theorem field_euler (K : Type) [Field K] (X : Type) [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] :
    ∃ N : ℕ, (∀ n ≥ N, Subsingleton (SingularHomology K X n)) ∧
      (∀ n, Module.Finite K (SingularHomology K X n)) ∧
      (∀ n ≥ N, Subsingleton (SingularHomology ℚ X n)) ∧
      (∀ n, Module.Finite ℚ (SingularHomology ℚ X n)) ∧
      (∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank K (SingularHomology K X n) : ℤ)) =
        ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ) := by
  obtain ⟨N, _, h⟩ := eulerData_compactCW (X := X)
  exact ⟨N, (h K).vanish, (h K).finite, (h ℚ).vanish, (h ℚ).finite,
    (h K).euler.trans (h ℚ).euler.symm⟩

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
