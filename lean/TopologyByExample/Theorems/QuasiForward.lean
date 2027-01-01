/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Sober
import Mathlib.Tactic.Linarith

/-!
# Consequences of quasi-metrizability and Smyth completeness

Playing inside shrinking forward balls makes the marked points forward Cauchy.
The two halves of symmetric convergence then control the neighbourhood base
and ensure that the limit belongs to every move.

In an irreducible closed set, every scale admits a common approximate generic
point. Otherwise one can take arbitrarily small forward steps that are
uniformly large in reverse, contradicting Smyth completeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Filter Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private noncomputable def metricAsQuasiMetric (E : Type*) [MetricSpace E] :
    CompatibleQuasiMetric E where
  d := dist
  nonneg _ _ := dist_nonneg
  self := dist_self
  sep _ _ h _ := dist_eq_zero.mp h
  triangle := dist_triangle
  basis x := by
    have h : (fun ε ↦ {y | dist x y < ε}) = Metric.ball x := by
      ext ε y
      simp [Metric.mem_ball, dist_comm]
    rw [h]
    exact Metric.nhds_basis_ball

/-- The symmetric case. -/
theorem QuasiMetrizableSpace.of_metrizable [MetrizableSpace X] : QuasiMetrizableSpace X := by
  let := metrizableSpaceMetric X
  exact ⟨metricAsQuasiMetric X⟩

/-- Symmetry turns forward Cauchy sequences into Cauchy sequences. -/
theorem CompletelyQuasiMetrizableSpace.of_completelyMetrizable [IsCompletelyMetrizableSpace X] :
    CompletelyQuasiMetrizableSpace X := by
  let := upgradeIsCompletelyMetrizable X
  refine ⟨metricAsQuasiMetric X, fun u hu ↦ ?_⟩
  have hc : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hu ε hε
    refine ⟨N, fun i hi j hj ↦ ?_⟩
    rcases le_total i j with h | h
    · exact hN i hi j h
    · rw [dist_comm]
      exact hN j hj i h
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨x, fun ε hε ↦ ?_⟩
  filter_upwards [Metric.tendsto_nhds.mp hx ε hε] with i hi
  exact ⟨(dist_comm _ _).trans_lt hi, hi⟩

/-- Zero directed distance detects the specialization preorder. -/
theorem CompatibleQuasiMetric.zero_iff (q : CompatibleQuasiMetric X) (x y : X) :
    q.d x y = 0 ↔ y ⤳ x := by
  constructor
  · intro h
    refine specializes_iff_forall_open.mpr fun U ho hu ↦ ?_
    obtain ⟨ε, hε, he⟩ := (q.basis x).mem_iff.mp (ho.mem_nhds hu)
    exact he (h.trans_lt hε)
  · intro h
    refine le_antisymm (le_of_forall_pos_lt_add fun ε hε ↦ ?_) (q.nonneg _ _)
    rw [zero_add]
    exact mem_of_mem_nhds (h ((q.basis x).mem_of_mem hε))

/-- The two-sided separation axiom yields topological distinguishability. -/
theorem QuasiMetrizableSpace.t0 (h : QuasiMetrizableSpace X) : T0Space X := by
  obtain ⟨q⟩ := h
  refine (t0Space_iff_nhds_injective X).mpr fun x y hxy ↦ q.sep _ _
    ((q.zero_iff _ _).mpr ?_) ((q.zero_iff _ _).mpr ?_)
  · exact hxy.ge
  · exact hxy.le

private noncomputable def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

private theorem radius_small {ε : ℝ} (hε : 0 < ε) : ∃ N, ∀ i ≥ N, radius i < ε := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨N, fun i hi ↦ lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) ?_) hN⟩
  exact add_le_add_left (Nat.cast_le.mpr hi) _

/-- Forward balls of radii `1/(n+1)` form a countable local base. -/
theorem QuasiMetrizableSpace.firstCountable (h : QuasiMetrizableSpace X) :
    FirstCountableTopology X := by
  obtain ⟨q⟩ := h
  refine ⟨fun x ↦ Filter.HasBasis.isCountablyGenerated
    (p := fun _ : ℕ ↦ True) (s := fun n ↦ {y | q.d x y < radius n}) ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨ε, hε, he⟩ := (q.basis x).mem_iff.mp hU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n, trivial, fun _ hy ↦ he (lt_trans hy hn)⟩
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset ((q.basis x).mem_of_mem (radius_pos n)) hn

private theorem chooseRadius (q : CompatibleQuasiMetric X) (n : ℕ) (x : X) (U : Set X) :
    ∃ r : ℝ, U ∈ 𝓝 x → 0 < r ∧ r ≤ radius n ∧ {y | q.d x y < 2 * r} ⊆ U := by
  by_cases h : U ∈ 𝓝 x
  · obtain ⟨ε, he, hU⟩ := (q.basis x).mem_iff.mp h
    refine ⟨min (ε / 2) (radius n), fun _ ↦
      ⟨lt_min (half_pos he) (radius_pos n), min_le_right .., fun y hy ↦ hU ?_⟩⟩
    change q.d x y < 2 * _ at hy
    change q.d x y < ε
    linarith [min_le_left (ε / 2) (radius n)]
  · exact ⟨0, fun h' ↦ (h h').elim⟩

/-- Answer with small balls whose doubles fit inside the marked neighbourhoods. -/
theorem CompletelyQuasiMetrizableSpace.convergentlyStronglyChoquet
    (h : CompletelyQuasiMetrizableSpace X) : ConvergentlyStronglyChoquetSpace X := by
  obtain ⟨q, hq⟩ := h
  choose r hr using chooseRadius q
  have hlegal (n x U) (hU : U ∈ 𝓝 x) :
      {y | q.d x y < r n x U} ∈ 𝓝 x ∧ {y | q.d x y < r n x U} ⊆ U := by
    obtain ⟨hp, _, hs⟩ := hr n x U hU
    refine ⟨(q.basis x).mem_of_mem hp, fun y hy ↦ hs ?_⟩
    change q.d x y < 2 * r n x U
    exact lt_trans (show q.d x y < r n x U from hy) (by linarith)
  refine ⟨fun n _ p ↦ {y | q.d p.1 y < r n p.1 p.2}, fun n _ p ↦ hlegal n p.1 p.2,
    fun p hp hs ↦ ?_⟩
  let x (n : ℕ) := (p n).1
  let U (n : ℕ) := (p n).2
  let R (n : ℕ) := r n (x n) (U n)
  have hR (n) : 0 < R n ∧ R n ≤ radius n ∧ {y | q.d (x n) y < 2 * R n} ⊆ U n :=
    hr n _ _ (hp n)
  have hU : Antitone U :=
    antitone_nat_of_succ_le fun n ↦ (hs n).trans (hlegal n _ _ (hp n)).2
  have hdist (i j : ℕ) (hij : i ≤ j) : q.d (x i) (x j) < R i := by
    rcases hij.eq_or_lt with rfl | hlt
    · rw [q.self]
      exact (hR _).1
    exact hs i (hU hlt (mem_of_mem_nhds (hp j)))
  have hc : q.ForwardCauchy x := by
    intro ε hε
    obtain ⟨N, hN⟩ := radius_small hε
    exact ⟨N, fun i hi j hj ↦ (hdist i j hj).trans ((hR i).2.1.trans_lt (hN i hi))⟩
  obtain ⟨z, hz⟩ := hq x hc
  refine ⟨z, fun i ↦ (hR i).2.2 ?_, fun W hW ↦ ?_⟩
  · obtain ⟨j, hj, hij⟩ := ((hz _ (hR i).1).and (eventually_ge_atTop i)).exists
    change q.d (x i) z < 2 * R i
    linarith [q.triangle (x i) (x j) z, hdist i j hij, hj.2]
  · obtain ⟨ε, hε, hsub⟩ := (q.basis z).mem_iff.mp hW
    obtain ⟨N, hN⟩ := radius_small (half_pos hε)
    obtain ⟨i, hi, hNi⟩ := ((hz _ (half_pos hε)).and (eventually_ge_atTop N)).exists
    refine ⟨i + 1, fun y hy ↦ hsub ?_⟩
    have hy' : q.d (x i) y < R i := hs i hy
    change q.d z y < ε
    linarith [q.triangle z (x i) y, (hR i).2.1, hN i hNi, hi.1]

private theorem approx_generic {q : CompatibleQuasiMetric X} (hq : q.SmythComplete)
    {F : Set X} (hF : IsIrreducible F) (ε : ℝ) (he : 0 < ε) :
    ∃ x ∈ F, ∀ y ∈ F, q.d y x < ε := by
  by_contra! h
  have step (n : ℕ) (x : F) : ∃ y : F,
      q.d x y < radius n - radius (n + 1) ∧ ε / 2 ≤ q.d y x := by
    obtain ⟨z, hz, hxz⟩ := h x x.property
    have hr : 0 < radius n - radius (n + 1) := by
      rw [sub_pos]
      unfold radius
      apply one_div_lt_one_div_of_lt (by positivity)
      exact add_lt_add_left (Nat.cast_lt.mpr n.lt_succ_self) _
    obtain ⟨y, hy, hyx, hyz⟩ := hF.2 _ _ isOpen_interior isOpen_interior
      ⟨x, x.property, mem_interior_iff_mem_nhds.mpr ((q.basis x).mem_of_mem hr)⟩
      ⟨z, hz, mem_interior_iff_mem_nhds.mpr ((q.basis z).mem_of_mem (half_pos he))⟩
    have hzy : q.d z y < ε / 2 := interior_subset hyz
    refine ⟨⟨y, hy⟩, interior_subset hyx, ?_⟩
    change ε / 2 ≤ q.d y x
    linarith [q.triangle z y x]
  choose f hf using step
  obtain ⟨x, hx⟩ := hF.1
  let u : ℕ → F := Nat.rec ⟨x, hx⟩ f
  have hc : q.ForwardCauchy (fun i ↦ (u i).val) := by
    intro δ hd
    obtain ⟨N, hN⟩ := radius_small hd
    refine ⟨N, fun i hi j hj ↦ ?_⟩
    have hdist : q.d (u i).val (u j).val ≤ radius i - radius j := by
      induction j, hj using Nat.le_induction with
      | base => rw [q.self, sub_self]
      | succ k _ ih =>
        have hstep : q.d (u k).val (u (k + 1)).val < radius k - radius (k + 1) :=
          (hf k (u k)).1
        linarith [q.triangle (u i).val (u k).val (u (k + 1)).val]
    exact hdist.trans_lt ((sub_lt_self _ (radius_pos j)).trans (hN i hi))
  obtain ⟨p, hp⟩ := hq _ hc
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hp (ε / 4) (by positivity))
  have hrev : ε / 2 ≤ q.d (u (N + 1)).val (u N).val := (hf N (u N)).2
  linarith [q.triangle (u (N + 1)).val p (u N).val, (hN N le_rfl).1, (hN _ N.le_succ).2]

/-- Smyth completeness gives generic points for all irreducible closed sets. -/
theorem CompletelyQuasiMetrizableSpace.sober (h : CompletelyQuasiMetrizableSpace X) :
    SoberSpace X := by
  obtain ⟨q, hq⟩ := h
  let : T0Space X := QuasiMetrizableSpace.t0 ⟨q⟩
  refine { sober := fun {F} hF hFc ↦ ?_ }
  choose u hu hd using fun n ↦ approx_generic hq hF _ (radius_pos n)
  have hc : q.ForwardCauchy u := by
    intro ε hε
    obtain ⟨N, hN⟩ := radius_small hε
    exact ⟨N, fun i hi j hj ↦ (hd j _ (hu i)).trans (hN j (hi.trans hj))⟩
  obtain ⟨p, hp⟩ := hq _ hc
  have hlim : Tendsto u atTop (𝓝 p) := by
    refine (q.basis p).tendsto_right_iff.mpr fun ε hε ↦ ?_
    exact (hp ε hε).mono fun _ h ↦ h.1
  have hmem := hFc.mem_of_tendsto hlim (Eventually.of_forall hu)
  refine ⟨p, Set.Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hmem) hFc)
    (fun x hx ↦ ?_)⟩
  refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
  obtain ⟨ε, he, hs⟩ := (q.basis x).mem_iff.mp hU
  obtain ⟨N, hN⟩ := radius_small (half_pos he)
  obtain ⟨i, hi, hNi⟩ := ((hp _ (half_pos he)).and (eventually_ge_atTop N)).exists
  refine ⟨p, hs ?_, rfl⟩
  change q.d x p < ε
  linarith [q.triangle x (u i) p, hd i x hx, hN i hNi, hi.2]

/-- At a closed point, repeatedly marking that point forces a countable base at it. -/
theorem ConvergentlyStronglyChoquetSpace.firstCountable [T1Space X]
    (h : ConvergentlyStronglyChoquetSpace X) : FirstCountableTopology X := by
  obtain ⟨V, hv, hw⟩ := h
  constructor
  intro x
  let F (n : ℕ) (t : ∀ i < n, {U : Set X // U ∈ 𝓝 x}) : {U : Set X // U ∈ 𝓝 x} :=
    match n with
    | 0 => ⟨univ, univ_mem⟩
    | n + 1 => ⟨V n (fun i ↦ (x, (t i (i.isLt.trans n.lt_succ_self)).val))
        (x, (t n n.lt_succ_self).val),
        (hv n (fun i ↦ (x, (t i (i.isLt.trans n.lt_succ_self)).val))
          (x, (t n n.lt_succ_self).val) (t n n.lt_succ_self).property).1⟩
  let U := Nat.lt_wfRel.wf.fix F
  let p (n : ℕ) := (x, (U n).val)
  have hs (n : ℕ) : (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n) := by
    have he : U (n + 1) = F (n + 1) (fun i _ ↦ U i) := WellFounded.fix_eq _ _ _
    change (U (n + 1)).val ⊆ _
    rw [he]
  obtain ⟨y, _, hy⟩ := hw p (fun n ↦ (U n).property) hs
  have hxy : y = x := by
    by_contra hne
    obtain ⟨n, hn⟩ := hy _ (isClosed_singleton.isOpen_compl.mem_nhds
      (show y ∈ ({x} : Set X)ᶜ from hne))
    exact hn (mem_of_mem_nhds (U n).property) rfl
  subst y
  refine Filter.HasBasis.isCountablyGenerated
    (p := fun _ : ℕ ↦ True) (s := fun n ↦ (U n).val) ⟨fun W ↦ ?_⟩
  constructor
  · intro hW
    obtain ⟨n, hn⟩ := hy W hW
    exact ⟨n, trivial, hn⟩
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset (U n).property hn

end TopologyByExample
