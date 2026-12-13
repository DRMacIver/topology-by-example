/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Coordinates
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Interval
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Block

/-!
# Compact parameters for the direction of a graph interval

A block, an offset and a pair of barycentric weights specify a
direction. At a finite block the offset makes the angular coordinate
sensitive to motion along a portion with constant weights. On the
limiting circle the offset disappears.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

/-- A block, an offset and the weight of the next tip. -/
abbrev Code := Block × unitInterval × unitInterval

/-- The coordinate within the current unit arc of the direction space. -/
def mix (d : Code) := avg d.1.val.1 d.2.1 d.2.2

/-- The normalized deficits at the tips. -/
def bary (d : Code) := weights (I d.1) d.2.2

theorem mix_c : Continuous mix := by
  have hr : Continuous (fun d : Code => R d.1) := R_c.comp continuous_fst
  have ht : Continuous (fun d : Code => (d.2.1 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.fst
  have hu : Continuous (fun d : Code => (d.2.2 : ℝ)) :=
    continuous_subtypeVal.comp continuous_snd.snd
  exact ((hu.add (hr.mul ht)).div (continuous_const.add hr)
    (fun d => by change (1 : ℝ) + R d.1 ≠ 0; have : 0 ≤ R d.1 := d.1.val.1.property.1
                 linarith)).subtype_mk _

theorem bary_c : Continuous bary := by
  apply continuous_iff_continuousAt.mpr
  intro d
  have e := ((I_c.comp continuous_fst).continuousAt (x := d)).preimage_mem_nhds
    (isOpen_discrete _ |>.mem_nhds (mem_singleton (I d.1)))
  apply ((weights_c (I d.1)).comp continuous_snd.snd).continuousAt.congr
  filter_upwards [e] with x hx
  exact congrArg (fun i => weights i x.2.2) (show I x.1 = I d.1 from hx).symm

theorem mix_lim {d : Code} (h : R d.1 = 0) : mix d = d.2.2 := by
  apply (avg_eq ..).mpr
  change (d.2.2 : ℝ) + R d.1 * _ = _ * (1 + R d.1)
  rw [h]
  ring

/-- The finite code starting at block k. -/
def code (k : ℕ) (t u : unitInterval) : Code := (block k, t, u)

theorem code_cases (d : Code) : R d.1 = 0 ∨ ∃ k t u, d = code k t u :=
  (block_cases d.1).imp_right fun ⟨k, e⟩ => ⟨k, d.2.1, d.2.2, Prod.ext e rfl⟩

theorem weights_inj {i : L} {u v : unitInterval} (e : weights i u = weights i v) : u = v := by
  have h := congrFun e (i + 1)
  have hn : i + 1 ≠ i := (by decide : ∀ j : L, j + 1 ≠ j) i
  exact Subtype.ext (by simpa [weights, arm, hn] using h)

theorem weights_next {i : L} {u v : unitInterval} (e : weights i u = weights (i + 1) v) :
    u = 1 ∧ v = 0 := by
  have hi := congrFun e i
  have hj := congrFun e (i + 1)
  have hn : i ≠ i + 1 ∧ i ≠ i + 1 + 1 ∧ i + 1 ≠ i + 1 + 1 :=
    (by decide : ∀ j : L, j ≠ j + 1 ∧ j ≠ j + 1 + 1 ∧ j + 1 ≠ j + 1 + 1) i
  simp [weights, arm, hn.1, hn.1.symm, hn.2.1, hn.2.2] at hi hj
  exact ⟨Subtype.ext (show (u : ℝ) = 1 by linarith), Subtype.ext (show (v : ℝ) = 0 by linarith)⟩

theorem bary_mem (d : Code) (i : L) : bary d i ∈ Icc (0 : ℝ) 1 := by
  have h : I d.1 ≠ I d.1 + 1 := (by decide : ∀ j : L, j ≠ j + 1) _
  simp only [bary, weights, Pi.add_apply, arm, Pi.single_apply]
  have hu := d.2.2.property
  split_ifs with h₁ h₂ h₂
  · exact (h (h₁.symm.trans h₂)).elim
  · constructor <;> linarith [hu.1, hu.2]
  · rw [zero_add]
    exact hu
  · norm_num

/-- Coincident positions on the winding ray or on its limiting circle. -/
def Coincide (d e : Code) : Prop :=
  (R d.1 = 0 ∧ R e.1 = 0 ∧ bary d = bary e) ∨
  ∃ (k l : ℕ) (t u s v : unitInterval), d = code k t u ∧ e = code l s v ∧
    (k : ℝ) + mix d = l + (mix e : ℝ)

theorem Coincide.symm {d e : Code} (h : Coincide d e) : Coincide e d := by
  rcases h with ⟨x, y, z⟩ | ⟨k, l, t, u, s, v, hd, he, hm⟩
  · exact Or.inl ⟨y, x, z.symm⟩
  · exact Or.inr ⟨l, k, s, v, t, u, he, hd, hm.symm⟩

theorem mix_zero (k : ℕ) : mix (code k 0 0) = 0 := by
  apply (avg_eq ..).mpr
  change 0 + _ * (0 : ℝ) = 0 * _
  ring

theorem mix_one (k : ℕ) : mix (code k 1 1) = 1 := by
  apply (avg_eq ..).mpr
  change 1 + _ * (1 : ℝ) = 1 * _
  ring

theorem blocks_eq {k l : ℕ} {t s : unitInterval} (h : (k : ℝ) + t = l + (s : ℝ)) :
    (k = l ∧ t = s) ∨ (l = k + 1 ∧ t = 1 ∧ s = 0) ∨ (k = l + 1 ∧ t = 0 ∧ s = 1) := by
  have t₀ := t.property.1
  have t₁ := t.property.2
  have s₀ := s.property.1
  have s₁ := s.property.2
  rcases lt_trichotomy k l with hl | rfl | hg
  · have he : (k : ℝ) + 1 ≤ l := by exact_mod_cast hl
    exact Or.inr (Or.inl ⟨by exact_mod_cast (show (l : ℝ) = k + 1 by linarith),
      Subtype.ext (show (t : ℝ) = 1 by linarith), Subtype.ext (show (s : ℝ) = 0 by linarith)⟩)
  · exact Or.inl ⟨rfl, Subtype.ext (add_left_cancel h)⟩
  · have he : (l : ℝ) + 1 ≤ k := by exact_mod_cast hg
    exact Or.inr (Or.inr ⟨by exact_mod_cast (show (k : ℝ) = l + 1 by linarith),
      Subtype.ext (show (t : ℝ) = 0 by linarith), Subtype.ext (show (s : ℝ) = 1 by linarith)⟩)

theorem coincide_finite {k l : ℕ} {t u s v : unitInterval} (h : (k : ℝ) + t = l + (s : ℝ))
    (hw : weights k u = weights l v) : Coincide (code k t u) (code l s v) := by
  refine Or.inr ⟨k, l, t, u, s, v, rfl, rfl, ?_⟩
  rcases blocks_eq h with ⟨rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · rw [weights_inj hw]
  · rw [Nat.cast_add, Nat.cast_one] at hw
    obtain ⟨rfl, rfl⟩ := weights_next hw
    rw [mix_one, mix_zero]
    simp
  · rw [Nat.cast_add, Nat.cast_one] at hw
    obtain ⟨rfl, rfl⟩ := weights_next hw.symm
    rw [mix_one, mix_zero]
    simp

/-- A continuous choice of the common output of a closed relation
on a compact parameter space. -/
theorem factor_closed {Y Z Q : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    [TopologicalSpace Q] [CompactSpace Z] (E : Y → Z → Prop)
    (hc : IsClosed {p : Y × Z | E p.1 p.2}) (hs : ∀ y, ∃ z, E y z)
    (f : Z → Q) (hf : Continuous f)
    (hu : ∀ y z z', E y z → E y z' → f z = f z') :
    ∃ g : Y → Q, Continuous g ∧ ∀ y z, E y z → g y = f z := by
  choose s hs using hs
  refine ⟨fun y => f (s y), ?_, fun y z hz => hu y _ _ (hs y) hz⟩
  apply continuous_iff_isClosed.mpr
  intro C hC
  have he : (fun y => f (s y)) ⁻¹' C =
      Prod.fst '' ({p : Y × Z | E p.1 p.2} ∩ Prod.snd ⁻¹' (f ⁻¹' C)) := by
    ext y
    constructor
    · exact fun h => ⟨(y, s y), ⟨hs y, h⟩, rfl⟩
    · rintro ⟨⟨y, z⟩, ⟨hy, hz⟩, rfl⟩
      exact (show f (s y) ∈ C by rw [hu y _ _ (hs y) hy]; exact hz)
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ (hc.inter ((hC.preimage hf).preimage continuous_snd))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
