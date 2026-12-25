/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.SparseTwin046
import all TopologyByExample.Theorems.CozeroComplements

/-!
# The Stone–Čech remainder times a co-countable space

Let `N` be the set of real numbers with the co-countable topology and let `X = (βℕ ∖ ℕ) × N`. A
continuous real function on `X` depends only on the first coordinate, so `X` is an F-space. A
cozero complemented F-space is basically disconnected. The set of ultrafilters that contain a finite
union of the columns of `ℕ × ℕ` is a cozero set whose closure is not open: otherwise the closure
would be given by a set `A` of natural numbers, and an infinite subset of `A` that meets each column
in a finite set would give points of the closure away from the set. Compact subsets of `N` are
finite, so compact subsets of `X` have empty interior.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RemainderCocountable

private abbrev N : Type := CocountableTopology ℝ

private abbrev X : Type := StoneCechRemainder × N

private instance : Nonempty N := CocountableTopology.nonempty (X := ℝ)

private theorem const (f : C(X, ℝ)) (x : StoneCechRemainder) (a b : N) : f (x, a) = f (x, b) := by
  by_contra h
  obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := t2_separation h
  have hc : Continuous fun ν : N ↦ f (x, ν) := f.continuous.comp (by fun_prop)
  obtain ⟨ν, hν, hν'⟩ := CocountableTopology.nonempty_inter (hU.preimage hc) (hV.preimage hc)
    ⟨a, ha⟩ ⟨b, hb⟩
  exact disjoint_left.1 hd hν hν'

private theorem fSpace : FSpace X where
  out f g h := by
    let a : N := Classical.arbitrary N
    let r (f : C(X, ℝ)) : C(StoneCechRemainder, ℝ) :=
      ⟨fun x ↦ f (x, a), f.continuous.comp (by fun_prop)⟩
    have hr (f : C(X, ℝ)) : closure {z | f z ≠ 0} ⊆ Prod.fst ⁻¹' closure {x | r f x ≠ 0} := by
      refine closure_minimal (fun z hz ↦ subset_closure ?_)
        (isClosed_closure.preimage continuous_fst)
      change f (z.1, a) ≠ 0
      rw [const f z.1 a z.2]
      exact hz
    have hd := CompactHausdorff.stoneCechRemainder_fSpace.out (r f) (r g)
      (disjoint_left.2 fun x hx hx' ↦ disjoint_left.1 h hx hx')
    exact (hd.preimage _).mono (hr f) (hr g)

private theorem nowhere : NowhereLocallyCompactSpace X where
  out K hK := by
    by_contra! h
    obtain ⟨⟨x, ν⟩, hν⟩ := h
    have hs : IsCompact {μ : N | (x, μ) ∈ K} := by
      have : {μ : N | (x, μ) ∈ K} = Prod.snd '' (K ∩ Prod.fst ⁻¹' {x}) := by
        ext μ
        refine ⟨fun h ↦ ⟨(x, μ), ⟨h, rfl⟩, rfl⟩, ?_⟩
        rintro ⟨⟨y, μ'⟩, ⟨h, rfl⟩, rfl⟩
        exact h
      rw [this]
      exact (hK.inter_right (isClosed_singleton.preimage continuous_fst)).image continuous_snd
    have ho : IsOpen {μ : N | (x, μ) ∈ interior K} := isOpen_interior.preimage (by fun_prop)
    have hc := CocountableTopology.isOpen_iff.1 ho ⟨ν, hν⟩
    have hf : {μ : N | (x, μ) ∈ interior K}.Finite :=
      (CocountableTopology.isCompact_iff_finite.1 hs).subset fun _ hμ ↦
        interior_subset (s := K) hμ
    have : Uncountable N := CocountableTopology.uncountable (X := ℝ)
    exact not_countable_univ (α := N) (union_compl_self _ ▸ hf.countable.union hc)

/-- The first `n + 1` columns. -/
private def B (n : ℕ) : Set ℕ := {k | (Nat.unpair k).1 ≤ n}

private def U : Set StoneCechRemainder := ⋃ n, StoneCechRemainder.basicSet (B n)

private theorem closure_not_open : ¬IsOpen (closure U) := by
  intro ho
  obtain ⟨A, hA⟩ := StoneCechRemainder.exists_basic_eq_of_isClopen ⟨isClosed_closure, ho⟩
  have hBA (n : ℕ) : (B n \ A).Finite := by
    rw [← StoneCechRemainder.basic_subset_iff, hA]
    exact (subset_iUnion (fun n ↦ StoneCechRemainder.basicSet (B n)) n).trans subset_closure
  have hex (n : ℕ) : ∃ k ∈ A, (Nat.unpair k).1 = n := by
    by_contra! h
    have hi : (range fun m ↦ Nat.pair n m).Infinite := infinite_range_of_injective fun a b h ↦ by
      have := congrArg (fun k ↦ (Nat.unpair k).2) h
      simpa using this
    refine hi ((hBA n).subset ?_)
    rintro _ ⟨m, rfl⟩
    exact ⟨show (Nat.unpair (Nat.pair n m)).1 ≤ n by simp, fun hm ↦ h _ hm (by simp)⟩
  choose c hcA hc using hex
  have hinj : Function.Injective c := fun a b h ↦ by rw [← hc a, h, hc b]
  obtain ⟨v, hv⟩ := StoneCechRemainder.basic_nonempty_of_infinite (infinite_range_of_injective hinj)
  have hvU : v ∈ closure U := hA ▸ mem_of_superset hv (range_subset_iff.2 hcA)
  obtain ⟨w, hw, hwU⟩ := mem_closure_iff.1 hvU _
    (StoneCechRemainder.isClopen_basicSet (range c)).isOpen hv
  obtain ⟨n, hn⟩ := mem_iUnion.1 hwU
  refine StoneCechRemainder.notMem_of_finite w (((finite_Iic n).image c).subset ?_)
    (inter_mem hw hn)
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, (hc m).symm.trans_le hm, rfl⟩

private theorem not_complemented : ¬CozeroComplementedSpace X := by
  intro h
  have := fSpace
  have hb : BasicallyDisconnectedSpace X := fSpace_cozeroComplemented_basicallyDisconnected
  have hU : IsCozero U := by
    rw [U, ← sUnion_range]
    refine isCozero_sUnion (countable_range _) ?_
    rintro _ ⟨n, rfl⟩
    exact clopen_zero (StoneCechRemainder.isClopen_basicSet (B n)).compl
  have ho := hb.out _ (hU.preimage (continuous_fst (Y := N)))
  rw [← prod_univ, closure_prod_eq, closure_univ] at ho
  refine closure_not_open ?_
  have hp : Continuous fun x : StoneCechRemainder ↦ ((x, Classical.arbitrary N) : X) := by fun_prop
  convert ho.preimage hp using 1
  ext x
  simp

open FrontierMined in
/-- A nowhere locally compact F-space need not be cozero complemented. -/
theorem op11445 : RankedTriple0767 := ⟨X, inferInstance, not_complemented, fSpace, nowhere⟩

end TopologyByExample.OpenProblems.Resolved.RemainderCocountable
