/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Family
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Outer
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Recognize

/-!
# The finite demands on a row of signs

One may impose finitely many variable signs and finitely many
numerical tolerances at the same time as an earlier requirement.
The demands are closed under finite conjunction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Diagram

open Germ Walsh Program CaptureGuides CaptureVertices Filter

variable {E W Y U Z f v g u x t l : ZFSet.{u}} {R T : ZFSet.{u} → Prop}

variable {F : Name.{u}} {G : Field.{u}} {σ : Name.{u} → Prop}
  {A : Set (Name.{u})} {H : Set (Field.{u})} {d n : ℕ}

/-- A moving variable taking values in the given pool. -/
structure Moves (S B E W U : ZFSet.{u}) (F : Name.{u}) : Prop where
  /-- The variable has an earlier presentation. -/
  code : Tracked S (Names S B E F)
  /-- Its values are in the pool. -/
  range : ∀ l ∈ ZFSet.omega, F l ∈ W
  /-- Its germ differs from every constant. -/
  moves : ∀ x ∈ S, Large U fun l ↦ F l ≠ x

/-- A numerical field of bounded weight with vanishing coefficients. -/
structure Light (S B E W U : ZFSet.{u}) (d : ℕ) (G : Field.{u}) : Prop where
  /-- The field has an earlier presentation. -/
  code : Tracked S (Reads S B E W G)
  /-- The stated degree and weight bound holds on the filter. -/
  bounded : Large U fun l ↦ Weight (G.2 l) d d
  /-- Coefficients are uniformly small on the filter. -/
  faint : ∀ m, Large U fun l ↦ ∀ s, |G.2 l s| ≤ threshold m

/-- A sign test on a single variable. -/
def Matches (σ : Name.{u} → Prop) (Z : ZFSet.{u}) (F : Name.{u}) (l : ZFSet.{u}) :=
  F l ∈ Z ↔ σ F

open Classical in
/-- A test of one numerical field. -/
def Near (Z : ZFSet.{u}) (n : ℕ) (G : Field.{u}) (l : ZFSet.{u}) :=
  |value (G.2 l) (fun i ↦ decide (G.1 i ∈ Z))| < threshold n

/-- A consequence of finitely many requests and an earlier test. -/
def Admissible (S B E W U Z : ZFSet.{u}) (σ : Name.{u} → Prop) (R : ZFSet.{u} → Prop) :=
  ∃ T, Tracked S (Old E T) ∧ Large U T ∧
    ∃ A : Set (Name.{u}), A.Finite ∧ (∀ F ∈ A, Moves S B E W U F) ∧
    ∃ H : Set (Field.{u}), H.Finite ∧ ∃ d n, (∀ G ∈ H, Light S B E W U d G) ∧
    ∀ l ∈ ZFSet.omega, T l → (∀ F ∈ A, Matches σ Z F l) → (∀ G ∈ H, Near Z n G l) → R l

/-- The number of available variables need only be restricted to some earlier pool. -/
def Feasible (S B E Y U Z : ZFSet.{u}) (σ : Name.{u} → Prop) (R : ZFSet.{u} → Prop) :=
  ∃ W ∈ E, ZFSet.omega ⊆ W ∧ W ⊆ Y ∧ Admissible S B E W U Z σ R

theorem Near.weaken {m : ℕ} (h : Near Z n G l) (hm : m ≤ n) : Near Z m G l := by
  apply lt_of_lt_of_le h
  unfold threshold
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hm 1)

theorem Light.enlarge {W' : ZFSet.{u}} {d' : ℕ} (h : Light S B E W U d G)
    (hw : W ⊆ W') (hd : d ≤ d') (D : Frame V S X B) (k : Ops S B E)
    (hu : Ultra V U) : Light S B E W' U d' G := by
  obtain ⟨t, ht, v, hv, hv', he⟩ := h.code.point
  have hh : Reads S B E W' G t :=
    ⟨v, hv, ⟨hv'.toArray, hv'.inj, fun _ ht i ↦ hw (hv'.pool ht i)⟩, he⟩
  exact ⟨hh.track D k ht, hu.mono h.bounded fun _ _ h ↦
    h.mono hd (by exact_mod_cast hd), h.faint⟩

theorem Old.and (a : Domain S) (k : Ops S B E)
    (h : Tracked S (Old E R)) (h' : Tracked S (Old E T)) :
    Tracked S (Old E fun l ↦ R l ∧ T l) := by
  obtain ⟨t, ht, ⟨g, hg, he⟩, f, hf, he'⟩ := (h.and a h').point
  have hh : Old E (fun l ↦ R l ∧ T l) t :=
    ⟨_, k.inter _ hg _ hf, fun l hl ↦ ZFSet.mem_inter.trans (and_congr (he l hl) (he' l hl))⟩
  exact hh.track a k ht

theorem Old.top (a : Domain S) (k : Ops S B E) :
    Tracked S (Old E fun _ ↦ True) := by
  have h : Old E (fun _ ↦ True) ∅ :=
    ⟨_, k.full, fun _ hl ↦ iff_true_intro (a.pair a.empty (a.nat hl))⟩
  exact h.track a k a.empty

theorem Admissible.old (h : Tracked S (Old E R)) (hr : Large U R) :
    Admissible S B E W U Z σ R :=
  ⟨_, h, hr, ∅, Set.finite_empty, by simp, ∅, Set.finite_empty, 0, 0, by simp,
    fun _ _ he _ _ ↦ he⟩

theorem Admissible.name (a : Domain S) (k : Ops S B E) (hu : Ultra V U)
    (h : Moves S B E W U F) : Admissible S B E W U Z σ (Matches σ Z F) :=
  ⟨_, Old.top a k, ⟨_, hu.top, fun _ _ ↦ trivial⟩, {F}, Set.finite_singleton _, by simpa using h,
    ∅, Set.finite_empty, 0, 0, by simp, fun _ _ _ he _ ↦ he _ (Set.mem_singleton _)⟩

theorem Admissible.field (a : Domain S) (k : Ops S B E) (hu : Ultra V U)
    (h : Light S B E W U d G) : Admissible S B E W U Z σ (Near Z n G) :=
  ⟨_, Old.top a k, ⟨_, hu.top, fun _ _ ↦ trivial⟩, ∅, Set.finite_empty, by simp,
    {G}, Set.finite_singleton _, d, n, by simpa using h,
    fun _ _ _ _ he ↦ he _ (Set.mem_singleton _)⟩

theorem Admissible.mono (h : Admissible S B E W U Z σ R)
    (he : ∀ l ∈ ZFSet.omega, R l → T l) : Admissible S B E W U Z σ T := by
  obtain ⟨t, ht, hh, A, ha, hm, H, hf, d, n, hb, h⟩ := h
  exact ⟨_, ht, hh, _, ha, hm, _, hf, _, _, hb, fun l hl he' h₁ h₂ ↦
    he _ hl (h l hl he' h₁ h₂)⟩

theorem Feasible.mono (h : Feasible S B E Y U Z σ R)
    (he : ∀ l ∈ ZFSet.omega, R l → T l) : Feasible S B E Y U Z σ T := by
  obtain ⟨W, hw, hn, hs, h⟩ := h
  exact ⟨_, hw, hn, hs, h.mono he⟩

theorem Feasible.and (D : Frame V S X B) (k : Ops S B E) (hu : Ultra V U)
    (h : Feasible S B E Y U Z σ R) (h' : Feasible S B E Y U Z σ T) :
    Feasible S B E Y U Z σ fun l ↦ R l ∧ T l := by
  obtain ⟨W, hw, hn, hs, O, ho, hl, A, ha, hm, H, hf, d, n, hb, h⟩ := h
  obtain ⟨W', hw', _, hs', O', ho', hl', A', ha', hm', H', hf', d', n', hb', h'⟩ := h'
  have a := D.alg.toDomain
  have h₁ : W ⊆ W ∪ W' := fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)
  have h₂ : W' ⊆ W ∪ W' := fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)
  refine ⟨_, k.union _ hw _ hw', fun _ hx ↦ h₁ (hn hx), fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (fun h ↦ hs h) (fun h ↦ hs' h),
    _, Old.and a k ho ho', Eventually.and (f := letters hu) hl hl',
    _, ha.union ha', ?_, _, hf.union hf', max d d', max n n', ?_, ?_⟩
  · rintro F (hF | hF)
    · exact ⟨(hm F hF).code, fun _ hx ↦ h₁ ((hm F hF).range _ hx), (hm F hF).moves⟩
    exact ⟨(hm' F hF).code, fun _ hx ↦ h₂ ((hm' F hF).range _ hx), (hm' F hF).moves⟩
  · rintro G (hG | hG)
    · exact (hb G hG).enlarge h₁ (le_max_left ..) D k hu
    exact (hb' G hG).enlarge h₂ (le_max_right ..) D k hu
  intro l he hl ha hh
  exact ⟨h _ he hl.1 (fun _ hF ↦ ha _ (.inl hF))
      (fun _ hG ↦ (hh _ (.inl hG)).weaken (le_max_left ..)),
    h' _ he hl.2 (fun _ hF ↦ ha _ (.inr hF))
      (fun _ hG ↦ (hh _ (.inr hG)).weaken (le_max_right ..))⟩

theorem Feasible.old (k : Ops S B E) (hn : ZFSet.omega ⊆ Y) (ho : Tracked S (Old E R))
    (hl : Large U R) : Feasible S B E Y U Z σ R :=
  ⟨_, k.nat, fun _ he ↦ he, hn, Admissible.old ho hl⟩

theorem Feasible.all {ι : Type*} {A : Set ι} {p : ι → ZFSet.{u} → Prop}
    (D : Frame V S X B) (k : Ops S B E) (hu : Ultra V U)
    (hn : ZFSet.omega ⊆ Y) (ha : A.Finite) (h : ∀ i ∈ A, Feasible S B E Y U Z σ (p i)) :
    Feasible S B E Y U Z σ fun l ↦ ∀ i ∈ A, p i l := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    simp only [Set.forall_mem_empty]
    exact Feasible.old k hn (Old.top D.alg.toDomain k) ⟨_, hu.top, fun _ _ ↦ trivial⟩
  | @insert i A _ _ ih =>
    simp only [Set.forall_mem_insert] at h ⊢
    exact h.1.and D k hu (ih h.2)

end Diagram

end TopologyByExample.Forcing.CaptureSmall
