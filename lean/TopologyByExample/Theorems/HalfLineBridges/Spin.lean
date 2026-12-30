/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Alternate
public import TopologyByExample.Theorems.HalfLineBridges.RegularPoints
import Mathlib.Tactic.NormNum

/-!
# Starting a path from an alternative limit on a circle

From a point outside the circle approached by one side of an
open arc, we may travel once around the circle to any prescribed
point. Only one endpoint of the real interval can belong to the
circle, so a full turn is allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

attribute [local instance] Bands.two_pos

variable {Y : Type*} [TopologicalSpace Y] {f : Loop → Y}

/-- Read a circle in real coordinates of period two. -/
def lift (f : Loop → Y) (t : ℝ) := f (t : Loop)

theorem lift_continuous (h : IsOpenEmbedding f) : Continuous (lift f) :=
  h.continuous.comp (AddCircle.continuous_mk' _)

theorem lift_inj (h : IsOpenEmbedding f) (a : ℝ) : InjOn (lift f) (Ico a (a + 2)) :=
  fun _ hu _ hv he ↦ AddCircle.injOn_coe_Ico 2 a hu hv (h.injective he)

theorem lift_base (h : IsOpenEmbedding f) : InjOn (lift f) (Ico (-1 : ℝ) 1) := by
  convert lift_inj h (-1) using 1
  norm_num

theorem lift_right (h : IsOpenEmbedding f) (a : ℝ) : InjOn (lift f) (Ioc a (a + 2)) := by
  intro s hs t ht he
  exact (AddCircle.coe_eq_coe_iff_of_mem_Ioc hs ht).mp (h.injective he)

theorem spin (h : IsOpenEmbedding f) {v : Loop} {a : ℝ} {x : Y}
    (hl : Tendsto (lift f) (𝓝[>] a) (𝓝 x)) (hx : x ∉ range f) :
    Passage x (f v) (insert x (range f)) := by
  let b := AddCircle.equivIoc 2 a v
  have hb : b.val ∈ Ioc a (a + 2) := b.property
  have he : lift f b.val = f v := congrArg f AddCircle.coe_equivIoc
  have hu : Ioo a b.val ⊆ Ioc a (a + 2) := fun _ ht ↦ ⟨ht.1, ht.2.le.trans hb.2⟩
  have hr : Tendsto (lift f) (𝓝[<] b.val) (𝓝 (f v)) :=
    he ▸ ((lift_continuous h).tendsto b.val).mono_left nhdsWithin_le_nhds
  refine (ends hb.1 (lift_continuous h) ((lift_right h a).mono hu) hl hr
    (fun _ _ eq ↦ hx ⟨_, eq⟩) (fun t ht eq ↦ ht.2.ne
      (lift_right h a (hu ht) hb (eq.trans he.symm))) (fun eq ↦ hx ⟨_, eq.symm⟩)).mono ?_
  rintro y (rfl | rfl | ⟨u, -, rfl⟩)
  · exact .inl rfl
  · exact .inr (mem_range_self v)
  exact .inr (mem_range_self (u : Loop))

theorem spin_back (h : IsOpenEmbedding f) {v : Loop} {b : ℝ} {y : Y}
    (hr : Tendsto (lift f) (𝓝[<] b) (𝓝 y)) (hy : y ∉ range f) :
    Passage (f v) y (insert y (range f)) := by
  let a := AddCircle.equivIco 2 (b - 2) v
  have ha : a.val ∈ Ico (b - 2) b := by
    simpa using a.property
  have he : lift f a.val = f v := congrArg f AddCircle.coe_equivIco
  have hi : InjOn (lift f) (Ico (b - 2) b) := by simpa using lift_inj h (b - 2)
  have hu : Ioo a.val b ⊆ Ico (b - 2) b := fun _ ht ↦ ⟨ha.1.trans ht.1.le, ht.2⟩
  have hl : Tendsto (lift f) (𝓝[>] a.val) (𝓝 (f v)) :=
    he ▸ ((lift_continuous h).tendsto a.val).mono_left nhdsWithin_le_nhds
  refine (ends ha.2 (lift_continuous h) (hi.mono hu) hl hr
    (fun t ht eq ↦ ht.1.ne (hi (hu ht) ha (eq.trans he.symm)).symm)
    (fun _ _ eq ↦ hy ⟨_, eq⟩) (fun eq ↦ hy ⟨_, eq⟩)).mono ?_
  rintro z (rfl | rfl | ⟨u, -, rfl⟩)
  · exact .inr (mem_range_self v)
  · exact .inl rfl
  exact .inr (mem_range_self (u : Loop))

end Paths

end TopologyByExample.HalfLineBridges
