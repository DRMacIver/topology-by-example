/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Satisfaction.CodedFormulas
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Columns
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Pack

/-!
# Packing a countable function with one distinguished ordinal

Use a surjection from the natural numbers onto the domain. At each
position of the sequence the value is specified by at most one slot.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {m x a b n i κ A f K δ : ZFSet.{u}}

/-- A prescription for the three slots over each natural number. -/
def Write (m κ e f a i v : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair k n) i ∈ m →
    (k = zfNat 0 → v = a) ∧ ∀ j ∈ κ, ZFSet.pair n j ∈ e →
      (k = zfNat 1 → v = j) ∧ ∀ b ∈ κ, ZFSet.pair j b ∈ f → k = zfNat 2 → v = b

variable {e : ZFSet.{u}}

private theorem can_write (hs : Slots m) (ha : a ∈ κ) (hA : A ⊆ κ)
    (he : ZFSet.IsFunc ZFSet.omega A e) (hf : ZFSet.IsFunc A κ f) (hi : i ∈ ZFSet.omega) :
    ∃ v ∈ κ, Write m κ e f a i v := by
  by_cases h : ∃ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair k n) i ∈ m
  · obtain ⟨k, hk, n, hn, hu⟩ := h
    have hj := apply_mem_codomain he hn
    have hb := apply_mem_codomain hf hj
    have hv : ∃ v ∈ κ, (k = zfNat 0 → v = a) ∧ (k = zfNat 1 → v = apply e n) ∧
        (k = zfNat 2 → v = apply f (apply e n)) := by
      by_cases h0 : k = zfNat 0
      · subst k
        exact ⟨_, ha, fun _ ↦ rfl, fun h ↦ (zfNat_ne_of_ne (by decide) h).elim,
          fun h ↦ (zfNat_ne_of_ne (by decide) h).elim⟩
      by_cases h1 : k = zfNat 1
      · subst k
        exact ⟨_, hA hj, fun h ↦ (h0 h).elim, fun _ ↦ rfl,
          fun h ↦ (zfNat_ne_of_ne (by decide) h).elim⟩
      exact ⟨_, hb, fun h ↦ (h0 h).elim, fun h ↦ (h1 h).elim, fun _ ↦ rfl⟩
    obtain ⟨_, hm, h0, h1, h2⟩ := hv
    refine ⟨_, hm, fun l hl r hr h ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hs.2 _ (ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hl, hr⟩) _ hi hu h)
    refine ⟨h0, fun t _ ht ↦ ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc he) ht]
    exact ⟨h1, fun _ _ hb h ↦ (h2 h).trans (apply_eq_of_mem (isFunction_of_isFunc hf) hb)⟩
  exact ⟨_, ha, fun k hk n hn he ↦ (h ⟨k, hk, n, hn, he⟩).elim⟩

/-- An enumeration of the inputs serves to pack a function graph. -/
theorem pack (hm : m ∈ V) (hs : Slots m) (hk : κ ∈ V) (ha : a ∈ κ)
    (hA : A ⊆ κ) (hem : e ∈ V) (he : IsSurjection ZFSet.omega A e)
    (hfm : f ∈ V) (hf : ZFSet.IsFunc A κ f) :
    ∃ x ∈ V, ZFSet.IsFunc ZFSet.omega κ x ∧ Packed m κ x a f := by
  have h0 : zfNat 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have ham := trans hk ha
  have hd : Definable2 V (Write m κ e f a) := by
    unfold Write
    zfdef
  obtain ⟨x, hxm, hx, hw⟩ := exists_selector_of_definable omega_mem hk hd
    (fun _ ↦ can_write hs ha hA he.1 hf)
  have read (k : ℕ) {n v : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
      (h : ∀ i, Write m κ e f a i (apply x i) → ZFSet.pair (ZFSet.pair (zfNat k) n) i ∈ m →
        apply x i = v) : Reads m x k n v := by
    have hj := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hn⟩
    have hi := apply_mem_codomain hs.1 hj
    exact ⟨_, hi, edge hs.1 hj, (h _ (hw _ hi) (edge hs.1 hj)) ▸ edge hx hi⟩
  have read_pair (n) (hn : n ∈ ZFSet.omega) :
      Reads m x 1 n (apply e n) ∧ Reads m x 2 n (apply f (apply e n)) := by
    have hj := apply_mem_codomain he.1 hn
    have hb := apply_mem_codomain hf hj
    refine ⟨read 1 hn (fun _ h hi ↦ ?_), read 2 hn (fun _ h hi ↦ ?_)⟩
    · exact ((h _ (zfNat_mem_omega 1) _ hn hi).2 _ (hA hj) (edge he.1 hn)).1 rfl
    exact ((h _ (zfNat_mem_omega 2) _ hn hi).2 _ (hA hj) (edge he.1 hn)).2 _ hb (edge hf hj) rfl
  refine ⟨x, hxm, hx, read 0 (zfNat_mem_omega 0) (fun _ h hi ↦
    (h _ (zfNat_mem_omega 0) _ (zfNat_mem_omega 0) hi).1 rfl), ?_, ?_⟩
  · intro z hz
    obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨n, hn, hj'⟩ := he.2 _ hj
    refine ⟨_, hA hj, _, hb, rfl, n, hn, ?_⟩
    have hr := read_pair n hn
    rwa [apply_eq_of_mem (isFunction_of_isFunc he.1) hj',
      apply_eq_of_mem (isFunction_of_isFunc hf) hz] at hr
  rintro j _ b _ ⟨n, hn, hj, hb⟩
  have hr := read_pair n hn
  rw [hj.unique hr.1 hs hx, hb.unique hr.2 hs hx]
  exact edge hf (apply_mem_codomain he.1 hn)

/-- Package a countable nonempty graph with any distinguished value. -/
theorem encode (hm : m ∈ V) (hs : Slots m) (hk : κ ∈ V) (ha : a ∈ κ)
    (hA : A ⊆ κ) (ham : A ∈ V) (hc : IsCountableIn V A) (hne : A ≠ ∅)
    (hfm : f ∈ V) (hf : ZFSet.IsFunc A κ f) :
    ∃ x ∈ V, ZFSet.IsFunc ZFSet.omega κ x ∧ Packed m κ x a f := by
  obtain ⟨b, hb⟩ := (ZFSet.eq_empty_or_nonempty A).resolve_left hne
  obtain ⟨_, he, hu⟩ := Columns.lists_of_countable ham hc hb
  exact pack hm hs hk ha hA he hu hfm hf

end TopologyByExample.Forcing.IncidenceTable
