/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RadialLayers
public import TopologyByExample.Spaces.UpperChain.Transfer
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Rigid extensions by two discrete layers

For each point x attach a tag below it, and an endpoint below the tags
in the initial interval ending at x in a chosen well-order. The two ranks
are intrinsic. Their incidence recovers the well-order, fixing every tag.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrderedTags

/-- A space with two extra points for each original point. -/
inductive Point (X : Type) (o : LinearOrder X)
  /-- Original point. -/
  | old (x : X)
  /-- A tag below an original point. -/
  | tag (x : X)
  /-- An endpoint below an initial segment of the tags. -/
  | tip (x : X)

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "a" => Point.tag (o := o)
local notation "b" => Point.tip (o := o)

instance : TopologicalSpace P where
  IsOpen U := IsOpen (ι ⁻¹' U) ∧ (∀ x, a x ∈ U → ι x ∈ U) ∧
    ∀ x, b x ∈ U → ∀ y ≤ x, a y ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ h g := ⟨h.1.inter g.1, fun x hx ↦ ⟨h.2.1 x hx.1, g.2.1 x hx.2⟩,
    fun x hx y hy ↦ ⟨h.2.2 x hx.1 y hy, g.2.2 x hx.2 y hy⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro x ⟨U, hu, hx⟩
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.1 x hx⟩
    · rintro x ⟨U, hu, hx⟩ y hy
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.2 x hx y hy⟩

/-- The original space is an open subspace. -/
theorem oldEmbedding : IsOpenEmbedding ι := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (show Continuous ι from continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ Point.old.inj h) ?_
  intro s hs
  refine ⟨?_, by simp, by simp⟩
  rwa [preimage_image_eq _ (show Function.Injective ι from fun _ _ h ↦ Point.old.inj h)]

private def slice (A B : Set X) : Set P := {p | match p with
  | .old _ => True
  | .tag x => x ∈ A
  | .tip x => x ∈ B}

private theorem open_slice {A B : Set X} (h : ∀ x ∈ B, Iic x ⊆ A) :
    IsOpen (slice A B) :=
  ⟨isOpen_univ, fun _ _ ↦ trivial, fun x hx _ hy ↦ h x hx hy⟩

private theorem tags (A : Set X) : IsOpen (slice A ∅) :=
  open_slice fun _ hx ↦ hx.elim

private theorem tips (B : Set X) : IsOpen (slice univ B) :=
  open_slice fun _ _ ↦ subset_univ _

private theorem specializes_tag (x : X) : ι x ⤳ a x :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 x

private theorem specializes_tip {x y : X} : a x ⤳ b y ↔ x ≤ y := by
  refine ⟨fun h ↦ ?_, fun h ↦ specializes_iff_forall_open.mpr fun _ hu hy ↦ hu.2.2 _ hy _ h⟩
  have op : IsOpen (slice (Iic y) {y}) := open_slice (by rintro _ rfl; exact subset_rfl)
  exact specializes_iff_forall_open.mp h _ op rfl

private theorem old_tag_iff {x y : X} : ι x ⤳ a y ↔ x ⤳ y := by
  refine ⟨fun h ↦ specializes_iff_forall_open.mpr fun U hu hy ↦ ?_,
    fun h ↦ (oldEmbedding.isInducing.specializes_iff.mpr h).trans (specializes_tag _)⟩
  let V : Set P := {p | match p with
    | .old z => z ∈ U
    | .tag z => z = y
    | .tip _ => False}
  have hv : IsOpen V := ⟨hu, fun z h ↦ (show z = y from h).symm ▸ hy, fun _ h ↦ False.elim h⟩
  exact specializes_iff_forall_open.mp h _ hv rfl

private theorem meets_old {p : P} {x : X} (h : p ⤳ ι x) : p ∈ range ι :=
  specializes_iff_forall_open.mp h _ oldEmbedding.isOpen_range (mem_range_self x)

private theorem tag_eq {x y : X} (h : a x ⤳ a y) : x = y :=
  specializes_iff_forall_open.mp h _ (tags {y}) rfl

private theorem tip_closed {x : X} {p : P} (h : b x ⤳ p) : p = b x := by
  cases p with
  | old y => simpa using meets_old h
  | tag y => exact False.elim (specializes_iff_forall_open.mp h _ (tags {y}) rfl)
  | tip y => exact congrArg b (show x = y from
      specializes_iff_forall_open.mp h _ (tips {y}) rfl).symm

private def First (p : P) : Prop := ∀ q, p ⤳ q → q = p

private def Second (p : P) : Prop := ¬First p ∧ ∀ q, p ⤳ q → ¬First q → q = p

private theorem first_iff (p : P) : First p ↔ p ∈ range b := by
  cases p with
  | old x => simp [show ¬First (ι x) from fun h ↦ by simpa using h _ (specializes_tag x)]
  | tag x => simp [show ¬First (a x) from fun h ↦ by
      simpa using h _ (specializes_tip.mpr le_rfl)]
  | tip x => exact iff_of_true (fun _ h ↦ tip_closed h) (mem_range_self x)

private theorem second_iff (p : P) : Second p ↔ p ∈ range a := by
  cases p with
  | old x =>
    have hn : ¬Second (ι x) := fun h ↦ by
      simpa using h.2 _ (specializes_tag x) (by simp [first_iff])
    simp [hn]
  | tip x => simp [Second, first_iff]
  | tag x =>
    refine iff_of_true ⟨by simp [first_iff], ?_⟩ (mem_range_self x)
    rintro (y | y | y) h hy
    · simpa using meets_old h
    · exact congrArg a (tag_eq h).symm
    · exact (hy ((first_iff _).mpr (mem_range_self _))).elim

private theorem first_map (e : P ≃ₜ P) (p : P) : First (e p) ↔ First p := by
  unfold First
  rw [e.surjective.forall]
  simp only [e.isInducing.specializes_iff, e.injective.eq_iff]

private theorem second_map (e : P ≃ₜ P) (p : P) : Second (e p) ↔ Second p := by
  unfold Second
  rw [e.surjective.forall]
  simp only [e.isInducing.specializes_iff, first_map, e.injective.eq_iff]

private theorem permutes (e : P ≃ₜ P) (x : X) : ∃ y, e (a x) = a y := by
  have h := (second_iff _).mp ((second_map e _).mpr ((second_iff _).mpr (mem_range_self x)))
  exact ⟨_, h.choose_spec.symm⟩

private theorem increasing (e : P ≃ₜ P) {x y u v : X} (hx : e (a x) = a u)
    (hy : e (a y) = a v) (hxy : x ≤ y) : u ≤ v := by
  obtain ⟨z, hz⟩ := (first_iff _).mp ((first_map e.symm (b v)).mpr
    ((first_iff _).mpr (mem_range_self v)))
  have h : y ≤ z := by
    rw [← specializes_tip, hz, ← e.isInducing.specializes_iff, hy, e.apply_symm_apply]
    exact specializes_tip.mpr le_rfl
  rw [← specializes_tip, ← hx, ← e.apply_symm_apply (b v), ← hz, e.isInducing.specializes_iff]
  exact specializes_tip.mpr (hxy.trans h)

private theorem tag_fixed [WellFoundedLT X] (e : P ≃ₜ P) (x : X) : e (a x) = a x := by
  have inc (g : P ≃ₜ P) (s : X) : ∀ t, g (a s) = a t → s ≤ t := by
    induction s using WellFoundedLT.induction with
    | ind s ih =>
      intro t ht
      by_contra! h
      obtain ⟨u, hu⟩ := permutes g t
      have eq := le_antisymm (increasing g hu ht h.le) (ih t h u hu)
      subst u
      exact h.ne (Point.tag.inj (g.injective (hu.trans ht.symm)))
  obtain ⟨y, hy⟩ := permutes e x
  have hr : e.symm (a y) = a x := by rw [← hy, e.symm_apply_apply]
  rw [hy, le_antisymm (inc e.symm y x hr) (inc e x y hy)]

private theorem tip_fixed [WellFoundedLT X] (e : P ≃ₜ P) (x : X) : e (b x) = b x := by
  obtain ⟨y, hy⟩ := (first_iff _).mp ((first_map e _).mpr ((first_iff _).mpr (mem_range_self x)))
  have same (z : X) : z ≤ y ↔ z ≤ x := by
    rw [← specializes_tip, ← specializes_tip, hy, ← tag_fixed e z, e.isInducing.specializes_iff,
      tag_fixed e z]
  rw [← hy, le_antisymm ((same y).mp le_rfl) ((same x).mpr le_rfl)]

/-- An autohomeomorphism first fixes the well-ordered tags, then every original point. -/
theorem rigid [WellFoundedLT X] [T0Space X] : RigidSpace P := by
  constructor
  intro e
  ext p
  cases p with
  | tag x => exact tag_fixed e x
  | tip x => exact tip_fixed e x
  | old x =>
    change e (ι x) = ι x
    have hs (y : X) : e (ι x) ⤳ a y ↔ x ⤳ y := by
      rw [← tag_fixed e y, e.isInducing.specializes_iff, old_tag_iff]
    cases he : e (ι x) with
    | tag y => exact (by simpa using e.injective (he.trans (tag_fixed e y).symm) : False).elim
    | tip y => exact (by simpa using e.injective (he.trans (tip_fixed e y).symm) : False).elim
    | old y =>
      simp only [he, old_tag_iff] at hs
      exact congrArg ι (((hs x).mpr (specializes_refl _)).antisymm
        ((hs y).mp (specializes_refl _))).eq

/-- The three layers are separated from one another by open sets. -/
theorem t0 [T0Space X] : T0Space P := by
  refine (t0Space_iff_inseparable P).mpr fun z w h ↦ ?_
  have eq (s : Set P) (ho : IsOpen s) := inseparable_iff_forall_isOpen.mp h s ho
  cases z <;> cases w
  · exact congrArg ι (oldEmbedding.isInducing.inseparable_iff.mp h).eq
  · exact False.elim ((eq _ (tags ∅)).mp trivial)
  · exact False.elim ((eq _ (tags ∅)).mp trivial)
  · exact False.elim ((eq _ (tags ∅)).mpr trivial)
  · exact congrArg a (tag_eq h.specializes)
  · exact False.elim ((eq _ (tags univ)).mp trivial)
  · exact False.elim ((eq _ (tags ∅)).mpr trivial)
  · exact False.elim ((eq _ (tags univ)).mpr trivial)
  · exact (tip_closed h.specializes).symm

/-- The tags do not change the sufficiency of well-ordered nets. -/
theorem pseudo (h : RadialMore.Pseudo X) : RadialMore.Pseudo P := by
  constructor
  intro A ha
  have gen {x y : P} (hs : x ⤳ y) (hy : y ∈ Aᶜ) : x ∈ Aᶜ :=
    fun hx ↦ hy (ha.mem (I := ℕ) (fun _ ↦ hx)
      (tendsto_const_nhds.mono_right hs.nhds_le_nhds))
  exact isOpen_compl_iff.mp
    ⟨(h.out _ (ha.preimage oldEmbedding.continuous)).isOpen_compl,
      fun x ↦ gen (specializes_tag x),
      fun _ hx _ hy ↦ gen (specializes_tip.mpr hy) hx⟩

/-- The compact Hausdorff tests detect all additional specializations. -/
theorem generated (h : CompactlyGeneratedSpace X) : CompactlyGeneratedSpace P := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  refine ⟨CompactlyGeneratedSpace.isOpen' ?_,
    fun x ↦ generalization_of_compact_tests hu (specializes_tag x),
    fun _ hx _ hy ↦ generalization_of_compact_tests hu (specializes_tip.mpr hy) hx⟩
  exact fun _ _ _ _ _ hf ↦ hu _ _ (oldEmbedding.continuous.comp hf)

/-- The tagged extension of a quasi-sober space is quasi-sober. -/
theorem sober (h : QuasiSober X) : QuasiSober P := by
  apply RadialLayers.quasiSober_of_isolate oldEmbedding.isEmbedding
  intro C U hc hu hne hm
  suffices choose : ∃ p ∈ C ∩ U, ∃ V, IsOpen V ∧ p ∈ V ∧ ∀ q ∈ C ∩ U, q ∈ V → q = p by
    obtain ⟨p, ⟨hp, hpU⟩, V, hv, hpV, hi⟩ := choose
    refine ⟨p, hp, ?_⟩
    have he : Cᶜ ∪ {p} = Cᶜ ∪ (U ∩ V) := by
      ext q
      by_cases hq : q ∈ C
      · exact or_congr Iff.rfl ⟨by rintro rfl; exact ⟨hpU, hpV⟩,
          fun hq' ↦ hi q ⟨hq, hq'.1⟩ hq'.2⟩
      · exact iff_of_true (Or.inl hq) (Or.inl hq)
    rw [he]
    exact hc.isOpen_compl.union (hu.inter hv)
  by_cases ht : ∃ x, a x ∈ C ∩ U
  · obtain ⟨x, hx⟩ := ht
    refine ⟨_, hx, _, tags {x}, rfl, ?_⟩
    rintro (y | y | y) hy hv
    · exact (hm ⟨y, hy⟩).elim
    · exact congrArg a hv
    · exact False.elim hv
  obtain ⟨_ | _ | x, hx⟩ := hne
  · exact (hm ⟨_, hx⟩).elim
  · exact (ht ⟨_, hx⟩).elim
  refine ⟨_, hx, _, tips {x}, rfl, ?_⟩
  rintro (y | y | y) hy hv
  · exact (hm ⟨y, hy⟩).elim
  · exact (ht ⟨y, hy⟩).elim
  · exact congrArg b hv

private theorem discrete_tags : IsDiscrete (range a) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨x, rfl⟩
  refine ⟨_, tags {x}, ?_⟩
  ext p
  constructor
  · rintro ⟨h, y, rfl⟩
    exact congrArg a h
  · rintro rfl
    exact ⟨rfl, mem_range_self _⟩

private theorem discrete_tips : IsDiscrete (range b) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨x, rfl⟩
  refine ⟨_, tips {x}, ?_⟩
  ext p
  constructor
  · rintro ⟨h, y, rfl⟩
    exact congrArg b h
  · rintro rfl
    exact ⟨rfl, mem_range_self _⟩

/-- The tags and endpoints contribute two discrete layers. -/
theorem dimension (h : CountableDimensionalSpace X) : CountableDimensionalSpace P := by
  obtain ⟨A, hA, hZ⟩ := h.out
  let B : Option (Option ℕ) → Set P
    | none => range a
    | some none => range b
    | some (some n) => ι '' A n
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option (Option ℕ))
  refine ⟨B ∘ f, eq_univ_of_forall fun z ↦ ?_, fun n ↦ ?_⟩
  · cases z with
    | old x =>
      obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ n, A n by rw [hA]; trivial)
      obtain ⟨n, hn⟩ := hf (some (some m))
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact ⟨x, hm, rfl⟩⟩
    | tag x =>
      obtain ⟨n, hn⟩ := hf none
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact mem_range_self x⟩
    | tip x =>
      obtain ⟨n, hn⟩ := hf (some none)
      exact mem_iUnion.mpr ⟨n, by rw [Function.comp_apply, hn]; exact mem_range_self x⟩
  · change ZeroDimensionalSpace (B (f n))
    rcases f n with _ | (_ | m)
    · have : DiscreteTopology (range a) := isDiscrete_iff_discreteTopology.mp discrete_tags
      exact inferInstanceAs (ZeroDimensionalSpace (range a))
    · have : DiscreteTopology (range b) := isDiscrete_iff_discreteTopology.mp discrete_tips
      exact inferInstanceAs (ZeroDimensionalSpace (range b))
    · exact PolishSpaces.zeroDimensionalSpace_image oldEmbedding.isInducing (hZ m)

/-- With no universal generalization in the original space, no point in
the extension is comparable with every other point. -/
theorem incomparable (h : ∀ x : X, ∃ y, ¬ x ⤳ y) (z : P) :
    ∃ w, ¬ (z ⤳ w ∨ w ⤳ z) := by
  cases z with
  | old x =>
    obtain ⟨y, hy⟩ := h x
    exact ⟨a y, fun hw ↦ hw.elim (fun hs ↦ hy (old_tag_iff.mp hs))
      (fun hs ↦ by simpa using meets_old hs)⟩
  | tag x =>
    obtain ⟨y, hy⟩ := h x
    have hn : x ≠ y := by rintro rfl; exact hy (specializes_refl _)
    exact ⟨a y, fun hw ↦ hw.elim (fun hs ↦ hn (tag_eq hs)) (fun hs ↦ hn (tag_eq hs).symm)⟩
  | tip x =>
    obtain ⟨y, hy⟩ := h x
    have hn : x ≠ y := by rintro rfl; exact hy (specializes_refl _)
    exact ⟨b y, fun hw ↦ hw.elim (fun hs ↦ hn (Point.tip.inj (tip_closed hs)).symm)
      (fun hs ↦ hn (Point.tip.inj (tip_closed hs)))⟩

open Cardinal in
omit [TopologicalSpace X] in
/-- Two further copies preserve the upper cardinal bound. -/
theorem size (h : #X ≤ 2 ^ continuum) : #P ≤ 2 ^ continuum := by
  let f : X ⊕ X ⊕ X → P := Sum.elim ι (Sum.elim a b)
  have hf : Function.Surjective f := by
    rintro (x | x | x)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl x), rfl⟩
    · exact ⟨.inr (.inr x), rfl⟩
  have ha := aleph0_le_continuum.trans (cantor _).le
  apply (mk_le_of_surjective hf).trans
  simp only [mk_sum, lift_id]
  exact add_le_of_le ha h (add_le_of_le ha h h)

end TopologyByExample.OrderedTags
