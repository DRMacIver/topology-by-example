/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp3236`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3236/MetricFactor.lean
section _Consolidated_001

/-!
# Metrizable intermediate orbit spaces

A continuous gauge detects the subgroup collapsed in an orbit quotient. Its positive
level sets yield compact sets of distinct pairs. Finitely many real functions separate
the pairs on each level.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

private theorem separate_compact_pairs {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] (s : Set (Y × Y)) (hc : IsCompact s) (hd : ∀ z ∈ s, z.1 ≠ z.2) :
    ∃ F : Finset C(Y, ℝ), ∀ z ∈ s, ∃ f ∈ F, f z.1 ≠ f z.2 := by
  classical
  let U (f : C(Y, ℝ)) := {z : Y × Y | f z.1 ≠ f z.2}
  have hU f : IsOpen (U f) :=
    (isClosed_eq (f.continuous.comp continuous_fst) (f.continuous.comp continuous_snd)).isOpen_compl
  have hsub : s ⊆ ⋃ f, U f := by
    intro z hz
    obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := z.1)) (isClosed_singleton (x := z.2))
      (disjoint_singleton.mpr (hd z hz))
    refine mem_iUnion.mpr ⟨f, ?_⟩
    change f z.1 ≠ f z.2
    rw [h₀ (mem_singleton _), h₁ (mem_singleton _)]
    exact zero_ne_one
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover U hU hsub
  refine ⟨F, fun z hz => ?_⟩
  obtain ⟨g, hg, he⟩ := mem_iUnion₂.mp (hF hz)
  exact ⟨g, hg, he⟩

/-- An orbit quotient of a compact space is metrizable if its orbit base is metrizable
and one continuous real gauge detects precisely the translations moving quotient points. -/
theorem metrizable_orbit_factor {X H Y B : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace H] [CompactSpace H] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [TopologicalSpace B] [MetrizableSpace B] (p : X → Y) (hp : Continuous p)
    (hs : Surjective p) (b : Y → B) (hb : Continuous b) (act : X × H → X)
    (ha : Continuous act) (d : H → ℝ) (hd : Continuous d)
    (horb : ∀ x y, b (p x) = b (p y) → ∃ h, p (act (x, h)) = p y)
    (hdetect : ∀ x h, 0 < d h ↔ p x ≠ p (act (x, h))) : MetrizableSpace Y := by
  classical
  let s (n : ℕ) : Set (Y × Y) :=
    (fun u : X × H => (p u.1, p (act u))) '' {u | 1 / (n + 1 : ℝ) ≤ d u.2}
  have hc n : IsCompact (s n) :=
    (isClosed_le continuous_const (hd.comp continuous_snd)).isCompact.image
      ((hp.comp continuous_fst).prodMk (hp.comp ha))
  have hsep n : ∀ v ∈ s n, v.1 ≠ v.2 := by
    rintro _ ⟨⟨x, h⟩, hl, rfl⟩
    exact (hdetect x h).mp (lt_of_lt_of_le (by positivity : 0 < 1 / (n + 1 : ℝ)) hl)
  choose F hF using fun n => separate_compact_pairs (s n) (hc n) (hsep n)
  let I := Σ n : ℕ, ↥(F n)
  let f (y : Y) : B × (I → ℝ) := (b y, fun i => i.2.val y)
  have hf : Continuous f := hb.prodMk (continuous_pi fun i => i.2.val.continuous)
  apply (hf.isClosedEmbedding ?_).isEmbedding.metrizableSpace
  rintro u v he
  by_contra huv
  obtain ⟨x, rfl⟩ := hs u
  obtain ⟨y, rfl⟩ := hs v
  obtain ⟨h, heh⟩ := horb x y (congrArg Prod.fst he)
  have hpos := (hdetect x h).mpr (heh ▸ huv)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  obtain ⟨g, hg, hne⟩ := hF n (p x, p (act (x, h))) ⟨(x, h), hn.le, rfl⟩
  apply hne
  change g (p x) = g (p (act (x, h)))
  rw [heh]
  exact congrFun (congrArg Prod.snd he) (⟨n, g, hg⟩ : I)

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_001

-- Source: TbeOp3236/NormalGauges.lean
section _Consolidated_002

/-!
# Closed normal subgroups detected by continuous real gauges

Translate a real function on the left and right and compare its translates uniformly.
The zero set of the resulting gauge is a normal subgroup.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

variable {H : Type} [Group H] [TopologicalSpace H]

/-- Elements undetectable by all two-sided translates of a real test function. -/
@[expose] def gaugeKernel (f : C(H, ℝ)) : Subgroup H where
  carrier := {g | ∀ a b : H, f (a * g * b) = f (a * b)}
  one_mem' := by simp
  mul_mem' := by
    intro x y hx hy a b
    calc
      f (a * (x * y) * b) = f ((a * x) * y * b) := by simp only [mul_assoc]
      _ = f (a * x * b) := hy (a*x) b
      _ = f (a * b) := hx a b
  inv_mem' := by
    intro x hx a b
    simpa only [inv_mul_cancel_right] using (hx (a * x⁻¹) b).symm

/-- The kernel of a two-sided real test is normal. -/
instance gaugeKernel_normal (f : C(H, ℝ)) : (gaugeKernel f).Normal where
  conj_mem n hn g a b := by
    have h := hn (a*g) (g⁻¹*b)
    simpa only [mul_assoc, mul_inv_cancel_left] using h

variable [IsTopologicalGroup H] [CompactSpace H]

private def test (f : C(H, ℝ)) : C(H, C(H × H, ℝ)) :=
  ContinuousMap.curry ⟨fun p => f (p.2.1 * p.1 * p.2.2), by fun_prop⟩

/-- A continuous nonnegative real gauge whose zero set is the test kernel. -/
def kernelGauge (f : C(H, ℝ)) (g : H) : ℝ := dist (test f g) (test f 1)

/-- Continuity of the gauge of a real test. -/
theorem continuous_kernelGauge (f : C(H, ℝ)) : Continuous (kernelGauge f) :=
  (test f).continuous.dist continuous_const

/-- The gauge takes values in the nonnegative reals. -/
theorem kernelGauge_nonneg (f : C(H, ℝ)) (g : H) : 0 ≤ kernelGauge f g := dist_nonneg

/-- The elements undetectable by a real test are exactly those of gauge zero. -/
theorem kernelGauge_eq_zero (f : C(H, ℝ)) (g : H) : kernelGauge f g = 0 ↔ g ∈ gaugeKernel f := by
  rw [kernelGauge, dist_eq_zero]
  change _ ↔ ∀ a b, f (a * g * b) = f (a*b)
  constructor
  · intro h a b
    simpa [test] using ContinuousMap.congr_fun h (a,b)
  · intro h
    ext ⟨a,b⟩
    simpa [test] using h a b

/-- The kernel of a real test is closed. -/
theorem isClosed_gaugeKernel (f : C(H, ℝ)) : IsClosed (gaugeKernel f : Set H) := by
  convert isClosed_eq (continuous_kernelGauge f) (continuous_const (y := (0 : ℝ))) using 1
  ext g
  exact (kernelGauge_eq_zero f g).symm

/-- The family of kernels separates the identity from each other group element. -/
theorem eq_one_of_mem_gaugeKernel [T2Space H] {g : H}
    (h : ∀ f : C(H, ℝ), g ∈ gaugeKernel f) : g = 1 := by
  by_contra h'
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := g)) (isClosed_singleton (x := (1 : H)))
    (disjoint_singleton.mpr h')
  have he := h f 1 1
  simp only [one_mul, mul_one] at he
  rw [hf0 rfl, hf1 rfl] at he
  exact zero_ne_one he

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_002

-- Source: TbeOp3236/Selection.lean
section _Consolidated_003

/-!
# Continuous selections on zero-dimensional compact spaces

An open cover admits a finite clopen partition subordinate to it. Applying this to
successively finer approximate selections gives a selection into a complete metric space.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Metric Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

private theorem choose_continuous {P M : Type} [TopologicalSpace P] [TopologicalSpace M]
    [CompactSpace P] [ZeroDimensionalSpace P] (R : P → M → Prop)
    (ho : ∀ y, IsOpen {x | R x y}) (hn : ∀ x, ∃ y, R x y) :
    ∃ f : C(P, M), ∀ x, R x (f x) := by
  classical
  choose y hy using hn
  choose D hc hmem hsub using fun x => exists_isClopen_mem_of_isOpen (ho (y x)) (hy x)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover D (fun x => (hc x).isOpen)
    (fun x _ => mem_iUnion.2 ⟨x, hmem x⟩)
  obtain ⟨C, hC, _, hCD, hcov, hd⟩ := exists_clopen_partition_of_clopen_cover
    (Z := fun _ : F => (∅ : Set P)) (D := fun i : F => D i) (fun _ => isClosed_empty)
    (fun i => hc i) (fun _ => empty_subset _) (by simp [Set.PairwiseDisjoint, Set.Pairwise])
  have hex (x : P) : ∃ i, x ∈ C i := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (hF (mem_univ x))
    exact mem_iUnion.1 (hcov (mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩))
  choose i hi using hex
  let f (x : P) := y (i x)
  have hfc : Continuous f := by
    apply continuous_iff_continuousAt.2
    intro x
    apply (continuousAt_const (y := f x)).congr_of_eventuallyEq
    filter_upwards [(hC (i x)).isOpen.mem_nhds (hi x)] with z hz
    have hix : i z = i x := by
      by_contra he
      exact Set.disjoint_left.1 (hd (mem_univ _) (mem_univ _) he) (hi z) hz
    exact congrArg (fun j : F => y j) hix
  exact ⟨⟨f, hfc⟩, fun x => hsub _ (hCD _ (hi x))⟩

/-- A lower semicontinuous family of nonempty closed sets in a complete metric space
has a continuous selection over every zero-dimensional compact parameter space. -/
theorem clopen_selection {P M : Type} [TopologicalSpace P] [CompactSpace P]
    [ZeroDimensionalSpace P] [MetricSpace M] [CompleteSpace M] (F : P → Set M)
    (hL : ∀ O, IsOpen O → IsOpen {x | (F x ∩ O).Nonempty})
    (hF : ∀ x, (F x).Nonempty) (hc : ∀ x, IsClosed (F x)) :
    ∃ f : C(P, M), ∀ x, f x ∈ F x := by
  classical
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hr (n) : 0 < r n := by dsimp [r]; positivity
  let near (n : ℕ) (x : P) (y : M) := (F x ∩ ball y (r n)).Nonempty
  let T (n : ℕ) := {g : C(P, M) // ∀ x, near n x (g x)}
  obtain ⟨g, hg⟩ := choose_continuous (near 0) (fun y => hL _ isOpen_ball) (fun x => by
    obtain ⟨y, hy⟩ := hF x
    exact ⟨y, y, hy, mem_ball_self (hr _)⟩)
  have step (n : ℕ) (g : T n) : ∃ h : T (n + 1), dist g.val h.val ≤ r n := by
    obtain ⟨h, hh⟩ := choose_continuous (fun x y => near (n + 1) x y ∧ dist (g.val x) y < r n)
      (fun y => (hL _ isOpen_ball).inter
        (isOpen_lt (g.val.continuous.dist continuous_const) continuous_const)) (fun x => by
          obtain ⟨y, hy, hd⟩ := g.property x
          exact ⟨y, ⟨y, hy, mem_ball_self (hr _)⟩, dist_comm y _ ▸ hd⟩)
    exact ⟨⟨h, fun x => (hh x).1⟩, (ContinuousMap.dist_le (hr n).le).2 fun x => (hh x).2.le⟩
  choose next hn using step
  let seq : (n : ℕ) → T n := Nat.rec ⟨g, hg⟩ next
  have hseq (n) : dist (seq n).val (seq (n + 1)).val ≤ 1 * (1 / 2 : ℝ) ^ n := by
    simpa only [one_mul] using hn n (seq n)
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric _ _ (by norm_num) hseq)
  refine ⟨f, fun x => (hc x).closure_eq ▸ Metric.mem_closure_iff.2 ?_⟩
  intro ε hε
  have hlim : Tendsto r atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
    (by norm_num)
  obtain ⟨n, hnear, hR⟩ := ((Metric.tendsto_nhds.1 hf _ (half_pos hε)).and
    (hlim.eventually_lt_const (half_pos hε))).exists
  obtain ⟨y, hy, hd⟩ := (seq n).property x
  refine ⟨y, hy, ?_⟩
  have hle := ContinuousMap.dist_apply_le_dist (f := (seq n).val) (g := f) x
  have h1 := dist_triangle y ((seq n).val x) (f x)
  change dist y ((seq n).val x) < r n at hd
  rw [dist_comm (f x) y]
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_003

-- Source: TbeOp3236/FiberParam.lean
section _Consolidated_004

/-!
# A Cantor parametrization of each metric fiber

The graph over the parameter space is closed. On its inverse image under a fixed
Cantor surjection, prescribe that surjection as the selection. Any extension of this
partial selection onto the product then runs through every point of every fiber.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- A continuous family of nonempty closed subspaces of a compact metric space
over a zero-dimensional compact base admits a continuous parametrization which is
surjective on each fiber. -/
theorem cantor_fiber_parameter {P M : Type} [TopologicalSpace P] [CompactSpace P] [T2Space P]
    [ZeroDimensionalSpace P] [Nonempty M] [MetricSpace M] [CompactSpace M]
    (F : P → Set M) (hne : ∀ p, (F p).Nonempty)
    (hc : IsClosed {v : P × M | v.2 ∈ F v.1})
    (ho : ∀ O, IsOpen O → IsOpen {p | (F p ∩ O).Nonempty}) :
    ∃ g : C(P × (ℕ → Bool), M), ∀ p, range (fun c => g (p, c)) = F p := by
  classical
  obtain ⟨r, hr, hrs⟩ := exists_nat_bool_continuous_surjective_of_compact M
  let D : Set (P × (ℕ → Bool)) := {v | r v.2 ∈ F v.1}
  have hD : IsClosed D := hc.preimage (continuous_fst.prodMk (hr.comp continuous_snd))
  let S (v : P × (ℕ → Bool)) := if v ∈ D then {r v.2} else F v.1
  have hs (O : Set M) (hO : IsOpen O) : IsOpen {v | (S v ∩ O).Nonempty} := by
    have hrO := hO.preimage (hr.comp (continuous_snd (X := P)))
    have hFO := (ho O hO).preimage (continuous_fst (Y := ℕ → Bool))
    convert hFO.inter (hrO.union hD.isOpen_compl) using 1
    ext v
    by_cases hv : v ∈ D
    · have hm : r v.2 ∈ F v.1 := hv
      suffices r v.2 ∈ O → ∃ y ∈ F v.1, y ∈ O by
        simpa [S, hv, inter_nonempty_iff_exists_left] using this
      exact fun h => ⟨_, hm, h⟩
    · simp [S, hv]
  have hsn (v) : (S v).Nonempty := by
    by_cases hv : v ∈ D <;> simp [S, hv, hne]
  have hsc (v) : IsClosed (S v) := by
    by_cases hv : v ∈ D
    · simp [S, hv]
    · simpa [S, hv] using hc.preimage
        ((continuous_const (y := v.1)).prodMk (continuous_id (X := M)))
  obtain ⟨g, hg⟩ := clopen_selection S hs hsn hsc
  refine ⟨g, fun p => le_antisymm ?_ ?_⟩
  · rintro _ ⟨c, rfl⟩
    have h := hg (p, c)
    by_cases hv : (p, c) ∈ D
    · rw [show S (p, c) = {r c} by simp [S, hv]] at h
      change g (p, c) ∈ F p
      rw [mem_singleton_iff.1 h]
      exact hv
    · simpa [S, hv] using h
  · intro m hm
    obtain ⟨c, rfl⟩ := hrs m
    have hv : (p, c) ∈ D := hm
    exact ⟨c, by simpa [S, hv] using hg (p, c)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_004

-- Source: TbeOp3236/Resolution.lean
section _Consolidated_005

/-!
# Dyadic parametrizations from open systems of metric coordinates

A partial lift assigns a continuous parametrization to some coordinates. It depends
only on the corresponding blocks of Cantor bits. Closedness and compactness let us
unite chains of partial lifts. Openness of coordinate saturations supplies lower
semicontinuity at each one-coordinate extension.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

private theorem choice_along_chain {E Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [Nonempty Z] {c : Set (Set E)} (hc : IsChain (· ⊆ ·) c) (R : E → Z → Prop)
    (hclosed : ∀ e, IsClosed {z | R e z}) (hex : ∀ S ∈ c, ∃ z, ∀ e ∈ S, R e z) :
    ∃ z, ∀ e ∈ ⋃₀ c, R e z := by
  classical
  rcases c.eq_empty_or_nonempty with rfl | hn
  · exact ⟨Classical.arbitrary Z, by simp⟩
  have := hn.to_subtype
  let U (S : c) := {z | ∀ e ∈ S.val, R e z}
  have hU (S : c) : IsClosed (U S) := by
    simpa only [U, ofPred_forall] using isClosed_biInter fun e (_ : e ∈ S.val) => hclosed e
  have hdir : Directed (· ⊇ ·) U := by
    intro S T
    rcases hc.total S.property T.property with h | h
    · exact ⟨T, fun z hz e he => hz e (h he), Subset.rfl⟩
    · exact ⟨S, Subset.rfl, fun z hz e he => hz e (h he)⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed U hdir
    (fun S => hex S.val S.property) (fun S => (hU S).isCompact) hU
  refine ⟨z, ?_⟩
  rintro e ⟨S, hS, he⟩
  exact (mem_iInter.1 hz ⟨S, hS⟩) e he

private abbrev Bits (I : Type) := I → ℕ → Bool

private abbrev Entry {I : Type} (M : I → Type) [∀ i, MetricSpace (M i)] :=
  Σ i, C(Bits I, M i)

private def support {I : Type} {M : I → Type} [∀ i, MetricSpace (M i)] (S : Set (Entry M)) :=
  Sigma.fst '' S

private def compatible {I X : Type} {M : I → Type} [∀ i, MetricSpace (M i)]
    (q : ∀ i, X → M i) (S : Set (Entry M)) (p : Bits I) (x : X) :=
  ∀ e ∈ S, q e.1 x = e.2 p

private def Good {I X : Type} {M : I → Type} [∀ i, MetricSpace (M i)]
    (q : ∀ i, X → M i) (S : Set (Entry M)) :=
  (∀ e ∈ S, ∀ p t : Bits I, (∀ i ∈ support S, p i = t i) → e.2 p = e.2 t) ∧
  (∀ p, ∃ x, compatible q S p x) ∧ ∀ x, ∃ p, compatible q S p x

private theorem good_sUnion {I X : Type} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    {M : I → Type} [∀ i, MetricSpace (M i)] (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    {c : Set (Set (Entry M))} (hc : IsChain (· ⊆ ·) c) (hg : ∀ S ∈ c, Good q S) :
    Good q (⋃₀ c) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro e ⟨S, hS, he⟩ p t h
    exact (hg S hS).1 e he p t fun i hi => h i (image_mono (subset_sUnion_of_mem hS) hi)
  · intro p
    exact choice_along_chain hc (fun e x => q e.1 x = e.2 p)
      (fun e => isClosed_eq (hq e.1) continuous_const) (fun S hS => (hg S hS).2.1 p)
  · intro x
    exact choice_along_chain hc (fun e p => q e.1 x = e.2 p)
      (fun e => isClosed_eq continuous_const e.2.continuous) (fun S hS => (hg S hS).2.2 x)

private theorem next_fiber {I X : Type} [TopologicalSpace X] [CompactSpace X]
    {M : I → Type} [∀ i, MetricSpace (M i)] (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y})
    {S : Set (Entry M)} (hS : Good q S) (i : I) :
    let F (p : Bits I) := q i '' {x | compatible q S p x}
    IsClosed {u : Bits I × M i | u.2 ∈ F u.1} ∧
      ∀ O, IsOpen O → IsOpen {p | (F p ∩ O).Nonempty} := by
  classical
  let C : Set (Bits I × X) := {v | compatible q S v.1 v.2}
  have hC : IsClosed C := by
    simpa only [C, compatible, ofPred_forall, comp_apply] using
      isClosed_biInter fun e (_ : e ∈ S) => isClosed_eq
        ((hq e.1).comp continuous_snd) (e.2.continuous.comp continuous_fst)
  constructor
  · have hc := hC.isCompact.image (continuous_fst.prodMk ((hq i).comp continuous_snd))
    convert hc.isClosed using 1
    ext v
    exact ⟨fun ⟨x, hx, he⟩ => ⟨(v.1, x), hx, Prod.ext rfl he⟩,
      fun ⟨w, hw, he⟩ => ⟨w.2, congrArg Prod.fst he ▸ hw, congrArg Prod.snd he⟩⟩
  · intro O hO
    let W := {x | ∃ y ∈ (q i ⁻¹' O), ∀ j ∈ support S, q j x = q j y}
    have hW : IsOpen W := hop _ _ (hO.preimage (hq i))
    have h1 := (hC.inter (hW.isClosed_compl.preimage (continuous_snd (X := Bits I)))).isCompact
    have h2 := (h1.image continuous_fst).isClosed.isOpen_compl
    convert h2 using 1
    ext p
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, hyO⟩ ⟨⟨t, x⟩, ⟨hm, hx⟩, he⟩
      change t = p at he
      subst t
      apply hx
      refine ⟨y, hyO, ?_⟩
      rintro j ⟨e, he, rfl⟩
      exact (hm e he).trans (hy e he).symm
    · intro hp
      obtain ⟨x, hx⟩ := hS.2.1 p
      have hxW : x ∈ W := by
        by_contra hn
        exact hp ⟨(p, x), ⟨hx, hn⟩, rfl⟩
      obtain ⟨y, hy, he⟩ := hxW
      exact ⟨q i y, ⟨y, fun e eh => (he e.1 ⟨e, eh, rfl⟩).symm.trans (hx e eh), rfl⟩, hy⟩

private theorem good_insert {I X : Type} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    {M : I → Type} [∀ i, MetricSpace (M i)] [∀ i, CompactSpace (M i)]
    (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y})
    {S : Set (Entry M)} (hS : Good q S) (i : I) (hi : i ∉ support S) :
    ∃ u : C(Bits I, M i), Good q (insert ⟨i, u⟩ S) := by
  classical
  have : Nonempty (M i) := Nonempty.map (q i) inferInstance
  let F (p : Bits I) := q i '' {x | compatible q S p x}
  obtain ⟨hc, ho⟩ := next_fiber q hq hop hS i
  obtain ⟨g, hg⟩ := cantor_fiber_parameter F (fun p => by
    obtain ⟨x, hx⟩ := hS.2.1 p
    exact ⟨q i x, x, hx, rfl⟩) hc ho
  let red (p : Bits I) (j : I) := if j ∈ support S then p j else fun _ => false
  have hred : Continuous red := continuous_pi fun j => by
    by_cases hj : j ∈ support S
    · simpa [red, hj] using continuous_apply (A := fun _ : I => ℕ → Bool) j
    · simpa [red, hj] using (continuous_const : Continuous fun _ : Bits I => fun _ : ℕ => false)
  let u : C(Bits I, M i) := ⟨fun p => g (red p, p i), g.continuous.comp
    (hred.prodMk (continuous_apply i))⟩
  have rem (p : Bits I) (e) (he : e ∈ S) : e.2 (red p) = e.2 p :=
    hS.1 e he _ _ (fun j hj => by simp [red, hj])
  have sub : support S ⊆ support (insert ⟨i, u⟩ S) := image_mono (subset_insert _ _)
  refine ⟨u, ?_, ?_, ?_⟩
  · rintro e (rfl | he) p t h
    · have hr : red p = red t := by
        funext j
        by_cases hj : j ∈ support S
        · simp [red, hj, h j (sub hj)]
        · simp [red, hj]
      exact congrArg g (Prod.ext hr (h i ⟨_, Or.inl rfl, rfl⟩))
    · exact hS.1 e he p t fun j hj => h j (sub hj)
  · intro p
    have hm : u p ∈ F (red p) := hg _ ▸ mem_range_self (f := fun c => g (red p, c)) (p i)
    obtain ⟨x, hx, he⟩ := hm
    refine ⟨x, ?_⟩
    rintro e (rfl | hh)
    · exact he
    · exact (hx e hh).trans (rem p e hh)
  · intro x
    obtain ⟨p, hp⟩ := hS.2.2 x
    have hm : q i x ∈ F (red p) := ⟨x, fun e he => (hp e he).trans (rem p e he).symm, rfl⟩
    obtain ⟨c, hc⟩ := hg _ ▸ hm
    let t := Function.update p i c
    have ht (j) (hj : j ∈ support S) : t j = p j := by
      have hji : j ≠ i := fun he => hi (he ▸ hj)
      exact Function.update_of_ne hji _ _
    have hr : red t = red p := by
      funext j
      by_cases hj : j ∈ support S
      · simp [red, hj, ht j hj]
      · simp [red, hj]
    refine ⟨t, ?_⟩
    rintro e (rfl | he)
    · change q i x = g (red t, t i)
      rw [hr, show t i = c from Function.update_self ..]
      exact hc.symm
    · exact (hp e he).trans (hS.1 e he _ _ ht).symm

/-- Suppose compact metric coordinates separate the points of a compact Hausdorff space.
If saturation of an open set under equality of any subfamily of coordinates is open,
the entire space is a continuous image of a Cantor cube (or is empty). -/
theorem dyadic_of_open_coordinates {X I : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (M : I → Type) [∀ i, MetricSpace (M i)] [∀ i, CompactSpace (M i)]
    (q : ∀ i, X → M i) (hq : ∀ i, Continuous (q i))
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y)
    (hop : ∀ (s : Set I) (U : Set X), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y}) :
    DyadicSpace X := by
  classical
  refine ⟨inferInstance, inferInstance, ?_⟩
  cases isEmpty_or_nonempty X with
  | inl h => exact Or.inl h
  | inr hn =>
    obtain ⟨S, hS, hmax⟩ := zorn_subset {T | Good q T} fun c hc hh =>
      ⟨⋃₀ c, good_sUnion q hq hh hc, fun _ => subset_sUnion_of_mem⟩
    have hs (i : I) : i ∈ support S := by
      by_contra hi
      obtain ⟨u, hu⟩ := good_insert q hq hop hS i hi
      exact hi ⟨⟨i, u⟩, hmax hu (subset_insert _ _) (Or.inl rfl), rfl⟩
    have pick (i : I) : ∃ u : C(Bits I, M i), (⟨i, u⟩ : Entry M) ∈ S := by
      obtain ⟨⟨j, u⟩, hu, rfl⟩ := hs i
      exact ⟨u, hu⟩
    choose u hu using pick
    choose f hf using hS.2.1
    have eqn (p) (i) : q i (f p) = u i p := hf p _ (hu i)
    let emb (x : X) (i : I) := q i x
    have he := (continuous_pi hq).isClosedEmbedding (f := emb) (fun x y h =>
      hsep x y (congrFun h))
    have hfc : Continuous f := he.isEmbedding.continuous_iff.2 (continuous_pi fun i =>
      (u i).continuous.congr (fun p => (eqn p i).symm))
    have hfs : Surjective f := by
      intro x
      obtain ⟨p, hp⟩ := hS.2.2 x
      exact ⟨p, hsep _ _ fun i => (eqn p i).trans (hp _ (hu i)).symm⟩
    exact Or.inr ⟨I × ℕ, fun t => f (Function.curry t),
      hfc.comp (continuous_pi fun i => continuous_pi fun n => continuous_apply (i, n)),
      fun x => by obtain ⟨p, rfl⟩ := hfs x; exact ⟨Function.uncurry p, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_005
