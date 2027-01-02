/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.PromiseGame
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Generic filters follow runs of steps

Below each state of a fusion along definable steps there is a condition which forces that the
generic filter contains the conditions of a run of steps starting from this state. We prove this for
the perfect trees with promises, and for Sacks forcing, whose conditions are the perfect trees with
the empty family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A F L S Z d₀ q x₀ y₀ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {G : Set ZFSet.{u}}

/-- Each condition `r` below `q` has a tree `W` with `B r W`, and stronger conditions have all cones
of this tree. -/
private structure Trees (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (S q : ZFSet.{u}) (B : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  definable : Definable2 V B
  tree : ∀ r, Q.Le r q → ∃ W, B r W
  sacks : ∀ r W, Q.Le r q → B r W → IsSacksTree V W ∧ W ⊆ S
  mono : ∀ r r' W W', Q.Le r q → Q.Le r' r → B r W → B r' W' → W' ⊆ W
  cone : ∀ r W, Q.Le r q → B r W → ∀ u ∈ W, ∃ r', Q.Le r' r ∧ B r' (subtreeAt W u)

private theorem exists_run_aux {Q : ForcingPoset V} {B : ZFSet.{u} → ZFSet.{u} → Prop}
    (hG : IsGeneric Q G) (hR : Definable3 V R) (hL : L ∈ V) (h : Follows V L R x₀ S F A)
    (hB : Trees V Q S q B) (hq : q ∈ G) :
    ∃ s : ℕ → ZFSet.{u}, s 0 = x₀ ∧ ∀ k, R (zfNat k) (s k) (s (k + 1)) ∧
      ∃ C, ZFSet.pair (zfNat k) (ZFSet.pair C (s k)) ∈ A ∧ ∃ r ∈ G, Q.Le r q ∧ ∃ W, B r W ∧
        W ⊆ C := by
  have hN := nodeSets_mem (V := V)
  have hA := h.mem
  have hBd := hB.definable
  have hqP := hG.subset hq
  let P (k : ℕ) (x : ZFSet.{u}) : Prop := ∃ C, ZFSet.pair (zfNat k) (ZFSet.pair C x) ∈ A ∧
    ∃ r ∈ G, Q.Le r q ∧ ∃ W, B r W ∧ W ⊆ C
  have h0 : P 0 x₀ := by
    obtain ⟨C, hC, hSC⟩ := h.start
    obtain ⟨W, hW⟩ := hB.tree q (.refl hqP)
    exact ⟨C, hC, q, hq, .refl hqP, W, hW, fun _ h ↦ hSC ((hB.sacks q W (.refl hqP) hW).2 h)⟩
  have hstep (k : ℕ) (x : ZFSet.{u}) (hx : P k x) : ∃ x', P (k + 1) x' ∧ R (zfNat k) x x' := by
    obtain ⟨C, hC, r, hr, hrq, W, hW, hWC⟩ := hx
    have hxV : x ∈ V := trans hL (h.state hC)
    have hk : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
    have hk' : zfNat.{u} (k + 1) ∈ V := trans omega_mem (zfNat_mem_omega (k + 1))
    obtain ⟨t, ht, ⟨W', -, C', -, x', -, h1, h2, h3, h4⟩, htr⟩ := hG.meets_definable_denseBelow hr
      (Q := fun t ↦ ∃ W ∈ V, ∃ C ∈ V, ∃ x' ∈ L, B t W ∧
        ZFSet.pair (zfNat (k + 1)) (ZFSet.pair C x') ∈ A ∧ R (zfNat k) x x' ∧ W ⊆ C)
      (by zfdef [hBd, hR]) fun t _ htr ↦ by
        have htq := htr.trans hrq
        obtain ⟨W', hW'⟩ := hB.tree t htq
        obtain ⟨hs, hWS⟩ := hB.sacks t W' htq hW'
        obtain ⟨u, hu, C', x', h1, h2, h3⟩ := h.next hC W' hs hWS
          fun _ h ↦ hWC (hB.mono r t W W' hrq htr hW hW' h)
        obtain ⟨t', ht', hBt⟩ := hB.cone t W' htq hW' u hu
        have hpV := trans hA h1
        have hCV : C' ∈ V := by
          have h4 := trans hpV (ZFSet.mem_pair.mpr (.inr rfl))
          have h5 := trans h4 (ZFSet.mem_pair.mpr (.inr rfl))
          have h6 := trans h5 (ZFSet.mem_pair.mpr (.inr rfl))
          exact trans h6 (ZFSet.mem_pair.mpr (.inl rfl))
        exact ⟨t', ht'.mem_left, ht', _, (hB.sacks _ _ (ht'.trans htq) hBt).1.1, C', hCV, x',
          h.state h1, hBt, h1, h2, h3⟩
    exact ⟨x', ⟨C', h2, t, ht, htr.trans hrq, W', h1, h4⟩, h3⟩
  choose nx hnx hnR using hstep
  let s : ∀ k : ℕ, {x // P k x} := fun k ↦
    Nat.rec ⟨x₀, h0⟩ (fun k x ↦ ⟨nx k x.val x.property, hnx k x.val x.property⟩) k
  exact ⟨fun k ↦ (s k).val, rfl, fun k ↦ ⟨hnR k _ (s k).property, (s k).property⟩⟩

/-- **Runs for the perfect trees with promises.** A generic filter which contains a condition of a
fusion along steps contains the conditions of a run of steps. -/
theorem Follows.exists_run (h : Follows V L R x₀ S F A) (hL : States V L Z) (hR : Definable3 V R)
    (hG : IsGeneric (promisePoset V) G) (hq : ZFSet.pair S F ∈ G) :
    ∃ s : ℕ → ZFSet.{u}, s 0 = x₀ ∧ ∀ k, s k ∈ L ∧ R (zfNat k) (s k) (s (k + 1)) ∧
      ∃ T F' y d, s k = code T F' y d ∧ ZFSet.pair T F' ∈ G := by
  have hN := nodeSets_mem (V := V)
  have hFa := families_mem (V := V)
  have hB : Trees V (promisePoset V) S (ZFSet.pair S F) fun r W ↦ ∃ F' ∈ families V,
      r = ZFSet.pair W F' := by
    refine ⟨by zfdef, fun r hr ↦ ?_, fun r W hr hW ↦ ?_, fun r r' W W' _ hr hW hW' ↦ ?_,
      fun r W hr hW u hu ↦ ?_⟩
    · obtain ⟨W, F', rfl⟩ := exists_pair hr.mem_left
      exact ⟨W, F', (parts_mem hr.mem_left).2, rfl⟩
    · obtain ⟨F', -, rfl⟩ := hW
      obtain ⟨h1, -, h2, -⟩ := le_iff.mp hr
      exact ⟨h1.2.1, h2⟩
    · obtain ⟨F', -, rfl⟩ := hW
      obtain ⟨F'', -, rfl⟩ := hW'
      exact (le_iff.mp hr).2.2.1
    · obtain ⟨F', hF', rfl⟩ := hW
      exact ⟨_, cone_le hr.mem_left hu, F', hF', rfl⟩
  obtain ⟨s, hs0, hs⟩ := exists_run_aux hG hR hL.mem h hB hq
  refine ⟨s, hs0, fun k ↦ ?_⟩
  obtain ⟨h1, C, hC, r, hr, hrq, W, ⟨F', -, rfl⟩, hWC⟩ := hs k
  have hsL := h.state hC
  obtain ⟨T, F'', y, d, hd, he⟩ := hL.sub _ hsL
  refine ⟨hsL, h1, T, F'', y, d, he, ?_⟩
  rw [he] at hC hsL
  have hc := hL.cond hsL
  obtain ⟨h2, -, -, h3⟩ := le_iff.mp hrq
  exact hG.upward hr hc (le_iff.mpr ⟨h2, mem_iff.mp hc, fun _ h' ↦ h.tree hC (hWC h'),
    fun W' hW' ht ↦ h.thin hC W' (fun _ h' ↦ hWC (hW' h')) (h3 W' hW' ht)⟩)

/-- **Runs for Sacks forcing.** The tree of a fusion along steps of states with the empty family
forces that the generic filter contains the trees of a run of steps. -/
theorem Follows.exists_run_sacks (h : Follows V L R x₀ S F A) (hL : States V L Z)
    (hR : Definable3 V R) (hG : IsGeneric (sacksPoset V) G) (hq : S ∈ G) :
    ∃ s : ℕ → ZFSet.{u}, s 0 = x₀ ∧ ∀ k, s k ∈ L ∧ R (zfNat k) (s k) (s (k + 1)) ∧
      ∃ T F' y d, s k = code T F' y d ∧ T ∈ G := by
  have hB : Trees V (sacksPoset V) S S fun r W ↦ r = W := by
    refine ⟨by zfdef, fun r _ ↦ ⟨r, rfl⟩, fun r W hr hW ↦ ?_, fun r r' W W' _ hr hW hW' ↦ ?_,
      fun r W hr hW u hu ↦ ?_⟩
    · subst hW
      obtain ⟨h1, -, h2⟩ := sacksPoset_le_iff.mp hr
      exact ⟨h1, h2⟩
    · subst hW hW'
      exact (sacksPoset_le_iff.mp hr).2.2
    · subst hW
      exact ⟨_, sacksSubtree_le (sacksPoset_le_iff.mp hr).1 hu, rfl⟩
  obtain ⟨s, hs0, hs⟩ := exists_run_aux hG hR hL.mem h hB hq
  refine ⟨s, hs0, fun k ↦ ?_⟩
  obtain ⟨h1, C, hC, r, hr, hrq, W, rfl, hWC⟩ := hs k
  have hsL := h.state hC
  obtain ⟨T, F'', y, d, hd, he⟩ := hL.sub _ hsL
  refine ⟨hsL, h1, T, F'', y, d, he, ?_⟩
  rw [he] at hC hsL
  have hT := (mem_iff.mp (hL.cond hsL)).2.1
  exact hG.upward hr (mem_sacksP.mpr hT) (sacksPoset_le_iff.mpr
    ⟨(sacksPoset_le_iff.mp hrq).1, hT, fun _ h' ↦ h.tree hC (hWC h')⟩)

end TopologyByExample.Forcing.PartitionPromise
