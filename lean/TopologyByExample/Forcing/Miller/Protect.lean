/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset

/-!
# The split protected above a bounded prefix

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {R T t u v n m : ZFSet.{u}}

/-- A bounded graph has length at most n and all values strictly below n. -/
def MillerBounded (n t : ZFSet.{u}) : Prop :=
  ∀ x ∈ t, ∃ i ∈ n, ∃ k ∈ n, x = ZFSet.pair i k

/-- The first splitting node extending t. -/
def MillerFirstSplit (T t u : ZFSet.{u}) : Prop :=
  t ⊆ u ∧ u ∈ T ∧ MillerSplit T u ∧ ∀ v ∈ T, t ⊆ v → v ⊆ u ∨ u ⊆ v

/-- A splitting node protected by a bounded prefix at level n. -/
def MillerProtected (n T u : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, MillerBounded n t ∧ MillerFirstSplit T t u

theorem MillerBounded.mono (h : MillerBounded m t) (hmn : m ⊆ n) : MillerBounded n t := by
  intro x hx
  obtain ⟨i, hi, k, hk, he⟩ := h x hx
  exact ⟨i, hmn hi, k, hmn hk, he⟩

theorem MillerBounded.subset (h : MillerBounded n t) (hu : u ⊆ t) : MillerBounded n u :=
  fun x hx ↦ h x (hu hx)

theorem MillerBounded.dom_subset (h : MillerBounded n t) : dom t ⊆ n := by
  intro i hi
  obtain ⟨k, hk⟩ := mem_dom.mp hi
  obtain ⟨j, hj, l, -, he⟩ := h _ hk
  exact (ZFSet.pair_inj.mp he).1.symm ▸ hj

theorem MillerBounded.snoc_index {k : ZFSet.{u}} (h : MillerBounded n (snoc t k)) : k ∈ n := by
  obtain ⟨_, -, l, hl, he⟩ := h _ (mem_snoc.mpr (.inl rfl))
  exact (ZFSet.pair_inj.mp he).2.symm ▸ hl

theorem MillerFirstSplit.stem (h : MillerFirstSplit T t u) :
    IsMillerStem (millerSubtree T t) u := by
  obtain ⟨htu, hu, hsp, hc⟩ := h
  refine ⟨ZFSet.mem_sep.mpr ⟨hu, .inr htu⟩, ?_, hsp.subtree htu⟩
  intro v hv
  obtain ⟨hv, hvt | htv⟩ := ZFSet.mem_sep.mp hv
  · exact .inl fun _ hx ↦ htu (hvt hx)
  exact hc v hv htv

theorem IsMillerTree.firstSplit (h : IsMillerTree M T) (ht : t ∈ T) :
    ∃ u, MillerFirstSplit T t u := by
  have hs := h.subtree ht
  obtain ⟨u, hu⟩ := hs.exists_stem
  have hm : t ∈ millerSubtree T t := ZFSet.mem_sep.mpr ⟨ht, .inl fun _ hx ↦ hx⟩
  exact ⟨u, hu.2.2.above_trunk hs.2.1 hu.1 hm (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2),
    (ZFSet.mem_sep.mp hu.1).1, hu.2.2.mono ZFSet.sep_subset,
    fun _ hv htv ↦ hu.2.1 _ (ZFSet.mem_sep.mpr ⟨hv, .inr htv⟩)⟩

omit [TransitiveModel M]

theorem MillerSplit.mem (h : MillerSplit T u) (hT : IsMillerTree M T)
    (hu : u ∈ finSeqs ZFSet.omega) : u ∈ T := by
  obtain ⟨k, -, -, hk⟩ := h _ ZFSet.omega_zero
  exact hT.prefix_mem hk hu (subset_snoc _ _)

theorem MillerFirstSplit.unique (h : MillerFirstSplit T t u) (hT : IsMillerTree M T)
    (h' : MillerFirstSplit T t v) : u = v :=
  h.stem.unique (fun _ hx ↦ hT.2.1 (ZFSet.mem_sep.mp hx).1) h'.stem

theorem MillerFirstSplit.persist (h : MillerFirstSplit T t u)
    (hR : IsMillerTree M R) (hT : IsMillerTree M T) (hs : R ⊆ T)
    (hsp : MillerSplit R u) : MillerFirstSplit R t u :=
  ⟨h.1, hsp.mem hR (hT.2.1 h.2.1), hsp, fun v hv ↦ h.2.2.2 v (hs hv)⟩

theorem MillerProtected.mem (h : MillerProtected n T u) : u ∈ T := by
  obtain ⟨_, -, -, hu⟩ := h
  exact hu.2.1

theorem MillerProtected.split (h : MillerProtected n T u) : MillerSplit T u := by
  obtain ⟨_, -, -, hu⟩ := h
  exact hu.2.2.1

theorem MillerProtected.mono (h : MillerProtected m T u) (hmn : m ⊆ n) :
    MillerProtected n T u := by
  obtain ⟨t, ht, hb, hu⟩ := h
  exact ⟨t, ht, hb.mono hmn, hu⟩

theorem MillerProtected.persist (h : MillerProtected n T u)
    (hR : IsMillerTree M R) (hT : IsMillerTree M T) (hs : R ⊆ T)
    (hsp : MillerSplit R u) : MillerProtected n R u := by
  obtain ⟨t, ht, hb, hu⟩ := h
  have hr := hu.persist hR hT hs hsp
  exact ⟨t, hR.prefix_mem hr.2.1 (hT.2.1 ht) hu.1, hb, hr⟩

theorem MillerBounded.protected (h : MillerBounded n u) (hu : u ∈ T)
    (hsp : MillerSplit T u) : MillerProtected n T u :=
  ⟨u, hu, h, fun _ hx ↦ hx, hu, hsp, fun _ _ hs ↦ .inr hs⟩

/-- Any split strictly before a protected split must occur before
the bounded prefix witnessing protection. -/
theorem MillerProtected.earlier (h : MillerProtected n T u) (hT : IsMillerTree M T)
    (hv : v ∈ T) (hsp : MillerSplit T v) (hvu : v ⊆ u) (hne : v ≠ u) :
    ∃ t ∈ T, MillerBounded n t ∧ v ⊆ t ∧ v ≠ t ∧ t ⊆ u := by
  obtain ⟨t, ht, hb, hu⟩ := h
  have hn : ¬ t ⊆ v := by
    intro htv
    have he : MillerFirstSplit T t v := ⟨htv, hv, hsp, ?_⟩
    · exact hne (he.unique hT hu)
    intro w hw htw
    rcases hu.2.2.2 w hw htw with hwu | huw
    · exact finSeqs_prefix_linear (hT.2.1 hw) (hT.2.1 hv) (hT.2.1 hu.2.1) hwu hvu
    exact .inr fun _ hx ↦ huw (hvu hx)
  exact ⟨t, ht, hb, (finSeqs_prefix_linear (hT.2.1 hv) (hT.2.1 ht)
    (hT.2.1 hu.2.1) hvu hu.1).resolve_right hn, fun he ↦ hn (he ▸ fun _ hx ↦ hx), hu.1⟩

end TopologyByExample.Forcing
