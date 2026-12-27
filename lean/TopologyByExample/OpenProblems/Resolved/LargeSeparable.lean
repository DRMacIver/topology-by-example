/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03

/-!
# Large hereditarily separable spaces

Let `X` be a well-ordered set and let `I` be an ideal of subsets of `X`. Call `U` open if for each
`x ∈ U` the points below `x` that are not in `U` form a set in `I`. Suppose that for each `D ⊆ X`
the set of all `d ∈ D` with `D ∩ (-∞, d) ∈ I` is countable. Then this set is dense in `D`, so `X`
is hereditarily separable, whatever its cardinality.

* If `I` consists of the finite sets, then `X` is totally disconnected. An additional point whose
  only neighbourhood is the whole space gives a space with a dispersion point.
* If `I` consists of the sets with finitely many limits from below, then every increasing sequence
  is a closed discrete set, so all compact sets are finite.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeSeparable

open FrontierMined

/-- An ideal of small subsets of a linear order such that each set has only countably many points
with small initial segments. -/
structure SegmentIdeal (X : Type) [LinearOrder X] where
  /-- The small sets. -/
  Small : Set X → Prop
  empty : Small ∅
  mono : ∀ {A B}, A ⊆ B → Small B → Small A
  union : ∀ {A B}, Small A → Small B → Small (A ∪ B)
  countable : ∀ D : Set X, {d ∈ D | Small (D ∩ Iio d)}.Countable

variable {X : Type} [LinearOrder X]

/-- The set `X`, to be topologised by an ideal. -/
def SegSpace (_I : SegmentIdeal X) : Type := X

/-- A set is open if it contains all points below each of its points, except for a small set. -/
instance (I : SegmentIdeal X) : TopologicalSpace (SegSpace I) where
  IsOpen U := ∀ x : X, x ∈ (U : Set X) → I.Small (Iio x \ U)
  isOpen_univ x _ := I.mono (fun _ h ↦ (h.2 (mem_univ _)).elim) I.empty
  isOpen_inter U V hU hV x hx :=
    I.mono (fun y hy ↦ by
      by_cases h : y ∈ (U : Set X)
      · exact Or.inr ⟨hy.1, fun h' ↦ hy.2 ⟨h, h'⟩⟩
      · exact Or.inl ⟨hy.1, h⟩) (I.union (hU x hx.1) (hV x hx.2))
  isOpen_sUnion C hC x hx := by
    obtain ⟨U, hUC, hxU⟩ := hx
    exact I.mono (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUC)) (hC U hUC x hxU)

variable (I : SegmentIdeal X)

theorem isOpen_iff {U : Set (SegSpace I)} :
    IsOpen U ↔ ∀ x : X, x ∈ (U : Set X) → I.Small (Iio x \ U) := Iff.rfl

theorem hereditarilySeparable [WellFoundedLT X] : HereditarilySeparableSpace (SegSpace I) := by
  refine ⟨fun D ↦ ?_⟩
  let E : Set X := {d ∈ (D : Set X) | I.Small ((D : Set X) ∩ Iio d)}
  have hED : E ⊆ D := fun _ h ↦ h.1
  refine ⟨⟨(Subtype.val ⁻¹' E : Set D), (I.countable D).preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro _ ⟨U, hU, rfl⟩ ⟨⟨b, hbD⟩, hbU⟩
  by_contra hne
  have hdis : ∀ e ∈ E, e ∉ U := fun e he heU ↦ hne ⟨⟨e, hED he⟩, heU, he⟩
  have hbE : b ∉ E := fun h ↦ hdis b h hbU
  obtain ⟨d, ⟨hdD, hdE⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X))
    ((D : Set X) \ E) ⟨b, hbD, hbE⟩
  refine hdE ⟨hdD, I.mono (fun y hy ↦ ?_) (hU b hbU)⟩
  have hyE : y ∈ E := by
    by_contra h
    exact hmin y ⟨hy.1, h⟩ hy.2
  exact ⟨lt_of_lt_of_le hy.2 (not_lt.mp (hmin b ⟨hbD, hbE⟩)), hdis y hyE⟩

/-! ### Finite sets -/

/-- The ideal of finite sets. -/
def finiteIdeal (X : Type) [LinearOrder X] : SegmentIdeal X where
  Small := Set.Finite
  empty := finite_empty
  mono h hB := hB.subset h
  union := Set.Finite.union
  countable D := by
    refine countable_of_injective_of_countable_image (f := fun d ↦ (D ∩ Iio d).ncard) ?_
      (to_countable _)
    have key {a b : X} (ha : a ∈ D) (hb : (D ∩ Iio b).Finite) (hab : a < b) :
        (D ∩ Iio a).ncard < (D ∩ Iio b).ncard :=
      Set.ncard_lt_ncard ⟨inter_subset_inter_right _ (Iio_subset_Iio hab.le),
        fun h ↦ lt_irrefl a (h ⟨ha, hab⟩).2⟩ hb
    intro a ha b hb hab
    rcases lt_trichotomy a b with h | h | h
    · exact absurd hab (key ha.1 hb.2 h).ne
    · exact h
    · exact absurd hab (key hb.1 ha.2 h).ne'

theorem totallyDisconnected [WellFoundedLT X] :
    TotallyDisconnectedSpace (SegSpace (finiteIdeal X)) := by
  refine ⟨fun S _ hS x hx y hy ↦ ?_⟩
  by_contra hxy
  obtain ⟨m, hm, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X)) (S : Set X) ⟨x, hx⟩
  have hy' : ∃ z ∈ (S : Set X), z ≠ m := by
    by_cases h : (x : X) = m
    · exact ⟨y, hy, fun h' ↦ hxy (h.trans h'.symm)⟩
    · exact ⟨x, hx, h⟩
  obtain ⟨z, hz, hzm⟩ := hy'
  obtain ⟨w, hw, hw1, hw2⟩ := hS (Iic m : Set X) (({m}ᶜ : Set X))
    (fun a ha ↦ finite_empty.subset fun b hb ↦ (hb.2 (hb.1.le.trans ha)).elim)
    (fun a _ ↦ (finite_singleton m).subset fun b hb ↦ by_contra hb.2)
    (fun a _ ↦ by
      by_cases h : (a : X) = m
      · exact Or.inl (le_of_eq h)
      · exact Or.inr h) ⟨m, hm, le_refl m⟩ ⟨z, hz, hzm⟩
  exact hmin w hw (lt_of_le_of_ne hw1 hw2)

/-! ### Sets with finitely many limits -/

/-- The points that are limits from below of the set `A`; a least element is included. -/
def lims (A : Set X) : Set X := {c | ∀ d < c, ∃ a ∈ A, d < a ∧ a < c}

theorem lims_mono {A B : Set X} (h : A ⊆ B) : lims A ⊆ lims B := fun _ hc d hd ↦
  let ⟨a, ha, h'⟩ := hc d hd
  ⟨a, h ha, h'⟩

theorem lims_union {A B : Set X} : lims (A ∪ B) ⊆ lims A ∪ lims B := by
  intro c hc
  by_contra h
  simp only [lims, mem_union, mem_ofPred_eq, not_or, not_forall] at h
  obtain ⟨⟨d, hd, h1⟩, e, he, h2⟩ := h
  obtain ⟨a, ha, h3, h4⟩ := hc (max d e) (max_lt hd he)
  rcases ha with ha | ha
  · exact h1 ⟨a, ha, (le_max_left _ _).trans_lt h3, h4⟩
  · exact h2 ⟨a, ha, (le_max_right _ _).trans_lt h3, h4⟩

theorem finite_isMin : {c : X | IsMin c}.Finite :=
  Set.Subsingleton.finite fun _ ha _ hb ↦ le_antisymm (not_lt.mp fun h ↦ ha.not_lt h)
    (not_lt.mp fun h ↦ hb.not_lt h)

theorem lims_empty_finite : (lims (∅ : Set X)).Finite := by
  refine finite_isMin.subset fun c hc ↦ ?_
  intro d hd
  by_contra h
  obtain ⟨a, ha, -⟩ := hc d (not_le.mp h)
  exact ha

/-- An infinite subset of a well-order contains a strictly increasing sequence. -/
theorem exists_strictMono [WellFoundedLT X] {S : Set X} (hS : S.Infinite) :
    ∃ s : ℕ → X, StrictMono s ∧ ∀ n, s n ∈ S := by
  let f := hS.natEmbedding
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) (fun n ↦ (f n : X))
  · exact ⟨fun n ↦ f (g n), fun m n h ↦ hg m n h, fun n ↦ (f (g n)).property⟩
  · exfalso
    obtain ⟨_, ⟨m, rfl⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X))
      (range fun n ↦ (f (g n) : X)) (range_nonempty _)
    have h1 : (f (g m) : X) = f (g (m + 1)) :=
      le_antisymm (not_lt.mp (hmin _ ⟨m + 1, rfl⟩)) (not_lt.mp (hg m (m + 1) m.lt_succ_self))
    exact absurd (g.injective (f.injective (Subtype.ext h1))) m.lt_succ_self.ne

/-- A bounded increasing sequence has a limit. -/
theorem exists_lim [WellFoundedLT X] {s : ℕ → X} (hs : StrictMono s) {d : X} (hd : ∀ n, s n < d) :
    ∃ c, (∀ n, s n < c) ∧ c ∈ lims (range s) := by
  obtain ⟨c, hc, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X)) {c | ∀ n, s n < c} ⟨d, hd⟩
  refine ⟨c, hc, fun e he ↦ ?_⟩
  by_contra h
  refine hmin e (fun n ↦ ?_) he
  by_contra h'
  exact h ⟨s (n + 1), ⟨n + 1, rfl⟩, (not_lt.mp h').trans_lt (hs n.lt_succ_self), hc _⟩

/-- An increasing sequence has at most one limit, apart from the least element. -/
theorem lims_range_finite {s : ℕ → X} (hs : StrictMono s) : (lims (range s)).Finite := by
  have key {a b : X} (ha : a ∈ lims (range s)) (hb : b ∈ lims (range s)) (hab : a < b) :
      IsMin a := by
    intro d hd
    by_contra hda
    obtain ⟨_, ⟨n, rfl⟩, hn, -⟩ := hb a hab
    have hstep (k : ℕ) : ∃ m, k ≤ m ∧ s m < a := by
      induction k with
      | zero =>
        obtain ⟨_, ⟨m, rfl⟩, -, hm⟩ := ha d (not_le.mp hda)
        exact ⟨m, m.zero_le, hm⟩
      | succ k ih =>
        obtain ⟨m, hkm, hm⟩ := ih
        obtain ⟨_, ⟨m', rfl⟩, h1, h2⟩ := ha (s m) hm
        exact ⟨m', hkm.trans_lt (hs.lt_iff_lt.mp h1), h2⟩
    obtain ⟨m, hnm, hm⟩ := hstep n
    exact lt_irrefl _ (((hs.monotone hnm).trans_lt hm).trans hn)
  have hsub : {a ∈ lims (range s) | ¬ IsMin a}.Subsingleton := by
    intro a ha b hb
    rcases lt_trichotomy a b with h | h | h
    · exact absurd (key ha.1 hb.1 h) ha.2
    · exact h
    · exact absurd (key hb.1 ha.1 h) hb.2
  refine (finite_isMin.union hsub.finite).subset fun a ha ↦ ?_
  by_cases h : IsMin a
  · exact Or.inl h
  · exact Or.inr ⟨ha, h⟩

/-- The ideal of sets with finitely many limits. -/
def limitIdeal (X : Type) [LinearOrder X] [WellFoundedLT X] : SegmentIdeal X where
  Small A := (lims A).Finite
  empty := lims_empty_finite
  mono h hB := hB.subset (lims_mono h)
  union hA hB := (hA.union hB).subset lims_union
  countable D := by
    let F (d : X) : Set X := {e ∈ D ∩ Iio d | ∀ c ∈ lims (D ∩ Iio d), c ≤ e}
    have hF (d : X) : (F d).Finite := by
      by_contra h
      obtain ⟨s, hs, hsF⟩ := exists_strictMono h
      obtain ⟨c, hc, hcl⟩ := exists_lim hs fun n ↦ (hsF n).1.2
      have h1 : c ∈ lims (D ∩ Iio d) :=
        lims_mono (range_subset_iff.mpr fun n ↦ (hsF n).1) hcl
      exact lt_irrefl _ ((hc 0).trans_le ((hsF 0).2 c h1))
    refine countable_of_injective_of_countable_image
      (f := fun d ↦ ((lims (D ∩ Iio d)).ncard, (F d).ncard)) ?_ (to_countable _)
    have key {a b : X} (ha : a ∈ D) (hb : (lims (D ∩ Iio b)).Finite) (hab : a < b)
        (h1 : (lims (D ∩ Iio a)).ncard = (lims (D ∩ Iio b)).ncard) :
        (F a).ncard < (F b).ncard := by
      have h2 : D ∩ Iio a ⊆ D ∩ Iio b := inter_subset_inter_right _ (Iio_subset_Iio hab.le)
      have h3 : lims (D ∩ Iio a) = lims (D ∩ Iio b) :=
        Set.eq_of_subset_of_ncard_le (lims_mono h2) h1.ge hb
      refine Set.ncard_lt_ncard ⟨fun e he ↦ ⟨h2 he.1, h3 ▸ he.2⟩, fun h ↦ ?_⟩ (hF b)
      have h4 : a ∈ F b := by
        refine ⟨⟨ha, hab⟩, fun c hc ↦ ?_⟩
        rw [← h3] at hc
        by_contra hca
        obtain ⟨e, he, h5, -⟩ := hc a (not_le.mp hca)
        exact lt_asymm h5 he.2
      exact lt_irrefl a (h h4).1.2
    intro a ha b hb hab
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp hab
    rcases lt_trichotomy a b with h | h | h
    · exact absurd h2 (key ha.1 hb.2 h h1).ne
    · exact h
    · exact absurd h2 (key hb.1 ha.2 h h1.symm).ne'

theorem anticompact [WellFoundedLT X] : AnticompactSpace (SegSpace (limitIdeal X)) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  let K₀ : Set X := K
  have hinf' : K₀.Infinite := hinf
  obtain ⟨s, hs, hsK⟩ := exists_strictMono hinf'
  have hclosed (T : Set (SegSpace (limitIdeal X))) (hT : T ⊆ range s) : IsClosed T := by
    refine ⟨fun x _ ↦ ?_⟩
    refine (limitIdeal X).mono (B := range s) (fun y hy ↦ hT (by_contra hy.2)) ?_
    exact lims_range_finite hs
  let K' : Set (SegSpace (limitIdeal X)) := range s
  have hc : IsCompact K' :=
    hK.of_isClosed_subset (hclosed _ subset_rfl) (range_subset_iff.mpr hsK)
  have hd : DiscreteTopology K' := by
    refine discreteTopology_iff_forall_isClosed.mpr fun T ↦ ?_
    refine isClosed_induced_iff.mpr ⟨Subtype.val '' T, hclosed _ ?_,
      preimage_image_eq _ Subtype.val_injective⟩
    exact image_subset_iff.mpr fun x _ ↦ x.property
  exact (Set.infinite_range_of_injective hs.injective) (hc.finite ⟨hd⟩)

/-! ### A point whose only neighbourhood is the whole space -/

/-- The space `Y` with an additional point whose only neighbourhood is the whole space. -/
inductive Generic (Y : Type) : Type
  | /-- The additional point. -/ top : Generic Y
  | /-- The points of `Y`. -/ pt (y : Y) : Generic Y

instance (Y : Type) [TopologicalSpace Y] : TopologicalSpace (Generic Y) where
  IsOpen U := (.top ∈ U → U = Set.univ) ∧ IsOpen (Generic.pt ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ rfl, isOpen_univ⟩
  isOpen_inter U V hU hV := ⟨fun h ↦ by rw [hU.1 h.1, hV.1 h.2, univ_inter], hU.2.inter hV.2⟩
  isOpen_sUnion C hC := by
    refine ⟨fun ⟨U, hUC, hU⟩ ↦ ?_, ?_⟩
    · rw [(hC U hUC).1 hU] at hUC
      exact univ_subset_iff.mp (subset_sUnion_of_mem hUC)
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hC U hU).2

variable {Y : Type} [TopologicalSpace Y]

omit [TopologicalSpace Y] in
theorem pt_injective : Function.Injective (Generic.pt : Y → Generic Y) := fun _ _ h ↦ by
  cases h; rfl

theorem isOpenEmbedding_pt : IsOpenEmbedding (Generic.pt : Y → Generic Y) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun U hU ↦ hU.2)
    pt_injective fun U hU ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨_, _, h⟩ := h
    cases h
  · rwa [preimage_image_eq _ pt_injective]

theorem generic_dispersion [TotallyDisconnectedSpace Y] : HasDispersionPoint (Generic Y) where
  isPreconnected_univ U V hU hV h hUn hVn := by
    rw [univ_inter] at hUn hVn ⊢
    rcases h (mem_univ Generic.top) with h | h
    · rwa [hU.1 h, univ_inter]
    · rwa [hV.1 h, inter_univ]
  exists_point := by
    refine ⟨.top, ?_⟩
    have h1 : ({.top}ᶜ : Set (Generic Y)) = range .pt := by
      ext (_ | y) <;> simp
    rw [h1]
    exact isOpenEmbedding_pt.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

theorem generic_hereditarilySeparable [HereditarilySeparableSpace Y] :
    HereditarilySeparableSpace (Generic Y) := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hD, hDS⟩ := HereditarilySeparableSpace.out (Generic.pt ⁻¹' S : Set Y)
  let g : (Generic.pt ⁻¹' S : Set Y) → S := fun y ↦ ⟨.pt y.val, y.property⟩
  refine ⟨⟨g '' D ∪ Subtype.val ⁻¹' {Generic.top}, (hD.image g).union
    ((countable_singleton _).preimage Subtype.val_injective), ?_⟩⟩
  have hg : Continuous g :=
    (isOpenEmbedding_pt.continuous.comp continuous_subtypeVal).subtype_mk _
  rintro ⟨_ | y, hy⟩
  · exact subset_closure (Or.inr rfl)
  · exact closure_mono subset_union_left
      (image_closure_subset_closure_image hg ⟨⟨y, hy⟩, hDS _, rfl⟩)

/-- A type with more than `2 ^ 𝔠` elements and a well-order. -/
abbrev Big : Type := (#(Set (Set ℝ))).ord.ToType

theorem not_big_le : ¬ #Big ≤ 2 ^ 𝔠 := by
  rw [mk_ord_toType, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  exact not_le.mpr (Cardinal.cantor _)

/-- There is a hereditarily separable, totally disconnected space with more than `2 ^ 𝔠` points. -/
theorem op8981 : Curated100Frontier8981 :=
  ⟨SegSpace (finiteIdeal Big), inferInstance, hereditarilySeparable _, totallyDisconnected,
    not_big_le⟩

/-- There is a hereditarily separable space with a countable dispersion set and more than `2 ^ 𝔠`
points. -/
theorem op10622 : Curated100Frontier10622 :=
  have := totallyDisconnected (X := Big)
  ⟨SegSpace (finiteIdeal Big), inferInstance, inferInstance, hereditarilySeparable _, not_big_le⟩

theorem not_generic_le : ¬ #(Generic (SegSpace (finiteIdeal Big))) ≤ 2 ^ 𝔠 := fun h ↦
  not_big_le ((mk_le_of_injective (pt_injective (Y := SegSpace (finiteIdeal Big)))).trans h)

/-- There is a hereditarily separable space with a dispersion point and more than `2 ^ 𝔠`
points. -/
theorem op9579 : Curated100Frontier9579 :=
  have := totallyDisconnected (X := Big)
  have := hereditarilySeparable (finiteIdeal Big)
  ⟨Generic (SegSpace (finiteIdeal Big)), inferInstance, generic_dispersion,
    generic_hereditarilySeparable, not_generic_le⟩

/-- There is a hereditarily separable biconnected space with more than `2 ^ 𝔠` points. -/
theorem op9900 : Curated100Frontier9900 :=
  have := totallyDisconnected (X := Big)
  have := hereditarilySeparable (finiteIdeal Big)
  have : HasDispersionPoint (Generic (SegSpace (finiteIdeal Big))) := generic_dispersion
  ⟨Generic (SegSpace (finiteIdeal Big)), inferInstance, inferInstance,
    generic_hereditarilySeparable, not_generic_le⟩

/-- There is a hereditarily separable space with more than `2 ^ 𝔠` points in which all compact
sets are finite. -/
theorem op9515 : Curated100Frontier9515 :=
  ⟨SegSpace (limitIdeal Big), inferInstance, anticompact, hereditarilySeparable _, not_big_le⟩

/-- There is a space with countable spread and a countable dispersion set that has more than
`2 ^ 𝔠` points. -/
theorem op11458 : RankedTriple0817 :=
  have := totallyDisconnected (X := Big)
  have := hereditarilySeparable (finiteIdeal Big)
  ⟨SegSpace (finiteIdeal Big), inferInstance, not_big_le,
    countableSpread_of_hereditarilySeparable, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.LargeSeparable
