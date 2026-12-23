/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseGraphPaths
public import TopologyByExample.Theorems.DenseProduct
public import TopologyByExample.Theorems.SmallClasses

/-!
# Chains of copies glued along a thick family

Let `Z` be a completely regular Hausdorff space with a thick family of points, divided into two
families `a i` and `b i` with the same index set. Take a copy `Z n` of `Z` for each integer `n` and
glue the point `b i` of `Z n` to the point `a i` of `Z (n + 1)`. Then add one or two apices, one at
each end of the chain. A neighbourhood of an apex contains, in all copies far enough on its side, a
member of a given filter on `Z`.

The space is regular. A continuous real function is constant on the glued points up to countably
many of them, with the same value for all copies and at the apices. So the space is not completely
regular, and with two apices it is not functionally Hausdorff. Many other properties pass from `Z`
to the chain.

## Main definitions

* `TopologyByExample.ChainBase`: the space `Z` with the families and the filter.
* `TopologyByExample.JonesChain`: the chain.

## Main statements

* `TopologyByExample.JonesChain.mem_nhds_iff`: the neighbourhoods.
* `TopologyByExample.JonesChain.exists_const`: continuous real functions.
* `TopologyByExample.JonesChain.regularSpace`, `TopologyByExample.JonesChain.metacompactSpace`,
  `TopologyByExample.JonesChain.countableChainCondition`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v w

/-- A Tychonoff space with a thick family, divided into two families with the same index set, and
with a filter that contains almost all members of the family. -/
structure ChainBase where
  /-- The space. -/
  Z : Type u
  [top : TopologicalSpace Z]
  /-- The index set of the two families. -/
  ι : Type v
  /-- The two families. -/
  e : ι × Bool → Z
  /-- The points form a thick family. -/
  thick : IsThick e
  /-- The filter for the neighbourhoods of the apices. -/
  F : Filter Z
  /-- The interiors of the members of the filter are members. -/
  interior_mem : ∀ O ∈ F, interior O ∈ F
  /-- The closed members of the filter form a base. -/
  exists_closure : ∀ O ∈ F, ∃ P ∈ F, closure P ⊆ O
  /-- The filter allows to remove all points whose partners are outside a member. -/
  prune : ∀ O ∈ F, (e '' {x | e (x.1, !x.2) ∉ O})ᶜ ∈ F
  /-- Every member of the filter contains almost all points of the family. -/
  countable : ∀ O ∈ F, {x | e x ∉ O}.Countable

attribute [instance] ChainBase.top

/-- The chain of copies of the space: the points outside the two families for each integer, the
glued points for each integer, and the apices. The points `glue n i` is the first point with the
index `i` of the copy `n` and the second one of the copy `n - 1`. -/
inductive JonesChain (B : ChainBase.{u, v}) (s : Set Bool) : Type max u v
  /-- A point outside the two families. -/
  | pt : ℤ → ((range B.e)ᶜ : Set B.Z) → JonesChain B s
  /-- A glued point. -/
  | glue : ℤ → B.ι → JonesChain B s
  /-- An apex. -/
  | apex : s → JonesChain B s

namespace JonesChain

variable {B : ChainBase.{u, v}} {s : Set Bool}

/-- The integers beyond `c` on the side `l`. -/
def Far (l : Bool) (c n : ℤ) : Prop := if l then c < n else n < c

/-- Integers near a sufficiently far integer are still beyond the bound. -/
theorem Far.add {l : Bool} {c n : ℤ} {k : ℕ} (h : Far l (if l then c + k else c - k) n) {m : ℤ}
    (hm : |m - n| ≤ k) : Far l c m := by
  have := abs_le.1 hm
  cases l <;> simp only [Far, Bool.false_eq_true, ite_true, ite_false] at h ⊢ <;> omega

/-- Two bounds on the same side have a common bound. -/
theorem exists_far (l : Bool) (c d : ℤ) : ∃ c', ∀ n, Far l c' n → Far l c n ∧ Far l d n := by
  cases l
  · exact ⟨min c d, fun n (h : n < min c d) ↦ lt_min_iff.1 h⟩
  · exact ⟨max c d, fun n (h : max c d < n) ↦ max_lt_iff.1 h⟩

/-- There are integers beyond every bound. -/
theorem exists_far_nat (l : Bool) (c : ℤ) : ∃ n, Far l c n := by
  cases l
  · exact ⟨c - 1, show c - 1 < c by omega⟩
  · exact ⟨c + 1, show c < c + 1 by omega⟩

/-- Beyond a suitable bound all integers have a large distance from a given one. -/
theorem exists_far_dist (l : Bool) (m : ℤ) (k : ℕ) : ∃ c, ∀ n, Far l c n → (k : ℤ) < |n - m| := by
  cases l
  · refine ⟨m - k, fun n (h : n < m - k) ↦ ?_⟩
    rw [lt_abs]; omega
  · refine ⟨m + k, fun n (h : m + k < n) ↦ ?_⟩
    rw [lt_abs]; omega

open Classical in
/-- The copy of the space with the number `n`. -/
def copy (n : ℤ) (z : B.Z) : JonesChain B s :=
  if h : z ∈ range B.e then
    if h.choose.2 then glue (n + 1) h.choose.1 else glue n h.choose.1
  else pt n ⟨z, h⟩

/-- The first point with a given index in a copy. -/
theorem copy_false (n : ℤ) (i : B.ι) : (copy n (B.e (i, false)) : JonesChain B s) = glue n i := by
  have h : B.e (i, false) ∈ range B.e := mem_range_self _
  have hc : h.choose = (i, false) := B.thick.injective h.choose_spec
  rw [copy, dite_eq_left h]
  simp [hc]

/-- The second point with a given index in a copy. -/
theorem copy_true (n : ℤ) (i : B.ι) :
    (copy n (B.e (i, true)) : JonesChain B s) = glue (n + 1) i := by
  have h : B.e (i, true) ∈ range B.e := mem_range_self _
  have hc : h.choose = (i, true) := B.thick.injective h.choose_spec
  rw [copy, dite_eq_left h]
  simp [hc]

/-- A point outside the two families in a copy. -/
theorem copy_pt (n : ℤ) {z : B.Z} (h : z ∉ range B.e) :
    (copy n z : JonesChain B s) = pt n ⟨z, h⟩ := dite_eq_right h

/-- An apex lies in no copy. -/
theorem copy_ne_apex (n : ℤ) (z : B.Z) (l : s) : copy n z ≠ (apex l : JonesChain B s) := by
  by_cases h : z ∈ range B.e
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := h
    · simp [copy_false]
    · simp [copy_true]
  · simp [copy_pt n h]

/-- The copies are injective images of the space. -/
theorem copy_injective (n : ℤ) : Function.Injective (copy n : B.Z → JonesChain B s) := by
  intro z w h
  by_cases hz : z ∈ range B.e <;> by_cases hw : w ∈ range B.e
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hz <;> obtain ⟨⟨j, _ | _⟩, rfl⟩ := hw <;>
      simp only [copy_false, copy_true, glue.injEq] at h
    · rw [h.2]
    · omega
    · omega
    · rw [h.2]
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hz <;> simp [copy_false, copy_true, copy_pt n hw] at h
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hw <;> simp [copy_false, copy_true, copy_pt n hz] at h
  · simpa [copy_pt n hz, copy_pt n hw] using h

/-- Two different copies share only glued points, and are neighbours if they do. -/
theorem eq_of_copy_eq {n m : ℤ} {z w : B.Z} (h : (copy n z : JonesChain B s) = copy m w) :
    (n = m ∧ z = w) ∨ ∃ i, (m = n + 1 ∧ z = B.e (i, true) ∧ w = B.e (i, false)) ∨
      (n = m + 1 ∧ z = B.e (i, false) ∧ w = B.e (i, true)) := by
  by_cases hz : z ∈ range B.e <;> by_cases hw : w ∈ range B.e
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hz <;> obtain ⟨⟨j, _ | _⟩, rfl⟩ := hw <;>
      simp only [copy_false, copy_true, glue.injEq] at h <;> obtain ⟨h1, rfl⟩ := h
    · exact Or.inl ⟨h1, rfl⟩
    · exact Or.inr ⟨i, Or.inr ⟨h1, rfl, rfl⟩⟩
    · exact Or.inr ⟨i, Or.inl ⟨h1.symm, rfl, rfl⟩⟩
    · exact Or.inl ⟨by omega, rfl⟩
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hz <;> simp [copy_false, copy_true, copy_pt m hw] at h
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hw <;> simp [copy_false, copy_true, copy_pt n hz] at h
  · simp only [copy_pt n hz, copy_pt m hw, pt.injEq, Subtype.mk.injEq] at h
    exact Or.inl h

/-- The points that are glued together. -/
theorem copy_partner (n : ℤ) (i : B.ι) :
    (copy n (B.e (i, true)) : JonesChain B s) = copy (n + 1) (B.e (i, false)) := by
  rw [copy_true, copy_false]

/-- Copies with a common point have numbers that differ by at most one. -/
theorem abs_le_of_copy_eq {n m : ℤ} {z w : B.Z} (h : (copy n z : JonesChain B s) = copy m w) :
    |n - m| ≤ 1 := by
  rcases eq_of_copy_eq h with ⟨rfl, -⟩ | ⟨i, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩ <;> simp

/-- A common point of two copies is a glued point. -/
theorem mem_range_of_copy_eq {n m : ℤ} (hnm : n ≠ m) {z w : B.Z}
    (h : (copy n z : JonesChain B s) = copy m w) : z ∈ range B.e := by
  rcases eq_of_copy_eq h with ⟨rfl, -⟩ | ⟨i, ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩⟩
  exacts [(hnm rfl).elim, mem_range_self _, mem_range_self _]

/-- Every point is an apex or lies in a copy of the space. -/
theorem cases_copy (x : JonesChain B s) : (∃ l, x = apex l) ∨ ∃ n z, x = copy n z := by
  cases x with
  | pt n z => exact Or.inr ⟨n, z, (copy_pt n z.property).symm⟩
  | glue n i => exact Or.inr ⟨n, _, (copy_false n i).symm⟩
  | apex l => exact Or.inl ⟨l, rfl⟩

/-! ### Topology -/

instance : TopologicalSpace (JonesChain B s) where
  IsOpen U := (∀ n, IsOpen (copy n ⁻¹' U)) ∧
    ∀ l : s, apex l ∈ U → ∃ c, ∀ n, Far l c n → copy n ⁻¹' U ∈ B.F
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ ↦ univ_mem⟩⟩
  isOpen_inter U V hU hV := ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun l hl ↦ by
    obtain ⟨c, hc⟩ := hU.2 l hl.1
    obtain ⟨d, hd⟩ := hV.2 l hl.2
    obtain ⟨k, hk⟩ := exists_far l c d
    exact ⟨k, fun n hn ↦ inter_mem (hc n (hk n hn).1) (hd n (hk n hn).2)⟩⟩
  isOpen_sUnion S hS := ⟨fun n ↦ by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n, fun l ⟨U, hU, hl⟩ ↦ by
    obtain ⟨c, hc⟩ := (hS U hU).2 l hl
    exact ⟨c, fun n hn ↦ mem_of_superset (hc n hn) (preimage_mono (subset_sUnion_of_mem hU))⟩⟩

/-- The definition of the open sets. -/
theorem isOpen_iff {U : Set (JonesChain B s)} : IsOpen U ↔ (∀ n, IsOpen (copy n ⁻¹' U)) ∧
    ∀ l : s, apex l ∈ U → ∃ c, ∀ n, Far l c n → copy n ⁻¹' U ∈ B.F := Iff.rfl

/-- The inclusions of the copies are continuous. -/
theorem continuous_copy (n : ℤ) : Continuous (copy n : B.Z → JonesChain B s) :=
  continuous_def.2 fun _ hU ↦ hU.1 n

/-- The neighbourhoods of a point. -/
theorem mem_nhds_iff {x : JonesChain B s} {W : Set (JonesChain B s)} :
    W ∈ 𝓝 x ↔ x ∈ W ∧ (∀ n z, copy n z = x → copy n ⁻¹' W ∈ 𝓝 z) ∧
      ∀ l : s, x = apex l → ∃ c, ∀ n, Far l c n → copy n ⁻¹' W ∈ B.F := by
  constructor
  · refine fun hW ↦ ⟨mem_of_mem_nhds hW, fun n z hz ↦
      (continuous_copy n).continuousAt.preimage_mem_nhds (hz ▸ hW), ?_⟩
    rintro l rfl
    obtain ⟨U, hUW, hU, hx⟩ := _root_.mem_nhds_iff.1 hW
    obtain ⟨c, hc⟩ := hU.2 l hx
    exact ⟨c, fun n hn ↦ mem_of_superset (hc n hn) (preimage_mono hUW)⟩
  rintro ⟨hx, h1, h2⟩
  -- The interiors in the copies, without the points that are not interior in the other copy.
  let O (n : ℤ) : Set B.Z := interior (copy n ⁻¹' W)
  let U : Set (JonesChain B s) := {y | y ∈ W ∧ (∀ n z, copy n z = y → z ∈ O n) ∧
    ∀ l : s, y = apex l → ∃ c, ∀ n, Far l c n → copy n ⁻¹' W ∈ B.F}
  have hU (n : ℤ) : copy n ⁻¹' U = O n ∩ (B.e '' {x | (x.2 = true ∧ B.e (x.1, !x.2) ∉ O (n + 1)) ∨
      (x.2 = false ∧ B.e (x.1, !x.2) ∉ O (n - 1))})ᶜ := by
    ext z
    constructor
    · rintro ⟨-, h, -⟩
      refine ⟨h n z rfl, ?_⟩
      rintro ⟨⟨i, b⟩, hi, rfl⟩
      rcases hi with ⟨hb, hi⟩ | ⟨hb, hi⟩ <;> obtain rfl : b = _ := hb
      · exact hi (h (n + 1) _ (copy_partner n i).symm)
      · refine hi (h (n - 1) _ ((copy_partner (n - 1) i).trans ?_))
        rw [sub_add_cancel]
    · rintro ⟨hz, h⟩
      refine ⟨interior_subset (s := copy n ⁻¹' W) hz, fun m w hw ↦ ?_, fun l hl ↦
        (copy_ne_apex _ _ _ hl).elim⟩
      rcases eq_of_copy_eq hw with ⟨rfl, rfl⟩ | ⟨i, ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩⟩
      · exact hz
      · by_contra hi
        exact h ⟨(i, false), Or.inr ⟨rfl, by simpa using hi⟩, rfl⟩
      · by_contra hi
        exact h ⟨(i, true), Or.inl ⟨rfl, hi⟩, rfl⟩
  refine _root_.mem_nhds_iff.2 ⟨U, fun y hy ↦ hy.1, ⟨fun n ↦ ?_, fun l hl ↦ ?_⟩, hx,
    fun n z hz ↦ mem_interior_iff_mem_nhds.2 (h1 n z hz), h2⟩
  · rw [hU]
    exact isOpen_interior.inter (B.thick.isClosed _).isOpen_compl
  · obtain ⟨c, hc⟩ := hl.2.2 l rfl
    refine ⟨if (l : Bool) then c + (1 : ℕ) else c - (1 : ℕ), fun n hn ↦ ?_⟩
    have hO (m : ℤ) (hm : |m - n| ≤ 1) : O m ∈ B.F :=
      B.interior_mem _ (hc m (hn.add (by exact_mod_cast hm)))
    rw [hU]
    refine inter_mem (hO n (by simp)) (mem_of_superset
      (B.prune _ (inter_mem (hO (n + 1) (by simp)) (hO (n - 1) (by simp)))) ?_)
    refine compl_subset_compl.2 (image_mono ?_)
    rintro x (⟨-, h⟩ | ⟨-, h⟩) h'
    exacts [h h'.1, h h'.2]

/-- A criterion for neighbourhoods of points of copies. -/
theorem mem_nhds_copy {n : ℤ} {z : B.Z} {W : Set (JonesChain B s)}
    (h : ∀ m w, copy m w = (copy n z : JonesChain B s) → copy m ⁻¹' W ∈ 𝓝 w) :
    W ∈ 𝓝 (copy n z) :=
  mem_nhds_iff.2 ⟨mem_of_mem_nhds (s := copy n ⁻¹' W) (h n z rfl), h, fun _ hl ↦
    (copy_ne_apex _ _ _ hl).elim⟩

/-- A criterion for neighbourhoods of apices. -/
theorem mem_nhds_apex {l : s} {W : Set (JonesChain B s)} (hl : apex l ∈ W) (c : ℤ)
    (h : ∀ n, Far l c n → copy n ⁻¹' W ∈ B.F) : W ∈ 𝓝 (apex l) :=
  mem_nhds_iff.2 ⟨hl, fun _ _ h ↦ (copy_ne_apex _ _ _ h).elim, fun m hm ↦ by
    obtain rfl := apex.inj hm; exact ⟨c, h⟩⟩

/-- A neighbourhood of an apex contains members of the filter in all copies beyond some bound. -/
theorem exists_of_mem_nhds_apex {l : s} {W : Set (JonesChain B s)} (hW : W ∈ 𝓝 (apex l)) :
    ∃ c, ∀ n, Far l c n → copy n ⁻¹' W ∈ B.F := (mem_nhds_iff.1 hW).2.2 l rfl

/-- A set whose traces on the copies are closed, up to glued points, is closed if it contains every
apex near which it has points. -/
theorem isClosed_of {S : Set (JonesChain B s)} {C : ℤ → Set B.Z} (hC : ∀ n, IsClosed (C n))
    (hCS : ∀ n, C n ⊆ copy n ⁻¹' S) (hS : ∀ n, copy n ⁻¹' S ⊆ C n ∪ range B.e)
    (h : ∀ l : s, apex l ∉ S → ∃ c, ∀ n, Far l c n → (copy n ⁻¹' S)ᶜ ∈ B.F) : IsClosed S := by
  refine isOpen_compl_iff.1 ⟨fun n ↦ (isOpen_compl_iff (s := copy n ⁻¹' S)).2 ?_, h⟩
  have : copy n ⁻¹' S = C n ∪ B.e '' (B.e ⁻¹' (copy n ⁻¹' S)) := by
    refine Subset.antisymm (fun z hz ↦ (hS n hz).imp id ?_)
      (union_subset (hCS n) (image_preimage_subset _ _))
    rintro ⟨x, rfl⟩
    exact ⟨x, hz, rfl⟩
  rw [this]
  exact (hC n).union (B.thick.isClosed _)

/-- The copies are closed subspaces. -/
theorem isClosedEmbedding_copy (n : ℤ) : IsClosedEmbedding (copy n : B.Z → JonesChain B s) := by
  refine .of_continuous_injective_isClosedMap (continuous_copy n) (copy_injective n) fun S hS ↦ ?_
  refine isClosed_of (C := fun m ↦ if m = n then S else ∅) (fun m ↦ ?_) (fun m ↦ ?_) (fun m ↦ ?_)
    fun l _ ↦ ?_
  · split_ifs
    exacts [hS, isClosed_empty]
  · split_ifs with h
    · exact h ▸ subset_preimage_image _ _
    · exact empty_subset _
  · rintro z ⟨w, hw, hwz⟩
    split_ifs with h
    · obtain rfl := h
      exact Or.inl (copy_injective _ hwz ▸ hw)
    · exact Or.inr (mem_range_of_copy_eq h hwz.symm)
  · obtain ⟨c, hc⟩ := exists_far_dist l n 1
    refine ⟨c, fun m hm ↦ mem_of_superset univ_mem fun z _ ⟨w, _, hw⟩ ↦ ?_⟩
    exact (hc m hm).not_ge (abs_le_of_copy_eq hw.symm)

instance [T1Space B.Z] : T1Space (JonesChain B s) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · refine isClosed_of (C := fun _ ↦ ∅) (fun _ ↦ isClosed_empty) (fun _ ↦ empty_subset _)
      (fun n z hz ↦ (copy_ne_apex n z l hz).elim) fun m _ ↦ ⟨0, fun n _ ↦ ?_⟩
    exact mem_of_superset univ_mem fun z _ hz ↦ copy_ne_apex n z l hz
  · simpa using (isClosedEmbedding_copy n).isClosedMap _ (isClosed_singleton (x := z))

/-! ### Continuous functions -/

/-- A function that is continuous on the copies is continuous if it has the right limits at the
apices. -/
theorem continuous_of {Y : Type*} [TopologicalSpace Y] {f : JonesChain B s → Y}
    (h : ∀ n, Continuous (f ∘ copy n))
    (h' : ∀ l : s, ∀ U ∈ 𝓝 (f (apex l)), ∃ c, ∀ n, Far l c n → f ∘ copy n ⁻¹' U ∈ B.F) :
    Continuous f :=
  continuous_def.2 fun U hU ↦ ⟨fun n ↦ hU.preimage (h n), fun l hl ↦ h' l U (hU.mem_nhds hl)⟩

/-- Functions on the copies that agree at glued points define a function on the chain. -/
theorem exists_lift {Y : Type*} (f : ℤ → B.Z → Y) (y : Y)
    (h : ∀ n i, f n (B.e (i, true)) = f (n + 1) (B.e (i, false))) :
    ∃ g : JonesChain B s → Y, (∀ n z, g (copy n z) = f n z) ∧ ∀ l, g (apex l) = y := by
  refine ⟨fun x ↦ match x with
    | pt n z => f n z
    | glue n i => f n (B.e (i, false))
    | apex _ => y, fun n z ↦ ?_, fun _ ↦ rfl⟩
  by_cases hz : z ∈ range B.e
  · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hz
    · rw [copy_false]
    · rw [copy_true]
      exact (h n i).symm
  · rw [copy_pt n hz]

/-- If points of the space can be separated from closed sets by functions with the values `a` and
`b` in `Y`, then the same is true for the points of the chain other than the apices. -/
theorem exists_function {Y : Type*} [TopologicalSpace Y] {a b : Y}
    (h : ∀ z : B.Z, ∀ U ∈ 𝓝 z, ∃ f : B.Z → Y, Continuous f ∧ f z = a ∧ ∀ w ∉ U, f w = b)
    (n : ℤ) (z : B.Z) {W : Set (JonesChain B s)} (hW : W ∈ 𝓝 (copy n z)) :
    ∃ g : JonesChain B s → Y, Continuous g ∧ g (copy n z) = a ∧ ∀ y ∉ W, g y = b := by
  have key (m : ℤ) : ∃ f : B.Z → Y, Continuous f ∧
      (∀ w, copy m w = (copy n z : JonesChain B s) → f w = a) ∧
      (∀ w, copy m w ∉ W → f w = b) ∧ (∀ x, copy m (B.e x) ≠ (copy n z : JonesChain B s) →
        f (B.e x) = b) ∧ (1 < |m - n| → ∀ w, f w = b) := by
    by_cases hm : ∃ w, copy m w = (copy n z : JonesChain B s)
    · obtain ⟨w, hw⟩ := hm
      have hE : (B.e '' {x | B.e x ≠ w})ᶜ ∈ 𝓝 w :=
        (B.thick.isClosed _).isOpen_compl.mem_nhds fun ⟨x, hx, hxw⟩ ↦ hx hxw
      obtain ⟨f, hf, hfa, hfb⟩ := h w _
        (inter_mem ((continuous_copy m).continuousAt.preimage_mem_nhds (hw ▸ hW)) hE)
      refine ⟨f, hf, fun w' hw' ↦ ?_, fun w' hw' ↦ hfb _ fun h' ↦ hw' h'.1, fun x hx ↦
        hfb _ fun h' ↦ h'.2 ⟨x, fun hxw ↦ hx (hxw ▸ hw), rfl⟩, fun h' ↦ ?_⟩
      · rw [copy_injective m (hw'.trans hw.symm), hfa]
      · exact (h'.not_ge (abs_le_of_copy_eq hw)).elim
    · exact ⟨fun _ ↦ b, continuous_const, fun w hw ↦ (hm ⟨w, hw⟩).elim, fun _ _ ↦ rfl,
        fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
  choose f hf hfa hfb hfe hfar using key
  obtain ⟨g, hg, hga⟩ := exists_lift (s := s) f b fun m i ↦ by
    by_cases hi : copy m (B.e (i, true)) = (copy n z : JonesChain B s)
    · rw [hfa m _ hi, hfa _ _ ((copy_partner m i).symm.trans hi)]
    · rw [hfe m _ hi, hfe _ _ fun h ↦ hi ((copy_partner m i).trans h)]
  refine ⟨g, continuous_of (fun m ↦ ?_) fun l U hU ↦ ?_, (hg n z).trans (hfa n z rfl),
    fun y hy ↦ ?_⟩
  · rw [show g ∘ copy m = f m from funext (hg m)]
    exact hf m
  · obtain ⟨c, hc⟩ := exists_far_dist l n 1
    refine ⟨c, fun m hm ↦ mem_of_superset univ_mem fun w _ ↦ ?_⟩
    change g (copy m w) ∈ U
    rw [hg, hfar m (hc m hm)]
    exact hga l ▸ mem_of_mem_nhds hU
  · obtain ⟨l, rfl⟩ | ⟨m, w, rfl⟩ := cases_copy y
    · exact hga l
    · exact (hg m w).trans (hfb m w hy)

/-- Points and closed sets are separated by real functions. -/
private theorem exists_real [CompletelyRegularSpace B.Z] (z : B.Z) (U : Set B.Z) (hU : U ∈ 𝓝 z) :
    ∃ f : B.Z → unitInterval, Continuous f ∧ f z = 0 ∧ ∀ w ∉ U, f w = 1 := by
  obtain ⟨V, hVU, hV, hz⟩ := _root_.mem_nhds_iff.1 hU
  obtain ⟨f, hf, hfz, hfV⟩ := CompletelyRegularSpace.completely_regular z Vᶜ hV.isClosed_compl
    (not_not.2 hz)
  exact ⟨f, hf, hfz, fun w hw ↦ hfV fun h ↦ hw (hVU h)⟩

/-- The chain is regular. -/
theorem regularSpace [CompletelyRegularSpace B.Z] :
    RegularSpace (JonesChain B s) := by
  refine .of_exists_mem_nhds_isClosed_subset fun x W hW ↦ ?_
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · obtain ⟨c, hc⟩ := exists_of_mem_nhds_apex hW
    have h (n : ℤ) : ∃ P : Set B.Z, IsClosed P ∧ (Far l c n → P ∈ B.F ∧ P ⊆ copy n ⁻¹' W) ∧
        (¬Far l c n → P = ∅) := by
      by_cases hn : Far l c n
      · obtain ⟨P, hP, hPW⟩ := B.exists_closure _ (hc n hn)
        exact ⟨closure P, isClosed_closure, fun _ ↦ ⟨mem_of_superset hP subset_closure, hPW⟩,
          fun h ↦ (h hn).elim⟩
      · exact ⟨∅, isClosed_empty, fun h ↦ (hn h).elim, fun _ ↦ rfl⟩
    choose P hP hPF hP0 using h
    let S : Set (JonesChain B s) := insert (apex l) (⋃ n, copy n '' P n)
    have hPS (n) : P n ⊆ copy n ⁻¹' S := fun z hz ↦ Or.inr (mem_iUnion.2 ⟨n, z, hz, rfl⟩)
    have hS {m : ℤ} {z : B.Z} (hz : copy m z ∈ S) : ∃ n, ∃ w ∈ P n, copy n w =
        (copy m z : JonesChain B s) := by
      rcases hz with h | h
      · exact (copy_ne_apex _ _ _ h).elim
      · exact mem_iUnion.1 h
    refine ⟨S, mem_nhds_apex (mem_insert _ _) c fun n hn ↦
      mem_of_superset (hPF n hn).1 (hPS n), isClosed_of hP hPS (fun m z hz ↦ ?_) fun k hk ↦ ?_, ?_⟩
    · obtain ⟨n, w, hw, hwz⟩ := hS hz
      by_cases hnm : m = n
      · subst hnm
        exact Or.inl (copy_injective _ hwz ▸ hw)
      · exact Or.inr (mem_range_of_copy_eq hnm hwz.symm)
    · have hkl : (k : Bool) ≠ l := fun h ↦ hk (Or.inl (congrArg apex (Subtype.ext h)))
      refine ⟨if (l : Bool) then c - 1 else c + 1, fun m hm ↦
        mem_of_superset univ_mem fun z _ hz ↦ ?_⟩
      obtain ⟨n, w, hw, hwz⟩ := hS hz
      have hn : Far l c n := by
        by_contra hn
        exact (hP0 n hn ▸ hw : w ∈ (∅ : Set B.Z))
      have := abs_le.1 (abs_le_of_copy_eq hwz)
      revert hkl hn hm
      generalize (k : Bool) = k
      generalize (l : Bool) = l
      cases k <;> cases l <;> simp [Far] <;> omega
    · refine insert_subset (mem_of_mem_nhds hW) (iUnion_subset fun n ↦ ?_)
      by_cases hn : Far l c n
      · exact image_subset_iff.2 (hPF n hn).2
      · simp [hP0 n hn]
  · obtain ⟨g, hg, hg1, hgW⟩ := exists_function exists_real n z hW
    refine ⟨g ⁻¹' {t | (t : ℝ) ≤ 1 / 2}, hg.continuousAt.preimage_mem_nhds ?_, ?_, fun y hy ↦ ?_⟩
    · refine mem_of_superset ((isOpen_lt continuous_subtypeVal
        (continuous_const (y := (1 / 2 : ℝ)))).mem_nhds ?_) fun t ht ↦ le_of_lt ht
      simp [hg1]
    · exact (isClosed_le continuous_subtypeVal continuous_const).preimage hg
    · by_contra hyW
      have : ((g y : unitInterval) : ℝ) ≤ 1 / 2 := hy
      rw [hgW y hyW] at this
      norm_num at this

instance [T1Space B.Z] [CompletelyRegularSpace B.Z] : T3Space (JonesChain B s) :=
  have := regularSpace (B := B) (s := s)
  { }

/-- With one apex the chain is functionally Hausdorff. -/
theorem functionallyHausdorffSpace [T1Space B.Z] [CompletelyRegularSpace B.Z]
    (hs : s.Subsingleton) : FunctionallyHausdorffSpace (JonesChain B s) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨n, z, rfl⟩ | ⟨n, z, rfl⟩ : (∃ n z, x = copy n z) ∨ ∃ n z, y = copy n z := by
    by_contra! h
    obtain ⟨l, rfl⟩ := (cases_copy x).resolve_right fun ⟨n, z, h'⟩ ↦ h.1 n z h'
    obtain ⟨m, rfl⟩ := (cases_copy y).resolve_right fun ⟨n, z, h'⟩ ↦ h.2 n z h'
    exact hxy (congrArg apex (Subtype.ext (hs l.property m.property)))
  · obtain ⟨g, hg, hg1, hg2⟩ := exists_function exists_real n z
      (isOpen_compl_singleton.mem_nhds hxy)
    exact ⟨⟨g, hg⟩, hg1, hg2 y (by simp)⟩
  · obtain ⟨g, hg, hg1, hg2⟩ := exists_function exists_real n z
      (isOpen_compl_singleton.mem_nhds hxy.symm)
    refine ⟨⟨fun w ↦ unitInterval.symm (g w), unitInterval.continuous_symm.comp hg⟩, ?_, ?_⟩
    · simp [hg2 x (by simp)]
    · simp [hg1]

/-- Points and closed sets are separated by functions with two values. -/
private theorem exists_bool (hz : ∀ z : B.Z, ∀ U ∈ 𝓝 z, ∃ V, IsClopen V ∧ z ∈ V ∧ V ⊆ U)
    (z : B.Z) (U : Set B.Z) (hU : U ∈ 𝓝 z) :
    ∃ f : B.Z → Bool, Continuous f ∧ f z = true ∧ ∀ w ∉ U, f w = false := by
  classical
  obtain ⟨V, hV, hz, hVU⟩ := hz z U hU
  exact ⟨fun w ↦ decide (w ∈ V), continuous_bool_rng true |>.2 (by simpa [preimage] using hV),
    by simpa using hz, fun w hw ↦ by simpa using fun h ↦ hw (hVU h)⟩

/-- A point of a copy has small clopen neighbourhoods. -/
private theorem exists_isClopen [T1Space B.Z]
    (hz : ∀ z : B.Z, ∀ U ∈ 𝓝 z, ∃ V, IsClopen V ∧ z ∈ V ∧ V ⊆ U) {n : ℤ} {z : B.Z}
    {y : JonesChain B s} (h : copy n z ≠ y) : ∃ U, IsClopen U ∧ copy n z ∈ U ∧ y ∉ U := by
  obtain ⟨g, hg, hg1, hg2⟩ := exists_function (exists_bool hz) n z
    (isOpen_compl_singleton.mem_nhds h)
  exact ⟨g ⁻¹' {true}, (isClopen_discrete _).preimage hg, hg1, by simp [hg2 y (by simp)]⟩

/-- If the space has a base of clopen sets, then the chain with one apex is totally separated. -/
theorem totallySeparatedSpace [T1Space B.Z]
    (hz : ∀ z : B.Z, ∀ U ∈ 𝓝 z, ∃ V, IsClopen V ∧ z ∈ V ∧ V ⊆ U) (hs : s.Subsingleton) :
    TotallySeparatedSpace (JonesChain B s) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨n, z, rfl⟩ | ⟨n, z, rfl⟩ : (∃ n z, x = copy n z) ∨ ∃ n z, y = copy n z := by
    by_contra! h
    obtain ⟨l, rfl⟩ := (cases_copy x).resolve_right fun ⟨n, z, h'⟩ ↦ h.1 n z h'
    obtain ⟨m, rfl⟩ := (cases_copy y).resolve_right fun ⟨n, z, h'⟩ ↦ h.2 n z h'
    exact hxy (congrArg apex (Subtype.ext (hs l.property m.property)))
  · exact exists_isClopen hz hxy
  · obtain ⟨U, hU, h1, h2⟩ := exists_isClopen hz hxy.symm
    exact ⟨Uᶜ, hU.compl, h2, not_not.2 h1⟩

/-- If the space has a base of clopen sets, then the chain is totally disconnected. -/
theorem totallyDisconnectedSpace [T1Space B.Z]
    (hz : ∀ z : B.Z, ∀ U ∈ 𝓝 z, ∃ V, IsClopen V ∧ z ∈ V ∧ V ⊆ U) :
    TotallyDisconnectedSpace (JonesChain B s) := by
  refine ⟨fun t _ ht ↦ ?_⟩
  by_cases h : ∃ n z, copy n z ∈ t
  · obtain ⟨n, z, hz'⟩ := h
    have (y) (hy : y ∈ t) : copy n z = y := by
      by_contra hne
      obtain ⟨U, hU, h1, h2⟩ := exists_isClopen hz hne
      exact h2 (ht.subset_isClopen hU ⟨_, hz', h1⟩ hy)
    exact fun x hx y hy ↦ (this x hx).symm.trans (this y hy)
  · push Not at h
    have hap (x) (hx : x ∈ t) : ∃ l, x = apex l :=
      (cases_copy x).resolve_right fun ⟨n, z, h'⟩ ↦ h n z (h' ▸ hx)
    have hfin : t.Finite := (finite_range (apex : s → JonesChain B s)).subset fun x hx ↦
      (hap x hx).imp fun _ h ↦ h.symm
    exact not_nontrivial_iff.1 fun h ↦ ht.infinite_of_nontrivial h hfin

/-! ### Constancy -/

/-- A continuous real function has the same value at the apices and at all glued points except
countably many. -/
theorem exists_const {f : JonesChain B s → ℝ} (hf : Continuous f) :
    ∃ c, (∀ l, f (apex l) = c) ∧ ∀ n, {i | f (glue n i) ≠ c}.Countable := by
  have := B.thick.uncountable
  choose c hc using fun n ↦ B.thick.exists_const (hf.comp (continuous_copy n))
  have hc0 (n) : {i | f (glue n i) ≠ c n}.Countable := by
    refine ((hc n).preimage (f := fun i ↦ (i, false)) fun i j h ↦ congrArg Prod.fst h).mono
      fun i hi ↦ ?_
    simpa [copy_false] using hi
  have hc1 (n) : {i | f (glue (n + 1) i) ≠ c n}.Countable := by
    refine ((hc n).preimage (f := fun i ↦ (i, true)) fun i j h ↦ congrArg Prod.fst h).mono
      fun i hi ↦ ?_
    simpa [copy_true] using hi
  have hι : Uncountable B.ι := by
    by_contra h
    have : Countable B.ι := not_uncountable_iff.1 h
    exact not_countable (α := B.ι × Bool) inferInstance
  have hs (n) : c (n + 1) = c n := by
    by_contra hne
    refine not_countable_univ (α := B.ι) (((hc0 (n + 1)).union (hc1 n)).mono fun i _ ↦ ?_)
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hne (h.1.symm.trans h.2)
  have hall (n) : c n = c 0 := by
    induction n with
    | zero => rfl
    | succ n ih => exact (hs n).trans ih
    | pred n ih => rw [← ih, ← hs (-n - 1), sub_add_cancel]
  refine ⟨c 0, fun l ↦ ?_, fun n ↦ hall n ▸ hc0 n⟩
  by_contra hl
  obtain ⟨k, hk⟩ := exists_of_mem_nhds_apex
    ((isOpen_ne.preimage hf).mem_nhds (show f (apex l) ≠ c 0 from hl))
  obtain ⟨n, hn⟩ := exists_far_nat l k
  refine not_countable_univ (α := B.ι × Bool) (((B.countable _ (hk n hn)).union (hc n)).mono
    fun x _ ↦ ?_)
  by_contra h
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
  exact h.1 (h.2.trans (hall n))

/-- A chain with an apex is not completely regular. -/
theorem not_completelyRegularSpace (hs : s.Nonempty) :
    ¬CompletelyRegularSpace (JonesChain B s) := by
  intro _
  obtain ⟨l, hl⟩ := hs
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular (apex ⟨l, hl⟩)
    (range (copy 0 : B.Z → JonesChain B s)) (isClosedEmbedding_copy 0).isClosed_range
    fun ⟨z, hz⟩ ↦ copy_ne_apex _ _ _ hz
  obtain ⟨c, hc, hc'⟩ := exists_const (continuous_subtypeVal.comp hf)
  have := B.thick.uncountable
  have hι : Uncountable B.ι := by
    by_contra h
    have : Countable B.ι := not_uncountable_iff.1 h
    exact not_countable (α := B.ι × Bool) inferInstance
  refine not_countable_univ (α := B.ι) ((hc' 0).mono fun i _ ↦ ?_)
  have h2 : f (glue 0 i) = 1 := h1 ⟨_, copy_false 0 i⟩
  have h3 : ((f (apex ⟨l, hl⟩) : unitInterval) : ℝ) = c := hc _
  rw [h0] at h3
  simp [h2, ← h3]

/-- A chain with two apices is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace (JonesChain B univ) := by
  intro h
  obtain ⟨f, h0, h1⟩ := h.exists_continuousMap (apex ⟨true, trivial⟩) (apex ⟨false, trivial⟩)
    (by simp [Subtype.ext_iff])
  obtain ⟨c, hc, -⟩ := exists_const (continuous_subtypeVal.comp f.continuous)
  have := (hc ⟨true, trivial⟩).trans (hc ⟨false, trivial⟩).symm
  simp [h0, h1] at this

/-- If the space has an unbounded continuous real function that vanishes at the points of the
family, then the chain is not pseudocompact. -/
theorem not_pseudocompactSpace {f : B.Z → ℝ} (hf : Continuous f) (h0 : ∀ x, f (B.e x) = 0)
    (hu : ¬BddAbove (range f)) : ¬PseudocompactSpace (JonesChain B s) := by
  intro h
  obtain ⟨g, hg, hga⟩ := exists_lift (B := B) (s := s) (fun n z ↦ if n = 0 then f z else 0) 0
    fun n i ↦ by simp [h0]
  have hc : Continuous g := by
    refine continuous_of (fun n ↦ ?_) fun l U hU ↦ ?_
    · rw [show g ∘ copy n = _ from funext (hg n)]
      split_ifs
      exacts [hf, continuous_const]
    · obtain ⟨c, hc⟩ := exists_far_dist l 0 0
      refine ⟨c, fun m hm ↦ mem_of_superset univ_mem fun w _ ↦ ?_⟩
      change g (copy m w) ∈ U
      have : m ≠ 0 := by simpa using hc m hm
      rw [hg, ite_eq_right this]
      exact hga l ▸ mem_of_mem_nhds hU
  refine hu ((h.bddAbove_and_bddBelow_range ⟨g, hc⟩).1.mono ?_)
  rintro _ ⟨z, rfl⟩
  exact ⟨copy 0 z, by simp [hg]⟩

/-! ### Connectedness -/

/-- The index set of the two families is uncountable. -/
theorem uncountable_index (B : ChainBase.{u, v}) : Uncountable B.ι := by
  have := B.thick.uncountable
  by_contra h
  have : Countable B.ι := not_uncountable_iff.1 h
  exact not_countable (α := B.ι × Bool) inferInstance

/-- Members of the filter in neighbouring copies have a common glued point. -/
theorem exists_common {O P : Set B.Z} (hO : O ∈ B.F) (hP : P ∈ B.F) :
    ∃ i, B.e (i, true) ∈ O ∧ B.e (i, false) ∈ P := by
  have := uncountable_index B
  by_contra! h
  refine not_countable_univ (α := B.ι) ((((B.countable _ hO).preimage (f := fun i ↦ (i, true))
    fun i j h ↦ congrArg Prod.fst h).union ((B.countable _ hP).preimage (f := fun i ↦ (i, false))
      fun i j h ↦ congrArg Prod.fst h)).mono fun i _ ↦ ?_)
  exact (em (B.e (i, true) ∈ O)).elim (fun h' ↦ Or.inr (h i h')) Or.inl

/-- Members of the filter in consecutive copies give intersecting sets. -/
theorem nonempty_inter {O P : Set B.Z} (hO : O ∈ B.F) (hP : P ∈ B.F) (n : ℤ) :
    (copy n '' O ∩ copy (n + 1) '' P : Set (JonesChain B s)).Nonempty :=
  let ⟨i, h1, h2⟩ := exists_common hO hP
  ⟨_, ⟨_, h1, rfl⟩, _, h2, (copy_partner n i).symm⟩

/-- The set of the integers beyond a bound is order connected. -/
theorem ordConnected_far (l : Bool) (c : ℤ) : OrdConnected {n | Far l c n} := by
  cases l
  · exact ordConnected_Iio
  · exact ordConnected_Ioi

/-- The apex together with members of the filter in all copies beyond a bound. -/
def tail (l : s) (c : ℤ) (P : ℤ → Set B.Z) : Set (JonesChain B s) :=
  insert (apex l) (⋃ n ∈ {n | Far l c n}, copy n '' P n)

/-- The tail is a neighbourhood of the apex. -/
theorem tail_mem_nhds (l : s) (c : ℤ) {P : ℤ → Set B.Z} (hP : ∀ n, Far l c n → P n ∈ B.F) :
    tail l c P ∈ 𝓝 (apex l) :=
  mem_nhds_apex (mem_insert _ _) c fun n hn ↦ mem_of_superset (hP n hn) fun z hz ↦
    Or.inr (mem_iUnion₂.2 ⟨n, hn, z, hz, rfl⟩)

/-- The tail is connected if the members of the filter are. -/
theorem isPreconnected_tail (l : s) (c : ℤ) {P : ℤ → Set B.Z} (hP : ∀ n, Far l c n → P n ∈ B.F)
    (hc : ∀ n, Far l c n → IsPreconnected (P n)) : IsPreconnected (tail l c P) := by
  have h : IsPreconnected (⋃ n ∈ {n | Far l c n}, (copy n '' P n : Set (JonesChain B s))) :=
    .biUnion_of_chain (ordConnected_far l c)
      (fun n hn ↦ (hc n hn).image _ (continuous_copy n).continuousOn)
      fun n hn hn' ↦ nonempty_inter (hP n hn) (hP _ hn') n
  refine h.subset_closure (subset_insert _ _) (insert_subset ?_ subset_closure)
  refine mem_closure_iff_nhds.2 fun W hW ↦ ?_
  obtain ⟨d, hd⟩ := exists_of_mem_nhds_apex hW
  obtain ⟨k, hk⟩ := exists_far l c d
  obtain ⟨n, hn⟩ := exists_far_nat l k
  obtain ⟨i, h1, h2⟩ := exists_common (hd n (hk n hn).2) (hP n (hk n hn).1)
  have := uncountable_index B
  obtain ⟨j, hj⟩ : ∃ j, B.e (j, true) ∈ copy (s := s) n ⁻¹' W ∩ P n := by
    by_contra! h
    exact not_countable_univ (α := B.ι) (((B.countable _ (inter_mem (hd n (hk n hn).2)
      (hP n (hk n hn).1))).preimage (f := fun i ↦ (i, true))
        fun i j h ↦ congrArg Prod.fst h).mono fun i _ ↦ h i)
  exact ⟨copy n (B.e (j, true)), hj.1, mem_iUnion₂.2 ⟨n, (hk n hn).1, _, hj.2, rfl⟩⟩

/-- The union of the copies is connected if the space is. -/
theorem isPreconnected_copies [PreconnectedSpace B.Z] :
    IsPreconnected (⋃ n, range (copy n : B.Z → JonesChain B s)) :=
  .iUnion_of_chain (fun n ↦ isPreconnected_range (continuous_copy n)) fun n ↦ by
    simpa using nonempty_inter (s := s) (B := B) univ_mem univ_mem n

instance [PreconnectedSpace B.Z] : PreconnectedSpace (JonesChain B s) := by
  refine ⟨isPreconnected_copies.subset_closure (subset_univ _) fun x _ ↦ ?_⟩
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · refine mem_closure_iff_nhds.2 fun W hW ↦ ?_
    obtain ⟨d, hd⟩ := exists_of_mem_nhds_apex hW
    obtain ⟨n, hn⟩ := exists_far_nat l d
    obtain ⟨i, h1, -⟩ := exists_common (hd n hn) univ_mem
    exact ⟨_, h1, mem_iUnion.2 ⟨n, mem_range_self _⟩⟩
  · exact subset_closure (mem_iUnion.2 ⟨n, mem_range_self _⟩)

instance [Nonempty B.Z] : Nonempty (JonesChain B s) := ⟨copy 0 (Classical.arbitrary _)⟩

instance [ConnectedSpace B.Z] : ConnectedSpace (JonesChain B s) where
  toNonempty := inferInstance

/-- The union of sets in the copies that contain a point. -/
def star (n : ℤ) (z : B.Z) (C : ℤ → B.Z → Set B.Z) : Set (JonesChain B s) :=
  ⋃ p : {p : ℤ × B.Z // (copy p.1 p.2 : JonesChain B s) = copy n z},
    copy p.val.1 '' C p.val.1 p.val.2

/-- The union of neighbourhoods in the copies is a neighbourhood. -/
theorem star_mem_nhds {n : ℤ} {z : B.Z} {C : ℤ → B.Z → Set B.Z}
    (h : ∀ m w, (copy m w : JonesChain B s) = copy n z → C m w ∈ 𝓝 w) :
    (star n z C : Set (JonesChain B s)) ∈ 𝓝 (copy n z) :=
  mem_nhds_copy fun m w hw ↦ mem_of_superset (h m w hw) fun y hy ↦
    mem_iUnion.2 ⟨⟨(m, w), hw⟩, y, hy, rfl⟩

/-- If the space is locally connected and the filter has a base of connected sets, then the chain is
locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace B.Z]
    (hF : ∀ O ∈ B.F, ∃ P ∈ B.F, P ⊆ O ∧ IsPreconnected P) :
    LocallyConnectedSpace (JonesChain B s) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun x W hW ↦ ?_
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · obtain ⟨c, hc⟩ := exists_of_mem_nhds_apex hW
    have h (n : ℤ) : ∃ P : Set B.Z, Far l c n → P ∈ B.F ∧ P ⊆ copy n ⁻¹' W ∧ IsPreconnected P := by
      by_cases hn : Far l c n
      · obtain ⟨P, hP⟩ := hF _ (hc n hn)
        exact ⟨P, fun _ ↦ hP⟩
      · exact ⟨∅, fun h ↦ (hn h).elim⟩
    choose P hP using h
    refine ⟨tail l c P, tail_mem_nhds l c fun n hn ↦ (hP n hn).1,
      isPreconnected_tail l c (fun n hn ↦ (hP n hn).1) fun n hn ↦ (hP n hn).2.2, ?_⟩
    exact insert_subset (mem_of_mem_nhds hW) (iUnion₂_subset fun n hn ↦
      image_subset_iff.2 (hP n hn).2.1)
  · have hn (m w) (h : (copy m w : JonesChain B s) = copy n z) : copy m ⁻¹' W ∈ 𝓝 w :=
      (continuous_copy m).continuousAt.preimage_mem_nhds (h ▸ hW)
    refine ⟨star n z fun m w ↦ connectedComponentIn (copy m ⁻¹' W) w, star_mem_nhds
      fun m w h ↦ connectedComponentIn_mem_nhds (hn m w h), ?_, iUnion_subset fun p ↦
        image_subset_iff.2 (connectedComponentIn_subset _ _)⟩
    refine isPreconnected_iUnion ⟨copy n z, mem_iInter.2 fun p ↦ ?_⟩ fun p ↦
      isPreconnected_connectedComponentIn.image _ (continuous_copy _).continuousOn
    exact ⟨_, mem_connectedComponentIn (mem_of_mem_nhds (hn _ _ p.property)), p.property⟩

/-- The tail of the copies at an apex is path connected if the filter contains only the whole
space. -/
theorem joinedIn_tail [PathConnectedSpace B.Z] (hF : ∀ O ∈ B.F, O = univ) (l : s) (c : ℤ) {n : ℤ}
    (hn : Far l c n) (z : B.Z) : JoinedIn (tail l c fun _ ↦ univ) (apex l) (copy n z) := by
  have := uncountable_index B
  have i : B.ι := Classical.arbitrary _
  have hr (n) (hn : Far l c n) : range (copy n : B.Z → JonesChain B s) ⊆ tail l c fun _ ↦ univ :=
    fun x ⟨z, hz⟩ ↦ Or.inr (mem_iUnion₂.2 ⟨n, hn, z, trivial, hz⟩)
  have hrp (n) : IsPathConnected (range (copy n : B.Z → JonesChain B s)) :=
    isPathConnected_range (continuous_copy n)
  let σ (k : ℕ) : ℤ := if (l : Bool) then n + k else n - k
  have hσ (k) : Far l c (σ k) := by
    revert hn; simp only [σ]
    cases (l : Bool) <;> simp only [Far, Bool.false_eq_true, ite_true, ite_false] <;> omega
  -- A common point of two consecutive copies.
  have hu (k) : ∃ u : JonesChain B s, u ∈ range (copy (σ k) : B.Z → _) ∧
      u ∈ range (copy (σ (k + 1)) : B.Z → _) := by
    simp only [σ]
    cases (l : Bool)
    · refine ⟨copy (n - (k + 1 : ℕ)) (B.e (i, true)), ⟨B.e (i, false), ?_⟩, by simp⟩
      rw [copy_partner]
      congr 1
      simp only [Bool.false_eq_true, ite_false]
      push_cast; ring
    · refine ⟨copy (n + k) (B.e (i, true)), by simp, B.e (i, false), ?_⟩
      rw [copy_partner]
      congr 1
      simp only [ite_true]
      push_cast; ring
  choose u hu1 hu2 using hu
  choose p hp using fun k ↦ (hrp (σ (k + 1))).joinedIn _ (hu2 k) _ (hu1 (k + 1))
  have h0 := DenseGraph.joinedIn_of_chain u p (fun k t ↦ hr _ (hσ (k + 1)) (hp k t))
    (mem_insert (apex l) _) fun W hW ↦ ?_
  · refine h0.trans (((hrp (σ 0)).joinedIn _ (hu1 0) _ ?_).mono (hr _ (hσ 0)))
    exact ⟨z, by simp [σ]⟩
  · obtain ⟨d, hd⟩ := exists_of_mem_nhds_apex hW
    have hfar : ∃ K : ℕ, ∀ k ≥ K, Far l d (σ k) := by
      simp only [σ]
      cases (l : Bool)
      · refine ⟨(n - d).toNat + 1, fun k hk ↦ ?_⟩
        simp only [Far, Bool.false_eq_true, ite_false]
        omega
      · refine ⟨(d - n).toNat + 1, fun k hk ↦ ?_⟩
        simp only [Far, ite_true]
        omega
    obtain ⟨K, hK⟩ := hfar
    filter_upwards [eventually_ge_atTop K] with k hk t
    obtain ⟨w, hw⟩ := hp k t
    have : w ∈ copy (s := s) (σ (k + 1)) ⁻¹' W := by
      rw [hF _ (hd _ (hK _ (hk.trans (Nat.le_succ k))))]
      trivial
    exact hw ▸ this

/-- The tail of all copies beyond a bound is path connected. -/
theorem isPathConnected_tail [PathConnectedSpace B.Z] (hF : ∀ O ∈ B.F, O = univ) (l : s) (c : ℤ) :
    IsPathConnected (tail l c fun _ ↦ univ : Set (JonesChain B s)) := by
  refine ⟨apex l, mem_insert _ _, fun {y} hy ↦ ?_⟩
  rcases hy with rfl | hy
  · exact JoinedIn.refl (mem_insert _ _)
  · obtain ⟨n, hn, z, -, rfl⟩ := mem_iUnion₂.1 hy
    exact joinedIn_tail hF l c hn z

/-- If the space is path connected and the filter contains only the whole space, then the chain is
path connected. -/
theorem pathConnectedSpace [PathConnectedSpace B.Z] (hF : ∀ O ∈ B.F, O = univ) :
    PathConnectedSpace (JonesChain B s) := by
  have hne : Nonempty B.Z := PathConnectedSpace.nonempty
  have := uncountable_index B
  have i : B.ι := Classical.arbitrary _
  have hr (n) (z w : B.Z) : Joined (copy n z : JonesChain B s) (copy n w) :=
    ⟨(PathConnectedSpace.somePath z w).map (continuous_copy n)⟩
  have hs (n) : Joined (copy n (B.e (i, false)) : JonesChain B s)
      (copy (n + 1) (B.e (i, false))) := copy_partner (s := s) n i ▸ hr n _ _
  have h0 (n) : Joined (copy 0 (B.e (i, false)) : JonesChain B s) (copy n (B.e (i, false))) := by
    induction n with
    | zero => exact .refl _
    | succ n ih => exact ih.trans (hs n)
    | pred n ih =>
      refine ih.trans (Joined.symm ?_)
      simpa using hs (-n - 1)
  have h (x : JonesChain B s) : Joined (copy 0 (B.e (i, false))) x := by
    obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
    · obtain ⟨n, hn⟩ := exists_far_nat l 0
      exact (h0 n).trans (joinedIn_tail hF l 0 hn _).joined.symm
    · exact (h0 n).trans (hr n _ _)
  exact ⟨inferInstance, fun x y ↦ (h x).symm.trans (h y)⟩

/-- If the space is path connected and locally path connected and the filter contains only the whole
space, then the chain is locally path connected. -/
theorem locallyPathConnectedSpace [PathConnectedSpace B.Z] [LocallyPathConnectedSpace B.Z]
    (hF : ∀ O ∈ B.F, O = univ) : LocallyPathConnectedSpace (JonesChain B s) := by
  refine ⟨fun x ↦ hasBasis_self.2 fun W hW ↦ ?_⟩
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · obtain ⟨c, hc⟩ := exists_of_mem_nhds_apex hW
    refine ⟨tail l c fun _ ↦ univ, tail_mem_nhds l c fun _ _ ↦ univ_mem,
      isPathConnected_tail hF l c, insert_subset (mem_of_mem_nhds hW) (iUnion₂_subset fun n hn ↦
        image_subset_iff.2 (hF _ (hc n hn)).ge)⟩
  · have hn (m w) (h : (copy m w : JonesChain B s) = copy n z) : copy m ⁻¹' W ∈ 𝓝 w :=
      (continuous_copy m).continuousAt.preimage_mem_nhds (h ▸ hW)
    refine ⟨star n z fun m w ↦ pathComponentIn (copy m ⁻¹' W) w, star_mem_nhds
      fun m w h ↦ pathComponentIn_mem_nhds (hn m w h), ?_, iUnion_subset fun p ↦
        image_subset_iff.2 pathComponentIn_subset⟩
    have hz (p : {p : ℤ × B.Z // (copy p.1 p.2 : JonesChain B s) = copy n z}) :
        IsPathConnected (copy (s := s) p.val.1 '' pathComponentIn (copy p.val.1 ⁻¹' W) p.val.2) :=
      (isPathConnected_pathComponentIn (mem_of_mem_nhds (hn _ _ p.property))).image
        (continuous_copy _)
    have hz' (p : {p : ℤ × B.Z // (copy p.1 p.2 : JonesChain B s) = copy n z}) : copy n z ∈
        copy (s := s) p.val.1 '' pathComponentIn (copy p.val.1 ⁻¹' W) p.val.2 :=
      ⟨_, mem_pathComponentIn_self (mem_of_mem_nhds (hn _ _ p.property)), p.property⟩
    refine ⟨copy n z, mem_iUnion.2 ⟨⟨(n, z), rfl⟩, hz' _⟩, fun {y} hy ↦ ?_⟩
    obtain ⟨p, hp⟩ := mem_iUnion.1 hy
    exact ((hz p).joinedIn _ (hz' p) _ hp).mono (subset_iUnion_of_subset p Subset.rfl)

/-! ### Covering and countability properties -/

/-- An open set of a copy without points of the family is open in the chain. -/
theorem isOpen_image_copy (n : ℤ) {P : Set B.Z} (hP : IsOpen P) (hE : Disjoint P (range B.e)) :
    IsOpen (copy n '' P : Set (JonesChain B s)) := by
  refine ⟨fun m ↦ ?_, fun l ⟨z, _, hz⟩ ↦ (copy_ne_apex _ _ _ hz).elim⟩
  by_cases hm : m = n
  · rw [hm, preimage_image_eq _ (copy_injective n)]
    exact hP
  · convert isOpen_empty
    refine eq_empty_of_forall_notMem fun z ⟨w, hw, hwz⟩ ↦ ?_
    exact disjoint_left.1 hE hw (mem_range_of_copy_eq (Ne.symm hm) hwz)

/-- If the space is totally path-disconnected, then so is the chain. -/
theorem totallyPathDisconnectedSpace [T1Space B.Z] [TotallyPathDisconnectedSpace B.Z] :
    TotallyPathDisconnectedSpace (JonesChain B s) := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  -- It suffices to find a value of the path whose preimage is open.
  have key (t₀ : unitInterval) (h : IsOpen (γ ⁻¹' {γ t₀})) : x = y := by
    have hu := IsClopen.eq_univ ⟨isClosed_singleton.preimage γ.continuous, h⟩ ⟨t₀, rfl⟩
    have h0 : γ 0 = γ t₀ := (hu ▸ mem_univ 0 : (0 : unitInterval) ∈ γ ⁻¹' {γ t₀})
    have h1 : γ 1 = γ t₀ := (hu ▸ mem_univ 1 : (1 : unitInterval) ∈ γ ⁻¹' {γ t₀})
    exact γ.source.symm.trans (h0.trans (h1.symm.trans γ.target))
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  by_cases h : ∃ t₀ n z, γ t₀ = copy n z ∧ z ∉ range B.e
  · obtain ⟨t₀, n, z, hz, hzE⟩ := h
    refine key t₀ (isOpen_iff_mem_nhds.2 fun t ht ↦ ?_)
    have ht : γ t = copy n z := (show γ t = γ t₀ from ht).trans hz
    have hV := isOpen_image_copy (s := s) n B.thick.isClosed_range.isOpen_compl
      disjoint_compl_left
    refine mem_of_superset (pathComponentIn_mem_nhds (x := t)
      ((hV.preimage γ.continuous).mem_nhds
        (show γ t ∈ copy n '' (range B.e)ᶜ from ht ▸ ⟨z, hzE, rfl⟩)))
      fun t' (ht' : JoinedIn _ t t') ↦ ?_
    have h1 := (ht'.map γ.continuous.continuousOn).mono (image_preimage_subset _ _)
    obtain ⟨w, hw, hwt⟩ := h1.target_mem
    rw [ht, ← hwt, (isClosedEmbedding_copy n).isInducing.joinedIn_image hzE hw] at h1
    have h2 := TotallyPathDisconnectedSpace.eq_of_joined _ _ h1.joined
    exact (hwt.symm.trans (h2 ▸ rfl)).trans hz.symm
  push Not at h
  by_cases h' : ∃ t₀ n z, γ t₀ = copy n z
  · obtain ⟨t₀, n, z, hz⟩ := h'
    refine key t₀ (isOpen_iff_mem_nhds.2 fun t ht ↦ ?_)
    have ht : γ t = copy n z := (show γ t = γ t₀ from ht).trans hz
    have hW : {x : JonesChain B s | x = copy n z ∨ ∃ m w, x = copy m w ∧ w ∉ range B.e} ∈
        𝓝 (copy n z) := by
      refine mem_nhds_copy fun m w hw ↦ mem_of_superset ((B.thick.isClosed
        {x | B.e x ≠ w}).isOpen_compl.mem_nhds fun ⟨x, hx, hxw⟩ ↦ hx hxw) fun y hy ↦ ?_
      by_cases hyE : y ∈ range B.e
      · obtain ⟨x, rfl⟩ := hyE
        have : B.e x = w := by_contra fun h ↦ hy ⟨x, h, rfl⟩
        exact Or.inl (this ▸ hw)
      · exact Or.inr ⟨m, y, rfl, hyE⟩
    refine mem_of_superset (γ.continuous.continuousAt.preimage_mem_nhds (ht ▸ hW))
      fun t' ht' ↦ ?_
    rcases ht' with ht' | ⟨m, w, hw, hwE⟩
    · exact (show γ t' = γ t from ht').trans (ht.trans hz.symm)
    · exact (hwE (h t' m w hw)).elim
  · push Not at h'
    refine key 0 ?_
    have : γ ⁻¹' {γ 0} = (γ ⁻¹' (range apex \ {γ 0}))ᶜ := by
      ext t
      obtain ⟨l, hl⟩ := (cases_copy (γ t)).resolve_right fun ⟨n, z, h⟩ ↦ h' t n z h
      simp [hl]
    rw [this]
    exact (((finite_range apex).sdiff.isClosed).preimage γ.continuous).isOpen_compl

/-- If the space is metacompact, then so is the chain. -/
theorem metacompactSpace [MetacompactSpace B.Z] :
    MetacompactSpace (JonesChain B s) := by
  obtain ⟨W, hW, hf⟩ := exists_pointFinite_expansion B.thick.injective fun S hS ↦ by
    obtain ⟨T, rfl⟩ := subset_range_iff_exists_image_eq.1 hS
    exact B.thick.isClosed T
  -- A point-finite family of neighbourhoods of the glued points.
  let G (p : ℤ × B.ι) : Set (JonesChain B s) := {x | ∃ (n : ℤ) (b : Bool) (z : B.Z),
    copy n z = x ∧ copy n (B.e (p.2, b)) = (glue p.1 p.2 : JonesChain B s) ∧ z ∈ W (p.2, b) ∧
      ∀ y, z = B.e y → y = (p.2, b)}
  have hG (p) : G p ∈ 𝓝 (glue p.1 p.2) := by
    rw [← copy_false]
    refine mem_nhds_copy fun m w hw ↦ ?_
    rw [copy_false] at hw
    obtain ⟨b, rfl⟩ : ∃ b, w = B.e (p.2, b) := by
      obtain ⟨⟨i, b⟩, rfl⟩ : w ∈ range B.e := by
        by_contra h
        simp [copy_pt m h] at hw
      refine ⟨b, ?_⟩
      cases b
      · rw [copy_false] at hw; rw [(glue.inj hw).2]
      · rw [copy_true] at hw; rw [(glue.inj hw).2]
    have hE : (B.e '' {x | x ≠ (p.2, b)})ᶜ ∈ 𝓝 (B.e (p.2, b)) :=
      (B.thick.isClosed _).isOpen_compl.mem_nhds fun ⟨x, hx, hxw⟩ ↦ hx (B.thick.injective hxw)
    refine mem_of_superset (inter_mem ((hW (p.2, b)).1.mem_nhds (hW _).2) hE) fun z hz ↦ ?_
    exact ⟨m, b, z, rfl, hw, hz.1, fun y hy ↦ by_contra fun h ↦ hz.2 ⟨y, h, hy.symm⟩⟩
  have hGa (p) (l : s) : apex l ∉ G p := fun ⟨n, b, z, hz, _⟩ ↦ copy_ne_apex _ _ _ hz
  have hGf (x) : {p | x ∈ G p}.Finite := by
    cases x with
    | apex l => exact finite_empty.subset fun p hp ↦ hGa p l hp
    | glue m i =>
      refine (finite_singleton (m, i)).subset ?_
      rintro ⟨k, j⟩ ⟨n, b, z, hz, hb, -, h⟩
      by_cases hzE : z ∈ range B.e
      · obtain ⟨y, rfl⟩ := hzE
        rw [h y rfl, hb] at hz
        obtain ⟨rfl, rfl⟩ := glue.inj hz
        rfl
      · simp [copy_pt n hzE] at hz
    | pt m w =>
      refine ((hf w.val).image fun x : B.ι × Bool ↦ (if x.2 then m + 1 else m, x.1)).subset ?_
      rintro ⟨k, j⟩ ⟨n, b, z, hz, hb, hzW, -⟩
      by_cases hzE : z ∈ range B.e
      · obtain ⟨⟨i, _ | _⟩, rfl⟩ := hzE <;> simp [copy_false, copy_true] at hz
      · rw [copy_pt n hzE] at hz
        obtain ⟨rfl, rfl⟩ := pt.inj hz
        refine ⟨(j, b), hzW, ?_⟩
        cases b
        · rw [copy_false] at hb; exact Prod.ext (glue.inj hb).1 rfl
        · rw [copy_true] at hb; exact Prod.ext (glue.inj hb).1 rfl
  refine ⟨fun 𝒰 h𝒰 hu ↦ ?_⟩
  choose u hu' hx using fun x ↦ mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  have hP (n : ℤ) := MetacompactSpace.pointFinite_refinement (X := B.Z)
    (preimage (copy n) '' 𝒰) (by
      rintro _ ⟨U, hU, rfl⟩
      exact (h𝒰 U hU).preimage (continuous_copy n)) (by
      rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hu, preimage_univ])
  choose V hV hVu hVf hVr using hP
  refine ⟨range (fun p : ℤ × B.ι ↦ interior (G p) ∩ u (glue p.1 p.2)) ∪ range (fun l ↦ u (apex l)) ∪
    ⋃ n, (fun P ↦ copy n '' (P ∩ (range B.e)ᶜ)) '' V n, ?_, eq_univ_of_forall fun x ↦ ?_,
    fun x ↦ ?_, ?_⟩
  · rintro _ ((⟨p, rfl⟩ | ⟨l, rfl⟩) | hO)
    · exact isOpen_interior.inter (h𝒰 _ (hu' _))
    · exact h𝒰 _ (hu' _)
    · obtain ⟨n, P, hP, rfl⟩ := mem_iUnion.1 hO
      exact isOpen_image_copy n ((hV n P hP).inter B.thick.isClosed_range.isOpen_compl)
        (disjoint_left.2 fun z hz ↦ hz.2)
  · cases x with
    | apex l => exact ⟨_, Or.inl (Or.inr ⟨l, rfl⟩), hx _⟩
    | glue m i =>
      exact ⟨_, Or.inl (Or.inl ⟨(m, i), rfl⟩), mem_interior_iff_mem_nhds.2 (hG (m, i)), hx _⟩
    | pt m w =>
      obtain ⟨P, hP, hw⟩ := mem_sUnion.1 (hVu m ▸ mem_univ w.val)
      exact ⟨_, Or.inr (mem_iUnion.2 ⟨m, P, hP, rfl⟩), w, ⟨hw, w.property⟩, copy_pt m w.property⟩
  · have h1 : {O | (O ∈ range fun l ↦ u (apex l)) ∧ x ∈ O}.Finite :=
      (finite_range _).subset fun O hO ↦ hO.1
    have h2 : {O | (O ∈ range fun p : ℤ × B.ι ↦ interior (G p) ∩ u (glue p.1 p.2)) ∧
        x ∈ O}.Finite := by
      refine ((hGf x).image fun p ↦ interior (G p) ∩ u (glue p.1 p.2)).subset ?_
      rintro _ ⟨⟨p, rfl⟩, hp⟩
      exact ⟨p, interior_subset (s := G p) hp.1, rfl⟩
    have h3 : {O | (O ∈ ⋃ n, (fun P ↦ (copy n '' (P ∩ (range B.e)ᶜ) : Set (JonesChain B s))) ''
        V n) ∧ x ∈ O}.Finite := by
      by_cases h : ∃ n z, z ∉ range B.e ∧ copy n z = x
      · obtain ⟨n, z, hz, rfl⟩ := h
        refine (((hVf n z).image Subtype.val).image fun P ↦ copy n '' (P ∩ (range B.e)ᶜ)).subset ?_
        rintro _ ⟨hO, hzV⟩
        obtain ⟨m, P, hP, rfl⟩ := mem_iUnion.1 hO
        obtain ⟨w, hw, hwz⟩ := hzV
        by_cases hmn : m = n
        · subst hmn
          exact ⟨P, ⟨⟨P, hP⟩, copy_injective _ hwz ▸ hw.1, rfl⟩, rfl⟩
        · exact (hw.2 (mem_range_of_copy_eq hmn hwz)).elim
      · refine finite_empty.subset fun O ⟨hO, hxV⟩ ↦ h ?_
        obtain ⟨m, P, hP, rfl⟩ := mem_iUnion.1 hO
        obtain ⟨w, hw, hwz⟩ := hxV
        exact ⟨m, w, hw.2, hwz⟩
    refine Finite.of_finite_image (((h1.union h2).union h3).subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨O, (hO | hO) | hO⟩, hxO, rfl⟩
    exacts [Or.inl (Or.inr ⟨hO, hxO⟩), Or.inl (Or.inl ⟨hO, hxO⟩), Or.inr ⟨hO, hxO⟩]
  · rintro _ ((⟨p, rfl⟩ | ⟨l, rfl⟩) | hO)
    · exact ⟨_, hu' _, inter_subset_right⟩
    · exact ⟨_, hu' _, Subset.rfl⟩
    · obtain ⟨n, P, hP, rfl⟩ := mem_iUnion.1 hO
      obtain ⟨_, ⟨U, hU, rfl⟩, hPU⟩ := hVr n P hP
      exact ⟨U, hU, image_subset_iff.2 (inter_subset_left.trans hPU)⟩

/-- If the space satisfies the countable chain condition, then so does the chain. -/
theorem countableChainCondition
    (h : ∀ S : Set (Set B.Z), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (S : Set (Set (JonesChain B s))) (hS : ∀ U ∈ S, IsOpen U ∧ U.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  have := (uncountable_index B)
  have hc (n : ℤ) : {U ∈ S | (copy n ⁻¹' U).Nonempty}.Countable := by
    have hdis : {U ∈ S | (copy n ⁻¹' U).Nonempty}.PairwiseDisjoint (preimage (copy n)) :=
      fun U hU V hV hUV ↦ (hd hU.1 hV.1 hUV).preimage _
    have hinj : InjOn (preimage (copy n)) {U ∈ S | (copy n ⁻¹' U).Nonempty} :=
      fun U hU V hV hUV ↦ by
        by_contra hne
        obtain ⟨z, hz⟩ := hU.2
        exact disjoint_left.1 (hdis hU hV hne) hz (hUV ▸ hz : z ∈ copy n ⁻¹' V)
    refine countable_of_injective_of_countable_image hinj (h _ ?_ ?_)
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hS U hU.1).1.preimage (continuous_copy n), hU.2⟩
    · exact hinj.pairwiseDisjoint_image.2 hdis
  refine (countable_iUnion hc).mono fun U hU ↦ mem_iUnion.2 ?_
  obtain ⟨x, hx⟩ := (hS U hU).2
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · obtain ⟨c, hc⟩ := (hS U hU).1.2 l hx
    obtain ⟨n, hn⟩ := exists_far_nat l c
    obtain ⟨i, hi, -⟩ := exists_common (hc n hn) univ_mem
    exact ⟨n, hU, _, hi⟩
  · exact ⟨n, hU, z, hx⟩

/-- If the filter contains only the whole space, then the copies converge to the apices, and the
chain is a Fréchet–Urysohn space if the space is one. -/
theorem frechetUrysohnSpace [FrechetUrysohnSpace B.Z] (hF : ∀ O ∈ B.F, O = univ) :
    FrechetUrysohnSpace (JonesChain B s) := by
  refine ⟨fun S x hx ↦ ?_⟩
  obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
  · by_cases hl : apex l ∈ S
    · exact ⟨fun _ ↦ apex l, fun _ ↦ hl, tendsto_const_nhds⟩
    have h (k : ℕ) : ∃ y ∈ S, ∃ n z, y = copy n z ∧ Far l (if (l : Bool) then k else -k) n := by
      obtain ⟨y, hy, hyS⟩ := mem_closure_iff_nhds.1 hx _ (tail_mem_nhds l
        (if (l : Bool) then k else -k) (P := fun _ ↦ univ) fun _ _ ↦ univ_mem)
      rcases hy with rfl | hy
      · exact (hl hyS).elim
      · obtain ⟨n, hn, z, -, rfl⟩ := mem_iUnion₂.1 hy
        exact ⟨_, hyS, n, z, rfl, hn⟩
    choose y hy n z hyz hn using h
    refine ⟨y, hy, fun W hW ↦ ?_⟩
    obtain ⟨d, hd⟩ := exists_of_mem_nhds_apex hW
    have hfar : ∃ K : ℕ, ∀ k ≥ K, Far l d (n k) := by
      refine ⟨d.natAbs, fun k hk ↦ ?_⟩
      have := hn k
      revert this
      cases (l : Bool) <;> simp only [Far, Bool.false_eq_true, ite_true, ite_false] <;> omega
    obtain ⟨K, hK⟩ := hfar
    refine mem_map.2 ?_
    filter_upwards [eventually_ge_atTop K] with k hk
    have : z k ∈ copy (s := s) (n k) ⁻¹' W := by
      rw [hF _ (hd _ (hK k hk))]
      trivial
    exact show y k ∈ W from hyz k ▸ this
  · obtain ⟨m, w, hw, hwS⟩ : ∃ m w, copy m w = (copy n z : JonesChain B s) ∧
        w ∈ closure (copy m ⁻¹' S) := by
      by_contra! h
      obtain ⟨y, hy, hyS⟩ := mem_closure_iff_nhds.1 hx Sᶜ (mem_nhds_copy fun m w hw ↦ by
        have := h m w hw
        rw [closure_eq_compl_interior_compl, mem_compl_iff, not_not,
          mem_interior_iff_mem_nhds] at this
        exact this)
      exact hy hyS
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.1 hwS
    exact ⟨fun k ↦ copy m (u k), hu, hw ▸ ((continuous_copy m).tendsto w).comp ht⟩

/-- If the space is meagre in itself, then so is the chain. -/
theorem meagre [T1Space B.Z] (h : IsMeagre (univ : Set B.Z)) :
    IsMeagre (univ : Set (JonesChain B s)) := by
  have hu : (univ : Set (JonesChain B s)) =
      (⋃ n, copy n '' (univ : Set B.Z)) ∪ ⋃ l, {apex l} := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
    · exact Or.inr (mem_iUnion.2 ⟨l, rfl⟩)
    · exact Or.inl (mem_iUnion.2 ⟨n, z, trivial, rfl⟩)
  rw [hu]
  refine (isMeagre_iUnion fun n ↦ (isClosedEmbedding_copy n).isInducing.isMeagre_image h).union
    (isMeagre_iUnion fun l ↦ ?_)
  refine IsNowhereDense.isMeagre (isClosed_singleton.isNowhereDense_iff.2 ?_)
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain rfl : x = apex l := interior_subset hx
  obtain ⟨c, hc⟩ := exists_of_mem_nhds_apex (mem_interior_iff_mem_nhds.1 hx)
  obtain ⟨n, hn⟩ := exists_far_nat l c
  obtain ⟨i, hi, -⟩ := exists_common (hc n hn) univ_mem
  exact copy_ne_apex _ _ _ hi

/-- If the space has no isolated points and is not separable, then the chain is not separable. -/
theorem not_separableSpace (hp : ∀ z : B.Z, ¬IsOpen {z})
    (hZ : ¬SeparableSpace B.Z) : ¬SeparableSpace (JonesChain B s) := by
  rintro ⟨D, hD, hd⟩
  refine hZ ⟨copy 0 ⁻¹' D, hD.preimage (copy_injective 0), dense_iff_inter_open.2 fun O hO hne ↦ ?_⟩
  have h : (O ∩ (range B.e)ᶜ).Nonempty := by
    obtain ⟨z, hz⟩ := hne
    by_cases hzE : z ∈ range B.e
    · by_contra he
      refine hp z ?_
      have h' : ({z} : Set B.Z) = O ∩ (B.e '' {x | B.e x ≠ z})ᶜ := by
        refine Subset.antisymm (singleton_subset_iff.2 ⟨hz, fun ⟨x, hx, hxz⟩ ↦ hx hxz⟩) ?_
        rintro w ⟨hw, hw'⟩
        by_contra hwz
        refine he ⟨w, hw, ?_⟩
        rintro ⟨x, rfl⟩
        exact hw' ⟨x, hwz, rfl⟩
      rw [h']
      exact hO.inter (B.thick.isClosed _).isOpen_compl
    · exact ⟨z, hz, hzE⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, hzD⟩ := hd.inter_open_nonempty _ (isOpen_image_copy 0
    (hO.inter B.thick.isClosed_range.isOpen_compl)
      (disjoint_left.2 fun z hz ↦ hz.2)) (h.image _)
  exact ⟨z, hz.1, hzD⟩

/-- The chain is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (JonesChain B s) :=
  (B.thick.map (isClosedEmbedding_copy 0)).not_countablyParacompactSpace

/-- If the space is not first countable, then neither is the chain. -/
theorem not_firstCountableTopology (h : ¬FirstCountableTopology B.Z) :
    ¬FirstCountableTopology (JonesChain B s) :=
  fun _ ↦ h (isClosedEmbedding_copy (B := B) (s := s) 0).isInducing.firstCountableTopology

/-- If the space has no countable dispersion set, then neither has the chain. -/
theorem not_hasCountableDispersionSet (h : ¬HasCountableDispersionSet B.Z) :
    ¬HasCountableDispersionSet (JonesChain B s) := by
  rintro ⟨D, hD, hd⟩
  refine h ⟨copy 0 ⁻¹' D, hD.preimage (copy_injective 0), fun t ht hc x hx y hy ↦ ?_⟩
  exact copy_injective 0 (hd _ (image_subset_iff.2 ht) (hc.image _ (continuous_copy 0).continuousOn)
    ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- If the space is not countably tight, then neither is the chain. -/
theorem not_countablyTightSpace (h : ¬CountablyTightSpace B.Z) :
    ¬CountablyTightSpace (JonesChain B s) := by
  intro hT
  refine h ⟨fun A x hx ↦ ?_⟩
  have hi := (isClosedEmbedding_copy (B := B) (s := s) 0).isInducing
  rw [hi.closure_eq_preimage_closure_image] at hx
  obtain ⟨C, hC, hCc, hxC⟩ := hT.out _ _ hx
  obtain ⟨C', hC', rfl⟩ := subset_image_iff.1 hC
  refine ⟨C', hC', countable_of_injective_of_countable_image (copy_injective 0).injOn hCc, ?_⟩
  rw [hi.closure_eq_preimage_closure_image]
  exact hxC

/-- If compact sets of the space are finite and complements of points belong to the filter, then
compact sets of the chain are finite. -/
theorem anticompactSpace [T1Space B.Z] [AnticompactSpace B.Z] (hF : ∀ z, {z}ᶜ ∈ B.F) :
    AnticompactSpace (JonesChain B s) := by
  have hF' {A : Set B.Z} (hA : A.Finite) : Aᶜ ∈ B.F := by
    rw [← biUnion_of_singleton A, compl_iUnion₂]
    exact (biInter_mem hA).2 fun z _ ↦ hF z
  refine ⟨fun K hK ↦ ?_⟩
  have hcl (S : Set (JonesChain B s)) (hS : S ⊆ K \ range apex) : IsClosed S := by
    have hf (n) : (copy n ⁻¹' S).Finite :=
      (AnticompactSpace.finite_of_isCompact _
        ((isClosedEmbedding_copy n).isCompact_preimage hK)).subset
        (preimage_mono (hS.trans sdiff_subset))
    exact isClosed_of (fun n ↦ (hf n).isClosed) (fun n ↦ Subset.rfl) (fun n ↦ subset_union_left)
      fun l _ ↦ ⟨0, fun n _ ↦ hF' (hf n)⟩
  have h1 : (K \ range apex).Finite := by
    refine (hK.of_isClosed_subset (hcl _ Subset.rfl) sdiff_subset).finite
      (isDiscrete_iff_forall_mem_exists_isClosed.2 fun S hS ↦
        ⟨S, hcl S hS, inter_eq_left.2 hS⟩)
  exact (h1.union (finite_range apex)).subset fun x hx ↦ by
    by_cases h : x ∈ range apex
    exacts [Or.inr h, Or.inl ⟨hx, h⟩]

/-- The chain of a space of the size of the continuum has this size. -/
theorem mk_eq {B : ChainBase.{0, 0}} {s : Set Bool} (h : Cardinal.mk B.Z = Cardinal.continuum) :
    Cardinal.mk (JonesChain B s) = Cardinal.continuum := by
  refine le_antisymm ?_ ?_
  · have hs : Function.Surjective (Sum.elim apex (fun p ↦ copy p.1 p.2) :
        s ⊕ (ℤ × B.Z) → JonesChain B s) := fun x ↦ by
      obtain ⟨l, rfl⟩ | ⟨n, z, rfl⟩ := cases_copy x
      exacts [⟨Sum.inl l, rfl⟩, ⟨Sum.inr (n, z), rfl⟩]
    have h1 := Cardinal.mk_le_of_surjective hs
    simp only [Cardinal.mk_sum, Cardinal.mk_prod, h, Cardinal.lift_id,
      Cardinal.mk_int, Cardinal.aleph0_mul_continuum] at h1
    refine h1.trans (Cardinal.add_le_of_le Cardinal.aleph0_le_continuum ?_ le_rfl)
    exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum
  · have h1 := Cardinal.mk_le_of_injective (copy_injective (B := B) (s := s) 0)
    exact h ▸ h1

/-- Separation properties of the chain. -/
theorem separation [T1Space B.Z] [CompletelyRegularSpace B.Z] :
    T3Space (JonesChain B s) ∧
    (s.Subsingleton → FunctionallyHausdorffSpace (JonesChain B s)) ∧
    ((∀ z : B.Z, ∀ U ∈ 𝓝 z, ∃ V, IsClopen V ∧ z ∈ V ∧ V ⊆ U) →
      TotallyDisconnectedSpace (JonesChain B s) ∧
        (s.Subsingleton → TotallySeparatedSpace (JonesChain B s))) :=
  ⟨inferInstance, functionallyHausdorffSpace, fun h ↦
    ⟨totallyDisconnectedSpace h, totallySeparatedSpace h⟩⟩

/-- Chains with an apex are not completely regular, and chains with two apices are not functionally
Hausdorff. -/
theorem not_separation : (s.Nonempty → ¬CompletelyRegularSpace (JonesChain B s)) ∧
    ¬FunctionallyHausdorffSpace (JonesChain B univ) :=
  ⟨not_completelyRegularSpace, not_functionallyHausdorffSpace⟩

/-- Connectedness properties of the chain. -/
theorem connectedness : (ConnectedSpace B.Z → ConnectedSpace (JonesChain B s)) ∧
    (LocallyConnectedSpace B.Z → (∀ O ∈ B.F, ∃ P ∈ B.F, P ⊆ O ∧ IsPreconnected P) →
      LocallyConnectedSpace (JonesChain B s)) :=
  ⟨fun _ ↦ inferInstance, fun _ ↦ locallyConnectedSpace⟩

/-- Paths in the chain if the copies converge to the apices. -/
theorem paths [PathConnectedSpace B.Z] (hF : ∀ O ∈ B.F, O = univ) :
    PathConnectedSpace (JonesChain B s) ∧
    (LocallyPathConnectedSpace B.Z → LocallyPathConnectedSpace (JonesChain B s)) :=
  ⟨pathConnectedSpace hF, fun _ ↦ locallyPathConnectedSpace hF⟩

end JonesChain

end TopologyByExample
