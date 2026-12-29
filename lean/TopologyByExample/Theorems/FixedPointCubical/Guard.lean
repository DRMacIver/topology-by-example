/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Parity
public import TopologyByExample.Theorems.FixedPointCubical.Trim

/-!
# Keeping the test ray fixed during surgery

A displacement can vanish in each coordinate near the corresponding
test level. Every point of a compact set then retains all three signs
relative to the base of the ray, for all small steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}
  {B E Q : Set X} {ρ : Signs} {p : Bits}

/-- Preserve each coordinate near its specified level. -/
def Guard (π : X → Pt) (a : Pt) (w : X → Pt) : Prop :=
  ∀ x i, π x i = a i → ∀ᶠ y in 𝓝 x, w y i = 0

theorem guarded_push (hp : Sheet π) (ha : Fresh a)
    (hs : Orthogonal π S) (ht : Orthogonal π T) (hu : Transverse π S T)
    (σ : Signs) (hk : IsClosed K) (hd : Disjoint T K) :
    ∃ w, Push π S T σ w ∧ Guard π a w ∧ ∀ x ∈ K, ∀ᶠ y in 𝓝 x, w y = 0 := by
  let F (i : Axis) := K ∪ {x | π x i = a i}
  have hf (i : Axis) : IsClosed (F i) := hk.union
    (isClosed_eq ((continuous_apply i).comp hp.continuous) continuous_const)
  have he (i : Axis) : Disjoint (locus π T i) (F i) := by
    apply disjoint_left.mpr
    rintro x hx (hz | hz)
    · exact disjoint_left.mp hd (locus_subset hp ht.compact.isClosed i hx) hz
    exact ha i ((show π x i = a i from hz) ▸ ht.level hx)
  obtain ⟨w, hw, hv⟩ := push_exists hp hs ht hu σ F hf he
  refine ⟨w, hw, fun _ _ hz ↦ hv _ _ (.inr hz), fun x hx ↦ ?_⟩
  filter_upwards [eventually_all.mpr fun i ↦ hv i x (Or.inl hx)] with y hy
  exact funext hy

theorem Guard.signs (h : Guard π a w) (hp : Sheet π) (hw : VectorField w)
    (x : X) (i : Axis) :
    ∀ᶠ p in fine ×ˢ 𝓝 x, dir a (π (move π w p.1 p.2)) i = dir a (π p.2) i := by
  by_cases hi : π x i = a i
  · filter_upwards [hw.coordinate hp tendsto_fst tendsto_snd,
      tendsto_snd.eventually (h x i hi)] with p he hh
    simp [dir, he, hh]
  have hn : dir a (π x) i ≠ none := mt dir_eq.mp (Ne.symm hi)
  have he : ∀ᶠ y in 𝓝 x, dir a (π y) i = dir a (π x) i := by
    filter_upwards [hp.continuous.continuousAt.eventually (dir_eventually a (π x))]
      with y hy
    rw [hy, refineDir]
    cases hu : dir a (π x) i
    · exact (hn hu).elim
    rfl
  filter_upwards [tendsto_snd.eventually he, (hw.limit hp tendsto_fst tendsto_snd).eventually he]
    with p h₁ h₂
  exact h₂.trans h₁.symm

theorem column_iff (a b : Pt) : b ∈ column a ↔
    (∀ i, i ≠ 2 → dir a b i = none) ∧ dir a b 2 ≠ some false := by
  simp only [column, mem_ofPred_eq, dir, side_zero, ne_eq, side_neg, not_lt]
  simp only [eq_comm]

theorem Guard.parity (h : Guard π a w) (hp : Sheet π) (hw : VectorField w)
    (hc : IsCompact Q) :
    ∀ᶠ t in fine, Cubical.parity π a (move π w t '' Q) = Cubical.parity π a Q := by
  have hv := eventually_along hc (fun t y ↦ dir a (π (move π w t y)) = dir a (π y))
    fun x _ ↦ (eventually_all.mpr (h.signs hp hw x)).mono fun _ he ↦ funext he
  filter_upwards [hw.small hp hc, hv] with t hm he
  apply parity_image hm.inj
  intro x hx
  rw [column_iff, column_iff, (he x hx).self_of_nhds]

end TopologyByExample.FixedPointIndex.Cubical
