/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.WeakSphere

/-!
# `TopologyByExample.Theorems.LeafBundle001`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArtinianLoops
section _Consolidated_001

/-!
# Fundamental groups of Artinian spaces

In the specialisation preorder every subset of an Artinian space has a
finite cofinal set. For each pair of points of one such set for the whole
space, take a finite cofinal family of common lower bounds. Steps through
these bounds suffice to generate the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every subset of an Artinian space admits a finite cofinal set for the
specialisation preorder. -/
theorem finite_cofinal [ArtinianSpace X] (S : Set X) :
    ∃ F : Set X, F.Finite ∧ F ⊆ S ∧ ∀ x ∈ S, ∃ y : F, y.val ⤳ x := by
  have := alexandrov (X := X)
  obtain ⟨F, hF, hfin, hd⟩ := finite_dense S
  refine ⟨F, hfin, hF, fun x hx ↦ ?_⟩
  have ho : IsOpen {y | y ⤳ x} :=
    isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  obtain ⟨y, hy, h⟩ := mem_closure_iff.mp (hd hx) _ ho specializes_rfl
  exact ⟨⟨y, h⟩, hy⟩

open AlexandrovLoops Path.Homotopic.Quotient

variable {x y z a b q : X}

private theorem step_trans (h : y ⤳ x) (k : z ⤳ y) :
    (step h).trans (step k) = step (k.trans h) := by
  let p := (h.joinedIn (F := {u | u ⤳ x}) h specializes_rfl).symm
  let r := (k.joinedIn (F := {u | u ⤳ y}) k specializes_rfl).symm
  change Path.Homotopic.Quotient.mk (p.somePath.trans r.somePath) = _
  apply AlexandrovLoops.unique
  intro t
  have ht := mem_range_self (f := p.somePath.trans r.somePath) t
  rw [Path.trans_range] at ht
  rcases ht with ⟨s, hs⟩ | ⟨s, hs⟩
  · exact hs ▸ p.somePath_mem s
  exact hs ▸ (show r.somePath s ⤳ y from r.somePath_mem s).trans h

private theorem reverse_access (p : Path.Homotopic.Quotient x a)
    (r : Path.Homotopic.Quotient y a) :
    (p.trans r.symm).symm = r.trans p.symm := by
  have h : (p.trans r.symm).trans (r.trans p.symm) = Path.Homotopic.Quotient.refl x := by
    rw [trans_assoc, ← trans_assoc r.symm, symm_trans, refl_trans, trans_symm]
  rw [← trans_refl (p.trans r.symm).symm, ← h, ← trans_assoc, symm_trans, refl_trans]

private theorem via_bound (h : z ⤳ y) (ha : a ⤳ y) (hb : b ⤳ z) (hq : q ⤳ y)
    (qa : a ⤳ q) (qb : b ⤳ q) (u : Path.Homotopic.Quotient x a)
    (v : Path.Homotopic.Quotient x b) :
    (((u.trans (step ha).symm).trans (step h)).trans (v.trans (step hb).symm).symm) =
      (((u.trans (step qa).symm).trans (step qb)).trans v.symm) := by
  have cancel : (step ha).symm.trans (step hq) = (step qa).symm := by
    rw [← trans_refl (step hq), ← trans_symm (step qa), ← trans_assoc (step hq),
      step_trans, ← trans_assoc, symm_trans, refl_trans]
  rw [reverse_access, ← trans_assoc _ (step hb), trans_assoc _ (step h),
    step_trans, ← step_trans hq qb, ← trans_assoc _ (step hq),
    trans_assoc u (step ha).symm, cancel]

/-- All fundamental groups of an Artinian space are finitely generated. -/
theorem fgFundamentalGroup [ArtinianSpace X] : FinitelyGeneratedFundamentalGroupSpace X := by
  classical
  have := alexandrov (X := X)
  constructor
  intro x
  obtain ⟨P, hfin, -, hP⟩ := finite_cofinal (univ : Set X)
  have : Finite P := hfin
  choose p hp using fun y ↦ hP y (mem_univ y)
  let lower (d : P × P) := {v : X | d.1.val ⤳ v ∧ d.2.val ⤳ v}
  choose Q hq hs hQ using fun d ↦ finite_cofinal (lower d)
  have : ∀ d, Finite (Q d) := hq
  let D := {d : Σ e : P × P, Q e //
    Nonempty (Path.Homotopic.Quotient x d.1.1.val) ∧
    Nonempty (Path.Homotopic.Quotient x d.1.2.val)}
  let t (a : P) (h : Nonempty (Path.Homotopic.Quotient x a.val)) := Classical.choice h
  let f (d : D) : FundamentalGroup X x :=
    let h := hs d.val.1 d.val.2.property
    FundamentalGroup.fromPath
      ((((t _ d.property.1).trans (step h.1).symm).trans (step h.2)).trans (t _ d.property.2).symm)
  let access (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) :
      Nonempty (Path.Homotopic.Quotient x (p y).val) := ⟨(Classical.choice h).trans (step (hp y))⟩
  let s (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) :=
    (t (p y) (access y h)).trans (step (hp y)).symm
  refine Group.fg_iff.mpr ⟨range f, generate s _ ?_, finite_range f⟩
  intro y z hy h
  let e := (p y, p z)
  obtain ⟨q, hqy⟩ := hQ e y ⟨hp y, (hp z).trans h⟩
  have hz : Nonempty (Path.Homotopic.Quotient x z) := ⟨(s y hy).trans (step h)⟩
  have hq' := hs e q.property
  apply Subgroup.subset_closure
  refine ⟨⟨⟨e, q⟩, access y hy, access z hz⟩, ?_⟩
  exact congrArg FundamentalGroup.fromPath
    (via_bound h (hp y) (hp z) hqy hq'.1 hq'.2
      (t _ (access y hy)) (t _ (access z hz))).symm

end TopologyByExample.ArtinianSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ArtinianHomology
section _Consolidated_002

/-!
# Finite generation of integral homology in Artinian spaces

Induct on open sets and use Mayer–Vietoris. The indecomposable case reduces to
contracting maps from compact domains into ultraconnected Alexandrov spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace LocalHomotopy

/-- Every map from a compact space to a nonempty ultraconnected Alexandrov space
is nullhomotopic. -/
theorem nullhomotopic_ultraconnected [Nonempty X] [AlexandrovDiscrete X]
    [h : UltraconnectedSpace X] {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    (f : C(Y, X)) : f.Nullhomotopic := by
  classical
  let U (x : X) := {y | y ⤳ x}
  have ho (x : X) : IsOpen (U x) :=
    isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  obtain ⟨s, hs⟩ := (isCompact_range f.continuous).elim_finite_subcover U ho
    fun y _ ↦ mem_iUnion.mpr ⟨y, specializes_rfl⟩
  have hl (t : Finset X) : ∃ p : X, ∀ x ∈ t, x ⤳ p := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Classical.arbitrary X, by simp⟩
    | @insert x t _ ih =>
      obtain ⟨q, hq⟩ := ih
      obtain ⟨p, hp, hp'⟩ := h.closure_inter_closure_nonempty x q
      refine ⟨p, fun y hy ↦ ?_⟩
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact specializes_iff_mem_closure.mpr hp
      exact (hq y hy).trans (specializes_iff_mem_closure.mpr hp')
  obtain ⟨p, hp⟩ := hl s
  refine ⟨p, SpecializationContractions.homotopic_of_specializes fun y ↦ ?_⟩
  obtain ⟨x, hx, hf⟩ := mem_iUnion₂.mp (hs (mem_range_self y))
  exact (show f y ⤳ x from hf).trans (hp x hx)

/-- Nonempty ultraconnected Alexandrov spaces are weakly contractible. -/
theorem weak_of_ultraconnected [Nonempty X] [AlexandrovDiscrete X]
    [UltraconnectedSpace X] : WeakContractible X :=
  ⟨inferInstance, fun _ f ↦ nullhomotopic_ultraconnected f⟩

end LocalHomotopy

namespace ArtinianSpace

private theorem fg_open [h : ArtinianSpace X] (A : Opens X) :
    FinitelyGeneratedHomologySpace A := by
  classical
  have := alexandrov (X := X)
  induction A using h.induction with
  | ind A ih =>
    cases isEmpty_or_nonempty A with
    | inl he => exact TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace
    | inr hn =>
      by_cases ha : UltraconnectedSpace A
      · have : AcyclicSpace A :=
          LocalHomotopy.acyclic_of_weak LocalHomotopy.weak_of_ultraconnected
        exact CWComplexes.acyclic_finitelyGeneratedHomology
      have helper (U : Set A) (hu : IsOpen U) (hne : U ≠ univ) :
          FinitelyGeneratedHomologySpace U := by
        let B : Opens X := ⟨Subtype.val '' U, A.isOpen.isOpenMap_subtypeVal _ hu⟩
        have hb : B < A := by
          refine lt_of_le_not_ge ?_ ?_
          · rintro _ ⟨x, _, rfl⟩
            exact x.property
          intro h
          apply hne
          apply eq_univ_of_forall
          intro x
          obtain ⟨y, hy, he⟩ := h x.property
          exact (Subtype.ext he : y = x) ▸ hy
        exact (Homeomorph.finitelyGeneratedHomologySpace_iff
          (IsEmbedding.subtypeVal.homeomorphImage U)).mpr (ih B hb)
      obtain ⟨x, y, hxy⟩ : ∃ x y : A, ¬(closure ({x} : Set A) ∩ closure {y}).Nonempty := by
        by_contra! hh
        exact ha ⟨hh⟩
      let U := (closure ({x} : Set A))ᶜ
      let V := (closure ({y} : Set A))ᶜ
      have hu : IsOpen U := isClosed_closure.isOpen_compl
      have hv : IsOpen V := isClosed_closure.isOpen_compl
      have hU : x ∉ U := fun h ↦ h (subset_closure rfl)
      have hV : y ∉ V := fun h ↦ h (subset_closure rfl)
      have he : U ∪ V = univ := by
        refine eq_univ_of_forall fun z ↦ ?_
        by_cases hz : z ∈ U
        · exact Or.inl hz
        exact Or.inr fun hy ↦ hxy ⟨z, not_not.mp hz, hy⟩
      exact FiniteOpens.fgHomology_union hu hv he
        (helper U hu ((ne_univ_iff_exists_notMem _).mpr ⟨x, hU⟩))
        (helper V hv ((ne_univ_iff_exists_notMem _).mpr ⟨y, hV⟩))
        (helper _ (hu.inter hv) ((ne_univ_iff_exists_notMem _).mpr ⟨x, fun h ↦ hU h.1⟩))

/-- Every Artinian space has finitely generated total integral homology. -/
theorem fgHomology [ArtinianSpace X] : FinitelyGeneratedHomologySpace X :=
  (Homeomorph.finitelyGeneratedHomologySpace_iff (Homeomorph.Set.univ X)).mp
    (fg_open (⊤ : Opens X))

end ArtinianSpace

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DoubledCircleArcs
section _Consolidated_003

/-!
# Injective paths on the circle with a multiplied point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval Real

namespace TopologyByExample.WithOrigins

variable {ι : Type*}

private noncomputable def loop (t : unitInterval) := Circle.exp (2 * π * t.val)

private theorem loop_zero : loop 0 = 1 := by simp only [loop, Icc.coe_zero, mul_zero,
    Circle.exp_zero]
private theorem loop_one : loop 1 = 1 := by simp only [loop, Icc.coe_one, mul_one,
    Circle.exp_two_pi]

private theorem continuous_loop : Continuous loop := by unfold loop; fun_prop

private theorem loop_injective_except_one {s t : unitInterval} (hs : s ≠ 1) (ht : t ≠ 1)
    (he : loop s = loop t) : s = t := by
  have hpi : 0 < 2 * π := by positivity
  have hlt {u : unitInterval} (hu : u ≠ 1) : u.val < 1 :=
    lt_of_le_of_ne u.property.2 (fun he ↦ hu (Subtype.ext he))
  have hmem {u : unitInterval} (hu : u ≠ 1) : 2 * π * u.val ∈ Ico 0 (2 * π) :=
    ⟨mul_nonneg hpi.le u.property.1, by nlinarith [mul_lt_mul_of_pos_left (hlt hu) hpi]⟩
  have hh := Circle.exp_injOn_Ico (a := 0) (b := 2 * π) (by simp) (hmem hs) (hmem ht) he
  exact Subtype.ext (mul_left_cancel₀ hpi.ne' hh)

private theorem arc_between_origins (i j : ι) (hij : i ≠ j) :
    ∃ p : Path (origin i : WithOrigins Circle 1 ι) (origin j), Function.Injective p := by
  classical
  let f (t : unitInterval) : WithOrigins Circle 1 ι :=
    if t = 1 then origin j else chart i (loop t)
  have hf : Continuous f := by
    apply continuous_iff_continuousAt.mpr
    intro t
    by_cases h1 : t = 1
    · subst t
      apply ((continuous_chart j).comp continuous_loop).continuousAt.congr_of_eventuallyEq
      filter_upwards [isOpen_ne.mem_nhds (show (1 : unitInterval) ≠ 0 by simp)] with s hs
      by_cases h : s = 1
      · subst s
        simp [f, loop_one, chart_apply, origin]
      · have hn : loop s ≠ 1 := fun he ↦ hs
          (loop_injective_except_one h (by simp) (he.trans loop_zero.symm))
        simpa [f, h, Function.comp_def, chart_apply] using mk_eq_mk_of_ne hn i j
    · apply ((continuous_chart i).comp continuous_loop).continuousAt.congr_of_eventuallyEq
      filter_upwards [isOpen_ne.mem_nhds h1] with s hs
      simp only [chart_apply, hs, ↓reduceIte, Function.comp_apply, f]
  let p : Path (origin i) (origin j) :=
    ⟨⟨f, hf⟩, by simp [f, loop_zero, chart_apply, origin], by simp [f]⟩
  refine ⟨p, fun s t he ↦ ?_⟩
  change f s = f t at he
  by_cases hs : s = 1
  · subst s
    by_contra hn
    have ht : t ≠ 1 := Ne.symm hn
    have hr : (origin j : WithOrigins Circle 1 ι) ∈ range (chart i) :=
      ⟨loop t, by simpa only [chart_apply, ht, ↓reduceIte, f] using he.symm⟩
    exact hij (origin_mem_range_chart_iff.mp hr).symm
  · by_cases ht : t = 1
    · subst t
      have hr : (origin j : WithOrigins Circle 1 ι) ∈ range (chart i) :=
        ⟨loop s, by simpa only [chart_apply, hs, ↓reduceIte, f] using he⟩
      exact (hij (origin_mem_range_chart_iff.mp hr).symm).elim
    · exact loop_injective_except_one hs ht (chart_injective i (by simpa [f, hs, ht] using he))

/-- Replacing the point one of a circle by any number of origins preserves arc connectedness. -/
theorem injectivelyPathConnectedSpace_circle : InjectivelyPathConnectedSpace
    (WithOrigins Circle 1 ι) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk a
  obtain ⟨y, j, rfl⟩ := exists_mk b
  have inChart {x y : Circle} (k : ι) (hne : x ≠ y) :
      ∃ p : Path (mk x k : WithOrigins Circle 1 ι) (mk y k), Function.Injective p := by
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hne
    exact ⟨p.map (continuous_chart k), (chart_injective k).comp hp⟩
  by_cases hx : x = 1
  · subst x
    by_cases hy : y = 1
    · subst y
      exact arc_between_origins i j (fun h ↦ hab (h ▸ rfl))
    · obtain ⟨p, hp⟩ := inChart i (Ne.symm hy)
      exact ⟨p.cast rfl (mk_eq_mk_of_ne hy j i), hp⟩
  · have hxy : x ≠ y := by
      rintro rfl
      exact hab (mk_eq_mk_of_ne hx i j)
    obtain ⟨p, hp⟩ := inChart j hxy
    exact ⟨p.cast (mk_eq_mk_of_ne hx i j) rfl, hp⟩

end TopologyByExample.WithOrigins

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.KannanFan
section _Consolidated_004

/-!
# An extra limit at the positive end of the Kannan–Rajagopalan–Hart space

Partition the nonnegative roots into sequences converging to an extra point.
The projection identifying the two limits gives a way to count all continuous
self-maps even though the new point fails the fourth α-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.KannanFan

open Kannan.Space

/-- Add a second limit for each sequence of roots. -/
inductive Space
  | old (x : Kannan.Space)
  | tip

open Space

instance : Countable Space := by
  let f : Space → Option Kannan.Space
    | old x => some x
    | tip => none
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

instance : Nontrivial Space := ⟨old top, tip, by simp only [ne_eq, reduceCtorEq, not_false_eq_true]⟩

/-- The nth sequence of roots. -/
def ray (n k : ℕ) : Space := old (pt (Nat.pair n k) [])

private theorem ray_inj (n m i j : ℕ) (h : ray n i = ray m j) : n = m ∧ i = j := by
  simpa only [ray, old.injEq, pt.injEq, Nat.cast_inj, Nat.pair_eq_pair, and_true] using h

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∀ n, ∀ᶠ k in atTop, ray n k ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun h n ↦ (hu.2 h.1 n).and (hv.2 h.2 n)⟩
  isOpen_sUnion U hu := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1
    intro h n
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv).2 ht n).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- The topology prescribes one tail on each ray at the new point. -/
theorem open_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∀ n, ∀ᶠ k in atTop, ray n k ∈ U) := Iff.rfl

private theorem continuous_old : Continuous old :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem ray_tip (n : ℕ) : Tendsto (ray n) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ht ↦ (open_iff.mp ho).2 ht n

private theorem ray_top (n : ℕ) : Tendsto (ray n) atTop (𝓝 (old top)) := by
  apply tendsto_nhds.mpr
  intro U hu ht
  have h : Tendsto (fun k ↦ (Nat.pair n k : ℤ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (tendsto_atTop_mono (Nat.right_le_pair n) tendsto_id)
  exact (h.eventually ((Kannan.open_iff.mp (open_iff.mp hu).1).upper ht)).mono fun _ hk ↦ hk []

instance : T1Space Space := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  cases p with
  | tip => exact ⟨by rw [show old ⁻¹' {tip}ᶜ = univ by ext x; simp]; exact isOpen_univ, by simp⟩
  | old x =>
    constructor
    · rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    intro _ n
    have hf : ((ray n) ⁻¹' {old x}).Finite :=
      (finite_singleton _).preimage (fun _ _ _ _ e ↦ (ray_inj _ _ _ _ e).2)
    have h := hf.compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at h
    exact h

/-- Collapse the additional limit onto the old positive end. -/
def project : Space → Kannan.Space
  | old x => x
  | tip => top

private theorem continuous_project : Continuous project := by
  apply continuous_def.mpr
  intro U hu
  refine open_iff.mpr ⟨hu, fun ht n ↦ ?_⟩
  have ho : IsOpen (old '' U) := by
    refine open_iff.mpr ⟨?_, by simp⟩
    rw [preimage_image_eq _ (show Function.Injective old from fun _ _ h ↦ old.inj h)]
    exact hu
  filter_upwards [(ray_top n) (ho.mem_nhds (mem_image_of_mem old
    (show top ∈ U from ht)))] with k hk
  obtain ⟨y, hy, e⟩ := hk
  change pt (Nat.pair n k) [] ∈ U
  exact (show y = pt (Nat.pair n k) [] from old.inj e) ▸ hy

private theorem constant_lift {f : Kannan.Space → Space} (hf : Continuous f)
    {t : Kannan.Space} (ht : ∀ z, project (f z) = t) (x : Kannan.Space) : f x = f top := by
  let S := f ⁻¹' {tip}
  have hS : IsClopen S := by
    have he : S = f ⁻¹' {old t}ᶜ := by
      ext y
      have h := ht y
      cases e : f y <;> simp_all [S, project]
    exact ⟨isClosed_singleton.preimage hf, he.symm ▸ (isOpen_compl_singleton.preimage hf)⟩
  have h : f x = tip ↔ f top = tip := by
    change x ∈ S ↔ top ∈ S
    rcases preconnectedSpace_iff_clopen.mp Kannan.connected S hS with h | h <;> simp [h]
  have hx := ht x
  have hy := ht top
  cases ex : f x <;> cases ey : f top <;> simp_all [project]

/-- The projection of a self-map on the old subspace and its values at the two
limits determine it everywhere. -/
theorem countableMaps : CountableEndomorphisms Space := by
  have : Countable C(Kannan.Space, Kannan.Space) := CountableEndomorphisms.out
  let restrict : C(Space, Space) → C(Kannan.Space, Kannan.Space) := fun f ↦
    ⟨project ∘ f ∘ old, continuous_project.comp (f.continuous.comp continuous_old)⟩
  refine ⟨Function.Injective.countable (f := fun f ↦ (restrict f, f (old top), f tip)) ?_⟩
  intro f g he
  obtain ⟨he, ht, hp⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
  ext x
  cases x with
  | tip => exact hp
  | old x =>
    rcases Kannan.rigid (restrict f) (restrict f).continuous with h | ⟨t, h⟩
    · by_cases hx : x = top
      · exact hx.symm ▸ ht
      have hf : project (f (old x)) = x := congrFun h x
      have hg : project (g (old x)) = x := DFunLike.congr_fun he.symm x |>.trans hf
      cases ef : f (old x) <;> cases eg : g (old x) <;> simp_all [project]
    · exact (constant_lift (f.continuous.comp continuous_old) h x).trans (ht.trans
        (constant_lift (g.continuous.comp continuous_old)
          (fun y ↦ (DFunLike.congr_fun he.symm y).trans (h y)) x).symm)

/-- A diagonal choosing one root per ray can be excluded at the extra point. -/
theorem not_alphaFour : ¬ Alpha.Space .four Space := by
  apply Alpha.not_four_of_fan tip ray ray_inj ray_tip
  intro d
  let U := (insert (old top) (range (fun n ↦ ray n (d n))))ᶜ
  have hu : IsOpen U := by
    apply open_iff.mpr
    constructor
    · apply Kannan.open_iff.mpr
      constructor
      · intro i x _
        exact Eventually.of_forall fun a ↦ by simp only [ray, preimage_compl, mem_compl_iff,
            mem_preimage, mem_insert_iff, old.injEq, reduceCtorEq, mem_range, pt.injEq,
            List.nil_eq, and_false, exists_const, or_self, not_false_eq_true, U]
      · intro i _ x _ _ s
        apply Eventually.of_forall
        intro b y hy
        have h : y ≠ [] := fun e ↦ by simpa only [List.length_cons, e, List.length_nil,
            nonpos_iff_eq_zero, Nat.add_eq_zero_iff, List.length_eq_zero_iff, one_ne_zero,
            and_false] using hy.length_le
        simp only [ray, preimage_compl, mem_compl_iff, mem_preimage, mem_insert_iff, old.injEq,
            reduceCtorEq, mem_range, pt.injEq, Ne.symm h, and_false, exists_const, or_self,
            not_false_eq_true, U]
      · intro _
        filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi x
        simp only [ray, preimage_compl, mem_compl_iff, mem_preimage, mem_insert_iff, old.injEq,
            reduceCtorEq, mem_range, pt.injEq, List.nil_eq, exists_and_right, false_or, not_and,
            forall_exists_index, U]
        grind
      · simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_insert_iff, mem_range, true_or,
          not_true_eq_false, old.injEq, reduceCtorEq, false_or, not_exists, eventually_atTop,
          IsEmpty.forall_iff, U]
    intro _ n
    filter_upwards [eventually_gt_atTop (d n)] with k hk
    rintro (he | ⟨m, he⟩)
    · cases he
    obtain ⟨rfl, rfl⟩ := ray_inj _ _ _ _ he
    exact hk.false
  exact ⟨U, hu.mem_nhds (by simp [U, ray]), fun n h ↦ h (.inr ⟨n, rfl⟩)⟩

/-- Intersecting a ray compactified by its two limits separately leaves a
noncompact set. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hsat (A : Set Space) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
          IsClosed.closure_eq, mem_singleton_iff] using hab
      exact this ▸ ha
  have hc := h.isCompact_inter _ _ (ray_tip 0).isCompact_insert_range (hsat _)
    (ray_top 0).isCompact_insert_range (hsat _)
  have he : insert tip (range (ray 0)) ∩ insert (old top) (range (ray 0)) = range (ray 0) := by
    ext x
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  have hm : project (old top) ∈ project '' range (ray 0) :=
    (hc.image continuous_project).isClosed.mem_of_tendsto
      ((continuous_project.tendsto _).comp (ray_top 0))
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
  obtain ⟨_, ⟨k, rfl⟩, he'⟩ := hm
  cases he'

/-- Every ray converges to two different points. -/
theorem not_t2 : ¬ T2Space Space := by
  intro h
  exact absurd (tendsto_nhds_unique (ray_tip 0) (ray_top 0)) (by simp)

end TopologyByExample.KannanFan

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.TripleSpheres
section _Consolidated_005

/-!
# Maps of spheres into simply connected aspherical spaces

Apply the nullhomotopy theorem for CW sources to each sphere, including
the discrete zero-sphere. The target need not be a CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.ForbiddenTriples

/-- Simple connectedness and asphericity suffice to contract every sphere map. -/
theorem weakContractible_of_simplyConnected_aspherical {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [AsphericalSpace X] : LocalHomotopy.WeakContractible X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  refine ⟨⟨x⟩, fun n f ↦ ?_⟩
  have : CWComplexSpace (EuclSphere n) := by
    cases n with
    | zero =>
      have := euclSphereZeroHomeomorphBool.symm.discreteTopology
      exact CWComplexes.discrete_cwComplexSpace
    | succ m => exact CWManifolds.euclSphere_cwComplexSpace (m + 1) (Nat.succ_pos _)
  exact ⟨x, CWComplexes.cw_nullhomotopic_of_simplyConnected_aspherical f x⟩

end TopologyByExample.ForbiddenTriples

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.WarsawCircleHomology
section _Consolidated_006

/-!
# Acyclicity and failure of weak local contractibility of the Warsaw circle

This file proves two properties of the Warsaw circle `TopologyByExample.WarsawCircle`:

* it is acyclic (`warsawCircle_acyclicSpace`);
* it is not weakly locally contractible (`warsawCircle_not_weakLocalContractible`).

Both results rest on the fact that every continuous map from a standard simplex (or interval) into
the Warsaw circle misses some tail `{(x, sin x⁻¹) : 0 < x < δ}` of the oscillating graph, so its
image lies in the truncated arc `W_δ`, which is homeomorphic to a closed interval and hence
contractible. For acyclicity, every positive-degree singular cycle has finite support and therefore
lies in a single `W_δ`, where it bounds. For failure of weak local contractibility, any
path-connected neighbourhood of `(0, 0)` must contain the entire graph and the lower closing arc,
and a contractible neighbourhood would lift the degree-one map to the circle, yielding a
contradiction.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory
open Convexity

namespace TopologyByExample.SatW1Warsaw

/-! ### Truncated Warsaw arcs and tail-missing for singular simplices -/

/-- Every point of the Warsaw circle inside the upper-left box `{0 < x < 1/2, y > -3/2}` lies on
the oscillating graph. -/
private theorem warsawCircle_box_mem_graph {p : WarsawCircle} (hx0 : 0 < p.val.1)
    (hx1 : p.val.1 < 1 / 2) (hy : -3 / 2 < p.val.2) :
    p.val ∈ SineCurves.graph := by
  have hp : p.val ∈ SineCurves.graph ∪ SineCurves.warsawArc :=
    WarsawCircle.warsawCircle_eq ▸ p.property
  rcases hp with hgr | ((⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1, _⟩)
  · exact hgr
  · exact absurd h0 hx0.ne'
  · have : p.val.2 = -2 := hm2
    linarith
  · have : p.val.1 = 1 := h1
    linarith

/-- Every singular simplex in the Warsaw circle misses some tail `{0 < x < δ, y > -3/2}` of the
oscillating graph. -/
private theorem warsawCircle_simplex_misses_tail {n : ℕ}
    (s : C(StdSimplex ℝ (Fin (n + 1)), WarsawCircle)) :
    ∃ δ : ℝ, 0 < δ ∧ δ < 1 / 2 ∧
      ∀ t : StdSimplex ℝ (Fin (n + 1)),
        ¬(0 < (s t).val.1 ∧ (s t).val.1 < δ ∧ -3 / 2 < (s t).val.2) := by
  by_contra h
  push Not at h
  have hseq : ∀ k : ℕ, ∃ t : StdSimplex ℝ (Fin (n + 1)),
      0 < (s t).val.1 ∧ (s t).val.1 < 1 / ((k : ℝ) + 3) ∧ -3 / 2 < (s t).val.2 := fun k ↦ by
    have hk0 : (0 : ℝ) < 1 / ((k : ℝ) + 3) := by positivity
    have hk1 : (1 : ℝ) / ((k : ℝ) + 3) < 1 / 2 :=
      one_div_lt_one_div_of_lt two_pos (by linarith [Nat.cast_nonneg (α := ℝ) k])
    exact h (1 / ((k : ℝ) + 3)) hk0 hk1
  choose t ht using hseq
  let e := StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 1))
  have _ : FirstCountableTopology (StdSimplex ℝ (Fin (n + 1))) := e.firstCountableTopology
  obtain ⟨t₀, -, φ, hφ, htend⟩ :=
    isCompact_univ.tendsto_subseq (x := t) (fun _ ↦ mem_univ _)
  have hstend : Tendsto (fun k ↦ (s (t (φ k))).val) atTop (𝓝 (s t₀).val) :=
    (continuous_subtypeVal.comp s.continuous).continuousAt.tendsto.comp htend
  have hfst0 : (s t₀).val.1 = 0 := by
    have h1 : Tendsto (fun k ↦ (s (t (φ k))).val.1) atTop (𝓝 (s t₀).val.1) :=
      continuous_fst.continuousAt.tendsto.comp hstend
    have h0 : Tendsto (fun k ↦ (s (t (φ k))).val.1) atTop (𝓝 0) := by
      refine squeeze_zero (fun k ↦ (ht (φ k)).1.le) (fun k ↦ (ht (φ k)).2.1.le) ?_
      have hdiv : Tendsto (fun m : ℕ ↦ (1 : ℝ) / ((m : ℝ) + 3)) atTop (𝓝 0) :=
        (tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 2)).congr
          fun m ↦ by simp only [Function.comp_apply, Nat.cast_add, Nat.cast_ofNat]; ring_nf
      exact hdiv.comp hφ.tendsto_atTop
    exact tendsto_nhds_unique h1 h0
  have hsnd_ge : (-1 : ℝ) ≤ (s t₀).val.2 := by
    have h2 : Tendsto (fun k ↦ (s (t (φ k))).val.2) atTop (𝓝 (s t₀).val.2) :=
      continuous_snd.continuousAt.tendsto.comp hstend
    refine ge_of_tendsto h2 (Eventually.of_forall fun k ↦ ?_)
    have hk1 : (s (t (φ k))).val.1 < 1 / 2 :=
      (ht (φ k)).2.1.trans
        (one_div_lt_one_div_of_lt two_pos (by linarith [Nat.cast_nonneg (α := ℝ) (φ k)]))
    have hgr := warsawCircle_box_mem_graph (ht (φ k)).1 hk1 (ht (φ k)).2.2
    rw [(SineCurves.of_mem_graph hgr).2]
    exact Real.neg_one_le_sin _
  let Ubox : Set (ℝ × ℝ) := {p | p.1 < 1 / 2 ∧ -3 / 2 < p.2}
  have hUopen : IsOpen Ubox :=
    (isOpen_lt continuous_fst continuous_const).inter (isOpen_lt continuous_const continuous_snd)
  have ht₀U : (s t₀).val ∈ Ubox := ⟨by linarith, by linarith⟩
  have hpre : (fun x : StdSimplex ℝ (Fin (n + 1)) ↦ (s x).val) ⁻¹' Ubox ∈ 𝓝 t₀ :=
    (hUopen.preimage (continuous_subtypeVal.comp s.continuous)).mem_nhds ht₀U
  rw [e.nhds_eq_comap] at hpre
  obtain ⟨V, hV, hVU⟩ := mem_comap.1 hpre
  obtain ⟨r, hr0, hball⟩ := Metric.mem_nhds_iff.1 hV
  have hwtend : Tendsto (fun k ↦ ((t (φ k)).weights : Fin (n + 1) → ℝ)) atTop
      (𝓝 (t₀.weights : Fin (n + 1) → ℝ)) :=
    e.continuous.continuousAt.tendsto.comp htend
  obtain ⟨k, hk⟩ := Metric.tendsto_atTop.1 hwtend r hr0
  have hdist : dist ((t (φ k)).weights : Fin (n + 1) → ℝ) (t₀.weights : Fin (n + 1) → ℝ) < r :=
    hk k le_rfl
  let seg : unitInterval → StdSimplex ℝ (Fin (n + 1)) := fun u ↦
    Convexity.convexCombPair (R := ℝ) (unitInterval.symm u) u
      (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp) t₀ (t (φ k))
  have hseg_w : ∀ (u : unitInterval) (i : Fin (n + 1)),
      (seg u).weights i =
        (1 - (u : ℝ)) * t₀.weights i + (u : ℝ) * (t (φ k)).weights i := by
    intro u i
    simp only [unitInterval.coe_symm_eq, StdSimplex.weights_convexCombPair, Finsupp.coe_add,
        Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, seg]
  have hseg_cont : Continuous seg := by
    rw [e.continuous_iff]
    refine continuous_pi fun i ↦ ?_
    have hfun : (fun u : unitInterval ↦ (seg u).weights i) =
        fun u : unitInterval ↦ (1 - (u : ℝ)) * t₀.weights i + (u : ℝ) * (t (φ k)).weights i :=
      funext fun u ↦ hseg_w u i
    change Continuous (fun u : unitInterval ↦ (seg u).weights i)
    rw [hfun]
    fun_prop
  have hseg_mem : ∀ u : unitInterval, (s (seg u)).val ∈ SineCurves.warsawCircle ∩ Ubox := by
    intro u
    refine ⟨(s (seg u)).property, hVU (hball ?_)⟩
    rw [Metric.mem_ball, dist_pi_lt_iff hr0]
    intro i
    change dist ((seg u).weights i) (t₀.weights i) < r
    rw [hseg_w u i, Real.dist_eq]
    have hsub : (1 - (u : ℝ)) * t₀.weights i + (u : ℝ) * (t (φ k)).weights i - t₀.weights i =
        (u : ℝ) * ((t (φ k)).weights i - t₀.weights i) := by ring
    rw [hsub, abs_mul, abs_of_nonneg (unitInterval.nonneg u)]
    have hle : |(t (φ k)).weights i - t₀.weights i| < r := by
      have hi := (dist_pi_lt_iff hr0).1 hdist i
      simpa only [gt_iff_lt, Real.dist_eq] using hi
    calc (u : ℝ) * |(t (φ k)).weights i - t₀.weights i|
        ≤ 1 * |(t (φ k)).weights i - t₀.weights i| :=
          mul_le_mul_of_nonneg_right (unitInterval.le_one u) (abs_nonneg _)
      _ = |(t (φ k)).weights i - t₀.weights i| := one_mul _
      _ < r := hle
  have hseg0 : seg 0 = t₀ := by
    apply e.injective
    ext i
    change (seg 0).weights i = t₀.weights i
    rw [hseg_w 0 i]
    simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
  have hseg1 : seg 1 = t (φ k) := by
    apply e.injective
    ext i
    change (seg 1).weights i = (t (φ k)).weights i
    rw [hseg_w 1 i]
    simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]
  have hjoined : JoinedIn (SineCurves.warsawCircle ∩ Ubox) (s t₀).val (s (t (φ k))).val :=
    ⟨{ toFun := fun u ↦ (s (seg u)).val
       continuous_toFun := (continuous_subtypeVal.comp s.continuous).comp hseg_cont
       source' := by simp only [hseg0]
       target' := by simp only [hseg1] }, hseg_mem⟩
  have hX0 : ∀ p ∈ SineCurves.warsawCircle ∩ Ubox, 0 ≤ p.1 := by
    rintro p ⟨hpW, -⟩
    have hp : p ∈ SineCurves.graph ∪ SineCurves.warsawArc := WarsawCircle.warsawCircle_eq ▸ hpW
    rcases hp with hgr | ((⟨h0, _⟩ | ⟨⟨hx0, _⟩, _⟩) | ⟨h1, _⟩)
    · exact (SineCurves.of_mem_graph hgr).1.1.le
    · exact (mem_singleton_iff.1 h0).ge
    · exact hx0
    · exact (mem_singleton_iff.1 h1).symm ▸ zero_le_one
  have hXgr : ∀ p ∈ SineCurves.warsawCircle ∩ Ubox, 0 < p.1 → p.2 = Real.sin p.1⁻¹ := by
    rintro p ⟨hpW, h1, h2⟩ hpos
    exact (SineCurves.of_mem_graph (warsawCircle_box_mem_graph (p := ⟨p, hpW⟩) hpos h1 h2)).2
  have hzero := SineCurves.fst_eq_zero_of_joinedIn hX0 hXgr hjoined hfst0
  exact (ht (φ k)).1.ne' hzero

/-- The truncated Warsaw circle `W_δ`: the Warsaw circle with the open tail `{0 < x < δ, y > -3/2}`
removed. -/
private def warsawTrunc (δ : ℝ) : Set WarsawCircle :=
  {p | ¬(0 < p.val.1 ∧ p.val.1 < δ ∧ -3 / 2 < p.val.2)}

private theorem isClosed_warsawTrunc (δ : ℝ) : IsClosed (warsawTrunc δ) := by
  have hopen : IsOpen {p : WarsawCircle | 0 < p.val.1 ∧ p.val.1 < δ ∧ -3 / 2 < p.val.2} :=
    (isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      ((isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
        (isOpen_lt continuous_const (continuous_snd.comp continuous_subtypeVal)))
  exact hopen.isClosed_compl

/-- The piecewise linear parameter on `warsawArc`, mapping `{0} × [-2, 1] ∪ [0, 1] × {-2} ∪
{1} × [-2, sin 1]` bijectively onto `[-3, 4 + sin 1]`. -/
private def arcParam (p : ℝ × ℝ) : ℝ := 2 * p.1 + (2 * p.1 - 1) * (p.2 + 2)

private theorem arcParam_injOn : InjOn arcParam SineCurves.warsawArc := by
  rintro ⟨x, y⟩ hx ⟨u, v⟩ hu h
  simp only [SineCurves.warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at hx hu
  simp only [arcParam] at h
  rcases hx with (⟨rfl, _, _⟩ | ⟨⟨_, _⟩, rfl⟩) | ⟨rfl, _, _⟩ <;>
    rcases hu with (⟨rfl, _, _⟩ | ⟨⟨_, _⟩, rfl⟩) | ⟨rfl, _, _⟩ <;>
    apply Prod.ext <;> dsimp <;> linarith

private theorem arcParam_bounds {p : ℝ × ℝ} (h : p ∈ SineCurves.warsawArc) :
    -3 ≤ arcParam p ∧ arcParam p ≤ 4 + Real.sin 1 := by
  obtain ⟨x, y⟩ := p
  simp only [SineCurves.warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at h
  rcases h with (⟨rfl, _, _⟩ | ⟨⟨_, _⟩, rfl⟩) | ⟨rfl, _, _⟩ <;>
    simp only [arcParam] <;> constructor <;> linarith [Real.neg_one_le_sin 1]

private theorem arcParam_agree {p : ℝ × ℝ} (ha : p ∈ SineCurves.warsawArc)
    (hg : p ∈ SineCurves.graph) : arcParam p = 5 + Real.sin 1 - p.1 := by
  obtain ⟨⟨hx, _⟩, hy⟩ := SineCurves.of_mem_graph hg
  simp only [SineCurves.warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at ha
  have := Real.neg_one_le_sin p.1⁻¹
  rcases ha with (⟨h, _⟩ | ⟨_, h⟩) | ⟨h, _⟩
  · linarith
  · linarith
  · simp only [arcParam, hy, h, inv_one]
    ring

open Classical in
/-- The parameter map `W_δ → ℝ` sending `warsawArc` to `[-3, 4 + sin 1]` and the remaining graph
over `[δ, 1]` to `[4 + sin 1, 5 + sin 1 - δ]`. -/
private def warsawTruncParam (δ : ℝ) (p : warsawTrunc δ) : ℝ :=
  if p.val.val ∈ SineCurves.warsawArc then arcParam p.val.val else 5 + Real.sin 1 - p.val.val.1

private theorem warsawTrunc_mem_graph_of_not_arc {δ : ℝ} (p : warsawTrunc δ)
    (hnot : p.val.val ∉ SineCurves.warsawArc) :
    p.val.val ∈ SineCurves.graph ∧ δ ≤ p.val.val.1 := by
  have hp : p.val.val ∈ SineCurves.graph ∪ SineCurves.warsawArc :=
    WarsawCircle.warsawCircle_eq ▸ p.val.property
  have hgr : p.val.val ∈ SineCurves.graph := hp.resolve_right hnot
  obtain ⟨⟨hx0, _⟩, hy⟩ := SineCurves.of_mem_graph hgr
  have hygt : -3 / 2 < p.val.val.2 := by rw [hy]; linarith [Real.neg_one_le_sin p.val.val.1⁻¹]
  have hle : δ ≤ p.val.val.1 := le_of_not_gt fun hlt ↦ p.property ⟨hx0, hlt, hygt⟩
  exact ⟨hgr, hle⟩

private theorem continuous_warsawTruncParam {δ : ℝ} (hδ0 : 0 < δ) :
    Continuous (warsawTruncParam δ) := by
  let z : warsawTrunc δ → ℝ × ℝ := fun p ↦ p.val.val
  have hz : Continuous z := continuous_subtypeVal.comp continuous_subtypeVal
  let A : Set (warsawTrunc δ) := z ⁻¹' SineCurves.warsawArc
  let B : Set (warsawTrunc δ) := z ⁻¹' SineCurves.closedSineCurve ∩ {p | δ ≤ (z p).1}
  have hA : IsClosed A :=
    (((isClosed_singleton.prod isClosed_Icc).union
      (isClosed_Icc.prod isClosed_singleton)).union
      (isClosed_singleton.prod isClosed_Icc)).preimage hz
  have hB : IsClosed B :=
    (SineCurves.isClosed_closedSineCurve.preimage hz).inter (isClosed_le continuous_const hz.fst)
  have hAB : A ∪ B = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases h : p.val.val ∈ SineCurves.warsawArc
    · exact Or.inl h
    · obtain ⟨hgr, hle⟩ := warsawTrunc_mem_graph_of_not_arc p h
      exact Or.inr ⟨Or.inl hgr, hle⟩
  have hB_eq : ∀ p ∈ B, warsawTruncParam δ p = 5 + Real.sin 1 - (z p).1 := by
    intro p ⟨hcl, hle⟩
    have hgr : z p ∈ SineCurves.graph := hcl.resolve_right fun hseg ↦
      (hδ0.trans_le hle).ne' hseg.1
    unfold warsawTruncParam
    split_ifs with h
    · exact arcParam_agree h hgr
    · rfl
  rw [← continuousOn_univ, ← hAB, continuousOn_union_iff_of_isClosed hA hB]
  refine ⟨?_, ?_⟩
  · exact (show Continuous fun p ↦ arcParam (z p) by unfold arcParam; fun_prop).continuousOn.congr
      fun p hp ↦ ite_eq_left hp
  · exact (continuous_const.sub hz.fst).continuousOn.congr hB_eq

private theorem injective_warsawTruncParam {δ : ℝ} :
    Function.Injective (warsawTruncParam δ) := by
  intro p q h
  have hgt : ∀ r : warsawTrunc δ, r.val.val ∉ SineCurves.warsawArc →
      4 + Real.sin 1 < warsawTruncParam δ r := by
    intro r hr
    obtain ⟨hgr, _⟩ := warsawTrunc_mem_graph_of_not_arc r hr
    obtain ⟨⟨_, hx1⟩, hy⟩ := SineCurves.of_mem_graph hgr
    have hne1 : r.val.val.1 ≠ 1 := by
      intro h1
      have hy1 : r.val.val.2 = Real.sin 1 := by simpa only [h1, inv_one] using hy
      exact hr (Or.inr ⟨h1, by rw [hy1]; exact ⟨by linarith [Real.neg_one_le_sin 1], le_rfl⟩⟩)
    have hlt1 : r.val.val.1 < 1 := hx1.lt_of_ne hne1
    simp only [warsawTruncParam, hr, ↓reduceIte]
    linarith
  by_cases hp : p.val.val ∈ SineCurves.warsawArc
  · by_cases hq : q.val.val ∈ SineCurves.warsawArc
    · simp only [warsawTruncParam, hp, hq, ↓reduceIte] at h
      exact Subtype.ext (Subtype.ext (arcParam_injOn hp hq h))
    · have h1 := (arcParam_bounds hp).2
      have h2 := hgt q hq
      rw [show warsawTruncParam δ p = arcParam p.val.val from ite_eq_left hp] at h
      linarith
  · by_cases hq : q.val.val ∈ SineCurves.warsawArc
    · have h1 := (arcParam_bounds hq).2
      have h2 := hgt p hp
      rw [show warsawTruncParam δ q = arcParam q.val.val from ite_eq_left hq] at h
      linarith
    · obtain ⟨hgp, _⟩ := warsawTrunc_mem_graph_of_not_arc p hp
      obtain ⟨hgq, _⟩ := warsawTrunc_mem_graph_of_not_arc q hq
      simp only [warsawTruncParam, hp, hq, ↓reduceIte] at h
      have hx : p.val.val.1 = q.val.val.1 := by linarith
      have hy : p.val.val.2 = q.val.val.2 := by
        rw [(SineCurves.of_mem_graph hgp).2, (SineCurves.of_mem_graph hgq).2, hx]
      exact Subtype.ext (Subtype.ext (Prod.ext hx hy))

private theorem warsawTruncParam_mem_Icc {δ : ℝ} (hδ1 : δ ≤ 1)
    (p : warsawTrunc δ) :
    warsawTruncParam δ p ∈ Icc (-3 : ℝ) (5 + Real.sin 1 - δ) := by
  by_cases hp : p.val.val ∈ SineCurves.warsawArc
  · simp only [warsawTruncParam, hp, ↓reduceIte]
    obtain ⟨h1, h2⟩ := arcParam_bounds hp
    exact ⟨h1, by linarith⟩
  · obtain ⟨hgr, hle⟩ := warsawTrunc_mem_graph_of_not_arc p hp
    obtain ⟨⟨_, hx1⟩, _⟩ := SineCurves.of_mem_graph hgr
    simp only [warsawTruncParam, hp, ↓reduceIte]
    exact ⟨by linarith [Real.neg_one_le_sin 1], by linarith⟩

/-- For every `δ ∈ (0, 1]`, the truncated Warsaw circle `W_δ` is homeomorphic to the closed
interval `[-3, 5 + sin 1 - δ]`. -/
private def warsawTruncHomeo {δ : ℝ} (hδ0 : 0 < δ) (hδ1 : δ ≤ 1) :
    warsawTrunc δ ≃ₜ Icc (-3 : ℝ) (5 + Real.sin 1 - δ) := by
  have _ : CompactSpace (warsawTrunc δ) :=
    isCompact_iff_compactSpace.1 (isClosed_warsawTrunc δ).isCompact
  let f : warsawTrunc δ → Icc (-3 : ℝ) (5 + Real.sin 1 - δ) :=
    fun p ↦ ⟨warsawTruncParam δ p, warsawTruncParam_mem_Icc hδ1 p⟩
  have hf_cont : Continuous f := (continuous_warsawTruncParam hδ0).subtype_mk _
  have hf_inj : Function.Injective f := fun p q h ↦
    injective_warsawTruncParam (congrArg Subtype.val h)
  have hf_surj : Function.Surjective f := by
    rintro ⟨u, hu1, hu2⟩
    by_cases h1 : u ≤ 0
    · have harc : ((0 : ℝ), -2 - u) ∈ SineCurves.warsawArc :=
        Or.inl (Or.inl ⟨rfl, by linarith, by linarith⟩)
      have htr : (⟨((0 : ℝ), -2 - u), Or.inr harc⟩ : WarsawCircle) ∈ warsawTrunc δ := by
        intro hbad; exact lt_irrefl _ hbad.1
      refine ⟨⟨⟨(0, -2 - u), Or.inr harc⟩, htr⟩, Subtype.ext ?_⟩
      simp only [f, warsawTruncParam, harc, ↓reduceIte, arcParam]
      ring
    · push Not at h1
      by_cases h2 : u ≤ 2
      · have harc : (u / 2, (-2 : ℝ)) ∈ SineCurves.warsawArc :=
          Or.inl (Or.inr ⟨⟨by linarith, by linarith⟩, rfl⟩)
        have htr : (⟨(u / 2, (-2 : ℝ)), Or.inr harc⟩ : WarsawCircle) ∈ warsawTrunc δ := by
          intro hbad; linarith [hbad.2.2]
        refine ⟨⟨⟨(u / 2, -2), Or.inr harc⟩, htr⟩, Subtype.ext ?_⟩
        simp only [f, warsawTruncParam, harc, ↓reduceIte, arcParam]
        ring
      · push Not at h2
        by_cases h3 : u ≤ 4 + Real.sin 1
        · have harc : ((1 : ℝ), u - 4) ∈ SineCurves.warsawArc :=
            Or.inr ⟨rfl, by linarith, by linarith⟩
          have htr : (⟨((1 : ℝ), u - 4), Or.inr harc⟩ : WarsawCircle) ∈ warsawTrunc δ := by
            intro hbad; linarith [hbad.2.1]
          refine ⟨⟨⟨(1, u - 4), Or.inr harc⟩, htr⟩, Subtype.ext ?_⟩
          simp only [f, warsawTruncParam, harc, ↓reduceIte, arcParam]
          ring
        · push Not at h3
          let x : ℝ := 5 + Real.sin 1 - u
          have hxδ : δ ≤ x := by dsimp only [x]; linarith
          have hx0 : 0 < x := hδ0.trans_le hxδ
          have hx1 : x < 1 := by dsimp only [x]; linarith
          have hgr : (x, Real.sin x⁻¹) ∈ SineCurves.graph :=
            SineCurves.mk_mem_graph ⟨hx0, hx1.le⟩
          have htr : (⟨(x, Real.sin x⁻¹), Or.inl (Or.inl hgr)⟩ : WarsawCircle) ∈
              warsawTrunc δ := by
            intro hbad; linarith [hbad.2.1]
          have hnot : (x, Real.sin x⁻¹) ∉ SineCurves.warsawArc := by
            rintro ((⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1', _⟩)
            · exact hx0.ne' h0
            · have hm2' : Real.sin x⁻¹ = -2 := hm2
              linarith [Real.neg_one_le_sin x⁻¹]
            · exact hx1.ne h1'
          refine ⟨⟨⟨(x, Real.sin x⁻¹), Or.inl (Or.inl hgr)⟩, htr⟩, Subtype.ext ?_⟩
          simp only [f, warsawTruncParam, hnot, ↓reduceIte, x]
          ring
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hf_inj, hf_surj⟩) hf_cont

private theorem contractible_warsawTrunc {δ : ℝ} (hδ0 : 0 < δ) (hδ1 : δ ≤ 1) :
    ContractibleSpace (warsawTrunc δ) := by
  have hne : (Icc (-3 : ℝ) (5 + Real.sin 1 - δ)).Nonempty :=
    ⟨-3, le_rfl, by linarith [Real.neg_one_le_sin 1]⟩
  have _ : ContractibleSpace (Icc (-3 : ℝ) (5 + Real.sin 1 - δ)) :=
    (convex_Icc (-3 : ℝ) (5 + Real.sin 1 - δ)).contractibleSpace hne
  exact (warsawTruncHomeo hδ0 hδ1).contractibleSpace_iff.2 inferInstance

/-! ### Acyclicity of the Warsaw circle -/

/-- The Warsaw circle is acyclic: it is path connected, and every positive-degree singular cycle
has finite support and therefore lies in a single contractible truncated arc `W_δ`, where it
bounds. -/
theorem warsawCircle_acyclicSpace : AcyclicSpace WarsawCircle := by
  classical
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  cases n with
  | zero => omega
  | succ m =>
    let K := concreteSingularChainComplex ℤ WarsawCircle
    let eH : SingularHomology ℤ WarsawCircle (m + 1) ≅
        (K.sc (m + 1)).moduleCatLeftHomologyData.H :=
      (singularHomologyIsoConcrete ℤ WarsawCircle (m + 1)) ≪≫
        (K.sc (m + 1)).moduleCatHomologyIso
    suffices hsub : Subsingleton (K.sc (m + 1)).moduleCatLeftHomologyData.H from
      eH.toLinearEquiv.toEquiv.subsingleton
    refine subsingleton_of_forall_eq 0 fun x ↦ ?_
    refine Submodule.Quotient.induction_on _ x fun a ↦ ?_
    by_cases hemp : a.val.support = ∅
    · have ha0 : a.val = 0 := Finsupp.support_eq_empty.1 hemp
      have ha : a = 0 := Subtype.ext ha0
      rw [ha]
      rfl
    · have hne : a.val.support.Nonempty := Finset.ne_empty_iff_nonempty.1 hemp
      let δOf : C(StdSimplex ℝ (Fin (m + 2)), WarsawCircle) → ℝ :=
        fun s ↦ Classical.choose (warsawCircle_simplex_misses_tail s)
      have hδOf : ∀ s, 0 < δOf s ∧ δOf s < 1 / 2 ∧
          ∀ t, ¬(0 < (s t).val.1 ∧ (s t).val.1 < δOf s ∧ -3 / 2 < (s t).val.2) :=
        fun s ↦ Classical.choose_spec (warsawCircle_simplex_misses_tail s)
      let δ : ℝ := a.val.support.inf' hne δOf
      have hδ0 : 0 < δ := (Finset.lt_inf'_iff hne).2 fun s _ ↦ (hδOf s).1
      obtain ⟨s₀, hs₀⟩ := hne
      have hδ1 : δ ≤ 1 :=
        (Finset.inf'_le δOf hs₀).trans ((hδOf s₀).2.1.le.trans (by norm_num))
      let ι : C(warsawTrunc δ, WarsawCircle) := ⟨Subtype.val, continuous_subtypeVal⟩
      have hmem : ∀ s ∈ a.val.support, ∀ t, s t ∈ warsawTrunc δ := by
        intro s hs t hbad
        have hle : δ ≤ δOf s := Finset.inf'_le δOf hs
        exact (hδOf s).2.2 t ⟨hbad.1, hbad.2.1.trans_le hle, hbad.2.2⟩
      let liftSimplex : ∀ s, s ∈ a.val.support →
          C(StdSimplex ℝ (Fin (m + 2)), warsawTrunc δ) :=
        fun s hs ↦ ⟨fun t ↦ ⟨s t, hmem s hs t⟩, s.continuous.subtype_mk (hmem s hs)⟩
      let aChain : ConcreteChain ℤ WarsawCircle (m + 1) := a.val
      let c' : ConcreteChain ℤ (warsawTrunc δ) (m + 1) :=
        ∑ s ∈ aChain.support.attach,
          Finsupp.single (liftSimplex s.val s.property) (aChain s.val)
      have hmap_c' : concreteMapChain ℤ ι (m + 1) c' = aChain := by
        simp only [c', map_sum, concreteMapChain_single]
        have hcomp : ∀ s : {x // x ∈ aChain.support},
            ι.comp (liftSimplex s.val s.property) = s.val := fun s ↦
          ContinuousMap.ext fun _ ↦ rfl
        simp_rw [hcomp]
        rw [Finset.sum_attach aChain.support (fun s ↦ Finsupp.single s (aChain s))]
        exact Finsupp.sum_single aChain
      let L := concreteSingularChainComplex ℤ (warsawTrunc δ)
      let φ : L ⟶ K := concreteSingularChainMap ℤ ι
      have hφ_inj : ∀ k, Function.Injective (φ.f k) := fun k ↦
        Finsupp.mapDomain_injective fun s₁ s₂ h ↦
          ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun h t)
      have hc'_ker : (L.sc (m + 1)).g c' = 0 := by
        let q := (ComplexShape.down ℕ).next (m + 1)
        apply hφ_inj q
        rw [map_zero]
        have hcomm := congrArg (fun f : L.X (m + 1) ⟶ K.X q ↦ f c') (φ.comm (m + 1) q)
        change (L.d (m + 1) q ≫ φ.f q) c' = 0
        rw [← hcomm]
        change (K.sc (m + 1)).g ((φ.f (m + 1)) c') = 0
        have hEq : (φ.f (m + 1)) c' = a.val := hmap_c'
        rw [hEq]
        exact a.property
      have _ : ContractibleSpace (warsawTrunc δ) := contractible_warsawTrunc hδ0 hδ1
      have _ : Subsingleton (SingularHomology ℤ (warsawTrunc δ) (m + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
      let eL : SingularHomology ℤ (warsawTrunc δ) (m + 1) ≅
          (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
        (singularHomologyIsoConcrete ℤ (warsawTrunc δ) (m + 1)) ≪≫
          (L.sc (m + 1)).moduleCatHomologyIso
      have hsubL : Subsingleton (L.sc (m + 1)).moduleCatLeftHomologyData.H :=
        eL.toLinearEquiv.toEquiv.symm.subsingleton
      have hq0 : (Submodule.Quotient.mk ⟨c', hc'_ker⟩ :
          (L.sc (m + 1)).moduleCatLeftHomologyData.H) = 0 :=
        hsubL.elim _ _
      rw [Submodule.Quotient.mk_eq_zero] at hq0
      obtain ⟨w', hw'⟩ := hq0
      have hw'_val : (L.sc (m + 1)).f w' = c' := congrArg Subtype.val hw'
      rw [Submodule.Quotient.mk_eq_zero]
      let p := (ComplexShape.down ℕ).prev (m + 1)
      refine ⟨(φ.f p) w', Subtype.ext ?_⟩
      change (K.d p (m + 1)) ((φ.f p) w') = a.val
      have hcomm := congrArg (fun f : L.X p ⟶ K.X (m + 1) ↦ f w') (φ.comm p (m + 1))
      change (φ.f p ≫ K.d p (m + 1)) w' = a.val
      rw [hcomm]
      change (φ.f (m + 1)) ((L.sc (m + 1)).f w') = a.val
      rw [hw'_val]
      exact hmap_c'

/-! ### Circle lifting for general contractible spaces -/

/-- Two continuous real lifts of the same map `I → Circle` that agree at `1` are equal. -/
private theorem circle_lift_unique (f₁ f₂ : C(unitInterval, ℝ))
    (hexp : ∀ t, Circle.exp (f₁ t) = Circle.exp (f₂ t)) (h1 : f₁ 1 = f₂ 1) :
    f₁ = f₂ := by
  have hrange : (fun t ↦ f₁ t - f₂ t) '' univ ⊆ range fun k : ℤ ↦ (k : ℝ) * (2 * Real.pi) := by
    rintro _ ⟨t, -, rfl⟩
    have he : Circle.exp (f₁ t - f₂ t) = 1 := by rw [Circle.exp_sub, hexp t, div_self']
    have h1c : Complex.exp (((f₁ t - f₂ t : ℝ) : ℂ) * Complex.I) = 1 := congrArg Subtype.val he
    rw [Complex.exp_eq_one_iff] at h1c
    obtain ⟨k, hk⟩ := h1c
    refine ⟨k, ?_⟩
    have him := congrArg Complex.im hk
    simpa only [Complex.mul_im, Complex.intCast_re, Complex.mul_re, Complex.re_ofNat,
        Complex.ofReal_re, Complex.im_ofNat, Complex.ofReal_im, mul_zero, sub_zero, Complex.I_im,
        mul_one, zero_mul, add_zero, Complex.I_re, Complex.intCast_im, sub_self,
        Complex.ofReal_sub, Complex.sub_re, Complex.sub_im] using him.symm
  have hconn : _root_.IsPreconnected ((fun t ↦ f₁ t - f₂ t) '' univ) :=
    isPreconnected_univ.image _ (f₁.continuous.sub f₂.continuous).continuousOn
  have hsub : ((fun t ↦ f₁ t - f₂ t) '' univ).Subsingleton := by
    intro u hu v hv
    by_contra huv
    rcases lt_or_gt_of_ne huv with hlt | hlt
    · have hcnt : (Icc u v).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hu hv).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
    · have hcnt : (Icc v u).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hv hu).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
  ext t
  have heq : f₁ t - f₂ t = f₁ 1 - f₂ 1 := hsub ⟨t, mem_univ _, rfl⟩ ⟨1, mem_univ _, rfl⟩
  linarith

/-- If two points `z₁, z₂ : Circle` satisfy `dist (z₁ : ℂ) (z₂ : ℂ) < 1`, then `(z₁ / z₂ : ℂ)`
has strictly positive real part. -/
private theorem circle_div_re_pos {z₁ z₂ : Circle} (hd : dist (z₁ : ℂ) (z₂ : ℂ) < 1) :
    0 < ((z₁ / z₂ : Circle) : ℂ).re := by
  have hlt : ‖(z₁ : ℂ) - (z₂ : ℂ)‖ < 1 := by simpa only [dist_eq_norm] using hd
  have hsq : ‖(z₁ : ℂ) - (z₂ : ℂ)‖ ^ 2 < 1 := by nlinarith [norm_nonneg ((z₁ : ℂ) - (z₂ : ℂ))]
  have h1 : Complex.normSq (z₁ : ℂ) = 1 := Circle.normSq_coe z₁
  have h2 : Complex.normSq (z₂ : ℂ) = 1 := Circle.normSq_coe z₂
  have hdiv : ((z₁ / z₂ : Circle) : ℂ) = (z₁ : ℂ) * starRingEnd ℂ (z₂ : ℂ) := by
    rw [div_eq_mul_inv, Circle.coe_mul, Circle.coe_inv_eq_conj]
  have hre : ((z₁ / z₂ : Circle) : ℂ).re =
      (z₁ : ℂ).re * (z₂ : ℂ).re + (z₁ : ℂ).im * (z₂ : ℂ).im := by
    rw [hdiv]
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, mul_neg, sub_neg_eq_add]
  have hns : Complex.normSq ((z₁ : ℂ) - (z₂ : ℂ)) = ‖(z₁ : ℂ) - (z₂ : ℂ)‖ ^ 2 :=
    Complex.normSq_eq_norm_sq _
  rw [Complex.normSq_apply] at h1 h2 hns
  simp only [Complex.sub_re, Complex.sub_im] at hns
  nlinarith

/-- Local tube lemma for a homotopy `H : I × X → Circle`: around every `x₀ : X`, there is an
open neighbourhood `V` and a mesh `M > 0` such that `H (s, x)` moves by less than `1` across
every subinterval of length `≤ 1 / M`. -/
private theorem homotopy_tube_mesh {X : Type*} [TopologicalSpace X]
    {f g : C(X, Circle)} (H : f.Homotopy g) (x₀ : X) :
    ∃ (V : Set X) (M : ℕ),
      IsOpen V ∧ x₀ ∈ V ∧ 0 < M ∧
      ∀ x ∈ V, ∀ s t : unitInterval, dist s t ≤ 1 / (M : ℝ) →
        dist ((H (s, x) : Circle) : ℂ) ((H (t, x) : Circle) : ℂ) < 1 := by
  have hloc : ∀ t : unitInterval, ∃ (r : ℝ) (W : Set X),
      0 < r ∧ IsOpen W ∧ x₀ ∈ W ∧
      ∀ s ∈ Metric.ball t r, ∀ x ∈ W,
        dist ((H (s, x) : Circle) : ℂ) ((H (t, x₀) : Circle) : ℂ) < 1 / 2 := by
    intro t
    have hcont : ContinuousAt (fun p : unitInterval × X ↦ ((H p : Circle) : ℂ)) (t, x₀) :=
      (continuous_subtypeVal.comp H.continuous).continuousAt
    have hpre : (fun p : unitInterval × X ↦ ((H p : Circle) : ℂ)) ⁻¹'
        Metric.ball ((H (t, x₀) : Circle) : ℂ) (1 / 2) ∈ 𝓝 (t, x₀) :=
      hcont (Metric.ball_mem_nhds _ (by norm_num))
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
    obtain ⟨U₁, hU₁, U₂, hU₂, hU⟩ := hpre
    obtain ⟨r, hr0, hball⟩ := Metric.mem_nhds_iff.1 hU₁
    obtain ⟨W, hWU₂, hWopen, hx₀W⟩ := mem_nhds_iff.1 hU₂
    exact ⟨r, W, hr0, hWopen, hx₀W, fun s hs x hx ↦ hU ⟨hball hs, hWU₂ hx⟩⟩
  choose r W hr0 hWopen hx₀W hball using hloc
  obtain ⟨T, hTcov⟩ := isCompact_univ.elim_finite_subcover (fun t ↦ Metric.ball t (r t))
    (fun _ ↦ Metric.isOpen_ball) (fun t _ ↦ mem_iUnion.2 ⟨t, Metric.mem_ball_self (hr0 t)⟩)
  let V : Set X := ⋂ t ∈ T, W t
  have hVopen : IsOpen V := isOpen_biInter_finset fun t _ ↦ hWopen t
  have hx₀V : x₀ ∈ V := mem_iInter₂.2 fun t _ ↦ hx₀W t
  obtain ⟨δ, hδ0, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (ι := {t // t ∈ T}) (c := fun t ↦ Metric.ball t.val (r t.val))
    (fun _ ↦ Metric.isOpen_ball) (by
      intro s _
      obtain ⟨t, htT, hst⟩ := mem_iUnion₂.1 (hTcov (mem_univ s))
      exact mem_iUnion.2 ⟨⟨t, htT⟩, hst⟩)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ0
  let M : ℕ := N + 1
  refine ⟨V, M, hVopen, hx₀V, Nat.succ_pos N, fun x hxV s t hst ↦ ?_⟩
  obtain ⟨⟨u, huT⟩, huball⟩ := hleb s (mem_univ s)
  have hs_in : s ∈ Metric.ball u (r u) := huball (Metric.mem_ball_self hδ0)
  have ht_in : t ∈ Metric.ball u (r u) := by
    apply huball
    rw [Metric.mem_ball, dist_comm]
    exact hst.trans_lt (by simpa only [Nat.cast_add, Nat.cast_one, one_div, M] using hN)
  have hxWu : x ∈ W u := mem_iInter₂.1 hxV u huT
  have h1 := hball u s hs_in x hxWu
  have h2 := hball u t ht_in x hxWu
  have htri := dist_triangle_right ((H (s, x) : Circle) : ℂ) ((H (t, x) : Circle) : ℂ)
    ((H (u, x₀) : Circle) : ℂ)
  linarith

/-- Every continuous map from a contractible topological space (not necessarily compact) into
`Circle` lifts continuously to `ℝ` through `Circle.exp`. -/
private theorem exists_lift_circle_of_contractible {X : Type*} [TopologicalSpace X]
    [ContractibleSpace X] (g : C(X, Circle)) :
    ∃ G : C(X, ℝ), ∀ x, Circle.exp (G x) = g x := by
  have hnull : g.Nullhomotopic := by
    have hid := id_nullhomotopic X
    have hcomp := hid.comp_right g
    have heq : g.comp (ContinuousMap.id X) = g := by ext x; rfl
    rwa [heq] at hcomp
  obtain ⟨c₀, ⟨H⟩⟩ := hnull
  obtain ⟨θ₀, hθ₀⟩ := Circle.exp_surjective c₀
  have htube := homotopy_tube_mesh H
  -- Given `M > 0` and `x : X` where `H (·, x)` varies by `< 1` on steps of size `≤ 1 / M`,
  -- build the explicit continuous lift `I → ℝ` ending at `θ₀`.
  let pt (M : ℕ) (hM : 0 < M) (k : ℕ) (hk : k ≤ M) : unitInterval :=
    ⟨(k : ℝ) / (M : ℝ), div_nonneg (Nat.cast_nonneg k) (Nat.cast_nonneg M),
      (div_le_one (Nat.cast_pos.2 hM)).2 (by exact_mod_cast hk)⟩
  let liftFormula (M : ℕ) (hM : 0 < M) (x : X) (t : unitInterval) : ℝ :=
    θ₀ + ∑ k : Fin M, Complex.arg
      (((H (max (pt M hM k.val k.isLt.le) t, x) /
        H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ))
  have hlift_props : ∀ (M : ℕ) (hM : 0 < M) (x : X),
      (∀ s t : unitInterval, dist s t ≤ 1 / (M : ℝ) →
        dist ((H (s, x) : Circle) : ℂ) ((H (t, x) : Circle) : ℂ) < 1) →
      Continuous (liftFormula M hM x) ∧
      liftFormula M hM x 1 = θ₀ ∧
      ∀ t : unitInterval, Circle.exp (liftFormula M hM x t) = H (t, x) := by
    intro M hM x hstep
    have hmax_dist : ∀ (k : Fin M) (t : unitInterval),
        dist (max (pt M hM k.val k.isLt.le) t) (max (pt M hM (k.val + 1) k.isLt) t) ≤
          1 / (M : ℝ) := by
      intro k t
      have hMpos : (0 : ℝ) < M := Nat.cast_pos.2 hM
      have hstep_eq : ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) - (k.val : ℝ) / (M : ℝ) = 1 / (M : ℝ) := by
        push_cast; ring
      have hab : (k.val : ℝ) / (M : ℝ) ≤ ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) := by
        linarith [show (0 : ℝ) < 1 / (M : ℝ) by positivity]
      change |max ((k.val : ℝ) / (M : ℝ)) (t : ℝ) -
          max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) (t : ℝ)| ≤ 1 / (M : ℝ)
      rw [abs_of_nonpos (sub_nonpos.2 (max_le_max_right (t : ℝ) hab)), neg_sub]
      have hle : max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) (t : ℝ) ≤
          max ((k.val : ℝ) / (M : ℝ)) (t : ℝ) + 1 / (M : ℝ) :=
        max_le (by linarith [le_max_left ((k.val : ℝ) / (M : ℝ)) (t : ℝ)])
          (by linarith [le_max_right ((k.val : ℝ) / (M : ℝ)) (t : ℝ),
            show (0 : ℝ) < 1 / (M : ℝ) by positivity])
      linarith
    have hcont : Continuous (liftFormula M hM x) := by
      have hterm : ∀ k : Fin M, Continuous fun t : unitInterval ↦ Complex.arg
          (((H (max (pt M hM k.val k.isLt.le) t, x) /
            H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ)) := by
        intro k
        refine continuous_iff_continuousAt.2 fun t ↦ ?_
        have hmap : Continuous fun u : unitInterval ↦
            (((H (max (pt M hM k.val k.isLt.le) u, x) /
              H (max (pt M hM (k.val + 1) k.isLt) u, x) : Circle) : ℂ)) :=
          continuous_subtypeVal.comp
            ((H.continuous.comp ((continuous_const.max continuous_id).prodMk continuous_const)).div'
              (H.continuous.comp ((continuous_const.max continuous_id).prodMk continuous_const)))
        have hslit : (((H (max (pt M hM k.val k.isLt.le) t, x) /
            H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ)) ∈ Complex.slitPlane :=
          Or.inl (circle_div_re_pos (hstep _ _ (hmax_dist k t)))
        exact ContinuousAt.comp
          (f := fun u : unitInterval ↦
            (((H (max (pt M hM k.val k.isLt.le) u, x) /
              H (max (pt M hM (k.val + 1) k.isLt) u, x) : Circle) : ℂ)))
          (Complex.continuousAt_arg hslit) hmap.continuousAt
      dsimp only [liftFormula]
      fun_prop
    have h1 : liftFormula M hM x 1 = θ₀ := by
      have hmax1 : ∀ (k : ℕ) (hk : k ≤ M), max (pt M hM k hk) 1 = 1 := fun k hk ↦
        max_eq_right (unitInterval.le_one _)
      simp only [Circle.coe_div, hmax1, ContinuousMap.Homotopy.apply_one,
          ContinuousMap.const_apply, ne_eq, Circle.coe_ne_zero, not_false_eq_true, div_self,
          Complex.arg_one, Finset.sum_const_zero, add_zero, liftFormula]
    have hexp : ∀ t : unitInterval, Circle.exp (liftFormula M hM x t) = H (t, x) := by
      intro t
      have hterm_exp : ∀ k : Fin M,
          Circle.exp (Complex.arg
            (((H (max (pt M hM k.val k.isLt.le) t, x) /
              H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ))) =
          H (max (pt M hM k.val k.isLt.le) t, x) /
            H (max (pt M hM (k.val + 1) k.isLt) t, x) := by
        intro k
        let w : Circle :=
          H (max (pt M hM k.val k.isLt.le) t, x) / H (max (pt M hM (k.val + 1) k.isLt) t, x)
        apply Circle.ext
        change Complex.exp (Complex.arg (w : ℂ) * Complex.I) = (w : ℂ)
        have hpolar := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        simpa only [Circle.norm_coe w, Complex.ofReal_one, one_mul] using hpolar
      have hprod : ∀ m (hm : m ≤ M),
          Circle.exp (∑ k ∈ Finset.univ.filter (fun k : Fin M ↦ k.val < m),
            Complex.arg
              (((H (max (pt M hM k.val k.isLt.le) t, x) /
                H (max (pt M hM (k.val + 1) k.isLt) t, x) : Circle) : ℂ))) =
          H (max (pt M hM 0 (Nat.zero_le M)) t, x) / H (max (pt M hM m hm) t, x) := by
        intro m
        induction m with
        | zero =>
          intro _
          have hemp : Finset.univ.filter (fun k : Fin M ↦ k.val < 0) = ∅ := by ext k; simp only [
              not_lt_zero, Finset.filter_false, Finset.notMem_empty]
          rw [hemp, Finset.sum_empty, Circle.exp_zero, div_self']
        | succ m ih =>
          intro hm
          let km : Fin M := ⟨m, hm⟩
          have hins : Finset.univ.filter (fun k : Fin M ↦ k.val < m + 1) =
              insert km (Finset.univ.filter (fun k : Fin M ↦ k.val < m)) := by
            ext k
            simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
              Fin.ext_iff, km]
            omega
          have hnotmem : km ∉ Finset.univ.filter (fun k : Fin M ↦ k.val < m) := by simp only [
              Finset.mem_filter, Finset.mem_univ, lt_self_iff_false, and_false, not_false_eq_true,
              km]
          rw [hins, Finset.sum_insert hnotmem, Circle.exp_add, hterm_exp km,
            ih (Nat.le_of_succ_le hm)]
          rw [mul_comm, div_mul_div_cancel]
      have hall : Finset.univ.filter (fun k : Fin M ↦ k.val < M) = Finset.univ := by ext k; simp
      have hpt0 : max (pt M hM 0 (Nat.zero_le M)) t = t :=
        max_eq_right (by simp only [CharP.cast_eq_zero, zero_div, Icc.mk_zero, zero_le, pt])
      have hptM : max (pt M hM M le_rfl) t = 1 := by
        have hM1 : pt M hM M le_rfl = 1 :=
          Subtype.ext (div_self (Nat.cast_ne_zero.2 hM.ne'))
        rw [hM1]
        exact max_eq_left (unitInterval.le_one t)
      have hH1 : H (1, x) = c₀ := H.map_one_left x
      change Circle.exp (θ₀ + ∑ k : Fin M, _) = H (t, x)
      rw [Circle.exp_add, hθ₀, ← hall, hprod M le_rfl, hpt0, hptM, hH1, mul_div_cancel]
    exact ⟨hcont, h1, hexp⟩
  -- For each `x : X`, there is a unique continuous lift `L x : C(I, ℝ)` of `H (·, x)`
  -- with `L x 1 = θ₀`.
  have hexists_path_lift : ∀ x : X, ∃ L : C(unitInterval, ℝ),
      L 1 = θ₀ ∧ ∀ t, Circle.exp (L t) = H (t, x) := by
    intro x
    obtain ⟨V, M, _, hxV, hM, hstep⟩ := htube x
    obtain ⟨hcont, h1, hexp⟩ := hlift_props M hM x (hstep x hxV)
    exact ⟨⟨liftFormula M hM x, hcont⟩, h1, hexp⟩
  choose L hL1 hLexp using hexists_path_lift
  let Gfun : X → ℝ := fun x ↦ L x 0
  have hG_cont : Continuous Gfun := by
    refine continuous_iff_continuousAt.2 fun x₀ ↦ ?_
    obtain ⟨V, M, hVopen, hx₀V, hM, hstep⟩ := htube x₀
    have hagree : ∀ x ∈ V, Gfun x = liftFormula M hM x 0 := by
      intro x hxV
      obtain ⟨hcont, h1, hexp⟩ := hlift_props M hM x (hstep x hxV)
      have heq := circle_lift_unique (L x) ⟨liftFormula M hM x, hcont⟩
        (fun t ↦ (hLexp x t).trans (hexp t).symm) ((hL1 x).trans h1.symm)
      exact ContinuousMap.congr_fun heq 0
    have hform_contAt : ContinuousAt (fun x : X ↦ liftFormula M hM x 0) x₀ := by
      have hterm : ∀ k : Fin M, ContinuousAt (fun x : X ↦ Complex.arg
          (((H (max (pt M hM k.val k.isLt.le) 0, x) /
            H (max (pt M hM (k.val + 1) k.isLt) 0, x) : Circle) : ℂ))) x₀ := by
        intro k
        have hmap : Continuous fun x : X ↦
            (((H (max (pt M hM k.val k.isLt.le) 0, x) /
              H (max (pt M hM (k.val + 1) k.isLt) 0, x) : Circle) : ℂ)) :=
          continuous_subtypeVal.comp
            ((H.continuous.comp (continuous_const.prodMk continuous_id)).div'
              (H.continuous.comp (continuous_const.prodMk continuous_id)))
        have hd : dist (max (pt M hM k.val k.isLt.le) 0) (max (pt M hM (k.val + 1) k.isLt) 0) ≤
            1 / (M : ℝ) := by
          have hMpos : (0 : ℝ) < M := Nat.cast_pos.2 hM
          have hstep_eq :
              ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) - (k.val : ℝ) / (M : ℝ) = 1 / (M : ℝ) := by
            push_cast; ring
          have hab : (k.val : ℝ) / (M : ℝ) ≤ ((k.val + 1 : ℕ) : ℝ) / (M : ℝ) := by
            linarith [show (0 : ℝ) < 1 / (M : ℝ) by positivity]
          change |max ((k.val : ℝ) / (M : ℝ)) 0 - max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) 0| ≤
            1 / (M : ℝ)
          rw [abs_of_nonpos (sub_nonpos.2 (max_le_max_right (0 : ℝ) hab)), neg_sub]
          have hle : max (((k.val + 1 : ℕ) : ℝ) / (M : ℝ)) 0 ≤
              max ((k.val : ℝ) / (M : ℝ)) 0 + 1 / (M : ℝ) :=
            max_le (by linarith [le_max_left ((k.val : ℝ) / (M : ℝ)) (0 : ℝ)])
              (by linarith [le_max_right ((k.val : ℝ) / (M : ℝ)) (0 : ℝ),
                show (0 : ℝ) < 1 / (M : ℝ) by positivity])
          linarith
        have hslit : (((H (max (pt M hM k.val k.isLt.le) 0, x₀) /
            H (max (pt M hM (k.val + 1) k.isLt) 0, x₀) : Circle) : ℂ)) ∈ Complex.slitPlane :=
          Or.inl (circle_div_re_pos (hstep x₀ hx₀V _ _ hd))
        exact ContinuousAt.comp
          (f := fun x : X ↦
            (((H (max (pt M hM k.val k.isLt.le) 0, x) /
              H (max (pt M hM (k.val + 1) k.isLt) 0, x) : Circle) : ℂ)))
          (Complex.continuousAt_arg hslit) hmap.continuousAt
      dsimp only [liftFormula]
      fun_prop
    exact hform_contAt.congr (Filter.eventuallyEq_iff_exists_mem.2
      ⟨V, hVopen.mem_nhds hx₀V, fun x hx ↦ (hagree x hx).symm⟩)
  refine ⟨⟨Gfun, hG_cont⟩, fun x ↦ ?_⟩
  change Circle.exp (L x 0) = g x
  rw [hLexp x 0]
  exact H.map_zero_left x

/-! ### Failure of weak local contractibility of the Warsaw circle -/

/-- The lower closing arc of the Warsaw circle from `(0, 0)` to `(1, sin 1)`. -/
private def warsawLowerSubarc : Set (ℝ × ℝ) :=
  ({0} ×ˢ Icc (-2 : ℝ) 0) ∪ (Icc (0 : ℝ) 1 ×ˢ {-2}) ∪ ({1} ×ˢ Icc (-2 : ℝ) (Real.sin 1))

/-- Any path-connected neighbourhood of `(0, 0)` in the Warsaw circle contains the entire
oscillating graph and the lower closing arc `warsawLowerSubarc`. -/
private theorem warsawCircle_nhds_contains_graph_and_arc {N : Set WarsawCircle}
    (hNnhds : N ∈ 𝓝 (⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩ : WarsawCircle))
    [PathConnectedSpace N] :
    (∀ p : WarsawCircle, p.val ∈ warsawLowerSubarc → p ∈ N) ∧
    (∀ p : WarsawCircle, p.val ∈ SineCurves.graph → p ∈ N) := by
  classical
  let p₀ : WarsawCircle := ⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩
  have hp₀N : p₀ ∈ N := mem_of_mem_nhds hNnhds
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hNnhds
  have hreach : ∀ r : ℝ, 0 < r →
      ∃ x₀ ∈ Ioc (0 : ℝ) r,
        ∀ p : WarsawCircle,
          (p.val ∈ SineCurves.warsawArc ∧ -2 ≤ arcParam p.val) ∨
          (p.val ∈ SineCurves.graph ∧ x₀ ≤ p.val.1) → p ∈ N := by
    intro r hr
    obtain ⟨x₀, hx₀, hsin₀⟩ := SineCurves.exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num)
      (lt_min (lt_min (half_pos hε) hr) one_pos)
    have hx₀_eps : x₀ < ε :=
      hx₀.2.trans_lt (((min_le_left _ _).trans (min_le_left _ _)).trans_lt (half_lt_self hε))
    have hx₀_r : x₀ ≤ r := hx₀.2.trans ((min_le_left _ _).trans (min_le_right _ _))
    have hx₀_1 : x₀ ≤ 1 := hx₀.2.trans (min_le_right _ _)
    let q₀ : WarsawCircle :=
      ⟨(x₀, Real.sin x₀⁻¹), Or.inl (Or.inl (SineCurves.mk_mem_graph ⟨hx₀.1, hx₀_1⟩))⟩
    have hq₀N : q₀ ∈ N := by
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq]
      change max (dist x₀ 0) (dist (Real.sin x₀⁻¹) 0) < ε
      rw [hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1, max_eq_left hx₀.1.le]
      exact hx₀_eps
    have hjoined : Joined (⟨p₀, hp₀N⟩ : N) ⟨q₀, hq₀N⟩ := PathConnectedSpace.joined _ _
    let γ := hjoined.somePath
    let proj1 : C(StdSimplex ℝ (Fin 2), unitInterval) :=
      ⟨fun s ↦ ⟨s.weights 1, s.weights_nonneg 1, s.weights_apply_le_one 1⟩,
        ((continuous_apply (1 : Fin 2)).comp
          (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous).subtype_mk _⟩
    let sSimplex : C(StdSimplex ℝ (Fin 2), WarsawCircle) :=
      (⟨Subtype.val, continuous_subtypeVal⟩ : C(N, WarsawCircle)).comp
        (γ.toContinuousMap.comp proj1)
    obtain ⟨δ, hδ0, hδhalf, hmiss⟩ := warsawCircle_simplex_misses_tail sSimplex
    have hγ_miss : ∀ u : unitInterval, (γ u).val ∈ warsawTrunc δ := by
      intro u
      let s : StdSimplex ℝ (Fin 2) :=
        Convexity.convexCombPair (R := ℝ) (unitInterval.symm u) u
          (unitInterval.nonneg _) (unitInterval.nonneg _) (by simp)
          (StdSimplex.single 0) (StdSimplex.single 1)
      have hs1 : proj1 s = u := by
        apply Subtype.ext
        change s.weights 1 = (u : ℝ)
        simp only [unitInterval.coe_symm_eq, Fin.isValue, StdSimplex.weights_convexCombPair,
            StdSimplex.weights_single, Finsupp.smul_single, smul_eq_mul, mul_one,
            Finsupp.single_sub, Finsupp.coe_add, Finsupp.coe_sub, Pi.add_apply, Pi.sub_apply,
            ne_eq, one_ne_zero, not_false_eq_true, Finsupp.single_eq_of_ne, sub_self,
            Finsupp.single_eq_same, zero_add, s]
      have hEq : sSimplex s = (γ u).val := by simp only [ContinuousMap.comp_apply, hs1,
          Path.coe_toContinuousMap, ContinuousMap.coe_mk, sSimplex]
      rw [← hEq]
      exact hmiss s
    have hδ_le_x₀ : δ ≤ x₀ := by
      have h1 := hγ_miss 1
      have hγ1 : (γ 1).val = q₀ := congrArg Subtype.val γ.target
      rw [hγ1] at h1
      by_contra hlt
      push Not at hlt
      exact h1 ⟨hx₀.1, hlt, by change -3 / 2 < Real.sin x₀⁻¹; rw [hsin₀]; norm_num⟩
    let γT : C(unitInterval, warsawTrunc δ) :=
      ⟨fun u ↦ ⟨(γ u).val, hγ_miss u⟩,
        (continuous_subtypeVal.comp γ.continuous).subtype_mk hγ_miss⟩
    let ψ : unitInterval → ℝ := fun u ↦ warsawTruncParam δ (γT u)
    have hψ_cont : Continuous ψ := (continuous_warsawTruncParam hδ0).comp γT.continuous
    have hψ0 : ψ 0 = -2 := by
      have hγ0 : (γT 0).val = p₀ := congrArg Subtype.val γ.source
      have hp₀arc : p₀.val ∈ SineCurves.warsawArc :=
        Or.inl (Or.inl ⟨rfl, by norm_num, by norm_num⟩)
      change warsawTruncParam δ (γT 0) = -2
      simp only [warsawTruncParam, hγ0, hp₀arc, ↓reduceIte, arcParam, p₀]
      norm_num
    have hψ1 : ψ 1 = 5 + Real.sin 1 - x₀ := by
      have hγ1 : (γT 1).val = q₀ := congrArg Subtype.val γ.target
      change warsawTruncParam δ (γT 1) = 5 + Real.sin 1 - x₀
      simp only [warsawTruncParam, hγ1]
      by_cases hqa : q₀.val ∈ SineCurves.warsawArc
      · rw [ite_eq_left hqa, arcParam_agree hqa (SineCurves.mk_mem_graph ⟨hx₀.1, hx₀_1⟩)]
      · rw [ite_eq_right hqa]
    refine ⟨x₀, ⟨hx₀.1, hx₀_r⟩, fun p hp ↦ ?_⟩
    have hp_trunc : p ∈ warsawTrunc δ := by
      rcases hp with ⟨harc, _⟩ | ⟨hgr, hle⟩
      · intro ⟨hx, _, hy⟩
        rcases harc with (⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1, _⟩
        · exact hx.ne' h0
        · have : p.val.2 = -2 := hm2; linarith
        · have : p.val.1 = 1 := h1; linarith
      · intro ⟨_, hlt, _⟩
        linarith
    have hp_val : warsawTruncParam δ ⟨p, hp_trunc⟩ ∈ Icc (-2 : ℝ) (5 + Real.sin 1 - x₀) := by
      rcases hp with ⟨harc, hge⟩ | ⟨hgr, hle⟩
      · simp only [warsawTruncParam, harc, ↓reduceIte]
        exact ⟨hge, by linarith [(arcParam_bounds harc).2]⟩
      · have hEq : warsawTruncParam δ ⟨p, hp_trunc⟩ = 5 + Real.sin 1 - p.val.1 := by
          unfold warsawTruncParam
          split_ifs with ha
          · exact arcParam_agree ha hgr
          · rfl
        rw [hEq]
        exact ⟨by linarith [(SineCurves.of_mem_graph hgr).1.2, Real.neg_one_le_sin 1], by linarith⟩
    have hmem_Icc : warsawTruncParam δ ⟨p, hp_trunc⟩ ∈ Icc (ψ 0) (ψ 1) := by
      rw [hψ0, hψ1]; exact hp_val
    obtain ⟨u, -, hu⟩ :=
      intermediate_value_Icc (zero_le_one : (0 : unitInterval) ≤ 1) hψ_cont.continuousOn hmem_Icc
    have heq : γT u = ⟨p, hp_trunc⟩ := injective_warsawTruncParam hu
    have hval : (γ u).val = p := congrArg Subtype.val heq
    rw [← hval]
    exact (γ u).property
  refine ⟨?_, ?_⟩
  · obtain ⟨x₀, _, hsub⟩ := hreach 1 one_pos
    intro p hp
    apply hsub p
    refine Or.inl ⟨?_, ?_⟩
    · rcases hp with (⟨h0, hy1, hy2⟩ | hbot) | hright
      · exact Or.inl (Or.inl ⟨h0, hy1, by linarith⟩)
      · exact Or.inl (Or.inr hbot)
      · exact Or.inr hright
    · rcases hp with (⟨h0, hy1, hy2⟩ | ⟨⟨hx1, hx2⟩, hm2⟩) | ⟨h1, hy1, hy2⟩
      · have h0' : p.val.1 = 0 := h0
        simp only [arcParam, h0']; linarith
      · have hm2' : p.val.2 = -2 := hm2
        simp only [arcParam, hm2']; linarith
      · have h1' : p.val.1 = 1 := h1
        simp only [arcParam, h1']; linarith
  · intro p hgr
    obtain ⟨x₀, hx₀, hsub⟩ := hreach p.val.1 (SineCurves.of_mem_graph hgr).1.1
    exact hsub p (Or.inr ⟨hgr, hx₀.2⟩)

/-- A continuous real function whose image under `Circle.exp` is identically `1` on a preconnected
subset `S` is constant on `S`. -/
private theorem const_of_exp_eq_one {X : Type*} [TopologicalSpace X] {S : Set X}
    (hSc : _root_.IsPreconnected S) (h : X → ℝ) (hh : Continuous h)
    (hexp : ∀ p ∈ S, Circle.exp (h p) = 1) {a b : X} (ha : a ∈ S) (hb : b ∈ S) :
    h a = h b := by
  have hrange : h '' S ⊆ range fun k : ℤ ↦ (k : ℝ) * (2 * Real.pi) := by
    rintro _ ⟨p, hpS, rfl⟩
    have h1 : Complex.exp ((h p : ℂ) * Complex.I) = 1 := congrArg Subtype.val (hexp p hpS)
    rw [Complex.exp_eq_one_iff] at h1
    obtain ⟨k, hk⟩ := h1
    have hreal : h p = (k : ℝ) * (2 * Real.pi) := by
      have him := congrArg Complex.im hk
      simpa only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
          Complex.I_re, mul_zero, add_zero, Complex.intCast_re, Complex.mul_re, Complex.re_ofNat,
          Complex.im_ofNat, sub_zero, zero_mul, Complex.intCast_im, sub_self] using him
    exact ⟨k, hreal.symm⟩
  have hconn : _root_.IsPreconnected (h '' S) := hSc.image h hh.continuousOn
  have hsub : (h '' S).Subsingleton := by
    intro u hu v hv
    by_contra huv
    rcases lt_or_gt_of_ne huv with hlt | hlt
    · have hcnt : (Icc u v).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hu hv).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
    · have hcnt : (Icc v u).Countable :=
        (countable_range _).mono ((hconn.Icc_subset hv hu).trans hrange)
      have hle := hcnt.le_aleph0
      rw [Cardinal.mk_Icc_real hlt] at hle
      exact not_le_of_gt Cardinal.aleph0_lt_continuum hle
  exact hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩

/-- The Warsaw circle is not weakly locally contractible: no neighbourhood of `(0, 0)` is
contractible. Any path-connected neighbourhood of `(0, 0)` must contain the entire oscillating
graph and the lower closing arc from `(0, 0)` to `(1, sin 1)`, so a real lift of the degree-one
map `WarsawCircle → Circle` on that neighbourhood yields a contradiction. -/
theorem warsawCircle_not_weakLocalContractible :
    ¬LocalHomotopy.WeakLocalContractible WarsawCircle := by
  classical
  intro h
  let p₀ : WarsawCircle := ⟨(0, 0), Or.inl (Or.inr SineCurves.zero_mem_limitSegment)⟩
  obtain ⟨N, hNnhds, hNcontr⟩ := h p₀
  have _ : ContractibleSpace N := hNcontr
  have hp₀N : p₀ ∈ N := mem_of_mem_nhds hNnhds
  obtain ⟨hA₀_sub, hgraph_sub⟩ := warsawCircle_nhds_contains_graph_and_arc hNnhds
  have hsin_pos : 0 < Real.sin 1 + 2 := by linarith [Real.neg_one_le_sin 1]
  let θarc : ℝ × ℝ → ℝ := fun p ↦
    (Real.pi / 3) * ((1 - p.1) * min (p.2 + 1) 0 - 2 * p.1 - p.1 * (p.2 + 2) / (Real.sin 1 + 2))
  have hθarc_cont : Continuous θarc := by dsimp only [θarc]; fun_prop
  let Fcl : Set WarsawCircle := {p | p.val ∈ SineCurves.closedSineCurve}
  let Farc : Set WarsawCircle := {p | p.val ∈ SineCurves.warsawArc}
  have hFcl_cl : IsClosed Fcl := SineCurves.isClosed_closedSineCurve.preimage continuous_subtypeVal
  have hFarc_cl : IsClosed Farc := by
    have hwa : IsClosed SineCurves.warsawArc :=
      ((isClosed_singleton.prod isClosed_Icc).union
        (isClosed_Icc.prod isClosed_singleton)).union (isClosed_singleton.prod isClosed_Icc)
    exact hwa.preimage continuous_subtypeVal
  have hFcov : Fcl ∪ Farc = univ := eq_univ_of_forall fun p ↦ p.property
  let gCl : WarsawCircle → Circle := fun p ↦ Circle.exp (Real.pi * p.val.1)
  let gArc : WarsawCircle → Circle := fun p ↦ Circle.exp (θarc p.val)
  have hgCl_cont : Continuous gCl :=
    Circle.exp.continuous.comp (continuous_const.mul (continuous_fst.comp continuous_subtypeVal))
  have hgArc_cont : Continuous gArc :=
    Circle.exp.continuous.comp (hθarc_cont.comp continuous_subtypeVal)
  have hagree : ∀ p ∈ Fcl ∩ Farc, gCl p = gArc p := by
    rintro p ⟨hcl, harc⟩
    rcases hcl with hgr | ⟨hp1, hp2⟩
    · obtain ⟨⟨hx0, _⟩, hy⟩ := SineCurves.of_mem_graph hgr
      have hy_gt : -2 < p.val.2 := by linarith [Real.neg_one_le_sin p.val.1⁻¹]
      rcases harc with (⟨h0, _⟩ | ⟨_, hm2⟩) | ⟨h1, _⟩
      · exact (hx0.ne' h0).elim
      · have : p.val.2 = -2 := hm2; linarith
      · have hx : p.val.1 = 1 := h1
        have hy1 : p.val.2 = Real.sin 1 := by simpa only [hx, inv_one] using hy
        have hθ : θarc p.val = -Real.pi := by
          dsimp only [θarc]
          rw [hx, hy1, sub_self, zero_mul, zero_sub, one_mul, div_self hsin_pos.ne']
          ring
        change Circle.exp (Real.pi * p.val.1) = Circle.exp (θarc p.val)
        rw [hx, mul_one, hθ]
        apply Circle.ext
        simp only [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.exp_neg, Circle.coe_inv, inv_neg,
            inv_one]
    · have hx : p.val.1 = 0 := hp1
      have hmin : min (p.val.2 + 1) 0 = 0 := min_eq_right (by linarith [hp2.1])
      have hθ : θarc p.val = 0 := by dsimp only [θarc]; rw [hx, hmin]; ring
      change Circle.exp (Real.pi * p.val.1) = Circle.exp (θarc p.val)
      rw [hx, mul_zero, hθ]
  let gFun : WarsawCircle → Circle := fun p ↦ if p ∈ Fcl then gCl p else gArc p
  have hg_cont : Continuous gFun := by
    rw [continuous_iff_isClosed]
    intro C hCc
    have hpre : gFun ⁻¹' C = (Fcl ∩ gCl ⁻¹' C) ∪ (Farc ∩ gArc ⁻¹' C) := by
      ext p
      simp only [mem_preimage, mem_union, mem_inter_iff, gFun]
      by_cases hC : p ∈ Fcl
      · simp only [hC, ↓reduceIte, true_and]
        exact ⟨Or.inl, fun h ↦ h.elim id fun ⟨hA, h⟩ ↦ by rwa [hagree p ⟨hC, hA⟩]⟩
      · have hA : p ∈ Farc := (show p ∈ Fcl ∪ Farc by rw [hFcov]; trivial).resolve_left hC
        simp only [hC, ↓reduceIte, false_and, false_or, hA, true_and]
    rw [hpre]
    exact (hFcl_cl.inter (hCc.preimage hgCl_cont)).union (hFarc_cl.inter (hCc.preimage hgArc_cont))
  let gN : C(N, Circle) := ⟨fun p ↦ gFun p.val, hg_cont.comp continuous_subtypeVal⟩
  obtain ⟨G, hGlift⟩ := exists_lift_circle_of_contractible gN
  let p₁ : WarsawCircle :=
    ⟨(1, Real.sin 1),
      Or.inl (Or.inl (by simpa only [inv_one] using SineCurves.mk_mem_graph ⟨zero_lt_one, le_rfl⟩))⟩
  have hp₁N : p₁ ∈ N := hgraph_sub p₁ (by simpa using SineCurves.mk_mem_graph ⟨zero_lt_one, le_rfl⟩)
  let p₀N : N := ⟨p₀, hp₀N⟩
  let p₁N : N := ⟨p₁, hp₁N⟩
  let S₁ : Set N := {p | p.val.val ∈ SineCurves.sineCurve}
  have hS₁_conn : _root_.IsPreconnected S₁ := by
    let emb : N → ℝ × ℝ := fun p ↦ p.val.val
    have hemb : Topology.IsInducing emb :=
      Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
    rw [← hemb.isPreconnected_image (s := S₁)]
    have himg : emb '' S₁ = SineCurves.sineCurve := by
      ext x
      simp only [S₁, emb, mem_image]
      constructor
      · rintro ⟨p, hp, rfl⟩; exact hp
      · intro hx
        rcases hx with rfl | hgr
        · exact ⟨p₀N, mem_insert _ _, rfl⟩
        · exact ⟨⟨⟨x, Or.inl (Or.inl hgr)⟩, hgraph_sub ⟨x, Or.inl (Or.inl hgr)⟩ hgr⟩,
            Or.inr hgr, rfl⟩
    rw [himg]
    exact TopologistsSineCurve.isConnected_sineCurve.isPreconnected
  let S₂ : Set N := {p | p.val.val ∈ warsawLowerSubarc}
  have hS₂_conn : _root_.IsPreconnected S₂ := by
    let emb : N → ℝ × ℝ := fun p ↦ p.val.val
    have hemb : Topology.IsInducing emb :=
      Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
    rw [← hemb.isPreconnected_image (s := S₂)]
    have himg : emb '' S₂ = warsawLowerSubarc := by
      ext x
      simp only [S₂, emb, mem_image]
      constructor
      · rintro ⟨p, hp, rfl⟩; exact hp
      · intro hx
        have hxA : x ∈ SineCurves.warsawArc := by
          rcases hx with (⟨h0, hy1, hy2⟩ | hbot) | hright
          · exact Or.inl (Or.inl ⟨h0, hy1, by linarith⟩)
          · exact Or.inl (Or.inr hbot)
          · exact Or.inr hright
        exact ⟨⟨⟨x, Or.inr hxA⟩, hA₀_sub ⟨x, Or.inr hxA⟩ hx⟩, hx, rfl⟩
    rw [himg]
    have h1 : _root_.IsPreconnected (({0} : Set ℝ) ×ˢ Icc (-2 : ℝ) 0) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h2 : _root_.IsPreconnected (Icc (0 : ℝ) 1 ×ˢ ({-2} : Set ℝ)) :=
      isPreconnected_Icc.prod isPreconnected_singleton
    have h3 : _root_.IsPreconnected (({1} : Set ℝ) ×ˢ Icc (-2 : ℝ) (Real.sin 1)) :=
      isPreconnected_singleton.prod isPreconnected_Icc
    have h12 : _root_.IsPreconnected (({0} : Set ℝ) ×ˢ Icc (-2 : ℝ) 0 ∪
        Icc (0 : ℝ) 1 ×ˢ ({-2} : Set ℝ)) :=
      h1.union ((0 : ℝ), (-2 : ℝ)) ⟨rfl, le_rfl, by norm_num⟩ ⟨⟨le_rfl, zero_le_one⟩, rfl⟩ h2
    exact h12.union ((1 : ℝ), (-2 : ℝ))
      (Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩) ⟨rfl, le_rfl, by linarith [Real.neg_one_le_sin 1]⟩ h3
  have hp₀S₁ : p₀N ∈ S₁ := mem_insert _ _
  have hp₁S₁ : p₁N ∈ S₁ := Or.inr (by simpa using SineCurves.mk_mem_graph ⟨zero_lt_one, le_rfl⟩)
  have hp₀S₂ : p₀N ∈ S₂ := Or.inl (Or.inl ⟨rfl, by norm_num, le_rfl⟩)
  have hp₁S₂ : p₁N ∈ S₂ := Or.inr ⟨rfl, by linarith [Real.neg_one_le_sin 1], le_rfl⟩
  have heq_cl := const_of_exp_eq_one hS₁_conn (fun p ↦ G p - Real.pi * p.val.val.1)
    (G.continuous.sub (continuous_const.mul
      (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))))
    (fun p hp ↦ by
      rw [Circle.exp_sub, hGlift p]
      have hF : p.val ∈ Fcl := by
        rcases hp with h0 | hgr
        · exact Or.inr (h0 ▸ SineCurves.zero_mem_limitSegment)
        · exact Or.inl hgr
      change gFun p.val / gCl p.val = 1
      simp only [gFun, hF, ↓reduceIte, div_self']) hp₀S₁ hp₁S₁
  have heq_arc := const_of_exp_eq_one hS₂_conn (fun p ↦ G p - θarc p.val.val)
    (G.continuous.sub (hθarc_cont.comp (continuous_subtypeVal.comp continuous_subtypeVal)))
    (fun p hp ↦ by
      rw [Circle.exp_sub, hGlift p]
      have hA : p.val ∈ Farc := by
        rcases hp with (⟨h0, hy1, hy2⟩ | hbot) | hright
        · exact Or.inl (Or.inl ⟨h0, hy1, by linarith⟩)
        · exact Or.inl (Or.inr hbot)
        · exact Or.inr hright
      change gFun p.val / gArc p.val = 1
      by_cases hC : p.val ∈ Fcl
      · simp only [gFun, hC, ↓reduceIte, hagree p.val ⟨hC, hA⟩, div_self']
      · simp only [gFun, hC, ↓reduceIte, div_self']) hp₀S₂ hp₁S₂
  have hθ0 : θarc p₀.val = 0 := by
    change (Real.pi / 3) * ((1 - 0) * min (0 + 1) 0 - 2 * 0 - 0 * (0 + 2) / (Real.sin 1 + 2)) = 0
    simp only [sub_zero, zero_add, zero_le_one, inf_of_le_right, mul_zero, sub_self, zero_mul,
        zero_div]
  have hθ1 : θarc p₁.val = -Real.pi := by
    change (Real.pi / 3) * ((1 - 1) * min (Real.sin 1 + 1) 0 - 2 * 1 -
      1 * (Real.sin 1 + 2) / (Real.sin 1 + 2)) = -Real.pi
    rw [sub_self, zero_mul, zero_sub, one_mul, div_self hsin_pos.ne']
    ring
  change G p₀N - Real.pi * 0 = G p₁N - Real.pi * 1 at heq_cl
  change G p₀N - θarc p₀.val = G p₁N - θarc p₁.val at heq_arc
  rw [hθ0, hθ1] at heq_arc
  linarith [Real.pi_pos]

end TopologyByExample.SatW1Warsaw

end
end _Consolidated_006
