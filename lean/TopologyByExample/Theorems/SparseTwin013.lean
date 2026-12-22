/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin013`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenPatterns
section _Consolidated_001

/-!
# Finite clopen patterns and their compact realizations

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The clopen set specified by a signed coordinate. -/
def literal (A : ι → Clopens X) (i : ι × Bool) : Clopens X :=
  if i.2 then A i.1 else (A i.1)ᶜ

/-- A finite Boolean pattern of clopen coordinates. -/
def cell (A : ι → Clopens X) (s : Finset (ι × Bool)) : Set X :=
  ⋂ i ∈ s, (literal A i : Set X)

/-- Finite Boolean patterns are clopen. -/
theorem isClopen_cell (A : ι → Clopens X) (s : Finset (ι × Bool)) :
    IsClopen (cell A s) := isClopen_biInter_finset fun i _ ↦ (literal A i).isClopen

/-- The complete membership pattern of a point. -/
def signature (A : ι → Clopens X) (x : X) (i : ι) : Bool := by
  classical
  exact decide (x ∈ A i)

/-- A point satisfies a literal exactly when its signature has the indicated value. -/
theorem mem_literal_iff (A : ι → Clopens X) (x : X) (i : ι × Bool) :
    x ∈ (literal A i : Set X) ↔ signature A x i.1 = i.2 := by
  classical
  rcases i with ⟨i, b⟩
  cases b <;> simp [literal, signature, Clopens.coe_compl]

/-- Membership in a finite pattern in terms of coordinates. -/
theorem mem_cell_iff (A : ι → Clopens X) (s : Finset (ι × Bool)) (x : X) :
    x ∈ cell A s ↔ ∀ i ∈ s, signature A x i.1 = i.2 := by
  simp only [cell, mem_iInter, mem_literal_iff]

/-- Combining patterns intersects their realizations. -/
theorem cell_union [DecidableEq ι] (A : ι → Clopens X) (s t : Finset (ι × Bool)) :
    cell A (s ∪ t) = cell A s ∩ cell A t := by
  classical
  ext x
  simp only [mem_cell_iff, Finset.mem_union, or_imp, forall_and, mem_inter_iff]

/-- The fibre of a complete Boolean signature. -/
def fibre (A : ι → Clopens X) (t : ι → Bool) : Set X := {x | signature A x = t}

/-- A signature fibre is an intersection of clopen literals. -/
theorem fibre_eq_iInter (A : ι → Clopens X) (t : ι → Bool) :
    fibre A t = ⋂ i, (literal A (i, t i) : Set X) := by
  ext x
  simp only [fibre, mem_ofPred, mem_iInter, mem_literal_iff]
  exact funext_iff

/-- Countably many coordinates give G-delta fibres. -/
theorem isGδ_fibre [Countable ι] (A : ι → Clopens X) (t : ι → Bool) :
    IsGδ (fibre A t) := by
  rw [fibre_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun i ↦ (literal A (i, t i)).isOpen

/-- Two clopen families realize exactly the same finite Boolean patterns. -/
def SamePatterns (A : ι → Clopens X) (B : ι → Clopens Y) : Prop :=
  ∀ s, (cell A s).Nonempty ↔ (cell B s).Nonempty

/-- Pattern equivalence is symmetric. -/
theorem SamePatterns.symm {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) : SamePatterns B A := fun s ↦ (h s).symm

/-- Compactness upgrades agreement on finite patterns to agreement on complete signatures. -/
theorem SamePatterns.exists_signature [CompactSpace Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B) (x : X) :
    ∃ y : Y, signature B y = signature A x := by
  classical
  have hn : (⋂ i, (literal B (i, signature A x i) : Set Y)).Nonempty := by
    apply CompactSpace.iInter_nonempty (fun i ↦ (literal B (i, signature A x i)).isClosed)
    intro s
    let f : ι → ι × Bool := fun i ↦ (i, signature A x i)
    have hx : x ∈ cell A (s.image f) := by
      rw [mem_cell_iff]
      rintro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      rfl
    obtain ⟨y, hy⟩ := (h (s.image f)).mp ⟨x, hx⟩
    refine ⟨y, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    exact (mem_literal_iff B y _).mpr
      ((mem_cell_iff B _ y).mp hy (f i) (Finset.mem_image.mpr ⟨i, hi, rfl⟩))
  rw [← fibre_eq_iInter] at hn
  exact hn

/-- Points in the same fibre satisfy the same finite patterns. -/
theorem mem_cell_of_signature_eq {A : ι → Clopens X} {B : ι → Clopens Y}
    {x : X} {y : Y} (h : signature A x = signature B y) (s : Finset (ι × Bool)) :
    x ∈ cell A s ↔ y ∈ cell B s := by
  simp only [mem_cell_iff, h]

/-- Reindexing a clopen family transports a finite pattern by its image. -/
theorem cell_reindex [DecidableEq ι] {κ : Type*} (A : ι → Clopens X) (f : κ → ι)
    (s : Finset (κ × Bool)) :
    cell (A ∘ f) s = cell A (s.image (fun i ↦ (f i.1, i.2))) := by
  classical
  ext x
  simp only [mem_cell_iff, Finset.mem_image, forall_exists_index, and_imp,
    forall_apply_eq_imp_iff₂]
  rfl

/-- Agreement of finite patterns survives arbitrary reindexing. -/
theorem SamePatterns.reindex {κ : Type*} {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) (f : κ → ι) : SamePatterns (A ∘ f) (B ∘ f) := by
  classical
  intro s
  rw [cell_reindex, cell_reindex]
  exact h _

/-- Changing only unused coordinates does not change a finite pattern. -/
theorem cell_congr_on {A B : ι → Clopens X} (s : Finset (ι × Bool))
    (h : ∀ i ∈ s, A i.1 = B i.1) : cell A s = cell B s := by
  classical
  ext x
  simp only [mem_cell_iff]
  apply forall_congr'
  intro i
  apply forall_congr'
  intro hi
  exact Iff.of_eq (congrArg (fun C : Clopens X ↦ decide (x ∈ C) = i.2) (h i hi))

end TopologyByExample.ClopenPatterns

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelian.ProductChars
section _Consolidated_002

/-!
# Continuous characters of the circle and of products

* `exists_zpow_of_circle_char`: every continuous homomorphism `Circle → Circle` is `z ↦ z ^ n`
  for an integer `n`. The composite with `Circle.exp` is lifted along the covering map
  `Circle.exp : ℝ → Circle`; the lift is additive by uniqueness of lifts, hence linear, and the
  slope is an integer because `Circle.exp (2 * π) = 1`.
* `circleRoots p`: the subgroup of `p`-th roots of unity in the circle; every homomorphism from
  it to the circle is again a power map (`exists_zpow_of_circleRoots_hom`).
* `exists_finset_char_pi`: a continuous character of a product `A → H` depends on finitely many
  coordinates: it is the product of its restrictions to finitely many coordinate copies of `H`.
  Indeed, continuity at `1` gives a finite set `F` of coordinates such that the subgroup of
  points equal to `1` on `F` maps into the open arc of half-width `π / 2` around `1`, hence to
  `1` (`Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two`).
* `exists_finset_zpow_char_pi`: if every continuous character of `H` is a power of a fixed one
  `ι`, then every continuous character of `A → H` has the form `x ↦ ∏ a ∈ F, ι (x a) ^ n a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Real Set

/-! ### Characters of the circle -/

/-- A continuous homomorphism `ℝ → Circle`, viewed through `Circle.exp`, has a continuous
additive lift: it is `t ↦ Circle.exp (c * t)` for a real number `c`. -/
theorem exists_mul_of_continuous_hom_exp (φ : ℝ → Circle) (hφ : Continuous φ)
    (hadd : ∀ s t, φ (s + t) = φ s * φ t) :
    ∃ c : ℝ, ∀ t, φ t = Circle.exp (c * t) := by
  have h0 : φ 0 = 1 := by
    have := hadd 0 0
    rw [add_zero] at this
    exact left_eq_mul.mp this |>.symm ▸ rfl
  obtain ⟨L, ⟨hL0, hL⟩, huniq⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨φ, hφ⟩ 0 0 (by simp only [Circle.exp_zero, ContinuousMap.coe_mk, h0])
  have hLt : ∀ t, Circle.exp (L t) = φ t := fun t => congrFun hL t
  have hLadd : ∀ s t, L (s + t) = L s + L t := by
    intro s t
    let L' : C(ℝ, ℝ) := ⟨fun t => L (s + t) - L s, by fun_prop⟩
    have hL' : L' = L := huniq L' ⟨by simp only [ContinuousMap.coe_mk, add_zero, sub_self, L'], by
      funext t
      simp only [Function.comp_apply, ContinuousMap.coe_mk, L', Circle.exp_sub, hLt, hadd]
      simp only [mul_div_cancel_left]⟩
    have := congrArg (fun F : C(ℝ, ℝ) => F t) hL'
    simp only [ContinuousMap.coe_mk, L'] at this
    linarith
  let Lh : ℝ →+ ℝ := ⟨⟨L, hL0⟩, hLadd⟩
  refine ⟨L 1, fun t => ?_⟩
  have : L t = t * L 1 := by
    have := map_real_smul Lh L.continuous t 1
    simpa [Lh] using this
  rw [← hLt, this, mul_comm]

/-- Every continuous homomorphism from the circle to itself is a power map. -/
theorem exists_zpow_of_circle_char (ψ : ContinuousMonoidHom Circle Circle) :
    ∃ n : ℤ, ∀ z, ψ z = z ^ n := by
  obtain ⟨c, hc⟩ := exists_mul_of_continuous_hom_exp (fun t => ψ (Circle.exp t))
    (by fun_prop) (fun s t => by simp only [Circle.exp_add, map_mul])
  have h2π : Circle.exp (c * (2 * π)) = 1 := by
    rw [← hc]
    simp only [Circle.exp_two_pi, map_one]
  obtain ⟨n, hn⟩ := Circle.exp_eq_one.mp h2π
  have hcn : c = n := by
    have hπ : (2 * π) ≠ 0 := by positivity
    exact mul_right_cancel₀ hπ hn
  refine ⟨n, fun z => ?_⟩
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [hc, hcn, ← Circle.exp_zsmul, zsmul_eq_mul]

/-! ### Roots of unity in the circle -/

/-- The subgroup of `p`-th roots of unity in the circle. -/
noncomputable def circleRoots (p : ℕ) : Subgroup Circle :=
  (powMonoidHom p : Circle →* Circle).ker

/-- Membership in `circleRoots p`. -/
theorem mem_circleRoots {p : ℕ} {z : Circle} : z ∈ circleRoots p ↔ z ^ p = 1 :=
  Iff.rfl

/-- The `p`-th roots of unity form a closed subset of the circle. -/
theorem isClosed_circleRoots (p : ℕ) : IsClosed (circleRoots p : Set Circle) :=
  isClosed_eq (continuous_pow p) continuous_const

/-- The `p`-th roots of unity form a compact group. -/
instance (p : ℕ) : CompactSpace (circleRoots p) :=
  isCompact_iff_compactSpace.mp (isClosed_circleRoots p).isCompact

/-- The standard generator `Circle.exp (2 * π / p)` of the `p`-th roots of unity. -/
noncomputable def circleRootGen (p : ℕ) : Circle :=
  Circle.exp (2 * π / p)

/-- `circleRootGen p` is a `p`-th root of unity. -/
theorem circleRootGen_mem {p : ℕ} (hp : p ≠ 0) : circleRootGen p ∈ circleRoots p := by
  rw [mem_circleRoots, circleRootGen, ← Circle.exp_nsmul, nsmul_eq_mul]
  rw [mul_div_cancel₀ _ (by exact_mod_cast hp)]
  exact Circle.exp_two_pi

/-- Every `p`-th root of unity in the circle is a power of `circleRootGen p`. -/
theorem exists_eq_circleRootGen_zpow {p : ℕ} (hp : p ≠ 0) {z : Circle} (hz : z ^ p = 1) :
    ∃ m : ℤ, z = circleRootGen p ^ m := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [← Circle.exp_nsmul, nsmul_eq_mul] at hz
  obtain ⟨m, hm⟩ := Circle.exp_eq_one.mp hz
  refine ⟨m, ?_⟩
  rw [circleRootGen, ← Circle.exp_zsmul, zsmul_eq_mul]
  congr 1
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp
  field_simp
  linarith

/-- Every homomorphism from the `p`-th roots of unity to the circle is a power map. -/
theorem exists_zpow_of_circleRoots_hom {p : ℕ} (hp : p ≠ 0) (ψ : circleRoots p →* Circle) :
    ∃ n : ℤ, ∀ z, ψ z = (z : Circle) ^ n := by
  let ζ : circleRoots p := ⟨circleRootGen p, circleRootGen_mem hp⟩
  have hζ : ψ ζ ^ p = 1 := by
    rw [← map_pow]
    have : ζ ^ p = 1 := Subtype.ext (circleRootGen_mem hp)
    rw [this, map_one]
  obtain ⟨k, hk⟩ := exists_eq_circleRootGen_zpow hp hζ
  refine ⟨k, fun z => ?_⟩
  obtain ⟨m, hm⟩ := exists_eq_circleRootGen_zpow hp (mem_circleRoots.mp z.property)
  have hz : z = ζ ^ m := Subtype.ext (by simpa only [SubgroupClass.coe_zpow, ζ] using hm)
  rw [hz, map_zpow, hk, Subgroup.coe_zpow, ← zpow_mul, ← zpow_mul, mul_comm]

/-! ### Characters of products -/

/-- The arc of half-width `π / 2` around `1` contains `1`. -/
theorem one_mem_centeredArc_half : (1 : Circle) ∈ Circle.centeredArc (π / 2) :=
  ⟨0, by simp [pi_pos], Circle.exp_zero⟩

/-- A continuous character of a product `A → H` is the product of its restrictions to finitely
many coordinates. -/
theorem exists_finset_char_pi {A H : Type*} [DecidableEq A] [CommGroup H] [TopologicalSpace H]
    (ψ : ContinuousMonoidHom (A → H) Circle) :
    ∃ F : Finset A, ∀ x : A → H, ψ x = ∏ a ∈ F, ψ (Pi.mulSingle a (x a)) := by
  have hopen : IsOpen (ψ ⁻¹' Circle.centeredArc (π / 2)) :=
    (Circle.isOpen_centeredArc (π / 2)).preimage ψ.continuous
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hopen 1 (by simpa using one_mem_centeredArc_half)
  have hker : ∀ y : A → H, (∀ a ∈ F, y a = 1) → ψ y = 1 := by
    intro y hy
    apply Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two
    intro k _
    rw [← map_pow]
    apply hsub
    intro a ha
    simp only [Pi.pow_apply, hy a ha, one_pow]
    exact (hu a ha).2
  refine ⟨F, fun x => ?_⟩
  set P := ∏ a ∈ F, Pi.mulSingle a (x a) with hP
  have hy : ∀ a ∈ F, (P⁻¹ * x) a = 1 := by
    intro a ha
    simp only [hP, Pi.mul_apply, Pi.inv_apply, Finset.prod_apply, Pi.mulSingle_apply,
        Finset.prod_ite_eq, ha, ↓reduceIte, inv_mul_cancel]
  have : x = P * (P⁻¹ * x) := by group
  rw [this, map_mul, hker _ hy, mul_one, hP, map_prod]
  refine Finset.prod_congr rfl fun a ha => ?_
  congr 2
  simp only [Pi.mul_apply, Finset.prod_apply, Pi.mulSingle_apply, Finset.prod_ite_eq, ha,
      ↓reduceIte, Pi.inv_apply, inv_mul_cancel, mul_one]

/-- If every continuous character of `H` is a power of a fixed character `ι`, then every
continuous character of `A → H` is `x ↦ ∏ a ∈ F, ι (x a) ^ n a` for a finite set `F` of
coordinates and integers `n a`. -/
theorem exists_finset_zpow_char_pi {A H : Type*} [CommGroup H] [TopologicalSpace H]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    (ψ : ContinuousMonoidHom (A → H) Circle) :
    ∃ (F : Finset A) (n : A → ℤ), ∀ x : A → H, ψ x = ∏ a ∈ F, ι (x a) ^ n a := by
  classical
  obtain ⟨F, hF⟩ := exists_finset_char_pi ψ
  have hφ : ∀ a, ∃ n : ℤ, ∀ h, ψ (Pi.mulSingle a h) = ι h ^ n := fun a =>
    hpow (ψ.comp ⟨MonoidHom.mulSingle (fun _ => H) a,
      continuous_mulSingle (A := fun _ : A => H) a⟩)
  choose n hn using hφ
  exact ⟨F, n, fun x => by rw [hF x]; exact Finset.prod_congr rfl fun a _ => hn a (x a)⟩

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableExtent
section _Consolidated_003

/-!
# Countable extent

A topological space has *countable extent* if every uncountable subset has an accumulation
point; equivalently, every closed discrete subset is countable. We state it as
`∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)`.

## Main statements

* `TopologyByExample.isClosed_and_isDiscrete_iff_forall_not_accPt`: a set is closed and discrete
  iff it has no accumulation point.
* `TopologyByExample.countableExtent_iff`: the two forms of countable extent agree.
* `TopologyByExample.countableExtent_of_lindelofSpace`: a Lindelöf space has countable extent.
* `TopologyByExample.countable_of_countableExtent`: a discrete space with countable extent is
  countable.

## Tags

extent, closed discrete set, accumulation point, Lindelöf

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set is closed and discrete if and only if no point is an accumulation point of it. -/
theorem isClosed_and_isDiscrete_iff_forall_not_accPt {s : Set X} :
    IsClosed s ∧ IsDiscrete s ↔ ∀ x, ¬AccPt x (𝓟 s) := by
  rw [isClosed_and_discrete_iff]
  refine forall_congr' fun x ↦ ?_
  rw [AccPt, not_neBot, disjoint_iff]

/-- Every uncountable set has an accumulation point if and only if every closed discrete set is
countable. -/
theorem countableExtent_iff :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      ∀ s : Set X, IsClosed s → IsDiscrete s → s.Countable := by
  refine forall_congr' fun s ↦ ?_
  rw [not_imp_comm, not_exists, ← isClosed_and_isDiscrete_iff_forall_not_accPt, and_imp]

/-- A Lindelöf space has countable extent: a closed discrete subset of it is Lindelöf and
discrete, hence countable. -/
theorem countableExtent_of_lindelofSpace [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  countableExtent_iff.2 fun _ hc hd ↦ hc.isLindelof.countable_of_isDiscrete hd

/-- A discrete space with countable extent is countable, the whole space being closed and
discrete. -/
theorem countable_of_countableExtent [DiscreteTopology X]
    (h : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : Countable X :=
  countable_univ_iff.1 (countableExtent_iff.1 h _ isClosed_univ IsDiscrete.univ)

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableMetrizableTotallyDisconnected
section _Consolidated_004

/-!
# Countable metrizable spaces are totally disconnected

A connected set in a metric space has a connected image under the distance function from any of its
points, an interval of `ℝ`; if the set is countable the interval is countable, hence degenerate.

## Main declarations

* `totallyDisconnectedSpace_of_countable_metrizable`: a countable metrizable space is totally
  disconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

/-- A countable metric space is totally disconnected. -/
theorem totallyDisconnectedSpace_of_countable_metric (X : Type*) [MetricSpace X] [Countable X] :
    TotallyDisconnectedSpace X := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  intro x
  have key : ∀ y ∈ connectedComponent x, y = x := by
    intro y hy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.2 (Ne.symm hne)
    have hpre : IsPreconnected ((fun p => dist x p) '' connectedComponent x) :=
      isPreconnected_connectedComponent.image _ (continuous_const.dist continuous_id).continuousOn
    have hsub := hpre.Icc_subset (a := 0) ⟨x, mem_connectedComponent, dist_self x⟩ ⟨y, hy, rfl⟩
    have hcount : (Icc (0 : ℝ) (dist x y)).Countable :=
      (Set.to_countable _ |>.image _).mono hsub
    have := Cardinal.mk_Icc_real hd
    rw [← Cardinal.le_aleph0_iff_set_countable, this] at hcount
    exact absurd hcount (not_le.2 Cardinal.aleph0_lt_continuum)
  intro y hy z hz
  rw [key y hy, key z hz]

/-- A countable metrizable space is totally disconnected. -/
theorem totallyDisconnectedSpace_of_countable_metrizable (X : Type*) [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [Countable X] : TotallyDisconnectedSpace X := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact totallyDisconnectedSpace_of_countable_metric X

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.DoubleJones
section _Consolidated_005

/-!
# The double Jones construction

Integer-indexed copies of a space are given two ideal ends. Gluing adjacent copies
alternately along two disjoint closed sets gives the double Jones construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DoubleJones

/-- A family of copies of a space indexed by the integers, with two ideal ends. -/
inductive Raw (Y : Type*)
  | neg | pos | layer (n : ℤ) (y : Y)

namespace Raw

variable {Y : Type*} [TopologicalSpace Y]

instance : TopologicalSpace (Raw Y) where
  IsOpen U := (∀ n, IsOpen (layer n ⁻¹' U)) ∧
    (neg ∈ U → ∃ N : ℤ, ∀ n ≤ N, ∀ y, layer n y ∈ U) ∧
    (pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, layer n y ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, by simp⟩, fun _ ↦ ⟨0, by simp⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), ?_, ?_⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨a, ha⟩ := hU.2.1 hu
      obtain ⟨b, hb⟩ := hV.2.1 hv
      exact ⟨min a b, fun n hn y ↦ ⟨ha n (hn.trans (min_le_left ..)) y,
        hb n (hn.trans (min_le_right ..)) y⟩⟩
    · rintro ⟨hu, hv⟩
      obtain ⟨a, ha⟩ := hU.2.2 hu
      obtain ⟨b, hb⟩ := hV.2.2 hv
      exact ⟨max a b, fun n hn y ↦ ⟨ha n ((le_max_left ..).trans hn) y,
        hb n ((le_max_right ..).trans hn) y⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · rintro ⟨U, hU, he⟩
      obtain ⟨N, hN⟩ := (hS U hU).2.1 he
      exact ⟨N, fun n hn y ↦ mem_sUnion_of_mem (hN n hn y) hU⟩
    · rintro ⟨U, hU, he⟩
      obtain ⟨N, hN⟩ := (hS U hU).2.2 he
      exact ⟨N, fun n hn y ↦ mem_sUnion_of_mem (hN n hn y) hU⟩

/-- Openness is determined on each level and by ordinary full tails at the ends. -/
theorem isOpen_iff {U : Set (Raw Y)} : IsOpen U ↔
    (∀ n, IsOpen (layer n ⁻¹' U)) ∧
    (neg ∈ U → ∃ N : ℤ, ∀ n ≤ N, ∀ y, layer n y ∈ U) ∧
    (pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, layer n y ∈ U) := Iff.rfl

/-- The corresponding test for closedness. -/
theorem isClosed_iff {F : Set (Raw Y)} : IsClosed F ↔
    (∀ n, IsClosed (layer n ⁻¹' F)) ∧
    (neg ∉ F → ∃ N : ℤ, ∀ n ≤ N, ∀ y, layer n y ∉ F) ∧
    (pos ∉ F → ∃ N : ℤ, ∀ n ≥ N, ∀ y, layer n y ∉ F) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff, mem_compl_iff]

/-- Inclusion of an integer level is continuous. -/
theorem continuous_layer (n : ℤ) : Continuous (layer (Y := Y) n) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1 n

omit [TopologicalSpace Y] in
private theorem preimage_layer_image (m n : ℤ) (A : Set Y) :
    layer m ⁻¹' layer n '' A = if m = n then A else ∅ := by
  ext x
  by_cases h : m = n <;> simp [h, eq_comm]

/-- Each integer level is open. -/
theorem isOpenMap_layer (n : ℤ) : IsOpenMap (layer (Y := Y) n) := by
  intro A hA
  refine isOpen_iff.mpr ⟨fun m ↦ ?_, by simp, by simp⟩
  rw [preimage_layer_image]
  split <;> first | assumption | exact isOpen_empty

/-- Each integer level is closed. -/
theorem isClosedMap_layer (n : ℤ) : IsClosedMap (layer (Y := Y) n) := by
  intro A hA
  refine isClosed_iff.mpr ⟨fun m ↦ ?_, fun _ ↦ ⟨n-1, ?_⟩, fun _ ↦ ⟨n+1, ?_⟩⟩
  · rw [preimage_layer_image]
    split <;> first | assumption | exact isClosed_empty
  · intro m hm y
    simp only [mem_image, layer.injEq, show n ≠ m by omega, false_and, and_false, exists_false,
        not_false_eq_true]
  · intro m hm y
    simp only [mem_image, layer.injEq, show n ≠ m by omega, false_and, and_false, exists_false,
        not_false_eq_true]

/-- The upper tail starting at a specified level. -/
def upper (N : ℤ) : Set (Raw Y) := {p | match p with
  | neg => False
  | pos => True
  | layer n _ => N ≤ n}

/-- The lower tail ending at a specified level. -/
def lower (N : ℤ) : Set (Raw Y) := {p | match p with
  | neg => True
  | pos => False
  | layer n _ => n ≤ N}

theorem isClopen_upper (N : ℤ) : IsClopen (upper (Y := Y) N) := by
  have hp (n : ℤ) : layer n ⁻¹' upper (Y := Y) N = if N ≤ n then univ else ∅ := by
    by_cases h : N ≤ n <;> ext y <;> simp [upper, h]
  constructor
  · refine isClosed_iff.mpr ⟨fun n ↦ ?_, fun _ ↦ ⟨N-1, fun n h _ ↦ by change ¬N ≤ n; omega⟩,
      fun h ↦ (h trivial).elim⟩
    rw [hp]; split <;> simp
  · refine isOpen_iff.mpr ⟨fun n ↦ ?_, False.elim, fun _ ↦ ⟨N, fun _ h _ ↦ h⟩⟩
    rw [hp]; split <;> simp

theorem isClopen_lower (N : ℤ) : IsClopen (lower (Y := Y) N) := by
  have he : lower (Y := Y) N = (upper (N+1))ᶜ := by
    ext x
    cases x with
    | neg => simp only [lower, mem_ofPred_eq, upper, Order.add_one_le_iff, mem_compl_iff,
        not_false_eq_true]
    | pos => simp only [lower, mem_ofPred_eq, upper, Order.add_one_le_iff, mem_compl_iff,
        not_true_eq_false]
    | layer n y => change n ≤ N ↔ ¬N+1 ≤ n; omega
  rw [he]
  exact (isClopen_upper _).compl

instance [RegularSpace Y] : RegularSpace (Raw Y) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hU
  obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
  rcases x with _ | _ | ⟨n, y⟩
  · obtain ⟨N, hN⟩ := (isOpen_iff.mp hO).2.1 hx
    refine ⟨lower N, (isClopen_lower N).2.mem_nhds trivial, (isClopen_lower N).1, ?_⟩
    rintro (_ | _ | ⟨i, z⟩) h
    · exact hOU hx
    · exact False.elim h
    · exact hOU (hN i h z)
  · obtain ⟨N, hN⟩ := (isOpen_iff.mp hO).2.2 hx
    refine ⟨upper N, (isClopen_upper N).2.mem_nhds trivial, (isClopen_upper N).1, ?_⟩
    rintro (_ | _ | ⟨i, z⟩) h
    · exact False.elim h
    · exact hOU hx
    · exact hOU (hN i h z)
  · obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset
      (((isOpen_iff.mp hO).1 n).mem_nhds hx)
    refine ⟨layer n '' C, (isOpenMap_layer n).image_mem_nhds hC,
      isClosedMap_layer n C hCc, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hOU (hCO hz)

instance [T1Space Y] : T1Space (Raw Y) := by
  constructor
  rintro (_ | _ | ⟨n, y⟩)
  · exact isClosed_iff.mpr ⟨fun _ ↦ by simp [preimage], by simp,
      fun _ ↦ ⟨0, by simp⟩⟩
  · exact isClosed_iff.mpr ⟨fun _ ↦ by simp [preimage], fun _ ↦ ⟨0, by simp⟩, by simp⟩
  · simpa only [image_singleton] using isClosedMap_layer n { y } isClosed_singleton

end Raw

/-- Closed disjoint gluing loci in the spaces at the levels. -/
structure Data (Y : Type*) [TopologicalSpace Y] where
  /-- The closed set identified across an even-to-odd pair of levels. -/
  H : Set Y
  /-- The closed set identified across an odd-to-even pair of levels. -/
  K : Set Y
  closedH : IsClosed H
  closedK : IsClosed K
  disjoint : Disjoint H K

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- Points of the quotient, in which adjacent representatives of a glued point
are assigned a single integer index. -/
inductive Space (d : Data Y)
  | neg | pos | point (n : ℤ) (y : Y)

namespace Data

/-- The integer label of a point in the image of level n. -/
noncomputable def slot (n : ℤ) (y : Y) : ℤ := by
  classical
  exact if y ∈ d.H then n / 2 else if y ∈ d.K then (n+1) / 2 else n

/-- Inclusion of one unglued level in the quotient. -/
noncomputable def chart (n : ℤ) (y : Y) : Space d := .point (d.slot n y) y

/-- The quotient map from the two-ended sum. -/
noncomputable def quotient : Raw Y → Space d
  | .neg => .neg
  | .pos => .pos
  | .layer n y => d.chart n y

theorem surjective_quotient : Function.Surjective d.quotient := by
  rintro (_ | _ | ⟨k, y⟩)
  · exact ⟨.neg, rfl⟩
  · exact ⟨.pos, rfl⟩
  · by_cases h : y ∈ d.H ∨ y ∈ d.K
    · refine ⟨.layer (2*k) y, ?_⟩
      rcases h with h | h <;> simp [quotient, chart, slot, h]
      omega
    · exact ⟨.layer k y, by simp only [quotient, chart, slot, not_or.mp h, ↓reduceIte]⟩

noncomputable instance : TopologicalSpace (Space d) := .coinduced d.quotient inferInstance

/-- The map gives the glued space its quotient topology. -/
theorem isQuotientMap : IsQuotientMap d.quotient := ⟨⟨rfl⟩, d.surjective_quotient⟩

theorem continuous_chart (n : ℤ) : Continuous (d.chart n) :=
  d.isQuotientMap.continuous.comp (Raw.continuous_layer n)

/-- Representatives sharing a normalized label lie on the same or adjacent levels. -/
theorem nearby {m n : ℤ} {y : Y} (h : d.slot m y = d.slot n y) :
    m - 1 ≤ n ∧ n ≤ m + 1 := by
  unfold slot at h
  split at h
  · omega
  · split at h <;> omega

/-- The coincidence set of two levels is closed. -/
theorem closed_equal_slots (m n : ℤ) : IsClosed {y | d.slot m y = d.slot n y} := by
  classical
  by_cases he : m = n
  · simp only [he, ofPred_true, isClosed_univ]
  have hset : {y | d.slot m y = d.slot n y} =
      (if m/2 = n/2 then d.H else ∅) ∪ (if (m+1)/2 = (n+1)/2 then d.K else ∅) := by
    ext y
    by_cases hH : y ∈ d.H
    · have hK := disjoint_left.mp d.disjoint hH
      split_ifs <;> simp_all [slot]
    · by_cases hK : y ∈ d.K <;> split_ifs <;> simp_all [slot]
  rw [hset]
  exact IsClosed.union (by split <;> simp [d.closedH]) (by split <;> simp [d.closedK])

/-- A closed subset of the two-ended sum has closed image in the glued space. -/
theorem isClosedMap : IsClosedMap d.quotient := by
  intro C hC
  apply d.isQuotientMap.isClosed_preimage.mp
  obtain ⟨hlev, hlo, hhi⟩ := Raw.isClosed_iff.mp hC
  apply Raw.isClosed_iff.mpr
  refine ⟨fun m ↦ ?_, ?_, ?_⟩
  · have he : Raw.layer m ⁻¹' d.quotient ⁻¹' (d.quotient '' C) =
        ⋃ n ∈ Finset.Icc (m-1) (m+1), ((Raw.layer n ⁻¹' C) ∩ {y | d.slot m y = d.slot n y}) := by
      ext y
      constructor
      · rintro ⟨(_ | _ | ⟨n, z⟩), hz, h⟩ <;> try contradiction
        change Space.point _ _ = Space.point _ _ at h
        obtain ⟨hs, rfl⟩ := Space.point.inj h
        exact mem_iUnion₂.mpr ⟨n, Finset.mem_Icc.mpr (d.nearby hs.symm), hz, hs.symm⟩
      · intro hy
        obtain ⟨n, _, hn, hs⟩ := mem_iUnion₂.mp hy
        exact ⟨.layer n y, hn, congrArg (fun k ↦ Space.point k y) hs.symm⟩
    rw [he]
    exact isClosed_biUnion_finset fun n _ ↦ (hlev n).inter (d.closed_equal_slots m n)
  · intro he
    obtain ⟨N, hN⟩ := hlo (fun h ↦ he ⟨.neg, h, rfl⟩)
    refine ⟨N-1, fun n hn y ↦ ?_⟩
    rintro ⟨(_ | _ | ⟨j, z⟩), hz, hh⟩ <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hh
    have := d.nearby hs.symm
    exact hN j (by omega) _ hz
  · intro he
    obtain ⟨N, hN⟩ := hhi (fun h ↦ he ⟨.pos, h, rfl⟩)
    refine ⟨N+1, fun n hn y ↦ ?_⟩
    rintro ⟨(_ | _ | ⟨j, z⟩), hz, hh⟩ <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hh
    have := d.nearby hs.symm
    exact hN j (by omega) _ hz

/-- A full original level is always a closed embedded copy of the starting space. -/
theorem closedEmbedding_chart (n : ℤ) : IsClosedEmbedding (d.chart n) :=
  IsClosedEmbedding.of_continuous_injective_isClosedMap (d.continuous_chart n)
    (fun _ _ h ↦ (Space.point.inj h).2) (d.isClosedMap.comp (Raw.isClosedMap_layer n))

/-- Membership of an open set can be tested on the original planks and at the two ends. -/
theorem isOpen_iff {U : Set (Space d)} : IsOpen U ↔
    (∀ n, IsOpen (d.chart n ⁻¹' U)) ∧
    (Space.neg ∈ U → ∃ N : ℤ, ∀ n ≤ N, ∀ y, d.chart n y ∈ U) ∧
    (Space.pos ∈ U → ∃ N : ℤ, ∀ n ≥ N, ∀ y, d.chart n y ∈ U) := Iff.rfl

/-- Every fibre of the quotient map is finite. -/
theorem finite_fibre (x : Space d) : (d.quotient ⁻¹' {x}).Finite := by
  obtain ⟨z, rfl⟩ := d.surjective_quotient x
  cases z with
  | neg =>
    suffices d.quotient ⁻¹' {d.quotient .neg} = {Raw.neg} by rw [this]; exact finite_singleton _
    ext (_ | _ | ⟨_, _⟩) <;> simp [quotient, chart]
  | pos =>
    suffices d.quotient ⁻¹' {d.quotient .pos} = {Raw.pos} by rw [this]; exact finite_singleton _
    ext (_ | _ | ⟨_, _⟩) <;> simp [quotient, chart]
  | layer n y =>
    apply ((finite_Icc (n-1) (n+1)).image (fun m ↦ Raw.layer m y)).subset
    rintro (_ | _ | ⟨m, z⟩) hx <;> try contradiction
    obtain ⟨hs, rfl⟩ := Space.point.inj hx
    exact ⟨m, d.nearby hs.symm, rfl⟩

instance [T1Space Y] : T1Space (Space d) := by
  constructor
  intro x
  obtain ⟨z, rfl⟩ := d.surjective_quotient x
  simpa only [image_singleton] using d.isClosedMap { z } isClosed_singleton

instance [RegularSpace Y] : RegularSpace (Space d) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hx
  obtain ⟨O, hOU, hO, hxo⟩ := mem_nhds_iff.mp hx
  have hpre := hO.preimage d.isQuotientMap.continuous
  have hK : d.quotient ⁻¹' O ∈ 𝓝ˢ (d.quotient ⁻¹' {x}) :=
    hpre.mem_nhdsSet.mpr (preimage_mono (singleton_subset_iff.mpr hxo))
  obtain ⟨V, hV, hKV, hVU⟩ := (d.finite_fibre x).isCompact.exists_isOpen_closure_subset hK
  have hW := isClosedMap_iff_kernImage.mp d.isClosedMap hV
  refine ⟨d.quotient '' closure V, mem_of_superset (hW.mem_nhds ?_) ?_,
    d.isClosedMap _ isClosed_closure, (image_subset_iff.mpr hVU).trans hOU⟩
  · exact fun z hz ↦ hKV hz
  · intro w hw
    obtain ⟨z, rfl⟩ := d.surjective_quotient w
    exact ⟨z, subset_closure (hw rfl), rfl⟩

/-- On the complement of both gluing sets, an open piece of any level remains open. -/
theorem isOpen_chart_image {O : Set Y} (hO : IsOpen O) (hH : Disjoint O d.H)
    (hK : Disjoint O d.K) (n : ℤ) : IsOpen (d.chart n '' O) := by
  apply d.isOpen_iff.mpr
  refine ⟨fun m ↦ ?_, by simp [chart], by simp [chart]⟩
  have he : d.chart m ⁻¹' d.chart n '' O = if m = n then O else ∅ := by
    ext y
    constructor
    · rintro ⟨z, hz, hh⟩
      obtain ⟨hs, rfl⟩ := Space.point.inj hh
      have h1 := disjoint_left.mp hH hz
      have h2 := disjoint_left.mp hK hz
      simp only [slot, h1, h2, ↓reduceIte] at hs
      simpa only [hs, ↓reduceIte] using hz
    · by_cases hm : m = n
      · subst m
        simpa only [↓reduceIte, mem_preimage,
            mem_image] using fun h : y ∈ O ↦ (mem_image_of_mem (d.chart n) h)
      · simp only [hm, ↓reduceIte, mem_empty_iff_false, mem_preimage, mem_image, IsEmpty.forall_iff]
  rw [he]
  split <;> first | exact hO | exact isOpen_empty

/-- Every choice of a point on each level approaches the upper end. -/
theorem tendsto_pos (y : ℤ → Y) : Tendsto (fun n ↦ d.chart n (y n)) atTop (𝓝 Space.pos) := by
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hU).2.2 hx
  exact eventually_atTop.mpr ⟨N, fun n hn ↦ hN n hn _⟩

/-- Every choice of a point on each level approaches the lower end in the reverse direction. -/
theorem tendsto_neg (y : ℤ → Y) : Tendsto (fun n ↦ d.chart n (y n)) atBot (𝓝 Space.neg) := by
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨N, hN⟩ := (d.isOpen_iff.mp hU).2.1 hx
  exact eventually_atBot.mpr ⟨N, fun n hn ↦ hN n hn _⟩

end Data
end TopologyByExample.DoubleJones

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.FundamentalGroupTransfer
section _Consolidated_006

/-!
# Fundamental groups and homeomorphisms, products and regrouping

* `MulEquiv.piCongrLeft`, `MulEquiv.piCongrLeft'`: transport of a product of groups along an
  equivalence of the index types;
* `fundamentalGroupoidEquivOfHomeomorph`, `fundamentalGroupMulEquivOfHomeomorph`: a
  homeomorphism induces an equivalence of fundamental groupoids and isomorphisms of fundamental
  groups;
* `fundamentalGroupProdMulEquiv`: the fundamental group of a binary product is the product of
  the fundamental groups; `nonempty_fundamentalGroup_prod_mulEquiv`: a simply connected factor
  does not change the fundamental group;
* `nonempty_mulEquiv_pi_prod`, `nonempty_mulEquiv_pi_prod_of_fibre`: a countable product of
  groups in which every group of a given family occurs infinitely often is isomorphic to the
  product over `J × ℕ` of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology Function

/-! ### Transport of products of groups along an equivalence of indices -/

namespace MulEquiv

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft'`
as a `MulEquiv`. -/
@[simps!]
def piCongrLeft' {ι ι' : Type*} (M : ι → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M i) ≃* ((i : ι') → M (e.symm i)) where
  toEquiv := Equiv.piCongrLeft' M e
  map_mul' _ _ := rfl

/-- Transport dependent functions through an equivalence of the index types: `Equiv.piCongrLeft`
as a `MulEquiv`. -/
def piCongrLeft {ι ι' : Type*} (M : ι' → Type*) [∀ i, Mul (M i)] (e : ι ≃ ι') :
    ((i : ι) → M (e i)) ≃* ((i : ι') → M i) :=
  (piCongrLeft' M e.symm).symm

end MulEquiv

namespace TopologyByExample

/-! ### Homeomorphisms and products -/

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism induces an equivalence of fundamental groupoids. -/
def fundamentalGroupoidEquivOfHomeomorph (e : X ≃ₜ Y) :
    FundamentalGroupoid X ≌ FundamentalGroupoid Y :=
  .mk (FundamentalGroupoid.map e.toContinuousMap) (FundamentalGroupoid.map e.symm.toContinuousMap)
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp only [ContinuousMap.id_apply, Homeomorph.symm_comp_toContinuousMap])
    (eqToIso <| by
      rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_id]
      congr 1
      ext
      simp only [Homeomorph.toContinuousMap_comp_symm, ContinuousMap.id_apply])

/-- A homeomorphism induces an isomorphism of fundamental groups. -/
def fundamentalGroupMulEquivOfHomeomorph (e : X ≃ₜ Y) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (e x) :=
  (fundamentalGroupoidEquivOfHomeomorph e).fullyFaithfulFunctor.mulEquivEnd
    (FundamentalGroupoid.mk x)

/-- The fundamental group of a binary product is the product of the fundamental groups: the
isomorphism sends a loop to its two coordinate loops. -/
def fundamentalGroupProdMulEquiv (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x × FundamentalGroup Y y where
  toFun g := (FundamentalGroup.map (ContinuousMap.fst) (x, y) g,
    FundamentalGroup.map (ContinuousMap.snd) (x, y) g)
  invFun g := .of (Path.Homotopic.prod g.1.toPath g.2.toPath)
  left_inv g := by
    ext1
    exact Path.Homotopic.prod_projLeft_projRight g.toPath
  right_inv g := by
    ext1
    · ext1
      exact Path.Homotopic.projLeft_prod _ _
    · ext1
      exact Path.Homotopic.projRight_prod _ _
  map_mul' g h := Prod.ext (map_mul _ g h) (map_mul _ g h)

/-- A simply connected factor does not change the fundamental group. -/
def fundamentalGroupProdMulEquivOfSimplyConnected [SimplyConnectedSpace Y] (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x :=
  letI : Unique (FundamentalGroup Y y) := uniqueOfSubsingleton 1
  (fundamentalGroupProdMulEquiv x y).trans MulEquiv.prodUnique

/-- If `X` is path connected and `Y` simply connected, the fundamental group of `X × Y` at any
point is isomorphic to that of `X` at any point. -/
theorem nonempty_fundamentalGroup_prod_mulEquiv [PathConnectedSpace X] [SimplyConnectedSpace Y]
    (p : X × Y) (x : X) : Nonempty (FundamentalGroup (X × Y) p ≃* FundamentalGroup X x) :=
  ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected p (x, p.2)).trans
    (fundamentalGroupProdMulEquivOfSimplyConnected x p.2)⟩

end Transfer

/-! ### Regrouping products of groups -/

section Regroup

variable {J : Type} (G : J → Type*) [∀ j, Mul (G j)]

/-- A countable product in which each factor is isomorphic to `G (c k)` and every fibre of `c`
is infinite is isomorphic to `∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod_of_fibre {K : Type} [Countable K] (H : K → Type*)
    [∀ k, Mul (H k)] (c : K → J) (hc : ∀ k, Nonempty (H k ≃* G (c k)))
    (hinf : ∀ j, {k | c k = j}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  have e1 : ∀ j, {k // c k = j} ≃ ℕ := fun j ↦
    have : Infinite {k // c k = j} := (hinf j).to_subtype
    (nonempty_denumerable {k // c k = j}).some.eqv
  let e : K ≃ J × ℕ :=
    (Equiv.sigmaFiberEquiv c).symm.trans ((Equiv.sigmaCongrRight e1).trans
      (Equiv.sigmaEquivProd J ℕ))
  exact ⟨(MulEquiv.piCongrRight fun k ↦ (hc k).some).trans
    (MulEquiv.piCongrLeft (fun p : J × ℕ ↦ G p.1) e)⟩

/-- A countable product in which every factor is isomorphic to some `G j`, for pairwise
non-isomorphic `G j`, each occurring infinitely often, is isomorphic to
`∏_{(j, n) : J × ℕ} G j`. -/
theorem nonempty_mulEquiv_pi_prod (huniq : ∀ j j', Nonempty (G j ≃* G j') → j = j') {K : Type}
    [Countable K] (H : K → Type*) [∀ k, Mul (H k)] (hex : ∀ k, ∃ j, Nonempty (H k ≃* G j))
    (h : ∀ j, {k | Nonempty (H k ≃* G j)}.Infinite) :
    Nonempty ((∀ k, H k) ≃* ∀ p : J × ℕ, G p.1) := by
  choose c hc using hex
  exact nonempty_mulEquiv_pi_prod_of_fibre G H c hc fun j ↦
    (h j).mono fun k hk ↦ huniq _ _ ⟨(hc k).some.symm.trans (Nonempty.some hk)⟩

end Regroup

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.HilbertNormGraph
section _Consolidated_007

/-!
# Coordinates and the norm determine Hilbert-space convergence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped lp InnerProductSpace
namespace TopologyByExample.HilbertNormGraph

/-- Coordinate convergence and norm convergence imply convergence of the inner product
with the proposed limit. -/
theorem tendsto_inner_self_of_coordinates_norm {ι : Type*} {l : Filter ι}
    {f : ι → ℓ²(ℕ, ℝ)} {x : ℓ²(ℕ, ℝ)}
    (hc : ∀ n, Tendsto (fun i => f i n) l (𝓝 (x n)))
    (hn : Tendsto (fun i => ‖f i‖) l (𝓝 ‖x‖)) :
    Tendsto (fun i => inner ℝ (f i) x) l (𝓝 (inner ℝ x x)) := by
  let v (n : ℕ) : ℓ²(ℕ, ℝ) := ∑ k ∈ Finset.range n, lp.single 2 k (x k)
  have hv : Tendsto v atTop (𝓝 x) :=
    (lp.hasSum_single (p := 2) (by norm_num) x).tendsto_sum_nat
  have hf (n : ℕ) : Tendsto (fun i => inner ℝ (f i) (v n)) l
      (𝓝 (inner ℝ x (v n))) := by
    simp only [v, inner_sum, lp.inner_single_right, real_inner_comm]
    exact tendsto_finsetSum _ fun k _ => (hc k).mul_const (x k)
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let M : ℝ := ‖x‖ + 1
  have hM : 0 < M := by dsimp only [M]; positivity
  have hb : ∀ᶠ i in l, ‖f i‖ < M := hn.eventually_lt_const (by dsimp only [M]; linarith)
  have hδ : 0 < ε / (4 * M) := by positivity
  obtain ⟨n, hn'⟩ := (Metric.tendsto_atTop.mp hv) (ε / (4 * M)) hδ
  have htail : M * ‖x - v n‖ < ε / 4 := by
    have ht := hn' n le_rfl
    rw [dist_eq_norm, norm_sub_rev] at ht
    apply (lt_div_iff₀ (by norm_num : (0 : ℝ) < 4)).mpr
    have := (lt_div_iff₀ (by positivity : 0 < 4 * M)).mp ht
    nlinarith
  have hm := (Metric.tendsto_nhds.mp (hf n)) (ε / 2) (by positivity)
  filter_upwards [hb, hm] with i hi hmid
  have hleft : dist (inner ℝ (f i) x) (inner ℝ (f i) (v n)) < ε / 4 := by
    rw [dist_eq_norm, ← inner_sub_right]
    exact (norm_inner_le_norm (f i) (x - v n)).trans_lt
      ((mul_le_mul_of_nonneg_right hi.le (norm_nonneg _)).trans_lt htail)
  have hright : dist (inner ℝ x (v n)) (inner ℝ x x) < ε / 4 := by
    rw [dist_comm, dist_eq_norm, ← inner_sub_right]
    exact (norm_inner_le_norm x (x - v n)).trans_lt
      ((mul_le_mul_of_nonneg_right (by dsimp only [M]; linarith : ‖x‖ ≤ M)
        (norm_nonneg _)).trans_lt htail)
  have htri := dist_triangle (inner ℝ (f i) x) (inner ℝ (f i) (v n)) (inner ℝ x x)
  have htri' := dist_triangle (inner ℝ (f i) (v n)) (inner ℝ x (v n)) (inner ℝ x x)
  linarith

/-- Pointwise coordinates together with the norm determine strong Hilbert convergence. -/
theorem tendsto_of_coordinates_norm {ι : Type*} {l : Filter ι}
    {f : ι → ℓ²(ℕ, ℝ)} {x : ℓ²(ℕ, ℝ)}
    (hc : ∀ n, Tendsto (fun i => f i n) l (𝓝 (x n)))
    (hn : Tendsto (fun i => ‖f i‖) l (𝓝 ‖x‖)) : Tendsto f l (𝓝 x) := by
  have hi := tendsto_inner_self_of_coordinates_norm hc hn
  have hs : Tendsto (fun i => ‖f i - x‖ ^ 2) l (𝓝 0) := by
    convert ((hn.pow 2).sub (hi.const_mul 2)).add_const (‖x‖ ^ 2) using 1
    · funext i
      exact norm_sub_sq_real (f i) x
    · rw [real_inner_self_eq_norm_sq]
      congr 1
      ring
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [hs.eventually_lt_const (sq_pos_of_pos hε)] with i hi
  rw [dist_eq_norm]
  nlinarith [norm_nonneg (f i - x)]

/-- The graph recording every coordinate and the norm. -/
def graph (x : ℓ²(ℕ, ℝ)) : (ℕ → ℝ) × ℝ := (fun n => x n, ‖x‖)

/-- The norm graph is continuous. -/
theorem continuous_graph : Continuous graph := by
  exact (continuous_pi fun n => (lp.evalCLM ℝ (fun _ : ℕ => ℝ) 2 n).continuous).prodMk
    continuous_norm

/-- The graph is a topological embedding, despite using the product topology on coordinates. -/
theorem isEmbedding_graph : Topology.IsEmbedding graph := by
  refine ⟨?_, ?_⟩
  · rw [isInducing_iff_nhds]
    intro x
    apply le_antisymm (continuous_graph.tendsto x).le_comap
    have ht : Tendsto graph (Filter.comap graph (𝓝 (graph x))) (𝓝 (graph x)) :=
      tendsto_comap
    have hn : Tendsto (fun z : ℓ²(ℕ, ℝ) => ‖z‖)
        (Filter.comap graph (𝓝 (graph x))) (𝓝 ‖x‖) := (continuous_snd.tendsto (graph x)).comp ht
    have hc (n : ℕ) : Tendsto (fun z : ℓ²(ℕ, ℝ) => z n)
        (Filter.comap graph (𝓝 (graph x))) (𝓝 (x n)) :=
      ((continuous_apply n).tendsto _).comp ((continuous_fst.tendsto (graph x)).comp ht)
    have hh := (tendsto_of_coordinates_norm hc hn).le_comap
    change Filter.comap graph (𝓝 (graph x)) ≤ Filter.comap id (𝓝 x) at hh
    simpa only [Filter.comap_id] using hh
  · intro x y he
    exact lp.ext (congrArg Prod.fst he)

end TopologyByExample.HilbertNormGraph

end
end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.HomotopyGroupBasePoint
section _Consolidated_008

/-!
# Change of base point for homotopy groups

A path `γ` from `x` to `y` induces an isomorphism `HomotopyGroup N X x ≃* HomotopyGroup N X y`
for every finite nonempty index type `N`. A generalized loop `p` at `x` is sent to the loop which
carries `p`, rescaled, on the cube of half the size about the centre, and runs along `γ` on the
shell between that cube and the boundary, with the parameter of `γ` given by the sup-distance to
the centre.

* `cubeRadius`, `cubeScale`: twice the sup-distance to the centre of the cube, and the rescaling
  of the cube about its centre;
* `genLoopTransport γ p`: the generalized loop described above;
* `FreelyHomotopicAlong c f g`: a homotopy from `f` to `g` that sends the boundary of the cube to
  `c s` at time `s`; if `f` and `g` are freely homotopic along `c` then `g` is homotopic to
  `genLoopTransport c f` (`FreelyHomotopicAlong.homotopic_genLoopTransport`), and `p` is freely
  homotopic to `genLoopTransport γ p` along `γ` (`freelyHomotopicAlong_genLoopTransport`);
* `homotopyGroupTransportEquiv γ`, `homotopyGroupTransport γ`: the induced bijection and group
  isomorphism;
* `nonempty_homotopyGroup_mulEquiv_of_joined`: points joined by a path have isomorphic homotopy
  groups `π_{n+1}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-! ### Radius and rescaling in the cube -/

section Cube

variable {N : Type*}

/-- The centre of the cube `I^N`. -/
def cubeCenter : I^N := fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩

/-- The affine map of ratio `1 / a` about the centre of the cube, clamped to the cube. -/
def cubeScale (a : ℝ) (t : I^N) : I^N :=
  fun i ↦ projIcc 0 1 zero_le_one (1 / 2 + ((t i : ℝ) - 1 / 2) / a)

/-- Rescaling by ratio `1` is the identity. -/
@[simp]
theorem cubeScale_one (t : I^N) : cubeScale 1 t = t := by
  ext i
  simp only [cubeScale, one_div, div_one, add_sub_cancel, projIcc_val]

/-- Rescaling is jointly continuous in a nonzero ratio and the point. -/
theorem Continuous.cubeScale {Y : Type*} [TopologicalSpace Y] {a : Y → ℝ} {t : Y → I^N}
    (ha : Continuous a) (ht : Continuous t) (h0 : ∀ y, a y ≠ 0) :
    Continuous fun y ↦ TopologyByExample.cubeScale (a y) (t y) :=
  continuous_pi fun i ↦ continuous_projIcc.comp <| continuous_const.add <|
    ((continuous_subtypeVal.comp ((continuous_apply i).comp ht)).sub continuous_const).div ha h0

/-- The distance from a coordinate to the centre. -/
theorem dist_cubeCenter_apply (t : I^N) (i : N) :
    dist (t i) (cubeCenter i) = |(t i : ℝ) - 1 / 2| := by
  rw [Subtype.dist_eq, Real.dist_eq]
  rfl

variable [Fintype N]

/-- Twice the sup-distance from the centre of the cube: `0` at the centre and `1` on the
boundary. -/
def cubeRadius (t : I^N) : ℝ :=
  2 * dist t cubeCenter

/-- The radius is continuous. -/
theorem continuous_cubeRadius : Continuous (cubeRadius : (I^N) → ℝ) :=
  continuous_const.mul (continuous_id.dist continuous_const)

/-- The radius is at most `1`. -/
theorem cubeRadius_le_one (t : I^N) : cubeRadius t ≤ 1 := by
  have : dist t cubeCenter ≤ 1 / 2 := by
    refine (dist_pi_le_iff (by norm_num)).2 fun i ↦ ?_
    rw [dist_cubeCenter_apply, abs_le]
    have := unitInterval.nonneg (t i)
    have := unitInterval.le_one (t i)
    constructor <;> linarith
  unfold cubeRadius
  linarith

/-- The radius is `1` on the boundary. -/
theorem cubeRadius_eq_one {t : I^N} (ht : t ∈ Cube.boundary N) : cubeRadius t = 1 := by
  obtain ⟨i, hi⟩ := ht
  refine le_antisymm (cubeRadius_le_one t) ?_
  have h := dist_le_pi_dist t cubeCenter i
  rw [dist_cubeCenter_apply] at h
  unfold cubeRadius
  rcases hi with hi | hi <;> rw [hi] at h <;> norm_num at h <;> linarith

/-- Rescaling by a ratio `1 / a` sends the points at radius at least `a` to the boundary. -/
theorem cubeScale_mem_boundary {a : ℝ} (ha : 0 < a) {t : I^N} (h : a ≤ cubeRadius t) :
    cubeScale a t ∈ Cube.boundary N := by
  by_contra hb
  have key : ∀ i, |(t i : ℝ) - 1 / 2| < a / 2 := by
    intro i
    by_contra hi
    push Not at hi
    apply hb
    refine ⟨i, ?_⟩
    rcases le_abs'.1 hi with hi | hi
    · left
      have : ((t i : ℝ) - 1 / 2) / a ≤ -(1 / 2) := by
        rw [div_le_iff₀ ha]
        linarith
      exact projIcc_of_le_left _ (by linarith)
    · right
      have : 1 / 2 ≤ ((t i : ℝ) - 1 / 2) / a := by
        rw [le_div_iff₀ ha]
        linarith
      exact projIcc_of_right_le _ (by linarith)
  have : dist t cubeCenter < a / 2 :=
    (dist_pi_lt_iff (by positivity)).2 fun i ↦ by rw [dist_cubeCenter_apply]; exact key i
  unfold cubeRadius at h
  linarith

/-- The general shell construction is continuous: the inner cube of radius `a z` carries `P`,
rescaled, and the shell outside it is given by `B` as a function of the radius. -/
theorem continuous_shell {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {P : Y × (I^N) → X} {B : Y × ℝ → X} {a : Y → ℝ} (hP : Continuous P) (hB : Continuous B)
    (ha : Continuous a) (h0 : ∀ y, 0 < a y)
    (hPB : ∀ y, ∀ t ∈ Cube.boundary N, P (y, t) = B (y, a y)) :
    Continuous fun z : Y × (I^N) ↦ if cubeRadius z.2 ≤ a z.1 then
      P (z.1, cubeScale (a z.1) z.2) else B (z.1, cubeRadius z.2) := by
  refine Continuous.if_le ?_ ?_ (continuous_cubeRadius.comp continuous_snd)
    (ha.comp continuous_fst) ?_
  · exact hP.comp (continuous_fst.prodMk
      (Continuous.cubeScale (ha.comp continuous_fst) continuous_snd fun z ↦ (h0 z.1).ne'))
  · exact hB.comp (continuous_fst.prodMk (continuous_cubeRadius.comp continuous_snd))
  · intro z hz
    rw [hPB _ _ (cubeScale_mem_boundary (h0 _) hz.ge), hz]

end Cube

/-! ### Transport of generalized loops along a path -/

section Transport

variable {N X : Type*} [TopologicalSpace X] [Fintype N] {x y : X}

/-- The generalized loop at `y` obtained from a generalized loop `p` at `x` and a path `γ` from
`x` to `y`: the cube of radius `1 / 2` about the centre carries `p`, rescaled, and the point at
radius `r ≥ 1 / 2` goes to `γ (2 r - 1)`. -/
def genLoopTransport (γ : Path x y) (p : GenLoop N X x) : GenLoop N X y :=
  ⟨⟨fun t ↦ if cubeRadius t ≤ 1 / 2 then p (cubeScale (1 / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1)), by
    have := continuous_shell (Y := Unit) (P := fun z ↦ p z.2)
      (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 1))) (a := fun _ ↦ 1 / 2)
      (by fun_prop) (by fun_prop) continuous_const (fun _ ↦ by norm_num)
      (fun _ t ht ↦ by simp [GenLoop.boundary p t ht])
    exact (this.comp (continuous_const.prodMk continuous_id :
      Continuous fun t : I^N ↦ ((), t))).congr fun _ ↦ rfl⟩, fun t ht ↦ by
    norm_num [cubeRadius_eq_one ht]⟩

/-- The values of the transport of a generalized loop along a path. -/
theorem genLoopTransport_apply (γ : Path x y) (p : GenLoop N X x) (t : I^N) :
    genLoopTransport γ p t = if cubeRadius t ≤ 1 / 2 then p (cubeScale (1 / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1)) :=
  rfl

/-- Transport along a path preserves homotopy of generalized loops. -/
theorem genLoopTransport_homotopic (γ : Path x y) {p q : GenLoop N X x}
    (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (genLoopTransport γ p) (genLoopTransport γ q) := by
  obtain ⟨K⟩ := h
  exact ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 / 2 then K (z.1, cubeScale (1 / 2) z.2)
              else γ (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 1))
           continuous_toFun := continuous_shell (P := fun z ↦ K z)
              (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 1))) (a := fun _ ↦ 1 / 2)
              K.continuous (by fun_prop) continuous_const (fun _ ↦ by norm_num)
              fun s t ht ↦ by simp only [K.eq_fst s ht, GenLoop.coe_coe, GenLoop.boundary p t ht,
                  one_div, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_inv_cancel₀,
                  sub_self, projIcc_left, Icc.mk_zero, Path.source]
           map_zero_left := fun t ↦ by simp only [one_div, ContinuousMap.HomotopyWith.apply_zero,
               GenLoop.coe_coe, genLoopTransport_apply]
           map_one_left := fun t ↦ by simp only [one_div, ContinuousMap.HomotopyWith.apply_one,
               GenLoop.coe_coe, genLoopTransport_apply]
           prop' := fun s t ht ↦ by norm_num [genLoopTransport_apply, cubeRadius_eq_one ht] }⟩

/-- A generalized loop `f` at `x` and a generalized loop `g` at `y` are *freely homotopic along*
a path `c` from `x` to `y` if there is a homotopy from `f` to `g` sending the boundary of the
cube to `c s` at time `s`. -/
def FreelyHomotopicAlong (c : Path x y) (f : GenLoop N X x) (g : GenLoop N X y) : Prop :=
  ∃ F : ContinuousMap.Homotopy f.val g.val, ∀ s, ∀ t ∈ Cube.boundary N, F (s, t) = c s

namespace FreelyHomotopicAlong

omit [Fintype N] in
/-- Reversing a free homotopy along `c` gives a free homotopy along the reverse path. -/
theorem symm {c : Path x y} {f : GenLoop N X x} {g : GenLoop N X y}
    (h : FreelyHomotopicAlong c f g) : FreelyHomotopicAlong c.symm g f := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F.symm, fun s t ht ↦ by simp [hF _ t ht]⟩

/-- If `f` and `g` are freely homotopic along `c`, then `g` is homotopic to the transport of `f`
along `c`. -/
theorem homotopic_genLoopTransport {c : Path x y} {f : GenLoop N X x} {g : GenLoop N X y}
    (h : FreelyHomotopicAlong c f g) : GenLoop.Homotopic g (genLoopTransport c f) := by
  obtain ⟨F, hF⟩ := h
  refine ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 - (z.1 : ℝ) / 2 then
                F (σ z.1, cubeScale (1 - (z.1 : ℝ) / 2) z.2)
              else c (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 1))
            continuous_toFun := continuous_shell (P := fun z ↦ F (σ z.1, z.2))
              (B := fun z ↦ c (projIcc 0 1 zero_le_one (2 * z.2 - 1)))
              (a := fun s ↦ 1 - (s : ℝ) / 2) (by fun_prop) (by fun_prop) (by fun_prop)
              (fun s ↦ by linarith [unitInterval.le_one s]) fun s t ht ↦ ?_
            map_zero_left := fun t ↦ by simp only [Icc.coe_zero, zero_div, sub_zero,
                cubeRadius_le_one, ↓reduceIte, symm_zero, cubeScale_one,
                ContinuousMap.Homotopy.apply_one, GenLoop.coe_coe]
            map_one_left := fun t ↦ by norm_num [genLoopTransport_apply]
            prop' := fun s t ht ↦ ?_ }⟩
  · have : 2 * (1 - (s : ℝ) / 2) - 1 = (σ s : ℝ) := by rw [coe_symm_eq]; ring
    simp only [hF _ t ht, this, projIcc_val]
  · change (if cubeRadius t ≤ 1 - (s : ℝ) / 2 then F (σ s, cubeScale (1 - (s : ℝ) / 2) t)
      else c (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1))) = g t
    rw [GenLoop.boundary g t ht, cubeRadius_eq_one ht]
    split_ifs with hs
    · have h0 : (s : ℝ) = 0 := le_antisymm (by linarith) (unitInterval.nonneg s)
      obtain rfl : s = 0 := Subtype.ext h0
      rw [hF _ _ (cubeScale_mem_boundary (by norm_num) (by simp [cubeRadius_eq_one ht]))]
      simp only [symm_zero, Path.target]
    · norm_num

omit [Fintype N] in
/-- Two free homotopies along the same path combine, along the `i`th coordinate, into a free
homotopy of the concatenations. -/
theorem transAt [DecidableEq N] (i : N) {c : Path x y} {f f' : GenLoop N X x}
    {g g' : GenLoop N X y} (h : FreelyHomotopicAlong c f g) (h' : FreelyHomotopicAlong c f' g') :
    FreelyHomotopicAlong c (GenLoop.transAt i f f') (GenLoop.transAt i g g') := by
  obtain ⟨F, hF⟩ := h
  obtain ⟨F', hF'⟩ := h'
  have hb : ∀ (t : I^N) (u : I), (u = 0 ∨ u = 1) → Function.update t i u ∈ Cube.boundary N :=
    fun t u hu ↦ ⟨i, by simpa only [Function.update_self] using hu⟩
  refine ⟨{ toFun := fun z ↦ if (z.2 i : ℝ) ≤ 1 / 2 then
                F (z.1, Function.update z.2 i (projIcc 0 1 zero_le_one (2 * z.2 i)))
              else F' (z.1, Function.update z.2 i (projIcc 0 1 zero_le_one (2 * z.2 i - 1)))
            continuous_toFun := ?_
            map_zero_left := fun t ↦ ?_
            map_one_left := fun t ↦ ?_ }, fun s t ht ↦ ?_⟩
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) continuous_const ?_
    intro z hz
    rw [hF _ _ (hb _ _ (Or.inr ?_)), hF' _ _ (hb _ _ (Or.inl ?_))]
    · rw [hz]; norm_num
    · rw [hz]; norm_num
  · simp only [ContinuousMap.Homotopy.apply_zero]
    rfl
  · simp only [ContinuousMap.Homotopy.apply_one]
    rfl
  · change (if (t i : ℝ) ≤ 1 / 2 then
        F (s, Function.update t i (projIcc 0 1 zero_le_one (2 * t i)))
      else F' (s, Function.update t i (projIcc 0 1 zero_le_one (2 * t i - 1)))) = c s
    obtain ⟨j, hj⟩ := ht
    by_cases hji : j = i
    · subst hji
      rcases hj with hj | hj
      · rw [ite_eq_left (by rw [hj]; norm_num)]
        exact hF _ _ (hb _ _ (Or.inl (by rw [hj]; norm_num)))
      · rw [ite_eq_right (by rw [hj]; norm_num)]
        exact hF' _ _ (hb _ _ (Or.inr (by rw [hj]; norm_num)))
    · have hu : ∀ u, Function.update t i u ∈ Cube.boundary N :=
        fun u ↦ ⟨j, by rwa [Function.update_of_ne hji]⟩
      split_ifs
      exacts [hF _ _ (hu _), hF' _ _ (hu _)]

end FreelyHomotopicAlong

/-- A generalized loop is freely homotopic along `γ` to its transport along `γ`. -/
theorem freelyHomotopicAlong_genLoopTransport (γ : Path x y) (p : GenLoop N X x) :
    FreelyHomotopicAlong γ p (genLoopTransport γ p) := by
  refine ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 - (z.1 : ℝ) / 2 then
                p (cubeScale (1 - (z.1 : ℝ) / 2) z.2)
              else γ (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 2 + z.1))
            continuous_toFun := continuous_shell (Y := I) (P := fun z ↦ p z.2)
              (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 2 + z.1)))
              (a := fun s ↦ 1 - (s : ℝ) / 2) (by fun_prop) (by fun_prop) (by fun_prop)
              (fun s ↦ by linarith [unitInterval.le_one s]) fun s t ht ↦ ?_
            map_zero_left := fun t ↦ by simp only [Icc.coe_zero, zero_div, sub_zero,
                cubeRadius_le_one, ↓reduceIte, cubeScale_one, GenLoop.coe_coe]
            map_one_left := fun t ↦ ?_ }, fun s t ht ↦ ?_⟩
  · have : 2 * (1 - (s : ℝ) / 2) - 2 + s = 0 := by ring
    simp only [GenLoop.boundary p t ht, this, projIcc_left, Icc.mk_zero, Path.source]
  · have : ∀ r : ℝ, 2 * r - 2 + 1 = 2 * r - 1 := fun r ↦ by ring
    norm_num [genLoopTransport_apply, this]
  · change (if cubeRadius t ≤ 1 - (s : ℝ) / 2 then p (cubeScale (1 - (s : ℝ) / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 2 + s))) = γ s
    rw [cubeRadius_eq_one ht]
    split_ifs with hs
    · have h0 : (s : ℝ) = 0 := le_antisymm (by linarith) (unitInterval.nonneg s)
      obtain rfl : s = 0 := Subtype.ext h0
      rw [GenLoop.boundary p _ (cubeScale_mem_boundary (by norm_num)
        (by simp only [Icc.coe_zero, zero_div, sub_zero, cubeRadius_eq_one ht, Std.le_refl]))]
      simp only [Path.source]
    · norm_num

end Transport

/-! ### The induced isomorphism of homotopy groups -/

section HomotopyGroup

variable {N X : Type*} [TopologicalSpace X] [Fintype N] {x y : X}

/-- The bijection `HomotopyGroup N X x ≃ HomotopyGroup N X y` induced by a path from `x` to `y`;
its inverse is induced by the reverse path. -/
def homotopyGroupTransportEquiv (γ : Path x y) : HomotopyGroup N X x ≃ HomotopyGroup N X y where
  toFun := Quotient.map' (genLoopTransport γ) fun _ _ ↦ genLoopTransport_homotopic γ
  invFun := Quotient.map' (genLoopTransport γ.symm) fun _ _ ↦ genLoopTransport_homotopic γ.symm
  left_inv a := Quotient.inductionOn a fun p ↦ Quotient.sound
    (freelyHomotopicAlong_genLoopTransport γ p).symm.homotopic_genLoopTransport.symm
  right_inv b := Quotient.inductionOn b fun q ↦ Quotient.sound <| by
    have h := (freelyHomotopicAlong_genLoopTransport γ.symm q).symm
    rw [Path.symm_symm] at h
    exact h.homotopic_genLoopTransport.symm

/-- The bijection induced by a path sends the class of a generalized loop to the class of its
transport. -/
theorem homotopyGroupTransportEquiv_mk (γ : Path x y) (p : GenLoop N X x) :
    homotopyGroupTransportEquiv γ (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopTransport γ p⟧ :=
  rfl

/-- The inverse of the bijection induced by a path is the bijection induced by the reverse
path. -/
theorem homotopyGroupTransportEquiv_symm (γ : Path x y) :
    (homotopyGroupTransportEquiv γ : HomotopyGroup N X x ≃ _).symm =
      homotopyGroupTransportEquiv γ.symm :=
  Equiv.ext fun _ ↦ rfl

variable [DecidableEq N] [Nonempty N]

/-- The isomorphism `HomotopyGroup N X x ≃* HomotopyGroup N X y` induced by a path from `x` to
`y`, for a finite nonempty index type `N` (in particular `π_{n+1}(X, x) ≃* π_{n+1}(X, y)`). -/
def homotopyGroupTransport (γ : Path x y) : HomotopyGroup N X x ≃* HomotopyGroup N X y where
  toEquiv := homotopyGroupTransportEquiv γ
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let i : N := Classical.arbitrary N
    change homotopyGroupTransportEquiv γ
        (((· * ·) : HomotopyGroup N X x → _ → _) (Quotient.mk' p) (Quotient.mk' q)) =
      ((· * ·) : HomotopyGroup N X y → _ → _) (homotopyGroupTransportEquiv γ (Quotient.mk' p))
        (homotopyGroupTransportEquiv γ (Quotient.mk' q))
    erw [HomotopyGroup.mul_spec (i := i)]
    change (Quotient.mk' (genLoopTransport γ (GenLoop.transAt i q p)) :
        HomotopyGroup N X y) =
      ((· * ·) : HomotopyGroup N X y → _ → _) (Quotient.mk' (genLoopTransport γ p))
        (Quotient.mk' (genLoopTransport γ q))
    erw [HomotopyGroup.mul_spec (i := i)]
    exact Quotient.sound (((freelyHomotopicAlong_genLoopTransport γ q).transAt i
      (freelyHomotopicAlong_genLoopTransport γ p)).homotopic_genLoopTransport.symm)

/-- The isomorphism induced by a path sends the class of a generalized loop to the class of its
transport. -/
theorem homotopyGroupTransport_mk (γ : Path x y) (p : GenLoop N X x) :
    homotopyGroupTransport γ (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopTransport γ p⟧ :=
  rfl

/-- The inverse of the isomorphism induced by a path is the isomorphism induced by the reverse
path. -/
theorem homotopyGroupTransport_symm (γ : Path x y) :
    (homotopyGroupTransport γ : HomotopyGroup N X x ≃* _).symm = homotopyGroupTransport γ.symm :=
  MulEquiv.toEquiv_injective (homotopyGroupTransportEquiv_symm γ)

end HomotopyGroup

/-- Points joined by a path have bijective homotopy sets `HomotopyGroup N X ·`, for every finite
index type `N`. -/
theorem nonempty_homotopyGroup_equiv_of_joined {N X : Type*} [TopologicalSpace X] [Finite N]
    {x y : X} (h : Joined x y) : Nonempty (HomotopyGroup N X x ≃ HomotopyGroup N X y) :=
  have := Fintype.ofFinite N
  ⟨homotopyGroupTransportEquiv h.somePath⟩

/-- Points joined by a path have isomorphic homotopy groups `HomotopyGroup N X ·`, for every
finite nonempty index type `N`. -/
theorem nonempty_homotopyGroup_mulEquiv_of_joined_of_finite {N X : Type*} [TopologicalSpace X]
    [Finite N] [DecidableEq N] [Nonempty N] {x y : X} (h : Joined x y) :
    Nonempty (HomotopyGroup N X x ≃* HomotopyGroup N X y) :=
  have := Fintype.ofFinite N
  ⟨homotopyGroupTransport h.somePath⟩

/-- Points joined by a path have isomorphic homotopy groups `π_{n+1}`. -/
theorem nonempty_homotopyGroup_mulEquiv_of_joined {X : Type*} [TopologicalSpace X] {x y : X}
    (h : Joined x y) (n : ℕ) :
    Nonempty (HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) X y) :=
  ⟨homotopyGroupTransport h.somePath⟩

/-- In a path-connected space all homotopy groups `π_{n+1}` are isomorphic. -/
theorem nonempty_homotopyGroup_mulEquiv_of_pathConnectedSpace {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (x y : X) (n : ℕ) :
    Nonempty (HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) X y) :=
  nonempty_homotopyGroup_mulEquiv_of_joined (PathConnectedSpace.joined x y) n

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.SeparationQuotient
section _Consolidated_009

/-!
# The separation quotient

The separation quotient `SeparationQuotient X` (the T₀ or Kolmogorov quotient) identifies points
of `X` that have the same neighbourhoods. The quotient map `SeparationQuotient.mk` is continuous,
open, closed and surjective, and inducing, so many properties pass from `X` to the quotient, and
some back. This file collects those the content needs and that Mathlib lacks.

## Main statements

* `SeparationQuotient.instFirstCountableTopology`, `SeparationQuotient.instSeparableSpace`,
  `SeparationQuotient.instCountablyCompactSpace`: first countability, separability and countable
  compactness pass to the separation quotient.
* `SeparationQuotient.compactSpace_iff`: `CompactSpace (SeparationQuotient X) ↔ CompactSpace X`.
* `SeparationQuotient.normalSpace_iff`: `NormalSpace (SeparationQuotient X) ↔ NormalSpace X`.
  Mathlib proves that the quotient of a normal space is normal. For the converse, a closed set `s`
  of `X` is saturated (`mk ⁻¹' (mk '' s) = s`) and the quotient map is closed, so disjoint closed
  sets of `X` have disjoint closed images; their neighbourhood filters in the quotient are
  disjoint, and pulling back along `mk` gives the neighbourhood filters of the original sets
  (`SeparationQuotient.comap_mk_nhdsSet`).
* `TopologyByExample.not_compactSpace_of_not_normalSpace`: a regular space that is not normal is
  not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open TopologicalSpace

namespace SeparationQuotient

variable {X : Type*} [TopologicalSpace X]

/-- The separation quotient of a first countable space is first countable. -/
instance instFirstCountableTopology [FirstCountableTopology X] :
    FirstCountableTopology (SeparationQuotient X) :=
  ⟨surjective_mk.forall.2 fun x ↦ by rw [← map_mk_nhds]; infer_instance⟩

/-- The separation quotient of a separable space is separable. -/
instance instSeparableSpace [SeparableSpace X] : SeparableSpace (SeparationQuotient X) :=
  surjective_mk.denseRange.separableSpace continuous_mk

/-- The separation quotient of a countably compact space is countably compact. -/
instance instCountablyCompactSpace [CountablyCompactSpace X] :
    CountablyCompactSpace (SeparationQuotient X) :=
  ⟨by simpa [range_mk] using
    (CountablyCompactSpace.isCountablyCompact_univ (E := X)).image continuous_mk⟩

/-- A space is compact if and only if its separation quotient is compact. -/
theorem compactSpace_iff : CompactSpace (SeparationQuotient X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ⟨?_⟩, fun _ ↦ ⟨?_⟩⟩
  · rw [isInducing_mk.isCompact_iff, Set.image_univ, range_mk]
    exact isCompact_univ
  · simpa only [Set.image_univ, range_mk] using (isCompact_univ (X := X)).image continuous_mk

/-- The separation quotient of a compact space is compact. -/
instance instCompactSpace [CompactSpace X] : CompactSpace (SeparationQuotient X) :=
  compactSpace_iff.2 ‹_›

/-- A space is normal if and only if its separation quotient is normal. -/
theorem normalSpace_iff : NormalSpace (SeparationQuotient X) ↔ NormalSpace X := by
  refine ⟨fun _ ↦ ⟨fun s t hs ht hd ↦ separatedNhds_iff_disjoint.2 ?_⟩, fun _ ↦ inferInstance⟩
  have hd' : Disjoint (mk '' s) (mk '' t) := by
    rw [← Set.disjoint_preimage_iff surjective_mk, preimage_image_mk_closed hs,
      preimage_image_mk_closed ht]
    exact hd
  have := disjoint_nhdsSet_nhdsSet (isClosedMap_mk s hs) (isClosedMap_mk t ht) hd'
  rw [← Filter.disjoint_comap_iff surjective_mk, comap_mk_nhdsSet, comap_mk_nhdsSet,
    preimage_image_mk_closed hs, preimage_image_mk_closed ht] at this
  exact this

end SeparationQuotient

namespace TopologyByExample

/-- A regular space that is not normal is not compact: a compact space is Lindelöf, and a regular
Lindelöf space is normal. -/
theorem not_compactSpace_of_not_normalSpace {X : Type*} [TopologicalSpace X] [RegularSpace X]
    (h : ¬NormalSpace X) : ¬CompactSpace X := fun _ ↦ h inferInstance

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.SmallDiagonal
section _Consolidated_010

/-!
# Hušek's small diagonal

The definition was written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` has a *small diagonal* (Hušek) if every uncountable subset of
`(X × X) \ Δ` contains an uncountable subset whose closure is disjoint from the diagonal `Δ`. -/
def HasSmallDiagonal (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set (X × X), ¬ S.Countable → (∀ p ∈ S, p.1 ≠ p.2) →
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ p ∈ closure T, p.1 ≠ p.2

end TopologyByExample.OpenProblems

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.StoneCechConstruction
section _Consolidated_011

/-!
# The evaluation-cube construction of the Stone–Čech compactification

For a Tychonoff space, evaluation into the cube indexed by its continuous
unit-interval functions embeds the space. The closure of that image is identified
with Mathlib's ultrafilter-quotient construction by a homeomorphism commuting
with the canonical maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology unitInterval
namespace TopologyByExample.StoneCechConstruction

variable (X : Type*) [TopologicalSpace X]

/-- The cube indexed by the continuous unit-interval functions on a space. -/
abbrev Cube := C(X, I) → I

/-- Evaluation at all continuous unit-interval functions. -/
def evaluation (x : X) : Cube X := fun f ↦ f x

/-- The closure of the evaluation image, with its subspace topology. -/
def EvaluationClosure := closure (range (evaluation X))

/-- Evaluation is continuous coordinate by coordinate. -/
theorem continuous_evaluation : Continuous (evaluation X) :=
  continuous_pi fun f ↦ f.continuous

/-- Extend every evaluation coordinate to Mathlib's Stone–Čech compactification. -/
def extendedEvaluation (p : StoneCech X) : Cube X :=
  fun f ↦ stoneCechExtend f.continuous p

/-- The extended evaluation map is continuous. -/
theorem continuous_extendedEvaluation : Continuous (extendedEvaluation X) :=
  continuous_pi fun f ↦ continuous_stoneCechExtend f.continuous

/-- The extended map agrees with evaluation on the original space. -/
@[simp] theorem extendedEvaluation_unit (x : X) :
    extendedEvaluation X (stoneCechUnit x) = evaluation X x := by
  funext f
  exact stoneCechExtend_stoneCechUnit f.continuous x

/-- The extended unit-interval coordinates distinguish points of the compactification. -/
theorem extendedEvaluation_injective : Function.Injective (extendedEvaluation X) := by
  intro p q hpq
  by_contra hpq'
  obtain ⟨g, hg, hneq⟩ := separatesPoints_continuous_of_t35Space_Icc hpq'
  let f : C(X, I) := ⟨g ∘ stoneCechUnit, hg.comp continuous_stoneCechUnit⟩
  have hext : stoneCechExtend f.continuous = g :=
    stoneCech_hom_ext (continuous_stoneCechExtend f.continuous) hg
      (stoneCechExtend_extends f.continuous)
  apply hneq
  have h := congrFun hpq f
  change stoneCechExtend f.continuous p = stoneCechExtend f.continuous q at h
  simpa only [hext] using h

/-- The extended evaluation map has exactly the closure of the original evaluation image. -/
theorem range_extendedEvaluation :
    range (extendedEvaluation X) = closure (range (evaluation X)) := by
  apply Subset.antisymm
  · rintro _ ⟨p, rfl⟩
    have hp : p ∈ closure (range (stoneCechUnit : X → StoneCech X)) :=
      denseRange_stoneCechUnit p
    have h := image_closure_subset_closure_image (continuous_extendedEvaluation X)
      (mem_image_of_mem (extendedEvaluation X) hp)
    simpa only [← range_comp, Function.comp_def, extendedEvaluation_unit] using h
  · apply closure_minimal
    · rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, extendedEvaluation_unit X x⟩
    · exact (isCompact_range (continuous_extendedEvaluation X)).isClosed

/-- The comparison map from Mathlib's construction to the evaluation closure. -/
def toEvaluationClosure (p : StoneCech X) : EvaluationClosure X :=
  ⟨extendedEvaluation X p, by
    change extendedEvaluation X p ∈ closure (range (evaluation X))
    rw [← range_extendedEvaluation]
    exact mem_range_self p⟩

/-- The comparison map is continuous. -/
theorem continuous_toEvaluationClosure : Continuous (toEvaluationClosure X) :=
  (continuous_extendedEvaluation X).subtype_mk _

/-- The comparison map is bijective. -/
theorem toEvaluationClosure_bijective : Function.Bijective (toEvaluationClosure X) := by
  constructor
  · intro p q h
    exact extendedEvaluation_injective X (congrArg Subtype.val h)
  · intro y
    have hy : y.val ∈ range (extendedEvaluation X) := by
      rw [range_extendedEvaluation]
      exact y.property
    obtain ⟨p, hp⟩ := hy
    exact ⟨p, Subtype.ext hp⟩

/-- The evaluation closure and Mathlib's Stone–Čech construction are homeomorphic. -/
def evaluationClosureHomeomorph : StoneCech X ≃ₜ EvaluationClosure X :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective (toEvaluationClosure X)
    (toEvaluationClosure_bijective X)) (continuous_toEvaluationClosure X)

/-- The evaluation map with codomain restricted to its closure. -/
def unit (x : X) : EvaluationClosure X := ⟨evaluation X x, subset_closure (mem_range_self x)⟩

/-- The comparison homeomorphism commutes with the canonical maps from the original space. -/
@[simp] theorem evaluationClosureHomeomorph_unit (x : X) :
    evaluationClosureHomeomorph X (stoneCechUnit x) = unit X x :=
  Subtype.ext (extendedEvaluation_unit X x)

/-- The evaluation closure is compact. -/
instance : CompactSpace (EvaluationClosure X) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- The evaluation closure is Hausdorff. -/
instance : T2Space (EvaluationClosure X) := inferInstanceAs (T2Space (closure _))

/-- For a Tychonoff space, the evaluation map into its closure is a dense embedding. -/
theorem isDenseEmbedding_unit [T35Space X] : IsDenseEmbedding (unit X) := by
  have hcomp : unit X = evaluationClosureHomeomorph X ∘ stoneCechUnit := by
    funext x
    exact (evaluationClosureHomeomorph_unit X x).symm
  rw [hcomp]
  exact {
    toIsInducing := (evaluationClosureHomeomorph X).isInducing.comp isInducing_stoneCechUnit
    injective := (evaluationClosureHomeomorph X).injective.comp injective_stoneCechUnit_of_t35Space
    dense := (evaluationClosureHomeomorph X).surjective.denseRange.comp
      denseRange_stoneCechUnit (evaluationClosureHomeomorph X).continuous }

/-- The evaluation closure is a compact Hausdorff compactification of a Tychonoff space. -/
theorem evaluation_compactification [T35Space X] :
    CompactSpace (EvaluationClosure X) ∧ T2Space (EvaluationClosure X) ∧
      IsDenseEmbedding (unit X) :=
  ⟨inferInstance, inferInstance, isDenseEmbedding_unit X⟩

variable {X} {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- Every continuous map into a compact Hausdorff space extends uniquely to the
evaluation closure. -/
theorem existsUnique_extension {f : X → Y} (hf : Continuous f) :
    ∃! g : EvaluationClosure X → Y, Continuous g ∧ g ∘ unit X = f := by
  let g : EvaluationClosure X → Y :=
    stoneCechExtend hf ∘ (evaluationClosureHomeomorph X).symm
  have hg : Continuous g :=
    (continuous_stoneCechExtend hf).comp (evaluationClosureHomeomorph X).symm.continuous
  have he : g ∘ unit X = f := by
    funext x
    simp only [g, Function.comp_apply, ← evaluationClosureHomeomorph_unit,
      Homeomorph.symm_apply_apply, stoneCechExtend_stoneCechUnit]
  refine ⟨g, ⟨hg, he⟩, ?_⟩
  intro k hk
  have hkg : k ∘ evaluationClosureHomeomorph X = g ∘ evaluationClosureHomeomorph X := by
    apply stoneCech_hom_ext (hk.1.comp (evaluationClosureHomeomorph X).continuous)
      (hg.comp (evaluationClosureHomeomorph X).continuous)
    ext x
    simpa only [Function.comp_apply, evaluationClosureHomeomorph_unit] using
      (congrFun hk.2 x).trans (congrFun he x).symm
  funext y
  obtain ⟨p, rfl⟩ := (evaluationClosureHomeomorph X).surjective y
  exact congrFun hkg p

end TopologyByExample.StoneCechConstruction

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.UniformCone
section _Consolidated_012

/-!
# The uniform-height cone

The positive part is the product with `(0,1]`. Neighbourhoods of the added apex
contain a strip of uniformly small positive height. This specifies the topology
directly for an arbitrary base space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The strictly positive part of the unit interval. -/
abbrev ConeHeight := ↥(Ioc (0 : ℝ) 1)

/-- A product of positive-height spines with one extra apex. -/
def UniformCone (X : Type*) : Type _ := Option (X × ConeHeight)

namespace UniformCone

variable {X : Type*}

/-- The common endpoint of the cone's spines. -/
def apex : UniformCone X := none

instance : Nonempty (UniformCone X) := ⟨apex⟩

/-- An ordinary point of positive height. -/
def of (p : X × ConeHeight) : UniformCone X := some p

/-- The height is zero at the apex. -/
def height : UniformCone X → ℝ
  | none => 0
  | some p => p.2.val

@[simp] theorem height_apex : height (apex : UniformCone X) = 0 := rfl

@[simp] theorem height_of (p : X × ConeHeight) : height (of p) = p.2.val := rfl

/-- The positive-part parametrization is injective. -/
theorem of_injective : Function.Injective (of : X × ConeHeight → UniformCone X) :=
  Option.some_injective _

/-- An ordinary point differs from the apex. -/
theorem of_ne_apex (p : X × ConeHeight) : of p ≠ apex := Option.some_ne_none p

variable [TopologicalSpace X]

instance : TopologicalSpace (UniformCone X) where
  IsOpen s := IsOpen ((of : X × ConeHeight → UniformCone X) ⁻¹' s) ∧
    (apex ∈ s → ∃ ε : ℝ, 0 < ε ∧ ∀ p : X × ConeHeight, p.2.val < ε → of p ∈ s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨1, by norm_num, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro s t ⟨hs, hsa⟩ ⟨ht, hta⟩
    refine ⟨hs.inter ht, ?_⟩
    intro ha
    obtain ⟨ε, hε, hsε⟩ := hsa ha.1
    obtain ⟨δ, hδ, htδ⟩ := hta ha.2
    exact ⟨min ε δ, lt_min hε hδ, fun p hp ↦
      ⟨hsε p (hp.trans_le (min_le_left _ _)), htδ p (hp.trans_le (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion (fun s hs ↦ (hS s hs).1)
    · rintro ⟨s, hs, ha⟩
      obtain ⟨ε, hε, hstrip⟩ := (hS s hs).2 ha
      exact ⟨ε, hε, fun p hp ↦ mem_sUnion_of_mem (hstrip p hp) hs⟩

/-- Open sets have an open trace and contain a uniform strip whenever they contain the apex. -/
theorem isOpen_iff (s : Set (UniformCone X)) :
    IsOpen s ↔ IsOpen ((of : X × ConeHeight → UniformCone X) ⁻¹' s) ∧
      (apex ∈ s → ∃ ε : ℝ, 0 < ε ∧ ∀ p : X × ConeHeight, p.2.val < ε → of p ∈ s) := Iff.rfl

/-- The inclusion of the positive part is continuous. -/
theorem continuous_of : Continuous (of : X × ConeHeight → UniformCone X) :=
  continuous_def.mpr fun s hs ↦ (isOpen_iff s).mp hs |>.1

/-- An open set of the positive part is open in the cone. -/
theorem isOpen_image_of {U : Set (X × ConeHeight)} (hU : IsOpen U) : IsOpen (of '' U) := by
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · simpa only [of_injective.preimage_image] using hU
  · rintro ⟨p, _, hp⟩
    exact False.elim (of_ne_apex p hp)

/-- The positive part is an open subspace with its original product topology. -/
theorem isOpenEmbedding_of : IsOpenEmbedding (of : X × ConeHeight → UniformCone X) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of)

/-- The cone's real height function is continuous, including at the apex. -/
theorem continuous_height : Continuous (height : UniformCone X → ℝ) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨?_, ?_⟩
  · exact hU.preimage (continuous_subtypeVal.comp continuous_snd)
  · intro hzero
    change (0 : ℝ) ∈ U at hzero
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 hzero
    refine ⟨ε, hε, fun p hp ↦ hball ?_⟩
    simpa only [Metric.mem_ball, height_of, Real.dist_eq, sub_zero,
      abs_of_pos p.2.property.1] using hp

/-- Uniform strips are open neighbourhoods of the apex. -/
theorem strip_mem_nhds {ε : ℝ} (hε : 0 < ε) :
    {z : UniformCone X | height z < ε} ∈ 𝓝 apex :=
  (isOpen_lt continuous_height continuous_const).mem_nhds hε

/-- Every apex neighbourhood contains a uniform strip. -/
theorem exists_strip_subset {U : Set (UniformCone X)} (hU : U ∈ 𝓝 apex) :
    ∃ ε : ℝ, 0 < ε ∧ {z : UniformCone X | height z < ε} ⊆ U := by
  obtain ⟨V, hVU, hVo, ha⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hε, hstrip⟩ := ((isOpen_iff V).mp hVo).2 ha
  refine ⟨ε, hε, fun z hz ↦ hVU ?_⟩
  cases z with
  | none => exact ha
  | some p => exact hstrip p hz

/-- The base space is placed at height one. -/
def base (x : X) : UniformCone X := of (x, ⟨1, by norm_num, le_rfl⟩)

/-- The height-one copy is continuous. -/
theorem continuous_base : Continuous (base : X → UniformCone X) :=
  continuous_of.comp (continuous_id.prodMk continuous_const)

/-- The height-one copy preserves the base topology. -/
theorem isEmbedding_base : IsEmbedding (base : X → UniformCone X) :=
  isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)

omit [TopologicalSpace X] in
/-- The height-one copy is exactly the top height fiber. -/
theorem range_base : range (base : X → UniformCone X) = height ⁻¹' {1} := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    rfl
  · intro hz
    cases z with
    | none =>
      have he : (0 : ℝ) = 1 := hz
      norm_num at he
    | some p =>
      refine ⟨p.1, ?_⟩
      have he : p.2.val = 1 := hz
      have hp : p.2 = (⟨1, by norm_num, le_rfl⟩ : ConeHeight) := Subtype.ext he
      cases p with
      | mk x t =>
        dsimp only at hp
        subst t
        rfl

/-- The base is a closed subspace of the cone. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base : X → UniformCone X) :=
  ⟨isEmbedding_base, by rw [range_base]; exact isClosed_singleton.preimage continuous_height⟩

/-- Different positive and zero heights have disjoint open neighbourhoods. -/
theorem separate_apex (p : X × ConeHeight) :
    ∃ U V : Set (UniformCone X), IsOpen U ∧ IsOpen V ∧ apex ∈ U ∧ of p ∈ V ∧
      Disjoint U V := by
  let a := p.2.val / 2
  have ha : 0 < a := half_pos p.2.property.1
  refine ⟨{z | height z < a}, {z | a < height z},
    isOpen_lt continuous_height continuous_const,
    isOpen_lt continuous_const continuous_height, ha, half_lt_self p.2.property.1, ?_⟩
  exact disjoint_left.mpr fun z hx hy ↦
    lt_asymm (show height z < a from hx) (show a < height z from hy)

instance [T2Space X] : T2Space (UniformCone X) where
  t2 x y hxy := by
    cases x with
    | none =>
      cases y with
      | none => exact False.elim (hxy rfl)
      | some q => exact separate_apex q
    | some p =>
      cases y with
      | none =>
        obtain ⟨U, V, hU, hV, ha, hp, hd⟩ := separate_apex p
        exact ⟨V, U, hV, hU, hp, ha, hd.symm⟩
      | some q =>
        obtain ⟨U, V, hU, hV, hp, hq, hd⟩ :=
          t2_separation (show p ≠ q from fun he ↦ hxy (congrArg of he))
        refine ⟨of '' U, of '' V, isOpen_image_of hU, isOpen_image_of hV,
          mem_image_of_mem of hp, mem_image_of_mem of hq, ?_⟩
        exact hd.image of_injective.injOn (subset_univ _) (subset_univ _)

/-- A closed subset of the positive part stays closed if its heights are bounded away from zero. -/
theorem isClosed_image_of {K : Set (X × ConeHeight)} (hK : IsClosed K)
    {δ : ℝ} (hδ : 0 < δ) (hbound : ∀ p ∈ K, δ ≤ p.2.val) : IsClosed (of '' K) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, fun _ ↦ ⟨δ, hδ, ?_⟩⟩
  · simpa only [preimage_compl, of_injective.preimage_image] using hK.isOpen_compl
  · intro p hp
    rintro ⟨q, hq, hqp⟩
    exact hp.not_ge (of_injective hqp ▸ hbound q hq)

instance [RegularSpace X] : RegularSpace (UniformCone X) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z U hU
  cases z with
  | none =>
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset hU
    refine ⟨{x | height x ≤ ε / 2}, ?_, isClosed_le continuous_height continuous_const, ?_⟩
    · exact mem_of_superset (strip_mem_nhds (X := X) (half_pos hε)) (fun x hx ↦
        (show height x ≤ ε / 2 from le_of_lt hx))
    · exact fun x hx ↦ hεU (lt_of_le_of_lt hx (half_lt_self hε))
  | some p =>
    have hpre : of ⁻¹' U ∈ 𝓝 p := (continuous_of.tendsto p).eventually hU
    obtain ⟨K, hKn, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset hpre
    let δ := p.2.val / 2
    have hδ : 0 < δ := half_pos p.2.property.1
    have hc : Continuous (fun q : X × ConeHeight ↦ q.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    let H := K ∩ {q : X × ConeHeight | δ ≤ q.2.val}
    have hHn : H ∈ 𝓝 p := inter_mem hKn
      (mem_of_superset ((isOpen_lt continuous_const hc).mem_nhds
        (half_lt_self p.2.property.1)) (fun _ hx ↦ hx.le))
    have hHc : IsClosed H := hKc.inter (isClosed_le continuous_const hc)
    refine ⟨of '' H, ?_, isClosed_image_of hHc hδ (fun _ h ↦ h.2), ?_⟩
    · change of '' H ∈ 𝓝 (of p)
      rw [← isOpenEmbedding_of.map_nhds_eq p]
      exact Filter.image_mem_map hHn
    · rintro _ ⟨q, hq, rfl⟩
      exact hKU hq.1

end UniformCone
end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.WellFoundedCoherentChoice
section _Consolidated_013

/-!
# Recursive choices with history-dependent invariants

A stage may depend on every earlier choice. If a valid history can always be
extended, well-founded recursion makes all choices together while retaining
that same history at every later stage. This form keeps the earlier Nyikos
separation sets fixed rather than choosing replacement sets at a limit stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- Well-founded recursive choice with an invariant depending on the entire earlier history. -/
theorem exists_wellFounded_recursive_choice {α : Type*} [Preorder α] [WellFoundedLT α]
    {β : α → Type*} [∀ a, Nonempty (β a)]
    (P : ∀ a, (∀ b, b < a → β b) → β a → Prop)
    (step : ∀ a h, (∀ b (hb : b < a), P b (fun c hc ↦ h c (hc.trans hb)) (h b hb)) →
      ∃ d, P a h d) : ∃ f : ∀ a, β a, ∀ a, P a (fun b _ ↦ f b) (f a) := by
  classical
  let next (a : α) (h : ∀ b, b < a → β b) : β a :=
    if hd : ∃ d, P a h d then hd.choose else Classical.choice inferInstance
  let f : ∀ a, β a := WellFounded.fix wellFounded_lt next
  have hf (a : α) : f a = next a (fun b _ ↦ f b) := WellFounded.fix_eq _ _ _
  refine ⟨f, ?_⟩
  intro a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : α → α → Prop)).induction with
  | h a ih =>
    have hd : ∃ d, P a (fun b _ ↦ f b) d := step a (fun b _ ↦ f b) ih
    rw [hf a]
    change P a (fun b _ ↦ f b) (if h : ∃ d, P a (fun b _ ↦ f b) d then h.choose else _)
    rw [dite_eq_left hd]
    exact hd.choose_spec

end TopologyByExample

end
end _Consolidated_013
