/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval
public import TopologyByExample.Theorems.CWFixedPoints.Local.Puncture
public import TopologyByExample.Theorems.FixedPointChart
import Mathlib.Topology.UrysohnsLemma

/-!
# Prescribing fixed sets in a chart

Each interval model has a small closed ball containing its fixed set, on
which clipping creates no additional fixed points. A change inside a larger
ball installs the model, leaving the map unchanged near the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] {m : ℕ}

local notation "V" => Fin m → ℝ

/-- Prescribe a continuous map on a closed part of an open set, interpolating
in a chart that contains both images of the open set. -/
theorem prescribe_on_closed [NormalSpace X] {e : V → X} (he : IsOpenEmbedding e)
    {K W : Set X} (hk : IsClosed K) (ho : IsOpen W) (hs : K ⊆ W)
    {f g : C(X, X)} (hf : MapsTo f W (range e)) (hg : MapsTo g W (range e)) :
    ∃ p : C(X, X), MapsTo p W (range e) ∧ EqOn p g K ∧ ∀ x ∉ W, p =ᶠ[𝓝 x] f := by
  classical
  let a := Function.invFun e
  have h (x : X) (hx : x ∈ range e) : e (a x) = x := Function.invFun_eq hx
  have hc : ContinuousOn a (range e) := he.isEmbedding.continuousOn_iff.mpr
    (continuousOn_id.congr h)
  obtain ⟨u, hu, hu', -⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl hk
    (disjoint_compl_left.mono_right hs)
  let t (x : X) := max 0 (2 * u x - 1)
  let p (x : X) := if x ∈ W then
    e (a (f x) + t x • (a (g x) - a (f x))) else f x
  have hp (x : X) (hx : x ∉ W) : p =ᶠ[𝓝 x] f := by
    have hl : u x < 1 / 2 := by rw [hu hx]; norm_num
    filter_upwards [u.continuous.continuousAt.eventually (gt_mem_nhds hl)] with y hy
    have hty : t y = 0 := max_eq_left (by change u y < 1 / 2 at hy; linarith)
    by_cases hw : y ∈ W
    · simp only [p, ite_eq_left hw, hty, zero_smul, add_zero, h _ (hf hw)]
    exact ite_eq_right hw
  have hcp : Continuous p := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x ∈ W
    · have h₁ : ContinuousOn (a ∘ f) W := hc.comp f.continuous.continuousOn hf
      have h₂ : ContinuousOn (a ∘ g) W := hc.comp g.continuous.continuousOn hg
      have ht : Continuous t := by unfold t; fun_prop
      apply ((he.continuous.comp_continuousOn
        (h₁.add (ht.continuousOn.smul (h₂.sub h₁)))).continuousAt (ho.mem_nhds hx)).congr
      filter_upwards [ho.mem_nhds hx] with y hy
      exact (ite_eq_left hy).symm
    exact f.continuous.continuousAt.congr (hp x hx).symm
  refine ⟨⟨p, hcp⟩, ?_, ?_, hp⟩
  · intro x hx
    exact ⟨_, (show p x = _ from ite_eq_left hx).symm⟩
  · intro x hx
    have htx : t x = 1 := by unfold t; rw [hu' hx]; norm_num
    change p x = g x
    simp only [p, ite_eq_left (hs hx), htx, one_smul, add_sub_cancel, h _ (hg (hs hx))]

namespace IntervalModel

/-- Chart data specifying a prescribed interval model. The two possible
extra fixed points from clipping lie outside the closed inner ball. -/
structure Placement (m : ℕ) (M : IntervalModel X) where
  /-- Local coordinates around the prescribed fixed set. -/
  chart : (Fin m → ℝ) → X
  /-- These coordinates are an open embedding in the current space. -/
  embedding : IsOpenEmbedding chart
  /-- A real function giving the parameter along the path. -/
  coord : C(X, ℝ)
  /-- Compatibility on the entire path. -/
  compatible : M.Compatible coord
  /-- The model fits strictly inside the closed ball. -/
  inside : M.locus ⊆ chart '' ball 0 1
  /-- There are no unintended fixed points inside the closed ball. -/
  precise : ∀ x ∈ chart '' closedBall 0 1, M.via coord x = x → x ∈ M.locus

namespace Placement

variable {M : IntervalModel X} (P : M.Placement m)

/-- The set on which the model is prescribed. -/
def core : Set X := P.chart '' closedBall 0 1

/-- A larger ball left available for interpolation. -/
def outer : Set X := P.chart '' closedBall 0 2

theorem locus_subset : M.locus ⊆ P.core :=
  P.inside.trans (image_mono ball_subset_closedBall)

theorem core_subset : P.core ⊆ P.outer :=
  image_mono (closedBall_subset_closedBall one_le_two)

theorem compact_core : IsCompact P.core :=
  (isCompact_closedBall _ _).image P.embedding.continuous

theorem compact_outer : IsCompact P.outer :=
  (isCompact_closedBall _ _).image P.embedding.continuous

theorem realized {g : C(X, X)} (h : EqOn g (M.via P.coord) P.core) : M.Realized g := by
  refine ⟨P.coord, P.compatible, fun x hx ↦ ?_⟩
  filter_upwards [(P.embedding.isOpenMap _ isOpen_ball).mem_nhds (P.inside hx)] with y hy
  exact h (image_mono ball_subset_closedBall hy)

theorem connected_sdiff [T2Space X] (hm : 2 ≤ m) {W : Set X} (hc : IsConnected W)
    (h : P.outer ⊆ W) : IsConnected (W \ P.core) := by
  have hd : 1 < Module.rank ℝ V := by
    rw [rank_fin_fun]
    exact_mod_cast hm
  exact connected_sdiff_chart hd P.embedding hc h

end Placement

end IntervalModel

end TopologyByExample.FixedPointIndex
