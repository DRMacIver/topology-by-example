/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Order
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Directed unions in the labelling order

The union of a countable directed family of conditions extends each one.
To see where an index copies its old segment from, it suffices to look
at a single extension in the family where the index is already active.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I D p q i : ZFSet.{u}} {hI : I ∈ V}

theorem prep_sub (h : (prep hI).Le q p) : p ⊆ q := (prep_le.mp h).2.2.1

/-- A directed family of systems in the preparation. -/
structure Systems (hI : I ∈ V) (D : ZFSet.{u}) : Prop where
  /-- All members are conditions. -/
  sub : D ⊆ (prep hI).P
  /-- Two members have a common extension in the family. -/
  directed : ∀ p ∈ D, ∀ q ∈ D, ∃ r ∈ D, (prep hI).Le r p ∧ (prep hI).Le r q

namespace Systems

variable (h : Systems hI D)
include h

theorem records_sub : ZFSet.sUnion D ⊆ records I (aleph1In V) := by
  intro a ha
  obtain ⟨p, hp, ha⟩ := ZFSet.mem_sUnion.mp ha
  exact (mem_prep.mp (h.sub hp)).2.1 ha

theorem coherent : Coherent (ZFSet.sUnion D) := by
  intro a ha b hb
  obtain ⟨p, hp, ha⟩ := ZFSet.mem_sUnion.mp ha
  obtain ⟨q, hq, hb⟩ := ZFSet.mem_sUnion.mp hb
  obtain ⟨r, hr, hp', hq'⟩ := h.directed p hp q hq
  have h₀ := (mem_prep.mp (h.sub hr)).2.2.2 a (prep_sub hp' ha) b (prep_sub hq' hb)
  refine ⟨h₀.1, fun e ↦ ⟨(h₀.2 e).1, fun c hc he hl ↦ ?_⟩⟩
  obtain ⟨t, ht, hc⟩ := ZFSet.mem_sUnion.mp hc
  obtain ⟨s, hs, hr', ht'⟩ := h.directed r hr t ht
  have hh := (mem_prep.mp (h.sub hs)).2.2.2 a (prep_sub (hr'.trans hp') ha)
    b (prep_sub (hr'.trans hq') hb)
  exact ZFSet.mem_sUnion.mpr ⟨s, hs, (hh.2 e).2 c (prep_sub ht' hc) he hl⟩

theorem extends_union (hp : p ∈ D) : Extends I (ZFSet.sUnion D) p := by
  refine ⟨fun _ ha ↦ ZFSet.mem_sUnion.mpr ⟨_, hp, ha⟩, fun i hi ↦ ?_⟩
  by_cases ha : Active (ZFSet.sUnion D) i
  · obtain ⟨a, ha, he⟩ := ha
    obtain ⟨t, ht, ha⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨q, hq, hpq, htq⟩ := h.directed p hp t ht
    have ia : Active q i := ⟨_, prep_sub htq ha, he⟩
    obtain ⟨j, hj, hj', hcopy⟩ := (prep_le.mp hpq).2.2.2 i hi
    refine ⟨j, hj, hj', fun b hb hb' ho ↦ hcopy _ ?_ hb' ho⟩
    obtain ⟨u, hu, hb⟩ := ZFSet.mem_sUnion.mp hb
    obtain ⟨r, -, hqr, hur⟩ := h.directed q hq u hu
    rw [(parts ((mem_prep.mp (h.sub hu)).2.1 hb)).2.2.2, hb']
    apply (prep_le.mp hqr).2.2.keep hi ia _ (ho.mono (prep_sub hpq))
    rw [← hb', ← (parts ((mem_prep.mp (h.sub hu)).2.1 hb)).2.2.2]
    exact prep_sub hur hb
  exact ⟨i, hi, fun _ ↦ rfl, fun _ hb he ↦ (ha ⟨_, hb, he⟩).elim⟩

theorem mem (hm : D ∈ V) (hc : IsCountableIn V D) :
    ZFSet.sUnion D ∈ (prep hI).P :=
  mem_prep.mpr ⟨sUnion_mem hm, h.records_sub,
    isCountableIn_sUnion_of_isCountableIn hm hc fun _ hp ↦ (mem_prep.mp (h.sub hp)).2.2.1,
    h.coherent⟩

theorem le (hm : D ∈ V) (hc : IsCountableIn V D) (hp : p ∈ D) :
    (prep hI).Le (ZFSet.sUnion D) p :=
  prep_le.mpr ⟨h.mem hm hc, h.sub hp, h.extends_union hp⟩

end Systems

/-- The preparation is countably closed. -/
theorem closed (hI : I ∈ V) : IsCountablyClosedIn V (prep hI) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hfun hd
  have hle {i j : ℕ} (hij : i ≤ j) :
      (prep hI).Le (apply f (zfNat j)) (apply f (zfNat i)) := by
    induction j, hij using Nat.le_induction with
    | base => exact (prep hI).le_refl _ (hd i).mem_right
    | succ j _ ih => exact (hd j).trans ih
  have hm {a} (ha : a ∈ ran f) : ∃ i : ℕ, apply f (zfNat i) = a := by
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfun.1 hi)).1
    exact ⟨m, apply_eq_of_mem (isFunction_of_isFunc hfun) hi⟩
  have hr (n : ℕ) : apply f (zfNat n) ∈ ran f :=
    mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hfun (zfNat_mem_omega n)⟩
  have h : Systems hI (ran f) := by
    refine ⟨fun a ha ↦ ?_, fun a ha b hb ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := hm ha
      exact (hd i).mem_right
    obtain ⟨i, rfl⟩ := hm ha
    obtain ⟨j, rfl⟩ := hm hb
    exact ⟨_, hr (max i j), hle (le_max_left _ _), hle (le_max_right _ _)⟩
  have hc := hasInjectionIn_ran_of_func omega_mem hf hfun
  exact ⟨_, h.mem (ran_mem hf) hc, fun n ↦ h.le (ran_mem hf) hc (hr n)⟩

end TopologyByExample.Forcing.FreeBranches
