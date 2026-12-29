/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# C-compact sets that become discrete in their generated subgroup

Use two sorts of integer coordinates. Increments in a basic neighbourhood
are nonnegative, and their sum over the first sort equals their sum over the
second. A sequence of different first-sort units tests a continuous real
function by adding an auxiliary unit of each sort.

This refutes parts (a) and (b) of Open Problem 6.10.5 in *Topological Groups
and Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCone

open TopologicalSpace
open ArhangelskiiTkachenkoGroups2

noncomputable section

private abbrev I := ℝ
private abbrev J := I ⊕ (I × I)
private abbrev G := J →₀ ℤ

private def weight : J → (ℤ →+ ℤ) :=
  Sum.elim (fun _ ↦ AddMonoidHom.id _) (fun _ ↦ -AddMonoidHom.id _)

private def degree : G →+ ℤ := Finsupp.liftAddHom weight

private def cone (x : G) (F : Set J) : Set G :=
  {y | x ≤ y ∧ degree y = degree x ∧ ∀ i ∈ F, y i = x i}

private lemma self (x : G) (F : Set J) : x ∈ cone x F := ⟨le_rfl, rfl, fun _ _ ↦ rfl⟩

private lemma refines {x y : G} {F K : Set J} (hy : y ∈ cone x F) (hs : F ⊆ K) :
    cone y K ⊆ cone x F := fun _ hz ↦
  ⟨hy.1.trans hz.1, hz.2.1.trans hy.2.1, fun i hi ↦ (hz.2.2 i (hs hi)).trans (hy.2.2 i hi)⟩

private instance : TopologicalSpace G where
  IsOpen U := ∀ x ∈ U, ∃ F : Set J, F.Finite ∧ cone x F ⊆ U
  isOpen_univ x _ := ⟨∅, finite_empty, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨F, hf, hs⟩ := hu x hx.1
    obtain ⟨K, hk, ht⟩ := hv x hx.2
    exact ⟨F ∪ K, hf.union hk, subset_inter ((refines (self x F) subset_union_left).trans hs)
      ((refines (self x K) subset_union_right).trans ht)⟩
  isOpen_sUnion U hu x hx := by
    obtain ⟨V, hv, h⟩ := hx
    obtain ⟨F, hf, hs⟩ := hu V hv x h
    exact ⟨F, hf, hs.trans (subset_sUnion_of_mem hv)⟩

private lemma basis (x : G) :
    (𝓝 x).HasBasis (fun F : Set J ↦ F.Finite) (cone x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨F, hf, hh⟩ := hv x hx
    exact ⟨F, hf, hh.trans hs⟩
  rintro ⟨F, hf, hs⟩
  have ho : IsOpen (cone x F) := fun _ hy ↦ ⟨F, hf, refines hy Subset.rfl⟩
  exact mem_of_superset (ho.mem_nhds (self x F)) hs

private instance : ContinuousAdd G := by
  constructor
  refine continuous_iff_continuousAt.mpr fun ⟨x, y⟩ ↦ ?_
  rw [ContinuousAt, nhds_prod_eq]
  refine (((basis x).prod (basis y)).tendsto_iff (basis (x + y))).mpr fun F hf ↦ ?_
  refine ⟨(F, F), ⟨hf, hf⟩, fun ⟨u, v⟩ ⟨hu, hv⟩ ↦ ?_⟩
  exact ⟨add_le_add hu.1 hv.1, by simp [hu.2.1, hv.2.1],
    fun i hi ↦ by simp [hu.2.2 i hi, hv.2.2 i hi]⟩

private lemma c_coord (i : J) : Continuous fun x : G ↦ x i := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_nhds_of_eventually_eq ?_
  filter_upwards [(basis x).mem_of_mem (finite_singleton i)] with y hy
  exact hy.2.2 _ rfl

private lemma c_degree : Continuous degree := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_nhds_of_eventually_eq ?_
  filter_upwards [(basis x).mem_of_mem finite_empty] with y hy
  exact hy.2.1

private lemma closed (x : G) (F : Set J) : IsClosed (cone x F) := by
  have he : cone x F = (⋂ i, (fun y : G ↦ y i) ⁻¹' Ici (x i)) ∩
      (degree ⁻¹' {degree x} ∩ ⋂ i ∈ F, (fun y : G ↦ y i) ⁻¹' {x i}) := by
    ext y
    simp [cone, Finsupp.le_def]
  rw [he]
  exact (isClosed_iInter fun i ↦ isClosed_Ici.preimage (c_coord i)).inter
    ((isClosed_singleton.preimage c_degree).inter (isClosed_biInter fun i _ ↦
      isClosed_singleton.preimage (c_coord i)))

private instance : T1Space G := by
  refine ⟨fun x ↦ ?_⟩
  rw [show ({x} : Set G) = ⋂ i, (fun y : G ↦ y i) ⁻¹' {x i} from by
    ext y
    simp [Finsupp.ext_iff]]
  exact isClosed_iInter fun i ↦ isClosed_singleton.preimage (c_coord i)

private instance : ZeroDimensionalSpace G := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hc ↦ IsClopen.isOpen hc) ?_
  intro x U hx hu
  obtain ⟨F, hf, hs⟩ := hu x hx
  exact ⟨cone x F, ⟨closed x F, fun _ hy ↦ ⟨F, hf, refines hy Subset.rfl⟩⟩, self x F, hs⟩

private def e (i : I) : G := Finsupp.single (Sum.inl i) 1
private def d (i j : I) : G := Finsupp.single (Sum.inr (i, j)) 1
private def pair (i j : I) : G := e i + e j + d i j

private lemma increment (i j k : I) {F : Set J}
    (hk : Sum.inl k ∉ F) (hd : Sum.inr (i, j) ∉ F) (x : G) :
    x + e k + d i j ∈ cone x F := by
  have h₁ : 0 ≤ e k := Finsupp.single_nonneg.mpr zero_le_one
  have h₂ : 0 ≤ d i j := Finsupp.single_nonneg.mpr zero_le_one
  refine ⟨le_trans (le_add_of_nonneg_right h₁) (le_add_of_nonneg_right h₂), ?_, ?_⟩
  · simp only [map_add, degree, e, d, Finsupp.liftAddHom_apply_single]
    simp [weight]
  intro l hl
  rw [Finsupp.add_apply, Finsupp.add_apply, e, d,
    Finsupp.single_eq_of_ne (show l ≠ Sum.inl k from fun h ↦ hk (h ▸ hl)),
    Finsupp.single_eq_of_ne (show l ≠ Sum.inr (i, j) from fun h ↦ hd (h ▸ hl)),
    add_zero, add_zero]

private lemma column (i : ℕ → I) (hi : ∀ j, ∀ᶠ n in atTop, i n ≠ j) (j : I) :
    Tendsto (fun n ↦ pair (i n) j) atTop (𝓝 (e j)) := by
  apply (basis _).tendsto_right_iff.mpr
  intro F hf
  have hh : ∀ᶠ n in atTop, ∀ l ∈ F,
      Sum.inl (i n) ≠ l ∧ (Sum.inr (i n, j) : J) ≠ l := by
    refine hf.eventually_all.mpr ?_
    rintro (k | ⟨k, k'⟩) _
    · filter_upwards [hi k] with n hn using by simp [hn]
    filter_upwards [hi k] with n hn using by simp [hn]
  filter_upwards [hh] with n hn
  rw [pair, add_comm (e (i n))]
  exact increment _ _ _ (fun h ↦ (hn _ h).1 rfl) (fun h ↦ (hn _ h).2 rfl) _

private lemma rows (f : C(G, ℝ)) (i : ℕ → I) :
    ∃ j : I, ∀ n : ℕ, dist (f (e (i n))) (f (pair (i n) j)) < 1 / (n + 1 : ℝ) := by
  have step (n : ℕ) : ∃ F : Set J, F.Finite ∧ ∀ x ∈ cone (e (i n)) F,
      dist (f (e (i n))) (f x) < 1 / (n + 1 : ℝ) := by
    obtain ⟨F, hf, hs⟩ := (basis _).mem_iff.mp
      (f.continuous.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds (f (e (i n)))
        (by positivity : (0 : ℝ) < 1 / (n + 1))))
    exact ⟨F, hf, fun _ hx ↦ Metric.mem_ball'.mp (hs hx)⟩
  choose F hf hs using step
  let S (n : ℕ) := ((Sum.inl : I → J) ⁻¹' F n) ∪
    ((fun j : I ↦ (Sum.inr (i n, j) : J)) ⁻¹' F n)
  have hc : (⋃ n, S n).Countable := countable_iUnion fun n ↦
    ((hf n).countable.preimage Sum.inl_injective).union
      ((hf n).countable.preimage (fun _ _ h ↦ (Prod.mk.inj (Sum.inr.inj h)).2))
  obtain ⟨j, hj⟩ : ∃ j : I, j ∉ ⋃ n, S n := by
    by_contra! h
    exact Set.not_countable_univ (hc.mono fun x _ ↦ h x)
  refine ⟨j, fun n ↦ hs n _ (increment _ _ _ ?_ ?_ _)⟩
  · exact fun h ↦ hj (mem_iUnion.mpr ⟨n, Or.inl h⟩)
  exact fun h ↦ hj (mem_iUnion.mpr ⟨n, Or.inr h⟩)

private lemma compact (f : C(G, ℝ)) : IsCompact (f '' range e) := by
  refine isCompact_iff_isSeqCompact.mpr ?_
  intro x hx
  simp only [← range_comp] at hx
  choose i hi using hx
  by_cases h : ∃ j, ∃ᶠ n in atTop, i n = j
  · obtain ⟨j, hj⟩ := h
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hj
    refine ⟨_, mem_image_of_mem _ (mem_range_self j), φ, hφ, tendsto_nhds_of_eventually_eq
      (Eventually.of_forall fun n ↦ ?_)⟩
    simp only [comp_apply, ← hi, he]
  push Not at h
  obtain ⟨j, hj⟩ := rows f i
  have ht := f.continuous.continuousAt.tendsto.comp (column i h j)
  have hd : Tendsto (fun n ↦ dist (x n) (f (pair (i n) j))) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (Eventually.of_forall fun _ ↦ dist_nonneg)
      (Eventually.of_forall fun n ↦ ?_)
    rw [← hi n]
    exact (hj n).le
  refine ⟨_, mem_image_of_mem _ (mem_range_self j), id, strictMono_id,
    tendsto_iff_dist_tendsto_zero.mpr ?_⟩
  have h₁ := hd.add (tendsto_iff_dist_tendsto_zero.mp ht)
  rw [add_zero] at h₁
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h₁
    (Eventually.of_forall fun _ ↦ dist_nonneg) (Eventually.of_forall fun _ ↦ dist_triangle _ _ _)

private def floorGroup : AddSubgroup G where
  carrier := {x | ∀ i, x (Sum.inr i) = 0}
  zero_mem' _ := rfl
  add_mem' := fun hx hy i ↦ by rw [Finsupp.add_apply, hx, hy, add_zero]
  neg_mem' := fun hx i ↦ by rw [Finsupp.neg_apply, hx, neg_zero]

private lemma unique {x y : G} (hx : x ∈ floorGroup) (hy : y ∈ floorGroup)
    (h : y ∈ cone x ∅) : y = x := by
  by_contra hn
  have h₀ : 0 ≤ y - x := sub_nonneg.mpr h.1
  have h₁ : 0 < degree (y - x) := by
    rw [degree, Finsupp.liftAddHom_apply]
    refine Finsupp.sum_pos ?_ (sub_ne_zero.mpr hn)
    rintro (i | j) hi
    · exact lt_of_le_of_ne (h₀ (Sum.inl i)) (Finsupp.mem_support_iff.mp hi).symm
    exact (Finsupp.mem_support_iff.mp hi (by
      rw [Finsupp.sub_apply, hx, hy, sub_self])).elim
  rw [map_sub, h.2.1, sub_self] at h₁
  exact lt_irrefl _ h₁

private abbrev M := Multiplicative G
private def A : Set M := range e
private def floorSub : Subgroup M := AddSubgroup.toSubgroup floorGroup

private lemma in_floor : A ⊆ floorSub := by
  rintro _ ⟨i, rfl⟩
  intro j
  exact Finsupp.single_eq_of_ne (by simp)

private lemma discrete {S : Set M} (hS : S ⊆ floorSub) : DiscreteTopology S := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  have ho : IsOpen (cone x.val.toAdd ∅) := fun _ hy ↦ ⟨∅, finite_empty, refines hy Subset.rfl⟩
  refine isOpen_induced_iff.mpr ⟨cone x.val.toAdd ∅, ho, ?_⟩
  ext y
  exact ⟨fun h ↦ Subtype.ext (unique (hS x.property) (hS y.property) h),
    fun h ↦ by rw [show y = x from h]; exact self _ _⟩

private lemma e_inj : Injective e := by
  intro i j h
  by_contra hn
  have h' := congrArg (fun x : G ↦ x (Sum.inl i)) h
  simp [e, Finsupp.single_eq_of_ne (show (Sum.inl i : J) ≠ Sum.inl j by simp [hn])] at h'

private lemma failure {S : Set M} (ha : A ⊆ S) (hs : S ⊆ floorSub) :
    ¬ IsCCompactSubset ((Subtype.val : S → M) ⁻¹' A) := by
  intro h
  have := discrete hs
  let f : C(S, ℝ) :=
    ⟨fun x ↦ invFun e x.val.toAdd, continuous_of_discreteTopology⟩
  obtain ⟨r, hr⟩ := (h f).bddAbove
  have h' : r + 1 ≤ r := by
    apply hr
    exact ⟨⟨Multiplicative.ofAdd (e (r + 1)), ha (mem_range_self _)⟩, mem_range_self _,
      leftInverse_invFun e_inj _⟩
  linarith

/-- The set of first-sort units is C-compact in the ambient group but
loses C-compactness in the discrete subgroup it generates. -/
public theorem op4734 : ¬ CCompactInGeneratedSubgroupParatopologicalGroup := by
  intro h
  exact failure Subgroup.subset_closure ((Subgroup.closure_le floorSub).mpr in_floor)
    (h M A (show Continuous (fun z : G × G ↦ z.1 + z.2) from continuous_add)
      (inferInstanceAs (T35Space G)) compact)

/-- The same example works even in the subspace of triple products. -/
public theorem op4764 : ¬ CCompactInTripleProductParatopologicalGroup := by
  intro h
  refine failure ?_ ?_ (h M A (show Continuous (fun z : G × G ↦ z.1 + z.2)
    from continuous_add) (inferInstanceAs (T35Space G)) compact)
  · exact fun x hx ↦ ⟨x, hx, x, hx, x, hx, by group⟩
  rintro _ ⟨x, hx, y, hy, z, hz, rfl⟩
  exact floorSub.mul_mem (floorSub.mul_mem (in_floor hx) (floorSub.inv_mem (in_floor hy)))
    (in_floor hz)

assert_standard_axioms op4734
assert_standard_axioms op4764

end

end TopologyByExample.OpenProblems.Resolved.PairedCone
