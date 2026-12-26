/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# Simultaneous uniform and countable coordinate constraints

Start with a closed uniform ball and fix the centre on a countable set.
After choosing a new centre strictly inside the ball, keep its values on
an extra countable set and shrink the radius. The centres converge uniformly.
Their continuous limit meets every constraint imposed at a finite stage.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpReal

variable {X : Type} [TopologicalSpace X]

private structure Cell (X : Type) [TopologicalSpace X] where
  f : CpSpace X
  r : ℝ
  hr : 0 < r
  E : Set X
  hc : E.Countable

private def Cell.region (c : Cell X) : Set (CpSpace X) :=
  {u | (∀ x, |u.val x - c.f.val x| ≤ c.r) ∧ ∀ x ∈ c.E, u.val x = c.f.val x}

private theorem Cell.mem_region (c : Cell X) : c.f ∈ c.region :=
  ⟨fun _ ↦ by simpa only [sub_self, abs_zero] using c.hr.le, fun _ _ ↦ rfl⟩

private theorem intersection (b : ℕ → Cell X)
    (hs : Antitone (fun n ↦ (b n).region))
    (ht : ∀ ε > 0, ∀ᶠ n in atTop, (b n).r < ε) : ∃ f, ∀ n, f ∈ (b n).region := by
  let F (n : ℕ) := (b n).f.val
  have hb (n m : ℕ) (h : n ≤ m) : (b m).f ∈ (b n).region := hs h (b m).mem_region
  have lim (x : X) : ∃ t, Tendsto (fun n ↦ F n x) atTop (𝓝 t) := by
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff'.mpr fun ε hε ↦ ?_)
    obtain ⟨n, hn⟩ := (ht ε hε).exists
    refine ⟨n, fun m hm ↦ ?_⟩
    rw [Real.dist_eq]
    exact ((hb n m hm).1 x).trans_lt hn
  choose f hf using lim
  have hn (n : ℕ) (x : X) : dist (f x) (F n x) ≤ (b n).r := by
    refine le_of_tendsto ((hf x).dist tendsto_const_nhds) ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    rw [Real.dist_eq]
    exact (hb n m hm).1 x
  have hu : TendstoUniformly F f atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_
    filter_upwards [ht ε hε] with n h x
    exact (hn n x).trans_lt h
  have hc : Continuous f :=
    hu.continuous (Eventually.of_forall fun n ↦ (b n).f.property).frequently
  refine ⟨⟨f, hc⟩, fun n ↦ ⟨fun x ↦ ?_, fun x hx ↦ ?_⟩⟩
  · exact (Real.dist_eq _ _).symm.trans_le (hn n x)
  · apply tendsto_nhds_unique (hf x)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    exact ((hb n m hm).2 x hx).symm

/-- If each piece can be avoided by adding countably many exact
coordinates inside any uniform ball, the pieces fail to cover. -/
public theorem fuse (A : ℕ → Set (CpSpace X))
    (step : ∀ n (g : CpSpace X) (r : ℝ), 0 < r → ∀ E : Set X, E.Countable →
      ∃ (f : CpSpace X) (s : ℝ) (D : Set X), s < r ∧
        (∀ x, |f.val x - g.val x| ≤ s) ∧ (∀ x ∈ E, f.val x = g.val x) ∧ D.Countable ∧
        ∀ u ∈ A n, (∀ x, |u.val x - g.val x| ≤ r) →
          (∀ x ∈ E, u.val x = g.val x) → ¬ (∀ x ∈ D, u.val x = f.val x)) :
    ∃ f : CpSpace X, ∀ n, f ∉ A n := by
  have shrink (n : ℕ) (c : Cell X) : ∃ d : Cell X,
      d.region ⊆ c.region ∧ d.region ⊆ (A n)ᶜ ∧ d.r ≤ 1 / (n + 1 : ℝ) := by
    obtain ⟨f, s, D, hs, hf, he, hd, ha⟩ := step n c.f c.r c.hr c.E c.hc
    let d : Cell X := ⟨f, min (c.r - s) (1 / (n + 1 : ℝ)),
      lt_min (sub_pos.mpr hs) Nat.one_div_pos_of_nat, c.E ∪ D, c.hc.union hd⟩
    have sub : d.region ⊆ c.region := by
      intro u hu
      refine ⟨fun x ↦ ?_, fun x hx ↦ (hu.2 x (Or.inl hx)).trans (he x hx)⟩
      have h1 : |u.val x - f.val x| ≤ c.r - s := (hu.1 x).trans (min_le_left _ _)
      have h2 := abs_add_le (u.val x - f.val x) (f.val x - c.f.val x)
      rw [sub_add_sub_cancel] at h2
      linarith [hf x]
    exact ⟨d, sub, fun u hu h ↦ ha u h (sub hu).1 (sub hu).2
      (fun x hx ↦ hu.2 x (Or.inr hx)), min_le_right _ _⟩
  choose nextCell hsub hav hrad using shrink
  let c : Cell X := ⟨⟨fun _ ↦ 0, continuous_const⟩, 1, one_pos, ∅, countable_empty⟩
  let b : ℕ → Cell X := fun n ↦ Nat.rec c nextCell n
  have hs : Antitone (fun n ↦ (b n).region) :=
    antitone_nat_of_succ_le fun n ↦ hsub n (b n)
  have ht (ε : ℝ) (hε : 0 < ε) : ∀ᶠ n in atTop, (b n).r < ε := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
    refine eventually_atTop.mpr ⟨N + 1, ?_⟩
    rintro (_ | n) hn
    · omega
    · exact (hrad n (b n)).trans_lt (hN n (Nat.le_of_succ_le_succ hn))
  obtain ⟨f, hf⟩ := intersection b hs ht
  exact ⟨f, fun n ↦ hav n (b n) (hf (n + 1))⟩

end TopologyByExample.OpenProblems.Resolved.CpReal
