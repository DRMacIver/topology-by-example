/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingTransfer
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaPerturbations

/-!
# Disjoint copies of labels in dense subsets

A positive leading index has infinitely many representatives in every
dense subset. Use different representatives in successive finite unions
of rows. Almost containing infinitely many of those unions forces almost
containment of each original row after reading the labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

/-- A continuous coordinate with infinitely many available representatives
for each noncentral value. If the other points of the target are isolated,
disjoint amalgamation in the source gives full amalgamation in the target. -/
theorem one_of_half_representatives {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : Space .half X) {f : X → Y} (hf : Continuous f) (x : X)
    (ho : ∀ y, y ≠ f x → IsOpen {y}) (H : Set X)
    (hi : ∀ y, y ≠ f x → (H ∩ f ⁻¹' {y}).Infinite)
    (hb : ∀ V ∈ 𝓝 x, ∃ U ∈ 𝓝 (f x), H ∩ f ⁻¹' U ⊆ V) :
    Space .one Y := by
  classical
  refine ⟨fun y s hs _ ↦ ?_⟩
  have hy : y = f x := by
    by_contra hn
    exact (hs 0).2.1 (((hs 0).2.2 _ ((ho _ hn).mem_nhds rfl)).of_sdiff (finite_singleton _))
  subst y
  let t (i : ℕ) := s i \ {f x}
  have ht (i) : (t i).Countable ∧ (t i).Infinite ∧ Converges (f x) (t i) :=
    ⟨(hs i).1.mono sdiff_subset, (hs i).2.1.sdiff (finite_singleton _),
      fun U hu ↦ ((hs i).2.2 _ hu).subset (sdiff_subset_sdiff sdiff_subset Subset.rfl)⟩
  obtain ⟨z, R, hd, hz, he, hc⟩ := copies (f x) t ht
  have hne (n k) (hk : k ∈ R n) : z k ≠ f x := by
    have ha := mem_image_of_mem z hk
    rw [he] at ha
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp ha
    exact hi.2
  obtain ⟨b, hb'⟩ := (ht 0).2.1.nonempty
  let F (k) := {a ∈ H | z k ≠ f x → f a = z k}
  have hin (k) : (F k).Infinite := by
    by_cases h' : z k = f x
    · exact (hi b hb'.2).mono fun a (ha : a ∈ H ∩ f ⁻¹' {b}) ↦ ⟨ha.1, fun hn ↦ (hn h').elim⟩
    exact (hi _ h').mono fun a (ha : a ∈ H ∩ f ⁻¹' {z k}) ↦ ⟨ha.1, fun _ ↦ ha.2⟩
  obtain ⟨w, hw, hm⟩ := choose_distinct F hin
  have hlabel (n k) (hk : k ∈ R n) : f (w k) = z k := (hm k).2 (hne n k hk)
  have sub (i n : ℕ) (hin : i ≤ n) : t i ⊆ z '' R n := by
    rw [he]
    exact fun _ ha ↦ mem_iUnion₂.mpr ⟨i, hin, ha⟩
  have hrow (n) : (w '' R n).Countable ∧ (w '' R n).Infinite ∧ Converges x (w '' R n) := by
    have hr : (R n).Infinite := .of_image z ((ht n).2.1.mono (sub n n le_rfl))
    refine ⟨(to_countable _).image _, hr.image hw.injOn, fun V hv ↦ ?_⟩
    obtain ⟨U, hu, hsub⟩ := hb V hv
    have ha : (R n \ z ⁻¹' U).Finite :=
      Set.Finite.of_injOn (f := z) (t := z '' R n \ U)
        (fun _ hk ↦ ⟨mem_image_of_mem _ hk.1, hk.2⟩)
        ((hz n).mono sdiff_subset) (hc n U hu)
    refine (ha.image w).subset ?_
    rintro _ ⟨⟨k, hk, rfl⟩, hn⟩
    exact ⟨k, ⟨hk, fun h' ↦ hn (hsub ⟨(hm k).1, show f (w k) ∈ U by
      rw [hlabel n k hk]; exact h'⟩)⟩, rfl⟩
  obtain ⟨A, -, _, _, ha, hhit⟩ := h.out x (fun n ↦ w '' R n) hrow
    fun _ _ _ h' ↦ disjoint_image_of_injective hw (hd h')
  let B := (⋃ i, s i) ∩ f '' A
  have large (i) : (s i \ B).Finite := by
    change {n | (w '' R n \ A).Finite}.Infinite at hhit
    obtain ⟨n, hn, hil⟩ := hhit.exists_notMem_finite (finite_Iio i)
    refine (((show (w '' R n \ A).Finite from hn).image f).insert (f x)).subset ?_
    rintro a ⟨ha, hn⟩
    refine mem_insert_iff.mpr (or_iff_not_imp_left.mpr fun h' ↦ ?_)
    obtain ⟨k, hk, rfl⟩ := sub i n (not_lt.mp hil) ⟨ha, h'⟩
    exact ⟨w k, ⟨mem_image_of_mem _ hk, fun hw' ↦ hn ⟨mem_iUnion.mpr ⟨i, ha⟩,
      w k, hw', hlabel n k hk⟩⟩, hlabel n k hk⟩
  refine ⟨B, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ((hs 0).2.1.sdiff (large 0)).mono fun y (hz : y ∈ s 0 \ (s 0 \ B)) ↦
      Classical.byContradiction fun hn ↦ hz.2 ⟨hz.1, hn⟩,
    fun U hu ↦ ?_, large⟩
  refine ((ha _ (hf.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
  rintro _ ⟨⟨-, a, ha', rfl⟩, hn⟩
  exact ⟨a, ⟨ha', hn⟩, rfl⟩

namespace Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {D : Set (Group e)}

/-- Every positive leading index occurs infinitely often in every dense set. -/
theorem dense_steps (hd : Dense D) (x : Group e) (n : ℕ) :
    {y : D | Step x y.val n}.Infinite := by
  let a (j : ℕ) : Group e := (Finsupp.single n ((j : ℤ) + 1) : ℕ →₀ ℤ)
  have hs (j) : Step x (a j + x) n := by
    have h : Step (0 : Group e) (a j) n := by
      refine ⟨fun i hi ↦ (Finsupp.single_eq_of_ne hi.ne).symm, ?_⟩
      change (0 : ℤ) < (Finsupp.single n ((j : ℤ) + 1) : ℕ →₀ ℤ) n
      simp
    simpa only [zero_add] using h.shift x
  have hj : Injective (fun j ↦ a j + x) := by
    intro i j he
    have he' : a i = a j := add_right_cancel he
    have h : (i : ℤ) + 1 = (j : ℤ) + 1 := Finsupp.single_injective n he'
    exact_mod_cast add_right_cancel h
  intro hf
  have hc := (hf.image (Subtype.val : D → Group e)).isClosed
  apply infinite_range_of_injective hj
  refine (hf.image (Subtype.val : D → Group e)).subset ?_
  rintro _ ⟨j, rfl⟩
  refine hc.closure_subset (mem_closure_iff_nhds.mpr fun U hu ↦ ?_)
  obtain ⟨z, ⟨hz, he⟩, hD⟩ := mem_closure_iff_nhds.mp (hd (a j + x)) _
    (inter_mem hu (stable (hs j).ne.symm))
  exact ⟨z, hz, ⟨z, hD⟩, (he.2 n).mpr (hs j), rfl⟩

/-- In every dense subspace the disjoint-row condition is equivalent
to the first α-property of the label space. -/
theorem dense_half_iff (ho : ∀ x : X, x ≠ r → IsOpen {x}) (hd : Dense D) :
    Space .half D ↔ Space .one X := by
  obtain ⟨a, ha⟩ := hd.nonempty
  let x : D := ⟨a, ha⟩
  let f : D → X := label a ∘ Subtype.val
  have he : f x = r := label_self a
  refine ⟨fun h ↦ ?_, fun h ↦ one_half ((dense_iff (k := .one) ho hd (by simp)).mpr h)⟩
  refine one_of_half_representatives h ((label_continuous a).comp continuous_subtypeVal) x
    (by change ∀ y, y ≠ f x → IsOpen {y}; rwa [he]) (Subtype.val ⁻¹' basic a univ)
    (fun y hy ↦ ?_) fun V hv ↦ ?_
  · change y ≠ f x at hy
    rw [he] at hy
    obtain ⟨n, hn⟩ := e.surjective ⟨y, hy⟩
    refine (dense_steps hd a n).mono fun z hz ↦ ⟨.inr ⟨n, mem_univ _, hz⟩, ?_⟩
    exact (Step.label_eq hz).trans (congrArg Subtype.val hn)
  obtain ⟨W, hw, hsub⟩ := (mem_nhds_subtype _ _ _).mp hv
  obtain ⟨U, hu, hs⟩ := basic_inside hw
  exact ⟨U, show U ∈ 𝓝 (f x) by rwa [he], fun z hz ↦ hsub (hs (positive_subset a U hz))⟩

/-- The disjoint-row property of the group tests the first α-property
of the label space. -/
theorem group_half_iff (ho : ∀ x : X, x ≠ r → IsOpen {x}) (e : ℕ ≃ {x : X // x ≠ r}) :
    Space .half (Group e) ↔ Space .one X :=
  ⟨fun _ ↦ (dense_half_iff ho (dense_univ : Dense (univ : Set (Group e)))).mp
    (of_embedding IsEmbedding.subtypeVal), fun h ↦ one_half (lift (k := .one) (by simp) h e)⟩

end Leading

end TopologyByExample.Alpha
