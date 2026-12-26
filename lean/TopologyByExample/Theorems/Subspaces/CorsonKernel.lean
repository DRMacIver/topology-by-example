/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin062
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Card
import Mathlib.Order.Zorn

/-!
# Closed discrete kernels in subspaces of Corson compacta

For a neighbourhood assignment, each selected point creates countably many
requests to cover other points. A request can be processed by adding a finite
set of new centres and passing any uncovered targets to countably many requests
of smaller rank at those targets. Scheduling these requests ensures that a
closed discrete selection can be extended while keeping every accumulation
point covered. Zorn's lemma then gives a kernel.

For a Corson compactum use finite coordinate tests. Tests satisfied by zero
are handled by compactness, since if the open sets they specify fail to cover,
a missed point has countable support and witnesses only countably many
possible failing tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

namespace CorsonKernel

variable {Y Q : Type*} {N : Y → Set Y}

private def Covered (N : Y → Set Y) (D : Set Y) (x : Y) : Prop :=
  ∃ d ∈ D, x ∈ N d

private theorem Covered.mono {A B : Set Y} {x : Y} (h : Covered N A x) (hs : A ⊆ B) :
    Covered N B x := by
  obtain ⟨d, hd, hx⟩ := h
  exact ⟨d, hs hd, hx⟩

/-- New centres must be outside all neighbourhoods of previous centres. -/
private def Extends (N : Y → Set Y) (A B : Set Y) : Prop :=
  A ⊆ B ∧ ∀ x ∈ B, Covered N A x → x ∈ A

private theorem Extends.refl (N : Y → Set Y) (A : Set Y) : Extends N A A :=
  ⟨Subset.rfl, fun _ hx _ ↦ hx⟩

private theorem Extends.trans {A B C : Set Y} (h : Extends N A B) (k : Extends N B C) :
    Extends N A C :=
  ⟨h.1.trans k.1, fun x hx hc ↦ h.2 x (k.2 x hx (hc.mono h.1)) hc⟩

private theorem extends_iUnion {ι : Type*} {D : ι → Set Y}
    (h : ∀ i j, Extends N (D i) (D j) ∨ Extends N (D j) (D i)) (i : ι) :
    Extends N (D i) (⋃ j, D j) := by
  refine ⟨subset_iUnion _ _, fun x hx hc ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hx
  exact (h i j).elim (fun e ↦ e.2 x hj hc) (fun e ↦ e.1 hj)

variable [TopologicalSpace Y]

/-- Each target issues a local test. A selected point passing this test asks for
coverage of a set containing the target. -/
private structure Requests (N : Y → Set Y) (Q : Type*) where
  ask : Y → Set Q
  target : Q → Set Y
  rank : Q → Y → ℕ
  countable : ∀ d, (ask d).Countable
  localTest : ∀ y, ∃ q, y ∈ target q ∧ {d | q ∈ ask d} ∈ 𝓝 y
  process : ∀ (D : Set Y) (q : Q), ∃ (A : Set Y) (S : Set Q),
    A.Finite ∧ (∀ a ∈ A, ¬Covered N D a) ∧ S.Countable ∧
      ∀ y ∈ target q, ¬Covered N (D ∪ A) y →
        ∃ r ∈ S, y ∈ target r ∧ rank r y < rank q y

private def Sticky (R : Requests N Q) (D : Set Y) : Prop :=
  ∀ d ∈ D, ∀ q ∈ R.ask d, ∀ y ∈ R.target q, Covered N D y

private def AllClosed (D : Set Y) : Prop := ∀ A ⊆ D, IsClosed A

private theorem AllClosed.union_finite [T1Space Y] {D A : Set Y}
    (h : AllClosed D) (ha : A.Finite) : AllClosed (D ∪ A) := by
  intro B hb
  rw [← inter_eq_left.mpr hb, inter_union_distrib_left]
  exact (h _ inter_subset_right).union (ha.inter_of_right _).isClosed

/-- A sticky union is closed discrete when each centre occurs at a closed discrete stage. -/
private theorem allClosed_of_sticky {R : Requests N Q} {D : Set Y}
    (ho : ∀ d, IsOpen (N d)) (hs : Sticky R D)
    (hl : ∀ d ∈ D, ∃ E, d ∈ E ∧ Extends N E D ∧ AllClosed E) : AllClosed D := by
  intro A ha
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨q, hxq, hq⟩ := R.localTest x
  obtain ⟨a, hqa, haa⟩ := mem_closure_iff_nhds.mp hx _ hq
  obtain ⟨d, hd, hxd⟩ := hs a (ha haa) q hqa x hxq
  obtain ⟨E, he, hED, hc⟩ := hl d hd
  have hsub : N d ∩ A ⊆ E := fun y hy ↦ hED.2 y (ha hy.2) ⟨d, he, hy.1⟩
  exact ((hc _ hsub).closure_subset ((ho d).inter_closure ⟨hxd, hx⟩)).2

private theorem maximal_sticky (R : Requests N Q) (ho : ∀ d, IsOpen (N d)) :
    ∃ D, Sticky R D ∧ AllClosed D ∧
      ∀ E, Sticky R E → AllClosed E → Extends N D E → E ⊆ D := by
  let P := {D : Set Y // Sticky R D ∧ AllClosed D}
  let rel (A B : P) := Extends N A.val B.val
  have bound : ∀ c, IsChain rel c → ∃ ub, ∀ a ∈ c, rel a ub := by
    intro c hc
    let D (a : c) := a.val.val
    have h (i : c) : Extends N (D i) (⋃ j, D j) := by
      apply extends_iUnion
      intro a b
      by_cases he : a.val = b.val
      · exact Or.inl ((Subtype.ext he : a = b) ▸ Extends.refl N (D a))
      exact hc a.property b.property he
    have hs : Sticky R (⋃ j, D j) := by
      intro d hd q hq y hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hd
      exact (i.val.property.1 d hi q hq y hy).mono (h i).1
    have ha : AllClosed (⋃ j, D j) := by
      refine allClosed_of_sticky ho hs fun d hd ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp hd
      exact ⟨D i, hi, h i, i.val.property.2⟩
    exact ⟨⟨_, hs, ha⟩, fun a ha ↦ h ⟨a, ha⟩⟩
  obtain ⟨D, hm⟩ := exists_maximal_of_chains_bounded bound fun h k ↦ Extends.trans h k
  exact ⟨D.val, D.property.1, D.property.2, fun E hs ha he ↦
    (show Extends N E D.val from hm ⟨E, hs, ha⟩ he).1⟩

/-- At the next stage, process the request with index `n.unpair.2` generated at
stage `n.unpair.1`. This reaches every request after finitely many steps. -/
private def stages (start : Set Y × Set Q) (step : Set Y → Q → Set Y × Set Q)
    (list : Set Q → ℕ → Q) : ℕ → Set Y × Set Q
  | 0 => start
  | n + 1 => step (stages start step list n).1
      (list (stages start step list n.unpair.1).2 n.unpair.2)
termination_by n => n
decreasing_by
  · exact n.lt_succ_self
  · exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

private theorem enumerate [Nonempty Q] :
    ∃ list : Set Q → ℕ → Q, ∀ S, S.Countable → S ⊆ range (list S) := by
  classical
  choose list h using fun S : Set Q ↦ show ∃ f : ℕ → Q, S.Countable → S ⊆ range f by
    by_cases hc : S.Countable ∧ S.Nonempty
    · obtain ⟨f, hf⟩ := hc.1.exists_eq_range hc.2
      exact ⟨f, fun _ ↦ hf.subset⟩
    exact ⟨fun _ ↦ Classical.arbitrary Q, fun hs q hq ↦ (hc ⟨hs, q, hq⟩).elim⟩
  exact ⟨list, h⟩

private theorem advance (R : Requests N Q) (D : Set Y) (q : Q) :
    ∃ p : Set Y × Set Q, Extends N D p.1 ∧ (p.1 \ D).Finite ∧ p.2.Countable ∧
      (∀ d ∈ p.1 \ D, R.ask d ⊆ p.2) ∧
      ∀ y ∈ R.target q, ¬Covered N p.1 y →
        ∃ r ∈ p.2, y ∈ R.target r ∧ R.rank r y < R.rank q y := by
  obtain ⟨A, S, ha, hnew, hs, ht⟩ := R.process D q
  have hsub : (D ∪ A) \ D ⊆ A := fun _ hx ↦ hx.1.resolve_left hx.2
  refine ⟨(D ∪ A, S ∪ ⋃ d ∈ A, R.ask d), ⟨subset_union_left, ?_⟩, ha.subset hsub,
    hs.union (ha.countable.biUnion fun d _ ↦ R.countable d), ?_, ?_⟩
  · intro x hx hc
    exact hx.resolve_right fun h ↦ hnew _ h hc
  · exact fun d hd ↦ (subset_biUnion_of_mem (hsub hd)).trans subset_union_right
  · intro y hy hn
    obtain ⟨r, hr, ht'⟩ := ht y hy hn
    exact ⟨r, Or.inl hr, ht'⟩

private theorem enlarge [Nonempty Q] [T1Space Y] {R : Requests N Q}
    (ho : ∀ d, IsOpen (N d)) {D : Set Y} (hs : Sticky R D) (hc : AllClosed D)
    {x : Y} (hx : ¬Covered N D x) :
    ∃ E, Sticky R E ∧ AllClosed E ∧ Extends N D E ∧ x ∈ E := by
  classical
  choose step hstep using advance R
  obtain ⟨list, hlist⟩ := enumerate (Q := Q)
  let p := stages (D ∪ {x}, R.ask x) step list
  have hzero : p 0 = (D ∪ {x}, R.ask x) := by simp [p, stages]
  have hnext (n : ℕ) :
      p (n + 1) = step (p n).1 (list (p n.unpair.1).2 n.unpair.2) := by
    simp [p, stages]
  have ha (n : ℕ) : Extends N (p n).1 (p (n + 1)).1 ∧
      ((p (n + 1)).1 \ (p n).1).Finite ∧ (p (n + 1)).2.Countable ∧
      (∀ d ∈ (p (n + 1)).1 \ (p n).1, R.ask d ⊆ (p (n + 1)).2) ∧
      ∀ y ∈ R.target (list (p n.unpair.1).2 n.unpair.2), ¬Covered N (p (n + 1)).1 y →
        ∃ r ∈ (p (n + 1)).2, y ∈ R.target r ∧
          R.rank r y < R.rank (list (p n.unpair.1).2 n.unpair.2) y := by
    rw [hnext]
    exact hstep _ _
  have hcount (n : ℕ) : (p n).2.Countable := by
    cases n with
    | zero => rw [hzero]; exact R.countable _
    | succ n => exact (ha n).2.2.1
  have hle (i j : ℕ) (h : i ≤ j) : Extends N (p i).1 (p j).1 := by
    induction j, h using Nat.le_induction with
    | base => exact Extends.refl _ _
    | succ j _ ih => exact ih.trans (ha j).1
  let E := ⋃ n, (p n).1
  have he (n : ℕ) : Extends N (p n).1 E := extends_iUnion (D := fun i ↦ (p i).1)
    (fun i j ↦ (le_total i j).imp (hle i j) (hle j i)) n
  have hD : Extends N D E := by
    apply Extends.trans _ (he 0)
    rw [hzero]
    refine ⟨subset_union_left, fun y hy h ↦ ?_⟩
    exact hy.resolve_right fun he ↦ hx ((show y = x from he) ▸ h)
  have hsolve (k : ℕ) : ∀ n q, q ∈ (p n).2 →
      ∀ y ∈ R.target q, R.rank q y = k → Covered N E y := by
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      intro n q hq y hy hr
      obtain ⟨j, rfl⟩ := hlist _ (hcount n) hq
      by_contra h
      have ht := (ha (Nat.pair n j)).2.2.2.2
      rw [Nat.unpair_pair] at ht
      obtain ⟨r, hmem, hyr, hlt⟩ := ht y hy fun hc' ↦ h (hc'.mono (he _).1)
      exact h (ih _ (hlt.trans_eq hr) _ _ hmem _ hyr rfl)
  have hs' : Sticky R E := by
    intro d hd q hq y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hd
    induction n with
    | zero =>
      rw [hzero] at hn
      rcases hn with hd' | (hd' : d = x)
      · exact (hs d hd' q hq y hy).mono hD.1
      exact hsolve _ 0 q (by rw [hzero, ← hd']; exact hq) y hy rfl
    | succ n ih =>
      by_cases hm : d ∈ (p n).1
      · exact ih hm
      exact hsolve _ _ q ((ha n).2.2.2.1 d ⟨hn, hm⟩ hq) y hy rfl
  have hclosed (n : ℕ) : AllClosed (p n).1 := by
    induction n with
    | zero => rw [hzero]; exact hc.union_finite (finite_singleton x)
    | succ n ih =>
      rw [← union_sdiff_cancel (ha n).1.1]
      exact ih.union_finite (ha n).2.1
  refine ⟨E, hs', allClosed_of_sticky ho hs' ?_, hD,
    (he 0).1 (by rw [hzero]; exact Or.inr rfl)⟩
  intro d hd
  obtain ⟨n, hn⟩ := mem_iUnion.mp hd
  exact ⟨_, hn, he n, hclosed n⟩

private theorem kernel [Nonempty Q] [T1Space Y] (R : Requests N Q)
    (hn : ∀ d, d ∈ N d ∧ IsOpen (N d)) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ := by
  obtain ⟨D, hs, hc, hmax⟩ := maximal_sticky R fun d ↦ (hn d).2
  refine ⟨D, hc D Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr ?_,
    eq_univ_of_forall fun x ↦ ?_⟩
  · exact fun A hA ↦ ⟨A, hc A hA, inter_eq_left.mpr hA⟩
  · by_cases h : Covered N D x
    · obtain ⟨d, hd, hx⟩ := h
      exact mem_iUnion₂.mpr ⟨d, hd, hx⟩
    obtain ⟨E, hs', hc', he, hx⟩ := enlarge (fun d ↦ (hn d).2) hs hc h
    exact mem_iUnion₂.mpr ⟨x, hmax E hs' hc' he hx, (hn x).1⟩

/-- The set `B` consists of tests true at the default value. Only countably many
test outcomes can differ from this default at any given point. -/
private theorem kernel_of_tests [T1Space Y] {K I : Type*} [TopologicalSpace K] [CompactSpace K]
    (hn : ∀ d, d ∈ N d ∧ IsOpen (N d)) {f : Y → K} (hf : Continuous f)
    (U : I → Set K) (ho : ∀ i, IsOpen (U i)) (B : Set I)
    (hp : ∀ k, {i | i ∉ B ∧ k ∈ U i}.Countable)
    (hm : ∀ k, {i | i ∈ B ∧ k ∉ U i}.Countable)
    (F : Y → Set I) (hfin : ∀ y, (F y).Finite) (hmem : ∀ y i, i ∈ F y → f y ∈ U i)
    (hsub : ∀ y z, (∀ i ∈ F y, f z ∈ U i) → z ∈ N y) :
    ∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ := by
  let ask (d : Y) := {q : Set I | q.Finite ∧ q ⊆ {i | i ∉ B ∧ f d ∈ U i}}
  let target (q : Set I) := {y | q ⊆ F y ∧ F y \ q ⊆ B}
  let rank (q : Set I) (y : Y) := (F y \ q).ncard
  refine kernel (Q := Set I)
    ⟨ask, target, rank, fun d ↦ countable_ofPred_finite_subset (hp (f d)), ?_, ?_⟩ hn
  · intro y
    let q := F y \ B
    have hq : q.Finite := (hfin y).subset sdiff_subset
    refine ⟨q, ⟨sdiff_subset, fun i hi ↦ by_contra fun hi' ↦ hi.2 ⟨hi.1, hi'⟩⟩, ?_⟩
    have hu : IsOpen (⋂ i ∈ q, f ⁻¹' U i) :=
      hq.isOpen_biInter fun i _ ↦ (ho i).preimage hf
    refine Filter.mem_of_superset (hu.mem_nhds (mem_iInter₂.mpr fun i hi ↦ hmem y i hi.1)) ?_
    exact fun d hd ↦ ⟨hq, fun i hi ↦ ⟨hi.2, mem_iInter₂.mp hd i hi⟩⟩
  · intro D q
    let A := {y | y ∈ target q ∧ ¬Covered N D y}
    let V (y : A) := ⋂ i ∈ F y.val \ q, U i
    have hv (y : A) : IsOpen (V y) :=
      ((hfin _).subset sdiff_subset).isOpen_biInter fun i _ ↦ ho i
    by_cases h : univ ⊆ ⋃ y : A, V y
    · obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover V hv h
      refine ⟨_, ∅, T.finite_toSet.image Subtype.val, ?_, countable_empty, ?_⟩
      · rintro _ ⟨y, _, rfl⟩
        exact y.property.2
      intro z hz hnot
      obtain ⟨y, hy, hym⟩ := mem_iUnion₂.mp (hT (mem_univ (f z)))
      refine (hnot ⟨y.val, Or.inr (mem_image_of_mem _ hy), hsub y.val z fun i hi ↦ ?_⟩).elim
      by_cases hiq : i ∈ q
      · exact hmem z i (hz.1 hiq)
      exact mem_iInter₂.mp hym i ⟨hi, hiq⟩
    · obtain ⟨k, _, hk⟩ := not_subset.mp h
      refine ⟨∅, _, finite_empty, by simp, (hm k).image (fun i ↦ insert i q), ?_⟩
      intro y hy hnot
      let a : A := ⟨y, hy, fun h ↦ hnot (h.mono subset_union_left)⟩
      have hn' : ¬∀ i ∈ F y \ q, k ∈ U i := fun h ↦ hk (mem_iUnion.mpr ⟨a, mem_iInter₂.mpr h⟩)
      push Not at hn'
      obtain ⟨i, hi, hik⟩ := hn'
      have hlt : F y \ insert i q ⊂ F y \ q :=
        ⟨fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (Or.inr h')⟩, fun h ↦ (h hi).2 (Or.inl rfl)⟩
      exact ⟨insert i q, mem_image_of_mem _ ⟨hy.2 hi, hik⟩,
        ⟨insert_subset hi.1 hy.1, hlt.1.trans hy.2⟩,
        ncard_lt_ncard hlt ((hfin y).subset sdiff_subset)⟩

end CorsonKernel

open CorsonKernel

/-- Every subspace of a Corson compactum is a D-space in the sense of van Douwen. -/
theorem dSpace_of_corsonCompact {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [h : CorsonCompactSpace X] {f : Y → X} (hf : IsEmbedding f) : VanDouwenDSpace Y := by
  obtain ⟨hc, ht, Γ, e, he, hs⟩ := h.out
  have := hf.t1Space
  intro N hn
  let I := Γ × countableBasis ℝ
  let U (i : I) := {x : X | e x i.1 ∈ i.2.val}
  let B : Set I := {i | (0 : ℝ) ∈ i.2.val}
  have ho (i : I) : IsOpen (U i) := (isOpen_of_mem_countableBasis i.2.property).preimage
    ((continuous_apply i.1).comp he.continuous)
  have hp (x : X) : {i | i ∉ B ∧ x ∈ U i}.Countable := by
    refine ((hs x).prod (countable_univ (α := countableBasis ℝ))).mono ?_
    exact fun i hi ↦ ⟨fun h ↦ hi.1 (show (0 : ℝ) ∈ i.2.val by rw [← h]; exact hi.2), trivial⟩
  have hm (x : X) : {i | i ∈ B ∧ x ∉ U i}.Countable := by
    refine ((hs x).prod (countable_univ (α := countableBasis ℝ))).mono ?_
    exact fun i hi ↦ ⟨fun h ↦ hi.2 (show e x i.1 ∈ i.2.val by rw [h]; exact hi.1), trivial⟩
  have basis := isTopologicalBasis_pi fun _ : Γ ↦ isBasis_countableBasis ℝ
  have boxes (y : Y) : ∃ F : Set I, F.Finite ∧ (∀ i ∈ F, f y ∈ U i) ∧
      ∀ z, (∀ i ∈ F, f z ∈ U i) → z ∈ N y := by
    obtain ⟨O, hO, heq⟩ := (he.comp hf).isOpen_iff.mp (hn y).2
    have hy : e (f y) ∈ O := show y ∈ (e ∘ f) ⁻¹' O by rw [heq]; exact (hn y).1
    obtain ⟨_, ⟨V, s, hv, rfl⟩, hys, hsub⟩ := basis.exists_subset_of_mem_open hy hO
    let test (i : s) : I := (i.val, ⟨V i.val, hv _ i.property⟩)
    refine ⟨range test, finite_range _, ?_, ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact hys i.val i.property
    · intro z hz
      rw [← heq]
      exact hsub (fun i hi ↦ hz (test ⟨i, hi⟩) (mem_range_self _))
  choose F hfin hmem hsub using boxes
  exact kernel_of_tests hn hf.continuous U ho B hp hm F hfin hmem hsub

end TopologyByExample.Subspaces
