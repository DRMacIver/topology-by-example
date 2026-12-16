/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Data.Fintype.Sum
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.SpacesCore
public import TopologyByExample.Cardinals.SparseTwin005
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerPeakCone`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerPeakMeagre
section _Consolidated_001

/-!
# Well-ordered families of eventually increasing words

A continuous map from a second-countable space into the product of
countably many one-point compactifications of a discrete alphabet
cannot visit a well-ordered scale on a nonmeagre set, provided the
individual fibers over scale points have empty interior.

For a nonmeagre family of preimages, take a countable dense sample.
If each initial segment is meagre, then above any prescribed member
there are nonmeagrely many later ones. These are covered by countably
many closed sets of points whose words dominate the prescribed word
beyond a fixed coordinate, with infinity allowed. One such closed
set must contain a sample point in its interior. Thus the sample is
cofinal and the whole family is meagre, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L : Type} [LinearOrder I] [LinearOrder L]

/-- A family strictly increasing under eventual domination. -/
def Increasing (b : L → ℕ → I) : Prop :=
  ∀ ⦃α β : L⦄, α < β → ∃ n : ℕ, ∀ k ≥ n, b α k < b β k

/-- Discrete letters with one point added at infinity. -/
abbrev Word (I : Type) := ℕ → OnePoint I

/-- Read an ordinary word as a word in the extended alphabet. -/
def plain (a : ℕ → I) : Word I := fun k => a k

theorem Increasing.injective {b : L → ℕ → I} (hb : Increasing b) :
    Injective (fun α => plain (b α)) := by
  intro α β he
  have hle : ∀ ⦃γ δ⦄, plain (b γ) = plain (b δ) → δ ≤ γ := by
    intro γ δ h
    by_contra! hlt
    obtain ⟨k, hk⟩ := hb hlt
    exact (hk k le_rfl).ne (OnePoint.coe_injective (congrFun h k))
  exact le_antisymm (hle he.symm) (hle he)

variable [TopologicalSpace I] [DiscreteTopology I]

omit [LinearOrder I] in
theorem isOpen_letter (i : I) : IsOpen ({(i : OnePoint I)} : Set (OnePoint I)) := by
  simpa using (OnePoint.isOpenMap_coe (X := I) _ (isOpen_discrete ({i} : Set I)))

variable {T : Type} [TopologicalSpace T]

/-- Beyond n, every finite letter must be strictly larger than the corresponding
letter of a. This condition is closed. -/
private def dominates (f : T → Word I) (a : ℕ → I) (n : ℕ) : Set T :=
  ⋂ k ≥ n, ⋂ i : I, ⋂ (_ : i ≤ a k), {x : T | f x k ≠ i}

private theorem closed_dominates {f : T → Word I} (hf : Continuous f) (a : ℕ → I) (n : ℕ) :
    IsClosed (dominates f a n) := by
  refine isClosed_iInter fun k => isClosed_iInter fun _ =>
    isClosed_iInter fun i => isClosed_iInter fun _ => ?_
  exact ((isOpen_letter i).preimage ((continuous_apply k).comp hf)).isClosed_compl

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem mem_dominates {f : T → Word I} {x : T} {a d : ℕ → I}
    (hx : f x = plain d) {n : ℕ} :
    x ∈ dominates f a n ↔ ∀ k ≥ n, a k < d k := by
  simp only [dominates, mem_iInter, mem_ofPred, hx, plain, ne_eq, OnePoint.coe_eq_coe]
  constructor
  · intro h k hk
    exact lt_of_not_ge fun hle => h k hk (d k) hle rfl
  · rintro h k hk i hi rfl
    exact (h k hk).not_ge hi

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem Increasing.lt_of_mem {b : L → ℕ → I} (hb : Increasing b)
    {f : T → Word I} {x : T} {α β : L} (hx : f x = plain (b β))
    {n : ℕ} (hd : x ∈ dominates f (b α) n) : α < β := by
  have h := (mem_dominates hx).mp hd
  rcases lt_trichotomy α β with hl | rfl | hg
  · exact hl
  · exact (lt_irrefl _ (h n le_rfl)).elim
  obtain ⟨m, hm⟩ := hb hg
  exact False.elim <| (h (max m n) (le_max_right _ _)).not_ge (hm _ (le_max_left _ _)).le

private theorem meagre_of_initial_segments [SecondCountableTopology T]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → Word I} (hf : Continuous f)
    (S : Set L) (hS : ∀ α ∈ S, IsMeagre {x : T | ∃ β ∈ S, β ≤ α ∧ f x = plain (b β)}) :
    IsMeagre {x : T | ∃ α ∈ S, f x = plain (b α)} := by
  let A := {x : T | ∃ α ∈ S, f x = plain (b α)}
  obtain ⟨D, hDc, hDA, hAD⟩ := exists_countable_dense_subset A
  have hindex (y : D) : ∃ α ∈ S, f y.val = plain (b α) := hDA y.property
  choose a ha he using hindex
  have : Countable D := hDc
  by_contra hn
  apply hn
  refine (isMeagre_iUnion (fun y : D => hS (a y) (ha y))).mono ?_
  rintro x ⟨α, hα, hx⟩
  have hit : ∃ n, ∃ y ∈ A, y ∈ interior (dominates f (b α) n) := by
    by_contra! hmiss
    apply hn
    have hfront (n : ℕ) : IsMeagre (frontier (dominates f (b α) n)) :=
      IsNowhereDense.isMeagre
        (isClosed_frontier.isNowhereDense_iff.mpr
          (interior_frontier (closed_dominates hf (b α) n)))
    refine ((hS α hα).union (isMeagre_iUnion hfront)).mono ?_
    rintro y ⟨β, hβ, hy⟩
    rcases le_or_gt β α with h | h
    · exact Or.inl ⟨β, hβ, h, hy⟩
    obtain ⟨n, hk⟩ := hb h
    refine Or.inr (mem_iUnion.mpr ⟨n, ?_⟩)
    rw [(closed_dominates hf (b α) n).frontier_eq]
    exact ⟨(mem_dominates hy).mpr hk, hmiss n y ⟨β, hβ, hy⟩⟩
  obtain ⟨n, y, hy, hyi⟩ := hit
  obtain ⟨z, hz, hzD⟩ := mem_closure_iff.mp (hAD hy) _ isOpen_interior hyi
  let w : D := ⟨z, hzD⟩
  exact mem_iUnion.mpr ⟨w, α, hα, (hb.lt_of_mem (he w) (interior_subset hz)).le, hx⟩

/-- Under the empty-interior condition on individual fibers,
the entire preimage of the scale is meagre. -/
theorem meagre_scale [SecondCountableTopology T] [WellFoundedLT L]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → Word I} (hf : Continuous f)
    (hempty : ∀ α, interior {x : T | f x = plain (b α)} = ∅) :
    IsMeagre {x : T | ∃ α, f x = plain (b α)} := by
  have hinit (α : L) : IsMeagre {x : T | ∃ β ≤ α, f x = plain (b β)} := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hl := meagre_of_initial_segments hb hf (Iio α) (fun β hβ =>
        (ih β hβ).mono (by rintro x ⟨γ, _, h, he⟩; exact ⟨γ, h, he⟩))
      have hc : IsClosed {x : T | f x = plain (b α)} := isClosed_eq hf continuous_const
      have he := (hc.isNowhereDense_iff.mpr (hempty α)).isMeagre
      refine (hl.union he).mono ?_
      rintro x ⟨β, h, hx⟩
      rcases h.eq_or_lt with rfl | hlt
      · exact Or.inr hx
      exact Or.inl ⟨β, hlt, hx⟩
  simpa using meagre_of_initial_segments hb hf univ (fun α _ =>
    (hinit α).mono (by rintro x ⟨β, _, h, he⟩; exact ⟨β, h, he⟩))

assert_standard_axioms meagre_scale

end ScaleCone

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerPeakReflect
section _Consolidated_002

/-!
# Reflecting empty interiors to second-countable compact subsets

Suppose a compact space embeds into a cube so that every point has
countable support. Given countably many maps on the space, we can find
a nonempty compact second-countable subspace in which their fibers with
empty interior still have empty interior. Starting with a single point,
close a countable sample under adding witnesses to nonconstancy on
finite tests over the supports of points already seen. Its closure
has these properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {X E J Y : Type} [Countable J]

private def used (e : X → E → Bool) (S : Set X) : Set E :=
  ⋃ x ∈ S, {i | e x i = true}

private theorem used_mono {e : X → E → Bool} {S T : Set X} (h : S ⊆ T) :
    used e S ⊆ used e T := iUnion₂_mono' fun x hx => ⟨x, h hx, Subset.rfl⟩

/-- Countable samples closed under seeking changes of a single map
on a finite test using coordinates in the support of the sample. -/
private theorem exists_sample [Nonempty X] (e : X → E → Bool)
    (he : ∀ x, {i | e x i = true}.Countable) (f : X → J → Y) :
    ∃ S : Set X, S.Nonempty ∧ S.Countable ∧
      ∀ x ∈ S, ∀ F : Set E, F.Finite → F ⊆ used e S → ∀ j : J,
        (∃ y, (∀ i ∈ F, e y i = e x i) ∧ f y j ≠ f x j) →
        ∃ y ∈ S, (∀ i ∈ F, e y i = e x i) ∧ f y j ≠ f x j := by
  classical
  let test (p : X × Set E × J) (y : X) :=
    (∀ i ∈ p.2.1, e y i = e p.1 i) ∧ f y p.2.2 ≠ f p.1 p.2.2
  let change (p : X × Set E × J) : X :=
    if h : ∃ y, test p y then h.choose else p.1
  let step (S : Set X) :=
    S ∪ change '' (S ×ˢ {F : Set E | F.Finite ∧ F ⊆ used e S} ×ˢ univ)
  have step_count (S : Set X) (hs : S.Countable) : (step S).Countable := by
    have hu : (used e S).Countable := hs.biUnion fun x _ => he x
    exact hs.union ((hs.prod ((countable_ofPred_finite_subset hu).prod countable_univ)).image _)
  let x₀ := Classical.arbitrary X
  let A : ℕ → Set X := Nat.rec {x₀} fun _ S => step S
  have hmono : Monotone A := monotone_nat_of_le_succ fun _ => subset_union_left
  have hA (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact step_count _ ih
  refine ⟨⋃ n, A n, ⟨x₀, mem_iUnion.mpr ⟨0, rfl⟩⟩, countable_iUnion hA, ?_⟩
  intro x hx F hfin hF j hex
  have havail : ∃ m, F ⊆ used e (A m) := by
    clear hex
    induction F, hfin using Set.Finite.induction_on with
    | empty => exact ⟨0, empty_subset _⟩
    | @insert i F _ _ ih =>
      obtain ⟨y, hy, hi⟩ := mem_iUnion₂.mp (hF (mem_insert i F))
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      obtain ⟨m, hm⟩ := ih (fun _ h => hF (mem_insert_of_mem _ h))
      refine ⟨max m n, insert_subset ?_ (hm.trans (used_mono (hmono (le_max_left _ _))))⟩
      exact mem_iUnion₂.mpr ⟨y, hmono (le_max_right _ _) hn, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := havail
  let p := (x, F, j)
  refine ⟨change p, mem_iUnion.mpr ⟨max n m + 1, Or.inr ⟨p,
    ⟨hmono (le_max_left _ _) hn, ⟨hfin, hm.trans (used_mono (hmono (le_max_right _ _)))⟩,
      mem_univ _⟩, rfl⟩⟩, ?_⟩
  have hp : ∃ y, test p y := hex
  change test p (change p)
  simp only [change, dite_eq_left hp]
  exact hp.choose_spec

variable [TopologicalSpace X]

private theorem isOpen_test {e : X → E → Bool} (h : Continuous e) (x : X)
    {F : Set E} (hF : F.Finite) : IsOpen {y : X | ∀ i ∈ F, e y i = e x i} := by
  rw [show {y : X | ∀ i ∈ F, e y i = e x i} = ⋂ i ∈ F, (fun y => e y i) ⁻¹' {e x i} by
    ext; simp]
  exact hF.isOpen_biInter fun i _ =>
    (isOpen_discrete _).preimage ((continuous_apply i).comp h)

private theorem exists_finite_test {e : X → E → Bool} (he : Topology.IsEmbedding e)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Finset E, ∀ y, (∀ i ∈ F, e y i = e x i) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := he.toIsInducing.isOpen_iff.mp hU
  have hvx := hv.mem_nhds (show e x ∈ V from hx)
  simp only [nhds_pi, Filter.mem_pi'] at hvx
  obtain ⟨F, s, hs, hsub⟩ := hvx
  refine ⟨F, fun y hy => hsub (fun i hi => ?_)⟩
  rw [hy i hi]
  exact mem_of_mem_nhds (hs i)

theorem reflect_fibers [Nonempty X] [CompactSpace X]
    (e : X → E → Bool) (hc : Continuous e) (hi : Injective e)
    (he : ∀ x, {i | e x i = true}.Countable) (f : X → J → Y) :
    ∃ T : Set X, T.Nonempty ∧ IsCompact T ∧ SecondCountableTopology T ∧
      ∀ j : J, ∀ y : Y, interior {x | f x j = y} = ∅ →
        interior {x : T | f x.val j = y} = ∅ := by
  obtain ⟨S, hS, hs, hchange⟩ := exists_sample e he f
  let T := closure S
  let A := used e S
  have hA : A.Countable := hs.biUnion fun x _ => he x
  have : Countable A := hA
  let e' (x : T) (i : A) := e x.val i.val
  have hc' : Continuous e' := continuous_pi fun i =>
    ((continuous_apply i.val).comp hc).comp continuous_subtypeVal
  have hi' : Injective e' := by
    intro x y h
    refine Subtype.ext (hi (funext fun i => ?_))
    by_cases ha : i ∈ A
    · exact congrFun h ⟨i, ha⟩
    have hfalse : ∀ z : T, e z.val i ≠ true := by
      intro z hz
      have hopen := (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply i).comp hc)
      obtain ⟨w, hw, hwS⟩ := mem_closure_iff.mp z.property _ hopen hz
      exact ha (mem_iUnion₂.mpr ⟨w, hwS, hw⟩)
    exact Bool.eq_iff_iff.mpr (iff_of_false (hfalse x) (hfalse y))
  have hTc : IsCompact T := isClosed_closure.isCompact
  have : CompactSpace T := isCompact_iff_compactSpace.mp hTc
  have he' := (hc'.isClosedEmbedding hi').isEmbedding
  refine ⟨T, hS.closure, hTc, he'.secondCountableTopology, fun j y hempty => ?_⟩
  by_contra hn
  let U := interior {x : T | f x.val j = y}
  obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.mp hn
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.mp (show IsOpen U from isOpen_interior)
  have hzV : z.val ∈ V := show z ∈ Subtype.val ⁻¹' V by rw [hVU]; exact hz
  obtain ⟨x, hxV, hxS⟩ := mem_closure_iff.mp z.property V hV hzV
  let x' : T := ⟨x, subset_closure hxS⟩
  have hxU : x' ∈ U := by rw [← hVU]; exact hxV
  have heq : f x j = y := interior_subset hxU
  obtain ⟨F, hF⟩ := exists_finite_test he' (U := U) isOpen_interior hxU
  let B : Set E := Subtype.val '' (F : Set A)
  have hB : B.Finite := F.finite_toSet.image _
  have hBA : B ⊆ A := fun _ ⟨a, _, h⟩ => h ▸ a.property
  have hex : ∃ w, (∀ i ∈ B, e w i = e x i) ∧ f w j ≠ f x j := by
    by_contra! h
    have hh : x ∈ interior {u | f u j = y} :=
      interior_maximal (fun w hw => (h w hw).trans heq)
        (isOpen_test hc x hB) (show ∀ i ∈ B, e x i = e x i from fun _ _ => rfl)
    rwa [hempty] at hh
  obtain ⟨w, hw, hwB, hne⟩ := hchange x hxS B hB hBA j hex
  have hwU := hF ⟨w, subset_closure hw⟩ (fun i hi => hwB i.val ⟨i, hi, rfl⟩)
  exact hne ((show f w j = y from interior_subset hwU).trans heq.symm)

assert_standard_axioms reflect_fibers

end ScaleCone

end TopologyByExample.Cardinals

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerPeakAvoid
section _Consolidated_003

/-!
# Avoiding all scale points on several coordinates

Countable products of one-point compactifications of discrete alphabets
embed in cubes by recording the finite letter at each place. The images
have countable support. Combining reflection with the category argument
therefore gives simultaneous avoidance on any compact subspace, without
assuming second countability of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L J T : Type} [TopologicalSpace I] [DiscreteTopology I]
  [Countable J] [TopologicalSpace T]

private def bits (f : T → J → Word I) (x : T) (p : J × ℕ × I) : Bool :=
  by classical exact decide (f x p.1 p.2.1 = p.2.2)

omit [Countable J] in
private theorem bits_continuous {f : T → J → Word I} (hc : Continuous f) :
    Continuous (bits f) := by
  refine continuous_pi fun ⟨j, k, a⟩ => (continuous_bool_rng true).mpr ?_
  have h : IsClopen ({(a : OnePoint I)} : Set (OnePoint I)) :=
    ⟨isClosed_singleton, isOpen_letter a⟩
  have h' : Continuous (fun x => f x j k) :=
    (continuous_apply k).comp ((continuous_apply j).comp hc)
  simpa only [bits, preimage, mem_singleton_iff, decide_eq_true_eq] using h.preimage h'

omit [Countable J] [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem bits_injective {f : T → J → Word I} (hi : Injective f) : Injective (bits f) := by
  intro x y h
  refine hi (funext fun j => funext fun k => ?_)
  have hiff (a : I) : f x j k = a ↔ f y j k = a := by
    have he := Bool.eq_iff_iff.mp (congrFun h (j, k, a))
    simpa [bits] using he
  rcases eq_or_ne (f x j k) OnePoint.infty with hx | hx
  · rcases eq_or_ne (f y j k) OnePoint.infty with hy | hy
    · exact hx.trans hy.symm
    obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hy
    exact ((hiff a).mpr ha.symm).trans ha
  obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hx
  exact ha.symm.trans ((hiff a).mp ha.symm).symm

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem bits_countable (f : T → J → Word I) (x : T) :
    {p | bits f x p = true}.Countable := by
  refine countable_of_injective_of_countable_image
    (f := fun p : J × ℕ × I => (p.1, p.2.1)) ?_ (to_countable _)
  rintro ⟨j, k, a⟩ ha ⟨j', k', b⟩ hb h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  simp only [mem_ofPred, bits, decide_eq_true_eq] at ha hb
  rw [OnePoint.coe_injective (ha.symm.trans hb)]

variable [LinearOrder I] [LinearOrder L] [WellFoundedLT L]

/-- If all scale fibers over the specified coordinates have empty interior,
then some point avoids the scale on all those coordinates. -/
theorem exists_avoiding [Nonempty T] [CompactSpace T]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → J → Word I}
    (hc : Continuous f) (hi : Injective f) (A : Set J)
    (hempty : ∀ j ∈ A, ∀ α : L, interior {x : T | f x j = plain (b α)} = ∅) :
    ∃ x : T, ∀ j ∈ A, ∀ α : L, f x j ≠ plain (b α) := by
  obtain ⟨S, hs, hsc, hs2, hr⟩ := reflect_fibers (bits f) (bits_continuous hc)
    (bits_injective hi) (bits_countable f) f
  have : Nonempty S := hs.to_subtype
  have : CompactSpace S := isCompact_iff_compactSpace.mp hsc
  have : T2Space T := (hc.isClosedEmbedding hi).isEmbedding.t2Space
  have hm (j : J) (hj : j ∈ A) : IsMeagre {x : S | ∃ α, f x.val j = plain (b α)} :=
    meagre_scale hb (((continuous_apply j).comp hc).comp continuous_subtypeVal)
      (fun α => hr j _ (hempty j hj α))
  by_contra! h
  apply not_isMeagre_of_isOpen (isOpen_univ (X := S)) univ_nonempty
  refine (isMeagre_biUnion (to_countable A) hm).mono ?_
  intro x _
  obtain ⟨j, hj, α, he⟩ := h x.val
  exact mem_iUnion₂.mpr ⟨j, hj, α, he⟩

assert_standard_axioms exists_avoiding

end ScaleCone

end TopologyByExample.Cardinals

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerPeakLindelof
section _Consolidated_004

/-!
# Lindelöf images of finite products with a scale isolated

Isolate each member of an eventually strictly increasing well-ordered
family of words in the compact product alphabet. All finite powers of
the refinement are Lindelöf. We prove this in a form applying directly
to images continuous for the refined topology.

Induct on the number of coordinates still free in a compact set.
Remove all relatively ordinary open regions with countable subcovers.
If a free coordinate is fixed at a scale point on an open subset of
the remainder, apply induction on that fiber. Its complement in a small
closed neighbourhood is a countable union of compact sets missing the
remainder, hence also countably covered. Otherwise simultaneous avoidance
gives a point needing no new isolations, and one open set covers a
relative neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {X ι : Type}

private def Covered (U : ι → Set X) (C : Set X) : Prop :=
  ∃ t : Set ι, t.Countable ∧ C ⊆ ⋃ i ∈ t, U i

private theorem Covered.mono {U : ι → Set X} {C D : Set X}
    (h : Covered U C) (hd : D ⊆ C) : Covered U D := by
  obtain ⟨t, ht, hc⟩ := h
  exact ⟨t, ht, hd.trans hc⟩

private theorem Covered.union {U : ι → Set X} {C D : Set X}
    (h : Covered U C) (h' : Covered U D) : Covered U (C ∪ D) := by
  obtain ⟨s, hs, hc⟩ := h
  obtain ⟨t, ht, hd⟩ := h'
  exact ⟨s ∪ t, hs.union ht, union_subset
    (hc.trans (biUnion_subset_biUnion_left subset_union_left))
    (hd.trans (biUnion_subset_biUnion_left subset_union_right))⟩

private theorem Covered.biUnion {U : ι → Set X} {A : Type} {V : A → Set X} {B : Set A}
    (hb : B.Countable) (h : ∀ a ∈ B, Covered U (V a)) :
    Covered U (⋃ a ∈ B, V a) := by
  choose! t ht hc using h
  refine ⟨⋃ a ∈ B, t a, hb.biUnion ht, ?_⟩
  intro x hx
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc a ha hxa)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨a, ha, hi⟩, hxi⟩

variable [TopologicalSpace X]

private def remainder (U : ι → Set X) (C : Set X) :=
  C \ (⋃ V ∈ {V : Set X | IsOpen V ∧ Covered U (C ∩ V)}, V)

private theorem compact_remainder {U : ι → Set X} {C : Set X} (hc : IsCompact C) :
    IsCompact (remainder U C) :=
  hc.inter_right (isOpen_biUnion (s := {V : Set X | IsOpen V ∧ Covered U (C ∩ V)})
    (f := id) (fun _ hv => hv.1)).isClosed_compl

private theorem covered_of_disjoint_remainder {U : ι → Set X} {C D : Set X}
    (hd : IsCompact D) (hsub : D ⊆ C) (hdisj : ∀ x ∈ D, x ∉ remainder U C) :
    Covered U D := by
  let B := {V : Set X | IsOpen V ∧ Covered U (C ∩ V)}
  have h : D ⊆ ⋃ V ∈ B, V := by
    intro x hx
    by_contra hnot
    exact hdisj x hx ⟨hsub hx, hnot⟩
  obtain ⟨b, hb, hfin, hDb⟩ := hd.elim_finite_subcover_image (b := B)
    (c := id) (fun _ hv => hv.1) h
  refine (Covered.biUnion (V := fun V => C ∩ V) hfin.countable
    (fun _ hv => (hb hv).2)).mono ?_
  intro x hx
  obtain ⟨V, hV, hxV⟩ := mem_iUnion₂.mp (hDb hx)
  exact mem_iUnion₂.mpr ⟨V, hV, hsub hx, hxV⟩

private theorem not_covered_at_remainder {U : ι → Set X} {C V : Set X}
    {x : X} (hx : x ∈ remainder U C) (hv : IsOpen V) (hxv : x ∈ V) :
    ¬ Covered U (C ∩ V) :=
  fun h => hx.2 (mem_iUnion₂.mpr ⟨V, ⟨hv, h⟩, hxv⟩)

variable {I L J : Type} [TopologicalSpace I] [DiscreteTopology I]

private theorem empty_interior_fiber {U : ι → Set (J → Word I)}
    {C : Set (J → Word I)} (hc : IsCompact C) (j : J) (a : ℕ → I)
    (hgood : Covered U (C ∩ {x | x j = plain a})) :
    interior {x : remainder U C | x.val j = plain a} = ∅ := by
  by_contra hn
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨V, hv, hve⟩ := isOpen_induced_iff.mp
    (show IsOpen (interior {x : remainder U C | x.val j = plain a}) from isOpen_interior)
  have hxv : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V by rw [hve]; exact hx
  obtain ⟨W, ⟨hxw, hw⟩, hwv⟩ := (hasBasis_opens_closure x.val).mem_iff.mp (hv.mem_nhds hxv)
  let D (n : ℕ) := C ∩ closure W ∩ {y : J → Word I | y j n ≠ a n}
  have hd (n : ℕ) : Covered U (D n) := by
    have heval : Continuous (fun y : J → Word I => y j n) :=
      (continuous_apply n).comp (continuous_apply j)
    have hclosed : IsClosed {y : J → Word I | y j n ≠ a n} :=
      ((isOpen_letter (a n)).preimage heval).isClosed_compl
    refine covered_of_disjoint_remainder ((hc.inter_right isClosed_closure).inter_right hclosed)
      (fun _ hy => hy.1.1) (fun y hy hyr => ?_)
    have hy' : (⟨y, hyr⟩ : remainder U C) ∈ Subtype.val ⁻¹' V := hwv hy.1.2
    rw [hve] at hy'
    exact hy.2 (congrFun (show y j = plain a from interior_subset hy') n)
  apply not_covered_at_remainder x.property hw hxw
  refine (hgood.union (Covered.biUnion (V := D) countable_univ (fun n _ => hd n))).mono ?_
  intro y hy
  by_cases he : y j = plain a
  · exact Or.inl ⟨hy.1, he⟩
  obtain ⟨n, hn⟩ := Function.ne_iff.mp he
  exact Or.inr (mem_iUnion₂.mpr ⟨n, mem_univ _, ⟨hy.1, subset_closure hy.2⟩, hn⟩)

variable [LinearOrder I] [LinearOrder L] [WellFoundedLT L] [Finite J]

private theorem covered_compact {b : L → ℕ → I} (hb : Increasing b)
    (U : ι → Set (J → Word I))
    (hU : ∀ x, ∃ i V, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, (∀ j α, x j = plain (b α) → y j = plain (b α)) → y ∈ U i)
    (A : Finset J) (C : Set (J → Word I)) (hc : IsCompact C)
    (hfixed : ∀ j ∉ A, ∀ x ∈ C, ∀ y ∈ C, x j = y j) : Covered U C := by
  classical
  induction A using Finset.strongInductionOn generalizing C with
  | _ A ih =>
    by_contra hbad
    have hr : (remainder U C).Nonempty := by
      by_contra hn
      exact hbad (covered_of_disjoint_remainder hc Subset.rfl (fun x _ hx => hn ⟨x, hx⟩))
    have : Nonempty (remainder U C) := hr.to_subtype
    have : CompactSpace (remainder U C) := isCompact_iff_compactSpace.mp (compact_remainder hc)
    have hempty (j : J) (hj : j ∈ A) (α : L) :
        interior {x : remainder U C | x.val j = plain (b α)} = ∅ := by
      apply empty_interior_fiber hc
      refine ih (A.erase j) (Finset.erase_ssubset hj) _
        (hc.inter_right (isClosed_eq (continuous_apply j) continuous_const)) ?_
      intro k hk x hx y hy
      by_cases hkj : k = j
      · subst k
        exact (show x j = plain (b α) from hx.2).trans (Eq.symm hy.2)
      exact hfixed k (fun h => hk (Finset.mem_erase.mpr ⟨hkj, h⟩)) x hx.1 y hy.1
    obtain ⟨x, hx⟩ := exists_avoiding (T := remainder U C) hb continuous_subtypeVal
      Subtype.val_injective (A : Set J) hempty
    obtain ⟨i, V, hv, hxv, hlocal⟩ := hU x.val
    apply not_covered_at_remainder x.property hv hxv
    refine ⟨{i}, countable_singleton _, fun y hy => mem_iUnion₂.mpr
      ⟨i, rfl, hlocal y hy.2 (fun j α h => ?_)⟩⟩
    by_cases hj : j ∈ A
    · exact (hx j hj α h).elim
    exact (hfixed j hj y hy.1 x.val x.property.1).trans h

/-- An image of the finite power is Lindelöf if its neighbourhoods
pull back to sets open after isolating the words in the family b. -/
theorem lindelof_image {b : L → ℕ → I}
    (hb : Increasing b) (g : (J → Word I) → X)
    (hg : ∀ x, ∀ U : Set X, IsOpen U → g x ∈ U →
      ∃ V : Set (J → Word I), IsOpen V ∧ x ∈ V ∧
        ∀ y ∈ V, (∀ i α, x i = plain (b α) → y i = plain (b α)) → g y ∈ U) :
    IsLindelof (range g) := by
  classical
  let := Fintype.ofFinite J
  rw [isLindelof_iff_countable_subcover]
  intro K U hopen hcover
  have hU : ∀ x, ∃ i V, IsOpen V ∧ x ∈ V ∧
      ∀ y ∈ V, (∀ j α, x j = plain (b α) → y j = plain (b α)) → y ∈ g ⁻¹' U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_range_self x))
    exact ⟨i, hg x (U i) (hopen i) hi⟩
  obtain ⟨t, ht, hsub⟩ := covered_compact hb (fun i => g ⁻¹' U i) hU
    Finset.univ univ isCompact_univ (fun j hj => (hj (Finset.mem_univ _)).elim)
  refine ⟨t, ht, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
  exact mem_iUnion₂.mpr ⟨i, hi, hx⟩

assert_standard_axioms lindelof_image

end ScaleCone

end TopologyByExample.Cardinals

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerPeakTrace
section _Consolidated_005

/-!
# Finite unions of delayed paths

Each word records its initial segments in a binary cube, starting at
a specified length and stopping at the first infinite letter. A point is
the union of the records of finitely many words. Its marks are those
scale words that occur in this finite family. They are intrinsic to
the point because precisely their prefixes occur arbitrarily late.

Refine the ordinary topology by requiring all marks of a point to
persist in nearby points. A fixed finite list of delays gives a
Lindelöf image of the corresponding product of words. Countably many
such images cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L J : Type}

/-- A finite word, including its length. -/
abbrev Test (I : Type) := Σ n : ℕ, Fin n → I

/-- Read the initial segment of a word after its starting time. -/
def passes (s : ℕ) (x : Word I) (t : Test I) : Prop :=
  s ≤ t.1 ∧ ∀ k : Fin t.1, x k.val = t.2 k

/-- The union of the recorded prefixes of a family of delayed paths. -/
def merge (s : J → ℕ) (x : J → Word I) (t : Test I) : Bool := by
  classical
  exact decide (∃ j : J, passes (s j) (x j) t)

theorem merge_eq_true (s : J → ℕ) (x : J → Word I) (t : Test I) :
    merge s x t = true ↔ ∃ j : J, passes (s j) (x j) t := by simp [merge]

/-- Each mark is witnessed by arbitrarily long prefixes. -/
def marks (b : L → ℕ → I) (x : Test I → Bool) : Set L :=
  {α | ∀ N : ℕ, ∃ n ≥ N, x ⟨n, fun k => b α k.val⟩ = true}

theorem mem_marks_merge [Finite J] {b : L → ℕ → I} {s : J → ℕ} {x : J → Word I} {α : L} :
    α ∈ marks b (merge s x) ↔ ∃ j, x j = plain (b α) := by
  classical
  constructor
  · intro h
    by_contra! hne
    choose d hd using fun j => Function.ne_iff.mp (hne j)
    obtain ⟨N, hN⟩ := (finite_range d).bddAbove
    obtain ⟨n, hn, ht⟩ := h (N + 1)
    obtain ⟨j, _, hj⟩ := (merge_eq_true _ _ _).mp ht
    exact hd j (hj ⟨d j, Nat.lt_of_le_of_lt (hN (mem_range_self j)) hn⟩)
  · rintro ⟨j, hj⟩ N
    refine ⟨max N (s j), le_max_left _ _, (merge_eq_true _ _ _).mpr ⟨j, le_max_right _ _, ?_⟩⟩
    exact fun k => congrFun hj k.val

/-- A point is an ordinary trace, with b specifying which marks are tested. -/
@[ext] structure Point (b : L → ℕ → I) where
  /-- The test results. -/
  val : Test I → Bool
  /-- A presentation by finitely many delayed paths. -/
  presentation : ∃ (m : ℕ) (s : Fin m → ℕ) (x : Fin m → Word I), val = merge s x

/-- Every finite family has a point representing its trace. -/
def pointOf (b : L → ℕ → I) [Finite J] (s : J → ℕ) (x : J → Word I) : Point b := by
  let := Fintype.ofFinite J
  let e := (Fintype.equivFin J).symm
  refine ⟨merge s x, _, s ∘ e, x ∘ e, funext fun t => Bool.eq_iff_iff.mpr ?_⟩
  simp only [merge_eq_true, comp_apply]
  exact e.surjective.exists

theorem pointOf_val (b : L → ℕ → I) [Finite J] (s : J → ℕ) (x : J → Word I) :
    (pointOf b s x).val = merge s x := rfl

theorem marks_finite [LinearOrder I] [LinearOrder L] {b : L → ℕ → I}
    (hb : Increasing b) (p : Point b) : (marks b p.val).Finite := by
  obtain ⟨m, s, x, hx⟩ := p.presentation
  have h := (finite_range x).preimage hb.injective.injOn
  exact h.subset (fun α hα => mem_marks_merge.mp (hx ▸ hα))

variable {b : L → ℕ → I}

instance : TopologicalSpace (Point b) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Test I → Bool), IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ => trivial⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hxy hy => ⟨hsub₁ y hxy hy.1, hsub₂ y hxy hy.2⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨V, hV, hxV, hsub⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hxy hy => mem_sUnion.mpr ⟨U, hUS, hsub y hxy hy⟩⟩

theorem isOpen_iff {U : Set (Point b)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (Test I → Bool), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U := Iff.rfl

/-- A cone restricts an ordinary open by requiring the given marks. -/
def cone (b : L → ℕ → I) (F : Set L) (V : Set (Test I → Bool)) : Set (Point b) :=
  {y | F ⊆ marks b y.val ∧ y.val ∈ V}

theorem isOpen_cone (b : L → ℕ → I) (F : Set L) {V : Set (Test I → Bool)} (hV : IsOpen V) :
    IsOpen (cone b F V) :=
  isOpen_iff.mpr fun _ hx => ⟨V, hV, hx.2, fun _ hxy hy => ⟨hx.1.trans hxy, hy⟩⟩

theorem continuous_val : Continuous (Point.val (b := b)) :=
  continuous_def.mpr fun V hV => isOpen_iff.mpr fun _ hx => ⟨V, hV, hx, fun _ _ hy => hy⟩

instance : T2Space (Point b) where
  t2 a c hne := by
    obtain ⟨U, V, hU, hV, ha, hc, hdisj⟩ :=
      t2_separation (show a.val ≠ c.val from fun h => hne (Point.ext h))
    exact ⟨Point.val ⁻¹' U, Point.val ⁻¹' V, hU.preimage continuous_val, hV.preimage continuous_val,
      ha, hc, hdisj.preimage _⟩

variable [TopologicalSpace I] [DiscreteTopology I]

private theorem continuous_merge [Finite J] (s : J → ℕ) :
    Continuous (merge (I := I) s) := by
  refine continuous_pi fun t => (continuous_bool_rng true).mpr ?_
  have h (j : J) : IsClopen {x : J → Word I | passes (s j) (x j) t} := by
    by_cases hj : s j ≤ t.1
    · have he : {x : J → Word I | passes (s j) (x j) t} =
          ⋂ k : Fin t.1, {x : J → Word I | x j k.val = t.2 k} := by
        ext; simp [passes, hj]
      rw [he]
      refine isClopen_iInter_of_finite fun k => ?_
      have hcont : Continuous (fun x : J → Word I => x j k.val) :=
        (continuous_apply k.val).comp (continuous_apply j)
      exact (show IsClopen ({(t.2 k : OnePoint I)} : Set (OnePoint I)) from
        ⟨isClosed_singleton, isOpen_letter _⟩).preimage hcont
    · simp [passes, hj, isClopen_empty]
  have he : (fun x : J → Word I => merge s x t) ⁻¹' {true} =
      ⋃ j : J, {x : J → Word I | passes (s j) (x j) t} := by
    ext; simp [merge_eq_true]
  rw [he]
  exact isClopen_iUnion_of_finite h

/-- Each specified list of starting times gives a Lindelöf subspace. -/
theorem lindelof_presentation [LinearOrder I] [LinearOrder L] [WellFoundedLT L]
    (hb : Increasing b) [Finite J] (s : J → ℕ) :
    IsLindelof (range (pointOf b s)) := by
  refine lindelof_image hb _ (fun x U hU hx => ?_)
  obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU _ hx
  refine ⟨merge s ⁻¹' V, hv.preimage (continuous_merge s), hxv,
    fun y hy he => hs _ (fun α hα => ?_) hy⟩
  obtain ⟨j, hj⟩ := mem_marks_merge.mp hα
  exact mem_marks_merge.mpr ⟨j, he j α hj⟩

/-- All points are covered by the countably many choices of finite lists of delays. -/
theorem lindelof [LinearOrder I] [LinearOrder L] [WellFoundedLT L]
    (hb : Increasing b) : LindelofSpace (Point b) := by
  have he : (univ : Set (Point b)) =
      ⋃ m : ℕ, ⋃ s : Fin m → ℕ, range (pointOf b s) := by
    refine Set.Subset.antisymm ?_ (subset_univ _)
    intro p _
    obtain ⟨m, s, x, h⟩ := p.presentation
    exact mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨s, x, Point.ext h.symm⟩⟩
  apply isLindelof_univ_iff.mp
  rw [he]
  exact isLindelof_iUnion fun _ => isLindelof_iUnion (lindelof_presentation hb)

assert_standard_axioms lindelof

end ScaleCone

end TopologyByExample.Cardinals

end
end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerPeakTraceBounds
section _Consolidated_006

/-!
# Bounds for the space of finite unions of delayed paths

A single finite prefix can be recorded in isolation by delaying the
start until its length, then stopping immediately. Further paths started
late enough can supply any finite list of marks. Thus disjoint basic
opens have disjoint ordinary tests. Each point has finitely many marks,
giving both the lower bound for density and the upper bound for weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

open Cardinal

variable {I L : Type}

/-- The word stops immediately after t. -/
private def stop (t : Test I) (n : ℕ) : OnePoint I :=
  if h : n < t.1 then (t.2 ⟨n, h⟩ : OnePoint I) else OnePoint.infty

private theorem passes_stop (t v : Test I) :
    passes t.1 (stop t) v ↔ t = v := by
  constructor
  · rintro ⟨hle, h⟩
    have he : t.1 = v.1 := by
      refine hle.eq_or_lt.resolve_right fun hlt => ?_
      have h' := h ⟨t.1, hlt⟩
      simp only [stop, lt_self_iff_false, dite_false] at h'
      exact OnePoint.infty_ne_coe _ h'
    obtain ⟨n, t⟩ := t
    obtain ⟨m, v⟩ := v
    change n = m at he
    subst m
    refine congrArg (Sigma.mk n) (funext fun k => OnePoint.coe_injective ?_)
    simpa only [stop, k.isLt, dite_true, Fin.eta] using h k
  · rintro rfl
    exact ⟨le_rfl, fun k => by simp [stop, k.isLt]⟩

/-- Every ordinary open set meets every prescribed finite list of marks. -/
theorem meets (b : L → ℕ → I) {V : Set (Test I → Bool)} (hv : IsOpen V) (hn : V.Nonempty)
    {F : Set L} (hF : F.Finite) : ∃ y : Point b, y.val ∈ V ∧ F ⊆ marks b y.val := by
  classical
  obtain ⟨a, ha⟩ := hn
  obtain ⟨T, W, hw, hsub⟩ := isOpen_pi_iff.mp hv a ha
  obtain ⟨N, hN⟩ := (T.finite_toSet.image (fun t : Test I => t.1)).bddAbove
  let P := {t : Test I | t ∈ T ∧ a t = true}
  have hp : P.Finite := T.finite_toSet.subset fun _ h => h.1
  let instP := hp.fintype
  let instF := hF.fintype
  let s : P ⊕ F → ℕ := Sum.elim (fun t => t.val.1) (fun _ => N+1)
  let x : P ⊕ F → Word I := Sum.elim (fun t => stop t.val) (fun α => plain (b α.val))
  refine ⟨pointOf b s x, hsub (fun t ht => ?_), fun α hα =>
    mem_marks_merge.mpr ⟨Sum.inr ⟨α, hα⟩, rfl⟩⟩
  have he : merge s x t = a t := by
    rw [Bool.eq_iff_iff, merge_eq_true]
    constructor
    · rintro ⟨p | α, h⟩
      · have hpt := (passes_stop p.val t).mp h
        exact hpt ▸ p.property.2
      · exact ((Nat.not_succ_le_self N) (le_trans h.1 (hN (mem_image_of_mem _ ht)))).elim
    · intro h
      exact ⟨Sum.inl ⟨t, ht, h⟩, (passes_stop t t).mpr rfl⟩
  rw [pointOf_val, he]
  exact (hw t ht).2

variable {b : L → ℕ → I}

private theorem mk_test [Infinite I] : #(Test I) = #I := by
  have h := aleph0_le_mk I
  refine le_antisymm ?_ (mk_le_of_injective (f := fun i => (⟨1, fun _ => i⟩ : Test I)) ?_)
  · calc
      #(Test I) = Cardinal.sum (fun n : ℕ => #(Fin n → I)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ => #I) := by
        refine Cardinal.sum_le_sum _ _ fun n => ?_
        rw [mk_arrow, lift_id, lift_id, mk_fintype (Fin n), Fintype.card_fin]
        exact Cardinal.power_nat_le h
      _ = ℵ₀ * #I := by rw [Cardinal.sum_const, lift_id, lift_id, mk_nat]
      _ = #I := (Cardinal.mul_eq_max le_rfl h).trans (max_eq_right h)
  · intro i j he
    exact congrFun (eq_of_heq (Sigma.mk.inj he).2) 0

private theorem cube_weight [Infinite I] : weight (Test I → Bool) = #I := by
  have ht : ℵ₀ ≤ #(Test I) := (mk_test (I := I)).symm ▸ aleph0_le_mk I
  have e : (Test I → Bool) ≃ₜ CantorCube (#(Test I)) :=
    Homeomorph.piCongrLeft (Y := fun _ => Bool) Cardinal.outMkEquiv.symm
  exact (weight_homeomorph e).trans ((CantorCube.weight_eq ht).trans mk_test)

theorem card_le [Infinite I] (b : L → ℕ → I) : card (Point b) ≤ 2 ^ #I := by
  apply (card_le_iff ((aleph0_le_mk I).trans (cantor _).le)).mpr
  refine (mk_le_of_injective (f := Point.val) (fun _ _ => Point.ext)).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_test]

theorem cellularity_eq [LinearOrder I] [LinearOrder L] (hb : Increasing b) :
    cellularity (Point b) = ℵ₀ := by
  refine le_antisymm ((cellularity_le_iff le_rfl).mpr ?_) (aleph0_le_cellularity _)
  intro S ho hd
  have h (U : S) : ∃ (x : Point b) (V : Set (Test I → Bool)), IsOpen V ∧ x.val ∈ V ∧
      ∀ y : Point b, marks b x.val ⊆ marks b y.val → y.val ∈ V → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, isOpen_iff.mp (ho _ U.property).1 x hx⟩
  choose x V hv hx hs using h
  have hdisj {U W : S} (hne : U ≠ W) : Disjoint (V U) (V W) := by
    refine disjoint_left.mpr fun z hz hz' => ?_
    obtain ⟨y, hy, hyF⟩ := meets b ((hv U).inter (hv W)) ⟨z, hz, hz'⟩
      ((marks_finite hb (x U)).union (marks_finite hb (x W)))
    have h₁ := hs U y (subset_union_left.trans hyF) hy.1
    have h₂ := hs W y (subset_union_right.trans hyF) hy.2
    exact disjoint_left.mp (hd U.property W.property (fun he => hne (Subtype.ext he))) h₁ h₂
  have hinj : Injective V := by
    intro U W he
    by_contra hne
    exact disjoint_left.mp (hdisj hne) (hx U) (he ▸ hx U)
  have e : (Test I → Bool) ≃ₜ CantorCube (#(Test I)) :=
    Homeomorph.piCongrLeft (Y := fun _ => Bool) Cardinal.outMkEquiv.symm
  have hcc := (cellularity_homeomorph e).trans (CantorCube.cellularity_eq _)
  rw [← mk_range_eq V hinj]
  refine (cellularity_le_iff le_rfl).mp hcc.le (range V) ?_ ?_
  · rintro _ ⟨U, rfl⟩
    exact ⟨hv U, (x U).val, hx U⟩
  · rintro _ ⟨U, rfl⟩ _ ⟨W, rfl⟩ hne
    exact hdisj (fun h => hne (congrArg V h))

theorem character_le [Infinite I] (b : L → ℕ → I) : character (Point b) ≤ #I := by
  refine (character_le_iff (aleph0_le_mk I)).mpr fun x => ?_
  have hr := (character_le_weight (Test I → Bool)).trans_eq cube_weight
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff (aleph0_le_mk I)).mp hr x.val
  let cut := cone b (marks b x.val)
  refine ⟨cut '' B, ?_, ?_, mk_image_le.trans hc⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact ⟨isOpen_cone _ _ (ho v hv).1, Subset.rfl, (ho v hv).2⟩
  · intro U hU hxU
    obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨v, hv', hvv⟩ := hb V hv hxv
    exact ⟨cut v, mem_image_of_mem cut hv', fun y hy => hs y hy.1 (hvv hy.2)⟩

theorem weight_le [LinearOrder I] [LinearOrder L] [Infinite I] (hb : Increasing b) (hIL : #I ≤ #L) :
    weight (Point b) ≤ #L := by
  have hL := (aleph0_le_mk I).trans hIL
  have : Infinite L := aleph0_le_mk_iff.mp hL
  obtain ⟨B, hbasis, hm⟩ := (weight_le_iff (aleph0_le_mk I)).mp cube_weight.le
  let basic (p : B × Finset L) := cone b (p.2 : Set L) p.1.val
  refine (weight_le_iff hL).mpr ⟨range basic, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact isOpen_cone _ _ (hbasis.isOpen p.1.property)
    · intro x U hx hU
      obtain ⟨V, hv, hxv, hs⟩ := isOpen_iff.mp hU _ hx
      obtain ⟨W, hw, hxw, hwv⟩ := hbasis.exists_subset_of_mem_open hxv hv
      let p : B × Finset L := (⟨W, hw⟩, (marks_finite hb x).toFinset)
      refine ⟨_, mem_range_self p, ?_, ?_⟩
      · exact ⟨(marks_finite hb x).coe_toFinset.subset, hxw⟩
      · exact fun y hy => hs y ((marks_finite hb x).coe_toFinset.ge.trans hy.1) (hwv hy.2)
  · refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' (hm.trans hIL) le_rfl).trans_eq (Cardinal.mul_eq_self hL)

theorem le_density [LinearOrder I] [LinearOrder L] (hb : Increasing b) :
    #L ≤ density (Point b) := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (Point b)
  have hcov : (univ : Set L) ⊆ ⋃ x : D, marks b x.val.val := by
    intro a _
    obtain ⟨p, hp, hpa⟩ := meets b isOpen_univ univ_nonempty (finite_singleton a)
    obtain ⟨y, hy, hyD⟩ := dense_iff_inter_open.mp hd _ (isOpen_cone b {a} isOpen_univ)
      ⟨p, hpa, hp⟩
    exact mem_iUnion.mpr ⟨⟨y, hyD⟩, hy.1 (mem_singleton a)⟩
  calc
    #L = #(univ : Set L) := mk_univ.symm
    _ ≤ #(⋃ x : D, marks b x.val.val) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x => by
        have : Finite (marks b x.val.val) := marks_finite hb x.val
        exact (lt_aleph0_of_finite _).le))
    _ ≤ density (Point b) * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density (Point b) := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

assert_standard_axioms cellularity_eq
assert_standard_axioms le_density

end ScaleCone

end TopologyByExample.Cardinals

end
end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerPeakScale
section _Consolidated_007

/-!
# A long increasing family on the first singular cardinal

At coordinate n use an alphabet of size ℵ_(n+1). A family of at most
ℵ_ω earlier words is exhausted by increasing pieces of sizes at most ℵ_n.
By regularity one can strictly dominate the nth piece at coordinate n.
Recursion gives a strictly increasing family of length the successor of
ℵ_ω under eventual domination. Cofinality in the product is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function
open scoped Ordinal

namespace TopologyByExample.Cardinals.ScaleCone

/-- Alphabet of cardinality ℵ_ω. -/
abbrev Alphabet := (aleph.{0} ω).ord.ToType

/-- Stages of the recursion. -/
abbrev Stage := (Order.succ (aleph.{0} ω)).ord.ToType

private abbrev Digit (n : ℕ) := (aleph.{0} ((n : Ordinal) + 1)).ord.ToType

private def pos {a : Ordinal.{0}} (x : a.ToType) := (Ordinal.ToType.mk.symm x).val

private theorem eventually_lt (i : Alphabet) :
    ∃ n : ℕ, ∀ k ≥ n, pos i < (aleph (k : Ordinal)).ord := by
  have h : pos i < (aleph ω).ord := (Ordinal.ToType.mk.symm i).property
  conv at h =>
    rhs
    rw [ord_aleph, ← Ordinal.apply_omega0_of_isNormal Ordinal.isNormal_omega]
  obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.mp h
  refine ⟨n, fun k hk ↦ ?_⟩
  rw [ord_aleph (k : Ordinal)]
  exact hn.trans_le (Ordinal.omega.monotone (Nat.cast_le.mpr hk))

private theorem pieces {X : Type} (hx : #X ≤ aleph ω) :
    ∃ F : ℕ → Set X, (∀ n, #(F n) ≤ aleph (n : Ordinal)) ∧
      ∀ x, ∃ n : ℕ, ∀ k ≥ n, x ∈ F k := by
  obtain ⟨e⟩ : Nonempty (X ↪ Alphabet) := hx.trans_eq (mk_ord_toType _).symm
  let F (n : ℕ) := {x : X | pos (e x) < (aleph (n : Ordinal)).ord}
  refine ⟨F, fun n ↦ ?_, fun x ↦ eventually_lt (e x)⟩
  let g (x : F n) : (aleph (n : Ordinal.{0})).ord.ToType :=
    Ordinal.ToType.mk ⟨pos (e x.val), x.property⟩
  have hi : Injective g := by
    intro x y he
    apply Subtype.ext
    apply e.injective
    apply Ordinal.ToType.mk.symm.injective
    have he' := congrArg pos he
    simp only [g, pos, OrderIso.symm_apply_apply] at he'
    exact Subtype.ext he'
  exact (mk_le_of_injective hi).trans_eq (mk_ord_toType _)

private theorem dominate {X : Type} (hx : #X ≤ aleph ω) (w : X → ∀ n, Digit n) :
    ∃ b : ∀ n, Digit n, ∀ x, ∃ n : ℕ, ∀ k ≥ n, w x k < b k := by
  obtain ⟨F, hF, he⟩ := pieces hx
  have h (n : ℕ) : ∃ d : Digit n, ∀ x ∈ F n, w x n < d := by
    let g (x : F n) := w x.val n
    have hc : Order.cof (Digit n) = aleph ((n : Ordinal) + 1) := by
      rw [Ordinal.cof_toType, (isRegular_aleph_add_one _).cof_ord]
    have hn : ¬ IsCofinal (range g) := by
      intro hh
      have hlt : aleph (n : Ordinal.{0}) < aleph ((n : Ordinal) + 1) :=
        aleph.strictMono (lt_add_one _)
      exact hlt.not_ge (hc.ge.trans ((Order.cof_le hh).trans (mk_range_le.trans (hF n))))
    obtain ⟨d, hd⟩ := not_isCofinal_iff.mp hn
    exact ⟨d, fun x hx ↦ hd _ (mem_range_self (⟨x, hx⟩ : F n))⟩
  choose b hb using h
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := he x
  exact ⟨n, fun k hk ↦ hb k x (hn k hk)⟩

private def letter (n : ℕ) (x : Digit n) : Alphabet :=
  Ordinal.ToType.mk ⟨pos x, lt_of_lt_of_le (Ordinal.ToType.mk.symm x).property
    (ord_le_ord.mpr (aleph.monotone (by simp)))⟩

private theorem letter_lt (n : ℕ) {x y : Digit n} (h : x < y) : letter n x < letter n y :=
  Ordinal.ToType.mk.strictMono (show pos x < pos y from Ordinal.ToType.mk.symm.strictMono h)

/-- A strictly increasing family for eventual domination of length (ℵ_ω)⁺. -/
theorem exists_scale : ∃ (I L : Type) (_ : LinearOrder I) (_ : LinearOrder L)
    (_ : WellFoundedLT L) (b : L → ℕ → I), #I = aleph ω ∧ #L = Order.succ (aleph ω) ∧
      Increasing b := by
  have hs (j : Stage) : #(Iio j) ≤ aleph ω := by
    have h := Cardinal.mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    rw [mk_ord_toType] at h
    exact Order.lt_succ_iff.mp h
  let F (j : Stage) (p : ∀ i, i < j → ∀ n, Digit n) :=
    (dominate (hs j) (fun i ↦ p i.val i.property)).choose
  let w := wellFounded_lt.fix F
  have hw (j : Stage) : w j = F j (fun i _ ↦ w i) := WellFounded.fix_eq _ _ _
  refine ⟨Alphabet, Stage, inferInstance, inferInstance, inferInstance,
    fun j n ↦ letter n (w j n), mk_ord_toType _, mk_ord_toType _, fun i j hij ↦ ?_⟩
  obtain ⟨n, hn⟩ := (dominate (hs j) (fun t ↦ w t.val)).choose_spec ⟨i, hij⟩
  refine ⟨n, fun k hk ↦ letter_lt k ?_⟩
  rw [hw j]
  exact hn k hk

assert_standard_axioms exists_scale

end TopologyByExample.Cardinals.ScaleCone

end
end _Consolidated_007

-- Source: TopologyByExample.Cardinals.LargePowerPeakCone
section _Consolidated_008

/-!
# A ccc Lindelöf space with density above uncountable character

For κ = ℵ_ω, the delayed-path construction gives a ccc Lindelöf
Hausdorff space with density and weight κ⁺, character at most κ and
size at most 2^κ. A compact cube pins the character and cardinality.
The construction itself is unconditional. Larger values of the power
function yield strict gaps, and a punctured cube can raise the weight
independently to any intermediate cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Cardinal
open scoped Ordinal

/-- A ccc Lindelöf Hausdorff space of character ℵ_ω, density and weight
its successor, and cardinality 2^ℵ_ω. -/
theorem exists_scaleCone :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ (aleph ω), Order.succ (aleph ω), ℵ₀,
        aleph ω, 2 ^ aleph ω] := by
  obtain ⟨I, L, iI, iL, iW, b, hI, hL, hb⟩ := ScaleCone.exists_scale
  let κ := aleph.{0} ω
  have hκ : ℵ₀ ≤ κ := aleph0_le_aleph _
  have hIκ : #I = κ := hI
  have hκs : κ ≤ Order.succ κ := Order.le_succ _
  have hIL : #I ≤ #L := hIκ.le.trans (hκs.trans hL.ge)
  have : Infinite I := aleph0_le_mk_iff.mp (hκ.trans_eq hIκ.symm)
  let tI : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  have : Infinite (CantorCube κ) := CantorCube.infinite hκ
  have hl := ScaleCone.lindelof hb
  have hD := ScaleCone.le_density hb
  have hW := ScaleCone.weight_le hb hIL
  have hd : density (ScaleCone.Point b) = Order.succ κ :=
    (le_antisymm ((density_le_weight _).trans hW) hD).trans hL
  have hw : weight (ScaleCone.Point b) = Order.succ κ :=
    (le_antisymm hW (hD.trans (density_le_weight _))).trans hL
  have hχ := (ScaleCone.character_le b).trans_eq hIκ
  have hc : card (ScaleCone.Point b) ≤ 2 ^ κ := by
    simpa only [hIκ] using ScaleCone.card_le b
  have hd' := ((density_le_weight _).trans_eq (CantorCube.weight_eq hκ)).trans hκs
  refine ⟨ScaleCone.Point b ⊕ CantorCube κ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, ScaleCone.cellularity_eq hb, hd, hw,
    lindelofDegree_eq_aleph0_iff.mpr hl, CantorCube.cellularity_eq, CantorCube.weight_eq hκ,
    CantorCube.character_eq hκ, CantorCube.lindelofDegree_eq, CantorCube.card_eq hκ,
    max_eq_left hd', max_eq_left hκs, max_eq_right hχ, max_eq_right hc]
  all_goals simp [κ]

namespace ScaleCone

/-- Additional arithmetic needed for the three strict profiles together. -/
abbrev Hyp : Prop := (𝔠 : Cardinal.{0}) < aleph ω ∧
  Order.succ (Order.succ (aleph.{0} ω)) < 2 ^ aleph ω

/-- The weight can take any value from the density to the cardinality. -/
theorem exists_vec {μ : Cardinal.{0}} (hμ : Order.succ (aleph ω) ≤ μ)
    (hs : μ ≤ 2 ^ aleph ω) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ (aleph ω), μ, ℵ₀, aleph ω, 2 ^ aleph ω] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_scaleCone
  have hκ := aleph0_le_aleph.{0} ω
  have hκμ := (Order.lt_succ _).trans_le hμ
  obtain ⟨Y, s, hY, hs', hw⟩ := exists_generalPuncture hκ le_rfl (cantor _).le hκμ hs
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv, hw]
  fin_cases i <;> simp
  simpa using hμ

private def scale (μ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => aleph ω
  | 3 => Order.succ (aleph ω)
  | n + 4 => (Order.succ^[n]) μ

private theorem scale_strictMono (hc : (𝔠 : Cardinal.{0}) < aleph ω)
    {μ : Cardinal.{0}} (hμ : Order.succ (aleph ω) < μ) : StrictMono (scale μ) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  match n with
  | 0 => exact aleph0_lt_continuum
  | 1 => exact hc
  | 2 => exact Order.lt_succ _
  | 3 => exact hμ
  | n + 4 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

private theorem rank_realised {f : ℕ → Cardinal.{0}} (hf : StrictMono f)
    (h₀ : f 0 = ℵ₀) (h₁ : f 1 = 𝔠) (h₂ : f 2 = aleph ω)
    (h₃ : f 3 = Order.succ (aleph ω)) {m n : ℕ} (hm : 3 ≤ m) (hmn : m ≤ n)
    (hn : f n = 2 ^ aleph ω) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, 0, 3, m, 0, 2, n] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (h₃.ge.trans (hf.monotone hm))
    ((hf.monotone hmn).trans_eq hn)
  refine ⟨X, t, hX, ht, ?_⟩
  let v : Fin 8 → Nat := ![0, 1, 0, 3, m, 0, 2, n]
  have he : classicEightVec X = fun a => f (v a) := by
    funext a
    fin_cases a
    · exact h₀.symm
    · exact h₁.symm
    · exact (congrFun hv 0).trans h₀.symm
    · exact (congrFun hv 1).trans h₃.symm
    · exact congrFun hv 2
    · exact (congrFun hv 3).trans h₀.symm
    · exact (congrFun hv 4).trans h₂.symm
    · exact (congrFun hv 5).trans hn.symm
  rw [he, denseRank8_comp_strictMono hf]

/-- The two endpoints require just one strict gap above the density. -/
theorem endpoints (hc : (𝔠 : Cardinal.{0}) < aleph ω)
    (h : Order.succ (aleph.{0} ω) < 2 ^ aleph ω) (m : ℕ) (hm : 3 ≤ m) (hm' : m ≤ 4) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, 0, 3, m, 0, 2, 4] :=
  rank_realised (scale_strictMono hc h) rfl rfl rfl rfl hm hm' rfl

private def extended : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => aleph ω
  | 3 => Order.succ (aleph ω)
  | 4 => Order.succ (Order.succ (aleph ω))
  | n + 5 => (Order.succ^[n]) (2 ^ aleph ω)

private theorem extended_strictMono (h : Hyp) : StrictMono extended := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  match n with
  | 0 => exact aleph0_lt_continuum
  | 1 => exact h.1
  | 2 => exact Order.lt_succ _
  | 3 => exact Order.lt_succ _
  | 4 => exact h.2
  | n + 5 =>
    change (Order.succ^[n]) _ < (Order.succ^[n + 1]) _
    rw [Function.iterate_succ_apply']
    exact Order.lt_succ _

end ScaleCone

/-- The two endpoint weights and one intermediate weight. -/
def peakConeRanks : List Rank8 :=
  [denseRankNat8 ![0, 1, 0, 3, 3, 0, 2, 4],
    denseRankNat8 ![0, 1, 0, 3, 4, 0, 2, 4],
    denseRankNat8 ![0, 1, 0, 3, 4, 0, 2, 5]]

theorem peakConeRanks_summary :
    peakConeRanks.length = 3 ∧ isStrictlySorted (peakConeRanks.map Rank8.key) = true ∧
      peakConeRanks.all (fun r => r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem peakConeRanks_length : peakConeRanks.length = 3 := peakConeRanks_summary.1

theorem peakConeRanks_nodup : peakConeRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key peakConeRanks peakConeRanks_summary.2.1

theorem peakConeRanks_rules {r : Rank8} (hr : r ∈ peakConeRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp peakConeRanks_summary.2.2 r hr

theorem peakConeRanks_realised (h : ScaleCone.Hyp) {r : Rank8} (hr : r ∈ peakConeRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hp := (Order.lt_succ _).trans h.2
  simp only [peakConeRanks, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl
  · exact ScaleCone.endpoints h.1 hp 3 le_rfl (by decide)
  · exact ScaleCone.endpoints h.1 hp 4 (by decide) le_rfl
  · exact ScaleCone.rank_realised (ScaleCone.extended_strictMono h) rfl rfl rfl rfl
      (m := 4) (n := 5) (by decide) (by decide) rfl

/-- Two cardinal hypotheses give opposite outcomes for each profile. -/
theorem strict_independence_peakConeRanks {r : Rank8} (hr : r ∈ peakConeRanks) :
    (ScaleCone.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h => peakConeRanks_realised h hr,
    fun h X _ _ _ => nonGchProfile_not_realised_of_gch h (peakConeRanks_rules hr).2 X⟩

assert_standard_axioms exists_scaleCone
assert_standard_axioms peakConeRanks_realised
assert_standard_axioms strict_independence_peakConeRanks

end TopologyByExample.Cardinals

end
end _Consolidated_008
