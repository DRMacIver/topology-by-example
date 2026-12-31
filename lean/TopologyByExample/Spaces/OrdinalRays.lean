/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Spaces.OmegaOne

/-!
# Coarsenings of the countable ordinals with unique sequential limits

Each neighbourhood of an ordinal covers its predecessors apart from a set
with only finitely many possible accumulation points. Outside a specified
set of ordinals every neighbourhood must also contain a final segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalRays

open Set Filter Topology TopologicalSpace

/-- Outside any open set containing some fixed finite set, only finitely
many points of the exceptional set remain. -/
def Sparse (S : Set OmegaOne) : Prop :=
  ∃ F : Set OmegaOne, F.Finite ∧ ∀ U, IsOpen U → F ⊆ U → (S \ U).Finite

theorem sparse_finite {F : Set OmegaOne} (hf : F.Finite) : Sparse F :=
  ⟨∅, finite_empty, fun _ _ _ ↦ hf.sdiff⟩

theorem Sparse.union {S T : Set OmegaOne} (hs : Sparse S) (ht : Sparse T) : Sparse (S ∪ T) := by
  obtain ⟨F, hf, h⟩ := hs
  obtain ⟨G, hg, k⟩ := ht
  refine ⟨F ∪ G, hf.union hg, fun U hu hs ↦ ?_⟩
  rw [union_sdiff_distrib]
  exact (h U hu (subset_union_left.trans hs)).union (k U hu (subset_union_right.trans hs))

theorem sparse_sequence {f : ℕ → OmegaOne} {p : OmegaOne} (h : Tendsto f atTop (𝓝 p)) :
    Sparse (insert p (range f)) := by
  refine ⟨{p}, finite_singleton _, fun U hu hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := eventually_atTop.1 (h.eventually (hu.mem_nhds (hp (mem_singleton p))))
  refine ((finite_Iio n).image f).subset ?_
  rintro x ⟨rfl | ⟨i, rfl⟩, hx⟩
  · exact (hx (hp (mem_singleton _))).elim
  exact ⟨i, lt_of_not_ge fun hi ↦ hx (hn i hi), rfl⟩

/-- The ordinals in B admit bounded neighbourhoods. -/
def Space (_B : Set OmegaOne) := OmegaOne

/-- Transport from the order topology to the coarsening. -/
def point (B : Set OmegaOne) : OmegaOne → Space B := id

/-- Return the ordinal underlying a point. -/
def ord {B : Set OmegaOne} : Space B → OmegaOne := id

variable {B : Set OmegaOne}

@[simp] theorem ord_point (x : OmegaOne) : ord (point B x) = x := rfl
@[simp] theorem point_ord (x : Space B) : point B (ord x) = x := rfl

instance (B : Set OmegaOne) : TopologicalSpace (Space B) where
  IsOpen U := IsOpen (point B ⁻¹' U) ∧ ∀ x : OmegaOne, point B x ∈ U →
    (∃ S, Sparse S ∧ Iic x \ S ⊆ point B ⁻¹' U) ∧
      (x ∉ B → ∃ y, Ioi y ⊆ point B ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun x _ ↦ ⟨⟨∅, sparse_finite finite_empty, subset_univ _⟩,
    fun _ ↦ ⟨x, subset_univ _⟩⟩⟩
  isOpen_inter _ _ h k := by
    refine ⟨h.1.inter k.1, fun x hx ↦ ?_⟩
    obtain ⟨⟨S, hs, hS⟩, u⟩ := h.2 x hx.1
    obtain ⟨⟨T, ht, hT⟩, v⟩ := k.2 x hx.2
    refine ⟨⟨S ∪ T, hs.union ht, fun y hy ↦ ⟨hS ⟨hy.1, fun z ↦ hy.2 (.inl z)⟩,
      hT ⟨hy.1, fun z ↦ hy.2 (.inr z)⟩⟩⟩, fun hb ↦ ?_⟩
    obtain ⟨i, hi⟩ := u hb
    obtain ⟨j, hj⟩ := v hb
    exact ⟨max i j, fun _ hy ↦ ⟨hi (lt_of_le_of_lt (le_max_left i j) hy),
      hj (lt_of_le_of_lt (le_max_right i j) hy)⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro x ⟨U, hu, hx⟩
    obtain ⟨⟨T, ht, hT⟩, hB⟩ := (h U hu).2 x hx
    exact ⟨⟨T, ht, fun _ hy ↦ mem_sUnion_of_mem (hT hy) hu⟩, fun hb ↦
      let ⟨i, hi⟩ := hB hb
      ⟨i, fun _ hy ↦ mem_sUnion_of_mem (hi hy) hu⟩⟩

theorem continuous_point (B : Set OmegaOne) : Continuous (point B) :=
  continuous_def.mpr fun _ h ↦ h.1

theorem closed_of_sparse {S : Set OmegaOne} (hs : IsCompact S) (ht : Sparse S) :
    IsClosed (ord (B := B) ⁻¹' S) := by
  obtain ⟨i, hi⟩ := hs.bddAbove
  refine isOpen_compl_iff.mp ⟨hs.isClosed.isOpen_compl, fun _ _ ↦
    ⟨⟨S, ht, fun _ hy ↦ hy.2⟩, fun _ ↦ ⟨i, fun y hy h ↦ ?_⟩⟩⟩
  exact (not_lt_of_ge (hi h)) hy

theorem compare_limits {f : ℕ → Space B} {x : Space B} {p : OmegaOne}
    (hx : Tendsto f atTop (𝓝 x)) (hp : Tendsto (ord ∘ f) atTop (𝓝 p)) : ord x = p := by
  by_contra h
  obtain ⟨n, hn⟩ := eventually_atTop.mp (hp.eventually
    (isClosed_singleton.isOpen_compl.mem_nhds (show p ∈ ({ord x} : Set OmegaOne)ᶜ from Ne.symm h)))
  have ht := hp.comp (tendsto_add_atTop_nat n)
  have hc := closed_of_sparse (B := B) ht.isCompact_insert_range (sparse_sequence ht)
  have hm : ord x ∈ insert p (range ((ord ∘ f) ∘ fun i ↦ i + n)) :=
    hc.mem_of_tendsto (hx.comp (tendsto_add_atTop_nat n))
      (.of_forall fun i ↦ mem_insert_of_mem _ (mem_range_self i))
  obtain rfl | ⟨i, hi⟩ := hm
  · exact h rfl
  exact hn (i + n) (Nat.le_add_left _ _) hi

theorem unique (B : Set OmegaOne) : UniqueSequentialLimitsSpace (Space B) := by
  refine ⟨fun {f x y} hx hy ↦ ?_⟩
  obtain ⟨p, g, hg, h⟩ := SeqCompactSpace.tendsto_subseq (ord ∘ f)
  exact (compare_limits (hx.comp hg.tendsto_atTop) h).trans
    (compare_limits (hy.comp hg.tendsto_atTop) h).symm

private theorem step {A : Set OmegaOne} (ha : ¬A.Countable) (x : OmegaOne) :
    ∃ y, x < y ∧ (A ∩ Ioc x y).Infinite := by
  have ht : (A ∩ Ioi x).Infinite := by
    intro hf
    apply ha
    exact ((OmegaOne.countable_Iic x).union hf.countable).mono fun i hi ↦
      (le_or_gt i x).imp id fun h ↦ ⟨hi, h⟩
  obtain ⟨C, hc, hcount, hinf⟩ := ht.exists_subset_countable_infinite
  obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable hcount
  obtain ⟨i, hi⟩ := hinf.nonempty
  exact ⟨y, (hc hi).2.trans_le (hy hi), hinf.mono fun j hj ↦
    ⟨(hc hj).1, (hc hj).2, hy hj⟩⟩

private theorem not_sparse {A : Set OmegaOne} (ha : ¬A.Countable) :
    ∃ b : OmegaOne, ∀ S, Sparse S → ¬ A ∩ Iic b ⊆ S := by
  choose f hf hi using step ha
  let a : ℕ → OmegaOne := Nat.rec ⊥ fun _ x ↦ f x
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hf (a n)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨b, ?_⟩
  rintro S ⟨F, hF, h⟩ hs
  have meet (n : ℕ) : ∃ x ∈ F, x ∈ Ioc (a n) (a (n + 1)) := by
    by_contra hn
    have ho : IsOpen (Ioc (a n) (a (n + 1)))ᶜ :=
      (show IsClosed (Ioc (a n) (a (n + 1))) from
        (show IsClosed (Ioi (a n)) by
          rw [← compl_Iic]
          exact (OmegaOne.isOpen_Iic _).isClosed_compl).inter isClosed_Iic).isOpen_compl
    refine (hi (a n)) ((h _ ho (fun x hx h' ↦ hn ⟨x, hx, h'⟩)).subset ?_)
    exact fun x hx ↦ ⟨hs ⟨hx.1, hx.2.2.trans (hb (mem_range_self (n + 1)))⟩,
      fun hu ↦ hu hx.2⟩
  choose g hg hgt using meet
  have hg' : StrictMono g := fun i j hij ↦
    ((hgt i).2.trans (hmono.monotone hij)).trans_lt (hgt j).1
  exact (infinite_range_of_injective hg'.injective) (hF.subset (range_subset_iff.mpr hg))

/-- A bounded part of an uncountable subset meets every neighbourhood of
each later point of that subset. -/
theorem hereditary (B : Set OmegaOne) : HereditarilySeparableSpace (Space B) := by
  refine ⟨fun H ↦ ?_⟩
  by_cases h : (point B ⁻¹' H).Countable
  · have : Countable H := h
    infer_instance
  obtain ⟨b, hb⟩ := not_sparse h
  let D : Set H := {x | ord x.val ≤ b}
  have hD : D.Countable :=
    (OmegaOne.countable_Iic b).preimage (show Function.Injective (fun x : H ↦ ord x.val)
      from fun _ _ h ↦ Subtype.ext h)
  refine ⟨D, hD, fun x ↦ ?_⟩
  by_cases hx : ord x.val ≤ b
  · exact subset_closure (show x ∈ D from hx)
  apply mem_closure_iff.mpr
  intro U hu hxu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨S, hs, hsub⟩ := (hv.2 (ord x.val) hxu).1
  obtain ⟨y, hy, hn⟩ := not_subset.mp (hb S hs)
  exact ⟨⟨point B y, hy.1⟩, hsub ⟨hy.2.trans (le_of_not_ge hx), hn⟩, hy.2⟩

end TopologyByExample.OrdinalRays
