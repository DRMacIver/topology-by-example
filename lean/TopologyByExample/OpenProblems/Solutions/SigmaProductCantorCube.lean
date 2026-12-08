/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# The σ-product of a Cantor cube

For a type `ι`, the σ-product `σ(2^ι)` is the subspace of the Cantor cube `ι → Bool` consisting
of the points with only finitely many coordinates equal to `true`. This file proves:

* `SigmaProductCantorCube.dense`: the σ-product is dense in the Cantor cube;
* `SigmaProductCantorCube.ccc`: hence it has the countable chain condition, since the Cantor cube
  does;
* `SigmaProductCantorCube.instFrechetUrysohnSpace`: it is a Fréchet–Urysohn space. If `x` lies
  in the closure of `A`, choose recursively points `aₙ ∈ A` agreeing with `x` on the support of
  `x` and on the supports of `a₀, …, aₙ₋₁`; every coordinate is then eventually equal to the
  corresponding coordinate of `x`, so `aₙ → x`;
* `SigmaProductCantorCube.cardinal_le` and
  `SigmaProductCantorCube.cardinal_le_of_isTopologicalBasis`: both its cardinality and the
  cardinality of any of its bases are at least `#ι`.

For `ι = Set ℝ` it is therefore a Hausdorff, ccc, Fréchet–Urysohn space whose cardinality and
weight both exceed the continuum.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

open Set Filter Topology Cardinal TopologicalSpace

universe u

/-- The σ-product of the Cantor cube `ι → Bool`: the points with finitely many `true`
coordinates. -/
def SigmaProduct (ι : Type u) : Set (ι → Bool) := {x | {i | x i = true}.Finite}

variable {ι : Type u}

/-- The σ-product is dense in the Cantor cube. -/
theorem dense : Dense (SigmaProduct ι) := by
  classical
  intro y
  let g : Finset ι → ι → Bool := fun F i ↦ if i ∈ F then y i else false
  have hg : ∀ F, g F ∈ SigmaProduct ι := fun F ↦ F.finite_toSet.subset fun i hi ↦ by
    by_contra h
    have h' : i ∉ F := h
    simp [g, h'] at hi
  have ht : Tendsto g atTop (𝓝 y) := by
    rw [tendsto_pi_nhds]
    intro i
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [eventually_ge_atTop {i}] with F hF
    simp [g, Finset.singleton_subset_iff.1 hF]
  exact mem_closure_of_tendsto ht (Eventually.of_forall hg)

/-- The Cantor cube is dyadic. -/
instance instDyadicSpace : DyadicSpace (ι → Bool) :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨ι, id, continuous_id, Function.surjective_id⟩⟩⟩

/-- The σ-product of a Cantor cube has the countable chain condition. -/
theorem ccc : ∀ S : Set (Set (SigmaProduct ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hS hd
  have hU : ∀ s ∈ S, ∃ U : Set (ι → Bool), IsOpen U ∧ Subtype.val ⁻¹' U = s :=
    fun s hs ↦ isOpen_induced_iff.1 (hS s hs).1
  choose! U hUo hUs using hU
  have hinj : InjOn U S := fun s hs t ht h ↦ by rw [← hUs s hs, ← hUs t ht, h]
  refine (mapsTo_image U S).countable_of_injOn hinj (CompactHausdorff.dyadic_ccc _ ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨hUo s hs, ?_⟩
    obtain ⟨x, hx⟩ := (hS s hs).2
    rw [← hUs s hs] at hx
    exact ⟨x.val, hx⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    have hst : s ≠ t := fun h ↦ hne (h ▸ rfl)
    have hdst := hd hs ht hst
    refine Set.disjoint_left.2 fun z hzs hzt ↦ ?_
    obtain ⟨w, ⟨hws, hwt⟩, hwS⟩ :=
      dense.inter_open_nonempty _ ((hUo s hs).inter (hUo t ht)) ⟨z, hzs, hzt⟩
    have h1 : (⟨w, hwS⟩ : SigmaProduct ι) ∈ s := by rw [← hUs s hs]; exact hws
    have h2 : (⟨w, hwS⟩ : SigmaProduct ι) ∈ t := by rw [← hUs t ht]; exact hwt
    exact Set.disjoint_left.1 hdst h1 h2

/-- The support of a point of the σ-product, as a finite set. -/
noncomputable def supp (x : SigmaProduct ι) : Finset ι := x.property.toFinset

/-- Membership in the support. -/
theorem mem_supp {x : SigmaProduct ι} {i : ι} : i ∈ supp x ↔ x.val i = true :=
  Set.Finite.mem_toFinset _

/-- A point in the closure of `A` can be matched by a point of `A` on any finite set of
coordinates. -/
theorem exists_agree {A : Set (SigmaProduct ι)} {x : SigmaProduct ι} (hx : x ∈ closure A)
    (F : Finset ι) : ∃ a ∈ A, ∀ i ∈ F, a.val i = x.val i := by
  have heq : {z : SigmaProduct ι | ∀ i ∈ F, z.val i = x.val i} =
      ⋂ i ∈ F, (fun z : SigmaProduct ι ↦ z.val i) ⁻¹' {x.val i} := by
    ext z
    simp
  have ho : IsOpen {z : SigmaProduct ι | ∀ i ∈ F, z.val i = x.val i} := by
    rw [heq]
    exact isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete _).preimage ((continuous_apply i).comp continuous_subtypeVal)
  obtain ⟨a, ha, haA⟩ := mem_closure_iff.1 hx _ ho fun _ _ ↦ rfl
  exact ⟨a, haA, ha⟩

/-- The σ-product of a Cantor cube is a Fréchet–Urysohn space. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace (SigmaProduct ι) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  choose a haA hax using exists_agree hx
  let g : ℕ → Finset ι := fun n ↦
    Nat.rec (motive := fun _ ↦ Finset ι) (supp x) (fun _ F ↦ F ∪ supp (a F)) n
  have hg0 : g 0 = supp x := rfl
  have hgs : ∀ n, g (n + 1) = g n ∪ supp (a (g n)) := fun _ ↦ rfl
  have hmono : Monotone g :=
    monotone_nat_of_le_succ fun n ↦ by rw [hgs]; exact Finset.subset_union_left
  refine ⟨fun n ↦ a (g n), fun n ↦ haA _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  refine tendsto_nhds_of_eventually_eq ?_
  by_cases hi : ∃ m, i ∈ g m
  · obtain ⟨m, hm⟩ := hi
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hax _ i (hmono hn hm)
  · push Not at hi
    refine Eventually.of_forall fun n ↦ ?_
    have hx0 : x.val i = false := by
      have h0 := hi 0
      rw [hg0, mem_supp] at h0
      simpa using h0
    have hn : (a (g n)).val i = false := by
      have h1 := hi (n + 1)
      rw [hgs, Finset.mem_union, not_or, mem_supp] at h1
      simpa using h1.2
    rw [hn, hx0]

/-- The point of the σ-product whose only `true` coordinate is `i`. -/
def single [DecidableEq ι] (i : ι) : SigmaProduct ι :=
  ⟨fun j ↦ decide (j = i), (finite_singleton i).subset fun j hj ↦ by simpa using hj⟩

/-- The coordinates of `single i`. -/
theorem single_apply [DecidableEq ι] (i j : ι) : (single i).val j = decide (j = i) := rfl

/-- Distinct indices give distinct points. -/
theorem single_injective [DecidableEq ι] : Function.Injective (single : ι → SigmaProduct ι) := by
  intro i j h
  have : (single j).val i = true := by rw [← h, single_apply]; simp
  simpa [single_apply] using this

/-- The σ-product of `ι → Bool` has at least `#ι` points. -/
theorem cardinal_le : #ι ≤ #(SigmaProduct ι) := by
  classical
  exact mk_le_of_injective single_injective

/-- Every basis of the σ-product of `ι → Bool` has at least `#ι` members. -/
theorem cardinal_le_of_isTopologicalBasis {B : Set (Set (SigmaProduct ι))}
    (hB : IsTopologicalBasis B) : #ι ≤ #B := by
  classical
  have hW : ∀ i : ι, IsOpen {z : SigmaProduct ι | z.val i = true} := fun i ↦
    show IsOpen ((fun z : SigmaProduct ι ↦ z.val i) ⁻¹' {true}) from
      (isOpen_discrete {true}).preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hex : ∀ i : ι, ∃ v ∈ B, single i ∈ v ∧ v ⊆ {z : SigmaProduct ι | z.val i = true} :=
    fun i ↦ hB.exists_subset_of_mem_open (by simp [single_apply]) (hW i)
  choose b hbB hib hbW using hex
  refine mk_le_of_injective (f := fun i ↦ (⟨b i, hbB i⟩ : B)) fun i j h ↦ ?_
  have hbij : b i = b j := congrArg Subtype.val h
  have : single j ∈ b i := hbij ▸ hib j
  have h3 : (single j).val i = true := hbW i this
  rw [single_apply] at h3
  exact of_decide_eq_true h3

/-- The σ-product of `Set ℝ → Bool` has more than continuum many points. -/
theorem not_cardinalityAtMostContinuum : ¬ CardinalityAtMostContinuum (SigmaProduct (Set ℝ)) :=
  fun h ↦ by
    have h1 : #(Set ℝ) ≤ 𝔠 := cardinal_le.trans h
    rw [mk_set, mk_real] at h1
    exact (cantor 𝔠).not_ge h1

/-- The σ-product of `Set ℝ → Bool` has weight greater than the continuum. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum (SigmaProduct (Set ℝ)) := by
  rintro ⟨B, hB, hcard⟩
  have h1 : #(Set ℝ) ≤ 𝔠 := (cardinal_le_of_isTopologicalBasis hB).trans hcard
  rw [mk_set, mk_real] at h1
  exact (cantor 𝔠).not_ge h1

end TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube
