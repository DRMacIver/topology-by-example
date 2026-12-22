/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CountableChainOrders
import Mathlib.Topology.CompactOpen

/-!
# Linear orders as Alexandrov spaces

The hereditarily connected `T₀` Alexandrov spaces are the linear orders with their upper sets as
open sets, and their homeomorphisms are the order automorphisms. This file derives relations
between the properties of the homeomorphism group and those of the space, in particular for
countable spaces, from the corresponding facts about linear orders.

Three results need less: the one on the compact-open topology holds for all hereditarily connected
`T₀` spaces, the one on Cantor–Bendixson rank for all hereditarily connected spaces, and the one
on countable homeomorphism groups for all countable spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Hereditarily connected spaces -/

/-- The specialisation order of a hereditarily connected `T₀` space. -/
private noncomputable abbrev chainOrder (X : Type u) [TopologicalSpace X] [T0Space X]
    [HereditarilyConnectedSpace X] : LinearOrder X where
  le x y := y ⤳ x
  le_refl := specializes_refl
  le_trans _ _ _ h k := k.trans h
  le_antisymm _ _ h k := (k.antisymm h).eq
  le_total x y := HereditarilyConnectedSpace.specializes_or_specializes y x
  toDecidableLE := Classical.decRel _

/-- In a hereditarily connected `T₀` space whose homeomorphism group is a topological group in the
compact-open topology, the identity is the only homeomorphism. -/
theorem rigidSpace_of_compactOpenHomeoGroup [T0Space X] [HereditarilyConnectedSpace X]
    [CompactOpenHomeoGroup X] : RigidSpace X := by
  let _ := chainOrder X
  have up {U : Set X} (hU : IsOpen U) {x y : X} (hxy : x ≤ y) (hx : x ∈ U) : y ∈ U :=
    Specializes.mem_open hxy hU hx
  have mono (h : X ≃ₜ X) : Monotone h := fun x y hxy ↦ Specializes.map hxy h.continuous
  -- No homeomorphism moves a point up.
  have key (h : X ≃ₜ X) (x : X) : h x ≤ x := by
    by_contra! hx
    let g : X ≃ₜ X :=
      { toFun := fun y ↦ max y (h y)
        invFun := fun y ↦ min y (h.symm y)
        left_inv := fun y ↦ by
          rcases le_total y (h y) with hy | hy
          · have := mono h hy
            simp only [max_eq_right hy, h.symm_apply_apply]
            exact min_eq_right hy
          · have := mono h.symm hy
            rw [h.symm_apply_apply] at this
            simp only [max_eq_left hy]
            exact min_eq_left this
        right_inv := fun y ↦ by
          rcases le_total y (h.symm y) with hy | hy
          · have := mono h hy
            rw [h.apply_symm_apply] at this
            simp only [min_eq_left hy]
            exact max_eq_left this
          · simp only [min_eq_right hy, h.apply_symm_apply]
            exact max_eq_right hy
        continuous_toFun := ⟨fun U hU ↦ by
          have : (fun y ↦ max y (h y)) ⁻¹' U = U ∪ h ⁻¹' U := by
            ext y
            refine ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
            · rcases max_choice y (h y) with e | e
              · exact .inl (e ▸ hy)
              · exact .inr (show h y ∈ U from e ▸ hy)
            · rcases hy with hy | hy
              exacts [up hU (le_max_left _ _) hy, up hU (le_max_right _ _) hy]
          rw [this]
          exact hU.union (hU.preimage h.continuous)⟩
        continuous_invFun := ⟨fun U hU ↦ by
          have : (fun y ↦ min y (h.symm y)) ⁻¹' U = U ∩ h.symm ⁻¹' U := by
            ext y
            refine ⟨fun hy ↦ ⟨up hU (min_le_left _ _) hy, up hU (min_le_right _ _) hy⟩,
              fun hy ↦ ?_⟩
            rcases min_choice y (h.symm y) with e | e
            · exact (show min y (h.symm y) ∈ U from e.symm ▸ hy.1)
            · exact (show min y (h.symm y) ∈ U from e.symm ▸ hy.2)
          rw [this]
          exact hU.inter (hU.preimage h.symm.continuous)⟩ }
    let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    have hind : IsInducing (fun h : X ≃ₜ X ↦ (⟨h, h.continuous⟩ : C(X, X))) := ⟨rfl⟩
    have h₁ : g ⤳ Homeomorph.refl X := by
      rw [← hind.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
      exact fun y ↦ le_max_left y (h y)
    have h₂ := h₁.map CompactOpenHomeoGroup.continuous_symm
    rw [← hind.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi] at h₂
    have h₃ : h x ≤ g.symm (h x) := h₂ (h x)
    have h₄ : g.symm (h x) = x := by
      change min (h x) (h.symm (h x)) = x
      rw [h.symm_apply_apply]
      exact min_eq_right hx.le
    exact (h₄ ▸ h₃).not_gt hx
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ le_antisymm (key h x) ?_⟩
  simpa using mono h (key h.symm x)

/-- A hereditarily connected space of finite Cantor–Bendixson rank is finite: every subset
has at most one isolated point. -/
theorem finite_of_hereditarilyConnected_finiteCantorBendixsonRank
    [HereditarilyConnectedSpace X] [FiniteCantorBendixsonRankSpace X] : Finite X := by
  have key (s : Set X) : (s \ cbDerivedSet s).Subsingleton := by
    rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩
    by_contra hne
    rcases HereditarilyConnectedSpace.specializes_or_specializes x y with h | h
    · have hs : {x} ⊆ s \ {y} := singleton_subset_iff.2 ⟨hx, hne⟩
      exact hy' ⟨hy, closure_mono hs h.mem_closure⟩
    · have hs : {y} ⊆ s \ {x} := singleton_subset_iff.2 ⟨hy, Ne.symm hne⟩
      exact hx' ⟨hx, closure_mono hs h.mem_closure⟩
  have fin (n : ℕ) : (cbDerivedSetIter n (univ : Set X))ᶜ.Finite := by
    induction n with
    | zero => simp [cbDerivedSetIter]
    | succ n ih =>
      refine (ih.union (key (cbDerivedSetIter n univ)).finite).subset fun x hx ↦ ?_
      by_cases h : x ∈ cbDerivedSetIter n (univ : Set X)
      · exact .inr ⟨h, hx⟩
      · exact .inl h
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  have := fin n
  rw [hn, compl_empty] at this
  exact Set.finite_univ_iff.1 this

/-- A quasi-sober hereditarily connected Alexandrov space is Artinian. -/
theorem artinianSpace_of_hereditarilyConnected_quasiSober [HereditarilyConnectedSpace X]
    [AlexandrovDiscrete X] [QuasiSober X] : ArtinianSpace X := by
  refine ⟨WellFounded.apply (WellFounded.wellFounded_iff_has_min.2 fun 𝒰 ⟨U₀, hU₀⟩ ↦ ?_)⟩
  have hc : IsClosed (⋃ U ∈ 𝒰, (U : Set X)ᶜ) := by
    rw [← isOpen_compl_iff, compl_iUnion₂]
    simp only [compl_compl]
    exact isOpen_iInter₂ fun U _ ↦ U.isOpen
  rcases (⋃ U ∈ 𝒰, (U : Set X)ᶜ).eq_empty_or_nonempty with h | h
  · refine ⟨U₀, hU₀, fun V hV hlt ↦ hlt.not_ge fun x _ ↦ ?_⟩
    by_contra hx
    exact (h ▸ mem_biUnion hV hx : x ∈ (∅ : Set X))
  · have irr : IsIrreducible (⋃ U ∈ 𝒰, (U : Set X)ᶜ) := by
      refine ⟨h, fun u v hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩ ↦ ?_⟩
      rcases HereditarilyConnectedSpace.subset_or_subset hu hv with huv | huv
      · exact ⟨x, hx, hxu, huv hxu⟩
      · exact ⟨y, hy, huv hyv, hyv⟩
    obtain ⟨p, hp⟩ := QuasiSober.sober irr hc
    obtain ⟨U, hU, hpU⟩ := mem_iUnion₂.1 hp.mem
    refine ⟨U, hU, fun V hV hlt ↦ hlt.not_ge fun x hxU ↦ ?_⟩
    by_contra hxV
    exact (hp.mem_closed_set_iff U.isOpen.isClosed_compl).1 hpU (mem_biUnion hV hxV) hxU

/-- A countable space with an abelian homeomorphism group and finitely many homeomorphism orbits
has countably many homeomorphisms. -/
theorem countableHomeomorphismGroup_of_abelian_finitelyManyOrbits [Countable X]
    [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : CountableHomeomorphismGroup X := by
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.1
    (inferInstance : FinitelyManyOrbitsSpace X)
  have := hS.to_subtype
  refine ⟨Function.Injective.countable (f := fun (g : X ≃ₜ X) (s : S) ↦ g s) fun f g hfg ↦ ?_⟩
  ext x
  obtain ⟨s, hs, k, rfl⟩ := h x
  have hf := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k f) s
  have hg := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k g) s
  simp only [Homeomorph.trans_apply] at hf hg
  rw [hf, hg, show f s = g s from congrFun hfg ⟨s, hs⟩]

/-! ### Linear orders with their upper sets as open sets -/

namespace ChainSpace

open CountableChain

private theorem exists_order [T0Space X] [HereditarilyConnectedSpace X] [AlexandrovDiscrete X] :
    ∃ _ : LinearOrder X, ∀ s : Set X, IsOpen s ↔ IsUpperSet s := by
  let _ := chainOrder X
  refine ⟨inferInstance, fun s ↦ ⟨fun hs x y hxy hx ↦ Specializes.mem_open hxy hs hx, fun hs ↦ ?_⟩⟩
  rw [isOpen_iff_forall_specializes]
  exact fun x y hxy hy ↦ hs hxy hy

section

variable [LinearOrder X] (hX : ∀ s : Set X, IsOpen s ↔ IsUpperSet s)
include hX

/-- Specialisation is the reverse order. -/
theorem specializes_iff {x y : X} : x ⤳ y ↔ y ≤ x := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ h (Ici y) ((hX _).2 (IsUpperSet.Ici y)) self_mem_Ici, fun h U hU hy ↦ ?_⟩
  exact (hX U).1 hU h hy

/-- Continuous self-maps are the monotone maps. -/
theorem continuous_iff {f : X → X} : Continuous f ↔ Monotone f := by
  refine ⟨fun h x y hxy ↦ ?_, fun h ↦ ⟨fun U hU ↦ ?_⟩⟩
  · exact (specializes_iff hX).1 (((specializes_iff hX).2 hxy).map h)
  · rw [hX] at hU ⊢
    exact fun x y hxy hx ↦ hU (h hxy) hx

/-- An order automorphism is a homeomorphism. -/
theorem exists_homeo (g : X ≃o X) : ∃ h : X ≃ₜ X, ∀ x, h x = g x :=
  ⟨{ g.toEquiv with
      continuous_toFun := (continuous_iff hX).2 g.monotone
      continuous_invFun := (continuous_iff hX).2 g.symm.monotone }, fun _ ↦ rfl⟩

/-- A homeomorphism is an order automorphism. -/
theorem exists_iso (h : X ≃ₜ X) : ∃ g : X ≃o X, ∀ x, g x = h x :=
  ⟨{ h.toEquiv with
      map_rel_iff' := fun {a b} ↦ by
        refine ⟨fun hab ↦ ?_, fun hab ↦ (continuous_iff hX).1 h.continuous hab⟩
        simpa using (continuous_iff hX).1 h.symm.continuous hab }, fun _ ↦ rfl⟩

private theorem countable_iso [CountableHomeomorphismGroup X] : Countable (X ≃o X) := by
  have := CountableHomeomorphismGroup.out (X := X)
  choose F hF using exists_homeo hX
  refine Function.Injective.countable (f := F) fun g g' h ↦ ?_
  ext x
  rw [← hF, ← hF, h]

private theorem exists_transversal [FinitelyManyOrbitsSpace X] :
    ∃ S : Set X, S.Finite ∧ ∀ x, ∃ s ∈ S, x ∈ orbit s := by
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.1
    (inferInstance : FinitelyManyOrbitsSpace X)
  refine ⟨S, hS, fun x ↦ ?_⟩
  obtain ⟨s, hs, k, rfl⟩ := h x
  obtain ⟨g, hg⟩ := exists_iso hX k
  exact ⟨s, hs, g, hg s⟩

private theorem exists_free (h : ¬HomeomorphismFixedPointProperty X) :
    ∃ g : X ≃o X, ∀ x, g x ≠ x := by
  by_contra! h'
  refine h ⟨fun k ↦ ?_⟩
  obtain ⟨g, hg⟩ := exists_iso hX k
  obtain ⟨x, hx⟩ := h' g
  exact ⟨x, by rw [← hg, hx]⟩

/-- An automorphism without fixed points refutes the homeomorphism fixed-point property. -/
theorem not_fixedPoint {g : X ≃o X} (hg : ∀ x, g x ≠ x) :
    ¬HomeomorphismFixedPointProperty X := fun h ↦ by
  obtain ⟨k, hk⟩ := exists_homeo hX g
  obtain ⟨x, hx⟩ := h.out k
  exact hg x (by rw [← hk, hx])

private theorem exists_trivial (h : ¬∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∃ z : X, ∀ g : X ≃o X, g z = z → ∀ x, g x = x := by
  push Not at h
  obtain ⟨z, hz⟩ := h
  refine ⟨z, fun g hg x ↦ ?_⟩
  obtain ⟨k, hk⟩ := exists_homeo hX g
  rw [← hk, hz k (by rw [hk, hg])]
  rfl

/-- A generic point is a greatest element. -/
theorem hasGenericPoint_iff : HasGenericPoint X ↔ ∃ m : X, IsTop m :=
  ⟨fun ⟨p, hp⟩ ↦ ⟨p, fun x ↦ (specializes_iff hX).1 (hp x)⟩,
    fun ⟨p, hp⟩ ↦ ⟨p, fun x ↦ (specializes_iff hX).2 (hp x)⟩⟩

/-- A least element makes the space compact. -/
theorem compactSpace_of_isBot {m : X} (hm : IsBot m) : CompactSpace X :=
  have : HasFocalPoint X := ⟨m, fun x ↦ (specializes_iff hX).2 (hm x)⟩
  HasFocalPoint.compact

/-- A nonempty compact linear order has a least element. -/
theorem exists_isBot [Nonempty X] [CompactSpace X] : ∃ m : X, IsBot m := by
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ Ici x)
    (fun x ↦ (hX _).2 (IsUpperSet.Ici x)) fun x _ ↦ mem_iUnion.2 ⟨x, self_mem_Ici⟩
  have ht' : t.Nonempty := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨i, hi, -⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact ⟨i, hi⟩
  refine ⟨t.min' ht', fun x ↦ ?_⟩
  obtain ⟨i, hi, hix⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  exact (t.min'_le i hi).trans hix

private theorem isSpecLUB_iff {D : Set X} {s : X} : IsSpecLUB D s ↔ IsLUB D s := by
  simp only [IsSpecLUB, specLE_iff_specializes, specializes_iff hX]
  exact Iff.rfl

private theorem exists_covBy [ScottTopologySpace X] {x : X} (hx : ¬IsMin x) : ∃ p, p ⋖ x := by
  by_contra! h
  have lub : IsLUB (Iio x) x := by
    refine ⟨fun y hy ↦ hy.le, fun u hu ↦ ?_⟩
    by_contra! hux
    refine h u ⟨hux, fun w huw hwx ↦ (hu hwx).not_gt huw⟩
  have open_x : IsOpen (Ici x) := (hX _).2 (IsUpperSet.Ici x)
  obtain ⟨y, hy, hy'⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec _).1 open_x).2 (Iio x)
    (not_isMin_iff.1 hx) (fun a ha b hb ↦ ⟨max a b, max_lt ha hb,
      specLE_iff_specializes.2 ((specializes_iff hX).2 (le_max_left a b)),
      specLE_iff_specializes.2 ((specializes_iff hX).2 (le_max_right a b))⟩) x
    ((isSpecLUB_iff hX).2 lub) self_mem_Ici
  exact (mem_Iio.1 hy).not_ge hy'

private theorem scott_of_covBy (h : ∀ x : X, ¬IsMin x → ∃ p, p ⋖ x) : ScottTopologySpace X := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ⟨IsOpen.isSaturated hU, fun D ⟨d, hd⟩ _ s hs hsU ↦ ?_⟩, fun hU ↦ ?_⟩⟩
  · rw [isSpecLUB_iff hX] at hs
    by_cases hsD : s ∈ D
    · exact ⟨s, hsD, hsU⟩
    · have hlt (d : X) (hd : d ∈ D) : d < s := lt_of_le_of_ne (hs.1 hd) fun h ↦ hsD (h ▸ hd)
      obtain ⟨p, hp⟩ := h s (not_isMin_iff.2 ⟨d, hlt d hd⟩)
      exact (hp.lt.not_ge (hs.2 fun d hd ↦ hp.le_of_lt (hlt d hd))).elim
  · rw [hX]
    intro x y hxy hx
    exact isSaturated_iff_forall_specLE.1 hU.1 x hx y
      (specLE_iff_specializes.2 ((specializes_iff hX).2 hxy))

private theorem toronto_of_iso (h : ∀ s : Set X, s.Infinite → Nonempty (X ≃o s)) :
    TorontoSpace X := by
  refine ⟨fun s ⟨e⟩ ↦ ?_⟩
  rcases finite_or_infinite X with hf | hf
  · have : s = univ := by
      refine eq_of_subset_of_ncard_le (subset_univ s) ?_ (toFinite _)
      rw [ncard_univ, ← Nat.card_coe_set_eq, Nat.card_congr e]
    exact ⟨((Homeomorph.setCongr this).trans (Homeomorph.Set.univ X)).symm⟩
  · obtain ⟨g⟩ := h s (infinite_coe_iff.1 (Infinite.of_injective e e.injective))
    have hs (U : Set s) : IsOpen U ↔ IsUpperSet U := by
      rw [isOpen_induced_iff]
      constructor
      · rintro ⟨V, hV, rfl⟩ x y hxy hx
        exact (hX V).1 hV hxy hx
      · intro hU
        refine ⟨upperClosure (Subtype.val '' U), (hX _).2 (UpperSet.upper _), ?_⟩
        ext x
        simp only [mem_preimage, SetLike.mem_coe, mem_upperClosure]
        refine ⟨?_, fun hx ↦ ⟨x, mem_image_of_mem _ hx, le_rfl⟩⟩
        rintro ⟨_, ⟨y, hy, rfl⟩, hyx⟩
        exact hU hyx hy
    exact ⟨{ g.toEquiv with
      continuous_toFun := ⟨fun U hU ↦ (hX _).2 fun x y hxy hx ↦
        (hs U).1 hU (g.monotone hxy) hx⟩
      continuous_invFun := ⟨fun U hU ↦ (hs _).2 fun x y hxy hx ↦
        (hX U).1 hU (g.symm.monotone hxy) hx⟩ }⟩

/-- The open sets of a linear order with the upper-set topology form a chain, so every subset is
connected. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace X := by
  refine ⟨fun s U V hU hV hs ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩ ↦ ?_⟩
  rcases ((hX U).1 hU).total ((hX V).1 hV) with h | h
  · exact ⟨x, hx, hxU, h hxU⟩
  · exact ⟨y, hy, h hyV, hyV⟩

/-- A linear order with the upper-set topology is `T₀`. -/
theorem t0Space : T0Space X :=
  ⟨fun _ _ h ↦ le_antisymm ((specializes_iff hX).1 h.specializes')
    ((specializes_iff hX).1 h.specializes)⟩

/-- A linear order with the upper-set topology is an Alexandrov space. -/
theorem alexandrovDiscrete : AlexandrovDiscrete X :=
  ⟨fun _ hS ↦ (hX _).2 (isUpperSet_sInter fun s hs ↦ (hX s).1 (hS s hs))⟩

/-- A set with a least element is compact. -/
theorem isCompact_of_isLeast {s : Set X} {m : X} (hm : IsLeast s m) : IsCompact s := by
  refine isCompact_of_finite_subcover fun {ι} U hU hs ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hs hm.1)
  refine ⟨{i}, fun x hx ↦ ?_⟩
  simpa using (hX _).1 (hU i) (hm.2 hx) hi

/-- A well-ordered set with the upper-set topology is Noetherian. -/
theorem noetherianSpace [WellFoundedLT X] : TopologicalSpace.NoetherianSpace X := by
  refine (TopologicalSpace.noetherianSpace_iff_opens X).2 fun s ↦ ?_
  rcases (s : Set X).eq_empty_or_nonempty with h | h
  · rw [h]
    exact isCompact_empty
  · refine isCompact_of_isLeast hX (m := wellFounded_lt.min _ h) ⟨wellFounded_lt.min_mem _ h, ?_⟩
    exact fun x hx ↦ not_lt.1 (wellFounded_lt.not_lt_min _ hx)

/-- A linear order whose upper-set topology is Noetherian is well-ordered. -/
theorem wellFoundedLT (h : TopologicalSpace.NoetherianSpace X) : WellFoundedLT X := by
  refine ⟨(RelEmbedding.wellFounded_iff_isEmpty.2 ⟨fun f ↦ ?_⟩).apply⟩
  have hf : ∀ n, f (n + 1) < f n := fun n ↦ f.map_rel_iff.2 (Nat.lt_succ_self n)
  have hanti : StrictAnti f := strictAnti_nat_of_succ_lt hf
  obtain ⟨n, hn⟩ := ((TopologicalSpace.noetherianSpace_iff_opens X).1 h
    ⟨⋃ n, Ici (f n), isOpen_iUnion fun n ↦ (hX _).2 (IsUpperSet.Ici _)⟩).elim_directed_cover
      (fun n ↦ Ici (f n)) (fun n ↦ (hX _).2 (IsUpperSet.Ici _)) (fun _ hx ↦ hx)
      (directed_of_isDirected_le fun m n hmn ↦ Ici_subset_Ici.2 (hanti.antitone hmn))
  exact (hf n).not_ge (hn (mem_iUnion.2 ⟨n + 1, self_mem_Ici⟩))

/-- If every nonempty subset has a greatest element, the upper-set topology is quasi-sober. -/
theorem quasiSober_of_wellFoundedGT [WellFoundedGT X] : QuasiSober X := by
  refine ⟨fun {C} hC hCc ↦ ?_⟩
  refine ⟨wellFounded_gt.min C hC.nonempty, Subset.antisymm (closure_minimal
    (singleton_subset_iff.2 (wellFounded_gt.min_mem _ _)) hCc) fun x hx ↦ ?_⟩
  exact ((specializes_iff hX).2 (not_lt.1 (wellFounded_gt.not_lt_min _ hx))).mem_closure

/-- If the upper-set topology of a linear order is quasi-sober, every nonempty subset has a
greatest element. -/
theorem wellFoundedGT (h : QuasiSober X) : WellFoundedGT X := by
  refine ⟨(RelEmbedding.wellFounded_iff_isEmpty.2 ⟨fun f ↦ ?_⟩).apply⟩
  have hf : ∀ n, f n < f (n + 1) := fun n ↦ f.map_rel_iff.2 (Nat.lt_succ_self n)
  let C : Set X := {x | ∃ n, x ≤ f n}
  have hC : IsClosed C := by
    refine ⟨(hX _).2 fun x y hxy hx ⟨n, hn⟩ ↦ hx ⟨n, hxy.trans hn⟩⟩
  have hi : IsIrreducible C := by
    refine ⟨⟨f 0, 0, le_rfl⟩, fun U V hU hV ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩ ↦ ?_⟩
    rcases le_total x y with h | h
    · exact ⟨y, hy, (hX U).1 hU h hxU, hyV⟩
    · exact ⟨x, hx, hxU, (hX V).1 hV h hyV⟩
  obtain ⟨m, hm⟩ := h.sober hi hC
  obtain ⟨n, hn⟩ : m ∈ C := hm.mem
  have : f (n + 1) ∈ closure {m} := by
    rw [hm.def]
    exact ⟨n + 1, le_rfl⟩
  have := (specializes_iff hX).1 (specializes_iff_mem_closure.2 this)
  exact ((hf n).trans_le this).not_ge hn

/-- A gap in a linear order, an initial segment without a greatest element whose
complement has no least element, gives a monotone self-map without fixed points. -/
theorem not_fixedPointProperty_of_gap {C : Set X} (low : IsLowerSet C)
    (hmax : ∀ x ∈ C, ∃ y ∈ C, x < y) (hmin : ∀ x ∉ C, ∃ y ∉ C, y < x) :
    ¬FixedPointProperty X := by
  classical
  intro _
  have : NoMaxOrder C := ⟨fun x ↦ by
    obtain ⟨y, hy, hxy⟩ := hmax x x.property
    exact ⟨⟨y, hy⟩, hxy⟩⟩
  have : NoMaxOrder (Cᶜ : Set X)ᵒᵈ := ⟨fun x ↦ by
    obtain ⟨y, hy, hxy⟩ := hmin (OrderDual.ofDual x : (Cᶜ : Set X)) (OrderDual.ofDual x).property
    exact ⟨OrderDual.toDual ⟨y, hy⟩, hxy⟩⟩
  obtain ⟨f, hf, hxf⟩ := exists_monotone_gt (L := C)
  obtain ⟨g, hg, hxg⟩ := exists_monotone_gt (L := (Cᶜ : Set X)ᵒᵈ)
  let F (x : X) : X := if h : x ∈ C then f ⟨x, h⟩ else
    (OrderDual.ofDual (g (OrderDual.toDual ⟨x, h⟩)) : (Cᶜ : Set X))
  have F₁ (x : X) (h : x ∈ C) : F x = f ⟨x, h⟩ := dite_eq_left h
  have F₂ (x : X) (h : x ∉ C) :
      F x = (OrderDual.ofDual (g (OrderDual.toDual ⟨x, h⟩)) : (Cᶜ : Set X)) := dite_eq_right h
  have hF : Monotone F := fun x y hxy ↦ by
    by_cases hx : x ∈ C <;> by_cases hy : y ∈ C
    · rw [F₁ x hx, F₁ y hy]
      exact hf hxy
    · rw [F₁ x hx, F₂ y hy]
      by_contra! h
      exact (OrderDual.ofDual (g (OrderDual.toDual ⟨y, hy⟩))).property
        (low h.le (f ⟨x, hx⟩).property)
    · exact (hx (low hxy hy)).elim
    · rw [F₂ x hx, F₂ y hy]
      exact hg (a := OrderDual.toDual ⟨y, hy⟩) (b := OrderDual.toDual ⟨x, hx⟩) hxy
  obtain ⟨x, hx⟩ := FixedPointProperty.out F ((continuous_iff hX).2 hF)
  by_cases h : x ∈ C
  · rw [F₁ x h] at hx
    exact (hxf ⟨x, h⟩).ne (Subtype.ext hx.symm)
  · rw [F₂ x h] at hx
    exact (hxg (OrderDual.toDual ⟨x, h⟩)).ne (congrArg OrderDual.toDual (Subtype.ext hx.symm))

private theorem quasiSober_of_fixedPoint [FixedPointProperty X] [ScottTopologySpace X] :
    QuasiSober X := by
  classical
  refine ⟨fun {C} hC hCc ↦ ?_⟩
  have low : IsLowerSet C := by
    have := (hX _).1 hCc.isOpen_compl
    simpa using this.compl
  by_cases hmax : ∃ m ∈ C, ∀ x ∈ C, x ≤ m
  · obtain ⟨m, hm, hmx⟩ := hmax
    refine ⟨m, Subset.antisymm (closure_minimal (singleton_subset_iff.2 hm) hCc) fun x hx ↦ ?_⟩
    exact ((specializes_iff hX).2 (hmx x hx)).mem_closure
  exfalso
  push Not at hmax
  have hmin : ∀ x ∉ C, ∃ y ∉ C, y < x := by
    by_contra! h
    obtain ⟨x, hx, hxm⟩ := h
    obtain ⟨c, hc⟩ := hC.nonempty
    have lt (d : X) (hd : d ∈ C) : d < x := by
      by_contra! h
      exact hx (low h hd)
    obtain ⟨p, hp⟩ := exists_covBy hX (not_isMin_iff.2 ⟨c, lt c hc⟩)
    have hpC : p ∈ C := by
      by_contra h
      exact (hxm p h).not_gt hp.lt
    obtain ⟨d, hd, hpd⟩ := hmax p hpC
    exact (hp.le_of_lt (lt d hd)).not_gt hpd
  exact not_fixedPointProperty_of_gap hX low hmax hmin inferInstance

end

variable [T0Space X] [HereditarilyConnectedSpace X] [AlexandrovDiscrete X]

/-- A hereditarily connected `T₀` Alexandrov space carries a linear order whose upper sets are the
open sets. Its continuous self-maps are the monotone maps, and its homeomorphisms are the order
automorphisms. -/
theorem exists_linearOrder (X : Type u) [TopologicalSpace X] [T0Space X]
    [HereditarilyConnectedSpace X] [AlexandrovDiscrete X] :
    ∃ _ : LinearOrder X, (∀ s : Set X, IsOpen s ↔ IsUpperSet s) ∧
      (∀ x y : X, x ≤ y ↔ x ∈ closure {y}) ∧
      (∀ f : X → X, Continuous f ↔ Monotone f) ∧
      ∀ f : X → X, (∃ h : X ≃ₜ X, ⇑h = f) ↔ ∃ g : X ≃o X, ⇑g = f := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  refine ⟨inferInstance, hX, fun x y ↦ ?_, fun f ↦ continuous_iff hX, fun f ↦ ⟨?_, ?_⟩⟩
  · rw [← specializes_iff hX, specializes_iff_mem_closure]
  · rintro ⟨h, rfl⟩
    obtain ⟨g, hg⟩ := exists_iso hX h
    exact ⟨g, funext hg⟩
  · rintro ⟨g, rfl⟩
    obtain ⟨h, hh⟩ := exists_homeo hX g
    exact ⟨h, funext hh⟩

/-- A linear order with its upper sets as open sets has the Scott topology exactly when every
element other than a least one has an immediate predecessor. -/
theorem scottTopologySpace_iff {X : Type u} [TopologicalSpace X] [LinearOrder X]
    (hX : ∀ s : Set X, IsOpen s ↔ IsUpperSet s) :
    ScottTopologySpace X ↔ ∀ x : X, ¬IsMin x → ∃ p, p ⋖ x :=
  ⟨fun _ _ hx ↦ exists_covBy hX hx, scott_of_covBy hX⟩

/-- A linear order with the fixed-point property and the Scott topology is quasi-sober. -/
theorem quasiSober [FixedPointProperty X] [ScottTopologySpace X] : QuasiSober X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  exact quasiSober_of_fixedPoint hX

/-- A linear order with the fixed-point property has a generic point: without a greatest element,
some monotone self-map moves every point up. -/
theorem hasGenericPoint_of_fixedPointProperty [FixedPointProperty X] : HasGenericPoint X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  rw [hasGenericPoint_iff hX]
  by_contra! hmax
  refine not_fixedPointProperty_of_gap hX (C := univ) isLowerSet_univ (fun x _ ↦ ?_)
    (fun x hx ↦ (hx (mem_univ x)).elim) inferInstance
  obtain ⟨y, hy⟩ := not_forall.1 (hmax x)
  exact ⟨y, mem_univ y, not_le.1 hy⟩

/-- A Noetherian linear order with the Scott topology is a Toronto space. -/
theorem torontoSpace_of_noetherian [NoetherianSpace X] [ScottTopologySpace X] :
    TorontoSpace X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  refine toronto_of_iso hX (nonempty_orderIso_subset ?_)
  have wf : WellFounded (fun a b : X ↦ a < b) := by
    refine WellFounded.wellFounded_iff_has_min.2 fun A ⟨a, ha⟩ ↦ ?_
    obtain ⟨t, ht⟩ := (NoetherianSpace.isCompact A).elim_finite_subcover (fun x : A ↦ Ici x.val)
      (fun x ↦ (hX _).2 (IsUpperSet.Ici x.val)) fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, self_mem_Ici⟩
    have hne : t.Nonempty := by
      obtain ⟨i, hi, -⟩ := mem_iUnion₂.1 (ht ha)
      exact ⟨i, hi⟩
    refine ⟨t.min' hne, (t.min' hne).property, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hix⟩ := mem_iUnion₂.1 (ht hx)
    exact not_lt.2 (le_trans (t.min'_le i hi) hix)
  intro x
  induction x using wf.induction with
  | _ x ih =>
    by_cases hx : IsMin x
    · exact (finite_singleton x).subset fun y hy ↦ hx.eq_of_le hy
    · obtain ⟨p, hp⟩ := exists_covBy hX hx
      refine ((ih p hp.lt).insert x).subset fun y hy ↦ ?_
      rcases (mem_Iic.1 hy).eq_or_lt with h | h
      exacts [.inl h, .inr (hp.le_of_lt h)]

/-- An anticompact linear order is a Toronto space. -/
theorem torontoSpace_of_anticompact [AnticompactSpace X] : TorontoSpace X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  refine toronto_of_iso hX fun s hs ↦ ?_
  have fin (x : Xᵒᵈ) : (Iic x).Finite := by
    refine AnticompactSpace.finite_of_isCompact (X := X) (Ici (OrderDual.ofDual x)) ?_
    have := isCompact_saturation_singleton (OrderDual.ofDual x)
    rwa [saturation_singleton_eq, show {z | SpecLE (OrderDual.ofDual x) z} =
      Ici (OrderDual.ofDual x) from Set.ext fun z ↦ by
        simp only [mem_ofPred_eq, specLE_iff_specializes, specializes_iff hX, mem_Ici]] at this
  obtain ⟨e⟩ := nonempty_orderIso_subset (L := Xᵒᵈ) fin (OrderDual.ofDual ⁻¹' s) hs
  exact ⟨⟨(OrderDual.toDual.trans e.toEquiv).trans (Equiv.refl s), fun {a b} ↦
    e.map_rel_iff' (a := OrderDual.toDual b) (b := OrderDual.toDual a)⟩⟩

/-- With finitely many homeomorphism orbits and the Scott topology, a generic point forces
finiteness. -/
theorem finite_of_hasGenericPoint [FinitelyManyOrbitsSpace X] [ScottTopologySpace X]
    [HasGenericPoint X] : Finite X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨m, hm⟩ := (hasGenericPoint_iff hX).1 inferInstance
  exact finite_of_isTop (fun x hx ↦ exists_covBy hX hx) hS hSx hm

/-- With finitely many homeomorphism orbits and the Scott topology, a linear order that is not
compact has a homeomorphism without fixed points. -/
theorem not_homeomorphismFixedPointProperty_of_scott [FinitelyManyOrbitsSpace X]
    [ScottTopologySpace X] (hc : ¬CompactSpace X) : ¬HomeomorphismFixedPointProperty X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨g, hg⟩ := exists_fixed_point_free (fun x ↦ exists_covBy hX fun hx ↦
    hc (compactSpace_of_isBot hX fun y ↦ (le_total x y).elim id fun h ↦ hx h)) hS hSx
  exact not_fixedPoint hX hg

variable [Countable X]

/-- A nondegenerate countable homogeneous linear order has a homeomorphism without fixed points. -/
theorem not_homeomorphismFixedPointProperty_of_homogeneous [HomogeneousSpace X] [Nontrivial X] :
    ¬HomeomorphismFixedPointProperty X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨g, hg⟩ := exists_fixed_point_free_of_transitive (L := X) fun x y ↦ by
    obtain ⟨k, rfl⟩ := HomogeneousSpace.out x y
    obtain ⟨g, hg⟩ := exists_iso hX k
    exact ⟨g, hg x⟩
  exact not_fixedPoint hX hg

/-- A countable linear order with countably many homeomorphisms has an abelian homeomorphism
group. -/
theorem abelianHomeomorphismGroup_of_countable [CountableHomeomorphismGroup X] :
    AbelianHomeomorphismGroup X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  have := countable_iso hX
  refine ⟨fun f g ↦ Homeomorph.ext fun x ↦ ?_⟩
  obtain ⟨f', hf⟩ := exists_iso hX f
  obtain ⟨g', hg⟩ := exists_iso hX g
  simp only [Homeomorph.trans_apply, ← hf, ← hg]
  exact commute_of_countable g' f' x

/-- A countable linear order with countably many homeomorphisms, one of them without fixed points,
and finitely many orbits has the Scott topology. -/
theorem scottTopologySpace_of_countable [CountableHomeomorphismGroup X]
    [FinitelyManyOrbitsSpace X] (h : ¬HomeomorphismFixedPointProperty X) :
    ScottTopologySpace X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  have := countable_iso hX
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨g, hg⟩ := exists_free hX h
  exact scott_of_covBy hX fun x _ ↦ exists_covBy_of_fixed_point_free hS hSx hg x

section Trivial

variable [FinitelyManyOrbitsSpace X]
  (hs : ¬∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
include hs

/-- A countable linear order with finitely many orbits, a point of trivial stabiliser and a
homeomorphism without fixed points is homogeneous. -/
theorem homogeneousSpace_of_trivial_stabiliser (h : ¬HomeomorphismFixedPointProperty X) :
    HomogeneousSpace X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨g, hg⟩ := exists_free hX h
  obtain ⟨z, hz⟩ := exists_trivial hX hs
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨k, hk⟩ := transitive_of_fixed_point_free hS hSx hz hg x y
  obtain ⟨k', hk'⟩ := exists_homeo hX k
  exact ⟨k', by rw [hk', hk]⟩

/-- A countable linear order with finitely many orbits, a point of trivial stabiliser and no
generic point has the Scott topology. -/
theorem scottTopologySpace_of_trivial_stabiliser (hg : ¬HasGenericPoint X) :
    ScottTopologySpace X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨z, hz⟩ := exists_trivial hX hs
  rw [hasGenericPoint_iff hX] at hg
  exact scott_of_covBy hX fun x hx ↦ exists_covBy_of_trivial_stabiliser hS hSx hz hg hx

/-- A countable linear order with finitely many orbits, a point of trivial stabiliser and the
homeomorphism fixed-point property is compact if it has no generic point. -/
theorem compactSpace_of_trivial_stabiliser [HomeomorphismFixedPointProperty X]
    (hg : ¬HasGenericPoint X) : CompactSpace X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨z, hz⟩ := exists_trivial hX hs
  rw [hasGenericPoint_iff hX] at hg
  by_contra hc
  rcases finite_or_fixed_point_free hS hSx hz hg fun ⟨m, hm⟩ ↦
    hc (compactSpace_of_isBot hX hm) with h | ⟨g, hg⟩
  · exact hc inferInstance
  · exact not_fixedPoint hX hg inferInstance

/-- A compact countable linear order with finitely many orbits, a point of trivial stabiliser and
a generic point has the fixed-point property. -/
theorem fixedPointProperty_of_trivial_stabiliser [CompactSpace X] [HasGenericPoint X] :
    FixedPointProperty X := by
  obtain ⟨_, hX⟩ := exists_order (X := X)
  obtain ⟨S, hS, hSx⟩ := exists_transversal hX
  obtain ⟨z, hz⟩ := exists_trivial hX hs
  obtain ⟨m, hm⟩ := (hasGenericPoint_iff hX).1 inferInstance
  have : Nonempty X := ⟨m⟩
  obtain ⟨b, hb⟩ := exists_isBot hX
  exact ⟨fun f hf ↦ exists_fixed_point hb
    (fun A hA ↦ exists_isLUB_of_trivial_stabiliser hS hSx hz hm hA) ((continuous_iff hX).1 hf)⟩

end Trivial

end ChainSpace

end TopologyByExample
