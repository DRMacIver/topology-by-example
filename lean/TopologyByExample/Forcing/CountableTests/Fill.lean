/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Conditions
public import TopologyByExample.Forcing.CountableTests.Bits
import all TopologyByExample.Forcing.CohenSymmetry.Density

/-!
# Copying a reference pattern with a gap

A fresh twin permits copying the reference pattern whenever its root
bits are already present. One can simultaneously prescribe zeros on
the twin's own coordinate above the last bit position of the pattern.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D F J R S a p q k n : ZFSet.{u}}

/-- All bits on the root of p are present in q. -/
def RootBits (R p q : ZFSet.{u}) : Prop :=
  ∀ x ∈ R, ∀ m b, Bit p x m b → Bit q x m b

/-- A twin outside the support of q whose petal is also disjoint from it. -/
theorem fresh (h : Twins M D F J R S) (hq : q ∈ (CohenSymmetry.Add M).P) :
    ∃ i ∈ J, i ∉ dom (dom q) ∧ ∀ y ∈ dom (dom q), y ∈ support (row F D i) → y ∈ R := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hf := finite_domain (finite_domain (finite_bits hk hq))
  obtain ⟨γ, hγ, hbound⟩ := finite_bound (M := M) hf (by
    intro x hx
    obtain ⟨m, hm⟩ := mem_dom.mp hx
    obtain ⟨b, hb⟩ := mem_dom.mp hm
    exact (bit_bounds hk hq hb).1.1)
  obtain ⟨i, hi, hγi, hi'⟩ := h.fresh hf hγ
  refine ⟨i, hi, fun h' ↦ ?_, hi'⟩
  exact ZFSet.mem_irrefl i ((isOrdinal_aleph2In.mem (h.large.sub hi)).isTransitive _ hγi
    (hbound i h'))

/-- Extend q to realise the pattern and a gap at a fresh twin. -/
theorem fill (h : Twins M D F J R S) (ha : a ∈ J) (hp : p ∈ (CohenSymmetry.Add M).P)
    (hq : q ∈ (CohenSymmetry.Add M).P) (hr : RootBits R p q)
    (hk : ∀ i m b, Bit p i m b → m ∈ k) (hn : n ∈ ZFSet.omega) :
    ∃ r ∈ (CohenSymmetry.Add M).P, (CohenSymmetry.Add M).Le r q ∧ ∃ i ∈ J,
      Copies (Link S a i) p r ∧ ∀ m ∈ n, m ∉ k → Bit r i m (zfNat 0) := by
  have hκ : aleph2In M ∈ M := aleph2In_mem
  obtain ⟨i, hi, hfree, hpetal⟩ := fresh h hq
  let U : Set ZFSet.{u} := {m | m ∈ n ∧ m ∉ k}
  have hu : U.Finite := (finite_integer hn).subset fun _ hx ↦ hx.1
  have h0 : zfNat.{u} 0 ∈ zfNat 2 := zfNat_mem_iff.mpr (by decide)
  obtain ⟨s, hs, hsq, hbit⟩ := assign hκ hq (h.large.sub hi) h0 hu
    (fun _ hm ↦ isOrdinal_omega.isTransitive.mem_trans hm.1 hn)
    (fun m _ b hb ↦ hfree (mem_dom.mpr ⟨m, mem_dom.mpr ⟨b, hb⟩⟩))
  have ht := h.transport _ ha _ hi
  have hag : Agree (Link S a i) p s := by
    intro x y hxy m u v hp' hs'
    rcases (hbit _ _ _).mp hs' with hq' | ⟨_, hu, _⟩
    · have hy := hpetal y (mem_dom.mpr ⟨m, mem_dom.mpr ⟨v, hq'⟩⟩)
        (h.supported a ha i hi _ _ hxy).2
      have he := ht.left hxy (h.fixed a ha i hi y hy)
      subst x
      exact bit_unique hκ hq (hr _ hy _ _ hp') hq'
    exact (hu.2 (hk _ _ _ hp')).elim
  obtain ⟨r, hr', hrs, hc⟩ := ht.copy hκ hp hs hag
  refine ⟨r, hr', hrs.trans hsq, i, hi, hc, fun m hm hmk ↦ ?_⟩
  exact ((cohenPoset_le_iff hκ).mp hrs).2.2
    ((hbit i m (zfNat 0)).mpr (.inr ⟨rfl, ⟨hm, hmk⟩, rfl⟩))

end TopologyByExample.Forcing.PropertyDCohen
