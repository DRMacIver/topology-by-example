/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0306.Christensen

/-!
# From σ-compact metrizable images to σ-compactness

For the cosmic-space implication of Okunev, *On analyticity in cosmic spaces*,
Theorem 1.5, we give a direct argument. Start with a continuous injection into a
metrizable space. A compact piece whose preimage cannot be covered by countably
many compacta gives a closed noncompact set, hence a countable cozero cover with
no finite subcover there. For each finite selection the joint metrizable image
supplies a smaller compact piece missing the selection. All coordinates chosen in
this countably branching construction form one metrizable image. A countable
compact cover of it can be defeated one member at a time along a branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.AnalyticHost

variable {X : Type} [TopologicalSpace X]

/-- Subsets covered by countably many compact subsets of the original space. -/
private def Small (s : Set X) : Prop := ∃ t, IsSigmaCompact t ∧ s ⊆ t

private theorem Small.mono {s t : Set X} (ht : Small t) (h : s ⊆ t) : Small s := by
  obtain ⟨u, hu, htu⟩ := ht
  exact ⟨u, hu, h.trans htu⟩

private theorem Small.union {s t : Set X} (hs : Small s) (ht : Small t) :
    Small (s ∪ t) := by
  obtain ⟨a, ⟨A, ha, rfl⟩, hsa⟩ := hs
  obtain ⟨b, ⟨B, hb, rfl⟩, htb⟩ := ht
  exact ⟨_, ⟨fun n ↦ A n ∪ B n, fun n ↦ (ha n).union (hb n), iUnion_union_distrib _ _⟩,
    union_subset_union hsa htb⟩

private theorem small_of_cover {I : Type} [Countable I] {s : Set X} (U : I → Set X)
    (hc : s ⊆ ⋃ i, U i) (hs : ∀ i, Small (U i)) : Small s := by
  choose V hv hsub using hs
  exact ⟨_, isSigmaCompact_iUnion V hv, hc.trans (iUnion_mono hsub)⟩

private theorem kernel (hl : ∀ s : Set X, IsLindelof s) {s : Set X} (hs : ¬ Small s) :
    ∃ K : Set X, IsClosed K ∧ ¬ IsCompact K ∧
      ∀ x ∈ K, ∀ U, IsOpen U → x ∈ U → ¬ Small (s ∩ U) := by
  let I := {U : Set X // IsOpen U ∧ Small (s ∩ U)}
  let W := ⋃ i : I, i.val
  have ho : IsOpen W := isOpen_iUnion fun i ↦ i.property.1
  refine ⟨Wᶜ, ho.isClosed_compl, fun hk ↦ hs ?_, ?_⟩
  · obtain ⟨J, hj, hc⟩ := isLindelof_iff_countable_subcover.mp (hl W) (fun i : I ↦ i.val)
      (fun i ↦ i.property.1) (Subset.rfl)
    have := hj.to_subtype
    have hw : Small (s ∩ W) := by
      refine small_of_cover (fun j : J ↦ s ∩ j.val.val) ?_ fun j ↦ j.val.property.2
      rintro x ⟨hx, hxw⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hc hxw)
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hx, hxi⟩
    have hk' : Small Wᶜ := ⟨_, hk.isSigmaCompact, Subset.rfl⟩
    refine (hw.union hk').mono fun x hx ↦ ?_
    exact or_iff_not_imp_right.mpr fun h ↦ ⟨hx, not_not.mp h⟩
  · intro x hx U hu hxu h
    exact hx (mem_iUnion.mpr ⟨⟨U, hu, h⟩, hxu⟩)

variable [T35Space X]

private theorem cover (hl : ∀ s : Set X, IsLindelof s) {s : Set X} (hs : ¬ Small s) :
    ∃ g : ℕ → C(X, ℝ), (∀ x, ∃ i, 1 / 2 < g i x) ∧
      ∀ F : Finset ℕ, ¬ Small (s ∩ {x | ∀ i ∈ F, g i x ≤ 1 / 2}) := by
  classical
  obtain ⟨K, hk, hnc, hlarge⟩ := kernel hl hs
  rw [isCompact_iff_finite_subcover] at hnc
  push Not at hnc
  obtain ⟨ι, U, ho, hc, hn⟩ := hnc
  have hne : K.Nonempty := by
    by_contra! h
    exact hn ∅ (by simp [h])
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨i₀, -⟩ := mem_iUnion.mp (hc hx₀)
  have aux (x : X) : ∃ i, x ∈ U i ∪ Kᶜ := by
    by_cases hx : x ∈ K
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
      exact ⟨i, Or.inl hi⟩
    · exact ⟨i₀, Or.inr hx⟩
  choose i hi using aux
  have bump (x : X) : ∃ f : C(X, ℝ), f x = 1 ∧ ∀ y ∈ K, y ∉ U (i x) → f y = 0 := by
    obtain ⟨f, hf, h₁, h₀⟩ := separator x ((ho (i x)).union hk.isOpen_compl).isClosed_compl
      (fun h ↦ h (hi x))
    exact ⟨⟨f, hf⟩, h₁, fun y hy hy' ↦ h₀ y fun h ↦ (h.resolve_left hy') hy⟩
  choose f hf hzero using bump
  let V := fun x ↦ {y | 1 / 2 < f x y}
  have hv : univ ⊆ ⋃ x, V x := fun x _ ↦ mem_iUnion.mpr
    ⟨x, show 1 / 2 < f x x by rw [hf]; norm_num⟩
  obtain ⟨D, hd, hdv⟩ := isLindelof_iff_countable_subcover.mp (hl univ) V
    (fun x ↦ isOpen_lt continuous_const (f x).continuous) hv
  obtain ⟨y, hy, -⟩ := mem_iUnion₂.mp (hdv (mem_univ x₀))
  obtain ⟨d, he⟩ := hd.exists_eq_range ⟨y, hy⟩
  refine ⟨f ∘ d, fun x ↦ ?_, fun F ↦ ?_⟩
  · obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hdv (mem_univ x))
    obtain ⟨j, rfl⟩ := show z ∈ range d from he ▸ hz
    exact ⟨j, hx⟩
  · obtain ⟨x, hx, hmiss⟩ := Set.not_subset.mp (hn (F.image (i ∘ d)))
    let W := ⋂ j ∈ F, {z | f (d j) z < 1 / 2}
    have hw : IsOpen W := isOpen_biInter_finset fun j _ ↦
      isOpen_lt (f (d j)).continuous continuous_const
    have hxw : x ∈ W := by
      refine mem_iInter₂.mpr fun j hj ↦ ?_
      have h : x ∉ U (i (d j)) :=
        fun h ↦ hmiss (mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hj, h⟩)
      change f (d j) x < 1 / 2
      rw [hzero _ _ hx h]
      norm_num
    refine fun h ↦ hlarge x hx W hw hxw (h.mono ?_)
    rintro z ⟨hz, hzw⟩
    exact ⟨hz, fun j hj ↦ le_of_lt (mem_iInter₂.mp hzw j hj)⟩

private abbrev M := ℕ → ℝ

private def nodes (r : X → M) : Set (Set M) :=
  {K | IsCompact K ∧ K ⊆ range r ∧ ¬ Small (r ⁻¹' K)}

variable {r : X → ℕ → ℝ}

omit [T35Space X] in
private theorem start (hr : Continuous r) (h : HasResolution X)
    (hn : ¬ SigmaCompactSpace X) : (nodes r).Nonempty := by
  obtain ⟨K, hk, he⟩ := sigma_image h hr
  by_contra hm
  have hs : Small (univ : Set X) := by
    refine small_of_cover (fun n ↦ r ⁻¹' K n) (fun x _ ↦ ?_) fun i ↦ ?_
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (show r x ∈ ⋃ i, K i from he.symm ▸ mem_range_self x)
      exact mem_iUnion.mpr ⟨i, hi⟩
    · by_contra h'
      exact hm ⟨K i, hk i, he ▸ subset_iUnion K i, h'⟩
  obtain ⟨t, ht, hs'⟩ := hs
  exact hn (isSigmaCompact_univ_iff.mp (eq_univ_of_univ_subset hs' ▸ ht))

/-- A compact part of a countable-coordinate metric image with large preimage
contains a smaller such part avoiding any prescribed finite selection of the cover. -/
private theorem children (hl : ∀ s : Set X, IsLindelof s) (hr : Continuous r)
    (hir : Injective r) (h : HasResolution X) (P : nodes r) :
    ∃ g : ℕ → C(X, ℝ), (∀ x, ∃ i, 1 / 2 < g i x) ∧
      ∀ F : Finset ℕ, ∃ Q : nodes r, Q.val ⊆ P.val ∧
        ∀ x, r x ∈ Q.val → ∀ i ∈ F, g i x ≤ 1 / 2 := by
  obtain ⟨g, hg, hmiss⟩ := cover hl P.property.2.2
  let v := fun x ↦ (r x, fun i ↦ g i x)
  have hv : Continuous v := hr.prodMk (continuous_pi fun i ↦ (g i).continuous)
  obtain ⟨K, hk, he⟩ := sigma_image h hv
  refine ⟨g, hg, fun F ↦ ?_⟩
  let Z := {z : M × M | z.1 ∈ P.val ∧ ∀ i : F, z.2 i ≤ 1 / 2}
  have hz : IsClosed Z := by
    unfold Z
    rw [ofPred_and, ofPred_forall]
    exact (P.property.1.isClosed.preimage continuous_fst).inter
      (isClosed_iInter fun i ↦ isClosed_le
        ((continuous_apply i.val).comp continuous_snd) continuous_const)
  let U := fun n ↦ Prod.fst '' (K n ∩ Z)
  have hex : ∃ n, ¬ Small (r ⁻¹' U n) := by
    by_contra! hall
    apply hmiss F
    refine small_of_cover (fun n ↦ r ⁻¹' U n) ?_ hall
    rintro x ⟨hx, hx'⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show v x ∈ ⋃ n, K n from he.symm ▸ mem_range_self x)
    exact mem_iUnion.mpr ⟨n, v x, ⟨hn, hx, fun i ↦ hx' i.val i.property⟩, rfl⟩
  obtain ⟨n, hn⟩ := hex
  have hsub : U n ⊆ P.val := by
    rintro _ ⟨z, ⟨-, hz'⟩, rfl⟩
    exact hz'.1
  refine ⟨⟨U n, ((hk n).inter_right hz).image continuous_fst,
    hsub.trans P.property.2.1, hn⟩, hsub, ?_⟩
  rintro x ⟨z, ⟨hzk, hzz⟩, hzx⟩ i hi
  obtain ⟨y, rfl⟩ := show z ∈ range v from he ▸ mem_iUnion.mpr ⟨n, hzk⟩
  have heq : y = x := hir hzx
  subst y
  exact hzz.2 ⟨i, hi⟩

/-- An injective countable family of real coordinates and the Lindelöf property
of every subset suffice to lift σ-compactness from the metric images. -/
public theorem sigma_of_resolution (hl : ∀ s : Set X, IsLindelof s)
    (hr : Continuous r) (hir : Injective r) (h : HasResolution X) : SigmaCompactSpace X := by
  classical
  by_contra hn
  obtain ⟨K₀, hk₀⟩ := start hr h hn
  choose g hg hstep using children hl hr hir h
  choose child hsub hmiss using hstep
  let node := fun s : List (Finset ℕ) ↦ s.foldr (fun F P ↦ child P F) ⟨K₀, hk₀⟩
  let f := fun (x : X) (t : List (Finset ℕ) × ℕ) ↦ g (node t.1) t.2 x
  have hf : Continuous f := continuous_pi fun t ↦ (g _ _).continuous
  obtain ⟨L, hL, he⟩ := sigma_image h hf
  have hex (n : ℕ) (s : List (Finset ℕ)) :
      ∃ F : Finset ℕ, ∀ x, f x ∈ L n → ∃ i ∈ F, 1 / 2 < g (node s) i x := by
    let U := fun i ↦ {v : List (Finset ℕ) × ℕ → ℝ | 1 / 2 < v (s, i)}
    have hc : L n ⊆ ⋃ i, U i := by
      intro v hv
      obtain ⟨x, rfl⟩ := show v ∈ range f from he ▸ mem_iUnion.mpr ⟨n, hv⟩
      obtain ⟨i, hi⟩ := hg (node s) x
      exact mem_iUnion.mpr ⟨i, hi⟩
    obtain ⟨F, hF⟩ := (hL n).elim_finite_subcover U
      (fun i ↦ isOpen_lt continuous_const (continuous_apply _)) hc
    refine ⟨F, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp (hF hx)
    exact ⟨i, hi, hv⟩
  choose F hF using hex
  let b := Nat.rec (motive := fun _ ↦ List (Finset ℕ)) [] fun n s ↦ F n s :: s
  let t := fun n ↦ (node (b n)).val
  have hc (n) : IsCompact (t n) := (node (b n)).property.1
  have hne (n) : (t n).Nonempty := by
    by_contra! hempty
    apply (node (b n)).property.2.2
    exact ⟨∅, isSigmaCompact_empty, by change r ⁻¹' t n ⊆ ∅; simp [hempty]⟩
  have ht (n) : t (n + 1) ⊆ t n := hsub (node (b n)) (F n (b n))
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    t ht hne (hc 0) fun n ↦ (hc n).isClosed
  obtain ⟨x, rfl⟩ := (node (b 0)).property.2.1 (mem_iInter.mp hz 0)
  obtain ⟨n, hn'⟩ := mem_iUnion.mp (show f x ∈ ⋃ n, L n from he.symm ▸ mem_range_self x)
  obtain ⟨i, hi, hlt⟩ := hF n (b n) x hn'
  exact hlt.not_ge (hmiss (node (b n)) (F n (b n)) x (mem_iInter.mp hz (n + 1)) i hi)

end TopologyByExample.OpenProblems.AnalyticHost
