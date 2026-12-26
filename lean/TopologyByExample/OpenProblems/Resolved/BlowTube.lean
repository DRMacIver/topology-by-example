/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowSimplex
public import TopologyByExample.Spaces.CWTubeManifold
public import TopologyByExample.Spaces.CWTubeMV
public import TopologyByExample.Spaces.CWTubeDualFaces
public import TopologyByExample.Theorems.HomologyLocalization
import all TopologyByExample.Spaces.CWTubeSphere

/-!
# A ball in the space of pairs of disjoint faces

For a complex with an unused vertex, we give a chain of the greatest possible length in the
order of disjoint face pairs, and record the homology of the space of pairs when the complex
is acyclic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologyByExample.McCord TopologyByExample.McCord.Realization
open TopologyByExample.CWTube TopologyByExample.CWManifolds

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

variable {V : Type} [Fintype V] (K : Complex V) {m : ℕ}

/-- The chains of face pairs are bounded by the number of vertices. -/
theorem chain_bound (hV : Fintype.card V = 2 * m + 5) (t : Finset (Pairs K))
    (ht : IsChain (· ≤ ·) (t : Set (Pairs K))) : t.card ≤ 2 * (m + 1) + 1 := by
  let w (p : Pairs K) : ℕ := p.val.1.ncard + p.val.2.ncard
  have hw : InjOn w t := by
    intro p hp q hq h
    have key (p q : Pairs K) (hpq : p ≤ q) (h : w p = w q) : p = q := by
      have a1 := ncard_le_ncard hpq.1
      have a2 := ncard_le_ncard hpq.2
      change p.val.1.ncard + p.val.2.ncard = q.val.1.ncard + q.val.2.ncard at h
      refine Subtype.ext (Prod.ext ?_ ?_)
      · exact eq_of_subset_of_ncard_le hpq.1 (by omega)
      · exact eq_of_subset_of_ncard_le hpq.2 (by omega)
    rcases ht.total hp hq with h' | h'
    · exact key p q h' h
    · exact (key q p h' h.symm).symm
  have hm : ∀ p ∈ t, w p ∈ Finset.Icc 2 (2 * m + 4) := by
    intro p _
    obtain ⟨h1, h2, h3, h4, h5⟩ := p.property
    have a1 := h1.ncard_pos
    have a2 := h2.ncard_pos
    have a3 : w p = (p.val.1 ∪ p.val.2).ncard := (ncard_union_eq h3).symm
    have a4 : (p.val.1 ∪ p.val.2).ncard < Fintype.card V := by
      rw [← Nat.card_eq_fintype_card, ← ncard_univ]
      refine ncard_lt_ncard (ssubset_univ_iff.mpr fun h ↦ h5 (K.lower ?_ h4))
      intro x hx
      exact (h.symm ▸ mem_univ x : x ∈ p.val.1 ∪ p.val.2).resolve_right hx
    rw [Finset.mem_Icc]
    have : w p = p.val.1.ncard + p.val.2.ncard := rfl
    omega
  have := Finset.card_le_card_of_injOn w hm hw
  rw [Nat.card_Icc] at this
  omega

/-- A chain with the greatest number of pairs. -/
theorem exists_chain (hV : Fintype.card V = 2 * m + 5) {v x : V} (hv : K.face {v})
    (hx : ¬K.face {x}) : Nonempty (Cell (Pairs K) (2 * (m + 1))) := by
  classical
  have hvx : v ≠ x := by
    rintro rfl
    exact hx hv
  have hT : Fintype.card {y : V // y ≠ v ∧ y ≠ x} = 2 * m + 3 := by
    rw [Fintype.card_subtype]
    have : (Finset.univ.filter fun y : V ↦ y ≠ v ∧ y ≠ x) = (Finset.univ.erase v).erase x := by
      ext y
      simp [and_comm]
    rw [this, Finset.card_erase_of_mem (by simp [hvx.symm]), Finset.card_erase_of_mem (by simp),
      Finset.card_univ, hV]
    omega
  let e : Fin (2 * m + 3) ≃ {y : V // y ≠ v ∧ y ≠ x} := (Fintype.equivFinOfCardEq hT).symm
  let T (i : Fin (2 * m + 3)) : Set V := (fun j ↦ (e j).val) '' Iic i
  have hTv (i) (y : V) (hy : y ∈ T i) : y ≠ v ∧ y ≠ x := by
    obtain ⟨j, -, rfl⟩ := hy
    exact (e j).property
  let p (i : Fin (2 * m + 3)) : Pairs K := ⟨({v}, T i), singleton_nonempty v,
    ⟨_, mem_image_of_mem _ (mem_Iic.mpr le_rfl)⟩,
    disjoint_singleton_left.mpr fun h ↦ (hTv i v h).1 rfl, hv, fun h ↦ hx (K.lower
      (singleton_subset_iff.mpr fun h' ↦ (hTv i x h').2 rfl) h)⟩
  have mono (i j) (h : i ≤ j) : p i ≤ p j :=
    ⟨subset_rfl, image_mono (Iic_subset_Iic.mpr h)⟩
  have inj : Function.Injective p := by
    intro i j h
    have hT : T i = T j := congrArg (fun q : Pairs K ↦ q.val.2) h
    have hI : Function.Injective fun j ↦ (e j).val := Subtype.val_injective.comp e.injective
    exact Iic_injective (hI.image_injective hT)
  refine ⟨⟨Finset.univ.image p, ?_, ?_⟩⟩
  · intro a ha c hc _
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hc
    exact (le_total i j).imp (mono i j) (mono j i)
  · rw [Finset.card_image_of_injective _ inj, Finset.card_univ, Fintype.card_fin]
    ring

/-- The ambient order gives a sphere. -/
theorem exists_ambientHomeo (hV : Fintype.card V = 2 * m + 5) :
    Nonempty (Realization (Ambient V) ≃ₜ EuclSphere (2 * m + 3)) := by
  let e : Option (Fin (2 * m + 3 + 1)) ≃ V := Fintype.equivOfCardEq (by
    rw [Fintype.card_option, Fintype.card_fin, hV])
  have : CompactSpace (Realization (Ambient V)) := compactSpace_realization
  have : CompactSpace (FullLevel V) := (fullHomeo V).compactSpace
  exact ⟨(fullHomeo V).trans (fullSphere e)⟩

variable (hV : Fintype.card V = 2 * m + 5) (hK : AcyclicSpace (Realization (Faces K)))

include hV hK

/-- The space of pairs has the integral homology of the ambient sphere in one degree less. -/
theorem exists_shift (n : ℕ) (hn : 1 ≤ n) : Nonempty (SingularHomology ℤ (CWTube.Space K) n ≃ₗ[ℤ]
    SingularHomology ℤ (EuclSphere (2 * m + 3)) (n + 1)) := by
  have : Nonempty V := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨h⟩ := exists_ambientHomeo (V := V) hV
  exact ⟨(MV.shift K hK (acyclic_dual K hK) n hn).symm.trans
    (homotopyEquivSingularHomologyEquiv ℤ h.toHomotopyEquiv (n + 1))⟩

theorem pairs_vanish (n : ℕ) (hn : 1 ≤ n) (h : n ≠ 2 * m + 1 + 1) :
    Subsingleton (SingularHomology ℤ (CWTube.Space K) n) := by
  obtain ⟨e⟩ := exists_shift K hV hK n hn
  have := singularHomology_euclSphere_subsingleton ℤ (2 * m + 3) (by omega) (n + 1) (by omega)
    (by omega)
  exact e.toEquiv.subsingleton

theorem pairs_vanish_rational (n : ℕ) (hn : 1 ≤ n) (h : n ≠ 2 * m + 1 + 1) :
    Subsingleton (SingularHomology ℚ (CWTube.Space K) n) := by
  have h1 := pairs_vanish K hV hK n hn h
  have h2 : Subsingleton (SingularHomology ℤ Unit n) :=
    contractible_singularHomology_subsingleton ℤ hn
  have h3 : Subsingleton (SingularHomology ℚ Unit n) :=
    contractible_singularHomology_subsingleton ℚ hn
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact (CWComplexes.rationalHomologyEquivOfIntegral (Y := Unit) n
    { toFun := fun _ ↦ 0, invFun := fun _ ↦ 0, map_add' := by simp, map_smul' := by simp
      left_inv := fun _ ↦ Subsingleton.elim _ _
      right_inv := fun _ ↦ Subsingleton.elim _ _ }).toEquiv.subsingleton

theorem pairs_top : Module.finrank ℚ (SingularHomology ℚ (CWTube.Space K) (2 * m + 1 + 1)) = 1 := by
  obtain ⟨e⟩ := exists_shift K hV hK (2 * m + 1 + 1) (by omega)
  let e1 := e.trans (singularHomologyEuclSphereTopEquiv ℤ (2 * m + 3) (by omega))
  let e2 := e1.trans (singularHomologyEuclSphereTopEquiv ℤ (2 * m + 1 + 1) (by omega)).symm
  rw [((CWComplexes.rationalHomologyEquivOfIntegral _ e2).trans
    (singularHomologyEuclSphereTopEquiv ℚ (2 * m + 1 + 1) (by omega))).finrank_eq,
    Module.finrank_self]

end TopologyByExample.OpenProblems.Resolved.BlowUp
