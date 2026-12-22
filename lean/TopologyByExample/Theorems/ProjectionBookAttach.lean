/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle020
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.UrysohnsLemma

/-!
# Attachments admitting a retraction

The attaching map extends to the whole of the piece being attached. This gives a direct
covering dimension estimate by shrinking a cover twice, once on each side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval
noncomputable section
namespace TopologyByExample.IndependentProjection.Book

variable {X K Y Z : Type} [TopologicalSpace X] [TopologicalSpace K]
  [TopologicalSpace Y] [TopologicalSpace Z]

/-- Combine a retraction with a parametrisation that is one-to-one off its seam. -/
theorem finiteDimensional [FiniteDimensionalSpace X] [FiniteDimensionalSpace K]
    (i : X → Y) (r : Y → X) (j : K → Y) (D : Set K)
    (hi : Continuous i) (hr : Continuous r) (hj : Continuous j)
    (hri : Function.LeftInverse r i)
    (hopen : ∀ V : Set K, IsOpen V → IsOpen (j '' (V ∩ D)))
    (hinj : InjOn j D) (hcov : ∀ y, y ∈ range i ∨ y ∈ j '' D) :
    FiniteDimensionalSpace Y := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  obtain ⟨e, he⟩ := FiniteDimensionalSpace.out (X := K)
  refine ⟨d + 1 + e, ?_⟩
  intro m U ho hc
  obtain ⟨V, hVo, hVs, hVc, hVn⟩ := hd m (fun l ↦ i ⁻¹' U l)
    (fun l ↦ (ho l).preimage hi) (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨W, hWo, hWs, hWc, hWn⟩ := he m (fun l ↦ j ⁻¹' U l)
    (fun l ↦ (ho l).preimage hj) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun l ↦ (U l ∩ r ⁻¹' V l) ∪ j '' (W l ∩ D),
    fun l ↦ ((ho l).inter ((hVo l).preimage hr)).union (hopen _ (hWo l)),
    fun l ↦ union_subset inter_subset_left (image_subset_iff.mpr (fun _ h ↦ hWs l h.1)),
    eq_univ_of_forall (fun y ↦ ?_), fun y ↦ ?_⟩
  · rcases hcov y with ⟨x, rfl⟩ | ⟨k, hk, rfl⟩
    · obtain ⟨l, hl⟩ := mem_iUnion.mp (hVc.symm ▸ mem_univ x : x ∈ ⋃ l, V l)
      exact mem_iUnion.mpr ⟨l, Or.inl ⟨hVs l hl, show r (i x) ∈ V l by rwa [hri x]⟩⟩
    · obtain ⟨l, hl⟩ := mem_iUnion.mp (hWc.symm ▸ mem_univ k : k ∈ ⋃ l, W l)
      exact mem_iUnion.mpr ⟨l, Or.inr ⟨k, ⟨hl, hk⟩, rfl⟩⟩
  · let T := {l | y ∈ j '' (W l ∩ D)}
    have hT : T.ncard ≤ e + 1 := by
      by_cases h : y ∈ j '' D
      · obtain ⟨k, hk, rfl⟩ := h
        refine (ncard_le_ncard (t := {l | k ∈ W l}) ?_ (toFinite _)).trans (hWn k)
        rintro l ⟨k', ⟨hw, hk'⟩, h'⟩
        exact hinj hk' hk h' ▸ hw
      · have h0 : T = ∅ := eq_empty_of_forall_notMem fun l ⟨k, hh, heq⟩ ↦
          h ⟨k, hh.2, heq⟩
        simp [h0]
    refine (ncard_le_ncard (t := {l | r y ∈ V l} ∪ T) ?_ (toFinite _)).trans
      ((ncard_union_le _ _).trans ((Nat.add_le_add (hVn (r y)) hT).trans (by omega)))
    rintro l (h | h)
    · exact Or.inl h.2
    · exact Or.inr h

/-- The adjunction space for gluing the subset `A` via the restriction of `g`. -/
inductive Attach (g : C(K, X)) (A : Set K)
  | old (x : X)
  | more (k : ↥Aᶜ)

namespace Attach
variable (g : C(K, X)) (A : Set K)

/-- The map from the attaching piece. -/
def join (k : K) : Attach g A := by
  classical
  exact if h : k ∈ A then old (g k) else more ⟨k, h⟩

theorem seam {k : K} (hk : k ∈ A) : join g A k = old (g k) := by
  simp [join, hk]

theorem off {k : K} (hk : k ∉ A) : join g A k = more ⟨k, hk⟩ := by
  simp [join, hk]

/-- The quotient presentation by two pieces. -/
def q : X ⊕ K → Attach g A := Sum.elim old (join g A)

instance : TopologicalSpace (Attach g A) := .coinduced (q g A) inferInstance

theorem quotient : IsQuotientMap (q g A) := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (x | k)
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr k.val, off g A k.prop⟩

theorem continuous_old : Continuous (old : X → Attach g A) :=
  (quotient g A).continuous.comp continuous_inl

theorem continuous_join : Continuous (join g A) :=
  (quotient g A).continuous.comp continuous_inr

variable {g A}

/-- Check an assertion on each of the two pieces. -/
theorem cases {P : Attach g A → Prop} (f : ∀ x, P (old x)) (h : ∀ k, P (join g A k)) :
    ∀ y, P y := by
  rintro (x | k)
  · exact f x
  · rw [← off g A k.prop]
    exact h _

/-- Paste two functions, giving precedence to the old piece at the seam. -/
def paste (f : X → Z) (h : K → Z) : Attach g A → Z
  | old x => f x
  | more k => h k.val

omit [TopologicalSpace Z] in
theorem paste_join {f : X → Z} {h : K → Z} (he : ∀ k ∈ A, h k = f (g k)) (k : K) :
    paste f h (join g A k) = h k := by
  by_cases hk : k ∈ A
  · rw [seam g A hk, he k hk]
    rfl
  · rw [off g A hk]
    rfl

theorem continuous_iff {f : Attach g A → Z} :
    Continuous f ↔ Continuous (fun x ↦ f (old x)) ∧ Continuous (fun k ↦ f (join g A k)) :=
  (quotient g A).continuous_iff.trans continuous_sum_dom

theorem continuous_paste {f : X → Z} {h : K → Z} (he : ∀ k ∈ A, h k = f (g k))
    (hf : Continuous f) (hh : Continuous h) : Continuous (paste (g := g) (A := A) f h) := by
  exact continuous_iff.mpr ⟨hf, by simp only [paste_join he]; exact hh⟩

theorem continuous_family {F : I → Attach g A → Z}
    (hf : Continuous (fun p : I × X ↦ F p.1 (old p.2)))
    (hh : Continuous (fun p : I × K ↦ F p.1 (join g A p.2))) :
    Continuous (fun p : I × Attach g A ↦ F p.1 p.2) := by
  have ht (y : Attach g A) : Continuous (fun u ↦ F u y) := by
    apply cases _ _ y
    · exact fun x ↦ hf.comp (continuous_id.prodMk continuous_const)
    · exact fun k ↦ hh.comp (continuous_id.prodMk continuous_const)
  let G (y : Attach g A) : C(I, Z) := ⟨_, ht y⟩
  have hG : Continuous G := continuous_iff.mpr
    ⟨ContinuousMap.continuous_of_continuous_uncurry _ (hf.comp continuous_swap),
      ContinuousMap.continuous_of_continuous_uncurry _ (hh.comp continuous_swap)⟩
  exact (hG.comp continuous_snd).eval continuous_fst

variable (g A)

instance [CompactSpace K] [CompactSpace X] : CompactSpace (Attach g A) :=
  (quotient g A).surjective.compactSpace (quotient g A).continuous

theorem t2 [T2Space X] [T4Space K] (ha : IsClosed A) : T2Space (Attach g A) := by
  have separate (k : ↥Aᶜ) (y : Attach g A) (hne : more k ≠ y) :
      Disjoint (𝓝 (more k : Attach g A)) (𝓝 y) := by
    obtain ⟨B, hb, hsub, hk, hy⟩ : ∃ B : Set K, IsClosed B ∧ A ⊆ B ∧ k.val ∉ B ∧
        (∀ l, y = more l → l.val ∈ B) := by
      cases y with
      | old x => exact ⟨A, ha, Subset.rfl, k.prop, by simp⟩
      | more l =>
        refine ⟨insert l.val A, isClosed_singleton.union ha, subset_insert _ _, ?_, by simp⟩
        exact fun h ↦ h.elim (fun e ↦ hne (congrArg more (Subtype.ext e))) k.prop
    obtain ⟨f, hf, hf', -⟩ := exists_continuous_zero_one_of_isClosed hb isClosed_singleton
      (disjoint_singleton_right.mpr hk)
    let F := paste (g := g) (A := A) (fun _ ↦ (0 : ℝ)) f
    have hF : Continuous F := continuous_paste (fun _ h ↦ hf (hsub h)) continuous_const
      f.continuous
    have hFy : F y = 0 := by
      cases y with
      | old x => rfl
      | more l => exact hf (hy l rfl)
    refine (hF.tendsto _).disjoint (disjoint_nhds_nhds.mpr ?_) (hF.tendsto _)
    rw [hFy]
    exact (hf' (mem_singleton _)).trans_ne one_ne_zero
  rw [t2Space_iff_disjoint_nhds]
  rintro (x | k) (y | l) h
  · have hr : Continuous (paste (g := g) (A := A) id g) :=
      continuous_paste (fun _ _ ↦ rfl) continuous_id g.continuous
    exact (hr.tendsto _).disjoint
      (disjoint_nhds_nhds.mpr (show x ≠ y from fun e ↦ h (congrArg old e))) (hr.tendsto _)
  · exact (separate l _ h.symm).symm
  · exact separate k _ h
  · exact separate k _ h

instance [T2Space (Attach g A)] [CompactSpace K] [CompactSpace X]
    [SecondCountableTopology K] [SecondCountableTopology X] :
    SecondCountableTopology (Attach g A) :=
  secondCountable_of_compact_surjection (quotient g A).continuous (quotient g A).surjective

instance [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace K] :
    LocallyPathConnectedSpace (Attach g A) := by
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hu
  rw [(quotient g A).isOpen_preimage.symm]
  refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
  have h : JoinedIn U x (q g A a) := ha
  exact mem_of_superset (pathComponentIn_mem_nhds
    ((hu.preimage (quotient g A).continuous).mem_nhds h.target_mem))
    fun _ h' ↦ h.trans ((JoinedIn.map h' (quotient g A).continuous.continuousOn).mono
      (image_preimage_subset _ _))

theorem dim [FiniteDimensionalSpace X] [FiniteDimensionalSpace K] (ha : IsClosed A) :
    FiniteDimensionalSpace (Attach g A) := by
  have inj : InjOn (join g A) Aᶜ := by
    intro k hk l hl he
    rw [off g A hk, off g A hl] at he
    exact congrArg Subtype.val (more.inj he)
  refine finiteDimensional old (paste id g) (join g A) Aᶜ (continuous_old g A)
    (continuous_paste (fun _ _ ↦ rfl) continuous_id g.continuous)
    (continuous_join g A) (fun _ ↦ rfl) ?_ inj ?_
  · intro V hv
    rw [(quotient g A).isOpen_preimage.symm, isOpen_sum_iff]
    constructor
    · convert isOpen_empty using 1
      apply eq_empty_of_forall_notMem
      rintro x ⟨k, ⟨_, hk⟩, he⟩
      change join g A k = old x at he
      rw [off g A hk] at he
      contradiction
    · convert hv.inter ha.isOpen_compl using 1
      ext k
      change join g A k ∈ join g A '' (V ∩ Aᶜ) ↔ _
      refine ⟨?_, fun h ↦ mem_image_of_mem _ h⟩
      rintro ⟨l, hl, he⟩
      by_cases hk : k ∈ A
      · rw [seam g A hk, off g A hl.2] at he
        contradiction
      · exact inj hl.2 hk he ▸ hl
  · rintro (x | k)
    · exact Or.inl ⟨x, rfl⟩
    · exact Or.inr ⟨k.val, k.prop, off g A k.prop⟩

end Attach
end TopologyByExample.IndependentProjection.Book
