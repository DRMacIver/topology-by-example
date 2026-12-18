/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Instances.Shrink
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar
public import Mathlib.Analysis.Real.OfDigits

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer035`

DAG-level domain-clustered bundle of 13 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactCover/WitnessArc.lean
section _Consolidated_001

/-!
# A one-parameter subgroup with many limits of powers

Code a subset of the naturals by the base-five fraction with digits 1 and 3.
Raising the corresponding circle element to the fifth power shifts the code.
The two possible leading digits give disjoint closed arcs. Hence the ultrafilter
limits of successive fifth powers recover the ultrafilter, coordinate by coordinate.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactCover

open Set Filter Topology Cardinal Real
noncomputable section

open scoped Classical in
private def digit (s : Set ℕ) (n : ℕ) : Fin 5 := if n ∈ s then 1 else 3

private def val (s : Set ℕ) (n : ℕ) := ofDigits fun i ↦ digit s (i+n)

private theorem step (s : Set ℕ) (n : ℕ) :
    5 * val s n = (digit s n).val + val s (n+1) := by
  have h := ofDigits_eq_sum_add_ofDigits (fun i ↦ digit s (i+n)) 1
  norm_num [ofDigitsTerm, Nat.add_right_comm _ 1 n, Nat.add_assoc, Nat.add_comm 1 n] at h
  unfold val
  rw [h]
  ring

/-- The real parameters for a circle coordinate indexed by a subset of the naturals. -/
public def angle (s : Set ℕ) : ℝ := 2 * π * val s 0

private theorem shift (s : Set ℕ) (n : ℕ) :
    Circle.exp (angle s) ^ (5^n : ℕ) = Circle.exp (2 * π * val s n) := by
  induction n with
  | zero => simp only [angle, pow_zero, pow_one]
  | succ n ih =>
    rw [pow_succ, pow_mul, ih, ← Circle.exp_natCast_mul]
    push_cast
    rw [mul_left_comm, step, mul_add, Circle.exp_add]
    have h : Circle.exp (2 * π * (digit s n).val) = 1 := by
      exact_mod_cast Circle.exp_two_pi_mul_int ((digit s n).val : ℤ)
    rw [h, one_mul]

private def arc (i : ℝ) := Circle.exp '' Icc (2 * π * i / 5) (2 * π * (i+1) / 5)

private theorem closed_arc (i : ℝ) : IsClosed (arc i) :=
  (isCompact_Icc.image Circle.exp.continuous).isClosed

private theorem separate : Disjoint (arc 1) (arc 3) := by
  apply disjoint_left.mpr
  rintro _ ⟨x, ⟨hx, hx'⟩, rfl⟩ ⟨y, ⟨hy, hy'⟩, he⟩
  have h := Circle.exp_injOn_Icc (a := 2*π/5) (b := 8*π/5) (by linarith [pi_pos])
    (show y ∈ _ from ⟨by linarith [pi_pos], by linarith⟩)
    (show x ∈ _ from ⟨by linarith, by linarith [pi_pos]⟩) he
  linarith [pi_pos]

private theorem code (s : Set ℕ) (n : ℕ) :
    Circle.exp (angle s) ^ (5^n : ℕ) ∈ arc (digit s n).val := by
  rw [shift]
  refine ⟨_, ⟨?_, ?_⟩, rfl⟩
  · have h : 0 ≤ val s (n+1) := ofDigits_nonneg _
    nlinarith [mul_nonneg (show 0 ≤ 2 * π by positivity)
      (show 0 ≤ 5 * val s n - (digit s n).val by linarith [step s n])]
  · have h : val s (n+1) ≤ 1 := ofDigits_le_one _
    nlinarith [mul_nonneg (show 0 ≤ 2 * π by positivity)
      (show 0 ≤ (digit s n).val + 1 - 5 * val s n by linarith [step s n])]

/-- A subset of the torus containing the limits of these powers has size above continuum. -/
public theorem many_limits (Y : Set (Set ℕ → Circle))
    (h : ∀ p : Ultrafilter ℕ, ∃ y ∈ Y, ∀ s : Set ℕ,
      Tendsto (fun n : ℕ ↦ Circle.exp (angle s) ^ (5^n : ℕ)) p (𝓝 (y s))) :
    𝔠 < #Y := by
  choose f hf ht using h
  have hinj : Function.Injective (fun p ↦ (⟨f p, hf p⟩ : Y)) := by
    intro p q e
    have he : f p = f q := congrArg Subtype.val e
    have aux (u v : Ultrafilter ℕ) (huv : f u = f v) (s : Set ℕ) (hs : s ∈ u) : s ∈ v := by
      by_contra hn
      have hl : f u s ∈ arc 1 := by
        apply (closed_arc _).mem_of_tendsto (ht u s)
        filter_upwards [show ∀ᶠ n in (u : Filter ℕ), n ∈ s from hs] with n hns
        simpa only [digit, hns, ↓reduceIte, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.one_mod,
            Nat.cast_one] using code s n
      have hr : f v s ∈ arc 3 := by
        apply (closed_arc _).mem_of_tendsto (ht v s)
        filter_upwards [show ∀ᶠ n in (v : Filter ℕ), n ∉ s from
          Ultrafilter.compl_mem_iff_notMem.mpr hn]
          with n hns
        simpa only [digit, hns, ↓reduceIte, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.reduceMod,
            Nat.cast_ofNat] using code s n
      rw [huv] at hl
      exact disjoint_left.mp separate hl hr
    exact Ultrafilter.ext fun s ↦ ⟨aux p q he s, aux q p he.symm s⟩
  have hle := mk_le_of_injective hinj
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at hle
  exact (cantor 𝔠).trans_le hle

end
end TopologyByExample.OpenProblems.Solutions.CompactCover

end _Consolidated_001

-- Source: TbeOp0454/Collision.lean
section _Consolidated_002

/-!
# A common pair for countably many countable partitions

For the matrix obstruction to countable tightness in TBE-OP-0454, the values of a
countable family of rows at a fixed index can be encoded by a sequence of naturals.
An extra coordinate records the bit coming from a lift of the diagonal matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0454

open Set Function

/-- A countable family of maps with countable ranges on the power set of Baire space
cannot separate all pairs, even with the help of one extra countable label. -/
theorem common_pair {D K Y : Type} [Countable D] [Countable K]
    (x : Set (ℕ → ℕ) → K) (row : D → Set (ℕ → ℕ) → Y)
    (h : ∀ d, (range (row d)).Countable) :
    ∃ i j, i ≠ j ∧ x i = x j ∧ ∀ d, row d i = row d j := by
  have : ∀ d, Countable (range (row d)) := fun d => (h d).to_subtype
  choose enc henc using fun d => Countable.exists_injective_nat (range (row d))
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat K
  obtain ⟨idx, hidx⟩ := Countable.exists_injective_nat D
  let labels (i : Set (ℕ → ℕ)) (d : D) := enc d ⟨row d i, mem_range_self i⟩
  let signature (i : Set (ℕ → ℕ)) : ℕ → ℕ :=
    fun n => Nat.casesOn n (code (x i)) (extend idx (labels i) 0)
  obtain ⟨i, j, eq, ne⟩ := not_injective_iff.mp (cantor_injective signature)
  refine ⟨i, j, ne, hcode (congrFun eq 0), fun d => ?_⟩
  have e : extend idx (labels i) 0 (idx d) = extend idx (labels j) 0 (idx d) :=
    congrFun eq (Nat.succ (idx d))
  rw [hidx.extend_apply, hidx.extend_apply] at e
  exact congrArg Subtype.val (henc d e)

end TopologyByExample.OpenProblems.Solutions.TbeOp0454

end

end _Consolidated_002

-- Source: TbeOp1151/Bohr.lean
section _Consolidated_003

/-!
# Existence of the Bohr compactification in the original universe

For Wu's question about Bohr compactifications, the compact groups and the domain
must all belong to the same universe. The diagonal map into the product of all
compact Hausdorff targets initially gives a larger group. Its image closure embeds
as a set into the filters on the domain, so it has a copy in the required universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Filter Topology

/-- A point of the target is determined by the pullback of its neighborhood filter.
Density makes the pullback nontrivial, and its image has a unique limit. -/
private lemma small_of_dense {H : Type} {X : Type*} [TopologicalSpace X] [T2Space X]
    {f : H → X} (hf : DenseRange f) : Small.{0} X := by
  apply small_of_injective (f := fun x ↦ comap f (𝓝 x))
  intro x y he
  change comap f (𝓝 x) = comap f (𝓝 y) at he
  have : (comap f (𝓝 x)).NeBot := by
    rw [← map_neBot_iff f, map_comap]
    exact hf.nhdsWithin_neBot x
  exact tendsto_nhds_unique (f := f) (l := comap f (𝓝 x)) tendsto_comap
    (by rw [he]; exact tendsto_comap)

/-- Restrict a homomorphism to its image closure and take a copy in the domain universe.
The map back into the original target lets us retain all the coordinate projections. -/
private lemma small_image_closure {H : Type} [Group H] [TopologicalSpace H]
    {A : Type*} [Group A] [TopologicalSpace A] [IsTopologicalGroup A] [T2Space A]
    [CompactSpace A] (d : H →* A) (hd : Continuous d) :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (j : H →* B) (i : B →* A),
      IsTopologicalGroup B ∧ T2Space B ∧ CompactSpace B ∧ Continuous j ∧ DenseRange j ∧
        Continuous i ∧ ∀ h, i (j h) = d h := by
  let C := d.range.topologicalClosure
  have : CompactSpace C :=
    isCompact_iff_compactSpace.mp d.range.isClosed_topologicalClosure.isCompact
  let g := d.codRestrict C (fun h ↦ d.range.le_topologicalClosure ⟨h, rfl⟩)
  have hg : Continuous g := hd.subtype_mk _
  have hgd : DenseRange g := by
    intro x
    rw [closure_subtype, ← Set.range_comp]
    exact x.property
  have : Small.{0} C := small_of_dense hgd
  let e := Shrink.homeomorph.{0} C
  let m : Shrink.{0} C ≃* C := Shrink.mulEquiv
  let j := m.symm.toMonoidHom.comp g
  let i := C.subtype.comp m.toMonoidHom
  refine ⟨Shrink.{0} C, inferInstance, inferInstance, j, i, ?_, e.t2Space,
    e.compactSpace, e.continuous.comp hg, ?_, ?_, ?_⟩
  · exact IsInducing.isTopologicalGroup m e.symm.isInducing
  · exact e.surjective.denseRange.comp hgd e.continuous
  · exact continuous_subtypeVal.comp e.symm.continuous
  · intro h
    change (m (m.symm (g h))).val = d h
    rw [m.apply_symm_apply]
    rfl

/-- One factor of the product, including a chosen continuous homomorphism to it. -/
private structure Coordinate (H : Type) [Group H] [TopologicalSpace H] where
  K : Type
  [group : Group K]
  [topology : TopologicalSpace K]
  [topGroup : IsTopologicalGroup K]
  [hausdorff : T2Space K]
  [compact : CompactSpace K]
  hom : H →* K
  continuous : Continuous hom

attribute [local instance] Coordinate.group Coordinate.topology Coordinate.topGroup
  Coordinate.hausdorff Coordinate.compact

/-- Every topological group in `Type` has a Bohr compactification in `Type`, universal
for continuous homomorphisms into compact Hausdorff groups in this universe. -/
theorem exists_bohr (H : Type) [Group H] [TopologicalSpace H] :
    ∃ (B : Type) (_ : Group B) (_ : TopologicalSpace B) (j : H →* B),
      IsTopologicalGroup B ∧ T2Space B ∧ CompactSpace B ∧ Continuous j ∧ Dense (range j) ∧
        (∀ (K : Type) [Group K] [TopologicalSpace K] (f : H →* K),
          IsTopologicalGroup K → T2Space K → CompactSpace K → Continuous f →
          ∃! F : B →* K, Continuous F ∧ ∀ h : H, F (j h) = f h) := by
  let d : H →* ((c : Coordinate H) → c.K) := MonoidHom.pi fun c ↦ c.hom
  have hd : Continuous d := continuous_pi fun c ↦ c.continuous
  obtain ⟨B, _, _, j, i, hB, hT, hC, hj, hjd, hi, he⟩ := small_image_closure d hd
  refine ⟨B, inferInstance, inferInstance, j, hB, hT, hC, hj, hjd, ?_⟩
  intro K _ _ f hK hT' hC' hf
  let c : Coordinate H := { K := K, hom := f, continuous := hf }
  let F : B →* K := (Pi.evalMonoidHom (fun u : Coordinate H ↦ u.K) c).comp i
  have hF : Continuous F := (continuous_apply c).comp hi
  have hext : ∀ h : H, F (j h) = f h := fun h ↦ congrFun (he h) c
  refine ⟨F, ⟨hF, hext⟩, ?_⟩
  rintro F' ⟨hF', hext'⟩
  exact DFunLike.coe_injective (hjd.equalizer hF' hF
    (funext fun h ↦ (hext' h).trans (hext h).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end

end _Consolidated_003

-- Source: TbeOp1173/OpenMap.lean
section _Consolidated_004

/-!
# An openness criterion for homomorphisms of topological groups

Let `φ : G →* H` be a continuous homomorphism of topological groups with `H` Hausdorff. If the
image of some compact set `D ⊆ G` is a neighbourhood of `1` in `H`, then `φ` is an open map.

Proof: let `U` be an open neighbourhood of `1` in `G`. The saturation `φ⁻¹(φ(U))` is open, so
`D \ φ⁻¹(φ(U))` is compact, and so is its image, which is closed in `H` and misses `1`. Removing
it from `φ(D)` leaves a neighbourhood of `1` contained in `φ(U)`. Translating gives openness at
every point. This is a standard argument, written out here for use in the total-minimality proof
of the plane motion group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set

variable {G H : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

/-- A homomorphism of topological groups is open as soon as it maps neighbourhoods of `1` to
neighbourhoods of `1`. -/
theorem isOpenMap_of_image_mem_nhds_one (φ : G →* H)
    (h : ∀ U ∈ 𝓝 (1 : G), φ '' U ∈ 𝓝 (1 : H)) : IsOpenMap φ := by
  refine isOpenMap_iff_nhds_le.2 fun a ↦ ?_
  intro S hS
  rw [mem_map] at hS
  have h1 : (fun x ↦ a * x) ⁻¹' (φ ⁻¹' S) ∈ 𝓝 (1 : G) := by
    rw [← map_mul_left_nhds_one a] at hS
    exact hS
  have h2 := h _ h1
  rw [← map_mul_left_nhds_one (φ a)]
  refine mem_map.2 (mem_of_superset h2 ?_)
  rintro _ ⟨x, hx, rfl⟩
  simpa only [mem_preimage, map_mul] using hx

/-- **Openness criterion.** A continuous homomorphism of topological groups into a Hausdorff group
is open if the image of some compact set is a neighbourhood of `1`. -/
theorem isOpenMap_of_isCompact_image_mem_nhds [T2Space H] (φ : G →* H) (hφ : Continuous φ)
    {D : Set G} (hD : IsCompact D) (hDn : φ '' D ∈ 𝓝 (1 : H)) : IsOpenMap φ := by
  refine isOpenMap_of_image_mem_nhds_one φ fun U hU ↦ ?_
  obtain ⟨U₀, hU₀U, hU₀o, h1U₀⟩ := mem_nhds_iff.1 hU
  -- the saturation of `U₀` is open
  have hsat : IsOpen (φ ⁻¹' (φ '' U₀)) := by
    refine isOpen_iff_mem_nhds.2 fun g hg ↦ ?_
    obtain ⟨u, hu, hgu⟩ := hg
    have hc : Continuous fun x : G ↦ x * g⁻¹ * u := by fun_prop
    have hmem : (fun x : G ↦ x * g⁻¹ * u) ⁻¹' U₀ ∈ 𝓝 g :=
      (hU₀o.preimage hc).mem_nhds (by simpa only [mem_preimage, mul_inv_cancel, one_mul] using hu)
    refine mem_of_superset hmem fun x hx ↦ ⟨x * g⁻¹ * u, hx, ?_⟩
    simp only [map_mul, map_inv, hgu, inv_mul_cancel_right]
  have hC : IsCompact (φ '' (D \ φ ⁻¹' (φ '' U₀))) := (hD.diff hsat).image hφ
  have hnot : (1 : H) ∉ φ '' (D \ φ ⁻¹' (φ '' U₀)) := by
    rintro ⟨d, ⟨-, hd⟩, hd1⟩
    exact hd ⟨1, h1U₀, by simp only [map_one, hd1]⟩
  have hO : φ '' D ∩ (φ '' (D \ φ ⁻¹' (φ '' U₀)))ᶜ ∈ 𝓝 (1 : H) :=
    inter_mem hDn (hC.isClosed.isOpen_compl.mem_nhds hnot)
  refine mem_of_superset hO ?_
  rintro _ ⟨⟨d, hdD, rfl⟩, hnd⟩
  have : d ∈ φ ⁻¹' (φ '' U₀) := by
    by_contra hd
    exact hnd ⟨d, ⟨hdD, hd⟩, rfl⟩
  obtain ⟨u, hu, hud⟩ := this
  exact ⟨u, hU₀U hu, hud⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

end

end _Consolidated_004

-- Source: TbeOp1920/ShiftTopology.lean
section _Consolidated_005

/-!
# The free abelian group with the final topology of translated generators

For a compact Hausdorff space, its generators embed in the group; the topology is Hausdorff
because integration against continuous real functions separates finite integral combinations.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

/-- A generator of the free abelian group on a space. -/
@[expose] def atom {K : Type} (t : K) : K →₀ ℤ := Finsupp.single t 1

/-- A translate of the generating copy of the space. -/
@[expose] def shift {K : Type} (a : K →₀ ℤ) (t : K) : K →₀ ℤ := a + atom t

/-- The final topology of all translates of the generators. -/
@[expose, instance_reducible] def shiftTopology (K : Type) [TopologicalSpace K] :
    TopologicalSpace (K →₀ ℤ) where
  IsOpen U := ∀ a, IsOpen (shift a ⁻¹' U)
  isOpen_univ := fun _ => isOpen_univ
  isOpen_inter := fun U V hU hV a => (hU a).inter (hV a)
  isOpen_sUnion := by
    intro F hF a
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU => hF U hU a

variable {K : Type} [TopologicalSpace K]

/-- Every generating map is continuous. -/
theorem continuous_shift (a : K →₀ ℤ) :
    @Continuous K (K →₀ ℤ) _ (shiftTopology K) (shift a) := by
  let _ := shiftTopology K
  exact ⟨fun _ h => h a⟩

/-- A map on the free group is continuous if it is continuous on every translate of the
basis. -/
theorem continuous_of_shifts {Z : Type} [TopologicalSpace Z] (g : (K →₀ ℤ) → Z)
    (h : ∀ a, Continuous (g ∘ shift a)) : @Continuous _ _ (shiftTopology K) _ g := by
  let _ := shiftTopology K
  exact ⟨fun V hV a => (h a).isOpen_preimage V hV⟩

/-- Every translation acts continuously on the free abelian group. -/
theorem continuous_shift_add (a : K →₀ ℤ) :
    @Continuous _ _ (shiftTopology K) (shiftTopology K) (fun b => a + b) := by
  let _ : TopologicalSpace (K →₀ ℤ) := shiftTopology K
  apply continuous_of_shifts
  intro b
  have h := continuous_shift (a + b)
  change Continuous (fun t => (a + b) + atom t) at h
  simpa only [comp_def, shift, add_assoc] using h

/-- The map from the base space into the generators is continuous. -/
theorem continuous_atom : @Continuous K (K →₀ ℤ) _ (shiftTopology K) atom := by
  let _ := shiftTopology K
  have h := continuous_shift (0 : K →₀ ℤ)
  change Continuous (fun t => 0 + atom t) at h
  simpa only [zero_add] using h

omit [TopologicalSpace K] in
/-- Distinct generators are different as integer-valued functions. -/
theorem injective_atom : Injective (atom (K := K)) := by
  classical
  intro x y he
  by_contra h
  have := congrArg (fun z : K →₀ ℤ => z x) he
  simp only [atom, Finsupp.single_eq_same, ne_eq, Ne.symm h, not_false_eq_true,
      Finsupp.single_eq_of_ne', one_ne_zero] at this

private def weight (f : C(K, ℝ)) : (K →₀ ℤ) →+ ℝ := Finsupp.liftAddHom
  (fun x => ⟨⟨fun n : ℤ => (n : ℝ) * f x, by simp⟩, fun a b => by simp [add_mul]⟩)

private theorem weight_atom (f : C(K, ℝ)) (x : K) : weight f (atom x) = f x := by
  classical
  simp only [weight, atom, Finsupp.liftAddHom_apply, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
      Int.cast_zero, zero_mul, Finsupp.sum_single_index, Int.cast_one, one_mul]

private theorem continuous_weight (f : C(K, ℝ)) :
    @Continuous _ _ (shiftTopology K) _ (weight f) := by
  apply continuous_of_shifts
  intro a
  simp only [comp_def, shift, map_add, weight_atom]
  exact continuous_const.add f.continuous

/-- The final topology is Hausdorff when the base is normal and T1. -/
theorem t2_shiftTopology [NormalSpace K] [T1Space K] : @T2Space _ (shiftTopology K) := by
  classical
  let _ : TopologicalSpace (K →₀ ℤ) := shiftTopology K
  constructor
  intro a b hab
  let w := a - b
  have hw : w ≠ 0 := sub_ne_zero.mpr hab
  obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.mpr hw
  let E : Finset K := w.support.erase x
  obtain ⟨f, hE, h1, -⟩ := exists_continuous_zero_one_of_isClosed E.finite_toSet.isClosed
    (isClosed_singleton (x := x)) (disjoint_singleton_right.mpr (Finset.notMem_erase x _))
  have nz : weight f w ≠ 0 := by
    have eq : weight f w = (w x : ℝ) := by
      change (∑ z ∈ w.support, (w z : ℝ) * f z) = _
      rw [Finset.sum_eq_single x]
      · simp only [show f x = 1 from h1 rfl, mul_one]
      · intro z hz hzx
        simp only [show f z = 0 from hE (Finset.mem_erase.mpr ⟨hzx, hz⟩), mul_zero]
      · exact fun h => (h hx).elim
    rw [eq]
    exact_mod_cast Finsupp.mem_support_iff.mp hx
  apply separated_by_continuous (continuous_weight f)
  exact fun he => nz (by simp only [map_sub, he, sub_self, w])

end TopologyByExample.OpenProblems.Solutions.TbeOp1920

end

end _Consolidated_005

-- Source: TbeOp1944/CountableDecomposition.lean
section _Consolidated_006

/-!
# Every abelian group embeds in a direct sum of countable groups

We prove that every abelian group `A` admits an injective homomorphism into a direct sum
`⨁ i, C i` of countable abelian groups (`exists_injective_directSum`).

The usual route is through the structure theorem for divisible groups: `A` embeds in its divisible
hull, which is a direct sum of copies of `ℚ` and of Prüfer groups. We avoid the structure theorem.
The group `A` embeds in the divisible group `CharacterModule A → AddCircle (1 : ℚ)`, since
characters separate points. In any divisible abelian group `D`, a maximal independent family of
countable divisible subgroups (it exists by Zorn's lemma) generates `D`: its supremum `S` is
divisible, hence injective (Baer's criterion), so `S` is a retract of `D`; the kernel of a
retraction is divisible, and if it contained a nonzero element, the countable divisible subgroup
generated by iterated roots of that element could be added to the family. The independent family
then exhibits `D` as an internal direct sum of countable groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944.CountableDecomposition

universe u

variable {D : Type*} [AddCommGroup D]

/-- A `ℤ`-submodule is *divisible* if every element has an `n`-th root in it for each `n ≠ 0`. -/
def IsDivisibleSubmodule (N : Submodule ℤ D) : Prop :=
  ∀ x ∈ N, ∀ n : ℤ, n ≠ 0 → ∃ y ∈ N, n • y = x

/-- The supremum of divisible submodules is divisible. -/
theorem isDivisibleSubmodule_sSup {s : Set (Submodule ℤ D)}
    (h : ∀ N ∈ s, IsDivisibleSubmodule N) : IsDivisibleSubmodule (sSup s) := by
  intro x hx
  rw [sSup_eq_iSup'] at hx ⊢
  refine Submodule.iSup_induction _ (motive := fun x =>
    ∀ n : ℤ, n ≠ 0 → ∃ y ∈ ⨆ N : s, (N : Submodule ℤ D), n • y = x) hx ?_ ?_ ?_
  · intro N x hx n hn
    obtain ⟨y, hy, rfl⟩ := h N N.property x hx n hn
    exact ⟨y, Submodule.mem_iSup_of_mem N hy, rfl⟩
  · exact fun n _ => ⟨0, zero_mem _, smul_zero n⟩
  · intro x y hx hy n hn
    obtain ⟨a, ha, rfl⟩ := hx n hn
    obtain ⟨b, hb, rfl⟩ := hy n hn
    exact ⟨a + b, add_mem ha hb, smul_add n a b⟩

/-- Adding an element disjoint from the supremum preserves independence (in a modular lattice). -/
theorem sSupIndep_insert_of_disjoint {α : Type*} [CompleteLattice α] [IsModularLattice α]
    {s : Set α} {c : α} (hs : sSupIndep s) (hc : Disjoint c (sSup s)) (hcs : c ∉ s) :
    sSupIndep (insert c s) := by
  intro a ha
  rcases ha with rfl | ha
  · refine hc.mono_right (sSup_le_sSup ?_)
    rintro x ⟨hx1, hx2⟩
    exact hx1.resolve_left hx2
  · have h1 : Disjoint a (sSup (s \ {a})) := hs ha
    have h2 : Disjoint (a ⊔ sSup (s \ {a})) c := by
      refine hc.symm.mono_left (sup_le (le_sSup ha) (sSup_le_sSup Set.sdiff_subset))
    refine (h1.disjoint_sup_right_of_disjoint_sup_left h2).mono_right (sSup_le ?_)
    rintro x ⟨hx1 | hx1, hx2⟩
    · exact hx1 ▸ le_sup_right
    · exact le_sup_of_le_left (le_sSup ⟨hx1, hx2⟩)

/-- Given a submodule `T` with a root function `ρ` that stays in `T`, every element of `T` lies in
a countable divisible submodule contained in `T`. -/
theorem exists_countable_divisible {T : Submodule ℤ D} (ρ : D → ℤ → D)
    (hρ : ∀ y ∈ T, ∀ n : ℤ, n ≠ 0 → n • ρ y n = y) (hρT : ∀ y ∈ T, ∀ n, ρ y n ∈ T)
    {t : D} (ht : t ∈ T) :
    ∃ C : Submodule ℤ D, Countable C ∧ IsDivisibleSubmodule C ∧ t ∈ C ∧ C ≤ T := by
  let f : List ℤ → D := fun l => l.foldr (fun n y => ρ y n) t
  have hf_cons : ∀ n l, f (n :: l) = ρ (f l) n := fun _ _ => rfl
  have hfT : ∀ l, f l ∈ T := by
    intro l
    induction l with
    | nil => exact ht
    | cons n l ih => rw [hf_cons]; exact hρT _ ih n
  refine ⟨Submodule.span ℤ (Set.range f), ?_, ?_, Submodule.subset_span ⟨[], rfl⟩, ?_⟩
  · rw [← Finsupp.range_linearCombination]
    exact (Set.countable_range (Finsupp.linearCombination ℤ f)).to_subtype
  · intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨l, rfl⟩ := hx
      intro n hn
      exact ⟨f (n :: l), Submodule.subset_span ⟨_, rfl⟩, by rw [hf_cons]; exact hρ _ (hfT l) n hn⟩
    | zero => exact fun n _ => ⟨0, zero_mem _, smul_zero n⟩
    | add x y _ _ hx hy =>
      intro n hn
      obtain ⟨a, ha, rfl⟩ := hx n hn
      obtain ⟨b, hb, rfl⟩ := hy n hn
      exact ⟨a + b, add_mem ha hb, smul_add n a b⟩
    | smul k x _ hx =>
      intro n hn
      obtain ⟨a, ha, rfl⟩ := hx n hn
      exact ⟨k • a, Submodule.smul_mem _ k ha, smul_comm n k a⟩
  · rw [Submodule.span_le]
    rintro _ ⟨l, rfl⟩
    exact hfT l

/-- The families of countable divisible submodules that are independent. -/
def Admissible (s : Set (Submodule ℤ D)) : Prop :=
  (∀ N ∈ s, Countable N ∧ IsDivisibleSubmodule N) ∧ sSupIndep s

/-- In a divisible abelian group, a maximal admissible family has supremum `⊤`. -/
theorem sSup_eq_top_of_maximal [DivisibleBy D ℤ] {m : Set (Submodule ℤ D)}
    (hm : Maximal Admissible m) : sSup m = ⊤ := by
  set S := sSup m with hS_def
  have hSdiv : IsDivisibleSubmodule S := isDivisibleSubmodule_sSup fun N hN => (hm.1.1 N hN).2
  let _ : DivisibleBy S ℤ := divisibleByOfSMulRightSurj S ℤ fun {n} hn y => by
    obtain ⟨z, hz, hzy⟩ := hSdiv y y.property n hn
    exact ⟨⟨z, hz⟩, Subtype.ext hzy⟩
  obtain ⟨r, hr⟩ := (Module.Baer.of_divisible S).extension_property_addMonoidHom
    S.subtype.toAddMonoidHom Subtype.val_injective (AddMonoidHom.id S)
  have hr' : ∀ s : S, r s = s := fun s => DFunLike.congr_fun hr s
  by_contra hne
  obtain ⟨x, -, hxS⟩ := exists_mem_notMem_of_lt (lt_top_iff_ne_top.2 hne)
  let T : Submodule ℤ D := LinearMap.ker r.toIntLinearMap
  have hmemT : ∀ y, y ∈ T ↔ r y = 0 := fun y => Iff.rfl
  have hretr : ∀ d : D, d - (r d : D) ∈ T := by
    intro d
    rw [hmemT, map_sub, hr', sub_self]
  let ρ : D → ℤ → D := fun y n => DivisibleBy.div y n - (r (DivisibleBy.div y n) : D)
  have hρ : ∀ y ∈ T, ∀ n : ℤ, n ≠ 0 → n • ρ y n = y := by
    intro y hy n hn
    have hy' : r y = 0 := hy
    simp only [ρ, smul_sub]
    rw [← Submodule.coe_smul, ← map_zsmul, DivisibleBy.div_cancel y hn, hy',
      Submodule.coe_zero, sub_zero]
  have hρT : ∀ y ∈ T, ∀ n, ρ y n ∈ T := fun y _ n => hretr _
  have htT : x - (r x : D) ∈ T := hretr x
  obtain ⟨C, hCc, hCd, htC, hCT⟩ := exists_countable_divisible ρ hρ hρT htT
  have hdisjTS : Disjoint T S := by
    rw [Submodule.disjoint_def]
    intro z hzT hzS
    have h1 : r z = 0 := hzT
    have h2 := hr' ⟨z, hzS⟩
    rw [h1] at h2
    exact (congrArg Subtype.val h2).symm
  have hdisj : Disjoint C S := hdisjTS.mono_left hCT
  have ht0 : x - (r x : D) ≠ 0 := by
    intro h
    exact hxS (sub_eq_zero.1 h ▸ (r x).property)
  have hCm : C ∉ m := by
    intro hC
    have hCS : C ≤ S := le_sSup hC
    exact ht0 (Submodule.disjoint_def.1 hdisj _ htC (hCS htC))
  have hadm : Admissible (insert C m) := by
    refine ⟨?_, sSupIndep_insert_of_disjoint hm.1.2 hdisj hCm⟩
    rintro N (rfl | hN)
    · exact ⟨hCc, hCd⟩
    · exact hm.1.1 N hN
  exact hCm (hm.2 hadm (Set.subset_insert C m) (Set.mem_insert C m))

/-- Every divisible abelian group is generated by an independent family of countable
submodules. -/
theorem exists_sSupIndep_countable [DivisibleBy D ℤ] :
    ∃ s : Set (Submodule ℤ D), (∀ N ∈ s, Countable N) ∧ sSupIndep s ∧ sSup s = ⊤ := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {s : Set (Submodule ℤ D) | Admissible s}
    (fun c hcS hc _ => by
    refine ⟨⋃₀ c, ⟨?_, iSupIndep_sUnion_of_directed hc.directedOn fun a ha => (hcS ha).2⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    rintro N ⟨s, hs, hN⟩
    exact (hcS hs).1 N hN) ∅ ⟨fun _ h => h.elim, sSupIndep_empty⟩
  exact ⟨m, fun N hN => (hm.1.1 N hN).1, hm.1.2, sSup_eq_top_of_maximal hm⟩

/-- Evaluation of characters: the canonical map of `A` into a product of copies of `ℚ ⧸ ℤ`. -/
def evalCharacters (A : Type*) [AddCommGroup A] :
    A →+ (CharacterModule A → AddCircle (1 : ℚ)) where
  toFun a χ := χ a
  map_zero' := funext fun χ => map_zero χ
  map_add' a b := funext fun χ => map_add χ a b

/-- Characters separate the points of an abelian group. -/
theorem evalCharacters_injective (A : Type*) [AddCommGroup A] :
    Function.Injective (evalCharacters A) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  by_contra h
  obtain ⟨χ, hχ⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero h
  exact hχ (congr_fun ha χ)

/-- **Every abelian group embeds in a direct sum of countable abelian groups.** -/
theorem exists_injective_directSum (A : Type u) [AddCommGroup A] :
    ∃ (I : Type u) (C : I → Type u) (_ : ∀ i, AddCommGroup (C i)) (_ : ∀ i, Countable (C i))
      (f : A →+ DirectSum I C), Function.Injective f := by
  classical
  set D := CharacterModule A → AddCircle (1 : ℚ)
  obtain ⟨s, hsc, hsi, hst⟩ := exists_sSupIndep_countable (D := D)
  have hint : DirectSum.IsInternal fun i : s => (i : Submodule ℤ D) :=
    DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top ((sSupIndep_iff s).1 hsi)
      (by rw [← sSup_eq_iSup']; exact hst)
  let e := AddEquiv.ofBijective _ hint
  refine ⟨s, fun i => (i : Submodule ℤ D), fun _ => inferInstance, fun i => hsc i i.property,
    e.symm.toAddMonoidHom.comp (evalCharacters A), ?_⟩
  exact e.symm.injective.comp (evalCharacters_injective A)

end TopologyByExample.OpenProblems.Solutions.TbeOp1944.CountableDecomposition

end

end _Consolidated_006

-- Source: TbeOp2241/Data.lean
section _Consolidated_007

/-!
# The data used in the non-orderability argument of Nikiel, Purisch and Treybig

`TopologyByExample.NikielPurischTreybig.NptData X` packages exactly the features of a space `X`
that the proof of non-orderability in J. Nikiel, S. Purisch, L. B. Treybig, *Separable
zero-dimensional spaces which are continuous images of ordered compacta*, Houston J. Math. 24
(1998), no. 1, 45–56, Theorem 4.2, uses: a closed set `Y` whose complement is a countable set of
isolated points, a projection `proj` to the reals, the clopen "cuts" `K p` at irrational
`p ∈ (0, 1)`, and the map `γ` sending an isolated point over the rational `q` to the unique point
of `Y` over `q`.

Separating these data from the concrete space lets the order-theoretic argument be stated for any
space carrying them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

/-- The data of the Nikiel–Purisch–Treybig example used in its non-orderability proof. -/
structure NptData (X : Type*) [TopologicalSpace X] where
  /-- The non-isolated part (a copy of `[0, 1] × {0} ∪ P × {1}`). -/
  Y : Set X
  isClosed_Y : IsClosed Y
  isOpen_singleton : ∀ x ∉ Y, IsOpen ({x} : Set X)
  countable_compl : Yᶜ.Countable
  /-- The first coordinate. -/
  proj : X → ℝ
  /-- The cut at `p`: the points lying below `p`. -/
  K : ℝ → Set X
  isClopen_K : ∀ p, Irrational p → 0 < p → p < 1 → IsClopen (K p)
  mem_K_of_lt : ∀ p, Irrational p → 0 < p → p < 1 → ∀ y ∈ Y, proj y < p → y ∈ K p
  not_mem_K_of_gt : ∀ p, Irrational p → 0 < p → p < 1 → ∀ y ∈ Y, p < proj y → y ∉ K p
  mem_K_iff : ∀ p, Irrational p → 0 < p → p < 1 → ∀ x ∉ Y, (x ∈ K p ↔ proj x < p)
  injOn_proj : Set.InjOn proj Yᶜ
  proj_compl_rat : ∀ x ∉ Y, ∃ q : ℚ, proj x = q
  exists_compl : ∀ q : ℚ, 0 < (q : ℝ) → (q : ℝ) < 1 → ∃ x ∉ Y, proj x = q
  /-- The point of `Y` over the same rational as an isolated point. -/
  γ : X → X
  γ_mem : ∀ x ∉ Y, γ x ∈ Y
  proj_γ : ∀ x ∉ Y, proj (γ x) = proj x
  eq_γ : ∀ x ∉ Y, ∀ y ∈ Y, proj y = proj x → y = γ x
  two_points : ∃ a ∈ Y, ∃ b ∈ Y, a ≠ b

end TopologyByExample.NikielPurischTreybig

end

end _Consolidated_007

-- Source: TbeOp2339/Hamel.lean
section _Consolidated_008

/-!
# An uncountable family of reals independent modulo the integers

We extend `{1}` to a basis of `ℝ` over `ℚ` (a Hamel basis) and keep the basis elements other
than `1`. The resulting family `e : Γ → ℝ` is indexed by an uncountable type, and no nontrivial
integer combination of its members is an integer: if `∑ f γ • e γ = m` with `f` finitely
supported and `m ∈ ℤ`, then `f = 0`. Equivalently, the images of the `e γ` in `ℝ / ℤ` are
independent over `ℤ`. This is used for TBE-OP-2339.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Module

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2339

/-- There is an uncountable family of reals such that no nontrivial integer combination of its
members is an integer. -/
theorem exists_uncountable_indep_mod_int :
    ∃ (Γ : Type) (e : Γ → ℝ), Uncountable Γ ∧
      ∀ (f : Γ →₀ ℤ) (m : ℤ), Finsupp.linearCombination ℤ e f = m → f = 0 := by
  classical
  have hs : LinearIndepOn ℚ id ({1} : Set ℝ) := (linearIndepOn_singleton_iff ℚ).2 one_ne_zero
  set B := hs.extend (subset_univ _) with hB
  let b : Basis B ℚ ℝ := Basis.extend hs
  have hb : ∀ x, b x = (x : ℝ) := Basis.extend_apply_self hs
  have h1 : (1 : ℝ) ∈ B := Basis.subset_extend hs rfl
  let Γ := {x : B // (x : ℝ) ≠ 1}
  let φ : Option Γ → B := fun o => o.elim ⟨1, h1⟩ (fun γ => γ.val)
  have hφ : Function.Injective φ := by
    rintro (_ | ⟨x, hx⟩) (_ | ⟨y, hy⟩) h
    · rfl
    · exact absurd (congrArg Subtype.val h).symm hy
    · exact absurd (congrArg Subtype.val h) hx
    · simp only [Option.elim_some, φ] at h
      subst h
      rfl
  have hli : LinearIndependent ℤ (b ∘ φ) :=
    (b.linearIndependent.comp φ hφ).restrict_scalars' ℤ
  refine ⟨Γ, fun γ => (γ.val : ℝ), ?_, ?_⟩
  · rw [← not_countable_iff]
    intro hΓ
    have hBc : Countable B := by
      have : Function.Surjective φ := by
        intro x
        by_cases hx : (x : ℝ) = 1
        · exact ⟨none, Subtype.ext hx.symm⟩
        · exact ⟨some ⟨x, hx⟩, rfl⟩
      exact this.countable
    have : Countable ℝ := b.repr.toEquiv.injective.countable
    exact not_countable_iff.2 (inferInstance : Uncountable ℝ) this
  · intro f m hfm
    let g : Option Γ →₀ ℤ := f.mapDomain some - Finsupp.single none m
    have hg : Finsupp.linearCombination ℤ (b ∘ φ) g = 0 := by
      have he : (b ∘ φ) ∘ some = fun γ : Γ => (γ.val : ℝ) := by
        funext γ
        simp only [ne_eq, Function.comp_apply, Option.elim_some, hb, φ]
      simp only [g, map_sub, Finsupp.linearCombination_mapDomain, he, hfm,
        Finsupp.linearCombination_single]
      simp [φ, hb]
    have hg0 := linearIndependent_iff.1 hli g hg
    ext γ
    have := congrArg (fun l : Option Γ →₀ ℤ => l (some γ)) hg0
    simpa [g, Finsupp.mapDomain_apply_of_injective (Option.some_injective _) f γ] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp2339

end

end _Consolidated_008

-- Source: TbeOp2810/Embedding.lean
section _Consolidated_009

/-!
# Embedding an abelian group into a direct sum of countable circle subgroups

Let `D₀` be the image of `ℚ + √2 ℚ` in the additive circle `ℝ/ℤ`. It is a countable divisible
subgroup containing elements of every additive order (finite or infinite). Every abelian group `G`
admits an injective homomorphism into the direct sum of `G` copies of `D₀`, that is, into the
finitely supported functions `G →₀ D₀`. This is a standard algebraic fact; it is proved here by a
Zorn argument over partial injective homomorphisms whose supports lie inside their domains, each
of which extends to one more element because `D₀` is divisible and has elements of every order.
Transporting along the injective homomorphism from the additive circle to the unit circle gives
`exists_embedding`: an injective homomorphism `h : G →* (G → Circle)` such that each `h x` has
finite support and all values of `h` lie in a fixed countable subset of the circle.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) for Open
Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
and checked by the agents and by Lean. An alternative route through divisible hulls appears in
M. Tkachenko, *Report on solutions to open problems from the book "Topological Groups and Related
Structures"*, Questions Answers Gen. Topology 37 (2019), proof of Theorem 3.6, which was read.
A related statement, that every abelian group embeds in a direct sum of countable abelian groups,
is `TbeOp1944.CountableDecomposition.exists_injective_directSum`; here every summand is the same
countable subgroup `D₀` of the circle, which gives the characters needed directly.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding

/-- The homomorphism `(a, b) ↦ a + √2 b` from `ℚ × ℚ` to the additive circle `ℝ/ℤ`. -/
noncomputable def ratSqrtTwoHom : ℚ × ℚ →+ AddCircle (1 : ℝ) where
  toFun p := ((p.1 + √2 * p.2 : ℝ) : AddCircle (1 : ℝ))
  map_zero' := by simp only [Prod.fst_zero, Rat.cast_zero, Prod.snd_zero, mul_zero, add_zero,
      QuotientAddGroup.mk_zero]
  map_add' p q := by
    rw [← AddCircle.coe_add]
    congr 1
    simp only [Prod.fst_add, Prod.snd_add]
    push_cast
    ring

/-- The countable divisible subgroup `D₀` of `ℝ/ℤ`: the image of `ℚ + √2 ℚ`. -/
noncomputable def circleSub : AddSubgroup (AddCircle (1 : ℝ)) := ratSqrtTwoHom.range

/-- `D₀` is countable. -/
theorem circleSub_countable : (circleSub : Set (AddCircle (1 : ℝ))).Countable := by
  have : (circleSub : Set (AddCircle (1 : ℝ))) = Set.range ratSqrtTwoHom := by
    ext x
    simp only [circleSub, AddMonoidHom.coe_range, Set.mem_range, Prod.exists]
  rw [this]
  exact Set.countable_range _

/-- `D₀` is divisible. -/
theorem exists_nsmul_eq_of_mem {d : AddCircle (1 : ℝ)} (hd : d ∈ circleSub) {n : ℕ}
    (hn : n ≠ 0) : ∃ y ∈ circleSub, n • y = d := by
  obtain ⟨p, rfl⟩ := hd
  refine ⟨ratSqrtTwoHom ((n : ℚ)⁻¹ • p), ⟨_, rfl⟩, ?_⟩
  rw [← map_nsmul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul,
    mul_inv_cancel₀ (by exact_mod_cast hn), one_smul]

/-- `D₀` has elements of every additive order `n`, where order `0` means infinite order. -/
theorem exists_mem_addOrderOf_eq (n : ℕ) : ∃ c ∈ circleSub, addOrderOf c = n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨ratSqrtTwoHom (0, 1), ⟨_, rfl⟩, ?_⟩
    rw [addOrderOf_eq_zero_iff']
    intro k hk hzero
    change k • ((((0 : ℚ) : ℝ) + √2 * ((1 : ℚ) : ℝ) : ℝ) : AddCircle (1 : ℝ)) = 0 at hzero
    rw [← AddCircle.coe_nsmul, AddCircle.coe_eq_zero_iff] at hzero
    obtain ⟨m, hm⟩ := hzero
    apply irrational_sqrt_two
    refine ⟨(m : ℚ) / k, ?_⟩
    have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
    simp only [zsmul_eq_mul, nsmul_eq_mul, mul_one, Rat.cast_zero, Rat.cast_one, zero_add] at hm
    push_cast
    rw [hm]
    field_simp
  · refine ⟨ratSqrtTwoHom ((n : ℚ)⁻¹, 0), ⟨_, rfl⟩, ?_⟩
    have : ratSqrtTwoHom ((n : ℚ)⁻¹, 0) = (((1 : ℝ) / n : ℝ) : AddCircle (1 : ℝ)) := by
      change ((((n : ℚ)⁻¹ : ℚ) + √2 * ((0 : ℚ) : ℝ) : ℝ) : AddCircle (1 : ℝ)) = _
      push_cast
      simp only [mul_zero, add_zero, one_div]
    rw [this, AddCircle.addOrderOf_period_div hn]

/-- Coordinatewise division in `D₀` with support control. -/
theorem exists_root_finsupp {ι : Type*} (d : ι →₀ AddCircle (1 : ℝ)) (hd : ∀ i, d i ∈ circleSub)
    {n : ℕ} (hn : n ≠ 0) :
    ∃ y : ι →₀ AddCircle (1 : ℝ), (∀ i, y i ∈ circleSub) ∧ (∀ i, y i ≠ 0 → d i ≠ 0) ∧
      n • y = d := by
  classical
  let r : AddCircle (1 : ℝ) → AddCircle (1 : ℝ) := fun x =>
    if h : x ∈ circleSub ∧ x ≠ 0 then (exists_nsmul_eq_of_mem h.1 hn).choose else 0
  have r0 : r 0 = 0 := by simp only [ne_eq, zero_mem, not_true_eq_false, and_false, ↓reduceDIte, r]
  refine ⟨d.mapRange r r0, fun i => ?_, fun i => ?_, ?_⟩
  · rw [Finsupp.mapRange_apply]
    by_cases h : d i ∈ circleSub ∧ d i ≠ 0
    · dsimp only [r]
      rw [dite_eq_left_of_eq_true (eq_true h)]
      exact (exists_nsmul_eq_of_mem h.1 hn).choose_spec.1
    · dsimp only [r]
      rw [dite_eq_right_of_eq_false (eq_false h)]
      exact zero_mem _
  · rw [Finsupp.mapRange_apply]
    intro hne hzero
    exact hne (by rw [hzero, r0])
  · ext i
    rw [Finsupp.smul_apply, Finsupp.mapRange_apply]
    by_cases h : d i = 0
    · rw [h, r0, smul_zero]
    · have h' : d i ∈ circleSub ∧ d i ≠ 0 := ⟨hd i, h⟩
      dsimp only [r]
      rw [dite_eq_left_of_eq_true (eq_true h')]
      exact (exists_nsmul_eq_of_mem h'.1 hn).choose_spec.2

variable {M : Type*} [AddCommGroup M]

/-- A partial homomorphism `f` into `M →₀ ℝ/ℤ` is *good* if it is injective, the support of each
value lies inside the domain of `f`, and all coordinates lie in `D₀`. -/
def IsGood (f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))) : Prop :=
  (∀ x : f.domain, f x = 0 → (x : M) = 0) ∧ (∀ (x : f.domain) (i : M), f x i ≠ 0 → i ∈ f.domain) ∧
    ∀ (x : f.domain) (i : M), f x i ∈ circleSub

/-- The empty partial homomorphism is good. -/
theorem isGood_bot : IsGood (⊥ : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))) := by
  have h0 : ∀ x : (⊥ : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))).domain, x = 0 := fun x =>
    Subtype.ext ((Submodule.mem_bot ℤ).1 x.property)
  refine ⟨fun x _ => by rw [h0 x]; rfl, fun x i hi => ?_, fun x i => ?_⟩
  · rw [h0 x, LinearPMap.map_zero] at hi
    exact absurd rfl hi
  · rw [h0 x, LinearPMap.map_zero]
    exact zero_mem _

/-- One-step extension of a good partial homomorphism to a new element `g`. -/
theorem exists_good_extension {f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))} (hf : IsGood f) {g : M}
    (hg : g ∉ f.domain) : ∃ F, IsGood F ∧ f ≤ F ∧ g ∈ F.domain := by
  classical
  obtain ⟨hf1, hf2, hf3⟩ := hf
  set n := addOrderOf (QuotientAddGroup.mk g : M ⧸ f.domain.toAddSubgroup) with hn_def
  have hk : ∀ k : ℤ, k • g ∈ f.domain ↔ (n : ℤ) ∣ k := by
    intro k
    rw [hn_def, addOrderOf_dvd_iff_zsmul_eq_zero, ← QuotientAddGroup.mk_zsmul,
      QuotientAddGroup.eq_zero_iff]
    rfl
  obtain ⟨c, hcD, hc⟩ := exists_mem_addOrderOf_eq n
  have hcz : ∀ k : ℤ, k • c = 0 ↔ (n : ℤ) ∣ k := fun k => by
    rw [← hc]
    exact addOrderOf_dvd_iff_zsmul_eq_zero.symm
  have hng : (n : ℤ) • g ∈ f.domain := (hk n).2 dvd_rfl
  obtain ⟨y, hyD, hysupp, hy⟩ : ∃ y : M →₀ AddCircle (1 : ℝ), (∀ i, y i ∈ circleSub) ∧
      (∀ i, y i ≠ 0 → i ∈ f.domain) ∧ (n : ℤ) • y = f ⟨_, hng⟩ := by
    by_cases hn0 : n = 0
    · refine ⟨0, fun _ => zero_mem _, fun i hi => absurd rfl hi, ?_⟩
      have : (⟨(n : ℤ) • g, hng⟩ : f.domain) = 0 := Subtype.ext (by simp [hn0])
      rw [this, LinearPMap.map_zero, smul_zero]
    · obtain ⟨y, hyD, hys, hy⟩ := exists_root_finsupp (f ⟨_, hng⟩) (hf3 _) hn0
      exact ⟨y, hyD, fun i hi => hf2 _ i (hys i hi), by rw [natCast_zsmul, hy]⟩
  set z := y + Finsupp.single g c with hz
  have H : ∀ (k : ℤ) (h : k • g ∈ f.domain), f ⟨k • g, h⟩ = k • z := by
    intro k h
    obtain ⟨m, rfl⟩ := (hk k).1 h
    have : (⟨((n : ℤ) * m) • g, h⟩ : f.domain) = m • ⟨_, hng⟩ :=
      Subtype.ext (by simp only [mul_comm, mul_smul, natCast_zsmul, SetLike.mk_smul_mk])
    rw [this, LinearPMap.map_smul, ← hy, hz, smul_add, Finsupp.smul_single,
      (hcz _).2 (dvd_mul_right _ _), Finsupp.single_zero, add_zero, smul_smul, mul_comm]
  have H0 : ∀ k : ℤ, k • g = 0 → (RingHom.id ℤ) k • z = 0 := by
    intro k hk0
    rw [RingHom.id_apply, ← H k (by rw [hk0]; exact zero_mem _)]
    have : (⟨k • g, by rw [hk0]; exact zero_mem _⟩ : f.domain) = 0 := Subtype.ext hk0
    rw [this, LinearPMap.map_zero]
  set G' := LinearPMap.mkSpanSingleton' g z H0
  have hG' : ∀ (k : ℤ) (h), G' ⟨k • g, h⟩ = k • z := fun k h =>
    LinearPMap.mkSpanSingleton'_apply g z H0 k h
  have compat : ∀ (x : f.domain) (w : G'.domain), (x : M) = w → f x = G' w := by
    rintro ⟨x, hx⟩ ⟨w, hw⟩ hxw
    obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.1 hw
    simp only at hxw
    subst hxw
    rw [H, hG']
  set F := f.sup G' compat
  have hF : ∀ x : F.domain, ∃ (a : f.domain) (k : ℤ), (a : M) + k • g = x ∧
      F x = f a + k • z := by
    intro x
    obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 x.property
    obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.1 hb
    refine ⟨⟨a, ha⟩, k, hab, ?_⟩
    rw [LinearPMap.sup_apply compat ⟨a, ha⟩ ⟨k • g, hb⟩ x hab, hG']
  have hfg : ∀ a : f.domain, f a g = 0 := fun a => by
    by_contra h
    exact hg (hf2 a g h)
  have hle : f ≤ F := LinearPMap.left_le_sup f G' compat
  refine ⟨F, ⟨fun x hx => ?_, fun x i hi => ?_, fun x i => ?_⟩, hle,
    Submodule.mem_sup_right (Submodule.mem_span_singleton_self g)⟩
  · obtain ⟨a, k, hax, hFx⟩ := hF x
    have hcoord : k • c = 0 := by
      have := congrArg (fun v => v g) (hFx.symm.trans hx)
      have hyg : y g = 0 := by
        by_contra h
        exact hg (hysupp g h)
      simpa only [hz, smul_add, Finsupp.smul_single, Finsupp.coe_add, Finsupp.coe_smul,
          Pi.add_apply, hfg a, Pi.smul_apply, hyg, smul_zero, Finsupp.single_eq_same, zero_add,
          Finsupp.coe_zero, Pi.zero_apply] using this
    have hkg := (hk k).2 ((hcz k).1 hcoord)
    have hsum : (⟨(a : M) + k • g, add_mem a.property hkg⟩ : f.domain) = a + ⟨k • g, hkg⟩ :=
      rfl
    rw [← hax]
    exact hf1 ⟨_, add_mem a.property hkg⟩ (by rw [hsum, LinearPMap.map_add, H, ← hFx, hx])
  · obtain ⟨a, k, -, hFx⟩ := hF x
    by_contra hiF
    have hif : i ∉ f.domain := fun h => hiF (hle.1 h)
    have hfa : f a i = 0 := by
      by_contra h
      exact hif (hf2 a i h)
    have hyi : y i = 0 := by
      by_contra h
      exact hif (hysupp i h)
    have hgi : g ≠ i := by
      rintro rfl
      exact hiF (Submodule.mem_sup_right (Submodule.mem_span_singleton_self g))
    apply hi
    simp only [hFx, hz, smul_add, Finsupp.smul_single, Finsupp.coe_add, Finsupp.coe_smul,
        Pi.add_apply, hfa, Pi.smul_apply, hyi, smul_zero, ne_eq, hgi, not_false_eq_true,
        Finsupp.single_eq_of_ne', add_zero]
  · obtain ⟨a, k, -, hFx⟩ := hF x
    rw [hFx, Finsupp.add_apply, Finsupp.smul_apply, hz, Finsupp.add_apply, Finsupp.single_apply]
    refine add_mem (hf3 a i) (zsmul_mem (add_mem (hyD i) ?_) k)
    split_ifs
    · exact hcD
    · exact zero_mem _

/-- A good partial homomorphism defined on all of `M`. -/
theorem exists_good_top :
    ∃ f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ)), IsGood f ∧ f.domain = ⊤ := by
  obtain ⟨m, -, hm⟩ := zorn_le_nonempty₀ {f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ)) | IsGood f}
    (fun c hcs hc y hy => by
      have hdir := hc.directedOn
      set S := LinearPMap.sSup c hdir
      have hS : ∀ x : S.domain, ∃ f ∈ c, ∃ hx : (x : M) ∈ f.domain, S x = f ⟨x, hx⟩ := by
        intro x
        obtain ⟨f, hfc, hx⟩ := (LinearPMap.mem_domain_sSup_iff ⟨y, hy⟩ hdir).1 x.property
        exact ⟨f, hfc, hx, LinearPMap.sSup_apply hdir hfc ⟨x, hx⟩⟩
      refine ⟨S, ⟨fun x hx => ?_, fun x i hi => ?_, fun x i => ?_⟩,
        fun f hf => LinearPMap.le_sSup hdir hf⟩
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        exact (hcs hfc).1 ⟨x, hxf⟩ (he ▸ hx)
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        exact (LinearPMap.le_sSup hdir hfc).1 ((hcs hfc).2.1 ⟨x, hxf⟩ i (he ▸ hi))
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        rw [he]
        exact (hcs hfc).2.2 ⟨x, hxf⟩ i)
    ⊥ isGood_bot
  refine ⟨m, hm.1, eq_top_iff.2 fun g _ => ?_⟩
  by_contra hg
  obtain ⟨F, hF, hle, hgF⟩ := exists_good_extension hm.1 hg
  exact hg ((hm.2 hF hle).1 hgF)

/-- Every abelian group embeds into the finitely supported functions `M →₀ D₀`. -/
theorem exists_addEmbedding (M : Type*) [AddCommGroup M] :
    ∃ h : M →+ (M →₀ AddCircle (1 : ℝ)), Injective h ∧ ∀ x i, h x i ∈ circleSub := by
  obtain ⟨f, ⟨hf1, -, hf3⟩, htop⟩ := exists_good_top (M := M)
  have hmem : ∀ x : M, x ∈ f.domain := fun x => htop ▸ Submodule.mem_top
  let h : M →+ (M →₀ AddCircle (1 : ℝ)) :=
    { toFun x := f ⟨x, hmem x⟩
      map_zero' := f.map_zero
      map_add' x y := f.map_add ⟨x, hmem x⟩ ⟨y, hmem y⟩ }
  refine ⟨h, (injective_iff_map_eq_zero h).2 fun x hx => hf1 ⟨x, hmem x⟩ hx,
    fun x i => hf3 _ i⟩

/-- Every abelian group `G` admits an injective homomorphism `h : G →* (G → Circle)` such that
each `h x` differs from `1` at only finitely many coordinates and all values of `h` lie in a fixed
countable subset `D` of the circle. -/
theorem exists_embedding (G : Type*) [CommGroup G] :
    ∃ (h : G →* (G → Circle)) (D : Set Circle), D.Countable ∧ Function.Injective h ∧
      (∀ x, {i | h x i ≠ 1}.Finite) ∧ ∀ x i, h x i ∈ D := by
  obtain ⟨hA, hinj, hD⟩ := exists_addEmbedding (Additive G)
  let h : G →* (G → Circle) :=
    { toFun x := fun i => AddCircle.toCircle (hA (Additive.ofMul x) (Additive.ofMul i))
      map_one' := by
        funext i
        simp only [ofMul_one, map_zero, Finsupp.coe_zero, Pi.zero_apply, AddCircle.toCircle_zero,
            Pi.one_apply]
      map_mul' x y := by
        funext i
        simp [AddCircle.toCircle_add] }
  refine ⟨h, AddCircle.toCircle '' (circleSub : Set (AddCircle (1 : ℝ))),
    circleSub_countable.image _, fun x y hxy => ?_, fun x => ?_, fun x i => ⟨_, hD _ _, rfl⟩⟩
  · have : hA (Additive.ofMul x) = hA (Additive.ofMul y) := by
      ext j
      exact AddCircle.injective_toCircle one_ne_zero (congrFun hxy (Additive.toMul j))
    exact Additive.ofMul.injective (hinj this)
  · refine ((hA (Additive.ofMul x)).support.finite_toSet.preimage
      Additive.ofMul.injective.injOn).subset fun i hi => ?_
    simp only [Set.mem_preimage, Finset.mem_coe, Finsupp.mem_support_iff]
    intro h0
    apply hi
    change AddCircle.toCircle (hA (Additive.ofMul x) (Additive.ofMul i)) = 1
    rw [h0, AddCircle.toCircle_zero]

end TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding

end

end _Consolidated_009

-- Source: TbeOp2893/Combinatorics.lean
section _Consolidated_010

/-!
# Selections on an `(n + 1)`-element set: the combinatorial core

Let `S` be a finite set with `n + 1` elements and let `sel` choose a point of every nonempty
subset of `S` with at most `n` elements. A *contraction* of `S` is a map `ρ` which sends `S` onto
at most `n` points and is compatible with `sel`: if two such subsets `A` and `B` have the same
image under `ρ`, then so do `sel A` and `sel B`. A contraction induces a selection on the
subsets of `ρ '' S`, and its *targets* are the points `z ∈ S` with `ρ z` equal to the value of
this induced selection at the whole of `ρ '' S`.

The main result, `exists_adm`, says that some point of `S` is a target of every contraction.
The proof shows that the target sets of two contractions are nested (`target_nested`), first
showing that they meet (`exists_common`). Then the smallest target set lies inside all of them.

The topological application (in `TbeOp2893.lean`) uses `pick`: the chosen point is a common
target, and the choice is transported along bijections compatible with `sel` (`pick_map`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2893

variable {α : Type*} [DecidableEq α]

/-- `ρ` is a *contraction* of `S` for `sel`: it sends `S` onto at most `n` points and the images
under `ρ` of the selected points depend only on the images of the subsets. -/
def IsContraction (sel : Finset α → α) (n : ℕ) (S : Finset α) (ρ : α → α) : Prop :=
  (S.image ρ).card ≤ n ∧ ∀ A ⊆ S, ∀ B ⊆ S, A.Nonempty → B.Nonempty → A.card ≤ n → B.card ≤ n →
    A.image ρ = B.image ρ → ρ (sel A) = ρ (sel B)

/-- `z` is a *target* of `ρ`: a point of `S` whose image is the image of `sel A` for every
`A ⊆ S` with at most `n` points and with the same image as `S`. -/
def IsTarget (sel : Finset α → α) (n : ℕ) (S : Finset α) (ρ : α → α) (z : α) : Prop :=
  z ∈ S ∧ ∀ A ⊆ S, A.card ≤ n → A.image ρ = S.image ρ → ρ z = ρ (sel A)

open scoped Classical in
/-- The points of `S` that are targets of every contraction. -/
def adm (sel : Finset α → α) (n : ℕ) (S : Finset α) : Finset α :=
  S.filter fun z => ∀ ρ, IsContraction sel n S ρ → IsTarget sel n S ρ z

theorem mem_adm {sel : Finset α → α} {n : ℕ} {S : Finset α} {z : α} :
    z ∈ adm sel n S ↔ z ∈ S ∧ ∀ ρ, IsContraction sel n S ρ → IsTarget sel n S ρ z := by
  classical
  unfold adm; exact mem_filter

theorem adm_subset (sel : Finset α → α) (n : ℕ) (S : Finset α) : adm sel n S ⊆ S :=
  fun _ hz => (mem_adm.1 hz).1

/-- Removing a point that shares its image with another point does not change the image. -/
theorem image_erase_eq {S : Finset α} {ρ : α → α} {g g' : α} (hg' : g' ∈ S) (hne : g' ≠ g)
    (hρ : ρ g' = ρ g) : (S.erase g).image ρ = S.image ρ := by
  apply Subset.antisymm (image_subset_image (erase_subset _ _))
  intro v hv
  obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
  by_cases hwg : w = g
  · subst hwg
    exact mem_image.2 ⟨g', mem_erase.2 ⟨hne, hg'⟩, hρ⟩
  · exact mem_image.2 ⟨w, mem_erase.2 ⟨hwg, hw⟩, rfl⟩

/-- A subset with the same nonempty image as `S` is nonempty. -/
theorem nonempty_of_image_eq {S A : Finset α} {ρ : α → α} (hS : S.Nonempty)
    (h : A.image ρ = S.image ρ) : A.Nonempty := by
  rw [← image_nonempty (f := ρ), h]
  exact hS.image ρ

variable {sel : Finset α → α} {n : ℕ} {S : Finset α}

/-- A target stays a target when replaced by a point of `S` with the same image. -/
theorem IsTarget.of_eq {ρ : α → α} {y z : α} (hy : IsTarget sel n S ρ y) (hz : z ∈ S)
    (h : ρ z = ρ y) : IsTarget sel n S ρ z :=
  ⟨hz, fun A hA hc hi => h.trans (hy.2 A hA hc hi)⟩

/-- A map that is not injective on `S` has two points of `S` with the same image. -/
theorem exists_pair (hS : S.card = n + 1) {ρ : α → α} (h : (S.image ρ).card ≤ n) :
    ∃ s₁ ∈ S, ∃ s₂ ∈ S, s₁ ≠ s₂ ∧ ρ s₁ = ρ s₂ :=
  exists_ne_map_eq_of_card_lt_of_maps_to (t := S.image ρ) (by omega)
    fun a ha => mem_image_of_mem ρ ha

/-- The target sets of two contractions meet. -/
theorem exists_common (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ₁ ρ₂ : α → α}
    (h₁ : IsContraction sel n S ρ₁) (h₂ : IsContraction sel n S ρ₂) {x y : α}
    (hx : IsTarget sel n S ρ₁ x) (hy : IsTarget sel n S ρ₂ y) :
    ∃ z ∈ S, ρ₁ z = ρ₁ x ∧ ρ₂ z = ρ₂ y := by
  by_contra hne
  push Not at hne
  have hSne : S.Nonempty := card_pos.1 (by omega)
  -- no subset of size at most `n` covers both images
  have key : ∀ A ⊆ S, A.card ≤ n → A.image ρ₁ = S.image ρ₁ → A.image ρ₂ = S.image ρ₂ →
      False := by
    intro A hA hc h1 h2
    have hAne := nonempty_of_image_eq hSne h1
    have hm := hsel A hA hAne hc
    exact hne _ (hA hm) (hx.2 A hA hc h1).symm (hy.2 A hA hc h2).symm
  -- no point has both a `ρ₁`-partner and a `ρ₂`-partner
  have lonely : ∀ c ∈ S, ∀ b ∈ S, b ≠ c → ρ₁ b = ρ₁ c → ∀ a ∈ S, a ≠ c → ρ₂ a = ρ₂ c →
      False := by
    intro c hc b hb hbc hb1 a ha hac ha2
    refine key (S.erase c) (erase_subset _ _) ?_ (image_erase_eq hb hbc hb1)
      (image_erase_eq ha hac ha2)
    rw [card_erase_of_mem hc]; omega
  obtain ⟨s₁, hs₁, s₂, hs₂, hs, hs12⟩ := exists_pair hS h₁.1
  obtain ⟨r₁, hr₁, r₂, hr₂, hr, hr12⟩ := exists_pair hS h₂.1
  have hsr : s₁ ≠ r₁ := by
    rintro rfl
    exact lonely s₁ hs₁ s₂ hs₂ (Ne.symm hs) hs12.symm r₂ hr₂ (Ne.symm hr) hr12.symm
  have hs2r : s₂ ≠ r₁ := by
    rintro rfl
    exact lonely s₂ hs₂ s₁ hs₁ hs hs12 r₂ hr₂ (Ne.symm hr) hr12.symm
  have hr2s : r₂ ≠ s₁ := by
    rintro rfl
    exact lonely r₂ hr₂ s₂ hs₂ (Ne.symm hs) hs12.symm r₁ hr₁ hr hr12
  -- the three selected points
  have hA₁ : (S.erase s₁).image ρ₁ = S.image ρ₁ := image_erase_eq hs₂ (Ne.symm hs) hs12.symm
  have hB₂ : (S.erase r₁).image ρ₂ = S.image ρ₂ := image_erase_eq hr₂ (Ne.symm hr) hr12.symm
  have hcA : (S.erase s₁).card ≤ n := by rw [card_erase_of_mem hs₁]; omega
  have hcB : (S.erase r₁).card ≤ n := by rw [card_erase_of_mem hr₁]; omega
  set a := sel (S.erase s₁) with ha_def
  set b := sel (S.erase r₁) with hb_def
  have ha1 : ρ₁ a = ρ₁ x := (hx.2 _ (erase_subset _ _) hcA hA₁).symm
  have hb2 : ρ₂ b = ρ₂ y := (hy.2 _ (erase_subset _ _) hcB hB₂).symm
  have haS : a ∈ S := erase_subset _ _
    (hsel _ (erase_subset _ _) (nonempty_of_image_eq hSne hA₁) hcA)
  have hbS : b ∈ S := erase_subset _ _
    (hsel _ (erase_subset _ _) (nonempty_of_image_eq hSne hB₂) hcB)
  set C := (S.erase s₁).erase r₁ with hC_def
  have hCS : C ⊆ S := (erase_subset _ _).trans (erase_subset _ _)
  have hs₂C : s₂ ∈ C := mem_erase.2 ⟨hs2r, mem_erase.2 ⟨Ne.symm hs, hs₂⟩⟩
  have hCne : C.Nonempty := ⟨s₂, hs₂C⟩
  have hcC : C.card ≤ n := (card_le_card (erase_subset _ _)).trans hcA
  have hC1 : C.image ρ₁ = (S.erase r₁).image ρ₁ := by
    rw [hC_def, erase_right_comm]
    exact image_erase_eq (mem_erase.2 ⟨hs2r, hs₂⟩) (Ne.symm hs) hs12.symm
  have hC2 : C.image ρ₂ = (S.erase s₁).image ρ₂ :=
    image_erase_eq (mem_erase.2 ⟨hr2s, hr₂⟩) (Ne.symm hr) hr12.symm
  have hc1 : ρ₁ (sel C) = ρ₁ b :=
    h₁.2 C hCS _ (erase_subset _ _) hCne (nonempty_of_image_eq hSne hB₂) hcC hcB hC1
  have hc2 : ρ₂ (sel C) = ρ₂ a :=
    h₂.2 C hCS _ (erase_subset _ _) hCne (nonempty_of_image_eq hSne hA₁) hcC hcA hC2
  have hcS : sel C ∈ S := hCS (hsel C hCS hCne hcC)
  have hac : a ≠ sel C := by
    intro h
    exact hne b hbS (by rw [← hc1, ← h, ha1]) hb2
  have hbc : b ≠ sel C := by
    intro h
    exact hne a haS ha1 (by rw [← hc2, ← h, hb2])
  exact lonely _ hcS b hbS hbc hc1.symm a haS hac hc2.symm

/-- The target sets of two contractions are nested. -/
theorem target_nested (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ₁ ρ₂ : α → α}
    (h₁ : IsContraction sel n S ρ₁) (h₂ : IsContraction sel n S ρ₂) :
    (∀ z, IsTarget sel n S ρ₁ z → IsTarget sel n S ρ₂ z) ∨
      (∀ z, IsTarget sel n S ρ₂ z → IsTarget sel n S ρ₁ z) := by
  by_contra hne
  push Not at hne
  obtain ⟨⟨x, hx1, hx2⟩, ⟨y, hy2, hy1⟩⟩ := hne
  have hxy2 : ρ₂ x ≠ ρ₂ y := fun h => hx2 (hy2.of_eq hx1.1 h)
  have hyx1 : ρ₁ y ≠ ρ₁ x := fun h => hy1 (hx1.of_eq hy2.1 h)
  obtain ⟨z₀, hz₀, hz₁, hz₂⟩ := exists_common hS hsel h₁ h₂ hx1 hy2
  classical
  set A := S.filter fun z => ¬(ρ₁ z = ρ₁ x ∧ ρ₂ z = ρ₂ y) with hA_def
  have hAS : A ⊆ S := filter_subset _ _
  have hxA : x ∈ A := mem_filter.2 ⟨hx1.1, fun h => hxy2 h.2⟩
  have hyA : y ∈ A := mem_filter.2 ⟨hy2.1, fun h => hyx1 h.1⟩
  have hcA : A.card ≤ n := by
    have : A.card < S.card :=
      card_lt_card (filter_ssubset.2 ⟨z₀, hz₀, fun h => h ⟨hz₁, hz₂⟩⟩)
    omega
  have hA1 : A.image ρ₁ = S.image ρ₁ := by
    apply Subset.antisymm (image_subset_image hAS)
    intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
    by_cases hp : ρ₁ w = ρ₁ x ∧ ρ₂ w = ρ₂ y
    · exact mem_image.2 ⟨x, hxA, hp.1.symm⟩
    · exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hp⟩, rfl⟩
  have hA2 : A.image ρ₂ = S.image ρ₂ := by
    apply Subset.antisymm (image_subset_image hAS)
    intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
    by_cases hp : ρ₁ w = ρ₁ x ∧ ρ₂ w = ρ₂ y
    · exact mem_image.2 ⟨y, hyA, hp.2.symm⟩
    · exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hp⟩, rfl⟩
  have hm := hsel A hAS ⟨x, hxA⟩ hcA
  exact (mem_filter.1 hm).2 ⟨(hx1.2 A hAS hcA hA1).symm, (hy2.2 A hAS hcA hA2).symm⟩

/-- A subset of `S` with the same image as `S` and with at most as many points as the image. -/
theorem exists_transversal (S : Finset α) (ρ : α → α) :
    ∃ A ⊆ S, A.image ρ = S.image ρ ∧ A.card ≤ (S.image ρ).card := by
  classical
  have hch : ∀ v ∈ S.image ρ, ∃ w ∈ S, ρ w = v := fun v hv => mem_image.1 hv
  choose! c hcS hcρ using hch
  refine ⟨(S.image ρ).image c, ?_, ?_, card_image_le⟩
  · intro w hw
    obtain ⟨v, hv, rfl⟩ := mem_image.1 hw
    exact hcS v hv
  · rw [image_image]
    apply Subset.antisymm
    · intro v hv
      obtain ⟨u, hu, rfl⟩ := mem_image.1 hv
      simpa only [Function.comp, hcρ u hu, mem_image] using hu
    · intro v hv
      exact mem_image.2 ⟨v, hv, hcρ v hv⟩

/-- Every contraction has a target. -/
theorem exists_target (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ : α → α}
    (h : IsContraction sel n S ρ) : ∃ z, IsTarget sel n S ρ z := by
  have hSne : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨A, hAS, hAi, hAc⟩ := exists_transversal S ρ
  have hAne := nonempty_of_image_eq hSne hAi
  have hAc' : A.card ≤ n := hAc.trans h.1
  refine ⟨sel A, hAS (hsel A hAS hAne hAc'), fun B hBS hBc hBi => ?_⟩
  exact h.2 A hAS B hBS hAne (nonempty_of_image_eq hSne hBi) hAc' hBc (hAi.trans hBi.symm)

/-- Some point of `S` is a target of every contraction. -/
theorem exists_adm (hn : 1 ≤ n) (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) : (adm sel n S).Nonempty := by
  classical
  have hSne : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨x₀, hx₀⟩ := hSne
  let tgt : (α → α) → Finset α := fun ρ => S.filter (IsTarget sel n S ρ)
  have hP : ∃ k, ∃ ρ, IsContraction sel n S ρ ∧ (tgt ρ).card = k := by
    refine ⟨_, fun _ => x₀, ⟨?_, fun A _ B _ hA hB _ _ _ => rfl⟩, rfl⟩
    calc (S.image fun _ => x₀).card ≤ ({x₀} : Finset α).card :=
          card_le_card fun v hv => by
            obtain ⟨w, -, rfl⟩ := mem_image.1 hv; exact mem_singleton_self _
      _ ≤ n := by simpa only [card_singleton] using hn
  obtain ⟨ρ₀, hρ₀, hk⟩ := Nat.find_spec hP
  obtain ⟨z, hz⟩ := exists_target hS hsel hρ₀
  refine ⟨z, mem_adm.2 ⟨hz.1, fun ρ hρ => ?_⟩⟩
  rcases target_nested hS hsel hρ₀ hρ with h | h
  · exact h z hz
  · have hsub : tgt ρ ⊆ tgt ρ₀ := fun w hw =>
      mem_filter.2 ⟨(mem_filter.1 hw).1, h w (mem_filter.1 hw).2⟩
    have hle : (tgt ρ₀).card ≤ (tgt ρ).card := hk ▸ Nat.find_min' hP ⟨ρ, hρ, rfl⟩
    have heq := eq_of_subset_of_card_le hsub hle
    have hz' : z ∈ tgt ρ₀ := mem_filter.2 ⟨hz.1, hz⟩
    rw [← heq] at hz'
    exact (mem_filter.1 hz').2

/-- Transport of common targets along a bijection `S' → S` compatible with `sel`. -/
theorem map_mem_adm {S' : Finset α} {ρ : α → α} (hinj : Set.InjOn ρ S')
    (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ)) {z : α}
    (hz : z ∈ adm sel n S') : ρ z ∈ adm sel n S := by
  classical
  obtain ⟨hzS', hz⟩ := mem_adm.1 hz
  have hzS : ρ z ∈ S := himg ▸ mem_image_of_mem ρ hzS'
  refine mem_adm.2 ⟨hzS, fun κ hκ => ⟨hzS, ?_⟩⟩
  have himg' : ∀ A' ⊆ S', A'.image ρ ⊆ S := fun A' hA' => himg ▸ image_subset_image hA'
  have hcomp : IsContraction sel n S' (κ ∘ ρ) := by
    refine ⟨by rw [← image_image, himg]; exact hκ.1, ?_⟩
    intro A' hA' B' hB' hA'ne hB'ne hA'c hB'c hi
    rw [← image_image, ← image_image (s := B')] at hi
    have := hκ.2 _ (himg' A' hA') _ (himg' B' hB') (hA'ne.image ρ) (hB'ne.image ρ)
      (card_image_le.trans hA'c) (card_image_le.trans hB'c) hi
    simp only [Function.comp, hhom A' hA' hA'ne hA'c, hhom B' hB' hB'ne hB'c]
    exact this
  intro A hAS hAc hAi
  set A' := S'.filter fun w => ρ w ∈ A with hA'_def
  have hA'S : A' ⊆ S' := filter_subset _ _
  have hA'i : A'.image ρ = A := by
    apply Subset.antisymm
    · intro v hv
      obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
      exact (mem_filter.1 hw).2
    · intro v hv
      have : v ∈ S'.image ρ := himg ▸ hAS hv
      obtain ⟨w, hw, rfl⟩ := mem_image.1 this
      exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hv⟩, rfl⟩
  have hA'c : A'.card ≤ n := by
    rw [← card_image_of_injOn (hinj.mono (coe_subset.2 hA'S)), hA'i]; exact hAc
  have hSne : S.Nonempty := ⟨_, hzS⟩
  have hAne : A.Nonempty := nonempty_of_image_eq hSne hAi
  have hA'ne : A'.Nonempty := by
    rw [← image_nonempty (f := ρ), hA'i]; exact hAne
  have hA'i' : A'.image (κ ∘ ρ) = S'.image (κ ∘ ρ) := by
    rw [← image_image, ← image_image, hA'i, himg, hAi]
  have := (hz _ hcomp).2 A' hA'S hA'c hA'i'
  simp only [Function.comp] at this
  rw [this, hhom A' hA'S hA'ne hA'c, hA'i]

/-- The common targets correspond under a bijection `S' → S` compatible with `sel`. -/
theorem image_adm {S' : Finset α} {ρ : α → α} (hinj : Set.InjOn ρ S')
    (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ))
    (hsel : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → sel A ∈ A) :
    (adm sel n S').image ρ = adm sel n S := by
  classical
  apply Subset.antisymm
  · intro v hv
    obtain ⟨z, hz, rfl⟩ := mem_image.1 hv
    exact map_mem_adm hinj himg hhom hz
  · -- the inverse bijection
    intro v₀ hv₀
    have : Nonempty α := ⟨v₀⟩
    set σ := Function.invFunOn ρ (S' : Set α) with hσ
    have hmapsS : ∀ v ∈ S, σ v ∈ S' ∧ ρ (σ v) = v := by
      intro v hv
      have : v ∈ ρ '' (S' : Set α) := by
        rw [← coe_image, himg]; exact hv
      exact ⟨Function.invFunOn_mem this, Function.invFunOn_eq this⟩
    have hσρ : ∀ w ∈ S', σ (ρ w) = w := fun w hw => hinj.leftInvOn_invFunOn hw
    have hinjσ : Set.InjOn σ S := fun v hv w hw h => by
      rw [← (hmapsS v hv).2, ← (hmapsS w hw).2, h]
    have himgσ : S.image σ = S' := by
      apply Subset.antisymm
      · intro w hw
        obtain ⟨v, hv, rfl⟩ := mem_image.1 hw
        exact (hmapsS v hv).1
      · intro w hw
        exact mem_image.2 ⟨ρ w, himg ▸ mem_image_of_mem ρ hw, hσρ w hw⟩
    have hσS' : ∀ A ⊆ S, A.image σ ⊆ S' := fun A hA => himgσ ▸ image_subset_image hA
    have hρσ : ∀ A ⊆ S, (A.image σ).image ρ = A := by
      intro A hA
      rw [image_image]
      conv_rhs => rw [← image_id (s := A)]
      exact image_congr fun v hv => (hmapsS v (hA hv)).2
    have hhomσ : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → σ (sel A) = sel (A.image σ) := by
      intro A hA hAne hAc
      have h1 := hhom (A.image σ) (hσS' A hA) (hAne.image σ) (card_image_le.trans hAc)
      rw [hρσ A hA] at h1
      rw [← h1, hσρ _ (hσS' A hA (hsel _ (hσS' A hA) (hAne.image σ)
        (card_image_le.trans hAc)))]
    have hvS := adm_subset sel n S hv₀
    exact mem_image.2 ⟨σ v₀, map_mem_adm hinjσ himgσ hhomσ hv₀, (hmapsS v₀ hvS).2⟩

/-- The point chosen in `S`: the default `d` when every point of `S` is a common target,
and otherwise `sel` of the common targets. -/
def pick (sel : Finset α → α) (n : ℕ) (S : Finset α) (d : α) : α :=
  if adm sel n S = S then d else sel (adm sel n S)

/-- The chosen point is a common target. -/
theorem pick_mem_adm (hn : 1 ≤ n) (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {d : α} (hd : d ∈ S) :
    pick sel n S d ∈ adm sel n S := by
  unfold pick
  split_ifs with h
  · rw [h]; exact hd
  · have hsub : adm sel n S ⊂ S := ssubset_of_subset_of_ne (adm_subset _ _ _) h
    have hc := card_lt_card hsub
    exact hsel _ (adm_subset _ _ _) (exists_adm hn hS hsel) (by omega)

/-- The choice is transported along a bijection `S' → S` compatible with `sel`. -/
theorem pick_map (hn : 1 ≤ n) {S' : Finset α} {ρ : α → α} (hS' : S'.card = n + 1)
    (hinj : Set.InjOn ρ S') (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ))
    (hsel : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → sel A ∈ A) (d : α) :
    ρ (pick sel n S' d) = pick sel n S (ρ d) := by
  have hadm := image_adm hinj himg hhom hsel
  have hiff : adm sel n S' = S' ↔ adm sel n S = S := by
    constructor
    · intro h; rw [← hadm, h, himg]
    · intro h
      apply eq_of_subset_of_card_le (adm_subset _ _ _)
      rw [← card_image_of_injOn (hinj.mono (coe_subset.2 (adm_subset _ _ _))), hadm, h,
        ← himg]
      exact (card_image_of_injOn hinj).ge
  unfold pick
  split_ifs with h h'
  · rfl
  · exact absurd (hiff.1 h) h'
  · exact absurd (hiff.2 ‹adm sel n S = S›) h
  · have hsub : adm sel n S' ⊂ S' := ssubset_of_subset_of_ne (adm_subset _ _ _) h
    have hc := card_lt_card hsub
    have hne : (adm sel n S').Nonempty := exists_adm hn hS' hsel
    rw [hhom _ (adm_subset _ _ _) hne (by omega), hadm]

end TopologyByExample.OpenProblems.Solutions.TbeOp2893

end

end _Consolidated_010

-- Source: TbeOp3854/Space.lean
section _Consolidated_011

/-!
# A variant of Burke's space

A variant of Burke's space: a point `inl A` for each member `A` of a maximal almost disjoint
family of admissible sets of reals, and an isolated point `inr r` for each real `r`. We prove that
it is Hausdorff, that compact sets are separated from outside points by compact open sets, and
the facts about the basic compact open neighbourhoods `bnbd A ε` used elsewhere; and that every
infinite bounded set of reals contains an admissible set.

Burke's space is described in H. Bennett and D. Lutzer, Canad. Math. Bull. 54 (2011), 193–206,
Example 4.2, after D. K. Burke; the variant here (reals instead of the Cantor set, convergence to a
point outside the set instead of a unique cluster point) is the agents' own adaptation. The
library's almost disjoint families of subsets of `ℕ`, used for the `Ψ`-spaces in
`TopologyByExample.Theorems.AlmostDisjointFamily`, are not reused, since the family here consists
of admissible sets of reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

/-- An admissible set of reals: infinite, converging (along the cofinite filter) to a point
outside the set. -/
def Admissible (A : Set ℝ) : Prop :=
  A.Infinite ∧ ∃ z ∉ A, Tendsto (Subtype.val : A → ℝ) cofinite (𝓝 z)

/-- A family of admissible sets, pairwise almost disjoint. -/
def IsADFamily (𝒜 : Set (Set ℝ)) : Prop :=
  (∀ A ∈ 𝒜, Admissible A) ∧ ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite

/-- A maximal almost disjoint family of admissible sets: every admissible set meets one of its
members in an infinite set. -/
theorem exists_maximal_adFamily :
    ∃ 𝒜 : Set (Set ℝ), IsADFamily 𝒜 ∧ ∀ B, Admissible B → ∃ A ∈ 𝒜, (A ∩ B).Infinite := by
  obtain ⟨M, hM⟩ := zorn_subset {𝒜 : Set (Set ℝ) | IsADFamily 𝒜} <| by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · rintro A ⟨𝒜, h𝒜, hA⟩
      exact (hc h𝒜).1 A hA
    · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
      rcases hchain.total h𝒜 hℬ with h | h
      · exact (hc hℬ).2 A (h hA) B hB hAB
      · exact (hc h𝒜).2 A hA B (h hB) hAB
  refine ⟨M, hM.prop, fun B hB => ?_⟩
  by_contra! h
  by_cases hBM : B ∈ M
  · exact hB.1 (by simpa only [Std.le_refl, inf_of_le_left] using h B hBM)
  have hins : IsADFamily (insert B M) := by
    refine ⟨?_, ?_⟩
    · rintro A (rfl | hA)
      exacts [hB, hM.prop.1 A hA]
    · rintro A (rfl | hA) C (rfl | hC) hAC
      · exact absurd rfl hAC
      · rw [inter_comm]; exact h C hC
      · exact h A hA
      · exact hM.prop.2 A hA C hC hAC
  exact hBM (hM.eq_of_subset hins (subset_insert _ _) ▸ mem_insert B M)

/-- The chosen maximal family. -/
def fam : Set (Set ℝ) := exists_maximal_adFamily.choose

/-- The chosen family is almost disjoint and consists of admissible sets. -/
theorem fam_isADFamily : IsADFamily fam := exists_maximal_adFamily.choose_spec.1

/-- Maximality of `fam`. -/
theorem fam_maximal (B : Set ℝ) (hB : Admissible B) : ∃ A ∈ fam, (A ∩ B).Infinite :=
  exists_maximal_adFamily.choose_spec.2 B hB

/-- The index set of the non-isolated points: the members of `fam`. -/
abbrev Idx : Type := fam

/-- The chosen limit of a member of the family. -/
def lim (A : Idx) : ℝ := (fam_isADFamily.1 A.val A.property).2.choose

/-- The chosen limit of a member lies outside it. -/
theorem lim_not_mem (A : Idx) : lim A ∉ A.val := (fam_isADFamily.1 A.val A.property).2.choose_spec.1

/-- A member of the family converges, along the cofinite filter, to its chosen limit. -/
theorem tendsto_lim (A : Idx) :
    Tendsto (Subtype.val : A.val → ℝ) cofinite (𝓝 (lim A)) :=
  (fam_isADFamily.1 A.val A.property).2.choose_spec.2

/-- The underlying type of the space: a point `inl A` for each member `A` of the family, and an
isolated point `inr r` for each real `r`. -/
abbrev Burke : Type := Idx ⊕ ℝ

/-- The topology: a set is open when, for each `inl A` in it, it contains `inr r` for all but
finitely many `r ∈ A`. -/
instance : TopologicalSpace Burke where
  IsOpen U := ∀ A : Idx, Sum.inl A ∈ U → {r ∈ A.val | Sum.inr r ∉ U}.Finite
  isOpen_univ _ _ := by simp only [mem_univ, not_true_eq_false, and_false, ofPred_false,
      finite_empty]
  isOpen_inter U V hU hV A hA :=
    ((hU A hA.1).union (hV A hA.2)).subset fun r ⟨hr, hrUV⟩ => by
      by_cases hrU : Sum.inr r ∈ U
      · exact Or.inr ⟨hr, fun hrV => hrUV ⟨hrU, hrV⟩⟩
      · exact Or.inl ⟨hr, hrU⟩
  isOpen_sUnion s hs A := by
    rintro ⟨t, ht, hAt⟩
    exact (hs t ht A hAt).subset fun r ⟨hr, hrs⟩ => ⟨hr, fun hrt => hrs ⟨t, ht, hrt⟩⟩

/-- The definition of the open sets of `Burke`. -/
theorem isOpen_iff {U : Set Burke} :
    IsOpen U ↔ ∀ A : Idx, Sum.inl A ∈ U → {r ∈ A.val | Sum.inr r ∉ U}.Finite := Iff.rfl

/-- Every isolated point `inr r` is open. -/
theorem isOpen_singleton_inr (r : ℝ) : IsOpen ({Sum.inr r} : Set Burke) := by
  intro A hA
  simp only [mem_singleton_iff, reduceCtorEq] at hA

/-- The set `{inl A} ∪ inr '' S`. -/
def nbd (A : Idx) (S : Set ℝ) : Set Burke := insert (Sum.inl A) (Sum.inr '' S)

/-- The only non-isolated point of `nbd A S` is `inl A`. -/
@[simp]
theorem inl_mem_nbd {A B : Idx} {S : Set ℝ} : Sum.inl B ∈ nbd A S ↔ B = A := by
  simp only [nbd, mem_insert_iff, Sum.inl.injEq, mem_image, reduceCtorEq, and_false, exists_const,
      or_false]

/-- `inr r` lies in `nbd A S` exactly when `r ∈ S`. -/
@[simp]
theorem inr_mem_nbd {A : Idx} {S : Set ℝ} {r : ℝ} : Sum.inr r ∈ nbd A S ↔ r ∈ S := by
  simp only [nbd, mem_insert_iff, reduceCtorEq, mem_image, Sum.inr.injEq, exists_eq_right, false_or]

/-- `nbd A S` is compact when `S ⊆ A`: the points `inr r`, `r ∈ S`, converge to `inl A`. -/
theorem isCompact_nbd (A : Idx) {S : Set ℝ} (hS : S ⊆ A.val) : IsCompact (nbd A S) := by
  have hf : Tendsto (Sum.inr ∘ Subtype.val : S → Burke) cofinite (𝓝 (Sum.inl A)) := by
    rw [tendsto_def]
    intro U hU
    obtain ⟨V, hVU, hV, hAV⟩ := mem_nhds_iff.1 hU
    rw [mem_cofinite]
    refine (((hV A hAV).preimage Subtype.val_injective.injOn).preimage
      (inclusion_injective hS).injOn).subset ?_
    intro r hr
    exact ⟨hS r.property, fun h => hr (hVU h)⟩
  have := hf.isCompact_insert_range_of_cofinite
  rwa [range_comp, Subtype.range_coe] at this

/-- `nbd A S` is open when `S` contains all but finitely many points of `A`. -/
theorem isOpen_nbd (A : Idx) {S : Set ℝ} (hS : (A.val \ S).Finite) : IsOpen (nbd A S) := by
  intro B hB
  rw [inl_mem_nbd] at hB
  subst hB
  exact hS.subset fun r ⟨hr, hrS⟩ => ⟨hr, fun h => hrS (inr_mem_nbd.2 h)⟩

/-- `Burke` is Hausdorff. -/
instance : T2Space Burke := by
  refine ⟨fun x y hxy => ?_⟩
  rcases x with A | r <;> rcases y with B | s
  · have hAB : A ≠ B := fun h => hxy (congrArg _ h)
    have hfin : (A.val ∩ B.val).Finite :=
      fam_isADFamily.2 _ A.property _ B.property fun h => hAB (Subtype.ext h)
    refine ⟨nbd A (A.val \ B.val), nbd B (B.val \ A.val), isOpen_nbd A ?_, isOpen_nbd B ?_,
      inl_mem_nbd.2 rfl, inl_mem_nbd.2 rfl, disjoint_left.2 ?_⟩
    · rwa [sdiff_sdiff_right_self]
    · rwa [sdiff_sdiff_right_self, inter_comm]
    · rintro (C | t) h1 h2
      · simp only [inl_mem_nbd] at h1 h2
        exact hAB (h1.symm.trans h2)
      · simp only [inr_mem_nbd, Set.mem_sdiff] at h1 h2
        exact h1.2 h2.1
  · refine ⟨nbd A (A.val \ {s}), {Sum.inr s}, isOpen_nbd A ?_, isOpen_singleton_inr s,
      inl_mem_nbd.2 rfl, rfl, disjoint_singleton_right.2 ?_⟩
    · exact (finite_singleton s).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
    · simp only [inr_mem_nbd, Set.mem_sdiff, mem_singleton_iff, not_true_eq_false, and_false,
        not_false_eq_true]
  · refine ⟨{Sum.inr r}, nbd B (B.val \ {r}), isOpen_singleton_inr r, isOpen_nbd B ?_,
      rfl, inl_mem_nbd.2 rfl, disjoint_singleton_left.2 ?_⟩
    · exact (finite_singleton r).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
    · simp only [inr_mem_nbd, Set.mem_sdiff, mem_singleton_iff, not_true_eq_false, and_false,
        not_false_eq_true]
  · refine ⟨{Sum.inr r}, {Sum.inr s}, isOpen_singleton_inr r, isOpen_singleton_inr s, rfl, rfl,
      disjoint_singleton.2 hxy⟩

/-- Each point has a compact open neighbourhood avoiding any other given point. -/
theorem exists_compact_open_nhds_notMem {y x : Burke} (hyx : y ≠ x) :
    ∃ W : Set Burke, IsCompact W ∧ IsOpen W ∧ y ∈ W ∧ x ∉ W := by
  rcases y with A | r
  · rcases x with B | s
    · refine ⟨nbd A A.val, isCompact_nbd A subset_rfl, isOpen_nbd A (by simp),
        inl_mem_nbd.2 rfl, fun h => hyx (congrArg _ (inl_mem_nbd.1 h).symm)⟩
    · refine ⟨nbd A (A.val \ {s}), isCompact_nbd A sdiff_subset, isOpen_nbd A ?_,
        inl_mem_nbd.2 rfl, by simp⟩
      exact (finite_singleton s).subset fun t ⟨_, ht⟩ => by_contra fun h => ht ⟨‹_›, h⟩
  · exact ⟨{Sum.inr r}, isCompact_singleton, isOpen_singleton_inr r, rfl, Ne.symm hyx⟩

/-- Compact sets are separated from outside points by compact open sets. -/
theorem exists_compact_open_sep {K : Set Burke} (hK : IsCompact K) {x : Burke} (hx : x ∉ K) :
    ∃ V : Set Burke, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V := by
  have hW (y : K) := exists_compact_open_nhds_notMem (fun h : y.val = x => hx (h ▸ y.property))
  choose W hWc hWo hyW hxW using hW
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo fun y hy => mem_iUnion.2 ⟨⟨y, hy⟩, hyW _⟩
  refine ⟨⋃ i ∈ t, W i, t.isCompact_biUnion fun i _ => hWc i,
    isOpen_biUnion fun i _ => hWo i, ht, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun i _ => hxW i

/-- The basic neighbourhood `M(A, ε)`. -/
def bnbd (A : Idx) (ε : ℝ) : Set Burke := nbd A (A.val ∩ ball (lim A) ε)

/-- The basic neighbourhoods are compact. -/
theorem isCompact_bnbd (A : Idx) (ε : ℝ) : IsCompact (bnbd A ε) :=
  isCompact_nbd A inter_subset_left

/-- The basic neighbourhoods of positive radius are open. -/
theorem isOpen_bnbd (A : Idx) {ε : ℝ} (hε : 0 < ε) : IsOpen (bnbd A ε) := by
  refine isOpen_nbd A ?_
  have hfin := eventually_cofinite.1 ((tendsto_lim A).eventually (ball_mem_nhds _ hε))
  refine (hfin.image Subtype.val).subset ?_
  rintro r ⟨hr, hrb⟩
  exact ⟨⟨r, hr⟩, fun h => hrb ⟨hr, h⟩, rfl⟩

/-- The only non-isolated point of `bnbd A ε` is `inl A`. -/
theorem inl_mem_bnbd_iff {A B : Idx} {ε : ℝ} : Sum.inl B ∈ bnbd A ε ↔ B = A := inl_mem_nbd

/-- An isolated point `inr r` of `bnbd A ε` has `r ∈ A` within `ε` of the limit of `A`. -/
theorem inr_mem_bnbd {A : Idx} {ε r : ℝ} (h : Sum.inr r ∈ bnbd A ε) :
    r ∈ A.val ∧ dist r (lim A) < ε :=
  inr_mem_nbd.1 h

/-- An open set containing `inl A` contains `inr r` for all but finitely many `r ∈ A`. -/
theorem finite_of_isOpen {U : Set Burke} (hU : IsOpen U) {A : Idx} (hA : Sum.inl A ∈ U) :
    {r ∈ A.val | Sum.inr r ∉ U}.Finite := hU A hA

/-- Every infinite bounded set of reals contains an admissible set. -/
theorem exists_admissible_subset {T : Set ℝ} (hT : T.Infinite) (hb : Bornology.IsBounded T) :
    ∃ B ⊆ T, Admissible B := by
  set e := hT.natEmbedding
  set u : ℕ → ℝ := fun n => (e n).val
  have hu : Function.Injective u := fun m n h => e.injective (Subtype.ext h)
  obtain ⟨L, -, φ, hφ, hlim⟩ := tendsto_subseq_of_bounded hb (x := u) fun n => (e n).property
  set v := u ∘ φ
  have hv : Function.Injective v := hu.comp hφ.injective
  refine ⟨v '' {n | v n ≠ L}, ?_, ?_, L, ?_, ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    exact (e (φ n)).property
  · refine (infinite_of_finite_compl ?_).image hv.injOn
    refine Subsingleton.finite fun m hm n hn => hv ?_
    simp only [mem_compl_iff, mem_ofPred_eq, not_not] at hm hn
    rw [hm, hn]
  · rintro ⟨n, hn, h⟩
    exact hn h
  · rw [tendsto_def]
    intro U hU
    rw [← Nat.cofinite_eq_atTop] at hlim
    have hfin : {n | v n ∉ U}.Finite := eventually_cofinite.1 (hlim.eventually hU)
    rw [mem_cofinite]
    refine ((hfin.image v).preimage Subtype.val_injective.injOn).subset ?_
    intro x hx
    obtain ⟨n, -, hn⟩ := x.property
    exact ⟨n, show v n ∉ U by rw [hn]; exact hx, hn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3854

end

end _Consolidated_011

-- Source: TbeOp4268/Separation.lean
section _Consolidated_012

/-!
# Separating closed sets with countably many nonisolated points

In a space in which every point has arbitrarily small clopen neighbourhoods, two disjoint closed
sets `A` and `B` such that only countably many points of `A ∪ B` are nonisolated have disjoint
open neighbourhoods. Enumerate those points; at each step cover the current point by a clopen
set that misses the other closed set and everything chosen so far for the other side. The
isolated points of `A` and of `B` are added at the end.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

variable {X : Type*} [TopologicalSpace X]

/-- One step of the separation: given the current pair of sets and a point `p`, enlarge the
first set by a clopen neighbourhood of `p` missing `B` and the second set if `p ∈ A`, and
symmetrically if `p ∈ B`. -/
noncomputable def sepStep (A B : Set X) (UV : Set X × Set X) (p : X) : Set X × Set X := by
  classical
  exact if h : p ∈ A ∧ ∃ W, IsClopen W ∧ p ∈ W ∧ Disjoint W (B ∪ UV.2) then
      (UV.1 ∪ h.2.choose, UV.2)
    else if h' : p ∈ B ∧ ∃ W, IsClopen W ∧ p ∈ W ∧ Disjoint W (A ∪ UV.1) then
      (UV.1, UV.2 ∪ h'.2.choose)
    else UV

/-- The pairs of sets built by iterating `sepStep` along the sequence `f`. -/
noncomputable def sepSeq (A B : Set X) (f : ℕ → X) : ℕ → Set X × Set X
  | 0 => (∅, ∅)
  | n + 1 => sepStep A B (sepSeq A B f n) (f n)

/-- The invariant of the separation: both sets are clopen, the first misses `B`, the second
misses `A`, and they are disjoint. -/
def SepInv (A B : Set X) (UV : Set X × Set X) : Prop :=
  IsClopen UV.1 ∧ IsClopen UV.2 ∧ Disjoint UV.1 B ∧ Disjoint UV.2 A ∧ Disjoint UV.1 UV.2

/-- A step preserves the invariant and enlarges both sets. -/
theorem sepStep_spec (A B : Set X) (UV : Set X × Set X) (p : X) (h : SepInv A B UV) :
    SepInv A B (sepStep A B UV p) ∧ UV ≤ sepStep A B UV p := by
  classical
  obtain ⟨h1, h2, h1B, h2A, h12⟩ := h
  unfold sepStep
  split_ifs with hA hB
  · obtain ⟨hWc, -, hWd⟩ := hA.2.choose_spec
    rw [disjoint_union_right] at hWd
    refine ⟨⟨h1.union hWc, h2, disjoint_union_left.2 ⟨h1B, hWd.1⟩, h2A,
      disjoint_union_left.2 ⟨h12, hWd.2⟩⟩, subset_union_left, le_rfl⟩
  · obtain ⟨hWc, -, hWd⟩ := hB.2.choose_spec
    rw [disjoint_union_right] at hWd
    refine ⟨⟨h1, h2.union hWc, h1B, disjoint_union_left.2 ⟨h2A, hWd.1⟩,
      disjoint_union_right.2 ⟨h12, hWd.2.symm⟩⟩, le_rfl, subset_union_left⟩
  · exact ⟨⟨h1, h2, h1B, h2A, h12⟩, le_rfl⟩

/-- Every stage of the construction satisfies the invariant. -/
theorem sepSeq_inv (A B : Set X) (f : ℕ → X) (n : ℕ) : SepInv A B (sepSeq A B f n) := by
  induction n with
  | zero => exact ⟨isClopen_empty, isClopen_empty, disjoint_bot_left, disjoint_bot_left,
      disjoint_bot_left⟩
  | succ n ih => exact (sepStep_spec A B _ _ ih).1

/-- The stages of the construction increase. -/
theorem sepSeq_mono (A B : Set X) (f : ℕ → X) : Monotone (sepSeq A B f) :=
  monotone_nat_of_le_succ fun n ↦ (sepStep_spec A B _ (f n) (sepSeq_inv A B f n)).2

/-- If every point has arbitrarily small clopen neighbourhoods, then each point of `A` (resp.
`B`) lies in the first (resp. second) set after its own step. -/
theorem mem_sepSeq_succ
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) (f : ℕ → X) (n : ℕ) :
    (f n ∈ A → f n ∈ (sepSeq A B f (n + 1)).1) ∧ (f n ∈ B → f n ∈ (sepSeq A B f (n + 1)).2) := by
  classical
  obtain ⟨h1, h2, h1B, h2A, h12⟩ := sepSeq_inv A B f n
  simp only [sepSeq, sepStep]
  constructor
  · intro hpA
    have hex : ∃ W, IsClopen W ∧ f n ∈ W ∧ Disjoint W (B ∪ (sepSeq A B f n).2) := by
      obtain ⟨W, hW, hpW, hWU⟩ := hb (f n) (B ∪ (sepSeq A B f n).2)ᶜ
        (hB.union h2.isClosed).isOpen_compl
        (by simp [disjoint_left.1 hAB hpA, disjoint_left.1 h2A.symm hpA])
      exact ⟨W, hW, hpW, subset_compl_iff_disjoint_right.1 hWU⟩
    rw [dite_eq_left ⟨hpA, hex⟩]
    exact Or.inr (⟨hpA, hex⟩ : f n ∈ A ∧ _).2.choose_spec.2.1
  · intro hpB
    have hpA : f n ∉ A := fun h ↦ disjoint_left.1 hAB h hpB
    have hex : ∃ W, IsClopen W ∧ f n ∈ W ∧ Disjoint W (A ∪ (sepSeq A B f n).1) := by
      obtain ⟨W, hW, hpW, hWU⟩ := hb (f n) (A ∪ (sepSeq A B f n).1)ᶜ
        (hA.union h1.isClosed).isOpen_compl
        (by simp [hpA, disjoint_left.1 h1B.symm hpB])
      exact ⟨W, hW, hpW, subset_compl_iff_disjoint_right.1 hWU⟩
    rw [dite_eq_right (fun h ↦ hpA h.1), dite_eq_left ⟨hpB, hex⟩]
    exact Or.inr (⟨hpB, hex⟩ : f n ∈ B ∧ _).2.choose_spec.2.1

/-- The set of isolated points of a set is open. -/
theorem isOpen_isolated (A : Set X) : IsOpen {x | x ∈ A ∧ IsOpen ({x} : Set X)} :=
  isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨{x}, fun _ hy ↦ (mem_singleton_iff.1 hy) ▸ hx, hx.2, rfl⟩

/-- In a space in which every point has arbitrarily small clopen neighbourhoods, two disjoint
closed sets whose union has only countably many nonisolated points have disjoint open
neighbourhoods. -/
theorem exists_open_separation_of_countable
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hc : ((A ∪ B) ∩ {x | ¬ IsOpen ({x} : Set X)}).Countable) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, fun x ↦ isEmptyElim x, fun x ↦ isEmptyElim x,
      disjoint_bot_left⟩
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.1 hc
  let s := sepSeq A B f
  have hmem := mem_sepSeq_succ hb hA hB hAB f
  refine ⟨(⋃ n, (s n).1) ∪ {x | x ∈ A ∧ IsOpen ({x} : Set X)},
    (⋃ n, (s n).2) ∪ {x | x ∈ B ∧ IsOpen ({x} : Set X)},
    (isOpen_iUnion fun n ↦ (sepSeq_inv A B f n).1.isOpen).union (isOpen_isolated A),
    (isOpen_iUnion fun n ↦ (sepSeq_inv A B f n).2.1.isOpen).union (isOpen_isolated B),
    ?_, ?_, ?_⟩
  · intro x hx
    by_cases ho : IsOpen ({x} : Set X)
    · exact Or.inr ⟨hx, ho⟩
    · obtain ⟨n, rfl⟩ := hf ⟨Or.inl hx, ho⟩
      exact Or.inl (mem_iUnion.2 ⟨n + 1, (hmem n).1 hx⟩)
  · intro x hx
    by_cases ho : IsOpen ({x} : Set X)
    · exact Or.inr ⟨hx, ho⟩
    · obtain ⟨n, rfl⟩ := hf ⟨Or.inr hx, ho⟩
      exact Or.inl (mem_iUnion.2 ⟨n + 1, (hmem n).2 hx⟩)
  · rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rw [disjoint_iUnion_left]
      intro m
      rw [disjoint_iUnion_right]
      intro n
      have h := (sepSeq_inv A B f (max m n)).2.2.2.2
      exact h.mono ((sepSeq_mono A B f (le_max_left m n)).1)
        ((sepSeq_mono A B f (le_max_right m n)).2)
    · rw [disjoint_iUnion_left]
      exact fun m ↦ (sepSeq_inv A B f m).2.2.1.mono_right fun x hx ↦ hx.1
    · rw [disjoint_iUnion_right]
      exact fun n ↦ ((sepSeq_inv A B f n).2.2.2.1.mono_right fun x hx ↦ hx.1).symm
    · exact hAB.mono (fun x hx ↦ hx.1) (fun x hx ↦ hx.1)

end TopologyByExample.OpenProblems.Solutions.TbeOp4268

end

end _Consolidated_012

-- Source: TbeOp4512/Cells.lean
section _Consolidated_013

/-!
# Stopping at the first partition that refines an open cover

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter
open scoped Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4512

/-- Points have the same labels through step `n`. -/
@[expose] def cell {X L : Type} (f : ℕ → X → L) (n : ℕ) (x : X) : Set X :=
  {y | ∀ m ≤ n, f m y = f m x}

private theorem cell_overlap {X L : Type} {f : ℕ → X → L} {n m : ℕ} {x y z : X}
    (h : n ≤ m) (hx : z ∈ cell f n x) (hy : z ∈ cell f m y) :
    cell f n x = cell f n y := by
  have He (k) (hk : k ≤ n) : f k x = f k y := (hx k hk).symm.trans (hy k (hk.trans h))
  ext w
  exact forall_congr' fun k => forall_congr' fun hk => by rw [He k hk]

/-- If the atoms of successively more labels get arbitrarily fine, every open cover has
a disjoint open refinement covering all points in the interiors of their atoms. -/
theorem stopping_refinement {X L : Type} [TopologicalSpace X] (f : ℕ → X → L)
    (U : Set (Set X)) (hf : ∀ x, ∃ n, ∃ W ∈ U, cell f n x ⊆ W) :
    ∃ V : Set (Set X), (∀ D ∈ V, IsOpen D ∧ ∃ W ∈ U, D ⊆ W) ∧ V.PairwiseDisjoint id ∧
      ∀ x, (∀ n, x ∈ interior (cell f n x)) → x ∈ ⋃₀ V := by
  classical
  let k (x : X) := Nat.find (hf x)
  let V := range fun x => interior (cell f (k x) x)
  have hgood (x : X) : ∃ W ∈ U, cell f (k x) x ⊆ W := Nat.find_spec (hf x)
  have hEq {x y z : X} (h : k x ≤ k y) (hx : z ∈ cell f (k x) x) (hy : z ∈ cell f (k y) y) :
      cell f (k x) x = cell f (k y) y := by
    have he := cell_overlap h hx hy
    have hsmall : ∃ W ∈ U, cell f (k x) y ⊆ W := he ▸ hgood x
    have hxy : k x = k y := h.antisymm (Nat.find_min' (hf y) hsmall)
    simpa only [← hxy] using he
  refine ⟨V, ?_, ?_, fun x hx => mem_sUnion.mpr ⟨_, mem_range_self x, hx _⟩⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨W, hw, hW⟩ := hgood x
    exact ⟨isOpen_interior, W, hw, interior_subset.trans hW⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hn
    apply disjoint_left.mpr
    intro z hx hy
    have ha := interior_subset hx
    have hb := interior_subset hy
    rcases le_total (k x) (k y) with h | h
    · exact hn (congrArg interior (hEq h ha hb))
    · exact hn (congrArg interior (hEq h hb ha).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp4512

end

end _Consolidated_013
