/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAmbientTime
import TopologyByExample.Theorems.FixedPointChartCutoffs
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ambient approximation of a homotopy on a compactum in chart lines

An embedding lying on finitely many lines in one Euclidean chart
can be moved by an ambient isotopy arbitrarily close to the endpoint
of a prescribed homotopy. The homotopy need not consist of embeddings.
If the nonconstant tracks lie in a compact subset of an open set, the
isotopy can fix the complement of that open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [MetricSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Move an embedded compactum arbitrarily close to the endpoint of a
homotopy whose nonconstant tracks stay in a compact subset of O.
The original embedding must lie on finitely many lines in one chart. -/
theorem OnChartLines.approximate_homotopy (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {b : P → X} (hb : OnChartLines m b)
    {O K : Set X} (ho : IsOpen O) (hk : IsCompact K) (hs : K ⊆ O)
    (J : I → P → X) (hJ : Continuous fun p : I × P ↦ J p.1 p.2)
    (h₀ : ∀ x, J 0 x = b x) (hK : ∀ x, (∀ t, J t x = b x) ∨ ∀ t, J t x ∈ K) :
    AmbientLimit O b (J 1) := by
  obtain ⟨S, e, β, δ, hδ, he, hcov, hcore⟩ := chart_cutoffs hc ho hk hs
  obtain ⟨r, hr, hu⟩ := uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hJ) _ hδ
  let T := {t | AmbientLimit O b (J t)}
  have hstart : (0 : I) ∈ T := by
    change AmbientLimit _ _ _
    rw [show J 0 = b from funext h₀]
    exact .refl _ _
  have hstep (t s : I) (ht : t ∈ T) (h : dist s t < r) : s ∈ T := by
    have hc' (i) : Continuous (β i ∘ J t) :=
      (he i).2.2.comp (hJ.comp (continuous_const.prodMk continuous_id))
    refine AmbientLimit.advance hm hb hJ ht S e (fun i ↦ β i ∘ J t)
      (fun i ↦ ⟨(he i).1, (he i).2.1, hc' i⟩) (fun x ↦ ?_) (fun i hi x hx u ↦ ?_)
    · rcases hK x with h' | h'
      · exact Or.inl fun u ↦ (h' u).trans (h' s).symm
      exact Or.inr (hcov _ (h' t))
    · refine hcore i hi (J t x) hx _ (hu (a := (Icc.convexComb t s u, x)) (b := (t, x)) ?_)
      rw [Prod.dist_eq]
      exact max_lt ((dist_convexComb_le t s u).trans_lt h) ((dist_self x).trans_lt hr)
  have hop : IsOpen T := Metric.isOpen_iff.mpr fun t ht ↦
    ⟨r, hr, fun s hs ↦ hstep t s ht hs⟩
  have hco : IsOpen Tᶜ := Metric.isOpen_iff.mpr fun t ht ↦
    ⟨r, hr, fun s hs hs' ↦ ht (hstep s t hs' ((dist_comm _ _).trans_lt hs))⟩
  have hall : T = univ := IsClopen.eq_univ ⟨isOpen_compl_iff.mp hco, hop⟩ ⟨0, hstart⟩
  exact hall.ge (mem_univ 1)

assert_standard_axioms OnChartLines.approximate_homotopy

end TopologyByExample.FixedPointIndex
