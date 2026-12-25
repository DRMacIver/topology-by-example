/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SineLoopContinua
public import TopologyByExample.OpenProblems.Resolved.SetFamilies
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic

/-!
# The families of subcontinua of the sine loop

The subcontinua of the sine loop which occur in the list depend continuously on their parameters.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

public noncomputable instance : Nonempty Loop := ⟨bar 0⟩

theorem fam_seg : Fam {p : ℝ × ℝ | -1 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1} fun p ↦ seg p.1 p.2 := by
  refine fam_of_graph ?_ ?_
  · have h1 : IsClosed {p : (ℝ × ℝ) × Loop | At 1 p.2} :=
      isClosed_at.preimage (f := fun p : (ℝ × ℝ) × Loop ↦ ((1 : ℝ), p.2)) (by fun_prop)
    have h2 := continuous_height
    have h3 : IsClosed {p : (ℝ × ℝ) × Loop | p.1.1 ≤ height p.2} :=
      isClosed_le (by fun_prop) (by fun_prop)
    have h4 : IsClosed {p : (ℝ × ℝ) × Loop | height p.2 ≤ p.1.2} :=
      isClosed_le (by fun_prop) (by fun_prop)
    exact h1.inter (h3.inter h4)
  · rintro ⟨c, d⟩ ⟨hc, hcd, hd⟩ O hO ⟨x, ⟨hx, hx'⟩, hxO⟩
    have h1 := continuous_bar
    refine ⟨fun p ↦ bar (max p.1 (min (height x) p.2)),
      (by fun_prop : Continuous _).continuousWithinAt, ?_, ?_⟩
    · change bar (max c (min (height x) d)) ∈ O
      rwa [min_eq_left hx'.2, max_eq_right hx'.1, ← (at_one_iff x).1 hx]
    · filter_upwards [self_mem_nhdsWithin] with p hp
      have h2 : max p.1 (min (height x) p.2) ∈ Icc p.1 p.2 :=
        ⟨le_max_left _ _, max_le hp.2.1 (min_le_right _ _)⟩
      exact bar_mem_seg ⟨hp.1.trans h2.1, h2.2.trans hp.2.2⟩ h2

theorem isClosed_graph_ray : IsClosed {p : (ℝ × ℝ) × Loop | p.2 ∈ ray p.1.1 p.1.2} := by
  have h1 : IsClosed ({q : Icc (0 : ℝ) 1 × (ℝ × ℝ) × Loop | At q.1.val q.2.2} ∩
      ({q | q.2.1.1 ≤ q.1.val} ∩ {q | q.1.val ≤ q.2.1.2})) :=
    (isClosed_at.preimage (f := fun q : Icc (0 : ℝ) 1 × (ℝ × ℝ) × Loop ↦ (q.1.val, q.2.2))
      (by fun_prop)).inter ((isClosed_le (by fun_prop) (by fun_prop)).inter
      (isClosed_le (by fun_prop) (by fun_prop)))
  convert! isClosedMap_snd_of_compactSpace _ h1 using 1
  ext p
  constructor
  · rintro ⟨β, h, h'⟩
    exact ⟨(⟨β, h'.mem⟩, p), ⟨h', h.1, h.2⟩, rfl⟩
  · rintro ⟨⟨β, q⟩, ⟨h', h1, h2⟩, rfl⟩
    exact ⟨β, ⟨h1, h2⟩, h'⟩

theorem continuousAt_phi {β : ℝ} (h : β < 1) : ContinuousAt phi β :=
  continuousOn_phi.continuousAt (isOpen_Iio.mem_nhds h)

theorem fam_ray : Fam {p : ℝ × ℝ | 0 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1 ∧ p.1 < 1}
    fun p ↦ ray p.1 p.2 := by
  refine fam_of_graph isClosed_graph_ray ?_
  rintro ⟨a, b⟩ ⟨ha, hab, hb, ha1⟩ O hO ⟨x, ⟨β, hβ, hx⟩, hxO⟩
  dsimp only at *
  obtain ⟨β, hβ, hβ1, hβO⟩ : ∃ β, β ∈ Icc a b ∧ β < 1 ∧ phi β ∈ O := by
    rcases (hβ.2.trans hb).lt_or_eq with h1 | rfl
    · exact ⟨β, hβ, h1, (at_iff ⟨ha.trans hβ.1, h1⟩ x).1 hx ▸ hxO⟩
    · obtain ⟨γ, hγ, h2⟩ := exists_phi_mem hO hx hxO ha1
      exact ⟨γ, ⟨((le_max_right _ _).trans_lt hγ.1).le, hγ.2.le.trans hβ.2⟩, hγ.2, h2⟩
  have h1 : max a (min β b) = β := by rw [min_eq_left hβ.2, max_eq_right hβ.1]
  have h2 : ContinuousAt (fun p : ℝ × ℝ ↦ max p.1 (min β p.2)) (a, b) := by fun_prop
  have h3 : ContinuousAt (fun p : ℝ × ℝ ↦ phi (max p.1 (min β p.2))) (a, b) :=
    ContinuousAt.comp (f := fun p : ℝ × ℝ ↦ max p.1 (min β p.2)) (g := phi)
      (continuousAt_phi (by rwa [h1])) h2
  refine ⟨_, h3.continuousWithinAt, by rwa [h1], ?_⟩
  have h4 : ∀ᶠ p : ℝ × ℝ in 𝓝 (a, b), max p.1 (min β p.2) < 1 :=
    h2.eventually_lt continuousAt_const (by rwa [h1])
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds h4] with p hp h5
  exact mem_ray ⟨hp.1.trans (le_max_left _ _), h5⟩
    ⟨le_max_left _ _, max_le hp.2.1 (min_le_right _ _)⟩

theorem fam_tail : Fam (Icc (0 : ℝ) 1) fun b ↦ ray b 1 := by
  refine fam_of_graph (isClosed_graph_ray.preimage
    (f := fun p : ℝ × Loop ↦ ((p.1, (1 : ℝ)), p.2)) (by fun_prop)) ?_
  rintro b ⟨hb0, hb1⟩ O hO ⟨x, ⟨β, hβ, hx⟩, hxO⟩
  rcases hβ.2.lt_or_eq with h1 | rfl
  · have h2 : ContinuousAt (fun v : ℝ ↦ max v β) b := by fun_prop
    have h0 : max b β = β := max_eq_right hβ.1
    have h3 : ContinuousAt (fun v : ℝ ↦ phi (max v β)) b :=
      ContinuousAt.comp (f := fun v : ℝ ↦ max v β) (g := phi) (continuousAt_phi (by rwa [h0])) h2
    refine ⟨_, h3.continuousWithinAt, ?_, ?_⟩
    · rwa [h0, ← (at_iff ⟨hb0.trans hβ.1, h1⟩ x).1 hx]
    · have h4 : ∀ᶠ v : ℝ in 𝓝 b, max v β < 1 :=
        h2.eventually_lt continuousAt_const (by rwa [h0])
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds h4] with v hv h5
      exact mem_ray ⟨hv.1.trans (le_max_left _ _), h5⟩ ⟨le_max_left _ _, h5.le⟩
  · refine ⟨fun _ ↦ x, continuousWithinAt_const, hxO, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with v hv using ⟨1, ⟨hv.2, le_rfl⟩, hx⟩

/-- The parameters of the parts of the bar. -/
@[expose] public def PSeg : Set (ℝ × ℝ) := {p | -1 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1}

/-- The parameters of the arcs of the ray. -/
@[expose] public def PRay : Set (ℝ × ℝ) := {p | 0 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1 ∧ p.1 < 1}

/-- The parameters of the parts of the bar with an arc attached. -/
@[expose] public def PExt : Set (ℝ × ℝ × ℝ) :=
  {p | (-1 ≤ p.1 ∧ p.1 ≤ 0) ∧ (0 ≤ p.2.1 ∧ p.2.1 ≤ 1) ∧ 0 ≤ p.2.2 ∧ p.2.2 ≤ 1}

/-- The parameters of the complements of an arc of the ray. -/
@[expose] public def PTwo : Set (ℝ × ℝ) := {p | 0 ≤ p.1 ∧ p.1 ≤ p.2 ∧ p.2 ≤ 1}

/-- The parts of the bar. -/
public noncomputable def cSeg (p : ℝ × ℝ) : SubcontinuumHyperspace Loop := mkC (seg p.1 p.2)

/-- The arcs of the ray. -/
public noncomputable def cRay (p : ℝ × ℝ) : SubcontinuumHyperspace Loop := mkC (ray p.1 p.2)

/-- The parts of the bar with an arc attached. -/
public noncomputable def cExt (p : ℝ × ℝ × ℝ) : SubcontinuumHyperspace Loop :=
  mkC (seg p.1 p.2.1 ∪ ray 0 p.2.2)

/-- The complements of an arc of the ray. -/
public noncomputable def cTwo (p : ℝ × ℝ) : SubcontinuumHyperspace Loop :=
  mkC (ray 0 p.1 ∪ ray p.2 1)

theorem seg_ok {p : ℝ × ℝ} (h : p ∈ PSeg) :
    IsClosed (seg p.1 p.2) ∧ IsConnected (seg p.1 p.2) :=
  ⟨isClosed_seg _ _, isConnected_seg h.1 h.2.1 h.2.2⟩

theorem ray_ok {p : ℝ × ℝ} (h : p ∈ PRay) :
    IsClosed (ray p.1 p.2) ∧ IsConnected (ray p.1 p.2) :=
  ⟨isClosed_ray _ _, isConnected_ray h.1 h.2.1 h.2.2.1⟩

theorem bar_zero_mem {b : ℝ} (hb : 0 ≤ b) : bar 0 ∈ ray 0 b :=
  phi_zero ▸ mem_ray ⟨le_rfl, one_pos⟩ ⟨le_rfl, hb⟩

theorem ext_ok {p : ℝ × ℝ × ℝ} (h : p ∈ PExt) :
    IsClosed (seg p.1 p.2.1 ∪ ray 0 p.2.2) ∧ IsConnected (seg p.1 p.2.1 ∪ ray 0 p.2.2) :=
  ⟨(isClosed_seg _ _).union (isClosed_ray _ _), IsConnected.union
    ⟨bar 0, bar_mem_seg ⟨by norm_num, zero_le_one⟩ ⟨h.1.2, h.2.1.1⟩, bar_zero_mem h.2.2.1⟩
    (isConnected_seg h.1.1 (h.1.2.trans h.2.1.1) h.2.1.2) (isConnected_ray le_rfl h.2.2.1 h.2.2.2)⟩

theorem two_ok {p : ℝ × ℝ} (h : p ∈ PTwo) :
    IsClosed (ray 0 p.1 ∪ ray p.2 1) ∧ IsConnected (ray 0 p.1 ∪ ray p.2 1) :=
  ⟨(isClosed_ray _ _).union (isClosed_ray _ _), IsConnected.union
    ⟨bar 0, bar_zero_mem h.1, 1, ⟨h.2.2, le_rfl⟩, at_one_bar 0⟩
    (isConnected_ray le_rfl h.1 (h.2.1.trans h.2.2))
    (isConnected_ray (h.1.trans h.2.1) h.2.2 le_rfl)⟩

public theorem cSeg_val {p : ℝ × ℝ} (h : p ∈ PSeg) : (cSeg p).val.val = seg p.1 p.2 :=
  mkC_val (seg_ok h).1 (seg_ok h).2

public theorem cRay_val {p : ℝ × ℝ} (h : p ∈ PRay) : (cRay p).val.val = ray p.1 p.2 :=
  mkC_val (ray_ok h).1 (ray_ok h).2

public theorem cExt_val {p : ℝ × ℝ × ℝ} (h : p ∈ PExt) :
    (cExt p).val.val = seg p.1 p.2.1 ∪ ray 0 p.2.2 := mkC_val (ext_ok h).1 (ext_ok h).2

public theorem cTwo_val {p : ℝ × ℝ} (h : p ∈ PTwo) : (cTwo p).val.val = ray 0 p.1 ∪ ray p.2 1 :=
  mkC_val (two_ok h).1 (two_ok h).2

public theorem continuousOn_cSeg : ContinuousOn cSeg PSeg :=
  fam_seg.continuousOn_mkC fun _ h ↦ seg_ok h

public theorem continuousOn_cRay : ContinuousOn cRay PRay :=
  fam_ray.continuousOn_mkC fun _ h ↦ ray_ok h

public theorem continuousOn_cExt : ContinuousOn cExt PExt := by
  refine Fam.continuousOn_mkC (Fam.union ?_ ?_) fun _ h ↦ ext_ok h
  · exact fam_seg.comp (g := fun p : ℝ × ℝ × ℝ ↦ (p.1, p.2.1)) (by fun_prop)
      fun p h ↦ ⟨h.1.1, h.1.2.trans h.2.1.1, h.2.1.2⟩
  · exact fam_ray.comp (g := fun p : ℝ × ℝ × ℝ ↦ ((0 : ℝ), p.2.2)) (by fun_prop)
      fun p h ↦ ⟨le_rfl, h.2.2.1, h.2.2.2, one_pos⟩

public theorem continuousOn_cTwo : ContinuousOn cTwo PTwo := by
  refine Fam.continuousOn_mkC (Fam.union ?_ ?_) fun _ h ↦ two_ok h
  · exact fam_ray.comp (g := fun p : ℝ × ℝ ↦ ((0 : ℝ), p.1)) (by fun_prop)
      fun p h ↦ ⟨le_rfl, h.1, h.2.1.trans h.2.2, one_pos⟩
  · exact fam_tail.comp (g := fun p : ℝ × ℝ ↦ p.2) (by fun_prop)
      fun p h ↦ ⟨h.1.trans h.2.1, h.2.2⟩

end TopologyByExample.OpenProblems.Resolved.SineLoop
