/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CompactnessVariants

/-!
# A hereditarily paracompact pseudocompact fan

Take one ray per real number. Each ray consists of alternating vertices and
edges. A vertex has to take its two incident edges into every neighbourhood.
The open singleton edges force every real-valued continuous map to be constant
along a ray by specialization. All rays tend to a common point, so the entire
map is constant.

Every neighbourhood of the common point contains all rays beyond a uniform
finite cutoff. After covering it, the principal neighbourhoods needed elsewhere
are locally finite, even on arbitrary subspaces. Each level of vertices is
uncountable and has no accumulation point anywhere in the space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.ZigzagFan

open FrontierMined

private inductive X
  | tip
  | vertex (a : ℝ) (n : ℕ)
  | edge (a : ℝ) (n : ℕ)

open X

private def star : X → Set X
  | tip => {tip}
  | edge a n => {edge a n}
  | vertex a n => {vertex a n, edge a n, edge a (n + 1)}

private def tail (k : ℕ) : Set X :=
  {x | match x with
    | tip => True
    | edge _ n | vertex _ n => k ≤ n}

private theorem self (x : X) : x ∈ star x := by cases x <;> simp [star]

private theorem tail_mono {n m : ℕ} (h : n ≤ m) : tail m ⊆ tail n := by
  rintro (_|⟨a,k⟩|⟨a,k⟩)
  · exact fun _ ↦ trivial
  · exact fun hk ↦ h.trans hk
  · exact fun hk ↦ h.trans hk

private instance : TopologicalSpace X where
  IsOpen U := (∀ x ∈ U, star x ⊆ U) ∧ (tip ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun x hx ↦ subset_inter (hu.1 x hx.1) (hv.1 x hx.2), fun h ↦ ?_⟩
    obtain ⟨n,hn⟩ := hu.2 h.1
    obtain ⟨m,hm⟩ := hv.2 h.2
    exact ⟨max n m,subset_inter ((tail_mono (le_max_left n m)).trans hn)
      ((tail_mono (le_max_right n m)).trans hm)⟩
  isOpen_sUnion F hF := by
    constructor
    · rintro x ⟨s,hs,hx⟩
      exact ((hF s hs).1 x hx).trans (subset_sUnion_of_mem hs)
    · rintro ⟨s,hs,hx⟩
      obtain ⟨n,hn⟩ := (hF s hs).2 hx
      exact ⟨n,hn.trans (subset_sUnion_of_mem hs)⟩

private theorem star_open (x : X) (hx : x ≠ tip) : IsOpen (star x) := by
  constructor
  · intro y hy
    cases x with
    | tip => contradiction
    | edge a n => simp only [star,mem_singleton_iff] at hy; rw [hy]
    | vertex a n =>
      simp only [star,mem_insert_iff,mem_singleton_iff] at hy
      rcases hy with rfl|rfl|rfl <;> simp [star]
  · intro h
    cases x <;> simp_all [star]

private theorem tail_open (n : ℕ) : IsOpen (tail n) := by
  refine ⟨?_,fun _ ↦ ⟨n,Subset.rfl⟩⟩
  rintro (_|⟨a,m⟩|⟨a,m⟩) hx
  · exact singleton_subset_iff.mpr hx
  · simp only [tail,mem_ofPred_eq] at hx
    simp [star, insert_subset_iff,tail,hx,hx.trans (Nat.le_succ m)]
  · exact singleton_subset_iff.mpr hx

private theorem reaches_tail {x y : X} {n : ℕ} (h : y ∈ star x) (hy : y ∈ tail (n + 1)) :
    x ∈ tail n := by
  cases x with
  | tip => trivial
  | edge a m => exact tail_mono (Nat.le_succ n) (show edge a m ∈ tail (n+1) from
      (show y = edge a m from h) ▸ hy)
  | vertex a m =>
    simp only [star,mem_insert_iff,mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl <;> simp only [tail,mem_ofPred_eq] at * <;> omega

private theorem neighbours (x : X) : {y | (star y ∩ star x).Nonempty}.Finite := by
  have hf (z : X) : {y | z ∈ star y}.Finite := by
    cases z with
    | tip =>
      apply (finite_singleton tip).subset
      intro y
      cases y <;> simp [star]
    | vertex a n =>
      apply (finite_singleton (vertex a n)).subset
      intro y
      cases y <;> simp [star]
      grind
    | edge a n =>
      apply (show ({edge a n, vertex a n, vertex a (n-1)} : Set X).Finite by simp).subset
      intro y
      cases y <;> simp [star] <;> grind
  have hs : (star x).Finite := by cases x <;> simp [star]
  apply (hs.biUnion fun z _ ↦ hf z).subset
  rintro y ⟨z,hy,hx⟩
  exact mem_iUnion₂.mpr ⟨z,hx,hy⟩

private instance : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun ι U ho hcov ↦ ?_⟩⟩
  choose a ha using fun x : S ↦ mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hcov]; trivial)
  let A := {x : S | x.val = tip}
  have hf : A.Finite := (finite_singleton tip).preimage Subtype.val_injective.injOn
  let W := ⋃ x ∈ A, U (a x)
  let B (x : S) : Set S := Subtype.val ⁻¹' star x.val
  have hb (x : S) : B x ⊆ U (a x) := by
    obtain ⟨V,hv,he⟩ := isOpen_induced_iff.mp (ho (a x))
    have hx := ha x
    rw [← he] at hx ⊢
    exact preimage_mono (hv.1 x hx)
  let V (x : S) := if x ∈ A then U (a x) else if x ∈ W then ∅ else B x
  refine ⟨S,V,?_,?_,?_,?_⟩
  · intro x
    unfold V
    split_ifs with hx
    · exact ho _
    · exact isOpen_empty
    · exact (star_open x hx).preimage continuous_subtypeVal
  · apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ W
    · obtain ⟨y,hy,h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨y,by simpa [V,hy] using h⟩
    exact mem_iUnion.mpr ⟨x,by
      have hn : x ∉ A := fun hx ↦ h (mem_iUnion₂.mpr ⟨x,hx,ha x⟩)
      simpa [V,h,hn,B] using self x.val⟩
  · intro x
    by_cases hx : x ∈ A
    · obtain ⟨D,hd,he⟩ := isOpen_induced_iff.mp (ho (a x))
      have h := ha x
      rw [← he] at h
      obtain ⟨n,hn⟩ := hd.2 (show tip ∈ D by rw [← show x.val = tip from hx]; exact h)
      refine ⟨Subtype.val ⁻¹' tail (n+1), ((tail_open _).preimage continuous_subtypeVal).mem_nhds
        (by change x.val ∈ tail (n+1); rw [show x.val = tip from hx]; trivial),hf.subset ?_⟩
      rintro y ⟨z,hz,ht⟩
      by_contra hy
      by_cases hw : y ∈ W
      · simp [V,hy,hw] at hz
      rw [show V y = B y by simp [V,hy,hw]] at hz
      exact hw (mem_iUnion₂.mpr ⟨x,hx,by rw [← he]; exact hn (reaches_tail hz ht)⟩)
    · have hfin := (neighbours x.val).preimage
        (show InjOn (Subtype.val : S → X) _ from Subtype.val_injective.injOn)
      refine ⟨B x,((star_open x hx).preimage continuous_subtypeVal).mem_nhds (self x.val),
        (hf.union hfin).subset ?_⟩
      rintro y ⟨z,hz,hz'⟩
      by_cases hy : y ∈ A
      · exact Or.inl hy
      by_cases hw : y ∈ W
      · simp [V,hy,hw] at hz
      rw [show V y = B y by simp [V,hy,hw]] at hz
      exact Or.inr ⟨z,hz,hz'⟩
  · intro x
    refine ⟨a x,?_⟩
    unfold V
    split_ifs <;> simp [hb]

private theorem constant (f : C(X, ℝ)) (x : X) : f x = f tip := by
  have he (p q : X) (h : q ∈ star p) : f p = f q := by
    by_contra hn
    have ho := (isClosed_singleton (x := f q)).isOpen_compl.preimage f.continuous
    exact ho.1 p hn h rfl
  have hv (a : ℝ) (n : ℕ) : f (vertex a n) = f (vertex a 0) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [he (vertex a (n+1)) (edge a (n+1)) (by simp [star]),
        ← he (vertex a n) (edge a (n+1)) (by simp [star]),ih]
  have hr (a : ℝ) : f (vertex a 0) = f tip := by
    by_contra hn
    have ho := (isClosed_singleton (x := f (vertex a 0))).isOpen_compl.preimage f.continuous
    obtain ⟨n,h⟩ := ho.2 (Ne.symm hn)
    exact h (show vertex a n ∈ tail n from Nat.le_refl n) (hv a n)
  cases x with
  | tip => rfl
  | vertex a n => exact (hv a n).trans (hr a)
  | edge a n => exact (he (vertex a n) _ (by simp [star])).symm.trans ((hv a n).trans (hr a))

private instance : PseudocompactSpace X where
  bddAbove_and_bddBelow_range f := by
    have h : range f ⊆ {f tip} := by rintro _ ⟨x,rfl⟩; exact constant f x
    exact ⟨(bddAbove_singleton).mono h,(bddBelow_singleton).mono h⟩

private def row (n : ℕ) := range (fun a : ℝ ↦ vertex a n)

private theorem inj (n : ℕ) : Function.Injective (fun a : ℝ ↦ vertex a n) := by
  intro a b h
  exact (vertex.inj h).1

private theorem no_acc (n : ℕ) (x : X) : ¬ AccPt x (𝓟 (row n)) := by
  intro h
  by_cases hx : x = tip
  · subst x
    obtain ⟨y,⟨hy,⟨a,rfl⟩⟩,-⟩ := accPt_iff_nhds.mp h _
      ((tail_open (n + 1)).mem_nhds (show tip ∈ tail _ from trivial))
    exact Nat.not_succ_le_self _ hy
  obtain ⟨y,⟨hy,⟨a,rfl⟩⟩,hne⟩ := accPt_iff_nhds.mp h _
    ((star_open x hx).mem_nhds (self x))
  cases x <;> simp_all [star]

private theorem not_limit :
    ¬ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x,hx⟩ := h (row 0) (infinite_range_of_injective (inj 0))
  exact no_acc 0 x hx

private theorem not_seq : ¬ SeqCompactSpace X := by
  intro h
  obtain ⟨x,_,hx⟩ := isSeqCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ (row 0)) (infinite_range_of_injective (inj 0))
  exact no_acc 0 x hx

private theorem not_weak : ¬ WeaklyLocallyCompactSpace X := by
  intro h
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds tip
  obtain ⟨U,hu,ho,hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨n,h⟩ := ho.2 hx
  have hsub : row n ⊆ K := by
    rintro _ ⟨a,rfl⟩
    exact hu (h (show vertex a n ∈ tail n from Nat.le_refl n))
  obtain ⟨x,_,hx⟩ := hk.isCountablyCompact.exists_accPt_of_infinite hsub
    (infinite_range_of_injective (inj n))
  exact no_acc n x hx

private theorem not_lindelof : ¬ LindelofSpace X := by
  intro h
  let U (a : ℝ) := tail 1 ∪ star (vertex a 0)
  have ho (a : ℝ) : IsOpen (U a) := (tail_open _).union (star_open _ (by simp))
  have hc : (univ : Set X) ⊆ ⋃ a, U a := by
    intro x _
    cases x with
    | tip => exact mem_iUnion.mpr ⟨0,Or.inl trivial⟩
    | vertex a n =>
      exact mem_iUnion.mpr ⟨a,by cases n <;> simp [U,tail,star]⟩
    | edge a n =>
      exact mem_iUnion.mpr ⟨a,by cases n <;> simp [U,tail,star]⟩
  obtain ⟨S,hs,hs'⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  apply not_countable_univ (α := ℝ)
  apply hs.mono
  intro a _
  obtain ⟨b,hb,h⟩ := mem_iUnion₂.mp (hs' (mem_univ (vertex a 0)))
  have he : a = b := by simpa [U,tail,star] using h
  exact he.symm ▸ hb

/-- TBE-OP-8383. The fan has an uncountable closed discrete first row. -/
public theorem op8383 : Curated100Frontier8383 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-8533. Even countable compactness fails. -/
public theorem op8533 : Curated100Frontier8533 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9127. No neighbourhood of the tip is compact. -/
public theorem op9127 : Curated100Frontier9127 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun h ↦ not_weak h.2⟩

/-- TBE-OP-9694. A countable union of compacta would be Lindelöf. -/
public theorem op9694 : Curated100Frontier9694 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-9862. Every neighbourhood of the tip contains a full row. -/
public theorem op9862 : Curated100Frontier9862 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-9863. The first row forces an uncountable subcover. -/
public theorem op9863 : Curated100Frontier9863 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10096. Compact closure would give a compact neighbourhood. -/
public theorem op10096 : Curated100Frontier10096 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_weak inferInstance⟩

/-- TBE-OP-10327. The first row has no accumulation point. -/
public theorem op10327 : Curated100Frontier10327 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_limit⟩

end TopologyByExample.OpenProblems.Solutions.ZigzagFan
