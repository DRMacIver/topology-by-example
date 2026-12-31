/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Tests
public import TopologyByExample.Forcing.MeasuredTrees.Guard
public import TopologyByExample.Forcing.MeasuredTrees.Rates.Heavy
import Mathlib.Tactic.Linarith

/-!
# Prefixes in the readings of value tests

The first lists are ordinary tests of small weight. Their probability of
failure tends to zero. The second lists need a separate observation. For
any finite set of columns, the lengths of all prefixes which can occur on
the support are bounded uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.MeasuredQSet Forcing.RandomKept Filter Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool} {e : ℕ} {S : ℕ → ℕ → Prop}

theorem Reads.finite {K : Rows N (measured hV) S} (h : K.Reads p)
    (hp : p ∈ (measured hV).P) (m : ℕ) :
    {a | ∃ t ∈ tree p, K.Decides p t 0 m a}.Finite := by
  classical
  obtain ⟨L, hL⟩ := h 0 m
  let f (t : Str) := if ht : t ∈ tree p ∧ t.length = L then
    (hL t ht.1 ht.2.ge).choose else 0
  have hc := ((mem_measured hV).mp hp).2
  refine ((List.finite_length_eq Bool L).image f).subset ?_
  rintro a ⟨t, ht, ha⟩
  obtain ⟨u, hu, htu, he⟩ := hc.isSplitting.exists_extension ht (Nat.le_add_right _ L)
  have hl : (u.take L).length = L := by rw [List.length_take, he, min_eq_left (by omega)]
  have h' := List.take_prefix L u
  have hs := hc.isSplitting.down _ hu _ h'
  refine ⟨_, hl, ?_⟩
  rw [show f (u.take L) = _ from dite_eq_left (And.intro hs hl)]
  exact ((hL _ hs hl.ge).choose_spec.mono (Set.Subset.refl _) h').unique
    (ha.mono (Set.Subset.refl _) htu) hp hu

theorem Reads.prefix_bound {K : Rows N (measured hV) S} (h : K.Reads p)
    (hp : p ∈ (measured hV).P) (q : ℕ) :
    ∃ L, ∀ m ≤ q, ∀ t ∈ tree p, ∀ a : Test, K.Decides p t 0 m (encode a) →
      ∀ s v, (q,s,v) ∈ a.2 → s.length ≤ L := by
  have hf := (Set.finite_Iic q).biUnion fun m _ ↦ h.finite hp m
  have ht := hf.preimage (encode_injective (α := Test)).injOn
  obtain ⟨L, hL⟩ := ((ht.biUnion fun a _ ↦ a.2.finite_toSet).image
    (fun z : ℕ × Str × ℕ ↦ z.2.1.length)).bddAbove
  exact ⟨L, fun m hm t ht a ha s v hv ↦ hL ⟨(q,s,v), Set.mem_biUnion
    (show a ∈ _ from Set.mem_biUnion hm ⟨t, ht, ha⟩) hv, rfl⟩⟩

/-- The rate constraint of a value row. -/
abbrev AtRate (e m a : ℕ) := ZFSet.pair (zfNat m) (zfNat a) ∈ rate.{u} e

/-- Read the first list of a test code. -/
def prefixes (a : ℕ) : Set Str := {s | ∃ t : Test, encode t = a ∧ s ∈ t.1}

theorem small_atRate {m a : ℕ} (h : AtRate.{u} e m a) :
    ∃ t : Test, encode t = a ∧ Small e m t := by
  obtain ⟨m', t, h, h', hs⟩ := exists_of_mem_rate h
  exact ⟨t, (zfNat_injective h').symm, (zfNat_injective h).symm ▸ hs⟩

variable (K : Rows N (measured hV) (AtRate.{u} e))

theorem light_prefixes (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    {f : ℕ → ZFSet.{u}} (hf : Chosen N (measured hV).P f)
    (hy : ∀ S : Set Str, (Ar (reals N) fun s ↦ s ∈ S) → weight S ≠ ⊤ → Passes y S)
    (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ i in atTop, Low (f i) {t | ∃ m ≥ i, ∃ a : Test, K.Decides (f i) t 0 m (encode a) ∧
      ∃ s ∈ a.1, s = seg y s.length} ε := by
  have ha := h.arithClosed
  have hne := h.nonempty
  obtain ⟨hP, F, hF, he⟩ := hf
  have hsmall (m a) (hs : AtRate.{u} e m a) : weight (prefixes a) ≤ 2⁻¹ ^ m := by
    obtain ⟨t, rfl, ht⟩ := small_atRate hs
    simpa [prefixes, encode_injective.eq_iff] using ht.weight
  obtain ⟨k, hk⟩ := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
    (by norm_num) |>.eventually_lt_const hε).exists
  filter_upwards [K.eventually_mask prefixes hsmall
    (by simp only [prefixes, Set.mem_ofPred_eq]; arith ha) h hp hP
    (R := fun i p ↦ ZFSet.pair i p ∈ F) (fun _ _ ↦ by bdef hne) he hy 1 k] with i hi
  have hc := ((mem_measured hV).mp (hP i)).2
  let D := (slice (K.mask prefixes (f i) 1 i) y)ᶜ
  have hD : Low (f i) D ε := by
    rw [show ε = 1 - (1 - ε) by ring, low_iff hc, show Dᶜ = _ from compl_compl _]
    intro n
    rw [sumAt_slice]
    linarith [hi.2 n, mul_le_mul_of_nonneg_right hk.le hc.pos.le]
  refine low_of_eventually (C := fun _ ↦ D) hc ?_ fun _ ↦ hD
  rintro t _ ⟨m, hm, a, ha, s, hs, hs'⟩
  refine (eventually_ge_atTop s.length).mono fun j hj u hu hju h ↦
    h 0 (by decide) m hm _ (ha.mono (Set.Subset.refl _) hu) s ⟨a, rfl, hs⟩ ?_
  exact hs'.symm ▸ seg_prefix y (hj.trans hju)

end TopologyByExample.MeasuredTrees.Rows
