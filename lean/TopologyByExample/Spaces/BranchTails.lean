/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace

/-!
# Branch tails on rows indexed by finite words

Each branch determines one closed tail in each of its rows. Different
branches share only finitely many rows. Each partial section is compact.
A discrete subspace must be such a partial section, hence finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.BranchTails

/-- Finite words of natural numbers. -/
abbrev Row := Σ n : ℕ, Fin n → ℕ

/-- A point is a row and a height. -/
structure Space where
  /-- A finite word. -/
  row : Row
  /-- The height in its row. -/
  ht : ℕ

instance : Countable Space :=
  Injective.countable (f := fun x : Space ↦ (x.row, x.ht)) (by
    rintro ⟨r, m⟩ ⟨s, n⟩ he
    simpa using he)

instance : Nontrivial Space :=
  ⟨⟨⟨0, Fin.elim0⟩, 0⟩, ⟨⟨0, Fin.elim0⟩, 1⟩, fun h ↦ Nat.zero_ne_one (congrArg Space.ht h)⟩

/-- Row of length n along a given branch. -/
def word (b : ℕ → ℕ) (n : ℕ) : Row := ⟨n, fun i ↦ b i⟩

/-- The branch tail uses the next letter as its height cutoff. -/
def tail (b : ℕ → ℕ) : Set Space :=
  {x | ∃ n, x.row = word b n ∧ b n ≤ x.ht}

instance : TopologicalSpace Space where
  IsOpen U := (∀ x y : Space, x ∈ U → y.row = x.row → y.ht ≤ x.ht → y ∈ U) ∧
    ∀ x ∈ U, ∃ (R : Set Row) (B : Set (ℕ → ℕ)), R.Finite ∧ B.Finite ∧
      (∀ b ∈ B, x ∉ tail b) ∧ ∀ y ∉ U, y.row ∈ R ∨ ∃ b ∈ B, y ∈ tail b
  isOpen_univ := ⟨fun _ _ _ _ _ ↦ trivial, fun _ _ ↦
    ⟨∅, ∅, finite_empty, finite_empty, by simp, by simp⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun x y h he hl ↦ ⟨hu.1 x y h.1 he hl, hv.1 x y h.2 he hl⟩, fun x hx ↦ ?_⟩
    obtain ⟨R, B, hr, hb, hm, hu'⟩ := hu.2 x hx.1
    obtain ⟨S, C, hs, hc, hn, hv'⟩ := hv.2 x hx.2
    refine ⟨R ∪ S, B ∪ C, hr.union hs, hb.union hc,
      fun b h ↦ h.elim (hm b) (hn b), fun y hy ↦ ?_⟩
    by_cases h : y ∈ U
    · rcases hv' y (fun hv ↦ hy ⟨h, hv⟩) with hs | ⟨c, hc, ht⟩
      · exact .inl (.inr hs)
      exact .inr ⟨c, .inr hc, ht⟩
    rcases hu' y h with hr | ⟨b, hb, ht⟩
    · exact .inl (.inl hr)
    exact .inr ⟨b, .inl hb, ht⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro x y ⟨U, hU, hx⟩ he hl
      exact ⟨U, hU, (hs U hU).1 x y hx he hl⟩
    rintro x ⟨U, hU, hx⟩
    obtain ⟨R, B, hr, hb, hm, hu⟩ := (hs U hU).2 x hx
    exact ⟨R, B, hr, hb, hm, fun y hy ↦ hu y (fun h ↦ hy ⟨U, hU, h⟩)⟩

/-- Every branch tail is closed. -/
theorem isClosed_tail (b : ℕ → ℕ) : IsClosed (tail b) := by
  rw [← isOpen_compl_iff]
  constructor
  · rintro x y hx he hl ⟨n, hn, hm⟩
    exact hx ⟨n, he.symm.trans hn, hm.trans hl⟩
  intro x hx
  refine ⟨∅, {b}, finite_empty, finite_singleton _, forall_mem_singleton.mpr hx, fun y hy ↦ ?_⟩
  exact .inr ⟨b, rfl, not_not.mp hy⟩

/-- Different branches can share only finitely many rows. -/
theorem finite_overlap {b c : ℕ → ℕ} (h : b ≠ c) :
    (Space.row '' (tail b ∩ tail c)).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  refine ((finite_Iic i).image (word b)).subset ?_
  rintro _ ⟨x, ⟨⟨n, hn, _⟩, m, hm, _⟩, rfl⟩
  refine ⟨n, ?_, hn.symm⟩
  have he : word b n = word c m := hn.symm.trans hm
  have hnm : n = m := congrArg Sigma.fst he
  subst m
  change n ≤ i
  by_contra! hni
  have hfn : (fun j : Fin n ↦ b j) = (fun j : Fin n ↦ c j) :=
    eq_of_heq (Sigma.mk.inj he).2
  exact hi (congrFun hfn ⟨i, hni⟩)

/-- Outside finitely many rows a branch tail can be covered by
finitely many others only by including the branch itself. -/
theorem finite_missed {U : Set Space} {R : Set Row} {B : Set (ℕ → ℕ)}
    (hr : R.Finite) (hb : B.Finite)
    (hu : ∀ y ∉ U, y.row ∈ R ∨ ∃ c ∈ B, y ∈ tail c)
    {b : ℕ → ℕ} (h : b ∉ B) : (Space.row '' (tail b \ U)).Finite := by
  refine (hr.union (hb.biUnion (t := fun c ↦ Space.row '' (tail b ∩ tail c))
    fun c hc ↦ finite_overlap (show b ≠ c from fun e ↦ h (e.symm ▸ hc)))).subset ?_
  rintro _ ⟨x, ⟨hx, hx'⟩, rfl⟩
  rcases hu x hx' with he | ⟨c, hc, he⟩
  · exact .inl he
  exact .inr (mem_iUnion₂.mpr ⟨c, hc, x, ⟨hx, he⟩, rfl⟩)

private theorem compact_of_remainder {K : Set Space}
    (h : ∀ x ∈ K, ∀ U : Set Space, IsOpen U → x ∈ U →
      ∃ L ⊆ K, IsCompact L ∧ K \ U ⊆ L) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hx)
  obtain ⟨L, hl, hk, hs⟩ := h x hx _ (ho i) hi
  obtain ⟨s, hs'⟩ := hk.elim_finite_subcover U ho (hl.trans hu)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases hm : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self .., hm⟩
  obtain ⟨j, hj, hm'⟩ := mem_iUnion₂.mp (hs' (hs ⟨hy, hm⟩))
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hm'⟩

/-- Every set meeting each row at most once is compact. -/
theorem compact_section {K : Set Space} (hk : InjOn Space.row K) : IsCompact K := by
  have hc (b : ℕ → ℕ) : IsCompact (K ∩ tail b) := by
    refine compact_of_remainder fun x hx U ho hu ↦ ?_
    obtain ⟨R, B, hr, hb, hm, hs⟩ := ho.2 x hu
    have hf := finite_missed hr hb hs (show b ∉ B from fun h ↦ hm b h hx.2)
    refine ⟨_, sdiff_subset, Set.Finite.isCompact ?_, Subset.rfl⟩
    apply (finite_image_iff (hk.mono (sdiff_subset.trans inter_subset_left))).mp
    exact hf.subset (image_mono fun y hy ↦ ⟨hy.1.2, hy.2⟩)
  refine compact_of_remainder fun x _ U ho hu ↦ ?_
  obtain ⟨R, B, hr, hb, -, hs⟩ := ho.2 x hu
  have hf : (K ∩ Space.row ⁻¹' R).Finite := by
    apply (finite_image_iff (hk.mono inter_subset_left)).mp
    exact hr.subset (image_subset_iff.mpr inter_subset_right)
  refine ⟨(K ∩ Space.row ⁻¹' R) ∪ ⋃ b ∈ B, K ∩ tail b, ?_,
    hf.isCompact.union (hb.isCompact_biUnion fun b _ ↦ hc b), ?_⟩
  · exact union_subset inter_subset_left (iUnion₂_subset fun _ _ ↦ inter_subset_left)
  intro y hy
  rcases hs y hy.2 with hm | ⟨b, hm, ht⟩
  · exact .inl ⟨hy.1, hm⟩
  exact .inr (mem_iUnion₂.mpr ⟨b, hm, hy.1, ht⟩)

/-- Open sets are lower within a row, so discrete sets must be partial sections. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Space := by
  constructor
  intro D hd
  have aux {x y : Space} (hx : x ∈ D) (hy : y ∈ D)
      (he : x.row = y.row) (hl : x.ht ≤ y.ht) : x = y := by
    obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
    exact hu.le ⟨ho.1 y x (hu.ge (mem_singleton _)).1 he hl, hx⟩
  refine (compact_section ?_).finite hd
  intro x hx y hy he
  rcases le_total x.ht y.ht with hl | hl
  · exact aux hx hy he hl
  exact (aux hy hx he.symm hl).symm

end TopologyByExample.BranchTails
