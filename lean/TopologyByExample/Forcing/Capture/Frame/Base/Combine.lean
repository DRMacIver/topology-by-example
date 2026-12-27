/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Positive
public import TopologyByExample.Forcing.Capture.Frame.Base.Uniform

/-!
# Adjoining measurable answers to a scheme

For a uniform question on letters, choose answers at every configuration up
to a given arity bound and add all the corresponding requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}

namespace Small

/-- Restrict a finite configuration. -/
theorem sep (ht : Small S t) (Q : ZFSet.{u} → Prop) : Small S (ZFSet.sep Q t) :=
  ht.subset fun _ he ↦ (ZFSet.mem_sep.mp he).1

/-- Images of finite configurations under functions with values in the domain. -/
theorem range (ht : Small S t) (f : ZFSet.{u} → ZFSet.{u}) (hf : ∀ x ∈ t, f x ∈ S) :
    ∃ s, Small S s ∧ ∀ x, x ∈ s ↔ ∃ y ∈ t, f y = x := by
  let s := ZFSet.sep (fun x ↦ ∃ y ∈ t, f y = x) S
  have he (x) : x ∈ s ↔ ∃ y ∈ t, f y = x := by
    rw [ZFSet.mem_sep]
    exact and_iff_right_of_imp (fun ⟨y, hy, h⟩ ↦ h ▸ hf y hy)
  refine ⟨s, ⟨(ht.1.image f).subset (fun x hx ↦ (he x).mp hx), ?_⟩, he⟩
  exact fun _ hx ↦ (ZFSet.mem_sep.mp hx).1

end Small

namespace Frame

variable (F : Frame V S X B)

include F in
/-- The empty set is a test. -/
theorem empty_test : ∅ ∈ B := by
  have ht := Unary.test (P := fun _ ↦ False) (Read.prop F.alg False)
  have he : ZFSet.sep (fun _ ↦ False) S = ∅ := by ext; simp
  rwa [← he]

include F in
/-- Taking no constants in the arity bound. -/
theorem no_constants [TransitiveModel V] : Constants V X B ∅ :=
  ⟨ZFSet.empty_subset _, F.empty_test, isCountableIn_empty⟩

/-- At most the given number of vertices occurs in a configuration. -/
def Arity (m : ℕ) (u : ZFSet.{u}) : Prop := F.Level ∅ m ∅ u

/-- The arity bound is a test. -/
theorem arity_test [TransitiveModel V] (m : ℕ) : Unary S B (F.Arity m) :=
  (F.level_binary F.no_constants m).app (.const F.alg.empty) (.var 0)

end Frame

namespace Scheme

/-- Combine two schemes whose requests are jointly consistent. -/
theorem combine (h : Algebra S B) (hP : Positive S B P Y) (hΓ : Binary S B Γ)
    (hE : Binary S B E)
    (hj : ∀ t s, Small S t → Small S s →
      P fun l ↦ (∀ u ∈ t, Γ u l) ∧ ∀ u ∈ s, E u l) :
    ∃ Δ, Scheme S B P Δ ∧ Refines S Δ Γ Y ∧ Refines S Δ E Y := by
  let Δ := fun z l ↦ Γ (unpack z).1 l ∧ E (unpack z).2 l
  have hd : Binary S B Δ := by unfold Δ; trace_def h [hΓ, hE]
  refine ⟨Δ, ⟨hd, ?_⟩, ?_, ?_⟩
  · intro t ht
    obtain ⟨v, hv, hev⟩ := ht.range (fun x ↦ (unpack x).1)
      (fun x hx ↦ (h.projections (ht.2 hx)).1)
    obtain ⟨w, hw, hew⟩ := ht.range (fun x ↦ (unpack x).2)
      (fun x hx ↦ (h.projections (ht.2 hx)).2)
    exact hP.mono (hj v w hv hw) fun l _ he u hu ↦
      ⟨he.1 _ ((hev _).mpr ⟨_, hu, rfl⟩), he.2 _ ((hew _).mpr ⟨_, hu, rfl⟩)⟩
  · exact fun u hu ↦ ⟨_, h.pair hu h.empty, fun l _ he ↦ by simpa using he.1⟩
  · exact fun u hu ↦ ⟨_, h.pair h.empty hu, fun l _ he ↦ by simpa using he.2⟩

/-- Decide a family of binary tests for all configurations of bounded arity. -/
theorem decide [TransitiveModel V] (F : Frame V S X B) (hP : Positive S B P Y)
    (hΓ : Scheme S B P Γ) (hE : Binary S B E) (m : ℕ) :
    ∃ v Δ, Unary S B v ∧ Scheme S B P Δ ∧ Refines S Δ Γ Y ∧
      Refines S Δ (fun u l ↦ F.Arity m u → (E u l ↔ v u)) Y := by
  have h := F.alg
  obtain ⟨v, hv, hs⟩ := F.choose_bounded m F.no_constants (accepts_rule F hP hΓ hE)
  have hv' : Unary S B (v ∅) := hv.app (.const h.empty) (.var 0)
  have hd : Binary S B (fun u l ↦ F.Arity m u → (E u l ↔ v ∅ u)) := by
    trace_def h [F.arity_test m, hE, hv']
  have hj (t s) (ht : Small S t) (hz : Small S s) :
      P (fun l ↦ (∀ u ∈ t, Γ u l) ∧ ∀ u ∈ s, F.Arity m u → (E u l ↔ v ∅ u)) := by
    have hp := hz.sep (fun u ↦ F.Arity m u ∧ v ∅ u)
    have hq := hz.sep (fun u ↦ F.Arity m u ∧ ¬ v ∅ u)
    have ha := hs ∅ h.empty _ _ hp hq (fun _ he ↦ (ZFSet.mem_sep.mp he).2)
      (fun _ he ↦ (ZFSet.mem_sep.mp he).2) t ht
    refine hP.mono ha fun l _ he ↦ ⟨he.1, fun u hu hm ↦ ⟨?_, ?_⟩⟩
    · intro hl
      by_contra hn
      exact he.2.2 u (ZFSet.mem_sep.mpr ⟨hu, hm, hn⟩) hl
    · exact fun hy ↦ he.2.1 u (ZFSet.mem_sep.mpr ⟨hu, hm, hy⟩)
  obtain ⟨Δ, hd', h₁, h₂⟩ := combine h hP hΓ.test hd hj
  exact ⟨v ∅, Δ, hv', hd', h₁, h₂⟩

end Scheme

end Trace

end TopologyByExample.Forcing.Capture
