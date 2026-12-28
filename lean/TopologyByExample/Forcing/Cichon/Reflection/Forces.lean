/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Charts
public import TopologyByExample.Forcing.Cichon.Reflection.Transfer

/-!
# From a Boolean estimate to the forcing relation on a poset

Use the forcing theorem on the collapsed poset. The weakest condition
forces the first-order formula for the computed minimum, with check
names for the collapsed ordinal and, where needed, the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter Preparation BooleanRelation

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- Any first-order conclusion valid throughout a sufficiently closed family
of frames is forced by the weakest condition of the reflected poset. -/
theorem reflect_forces (hc : BooleanCCC B) {φ : ZFFormula}
    {ρ : Hull.{u} → ℕ → ZFSet.{u}} (hρ : ∀ᶠ s in hulls, ∀ i, ρ s i ∈ s.model.carrier)
    (h : ∀ᶠ t in frames B, Realize t.N φ (ρ t.s)) :
    ∀ᶠ s in hulls, ∃ P, Restriction s (BooleanForcing.poset B) P ∧
      HasCCC s.model.carrier P ∧ Forces P φ P.one (check P.one ∘ ρ s) := by
  filter_upwards [hρ, reflect_generic hc (F := fun s N => Realize N φ (ρ s)) h] with s hs hp
  obtain ⟨P, hr, hc, he⟩ := hp
  refine ⟨P, hr, hc, (forces_iff_forall_generic s.model P φ P.one_mem_P
    (fun i => check_mem P.one_mem (hs i)) (fun i => isName_check P.one_mem_P (ρ s i))).mpr ?_⟩
  intro G hg hG
  have hv : val G ∘ (fun i => check P.one (ρ s i)) = ρ s :=
    funext fun i => val_check hG (ρ s i)
  rw [hv]
  exact he G hg

/-- The closed form does not require a choice of parameters. -/
theorem Sentential.reflect {Q : Set ZFSet.{u} → Prop} (hq : Sentential Q)
    (hc : BooleanCCC B) (h : ∀ᶠ t in frames B, Q t.N) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      (∀ (N : Set ZFSet.{u}) [TransitiveModel N], Satisfies N φ ↔ Q N) ∧
      ∀ᶠ s in hulls, ∃ P, Restriction s (BooleanForcing.poset B) P ∧
        HasCCC s.model.carrier P ∧ Forces P φ P.one (fun _ => check P.one ∅) := by
  obtain ⟨φ, hs, he⟩ := hq
  refine ⟨φ, hs, he, reflect_forces hc (ρ := fun _ _ => ∅)
    (Eventually.of_forall fun s _ => TransitiveModel.empty_mem s.model.carrier) ?_⟩
  filter_upwards [h] with t ht using (he t.N).mpr ht

variable {R : RealName B → RealName B → B} {κ : Cardinal.{u}}
variable {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop} {A : ZFSet.{u} → Prop}

/-- At slot zero put the proposed minimum. Slot c contains its chart. Using c = 0
when no chart is needed gives a formula with at most one free variable. -/
def StatesMinimum (r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop)
    (A : ZFSet.{u} → Prop) (c : ℕ) (φ : ZFFormula) : Prop :=
  φ.freeBound ≤ c + 1 ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], ∀ ρ, (∀ i, ρ i ∈ N) → A (ρ c) →
      (Realize N φ ρ ↔ MinimumIn N (r N) (ρ 0))

theorem Reifies.states_minimum (hs : Reifies r A) (c : ℕ) :
    ∃ φ, StatesMinimum r A c φ := by
  obtain ⟨φ, hp⟩ := (hs.minimum c 0).exists_formula
  let f (i : ℕ) := min i c
  refine ⟨φ.reindex f, freeBound_reindex_le le_rfl (fun i _ =>
    Nat.lt_succ_of_le (min_le_right i c)), fun N _ ρ hρ ha => ?_⟩
  have he : (ρ ∘ f) c = ρ c := congrArg ρ (min_self c)
  rw [realize_reindex]
  have h0 : (ρ ∘ f) 0 = ρ 0 := congrArg ρ (min_eq_left (Nat.zero_le c))
  simpa only [h0] using hp N (ρ ∘ f) (fun i => hρ (f i)) (he.symm ▸ ha)

/-- Preserve the same positive cone and the same ground parameters when
passing from a semantic assertion to the forcing relation. -/
def ForcesCollapsed (B : Type u) [CompleteBooleanAlgebra B] [Nontrivial B]
    (φ : ZFFormula) (ρ : Hull.{u} → ℕ → ZFSet.{u}) : Prop :=
  ∀ᶠ s in hulls, ∃ P, Restriction s (BooleanForcing.poset B) P ∧
    HasCCC s.model.carrier P ∧ Forces P φ P.one (check P.one ∘ ρ s)

theorem Reifies.forces_minimum (hs : Reifies r A) (h : Minimum R κ) (hc : BooleanCCC B)
    (hr : Interprets R r) (c : ℕ) {ρ : Hull.{u} → ℕ → ZFSet.{u}}
    (hρ : ∀ᶠ s in hulls, (∀ i, ρ s i ∈ s.model.carrier) ∧
      ρ s 0 = s.π κ.ord.toZFSet ∧ A (ρ s c)) :
    ∃ φ, StatesMinimum r A c φ ∧ ForcesCollapsed B φ ρ := by
  obtain ⟨φ, hφ⟩ := hs.states_minimum c
  refine ⟨φ, hφ, reflect_forces hc (hρ.mono fun _ h => h.1) ?_⟩
  filter_upwards [eventually_frame hρ, reflect_minimum h hc hr] with t ht hmin
  apply (hφ.2 t.N (ρ t.s)
    (fun i => subset_genericExtension t.P t.generic.one_mem (ht.1 i)) ht.2.2).mpr
  rwa [ht.2.1]

/-- One free variable, the internal cardinal. -/
theorem Reifies.forces_free (hs : Reifies r) (h : Minimum R κ) (hc : BooleanCCC B)
    (hr : Interprets R r) :
    ∃ φ, StatesMinimum r (fun _ => True) 0 φ ∧
      ForcesCollapsed B φ (fun s _ => s.π κ.ord.toZFSet) := by
  apply hs.forces_minimum h hc hr 0
  filter_upwards [eventually_mem κ.ord.toZFSet] with s hk
  exact ⟨fun _ => s.mem_model hk, rfl, trivial⟩

/-- Two free variables, the internal cardinal and an absolute chart. -/
theorem Reifies.forces_with (hs : Reifies r A) (h : Minimum R κ) (hc : BooleanCCC B)
    (hr : Interprets R r) {z : ZFSet.{u}} (hz : Fixed z) (ha : A z) :
    ∃ φ, StatesMinimum r A 1 φ ∧
      ForcesCollapsed B φ (fun s => envCons (s.π κ.ord.toZFSet) fun _ => z) := by
  apply hs.forces_minimum h hc hr 1
  filter_upwards [eventually_mem κ.ord.toZFSet, hz.in_ground] with s hk he
  exact ⟨by rintro (_ | _) <;> [exact s.mem_model hk; exact he], rfl, ha⟩

end TopologyByExample.Forcing.Reflection
