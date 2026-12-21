/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedTags
public import TopologyByExample.Spaces.UpperChain.Preservation
import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Incidence tags with finite neighbourhoods off the original space

Use one closed point for each comparison in a well-order. Its two incident
tags record the left and right arguments. The part outside the original
space is locally finite, which will allow us to retain coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IncidenceTags

/-- A comparison, regarded as an edge in a bipartite graph. -/
abbrev Edge (X : Type) [LinearOrder X] := {z : X × X // z.1 ≤ z.2}

/-- The original space, two copies of its underlying set and all comparisons. -/
inductive Point (X : Type) (o : LinearOrder X)
  /-- Original point. -/
  | old (x : X)
  /-- Left and right tags. -/
  | tag (t : X ⊕ X)
  /-- A closed point for each comparison. -/
  | tip (e : Edge X)

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "τ" => Point.tag (o := o)
local notation "a" => (fun x : X ↦ τ (Sum.inl x))
local notation "b" => (fun x : X ↦ τ (Sum.inr x))
local notation "c" => Point.tip (o := o)

instance : TopologicalSpace P where
  IsOpen U := IsOpen (ι ⁻¹' U) ∧ (∀ x, a x ∈ U → ι x ∈ U) ∧
    ∀ z, c z ∈ U → a z.val.1 ∈ U ∧ b z.val.2 ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ ↦ ⟨trivial, trivial⟩⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun x h ↦ ⟨hu.2.1 x h.1, hv.2.1 x h.2⟩,
    fun z h ↦ ⟨⟨(hu.2.2 z h.1).1, (hv.2.2 z h.2).1⟩, ⟨(hu.2.2 z h.1).2, (hv.2.2 z h.2).2⟩⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s h ↦ (hs s h).1
    · rintro x ⟨U, hu, h⟩
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.1 x h⟩
    · rintro z ⟨U, hu, h⟩
      exact ⟨mem_sUnion.mpr ⟨U, hu, ((hs U hu).2.2 z h).1⟩,
        mem_sUnion.mpr ⟨U, hu, ((hs U hu).2.2 z h).2⟩⟩

/-- The original space sits as an open subspace. -/
theorem oldEmbedding : IsOpenEmbedding ι := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (show Continuous ι from continuous_def.mpr fun _ h ↦ h.1) (fun _ _ h ↦ Point.old.inj h) ?_
  intro s hs
  refine ⟨?_, by simp, by simp⟩
  rwa [preimage_image_eq _ (show Function.Injective ι from fun _ _ h ↦ Point.old.inj h)]

private def slice (S : Set (X ⊕ X)) (E : Set (Edge X)) : Set P :=
  {p | match p with
  | .old _ => True
  | .tag x => x ∈ S
  | .tip z => z ∈ E}

private theorem tags (S : Set (X ⊕ X)) : IsOpen (slice S ∅) :=
  ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ h ↦ h.elim⟩

private theorem tips (E : Set (Edge X)) : IsOpen (slice univ E) :=
  ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ _ ↦ ⟨trivial, trivial⟩⟩

private theorem incidence (z : Edge X) :
    IsOpen (slice {.inl z.val.1, .inr z.val.2} {z}) := by
  refine ⟨isOpen_univ, fun _ _ ↦ trivial, ?_⟩
  intro w h
  change w = z at h
  subst w
  exact ⟨Or.inl rfl, Or.inr rfl⟩

private theorem old_left (x : X) : ι x ⤳ a x :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 x

private theorem left (z : Edge X) : a z.val.1 ⤳ c z :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2 z hx).1

private theorem right (z : Edge X) : b z.val.2 ⤳ c z :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2 z hx).2

private theorem tag_eq {x y : X ⊕ X} (h : τ x ⤳ τ y) : x = y :=
  specializes_iff_forall_open.mp h _ (tags {y}) rfl

private theorem meets_old {p : P} {x : X} (h : p ⤳ ι x) : p ∈ range ι :=
  specializes_iff_forall_open.mp h _ oldEmbedding.isOpen_range (mem_range_self x)

private theorem tip_closed {z : Edge X} {p : P} (h : c z ⤳ p) : p = c z := by
  cases p with
  | old y => simpa using meets_old h
  | tag y => exact False.elim (specializes_iff_forall_open.mp h _ (tags {y}) rfl)
  | tip y => exact congrArg c (show z = y from
      specializes_iff_forall_open.mp h _ (tips {y}) rfl).symm

private theorem diag (x : X) : ∃ z, a x ⤳ c z ∧ b x ⤳ c z :=
  ⟨⟨(x, x), le_rfl⟩, left _, right _⟩

/-- A compact set contains only finitely many added points. -/
theorem outside {A : Set P} (ha : IsCompact A) : (A \ range ι).Finite := by
  have localFin (x : P) : ∃ U, IsOpen U ∧ x ∈ U ∧ (U \ range ι).Finite := by
    cases x with
    | old x => exact ⟨_, oldEmbedding.isOpen_range, mem_range_self x, by simp⟩
    | tag t =>
      refine ⟨_, tags {t}, rfl, (finite_singleton (τ t)).subset ?_⟩
      rintro (y | y | y) ⟨h, hn⟩
      · exact (hn (mem_range_self y)).elim
      · exact congrArg τ h
      · exact False.elim h
    | tip z =>
      refine ⟨_, incidence z, rfl, (show ({c z, a z.val.1, b z.val.2} : Set P).Finite by simp
        ).subset ?_⟩
      rintro (y | y | y) ⟨h, hn⟩
      · exact (hn (mem_range_self y)).elim
      · change y ∈ ({.inl z.val.1, .inr z.val.2} : Set (X ⊕ X)) at h
        simp only [mem_insert_iff, mem_singleton_iff] at h
        rcases h with rfl | rfl <;> simp
      · exact Or.inl (congrArg c h)
  choose U hu hx hf using localFin
  obtain ⟨F, hF⟩ := ha.elim_finite_subcover U hu (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine (F.finite_toSet.biUnion (fun x _ ↦ hf x)).subset ?_
  rintro y ⟨hy, hn⟩
  obtain ⟨x, hfx, hxu⟩ := mem_iUnion₂.mp (hF hy)
  exact mem_iUnion₂.mpr ⟨x, hfx, hxu, hn⟩

private def enlarge (U : Set X) : Set P := {p | match p with
  | .old x => x ∈ U
  | .tag (.inl x) => x ∈ U
  | .tag (.inr _) => True
  | .tip z => z.val.1 ∈ U}

private theorem compact_trace {A : Set P} (ha : IsCompact A) (sa : IsSaturated A) :
    IsCompact (ι ⁻¹' A) := by
  by_cases he : ι ⁻¹' A = ∅
  · rw [he]
    exact isCompact_empty
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
  have op (j) : IsOpen (enlarge (U j)) :=
    ⟨hu j, fun _ h ↦ h, fun _ h ↦ ⟨h, trivial⟩⟩
  have sub : A ⊆ ⋃ j, enlarge (U j) := by
    intro p hp
    have h (y : X) (hy : ι y ⤳ p) :=
      mem_iUnion.mp (hcov (isSaturated_iff_forall_specLE.mp sa p hp _
        (specLE_iff_specializes.mpr hy)))
    apply mem_iUnion.mpr
    cases p with
    | old y => exact h y (specializes_refl _)
    | tag t =>
      cases t with
      | inl y => exact h y (old_left y)
      | inr y => exact ⟨(mem_iUnion.mp (hcov hx)).choose, trivial⟩
    | tip z => exact h _ ((old_left _).trans (left z))
  obtain ⟨F, hF⟩ := ha.elim_finite_subcover _ op sub
  refine ⟨F, fun y hy ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hF hy)
  exact mem_iUnion₂.mpr ⟨i, hi, h⟩

/-- A compact saturated intersection has a compact trace and only finitely
many points off that trace. -/
theorem coherent (h : CoherentSpace X) : CoherentSpace P := by
  have sat {A : Set P} (ha : IsSaturated A) : IsSaturated (ι ⁻¹' A) :=
    isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
      isSaturated_iff_forall_specLE.mp ha _ hx _ (SpecLE.map oldEmbedding.continuous hxy)
  refine ⟨fun A B ha sa hb sb ↦ ?_⟩
  have hc := h.isCompact_inter _ _ (compact_trace ha sa) (sat sa) (compact_trace hb sb) (sat sb)
  have hf : ((A ∩ B) \ range ι).Finite := (outside ha).subset fun _ hz ↦ ⟨hz.1.1, hz.2⟩
  have eq : ι '' (ι ⁻¹' A ∩ ι ⁻¹' B) ∪ ((A ∩ B) \ range ι) = A ∩ B := by
    rw [← preimage_inter, image_preimage_eq_inter_range, inter_union_sdiff]
  rw [← eq]
  exact (hc.image oldEmbedding.continuous).union hf.isCompact

/-- The points remain distinguishable. -/
theorem t0 [T0Space X] : T0Space P := by
  refine (t0Space_iff_inseparable P).mpr fun z w h ↦ ?_
  have eq (s : Set P) (ho : IsOpen s) := inseparable_iff_forall_isOpen.mp h s ho
  cases z <;> cases w
  · exact congrArg ι (oldEmbedding.isInducing.inseparable_iff.mp h).eq
  · exact False.elim ((eq _ (tags ∅)).mp trivial)
  · exact False.elim ((eq _ (tags ∅)).mp trivial)
  · exact False.elim ((eq _ (tags ∅)).mpr trivial)
  · exact congrArg τ (tag_eq h.specializes)
  · exact False.elim ((eq _ (tags univ)).mp trivial)
  · exact False.elim ((eq _ (tags ∅)).mpr trivial)
  · exact False.elim ((eq _ (tags univ)).mpr trivial)
  · exact (tip_closed h.specializes).symm

/-- Constant sequences detect the additional specializations. -/
theorem pseudo (h : RadialMore.Pseudo X) : RadialMore.Pseudo P := by
  constructor
  intro A ha
  have gen {x y : P} (hs : x ⤳ y) (hy : y ∈ Aᶜ) : x ∈ Aᶜ :=
    fun hx ↦ hy (ha.mem (I := ℕ) (fun _ ↦ hx)
      (tendsto_const_nhds.mono_right hs.nhds_le_nhds))
  exact isOpen_compl_iff.mp
    ⟨(h.out _ (ha.preimage oldEmbedding.continuous)).isOpen_compl,
      fun x ↦ gen (old_left x), fun z hz ↦ ⟨gen (left z) hz, gen (right z) hz⟩⟩

/-- Compact Hausdorff domains still detect openness. -/
theorem generated (h : CompactlyGeneratedSpace X) : CompactlyGeneratedSpace P := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  refine ⟨CompactlyGeneratedSpace.isOpen' ?_,
    fun x ↦ generalization_of_compact_tests hu (old_left x),
    fun z hz ↦ ⟨generalization_of_compact_tests hu (left z) hz,
      generalization_of_compact_tests hu (right z) hz⟩⟩
  exact fun _ _ _ _ _ hf ↦ hu _ _ (oldEmbedding.continuous.comp hf)

/-- A nonempty relatively open set made up of new points contains a
relatively isolated point. -/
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
  by_cases ht : ∃ x, τ x ∈ C ∩ U
  · obtain ⟨x, hx⟩ := ht
    refine ⟨_, hx, _, tags {x}, rfl, ?_⟩
    rintro (y | y | y) hy hv
    · exact (hm ⟨y, hy⟩).elim
    · exact congrArg τ hv
    · exact False.elim hv
  obtain ⟨_ | _ | x, hx⟩ := hne
  · exact (hm ⟨_, hx⟩).elim
  · exact (ht ⟨_, hx⟩).elim
  refine ⟨_, hx, _, tips {x}, rfl, ?_⟩
  rintro (y | y | y) hy hv
  · exact (hm ⟨y, hy⟩).elim
  · exact (ht ⟨y, hy⟩).elim
  · exact congrArg c hv

private theorem discrete_tags : IsDiscrete (range τ) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨x, rfl⟩
  refine ⟨_, tags {x}, ?_⟩
  ext p
  constructor
  · rintro ⟨h, y, rfl⟩
    exact congrArg τ h
  · rintro rfl
    exact ⟨rfl, mem_range_self _⟩

private theorem discrete_tips : IsDiscrete (range c) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨x, rfl⟩
  refine ⟨_, tips {x}, ?_⟩
  ext p
  constructor
  · rintro ⟨h, y, rfl⟩
    exact congrArg c h
  · rintro rfl
    exact ⟨rfl, mem_range_self _⟩

/-- The two extra layers are discrete. -/
theorem dimension (h : CountableDimensionalSpace X) : CountableDimensionalSpace P := by
  obtain ⟨A, hA, hZ⟩ := h.out
  let B : Option (Option ℕ) → Set P
    | none => range τ
    | some none => range c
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
    · have : DiscreteTopology (range τ) := isDiscrete_iff_discreteTopology.mp discrete_tags
      exact inferInstanceAs (ZeroDimensionalSpace (range τ))
    · have : DiscreteTopology (range c) := isDiscrete_iff_discreteTopology.mp discrete_tips
      exact inferInstanceAs (ZeroDimensionalSpace (range c))
    · exact PolishSpaces.zeroDimensionalSpace_image oldEmbedding.isInducing (hZ m)

open Cardinal in
omit [TopologicalSpace X] in
/-- The comparisons form a subset of the square of the original space. -/
theorem size (h : #X ≤ 2 ^ continuum) : #P ≤ 2 ^ continuum := by
  let f : X ⊕ (X ⊕ X) ⊕ Edge X → P := Sum.elim ι (Sum.elim τ c)
  have hf : Function.Surjective f := by
    rintro (x | x | x)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl x), rfl⟩
    · exact ⟨.inr (.inr x), rfl⟩
  have ha := aleph0_le_continuum.trans (cantor _).le
  apply (mk_le_of_surjective hf).trans
  simp only [mk_sum, lift_id]
  refine add_le_of_le ha h (add_le_of_le ha (add_le_of_le ha h h) ?_)
  refine (mk_le_of_injective (Subtype.val_injective (p := fun z : X × X ↦ z.1 ≤ z.2))).trans ?_
  rw [mk_prod, lift_id]
  exact mul_le_of_le ha h h

private theorem left_iff {x : X} {z : Edge X} : a x ⤳ c z ↔ x = z.val.1 := by
  refine ⟨fun h ↦ ?_, fun he ↦ he.symm ▸ left z⟩
  have h' : Sum.inl x ∈ ({.inl z.val.1, .inr z.val.2} : Set (X ⊕ X)) :=
    specializes_iff_forall_open.mp h _ (incidence z) rfl
  simpa using h'

private theorem right_iff {x : X} {z : Edge X} : b x ⤳ c z ↔ x = z.val.2 := by
  refine ⟨fun h ↦ ?_, fun he ↦ he.symm ▸ right z⟩
  have h' : Sum.inr x ∈ ({.inl z.val.1, .inr z.val.2} : Set (X ⊕ X)) :=
    specializes_iff_forall_open.mp h _ (incidence z) rfl
  simpa using h'

private theorem relation {x y : X} : (∃ p : P, a x ⤳ p ∧ b y ⤳ p) ↔ x ≤ y := by
  constructor
  · rintro ⟨(w | t | z), h, g⟩
    · simpa using meets_old h
    · simpa using (tag_eq h).trans (tag_eq g).symm
    · rw [left_iff.mp h, right_iff.mp g]
      exact z.property
  · exact fun h ↦ ⟨c ⟨(x, y), h⟩, left _, right _⟩

private theorem only_right {x : X} {p : P} (h : p ⤳ b x) : p = b x := by
  have op : IsOpen ({b x} : Set P) := by
    have he : ι ⁻¹' {b x} = ∅ := by ext; simp
    exact ⟨he.symm ▸ isOpen_empty, by simp, by simp⟩
  exact specializes_iff_forall_open.mp h _ op rfl

private def First (p : P) : Prop := ∀ q, p ⤳ q → q = p
private def Second (p : P) : Prop := ¬First p ∧ ∀ q, p ⤳ q → ¬First q → q = p

private theorem first_iff (p : P) : First p ↔ p ∈ range c := by
  cases p with
  | old x => simp [show ¬First (ι x) from fun h ↦ by simpa using h _ (old_left x)]
  | tag t =>
    have hn : ¬First (τ t) := by
      intro h
      cases t with
      | inl x =>
        obtain ⟨_, hs, _⟩ := diag x
        simpa using h _ hs
      | inr x =>
        obtain ⟨_, _, hs⟩ := diag x
        simpa using h _ hs
    simp [hn]
  | tip z => exact iff_of_true (fun _ h ↦ tip_closed h) (mem_range_self z)

private theorem second_iff (p : P) : Second p ↔ p ∈ range τ := by
  cases p with
  | old x =>
    have hn : ¬Second (ι x) := fun h ↦ by
      simpa using h.2 _ (old_left x) (by simp [first_iff])
    simp [hn]
  | tip z => simp [Second, first_iff]
  | tag x =>
    refine iff_of_true ⟨by simp [first_iff], ?_⟩ (mem_range_self x)
    rintro (y | y | y) h hy
    · simpa using meets_old h
    · exact congrArg τ (tag_eq h).symm
    · exact (hy ((first_iff _).mpr (mem_range_self _))).elim

private theorem first_map (e : P ≃ₜ P) (p : P) : First (e p) ↔ First p := by
  unfold First
  rw [e.surjective.forall]
  simp only [e.isInducing.specializes_iff, e.injective.eq_iff]

private theorem permutes (e : P ≃ₜ P) (t : X ⊕ X) : ∃ u, e (τ t) = τ u := by
  have map (p : P) : Second (e p) ↔ Second p := by
    unfold Second
    rw [e.surjective.forall]
    simp only [e.isInducing.specializes_iff, first_map, e.injective.eq_iff]
  obtain ⟨u, hu⟩ := (second_iff _).mp ((map _).mpr ((second_iff _).mpr (mem_range_self t)))
  exact ⟨_, hu.symm⟩

private theorem no_swap (e : P ≃ₜ P) (x y : X) : e (a x) ≠ b y := by
  intro h
  have hs := e.isInducing.specializes_iff.mpr (old_left x)
  rw [h] at hs
  simpa using e.injective ((only_right hs).trans h.symm)

private theorem permutes_left (e : P ≃ₜ P) (x : X) : ∃ y, e (a x) = a y := by
  obtain ⟨u | u, h⟩ := permutes e (.inl x)
  · exact ⟨u, h⟩
  · exact (no_swap e x u h).elim

private theorem permutes_right (e : P ≃ₜ P) (x : X) : ∃ y, e (b x) = b y := by
  obtain ⟨u | u, h⟩ := permutes e (.inr x)
  · exact (no_swap e.symm u x ((congrArg e.symm h.symm).trans (e.symm_apply_apply _))).elim
  · exact ⟨u, h⟩

private theorem increasing (e : P ≃ₜ P) {x y u v : X} (hx : e (a x) = a u)
    (hy : e (a y) = a v) (hxy : x ≤ y) : u ≤ v := by
  obtain ⟨z, hz⟩ := permutes_right e.symm v
  have he : e (b z) = b v := by rw [← hz, e.apply_symm_apply]
  have h : y ≤ z := by
    apply relation.mp
    obtain ⟨p, hp, hq⟩ := diag v
    refine ⟨e.symm (c p), ?_, ?_⟩
    · rwa [← e.isInducing.specializes_iff, hy, e.apply_symm_apply]
    · rwa [← e.isInducing.specializes_iff, he, e.apply_symm_apply]
  obtain ⟨p, hp, hq⟩ := relation.mpr (hxy.trans h)
  apply relation.mp
  rw [← hx, ← he]
  exact ⟨e p, e.isInducing.specializes_iff.mpr hp, e.isInducing.specializes_iff.mpr hq⟩

private theorem left_fixed [WellFoundedLT X] (e : P ≃ₜ P) (x : X) : e (a x) = a x := by
  have inc (g : P ≃ₜ P) (s : X) : ∀ t, g (a s) = a t → s ≤ t := by
    induction s using WellFoundedLT.induction with
    | ind s ih =>
      intro t ht
      by_contra! h
      obtain ⟨u, hu⟩ := permutes_left g t
      have eq := le_antisymm (increasing g hu ht h.le) (ih t h u hu)
      subst u
      exact h.ne (Sum.inl.inj (Point.tag.inj (g.injective (hu.trans ht.symm))))
  obtain ⟨y, hy⟩ := permutes_left e x
  have hr : e.symm (a y) = a x := by rw [← hy, e.symm_apply_apply]
  rw [hy, le_antisymm (inc e.symm y x hr) (inc e x y hy)]

private theorem right_fixed [WellFoundedLT X] (e : P ≃ₜ P) (x : X) : e (b x) = b x := by
  obtain ⟨y, hy⟩ := permutes_right e x
  have same (z : X) : z ≤ y ↔ z ≤ x := by
    rw [← relation, ← relation, ← hy, ← left_fixed e z, e.surjective.exists]
    simp only [e.isInducing.specializes_iff]
    rw [left_fixed e z]
  rw [hy, le_antisymm ((same y).mp le_rfl) ((same x).mpr le_rfl)]

private theorem tip_fixed [WellFoundedLT X] (e : P ≃ₜ P) (x : Edge X) : e (c x) = c x := by
  obtain ⟨y, hy⟩ := (first_iff _).mp ((first_map e _).mpr ((first_iff _).mpr (mem_range_self x)))
  have hl : x.val.1 = y.val.1 := left_iff.mp (by
    rw [hy, ← left_fixed e, e.isInducing.specializes_iff]; exact left x)
  have hr : x.val.2 = y.val.2 := right_iff.mp (by
    rw [hy, ← right_fixed e, e.isInducing.specializes_iff]; exact right x)
  exact hy.symm.trans (congrArg c (Subtype.ext (Prod.ext hl hr)).symm)

private theorem old_left_iff {x y : X} : ι x ⤳ a y ↔ x ⤳ y := by
  refine ⟨fun h ↦ specializes_iff_forall_open.mpr fun U hu hy ↦ ?_,
    fun h ↦ (oldEmbedding.isInducing.specializes_iff.mpr h).trans (old_left _)⟩
  have ho : IsOpen (enlarge U) := ⟨hu, fun _ h ↦ h, fun _ h ↦ ⟨h, trivial⟩⟩
  exact specializes_iff_forall_open.mp h _ ho hy

/-- The incidence relation recovers the well-order on the left tags.
It then fixes all points by their specializations. -/
theorem rigid [WellFoundedLT X] [T0Space X] : RigidSpace P := by
  constructor
  intro e
  have tags_fixed (t : X ⊕ X) : e (τ t) = τ t := by
    cases t with
    | inl x => exact left_fixed e x
    | inr x => exact right_fixed e x
  ext p
  cases p with
  | tag x => exact tags_fixed x
  | tip x => exact tip_fixed e x
  | old x =>
    change e (ι x) = ι x
    have hs (y : X) : e (ι x) ⤳ a y ↔ x ⤳ y := by
      rw [← left_fixed e y, e.isInducing.specializes_iff, old_left_iff]
    cases he : e (ι x) with
    | tag y => exact (by simpa using e.injective (he.trans (tags_fixed y).symm) : False).elim
    | tip y => exact (by simpa using e.injective (he.trans (tip_fixed e y).symm) : False).elim
    | old y =>
      simp only [he, old_left_iff] at hs
      exact congrArg ι (((hs x).mpr (specializes_refl _)).antisymm
        ((hs y).mp (specializes_refl _))).eq

/-- Every point is incomparable with some other point. -/
theorem incomparable [Nontrivial X] (z : P) : ∃ w, ¬ (z ⤳ w ∨ w ⤳ z) := by
  cases z with
  | old x =>
    exact ⟨b x, fun hw ↦ hw.elim (fun h ↦ by simpa using only_right h)
      (fun h ↦ by simpa using meets_old h)⟩
  | tag t =>
    obtain ⟨u, hu⟩ := exists_ne t
    exact ⟨τ u, fun hw ↦ hw.elim (fun h ↦ hu (tag_eq h).symm) (fun h ↦ hu (tag_eq h))⟩
  | tip x =>
    obtain ⟨y, hy⟩ := exists_ne x.val.1
    exact ⟨a y, fun hw ↦ hw.elim (fun h ↦ by simpa using tip_closed h)
      (fun h ↦ hy (left_iff.mp h))⟩

end TopologyByExample.IncidenceTags
