/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arrays

/-!
# Finite patterns of requests

If a scheme contains the limits of an array, demand simultaneous agreement
on finitely many columns at finitely many parameters. Together with any
finite list of other requests this still gives a positive set of letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y L₀ : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}
variable {R T : ZFSet.{u} → Prop}

/-- A finite list of instances of a scheme entails a property. -/
def Entails (S : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (R : ZFSet.{u} → Prop)
    (D : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∃ t, Small S t ∧ ∀ l ∈ D, (∀ u ∈ t, Γ u l) → R l

namespace Entails

/-- A single instance suffices. -/
theorem of_one (h : ∃ u ∈ S, ∀ l ∈ L₀, Γ u l → R l) : Entails S Γ R L₀ := by
  obtain ⟨u, hu, hh⟩ := h
  exact ⟨_, Small.empty.insert hu, fun l hl ht ↦ hh l hl (ht _ (ZFSet.mem_insert _ _))⟩

/-- Entailment is monotone in the target. -/
theorem mono (h : Entails S Γ R L₀) (he : ∀ l ∈ L₀, R l → T l) : Entails S Γ T L₀ := by
  obtain ⟨t, ht, hh⟩ := h
  exact ⟨_, ht, fun l hl h ↦ he l hl (hh l hl h)⟩

/-- Any entailed request is positive. -/
theorem positive (h : Entails S Γ R L₀) (hP : Positive S B P L₀) (hΓ : Scheme S B P Γ) :
    P R := by
  obtain ⟨t, ht, hh⟩ := h
  exact hP.mono (hΓ.joint t ht) hh

/-- Combining two finite lists gives the conjunction. -/
theorem and (hr : Entails S Γ R L₀) (ht : Entails S Γ T L₀) :
    Entails S Γ (fun l ↦ R l ∧ T l) L₀ := by
  obtain ⟨s, hs, he⟩ := hr
  obtain ⟨t, ht, hf⟩ := ht
  exact ⟨_, hs.union ht, fun l hl h ↦ ⟨he l hl (fun u hu ↦ h u (ZFSet.mem_union.mpr (.inl hu))),
    hf l hl (fun u hu ↦ h u (ZFSet.mem_union.mpr (.inr hu)))⟩⟩

/-- Finitely many entailed properties can be required together. -/
theorem all {ι : Type*} {D : Set ι} (hd : D.Finite) {A : ι → ZFSet.{u} → Prop}
    (h : ∀ i ∈ D, Entails S Γ (A i) L₀) : Entails S Γ (fun l ↦ ∀ i ∈ D, A i l) L₀ := by
  induction D, hd using Set.Finite.induction_on with
  | empty => exact ⟨_, .empty, by simp⟩
  | @insert i D _ _ ih =>
    have hh := (h i (Set.mem_insert _ _)).and (ih fun k hk ↦ h k (Set.mem_insert_of_mem _ hk))
    exact hh.mono fun _ _ h ↦ Set.forall_mem_insert.mpr h

end Entails

/-- Old requests and agreement with all limits up to a given column. -/
def Initial (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (e : ZFSet.{u}) (v : ZFSet.{u} → Prop)
    (t s q l : ZFSet.{u}) : Prop :=
  (∀ u ∈ t, Γ u l) ∧ ∀ u ∈ s, ∀ j ∈ q, ∀ x ∈ ZFSet.omega, entry e u l j x →
    v (ZFSet.pair u (ZFSet.pair j x))

/-- The elements of a natural number form a finite set. -/
theorem nat_finite {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : {x | x ∈ n}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top n) (size_zfNat n).le)

/-- The finite initial agreement requirements are positive. -/
theorem initial_positive (h : Domain S) (hP : Positive S B P L₀) (he : Matrix S B b e L₀)
    (hΓ : Scheme S B P Γ) (hv : Refines S Γ (fun z l ↦ row e z l ↔ v z) L₀)
    (ht : Small S t) (hs : Small S s) {q : ZFSet.{u}} (hq : q ∈ ZFSet.omega) :
    P (Initial Γ e v t s q) := by
  refine Entails.positive (Γ := Γ) ?_ hP hΓ
  unfold Initial
  refine Entails.and ⟨_, ht, fun _ _ ↦ id⟩ ?_
  refine Entails.all hs.1 ?_
  intro u hu
  refine Entails.all (nat_finite hq) ?_
  intro j hj
  have hj' := isOrdinal_omega.isTransitive _ hq hj
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj'
  have hh := Entails.all (Γ := Γ) (S := S) (L₀ := L₀) (nat_finite (zfNat_mem_omega (b n)))
    (A := fun x l ↦ entry e u l (zfNat n) x ↔ v (ZFSet.pair u (ZFSet.pair (zfNat n) x))) (by
      intro x hx
      have hx' := isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hx
      exact Entails.of_one (hv _ (h.pair (hs.2 hu) (h.pair (h.nat hj') (h.nat hx')))))
  exact hh.mono fun l hl h x hx he' ↦ (h x (he.bound u (hs.2 hu) l hl n x hx he')).mp he'

/-- A test on a pair of finite configurations and a cutoff. -/
def pattern (S : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (e : ZFSet.{u})
    (v : ZFSet.{u} → Prop) (z q l : ZFSet.{u}) : Prop :=
  Small S (unpack z).1 ∧ Small S (unpack z).2 ∧
    Initial Γ e v (unpack z).1 (unpack z).2 q l

omit [TransitiveModel V] in
/-- Measurability of the finite requirements. -/
theorem pattern_test (F : Frame V S X B) (he : e ∈ B) (hΓ : Binary S B Γ)
    (hv : Unary S B v) : Ternary S B (pattern S Γ e v) := by
  have h := F.alg
  have hω := F.naturals
  unfold pattern Initial entry
  trace_def h [F.small_unary, hΓ, binary_row h he, hv]

end Trace

end TopologyByExample.Forcing.Capture
