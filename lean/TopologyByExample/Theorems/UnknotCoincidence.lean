/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.TypeStar

/-!
# Coincidence by alternate approximations

Two continuous maps from a complete metric space agree at nearby arguments if each
maps small balls onto sets dense near their centres in the range of the other map.
The intended application is to two orbits of a homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric Topology

namespace TopologyByExample.Unknot

variable {G M : Type*} [MetricSpace G] [MetricSpace M] {p q : G → M}

/-- Every ball maps densely over the nearby values of a second map. -/
def Approximates (p q : G → M) : Prop :=
  ∀ a : G, ∀ r : ℝ, 0 < r → ∃ V : Set M, IsOpen V ∧ p a ∈ V ∧
    ∀ b : G, q b ∈ V → q b ∈ closure (p '' ball a r)

private theorem step (hp : Approximates p q) (hq : Approximates q p)
    {a b : G} {r s : ℝ} (hr : 0 < r) (hs : 0 < s)
    (hab : q b ∈ closure (p '' ball a r)) :
    ∃ c d : G, dist a c ≤ r ∧ dist b d ≤ r ∧ dist (p c) (q d) ≤ r ∧
      q d ∈ closure (p '' ball c s) := by
  obtain ⟨V, hV, hb, hqV⟩ := hq b r hr
  obtain ⟨_, hc, c, hac, rfl⟩ := mem_closure_iff.mp hab V hV hb
  obtain ⟨W, hW, hcW, hpW⟩ := hp c s hs
  obtain ⟨_, ⟨hd, hcd⟩, d, hbd, rfl⟩ :=
    mem_closure_iff.mp (hqV c hc) _ (hW.inter isOpen_ball) ⟨hcW, mem_ball_self hr⟩
  exact ⟨c, d, (dist_comm _ _).trans_le (mem_ball.mp hac).le,
    (dist_comm _ _).trans_le (mem_ball.mp hbd).le,
    (dist_comm _ _).trans_le (mem_ball.mp hcd).le, hpW d hd⟩

/-- Alternate improvements give exact coincidence with a prescribed budget for the
displacement of each argument. -/
theorem exists_coincidence [CompleteSpace G] (cp : Continuous p) (cq : Continuous q)
    (hp : Approximates p q) (hq : Approximates q p) {a b : G} {r : ℝ} (hr : 0 < r)
    (hab : q b ∈ closure (p '' ball a (r / 2))) :
    ∃ c d : G, dist a c ≤ r ∧ dist b d ≤ r ∧ p c = q d := by
  let ρ := fun n : ℕ ↦ r / 2 / 2 ^ n
  have hρ (n : ℕ) : 0 < ρ n := by unfold ρ; positivity
  let S := fun n : ℕ ↦ {z : G × G // q z.2 ∈ closure (p '' ball z.1 (ρ n))}
  have hstep (n : ℕ) (z : S n) : ∃ w : S (n + 1),
      dist z.val.1 w.val.1 ≤ ρ n ∧ dist z.val.2 w.val.2 ≤ ρ n ∧
        dist (p w.val.1) (q w.val.2) ≤ ρ n := by
    obtain ⟨c, d, hac, hbd, hcd, h⟩ := step hp hq (hρ n) (hρ (n + 1)) z.property
    exact ⟨⟨(c, d), h⟩, hac, hbd, hcd⟩
  choose nextPair hnext using hstep
  let z : ∀ n, S n := Nat.rec ⟨(a, b), by simpa [ρ] using hab⟩ nextPair
  let u := fun n ↦ (z n).val.1
  let v := fun n ↦ (z n).val.2
  have hu (n : ℕ) : dist (u n) (u (n + 1)) ≤ ρ n := (hnext n (z n)).1
  have hv (n : ℕ) : dist (v n) (v (n + 1)) ≤ ρ n := (hnext n (z n)).2.1
  obtain ⟨c, huc⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two hu)
  obtain ⟨d, hvd⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two hv)
  refine ⟨c, d, dist_le_of_le_geometric_two_of_tendsto₀ hu huc,
    dist_le_of_le_geometric_two_of_tendsto₀ hv hvd, dist_le_zero.mp ?_⟩
  have hlim := (cp.continuousAt.tendsto.comp huc).dist (cq.continuousAt.tendsto.comp hvd)
  exact le_of_tendsto_of_tendsto' (hlim.comp (tendsto_add_atTop_nat 1))
    (summable_geometric_two' r).tendsto_atTop_zero (fun n ↦ (hnext n (z n)).2.2)

end TopologyByExample.Unknot
