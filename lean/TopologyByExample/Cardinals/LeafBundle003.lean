/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Cardinals.StandardLoopCube
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.TinyBundle009
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.FiniteNonabelian
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.LineWithDoubledRationals
public import TopologyByExample.Spaces.RationalKTopology
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeExamples
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Cardinals.StandardCofinality
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Operators.SparseTwin002

/-!
# `TopologyByExample.Cardinals.LeafBundle003`

Sparse DAG bundle of 22 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.FiniteProfileElementary
section _Consolidated_001

/-!
# Discrete spaces, Sierpiński spaces and finite one-point constructions

For each example the six parameters are size, weight, density,
Lindelöf degree, spread and extent, in that order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

theorem emptySpace : Profile Empty 0 0 0 0 0 0 :=
  profile_discrete (by simp only [Cardinal.mk_eq_zero, CharP.cast_eq_zero])

theorem onePointSpace : Profile Unit 1 1 1 1 1 1 :=
  profile_discrete (by simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one])

theorem finiteDiscrete : Profile Bool 2 2 2 2 2 2 :=
  profile_discrete (by simp only [Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat])

theorem discreteThree : Profile (Fin 3) 3 3 3 3 3 3 :=
  profile_discrete (by simp only [Cardinal.mk_fintype, Fintype.card_fin, Nat.cast_ofNat])

theorem threePointDiscrete : Profile ThreePointDiscrete 3 3 3 3 3 3 :=
  discreteThree

theorem sierpinskiSpace : Profile Prop 2 2 1 1 1 1 :=
  Table.sierpinski.profile_t0 ![true] ![false] ![true] (fun _ ↦ 0) (by decide +kernel)

theorem onePointOpenExtension : Profile (OpenExtension Unit) 2 2 1 1 1 1 :=
  (Table.discrete Unit).openExtension.profile_t0 ![some ()] ![none] ![none]
    (fun _ ↦ 0) (by decide +kernel)

theorem particularPointFinite : Profile (ClosedExtension Bool) 3 3 1 2 2 2 :=
  (Table.discrete Bool).closedExtension.profile_t0 ![none] ![some false, some true]
    ![some false, some true] (fun i ↦ if i = some true then 1 else 0) (by decide +kernel)

theorem excludedPointCountable : Profile (OpenExtension Bool) 3 3 2 1 2 1 :=
  (Table.discrete Bool).openExtension.profile_t0 ![some false, some true] ![none]
    ![some false, some true] (fun i ↦ if i = some true then 1 else 0) (by decide +kernel)

theorem opcSierpinskiSpace : Profile (OnePoint Prop) 3 3 2 2 2 2 :=
  Table.sierpinski.compactification.profile_t0 ![none, some true] ![none, some false]
    ![none, some true] (fun i ↦ if i = none then 1 else 0) (by decide +kernel)

theorem pointPlusSierpinski : Profile (Unit ⊕ Prop) 3 3 2 2 2 2 :=
  ((Table.discrete Unit).sum Table.sierpinski).profile_t0
    ![.inl (), .inr true] ![.inl (), .inr false] ![.inl (), .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) (by decide +kernel)

private def chainThree : Table (Fin 3) (Topology.WithUpper (Fin 3)) where
  point := Topology.WithUpper.toUpper
  rel i j := decide (j ≤ i)
  spec i j := by
    rw [Topology.IsUpper.specializes_iff, decide_eq_true_eq]
    rfl

theorem rightOrderReverseWellOrdered :
    Profile (Topology.WithUpper (Fin 3)) 3 3 1 1 1 1 :=
  chainThree.profile_t0 ![2] ![0] ![1] (fun _ ↦ 0) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.FiniteProfileIndiscrete
section _Consolidated_002

/-!
# Examples with indistinguishable points

In each example the transversal counts distinct least neighbourhoods.
A closed extension of a nontrivial indiscrete space has no closed point,
whereas its open extension has exactly one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

local notation "PairSpace" => WithTopology Bool ⊤
local notation "TripleSpace" => WithTopology (Fin 3) ⊤

theorem indiscretePair : Profile PairSpace 2 1 1 1 1 0 :=
  (Table.indiscrete Bool).profile_all ![false] ![false] ![false] (fun _ ↦ 0)
    ![false] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem twoPointIndiscrete :
    Profile SampleTrivialResolutions.TwoPointIndiscrete 2 1 1 1 1 0 := indiscretePair

theorem indiscreteThree : Profile TripleSpace 3 1 1 1 1 0 :=
  (Table.indiscrete (Fin 3)).profile_all ![0] ![0] ![0] (fun _ ↦ 0)
    ![0] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem indiscretePairOpenExtension : Profile (OpenExtension PairSpace) 3 2 1 1 1 1 :=
  (Table.indiscrete Bool).openExtension.profile_all ![some false] ![none] ![none] (fun _ ↦ 0)
    ![some false, none] ![none] (by decide +kernel) (by decide +kernel)

theorem indiscretePairClosedExtension : Profile (ClosedExtension PairSpace) 3 2 1 1 1 0 :=
  (Table.indiscrete Bool).closedExtension.profile_all ![none] ![some false] ![none] (fun _ ↦ 0)
    ![some false, none] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem indiscreteThreeOpenExtension : Profile (OpenExtension TripleSpace) 4 2 1 1 1 1 :=
  (Table.indiscrete (Fin 3)).openExtension.profile_all ![some 0] ![none] ![none] (fun _ ↦ 0)
    ![some 0, none] ![none] (by decide +kernel) (by decide +kernel)

theorem indiscreteThreeClosedExtension : Profile (ClosedExtension TripleSpace) 4 2 1 1 1 0 :=
  (Table.indiscrete (Fin 3)).closedExtension.profile_all ![none] ![some 0] ![none] (fun _ ↦ 0)
    ![some 0, none] Fin.elim0 (by decide +kernel) (by decide +kernel)

theorem pointPlusIndiscretePair : Profile (Unit ⊕ PairSpace) 3 2 2 2 2 1 :=
  ((Table.discrete Unit).sum (Table.indiscrete Bool)).profile_all
    ![.inl (), .inr true] ![.inl (), .inr true] ![.inl (), .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) ![.inl (), .inr true] ![.inl ()]
    (by decide +kernel) (by decide +kernel)

theorem twoIndiscretePairs : Profile (PairSpace ⊕ PairSpace) 4 2 2 2 2 0 :=
  ((Table.indiscrete Bool).sum (Table.indiscrete Bool)).profile_all
    ![.inl true, .inr true] ![.inl true, .inr true] ![.inl true, .inr true]
    (Sum.elim (fun _ ↦ 0) (fun _ ↦ 1)) ![.inl true, .inr true] Fin.elim0
    (by decide +kernel) (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.FiniteProfileOrders
section _Consolidated_003

/-!
# Crown, pseudocircle and finite powers of the Sierpiński space

The crown and the pseudocircle have the same two-level order. In
the Sierpiński cube the single-coordinate true assignments form an
antichain of three points. The three chains extend these in cyclic
order by adjoining a second true coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

/-- Specialization in the four-point crown: a point specializes to itself, and a top point to each
bottom point. -/
theorem crown_iff (x y : FourPointCrown) :
    x ⤳ y ↔ x = y ∨ (y.top = false ∧ x.top = true) := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    let U := {z : FourPointCrown | z = y ∨ (y.top = false ∧ z.top = true)}
    have ho : IsOpen U := by
      rintro z (rfl | ⟨_, hz⟩) h w hw
      · exact Or.inr ⟨h, hw⟩
      · exact (Bool.false_ne_true (h.symm.trans hz)).elim
    exact h U ho (Or.inl rfl)
  · rintro (rfl | ⟨hy, hx⟩) V hv h
    · exact h
    · exact hv y h hy x hx

/-- The specialization table of the four-point crown, indexed by (top, side). -/
def crown : Table (Bool × Bool) FourPointCrown where
  point := ⟨fun i ↦ ⟨i.1, i.2⟩, fun x ↦ (x.top, x.side), fun _ ↦ rfl, fun _ ↦ rfl⟩
  rel i j := decide (i = j ∨ (j.1 = false ∧ i.1 = true))
  spec i j := by
    rw [crown_iff, decide_eq_true_eq]
    exact or_congr (by simp only [Equiv.coe_fn_mk, FourPointCrown.mk.injEq, Prod.ext_iff]) Iff.rfl

theorem fourPointCrown : Profile FourPointCrown 4 4 2 2 2 2 := by
  have := FourPointCrown.t0Space
  exact crown.profile_t0 ![(true, false), (true, true)] ![(false, false), (false, true)]
    ![(true, false), (true, true)] (fun i ↦ if i.2 then 1 else 0) (by decide +kernel)

private def circle : Table Pseudocircle Pseudocircle where
  point := Equiv.refl _
  rel x y := decide (y ≤ x)
  spec _ _ := Topology.IsUpperSet.specializes_iff_le.trans decide_eq_true_iff.symm

theorem pseudocircle : Profile Pseudocircle 4 4 2 2 2 2 :=
  circle.profile_t0 ![.b₀, .b₁] ![.a₀, .a₁] ![.a₀, .a₁]
    (fun | .b₀ | .a₀ => 0 | .b₁ | .a₁ => 1) (by decide +kernel)

private def square : Table (Bool × Bool) (Prop × Prop) where
  point := Equiv.prodCongr Table.sierpinski.point Table.sierpinski.point
  rel i j := Table.sierpinski.rel i.1 j.1 && Table.sierpinski.rel i.2 j.2
  spec i j := specializes_prod.trans ((and_congr (Table.sierpinski.spec i.1 j.1)
    (Table.sierpinski.spec i.2 j.2)).trans (by simp only [Bool.and_eq_true]))

theorem sierpinskiSquare : Profile (Prop × Prop) 4 4 1 1 2 1 :=
  square.profile_t0 ![(true, true)] ![(false, false)] ![(false, true), (true, false)]
    (fun i ↦ if i = (false, true) then 1 else 0) (by decide +kernel)

private def cube : Table (Fin 3 → Bool) SierpinskiCube where
  point := Equiv.arrowCongr (Equiv.refl _) Table.sierpinski.point
  rel x y := decide (∀ i, Table.sierpinski.rel (x i) (y i) = true)
  spec x y := by
    rw [specializes_pi, decide_eq_true_eq]
    exact forall_congr' fun i ↦ Table.sierpinski.spec (x i) (y i)

private def cubeChain (x : Fin 3 → Bool) : Fin 3 :=
  if x 2 then
    if x 1 then (if x 0 then 0 else 1) else 2
  else if x 1 && !x 0 then 1 else 0

theorem sierpinskiCube : Profile SierpinskiCube 8 8 1 1 3 1 :=
  cube.profile_t0 ![fun _ ↦ true] ![fun _ ↦ false]
    (fun i j ↦ decide (i = j)) cubeChain (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.FiniteProfileRanked
section _Consolidated_004

/-!
# Profiles from ranked finite covering spaces

A rank strictly increasing along proper generalizations descends along a covering
when the action preserves it. Each level loses the same factor in size. The
largest level still attains the width since an antichain lifts to an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set Topology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

open Classical in
/-- The size of a subset, as a sum for use in double counting. -/
def tally [Fintype X] (p : X → Prop) : ℕ := ∑ x, if p x then 1 else 0

open Classical in
omit [TopologicalSpace X] in
theorem tally_eq [Fintype X] (p : X → Prop) : tally p = Fintype.card {x // p x} := by
  simp only [tally, Finset.sum_boole, Nat.cast_id, Fintype.card_subtype]

/-- A ranking with extremal levels meeting every maximal chain and a level
attaining the upper bound on antichains. -/
structure Ranked [Fintype X] (r : X → ℕ) (lo mid hi d l s : ℕ) : Prop where
  strict : ∀ x y, x ⤳ y → x ≠ y → r y < r x
  above : ∀ x, ∃ y, r y = hi ∧ y ⤳ x
  below : ∀ x, ∃ y, r y = lo ∧ x ⤳ y
  upper : tally (fun x ↦ r x = hi) = d
  lower : tally (fun x ↦ r x = lo) = l
  middle : tally (fun x ↦ r x = mid) = s
  bound : ∀ p : X → Prop, (∀ x y, p x → p y → x ⤳ y → x = y) → tally p ≤ s

namespace Ranked

variable [Fintype X] {r : X → ℕ} {lo mid hi d l s n : ℕ}

theorem profile_t0 [T0Space X] (h : Ranked r lo mid hi d l s) (hn : Fintype.card X = n) :
    Profile X n n d l s l := by
  classical
  let enum (p : X → Prop) (j : ℕ) (c : tally p = j) :=
    (Fintype.equivFinOfCardEq ((tally_eq p).symm.trans c)).symm
  let he (i j : ℕ) (c : tally (fun x ↦ r x = i) = j) :=
    enum (fun x ↦ r x = i) j c
  have sep (i j : ℕ) (c : tally (fun x ↦ r x = i) = j)
      (x y : Fin j) (hxy : (he i j c x).val ⤳ (he i j c y).val) : x = y := by
    apply (he i j c).injective
    apply Subtype.ext
    by_contra hne
    have ht := h.strict _ _ hxy hne
    rw [(he i j c x).property, (he i j c y).property] at ht
    exact lt_irrefl _ ht
  have hl : lindelofDegree X = l := by
    refine lindelofDegree_of_generators (fun i ↦ (he lo l h.lower i).val) (sep lo l h.lower) ?_
    intro x
    obtain ⟨y, hy, hxy⟩ := h.below x
    exact ⟨(he lo l h.lower).symm ⟨y, hy⟩, by simpa only [Equiv.apply_symm_apply] using hxy⟩
  have hh : #X = n := by rw [mk_fintype, hn]
  refine profile hh ((weight_eq_mk X).trans hh)
    (density_of_generators (fun i ↦ (he hi d h.upper i).val) (sep hi d h.upper) ?_) hl ?_
    ((extent_eq_lindelofDegree X).trans hl)
  · intro x
    obtain ⟨y, hy, hyx⟩ := h.above x
    exact ⟨(he hi d h.upper).symm ⟨y, hy⟩, by simpa only [Equiv.apply_symm_apply] using hyx⟩
  · refine le_antisymm ((spread_le_iff X).mpr fun D hd ↦ ?_) ?_
    · have hb := h.bound (· ∈ D) (fun _ _ hx hy hxy ↦ hd.eq_of_specializes hxy hx hy)
      rw [tally_eq] at hb
      rw [mk_fintype]
      exact_mod_cast hb
    · rw [← mk_fin]
      exact mk_le_spread_of_specializes X (fun i ↦ (he mid s h.middle i).val) (sep mid s h.middle)

variable {G : Type} [Group G] [MulAction G X] {f : X → Y}

private theorem scale [Fintype Y] (hf : IsQuotientCoveringMap f G) (p : Y → Prop) :
    tally (fun x ↦ p (f x)) = Nat.card G * tally p := by
  classical
  unfold tally
  rw [← Fintype.sum_fiberwise f, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ ↦ ?_
  obtain ⟨x, hx⟩ := hf.surjective y
  have hc : Fintype.card {x // f x = y} = Nat.card G := by
    rw [← Nat.card_eq_fintype_card]
    exact Nat.card_congr (hf.fiberEquivGroup (x := y) ⟨x, hx⟩)
  have e : ∀ z : {x // f x = y}, f z.val = y := fun z ↦ z.property
  simp only [e, Finset.sum_const, Finset.card_univ, hc, smul_eq_mul]

/-- For an invariant ranking the cardinalities and the width all divide
by the order of the deck group. -/
theorem quotient [Finite G] [T0Space Y] (h : Ranked r lo mid hi d l s)
    (hf : IsQuotientCoveringMap f G) (hr : ∀ g : G, ∀ x, r (g • x) = r x)
    {n' d' l' s' k : ℕ} (hk : Nat.card G = k) (hn : Fintype.card X = k * n')
    (hd : d = k * d') (hl : l = k * l') (hs : s = k * s') :
    Profile Y n' n' d' l' s' l' := by
  let : Finite Y := Finite.of_surjective _ hf.surjective
  let := Fintype.ofFinite Y
  subst k
  have hk : 0 < Nat.card G := Nat.card_pos
  let b := Function.surjInv hf.surjective
  have hb : ∀ y, f (b y) = y := Function.surjInv_eq hf.surjective
  let t := fun y ↦ r (b y)
  have ht (x) : t (f x) = r x := by
    obtain ⟨g, he⟩ := hf.apply_eq_iff_mem_orbit.mp (hb (f x))
    exact congrArg r he.symm |>.trans (hr g x)
  have count (i : ℕ) : tally (fun x ↦ r x = i) = Nat.card G * tally (fun y ↦ t y = i) := by
    simpa only [ht] using scale hf (fun y ↦ t y = i)
  have hn' := scale hf (fun _ ↦ True)
  simp only [tally, ↓reduceIte, Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at hn'
  refine profile_t0 (r := t) (lo := lo) (hi := hi) (mid := mid)
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ (Nat.eq_of_mul_eq_mul_left hk (hn'.symm.trans hn))
  · intro x y hxy hne
    have ho := hf.isCoveringMap.isOpenMap _ (isOpen_nhdsKer (s := {b y}))
    obtain ⟨z, hz, he⟩ := hxy.mem_open ho ⟨b y, subset_nhdsKer (mem_singleton _), hb y⟩
    rw [← he, ht]
    exact h.strict z (b y) (mem_nhdsKer_singleton.mp hz)
      (fun e ↦ hne (he.symm.trans ((congrArg f e).trans (hb y))))
  · intro x
    obtain ⟨y, hy, hxy⟩ := h.above (b x)
    exact ⟨f y, (ht y).trans hy, by simpa only [hb] using hxy.map hf.continuous⟩
  · intro x
    obtain ⟨y, hy, hxy⟩ := h.below (b x)
    exact ⟨f y, (ht y).trans hy, by simpa only [hb] using hxy.map hf.continuous⟩
  · exact Nat.eq_of_mul_eq_mul_left hk ((count hi).symm.trans (h.upper.trans hd))
  · exact Nat.eq_of_mul_eq_mul_left hk ((count lo).symm.trans (h.lower.trans hl))
  · exact Nat.eq_of_mul_eq_mul_left hk ((count mid).symm.trans (h.middle.trans hs))
  · intro p hp
    apply Nat.le_of_mul_le_mul_left _ hk
    rw [← scale hf, ← hs]
    refine h.bound _ fun x y hx hy hxy ↦ ?_
    have he := hp _ _ hx hy (hxy.map hf.continuous)
    by_contra hn
    apply (h.strict x y hxy hn).ne
    rw [← ht y, ← ht x, he]

end Ranked

end TopologyByExample.Cardinals.Unfloored

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.FiniteProfileGrid
section _Consolidated_005

/-!
# A weighted antichain bound on the cube of three-element chains

Give the three ranks weights 3, 6 and 4, and each vertex the product of the
coordinate weights. The middle level weighs 648. An integer flow runs up the
edges, saturating the weight leaving each vertex below the middle and entering
each vertex above it. Consequently any antichain weighs at most 648.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored.SignRanks

/-- Half the sum over the three levels of the space of nonzero sign triples,
for a function constant on each level. -/
def weigh (f : Fin 3 → ℕ) : ℕ := 3 * f 0 + 6 * f 1 + 4 * f 2

set_option maxHeartbeats 2000000 in
-- Normalizing the 52 weighted inequalities together exceeds the default limit.
/-- The value of `p` records whether a vertex lies above a member of the
antichain. Its increase pays for the weight of any vertex in the antichain. -/
theorem grid (a p : Fin 3 → Fin 3 → Fin 3 → ℕ)
    (start : ∀ i j k, a i j k ≤ p i j k)
    (finish : ∀ i j k, p i j k ≤ 1)
    (step0 : ∀ i j k x, i < x → p i j k + a x j k ≤ p x j k)
    (step1 : ∀ i j k y, j < y → p i j k + a i y k ≤ p i y k)
    (step2 : ∀ i j k z, k < z → p i j k + a i j z ≤ p i j z) :
    weigh (fun i ↦ weigh (fun j ↦ weigh (a i j))) ≤ 648 := by
  unfold weigh
  linear_combination
    27 * step2 0 0 0 1 (by decide) +
    36 * step2 0 0 1 2 (by decide) +
    18 * step1 0 0 1 1 (by decide) +
    54 * step2 0 1 0 1 (by decide) +
    54 * step2 1 0 0 1 (by decide) +
    36 * step1 0 0 2 1 (by decide) +
    36 * step2 0 1 1 2 (by decide) +
    72 * step1 0 1 1 2 (by decide) +
    36 * step0 0 2 0 1 (by decide) +
    72 * step2 1 0 1 2 (by decide) +
    36 * step1 1 0 1 1 (by decide) +
    108 * step2 1 1 0 1 (by decide) +
    36 * step2 2 0 0 1 (by decide) +
    48 * step1 0 1 2 2 (by decide) +
    24 * step0 0 1 2 1 (by decide) +
    72 * step0 0 2 1 1 (by decide) +
    72 * step1 1 0 2 1 (by decide) +
    48 * step2 1 1 1 2 (by decide) +
    72 * step1 1 1 1 2 (by decide) +
    96 * step0 1 1 1 2 (by decide) +
    48 * step0 1 2 0 2 (by decide) +
    48 * step2 2 0 1 2 (by decide) +
    24 * step1 2 0 1 1 (by decide) +
    24 * step2 2 1 0 1 (by decide) +
    48 * step0 0 2 2 1 (by decide) +
    48 * step1 1 1 2 2 (by decide) +
    96 * step0 1 1 2 2 (by decide) +
    96 * step0 1 2 1 2 (by decide) +
    64 * step0 1 2 2 2 (by decide) +
    27 * start 0 0 0 +
    27 * start 0 0 1 +
    54 * start 0 1 0 +
    36 * start 0 1 1 +
    36 * start 0 2 0 +
    54 * start 1 0 0 +
    54 * start 1 0 1 +
    108 * start 1 1 0 +
    72 * start 1 1 1 +
    36 * start 1 2 0 +
    24 * finish 1 2 0 +
    48 * finish 1 2 1 +
    32 * finish 1 2 2 +
    36 * start 2 0 0 +
    36 * start 2 0 1 +
    48 * finish 2 0 2 +
    72 * start 2 1 0 +
    48 * finish 2 1 0 +
    144 * finish 2 1 1 +
    96 * finish 2 1 2 +
    48 * finish 2 2 0 +
    96 * finish 2 2 1 +
    64 * finish 2 2 2

end TopologyByExample.Cardinals.Unfloored.SignRanks

end
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.FiniteProfileSigns
section _Consolidated_006

/-!
# Finite profiles of sign spaces

Rotate the coordinates cyclically, exposing first one sign, then two,
then three. Each resulting flag is a chain. Averaging over these flags
with the level weights counts every point equally. The same averaging in
each coordinate of the cube reduces the width bound to a weighted grid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored.SignRanks

open SignTriples (Sign Sheet)
open SignTriples.Sign
open SignSymmetries (Total)
open Topology
open scoped SignTriples SignSymmetries

private def bit : Sign → ℕ
  | zero => 0
  | mark _ => 1

private def level (x : Sheet) := bit x.val.1 + bit x.val.2.1 + bit x.val.2.2

private abbrev Flag := Fin 3 × Bool × Bool × Bool

private def line (u : Flag) (i : Fin 3) : Sheet :=
  let a := mark u.2.1
  let b := if i.val = 0 then zero else mark u.2.2.1
  let c := if i.val = 2 then mark u.2.2.2 else zero
  match u.1 with
  | 0 => ⟨(a, b, c), Or.inl (by simp only [ne_eq, reduceCtorEq, not_false_eq_true, a])⟩
  | 1 => ⟨(c, a, b), Or.inr (.inl (by simp only [ne_eq, reduceCtorEq, not_false_eq_true, a]))⟩
  | 2 => ⟨(b, c, a), Or.inr (.inr (by simp only [ne_eq, reduceCtorEq, not_false_eq_true, a]))⟩

/-- Comparing signs amounts to testing for zero or equality. -/
local instance : DecidableLE Sign :=
  fun a b ↦ inferInstanceAs (Decidable (a = zero ∨ a = b))

private theorem aligned : ∀ u i, level (line u i) = i.val + 1 := by decide

private theorem rises : ∀ u i j, i < j → line u i ≤ line u j := by decide

private theorem proper : ∀ x y : Sheet, y ≤ x → x ≠ y → level y < level x := by decide

private theorem reaches : ∀ x : Sheet,
    (∃ y : Sheet, level y = 3 ∧ x ≤ y) ∧ (∃ y : Sheet, level y = 1 ∧ y ≤ x) := by decide

private theorem frequency : ∀ x : Sheet,
    (∑ u : Flag, weigh fun i ↦ if line u i = x then 1 else 0) = 12 := by decide

private theorem exchange {ι : Type} [Fintype ι] (f : ι → Fin 3 → ℕ) :
    (∑ k, weigh (f k)) = weigh (fun i ↦ ∑ k, f k i) := by
  simp only [weigh, Finset.sum_add_distrib, Finset.mul_sum]

private theorem average (f : Sheet → ℕ) :
    (∑ u : Flag, weigh fun i ↦ f (line u i)) = 12 * ∑ x, f x := by
  have basis (x : Sheet) : (∑ u : Flag, weigh fun i ↦ if line u i = x then f x else 0) =
      12 * f x := by
    rw [← frequency x, Finset.sum_mul]
    refine Finset.sum_congr rfl fun u _ ↦ ?_
    simp only [weigh, add_mul, mul_assoc, ite_mul, one_mul, zero_mul]
  rw [Finset.mul_sum]
  simp_rw [← basis]
  rw [Finset.sum_comm]
  simp_rw [exchange]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]

private theorem sum_bound (f : Sheet → ℕ) {m : ℕ}
    (h : ∀ u, (weigh fun i ↦ f (line u i)) ≤ m) : ∑ x, f x ≤ 2 * m := by
  have hh := Finset.sum_le_sum (s := Finset.univ) fun u _ ↦ h u
  rw [average, Finset.sum_const, Finset.card_univ, show Fintype.card Flag = 24 by decide,
    smul_eq_mul] at hh
  omega

private theorem sum_exact (f : Sheet → ℕ) {m : ℕ}
    (h : ∀ u, (weigh fun i ↦ f (line u i)) = m) : ∑ x, f x = 2 * m := by
  have hh := average f
  simp_rw [h] at hh
  rw [Finset.sum_const, Finset.card_univ, show Fintype.card Flag = 24 by decide, smul_eq_mul] at hh
  omega

open Classical in
private def up {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) : ℕ :=
  if ∃ y, p y ∧ x ⤳ y then 1 else 0

open Classical in
private theorem start {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) :
    (if p x then 1 else 0) ≤ up p x := by
  unfold up
  split
  next h => rw [ite_eq_left ⟨x, h, specializes_refl x⟩]
  exact Nat.zero_le _

private theorem finish {X : Type} [TopologicalSpace X] (p : X → Prop) (x : X) :
    up p x ≤ 1 := by unfold up; split <;> decide

open Classical in
private theorem step {X : Type} [TopologicalSpace X] [T0Space X] (p : X → Prop)
    (hp : ∀ x y, p x → p y → x ⤳ y → x = y)
    (x y : X) (hxy : y ⤳ x) (hne : x ≠ y) :
    up p x + (if p y then 1 else 0) ≤ up p y := by
  unfold up
  split
  next h =>
    obtain ⟨z, hz, hxz⟩ := h
    have hy : ¬ p y := by
      intro hy
      have e := hp y z hy hz (hxy.trans hxz)
      subst z
      exact hne ((inseparable_iff_specializes_and.mpr ⟨hxz, hxy⟩).eq)
    rw [ite_eq_right hy, ite_eq_left ⟨z, hz, hxy.trans hxz⟩]
  rw [zero_add]
  exact start p y

private theorem goes (u : Flag) (i j : Fin 3) (h : i < j) : line u j ⤳ line u i :=
  Topology.IsUpperSet.specializes_iff_le.mpr (rises u i j h)

private theorem diff (u : Flag) (i j : Fin 3) (h : i < j) : line u i ≠ line u j := by
  intro he
  have ht := congrArg level he
  rw [aligned, aligned] at ht
  omega

private theorem levels : Ranked level 1 2 3 8 6 12 := by
  classical
  refine ⟨fun x y h ↦ proper _ _ (Topology.IsUpperSet.specializes_iff_le.mp h),
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    exact fun x ↦ (reaches x).1
  · simp only [Topology.IsUpperSet.specializes_iff_le]
    exact fun x ↦ (reaches x).2
  · exact sum_exact _ (m := 4) fun u ↦ by simp only [weigh, Fin.isValue, aligned,
      Fin.coe_ofNat_eq_mod, Nat.zero_mod, zero_add, OfNat.one_ne_ofNat, ↓reduceIte, mul_zero,
      Nat.one_mod, Nat.reduceAdd, Nat.reduceEqDiff, add_zero, Nat.mod_succ, mul_one]
  · exact sum_exact _ (m := 3) fun u ↦ by simp only [weigh, Fin.isValue, aligned,
      Fin.coe_ofNat_eq_mod, Nat.zero_mod, zero_add, ↓reduceIte, mul_one, Nat.one_mod,
      Nat.reduceAdd, OfNat.ofNat_ne_one, mul_zero, add_zero, Nat.mod_succ]
  · exact sum_exact _ (m := 6) fun u ↦ by simp only [weigh, Fin.isValue, aligned,
      Fin.coe_ofNat_eq_mod, Nat.zero_mod, zero_add, OfNat.one_ne_ofNat, ↓reduceIte, mul_zero,
      Nat.one_mod, Nat.reduceAdd, mul_one, Nat.mod_succ, Nat.succ_ne_self, add_zero]
  intro p hp
  refine sum_bound _ (m := 6) fun u ↦ ?_
  have a := start p (line u 0)
  have b := step p hp _ _ (goes u 0 1 (by decide)) (diff u _ _ (by decide))
  have c := step p hp _ _ (goes u 1 2 (by decide)) (diff u _ _ (by decide))
  have d := finish p (line u 2)
  simp only [weigh]
  omega

private def depth (x : Total) := level x.1.1 + level x.1.2 + level x.2

private theorem triple_bound (f : Total → ℕ) {m : ℕ}
    (h : ∀ u v w, (weigh fun i ↦ weigh fun j ↦ weigh fun k ↦
      f ((line u k, line v j), line w i)) ≤ m) : ∑ x, f x ≤ 8 * m := by
  simp only [Fintype.sum_prod_type]
  rw [show 8 * m = 2 * (2 * (2 * m)) by omega]
  refine sum_bound _ fun u ↦ ?_
  rw [← exchange]
  refine sum_bound _ fun v ↦ ?_
  simp_rw [← exchange]
  refine sum_bound _ fun w ↦ ?_
  exact h u v w

private theorem triple_count (n : ℕ) (m : ℕ)
    (hn : (weigh fun i ↦ weigh fun j ↦ weigh fun k ↦
      if k.val + 1 + (j.val + 1) + (i.val + 1) = n then 1 else 0) = m) :
    tally (fun x ↦ depth x = n) = 8 * m := by
  simp only [tally, Fintype.sum_prod_type]
  rw [show 8 * m = 2 * (2 * (2 * m)) by omega]
  refine sum_exact _ fun u ↦ ?_
  rw [← exchange]
  refine sum_exact _ fun v ↦ ?_
  simp_rw [← exchange]
  refine sum_exact _ fun w ↦ ?_
  simpa only [depth, aligned] using hn

private theorem mono (x y : Sheet) (h : x ⤳ y) :
    level y ≤ level x ∧ (level y = level x → x = y) := by
  by_cases he : x = y
  · simp only [he, Std.le_refl, imp_self, and_self]
  have ht := levels.strict _ _ h he
  exact ⟨ht.le, fun e ↦ (ht.ne e).elim⟩

private theorem cube : Ranked depth 3 6 9 512 216 5184 := by
  classical
  refine ⟨?_, ?_, ?_, triple_count 9 64 (by decide), triple_count 3 27 (by decide),
    triple_count 6 648 (by decide), ?_⟩
  · intro x y h hne
    obtain ⟨ha, ea⟩ := mono _ _ h.fst.fst
    obtain ⟨hb, eb⟩ := mono _ _ h.fst.snd
    obtain ⟨hc, ec⟩ := mono _ _ h.snd
    unfold depth
    by_contra! h
    exact hne (Prod.ext (Prod.ext (ea (by omega)) (eb (by omega))) (ec (by omega)))
  · rintro ⟨⟨a, b⟩, c⟩
    obtain ⟨x, ex, hx⟩ := levels.above a
    obtain ⟨y, ey, hy⟩ := levels.above b
    obtain ⟨z, ez, hz⟩ := levels.above c
    exact ⟨((x, y), z), by simp only [depth, ex, ey, Nat.reduceAdd, ez], (hx.prod hy).prod hz⟩
  · rintro ⟨⟨a, b⟩, c⟩
    obtain ⟨x, ex, hx⟩ := levels.below a
    obtain ⟨y, ey, hy⟩ := levels.below b
    obtain ⟨z, ez, hz⟩ := levels.below c
    exact ⟨((x, y), z), by simp only [depth, ex, ey, Nat.reduceAdd, ez], (hx.prod hy).prod hz⟩
  intro p hp
  refine triple_bound _ (m := 648) fun u v w ↦ ?_
  let pt := fun i j k ↦ ((line u k, line v j), line w i)
  refine grid _ (fun i j k ↦ up p (pt i j k)) (fun _ _ _ ↦ start p _)
    (fun _ _ _ ↦ finish p _) ?_ ?_ ?_
  · intro i j k x h
    exact step p hp _ _ ((specializes_refl _).prod (goes w _ _ h))
      (fun he ↦ diff w _ _ h (congrArg Prod.snd he))
  · intro i j k y h
    exact step p hp _ _ (((specializes_refl _).prod (goes v _ _ h)).prod (specializes_refl _))
      (fun he ↦ diff v _ _ h (congrArg (fun t : Total ↦ t.1.2) he))
  · intro i j k z h
    exact step p hp _ _ (((goes u _ _ h).prod (specializes_refl _)).prod (specializes_refl _))
      (fun he ↦ diff u _ _ h (congrArg (fun t : Total ↦ t.1.1) he))

private theorem same (g : SignSymmetries.Bit) (x : Sheet) : level (g • x) = level x := by
  change level (if g.toAdd = 0 then x else SignTriples.opposite x) = _
  split
  · rfl
  have hf (s : Sign) : bit (SignTriples.flip s) = bit s := by cases s <;> rfl
  simp only [level, SignTriples.opposite, hf]

private theorem pair : Nat.card SignSymmetries.Bit = 2 := by
  rw [Nat.card_congr Multiplicative.toAdd, Nat.card_eq_fintype_card, ZMod.card]

/-- The axis, edge and corner counts give all the finite invariants. -/
theorem sheet : Profile Sheet 26 26 8 6 12 6 := levels.profile_t0 (by decide)

/-- The antipodal quotient halves all the level counts. -/
theorem antipodal : Profile SignTriples.Space 13 13 4 3 6 3 := by
  have := SignTriples.t0
  exact levels.quotient SignTriples.quotient_covering same pair
    (by decide) rfl rfl rfl

/-- The group of order eight divides the three extremal counts in the product. -/
theorem dihedral : Profile SignSymmetries.Space 2197 2197 64 27 648 27 := by
  have := SignSymmetries.t0
  have hk : Nat.card SignSymmetries.Symmetry = 8 := by
    rw [Nat.card_congr SemidirectProduct.equivProd, Nat.card_prod, Nat.card_prod, pair]
  have hn : Fintype.card Total = 8 * 2197 := by
    rw [Fintype.card_prod, Fintype.card_prod, show Fintype.card Sheet = 26 by decide]
  have : Finite SignSymmetries.Symmetry := Finite.of_equiv _ SemidirectProduct.equivProd.symm
  refine cube.quotient SignSymmetries.covering ?_ hk hn rfl rfl rfl
  intro g x
  change depth (SignSymmetries.act g x) = _
  unfold SignSymmetries.act
  split <;> simp only [depth, same]
  rw [add_comm (level x.1.2)]

open Cardinal

/-- Removing the all-zero triple leaves 26 points. -/
theorem sheet_size : #Sheet = 26 := by simpa only [mk_fintype, Nat.cast_ofNat] using sheet.size

/-- The 26 points form 13 antipodal pairs. -/
theorem antipodal_size : #SignTriples.Space = 13 := by simpa only [
    Nat.cast_ofNat] using antipodal.size

/-- Each of the 2197 orbits consists of eight points. -/
theorem dihedral_size : #SignSymmetries.Space = 2197 := by simpa only [
    Nat.cast_ofNat] using dihedral.size

end TopologyByExample.Cardinals.Unfloored.SignRanks

end
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardNetwork
section _Consolidated_007

/-!
# The network weight of a cocountable topology

Viewing incidence in a network from the side of points gives a family
of sets in which no member is covered by countably many others. This
gives a combinatorial expression for the network weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

variable {X I : Type u}

/-- Each set is separated from every countable union of the others. -/
def Separates (A : X → Set I) : Prop :=
  ∀ x : X, ∀ s : Set X, s.Countable → x ∉ s → ∃ i ∈ A x, ∀ y ∈ s, i ∉ A y

/-- The least infinite size of an index set supporting a family indexed by X
in which no member is covered by countably many others. -/
def countableSeparation (X : Type u) : Cardinal.{u} :=
  max ℵ₀ (sInf {κ : Cardinal.{u} | ∃ (I : Type u) (A : X → Set I), Separates A ∧ #I = κ})

theorem countableSeparation_le {A : X → Set I} (ha : Separates A) {κ : Cardinal.{u}}
    (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ) : countableSeparation X ≤ κ := by
  apply max_le hk
  exact le_trans (b := #I) (csInf_le (OrderBot.bddBelow _) ⟨I, A, ha, rfl⟩) hi

private theorem separation_set_nonempty (X : Type u) :
    {κ : Cardinal.{u} | ∃ (I : Type u) (A : X → Set I), Separates A ∧ #I = κ}.Nonempty := by
  refine ⟨#X, X, fun x ↦ {x}, ?_, rfl⟩
  exact fun x s _ hx ↦ ⟨x, rfl, fun y hy h ↦ hx ((mem_singleton_iff.mp h).symm ▸ hy)⟩

/-- A network separates any point from any countable set missing it,
and such a separation family conversely supplies a network. -/
theorem networkWeight_cocountable (X : Type u) :
    networkWeight (CocountableTopology X) = countableSeparation X := by
  let e : X ≃ CocountableTopology X := CocountableTopology.of
  apply le_antisymm
  · obtain ⟨I, A, ha, hi⟩ := csInf_mem (separation_set_nonempty X)
    let N (i : I) := {x : CocountableTopology X | i ∈ A (e.symm x)}
    refine (networkWeight_le_iff (le_max_left _ _)).mpr
      ⟨range N, ?_, mk_range_le.trans (hi.trans_le (le_max_right _ _))⟩
    intro x U ho hx
    have hc := (CocountableTopology.isOpen_iff.mp ho ⟨x, hx⟩).preimage e.injective
    obtain ⟨i, hi, hs⟩ := ha (e.symm x) _ hc (by simpa using hx)
    refine ⟨N i, mem_range_self _, hi, fun y hy ↦ ?_⟩
    by_contra hn
    exact hs (e.symm y) (by simpa using hn) hy
  obtain ⟨N, hN, hn⟩ := exists_network_mk_le_networkWeight (CocountableTopology X)
  let A (x : X) := {i : N | e x ∈ i.val}
  refine countableSeparation_le (A := A) ?_ (aleph0_le_networkWeight _) hn
  intro x s hs hx
  have ho : IsOpen (e '' s)ᶜ := (hs.image e).isClosed_cocountableTopology.isOpen_compl
  obtain ⟨U, hu, hm, hsub⟩ := hN (e x) _ ho (by simpa using hx)
  exact ⟨⟨U, hu⟩, hm, fun y hy h ↦ hsub h (mem_image_of_mem e hy)⟩

theorem aleph_one_le_sepCountable : (ℵ₁ : Cardinal.{0}) ≤ countableSeparation ℝ := by
  rw [← networkWeight_cocountable]
  have hd : ℵ₀ < density (CocountableTopology ℝ) :=
    lt_of_le_of_ne (aleph0_le_density _) (fun he ↦ CocountableTopology.not_separableSpace
      (density_eq_aleph0_iff.mp he.symm))
  exact aleph_one_le_iff.mpr (hd.trans_le (density_le_networkWeight _))

theorem sepCountable_le_continuum : countableSeparation ℝ ≤ 𝔠 := by
  rw [← networkWeight_cocountable]
  refine (networkWeight_le_card _).trans (max_le aleph0_le_continuum ?_)
  exact ((mk_congr (CocountableTopology.of (X := ℝ))).symm.trans mk_real).le

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardSeparation
section _Consolidated_008

/-!
# Separating at most ℵ₂ points from countable sets

We recursively construct ℵ₂ functions on ω₁. Each is eventually larger
than every earlier function. Their graphs have pairwise countable intersections
and so separate each function from every countable collection of the others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Order

private abbrev Index := (ℵ₁ : Cardinal.{u}).ord.ToType
private abbrev Stage := (aleph (2 : Ordinal.{u})).ord.ToType

private theorem dominate (j : Stage.{u}) (p : ∀ i, i < j → Index.{u} → Index.{u}) :
    ∃ f : Index.{u} → Index.{u}, ∀ i, ∀ h : i < j, ∃ b, ∀ t, b < t → p i h t < f t := by
  have hj : #(Iio j) ≤ ℵ₁ := by
    have h := Cardinal.mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    exact Order.lt_succ_iff.mp (h.trans_eq
      (by rw [mk_ord_toType, succ_aleph, one_add_one_eq_two]))
  obtain ⟨e⟩ : Nonempty (Iio j ↪ Index.{u}) := hj.trans_eq (mk_ord_toType _).symm
  have hb (t : Index.{u}) : ∃ z : Index.{u},
      ∀ i : Iio j, e i < t → p i.val i.property t < z := by
    have ht : (Iio t).Countable := by
      have h := Cardinal.mk_Iio_lt t (by rw [mk_ord_toType, Ordinal.type_toType])
      exact le_aleph0_iff_set_countable.mp (Order.lt_succ_iff.mp
        (h.trans_eq (by rw [mk_ord_toType, succ_aleph0])))
    have hc := (ht.preimage e.injective).image fun i ↦ p i.val i.property t
    obtain ⟨z, hz⟩ := bound_countable isRegular_aleph_one aleph0_lt_aleph_one hc
    exact ⟨z, fun _ h ↦ hz (mem_image_of_mem _ h)⟩
  choose f hf using hb
  exact ⟨f, fun i h ↦ ⟨e ⟨i, h⟩, fun t ht ↦ hf t _ ht⟩⟩

private theorem exists_functions :
    ∃ F : Stage.{u} → Index.{u} → Index.{u}, ∀ i j, i ≠ j →
      {t | F i t = F j t}.Countable := by
  let d (j : Stage.{u}) (p : ∀ i, i < j → Index.{u} → Index.{u}) := (dominate j p).choose
  let F := wellFounded_lt.fix d
  have hf (j : Stage.{u}) : F j = d j (fun i _ ↦ F i) := WellFounded.fix_eq _ _ _
  have hc (i j : Stage.{u}) (h : i < j) : {t | F i t = F j t}.Countable := by
    obtain ⟨b, hb⟩ := (dominate j (fun i _ ↦ F i)).choose_spec i h
    have ht : (Iic b).Countable := by
      have hl := Cardinal.mk_Iic_lt b (by rw [mk_ord_toType, Ordinal.type_toType])
        (by rw [mk_ord_toType]; exact aleph0_lt_aleph_one.le)
      exact le_aleph0_iff_set_countable.mp (Order.lt_succ_iff.mp
        (hl.trans_eq (by rw [mk_ord_toType, succ_aleph0])))
    rw [hf j]
    exact ht.mono fun t he ↦ le_of_not_gt fun ht ↦ (hb t ht).ne he
  refine ⟨F, fun i j h ↦ ?_⟩
  rcases h.lt_or_gt with hij | hij
  · exact hc i j hij
  exact (hc j i hij).mono fun _ he ↦ Eq.symm he

/-- At most ℵ₂ points can be separated from countable sets using ℵ₁ coordinates. -/
theorem countableSeparation_le_aleph_one {X : Type u} (hx : #X ≤ aleph 2) :
    countableSeparation X ≤ ℵ₁ := by
  obtain ⟨e⟩ : Nonempty (X ↪ Stage.{u}) := hx.trans_eq (mk_ord_toType _).symm
  obtain ⟨F, hc⟩ := exists_functions.{u}
  let A (x : X) := {p : Index.{u} × Index.{u} | F (e x) p.1 = p.2}
  refine countableSeparation_le (A := A) ?_ aleph0_lt_aleph_one.le ?_
  · intro x s hs hx
    have ht := hs.biUnion (fun y hy ↦ hc (e x) (e y)
      (fun he ↦ hx ((e.injective he).symm ▸ hy)))
    obtain ⟨t, ht⟩ := bound_countable isRegular_aleph_one aleph0_lt_aleph_one ht
    exact ⟨(t, F (e x) t), rfl, fun y hy h ↦ lt_irrefl t
      (ht (mem_biUnion hy (Eq.symm h)))⟩
  · rw [mk_prod, mk_ord_toType, lift_id, mul_eq_self aleph0_lt_aleph_one.le]

theorem sepCountable_eq_aleph_one_of_le_aleph_two (h : (𝔠 : Cardinal.{0}) ≤ aleph 2) :
    countableSeparation ℝ = ℵ₁ :=
  le_antisymm (countableSeparation_le_aleph_one (mk_real.trans_le h)) aleph_one_le_sepCountable

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardExamples
section _Consolidated_009

/-!
# Cardinal functions of standard spaces

Open singletons give the lower bounds for cellularity. At the added point
of a Fort space, any injective sequence of ordinary points gives a local
π-base of singletons. The cofinite and cocountable topologies instead
require large local π-bases at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

theorem cofinite_pseudocharacter : #(CofiniteTopology ℝ) ≤
    pseudocharacter (CofiniteTopology ℝ) :=
  mk_le_pseudocharacter (CofiniteTopology.of 0) fun _ ho hx ↦
    (CofiniteTopology.isOpen_iff.mp ho ⟨_, hx⟩).countable

theorem cofinite_piCharacter : (𝔠 : Cardinal) ≤ piCharacter (CofiniteTopology ℝ) :=
  mk_real.ge.trans (mk_congr CofiniteTopology.of).le |>.trans <|
    mk_le_piCharacter (CofiniteTopology.of (0 : ℝ)) fun _ ho hn ↦
    (CofiniteTopology.isOpen_iff.mp ho hn).countable

theorem cocountable_pseudocharacter :
    #(CocountableTopology ℝ) ≤ pseudocharacter (CocountableTopology ℝ) :=
  mk_le_pseudocharacter (CocountableTopology.of 0) fun _ ho hx ↦
    CocountableTopology.isOpen_iff.mp ho ⟨_, hx⟩

theorem cocountable_piCharacter :
    (𝔠 : Cardinal) ≤ piCharacter (CocountableTopology ℝ) :=
  mk_real.ge.trans (mk_congr CocountableTopology.of).le |>.trans <|
    mk_le_piCharacter (CocountableTopology.of (0 : ℝ)) fun _ ho ↦
    CocountableTopology.isOpen_iff.mp ho

theorem cocountable_hereditaryDensity : hereditaryDensity (CocountableTopology ℝ) ≤ ℵ₁ :=
  hereditaryDensity_le_aleph_one fun _ ho ↦ CocountableTopology.isOpen_iff.mp ho

theorem cocountable_networkWeight :
    networkWeight (CocountableTopology ℝ) = countableSeparation ℝ :=
  networkWeight_cocountable ℝ

open RealsCocountablePoint in
theorem cocountablePoint_pseudocharacter :
    (𝔠 : Cardinal) ≤ pseudocharacter RealsCocountablePoint := by
  refine mk_real.ge.trans ((mk_le_of_injective ofReal_injective).trans ?_)
  apply mk_le_pseudocharacter RealsCocountablePoint.infty
  intro U ho hx
  refine (((RealsCocountablePoint.isOpen_iff.mp ho).2 hx).image ofReal).mono ?_
  intro y hy
  rcases eq_infty_or_exists y with rfl | ⟨x, rfl⟩
  · exact (hy hx).elim
  exact ⟨x, hy, rfl⟩

theorem excludedPoint_cellularity : (𝔠 : Cardinal.{0}) ≤
    cellularity (OpenExtension (WithDiscreteTopology ℝ)) := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 :=
    (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact h.ge.trans (mk_le_cellularity_of_isolated OpenExtension.some_injective
    OpenExtension.isOpen_singleton_some)

theorem fort_cellularity :
    (𝔠 : Cardinal.{0}) ≤ cellularity (OnePoint (WithDiscreteTopology ℝ)) := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 :=
    (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact h.ge.trans (mk_le_cellularity_of_isolated OnePoint.coe_injective
    FortSpaces.isOpen_singleton_coe)

theorem fort_pseudocharacter : #(OnePoint (WithDiscreteTopology ℝ)) ≤
    pseudocharacter (OnePoint (WithDiscreteTopology ℝ)) := by
  apply mk_le_pseudocharacter ∞
  intro U ho hx
  exact (Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hx))).countable

theorem fort_piCharacter_of_infinite {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    [Infinite X] : piCharacter (OnePoint X) = ℵ₀ := by
  refine le_antisymm (piCharacter_le_of_closure le_rfl ?_) (aleph0_le_piCharacter _)
  intro x hn
  cases x with
  | coe x => exact (hn (FortSpaces.isOpen_singleton_coe x)).elim
  | infty =>
    let f : ℕ → OnePoint X := OnePoint.some ∘ Infinite.natEmbedding X
    have hi : Function.Injective f := OnePoint.coe_injective.comp
      (Infinite.natEmbedding X).injective
    refine ⟨range f, le_aleph0_iff_set_countable.mpr (countable_range _), ?_,
      mem_closure_of_tendsto (FortSpaces.tendsto_infty_of_injective hi)
        (Filter.Eventually.of_forall fun n ↦ mem_range_self n)⟩
    rintro _ ⟨n, rfl⟩
    exact FortSpaces.isOpen_singleton_coe _

theorem fort_piCharacter : piCharacter (OnePoint (WithDiscreteTopology ℝ)) = ℵ₀ :=
  fort_piCharacter_of_infinite

open SizeTwoGapResolutions

theorem discrete_super : #DiscreteSuperContinuum = 2 ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊥)]
  simp only [SuperContinuum, mk_set, mk_real]

theorem indiscrete_super : #(WithTopology SuperContinuum ⊤) = 2 ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊤)]
  simp only [SuperContinuum, mk_set, mk_real]

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardExtraFort
section _Consolidated_010

/-!
# Two additional variants of the Fort topology

In the Fort space on the subsets of ℝ the character is controlled by
finite complements. In the variant of Fortissimo with an additional
isolated point in every neighbourhood of the limit point, this one
singleton already supplies a local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

/-- A basis of finite complements at each non-isolated point bounds character. -/
theorem character_le_of_cofinite {X : Type u} [TopologicalSpace X] [Infinite X] [T1Space X]
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X) → ∀ U : Set X, IsOpen U → x ∈ U → Uᶜ.Finite) :
    character X ≤ #X := by
  rw [character_le_iff (aleph0_le_mk X)]
  intro x
  by_cases hx : IsOpen ({x} : Set X)
  · exact ⟨{{x}}, by simpa using hx, fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_mk X)⟩
  let f (s : Finset X) := (s : Set X)ᶜ
  refine ⟨f '' {s : Finset X | x ∉ s}, ?_, ?_,
    mk_image_le.trans ((mk_set_le _).trans_eq (mk_finset_of_infinite _))⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact ⟨s.finite_toSet.isClosed.isOpen_compl, hs⟩
  intro U ho hu
  have hf := hc x hx U ho hu
  refine ⟨f hf.toFinset, mem_image_of_mem f ?_, ?_⟩
  · simpa only [mem_ofPred_eq, Finite.mem_toFinset, mem_compl_iff, not_not] using hu
  simp only [Finite.coe_toFinset, compl_compl, Std.le_refl, f]

theorem fortPower_size : #FortTwoToC.Space = 2 ^ 𝔠 := by
  change #(Option (WithDiscreteTopology (Set ℝ))) = 2 ^ 𝔠
  rw [mk_option, mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real,
    add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)]

theorem fortPower_character : character FortTwoToC.Space ≤ #FortTwoToC.Space := by
  have : Infinite FortTwoToC.Space := aleph0_le_mk_iff.mp
    ((aleph0_le_continuum.trans (cantor 𝔠).le).trans fortPower_size.ge)
  apply character_le_of_cofinite
  intro x hx U ho hu
  cases x using OnePoint.rec with
  | coe x => exact (hx (FortSpaces.isOpen_singleton_coe x)).elim
  | infty => exact Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hu))

theorem fortPower_pseudocharacter : #FortTwoToC.Space ≤ pseudocharacter FortTwoToC.Space := by
  apply mk_le_pseudocharacter ∞
  intro U ho hx
  exact (Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hx))).countable

open FortissimoSierpinski

theorem fortSierpinski_piCharacter : piCharacter FortissimoSierpinski ≤ ℵ₀ := by
  apply piCharacter_le_of_closure le_rfl
  intro x hx
  have he : x = p := by_contra fun hn ↦ hx (isOpen_singleton_of_ne hn)
  subst x
  refine ⟨{q}, le_aleph0_iff_set_countable.mpr (countable_singleton _),
    by simpa only [mem_singleton_iff, forall_eq] using isOpen_singleton_of_ne q_ne_p, ?_⟩
  exact mem_closure_iff.mpr fun _ ho hp ↦ ⟨q, (ho hp).1, rfl⟩

theorem fortSierpinski_character : character FortissimoSierpinski ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  intro x
  by_cases he : x = p
  · subst x
    let V (a : OmegaOne) := (pt '' Iic a)ᶜ
    refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
    · rintro _ ⟨a, rfl⟩
      refine ⟨fun _ ↦ ⟨by simp [V], ?_⟩, by simp [V]⟩
      exact (OmegaOne.countable_Iic a).mono fun b hb ↦
        pt_injective.mem_set_image.mp (not_not.mp hb)
    intro U ho hp
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (ho hp).2
    refine ⟨_, mem_range_self a, fun z hz ↦ ?_⟩
    cases z with
    | p => exact hp
    | q => exact (ho hp).1
    | pt b => exact by_contra fun hn ↦ hz (mem_image_of_mem _ (ha hn))
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans aleph0_lt_aleph_one.le⟩

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_010

-- Source: TopologyByExample.Cardinals.StandardFortCube
section _Consolidated_011

/-!
# Countable π-character in the deleted Fort cube

The Fréchet–Urysohn property gives a countable set witnessing any
closure membership. Applied to the dense isolated points this gives
a countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Spaces.DeletedFortCube

theorem deletedFort_piCharacter_le_aleph0 : piCharacter Space ≤ ℵ₀ := by
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  apply deletedFort_piCharacter.trans
  rw [tightness_le_iff le_rfl]
  intro A x hx
  obtain ⟨f, hm, ht⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range f, range_subset_iff.mpr hm, mk_range_le.trans_eq mk_nat,
    mem_closure_of_tendsto ht (Filter.Eventually.of_forall (fun _ ↦ mem_range_self _))⟩

assert_standard_axioms deletedFort_piCharacter_le_aleph0

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_011

-- Source: TopologyByExample.Cardinals.StandardKhalimsky
section _Consolidated_012

/-!
# The Khalimsky topology at the first uncountable ordinal

The odd ordinals form an uncountable collection of isolated points.
Appending the last point raises the π-character because every countable
collection of ordinary points misses some open tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open KhalimskyOmegaOne

theorem mk_khalimsky : #KhalimskyOmegaOne = ℵ₁ := by
  let e : KhalimskyOmegaOne ≃ Option OmegaOne :=
    ⟨fun p ↦ p.toVal, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_option, mk_omegaOne, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (one_le_aleph0.trans aleph0_lt_aleph_one.le)]

theorem mk_khalimskyOpen : #KhalimskyOmegaOneOpen = ℵ₁ := by
  have hs : Function.Surjective KhalimskyOmegaOneOpen.ofOrd := fun x ↦
    (KhalimskyOmegaOneOpen.exists_eq_ofOrd x).imp fun _ h ↦ h.symm
  exact (mk_congr (Equiv.ofBijective _ ⟨KhalimskyOmegaOneOpen.ofOrd_injective, hs⟩)).symm.trans
    mk_omegaOne

theorem cellularity_khalimskyOpen : ℵ₁ ≤ cellularity KhalimskyOmegaOneOpen := by
  let A := {α : OmegaOne | isOdd α}
  have hA : ℵ₁ ≤ #A := by
    rw [aleph_one_le_iff]
    by_contra! hc
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp hc)
    exact (Order.lt_succ β).not_ge ((le_oddAbove _).trans (hβ
      (show oddAbove (Order.succ β) ∈ A from isOdd_oddAbove _)))
  refine hA.trans (mk_le_cellularity_of_isolated
    (KhalimskyOmegaOneOpen.ofOrd_injective.comp (Subtype.val_injective (p := (· ∈ A)))) ?_)
  intro α
  have he := KhalimskyOmegaOneOpen.isOpenEmbedding_toX
  change IsOpen ({KhalimskyOmegaOneOpen.ofOrd α.val} : Set KhalimskyOmegaOneOpen)
  rw [← preimage_image_eq {KhalimskyOmegaOneOpen.ofOrd α.val} he.injective, image_singleton]
  exact (isOpen_singleton_of_isOdd α.property).preimage he.continuous

theorem weight_khalimsky : weight KhalimskyOmegaOne ≤ ℵ₁ := by
  have hw : weight KhalimskyOmegaOneOpen ≤ ℵ₁ := weight_le_of_card_character
    ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_khalimskyOpen.le)
    ((character_eq_aleph0_iff.mpr KhalimskyOmegaOneOpen.firstCountableTopology).trans_le
      aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let f := KhalimskyOmegaOneOpen.toX
  have he : IsOpenEmbedding f := KhalimskyOmegaOneOpen.isOpenEmbedding_toX
  let T (a : OmegaOne) := tail (evenAbove a)
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨image f '' B ∪ range T, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans_eq mk_omegaOne)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨a, rfl⟩)
    · exact he.isOpenMap _ (hb.isOpen h)
    · exact isOpen_tail_of_not_isOdd (not_isOdd_evenAbove a)
  intro x U hx hu
  by_cases h : x = top
  · subst x
    obtain ⟨a, ha⟩ := (isOpen_iff.mp hu).1 hx
    refine ⟨T a, Or.inr (mem_range_self a), Or.inl rfl, ?_⟩
    rintro _ (rfl | ⟨b, h, rfl⟩)
    · exact hx
    · exact ha _ ((le_evenAbove a).trans_lt h)
  · let y : KhalimskyOmegaOneOpen := ⟨x, h⟩
    obtain ⟨b, h, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ f ⁻¹' U from hx) (hu.preimage he.continuous)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hy, image_subset_iff.mpr hs⟩

theorem piCharacter_khalimsky : ℵ₁ ≤ piCharacter KhalimskyOmegaOne := by
  have hd : DenseRange KhalimskyOmegaOne.ofOrd := by
    rintro ⟨x⟩
    cases x with
    | coe a => exact subset_closure (mem_range_self a)
    | top =>
      refine mem_closure_iff.mpr ?_
      intro U hu hx
      obtain ⟨a, ha⟩ := (isOpen_iff.mp hu).1 hx
      exact ⟨_, ha _ (Order.lt_succ a), mem_range_self _⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd top
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp (hs.trans hc))
  obtain ⟨_, ht, b, hb, rfl⟩ := mem_closure_iff.mp hx _
    (isOpen_tail_of_not_isOdd (not_isOdd_evenAbove a)) (Or.inl rfl)
  rcases ht with h | ⟨c, h, he⟩
  · exact ofOrd_ne_top b h
  · obtain rfl := ofOrd_injective he
    exact h.not_ge ((ha hb).trans (le_evenAbove a))

theorem mk_tail_khalimsky : #OmegaOneTailKhalimskyOmegaOne = ℵ₁ :=
  mk_tail mk_khalimsky.le

theorem weight_tail_khalimsky : weight OmegaOneTailKhalimskyOmegaOne ≤ ℵ₁ :=
  weight_tail_le weight_khalimsky le_rfl

theorem piCharacter_tail_khalimsky : ℵ₁ ≤ piCharacter OmegaOneTailKhalimskyOmegaOne :=
  piCharacter_khalimsky.trans
    (piCharacter_le_openEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl)

assert_standard_axioms cellularity_khalimskyOpen
assert_standard_axioms mk_tail_khalimsky
assert_standard_axioms weight_tail_khalimsky
assert_standard_axioms piCharacter_tail_khalimsky

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardMoreOrdinals
section _Consolidated_013

/-!
# Ordinal sums, extensions and pairs of chains

The doubled endpoint of the closed ordinal has two open charts.
The Scott space of two ordinal chains with a common top has two
dense chains, neither of which contains a countable subset with
the top in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace OnePoint

namespace TopologyByExample.Cardinals.Standard

theorem mk_twoLeftRays : #(LeftRay ⊕ LeftRay) = ℵ₁ := by
  change #(OmegaOne ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, mk_omegaOne, add_eq_self aleph0_lt_aleph_one.le]

theorem mk_reverseNatOrdinal : #ReverseNatExtensionOmegaOne = ℵ₁ := by
  change #(OmegaOne ⊕ ℕ) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, mk_nat, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left aleph0_lt_aleph_one.le]

open WithOrigins

theorem weight_doubledEndpoint : weight OmegaOnePlusOneDoubledEndpoint ≤ ℵ₁ := by
  refine weight_le_of_open_cover aleph0_lt_aleph_one.le
    (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
    (fun i : Bool ↦ range (chart i : OnePoint OmegaOne → OmegaOnePlusOneDoubledEndpoint))
    isOpen_range_chart (iUnion_eq_univ_iff.mp iUnion_range_chart) fun i ↦ ?_
  rw [← weight_homeomorph (isOpenEmbedding_chart i).isEmbedding.toHomeomorph]
  exact weight_omegaOnePlusOne

theorem piCharacter_doubledEndpoint : ℵ₁ ≤ piCharacter OmegaOnePlusOneDoubledEndpoint :=
  piCharacter_omegaOnePlusOne.trans (piCharacter_le_openEmbedding (isOpenEmbedding_chart false))

open TwoOmegaOneTopScottSpace

theorem mk_twoScott : #TwoOmegaOneTopScottSpace = ℵ₁ := by
  let e : TwoOmegaOneTopScottSpace ≃ (OmegaOne × Bool) ⊕ Unit :=
    ⟨fun p ↦ p.val, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h : #(OmegaOne × Bool) = ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, mk_omegaOne]
    exact mul_eq_left aleph0_lt_aleph_one.le (mk_le_aleph0.trans aleph0_lt_aleph_one.le)
      (mk_ne_zero_iff.mpr inferInstance)
  rw [mk_congr e, mk_sum, lift_id, lift_id, h, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (mk_le_aleph0.trans aleph0_lt_aleph_one.le)]

theorem weight_twoScott : weight TwoOmegaOneTopScottSpace ≤ ℵ₁ := by
  let A := {U : Set TwoOmegaOneTopScottSpace | IsOpen U ∧ U.Nonempty}
  have hs : A ⊆ range (fun p : OmegaOne × OmegaOne ↦ basicOpen p.1 p.2) := by
    rintro U ⟨hu, hn⟩
    obtain h | ⟨a, b, _, _, rfl⟩ := TwoOmegaOneTopScottSpace.isOpen_iff.mp hu
    · exact (hn.ne_empty h).elim
    exact ⟨(a, b), rfl⟩
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨A, isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1)
    (fun x U hx hu ↦ ⟨U, ⟨hu, x, hx⟩, hx, Subset.rfl⟩),
    (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)⟩
  rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self aleph0_lt_aleph_one.le]

theorem piCharacter_twoScott : ℵ₁ ≤ piCharacter TwoOmegaOneTopScottSpace := by
  let f (a : OmegaOne) : TwoOmegaOneTopScottSpace := ⟨.inl (a, false)⟩
  have hd : DenseRange f := by
    intro x
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain h | ⟨a, b, _, _, rfl⟩ := TwoOmegaOneTopScottSpace.isOpen_iff.mp hu
    · exact (Set.notMem_empty x (h ▸ hx)).elim
    exact ⟨f a, show a ≤ a from le_rfl, mem_range_self a⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd ⟨.inr ()⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp (hs.trans hc))
  have ho : IsOpen (basicOpen (Order.succ a) ⊥) :=
    TwoOmegaOneTopScottSpace.isOpen_iff.mpr (Or.inr
      ⟨_, _, Or.inr ⟨a, rfl⟩, Or.inl rfl, rfl⟩)
  obtain ⟨_, hv, b, hb, rfl⟩ := mem_closure_iff.mp hx _ ho trivial
  exact (Order.lt_succ a).not_ge ((show Order.succ a ≤ b from hv).trans (ha hb))

assert_standard_axioms mk_twoLeftRays
assert_standard_axioms mk_reverseNatOrdinal
assert_standard_axioms weight_doubledEndpoint
assert_standard_axioms piCharacter_doubledEndpoint
assert_standard_axioms weight_twoScott
assert_standard_axioms piCharacter_twoScott

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardOmegaArens
section _Consolidated_014

/-!
# Arens–Fort at ω₁

A tail of the columns, with an individual ordinal cutoff inside each
column, forms a typical neighbourhood of the limit point. Refining such
neighbourhoods amounts to eventual domination on ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open OmegaOneArensFort Order Filter

private def block (i : OmegaOne) (f : OmegaOne → OmegaOne) : Set OmegaOneArensFort :=
  {pt} ∪ {x | ∃ a b, x = leaf a b ∧ i ≤ a ∧ f a ≤ b}

private theorem leaf_block {i a b : OmegaOne} {f : OmegaOne → OmegaOne} :
    leaf a b ∈ block i f ↔ i ≤ a ∧ f a ≤ b := by
  simp only [block, singleton_union, mem_insert_iff, reduceCtorEq, mem_ofPred_eq, leaf.injEq,
      ↓existsAndEq, and_true, exists_eq_left', false_or]

private theorem block_open (i : OmegaOne) (f : OmegaOne → OmegaOne) : IsOpen (block i f) := by
  intro _
  refine ⟨Iio i, OmegaOne.countable_Iio i, fun a ha ↦
    (OmegaOne.countable_Iio (f a)).mono ?_⟩
  exact fun b hb ↦ lt_of_not_ge fun h ↦ hb (leaf_block.mpr ⟨le_of_not_gt ha, h⟩)

private theorem block_subset {U : Set OmegaOneArensFort} (ho : IsOpen U) (hp : pt ∈ U) :
    ∃ (i : OmegaOne) (f : OmegaOne → OmegaOne), block i f ⊆ U := by
  obtain ⟨E, hc, h⟩ := ho hp
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hc
  choose! f hf using fun a ha ↦ OmegaOne.bddAbove_of_countable (h a ha)
  refine ⟨succ i, fun a ↦ succ (f a), ?_⟩
  rintro _ (rfl | ⟨a, b, rfl, ha, hb⟩)
  · exact hp
  have hne : a ∉ E := fun he ↦ (lt_succ i).not_ge (ha.trans (hi he))
  exact by_contra fun hn ↦ (lt_succ (f a)).not_ge (hb.trans (hf a hne hn))

/-- Every nonempty open set contains an isolated leaf. -/
theorem omegaArens_leaf {U : Set OmegaOneArensFort} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ a b, leaf a b ∈ U := by
  obtain ⟨x, hx⟩ := hu
  cases x with
  | leaf a b => exact ⟨a, b, hx⟩
  | pt =>
    obtain ⟨i, f, hs⟩ := block_subset ho hx
    exact ⟨i, f i, hs (leaf_block.mpr ⟨le_rfl, le_rfl⟩)⟩

private theorem block_mono {i j : OmegaOne} {f g : OmegaOne → OmegaOne}
    (hs : block i f ⊆ block j g) : g ≤ᶠ[atTop] f :=
  (eventually_ge_atTop i).mono fun _ ha ↦
    (leaf_block.mp (hs (leaf_block.mpr ⟨ha, le_rfl⟩))).2

private theorem dominating_le : dominatingOne ≤ character OmegaOneArensFort := by
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := OmegaOneArensFort)
    (aleph0_le_character _)).mp le_rfl pt
  choose i f hf using fun b : B ↦ block_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (DominatesOne.le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (block_open ⊥ g) (Or.inl rfl)
  exact ⟨_, mem_range_self ⟨b, hB⟩, block_mono ((hf ⟨b, hB⟩).trans hs)⟩

private theorem character_le : character OmegaOneArensFort ≤ dominatingOne := by
  have hk := (aleph.monotone (show (1 : Ordinal.{0}) ≤ 2 by norm_num)).trans
    aleph_two_le_dominatingOne
  have h0 := aleph0_lt_aleph_one.le.trans hk
  rw [character_le_iff h0]
  intro x
  cases x with
  | pt =>
    obtain ⟨F, hd, hm⟩ := exists_dominatingOne
    let b (p : OmegaOne × F) := block p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨block_open _ _, Or.inl rfl⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := block_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.1 h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      rcases hy with rfl | ⟨a, d, rfl, h₁, h₂⟩
      · exact Or.inl rfl
      exact leaf_block.mpr ⟨(le_max_left i j).trans h₁,
        (hj _ ((le_max_right i j).trans h₁)).trans h₂⟩
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, hm]
    exact (mul_le_mul' hk le_rfl).trans_eq (mul_eq_self h0)
  | leaf a b =>
    exact ⟨{{leaf a b}}, by simpa using isOpen_singleton_leaf a b,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans h0⟩

theorem omegaArens_character : character OmegaOneArensFort = dominatingOne :=
  le_antisymm character_le dominating_le

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardOmegaArensValues
section _Consolidated_015

/-!
# The isolated points in Arens–Fort at ω₁

Each column is closed discrete and the leaf singletons form a π-base.
A countable collection of nonempty open sets misses a whole neighbourhood
in the sense that none of them refines it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open OmegaOneArensFort

private theorem mk_pairs : #(OmegaOne × OmegaOne) = ℵ₁ := by
  rw [mk_prod, lift_id, mk_omegaOne, mul_eq_self aleph0_lt_aleph_one.le]

theorem omegaArens_size : #OmegaOneArensFort = ℵ₁ := by
  let f : Option (OmegaOne × OmegaOne) → OmegaOneArensFort
    | none => pt
    | some (a, b) => leaf a b
  have hf : Function.Bijective f := by
    constructor
    · rintro (_ | ⟨a, b⟩) (_ | ⟨c, d⟩) <;> simp [f]
    · rintro (_ | ⟨a, b⟩)
      · exact ⟨none, rfl⟩
      · exact ⟨some (a, b), rfl⟩
  rw [← mk_congr (Equiv.ofBijective f hf), mk_option, mk_pairs,
    add_one_eq aleph0_lt_aleph_one.le]

theorem omegaArens_cellularity : (ℵ₁ : Cardinal.{0}) ≤ cellularity OmegaOneArensFort := by
  have h : Function.Injective (leaf ⊥) := fun _ _ he ↦ (leaf.inj he).2
  exact mk_omegaOne.ge.trans (mk_le_cellularity_of_isolated h (isOpen_singleton_leaf ⊥))

private theorem open_except_columns {E : Set OmegaOne} (he : E.Countable) :
    IsOpen (⋃ a ∈ E, range (leaf a))ᶜ := by
  intro _
  refine ⟨E, he, fun a ha ↦ countable_empty.mono ?_⟩
  intro b hb
  obtain ⟨a', ha', h⟩ := mem_iUnion₂.mp (not_not.mp hb)
  obtain ⟨b', heq⟩ := h
  exact (ha ((leaf.inj heq).1 ▸ ha')).elim

theorem omegaArens_extent : (ℵ₁ : Cardinal.{0}) ≤ extent OmegaOneArensFort := by
  have hi : Function.Injective (leaf ⊥) := fun _ _ he ↦ (leaf.inj he).2
  have hc : IsClosed (range (leaf ⊥)) :=
    isOpen_compl_iff.mp (by simpa using open_except_columns (countable_singleton (⊥ : OmegaOne)))
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  refine mk_le_extent hc (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨b, rfl⟩
  exact ⟨_, isOpen_singleton_leaf _ _, inter_eq_left.mpr
    (singleton_subset_iff.mpr (mem_range_self _))⟩

theorem omegaArens_piWeight : piWeight OmegaOneArensFort ≤ ℵ₁ := by
  let f (p : OmegaOne × OmegaOne) := ({leaf p.1 p.2} : Set OmegaOneArensFort)
  refine (piWeight_le_iff aleph0_lt_aleph_one.le).mpr
    ⟨range f, ⟨?_, ?_⟩, mk_range_le.trans_eq mk_pairs⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_singleton_leaf _ _, singleton_nonempty _⟩
  intro U ho hu
  obtain ⟨a, b, h⟩ := omegaArens_leaf ho hu
  exact ⟨_, mem_range_self (a, b), singleton_subset_iff.mpr h⟩

theorem omegaArens_piCharacter : (ℵ₁ : Cardinal.{0}) ≤ piCharacter OmegaOneArensFort := by
  apply aleph_one_le_iff.mpr
  by_contra! h
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp h pt
  have : Countable B := mk_le_aleph0_iff.mp hb
  choose a b h using fun U : B ↦ omegaArens_leaf (ho _ U.property).1 (ho _ U.property).2
  have hp : pt ∈ (⋃ i ∈ range a, range (leaf i))ᶜ := by simp only [mem_range, Subtype.exists,
      iUnion_exists, compl_iUnion, mem_iInter, mem_compl_iff, reduceCtorEq, exists_const,
      not_false_eq_true, implies_true]
  obtain ⟨U, hB, hs⟩ := hr _ (open_except_columns (countable_range a)) hp
  exact hs (h ⟨U, hB⟩) (mem_iUnion₂.mpr ⟨_, mem_range_self _, mem_range_self _⟩)

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardRigidCube
section _Consolidated_016

/-!
# The rigid continuum cube has countable π-weight

The compact attachment is a closed subspace of the product with a
Hilbert cube. The original continuum cube embeds in the base. Outside
the base, countably many closed metrizable fibres suffice to cover a
dense open set, so Baire's theorem gives countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- A dense union of countably many second-countable open subspaces
gives a countable π-base. -/
theorem piWeight_le_of_dense_countable_cover {X : Type} [TopologicalSpace X]
    (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n)) (hs : ∀ n, SecondCountableTopology (U n))
    (hd : Dense (⋃ n, U n)) : piWeight X ≤ ℵ₀ := by
  choose B hB hb using fun n ↦ (piWeight_le_iff le_rfl).mp
    ((piWeight_le_weight _).trans_eq (weight_eq_aleph0_iff.mpr (hs n)))
  let C (n : ℕ) := image (Subtype.val : U n → X) '' B n
  rw [piWeight_le_iff le_rfl]
  refine ⟨⋃ n, C n, ⟨?_, ?_⟩, (mk_iUnion_le _).trans ?_⟩
  · intro V hv
    obtain ⟨n, S, hm, rfl⟩ := mem_iUnion.mp hv
    exact ⟨(ho n).isOpenMap_subtypeVal _ ((hB n).1 S hm).1, ((hB n).1 S hm).2.image _⟩
  · intro V hv hn
    obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty _ hv hn
    obtain ⟨n, hu⟩ := mem_iUnion.mp hx'
    obtain ⟨S, hS, hsub⟩ := (hB n).2 _ (hv.preimage continuous_subtypeVal) ⟨⟨x, hu⟩, hx⟩
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hS⟩, image_subset_iff.mpr hsub⟩
  exact (mul_le_mul' mk_nat.le (ciSup_le' fun n ↦ mk_image_le.trans (hb n))).trans_eq
    (mul_eq_self le_rfl)

namespace RigidCube

variable {K : Type} [TopologicalSpace K] {d : ℕ → K}

private def branch (d : ℕ → K) (n : ℕ) (z : RigidSubtree n) : RigidAttachment K d :=
  ⟨(d n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩

private theorem continuous_branch (n : ℕ) : Continuous (branch d n) :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

private theorem dense_off_base (hd : Dense (range d)) :
    Dense {x : RigidAttachment K d | x.val.2 ≠ 0} := by
  rw [dense_iff_inter_open]
  intro U ho ⟨z, hz⟩
  by_cases h : z.val.2 = 0
  · have hm : z.val.1 ∈ RigidAttachment.baseIncl ⁻¹' U := by
      have he : RigidAttachment.baseIncl (d := d) z.val.1 = z :=
        Subtype.ext (Prod.ext rfl h.symm)
      rw [mem_preimage, he]
      exact hz
    obtain ⟨_, ha, n, rfl⟩ := hd.inter_open_nonempty _
      (ho.preimage RigidAttachment.isClosedEmbedding_baseIncl.continuous) ⟨_, hm⟩
    let V := branch d n ⁻¹' U
    have hv : IsOpen V := ho.preimage (continuous_branch _)
    have hr : RigidSubtree.root n ∈ V := ha
    obtain ⟨y, hy, hn⟩ : ∃ y ∈ V, y ≠ RigidSubtree.root n := by
      by_contra! he
      have hs : V = {RigidSubtree.root n} :=
        Subset.antisymm (fun y hy ↦ he y hy) (singleton_subset_iff.mpr hr)
      have hall := (show IsClopen V from ⟨hs.symm ▸ isClosed_singleton, hv⟩).eq_univ ⟨_, hr⟩
      obtain ⟨w, hw⟩ := exists_ne (RigidSubtree.root n)
      exact hw (he w (hall.symm ▸ mem_univ _))
    exact ⟨_, hy, fun h ↦ hn (Subtype.ext h)⟩
  exact ⟨z, hz, h⟩

/-- The fibres over the countable attaching set contain a dense open set. -/
theorem piWeight_attachment [T2Space K] [CompactSpace K] (hd : Dense (range d)) :
    piWeight (RigidAttachment K d) ≤ ℵ₀ := by
  have : CompactSpace (RigidAttachment K d) := RigidAttachment.compactSpace
  let F (n : ℕ) := {x : RigidAttachment K d | x.val.1 = d n}
  have hc (n : ℕ) : IsClosed (F n) :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have ho : IsOpen {x : RigidAttachment K d | x.val.2 ≠ 0} :=
    (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const).isOpen_compl
  have hu : {x : RigidAttachment K d | x.val.2 ≠ 0} ⊆ ⋃ n, F n := by
    intro x hx
    obtain ⟨n, hn, _⟩ := x.property.resolve_left hx
    exact mem_iUnion.mpr ⟨n, hn⟩
  refine piWeight_le_of_dense_countable_cover (fun n ↦ interior (F n))
    (fun _ ↦ isOpen_interior) ?_ (ho.isGδ.dense_iUnion_interior_of_closed (dense_off_base hd) hc hu)
  intro n
  let f : interior (F n) → ℕ → unitInterval := fun x ↦ x.val.val.2
  let g (t : ℕ → unitInterval) := (d n, t)
  have he : g ∘ f = (fun x : interior (F n) ↦ x.val.val) :=
    funext fun x ↦ Prod.ext (show x.val.val.1 = d n from interior_subset x.property).symm rfl
  have hi : IsInducing f := by
    apply IsInducing.of_comp (g := g)
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      (continuous_const.prodMk continuous_id)
    change IsInducing (g ∘ f)
    rw [he]
    exact (IsInducing.subtypeVal (t := {x | RigidAttachmentsConstruction.IsRigidAttachmentPoint
      d x})).comp (IsInducing.subtypeVal (t := interior (F n)))
  exact hi.secondCountableTopology

open Spaces.RigidContinuumCube

theorem piWeight_le : piWeight Space ≤ ℵ₀ :=
  piWeight_attachment continuumCubeProdDenseSeq_dense

private theorem embed : ∃ f : ContinuumCube → Space, IsEmbedding f := by
  have he : IsEmbedding (fun x : ContinuumCube ↦ (x, (0 : unitInterval))) :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  exact ⟨_, RigidAttachment.isClosedEmbedding_baseIncl.isEmbedding.comp he⟩

theorem weight_le : weight Space ≤ 𝔠 := by
  refine (weight_subtype_le {x | RigidAttachmentsConstruction.IsRigidAttachmentPoint
    continuumCubeProdDenseSeq x}).trans ?_
  rw [weight_prod, weight_prod]
  exact max_le (max_le continuumCube_weight
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

theorem size : #Space = 2 ^ 𝔠 := by
  obtain ⟨_, he⟩ := embed
  exact le_antisymm ((mk_le_card Space).trans
    ((card_le_two_pow_weight _).trans (power_le_power_left two_ne_zero weight_le)))
    (ContinuumCube.cardinality.ge.trans (mk_le_of_injective he.injective))

theorem spread_lower : 𝔠 ≤ spread Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_spread.trans (spread_le_of_isEmbedding he)

theorem tightness_lower : 𝔠 ≤ tightness Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_tightness.trans (tightness_le_of_isEmbedding he)

theorem pseudocharacter_lower : 𝔠 ≤ pseudocharacter Space := by
  obtain ⟨_, he⟩ := embed
  exact continuumCube_pseudocharacter.trans
    (pseudocharacter_le_injection he.continuous he.injective)

assert_standard_axioms size
assert_standard_axioms piWeight_attachment

end RigidCube

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardSecondCountable
section _Consolidated_017

/-!
# Underlying sets of second-countable examples

The two lines contain copies of the real set. In the upper Vietoris
hyperspace we code subsets of the naturals by compacta consisting of
selected terms of a convergent sequence together with its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

private theorem mk_bound (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : #X ≤ 𝔠 := by
  refine (mk_le_card X).trans ((card_le_two_pow_weight X).trans_eq ?_)
  rw [weight_eq_aleph0_iff.mpr (inferInstance : SecondCountableTopology X), two_power_aleph0]

/-- The rational K-topology retains the real carrier. -/
theorem mk_rationalK : #RationalKTopology = 𝔠 :=
  (mk_congr RationalKTopology.toReal).trans mk_real

open LineWithDoubledRationals in
/-- Doubling each rational leaves the size of the line unchanged. -/
theorem mk_doubledRationals : #LineWithDoubledRationals = 𝔠 := by
  have := LineWithDoubledRationals.t1Space
  have := LineWithDoubledRationals.secondCountableTopology
  refine le_antisymm (mk_bound _) (mk_real.ge.trans ?_)
  exact mk_le_of_injective (show Function.LeftInverse coord' lower' from coord'_lower').injective

/-- Compact nonempty subsets of the rationals can code arbitrary sets of naturals. -/
theorem mk_smythRat : #(SmythPowerdomain ℚ) = 𝔠 := by
  classical
  obtain ⟨u, hu, hpos, hlim⟩ := exists_seq_strictAnti_tendsto (0 : ℚ)
  let v (s : Set ℕ) (n : ℕ) := if n ∈ s then u n else 0
  have lim (s : Set ℕ) : Tendsto (v s) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim ?_ ?_
    · intro n
      change 0 ≤ v s n
      unfold v
      split <;> simp [le_of_lt (hpos n)]
    · intro n
      unfold v
      split <;> simp [le_of_lt (hpos n)]
  let K (s : Set ℕ) : SmythPowerdomain ℚ :=
    ⟨insert 0 (range (v s)), insert_nonempty _ _, (lim s).isCompact_insert_range,
      SmythPowerdomain.isSaturated_of_t1Space _⟩
  have mem (s : Set ℕ) (n : ℕ) : u n ∈ (K s).val ↔ n ∈ s := by
    change u n ∈ insert 0 (range (v s)) ↔ _
    rw [mem_insert_iff, or_iff_right (hpos n).ne']
    constructor
    · rintro ⟨m, hm⟩
      by_cases h : m ∈ s
      · rw [show v s m = u m from ite_eq_left h] at hm
        exact hu.injective hm ▸ h
      · exact ((hpos n).ne ((show v s m = 0 from ite_eq_right h).symm.trans hm)).elim
    · intro h
      exact ⟨n, ite_eq_left h⟩
  have hi : Function.Injective K := by
    intro s t e
    ext n
    rw [← mem, ← mem t, e]
  have : T0Space (SmythPowerdomain ℚ) := SmythPowerdomain.t0Space
  have : SecondCountableTopology (SmythPowerdomain ℚ) := SmythPowerdomain.secondCountableTopology
  refine le_antisymm (mk_bound _) ?_
  simpa only [mk_set, mk_nat, two_power_aleph0] using mk_le_of_injective hi

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardSimpleProducts
section _Consolidated_018

/-!
# Discrete factors and the finite-support ordinal power

Projection onto the discrete factor bounds cellularity and Lindelöf
degree from below. In the finite-support ordinal power, each point
lies on a coordinate section, making the projection open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

private theorem mk_discReal : #(WithDiscreteTopology ℝ) = 𝔠 :=
  (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real

private theorem cellularity_discReal_right (X : Type) [TopologicalSpace X] [Nonempty X] :
    𝔠 ≤ cellularity (X × WithDiscreteTopology ℝ) := by
  rw [← mk_discReal]
  exact (mk_le_card _).trans ((card_le_cellularity_of_discrete _).trans
    (cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective))

theorem cellularity_rationals_discReal : 𝔠 ≤ cellularity (ℚ × WithDiscreteTopology ℝ) :=
  cellularity_discReal_right _

theorem cellularity_upper_discReal :
    𝔠 ≤ cellularity (WithUpper ℝ × WithDiscreteTopology ℝ) :=
  cellularity_discReal_right _

theorem lindelofDegree_upper_discReal :
    𝔠 ≤ lindelofDegree (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  rw [← mk_discReal]
  refine (mk_le_card _).trans ((card_le_extent_of_discrete _).trans
    ((extent_le_lindelofDegree _).trans ?_))
  exact lindelofDegree_le_of_continuous_surjective continuous_snd Prod.snd_surjective

open FiniteSupportOrdinalPower

theorem weight_finOrdinalPower : weight Space ≤ ℵ₁ :=
  (weight_subtype_le {x : ℕ → Coord | ∃ n, ∀ i ≥ n, x i = base}).trans (weight_power_le
    (mk_nat.trans_le aleph0_lt_aleph_one.le) weight_omegaOnePlusOne)

private theorem open_ev : IsOpenMap (ev 0) := by
  intro U ho
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := x.property
  let s (a : Coord) : Space := ⟨Function.update x.val 0 a, n + 1, fun i hi ↦ by
    rw [Function.update_of_ne (show i ≠ 0 by omega)]
    exact hn i (by omega)⟩
  have hs : Continuous s := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    by_cases h : i = 0
    · simp only [h, Function.update_self]
      exact continuous_id
    simp only [Function.update_of_ne h]
    exact continuous_const
  have he : s (ev 0 x) = x := Subtype.ext (Function.update_eq_self _ _)
  refine Filter.mem_of_superset ((ho.preimage hs).mem_nhds
    (show ev 0 x ∈ s ⁻¹' U by rw [mem_preimage, he]; exact hx)) ?_
  exact fun a ha ↦ ⟨s a, ha, by simp only [ev, Function.update_self, s]⟩

theorem piCharacter_finOrdinalPower : ℵ₁ ≤ piCharacter Space :=
  piCharacter_omegaOnePlusOne.trans
    (piCharacter_le_of_isOpenMap open_ev (continuous_ev _) leftInverse_axis.surjective)

assert_standard_axioms piCharacter_finOrdinalPower
assert_standard_axioms lindelofDegree_upper_discReal

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardStoneTips
section _Consolidated_019

/-!
# A countable discrete core with ultrafilter limits

If all free ultrafilters occur among the traces, the characters of the
added points cannot be bounded below the continuum. Such a bound would
also apply throughout the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter StrongUltrafilter

theorem mk_free : #Free = 2 ^ 𝔠 := by
  have h (u : StoneCechRemainder) : (u.val : Filter ℕ) ≤ cofinite := by
    rcases u.val.le_cofinite_or_eq_pure with he | ⟨n, hn⟩
    · exact he
    exact (u.property ⟨n, hn.symm⟩).elim
  let f := fun u : StoneCechRemainder ↦ (⟨u.val, h u⟩ : Free)
  have hi : Function.Injective f := fun _ _ he ↦ Subtype.ext (congrArg (fun v : Free ↦ v.val) he)
  refine le_antisymm ?_ (StoneCechRemainder.cardinality.ge.trans (mk_le_of_injective hi))
  exact (mk_subtype_le _).trans_eq (by rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0])

/-- A common infinite bound for the bases of all free ultrafilters
on ℕ bounds the character of βℕ, so it is at least the continuum. -/
theorem continuum_le_of_free {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (h : ∀ p : Free, ultraCharacter p.val ≤ κ) : 𝔠 ≤ κ := by
  refine beta_nat_tightness.trans ((tightness_le_character _).trans ?_)
  rw [character_le_iff hk]
  intro u
  rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
  · obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff u).mp (h ⟨u, hu⟩)
    let W (A : Set ℕ) := {v : Ultrafilter ℕ | A ∈ v}
    refine ⟨W '' B, ?_, ?_, mk_image_le.trans hc⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨ultrafilter_isOpen_basic b, hb b hB⟩
    intro V ho hx
    obtain ⟨_, ⟨A, rfl⟩, hA, hsub⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx ho
    obtain ⟨b, hB, hbA⟩ := hs A hA
    exact ⟨W b, mem_image_of_mem _ hB, fun v hv ↦ hsub (mem_of_superset hv hbA)⟩
  exact ⟨{{pure n}}, by simpa using isOpen_singleton_pure ℕ n,
    fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

/-- Countable open neighbourhoods yield local bases of size at most continuum. -/
theorem character_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    character X ≤ 𝔠 := by
  rw [character_le_iff aleph0_le_continuum]
  intro x
  obtain ⟨V, ho, hx, hc⟩ := h x
  let B := {b : Set X | IsOpen b ∧ x ∈ b ∧ b ⊆ V}
  refine ⟨B, fun _ hb ↦ ⟨hb.1, hb.2.1⟩, fun U hU hxU ↦
    ⟨V ∩ U, ⟨ho.inter hU, ⟨hx, hxU⟩, inter_subset_left⟩, inter_subset_right⟩, ?_⟩
  have hs : B ⊆ 𝒫 V := fun _ hb ↦ hb.2.2
  refine (mk_le_mk_of_subset hs).trans ?_
  rw [mk_powerset, ← two_power_aleph0]
  exact power_le_power_left (by norm_num) (le_aleph0_iff_set_countable.mpr hc)

/-- A countable discrete core and labelled points with prescribed trace filters. -/
structure Tips (X A : Type) [TopologicalSpace X] where
  /-- Natural points. -/
  n : ℕ → X
  /-- Labelled points. -/
  t : A → X
  /-- Trace filters. -/
  F : A → Filter ℕ
  n_inj : Function.Injective n
  t_inj : Function.Injective t
  ne : ∀ i a, n i ≠ t a
  cover : ∀ x : X, (∃ i, x = n i) ∨ ∃ a, x = t a
  opens : ∀ U : Set X, IsOpen U ↔ ∀ a, t a ∈ U → n ⁻¹' U ∈ F a

namespace Tips

variable {X A : Type} [TopologicalSpace X] (s : Tips X A)

theorem open_tip (a : A) {B : Set ℕ} (hb : B ∈ s.F a) :
    IsOpen (insert (s.t a) (s.n '' B)) := by
  apply (s.opens _).mpr
  intro b h
  have he : b = a := s.t_inj (h.resolve_right (by
    rintro ⟨i, _, hi⟩
    exact s.ne i b hi))
  subst b
  exact mem_of_superset hb fun _ hi ↦ mem_insert_of_mem _ (mem_image_of_mem _ hi)

include s in
theorem neighbourhoods (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  rcases s.cover x with ⟨i, rfl⟩ | ⟨a, rfl⟩
  · exact ⟨{s.n i}, (s.opens _).mpr fun a h ↦ ((s.ne i a) (mem_singleton_iff.mp h).symm).elim,
      mem_singleton _, countable_singleton _⟩
  exact ⟨_, s.open_tip a univ_mem, mem_insert _ _, (countable_univ.image s.n).insert _⟩

theorem closed : IsClosed (range s.t) :=
  isOpen_compl_iff.mp ((s.opens _).mpr fun a h ↦ (h (mem_range_self a)).elim)

theorem discrete : IsDiscrete (range s.t) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  refine ⟨_, s.open_tip a univ_mem, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_insert _ _, mem_range_self _⟩)⟩
  rintro _ ⟨h, b, rfl⟩
  exact h.resolve_right (by rintro ⟨i, _, he⟩; exact s.ne i b he)

include s in
theorem extent : #A ≤ Cardinals.extent X := by
  rw [← mk_range_eq _ s.t_inj]
  exact mk_le_extent s.closed s.discrete

theorem character (h : ∀ p : Free, ∃ a, s.F a = p.val.toFilter) :
    Cardinals.character X = 𝔠 := by
  refine le_antisymm (character_le_of_countable_neighbourhoods s.neighbourhoods)
    (continuum_le_of_free (aleph0_le_character _) ?_)
  intro p
  obtain ⟨a, ha⟩ := h p
  refine ultraCharacter_le_character_of_trace p.val s.n (s.t a)
    (fun V ho hx ↦ by
      change s.n ⁻¹' V ∈ p.val.toFilter
      rw [← ha]
      exact (s.opens _).mp ho a hx) ?_
  intro B hB
  refine ⟨_, s.open_tip a (B := B) (ha.symm ▸ (show B ∈ p.val.toFilter from hB)),
    mem_insert _ _, fun i hi ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := hi.resolve_left (s.ne i a)
  exact s.n_inj he ▸ hj

end Tips

assert_standard_axioms Tips.character
assert_standard_axioms mk_free

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardStoneWilansky
section _Consolidated_020

/-!
# Strong and Wilansky ultrafilter spaces

In both spaces a closed discrete family of size 2^𝔠 is attached to
a countable isolated core. Every free ultrafilter occurs as a trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

section Strong

open StrongUltrafilter

private def strong_tips : Tips StrongUltrafilter Free where
  n := nat
  t := free
  F u := u.val.toFilter
  n_inj := nat_injective
  t_inj := free_injective
  ne := nat_ne_free
  cover := by rintro (i | u); exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨u, rfl⟩]
  opens _ := isOpen_iff

theorem strong_extent : 2 ^ 𝔠 ≤ extent StrongUltrafilter := mk_free.ge.trans strong_tips.extent

theorem strong_character : character StrongUltrafilter = 𝔠 :=
  strong_tips.character fun p ↦ ⟨p, rfl⟩

end Strong

open Spaces.WilanskyUltrafilterSpace

/-- The isolated points and ultrafilter tips of Wilansky’s space. -/
def wilanskyTips : Tips Space Label where
  n := nat
  t := tip
  F := traceFilter
  n_inj := Sum.inl_injective
  t_inj := Sum.inr_injective
  ne := fun _ _ ↦ Sum.inl_ne_inr
  cover := by rintro (i | u); exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨u, rfl⟩]
  opens _ := Iff.rfl

private theorem power_inf : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (cantor _).le

private theorem mk_label : #Label = 2 ^ 𝔠 := by
  rw [mk_option, mk_prod, lift_id, lift_id, mk_free, mk_nat, mul_aleph0_eq power_inf,
    add_one_eq power_inf]

theorem wilansky_size : #Space = 2 ^ 𝔠 := by
  rw [mk_sum, lift_id, lift_id, mk_nat, mk_label, add_comm, add_eq_left power_inf power_inf]

theorem wilansky_extent : 2 ^ 𝔠 ≤ extent Space := mk_label.ge.trans wilanskyTips.extent

theorem wilansky_character : character Space = 𝔠 :=
  wilanskyTips.character fun p ↦ ⟨some (p, 0), rfl⟩

theorem wilansky_pseudocharacter : pseudocharacter Space ≤ ℵ₀ := by
  have : UniqueSequentialLimitsSpace Space := Spaces.WilanskyUltrafilterSpace.unique
  have : T1Space Space := t1Space_of_uniqueSequentialLimitsSpace
  exact pseudocharacter_le_of_countable_neighbourhoods wilanskyTips.neighbourhoods

theorem opcWilansky_size : #(OnePoint Space) = 2 ^ 𝔠 := by
  change #(Option Space) = _
  rw [mk_option, wilansky_size, add_one_eq power_inf]

theorem opcWilansky_spread : 2 ^ 𝔠 ≤ spread (OnePoint Space) :=
  wilansky_extent.trans ((extent_le_spread _).trans
    (spread_le_of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding))

open _root_.OnePoint

private theorem compact_finite {K : Set Space} (hc : IsClosed K) (hk : IsCompact K) :
    K.Finite := by
  have hf := (hk.inter_right wilanskyTips.closed).finite
    (wilanskyTips.discrete.mono inter_subset_right)
  apply (((finite_trace hc hk).image nat).union hf).subset
  intro x hx
  rcases wilanskyTips.cover x with ⟨n, rfl⟩ | ⟨a, rfl⟩
  · exact Or.inl ⟨n, hx, rfl⟩
  exact Or.inr ⟨hx, mem_range_self a⟩

private theorem finite_compl (U : Set (OnePoint Space)) (ho : IsOpen U) (hx : ∞ ∈ U) :
    Uᶜ.Finite := by
  obtain ⟨hc, hk⟩ := (OnePoint.isOpen_iff_of_mem hx).mp ho
  apply ((compact_finite hc hk).image OnePoint.some).subset
  intro y hy
  cases y with
  | infty => exact (hy hx).elim
  | coe x => exact ⟨x, hy, rfl⟩

instance wilansky_t1 : T1Space Space := by
  have : UniqueSequentialLimitsSpace Space := Spaces.WilanskyUltrafilterSpace.unique
  exact t1Space_of_uniqueSequentialLimitsSpace

theorem opcWilansky_pseudocharacter :
    2 ^ 𝔠 ≤ pseudocharacter (OnePoint Space) := by
  rw [← opcWilansky_size]
  have := wilansky_t1
  exact mk_le_pseudocharacter ∞ fun U ho hx ↦ (finite_compl U ho hx).countable

theorem opcWilansky_character : character (OnePoint Space) ≤ 2 ^ 𝔠 := by
  rw [← opcWilansky_size]
  have := wilansky_t1
  have hk := power_inf.trans_eq opcWilansky_size.symm
  rw [character_le_iff hk]
  intro x
  cases x with
  | coe x =>
    have hle := wilansky_character.trans_le ((cantor 𝔠).le.trans_eq opcWilansky_size.symm)
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp hle x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    have : Infinite (OnePoint Space) := aleph0_le_mk_iff.mp hk
    let f (s : Finset (OnePoint Space)) := (s : Set (OnePoint Space))ᶜ
    refine ⟨f '' {s : Finset (OnePoint Space) | ∞ ∉ s}, ?_, ?_,
      mk_image_le.trans ((mk_set_le _).trans_eq (mk_finset_of_infinite _))⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨s.finite_toSet.isClosed.isOpen_compl, hs⟩
    intro U ho hu
    have hf := finite_compl U ho hu
    refine ⟨f hf.toFinset, mem_image_of_mem f ?_, ?_⟩
    · simpa only [mem_ofPred_eq, Finite.mem_toFinset, mem_compl_iff, not_not] using hu
    simp only [Finite.coe_toFinset, compl_compl, Std.le_refl, f]

theorem opcWilansky_tightness : tightness (OnePoint Space) ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro A x hx
  cases x with
  | coe x =>
    obtain ⟨V, ho, hxV, hc⟩ := wilanskyTips.neighbourhoods x
    let W := OnePoint.some '' V
    refine ⟨W ∩ A, inter_subset_right,
      le_aleph0_iff_set_countable.mpr ((hc.image _).mono inter_subset_left),
      mem_closure_iff.mpr ?_⟩
    intro U hU hxU
    obtain ⟨y, ⟨hyU, hyV⟩, hy⟩ := mem_closure_iff.mp hx _
      (hU.inter (OnePoint.isOpen_image_coe.mpr ho)) ⟨hxU, mem_image_of_mem _ hxV⟩
    exact ⟨y, hyU, hyV, hy⟩
  | infty =>
    by_cases hf : A.Finite
    · exact ⟨A, Subset.rfl, le_aleph0_iff_set_countable.mpr hf.countable, hx⟩
    obtain ⟨B, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hf
    refine ⟨B, hs, le_aleph0_iff_set_countable.mpr hc, mem_closure_iff.mpr ?_⟩
    intro U ho hu
    by_contra hn
    exact hi ((finite_compl U ho hu).subset fun y hy h ↦ hn ⟨y, h, hy⟩)

assert_standard_axioms opcWilansky_tightness
assert_standard_axioms opcWilansky_character
assert_standard_axioms strong_character
assert_standard_axioms wilansky_character
assert_standard_axioms opcWilansky_spread

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_020

-- Source: TopologyByExample.Cardinals.StandardNatPower
section _Consolidated_021

/-!
# Large powers of the discrete naturals

A closed discrete family of size 𝔠 in ℕ^𝔠 yields one of size 2^𝔠 in
ℕ^(2^𝔠). The new codes record a coordinate witnessing disagreement
with each alternative. Bounded alphabets suffice to compute density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace NatPower

open NaturalsContinuumPower

private abbrev Index := unitInterval ⊕ (Set unitInterval × unitInterval)

private theorem mk_index : #Index ≤ #(Set unitInterval) := by
  simp only [mk_sum, mk_prod, lift_id, mk_set, mk_unitInterval]
  have hc := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (add_le_add (cantor 𝔠).le
    ((mul_le_mul' le_rfl (cantor 𝔠).le).trans_eq (mul_eq_self hc))).trans_eq (add_eq_self hc)

private theorem exists_coord (A B : Set unitInterval) :
    ∃ i, (i ∈ A ↔ i ∈ B) → A = B := by
  by_contra! h
  have he : A = B := Set.ext (fun i ↦ (h i).1)
  exact (h 0).2 he

private def coord (A B : Set unitInterval) := (exists_coord A B).choose

private def code (A : Set unitInterval) : Index → ℕ := by
  classical
  exact Sum.elim (fun i ↦ if i ∈ A then 1 else 0) (fun p ↦ distanceCode (coord A p.1) p.2)

private theorem code_one {A : Set unitInterval} {i : unitInterval} :
    code A (.inl i) = 1 ↔ i ∈ A := by
  classical
  simp only [code, Sum.elim_inl, ite_eq_left_iff, zero_ne_one, imp_false, Decidable.not_not]

private theorem injective : Function.Injective code :=
  fun _ _ he ↦ Set.ext (fun _ ↦ code_one.symm.trans (he ▸ code_one))

/-- A coordinate in the block addressed by a possible limit and one bit
of the original subset suffice to isolate a single candidate. -/
private theorem isolate {y : Index → ℕ} (hy : y ∈ closure (range code)) :
    ∃ U, IsOpen U ∧ y ∈ U ∧ U ∩ range code = {y} := by
  let B := {i | y (.inl i) = 1}
  let block (x : Index → ℕ) (j : unitInterval) := x (.inr (B, j))
  have hc : Continuous block := continuous_pi (fun _ ↦ continuous_apply _)
  have hr : block y ∈ range distanceCode := by
    refine (closure_minimal ?_ (isClosed_range_distanceCode.preimage hc)) hy
    rintro _ ⟨A, rfl⟩
    exact ⟨coord A B, rfl⟩
  obtain ⟨i, hi⟩ := hr
  have hz : y (.inr (B, i)) = 0 :=
    (congrFun hi i).symm.trans ((distanceCode_eq_zero_iff i i).mpr rfl)
  classical
  let F : Finset Index := {.inl i, .inr (B, i)}
  let U := DiscreteNaturalsPower.cylinder y F
  have ho : IsOpen U := DiscreteNaturalsPower.isOpen_cylinder _ _
  have hu : y ∈ U := DiscreteNaturalsPower.mem_cylinder _ _
  have hs : U ∩ range code ⊆ {code B} := by
    rintro _ ⟨hx, A, rfl⟩
    have hx := DiscreteNaturalsPower.mem_cylinder_iff.mp hx
    have hδ : coord A B = i := (distanceCode_eq_zero_iff _ _).mp
      ((hx (.inr (B, i)) (by simp [F])).trans hz)
    have he : i ∈ A ↔ i ∈ B := code_one.symm.trans
      (Iff.of_eq (congrArg (· = 1) (hx (.inl i) (by simp [F]))))
    have hAB : A = B := (exists_coord A B).choose_spec (by
      change coord A B ∈ A ↔ coord A B ∈ B
      rw [hδ]
      exact he)
    exact congrArg code hAB
  have he : y = code B := by
    by_contra hn
    obtain ⟨z, ⟨hzU, hzB⟩, hzC⟩ := mem_closure_iff.mp hy _
      (ho.inter isClosed_singleton.isOpen_compl) ⟨hu, hn⟩
    exact hzB (hs ⟨hzU, hzC⟩)
  rw [← he] at hs
  exact ⟨U, ho, hu, Subset.antisymm hs (singleton_subset_iff.mpr
    ⟨hu, he.symm ▸ mem_range_self _⟩)⟩

private theorem closed_code : IsClosed (range code) := by
  rw [← closure_subset_iff_isClosed]
  intro y hy
  obtain ⟨U, _, _, he⟩ := isolate hy
  exact (show y ∈ U ∩ range code from he.symm ▸ mem_singleton _).2

private theorem discrete_code : IsDiscrete (range code) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro y hy
  obtain ⟨U, ho, _, he⟩ := isolate (subset_closure hy)
  exact ⟨U, ho, he⟩

theorem extent_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ extent NaturalsSupercontinuumPower := by
  obtain ⟨e⟩ := mk_index
  obtain ⟨_, he⟩ := DiscreteNaturalsPower.exists_isClosedEmbedding e
  refine le_trans ?_ (extent_le_of_isClosedEmbedding he)
  rw [← mk_unitInterval, ← mk_set, ← mk_range_eq _ injective]
  exact mk_le_extent closed_code discrete_code

open DiscreteNaturalsPower

private theorem density_aux : density (Set ℝ → ℕ) ≤ logPower := by
  have hκ := aleph0_lt_aleph_one.le.trans aleph_one_le_logPower
  choose D hd hb using fun n : ℕ ↦ (density_le_iff hκ).mp (density_power (Fin (n + 2))).le
  let f (n : ℕ) (x : Set ℝ → Fin (n + 2)) (i : Set ℝ) := (x i).val
  have hc (n : ℕ) : Continuous (f n) :=
    continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i)
  rw [density_le_iff hκ]
  refine ⟨⋃ n, f n '' D n, ?_, (mk_iUnion_le _).trans
    ((mul_le_mul' (mk_nat.trans_le hκ) (ciSup_le' fun n ↦
      mk_image_le.trans (hb n))).trans_eq (mul_eq_self hκ))⟩
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨F, hs⟩ := exists_cylinder ho hx
  let n := F.sup x
  have hu : (f n ⁻¹' U).Nonempty := by
    refine ⟨fun i ↦ ⟨min (x i) n, lt_of_le_of_lt (min_le_right _ _) (by omega)⟩, hs ?_⟩
    rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    exact min_eq_left (Finset.le_sup (f := x) hi)
  obtain ⟨z, hz, hz'⟩ := (hd n).inter_open_nonempty _ (ho.preimage (hc n)) hu
  exact ⟨_, hz, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz'⟩⟩

theorem density_super : density NaturalsSupercontinuumPower = logPower := by
  apply le_antisymm
  · obtain ⟨e⟩ : Nonempty (Set unitInterval ≃ Set ℝ) := by
      apply Cardinal.eq.mp
      rw [mk_set, mk_set, mk_unitInterval, mk_real]
    exact (density_homeomorph (Homeomorph.piCongrLeft (Y := fun _ ↦ ℕ) e)).trans_le density_aux
  unfold logPower
  apply csInf_le'
  have ht := mk_le_tightness_power (Set unitInterval) ℕ
  rw [mk_set, mk_unitInterval] at ht
  exact ht.trans ((tightness_le_character _).trans
    ((character_le_weight _).trans (weight_le_two_pow_density _)))

theorem weight_super : weight NaturalsSupercontinuumPower ≤ 2 ^ 𝔠 :=
  weight_power_le (by rw [mk_set, mk_unitInterval]) ((weight_eq_aleph0_iff.mpr
    inferInstance).trans_le (aleph0_le_continuum.trans (cantor 𝔠).le))

theorem piCharacter_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ piCharacter NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using (coords_le_power (Set unitInterval) ℕ).2.1

theorem pseudocharacter_super :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ pseudocharacter NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using (coords_le_power (Set unitInterval) ℕ).2.2

theorem tightness_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ tightness NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using mk_le_tightness_power (Set unitInterval) ℕ

theorem piCharacter_nat : 𝔠 ≤ piCharacter NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℕ).2.1

theorem pseudocharacter_nat : 𝔠 ≤ pseudocharacter NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℕ).2.2

theorem tightness_nat : 𝔠 ≤ tightness NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (mk_le_tightness_power unitInterval ℕ)

theorem extent_real : 𝔠 ≤ extent RealsContinuumPower :=
  (continuum_le_extent_of_exists_closed_discrete closedDiscreteContinuum).trans
    (extent_le_of_isClosedEmbedding RealsContinuumPower.isClosedEmbedding_naturals)

theorem piCharacter_real : 𝔠 ≤ piCharacter RealsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℝ).2.1

theorem pseudocharacter_real : 𝔠 ≤ pseudocharacter RealsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℝ).2.2

theorem tightness_real : 𝔠 ≤ tightness RealsContinuumPower :=
  mk_unitInterval.ge.trans (mk_le_tightness_power unitInterval ℝ)

assert_standard_axioms extent_super
assert_standard_axioms density_super
assert_standard_axioms extent_real

end NatPower

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_021

-- Source: TopologyByExample.Cardinals.StandardTreeProducts
section _Consolidated_022

/-!
# Rigid attachments of the natural power and βℕ

At each level of the tree, requiring child labels above a prescribed
threshold gives an open set. A π-base supplies enough choices of
children to dominate every threshold function. An open dense tree
in either attachment then determines its π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace RigidTreeAttachment CardinalCharacteristics

namespace TreeLayer

open Kannan

private def high (g : ℕ → ℕ) : Node → Prop
  | [] => True
  | a :: x => g x.length < a.1 ∧ high g x

private theorem high_open (g : ℕ → ℕ) :
    IsOpen {x : RigidTreeLayer.X | high g x} := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  exact (Kannan.late 0 x (g x.length)).mono (fun _ h ↦ ⟨h, hx⟩)

private theorem at_depth {U : Set RigidTreeLayer.X} (ho : IsOpen U) {x : Node}
    (hx : x ∈ U) {n : ℕ} (hn : x.length ≤ n) : ∃ y : Node, y ∈ U ∧ y.length = n := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨x, hx, rfl⟩
  | succ n _ ih =>
    obtain ⟨y, hy, he⟩ := ih
    obtain ⟨d, hd⟩ := (RigidTreeLayer.isOpen_iff_treeOpen.mp ho y hy).exists
    exact ⟨d :: y, hd, by simp [he]⟩

private theorem exists_bound {U : Set RigidTreeLayer.X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ g, U ⊆ {x | high g x} → g ≤ᶠ[atTop] f := by
  obtain ⟨x, hx⟩ := hne
  have h (n : ℕ) : ∃ m : ℕ, ∀ g, U ⊆ {x | high g x} → List.length x ≤ n → g n ≤ m := by
    by_cases hn : List.length x ≤ n
    · obtain ⟨y, hy, he⟩ := at_depth ho hx hn
      obtain ⟨d, hd⟩ := (RigidTreeLayer.isOpen_iff_treeOpen.mp ho y hy).exists
      refine ⟨d.1, fun g hs _ ↦ ?_⟩
      have hh : high g (d :: y) := hs hd
      rw [← he]
      exact hh.1.le
    exact ⟨0, fun _ _ he ↦ (hn he).elim⟩
  choose f hf using h
  exact ⟨f, fun g hs ↦ (eventually_ge_atTop (List.length x)).mono fun n hn ↦ hf n g hs hn⟩

theorem piWeight_lower : dominatingNumber ≤ piWeight RigidTreeLayer.X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight RigidTreeLayer.X
  choose f hf using fun b : B ↦ exists_bound (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hm, hs⟩ := hr _ (high_open g) ⟨[], trivial⟩
  exact ⟨_, mem_range_self ⟨b, hm⟩, hf ⟨b, hm⟩ g hs⟩

theorem piWeight_eq_piCharacter (X : Type) [TopologicalSpace X] [SeparableSpace X] :
    piWeight X = piCharacter X := by
  rw [piWeight_eq_max_density_piCharacter, density_eq_aleph0_iff.mpr inferInstance,
    max_eq_right (aleph0_le_piCharacter X)]

theorem piCharacter_lower : dominatingNumber ≤ piCharacter RigidTreeLayer.X :=
  piWeight_lower.trans_eq (piWeight_eq_piCharacter _)

theorem piWeight_layer : piWeight RigidTreeLayer.X = piCharacter RigidTreeLayer.X :=
  piWeight_eq_piCharacter _

/-- The open, dense layer retains exactly its π-weight under attachment. -/
theorem piWeight_attachment (Z : Type) [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z] :
    piWeight (Space Z) = piWeight RigidTreeLayer.X := by
  apply le_antisymm
  · rw [piWeight_le_iff (aleph0_le_piWeight _)]
    obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight RigidTreeLayer.X
    refine ⟨image Space.tree '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨U, hu, rfl⟩
      exact ⟨tree_openEmbedding.isOpenMap _ (ho _ hu).1, (ho _ hu).2.image _⟩
    intro U hu hne
    obtain ⟨x, hx⟩ := (tree_dense (Z := Z)).exists_mem_open hu hne
    obtain ⟨V, hv, hs⟩ := hr _ (hu.preimage tree_openEmbedding.continuous) ⟨x, hx⟩
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩
  rw [piWeight_eq_piCharacter, piWeight_eq_piCharacter]
  exact piCharacter_le_openEmbedding tree_openEmbedding

private theorem size_attachment (Z : Type) [Infinite Z] : #(Space Z) = #Z := by
  let f : Z ⊕ Tree → Space Z := Sum.elim Space.base Space.tree
  have hf : Function.Surjective f := by
    rintro (z | t)
    · exact ⟨.inl z, rfl⟩
    exact ⟨.inr t, rfl⟩
  apply le_antisymm ((mk_le_of_surjective hf).trans ?_)
    (mk_le_of_injective (f := Space.base) (fun _ _ h ↦ Space.base.inj h))
  rw [mk_sum, lift_id, lift_id, mk_eq_aleph0 Tree, add_eq_left (aleph0_le_mk _) (aleph0_le_mk _)]

theorem size_power : #Power = 2 ^ 𝔠 :=
  (size_attachment _).trans NaturalsContinuumPower.cardinality

theorem extent_power : 𝔠 ≤ extent Power :=
  (continuum_le_extent_of_exists_closed_discrete
    NaturalsContinuumPower.closedDiscreteContinuum).trans
      (extent_le_of_isClosedEmbedding base_closedEmbedding)

theorem pseudocharacter_power : 𝔠 ≤ pseudocharacter Power :=
  NatPower.pseudocharacter_nat.trans (pseudocharacter_le_injection
    base_closedEmbedding.continuous base_closedEmbedding.injective)

theorem tightness_power : 𝔠 ≤ tightness Power :=
  NatPower.tightness_nat.trans (tightness_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem piWeight_power : piWeight Power = piCharacter Power := piWeight_eq_piCharacter _

theorem piWeight_power_lower : dominatingNumber ≤ piWeight Power :=
  piWeight_lower.trans_eq (piWeight_attachment _).symm

theorem size_stone : #Stone = 2 ^ 𝔠 := by
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  rw [size_attachment, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

theorem spread_stone : 𝔠 ≤ spread Stone :=
  beta_nat_spread.trans (spread_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem pseudocharacter_stone : 𝔠 ≤ pseudocharacter Stone :=
  beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans (pseudocharacter_le_injection
      base_closedEmbedding.continuous base_closedEmbedding.injective)))

theorem tightness_stone : 𝔠 ≤ tightness Stone :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem piWeight_stone : piWeight Stone = piCharacter Stone := piWeight_eq_piCharacter _

theorem piWeight_stone_lower : dominatingNumber ≤ piWeight Stone :=
  piWeight_lower.trans_eq (piWeight_attachment _).symm

assert_standard_axioms piWeight_lower
assert_standard_axioms piWeight_attachment
assert_standard_axioms size_stone

end TreeLayer

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_022
