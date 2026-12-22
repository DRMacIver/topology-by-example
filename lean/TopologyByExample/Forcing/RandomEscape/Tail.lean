/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Requirements
public import TopologyByExample.Forcing.RandomEscape.Decide

/-!
# Setting the finitely many remaining bits

Keep a lower-stage condition fixed. At each required coordinate in
the remaining segment, strengthen to decide its first bit. If necessary
change that bit, transporting the answer and preserving every zero
already obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M} {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
  {α γ I U m k w r q : ZFSet.{u}}

theorem Book.transitive (b : Book M) {x y z : ZFSet.{u}} (h : ZFSet.pair x y ∈ b.order)
    (h' : ZFSet.pair y z ∈ b.order) : ZFSet.pair x z ∈ b.order :=
  (b.poset (ZFSet.mem_insert _ _)).le_trans h h'

/-- An answer witnessed below a fixed condition, with zeros up to a cutoff. -/
private def PartialHit (b : Book M) (d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (I α U w m k L : ZFSet.{u}) : Prop :=
  ∃ r ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
    ∃ q ∈ fsDomain M.carrier α, ZFSet.pair q w ∈ b.order ∧ ZFSet.pair q r ∈ b.order ∧
      ∀ i ∈ L, d m i ∈ α → ZFSet.pair q (tag I (d m i) (zfNat 0)) ∈ b.order

private theorem more {L i : ZFSet.{u}}
    (h : Bits b I) (ha : Stage M α) (hg : Stage M γ) (hw : w ∈ fsDomain M.carrier γ)
    (hinv : Invariant b d α U) (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hi : i ∈ ZFSet.omega) (hi' : i ∈ insert k k) (hz : Zeros b I d γ m k w)
    (hprev : PartialHit b d I α U w m k L) : PartialHit b d I α U w m k (insert i L) := by
  obtain ⟨r, hr, hrU, q, hq, hwq, hrq, hold⟩ := hprev
  by_cases hd : d m i ∈ α
  · by_cases hdg : d m i ∈ γ
    · refine ⟨r, hr, hrU, q, hq, hwq, hrq, fun j hj hjd ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact b.transitive hwq (hz _ hi' hdg)
      exact hold j hj hjd
    obtain ⟨v, hv, t, ht, htq, htv⟩ := h.decide ha hd hq
    have htw := b.transitive htq hwq
    have htr := b.transitive htq hrq
    rcases mem_zfNat_two.mp hv with rfl | rfl
    · refine ⟨r, hr, hrU, t, ht, htw, htr, fun j hj hjd ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact htv
      exact b.transitive htq (hold j hj hjd)
    let c : Change M := ⟨b, d m i, ha.sub hd⟩
    obtain ⟨r', hr', hlr⟩ := c.total ha r hr
    obtain ⟨t', ht', hlt⟩ := c.total ha t ht
    refine ⟨r', hr', hinv m hm i hi hd c rfl rfl m hm k hk r hr r' hlr hrU, t', ht',
      c.le hlt (c.fixes_before hg hdg hw) htw, c.le hlt hlr htr, fun j hj hjd ↦ ?_⟩
    by_cases he : d m j = d m i
    · rw [he]
      exact c.le hlt (c.tag_flip h.spec).symm htv
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · exact (he rfl).elim
    exact c.le hlt (c.tag_fixed h.spec (ha.sub hjd) he (mem_zfNat_two.mpr (.inl rfl)))
      (b.transitive htq (hold j hj hjd))
  refine ⟨r, hr, hrU, q, hq, hwq, hrq, fun j hj hjd ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
  · exact (hd hjd).elim
  exact hold j hj hjd

theorem fill_tail (h : Bits b I) (ha : Stage M α) (hg : Stage M γ)
    (hw : w ∈ fsDomain M.carrier γ) (hinv : Invariant b d α U)
    (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) (hz : Zeros b I d γ m k w)
    (hr : r ∈ fsDomain M.carrier α) (hrU : ZFSet.pair (ZFSet.pair m k) r ∈ U)
    (hq : q ∈ fsDomain M.carrier α) (hwq : ZFSet.pair q w ∈ b.order)
    (hrq : ZFSet.pair q r ∈ b.order) :
    ∃ t ∈ fsDomain M.carrier α, ZFSet.pair (ZFSet.pair m k) t ∈ U ∧
      ∃ v ∈ fsDomain M.carrier α, ZFSet.pair v w ∈ b.order ∧ ZFSet.pair v t ∈ b.order ∧
        Zeros b I d α m k v := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  have aux : ∀ j ≤ n + 1, PartialHit b d I α U w m (zfNat n) (zfNat j) := by
    intro j
    induction j with
    | zero =>
      exact fun _ ↦ ⟨r, hr, hrU, q, hq, hwq, hrq, fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
    | succ j ih =>
      intro hj
      exact more h ha hg hw hinv hm hk (zfNat_mem_omega j)
        (show zfNat j ∈ zfNat (n + 1) from zfNat_mem_iff.mpr hj) hz
        (ih (Nat.le_of_succ_le hj))
  exact aux _ le_rfl

end TopologyByExample.Forcing.RandomEscape
