/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Order.WellFoundedSet
public import Mathlib.Analysis.Real.Cardinality

/-!
# Detecting an alphabet by separate additive observations

An alphabet is detectable with given bit budgets if additive observations acting
separately on its coordinates can distinguish every letter from zero. There is no
requirement to distinguish two letters from each other. Finite block alphabets
realise exactly the upper sets of budgets that omit the zero vector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.MixedPowers

variable {I : Type} {V : I → Type} [∀ i, AddCommGroup (V i)]

/-- Each observer sees one coordinate and has a fixed number of output bits.
Every letter must yield a nonzero output somewhere. -/
def Detects (a : I → ℕ) (S : Set ((i : I) → V i)) : Prop :=
  ∃ p : (i : I) → V i →+ (Fin (a i) → ZMod 2), ∀ v ∈ S, ∃ i, p i (v i) ≠ 0

/-- Any nonempty countable alphabet can be decoded from real colours. -/
theorem exists_decode {A : Type} {S : Set A} (hs : S.Nonempty) (hc : S.Countable) :
    ∃ q : unitInterval → A, range q = S := by
  have := hs.to_subtype
  have := hc.to_subtype
  obtain ⟨e⟩ : Nonempty (S ↪ unitInterval) :=
    (Cardinal.le_def _ _).mp (mk_le_aleph0.trans (aleph0_lt_continuum.le.trans_eq
      mk_unitInterval.symm))
  refine ⟨fun r ↦ (Function.invFun e r).val, Subset.antisymm ?_ ?_⟩
  · exact range_subset_iff.mpr fun _ ↦ (Function.invFun e _).property
  · intro a ha
    exact ⟨e ⟨a, ha⟩, congrArg Subtype.val (Function.leftInverse_invFun e.injective ⟨a, ha⟩)⟩

variable {T : Type} (n : T → I → ℕ)

/-- One bit block per target vector, with lengths depending on the observer. -/
abbrev Blocks (i : I) := (t : T) → Fin (n t i) → ZMod 2

/-- Every target must have a nonzero block at one or more coordinates. -/
def alphabet : Set ((i : I) → Blocks n i) := {v | ∀ t, ∃ i, v i t ≠ 0}

/-- Nonzero budgets as targets ensure that the alphabet contains the all-ones letter. -/
theorem alphabet_nonempty (hn : ∀ t, n t ≠ 0) : (alphabet n).Nonempty := by
  refine ⟨fun _ _ _ ↦ 1, fun t ↦ ?_⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (hn t)
  exact ⟨i, fun h ↦ one_ne_zero (congrFun h ⟨0, Nat.pos_of_ne_zero hi⟩)⟩

private def readBlock (i : I) (t : T) (k : ℕ) : Blocks n i →+ (Fin k → ZMod 2) :=
  AddMonoidHom.mk' (fun v s ↦ if h : s.val < n t i then v t ⟨s.val, h⟩ else 0) (by
    intro x y
    funext s
    by_cases h : s.val < n t i
    · simp only [Pi.add_apply, dite_eq_left h]
    · simp only [Pi.add_apply, dite_eq_right h, add_zero])

/-- A budget dominating one target can simply read its blocks. -/
theorem detects_of_le {a : I → ℕ} {t : T} (ht : n t ≤ a) : Detects a (alphabet n) := by
  refine ⟨fun i ↦ readBlock n i t (a i), fun v hv ↦ ?_⟩
  obtain ⟨i, hi⟩ := hv t
  refine ⟨i, fun h ↦ hi ?_⟩
  funext s
  exact (dite_eq_left s.isLt).symm.trans (congrFun h (Fin.castLE (ht i) s))

private theorem fewer_bits {k m : ℕ} (h : k < m) :
    #(Fin k → ZMod 2) < #(Fin m → ZMod 2) := by
  simp only [Cardinal.mk_fintype, Fintype.card_fun, Fintype.card_fin, ZMod.card]
  exact_mod_cast Nat.pow_lt_pow_right (by decide : 1 < 2) h

/-- For one observer, choose a single kernel vector simultaneously nonzero
on every block longer than its bit budget. -/
theorem kernel_blocks [Finite T] (i : I) {k : ℕ} (p : Blocks n i →+ (Fin k → ZMod 2)) :
    ∃ v, p v = 0 ∧ ∀ t, k < n t i → v t ≠ 0 := by
  classical
  let := Fintype.ofFinite T
  have block (t : T) : ∃ v, p v = 0 ∧ (k < n t i → v t ≠ 0) ∧ ∀ s ≠ t, v s = 0 := by
    by_cases hk : k < n t i
    · let e (w : Fin (n t i) → ZMod 2) : Blocks n i := Pi.single t w
      have h : ¬Function.Injective (p ∘ e) :=
        fun h ↦ (fewer_bits hk).not_ge (mk_le_of_injective h)
      obtain ⟨u, w, he, hw⟩ := Function.not_injective_iff.mp h
      change p (e u) = p (e w) at he
      refine ⟨e u - e w, by rw [map_sub, he, sub_self], fun _ ↦ ?_, fun s hs ↦ ?_⟩
      · simpa only [Pi.sub_apply, e, Pi.single_eq_same] using sub_ne_zero.mpr hw
      · simp only [Pi.sub_apply, e, Pi.single_eq_of_ne hs, sub_self]
    · exact ⟨0, map_zero p, fun h ↦ (hk h).elim, fun _ _ ↦ rfl⟩
  choose w hw ht hs using block
  refine ⟨∑ t, w t, by rw [map_sum, Finset.sum_eq_zero fun t _ ↦ hw t], fun t h ↦ ?_⟩
  rw [Finset.sum_apply, Finset.sum_eq_single t]
  · exact ht t h
  · exact fun s _ hst ↦ hs s t hst.symm
  · exact fun h ↦ (h (Finset.mem_univ t)).elim

/-- The exact detection criterion for a finite family of target vectors. -/
theorem detects_iff [Finite T] (a : I → ℕ) :
    Detects a (alphabet n) ↔ ∃ t, n t ≤ a := by
  refine ⟨?_, fun ⟨_, ht⟩ ↦ detects_of_le n ht⟩
  rintro ⟨p, hp⟩
  by_contra h
  choose v hv hh using fun i ↦ kernel_blocks n i (p i)
  have ha : v ∈ alphabet n := by
    intro t
    by_contra ht
    exact h ⟨t, fun i ↦ le_of_not_gt fun hlt ↦ ht ⟨i, hh i t hlt⟩⟩
  obtain ⟨i, hi⟩ := hp v ha
  exact hi (hv i)

/-- Dickson's lemma yields the unique natural candidates for the target blocks. -/
theorem finite_basis [Finite I] {U : Set (I → ℕ)} (hu : IsUpperSet U) :
    {a | Minimal (· ∈ U) a}.Finite ∧
      ∀ a, a ∈ U ↔ ∃ t : {b | Minimal (· ∈ U) b}, t.val ≤ a := by
  have h : IsAntichain (· ≤ ·) {a | Minimal (· ∈ U) a} :=
    fun _ ha _ hb hne hle ↦ hne (le_antisymm hle (hb.2 ha.1 hle))
  refine ⟨h.finite_of_partiallyWellOrderedOn (isPWO_of_wellQuasiOrderedLE _), fun a ↦
    ⟨fun ha ↦ ?_, fun ⟨t, ht⟩ ↦ hu ht t.property.1⟩⟩
  obtain ⟨b, hb, hm⟩ := (isPWO_of_wellQuasiOrderedLE U).exists_le_minimal ha
  exact ⟨⟨b, hm⟩, hb⟩

end TopologyByExample.MixedPowers
