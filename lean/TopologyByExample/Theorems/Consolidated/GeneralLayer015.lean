/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Order.Group.End
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Fintype.Order
public import Mathlib.Data.Rat.Encodable
public import Mathlib.SetTheory.Ordinal.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.Int
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.UniformSpace.Real
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.Consolidated.GeneralLayer030
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.SparseTwin083

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer015`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SeparateContinuity/GroupContinuity.lean
section _Consolidated_001

/-!
# Continuity of the operations in `Δ`-nonmeager groups

Let `G` be a group with a topology in which left and right translations are continuous (a
semitopological group, `SeparatelyContinuousMul G`). If `G` is `Δ`-nonmeager as a space, the
operations of `G` are much better behaved than separate continuity alone suggests.

## Main results

* `exists_mul_inv_mem_closure`: for every open `U ∋ 1` there is an open `W ∋ 1` such that
  `y * x⁻¹ ∈ closure (U * V)` for all `x, y ∈ W` and every open `V ∋ 1`. This is the density
  form of Reznichenko's Proposition 26.
* `isTopologicalGroup_of_deltaNonmeager_of_continuousMul`: a regular `Δ`-nonmeager group with
  jointly continuous multiplication (a paratopological group) is a topological group.
* `isTopologicalGroup_of_deltaNonmeager`: a regular `Δ`-nonmeager semitopological group is a
  topological group, provided that every nonempty open `A` contains a nonempty open `A'` with
  `V * A' ⊆ A` for some open `V ∋ 1`.

The last hypothesis is a weak form of continuity of multiplication.

## Implementation notes

The proofs work with preimages under translations (for instance `(· * x⁻¹) ⁻¹' U` in place of
`U * {x}`), which keeps the pointwise set arithmetic to a minimum.

## References

* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203
  (arXiv:2106.01803), Theorem 1: `Δ`-Baire paratopological groups are topological groups. Our
  `isTopologicalGroup_of_deltaNonmeager_of_continuousMul` is a variant of it for the density form
  of the definition, using regularity.
* E. Reznichenko, *Continuity in right semitopological groups*, arXiv:2205.06316v5 (published
  in Topology Appl. 351 (2024)), Proposition 26 and Theorem 10 with Lemmas 5 and 6; the numbering
  is that of the arXiv version, which was read in part (Sections 6 to 8); the published version
  was not read. The proof of `isTopologicalGroup_of_deltaNonmeager` is a reconstruction of that
  argument, written for this file, in the two-sided semitopological setting and with the
  hypothesis on open sets above in place of feeble continuity of multiplication.
* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint, which cites this
  result as its Theorem 1.3, from W. B. Moors, Topology Appl. 230 (2017) (not read), and from
  Theorem 7.8 of the published version of the paper above.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.SeparateContinuity

variable {G : Type*} [Group G] [TopologicalSpace G]

section Semitopological

variable [SeparatelyContinuousMul G]

/-- In a `Δ`-nonmeager semitopological group, for every open `U ∋ 1` there is a nonempty open
`W₀` such that `y * x⁻¹ ∈ closure (U * V)` for all `x, y ∈ W₀` and every open `V ∋ 1`. -/
theorem exists_open_nonempty_mul_inv_mem_closure (hG : DeltaNonmeager G) {U : Set G}
    (hU : IsOpen U) (h1 : (1 : G) ∈ U) : ∃ W₀ : Set G, IsOpen W₀ ∧ W₀.Nonempty ∧
      ∀ x ∈ W₀, ∀ y ∈ W₀, ∀ V : Set G, IsOpen V → (1 : G) ∈ V →
        y * x⁻¹ ∈ closure (U * V) := by
  obtain ⟨W₀, hW₀o, hW₀ne, hW₀⟩ := hG (fun x => (· * x⁻¹) ⁻¹' U) fun x =>
    ((continuous_mul_const x⁻¹).isOpen_preimage U hU).mem_nhds (by simpa using h1)
  refine ⟨W₀, hW₀o, hW₀ne, fun x hx y hy V hV h1V => ?_⟩
  have hy' : y ∈ closure ((· * x⁻¹) ⁻¹' (U * V)) := by
    rw [mem_closure_iff]
    intro B hB hyB
    obtain ⟨a, ⟨haV, -⟩, b, ⟨hbB, -⟩, hab⟩ := hW₀ ((· * x⁻¹) ⁻¹' V ∩ W₀) (B ∩ W₀)
      (((continuous_mul_const x⁻¹).isOpen_preimage V hV).inter hW₀o) (hB.inter hW₀o)
      ⟨x, by simpa using h1V, hx⟩ ⟨y, hyB, hy⟩ inter_subset_right inter_subset_right
    refine ⟨b, hbB, ?_⟩
    have hb : b * x⁻¹ = (b * a⁻¹) * (a * x⁻¹) := by group
    change b * x⁻¹ ∈ U * V
    rw [hb]
    exact mul_mem_mul hab haV
  exact (continuous_mul_const x⁻¹).closure_preimage_subset (U * V) hy'

/-- **Reznichenko, Proposition 26 (density form).** In a `Δ`-nonmeager semitopological group,
for every open `U ∋ 1` there is an open `W ∋ 1` such that `y * x⁻¹ ∈ closure (U * V)` for all
`x, y ∈ W` and every open `V ∋ 1`. -/
theorem exists_mul_inv_mem_closure (hG : DeltaNonmeager G) {U : Set G} (hU : IsOpen U)
    (h1 : (1 : G) ∈ U) : ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      ∀ x ∈ W, ∀ y ∈ W, ∀ V : Set G, IsOpen V → (1 : G) ∈ V → y * x⁻¹ ∈ closure (U * V) := by
  obtain ⟨W₀, hW₀o, ⟨g, hg⟩, hW₀⟩ := exists_open_nonempty_mul_inv_mem_closure hG hU h1
  refine ⟨(· * g) ⁻¹' W₀, (continuous_mul_const g).isOpen_preimage _ hW₀o,
    by simpa using hg, fun x hx y hy V hV h1V => ?_⟩
  have h := hW₀ (x * g) hx (y * g) hy V hV h1V
  rwa [show y * g * (x * g)⁻¹ = y * x⁻¹ by group] at h

/-- A semitopological group in which multiplication is continuous at `(1, 1)` and inversion is
continuous at `1` is a topological group. -/
theorem isTopologicalGroup_of_tendsto
    (hmul : Tendsto (Function.uncurry ((· * ·) : G → G → G)) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1))
    (hinv : Tendsto (fun x : G => x⁻¹) (𝓝 1) (𝓝 1)) : IsTopologicalGroup G :=
  IsTopologicalGroup.of_nhds_one hmul hinv
    (fun x₀ => by simpa using ((Homeomorph.mulLeft x₀).map_nhds_eq 1).symm)
    (fun x₀ => by simpa using (IsTopologicalGroup.continuous_conj x₀).tendsto 1)

end Semitopological

section Paratopological

variable [ContinuousMul G]

/-- **Regular `Δ`-nonmeager paratopological groups are topological groups** (a variant of
Reznichenko, *Continuity of the inverse*, Theorem 1). -/
theorem isTopologicalGroup_of_deltaNonmeager_of_continuousMul [RegularSpace G]
    (hG : DeltaNonmeager G) : IsTopologicalGroup G := by
  refine isTopologicalGroup_of_tendsto ?_ (tendsto_def.2 fun O hO => ?_)
  · rw [← nhds_prod_eq]
    simpa [Function.uncurry_def] using (continuous_mul.tendsto ((1 : G), (1 : G)))
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨U, hUo, h1U, hUU⟩ := exists_open_nhds_one_mul_subset hC
  obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_closure hG hUo h1U
  refine mem_of_superset (hWo.mem_nhds h1W) fun x hx => hCO ?_
  have h := hW x hx 1 h1W U hUo h1U
  rw [one_mul] at h
  exact closure_minimal hUU hCc h

end Paratopological

section Semitopological

variable [SeparatelyContinuousMul G]

omit [SeparatelyContinuousMul G] in
/-- Under the hypothesis `hL` of `isTopologicalGroup_of_deltaNonmeager`, every nonempty open set
`S` contains `Q * Q * {q}` for some point `q` and some open `Q ∋ 1`. -/
theorem exists_mul_mul_mem_of_hL
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A)
    {S : Set G} (hS : IsOpen S) (hne : S.Nonempty) :
    ∃ q : G, ∃ Q : Set G, IsOpen Q ∧ (1 : G) ∈ Q ∧ ∀ a ∈ Q, ∀ b ∈ Q, a * b * q ∈ S := by
  obtain ⟨A₁, V₁, hA₁, hA₁ne, -, hV₁, h1V₁, hV₁A₁⟩ := hL S hS hne
  obtain ⟨A₂, V₂, -, ⟨q, hq⟩, -, hV₂, h1V₂, hV₂A₂⟩ := hL A₁ hA₁ hA₁ne
  refine ⟨q, V₁ ∩ V₂, hV₁.inter hV₂, ⟨h1V₁, h1V₂⟩, fun a ha b hb => ?_⟩
  rw [mul_assoc]
  exact hV₁A₁ (mul_mem_mul ha.1 (hV₂A₂ (mul_mem_mul hb.2 hq)))

/-- Under the hypotheses of `isTopologicalGroup_of_deltaNonmeager`, inversion is feebly
continuous: every nonempty open set `S` contains the inverses of all points of some nonempty
open set `T`. -/
theorem exists_inv_mem_of_hL [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A)
    {S : Set G} (hS : IsOpen S) (hne : S.Nonempty) :
    ∃ T : Set G, IsOpen T ∧ T.Nonempty ∧ ∀ t ∈ T, t⁻¹ ∈ S := by
  obtain ⟨S', hS'o, hS'ne, hS'S⟩ := exists_open_nonempty_closure_subset hS hne
  obtain ⟨q, Q, hQo, h1Q, hQ⟩ := exists_mul_mul_mem_of_hL hL hS'o hS'ne
  obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_closure hG hQo h1Q
  refine ⟨(q * ·) ⁻¹' W, (continuous_const_mul q).isOpen_preimage _ hWo,
    ⟨q⁻¹, by simpa using h1W⟩, fun t ht => hS'S ?_⟩
  have h := hW (q * t) ht 1 h1W Q hQo h1Q
  rw [one_mul] at h
  have h2 : (q * t)⁻¹ * q ∈ closure ((· * q) '' (Q * Q)) :=
    image_closure_subset_closure_image (continuous_mul_const q) (mem_image_of_mem _ h)
  rw [show t⁻¹ = (q * t)⁻¹ * q by group]
  refine closure_mono ?_ h2
  rintro _ ⟨_, ⟨a, ha, b, hb, rfl⟩, rfl⟩
  exact hQ a ha b hb

/-- Under the hypotheses of `isTopologicalGroup_of_deltaNonmeager`, for every set `U` the
interior of the set of points lying in `closure (U * V)` for every open `V ∋ 1` is contained in
`closure U`. -/
theorem interior_subset_closure_of_hL [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A) (U : Set G) :
    interior {g : G | ∀ V : Set G, IsOpen V → (1 : G) ∈ V → g ∈ closure (U * V)} ⊆
      closure U := by
  by_contra hsub
  obtain ⟨g₀, hg₀, hg₀U⟩ := not_subset.1 hsub
  obtain ⟨q, Q, hQo, h1Q, hQ⟩ := exists_mul_mul_mem_of_hL hL
    (isOpen_interior.inter isClosed_closure.isOpen_compl) ⟨g₀, hg₀, hg₀U⟩
  obtain ⟨T, hTo, ⟨p, hp⟩, hT⟩ := exists_inv_mem_of_hL hG hL
    ((continuous_mul_const q⁻¹).isOpen_preimage Q hQo) ⟨q, by simpa using h1Q⟩
  -- the point `p⁻¹` lies in the set `S` produced above
  have hgS := hQ (p⁻¹ * q⁻¹) (hT p hp) 1 h1Q
  rw [mul_one, inv_mul_cancel_right] at hgS
  have hcl : ∀ V : Set G, IsOpen V → (1 : G) ∈ V → p⁻¹ ∈ closure (U * V) :=
    interior_subset hgS.1
  have hcl' := hcl ((· * p) ⁻¹' T) ((continuous_mul_const p).isOpen_preimage T hTo)
    (by simpa using hp)
  rw [mem_closure_iff] at hcl'
  obtain ⟨z, hzN, u, hu, v, hv, rfl⟩ := hcl' ((· * p) ⁻¹' Q)
    ((continuous_mul_const p).isOpen_preimage Q hQo) (by simpa using h1Q)
  have h := hQ (u * v * p) hzN ((v * p)⁻¹ * q⁻¹) (hT (v * p) hv)
  rw [show u * v * p * ((v * p)⁻¹ * q⁻¹) * q = u by group] at h
  exact h.2 (subset_closure hu)

/-- Under the hypotheses of `isTopologicalGroup_of_deltaNonmeager`, every neighbourhood `O` of
`1` contains `y * x⁻¹` for all `x, y` in some open `W ∋ 1`. -/
theorem exists_mul_inv_mem_of_hL [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A)
    {O : Set G} (hO : O ∈ 𝓝 (1 : G)) :
    ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧ ∀ x ∈ W, ∀ y ∈ W, y * x⁻¹ ∈ O := by
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨W, hWo, h1W, hW⟩ :=
    exists_mul_inv_mem_closure hG isOpen_interior (mem_interior_iff_mem_nhds.2 hC)
  have hD : (⋃ x ∈ W, (· * x) ⁻¹' W) ⊆ interior {g : G | ∀ V : Set G, IsOpen V →
      (1 : G) ∈ V → g ∈ closure (interior C * V)} := by
    refine interior_maximal (fun z hz => ?_)
      (isOpen_biUnion fun x _ => (continuous_mul_const x).isOpen_preimage W hWo)
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 hz
    simp only [mem_ofPred_eq]
    intro V hV h1V
    have h := hW x hx (z * x) hzx V hV h1V
    rwa [mul_inv_cancel_right] at h
  refine ⟨W, hWo, h1W, fun x hx y hy => hCO ?_⟩
  have hyx : y * x⁻¹ ∈ ⋃ x ∈ W, (· * x) ⁻¹' W := mem_biUnion hx (by simpa using hy)
  exact closure_minimal interior_subset hCc (interior_subset_closure_of_hL hG hL _ (hD hyx))

/-- **Reznichenko, Theorem 10 (semitopological form).** A regular `Δ`-nonmeager semitopological
group is a topological group, provided that every nonempty open set `A` contains a nonempty open
set `A'` with `V * A' ⊆ A` for some open `V ∋ 1`. -/
theorem isTopologicalGroup_of_deltaNonmeager [RegularSpace G] (hG : DeltaNonmeager G)
    (hL : ∀ A : Set G, IsOpen A → A.Nonempty → ∃ A' V : Set G, IsOpen A' ∧ A'.Nonempty ∧
      A' ⊆ A ∧ IsOpen V ∧ (1 : G) ∈ V ∧ V * A' ⊆ A) : IsTopologicalGroup G := by
  refine isTopologicalGroup_of_tendsto (tendsto_def.2 fun O hO => ?_)
    (tendsto_def.2 fun O hO => ?_)
  · obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_of_hL hG hL hO
    obtain ⟨W₂, hW₂o, h1W₂, hW₂⟩ := exists_mul_inv_mem_of_hL hG hL (hWo.mem_nhds h1W)
    have hN : W ∩ W₂ ∈ 𝓝 (1 : G) := inter_mem (hWo.mem_nhds h1W) (hW₂o.mem_nhds h1W₂)
    refine mem_of_superset (prod_mem_prod hN hN) ?_
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    have hb' : b⁻¹ ∈ W := by simpa using hW₂ b hb.2 1 h1W₂
    simpa using hW b⁻¹ hb' a ha.1
  · obtain ⟨W, hWo, h1W, hW⟩ := exists_mul_inv_mem_of_hL hG hL hO
    exact mem_of_superset (hWo.mem_nhds h1W) fun x hx => by simpa using hW x hx 1 h1W

end Semitopological

end TopologyByExample.SeparateContinuity

end

end _Consolidated_001

-- Source: SeparateContinuity/ProductDeltaNonmeager.lean
section _Consolidated_002

/-!
# Products of complete metric spaces are `Δ`-nonmeager

We show that the product `∀ i, M i` of an arbitrary family of nonempty complete (pseudo)metric
spaces, with the product topology, is `Δ`-nonmeager (`deltaNonmeager_pi`). In particular every
power `I → ℝ` of the real line and every power `I → ℤ` of the discrete space of integers is
`Δ`-nonmeager, for an index set `I` of any cardinality.

The argument is a direct one, written for this file, without topological games. Given a
neighbourhood assignment `P` such that every nonempty open set `W` contains nonempty open sets
`A`, `B` with `y ∉ P x` for all `x ∈ A`, `y ∈ B`, we build a decreasing sequence of basic open
cylinders `O n` (each restricting finitely many coordinates to balls) and points `w n ∈ O n`
such that `O (n + 1) ⊆ A n` and `w n ∈ B n`, where `A n`, `B n ⊆ O n` are the sets given for
`W = O n`. The point `w n` agrees with a fixed base point off the coordinates used so far, the
radii tend to zero and the centres of the balls are nested, so by completeness the centres
converge coordinatewise to a point `x` lying in every `O n`, and `w n → x` in the product
topology. Since `P x` is a neighbourhood of `x`, some `w n` lies in `P x` although `x ∈ A n` and
`w n ∈ B n`, a contradiction. The argument is in the spirit of the `Σ`-product argument of
Moors and of Reznichenko's theorem that products of Čech-complete spaces are `Δ`-Baire.

## Main results

* `exists_distCylinder_subset`: every open set of the product contains a basic cylinder
  around each of its points.
* `deltaNonmeager_pi`: a product of nonempty complete pseudometric spaces is `Δ`-nonmeager.
* `deltaNonmeager_pi_real`, `deltaNonmeager_pi_int`: the powers `I → ℝ` and `I → ℤ` are
  `Δ`-nonmeager.

## References

* W. B. Moors, *Any semitopological group that is homeomorphic to a product of Čech-complete
  spaces is a topological group*, Set-Valued Var. Anal. 21 (2013) 627–633, Example 1.
* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203,
  Theorem 3 (products of Čech-complete spaces are `Δ`-Baire; proved there with topological
  games).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

/-- A finite family of positive reals has a positive lower bound. -/
theorem exists_pos_le_of_finset {α : Type*} (s : Finset α) (f : α → ℝ)
    (hf : ∀ a ∈ s, 0 < f a) : ∃ δ > 0, ∀ a ∈ s, δ ≤ f a := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert b s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih fun a ha => hf a (Finset.mem_insert_of_mem ha)
    refine ⟨min δ (f b), lt_min hδ (hf b (Finset.mem_insert_self b s)), fun a ha => ?_⟩
    rcases Finset.mem_insert.1 ha with rfl | ha
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h a ha)

variable {ι : Type*} {M : ι → Type*} [∀ i, PseudoMetricSpace (M i)]

/-- The basic cylinder of the points whose coordinates in the finite set `E` lie within `ρ` of
those of `c`. -/
def distCylinder (E : Finset ι) (c : ∀ i, M i) (ρ : ℝ) : Set (∀ i, M i) :=
  {x | ∀ s ∈ E, dist (x s) (c s) < ρ}

/-- A basic cylinder is open. -/
theorem isOpen_distCylinder (E : Finset ι) (c : ∀ i, M i) (ρ : ℝ) :
    IsOpen (distCylinder E c ρ) := by
  have : distCylinder E c ρ = ⋂ s ∈ E, (fun x : ∀ i, M i => x s) ⁻¹' Metric.ball (c s) ρ := by
    ext x
    simp [distCylinder, Metric.mem_ball]
  rw [this]
  exact isOpen_biInter_finset fun s _ => Metric.isOpen_ball.preimage (continuous_apply s)

/-- A cylinder of positive radius contains its centre. -/
theorem mem_distCylinder_self (E : Finset ι) (c : ∀ i, M i) {ρ : ℝ} (hρ : 0 < ρ) :
    c ∈ distCylinder E c ρ := fun s _ => by simpa using hρ

/-- Cylinders shrink when coordinates are added or the radius decreases. -/
theorem distCylinder_mono {E E' : Finset ι} {c : ∀ i, M i} {ρ ρ' : ℝ} (hE : E ⊆ E')
    (hρ : ρ' ≤ ρ) : distCylinder E' c ρ' ⊆ distCylinder E c ρ :=
  fun _ hx s hs => (hx s (hE hs)).trans_le hρ

/-- Every open subset of the product contains a basic cylinder around each of its points. -/
theorem exists_distCylinder_subset {U : Set (∀ i, M i)} (hU : IsOpen U) {x : ∀ i, M i}
    (hx : x ∈ U) : ∃ E : Finset ι, ∃ ε > 0, distCylinder E x ε ⊆ U := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hU x hx
  have : ∀ i ∈ I, ∃ ε > 0, Metric.ball (x i) ε ⊆ u i := fun i hi =>
    Metric.isOpen_iff.1 (hu i hi).1 _ (hu i hi).2
  choose! ε hε hεu using this
  obtain ⟨δ, hδ, hδε⟩ := exists_pos_le_of_finset I ε hε
  exact ⟨I, δ, hδ, fun y hy => hIu fun i hi =>
    hεu i hi (Metric.mem_ball.2 ((hy i hi).trans_le (hδε i hi)))⟩

/-- A stage of the construction: a basic cylinder given by a finite set of coordinates, a centre
and a positive radius. -/
structure CylinderStage (M : ι → Type*) where
  /-- The finite set of restricted coordinates. -/
  E : Finset ι
  /-- The centre. -/
  c : ∀ i, M i
  /-- The radius. -/
  ρ : ℝ
  /-- The radius is positive. -/
  ρ_pos : 0 < ρ

/-- One step of the construction. If every nonempty open set `W` contains nonempty open sets
`A`, `B` with `y ∉ P x` for `x ∈ A`, `y ∈ B`, then from a stage `S` we get a smaller stage `T`
whose centre is nested in that of `S`, and a point `w` of the cylinder of `S`, equal to `a` off
the coordinates of `T`, with `w ∉ P x` for every `x` in the cylinder of `T`. -/
theorem exists_next_stage (a : ∀ i, M i) (P : (∀ i, M i) → Set (∀ i, M i))
    (H : ∀ W : Set (∀ i, M i), IsOpen W → W.Nonempty → ∃ A B : Set (∀ i, M i),
      IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ A ⊆ W ∧ B ⊆ W ∧
        ∀ x ∈ A, ∀ y ∈ B, y ∉ P x)
    (S : CylinderStage M) :
    ∃ T : CylinderStage M, ∃ w : ∀ i, M i, S.E ⊆ T.E ∧
      (∀ s ∈ S.E, dist (T.c s) (S.c s) + T.ρ < S.ρ) ∧ T.ρ ≤ S.ρ / 2 ∧
      (∀ s ∉ T.E, w s = a s) ∧ w ∈ distCylinder S.E S.c S.ρ ∧
      ∀ x ∈ distCylinder T.E T.c T.ρ, w ∉ P x := by
  classical
  obtain ⟨A, B, hA, hB, ⟨p, hp⟩, ⟨q, hq⟩, hAO, hBO, hAB⟩ :=
    H _ (isOpen_distCylinder S.E S.c S.ρ) ⟨S.c, mem_distCylinder_self _ _ S.ρ_pos⟩
  obtain ⟨J, δ, hδ, hJ⟩ := exists_distCylinder_subset hB hq
  obtain ⟨I, ε, hε, hI⟩ := exists_distCylinder_subset hA hp
  obtain ⟨η, hη, hηle⟩ := exists_pos_le_of_finset S.E (fun s => S.ρ - dist (p s) (S.c s))
    fun s hs => sub_pos.2 (hAO hp s hs)
  obtain ⟨w, hwB, hwa⟩ : ∃ w : ∀ i, M i, w ∈ B ∧ ∀ s ∉ J, w s = a s :=
    ⟨fun s => if s ∈ J then q s else a s, hJ fun s hs => by simp [hs, hδ],
      fun s hs => by simp [hs]⟩
  have hρpos : 0 < min (min ε (S.ρ / 2)) (η / 2) :=
    lt_min (lt_min hε (half_pos S.ρ_pos)) (half_pos hη)
  refine ⟨⟨S.E ∪ I ∪ J, p, min (min ε (S.ρ / 2)) (η / 2), hρpos⟩, w, ?_, ?_, ?_, ?_,
    hBO hwB, ?_⟩
  · intro s hs
    simp [hs]
  · intro s hs
    have h1 := hηle s hs
    have h2 : min (min ε (S.ρ / 2)) (η / 2) ≤ η / 2 := min_le_right _ _
    dsimp only at h1 ⊢
    linarith
  · exact (min_le_left _ _).trans (min_le_right _ _)
  · intro s hs
    exact hwa s fun h => hs (Finset.mem_union_right _ h)
  · intro x hx hwx
    refine hAB x (hI ?_) w hwB hwx
    exact distCylinder_mono (fun s hs => by simp [hs])
      ((min_le_left _ _).trans (min_le_left _ _)) hx

section Stages

variable {S : ℕ → CylinderStage M}

omit [∀ i, PseudoMetricSpace (M i)] in
/-- The radii of a halving sequence of stages starting at radius at most `1` are at most
`(1 / 2) ^ n`. -/
theorem stage_ρ_le (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) (n : ℕ) :
    (S n).ρ ≤ (1 / 2) ^ n := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    rw [pow_succ]
    linarith [hρ n]

omit [∀ i, PseudoMetricSpace (M i)] in
/-- The radii of a halving sequence of stages tend to zero. -/
theorem tendsto_stage_ρ (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) :
    Tendsto (fun n => (S n).ρ) atTop (𝓝 0) :=
  squeeze_zero (fun n => (S n).ρ_pos.le) (stage_ρ_le h0 hρ)
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))

/-- The balls of a nested sequence of stages are nested: from stage `m` on, the ball around
`(S k).c s` of radius `(S k).ρ` lies in the closed ball around `(S m).c s` of radius `(S m).ρ`. -/
theorem stage_dist_add_ρ_le (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {m k : ℕ} (hmk : m ≤ k) {s : ι} (hs : s ∈ (S m).E) :
    dist ((S k).c s) ((S m).c s) + (S k).ρ ≤ (S m).ρ := by
  induction k, hmk using Nat.le_induction with
  | base => simp
  | succ k hmk ih =>
    have hsk : s ∈ (S k).E := monotone_nat_of_le_succ hE hmk hs
    have := hc k s hsk
    have := dist_triangle ((S (k + 1)).c s) ((S k).c s) ((S m).c s)
    linarith

/-- Each restricted coordinate of the centres of a nested sequence of stages with radii tending
to zero is a Cauchy sequence. -/
theorem cauchySeq_stage_c (h0 : (S 0).ρ ≤ 1) (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2)
    (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {m : ℕ} {s : ι} (hs : s ∈ (S m).E) : CauchySeq fun n => (S n).c s := by
  rw [Metric.cauchySeq_iff']
  intro ε hε
  obtain ⟨N, hNε, hmN⟩ :=
    (((tendsto_stage_ρ h0 hρ).eventually (gt_mem_nhds hε)).and (eventually_ge_atTop m)).exists
  refine ⟨N, fun n hn => ?_⟩
  have := stage_dist_add_ρ_le hE hc hn (monotone_nat_of_le_succ hE hmN hs)
  linarith [(S n).ρ_pos]

/-- A limit of the centres in a restricted coordinate lies in each closed ball of the stages. -/
theorem dist_limit_le (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    {s : ι} {y : M s} (hy : Tendsto (fun n => (S n).c s) atTop (𝓝 y)) {m : ℕ}
    (hs : s ∈ (S m).E) : dist y ((S m).c s) ≤ (S m).ρ := by
  refine le_of_tendsto (hy.dist tendsto_const_nhds) (eventually_atTop.2 ⟨m, fun k hk => ?_⟩)
  have := stage_dist_add_ρ_le hE hc hk hs
  linarith [(S k).ρ_pos]

/-- The contradiction at the end of the construction: a sequence of stages and points with the
properties produced by `exists_next_stage` cannot exist. -/
theorem false_of_stages [∀ i, CompleteSpace (M i)] (a : ∀ i, M i)
    (P : (∀ i, M i) → Set (∀ i, M i)) (hP : ∀ x, P x ∈ 𝓝 x) (w : ℕ → ∀ i, M i)
    (h0 : (S 0).ρ ≤ 1) (hE : ∀ n, (S n).E ⊆ (S (n + 1)).E)
    (hc : ∀ n, ∀ s ∈ (S n).E, dist ((S (n + 1)).c s) ((S n).c s) + (S (n + 1)).ρ < (S n).ρ)
    (hρ : ∀ n, (S (n + 1)).ρ ≤ (S n).ρ / 2) (hwa : ∀ n, ∀ s ∉ (S (n + 1)).E, w n s = a s)
    (hwO : ∀ n, w n ∈ distCylinder (S n).E (S n).c (S n).ρ)
    (hwP : ∀ n, ∀ x ∈ distCylinder (S (n + 1)).E (S (n + 1)).c (S (n + 1)).ρ, w n ∉ P x) :
    False := by
  have hlim : ∀ s, ∃ y : M s, ((∃ m, s ∈ (S m).E) →
      Tendsto (fun n => (S n).c s) atTop (𝓝 y)) ∧ ((¬ ∃ m, s ∈ (S m).E) → y = a s) := by
    intro s
    by_cases hs : ∃ m, s ∈ (S m).E
    · obtain ⟨m, hm⟩ := hs
      obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete (cauchySeq_stage_c h0 hρ hE hc hm)
      exact ⟨y, fun _ => hy, fun h => (h ⟨m, hm⟩).elim⟩
    · exact ⟨a s, fun h => (hs h).elim, fun _ => rfl⟩
  choose x hxlim hxa using hlim
  -- `x` lies in every cylinder.
  have hxO : ∀ m, x ∈ distCylinder (S m).E (S m).c (S m).ρ := by
    intro m s hs
    have h1 := dist_limit_le hE hc (hxlim s ⟨m + 1, hE m hs⟩) (hE m hs)
    have h2 := hc m s hs
    have h3 := dist_triangle (x s) ((S (m + 1)).c s) ((S m).c s)
    linarith
  -- `w n → x` in the product topology.
  have hwx : Tendsto w atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun s => ?_
    by_cases hs : ∃ m, s ∈ (S m).E
    · obtain ⟨m, hm⟩ := hs
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg)
        (eventually_atTop.2 ⟨m, fun n hn => ?_⟩)
        (by simpa using (tendsto_stage_ρ h0 hρ).const_mul 2)
      have hsn : s ∈ (S n).E := monotone_nat_of_le_succ hE hn hm
      have h1 := hwO n s hsn
      have h2 := dist_limit_le hE hc (hxlim s ⟨m, hm⟩) hsn
      have h3 := dist_triangle_right (w n s) (x s) ((S n).c s)
      change dist (w n s) (x s) ≤ 2 * (S n).ρ
      linarith
    · rw [hxa s hs]
      exact tendsto_const_nhds.congr fun n => (hwa n s fun h => hs ⟨n + 1, h⟩).symm
  obtain ⟨n, hn⟩ := (hwx.eventually (hP x)).exists
  exact hwP n x (hxO (n + 1)) hn

end Stages

/-- An arbitrary product of nonempty complete pseudometric spaces is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi [∀ i, CompleteSpace (M i)] [∀ i, Nonempty (M i)] :
    DeltaNonmeager (∀ i, M i) := by
  intro P hP
  by_contra hcon
  have H : ∀ W : Set (∀ i, M i), IsOpen W → W.Nonempty → ∃ A B : Set (∀ i, M i),
      IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧ A ⊆ W ∧ B ⊆ W ∧
        ∀ x ∈ A, ∀ y ∈ B, y ∉ P x := by
    intro W hW hWne
    by_contra hAB
    refine hcon ⟨W, hW, hWne, fun A B hA hB hAne hBne hAW hBW => ?_⟩
    by_contra h
    push Not at h
    exact hAB ⟨A, B, hA, hB, hAne, hBne, hAW, hBW, h⟩
  let a : ∀ i, M i := Classical.arbitrary _
  choose next w hEsub hc hρ hwa hwO hwP using exists_next_stage a P H
  let S : ℕ → CylinderStage M := fun n =>
    Nat.rec ⟨∅, a, 1, one_pos⟩ (fun _ T => next T) n
  exact false_of_stages (S := S) a P hP (fun n => w (S n)) le_rfl (fun n => hEsub (S n))
    (fun n => hc (S n)) (fun n => hρ (S n)) (fun n => hwa (S n)) (fun n => hwO (S n))
    (fun n => hwP (S n))

/-- Every power `I → ℝ` of the real line is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi_real (I : Type*) : DeltaNonmeager (I → ℝ) :=
  deltaNonmeager_pi

/-- Every power `I → ℤ` of the discrete space of integers is `Δ`-nonmeager. -/
theorem deltaNonmeager_pi_int (I : Type*) : DeltaNonmeager (I → ℤ) :=
  deltaNonmeager_pi

end TopologyByExample.SeparateContinuity

end

end _Consolidated_002

-- Source: SeparateContinuity/StrongQuasicontinuity.lean
section _Consolidated_003

/-!
# Strong quasicontinuity of separately continuous maps

Let `f : X → Y → Z` be separately continuous. We say that `f` is *strongly quasicontinuous* (with
respect to the second variable) at `(x, y)` if for every neighbourhood `U` of `x` and every
neighbourhood `O` of `f x y` there are a nonempty open set `U' ⊆ U` and a neighbourhood `V'` of `y`
with `f a b ∈ O` for all `a ∈ U'` and `b ∈ V'`.

A point `y` is a *feebly q-point* if it has a sequence of neighbourhoods `Q n` such that every
sequence of nonempty open sets `S n ⊆ Q n` accumulates at some point. Every point of a space with
open accumulation (in particular of a feebly compact space) is a feebly q-point.

## Main results

* `stronglyQuasicontinuousAt_of_separable`: if `X` is a separable Baire space, `Z` is regular and
  `y` is a feebly q-point of `Y`, then every separately continuous `f : X → Y → Z` is strongly
  quasicontinuous at `(x, y)` for every `x`.
* `stronglyQuasicontinuousAt_of_hasOpenAccumulation`: the same at every point when `Y` has open
  accumulation.

## Implementation notes

We follow the proof of Theorem 3.1 of Reznichenko's paper, except for one step: where the paper
applies Oxtoby's theorem on the Banach–Mazur game, we use a direct Baire category argument. For
each `n` the set of `a ∈ U*` such that `f a b` lies in a fixed open set `B` for some `b` in the
`n`-th neighbourhood `W n` of `y` is open and meets every nonempty open subset of `U*`; the Baire
property then gives a single point `a` that works for every `n` simultaneously.

## References

* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint: Theorem 3.1 (read
  directly).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A map `f : X → Y → Z` is *strongly quasicontinuous* (with respect to the second variable) at
`(x, y)` if for every neighbourhood `U` of `x` and every neighbourhood `O` of `f x y` there are a
nonempty open set `U' ⊆ U` and a neighbourhood `V'` of `y` such that `f a b ∈ O` whenever `a ∈ U'`
and `b ∈ V'`. -/
def StronglyQuasicontinuousAt (f : X → Y → Z) (x : X) (y : Y) : Prop :=
  ∀ U ∈ 𝓝 x, ∀ O ∈ 𝓝 (f x y), ∃ U' : Set X, IsOpen U' ∧ U'.Nonempty ∧ U' ⊆ U ∧
    ∃ V' ∈ 𝓝 y, ∀ a ∈ U', ∀ b ∈ V', f a b ∈ O

/-- A point `y` is a *feebly q-point* if it has a sequence of neighbourhoods `Q n` such that every
sequence of nonempty open sets `S n ⊆ Q n` accumulates at some point. -/
def IsFeeblyQPoint (y : Y) : Prop :=
  ∃ Q : ℕ → Set Y, (∀ n, Q n ∈ 𝓝 y) ∧ ∀ S : ℕ → Set Y, (∀ n, IsOpen (S n)) →
    (∀ n, (S n).Nonempty) → (∀ n, S n ⊆ Q n) → ∃ p, AccumulatesAt S p

/-- In a space with open accumulation every point is a feebly q-point. -/
theorem HasOpenAccumulation.isFeeblyQPoint (h : HasOpenAccumulation Y) (y : Y) :
    IsFeeblyQPoint y :=
  ⟨fun _ => univ, fun _ => univ_mem, fun S hS hne _ => h S hS hne⟩

/-- **Reznichenko, Theorem 3.1.** Let `X` be a separable Baire space and `Z` a regular space. A
separately continuous map `f : X → Y → Z` is strongly quasicontinuous at `(x, y)` whenever `y` is a
feebly q-point of `Y`. -/
theorem stronglyQuasicontinuousAt_of_separable [TopologicalSpace.SeparableSpace X] [BaireSpace X]
    [RegularSpace Z] {f : X → Y → Z} (hfx : ∀ y, Continuous fun x => f x y)
    (hfy : ∀ x, Continuous (f x)) (x : X) {y : Y} (hy : IsFeeblyQPoint y) :
    StronglyQuasicontinuousAt f x y := by
  intro U hU O hO
  by_contra! H
  -- Step 1: open sets `A ∋ f x y` and `B ⊇ Oᶜ` with disjoint closures.
  obtain ⟨A₂, hA₂, hA₂c, hA₂O⟩ := exists_mem_nhds_isClosed_subset hO
  obtain ⟨A₁, hA₁, hA₁c, hA₁A₂⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.2 hA₂)
  set A := interior A₁ with hAdef
  set B := A₂ᶜ with hBdef
  have hAo : IsOpen A := isOpen_interior
  have hzA : f x y ∈ A := mem_interior_iff_mem_nhds.2 hA₁
  have hBo : IsOpen B := hA₂c.isOpen_compl
  have hOB : Oᶜ ⊆ B := compl_subset_compl.2 hA₂O
  have hAB : ∀ z, z ∈ closure A → z ∈ closure B → False := by
    intro z hzA hzB
    have h1 : z ∈ interior A₂ :=
      hA₁A₂ (closure_minimal interior_subset hA₁c hzA)
    rw [hBdef, closure_compl] at hzB
    exact hzB h1
  -- the open set `U*`
  set Us := interior U ∩ (fun u => f u y) ⁻¹' A with hUsdef
  have hUso : IsOpen Us := isOpen_interior.inter (hAo.preimage (hfx y))
  have hxUs : x ∈ Us := ⟨mem_interior_iff_mem_nhds.2 hU, hzA⟩
  have hUsU : Us ⊆ U := inter_subset_left.trans interior_subset
  -- a countable dense subset of `U*`, enumerated
  obtain ⟨s, hsc, hsd⟩ := TopologicalSpace.exists_countable_dense X
  have hUsD : Us ⊆ closure (Us ∩ s) := hsd.open_subset_closure_inter hUso
  have hDne : (Us ∩ s).Nonempty := hsd.inter_open_nonempty Us hUso ⟨x, hxUs⟩
  obtain ⟨d, hd⟩ := (hsc.mono inter_subset_right).exists_eq_range hDne
  have hdUs : ∀ n, d n ∈ Us := fun n => (hd ▸ mem_range_self n : d n ∈ Us ∩ s).1
  -- Step 2: the neighbourhoods `W n` of `y`
  obtain ⟨Q, hQ, hacc⟩ := hy
  set G : ℕ → Set Y := fun n => interior (Q n) ∩ f (d n) ⁻¹' A with hGdef
  have hGo : ∀ n, IsOpen (G n) := fun n => isOpen_interior.inter (hAo.preimage (hfy (d n)))
  have hyG : ∀ n, y ∈ G n := fun n => ⟨mem_interior_iff_mem_nhds.2 (hQ n), (hdUs n).2⟩
  set W : ℕ → Set Y := fun n => ⋂ k ∈ Iic n, G k with hWdef
  have hWo : ∀ n, IsOpen (W n) := fun n => (finite_Iic n).isOpen_biInter fun k _ => hGo k
  have hyW : ∀ n, y ∈ W n := fun n => mem_iInter₂.2 fun k _ => hyG k
  have hWG : ∀ n, W n ⊆ G n := fun n => biInter_subset_of_mem (mem_Iic.2 le_rfl)
  have hWanti : ∀ {n k : ℕ}, n ≤ k → W k ⊆ W n := fun hk =>
    biInter_subset_biInter_left (Iic_subset_Iic.2 hk)
  -- (a): on the "limit set" of the `W n`, every `f u` with `u ∈ U*` takes values in `closure A`
  have ha : ∀ c, (∀ n, c ∈ closure (W n)) → ∀ u ∈ Us, f u c ∈ closure A := by
    intro c hc u hu
    have hdn : ∀ n, f (d n) c ∈ closure A := fun n =>
      map_mem_closure (hfy (d n)) (hc n) fun b hb => (hWG n hb).2
    have hu' : u ∈ closure (range d) := hd ▸ hUsD hu
    have := map_mem_closure (hfx c) hu' (t := closure A) (by
      rintro _ ⟨n, rfl⟩
      exact hdn n)
    rwa [closure_closure] at this
  -- (d): from the failure of strong quasicontinuity
  have hdd : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ Us → ∀ n,
      ∃ a ∈ V, ∃ b ∈ W n, f a b ∈ B := by
    intro V hV hVne hVUs n
    obtain ⟨a, ha, b, hb, hab⟩ :=
      H V hV hVne (hVUs.trans hUsU) (W n) ((hWo n).mem_nhds (hyW n))
    exact ⟨a, ha, b, hb, hOB hab⟩
  -- Step 3: a Baire category argument
  set E : ℕ → Set X := fun n => Us ∩ ⋃ b ∈ W n, (fun a => f a b) ⁻¹' B with hEdef
  have hEo : ∀ n, IsOpen (E n ∪ (closure Us)ᶜ) := fun n =>
    (hUso.inter (isOpen_biUnion fun b _ => hBo.preimage (hfx b))).union
      isClosed_closure.isOpen_compl
  have hEd : ∀ n, Dense (E n ∪ (closure Us)ᶜ) := by
    intro n
    rw [dense_iff_inter_open]
    rintro V hV ⟨v, hv⟩
    by_cases hvc : v ∈ closure Us
    · obtain ⟨a, ⟨haV, haUs⟩, b, hb, hab⟩ :=
        hdd (V ∩ Us) (hV.inter hUso) (mem_closure_iff.1 hvc V hV hv) inter_subset_right n
      exact ⟨a, haV, Or.inl ⟨haUs, mem_biUnion hb hab⟩⟩
    · exact ⟨v, hv, Or.inr hvc⟩
  obtain ⟨xh, hxhUs, hxhE⟩ :=
    (dense_iInter_of_isOpen_nat hEo hEd).inter_open_nonempty Us hUso ⟨x, hxUs⟩
  have hseq : ∀ n, ∃ b ∈ W n, f xh b ∈ B := by
    intro n
    rcases mem_iInter.1 hxhE n with h | h
    · obtain ⟨b, hb, hfb⟩ := mem_iUnion₂.1 h.2
      exact ⟨b, hb, hfb⟩
    · exact absurd (subset_closure hxhUs) h
  choose yn hynW hynB using hseq
  -- Step 4: accumulation gives a point where `f xh` lies in both closures
  set S : ℕ → Set Y := fun n => W n ∩ f xh ⁻¹' B with hSdef
  obtain ⟨p, hp⟩ := hacc S (fun n => (hWo n).inter (hBo.preimage (hfy xh)))
    (fun n => ⟨yn n, hynW n, hynB n⟩)
    (fun n => inter_subset_left.trans ((hWG n).trans (inter_subset_left.trans interior_subset)))
  have hpW : ∀ n, p ∈ closure (W n) := fun n =>
    hp.mem_closure (m := n) fun _ hk => inter_subset_left.trans (hWanti hk)
  have hpB : f xh p ∈ closure B :=
    map_mem_closure (hfy xh) (hp.mem_closure (B := S 0) (m := 0) fun k _ b hb =>
      ⟨hWanti (Nat.zero_le k) hb.1, hb.2⟩) fun _ hb => hb.2
  exact hAB _ (ha p hpW xh hxhUs) hpB

/-- If `X` is a separable Baire space, `Y` has open accumulation and `Z` is regular, then every
separately continuous map `f : X → Y → Z` is strongly quasicontinuous at every point. -/
theorem stronglyQuasicontinuousAt_of_hasOpenAccumulation [TopologicalSpace.SeparableSpace X]
    [BaireSpace X] [RegularSpace Z] (hY : HasOpenAccumulation Y) {f : X → Y → Z}
    (hfx : ∀ y, Continuous fun x => f x y) (hfy : ∀ x, Continuous (f x)) (x : X) (y : Y) :
    StronglyQuasicontinuousAt f x y :=
  stronglyQuasicontinuousAt_of_separable hfx hfy x (hY.isFeeblyQPoint y)

end TopologyByExample.SeparateContinuity

end

end _Consolidated_003

-- Source: TbeOp0328/Boundary.lean
section _Consolidated_004

/-!
# Generic boundary points of open subsets of `ℝ × ℂ`

* `exists_frontier_transcendental`: every open set `V ∋ 0` inside the unit ball of `ℝ × ℂ` has a
  boundary point whose real coordinate is transcendental over a given small set of reals and whose
  complex coordinate is transcendental over a given small set of complex numbers. The boundary point
  is found on a segment `t ↦ (a, a + t i)`; the real part of its complex coordinate is `a`, which is
  chosen outside the (small) set of real parts of the excluded complex numbers.
* `GoodOpen`: the open sets of `ℝ × ℂ` containing `0` and contained in the unit ball; there are at
  most `𝔠` of them, so they are enumerated by the well-ordered type `𝔠.ord.ToType`.

These are steps of the transfinite construction of a totally disconnected topological field that
is not zero-dimensional (TBE-OP-0328).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

/-- A preconnected set meeting an open set `V` and its complement meets the frontier of `V`. -/
theorem exists_mem_frontier_of_isPreconnected {X : Type*} [TopologicalSpace X] {s V : Set X}
    (hs : IsPreconnected s) (hV : IsOpen V) {x y : X} (hx : x ∈ s) (hxV : x ∈ V) (hy : y ∈ s)
    (hyV : y ∉ V) : ∃ p ∈ s, p ∈ frontier V := by
  by_contra! h
  have hsub : s ⊆ V ∪ (closure V)ᶜ := by
    intro p hp
    by_cases hpV : p ∈ V
    · exact Or.inl hpV
    · refine Or.inr fun hc => h p hp ?_
      rw [hV.frontier_eq]
      exact ⟨hc, hpV⟩
  have hdisj : s ∩ (V ∩ (closure V)ᶜ) = ∅ := by
    ext p
    simp only [mem_inter_iff, mem_compl_iff, mem_empty_iff_false, iff_false, not_and, not_not]
    exact fun _ hp => subset_closure hp
  rcases isPreconnected_iff_subset_of_disjoint.mp hs _ _ hV isClosed_closure.isOpen_compl hsub
    hdisj with hsV | hsV
  · exact hyV (hsV hy)
  · exact hsV hx (subset_closure hxV)

/-- Every open set `V ∋ 0` inside the unit ball of `ℝ × ℂ` has a boundary point `p` with `p.1`
transcendental over the subalgebra generated by a set `S` of fewer than `𝔠` reals and `p.2`
transcendental over the subalgebra generated by a set `T` of fewer than `𝔠` complex numbers. -/
theorem exists_frontier_transcendental {V : Set (ℝ × ℂ)} (hV : IsOpen V) (h0 : (0 : ℝ × ℂ) ∈ V)
    (hB : V ⊆ Metric.ball 0 1) {S : Set ℝ} {T : Set ℂ} (hS : #S < 𝔠) (hT : #T < 𝔠) :
    ∃ p ∈ frontier V, Transcendental (Algebra.adjoin ℚ S) p.1 ∧
      Transcendental (Algebra.adjoin ℚ T) p.2 := by
  set g : ℝ → ℝ × ℂ := fun a => (a, (a : ℂ)) with hg
  have hgc : Continuous g := continuous_id.prodMk Complex.continuous_ofReal
  have hg0 : g 0 = 0 := by simp [g]
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV.preimage hgc) 0
    (by rw [mem_preimage, hg0]; exact h0)
  have hI : #(Metric.ball (0 : ℝ) ε) = 𝔠 := by
    rw [Real.ball_eq_Ioo, mk_Ioo_real (by linarith)]
  set Z : Set ℝ := Complex.re '' {z : ℂ | ¬ Transcendental (Algebra.adjoin ℚ T) z}
  have hZ : #Z < 𝔠 := mk_image_le.trans_lt (mk_setOf_not_transcendental_lt hT)
  obtain ⟨a, haI, haZ, haS⟩ := exists_transcendental_real_notMem hS hZ hI
  set h : ℝ → ℝ × ℂ := fun t => (a, (a : ℂ) + (t : ℂ) * Complex.I) with hh
  have hhc : Continuous h := continuous_const.prodMk
    (continuous_const.add (Complex.continuous_ofReal.mul continuous_const))
  have hs : IsPreconnected (h '' Icc 0 2) := isPreconnected_Icc.image h hhc.continuousOn
  have h0V : h 0 ∈ V := by
    have := hball haI
    simpa [h, g] using this
  have h2V : h 2 ∉ V := by
    intro h2
    have hd := hB h2
    rw [Metric.mem_ball, dist_zero_right] at hd
    have h1 : ‖(h 2).2‖ ≤ ‖h 2‖ := norm_snd_le _
    have h3 : |((h 2).2).im| ≤ ‖(h 2).2‖ := Complex.abs_im_le_norm _
    have h4 : ((h 2).2).im = 2 := by simp [h]
    rw [h4] at h3
    norm_num at h3
    linarith
  obtain ⟨p, ⟨t, -, rfl⟩, hp⟩ := exists_mem_frontier_of_isPreconnected hs hV ⟨0, by simp, rfl⟩ h0V
    ⟨2, by simp, rfl⟩ h2V
  refine ⟨h t, hp, haS, fun hT' => haZ ⟨(h t).2, not_not.mpr hT', by simp [h]⟩⟩

/-- The open sets of `ℝ × ℂ` that contain `0` and are contained in the unit ball. -/
abbrev GoodOpen : Type := {V : Set (ℝ × ℂ) // IsOpen V ∧ (0 : ℝ × ℂ) ∈ V ∧ V ⊆ Metric.ball 0 1}

/-- There are at most `𝔠` open sets of `ℝ × ℂ` containing `0` inside the unit ball. -/
theorem mk_goodOpen_le : #GoodOpen ≤ 𝔠 := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis (ℝ × ℂ)
  have hinj : Function.Injective fun V : GoodOpen => {β : b | (β : Set (ℝ × ℂ)) ⊆ V.val} := by
    intro V W hVW
    apply Subtype.ext
    have key : ∀ β (hβ : β ∈ b), β ⊆ V.val ↔ β ⊆ W.val := fun β hβ => by
      have := congrArg (fun s : Set b => (⟨β, hβ⟩ : b) ∈ s) hVW
      simpa using this
    rw [hb.open_eq_sUnion' V.property.1, hb.open_eq_sUnion' W.property.1]
    congr 1
    ext β
    exact and_congr_right fun hβ => key β hβ
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set]
  exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr hbc.to_subtype)

/-- The index type of the construction: the initial well-order of cardinality `𝔠`. -/
abbrev Idx : Type := (Cardinal.ord 𝔠).ToType

/-- The good open sets are enumerated (with repetitions) by the well-ordered type
`Idx`. -/
theorem exists_surjective_goodOpen : ∃ U : Idx → GoodOpen, Function.Surjective U := by
  have hne : Nonempty GoodOpen :=
    ⟨⟨Metric.ball 0 1, Metric.isOpen_ball, Metric.mem_ball_self one_pos, subset_rfl⟩⟩
  have hle : #GoodOpen ≤ #Idx := by rw [mk_ord_toType]; exact mk_goodOpen_le
  obtain ⟨f⟩ := hle
  exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end

end _Consolidated_004

-- Source: TbeOp2241/Space.lean
section _Consolidated_005

/-!
# The space of Nikiel, Purisch and Treybig

We build the compact separable zero-dimensional space of J. Nikiel, S. Purisch and
L. B. Treybig, *Separable zero-dimensional spaces which are continuous images of ordered
compacta*, Houston J. Math. 24 (1998), no. 1, 45–56, Section 4, as a quotient of the compact
linearly ordered space `Base = [0, 1] ×ₗ {0, 1, 2}` (lexicographic order, order topology).

The quotient identifies points with the same normal form `code`:

* over an irrational `t`, the points `(t, 1)` and `(t, 2)` are identified, and `(t, 0)` stays
  alone;
* over a rational `t ∈ (0, 1)`, the points `(t, 0)` and `(t, 2)` are identified, and the isolated
  point `(t, 1)` stays alone;
* over `t = 0` and `t = 1`, all three points are identified.

The isolated points of the quotient are the classes of `(q, 1)`, `q ∈ ℚ ∩ (0, 1)`; the remaining
points form a closed set `Y`, a copy of `[0, 1] × {0} ∪ P × {1}` (`P` the irrationals). For each
irrational `p ∈ (0, 1)` the image of the clopen ray `(-∞, (p, 0)]` is clopen. This is the
presentation of the paper's Construction 5 used here; the paper defines the space directly.

## Main definitions

* `TopologyByExample.NikielPurischTreybig.Base`: `[0, 1] ×ₗ {0, 1, 2}` with its order topology.
* `TopologyByExample.NikielPurischTreybig.code`: the normal form.
* `TopologyByExample.NikielPurischTreybig.Space`: the quotient of `Base` by the kernel of `code`.
* `TopologyByExample.NikielPurischTreybig.nptData`: the data used by the non-orderability argument.

## Main statements

* `TopologyByExample.NikielPurischTreybig.Space.instCompactSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instT2Space`,
  `TopologyByExample.NikielPurischTreybig.Space.instSeparableSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instTotallySeparatedSpace`,
  `TopologyByExample.NikielPurischTreybig.Space.instTotallyDisconnectedSpace`.
* `TopologyByExample.NikielPurischTreybig.continuous_mk`,
  `TopologyByExample.NikielPurischTreybig.surjective_mk`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NikielPurischTreybig

/-! ### The base space -/

/-- The compact linearly ordered space `[0, 1] ×ₗ {0, 1, 2}`, with its order topology (via
`TopologyByExample.NikielPurischTreybig.instBaseTopologicalSpace`). -/
abbrev Base : Type := unitInterval ×ₗ Fin 3

/-- `Base` carries the order topology. The instance is scoped to the namespace
`TopologyByExample.NikielPurischTreybig`, since `Base` unfolds to `unitInterval ×ₗ Fin 3`. -/
scoped instance instBaseTopologicalSpace : TopologicalSpace Base := Preorder.topology _

/-- The topology of `Base` is its order topology. -/
scoped instance instBaseOrderTopology : OrderTopology Base := ⟨rfl⟩

/-- `Base` is compact, being a complete linear order with its order topology. -/
scoped instance instBaseCompactSpace : CompactSpace Base := inferInstance

/-- The point `(t, i)` of `Base`. -/
abbrev pt (t : unitInterval) (i : Fin 3) : Base := toLex (t, i)

/-- Every point of `Base` is `pt` of its coordinates. -/
theorem pt_ofLex (z : Base) : pt (ofLex z).1 (ofLex z).2 = z := rfl

/-- `(t, 0) ⋖ (t, 1)` in `Base`. -/
theorem pt_zero_covBy_pt_one (t : unitInterval) : pt t 0 ⋖ pt t 1 :=
  Prod.Lex.toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by decide⟩)

/-- `(t, 1) ⋖ (t, 2)` in `Base`. -/
theorem pt_one_covBy_pt_two (t : unitInterval) : pt t 1 ⋖ pt t 2 :=
  Prod.Lex.toLex_covBy_toLex_iff.2 (Or.inl ⟨rfl, by decide⟩)

/-- The middle points `(t, 1)` are isolated in `Base`. -/
theorem isOpen_singleton_pt_one (t : unitInterval) : IsOpen ({pt t 1} : Set Base) := by
  rw [← Icc_self, ← Ici_inter_Iic, ← (pt_zero_covBy_pt_one t).Ioi_eq,
    ← (pt_one_covBy_pt_two t).Iio_eq]
  exact isOpen_Ioi.inter isOpen_Iio

/-! ### The normal form -/

open scoped Classical in
/-- The normal form of a point of `Base`: over an irrational `t`, `(t, 1)` and `(t, 2)` go to
`(t, 1)`; over a rational `t ∈ (0, 1)`, `(t, 0)` and `(t, 2)` go to `(t, 0)`; over `0` and `1`
everything goes to `(t, 0)`; all other points are fixed. -/
noncomputable def code (z : Base) : unitInterval × Fin 3 :=
  if (ofLex z).1 = 0 ∨ (ofLex z).1 = 1 then ((ofLex z).1, 0)
  else if Irrational ((ofLex z).1 : ℝ) then ((ofLex z).1, if (ofLex z).2 = 0 then 0 else 1)
  else ((ofLex z).1, if (ofLex z).2 = 1 then 1 else 0)

/-- The normal form keeps the first coordinate. -/
theorem code_fst (z : Base) : (code z).1 = (ofLex z).1 := by
  unfold code; split_ifs <;> rfl

/-- The normal form over the endpoints `0` and `1`. -/
theorem code_of_end {z : Base} (h : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1) :
    code z = ((ofLex z).1, 0) := by
  unfold code; rw [ite_eq_left h]

/-- An irrational point of `[0, 1]` is not `0`. -/
theorem ne_zero_of_irrational {t : unitInterval} (h : Irrational (t : ℝ)) : t ≠ 0 := by
  rintro rfl; exact h.ne_zero rfl

/-- An irrational point of `[0, 1]` is not `1`. -/
theorem ne_one_of_irrational {t : unitInterval} (h : Irrational (t : ℝ)) : t ≠ 1 := by
  rintro rfl; exact h.ne_one rfl

/-- The normal form over an irrational first coordinate. -/
theorem code_of_irrational {z : Base} (h : Irrational ((ofLex z).1 : ℝ)) :
    code z = ((ofLex z).1, if (ofLex z).2 = 0 then 0 else 1) := by
  unfold code
  rw [ite_eq_right (not_or.2 ⟨ne_zero_of_irrational h, ne_one_of_irrational h⟩), ite_eq_left h]

/-- The normal form over a rational first coordinate in `(0, 1)`. -/
theorem code_of_rat {z : Base} (h0 : (ofLex z).1 ≠ 0) (h1 : (ofLex z).1 ≠ 1)
    (h : ¬Irrational ((ofLex z).1 : ℝ)) :
    code z = ((ofLex z).1, if (ofLex z).2 = 1 then 1 else 0) := by
  unfold code
  rw [ite_eq_right (not_or.2 ⟨h0, h1⟩), ite_eq_right h]

/-! ### The quotient -/

/-- The Nikiel–Purisch–Treybig space: `Base` modulo "same normal form", with the quotient
topology. -/
def Space : Type := Quotient (Setoid.ker code)

namespace Space

/-- The quotient topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (Quotient _))

/-- `Space` is compact, being a quotient of a compact space. -/
instance instCompactSpace : CompactSpace Space :=
  inferInstanceAs (CompactSpace (Quotient _))

end Space

/-- The quotient map `Base → Space`. -/
noncomputable def mk : Base → Space := Quotient.mk _

/-- `mk` is the quotient map `Quotient.mk`. -/
theorem mk_eq_quotientMk : mk = Quotient.mk (Setoid.ker code) := rfl

/-- Two points have the same class iff they have the same normal form. -/
theorem mk_eq_mk {z w : Base} : mk z = mk w ↔ code z = code w := Quotient.eq

/-- `mk` is a quotient map. -/
theorem isQuotientMap_mk : IsQuotientMap mk := isQuotientMap_quotient_mk'

/-- The quotient map `Base → Space` is continuous. -/
theorem continuous_mk : Continuous mk := isQuotientMap_mk.continuous

/-- The quotient map `Base → Space` is surjective. -/
theorem surjective_mk : Function.Surjective mk := isQuotientMap_mk.surjective

/-- For a set `S` saturated with respect to `code`, `mk z ∈ mk '' S ↔ z ∈ S`. -/
theorem mk_mem_image_mk {S : Set Base} (hS : ∀ z w, code z = code w → z ∈ S → w ∈ S)
    {z : Base} : mk z ∈ mk '' S ↔ z ∈ S :=
  ⟨fun ⟨w, hw, h⟩ ↦ hS w z (mk_eq_mk.1 h) hw, fun h ↦ mem_image_of_mem _ h⟩

/-- A saturated set is the preimage of its image under `mk`. -/
theorem preimage_image_mk {S : Set Base} (hS : ∀ z w, code z = code w → z ∈ S → w ∈ S) :
    mk ⁻¹' (mk '' S) = S :=
  ext fun _ ↦ mk_mem_image_mk hS

/-- Points with the same normal form have the same first coordinate. -/
theorem fst_eq_of_code_eq {z w : Base} (h : code z = code w) : (ofLex z).1 = (ofLex w).1 := by
  rw [← code_fst, ← code_fst w, h]

/-- The points over the endpoints are all identified. -/
theorem mk_pt_of_end {t : unitInterval} (ht : t = 0 ∨ t = 1) (i j : Fin 3) :
    mk (pt t i) = mk (pt t j) :=
  mk_eq_mk.2 (by rw [code_of_end (z := pt t i) ht, code_of_end (z := pt t j) ht]; rfl)

/-- Over an irrational `t`, `(t, 1)` and `(t, 2)` are identified. -/
theorem mk_pt_one_eq_mk_pt_two {t : unitInterval} (ht : Irrational (t : ℝ)) :
    mk (pt t 1) = mk (pt t 2) :=
  mk_eq_mk.2 (by rw [code_of_irrational (z := pt t 1) ht, code_of_irrational (z := pt t 2) ht]; rfl)

/-- Over a rational `t ∈ (0, 1)`, `(t, 0)` and `(t, 2)` are identified. -/
theorem mk_pt_zero_eq_mk_pt_two {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1)
    (ht : ¬Irrational (t : ℝ)) : mk (pt t 0) = mk (pt t 2) :=
  mk_eq_mk.2 (by rw [code_of_rat (z := pt t 0) h0 h1 ht, code_of_rat (z := pt t 2) h0 h1 ht]; rfl)

/-- Over `t ∈ (0, 1)`, the classes of `(t, 0)` and `(t, 1)` differ. -/
theorem mk_pt_zero_ne_mk_pt_one {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    mk (pt t 0) ≠ mk (pt t 1) := by
  rw [Ne, mk_eq_mk]
  by_cases ht : Irrational (t : ℝ)
  · rw [code_of_irrational (z := pt t 0) ht, code_of_irrational (z := pt t 1) ht]; simp
  · rw [code_of_rat (z := pt t 0) h0 h1 ht, code_of_rat (z := pt t 1) h0 h1 ht]; simp

/-- Every point of `Space` is the class of `(t, 0)` or of `(t, 1)` for some `t`. -/
theorem mk_eq_or (z : Base) :
    mk z = mk (pt (ofLex z).1 0) ∨ mk z = mk (pt (ofLex z).1 1) := by
  obtain ⟨⟨t, i⟩, rfl⟩ := toLex.surjective z
  change mk (pt t i) = mk (pt t 0) ∨ mk (pt t i) = mk (pt t 1)
  by_cases he : t = 0 ∨ t = 1
  · exact Or.inl (mk_pt_of_end he _ _)
  obtain ⟨h0, h1⟩ := not_or.1 he
  by_cases ht : Irrational (t : ℝ)
  · fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inr (mk_pt_one_eq_mk_pt_two ht).symm
  · fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inl (mk_pt_zero_eq_mk_pt_two h0 h1 ht).symm

/-! ### The first coordinate -/

/-- The first coordinate of a point of `Space`, as a real number. -/
noncomputable def proj : Space → ℝ :=
  Quotient.lift (fun z : Base ↦ ((ofLex z).1 : ℝ)) fun _ _ h ↦ by
    simp only [fst_eq_of_code_eq h]

/-- The first coordinate of the class of `z`. -/
@[simp] theorem proj_mk (z : Base) : proj (mk z) = (ofLex z).1 := rfl

/-! ### The isolated points -/

/-- The points `(q, 1)` of `Base` with `q ∈ (0, 1)` rational. -/
def IsoSet : Set Base :=
  {z | (ofLex z).2 = 1 ∧ ¬Irrational ((ofLex z).1 : ℝ) ∧ (ofLex z).1 ≠ 0 ∧ (ofLex z).1 ≠ 1}

/-- The class of a point of `IsoSet` is a singleton. -/
theorem eq_of_mem_isoSet {z w : Base} (hz : z ∈ IsoSet) (h : code w = code z) : w = z := by
  obtain ⟨hz1, hzq, hz0, hz1'⟩ := hz
  have hf := fst_eq_of_code_eq h
  rw [code_of_rat hz0 hz1' hzq, code_of_rat (hf ▸ hz0) (hf ▸ hz1') (hf ▸ hzq), hz1] at h
  have h2 : (ofLex w).2 = 1 := by
    by_contra hw; rw [ite_eq_right hw] at h; exact absurd (congrArg Prod.snd h) (by simp)
  exact ofLex.injective (Prod.ext hf (h2.trans hz1.symm))

/-- `IsoSet` is saturated. -/
theorem isoSet_saturated : ∀ z w, code z = code w → z ∈ IsoSet → w ∈ IsoSet :=
  fun _ _ h hz ↦ (eq_of_mem_isoSet hz h.symm) ▸ hz

/-- `(t, 1)` lies in `IsoSet` for rational `t ∈ (0, 1)`. -/
theorem pt_mem_isoSet {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) (ht : ¬Irrational (t : ℝ)) :
    pt t 1 ∈ IsoSet :=
  ⟨rfl, ht, h0, h1⟩

/-- No point `(t, 0)` lies in `IsoSet`. -/
theorem pt_zero_not_mem_isoSet (t : unitInterval) : pt t 0 ∉ IsoSet :=
  fun h ↦ absurd h.1 (by simp)

/-- The class of a point of `IsoSet` is an isolated point. -/
theorem isOpen_singleton_mk_of_mem {z : Base} (hz : z ∈ IsoSet) : IsOpen ({mk z} : Set Space) := by
  rw [← isQuotientMap_mk.isOpen_preimage]
  have : mk ⁻¹' {mk z} = {pt (ofLex z).1 1} := by
    ext w
    simp only [mem_preimage, mem_singleton_iff, mk_eq_mk]
    have hz' : z = pt (ofLex z).1 1 := by rw [← hz.1]; exact (pt_ofLex z).symm
    rw [← hz']
    exact ⟨eq_of_mem_isoSet hz, fun h ↦ h ▸ rfl⟩
  rw [this]
  exact isOpen_singleton_pt_one _

/-- The non-isolated part of `Space`. -/
noncomputable def Y : Set Space := (mk '' IsoSet)ᶜ

/-- The complement of `Y` is the image of `IsoSet`. -/
theorem compl_Y : Yᶜ = mk '' IsoSet := compl_compl _

/-- The class of `z` lies in `Y` iff `z ∉ IsoSet`. -/
theorem mk_mem_Y {z : Base} : mk z ∈ Y ↔ z ∉ IsoSet :=
  not_congr (mk_mem_image_mk isoSet_saturated)

/-- The class of `(t, 0)` lies in `Y`. -/
theorem mk_pt_zero_mem_Y (t : unitInterval) : mk (pt t 0) ∈ Y :=
  mk_mem_Y.2 (pt_zero_not_mem_isoSet t)

/-- The points outside `Y` are isolated. -/
theorem isOpen_singleton_of_not_mem_Y {x : Space} (hx : x ∉ Y) : IsOpen ({x} : Set Space) := by
  obtain ⟨z, hz, rfl⟩ := (not_not.1 hx : x ∈ mk '' IsoSet)
  exact isOpen_singleton_mk_of_mem hz

/-- `Y` is closed. -/
theorem isClosed_Y : IsClosed Y :=
  isOpen_compl_iff.1 <| isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨{x}, singleton_subset_iff.2 hx, isOpen_singleton_of_not_mem_Y hx, rfl⟩

/-- `IsoSet` is countable. -/
theorem countable_isoSet : IsoSet.Countable := by
  refine (countable_range fun q : ℚ ↦ pt (projIcc 0 1 zero_le_one (q : ℝ)) 1).mono ?_
  rintro z ⟨hz1, hzq, -, -⟩
  obtain ⟨q, hq⟩ := not_not.1 hzq
  refine ⟨q, ?_⟩
  rw [← pt_ofLex z, hz1]
  change pt (projIcc 0 1 zero_le_one (q : ℝ)) 1 = _
  rw [hq, projIcc_val]

/-- There are countably many points outside `Y`. -/
theorem countable_compl_Y : Yᶜ.Countable := by
  rw [compl_Y]; exact countable_isoSet.image _

/-! ### Separation -/

/-- The classes are finite, so `Space` is T1. -/
instance Space.instT1Space : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨z, rfl⟩ := surjective_mk x
  rw [← isQuotientMap_mk.isClosed_preimage]
  refine ((finite_range fun i : Fin 3 ↦ pt (ofLex z).1 i).subset ?_).isClosed
  intro w hw
  refine ⟨(ofLex w).2, ?_⟩
  rw [← fst_eq_of_code_eq (mk_eq_mk.1 hw)]
  exact pt_ofLex w

/-- The points of `Base` below the cut at `p`: first coordinate `< p`, or `(p, 0)`. -/
def S (p : ℝ) : Set Base := {z | ((ofLex z).1 : ℝ) < p ∨ ((ofLex z).1 : ℝ) = p ∧ (ofLex z).2 = 0}

/-- The cut of `Space` at `p`: the image of `S p`. For irrational
`p ∈ (0, 1)` it is the image of the clopen ray `(-∞, (p, 0)]`. -/
noncomputable def K (p : ℝ) : Set Space := mk '' S p

/-- Points of the cut `K p` lie over `(-∞, p]`. -/
theorem proj_le_of_mem_K {p : ℝ} {x : Space} (hx : x ∈ K p) : proj x ≤ p := by
  obtain ⟨z, hz, rfl⟩ := hx
  rcases hz with h | ⟨h, -⟩
  exacts [h.le, h.le]

/-- For irrational `p`, the set `S p` is saturated. -/
theorem S_saturated {p : ℝ} (hp : Irrational p) :
    ∀ z w, code z = code w → z ∈ S p → w ∈ S p := by
  intro z w h hz
  have hf := fst_eq_of_code_eq h
  rcases hz with hz | ⟨hz, hz0⟩
  · exact Or.inl (hf ▸ hz)
  · have hi : Irrational ((ofLex z).1 : ℝ) := hz ▸ hp
    refine Or.inr ⟨hf ▸ hz, ?_⟩
    rw [code_of_irrational hi, code_of_irrational (hf ▸ hi), hz0] at h
    by_contra hw; rw [ite_eq_right hw] at h; exact absurd (congrArg Prod.snd h) (by simp)

/-- For `p ∈ [0, 1]`, `S p` is the ray `(-∞, (p, 0)]`. -/
theorem S_eq_Iic {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : S p = Iic (pt ⟨p, hp0, hp1⟩ 0) := by
  ext z
  simp only [S, mem_ofPred_eq, mem_Iic, Prod.Lex.le_iff, ofLex_toLex, nonpos_iff_eq_zero,
    Subtype.ext_iff]
  rfl

/-- For irrational `p ∈ (0, 1)`, the cut `K p` is clopen. -/
theorem isClopen_K {p : ℝ} (hp : Irrational p) (hp0 : 0 < p) (hp1 : p < 1) : IsClopen (K p) := by
  rw [← isQuotientMap_mk.isClopen_preimage, K, preimage_image_mk (S_saturated hp),
    S_eq_Iic hp0.le hp1.le]
  exact isClopen_Iic_of_covBy (pt_zero_covBy_pt_one _)

/-- A nonzero point of `[0, 1]` is positive. -/
theorem coe_pos_of_ne {t : unitInterval} (h0 : t ≠ 0) : 0 < (t : ℝ) :=
  lt_of_le_of_ne t.property.1 fun h ↦ h0 (Subtype.ext h.symm)

/-- A point of `[0, 1]` other than `1` is less than `1`. -/
theorem coe_lt_one_of_ne {t : unitInterval} (h1 : t ≠ 1) : (t : ℝ) < 1 :=
  lt_of_le_of_ne t.property.2 fun h ↦ h1 (Subtype.ext h)

/-- Over an interior point `t`, the classes of `(t, 0)` and `(t, 1)` are split by a clopen set. -/
theorem exists_isClopen_pt {t : unitInterval} (h0 : t ≠ 0) (h1 : t ≠ 1) :
    ∃ U : Set Space, IsClopen U ∧ mk (pt t 0) ∈ U ∧ mk (pt t 1) ∉ U := by
  by_cases ht : Irrational (t : ℝ)
  · refine ⟨K t, isClopen_K ht (coe_pos_of_ne h0) (coe_lt_one_of_ne h1),
      mem_image_of_mem _ (Or.inr ⟨rfl, rfl⟩), ?_⟩
    rw [K, mk_mem_image_mk (S_saturated ht)]
    rintro (h | ⟨-, h⟩)
    · exact lt_irrefl _ h
    · exact absurd h (by simp)
  · refine ⟨{mk (pt t 1)}ᶜ, ⟨?_, ?_⟩, (mk_pt_zero_ne_mk_pt_one h0 h1), fun h ↦ h rfl⟩
    · exact (isOpen_singleton_mk_of_mem (pt_mem_isoSet h0 h1 ht)).isClosed_compl
    · exact isClosed_singleton.isOpen_compl

/-- `Space` is totally separated: distinct points are split by a cut `K p` or an isolated
point. -/
instance Space.instTotallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨z, rfl⟩ := surjective_mk x
  obtain ⟨w, rfl⟩ := surjective_mk y
  have cut : ∀ z w : Base, proj (mk z) < proj (mk w) →
      ∃ U : Set Space, IsClopen U ∧ mk z ∈ U ∧ mk w ∉ U := by
    intro z w h
    obtain ⟨p, hp, hzp, hpw⟩ := exists_irrational_btwn h
    refine ⟨K p, isClopen_K hp ((ofLex z).1.property.1.trans_lt hzp)
      (hpw.trans_le (ofLex w).1.property.2),
      mem_image_of_mem _ (Or.inl hzp), fun hw ↦ (proj_le_of_mem_K hw).not_gt hpw⟩
  rcases lt_trichotomy (proj (mk z)) (proj (mk w)) with h | h | h
  · exact cut z w h
  · have hf : (ofLex w).1 = (ofLex z).1 := Subtype.ext h.symm
    by_cases he : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1
    · refine absurd ?_ hxy
      rcases mk_eq_or z with hz | hz <;> rcases mk_eq_or w with hw | hw <;>
        rw [hz, hw, hf] <;> exact mk_pt_of_end he _ _
    obtain ⟨h0, h1⟩ := not_or.1 he
    obtain ⟨U, hU, h0U, h1U⟩ := exists_isClopen_pt h0 h1
    rcases mk_eq_or z with hz | hz <;> rcases mk_eq_or w with hw | hw <;> rw [hz, hw, hf] <;>
      rw [hz, hw, hf] at hxy
    · exact absurd rfl hxy
    · exact ⟨U, hU, h0U, h1U⟩
    · exact ⟨Uᶜ, hU.compl, h1U, fun h ↦ h h0U⟩
    · exact absurd rfl hxy
  · obtain ⟨U, hU, hwU, hzU⟩ := cut w z h
    exact ⟨Uᶜ, hU.compl, hzU, fun h ↦ h hwU⟩

/-- `Space` is Hausdorff. -/
instance Space.instT2Space : T2Space Space := inferInstance

/-- `Space` is totally disconnected. -/
instance Space.instTotallyDisconnectedSpace : TotallyDisconnectedSpace Space := inferInstance

/-! ### Separability -/

/-- `(q, 1)` lies in `IsoSet` for rational `q ∈ (0, 1)`. -/
theorem pt_rat_mem_isoSet {q : ℚ} (h0 : 0 < (q : ℝ)) (h1 : (q : ℝ) < 1) :
    pt ⟨q, h0.le, h1.le⟩ 1 ∈ IsoSet :=
  pt_mem_isoSet (fun h ↦ h0.ne' (congrArg Subtype.val h)) (fun h ↦ h1.ne (congrArg Subtype.val h))
    (Rat.not_irrational q)

/-- For `t > 0`, the class of `(t, 0)` is a limit of isolated points. -/
theorem mk_pt_zero_mem_closure {t : unitInterval} (ht : 0 < (t : ℝ)) :
    mk (pt t 0) ∈ closure Yᶜ := by
  rw [mem_closure_iff]
  intro o ho hx
  have hV : IsOpen (mk ⁻¹' o) := ho.preimage continuous_mk
  obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds (hV.mem_nhds hx)
    ⟨pt 0 0, Prod.Lex.toLex_lt_toLex.2 (Or.inl (show (0 : ℝ) < t from ht))⟩
  have hs : ((ofLex l).1 : ℝ) < t := by
    rcases Prod.Lex.lt_iff.1 hl with h | ⟨-, h⟩
    · exact h
    · exact absurd h (by simp)
  obtain ⟨q, hsq, hqt⟩ := exists_rat_btwn hs
  have hq0 : 0 < (q : ℝ) := (ofLex l).1.property.1.trans_lt hsq
  have hq1 : (q : ℝ) < 1 := hqt.trans_le t.property.2
  refine ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), hlV ⟨?_, ?_⟩, ?_⟩
  · exact Prod.Lex.lt_iff.2 (Or.inl hsq)
  · exact Prod.Lex.le_iff.2 (Or.inl hqt)
  · rw [compl_Y]; exact mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)

/-- For `t < 1`, the class of `(t, 2)` is a limit of isolated points. -/
theorem mk_pt_two_mem_closure {t : unitInterval} (ht : (t : ℝ) < 1) :
    mk (pt t 2) ∈ closure Yᶜ := by
  rw [mem_closure_iff]
  intro o ho hx
  have hV : IsOpen (mk ⁻¹' o) := ho.preimage continuous_mk
  obtain ⟨u, hu, huV⟩ := exists_Ico_subset_of_mem_nhds (hV.mem_nhds hx)
    ⟨pt 1 0, Prod.Lex.toLex_lt_toLex.2 (Or.inl (show (t : ℝ) < 1 from ht))⟩
  have hs : (t : ℝ) < (ofLex u).1 := by
    rcases Prod.Lex.lt_iff.1 hu with h | ⟨-, h⟩
    · exact h
    · exact absurd h (by simp only [ofLex_toLex]; omega)
  obtain ⟨q, htq, hqs⟩ := exists_rat_btwn hs
  have hq0 : 0 < (q : ℝ) := t.property.1.trans_lt htq
  have hq1 : (q : ℝ) < 1 := hqs.trans_le (ofLex u).1.property.2
  refine ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), huV ⟨?_, ?_⟩, ?_⟩
  · exact Prod.Lex.le_iff.2 (Or.inl htq)
  · exact Prod.Lex.lt_iff.2 (Or.inl hqs)
  · rw [compl_Y]; exact mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)

/-- The isolated points are dense. -/
theorem dense_compl_Y : Dense Yᶜ := by
  have hA : ∀ t : unitInterval, mk (pt t 0) ∈ closure Yᶜ := by
    intro t
    by_cases ht : t = 0
    · rw [mk_pt_of_end (Or.inl ht) 0 2]
      exact mk_pt_two_mem_closure (by simp [ht])
    · exact mk_pt_zero_mem_closure (coe_pos_of_ne ht)
  intro x
  obtain ⟨z, rfl⟩ := surjective_mk x
  rcases mk_eq_or z with hz | hz <;> rw [hz]
  · exact hA _
  by_cases he : (ofLex z).1 = 0 ∨ (ofLex z).1 = 1
  · rw [mk_pt_of_end he 1 0]; exact hA _
  obtain ⟨h0, h1⟩ := not_or.1 he
  by_cases ht : Irrational ((ofLex z).1 : ℝ)
  · rw [mk_pt_one_eq_mk_pt_two ht]; exact mk_pt_two_mem_closure (coe_lt_one_of_ne h1)
  · exact subset_closure (by rw [compl_Y]; exact mem_image_of_mem _ (pt_mem_isoSet h0 h1 ht))

/-- `Space` is separable: its countably many isolated points are dense. -/
instance Space.instSeparableSpace : SeparableSpace Space :=
  ⟨⟨Yᶜ, countable_compl_Y, dense_compl_Y⟩⟩

/-! ### The data of the non-orderability argument -/

/-- The point of `Y` over the same first coordinate: the class of `(proj x, 0)`. -/
noncomputable def γ : Space → Space :=
  Quotient.lift (fun z : Base ↦ mk (pt (ofLex z).1 0)) fun _ _ h ↦ by
    simp only [fst_eq_of_code_eq h]

/-- `γ` on the class of `z`. -/
@[simp] theorem γ_mk (z : Base) : γ (mk z) = mk (pt (ofLex z).1 0) := rfl

/-- A point outside `Y` is the class of a point of `IsoSet`. -/
theorem exists_mk_of_not_mem_Y {x : Space} (hx : x ∉ Y) : ∃ z ∈ IsoSet, mk z = x := by
  exact (not_not.1 hx : x ∈ mk '' IsoSet)

/-- The Nikiel–Purisch–Treybig space carries the data of the non-orderability argument. -/
noncomputable def nptData : NptData Space where
  Y := Y
  isClosed_Y := isClosed_Y
  isOpen_singleton _ hx := isOpen_singleton_of_not_mem_Y hx
  countable_compl := countable_compl_Y
  proj := proj
  K := K
  isClopen_K _ hp hp0 hp1 := isClopen_K hp hp0 hp1
  mem_K_of_lt p _ _ _ y _ hy := by
    obtain ⟨w, rfl⟩ := surjective_mk y
    exact mem_image_of_mem _ (Or.inl hy)
  not_mem_K_of_gt _ _ _ _ _ _ hy hK := (proj_le_of_mem_K hK).not_gt hy
  mem_K_iff p hp _ _ x hx := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    refine ⟨fun hK ↦ (proj_le_of_mem_K hK).lt_of_ne fun h ↦ hz.2.1 ?_,
      fun h ↦ mem_image_of_mem _ (Or.inl h)⟩
    rw [← proj_mk, h]; exact hp
  injOn_proj := by
    intro x hx y hy h
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨w, hw, rfl⟩ := exists_mk_of_not_mem_Y hy
    have : z = w := ofLex.injective (Prod.ext (Subtype.ext h) (hz.1.trans hw.1.symm))
    rw [this]
  proj_compl_rat x hx := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨q, hq⟩ := not_not.1 hz.2.1
    exact ⟨q, hq.symm⟩
  exists_compl q hq0 hq1 :=
    ⟨mk (pt ⟨q, hq0.le, hq1.le⟩ 1), fun h ↦ h (mem_image_of_mem _ (pt_rat_mem_isoSet hq0 hq1)),
      rfl⟩
  γ := γ
  γ_mem x _ := by
    obtain ⟨z, rfl⟩ := surjective_mk x
    exact mk_pt_zero_mem_Y _
  proj_γ x _ := by
    obtain ⟨z, rfl⟩ := surjective_mk x
    rfl
  eq_γ x hx y hy h := by
    obtain ⟨z, hz, rfl⟩ := exists_mk_of_not_mem_Y hx
    obtain ⟨w, rfl⟩ := surjective_mk y
    have hf : (ofLex w).1 = (ofLex z).1 := Subtype.ext h
    rw [γ_mk, ← hf]
    rcases mk_eq_or w with hw | hw
    · exact hw
    · rw [hw, mk_mem_Y, hf] at hy
      exact absurd (pt_mem_isoSet hz.2.2.1 hz.2.2.2 hz.2.1) hy
  two_points := ⟨mk (pt 0 0), mk_pt_zero_mem_Y 0, mk (pt 1 0), mk_pt_zero_mem_Y 1, fun h ↦ by
    simpa using congrArg proj h⟩

end TopologyByExample.NikielPurischTreybig

end

end _Consolidated_005

-- Source: TbeOp3948/Strong.lean
section _Consolidated_006

/-!
# Neither division jointly continuous

van Douwen's question (Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas 2003,
Contributed Problems L5(2)) may also be read as asking that *neither* division be jointly
continuous. The quasigroup `G` of the construction file has a jointly continuous right division,
so we pass to the product of `G` with its opposite quasigroup (where `x ∘ y = y * x`). On the
product all operations act componentwise; in the opposite quasigroup the two divisions trade
places, so each division of the product has a component that restricts to the left division of
`G` along an embedded slice, and neither is jointly continuous.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

/-- The multiplication of `G` times its opposite quasigroup. -/
noncomputable def mul₂ (p q : G × G) : G × G := (mul p.1 q.1, mul q.2 p.2)

/-- The left division of `G` times its opposite quasigroup. -/
noncomputable def ldiv₂ (p q : G × G) : G × G := (ldiv p.1 q.1, rdiv q.2 p.2)

/-- The right division of `G` times its opposite quasigroup. -/
noncomputable def rdiv₂ (p q : G × G) : G × G := (rdiv p.1 q.1, ldiv q.2 p.2)

/-- There is a Hausdorff quasigroup with jointly continuous multiplication and separately
continuous divisions, neither of which is jointly continuous. -/
theorem neither_div_jointly_continuous :
    ∃ (G : Type) (_ : TopologicalSpace G) (mul ldiv rdiv : G → G → G),
      T2Space G ∧
      Continuous (fun p : G × G => mul p.1 p.2) ∧
      (∀ a, Continuous (fun b => ldiv a b) ∧ Continuous (fun b => ldiv b a)) ∧
      (∀ a, Continuous (fun b => rdiv a b) ∧ Continuous (fun b => rdiv b a)) ∧
      (∀ a b, mul (rdiv a b) b = a ∧ ∀ x, mul x b = a → x = rdiv a b) ∧
      (∀ a b, mul b (ldiv b a) = a ∧ ∀ x, mul b x = a → x = ldiv b a) ∧
      ¬ Continuous (fun p : G × G => ldiv p.1 p.2) ∧
      ¬ Continuous (fun p : G × G => rdiv p.1 p.2) := by
  have hr : ∀ a : G, Continuous (fun b => rdiv a b) :=
    fun a => continuous_rdiv.comp (Continuous.prodMk_right a)
  have hl : ∀ a : G, Continuous (fun b => rdiv b a) :=
    fun a => continuous_rdiv.comp (Continuous.prodMk_left a)
  refine ⟨G × G, inferInstance, mul₂, ldiv₂, rdiv₂, inferInstance, ?_, fun a => ⟨?_, ?_⟩,
    fun a => ⟨?_, ?_⟩, fun a b => ⟨?_, fun x h => ?_⟩, fun a b => ⟨?_, fun x h => ?_⟩, ?_, ?_⟩
  · exact (continuous_mul'.comp (by fun_prop :
        Continuous fun p : (G × G) × (G × G) => (p.1.1, p.2.1))).prodMk
      (continuous_mul'.comp (by fun_prop :
        Continuous fun p : (G × G) × (G × G) => (p.2.2, p.1.2)))
  · exact ((continuous_ldiv_right a.1).comp continuous_fst).prodMk
      ((hl a.2).comp continuous_snd)
  · exact ((continuous_ldiv_left a.1).comp continuous_fst).prodMk
      ((hr a.2).comp continuous_snd)
  · exact ((hr a.1).comp continuous_fst).prodMk ((continuous_ldiv_left a.2).comp continuous_snd)
  · exact ((hl a.1).comp continuous_fst).prodMk ((continuous_ldiv_right a.2).comp continuous_snd)
  · simp only [mul₂, rdiv₂, mul_rdiv, mul_ldiv]
  · subst h
    exact Prod.ext (eq_rdiv_of_mul_eq rfl) (eq_ldiv_of_mul_eq rfl)
  · simp only [mul₂, ldiv₂, mul_rdiv, mul_ldiv]
  · subst h
    exact Prod.ext (eq_ldiv_of_mul_eq rfl) (eq_rdiv_of_mul_eq rfl)
  · intro hc
    obtain ⟨z⟩ : Nonempty G := inferInstance
    exact not_continuous_ldiv (continuous_fst.comp (hc.comp
      (by fun_prop : Continuous fun p : G × G => (((p.1, z) : G × G), ((p.2, z) : G × G)))))
  · intro hc
    obtain ⟨z⟩ : Nonempty G := inferInstance
    exact not_continuous_ldiv (continuous_snd.comp (hc.comp
      (by fun_prop : Continuous fun p : G × G => (((z, p.2) : G × G), ((z, p.1) : G × G)))))

end TopologyByExample.OpenProblems.Solutions.TbeOp3948

end

end _Consolidated_006

-- Source: TbeOp4576/IntervalGroup.lean
section _Consolidated_007

/-!
# The group of increasing self-homeomorphisms of the unit interval

`IntervalGroup` is the group of order automorphisms of the unit interval `I = [0, 1]` (that is,
of increasing self-homeomorphisms of `I`) under composition, with the topology induced by the
compact-open topology of `C(I, I)`, through the injective group homomorphism into the
homeomorphism group `HomeoGroup I`. It is a Hausdorff topological group.

Since `I` is compact, the compact-open topology on `C(I, I)` is the topology of the supremum
metric; we record that every neighbourhood of the identity contains a ball for the supremum
distance to the identity map, and that these balls are open. We also give a constructor from a
continuous strictly increasing map fixing `0` and `1`. These are standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp4583

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4576

/-- The group of increasing self-homeomorphisms (order automorphisms) of the unit interval. -/
def IntervalGroup : Type := I ≃o I

namespace IntervalGroup

instance : Group IntervalGroup := inferInstanceAs (Group (I ≃o I))

instance : EquivLike IntervalGroup I I := inferInstanceAs (EquivLike (I ≃o I) I I)

/-- The underlying order isomorphism of an element of `IntervalGroup`. -/
def toOrderIso (g : IntervalGroup) : I ≃o I := g

/-- The underlying order isomorphism has the same underlying function. -/
@[simp]
theorem coe_toOrderIso (g : IntervalGroup) : ⇑g.toOrderIso = ⇑g := rfl

/-- Two elements with the same values are equal. -/
@[ext]
theorem ext {f g : IntervalGroup} (h : ∀ x, f x = g x) : f = g := DFunLike.ext f g h

/-- Multiplication is composition. -/
@[simp]
theorem mul_apply (f g : IntervalGroup) (x : I) : (f * g) x = f (g x) := rfl

/-- The identity element is the identity map. -/
@[simp]
theorem one_apply (x : I) : (1 : IntervalGroup) x = x := rfl

/-- The inverse undoes the map. -/
@[simp]
theorem inv_apply_self (g : IntervalGroup) (x : I) : g⁻¹ (g x) = x :=
  OrderIso.symm_apply_apply g.toOrderIso x

/-- The map undoes its inverse. -/
@[simp]
theorem apply_inv_self (g : IntervalGroup) (x : I) : g (g⁻¹ x) = x :=
  OrderIso.apply_symm_apply g.toOrderIso x

/-- Every element is strictly increasing. -/
theorem strictMono (g : IntervalGroup) : StrictMono g := g.toOrderIso.strictMono

/-- The inclusion into the homeomorphism group of `I`, as a group homomorphism. -/
def toHomeoGroup : IntervalGroup →* HomeoGroup I where
  toFun g := g.toOrderIso.toHomeomorph
  map_one' := Homeomorph.ext fun _ => rfl
  map_mul' _ _ := Homeomorph.ext fun _ => rfl

/-- The inclusion into the homeomorphism group does not change the underlying function. -/
@[simp]
theorem toHomeoGroup_apply (g : IntervalGroup) (x : I) : toHomeoGroup g x = g x := rfl

/-- The topology induced from the homeomorphism group (that is, the compact-open topology). -/
instance : TopologicalSpace IntervalGroup :=
  TopologicalSpace.induced toHomeoGroup inferInstance

/-- `IntervalGroup` is a topological group. -/
instance : IsTopologicalGroup IntervalGroup := isTopologicalGroup_induced toHomeoGroup

/-- The underlying continuous map of an element of `IntervalGroup`. -/
def toCM (g : IntervalGroup) : C(I, I) := (toHomeoGroup g).toContinuousMap

/-- The underlying continuous map has the same underlying function. -/
@[simp]
theorem coe_toCM (g : IntervalGroup) : ⇑g.toCM = ⇑g := rfl

/-- The identity element has the identity map as underlying continuous map. -/
@[simp]
theorem toCM_one : toCM 1 = ContinuousMap.id I := rfl

/-- The map to `C(I, I)` is continuous. -/
theorem continuous_toCM : Continuous toCM :=
  HomeoGroup.continuous_toContinuousMap.comp continuous_induced_dom

/-- The map to `C(I, I)` is injective. -/
theorem toCM_injective : Injective toCM := fun f g h =>
  ext fun x => by simpa using DFunLike.congr_fun h x

/-- The topology of `IntervalGroup` is induced by the map to `C(I, I)`. -/
theorem isEmbedding_toCM : Topology.IsEmbedding toCM :=
  ⟨⟨by
    change TopologicalSpace.induced toHomeoGroup
        (TopologicalSpace.induced HomeoGroup.toContinuousMap inferInstance) = _
    rw [induced_compose]
    rfl⟩, toCM_injective⟩

/-- `IntervalGroup` is Hausdorff. -/
instance : T2Space IntervalGroup := isEmbedding_toCM.t2Space

/-- The supremum distance to the identity controls each pointwise displacement. -/
theorem abs_sub_le_dist (g : IntervalGroup) (x : I) :
    |(g x : ℝ) - x| ≤ dist g.toCM (ContinuousMap.id I) := by
  have := ContinuousMap.dist_apply_le_dist (f := g.toCM) (g := ContinuousMap.id I) x
  rwa [Subtype.dist_eq, Real.dist_eq] at this

/-- A uniform bound on the pointwise displacement bounds the distance to the identity. -/
theorem dist_le_of_forall {g : IntervalGroup} {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ x : I, |(g x : ℝ) - x| ≤ C) : dist g.toCM (ContinuousMap.id I) ≤ C := by
  refine (ContinuousMap.dist_le hC).2 fun x => ?_
  rw [Subtype.dist_eq, Real.dist_eq]
  exact h x

/-- The balls for the supremum distance to the identity are open. -/
theorem isOpen_ball (ε : ℝ) : IsOpen {g : IntervalGroup | dist g.toCM (ContinuousMap.id I) < ε} :=
  isOpen_lt (continuous_toCM.dist continuous_const) continuous_const

/-- The identity lies in every ball of positive radius around itself. -/
theorem one_mem_ball {ε : ℝ} (hε : 0 < ε) :
    (1 : IntervalGroup) ∈ {g : IntervalGroup | dist g.toCM (ContinuousMap.id I) < ε} := by
  simpa using hε

/-- Every open neighbourhood of the identity contains a ball for the supremum distance. -/
theorem exists_ball_subset {U : Set IntervalGroup} (hU : IsOpen U) (h1 : (1 : IntervalGroup) ∈ U) :
    ∃ δ > 0, ∀ g : IntervalGroup, dist g.toCM (ContinuousMap.id I) < δ → g ∈ U := by
  obtain ⟨s, hs, rfl⟩ := isEmbedding_toCM.isInducing.isOpen_iff.1 hU
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hs _ h1
  exact ⟨δ, hδ, fun g hg => hball hg⟩

/-- An element of `IntervalGroup` from a continuous strictly increasing map fixing `0`
and `1`. -/
noncomputable def mk (φ : I → I) (hc : Continuous φ) (hm : StrictMono φ) (h0 : φ 0 = 0)
    (h1 : φ 1 = 1) : IntervalGroup :=
  hm.orderIsoOfSurjective φ fun y => by
    have : y ∈ Icc (φ 0) (φ 1) := by
      rw [h0, h1]
      exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩
    exact intermediate_value_univ 0 1 hc this

/-- `mk` does not change the underlying function. -/
@[simp]
theorem mk_apply (φ : I → I) (hc : Continuous φ) (hm : StrictMono φ) (h0 : φ 0 = 0)
    (h1 : φ 1 = 1) (x : I) : mk φ hc hm h0 h1 x = φ x := rfl

/-- An element of `IntervalGroup` from a continuous strictly increasing real function with
`F 0 = 0` and `F 1 = 1`, restricted to the unit interval. -/
noncomputable def ofReal (F : ℝ → ℝ) (hc : Continuous F) (hm : StrictMono F) (h0 : F 0 = 0)
    (h1 : F 1 = 1) : IntervalGroup :=
  mk (fun s => ⟨F s, h0 ▸ hm.monotone s.property.1, h1 ▸ hm.monotone s.property.2⟩)
    ((hc.comp continuous_subtypeVal).subtype_mk _)
    (fun _ _ h => hm h) (Subtype.ext h0) (Subtype.ext h1)

/-- `ofReal` does not change the underlying function. -/
@[simp]
theorem coe_ofReal_apply (F : ℝ → ℝ) (hc : Continuous F) (hm : StrictMono F) (h0 : F 0 = 0)
    (h1 : F 1 = 1) (x : I) : (ofReal F hc hm h0 h1 x : ℝ) = F x := rfl

end IntervalGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp4576

end

end _Consolidated_007

-- Source: TbeOp5269/Ramps.lean
section _Consolidated_008

/-!
# Uniformly Lipschitz thresholds on a ray

Disjoint transition bands within growing blocks let each coordinate be zero while
all later coordinates are one, except at the transition for one chosen index.
The coordinates are truncated distances to unions of central intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology
open scoped NNReal

namespace TopologyByExample.RayCompactification

private def start (n : ℕ) : ℝ := (n : ℝ) * ((n : ℝ) + 1)

private theorem start_nonneg (n : ℕ) : 0 ≤ start n := by
  unfold start
  positivity

private theorem le_start (n : ℕ) : (n : ℝ) ≤ start n := by
  unfold start
  nlinarith [sq_nonneg (n : ℝ)]

private theorem start_succ (n : ℕ) : start (n + 1) = start n + 2 * ((n : ℝ) + 1) := by
  simp only [start, Nat.cast_add, Nat.cast_one]
  ring

private theorem start_mono : Monotone start :=
  (strictMono_nat_of_lt_succ fun n ↦ by
    rw [start_succ]
    have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    linarith).monotone

private theorem exists_block {t : ℝ} (ht : 0 ≤ t) :
    ∃ n, start n ≤ t ∧ t < start (n + 1) := by
  have h : ∃ n, t < start (n + 1) := by
    obtain ⟨n, hn⟩ := exists_nat_gt t
    exact ⟨n, hn.trans_le ((le_start n).trans (start_mono (Nat.le_succ n)))⟩
  refine ⟨Nat.find h, ?_, Nat.find_spec h⟩
  by_cases hz : Nat.find h = 0
  · rw [hz]
    simpa [start] using ht
  · let n := Nat.find h - 1
    have hn : Nat.find h = n + 1 := by dsimp [n]; omega
    rw [hn]
    exact le_of_not_gt (Nat.find_min h (by omega : n < Nat.find h))

private def leftEnd (a : OmegaOne) (n : ℕ) : ℝ := start n + rampThreshold a n + 1

private def rightEnd (a : OmegaOne) (n : ℕ) : ℝ := start (n + 1) - (rampThreshold a n + 1)

private def core (a : OmegaOne) : Set ℝ := ⋃ n, Icc (leftEnd a n) (rightEnd a n)

private theorem core_nonempty (a : OmegaOne) : (core a).Nonempty := by
  obtain ⟨n, hn⟩ := (rampThreshold_add_le a 1).exists
  have hnr : (rampThreshold a n : ℝ) + 1 ≤ n := by exact_mod_cast hn
  refine ⟨leftEnd a n, mem_iUnion.2 ⟨n, le_rfl, ?_⟩⟩
  simp only [leftEnd, rightEnd, start_succ]
  linarith

/-- A uniformly 1-Lipschitz coordinate of the ray. -/
def ramp (a : OmegaOne) (t : ℝ≥0) : unitInterval :=
  ⟨min 1 (Metric.infDist t.val (core a)), le_min zero_le_one Metric.infDist_nonneg,
    min_le_left _ _⟩

/-- Every ramp coordinate has Lipschitz constant one. -/
theorem lipschitz_ramp (a : OmegaOne) : LipschitzWith 1 (ramp a) := by
  have h : LipschitzWith 1 (fun t : ℝ≥0 ↦ Metric.infDist (t : ℝ) (core a)) := by
    simpa only [mul_one, Function.comp_def] using (Metric.lipschitz_infDist_pt (core a)).comp
      NNReal.isometry_coe.lipschitzWith
  exact (h.const_min 1).subtype_mk
    (fun _ ↦ ⟨le_min zero_le_one Metric.infDist_nonneg, min_le_left _ _⟩)

private theorem other_block_distance {a : OmegaOne} {n m : ℕ} (hnm : n ≠ m)
    {t y : ℝ} (ht : t ∈ Icc (start n) (start (n + 1)))
    (hy : y ∈ Icc (leftEnd a m) (rightEnd a m)) : 1 ≤ dist t y := by
  rw [Real.dist_eq]
  have hl := hy.1
  have hr := hy.2
  dsimp only [leftEnd] at hl
  dsimp only [rightEnd] at hr
  obtain hmn | hnm := lt_or_gt_of_ne hnm
  · have hstart := start_mono (Nat.succ_le_of_lt hmn)
    have h : (0 : ℝ) ≤ (rampThreshold a m : ℝ) := Nat.cast_nonneg _
    have hle : 1 ≤ y - t := by linarith [ht.2, h]
    linarith [neg_abs_le (t - y)]
  · have hstart := start_mono (Nat.succ_le_of_lt hnm)
    have h : (0 : ℝ) ≤ (rampThreshold a m : ℝ) := Nat.cast_nonneg _
    have hle : 1 ≤ t - y := by linarith [ht.1, h]
    linarith [le_abs_self (t - y)]

private theorem ramp_eq_zero_of_mem {a : OmegaOne} {t : ℝ≥0} (ht : (t : ℝ) ∈ core a) :
    ramp a t = 0 := by
  apply Subtype.ext
  change min 1 (Metric.infDist (t : ℝ) (core a)) = 0
  rw [Metric.infDist_zero_of_mem ht, min_eq_right zero_le_one]

private theorem ramp_eq_one {a : OmegaOne} {t : ℝ≥0} {n : ℕ}
    (ht : (t : ℝ) ∈ Icc (start n) (start (n + 1)))
    (h : ∀ y ∈ Icc (leftEnd a n) (rightEnd a n), 1 ≤ dist (t : ℝ) y) : ramp a t = 1 := by
  apply Subtype.ext
  change min 1 (Metric.infDist (t : ℝ) (core a)) = 1
  apply min_eq_left
  apply (Metric.le_infDist (core_nonempty a)).2
  intro y hy
  obtain ⟨m, hm⟩ := mem_iUnion.1 hy
  by_cases heq : n = m
  · exact h y (heq ▸ hm)
  · exact other_block_distance heq ht hm

/-- Far enough along the ray, the earlier of two ordered coordinates is zero
or the later is one. -/
theorem eventually_ramp_eq_zero_or_eq_one {a b : OmegaOne} (hab : a < b) :
    ∀ᶠ t : ℝ≥0 in atTop, ramp a t = 0 ∨ ramp b t = 1 := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (rampThreshold_separated hab)
  filter_upwards [eventually_ge_atTop (⟨start N, start_nonneg N⟩ : ℝ≥0)] with t ht
  obtain ⟨n, hnl, hnr⟩ := exists_block t.property
  have hNn : N ≤ n := by
    by_contra! hn
    exact (hnr.trans_le (start_mono (Nat.succ_le_of_lt hn))).not_ge ht
  have hramp : (rampThreshold a n : ℝ) + 2 ≤ rampThreshold b n :=
    by exact_mod_cast hN n hNn
  by_cases hm : (t : ℝ) ∈ Icc (leftEnd a n) (rightEnd a n)
  · exact Or.inl (ramp_eq_zero_of_mem (mem_iUnion.2 ⟨n, hm⟩))
  · refine Or.inr (ramp_eq_one ⟨hnl, hnr.le⟩ fun y hy ↦ ?_)
    simp only [mem_Icc, not_and_or, not_le] at hm
    obtain hlt | hgt := hm
    · have hle : 1 ≤ y - (t : ℝ) := by
        dsimp [leftEnd] at hlt
        have hyL := hy.1
        dsimp [leftEnd] at hyL
        linarith
      rw [dist_comm, Real.dist_eq, abs_of_nonneg (by linarith : 0 ≤ y - (t : ℝ))]
      exact hle
    · have hle : 1 ≤ (t : ℝ) - y := by
        dsimp [rightEnd] at hgt
        have hyR := hy.2
        dsimp [rightEnd] at hyR
        linarith
      rw [Real.dist_eq, abs_of_nonneg (by linarith : 0 ≤ (t : ℝ) - y)]
      exact hle

/-- A point before an individual ramp threshold in a given block. -/
def rampSample (a : OmegaOne) (n : ℕ) : ℝ≥0 :=
  ⟨start n + rampThreshold a n, add_nonneg (start_nonneg n) (Nat.cast_nonneg _)⟩

/-- The samples escape to infinity along the ray. -/
theorem tendsto_rampSample_atTop (a : OmegaOne) : Tendsto (rampSample a) atTop atTop := by
  refine tendsto_atTop.2 fun r ↦ ?_
  obtain ⟨N, hN⟩ := exists_nat_ge (r : ℝ)
  filter_upwards [eventually_ge_atTop N] with n hn
  change (r : ℝ) ≤ start n + rampThreshold a n
  have hn' : (N : ℝ) ≤ n := Nat.cast_le.2 hn
  exact ((hN.trans hn').trans (le_start n)).trans (le_add_of_nonneg_right (Nat.cast_nonneg _))

private theorem sample_mem_block (a : OmegaOne) {n : ℕ} (h : rampThreshold a n + 1 ≤ n) :
    ((rampSample a n : ℝ≥0) : ℝ) ∈ Icc (start n) (start (n + 1)) := by
  change start n ≤ start n + rampThreshold a n ∧ start n + rampThreshold a n ≤ start (n + 1)
  have h' : (rampThreshold a n : ℝ) + 1 ≤ n := by exact_mod_cast h
  have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg _
  exact ⟨le_add_of_nonneg_right (Nat.cast_nonneg _), by rw [start_succ]; linarith⟩

/-- At its own threshold the sample coordinate is eventually one. -/
theorem eventually_ramp_rampSample_self (a : OmegaOne) :
    ∀ᶠ n in atTop, ramp a (rampSample a n) = 1 := by
  filter_upwards [rampThreshold_add_le a 1] with n hn
  refine ramp_eq_one (sample_mem_block a hn) fun y hy ↦ ?_
  have hle := hy.1
  change start n + rampThreshold a n + 1 ≤ y at hle
  rw [dist_comm, Real.dist_eq, abs_of_nonneg]
  · change 1 ≤ y - (start n + rampThreshold a n)
    linarith
  · change 0 ≤ y - (start n + rampThreshold a n)
    linarith

/-- Each earlier coordinate at the sample is eventually zero. -/
theorem eventually_ramp_rampSample_before {a b : OmegaOne} (hba : b < a) :
    ∀ᶠ n in atTop, ramp b (rampSample a n) = 0 := by
  filter_upwards [rampThreshold_add_le a 1, rampThreshold_separated hba] with n hn hba'
  apply ramp_eq_zero_of_mem
  refine mem_iUnion.2 ⟨n, ?_⟩
  change start n + rampThreshold b n + 1 ≤ start n + rampThreshold a n ∧
    start n + rampThreshold a n ≤ start (n + 1) - (rampThreshold b n + 1)
  have ha : (rampThreshold a n : ℝ) + 1 ≤ n := by exact_mod_cast hn
  have hab : (rampThreshold b n : ℝ) + 2 ≤ rampThreshold a n := by exact_mod_cast hba'
  rw [start_succ]
  exact ⟨by linarith, by linarith⟩

/-- Each later coordinate at the sample is eventually one. -/
theorem eventually_ramp_rampSample_after {a b : OmegaOne} (hab : a < b) :
    ∀ᶠ n in atTop, ramp b (rampSample a n) = 1 := by
  filter_upwards [eventually_ramp_rampSample_self a, (tendsto_rampSample_atTop a).eventually
    (eventually_ramp_eq_zero_or_eq_one hab)] with n hself h
  exact h.resolve_left (by rw [hself]; exact one_ne_zero)

end TopologyByExample.RayCompactification

end

end _Consolidated_008
