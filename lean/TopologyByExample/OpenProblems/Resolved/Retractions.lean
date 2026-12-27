/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Retractions of a compact space given by functions with finite parameter sets

A *system* on a space `X` is a family of continuous functions `fn t`, each with a finite set
`supp t ⊆ X` of parameters, such that for every `A ⊆ X` the functions with parameters in `A`
separate the points of the closure of `A`. If `X` is compact and `A` is closed under a suitable
finitary operation, there is a retraction of `X` onto the closure of `A` which preserves the values
of all functions with parameters in `A`. The closed sets are closed under directed unions, and each
set `S` is contained in a closed set of size at most `max #S ℵ₀`. This replaces elementary
submodels in arguments about Corson and Eberlein compacta.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- Continuous functions with finite parameter sets, such that the functions with parameters in `A`
separate the points of the closure of `A`. -/
structure System (X : Type) [TopologicalSpace X] where
  /-- The index type of the functions. -/
  T : Type
  /-- The functions. -/
  fn : T → X → ℝ
  /-- The parameters of a function. -/
  supp : T → Finset X
  continuous_fn : ∀ t, Continuous (fn t)
  abs_le : ∀ t x, |fn t x| ≤ 1
  countable : ∀ P : Finset X, {t | supp t ⊆ P}.Countable
  separates : ∀ (A : Set X) (x y : X), x ∈ closure A → y ∈ closure A →
    (∀ t, (supp t : Set X) ⊆ A → fn t x = fn t y) → x = y

namespace System

variable {X : Type} [TopologicalSpace X] (𝒮 : System X)

/-- The points `x` in a countable set approximate all values of finitely many functions. -/
theorem exists_countable_dense (E : Finset 𝒮.T) : ∃ D : Set X, D.Countable ∧
    ∀ x, ∀ ε > 0, ∃ d ∈ D, ∀ t ∈ E, |𝒮.fn t d - 𝒮.fn t x| < ε := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨∅, countable_empty, fun x ↦ hX.elim x⟩
  let f : X → (E → ℝ) := fun x t ↦ 𝒮.fn t x
  obtain ⟨c, hcs, hcc, hcd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (range f)).exists_countable_dense_subset
  choose! g hg using fun y (hy : y ∈ range f) ↦ hy
  refine ⟨g '' c, hcc.image g, fun x ε hε ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.1 (hcd (mem_range_self x)) ε hε
  refine ⟨g y, mem_image_of_mem g hy, fun t ht ↦ ?_⟩
  have h1 := (dist_pi_lt_iff hε).1 hxy ⟨t, ht⟩
  rw [← hg y (hcs hy), dist_comm, Real.dist_eq] at h1
  exact h1

/-- The points attached to a finite set of functions. -/
noncomputable def dense (E : Finset 𝒮.T) : Set X := (𝒮.exists_countable_dense E).choose

/-- The operation under which closed sets are closed. -/
noncomputable def op (P : Finset X) : Set X :=
  ⋃ E ∈ {E : Finset 𝒮.T | (E : Set 𝒮.T) ⊆ {t | 𝒮.supp t ⊆ P}}, 𝒮.dense E

theorem countable_op (P : Finset X) : (𝒮.op P).Countable := by
  refine Countable.biUnion ?_ fun E _ ↦ (𝒮.exists_countable_dense E).choose_spec.1
  refine ((Set.countable_ofPred_finite_subset (𝒮.countable P)).preimage_of_injOn
    (f := fun E : Finset 𝒮.T ↦ (E : Set 𝒮.T)) Finset.coe_injective.injOn).mono fun E hE ↦ ?_
  exact ⟨E.finite_toSet, hE⟩

/-- The sets closed under the operation. -/
def Closed (A : Set X) : Prop := ∀ P : Finset X, (P : Set X) ⊆ A → 𝒮.op P ⊆ A

theorem closed_univ : 𝒮.Closed univ := fun _ _ ↦ subset_univ _

/-- A directed union of closed sets is closed. -/
theorem closed_iUnion {ι : Type*} [Nonempty ι] {A : ι → Set X} (hA : ∀ i, 𝒮.Closed (A i))
    (hd : Directed (· ⊆ ·) A) : 𝒮.Closed (⋃ i, A i) := by
  intro P hP
  obtain ⟨i, hi⟩ := hd.exists_mem_subset_of_finset_subset_biUnion hP
  exact (hA i P hi).trans (subset_iUnion A i)

/-- The least closed set containing `S`. -/
def hull (S : Set X) : Set X := ⋂₀ {A | 𝒮.Closed A ∧ S ⊆ A}

theorem subset_hull (S : Set X) : S ⊆ 𝒮.hull S := subset_sInter fun _ h ↦ h.2

theorem closed_hull (S : Set X) : 𝒮.Closed (𝒮.hull S) := fun P hP ↦
  subset_sInter fun _ hA ↦ hA.1 P (hP.trans (sInter_subset_of_mem hA))

theorem hull_subset {S A : Set X} (hA : 𝒮.Closed A) (h : S ⊆ A) : 𝒮.hull S ⊆ A :=
  sInter_subset_of_mem ⟨hA, h⟩

theorem hull_mono {S S' : Set X} (h : S ⊆ S') : 𝒮.hull S ⊆ 𝒮.hull S' :=
  𝒮.hull_subset (𝒮.closed_hull S') (h.trans (𝒮.subset_hull S'))

/-- The hull of `S` has size at most `max #S ℵ₀`. -/
theorem mk_hull_le (S : Set X) : #(𝒮.hull S) ≤ max #S ℵ₀ := by
  let κ := max #S ℵ₀
  have hκ : ℵ₀ ≤ κ := le_max_right _ _
  let step (A : Set X) : Set X := A ∪ ⋃ P : Finset A, 𝒮.op (P.map (Function.Embedding.subtype _))
  have hstep (A : Set X) (hA : #A ≤ κ) : #(step A) ≤ κ := by
    refine (mk_union_le _ _).trans (add_le_of_le hκ hA ?_)
    refine (mk_iUnion_le _).trans (mul_le_of_le hκ ?_ ?_)
    · rcases finite_or_infinite A with h | h
      · have : Finite (Finset A) :=
          Finite.of_injective (fun s : Finset A ↦ (s : Set A)) Finset.coe_injective
        exact (lt_aleph0_iff_finite.2 inferInstance).le.trans hκ
      · rw [mk_finset_of_infinite]
        exact hA
    · exact ciSup_le' fun P ↦ (le_aleph0_iff_set_countable.2 (𝒮.countable_op _)).trans hκ
  let A : ℕ → Set X := fun n ↦ step^[n] S
  have hAs (n : ℕ) : A (n + 1) = step (A n) := Function.iterate_succ_apply' step n S
  have hmono : Monotone A := monotone_nat_of_le_succ fun n ↦ by
    rw [hAs]
    exact subset_union_left
  have hA (n : ℕ) : #(A n) ≤ κ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      rw [hAs]
      exact hstep _ ih
  have hcl : 𝒮.Closed (⋃ n, A n) := by
    intro P hP
    obtain ⟨n, hn⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hP
    refine Subset.trans ?_ (subset_iUnion A (n + 1))
    rw [hAs]
    refine Subset.trans ?_ subset_union_right
    classical
    refine Subset.trans ?_ (subset_iUnion _ (P.subtype (· ∈ A n)))
    rw [Finset.subtype_map_of_mem fun x hx ↦ hn hx]
  refine (mk_le_mk_of_subset (𝒮.hull_subset hcl (subset_iUnion A 0))).trans ?_
  refine (mk_iUnion_le _).trans (mul_le_of_le hκ ?_ (ciSup_le' hA))
  rw [mk_nat]
  exact hκ

/-- The points of a closed set approximate the values of finitely many functions with parameters in
this set. -/
theorem Closed.exists_approx {A : Set X} (hA : 𝒮.Closed A) (E : Finset 𝒮.T)
    (hE : ∀ t ∈ E, (𝒮.supp t : Set X) ⊆ A) (x : X) {ε : ℝ} (hε : 0 < ε) :
    ∃ a ∈ A, ∀ t ∈ E, |𝒮.fn t a - 𝒮.fn t x| < ε := by
  classical
  obtain ⟨d, hd, h⟩ := (𝒮.exists_countable_dense E).choose_spec.2 x ε hε
  refine ⟨d, hA (E.biUnion 𝒮.supp) ?_ (mem_iUnion₂.2 ⟨E, ?_, hd⟩), h⟩
  · intro y hy
    obtain ⟨t, ht, hyt⟩ := Finset.mem_biUnion.1 hy
    exact hE t ht hyt
  · exact fun t ht ↦ Finset.subset_biUnion_of_mem 𝒮.supp ht

variable [CompactSpace X]

/-- The value of the retraction. -/
theorem Closed.exists_retract {A : Set X} (hA : 𝒮.Closed A) (x : X) :
    ∃ y ∈ closure A, ∀ t, (𝒮.supp t : Set X) ⊆ A → 𝒮.fn t y = 𝒮.fn t x := by
  classical
  let C : {t // (𝒮.supp t : Set X) ⊆ A} × ℕ → Set X := fun s ↦
    {y | |𝒮.fn s.1 y - 𝒮.fn s.1 x| ≤ 1 / ((s.2 : ℝ) + 1)}
  have hC (s) : IsClosed (C s) :=
    isClosed_le (((𝒮.continuous_fn _).sub continuous_const).abs) continuous_const
  obtain ⟨y, hy, hyC⟩ := isClosed_closure.isCompact.inter_iInter_nonempty C hC (s := closure A)
    fun u ↦ by
      obtain ⟨N, hN⟩ := (u.image Prod.snd).bddAbove
      obtain ⟨a, ha, h⟩ := hA.exists_approx 𝒮 (u.image fun s ↦ s.1.val) (by
        intro t ht
        obtain ⟨s, -, rfl⟩ := Finset.mem_image.1 ht
        exact s.1.property) x (ε := 1 / ((N : ℝ) + 1)) (by positivity)
      refine ⟨a, subset_closure ha, mem_iInter₂.2 fun s hs ↦ ?_⟩
      refine (h _ (Finset.mem_image_of_mem _ hs)).le.trans ?_
      have : s.2 ≤ N := hN (Finset.mem_image_of_mem _ hs)
      exact Nat.one_div_le_one_div this
  refine ⟨y, hy, fun t ht ↦ ?_⟩
  have h (n : ℕ) : |𝒮.fn t y - 𝒮.fn t x| ≤ 1 / ((n : ℝ) + 1) := mem_iInter.1 hyC (⟨t, ht⟩, n)
  have h0 := ge_of_tendsto' (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) h
  exact sub_eq_zero.1 (abs_nonpos_iff.1 h0)

open Classical in
/-- The retraction onto the closure of a closed set `A`; the identity if `A` is not closed. -/
noncomputable def ret (A : Set X) (x : X) : X :=
  if h : 𝒮.Closed A then (h.exists_retract 𝒮 x).choose else x

variable {𝒮} {A B : Set X}

theorem ret_mem (hA : 𝒮.Closed A) (x : X) : 𝒮.ret A x ∈ closure A := by
  rw [ret, dite_eq_left hA]
  exact (hA.exists_retract 𝒮 x).choose_spec.1

theorem fn_ret (hA : 𝒮.Closed A) {t : 𝒮.T} (ht : (𝒮.supp t : Set X) ⊆ A) (x : X) :
    𝒮.fn t (𝒮.ret A x) = 𝒮.fn t x := by
  rw [ret, dite_eq_left hA]
  exact (hA.exists_retract 𝒮 x).choose_spec.2 t ht

/-- Characterization of the retraction. -/
theorem ret_eq (hA : 𝒮.Closed A) {x y : X} (hy : y ∈ closure A)
    (h : ∀ t, (𝒮.supp t : Set X) ⊆ A → 𝒮.fn t y = 𝒮.fn t x) : 𝒮.ret A x = y :=
  𝒮.separates A _ _ (ret_mem hA x) hy fun t ht ↦ by rw [fn_ret hA ht, h t ht]

theorem ret_of_mem (hA : 𝒮.Closed A) {x : X} (hx : x ∈ closure A) : 𝒮.ret A x = x :=
  ret_eq hA hx fun _ _ ↦ rfl

theorem ret_ret_of_subset (hA : 𝒮.Closed A) (hB : 𝒮.Closed B) (h : A ⊆ B) (x : X) :
    𝒮.ret A (𝒮.ret B x) = 𝒮.ret A x :=
  ret_eq hA (ret_mem hA x) fun t ht ↦ by rw [fn_ret hA ht, fn_ret hB (ht.trans h)]

theorem ret_ret_of_superset (hA : 𝒮.Closed A) (hB : 𝒮.Closed B) (h : A ⊆ B) (x : X) :
    𝒮.ret B (𝒮.ret A x) = 𝒮.ret A x :=
  ret_of_mem hB (closure_mono h (ret_mem hA x))

theorem continuous_ret (hA : 𝒮.Closed A) : Continuous (𝒮.ret A) := by
  let e : closure A → ({t // (𝒮.supp t : Set X) ⊆ A} → ℝ) := fun y t ↦ 𝒮.fn t y
  have he : Continuous e := continuous_pi fun t ↦
    (𝒮.continuous_fn t).comp continuous_subtypeVal
  have hinj : Function.Injective e := fun y z h ↦ Subtype.ext
    (𝒮.separates A _ _ y.property z.property fun t ht ↦ congrFun h ⟨t, ht⟩)
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have hemb := (he.isClosedEmbedding hinj).isInducing
  let r : X → closure A := fun x ↦ ⟨𝒮.ret A x, ret_mem hA x⟩
  have hr : Continuous r := by
    rw [hemb.continuous_iff]
    refine continuous_pi fun t ↦ ?_
    exact (𝒮.continuous_fn t).congr fun x ↦ (fn_ret hA t.property x).symm
  exact continuous_subtypeVal.comp hr

/-- If `A` is the increasing union of closed sets `A n`, the points `ret (A n) x` converge to
`ret A x`. -/
theorem exists_ret_mem {A : ℕ → Set X} (hA : ∀ n, 𝒮.Closed (A n)) (hmono : Monotone A) (x : X)
    {O : Set X} (hO : IsOpen O) (hx : 𝒮.ret (⋃ n, A n) x ∈ O) (m : ℕ) :
    ∃ n ≥ m, 𝒮.ret (A n) x ∈ O := by
  by_contra! hcon
  have hU : 𝒮.Closed (⋃ n, A n) := 𝒮.closed_iUnion hA hmono.directed_le
  obtain ⟨z, hz, hcl⟩ := (hO.isClosed_compl.isCompact.inter_left isClosed_closure
    (s := closure (⋃ n, A n))).exists_mapClusterPt_of_frequently (l := atTop)
      (f := fun n ↦ 𝒮.ret (A n) x) (Eventually.frequently (by
        filter_upwards [eventually_ge_atTop m] with n hn
        exact ⟨closure_mono (subset_iUnion A n) (ret_mem (hA n) x), hcon n hn⟩))
  apply hz.2
  rwa [← ret_eq hU hz.1 fun t ht ↦ ?_]
  obtain ⟨k, hk⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion ht
  have h1 : MapClusterPt (𝒮.fn t z) atTop fun n ↦ 𝒮.fn t (𝒮.ret (A n) x) :=
    hcl.continuousAt_comp (𝒮.continuous_fn t).continuousAt
  have h2 : Tendsto (fun n ↦ 𝒮.fn t (𝒮.ret (A n) x)) atTop (𝓝 (𝒮.fn t x)) :=
    tendsto_const_nhds.congr' (by
      filter_upwards [eventually_ge_atTop k] with n hn
      exact (fn_ret (hA n) (hk.trans (hmono hn)) x).symm)
  exact eq_of_nhds_neBot (h1.neBot.mono (inf_le_inf_left _ h2))

end System

end TopologyByExample.OpenProblems.Resolved.Retractions

end
