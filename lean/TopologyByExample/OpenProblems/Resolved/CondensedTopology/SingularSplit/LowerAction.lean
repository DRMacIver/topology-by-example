/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Symmetry
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyFrame
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Restricting coded motions and forcing simultaneous comparisons

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

open Filter SplitCopy

variable {G : Set ZFSet.{u}} {W c F x : ZFSet.{u}} {m : ℕ → Motion M.carrier W}

/-- A pointwise common bound below a condition and a tail of its images. -/
def Tail (m : ℕ → Motion M.carrier W) (P : ForcingPoset M.carrier) : Prop :=
  ∀ p ∈ P.P, ∃ q, P.Le q p ∧ ∀ᶠ n in atTop, P.Le q ((m n).fn p)

/-- Agreement with the motions on the conditions of this prefix. -/
def Realizes (m : ℕ → Motion M.carrier W) (A : Symmetries P) : Prop :=
  ∀ n, ∀ p ∈ P.P, apply (A.move n).fn p = (m n).fn p

/-- Restrict a coded family of motions to the conditions in a prefix. -/
theorem Tail.action (h : Tail m P) (hc : c ∈ M.carrier)
    (he : ∀ n, ∀ p ∈ P.P, apply (apply c (zfNat n)) p = (m n).fn p)
    (hp : ∀ n, (m n).Preserves P) (ho : ∀ n, (m n).fn P.one = P.one) :
    ∃ A : Symmetries P, Realizes m A := by
  have hP := P.P_mem
  obtain ⟨d, hd, hdf, had⟩ := exists_selector_of_definable omega_mem (funsIn_mem hP hP)
    (P := fun n f ↦ ∀ p ∈ P.P, apply f p = apply (apply c n) p)
    (by zfdef) fun n hn ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
      have hcv := apply_mem hc (trans omega_mem (zfNat_mem_omega j))
      obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable hP hP
        (P := fun p q ↦ q = apply (apply c (zfNat j)) p) (by zfdef)
        (fun p hv ↦ ⟨_, (hp j).mem p |>.mpr hv, (he _ _ hv).symm⟩)
      exact ⟨f, (mem_funsIn hP hP).mpr ⟨hf, hff⟩, hf'⟩
  let f n := apply d (zfNat n)
  have hf (n : ℕ) : f n ∈ M.carrier ∧ ZFSet.IsFunc P.P P.P (f n) :=
    (mem_funsIn hP hP).mp (apply_mem_codomain hdf (zfNat_mem_omega n))
  have he' (n : ℕ) (p) (hv : p ∈ P.P) : apply (f n) p = (m n).fn p :=
    (had _ (zfNat_mem_omega n) _ hv).trans (he _ _ hv)
  have hbij (n : ℕ) : IsBijection P.P P.P (f n) := by
    refine ⟨⟨(hf n).2, ?_⟩, (hf n).2, ?_⟩
    · intro p hv q hq z _ h1 h2
      apply (m n).fn.injective
      rw [← he' n _ hv, ← he' n _ hq,
        (pair_mem_iff_apply_eq (hf n).2 hv).mp h1, (pair_mem_iff_apply_eq (hf n).2 hq).mp h2]
    intro q hq
    have hq' : (m n).fn.symm q ∈ P.P := ((hp n).mem _).mp (by simpa using hq)
    refine ⟨_, hq', (pair_mem_iff_apply_eq (hf n).2 hq').mpr ?_⟩
    rw [he' n _ hq', Equiv.apply_symm_apply]
  let move (n : ℕ) : PosetAutomorphism P :=
    ⟨f n, (hf n).1, hbij n, (he' n _ P.one_mem_P).trans (ho n), fun p hv q hq ↦ by
      rw [he' n _ hv, he' n _ hq]
      exact ((hp n).le_iff hv hq).symm⟩
  refine ⟨⟨move, d, hd, fun _ ↦ rfl, ?_⟩, he'⟩
  intro p hv
  obtain ⟨q, hq, ht⟩ := h p hv
  refine ⟨q, hq, ?_⟩
  filter_upwards [ht] with n hn
  change P.Le q (apply (f n) p)
  rwa [he' n _ hv]

/-- If the generic meets every set on a tail of an internal sequence, one
condition of the generic forces all these meetings simultaneously. -/
theorem simultaneous (hG : IsGeneric P G) (hF : F ∈ M.carrier) (hx : x ∈ M.carrier)
    {y : ℕ → ZFSet.{u}} {w : ZFSet.{u}} (hw : w ∈ M.carrier) (hc : c ∈ M.carrier)
    (hc' : ∀ n, apply (apply c (zfNat n)) w = y n)
    (ht : ∀ᶠ n in atTop, ∃ t ∈ apply F (ZFSet.pair x (y n)), t ∈ G) :
    ∃ p ∈ G, ∀ᶠ n in atTop, FSNameMem P.P P.le F p x (y n) := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp ht
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := P.P_mem
  have hL := P.le_mem
  have hkm := trans hω (zfNat_mem_omega k)
  let E := ZFSet.sep (fun q ↦ ∃ j ∈ ZFSet.omega, zfNat k ∈ j ∧
    ¬ ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧
      ∃ t ∈ apply F (ZFSet.pair x (apply (apply c j) w)), t ∈ P.P ∧ ZFSet.pair r t ∈ P.le) P.P
  have he : E ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
  have hn : ∀ q ∈ E, q ∉ G := by
    intro q hq hqg
    obtain ⟨-, j, hj, hjk, ha⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    rw [hc' n] at ha
    obtain ⟨t, ht, htg⟩ := hk n (zfNat_mem_iff.mp hjk).le
    obtain ⟨r, hr, hrq, hrt⟩ := hG.directed hqg htg
    exact ha ⟨r, hG.subset hr, hrq, t, ht, hG.subset htg, hrt⟩
  obtain ⟨p, hp, -, ha⟩ := exists_cond_avoiding_of_generic P hG hG.one_mem he hn
  refine ⟨p, hp, ?_⟩
  filter_upwards [eventually_gt_atTop k] with n hkn
  intro q hq hqp
  by_contra hnot
  exact ha q hq hqp (ZFSet.mem_sep.mpr
    ⟨hq, zfNat n, zfNat_mem_omega _, zfNat_mem_iff.mpr hkn, by rwa [hc' n]⟩)

assert_standard_axioms Tail.action
assert_standard_axioms simultaneous

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
