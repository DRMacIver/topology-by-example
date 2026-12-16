/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Zorn
public import Mathlib.Topology.ClusterPt
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.General.Bundle15`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RemovableRefinement
section _Consolidated_001

/-!
# The real line refined by removable sets

Call a set of reals *removable* if its closure is countable. We refine the topology of the real
line by declaring open every set which contains, around each of its points `x`, an ordinary open
neighbourhood of `x` minus a removable set avoiding `x`.

* A set is dense in the refinement exactly when it is dense in the ordinary sense, since a
  removable set cannot contain a set whose closure has nonempty interior. Every homeomorphism of
  the real line preserves removable sets, so it is a homeomorphism of the refinement, and countable
  dense homogeneity follows from that of the real line.
* Every subspace is separable: for each rational interval take its whole trace on the subspace
  if this trace is countable and otherwise a countable ordinarily dense subset of it.
* The space is Hausdorff but not regular: the set `{1 / (n + 1)}` is closed, yet any open set
  around it meets every neighbourhood of `0`. Hence it is not paracompact, so not hereditarily
  paracompact.

The declarations are in the namespace `TopologyByExample.RemovableRefinement`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.RemovableRefinement

/-- A set of reals is removable if its closure is countable. -/
def Removable (R : Set ℝ) : Prop := (closure R).Countable

/-- A removable set is countable. -/
theorem removableCountable {R : Set ℝ} (h : Removable R) : R.Countable := h.mono subset_closure

/-- The union of two removable sets is removable. -/
theorem removableUnion {R S : Set ℝ} (hR : Removable R) (hS : Removable S) :
    Removable (R ∪ S) := by
  unfold Removable; rw [closure_union]; exact hR.union hS

/-- A nonempty open set of reals is uncountable. -/
theorem notCountableOfIsOpen {U : Set ℝ} (hU : IsOpen U) {x : ℝ} (hx : x ∈ U) :
    ¬ U.Countable := by
  intro hc
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU x hx
  rw [Real.ball_eq_Ioo] at hball
  have := (hc.mono hball).le_aleph0
  rw [mk_Ioo_real (by linarith)] at this
  exact absurd this (not_le.2 aleph0_lt_continuum)

/-- A removable set does not contain a set whose closure contains a nonempty open set. -/
theorem existsNotMem {U S R : Set ℝ} (hU : IsOpen U) {x : ℝ} (hx : x ∈ U)
    (hUS : U ⊆ closure S) (hR : Removable R) : ∃ s ∈ S, s ∉ R := by
  by_contra! h
  exact notCountableOfIsOpen hU hx ((hR.mono (closure_mono h)).mono hUS)

/-- The real line with the refined topology. -/
@[ext] structure Refined : Type where
  /-- The underlying real number. -/
  r : ℝ

/-- The refined topology: a set is open if it contains, around each of its points, an open
neighbourhood minus a removable set avoiding the point. -/
instance : TopologicalSpace Refined where
  IsOpen O := ∀ x ∈ O, ∃ U : Set ℝ, IsOpen U ∧ x.r ∈ U ∧ ∃ R : Set ℝ, Removable R ∧ x.r ∉ R ∧
    ∀ y : Refined, y.r ∈ U → y.r ∉ R → y ∈ O
  isOpen_univ x _ := ⟨univ, isOpen_univ, trivial, ∅, by simp [Removable], by simp,
    fun _ _ _ ↦ trivial⟩
  isOpen_inter O₁ O₂ h₁ h₂ x hx := by
    obtain ⟨U₁, hU₁, hx₁, R₁, hR₁, hxR₁, hs₁⟩ := h₁ x hx.1
    obtain ⟨U₂, hU₂, hx₂, R₂, hR₂, hxR₂, hs₂⟩ := h₂ x hx.2
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, R₁ ∪ R₂, removableUnion hR₁ hR₂,
      fun h ↦ h.elim hxR₁ hxR₂, fun y hy hyR ↦ ⟨hs₁ y hy.1 fun h ↦ hyR (Or.inl h),
        hs₂ y hy.2 fun h ↦ hyR (Or.inr h)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨O, hO, hxO⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, R, hR, hxR, hs⟩ := hS O hO x hxO
    exact ⟨U, hU, hxU, R, hR, hxR, fun y hy hyR ↦ subset_sUnion_of_mem hO (hs y hy hyR)⟩

theorem isOpenOfIsOpen {U : Set ℝ} (hU : IsOpen U) : IsOpen (Refined.r ⁻¹' U) :=
  fun _ hx ↦ ⟨U, hU, hx, ∅, by simp [Removable], by simp, fun _ hy _ ↦ hy⟩

theorem continuousR : Continuous Refined.r :=
  continuous_def.2 fun _ hU ↦ isOpenOfIsOpen hU

instance : T2Space Refined :=
  T2Space.of_injective_continuous (f := Refined.r) (fun _ _ h ↦ Refined.ext h) continuousR

/-- A homeomorphism of the real line is continuous for the refined topology. -/
theorem continuousLift (h : ℝ ≃ₜ ℝ) : Continuous (fun x : Refined ↦ (⟨h x.r⟩ : Refined)) := by
  refine continuous_def.2 fun O hO x hx ↦ ?_
  obtain ⟨U, hU, hxU, R, hR, hxR, hs⟩ := hO _ hx
  refine ⟨h ⁻¹' U, hU.preimage h.continuous, hxU, h ⁻¹' R, ?_, hxR,
    fun y hy hyR ↦ hs ⟨h y.r⟩ hy hyR⟩
  unfold Removable
  rw [← h.preimage_closure]
  exact hR.preimage h.injective

/-- A homeomorphism of the real line as a homeomorphism of the refinement. -/
def lift (h : ℝ ≃ₜ ℝ) : Refined ≃ₜ Refined where
  toFun x := ⟨h x.r⟩
  invFun x := ⟨h.symm x.r⟩
  left_inv x := Refined.ext (h.symm_apply_apply x.r)
  right_inv x := Refined.ext (h.apply_symm_apply x.r)
  continuous_toFun := continuousLift h
  continuous_invFun := continuousLift h.symm

theorem denseIff (D : Set Refined) : Dense D ↔ Dense (Refined.r '' D) := by
  constructor
  · intro hD
    refine dense_iff_inter_open.2 fun U hU ⟨u, hu⟩ ↦ ?_
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.1 hD _ (isOpenOfIsOpen hU) ⟨⟨u⟩, hu⟩
    exact ⟨d.r, hdU, d, hdD, rfl⟩
  · intro hD
    refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
    obtain ⟨U, hU, hxU, R, hR, hxR, hs⟩ := hO x hx
    obtain ⟨s, ⟨hsU, d, hdD, rfl⟩, hsR⟩ :=
      existsNotMem hU hxU (hD.open_subset_closure_inter hU) hR
    exact ⟨d, hs d hsU hsR, hdD⟩

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace Refined := by
  refine ⟨fun D₁ D₂ hc₁ hd₁ hc₂ hd₂ ↦ ?_⟩
  obtain ⟨h, hh⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (Refined.r '' D₁)
    (Refined.r '' D₂) (hc₁.image _) ((denseIff D₁).1 hd₁) (hc₂.image _) ((denseIff D₂).1 hd₂)
  refine ⟨lift h, (Set.image_injective.2 (fun a b h ↦ Refined.ext h)) ?_⟩
  rw [image_image, ← hh, image_image]
  rfl

theorem hereditarilySeparableSpace : HereditarilySeparableSpace Refined := by
  refine ⟨fun S ↦ ?_⟩
  let T : Set ℝ := Refined.r '' S
  let I : ℚ × ℚ → Set ℝ := fun pq ↦ Ioo (pq.1 : ℝ) pq.2
  have hC : ∀ pq : ℚ × ℚ, ∃ C : Set ℝ, C.Countable ∧ C ⊆ T ∩ I pq ∧
      T ∩ I pq ⊆ closure C ∧ ((T ∩ I pq).Countable → C = T ∩ I pq) := by
    intro pq
    by_cases hc : (T ∩ I pq).Countable
    · exact ⟨_, hc, subset_rfl, subset_closure, fun _ ↦ rfl⟩
    · obtain ⟨C, hCc, hCs, hCd⟩ := TopologicalSpace.exists_countable_dense_subset (T ∩ I pq)
      exact ⟨C, hCc, hCs, hCd, fun h ↦ absurd h hc⟩
  choose C hCc hCsub hCcl hCeq using hC
  let C₀ : Set ℝ := ⋃ pq, C pq
  have hC₀ : (Refined.r ⁻¹' C₀).Countable :=
    (countable_iUnion hCc).preimage (fun a b h ↦ Refined.ext h)
  refine ⟨⟨Subtype.val ⁻¹' (Refined.r ⁻¹' C₀), hC₀.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe]
  intro a ha
  rw [mem_closure_iff]
  intro O hO haO
  obtain ⟨U, hU, haU, R, hR, haR, hs⟩ := hO a haO
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU a.r haU
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show a.r - ε < a.r by linarith)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show a.r < a.r + ε by linarith)
  have hIU : I (p, q) ⊆ U := fun y hy ↦ hball (by
    rw [Real.ball_eq_Ioo]; exact ⟨by linarith [hy.1], by linarith [hy.2]⟩)
  have haI : a.r ∈ I (p, q) := ⟨hp2, hq1⟩
  by_cases hcount : (T ∩ I (p, q)).Countable
  · have haC : a.r ∈ C (p, q) := by rw [hCeq _ hcount]; exact ⟨⟨a, ha, rfl⟩, haI⟩
    exact ⟨a, haO, ha, mem_iUnion.2 ⟨_, haC⟩⟩
  · have hsub : ¬ C (p, q) ⊆ R := fun h ↦
      hcount ((hR.mono (closure_mono h)).mono (hCcl _))
    obtain ⟨s, hsC, hsR⟩ := not_subset.1 hsub
    obtain ⟨⟨b, hbS, rfl⟩, hsI⟩ := hCsub _ hsC
    exact ⟨b, hs b (hIU hsI) hsR, hbS, mem_iUnion.2 ⟨_, hsC⟩⟩

/-- The closed sequence `1 / (n + 1)`. -/
noncomputable def seqSet : Set ℝ := range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)

theorem removableSeqSet : Removable seqSet := by
  have hK := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).isCompact_insert_range
  have : closure seqSet ⊆ insert 0 seqSet :=
    closure_minimal (subset_insert _ _) hK.isClosed
  exact ((countable_range _).insert 0).mono this

theorem notRegularSpace : ¬ RegularSpace Refined := by
  intro _
  have hF : IsClosed (Refined.r ⁻¹' seqSet) := by
    rw [← isOpen_compl_iff]
    intro x hx
    exact ⟨univ, isOpen_univ, trivial, seqSet, removableSeqSet, hx, fun y _ hy ↦ hy⟩
  have h0 : (⟨0⟩ : Refined) ∉ Refined.r ⁻¹' seqSet := by
    rintro ⟨n, hn⟩
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    simp only at hn
    linarith
  have hdis := RegularSpace.regular hF h0
  obtain ⟨V, ⟨hV, hFV⟩, W, ⟨h0W, hW⟩, hVW⟩ :=
    ((hasBasis_nhdsSet _).disjoint_iff (nhds_basis_opens _)).1 hdis
  obtain ⟨U₀, hU₀, h0U₀, R₀, hR₀, -, hs₀⟩ := hW _ h0W
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU₀ 0 h0U₀
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hxV : (⟨1 / ((n : ℝ) + 1)⟩ : Refined) ∈ V := hFV ⟨n, rfl⟩
  obtain ⟨U₁, hU₁, hxU₁, R₁, hR₁, -, hs₁⟩ := hV _ hxV
  have hxU₀ : (1 / ((n : ℝ) + 1) : ℝ) ∈ U₀ := hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]; exact hn)
  obtain ⟨z, hz, hzR⟩ := existsNotMem (hU₀.inter hU₁) ⟨hxU₀, hxU₁⟩ subset_closure
    (removableUnion hR₀ hR₁)
  exact Set.disjoint_left.1 hVW (hs₁ ⟨z⟩ hz.2 fun h ↦ hzR (Or.inr h))
    (hs₀ ⟨z⟩ hz.1 fun h ↦ hzR (Or.inl h))

theorem notHereditarilyParacompactSpace : ¬ HereditarilyParacompactSpace Refined := by
  intro h
  have : ParacompactSpace Refined :=
    (Homeomorph.Set.univ Refined).paracompactSpace_iff.1 (h.out univ)
  exact notRegularSpace inferInstance

end TopologyByExample.RemovableRefinement

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SimpleProducts
section _Consolidated_002

/-!
# Products of simple spaces: the Sierpiński square, Hjalmar Ekdal and others

This file collects what is needed about several products of spaces we already have, and the
homeomorphisms between some of them and the spaces the literature defines directly. (The products
whose properties all follow from the transfer theorems need nothing here beyond their types:
`ℝ × WithTopology Bool ⊤`, `ℚ × WithDiscreteTopology ℝ`, `ℝ × ℕ`.)

* The product of the right order topology on `ℝ` with the discrete space `ℝ` is limit point
  compact: below any point `(d, x)` of a nonempty set lies the accumulation point `(d, x - 1)`.
* The product of the discrete space `ℕ` with Sierpiński space (`Prop`) is not limit point compact:
  the closed points `(n, False)` form an infinite set with no accumulation point.
* The product topology on `Prop × Prop` is the upper set (Alexandrov) topology of the product
  order: the Sierpiński square is the diamond poset with its Alexandrov topology. It is not
  completely normal: `{(True, False)}` and `{(False, True)}` are separated, but every open set
  containing either point contains `(True, True)`.
* The *Hjalmar Ekdal topology* on `ℕ` (a set is open if, with any even number `2k`, it contains
  `2k + 1`) is homeomorphic to `ℕ × Prop`.

## Main statements

* `TopologyByExample.RightOrderRealsTimesDiscreteReals.limitPointCompact`
* `TopologyByExample.CountableSumSierpinski.not_limitPointCompact`
* `TopologyByExample.SierpinskiSquare.isUpperSet`,
  `TopologyByExample.SierpinskiSquare.not_completelyNormalSpace`
* `TopologyByExample.isOpen_hjalmarEkdalTopology_iff`,
  `TopologyByExample.nonempty_homeomorph_hjalmarEkdalTopology`

## Tags

Hjalmar Ekdal topology, diamond poset, Sierpiński space, limit point compact, completely normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-! ### The right order topology on `ℝ` times the discrete `ℝ` -/

/-- The product of the right order topology on `ℝ` with the discrete space `ℝ` is limit point
compact: below a point `(d, x)` of a set lies the accumulation point `(d, x - 1)`. -/
theorem RightOrderRealsTimesDiscreteReals.limitPointCompact :
    ∀ s : Set (Topology.WithUpper ℝ × WithDiscreteTopology ℝ), s.Infinite →
      ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨p, hp⟩ := hs.nonempty
  set q : Topology.WithUpper ℝ × WithDiscreteTopology ℝ :=
    (Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper p.1 - 1), p.2)
  have hpq : p ⤳ q := specializes_prod.2
    ⟨Topology.IsUpper.specializes_iff.2 (show Topology.WithUpper.ofUpper p.1 - 1 ≤
      Topology.WithUpper.ofUpper p.1 by linarith), specializes_rfl⟩
  refine ⟨q, accPt_iff_nhds.2 fun U hU ↦ ⟨p, ⟨mem_of_mem_nhds (hpq hU), hp⟩, ?_⟩⟩
  intro h
  have : Topology.WithUpper.ofUpper p.1 = Topology.WithUpper.ofUpper p.1 - 1 :=
    congrArg (fun r ↦ Topology.WithUpper.ofUpper r.1) h
  linarith

/-! ### The countable sum of Sierpiński spaces -/

/-- The product of the discrete space `ℕ` with Sierpiński space is not limit point compact: the
points `(n, False)` form an infinite set with no accumulation point. -/
theorem CountableSumSierpinski.not_limitPointCompact :
    ¬∀ s : Set (ℕ × Prop), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  obtain ⟨⟨m, q⟩, hx⟩ := h (range fun n : ℕ ↦ (n, False))
    (infinite_range_of_injective fun a b hab ↦ congrArg Prod.fst hab)
  have hU : ({m} ×ˢ Ici q : Set (ℕ × Prop)) ∈ 𝓝 (m, q) := by
    rw [nhds_prod_eq, nhds_discrete, Topology.IsUpperSet.nhds_eq_principal_Ici]
    exact prod_mem_prod rfl (mem_principal_self _)
  obtain ⟨y, ⟨⟨hy₁, hy₂ : q ≤ y.2⟩, ⟨n, rfl⟩⟩, hne⟩ := accPt_iff_nhds.1 hx _ hU
  obtain rfl : n = m := hy₁
  exact hne (by simp only [Prod.mk.injEq, true_and]; exact propext ⟨fun h ↦ h.elim,
    fun h ↦ hy₂ h⟩)

/-! ### The Sierpiński square -/

/-- The product topology on the square of Sierpiński space is the upper set (Alexandrov) topology
of the product order: the open sets of `Prop × Prop` are exactly its upper sets. So the square of
Sierpiński space is the diamond poset `{0, a, b, 1}` with its Alexandrov topology. -/
theorem SierpinskiSquare.isUpperSet : Topology.IsUpperSet (Prop × Prop) :=
  Topology.IsUpperSet.prod

/-- The square of Sierpiński space is not completely normal: `{(True, False)}` and
`{(False, True)}` are separated, but every neighbourhood of either contains `(True, True)`. -/
theorem SierpinskiSquare.not_completelyNormalSpace : ¬CompletelyNormalSpace (Prop × Prop) := by
  have := SierpinskiSquare.isUpperSet
  intro h
  have key := h.completely_normal (s := {(True, False)}) (t := {(False, True)})
    (by
      rw [Topology.IsUpperSet.closure_eq_lowerClosure, lowerClosure_singleton,
        disjoint_singleton_right]
      simp)
    (by
      rw [Topology.IsUpperSet.closure_eq_lowerClosure, lowerClosure_singleton,
        disjoint_singleton_left]
      simp)
  rw [nhdsSet_singleton, nhdsSet_singleton, Topology.IsUpperSet.nhds_eq_principal_Ici,
    Topology.IsUpperSet.nhds_eq_principal_Ici, disjoint_principal_principal] at key
  exact Set.disjoint_left.1 key (show ((True, True) : Prop × Prop) ∈ Ici (True, False) by simp)
    (show ((True, True) : Prop × Prop) ∈ Ici (False, True) by simp)

/-! ### The Hjalmar Ekdal topology -/

/-- The bijection `ℕ ≃ ℕ × Prop` sending `2k` to `(k, False)` and `2k + 1` to `(k, True)`. -/
noncomputable def hjalmarEkdalEquiv : ℕ ≃ ℕ × Prop where
  toFun n := (n / 2, n % 2 = 1)
  invFun p := by classical exact 2 * p.1 + if p.2 then 1 else 0
  left_inv n := by
    rcases Nat.mod_two_eq_zero_or_one n with h | h <;> (simp [h]; omega)
  right_inv := by
    rintro ⟨k, p⟩
    by_cases hp : p
    · simp [hp]
      omega
    · simp [hp]

/-- The even number `2k` corresponds to `(k, False)`. -/
@[simp]
theorem hjalmarEkdalEquiv_two_mul (k : ℕ) : hjalmarEkdalEquiv (2 * k) = (k, False) := by
  simp [hjalmarEkdalEquiv]

/-- The odd number `2k + 1` corresponds to `(k, True)`. -/
@[simp]
theorem hjalmarEkdalEquiv_two_mul_add_one (k : ℕ) :
    hjalmarEkdalEquiv (2 * k + 1) = (k, True) := by
  simp [hjalmarEkdalEquiv]
  omega

/-- The *Hjalmar Ekdal topology* on `ℕ`: a set is open if, whenever it contains an even number
`2k`, it contains `2k + 1`. It is induced from `ℕ × Prop` by `hjalmarEkdalEquiv`. -/
@[instance_reducible]
noncomputable def hjalmarEkdalTopology : TopologicalSpace ℕ :=
  .induced hjalmarEkdalEquiv inferInstance

/-- A set is open in the Hjalmar Ekdal topology if and only if, whenever it contains an even
number `2k`, it contains `2k + 1`. -/
theorem isOpen_hjalmarEkdalTopology_iff {s : Set ℕ} :
    IsOpen[hjalmarEkdalTopology] s ↔ ∀ k, 2 * k ∈ s → 2 * k + 1 ∈ s := by
  rw [hjalmarEkdalTopology, isOpen_induced_iff]
  constructor
  · rintro ⟨t, ht, rfl⟩ k hk
    simpa using isOpen_prod_prop_iff.1 ht k (by simpa using hk)
  · intro h
    refine ⟨hjalmarEkdalEquiv.symm ⁻¹' s, isOpen_prod_prop_iff.2 fun k hk ↦ ?_, ?_⟩
    · have h1 : hjalmarEkdalEquiv.symm (k, False) = 2 * k := by
        rw [Equiv.symm_apply_eq, hjalmarEkdalEquiv_two_mul]
      have h2 : hjalmarEkdalEquiv.symm (k, True) = 2 * k + 1 := by
        rw [Equiv.symm_apply_eq, hjalmarEkdalEquiv_two_mul_add_one]
      simp only [mem_preimage, h1, h2] at hk ⊢
      exact h k hk
    · exact hjalmarEkdalEquiv.preimage_symm_preimage s

/-- The Hjalmar Ekdal topology on `ℕ` is homeomorphic to the product of the discrete space `ℕ`
with Sierpiński space. -/
theorem nonempty_homeomorph_hjalmarEkdalTopology :
    Nonempty (WithTopology ℕ hjalmarEkdalTopology ≃ₜ ℕ × Prop) :=
  ⟨homeomorphOfInduced hjalmarEkdalEquiv⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SouslinBranchSpace
section _Consolidated_003

/-!
# The branch space of a binary Souslin tree

For a binary Souslin tree `T` the *branch space* `T.Branch` consists of the maximal chains of the
initial-segment order on the nodes, with the topology generated by the sets
`T.cone t = {b | t ∈ b}`. It is a regular `T₁` (indeed zero-dimensional) space, hereditarily
Lindelöf, not separable, and has a point-countable base: every branch is countable, every open set
is a union of the cones of an antichain of nodes, and antichains are countable.

* `TopologyByExample.SuslinLine.BinarySouslinTree.Branch`: the space;
* `isTopologicalBasis_cone`, `countable_branch`, `instRegularSpace`, `instT1Space`,
  `instHereditarilyLindelofSpace`, `not_separableSpace`: its properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SuslinLine

namespace BinarySouslinTree

variable (T : BinarySouslinTree)

theorem prefix_antisymm {s t : T.Node} (h : T.Prefix s t) (h' : T.Prefix t s) : s = t := by
  refine Subtype.ext (funext fun a ↦ ?_)
  by_cases ha : a < T.height s
  · exact h.2 a ha
  · have hat : ¬ a < T.height t := fun hat ↦ ha (hat.trans_le h'.1)
    rw [T.zero s a (not_lt.1 ha), T.zero t a (not_lt.1 hat)]

theorem eq_of_prefix_of_height_le {s t : T.Node} (h : T.Prefix s t)
    (hh : T.height t ≤ T.height s) : s = t :=
  T.prefix_antisymm h ⟨hh, fun a ha ↦ (h.2 a (ha.trans_le hh)).symm⟩

theorem height_lt_of_prefix_of_ne {s t : T.Node} (h : T.Prefix s t) (hne : s ≠ t) :
    T.height s < T.height t :=
  lt_of_not_ge fun hh ↦ hne (T.eq_of_prefix_of_height_le h hh)

/-- Two initial segments of a node are comparable. -/
theorem prefix_comparable {s u t : T.Node} (hs : T.Prefix s t) (hu : T.Prefix u t) :
    T.Prefix s u ∨ T.Prefix u s := by
  rcases le_total (T.height s) (T.height u) with h | h
  · exact Or.inl ⟨h, fun a ha ↦ (hs.2 a ha).trans (hu.2 a (ha.trans_le h)).symm⟩
  · exact Or.inr ⟨h, fun a ha ↦ (hu.2 a ha).trans (hs.2 a (ha.trans_le h)).symm⟩

/-- The branches of a tree: maximal chains of the initial-segment order. -/
def Branch : Type := {b : Set T.Node // IsMaxChain T.Prefix b}

variable {T}

/-- A node comparable with every member of a maximal chain belongs to it. -/
theorem Branch.mem_of_comparable (b : T.Branch) {t : T.Node}
    (h : ∀ y ∈ b.val, T.Prefix y t ∨ T.Prefix t y) : t ∈ b.val := by
  have hc : IsChain T.Prefix (insert t b.val) :=
    b.property.1.insert fun y hy _ ↦ (h y hy).symm
  exact (b.property.2 hc (subset_insert _ _)) ▸ mem_insert _ _

/-- A maximal chain is closed downward. -/
theorem Branch.mem_of_prefix (b : T.Branch) {s t : T.Node} (hst : T.Prefix s t)
    (ht : t ∈ b.val) : s ∈ b.val := by
  refine b.mem_of_comparable fun y hy ↦ ?_
  by_cases hyt : y = t
  · exact Or.inr (hyt ▸ hst)
  rcases b.property.1 hy ht hyt with h | h
  · exact (T.prefix_comparable hst h).symm
  · exact Or.inr (T.prefix_trans hst h)

theorem Branch.nonempty (b : T.Branch) : b.val.Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  obtain ⟨t⟩ := (inferInstance : Nonempty T.Node)
  have := b.mem_of_comparable (t := t) fun y hy ↦ by simp [h] at hy
  simp [h] at this

/-- The basic open set of the branches through the node `t`. -/
def cone (T : BinarySouslinTree) (t : T.Node) : Set T.Branch := {b | t ∈ b.val}

theorem cone_subset_cone {s t : T.Node} (h : T.Prefix s t) : T.cone t ⊆ T.cone s :=
  fun b hb ↦ b.mem_of_prefix h hb

theorem disjoint_cone {s t : T.Node} (h : ¬ (T.Prefix s t ∨ T.Prefix t s)) :
    Disjoint (T.cone s) (T.cone t) := by
  refine disjoint_left.2 fun b hs ht ↦ h ?_
  by_cases hst : s = t
  · exact Or.inl (hst ▸ T.prefix_refl s)
  · exact b.property.1 hs ht hst

instance : TopologicalSpace T.Branch := generateFrom (range T.cone)

theorem isTopologicalBasis_cone : IsTopologicalBasis (range T.cone) := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨s, rfl⟩ _ ⟨u, rfl⟩ b ⟨hs, hu⟩
    by_cases hst : s = u
    · subst hst
      exact ⟨T.cone s, ⟨s, rfl⟩, hs, fun c hc ↦ ⟨hc, hc⟩⟩
    rcases b.property.1 hs hu hst with h | h
    · exact ⟨T.cone u, ⟨u, rfl⟩, hu, fun c hc ↦ ⟨cone_subset_cone h hc, hc⟩⟩
    · exact ⟨T.cone s, ⟨s, rfl⟩, hs, fun c hc ↦ ⟨hc, cone_subset_cone h hc⟩⟩
  · refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨t, ht⟩ := b.nonempty
    exact ⟨T.cone t, ⟨t, rfl⟩, ht⟩

theorem isOpen_cone (t : T.Node) : IsOpen (T.cone t) :=
  isTopologicalBasis_cone.isOpen ⟨t, rfl⟩

theorem isClosed_cone (t : T.Node) : IsClosed (T.cone t) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro b hb
  have : ∃ s ∈ b.val, ¬ (T.Prefix s t ∨ T.Prefix t s) := by
    by_contra h
    push Not at h
    exact hb (b.mem_of_comparable fun y hy ↦ h y hy)
  obtain ⟨s, hsb, hs⟩ := this
  exact ⟨T.cone s, (disjoint_cone hs).subset_compl_right, isOpen_cone s, hsb⟩

instance : RegularSpace T.Branch :=
  RegularSpace.of_hasBasis (fun b ↦ isTopologicalBasis_cone.nhds_hasBasis (a := b))
    fun _ _ ⟨⟨t, ht⟩, _⟩ ↦ ht ▸ isClosed_cone t

instance : T1Space T.Branch := by
  rw [t1Space_iff_exists_open]
  intro b c hbc
  have : ¬ b.val ⊆ c.val := fun h ↦ hbc (Subtype.ext (b.property.2 c.property.1 h))
  obtain ⟨t, htb, htc⟩ := not_subset.1 this
  exact ⟨T.cone t, isOpen_cone t, htb, htc⟩

theorem exists_branch (t : T.Node) : ∃ b : T.Branch, t ∈ b.val := by
  have hc : IsChain T.Prefix {s | T.Prefix s t} := by
    intro s hs u hu _
    exact T.prefix_comparable hs hu
  obtain ⟨M, hM, hsub⟩ := hc.exists_maxChain
  exact ⟨⟨M, hM⟩, hsub (T.prefix_refl t)⟩

/-- Every branch of a Souslin tree is countable. -/
theorem countable_branch (b : T.Branch) : b.val.Countable := by
  classical
  -- a successor of each node of the branch that is not on the branch
  let c : T.Node → T.Node := fun t ↦ if T.left t ∈ b.val then T.right t else T.left t
  have hc₁ : ∀ t, T.left t ∈ b.val → c t = T.right t := fun t h ↦ by simp [c, h]
  have hc₂ : ∀ t, T.left t ∉ b.val → c t = T.left t := fun t h ↦ by simp [c, h]
  have hc_prefix : ∀ t, T.Prefix t (c t) := fun t ↦ by
    by_cases h : T.left t ∈ b.val
    · rw [hc₁ t h]; exact T.prefix_right t
    · rw [hc₂ t h]; exact T.prefix_left t
  have hc_height : ∀ t, T.height (c t) = Order.succ (T.height t) := fun t ↦ by
    by_cases h : T.left t ∈ b.val
    · rw [hc₁ t h]; exact T.height_right t
    · rw [hc₂ t h]; exact T.height_left t
  have hc_notMem : ∀ t ∈ b.val, c t ∉ b.val := fun t _ ↦ by
    by_cases h : T.left t ∈ b.val
    · rw [hc₁ t h]
      intro hr
      have hne : T.left t ≠ T.right t := fun e ↦ by
        have := congrArg (fun u : T.Node ↦ u.val (T.height t)) e
        simp only [T.left_value, T.right_value] at this
        norm_num at this
      rcases b.property.1 h hr hne with hp | hp
      · exact hne (T.eq_of_prefix_of_height_le hp
          (by rw [T.height_left, T.height_right] : T.height (T.right t) ≤ T.height (T.left t)))
      · exact hne (T.eq_of_prefix_of_height_le hp
          (by rw [T.height_left, T.height_right] : T.height (T.left t) ≤ T.height (T.right t))).symm
    · rw [hc₂ t h]; exact h
  have hnp : ∀ t ∈ b.val, ∀ t' ∈ b.val, t ≠ t' → ¬ T.Prefix (c t) (c t') := by
    intro t ht t' ht' hne hp
    rcases b.property.1 ht ht' hne with h | h
    · have hlt := T.height_lt_of_prefix_of_ne h hne
      have hle : T.height (c t) ≤ T.height t' := by
        rw [hc_height]; exact Order.succ_le_of_lt hlt
      rcases T.prefix_comparable hp (hc_prefix t') with h₁ | h₁
      · exact hc_notMem t ht (b.mem_of_prefix h₁ ht')
      · exact hc_notMem t ht (T.eq_of_prefix_of_height_le h₁ hle ▸ ht')
    · have hlt := T.height_lt_of_prefix_of_ne h (Ne.symm hne)
      have := hp.1
      rw [hc_height, hc_height] at this
      exact absurd (Order.succ_le_succ_iff.1 this) (not_le.2 hlt)
  have hinj : InjOn c b.val := by
    intro t ht t' ht' e
    by_contra hne
    have h := congrArg T.height e
    rw [hc_height, hc_height] at h
    have h := Order.succ_injective h
    rcases b.property.1 ht ht' hne with hp | hp
    · exact (T.height_lt_of_prefix_of_ne hp hne).ne h
    · exact (T.height_lt_of_prefix_of_ne hp (Ne.symm hne)).ne h.symm
  refine countable_of_injective_of_countable_image hinj (T.antichains _ ?_)
  rintro _ ⟨t, ht, rfl⟩ _ ⟨t', ht', rfl⟩ hne
  exact hnp t ht t' ht' (fun e ↦ hne (by rw [e]))

/-- The cones form a point-countable base. -/
theorem countable_cone_mem (b : T.Branch) : {U ∈ range T.cone | b ∈ U}.Countable :=
  ((countable_branch b).image T.cone).mono (by
    rintro _ ⟨⟨t, rfl⟩, hb⟩
    exact ⟨t, hb, rfl⟩)

/-- The branch space of a Souslin tree is hereditarily Lindelöf. -/
instance : HereditarilyLindelofSpace T.Branch := by
  classical
  refine HereditarilyLindelofSpace.of_forall_isOpen fun O _ ↦ ?_
  refine isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_
  let A : Set T.Node := {t | ∃ i, T.cone t ⊆ U i}
  let Mn : Set T.Node := {m | m ∈ A ∧ ∀ s ∈ A, T.Prefix s m → s = m}
  have hMn : Mn.Countable := T.antichains _ fun s hs u hu hne hp ↦ hne (hu.2 s hs.1 hp)
  have hmin : ∀ t ∈ A, ∃ m ∈ Mn, T.Prefix m t := by
    intro t ht
    obtain ⟨_, ⟨m, ⟨hmA, hmt⟩, rfl⟩, hlt⟩ := (wellFounded_lt (α := OmegaOne)).has_min
      (T.height '' {s | s ∈ A ∧ T.Prefix s t}) ⟨_, t, ⟨ht, T.prefix_refl t⟩, rfl⟩
    refine ⟨m, ⟨hmA, fun s hs hsm ↦ ?_⟩, hmt⟩
    exact T.eq_of_prefix_of_height_le hsm
      (not_lt.1 (hlt _ ⟨s, ⟨hs, T.prefix_trans hsm hmt⟩, rfl⟩))
  rcases O.eq_empty_or_nonempty with rfl | ⟨b₀, hb₀⟩
  · exact ⟨∅, countable_empty, by simp⟩
  obtain ⟨i₀, -⟩ := mem_iUnion.1 (hcov hb₀)
  have : Nonempty ι := ⟨i₀⟩
  have hf : ∀ t ∈ A, ∃ i, T.cone t ⊆ U i := fun t ht ↦ ht
  choose! f hf using hf
  refine ⟨f '' Mn, hMn.image f, fun b hb ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hb)
  obtain ⟨_, ⟨t, rfl⟩, hbt, hti⟩ := isTopologicalBasis_cone.exists_subset_of_mem_open hi (hU i)
  obtain ⟨m, hm, hmt⟩ := hmin t ⟨i, hti⟩
  exact mem_biUnion ⟨m, hm, rfl⟩ (hf m hm.1 (cone_subset_cone hmt hbt))

/-- The branch space of a Souslin tree is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace T.Branch := by
  classical
  rintro ⟨⟨S, hSc, hSd⟩⟩
  obtain ⟨t₀⟩ := (inferInstance : Nonempty T.Node)
  let N : Set T.Node := insert t₀ (⋃ b ∈ S, b.val)
  have hN : N.Countable :=
    (hSc.biUnion fun b _ ↦ countable_branch b).insert t₀
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hN.image T.height)
  obtain ⟨δ', hδ'⟩ := exists_gt δ
  obtain ⟨t, hth, -⟩ := T.normal t₀ δ'
    (hδ ⟨t₀, mem_insert _ _, rfl⟩ |>.trans hδ'.le)
  obtain ⟨b, hbt, hbS⟩ := hSd.inter_open_nonempty (T.cone t) (isOpen_cone t) (by
    obtain ⟨b, hb⟩ := exists_branch t
    exact ⟨b, hb⟩)
  have := hδ ⟨t, mem_insert_of_mem _ (mem_biUnion hbS hbt), rfl⟩
  exact absurd (hth ▸ hδ') (not_lt.2 this)

end BinarySouslinTree

end TopologyByExample.SuslinLine

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ThreeColourGraph
section _Consolidated_004

/-!
# A graph with three cofinite vertex colours

The edges from vertex k end at k+1 and k+4. The vertices in any
one congruence class modulo three converge cofinitely to all their
own points and to a further common limit. Neighbourhoods also contain
all but finitely many edges and respect the incidence order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace ThreeColourGraph

/-- The points are the vertices, edges and a common limit. -/
inductive Space where
  /-- Vertex number k. -/
  | vertex (k : ℕ)
  /-- Edge of length one or four, starting at vertex k. -/
  | edge (k : ℕ) (b : Bool)
  /-- An extra point, incomparable with all vertices and edges. -/
  | limit
  deriving DecidableEq

open Space

instance : Countable Space :=
  Function.Surjective.countable (f := Sum.elim vertex
    (Option.elim · limit fun p : ℕ × Bool ↦ edge p.1 p.2)) (by
      rintro (k | ⟨k, b⟩ | _)
      · exact ⟨.inl k, rfl⟩
      · exact ⟨.inr (some (k, b)), rfl⟩
      exact ⟨.inr none, rfl⟩)

instance : Infinite Space :=
  Infinite.of_injective vertex (by simp [Function.Injective])

/-- The terminal vertex of an edge. -/
def target (k : ℕ) (b : Bool) := k + 1 + 3 * b.toNat

/-- Incidence lower sets. -/
def down : Space → Set Space
  | vertex k => {vertex k}
  | edge k b => {edge k b, vertex k, vertex (target k b)}
  | limit => {limit}

/-- The closed colour class, including its common limit. -/
def colour (i : Fin 3) : Set Space :=
  insert limit (range fun n : ℕ ↦ vertex (3 * n + i.val))

/-- Membership of a vertex in a closed colour. -/
theorem vertex_mem_colour {k : ℕ} {i : Fin 3} :
    vertex k ∈ colour i ↔ k % 3 = i.val := by
  simp only [colour, mem_insert_iff, reduceCtorEq, false_or, mem_range, vertex.injEq]
  constructor
  · rintro ⟨n, rfl⟩
    omega
  exact fun _ ↦ ⟨k / 3, by omega⟩

instance : TopologicalSpace Space where
  IsOpen U :=
    (U.Nonempty → ∀ b, ∀ᶠ k in atTop, edge k b ∈ U) ∧
    (∀ i : Fin 3, limit ∈ U ∨ (∃ n : ℕ, vertex (3 * n + i.val) ∈ U) →
      ∀ᶠ n in atTop, vertex (3 * n + i.val) ∈ U) ∧
    ∀ k b, vertex k ∈ U ∨ vertex (target k b) ∈ U → edge k b ∈ U
  isOpen_univ := ⟨by simp, by simp, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun h b ↦ (hu.1 h.left b).and (hv.1 h.right b), fun i h ↦ ?_, fun k b h ↦ ?_⟩
    · refine (hu.2.1 i ?_).and (hv.2.1 i ?_)
      · exact h.imp And.left (fun ⟨n, hn⟩ ↦ ⟨n, hn.1⟩)
      exact h.imp And.right (fun ⟨n, hn⟩ ↦ ⟨n, hn.2⟩)
    exact ⟨hu.2.2 k b (h.imp And.left And.left), hv.2.2 k b (h.imp And.right And.right)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨x, U, hU, hx⟩ b
      exact ((hs U hU).1 ⟨x, hx⟩ b).mono fun _ h ↦ mem_sUnion_of_mem h hU
    · rintro i (⟨U, hU, hx⟩ | ⟨n, U, hU, hx⟩)
      · exact ((hs U hU).2.1 i (.inl hx)).mono fun _ h ↦ mem_sUnion_of_mem h hU
      exact ((hs U hU).2.1 i (.inr ⟨n, hx⟩)).mono fun _ h ↦ mem_sUnion_of_mem h hU
    rintro k b (⟨U, hU, hx⟩ | ⟨U, hU, hx⟩)
    · exact mem_sUnion_of_mem ((hs U hU).2.2 k b (.inl hx)) hU
    exact mem_sUnion_of_mem ((hs U hU).2.2 k b (.inr hx)) hU

/-- The open sets respect incidence and the three cofinite convergence conditions. -/
theorem op {U : Set Space} : IsOpen U ↔
    (U.Nonempty → ∀ b, ∀ᶠ k in atTop, edge k b ∈ U) ∧
    (∀ i : Fin 3, limit ∈ U ∨ (∃ n : ℕ, vertex (3 * n + i.val) ∈ U) →
      ∀ᶠ n in atTop, vertex (3 * n + i.val) ∈ U) ∧
    ∀ k b, vertex k ∈ U ∨ vertex (target k b) ∈ U → edge k b ∈ U := Iff.rfl

/-- Each colour together with the common limit is closed. -/
theorem closed_colour (i : Fin 3) : IsClosed (colour i) := by
  have he (k b) : edge k b ∉ colour i := by simp [colour]
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ b ↦ Eventually.of_forall fun k ↦ he k b,
    fun j h ↦ ?_, fun k b _ ↦ he k b⟩)
  rcases h with hl | ⟨n, hn⟩
  · exact (hl (mem_insert _ _)).elim
  simp only [mem_compl_iff, vertex_mem_colour] at hn
  exact Eventually.of_forall fun _ ↦ fun h ↦ hn (by have := vertex_mem_colour.mp h; omega)

/-- An infinite closed trace on a colour forces inclusion of the whole colour. -/
theorem entire {C : Set Space} (hc : IsClosed C) {i : Fin 3}
    (hi : {k : ℕ | k % 3 = i.val ∧ vertex k ∈ C}.Infinite) : colour i ⊆ C := by
  intro z hz
  by_contra hn
  have h : limit ∈ Cᶜ ∨ ∃ n, vertex (3 * n + i.val) ∈ Cᶜ := by
    rcases hz with rfl | ⟨n, rfl⟩
    · exact .inl hn
    exact .inr ⟨n, hn⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((op.mp hc.isOpen_compl).2.1 i h)
  apply hi
  apply (finite_Iic (3 * N + 2)).subset
  rintro k ⟨hk, hx⟩
  by_contra he
  exact hN (k / 3) (by simp at he; omega) ((show k = 3 * (k / 3) + i.val by omega) ▸ hx)

/-- Every incidence lower set is closed. -/
theorem closed (x : Space) : IsClosed (down x) := by
  refine isOpen_compl_iff.mp (op.mpr ⟨fun _ b ↦ ?_, fun i _ ↦ ?_, ?_⟩)
  · cases x with
    | vertex k | limit => simp [down]
    | edge k a =>
      filter_upwards [eventually_gt_atTop k] with m hm
      simp [down, hm.ne']
  · cases x with
    | limit => simp [down]
    | vertex k =>
      filter_upwards [eventually_gt_atTop k] with m hm
      simp [down]; omega
    | edge k b =>
      filter_upwards [eventually_gt_atTop (target k b)] with m hm
      unfold target at hm
      simp only [mem_compl_iff, down, mem_insert_iff, mem_singleton_iff, vertex.injEq,
        reduceCtorEq, false_or, target]
      omega
  intro k b h
  cases x with
  | limit => simp [down]
  | vertex m => simp [down]
  | edge m c =>
    by_contra hn
    obtain ⟨rfl, rfl⟩ : k = m ∧ b = c := by simpa [down] using hn
    simp [down] at h

/-- The closure of a singleton is its incidence lower set. -/
theorem closure_singleton (x : Space) : closure {x} = down x := by
  apply Subset.antisymm
  · exact closure_minimal (singleton_subset_iff.mpr (by cases x <;> simp [down])) (closed x)
  intro y hy
  refine mem_closure_iff.mpr fun U hu hy' ↦ ⟨x, ?_, rfl⟩
  cases x with
  | vertex k | limit => rwa [← show y = _ from hy]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl
    · exact hy'
    · exact (op.mp hu).2.2 k b (.inl hy')
    exact (op.mp hu).2.2 k b (.inr hy')

/-- Specialisation is precisely incidence. -/
theorem spec {x y : Space} : y ⤳ x ↔ x ∈ down y := by
  rw [specializes_iff_mem_closure, closure_singleton]

/-- Continuous self-maps respect incidence. -/
theorem monotone {f : Space → Space} (hf : Continuous f) {x y : Space}
    (h : x ∈ down y) : f x ∈ down (f y) :=
  spec.mp ((spec.mpr h).map hf)


private theorem finite_edges {C : Set Space} (hc : IsClosed C) (hne : C ≠ univ)
    (b : Bool) : {k | edge k b ∈ C}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((op.mp hc.isOpen_compl).1
    (nonempty_compl.mpr hne) b)
  exact (finite_Iio N).subset fun k hk ↦ lt_of_not_ge fun he ↦ hN k he hk

private theorem finite_exception {C : Set Space} (hc : IsClosed C) (hne : C ≠ univ) :
    (C \ ⋃ i : {i : Fin 3 // colour i ⊆ C}, colour i.val).Finite := by
  let T := C \ ⋃ i : {i : Fin 3 // colour i ⊆ C}, colour i.val
  have he (b : Bool) : {x ∈ T | ∃ k, x = edge k b}.Finite := by
    apply ((finite_edges hc hne b).image (fun k ↦ edge k b)).subset
    rintro _ ⟨h, k, rfl⟩
    exact ⟨k, h.1, rfl⟩
  have hv (i : Fin 3) : {k : ℕ | k % 3 = i.val ∧ vertex k ∈ T}.Finite := by
    by_contra h
    have hall := entire hc (i := i) (Set.Infinite.mono
      (show {k : ℕ | k % 3 = i.val ∧ vertex k ∈ T} ⊆ {k | k % 3 = i.val ∧ vertex k ∈ C}
        from fun _ hh ↦ ⟨hh.1, hh.2.1⟩) h)
    obtain ⟨k, hk, hk'⟩ := Set.Infinite.nonempty h
    exact hk'.2 (mem_iUnion.mpr ⟨⟨i, hall⟩, vertex_mem_colour.mpr hk⟩)
  apply ((finite_singleton limit).union ((finite_iUnion he).union
    (finite_iUnion fun i ↦ (hv i).image vertex))).subset
  rintro (k | ⟨k, b⟩ | _) h
  · exact .inr (.inr (mem_iUnion.mpr ⟨⟨k % 3, by omega⟩, k, ⟨rfl, h⟩, rfl⟩))
  · exact .inr (.inl (mem_iUnion.mpr ⟨b, h, k, rfl⟩))
  exact .inl rfl

private def decode : Option (Set (Fin 3) × Finset Space) → Set Space
  | none => univ
  | some (I, S) => (S : Set Space) ∪ ⋃ i : I, colour i.val

/-- A proper closed set is a union of whole colours and a finite set. -/
theorem closed_form {C : Set Space} (hc : IsClosed C) (hne : C ≠ univ) :
    ∃ (I : Set (Fin 3)) (S : Finset Space), C = (S : Set Space) ∪ ⋃ i : I, colour i.val := by
  classical
  refine ⟨{i | colour i ⊆ C}, (finite_exception hc hne).toFinset, ?_⟩
  rw [Set.Finite.coe_toFinset]
  exact (sdiff_union_of_subset (show (⋃ i : {i : Fin 3 // colour i ⊆ C}, colour i.val) ⊆ C
    from iUnion_subset fun i ↦ i.property)).symm

instance : Countable (Opens Space) := by
  have hs (U : Opens Space) : ∃ d, decode d = (U : Set Space)ᶜ := by
    by_cases h : (U : Set Space)ᶜ = univ
    · exact ⟨none, h.symm⟩
    obtain ⟨I, S, he⟩ := closed_form U.isOpen.isClosed_compl h
    exact ⟨some (I, S), he.symm⟩
  choose d hd using hs
  exact Function.Injective.countable (f := d) fun U V he ↦
    SetLike.coe_injective (compl_injective ((hd U).symm.trans ((congrArg decode he).trans (hd V))))

end ThreeColourGraph

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ThreeColourMaps
section _Consolidated_005

/-!
# Continuous self-maps of the three-colour graph

Cofinite convergence gives an eventual output type on each residue class.
The short and long edges force these types to be different, all vertices,
and in the original cyclic order. The index distances then force a shift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThreeColourGraph

open Space

private def ht : Space → ℕ
  | vertex k | edge k _ => k
  | limit => 0

private def lab : Space → ℕ
  | vertex k => k % 3
  | edge _ _ => 3
  | limit => 4

private def linked (x y : Space) := ∃ z, x ∈ down z ∧ y ∈ down z

private theorem limits {x : Space} (h : linked limit x) : x = limit := by
  obtain ⟨z, hz, hx⟩ := h
  cases z <;> simp_all [down]

private theorem bounds {x y : Space} (h : x ∈ down y) :
    ht y ≤ ht x ∧ ht x ≤ ht y + 4 := by
  cases y with
  | vertex k => simp [down] at h; simp [h]
  | limit => simp [down] at h; simp [h]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl <;> cases b <;> simp [ht, target]; omega

private theorem same_label {x y : Space} (h : linked x y) (e : lab x = lab y) : x = y := by
  obtain ⟨z, hx, hy⟩ := h
  cases z with
  | vertex k => simp_all [down]
  | limit => simp_all [down]
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at hx hy
    rcases hx with rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl <;>
      first | rfl | (cases b <;> simp [lab, target] at e <;> omega)

private theorem below_edge {x : Space} {k : ℕ} {b : Bool} (h : edge k b ∈ down x) :
    x = edge k b := by
  cases x <;> simp_all [down, eq_comm, and_comm]

private theorem edge_of_vertices {x : Space} {m n : ℕ} (hm : vertex m ∈ down x)
    (hn : vertex n ∈ down x) (he : m < n) : ∃ b, x = edge m b ∧ target m b = n := by
  cases x with
  | vertex k => simp [down] at hm hn; omega
  | limit => simp [down] at hm
  | edge k b =>
    simp only [down, mem_insert_iff, mem_singleton_iff, vertex.injEq, false_or,
      reduceCtorEq] at hm hn
    exact ⟨b, by simp only [edge.injEq, and_true]; unfold target at *; omega⟩

private theorem unique_edge {x y : Space} {a b : ℕ} (h : a ≠ b)
    (hxa : vertex a ∈ down x) (hxb : vertex b ∈ down x)
    (hya : vertex a ∈ down y) (hyb : vertex b ∈ down y) : x = y := by
  have aux {m n : ℕ} (h : m < n) {x y : Space}
      (hx : vertex m ∈ down x) (hx' : vertex n ∈ down x)
      (hy : vertex m ∈ down y) (hy' : vertex n ∈ down y) : x = y := by
    obtain ⟨u, rfl, hu⟩ := edge_of_vertices hx hx' h
    obtain ⟨v, rfl, hv⟩ := edge_of_vertices hy hy' h
    cases u <;> cases v <;> simp_all [target]
  rcases lt_or_gt_of_ne h with h|h
  · exact aux h hxa hxb hya hyb
  exact aux h hxb hxa hyb hya

variable (f : C(Space, Space))

private theorem incident (k : ℕ) (b : Bool) :
    f (vertex k) ∈ down (f (edge k b)) ∧
      f (vertex (target k b)) ∈ down (f (edge k b)) :=
  ⟨monotone f.continuous (by simp [down]), monotone f.continuous (by simp [down])⟩

private theorem short (k : ℕ) : linked (f (vertex k)) (f (vertex (k + 1))) := by
  exact ⟨_, incident f k false⟩

private theorem long (k : ℕ) : linked (f (vertex k)) (f (vertex (k + 4))) := by
  exact ⟨_, incident f k true⟩

private theorem bounded (M : ℕ) (h : ∀ k, ht (f (vertex k)) ≤ M) : (range f).Finite := by
  let T := Iic M
  let B := (vertex '' T) ∪ (fun p : ℕ × Bool ↦ edge p.1 p.2) '' (T ×ˢ univ)
  have hb : B.Finite := ((finite_Iic _).image _).union
    (((finite_Iic _).prod (finite_univ (α := Bool))).image _)
  have aux (x : Space) (hx : ht x ≤ M) : x ∈ insert limit B := by
    cases x with
    | vertex k => exact Or.inr (Or.inl (mem_image_of_mem _ hx))
    | edge k b => exact Or.inr (Or.inr ⟨(k, b), ⟨hx, trivial⟩, rfl⟩)
    | limit => exact Or.inl rfl
  apply ((hb.insert limit).insert (f limit)).subset
  apply range_subset_iff.mpr
  rintro (k|⟨k, b⟩|_)
  · exact Or.inr (aux _ (h k))
  · exact Or.inr (aux _ ((bounds (incident f k b).1).1.trans (h k)))
  exact Or.inl rfl

private theorem no_constant (hf : (range f).Infinite) (a : ℕ)
    (hc : ∀ k, a ≤ k → k % 3 = a % 3 → f (vertex k) = f (vertex (k + 3))) : False := by
  obtain ⟨M, hM⟩ := ((finite_Iic (a + 2)).image fun k ↦ ht (f (vertex k))).bddAbove
  apply hf
  apply bounded f (M + 8)
  have he (n : ℕ) : f (vertex (a + 3 * n)) = f (vertex a) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [show a + 3 * (n + 1) = a + 3 * n + 3 by omega, ← hc (a + 3 * n) (by omega) (by omega), ih]
  have next (k : ℕ) : ht (f (vertex (k + 1))) ≤ ht (f (vertex k)) + 4 := by
    obtain ⟨z, hz, hz'⟩ := short f k
    have := bounds hz
    have := bounds hz'
    omega
  intro k
  by_cases hak : k < a
  · exact (hM (mem_image_of_mem _ (show k ∈ Iic (a + 2) by simp; omega))).trans (by omega)
  let m := a + 3 * ((k - a) / 3)
  have hm : ht (f (vertex m)) ≤ M := by
    rw [show f (vertex m) = f (vertex a) from he _]
    exact hM (mem_image_of_mem _ (by simp))
  have e : k = m ∨ k = m + 1 ∨ k = m + 1+1 := by unfold m; omega
  have := next m
  have := next (m + 1)
  rcases e with e|e|e <;> rw [e] <;> omega

private theorem not_limit (hf : (range f).Infinite) (a : ℕ) : f (vertex a) ≠ limit := by
  intro h
  have aux (k : ℕ) (hk : a ≤ k) : f (vertex k) = limit := by
    induction k, hk using Nat.le_induction with
    | base => exact h
    | succ k _ ih => exact limits (ih ▸ short f k)
  exact no_constant f hf a fun k h _ ↦ (aux k h).trans (aux (k + 3) (by omega)).symm

private theorem eventual_colour :
    ∃ N, ∀ k ≥ N, ∀ i : Fin 3, f (vertex k) ∈ colour i →
      f limit ∈ colour i ∧ ∀ m, m % 3 = k % 3 → f (vertex m) ∈ colour i := by
  classical
  have aux (i : Fin 3) : ∀ᶠ k : ℕ in atTop, f (vertex k) ∈ colour i →
      f limit ∈ colour i ∧ ∀ m, m % 3 = k % 3 → f (vertex m) ∈ colour i := by
    by_cases h : f ⁻¹' colour i = univ
    · have H (x : Space) : f x ∈ colour i := by rw [← mem_preimage, h]; trivial
      exact Eventually.of_forall fun _ _ ↦ ⟨H _, fun _ _ ↦ H _⟩
    obtain ⟨I, S, he⟩ := closed_form ((closed_colour i).preimage f.continuous) h
    filter_upwards [eventually_gt_atTop (S.sup ht)] with k hk hki
    have hm : vertex k ∈ f ⁻¹' colour i := hki
    rw [he] at hm
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hm.resolve_left fun h ↦
      hk.not_ge (Finset.le_sup (f := ht) h))
    refine ⟨?_, fun m hmk ↦ ?_⟩
    · change limit ∈ f ⁻¹' colour i
      rw [he]
      exact Or.inr (mem_iUnion.mpr ⟨j, Or.inl rfl⟩)
    change vertex m ∈ f ⁻¹' colour i
    rw [he]
    exact Or.inr (mem_iUnion.mpr ⟨j, vertex_mem_colour.mpr
      (hmk.trans (vertex_mem_colour.mp hj))⟩)
  exact eventually_atTop.mp (eventually_all.mpr aux)

private theorem transfer {p q : Space} (hp : p ≠ limit) (hq : q ≠ limit)
    (h : ∀ i, p ∈ colour i ↔ q ∈ colour i) : lab p = lab q := by
  have eq (x : Space) (hx : x ≠ limit) (i : Fin 3) : x ∈ colour i ↔ lab x = i.val := by
    cases x with
    | vertex k => exact vertex_mem_colour
    | edge k b => simp [colour, lab]; omega
    | limit => contradiction
  have lo (x : Space) (hx : x ≠ limit) : lab x ≤ 3 := by
    cases x <;> simp_all [lab]; omega
  have h₁ := (eq p hp 0).symm.trans ((h 0).trans (eq q hq 0))
  have h₂ := (eq p hp 1).symm.trans ((h 1).trans (eq q hq 1))
  have h₃ := (eq p hp 2).symm.trans ((h 2).trans (eq q hq 2))
  simp only [Fin.val_zero, Fin.val_one] at h₁ h₂ h₃
  have := lo p hp
  have := lo q hq
  omega

private theorem inside {a b : Space} (h : linked a b) (he : lab a = 3) : b ∈ down a := by
  obtain ⟨z, ha, hb⟩ := h
  cases a with
  | vertex k => simp [lab] at he; omega
  | limit => contradiction
  | edge k c => exact below_edge ha ▸ hb

private theorem is_vertex {x : Space} (hx : x ≠ limit) (he : lab x ≠ 3) :
    ∃ k, x = vertex k := by
  cases x with
  | vertex k => exact ⟨k, rfl⟩
  | edge k b => contradiction
  | limit => contradiction

private theorem permutation (hf : (range f).Infinite) :
    (∀ k, f (vertex k) = vertex (ht (f (vertex k)))) ∧
    (∀ k m, lab (f (vertex k)) = lab (f (vertex m)) ↔ k % 3 = m % 3) ∧ f limit = limit := by
  obtain ⟨N, hN⟩ := eventual_colour f
  let a (k) := f (vertex k)
  let l (k) := lab (a k)
  have per (k m) (hk : N ≤ k) (hm : N ≤ m) (he : k % 3 = m % 3) : l k = l m :=
    transfer (not_limit f hf k) (not_limit f hf m) fun i ↦
      ⟨fun h ↦ (hN k hk i h).2 m he.symm, fun h ↦ (hN m hm i h).2 k he⟩
  have adj (k) (hk : N ≤ k) : l k ≠ l (k + 1) := by
    intro e
    apply no_constant f hf k
    intro j hj hjk
    exact (same_label (long f j) ((per j k (by omega) hk hjk).trans
      (e.trans (per (k + 1) (j + 4) (by omega) (by omega) (by omega))))).trans
      (same_label (short f (j + 3)) ((per (j + 3) k (by omega) hk (by omega)).trans
        (e.trans (per (k + 1) (j + 4) (by omega) (by omega) (by omega))))).symm
  have inj (k m) (hk : N ≤ k) (hm : N ≤ m) (he : l k = l m) : k % 3 = m % 3 := by
    by_contra hn
    have e : (k + 1) % 3 = m % 3 ∨ (m + 1) % 3 = k % 3 := by omega
    rcases e with e | e
    · exact adj k hk (he.trans (per m (k + 1) hm (by omega) e.symm))
    exact adj m hm (he.symm.trans (per k (m + 1) hk (by omega) e.symm))
  have vert (k) (hk : N < k) : ∃ t, a k = vertex t := by
    apply is_vertex (not_limit f hf k)
    intro e
    apply no_constant f hf k
    intro j hj hjk
    have h₁ : l j = 3 := (per j k (by omega) hk.le hjk).trans e
    have h₂ : l (j + 3) = 3 := (per (j + 3) k (by omega) hk.le (by omega)).trans e
    obtain ⟨p, hp⟩ := is_vertex (not_limit f hf (j - 1))
      (fun h ↦ adj (j - 1) (by omega) (h.trans (by rw [Nat.sub_add_cancel (by omega), h₁])))
    obtain ⟨q, hq⟩ := is_vertex (not_limit f hf (j + 4))
      (fun h ↦ adj (j + 3) (by omega) (h₂.trans h.symm))
    have hpq : p ≠ q := by
      rintro rfl
      have hh := inj (j - 1) (j + 4) (by omega) (by omega) (by unfold l a; rw [hp, hq])
      omega
    apply unique_edge hpq
    · rw [← hp]
      obtain ⟨z, hz, hz'⟩ := short f (j - 1)
      rw [Nat.sub_add_cancel (by omega)] at hz'
      exact inside ⟨z, hz', hz⟩ h₁
    · rw [← hq]
      exact inside (long f j) h₁
    · rw [← hp]
      obtain ⟨z, hz, hz'⟩ := long f (j - 1)
      rw [show j - 1+4 = j + 3 by omega] at hz'
      exact inside ⟨z, hz', hz⟩ h₂
    · rw [← hq]
      exact inside (short f (j + 3)) h₂
  let r (k : ℕ) := k + 3 * (N+1)
  have large (k) : N < r k := by unfold r; omega
  have congr (k) : k % 3 = r k % 3 := by unfold r; omega
  have same (k) : l (r k) = l k ∧ l k < 3 ∧ f limit ∈ colour ⟨l k % 3, by omega⟩ := by
    obtain ⟨p, hp⟩ := vert (r k) (large k)
    have hl : l (r k) = p % 3 := by unfold l; rw [hp]; rfl
    let i : Fin 3 := ⟨p % 3, by omega⟩
    have hh : a (r k) ∈ colour i := by rw [hp]; exact vertex_mem_colour.mpr rfl
    obtain ⟨h₁, h₂⟩ := hN _ (large k).le _ hh
    have hx : l k = p % 3 := by
      have h := h₂ k (congr k)
      have hn := not_limit f hf k
      unfold l a
      cases e : f (vertex k) with
      | limit => contradiction
      | vertex m => rw [e] at h; exact vertex_mem_colour.mp h
      | edge m b => simp [e, colour] at h
    refine ⟨hl.trans hx.symm, by omega, ?_⟩
    have hei : (⟨l k % 3, by omega⟩ : Fin 3) = i := Fin.ext (by simp [i, hx])
    rwa [hei]
  have lab_inj (k m) : l k = l m ↔ k % 3 = m % 3 := by
    rw [← (same k).1, ← (same m).1]
    exact ⟨fun h ↦ (congr k).trans ((inj _ _ (large k).le (large m).le h).trans (congr m).symm),
      fun h ↦ per _ _ (large k).le (large m).le ((congr k).symm.trans (h.trans (congr m)))⟩
  refine ⟨fun k ↦ ?_, lab_inj, ?_⟩
  · obtain ⟨p, hp⟩ := is_vertex (not_limit f hf k) (same k).2.1.ne
    rw [hp]
    rfl
  have hx := (same 0).2.2
  have hy := (same 1).2.2
  cases e : f limit with
  | limit => rfl
  | edge m b => simp [e, colour] at hx
  | vertex m =>
    rw [e, vertex_mem_colour] at hx hy
    have h : l 0 ≠ l 1 := mt (lab_inj _ _).mp (by decide)
    have := (same 0).2.1
    have := (same 1).2.1
    dsimp at hx hy
    omega

private theorem step_size {m n : ℕ} (h : linked (vertex m) (vertex n)) (hne : m ≠ n) :
    m + 1 = n ∨ m + 4 = n ∨ n + 1 = m ∨ n + 4 = m := by
  obtain ⟨x, hx, hy⟩ := h
  rcases lt_or_gt_of_ne hne with h|h
  · obtain ⟨b, _, hb⟩ := edge_of_vertices hx hy h
    cases b <;> simp [target] at hb <;> omega
  obtain ⟨b, _, hb⟩ := edge_of_vertices hy hx h
  cases b <;> simp [target] at hb <;> omega

private theorem index_shift (g : ℕ → ℕ)
    (h₁ : ∀ k, g k + 1 = g (k + 1) ∨ g k + 4 = g (k + 1) ∨
      g (k + 1) + 1 = g k ∨ g (k + 1) + 4 = g k)
    (h₂ : ∀ k, g k % 3 ≠ g (k + 2) % 3) (h₄ : ∀ k, g (k + 4) ≤ g k + 4) :
    ∀ k, g k = g 0 + k := by
  have inc (k : ℕ) : g k < g (k + 1) := by
    by_contra! hn
    have dec (j : ℕ) (hj : k ≤ j) : g (j + 1) < g j := by
      induction j, hj using Nat.le_induction with
      | base => have := h₁ k; omega
      | succ j _ ih =>
        have := h₁ j
        have := h₁ (j + 1)
        have : g j % 3 ≠ g (j + 1+1) % 3 := h₂ j
        omega
    have bound (j : ℕ) (hj : k ≤ j) : g j + j ≤ g k + k := by
      induction j, hj using Nat.le_induction with
      | base => exact le_rfl
      | succ j hj ih => have := dec j hj; omega
    have := bound (g k + k + 1) (by omega)
    omega
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    have := inc k
    have : g (k + 1) < g (k + 2) := inc (k + 1)
    have : g (k + 2) < g (k + 3) := inc (k + 2)
    have : g (k + 3) < g (k + 4) := inc (k + 3)
    have := h₄ k
    omega

/-- An infinite-image self-map shifts the graph by a fixed nonnegative
integer and fixes the additional point. -/
theorem infinite_image (hf : (range f).Infinite) :
    ∃ d : ℕ, (∀ k, f (vertex k) = vertex (d + k)) ∧
      (∀ k b, f (edge k b) = edge (d + k) b) ∧ f limit = limit := by
  obtain ⟨hv, hl, hw⟩ := permutation f hf
  let g (k) := ht (f (vertex k))
  have he (k) : f (vertex k) = vertex (g k) := hv k
  have diff (k m) (h : k % 3 ≠ m % 3) : g k % 3 ≠ g m % 3 := by
    have hh := mt (hl k m).mp h
    rw [he k, he m] at hh
    exact hh
  have shift := index_shift g (fun k ↦ by
    have h := short f k
    rw [he k, he (k + 1)] at h
    exact step_size h (fun e ↦ diff k (k + 1) (by omega) (by rw [e])))
    (fun k ↦ diff k (k + 2) (by omega)) (fun k ↦ by
      obtain ⟨z, hz, hz'⟩ := long f k
      exact (bounds hz').2.trans (Nat.add_le_add_right (bounds hz).1 _))
  have v (k) : f (vertex k) = vertex (g 0 + k) := by rw [he k, shift k]
  refine ⟨g 0, v, fun k b ↦ ?_, hw⟩
  obtain ⟨ha, hb⟩ := incident f k b
  rw [v] at ha hb
  refine unique_edge (by unfold target; omega) ha hb (by simp [down]) ?_
  have e : g 0 + target k b = target (g 0 + k) b := by unfold target; omega
  rw [e]
  simp [down]

private abbrev Code := ℕ ⊕ (Σ S : Finset Space, S → Opens Space)

private def Fits : Code → Prop
  | .inl d => (∀ k, f (vertex k) = vertex (d + k)) ∧
      (∀ k b, f (edge k b) = edge (d + k) b) ∧ f limit = limit
  | .inr ⟨S, U⟩ => (∀ x, f x ∈ S) ∧
      ∀ s : S, (U s).carrier = (f ⁻¹' down s.val)ᶜ

private theorem code : ∃ c, Fits f c := by
  classical
  by_cases h : (range f).Finite
  · let U (s : h.toFinset) : Opens Space :=
      ⟨_, ((closed s.val).preimage f.continuous).isOpen_compl⟩
    exact ⟨.inr ⟨h.toFinset, U⟩, fun x ↦ h.mem_toFinset.mpr (mem_range_self _), fun _ ↦ rfl⟩
  obtain ⟨d, hd⟩ := infinite_image f h
  exact ⟨.inl d, hd⟩

private theorem unique (g : C(Space, Space)) (c : Code) (hf : Fits f c)
    (hg : Fits g c) : f = g := by
  ext x
  rcases c with d|⟨S, U⟩
  · cases x with
    | vertex k => exact (hf.1 k).trans (hg.1 k).symm
    | edge k b => exact (hf.2.1 k b).trans (hg.2.1 k b).symm
    | limit => exact hf.2.2.trans hg.2.2.symm
  have h (s : S) : f x ∈ down s.val ↔ g x ∈ down s.val :=
    Set.ext_iff.mp (compl_injective ((hf.2 s).symm.trans (hg.2 s))) x
  have ha : g x ∈ down (f x) := (h ⟨f x, hf.1 x⟩).mp (spec.mp (specializes_refl _))
  have hb : f x ∈ down (g x) := (h ⟨g x, hg.1 x⟩).mpr (spec.mp (specializes_refl _))
  cases e : f x <;> cases e' : g x <;> simp_all [down]

/-- The graph has only countably many continuous self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  choose c hc using code
  refine ⟨Function.Injective.countable (f := c) fun f g he ↦ unique f g (c f) (hc f) ?_⟩
  rw [he]
  exact hc g

end TopologyByExample.ThreeColourGraph

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.TwoLimitLattice
section _Consolidated_006

/-!
# A lattice with two limit points

In this file we define `TopologyByExample.TwoLimitLattice`: the lattice points `pt m n`,
`m n : ℕ`, together with two further points, the *column limit* `lim false` and the *row limit*
`lim true`. Every lattice point is isolated; a neighbourhood of the column limit contains every
lattice point of all columns from some index on, and a neighbourhood of the row limit every lattice
point of all rows from some index on.

The space is countable, with countable neighbourhood bases, so it is second countable. Points are
closed, so it is T₁. It is compact: the lattice points on or below the diagonal converge to the
column limit, those above it to the row limit. The two limits are closed points with no disjoint
neighbourhoods (a tail of columns meets a tail of rows), so the space is not normal, and the
diagonal `pt n n` converges to both limits. It is scattered, and semiregular: the basic
neighbourhood of a limit made of the columns (or rows) from index `N + 1` on is regular open.

## Main definitions

* `TopologyByExample.TwoLimitLattice`: the space.
* `TopologyByExample.TwoLimitLattice.coord`: the column (`false`) or row (`true`) index of a
  lattice point.
* `TopologyByExample.TwoLimitLattice.limNhd`: the basic neighbourhoods of the limits.

## Main statements

* `TopologyByExample.TwoLimitLattice.isOpen_iff`,
  `TopologyByExample.TwoLimitLattice.hasBasis_nhds_lim`: open sets and neighbourhoods.
* `TopologyByExample.TwoLimitLattice.t1Space`, `TopologyByExample.TwoLimitLattice.compactSpace`,
  `TopologyByExample.TwoLimitLattice.secondCountableTopology`,
  `TopologyByExample.TwoLimitLattice.scatteredSpace`,
  `TopologyByExample.TwoLimitLattice.semiregularSpace`: the space is T₁, compact, second countable,
  scattered and semiregular.
* `TopologyByExample.TwoLimitLattice.nonempty_inter`: neighbourhoods of the two limits meet.
* `TopologyByExample.TwoLimitLattice.not_normalSpace`: the space is not normal.
* `TopologyByExample.TwoLimitLattice.tendsto_diag`: the diagonal converges to both limits.

## Tags

lattice, two limits, T₁, not Hausdorff, not normal, compact, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The points of the lattice with two limit points: the lattice points and two limits. -/
inductive TwoLimitLattice : Type
  /-- The lattice point in column `m` and row `n`. -/
  | pt (m n : ℕ)
  /-- The two limits: `lim false` for the columns, `lim true` for the rows. -/
  | lim (i : Bool)
  deriving DecidableEq

namespace TwoLimitLattice

/-- An encoding of the points, used to show that there are countably many. -/
def encode : TwoLimitLattice → (ℕ × ℕ) ⊕ Bool
  | pt m n => .inl (m, n)
  | lim i => .inr i

/-- The encoding of the points is injective. -/
theorem encode_injective : Function.Injective encode := by
  rintro (_ | _) (_ | _) h <;> simp_all [encode]

/-- The space is countable. -/
instance instCountable : Countable TwoLimitLattice := encode_injective.countable

/-- The space has a point. -/
instance : Inhabited TwoLimitLattice := ⟨lim false⟩

/-- No lattice point is a limit. -/
@[simp] theorem pt_ne_lim (m n : ℕ) (i : Bool) : pt m n ≠ lim i := nofun

/-- No limit is a lattice point. -/
@[simp] theorem lim_ne_pt (m n : ℕ) (i : Bool) : lim i ≠ pt m n := nofun

/-- The index of a lattice point that the limit `lim i` looks at: its column for `i = false`, its
row for `i = true`. -/
def coord : Bool → ℕ → ℕ → ℕ
  | false, m, _ => m
  | true, _, n => n

/-- The coordinate for the column limit is the column. -/
@[simp] theorem coord_false (m n : ℕ) : coord false m n = m := rfl

/-- The coordinate for the row limit is the row. -/
@[simp] theorem coord_true (m n : ℕ) : coord true m n = n := rfl

/-- A set is open if, whenever it contains a limit, it contains every lattice point whose
coordinate for that limit is large. -/
instance instTopologicalSpace : TopologicalSpace TwoLimitLattice where
  IsOpen U := ∀ i, lim i ∈ U → ∃ N, ∀ m n, N ≤ coord i m n → pt m n ∈ U
  isOpen_univ := by simp
  isOpen_inter s t hs ht i hi := by
    obtain ⟨N, hN⟩ := hs i hi.1
    obtain ⟨M, hM⟩ := ht i hi.2
    exact ⟨max N M, fun m n h ↦ ⟨hN m n (le_of_max_le_left h), hM m n (le_of_max_le_right h)⟩⟩
  isOpen_sUnion S hS i := fun ⟨t, ht, hi⟩ ↦
    let ⟨N, hN⟩ := hS t ht i hi
    ⟨N, fun m n h ↦ ⟨t, ht, hN m n h⟩⟩

/-- The open sets of the space, by definition. -/
theorem isOpen_iff {U : Set TwoLimitLattice} :
    IsOpen U ↔ ∀ i, lim i ∈ U → ∃ N, ∀ m n, N ≤ coord i m n → pt m n ∈ U :=
  Iff.rfl

/-- The basic neighbourhood of `lim i`: the limit together with the lattice points whose
coordinate for `i` is at least `N`. -/
def limNhd (i : Bool) (N : ℕ) : Set TwoLimitLattice :=
  {x | match x with
    | pt m n => N ≤ coord i m n
    | lim j => j = i}

/-- The lattice points in `limNhd i N` are those whose coordinate for `i` is at least `N`. -/
@[simp] theorem pt_mem_limNhd {i : Bool} {N m n : ℕ} : pt m n ∈ limNhd i N ↔ N ≤ coord i m n :=
  Iff.rfl

/-- The only limit in `limNhd i N` is `lim i`. -/
@[simp] theorem lim_mem_limNhd {i j : Bool} {N : ℕ} : lim j ∈ limNhd i N ↔ j = i := Iff.rfl

/-- The basic neighbourhoods of the limits are open. -/
theorem isOpen_limNhd (i : Bool) (N : ℕ) : IsOpen (limNhd i N) := by
  intro j hj
  rw [lim_mem_limNhd] at hj
  subst hj
  exact ⟨N, fun _ _ h ↦ h⟩

/-- The basic neighbourhoods of `lim i` form a base of its neighbourhoods. -/
theorem hasBasis_nhds_lim (i : Bool) : (𝓝 (lim i)).HasBasis (fun _ ↦ True) (limNhd i) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨N, _, hN⟩ ↦
    mem_of_superset ((isOpen_limNhd i N).mem_nhds rfl) hN⟩⟩
  obtain ⟨U, hUt, hU, hiU⟩ := mem_nhds_iff.1 ht
  obtain ⟨N, hN⟩ := hU i hiU
  refine ⟨N, trivial, fun x hx ↦ hUt ?_⟩
  cases x with
  | pt m n => exact hN m n hx
  | lim j => exact (show j = i from hx) ▸ hiU

/-- The lattice points are isolated. -/
theorem isOpen_singleton_pt (m n : ℕ) : IsOpen ({pt m n} : Set TwoLimitLattice) := by
  rintro i ⟨⟩

/-- The neighbourhoods of a lattice point are the sets containing it. -/
theorem nhds_pt (m n : ℕ) : 𝓝 (pt m n) = pure (pt m n) :=
  isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_pt m n)

/-- The space is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology TwoLimitLattice where
  nhds_generated_countable
    | pt m n => by rw [nhds_pt]; infer_instance
    | lim i => (hasBasis_nhds_lim i).isCountablyGenerated

/-- The space is second countable: it is countable and first countable. -/
theorem secondCountableTopology : SecondCountableTopology TwoLimitLattice := inferInstance

/-- Points are closed: the space is T₁. -/
instance t1Space : T1Space TwoLimitLattice where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro i _
    cases x with
    | pt k l =>
      refine ⟨coord i k l + 1, fun m n h hmn ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := pt.inj (mem_singleton_iff.1 hmn)
      omega
    | lim j => exact ⟨0, fun m n _ h ↦ pt_ne_lim m n j h⟩

/-- A lattice point is a clopen singleton. -/
theorem isClopen_singleton_pt (m n : ℕ) : IsClopen ({pt m n} : Set TwoLimitLattice) :=
  ⟨isClosed_singleton, isOpen_singleton_pt m n⟩

/-- A lattice point lies in the basic neighbourhood `limNhd i N` once its coordinate for `i` is at
least `N`; so the lattice points with `coord i` tending to infinity converge to `lim i`. -/
theorem tendsto_pt_of_tendsto_coord {ι : Type*} {l : Filter ι} {i : Bool} {f : ι → ℕ × ℕ}
    (hf : Tendsto (fun k ↦ coord i (f k).1 (f k).2) l atTop) :
    Tendsto (fun k ↦ pt (f k).1 (f k).2) l (𝓝 (lim i)) :=
  (hasBasis_nhds_lim i).tendsto_right_iff.2 fun N _ ↦ (tendsto_atTop.1 hf N).mono fun _ h ↦ h

/-- The diagonal `pt n n` converges to both limits. -/
theorem tendsto_diag (i : Bool) : Tendsto (fun n ↦ pt n n) atTop (𝓝 (lim i)) :=
  tendsto_pt_of_tendsto_coord (f := fun n ↦ (n, n)) (by cases i <;> exact tendsto_id)

/-- The space is compact: the lattice points on or below the diagonal converge to the column
limit along the cofinite filter, and those above it to the row limit. -/
instance compactSpace : CompactSpace TwoLimitLattice where
  isCompact_univ := by
    set A : Set (ℕ × ℕ) := {p | p.2 ≤ p.1}
    set B : Set (ℕ × ℕ) := {p | p.1 < p.2}
    have hA : Tendsto (fun p : A ↦ pt p.val.1 p.val.2) cofinite (𝓝 (lim false)) := by
      refine tendsto_pt_of_tendsto_coord (f := fun p : A ↦ p.val) (i := false) ?_
      refine tendsto_atTop.2 fun N ↦ ?_
      have : {p : A | ¬N ≤ p.val.1} ⊆ ((↑) : A → ℕ × ℕ) ⁻¹' (Iio N ×ˢ Iio N) := by
        rintro ⟨⟨m, n⟩, hmn⟩ h
        simp only [mem_ofPred_eq, not_le, A] at h hmn
        exact ⟨h, lt_of_le_of_lt hmn h⟩
      exact ((((finite_Iio N).prod (finite_Iio N)).preimage
        Subtype.val_injective.injOn).subset this)
    have hB : Tendsto (fun p : B ↦ pt p.val.1 p.val.2) cofinite (𝓝 (lim true)) := by
      refine tendsto_pt_of_tendsto_coord (f := fun p : B ↦ p.val) (i := true) ?_
      refine tendsto_atTop.2 fun N ↦ ?_
      have : {p : B | ¬N ≤ p.val.2} ⊆ ((↑) : B → ℕ × ℕ) ⁻¹' (Iio N ×ˢ Iio N) := by
        rintro ⟨⟨m, n⟩, hmn⟩ h
        simp only [mem_ofPred_eq, not_le, B] at h hmn
        exact ⟨lt_trans hmn h, h⟩
      exact ((((finite_Iio N).prod (finite_Iio N)).preimage
        Subtype.val_injective.injOn).subset this)
    have : (univ : Set TwoLimitLattice) =
        insert (lim false) (range fun p : A ↦ pt p.val.1 p.val.2) ∪
          insert (lim true) (range fun p : B ↦ pt p.val.1 p.val.2) := by
      ext x
      simp only [mem_univ, mem_union, mem_insert_iff, mem_range, true_iff]
      cases x with
      | pt m n =>
        rcases le_or_gt n m with h | h
        · exact Or.inl (Or.inr ⟨⟨(m, n), h⟩, rfl⟩)
        · exact Or.inr (Or.inr ⟨⟨(m, n), h⟩, rfl⟩)
      | lim i => cases i <;> simp
    rw [this]
    exact hA.isCompact_insert_range_of_cofinite.union hB.isCompact_insert_range_of_cofinite

/-- Any neighbourhood of the column limit meets any neighbourhood of the row limit. -/
theorem nonempty_inter {U V : Set TwoLimitLattice} (hU : U ∈ 𝓝 (lim false))
    (hV : V ∈ 𝓝 (lim true)) : (U ∩ V).Nonempty :=
  let ⟨n, h⟩ :=
    (((tendsto_diag false).eventually_mem hU).and ((tendsto_diag true).eventually_mem hV)).exists
  ⟨pt n n, h⟩

/-- The space is not normal: the two limits are closed points with no disjoint neighbourhoods. -/
theorem not_normalSpace : ¬NormalSpace TwoLimitLattice := fun _ ↦ by
  obtain ⟨U, V, hU, hV, hfU, htV, hUV⟩ := normal_separation (isClosed_singleton (x := lim false))
    (isClosed_singleton (x := lim true)) (by simp)
  exact (nonempty_inter (hU.mem_nhds (hfU rfl)) (hV.mem_nhds (htV rfl))).ne_empty hUV.inter_eq

/-- The space is scattered: a nonempty set contains an isolated lattice point, or else a limit,
isolated in it by `limNhd i 0`. -/
theorem scatteredSpace : ScatteredSpace TwoLimitLattice := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  by_cases hpt : ∃ m n, pt m n ∈ s
  · obtain ⟨m, n, h⟩ := hpt
    exact ⟨_, h, _, (isOpen_singleton_pt m n).mem_nhds rfl, inter_subset_left⟩
  push Not at hpt
  obtain ⟨x, hx⟩ := hs
  rcases x with ⟨m, n⟩ | i
  · exact absurd hx (hpt m n)
  · refine ⟨_, hx, _, (isOpen_limNhd i 0).mem_nhds rfl, ?_⟩
    rintro (⟨m, n⟩ | j) ⟨hy, hy'⟩
    · exact absurd hy' (hpt m n)
    · rw [show j = i from hy]
      rfl

/-- For `N ≥ 1` the basic neighbourhood `limNhd i N` is regular open: it lies in the closed set
obtained by adding the other limit, whose interior does not contain the other limit. -/
theorem isRegularOpen_limNhd (i : Bool) {N : ℕ} (hN : 1 ≤ N) : IsRegularOpen (limNhd i N) := by
  refine OpcSequentialFan.interior_closure_eq_of_subset (C := limNhd i N ∪ {lim (!i)})
    (isOpen_limNhd i N) ?_ subset_union_left ?_
  · rw [← isOpen_compl_iff]
    intro j hj
    refine absurd hj fun h ↦ h ?_
    cases i <;> cases j <;> simp
  · intro x hx
    obtain ⟨O, hOC, hO, hxO⟩ := mem_interior.1 hx
    cases x with
    | pt m n =>
      rcases hOC hxO with h | h
      · exact h
      · cases h
    | lim j =>
      by_cases hji : j = i
      · exact hji
      · exfalso
        obtain ⟨M, hM⟩ := hO j hxO
        -- the lattice point with coordinate `0` for `i` and `M` for `j`
        have hj : j = !i := by cases i <;> cases j <;> simp_all
        subst hj
        have key : pt (coord i 0 M) (coord i M 0) ∈ O :=
          hM _ _ (by cases i <;> simp)
        rcases hOC key with h | h
        · cases i <;> simp at h <;> omega
        · cases h

/-- The space is semiregular: lattice points are clopen, and each limit has a base of regular open
basic neighbourhoods. -/
theorem semiregularSpace : SemiregularSpace TwoLimitLattice := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) ?_
  intro a u ha hu
  cases a with
  | pt m n =>
    exact ⟨{pt m n}, IsClopen.isRegularOpen (isClopen_singleton_pt m n), rfl,
      singleton_subset_iff.2 ha⟩
  | lim i =>
    obtain ⟨N, -, hN⟩ := (hasBasis_nhds_lim i).mem_iff.1 (hu.mem_nhds ha)
    refine ⟨limNhd i (N + 1), isRegularOpen_limNhd i (by omega), rfl, fun x hx ↦ hN ?_⟩
    cases x with
    | pt m n => exact le_trans (Nat.le_succ N) hx
    | lim j => exact hx

end TwoLimitLattice

end TopologyByExample

end

end _Consolidated_006
