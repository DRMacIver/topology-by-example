/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Constructions

/-!
# Symmetric products

Basic facts on the symmetric product `Sym n X`, the space of nonempty subsets of `X` with at most
`n` points. For `0 < n` it is the continuous image of `Xⁿ` under `tuple`. The set of images of the
points of `A` under a map which depends on a parameter depends continuously on `A` and on the
parameter (`continuous_images`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {n : ℕ} {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The points of an element of the symmetric product. -/
@[expose] public def pts (A : SymmetricProductSpace X n) : Set X := A.val.val

public theorem pts_injective : Function.Injective (pts (X := X) (n := n)) := fun _ _ h ↦
  Subtype.ext (Subtype.ext h)

public theorem pts_finite (A : SymmetricProductSpace X n) : (pts A).Finite := A.property.1

public theorem pts_ncard (A : SymmetricProductSpace X n) : (pts A).ncard ≤ n := A.property.2

public theorem pts_nonempty (A : SymmetricProductSpace X n) : (pts A).Nonempty := A.val.property.2

/-- The element of the symmetric product with given points. -/
@[expose] public def ofSet [T1Space X] (s : Set X) (hs : s.Finite) (hn : s.Nonempty)
    (hc : s.ncard ≤ n) : SymmetricProductSpace X n := ⟨⟨s, hs.isClosed, hn⟩, hs, hc⟩

@[simp] public theorem pts_ofSet [T1Space X] (s : Set X) (hs : s.Finite) (hn : s.Nonempty)
    (hc : s.ncard ≤ n) : pts (ofSet s hs hn hc) = s := rfl

public theorem isOpen_subset {U : Set X} (hU : IsOpen U) :
    IsOpen {A : SymmetricProductSpace X n | pts A ⊆ U} := by
  have h : IsOpen {F : VietorisHyperspace X | F.val ⊆ U} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨U, hU, rfl⟩)
  exact h.preimage continuous_subtypeVal

public theorem isOpen_meets {U : Set X} (hU : IsOpen U) :
    IsOpen {A : SymmetricProductSpace X n | (pts A ∩ U).Nonempty} := by
  have h : IsOpen {F : VietorisHyperspace X | (F.val ∩ U).Nonempty} :=
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨U, hU, rfl⟩)
  exact h.preimage continuous_subtypeVal

public theorem isClosed_subset {C : Set X} (hC : IsClosed C) :
    IsClosed {A : SymmetricProductSpace X n | pts A ⊆ C} := by
  rw [← isOpen_compl_iff]
  convert isOpen_meets (n := n) hC.isOpen_compl using 1
  ext A
  rw [mem_compl_iff, mem_ofPred_eq, not_subset]
  rfl

/-- Continuity of a map into a symmetric product. -/
public theorem continuous_of {f : Z → SymmetricProductSpace X n}
    (h1 : ∀ U, IsOpen U → IsOpen {z | pts (f z) ⊆ U})
    (h2 : ∀ U, IsOpen U → IsOpen {z | (pts (f z) ∩ U).Nonempty}) : Continuous f := by
  refine Continuous.subtype_mk (continuous_generateFrom_iff.2 ?_) _
  rintro s (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · exact h1 U hU
  · exact h2 U hU

/-- The images of the points of a set under a map with a parameter. -/
@[expose] public def images [T1Space Y] (A : SymmetricProductSpace X n) (k : X → Y) :
    SymmetricProductSpace Y n :=
  ofSet (k '' pts A) ((pts_finite A).image k) ((pts_nonempty A).image k)
    ((ncard_image_le (pts_finite A)).trans (pts_ncard A))

@[simp] public theorem pts_images [T1Space Y] (A : SymmetricProductSpace X n) (k : X → Y) :
    pts (images A k) = k '' pts A := rfl

/-- The images of the points of `A z` under `k z` depend continuously on `z`. -/
public theorem continuous_images [T1Space Y] {A : Z → SymmetricProductSpace X n} (hA : Continuous A)
    {k : Z → X → Y} (hk : ∀ z, ∀ a ∈ pts (A z), ContinuousAt (fun p : Z × X ↦ k p.1 p.2) (z, a)) :
    Continuous fun z ↦ images (A z) (k z) := by
  have key : ∀ U, IsOpen U → ∀ z, ∀ a ∈ pts (A z), k z a ∈ U →
      ∃ N, IsOpen N ∧ z ∈ N ∧ ∃ V, IsOpen V ∧ a ∈ V ∧ ∀ z' ∈ N, ∀ a' ∈ V, k z' a' ∈ U := by
    intro U hU z a ha hka
    obtain ⟨N, V, hN, hzN, hV, haV, h⟩ := mem_nhds_prod_iff'.1
      ((hk z a ha).preimage_mem_nhds (hU.mem_nhds hka))
    exact ⟨N, hN, hzN, V, hV, haV, fun z' hz' a' ha' ↦ h (mk_mem_prod hz' ha')⟩
  refine continuous_of (fun U hU ↦ isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
    (fun U hU ↦ isOpen_iff_mem_nhds.2 fun z hz ↦ ?_)
  · have h1 : ∀ a : pts (A z), k z a ∈ U := fun a ↦ hz ⟨a, a.property, rfl⟩
    choose N hN hzN V hV haV h using fun a : pts (A z) ↦ key U hU z a a.property (h1 a)
    have : Finite (pts (A z)) := (pts_finite (A z)).to_subtype
    filter_upwards [(isOpen_iInter_of_finite hN).mem_nhds (mem_iInter.2 hzN),
      ((isOpen_subset (isOpen_iUnion hV)).preimage hA).mem_nhds
        (show pts (A z) ⊆ ⋃ a, V a from fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, haV _⟩)] with z' h2 h3
    rintro _ ⟨a', ha', rfl⟩
    obtain ⟨a, ha⟩ := mem_iUnion.1 (h3 ha')
    exact h a z' (mem_iInter.1 h2 a) a' ha
  · obtain ⟨_, ⟨a, ha, rfl⟩, hU2⟩ := hz
    obtain ⟨N, hN, hzN, V, hV, haV, h⟩ := key U hU z a ha hU2
    filter_upwards [hN.mem_nhds hzN, ((isOpen_meets hV).preimage hA).mem_nhds ⟨a, ha, haV⟩]
      with z' h2 h3
    obtain ⟨a', ha', haV'⟩ := h3
    exact ⟨_, ⟨a', ha', rfl⟩, h z' h2 a' haV'⟩

public theorem continuous_map [T1Space Y] {k : X → Y} (hk : Continuous k) :
    Continuous fun A : SymmetricProductSpace X n ↦ images A k :=
  continuous_images (A := id) continuous_id (k := fun _ ↦ k)
    fun _ _ _ ↦ (hk.comp continuous_snd).continuousAt

/-- Homeomorphic spaces have homeomorphic symmetric products. -/
@[expose] public def congr [T1Space X] [T1Space Y] (e : X ≃ₜ Y) :
    SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n where
  toFun A := images A e
  invFun A := images A e.symm
  left_inv A := pts_injective (by simp [image_image])
  right_inv A := pts_injective (by simp [image_image])
  continuous_toFun := continuous_map e.continuous
  continuous_invFun := continuous_map e.symm.continuous

/-- Symmetric products of Hausdorff spaces are Hausdorff. -/
public instance [T2Space X] : T2Space (SymmetricProductSpace X n) := by
  have key : ∀ K L : SymmetricProductSpace X n, ¬ pts K ⊆ pts L →
      ∃ A B : Set (SymmetricProductSpace X n), IsOpen A ∧ IsOpen B ∧ K ∈ A ∧ L ∈ B ∧
        Disjoint A B := by
    intro K L h
    obtain ⟨x, hx, hxL⟩ := not_subset.1 h
    obtain ⟨U, V, hU, hV, hxU, hLV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (isCompact_singleton (x := x)) (pts_finite L).isCompact (disjoint_singleton_left.2 hxL)
    refine ⟨_, _, isOpen_meets hU, isOpen_subset hV, ⟨x, hx, hxU rfl⟩, hLV, ?_⟩
    refine disjoint_left.2 ?_
    rintro M ⟨z, hzM, hzU⟩ hMV
    exact disjoint_left.1 hd hzU (hMV hzM)
  refine ⟨fun K L hne ↦ ?_⟩
  by_cases h : pts K ⊆ pts L
  · have h' : ¬ pts L ⊆ pts K := fun h' ↦ hne (pts_injective (h.antisymm h'))
    obtain ⟨A, B, hA, hB, hLA, hKB, hd⟩ := key L K h'
    exact ⟨B, A, hB, hA, hKB, hLA, hd.symm⟩
  · exact key K L h

/-- The set of the entries of an `n`-tuple. -/
@[expose] public def tuple [T1Space X] [NeZero n] (x : Fin n → X) : SymmetricProductSpace X n :=
  ofSet (range x) (finite_range x) (range_nonempty x)
    ((ncard_le_ncard (image_univ ▸ subset_rfl) (toFinite _)).trans
      ((ncard_image_le (f := x) finite_univ).trans (by simp)))

@[simp] public theorem pts_tuple [T1Space X] [NeZero n] (x : Fin n → X) :
    pts (tuple x) = range x := rfl

public theorem continuous_tuple [T1Space X] [NeZero n] : Continuous (tuple (X := X) (n := n)) := by
  refine continuous_of (fun U hU ↦ ?_) fun U hU ↦ ?_
  · simp only [pts_tuple, range_subset_iff, ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ hU.preimage (continuous_apply i)
  · have h1 : {x : Fin n → X | (pts (tuple x) ∩ U).Nonempty} = ⋃ i, (fun x ↦ x i) ⁻¹' U := by
      ext x
      simp only [pts_tuple, mem_ofPred_eq, mem_iUnion, mem_preimage]
      constructor
      · rintro ⟨_, ⟨i, rfl⟩, h⟩
        exact ⟨i, h⟩
      · rintro ⟨i, h⟩
        exact ⟨x i, ⟨i, rfl⟩, h⟩
    rw [h1]
    exact isOpen_iUnion fun i ↦ hU.preimage (continuous_apply i)

omit [TopologicalSpace X] in
/-- A nonempty set with at most `n` points is the set of entries of an `n`-tuple. -/
public theorem exists_range_eq {s : Set X} (hs : s.Finite) (hne : s.Nonempty)
    (hc : s.ncard ≤ n) : ∃ x : Fin n → X, range x = s := by
  have : Finite s := hs.to_subtype
  have : Nonempty s := hne.to_subtype
  have h1 : Nat.card s ≤ n := hc
  obtain ⟨g, hg⟩ : ∃ g : Fin n → s, Function.Surjective g := by
    have e := Finite.equivFin s
    refine ⟨fun i ↦ if h : i.val < Nat.card s then e.symm ⟨i, h⟩ else Classical.arbitrary s,
      fun x ↦ ⟨⟨e x, (e x).isLt.trans_le h1⟩, ?_⟩⟩
    simp only [(e x).isLt, ↓reduceDIte, Fin.eta]
    exact e.symm_apply_apply x
  exact ⟨fun i ↦ g i, by rw [← Function.comp_def, range_comp, hg.range_eq, image_univ,
    Subtype.range_coe]⟩

public theorem surjective_tuple [T1Space X] [NeZero n] :
    Function.Surjective (tuple (X := X) (n := n)) := by
  intro A
  obtain ⟨x, hx⟩ := exists_range_eq (pts_finite A) (pts_nonempty A) (pts_ncard A)
  exact ⟨x, pts_injective hx⟩

public instance [CompactSpace X] [T1Space X] [NeZero n] :
    CompactSpace (SymmetricProductSpace X n) := surjective_tuple.compactSpace continuous_tuple

/-- The sets in the union of given neighbourhoods of the points of `A` which meet all these
neighbourhoods form a neighbourhood basis of `A`. -/
public theorem exists_nhds_family {A : SymmetricProductSpace X n}
    {W : Set (SymmetricProductSpace X n)} (hW : W ∈ 𝓝 A) :
    ∃ U : X → Set X, (∀ a ∈ pts A, U a ∈ 𝓝 a) ∧ ∀ B : SymmetricProductSpace X n,
      pts B ⊆ ⋃ a ∈ pts A, U a → (∀ a ∈ pts A, (pts B ∩ U a).Nonempty) → B ∈ W := by
  obtain ⟨W', hW'W, ⟨O, hO, rfl⟩, hAO⟩ := mem_nhds_iff.1 hW
  suffices h : ∃ U : X → Set X, (∀ a ∈ pts A, U a ∈ 𝓝 a) ∧ ∀ B : SymmetricProductSpace X n,
      pts B ⊆ ⋃ a ∈ pts A, U a → (∀ a ∈ pts A, (pts B ∩ U a).Nonempty) → B.val ∈ O by
    obtain ⟨U, hU, h1⟩ := h
    exact ⟨U, hU, fun B h2 h3 ↦ hW'W (h1 B h2 h3)⟩
  change A.val ∈ O at hAO
  clear hW'W
  induction hO with
  | basic s hs =>
    rcases hs with ⟨V, hV, rfl⟩ | ⟨V, hV, rfl⟩
    · exact ⟨fun _ ↦ V, fun a ha ↦ hV.mem_nhds (hAO ha), fun B hB _ x hx ↦ by
        obtain ⟨a, -, h2⟩ := mem_iUnion₂.1 (hB hx)
        exact h2⟩
    · obtain ⟨a, ha, haV⟩ := hAO
      classical
      refine ⟨fun x ↦ if x = a then V else univ, fun x _ ↦ ?_, fun B _ hB ↦ ?_⟩
      · dsimp only
        split_ifs with h
        · exact h ▸ hV.mem_nhds haV
        · exact univ_mem
      · have h1 := hB a ha
        dsimp only at h1
        rwa [ite_eq_left rfl] at h1
  | univ => exact ⟨fun _ ↦ univ, fun _ _ ↦ univ_mem, fun _ _ _ ↦ mem_univ _⟩
  | inter s t _ _ hs ht =>
    obtain ⟨U₁, hU₁, h1⟩ := hs hAO.1
    obtain ⟨U₂, hU₂, h2⟩ := ht hAO.2
    refine ⟨fun a ↦ U₁ a ∩ U₂ a, fun a ha ↦ inter_mem (hU₁ a ha) (hU₂ a ha), fun B h3 h4 ↦
      ⟨h1 B ?_ fun a ha ↦ (h4 a ha).mono (inter_subset_inter_right _ inter_subset_left),
        h2 B ?_ fun a ha ↦ (h4 a ha).mono (inter_subset_inter_right _ inter_subset_right)⟩⟩
    · exact h3.trans (iUnion₂_mono fun a _ ↦ inter_subset_left)
    · exact h3.trans (iUnion₂_mono fun a _ ↦ inter_subset_right)
  | sUnion S _ ih =>
    obtain ⟨s, hs, hAs⟩ := hAO
    obtain ⟨U, hU, h1⟩ := ih s hs hAs
    exact ⟨U, hU, fun B h2 h3 ↦ ⟨s, hs, h1 B h2 h3⟩⟩

/-- The sets which lie in the union of finitely many open sets and meet all of them form an open
set. -/
public theorem isOpen_family {S : Set (Set X)} (hS : S.Finite) (hSo : ∀ V ∈ S, IsOpen V) :
    IsOpen {A : SymmetricProductSpace X n | pts A ⊆ ⋃₀ S ∧ ∀ V ∈ S, (pts A ∩ V).Nonempty} := by
  have h1 : {A : SymmetricProductSpace X n | pts A ⊆ ⋃₀ S ∧ ∀ V ∈ S, (pts A ∩ V).Nonempty} =
      {A | pts A ⊆ ⋃₀ S} ∩ ⋂ V ∈ S, {A | (pts A ∩ V).Nonempty} := by
    ext A
    simp
  rw [h1]
  exact (isOpen_subset (isOpen_sUnion hSo)).inter
    (hS.isOpen_biInter fun V hV ↦ isOpen_meets (hSo V hV))

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
