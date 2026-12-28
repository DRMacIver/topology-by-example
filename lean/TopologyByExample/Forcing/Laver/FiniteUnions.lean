/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Data.Set.Finite.Basic

/-!
# Finite families in a transitive model and finite unions of Laver trees

Every finite list of members of a transitive model has a range of the expected
size in that model. A Laver tree covered by finitely many Laver trees must
be compatible with one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An externally given finite list of members of M has range in M. -/
theorem TransitiveModel.finite_range_mem {ι : Type} [Finite ι] {f : ι → ZFSet.{u}}
    (h : ∀ i, f i ∈ M) : ZFSet.range f ∈ M := by
  have hA (A : Set ι) (ha : A.Finite) :
      ∃ a ∈ M, ∀ x, x ∈ a ↔ ∃ i ∈ A, f i = x := by
    induction A, ha using Set.Finite.induction_on with
    | empty =>
      refine ⟨∅, TransitiveModel.empty_mem M, fun x ↦ ⟨?_, ?_⟩⟩
      · exact fun hx ↦ (ZFSet.notMem_empty x hx).elim
      exact fun ⟨i, hi, _⟩ ↦ (Set.notMem_empty i hi).elim
    | @insert i A _ _ ih =>
      obtain ⟨a, ha', hs⟩ := ih
      refine ⟨insert (f i) a, TransitiveModel.insert_mem (h i) ha', fun x ↦ ?_⟩
      rw [ZFSet.mem_insert_iff, hs]
      exact ⟨fun h' ↦ h'.elim (fun he ↦ ⟨i, .inl rfl, he.symm⟩)
        (fun ⟨j, hj, he⟩ ↦ ⟨j, .inr hj, he⟩), fun ⟨j, hj, he⟩ ↦
          hj.elim (fun hji ↦ .inl (hji ▸ he.symm)) fun hj' ↦ .inr ⟨j, hj', he⟩⟩
  obtain ⟨a, ha, hs⟩ := hA Set.univ Set.finite_univ
  have he : a = ZFSet.range f := by
    ext x
    simp only [hs, Set.mem_univ, true_and, ZFSet.mem_range]
  exact he ▸ ha

/-- The range of a list of length n injects internally into n. -/
theorem hasInjectionIn_fin_range {n : ℕ} {f : Fin n → ZFSet.{u}} (h : ∀ i, f i ∈ M) :
    HasInjectionIn M (ZFSet.range f) (zfNat n) := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  apply hasInjectionIn_of_hasSurjectionIn (TransitiveModel.finite_range_mem h)
    (TransitiveModel.trans hw (zfNat_mem_omega _))
  let g (i : Fin n) := ZFSet.pair (zfNat i.val) (f i)
  have hg (i) : g i ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.trans hw (zfNat_mem_omega _)) (h i)
  refine ⟨ZFSet.range g, TransitiveModel.finite_range_mem hg, ⟨?_, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ZFSet.mem_range_self (f := f) i⟩
  · intro x hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    let i : Fin n := ⟨m, zfNat_mem_iff.mp hx⟩
    refine ⟨f i, ZFSet.mem_range_self (f := g) i, fun y hy ↦ ?_⟩
    obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
    obtain ⟨hj', hfy⟩ := ZFSet.pair_inj.mp hj
    have he : j = i := Fin.ext (zfNat_injective hj')
    exact hfy.symm.trans (congrArg f he)
  intro y hy
  obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
  exact ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt, ZFSet.mem_range_self (f := g) i⟩

/-- If a Laver condition is covered by finitely many Laver conditions, one
of them is compatible with it. -/
theorem laver_compat_of_finite_cover {ι : Type*} [Finite ι] {R : ZFSet.{u}}
    (hR : IsLaverTree M R) (A : ι → ZFSet.{u}) (hA : ∀ i, IsLaverTree M (A i))
    (hc : ∀ x ∈ R, ∃ i, x ∈ A i) : ∃ i, (laverPoset M).Compat R (A i) := by
  by_contra! hn
  obtain ⟨r, hr⟩ := hR.2.2.2
  have h (J : Set ι) (hj : J.Finite) : ∃ x ∈ R, r ⊆ x ∧ ∀ j ∈ J, x ∉ A j := by
    induction J, hj using Set.Finite.induction_on with
    | empty =>
      exact ⟨r, hr.1, fun _ h' ↦ h', fun j hj ↦ (Set.notMem_empty j hj).elim⟩
    | @insert i J _ _ ih =>
      obtain ⟨x, hx, hrx, h'⟩ := ih
      have hS := (isLaverTree_laverSubtree hR hr hx hrx).1
      have hsub : ¬ subtreeAt R x ⊆ A i := fun he ↦ hn i
        ⟨_, mem_laverP.mpr hS, laverPoset_le_iff.mpr ⟨hS, hR, subtreeAt_subset⟩,
          laverPoset_le_iff.mpr ⟨hS, hA i, he⟩⟩
      rw [ZFSet.subset_def] at hsub
      push Not at hsub
      obtain ⟨y, hy, hyi⟩ := hsub
      obtain ⟨hyR, hyx | hxy⟩ := ZFSet.mem_sep.mp hy
      · refine ⟨x, hx, hrx, fun j hj ↦ ?_⟩
        rcases hj with rfl | hj
        · exact fun hxi ↦ hyi ((hA _).prefix_mem hxi (hR.2.1 hyR) hyx)
        exact h' j hj
      refine ⟨y, hyR, fun _ h' ↦ hxy (hrx h'), fun j hj ↦ ?_⟩
      rcases hj with rfl | hj
      · exact hyi
      exact fun hyj ↦ h' j hj ((hA j).prefix_mem hyj (hR.2.1 hx) hxy)
  obtain ⟨x, hx, -, h'⟩ := h Set.univ Set.finite_univ
  obtain ⟨i, hi⟩ := hc x hx
  exact h' i trivial hi

end TopologyByExample.Forcing
