/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Ideal
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Data.Set.Card
import Mathlib.Topology.GDelta.Basic

/-!
# The obstruction for topologies of agreement on an ideal

On the full Boolean cube, agreement on a member of a proper ideal containing
the finite sets can never make the finite supports a Gδ. If the space is
perfectly normal, a point of their closure with infinite support therefore
provides an injective convergent sequence of singleton supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean.Ideal

variable {ι : Type*} {I : Order.Ideal (Set ι)}

/-- All supports agreeing with a given support on the specified coordinates. -/
def window (x A : Set ι) : Set (Set ι) := {y | ∀ i ∈ A, i ∈ y ↔ i ∈ x}

/-- A basis of neighbourhoods obtained by testing sets of coordinates in an ideal. -/
def Agreement (I : Order.Ideal (Set ι)) [TopologicalSpace (Set ι)] : Prop :=
  ∀ x, (𝓝 x).HasBasis (fun A ↦ A ∈ I) (window x)

/-- The subspace of all finite supports. -/
def finiteSupports (ι : Type*) : Set (Set ι) := {x | x.Finite}

private abbrev Stage (I : Order.Ideal (Set ι)) :=
  {p : Set ι × Set ι // p.1.Finite ∧ p.2 ∈ I}

variable [TopologicalSpace (Set ι)]

private theorem step (h : Agreement I) (hp : (univ : Set ι) ∉ I)
    (hf : ∀ A : Set ι, A.Finite → A ∈ I) {U : Set (Set ι)}
    (hu : IsOpen U) (hs : finiteSupports ι ⊆ U) (p : Stage I) :
    ∃ q : Stage I, p.val.1 ⊂ q.val.1 ∧ p.val.2 ⊆ q.val.2 ∧
      q.val.1 ∈ window p.val.1 q.val.2 ∧ window p.val.1 q.val.2 ⊆ U := by
  obtain ⟨A, ha, hsub⟩ := (h p.val.1).mem_iff.mp (hu.mem_nhds (hs p.property.1))
  let B := p.val.2 ∪ p.val.1 ∪ A
  have hb : B ∈ I :=
    Order.Ideal.sup_mem (Order.Ideal.sup_mem p.property.2 (hf _ p.property.1)) ha
  obtain ⟨j, hj⟩ := nonempty_compl.mpr (show B ≠ univ from fun he ↦ hp (he ▸ hb))
  have hn : j ∉ p.val.1 := fun hm ↦ hj (Or.inl (Or.inr hm))
  refine ⟨⟨(insert j p.val.1, B), p.property.1.insert j, hb⟩, ?_, ?_, ?_, ?_⟩
  · exact ssubset_insert hn
  · exact fun _ hi ↦ Or.inl (Or.inl hi)
  · intro i hi
    exact mem_insert_iff.trans (or_iff_right (fun e ↦ hj (e ▸ hi)))
  exact fun _ hm ↦ hsub fun i hi ↦ hm i (Or.inr hi)

/-- Finite supports cannot be a countable intersection of open sets. -/
theorem finiteSupports_not_isGδ (h : Agreement I) (hp : (univ : Set ι) ∉ I)
    (hf : ∀ A : Set ι, A.Finite → A ∈ I) : ¬ IsGδ (finiteSupports ι) := by
  intro hg
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  have hs (n) : finiteSupports ι ⊆ U n := he.subset.trans (iInter_subset _ n)
  choose f hlt hsub heq hin using fun n ↦ step h hp hf (hu n) (hs n)
  let init : Stage I := ⟨(∅, ∅), finite_empty, hf _ finite_empty⟩
  let v : ℕ → Stage I := Nat.rec init f
  let x (n) := (v n).val.1
  let A (n) := (v n).val.2
  have hx : StrictMono x := strictMono_nat_of_lt_succ fun n ↦ hlt n (v n)
  have ha : Monotone A := monotone_nat_of_le_succ fun n ↦ hsub n (v n)
  let y := ⋃ n, x n
  have hmem (n) : y ∈ U n := by
    apply hin n (v n)
    change y ∈ window (x n) (A (n + 1))
    intro i hi
    refine ⟨fun hiy ↦ ?_, fun hm ↦ mem_iUnion.mpr ⟨n, hm⟩⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hiy
    induction m with
    | zero => exact hx.monotone (Nat.zero_le n) hm
    | succ m ih =>
      rcases le_or_gt (m + 1) n with hle | hgt
      · exact hx.monotone hle hm
      exact ih ((heq m (v m) i (ha (Nat.succ_le_succ (Nat.le_of_lt_succ hgt)) hi)).mp hm)
  have hfin : y.Finite := (show y ∈ finiteSupports ι by rw [he]; exact mem_iInter.mpr hmem)
  have hex (n) : n ≤ (x n).ncard := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih =>
      exact Nat.succ_le_iff.mpr
        (ih.trans_lt (ncard_lt_ncard (hx (Nat.lt_succ_self n)) (v (n + 1)).property.1))
  exact (Nat.lt_succ_self y.ncard).not_ge
    ((hex _).trans (ncard_le_ncard (subset_iUnion x y.ncard.succ) hfin))

/-- Any infinite support in the closure of the finite supports meets every
ideal member in a finite set. Singleton supports in it converge to the origin. -/
theorem sequence_of_not_closed (h : Agreement I)
    (hn : ¬ IsClosed (finiteSupports ι)) : HasNontrivialConvergentSequence (Set ι) := by
  obtain ⟨s, hs, hns⟩ := not_subset.mp (show ¬ closure (finiteSupports ι) ⊆ finiteSupports ι
    from fun h' ↦ hn (isClosed_of_closure_subset h'))
  have hi : s.Infinite := hns
  let e := hi.natEmbedding s
  let f (n : ℕ) := (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨fun n ↦ {f n}, ∅, fun _ _ h' ↦ hf (singleton_injective h'), ?_⟩
  apply (h ∅).tendsto_right_iff.mpr
  intro A ha
  obtain ⟨t, ht, hft⟩ := mem_closure_iff_nhds.mp hs _ ((h s).mem_of_mem ha)
  have hfin : t.Finite := hft
  obtain ⟨N, hN⟩ := (hfin.preimage hf.injOn).bddAbove
  filter_upwards [eventually_gt_atTop N] with n hn
  intro i hi
  refine ⟨fun he ↦ ?_, fun he ↦ he.elim⟩
  obtain rfl := mem_singleton_iff.mp he
  exact (hn.not_ge (hN ((ht _ hi).mpr (e n).property))).elim

/-- Perfect normality forces a nontrivial convergent sequence in any such topology. -/
theorem sequence_of_perfectlyNormal (h : Agreement I) (hp : (univ : Set ι) ∉ I)
    (hf : ∀ A : Set ι, A.Finite → A ∈ I) [PerfectlyNormalSpace (Set ι)] :
    HasNontrivialConvergentSequence (Set ι) :=
  sequence_of_not_closed h fun hc ↦ finiteSupports_not_isGδ h hp hf hc.isGδ

end TopologyByExample.LuzinBoolean.Ideal
