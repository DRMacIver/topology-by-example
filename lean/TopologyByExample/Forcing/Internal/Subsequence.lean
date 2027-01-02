/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Sequences
public import TopologyByExample.Forcing.Internal.Compacta.Cluster
import TopologyByExample.Forcing.Model.Elements

/-!
# From a converging sequence in the range to a subsequence

If no point occurs infinitely often, a convergent sequence of points of
the range, avoiding its limit, yields a convergent subsequence. Take all
indices whose values belong to the second range. Only one separation
instance is needed to construct this set of indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal.Space.Sequence

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M} {f g : S.Sequence}
  {x : ZFSet.{u}}

/-- No point occurs infinitely often. -/
def Escapes (f : S.Sequence) : Prop :=
  ∀ x ∈ S.carrier, OnTail ZFSet.omega fun n ↦ apply f.graph n ≠ x

/-- In the absence of a convergent subsequence the sequence escapes each point. -/
theorem escapes (h : ¬ f.HasConvergentSubsequence) : f.Escapes := by
  intro x hx
  by_contra hn
  unfold OnTail at hn
  push Not at hn
  let A := ZFSet.sep (fun n ↦ apply f.graph n = x) ZFSet.omega
  have ha : A ∈ M := by in_model
  have hi : IsInfiniteSubOmega A := by
    refine ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩
    obtain ⟨n, hno, hkn, he⟩ := hn k hk
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hno, he⟩, hkn⟩
  refine h ⟨A, (mem_powersetIn omega_mem).mpr ⟨ha, hi.1⟩, hi, x, hx, fun U _ hxu ↦ ?_⟩
  exact ⟨_, ZFSet.omega_zero, fun _ h _ ↦ (ZFSet.mem_sep.mp h).2.symm ▸ hxu⟩

/-- A sequence converging to a point outside its range escapes each point. -/
theorem escapes_of_converges (h₂ : Hausdorff S.carrier S.opens)
    (hx : x ∈ S.carrier) (hn : x ∉ f.range.val)
    (hc : ConvergesAlong S.opens f.graph ZFSet.omega x) : f.Escapes := by
  intro y hy
  by_cases he : x = y
  · subst y
    exact ⟨_, ZFSet.omega_zero, fun _ h _ he ↦ hn (he ▸ f.mem_range h)⟩
  obtain ⟨U, hu, hxu, _, _, hyv, hd⟩ := h₂ x hx y hy he
  obtain ⟨k, hk, ht⟩ := hc U hu hxu
  exact ⟨k, hk, fun n h hkn he ↦ hd y (he ▸ ht n h hkn) hyv⟩

/-- An escaping sequence eventually avoids every finite initial segment of another. -/
theorem Escapes.after (h : f.Escapes) (g : S.Sequence)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) :
    OnTail ZFSet.omega fun n ↦
      ∀ i ∈ ZFSet.omega, apply f.graph n = apply g.graph i → k ∈ i := by
  have hi := ZFSet.omega_succ hk
  obtain ⟨l, hl, ht⟩ := onTail_finite (a := ZFSet.omega) (fun _ h ↦ h)
    (P := fun i n ↦ apply f.graph n ≠ apply g.graph i) (finite_of_mem_omega hi)
    (fun i h' ↦ h _ (apply_mem_codomain g.func (isOrdinal_omega.isTransitive.mem_trans h' hi)))
  refine ⟨l, hl, fun n hn hln i hio he ↦ ?_⟩
  rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hio) with h' | rfl | h'
  · exact h'
  · exact (ht n hn hln k (ZFSet.mem_insert _ _) he).elim
  · exact (ht n hn hln i (ZFSet.mem_insert_of_mem _ h') he).elim

/-- Transferring convergence from the second range needs no choice of enumerations. -/
theorem subsequence_of_range (hf : f.Escapes) (hg : g.Escapes)
    (hs : g.range ⊆ f.range) (hx : x ∈ S.carrier)
    (hc : ConvergesAlong S.opens g.graph ZFSet.omega x) : f.HasConvergentSubsequence := by
  let A := ZFSet.sep (fun n ↦ apply f.graph n ∈ g.range.val) ZFSet.omega
  have ha : A ∈ M := by in_model
  refine ⟨A, (mem_powersetIn omega_mem).mpr ⟨ha, ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩, x, hx, fun U hu hxu ↦ ?_⟩
  · obtain ⟨i, hi, ht⟩ := (hg.after f hk).exists isInfinite_omega
    obtain ⟨n, hn, he⟩ := f.mem_range_iff.mp (hs (g.mem_range hi))
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, he ▸ g.mem_range hi⟩, ht n hn he⟩
  · obtain ⟨k, hk, ht⟩ := hc U hu hxu
    obtain ⟨l, hl, hn⟩ := hf.after g hk
    refine ⟨l, hl, fun n ha hln ↦ ?_⟩
    obtain ⟨hno, hng⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨i, hi, he⟩ := g.mem_range_iff.mp hng
    exact he.symm ▸ ht i hi (hn n hno hln i hi he)

end TopologyByExample.Forcing.Internal.Space.Sequence
