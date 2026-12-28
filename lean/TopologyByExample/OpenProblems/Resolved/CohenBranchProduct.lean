/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchSingle

/-!
# Hereditary separability of the product

In a nonseparable subspace one can recursively choose pairs outside
the closures of the earlier horizontal and vertical sections. Both
projections of this family are injective. For every visible family of
tests on one factor retain a countable dense projection in the other.
The joint splitting argument makes the selected pairs dense.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open TopologicalSpace

private theorem sections {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] [HereditarilySeparableSpace Y] (A : Set (X × Y))
    (p : X × Y) : ∃ D : Set (X × Y), D.Countable ∧ D ⊆ A ∧
      ∀ q ∈ A, q.1 = p.1 ∨ q.2 = p.2 → q ∈ closure D := by
  let f (a : X) := (a, p.2)
  let g (b : Y) := (p.1, b)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hg : Continuous g := continuous_const.prodMk continuous_id
  have := HereditarilySeparableSpace.out (f ⁻¹' A)
  have := HereditarilySeparableSpace.out (g ⁻¹' A)
  obtain ⟨D, hD, hDA, hd⟩ := exists_countable_dense_subset (f ⁻¹' A)
  obtain ⟨E, hE, hEA, he⟩ := exists_countable_dense_subset (g ⁻¹' A)
  refine ⟨f '' D ∪ g '' E, (hD.image _).union (hE.image _),
    union_subset (image_subset_iff.mpr hDA) (image_subset_iff.mpr hEA), ?_⟩
  rintro ⟨a, b⟩ h (ha | hb)
  · change a = p.1 at ha
    subst a
    exact closure_mono subset_union_right (image_closure_subset_closure_image hg
      (mem_image_of_mem g (he (show b ∈ g ⁻¹' A from h))))
  · change b = p.2 at hb
    subst b
    exact closure_mono subset_union_left (image_closure_subset_closure_image hf
      (mem_image_of_mem f (hd (show a ∈ f ⁻¹' A from h))))

/-- Testing hereditary separability on families with injective projections suffices. -/
theorem hs_of_pairs {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] [HereditarilySeparableSpace Y]
    (h : ∀ (x : OmegaOne → X) (y : OmegaOne → Y), Injective x → Injective y →
      ∃ C : Set OmegaOne, C.Countable ∧ ∀ i, (x i, y i) ∈ closure ((fun j ↦ (x j, y j)) '' C)) :
    HereditarilySeparableSpace (X × Y) := by
  classical
  constructor
  intro A
  by_contra hn
  choose D hD hd hs using sections A
  have fresh (S : Set (X × Y)) (hc : S.Countable) :
      ∃ p ∈ A, p ∉ closure (⋃ q ∈ S, D q) := by
    by_contra! hb
    have hsub : (⋃ q ∈ S, D q) ⊆ A := iUnion₂_subset fun q _ ↦ hd q
    apply hn
    refine ⟨Subtype.val ⁻¹' (⋃ q ∈ S, D q),
      (hc.biUnion fun q _ ↦ hD q).preimage Subtype.val_injective, fun a ↦ ?_⟩
    rw [closure_subtype, image_preimage_eq_of_subset (by simpa using hsub)]
    exact hb a a.property
  let step (i : OmegaOne) (v : ∀ j : OmegaOne, j < i → X × Y) :=
    (fresh (range fun j : Iio i ↦ v j j.property) (by
      have := (OmegaOne.countable_Iio i).to_subtype
      exact countable_range _)).choose
  let z : OmegaOne → X × Y := wellFounded_lt.fix step
  have hz (i : OmegaOne) : z i ∈ A ∧ z i ∉ closure (⋃ q ∈ z '' Iio i, D q) := by
    have he : z i = (fresh (z '' Iio i) ((OmegaOne.countable_Iio i).image z)).choose := by
      rw [show z i = step i (fun j _ ↦ z j) from wellFounded_lt.fix_eq step i]
      unfold step
      congr 1
      simp
    rw [he]
    exact (fresh _ ((OmegaOne.countable_Iio i).image z)).choose_spec
  have hne (i j : OmegaOne) (he : (z i).1 = (z j).1 ∨ (z i).2 = (z j).2) : i ≤ j := by
    by_contra! hlt
    exact (hz i).2 (closure_mono (subset_iUnion₂_of_subset (z j) (mem_image_of_mem z
      (show j ∈ Iio i from hlt)) Subset.rfl) (hs _ _ (hz i).1 he))
  obtain ⟨C, hC, hc⟩ := h (fun i ↦ (z i).1) (fun i ↦ (z i).2)
    (fun i j e ↦ le_antisymm (hne i j (Or.inl e)) (hne j i (Or.inl e.symm)))
    (fun i j e ↦ le_antisymm (hne i j (Or.inr e)) (hne j i (Or.inr e.symm)))
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hC
  obtain ⟨i, hi⟩ := exists_gt a
  apply (hz i).2
  apply closure_minimal (s := z '' C) _ isClosed_closure (hc i)
  rintro _ ⟨j, hj, rfl⟩
  exact closure_mono (subset_iUnion₂_of_subset (z j) (mem_image_of_mem z
    (show j ∈ Iio i from (ha hj).trans_lt hi)) Subset.rfl)
      (hs (z j) (z j) (hz j).1 (Or.inl rfl))

variable {X N T : Type} {B : Tree X N T} {d : Plan N T} {f : Bool → N → Ink}
    (V : ∀ b, Factor B d b (f b))

private theorem seeds {ι : Type} (h : Rich B d f) (x : Bool → ι → X)
    (hx : ∀ b, Injective (x b)) (b : Bool) (F : Finset (N × T)) :
    letI := (V (!b)).top
    ∃ D : Set ι, D.Countable ∧ (∀ i ∈ D, Holds B.raw (x b i) F) ∧
      ∀ i, Holds B.raw (x b i) F → x (!b) i ∈ closure (x (!b) '' D) := by
  let _ := (V (!b)).top
  let A := {i | Holds B.raw (x b i) F}
  have := (single_hs V h (!b)).out (x (!b) '' A)
  obtain ⟨E, hE, he, hd⟩ := exists_countable_dense_subset (x (!b) '' A)
  refine ⟨x (!b) ⁻¹' E, hE.preimage (hx _), fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨j, hj, heq⟩ := he hi
    exact hx _ heq ▸ hj
  exact closure_mono (fun y hy ↦ by
    obtain ⟨j, _, rfl⟩ := he hy
    exact mem_image_of_mem _ hy) (hd (mem_image_of_mem _ hi))

private theorem joint {ι : Type} (h : Rich B d f) (h₁ : ∀ b, @T1Space X (V b).top)
    (x : Bool → ι → X) (hx : ∀ b, Injective (x b)) :
    ∃ C, C.Countable ∧ ∀ i ∉ C, ∀ F : Bool → Finset (N × T),
      (∀ u, Holds B.raw (x u i) (F u)) → Hits V x C F := by
  choose D hc hd he using seeds V h x hx
  obtain ⟨C, K, hC, hs⟩ := h ι x hx D hc
  refine ⟨C, hC.small, fun i hi F hv ↦ lift_hits V hx hC (fun u ↦ x u i) (fun _ ↦ True)
    ?_ F hv (fun _ _ ↦ trivial)⟩
  intro G hg _ hk
  obtain ⟨b, hb⟩ : ∃ b, Visible K (G b) := hk.elim (fun ha ↦ ⟨false, ha false trivial⟩) And.right
  let _ := (V (!b)).top
  have := h₁ (!b)
  let U := {y | Holds (V (!b)).test y (G !b)}
  intro hf
  have hu := (open_holds V (!b) (G !b)).sdiff (hf.image (x (!b))).isClosed
  have hxU : x (!b) i ∈ U := fun q hq ↦ (V (!b)).along _ _ (hg _ q hq)
  have ho : x (!b) i ∉ x (!b) '' {j ∈ C | ∀ u, Holds (V u).test (x u j) (G u)} := by
    rintro ⟨j, ⟨hj, _⟩, heq⟩
    exact hi (hx _ heq ▸ hj)
  obtain ⟨_, ⟨hy, hn⟩, j, hj, rfl⟩ := mem_closure_iff.mp (he b (G b) i (hg _)) _ hu ⟨hxU, ho⟩
  apply hn
  refine mem_image_of_mem _ ⟨hs _ _ hb hj, fun u ↦ ?_⟩
  rcases show u = b ∨ u = (!b) by cases u <;> cases b <;> decide with rfl | h'
  · exact fun q hq ↦ (V u).along _ _ (hd _ _ j hj q hq)
  rw [h']
  exact hy

/-- The branch product uses the two possibly different induced topologies. -/
abbrev topology := @instTopologicalSpaceProd X X (V false).top (V true).top

/-- Hereditary separability of the product in the splitting model. -/
theorem product_hs (h : Rich B d f) (h₁ : ∀ b, @T1Space X (V b).top) :
    @HereditarilySeparableSpace (X × X) (topology V) := by
  let _ := topology V
  apply @hs_of_pairs X X (V false).top (V true).top (single_hs V h false) (single_hs V h true)
  intro x y hx hy
  let p (b : Bool) := if b then y else x
  obtain ⟨C, hC, hj⟩ := joint V h h₁ p (by intro b; cases b <;> assumption)
  refine ⟨C, hC, fun i ↦ ?_⟩
  by_cases hi : i ∈ C
  · exact subset_closure (mem_image_of_mem (fun j ↦ (x j, y j)) hi)
  rw [mem_closure_iff]
  intro U ho hu
  obtain ⟨W, Z, hw, hz, hx', hy', hsub⟩ := (@isOpen_prod_iff X X (V false).top (V true).top _).mp
    ho _ _ hu
  obtain ⟨F, hF, hW⟩ := (V false).base _ _ hw hx'
  obtain ⟨G, hG, hZ⟩ := (V true).base _ _ hz hy'
  obtain ⟨j, hj, hj'⟩ := (hj i hi (fun b ↦ if b then G else F)
    (by intro b; cases b <;> assumption)).nonempty
  exact ⟨_, hsub ⟨hW _ (hj' false), hZ _ (hj' true)⟩, mem_image_of_mem _ hj⟩

end TopologyByExample.OpenProblems.Resolved.CohenProducts
