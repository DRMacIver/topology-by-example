/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion
public import TopologyByExample.Forcing.Capture.Frame.Base.Samples

/-!
# Lists for ordinary positivity

For each finite pattern choose the least letter satisfying the old requests
and the initial agreements. A sample then contributes at most one value
to each column for each parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- Nonemptiness of a set of letters. -/
def inhabited (R : ZFSet.{u} → Prop) : Prop := ∃ l ∈ ZFSet.omega, R l

omit [TransitiveModel V] in
/-- Nonempty positivity can be tested by projecting out one natural number. -/
theorem positive_inhabited (F : Frame V S X B) : Positive S B inhabited where
  letters := F.naturals
  witness _ h := h
  mono _ _ h he := by
    obtain ⟨l, hl, h⟩ := h
    exact ⟨l, hl, he l hl h⟩
  cover _ _ _ h he := by
    obtain ⟨l, hl, h⟩ := h
    exact (he l hl h).imp (fun h ↦ ⟨l, hl, h⟩) fun h ↦ ⟨l, hl, h⟩
  test G hg := by
    have h := F.alg
    have hω := F.naturals
    unfold inhabited
    trace_def h [hg]

/-- The set of nonempty subsets of ω presents ordinary positivity. -/
theorem presents_inhabited (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ I, Presents V inhabited I := by
  have hω := omega_mem (M := V)
  let I := ZFSet.sep (fun d ↦ ∃ l ∈ d, l ∈ ZFSet.omega) (powersetIn V ZFSet.omega)
  have hi : I ∈ V := sep_mem_of_definable (by zfdef) (powersetIn_mem hω)
  refine ⟨I, hi, fun R hR ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right ((mem_powersetIn hω).mpr ⟨hR, ZFSet.sep_subset⟩)]
  exact ⟨fun ⟨l, hl, he⟩ ↦ ⟨l, ZFSet.mem_sep.mpr ⟨hl, he⟩, hl⟩,
    fun ⟨l, hl, he⟩ ↦ ⟨l, he, (ZFSet.mem_sep.mp hl).2⟩⟩

/-- Take the least natural number witnessing a predicate. -/
def first (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (z q l : ZFSet.{u}) : Prop :=
  G z q l ∧ ∀ k ∈ l, ¬ G z q k

/-- Measurability of taking the least witness. -/
theorem first_test (h : Algebra S B) (hg : Ternary S B G) : Ternary S B (first G) := by
  unfold first
  trace_def h [hg]

/-- A nonempty subset of ω has a least member. -/
theorem exists_first (h : inhabited (G z j)) : inhabited (first G z j) := by
  classical
  obtain ⟨n, hn, hh⟩ := h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have he : ∃ n, G z j (zfNat n) := ⟨n, hh⟩
  refine ⟨_, zfNat_mem_omega (Nat.find he), Nat.find_spec he, fun i hi ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi)
  exact Nat.find_min he (zfNat_mem_iff.mp hi)

/-- Uniqueness of the first witness. -/
theorem first_unique (hi : i ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (h₁ : first G z j i) (h₂ : first G z j l) : i = l := by
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hl) with h | h | h
  · exact (h₂.2 _ h h₁.1).elim
  · exact h
  · exact (h₁.2 _ h h₂.1).elim

omit [TransitiveModel V] in
/-- Singleton samples suffice. -/
theorem ordinary_samples (M : Set ZFSet.{u}) [TransitiveModel M]
    (F : Frame V S X B) (he : Matrix S B b e) (hΓ : Scheme S B inhabited Γ)
    (hv : Unary S B v) (hd : Refines S Γ (fun z l ↦ row e z l ↔ v z)) :
    Samples M S B inhabited Γ e v (first (pattern S Γ e v)) where
  test := first_test F.alg (pattern_test F he.test hΓ.test hv)
  meet _ _ _ _ _ _ h := h.1
  tail t s ht hs R hh := by
    obtain ⟨q, hq⟩ := hh.exists
    have hp : inhabited (pattern S Γ e v (ZFSet.pair t s) (zfNat q)) := by
      obtain ⟨l, hl, ha⟩ := initial_positive F.alg.toDomain (positive_inhabited F) he hΓ hd ht hs
        (zfNat_mem_omega q)
      exact ⟨l, hl, by simpa only [pattern, unpack_pair] using And.intro ht (And.intro hs ha)⟩
    obtain ⟨l, hl, ha⟩ := exists_first hp
    exact ⟨l, hl, hq l hl ha⟩
  few r hr z hz := by
    refine Filter.Eventually.of_forall fun n q _ _ u hu ↦ ?_
    refine le_trans ?_ (Nat.cast_le.mpr (hr.one n))
    rw [Nat.cast_one]
    refine Set.encard_le_one_iff.mpr ?_
    rintro x y ⟨hx, i, hi, hi', he₁⟩ ⟨hy, l, hl, hl', he₂⟩
    obtain rfl := first_unique hi hl hi' hl'
    exact he.unique u (F.alg.trans (F.alg.projections hz).2 hu) _ hi _ (zfNat_mem_omega _)
      _ hx _ hy he₁ he₂

/-- Ordinary positivity supports all the required list constraints. -/
theorem ordinary_lists (hmv : M ⊆ V) (F : Frame V S X B) (hl : Localizes M V S B) :
    AddsLists M V S B inhabited := by
  intro c hc b hb e he Γ hΓ v hv hd
  exact (ordinary_samples M F he hΓ hv hd).lists hmv F hl hc hb he

end Trace

end TopologyByExample.Forcing.Capture
