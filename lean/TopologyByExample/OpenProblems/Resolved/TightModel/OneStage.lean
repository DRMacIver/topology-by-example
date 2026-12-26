/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Mathias.Souslin
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.TreePoset.Definable

/-!
# Souslin preservation by the individual tree forcing

The tree iteration theorem at length one supplies an extension
through every condition in which the tree is still Souslin. The
truth lemma then gives preservation in all extensions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open TreeIterLocal TreePoset

variable [TreeIteration.{u}] {T : ZFSet.{u}}

/-- A generic for the iteration up to the first successor can realize
any prescribed condition at the first coordinate. -/
theorem realize_first (h : ∅ ∈ aleph2In M.carrier)
    (hp : p ∈ (TreeIteration.poset M.carrier).P) :
    ∃ J, ∃ hj : IsGeneric (succPoset M h) J,
      ∃ H, IsGeneric (TreeIteration.poset M.carrier) H ∧ p ∈ H ∧
        (M.extend _ hj).carrier =
          genericExtension M.carrier (TreeIteration.poset M.carrier).P H := by
  let S := TreeIteration.spec M
  let Q := stage M h
  let A := prev M h
  obtain ⟨K, hk, hk₀⟩ := exists_generic M A A.one_mem_P
  have he : (M.extend _ hk).carrier = M.carrier := ProperPreservation.extend_zero _ hk
  have ht : p ∈ (Q.eval hk).P := by
    rw [show Q = csIterStageQ M (TreeIteration.spec M) h from rfl, TreeIteration.eval]
    generalize M.extend _ hk = N at he ⊢
    obtain ⟨N, _, _⟩ := N
    obtain ⟨W, _, _⟩ := M
    obtain rfl : N = W := he
    exact hp
  let a := insert (ZFSet.pair ∅ Q.qOne) A.one
  obtain ⟨ha, har, hae⟩ := csIter_succ_insert S h (succ_mem M h)
    (pair_one_mem_twoStepP A.one_mem_P)
  have hd : ∅ ∈ dom a := mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩
  have hl : (Q.eval hk).Le p (val K (apply a ∅)) := by
    rw [show apply a ∅ = Q.qOne from hae, ← Q.eval_one hk]
    exact (Q.eval hk).le_one _ ht
  obtain ⟨q, hqa, _, hq⟩ := lift_tree hk ha hd (har.symm ▸ hk₀) hl
  obtain ⟨J, hj, hjq⟩ := exists_generic M (succPoset M h) hqa.mem_left
  let s : CSIterSucc.Stage := ⟨M, _, S, ∅, h, succ_mem M h, J, hj⟩
  have hh : p ∈ s.H := by
    have heq : K = s.K := by
      have hz {u : ZFSet.{u}} (hu : u ∈ A.P) : u = A.one :=
        (PartitionForcing.stage_zero hu).trans (PartitionForcing.stage_zero A.one_mem_P).symm
      exact Set.ext fun u ↦ ⟨fun hu ↦ (hz (hk.subset hu)).symm ▸ s.hK.one_mem,
        fun hu ↦ (hz (s.hK.subset hu)).symm ▸ hk₀⟩
    rw [heq] at hq
    exact hq ▸ s.coord_mem hjq (((csIterPoset_le_iff S _).mp hqa).2.2.1 hd)
  refine ⟨J, hj, s.H, ?_⟩
  have hH := s.hH
  have hs := s.after_eq_step
  change s.after.carrier = genericExtension s.before.carrier (s.Q.eval s.hK).P s.H at hs
  have ht' : s.Q.eval s.hK = TreeIteration.poset s.before.carrier :=
    TreeIteration.eval M h s.hK
  have he' : s.before.carrier = M.carrier := ProperPreservation.extend_zero _ s.hK
  rw [ht'] at hH hs
  have transfer (N W : CTM.{u}) (e : N.carrier = W.carrier) {J : Set ZFSet.{u}}
      (h : IsGeneric (TreeIteration.poset N.carrier) J) :
      IsGeneric (TreeIteration.poset W.carrier) J ∧
        genericExtension N.carrier (TreeIteration.poset N.carrier).P J =
          genericExtension W.carrier (TreeIteration.poset W.carrier).P J := by
    obtain ⟨N, _, _⟩ := N
    obtain ⟨W, _, _⟩ := W
    obtain rfl : N = W := e
    exact ⟨h, rfl⟩
  obtain ⟨hg, heq⟩ := transfer s.before M he' hH
  exact ⟨hg, hh, hs.trans heq⟩

/-- A single forcing with the fusion and Souslin decision properties
of the tree iteration library preserves every binary Souslin tree. -/
theorem one_stage [TreeIteration.SouslinDecides.{u}] (ht : T ∈ M.carrier)
    (hs : IsBinarySouslinTreeIn M.carrier T)
    (hg : IsGeneric (TreeIteration.poset M.carrier) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier T := by
  by_contra hbad
  let P := TreeIteration.poset M.carrier
  obtain ⟨φ, hf⟩ := uniform_tree.not
  let ρ := fun _ : ℕ ↦ check P.one T
  have hr (_ : ℕ) : check P.one T ∈ M.carrier := check_mem P.one_mem ht
  have hn (_ : ℕ) : IsName P.P (check P.one T) := isName_check P.one_mem_P T
  have hi {H} (hh : IsGeneric P H) :
      Realize (M.extend P hh).carrier φ (val H ∘ ρ) ↔
        ¬ IsBinarySouslinTreeIn (M.extend P hh).carrier T := by
    rw [hf _ _ (fun i ↦ by
      change val H (check P.one T) ∈ (M.extend _ hh).carrier
      rw [val_check hh.one_mem]
      exact subset_genericExtension _ hh.one_mem ht)]
    simp only [Function.comp_apply, ρ, val_check hh.one_mem]
  obtain ⟨p, hp, hb⟩ := (truth_lemma hg φ hr hn).mp ((hi hg).mpr hbad)
  have h0 := omega_subset_alephNatIn (M := M.carrier) 2 ZFSet.omega_zero
  obtain ⟨J, hj, H, hh, hpH, he⟩ := realize_first h0 (hg.subset hp)
  have hneg := (hi hh).mp ((forces_iff_forall_generic M P φ (hg.subset hp) hr hn).mp hb H hh hpH)
  have hpos := treeIter_preserves_binarySouslinTree M (succ_mem M h0) ht hs hj
  have transfer (N W : CTM.{u}) (e : N.carrier = W.carrier)
      (h : IsBinarySouslinTreeIn N.carrier T) : IsBinarySouslinTreeIn W.carrier T := by
    obtain ⟨N, _, _⟩ := N
    obtain ⟨W, _, _⟩ := W
    obtain rfl : N = W := e
    exact h
  exact hneg (transfer (M.extend _ hj) (M.extend _ hh) he hpos)

omit [TreeIteration] in
/-- In particular Mathias forcing preserves a ground-model binary Souslin tree. -/
theorem mathias_tree (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T)
    (hg : IsGeneric (mathiasPoset M.carrier) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier T :=
  letI := mathiasTreeIteration.{u}
  letI := mathias_souslinDecides.{u}
  one_stage ht hs hg

end TopologyByExample.Forcing.TightIteration
