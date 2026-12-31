/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
import TopologyByExample.Forcing.Tracked.Samples
import TopologyByExample.Forcing.Tracked.Prescriptions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Colouring a punctured space

Colour the points outside the intersection of the basic neighbourhoods of `s`
locally constantly. Each track set eventually gets its own colour near `s`.
Each listed set accumulating at `s` must see every colour there.

Put a sample of the required colour for each request in a distinct clopen annulus.
In annulus `m` honour the sample there and the track colours below `m`. The
closures of the prescribed colour classes are pairwise disjoint there,
so a locally constant extension is available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

open Colour

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K B s C L : ZFSet.{u}}

section

variable {S e x m i j : ZFSet.{u}}

private def marked (C S m i x : ZFSet.{u}) : Prop :=
  x ∈ apply C i ∨ Sample S m i x

private theorem nearby_marked (h : Puncture K B s)
    (hm : Nearby B (marked C S m i) x) :
    Nearby B (fun y ↦ y ∈ apply C i) x ∨ Nearby B (Sample S m i) x := by
  by_cases ht : Nearby B (fun y ↦ y ∈ apply C i) x
  · exact .inl ht
  unfold Nearby at ht
  push Not at ht
  obtain ⟨a, ha, hxa, ht⟩ := ht
  refine .inr fun b hb hxb ↦ ?_
  obtain ⟨d, hd, hxd, hs⟩ := h.refine a ha b hb x hxa hxb
  obtain ⟨y, hy, hmark⟩ := hm d hd hxd
  obtain ⟨hya, hyb⟩ := ZFSet.mem_inter.mp (hs hy)
  exact ⟨y, hyb, hmark.resolve_left (ht y hya)⟩

private theorem no_mix (h : Puncture K B s) (hs : Samples B s e L S)
    (hx : x ∈ K) (hl : ∀ D ∈ L, ∀ y ∈ D, ∃ b ∈ B, y ∈ b ∧ ∀ z ∈ apply C j, z ∉ b)
    (ha : Nearby B (Sample S m i) x) (ht : Nearby B (fun y ↦ y ∈ apply C j) x) : False := by
  obtain ⟨y, _, hy⟩ := ha K h.top hx
  obtain ⟨D, hD, hyD⟩ := hs.source hy
  obtain ⟨b, hb, hyb, hmiss⟩ := hl D hD y hyD
  by_cases hxb : x ∈ b
  · obtain ⟨z, hzb, hz⟩ := ht b hb hxb
    exact hmiss z hz hzb
  obtain ⟨d, hd, hxd, hd'⟩ := h.compl b hb x hx hxb
  obtain ⟨z, hzd, hz⟩ := ha d hd hxd
  exact hd' z hzd ((hs.unique hy hz).2 ▸ hyb)

end

/-- The colouring is locally constant away from the common fibre of `s`, agrees with each
prescribed track colour near `s`, and splits each listed accumulation into all colours. -/
theorem exists_colouring (hK : K ∈ V) (hB : B ∈ V) (hc : IsCountableIn V B)
    (hsub : ∀ b ∈ B, b ⊆ K) (htop : K ∈ B)
    (href : ∀ b ∈ B, ∀ c ∈ B, ∀ x ∈ b, x ∈ c → ∃ d ∈ B, x ∈ d ∧ d ⊆ b ∩ c)
    (hcomp : ∀ b ∈ B, ∀ x ∈ K, x ∉ b → ∃ d ∈ B, x ∈ d ∧ ∀ y ∈ d, y ∉ b)
    (hs : s ∈ K) (hC : C ∈ V)
    (hcsub : ∀ i ∈ ZFSet.omega, ∀ x ∈ apply C i, x ∈ K ∧ ∃ b ∈ B, s ∈ b ∧ x ∉ b)
    (hdis : ∀ x ∈ K, (∃ b ∈ B, s ∈ b ∧ x ∉ b) → ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      (∀ b ∈ B, x ∈ b → ∃ y ∈ apply C i, y ∈ b) →
      (∀ b ∈ B, x ∈ b → ∃ y ∈ apply C j, y ∈ b) → i = j)
    (hL : L ∈ V) (hlc : IsCountableIn V L)
    (hlsub : ∀ D ∈ L, ∀ x ∈ D, x ∈ K ∧ (∃ b ∈ B, s ∈ b ∧ x ∉ b) ∧
      ∀ i ∈ ZFSet.omega, ∃ b ∈ B, x ∈ b ∧ ∀ y ∈ apply C i, y ∉ b) :
    ∃ f ∈ V, ZFSet.IsFunc K ZFSet.omega f ∧
      (∀ x ∈ K, (∃ b ∈ B, s ∈ b ∧ x ∉ b) → ∃ b ∈ B, x ∈ b ∧
        ∀ y ∈ b, apply f y = apply f x) ∧
      (∀ i ∈ ZFSet.omega, ∃ b ∈ B, s ∈ b ∧ ∀ x ∈ apply C i, x ∈ b → apply f x = i) ∧
      (∀ D ∈ L, (∀ b ∈ B, s ∈ b → ∃ y ∈ D, y ∈ b) →
        ∀ b ∈ B, s ∈ b → ∀ i ∈ ZFSet.omega, ∃ y ∈ D, y ∈ b ∧ apply f y = i) := by
  have h : Puncture K B s := ⟨hsub, htop, href, hcomp, hs⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hB omega_mem htop hc
  have he' : Lists B e := by
    refine ⟨hef, fun b hb ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := hes b hb
    exact ⟨n, hn, apply_eq_of_mem (isFunction_of_isFunc hef) he⟩
  obtain ⟨S, hS, htab⟩ := exists_samples hK hB hc h he he' hL hlc
    fun D hD x hx ↦ (hlsub D hD x hx).2.1
  have hu (x) (hx : x ∈ K) (m) (hm : m ∈ ZFSet.omega) (ha : Annulus e s x m) :
      Exclusive B (marked C S) m x := by
    intro i hi j hj hi' hj'
    have hiω := isOrdinal_omega.isTransitive _ hm hi
    have hjω := isOrdinal_omega.isTransitive _ hm hj
    rcases nearby_marked h hi' with ht | hp <;> rcases nearby_marked h hj' with ht' | hp'
    · have ho : Outside B s x := ⟨_, apply_mem_codomain hef hm, ha.1, ha.2.1⟩
      refine hdis x hx ho i hiω j hjω (fun b hb hxb ↦ ?_) (fun b hb hxb ↦ ?_)
      · obtain ⟨y, hy, hyi⟩ := ht b hb hxb
        exact ⟨y, hyi, hy⟩
      · obtain ⟨y, hy, hyj⟩ := ht' b hb hxb
        exact ⟨y, hyj, hy⟩
    · exact (no_mix h htab hx (fun D hd y hy ↦ (hlsub D hd y hy).2.2 i hiω) hp' ht).elim
    · exact (no_mix h htab hx (fun D hd y hy ↦ (hlsub D hd y hy).2.2 j hjω) hp ht').elim
    · obtain ⟨_, _, hy⟩ := hp K htop hx
      obtain ⟨_, _, hz⟩ := hp' K htop hx
      exact (htab.unique hy hz).1
  have hd : Definable3 V (marked C S) := by
    unfold marked Sample
    zfdef
  obtain ⟨f, hf, hff, hloc, hcol⟩ := exists_extension hK h he he' hd hu
  refine ⟨f, hf, hff, hloc, ?_, ?_⟩
  · intro i hi
    obtain ⟨b, hb, hsb, hh⟩ := h.near he' hi
    refine ⟨b, hb, hsb, fun x hx hxb ↦ ?_⟩
    obtain ⟨hxK, ho⟩ := hcsub i hi x hx
    obtain ⟨m, hm, ha⟩ := he'.exists_annulus ho
    exact hcol x hxK m hm ha i (hh x hxb m hm ha) (.inl hx)
  · intro D hD ha b hb hsb i hi
    obtain ⟨x, hx, hxb, m, hm, him, hr, hp⟩ := htab.hit D hD ha b hb hsb i hi
    exact ⟨x, hx, hxb, hcol x (hsub b hb hxb) m hm hr i him (.inr hp)⟩

end TopologyByExample.Forcing.Tracked
