/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.Basic
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Tactic.Group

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
