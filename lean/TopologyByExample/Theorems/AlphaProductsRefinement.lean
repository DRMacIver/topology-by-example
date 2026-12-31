/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsClosed
public import TopologyByExample.Operators.IdealRefinement
public import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Amalgamation in an ideal refinement

Thinning each input by finitely many points can accommodate small
families of tests. Conversely, a product embedded in the original space
lets us label the points of a countable array so that the refined
topology still sees the convergence of each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology Cardinal

namespace TopologyByExample.Alpha.Refinement

open CardinalCharacteristics IdealRefinement

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {k : Kind}

/-- Convergence after refinement means convergence in the original space
together with finite intersections with members of the ideal. -/
theorem converges_iff {J : Order.Ideal (Set Z)} {z : IdealRefinement J}
    {A : Set (IdealRefinement J)} : Converges z A ↔
    Converges (toBase z) (toBase '' A) ∧ ∀ E ∈ J, (A ∩ toBase ⁻¹' E).Finite := by
  constructor
  · intro h
    refine ⟨h.map continuous_toBase, fun E he ↦ ?_⟩
    let F := E \ {toBase z}
    have hc := isClosed_of_mem (mem_mono he (show F ⊆ E from sdiff_subset))
    have hz : z ∉ toBase ⁻¹' F := fun hm ↦ hm.2 rfl
    apply (h _ (hc.isOpen_compl.mem_nhds hz) |>.insert z).subset
    exact fun y hy ↦ (em (y = z)).elim (fun he ↦ .inl he)
      fun hn ↦ .inr ⟨hy.1, fun ho ↦ ho ⟨hy.2, fun he ↦ hn (toBase.injective he)⟩⟩
  rintro ⟨h, hf⟩ W hw
  obtain ⟨U, hu, hz, E, he, -, hs⟩ := IdealRefinement.mem_nhds_iff.mp hw
  apply (((h U (hu.mem_nhds hz)).preimage toBase.injective.injOn).union (hf E he)).subset
  intro y hy
  by_cases hm : toBase y ∈ E
  · exact .inr ⟨hy.1, hm⟩
  exact .inl ⟨mem_image_of_mem _ hy.1, fun hn ↦ hy.2 (hs ⟨hn, hm⟩)⟩

omit [TopologicalSpace X] in
private theorem restore {s t : ℕ → Set X} {A : Set X}
    (h : ∀ n, t n ⊆ s n) (he : ∀ n, (s n \ t n).Finite) (hc : Captures t A k) :
    Captures s A k := by
  have hf (n) (hn : (t n \ A).Finite) : (s n \ A).Finite :=
    ((he n).union hn).subset fun x hx ↦ (em (x ∈ t n)).elim (fun ht ↦ .inr ⟨ht, hx.2⟩)
      fun ht ↦ .inl ⟨hx.1, ht⟩
  cases k <;> simp only [Captures] at hc ⊢
  · exact fun i ↦ hf i (hc i)
  · exact hc.mono fun i ↦ hf i
  · exact fun i ↦ (hc i).mono (inter_subset_inter (h i) Subset.rfl)
  · apply hc.mono
    intro i hi
    exact hi.mono (inter_subset_inter (h i) Subset.rfl)
  · apply hc.mono
    intro i hi
    exact hi.mono (inter_subset_inter (h i) Subset.rfl)

/-- An ideal locally generated on countable traces by fewer than 𝔟
sets preserves every α-property. -/
theorem preserve {J : Order.Ideal (Set Z)} (h : Space k Z)
    (hj : ∀ D : Set Z, D.Countable → ∃ (I : Type) (B : I → Set Z),
      #I < boundingNumber ∧ (∀ i, B i ∈ J) ∧ ∀ E ∈ J, ∃ F : Set I, F.Finite ∧
        D ∩ E ⊆ ⋃ i ∈ F, B i) :
    Space k (IdealRefinement J) := by
  constructor
  intro z s hs hd
  have hc := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨I, B, hi, hb, hcover⟩ := hj _ (hc.image toBase)
  obtain ⟨U, hu, hf, hB⟩ := WideDiscrete.thin (fun n ↦ (hs n).1)
    (fun i ↦ (toBase ⁻¹' B i)ᶜ) (fun i n ↦ by
      simpa only [sdiff_compl] using (converges_iff.mp (hs n).2.2).2 _ (hb i)) hi
  let t (n) := s n ∩ U
  have hm (n) : t n ⊆ s n := inter_subset_left
  have he (n) : (s n \ t n).Finite :=
    (hf n).subset fun _ hw ↦ ⟨hw.1, fun hw' ↦ hw.2 ⟨hw.1, hw'⟩⟩
  have ht (n) : Converges z (t n) :=
    fun V hv ↦ ((hs n).2.2 V hv).subset (sdiff_subset_sdiff (hm n) Subset.rfl)
  obtain ⟨A, ha, -, hi', ha', hh⟩ := h.out (toBase z) (fun n ↦ toBase '' t n)
    (fun n ↦ ⟨((hs n).1.mono (hm n)).image _,
      Set.Infinite.image toBase.injective.injOn
        (fun hn ↦ (hs n).2.1 (.of_sdiff (he n) hn)), (ht n).map continuous_toBase⟩)
    (fun hk i j hij ↦ disjoint_image_of_injective toBase.injective
      ((hd hk hij).mono (hm _) (hm _)))
  rw [← image_iUnion] at ha
  let R := toBase (J := J) ⁻¹' A
  have hr : toBase '' R = A := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  have hs' : R ⊆ ⋃ i, t i := (image_subset_image_iff toBase.injective).mp (hr ▸ ha)
  have hru : R ⊆ U := hs'.trans (iUnion_subset fun _ ↦ inter_subset_right)
  refine ⟨R, hru.trans hu, hc.mono (hru.trans hu), .of_image toBase (hr ▸ hi'),
    converges_iff.mpr ⟨hr ▸ ha', ?_⟩, restore hm he (captures_image toBase.injective (hr ▸ hh))⟩
  intro E he
  obtain ⟨F, hF, hsub⟩ := hcover E he
  apply (hF.biUnion (t := fun i ↦ U ∩ toBase ⁻¹' B i) fun i _ ↦ by
    simpa only [sdiff_compl] using hB i).subset
  intro y hy
  obtain ⟨i, hi, hb⟩ := mem_iUnion₂.mp
    (hsub ⟨mem_image_of_mem _ (hu (hru hy.1)), hy.2⟩)
  exact mem_iUnion₂.mpr ⟨i, hi, hru hy.1, hb⟩

/-- If a cylinder embeds before refinement, and every ideal member
meets its image at only finitely many heights, the refined α-property
is inherited by the base of that cylinder. -/
theorem reflect {J : Order.Ideal (Set Z)} {f : X × Y → Z} (hf : IsEmbedding f)
    (hy : HasNontrivialConvergentSequence Y) (hj : ∀ E ∈ J, (Prod.snd '' (f ⁻¹' E)).Finite)
    (h : Space k (IdealRefinement J)) : Space k X := by
  obtain ⟨v, y, hv, ht⟩ := hy
  constructor
  intro x s hs hd
  obtain ⟨c, hc⟩ := countable_iff_exists_injOn.mp (countable_iUnion fun n ↦ (hs n).1)
  let ℓ (a : X) := v (c a)
  let pair (a : X) := (a, ℓ a)
  let g (a : X) := (toBase (J := J)).symm (f (pair a))
  let z := (toBase (J := J)).symm (f (x, y))
  have hg : Injective g := fun _ _ e ↦
    congrArg Prod.fst (hf.injective ((toBase (J := J)).symm.injective e))
  have hi (n) : InjOn ℓ (s n) :=
    fun _ ha _ hb he ↦ hc (subset_iUnion s n ha) (subset_iUnion s n hb) (hv he)
  have conv (n) : Converges (x, y) (pair '' s n) := by
    intro W hw
    obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hw
    have he : {a ∈ s n | ℓ a ∉ V}.Finite := by
      have hf : (v ⁻¹' V)ᶜ.Finite := mem_cofinite.mp (by
        rw [Nat.cofinite_eq_atTop]
        exact ht hv)
      exact hf.of_injOn (f := c) (fun _ ha ↦ ha.2)
        (hc.mono ((sep_subset _ _).trans (subset_iUnion s n)))
    apply ((((hs n).2.2 _ hu).union he).image pair).subset
    rintro _ ⟨⟨a, ha, rfl⟩, hw⟩
    refine ⟨a, ?_, rfl⟩
    by_cases ha' : a ∈ U
    · exact .inr ⟨ha, fun hv ↦ hw (hsub ⟨ha', hv⟩)⟩
    exact .inl ⟨ha, ha'⟩
  have input (n) : Converges z (g '' s n) := by
    refine converges_iff.mpr ⟨?_, fun E he ↦ ?_⟩
    · rw [image_image]
      change Converges (f (x, y)) ((fun a ↦ f (pair a)) '' s n)
      rw [← image_image]
      exact (conv n).map hf.continuous
    have hm : {a ∈ s n | f (pair a) ∈ E}.Finite :=
      Set.Finite.of_injOn (f := ℓ) (t := Prod.snd '' (f ⁻¹' E))
        (fun a ha ↦ ⟨pair a, ha.2, rfl⟩) ((hi n).mono (sep_subset _ _)) (hj _ he)
    apply (hm.image g).subset
    rintro _ ⟨⟨a, ha, rfl⟩, hm⟩
    exact ⟨a, ⟨ha, hm⟩, rfl⟩
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out z (fun n ↦ g '' s n)
    (fun n ↦ ⟨(hs n).1.image _, (hs n).2.1.image hg.injOn, input n⟩)
    (fun h i j hij ↦ disjoint_image_of_injective hg (hd h hij))
  rw [← image_iUnion] at ha
  have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  refine ⟨g ⁻¹' A, (image_subset_image_iff hg).mp (by rwa [he]), hc.preimage hg,
    .of_image g (by rwa [he]), ?_, captures_image hg (by rwa [he])⟩
  have ht' : Converges (f (x, y)) (toBase '' A) := (converges_iff.mp ht).1
  have hx := (ht'.trace hf).map continuous_fst
  intro U hu
  exact (hx U hu).subset fun a ha ↦ ⟨⟨pair a, ⟨g a, ha.1, rfl⟩, rfl⟩, ha.2⟩

end TopologyByExample.Alpha.Refinement
