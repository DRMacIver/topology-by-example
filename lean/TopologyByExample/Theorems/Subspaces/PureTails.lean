/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Order.Zorn

/-!
# Failure of normality in the presence of pure tails

A pure tail in a countable product of one-point compactifications of
discrete spaces starts with a finite string of points at infinity. All
subsequent coordinates are ordinary labels. Sufficiently many choices
of finite initial strings at height zero, together with compatible tails
at arbitrarily large heights, preclude normality in any subspace
omitting the constant point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Subspaces.PureTails

variable {X : ℕ → Type*}

/-- The point of height `j` obtained by leaving the first `j` coordinates blank. -/
def point (j : ℕ) (p : ∀ i, X i) : ∀ i, OnePoint (X i) :=
  fun i ↦ if i < j then OnePoint.infty else (p i : OnePoint (X i))

private theorem zero_apply (p : ∀ i, X i) (i : ℕ) :
    point 0 p i = (p i : OnePoint (X i)) :=
  ite_eq_right (Nat.not_lt_zero _)

variable {Y : Set (∀ i, OnePoint (X i))} {B : ∀ i, Set (X i)}

/-- All finite initial strings from the indicated sets of labels extend
to members of the space at height zero. -/
def RealizesPrefixes (Y : Set (∀ i, OnePoint (X i))) (B : ∀ i, Set (X i)) : Prop :=
  ∀ p : ∀ i, X i, (∀ i, p i ∈ B i) → ∀ n : ℕ,
    ∃ q, point 0 q ∈ Y ∧ ∀ i < n, q i = p i

-- A maximal family of paths distinct at every coordinate cannot be
-- countable, since its labels at every coordinate could then be avoided.
private theorem disjoint_paths
    (hf : ∀ A : ∀ i, Set (X i), (∀ i, (A i).Countable) →
      ∃ p, point 0 p ∈ Y ∧ ∀ i, p i ∈ B i ∧ p i ∉ A i) :
    ∃ D : Set (∀ i, X i), ¬D.Countable ∧
      (∀ p ∈ D, point 0 p ∈ Y ∧ ∀ i, p i ∈ B i) ∧
      ∀ i, InjOn (fun p ↦ p i) D := by
  let F := {D : Set (∀ i, X i) |
    (∀ p ∈ D, point 0 p ∈ Y ∧ ∀ i, p i ∈ B i) ∧ ∀ i, InjOn (fun p ↦ p i) D}
  have chain (c : Set (Set (∀ i, X i))) (hc : c ⊆ F) (h : IsChain (· ⊆ ·) c) :
      ∃ s ∈ F, ∀ t ∈ c, t ⊆ s := by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · intro p hp
      obtain ⟨t, ht, hpt⟩ := mem_sUnion.mp hp
      exact (hc ht).1 p hpt
    · intro i p hp q hq he
      obtain ⟨s, hs, hps⟩ := mem_sUnion.mp hp
      obtain ⟨t, ht, hqt⟩ := mem_sUnion.mp hq
      rcases h.total hs ht with hst | hts
      · exact (hc ht).2 i (hst hps) hqt he
      · exact (hc hs).2 i hps (hts hqt) he
  obtain ⟨D, hd, hmax⟩ := zorn_subset F chain
  refine ⟨D, fun hcount ↦ ?_, hd⟩
  obtain ⟨p, hp, hp'⟩ := hf (fun i ↦ (fun q ↦ q i) '' D) fun _ ↦ hcount.image _
  have hne : p ∉ D := fun h ↦ (hp' 0).2 (mem_image_of_mem _ h)
  have hins : insert p D ∈ F := by
    refine ⟨?_, fun i ↦ (injOn_insert hne).mpr ⟨hd.2 i, (hp' i).2⟩⟩
    rintro q (rfl | hq)
    · exact ⟨hp, fun i ↦ (hp' i).1⟩
    · exact hd.1 q hq
  exact hne (hmax hins (subset_insert p D) (mem_insert p D))

section Topological

variable [∀ i, TopologicalSpace (X i)] [∀ i, DiscreteTopology (X i)]

private theorem closed_paths (hp : (fun _ ↦ OnePoint.infty) ∉ Y) {D : Set (∀ i, X i)}
    (hi : ∀ i, InjOn (fun p ↦ p i) D) :
    IsClosed {y : Y | y.val ∈ point 0 '' D} := by
  apply isClosed_of_closure_subset
  intro x hx
  have hne : x.val ≠ fun _ ↦ OnePoint.infty := fun h ↦ hp (h ▸ x.property)
  obtain ⟨j, hj⟩ := not_forall.mp (fun h ↦ hne (funext h))
  obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hj
  let U := {y : Y | y.val j = (a : OnePoint (X j))}
  let A := {y : Y | y.val ∈ point 0 '' D}
  have hu : IsOpen U := by
    have h : IsOpen ({(a : OnePoint (X j))} : Set (OnePoint (X j))) := by
      rw [← image_singleton]
      exact OnePoint.isOpen_image_coe.mpr (isOpen_discrete _)
    have hcont : Continuous (fun y : Y ↦ y.val j) :=
      (continuous_apply j).comp continuous_subtypeVal
    exact h.preimage hcont
  have hxu : x ∈ U := ha.symm
  have hsub : (U ∩ A).Subsingleton := by
    rintro y ⟨hy, q, hq, hqy⟩ w ⟨hw, r, hr, hrw⟩
    have hqr : point 0 q j = point 0 r j := by rw [hqy, hrw]; exact hy.trans hw.symm
    rw [zero_apply, zero_apply] at hqr
    have heq : q = r := hi j hq hr (OnePoint.coe_injective hqr)
    exact Subtype.ext (hqy.symm.trans ((congrArg (point 0) heq).trans hrw))
  have hx' : x ∈ closure (U ∩ A) := by
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨y, ⟨hyv, hyu⟩, hya⟩ := mem_closure_iff.mp hx _ (hv.inter hu) ⟨hxv, hxu⟩
    exact ⟨y, hyv, hyu, hya⟩
  exact (hsub.finite.isClosed.closure_eq.subset hx').2

private theorem separation [NormalSpace ↥Y] (hp : (fun _ ↦ OnePoint.infty) ∉ Y)
    {D : Set (∀ i, X i)}
    (hd : ∀ p ∈ D, point 0 p ∈ Y) (hi : ∀ i, InjOn (fun p ↦ p i) D) :
    ∃ U V : Set (∀ i, OnePoint (X i)), IsOpen U ∧ IsOpen V ∧
      (∀ p ∈ D, point 0 p ∈ U) ∧ (∀ y ∈ Y, y 0 = OnePoint.infty → y ∈ V) ∧
      ∀ y ∈ Y, y ∈ U → y ∉ V := by
  let F := {y : Y | y.val 0 = OnePoint.infty}
  have hc : IsClosed F :=
    isClosed_singleton.preimage ((continuous_apply 0).comp continuous_subtypeVal)
  have he : Disjoint {y : Y | y.val ∈ point 0 '' D} F := by
    refine disjoint_left.mpr fun y hy h ↦ ?_
    obtain ⟨p, -, hpy⟩ := hy
    change y.val 0 = _ at h
    rw [← hpy, zero_apply] at h
    exact OnePoint.coe_ne_infty _ h
  obtain ⟨U, V, hu, hv, hU, hV, disj⟩ := normal_separation (closed_paths hp hi) hc he
  obtain ⟨U', hu', rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hu
  obtain ⟨V', hv', rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hv
  refine ⟨U', V', hu', hv', fun p h ↦ ?_, fun y hy he ↦ ?_, fun y hy h ↦ ?_⟩
  · exact hU (show (⟨_, hd p h⟩ : Y) ∈ _ from mem_image_of_mem (point 0) h)
  · exact hV (show (⟨y, hy⟩ : Y) ∈ F from he)
  · exact disjoint_left.mp disj (show (⟨y, hy⟩ : Y) ∈ Subtype.val ⁻¹' U' from h)

omit [∀ i, DiscreteTopology (X i)] in
private theorem many_prefixes {D : Set (∀ i, X i)} (hd : ¬D.Countable)
    {U : Set (∀ i, OnePoint (X i))} (hu : IsOpen U) (hU : ∀ p ∈ D, point 0 p ∈ U) :
    ∃ k : ℕ, ∃ T ⊆ D, T.Infinite ∧
      ∀ p ∈ T, ∀ q, (∀ i < k, q i = p i) → point 0 q ∈ U := by
  let A (k : ℕ) := {p ∈ D | ∀ q : ∀ i, X i, (∀ i < k, q i = p i) → point 0 q ∈ U}
  have cov : D ⊆ ⋃ k, A k := by
    intro p hp
    obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.mp hu _ (hU p hp)
    refine mem_iUnion.mpr ⟨I.sup id + 1, hp, fun q hq ↦ hsub fun i hi ↦ ?_⟩
    have h : i < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    rw [zero_apply, hq i h, ← zero_apply]
    exact (hv i hi).2
  have hex : ∃ k, (A k).Infinite := by
    by_contra! h
    exact hd ((countable_iUnion fun k ↦ (h k).countable).mono cov)
  obtain ⟨k, hk⟩ := hex
  exact ⟨k, A k, fun _ h ↦ h.1, hk, fun _ h ↦ h.2⟩

-- The finitely many tests on blank coordinates at the high point
-- rule out only finitely many of the disjoint low paths.
private theorem avoid_exclusions {T : Set (∀ i, X i)} (ht : T.Infinite)
    (hi : ∀ i, InjOn (fun p ↦ p i) T)
    {J : Finset ℕ} {v : ∀ i, Set (OnePoint (X i))} {j : ℕ} {p : ∀ i, X i}
    (hv : ∀ i ∈ J, IsOpen (v i) ∧ point j p i ∈ v i) :
    ∃ q ∈ T, ∀ i ∈ J, i < j → (q i : OnePoint (X i)) ∈ v i := by
  let A := ↑J ∩ Iio j
  let bad (i) := {q ∈ T | (q i : OnePoint (X i)) ∉ v i}
  have hf (i) (h : i ∈ A) : (bad i).Finite := by
    obtain ⟨ho, hp⟩ := hv i h.1
    rw [point, ite_eq_left (show i < j from h.2)] at hp
    have hfin := ((OnePoint.isOpen_iff_of_mem hp).mp ho).2.finite_of_discrete
    exact Set.Finite.of_finite_image (hfin.subset (image_subset_iff.mpr fun _ h ↦ h.2))
      ((hi i).mono fun _ h ↦ h.1)
  have hA : A.Finite := J.finite_toSet.subset inter_subset_left
  obtain ⟨q, hq, h⟩ := ht.exists_notMem_finite (hA.biUnion hf)
  exact ⟨q, hq, fun i hi hij ↦ of_not_not fun h' ↦
    h (mem_iUnion₂.mpr ⟨i, ⟨hi, hij⟩, hq, h'⟩)⟩

/-- A subspace of the punctured product is nonnormal if it realizes all finite prefixes
from a family of label sets, has height-zero members there avoiding any
countably many labels per coordinate, and has compatible members at
arbitrarily large heights. -/
theorem not_normalSpace_of_prefixes (hp : (fun _ ↦ OnePoint.infty) ∉ Y) (hr : RealizesPrefixes Y B)
    (hf : ∀ A : ∀ i, Set (X i), (∀ i, (A i).Countable) →
      ∃ p, point 0 p ∈ Y ∧ ∀ i, p i ∈ B i ∧ p i ∉ A i)
    (hh : ∀ k : ℕ, ∃ j ≥ k, ∃ p, point j p ∈ Y ∧ ∀ i ≥ j, p i ∈ B i) :
    ¬NormalSpace ↥Y := by
  intro hnormal
  obtain ⟨D, hd, hdY, hi⟩ := disjoint_paths hf
  obtain ⟨U, V, hu, hv, hU, hV, hsep⟩ := separation hp (fun p h ↦ (hdY p h).1) hi
  obtain ⟨k, T, hTD, ht, htU⟩ := many_prefixes hd hu hU
  obtain ⟨j, hj, p, hpY, hpB⟩ := hh (k + 1)
  have hblank : point j p 0 = OnePoint.infty :=
    ite_eq_left (Nat.zero_lt_of_lt hj)
  obtain ⟨J, v, hv', hsub⟩ := isOpen_pi_iff.mp hv _ (hV _ hpY hblank)
  obtain ⟨q, hq, havoid⟩ := avoid_exclusions ht (fun i ↦ (hi i).mono hTD) hv'
  let r (i) := if i < j then q i else p i
  have hrB (i) : r i ∈ B i := by
    unfold r
    split_ifs with h
    · exact (hdY q (hTD hq)).2 i
    · exact hpB i (le_of_not_gt h)
  obtain ⟨s, hs, hs'⟩ := hr r hrB (max k (J.sup id + 1))
  apply hsep _ hs
  · refine htU q hq s fun i h ↦ ?_
    rw [hs' i (h.trans_le (le_max_left _ _))]
    exact ite_eq_left (h.trans hj)
  · refine hsub fun i hi ↦ ?_
    have h : i < J.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    rw [zero_apply, hs' i (h.trans_le (le_max_right _ _))]
    by_cases hij : i < j
    · rw [show r i = q i from ite_eq_left hij]
      exact havoid i hi hij
    · rw [show r i = p i from ite_eq_right hij, ← show point j p i = _ from ite_eq_right hij]
      exact (hv' i hi).2

end Topological

variable {U : ∀ i, Ultrafilter (X i)}

/-- At height `j`, the space meets every tail box whose factors belong
to the chosen ultrafilters from coordinate `j` onward. -/
def MeetsBoxes (Y : Set (∀ i, OnePoint (X i))) (U : ∀ i, Ultrafilter (X i)) (j : ℕ) : Prop :=
  ∀ A : ∀ i, Set (X i), (∀ i ≥ j, A i ∈ U i) →
    ∃ p, point j p ∈ Y ∧ ∀ i ≥ j, p i ∈ A i

/-- At coordinate `n`, intersections indexed by all strings of labels
at the earlier coordinates preserve membership in the ultrafilter. -/
def CompleteForPrefixes (U : ∀ i, Ultrafilter (X i)) : Prop :=
  ∀ n, ∀ A : (∀ i : Fin n, X i.val) → Set (X n),
    (∀ p, A p ∈ U n) → (⋂ p, A p) ∈ U n

private abbrev Stem (X : ℕ → Type*) (n : ℕ) := ∀ i : Fin n, X i.val

private theorem earlier_inter (h : CompleteForPrefixes U) (q : ∀ i, X i) {n i : ℕ}
    (hni : n < i) (A : X n → Set (X i)) (ha : ∀ a, A a ∈ U i) : (⋂ a, A a) ∈ U i := by
  let j : Fin i := ⟨n, hni⟩
  have hm := h i (fun p ↦ A (p j)) fun p ↦ ha (p j)
  refine Filter.mem_of_superset hm fun x hx ↦ mem_iInter.mpr fun a ↦ ?_
  have h' := mem_iInter.mp hx (Function.update (fun b : Fin i ↦ q b.val) j a)
  rwa [Function.update_self] at h'

private def productive (Y : Set (∀ i, OnePoint (X i))) (U : ∀ i, Ultrafilter (X i))
    {n : ℕ} (p : Stem X n) : Prop :=
  ∀ A : ∀ i, Set (X i), (∀ i ≥ n, A i ∈ U i) →
    ∃ q, point 0 q ∈ Y ∧ (∀ i (h : i < n), q i = p ⟨i, h⟩) ∧ ∀ i ≥ n, q i ∈ A i

private def extendsBy (Y : Set (∀ i, OnePoint (X i))) {n : ℕ} (p : Stem X n)
    (a : X n) (A : ∀ i, Set (X i)) : Prop :=
  ∃ q, point 0 q ∈ Y ∧ (∀ i (h : i < n), q i = p ⟨i, h⟩) ∧ q n = a ∧
    ∀ i > n, q i ∈ A i

private def successors (Y : Set (∀ i, OnePoint (X i))) (U : ∀ i, Ultrafilter (X i))
    {n : ℕ} (p : Stem X n) :=
  {a : X n | ∀ A : ∀ i, Set (X i), (∀ i > n, A i ∈ U i) → extendsBy Y p a A}

-- Intersect the obstructing boxes at each later coordinate. If the bad
-- next labels were large, this would witness failure of productivity.
private theorem successors_mem (h : CompleteForPrefixes U) (q : ∀ i, X i)
    {n : ℕ} {p : Stem X n} (hp : productive Y U p) : successors Y U p ∈ U n := by
  classical
  by_contra hh
  have hex (a : X n) : ∃ A : ∀ i, Set (X i), (∀ i > n, A i ∈ U i) ∧
      (a ∉ successors Y U p → ¬extendsBy Y p a A) := by
    by_cases ha : a ∈ successors Y U p
    · exact ⟨fun _ ↦ univ, fun _ _ ↦ Filter.univ_mem, fun h' ↦ (h' ha).elim⟩
    · change ¬∀ A : ∀ i, Set (X i), (∀ i > n, A i ∈ U i) → extendsBy Y p a A at ha
      obtain ⟨A, hA⟩ := not_forall.mp ha
      obtain ⟨ha', hbad⟩ := not_imp.mp hA
      exact ⟨A, ha', fun _ ↦ hbad⟩
  choose A hA hbad using hex
  let L (i) := ⋂ a, A a i
  let B := Function.update L n (successors Y U p)ᶜ
  have hB (i) (hi : n ≤ i) : B i ∈ U i := by
    rcases hi.eq_or_lt with rfl | hni
    · rw [show B n = _ from Function.update_self ..]
      exact Ultrafilter.compl_mem_iff_notMem.mpr hh
    · rw [show B i = L i from Function.update_of_ne hni.ne' _ _]
      exact earlier_inter h q hni (fun a ↦ A a i) fun a ↦ hA a i hni
  obtain ⟨x, hx, hxp, hxb⟩ := hp B hB
  have hn := hxb n le_rfl
  rw [show B n = _ from Function.update_self ..] at hn
  refine hbad (x n) hn ⟨x, hx, hxp, rfl, fun i hni ↦ ?_⟩
  have hi := hxb i hni.le
  rw [show B i = L i from Function.update_of_ne hni.ne' _ _] at hi
  exact mem_iInter.mp hi (x n)

-- One simultaneous choice at each coordinate works for every productive
-- earlier prefix. Induction then realizes all prefixes from those sets.
private theorem prefix_sets (h : CompleteForPrefixes U) (h0 : MeetsBoxes Y U 0) :
    ∃ B : ∀ i, Set (X i), (∀ i, B i ∈ U i) ∧ RealizesPrefixes Y B := by
  obtain ⟨q, -, -⟩ := h0 (fun _ ↦ univ) fun _ _ ↦ Filter.univ_mem
  let L (n) (p : Stem X n) := {a | productive Y U p → a ∈ successors Y U p}
  let B (n) := ⋂ p, L n p
  have hB (n) : B n ∈ U n := by
    refine h n (L n) fun p ↦ ?_
    by_cases hp : productive Y U p
    · exact Filter.mem_of_superset (successors_mem h q hp) fun _ ha _ ↦ ha
    · exact Filter.mem_of_superset Filter.univ_mem fun _ _ h' ↦ (hp h').elim
  refine ⟨B, hB, fun x hx n ↦ ?_⟩
  have hprod (m : ℕ) : productive Y U (n := m) (fun i ↦ x i.val) := by
    induction m with
    | zero =>
      intro A hA
      obtain ⟨p, hp, hpA⟩ := h0 A hA
      exact ⟨p, hp, fun i hi ↦ (Nat.not_lt_zero i hi).elim, hpA⟩
    | succ m ih =>
      intro A hA
      have hnext : x m ∈ successors Y U (n := m) (fun i ↦ x i.val) :=
        mem_iInter.mp (hx m) _ ih
      obtain ⟨p, hp, hpm, hm, hpA⟩ := hnext A hA
      refine ⟨p, hp, fun i hi ↦ ?_, hpA⟩
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hlt
      · exact hm
      · exact hpm i hlt
  obtain ⟨p, hp, hp', -⟩ := hprod n (fun _ ↦ univ) fun _ _ ↦ Filter.univ_mem
  exact ⟨p, hp, hp'⟩

private theorem avoids_countable {α : Type*} (u : Ultrafilter α)
    [CountableInterFilter (u : Filter α)] (hf : (u : Filter α) ≤ cofinite)
    {A : Set α} (ha : A.Countable) : Aᶜ ∈ u := by
  have hm : (⋂ a ∈ A, ({a} : Set α)ᶜ) ∈ (u : Filter α) :=
    (countable_bInter_mem ha).mpr fun a _ ↦ hf (finite_singleton a).compl_mem_cofinite
  exact Filter.mem_of_superset hm fun x hx h ↦ mem_iInter₂.mp hx x h rfl

/-- Suppose each discrete factor carries a countably complete free
ultrafilter, also closed under intersections indexed by all earlier
prefixes. If a subspace of the punctured product meets all ultrafilter
boxes at height zero and at arbitrarily large heights, it cannot be normal.
Such ultrafilters exist only if there is a measurable cardinal. -/
theorem not_normalSpace_of_boxes [∀ i, TopologicalSpace (X i)] [∀ i, DiscreteTopology (X i)]
    (U : ∀ i, Ultrafilter (X i)) [∀ i, CountableInterFilter (U i : Filter (X i))]
    (hf : ∀ i, (U i : Filter (X i)) ≤ cofinite) (h : CompleteForPrefixes U)
    (hp : (fun _ ↦ OnePoint.infty) ∉ Y) (h0 : MeetsBoxes Y U 0)
    (hh : ∀ k : ℕ, ∃ j ≥ k, MeetsBoxes Y U j) : ¬NormalSpace ↥Y := by
  obtain ⟨B, hB, hr⟩ := prefix_sets h h0
  refine not_normalSpace_of_prefixes hp hr ?_ ?_
  · intro A ha
    obtain ⟨p, hpy, hpa⟩ := h0 (fun i ↦ B i ∩ (A i)ᶜ) fun i _ ↦
      Filter.inter_mem (hB i) (avoids_countable (U i) (hf i) (ha i))
    exact ⟨p, hpy, fun i ↦ hpa i (Nat.zero_le _)⟩
  · intro k
    obtain ⟨j, hj, hbox⟩ := hh k
    exact ⟨j, hj, hbox B (fun i _ ↦ hB i)⟩

end TopologyByExample.Subspaces.PureTails
