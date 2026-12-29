/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Family
public import TopologyByExample.Forcing.Diagonal.Representation
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A diagonal automorphism of the subsets of the integers modulo finite sets

On row `n` use a generic translated by flipping bit `n`. This involution fixes
all old sets modulo finite sets, and complements the real recording the flips.
Any map representing it must therefore move almost every integer. The reals
fixed by such a map modulo finite sets are meagre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Diagonal

open TransitiveModel

/-- Suppose changing just the `n`-th bit of one real acts on the forcing, and each
condition is fixed by all sufficiently late changes. If the old Cantor reals remain
nonmeagre, the extension has a nontrivial automorphism of the quotient. -/
theorem nontrivialAutomorphismIn {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} {A d : ZFSet.{u}} (hG : IsGeneric P G)
    (hA : Orbit.Action P ZFSet.omega A)
    (hfix : ∀ p ∈ P.P, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
      apply (apply A {n}) p = p)
    (hL : ∀ ℱ ∈ (M.extend P hG).carrier, IsCountableIn (M.extend P hG).carrier ℱ →
      (∀ T ∈ ℱ, IsNowhereDenseTree T) →
      ∃ x ∈ cantorRealsIn M.carrier, ∀ T ∈ ℱ, ¬ InTreeBody x T)
    (hd : d ∈ M.carrier)
    (hflip : ∀ n ∈ ZFSet.omega, (∃ p ∈ G, p ∈ apply d n) ↔
      ¬ ∃ p ∈ Orbit.move P A {n} G, p ∈ apply d n) :
    NontrivialAutomorphismIn (M.extend P hG).carrier := by
  obtain ⟨F, f⟩ := exists_lift hA hG
  refine ⟨F, f.mem, f.func, f.lifts hA hfix, fun g hg hgf hmap ↦ ?_⟩
  have h := f.moves hA hfix hgf hmap hd hflip
  obtain ⟨ℱ, hℱ, hc, hnd, hall⟩ := family hg hgf h
  obtain ⟨x, hx, hx'⟩ := hL ℱ hℱ hc hnd
  let y := ZFSet.sep (fun n ↦ ZFSet.pair n (zfNat 1) ∈ x) ZFSet.omega
  have hxm := (mem_cantorRealsIn.mp hx).1
  have h1 : zfNat.{u} 1 ∈ M.carrier := zfNat_mem 1
  have hy : y ∈ M.carrier := sep_mem_of_definable (by zfdef) omega_mem
  obtain ⟨k, hk, hfix'⟩ := f.fixes_ground hA hfix hgf hmap hy
  refine hx' _ (hall k hk) (in_body hx hgf fun n hn hkn ↦ ?_)
  have he := hfix' n hn hkn
  unfold y at he
  rwa [ZFSet.mem_sep, and_iff_right hn, ZFSet.mem_sep,
    and_iff_right (apply_mem_codomain hgf hn)] at he

assert_standard_axioms nontrivialAutomorphismIn

end TopologyByExample.Forcing.Diagonal
