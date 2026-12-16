/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.HahnMazurkiewicz
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A space with a cofinite shadow copy

Let `Y` be a rigid, Hausdorff, locally arc connected space without isolated points and of
cardinality at least the continuum. Add to `Y` a shadow copy: a set is open when its trace on `Y`
is open, its trace on the shadows is empty or cofinite, and it contains `y` whenever it contains
the shadow of `y`.

The points of `Y` are separated by open sets from some other point, while a shadow is separated
from no point; so a homeomorphism preserves `Y`, restricts to a homeomorphism of `Y`, hence is the
identity on `Y`, and then fixes each shadow, the only shadow in the closure of its point. The tails
of the shadows of a sequence of distinct points, together with those points, are compact saturated
sets with empty intersection, so the space is not well-filtered. Near a point of `Y` the space is
`Y`; an open set containing a shadow is arc connected: a point of `Y` leaves its path component
towards a shadow along an arc of `Y` whose endpoint is replaced by that shadow, and shadows are
joined through the cofinite shadow set, along which every injective path is continuous.

The rigid square gives the example.

The declarations are in the namespace `TopologyByExample.ShadowedRigid`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal
open scoped unitInterval

namespace TopologyByExample.ShadowedRigid

/-- The points of `Y` together with a shadow copy of them. -/
inductive Pt (Y : Type)
  | base (y : Y)
  | shadow (y : Y)

namespace Pt

variable {Y : Type} [TopologicalSpace Y]

/-- Open sets: open trace on `Y`, empty or cofinite trace on the shadows, and closed under
passing from a shadow to its point. -/
def IsOpenSet (U : Set (Pt Y)) : Prop :=
  IsOpen (base ⁻¹' U) ∧ ((shadow ⁻¹' U).Nonempty → (shadow ⁻¹' U)ᶜ.Finite) ∧
    ∀ y, shadow y ∈ U → base y ∈ U

/-- The topology of the shadowed space. -/
instance : TopologicalSpace (Pt Y) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp, fun _ _ ↦ mem_univ _⟩
  isOpen_inter s t hs ht := by
    have hs' : IsOpenSet s := hs
    have ht' : IsOpenSet t := ht
    refine ⟨hs'.1.inter ht'.1, fun hne ↦ ?_, fun y hy ↦ ⟨hs'.2.2 y hy.1, ht'.2.2 y hy.2⟩⟩
    obtain ⟨y₀, hy₀⟩ := hne
    have h1 := hs'.2.1 ⟨y₀, hy₀.1⟩
    have h2 := ht'.2.1 ⟨y₀, hy₀.2⟩
    refine (h1.union h2).subset fun y hy ↦ ?_
    by_contra h
    simp only [mem_union, mem_compl_iff, not_or, not_not, mem_preimage] at h
    exact hy ⟨h.1, h.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rintro ⟨y, s, hsS, hys⟩
      exact ((hS s hsS).2.1 ⟨y, hys⟩).subset fun z hz hzs ↦ hz ⟨s, hsS, hzs⟩
    · rintro y ⟨s, hsS, hys⟩
      exact ⟨s, hsS, (hS s hsS).2.2 y hys⟩

/-- Openness in the shadowed space. -/
theorem isOpenIff {U : Set (Pt Y)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

omit [TopologicalSpace Y] in
/-- The inclusion of `Y` is injective. -/
theorem baseInjective : Injective (base : Y → Pt Y) := fun _ _ h ↦ Pt.base.inj h

omit [TopologicalSpace Y] in
/-- The shadow map is injective. -/
theorem shadowInjective : Injective (shadow : Y → Pt Y) := fun _ _ h ↦ Pt.shadow.inj h

/-- The inclusion of `Y` is continuous. -/
theorem continuousBase : Continuous (base : Y → Pt Y) := continuous_def.2 fun _ hU ↦ hU.1

/-- The inclusion of `Y` is open. -/
theorem isOpenImageBase {V : Set Y} (hV : IsOpen V) : IsOpen (base '' V : Set (Pt Y)) := by
  refine ⟨by rwa [preimage_image_eq _ baseInjective], ?_, ?_⟩
  · rintro ⟨y, z, -, h⟩
    cases h
  · rintro y ⟨z, -, h⟩
    cases h

/-- The complement of a point of `Y` and its shadow is open. -/
theorem isOpenAway [T1Space Y] (y : Y) :
    IsOpen ({p | p ≠ base y ∧ p ≠ shadow y} : Set (Pt Y)) := by
  refine ⟨?_, fun _ ↦ ?_, fun z hz ↦ ⟨?_, ?_⟩⟩
  · have : (base ⁻¹' {p : Pt Y | p ≠ base y ∧ p ≠ shadow y}) = {y}ᶜ := by
      ext z
      simp
    rw [this]
    exact isOpen_compl_singleton
  · refine (finite_singleton y).subset fun z hz ↦ ?_
    simp only [mem_compl_iff, mem_preimage, mem_ofPred_eq, ne_eq, reduceCtorEq,
      not_false_eq_true, Pt.shadow.injEq, true_and, not_not] at hz
    exact hz
  · simp only [ne_eq, Pt.base.injEq]
    intro h
    subst h
    exact hz.2 rfl
  · simp

/-- The complement of a shadow is open. -/
theorem isOpenNotShadow (y : Y) : IsOpen ({p | p ≠ shadow y} : Set (Pt Y)) := by
  refine ⟨?_, fun _ ↦ ?_, fun z _ ↦ by simp⟩
  · have : (base ⁻¹' {p : Pt Y | p ≠ shadow y}) = Set.univ := by
      ext z
      simp
    rw [this]
    exact isOpen_univ
  · refine (finite_singleton y).subset fun z hz ↦ ?_
    simpa using hz

/-- The points of the closure of a point. -/
theorem memClosureSingleton [T1Space Y] {x q : Pt Y} (h : x ∈ closure ({q} : Set (Pt Y))) :
    x = q ∨ ∃ y, q = base y ∧ x = shadow y := by
  cases q with
  | shadow w =>
    left
    by_contra hne
    obtain ⟨z, hz, hzq⟩ := mem_closure_iff.1 h _ (isOpenNotShadow w) hne
    exact hz hzq
  | base w =>
    by_contra hne
    push Not at hne
    have hx : x ∈ {p : Pt Y | p ≠ base w ∧ p ≠ shadow w} := ⟨hne.1, hne.2 w rfl⟩
    obtain ⟨z, hz, hzq⟩ := mem_closure_iff.1 h _ (isOpenAway w) hx
    rw [mem_singleton_iff] at hzq
    exact hz.1 hzq

/-- A shadow lies in the closure of its point. -/
theorem shadowMemClosure (y : Y) : shadow y ∈ closure ({base y} : Set (Pt Y)) :=
  mem_closure_iff.2 fun _ hU hy ↦ ⟨base y, hU.2.2 y hy, rfl⟩

/-- A point is separated from some other point. -/
def Sep (p : Pt Y) : Prop :=
  ∃ q, q ≠ p ∧ ∃ U V : Set (Pt Y), IsOpen U ∧ IsOpen V ∧ p ∈ U ∧ q ∈ V ∧ Disjoint U V

/-- A point of a nontrivial Hausdorff `Y` is separated from another point. -/
theorem sepBase [T2Space Y] [Nontrivial Y] (y : Y) : Sep (base y) := by
  obtain ⟨z, hz⟩ := exists_ne y
  obtain ⟨U, V, hU, hV, hyU, hzV, hUV⟩ := t2_separation hz.symm
  exact ⟨base z, fun h ↦ hz (baseInjective h), base '' U, base '' V, isOpenImageBase hU,
    isOpenImageBase hV, mem_image_of_mem _ hyU, mem_image_of_mem _ hzV,
    (disjoint_image_iff baseInjective).2 hUV⟩

/-- A shadow is separated from no point. -/
theorem notSepShadow [Infinite Y] (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite)
    (y : Y) : ¬ Sep (shadow y) := by
  rintro ⟨q, -, U, V, hU, hV, hpU, hqV, hUV⟩
  have hUf := hU.2.1 ⟨y, hpU⟩
  cases q with
  | shadow z =>
    have hVf := hV.2.1 ⟨z, hqV⟩
    obtain ⟨w, hw⟩ := ((hUf.union hVf).infinite_compl).nonempty
    simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not] at hw
    exact disjoint_left.1 hUV hw.1 hw.2
  | base z =>
    obtain ⟨w, hwV, hwU⟩ := ((hinf _ hV.1 ⟨z, hqV⟩).sdiff hUf).nonempty
    simp only [mem_compl_iff, mem_preimage, not_not] at hwU
    exact disjoint_left.1 hUV (hU.2.2 w hwU) hwV

/-- Homeomorphisms preserve separation from some point. -/
theorem sepMap (h : Pt Y ≃ₜ Pt Y) {p : Pt Y} (hp : Sep p) : Sep (h p) := by
  obtain ⟨q, hq, U, V, hU, hV, hpU, hqV, hUV⟩ := hp
  exact ⟨h q, h.injective.ne hq, h '' U, h '' V, h.isOpenMap U hU, h.isOpenMap V hV,
    mem_image_of_mem _ hpU, mem_image_of_mem _ hqV, (disjoint_image_iff h.injective).2 hUV⟩

/-- The underlying point of `Y`. -/
def proj : Pt Y → Y
  | base y => y
  | shadow y => y

section Rigid

variable [T2Space Y] [Infinite Y] (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite)
include hinf

omit [T2Space Y] in
/-- A point separated from another point lies in `Y`. -/
theorem baseOfSep {p : Pt Y} (hp : Sep p) : p = base (proj p) := by
  cases p with
  | base y => rfl
  | shadow y => exact absurd hp (notSepShadow hinf y)

/-- A homeomorphism maps `Y` into `Y`. -/
theorem mapBase (h : Pt Y ≃ₜ Pt Y) (y : Y) : h (base y) = base (proj (h (base y))) :=
  baseOfSep hinf (sepMap h (sepBase y))

/-- The restriction of a homeomorphism to `Y` is continuous. -/
theorem continuousProj (h : Pt Y ≃ₜ Pt Y) : Continuous fun y : Y ↦ proj (h (base y)) := by
  refine continuous_def.2 fun V hV ↦ ?_
  have : (fun y : Y ↦ proj (h (base y))) ⁻¹' V = base ⁻¹' (h ⁻¹' (base '' V)) := by
    ext y
    simp only [mem_preimage]
    rw [mapBase hinf h y, baseInjective.mem_set_image]
    rfl
  rw [this]
  exact ((isOpenImageBase hV).preimage h.continuous).1

/-- The shadowed space of a rigid space is rigid. -/
theorem rigidSpace [RigidSpace Y] : RigidSpace (Pt Y) := by
  refine ⟨fun h ↦ ?_⟩
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ proj (h (base y))
      invFun := fun y ↦ proj (h.symm (base y))
      left_inv := fun y ↦ by
        change proj (h.symm (base (proj (h (base y))))) = y
        rw [← mapBase hinf h y, h.symm_apply_apply]
        rfl
      right_inv := fun y ↦ by
        change proj (h (base (proj (h.symm (base y))))) = y
        rw [← mapBase hinf h.symm y, h.apply_symm_apply]
        rfl
      continuous_toFun := continuousProj hinf h
      continuous_invFun := continuousProj hinf h.symm }
  have hg := RigidSpace.out g
  have hb : ∀ y, h (base y) = base y := fun y ↦ by
    rw [mapBase hinf h y]
    exact congrArg base (congrArg (fun f : Y ≃ₜ Y ↦ f y) hg)
  ext p
  cases p with
  | base y => exact hb y
  | shadow y =>
    have hmem : h (shadow y) ∈ closure ({base y} : Set (Pt Y)) := by
      have := mem_closure_image h.continuous.continuousAt (shadowMemClosure y)
      rwa [image_singleton, hb y] at this
    rcases memClosureSingleton hmem with he | ⟨z, hz, he⟩
    · exfalso
      have hs := sepMap h.symm (he ▸ sepBase y : Sep (h (shadow y)))
      rw [h.symm_apply_apply] at hs
      exact notSepShadow hinf y hs
    · rw [he, (baseInjective hz).symm]
      rfl

end Rigid

section WellFiltered

variable [T1Space Y] [Infinite Y]

/-- The tail of a sequence of distinct points, with their shadows. -/
def tail (e : ℕ ↪ Y) (m : ℕ) : Set (Pt Y) :=
  {p | ∃ n, m ≤ n ∧ (p = base (e n) ∨ p = shadow (e n))}

omit [TopologicalSpace Y] [T1Space Y] [Infinite Y] in
/-- The tails decrease. -/
theorem tailMono (e : ℕ ↪ Y) {a b : ℕ} (hab : a ≤ b) : tail e b ⊆ tail e a := by
  rintro p ⟨n, hn, hp⟩
  exact ⟨n, hab.trans hn, hp⟩

omit [T1Space Y] [Infinite Y] in
/-- Each tail is compact. -/
theorem isCompactTail (e : ℕ ↪ Y) (m : ℕ) : IsCompact (tail e m) := by
  classical
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcover (show shadow (e m) ∈ tail e m from
    ⟨m, le_rfl, Or.inr rfl⟩))
  have hfin : (shadow ⁻¹' U i₀)ᶜ.Finite := (hU i₀).2.1 ⟨_, hi₀⟩
  have hF : (tail e m \ U i₀).Finite := by
    refine ((hfin.image base).union (hfin.image shadow)).subset ?_
    rintro p ⟨⟨n, -, rfl | rfl⟩, hpU⟩
    · exact Or.inl ⟨e n, fun h ↦ hpU ((hU i₀).2.2 _ h), rfl⟩
    · exact Or.inr ⟨e n, hpU, rfl⟩
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hU (fun p hp ↦ hcover hp.1)
  refine ⟨insert i₀ t, fun p hp ↦ ?_⟩
  by_cases hpU : p ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hpU⟩
  · obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.1 (ht ⟨hp, hpU⟩)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hpi⟩

omit [Infinite Y] in
/-- Each tail is saturated. -/
theorem isSaturatedTail (e : ℕ ↪ Y) (m : ℕ) : IsSaturated (tail e m) := by
  refine isSaturated_iff_forall_specLE.2 fun x hx q hxq ↦ ?_
  rcases memClosureSingleton hxq with rfl | ⟨y, rfl, rfl⟩
  · exact hx
  · obtain ⟨n, hn, h | h⟩ := hx
    · cases h
    · cases h
      exact ⟨n, hn, Or.inl rfl⟩

omit [TopologicalSpace Y] [T1Space Y] [Infinite Y] in
/-- The tails have empty intersection. -/
theorem sInterTail (e : ℕ ↪ Y) : ⋂₀ range (tail e) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨n, -, h1⟩ := mem_sInter.1 hx _ (mem_range_self 0)
  obtain ⟨k, hk, h2⟩ := mem_sInter.1 hx _ (mem_range_self (n + 1))
  rcases h1 with rfl | rfl <;> rcases h2 with h | h <;>
    simp only [Pt.base.injEq, Pt.shadow.injEq, reduceCtorEq, e.injective.eq_iff] at h <;> omega

/-- The shadowed space of an infinite `T₁` space is not well-filtered. -/
theorem notWellFilteredSpace : ¬ WellFilteredSpace (Pt Y) := by
  intro hW
  let e := Infinite.natEmbedding Y
  obtain ⟨K, ⟨m, rfl⟩, hK⟩ := hW.exists_subset_of_sInter_subset (range (tail e))
    ⟨_, mem_range_self 0⟩
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact ⟨tail e (max a b), mem_range_self _, tailMono e (le_max_left a b),
        tailMono e (le_max_right a b)⟩)
    (by
      rintro _ ⟨m, rfl⟩
      exact ⟨isCompactTail e m, isSaturatedTail e m⟩)
    ∅ isOpen_empty (by rw [sInterTail])
  exact hK (show base (e m) ∈ tail e m from ⟨m, le_rfl, Or.inl rfl⟩)

end WellFiltered

section Arcs

/-- Injective paths staying in a set make the set injectively path connected. -/
theorem injectivelyPathConnectedSpaceOf {X : Type*} [TopologicalSpace X] (S : Set X)
    (h : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ S) :
    InjectivelyPathConnectedSpace S := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpS⟩ := h x x.property y y.property fun h ↦ hxy (Subtype.ext h)
  exact ⟨⟨⟨fun t ↦ ⟨p t, hpS t⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
    Subtype.ext p.target⟩, fun s t hst ↦ hp (congrArg Subtype.val hst)⟩

/-- A property of all values passes to a concatenation. -/
theorem transForall {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y) (q : Path y z)
    (Q : X → Prop) (hp : ∀ t, Q (p t)) (hq : ∀ t, Q (q t)) : ∀ t, Q (p.trans q t) := by
  intro t
  rw [Path.trans_apply]
  split_ifs
  · exact hp _
  · exact hq _

/-- Concatenation of injective paths meeting only at the junction is injective. -/
theorem injectiveTrans {X : Type*} [TopologicalSpace X] {x y z : X} (p : Path x y) (q : Path y z)
    (hp : Injective p) (hq : Injective q) (hmeet : ∀ s t, p s = q t → q t = y) :
    Injective (p.trans q) := by
  refine injective_path_trans p q hp hq fun s t h ↦ ?_
  have hy := hmeet s t h
  exact ⟨hp (h.trans (hy.trans p.target.symm)), hq (hy.trans q.source.symm)⟩

/-- Reversal keeps injectivity. -/
theorem injectiveSymm {X : Type*} [TopologicalSpace X] {x y : X} (p : Path x y)
    (hp : Injective p) : Injective p.symm := by
  intro s t h
  simp only [Path.symm_apply] at h
  exact unitInterval.symm_involutive.injective (hp h)

/-- Every injective map into the shadows is a continuous path. -/
theorem continuousShadow {φ : I → Y} (hφ : Injective φ) :
    Continuous fun t ↦ (shadow (φ t) : Pt Y) := by
  refine continuous_def.2 fun O hO ↦ ?_
  by_cases hne : (shadow ⁻¹' O).Nonempty
  · have hfin : (φ ⁻¹' (shadow ⁻¹' O)ᶜ).Finite := (hO.2.1 hne).preimage hφ.injOn
    have hcl : IsClosed (φ ⁻¹' (shadow ⁻¹' O)ᶜ) := hfin.isClosed
    have := hcl.isOpen_compl
    rw [← preimage_compl, compl_compl] at this
    exact this
  · have : (fun t ↦ (shadow (φ t) : Pt Y)) ⁻¹' O = ∅ :=
      eq_empty_of_forall_notMem fun t ht ↦ hne ⟨φ t, ht⟩
    rw [this]
    exact isOpen_empty

omit [TopologicalSpace Y] in
/-- An injective map of the interval into a cofinite set with prescribed distinct endpoints. -/
theorem existsCoreMap (hcard : 𝔠 ≤ #Y) {S : Set Y} (hS : Sᶜ.Finite) {c d : Y} (hc : c ∈ S)
    (hd : d ∈ S) (hcd : c ≠ d) :
    ∃ φ : I → Y, Injective φ ∧ φ 0 = c ∧ φ 1 = d ∧ ∀ t, φ t ∈ S := by
  have : Infinite Y := Cardinal.infinite_iff.2 (aleph0_lt_continuum.le.trans hcard)
  set S' : Set Y := S \ {c, d}
  have hfin : (S'ᶜ).Finite := by
    refine (hS.union (toFinite ({c, d} : Set Y))).subset fun z hz ↦ ?_
    simp only [S', mem_compl_iff, mem_sdiff, not_and, not_not] at hz
    by_cases hzS : z ∈ S
    · exact Or.inr (hz hzS)
    · exact Or.inl hzS
  have hmk : #S' = #Y := by
    have := mk_compl_of_infinite (S'ᶜ) (hfin.lt_aleph0.trans_le (aleph0_le_mk Y))
    rwa [compl_compl] at this
  obtain ⟨j⟩ := (Cardinal.le_def I S').1 (by rw [mk_unitInterval, hmk]; exact hcard)
  classical
  refine ⟨fun t ↦ if t = 0 then c else if t = 1 then d else (j t : Y), ?_, by simp, ?_, ?_⟩
  · have hj : ∀ t, (j t : Y) ≠ c ∧ (j t : Y) ≠ d := fun t ↦ by
      have := (j t).property
      simp only [S', mem_sdiff, mem_insert_iff, mem_singleton_iff, not_or] at this
      exact this.2
    intro s t hst
    simp only at hst
    by_cases hs0 : s = 0
    · by_cases ht0 : t = 0
      · rw [hs0, ht0]
      · by_cases ht1 : t = 1
        · simp only [hs0, ht1, ↓reduceIte, one_ne_zero] at hst
          exact (hcd hst).elim
        · simp only [hs0, ht0, ht1, ↓reduceIte] at hst
          exact ((hj t).1 hst.symm).elim
    · by_cases hs1 : s = 1
      · by_cases ht0 : t = 0
        · simp only [hs1, ht0, ↓reduceIte, one_ne_zero] at hst
          exact (hcd hst.symm).elim
        · by_cases ht1 : t = 1
          · rw [hs1, ht1]
          · simp only [hs1, ht0, ht1, ↓reduceIte, one_ne_zero] at hst
            exact ((hj t).2 hst.symm).elim
      · by_cases ht0 : t = 0
        · simp only [hs0, hs1, ht0, ↓reduceIte] at hst
          exact ((hj s).1 hst).elim
        · by_cases ht1 : t = 1
          · simp only [hs0, hs1, ht1, ↓reduceIte, one_ne_zero] at hst
            exact ((hj s).2 hst).elim
          · simp only [hs0, hs1, ht0, ht1, ↓reduceIte] at hst
            exact j.injective (Subtype.ext hst)
  · simp
  · intro t
    by_cases h0 : t = 0
    · simp [h0, hc]
    · by_cases h1 : t = 1
      · simp [h1, hd]
      · simp only [h0, h1, ↓reduceIte]
        exact (j t).property.1

/-- An arc of `Y` whose endpoint is replaced by its shadow. -/
noncomputable def approach {a w : Y} (α : Path a w) : Path (base a) (shadow w : Pt Y) where
  toFun t := by
    classical
    exact if t = 1 then shadow w else base (α t)
  continuous_toFun := by
    classical
    refine continuous_def.2 fun O hO ↦ ?_
    by_cases hw : shadow w ∈ O
    · have : (fun t ↦ if t = 1 then (shadow w : Pt Y) else base (α t)) ⁻¹' O =
          α ⁻¹' (base ⁻¹' O) := by
        ext t
        by_cases ht : t = 1
        · subst ht
          simp only [mem_preimage, ↓reduceIte, Path.target]
          exact ⟨fun _ ↦ hO.2.2 w hw, fun _ ↦ hw⟩
        · simp [ht]
      rw [this]
      exact hO.1.preimage α.continuous
    · have : (fun t ↦ if t = 1 then (shadow w : Pt Y) else base (α t)) ⁻¹' O =
          α ⁻¹' (base ⁻¹' O) ∩ {1}ᶜ := by
        ext t
        by_cases ht : t = 1
        · subst ht
          simp [hw]
        · simp [ht]
      rw [this]
      exact (hO.1.preimage α.continuous).inter isOpen_compl_singleton
  source' := by simp
  target' := by simp

/-- Values of an approach arc. -/
theorem approachApply {a w : Y} (α : Path a w) (t : I) :
    approach α t = shadow w ∨ approach α t = base (α t) := by
  classical
  change (if t = 1 then shadow w else base (α t)) = shadow w ∨
    (if t = 1 then shadow w else base (α t)) = base (α t)
  by_cases ht : t = 1
  · simp [ht]
  · simp [ht]

/-- An approach arc meets the shadows only at its endpoint. -/
theorem approachShadow {a w z : Y} (α : Path a w) {t : I} (h : approach α t = shadow z) :
    t = 1 ∧ z = w := by
  classical
  change (if t = 1 then shadow w else base (α t)) = shadow z at h
  by_cases ht : t = 1
  · simp only [ht, ↓reduceIte, Pt.shadow.injEq] at h
    exact ⟨ht, h.symm⟩
  · simp [ht] at h

/-- An approach arc along an injective path is injective. -/
theorem approachInjective {a w : Y} (α : Path a w) (hα : Injective α) :
    Injective (approach α) := by
  classical
  intro s t h
  change (if s = 1 then shadow w else base (α s)) = (if t = 1 then shadow w else base (α t)) at h
  by_cases hs : s = 1 <;> by_cases ht : t = 1 <;> simp only [hs, ht, ↓reduceIte, reduceCtorEq,
    Pt.base.injEq] at h
  · rw [hs, ht]
  · exact hα h

end Arcs

section LocallyArc

variable [T2Space Y] [LocallyArcConnectedSpace Y]
  (hinf : ∀ U : Set Y, IsOpen U → U.Nonempty → U.Infinite) (hcard : 𝔠 ≤ #Y)
include hinf hcard

omit hcard in
/-- Inside an open set containing a shadow, a point of `Y` reaches a shadow by an arc. -/
theorem existsApproach {U : Set (Pt Y)} (hU : IsOpen U) {s : Y} (hs : shadow s ∈ U) {a : Y}
    (ha : base a ∈ U) (E : Set Y) (hE : E.Finite) :
    ∃ w, w ∉ E ∧ shadow w ∈ U ∧ ∃ α : Path a w, Injective α ∧
      ∀ t, α t ∈ pathComponentIn (base ⁻¹' U) a := by
  set A : Set Y := base ⁻¹' U
  have haA : a ∈ A := ha
  set P := pathComponentIn A a
  have hPo : IsOpen P := hU.1.pathComponentIn a
  have hPinf := hinf P hPo ⟨a, mem_pathComponentIn_self haA⟩
  have hfin : (shadow ⁻¹' U)ᶜ.Finite := hU.2.1 ⟨s, hs⟩
  obtain ⟨w, hwP, hw⟩ := (hPinf.sdiff ((hfin.union hE).union (finite_singleton a))).nonempty
  simp only [mem_union, mem_compl_iff, mem_preimage, mem_singleton_iff, not_or, not_not] at hw
  obtain ⟨⟨hwU, hwE⟩, hwa⟩ := hw
  have hJ : JoinedIn P a w := (isPathConnected_pathComponentIn haA).joinedIn a
    (mem_pathComponentIn_self haA) w hwP
  obtain ⟨r, hr, hrr⟩ := PathLoopErasure.path_contains_injective hJ.somePath (Ne.symm hwa)
  refine ⟨w, hwE, hwU, r, hr, fun t ↦ ?_⟩
  obtain ⟨u, hu⟩ := hrr ⟨t, rfl⟩
  rw [← hu]
  exact hJ.somePath_mem u

omit [T2Space Y] [LocallyArcConnectedSpace Y] hinf in
/-- An arc in `U` from a point of `Y` to a shadow, continuing an approach arc through shadows. -/
theorem arcFromApproach {U : Set (Pt Y)} (hU : IsOpen U) {a w c : Y} (α : Path a w)
    (hα : Injective α) (hαP : ∀ t, α t ∈ pathComponentIn (base ⁻¹' U) a) (hwU : shadow w ∈ U)
    (hc : shadow c ∈ U) :
    ∃ p : Path (base a) (shadow c : Pt Y), Injective p ∧ ∀ t, p t ∈ U ∧
      ((∃ z, p t = shadow z) ∨ ∃ z ∈ pathComponentIn (base ⁻¹' U) a, p t = base z) := by
  have hγ : ∀ t, approach α t ∈ U ∧ ((∃ z, approach α t = shadow z) ∨
      ∃ z ∈ pathComponentIn (base ⁻¹' U) a, approach α t = base z) := by
    intro t
    rcases approachApply α t with h | h <;> rw [h]
    · exact ⟨hwU, Or.inl ⟨w, rfl⟩⟩
    · exact ⟨(pathComponentIn_subset (hαP t) : α t ∈ base ⁻¹' U), Or.inr ⟨α t, hαP t, rfl⟩⟩
  by_cases hwc : w = c
  · subst hwc
    exact ⟨approach α, approachInjective α hα, hγ⟩
  obtain ⟨φ, hφ, hφ0, hφ1, hφS⟩ := existsCoreMap hcard (hU.2.1 ⟨c, hc⟩) hwU hc hwc
  let q : Path (shadow w : Pt Y) (shadow c) :=
    { toFun := fun t ↦ shadow (φ t)
      continuous_toFun := continuousShadow hφ
      source' := by simp [hφ0]
      target' := by simp [hφ1] }
  have hq : Injective q := fun s t h ↦ hφ (shadowInjective h)
  refine ⟨(approach α).trans q, injectiveTrans _ _ (approachInjective α hα) hq ?_,
    transForall _ _ (fun x ↦ x ∈ U ∧ ((∃ z, x = shadow z) ∨
      ∃ z ∈ pathComponentIn (base ⁻¹' U) a, x = base z)) hγ
      fun t ↦ ⟨hφS t, Or.inl ⟨φ t, rfl⟩⟩⟩
  intro s t h
  change approach α s = shadow (φ t) at h
  obtain ⟨-, hz⟩ := approachShadow α h
  change shadow (φ t) = shadow w
  rw [hz]

/-- An open set containing a shadow is injectively path connected. -/
theorem injectivelyPathConnectedOfShadow {U : Set (Pt Y)} (hU : IsOpen U) {s : Y}
    (hs : shadow s ∈ U) :
    InjectivelyPathConnectedSpace U := by
  have key : ∀ x ∈ U, ∀ y ∈ U, x ≠ y → (∃ c, y = shadow c) →
      ∃ p : Path x y, Injective p ∧ ∀ t, p t ∈ U := by
    rintro x hx y hy hxy ⟨c, rfl⟩
    cases x with
    | base a =>
      obtain ⟨w, -, hwU, α, hα, hαP⟩ := existsApproach hinf hU hy hx ∅ finite_empty
      obtain ⟨p, hp, hpU⟩ := arcFromApproach hcard hU α hα hαP hwU hy
      exact ⟨p, hp, fun t ↦ (hpU t).1⟩
    | shadow b =>
      have hbc : b ≠ c := fun h ↦ hxy (by rw [h])
      obtain ⟨φ, hφ, hφ0, hφ1, hφS⟩ := existsCoreMap hcard (hU.2.1 ⟨c, hy⟩) hx hy hbc
      exact ⟨{ toFun := fun t ↦ shadow (φ t)
               continuous_toFun := continuousShadow hφ
               source' := by simp [hφ0]
               target' := by simp [hφ1] }, fun s t h ↦ hφ (shadowInjective h), hφS⟩
  refine injectivelyPathConnectedSpaceOf U fun x hx y hy hxy ↦ ?_
  cases y with
  | shadow c => exact key x hx _ hy hxy ⟨c, rfl⟩
  | base b =>
    cases x with
    | shadow c =>
      obtain ⟨p, hp, hpU⟩ := key _ hy _ hx (Ne.symm hxy) ⟨c, rfl⟩
      exact ⟨p.symm, injectiveSymm p hp, fun t ↦ hpU _⟩
    | base a =>
      set A : Set Y := base ⁻¹' U
      by_cases hab : b ∈ pathComponentIn A a
      · have hab' : a ≠ b := fun h ↦ hxy (by rw [h])
        obtain ⟨r, hr, hrr⟩ := PathLoopErasure.path_contains_injective hab.somePath hab'
        refine ⟨r.map continuousBase, baseInjective.comp hr, fun t ↦ ?_⟩
        obtain ⟨u, hu⟩ := hrr ⟨t, rfl⟩
        change base (r t) ∈ U
        rw [← hu]
        exact hab.somePath_mem u
      · obtain ⟨w₁, -, hw₁U, α, hα, hαP⟩ := existsApproach hinf hU hs hx ∅ finite_empty
        obtain ⟨w, -, hwU, β, hβ, hβP⟩ := existsApproach hinf hU hs hy ∅ finite_empty
        have hdisj : ∀ z, z ∈ pathComponentIn A a → z ∉ pathComponentIn A b := by
          intro z hza hzb
          apply hab
          rw [← pathComponentIn_congr hza, pathComponentIn_congr hzb]
          exact mem_pathComponentIn_self (show b ∈ A from hy)
        obtain ⟨p, hp, hpU⟩ := arcFromApproach hcard hU α hα hαP hw₁U hwU
        let p₃ := (approach β).symm
        have hp₃ : Injective p₃ := injectiveSymm _ (approachInjective β hβ)
        have hp₃U : ∀ t, p₃ t ∈ U ∧ (p₃ t = shadow w ∨
            ∃ z ∈ pathComponentIn A b, p₃ t = base z) := by
          intro t
          rcases approachApply β (σ t) with h | h
          · refine ⟨?_, Or.inl ?_⟩
            · change approach β (σ t) ∈ U
              rw [h]
              exact hwU
            · exact h
          · refine ⟨?_, Or.inr ⟨β (σ t), hβP _, h⟩⟩
            change approach β (σ t) ∈ U
            rw [h]
            exact (pathComponentIn_subset (hβP _) : β (σ t) ∈ base ⁻¹' U)
        refine ⟨p.trans p₃, injectiveTrans _ _ hp hp₃ ?_,
          transForall _ _ (· ∈ U) (fun t ↦ (hpU t).1) fun t ↦ (hp₃U t).1⟩
        intro s' t h
        rcases (hp₃U t).2 with h3 | ⟨z, hzb, h3⟩
        · exact h3
        · exfalso
          rw [h3] at h
          rcases (hpU s').2 with ⟨z', h1⟩ | ⟨z', hza, h1⟩
          · rw [h1] at h
            cases h
          · rw [h1] at h
            have hzz := baseInjective h
            subst hzz
            exact hdisj _ hza hzb
/-- The shadowed space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace (Pt Y) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  cases x with
  | base y =>
    obtain ⟨V, hV, hyV, hVU, hVarc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open y (base ⁻¹' U) hU.1 hx
    exact ⟨base '' V, isOpenImageBase hV, mem_image_of_mem _ hyV, image_subset_iff.2 hVU,
      injectivelyPathConnectedSpace_image continuousBase baseInjective V⟩
  | shadow s => exact ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedOfShadow hinf hcard hU hx⟩

end LocallyArc

end Pt

end TopologyByExample.ShadowedRigid
