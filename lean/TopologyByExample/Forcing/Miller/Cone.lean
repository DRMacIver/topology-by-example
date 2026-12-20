/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ConeSelect
public import TopologyByExample.Forcing.Miller.ConeThreshold
public import TopologyByExample.Forcing.Miller.PruneCone
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Approximating a coherent name above one Miller node

At each available child select one continuation of bounded width. Thin
the possible rows to a common finite family of limits and graft their
trees above the cutoff required for the current fusion level. Coherence
then gives approximation at every lower precision.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {T n s I E X : ZFSet.{u}} {W : ℕ}

/-- At one node, preserve the fusion level while arranging a finite family of
approximations with internal thresholds and only countably many continuations.
The node need not be present or splitting. -/
theorem one_cone (hT : IsMillerTree N T) (hn : n ∈ ZFSet.omega)
    (hs : s ∈ finSeqs ZFSet.omega) (hI : I ∈ N) (he : E ∈ N) (hE : ZFSet.IsFunc I X E)
    (hp : Definable3 N P)
    (hcoh : ∀ c ∈ I, ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ⊆ i →
      ∀ z ∈ powersetIn N k, P k z c → ∃ y ∈ powersetIn N i, P i y c ∧ Match k z y)
    (hw : ∀ i ∈ ZFSet.omega, snoc s i ∈ T → ∃ c ∈ I,
      (millerPoset N).Le (apply E c) (millerSubtree T (snoc s i)) ∧
      ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N i, P i y c → ∃ j, f j = y) :
    ∃ S, MillerLeAt N n S T ∧ ∃ B ∈ N, B ⊆ powersetIn N ZFSet.omega ∧
      B ≠ ∅ ∧ IsFiniteIn N B ∧ ∃ m ∈ omegaFunsIn N, ∃ C ∈ N,
        C ⊆ I ∧ IsCountableIn N C ∧ ∃ M0 ∈ ZFSet.omega,
          (∀ k ∈ ZFSet.omega, M0 ⊆ apply m k ∧ k ⊆ apply m k) ∧
          ∀ i ∈ ZFSet.omega, M0 ∈ i → snoc s i ∈ S → ∃ c ∈ C,
            millerSubtree S (snoc s i) ⊆ apply E c ∧ ∀ k ∈ ZFSet.omega,
              apply m k ∈ i → ∀ z ∈ powersetIn N k, P k z c → ∃ y ∈ B, Match k z y := by
  have hω : ZFSet.omega ∈ N := omega_mem
  by_cases hsp : MillerSplit T s
  case neg =>
    obtain ⟨L, h⟩ := not_forall.mp hsp
    obtain ⟨hl, hnone⟩ := not_imp.mp h
    obtain ⟨m, hm, hpad⟩ := exists_padding (N := N) hl
    have h0 := empty_mem N
    refine ⟨T, MillerLeAt.refl hT, insert ∅ ∅, insert_mem h0 h0, ?_, ?_,
      isFiniteIn_insert h0 h0 isFiniteIn_empty, m, hm, ∅, h0, ZFSet.empty_subset _,
      isCountableIn_empty, L, hl, hpad, fun i hi hli hchild ↦
        (hnone ⟨i, hi, hli, hchild⟩).elim⟩
    · intro y hy
      rcases ZFSet.mem_insert_iff.mp hy with rfl | h
      · exact (mem_powersetIn hω).mpr ⟨h0, ZFSet.empty_subset _⟩
      exact (ZFSet.notMem_empty _ h).elim
    intro heq
    have h := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
    rw [heq] at h
    exact ZFSet.notMem_empty _ h
  have hst := hsp.mem hT hs
  have hsm := trans hT.1 hst
  let D := ZFSet.sep (fun i ↦ snoc s i ∈ T) ZFSet.omega
  have hd : D ∈ N := by
    refine sep_mem_of_definable ?_ hω
    exact (((PureDelta0.snoc_mem 0 1 2).toDefinablePred.spec hT.1).spec hsm)
  have hi : IsInfiniteSubOmega D := by
    refine ⟨ZFSet.sep_subset, fun j hj ↦ ?_⟩
    obtain ⟨i, hi, hji, hc⟩ := hsp _ hj
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hc⟩, hji⟩
  obtain ⟨H, hh, hH, hsel⟩ := select_children hT hsm hI he hE hp hd
    (fun _ h ↦ ZFSet.mem_sep.mp h) hw
  obtain ⟨J, hj, hjd, hiJ, B, hb, hsub, hne, hfin, hlim⟩ :=
    thin_selected hd hi hh hH hp (fun i h ↦ (hsel i h).2)
  obtain ⟨F, hf, hF, heq⟩ := child_trees he hE hh hH hj hjd
  have hle : ∀ i ∈ J, (millerPoset N).Le (apply F i) (millerSubtree T (snoc s i)) := by
    intro i hij
    rw [heq i hij]
    exact (hsel i (hjd hij)).1
  obtain ⟨S, hST, L, hl, hprune⟩ := miller_prune_cone hT hn hst hsp hj hiJ
    (fun _ hij ↦ (ZFSet.mem_sep.mp (hjd hij)).2) hf hF hle
  obtain ⟨m, hm, hpad, htest⟩ := hlim L hl
  have hcnt := countable_ran_of_isFunction hh (isFunction_of_isFunc hH)
    ((dom_eq_of_isFunc hH).symm ▸ isCountableIn_of_subset hd hω hi.1 isCountableIn_omega)
  refine ⟨S, hST, B, hb, hsub, hne, hfin, m, hm, ran H, ran_mem hh, ?_, hcnt,
    L, hl, hpad, fun i hiw hli hchild ↦ ?_⟩
  · intro c hc
    obtain ⟨i, hp⟩ := mem_ran.mp hc
    exact (ZFSet.pair_mem_prod.mp (hH.1 hp)).2
  obtain ⟨hij, hcone⟩ := hprune i hiw hli hchild
  rw [heq i hij] at hcone
  have hpair := pair_apply_mem (isFunction_of_isFunc hH) ((dom_eq_of_isFunc hH).symm ▸ hjd hij)
  refine ⟨apply H i, mem_ran.mpr ⟨i, hpair⟩, hcone, fun k hk hmi z hz hposs ↦ ?_⟩
  have hki : k ⊆ i := fun _ hx ↦
    (isOrdinal_omega.mem hiw).isTransitive _ hmi ((hpad k hk).2 hx)
  obtain ⟨y, hy, hpy, hmatch⟩ :=
    hcoh _ (apply_mem_codomain hH (hjd hij)) _ hk _ hiw hki z hz hposs
  obtain ⟨w, hw, hmatch'⟩ := htest i hij k hk hmi y hy hpy
  exact ⟨w, hw, fun j hj ↦ (hmatch' j hj).trans (hmatch j hj)⟩

end MillerApprox

end TopologyByExample.Forcing
