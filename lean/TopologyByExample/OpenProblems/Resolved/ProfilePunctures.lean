/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import Mathlib.Topology.Algebra.ClopenNhdofOne
import Mathlib.Topology.Constructions.SumProd
import Mathlib.Topology.Spectral.Prespectral
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Operators.Sum
import TopologyByExample.Spaces.QuasicomponentPairs
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactOpenTranslates
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.CountableLocalOrder
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.LocalActions
import TopologyByExample.Theorems.PrespectralHomeomorphisms
import TopologyByExample.Theorems.ProjectionGroupConnectedOperations
import all TopologyByExample.Theorems.SparseTwin041
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.TinyBundle055
import TopologyByExample.Theorems.TinyBundle063
import TopologyByExample.Theorems.TorsionLocalOrbits

/-!
# Fixed-point-free actions on noncompact spaces with periodic homeomorphisms

In a strongly locally homogeneous T₁ space, a noncompact homogeneous orbit with
the homeomorphism fixed-point property is connected or totally separated.
In the second case, puncture two disjoint homeomorphic compact open sets at
corresponding points. If every square preserves the two ends modulo compact sets,
it extends over the punctures. Otherwise two successive steps of an orbit give
disjoint noncompact homeomorphic clopen sets in a single punctured piece.
In both cases we obtain a noncompact double with periodic homeomorphisms.
Adding an isolated point or an isolated pair lets us prescribe the fixed-point
property. For the non-Hausdorff case we also use finite sums of connected orbits.

The compact and noncompact doubles of zero-dimensional spaces provide the two
directions of a further equivalence. The compact double cannot carry a compatible
group structure. A convergent sequence in such a group gives displacements
tending uniformly to the identity for maps with arbitrarily long orbits on
disjoint clopen sets. Patching them yields a homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.OpenProblems.Solutions.ProfilePunctures

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]

/-- The squares of all homeomorphisms extend by fixing the missing points, provided
each missing point has a compact neighbourhood in the closure of the image whose
punctured part loses only a compact set under a square. -/
private theorem torsion_of_extensions [TorsionHomeomorphismGroup X] {i : Y → X}
    (hi : IsOpenEmbedding i)
    (h : ∀ z ∉ range i, ∃ A : Set Y, IsCompact (insert z (i '' A)) ∧
      (∀ᶠ x in 𝓝 z, ∀ y, i y = x → y ∈ A) ∧
      ∀ g : Y ≃ₜ Y, IsCompact {y ∈ A | g (g y) ∉ A}) :
    TorsionHomeomorphismGroup Y := by
  classical
  let lift (g : Y ≃ₜ Y) := extend i (fun y ↦ i (g (g y))) id
  have on_image (g : Y ≃ₜ Y) (y : Y) : lift g (i y) = i (g (g y)) :=
    hi.injective.extend_apply _ _ _
  have off_image (g : Y ≃ₜ Y) {x : X} (hx : x ∉ range i) : lift g x = x :=
    extend_apply' _ _ _ hx
  have inverse (g : Y ≃ₜ Y) : LeftInverse (lift g.symm) (lift g) := by
    intro x
    by_cases hx : x ∈ range i
    · obtain ⟨y, rfl⟩ := hx
      simp only [on_image, Homeomorph.symm_apply_apply]
    rw [off_image g hx, off_image g.symm hx]
  have cont (g : Y ≃ₜ Y) : Continuous (lift g) := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases hz : z ∈ range i
    · obtain ⟨y, rfl⟩ := hz
      apply hi.continuousAt_iff.mp
      rw [show lift g ∘ i = i ∘ g ∘ g from funext (on_image g)]
      exact (hi.continuous.comp (g.continuous.comp g.continuous)).continuousAt
    obtain ⟨A, ha, hnear, hcross⟩ := h z hz
    rw [ContinuousAt, off_image g hz, tendsto_nhds]
    intro U hu hzU
    have hk : IsCompact (A \ i ⁻¹' U) := by
      rw [hi.isEmbedding.isCompact_iff]
      suffices i '' (A \ i ⁻¹' U) = (insert z (i '' A)) \ U by
        rw [this]
        exact ha.diff hu
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact ⟨.inr ⟨y, hy.1, rfl⟩, hy.2⟩
      rintro ⟨rfl | ⟨y, hy, rfl⟩, hn⟩
      · exact (hn hzU).elim
      exact ⟨y, ⟨hy, hn⟩, rfl⟩
    let K := {y ∈ A | g (g y) ∉ A} ∪ g.symm '' (g.symm '' (A \ i ⁻¹' U))
    have hK : IsCompact K := (hcross g).union ((hk.image g.symm.continuous).image g.symm.continuous)
    have havoid := (hK.image hi.continuous).isClosed.isOpen_compl.mem_nhds
      (show z ∉ i '' K from fun h ↦ hz (image_subset_range _ _ h))
    filter_upwards [hnear, havoid, hu.mem_nhds hzU] with x hx hav hxU
    by_cases hx' : x ∈ range i
    · obtain ⟨y, rfl⟩ := hx'
      have hy : y ∉ K := fun hy ↦ hav ⟨y, hy, rfl⟩
      have hgy : g (g y) ∈ A := by_contra fun hn ↦ hy (.inl ⟨hx y rfl, hn⟩)
      change lift g (i y) ∈ U
      rw [on_image]
      exact by_contra fun hn ↦ hy (.inr ⟨g y, ⟨g (g y), ⟨hgy, hn⟩,
        g.symm_apply_apply _⟩, g.symm_apply_apply _⟩)
    change lift g x ∈ U
    rwa [off_image g hx']
  refine ⟨fun g ↦ ?_⟩
  let e : X ≃ₜ X := ⟨⟨lift g, lift g.symm, inverse g, inverse g.symm⟩, cont g, cont g.symm⟩
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out e
  have hs : Semiconj i (g : Y → Y)^[2] e := fun y ↦ (on_image g y).symm
  refine ⟨2 * n, by positivity, ?_⟩
  rw [iterate_mul]
  ext y
  exact hi.injective ((hs.iterate_right n y).trans (congrFun he _))

private theorem torsion_clopen [TorsionHomeomorphismGroup X] {i : Y → X}
    (hi : IsOpenEmbedding i) (hc : IsClosed (range i)) : TorsionHomeomorphismGroup Y := by
  refine torsion_of_extensions hi fun z hz ↦ ⟨∅, by simp, ?_, by simp⟩
  filter_upwards [hc.isOpen_compl.mem_nhds hz] with x hx y hy
  exact (hx ⟨y, hy⟩).elim

omit [T2Space X] in
private theorem sum_embedding {i j : Y → X} (hi : IsOpenEmbedding i) (hj : IsOpenEmbedding j)
    (hd : Disjoint (range i) (range j)) : IsOpenEmbedding (Sum.elim i j) :=
  .of_continuous_injective_isOpenMap
    (continuous_sum_dom.mpr ⟨hi.continuous, hj.continuous⟩)
    (hi.injective.sumElim hj.injective (fun a b he ↦
      disjoint_left.mp hd (mem_range_self a) ⟨b, he.symm⟩))
    (isOpenMap_sumElim.mpr ⟨hi.isOpenMap, hj.isOpenMap⟩)

private def HasDouble (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (i : Y → X), IsOpenEmbedding i ∧
    ¬ CompactSpace Y ∧ TorsionHomeomorphismGroup (Y ⊕ Y)

/-- Two disjoint clopen copies inside one periodic piece give a periodic double. -/
private theorem compact_piece (hn : ¬ HasDouble X) {C : Set X}
    (hc : IsClopen C) (ht : TorsionHomeomorphismGroup C)
    {A : Set X} (ha : IsClopen A) (f : X ≃ₜ X)
    (h₁ : A ⊆ C) (h₂ : f '' A ⊆ C) (hd : Disjoint A (f '' A)) : IsCompact A := by
  by_contra h
  let i : A → X := Subtype.val
  have hi : IsOpenEmbedding i := ha.isOpen.isOpenEmbedding_subtypeVal
  let e := Sum.elim i (f ∘ i)
  have he : IsOpenEmbedding e := sum_embedding hi (f.isOpenEmbedding.comp hi)
    (by simpa [i, range_comp] using hd)
  have hr : range e = A ∪ f '' A := by
    ext x
    constructor
    · rintro ⟨y | y, rfl⟩
      · exact .inl y.property
      · exact .inr ⟨_, y.property, rfl⟩
    rintro (hx | ⟨y, hy, rfl⟩)
    · exact ⟨.inl ⟨x, hx⟩, rfl⟩
    · exact ⟨.inr ⟨y, hy⟩, rfl⟩
  have hsub : range e ⊆ C := hr.symm ▸ union_subset h₁ h₂
  let k := C.codRestrict e (fun x ↦ hsub (mem_range_self x))
  have hk : IsOpenEmbedding k := .of_comp k hc.isOpen.isOpenEmbedding_subtypeVal he
  have hcl : IsClosed (range k) := by
    unfold k
    rw [range_codRestrict, hr]
    exact (ha.isClosed.union (f.isClosedMap A ha.isClosed)).preimage continuous_subtypeVal
  exact hn ⟨A, inferInstance, i, hi, mt isCompact_iff_compactSpace.mpr h, torsion_clopen hk hcl⟩

/-- Unless a double already occurs inside a single half, all squares cross between
the halves only on compact sets. -/
private theorem compact_crossing (hn : ¬ HasDouble X) {C : Set X} (hc : IsClopen C)
    (hl : TorsionHomeomorphismGroup C) (hr : TorsionHomeomorphismGroup ↥(Cᶜ))
    (f : X ≃ₜ X) : IsCompact {x ∈ C | f (f x) ∉ C} := by
  let D := C \ (f ⁻¹' (f ⁻¹' C))
  have hd : IsClopen D := hc.diff ((hc.preimage f.continuous).preimage f.continuous)
  let A := D ∩ f ⁻¹' C
  let B := D \ f ⁻¹' C
  have ha : IsClopen A := hd.inter (hc.preimage f.continuous)
  have hb : IsClopen B := hd.diff (hc.preimage f.continuous)
  have hka : IsCompact A := by
    apply compact_piece hn hc hl ha f
    · exact fun _ h ↦ h.1.1
    · exact image_subset_iff.mpr inter_subset_right
    rw [disjoint_left]
    rintro _ h ⟨y, hy, rfl⟩
    exact hy.1.2 h.2
  have hkb : IsCompact B := by
    apply f.isEmbedding.isCompact_iff.mpr
    apply compact_piece hn hc.compl hr
      ⟨f.isClosedMap _ hb.isClosed, f.isOpenMap _ hb.isOpen⟩ f
    · exact image_subset_iff.mpr fun _ h ↦ h.2
    · rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      exact hy.1.2
    rw [disjoint_image_iff f.injective, disjoint_left]
    rintro _ h ⟨y, hy, rfl⟩
    exact hy.2 h.1.1
  change IsCompact D
  rw [← inter_union_sdiff D (f ⁻¹' C)]
  exact hka.union hkb

private theorem punctures [TorsionHomeomorphismGroup X] {i : Y → X}
    (hi : IsOpenEmbedding i) (p : X) (hk : IsCompact (insert p (range i))) :
    TorsionHomeomorphismGroup Y := by
  refine torsion_of_extensions hi fun z hz ↦ ?_
  by_cases he : z = p
  · subst z
    exact ⟨univ, by simpa using hk, by simp, by simp⟩
  refine ⟨∅, by simp, ?_, by simp⟩
  filter_upwards [hk.isClosed.isOpen_compl.mem_nhds
    (show z ∉ insert p (range i) from fun h ↦ h.elim he hz)] with x hx y hy
  exact (hx (.inr ⟨y, hy⟩)).elim

private theorem punctured_pair [TorsionHomeomorphismGroup X] [T2Space Y] {i j : Y → X}
    (hi : IsOpenEmbedding i) (hj : IsOpenEmbedding j) (p q : X)
    (hk : IsCompact (insert p (range i))) (hk' : IsCompact (insert q (range j)))
    (hd : Disjoint (insert p (range i)) (insert q (range j))) (hn : ¬ CompactSpace Y) :
    HasDouble X := by
  by_contra h
  let e := Sum.elim i j
  have he : IsOpenEmbedding e :=
    sum_embedding hi hj (hd.mono (subset_insert _ _) (subset_insert _ _))
  have hh : ¬ HasDouble (Y ⊕ Y) := by
    rintro ⟨Z, t, k, hk, hz, ht⟩
    exact h ⟨Z, t, e ∘ k, he.comp hk, hz, ht⟩
  have ht := punctures hi p hk
  let L := range (Sum.inl : Y → Y ⊕ Y)
  let R := range (Sum.inr : Y → Y ⊕ Y)
  have hl : TorsionHomeomorphismGroup L :=
    (Homeomorph.torsionHomeomorphismGroup_iff (IsEmbedding.inl (Y := Y)).toHomeomorph).mp ht
  have hr : TorsionHomeomorphismGroup R :=
    (Homeomorph.torsionHomeomorphismGroup_iff (IsEmbedding.inr (X := Y)).toHomeomorph).mp ht
  have hc : Lᶜ = R := by ext y; cases y <;> simp [L, R]
  have hc' : Rᶜ = L := by rw [← hc, compl_compl]
  have hel : e '' L = range i := by rw [← range_comp]; rfl
  have her : e '' R = range j := by rw [← range_comp]; rfl
  apply h
  refine ⟨Y, inferInstance, i, hi, hn, torsion_of_extensions he fun z hz ↦ ?_⟩
  have hzi : z ∉ range i := fun ⟨y, hy⟩ ↦ hz ⟨.inl y, hy⟩
  have hzj : z ∉ range j := fun ⟨y, hy⟩ ↦ hz ⟨.inr y, hy⟩
  by_cases hx : z ∈ insert p (range i)
  · obtain rfl : z = p := hx.resolve_right hzi
    refine ⟨L, hel.symm ▸ hk, ?_, compact_crossing hh isClopen_range_inl hl (hc.symm ▸ hr)⟩
    filter_upwards [hk'.isClosed.isOpen_compl.mem_nhds (disjoint_left.mp hd hx)] with x hx y hy
    cases y with
    | inl y => exact mem_range_self y
    | inr y => exact (hx (.inr ⟨y, hy⟩)).elim
  by_cases hy : z ∈ insert q (range j)
  · obtain rfl : z = q := hy.resolve_right hzj
    refine ⟨R, her.symm ▸ hk', ?_, compact_crossing hh isClopen_range_inr hr (hc'.symm ▸ hl)⟩
    filter_upwards [hk.isClosed.isOpen_compl.mem_nhds hx] with x hx y hy
    cases y with
    | inl y => exact (hx (.inr ⟨y, hy⟩)).elim
    | inr y => exact mem_range_self y
  refine ⟨∅, by simp, ?_, by simp⟩
  filter_upwards [hk.isClosed.isOpen_compl.mem_nhds hx,
    hk'.isClosed.isOpen_compl.mem_nhds hy] with x hx hy y heq
  cases y with
  | inl y => exact (hx (.inr ⟨y, heq⟩)).elim
  | inr y => exact (hy (.inr ⟨y, heq⟩)).elim

private theorem doubles_of_prespectral [HomogeneousSpace X] [PrespectralSpace X]
    [TorsionHomeomorphismGroup X] [Nontrivial X] (h : ¬ HasIsolatedPoint X) :
    HasDouble X ∧ ∃ (Y : Type) (_ : TopologicalSpace Y) (i : Y → X),
      IsOpenEmbedding i ∧ Nonempty Y ∧ CompactSpace Y ∧ TorsionHomeomorphismGroup (Y ⊕ Y) := by
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  obtain ⟨f, hf⟩ := HomogeneousSpace.out p q
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation hpq
  obtain ⟨A, ⟨ha, hk⟩, hpa, hsub⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show p ∈ U ∩ (f ⁻¹' V) from ⟨hp, by simpa [hf] using hq⟩)
      (hu.inter (hv.preimage f.continuous))
  have hdis : Disjoint A (f '' A) := hd.mono (hsub.trans inter_subset_left)
    (image_subset_iff.mpr (hsub.trans inter_subset_right))
  refine And.intro ?_ ?compact
  case compact =>
    let j : A → X := Subtype.val
    have hj : IsOpenEmbedding j := ha.isOpenEmbedding_subtypeVal
    have hsum := sum_embedding hj (f.isOpenEmbedding.comp hj) (by simpa [range_comp, j] using hdis)
    refine ⟨A, inferInstance, j, hj, ⟨⟨p, hpa⟩⟩, isCompact_iff_compactSpace.mp hk, ?_⟩
    have : CompactSpace A := isCompact_iff_compactSpace.mp hk
    exact torsion_clopen hsum (isCompact_range hsum.continuous).isClosed
  let B := A \ {p}
  have hb : IsOpen B := ha.sdiff isClosed_singleton
  have hn : ¬ CompactSpace B := by
    intro hc
    apply h
    refine ⟨p, ?_⟩
    have he : {p} = A \ B := by
      ext x
      by_cases hx : x = p
      · simp [hx, B, hpa]
      simp [B, hx]
    rw [he]
    exact ha.sdiff (isCompact_iff_compactSpace.mpr hc).isClosed
  let i : B → X := Subtype.val
  have hi : IsOpenEmbedding i := hb.isOpenEmbedding_subtypeVal
  have hi' : insert p (range i) = A := by
    ext x
    by_cases hx : x = p
    · simp [hx, hpa]
    simp [hx, i, B]
  have hj' : insert (f p) (range (f ∘ i)) = f '' A := by
    rw [range_comp, ← image_insert_eq, hi']
  apply punctured_pair hi (f.isOpenEmbedding.comp hi) p (f p) _ _ _ hn
  · rwa [hi']
  · rw [hj']
    exact hk.image f.continuous
  rw [hi', hj']
  exact hdis

omit [T2Space X] in
private theorem double_no_fixed : ¬ HomeomorphismFixedPointProperty (X ⊕ X) := by
  intro _
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (Homeomorph.sumComm X X)
  cases z <;> cases hz

omit [T2Space X] in
private theorem noncompact_sum (hn : ¬ CompactSpace X) : ¬ CompactSpace (X ⊕ Y) :=
  fun _ ↦ hn (IsClosedEmbedding.inl (Y := Y)).compactSpace

open HomeoGroups ClopenTranslationSwap

section Group

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G] [TotallySeparatedSpace G]

/-- A subgroup accumulating at the identity allows arbitrarily long orbits with
all displacements in the subgroup. Interchanging two pieces doubles the period. -/
private theorem long_orbit (H : Subgroup G)
    (hh : ∀ V ∈ 𝓝 (1 : G), ∃ a ∈ H, a ∈ V ∧ a ≠ 1)
    (p : G) {U : Set G} (hu : IsClopen U) (hp : p ∈ U) (n : ℕ) :
    ∃ f : G ≃ₜ G, (∀ x, x ∉ U → f x = x) ∧ (∀ x, f x / x ∈ H) ∧
      ∀ k : ℕ, 0 < k → k ≤ n → f^[k] p ≠ p := by
  induction n generalizing U with
  | zero => exact ⟨Homeomorph.refl G, fun _ _ ↦ rfl, by simp, by omega⟩
  | succ n ih =>
    have hv : {a : G | a * p ∈ U} ∈ 𝓝 1 :=
      (hu.isOpen.preimage (continuous_id.mul continuous_const)).mem_nhds
        (show 1 * p ∈ U by simpa)
    obtain ⟨a, ha, hap, hna⟩ := hh _ hv
    let e := Homeomorph.mulLeft a
    have he : p ≠ e p := by
      intro h
      exact hna (mul_right_cancel (show a * p = 1 * p by simpa [e] using h.symm))
    obtain ⟨V, hv, hpv, hav⟩ := exists_isClopen_of_totally_separated he
    let B := U ∩ V ∩ e ⁻¹' (U \ V)
    have hb : IsClopen B := (hu.inter hv).inter ((hu.diff hv).preimage e.continuous)
    have hpb : p ∈ B := ⟨⟨hp, hpv⟩, hap, hav⟩
    have hd : ∀ z ∈ B, e z ∉ B := fun _ h h' ↦ h.2.2 h'.1.2
    let s := clopenSwap e B hb hd
    have hs : ∀ z, s z / z ∈ H := by
      intro z
      by_cases hz : z ∈ B
      · rw [show s z = e z from clopenSwap_apply_of_mem e B hb hd hz]
        simpa [e] using ha
      by_cases hez : e.symm z ∈ B
      · rw [show s z = e.symm z by simp [s, clopenSwap, hz, hez]]
        simpa [e, Homeomorph.mulLeft_symm] using H.inv_mem ha
      rw [show s z = z from clopenSwap_apply_of_not_mem e B hb hd hz hez]
      simp
    obtain ⟨f, hf, hdisp, hdelay⟩ := ih hb hpb
    let g := f.trans s
    have hmap : MapsTo f B B := by
      intro z hz
      by_contra h
      exact h ((f.injective (hf _ h)).symm ▸ hz)
    have hstep {z : G} (hz : z ∈ B) : g z = e (f z) :=
      clopenSwap_apply_of_mem e B hb hd (hmap hz)
    have heven (k : ℕ) : g^[2 * k] p = f^[k] p := by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [Nat.mul_succ, add_comm, iterate_add_apply, ih, iterate_succ_apply']
        have hk := hmap.iterate (k + 1) hpb
        rw [iterate_succ_apply'] at hk
        change g (g (f^[k] p)) = _
        rw [hstep (hmap.iterate k hpb)]
        change s (f (e _)) = _
        rw [hf _ (hd _ hk)]
        have heq : s (f (f^[k] p)) = e (f (f^[k] p)) := clopenSwap_apply_of_mem e B hb hd hk
        rw [← heq, iterate_succ_apply' (f : G → G)]
        exact s.symm_apply_apply (f (f^[k] p))
    refine ⟨g, ?_, ?_, ?_⟩
    · intro x hx
      change s (f x) = x
      rw [hf _ (fun h ↦ hx h.1.1)]
      exact clopenSwap_apply_of_not_mem e B hb hd (fun h ↦ hx h.1.1)
        (fun h ↦ hx (e.apply_symm_apply x ▸ (show e (e.symm x) ∈ U from h.2.1)))
    · intro x
      rw [← div_mul_div_cancel (g x) (f x)]
      exact H.mul_mem (hs _) (hdisp _)
    intro k hk hle
    by_cases h : k % 2 = 0
    · rw [show k = 2 * (k / 2) by omega, heven]
      exact hdelay _ (by omega) (by omega)
    rw [show k = 2 * (k / 2) + 1 by omega, iterate_succ_apply', heven,
      hstep (hmap.iterate _ hpb)]
    exact fun h ↦ hd _ (hmap (hmap.iterate _ hpb)) (h.symm ▸ hpb)


/-- The tail subgroups generated by a sequence converging to the identity eventually
lie in every open subgroup. They control the displacements in the patch. -/
private theorem finite_of_dyadic_group [CompactSpace G] [ZeroDimensionalSpace G]
    [DyadicSpace G] [TorsionHomeomorphismGroup G] : Finite G := by
  by_contra hn
  have hd : ¬ DiscreteTopology G := fun _ ↦ hn discrete_torsionHomeo_finite
  have := CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence hn
  obtain ⟨v, p, hv, hlim⟩ := HasNontrivialConvergentSequence.out (X := G)
  let w := fun n ↦ v n / p
  have hw : Tendsto w atTop (𝓝 1) := by
    simpa [w] using hlim.div' (tendsto_const_nhds (x := p))
  let H := fun n : ℕ ↦ Subgroup.closure (w '' Ici n)
  have hh (n : ℕ) : ∀ V ∈ 𝓝 (1 : G), ∃ a ∈ H n, a ∈ V ∧ a ≠ 1 := by
    intro V hV
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hw.eventually hV)
    let j := max m n
    have hmem (k : ℕ) (hk : j ≤ k) : w k ∈ H n ∧ w k ∈ V :=
      ⟨Subgroup.subset_closure ⟨k, (le_max_right m n).trans hk, rfl⟩, hm k
        ((le_max_left m n).trans hk)⟩
    by_cases h : w j = 1
    · obtain ⟨h₁, h₂⟩ := hmem (j + 1) (Nat.le_succ j)
      exact ⟨_, h₁, h₂, fun he ↦ Nat.succ_ne_self j
        (hv (by simpa [w, div_eq_mul_inv] using he.trans h.symm))⟩
    exact ⟨_, (hmem j le_rfl).1, (hmem j le_rfl).2, h⟩
  have hsmall (V : Set G) (hV : V ∈ 𝓝 1) : ∀ᶠ n in atTop, (H n : Set G) ⊆ V := by
    obtain ⟨O, ho, ho', hone⟩ := mem_nhds_iff.mp hV
    obtain ⟨N, hN⟩ := ProfiniteGrp.exist_openNormalSubgroup_sub_open_nhds_of_one ho' hone
    obtain ⟨m, hm⟩ := eventually_atTop.mp
      (hw.eventually (N.toOpenSubgroup.isOpen.mem_nhds N.one_mem))
    filter_upwards [eventually_ge_atTop m] with n hn
    have hsub : H n ≤ N.toOpenSubgroup.toSubgroup := by
      apply (Subgroup.closure_le _).mpr
      rintro _ ⟨k, hk, rfl⟩
      exact hm k (hn.trans hk)
    exact fun _ hx ↦ ho (hN (hsub hx))
  obtain ⟨U, hdj, hU⟩ := pieces hd
  choose x hx using fun n ↦ (hU n).2
  choose f hf hs hr using fun n ↦ long_orbit (H n) (hh n) (x n) (hU n).1 (hx n) n
  obtain ⟨g, hg⟩ := patch hdj (fun n ↦ (hU n).1) hf fun V hV ↦
    (hsmall V hV).mono fun n h x ↦ h (hs n x)
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have same : ∀ k : ℕ, g^[k] (x n) = (f n)^[k] (x n) := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [iterate_succ_apply', iterate_succ_apply', ih]
      exact hg n ((maps_piece hf n).iterate k (hx n))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he _))

/-- Open subgroups give finite discrete coordinates. Saturating by any subfamily
amounts to taking a union of translates by the intersection of those subgroups. -/
private theorem coset_coordinates [CompactSpace G] [ZeroDimensionalSpace G] :
    ∃ (I : Type) (M : I → Type) (_ : ∀ i, MetricSpace (M i)) (_ : ∀ i, CompactSpace (M i))
      (q : ∀ i, G → M i), (∀ i, Continuous (q i)) ∧
      (∀ x y, (∀ i, q i x = q i y) → x = y) ∧
      ∀ (s : Set I) (U : Set G), IsOpen U → IsOpen {x | ∃ y ∈ U, ∀ i ∈ s, q i x = q i y} := by
  let M := fun i : OpenSubgroup G ↦ G ⧸ i.toSubgroup
  let (i : OpenSubgroup G) : MetricSpace (M i) := metrizableSpaceMetric (M i)
  let q : ∀ i, G → M i := fun _ ↦ QuotientGroup.mk
  refine ⟨OpenSubgroup G, M, inferInstance, inferInstance, q, fun _ ↦ QuotientGroup.continuous_mk,
    ?_, ?_⟩
  · intro x y h
    by_contra hne
    have h1 : (1 : G) ∈ ({x⁻¹ * y} : Set G)ᶜ := by
      exact fun he ↦ hne (inv_mul_eq_one.mp (show x⁻¹ * y = 1 from Eq.symm he))
    obtain ⟨N, hN⟩ := ProfiniteGrp.exist_openNormalSubgroup_sub_open_nhds_of_one
      isClosed_singleton.isOpen_compl h1
    exact hN (QuotientGroup.eq.mp (h N.toOpenSubgroup)) rfl
  intro s U hU
  rw [isOpen_iff_mem_nhds]
  rintro x ⟨y, hy, he⟩
  have ho := hU.preimage (continuous_id.mul (continuous_const (y := x⁻¹ * y)))
  filter_upwards [ho.mem_nhds (show x * (x⁻¹ * y) ∈ U by simpa)] with z hz
  refine ⟨z * (x⁻¹ * y), hz, fun i hi ↦ QuotientGroup.eq.mpr ?_⟩
  simpa using (QuotientGroup.eq.mp (he i hi) : x⁻¹ * y ∈ i.toSubgroup)

end Group

private theorem homogeneous_open [PrespectralSpace X] [HomogeneousSpace X]
    {i : Y → X} (hi : IsOpenEmbedding i) : HomogeneousSpace Y := by
  have h : HomogeneousSpace (range i) := by
    refine ⟨fun a b ↦ ?_⟩
    by_cases hab : a = b
    · exact ⟨Homeomorph.refl _, hab⟩
    obtain ⟨f, hf⟩ := HomogeneousSpace.out a.val b.val
    obtain ⟨A, ha, hxa, hya⟩ :=
      exists_isClopen_of_totally_separated (show a.val ≠ b.val from mt Subtype.ext hab)
    let B := (range i ∩ A) ∩ f ⁻¹' (range i \ A)
    have ho : IsOpen B := (hi.isOpen_range.inter ha.isOpen).inter
      ((hi.isOpen_range.sdiff ha.isClosed).preimage f.continuous)
    obtain ⟨C, ⟨hc, hk⟩, hxc, hsub⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show a.val ∈ B from ⟨⟨a.property, hxa⟩, by simpa [hf] using And.intro b.property hya⟩) ho
    have hd : ∀ z ∈ C, f z ∉ C := fun _ h h' ↦ (hsub h).2.2 (hsub h').1.2
    let s := clopenSwap f C ⟨hk.isClosed, hc⟩ hd
    have hoff (z : X) (hz : z ∉ range i) : s z = z :=
      clopenSwap_apply_of_not_mem f C ⟨hk.isClosed, hc⟩ hd (fun h ↦ hz (hsub h).1.1)
        (fun h ↦ hz (f.apply_symm_apply z ▸ (show f (f.symm z) ∈ range i from (hsub h).2.1)))
    have hp (z : X) : z ∈ range i ↔ s z ∈ range i := by
      constructor
      · intro hz
        by_contra h
        exact h ((s.injective (hoff _ h)).symm ▸ hz)
      intro hz
      by_contra h
      exact h (hoff _ h ▸ hz)
    exact ⟨s.subtype hp, Subtype.ext
      ((clopenSwap_apply_of_mem f C ⟨hk.isClosed, hc⟩ hd hxc).trans hf)⟩
  exact (Homeomorph.homogeneousSpace_iff hi.isEmbedding.toHomeomorph).mpr h

omit [T2Space X] in
private theorem sum_prespectral [PrespectralSpace X] : PrespectralSpace (X ⊕ X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  have aux {i : X → X ⊕ X} (hi : IsOpenEmbedding i) (x : X) {V : Set (X ⊕ X)}
      (hx : i x ∈ V) (hv : IsOpen V) :
      ∃ U : Set (X ⊕ X), (IsOpen U ∧ IsCompact U) ∧ i x ∈ U ∧ U ⊆ V := by
    obtain ⟨A, ⟨ha, hk⟩, hx, hsub⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show x ∈ i ⁻¹' V from hx) (hv.preimage hi.continuous)
    exact ⟨i '' A, ⟨hi.isOpenMap _ ha, hk.image hi.continuous⟩, mem_image_of_mem _ hx,
      image_subset_iff.mpr hsub⟩
  rintro (x | x) V hx hv
  · exact aux IsOpenEmbedding.inl x hx hv
  exact aux IsOpenEmbedding.inr x hx hv

private theorem double_properties [PrespectralSpace X] [HomogeneousSpace X] [SeparableSpace X]
    {i : Y → X} (hi : IsOpenEmbedding i) (hn : ¬ HasIsolatedPoint X) :
    T2Space (Y ⊕ Y) ∧ PrespectralSpace (Y ⊕ Y) ∧ SeparableSpace (Y ⊕ Y) ∧
      StronglyTwoHomogeneousSpace (Y ⊕ Y) ∧ StronglyLocallyHomogeneousSpace (Y ⊕ Y) ∧
      ¬ HasIsolatedPoint (Y ⊕ Y) := by
  have : T2Space Y := hi.isEmbedding.t2Space
  have : PrespectralSpace Y := hi.prespectralSpace
  have : PrespectralSpace (Y ⊕ Y) := sum_prespectral
  have : HomogeneousSpace Y := homogeneous_open hi
  have : HomogeneousSpace (Y ⊕ Y) := PolishSpaces.sum_homogeneous_of_homogeneous_self
  have : SeparableSpace Y := hi.separableSpace
  have hz : ZeroDimensionalSpace (Y ⊕ Y) := by
    apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
    intro x U hx hu
    obtain ⟨V, ⟨ho, hk⟩, hx, h⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact ⟨V, ⟨hk.isClosed, ho⟩, hx, h⟩
  have hy : ¬ HasIsolatedPoint Y := by
    rintro ⟨y, hy⟩
    exact hn ⟨i y, by simpa using hi.isOpenMap _ hy⟩
  exact ⟨inferInstance, inferInstance, inferInstance, stronglyTwoHomogeneous_of_totallySeparated,
    stronglyLocallyHomogeneousSpace_of_zeroDimensional HomogeneousSpace.out,
    fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hy hy⟩

private def SymmetricModel (P : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ SeparableSpace X ∧
    (CompactSpace X ↔ P) ∧ ¬ PreconnectedSpace X ∧ ¬ DiscreteTopology X ∧
    TorsionHomeomorphismGroup X ∧ StronglyTwoHomogeneousSpace X ∧
    StronglyLocallyHomogeneousSpace X ∧ CompactOpenHomeoGroup X ∧
    ¬ HomeomorphismFixedPointProperty X

private theorem model_of_embedding [HomogeneousSpace X] [PrespectralSpace X]
    [SeparableSpace X] (hn : ¬ HasIsolatedPoint X) {i : Y → X} (hi : IsOpenEmbedding i)
    [Nonempty Y] [TorsionHomeomorphismGroup (Y ⊕ Y)] {P : Prop}
    (hk : CompactSpace Y ↔ P) : SymmetricModel P := by
  obtain ⟨ht, hp, hs, hh, hl, hy⟩ := double_properties hi hn
  refine ⟨Y ⊕ Y, inferInstance, ht, hs, ?_, not_preconnectedSpace_sum, ?_, inferInstance,
    hh, hl, compactOpen_of_prespectral_torsion, double_no_fixed⟩
  · exact ⟨fun _ ↦ hk.mp (IsClosedEmbedding.inl (Y := Y)).compactSpace,
      fun h ↦ by have := hk.mpr h; infer_instance⟩
  intro _
  obtain ⟨x⟩ := ‹Nonempty Y›
  exact hy ⟨Sum.inl x, isOpen_discrete _⟩

private theorem symmetric_models [SeparableSpace X] [StronglyTwoHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (hp : ¬ PreconnectedSpace X) (hd : ¬ DiscreteTopology X) :
    SymmetricModel True ∧ SymmetricModel False := by
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hp
  have : LocallyCompactSpace X :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  have : StronglyLocallyHomogeneousSpace X :=
    slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hp
  have : ZeroDimensionalSpace X := slh_totallySeparated_zeroDimensional
  have : PrespectralSpace X := prespectralSpace_of_zeroDimensional_of_locallyCompact
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hd inferInstance
  have hi : ¬ HasIsolatedPoint X := fun _ ↦ hd PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  obtain ⟨⟨Y, _, i, hY, hkY, htY⟩, ⟨Z, _, j, hZ, hnZ, hkZ, htZ⟩⟩ := doubles_of_prespectral hi
  have hnY : Nonempty Y := not_isEmpty_iff.mp fun _ ↦ hkY inferInstance
  exact ⟨model_of_embedding hi hZ (iff_of_true hkZ trivial),
    model_of_embedding hi hY (iff_of_false hkY id)⟩

omit [T2Space X] in
private theorem sep_of_not_cdh (hn : ¬ CountableDenseHomogeneousSpace X) : SeparableSpace X := by
  by_contra h
  exact hn ⟨fun A _ hc hd _ _ ↦ (h ⟨⟨A, hc, hd⟩⟩).elim⟩

private theorem nonmetric [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X]
    (hd : ¬ DiscreteTopology X) : ¬ MetrizableSpace X := by
  intro _
  have : Finite X := finite_of_firstCountable_slh_torsion
  exact hd inferInstance

omit [T2Space X] in
private theorem nondiscrete [TorsionHomeomorphismGroup X] (hk : ¬ CompactSpace X) :
    ¬ DiscreteTopology X := by
  intro _
  have : Finite X := discrete_torsionHomeo_finite
  exact hk inferInstance

private theorem uncountable_homeo [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X]
    (hd : ¬ DiscreteTopology X) : ¬ CountableHomeomorphismGroup X := by
  intro _
  have : FinitelyManyOrbitsSpace X := finitelyManyOrbits_of_slh_torsion
  have : Countable X := countableHomeo_finitelyManyOrbits_countable
  have : Finite X := finite_of_countable_slh_torsion X
  exact hd inferInstance

open HomeomorphismProfiles

/-- TBE-OP-6330 and TBE-OP-6069 are equivalent by compact clopens and punctured doubles. -/
public theorem op6330_iff_op6069 :
    HomeomorphismProfile00001111101101001100000 ↔
      HomeomorphismProfile00001111101101001110000 := by
  constructor
  · rintro ⟨X, _, _, _, hk, _, hp, _, _, _, _, _, hcd, _⟩
    have := sep_of_not_cdh hcd
    obtain ⟨Z, t, hz, hs, hcomp, hpre, hd, ht, hh, hl, _, hf⟩ :=
      (symmetric_models hp (nondiscrete hk)).1
    have : CompactSpace Z := hcomp.mpr trivial
    refine ⟨Z, t, hz, inferInstance, hpre, nonmetric hd, ht, hh, hf,
      fun _ ↦ hd separable_t1_cdh_torsion_discrete, ?_⟩
    intro _
    obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := Z)
    have : TotallySeparatedSpace Z := stronglyTwoHomogeneous_not_connected_totallySeparated hpre
    have : ZeroDimensionalSpace Z := slh_totallySeparated_zeroDimensional
    obtain ⟨I, M, _, _, q, hq, hsep, hop⟩ := coset_coordinates (G := Z)
    have : DyadicSpace Z := TbeOp3236.dyadic_of_open_coordinates M q hq hsep hop
    have : Finite Z := finite_of_dyadic_group
    exact hd inferInstance
  rintro ⟨X, _, _, _, hp, hm, _, _, _, hcd, _⟩
  have : CompactOpenHomeoGroup X := compact_t2_compactOpenHomeoGroup
  have := sep_of_not_cdh hcd
  obtain ⟨Z, t, hz, hs, hcomp, hpre, hd, ht, hh, hl, hc, hf⟩ :=
    (symmetric_models hp (fun _ ↦ hm inferInstance)).2
  exact ⟨Z, t, hh, ht, hcomp.mp, hz, hpre, nonmetric hd, uncountable_homeo hd, hc, hf, hl,
    fun _ ↦ hd separable_t1_cdh_torsion_discrete, fun _ ↦ hcomp.mp
      (compactSpace_of_stronglyTwoHomogeneous_slh_torsion_compactOpenHomeoGroup hpre)⟩

assert_standard_axioms op6330_iff_op6069

private def FreeModel : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ SeparableSpace X ∧
    ¬ CompactSpace X ∧ ¬ HasIsolatedPoint X ∧ TorsionHomeomorphismGroup X ∧
    StronglyLocallyHomogeneousSpace X ∧ CompactOpenHomeoGroup X ∧
    ¬ HomeomorphismFixedPointProperty X

private theorem free_of_symmetric : SymmetricModel False → FreeModel := by
  rintro ⟨Z, t, ht, hs, hk, _, hd, htor, hh, hl, hc, hf⟩
  have : BihomogeneousSpace Z := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Z := PolishSpaces.bihomogeneous_homogeneous
  exact ⟨Z, t, ht, hs, hk.mp, fun _ ↦ hd PolishSpaces.homogeneous_hasIsolatedPoint_discrete,
    htor, hl, hc, hf⟩

private theorem free_of_connected [SeparableSpace X] [TorsionHomeomorphismGroup X]
    [StronglyLocallyHomogeneousSpace X] [CompactOpenHomeoGroup X] [PreconnectedSpace X]
    (hk : ¬ CompactSpace X) (hi : ¬ HasIsolatedPoint X) : FreeModel := by
  have ht : TorsionHomeomorphismGroup (X ⊕ X) :=
    (IndependentProjection.torsionHomeomorphismGroup_sum_iff_of_connected
      (.inl inferInstance)).mpr ⟨inferInstance, inferInstance⟩
  have hc : CompactOpenHomeoGroup (X ⊕ X) :=
    (IndependentProjection.compactOpenHomeoGroup_sum_iff_of_connected_left X X).mpr
      ⟨inferInstance, inferInstance⟩
  exact ⟨X ⊕ X, inferInstance, inferInstance, inferInstance, noncompact_sum hk,
    fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hi hi, ht,
    sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩, hc, double_no_fixed⟩

open CdhLocallyCompact

omit [T2Space X] in
private theorem noncompact_orbit [FinitelyManyOrbitsSpace X] (hk : ¬ CompactSpace X) :
    ∃ p : X, ¬ CompactSpace (orbit p) := by
  by_contra! hall
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have he : ⋃ p ∈ S, orbit p = univ := by
    rw [eq_univ_iff_forall]
    intro x
    obtain ⟨i, hi, hx⟩ := h x
    exact mem_iUnion₂.mpr ⟨i, hi, hx⟩
  apply hk
  rw [← isCompact_univ_iff, ← he]
  exact hS.isCompact_biUnion fun p _ ↦ isCompact_iff_compactSpace.mpr (hall p)

omit [T2Space X] in
private theorem clopen_data [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X]
    [CompactOpenHomeoGroup X] {C : Set X} (hc : IsClopen C) :
    StronglyLocallyHomogeneousSpace C ∧ TorsionHomeomorphismGroup C ∧ CompactOpenHomeoGroup C := by
  classical
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hc.isOpen.isOpenMap_subtypeVal,
      hc.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr inferInstance
  have : CompactOpenHomeoGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.compactOpenHomeoGroup_iff e).mpr inferInstance
  exact ⟨(sum_slh_iff.mp ((Homeomorph.stronglyLocallyHomogeneousSpace_iff e).mpr inferInstance)).1,
    (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1, sum_compactOpenHomeoGroup_reflects_left
      (Y := ↥(Cᶜ))⟩

private def Decorated (T P : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), T1Space Z ∧ (T2Space Z ↔ T) ∧ ¬ CompactSpace Z ∧
    ¬ MetrizableSpace Z ∧ ¬ CountableHomeomorphismGroup Z ∧ ¬ AbelianHomeomorphismGroup Z ∧
    TorsionHomeomorphismGroup Z ∧ CompactOpenHomeoGroup Z ∧ ¬ HomogeneousSpace Z ∧
    FinitelyManyOrbitsSpace Z ∧ OpenOrbitsSpace Z ∧ (HomeomorphismFixedPointProperty Z ↔ P) ∧
    StronglyLocallyHomogeneousSpace Z ∧ ¬ CountableDenseHomogeneousSpace Z

omit [T2Space X] in
private theorem decorate_with [T1Space X] [SeparableSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (hk : ¬ CompactSpace X) (hi : ¬ HasIsolatedPoint X) (hf : ¬ HomeomorphismFixedPointProperty X)
    (hh : ¬ CountableHomeomorphismGroup X) {T : Prop} (ht : T2Space X ↔ T)
    (D : Type) [TopologicalSpace D] [Finite D] [Nonempty D] [DiscreteTopology D]
    {P : Prop} (hp : HomeomorphismFixedPointProperty D ↔ P) : Decorated T P := by
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hk inferInstance
  have : FiniteHomeomorphismGroup D := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup D := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup D := discrete_compactOpenHomeoGroup
  have : StronglyLocallyHomogeneousSpace D := discrete_slh
  have : StronglyLocallyHomogeneousSpace (X ⊕ D) :=
    sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := D) hi
  have htor := sum_torsion_of_inv hinv
  have hn : ¬ CompactSpace (X ⊕ D) := noncompact_sum hk
  have hd := nondiscrete hn
  have hT : T2Space (X ⊕ D) ↔ T :=
    ⟨fun _ ↦ ht.mp (IsEmbedding.inl (Y := D)).t2Space, fun h ↦ by
      have := ht.mpr h
      infer_instance⟩
  refine ⟨X ⊕ D, inferInstance, inferInstance, hT, hn, ?_,
    fun _ ↦ hh (sum_countableHomeo_reflects (X := X) (Y := D)).1,
    fun _ ↦ hd slh_abelian_t0_discrete, htor, sum_compactOpenHomeoGroup_of_inv hinv,
    sum_not_homogeneous_of_inv hinv, finitelyManyOrbits_of_slh_torsion, slh_openOrbits,
    ?_, inferInstance, fun _ ↦ hd separable_t1_cdh_torsion_discrete⟩
  · intro _
    exact nonmetric hd inferInstance
  constructor
  · intro h
    exact hp.mp (by_contra fun h' ↦ sum_not_hfpp_of_both hf h' h)
  intro h
  have := hp.mpr h
  exact sum_hfpp_of_right_of_inv hinv

omit [T2Space X] in
private theorem decorate [T1Space X] [SeparableSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (hk : ¬ CompactSpace X) (hi : ¬ HasIsolatedPoint X) (hf : ¬ HomeomorphismFixedPointProperty X)
    (hh : ¬ CountableHomeomorphismGroup X) {T : Prop} (ht : T2Space X ↔ T) (P : Prop) :
    Decorated T P := by
  by_cases h : P
  · exact decorate_with hk hi hf hh ht Unit (iff_of_true ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩ h)
  exact decorate_with hk hi hf hh ht (Unit ⊕ Unit) (iff_of_false double_no_fixed h)

omit [T2Space X] in
private theorem clopen_orbit [OpenOrbitsSpace X] (x : X) : IsClopen (orbit x) :=
  CdhOrbits.isClopen_of_invariant fun g _ ↦ (map_mem_orbit_iff g).symm

private theorem separated (Z : Type) [TopologicalSpace Z] [StronglyLocallyHomogeneousSpace Z]
    [TotallyDisconnectedSpace Z] : TotallySeparatedSpace Z := by
  have : ConnectedQuasicomponents Z := StronglyLocallyHomogeneousSpace.connectedQuasicomponents
  exact ConnectedQuasicomponents.totallySeparated

private theorem free_model [SeparableSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (hk : ¬ CompactSpace X) : FreeModel := by
  have : OpenOrbitsSpace X := slh_openOrbits
  have : FinitelyManyOrbitsSpace X := finitelyManyOrbits_of_slh_torsion
  obtain ⟨p, hp⟩ := noncompact_orbit hk
  have ho := clopen_orbit p
  obtain ⟨hl, ht, hc⟩ := clopen_data ho
  have : HomogeneousSpace (orbit p) := CdhOrbits.homogeneous_orbit p
  have : SeparableSpace (orbit p) := ho.isOpen.isOpenEmbedding_subtypeVal.separableSpace
  have hi : ¬ HasIsolatedPoint (orbit p) :=
    fun _ ↦ nondiscrete hp PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  by_cases hf : HomeomorphismFixedPointProperty (orbit p)
  · by_cases h : PreconnectedSpace (orbit p)
    · exact free_of_connected hp hi
    have : TotallyDisconnectedSpace (orbit p) := by_contra fun hn ↦
      h (connected_of_homogeneous_openComponents_hfpp (openComponents_of_homogeneous_slh hn))
    have : TotallySeparatedSpace (orbit p) := separated _
    have : StronglyTwoHomogeneousSpace (orbit p) := stronglyTwoHomogeneous_of_totallySeparated
    exact free_of_symmetric (symmetric_models h (nondiscrete hp)).2
  exact ⟨orbit p, inferInstance, inferInstance, inferInstance, hp, hi, ht, hl, hc, hf⟩

/-- TBE-OP-6620 and TBE-OP-6612 are equivalent by a noncompact orbit reduction. -/
public theorem op6620_iff_op6612 :
    HomeomorphismProfile00001100001111001100000 ↔
      HomeomorphismProfile00001100001101001100000 := by
  have aux (P : Prop) (h : FreeModel) : Decorated True P := by
    obtain ⟨X, _, ht, _, hk, hi, _, _, _, hf⟩ := h
    exact decorate hk hi hf (uncountable_homeo (nondiscrete hk)) (iff_of_true ht trivial) P
  constructor
  · rintro ⟨X, _, _, _, hk, _, _, _, _, _, _, _, _, _, _, hd⟩
    have := sep_of_not_cdh hd
    obtain ⟨Y, t, ht, h₂, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf, hl, hcd⟩ :=
      aux False (free_model hk)
    exact ⟨Y, t, ht, h₂.mpr trivial, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf.mp, hl, hcd⟩
  rintro ⟨X, _, _, _, hk, _, _, _, _, _, _, _, _, _, _, hd⟩
  have := sep_of_not_cdh hd
  obtain ⟨Y, t, ht, h₂, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf, hl, hcd⟩ :=
    aux True (free_model hk)
  exact ⟨Y, t, ht, h₂.mpr trivial, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf.mpr trivial,
    hl, hcd⟩

assert_standard_axioms op6620_iff_op6612

section Augment

open IndependentProjection

private def Adjoinable (E : Type) [TopologicalSpace E] : Prop :=
  T1Space E ∧ SeparableSpace E ∧ ¬ HasIsolatedPoint E ∧ StronglyLocallyHomogeneousSpace E ∧
    ∀ (Y : Type) [TopologicalSpace Y] [TorsionHomeomorphismGroup Y] [CompactOpenHomeoGroup Y],
      TorsionHomeomorphismGroup (E ⊕ Y) ∧ CompactOpenHomeoGroup (E ⊕ Y)

private def Augmentable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (E : Type) (_ : TopologicalSpace E), Adjoinable E ∧ ¬ HomeomorphismFixedPointProperty (E ⊕ X)

omit [T2Space X] in
private theorem adjoin_connected [T1Space X] [SeparableSpace X] [PreconnectedSpace X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (hn : ¬ HasIsolatedPoint X) : Adjoinable X :=
  ⟨inferInstance, inferInstance, hn, inferInstance, fun Y _ _ _ ↦
    ⟨(torsionHomeomorphismGroup_sum_iff_of_connected_left X Y).mpr ⟨inferInstance, inferInstance⟩,
     (compactOpenHomeoGroup_sum_iff_of_connected_left X Y).mpr ⟨inferInstance, inferInstance⟩⟩⟩

omit [T2Space X] in
private theorem adjoin_sum (hx : Adjoinable X) (hy : Adjoinable Y) : Adjoinable (X ⊕ Y) := by
  obtain ⟨_, _, hn, _, hf⟩ := hx
  obtain ⟨_, _, hm, _, hg⟩ := hy
  refine ⟨inferInstance, inferInstance,
    fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hn hm,
    sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩, fun Z _ _ _ ↦ ?_⟩
  obtain ⟨_, _⟩ := hg Z
  have he := Homeomorph.sumAssoc X Y Z
  exact ⟨(Homeomorph.torsionHomeomorphismGroup_iff he).mpr (hf _).1,
    (Homeomorph.compactOpenHomeoGroup_iff he).mpr (hf _).2⟩

omit [T2Space X] in
private theorem augment_free (hf : ¬ HomeomorphismFixedPointProperty X) : Augmentable X := by
  let E := (∅ : Set Unit)
  have : FiniteHomeomorphismGroup E := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup E := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : StronglyLocallyHomogeneousSpace E := discrete_slh
  have : CompactOpenHomeoGroup E := discrete_compactOpenHomeoGroup
  have he : ¬ HasIsolatedPoint E := fun ⟨x, _⟩ ↦ isEmptyElim x
  exact ⟨E, inferInstance, adjoin_connected he,
    mt (Homeomorph.homeomorphismFixedPointProperty_iff (Homeomorph.emptySum X E)).mp hf⟩

omit [T2Space X] in
private theorem augment_transfer (e : X ≃ₜ Y) (hx : Augmentable X) : Augmentable Y := by
  obtain ⟨E, t, he, hf⟩ := hx
  exact ⟨E, t, he, mt (Homeomorph.homeomorphismFixedPointProperty_iff
    ((Homeomorph.refl E).sumCongr e)).mpr hf⟩

omit [T2Space X] in
private theorem augment_union {A B : Set X} (ha : IsClopen A) (hb : IsClopen B)
    (hd : Disjoint A B) (hA : Augmentable A) (hB : Augmentable B) :
    Augmentable ↥(A ∪ B) := by
  let i : A ⊕ B → X := Sum.elim Subtype.val Subtype.val
  have hi : IsOpenEmbedding i := .of_continuous_injective_isOpenMap
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (Subtype.val_injective.sumElim Subtype.val_injective
      (fun x y ↦ hd.ne_of_mem x.property y.property))
    (isOpenMap_sumElim.mpr ⟨ha.isOpen.isOpenMap_subtypeVal, hb.isOpen.isOpenMap_subtypeVal⟩)
  have hr : range i = A ∪ B := by
    ext x
    constructor
    · rintro ⟨a | b, rfl⟩
      · exact .inl a.property
      · exact .inr b.property
    rintro (h | h)
    · exact ⟨.inl ⟨x, h⟩, rfl⟩
    · exact ⟨.inr ⟨x, h⟩, rfl⟩
  rw [← hr]
  apply augment_transfer hi.isEmbedding.toHomeomorph
  obtain ⟨E, t, he, hf⟩ := hA
  obtain ⟨F, u, hg, hh⟩ := hB
  exact ⟨E ⊕ F, inferInstance, adjoin_sum he hg, mt
    (Homeomorph.homeomorphismFixedPointProperty_iff (Homeomorph.sumSumSumComm E F A B)).mp
    (sum_not_hfpp_of_both hf hh)⟩

omit [T2Space X] in
private theorem augment_orbits [FinitelyManyOrbitsSpace X] [OpenOrbitsSpace X]
    (ho : ∀ p : X, Augmentable (orbit p)) : Augmentable X := by
  have aux (s : Set X) (hs : s.Finite) :
      IsClopen (⋃ p ∈ s, orbit p) ∧ Augmentable ↥(⋃ p ∈ s, orbit p) := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      rw [show (⋃ p ∈ (∅ : Set X), orbit p) = ∅ by simp]
      exact ⟨isClopen_empty, augment_free fun h ↦
        (h.out (Homeomorph.refl _)).elim fun x _ ↦ isEmptyElim x⟩
    | @insert p s hp hs ih =>
      rw [biUnion_insert]
      refine ⟨(clopen_orbit p).union ih.1, ?_⟩
      by_cases h : Disjoint (orbit p) (⋃ q ∈ s, orbit q)
      · exact augment_union (clopen_orbit p) ih.1 h (ho p) ih.2
      obtain ⟨y, hy, hy'⟩ := not_disjoint_iff.mp h
      obtain ⟨q, hq, hyq⟩ := mem_iUnion₂.mp hy'
      have hsub : orbit p ⊆ ⋃ q ∈ s, orbit q := by
        rintro _ ⟨g, rfl⟩
        exact mem_iUnion₂.mpr ⟨q, hq, map_mem_orbit g (mem_orbit_of_mem_orbit hy hyq)⟩
      rw [union_eq_self_of_subset_left hsub]
      exact ih.2
  obtain ⟨S, hs, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have he : ⋃ p ∈ S, orbit p = univ := by
    rw [eq_univ_iff_forall]
    intro x
    obtain ⟨p, hp, hx⟩ := h x
    exact mem_iUnion₂.mpr ⟨p, hp, hx⟩
  exact augment_transfer (Homeomorph.Set.univ X) (he ▸ (aux S hs).2)

end Augment

section NonHausdorff

omit [T2Space X] in
private theorem bad_piece (ht : ¬ T2Space X) (C : X → Set X) (ho : ∀ x, IsClopen (C x))
    (hx : ∀ x, x ∈ C x) : ∃ x, ¬ T2Space (C x) := by
  by_contra! h
  apply ht
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hy : y ∈ C x
  · obtain ⟨A, B, ha, hb, hxA, hyB, hd⟩ := t2_separation
      (show (⟨x, hx x⟩ : C x) ≠ ⟨y, hy⟩ from fun he ↦ hxy (congrArg Subtype.val he))
    have hi := (ho x).isOpen.isOpenMap_subtypeVal
    exact ⟨_, _, hi _ ha, hi _ hb, ⟨_, hxA, rfl⟩, ⟨_, hyB, rfl⟩,
      (disjoint_image_iff Subtype.val_injective).mpr hd⟩
  exact ⟨C x, (C x)ᶜ, (ho x).isOpen, (ho x).compl.isOpen, hx x, hy, disjoint_compl_right⟩

omit [T2Space X] in
private theorem no_iso_open {U : Set X} (ho : IsOpen U) (hn : ¬ HasIsolatedPoint X) :
    ¬ HasIsolatedPoint U := by
  rintro ⟨x, hx⟩
  exact hn ⟨x.val, by simpa using ho.isOpenMap_subtypeVal _ hx⟩

omit [T2Space X] in
private theorem bad_connected_piece [T1Space X] [SeparableSpace X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (ht : ¬ T2Space X) (hi : ¬ HasIsolatedPoint X) :
    ∃ (E : Type) (_ : TopologicalSpace E), Adjoinable E ∧ ¬ T2Space E ∧
      ¬ HomeomorphismFixedPointProperty E := by
  have : OpenOrbitsSpace X := slh_openOrbits
  obtain ⟨x, hx⟩ := bad_piece ht orbit clopen_orbit mem_orbit_self
  have ho := clopen_orbit x
  obtain ⟨_, _, _⟩ := clopen_data ho
  have : SeparableSpace (orbit x) := ho.isOpen.isOpenEmbedding_subtypeVal.separableSpace
  have : HomogeneousSpace (orbit x) := CdhOrbits.homogeneous_orbit x
  have hn : ¬ TotallyDisconnectedSpace (orbit x) := by
    intro _
    have := separated (orbit x)
    exact hx inferInstance
  have hcc (y : orbit x) : IsClopen (connectedComponent y) :=
    ⟨isClosed_connectedComponent, LocalHomotopy.components_iff.mp
      (openComponents_of_homogeneous_slh hn) y⟩
  obtain ⟨y, hy⟩ := bad_piece hx connectedComponent hcc (fun _ ↦ mem_connectedComponent)
  let C := connectedComponent y
  have hc : IsClopen C := hcc y
  obtain ⟨_, _, _⟩ := clopen_data hc
  have : SeparableSpace C := hc.isOpen.isOpenEmbedding_subtypeVal.separableSpace
  have : PreconnectedSpace C :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have ha : Adjoinable C := adjoin_connected (no_iso_open hc.isOpen (no_iso_open ho.isOpen hi))
  exact ⟨C ⊕ C, inferInstance, adjoin_sum ha ha, fun h ↦ hy (t2Space_sum_iff.mp h).1,
    double_no_fixed⟩

omit [T2Space X] in
private theorem vary_nonhausdorff [T1Space X] [SeparableSpace X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (ht : ¬ T2Space X) (hi : ¬ HasIsolatedPoint X)
    (hk : ¬ CompactSpace X) (hh : ¬ CountableHomeomorphismGroup X) (P : Prop) :
    Decorated False P := by
  have : OpenOrbitsSpace X := slh_openOrbits
  have : FinitelyManyOrbitsSpace X := finitelyManyOrbits_of_slh_torsion
  by_cases hd : ∃ p : X, TotallyDisconnectedSpace (orbit p)
  · obtain ⟨p, hp⟩ := hd
    have ho := clopen_orbit p
    obtain ⟨_, _, _⟩ := clopen_data ho
    have : HomogeneousSpace (orbit p) := CdhOrbits.homogeneous_orbit p
    have : SeparableSpace (orbit p) := ho.isOpen.isOpenEmbedding_subtypeVal.separableSpace
    have : TotallySeparatedSpace (orbit p) := separated _
    have : StronglyTwoHomogeneousSpace (orbit p) := stronglyTwoHomogeneous_of_totallySeparated
    have hnd : ¬ DiscreteTopology (orbit p) :=
      fun _ ↦ no_iso_open ho.isOpen hi ⟨⟨p, mem_orbit_self p⟩, isOpen_discrete _⟩
    have hpc : ¬ PreconnectedSpace (orbit p) := by
      intro _
      have : Subsingleton (orbit p) := by
        rw [← Set.subsingleton_univ_iff]
        exact isPreconnected_univ.subsingleton
      exact hnd inferInstance
    obtain ⟨Z, _, _, _, hkZ, hiZ, _, _, _, hfZ⟩ := free_of_symmetric (symmetric_models hpc hnd).2
    obtain ⟨E, _, ⟨_, _, hiE, _, add⟩, htE, hfE⟩ := bad_connected_piece ht hi
    obtain ⟨_, _⟩ := add Z
    have : StronglyLocallyHomogeneousSpace (E ⊕ Z) := sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩
    exact decorate (X := E ⊕ Z)
      (fun _ ↦ hkZ (IsClosedEmbedding.inr (X := E)).compactSpace)
      (fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hiE hiZ)
      (sum_not_hfpp_of_both hfE hfZ)
      (fun _ ↦ uncountable_homeo (nondiscrete hkZ)
        (sum_countableHomeo_reflects (X := E) (Y := Z)).2)
      (iff_of_false (fun h ↦ htE (t2Space_sum_iff.mp h).1) id) P
  have haug (p : X) : Augmentable (orbit p) := by
    have ho := clopen_orbit p
    obtain ⟨_, _, _⟩ := clopen_data ho
    have : HomogeneousSpace (orbit p) := CdhOrbits.homogeneous_orbit p
    have : SeparableSpace (orbit p) := ho.isOpen.isOpenEmbedding_subtypeVal.separableSpace
    by_cases hf : HomeomorphismFixedPointProperty (orbit p)
    · have : PreconnectedSpace (orbit p) := connected_of_homogeneous_openComponents_hfpp
        (openComponents_of_homogeneous_slh (fun h ↦ hd ⟨p, h⟩))
      exact ⟨orbit p, inferInstance, adjoin_connected (no_iso_open ho.isOpen hi), double_no_fixed⟩
    exact augment_free hf
  obtain ⟨E, _, ⟨_, _, hiE, _, add⟩, hf⟩ := augment_orbits haug
  obtain ⟨_, _⟩ := add X
  have : StronglyLocallyHomogeneousSpace (E ⊕ X) := sum_slh_iff.mpr ⟨inferInstance, inferInstance⟩
  exact decorate (X := E ⊕ X)
    (fun _ ↦ hk (IsClosedEmbedding.inr (X := E)).compactSpace)
    (fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hiE hi) hf
    (fun _ ↦ hh (sum_countableHomeo_reflects (X := E) (Y := X)).2)
    (iff_of_false (fun h ↦ ht (t2Space_sum_iff.mp h).2) id) P

end NonHausdorff

omit [T2Space X] in
private theorem strip_isolated [T1Space X] [SeparableSpace X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [CompactOpenHomeoGroup X]
    (ht : ¬ T2Space X) (hk : ¬ CompactSpace X)
    (hh : ¬ CountableHomeomorphismGroup X) (P : Prop) : Decorated False P := by
  classical
  have : OpenOrbitsSpace X := slh_openOrbits
  let C := {x : X | ¬ IsOpen ({x} : Set X)}
  have hc : IsClopen C := by
    apply CdhOrbits.isClopen_of_invariant
    intro g x
    change ¬ IsOpen ({x} : Set X) ↔ ¬ IsOpen ({g x} : Set X)
    simpa using (g.isOpen_image (s := {x})).not.symm
  have hi : ¬ HasIsolatedPoint C := by
    rintro ⟨x, hx⟩
    exact x.property (by simpa using hc.isOpen.isOpenMap_subtypeVal _ hx)
  let D := Cᶜ
  have hD : DiscreteTopology D := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have hxo : IsOpen ({x.val} : Set X) := not_not.mp x.property
    rw [show ({x} : Set D) = Subtype.val ⁻¹' ({x.val} : Set X) by ext; simp [Subtype.ext_iff]]
    exact hxo.preimage continuous_subtypeVal
  obtain ⟨_, _, _⟩ := clopen_data hc
  obtain ⟨_, _, _⟩ := clopen_data hc.compl
  have : Finite D := discrete_torsionHomeo_finite
  have : SeparableSpace C := hc.isOpen.isOpenEmbedding_subtypeVal.separableSpace
  let e : C ⊕ D ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hc.isOpen.isOpenMap_subtypeVal, hc.compl.isOpen.isOpenMap_subtypeVal⟩)
  refine vary_nonhausdorff (fun _ ↦ ht e.t2Space) hi (fun _ ↦ hk e.compactSpace) ?_ P
  intro _
  have : FiniteHomeomorphismGroup D := finite_finiteHomeomorphismGroup
  have : CountableHomeomorphismGroup D := finiteHomeomorphismGroup_countableHomeomorphismGroup
  exact hh ((Homeomorph.countableHomeomorphismGroup_iff e).mp
    (sum_countableHomeo_of_inv (sum_preserves_inl_of_noIso_discrete hi)))

/-- TBE-OP-6619 and TBE-OP-6611 are equivalent by adjoining connected summands. -/
public theorem op6619_iff_op6611 :
    HomeomorphismProfile00001100001111001000000 ↔
      HomeomorphismProfile00001100001101001000000 := by
  constructor
  · rintro ⟨X, _, _, h₂, hk, _, hh, _, _, _, _, _, _, _, _, hd⟩
    have := sep_of_not_cdh hd
    obtain ⟨Y, t, ht, hn, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf, hl, hcd⟩ :=
      strip_isolated h₂ hk hh False
    exact ⟨Y, t, ht, hn.mp, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf.mp, hl, hcd⟩
  rintro ⟨X, _, _, h₂, hk, _, hh, _, _, _, _, _, _, _, _, hd⟩
  have := sep_of_not_cdh hd
  obtain ⟨Y, t, ht, hn, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf, hl, hcd⟩ :=
    strip_isolated h₂ hk hh True
  exact ⟨Y, t, ht, hn.mp, hnc, hm, hcnt, ha, htor, hc, hh, ho, hop, hf.mpr trivial, hl, hcd⟩

assert_standard_axioms op6619_iff_op6611

end TopologyByExample.OpenProblems.Solutions.ProfilePunctures
