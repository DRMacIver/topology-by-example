/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Tactic

/-!
# Subgroups defined by summable tests

A sequence of continuous nonnegative subadditive functions defines a
subgroup where the sequence of values is summable. The sum is lower
semicontinuous on this subgroup. We use its graph to give the subgroup
a Polish group topology.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


@[expose] public noncomputable section

open SpmAndArxivSurveys TopologicalSpace

/-- A sequence of continuous, symmetric and subadditive functions vanishing at the identity. -/
structure Gauge (X : Type) [CommGroup X] [TopologicalSpace X] where
  /-- The component functions of the gauge. -/
  q : ℕ → X → ℝ
  pos : ∀ n x, 0 ≤ q n x
  one : ∀ n, q n 1 = 0
  inv : ∀ n x, q n x⁻¹ = q n x
  mul : ∀ n x y, q n (x*y) ≤ q n x + q n y
  cont : ∀ n, Continuous (q n)

namespace Gauge

variable {X : Type} [CommGroup X] [TopologicalSpace X] (g : Gauge X)

/-- The subgroup where the component series converges. -/
def H : Subgroup X where
  carrier := {x | Summable fun i => g.q i x}
  one_mem' := by simp [g.one]
  mul_mem' := fun {x y} hx hy => Summable.of_nonneg_of_le
    (fun i => g.pos i _) (fun i => g.mul i x y) (Summable.add hx hy)
  inv_mem' := by
    intro x hx
    change Summable _
    simp_rw [g.inv]
    exact hx

/-- Sum of the component values, used on the domain of convergence. -/
def N (x : X) := ∑' i, g.q i x

/-- Partial sum of the first components. -/
def part (m : ℕ) (x : X) := ∑ i ∈ Finset.range m, g.q i x

theorem continuous_part (m) : Continuous (g.part m) :=
  continuous_finsetSum _ fun i _ => g.cont i

theorem summ (x : X) (hx : x ∈ g.H) : Summable (fun i => g.q i x) := hx

theorem lim (x : X) (hx : x ∈ g.H) :
    Tendsto (fun n => g.part n x) atTop (𝓝 (g.N x)) :=
  (g.summ x hx).hasSum.tendsto_sum_nat

theorem bound (x : X) (hx : x ∈ g.H) (m) : g.part m x ≤ g.N x :=
  (g.summ x hx).sum_le_tsum _ (fun i _ => g.pos i x)

theorem mem_of_bound (x : X) (C : ℝ) (h : ∀ n, g.part n x ≤ C) :
    x ∈ g.H ∧ g.N x ≤ C := by
  have hx : x ∈ g.H :=
    summable_of_sum_range_le (fun i => g.pos i x) h
  exact ⟨hx, le_of_tendsto (g.lim x hx) (Eventually.of_forall h)⟩

theorem fsigma : IsFSigma (g.H : Set X) := by
  let F (n : ℕ) := ⋂ m, {x | g.part m x ≤ n}
  refine ⟨F, fun n => isClosed_iInter fun m =>
    isClosed_le (g.continuous_part m) continuous_const, ?_⟩
  ext x
  simp only [F,mem_iUnion,mem_iInter,mem_ofPred_eq,SetLike.mem_coe]
  constructor
  · intro hx
    obtain ⟨n,hn⟩ := exists_nat_gt (g.N x)
    exact ⟨n, fun m => (g.bound x hx m).trans hn.le⟩
  rintro ⟨n,hn⟩
  exact (g.mem_of_bound x n hn).1

/-- The domain with the group structure inherited from the ambient group. -/
def Domain := ↥g.H

instance : CommGroup g.Domain := inferInstanceAs (CommGroup g.H)

/-- Inclusion of the domain into the ambient group. -/
def j : g.Domain →* X := g.H.subtype

theorem inj : Injective g.j := Subtype.val_injective

theorem range_j : range g.j = (g.H : Set X) := Subtype.range_val

theorem mem (x : g.Domain) : g.j x ∈ g.H := x.property

/-- Embed the domain as the graph of the sum. -/
def graph (x : g.Domain) := (g.j x, g.N (g.j x))

instance : TopologicalSpace g.Domain :=
  TopologicalSpace.induced g.graph inferInstance

theorem emb : IsEmbedding g.graph := ⟨⟨rfl⟩, fun _ _ e => g.inj (congrArg Prod.fst e)⟩

theorem continuous_j : Continuous g.j := g.emb.continuous.fst

theorem continuous_N : Continuous (g.N ∘ g.j) := g.emb.continuous.snd

theorem gd [PolishSpace X] : IsGδ (range g.graph) := by
  let F := ⋂ n, {z : X × ℝ | g.part n z.1 ≤ z.2}
  let U (r : ℚ) := {z : X × ℝ | z.2 ≤ (r:ℝ)} ∪ ⋃ n, {z | (r:ℝ) < g.part n z.1}
  have he : range g.graph = F ∩ ⋂ r, U r := by
    ext ⟨x,y⟩
    simp only [F,U,mem_inter_iff,mem_iInter,mem_iUnion,mem_union,mem_ofPred_eq]
    constructor
    · rintro ⟨a,ha⟩
      obtain rfl : g.j a = x := congrArg Prod.fst ha
      obtain rfl : g.N (g.j a) = y := congrArg Prod.snd ha
      refine ⟨g.bound _ (g.mem a), fun r => ?_⟩
      rcases le_or_gt (g.N (g.j a)) (r:ℝ) with h | h
      · exact Or.inl h
      exact Or.inr ((g.lim _ (g.mem a)).eventually (lt_mem_nhds h)).exists
    rintro ⟨h,k⟩
    obtain ⟨hx,hxy⟩ := g.mem_of_bound x y h
    refine ⟨(⟨x,hx⟩ : g.H),Prod.ext rfl (le_antisymm hxy ?_)⟩
    by_contra! he
    obtain ⟨r,hr,hr'⟩ := exists_rat_btwn he
    obtain ⟨m,hm⟩ := (k r).resolve_left hr'.not_ge
    exact hm.not_ge ((g.bound x hx m).trans hr.le)
  rw [he]
  exact (isClosed_iInter fun n => isClosed_le ((g.continuous_part n).comp continuous_fst)
    continuous_snd).isGδ.inter (IsGδ.iInter fun r =>
      (isClosed_le continuous_snd continuous_const).isGδ.union
        (isOpen_iUnion fun n => isOpen_lt continuous_const
          ((g.continuous_part n).comp continuous_fst)).isGδ)

instance [PolishSpace X] : PolishSpace g.Domain := by
  have : PolishSpace (range g.graph) := g.gd.polishSpace
  exact g.emb.toHomeomorph.isClosedEmbedding.polishSpace

theorem mul_tail {x y : X} (hx : x ∈ g.H) (hy : y ∈ g.H) (m : ℕ) :
    g.N (x*y) ≤ g.part m (x*y) + (g.N x - g.part m x) + (g.N y - g.part m y) := by
  apply le_of_tendsto (g.lim _ (g.H.mul_mem hx hy))
  filter_upwards [eventually_ge_atTop m] with n hn
  have he : g.part n (x*y) - g.part m (x*y) ≤
      (g.part n x - g.part m x) + (g.part n y - g.part m y) := by
    simp only [part, ← Finset.sum_Ico_eq_sub _ hn, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum fun i _ => g.mul i x y
  linarith [g.bound x hx n, g.bound y hy n]

variable [IsTopologicalGroup X]

theorem mul_cont : Continuous (fun z : g.Domain × g.Domain =>
    g.N (g.j z.1 * g.j z.2)) := by
  let f (z : g.Domain × g.Domain) := g.j z.1 * g.j z.2
  have hf : Continuous f := (g.continuous_j.comp continuous_fst).mul
    (g.continuous_j.comp continuous_snd)
  have hm (z) : f z ∈ g.H := g.H.mul_mem (g.mem _) (g.mem _)
  apply continuous_iff_continuousAt.mpr
  intro z
  apply tendsto_order.mpr
  constructor
  · intro a ha
    obtain ⟨m,h⟩ := ((g.lim _ (hm z)).eventually_const_lt ha).exists
    filter_upwards [(((g.continuous_part m).comp hf).tendsto z).eventually_const_lt h] with w hw
    exact lt_of_lt_of_le hw (g.bound _ (hm w) m)
  intro a ha
  let S (m) (w : g.Domain × g.Domain) :=
    g.part m (f w) + (g.N (g.j w.1) - g.part m (g.j w.1)) +
      (g.N (g.j w.2) - g.part m (g.j w.2))
  have ht : Tendsto (fun m => S m z) atTop (𝓝 (g.N (f z))) := by
    simpa only [S,sub_self,add_zero] using ((g.lim _ (hm z)).add
      ((tendsto_const_nhds (x := g.N (g.j z.1))).sub (g.lim _ (g.mem z.1)))).add
      ((tendsto_const_nhds (x := g.N (g.j z.2))).sub (g.lim _ (g.mem z.2)))
  obtain ⟨m,h⟩ := (ht.eventually_lt_const ha).exists
  have hc : Continuous (S m) :=
    (((g.continuous_part m).comp hf).add
      ((g.continuous_N.sub ((g.continuous_part m).comp g.continuous_j)).comp
        continuous_fst)).add
      ((g.continuous_N.sub ((g.continuous_part m).comp g.continuous_j)).comp
        continuous_snd)
  filter_upwards [(hc.tendsto z).eventually_lt_const h] with w hw
  exact lt_of_le_of_lt (g.mul_tail (g.mem w.1) (g.mem w.2) m) hw

instance : IsTopologicalGroup g.Domain where
  continuous_mul := by
    apply g.emb.isInducing.continuous_iff.mpr
    simp only [Function.comp_def, graph, map_mul]
    exact ((g.continuous_j.comp continuous_fst).mul
      (g.continuous_j.comp continuous_snd)).prodMk g.mul_cont
  continuous_inv := by
    apply g.emb.isInducing.continuous_iff.mpr
    simp only [Function.comp_def, graph, map_inv, N, g.inv]
    exact g.continuous_j.inv.prodMk g.continuous_N

theorem polishable [PolishSpace X] : IsPolishableSubgroup g.H :=
  ⟨g.Domain, inferInstance, inferInstance, inferInstance, inferInstance,
    g.j, g.continuous_j, g.range_j⟩

end Gauge

end

end TopologyByExample.OpenProblems.Resolved.SummableTests
