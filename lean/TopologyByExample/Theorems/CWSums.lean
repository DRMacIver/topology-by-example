/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Theorems.BinaryCW
import all TopologyByExample.Theorems.BinaryCW

/-!
# CW structures on topological sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds

/-- A sum of nonempty CW-complexes has the cell structure supplied by the summands. -/
theorem sigma_cwComplexSpace {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]
    [∀ i, Nonempty (X i)] (h : ∀ i, CWComplexSpace (X i)) : CWComplexSpace (Σ i, X i) := by
  classical
  have : ∀ i, T2Space (X i) := fun i ↦ (h i).t2
  let A (i) := range (@Sigma.mk ι X i)
  have hh (i) : Nonempty (CWComplex (A i)) := by
    let r (p : Σ i, X i) : X i := if e : p.1 = i then e ▸ p.2 else Classical.arbitrary _
    have hr : Continuous r := by
      apply continuous_sigma_iff.mpr
      intro j
      by_cases e : j = i
      · subst j
        simp only [r,dite_eq_left rfl]; exact continuous_id
      · simpa [r,Function.comp_def,e] using
          (continuous_const : Continuous (fun _ : X j ↦ Classical.arbitrary (X i)))
    exact (summand_iff ⟨Sigma.mk i,continuous_sigmaMk⟩ ⟨r,hr⟩ isClopen_range_sigmaMk
      (fun x ↦ by change r ⟨i,x⟩ = x; simp [r])).mp (h i)
  let cw : ∀ i, CWComplex (A i) := fun i ↦ Classical.choice (hh i)
  refine ⟨inferInstance,⟨⟨fun n ↦ Σ i, (cw i).cell n,fun n t ↦ (cw t.1).map n t.2,
    fun n t ↦ (cw t.1).source_eq n t.2,fun n t ↦ (cw t.1).continuousOn n t.2,
    fun n t ↦ (cw t.1).continuousOn_symm n t.2,?_,?_,?_,?_⟩⟩⟩
  · rintro ⟨n,i,a⟩ _ ⟨m,j,b⟩ _ hne
    by_cases e : i = j
    · subst j
      exact (cw i).pairwiseDisjoint' (mem_univ ⟨n,a⟩) (mem_univ ⟨m,b⟩)
        (fun h ↦ hne (congrArg (fun p : Σ k, (cw i).cell k ↦
          (⟨p.1,i,p.2⟩ : Σ k, Σ t, (cw t).cell k)) h))
    have hd : Disjoint (A i) (A j) := by
      rw [disjoint_left]
      rintro _ ⟨x,rfl⟩ ⟨y,hey⟩
      exact e (congrArg Sigma.fst hey.symm)
    exact hd.mono (CWComplex.openCell_subset_complex (C := A i) n a)
        (CWComplex.openCell_subset_complex (C := A j) m b)
  · rintro n ⟨i,a⟩
    obtain ⟨J,hJ⟩ := (cw i).mapsTo' n a
    refine ⟨fun m ↦ (J m).image (Sigma.mk i), fun x hx ↦ ?_⟩
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he ⊢
    obtain ⟨m,hm,j,hj,hx'⟩ := he
    exact ⟨m,hm,⟨i,j⟩,Finset.mem_image.mpr ⟨j,hj,rfl⟩,hx'⟩
  · intro S _ hs
    refine isClosed_sigma_iff.mpr fun i ↦ ?_
    have hA : IsClosed (S ∩ A i) := by
      refine (cw i).closed' _ inter_subset_right fun n a ↦ ?_
      erw [inter_assoc, inter_eq_self_of_subset_right
        (CWComplex.closedCell_subset_complex (C := A i) n a)]
      exact hs n ⟨i,a⟩
    have ha : Sigma.mk i ⁻¹' A i = univ := eq_univ_of_forall fun x ↦ ⟨x,rfl⟩
    simpa only [preimage_inter,ha,inter_univ] using hA.preimage (continuous_sigmaMk (i := i))
  · apply eq_univ_of_forall
    rintro ⟨i,x⟩
    obtain ⟨n,a,ha⟩ := mem_iUnion₂.mp
      ((cw i).union'.symm.subset (show ⟨i,x⟩ ∈ A i from ⟨x,rfl⟩))
    exact mem_iUnion₂.mpr ⟨n,⟨i,a⟩,ha⟩

private theorem cube (n : ℕ) : CWComplexSpace (Fin n → unitInterval) := by
  induction n with
  | zero => exact discrete_cwComplexSpace
  | succ k ih =>
    let e : (Fin (k + 1) → unitInterval) ≃ₜ (unitInterval × (Fin k → unitInterval)) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cases p.1 p.2
        left_inv := fun f ↦ funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun :=
          (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
        continuous_invFun := continuous_pi fun i ↦
          Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i }
    have := unitInterval_cwComplexSpace
    exact (Homeomorph.cwComplexSpace_iff e).mpr prod_cwComplex_of_locallyCompact_left

/-- The sum of all positive-dimensional cubes is a CW-complex. -/
theorem disjointCubes_cw : CWComplexSpace DisjointCubes :=
  sigma_cwComplexSpace (fun n ↦ cube (n + 1))

end TopologyByExample.CWComplexes
