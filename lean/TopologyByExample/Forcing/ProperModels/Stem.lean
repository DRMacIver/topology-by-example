/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Bounded
public import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomTreeIteration.Copy

/-!
# Finite sequences together with sets of natural numbers

A pair of natural numbers is not a natural number. So the union of a finite sequence `s` of natural
numbers and a set `Y` of natural numbers determines `s` and `Y`. We call `s` the stem of the union.
A poset of such unions, in which conditions with the same stem are compatible, satisfies the
countable chain condition and is therefore proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CanjarIteration

variable {s t x y z : ZFSet.{u}}

/-- A pair is not a natural number. -/
theorem pair_notMem_omega {a b : ZFSet.{u}} : ZFSet.pair a b ∉ ZFSet.omega.{u} := by
  intro h
  obtain ⟨n, hn⟩ := mem_omega_iff.mp h
  have h1 : ({a} : ZFSet.{u}) ∈ zfNat.{u} n := hn ▸ ZFSet.mem_pair.mpr (.inl rfl)
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat.{u} n := by
    rcases n with _ | n
    exacts [(ZFSet.notMem_empty _ h1).elim, zfNat_mem_iff.mpr (Nat.succ_pos n)]
  rcases ZFSet.mem_pair.mp (hn ▸ h0) with h | h
  · exact ZFSet.notMem_empty a (h ▸ ZFSet.mem_singleton.mpr rfl)
  · exact ZFSet.notMem_empty a (h ▸ ZFSet.mem_pair.mpr (.inl rfl))

/-- The set `x` consists of the finite sequence `s` and of natural numbers. -/
def HasStem (s x : ZFSet.{u}) : Prop := s ⊆ x ∧ ∀ z ∈ x, z ∈ s ∨ z ∈ ZFSet.omega.{u}

/-- The elements of a finite sequence are not natural numbers. -/
theorem notMem_omega_of_mem (hs : s ∈ finSeqs ZFSet.omega.{u}) (hz : z ∈ s) :
    z ∉ ZFSet.omega.{u} := by
  obtain ⟨n, -, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨i, -, k, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact pair_notMem_omega

/-- The pairs in `x` are the elements of the stem. -/
theorem HasStem.pair_mem_iff {a b : ZFSet.{u}} (h : HasStem s x) :
    ZFSet.pair a b ∈ x ↔ ZFSet.pair a b ∈ s :=
  ⟨fun hz ↦ (h.2 _ hz).resolve_right pair_notMem_omega, fun hz ↦ h.1 hz⟩

/-- A finite sequence is contained in `x` when it is contained in the stem. -/
theorem HasStem.subset_iff (h : HasStem s x) (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    t ⊆ x ↔ t ⊆ s :=
  ⟨fun hx _ hz ↦ (h.2 _ (hx hz)).resolve_right (notMem_omega_of_mem ht hz), fun hs ↦ hs.trans h.1⟩

/-- The stem is unique. -/
theorem HasStem.unique (hs : s ∈ finSeqs ZFSet.omega.{u}) (ht : t ∈ finSeqs ZFSet.omega.{u})
    (h : HasStem s x) (h' : HasStem t x) : s = t :=
  ZFSet.ext fun _ ↦ ⟨fun hz ↦ (h'.subset_iff hs).mp h.1 hz, fun hz ↦ (h.subset_iff ht).mp h'.1 hz⟩

/-- The union of a sequence and a set of natural numbers has this sequence as its stem. -/
theorem hasStem_union {Y : ZFSet.{u}} (hY : Y ⊆ ZFSet.omega) : HasStem s (s ∪ Y) :=
  ⟨fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz), fun _ hz ↦ (ZFSet.mem_union.mp hz).imp_right (hY ·)⟩

/-- The union of a sequence and a set of natural numbers is a subset of `base`. -/
theorem union_subset_base {Y : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hY : Y ⊆ ZFSet.omega) : s ∪ Y ⊆ base := by
  intro z hz
  rcases ZFSet.mem_union.mp hz with hz | hz
  · obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.mem_union.mpr (.inl
      (ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hk⟩))
  · exact ZFSet.mem_union.mpr (.inr (hY hz))

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A poset satisfies the countable chain condition if its conditions have stems and conditions with
the same stem are compatible. -/
theorem hasCCC_of_stems {Q : ForcingPoset V}
    (hs : ∀ x ∈ Q.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, HasStem s x)
    (h : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ x ∈ Q.P, ∀ y ∈ Q.P, HasStem s x → HasStem s y →
      ∃ r ∈ Q.P, Q.Le r x ∧ Q.Le r y) : HasCCC V Q := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_finSeqs_omega (M := V)
  have hP := Q.P_mem
  let c := ZFSet.pairSep (fun x n ↦ ∃ s ∈ finSeqs ZFSet.omega.{u}, HasStem s x ∧
    ZFSet.pair s n ∈ J) Q.P ZFSet.omega
  have hcm {x n : ZFSet.{u}} : ZFSet.pair x n ∈ c ↔ x ∈ Q.P ∧ n ∈ ZFSet.omega.{u} ∧
      ∃ s ∈ finSeqs ZFSet.omega.{u}, HasStem s x ∧ ZFSet.pair s n ∈ J :=
    Filling.pair_mem_pairSep
  have hc : c ∈ V := pairSep_mem (by
    unfold Definable2 HasStem
    definable_terms) hP omega_mem
  refine Narrow.hasCCC_of_colouring hc ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩ fun x _ y _ n hx hy ↦ ?_
  · obtain ⟨x, hx, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  · obtain ⟨s, hsF, hsx⟩ := hs x hx
    obtain ⟨n, hn, hu⟩ := hJi.1.2 s hsF
    refine ⟨n, hcm.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hJi.1.1 hn)).2, s, hsF, hsx, hn⟩,
      fun m hm ↦ ?_⟩
    obtain ⟨-, -, t, ht, htx, htm⟩ := hcm.mp hm
    exact hu m (HasStem.unique ht hsF htx hsx ▸ htm)
  · obtain ⟨hxP, hn, s, hsF, hsx, hsn⟩ := hcm.mp hx
    obtain ⟨hyP, -, t, htF, hty, htn⟩ := hcm.mp hy
    obtain rfl := hJi.2 s hsF t htF n hn hsn htn
    exact h s hsF x hxP y hyP hsx hty

/-- The generic filter as a set in the extension, with its defining properties. -/
theorem genericSet_spec {N : CTM.{u}} {Q : ForcingPoset N.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) : genericSet Q H ∈ (N.extend Q hH).carrier ∧ genericSet Q H ⊆ Q.P ∧
      (∀ ξ ∈ genericSet Q H, ∀ η ∈ genericSet Q H, ∃ ζ ∈ genericSet Q H,
        ZFSet.pair ζ ξ ∈ Q.le ∧ ZFSet.pair ζ η ∈ Q.le) ∧
      ∀ D ∈ N.carrier, (∀ ξ ∈ Q.P, ∃ η ∈ D, η ∈ Q.P ∧ ZFSet.pair η ξ ∈ Q.le) →
        ∃ ξ ∈ genericSet Q H, ξ ∈ D := by
  have hm {p : ZFSet.{u}} : p ∈ genericSet Q H ↔ p ∈ H := mem_genericSet hH.subset
  refine ⟨genericSet_mem_genericExtension Q hH.toIsFilter, ZFSet.sep_subset, fun ξ hξ η hη ↦ ?_,
    fun D hD hd ↦ ?_⟩
  · obtain ⟨ζ, hζ, h1, h2⟩ := hH.directed (hm.mp hξ) (hm.mp hη)
    exact ⟨ζ, hm.mpr hζ, h1, h2⟩
  · obtain ⟨ξ, hξ, h⟩ := hH.meets_dense D hD fun ξ hξ ↦ by
      obtain ⟨η, h1, -, h2⟩ := hd ξ hξ
      exact ⟨η, h1, h2⟩
    exact ⟨ξ, hm.mpr hξ, h⟩

end TopologyByExample.Forcing.ProperIteration
