/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# The cone topology on `ℤ^I` and its bounded subgroup

For a type `I`, let `Cone I` be the group `ℤ^I`, written multiplicatively. For `x : Cone I`,
a finite set `F ⊆ I` and `m : ℕ`, the *cone* `nb x F m` is the set of `y` that agree with `x`
on `F` and, at every coordinate `i`, satisfy either `y i = x i` or `y i ≥ x i + m + 1`. These
cones form a base of a topology on `Cone I`, the cone topology, and the cones at `x` form a
neighbourhood base at `x`. We prove:

* multiplication is jointly continuous (`Cone.isParatopologicalGroup`), since the product of a
  cone at `a` and the cone at `b` with the same parameters lies in the cone at `a * b`;
* every cone is closed, being cut out by conditions on single coordinates, each of which is
  continuous into the discrete group `ℤ`; so the space is regular and `T₁`, hence Hausdorff;
* the subgroup `Cone.bdd I` of bounded functions, with the subspace topology, is a regular `T₁`
  paratopological group which is left `ℵ₀`-narrow (`Cone.bdd_isLeftKappaNarrow`) and has
  countable pseudocharacter (`Cone.bdd_topPseudocharacter_le`);
* for `I = Set ℕ` the bounded subgroup has cardinality greater than `2^ℵ₀`
  (`Cone.two_pow_aleph0_lt_mk_bdd`), because indicator functions of subsets of `I` are bounded.

Narrowness: a neighbourhood of `1` in the bounded subgroup contains the bounded elements of a
cone `nb 1 F m`. For `n : ℕ` and `u : F → ℤ`, let `b` equal `u` (clipped to `[-n, n]`) on `F`
and `-(n + m + 1)` off `F`. If `x` is bounded by `n` and `u` is the restriction of `x` to `F`,
then `b⁻¹ * x` lies in the cone, and countably many such `b` cover the subgroup.
Pseudocharacter: the cones `nb x ∅ m`, `m : ℕ`, intersect in `{x}`.

The examples were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. The topology is the cone topology of T. Banakh and A. Ravsky, *On the
submetrizability number and i-weight of quasi-uniform spaces and paratopological groups*,
Topology Proc. 47 (2016), 221–259 (arXiv:1503.04278, §7.1, read), restricted here to bounded
functions. The same topology on all of `ℤ^ℝ` is formalized, additively, in
`TopologyByExample.OpenProblems.Solutions.TbeOp0853`. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.BoundedCone

/-- The group `ℤ^I`, written multiplicatively; it carries the cone topology. -/
def Cone (I : Type) : Type := Multiplicative (I → ℤ)

namespace Cone

variable {I : Type}

/-- `Cone I` is the commutative group `ℤ^I`. -/
instance : CommGroup (Cone I) := inferInstanceAs (CommGroup (Multiplicative (I → ℤ)))

/-- The `i`-th coordinate of an element of `Cone I`. -/
def coord (x : Cone I) (i : I) : ℤ := Multiplicative.toAdd x i

/-- The element of `Cone I` with the given coordinates. -/
def mk (f : I → ℤ) : Cone I := Multiplicative.ofAdd f

/-- The coordinates of `mk f` are the values of `f`. -/
@[simp] theorem coord_mk (f : I → ℤ) (i : I) : coord (mk f) i = f i := rfl

/-- Coordinates of a product are sums of coordinates. -/
@[simp] theorem coord_mul (x y : Cone I) (i : I) : coord (x * y) i = coord x i + coord y i :=
  rfl

/-- The identity has all coordinates `0`. -/
@[simp] theorem coord_one (i : I) : coord (1 : Cone I) i = 0 := rfl

/-- Coordinates of an inverse are negated coordinates. -/
@[simp] theorem coord_inv (x : Cone I) (i : I) : coord x⁻¹ i = -coord x i := rfl

/-- Elements with the same coordinates are equal. -/
theorem ext {x y : Cone I} (h : ∀ i, coord x i = coord y i) : x = y :=
  Multiplicative.toAdd.injective (funext h)

/-- The cone at `x` with finite support condition `F` and step `m + 1`. -/
def nb (x : Cone I) (F : Finset I) (m : ℕ) : Set (Cone I) :=
  {y | ∀ i, (i ∈ F → coord y i = coord x i) ∧
    (coord y i = coord x i ∨ coord x i + (m + 1) ≤ coord y i)}

/-- The family of all cones. -/
def cones (I : Type) : Set (Set (Cone I)) :=
  range fun p : Cone I × Finset I × ℕ => nb p.1 p.2.1 p.2.2

/-- Every cone belongs to the family of cones. -/
theorem nb_mem_cones (x : Cone I) (F : Finset I) (m : ℕ) : nb x F m ∈ cones I :=
  ⟨(x, F, m), rfl⟩

/-- A cone contains its vertex. -/
theorem mem_nb_self (x : Cone I) (F : Finset I) (m : ℕ) : x ∈ nb x F m :=
  fun _ => ⟨fun _ => rfl, Or.inl rfl⟩

/-- The cone at a point of a cone, with the same parameters, lies in that cone. -/
theorem nb_subset_of_mem {x y : Cone I} {F : Finset I} {m : ℕ} (hy : y ∈ nb x F m) :
    nb y F m ⊆ nb x F m := by
  intro z hz i
  obtain ⟨h1, h2⟩ := hy i
  obtain ⟨h3, h4⟩ := hz i
  exact ⟨fun hi => (h3 hi).trans (h1 hi), by omega⟩

/-- Cones shrink as the finite set and the step grow. -/
theorem nb_mono {x : Cone I} {F F' : Finset I} {m m' : ℕ} (hF : F ⊆ F') (hm : m ≤ m') :
    nb x F' m' ⊆ nb x F m := by
  intro z hz i
  obtain ⟨h1, h2⟩ := hz i
  exact ⟨fun hi => h1 (hF hi), by omega⟩

/-- The product of two cones with the same parameters lies in the cone at the product. -/
theorem nb_mul_subset {a b y z : Cone I} {F : Finset I} {m : ℕ} (hy : y ∈ nb a F m)
    (hz : z ∈ nb b F m) : y * z ∈ nb (a * b) F m := by
  intro i
  obtain ⟨h1, h2⟩ := hy i
  obtain ⟨h3, h4⟩ := hz i
  simp only [coord_mul]
  refine ⟨fun hi => by rw [h1 hi, h3 hi], by omega⟩

/-- The cone topology. -/
instance : TopologicalSpace (Cone I) := TopologicalSpace.generateFrom (cones I)

/-- The cones form a base of the cone topology. -/
theorem isTopologicalBasis : TopologicalSpace.IsTopologicalBasis (cones I) where
  exists_subset_inter := by
    classical
    rintro _ ⟨⟨x, F, m⟩, rfl⟩ _ ⟨⟨x', F', m'⟩, rfl⟩ y ⟨hy, hy'⟩
    refine ⟨nb y (F ∪ F') (max m m'), nb_mem_cones _ _ _, mem_nb_self _ _ _,
      subset_inter ?_ ?_⟩
    · exact (nb_mono Finset.subset_union_left (le_max_left _ _)).trans (nb_subset_of_mem hy)
    · exact (nb_mono Finset.subset_union_right (le_max_right _ _)).trans
        (nb_subset_of_mem hy')
  sUnion_eq := eq_univ_of_forall fun x => ⟨_, nb_mem_cones x ∅ 0, mem_nb_self _ _ _⟩
  eq_generateFrom := rfl

/-- Every cone is open. -/
theorem isOpen_nb (x : Cone I) (F : Finset I) (m : ℕ) : IsOpen (nb x F m) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (nb_mem_cones x F m)

/-- The cones at `x` form a neighbourhood base at `x`. -/
theorem hasBasis_nhds (x : Cone I) :
    (𝓝 x).HasBasis (fun _ : Finset I × ℕ => True) fun p => nb x p.1 p.2 := by
  refine ⟨fun s => ?_⟩
  rw [isTopologicalBasis.mem_nhds_iff]
  constructor
  · rintro ⟨_, ⟨⟨y, F, m⟩, rfl⟩, hx, hs⟩
    exact ⟨(F, m), trivial, (nb_subset_of_mem hx).trans hs⟩
  · rintro ⟨p, -, hs⟩
    exact ⟨_, nb_mem_cones x p.1 p.2, mem_nb_self _ _ _, hs⟩

/-- Multiplication is jointly continuous in the cone topology. -/
theorem continuous_mul' : Continuous fun p : Cone I × Cone I => p.1 * p.2 := by
  refine continuous_iff_continuousAt.2 fun ⟨a, b⟩ => ?_
  rw [ContinuousAt, nhds_prod_eq]
  refine ((hasBasis_nhds a).prod (hasBasis_nhds b)).tendsto_iff (hasBasis_nhds (a * b)) |>.2 ?_
  rintro p -
  exact ⟨(p, p), ⟨trivial, trivial⟩, fun q hq => nb_mul_subset hq.1 hq.2⟩

/-- Multiplication is continuous in the cone topology. -/
instance : ContinuousMul (Cone I) := ⟨continuous_mul'⟩

/-- The cone topology makes `Cone I` a paratopological group. -/
theorem isParatopologicalGroup : IsParatopologicalGroup (Cone I) := continuous_mul'

/-- Every coordinate is continuous into the discrete group `ℤ`. -/
theorem continuous_coord (i : I) : Continuous fun x : Cone I => coord x i := by
  refine continuous_discrete_rng.2 fun c => isOpen_iff_mem_nhds.2 fun y hy => ?_
  refine mem_of_superset ((hasBasis_nhds y).mem_of_mem (i := ({i}, 0)) trivial) fun z hz => ?_
  have := (hz i).1 (Finset.mem_singleton_self i)
  simp only [mem_preimage, mem_singleton_iff] at hy ⊢
  rw [this, hy]

/-- Every cone is closed. -/
theorem isClosed_nb (x : Cone I) (F : Finset I) (m : ℕ) : IsClosed (nb x F m) := by
  have : nb x F m = ⋂ i, (fun y : Cone I => coord y i) ⁻¹'
      {c | (i ∈ F → c = coord x i) ∧ (c = coord x i ∨ coord x i + (m + 1) ≤ c)} := by
    ext y
    simp [nb]
  rw [this]
  exact isClosed_iInter fun i => (isClosed_discrete _).preimage (continuous_coord i)

/-- The cone topology is `T₁`: a point is cut out by its coordinates. -/
instance : T1Space (Cone I) := by
  refine ⟨fun x => ?_⟩
  have : ({x} : Set (Cone I)) = ⋂ i, (fun y : Cone I => coord y i) ⁻¹' {coord x i} := by
    ext y
    simp only [mem_singleton_iff, mem_iInter, mem_preimage]
    exact ⟨fun h _ => h ▸ rfl, fun h => ext h⟩
  rw [this]
  exact isClosed_iInter fun i => (isClosed_discrete _).preimage (continuous_coord i)

/-- The cone topology is regular, having a base of closed neighbourhoods. -/
instance : RegularSpace (Cone I) :=
  .of_hasBasis hasBasis_nhds fun x p _ => isClosed_nb x p.1 p.2

example : T2Space (Cone I) := inferInstance

/-! ### The bounded subgroup -/

/-- The subgroup of bounded elements of `Cone I`. -/
def bdd (I : Type) : Subgroup (Cone I) where
  carrier := {x | ∃ n : ℕ, ∀ i, |coord x i| ≤ n}
  mul_mem' := by
    rintro x y ⟨n, hn⟩ ⟨k, hk⟩
    refine ⟨n + k, fun i => ?_⟩
    simp only [coord_mul, Nat.cast_add]
    exact (abs_add_le _ _).trans (add_le_add (hn i) (hk i))
  one_mem' := ⟨0, fun i => by simp⟩
  inv_mem' := by
    rintro x ⟨n, hn⟩
    exact ⟨n, fun i => by simpa using hn i⟩

/-- The bounded subgroup is a paratopological group. -/
theorem bdd_isParatopologicalGroup : IsParatopologicalGroup (bdd I) :=
  (continuous_mul'.comp (continuous_subtypeVal.prodMap continuous_subtypeVal)).subtype_mk _

example : RegularSpace (bdd I) := inferInstance
example : T1Space (bdd I) := inferInstance
example : T2Space (bdd I) := inferInstance

/-- The bounded subgroup is left `ℵ₀`-narrow. -/
theorem bdd_isLeftKappaNarrow : IsLeftKappaNarrow (bdd I) ℵ₀ := by
  classical
  intro U hU h1
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨⟨F, m⟩, -, hFm⟩ := (hasBasis_nhds (1 : Cone I)).mem_iff.1 (hV.mem_nhds h1)
  let b : ℕ × (F → ℤ) → Cone I := fun p => mk fun i =>
    if h : i ∈ F then max (-(p.1 : ℤ)) (min p.1 (p.2 ⟨i, h⟩)) else -((p.1 : ℤ) + (m + 1))
  have hb : ∀ p, b p ∈ bdd I := by
    rintro ⟨n, u⟩
    refine ⟨n + m + 1, fun i => ?_⟩
    simp only [b, coord_mk]
    split_ifs with h
    · rw [abs_le]
      constructor
      · exact (le_max_left _ _).trans' (by push_cast; omega)
      · exact max_le (by push_cast; omega) ((min_le_left _ _).trans (by push_cast; omega))
    · rw [abs_neg, abs_of_nonneg (by positivity)]
      push_cast
      omega
  refine ⟨range fun p => (⟨b p, hb p⟩ : bdd I), (countable_range _).le_aleph0, ?_⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨n, hn⟩ := x.property
  set c : bdd I := ⟨b (n, fun j => coord x.val j), hb _⟩ with hc
  refine mem_iUnion₂.2 ⟨c, ⟨_, rfl⟩, c⁻¹ * x, ?_, mul_inv_cancel_left c x⟩
  refine hFm fun i => ?_
  have hi := abs_le.1 (hn i)
  change (i ∈ F → coord (c.val⁻¹ * x.val) i = 0) ∧
    (coord (c.val⁻¹ * x.val) i = 0 ∨ 0 + ((m : ℤ) + 1) ≤ coord (c.val⁻¹ * x.val) i)
  simp only [coord_mul, coord_inv, hc, b, coord_mk]
  split_ifs with h
  · exact ⟨fun _ => by omega, Or.inl (by omega)⟩
  · exact ⟨fun h' => absurd h' h, Or.inr (by omega)⟩

/-- The bounded subgroup has countable pseudocharacter. -/
theorem bdd_topPseudocharacter_le : topPseudocharacter (bdd I) ≤ ℵ₀ := by
  refine ciSup_le' fun x => ?_
  let 𝒰 : Set (Set (bdd I)) := range fun m : ℕ => Subtype.val ⁻¹' nb x.val ∅ m
  have hmem : #𝒰 ∈ {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set (bdd I)),
      (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ} := ⟨𝒰, ?_, ?_, rfl⟩
  · exact (csInf_le' hmem).trans (countable_range _).le_aleph0
  · rintro _ ⟨m, rfl⟩
    exact (isOpen_nb _ _ _).preimage continuous_subtypeVal
  · ext y
    simp only [𝒰, sInter_range, mem_iInter, mem_preimage, mem_singleton_iff]
    refine ⟨fun h => Subtype.ext (ext fun i => ?_), fun h m => h ▸ mem_nb_self _ _ _⟩
    rcases ((h (coord y.val i - coord x.val i).toNat) i).2 with h' | h'
    · exact h'
    · omega

/-- The indicator function of a set, as a bounded element of `Cone I`. -/
noncomputable def indicator (S : Set I) : bdd I :=
  ⟨mk fun i => by classical exact if i ∈ S then 1 else 0, 1, fun i => by
    simp only [coord_mk]
    split_ifs <;> simp⟩

/-- Distinct sets have distinct indicator functions. -/
theorem indicator_injective : Function.Injective (indicator (I := I)) := by
  intro S T h
  ext i
  have := congrArg (fun x : bdd I => coord x.val i) h
  simp only [indicator, coord_mk] at this
  split_ifs at this <;> simp_all

/-- For `I = Set ℕ`, the bounded subgroup has cardinality greater than `2^ℵ₀`. -/
theorem two_pow_aleph0_lt_mk_bdd : (2 : Cardinal.{0}) ^ ℵ₀ < #(bdd (Set ℕ)) := by
  calc (2 : Cardinal.{0}) ^ ℵ₀ < 2 ^ (2 : Cardinal.{0}) ^ ℵ₀ := cantor _
    _ = #(Set (Set ℕ)) := by rw [mk_set, mk_set, mk_nat]
    _ ≤ #(bdd (Set ℕ)) := mk_le_of_injective indicator_injective

end Cone

end TopologyByExample.OpenProblems.Solutions.BoundedCone
