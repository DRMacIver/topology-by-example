/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakMeagre
import TopologyByExample.Crosswalk.AssertDecl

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
