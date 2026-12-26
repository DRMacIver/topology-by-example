/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Extension
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseMap

/-!
# The separative order on a fixed presentation

At an antichain step we want to retain all the actual pairs of
conditions and names. We saturate the preorder, keeping its points
and all generic filters unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- The separative preorder. -/
def Below (P : ForcingPoset V) (p q : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ q ∈ P.P ∧ Reduces P P p q

/-- The forcing already carries its separative preorder. -/
def Normal (P : ForcingPoset V) : Prop :=
  ∀ ⦃p q⦄, Below P p q → P.Le p q

/-- Bounded definability of the separative preorder. -/
theorem def_below (P : ForcingPoset V) : Definable2 V (Below P) := by
  have hp := P.P_mem
  unfold Below Reduces
  zfdef [definable_le P, def_compat P]

/-- Inclusion of the original relation. -/
theorem below (hl : P.Le p q) : Below P p q :=
  ⟨hl.mem_left, hl.mem_right, fun _ hr hv ↦ ⟨_, hr, .refl hr, hv.trans hl⟩⟩

/-- Membership of a principal value is the separative comparison. -/
theorem below_iff (hq : q ∈ P.P) : Below P p q ↔ p ∈ shadow P P q :=
  by rw [mem_shadow, Below, and_iff_right hq]

namespace Below

/-- Pull a common lower bound back to the original order. -/
theorem refine (hx : Below P r p) (hy : Below P r q) :
    ∃ s ∈ P.P, P.Le s r ∧ P.Le s p ∧ P.Le s q := by
  obtain ⟨u, hu, hur, hup⟩ := hx.2.2 _ hx.1 (.refl hx.1)
  obtain ⟨s, hs, hsu, hsq⟩ := hy.2.2 _ hu hur
  exact ⟨_, hs, hsu.trans hur, hsu.trans hup, hsq⟩

/-- Transitivity of the separative comparison. -/
theorem trans (hp : Below P p q) (hq : Below P q r) : Below P p r := by
  refine ⟨hp.1, hq.2.1, fun x hx hl ↦ ?_⟩
  obtain ⟨y, hy, hyx, hyq⟩ := hp.2.2 _ hx hl
  obtain ⟨z, hz, hzy, hzr⟩ := hq.2.2 _ hy hyq
  exact ⟨_, hz, hzy.trans hyx, hzr⟩

/-- The weaker condition belongs to every generic containing the stronger one. -/
theorem upward (hp : Below P p q) (hg : IsGeneric P G) (hv : p ∈ G) : q ∈ G :=
  (hit_shadow hg hp.2.1).mp ⟨_, hv, mem_shadow.mpr ⟨hp.1, hp.2.2⟩⟩

end Below

/-- Saturate the order while retaining the original set of conditions. -/
def saturated (P : ForcingPoset V) : ForcingPoset V where
  P := P.P
  le := ZFSet.pairSep (Below P) P.P P.P
  one := P.one
  P_mem := P.P_mem
  le_mem := pairSep_mem (def_below P) P.P_mem P.P_mem
  one_mem := P.one_mem
  one_mem_P := P.one_mem_P
  le_subset := Filling.pairSep_subset
  le_refl := fun _ hp ↦ Filling.pair_mem_pairSep.mpr ⟨hp, hp, below (.refl hp)⟩
  le_trans := fun _ _ _ hl hk ↦ Filling.pair_mem_pairSep.mpr ⟨(Filling.pair_mem_pairSep.mp hl).1,
    (Filling.pair_mem_pairSep.mp hk).2.1,
    ((Filling.pair_mem_pairSep.mp hl).2.2.trans (Filling.pair_mem_pairSep.mp hk).2.2)⟩
  le_one := fun _ hp ↦ Filling.pair_mem_pairSep.mpr ⟨hp, P.one_mem_P, below (P.le_one _ hp)⟩

/-- Read the saturated order. -/
theorem sat_le : (saturated P).Le p q ↔ Below P p q :=
  ⟨fun h ↦ (Filling.pair_mem_pairSep.mp h).2.2,
    fun h ↦ Filling.pair_mem_pairSep.mpr ⟨h.1, h.2.1, h⟩⟩

/-- Compatibility is unchanged. -/
theorem sat_compat : (saturated P).Compat p q ↔ P.Compat p q := by
  constructor
  · rintro ⟨r, -, hp, hq⟩
    obtain ⟨s, hs, -, hv⟩ := (sat_le.mp hp).refine (sat_le.mp hq)
    exact ⟨s, hs, hv⟩
  rintro ⟨r, hr, hp, hq⟩
  exact ⟨_, hr, sat_le.mpr (below hp), sat_le.mpr (below hq)⟩

/-- Saturation makes the forcing separative. -/
theorem sat_normal (P : ForcingPoset V) : Normal (saturated P) :=
  fun _ _ h ↦ sat_le.mpr ⟨h.1, h.2.1, fun _ hr hl ↦ sat_compat.mp
    (h.2.2 _ hr (sat_le.mpr (below hl)))⟩

/-- The saturation has exactly the same generic filters. -/
theorem sat_generic : IsGeneric (saturated P) G ↔ IsGeneric P G := by
  constructor
  · intro h
    have hr (p q : ZFSet.{u}) (hp : p ∈ G) (hq : q ∈ G) :
        ∃ s ∈ G, P.Le s p ∧ P.Le s q := by
      obtain ⟨r, hr, h₁, h₂⟩ := h.directed hp hq
      have hpv := trans P.P_mem (show p ∈ P.P from h.subset hp)
      have hqv := trans P.P_mem (show q ∈ P.P from h.subset hq)
      have hd : Definable1 V fun t ↦ P.Le t p ∧ P.Le t q := by zfdef [definable_le P]
      obtain ⟨s, hs, hv, -⟩ := h.meets_definable_denseBelow hr hd fun t _ hl ↦ by
        obtain ⟨s, hs, hst, hv⟩ := (sat_le.mp (hl.trans h₁)).refine (sat_le.mp (hl.trans h₂))
        exact ⟨_, hs, sat_le.mpr (below hst), hv⟩
      exact ⟨_, hs, hv⟩
    refine ⟨⟨h.subset, h.one_mem,
      fun _ _ hp hq hl ↦ h.upward hp hq (sat_le.mpr (below hl)), fun _ _ ↦ hr _ _⟩, ?_⟩
    intro D hd hv
    exact h.meets_dense D hd fun _ hp ↦ (hv _ hp).imp fun _ hx ↦
      ⟨hx.1, sat_le.mpr (below hx.2)⟩
  intro h
  refine ⟨⟨h.subset, h.one_mem, fun _ _ hp _ hl ↦ (sat_le.mp hl).upward h hp, ?_⟩, ?_⟩
  · intro p q hp hq
    obtain ⟨r, hr, h₁, h₂⟩ := h.directed hp hq
    exact ⟨_, hr, sat_le.mpr (below h₁), sat_le.mpr (below h₂)⟩
  intro D hd hv
  have hd' : Definable1 V fun p ↦ ∃ q ∈ D, P.Le p q := by zfdef [definable_le P]
  obtain ⟨p, hp, ⟨q, hq, hl⟩, -⟩ := h.meets_definable_denseBelow h.one_mem hd' fun p hp _ ↦ by
    obtain ⟨q, hq, hl⟩ := hv _ hp
    obtain ⟨r, hr, hrq, hrp⟩ := (sat_le.mp hl).2.2 _ (sat_le.mp hl).1
      (.refl (sat_le.mp hl).1)
    exact ⟨_, hr, hrp, _, hq, hrq⟩
  exact ⟨_, h.upward hp hl.mem_right hl, hq⟩

end TopologyByExample.Forcing.CaptureThreads
