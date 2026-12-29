/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.CccCapture
public import TopologyByExample.Forcing.FreeBranches.Chains
public import TopologyByExample.Forcing.FreeBranches.Maps

/-!
# Separating the orders carried by branches

At a rank we store the restriction of the forcing order to all smaller
ordinals. A chain of cofinally many labels from branches for one order
can only be captured by another branch for that order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L L' I W i x y : ZFSet.{u}}

/-- Recover the restriction of an order to the ordinals below the given rank. -/
@[expose] def Prefix (L z : ZFSet.{u}) : Prop :=
  ∀ x ∈ fst z, ∀ y ∈ fst z,
    ZFSet.pair x y ∈ snd (fst (snd z)) ↔ ZFSet.pair x y ∈ L

/-- The indices recording the order at every tag. -/
@[expose] def matching (I L : ZFSet.{u}) := ZFSet.sep (fun i ↦ ∀ z ∈ i, Prefix L z) I

theorem matching_mem (hi : I ∈ V) (hl : L ∈ V) : matching I L ∈ V := by
  refine sep_mem_of_definable ?_ hi
  unfold Prefix
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

/-- If cofinally many ranks agree with another order, then the two orders are equal. -/
theorem order_eq (h : L ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
    (h' : L' ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) (hi : ∀ z ∈ i, Prefix L' z)
    (hz : ∀ γ ∈ aleph1In V, ∃ z ∈ i, γ ∈ fst z ∧ fst z ∈ aleph1In V ∧ Prefix L z) :
    L = L' := by
  have he (a) (ha : a ∈ ZFSet.prod (aleph1In V) (aleph1In V)) : a ∈ L ↔ a ∈ L' := by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨γ, hγ, hxγ, hyγ⟩ := exists_mem_aleph1In_above hx hy
    obtain ⟨z, hzi, hl, hw, hp⟩ := hz γ hγ
    have hx' := mem_aleph1In_trans hw hxγ hl
    have hy' := mem_aleph1In_trans hw hyγ hl
    exact (hp _ hx' _ hy').symm.trans (hi _ hzi _ hx' _ hy')
  exact ZFSet.ext fun a ↦ ⟨fun ha ↦ (he _ (h ha)).mp ha, fun ha ↦ (he _ (h' ha)).mpr ha⟩

variable {M : CTM.{u}} {hI : I ∈ M.carrier} {G K : Set ZFSet.{u}}

local notation "O" => aleph1In M.carrier

/-- Retain capture after restricting to the indices for one order. -/
theorem captures_matching (hg : IsGeneric (prep hI) G) (hr : Ranked I O)
    (hall : ∀ i ∈ I, ∀ γ ∈ O, ∃ z ∈ i, fst z = γ)
    (ho : ∀ i ∈ I, ∃ l, l ⊆ ZFSet.prod O O ∧ ∀ z ∈ i, Prefix l z)
    (hl : L ⊆ ZFSet.prod O O)
    {P : ForcingPoset (M.extend _ hg).carrier} (hp : HasCCC (M.extend _ hg).carrier P)
    (hk : IsGeneric P K) :
    Captures ((M.extend _ hg).extend _ hk).carrier O (matching I L) (trace hI G) := by
  intro Y hY hu hc
  obtain ⟨i, hi, hit⟩ := capture_ccc hg hr hp hk hY (fun γ hγ ↦ by
    obtain ⟨a, ha, -, hy, h⟩ := hu _ hγ
    exact ⟨a, ha, hy, h⟩) hc
  obtain ⟨l, hls, hh⟩ := ho i hi
  refine ⟨i, ZFSet.mem_sep.mpr ⟨hi, ?_⟩, hit⟩
  suffices L = l by rwa [this]
  have H := systems_generic hg
  refine order_eq hl hls hh fun γ hγ ↦ ?_
  obtain ⟨z, hz, hl, hAt, -⟩ := fresh (inc := Set.Subset.rfl) (hI := hI)
    hg hr hi (L := fun _ ↦ True) (by zfdef) (fun δ hδ ↦ by
      obtain ⟨α, hα, h, -⟩ := exists_mem_aleph1In_above hδ hδ
      obtain ⟨z, hz, rfl⟩ := hall i hi α hα
      exact ⟨z, hz, h, trivial⟩) hγ
  obtain ⟨a, ha, hj, hy, hlt⟩ := hu _ (hr _ hi _ hz)
  have h := hit _ ha hy
  rw [(mark_parts (parts (H.records_sub ha)).2.1).2.2] at h
  have hw := (At.parts h H.records_sub).2.1
  have hm := hr _ hi _ hw
  exact ⟨_, hw, mem_aleph1In_trans hm hl (hAt.before h H.coherent hlt), hm,
    (ZFSet.mem_sep.mp hj).2 _ (parts (H.records_sub ha)).2.2.1⟩

end TopologyByExample.Forcing.FreeBranches
