/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Uniform

/-!
# Local inspections at a second countable level

At each node we check either a smallness test for the positives or
survival on the intersection with a promise cone. Fullness is recovered
by prolonging an arbitrary node to this level.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {K L h Y Z θ γ : ZFSet.{u}}
variable {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A ticket is protected on the cone through t against the entries in q
and the reserved set Y. -/
def Check (Y : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) (x t q : ZFSet.{u}) : Prop :=
  (x ∈ D.X ∧ P t q) ∨ ∃ b ∈ D.T, ∃ u ∈ D.U, ∃ f ∈ D.families, ∃ a ∈ D.toScheme.sets,
    x = D.ticket b u f a ∧ D.toScheme.Legal u f ∧ ∀ r ∈ D.T, t ⊆ r → b ⊆ r →
      ∃ d ∈ D.T, r ⊆ d ∧ ∃ z ∈ D.toScheme.sets, ZFSet.pair d z ∈ f ∧
        Avoid a q z ∧ Avoid a Y z

/-- Each check is internal given the local test on positives. -/
theorem check_def (hy : Y ∈ V) (hp : Definable2 V P) : Definable3 V (D.Check Y P) := by
  have hx := D.points
  have hs := D.toScheme.sets_mem
  have ht := D.tree
  have hv := D.supports
  have hf := D.families_mem
  have hg := D.data
  have hm := D.tests
  have ha : Definable3 V Avoid := by unfold Avoid; zfdef
  have hle : Definable2 V D.toScheme.Legal := by unfold Scheme.Legal; zfdef
  unfold Check ticket Scheme.promise
  zfdef [hp, ha, hle]

/-- A successful positive inspection. -/
theorem check_pos (hx : x ∈ D.X) (hc : D.Check Y P x t q) : P t q := by
  rcases hc with ⟨-, h⟩ | ⟨_, -, _, -, _, -, _, -, rfl, -⟩
  · exact h
  exact (D.ticket_not_point hx).elim

/-- A ticket inspected at one node is live on the corresponding cone. -/
theorem check_ticket (hc : D.Check Y P (D.ticket b u f a) t q) :
    ∀ r ∈ D.T, t ⊆ r → b ⊆ r → ∃ d ∈ D.T, r ⊆ d ∧ ∃ z ∈ D.toScheme.sets,
      ZFSet.pair d z ∈ f ∧ Avoid a q z ∧ Avoid a Y z := by
  rcases hc with ⟨h, -⟩ | ⟨w, -, v, -, g, -, c, -, he, -, h⟩
  · exact (D.ticket_not_point h).elim
  obtain ⟨h₀, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2
  obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp h₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
  exact h

/-- A reading node can always be compared with one at the given height. -/
theorem compare_level (ht : IsBinarySouslinTreeIn V D.T) (hγ : γ ∈ aleph1In V)
    (hr : r ∈ D.T) : ∃ t ∈ level D.T γ, ∃ y ∈ D.T, r ⊆ y ∧ t ⊆ y := by
  rcases (isOrdinal_aleph1In.mem hγ).mem_trichotomous
    (isOrdinal_aleph1In.mem (ht.isOrdinal_dom hr)) with h | h | h
  · obtain ⟨t, h', hs, hd⟩ := PartitionForcing.exists_restriction ht hr h
    exact ⟨_, ZFSet.mem_sep.mpr ⟨h', hd⟩, _, hr, fun _ h ↦ h, hs⟩
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨hr, h.symm⟩, _, hr, fun _ h ↦ h, fun _ h ↦ h⟩
  obtain ⟨y, hy, hd, hs⟩ := ht.2.2.2.2.1 r hr γ hγ ((isOrdinal_aleph1In.mem hγ).isTransitive _ h)
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hy, hd⟩, _, hy, hs, fun _ h ↦ h⟩

/-- The ticket test holds on the whole limit, including the reserved entries. -/
theorem live_limit {U : ZFSet.{u}} (ht : IsBinarySouslinTreeIn V D.T)
    (hγ : γ ∈ aleph1In V) (hg : Guarded U (level D.T γ) (D.Check Y P) z)
    (hx : D.ticket b u f a ∈ z) : D.Live b f a (z ∪ Y) := by
  intro r hr hbr
  obtain ⟨t, ht, y, hy, hry, hty⟩ := D.compare_level ht hγ hr
  obtain ⟨q, -, hzq, hc⟩ := hg _ hx t ht
  obtain ⟨d, hd, hyd, w, hw, hf, hq, hY⟩ :=
    D.check_ticket hc y hy hty (fun _ h ↦ hry (hbr h))
  refine ⟨_, hd, fun _ h ↦ hyd (hry h), _, hw, hf, fun e he ↦ ?_⟩
  exact (ZFSet.mem_union.mp he).elim (fun h ↦ hq e (hzq h)) (fun h ↦ hY e h)

/-- A single restriction protects the whole inspection for a ticket. -/
theorem protect_ticket (C : Limits D.forcing θ K L h Z) (hp : p ∈ side D.forcing K)
    (hx : x ∉ D.X) (hs : D.Secure K L h Z Y p x t) (P : ZFSet.{u} → ZFSet.{u} → Prop) :
    ∃ z ∈ Z, ∀ q ∈ V, q ⊆ K ∪ L → both h p ⊆ q →
      Avoid (both h p) q z → D.Check Y P x t q := by
  obtain ⟨b, hb, u, hu, f, hf, a, ha, he, hl, z, hz, h⟩ := hs.resolve_left hx
  refine ⟨z, hz, fun q _ hk _ hv ↦ .inr
    ⟨b, hb, u, hu, f, hf, a, ha, he, hl, fun r hr htr hbr ↦ ?_⟩⟩
  obtain ⟨d, hd, hrd, y, hy, hf, hm, hc⟩ := h r hr htr hbr
  obtain ⟨h₁, h₂⟩ := (D.permits_iff C hp).mp hm
  exact ⟨d, hd, hrd, y, hy, hf,
    fun e he hey ↦ h₁ e (hv e he (hc e (hk he) hey)) hey, h₂⟩

end Table

end TopologyByExample.Forcing.TreePromises
