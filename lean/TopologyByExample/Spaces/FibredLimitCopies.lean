/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedLimitCopies
public import TopologyByExample.Spaces.LadderTreeCopies
public import TopologyByExample.Theorems.CountableErrors
import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Theorems.CoverGames

/-!
# Copies of a compact space with a fibre over each point of the interval

Attach to each point of the unit interval with countable deletions an uncountable set of isolated
points with a point at infinity. With one further point, whose neighbourhoods contain almost all
fibres, this is a compact semiregular space. Take countably many copies and a limit point along
the interval. The resulting σ-compact space is semiregular, coherent, well-filtered, strongly
Choquet, Rothberger and strategically k-Menger. It is not k-Rothberger.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- The unit interval, a fibre over each of its points, and a point at infinity. -/
inductive FibredLimit : Type
  /-- The point whose neighbourhoods contain almost all fibres. -/
  | infty : FibredLimit
  /-- A point of the interval. -/
  | base (y : I) : FibredLimit
  /-- The point at infinity of the fibre over `y`. -/
  | top (y : I) : FibredLimit
  /-- The isolated point with index `a` in the fibre over `y`. -/
  | leaf (y : I) (a : ℝ) : FibredLimit

namespace FibredLimit

/-- The points of the fibre over `y`. -/
def fibre (y : I) : Set FibredLimit := insert (base y) (insert (top y) (range (leaf y)))

@[simp] theorem infty_mem_fibre {y : I} : infty ∈ fibre y ↔ False := by simp [fibre]

@[simp] theorem base_mem_fibre {y z : I} : base z ∈ fibre y ↔ z = y := by simp [fibre]

@[simp] theorem top_mem_fibre {y z : I} : top z ∈ fibre y ↔ z = y := by simp [fibre]

@[simp] theorem leaf_mem_fibre {y z : I} {a : ℝ} : leaf z a ∈ fibre y ↔ z = y := by
  simp [fibre, eq_comm]

/-- A set is open if with a point `y` of the interval it contains almost all isolated points over
`y` and all fibres over a neighbourhood of `y` with countably many exceptions, and with a point at
infinity it contains the corresponding points or fibres with finitely many exceptions. -/
instance : TopologicalSpace FibredLimit where
  IsOpen W := (∀ y, base y ∈ W → (leaf y ⁻¹' W)ᶜ.Countable ∧
      ∃ V, IsOpen V ∧ y ∈ V ∧ ∃ C : Set I, C.Countable ∧ ∀ z ∈ V, z ∉ C → fibre z ⊆ W) ∧
    (∀ y, top y ∈ W → (leaf y ⁻¹' W)ᶜ.Finite) ∧ (infty ∈ W → {y | ¬fibre y ⊆ W}.Finite)
  isOpen_univ := ⟨fun _ _ ↦ ⟨by simp, univ, isOpen_univ, trivial, ∅, countable_empty,
    fun _ _ _ ↦ subset_univ _⟩, fun _ _ ↦ by simp, fun _ ↦ by simp⟩
  isOpen_inter U W hU hW := by
    refine ⟨fun y hy ↦ ?_, fun y hy ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := hU.1 y hy.1
      obtain ⟨hA', V', hV', hyV', C', hC', h'⟩ := hW.1 y hy.2
      refine ⟨?_, V ∩ V', hV.inter hV', ⟨hyV, hyV'⟩, C ∪ C', hC.union hC', fun z hz hzC ↦
        subset_inter (h z hz.1 fun h ↦ hzC (Or.inl h)) (h' z hz.2 fun h ↦ hzC (Or.inr h))⟩
      rw [preimage_inter, compl_inter]
      exact hA.union hA'
    · rw [preimage_inter, compl_inter]
      exact (hU.2.1 y hy.1).union (hW.2.1 y hy.2)
    · refine ((hU.2.2 h.1).union (hW.2.2 h.2)).subset fun y hy ↦ ?_
      by_contra hn
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
      exact hy (subset_inter hn.1 hn.2)
  isOpen_sUnion S hS := by
    refine ⟨fun y ⟨W, hW, hy⟩ ↦ ?_, fun y ⟨W, hW, hy⟩ ↦ ?_, fun ⟨W, hW, h⟩ ↦ ?_⟩
    · obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := (hS W hW).1 y hy
      exact ⟨hA.mono (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hW))), V, hV,
        hyV, C, hC, fun z hz hzC ↦ (h z hz hzC).trans (subset_sUnion_of_mem hW)⟩
    · exact ((hS W hW).2.1 y hy).subset
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hW)))
    · exact ((hS W hW).2.2 h).subset fun y hy h ↦ hy (h.trans (subset_sUnion_of_mem hW))

theorem isOpen_iff {W : Set FibredLimit} : IsOpen W ↔
    (∀ y, base y ∈ W → (leaf y ⁻¹' W)ᶜ.Countable ∧
      ∃ V, IsOpen V ∧ y ∈ V ∧ ∃ C : Set I, C.Countable ∧ ∀ z ∈ V, z ∉ C → fibre z ⊆ W) ∧
    (∀ y, top y ∈ W → (leaf y ⁻¹' W)ᶜ.Finite) ∧ (infty ∈ W → {y | ¬fibre y ⊆ W}.Finite) :=
  Iff.rfl

theorem leaf_injective (y : I) : Function.Injective (leaf y) := fun _ _ h ↦ (leaf.inj h).2

theorem isOpen_leaf (y : I) (a : ℝ) : IsOpen ({leaf y a} : Set FibredLimit) :=
  ⟨fun _ h ↦ (nomatch mem_singleton_iff.mp h), fun _ h ↦ (nomatch mem_singleton_iff.mp h),
    fun h ↦ (nomatch mem_singleton_iff.mp h)⟩

/-- The union of the fibres over an open set of the interval with countable deletions. -/
theorem isOpen_tube {V : Set (CountableDeletion I)} (hV : IsOpen V) :
    IsOpen (⋃ y ∈ V, fibre y) := by
  have hsub {y : I} (hy : y ∈ V) : fibre y ⊆ ⋃ y ∈ V, fibre y :=
    subset_biUnion_of_mem (u := fibre) hy
  refine ⟨fun y hy ↦ ?_, fun y hy ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp hy
    obtain rfl := base_mem_fibre.mp hy
    obtain ⟨W, hW, hyW, C, hC, h⟩ := hV y hz
    refine ⟨?_, W, hW, hyW, C, hC, fun z hz hzC ↦ hsub (h z hz hzC)⟩
    exact countable_empty.mono fun a ha ↦ ha (hsub hz (leaf_mem_fibre.mpr rfl))
  · obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp hy
    obtain rfl := top_mem_fibre.mp hy
    exact finite_empty.subset fun a ha ↦ ha (hsub hz (leaf_mem_fibre.mpr rfl))
  · obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp h
    exact (infty_mem_fibre.mp hy).elim

/-- Complements of countable sets are neighbourhoods of the points of the interval that they
contain. -/
theorem exists_avoiding {y : I} {D : Set FibredLimit} (hD : D.Countable) (hy : base y ∉ D) :
    ∃ N ∈ 𝓝 (base y), Disjoint N D := by
  let C : Set I := {z | ∃ d ∈ D, d ∈ fibre z}
  have hC : C.Countable := by
    let f : FibredLimit → I := fun | infty => y | base z => z | top z => z | leaf z _ => z
    refine (hD.image f).mono ?_
    rintro z ⟨d, hd, hz⟩
    refine ⟨d, hd, ?_⟩
    cases d <;> simp_all [f]
  let N : Set FibredLimit := {x | x = base y ∨ (∃ a, x = leaf y a ∧ x ∉ D) ∨
    ∃ z, z ≠ y ∧ z ∉ C ∧ x ∈ fibre z}
  have hfib {z : I} (h : z ∉ insert y C) : fibre z ⊆ N := fun x hx ↦
    Or.inr (Or.inr ⟨z, fun h' ↦ h (Or.inl h'), fun h' ↦ h (Or.inr h'), hx⟩)
  refine ⟨N, IsOpen.mem_nhds ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun h ↦ ?_⟩ (Or.inl rfl), ?_⟩
  · refine ⟨?_, univ, isOpen_univ, trivial, insert y C, hC.insert y, fun z _ hz ↦ hfib hz⟩
    rcases hz with h | ⟨a, h, -⟩ | ⟨w, hw, hwC, h⟩
    · obtain rfl := base.inj h
      exact (hD.preimage (leaf_injective z)).mono fun a ha ↦ by
        by_contra h
        exact ha (Or.inr (Or.inl ⟨a, rfl, h⟩))
    · cases h
    · obtain rfl := base_mem_fibre.mp h
      exact countable_empty.mono fun a ha ↦ ha
        (Or.inr (Or.inr ⟨z, hw, hwC, leaf_mem_fibre.mpr rfl⟩))
  · rcases hz with h | ⟨a, h, -⟩ | ⟨w, hw, hwC, h⟩
    · cases h
    · cases h
    · obtain rfl := top_mem_fibre.mp h
      exact finite_empty.subset fun a ha ↦ ha
        (Or.inr (Or.inr ⟨z, hw, hwC, leaf_mem_fibre.mpr rfl⟩))
  · rcases h with h | ⟨a, h, -⟩ | ⟨w, hw, hwC, h⟩
    · cases h
    · cases h
    · exact (infty_mem_fibre.mp h).elim
  · refine disjoint_left.mpr fun x hx hxD ↦ ?_
    rcases hx with rfl | ⟨a, rfl, h⟩ | ⟨w, hw, hwC, h⟩
    exacts [hy hxD, h hxD, hwC ⟨x, hxD, h⟩]

/-! ### Closed sets and compact sets -/

theorem isClosed_insert_top {y : I} {A : Set ℝ} (hA : A.Countable) :
    IsClosed (insert (top y) (leaf y '' A)) := by
  have hfib {z : I} (h : z ≠ y) : fibre z ⊆ (insert (top y) (leaf y '' A))ᶜ := by
    rintro x hx (rfl | ⟨a, -, rfl⟩)
    · exact h (top_mem_fibre.mp hx).symm
    · exact h (leaf_mem_fibre.mp hx).symm
  refine ⟨⟨fun z _ ↦ ⟨?_, univ, isOpen_univ, trivial, {y}, countable_singleton y,
    fun z _ hz ↦ hfib hz⟩, fun z hz ↦ ?_, fun _ ↦ (finite_singleton y).subset fun z hz ↦ ?_⟩⟩
  · refine hA.mono fun a ha ↦ ?_
    obtain h | ⟨b, hb, h⟩ := not_not.mp ha
    · cases h
    · exact (leaf.inj h).2 ▸ hb
  · have hzy : z ≠ y := fun h ↦ hz (Or.inl (congrArg top h))
    exact finite_empty.subset fun a ha ↦ ha (hfib hzy (leaf_mem_fibre.mpr rfl))
  · by_contra h
    exact hz (hfib h)

instance : T1Space FibredLimit := by
  refine ⟨fun x ↦ ?_⟩
  have hfib {z : I} (h : x ∉ fibre z) : fibre z ⊆ {x}ᶜ := fun w hw he ↦
    h (mem_singleton_iff.mp he ▸ hw)
  have hleaf (y : I) : (leaf y ⁻¹' {x}ᶜ)ᶜ.Finite := by
    refine Set.Subsingleton.finite fun a ha b hb ↦ leaf_injective y ?_
    exact (not_not.mp ha).trans (not_not.mp hb).symm
  have hsub : {z | x ∈ fibre z}.Subsingleton := fun z hz w hw ↦ by
    cases x <;> simp_all
  refine ⟨⟨fun y _ ↦ ⟨(hleaf y).countable, univ, isOpen_univ, trivial, _, hsub.countable,
    fun z _ hz ↦ hfib hz⟩, fun y _ ↦ hleaf y, fun _ ↦ hsub.finite.subset fun z hz ↦ ?_⟩⟩
  by_contra h
  exact hz (hfib h)

private theorem not_isCompact {X : Type*} [TopologicalSpace X] {A D : Set X} {x : X}
    (hx : x ∉ A) (hD : D.Infinite) (hDA : D ⊆ A)
    (hcl : ∀ E ⊆ D, IsClosed (insert x E)) : ¬IsCompact A := fun hA ↦ by
  have hcov : A ⊆ ⋃ d : D, (insert x (D \ {d.val}))ᶜ := by
    intro z hz
    by_cases hzD : z ∈ D
    · refine mem_iUnion.mpr ⟨⟨z, hzD⟩, ?_⟩
      rintro (rfl | h)
      exacts [hx hz, h.2 rfl]
    · obtain ⟨d, hd⟩ := hD.nonempty
      refine mem_iUnion.mpr ⟨⟨d, hd⟩, ?_⟩
      rintro (rfl | h)
      exacts [hx hz, hzD h.1]
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover _ (fun d ↦ (hcl _ sdiff_subset).isOpen_compl) hcov
  refine hD ((t.finite_toSet.image Subtype.val).subset fun d hd ↦ ?_)
  obtain ⟨e, he, hde⟩ := mem_iUnion₂.mp (ht (hDA hd))
  refine ⟨e, he, ?_⟩
  by_contra hne
  exact hde (Or.inr ⟨hd, fun h ↦ hne h.symm⟩)

theorem isCompact_of_sdiff {X : Type*} [TopologicalSpace X] {x : X} {A : Set X}
    (hx : x ∈ A) (h : ∀ U, IsOpen U → x ∈ U → IsCompact (A \ U)) : IsCompact A := by
  classical
  refine isCompact_of_finite_subcover fun U hU hA ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hA hx)
  obtain ⟨t, ht⟩ := (h _ (hU i) hi).elim_finite_subcover U hU (sdiff_subset.trans hA)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hyi : y ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hyi
  · obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (ht ⟨hy, hyi⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hk) hyk

/-- The points of the interval over which a set has a point. -/
def support (A : Set FibredLimit) : Set I := {y | (A ∩ fibre y).Nonempty}

theorem support_mono {A B : Set FibredLimit} (h : A ⊆ B) : support A ⊆ support B :=
  fun _ hy ↦ hy.mono (inter_subset_inter_left _ h)

theorem eq_infty_or_exists (x : FibredLimit) : x = infty ∨ ∃ y, x ∈ fibre y := by
  cases x <;> simp

private theorem finite_fibre {A : Set FibredLimit} {y : I} (h : (leaf y ⁻¹' A).Finite) :
    (A ∩ fibre y).Finite := by
  refine ((h.image (leaf y)).insert (top y)).insert (base y) |>.subset ?_
  rintro x ⟨hxA, rfl | rfl | ⟨a, rfl⟩⟩
  exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr ⟨a, hxA, rfl⟩)]

private theorem isCompact_of_support {A : Set FibredLimit}
    (h : ∀ y, (leaf y ⁻¹' A).Infinite → top y ∈ A) (hs : (support A).Finite) (hi : infty ∉ A) :
    IsCompact A := by
  have : A = ⋃ y ∈ support A, A ∩ fibre y := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · obtain rfl | ⟨y, hy⟩ := eq_infty_or_exists x
      · exact (hi hx).elim
      · exact mem_biUnion (show y ∈ support A from ⟨x, hx, hy⟩) ⟨hx, hy⟩
    · obtain ⟨y, -, h⟩ := mem_iUnion₂.mp hx
      exact h.1
  rw [this]
  refine hs.isCompact_biUnion fun y _ ↦ ?_
  by_cases hf : (leaf y ⁻¹' A).Finite
  · exact (finite_fibre hf).isCompact
  refine isCompact_of_sdiff (x := top y) ⟨h y hf, top_mem_fibre.mpr rfl⟩ fun U hU hy ↦ ?_
  rw [inter_sdiff_right_comm]
  have hAU : A \ U ⊆ Uᶜ := fun x hx ↦ hx.2
  exact (finite_fibre ((hU.2.1 y hy).subset (preimage_mono hAU))).isCompact

/-- The compact sets: infinitely many isolated points over `y` require the point at infinity over
`y`, and points over infinitely many `y` require the point at infinity. -/
theorem isCompact_iff {A : Set FibredLimit} : IsCompact A ↔
    (∀ y, (leaf y ⁻¹' A).Infinite → top y ∈ A) ∧ ((support A).Infinite → infty ∈ A) := by
  refine ⟨fun hA ↦ ⟨fun y hy ↦ ?_, fun hs ↦ ?_⟩, fun ⟨h, hs⟩ ↦ ?_⟩
  · by_contra ht
    obtain ⟨S, hSA, hS, hSi⟩ := hy.exists_subset_countable_infinite
    refine not_isCompact ht (hSi.image (leaf_injective y).injOn) (image_subset_iff.mpr hSA)
      (fun E hE ↦ ?_) hA
    obtain ⟨B, hB, rfl⟩ := subset_image_iff.mp hE
    exact isClosed_insert_top (hS.mono hB)
  · by_contra hi
    obtain ⟨S, hSA, hS, hSi⟩ := hs.exists_subset_countable_infinite
    have hex (y : I) : ∃ x, y ∈ S → x ∈ A ∧ x ∈ fibre y := by
      by_cases hy : y ∈ S
      · exact (hSA hy).imp fun _ h _ ↦ h
      · exact ⟨infty, fun h ↦ (hy h).elim⟩
    choose d hd' using hex
    have hdA {y : I} (hy : y ∈ S) : d y ∈ A := (hd' y hy).1
    have hd {y : I} (hy : y ∈ S) : d y ∈ fibre y := (hd' y hy).2
    have huniq {x : FibredLimit} {y z : I} (h : x ∈ fibre y) (h' : x ∈ fibre z) : y = z := by
      cases x <;> simp_all
    refine not_isCompact hi (D := d '' S) (hSi.image fun y hy z hz h ↦
      huniq (hd hy) (h.symm ▸ hd hz)) (image_subset_iff.mpr fun y hy ↦ hdA hy) (fun E hE ↦ ?_) hA
    obtain ⟨B, hB, rfl⟩ := subset_image_iff.mp hE
    have hleaf (y : I) : (leaf y ⁻¹' (insert infty (d '' B))ᶜ)ᶜ.Finite := by
      have hsing : (leaf y ⁻¹' singleton (d y)).Subsingleton :=
        subsingleton_singleton.preimage (leaf_injective y)
      refine hsing.finite.subset fun a ha ↦ ?_
      obtain h | ⟨z, hz, h⟩ := not_not.mp ha
      · cases h
      · obtain rfl : z = y := huniq (hd (hB hz)) (h ▸ leaf_mem_fibre.mpr rfl)
        exact h.symm
    refine ⟨⟨fun y _ ↦ ⟨(hleaf y).countable, univ, isOpen_univ, trivial, S, hS, fun z _ hz ↦ ?_⟩,
      fun y _ ↦ hleaf y, fun h ↦ (h (Or.inl rfl)).elim⟩⟩
    rintro x hx (rfl | ⟨w, hw, rfl⟩)
    · exact infty_mem_fibre.mp hx
    · exact hz (huniq (hd (hB hw)) hx ▸ hB hw)
  · by_cases hi : infty ∈ A
    · refine isCompact_of_sdiff hi fun U hU hUi ↦ ?_
      have hAU : A \ U ⊆ Uᶜ := fun x hx ↦ hx.2
      refine isCompact_of_support (fun y hy ↦ ?_)
        ((hU.2.2 hUi).subset fun y ⟨x, hx, hxy⟩ h ↦ hx.2 (h hxy)) fun h ↦ h.2 hUi
      refine ⟨h y (hy.mono (preimage_mono sdiff_subset)), fun ht ↦ hy ?_⟩
      exact (hU.2.1 y ht).subset (preimage_mono hAU)
    · exact isCompact_of_support h (not_infinite.mp fun h ↦ hi (hs h)) hi

instance : CompactSpace FibredLimit :=
  ⟨isCompact_iff.mpr ⟨fun _ _ ↦ trivial, fun _ ↦ trivial⟩⟩

theorem isCompact_inter {A B : Set FibredLimit} (hA : IsCompact A) (hB : IsCompact B) :
    IsCompact (A ∩ B) := by
  rw [isCompact_iff] at hA hB ⊢
  exact ⟨fun y hy ↦ ⟨hA.1 y (hy.mono (preimage_mono inter_subset_left)),
      hB.1 y (hy.mono (preimage_mono inter_subset_right))⟩,
    fun h ↦ ⟨hA.2 (h.mono (support_mono inter_subset_left)),
      hB.2 (h.mono (support_mono inter_subset_right))⟩⟩

/-- A rank function on the space. -/
def rank : FibredLimit → ℕ
  | infty => 3
  | base _ => 2
  | top _ => 1
  | leaf _ _ => 0

theorem finite_rank {A : Set FibredLimit} (hA : IsCompact A) {n : ℕ}
    (h : ∀ x ∈ A, rank x ≤ n) : {x ∈ A | rank x = n}.Finite := by
  rw [isCompact_iff] at hA
  by_cases hi : infty ∈ A
  · refine (finite_singleton infty).subset fun x hx ↦ ?_
    have h3 : 3 ≤ n := h _ hi
    have := hx.2
    cases x <;> simp_all [rank]
    all_goals omega
  have hs : (support A).Finite := not_infinite.mp fun h ↦ hi (hA.2 h)
  refine (hs.biUnion (t := fun y ↦ {x ∈ A | rank x = n} ∩ fibre y) fun y _ ↦
    finite_fibre ?_).subset fun x hx ↦ ?_
  · by_contra hinf
    obtain ⟨a, ha⟩ := Set.Infinite.nonempty hinf
    have ht := h _ (hA.1 y (Set.Infinite.mono (preimage_mono (sep_subset _ _)) hinf))
    have h0 : 0 = n := ha.2
    simp only [rank] at ht
    omega
  · obtain rfl | ⟨y, hy⟩ := eq_infty_or_exists x
    · exact (hi hx.1).elim
    · exact mem_biUnion (show y ∈ support A from ⟨x, hx.1, hy⟩) ⟨hx, hy⟩

/-! ### Semiregularity -/

private theorem nonempty_sdiff {U C : Set I} (hU : IsOpen U) (hC : C.Countable)
    (hn : U.Nonempty) : (U \ C).Nonempty := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨x, hx⟩ := hn
  have h : x.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo (by norm_num : (0 : ℝ) ≠ 1)]
    exact x.property
  obtain ⟨y, hy, hy0, hy1⟩ := mem_closure_iff.mp h V hV hx
  obtain ⟨e, he, hb⟩ := Metric.isOpen_iff.mp (hV.inter isOpen_Ioo) y ⟨hy, hy0, hy1⟩
  by_contra hn
  have hsub : Ioo (y - e) (y + e) ⊆ Subtype.val '' C := fun z hz ↦ by
    rw [← Real.ball_eq_Ioo] at hz
    obtain ⟨hzV, hz0, hz1⟩ := hb hz
    by_contra h
    exact hn ⟨⟨z, hz0.le, hz1.le⟩, hzV, fun hzC ↦ h ⟨_, hzC, rfl⟩⟩
  have hc := (hC.image Subtype.val).mono hsub
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Ioo_real (by linarith), ← not_lt] at hc
  exact hc Cardinal.aleph0_lt_continuum

private theorem uncountable_real {A B : Set ℝ} (hA : Aᶜ.Countable) (hB : Bᶜ.Countable) :
    (A ∩ B).Nonempty := by
  by_contra h
  have hc := hA.union hB
  rw [← compl_inter, not_nonempty_iff_eq_empty.mp h, compl_empty, countable_univ_iff] at hc
  exact Cardinal.not_countable_real (countable_univ_iff.mpr hc)

theorem mem_closure_base {S : Set FibredLimit} {y : I} (h : (leaf y ⁻¹' S)ᶜ.Countable) :
    base y ∈ closure S := mem_closure_iff.mpr fun W hW hy ↦ by
  obtain ⟨a, ha, ha'⟩ := uncountable_real (hW.1 y hy).1 h
  exact ⟨leaf y a, ha, ha'⟩

private theorem mem_closure_base' {S : Set FibredLimit} {y : I} {C : Set I} (hC : C.Countable)
    (h : ∀ z ∉ C, leaf z 0 ∈ S) : base y ∈ closure S := mem_closure_iff.mpr fun W hW hy ↦ by
  obtain ⟨V, hV, hyV, C', hC', hs⟩ := (hW.1 y hy).2
  obtain ⟨z, hz, hzC⟩ := nonempty_sdiff hV (hC.union hC') ⟨y, hyV⟩
  exact ⟨leaf z 0, hs z hz (fun h ↦ hzC (Or.inr h)) (leaf_mem_fibre.mpr rfl),
    h z fun h ↦ hzC (Or.inl h)⟩

theorem mem_closure_top {S : Set FibredLimit} {y : I} (h : (leaf y ⁻¹' S).Infinite) :
    top y ∈ closure S := mem_closure_iff.mpr fun W hW hy ↦ by
  obtain ⟨a, ha, ha'⟩ := h.exists_notMem_finite (hW.2.1 y hy)
  exact ⟨leaf y a, not_not.mp ha', ha⟩

theorem mem_closure_infty {S : Set FibredLimit} (h : {y | ∃ a, leaf y a ∈ S}.Infinite) :
    infty ∈ closure S := mem_closure_iff.mpr fun W hW hi ↦ by
  obtain ⟨y, ⟨a, ha⟩, hy⟩ := h.exists_notMem_finite (hW.2.2 hi)
  exact ⟨leaf y a, not_not.mp hy (leaf_mem_fibre.mpr rfl), ha⟩

/-- The isolated points in the fibres. -/
def leaves : Set FibredLimit := {x | ∃ y a, x = leaf y a}

theorem isOpen_of_mem_leaves {x : FibredLimit} (hx : x ∈ leaves) :
    IsOpen ({x} : Set FibredLimit) := by
  obtain ⟨y, a, rfl⟩ := hx
  exact isOpen_leaf y a

theorem mem_closure_leaves (x : FibredLimit) : x ∈ closure leaves := by
  have h (y : I) : leaf y ⁻¹' leaves = univ := eq_univ_of_forall fun a ↦ ⟨y, a, rfl⟩
  cases x with
  | infty => exact mem_closure_infty (infinite_univ.mono fun y _ ↦ ⟨0, y, 0, rfl⟩)
  | base y => exact mem_closure_base (by simp [h])
  | top y => exact mem_closure_top (by simpa [h] using infinite_univ)
  | leaf y a => exact subset_closure ⟨y, a, rfl⟩

/-- A small neighbourhood of a point `y` of the interval. It misses infinitely many isolated
points over `y` and all other fibres over a given countable set, and it contains points of a
fibre over `z ≠ y` only if the larger neighbourhood contains the fibre. -/
theorem exists_box {y : I} {U : Set FibredLimit} (hU : IsOpen U) (hy : base y ∈ U) {Q : Set I}
    (hQ : Q.Countable) : ∃ M, IsOpen M ∧ base y ∈ M ∧ M ⊆ U ∧
      (∀ z ≠ y, ∀ a, leaf z a ∈ M → fibre z ⊆ U ∧ z ∉ Q) ∧ {a | leaf y a ∉ M}.Infinite := by
  obtain ⟨hA, V, hV, hyV, C, hC, h⟩ := hU.1 y hy
  let N : Set ℝ := range ((↑) : ℕ → ℝ)
  let M : Set FibredLimit := {x | x = base y ∨ (∃ a ∉ N, x = leaf y a ∧ x ∈ U) ∨
    ∃ z ∈ V, z ∉ insert y (C ∪ Q) ∧ x ∈ fibre z}
  have hfib {z : I} (hz : z ∈ V) (h : z ∉ insert y (C ∪ Q)) : fibre z ⊆ M := fun x hx ↦
    Or.inr (Or.inr ⟨z, hz, h, hx⟩)
  have hCQ : (insert y (C ∪ Q)).Countable := (hC.union hQ).insert y
  refine ⟨M, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun h ↦ ?_⟩, Or.inl rfl, ?_, fun z hz a ha ↦ ?_, ?_⟩
  · rcases hz with h | ⟨a, -, h, -⟩ | ⟨w, hw, hwC, h⟩
    · obtain rfl := base.inj h
      refine ⟨(hA.union (countable_range ((↑) : ℕ → ℝ))).mono fun a ha ↦ ?_, V, hV, hyV, _, hCQ,
        fun z ↦ hfib⟩
      by_contra hn
      simp only [mem_union, not_or] at hn
      exact ha (Or.inr (Or.inl ⟨a, hn.2, rfl, not_not.mp hn.1⟩))
    · cases h
    · obtain rfl := base_mem_fibre.mp h
      exact ⟨countable_empty.mono fun a ha ↦ ha (hfib hw hwC (leaf_mem_fibre.mpr rfl)), V, hV,
        hw, _, hCQ, fun z ↦ hfib⟩
  · rcases hz with h | ⟨a, -, h, -⟩ | ⟨w, hw, hwC, h⟩
    · cases h
    · cases h
    · obtain rfl := top_mem_fibre.mp h
      exact finite_empty.subset fun a ha ↦ ha (hfib hw hwC (leaf_mem_fibre.mpr rfl))
  · rcases h with h | ⟨a, -, h, -⟩ | ⟨w, hw, hwC, h⟩
    · cases h
    · cases h
    · exact (infty_mem_fibre.mp h).elim
  · rintro x (rfl | ⟨a, -, -, hx⟩ | ⟨w, hw, hwC, hx⟩)
    exacts [hy, hx, h w hw (fun h ↦ hwC (Or.inr (Or.inl h))) hx]
  · rcases ha with h | ⟨b, -, h, -⟩ | ⟨w, hw, hwC, hx⟩
    · cases h
    · exact (hz (leaf.inj h).1).elim
    · obtain rfl := leaf_mem_fibre.mp hx
      exact ⟨h z hw fun h ↦ hwC (Or.inr (Or.inl h)), fun h ↦ hwC (Or.inr (Or.inr h))⟩
  · refine (infinite_range_of_injective (Nat.cast_injective (R := ℝ))).mono fun a ha h ↦ ?_
    rcases h with h | ⟨b, hb, h, -⟩ | ⟨w, hw, hwC, hx⟩
    · cases h
    · exact hb ((leaf.inj h).2 ▸ ha)
    · exact hwC (Or.inl (leaf_mem_fibre.mp hx).symm)

/-- A countably infinite set of points of the interval. -/
def grid : Set I := range fun n : ℕ ↦ ⟨1 / (n + 1), by positivity, by
  rw [div_le_one (by positivity)]
  linarith [n.cast_nonneg (α := ℝ)]⟩

theorem countable_grid : grid.Countable := countable_range _

theorem infinite_grid : grid.Infinite := infinite_range_of_injective fun m n h ↦ by
  have h : (1 : ℝ) / (m + 1) = 1 / (n + 1) := congrArg Subtype.val h
  have h : (m : ℝ) + 1 = n + 1 := by simpa using h
  exact_mod_cast add_right_cancel h

/-- Each neighbourhood of a point contains an open neighbourhood such that all points outside the
first one are limits of isolated points outside the second one. -/
theorem exists_isOpen_closure (x : FibredLimit) {U : Set FibredLimit} (hU : IsOpen U)
    (hx : x ∈ U) :
    ∃ M, IsOpen M ∧ x ∈ M ∧ M ⊆ U ∧ ∀ c ∉ U, c ∈ closure (leaves \ M) := by
  have hleaf {M : Set FibredLimit} (hMU : M ⊆ U) {y : I} {a : ℝ} (h : leaf y a ∉ U) :
      leaf y a ∈ closure (leaves \ M) := subset_closure ⟨⟨y, a, rfl⟩, fun h' ↦ h (hMU h')⟩
  have hnone {M : Set FibredLimit} {y : I} (h : ∀ a, leaf y a ∉ M) :
      leaf y ⁻¹' (leaves \ M) = univ := eq_univ_of_forall fun a ↦ ⟨⟨y, a, rfl⟩, h a⟩
  cases x with
  | base y =>
    obtain ⟨M, hM, hyM, hMU, hz, hinf⟩ := exists_box hU hx countable_grid
    refine ⟨M, hM, hyM, hMU, fun c hc ↦ ?_⟩
    cases c with
    | leaf z a => exact hleaf hMU hc
    | base z =>
      refine mem_closure_base ?_
      rw [hnone fun a ha ↦ hc ((hz z (fun h ↦ hc (h ▸ hx)) a ha).1 (base_mem_fibre.mpr rfl))]
      simp
    | top z =>
      refine mem_closure_top ?_
      by_cases hzy : z = y
      · subst hzy
        exact hinf.mono fun a ha ↦ ⟨⟨z, a, rfl⟩, ha⟩
      · rw [hnone fun a ha ↦ hc ((hz z hzy a ha).1 (top_mem_fibre.mpr rfl))]
        exact infinite_univ
    | infty =>
      refine mem_closure_infty ((infinite_grid.sdiff (finite_singleton y)).mono fun z hz' ↦ ?_)
      exact ⟨0, ⟨z, 0, rfl⟩, fun h ↦ (hz z hz'.2 0 h).2 hz'.1⟩
  | leaf y a =>
    refine ⟨{leaf y a}, isOpen_leaf y a, rfl, singleton_subset_iff.mpr hx, fun c hc ↦ ?_⟩
    have h (z : I) : {a}ᶜ ⊆ leaf z ⁻¹' (leaves \ {leaf y a}) := fun b hb ↦
      ⟨⟨z, b, rfl⟩, fun h ↦ hb (leaf.inj (mem_singleton_iff.mp h)).2⟩
    cases c with
    | leaf z b => exact hleaf (singleton_subset_iff.mpr hx) hc
    | base z =>
      refine mem_closure_base ((countable_singleton a).mono ?_)
      exact compl_subset_comm.mp (h z)
    | top z => exact mem_closure_top ((finite_singleton a).infinite_compl.mono (h z))
    | infty =>
      refine mem_closure_infty (infinite_grid.mono fun z _ ↦ ⟨a + 1, h z ?_⟩)
      simp
  | top y =>
    let M : Set FibredLimit := {x | x ∈ U ∧ (x = top y ∨ ∃ a, x = leaf y a)}
    have hMU : M ⊆ U := fun _ h ↦ h.1
    have hother {z : I} (hz : z ≠ y) (a : ℝ) : leaf z a ∉ M := by
      rintro ⟨-, h | ⟨b, h⟩⟩
      · cases h
      · exact hz (leaf.inj h).1
    refine ⟨M, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun h ↦ ?_⟩, ⟨hx, Or.inl rfl⟩, hMU, fun c hc ↦ ?_⟩
    · obtain ⟨-, h | ⟨a, h⟩⟩ := hz <;> cases h
    · obtain ⟨-, h | ⟨a, h⟩⟩ := hz
      · obtain rfl := top.inj h
        refine (hU.2.1 z hx).subset (compl_subset_compl.mpr ?_)
        exact fun a ha ↦ ⟨ha, Or.inr ⟨a, rfl⟩⟩
      · cases h
    · obtain ⟨-, h | ⟨a, h⟩⟩ := h <;> cases h
    · cases c with
      | leaf z a => exact hleaf hMU hc
      | base z =>
        exact mem_closure_base' (countable_singleton y) fun w hw ↦ ⟨⟨w, 0, rfl⟩, hother hw 0⟩
      | top z =>
        refine mem_closure_top ?_
        rw [hnone (hother fun h : z = y ↦ hc (h ▸ hx))]
        exact infinite_univ
      | infty =>
        refine mem_closure_infty ((infinite_grid.sdiff (finite_singleton y)).mono fun z hz ↦ ?_)
        exact ⟨0, ⟨z, 0, rfl⟩, hother hz.2 0⟩
  | infty =>
    have hf := hU.2.2 hx
    let M : Set FibredLimit := insert infty (⋃ z ∈ {z | fibre z ⊆ U}, fibre z)
    have hfib {z : I} (h : fibre z ⊆ U) : fibre z ⊆ M :=
      (subset_biUnion_of_mem (u := fibre) h).trans (subset_insert _ _)
    have hmem {z : I} {x : FibredLimit} (h : x ∈ M) (hz : x ∈ fibre z) : fibre z ⊆ U := by
      obtain rfl | h := h
      · exact (infty_mem_fibre.mp hz).elim
      · obtain ⟨w, hw, h⟩ := mem_iUnion₂.mp h
        have : w = z := by cases x <;> simp_all
        exact this ▸ hw
    have hMU : M ⊆ U := insert_subset hx (iUnion₂_subset fun _ h ↦ h)
    refine ⟨M, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun _ ↦ hf.subset fun z hz h ↦ hz (hfib h)⟩,
      Or.inl rfl, hMU, fun c hc ↦ ?_⟩
    · have h := hfib (hmem hz (base_mem_fibre.mpr rfl))
      exact ⟨countable_empty.mono fun a ha ↦ ha (h (leaf_mem_fibre.mpr rfl)), univ, isOpen_univ,
        trivial, _, hf.countable, fun w _ hw ↦ hfib (not_not.mp hw)⟩
    · have h := hfib (hmem hz (top_mem_fibre.mpr rfl))
      exact finite_empty.subset fun a ha ↦ ha (h (leaf_mem_fibre.mpr rfl))
    · cases c with
      | leaf z a => exact hleaf hMU hc
      | base z =>
        refine mem_closure_base ?_
        rw [hnone fun a ha ↦ hc (hmem ha (leaf_mem_fibre.mpr rfl) (base_mem_fibre.mpr rfl))]
        simp
      | top z =>
        refine mem_closure_top ?_
        rw [hnone fun a ha ↦ hc (hmem ha (leaf_mem_fibre.mpr rfl) (top_mem_fibre.mpr rfl))]
        exact infinite_univ
      | infty => exact (hc hx).elim

end FibredLimit

namespace FibredLimitCopies

open CopiesWithLimit FibredLimit CoverGames

/-- The interval with countable deletions. -/
abbrev Base : Type := CountableDeletion I

/-- The inclusion of the interval into the compact space. -/
def into (y : Base) : FibredLimit := base y

/-- Countably many copies of the compact space with a limit point along the interval. -/
abbrev Space : Type := CopiesWithLimit into

theorem into_injective : Function.Injective into := fun _ _ h ↦ base.inj h

theorem isInducing_into : IsInducing into := by
  refine ⟨TopologicalSpace.ext (funext fun V ↦ propext ?_)⟩
  rw [isOpen_induced_iff]
  refine ⟨fun hV ↦ ⟨_, isOpen_tube hV, ?_⟩, ?_⟩
  · ext y
    refine ⟨fun h ↦ ?_, fun h ↦ mem_biUnion h (base_mem_fibre.mpr rfl)⟩
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp h
    exact (base_mem_fibre.mp h : y = z) ▸ hz
  · rintro ⟨W, hW, rfl⟩ y hy
    obtain ⟨-, V, hV, hyV, C, hC, h⟩ := hW.1 y hy
    exact ⟨V, hV, hyV, C, hC, fun z hz hzC ↦ h z hz hzC (base_mem_fibre.mpr rfl)⟩

theorem avoids_into : Avoids into := fun _ _ hD hz ↦ exists_avoiding hD hz

theorem infty_notMem_range : infty ∉ range into := fun ⟨_, h⟩ ↦ nomatch h

instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | limit =>
    refine CopiesWithLimit.isClosed_iff.mpr ⟨fun n ↦ ?_, fun h ↦ (h rfl).elim⟩
    have : {s | (pt s n : Space) ∈ ({limit} : Set Space)} = ∅ :=
      eq_empty_of_forall_notMem fun s h ↦ by cases mem_singleton_iff.mp h
    rw [this]
    exact isClosed_empty
  | pt s n => simpa using (isClosedEmbedding_pt n).isClosedMap {s} isClosed_singleton

/-! ### Cover games -/

theorem countableErrors :
    CountableErrors (CountableDeletion.out (X := I)) CountableDeletion.mk := by
  refine ⟨fun _ ↦ rfl, fun y W hW hy ↦ ?_⟩
  obtain ⟨V, hV, hyV, C, hC, h⟩ := hW y hy
  refine ⟨V, hV, hyV, C \ {y}, hC.mono sdiff_subset, fun h ↦ h.2 rfl, fun x hx hxC _ ↦ ?_⟩
  by_cases hxy : x = y
  · exact hxy ▸ hy
  · exact h x hx fun hc ↦ hxC ⟨hc, hxy⟩

/-- The second player wins the Menger game for the covers of the compact sets. -/
theorem strategicKMenger : Wins .compact .fin .history Space := by
  have : Nonempty Base := ⟨CountableDeletion.mk 0⟩
  have hfirst {a b : ℕ} (h : a ≤ b) : first into a ⊆ first into b :=
    biUnion_subset_biUnion_left (Iio_subset_Iio h)
  refine countableErrors.wins (tail into) (fun m F G h ↦ ?_) (fun K hK ↦ ?_) fun U hU m F hF ↦ ?_
  · refine insert_subset_insert (union_subset_union_right _ ?_)
    rintro x ⟨z, hz, hx⟩
    exact ⟨z, h hz, hx⟩
  · obtain ⟨m, F, hF, hs⟩ := exists_subset_tail avoids_into hK
    exact ⟨m, F, hF, fun n hn ↦ hs.trans
      (insert_subset_insert (union_subset_union_left _ (hfirst hn)))⟩
  · obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (isCompact_tail m hF)
    have hb : insert limit (first into m) ⊆ u :=
      (insert_subset_insert subset_union_left).trans hs
    exact ⟨u, hu, trace into u, isOpen_trace isInducing_into.continuous (hU.2.1 u hu)
      (hb (mem_insert _ _)), fun z hz n ↦ hs (Or.inr (Or.inr ⟨z, hz, n, rfl⟩)),
      tail_subset hb Subset.rfl⟩

theorem not_kRothberger : ¬Wins .compact .one .sequence Space := fun h ↦ by
  refine not_rothberger_of_interval (X := Base)
    (f := fun x ↦ 5 * (CountableDeletion.out (X := I) x : ℝ)) ?_ ?_
    (rothberger_of_omega
      (omegaRothberger_of_compact isInducing_into avoids_into infty_notMem_range h))
  · exact (continuous_const.mul continuous_subtypeVal).comp CountableDeletion.continuousOut
  · intro y hy
    refine ⟨CountableDeletion.mk ⟨y / 5, by linarith [hy.1], by linarith [hy.2]⟩, ?_⟩
    change 5 * (y / 5) = y
    ring

/-- The compact space is Rothberger. -/
theorem rothberger_fibredLimit : Wins .point .one .sequence FibredLimit := by
  classical
  have key (U : ℕ → Set (Set FibredLimit)) (hU : ∀ n, Legal .point (U n)) :
      ∃ g : ℕ → Set FibredLimit, (∀ n, g n ∈ U n) ∧ ∀ x, ∃ n, x ∈ g n := by
    have pick (n : ℕ) (x : FibredLimit) : ∃ u ∈ U n, x ∈ u := by
      obtain ⟨u, hu, hx⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, hx rfl⟩
    choose p hp hxp using pick
    have hf := ((hU 0).2.1 _ (hp 0 infty)).2.2 (hxp 0 _)
    obtain ⟨t, ht⟩ := (hf.countable.insert 0).exists_eq_range (insert_nonempty _ _)
    let R : Set FibredLimit := ⋃ n, insert (base (t n))
      (leaf (t n) '' (leaf (t n) ⁻¹' p (2 * n + 1) (top (t n)))ᶜ)
    have hR : R.Countable := countable_iUnion fun n ↦
      ((((hU _).2.1 _ (hp _ _)).2.1 _ (hxp _ _)).countable.image _).insert _
    obtain ⟨d, hd⟩ := hR.exists_eq_range ⟨_, mem_iUnion.mpr ⟨0, mem_insert _ _⟩⟩
    refine ⟨fun n ↦ if n = 0 then p n infty else if n % 2 = 1 then p n (top (t (n / 2))) else
      p n (d (n / 2 - 1)), fun n ↦ ?_, fun x ↦ ?_⟩
    · dsimp only
      split_ifs <;> exact hp n _
    have h0 {x : FibredLimit} (hx : x ∈ p 0 infty) : ∃ n, x ∈ (if n = 0 then p n infty else
        if n % 2 = 1 then p n (top (t (n / 2))) else p n (d (n / 2 - 1))) := ⟨0, by simpa using hx⟩
    obtain rfl | ⟨y, hy⟩ := eq_infty_or_exists x
    · exact h0 (hxp 0 _)
    by_cases hyU : fibre y ⊆ p 0 infty
    · exact h0 (hyU hy)
    obtain ⟨n, rfl⟩ := ht.subset (Or.inr hyU)
    have h1 {x : FibredLimit} (hx : x ∈ p (2 * n + 1) (top (t n))) : ∃ n, x ∈ (if n = 0 then
        p n infty else if n % 2 = 1 then p n (top (t (n / 2))) else p n (d (n / 2 - 1))) := by
      refine ⟨2 * n + 1, ?_⟩
      rw [ite_eq_right (by omega), ite_eq_left (by omega), show (2 * n + 1) / 2 = n by omega]
      exact hx
    have h2 {x : FibredLimit} (hx : x ∈ R) : ∃ n, x ∈ (if n = 0 then
        p n infty else if n % 2 = 1 then p n (top (t (n / 2))) else p n (d (n / 2 - 1))) := by
      obtain ⟨k, rfl⟩ := hd.subset hx
      refine ⟨2 * k + 2, ?_⟩
      rw [ite_eq_right (by omega), ite_eq_right (by omega), show (2 * k + 2) / 2 - 1 = k by omega]
      exact hxp _ _
    obtain rfl | rfl | ⟨a, rfl⟩ := hy
    · exact h2 (mem_iUnion.mpr ⟨n, mem_insert _ _⟩)
    · exact h1 (hxp _ _)
    · by_cases ha : leaf (t n) a ∈ p (2 * n + 1) (top (t n))
      · exact h1 ha
      · exact h2 (mem_iUnion.mpr ⟨n, Or.inr ⟨a, ha, rfl⟩⟩)
  choose! g hg hcov using key
  refine ⟨fun U n ↦ {g U n}, fun U V _ he ↦ ?_, fun U hU ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg U hU n), _, rfl⟩, ?_⟩⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hcov U hU x
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

theorem rothberger : Wins .point .one .sequence Space :=
  CopiesWithLimit.rothberger rothberger_fibredLimit

/-! ### Strong Choquet game -/

private def level : Space → ℕ
  | limit => 4
  | pt s _ => rank s

private def region : Space → Set Space
  | limit => univ
  | pt infty n => (fun s ↦ pt s n) '' univ
  | pt (base _) n => (fun s ↦ pt s n) '' {infty}ᶜ
  | pt (top y) n => (fun s ↦ pt s n) '' (insert (top y) (range (leaf y)))
  | pt (leaf y a) n => {pt (leaf y a) n}

private theorem region_mem_nhds (x : Space) : region x ∈ 𝓝 x := by
  have h {s : FibredLimit} {n : ℕ} {V : Set FibredLimit} (hV : IsOpen V) (hs : s ∈ V) :
      (fun s ↦ pt s n) '' V ∈ 𝓝 (pt s n : Space) :=
    (isOpen_image hV).mem_nhds (mem_image_of_mem _ hs)
  match x with
  | limit => exact univ_mem
  | pt infty n => exact h isOpen_univ trivial
  | pt (base y) n => exact h isOpen_compl_singleton (by simp)
  | pt (top y) n =>
    refine h ⟨fun z hz ↦ ?_, fun z hz ↦ ?_, fun h ↦ ?_⟩ (mem_insert _ _)
    · obtain h | ⟨_, h⟩ := hz <;> cases h
    · obtain h | ⟨_, h⟩ := hz
      · obtain rfl := top.inj h
        exact finite_empty.subset fun a ha ↦ ha (Or.inr ⟨a, rfl⟩)
      · cases h
    · obtain h | ⟨_, h⟩ := h <;> cases h
  | pt (leaf y a) n =>
    have := h (n := n) (isOpen_leaf y a) rfl
    rwa [image_singleton] at this

instance : StronglyChoquetSpace Space := by
  refine .of_countable_errors (K := I × ℕ) (fun p ↦ pt (base p.1) p.2) (fun p q h ↦ ?_)
    level region region_mem_nhds (fun x z hz ↦ ?_) (fun p W hW ↦ ?_) fun p V hV ↦ ?_
  · obtain ⟨h1, h2⟩ := pt.inj h
    exact Prod.ext (base.inj h1) h2
  · match x with
    | limit =>
      cases z with
      | limit => exact Or.inl rfl
      | pt s n => exact Or.inr (Or.inl (by cases s <;> simp [level, rank]))
    | pt infty n =>
      obtain ⟨s, -, rfl⟩ := hz
      cases s with
      | infty => exact Or.inl rfl
      | _ => exact Or.inr (Or.inl (by simp [level, rank]))
    | pt (base y) n =>
      obtain ⟨s, hs, rfl⟩ := hz
      cases s with
      | infty => exact (hs rfl).elim
      | base z => exact Or.inr (Or.inr ⟨⟨(y, n), rfl⟩, ⟨(z, n), rfl⟩, le_rfl⟩)
      | _ => exact Or.inr (Or.inl (by simp [level, rank]))
    | pt (top y) n =>
      obtain ⟨s, rfl | ⟨a, rfl⟩, rfl⟩ := hz
      · exact Or.inl rfl
      · exact Or.inr (Or.inl (by simp [level, rank]))
    | pt (leaf y a) n => exact Or.inl hz
  · obtain ⟨W', hW', hWo, hp⟩ := mem_nhds_iff.mp hW
    obtain ⟨-, V, hV, hyV, C, hC, h⟩ := (hWo.1 p.2).1 p.1 hp
    refine ⟨V ×ˢ {p.2}, prod_mem_nhds (hV.mem_nhds hyV) (by simp), C ×ˢ univ,
      hC.prod countable_univ, fun q hq hqC ↦ hW' ?_⟩
    have h2 : q.2 = p.2 := hq.2
    rw [h2]
    exact h q.1 hq.1 (fun h ↦ hqC ⟨h, trivial⟩) (base_mem_fibre.mpr rfl)
  · have hV' : (fun y ↦ (y, p.2)) ⁻¹' V ∈ 𝓝 p.1 :=
      (Continuous.prodMk_left p.2).continuousAt hV
    obtain ⟨O, hOV, hO, hp⟩ := mem_nhds_iff.mp hV'
    refine ⟨_, (isOpen_image (n := p.2) (isOpen_tube
      (hO.preimage CountableDeletion.continuousOut))).mem_nhds
        (mem_image_of_mem _ (mem_biUnion hp (base_mem_fibre.mpr rfl))), fun q hq ↦ ?_⟩
    obtain ⟨s, hs, h⟩ := hq
    obtain ⟨h1, h2⟩ := pt.inj h
    subst h1
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp hs
    have h1 : q.1 = z := base_mem_fibre.mp h
    have : (q.1, p.2) ∈ V := hOV (h1 ▸ hz)
    rwa [h2] at this

/-! ### Compact sets -/

theorem exists_subset_first {K : Set Space} (hK : IsCompact K) (hl : limit ∉ K) :
    ∃ m, K ⊆ first into m := by
  have ho (m : ℕ) : IsOpen (first into m) :=
    isOpen_biUnion fun n _ ↦ (isOpenEmbedding_pt n).isOpen_range
  refine hK.elim_directed_cover _ ho (fun x hx ↦ ?_) (directed_of_isDirected_le fun a b hab ↦
    biUnion_subset_biUnion_left (Iio_subset_Iio hab))
  cases x with
  | limit => exact (hl hx).elim
  | pt s n => exact mem_iUnion.mpr ⟨n + 1, pt_mem_first.mpr n.lt_succ_self⟩

theorem isCompact_trace {K : Set Space} (hK : IsCompact K) (n : ℕ) :
    IsCompact {s | pt s n ∈ K} := (isClosedEmbedding_pt n).isCompact_preimage hK

private theorem eq_iUnion {K : Set Space} {m : ℕ} (h : K ⊆ first into m) :
    K = ⋃ n ∈ Iio m, (fun s ↦ pt s n) '' {s | pt s n ∈ K} := by
  ext x
  refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨n, hn, s, rfl⟩ := mem_iUnion₂.mp (h hx)
    exact mem_biUnion hn ⟨s, hx, rfl⟩
  · obtain ⟨n, -, s, hs, rfl⟩ := mem_iUnion₂.mp hx
    exact hs

instance : WellFilteredSpace Space := by
  refine .of_rank level 4 (fun x ↦ ?_) fun K hK n hn ↦ ?_
  · cases x with
    | limit => exact le_rfl
    | pt s n => cases s <;> simp [level, rank]
  by_cases hl : limit ∈ K
  · refine (finite_singleton limit).subset fun x hx ↦ ?_
    have h4 : 4 ≤ n := hn _ hl
    obtain ⟨-, hx⟩ := hx
    cases x with
    | limit => rfl
    | pt s k =>
      have : rank s ≤ 3 := by cases s <;> simp [rank]
      change rank s = n at hx
      omega
  obtain ⟨m, hm⟩ := exists_subset_first hK hl
  refine ((finite_Iio m).biUnion fun k _ ↦ (finite_rank (isCompact_trace hK k)
    fun s hs ↦ hn _ hs).image fun s ↦ (pt s k : Space)).subset fun x hx ↦ ?_
  obtain ⟨k, hk, s, rfl⟩ := mem_iUnion₂.mp (hm hx.1)
  exact mem_biUnion hk ⟨s, hx, rfl⟩

instance : CoherentSpace Space := by
  have key {K L : Set Space} (hK : IsCompact K) (hL : IsCompact L) (h : limit ∉ K ∩ L) :
      IsCompact (K ∩ L) := by
    have hsub : ∃ m, K ∩ L ⊆ first into m := by
      by_cases hl : limit ∈ K
      · exact (exists_subset_first hL fun h' ↦ h ⟨hl, h'⟩).imp fun _ ↦ inter_subset_right.trans
      · exact (exists_subset_first hK hl).imp fun _ ↦ inter_subset_left.trans
    obtain ⟨m, hm⟩ := hsub
    rw [eq_iUnion hm]
    exact (finite_Iio m).isCompact_biUnion fun n _ ↦
      (isCompact_inter (isCompact_trace hK n) (isCompact_trace hL n)).image (continuous_pt n)
  refine ⟨fun K L hK _ hL _ ↦ ?_⟩
  by_cases h : limit ∈ K ∩ L
  · refine isCompact_of_sdiff h fun U hU hl ↦ ?_
    have he : (K ∩ L) \ U = (K \ U) ∩ (L \ U) := by
      ext
      simp only [Set.mem_sdiff, mem_inter_iff]
      tauto
    rw [he]
    exact key (hK.diff hU) (hL.diff hU) fun h ↦ h.1.2 hl
  · exact key hK hL h

/-! ### Semiregularity -/

private def isolated : Set Space := {x | ∃ s ∈ leaves, ∃ n, x = pt s n}

private theorem mem_closure_isolated {M : Set Space} {s : FibredLimit} {n : ℕ}
    {N : Set FibredLimit} (h : s ∈ closure (leaves \ N)) (hN : ∀ s, pt s n ∈ M → s ∈ N) :
    pt s n ∈ closure (isolated \ M) := by
  refine (continuous_pt (j := into) n).closure_preimage_subset _ (closure_mono ?_ h)
  exact fun t ht ↦ ⟨⟨t, ht.1, n, rfl⟩, fun h ↦ ht.2 (hN t h)⟩

instance : SemiregularSpace Space := by
  refine semiregularSpace_of_isolated isolated ?_ fun x U hU hx ↦ ?_
  · rintro _ ⟨s, hs, n, rfl⟩
    simpa using isOpen_image (j := into) (n := n) (isOpen_of_mem_leaves hs)
  cases x with
  | pt s n =>
    obtain ⟨M, hM, hsM, hMU, hc⟩ := exists_isOpen_closure s (hU.1 n) hx
    refine ⟨_, isOpen_image hM, mem_image_of_mem _ hsM, image_subset_iff.mpr hMU, fun c hc' ↦ ?_⟩
    have hrow {k : ℕ} (hk : k ≠ n) (s : FibredLimit) :
        (pt s k : Space) ∉ (fun s ↦ pt s n) '' M := fun ⟨_, _, h⟩ ↦ hk (pt.inj h).2.symm
    cases c with
    | limit =>
      refine mem_closure_iff.mpr fun W hW hl ↦ ?_
      obtain ⟨N, hN, m, hm⟩ := hW.2 hl (CountableDeletion.mk 0)
      obtain ⟨e, heN, he⟩ := mem_closure_iff_nhds.mp (mem_closure_leaves _) N hN
      exact ⟨pt e (max m (n + 1)), hm _ (le_max_left _ _) _ heN, ⟨e, he, _, rfl⟩,
        hrow (by omega) e⟩
    | pt t k =>
      by_cases hk : k = n
      · subst hk
        exact mem_closure_isolated (hc t hc') fun s ⟨_, hs, h⟩ ↦ (pt.inj h).1 ▸ hs
      · exact mem_closure_isolated (N := ∅) (by simpa using mem_closure_leaves t)
          fun s h ↦ (hrow hk s h).elim
  | limit =>
    have hbox (y : I) : ∃ M : Set FibredLimit, ∃ m : ℕ, IsOpen M ∧ base y ∈ M ∧
        (∀ n ≥ m, ∀ s ∈ M, pt s n ∈ U) ∧ (∀ z ≠ y, ∀ a, leaf z a ∈ M →
          (∀ n ≥ m, ∀ s ∈ fibre z, pt s n ∈ U) ∧ z ∉ grid) ∧ {a | leaf y a ∉ M}.Infinite := by
      obtain ⟨N, hN, m, hm⟩ := hU.2 hx (CountableDeletion.mk y)
      obtain ⟨N', hN', hNo, hy⟩ := mem_nhds_iff.mp hN
      obtain ⟨M, hM, hyM, hMN, hz, hinf⟩ := exists_box hNo hy countable_grid
      exact ⟨M, m, hM, hyM, fun n hn s hs ↦ hm n hn s (hN' (hMN hs)), fun z hzy a ha ↦
        ⟨fun n hn s hs ↦ hm n hn s (hN' ((hz z hzy a ha).1 hs)), (hz z hzy a ha).2⟩, hinf⟩
    choose B m hB hyB hBU hBz hinf using hbox
    let M : Set Space := insert limit {x | ∃ y, ∃ n ≥ m y, ∃ s ∈ B y, x = pt s n}
    have hMpt {s : FibredLimit} {n : ℕ} : pt s n ∈ M ↔ ∃ y, m y ≤ n ∧ s ∈ B y := by
      constructor
      · rintro (h | ⟨y, k, hk, t, ht, h⟩)
        · cases h
        · obtain ⟨rfl, rfl⟩ := pt.inj h
          exact ⟨y, hk, ht⟩
      · exact fun ⟨y, hy, hs⟩ ↦ Or.inr ⟨y, n, hy, s, hs, rfl⟩
    have hMU : M ⊆ U := by
      rintro x (rfl | ⟨y, n, hn, s, hs, rfl⟩)
      exacts [hx, hBU y n hn s hs]
    refine ⟨M, ⟨fun n ↦ ?_, fun _ y ↦ ⟨B y, (hB y).mem_nhds (hyB y), m y, fun n hn s hs ↦
      hMpt.mpr ⟨y, hn, hs⟩⟩⟩, mem_insert _ _, hMU, fun c hc ↦ ?_⟩
    · have : {s | pt s n ∈ M} = ⋃ y ∈ {y | m y ≤ n}, B y := by
        ext s
        simp only [mem_iUnion₂, mem_ofPred_eq, exists_prop]
        exact hMpt
      rw [this]
      exact isOpen_biUnion fun y _ ↦ hB y
    cases c with
    | limit => exact (hc hx).elim
    | pt t n =>
      refine mem_closure_isolated (N := {s | pt s n ∈ M}) ?_ fun _ h ↦ h
      have hout {z : I} {a : ℝ} (h : leaf z a ∉ {s | pt s n ∈ M}) :
          leaf z a ∈ leaves \ {s | pt s n ∈ M} := ⟨⟨z, a, rfl⟩, h⟩
      cases t with
      | leaf z a => exact subset_closure (hout fun h ↦ hc (hMU h))
      | base z =>
        refine mem_closure_base (countable_empty.mono fun a ha ↦ ha (hout fun h ↦ ?_))
        obtain ⟨y, hy, h⟩ := hMpt.mp h
        by_cases hzy : z = y
        · exact hc (hzy ▸ hBU y n hy _ (hyB y))
        · exact hc ((hBz y z hzy a h).1 n hy _ (base_mem_fibre.mpr rfl))
      | top z =>
        refine mem_closure_top ((hinf z).mono fun a ha ↦ hout fun h ↦ ?_)
        obtain ⟨y, hy, h⟩ := hMpt.mp h
        by_cases hzy : z = y
        · exact ha (hzy ▸ h)
        · exact hc ((hBz y z hzy a h).1 n hy _ (top_mem_fibre.mpr rfl))
      | infty =>
        refine mem_closure_infty (infinite_grid.mono fun z hz ↦ ?_)
        obtain ⟨a, ha⟩ := (hinf z).nonempty
        refine ⟨a, hout fun h ↦ ?_⟩
        obtain ⟨y, hy, h⟩ := hMpt.mp h
        by_cases hzy : z = y
        · exact ha (hzy ▸ h)
        · exact (hBz y z hzy a h).2 hz

/-! ### Properties that fail -/

private def row : Set Space := (fun s ↦ pt s 0) '' (leaf 0 '' univ)

private theorem isOpen_of_subset_row {A : Set Space} (hA : A ⊆ row) : IsOpen A := by
  obtain ⟨C, hC, rfl⟩ := subset_image_iff.mp hA
  obtain ⟨D, -, rfl⟩ := subset_image_iff.mp hC
  refine isOpen_image ?_
  rw [← biUnion_of_singleton (leaf 0 '' D)]
  refine isOpen_biUnion fun s hs ↦ ?_
  obtain ⟨a, -, rfl⟩ := hs
  exact isOpen_leaf 0 a

private theorem finite_row_sdiff {U : Set Space} (hU : IsOpen U) (h : pt (top 0) 0 ∈ U) :
    (row \ U).Finite := by
  refine ((((hU.1 0).2.1 0 h).image (leaf 0)).image fun s ↦ pt s 0).subset ?_
  rintro _ ⟨⟨_, ⟨a, -, rfl⟩, rfl⟩, hs⟩
  exact mem_image_of_mem _ (mem_image_of_mem _ hs)

private theorem not_isClosed_row : ¬IsClosed (insert (pt (top 0) 0) row) := fun h ↦ by
  have h0 : (pt (base 0) 0 : Space) ∉ insert (pt (top 0) 0) row := by
    rintro (h | ⟨_, ⟨a, -, rfl⟩, h⟩) <;> cases (pt.inj h).1
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp
    (mem_closure_base (S := leaf 0 '' univ) (y := 0) (by
      rw [preimage_image_eq _ (leaf_injective 0)]
      simp)) _ (h.isOpen_compl.1 0) h0
  exact ha (Or.inr (mem_image_of_mem _ ha'))

theorem not_kcSpace : ¬KCSpace Space := fun _ ↦ by
  refine not_isClosed_row (KCSpace.isClosed_of_isCompact _ ?_)
  refine isCompact_of_sdiff (mem_insert _ _) fun U hU h ↦ ?_
  refine ((finite_row_sdiff hU h).subset ?_).isCompact
  rintro x ⟨rfl | hx, hxU⟩
  exacts [(hxU h).elim, ⟨hx, hxU⟩]

/-- The isolated points over one point of the interval in one copy, with their point at infinity,
form a nonclosed retract. -/
theorem not_closedRetracts : ¬ClosedRetracts Space := fun h ↦ by
  classical
  let f (x : Space) : Space := if x ∈ row then x else pt (top 0) 0
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hU ↦ ?_
    by_cases hi : pt (top 0) 0 ∈ U
    · convert (finite_row_sdiff hU hi).isClosed.isOpen_compl using 1
      ext x
      by_cases hx : x ∈ row <;> simp [f, hx, hi]
    · refine isOpen_of_subset_row fun x hx ↦ ?_
      by_contra hxB
      simp only [mem_preimage, f, hxB, ite_false] at hx
      exact hi hx
  refine not_isClosed_row (h.out _ f hf (fun x ↦ ?_) ?_)
  · by_cases hx : x ∈ row
    · simp only [f, hx, ite_true]
      exact Or.inr hx
    · simp only [f, hx, ite_false]
      exact Or.inl rfl
  · rintro x (rfl | hx)
    · change (if _ then _ else _) = _
      split_ifs <;> rfl
    · simp only [f, hx, ite_true, id]

theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace Space :=
  have : Nonempty FibredLimit := ⟨infty⟩
  CopiesWithLimit.not_nowhereLocallyCompactSpace

private def ring (n : ℕ) : Set Base :=
  CountableDeletion.out ⁻¹' {x | (1 : ℝ) / (n + 2) ≤ x ∧ (x : ℝ) ≤ 1 / (n + 1)}

private theorem isClosed_ring (n : ℕ) : IsClosed (ring n) := by
  refine IsClosed.preimage CountableDeletion.continuousOut ?_
  exact (isClosed_le continuous_const continuous_subtypeVal).inter
    (isClosed_le continuous_subtypeVal continuous_const)

private theorem exists_ring {U : Set Base} (hU : IsOpen U) (h : CountableDeletion.mk 0 ∈ U) :
    ∃ m, ∀ n ≥ m, (ring n ∩ U).Nonempty := by
  obtain ⟨V, hV, h0, C, hC, hVC⟩ := hU _ h
  obtain ⟨e, he, hb⟩ := Metric.isOpen_iff.mp hV _ h0
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt he
  refine ⟨m, fun n hn ↦ ?_⟩
  have hn2 : (0 : ℝ) < n + 1 := by positivity
  have hlt : (1 : ℝ) / (n + 2) < 1 / (n + 1) := one_div_lt_one_div_of_lt hn2 (by linarith)
  have hle1 : (1 : ℝ) / (n + 1) ≤ 1 := by
    rw [div_le_one hn2]
    linarith [n.cast_nonneg (α := ℝ)]
  have hle : (1 : ℝ) / (n + 1) ≤ 1 / (m + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  have hpos : (0 : ℝ) < 1 / (n + 2) := by positivity
  obtain ⟨y, hy, hyC⟩ : ∃ y ∈ Icc ((1 : ℝ) / (n + 2)) (1 / (n + 1)), y ∉ Subtype.val '' C := by
    by_contra! hs
    have := (hC.image Subtype.val).mono hs
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Icc_real hlt, ← not_lt] at this
    exact this Cardinal.aleph0_lt_continuum
  let x : I := ⟨y, hpos.le.trans hy.1, hy.2.trans hle1⟩
  refine ⟨CountableDeletion.mk x, hy, hVC _ (hb ?_) fun h ↦ hyC ⟨x, h, rfl⟩⟩
  rw [Metric.mem_ball, Subtype.dist_eq]
  change |y - 0| < e
  rw [sub_zero, abs_of_nonneg (hpos.le.trans hy.1)]
  exact (hy.2.trans hle).trans_lt hm

theorem not_locallyCompactSpace : ¬LocallyCompactSpace Space := by
  refine CopiesWithLimit.not_locallyCompactSpace isInducing_into.continuous into_injective
    avoids_into (z := CountableDeletion.mk 0) fun h ↦ ?_
  obtain ⟨m, hm⟩ := exists_ring h rfl
  obtain ⟨x, hx, h⟩ := hm m le_rfl
  obtain rfl : x = CountableDeletion.mk 0 := mem_singleton_iff.mp h
  have h1 : (1 : ℝ) / (m + 2) ≤ 0 := hx.1
  exact absurd h1 (not_le.mpr (by positivity))

theorem not_compactlyCoherentSpace : ¬CompactlyCoherentSpace Space := fun _ ↦ by
  let R (n : ℕ) : Set FibredLimit := (⋃ y ∈ (ring n)ᶜ, fibre y)ᶜ
  have hRmem {n : ℕ} {y : Base} : into y ∈ R n ↔ y ∈ ring n := by
    refine ⟨fun h ↦ ?_, fun h h' ↦ ?_⟩
    · by_contra hy
      exact h (mem_biUnion (show y ∈ (ring n)ᶜ from hy) (base_mem_fibre.mpr rfl))
    · obtain ⟨z, hz, h'⟩ := mem_iUnion₂.mp h'
      exact hz ((base_mem_fibre.mp h' : y = z) ▸ h)
  let A : Set Space := {x | ∃ n, ∃ s ∈ R n, x = pt s n}
  have hAn (n : ℕ) : {s | (pt s n : Space) ∈ A} = R n := by
    ext s
    constructor
    · rintro ⟨k, t, ht, h⟩
      obtain ⟨rfl, rfl⟩ := pt.inj h
      exact ht
    · exact fun hs ↦ ⟨n, s, hs, rfl⟩
  have hR (n : ℕ) : IsClosed (R n) := (isOpen_tube (isClosed_ring n).isOpen_compl).isClosed_compl
  have hlim : limit ∉ A := by
    rintro ⟨n, s, -, h⟩
    cases h
  have hfin (y : Base) : ∃ m, ∀ n ≥ m, into y ∉ R n := by
    by_contra! hn
    obtain ⟨n, -, hx⟩ := hn 0
    obtain ⟨k, hk, hy⟩ := hn (n + 2)
    have h1 : (1 : ℝ) / (n + 2) ≤ 1 / (k + 1) := (hRmem.mp hx).1.trans (hRmem.mp hy).2
    have h2 : (n : ℝ) + 2 < k + 1 := by exact_mod_cast Nat.lt_succ_of_le hk
    exact h1.not_gt (one_div_lt_one_div_of_lt (by positivity) h2)
  have hA : IsClosed A := by
    refine (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hK ↦ ?_
    obtain ⟨m, F, hF, hs⟩ := exists_subset_tail avoids_into hK
    choose q hq using hfin
    obtain ⟨M, hM⟩ := (hF.image q).bddAbove
    have hc : IsClosed (A ∩ first into (max m (M + 1))) := by
      refine CopiesWithLimit.isClosed_iff.mpr ⟨fun n ↦ ?_, fun _ z ↦
        ⟨univ, univ_mem, max m (M + 1), fun n hn s _ h ↦ ?_⟩⟩
      · by_cases hn : n < max m (M + 1)
        · convert hR n using 1
          rw [← hAn]
          ext s
          exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, pt_mem_first.mpr hn⟩⟩
        · have he : {s | (pt s n : Space) ∈ A ∩ first into (max m (M + 1))} = ∅ :=
            eq_empty_of_forall_notMem fun s h ↦ hn (pt_mem_first.mp h.2)
          rw [he]
          exact isClosed_empty
      · exact (pt_mem_first.mp h.2).not_ge hn
    convert hc.preimage continuous_subtypeVal using 1
    ext ⟨x, hx⟩
    refine ⟨fun h ↦ ⟨h, ?_⟩, fun h ↦ h.1⟩
    rcases hs hx with rfl | h' | ⟨z, hz, n, rfl⟩
    · exact (hlim h).elim
    · exact biUnion_subset_biUnion_left (Iio_subset_Iio (le_max_left _ _)) h'
    · refine pt_mem_first.mpr (not_le.mp fun hn ↦ ?_)
      refine hq z n ?_ (hAn n ▸ h)
      exact (hM (mem_image_of_mem q hz)).trans (by omega)
  obtain ⟨N, hN, m, hm⟩ := hA.isOpen_compl.2 hlim (CountableDeletion.mk 0)
  obtain ⟨k, hk⟩ := exists_ring (isOpen_interior.preimage isInducing_into.continuous)
    (mem_interior_iff_mem_nhds.mpr hN)
  obtain ⟨z, hz, hzN⟩ := hk (max m k) (le_max_right _ _)
  exact hm (max m k) (le_max_left _ _) _ (interior_subset hzN) ⟨_, _, hRmem.mpr hz, rfl⟩

end FibredLimitCopies

end TopologyByExample
