/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Submonoid.Membership
public import Mathlib.Analysis.Convex.Contractible
import Mathlib.Data.Fintype.Order
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.UniformSpace.CompactConvergence
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCp
import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.GeneralLayer001
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02`

Consolidated from 18 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4422/Sizes.lean
section _Consolidated_001

/-!
# Large torsion layers of an abelian group

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

/-- The subgroup annihilated by the indicated exponent, in multiplicative notation. -/
abbrev layer (G : Type) [CommGroup G] (n : ℕ) : Subgroup G := (powMonoidHom n).ker

/-- A small subset of a torsion group generates a small subgroup at each uncountable cardinal. -/
theorem closure_small {G : Type} [CommGroup G] {κ : Cardinal} (hκ : ℵ₀ < κ)
    (ht : ∀ x : G, IsOfFinOrder x) {s : Set G} (hs : #s < κ) : #(Subgroup.closure s) < κ := by
  have h : (Subgroup.closure s : Set G) = range (FreeMonoid.lift ((↑) : s → G)) := by
    change ((Subgroup.closure s).toSubmonoid : Set G) = _
    rw [Subgroup.closure_toSubmonoid_of_isOfFinOrder (fun x _ ↦ ht x), Submonoid.closure_eq_mrange]
    rfl
  change #(Subgroup.closure s : Set G) < κ
  rw [h]
  apply mk_range_le.trans_lt
  rw [Cardinal.mk_congr FreeMonoid.toListEquiv]
  exact ((mk_list_le_max s).trans_lt (max_lt hκ hs))

/-- Bounding a set by the size of its image and the size of a subgroup containing fiber ratios. -/
theorem fiber_bound {G Y : Type} [CommGroup G] (S : Set G) (f : S → Y) (N : Subgroup G)
    (h : ∀ a b : S, f a = f b → a.val / b.val ∈ N) : #S ≤ #Y * #N := by
  classical
  choose rep hrep using fun y : range f ↦ y.property
  let code (a : S) : Y × N :=
    (f a, ⟨a.val / (rep ⟨f a, mem_range_self a⟩).val, h _ _ (hrep ⟨f a, mem_range_self a⟩).symm⟩)
  have inj : Injective code := by
    intro a b hab
    have he : f a = f b := congrArg Prod.fst hab
    have hs := congrArg (fun c : Y × N ↦ c.2.val) hab
    change a.val / (rep _).val = b.val / (rep _).val at hs
    have hr : (⟨f a, mem_range_self a⟩ : range f) = ⟨f b, mem_range_self b⟩ := Subtype.ext he
    rw [hr] at hs
    exact Subtype.ext (div_left_inj.mp hs)
  simpa only [ge_iff_le, mk_prod, lift_eq_id, id_eq] using mk_le_of_injective inj

/-- Some prime-torsion layer is large at a cardinal of uncountable cofinality. -/
theorem large_prime {G : Type} [CommGroup G] {κ : Cardinal} (hg : #G = κ)
    (hc : ℵ₀ < κ.ord.cof) (ht : ∀ x : G, IsOfFinOrder x) :
    ∃ p : ℕ, p.Prime ∧ κ ≤ #(layer G p) := by
  have hκ := hc.trans_le (Ordinal.cof_ord_le _)
  obtain ⟨n, hn⟩ := infinite_pigeonhole_card (fun x : G ↦ orderOf x) κ hg.ge hκ.le (by simpa)
  have hpos : 0 < n := by
    by_contra! hh
    have he : (fun x : G ↦ orderOf x) ⁻¹' {n} = ∅ := by
      ext z
      simp only [mem_preimage, mem_singleton_iff, notMem_empty, iff_false]
      have ho := (ht z).orderOf_pos
      omega
    have hx : κ ≤ 0 := by simpa only [nonpos_iff_eq_zero, he, mk_eq_zero] using hn
    exact (Cardinal.aleph0_pos.trans hκ).not_ge hx
  have hex : ∃ n : ℕ, 0 < n ∧ κ ≤ #(layer G n) :=
    ⟨n, hpos, hn.trans (mk_le_mk_of_subset fun x hx ↦ by
      change x ^ n = 1
      change orderOf x = n at hx
      rw [← hx, pow_orderOf_eq_one])⟩
  let n := Nat.find hex
  obtain ⟨hn0, hlarge⟩ := Nat.find_spec hex
  refine ⟨n, ?_, hlarge⟩
  have hn2 : 2 ≤ n := by
    by_contra! h
    have hn1 : n = 1 := by omega
    have hu : (layer G n : Set G) = {1} := by ext x; simp only [layer, hn1, SetLike.mem_coe,
        MonoidHom.mem_ker, powMonoidHom_apply, pow_one, mem_singleton_iff]
    change κ ≤ #(layer G n : Set G) at hlarge
    rw [hu, mk_singleton] at hlarge
    exact (one_lt_aleph0.trans hκ).not_ge hlarge
  by_contra hp
  obtain ⟨a, b, ha, hb, he⟩ := (Nat.not_prime_iff_exists_mul_eq hn2).mp hp
  have hap : 0 < a := by by_contra! hh; simp only [Nat.eq_zero_of_le_zero hh, zero_mul] at he; omega
  have hbp : 0 < b := by by_contra! hh; simp only [Nat.eq_zero_of_le_zero hh, mul_zero] at he; omega
  have haS : #(layer G a) < κ := lt_of_not_ge fun h ↦
    (Nat.find_min hex ha) ⟨hap, h⟩
  have hbS : #(layer G b) < κ := lt_of_not_ge fun h ↦
    (Nat.find_min hex hb) ⟨hbp, h⟩
  let f (x : layer G n) : layer G b := ⟨x.val ^ a, by
    change (x.val ^ a) ^ b = 1
    rw [← pow_mul, he]
    exact x.property⟩
  apply (not_lt_of_ge hlarge)
  apply (fiber_bound (layer G n : Set G) f (layer G a) ?_).trans_lt (mul_lt_of_lt hκ.le hbS haS)
  intro x y hxy
  change (x.val / y.val) ^ a = 1
  rw [div_pow, div_eq_one]
  exact congrArg Subtype.val hxy

end TopologyByExample.OpenProblems.Solutions.TbeOp4422

end
end _Consolidated_001

-- Source: VanMillCubes.lean
section _Consolidated_002

/-!
# A dense family of disjoint Hilbert cubes

Jan van Mill constructs a countable dense homogeneous space with a rigid open subspace by first
removing countably many pairwise disjoint Z-sets from the Hilbert cube. This file constructs
the family in Proposition 3.1(a) for copies of the Hilbert cube itself. Finite initial coordinates
approximate each map in a dense sequence of self-maps. The remaining coordinates ensure
injectivity, distinguish the images, and allow maps arbitrarily close to the identity to miss them.

The complement is dense, Polish, and contractible. Every compact subset of the complement is
a Z-set in the ambient cube, as observed after Proposition 3.1.

## Reference

Jan van Mill, *A countable dense homogeneous space with a dense rigid open subspace*,
Fundamenta Mathematicae 201 (2008), 91–98, §3. DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.VanMillCubes

/-- The Hilbert cube with its product topology. -/
abbrev Cube := ℕ → unitInterval

private def assemble (F : ℕ → C(Cube, unitInterval)) : C(Cube, Cube) :=
  ⟨fun x i ↦ F i x, continuous_pi fun i ↦ (F i).continuous⟩

private theorem continuous_assemble : Continuous assemble := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  apply continuous_pi
  intro i
  exact continuous_eval.comp (((continuous_apply i).comp continuous_fst).prodMk continuous_snd)

private theorem tendsto_of_eq_prefix (g : ℕ → C(Cube, Cube)) (f : C(Cube, Cube))
    (H : ∀ n j, j < n → ∀ x, g n x j = f x j) : Tendsto g atTop (𝓝 f) := by
  let coord (h : C(Cube, Cube)) (j : ℕ) : C(Cube, unitInterval) :=
    ⟨fun x ↦ h x j, (continuous_apply j).comp h.continuous⟩
  have t : Tendsto (fun n j ↦ coord (g n) j) atTop (𝓝 (coord f)) := by
    apply tendsto_pi_nhds.mpr
    intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with n hn
    exact ContinuousMap.ext (fun x ↦ (H n j hn x).symm)
  exact (continuous_assemble.tendsto _).comp t

/-- Distinct labels in the unit interval for the countable family of embeddings. -/
def tag (p : ℕ × ℕ) : unitInterval :=
  let : Infinite unitInterval := Set.Icc.infinite (show (0 : ℝ) < 1 by norm_num)
  Infinite.natEmbedding unitInterval (Nat.pairEquiv p)

private theorem tag_injective : Injective tag :=
  let : Infinite unitInterval := Set.Icc.infinite (show (0 : ℝ) < 1 by norm_num)
  (Infinite.natEmbedding unitInterval).injective.comp Nat.pairEquiv.injective

/-- A dense sequence in the compact-open space of self-maps of the Hilbert cube. -/
def denseMap (a : ℕ) : C(Cube, Cube) := denseSeq C(Cube, Cube) a

/-- A map which retains a finite prefix of a map in a fixed dense sequence. Its tail repeats
triples consisting of zero, a tag identifying the particular copy, and an input coordinate. -/
def copy (p : ℕ × ℕ) : C(Cube, Cube) :=
  ⟨fun x j ↦
    if j < 3 * p.2 then denseMap p.1 x j
    else if j % 3 = 0 then 0
    else if j % 3 = 1 then tag p
    else x (j / 3 - p.2), continuous_pi fun j ↦ by
    split_ifs
    · exact (continuous_apply j).comp (denseMap p.1).continuous
    · exact continuous_const
    · exact continuous_const
    · exact continuous_apply _⟩

private theorem zero_coord (p : ℕ × ℕ) (x : Cube) (n : ℕ) (hn : p.2 ≤ n) :
    copy p x (3 * n) = 0 := by
  simp only [copy, ContinuousMap.coe_mk, show ¬3 * n < 3 * p.2 by omega, ↓reduceIte,
      Nat.mul_mod_right]

private theorem tag_coord (p : ℕ × ℕ) (x : Cube) (n : ℕ) (hn : p.2 ≤ n) :
    copy p x (3 * n + 1) = tag p := by
  simp only [copy, ContinuousMap.coe_mk, show ¬3 * n + 1 < 3 * p.2 by omega, ↓reduceIte,
      Nat.add_mod, Nat.mul_mod_right, Nat.one_mod, zero_add, one_ne_zero]

/-- The input coordinates in the tail recover the original point. -/
theorem isClosedEmbedding_copy (p : ℕ × ℕ) : IsClosedEmbedding (copy p) := by
  apply (copy p).continuous.isClosedEmbedding
  intro x y h
  funext i
  have hi := congrFun h (3 * (p.2 + i) + 2)
  have htail : ¬ 3 * (p.2 + i) + 2 < 3 * p.2 := by omega
  have hindex : (3 * (p.2 + i) + 2) / 3 - p.2 = i := by omega
  simpa only [copy, ContinuousMap.coe_mk, htail, ↓reduceIte, Nat.add_mod, Nat.mul_mod_right,
      Nat.mod_succ, zero_add, OfNat.ofNat_ne_zero, OfNat.ofNat_ne_one, hindex] using hi

/-- A tag in a common tail distinguishes each pair of images. -/
theorem pairwiseDisjoint_range_copy :
    Pairwise (fun p q : ℕ × ℕ ↦ Disjoint (range (copy p)) (range (copy q))) := by
  intro p q hpq
  apply Set.disjoint_left.mpr
  rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
  have h := congrFun hy (3 * (max p.2 q.2) + 1)
  rw [tag_coord _ _ _ (le_max_right ..), tag_coord _ _ _ (le_max_left ..)] at h
  exact hpq (tag_injective h.symm)

/-- The embeddings are dense in the compact-open topology on the space of self-maps of the cube. -/
theorem denseRange_copy : DenseRange copy := by
  have hb : DenseRange denseMap := denseRange_denseSeq _
  intro f
  have imb : range denseMap ⊆ closure (range copy) := by
    rintro _ ⟨a, rfl⟩
    apply mem_closure_of_tendsto (f := fun n ↦ copy (a, n)) (tendsto_of_eq_prefix _ _ ?_)
    · exact Eventually.of_forall fun n ↦ mem_range_self (a, n)
    · intro n j hj x
      simp only [copy, ContinuousMap.coe_mk, show j < 3 * n by omega, ↓reduceIte]
  exact closure_minimal imb isClosed_closure (hb f)

private def setTailOne (n : ℕ) : C(Cube, Cube) :=
  ⟨fun x j ↦ if j < n then x j else 1, continuous_pi fun j ↦ by
    split_ifs
    · exact continuous_apply _
    · exact continuous_const⟩

private theorem setTailOne_notMem_range (n : ℕ) (x : Cube) (p : ℕ × ℕ) :
    setTailOne n x ∉ range (copy p) := by
  rintro ⟨y, hy⟩
  let m := max n p.2
  have h := congrFun hy (3 * m)
  rw [zero_coord _ _ _ (le_max_right ..)] at h
  have hm : n ≤ m := le_max_left ..
  simp only [setTailOne, ContinuousMap.coe_mk, show ¬3 * m < n by omega, ↓reduceIte,
      zero_ne_one] at h

/-- Uniform convergence to the identity on the compact cube gives approximations subordinate
to each open cover. -/
private theorem exists_close_to_id {g : ℕ → C(Cube, Cube)}
    (ht : Tendsto g atTop (𝓝 (ContinuousMap.id Cube))) {U : Set (Set Cube)}
    (hU : ∀ s ∈ U, IsOpen s) (hc : ⋃₀ U = univ) :
    ∃ n, ∀ x, ∃ s ∈ U, x ∈ s ∧ g n x ∈ s := by
  obtain ⟨V, hV, hs⟩ := lebesgue_number_lemma_sUnion
    (isCompact_univ : IsCompact (univ : Set Cube)) hU hc.ge
  have hu := ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn.mp ht
    univ isCompact_univ (SetRel.symmetrize V) (symmetrize_mem_uniformity hV)
  obtain ⟨n, hn⟩ := hu.exists
  refine ⟨n, fun x ↦ ?_⟩
  obtain ⟨s, hsU, hsub⟩ := hs x (mem_univ _)
  exact ⟨s, hsU, hsub (refl_mem_uniformity hV), hsub (hn x (mem_univ _)).2⟩

/-- Replacing a sufficiently remote tail by ones avoids the image of each embedding. -/
theorem isZSet_range_copy (p : ℕ × ℕ) : IsZSet (range (copy p)) := by
  refine ⟨(isClosedEmbedding_copy p).isClosed_range, ?_⟩
  intro U hU hc
  have ht : Tendsto setTailOne atTop (𝓝 (ContinuousMap.id Cube)) :=
    tendsto_of_eq_prefix _ _ fun n j hj x ↦ by simp only [setTailOne, ContinuousMap.coe_mk, hj,
        ↓reduceIte, ContinuousMap.id_apply]
  obtain ⟨n, hn⟩ := exists_close_to_id ht hU hc
  exact ⟨setTailOne n, (setTailOne n).continuous, fun x ↦ setTailOne_notMem_range n x p, hn⟩

/-- The subspace left after removing the countably many embedded cubes. -/
def remainder : Set Cube := ⋂ p, (range (copy p))ᶜ

/-- The remainder is Polish as a countable intersection of open subsets of the Hilbert cube. -/
theorem polishSpace_remainder : PolishSpace remainder := (IsGδ.iInter_of_isOpen fun p ↦
  (isClosedEmbedding_copy p).isClosed_range.isOpen_compl).polishSpace

/-- The remainder is dense in the cube. -/
theorem dense_remainder : Dense remainder := by
  intro x
  apply mem_closure_of_tendsto (b := atTop) (f := fun n ↦ setTailOne n x) (tendsto_pi_nhds.mpr ?_)
  · exact Eventually.of_forall fun n ↦ mem_iInter.mpr (setTailOne_notMem_range n x)
  · intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with n hn
    simp only [setTailOne, ContinuousMap.coe_mk, hn, ↓reduceIte]

private def ones : remainder := ⟨fun _ ↦ 1, mem_iInter.mpr fun p ↦ by
  rintro ⟨x, hx⟩
  have h := congrFun hx (3 * p.2)
  simp only [zero_coord p x p.2 le_rfl, zero_ne_one] at h⟩

/-- Taking the coordinatewise maximum with the homotopy parameter contracts the remainder
to the point with all coordinates equal to one. -/
theorem contractibleSpace_remainder : ContractibleSpace remainder := by
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨ones, ⟨{
    toFun := fun (z : unitInterval × remainder) ↦ (⟨fun j ↦ max z.1 (z.2.val j), ?_⟩ : remainder)
    continuous_toFun := ?_
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · by_cases ht : z.1 = 0
    · simp only [ht, zero_le, sup_of_le_right, Subtype.coe_prop]
    · apply mem_iInter.mpr
      intro p
      rintro ⟨x, hx⟩
      have h := congrFun hx (3 * p.2)
      rw [zero_coord p x p.2 le_rfl] at h
      exact ht (le_antisymm (le_max_left _ _ |>.trans h.symm.le) (unitInterval.nonneg _))
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro j
    exact continuous_fst.max ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_snd))
  · intro x
    apply Subtype.ext
    funext j
    exact max_eq_right (unitInterval.nonneg _)
  · intro x
    apply Subtype.ext
    funext j
    exact max_eq_left (unitInterval.le_one _)

/-- Every compact subset of the remainder is a Z-set in the ambient Hilbert cube. -/
theorem isZSet_of_isCompact_subset_remainder {K : Set Cube} (hc : IsCompact K)
    (hKY : K ⊆ remainder) : IsZSet K := by
  refine ⟨hc.isClosed, ?_⟩
  intro U hU hcover
  obtain ⟨g, hg, ht⟩ := mem_closure_iff_seq_limit.mp (denseRange_copy (ContinuousMap.id Cube))
  obtain ⟨n, hn⟩ := exists_close_to_id ht hU hcover
  obtain ⟨p, hp⟩ := hg n
  exact ⟨g n, (g n).continuous, fun x hx ↦ mem_iInter.mp (hKY hx) p (hp ▸ mem_range_self x), hn⟩

end TopologyByExample.VanMillCubes

end
end _Consolidated_002

-- Source: CantorOrbit/Quotient.lean
section _Consolidated_003

/-!
# The antipodal quotient of a countable product of spheres

The outer product of a unit vector with itself identifies exactly its two possible
signs. In a countable product the fibers of the resulting open map are therefore
Cantor spaces. An orbit on which a continuous function is constant is obtained by
intersecting the closed sets that require invariance in finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

/-- The full product of the spheres from the finite blocks. -/
abbrev SphereProduct := (i : ℕ) → Sphere (2 ^ i)

private theorem exists_nonzero_coord {d : ℕ} (x : Sphere d) : ∃ i, x.val i ≠ 0 := by
  by_contra! h
  have hs := x.property
  simp only [h, abs_zero, Finset.sum_const_zero, zero_ne_one] at hs

private theorem antipode_ne {d : ℕ} (x : Sphere d) : antipode x ≠ x := by
  intro he
  obtain ⟨i, hi⟩ := exists_nonzero_coord x
  have h : -(x.val i) = x.val i := congrFun (congrArg Subtype.val he) i
  exact hi (by linarith)

private theorem continuous_antipode {d : ℕ} : Continuous (antipode : Sphere d → Sphere d) :=
  continuous_subtypeVal.neg.subtype_mk _

private def outer {d : ℕ} (x : Sphere d) : Fin (d + 1) → Fin (d + 1) → ℝ :=
  fun i j ↦ x.val i * x.val j

private theorem continuous_outer {d : ℕ} : Continuous (outer : Sphere d → _) :=
  continuous_pi fun i ↦ continuous_pi fun j ↦
    ((continuous_apply i).comp continuous_subtypeVal).mul
      ((continuous_apply j).comp continuous_subtypeVal)

private theorem outer_antipode {d : ℕ} (x : Sphere d) : outer (antipode x) = outer x := by
  funext i j
  exact neg_mul_neg _ _

private theorem eq_or_antipode_of_outer_eq {d : ℕ} {x y : Sphere d} (he : outer x = outer y) :
    y = x ∨ y = antipode x := by
  obtain ⟨i, hi⟩ := exists_nonzero_coord x
  have hab (j : Fin (d + 1)) : x.val i * x.val j = y.val i * y.val j :=
    congrFun (congrFun he i) j
  have hsq := hab i
  have hzero : (y.val i - x.val i) * (y.val i + x.val i) = 0 := by nlinarith
  rcases mul_eq_zero.mp hzero with h | h
  · have hy : y.val i = x.val i := sub_eq_zero.mp h
    left
    apply Subtype.ext
    funext j
    apply mul_left_cancel₀ hi
    simpa only [hy] using (hab j).symm
  · have hy : y.val i = -x.val i := eq_neg_of_add_eq_zero_left h
    right
    apply Subtype.ext
    funext j
    change y.val j = -x.val j
    apply mul_left_cancel₀ hi
    have hj := hab j
    rw [hy] at hj
    linarith only [hj, neg_mul (x.val i) (y.val j), mul_neg (x.val i) (x.val j)]

/-- Turn any chosen set of coordinates of the sphere product to their antipodes. -/
def spin (e : ℕ → Bool) (x : SphereProduct) : SphereProduct :=
  fun i ↦ if e i then antipode (x i) else x i

private theorem continuous_spin (e : ℕ → Bool) : Continuous (spin e) := by
  apply continuous_pi
  intro i
  change Continuous (fun x : SphereProduct ↦ if e i then antipode (x i) else x i)
  split
  · exact continuous_antipode.comp (continuous_apply i)
  · exact continuous_apply i

private theorem continuous_spin_bits (x : SphereProduct) :
    Continuous (fun e : ℕ → Bool ↦ spin e x) :=
  continuous_pi fun i ↦
    (continuous_of_discreteTopology : Continuous (fun b : Bool ↦ if b then antipode (x i) else x i))
      |>.comp (continuous_apply i)

/-- Encode the orbit by the outer product of each coordinate with itself. -/
def orbitCode (x : SphereProduct) :
    (i : ℕ) → Fin (2 ^ i + 1) → Fin (2 ^ i + 1) → ℝ :=
  fun i j k ↦ (x i).val j * (x i).val k

private theorem continuous_orbitCode : Continuous orbitCode :=
  continuous_pi fun i ↦ continuous_outer.comp (continuous_apply i)

/-- A concrete metrizable model of the product of the antipodal quotients. -/
abbrev OrbitSpace := ↥(range orbitCode)

instance : CompactSpace OrbitSpace :=
  isCompact_iff_compactSpace.mp (isCompact_range continuous_orbitCode)


/-- The orbit projection represented by the sequence of outer products. -/
def orbitProjection (x : SphereProduct) : OrbitSpace := ⟨orbitCode x, mem_range_self x⟩

/-- The orbit projection is continuous. -/
theorem continuous_orbitProjection : Continuous orbitProjection :=
  continuous_orbitCode.subtype_mk _

/-- The orbit projection is onto. -/
theorem orbitProjection_surjective : Function.Surjective orbitProjection := by
  rintro ⟨_, ⟨x, rfl⟩⟩
  exact ⟨x, rfl⟩

/-- Two points have the same projection exactly when a sign change takes one to the other. -/
theorem orbitProjection_eq_iff {x y : SphereProduct} :
    orbitProjection x = orbitProjection y ↔ ∃ e : ℕ → Bool, spin e x = y := by
  constructor
  · intro he
    have hx (i : ℕ) : ∃ b : Bool, (if b then antipode (x i) else x i) = y i := by
      have hv : orbitCode x = orbitCode y := congrArg Subtype.val he
      have hi : outer (x i) = outer (y i) := congrFun hv i
      rcases eq_or_antipode_of_outer_eq hi with h | h
      · exact ⟨false, h.symm⟩
      · exact ⟨true, h.symm⟩
    choose e he' using hx
    exact ⟨e, funext he'⟩
  · rintro ⟨e, rfl⟩
    apply Subtype.ext
    funext i
    change outer (x i) = outer (if e i then antipode (x i) else x i)
    split
    · exact (outer_antipode (x i)).symm
    · rfl

/-- The orbit projection is open, since saturation is a union of sign translates. -/
theorem isOpenMap_orbitProjection : IsOpenMap orbitProjection := by
  have hq := continuous_orbitProjection.isClosedMap.isQuotientMap continuous_orbitProjection
    orbitProjection_surjective
  intro U hU
  apply hq.isCoinducing.isOpen_preimage.mp
  have he : orbitProjection ⁻¹' (orbitProjection '' U) = ⋃ e : ℕ → Bool, spin e ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y, hy, hxy⟩
      obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp hxy.symm
      exact mem_iUnion.mpr ⟨e, hy⟩
    · intro hx
      obtain ⟨e, he⟩ := mem_iUnion.mp hx
      exact ⟨spin e x, he, (orbitProjection_eq_iff.mpr ⟨e, rfl⟩).symm⟩
  rw [he]
  exact isOpen_iUnion fun e ↦ hU.preimage (continuous_spin e)

/-- Enumerating the sign choices gives a homeomorphism from Cantor space to each fiber. -/
theorem orbitProjection_fiber_cantor (y : OrbitSpace) :
    Nonempty (↥(orbitProjection ⁻¹' {y}) ≃ₜ (ℕ → Bool)) := by
  obtain ⟨x, rfl⟩ := orbitProjection_surjective y
  let g (e : ℕ → Bool) : ↥(orbitProjection ⁻¹' {orbitProjection x}) :=
    ⟨spin e x, (orbitProjection_eq_iff.mpr ⟨e, rfl⟩).symm⟩
  have hg : Continuous g := (continuous_spin_bits x).subtype_mk _
  have hi : Function.Injective g := by
    intro e e' he
    funext i
    have hval : spin e x i = spin e' x i := congrFun (congrArg Subtype.val he) i
    cases h₁ : e i <;> cases h₂ : e' i
    · rfl
    · exact (antipode_ne (x i) (by simpa [spin, h₁, h₂] using hval.symm)).elim
    · exact (antipode_ne (x i) (by simpa [spin, h₁, h₂] using hval)).elim
    · rfl
  have hs : Function.Surjective g := by
    rintro ⟨z, hz⟩
    obtain ⟨e, he⟩ := orbitProjection_eq_iff.mp (mem_singleton_iff.mp hz).symm
    exact ⟨e, Subtype.ext he⟩
  let e := Equiv.ofBijective g ⟨hi, hs⟩
  exact ⟨(Continuous.homeoOfEquivCompactToT2 (f := e) hg).symm⟩

private def extendBlock {n : ℕ} (x : Block n) : SphereProduct :=
  fun i ↦ if h : i < n then x ⟨i, h⟩ else default

private theorem continuous_extendBlock (n : ℕ) :
    Continuous (extendBlock : Block n → SphereProduct) := by
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simpa only [extendBlock, h, ↓reduceDIte] using (continuous_apply (⟨i, h⟩ : Fin n))
  · simpa [extendBlock, h] using
      (continuous_const : Continuous fun _ : Block n ↦ (default : Sphere (2 ^ i)))

private theorem spin_extendBlock {n : ℕ} (x : Block n) (e : ℕ → Bool)
    (he : ∀ i, n ≤ i → e i = false) :
    spin e (extendBlock x) = extendBlock (turn (fun i ↦ e i.val) x) := by
  funext i
  by_cases hi : i < n
  · simp only [spin, extendBlock, hi, ↓reduceDIte, turn]
  · simp only [spin, he i (Nat.le_of_not_gt hi), Bool.false_eq_true, ↓reduceIte, extendBlock, hi,
      ↓reduceDIte]

/-- If every finite block has a constant orbit, every continuous real-valued map on the
infinite product has one as well. -/
theorem exists_constant_sign_orbit (h : FiniteOrbitProperty) {u : SphereProduct → ℝ}
    (hu : Continuous u) : ∃ x, ∀ e, u (spin e x) = u x := by
  let T (n : ℕ) : Set SphereProduct :=
    {x | ∀ e : ℕ → Bool, (∀ i, n ≤ i → e i = false) → u (spin e x) = u x}
  have hclosed (n : ℕ) : IsClosed (T n) := by
    have he : T n = ⋂ e : {e : ℕ → Bool // ∀ i, n ≤ i → e i = false},
        {x | u (spin e.val x) = u x} := by
      ext x
      exact ⟨fun hx ↦ mem_iInter.mpr fun e ↦ hx e.val e.property,
        fun hx e he ↦ mem_iInter.mp hx ⟨e, he⟩⟩
    rw [he]
    exact isClosed_iInter fun e ↦ isClosed_eq (hu.comp (continuous_spin e.val)) hu
  have hne (n : ℕ) : (T n).Nonempty := by
    obtain ⟨b, hb⟩ := h n (u ∘ extendBlock) (hu.comp (continuous_extendBlock n))
    refine ⟨extendBlock b, fun e he ↦ ?_⟩
    rw [spin_extendBlock b e he]
    exact hb (fun i ↦ e i.val)
  have hsucc (n : ℕ) : T (n + 1) ⊆ T n :=
    fun x hx e he ↦ hx e (fun i hi ↦ he i ((Nat.le_succ n).trans hi))
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    T hsucc hne (hclosed 0).isCompact hclosed
  refine ⟨x, fun e ↦ ?_⟩
  let S : Set SphereProduct := {z | u z = u x}
  have hS : IsClosed S := isClosed_eq hu continuous_const
  change spin e x ∈ S
  rw [← hS.closure_eq]
  apply mem_closure_iff.mpr
  intro O hO hxO
  obtain ⟨I, W, hW, hWO⟩ := isOpen_pi_iff.mp hO _ hxO
  obtain ⟨n, hn⟩ := I.finite_toSet.bddAbove
  let e' (i : ℕ) := if i ≤ n then e i else false
  have ht (i : ℕ) (hi : n + 1 ≤ i) : e' i = false :=
    ite_eq_right (not_le_of_gt (Nat.lt_of_succ_le hi))
  refine ⟨spin e' x, hWO (fun i hi ↦ ?_), mem_iInter.mp hx (n + 1) e' ht⟩
  simpa [spin, e', hn hi] using (hW i hi).2

/-- The finite orbit property gives a counterexample to Buła's interval-surjection question. -/
theorem not_bula (h : FiniteOrbitProperty) :
    ¬ Opit1GeneralContinuaAlgCp.BulaOpenCantorFiberMapSurjectiveIntervalFunction := by
  intro hBula
  obtain ⟨u, hu, hc⟩ := hBula SphereProduct OrbitSpace inferInstance inferInstance
    inferInstance inferInstance orbitProjection continuous_orbitProjection isOpenMap_orbitProjection
    orbitProjection_surjective orbitProjection_fiber_cantor
  obtain ⟨x, hx⟩ := exists_constant_sign_orbit h (continuous_subtypeVal.comp hu)
  have hconst (z : SphereProduct) (hz : z ∈ orbitProjection ⁻¹' {orbitProjection x}) :
      u z = u x := by
    obtain ⟨e, rfl⟩ := orbitProjection_eq_iff.mp (mem_singleton_iff.mp hz).symm
    exact Subtype.ext (hx e)
  have hzero : (0 : unitInterval) ∈ u '' (orbitProjection ⁻¹' {orbitProjection x}) :=
    (hc (orbitProjection x)).symm ▸ mem_univ _
  have hone : (1 : unitInterval) ∈ u '' (orbitProjection ⁻¹' {orbitProjection x}) :=
    (hc (orbitProjection x)).symm ▸ mem_univ _
  obtain ⟨z₀, hz₀, he₀⟩ := hzero
  obtain ⟨z₁, hz₁, he₁⟩ := hone
  exact zero_ne_one (he₀.symm.trans ((hconst z₀ hz₀).trans ((hconst z₁ hz₁).symm.trans he₁)))

end TopologyByExample.OpenProblems.Solutions.CantorOrbit

end
end _Consolidated_003

-- Source: TbeOp1865.lean
section _Consolidated_004

/-!
# Michael's weak-star selection assertion with and without separability

Michael's 1990 Remark 3.9 discusses selecting a nonzero kernel vector continuously on
the punctured weak-star dual. The statement extracted in TBE-OP-1865 quantifies over
all infinite-dimensional Banach spaces. It fails for the continuous functions on the
double arrow. Pearl's 2004 status report, p. 51, item 395, corrects the last sentence
of the remark by adding separability to the Banach space hypothesis. For every
separable infinite-dimensional real Banach space we prove the selector exists
unconditionally. More generally, for an infinite-dimensional real normed space, a
selector exists if and only if the space is separable. This does not settle Michael's general
Question 3.2 on lower semicontinuous hyperplane fields over paracompact spaces.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1865

/-- The universal 1990 version represented by the catalogue is false. -/
theorem disproved : ¬ Opit1GeneralContinuaAlgCp.MichaelWeakStarNormNonzeroAnnihilatorSelection :=
  MichaelSelection.negative_as_printed

/-- The weak-star selector in Pearl's correction exists for every separable
infinite-dimensional real Banach space. -/
theorem separable_version (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B]
    [SeparableSpace B] (hB : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B) :
    let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, induced (fun u : B →L[ℝ] ℝ ↦ u b) inferInstance
    let X := {u : B →L[ℝ] ℝ // u ≠ 0}
    let tX := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
    ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0 := by
  obtain ⟨v,hi,hd⟩ := MichaelSelection.exists_dense_independent hB
  exact MichaelSelection.selector_of_dense_independent v hi hd

/-- Existence of a continuous nonzero kernel-vector selection, using the catalogue's
explicit pointwise topology on the continuous linear dual. -/
def HasSelector (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] : Prop :=
  let tWeakStar : TopologicalSpace (B →L[ℝ] ℝ) :=
    ⨅ b : B, induced (fun u : B →L[ℝ] ℝ ↦ u b) inferInstance
  let X := {u : B →L[ℝ] ℝ // u ≠ 0}
  let tX := @instTopologicalSpaceSubtype (B →L[ℝ] ℝ) (· ≠ 0) tWeakStar
  ∃ f : X → B, @Continuous X B tX _ f ∧ ∀ u : X, f u ≠ 0 ∧ u.val (f u) = 0

/-- Separability is exactly the hypothesis that permits a weak-star continuous
choice of a nonzero kernel vector in an infinite-dimensional real normed space. -/
theorem selector_iff_separable (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B]
    (hB : Opit1GeneralContinuaAlgCp.IsInfiniteDimRealSpace B) :
    HasSelector B ↔ SeparableSpace B := by
  constructor
  · rintro ⟨f, hf, hk⟩
    let weak : TopologicalSpace (B →L[ℝ] ℝ) :=
      ⨅ b : B, induced (fun u : B →L[ℝ] ℝ ↦ u b) inferInstance
    have coe_cont : @Continuous (WeakDual ℝ B) (B →L[ℝ] ℝ) _ weak WeakDual.toStrongDual := by
      apply continuous_iInf_rng.mpr
      intro b
      apply continuous_induced_rng.mpr
      exact WeakDual.continuous_eval continuous_id b
    let g (u : {u : WeakDual ℝ B // u ≠ 0}) : {u : B →L[ℝ] ℝ // u ≠ 0} :=
      ⟨u.val.toStrongDual, u.property⟩
    exact MichaelSelection.separable_of_selector_of_ccc MichaelSelection.weakDual_ccc (f ∘ g)
      (hf.comp ((coe_cont.comp continuous_subtypeVal).subtype_mk _)) (fun u ↦ hk (g u))
  · intro h
    exact separable_version B hB

end TopologyByExample.OpenProblems.Solutions.TbeOp1865

end
end _Consolidated_004

-- Source: TbeOp0172/Descent.lean
section _Consolidated_005

/-!
# Circle maps and quotients with tree-like fibers

Extend fiberwise lifts to saturated neighborhoods by Tietze extension and
an argument correction. Normalize each lift by subtracting the minimum on
each fiber. Connectedness gives uniqueness and the local descriptions give
continuity of the resulting global real function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Topology Filter Opit1GeneralContinuaAlgCp

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [TopologicalSpace Y] [T2Space Y] {q : X → Y}

namespace Descent

/-- A lift over a single fiber extends over a saturated neighborhood. -/
theorem local_lift (hc : Continuous q) (hcl : IsClosedMap q) (y : Y)
    (ht : IsTreeLikeContinuum ↥(q ⁻¹' {y})) {f : X → Circle} (hf : Continuous f) :
    ∃ (V : Set Y) (A : X → ℝ), IsOpen V ∧ y ∈ V ∧
      (∀ x, q x ∈ V → ContinuousAt A x) ∧ ∀ x, Circle.exp (A x) = f x := by
  let S := q ⁻¹' {y}
  obtain ⟨u, hu, he⟩ := tree_cover_lift _ ht (fun x : S => f x)
    (hf.comp continuous_subtypeVal)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq (isClosed_singleton.preimage hc)
    (⟨u, hu⟩ : C(↥S, ℝ))
  let r := fun x => f x / Circle.exp (g x)
  have hr : Continuous (fun x => (r x : ℂ)) :=
    continuous_subtypeVal.comp (hf.div' (Circle.exp.continuous.comp g.continuous))
  let B := {x | (r x : ℂ) ∈ Complex.slitPlane}
  have ho : IsOpen B := Complex.isOpen_slitPlane.preimage hr
  refine ⟨(q '' Bᶜ)ᶜ, fun x => Complex.arg (r x) + g x, (hcl _ ho.isClosed_compl).isOpen_compl,
    ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hq⟩
    have h : g x = u ⟨x,hq⟩ := DFunLike.congr_fun hg ⟨x,hq⟩
    apply hx
    change (r x : ℂ) ∈ Complex.slitPlane
    simp only [r, h, he, div_self', Circle.coe_one]
    exact Complex.one_mem_slitPlane
  · intro x hx
    have hb : x ∈ B := by
      by_contra h
      exact hx ⟨x,h,rfl⟩
    exact ((Complex.continuousAt_arg hb).comp (f := fun x => (r x : ℂ))
      hr.continuousAt).add g.continuous.continuousAt
  · intro x
    rw [Circle.exp_add, Circle.exp_arg]
    exact div_mul_cancel _ _

/-- The normalization constant for a real lift over a fiber. -/
def minimum (q : X → Y) (A : X → ℝ) (y : Y) := sInf (A '' (q ⁻¹' {y}))

variable {A B : X → ℝ} {V : Set Y} {y : Y}

omit [T2Space X] in
theorem min_attained (hc : Continuous q) (hs : Surjective q)
    (ha : ∀ x, q x = y → ContinuousAt A x) :
    (∃ x, q x = y ∧ A x = minimum q A y) ∧ (∀ x, q x = y → minimum q A y ≤ A x) := by
  have h : IsCompact (A '' (q ⁻¹' {y})) :=
    (isClosed_singleton.preimage hc).isCompact.image_of_continuousOn
      (fun x hx => (ha x hx).continuousWithinAt)
  exact ⟨h.sInf_mem ((show (q ⁻¹' {y}).Nonempty from hs y).image _),
    fun x hx => csInf_le h.bddBelow ⟨x,hx,rfl⟩⟩

omit [T2Space X] in
/-- Openness of the quotient gives upper semicontinuity of the minimum and
closedness gives lower semicontinuity. -/
theorem continuousAt_minimum (hc : Continuous q) (ho : IsOpenMap q) (hcl : IsClosedMap q)
    (hs : Surjective q) (hv : IsOpen V) (hy : y ∈ V)
    (ha : ∀ x, q x ∈ V → ContinuousAt A x) :
    ContinuousAt (minimum q A) y := by
  have att (z) (hz : z ∈ V) :=
    min_attained (A := A) (y := z) hc hs (fun x hx => ha x (hx.symm ▸ hz))
  refine tendsto_order.mpr ⟨fun a h => ?_, fun b h => ?_⟩
  · let U := interior (A ⁻¹' Ioi a)
    have hU : y ∈ (q '' Uᶜ)ᶜ := by
      rintro ⟨x, hx, he⟩
      exact hx (mem_interior_iff_mem_nhds.mpr ((ha x (he.symm ▸ hy)).preimage_mem_nhds
        (isOpen_Ioi.mem_nhds (h.trans_le ((att y hy).2 x he)))))
    filter_upwards [hv.mem_nhds hy, (hcl _ (isOpen_interior (s := A ⁻¹' Ioi a)).isClosed_compl)
      |>.isOpen_compl.mem_nhds hU] with z hz hz'
    obtain ⟨x,hx,he⟩ := (att z hz).1
    have hu : x ∈ U := by
      by_contra h'
      exact hz' ⟨x,h',hx⟩
    rw [← he]
    exact interior_subset hu
  · obtain ⟨x,hx,he⟩ := (att y hy).1
    have hU : q '' (A ⁻¹' Iio b) ∈ 𝓝 y := by
      rw [← hx]
      exact ho.image_mem_nhds ((ha x (hx.symm ▸ hy)).preimage_mem_nhds
        (isOpen_Iio.mem_nhds (he.trans_lt h)))
    filter_upwards [hv.mem_nhds hy, hU] with z hz hz'
    obtain ⟨w,hw,hw'⟩ := hz'
    exact ((att z hz).2 w hw').trans_lt hw

omit [T2Space X] in
/-- Two lifts on a connected fiber differ by a constant. Their normalized
values are thus independent of the chosen lift. -/
theorem normalized (hc : Continuous q) (hs : Surjective q)
    (ht : ConnectedSpace ↥(q ⁻¹' {y}))
    (ha : ∀ x, q x = y → ContinuousAt A x) (hb : ∀ x, q x = y → ContinuousAt B x)
    (he : ∀ x, Circle.exp (A x) = Circle.exp (B x)) (x : X) (hx : q x = y) :
    A x - minimum q A y = B x - minimum q B y := by
  let S := q ⁻¹' {y}
  have hA : Continuous (fun z : ↥S => A z) :=
    (show ContinuousOn A S from fun z hz => (ha z hz).continuousWithinAt).domRestrict
  have hB : Continuous (fun z : ↥S => B z) :=
    (show ContinuousOn B S from fun z hz => (hb z hz).continuousWithinAt).domRestrict
  have eq := Circle.isCoveringMap_exp.eq_of_comp_eq (hA.sub hB)
    (continuous_const (y := A x - B x)) (by
      funext z
      simp only [Function.comp_apply, Pi.sub_apply, Circle.exp_sub, he, div_self'])
    ⟨x,hx⟩ rfl
  have h (z) (hz : q z = y) : A z - B z = A x - B x := congrFun eq ⟨z,hz⟩
  obtain ⟨⟨a, hqa, hma⟩, mA⟩ := min_attained hc hs ha
  obtain ⟨⟨b, hqb, hmb⟩, mB⟩ := min_attained hc hs hb
  linarith [h a hqa, h b hqb, mA b hqb, mB a hqa]

end Descent

/-- A circle map factors through an open closed quotient with tree-like fibers
up to multiplication by a map with a continuous real angle. -/
theorem lift_through (π : X → Y) (hc : Continuous π) (ho : IsOpenMap π)
    (hcl : IsClosedMap π) (hs : Surjective π)
    (ht : ∀ y, IsTreeLikeContinuum ↥(π ⁻¹' {y})) (f : X → Circle) (hf : Continuous f) :
    ∃ (g : Y → Circle) (F : X → ℝ), Continuous g ∧ Continuous F ∧
      ∀ x, f x = g (π x) * Circle.exp (F x) := by
  choose V A hv hy ha he using fun y => Descent.local_lift hc hcl y (ht y) hf
  let M (y : Y) := Descent.minimum π (A y)
  let F (x : X) := A (π x) x - M (π x) (π x)
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun x => ?_
    have hx := hy (π x)
    have hM : ContinuousAt (M (π x)) (π x) :=
      Descent.continuousAt_minimum hc ho hcl hs (hv _) hx (ha _)
    apply ((ha _ x hx).sub (hM.comp hc.continuousAt)).congr
    filter_upwards [(hv _).preimage hc |>.mem_nhds hx] with z hz
    exact Descent.normalized hc hs (ht (π z)).1.1.2.2.1
      (A := A (π x)) (B := A (π z))
      (fun w hw => ha _ w (hw.symm ▸ (show π z ∈ V (π x) from hz)))
      (fun w hw => ha _ w (hw.symm ▸ hy (π z)))
      (fun w => (he _ w).trans (he _ w).symm) z rfl
  let g := fun y => Circle.exp (M y y)
  have hg (x : X) : f x = g (π x) * Circle.exp (F x) := by
    simp only [F, Circle.exp_sub, he, g]
    rw [mul_comm, div_mul_cancel]
  refine ⟨g, F, (ho.isQuotientMap hc hs).continuous_iff.mpr ?_, hF, hg⟩
  have h : g ∘ π = fun x => f x / Circle.exp (F x) :=
    funext fun x => (eq_div_iff_mul_eq').mpr (hg x).symm
  rw [h]
  exact hf.div' (Circle.exp.continuous.comp hF)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_005

-- Source: TbeOp0780/PSequential.lean
section _Consolidated_006

/-!
# Countably tight spaces of size at most `𝔠` are `p`-sequential for some `p ∈ ω*`

Let `X` be a countably tight space with at most `𝔠` points. Each pair `(s, x)` of a sequence
`s : ℕ → X` and a point `x` in the closure of its range is witnessed by an ultrafilter `q` on `ℕ`
along which `s` converges to `x`. There are at most `𝔠` such pairs, so all these ultrafilters,
together with one free ultrafilter, are Rudin–Keisler below a single ultrafilter `p`, which is then
free. A set closed under `p`-limits is closed under `q`-limits for every `q` below `p`, hence
contains the closure of each of its countable subsets, hence is closed by countable tightness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0780

open TopologyByExample.SetTheory TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-- An ultrafilter on `ℕ` with a free image is free. -/
theorem isFreeUltrafilter_of_map {p : Ultrafilter ℕ} {f : ℕ → ℕ}
    (h : IsFreeUltrafilter (p.map f)) : IsFreeUltrafilter p := by
  rcases Ultrafilter.le_cofinite_or_eq_pure p with hp | ⟨n, rfl⟩
  · exact hp
  · exfalso
    have hmem : ({f n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) := by
      simp only [mem_cofinite, compl_compl, finite_singleton]
    have := h hmem
    rw [Ultrafilter.map_pure, Ultrafilter.mem_coe, Ultrafilter.mem_pure] at this
    exact this rfl

/-- A free ultrafilter on `ℕ`. -/
theorem exists_isFreeUltrafilter : ∃ q : Ultrafilter ℕ, IsFreeUltrafilter q :=
  ⟨Ultrafilter.of Filter.cofinite, Ultrafilter.of_le _⟩

/-- **`p`-sequentiality from a cardinality bound.** A countably tight space with at most `𝔠`
points is `p`-sequential for some free ultrafilter `p` on `ℕ`. -/
theorem exists_isPSequential_of_mk_le_continuum (X : Type) [TopologicalSpace X]
    [CountablyTightSpace X] (hX : #X ≤ 𝔠) : ∃ p : BetaNatRemainder, IsPSequential p X := by
  classical
  let J : Type := {sx : (ℕ → X) × X // sx.2 ∈ closure (range sx.1)}
  have hneBot : ∀ j : J, (comap j.val.1 (𝓝 j.val.2)).NeBot := fun j ↦
    comap_neBot_iff.2 fun t ht ↦ by
      obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.1 j.property t ht
      exact ⟨n, hy⟩
  obtain ⟨q₀, hq₀⟩ := exists_isFreeUltrafilter
  let q : Option J → Ultrafilter ℕ := fun o ↦ match o with
    | none => q₀
    | some j => @Ultrafilter.of _ (comap j.val.1 (𝓝 j.val.2)) (hneBot j)
  have hJ : #(Option J) ≤ 𝔠 := by
    rw [mk_option]
    have h1 : #J ≤ #((ℕ → X) × X) := mk_subtype_le _
    have h2 : #((ℕ → X) × X) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, mk_pi, prod_const, lift_id, mk_nat, lift_aleph0]
      calc #X ^ ℵ₀ * #X ≤ 𝔠 ^ ℵ₀ * 𝔠 := mul_le_mul' (power_le_power_right hX) hX
        _ = 𝔠 := by rw [continuum_power_aleph0, continuum_mul_self]
    calc #J + 1 ≤ 𝔠 + 𝔠 := add_le_add (h1.trans h2) (one_le_aleph0.trans aleph0_le_continuum)
      _ = 𝔠 := continuum_add_self
  obtain ⟨p, hp⟩ := exists_rudinKeisler_upper_bound hJ q
  obtain ⟨f₀, hf₀⟩ := hp none
  have hpfree : IsFreeUltrafilter p := isFreeUltrafilter_of_map (f := f₀) (by rw [hf₀]; exact hq₀)
  refine ⟨⟨p, hpfree⟩, fun F hF ↦ ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨C, hCF, hCc, hxC⟩ := CountablyTightSpace.out F x hx
  have hCne : C.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    simp only [h, isClosed_empty, IsClosed.closure_eq, mem_empty_iff_false] at hxC
  obtain ⟨s, rfl⟩ := hCc.exists_eq_range hCne
  let j : J := ⟨(s, x), hxC⟩
  obtain ⟨f, hf⟩ := hp (some j)
  have hq : Tendsto s (q (some j) : Filter ℕ) (𝓝 x) :=
    tendsto_iff_comap.2 (@Ultrafilter.of_le _ _ (hneBot j))
  rw [← hf, Ultrafilter.coe_map] at hq
  exact hF (s ∘ f) x (fun n ↦ hCF ⟨f n, rfl⟩) (tendsto_map'_iff.1 hq)

end TopologyByExample.OpenProblems.Solutions.TbeOp0780

end
end _Consolidated_006

-- Source: PolMetric.lean
section _Consolidated_007

/-!
# The minimum-distance condition in Pol's Question 12.1

In Pol's §12, Question 12.1 on page 287 of *Open Problems in Topology*, the displayed condition
uses the minimum of the distances from the base point to the points of the finite set. This
requires the same selected pair to satisfy the inequality for every point of the set. In the
condition of TBE-OP-2460 the comparison distance is instead chosen existentially.

In fact, any metric satisfying the minimum-distance condition has a discrete topology. Around
a point in an infinite metric space, fix a finite set of (n+1) other points. Adding one more
point close enough to the base point makes its distance to the base point smaller than every
distance between distinct points of the enlarged set. In dimension zero the Cantor space is
therefore a counterexample to the printed equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolMetric

/-- The minimum-distance condition forces every point of a metric space to be isolated. -/
theorem discreteTopology_of_min_condition {Y : Type*} [MetricSpace Y] {n : ℕ}
    (h : ∀ (x : Y) (A : Finset Y), x ∉ A → A.card = n + 2 →
      ∃ a ∈ A, ∃ b ∈ A, a ≠ b ∧ ∀ c ∈ A, dist a b ≤ dist x c) :
    DiscreteTopology Y := by
  classical
  rcases finite_or_infinite Y with hfin | hinf
  · exact inferInstance
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨A, hAx, hAcard⟩ := (finite_singleton x).infinite_compl.exists_subset_card_eq (n + 1)
  have hxA : x ∉ A := fun hx ↦ hAx hx (mem_singleton x)
  let T : Finset Y := insert x A
  let I := ↥(T : Set Y) × ↥(T : Set Y)
  let δ (p : I) : ℝ :=
    if p.1.val = p.2.val then 1 else dist p.1.val p.2.val / 3
  let U : Set Y := ⋂ p, Metric.ball x (δ p)
  have ho : IsOpen U := isOpen_iInter_of_finite fun _ ↦ Metric.isOpen_ball
  have hUx : x ∈ U := mem_iInter.mpr fun p ↦ Metric.mem_ball_self (by
    dsimp only [δ]
    split
    · norm_num
    · exact div_pos (dist_pos.mpr (by assumption)) (by norm_num))
  have hgap (z : Y) (hz : z ∈ U) {a b : Y} (ha : a ∈ T) (hb : b ∈ T) (hab : a ≠ b) :
      dist z x < dist a b / 3 := by
    let p : I := (⟨a, ha⟩, ⟨b, hb⟩)
    simpa [δ, p, hab] using Metric.mem_ball.mp (mem_iInter.mp hz p)
  have hT (a : Y) (ha : a ∈ A) : a ∈ T := Finset.mem_insert_of_mem ha
  have hxT : x ∈ T := Finset.mem_insert_self x A
  have heq : U = {x} := by
    refine le_antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr hUx)
    by_contra hzne
    have hzx : z ≠ x := fun he ↦ hzne (mem_singleton_iff.mpr he)
    have hzA : z ∉ A := by
      intro hzA
      have hg := hgap z hz (hT z hzA) hxT hzx
      linarith [dist_nonneg (x := z) (y := x)]
    have hxZ : x ∉ insert z A := by simp only [Finset.mem_insert, hzx.symm, hxA, or_self,
        not_false_eq_true]
    have hcard : (insert z A).card = n + 2 := by rw [Finset.card_insert_of_notMem hzA, hAcard]
    obtain ⟨a, ha, b, hb, hab, hbound⟩ := h x (insert z A) hxZ hcard
    have hd : dist a b ≤ dist z x := by
      rw [dist_comm z x]
      exact hbound z (Finset.mem_insert_self z A)
    rcases Finset.mem_insert.mp ha with hae | ha
    · subst a
      rcases Finset.mem_insert.mp hb with hbe | hb
      · exact hab hbe.symm
      have hsep := hgap z hz hxT (hT b hb) (fun he ↦ hxA (he ▸ hb))
      have htri := dist_triangle x z b
      rw [dist_comm x z] at htri
      linarith [dist_nonneg (x := z) (y := x)]
    · rcases Finset.mem_insert.mp hb with hbe | hb
      · subst b
        have hsep := hgap z hz (hT a ha) hxT (fun he ↦ hxA (he ▸ ha))
        linarith [dist_triangle a z x, dist_nonneg (x := z) (y := x)]
      · have hsep := hgap z hz (hT a ha) (hT b hb) hab
        linarith [dist_nonneg (x := z) (y := x)]
  simpa only [heq] using ho

/-- The Cantor space refutes the characterization in Pol's Question 12.1 at dimension zero. -/
theorem disproved : ¬Opit1GeneralContinuaAlgCp.DeGrootMetricCharacterizationOfDimension := by
  intro h
  have hdim : CoveringDimLe 0 (ℕ → Bool) :=
    TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero
  obtain ⟨Y, _, ⟨e⟩, hY⟩ := (h (ℕ → Bool) 0 inferInstance).mp hdim
  have : DiscreteTopology (ℕ → Bool) := e.discreteTopology_iff.mpr
    (discreteTopology_of_min_condition hY)
  exact PolishSpaces.piNat_not_hasIsolatedPoint
    (X := Bool) ⟨⟨fun _ ↦ false, isOpen_discrete _⟩⟩

end TopologyByExample.OpenProblems.Solutions.PolMetric

end
end _Consolidated_007

-- Source: TbeOp3817/CompactDomain.lean
section _Consolidated_008

/-!
# Continuous function orders on compact core-compact domains

Compactness supplies a uniform numerical bound. Core-compactness supplies a step
function way below a prescribed map and agreeing with it at a prescribed point.

Support for TBE-OP-3817.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3817

variable {X : Type} [TopologicalSpace X]

private theorem way_le {P : Type*} [PartialOrder P] {a b : P} (h : WayBelow a b) : a ≤ b := by
  obtain ⟨d, hd, had⟩ := h {b} (singleton_nonempty b) (directedOn_singleton b)
    b isLUB_singleton le_rfl
  exact (mem_singleton_iff.mp hd) ▸ had

private theorem small_open (hc : IsCoreCompactSpace X) {x : X} {U : Set X} (hU : IsOpen U)
    (hx : x ∈ U) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
    ∀ {I : Type} [Nonempty I] (A : I → Set X), (∀ i, IsOpen (A i)) →
      Directed (· ⊆ ·) A → U ⊆ ⋃ i, A i → ∃ i, V ⊆ A i := by
  classical
  obtain ⟨V, ho, hv, _, hrel⟩ := hc x U hU hx
  refine ⟨V, ho, hv, fun {I} _ A hA hd hcov => ?_⟩
  obtain ⟨E, hE, hVE⟩ := hrel (range A) (forall_mem_range.mpr hA)
    (by simpa only [sUnion_range] using hcov)
  choose i hi using fun W : E => hE W.val W.property
  obtain ⟨k, hk⟩ := hd.finite_le i
  refine ⟨k, fun y hy => ?_⟩
  obtain ⟨W, hW, hyW⟩ := mem_iUnion₂.mp (hVE hy)
  exact hk ⟨W, hW⟩ ((hi ⟨W, hW⟩).symm ▸ hyW)

private def lower (f g : Maps X) : Maps X :=
  ⟨fun x => ⟨min (f.val x).val (g.val x).val⟩, by
    apply continuous_of_sublevel
    intro n
    convert (open_sublevel f n).union (open_sublevel g n) using 1
    ext x
    exact min_le_iff (a := (f.val x).val) (b := (g.val x).val) (c := n)⟩

private theorem lower_way {f g h : Maps X} (hg : WayBelow g f) (hh : WayBelow h f) :
    WayBelow (lower g h) f := by
  intro D hn hd s hs hl
  obtain ⟨a, ha, hga⟩ := hg D hn hd s hs hl
  obtain ⟨b, hb, hhb⟩ := hh D hn hd s hs hl
  obtain ⟨d, hD, hda, hdb⟩ := hd a ha b hb
  refine ⟨d, hD, fun x => ?_⟩
  change (d.val x).val ≤ min (g.val x).val (h.val x).val
  exact le_min ((hga.trans hda) x) ((hhb.trans hdb) x)

private def numConst (n : ℕ) : Maps X := ⟨fun _ => ⟨n⟩, continuous_const⟩

private theorem bounded [CompactSpace X] (f : Maps X) : ∃ n, ∀ x, (f.val x).val ≤ n := by
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover (sublevel f) (open_sublevel f)
    (fun x _ => mem_iUnion.mpr ⟨(f.val x).val, Nat.le_refl _⟩)
    (fun a b => ⟨max a b, fun x h => (show (f.val x).val ≤ a from h).trans (le_max_left _ _),
      fun x h => (show (f.val x).val ≤ b from h).trans (le_max_right _ _)⟩)
  exact ⟨n, fun x => hn (mem_univ x)⟩

private theorem const_way [CompactSpace X] (f : Maps X) {m : ℕ} (hm : ∀ x, (f.val x).val ≤ m) :
    WayBelow (numConst m) f := by
  intro D hn hd s hs hle
  have := hn.coe_sort
  obtain ⟨d, hh⟩ := isCompact_univ.elim_directed_cover (fun d : D => sublevel d.val m)
    (fun d => open_sublevel d.val m) (fun x _ => cover_sublevel hn hs hle m (hm x))
    (directed_sublevel hd m)
  exact ⟨d.val, d.property, fun x => hh (mem_univ x)⟩

private theorem step_way [CompactSpace X] (hc : IsCoreCompactSpace X)
    (f : Maps X) (x : X) : ∃ g : Maps X, WayBelow g f ∧ g.val x = f.val x := by
  classical
  obtain ⟨m, hm⟩ := bounded f
  let k := (f.val x).val
  obtain ⟨V, hV, hxV, hsmall⟩ :=
    small_open hc (open_sublevel f k) (show x ∈ sublevel f k from Nat.le_refl _)
  let g (z : X) : Level := if z ∈ V then ⟨k⟩ else ⟨m⟩
  have hg : Continuous g := by
    apply continuous_of_sublevel
    intro n
    by_cases hmn : m ≤ n
    · have h : {z | (g z).val ≤ n} = univ := eq_univ_of_forall fun z => by
        by_cases hz : z ∈ V <;> simp [g, hz, k, hmn, (hm x).trans hmn]
      rw [h]
      exact isOpen_univ
    by_cases hkn : k ≤ n
    · have h : {z | (g z).val ≤ n} = V := by
        ext z
        by_cases hz : z ∈ V <;> simp [g, hz, hkn, hmn]
      rwa [h]
    · have h : {z | (g z).val ≤ n} = ∅ := by
        ext z
        by_cases hz : z ∈ V <;> simp [g, hz, hkn, hmn]
      rw [h]
      exact isOpen_empty
  refine ⟨⟨g, hg⟩, ?_, by simp only [hxV, ↓reduceIte, g, k]⟩
  intro D hn hd s hs hl
  have := hn.coe_sort
  obtain ⟨a, ha, hma⟩ := const_way f hm D hn hd s hs hl
  obtain ⟨b, hb⟩ := hsmall (fun d : D => sublevel d.val k) (fun d => open_sublevel d.val k)
    (directed_sublevel hd k) (cover_sublevel hn hs hl k)
  obtain ⟨d, hD, hda, hdb⟩ := hd a ha b.val b.property
  refine ⟨d, hD, fun z => ?_⟩
  change (d.val z).val ≤ (g z).val
  by_cases hz : z ∈ V
  · have hbz : (d.val z).val ≤ (b.val.val z).val := hdb z
    simpa [g, hz] using hbz.trans (hb hz)
  · simpa [g, hz] using (show (d.val z).val ≤ m from (hma.trans hda) z)

/-- Compact core-compact domains give continuous function orders into the reverse chain. -/
theorem compact_maps [CompactSpace X] (hc : IsCoreCompactSpace X) : IsContinuousDCPO (Maps X) := by
  refine ⟨fun D hn _ => ?_, fun f => ⟨?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨s, hs, _⟩ := maps_lub hn
    exact ⟨s, hs⟩
  · obtain ⟨m, hm⟩ := bounded f
    exact ⟨_, const_way f hm⟩
  · intro g hg h hh
    exact ⟨lower g h, lower_way hg hh, fun x => min_le_left (g.val x).val (h.val x).val,
      fun x => min_le_right (g.val x).val (h.val x).val⟩
  · exact fun g hg => way_le hg
  · intro h hu x
    obtain ⟨g, hg, he⟩ := step_way hc f x
    exact he ▸ hu hg x

end TopologyByExample.OpenProblems.Solutions.TbeOp3817

end
end _Consolidated_008

-- Source: TbeOp4422/Quotients.lean
section _Consolidated_009

/-!
# Two quotients supplying bounded-order perturbations

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

/-- Each element has an exponent compatible with arbitrarily prescribed prime-torsion roots. -/
def HasLayers (D : Type) [CommGroup D] (p : ℕ) : Prop :=
  ∀ y : D, ∃ k m : ℕ, ¬ p ∣ m ∧ y ^ (p ^ (k + 1) * m) = 1 ∧
    ∀ b : layer D p, ∃ v : D, v ^ p ^ k = b.val

private theorem layers_of_divisible {D : Type} [CommGroup D] {p : ℕ} (hp : p.Prime)
    (ht : ∀ x : D, IsOfFinOrder x) (hs : Surjective (fun x : D ↦ x ^ p)) : HasLayers D p := by
  have hpow (k : ℕ) : Surjective (fun x : D ↦ x ^ p ^ k) := by
    induction k with
    | zero => exact fun y ↦ ⟨y, by simp only [pow_zero, pow_one]⟩
    | succ k ih =>
      intro y
      obtain ⟨a, ha⟩ := ih y
      obtain ⟨b, hb⟩ := hs a
      exact ⟨b, by simp only [pow_succ', pow_mul, hb, ha]⟩
  intro y
  obtain ⟨k, m, hm, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd (ht y).orderOf_pos.ne' p hp.ne_one
  refine ⟨k, m, hm, orderOf_dvd_iff_pow_eq_one.mp ?_, fun b ↦ hpow k b.val⟩
  exact ⟨p, by rw [he, pow_succ]; ring⟩

/-- A large abelian torsion group has a quotient with a large prime layer and the root property. -/
theorem suitable_quotient {G : Type} [CommGroup G] {κ : Cardinal} (hκ : ℵ₀ < κ)
    (ht : ∀ x : G, IsOfFinOrder x) {p : ℕ} (hp : p.Prime) (hs : κ ≤ #(layer G p)) :
    ∃ B : Subgroup G, κ ≤ #(layer (G ⧸ B) p) ∧ HasLayers (G ⧸ B) p := by
  classical
  let P : Subgroup G := (powMonoidHom p).range
  by_cases hP : κ ≤ #(G ⧸ P)
  · have he (y : G ⧸ P) : y ^ p = 1 := by
      obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective P y
      rw [← map_pow]
      exact (QuotientGroup.eq_one_iff _).mpr ⟨g, rfl⟩
    refine ⟨P, hP.trans (mk_le_of_injective (f := fun y : G ⧸ P ↦
      (⟨y, he y⟩ : layer (G ⧸ P) p)) (fun _ _ h ↦ congrArg Subtype.val h)), ?_⟩
    exact fun y ↦ ⟨0, 1, hp.not_dvd_one, by simpa using he y, fun b ↦ ⟨b.val, by simp⟩⟩
  · choose rep hrep using QuotientGroup.mk'_surjective P
    let B := Subgroup.closure (range rep)
    have hB : #B < κ := closure_small hκ ht (mk_range_le.trans_lt (lt_of_not_ge hP))
    let f := QuotientGroup.mk' B
    have tf (y : G ⧸ B) : IsOfFinOrder y := by
      obtain ⟨a, rfl⟩ := QuotientGroup.mk'_surjective B y
      obtain ⟨n, hn, ha⟩ := isOfFinOrder_iff_pow_eq_one.mp (ht a)
      exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, ha, map_one]⟩
    have fs : Surjective (fun y : G ⧸ B ↦ y ^ p) := by
      intro y
      obtain ⟨a, rfl⟩ := QuotientGroup.mk'_surjective B y
      let u := rep ((QuotientGroup.mk' P) a)
      have heu : a / u ∈ P := QuotientGroup.eq_iff_div_mem.mp (hrep _).symm
      obtain ⟨z, hz⟩ := heu
      have hit : f u = 1 := (QuotientGroup.eq_one_iff _).mpr
        (Subgroup.subset_closure (mem_range_self _))
      refine ⟨f z, ?_⟩
      change z ^ p = a / u at hz
      change f z ^ p = f a
      rw [← map_pow, hz, map_div, hit, div_one]
    refine ⟨B, ?_, layers_of_divisible hp tf fs⟩
    let g (a : layer G p) : layer (G ⧸ B) p := ⟨f a.val, by
      change f a.val ^ p = 1
      rw [← map_pow, show a.val ^ p = 1 from a.property, map_one]⟩
    by_contra! hn
    have hh := fiber_bound (layer G p : Set G) g B fun _ _ eq ↦
      QuotientGroup.eq_iff_div_mem.mp (congrArg Subtype.val eq)
    exact (not_lt_of_ge hs) (hh.trans_lt (mul_lt_of_lt hκ.le hn hB))

end TopologyByExample.OpenProblems.Solutions.TbeOp4422

end
end _Consolidated_009

-- Source: DimensionGap/Sum.lean
section _Consolidated_010

/-!
# From a product to a square

A binary sum retains the larger of the two upper bounds on large inductive
dimension. Its square contains the product of its two summands as a closed
subspace. Thus a pair of spaces whose product raises dimension also gives a
single space whose square does so.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Sum

namespace TopologyByExample.OpenProblems.DimensionGap

open Solutions.TbeOp1242

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem largeInductiveDimLe_subsum {n : ℕ} {S : Set (X ⊕ Y)} (hs : IsClosed S)
    (h : LargeInductiveDimLe n (↥(inl ⁻¹' S) ⊕ ↥(inr ⁻¹' S))) :
    LargeInductiveDimLe n S := by
  let f : ↥(inl ⁻¹' S) ⊕ ↥(inr ⁻¹' S) → X ⊕ Y :=
    Sum.elim (inl ∘ Subtype.val) (inr ∘ Subtype.val)
  have hf : IsClosedEmbedding f :=
    (IsClosedEmbedding.inl.comp (hs.preimage continuous_inl).isClosedEmbedding_subtypeVal).sumElim
      (IsClosedEmbedding.inr.comp (hs.preimage continuous_inr).isClosedEmbedding_subtypeVal)
      (Sum.elim_injective.mpr ⟨inl_injective.comp Subtype.val_injective,
        inr_injective.comp Subtype.val_injective, fun _ _ ↦ by simp⟩)
  have he : range f = S := by
    ext z
    constructor
    · rintro ⟨x | y, rfl⟩
      · exact x.property
      · exact y.property
    · cases z with
      | inl x => exact fun hx ↦ ⟨inl ⟨x, hx⟩, rfl⟩
      | inr y => exact fun hy ↦ ⟨inr ⟨y, hy⟩, rfl⟩
  exact he ▸ largeInductiveDimLe_of_homeomorph hf.isEmbedding.toHomeomorph h

/-- Shrink separately on each summand, then take the sum of the two frontiers. -/
theorem largeInductiveDimLe_sum {n : ℕ} (hi : LargeInductiveDimLe n X)
    (hj : LargeInductiveDimLe n Y) : LargeInductiveDimLe n (X ⊕ Y) := by
  induction n generalizing X Y with
  | zero =>
    intro F U hF hU hFU
    obtain ⟨A, ha, hfa, hau, hxa⟩ := hi _ _ (hF.preimage continuous_inl)
      (hU.preimage continuous_inl) (preimage_mono hFU)
    obtain ⟨B, hb, hfb, hbu, hyb⟩ := hj _ _ (hF.preimage continuous_inr)
      (hU.preimage continuous_inr) (preimage_mono hFU)
    have ho := (isOpenMap_inl A ha).union (isOpenMap_inr B hb)
    have hc := (isClosedMap_inl A (isClopen_of_frontier_eq_empty ha hxa).isClosed).union
      (isClosedMap_inr B (isClopen_of_frontier_eq_empty hb hyb).isClosed)
    refine ⟨_, ho, ?_, union_subset (image_subset_iff.mpr hau) (image_subset_iff.mpr hbu),
      (show IsClopen _ from ⟨hc, ho⟩).frontier_eq⟩
    rintro (x | y) h
    · exact Or.inl ⟨x, hfa h, rfl⟩
    · exact Or.inr ⟨y, hfb h, rfl⟩
  | succ n ih =>
    intro F U hF hU hFU
    obtain ⟨A, ha, hfa, hau, hxa⟩ := hi _ _ (hF.preimage continuous_inl)
      (hU.preimage continuous_inl) (preimage_mono hFU)
    obtain ⟨B, hb, hfb, hbu, hyb⟩ := hj _ _ (hF.preimage continuous_inr)
      (hU.preimage continuous_inr) (preimage_mono hFU)
    refine ⟨_, (isOpenMap_inl A ha).union (isOpenMap_inr B hb), ?_,
      union_subset (image_subset_iff.mpr hau) (image_subset_iff.mpr hbu),
      largeInductiveDimLe_subsum isClosed_frontier ?_⟩
    · rintro (x | y) h
      · exact Or.inl ⟨x, hfa h, rfl⟩
      · exact Or.inr ⟨y, hfb h, rfl⟩
    rw [isOpenMap_inl.preimage_frontier_eq_frontier_preimage continuous_inl,
      isOpenMap_inr.preimage_frontier_eq_frontier_preimage continuous_inr]
    have hal : (inl : X → X ⊕ Y) ⁻¹' (inl '' A ∪ inr '' B) = A := by ext; simp only [
        preimage_union, preimage_inl_image_inr, empty_subset, sup_of_le_left, mem_preimage,
        mem_image, inl.injEq, exists_eq_right]
    have hbr : (inr : Y → X ⊕ Y) ⁻¹' (inl '' A ∪ inr '' B) = B := by ext; simp only [
        preimage_union, preimage_inr_image_inl, empty_subset, sup_of_le_right, mem_preimage,
        mem_image, inr.injEq, exists_eq_right]
    rw [hal, hbr]
    exact ih hxa hyb

/-- A product of covering dimension above one gives a counterexample to
Mrówka's square question via the disjoint sum. -/
theorem sum_square [MetrizableSpace X] [MetrizableSpace Y]
    (hx : SmallInductiveDimLe 0 X) (hy : SmallInductiveDimLe 0 Y)
    (hi : LargeInductiveDimLe 1 X) (hj : LargeInductiveDimLe 1 Y)
    (h : ¬ CoveringDimLe 1 (X × Y)) :
    ¬ Opit1GeneralContinuaAlgCp.MrowkaMetricIndZeroSquareLargeInd := by
  intro hs
  have : ZeroDimensionalSpace X := smallInductiveDimLe_zero_iff.mp hx
  have : ZeroDimensionalSpace Y := smallInductiveDimLe_zero_iff.mp hy
  have hd := hs (X ⊕ Y) inferInstance smallInductiveDimLe_zero 1 (largeInductiveDimLe_sum hi hj)
  have he : IsClosedEmbedding (Prod.map (inl : X → X ⊕ Y) (inr : Y → X ⊕ Y)) :=
    IsClosedEmbedding.inl.prodMap IsClosedEmbedding.inr
  exact h (coveringDimLe_of_homeomorph he.isEmbedding.toHomeomorph.symm
    (coveringDimLe_subspace_of_isClosed (coveringDimLe_of_largeInductiveDimLe hd)
      he.isClosed_range))

end TopologyByExample.OpenProblems.DimensionGap

end
end _Consolidated_010

-- Source: TbeOp3817.lean
section _Consolidated_011

/-!
# TBE-OP-3817: compact core-compact test spaces give a larger class of DCPOs

We prove `disproved : ¬ LawsonMisloveCompactCoreCompactSameLDomainClass`, which settles in the
negative the second question of Lawson and Mislove's Problem 532 in *Open Problems in Topology*
(p. 359) as formalized: a DCPO `P` with its Scott topology such that the pointwise-ordered space
`[X → P]` of continuous maps is a continuous DCPO for every compact core-compact space `X` need not
have this property for every core-compact `X`.

The witness is `P = ℕ` with the reversed order (`TbeOp3817.Level`), a DCPO without a least
element, in which every nonempty set has a greatest element. For compact core-compact `X`,
compactness bounds each continuous `f` numerically by some `m`, the constant `m` is way below `f`,
and core-compactness gives step functions way below `f` agreeing with `f` at any given point
(`TbeOp3817.compact_maps`). For the countable discrete space `ℕ`, which is core-compact but not
compact, the constant top map has no map way below it.

The example uses that `P` has no least element: the printed problem asks about arbitrary DCPOs
(the chapter's definition of DCPO does not require a least element), and the formal statement
does too. Only the implication is settled; neither class is characterized here, and for DCPOs
with a least element the question is not addressed.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3817

private theorem discrete_core : IsCoreCompactSpace ℕ := by
  classical
  intro x U _ hx
  refine ⟨{x}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hx, ?_⟩
  intro C _ hcov
  obtain ⟨W, hW, hxW⟩ := hcov hx
  exact ⟨{W}, by simpa using hW, by simpa using hxW⟩

private theorem discrete_not_continuous : ¬ IsContinuousDCPO (Maps ℕ) := by
  intro hc
  let f : Maps ℕ := ⟨fun _ => ⟨0⟩, continuous_const⟩
  obtain ⟨g, hg⟩ := (hc.2 f).1
  let d (k : ℕ) : Maps ℕ :=
    ⟨fun i => ⟨if i < k then 0 else (g.val i).val + 1⟩, continuous_of_discreteTopology⟩
  have hd : Monotone d := by
    intro i j hij x
    change (if x < j then 0 else _) ≤ (if x < i then 0 else _)
    split_ifs <;> omega
  have hub : IsLUB (range d) f := by
    refine ⟨?_, fun h hh x => ?_⟩
    · rintro _ ⟨i, rfl⟩ x
      exact Nat.zero_le _
    · have hl := hh (mem_range_self (x + 1)) x
      simpa [d, f] using hl
  obtain ⟨_, ⟨i, rfl⟩, h⟩ := hg (range d) (range_nonempty _) hd.directed_le.directedOn_range
    f hub le_rfl
  have hi := h i
  change (if i < i then 0 else (g.val i).val + 1) ≤ (g.val i).val at hi
  simp only [lt_self_iff_false, ↓reduceIte, add_le_iff_nonpos_right, nonpos_iff_eq_zero,
      one_ne_zero] at hi

/-- The reverse natural number chain passes all compact core-compact tests, but fails the
countable discrete test in the compact-test implication from Lawson and Mislove's Problem 532. -/
theorem disproved : ¬ LawsonMisloveCompactCoreCompactSameLDomainClass := by
  intro h
  apply discrete_not_continuous
  exact h Level inferInstance level_dcpo level_scott
    (fun _ _ _ hc => compact_maps hc) ℕ discrete_core

end TopologyByExample.OpenProblems.Solutions.TbeOp3817

end
end _Consolidated_011

-- Source: TbeOp4422/Perturb.lean
section _Consolidated_012

/-!
# Perturbing a point of an open set without generating a prescribed element

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

open Filter Topology

private theorem small_square {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    {U : Set G} (hU : IsOpen U) {z : G} (hz : z ∈ U) :
    ∃ V : Set G, IsOpen V ∧ 1 ∈ V ∧ ∀ a ∈ V, ∀ b ∈ V, z * (a / b) ∈ U := by
  have h : Continuous (fun q : G × G ↦ z * (q.1 / q.2)) :=
    continuous_const.mul (continuous_fst.div' continuous_snd)
  obtain ⟨A, B, hA, hB, ha, hb, hsub⟩ := isOpen_prod_iff.mp (hU.preimage h) 1 1 (by simpa)
  exact ⟨A ∩ B, hA.inter hB, ⟨ha, hb⟩, fun a h₁ b h₂ ↦
    hsub (show (a, b) ∈ A ×ˢ B from ⟨h₁.1, h₂.2⟩)⟩

private theorem find_difference {G D : Type} [CommGroup G] [CommGroup D] [TopologicalSpace G]
    (hp : IsPrecompactGroup G) (F : G →* D) (hF : Surjective F) {p k : ℕ} {κ : Cardinal}
    (hc : ℵ₀ < κ.ord.cof) (hs : κ ≤ #(layer D p)) (L : Subgroup D) (hL : #L < κ)
    (hr : ∀ b : layer D p, ∃ v : D, v ^ p ^ k = b.val)
    {V : Set G} (hV : IsOpen V) (h1 : 1 ∈ V) :
    ∃ a ∈ V, ∃ b ∈ V, (F (a / b)) ^ p ^ k ∉ L ∧ (F (a / b)) ^ p ^ (k + 1) = 1 := by
  classical
  choose root hroot using hr
  choose g hg using fun x : layer D p ↦ hF (root x)
  obtain ⟨C, hC⟩ := hp.2 V hV h1
  have cov (x : layer D p) : ∃ c : C, ∃ w ∈ V, c.val * w = g x := by
    obtain ⟨c, hc, hw⟩ := mem_iUnion₂.mp (hC.symm ▸ mem_univ (g x))
    exact ⟨⟨c, hc⟩, hw⟩
  choose c w hw he using cov
  obtain ⟨j, hj⟩ := infinite_pigeonhole_card c κ hs (hc.trans_le (Ordinal.cof_ord_le _)).le
    ((lt_aleph0_of_finite _).trans hc)
  let A := c ⁻¹' {j}
  have hn : Nonempty A := mk_ne_zero_iff.mp (ne_of_gt
    ((aleph0_pos.trans (hc.trans_le (Ordinal.cof_ord_le _))).trans_le hj))
  let base := Classical.choice hn
  obtain ⟨x, hx⟩ : ∃ x : A, x.val.val / base.val.val ∉ L := by
    by_contra! hall
    let f (x : A) : L := ⟨x.val.val / base.val.val, hall x⟩
    have hf : Injective f := fun a b h ↦ Subtype.ext (Subtype.ext (div_left_inj.mp
      (congrArg Subtype.val h)))
    exact (not_lt_of_ge hj) ((mk_le_of_injective hf).trans_lt hL)
  have hc' : c x.val = c base.val := x.property.trans base.property.symm
  have hw' : w x.val / w base.val = g x.val / g base.val := by
    rw [← he, ← he, hc']
    rw [mul_div_mul_left_eq_div]
  refine ⟨w x.val, hw x.val, w base.val, hw base.val, ?_, ?_⟩
  · simpa only [hw', map_div, div_pow, hg, hroot] using hx
  · rw [hw', map_div, pow_succ, pow_mul, div_pow, hg, hg, hroot, hroot, div_pow]
    rw [show x.val.val ^ p = 1 from x.val.property,
      show base.val.val ^ p = 1 from base.val.property, div_one]

private theorem avoid_extension {D : Type} [CommGroup D] {p k m : ℕ} [Fact p.Prime]
    (H L : Subgroup D) (hHL : H ≤ L) {x y v : D} (hx : x ∉ H) (hxL : x ∈ L)
    (hyL : y ∈ L) (hxp : x ^ p = 1) (hm : ¬p ∣ m) (hy : y ^ (p ^ (k + 1) * m) = 1)
    (hv : v ^ p ^ k ∉ L) (hv' : v ^ p ^ (k + 1) = 1) (ht : IsOfFinOrder (y * v)) :
    x ∉ H ⊔ Subgroup.zpowers (y * v) := by
  rintro hit
  obtain ⟨a, ha, b, hb, hab⟩ := Subgroup.mem_sup.mp hit
  obtain ⟨n, rfl⟩ := (Submonoid.mem_powers_iff ..).mp (ht.mem_powers_iff_mem_zpowers.mpr hb)
  let q := QuotientGroup.mk' L
  have hq : orderOf (q v) = p ^ (k + 1) := orderOf_eq_prime_pow (by
    rw [← map_pow]; exact fun eq ↦ hv ((QuotientGroup.eq_one_iff _).mp eq)) (by
    rw [← map_pow, hv', map_one])
  have qone {d : D} (hd : d ∈ L) : q d = 1 := (QuotientGroup.eq_one_iff _).mpr hd
  have he := congrArg q hab
  rw [map_mul, map_pow, map_mul, qone (hHL ha), qone hyL, qone hxL,
    one_mul, one_mul] at he
  obtain ⟨l, hl⟩ : p ^ (k + 1) ∣ n := hq ▸ orderOf_dvd_iff_pow_eq_one.mpr he
  have hvn : v ^ n = 1 := by rw [hl, pow_mul, hv', one_pow]
  have hyn : (y ^ n) ^ m = 1 := by
    rw [← pow_mul, hl, mul_right_comm, pow_mul, hy, one_pow]
  rw [mul_pow, hvn, mul_one] at hab
  let q' := QuotientGroup.mk' H
  have ho : orderOf (q' x) = p := orderOf_eq_prime (by rw [← map_pow, hxp, map_one])
    (fun he ↦ hx ((QuotientGroup.eq_one_iff _).mp he))
  apply hm
  rw [← ho, orderOf_dvd_iff_pow_eq_one, ← hab, map_mul]
  change ((a : D ⧸ H) * q' (y ^ n)) ^ m = 1
  rw [(QuotientGroup.eq_one_iff _).mpr ha, one_mul, ← map_pow, hyn, map_one]

/-- Meet any nonempty open set while keeping the generated quotient subgroup away from x. -/
theorem extend_open {G D : Type} [CommGroup G] [CommGroup D] [TopologicalSpace G]
    (hg : IsPrecompactGroup G) (F : G →* D) (hF : Surjective F) {κ : Cardinal}
    (hc : ℵ₀ < κ.ord.cof) {p : ℕ} [Fact p.Prime] (hs : κ ≤ #(layer D p)) (hl : HasLayers D p)
    (ht : ∀ a : D, IsOfFinOrder a) (H : Subgroup D) (hH : #H < κ) {x : D}
    (hx : x ∉ H) (hxp : x ^ p = 1) {U : Set G} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ a ∈ U, x ∉ H ⊔ Subgroup.zpowers (F a) := by
  let : IsTopologicalGroup G := hg.1
  obtain ⟨z, hz⟩ := hne
  obtain ⟨V, hv, h1, hV⟩ := small_square hu hz
  obtain ⟨k, m, hm, hy, hr⟩ := hl (F z)
  let L := Subgroup.closure (insert x (insert (F z) (H : Set D)))
  have hκ := hc.trans_le (Ordinal.cof_ord_le _)
  have addOne {c : Cardinal} (h : c < κ) := add_lt_of_lt hκ.le h (one_lt_aleph0.trans hκ)
  have hL : #L < κ := closure_small hκ ht
    (mk_insert_le.trans_lt (addOne (mk_insert_le.trans_lt (addOne hH))))
  obtain ⟨a, ha, b, hb, hn, he⟩ := find_difference hg F hF hc hs L hL hr hv h1
  refine ⟨z * (a / b), hV _ ha _ hb, ?_⟩
  rw [map_mul]
  exact avoid_extension H L (fun u hu ↦ Subgroup.subset_closure (by simp [hu])) hx
    (Subgroup.subset_closure (by simp)) (Subgroup.subset_closure (by simp)) hxp hm hy hn he (ht _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4422

end
end _Consolidated_012

-- Source: TbeOp2829.lean
section _Consolidated_013

/-!
# Free countably compact abelian groups

We answer both existence questions in W. W. Comfort, *Problems on Topological
Groups and Other Homogeneous Spaces*, in *Open Problems in Topology* (1990),
Question 1B.8, p. 325.

Take an infinite torsion-free countably compact Hausdorff abelian group H without
nontrivial convergent sequences. The formal construction of Fraga and Rodrigues
(arXiv:2608.17317) supplies H. We use the independent family in H from the
formalization of Tomita's construction (Topology Appl. 259 (2019), Theorem 10)
in `TbeOp0051.Refinement`. Its generators include many cluster points of every
injective sequence in their span. Thus the span remains countably compact after
deleting any one generator.

A constant map to a fixed generator extends into each of the subgroups retaining
that generator. Uniqueness in H forces the extension to take values in their
intersection, the cyclic subgroup on that generator. For a nonempty source the
image is infinite, contradicting the cardinal bound for infinite countably compact
subspaces of H.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2829

open Opit1GeneralContinuaAlgCp Tomita

section

variable {H : Type} [AddCommGroup H] [TopologicalSpace H] [IsTopologicalAddGroup H]
  [T2Space H] [CountablyCompactSpace H] [Infinite H]
  (hconv : ∀ (s : ℕ → H) (x : H), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
  (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)

/-- Removing fewer than continuum many generators still leaves a countably compact span. -/
private theorem countablyCompact_span (I : Set Idx) (hI : #(Iᶜ : Set Idx) < 𝔠) :
    CountablyCompactSpace ((supported I).map (iota hconv htf).toAddMonoidHom) := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr ?_
  intro B hB hinf
  let u := hinf.natEmbedding B
  have hpre (n : ℕ) : ∃ v : Free, v ∈ supported I ∧ iota hconv htf v = (u n).val :=
    AddSubgroup.mem_map.mp (hB (u n).property)
  choose v _ hv using hpre
  have hv' : Function.Injective v := fun i j e =>
    u.injective (Subtype.ext (by rw [← hv i, ← hv j, e]))
  obtain ⟨ρ, hρ, he⟩ := exists_task_eq ⟨v, hv'⟩
    ((Cardinal.mk_preimage_of_injective genIdx Iᶜ genIdx_injective).trans_lt hI)
  refine ⟨gen hconv htf (genIdx ρ), AddSubgroup.mem_map.mpr ?_, accPt_iff_nhds.mpr ?_⟩
  · refine ⟨Finsupp.single (genIdx ρ) 1, mem_supported.mpr ?_, ?_⟩
    · intro t ht
      rw [Finset.mem_singleton.mp (Finsupp.support_single_subset ht)]
      exact not_not.mp hρ
    · change iota hconv htf _ = _
      simp only [iota, Finsupp.linearCombination_single, one_smul]
  · intro U hU
    have hmem := mapClusterPt_iff_frequently.mp (mapClusterPt_task hconv htf he) U hU
    have hne := ((iota_injective hconv htf).comp hv').tendsto_cofinite.eventually
      (eventually_cofinite_ne (gen hconv htf (genIdx ρ)))
    rw [Nat.cofinite_eq_atTop] at hne
    obtain ⟨n, hn, hneq⟩ := (hmem.and_eventually hne).exists
    exact ⟨iota hconv htf (v n), ⟨hn, hv n ▸ (u n).property⟩, hneq⟩

/-- The only elements in every span retaining the chosen index are supported there. -/
private theorem mem_singleton_span (b : Idx) (y : H)
    (hy : ∀ I : Set Idx, #(Iᶜ : Set Idx) < 𝔠 → b ∈ I →
      y ∈ (supported I).map (iota hconv htf).toAddMonoidHom) :
    y ∈ (supported {b}).map (iota hconv htf).toAddMonoidHom := by
  obtain ⟨v, _, rfl⟩ := AddSubgroup.mem_map.mp
    (hy univ (by simp only [compl_univ, Cardinal.mk_eq_zero, Cardinal.continuum_pos]) (mem_univ _))
  refine AddSubgroup.mem_map.mpr ⟨v, mem_supported.mpr ?_, rfl⟩
  intro t ht
  by_contra htb
  have hsmall : #(({t}ᶜ)ᶜ : Set Idx) < 𝔠 := by
    rw [compl_compl, Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  obtain ⟨w, hw, he⟩ := AddSubgroup.mem_map.mp
    (hy {t}ᶜ hsmall (show b ≠ t from Ne.symm htb))
  have : w = v := iota_injective hconv htf he
  subst w
  exact mem_supported.mp hw ht rfl

include hconv htf in
/-- A free group over a nonempty space would map onto an infinite cyclic subgroup of H. -/
private theorem no_free (X : Type) [TopologicalSpace X] [Nonempty X]
    {G : Type} [CommGroup G] [TopologicalSpace G] (i : X → G) (hi : IsFreeCCAGOver X G i) :
    False := by
  obtain ⟨_, _, hG, _, hfree⟩ := hi
  let b : Idx := badIdx (0, 0)
  let a := gen hconv htf b
  obtain ⟨f, ⟨hf, hfi⟩, hu⟩ := hfree (Multiplicative H) inferInstance
    (inferInstanceAs (T2Space H))
    (inferInstanceAs (CountablyCompactSpace H)) (fun _ => Multiplicative.ofAdd a) continuous_const
  let R := range (Multiplicative.toAdd ∘ f)
  have hrange : R ⊆ (supported {b}).map (iota hconv htf).toAddMonoidHom := by
    rintro _ ⟨g, rfl⟩
    apply mem_singleton_span hconv htf
    intro I hI hb
    let S := (supported I).map (iota hconv htf).toAddMonoidHom
    have ha : a ∈ S := by
      refine AddSubgroup.mem_map.mpr ⟨Finsupp.single b 1, mem_supported.mpr ?_, ?_⟩
      · intro t ht
        rwa [Finset.mem_singleton.mp (Finsupp.support_single_subset ht)]
      · change iota hconv htf _ = a
        simp only [iota, Finsupp.linearCombination_single, one_smul, a]
    obtain ⟨ψ, ⟨hψ, hψi⟩, _⟩ := hfree (Multiplicative S) inferInstance
      (inferInstanceAs (T2Space S))
      (countablyCompact_span hconv htf I hI) (fun _ => Multiplicative.ofAdd ⟨a, ha⟩)
      continuous_const
    let j : Multiplicative S →* Multiplicative H :=
      AddMonoidHom.toMultiplicative S.subtype
    have hj : Continuous j := continuous_ofAdd.comp (continuous_subtypeVal.comp continuous_toAdd)
    have he : j.comp ψ = f := hu _ ⟨hj.comp hψ, fun x => by
      rw [MonoidHom.comp_apply, hψi]
      rfl⟩
    change (f g).toAdd ∈ S
    rw [← he]
    exact (ψ g).toAdd.property
  have hsmall : #R < 𝔠 := by
    refine (Cardinal.mk_le_mk_of_subset hrange).trans_lt ?_
    rw [AddSubgroup.coe_map]
    apply Cardinal.mk_image_le.trans_lt
    apply mk_supported_lt
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  have hcc : CountablyCompactSpace R := by
    apply isCountablyCompact_iff_countablyCompactSpace.mp
    rw [show R = (Multiplicative.toAdd ∘ f) '' univ from image_univ.symm]
    exact (isCountablyCompact_univ_iff.mpr hG).image (continuous_toAdd.comp hf)
  have hseq (s : ℕ → R) (x : R) (hs : Tendsto s atTop (𝓝 x)) :
      ∀ᶠ n in atTop, s n = x :=
    (hconv _ _ (tendsto_subtype_rng.mp hs)).mono fun _ h => Subtype.ext h
  obtain ⟨x⟩ := ‹Nonempty X›
  let u : ℕ → R := fun n => ⟨(f (i x ^ n)).toAdd, mem_range_self (f := Multiplicative.toAdd ∘ f) _⟩
  have hinj : Function.Injective u := by
    intro m n he
    have hval : (f (i x ^ m)).toAdd = (f (i x ^ n)).toAdd := congrArg Subtype.val he
    rw [map_pow f, map_pow f, hfi] at hval
    have hmul : (m : ℤ) • a = (n : ℤ) • a := by
      simpa only [natCast_zsmul] using (show m • a = n • a from hval)
    have hsing : (Finsupp.single b (m : ℤ) : Free) = Finsupp.single b (n : ℤ) := by
      apply iota_injective hconv htf
      simpa only [iota, Finsupp.linearCombination_single] using hmul
    simpa only [Finsupp.single_eq_same, Nat.cast_inj] using congrArg (fun v : Free => v b) hsing
  exact (continuum_le_mk_clusterPts hseq hinj).not_gt
    ((Cardinal.mk_subtype_le _).trans_lt hsmall)

end

open Wallace.TriangularPreprocess in
/-- No nonempty Tychonoff space admits a free (CCAG, CCAG)-group (TBE-OP-2829). -/
theorem not_freeSomeSpace : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupSomeSpace := by
  rintro ⟨X, _, _, _, G, _, _, i, hi⟩
  obtain ⟨t, _, _, _, _, _, _, _, hconv⟩ :=
    Wallace.continuumFreeAbelianGroup_mainTheorem_explicit
  let _ : TopologicalSpace ContinuumFreeGroup := t
  have := continuumIndex_infinite
  refine no_free hconv ?_ X i hi
  intro n v w hn he
  ext j
  have h := congrArg (fun z : ContinuumFreeGroup => z j) he
  simp only [Finsupp.smul_apply, smul_eq_mul] at h
  exact mul_left_cancel₀ hn h

/-- The universal assertion also fails, already for a singleton (TBE-OP-3261). -/
theorem not_freeAllSpaces : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupAllSpaces := by
  intro h
  exact not_freeSomeSpace ⟨Unit, inferInstance, inferInstance, inferInstance,
    h Unit inferInstance inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2829

end
end _Consolidated_013

-- Source: TbeOp0172/Solenoid.lean
section _Consolidated_014

/-!
# Lifting a circle map relative to a coordinate

Suppose a map to the circle admits a path over the standard real parameter.
Let another circle map have small oscillation along each fiber. Lift the second
map on the path, then correct the lift by the small angle comparing the given
point with the corresponding point of the path. At the two ends of the period
the corrected lifts differ by the same integral number of turns on every fiber
point. Subtracting the corresponding multiple of the parameter gives a lift
relative to that power of the first map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real

namespace Solenoid

/-- A short arc of the unit circle about the identity. -/
def short : Set Circle :=
  {z | (z : ℂ) ∈ Complex.slitPlane ∧ Complex.arg z ∈ Ioo (-(π / 4)) (π / 4)}

theorem open_short : IsOpen short :=
  (Complex.continuousOn_arg.isOpen_inter_preimage Complex.isOpen_slitPlane isOpen_Ioo).preimage
    continuous_subtypeVal

theorem one_mem_short : (1 : Circle) ∈ short := by
  have hp : 0 < π / 4 := by positivity
  simp only [short, mem_Ioo, mem_ofPred_eq, Circle.coe_one, Complex.one_mem_slitPlane,
      Complex.arg_one, Left.neg_neg_iff, hp, and_self]

theorem at_ends : Circle.exp (-π) = Circle.exp π := by
  convert Circle.exp_sub_two_pi π using 2
  ring

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Continuity descends from a closed interval of angles when the two ends agree. -/
theorem continuous_arg_section (j : X → Circle) (hj : Continuous j) (A : X → ℝ → ℝ)
    (ha : ∀ x t, Circle.exp t = j x → ContinuousAt (uncurry A) (x, t))
    (hends : ∀ x, j x = Circle.exp π → A x (-π) = A x π) :
    Continuous (fun x ↦ A x (Complex.arg (j x))) := by
  let K : Set (X × ℝ) := (Set.univ ×ˢ Icc (-π) π) ∩ {p | Circle.exp p.2 = j p.1}
  have hc : IsCompact K := (isCompact_univ.prod isCompact_Icc).inter_right
    (isClosed_eq (Circle.exp.continuous.comp continuous_snd) (hj.comp continuous_fst))
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let q (p : K) := p.val.1
  have hq : Continuous q := continuous_fst.comp continuous_subtypeVal
  have hs : Surjective q := by
    intro x
    exact ⟨⟨(x, Complex.arg (j x)), ⟨mem_univ _, (Complex.neg_pi_lt_arg _).le,
      Complex.arg_le_pi _⟩, Circle.exp_arg _⟩, rfl⟩
  have he (x : X) (t : ℝ) (ht : t ∈ Icc (-π) π) (hx : Circle.exp t = j x) :
      A x (Complex.arg (j x)) = A x t := by
    have hi := Circle.exp_injOn_Ioc (a := -π) (b := π) (by linarith)
    have harg : Complex.arg (j x) ∈ Ioc (-π) π :=
      ⟨Complex.neg_pi_lt_arg _, Complex.arg_le_pi _⟩
    rcases ht.1.eq_or_lt with h | h
    · subst t
      have he' := hx.symm.trans at_ends
      have hπ : π ∈ Ioc (-π) π := ⟨by linarith [pi_pos], le_rfl⟩
      rw [hi harg hπ ((Circle.exp_arg _).trans he'), hends x he']
    · rw [hi harg ⟨h, ht.2⟩ ((Circle.exp_arg _).trans hx.symm)]
  apply (hq.isClosedMap.isQuotientMap hq hs).continuous_iff.mpr
  rw [show (fun x ↦ A x (Complex.arg (j x))) ∘ q = uncurry A ∘ Subtype.val from
    funext fun p ↦ he _ _ p.property.1.2 p.property.2]
  exact continuous_iff_continuousAt.mpr fun p ↦
    (ha _ _ p.property.2).comp (f := (Subtype.val : K → X × ℝ)) continuous_subtypeVal.continuousAt

/-- A circle map of small oscillation on fibers equals a power of the base coordinate
times the exponential of a continuous real function. -/
theorem degree (j : X → Circle) (hj : Continuous j)
    (s : ℝ → X) (hs : Continuous s) (hjs : ∀ t, j (s t) = Circle.exp t)
    (f : X → Circle) (hf : Continuous f)
    (hsmall : ∀ x y, j x = j y → f x / f y ∈ short) :
    ∃ (k : ℤ) (F : X → ℝ), Continuous F ∧ ∀ x, Circle.exp (F x) = f x / j x ^ k := by
  let path : C(ℝ, Circle) := ⟨f ∘ s, hf.comp hs⟩
  obtain ⟨L, ⟨-, hl⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    path 0 _ (Circle.exp_arg _)
  have he (t : ℝ) : Circle.exp (L t) = f (s t) := congrFun hl t
  let d (x : X) (t : ℝ) := Complex.arg (f x / f (s t) : Circle)
  have hd (x : X) (t : ℝ) : Circle.exp (d x t) = f x / f (s t) := Circle.exp_arg _
  let e := d (s π) (-π)
  have hk : Circle.exp (L π - L (-π) - e) = 1 := by
    simp only [e, Circle.exp_sub, he, hd, div_self']
  obtain ⟨k, hk⟩ := Circle.exp_eq_one.mp hk
  have hends (x : X) (hx : j x = Circle.exp π) : d x (-π) = d x π + e := by
    have h₁ : d x (-π) ∈ Ioo (-(π / 4)) (π / 4) :=
      (hsmall x (s (-π)) (by rw [hx, hjs, at_ends])).2
    have h₂ : d x π ∈ Ioo (-(π / 4)) (π / 4) := (hsmall x (s π) (by rw [hx, hjs])).2
    have h₃ : e ∈ Ioo (-(π / 4)) (π / 4) := (hsmall (s π) (s (-π)) (by rw [hjs, hjs, at_ends])).2
    apply Circle.exp_injOn_Icc (a := -(π / 2)) (b := π / 2) (by linarith [pi_pos])
    · exact ⟨by linarith [h₁.1, pi_pos], by linarith [h₁.2, pi_pos]⟩
    · exact ⟨by linarith [h₂.1, h₃.1], by linarith [h₂.2, h₃.2]⟩
    · rw [Circle.exp_add, hd, hd, show Circle.exp e = _ from hd _ _, div_mul_div_cancel]
  let A (x : X) (t : ℝ) := L t + d x t - k • t
  refine ⟨k, _, continuous_arg_section j hj A ?_ ?_, ?_⟩
  · intro x t h
    let w (p : X × ℝ) := f p.1 / f (s p.2)
    have hw : Continuous w :=
      (hf.comp continuous_fst).div' (hf.comp (hs.comp continuous_snd))
    have hsl : (w (x, t) : ℂ) ∈ Complex.slitPlane :=
      (hsmall x (s t) (by rw [hjs, h])).1
    have hdc : ContinuousAt (uncurry d) (x, t) :=
      (Complex.continuousAt_arg hsl).comp (f := fun p ↦ (w p : ℂ))
        (continuous_subtypeVal.comp hw).continuousAt
    exact ((L.continuous.comp continuous_snd).continuousAt.add hdc).sub
      (continuous_snd.const_smul k).continuousAt
  · intro x hx
    simp only [A, hends x hx, zsmul_eq_mul]
    linarith
  · intro x
    simp only [A, Circle.exp_sub, Circle.exp_add, Circle.exp_zsmul, he, hd, Circle.exp_arg]
    rw [mul_comm, div_mul_cancel]

end Solenoid

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_014

-- Source: TbeOp4422/Dense.lean
section _Consolidated_015

/-!
# Choosing a proper subgroup meeting every basic open set

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

open Ordinal Topology

private theorem bounded_word {I D : Type} [LinearOrder I] [CommGroup D] (f : I → D)
    {S : Set I} {w : D} (hw : w ∈ Subgroup.closure (f '' S)) :
    w = 1 ∨ ∃ i ∈ S, w ∈ Subgroup.closure (f '' Iic i) := by
  induction hw using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨i, hi, rfl⟩ := hg
    exact Or.inr ⟨i, hi, Subgroup.subset_closure ⟨i, le_rfl, rfl⟩⟩
  | one => exact Or.inl rfl
  | mul a b _ _ ha hb =>
    rcases ha with rfl | ⟨i, hi, hai⟩
    · simpa only [one_mul] using hb
    rcases hb with rfl | ⟨j, hj, hbj⟩
    · simpa only [mul_one] using Or.inr ⟨i, hi, hai⟩
    rcases le_total i j with h | h
    · exact Or.inr ⟨j, hj, Subgroup.mul_mem _ (Subgroup.closure_mono
        (image_mono (Iic_subset_Iic.mpr h)) hai) hbj⟩
    · exact Or.inr ⟨i, hi, Subgroup.mul_mem _ hai (Subgroup.closure_mono
        (image_mono (Iic_subset_Iic.mpr h)) hbj)⟩
  | inv a _ ha =>
    rcases ha with rfl | ⟨i, hi, hai⟩
    · simp only [inv_one, one_mem, and_true, true_or]
    · exact Or.inr ⟨i, hi, Subgroup.inv_mem _ hai⟩

private theorem choose_dense {I G D : Type} [LinearOrder I] [WellFoundedLT I]
    [CommGroup G] [CommGroup D] (F : G →* D) (U : I → Set G)
    (hne : ∀ i, (U i).Nonempty) (x : D) (hx : x ≠ 1)
    (step : ∀ (i : I) (v : Iio i → G), x ∉ Subgroup.closure (range (F ∘ v)) →
      ∃ g ∈ U i, x ∉ Subgroup.closure (range (F ∘ v)) ⊔ Subgroup.zpowers (F g)) :
    ∃ g : I → G, (∀ i, g i ∈ U i) ∧ x ∉ Subgroup.closure (range (F ∘ g)) := by
  classical
  have choice (i : I) (v : Iio i → G) : ∃ g ∈ U i, x ∉ Subgroup.closure (range (F ∘ v)) →
      x ∉ Subgroup.closure (range (F ∘ v)) ⊔ Subgroup.zpowers (F g) := by
    by_cases h : x ∈ Subgroup.closure (range (F ∘ v))
    · obtain ⟨g, hg⟩ := hne i
      exact ⟨g, hg, fun hh ↦ (hh h).elim⟩
    · obtain ⟨g, hg, hh⟩ := step i v h
      exact ⟨g, hg, fun _ ↦ hh⟩
  choose select hmem hs using choice
  let g : I → G := wellFounded_lt.fix fun i prev ↦ select i (fun j ↦ prev _ j.property)
  have rule (i : I) : g i = select i (fun j ↦ g j.val) := WellFounded.fix_eq ..
  refine ⟨g, fun i ↦ by rw [rule]; exact hmem .., ?_⟩
  have prefix_free (i : I) : x ∉ Subgroup.closure ((F ∘ g) '' Iic i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      let v : Iio i → G := fun j ↦ g j.val
      have before : x ∉ Subgroup.closure (range (F ∘ v)) := by
        intro hit
        change x ∈ Subgroup.closure (range fun j : Iio i ↦ (F ∘ g) j.val) at hit
        rw [← image_eq_range] at hit
        rcases bounded_word _ hit with h | ⟨j, hj, h⟩
        · exact hx h
        · exact ih j hj h
      have good := hs i v before
      have he : select i v = g i := (rule i).symm
      rw [he] at good
      intro hit
      apply good
      refine ((Subgroup.closure_le _).mpr ?_ : Subgroup.closure ((F ∘ g) '' Iic i) ≤
        Subgroup.closure (range (F ∘ v)) ⊔ Subgroup.zpowers (F (g i))) hit
      rintro _ ⟨j, hj, rfl⟩
      rcases lt_or_eq_of_le hj with h | rfl
      · exact Subgroup.mem_sup_left (Subgroup.subset_closure ⟨⟨j, h⟩, rfl⟩)
      · exact Subgroup.mem_sup_right (Subgroup.mem_zpowers _)
  intro hit
  rw [← image_univ] at hit
  rcases bounded_word _ hit with h | ⟨i, _, h⟩
  · exact hx h
  · exact prefix_free i h

/-- A precompact torsion abelian group at a cardinal of uncountable cofinality has a proper
dense subgroup whenever its weight is at most its cardinality. -/
theorem proper_dense {G : Type} [CommGroup G] [TopologicalSpace G] {κ : Cardinal}
    (hg : IsPrecompactGroup G) (hc : ℵ₀ < κ.ord.cof) (ht : ∀ g : G, IsOfFinOrder g)
    (hsize : #G = κ) (hw : topWeight G ≤ κ) :
    ∃ H : Subgroup G, Dense (H : Set G) ∧ (H : Set G) ≠ Set.univ := by
  classical
  have hκ := hc.trans_le (cof_ord_le _)
  obtain ⟨p, hp, hs⟩ := large_prime hsize hc ht
  let : Fact p.Prime := ⟨hp⟩
  obtain ⟨B, hB, hl⟩ := suitable_quotient hκ ht hp hs
  let F := QuotientGroup.mk' B
  have sur : Surjective F := QuotientGroup.mk'_surjective B
  have tf (y : G ⧸ B) : IsOfFinOrder y := by
    obtain ⟨z, rfl⟩ := sur y
    obtain ⟨n, hn, hz⟩ := isOfFinOrder_iff_pow_eq_one.mp (ht z)
    exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, hz, map_one]⟩
  have : Nontrivial (layer (G ⧸ B) p) := one_lt_iff_nontrivial.mp
    ((one_lt_aleph0.trans hκ).trans_le hB)
  obtain ⟨x, hx⟩ := exists_ne (1 : layer (G ⧸ B) p)
  have hne : x.val ≠ 1 := fun hh ↦ hx (Subtype.ext hh)
  obtain ⟨β, hβ, hβw⟩ := TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight G
  let I := {u : β // u.val.Nonempty}
  let U (i : I) := i.val.val
  have hi : #I ≤ κ := (mk_le_of_injective Subtype.val_injective).trans (hβw.le.trans hw)
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  obtain ⟨g, hgU, hskip⟩ := choose_dense F U (fun i ↦ i.property) x.val hne (fun i v h ↦
    extend_open hg F sur hc hB hl tf _ (closure_small hκ tf (mk_range_le.trans_lt
      ((mk_Iio_lt i hord).trans_le hi))) h x.property (hβ.isOpen i.val.property) i.property)
  let H := (Subgroup.closure (range (F ∘ g))).comap F
  refine ⟨H, hβ.dense_iff.mpr ?_, ?_⟩
  · intro u hu hne'
    let i : I := ⟨⟨u, hu⟩, hne'⟩
    exact ⟨g i, hgU i, Subgroup.subset_closure ⟨i, rfl⟩⟩
  · intro hall
    obtain ⟨z, hz⟩ := sur x.val
    apply hskip
    rw [← hz]
    exact (show z ∈ (H : Set G) by rw [hall]; exact mem_univ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp4422

end
end _Consolidated_015

-- Source: TbeOp0172/Relation.lean
section _Consolidated_016

/-!
# An integral relation for any two circle maps on a solenoid

A suitably late common coordinate has small oscillation on fibers for both maps.
The coordinate is covered by a real path winding through the solenoid, so each
map agrees modulo a continuous real angle with an integral power of this same
coordinate. Eliminating the two powers gives the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit1GeneralContinuaAlgCp

namespace Solenoid

variable (m : ℕ → ℕ)

/-- The power equations cut out a compact subset of a product of circles. -/
theorem compactSpace : CompactSpace (SolenoidSpace m) := by
  apply (isCompact_iff_compactSpace (s := {x : ℕ → Circle | ∀ k, x (k + 1) ^ m k = x k})).mp
  apply IsClosed.isCompact
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq
    ((continuous_apply (n + 1)).pow (m n)) (continuous_apply n)

/-- A coordinate shared by two circle maps for the small oscillation bound. -/
theorem common_stage (f g : SolenoidSpace m → Circle) (hf : Continuous f) (hg : Continuous g) :
    ∃ n : ℕ, ∀ x y : SolenoidSpace m, x.val n = y.val n →
      f x / f y ∈ short ∧ g x / g y ∈ short := by
  have := compactSpace m
  let A (n : ℕ) := {p : SolenoidSpace m × SolenoidSpace m | p.1.val n = p.2.val n}
  have hc (n : ℕ) : IsClosed (A n) := isClosed_eq
    ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_fst))
    ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_snd))
  have hd (n : ℕ) : A (n + 1) ⊆ A n := by
    rintro ⟨x, y⟩ h
    exact (x.property n).symm.trans
      ((congrArg (fun z : Circle ↦ z ^ m n) h).trans (y.property n))
  let U := {p : SolenoidSpace m × SolenoidSpace m |
    f p.1 / f p.2 ∈ short ∧ g p.1 / g p.2 ∈ short}
  have hu : IsOpen U :=
    (open_short.preimage ((hf.comp continuous_fst).div' (hf.comp continuous_snd))).inter
      (open_short.preimage ((hg.comp continuous_fst).div' (hg.comp continuous_snd)))
  have hi (p : SolenoidSpace m × SolenoidSpace m) (h : ∀ n, p ∈ A n) : p ∈ U := by
    have he : p.1 = p.2 := Subtype.ext (funext h)
    simp only [mem_ofPred_eq, he, div_self', one_mem_short, and_self, U]
  obtain ⟨n, -, hn⟩ := GraphSeq.closed_stage A hc hd hu hi 0
  exact ⟨n, fun x y ↦ @hn (x, y)⟩

/-- A continuous real path winding with speed one in the prescribed coordinate. -/
theorem exists_winding (hm : ∀ k, 2 ≤ m k) (n : ℕ) :
    ∃ s : ℝ → SolenoidSpace m, Continuous s ∧ ∀ t, (s t).val n = Circle.exp t := by
  let d (k : ℕ) := ∏ i ∈ Finset.range k, (m i : ℝ)
  have hp (i : ℕ) : 0 < (m i : ℝ) := by exact_mod_cast lt_of_lt_of_le (by decide) (hm i)
  have hd (i : ℕ) : 0 < d i := Finset.prod_pos fun j _ ↦ hp j
  let s (t : ℝ) (k : ℕ) := Circle.exp (t * d n / d k)
  have he (t : ℝ) (k : ℕ) : s t (k + 1) ^ m k = s t k := by
    have h : d (k + 1) = d k * m k := Finset.prod_range_succ _ _
    simp only [s, ← Circle.exp_nsmul, nsmul_eq_mul, h]
    congr 1
    field_simp [(hp k).ne', (hd k).ne']
  refine ⟨fun t ↦ ⟨s t, he t⟩, ?_, ?_⟩
  · exact (continuous_pi fun k ↦ Circle.exp.continuous.comp
      ((continuous_id.mul continuous_const).div_const _)).subtype_mk he
  · intro t
    change s t n = _
    simp only [isUnit_iff_ne_zero, ne_eq, (hd n).ne', not_false_eq_true,
        IsUnit.mul_div_cancel_right, s]

/-- Any two maps of a solenoid to the circle have an integral relation modulo
functions with real angles. -/
theorem relation (hm : ∀ k, 2 ≤ m k) (f g : SolenoidSpace m → Circle)
    (hf : Continuous f) (hg : Continuous g) :
    ∃ (a b : ℤ) (F : SolenoidSpace m → ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ Continuous F ∧
      ∀ x, Circle.exp (F x) = f x ^ a * g x ^ b := by
  have := compactSpace m
  obtain ⟨n, hn⟩ := common_stage m f g hf hg
  obtain ⟨s, hs, he⟩ := exists_winding m hm n
  let j := fun x : SolenoidSpace m ↦ x.val n
  have hj : Continuous j := (continuous_apply n).comp continuous_subtypeVal
  obtain ⟨a, u, hu, hu'⟩ := degree j hj s hs he f hf fun x y h ↦ (hn x y h).1
  obtain ⟨b, v, hv, hv'⟩ := degree j hj s hs he g hg fun x y h ↦ (hn x y h).2
  by_cases ha : a = 0
  · exact ⟨1, 0, u, Or.inl one_ne_zero, hu, fun x ↦ by simp [hu', ha]⟩
  refine ⟨b, -a, fun x ↦ b • u x + -a • v x, Or.inr (neg_ne_zero.mpr ha),
    (hu.const_smul b).add (hv.const_smul (-a)), ?_⟩
  intro x
  simp only [Circle.exp_add, Circle.exp_zsmul, hu', hv', div_zpow, ← zpow_mul]
  rw [mul_neg, mul_comm b a, zpow_neg, zpow_neg, div_mul_div_comm, mul_inv_cancel, div_one]

end Solenoid

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_016

-- Source: TbeOp4422.lean
section _Consolidated_017

/-!
# TBE-OP-4422: no such group at `ℶ_{ω₁}`

We prove `disproved :
¬ Opit1GeneralContinuaAlgCp.ComfortPrecompactAbelianTorsionNoProperDenseSubgroupTwoLtAlpha`.
The catalogue statement asks for such a group at every uncountable limit cardinal `α`; it fails
at `α = ℶ_{ω₁}`, a strong limit cardinal of uncountable cofinality with `2^{<α} = α`. This
settles only the universal reading of Comfort's Question 2A.1(b) in *Open Problems in Topology*
(1990), which asks for which `α` such groups exist; Comfort and van Mill construct them when
`α` is a strong limit cardinal of countable cofinality.

The key result is `proper_dense`: a precompact abelian torsion group `G` with `|G| = κ`,
`cf κ > ω` and weight at most `κ` has a proper dense subgroup. Some `G[p]`, `p` prime, has size
`κ`; passing to `G / pG` or to a `p`-divisible quotient by a small subgroup, fix an element `x` of
order `p` in the quotient. Along an enumeration of a base of size at most `κ` we choose one point
in each basic open set so that the subgroup generated by the images never contains `x`; at each
step precompactness lets us perturb a chosen point within its open set by an element of bounded
order whose `p^k`-th power avoids a given subgroup of size `< κ`. No published source recording
this answer was found; the argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

private theorem powers_sup {κ : Cardinal.{0}} (h : IsStrongLimit κ) :
    sSup {μ : Cardinal | ∃ ν < κ, μ = 2 ^ ν} = κ := by
  let S := {μ : Cardinal | ∃ ν < κ, μ = 2 ^ ν}
  have hle : ∀ x ∈ S, x ≤ κ := by
    rintro x ⟨ν, hν, rfl⟩
    exact (h.isStrongPrelimit hν).le
  have hb : BddAbove S := ⟨κ, hle⟩
  change sSup S = κ
  apply le_antisymm (csSup_le' hle)
  by_contra! hs
  exact (cantor (sSup S)).not_ge (le_csSup hb ⟨sSup S, hs, rfl⟩)

/-- At the strong limit indexed by the first uncountable ordinal, every proposed group has
a proper dense subgroup. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.ComfortPrecompactAbelianTorsionNoProperDenseSubgroupTwoLtAlpha := by
  let o := (ℵ₁ : Cardinal.{0}).ord
  let κ := beth o
  have ho : Order.IsSuccLimit o := isSuccLimit_ord aleph0_lt_aleph_one.le
  have hk : IsStrongLimit κ := isStrongLimit_beth.mpr ho.isSuccPrelimit
  have cf : κ.ord.cof = ℵ₁ :=
    (Ordinal.cof_map_of_isNormal (isNormal_ord.comp isNormal_beth) ho).trans
      isRegular_aleph_one.cof_ord
  have hc : ℵ₀ < κ.ord.cof := cf ▸ aleph0_lt_aleph_one
  intro h
  obtain ⟨G, _, _, hg, _, ht, hw, hs, hd⟩ :=
    h κ (hc.trans_le (Ordinal.cof_ord_le _)) (fun _ hy ↦ hk.isSuccLimit.succ_lt hy)
  rw [powers_sup hk] at hw hs
  obtain ⟨H, hH, hn⟩ := proper_dense hg hc
    (fun g ↦ isOfFinOrder_iff_pow_eq_one.mpr (ht g)) hs hw.le
  exact hn (hd H hH)

end TopologyByExample.OpenProblems.Solutions.TbeOp4422

end
end _Consolidated_017

-- Source: OdLikeAtriodic.lean
section _Consolidated_018

/-!
# Proper triods and atriodicity

Boundary bumping produces a proper triod inside any metric triod. Consequently, a continuum
whose nondegenerate proper subcontinua are arcs is atriodic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.OdLike

private theorem no_three_partition {X : Type} [TopologicalSpace X]
    {A B D L R : Set X} (ha : IsOpen A) (hb : IsOpen B) (hd : IsOpen D)
    (hab : Disjoint A B) (had : Disjoint A D) (hbd : Disjoint B D)
    (na : A.Nonempty) (nb : B.Nonempty) (nd : D.Nonempty)
    (hl : IsPreconnected L) (hr : IsPreconnected R)
    (hc : A ∪ B ∪ D = L ∪ R) : False := by
  have split {S : Set X} (hs : IsPreconnected S) (h : S ⊆ L ∪ R) :
      S ⊆ A ∨ S ⊆ B ∨ S ⊆ D := by
    rcases hs.subset_or_subset (ha.union hb) hd (Set.disjoint_union_left.2 ⟨had,hbd⟩)
      (hc ▸ h) with hsab | hsd
    · exact (hs.subset_or_subset ha hb hab hsab).imp_right Or.inl
    · exact Or.inr (Or.inr hsd)
  obtain ⟨a,ha'⟩ := na
  obtain ⟨b,hb'⟩ := nb
  obtain ⟨d,hd'⟩ := nd
  have h1 := split hl subset_union_left
  have h2 := split hr subset_union_right
  have hn (x : X) (hx : x ∈ A ∪ B ∪ D) : x ∈ L ∨ x ∈ R := by change x ∈ L ∪ R; rwa [← hc]
  have h3 := hn a (Or.inl (Or.inl ha'))
  have h4 := hn b (Or.inl (Or.inr hb'))
  have h5 := hn d (Or.inr hd')
  simp only [Set.disjoint_left] at hab had hbd
  grind [Set.Subset]

/-- An arc cannot be a triod: the complement of a subinterval has at most two components. -/
theorem not_triod_of_interval {X : Type} [TopologicalSpace X] (e : X ≃ₜ unitInterval) :
    ¬ IsTriod X := by
  rintro ⟨_, C, A, B, D, hc, hn, _, ha, hb, hd, na, nb, nd, hab, had, hbd, hcover⟩
  let K := e '' C
  have hK := eq_Icc_of_connected_compact (e.isConnected_image.2 hn) (e.isCompact_image.2 hc)
  apply no_three_partition (e.isOpenMap A ha) (e.isOpenMap B hb) (e.isOpenMap D hd)
    (Set.disjoint_image_of_injective e.injective hab)
    (Set.disjoint_image_of_injective e.injective had)
    (Set.disjoint_image_of_injective e.injective hbd)
    (na.image e) (nb.image e) (nd.image e)
    (isPreconnected_Iio (a := sInf K)) (isPreconnected_Ioi (a := sSup K))
  rw [← image_union, ← image_union, hcover, e.image_compl, hK]
  ext t
  change (¬ (_ ≤ t ∧ t ≤ _)) ↔ t < _ ∨ _ < t
  grind



private theorem branch_meets {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    {C A E F : Set X} (hC : IsConnected C) (ha : IsOpen A) (he : IsOpen E)
    (hc : C ∪ A = Eᶜ) (hd : Disjoint C A) (hca : C ∪ A ⊆ F)
    {x a : X} (hx : x ∈ C) (ha' : a ∈ A) : a ∈ connectedComponentIn F x := by
  have hne : A ≠ univ := fun h ↦ disjoint_left.1 hd hx (h ▸ mem_univ x)
  let T := closure (connectedComponentIn A a)
  have hT : T ⊆ C ∪ A := by
    rw [hc]
    apply closure_minimal _ he.isClosed_compl
    exact (connectedComponentIn_subset _ _).trans (hc ▸ subset_union_right)
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping_open ha hne ha'
  have hwC : w ∈ C := (hT hw).resolve_right hw'
  have hcon : IsPreconnected (C ∪ T) :=
    hC.2.union w hwC hw isPreconnected_connectedComponentIn.closure
  have hsub : C ∪ T ⊆ F :=
    union_subset (subset_union_left.trans hca) (hT.trans hca)
  exact hcon.subset_connectedComponentIn (Or.inl hx) hsub
    (Or.inr (subset_closure (mem_connectedComponentIn ha')))

/-- A metric triod contains a proper triod subcontinuum. -/
theorem proper_triod_of_triod {X : Type} [MetricSpace X] (h : IsTriod X) :
    ∃ S : Set X, IsCompact S ∧ IsConnected S ∧ S ≠ univ ∧ IsTriod S := by
  classical
  obtain ⟨⟨_, hco, hconn, _⟩, C, A, B, D, hCk, hC, ⟨x,hx⟩,
    hA, hB, hD, ⟨a,ha⟩, ⟨b,hb⟩, ⟨d,hd⟩, hab, had, hbd, hcov⟩ := h
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hD d hd
  let Z := Metric.closedBall d (r/2)
  have hZD : Z ⊆ D := (Metric.closedBall_subset_ball (by linarith)).trans hball
  let U := Zᶜ
  have hU : IsOpen U := Metric.isClosed_closedBall.isOpen_compl
  have hdU : d ∉ closure U := by
    rw [show U = Zᶜ from rfl, closure_compl]
    exact fun h ↦ h (mem_interior_iff_mem_nhds.2 (Metric.closedBall_mem_nhds _ (by positivity)))
  have hxU : x ∈ U := by
    intro hz
    have hz' : x ∈ A ∪ B ∪ D := Or.inr (hZD hz)
    exact (hcov ▸ hz' : x ∈ Cᶜ) hx
  let S := connectedComponentIn (closure U) x
  have hxF := subset_closure hxU
  have hSk : IsCompact S := by
    dsimp only [S]
    rw [connectedComponentIn_eq_image hxF]
    have := isCompact_iff_compactSpace.1 (isClosed_closure (s := U)).isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hSc := isConnected_connectedComponentIn_iff.2 hxF
  have hProper : S ≠ univ := fun hu ↦
    hdU (connectedComponentIn_subset _ _ (hu ▸ mem_univ d : d ∈ S))
  obtain ⟨w, hwS, _, hwU⟩ := DoubleMidset.boundary_bumping hU
    (fun hu ↦ hdU (subset_closure (hu ▸ mem_univ d))) hxF
  have hwD : w ∈ D := hZD (not_not.mp hwU)
  have hrange : (C ∪ A) ∪ B ⊆ closure U := by
    apply Subset.trans _ subset_closure
    intro z hz hz'
    have hdz := hZD hz'
    have hcz : z ∉ C := by
      have : z ∈ A ∪ B ∪ D := Or.inr hdz
      exact (hcov ▸ this : z ∈ Cᶜ)
    rcases hz with (hz|hz)|hz
    · exact hcz hz
    · exact disjoint_left.1 had hz hdz
    · exact disjoint_left.1 hbd hz hdz
  have heqA : C ∪ A = (B ∪ D)ᶜ := by
    ext z
    have h := Set.ext_iff.mp hcov z
    simp only [mem_union, mem_compl_iff] at *
    grind
  have heqB : C ∪ B = (A ∪ D)ᶜ := by
    ext z
    have h := Set.ext_iff.mp hcov z
    simp only [mem_union, mem_compl_iff] at *
    grind
  have hCA : Disjoint C A := Set.disjoint_left.2 fun z hz hz' ↦
    (hcov ▸ (Or.inl (Or.inl hz') : z ∈ A ∪ B ∪ D) : z ∈ Cᶜ) hz
  have hCB : Disjoint C B := Set.disjoint_left.2 fun z hz hz' ↦
    (hcov ▸ (Or.inl (Or.inr hz') : z ∈ A ∪ B ∪ D) : z ∈ Cᶜ) hz
  have haS : a ∈ S := branch_meets hC hA (hB.union hD) heqA hCA
    (subset_union_left.trans hrange) hx ha
  have hbS : b ∈ S := branch_meets hC hB (hA.union hD) heqB hCB
    (by grind [Set.Subset]) hx hb
  have hCS : C ⊆ S := hC.2.subset_connectedComponentIn hx
    (subset_union_left.trans (subset_union_left.trans hrange))
  have hpre : IsPreconnected (Subtype.val ⁻¹' C : Set S) := by
    apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hCS]
    exact hC.2
  have := isCompact_iff_compactSpace.1 hSk
  have := Subtype.connectedSpace hSc
  have had' : a ≠ w := fun e ↦ disjoint_left.1 had (e ▸ ha) hwD
  have : Nontrivial S := ⟨⟨⟨a,haS⟩, ⟨w,hwS⟩, fun e ↦ had' (congrArg Subtype.val e)⟩⟩
  exact ⟨S, hSk, hSc, hProper, ⟨inferInstance,inferInstance,inferInstance,inferInstance⟩,
    Subtype.val ⁻¹' C, Subtype.val ⁻¹' A, Subtype.val ⁻¹' B, Subtype.val ⁻¹' D,
    hSk.isClosed.isClosedEmbedding_subtypeVal.isCompact_preimage hCk,
    ⟨⟨⟨x,hCS hx⟩, hx⟩, hpre⟩, ⟨⟨x,hCS hx⟩, hx⟩,
    hA.preimage continuous_subtypeVal, hB.preimage continuous_subtypeVal,
    hD.preimage continuous_subtypeVal,
    ⟨⟨a,haS⟩, ha⟩, ⟨⟨b,hbS⟩, hb⟩, ⟨⟨w,hwS⟩, hwD⟩,
    hab.preimage _, had.preimage _, hbd.preimage _,
    congrArg (Subtype.val ⁻¹' · : Set X → Set S) hcov⟩


/-- A metric continuum whose proper nondegenerate subcontinua are arcs is atriodic. -/
theorem atriodic_of_proper_subcontinua_arcs {X : Type} [MetricSpace X] (hc : IsContinuum X)
    (h : ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
      Nonempty (↥K ≃ₜ unitInterval)) : IsAtriodicContinuum X := by
  refine ⟨hc, fun K _ _ htr ↦ ?_⟩
  obtain ⟨S, hk, hn, hp, ht⟩ := proper_triod_of_triod htr
  let L := Subtype.val '' S
  have hntr : Nontrivial S := ht.1.1
  have hS : S.Nontrivial := Set.nontrivial_coe_sort.mp hntr
  have hL : L.Nontrivial := hS.image Subtype.val_injective
  have hproper : L ≠ univ := by
    intro hu
    apply hp
    apply eq_univ_of_forall
    intro k
    obtain ⟨s, hs, he⟩ : (k : X) ∈ L := hu ▸ mem_univ _
    exact Subtype.val_injective he ▸ hs
  obtain ⟨e⟩ := h L (hk.image continuous_subtypeVal) (hn.image _ continuous_subtypeVal.continuousOn)
    hL hproper
  exact not_triod_of_interval ((Topology.IsEmbedding.subtypeVal.homeomorphImage S).trans e) ht

/-- Young’s condition on subcontinua gives the atriodicity in the Cook–Ingram–Lelek question. -/
theorem young_implies_four_triod :
    Opit1GeneralContinuaAlgCp.YoungProperSubcontinuaArcsSimpleFourOdNotTriodLike →
    Opit1GeneralContinuaAlgCp.CookIngramLelekAtriodicSimpleFourOdNotTriodLike := by
  rintro ⟨X, m, h₄, h₃, ha⟩
  exact ⟨X, m, atriodic_of_proper_subcontinua_arcs h₄.1.1 ha, h₄, h₃⟩

assert_standard_axioms young_implies_four_triod
end TopologyByExample.OpenProblems.Solutions.OdLike

end
end _Consolidated_018
