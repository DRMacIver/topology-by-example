/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer065
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer072
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.InductiveDimension.Functions
import Mathlib.Topology.Instances.ZMultiples
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer073`

DAG-level domain-clustered bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SingularFibers/Conclusions.lean
section _Consolidated_001

/-!
# Consequences of a one-dimensional subspace with no compact curves

Suppose a compact metrizable space has a one-dimensional subspace and all of
its weakly infinite-dimensional compact subspaces are totally disconnected.
The one-dimensional subspace has property C, yet every compact subspace with
property C has dimension zero. This answers the three questions by separating
arbitrary subspaces from compact ones.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CoverTests

/-- The example needed for TBE-OP-1176, TBE-OP-3346 and TBE-OP-4021. -/
def ExampleExists : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ MetrizableSpace X ∧
    (∃ S : Set X, CoveringDimLe 1 S ∧ ¬ CoveringDimLe 0 S) ∧
    ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K → IsTotallyDisconnected K

variable {X : Type} [TopologicalSpace X] [MetrizableSpace X]

private theorem propertyC_of_one [SecondCountableTopology X] (h : CoveringDimLe 1 X) :
    RecentProgress3Part1.IsCSpace X := by
  have : FiniteDimensionalSpace X :=
    ⟨1, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact propertyC_of_countableDimensional

private theorem weak_of_C (h : RecentProgress3Part1.IsCSpace X) :
    IsWeaklyInfiniteDimensional X :=
  weak_iff_binary_screens.mpr fun _ hu ↦ screens_of_propertyC h hu

private theorem compact_dim_zero {K : Set X} (hk : IsCompact K)
    (ht : IsTotallyDisconnected K) : CoveringDimLe 0 K := by
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  have : TotallyDisconnectedSpace ↥K := totallyDisconnectedSpace_subtype_iff.mpr ht
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥K))

private theorem strong_of_example [CompactSpace X] {S : Set X} (hs : ¬ CoveringDimLe 0 S)
    (ht : ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K → IsTotallyDisconnected K) :
    ¬ IsWeaklyInfiniteDimensional X := by
  intro hw
  have : TotallyDisconnectedSpace X :=
    ⟨ht univ isCompact_univ (weak_of_isClosed hw isClosed_univ)⟩
  exact hs (Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥S)))

/-- The compactum contains a one-dimensional subspace but no compact such subspace. -/
theorem not_1176_of_example (h : ExampleExists) :
    ¬ ContinuaAndDimension.CompactMetricOneDimSubsetImpliesCompactOneDimSubset := by
  obtain ⟨X, _, hc, hm, hs, ht⟩ := h
  intro h₁
  obtain ⟨K, hk, hd, hn⟩ := h₁ X hc hm hs
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  exact hn (compact_dim_zero hk (ht K hk (weak_of_coveringDimLe hd)))

/-- The closed-subspace condition for strong infinite dimension need not extend
to arbitrary subspaces. -/
theorem not_3346_of_example (h : ExampleExists) :
    ¬ Opit2Ch57To70.FedorchukCompactHereditarilyNonWidIsStrongly := by
  obtain ⟨X, _, hc, hm, ⟨S, hd, hn⟩, ht⟩ := h
  intro h₁
  have hw := strong_of_example hn ht
  have hclosed : ∀ F : Set X, IsClosed F → CoveringDimLe 0 F ∨ ¬ IsWeaklyInfiniteDimensional F :=
    fun F hf ↦ or_iff_not_imp_left.mpr fun h₀ hF ↦
      h₀ (compact_dim_zero hf.isCompact (ht F hf.isCompact hF))
  exact (h₁ X hc hm ⟨hw, hclosed⟩ S).resolve_left hn (weak_of_C (propertyC_of_one hd))

/-- The closed-subspace condition for failure of property C need not extend to
arbitrary subspaces. -/
theorem not_4021_of_example (h : ExampleExists) :
    ¬ Opit2Ch57To70.FedorchukCompactHereditarilyNonCIsStrongly := by
  obtain ⟨X, _, hc, hm, ⟨S, hd, hn⟩, ht⟩ := h
  intro h₁
  have hw : ¬ Opit2Ch57To70.IsCSpace X :=
    fun hC ↦ strong_of_example hn ht (weak_of_C (opit_C_iff.mp hC))
  have hclosed : ∀ F : Set X, IsClosed F → CoveringDimLe 0 F ∨ ¬ Opit2Ch57To70.IsCSpace F :=
    fun F hf ↦ or_iff_not_imp_left.mpr fun h₀ hF ↦
      h₀ (compact_dim_zero hf.isCompact (ht F hf.isCompact (weak_of_C (opit_C_iff.mp hF))))
  exact (h₁ X hc hm ⟨hw, hclosed⟩ S).resolve_left hn (opit_C_iff.mpr (propertyC_of_one hd))

end TopologyByExample.OpenProblems.SingularFibers

end

end _Consolidated_001

-- Source: SingularFibers/Oscillation.lean
section _Consolidated_002

/-!
# An oscillating coordinate on a compact connected space

Suppose a continuous coordinate is prescribed as a function of a nonnegative
parameter whenever the parameter is positive. If the parameter attains both
zero and a positive value, its zero fiber sees the whole cluster set of the
function at zero.

We use a function whose cluster set contains a nontrivial continuum, but
whose allowed values at zero have only totally disconnected weakly
infinite-dimensional compact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

open CoverTests

/-- The cube used for the auxiliary coordinates. -/
abbrev Cube := ℕ → unitInterval

/-- Data for one oscillating coordinate. A nontrivial connected set is approached
at zero. The allowed values at zero may form a larger set. -/
structure Oscillation where
  /-- Possible values over zero. -/
  H : Set Cube
  /-- Prescribed value at a positive parameter. -/
  g : ℝ → Cube
  /-- Away from zero, the prescription is continuous. -/
  cont : ContinuousOn g (Ioi 0)
  /-- The relation includes all limits. -/
  closed : IsClosed {p : ℝ × Cube | (p.1 = 0 ∧ p.2 ∈ H) ∨ (0 < p.1 ∧ p.2 = g p.1)}
  /-- A restriction on the compact subspaces of the allowed set. -/
  thin : ∀ F : Set Cube, F ⊆ H → IsCompact F → IsWeaklyInfiniteDimensional F →
    IsTotallyDisconnected F
  /-- Some nontrivial connected set occurs in the cluster set at zero. -/
  cluster : ∃ L : Set Cube, IsPreconnected L ∧ ¬ L.Subsingleton ∧
    ∀ δ : ℝ, 0 < δ → L ⊆ closure (g '' Ioo 0 δ)

namespace Oscillation

variable (o : Oscillation)

/-- The allowed pairs of a parameter and its auxiliary coordinate. -/
def Allows (t : ℝ) (z : Cube) : Prop :=
  (t = 0 ∧ z ∈ o.H) ∨ (0 < t ∧ z = o.g t)

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X]
  {d : X → ℝ} {v : X → Cube}

private theorem mem_zero_image (hd : Continuous d) (hv : Continuous v)
    (ha : ∀ x, o.Allows (d x) (v x)) {x y : X} (hx : d x = 0) (hy : 0 < d y)
    {z : Cube} (hz : ∀ δ : ℝ, 0 < δ → z ∈ closure (o.g '' Ioo 0 δ)) :
    z ∈ v '' {u | d u = 0} := by
  let f : X → ℝ × Cube := fun u ↦ (d u, v u)
  have hf : Continuous f := hd.prodMk hv
  have hm : (0, z) ∈ closure (range f) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hA
    obtain ⟨_, hb, t, ⟨ht, ht'⟩, rfl⟩ :=
      mem_closure_iff_nhds.mp (hz _ (lt_min hε hy)) B hB
    obtain ⟨u, _, hu⟩ := isPreconnected_univ.intermediate_value (mem_univ x)
      (mem_univ y) hd.continuousOn (show t ∈ Icc (d x) (d y) from
        ⟨hx.trans_le ht.le, (lt_min_iff.mp ht').2.le⟩)
    have hvu : v u = o.g t := by
      have hp := ha u
      rw [hu] at hp
      exact (hp.resolve_left fun he ↦ ht.ne' he.1).2
    have htA : t ∈ A := hball (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos ht]
      exact (lt_min_iff.mp ht').1)
    exact ⟨(t, o.g t), hAB ⟨htA, hb⟩, u, Prod.ext hu hvu⟩
  obtain ⟨u, hu⟩ := (isCompact_range hf).isClosed.closure_subset hm
  exact ⟨u, congrArg Prod.fst hu, congrArg Prod.snd hu⟩

/-- A weakly infinite-dimensional compact connected space cannot cross zero if
the auxiliary coordinate separates points over zero. -/
theorem no_crossing (hw : IsWeaklyInfiniteDimensional X)
    (hd : Continuous d) (hv : Continuous v)
    (ha : ∀ x, o.Allows (d x) (v x)) (hi : InjOn v {u | d u = 0})
    {x y : X} (hx : d x = 0) (hy : 0 < d y) : False := by
  let Z := {u | d u = 0}
  have hZ : IsClosed Z := isClosed_eq hd continuous_const
  have : CompactSpace ↥Z := isCompact_iff_compactSpace.mp hZ.isCompact
  let w : Z → Cube := fun u ↦ v u
  have hc : Continuous w := hv.comp continuous_subtypeVal
  have he : IsEmbedding w :=
    (hc.isClosedEmbedding fun a b h ↦ Subtype.ext (hi a.property b.property h)).isEmbedding
  have hH : range w ⊆ o.H := by
    rintro _ ⟨u, rfl⟩
    exact ((ha u).resolve_right fun h ↦ h.1.ne' u.property).2
  have ht := o.thin _ hH (isCompact_range hc)
    ((weak_iff_of_homeomorph he.toHomeomorph).mp (weak_of_isClosed hw hZ))
  obtain ⟨L, hL, hn, hl⟩ := o.cluster
  apply hn
  refine ht L ?_ hL
  intro z hz
  obtain ⟨u, hu, rfl⟩ := o.mem_zero_image hd hv ha hx hy (fun δ hδ ↦ hl δ hδ hz)
  exact ⟨⟨u, hu⟩, rfl⟩

end Oscillation

end TopologyByExample.OpenProblems.SingularFibers

end

end _Consolidated_002

-- Source: TbeOp0336/Transport.lean
section _Consolidated_003

/-!
# Transporting two labels along intervals

All fibers with the same coordinate can be labeled at once. At each
endpoint the two available labelings differ by at most one swap, even
if the fibers form a disconnected set. Passing around the circle twice
therefore retains the original labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

variable {X : Type} [MetricSpace X] (D : Set X) (z : X → Circ)

/-- The points over a specified real representative. -/
def level (t : ℝ) := {x ∈ D | z x = p t}

/-- The part of the pullback over an interval. -/
def track (a b : ℝ) : Set (ℝ × X) := {w | w.1 ∈ Icc a b ∧ w.2 ∈ level D z w.1}

/-- Labels on a closed interval, varying continuously in the pullback. -/
structure Run (ρ a b : ℝ) (F : ℝ × X → Bool) : Prop where
  cont : ContinuousOn F (track D z a b)
  lab : ∀ t ∈ Icc a b, Labels ρ (level D z t) (fun x => F (t, x))

variable {D z} {ρ a b c : ℝ} {F G : ℝ × X → Bool}

private theorem track_closed (hd : IsClosed D) (hz : Continuous z) :
    IsClosed (track D z a b) :=
  (isClosed_Icc.preimage continuous_fst).inter ((hd.preimage continuous_snd).inter
    (isClosed_eq (hz.comp continuous_snd) (cp.comp continuous_fst)))

private theorem Run.swap (hf : Run D z ρ a b F) (w : Bool) :
    Run D z ρ a b (fun x => F x ^^ w) := by
  refine ⟨(show Continuous (fun y => y ^^ w) from continuous_of_discreteTopology).comp_continuousOn
    hf.cont, ?_⟩
  intro t ht x hx y hy
  exact Bool.xor_left_inj.trans (hf.lab t ht x hx y hy)

private theorem Run.paste (hd : IsClosed D) (hz : Continuous z)
    (hf : Run D z ρ a b F) (hg : Run D z ρ b c G)
    (he : ∀ x ∈ level D z b, F (b, x) = G (b, x)) :
    Run D z ρ a c (fun w => if w.1 ≤ b then F w else G w) := by
  constructor
  · have h₁ : ContinuousOn (fun w => if w.1 ≤ b then F w else G w) (track D z a b) :=
      hf.cont.congr fun _ hw => ite_eq_left hw.1.2
    have h₂ : ContinuousOn (fun w => if w.1 ≤ b then F w else G w) (track D z b c) := by
      apply hg.cont.congr
      rintro ⟨t, x⟩ ⟨⟨ht, _⟩, hx⟩
      change (if t ≤ b then F (t, x) else G (t, x)) = G (t, x)
      split
      · obtain rfl := le_antisymm (by assumption : t ≤ b) ht
        exact he x hx
      · rfl
    apply (h₁.union_of_isClosed h₂ (track_closed hd hz) (track_closed hd hz)).mono
    rintro ⟨t, x⟩ ⟨⟨h1, h2⟩, hx⟩
    exact (le_total t b).imp (fun h => ⟨⟨h1, h⟩, hx⟩) fun h => ⟨⟨h, h2⟩, hx⟩
  · intro t ht
    by_cases h : t ≤ b
    · simpa only [h, ↓reduceIte] using hf.lab t ⟨ht.1, h⟩
    · simpa only [h, ↓reduceIte] using hg.lab t ⟨(not_le.mp h).le, ht.2⟩

private theorem attach (hd : IsClosed D) (hz : Continuous z) (hab : a ≤ b)
    (hbc : b ≤ c) (hf : Run D z ρ a b F) (hg : Run D z ρ b c G) :
    ∃ H, Run D z ρ a c H := by
  obtain ⟨w, hw⟩ := (hf.lab b ⟨hab, le_rfl⟩).change (hg.lab b ⟨le_rfl, hbc⟩)
  exact ⟨_, hf.paste hd hz (hg.swap w) hw⟩

/-- Refine the chart cover on one traversal and splice labels at shared endpoints. -/
theorem first_turn (hd : IsClosed D) (hz : Continuous z)
    (h : ∀ u : Circ, ∃ (U : Set Circ) (g : X → Bool), IsOpen U ∧ u ∈ U ∧
      ContinuousOn g (D ∩ z ⁻¹' U) ∧ Labels ρ (D ∩ z ⁻¹' U) g) :
    ∃ H, Run D z ρ 0 2 H := by
  choose U g ho hu hc hl using h
  let A (u : Circ) : Set (Icc (0 : ℝ) 2) := (p ∘ Subtype.val) ⁻¹' U u
  have hA (u) : IsOpen (A u) := (ho u).preimage (cp.comp continuous_subtypeVal)
  have hcv : univ ⊆ ⋃ u, A u := fun t _ => mem_iUnion.mpr ⟨p t.val, hu _⟩
  obtain ⟨t, ht, hm, ⟨m, htop⟩, he⟩ :=
    exists_monotone_Icc_subset_open_cover_Icc (by norm_num : (0 : ℝ) ≤ 2) hA hcv
  have step (i : ℕ) : ∃ H, Run D z ρ (t i) (t (i + 1)) H := by
    obtain ⟨u, hs⟩ := he i
    have sub (r : ℝ) (hr : r ∈ Icc (t i).val (t (i + 1)).val) :
        level D z r ⊆ D ∩ z ⁻¹' U u := by
      intro x hx
      have h' : r ∈ Icc (0 : ℝ) 2 :=
        ⟨(t i).property.1.trans hr.1, hr.2.trans (t (i + 1)).property.2⟩
      have hh : p r ∈ U u := hs (show (⟨r, h'⟩ : Icc (0 : ℝ) 2) ∈ _ from ⟨hr.1, hr.2⟩)
      exact ⟨hx.1, show z x ∈ U u from hx.2.symm ▸ hh⟩
    exact ⟨g u ∘ Prod.snd, (hc u).comp continuous_snd.continuousOn
      (fun _ hw => sub _ hw.1 hw.2), fun _ hr => (hl u).restrict (sub _ hr)⟩
  have aux (i : ℕ) : ∃ H, Run D z ρ 0 (t (i + 1)) H := by
    induction i with
    | zero => simpa only [ht] using step 0
    | succ i ih =>
      obtain ⟨F, hf⟩ := ih
      obtain ⟨G, hg⟩ := step (i + 1)
      exact attach hd hz (t (i + 1)).property.1 (hm (Nat.le_succ _)) hf hg
  simpa only [htop (m + 1) (Nat.le_succ _)] using aux m

/-- The discrepancy after one turn is a single bit, which cancels when repeated. -/
theorem twice (hd : IsClosed D) (hz : Continuous z) (hf : Run D z ρ 0 2 F) :
    ∃ H, Run D z ρ 0 4 H ∧ ∀ x ∈ level D z 0, H (0, x) = H (4, x) := by
  have per (t : ℝ) : level D z (t - 2) = level D z t := by
    have hh : p (t - 2) = p t := by simp [p]
    simp only [level, hh]
  have h0 : level D z 2 = level D z 0 := by simpa using (per 2).symm
  have lab : Labels ρ (level D z 0) (fun x => F (2, x)) := by
    rw [← h0]
    exact hf.lab 2 (by norm_num)
  obtain ⟨w, hw⟩ := lab.change (hf.lab 0 (by norm_num))
  let G (u : ℝ × X) := F (u.1 - 2, u.2)
  have hg : Run D z ρ 2 4 G := by
    have sub (t : ℝ) (ht : t ∈ Icc (2 : ℝ) 4) : t - 2 ∈ Icc (0 : ℝ) 2 :=
      ⟨by linarith [ht.1], by linarith [ht.2]⟩
    constructor
    · exact hf.cont.comp (f := fun u : ℝ × X => (u.1 - 2, u.2))
        ((continuous_fst.sub continuous_const).prodMk continuous_snd).continuousOn
        fun u hu => ⟨sub _ hu.1, (per u.1).symm ▸ hu.2⟩
    · intro t ht
      rw [← per t]
      exact hf.lab _ (sub t ht)
  have seam (x) (hx : x ∈ level D z 2) : F (2, x) = (G (2, x) ^^ w) := by
    simpa only [G, sub_self] using hw x (h0 ▸ hx)
  refine ⟨_, hf.paste hd hz (hg.swap w) seam, ?_⟩
  intro x hx
  norm_num [G]
  rw [hw x hx, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_003

-- Source: WeakDimension/Light.lean
section _Consolidated_004

/-!
# Weak infinite-dimensionality of fibers, products and domains

The three questions about zero-dimensional, finite-dimensional and weakly
infinite-dimensional fibers are equivalent on compact metrizable spaces.
Indeed a strongly infinite-dimensional domain contains a closed strongly
infinite-dimensional subspace on which all the fibers are totally disconnected.
Now restrict the map to this subspace and take its image as codomain.

The common assertion follows from the property C conjecture and implies the
product conjecture. In particular a counterexample to the product conjecture
would also give a weakly infinite-dimensional compactum of positive dimension
without one-dimensional compact subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

open ContinuaAndDimension RecentProgress2

/-- A positive answer to TBE-OP-0699 implies a positive answer to TBE-OP-0253. -/
theorem tbe_op_0699_implies_0253 (h : ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  intro X Y _ _ f _ _ _ _ hf hy hw
  by_contra hn
  obtain ⟨S, hs, hS, ht⟩ := exists_strong_remainder hn
  exact hS (weak_of_light_restriction h hf hy hs fun y ↦
    ht _ (isClosed_singleton.preimage hf).isCompact (hw y))

/-- The weakly infinite-dimensional fiber question is equivalent to the
zero-dimensional fiber question. -/
theorem tbe_op_0253_iff_0699 :
    PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid ↔
      ZeroDimFiberMapOntoWeaklyInfiniteDim :=
  ⟨fun h ↦ tbe_op_3375_implies_0699 (tbe_op_0253_implies_3375 h), tbe_op_0699_implies_0253⟩

/-- Allowing all finite dimensions does not change the light-map question. -/
theorem tbe_op_3375_iff_0699 :
    QagtPartQ1.FedorchukFiniteDimMapOntoWidCompactum ↔ ZeroDimFiberMapOntoWeaklyInfiniteDim :=
  ⟨tbe_op_3375_implies_0699, fun h ↦ tbe_op_0253_implies_3375 (tbe_op_0699_implies_0253 h)⟩

/-- The product question follows from the light-map question. -/
theorem tbe_op_0699_implies_0086 (h : ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    ProductWeaklyInfiniteDimCompacta :=
  tbe_op_0253_implies_0086 (tbe_op_0699_implies_0253 h)

/-- The property C conjecture is equivalent to stability at every finite step
together with passage from all finite steps to property C. -/
theorem tbe_op_0090_iff_hierarchy :
    PolTorunczykWeaklyInfiniteDimCompactHasPropertyC ↔
      Opit2Ch57To70.FedorchukCompactMetricCEqOmegaC ∧
      Opit2Ch57To70.FedorchukCompactMetricMCStability :=
  tbe_op_0090_iff.trans (tbe_op_0091_iff.symm.trans tbe_op_0091_iff_hierarchy)

/-- The property C conjecture implies the product conjecture. -/
theorem tbe_op_0090_implies_0086 (h : PolTorunczykWeaklyInfiniteDimCompactHasPropertyC) :
    ProductWeaklyInfiniteDimCompacta :=
  tbe_op_0253_implies_0086 (tbe_op_0091_implies_0253 (tbe_op_0091_iff.mpr (tbe_op_0090_iff.mp h)))

/-- A counterexample to the product conjecture implies the existence requested in
TBE-OP-0490. -/
theorem tbe_op_0490_of_not_0086 (h : ¬ ProductWeaklyInfiniteDimCompacta) :
    WeaklyInfiniteDimCompactumNoOneDimSubcompactum :=
  tbe_op_0490_of_not_0091 fun hc ↦ h (tbe_op_0253_implies_0086 (tbe_op_0091_implies_0253 hc))

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_004
