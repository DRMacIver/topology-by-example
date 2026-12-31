/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.Resolved.BoolSupport
import TopologyByExample.OpenProblems.Resolved.CpBaturov
import TopologyByExample.OpenProblems.Resolved.FanAssemblyCounterexample
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.Theorems.CpExtraDensity
import Mathlib.Topology.UrysohnsLemma

/-!
# Normal and Lindelöf squares of pointwise function spaces on compacta

For compact Hausdorff K, normality of Cₚ(K) implies countable extent and hence
Lindelöfness by Baturov's theorem. Applying this also to the sum of two copies
of K identifies the two square problems.

We adapt the perturbation argument of Evgenii Pavlov's file `BoolExtent`.
If there were an uncountable closed discrete set D in Cₚ(K), choose a finite
set of coordinates isolating each of its members. Every uncountable open
subset of K must meet almost all these finite sets. Thus K has only finitely
many condensation points. Near each such point every continuous real
function is constant up to a countable exceptional set. We can now use
Pavlov's partition lemma for Boolean codes with countable supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpNormalCompact

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]

private theorem dense : IsDenseInducing (Subtype.val : CpSpace K → K → ℝ) := by
  refine ⟨⟨rfl⟩, ?_⟩
  refine (PointwiseFunctionSpace.denseRange_toFun (X := K) (Y := ℝ)).mono ?_
  rintro _ ⟨g, rfl⟩
  exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩

private theorem embed {Y : Type} {S : Set Y} (hs : ¬ S.Countable) :
    Nonempty (OmegaOne ↪ S) := by
  rw [← Cardinal.le_def]
  change Cardinal.mk (Ordinal.omega 1).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff, Cardinal.aleph0_lt_mk_iff]
  exact not_countable_iff.mp (mt countable_coe_iff.mp hs)

variable [NormalSpace (CpSpace K)] {D : Set (CpSpace K)}

private theorem few_miss (hc : IsClosed D) (hd : IsDiscrete D) (F : D → Finset K)
    (hf : ∀ d : D, ∃ W : Set (CpSpace K), IsOpen W ∧ d.val ∈ W ∧
      ∀ (b : CpSpace K), b ∈ W → ∀ e : D, EqOn b.val e.val.val (F d : Set K) → d = e)
    {U : Set K} (ho : IsOpen U) (hu : ¬ U.Countable) :
    {d : D | ∀ x ∈ F d, x ∉ U}.Countable := by
  by_contra h
  obtain ⟨p⟩ := embed h
  obtain ⟨q⟩ := embed hu
  let d (i : OmegaOne) : D := (p i).val
  let x (i : OmegaOne) : K := (q i).val
  have hd' : Function.Injective d := Subtype.val_injective.comp p.injective
  have hx : Function.Injective x := Subtype.val_injective.comp q.injective
  let A := range fun i ↦ (d i).val
  let B := {b : CpSpace K | ∃ i, EqOn b.val (d i).val.val Uᶜ ∧
    b.val (x i) = (d i).val.val (x i) + 1}
  have ha : IsClosed A := isClosed_of_subset_discrete_closed (by
    rintro _ ⟨i, rfl⟩
    exact (d i).property) hd hc
  have hab : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ hi
    obtain ⟨W, hw, hiw, hw'⟩ := hf (d i)
    have ne : (d i).val.val (x i) ≠ (d i).val.val (x i) + 1 := by simp
    have ev : Continuous (fun f : CpSpace K ↦ f.val (x i)) :=
      (continuous_apply _).comp continuous_subtypeVal
    obtain ⟨b, ⟨hb, hn⟩, j, hj, he⟩ := mem_closure_iff.mp hi _
      (hw.inter (isClosed_eq ev (continuous_const (y := (d i).val.val (x i) + 1))).isOpen_compl)
      ⟨hiw, ne⟩
    have hij : i = j := hd' (hw' b hb (d j) fun y hy ↦ hj ((p i).property y hy))
    subst j
    exact hn he
  obtain ⟨J, _, T, V, -, hA, hB⟩ :=
    NormalDense.exists_boxes (L := CpSpace K) dense ha isClosed_closure hab
  let E := ⋃ j, (T j : Set K)
  have he : E.Countable := countable_iUnion fun j ↦ (T j).countable_toSet
  obtain ⟨i, _, hi⟩ := not_subset.mp (show ¬(univ : Set OmegaOne) ⊆ x ⁻¹' E from
    fun h ↦ not_countable_univ ((he.preimage hx).mono h))
  obtain ⟨j, hj⟩ := hA _ (mem_range_self i)
  have hxj : x i ∉ T j := fun h ↦ hi (mem_iUnion.mpr ⟨j, h⟩)
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed
    (ho.isClosed_compl.union (T j).finite_toSet.isClosed) isClosed_singleton
    (disjoint_singleton_right.mpr fun h ↦ h.elim (fun h' ↦ h' (q i).property) hxj)
  let b : CpSpace K := ⟨fun t ↦ (d i).val.val t + g t, (d i).val.property.add g.continuous⟩
  have hb : b ∈ B := ⟨i, fun t ht ↦ by simp [b, hg (.inl ht)],
    congrArg ((d i).val.val (x i) + ·) (hg' rfl)⟩
  apply hB _ (subset_closure hb) j
  intro t ht
  simpa [b, hg (.inr ht)] using hj t ht

private def roots (K : Type) [TopologicalSpace K] : Set K :=
  {x | ∀ U : Set K, IsOpen U → x ∈ U → ¬ U.Countable}

private theorem roots_finite (hc : IsClosed D) (hd : IsDiscrete D) (hn : ¬ D.Countable) :
    (roots K).Finite := by
  classical
  have test (d : D) : ∃ (F : Finset K) (W : Set (CpSpace K)), IsOpen W ∧ d.val ∈ W ∧
      ∀ b ∈ W, ∀ e : D, EqOn b.val e.val.val (F : Set K) → d = e := by
    obtain ⟨V, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd d.val d.property
    obtain ⟨R, hr, rfl⟩ := dense.isInducing.isOpen_iff.mp ho
    obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.mp hr _ (he.ge rfl).1
    let W := ⋂ x : F, {f : CpSpace K | f.val x.val ∈ u x.val}
    have hw : IsOpen W := isOpen_iInter_of_finite fun x ↦
      (hu x.val x.property).1.preimage ((continuous_apply _).comp continuous_subtypeVal)
    refine ⟨F, W, hw, mem_iInter.mpr (fun x ↦ (hu x.val x.property).2), ?_⟩
    intro b hb e h
    refine Subtype.ext (show e.val = d.val from he.le ⟨hF ?_, e.property⟩).symm
    intro t ht
    rw [← h ht]
    exact mem_iInter.mp hb ⟨t, ht⟩
  choose F hf using test
  by_contra h
  have large : ∃ n : ℕ, ¬ {d : D | (F d).card = n}.Countable := by
    by_contra! hr
    apply hn
    exact (countable_univ_iff.mp ((countable_iUnion hr).mono fun d _ ↦
      mem_iUnion.mpr ⟨(F d).card, rfl⟩)).to_set
  obtain ⟨n, hn'⟩ := large
  obtain ⟨S, hs, hsf, hsn⟩ := Set.Infinite.exists_subset_ncard_eq h (n + 1)
  obtain ⟨U, hu, hdis⟩ := hsf.t2_separation
  have hm := hsf.countable.biUnion fun a ha ↦ few_miss hc hd F hf (hu a).2
    (hs ha _ (hu a).2 (hu a).1)
  obtain ⟨d, hd', hd''⟩ := not_subset.mp (fun h ↦ hn' (hm.mono h))
  have hit (a : K) (ha : a ∈ S) : ∃ t ∈ F d, t ∈ U a := by
    by_contra! h'
    exact hd'' (mem_biUnion ha h')
  choose! f hf hf' using hit
  have hinj : InjOn f S := by
    intro a ha b hb he
    exact hdis.eq ha hb (not_disjoint_iff.mpr ⟨f b, he ▸ hf' a ha, hf' b hb⟩)
  have he := ncard_le_ncard_of_injOn (t := (F d : Set K)) f hf hinj
  change (F d).card = n at hd'
  rw [hsn, ncard_coe_finset, hd'] at he
  exact Nat.not_succ_le_self _ he

omit [T2Space K] [NormalSpace (CpSpace K)] in
private theorem small_compl {U : Set K} (ho : IsOpen U) (hu : roots K ⊆ U) :
    Uᶜ.Countable := by
  have loc (x : ↥Uᶜ) : ∃ V : Set K, IsOpen V ∧ x.val ∈ V ∧ V.Countable := by
    by_contra! h
    exact x.property (hu h)
  choose V hv hx hc using loc
  obtain ⟨s, hs⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover V hv
    (fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩)
  exact (s.countable_toSet.biUnion (fun y _ ↦ hc y)).mono hs

omit [NormalSpace (CpSpace K)] in
private theorem representatives (hr : (roots K).Finite) :
    ∃ r : K → K, (range r).Countable ∧
      ∀ f : CpSpace K, {x | f.val x ≠ f.val (r x)}.Countable := by
  classical
  obtain ⟨U, hu, hd⟩ := hr.t2_separation
  let r (x : K) := if h : ∃ a ∈ roots K, x ∈ U a then h.choose else x
  have eq (x a : K) (ha : a ∈ roots K) (hx : x ∈ U a) : r x = a := by
    have h : ∃ y ∈ roots K, x ∈ U y := ⟨a, ha, hx⟩
    rw [show r x = h.choose from dite_eq_left h]
    exact hd.eq h.choose_spec.1 ha (not_disjoint_iff.mpr ⟨x, h.choose_spec.2, hx⟩)
  refine ⟨r, ?_, fun f ↦ ?_⟩
  · have hc := small_compl (U := ⋃ a ∈ roots K, U a)
      (isOpen_biUnion fun a _ ↦ (hu a).2) (fun a ha ↦ mem_biUnion ha (hu a).1)
    apply (hr.countable.union hc).mono
    rintro _ ⟨x, rfl⟩
    by_cases h : ∃ a ∈ roots K, x ∈ U a
    · left
      rw [eq x _ h.choose_spec.1 h.choose_spec.2]
      exact h.choose_spec.1
    · right
      rw [show r x = x from dite_eq_right h]
      intro hx
      obtain ⟨a, ha, hx'⟩ := mem_iUnion₂.mp hx
      exact h ⟨a, ha, hx'⟩
  obtain ⟨V, hv, he⟩ := (isClosed_singleton (X := ℝ) (x := 0)).isGδ.eq_iInter_nat
  let W (n : ℕ) := ⋃ a ∈ roots K, U a ∩ (fun x ↦ f.val x - f.val a) ⁻¹' V n
  have hc (n : ℕ) : (W n)ᶜ.Countable := by
    apply small_compl (isOpen_biUnion fun a _ ↦ (hu a).2.inter
      ((hv n).preimage (f.property.sub continuous_const)))
    intro a ha
    have hz : (0 : ℝ) ∈ ⋂ n, V n := he ▸ mem_singleton 0
    exact mem_biUnion ha ⟨(hu a).1, by simpa using mem_iInter.mp hz n⟩
  refine (countable_iUnion hc).mono fun x hx ↦ ?_
  by_contra h
  apply hx
  apply sub_eq_zero.mp
  change f.val x - f.val (r x) ∈ ({0} : Set ℝ)
  rw [he]
  apply mem_iInter.mpr
  intro n
  have hn : x ∈ W n := by_contra fun hn ↦ h (mem_iUnion.mpr ⟨n, hn⟩)
  obtain ⟨a, ha, hx', hv'⟩ := mem_iUnion₂.mp hn
  rw [eq x a ha hx']
  exact hv'

private theorem extent (hc : IsClosed D) (hd : IsDiscrete D) : D.Countable := by
  classical
  by_contra h
  obtain ⟨r, hr, hr'⟩ := representatives (roots_finite hc hd h)
  have : Uncountable D := not_countable_iff.mp (mt countable_coe_iff.mp h)
  let B := countableBasis ℝ
  let code (d : D) (z : K × ↥B) : Bool :=
    decide (if z.1 ∈ range r then d.val.val z.1 ∈ z.2.val
      else ¬ (d.val.val z.1 ∈ z.2.val ↔ d.val.val (r z.1) ∈ z.2.val))
  have small (d : D) : {z | code d z ≠ false}.Countable := by
    apply ((hr.union (hr' d.val)).prod (countable_univ (α := ↥B))).mono
    rintro ⟨x, b⟩ hx
    refine ⟨?_, trivial⟩
    by_cases hy : x ∈ range r
    · exact Or.inl hy
    right
    intro he
    change d.val.val x = d.val.val (r x) at he
    apply hx
    simp only [code, ite_eq_right hy, he, iff_self, not_true_eq_false, decide_false]
  obtain ⟨A, ha⟩ := BoolSupport.partition code (fun _ ↦ false) small
  have closed (P : Set D) : IsClosed (Subtype.val '' P : Set (CpSpace K)) := by
    refine isClosed_of_subset_discrete_closed ?_ hd hc
    rintro _ ⟨d, _, rfl⟩
    exact d.property
  obtain ⟨J, _, F, I, ho, hp, hq⟩ := NormalDense.exists_boxes (L := CpSpace K) dense
    (closed A) (closed Aᶜ) ((disjoint_image_iff Subtype.val_injective).mpr disjoint_compl_right)
  have hE := (hr.union (countable_iUnion fun j ↦ (F j).countable_toSet)).prod
    (countable_univ (α := ↥B))
  obtain ⟨a, haA, hmatch⟩ := ha _ hE
  obtain ⟨j, hj⟩ := hp _ (mem_image_of_mem _ haA)
  have base (x : F j) : ∃ b : ↥B, a.val.val x.val ∈ b.val ∧ b.val ⊆ I j x.val := by
    obtain ⟨b, hb, hb', hs⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (hj x.val x.property) (ho _ _)
    exact ⟨⟨b, hb⟩, hb', hs⟩
  choose b hb hs using base
  let T : Set (K × ↥B) := (range fun x : F j ↦ (x.val, b x)) ∪
    range fun x : F j ↦ (r x.val, b x)
  have ht : T.Finite := (finite_range _).union (finite_range _)
  obtain ⟨d, hd', hm⟩ := hmatch ht.toFinset (by
    rw [ht.coe_toFinset]
    rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
    · exact ⟨Or.inr (mem_iUnion.mpr ⟨j, x.property⟩), trivial⟩
    · exact ⟨Or.inl (mem_range_self _), trivial⟩)
  rw [ht.coe_toFinset] at hm
  apply hq _ (mem_image_of_mem _ hd') j
  intro x hx
  let y : F j := ⟨x, hx⟩
  apply hs y
  have h₁ := hm (show (x, b y) ∈ T from Or.inl (mem_range_self y))
  have h₂ := hm (show (r x, b y) ∈ T from Or.inr (mem_range_self y))
  have h₃ : a.val.val x ∈ (b y).val := hb y
  have h₄ : r x ∈ range r := mem_range_self _
  change d.val.val x ∈ (b y).val
  by_cases hy : x ∈ range r
  · simp only [code, ite_eq_left hy, decide_eq_decide] at h₁
    exact h₁.mp h₃
  simp only [code, ite_eq_right hy, ite_eq_left h₄, decide_eq_decide] at h₁ h₂
  tauto

/-- A normal Cₚ-space over a compact Hausdorff domain is Lindelöf. -/
public theorem lindelof : LindelofSpace (CpSpace K) := by
  have : T1Space (CpSpace K) := inferInstanceAs (T1Space {f : K → ℝ // Continuous f})
  exact CpBaturov.lindelof (X := CpSpace K) (Subtype.val : CpSpace K → K → ℝ)
    ⟨rfl⟩ (fun f ↦ f.property) (fun _ ↦ extent)

open CpTheoryAndFunctionSpaces

/-- TBE-OP-0222 is equivalent to TBE-OP-0157. -/
public theorem op0222_iff_op0157 :
    CpNormalSquareNormalCompact ↔ CpLindelofSquareLindelofCompact := by
  constructor
  · intro Xnormal X _ ht hc hh hl
    have : T35Space (CpSpace X) := inferInstanceAs (T35Space {f : X → ℝ // Continuous f})
    have : NormalSpace (CpSpace X × CpSpace X) := Xnormal X ht hc hh inferInstance
    let e := Solutions.FanAssembly.cpSum X X
    have : NormalSpace (CpSpace (X ⊕ X)) := e.isClosedEmbedding.normalSpace
    have : LindelofSpace (CpSpace (X ⊕ X)) := lindelof
    exact e.symm.isClosedEmbedding.LindelofSpace
  · intro Xlindelof X _ ht hc hh hn
    have : T35Space (CpSpace X) := inferInstanceAs (T35Space {f : X → ℝ // Continuous f})
    have : LindelofSpace (CpSpace X × CpSpace X) := Xlindelof X ht hc hh lindelof
    infer_instance

end TopologyByExample.OpenProblems.Resolved.CpNormalCompact
