/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.NoNew.Projection
public import TopologyByExample.Forcing.Capture.Mixed.Masters.Bounded

/-!
# Bounded formulas for trace extension

A prescribed trace and the projection condition for extending it
can be tested using only the orders, the inner model, the earlier
models and the traces. In particular the extension can be chosen
inside the next outer model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureMarks (Predense predense_iff pure_predense)

/-- The trace test in terms of sets of conditions and relations. -/
def Valid (B L K g : ZFSet.{u}) :=
  (∀ p ∈ g, p ∈ B ∧ p ∈ K) ∧
    (∀ p ∈ g, ∀ q ∈ K, ZFSet.pair p q ∈ L → q ∈ g) ∧
    ∀ D ∈ K, D ⊆ B → (∀ p ∈ B, ∃ q ∈ D, ZFSet.pair q p ∈ L) → ∃ q ∈ D, q ∈ g

/-- The bounded form of the trace test. -/
theorem pure_valid (B L K g : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Valid (ρ B) (ρ L) (ρ K) (ρ g) :=
  (.and (.ball g ((PureDelta0.mem 0 (B + 1)).and (PureDelta0.mem 0 (K + 1))))
    ((PureDelta0.ball g (.ball (K + 1) ((PureDelta0.pair_mem 1 0 (L + 2)).imp
      (PureDelta0.mem 0 (g + 2))))).and (.ball K ((PureDelta0.subset 0 (B + 1)).imp
        ((PureDelta0.ball (B + 1) (.bex 1 (PureDelta0.pair_mem 0 1 (L + 3)))).imp
          (.bex 0 (PureDelta0.mem 0 (g + 2))))))))

/-- The bounded test is equivalent to the trace assertion. -/
theorem valid_iff : Valid P.P P.le K g ↔ Trace P K g :=
  ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.sub, h.up, h.meets⟩⟩

/-- The model and trace requirements imposed on a lower bound. -/
def Fit (B L T g p : ZFSet.{u}) :=
  p ∈ B ∧ (∀ q ∈ g, ZFSet.pair p q ∈ L) ∧ ∀ N ∈ T, Predense B L N p

/-- The lower bound and master requirements are bounded. -/
theorem pure_fit (B L T g p : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Fit (ρ B) (ρ L) (ρ T) (ρ g) (ρ p) :=
  (PureDelta0.mem p B).and ((PureDelta0.ball g (PureDelta0.pair_mem (p + 1) 0 (L + 1))).and
    (.ball T (pure_predense (B + 1) (L + 1) 0 (p + 1))))

/-- The lower bound and master test characterizes the event. -/
theorem fit_iff : Fit P.P P.le T g p ↔ p ∈ event P T g := by
  rw [event, ZFSet.mem_inter, mem_masters, mem_bounds]
  exact ⟨fun h ↦ ⟨⟨h.1, fun _ hn ↦ predense_iff.mp (h.2.2 _ hn)⟩, h.1, h.2.1⟩,
    fun h ↦ ⟨h.2.1, h.2.2, fun _ hn ↦ predense_iff.mpr (h.1.2 _ hn)⟩⟩

/-- Every suitable lower bound can be strengthened into a bound for the new trace. -/
def Extensible (B L Y J T g f : ZFSet.{u}) :=
  ∀ p ∈ B, Fit B L T g p → ∃ r ∈ Y, ZFSet.pair r p ∈ J ∧ ∀ q ∈ f, ZFSet.pair r q ∈ J

/-- The uniform extension assertion is bounded. -/
theorem pure_extensible (B L Y J T g f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Extensible (ρ B) (ρ L) (ρ Y) (ρ J) (ρ T) (ρ g) (ρ f) :=
  .ball B ((pure_fit (B + 1) (L + 1) (T + 1) (g + 1) 0).imp
    (.bex (Y + 1) ((PureDelta0.pair_mem 0 1 (J + 2)).and
      (.ball (f + 2) (PureDelta0.pair_mem 1 0 (J + 3))))))

/-- The bounded assertion characterizes the Boolean projection. -/
theorem extensible_iff : Extensible P.P P.le Q.P Q.le T g f ↔ Projects P Q T g f := by
  constructor
  · intro h p hp
    refine mem_cover.mpr ⟨(mem_bounds.mp (ZFSet.mem_inter.mp hp).2).1, fun q hq hl ↦ ?_⟩
    obtain ⟨hm, hb⟩ := ZFSet.mem_inter.mp hp
    have hh : q ∈ event P T g := ZFSet.mem_inter.mpr ⟨(masters_value P T).down hl hm,
      mem_bounds.mpr ⟨hq, fun _ h ↦ hl.trans ((mem_bounds.mp hb).2 _ h)⟩⟩
    obtain ⟨r, hr, hrq, hf⟩ := h q hq (fit_iff.mpr hh)
    exact ⟨_, mem_bounds.mpr ⟨hr, hf⟩, _, hr, hrq, .refl hr⟩
  intro h p hp hh
  obtain ⟨a, ha, r, hr, hrp, hra⟩ := (mem_cover.mp (h (fit_iff.mp hh))).2 _ hp (.refl hp)
  exact ⟨_, hr, hrp, fun _ hq ↦ hra.trans ((mem_bounds.mp ha).2 _ hq)⟩

end TopologyByExample.Forcing.CaptureNoNew
