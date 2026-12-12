/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.CommonEigen
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.Real.Cardinality

/-!
# An eigenvalue of infinite order in a connected family

Suppose a continuous family of complex matrices contains the identity and a matrix with
an eigenvalue `c ≠ 1`. The determinant of `cI - M` has nonconstant norm. If all eigenvalues
were roots of unity, this norm would have only countably many possible values.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc

open Set Topology Module Module.End

private theorem countable_roots :
    {z : ℂ | ∃ n : ℕ, n ≠ 0 ∧ z ^ n = 1}.Countable := by
  let s (n : ℕ) := {z : ℂ | (Polynomial.X ^ (n + 1) - Polynomial.C (1 : ℂ)).IsRoot z}
  have hs (n : ℕ) : (s n).Finite :=
    Polynomial.finite_setOfPred_isRoot (Polynomial.X_pow_sub_C_ne_zero (Nat.succ_pos _) _)
  refine (countable_iUnion fun n => (hs n).countable).mono ?_
  rintro z ⟨_ | n, hn, hz⟩
  · exact (hn rfl).elim
  · refine mem_iUnion.mpr ⟨n, ?_⟩
    simp [s, Polynomial.IsRoot.def, hz]

variable {X V : Type*} [TopologicalSpace X] [NormedAddCommGroup V] [NormedSpace ℂ V]
  [FiniteDimensional ℂ V]

private theorem continuous_eval (L : X → Module.End ℂ V)
    (hL : ∀ v, Continuous fun x => L x v) (c : ℂ) :
    Continuous fun x => (L x).charpoly.eval c := by
  let b := Module.finBasis ℂ V
  have hm : Continuous (fun x => LinearMap.toMatrix b b (L x)) := by
    refine continuous_matrix fun i j => ?_
    simp only [LinearMap.toMatrix_apply, ← Module.Basis.coord_apply]
    exact (b.coord i).continuous_of_finiteDimensional.comp (hL (b j))
  simp_rw [← LinearMap.charpoly_toMatrix _ b, Matrix.eval_charpoly]
  exact (continuous_const.sub hm).matrix_det

omit [TopologicalSpace X] in
private theorem countable_eval (L : X → Module.End ℂ V)
    (hL : ∀ x c, (L x).HasEigenvalue c → ∃ n : ℕ, n ≠ 0 ∧ c ^ n = 1) (c : ℂ) :
    (range fun x => ‖(L x).charpoly.eval c‖).Countable := by
  let S := {z : ℂ | ∃ n : ℕ, n ≠ 0 ∧ z ^ n = 1}
  have : Countable S := countable_roots.to_subtype
  let F (s : Multiset S) := ‖(s.map (fun z => c - z.val)).prod‖
  refine (countable_range F).mono ?_
  rintro _ ⟨x, rfl⟩
  let p := (L x).charpoly
  have hp : p.Monic := (L x).charpoly_monic
  have hroot (z : {z // z ∈ p.roots}) : z.val ∈ S :=
    hL x _ ((hasEigenvalue_iff_isRoot_charpoly _ _).mpr
      ((Polynomial.mem_roots hp.ne_zero).mp z.property))
  refine ⟨p.roots.attach.map (fun z => ⟨z.val, hroot z⟩), ?_⟩
  change F _ = ‖p.eval c‖
  rw [(IsAlgClosed.splits p).eval_eq_prod_roots_of_monic hp]
  unfold F
  rw [Multiset.map_map]
  simpa only [Multiset.map_map, Function.comp_def] using
    congrArg (fun s : Multiset ℂ => ‖(s.map (fun z => c - z)).prod‖)
      (Multiset.attach_map_val p.roots)

/-- A connected family of complex linear maps containing the identity and a map with an
eigenvalue different from one has a member with an eigenvalue of infinite order. -/
public theorem exists_nontorsion_eigenvalue [PreconnectedSpace X] (L : X → Module.End ℂ V)
    (hL : ∀ v, Continuous fun x => L x v) {e g : X} (he : ∀ v, L e v = v)
    {c : ℂ} (hc : c ≠ 1) (hg : (L g).HasEigenvalue c) :
    ∃ x z, (L x).HasEigenvalue z ∧ ∀ n : ℕ, n ≠ 0 → z ^ n ≠ 1 := by
  by_contra! h
  have hzero : (L g).charpoly.eval c = 0 :=
    (hasEigenvalue_iff_isRoot_charpoly _ _).mp hg
  have hne : (L e).charpoly.eval c ≠ 0 := by
    intro hroot
    obtain ⟨v, hv, hv0⟩ := ((hasEigenvalue_iff_isRoot_charpoly (L e) c).mpr
      hroot).exists_hasEigenvector
    rw [mem_eigenspace_iff, he] at hv
    exact hc (smul_left_injective ℂ hv0 (hv.symm.trans (one_smul ℂ v).symm))
  have hint := (countable_eval L h c).mono
    (intermediate_value_univ g e (continuous_eval L hL c).norm)
  have hcard := Cardinal.mk_le_aleph0_iff.mpr hint.to_subtype
  rw [hzero, norm_zero, Cardinal.mk_Icc_real (norm_pos_iff.mpr hne)] at hcard
  exact Cardinal.aleph0_lt_continuum.not_ge hcard

end TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc
