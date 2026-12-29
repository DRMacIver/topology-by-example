/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Centring
public import TopologyByExample.Forcing.FilledTowers.Orbit.Rows
import TopologyByExample.Forcing.Definability.Choice

/-!
# The generic code in the identity factor

For a positive sign the generic acquires a promise against the branch.
For a negative sign no promise in this factor can name that branch:
a coincident point would imply agreement of the changes up to its index
and hence equality of signs. We can therefore choose an arbitrarily late
initial segment outside the finitely many prohibitions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Hechler FSFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {O C R X W G H E p i : ZFSet.{u}}
  {D : Layout.{u}}

/-- All positive choices in the identity factor. -/
def selected (O C E R H : ZFSet.{u}) :=
  ZFSet.sep (fun k ↦ ∃ p ∈ H, Picks O C R (pos E p) ∅ k) ZFSet.omega

theorem selected_mem (ho : O ∈ V) (hc : C ∈ V) (he : E ∈ V) (hr : R ∈ V) (hH : H ∈ V) :
    selected O C E R H ∈ V := by
  have ht := definable_picks ho hc hr
  refine sep_mem_of_definable ?_ omega_mem
  unfold pos pairFst
  zfdef [ht]

theorem Part.not_often (hp : Part C ZFSet.omega p) :
    ¬ Often (Picks O C R p ∅) := by
  obtain ⟨n, hn⟩ := ((hp.2.image pairSnd).preimage zfNat_injective.injOn).bddAbove
  intro h
  obtain ⟨k, hk, hnk, g, _, _, h⟩ := h _ (zfNat_mem_omega n)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  exact (zfNat_mem_iff.mp hnk).not_ge (hn (show m ∈ _ from ⟨_, h, pairSnd_pair _ _⟩))

omit [TransitiveModel V] in
theorem Picks.of_banned (ht : Table O C E) (hw : Order O C E R X W)
    (hH : IsGenericSet V O W H) (hp : p ∈ H) {k}
    (hk : k ∈ selected O C E R H) (hb : Bans O C R X (neg E p) ∅ k) :
    Picks O C R (pos E p) ∅ k := by
  obtain ⟨hk, q, hq, he⟩ := ZFSet.mem_sep.mp hk
  obtain ⟨r, hr, h₁, h₂⟩ := hH.dir _ hp _ hq
  have h₃ := (hw _ (hH.sub hr) _ (hH.sub hp)).mp h₁ _ ht.blocks.empty _ hk
  have h₄ := (hw _ (hH.sub hr) _ (hH.sub hq)).mp h₂ _ ht.blocks.empty _ hk
  exact h₃.2.2 (h₄.1 he) hb

private theorem fresh (ht : Table O C E) (hd : D.Valid O) (hr : D.Rows O C G X)
    (hi : i ∈ O) (hs : ¬ Sign R ∅ i) (hp : p ∈ O) (ho : Often (Branch X ∅ i)) :
    Often fun k ↦ Branch X ∅ i k ∧ ¬ Bans O C R X (neg E p) ∅ k := by
  let r (z k : ZFSet.{u}) :=
    Together O C R ∅ (pairFst z) ∧ Sign R (pairFst z) (pairSnd z) ∧
      Branch X (pairFst z) (pairSnd z) k
  have hn (z) (hz : z ∈ neg E p) : ¬ Often fun k ↦ Branch X ∅ i k ∧ r z k := by
    obtain ⟨g, hg, j, hj, rfl⟩ := ZFSet.mem_prod.mp ((ht.right _ hp).1 hz)
    simp only [r, pairFst_pair, pairSnd_pair]
    intro h
    obtain ⟨_, _, _, _, e, he, -⟩ := h ∅ ZFSet.omega_zero
    have hne : D.point G ∅ i ≠ D.point G g j := by
      intro eq
      obtain ⟨rfl, ha⟩ := (hd.eq_iff ht.blocks ht.blocks.empty hg hi hj).mp eq
      exact hs ((e.sign ht.blocks.empty hg hi ha).mpr he)
    exact hr.disjoint hd ht.blocks.empty hg hi hj hne
      (h.mono fun _ _ e ↦ ⟨e.1, e.2.2.2⟩)
  refine (avoid_finite ho (ht.right _ hp).2 (r := r) hn).mono fun k _ hk ↦ ⟨hk.1, ?_⟩
  rintro ⟨g, -, h, j, -, hj, h'⟩
  exact hk.2 _ hj (by simpa only [r, pairFst_pair, pairSnd_pair] using And.intro h h')

/-- The signs at the identity are precisely the points with only finitely many
selected initial segments. -/
theorem Order.separates (hw : Order O C E R X W) (ht : Table O C E)
    (ho : O = aleph1In V) (hc : C ∈ V) (he : E ∈ V) (hr : R ∈ V) (hx : X ∈ V)
    (hd : D.Valid O) (hd' : D.Inside V) (hG : G ∈ V) (hX : D.Rows O C G X)
    (hH : IsGenericSet V O W H) (hi : i ∈ O) :
    Sign R ∅ i ↔ ¬ Often fun k ↦ k ∈ selected O C E R H ∧ Branch X ∅ i k := by
  have hO : O ∈ V := ho.symm ▸ aleph1In_mem
  have hi' := trans hO hi
  have h0 := ht.blocks.empty
  have ht' := ht.blocks.together R ∅
  constructor
  · intro hs h
    let U := ZFSet.sep (fun p ↦ ZFSet.pair ∅ i ∈ neg E p) O
    have hU : U ∈ V := by
      refine sep_mem_of_definable ?_ hO
      unfold neg pairSnd
      zfdef
    obtain ⟨p, hp, hp'⟩ := hH.meets U hU (by
      intro q hq
      obtain ⟨p, hp, h₁, h₂⟩ := ht.all _ _ (ht.left _ hq) ((ht.right _ hq).insert h0 hi)
      refine ⟨_, ZFSet.mem_sep.mpr ⟨hp, ?_⟩, (hw _ hp _ hq).mpr ?_⟩
      · rw [h₂]; exact ZFSet.mem_insert _ _
      rw [h₁, h₂]
      exact Le.promise _ _ _ _ _ _ _ _)
    exact (ht.left _ (hH.sub hp)).not_often (h.mono fun _ _ e ↦
      Picks.of_banned ht hw hH hp e.1 ⟨_, h0, ht', _, hi, (ZFSet.mem_sep.mp hp').2, hs, e.2⟩)
  intro hn
  by_contra hs
  refine hn fun m hm ↦ ?_
  let U := ZFSet.sep (fun p ↦ ∃ k ∈ ZFSet.omega,
    m ∈ k ∧ Branch X ∅ i k ∧ Picks O C R (pos E p) ∅ k) O
  have hU : U ∈ V := by
    have hm' : m ∈ V := trans omega_mem hm
    have hp := definable_picks hO hc hr
    refine sep_mem_of_definable ?_ hO
    unfold pos pairFst Branch
    zfdef [hp]
  obtain ⟨p, hp, hp'⟩ := hH.meets U hU (by
    intro q hq
    obtain ⟨k, hk, hmk, h₁, h₂⟩ :=
      fresh ht hd hX hi hs hq (hX.often hd' hd hG ho ht.blocks hi) m hm
    obtain ⟨p, hp, h₃, h₄⟩ := ht.all _ _ ((ht.left _ hq).insert h0 hk) (ht.right _ hq)
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hp, _, hk, hmk, h₁, ?_⟩, (hw _ hp _ hq).mpr ?_⟩
    · rw [h₃]
      exact ⟨_, h0, ht', ZFSet.mem_insert _ _⟩
    rw [h₃, h₄]
    exact Le.pick ht.blocks _ h₂)
  obtain ⟨-, k, hk, hmk, h₁, h₂⟩ := ZFSet.mem_sep.mp hp'
  exact ⟨_, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, _, hp, h₂⟩, h₁⟩

end TopologyByExample.Forcing.MixedTower.Orbit
