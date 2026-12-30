/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Products and the intermediate α-properties

First secure convergence in one coordinate while keeping infinitely many
points in the desired rows. Then work in the second coordinate on these
smaller rows. Distinct representatives prevent infinite multiplicities
when lifting the selection through a projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {k : Kind}

-- Finite images allow us to keep an infinite part of the row for free.
private theorem kernel {f : Z → X} (hf : Continuous f) {z : Z} {S : Set Z}
    (hs : S.Infinite) (hc : Converges z S) (hi : (f '' S).Finite) :
    (S ∩ {y | ∀ V ∈ 𝓝 (f z), f y ∈ V}).Infinite := by
  let K := {y | ∀ V ∈ 𝓝 (f z), f y ∈ V}
  have hbad (a : X) : {y ∈ S | f y = a ∧ y ∉ K}.Finite := by
    by_cases h : ∀ V ∈ 𝓝 (f z), a ∈ V
    · exact finite_empty.subset fun y hy ↦
        (hy.2.2 fun V hv ↦ hy.2.1.symm ▸ h V hv).elim
    push Not at h
    obtain ⟨V, hv, hn⟩ := h
    exact (hc _ (hf.continuousAt.preimage_mem_nhds hv)).subset fun y hy ↦
      ⟨hy.1, fun h ↦ hn (hy.2.1 ▸ (show f y ∈ V from h))⟩
  have hfin : (S \ K).Finite := (hi.biUnion (fun a _ ↦ hbad a)).subset fun y hy ↦
    mem_iUnion₂.mpr ⟨f y, mem_image_of_mem _ hy.1, hy.1, rfl, hy.2⟩
  simpa only [_root_.sdiff_sdiff_right_self] using hs.sdiff hfin

private theorem capture_projection (hk : k = .two ∨ k = .three ∨ k = .four)
    (h : Space k X) {f : Z → X} (hf : Continuous f) (z : Z) (s : ℕ → Set Z)
    (hs : ∀ i, (s i).Countable ∧ (s i).Infinite ∧ Converges z (s i)) :
    ∃ A ⊆ ⋃ i, s i, A.Infinite ∧ (∀ U ∈ 𝓝 (f z), (A \ f ⁻¹' U).Finite) ∧
      Captures s A k := by
  classical
  let B := ⋃ i, s i
  let K := B ∩ {y | ∀ V ∈ 𝓝 (f z), f y ∈ V}
  have hfin (i) (hi : (f '' s i).Finite) : (s i ∩ K).Infinite :=
    (kernel hf (hs i).2.1 (hs i).2.2 hi).mono fun y
      (hy : y ∈ s i ∩ {a | ∀ V ∈ 𝓝 (f z), f a ∈ V}) ↦
      ⟨hy.1, mem_iUnion.mpr ⟨i, hy.1⟩, hy.2⟩
  by_cases he : ∃ j, (f '' s j).Infinite
  case neg =>
    push Not at he
    have hh (i) := hfin i (he i)
    refine ⟨K, inter_subset_left, (hh 0).mono inter_subset_right, fun U hu ↦
      finite_empty.subset fun y hy ↦ (hy.2 (hy.1.2 U hu)).elim, ?_⟩
    rcases hk with rfl | rfl | rfl
    · exact hh
    · exact all_infinite hh
    · exact all_infinite fun i ↦ (hh i).nonempty
  obtain ⟨j, hj⟩ := he
  let m (i : ℕ) := if (f '' s i).Infinite then i else j
  have hi (i) : (f '' s (m i)).Infinite := by
    unfold m
    split
    · assumption
    · exact hj
  obtain ⟨g, hg, hm⟩ := choose_distinct
    (fun n ↦ f '' s (m (Nat.unpair n).1)) fun n ↦ hi _
  choose w hw heq using hm
  let r (i : ℕ) := range fun l ↦ g (Nat.pair i l)
  have hw' (i l) : w (Nat.pair i l) ∈ s (m i) := by
    simpa only [Nat.unpair_pair] using hw (Nat.pair i l)
  have hc (i) : Converges (f z) (r i) := by
    intro U hu
    refine (((hs (m i)).2.2 _ (hf.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
    rintro _ ⟨⟨l, rfl⟩, hn⟩
    refine ⟨_, ⟨hw' i l, ?_⟩, heq _⟩
    change g (Nat.pair i l) ∉ U at hn
    rwa [← heq] at hn
  obtain ⟨D, hd, -, hin, hconv, hit⟩ := h.out (f z) r (fun i ↦ ⟨countable_range _,
    infinite_range_of_injective (fun _ _ h ↦ (Prod.mk.inj (Nat.pairEquiv.injective (hg h))).2),
    hc i⟩) (by rcases hk with rfl | rfl | rfl <;> simp)
  let A := K ∪ w '' (g ⁻¹' D)
  have hsub : D ⊆ f '' A := by
    intro a ha
    obtain ⟨i, l, rfl⟩ := mem_iUnion.mp (hd ha)
    exact ⟨_, .inr (mem_image_of_mem _ (show Nat.pair i l ∈ g ⁻¹' D from ha)), heq _⟩
  have hl (i) : (s i ∩ A).Infinite ∨ r i ∩ D ⊆ f '' (s i ∩ A) := by
    by_cases hp : (f '' s i).Infinite
    · right
      rintro _ ⟨⟨l, rfl⟩, hl⟩
      exact ⟨_, ⟨by simpa only [m, ite_eq_left hp] using hw' i l,
        .inr (mem_image_of_mem _ (show Nat.pair i l ∈ g ⁻¹' D from hl))⟩, heq _⟩
    exact .inl ((hfin i (not_infinite.mp hp)).mono (inter_subset_inter Subset.rfl
      subset_union_left))
  have good (i) (hi : (r i ∩ D).Infinite) : (s i ∩ A).Infinite :=
    (hl i).elim id fun h ↦ .of_image f (hi.mono h)
  refine ⟨A, union_subset inter_subset_left (image_subset_iff.mpr fun n _ ↦
    mem_iUnion.mpr ⟨_, hw n⟩), .of_image f (hin.mono hsub), ?_, ?_⟩
  · intro U hu
    refine (((hconv U hu).preimage hg.injOn).image w).subset ?_
    rintro _ ⟨h | ⟨n, hn, rfl⟩, h'⟩
    · exact (h' (h.2 U hu)).elim
    exact ⟨n, ⟨hn, fun h ↦ h' (show f (w n) ∈ U by rwa [heq])⟩, rfl⟩
  rcases hk with rfl | rfl | rfl <;> simp only [Captures] at hit ⊢
  · exact fun i ↦ good i (hit i)
  · exact hit.mono fun i hi ↦ good i hi
  exact hit.mono fun i hi ↦ (hl i).elim (fun h ↦ h.nonempty)
    fun h ↦ image_nonempty.mp (Set.Nonempty.mono h hi)

private theorem finish_product (hk : k = .two ∨ k = .three ∨ k = .four)
    (h : Space k Y) (z : X × Y) (s : ℕ → Set (X × Y))
    (hs : ∀ i, (s i).Countable ∧ (s i).Infinite ∧ Converges z (s i))
    (B : Set (X × Y)) (hb : ∀ U ∈ 𝓝 z.1, (B \ Prod.fst ⁻¹' U).Finite)
    (e : ℕ → ℕ) (he : Injective e) (ht : k = .two → e = id)
    (hi : ∀ i, (s (e i) ∩ B).Infinite) :
    ∃ A ⊆ ⋃ i, s i, A.Countable ∧ A.Infinite ∧ Converges z A ∧ Captures s A k := by
  let r i := s (e i) ∩ B
  obtain ⟨A, ha, hin, hc, hit⟩ := capture_projection hk h continuous_snd z r
    (fun i ↦ ⟨(hs (e i)).1.mono inter_subset_left, hi i, fun U hu ↦
      ((hs (e i)).2.2 U hu).subset (sdiff_subset_sdiff inter_subset_left Subset.rfl)⟩)
  have sub : A ⊆ ⋃ i, s i := ha.trans (iUnion_subset fun i ↦
    inter_subset_left.trans (subset_iUnion s (e i)))
  have hB : A ⊆ B := ha.trans (iUnion_subset fun _ ↦ inter_subset_right)
  have hsub (i) : r i ∩ A ⊆ s (e i) ∩ A := inter_subset_inter inter_subset_left Subset.rfl
  refine ⟨A, sub, (countable_iUnion fun i ↦ (hs i).1).mono sub, hin, ?_, ?_⟩
  · intro W hw
    obtain ⟨U, hu, V, hv, huv⟩ := mem_nhds_prod_iff.mp hw
    refine ((hb U hu).union (hc V hv)).subset fun y hy ↦ or_iff_not_imp_left.mpr
      fun hn ↦ ⟨hy.1, fun h ↦ hy.2 (huv ⟨?_, h⟩)⟩
    exact by_contra fun h ↦ hn ⟨hB hy.1, h⟩
  rcases hk with rfl | rfl | rfl <;> simp only [Captures] at hit ⊢
  · have := ht rfl
    subst e
    exact fun i ↦ (hit i).mono (hsub i)
  · refine (hit.image he.injOn).mono ?_
    rintro _ ⟨i, hi, rfl⟩
    exact Set.Infinite.mono (hsub i) hi
  refine (hit.image he.injOn).mono ?_
  rintro _ ⟨i, hi, rfl⟩
  exact Set.Nonempty.mono (hsub i) hi

/-- Products preserve α₂. -/
theorem two_prod (hx : Space .two X) (hy : Space .two Y) : Space .two (X × Y) := by
  constructor
  intro z s hs _
  obtain ⟨B, -, -, hb, hit⟩ := capture_projection (.inl rfl) hx continuous_fst z s hs
  exact finish_product (.inl rfl) hy z s hs B hb id injective_id (fun _ ↦ rfl) hit

private theorem three_prod_aux (hk : k = .three ∨ k = .four) (hx : Space .three X)
    (hy : Space k Y) : Space k (X × Y) := by
  constructor
  intro z s hs _
  obtain ⟨B, -, -, hb, hit⟩ := capture_projection (.inr (.inl rfl)) hx continuous_fst z s hs
  change {i | (s i ∩ B).Infinite}.Infinite at hit
  let e := hit.natEmbedding _
  exact finish_product (.inr hk) hy z s hs B hb (fun i ↦ (e i).val)
    (Subtype.val_injective.comp e.injective) (by rcases hk with rfl | rfl <;> simp)
    (fun i ↦ (e i).property)

/-- Products preserve α₃. -/
theorem three_prod (hx : Space .three X) (hy : Space .three Y) : Space .three (X × Y) :=
  three_prod_aux (.inl rfl) hx hy

/-- An α₃ factor preserves α₄ in products. -/
theorem three_four_prod (hx : Space .three X) (hy : Space .four Y) : Space .four (X × Y) :=
  three_prod_aux (.inr rfl) hx hy

/-- For nonempty products α₂ is equivalent to α₂ of both factors. -/
theorem two_prod_iff [Nonempty X] [Nonempty Y] :
    Space .two (X × Y) ↔ Space .two X ∧ Space .two Y :=
  ⟨fun _ ↦ ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,
    fun ⟨hx, hy⟩ ↦ two_prod hx hy⟩

/-- For nonempty products α₃ is equivalent to α₃ of both factors. -/
theorem three_prod_iff [Nonempty X] [Nonempty Y] :
    Space .three (X × Y) ↔ Space .three X ∧ Space .three Y :=
  ⟨fun _ ↦ ⟨of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,
    fun ⟨hx, hy⟩ ↦ three_prod hx hy⟩

end TopologyByExample.Alpha
