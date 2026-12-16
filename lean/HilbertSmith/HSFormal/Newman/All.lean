/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part03
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import all Mathlib.AlgebraicTopology.SimplicialSet.Homology.Relative
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.OpenPartialHomeomorph.Basic
public import TauCeti.AlgebraicTopology.Part01
import all TauCeti.AlgebraicTopology.Part01
public import TauCeti.AlgebraicTopology.Part02
import all TauCeti.Topology.All

/-!
# `HSFormal.Newman.All`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.Newman.OrbitQuotient
section _Consolidated_001

@[expose] public section

/-!
# N6. The orbit space of a free periodic map

Setting (blueprint `newman.md` §2.3): `W` is a subset of a metric space `E` (in the application
`E = EuclideanSpace ℝ (Fin (m + 1))` and `W` is open), and `g : E → E` maps `W` to itself, is
continuous on `W`, and satisfies `g^[p] = id` on `W`.

* `orbitPerm`, `orbitHomeo`: `g` restricted to `W`, as a permutation / homeomorphism of `W`
  (inverse `g^[p-1]`).
* `OrbitGroup = ⟨orbitHomeo⟩ ≤ (W ≃ₜ W)`, finite, acting continuously on `W`.
* `OrbitQuot = W / OrbitGroup` with quotient map `orbitMk`; it is `T2` (instance),
  locally compact if `W` is open in a locally compact `E`, and `orbitMk` is an open quotient map,
  and a local homeomorphism when the action is free.
* For `p` prime and `g` without fixed points on `W`: `isCancelSMul_of_free`, `exists_slice`,
  `sliceChart` (a chart of `OrbitQuot` with target a slice ball), and the orbit lemmas used in the
  transfer argument (§2.4, T1–T5).
* `descend`: an invariant map continuous on `W` descends to `C(OrbitQuot, Y)`.
* Invariant subsets (used in §2.5, §2.6): `iterate`-saturations, removal of fixed points.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Function Topology Metric Filter

namespace HSFormal.Newman

/-! ### Generalities -/

/-- A finite group acting by homeomorphisms on a Hausdorff space has a Hausdorff orbit space.
(Mathlib's `t2Space_of_properlyDiscontinuousSMul_of_t2Space` also asks for local compactness.) -/
theorem t2Space_quotient_of_finite {Γ T : Type*} [Group Γ] [Finite Γ] [TopologicalSpace T]
    [MulAction Γ T] [ContinuousConstSMul Γ T] [T2Space T] :
    T2Space (Quotient (MulAction.orbitRel Γ T)) := by
  let := MulAction.orbitRel Γ T
  let f : T → Quotient (MulAction.orbitRel Γ T) := Quotient.mk'
  have f_op : IsOpenMap f := isOpenMap_quotient_mk'_mul
  refine ⟨fun a b hab => ?_⟩
  induction a using Quotient.inductionOn with | h x => ?_
  induction b using Quotient.inductionOn with | h y => ?_
  have hγ : ∀ γ : Γ, γ • x ≠ y := fun γ h =>
    hab (Quotient.sound' (MulAction.mem_orbit_iff.2 ⟨γ, h⟩ : MulAction.orbitRel Γ T y x)).symm
  choose u v hu hv hxu hyv huv using fun γ : Γ => t2_separation (hγ γ)
  let U₀ := ⋂ γ : Γ, (γ • ·) ⁻¹' u γ
  let V₀ := ⋂ γ : Γ, v γ
  have hU₀ : IsOpen U₀ := isOpen_iInter_of_finite fun γ => (hu γ).preimage (continuous_const_smul γ)
  have hV₀ : IsOpen V₀ := isOpen_iInter_of_finite hv
  refine ⟨f '' U₀, f '' V₀, f_op _ hU₀, f_op _ hV₀, ⟨x, mem_iInter.2 hxu, rfl⟩,
    ⟨y, mem_iInter.2 hyv, rfl⟩, ?_⟩
  rw [Set.disjoint_left]
  rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
  obtain ⟨γ, hγa⟩ := MulAction.mem_orbit_iff.1 (Quotient.exact' hba : MulAction.orbitRel Γ T b a)
  refine Set.disjoint_left.1 (huv γ) (mem_iInter.1 ha γ) ?_
  change γ • a ∈ v γ
  rw [hγa]
  exact mem_iInter.1 hb γ

/-! ### Iterates on an invariant set -/

section Iterate

variable {E : Type*} {p : ℕ} {W : Set E} {g : E → E}

theorem iterate_sub_iterate (hper : ∀ w ∈ W, g^[p] w = w) {k : ℕ} (hk : k ≤ p) {w : E}
    (hw : w ∈ W) : g^[p - k] (g^[k] w) = w := by
  rw [← iterate_add_apply, Nat.sub_add_cancel hk, hper w hw]

theorem iterate_iterate_sub (hper : ∀ w ∈ W, g^[p] w = w) {k : ℕ} (hk : k ≤ p) {w : E}
    (hw : w ∈ W) : g^[k] (g^[p - k] w) = w := by
  rw [← iterate_add_apply, Nat.add_sub_cancel' hk, hper w hw]

theorem image_iterate_subset (hgW : MapsTo g W W) {S : Set E} (hS : S ⊆ W) (k : ℕ) :
    g^[k] '' S ⊆ W := by
  rintro _ ⟨s, hs, rfl⟩
  exact hgW.iterate k (hS hs)

/-- `g^[p-k]` undoes `g^[k]` on subsets of `W`. -/
theorem image_iterate_sub_image (hper : ∀ w ∈ W, g^[p] w = w) {k : ℕ} (hk : k ≤ p) {S : Set E}
    (hS : S ⊆ W) : g^[p - k] '' (g^[k] '' S) = S := by
  rw [image_image]
  exact (image_congr fun s hs => iterate_sub_iterate hper hk (hS hs)).trans (image_id' S)

/-- An invariant map is invariant under all iterates. -/
theorem apply_iterate_eq_of_invariant {Y : Type*} {A : E → Y} (hgW : MapsTo g W W)
    (hAg : ∀ w ∈ W, A (g w) = A w) (k : ℕ) {w : E} (hw : w ∈ W) : A (g^[k] w) = A w := by
  induction k generalizing w with
  | zero => rfl
  | succ k ih => rw [iterate_succ_apply, ih (hgW hw), hAg w hw]

/-- Every iterate of `g` is injective on `W` (`g^[p] = id` on `W`, `p ≠ 0`). -/
theorem injOn_iterate [NeZero p] (hgW : MapsTo g W W) (hper : ∀ w ∈ W, g^[p] w = w) (j : ℕ) :
    InjOn g^[j] W := by
  have h1 : InjOn g W := fun w hw w' hw' h => by
    rw [← iterate_sub_iterate hper (k := 1) NeZero.one_le hw,
      ← iterate_sub_iterate hper (k := 1) NeZero.one_le hw', iterate_one, h]
  induction j with
  | zero => rw [iterate_zero]; exact injOn_id W
  | succ j ih => rw [iterate_succ]; exact ih.comp h1 hgW

/-- `g` restricted to `W`, as a permutation of `W`; its inverse is `g^[p-1]`. -/
def orbitPerm [NeZero p] (hgW : MapsTo g W W) (hper : ∀ w ∈ W, g^[p] w = w) : Equiv.Perm W where
  toFun := hgW.restrict
  invFun := (hgW.iterate (p - 1)).restrict
  left_inv w := Subtype.ext <| by
    simpa using iterate_sub_iterate hper (k := 1) NeZero.one_le w.2
  right_inv w := Subtype.ext <| by
    simpa using iterate_iterate_sub hper (k := 1) NeZero.one_le w.2

@[simp]
theorem coe_orbitPerm_apply [NeZero p] (hgW : MapsTo g W W) (hper : ∀ w ∈ W, g^[p] w = w)
    (w : W) : (orbitPerm hgW hper w : E) = g w :=
  rfl

/-! #### Prime period, no fixed points -/

theorem minimalPeriod_eq_of_free [hp : Fact p.Prime] (hper : ∀ w ∈ W, g^[p] w = w)
    (hfree : ∀ w ∈ W, g w ≠ w) {w : E} (hw : w ∈ W) : minimalPeriod g w = p := by
  rcases hp.out.eq_one_or_self_of_dvd _
      (IsPeriodicPt.minimalPeriod_dvd (show IsPeriodicPt g p w from hper w hw)) with h | h
  · exact absurd (minimalPeriod_eq_one_iff_isFixedPt.1 h) (hfree w hw)
  · exact h

/-- For `p` prime and `g` fixed-point free on `W`, the `p` points `g^[k] w`, `k < p`, are
distinct. -/
theorem iterate_injOn_Iio_of_free [Fact p.Prime] (hper : ∀ w ∈ W, g^[p] w = w)
    (hfree : ∀ w ∈ W, g w ≠ w) {w : E} (hw : w ∈ W) : InjOn (fun k => g^[k] w) (Iio p) := by
  have := iterate_injOn_Iio_minimalPeriod (f := g) (x := w)
  rwa [minimalPeriod_eq_of_free hper hfree hw] at this

theorem iterate_ne_self_of_free [hp : Fact p.Prime] (hper : ∀ w ∈ W, g^[p] w = w)
    (hfree : ∀ w ∈ W, g w ≠ w) {w : E} (hw : w ∈ W) {k : ℕ} (hk0 : 0 < k) (hkp : k < p) :
    g^[k] w ≠ w := fun h =>
  hk0.ne' (iterate_injOn_Iio_of_free hper hfree hw hkp hp.out.pos (show g^[k] w = g^[0] w from h))

end Iterate

/-! ### The orbit group and the orbit space -/

section Quot

variable {E : Type*} [TopologicalSpace E] {p : ℕ} [NeZero p] {W : Set E} {g : E → E}
variable (hgW : MapsTo g W W) (hgc : ContinuousOn g W) (hper : ∀ w ∈ W, g^[p] w = w)

/-- `g` restricted to `W`, as a homeomorphism of `W`; its inverse is `g^[p-1]`. -/
def orbitHomeo : W ≃ₜ W where
  toEquiv := orbitPerm hgW hper
  continuous_toFun := hgc.mapsToRestrict hgW
  continuous_invFun := (hgc.iterate hgW (p - 1)).mapsToRestrict (hgW.iterate (p - 1))

/-- The group `⟨g⟩ ≤ Homeo(W)`. -/
abbrev OrbitGroup : Subgroup (W ≃ₜ W) :=
  Subgroup.zpowers (orbitHomeo hgW hgc hper)

/-- The orbit space `W / ⟨g⟩`. -/
abbrev OrbitQuot : Type _ :=
  MulAction.orbitRel.Quotient (OrbitGroup hgW hgc hper) W

/-- The quotient map `π : W → W / ⟨g⟩`. -/
def orbitMk : W → OrbitQuot hgW hgc hper :=
  Quotient.mk _

variable {hgW hgc hper}

@[simp]
theorem coe_orbitHomeo_apply (w : W) : (orbitHomeo hgW hgc hper w : E) = g w :=
  rfl

theorem coe_orbitHomeo_pow_apply (k : ℕ) (w : W) :
    ((orbitHomeo hgW hgc hper ^ k) w : E) = g^[k] w := by
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ', Homeomorph.mul_apply, coe_orbitHomeo_apply, ih, iterate_succ_apply']

theorem orbitHomeo_pow_self : orbitHomeo hgW hgc hper ^ p = 1 := by
  ext w
  rw [coe_orbitHomeo_pow_apply, Homeomorph.one_apply]
  exact hper w w.2

theorem mem_orbitGroup_iff {σ : W ≃ₜ W} :
    σ ∈ OrbitGroup hgW hgc hper ↔ ∃ k < p, orbitHomeo hgW hgc hper ^ k = σ := by
  constructor
  · intro hσ
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.1 hσ
    have hp : (0 : ℤ) < p := by exact_mod_cast Nat.pos_of_neZero p
    have h0 := Int.emod_nonneg k hp.ne'
    have h1 := Int.emod_lt_of_pos k hp
    refine ⟨(k % p).toNat, by omega, ?_⟩
    rw [zpow_eq_zpow_emod' k orbitHomeo_pow_self, ← zpow_natCast, Int.toNat_of_nonneg h0]
  · rintro ⟨k, -, rfl⟩
    exact Subgroup.pow_mem _ (Subgroup.mem_zpowers _) k

instance : Finite (OrbitGroup hgW hgc hper) :=
  finite_zpowers.2 (isOfFinOrder_iff_pow_eq_one.2 ⟨p, Nat.pos_of_neZero p, orbitHomeo_pow_self⟩)

theorem orbitGroup_smul_def (σ : OrbitGroup hgW hgc hper) (w : W) :
    σ • w = (σ : W ≃ₜ W) w :=
  rfl

instance : ContinuousConstSMul (OrbitGroup hgW hgc hper) W :=
  ⟨fun σ => (σ : W ≃ₜ W).continuous⟩

instance [T2Space E] : T2Space (OrbitQuot hgW hgc hper) :=
  t2Space_quotient_of_finite

theorem continuous_orbitMk : Continuous (orbitMk hgW hgc hper) :=
  continuous_quot_mk

theorem isOpenMap_orbitMk : IsOpenMap (orbitMk hgW hgc hper) :=
  isOpenMap_quotient_mk'_mul

theorem surjective_orbitMk : Surjective (orbitMk hgW hgc hper) :=
  Quotient.mk_surjective

theorem isOpenQuotientMap_orbitMk : IsOpenQuotientMap (orbitMk hgW hgc hper) :=
  MulAction.isOpenQuotientMap_quotientMk

/-- The orbit space of an open subset of a locally compact space is locally compact. -/
theorem locallyCompactSpace_orbitQuot [LocallyCompactSpace E] (hW : IsOpen W) :
    LocallyCompactSpace (OrbitQuot hgW hgc hper) := by
  have := hW.locallyCompactSpace
  exact isOpenQuotientMap_orbitMk.locallyCompactSpace

/-- Two points have the same image in `W / ⟨g⟩` iff one is `g^[k]` of the other, `k < p`. -/
theorem orbitMk_eq_orbitMk_iff {w w' : W} :
    orbitMk hgW hgc hper w = orbitMk hgW hgc hper w' ↔ ∃ k < p, (w : E) = g^[k] w' := by
  unfold orbitMk
  rw [Quotient.eq, MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  constructor
  · rintro ⟨σ, hσ⟩
    obtain ⟨k, hk, hk'⟩ := mem_orbitGroup_iff.1 σ.2
    refine ⟨k, hk, ?_⟩
    rw [← hσ, orbitGroup_smul_def, ← hk', coe_orbitHomeo_pow_apply]
  · rintro ⟨k, hk, h⟩
    refine ⟨⟨_, mem_orbitGroup_iff.2 ⟨k, hk, rfl⟩⟩, Subtype.ext ?_⟩
    rw [orbitGroup_smul_def, coe_orbitHomeo_pow_apply, h]

theorem orbitMk_iterate (k : ℕ) (w : W) (hk : g^[k] w ∈ W) :
    orbitMk hgW hgc hper ⟨g^[k] w, hk⟩ = orbitMk hgW hgc hper w := by
  unfold orbitMk
  apply Quotient.sound
  exact MulAction.orbitRel_apply.2
    ⟨⟨_, Subgroup.pow_mem _ (Subgroup.mem_zpowers _) k⟩, Subtype.ext (coe_orbitHomeo_pow_apply k w)⟩

theorem orbitMk_apply_eq (w : W) (hw : g w ∈ W) :
    orbitMk hgW hgc hper ⟨g w, hw⟩ = orbitMk hgW hgc hper w :=
  orbitMk_iterate 1 w hw

/-- The fibre of `π` through `x` is the orbit `{g^[k] x | k < p}`. -/
theorem orbitMk_preimage_singleton (x : W) :
    orbitMk hgW hgc hper ⁻¹' {orbitMk hgW hgc hper x} =
      Subtype.val ⁻¹' ((fun k => g^[k] (x : E)) '' Iio p) := by
  ext w
  simp only [mem_preimage, mem_singleton_iff, mem_image, mem_Iio, orbitMk_eq_orbitMk_iff]
  exact ⟨fun ⟨k, hk, h⟩ => ⟨k, hk, h.symm⟩, fun ⟨k, hk, h⟩ => ⟨k, hk, h.symm⟩⟩

/-- The saturation of `S ⊆ W` is `⋃_{k<p} g^[k] S`. -/
theorem orbitMk_preimage_image {S : Set E} (hS : S ⊆ W) :
    orbitMk hgW hgc hper ⁻¹' (orbitMk hgW hgc hper '' (Subtype.val ⁻¹' S)) =
      Subtype.val ⁻¹' (⋃ k ∈ Iio p, g^[k] '' S) := by
  ext w
  simp only [mem_preimage, mem_image, mem_iUnion, mem_Iio, exists_prop]
  constructor
  · rintro ⟨w', hw'S, hw'⟩
    obtain ⟨k, hk, h⟩ := orbitMk_eq_orbitMk_iff.1 hw'.symm
    exact ⟨k, hk, w', hw'S, h.symm⟩
  · rintro ⟨k, hk, s, hs, hsw⟩
    exact ⟨⟨s, hS hs⟩, hs, (orbitMk_eq_orbitMk_iff.2 ⟨k, hk, hsw.symm⟩).symm⟩

/-- `π (g^[k] S) = π S` for `S ⊆ W`. -/
theorem image_orbitMk_image_iterate {S : Set E} (hS : S ⊆ W) (k : ℕ) :
    orbitMk hgW hgc hper '' (Subtype.val ⁻¹' (g^[k] '' S)) =
      orbitMk hgW hgc hper '' (Subtype.val ⁻¹' S) := by
  ext q
  constructor
  · rintro ⟨w, ⟨s, hs, hsw⟩, rfl⟩
    refine ⟨⟨s, hS hs⟩, hs, ?_⟩
    have hw : w = ⟨g^[k] s, hsw ▸ w.2⟩ := Subtype.ext hsw.symm
    rw [hw, orbitMk_iterate k ⟨s, hS hs⟩]
  · rintro ⟨w, hw, rfl⟩
    exact ⟨⟨g^[k] w, hgW.iterate k w.2⟩, ⟨w, hw, rfl⟩, orbitMk_iterate k w _⟩

/-- `π (⋃_{k<p} g^[k] S) = π S` for `S ⊆ W` (§2.4 T1: `π K' = ⋃_j π C_j`). -/
theorem image_orbitMk_iUnion_image_iterate {S : Set E} (hS : S ⊆ W) :
    orbitMk hgW hgc hper '' (Subtype.val ⁻¹' (⋃ k ∈ Iio p, g^[k] '' S)) =
      orbitMk hgW hgc hper '' (Subtype.val ⁻¹' S) := by
  rw [← orbitMk_preimage_image hS, image_preimage_eq _ surjective_orbitMk]

/-- `g^[k]` maps open subsets of an open `W` to open sets. -/
theorem isOpen_image_iterate (hgW : MapsTo g W W) (hgc : ContinuousOn g W)
    (hper : ∀ w ∈ W, g^[p] w = w) (hW : IsOpen W) {S : Set E} (hS : IsOpen S) (hSW : S ⊆ W)
    (k : ℕ) : IsOpen (g^[k] '' S) := by
  have : g^[k] '' S =
      Subtype.val '' ((orbitHomeo hgW hgc hper ^ k) '' (Subtype.val ⁻¹' S)) := by
    ext z
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨_, ⟨⟨s, hSW hs⟩, hs, rfl⟩, coe_orbitHomeo_pow_apply k _⟩
    · rintro ⟨_, ⟨w, hw, rfl⟩, rfl⟩
      exact ⟨w, hw, (coe_orbitHomeo_pow_apply k w).symm⟩
  rw [this]
  exact hW.isOpenMap_subtypeVal _
    ((orbitHomeo hgW hgc hper ^ k).isOpenMap _ (hS.preimage continuous_subtypeVal))

/-! #### Descending invariant maps -/

variable (hgW hgc hper) in
/-- A `g`-invariant map, continuous on `W`, descends to the orbit space. -/
def descend {Y : Type*} [TopologicalSpace Y] (A : E → Y) (hA : ContinuousOn A W)
    (hAg : ∀ w ∈ W, A (g w) = A w) : C(OrbitQuot hgW hgc hper, Y) where
  toFun := Quotient.lift (W.domRestrict A) fun a b hab => by
    obtain ⟨k, -, hk⟩ := orbitMk_eq_orbitMk_iff.1
      (Quotient.sound hab : orbitMk hgW hgc hper a = orbitMk hgW hgc hper b)
    change A a = A b
    rw [hk, apply_iterate_eq_of_invariant hgW hAg k b.2]
  continuous_toFun := hA.domRestrict.quotient_lift _

section Descend

variable {Y : Type*} [TopologicalSpace Y] {A : E → Y} {hA : ContinuousOn A W}
  {hAg : ∀ w ∈ W, A (g w) = A w}

@[simp]
theorem descend_orbitMk (w : W) :
    descend hgW hgc hper A hA hAg (orbitMk hgW hgc hper w) = A w :=
  rfl

theorem descend_comp_orbitMk :
    descend hgW hgc hper A hA hAg ∘ orbitMk hgW hgc hper = W.domRestrict A :=
  rfl

theorem preimage_descend (S : Set Y) :
    descend hgW hgc hper A hA hAg ⁻¹' S = orbitMk hgW hgc hper '' (W.domRestrict A ⁻¹' S) := by
  ext q
  obtain ⟨w, rfl⟩ := surjective_orbitMk q
  constructor
  · intro h
    exact ⟨w, h, rfl⟩
  · rintro ⟨w', hw', hw'w⟩
    rw [mem_preimage, ← hw'w, descend_orbitMk]
    exact hw'

end Descend

/-! #### Free actions (`p` prime) -/

section Free

variable [hp : Fact p.Prime]

variable (hgW hgc hper) in
/-- For `p` prime and `g` fixed-point free on `W`, `⟨g⟩` acts freely on `W`. -/
theorem isCancelSMul_of_free (hfree : ∀ w ∈ W, g w ≠ w) :
    IsCancelSMul (OrbitGroup hgW hgc hper) W := by
  rw [isCancelSMul_iff_stabilizer_eq_bot]
  intro w
  rw [Subgroup.eq_bot_iff_forall]
  intro σ hσ
  obtain ⟨k, hk, hσk⟩ := mem_orbitGroup_iff.1 σ.2
  rw [MulAction.mem_stabilizer_iff, orbitGroup_smul_def] at hσ
  have h1 : g^[k] (w : E) = g^[0] w := by
    rw [← coe_orbitHomeo_pow_apply (hgW := hgW) (hgc := hgc) (hper := hper), hσk]
    exact congrArg Subtype.val hσ
  obtain rfl : k = 0 := iterate_injOn_Iio_of_free hper hfree w.2 hk hp.out.pos h1
  exact Subtype.ext (by rw [← hσk, pow_zero]; rfl)

/-- For a free action on an open `W ⊆ E` (`E` locally compact Hausdorff), `π` is a local
homeomorphism. -/
theorem isLocalHomeomorph_orbitMk [T2Space E] [LocallyCompactSpace E] (hW : IsOpen W)
    (hfree : ∀ w ∈ W, g w ≠ w) : IsLocalHomeomorph (orbitMk hgW hgc hper) := by
  have := hW.locallyCompactSpace
  have := isCancelSMul_of_free hgW hgc hper hfree
  have : ProperlyDiscontinuousSMul (OrbitGroup hgW hgc hper) W :=
    Finite.to_properlyDiscontinuousSMul
  exact isLocalHomeomorph_quotientMk_of_properlyDiscontinuousSMul

end Free

end Quot

/-! ### Slices and charts of the orbit space -/

section Slice

variable {E : Type*} [MetricSpace E] {p : ℕ} {W : Set E} {g : E → E}

/-- **Slices.** For `p` prime and `g` fixed-point free on the open set `W`, every `x ∈ W` has a
ball `B(x,δ)`, with `B̄(x,δ) ⊆ W`, whose translates `g^[k] B(x,δ)`, `k < p`, are pairwise
disjoint. -/
theorem exists_slice [Fact p.Prime] (hW : IsOpen W) (hgW : MapsTo g W W)
    (hgc : ContinuousOn g W) (hper : ∀ w ∈ W, g^[p] w = w) (hfree : ∀ w ∈ W, g w ≠ w) {x : E}
    (hx : x ∈ W) :
    ∃ δ > 0, closedBall x δ ⊆ W ∧
      ∀ k < p, ∀ j < p, k ≠ j → Disjoint (g^[k] '' ball x δ) (g^[j] '' ball x δ) := by
  have hcont : ∀ k, ContinuousAt g^[k] x := fun k =>
    (hgc.iterate hgW k).continuousAt (hW.mem_nhds hx)
  have hev : ∀ᶠ w in 𝓝 x, w ∈ W ∧ ∀ k ∈ Iio p, ∀ j ∈ Iio p, k ≠ j →
      dist (g^[k] w) (g^[k] x) < dist (g^[k] x) (g^[j] x) / 2 ∧
      dist (g^[j] w) (g^[j] x) < dist (g^[k] x) (g^[j] x) / 2 := by
    refine Filter.Eventually.and (hW.mem_nhds hx) ?_
    rw [(finite_Iio p).eventually_all]
    intro k hk
    rw [(finite_Iio p).eventually_all]
    intro j hj
    by_cases hkj : k = j
    · exact Eventually.of_forall fun _ h => absurd hkj h
    · have hpos : 0 < dist (g^[k] x) (g^[j] x) / 2 :=
        half_pos (dist_pos.2 fun h => hkj (iterate_injOn_Iio_of_free hper hfree hx hk hj h))
      filter_upwards [Metric.tendsto_nhds.1 (hcont k) _ hpos,
        Metric.tendsto_nhds.1 (hcont j) _ hpos] with w h1 h2 _
      exact ⟨h1, h2⟩
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff_ball.1 hev
  refine ⟨ε / 2, half_pos hε, fun z hz => (hball z (closedBall_subset_ball (half_lt_self hε) hz)).1,
    ?_⟩
  intro k hk j hj hkj
  rw [Set.disjoint_left]
  rintro _ ⟨w, hw, rfl⟩ ⟨w', hw', hw'w⟩
  have h1 := ((hball w (ball_subset_ball (half_le_self hε.le) hw)).2 k hk j hj hkj).1
  have h2 := ((hball w' (ball_subset_ball (half_le_self hε.le) hw')).2 k hk j hj hkj).2
  have key : dist (g^[k] x) (g^[j] x) ≤ dist (g^[k] w) (g^[k] x) + dist (g^[j] w') (g^[j] x) := by
    rw [hw'w, dist_comm (g^[k] w)]
    exact dist_triangle _ _ _
  linarith

/-- In a slice, the translate `g^[k] B(x,δ)` meets the orbit of `x` only in `g^[k] x`. -/
theorem image_iterate_ball_inter_orbit {x : E} {δ : ℝ} (hδ : 0 < δ)
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j → Disjoint (g^[k] '' ball x δ) (g^[j] '' ball x δ))
    {k : ℕ} (hk : k < p) :
    g^[k] '' ball x δ ∩ (fun j => g^[j] x) '' Iio p = {g^[k] x} := by
  ext z
  constructor
  · rintro ⟨hz, j, hj, rfl⟩
    by_cases hjk : j = k
    · subst hjk
      rfl
    · exact absurd (hdisj k hk j hj (Ne.symm hjk))
        (Set.not_disjoint_iff.2 ⟨_, hz, x, mem_ball_self hδ, rfl⟩)
  · rintro rfl
    exact ⟨⟨x, mem_ball_self hδ, rfl⟩, k, hk, rfl⟩

variable [NeZero p] {hgW : MapsTo g W W} {hgc : ContinuousOn g W} {hper : ∀ w ∈ W, g^[p] w = w}

/-- `π` is injective on a slice ball. -/
theorem orbitMk_injOn_ball {x : E} {δ : ℝ}
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j → Disjoint (g^[k] '' ball x δ) (g^[j] '' ball x δ)) :
    InjOn (orbitMk hgW hgc hper) (Subtype.val ⁻¹' ball x δ) := by
  intro w hw w' hw' h
  obtain ⟨k, hk, hkw⟩ := orbitMk_eq_orbitMk_iff.1 h
  rcases Nat.eq_zero_or_pos k with rfl | hk0
  · exact Subtype.ext hkw
  · exact absurd (hdisj k hk 0 (Nat.pos_of_neZero p) hk0.ne')
      (Set.not_disjoint_iff.2 ⟨w, ⟨w', hw', hkw.symm⟩, ⟨w, hw, rfl⟩⟩)

open scoped Classical in
variable (hgW hgc hper) in
/-- The chart map of `sliceChart`: `[w] ↦ w` for `w` in the ball `B(x,δ)`
(junk value `x` elsewhere). -/
noncomputable def sliceChartFun (x : E) (δ : ℝ) (q : OrbitQuot hgW hgc hper) : E :=
  if h : ∃ w : W, (w : E) ∈ ball x δ ∧ orbitMk hgW hgc hper w = q then (h.choose : E) else x

theorem sliceChartFun_orbitMk {x : E} {δ : ℝ}
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j → Disjoint (g^[k] '' ball x δ) (g^[j] '' ball x δ))
    {w : W} (hw : (w : E) ∈ ball x δ) :
    sliceChartFun hgW hgc hper x δ (orbitMk hgW hgc hper w) = w := by
  have h : ∃ w' : W, (w' : E) ∈ ball x δ ∧ orbitMk hgW hgc hper w' = orbitMk hgW hgc hper w :=
    ⟨w, hw, rfl⟩
  rw [sliceChartFun, dite_eq_left h]
  exact congrArg Subtype.val (orbitMk_injOn_ball hdisj h.choose_spec.1 hw h.choose_spec.2)

open scoped Classical in
variable (hgW hgc hper) in
/-- **Slice chart.** For a slice ball `B(x,δ)` (as produced by `exists_slice`), the orbit space
`W / ⟨g⟩` has the chart `π(B(x,δ)) → B(x,δ)`, inverse to `π|B(x,δ)`. Its target is `B(x,δ)`,
its source is `π(B(x,δ))`, and its inverse is `z ↦ π z` on `W`. -/
noncomputable def sliceChart {x : E} {δ : ℝ} (hδ : 0 < δ) (hcb : closedBall x δ ⊆ W)
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j → Disjoint (g^[k] '' ball x δ) (g^[j] '' ball x δ)) :
    OpenPartialHomeomorph (OrbitQuot hgW hgc hper) E where
  toFun := sliceChartFun hgW hgc hper x δ
  invFun z := if h : z ∈ W then orbitMk hgW hgc hper ⟨z, h⟩
    else orbitMk hgW hgc hper ⟨x, hcb (mem_closedBall_self hδ.le)⟩
  source := orbitMk hgW hgc hper '' (Subtype.val ⁻¹' ball x δ)
  target := ball x δ
  map_source' := by
    rintro _ ⟨w, hw, rfl⟩
    rw [sliceChartFun_orbitMk hdisj hw]
    exact hw
  map_target' z hz := by
    have hzW : z ∈ W := hcb (ball_subset_closedBall hz)
    simp only [dite_eq_left hzW]
    exact ⟨⟨z, hzW⟩, hz, rfl⟩
  left_inv' := by
    rintro _ ⟨w, hw, rfl⟩
    simp only [sliceChartFun_orbitMk hdisj hw, dite_eq_left w.2]
  right_inv' z hz := by
    have hzW : z ∈ W := hcb (ball_subset_closedBall hz)
    simp only [dite_eq_left hzW]
    exact sliceChartFun_orbitMk (w := ⟨z, hzW⟩) hdisj hz
  open_source := isOpenMap_orbitMk _ (isOpen_ball.preimage continuous_subtypeVal)
  open_target := isOpen_ball
  continuousOn_toFun := by
    rw [_root_.continuousOn_iff']
    intro t ht
    refine ⟨orbitMk hgW hgc hper '' (Subtype.val ⁻¹' (t ∩ ball x δ)),
      isOpenMap_orbitMk _ ((ht.inter isOpen_ball).preimage continuous_subtypeVal), ?_⟩
    ext q
    constructor
    · rintro ⟨hq, w, hw, rfl⟩
      rw [mem_preimage, sliceChartFun_orbitMk hdisj hw] at hq
      exact ⟨⟨w, ⟨hq, hw⟩, rfl⟩, w, hw, rfl⟩
    · rintro ⟨⟨w, ⟨hwt, hw⟩, rfl⟩, -⟩
      refine ⟨?_, w, hw, rfl⟩
      rw [mem_preimage, sliceChartFun_orbitMk hdisj hw]
      exact hwt
  continuousOn_invFun := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : (ball x δ).domRestrict (fun z => if h : z ∈ W then orbitMk hgW hgc hper ⟨z, h⟩
        else orbitMk hgW hgc hper ⟨x, hcb (mem_closedBall_self hδ.le)⟩) =
        fun z : ball x δ => orbitMk hgW hgc hper ⟨z, hcb (ball_subset_closedBall z.2)⟩ :=
      funext fun z => dite_eq_left _
    rw [this]
    exact continuous_orbitMk.comp (continuous_subtypeVal.subtype_mk _)

section SliceChart

variable {x : E} {δ : ℝ} {hδ : 0 < δ} {hcb : closedBall x δ ⊆ W}
  {hdisj : ∀ k < p, ∀ j < p, k ≠ j → Disjoint (g^[k] '' ball x δ) (g^[j] '' ball x δ)}

@[simp]
theorem sliceChart_source :
    (sliceChart hgW hgc hper hδ hcb hdisj).source =
      orbitMk hgW hgc hper '' (Subtype.val ⁻¹' ball x δ) :=
  rfl

@[simp]
theorem sliceChart_target : (sliceChart hgW hgc hper hδ hcb hdisj).target = ball x δ :=
  rfl

open scoped Classical in
theorem sliceChart_symm_apply {z : E} (hz : z ∈ W) :
    (sliceChart hgW hgc hper hδ hcb hdisj).symm z = orbitMk hgW hgc hper ⟨z, hz⟩ :=
  dite_eq_left hz

theorem sliceChart_apply_orbitMk {w : W} (hw : (w : E) ∈ ball x δ) :
    sliceChart hgW hgc hper hδ hcb hdisj (orbitMk hgW hgc hper w) = w :=
  sliceChartFun_orbitMk hdisj hw

/-- The pieces `e.symm '' C` of the transfer argument (§5, step 2) are `π`-images. -/
theorem sliceChart_symm_image {S : Set E} (hS : S ⊆ ball x δ) :
    (sliceChart hgW hgc hper hδ hcb hdisj).symm '' S =
      orbitMk hgW hgc hper '' (Subtype.val ⁻¹' S) := by
  have hSW : S ⊆ W := hS.trans (ball_subset_closedBall.trans hcb)
  ext q
  constructor
  · rintro ⟨z, hz, rfl⟩
    exact ⟨⟨z, hSW hz⟩, hz, (sliceChart_symm_apply (hSW hz)).symm⟩
  · rintro ⟨w, hw, rfl⟩
    exact ⟨w, hw, sliceChart_symm_apply w.2⟩

end SliceChart

end Slice

/-! ### Invariant subsets (used in §2.5 and §2.6) -/

section Invariant

variable {E : Type*} {q : ℕ} {V : Set E} {g : E → E}

/-- The points of `V` whose first `q` iterates lie in `S` form a `g`-invariant set. -/
theorem mapsTo_setOf_iterate_mem (hgV : MapsTo g V V) (hper : ∀ z ∈ V, g^[q] z = z)
    (hq : 0 < q) (S : Set E) :
    MapsTo g {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ S} {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ S} := by
  rintro z ⟨hzV, hzS⟩
  refine ⟨hgV hzV, fun k hk => ?_⟩
  rw [← iterate_succ_apply]
  rcases Nat.lt_or_ge (k + 1) q with h | h
  · exact hzS _ h
  · rw [show k.succ = q by omega, hper z hzV]
    exact hzS 0 hq

/-- `⋃_{k<q} g^[k] S` is `g`-invariant for `S ⊆ V`. -/
theorem mapsTo_iUnion_image_iterate (hper : ∀ z ∈ V, g^[q] z = z) {S : Set E} (hS : S ⊆ V) :
    MapsTo g (⋃ k ∈ Iio q, g^[k] '' S) (⋃ k ∈ Iio q, g^[k] '' S) := by
  intro z hz
  simp only [mem_iUnion, mem_Iio, mem_image, exists_prop] at hz ⊢
  obtain ⟨k, hk, s, hs, rfl⟩ := hz
  rcases Nat.lt_or_ge (k + 1) q with h | h
  · exact ⟨k + 1, h, s, hs, iterate_succ_apply' g k s⟩
  · refine ⟨0, by omega, s, hs, ?_⟩
    rw [← iterate_succ_apply' g k s, show k.succ = q by omega, hper s (hS hs)]
    rfl

/-- Removing the fixed points of an injective `g` leaves a `g`-invariant set. -/
theorem mapsTo_diff_fixedPoints (hgV : MapsTo g V V) (hinj : InjOn g V) :
    MapsTo g (V \ {z | g z = z}) (V \ {z | g z = z}) := by
  rintro z ⟨hzV, hz⟩
  exact ⟨hgV hzV, fun h => hz (hinj (hgV hzV) hzV h)⟩

variable [TopologicalSpace E]

theorem isOpen_setOf_iterate_mem (hV : IsOpen V) (hgV : MapsTo g V V) (hgc : ContinuousOn g V)
    {S : Set E} (hS : IsOpen S) (q : ℕ) :
    IsOpen {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ S} := by
  have : {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ S} = V ∩ ⋂ k ∈ Iio q, (V ∩ g^[k] ⁻¹' S) := by
    ext z
    simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_Iio, mem_preimage]
    exact ⟨fun h => ⟨h.1, fun k hk => ⟨h.1, h.2 k hk⟩⟩, fun h => ⟨h.1, fun k hk => (h.2 k hk).2⟩⟩
  rw [this]
  exact hV.inter ((finite_Iio q).isOpen_biInter fun k _ =>
    (hgc.iterate hgV k).isOpen_inter_preimage hV hS)

theorem isOpen_diff_fixedPoints [T2Space E] (hV : IsOpen V) (hgc : ContinuousOn g V) :
    IsOpen (V \ {z | g z = z}) := by
  have : V \ {z | g z = z} = V ∩ (fun z => (g z, z)) ⁻¹' (diagonal E)ᶜ := by
    ext z
    simp [mem_diagonal_iff]
  rw [this]
  exact (hgc.prodMk continuousOn_id).isOpen_inter_preimage hV isClosed_diagonal.isOpen_compl

end Invariant

end HSFormal.Newman

end

end _Consolidated_001

-- Source: HSFormal.Newman.RelHom
section _Consolidated_002

@[expose] public section

/-!
# N1. Local relative homology `H_i(X | L)` (Newman blueprint, module N1)

Thin wrapper API around TauCeti's relative singular homology, hiding `TopPair`, triples and
excision data behind three notions:

* `relH R X L i = H_i(X, X ∖ L; R)`, an object of `ModuleCat R` (`X : TopCat.{0}`, `L : Set X`);
* `push R f h i : H_i(X | L) ⟶ H_i(Y | L')` for `f : X ⟶ Y` with `f⁻¹ L' ⊆ L`;
* `res R h i = push R (𝟙 X) _ i : H_i(X | L) ⟶ H_i(X | L')` for `L' ⊆ L`.

Main results:
* functoriality: `push_id`, `push_comp`, `push_comp'`, `push_push_apply`, `res_res_apply`,
  `push_res_apply` (naturality of restriction), `push_congr`;
* `isZero_relH_empty : IsZero (relH R X ∅ i)` and `push_eq_zero_of_forall_notMem`;
* **excision** `isIso_push_of_isEmbedding` (for any embedding `f`, `L = f⁻¹ L'` and
  `closure L' ⊆ interior (range f)`), `isIso_push_of_isOpenEmbedding`, and `isIso_pushIncl`
  for the inclusion `pushIncl R O L i : H_i(O | O ∩ L) ⟶ H_i(X | L)` of an open `O ⊇ L`;
* homeomorphism invariance `relHIsoOfHomeomorph`, `isIso_push_of_homeomorph`;
* homotopy invariance `push_eq_of_homotopy`;
* the long exact sequence of the triple `(X, X ∖ L', X ∖ L)`, `L' ⊆ L`, in elementwise form:
  `exists_push_incl_eq_of_res_eq_zero` (exactness at `H_i(X | L)`) and `push_incl_injective`
  (injectivity of `H_i(X ∖ L' | L) ⟶ H_i(X | L)` when `H_{i+1}(X | L') = 0`).

## Deviations from the blueprint

* Coefficients are an arbitrary commutative ring `R : Type` (`coef R = ModuleCat.of R R`) instead
  of `ZMod p`; the application takes `R = ZMod p`. Nothing here needs a field.
* Excision is stated for an arbitrary embedding (`isIso_push_of_isEmbedding`), via TauCeti's
  `TopPair.isIso_singularHomologyMap_of_open_cover`; this removes all "subtype of subtype"
  plumbing: GL (N2) excises along `X ∖ L₁ ⟶ X ∖ (L₁ ∩ L₂)` directly.
* The triple wrappers use the triple `TopTriple.of (X ∖ L ⟶ X ∖ L') (X ∖ L' ⟶ X)`; its outer
  and total pairs are *definitionally* the pairs of `relH R X L'` and `relH R X L` (so `res` is
  definitionally the triple map `totalToOuter`), and only the inner pair needs the explicit pair
  isomorphism `complInnerHom`.
* Practical note: proofs mixing `ConcreteCategory.hom` and membership in preimages are fragile
  under `rw` (motives fail to typecheck at `implicit` transparency); use the `*_apply` lemmas in
  term mode (`.trans`) with explicit arguments, as in `HSFormal.Newman.eq_zero_of_res_eq_zero`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology

namespace HSFormal.Newman

variable (R : Type) [CommRing R]

/-- The coefficient object `R` of `ModuleCat R`. -/
abbrev coef : ModuleCat.{0} R := ModuleCat.of R R

/-- `relH R X L i = H_i(X, X ∖ L; R)`. -/
noncomputable abbrev relH (X : TopCat.{0}) (L : Set X) (i : ℕ) : ModuleCat.{0} R :=
  (TopPair.ofSubset (X := X) Lᶜ).singularHomology (coef R) i

lemma mapsTo_compl_of {X Y : TopCat.{0}} (f : X ⟶ Y) {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) : Set.MapsTo f Lᶜ L'ᶜ :=
  fun x hx hfx => hx (h x hfx)

/-- The map `H_i(X | L) ⟶ H_i(Y | L')` induced by `f` when `f⁻¹ L' ⊆ L`. -/
noncomputable def push {X Y : TopCat.{0}} (f : X ⟶ Y) {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) (i : ℕ) : relH R X L i ⟶ relH R Y L' i :=
  TopPair.singularHomologyMap (TopPair.ofSubsetMap f (mapsTo_compl_of f h)) (coef R) i

/-- Restriction `H_i(X | L) ⟶ H_i(X | L')` for `L' ⊆ L`. -/
noncomputable abbrev res {X : TopCat.{0}} {L L' : Set X} (h : L' ⊆ L) (i : ℕ) :
    relH R X L i ⟶ relH R X L' i :=
  push R (𝟙 X) (fun _ hx => h hx) i

section Functoriality

variable {R} {X Y Z : TopCat.{0}}

/-- `push` only depends on the underlying function of `f`. -/
lemma push_congr {f g : X ⟶ Y} (hfg : f = g) {L : Set X} {L' : Set Y}
    (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ x, g x ∈ L' → x ∈ L) (i : ℕ) :
    push R f hf i = push R g hg i := by
  subst hfg; rfl

@[simp]
lemma push_id {L : Set X} (h : ∀ x, (𝟙 X : X ⟶ X) x ∈ L → x ∈ L) (i : ℕ) :
    push R (𝟙 X) h i = 𝟙 _ := by
  unfold push
  rw [TopPair.ofSubsetMap_id]
  exact TopPair.singularHomologyMap_id _ _ _

lemma push_comp (f : X ⟶ Y) (g : Y ⟶ Z) {L : Set X} {L' : Set Y} {L'' : Set Z}
    (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ y, g y ∈ L'' → y ∈ L')
    (hfg : ∀ x, (f ≫ g) x ∈ L'' → x ∈ L) (i : ℕ) :
    push R f hf i ≫ push R g hg i = push R (f ≫ g) hfg i := by
  unfold push
  rw [TopPair.ofSubsetMap_comp f g (mapsTo_compl_of f hf) (mapsTo_compl_of g hg)]
  exact (TopPair.singularHomologyMap_comp _ _ _ _).symm

/-- Composition of `push`es, for any factorisation `k = f ≫ g`. -/
lemma push_comp' (f : X ⟶ Y) (g : Y ⟶ Z) (k : X ⟶ Z) (hk : f ≫ g = k) {L : Set X} {L' : Set Y}
    {L'' : Set Z} (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ y, g y ∈ L'' → y ∈ L')
    (hk' : ∀ x, k x ∈ L'' → x ∈ L) (i : ℕ) :
    push R f hf i ≫ push R g hg i = push R k hk' i := by
  subst hk; exact push_comp f g hf hg hk' i

lemma push_push_apply (f : X ⟶ Y) (g : Y ⟶ Z) (k : X ⟶ Z) (hk : f ≫ g = k) {L : Set X}
    {L' : Set Y} {L'' : Set Z} (hf : ∀ x, f x ∈ L' → x ∈ L) (hg : ∀ y, g y ∈ L'' → y ∈ L')
    (hk' : ∀ x, k x ∈ L'' → x ∈ L) (i : ℕ) (a : relH R X L i) :
    push R g hg i (push R f hf i a) = push R k hk' i a := by
  rw [← push_comp' f g k hk hf hg hk' i]; rfl

@[simp]
lemma res_self {L : Set X} (i : ℕ) : res R (subset_refl L) i = 𝟙 _ := push_id _ i

lemma res_res {L L' L'' : Set X} (h : L' ⊆ L) (h' : L'' ⊆ L') (i : ℕ) :
    res R h i ≫ res R h' i = res R (h'.trans h) i :=
  push_comp' _ _ _ (Category.id_comp _) _ _ _ i

lemma res_res_apply {L L' L'' : Set X} (h : L' ⊆ L) (h' : L'' ⊆ L') (i : ℕ) (a : relH R X L i) :
    res R h' i (res R h i a) = res R (h'.trans h) i a := by
  rw [← res_res h h' i]; rfl

/-- Naturality of restriction: `res ∘ push = push ∘ res`. -/
lemma push_res_apply (f : X ⟶ Y) {L₁ L₂ : Set X} {L₁' L₂' : Set Y} (h : L₂ ⊆ L₁)
    (h' : L₂' ⊆ L₁') (hf₁ : ∀ x, f x ∈ L₁' → x ∈ L₁) (hf₂ : ∀ x, f x ∈ L₂' → x ∈ L₂) (i : ℕ)
    (a : relH R X L₁ i) :
    res R h' i (push R f hf₁ i a) = push R f hf₂ i (res R h i a) := by
  rw [push_push_apply f (𝟙 Y) f (Category.comp_id f) hf₁ _ (fun x hx => h (hf₂ x hx)),
    push_push_apply (𝟙 X) f f (Category.id_comp f) _ hf₂ (fun x hx => h (hf₂ x hx))]

end Functoriality

section Zero

variable {R} {X Y : TopCat.{0}}

/-- `H_i(X | ∅) = H_i(X, X) = 0`. -/
lemma isZero_relH_empty (X : TopCat.{0}) (i : ℕ) : IsZero (relH R X ∅ i) := by
  let P := TopPair.ofSubset (X := X) (∅ : Set X)ᶜ
  have hP : IsIso P.map := TopCat.isIso_of_bijective_of_isOpenMap _
    ⟨Subtype.val_injective, fun x => ⟨⟨x, Set.notMem_empty x⟩, rfl⟩⟩
    (show IsOpenMap (Subtype.val : ((∅ : Set X)ᶜ : Set X) → X) from
      isClosed_empty.isOpen_compl.isOpenMap_subtypeVal)
  have h1 : IsIso (TopCat.toSSet.map P.map) := Functor.map_isIso _ _
  have h1' : IsIso (TopPair.toSSetPair.obj P).hom := h1
  have h2 : IsIso (SSet.chainComplexMap (TopPair.toSSetPair.obj P).hom (coef R)) :=
    Functor.map_isIso _ _
  have hK := CokernelCofork.IsColimit.isZero_of_epi
    (P.isColimitCokernelCoforkSingularChainComplex (coef R))
  exact (HomologicalComplex.homologyFunctor _ _ i).map_isZero hK

/-- A map of pairs `(X, X ∖ L) ⟶ (Y, Y ∖ L')` whose image misses `L'` induces `0`: it factors
through `H_i(X | ∅) = 0`. -/
lemma push_eq_zero_of_forall_notMem {f : X ⟶ Y} {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) (hf : ∀ x, f x ∉ L') (i : ℕ) : push R f h i = 0 := by
  rw [← push_comp' (𝟙 X) f f (Category.id_comp f) (L' := (∅ : Set X)) (fun _ hx => hx.elim)
    (fun x hx => (hf x hx).elim) h i]
  rw [(isZero_relH_empty (R := R) X i).eq_of_tgt
    (push R (𝟙 X) (L := L) (L' := ∅) (fun _ hx => hx.elim) i) 0, zero_comp]

end Zero

section Excision

variable {R} {X Y : TopCat.{0}}

/-- **Excision** for `push`. Let `f : X ⟶ Y` be an embedding, `L = f⁻¹ L'`, and suppose the
closure of `L'` lies in the interior of the range of `f`. Then `push f` is an isomorphism
`H_i(X | L) ≅ H_i(Y | L')`. -/
theorem isIso_push_of_isEmbedding {f : X ⟶ Y} (hf : IsEmbedding f) {L : Set X} {L' : Set Y}
    (h : ∀ x, f x ∈ L' → x ∈ L) (h' : ∀ x ∈ L, f x ∈ L')
    (hcl : closure L' ⊆ interior (Set.range f)) (i : ℕ) : IsIso (push R f h i) := by
  refine TopPair.isIso_singularHomologyMap_of_open_cover (coef R)
    (TopPair.ofSubsetMap f (mapsTo_compl_of f h)) hf ?_
    (fun b : Bool => bif b then interior (Set.range f) else (closure L')ᶜ)
    (fun b => by cases b <;> [exact isClosed_closure.isOpen_compl; exact isOpen_interior]) ?_ ?_ i
  · rintro x ⟨⟨y, hy⟩, hxy⟩
    refine ⟨⟨x, fun hx => hy ?_⟩, rfl⟩
    have : y = f x := hxy
    exact this ▸ h' x hx
  · ext y
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    by_cases hy : y ∈ closure L'
    · exact ⟨true, hcl hy⟩
    · exact ⟨false, hy⟩
  · intro b
    cases b
    · left
      rintro y hy
      exact ⟨⟨y, fun hy' => hy (subset_closure hy')⟩, rfl⟩
    · right
      exact interior_subset

/-- **Excision** for an open embedding and a closed `L'` inside its range. -/
theorem isIso_push_of_isOpenEmbedding {f : X ⟶ Y} (hf : IsOpenEmbedding f) {L : Set X}
    {L' : Set Y} (h : ∀ x, f x ∈ L' → x ∈ L) (h' : ∀ x ∈ L, f x ∈ L') (hL' : IsClosed L')
    (hsub : L' ⊆ Set.range f) (i : ℕ) : IsIso (push R f h i) :=
  isIso_push_of_isEmbedding hf.isEmbedding h h'
    (by rw [hL'.closure_eq, hf.isOpen_range.interior_eq]; exact hsub) i

/-- The inclusion of an open subspace, as a morphism of `TopCat`. -/
abbrev incl {X : TopCat.{0}} (O : Set X) : TopCat.of O ⟶ X :=
  TopCat.ofHom ⟨Subtype.val, continuous_subtypeVal⟩

lemma isOpenEmbedding_incl {O : Set X} (hO : IsOpen O) : IsOpenEmbedding (incl O) :=
  hO.isOpenEmbedding_subtypeVal

variable (R) in
/-- The map `H_i(O | O ∩ L) ⟶ H_i(X | L)` induced by the inclusion of a subspace `O`. -/
noncomputable abbrev pushIncl (O L : Set X) (i : ℕ) :
    relH R (TopCat.of O) (Subtype.val ⁻¹' L) i ⟶ relH R X L i :=
  push R (incl O) (L := Subtype.val ⁻¹' L) (L' := L)
    (fun _ hx => (hx : _ ∈ Subtype.val ⁻¹' L)) i

/-- **Excision** for an open subset `O ⊇ L` with `L` closed: `H_i(O | L) ≅ H_i(X | L)`. -/
theorem isIso_pushIncl {O : Set X} (hO : IsOpen O) {L : Set X} (hL : IsClosed L)
    (hLO : L ⊆ O) (i : ℕ) : IsIso (pushIncl R O L i) :=
  isIso_push_of_isOpenEmbedding (isOpenEmbedding_incl hO) _ (fun _ h => h) hL
    (fun x hx => ⟨⟨x, hLO hx⟩, rfl⟩) i

end Excision

section Homeomorph

variable {R} {X Y : TopCat.{0}}

/-- A homeomorphism `e` with `e⁻¹ L' = L` induces `H_i(X | L) ≅ H_i(Y | L')`. -/
noncomputable def relHIsoOfHomeomorph (e : X ≃ₜ Y) {L : Set X} {L' : Set Y}
    (hL : ∀ x, e x ∈ L' ↔ x ∈ L) (i : ℕ) : relH R X L i ≅ relH R Y L' i where
  hom := push R (TopCat.ofHom ⟨e, e.continuous⟩) (fun x hx => (hL x).1 hx) i
  inv := push R (TopCat.ofHom ⟨e.symm, e.symm.continuous⟩)
    (fun y hy => by simpa using (hL (e.symm y)).2 hy) i
  hom_inv_id := by
    rw [push_comp' _ _ (𝟙 X) (by ext x; simp) _ _ (fun _ hx => hx)]; exact push_id _ i
  inv_hom_id := by
    rw [push_comp' _ _ (𝟙 Y) (by ext x; simp) _ _ (fun _ hx => hx)]; exact push_id _ i

lemma relHIsoOfHomeomorph_hom (e : X ≃ₜ Y) {L : Set X} {L' : Set Y}
    (hL : ∀ x, e x ∈ L' ↔ x ∈ L) (i : ℕ) :
    (relHIsoOfHomeomorph (R := R) e hL i).hom =
      push R (TopCat.ofHom ⟨e, e.continuous⟩) (fun x hx => (hL x).1 hx) i := rfl

/-- `push` along a homeomorphism with `e⁻¹ L' = L` is an isomorphism. -/
lemma isIso_push_of_homeomorph {f : X ⟶ Y} (e : X ≃ₜ Y) (hfe : ∀ x, f x = e x) {L : Set X}
    {L' : Set Y} (h : ∀ x, f x ∈ L' → x ∈ L) (h' : ∀ x ∈ L, f x ∈ L') (i : ℕ) :
    IsIso (push R f h i) := by
  have hf : f = TopCat.ofHom ⟨e, e.continuous⟩ := by ext x; exact hfe x
  have hL : ∀ x, e x ∈ L' ↔ x ∈ L := fun x => by
    rw [← hfe]; exact ⟨h x, h' x⟩
  rw [push_congr hf h (fun x hx => (hL x).1 hx)]
  exact (relHIsoOfHomeomorph e hL i).isIso_hom

end Homeomorph

section Homotopy

variable {R} {X Y : TopCat.{0}}

/-- **Homotopy invariance** for `push`: maps joined by a homotopy `F` with `F_t⁻¹ L' ⊆ L` for
all `t` induce the same map `H_i(X | L) ⟶ H_i(Y | L')`. -/
theorem push_eq_of_homotopy {f g : X ⟶ Y} (F : f.hom.Homotopy g.hom) {L : Set X} {L' : Set Y}
    (hF : ∀ t x, F (t, x) ∈ L' → x ∈ L) (hf : ∀ x, f x ∈ L' → x ∈ L)
    (hg : ∀ x, g x ∈ L' → x ∈ L) (i : ℕ) : push R f hf i = push R g hg i :=
  TopPair.Homotopy.congr_singularHomologyMap
    (TopPair.ofSubsetHomotopy (B := Lᶜ) (B' := L'ᶜ) F fun t x hx hFx => hx (hF t x hFx))
    (coef R) i

end Homotopy

section Triple

/-! ### The long exact sequence of the triple `(X, X ∖ L', X ∖ L)`, for `L' ⊆ L`

Its outer and total pairs are, definitionally, the pairs of `relH R X L'` and `relH R X L`; its
inner pair `(X ∖ L', X ∖ L)` is identified with the pair of `relH R (X ∖ L') (X ∖ L' ∩ L)` by the
pair isomorphism `complInnerHom`. -/

variable {R : Type} [CommRing R] {X : TopCat.{0}}

noncomputable abbrev complTriple {L L' : Set X} (h : L' ⊆ L) : TauCeti.TopTriple.{0} :=
  TauCeti.TopTriple.of (B := TopCat.of ↥Lᶜ) (A := TopCat.of ↥L'ᶜ) (X := X)
    (TopCat.ofHom (ContinuousMap.inclusion (Set.compl_subset_compl.2 h))) (incl L'ᶜ)
    (IsEmbedding.inclusion (Set.compl_subset_compl.2 h)) IsEmbedding.subtypeVal

/-- The pair map `(X ∖ L', (X ∖ L') ∖ L) ⟶ (X ∖ L', X ∖ L)` -/
noncomputable def complInnerHom {L L' : Set X} (h : L' ⊆ L) :
    TopPair.ofSubset (X := TopCat.of ↥L'ᶜ) (Subtype.val ⁻¹' L)ᶜ ⟶
      TauCeti.TopTriple.innerPair.obj (complTriple h) :=
  TopPair.ofHom (𝟙 _) (TopCat.ofHom ⟨fun y => ⟨y.1.1, y.2⟩, by fun_prop⟩) (by ext; rfl)

instance isIso_complInnerHom {L L' : Set X} (h : L' ⊆ L) : IsIso (complInnerHom h) := by
  have : IsIso (TopPair.Hom.fst (complInnerHom h)) := inferInstanceAs (IsIso (𝟙 _))
  refine TopPair.isIso_of_isIso_fst_of_surjective_snd _ ?_
  rintro ⟨y, hy⟩
  exact ⟨⟨⟨y, fun hy' => hy (h hy')⟩, hy⟩, rfl⟩

lemma complInnerHom_comp_innerToTotal {L L' : Set X} (h : L' ⊆ L) :
    complInnerHom h ≫ TauCeti.TopTriple.innerToTotal.app (complTriple h) =
      TopPair.ofSubsetMap (incl L'ᶜ) (mapsTo_compl_of (incl L'ᶜ) (L := Subtype.val ⁻¹' L)
        (L' := L) fun _ hx => (hx : _ ∈ Subtype.val ⁻¹' L)) := by
  ext : 2 <;> rfl

lemma pushIncl_eq {L L' : Set X} (h : L' ⊆ L) (i : ℕ) :
    pushIncl R L'ᶜ L i =
      TopPair.singularHomologyMap (complInnerHom h) (coef R) i ≫
        TopPair.singularHomologyMap (TauCeti.TopTriple.innerToTotal.app (complTriple h)) (coef R) i := by
  rw [← TopPair.singularHomologyMap_comp, complInnerHom_comp_innerToTotal]; rfl

theorem exists_push_incl_eq_of_res_eq_zero {L L' : Set X} (h : L' ⊆ L) {i : ℕ}
    (α : relH R X L i) (hα : res R h i α = 0) :
    ∃ β : relH R (TopCat.of ↥L'ᶜ) (Subtype.val ⁻¹' L) i,
      pushIncl R L'ᶜ L i β = α := by
  have hex := TauCeti.TopTriple.singularHomology_exact_total (complTriple h) (coef R) i
  obtain ⟨y, hy⟩ := (ShortComplex.moduleCat_exact_iff _).1 hex α hα
  set f := TopPair.singularHomologyMap (complInnerHom h) (coef R) i
  set g := TopPair.singularHomologyMap (TauCeti.TopTriple.innerToTotal.app (complTriple h))
    (coef R) i
  have hinv : f (inv f y) = y := by
    rw [← ConcreteCategory.comp_apply, IsIso.inv_hom_id, ConcreteCategory.id_apply]
  refine ⟨inv f y, (ConcreteCategory.congr_hom (pushIncl_eq h i) _).trans ?_⟩
  change g (f (inv f y)) = α
  rw [hinv]
  exact hy

theorem push_incl_injective {L L' : Set X} (h : L' ⊆ L) {i : ℕ}
    (hZ : IsZero (relH R X L' (i + 1))) :
    Function.Injective (pushIncl R L'ᶜ L i) := by
  have hex := TauCeti.TopTriple.singularHomology_exact_inner (complTriple h) (coef R) (i + 1) i
  have hm : Mono (TopPair.singularHomologyMap
      (TauCeti.TopTriple.innerToTotal.app (complTriple h)) (coef R) i) :=
    hex.mono_g (hZ.eq_of_src _ _)
  have hg := (ModuleCat.mono_iff_injective _).1 hm
  have hf := (ModuleCat.mono_iff_injective
    (TopPair.singularHomologyMap (complInnerHom h) (coef R) i)).1 inferInstance
  intro a b hab
  have e := fun z => ConcreteCategory.congr_hom (pushIncl_eq (R := R) h i) z
  rw [e a, e b] at hab
  exact hf (hg hab)

end Triple

end HSFormal.Newman

end

end _Consolidated_002

-- Source: HSFormal.Newman.Glue
section _Consolidated_003

@[expose] public section

/-!
# N2. The gluing lemma (GL) and chart transport (CT) (Newman blueprint, module N2)

* `VanishAbove R X L d`: `H_i(X | L) = 0` for all `i > d`.
* `PointInj R X L d`: a class of `H_d(X | L)` whose restrictions to all points of `L` vanish is
  zero.
* **GL** `eq_zero_of_res_eq_zero`: for closed `L₁, L₂` and `α ∈ H_i(X | L₁ ∪ L₂)` restricting to
  `0` on `L₁` and on `L₂`, `H_{i+1}(X | L₁ ∩ L₂) = 0` forces `α = 0`. Proof: triple
  `(X, X∖L₁, X∖(L₁∪L₂))`, excision `H_i(X∖L₁ | L₁∪L₂) ≅ H_i(X∖(L₁∩L₂) | L₂)`, and the triple
  `(X, X∖(L₁∩L₂), X∖L₂)`. No Hausdorff hypothesis is needed (only closedness of `L₁, L₂`).
* Corollaries `VanishAbove.union`, `PointInj.union`, and the trivial cases `vanishAbove_empty`,
  `pointInj_empty`, `PointInj.of_isZero`.
* **CT** `vanishAbove_iff_of_isOpenEmbedding`, `pointInj_iff_of_isOpenEmbedding` (transport along
  an open embedding `f` with `L = f⁻¹ L'`, `L'` closed in `range f`; for `PointInj` the target is
  `T1`), and the chart forms `vanishAbove_chart_iff`, `pointInj_chart_iff`: for a chart
  `e : OpenPartialHomeomorph X F` and compact `C ⊆ e.target`,
  `V/P(F, C) ↔ V/P(X, e.symm '' C)`.

## Deviations from the blueprint

The blueprint's explicit isomorphism `relHChartIso` and its naturality lemma are replaced by the
transport statements above, which is all that the downstream uses (`V ∧ P` for chart-convex
pieces); an explicit chart isomorphism is the composite of `pushIncl` (excision) isomorphisms and
`relHIsoOfHomeomorph`, should a later module need it.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology

namespace HSFormal.Newman

variable (R : Type) [CommRing R]

/-- `H_i(X | L) = 0` for all `i > d`. -/
def VanishAbove (X : TopCat.{0}) (L : Set X) (d : ℕ) : Prop :=
  ∀ i, d < i → IsZero (relH R X L i)

/-- A class in `H_d(X | L)` whose restrictions to all points of `L` vanish is `0`. -/
def PointInj (X : TopCat.{0}) (L : Set X) (d : ℕ) : Prop :=
  ∀ α : relH R X L d, (∀ x (hx : x ∈ L), res R (Set.singleton_subset_iff.2 hx) d α = 0) → α = 0

variable {R}

section Glue

variable {X : TopCat.{0}}

/-- The inclusion `X ∖ L₁ ⟶ X ∖ (L₁ ∩ L₂)`. -/
abbrev glueIncl (L₁ L₂ : Set X) : TopCat.of ↥L₁ᶜ ⟶ TopCat.of ↥(L₁ ∩ L₂)ᶜ :=
  TopCat.ofHom (ContinuousMap.inclusion (Set.compl_subset_compl.2 Set.inter_subset_left))

/-- **Gluing lemma (GL).** Let `L₁, L₂` be closed and `α ∈ H_i(X | L₁ ∪ L₂)` with vanishing
restrictions to `L₁` and to `L₂`. If `H_{i+1}(X | L₁ ∩ L₂) = 0`, then `α = 0`. -/
theorem eq_zero_of_res_eq_zero {L₁ L₂ : Set X} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) {i : ℕ}
    (hint : IsZero (relH R X (L₁ ∩ L₂) (i + 1))) (α : relH R X (L₁ ∪ L₂) i)
    (hα₁ : res R Set.subset_union_left i α = 0) (hα₂ : res R Set.subset_union_right i α = 0) :
    α = 0 := by
  -- Step 1: `α` comes from `H_i(X ∖ L₁ | L₁ ∪ L₂)` (triple `(X, X ∖ L₁, X ∖ (L₁ ∪ L₂))`).
  obtain ⟨β, rfl⟩ := exists_push_incl_eq_of_res_eq_zero Set.subset_union_left α hα₁
  -- Step 2: excision `H_i(X ∖ L₁ | L₁ ∪ L₂) ≅ H_i(X ∖ (L₁ ∩ L₂) | L₂)`.
  have hexc : IsIso (push R (glueIncl L₁ L₂) (L := Subtype.val ⁻¹' (L₁ ∪ L₂))
      (L' := Subtype.val ⁻¹' L₂) (fun x hx => Or.inr hx) i) := by
    refine isIso_push_of_isEmbedding (f := glueIncl L₁ L₂)
      (IsEmbedding.inclusion (Set.compl_subset_compl.2 Set.inter_subset_left)) _
      (fun (x : ↥L₁ᶜ) (hx : x.1 ∈ L₁ ∪ L₂) => hx.resolve_left x.2) ?_ i
    have hcl : IsClosed (Subtype.val ⁻¹' L₂ : Set ↥(L₁ ∩ L₂)ᶜ) :=
      h₂.preimage continuous_subtypeVal
    have hop : IsOpen (Set.range (glueIncl L₁ L₂)) := by
      have : Set.range (glueIncl L₁ L₂) = Subtype.val ⁻¹' L₁ᶜ := by
        ext y
        exact ⟨fun ⟨x, hx⟩ => hx ▸ x.2, fun hy => ⟨⟨y.1, hy⟩, rfl⟩⟩
      rw [this]
      exact h₁.isOpen_compl.preimage continuous_subtypeVal
    rw [hcl.closure_eq, hop.interior_eq]
    intro y hy
    exact ⟨⟨y.1, fun hy₁ => y.2 ⟨hy₁, hy⟩⟩, rfl⟩
  -- Step 3: `H_i(X ∖ (L₁ ∩ L₂) | L₂) ⟶ H_i(X | L₂)` is injective (triple
  -- `(X, X ∖ (L₁ ∩ L₂), X ∖ L₂)`, using `H_{i+1}(X | L₁ ∩ L₂) = 0`).
  have hc := push_incl_injective (R := R) (L := L₂) Set.inter_subset_right hint
  -- Step 4: both composites are induced by the inclusion `X ∖ L₁ ⟶ X`.
  have key : pushIncl R (L₁ ∩ L₂)ᶜ L₂ i (push R (glueIncl L₁ L₂) (L := Subtype.val ⁻¹' (L₁ ∪ L₂))
      (L' := Subtype.val ⁻¹' L₂) (fun x hx => Or.inr hx) i β) = 0 := by
    have hp : ∀ x : TopCat.of ↥L₁ᶜ, incl L₁ᶜ x ∈ L₂ → x ∈ Subtype.val ⁻¹' (L₁ ∪ L₂) :=
      fun x hx => Or.inr hx
    exact (push_push_apply (glueIncl L₁ L₂) (incl (L₁ ∩ L₂)ᶜ) (incl L₁ᶜ) rfl _ _ hp i β).trans
      ((push_push_apply (incl L₁ᶜ) (𝟙 X) (incl L₁ᶜ) (Category.comp_id _) _ _ hp i β).symm.trans
        hα₂)
  -- Step 5: conclude.
  have he : push R (glueIncl L₁ L₂) (L := Subtype.val ⁻¹' (L₁ ∪ L₂))
      (L' := Subtype.val ⁻¹' L₂) (fun x hx => Or.inr hx) i β = 0 :=
    hc (key.trans (map_zero _).symm)
  have hβ : β = 0 := (ModuleCat.mono_iff_injective _).1 inferInstance (he.trans (map_zero _).symm)
  rw [hβ, map_zero]

lemma isZero_of_forall_eq_zero {M : ModuleCat.{0} R} (h : ∀ x : M, x = 0) : IsZero M :=
  @ModuleCat.isZero_of_subsingleton R _ M ⟨fun a b => (h a).trans (h b).symm⟩

lemma eq_zero_of_isZero {M : ModuleCat.{0} R} (hM : IsZero M) (x : M) : x = 0 :=
  @Subsingleton.elim _ (ModuleCat.isZero_iff_subsingleton.1 hM) x 0

/-- **Mayer–Vietoris for vanishing** (consequence of GL): `V(L₁), V(L₂), V(L₁ ∩ L₂) ⟹ V(L₁ ∪ L₂)`. -/
theorem VanishAbove.union {L₁ L₂ : Set X} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) {d : ℕ}
    (hv₁ : VanishAbove R X L₁ d) (hv₂ : VanishAbove R X L₂ d)
    (hv : VanishAbove R X (L₁ ∩ L₂) d) : VanishAbove R X (L₁ ∪ L₂) d := fun i hi =>
  isZero_of_forall_eq_zero fun α => eq_zero_of_res_eq_zero h₁ h₂ (hv (i + 1) (by omega)) α
    (eq_zero_of_isZero (hv₁ i hi) _) (eq_zero_of_isZero (hv₂ i hi) _)

/-- **Mayer–Vietoris for pointwise injectivity** (consequence of GL). -/
theorem PointInj.union {L₁ L₂ : Set X} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) {d : ℕ}
    (hp₁ : PointInj R X L₁ d) (hp₂ : PointInj R X L₂ d)
    (hint : IsZero (relH R X (L₁ ∩ L₂) (d + 1))) : PointInj R X (L₁ ∪ L₂) d := by
  intro α hα
  refine eq_zero_of_res_eq_zero h₁ h₂ hint α (hp₁ _ fun x hx => ?_) (hp₂ _ fun x hx => ?_)
  · exact (res_res_apply _ _ d α).trans (hα x (Or.inl hx))
  · exact (res_res_apply _ _ d α).trans (hα x (Or.inr hx))

lemma vanishAbove_empty (d : ℕ) : VanishAbove R X ∅ d := fun i _ => isZero_relH_empty X i

lemma pointInj_empty (d : ℕ) : PointInj R X ∅ d := fun α _ =>
  eq_zero_of_isZero (isZero_relH_empty X d) α

lemma PointInj.of_isZero {L : Set X} {d : ℕ} (h : IsZero (relH R X L d)) : PointInj R X L d :=
  fun α _ => eq_zero_of_isZero h α

end Glue

section Transport

variable {X Y : TopCat.{0}}

lemma injective_of_isIso {M N : ModuleCat.{0} R} (f : M ⟶ N) [IsIso f] : Function.Injective f :=
  (ModuleCat.mono_iff_injective f).1 inferInstance

lemma surjective_of_isIso {M N : ModuleCat.{0} R} (f : M ⟶ N) [IsIso f] :
    Function.Surjective f :=
  (ModuleCat.epi_iff_surjective f).1 inferInstance

/-- **Transport of `VanishAbove`** along an open embedding `f` with `L = f⁻¹ L'`, `L'` closed
in the range of `f` (excision). -/
theorem vanishAbove_iff_of_isOpenEmbedding {f : X ⟶ Y} (hf : IsOpenEmbedding f) {L : Set X}
    {L' : Set Y} (hL : ∀ x, f x ∈ L' ↔ x ∈ L) (hL' : IsClosed L') (hsub : L' ⊆ Set.range f)
    {d : ℕ} : VanishAbove R X L d ↔ VanishAbove R Y L' d := by
  have hi : ∀ i, IsIso (push R f (fun x => (hL x).1) i) := fun i =>
    isIso_push_of_isOpenEmbedding hf _ (fun x => (hL x).2) hL' hsub i
  exact ⟨fun h i hi' => (h i hi').of_iso (asIso (push R f (fun x => (hL x).1) i)).symm,
    fun h i hi' => (h i hi').of_iso (asIso (push R f (fun x => (hL x).1) i))⟩

/-- **Transport of `PointInj`** along an open embedding `f` with `L = f⁻¹ L'`, `L'` closed in the
range of `f` (excision, also at single points). -/
theorem pointInj_iff_of_isOpenEmbedding [T1Space Y] {f : X ⟶ Y} (hf : IsOpenEmbedding f)
    {L : Set X} {L' : Set Y} (hL : ∀ x, f x ∈ L' ↔ x ∈ L) (hL' : IsClosed L')
    (hsub : L' ⊆ Set.range f) {d : ℕ} : PointInj R X L d ↔ PointInj R Y L' d := by
  have hi : IsIso (push R f (fun x => (hL x).1) d) :=
    isIso_push_of_isOpenEmbedding hf _ (fun x => (hL x).2) hL' hsub d
  -- pushes at single points
  have hpt : ∀ x : X, ∀ z, f z ∈ ({f x} : Set Y) → z ∈ ({x} : Set X) := fun x z hz =>
    hf.injective hz
  have hres : ∀ x (hx : x ∈ L) (α : relH R X L d),
      res R (Set.singleton_subset_iff.2 ((hL x).2 hx)) d (push R f (fun x => (hL x).1) d α) =
        push R f (hpt x) d (res R (Set.singleton_subset_iff.2 hx) d α) := fun x hx α =>
    push_res_apply f _ _ _ _ d α
  constructor
  · intro hP β hβ
    obtain ⟨α, rfl⟩ := surjective_of_isIso (push R f (fun x => (hL x).1) d) β
    have hα : α = 0 := by
      refine hP α fun x hx => ?_
      have h' : ∀ z ∈ ({x} : Set X), f z ∈ ({f x} : Set Y) := by
        intro z hz
        rw [Set.mem_singleton_iff.1 hz]
        exact Set.mem_singleton _
      have hsub' : ({f x} : Set Y) ⊆ Set.range f := by
        intro y hy
        exact ⟨x, (Set.mem_singleton_iff.1 hy).symm⟩
      have hiso : IsIso (push R f (hpt x) d) :=
        isIso_push_of_isOpenEmbedding hf (hpt x) h' isClosed_singleton hsub' d
      refine injective_of_isIso (push R f (hpt x) d) ?_
      rw [map_zero, ← hres x hx α]
      exact hβ (f x) ((hL x).2 hx)
    rw [hα, map_zero]
  · intro hP α hα
    refine injective_of_isIso (push R f (fun x => (hL x).1) d) ?_
    rw [map_zero]
    refine hP _ fun y hy => ?_
    obtain ⟨x, rfl⟩ := hsub hy
    have hx : x ∈ L := (hL x).1 hy
    rw [hres x hx α, hα x hx, map_zero]

/-- The inverse of a chart, as a morphism `e.target ⟶ X`. -/
noncomputable def chartInv {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) :
    TopCat.of e.target ⟶ X :=
  TopCat.ofHom ⟨e.target.domRestrict e.symm, e.continuousOn_symm.domRestrict⟩

lemma isOpenEmbedding_chartInv {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) :
    IsOpenEmbedding (chartInv e) :=
  e.symm.isOpenEmbedding_restrict

lemma chartInv_mem_image_iff {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F)
    {C : Set F} (hCt : C ⊆ e.target) (y : TopCat.of e.target) :
    chartInv e y ∈ e.symm '' C ↔ y ∈ Subtype.val ⁻¹' C := by
  constructor
  · rintro ⟨c, hc, hcy⟩
    have : c = y.1 := e.symm.injOn (hCt hc) y.2 hcy
    show y.1 ∈ C
    exact this ▸ hc
  · intro hy
    exact ⟨y.1, hy, rfl⟩

lemma isClosed_chart_image [T2Space X] {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) {C : Set F} (hC : IsCompact C)
    (hCt : C ⊆ e.target) : IsClosed (e.symm '' C) :=
  (hC.image_of_continuousOn (e.continuousOn_symm.mono hCt)).isClosed

lemma chart_image_subset_range {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) {C : Set F}
    (hCt : C ⊆ e.target) : e.symm '' C ⊆ Set.range (chartInv e) := by
  rintro _ ⟨c, hc, rfl⟩; exact ⟨⟨c, hCt hc⟩, rfl⟩

lemma subset_range_incl {F : Type} [TopologicalSpace F] {O C : Set (TopCat.of F)} (hCt : C ⊆ O) :
    C ⊆ Set.range (incl (X := TopCat.of F) O) :=
  fun c hc => ⟨⟨c, hCt hc⟩, rfl⟩

variable [T2Space X] {F : Type} [TopologicalSpace F] [T2Space F]

/-- **Chart transport (CT) of `VanishAbove`.** For a chart `e` of `X` and a compact
`C ⊆ e.target`, `V(C)` in `F` is equivalent to `V(e.symm '' C)` in `X`. -/
theorem vanishAbove_chart_iff (e : OpenPartialHomeomorph X F) {C : Set F} (hC : IsCompact C)
    (hCt : C ⊆ e.target) {d : ℕ} :
    VanishAbove R (TopCat.of F) C d ↔ VanishAbove R X (e.symm '' C) d := by
  have h1 := vanishAbove_iff_of_isOpenEmbedding (R := R) (d := d) (f := incl e.target)
    (L := Subtype.val ⁻¹' C) (L' := C) (isOpenEmbedding_incl e.open_target)
    (fun _ => Iff.rfl) hC.isClosed (subset_range_incl (F := F) hCt)
  have h2 := vanishAbove_iff_of_isOpenEmbedding (R := R) (d := d) (f := chartInv e)
    (L := Subtype.val ⁻¹' C) (L' := e.symm '' C) (isOpenEmbedding_chartInv e)
    (chartInv_mem_image_iff e hCt) (isClosed_chart_image e hC hCt)
    (chart_image_subset_range e hCt)
  exact h1.symm.trans h2

/-- **Chart transport (CT) of `PointInj`.** -/
theorem pointInj_chart_iff (e : OpenPartialHomeomorph X F) {C : Set F} (hC : IsCompact C)
    (hCt : C ⊆ e.target) {d : ℕ} :
    PointInj R (TopCat.of F) C d ↔ PointInj R X (e.symm '' C) d := by
  have h1 := pointInj_iff_of_isOpenEmbedding (R := R) (d := d) (f := incl e.target)
    (L := Subtype.val ⁻¹' C) (L' := C) (isOpenEmbedding_incl e.open_target)
    (fun _ => Iff.rfl) hC.isClosed (subset_range_incl (F := F) hCt)
  have h2 := pointInj_iff_of_isOpenEmbedding (R := R) (d := d) (f := chartInv e)
    (L := Subtype.val ⁻¹' C) (L' := e.symm '' C) (isOpenEmbedding_chartInv e)
    (chartInv_mem_image_iff e hCt) (isClosed_chart_image e hC hCt)
    (chart_image_subset_range e hCt)
  exact h1.symm.trans h2

end Transport

end HSFormal.Newman

end

end _Consolidated_003

-- Source: HSFormal.Newman.EuclidLocal
section _Consolidated_004

@[expose] public section

/-!
# N3. Local homology of `𝔼 = ℝ^{m+1}` at bounded convex sets (Newman blueprint, module N3)

Throughout, `𝔼 = EuclideanSpace ℝ (Fin (m + 1))` and coefficients are a commutative ring `R`.

* `complConvexHomotopyEquiv`: for `C` convex in a real normed space with `x ∈ C ⊆ ball x ρ`, the
  complement `Cᶜ` is homotopy equivalent to the unit sphere (`u ↦ x + ρ u`, radial projection;
  the straight-line homotopy avoids `C` by `add_smul_sub_notMem`). No closedness is needed.
* `isZero_relH_zero`: `H_0(X | L) = 0` for path-connected `X` and `L ≠ X`.
* `relHSuccIsoReduced`: `H_{k+1}(𝔼 | L) ≅ H̃_k(𝔼 ∖ L)` (connecting map; `𝔼` contractible), natural
  in `L` (`relHSuccIsoReduced_naturality`).
* **(E1)** `isZero_relH_convex`: `H_i(𝔼 | C) = 0` for `i ≠ m + 1`; `isIso_res_convex`:
  `res : H_i(𝔼 | C) ⟶ H_i(𝔼 | C')` is an isomorphism for convex `C' ⊆ C`, `C` bounded, `C'`
  nonempty (all `i`); `relHConvexIso : H_{m+1}(𝔼 | C) ≅ R`.
* **(E2)** `orient R m L ∈ H_{m+1}(𝔼 | L)` (junk `0` for unbounded `L`), with `res_orient`
  (compatibility with restriction), `orientIso` (`R ≅ H_{m+1}(𝔼 | C)`, `1 ↦ o_C`, for `C`
  bounded convex nonempty), `exists_eq_smul_orient_convex`, `smul_orient_eq_zero_iff`,
  `orient_convex_ne_zero`, `orient_point_ne_zero`.
* **(E3)** `vanishAbove_convex`, `pointInj_convex` and `vanishAbove_pointInj_biUnion`: `V ∧ P` in
  degree `m + 1` for every finite union of compact convex sets.

## Deviations from the blueprint

* (E1) is proved for *bounded* convex sets (not only compact ones), and `isIso_res_convex` covers
  any nested pair of convex sets, not only a point inside `C`. `orient` is built from the classes
  `ω_N` on the balls `B̄(0, N)`, `N : ℕ`.
* The coefficient ring is a general commutative ring `R` (`R = ZMod p` in the application);
  `orient_point_ne_zero` needs `[Nontrivial R]`, and `smul_orient_eq_zero_iff` replaces the use of
  "`𝔽` is a field" in the blueprint.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology Metric

namespace HSFormal.Newman

section SphereEquiv

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {C : Set E} {x : E} {ρ : ℝ}

/-- The key estimate for the radial homotopy: for `C` convex, `x ∈ C ⊆ ball x ρ`, `z ∉ C`,
the points `x + ((1 - t) a + t) (z - x)`, `a = ρ / ‖z - x‖`, `t ∈ [0,1]`, avoid `C`. -/
lemma add_smul_sub_notMem (hC : Convex ℝ C) (hx : x ∈ C) (hCb : C ⊆ ball x ρ) {z : E}
    (hz : z ∉ C) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    x + ((1 - t) * (ρ / ‖z - x‖) + t) • (z - x) ∉ C := by
  have hzx : z ≠ x := fun h => hz (h ▸ hx)
  have hn : 0 < ‖z - x‖ := norm_pos_iff.2 (sub_ne_zero.2 hzx)
  have hρ : 0 < ρ := by simpa using (hCb hx)
  set a := ρ / ‖z - x‖ with ha_def
  have ha : 0 < a := div_pos hρ hn
  set l := (1 - t) * a + t with hl_def
  intro hp
  have hpb := hCb hp
  rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul] at hpb
  have hl0 : 0 < l := by
    rcases eq_or_lt_of_le ht0 with h | h
    · rw [hl_def, ← h]; simpa using ha
    · have : 0 ≤ (1 - t) * a := mul_nonneg (by linarith) ha.le
      linarith
  rw [Real.norm_of_nonneg hl0.le] at hpb
  have hla : l < a := by
    rw [ha_def, lt_div_iff₀ hn]; exact hpb
  -- hence `l ≥ 1`
  have hl1 : 1 ≤ l := by
    by_contra hcon
    replace hcon := not_le.1 hcon
    have : a ≤ l := by
      have : 0 ≤ t * (1 - a) := by
        rcases le_or_gt a 1 with h | h
        · exact mul_nonneg ht0 (by linarith)
        · exfalso
          have : 1 ≤ l := by
            rw [hl_def]; nlinarith
          linarith
      nlinarith
    linarith
  -- convexity: `z` is a convex combination of `x` and the point `p ∈ C`
  apply hz
  have hcomb := hC hx hp (a := 1 - l⁻¹) (b := l⁻¹) (sub_nonneg.2 (inv_le_one_of_one_le₀ hl1))
    (inv_nonneg.2 hl0.le) (by ring)
  convert hcomb using 1
  rw [smul_add, smul_smul, inv_mul_cancel₀ hl0.ne', one_smul, sub_smul, one_smul]
  abel

omit [NormedSpace ℝ E] in
lemma norm_sub_pos_of_notMem (hx : x ∈ C) {z : E} (hz : z ∉ C) : 0 < ‖z - x‖ :=
  norm_pos_iff.2 (sub_ne_zero.2 fun h => hz (h ▸ hx))

omit [NormedSpace ℝ E] in
lemma pos_of_subset_ball (hx : x ∈ C) (hCb : C ⊆ ball x ρ) : 0 < ρ := by
  simpa using hCb hx

variable (C x ρ) in
/-- `u ↦ x + ρ u`, from the unit sphere into the complement of `C ⊆ ball x ρ`. -/
noncomputable def sphereToCompl (hCb : C ⊆ ball x ρ) : C(sphere (0 : E) 1, ↥Cᶜ) where
  toFun u := ⟨x + ρ • (u : E), fun h => by
    have hb := hCb h
    rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, norm_eq_of_mem_sphere u,
      mul_one, Real.norm_eq_abs] at hb
    exact (lt_irrefl _ (hb.trans_le (le_abs_self ρ)))⟩
  continuous_toFun := by fun_prop

variable (C x) in
/-- Radial projection `z ↦ (z - x) / ‖z - x‖` from the complement of `C ∋ x` to the unit sphere. -/
noncomputable def complToSphere (hx : x ∈ C) : C(↥Cᶜ, sphere (0 : E) 1) where
  toFun z := ⟨‖(z : E) - x‖⁻¹ • ((z : E) - x), by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
      inv_mul_cancel₀ (norm_sub_pos_of_notMem hx z.2).ne']⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.smul ?_ (by fun_prop)) _
    exact (continuous_norm.comp (by fun_prop)).inv₀ fun z => (norm_sub_pos_of_notMem hx z.2).ne'

/-- **`Cᶜ ≃ₕ S`**: for `C` convex with `x ∈ C ⊆ ball x ρ`, the complement of `C` is homotopy
equivalent to the unit sphere, through `u ↦ x + ρ u` and the radial projection from `x`. -/
noncomputable def complConvexHomotopyEquiv (hC : Convex ℝ C) (hx : x ∈ C)
    (hCb : C ⊆ ball x ρ) : ContinuousMap.HomotopyEquiv (sphere (0 : E) 1) ↥Cᶜ where
  toFun := sphereToCompl C x ρ hCb
  invFun := complToSphere C x hx
  left_inv := by
    have hρ := pos_of_subset_ball hx hCb
    have : (complToSphere C x hx).comp (sphereToCompl C x ρ hCb) = ContinuousMap.id _ := by
      ext u
      simp only [complToSphere, sphereToCompl, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
        add_sub_cancel_left, norm_smul, norm_eq_of_mem_sphere u, mul_one, Real.norm_eq_abs,
        abs_of_pos hρ, smul_smul, inv_mul_cancel₀ hρ.ne', one_smul, ContinuousMap.id_apply]
    rw [this]
  right_inv := by
    have hd : Continuous fun p : unitInterval × ↥Cᶜ => ρ / ‖(p.2 : E) - x‖ :=
      continuous_const.div (by fun_prop) fun p => (norm_sub_pos_of_notMem hx p.2.2).ne'
    refine ⟨{ toFun := fun p => ⟨x + ((1 - (p.1 : ℝ)) * (ρ / ‖(p.2 : E) - x‖) + p.1) •
                ((p.2 : E) - x), add_smul_sub_notMem hC hx hCb p.2.2 p.1.2.1 p.1.2.2⟩
              continuous_toFun := Continuous.subtype_mk (by fun_prop) _
              map_zero_left := fun z => ?_
              map_one_left := fun z => ?_ }⟩
    · apply Subtype.ext
      simp [sphereToCompl, complToSphere, smul_smul, div_eq_mul_inv]
    · apply Subtype.ext
      simp

end SphereEquiv

section ZeroDegree

variable {R : Type} [CommRing R]

/-- `H_0(X | L) = 0` for `X` path-connected and `L ≠ X`. -/
theorem isZero_relH_zero (X : TopCat.{0}) [PathConnectedSpace X] {L : Set X}
    (hL : Lᶜ.Nonempty) : IsZero (relH R X L 0) := by
  obtain ⟨a, ha⟩ := hL
  let P := TopPair.ofSubset (X := X) Lᶜ
  let a' : P.snd := ⟨a, ha⟩
  have : PathConnectedSpace P.fst := ‹PathConnectedSpace X›
  let f := ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} R) 0).obj
      (coef R)).map P.map
  have hεA : Epi (P.snd.singularHomology₀ε (coef R)) :=
    epi_of_epi_fac (TauCeti.singularHomology₀Section_singularHomology₀ε (coef R) a')
  have hfε : f ≫ P.fst.singularHomology₀ε (coef R) = P.snd.singularHomology₀ε (coef R) := by
    exact TauCeti.singularHomologyMap_singularHomology₀ε (coef R) P.map
  have hf : Epi f := by
    have : Epi (f ≫ P.fst.singularHomology₀ε (coef R)) := by rw [hfε]; exact hεA
    have h2 : f = (f ≫ P.fst.singularHomology₀ε (coef R)) ≫ inv (P.fst.singularHomology₀ε (coef R)) := by
      simp
    rw [h2]; exact epi_comp _ _
  have hπ : P.singularHomologyπ (coef R) 0 = 0 :=
    zero_of_epi_comp f (show f ≫ P.singularHomologyπ (coef R) 0 = 0 from
      P.homologyMap_comp_singularHomologyπ (coef R) 0)
  have : Epi (0 : (TopPair.toSSetPair.obj P).right.homology (coef R) 0 ⟶ relH R X L 0) := by
    rw [← hπ]; infer_instance
  exact IsZero.of_epi_zero ((TopPair.toSSetPair.obj P).right.homology (coef R) 0) _

end ZeroDegree

section Convex

variable (R : Type) [CommRing R] (m : ℕ)

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- `H_{k+1}(𝔼 | L) ≅ H̃_k(𝔼 ∖ L)`, by the connecting map (`𝔼` is contractible). -/
noncomputable def relHSuccIsoReduced (L : Set 𝔼) (k : ℕ) :
    relH R (TopCat.of 𝔼) L (k + 1) ≅
      (TauCeti.reducedSingularHomologyFunctor (coef R) k).obj (TopCat.of ↥Lᶜ) :=
  have : ContractibleSpace (TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ).fst :=
    (inferInstance : ContractibleSpace 𝔼)
  @asIso _ _ _ _ ((TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ).reducedSingularHomologyδ (coef R) k)
    (TopPair.isIso_reducedSingularHomologyδ_of_contractibleSpace _ (coef R) k)

lemma relHSuccIsoReduced_hom (L : Set 𝔼) (k : ℕ) :
    (relHSuccIsoReduced R m L k).hom =
      (TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ).reducedSingularHomologyδ (coef R) k := rfl

variable {R m}

/-- The inclusion `X ∖ L ⟶ X ∖ L'` for `L' ⊆ L`. -/
abbrev complIncl {X : TopCat.{0}} {L L' : Set X} (h : L' ⊆ L) :
    TopCat.of ↥Lᶜ ⟶ TopCat.of ↥L'ᶜ :=
  TopCat.ofHom (ContinuousMap.inclusion (Set.compl_subset_compl.2 h))

lemma relHSuccIsoReduced_naturality {L L' : Set 𝔼} (h : L' ⊆ L) (k : ℕ) :
    res R h (k + 1) ≫ (relHSuccIsoReduced R m L' k).hom =
      (relHSuccIsoReduced R m L k).hom ≫
        (TauCeti.reducedSingularHomologyFunctor (coef R) k).map
          (complIncl (X := TopCat.of 𝔼) h) :=
  (TopPair.reducedSingularHomologyδ_naturality (coef R)
    (TopPair.ofSubsetMap (𝟙 (TopCat.of 𝔼)) (mapsTo_compl_of _ fun _ hx => h hx)) k).symm

lemma hom_snd_ofSubsetMap_id {X : TopCat.{0}} {L L' : Set X} (h : L' ⊆ L) :
    TopPair.Hom.snd (TopPair.ofSubsetMap (𝟙 X) (mapsTo_compl_of _ fun _ hx => h hx)) =
      complIncl h := (rfl)

lemma compl_nonempty_of_isBounded {L : Set 𝔼} (hL : Bornology.IsBounded L) : Lᶜ.Nonempty := by
  by_contra h
  rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at h
  exact NormedSpace.unbounded_univ ℝ 𝔼 (h ▸ hL)

variable (R) in
/-- `H̃_k(S^m) ≅ H̃_k(𝔼 ∖ C)` for `C` convex with `x ∈ C ⊆ ball x ρ`. -/
noncomputable def reducedSphereComplIso {C : Set 𝔼} (hC : Convex ℝ C) {x : 𝔼} (hx : x ∈ C)
    {ρ : ℝ} (hCb : C ⊆ ball x ρ) (k : ℕ) :
    (TauCeti.reducedSingularHomologyFunctor (coef R) k).obj (TopCat.of (sphere (0 : 𝔼) 1)) ≅
      (TauCeti.reducedSingularHomologyFunctor (coef R) k).obj (TopCat.of ↥Cᶜ) :=
  (complConvexHomotopyEquiv hC hx hCb).reducedSingularHomologyIso (coef R) k

lemma reducedSphereComplIso_hom {C : Set 𝔼} (hC : Convex ℝ C) {x : 𝔼} (hx : x ∈ C)
    {ρ : ℝ} (hCb : C ⊆ ball x ρ) (k : ℕ) :
    (reducedSphereComplIso R hC hx hCb k).hom =
      (TauCeti.reducedSingularHomologyFunctor (coef R) k).map
        (TopCat.ofHom (sphereToCompl C x ρ hCb)) := (rfl)

/-- For convex `C' ⊆ C` sharing a point `x`, with `C ⊆ ball x ρ`, the inclusion
`𝔼 ∖ C ⟶ 𝔼 ∖ C'` induces isomorphisms on reduced homology. -/
lemma isIso_reduced_complIncl {C C' : Set 𝔼} (hC : Convex ℝ C) (hC' : Convex ℝ C') {x : 𝔼}
    (hx : x ∈ C') (h : C' ⊆ C) {ρ : ℝ} (hCb : C ⊆ ball x ρ) (k : ℕ) :
    IsIso ((TauCeti.reducedSingularHomologyFunctor (coef R) k).map
      (complIncl (X := TopCat.of 𝔼) h)) := by
  have hfac : (reducedSphereComplIso R hC (h hx) hCb k).hom ≫
      (TauCeti.reducedSingularHomologyFunctor (coef R) k).map (complIncl (X := TopCat.of 𝔼) h) =
        (reducedSphereComplIso R hC' hx (h.trans hCb) k).hom := by
    rw [reducedSphereComplIso_hom, reducedSphereComplIso_hom, ← Functor.map_comp]
    rfl
  have : IsIso ((reducedSphereComplIso R hC (h hx) hCb k).hom ≫
      (TauCeti.reducedSingularHomologyFunctor (coef R) k).map
        (complIncl (X := TopCat.of 𝔼) h)) := by
    rw [hfac]; infer_instance
  exact IsIso.of_isIso_comp_left (reducedSphereComplIso R hC (h hx) hCb k).hom _

/-- **(E1), vanishing.** For `C` bounded, convex and nonempty, `H_i(𝔼 | C) = 0` for `i ≠ m + 1`. -/
theorem isZero_relH_convex {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C)
    (hne : C.Nonempty) {i : ℕ} (hi : i ≠ m + 1) : IsZero (relH R (TopCat.of 𝔼) C i) := by
  cases i with
  | zero => exact isZero_relH_zero _ (compl_nonempty_of_isBounded hb)
  | succ k =>
    obtain ⟨x, hx⟩ := hne
    obtain ⟨ρ, hρ⟩ := hb.subset_ball x
    have hk : k ≠ m := fun h => hi (by rw [h])
    exact (TauCeti.isZero_reducedSingularHomologyFunctor_sphere_of_ne (coef R)
      finrank_euclideanSpace_fin hk).of_iso
      ((relHSuccIsoReduced R m C k) ≪≫ (reducedSphereComplIso R hC hx hρ k).symm)

/-- **(E1), restriction.** For convex `C' ⊆ C`, `C` bounded and `C'` nonempty, restriction
`H_i(𝔼 | C) ⟶ H_i(𝔼 | C')` is an isomorphism in every degree. -/
theorem isIso_res_convex {C C' : Set 𝔼} (hC : Convex ℝ C) (hC' : Convex ℝ C')
    (hb : Bornology.IsBounded C) (hne : C'.Nonempty) (h : C' ⊆ C) (i : ℕ) :
    IsIso (res R h i : relH R (TopCat.of 𝔼) C i ⟶ _) := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ρ, hρ⟩ := hb.subset_ball x
  cases i with
  | zero =>
    exact isIso_of_source_target_iso_zero _
      (isZero_relH_zero _ (compl_nonempty_of_isBounded hb)).isoZero
      (isZero_relH_zero _ (compl_nonempty_of_isBounded (hb.subset h))).isoZero
  | succ k =>
    have := isIso_reduced_complIncl (R := R) hC hC' hx h hρ k
    have : IsIso (res R h (k + 1) ≫ (relHSuccIsoReduced R m C' k).hom) := by
      rw [relHSuccIsoReduced_naturality]; infer_instance
    exact IsIso.of_isIso_comp_right _ (relHSuccIsoReduced R m C' k).hom

/-- `H_{m+1}(𝔼 | C) ≅ R` for `C` bounded, convex and nonempty. -/
noncomputable def relHConvexIso {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C)
    (hne : C.Nonempty) : relH R (TopCat.of 𝔼) C (m + 1) ≅ coef R :=
  relHSuccIsoReduced R m C m ≪≫
    (reducedSphereComplIso R hC hne.some_mem (hb.subset_ball hne.some).choose_spec m).symm ≪≫
    TauCeti.reducedSingularHomologySphereIso (coef R) finrank_euclideanSpace_fin

end Convex

section Orientation

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- Every element of a module isomorphic to `R` is a multiple of the image of `1`. -/
lemma eq_smul_of_iso {M : ModuleCat.{0} R} (ψ : coef R ≅ M) (a : M) :
    a = (ψ.inv a : R) • ψ.hom (1 : R) := by
  rw [← map_smul, smul_eq_mul, mul_one, ← ConcreteCategory.comp_apply, Iso.inv_hom_id,
    ConcreteCategory.id_apply]

lemma iso_hom_one_ne_zero [Nontrivial R] {M : ModuleCat.{0} R} (ψ : coef R ≅ M) :
    ψ.hom (1 : R) ≠ 0 := by
  intro h
  have : ψ.inv (ψ.hom (1 : R)) = (1 : R) := by
    rw [← ConcreteCategory.comp_apply, Iso.hom_inv_id, ConcreteCategory.id_apply]
  rw [h, map_zero] at this
  exact zero_ne_one this

lemma convex_closedBall_nat (N : ℕ) : Convex ℝ (closedBall (0 : 𝔼) N) := convex_closedBall _ _

lemma zero_mem_closedBall_nat (N : ℕ) : (0 : 𝔼) ∈ closedBall (0 : 𝔼) N :=
  mem_closedBall_self (Nat.cast_nonneg N)

lemma singleton_zero_subset_closedBall_nat (N : ℕ) : ({0} : Set 𝔼) ⊆ closedBall (0 : 𝔼) N :=
  Set.singleton_subset_iff.2 (zero_mem_closedBall_nat N)

variable (R m) in
/-- The chosen generator `o₀ ∈ H_{m+1}(𝔼 | 0)`. -/
noncomputable def orientZero : relH R (TopCat.of 𝔼) {0} (m + 1) :=
  (relHConvexIso (convex_singleton (0 : 𝔼)) Bornology.isBounded_singleton
    (Set.singleton_nonempty 0)).inv (1 : R)

variable (R m) in
/-- `ω_N ∈ H_{m+1}(𝔼 | B̄(0, N))`, the unique class restricting to `o₀`. -/
noncomputable def orientBall (N : ℕ) : relH R (TopCat.of 𝔼) (closedBall (0 : 𝔼) N) (m + 1) :=
  have := isIso_res_convex (R := R) (convex_closedBall_nat N) (convex_singleton (0 : 𝔼))
    isBounded_closedBall (Set.singleton_nonempty 0) (singleton_zero_subset_closedBall_nat N) (m + 1)
  inv (res R (singleton_zero_subset_closedBall_nat N) (m + 1)) (orientZero R m)

lemma res_orientBall (N : ℕ) :
    res R (singleton_zero_subset_closedBall_nat N) (m + 1) (orientBall R m N) = orientZero R m := by
  rw [orientBall, ← ConcreteCategory.comp_apply, IsIso.inv_hom_id, ConcreteCategory.id_apply]

lemma res_orientBall_le {N N' : ℕ} (hN : N ≤ N') :
    res R (closedBall_subset_closedBall (Nat.cast_le.2 hN) : closedBall (0 : 𝔼) N ⊆ _) (m + 1)
      (orientBall R m N') = orientBall R m N := by
  have := isIso_res_convex (R := R) (convex_closedBall_nat N) (convex_singleton (0 : 𝔼))
    isBounded_closedBall (Set.singleton_nonempty 0) (singleton_zero_subset_closedBall_nat N) (m + 1)
  apply injective_of_isIso (res R (singleton_zero_subset_closedBall_nat (m := m) N) (m + 1))
  rw [res_orientBall, res_res_apply]
  exact res_orientBall N'

lemma exists_nat_subset_closedBall {L : Set 𝔼} (hL : Bornology.IsBounded L) :
    ∃ N : ℕ, L ⊆ closedBall (0 : 𝔼) N := by
  obtain ⟨r, hr⟩ := hL.subset_closedBall 0
  obtain ⟨N, hN⟩ := exists_nat_ge r
  exact ⟨N, hr.trans (closedBall_subset_closedBall hN)⟩

variable (R m) in
/-- **The orientation class** `o_L ∈ H_{m+1}(𝔼 | L)` of a bounded set `L`: the restriction of
`ω_N` for any `N` with `L ⊆ B̄(0, N)`. It is `0` (a junk value) for unbounded `L`. -/
noncomputable def orient (L : Set 𝔼) : relH R (TopCat.of 𝔼) L (m + 1) := by
  classical
  exact if hL : Bornology.IsBounded L then
    res R (Nat.find_spec (exists_nat_subset_closedBall hL)) (m + 1)
      (orientBall R m (Nat.find (exists_nat_subset_closedBall hL)))
  else 0

/-- `o_L` is the restriction of `ω_N` for every `N` with `L ⊆ B̄(0, N)`. -/
lemma orient_eq_res {L : Set 𝔼} {N : ℕ} (hN : L ⊆ closedBall (0 : 𝔼) N) :
    orient R m L = res R hN (m + 1) (orientBall R m N) := by
  classical
  have hL : Bornology.IsBounded L := isBounded_closedBall.subset hN
  have hle : Nat.find (exists_nat_subset_closedBall hL) ≤ N := Nat.find_min' _ hN
  rw [orient, dite_eq_left hL, ← res_orientBall_le hle, res_res_apply]

/-- `res o_L = o_{L'}` for `L' ⊆ L`, `L` bounded. -/
theorem res_orient {L L' : Set 𝔼} (hL : Bornology.IsBounded L) (h : L' ⊆ L) :
    res R h (m + 1) (orient R m L) = orient R m L' := by
  obtain ⟨N, hN⟩ := exists_nat_subset_closedBall hL
  rw [orient_eq_res hN, orient_eq_res (h.trans hN), res_res_apply]

/-- For `C` bounded, convex and nonempty, `H_{m+1}(𝔼 | C) ≅ R` with `1 ↦ o_C`. -/
noncomputable def orientIso {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C)
    (hne : C.Nonempty) : coef R ≅ relH R (TopCat.of 𝔼) C (m + 1) := by
  let N := (exists_nat_subset_closedBall hb).choose
  have hN : C ⊆ closedBall (0 : 𝔼) N := (exists_nat_subset_closedBall hb).choose_spec
  have h0 := isIso_res_convex (R := R) (convex_closedBall_nat N) (convex_singleton (0 : 𝔼))
    isBounded_closedBall (Set.singleton_nonempty 0) (singleton_zero_subset_closedBall_nat N) (m + 1)
  have hC' := isIso_res_convex (R := R) (convex_closedBall_nat N) hC isBounded_closedBall hne hN
    (m + 1)
  exact (relHConvexIso (convex_singleton (0 : 𝔼)) Bornology.isBounded_singleton
    (Set.singleton_nonempty 0)).symm ≪≫
    (asIso (res R (singleton_zero_subset_closedBall_nat N) (m + 1))).symm ≪≫
    asIso (res R hN (m + 1))

lemma orientIso_hom_one {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C)
    (hne : C.Nonempty) : (orientIso (R := R) hC hb hne).hom (1 : R) = orient R m C := by
  rw [orient_eq_res (exists_nat_subset_closedBall hb).choose_spec]
  rfl

/-- **(E2)** Every class in `H_{m+1}(𝔼 | C)`, `C` bounded convex nonempty, is a multiple of
`o_C`. -/
theorem exists_eq_smul_orient_convex {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C)
    (hne : C.Nonempty) (α : relH R (TopCat.of 𝔼) C (m + 1)) : ∃ c : R, α = c • orient R m C :=
  ⟨_, (eq_smul_of_iso (orientIso hC hb hne) α).trans (by rw [orientIso_hom_one])⟩

/-- `o_C ≠ 0` for `C` bounded convex nonempty (over a nontrivial ring). -/
theorem orient_convex_ne_zero [Nontrivial R] {C : Set 𝔼} (hC : Convex ℝ C)
    (hb : Bornology.IsBounded C) (hne : C.Nonempty) : orient R m C ≠ 0 := by
  rw [← orientIso_hom_one hC hb hne]
  exact iso_hom_one_ne_zero _

/-- `c • o_C = 0` forces `c = 0`, for `C` bounded convex nonempty. -/
theorem smul_orient_eq_zero_iff {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C)
    (hne : C.Nonempty) (c : R) : c • orient R m C = 0 ↔ c = 0 := by
  refine ⟨fun h => ?_, fun h => by rw [h, zero_smul]⟩
  have := congrArg (orientIso (R := R) hC hb hne).inv h
  rw [← orientIso_hom_one hC hb hne, ← map_smul, ← ConcreteCategory.comp_apply, Iso.hom_inv_id,
    ConcreteCategory.id_apply, map_zero, smul_eq_mul, mul_one] at this
  exact this

theorem orient_point_ne_zero [Nontrivial R] (x : 𝔼) : orient R m {x} ≠ 0 :=
  orient_convex_ne_zero (convex_singleton x) Bornology.isBounded_singleton
    (Set.singleton_nonempty x)

end Orientation

section FiniteUnions

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- `V` for a bounded convex set. -/
theorem vanishAbove_convex {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C) :
    VanishAbove R (TopCat.of 𝔼) C (m + 1) := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact vanishAbove_empty _
  · exact fun i hi => isZero_relH_convex hC hb hne (by omega)

/-- `P` for a bounded convex set. -/
theorem pointInj_convex {C : Set 𝔼} (hC : Convex ℝ C) (hb : Bornology.IsBounded C) :
    PointInj R (TopCat.of 𝔼) C (m + 1) := by
  rcases C.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact pointInj_empty _
  · intro α hα
    have := isIso_res_convex (R := R) hC (convex_singleton x) hb (Set.singleton_nonempty x)
      (Set.singleton_subset_iff.2 hx) (m + 1)
    exact injective_of_isIso _ ((hα x hx).trans (map_zero _).symm)

/-- **(E3)** `V` and `P` for finite unions of compact convex sets in `𝔼`. -/
theorem vanishAbove_pointInj_biUnion (S : Finset (Set 𝔼))
    (hS : ∀ s ∈ S, Convex ℝ s ∧ IsCompact s) :
    VanishAbove R (TopCat.of 𝔼) (⋃ s ∈ S, s) (m + 1) ∧
      PointInj R (TopCat.of 𝔼) (⋃ s ∈ S, s) (m + 1) := by
  classical
  suffices H : ∀ n : ℕ, ∀ S : Finset (Set 𝔼), S.card ≤ n → (∀ s ∈ S, Convex ℝ s ∧ IsCompact s) →
      VanishAbove R (TopCat.of 𝔼) (⋃ s ∈ S, s) (m + 1) ∧
        PointInj R (TopCat.of 𝔼) (⋃ s ∈ S, s) (m + 1) from H _ S le_rfl hS
  intro n
  induction n with
  | zero =>
    intro S hS _
    rw [Finset.card_eq_zero.1 (Nat.le_zero.1 hS)]
    simp only [Finset.notMem_empty, Set.iUnion_of_empty, Set.iUnion_empty]
    exact ⟨vanishAbove_empty _, pointInj_empty _⟩
  | succ n ih =>
    intro S hcard hS
    rcases S.eq_empty_or_nonempty with rfl | ⟨t, ht⟩
    · simp only [Finset.notMem_empty, Set.iUnion_of_empty, Set.iUnion_empty]
      exact ⟨vanishAbove_empty _, pointInj_empty _⟩
    set S' := S.erase t with hS'
    have hcard' : S'.card ≤ n := by
      rw [Finset.card_erase_of_mem ht]; omega
    have hS'' : ∀ s ∈ S', Convex ℝ s ∧ IsCompact s := fun s hs => hS s (Finset.mem_of_mem_erase hs)
    have hU : (⋃ s ∈ S, s) = t ∪ ⋃ s ∈ S', s := by
      have := Finset.set_biUnion_insert t S' (fun s => s)
      rw [hS', Finset.insert_erase ht] at this
      exact this
    have hI : t ∩ (⋃ s ∈ S', s) = ⋃ s ∈ S'.image (fun s => t ∩ s), s := by
      rw [Finset.set_biUnion_finset_image, Set.inter_iUnion₂]
    have hIcard : (S'.image (fun s => t ∩ s)).card ≤ n :=
      Finset.card_image_le.trans hcard'
    have hIS : ∀ s ∈ S'.image (fun s => t ∩ s), Convex ℝ s ∧ IsCompact s := by
      intro s hs
      obtain ⟨s', hs', rfl⟩ := Finset.mem_image.1 hs
      exact ⟨(hS t ht).1.inter (hS'' s' hs').1, (hS t ht).2.inter_right (hS'' s' hs').2.isClosed⟩
    obtain ⟨hV', hP'⟩ := ih S' hcard' hS''
    obtain ⟨hVI, -⟩ := ih _ hIcard hIS
    rw [← hI] at hVI
    have htc : IsClosed t := (hS t ht).2.isClosed
    have hUc : IsClosed (⋃ s ∈ S', s) :=
      isClosed_biUnion_finset fun s hs => (hS'' s hs).2.isClosed
    have hVt := vanishAbove_convex (R := R) (hS t ht).1 (hS t ht).2.isBounded
    have hPt := pointInj_convex (R := R) (hS t ht).1 (hS t ht).2.isBounded
    rw [hU]
    exact ⟨hVt.union htc hUc hV' hVI, hPt.union htc hUc hP' (hVI _ (by omega))⟩

end FiniteUnions

end HSFormal.Newman

end

end _Consolidated_004

-- Source: HSFormal.Newman.CompactSupport
section _Consolidated_005

@[expose] public section

/-!
# N4. Compact supports (Newman blueprint, module N4)

Throughout, `𝔼 = EuclideanSpace ℝ (Fin (m + 1))`.

* `exists_singularHomologyMap_inclusion_eq`: every singular homology class of `V` comes from a
  member of an increasing cover of `V` by relatively open sets (from TauCeti's
  `isColimitMapCoconeSingularHomology` and `Concrete.isColimit_exists_rep`).
* `ConvexCover L`: finite families of compact convex sets whose union is a neighbourhood of `L`,
  directed by reverse inclusion of the unions (`ConvexCover.isDirected`), nonempty for compact `L`,
  and exhausting `𝔼 ∖ L` (`ConvexCover.exists_notMem`).
* **(E4)** `exists_res_eq_of_isCompact`: every `α ∈ H_{i+1}(𝔼 | L)`, `L` compact, is the
  restriction of a class on a finite union of compact convex sets whose interior contains `L`.
* **(V-all)** `vanishAbove_of_isCompact`: `H_i(𝔼 | L) = 0` for `i > m + 1`, `L` compact.
* **(LCS)** `exists_locallyConstant_res`: near `w₀ ∈ L`, the restrictions of
  `β ∈ H_{m+1}(𝔼 | L)` to points are `c • o_w` for one `c`.
* `ConvexPiece X m` (chart `e`, compact convex `C ⊆ e.target`, carrier `e.symm '' C`),
  `vanishAbove_of_subset_chart` (`V` for compacta inside one chart of a Hausdorff `X`) and
  `vanishAbove_pointInj_biUnion_pieces` / `vanishAbove_pointInj_iUnion_pieces`: `V ∧ P` in degree
  `m + 1` for finite unions of chart-convex pieces of a Hausdorff space.

## Deviations from the blueprint

* (E4) is proved with the *unreduced* long exact sequence of the pair `(𝔼, 𝔼 ∖ L)`: the
  connecting map `H_{i+1}(𝔼 | L) ⟶ H_i(𝔼 ∖ L)` is injective (`singularHomologyδ_injective`, `𝔼`
  contractible), and a class `y` of `H_i(𝔼 ∖ L')` with `δ α = ι y` dies in `H_i(𝔼)`, hence comes
  from `H_{i+1}(𝔼 | L')`. This treats degree `0` uniformly, so the blueprint's separate
  "kernel of `ε`" argument is not needed.
* `ConvexPiece.carrier` names the set `e.symm '' C`; the union lemma is stated for a `Finset` of
  indices (the `Fintype` form is the corollary `vanishAbove_pointInj_iUnion_pieces`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology Metric AlgebraicTopology

namespace HSFormal.Newman

section DirectedUnion

variable {R : Type} [CommRing R]

/-- **Compact supports, surjectivity.** For an increasing family `U j` of subsets of `V`, open in
`V` and covering `V`, every singular homology class of `V` comes from some `U j`. -/
theorem exists_singularHomologyMap_inclusion_eq (n : ℕ) {Y : TopCat.{0}} {J : Type} [Preorder J]
    [IsDirected J (· ≤ ·)] [Nonempty J] {U : J → Set Y} (hU : Monotone U) {V : Set Y}
    (hUV : ∀ j, U j ⊆ V) (hopen : ∀ j, IsOpen (Subtype.val ⁻¹' U j : Set V))
    (hcover : V ⊆ ⋃ j, U j)
    (x : ((singularHomologyFunctor (ModuleCat.{0} R) n).obj (coef R)).obj (TopCat.of V)) :
    ∃ j, ∃ y : ((singularHomologyFunctor (ModuleCat.{0} R) n).obj (coef R)).obj
        (TopCat.of (U j)),
      ((singularHomologyFunctor _ n).obj (coef R)).map
        (TopCat.ofHom (ContinuousMap.inclusion (hUV j))) y = x := by
  have : PreservesFilteredColimitsOfSize.{0, 0} (forget (ModuleCat.{0} R)) :=
    preservesSmallestFilteredColimits_of_preservesFilteredColimits _
  let c : Cocone ({ obj j := TopCat.of (U j)
                    map f := TopCat.ofHom (ContinuousMap.inclusion (hU f.le)) } : J ⥤ TopCat.{0}) :=
    { pt := TopCat.of V, ι := { app j := TopCat.ofHom (ContinuousMap.inclusion (hUV j)) } }
  have hK (K : Set c.pt) (hK : IsCompact K) : ∃ j, K ⊆ Set.range (c.ι.app j) := by
    obtain ⟨j, hj⟩ := hK.elim_directed_cover (fun j ↦ (Subtype.val ⁻¹' U j : Set V)) hopen
      (fun x _ ↦ Set.mem_iUnion.2 (Set.mem_iUnion.1 (hcover x.2) : ∃ j, x.1 ∈ U j))
      (Monotone.directed_le fun _ _ h ↦ Set.preimage_mono (hU h))
    exact ⟨j, fun x hx ↦ ⟨⟨x.1, hj hx⟩, rfl⟩⟩
  exact Concrete.isColimit_exists_rep _
    (TauCeti.isColimitMapCoconeSingularHomology (coef R) n c
      (fun j ↦ IsEmbedding.inclusion (hUV j)) hK) x

end DirectedUnion

section Covers

variable {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- Finite families of compact convex sets whose union is a neighbourhood of `L`. -/
def ConvexCover (L : Set 𝔼) : Type :=
  {S : Finset (Set 𝔼) // (∀ s ∈ S, Convex ℝ s ∧ IsCompact s) ∧ L ⊆ interior (⋃ s ∈ S, s)}

variable {L : Set (EuclideanSpace ℝ (Fin (m + 1)))}

/-- The union of a convex cover. -/
def ConvexCover.carrier (S : ConvexCover L) : Set 𝔼 := ⋃ s ∈ S.1, s

/-- Ordered by reverse inclusion of the unions. -/
instance ConvexCover.instPreorder : Preorder (ConvexCover L) := Preorder.lift fun S => OrderDual.toDual S.carrier

lemma ConvexCover.le_iff {S T : ConvexCover L} : S ≤ T ↔ T.carrier ⊆ S.carrier := Iff.rfl

lemma ConvexCover.isClosed_carrier (S : ConvexCover L) : IsClosed S.carrier :=
  isClosed_biUnion_finset fun s hs => (S.2.1 s hs).2.isClosed

lemma ConvexCover.subset_carrier (S : ConvexCover L) : L ⊆ S.carrier :=
  S.2.2.trans interior_subset

lemma ConvexCover.nonempty (hL : IsCompact L) : Nonempty (ConvexCover L) := by
  obtain ⟨r, hr⟩ := hL.isBounded.subset_ball (0 : 𝔼)
  refine ⟨⟨{closedBall 0 r}, by simpa using ⟨convex_closedBall _ _, isCompact_closedBall _ _⟩, ?_⟩⟩
  simp only [Finset.mem_singleton, Set.iUnion_iUnion_eq_left]
  exact hr.trans (interior_maximal ball_subset_closedBall isOpen_ball)

instance ConvexCover.isDirected : IsDirected (ConvexCover L) (· ≤ ·) := by
  classical
  refine ⟨fun S T => ?_⟩
  let W : Finset (Set 𝔼) := (S.1 ×ˢ T.1).image fun p => p.1 ∩ p.2
  have hW : (⋃ w ∈ W, w) = S.carrier ∩ T.carrier := by
    ext z
    simp only [W, ConvexCover.carrier, Set.mem_iUnion, Finset.mem_image, Finset.mem_product, Set.mem_inter_iff,
      exists_prop]
    constructor
    · rintro ⟨w, ⟨⟨s, t⟩, ⟨hs, ht⟩, rfl⟩, hzs, hzt⟩
      exact ⟨⟨s, hs, hzs⟩, ⟨t, ht, hzt⟩⟩
    · rintro ⟨⟨s, hs, hzs⟩, ⟨t, ht, hzt⟩⟩
      exact ⟨s ∩ t, ⟨⟨s, t⟩, ⟨hs, ht⟩, rfl⟩, hzs, hzt⟩
  have hWc : ∀ w ∈ W, Convex ℝ w ∧ IsCompact w := by
    intro w hw
    obtain ⟨⟨s, t⟩, hst, rfl⟩ := Finset.mem_image.1 hw
    obtain ⟨hs, ht⟩ := Finset.mem_product.1 hst
    exact ⟨(S.2.1 s hs).1.inter (T.2.1 t ht).1, (S.2.1 s hs).2.inter_right (T.2.1 t ht).2.isClosed⟩
  refine ⟨⟨W, hWc, ?_⟩, ?_, ?_⟩
  · rw [hW]
    exact interior_maximal (Set.inter_subset_inter interior_subset interior_subset)
      (isOpen_interior.inter isOpen_interior) |>.trans' fun z hz => ⟨S.2.2 hz, T.2.2 hz⟩
  · show (⋃ w ∈ W, w) ⊆ S.carrier
    rw [hW]; exact Set.inter_subset_left
  · show (⋃ w ∈ W, w) ⊆ T.carrier
    rw [hW]; exact Set.inter_subset_right

/-- Every point outside the compact set `L` lies outside some convex cover of `L`. -/
lemma ConvexCover.exists_notMem (hL : IsCompact L) {z : 𝔼} (hz : z ∉ L) :
    ∃ S : ConvexCover L, z ∉ S.carrier := by
  classical
  rcases L.eq_empty_or_nonempty with rfl | hne
  · exact ⟨⟨∅, by simp, by simp⟩, by simp [ConvexCover.carrier]⟩
  have hd : 0 < infDist z L := (hL.isClosed.notMem_iff_infDist_pos hne).1 hz
  set r := infDist z L / 2 with hr
  have hr0 : 0 < r := by positivity
  obtain ⟨t, htL, hcov⟩ := hL.elim_nhds_subcover (fun x => ball x r)
    (fun x _ => ball_mem_nhds x hr0)
  refine ⟨⟨t.image fun x => closedBall x r, ?_, ?_⟩, ?_⟩
  · intro s hs
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hs
    exact ⟨convex_closedBall _ _, isCompact_closedBall _ _⟩
  · refine hcov.trans (interior_maximal ?_ (isOpen_biUnion fun _ _ => isOpen_ball))
    rw [Finset.set_biUnion_finset_image]
    exact Set.iUnion₂_mono fun x _ => ball_subset_closedBall
  · simp only [ConvexCover.carrier, Finset.set_biUnion_finset_image, Set.mem_iUnion, mem_closedBall,
      not_exists, not_le]
    intro x hx
    have := infDist_le_dist_of_mem (htL x hx) (x := z)
    linarith

end Covers

section E4

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- The connecting map `H_{i+1}(𝔼 | L) ⟶ H_i(𝔼 ∖ L)` is injective (`𝔼` is contractible). -/
lemma singularHomologyδ_injective (L : Set 𝔼) (i : ℕ) :
    Function.Injective ((TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ).singularHomologyδ
      (coef R) (i + 1) i) := by
  let P := TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ
  have hex := P.singularHomology_exact_relative (coef R) (i + 1) i
  have hZ : IsZero ((TopPair.toSSetPair.obj P).right.homology (coef R) (i + 1)) :=
    TauCeti.isZero_singularHomologyFunctor_of_contractibleSpace (coef R) (TopCat.of 𝔼)
      (Nat.succ_ne_zero i)
  have : Mono (P.singularHomologyδ (coef R) (i + 1) i) := hex.mono_g (hZ.eq_of_src _ _)
  exact (ModuleCat.mono_iff_injective _).1 this

/-- **(E4) Compact supports.** Every class of `H_{i+1}(𝔼 | L)`, `L` compact, is the restriction
of a class of `H_{i+1}(𝔼 | L')` for a finite union `L'` of compact convex sets with
`L ⊆ interior L'`. -/
theorem exists_res_eq_of_isCompact {L : Set 𝔼} (hL : IsCompact L) {i : ℕ}
    (α : relH R (TopCat.of 𝔼) L (i + 1)) :
    ∃ S : Finset (Set 𝔼), ∃ _ : ∀ s ∈ S, Convex ℝ s ∧ IsCompact s,
      ∃ hLS : L ⊆ interior (⋃ s ∈ S, s), ∃ β : relH R (TopCat.of 𝔼) (⋃ s ∈ S, s) (i + 1),
        res R (hLS.trans interior_subset) (i + 1) β = α := by
  have := ConvexCover.nonempty hL
  let F := (singularHomologyFunctor (ModuleCat.{0} R) i).obj (coef R)
  let P := TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ
  have hmono : Monotone fun S : ConvexCover L => S.carrierᶜ :=
    fun S T hST => Set.compl_subset_compl.2 hST
  have hUV : ∀ S : ConvexCover L, S.carrierᶜ ⊆ Lᶜ := fun S =>
    Set.compl_subset_compl.2 S.subset_carrier
  have hopen : ∀ S : ConvexCover L, IsOpen (Subtype.val ⁻¹' S.carrierᶜ : Set ↥Lᶜ) := fun S =>
    S.isClosed_carrier.isOpen_compl.preimage continuous_subtypeVal
  have hcover : Lᶜ ⊆ ⋃ S : ConvexCover L, S.carrierᶜ := fun z hz => by
    obtain ⟨S, hS⟩ := ConvexCover.exists_notMem hL hz
    exact Set.mem_iUnion.2 ⟨S, hS⟩
  let δL := P.singularHomologyδ (coef R) (i + 1) i rfl
  let x := δL α
  let x' : F.obj (TopCat.of ↥Lᶜ) := x
  obtain ⟨S, y, hy⟩ := exists_singularHomologyMap_inclusion_eq (R := R) i (Y := TopCat.of 𝔼)
    (V := Lᶜ) hmono hUV hopen hcover x'
  let PS := TopPair.ofSubset (X := TopCat.of 𝔼) S.carrierᶜ
  -- `y` dies in `𝔼`, hence comes from `H_{i+1}(𝔼 | S.carrier)`.
  have hfac : TopCat.ofHom (ContinuousMap.inclusion (hUV S)) ≫ P.map = PS.map := rfl
  have hPx : F.map P.map x' = 0 := by
    have h0 : δL ≫ F.map P.map = 0 := P.singularHomologyδ_comp (coef R) (i + 1) i
    exact ConcreteCategory.congr_hom h0 α
  have hy0 : F.map PS.map y = 0 := by
    have e : F.map PS.map = F.map (TopCat.ofHom (ContinuousMap.inclusion (hUV S))) ≫
        F.map P.map :=
      F.map_comp (TopCat.ofHom (ContinuousMap.inclusion (hUV S))) P.map
    refine (ConcreteCategory.congr_hom e y).trans ?_
    change F.map P.map (F.map (TopCat.ofHom (ContinuousMap.inclusion (hUV S))) y) = 0
    rw [hy]
    exact hPx
  have hexS := PS.singularHomology_exact_subspace (coef R) (i + 1) i
  obtain ⟨β, hβ⟩ := (ShortComplex.moduleCat_exact_iff _).1 hexS y hy0
  refine ⟨S.1, S.2.1, S.2.2, β, ?_⟩
  -- naturality of `δ` along `(𝔼, 𝔼 ∖ S.carrier) ⟶ (𝔼, 𝔼 ∖ L)`
  apply singularHomologyδ_injective (R := R) L i
  have hnat := TopPair.singularHomologyδ_naturality (coef R)
    (TopPair.ofSubsetMap (𝟙 (TopCat.of 𝔼)) (mapsTo_compl_of (𝟙 (TopCat.of 𝔼))
      (L := S.carrier) (L' := L) fun _ hx => S.subset_carrier hx)) (i + 1) i
  refine (ConcreteCategory.congr_hom hnat β).symm.trans ?_
  change F.map (TopCat.ofHom (ContinuousMap.inclusion (hUV S)))
    (PS.singularHomologyδ (coef R) (i + 1) i rfl β) = x'
  have hβ' : PS.singularHomologyδ (coef R) (i + 1) i rfl β = y := hβ
  rw [hβ']
  exact hy

/-- **(V-all)** `H_i(𝔼 | L) = 0` for `i > m + 1` and every compact `L`. -/
theorem vanishAbove_of_isCompact {L : Set 𝔼} (hL : IsCompact L) :
    VanishAbove R (TopCat.of 𝔼) L (m + 1) := by
  intro i hi
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
  refine isZero_of_forall_eq_zero fun α => ?_
  obtain ⟨S, hS, hLS, β, rfl⟩ := exists_res_eq_of_isCompact hL α
  rw [eq_zero_of_isZero ((vanishAbove_pointInj_biUnion S hS).1 (k + 1) hi) β, map_zero]

/-- **(LCS) Local constancy of sections.** For `β ∈ H_{m+1}(𝔼 | L)`, `L` compact, and `w₀ ∈ L`,
the restrictions of `β` to the points of `L` near `w₀` are a common multiple of the orientation
classes. -/
theorem exists_locallyConstant_res {L : Set 𝔼} (hL : IsCompact L)
    (β : relH R (TopCat.of 𝔼) L (m + 1)) {w₀ : 𝔼} (hw₀ : w₀ ∈ L) :
    ∃ t > 0, ∃ c : R, ∀ w (hw : w ∈ L), dist w w₀ < t →
      res R (Set.singleton_subset_iff.2 hw) (m + 1) β = c • orient R m {w} := by
  obtain ⟨S, hS, hLS, β', rfl⟩ := exists_res_eq_of_isCompact hL β
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior w₀ (hLS hw₀)
  have hD : closedBall w₀ (ε / 2) ⊆ ⋃ s ∈ S, s :=
    (closedBall_subset_ball (by linarith)).trans (hball.trans interior_subset)
  obtain ⟨c, hc⟩ := exists_eq_smul_orient_convex (R := R) (convex_closedBall w₀ (ε / 2))
    isBounded_closedBall (nonempty_closedBall.2 (by linarith)) (res R hD (m + 1) β')
  refine ⟨ε / 2, by linarith, c, fun w hw hww => ?_⟩
  have hwD : {w} ⊆ closedBall w₀ (ε / 2) := Set.singleton_subset_iff.2 (le_of_lt hww)
  calc res R _ (m + 1) (res R _ (m + 1) β')
      = res R (hwD.trans hD) (m + 1) β' := res_res_apply _ _ _ _
    _ = res R hwD (m + 1) (res R hD (m + 1) β') := (res_res_apply hD hwD _ β').symm
    _ = c • orient R m {w} := by rw [hc, map_smul, res_orient isBounded_closedBall]

end E4

section Pieces

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- `V` for compacta inside a chart (by (V-all) and chart transport). -/
theorem vanishAbove_of_subset_chart {X : TopCat.{0}} [T2Space X]
    (e : OpenPartialHomeomorph X (EuclideanSpace ℝ (Fin (m + 1)))) {K : Set X} (hK : IsCompact K)
    (hKs : K ⊆ e.source) : VanishAbove R X K (m + 1) := by
  have hC : IsCompact (e '' K) := hK.image_of_continuousOn (e.continuousOn.mono hKs)
  have hCt : e '' K ⊆ e.target := e.mapsTo.image_subset.trans' (Set.image_mono hKs)
  have := (vanishAbove_chart_iff (R := R) e hC hCt).1 (vanishAbove_of_isCompact hC)
  have hKK : e.symm '' (e '' K) = K := e.toPartialEquiv.symm_image_image_of_subset_source hKs
  rwa [hKK] at this

/-- A *chart-convex piece* of `X`: the image `e.symm '' C` of a compact convex `C ⊆ e.target`
under the inverse of a chart `e`. -/
structure ConvexPiece (X : TopCat.{0}) (m : ℕ) where
  /-- the chart -/
  e : OpenPartialHomeomorph X (EuclideanSpace ℝ (Fin (m + 1)))
  /-- the convex set, in chart coordinates -/
  C : Set (EuclideanSpace ℝ (Fin (m + 1)))
  convex : Convex ℝ C
  compact : IsCompact C
  subset : C ⊆ e.target

/-- The subset `e.symm '' C` of `X` carried by a chart-convex piece. -/
def ConvexPiece.carrier {X : TopCat.{0}} (P : ConvexPiece X m) : Set X := P.e.symm '' P.C

lemma ConvexPiece.isCompact_carrier {X : TopCat.{0}} (P : ConvexPiece X m) :
    IsCompact P.carrier :=
  P.compact.image_of_continuousOn (P.e.continuousOn_symm.mono P.subset)

lemma ConvexPiece.carrier_subset_source {X : TopCat.{0}} (P : ConvexPiece X m) :
    P.carrier ⊆ P.e.source := by
  rintro _ ⟨c, hc, rfl⟩
  exact P.e.map_target (P.subset hc)

/-- **(CT) `V ∧ P` for finite unions of chart-convex pieces** of a Hausdorff space. -/
theorem vanishAbove_pointInj_biUnion_pieces {X : TopCat.{0}} [T2Space X] {ι : Type*}
    (S : Finset ι) (P : ι → ConvexPiece X m) :
    VanishAbove R X (⋃ j ∈ S, (P j).carrier) (m + 1) ∧
      PointInj R X (⋃ j ∈ S, (P j).carrier) (m + 1) := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, Set.iUnion_of_empty, Set.iUnion_empty]
    exact ⟨vanishAbove_empty _, pointInj_empty _⟩
  | insert a S ha ih =>
    rw [Finset.set_biUnion_insert]
    have hV₁ : VanishAbove R X (P a).carrier (m + 1) :=
      (vanishAbove_chart_iff (P a).e (P a).compact (P a).subset).1
        (vanishAbove_convex (P a).convex (P a).compact.isBounded)
    have hP₁ : PointInj R X (P a).carrier (m + 1) :=
      (pointInj_chart_iff (P a).e (P a).compact (P a).subset).1
        (pointInj_convex (P a).convex (P a).compact.isBounded)
    have hc₁ : IsClosed (P a).carrier := (P a).isCompact_carrier.isClosed
    have hc₂ : IsClosed (⋃ j ∈ S, (P j).carrier) :=
      isClosed_biUnion_finset fun j _ => (P j).isCompact_carrier.isClosed
    have hVI : VanishAbove R X ((P a).carrier ∩ ⋃ j ∈ S, (P j).carrier) (m + 1) :=
      vanishAbove_of_subset_chart (P a).e ((P a).isCompact_carrier.inter_right hc₂)
        (Set.inter_subset_left.trans (P a).carrier_subset_source)
    exact ⟨hV₁.union hc₁ hc₂ ih.1 hVI, hP₁.union hc₁ hc₂ ih.2 (hVI _ (by omega))⟩

/-- The `Fintype`-indexed form of `vanishAbove_pointInj_biUnion_pieces`. -/
theorem vanishAbove_pointInj_iUnion_pieces {X : TopCat.{0}} [T2Space X] {ι : Type*} [Fintype ι]
    (P : ι → ConvexPiece X m) :
    VanishAbove R X (⋃ j, (P j).carrier) (m + 1) ∧ PointInj R X (⋃ j, (P j).carrier) (m + 1) := by
  have := vanishAbove_pointInj_biUnion_pieces (R := R) Finset.univ P
  simpa only [Finset.mem_univ, Set.iUnion_true] using this

end Pieces

end HSFormal.Newman

end

end _Consolidated_005

-- Source: HSFormal.Newman.Degree
section _Consolidated_006

@[expose] public section

/-!
# N5. Local degree (Newman blueprint, module N5)

Throughout, `𝔼 = EuclideanSpace ℝ (Fin (m + 1))`, `W ⊆ 𝔼` is open and coefficients are a
commutative ring `R` (`R = ZMod p` in the application).

* `orientOn R hW hK ∈ H_{m+1}(W | K)` for compact `K ⊆ W`: the preimage of `o_K` under the
  excision isomorphism (`isIso_push_incl_image`); `push_incl_orientOn(_of_subset)`,
  `res_orientOn`, and naturality in `W` (`push_openIncl_orientOn`); `vanishAbove_of_isOpen`
  (`V` for compacta of `W`) and `pointInj_of_isOpen_of_finite` (`P` for finite subsets of `W`,
  e.g. orbits in step T4).
* `degree R hW A hA y hK ∈ R` (`hK : IsCompact {w : W | A w = y}`), characterised by
  `degree_spec : A_*(o^W_K) = deg • o_y`; it can be computed on any compact `K ⊇ A⁻¹ y`
  (`push_orientOn_eq_degree_smul`, `degree_eq_of_push`).
* **(D-loc)** `degree_congr_open` (with `isCompact_fibre_of_subset` for the compactness side
  condition), **(D-id)** `degree_id`, `degree_eq_one_of_straightLine` (degree one through the
  straight-line homotopy, via `push_eq_of_homotopy`), **(DEG1)** `degree_eq_one_of_segment`,
  **(SEG)** `degree_eq_of_segment`.
* `ldeg R hW h hc hinj w hw = deg(h, W, h w)` for `h` continuous and injective on `W`;
  **(LD1)** `ldeg_eq_one_of_dist_le`, local constancy `ldeg_eventually_eq` and **(LOC)**
  `ldeg_eq_of_isPreconnected`.

## Deviations from the blueprint

* `ldeg_eq_of_isPreconnected` does not need `S` open; `ldeg_eq_one_of_dist_le` takes the
  membership `hw : w ∈ W` explicitly.
* `degree_congr_open` takes the compactness of the smaller fibre as an argument (any proof; see
  `isCompact_fibre_of_subset`), so that both sides are stated with the blueprint's `degree`.
* Engineering note: never write the local notation `𝔼` inside a `variable` command (the binder
  silently elaborates to error-typed terms, causing timeouts); spell out
  `EuclideanSpace ℝ (Fin (m + 1))` there. Avoid defeq checks that unfold `closedBall` membership
  on `𝔼` (use `Set.mem_preimage.2` and `mem_closedBall.2` explicitly).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology Metric

namespace HSFormal.Newman

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

section OrientOn

variable {W : Set (EuclideanSpace ℝ (Fin (m + 1)))}

lemma incl_mem_image_iff {K : Set W} (x : TopCat.of W) :
    incl (X := TopCat.of 𝔼) W x ∈ Subtype.val '' K ↔ x ∈ K :=
  ⟨fun ⟨k, hk, hkx⟩ => (Subtype.ext hkx : k = x) ▸ hk, fun hx => ⟨x, hx, rfl⟩⟩

/-- For `K ⊆ W` compact, `W` open, the inclusion induces `H_i(W | K) ≅ H_i(𝔼 | K)` (excision). -/
lemma isIso_push_incl_image (hW : IsOpen W) {K : Set W} (hK : IsCompact K) (i : ℕ) :
    IsIso (push R (incl (X := TopCat.of 𝔼) W) (L := K) (L' := Subtype.val '' K)
      (fun x => (incl_mem_image_iff x).1) i) :=
  isIso_push_of_isOpenEmbedding (isOpenEmbedding_incl hW) _ (fun x => (incl_mem_image_iff x).2)
    (hK.image continuous_subtypeVal).isClosed (by rintro _ ⟨k, -, rfl⟩; exact ⟨k, rfl⟩) i

variable (R) in
/-- `o^W_K ∈ H_{m+1}(W | K)`, the class corresponding to `o_K` under excision. -/
noncomputable def orientOn (hW : IsOpen W) {K : Set W} (hK : IsCompact K) :
    relH R (TopCat.of W) K (m + 1) :=
  have := isIso_push_incl_image (R := R) hW hK (m + 1)
  inv (push R (incl (X := TopCat.of 𝔼) W) (L := K) (L' := Subtype.val '' K)
      (fun x => (incl_mem_image_iff x).1) (m + 1)) (orient R m (Subtype.val '' K))

lemma push_incl_orientOn (hW : IsOpen W) {K : Set W} (hK : IsCompact K) :
    push R (incl (X := TopCat.of 𝔼) W) (L := K) (L' := Subtype.val '' K)
      (fun x => (incl_mem_image_iff x).1) (m + 1) (orientOn R hW hK) =
      orient R m (Subtype.val '' K) := by
  have := isIso_push_incl_image (R := R) hW hK (m + 1)
  rw [orientOn, ← ConcreteCategory.comp_apply, IsIso.inv_hom_id, ConcreteCategory.id_apply]

/-- The image of `o^W_K` in `H_{m+1}(𝔼 | L')`, for `L' ⊆ K`, is `o_{L'}`. -/
lemma push_incl_orientOn_of_subset (hW : IsOpen W) {K : Set W} (hK : IsCompact K)
    {L' : Set 𝔼} (h : ∀ x : TopCat.of W, incl (X := TopCat.of 𝔼) W x ∈ L' → x ∈ K)
    (hL' : L' ⊆ Subtype.val '' K) :
    push R (incl (X := TopCat.of 𝔼) W) h (m + 1) (orientOn R hW hK) = orient R m L' := by
  calc push R (incl (X := TopCat.of 𝔼) W) h (m + 1) (orientOn R hW hK)
      = res R hL' (m + 1) (push R (incl (X := TopCat.of 𝔼) W) (L := K)
          (L' := Subtype.val '' K) (fun x => (incl_mem_image_iff x).1) (m + 1)
          (orientOn R hW hK)) :=
        (push_push_apply (L' := Subtype.val '' K) (L'' := L') (incl (X := TopCat.of 𝔼) W)
          (𝟙 (TopCat.of 𝔼)) (incl (X := TopCat.of 𝔼) W) (Category.comp_id _)
          (fun x => (incl_mem_image_iff x).1) (fun _ hy => hL' hy) h (m + 1)
          (orientOn R hW hK)).symm
    _ = res R hL' (m + 1) (orient R m (Subtype.val '' K)) := by rw [push_incl_orientOn]
    _ = orient R m L' := res_orient (hK.image continuous_subtypeVal).isBounded hL'

/-- Injectivity of the excision map, in the form used to identify classes on `W`. -/
lemma push_incl_image_injective (hW : IsOpen W) {K : Set W} (hK : IsCompact K) (i : ℕ) :
    Function.Injective (push R (incl (X := TopCat.of 𝔼) W) (L := K) (L' := Subtype.val '' K)
      (fun x => (incl_mem_image_iff x).1) i) :=
  have := isIso_push_incl_image (R := R) hW hK i
  injective_of_isIso _

/-- `res o^W_K = o^W_{K'}` for `K' ⊆ K`. -/
lemma res_orientOn (hW : IsOpen W) {K K' : Set W} (hK : IsCompact K) (hK' : IsCompact K')
    (h : K' ⊆ K) : res R h (m + 1) (orientOn R hW hK) = orientOn R hW hK' := by
  apply push_incl_image_injective (R := R) hW hK' (m + 1)
  rw [push_incl_orientOn hW hK']
  refine (push_push_apply (L' := K') (L'' := Subtype.val '' K') (𝟙 (TopCat.of W))
    (incl (X := TopCat.of 𝔼) W) (incl (X := TopCat.of 𝔼) W) (Category.id_comp _)
    (fun _ hx => h hx) (fun x => (incl_mem_image_iff x).1)
    (fun x hx => h ((incl_mem_image_iff x).1 hx)) (m + 1) (orientOn R hW hK)).trans ?_
  exact push_incl_orientOn_of_subset hW hK _ (Set.image_mono h)

/-- `V` in degree `m + 1` for compacta in an open `W ⊆ 𝔼`. -/
theorem vanishAbove_of_isOpen (hW : IsOpen W) {K : Set W} (hK : IsCompact K) :
    VanishAbove R (TopCat.of W) K (m + 1) :=
  (vanishAbove_iff_of_isOpenEmbedding (f := incl (X := TopCat.of 𝔼) W) (L := K)
    (L' := Subtype.val '' K) (isOpenEmbedding_incl hW) incl_mem_image_iff
    (hK.image continuous_subtypeVal).isClosed
    (by rintro _ ⟨k, -, rfl⟩; exact ⟨k, rfl⟩)).2
    (vanishAbove_of_isCompact (hK.image continuous_subtypeVal))

/-- `P` in degree `m + 1` for finite subsets of an open `W ⊆ 𝔼` (used for orbits, T4). -/
theorem pointInj_of_isOpen_of_finite (hW : IsOpen W) {K : Set W} (hK : K.Finite) :
    PointInj R (TopCat.of W) K (m + 1) := by
  classical
  have hKi : (Subtype.val '' K).Finite := hK.image _
  have hP := (vanishAbove_pointInj_biUnion (R := R) (hKi.toFinset.image fun x => {x})
    (by
      intro s hs
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hs
      exact ⟨convex_singleton x, isCompact_singleton⟩)).2
  have hU : (⋃ s ∈ hKi.toFinset.image (fun x : 𝔼 => ({x} : Set 𝔼)), s) = Subtype.val '' K := by
    rw [Finset.set_biUnion_finset_image]
    ext z
    simp
  rw [hU] at hP
  exact (pointInj_iff_of_isOpenEmbedding (f := incl (X := TopCat.of 𝔼) W) (L := K)
    (L' := Subtype.val '' K) (isOpenEmbedding_incl hW) incl_mem_image_iff
    (hK.isCompact.image continuous_subtypeVal).isClosed
    (by rintro _ ⟨k, -, rfl⟩; exact ⟨k, rfl⟩)).2 hP

end OrientOn

section Degree

variable {W : Set (EuclideanSpace ℝ (Fin (m + 1)))}

/-- `A|W` as a morphism `W ⟶ 𝔼` of `TopCat`. -/
noncomputable def restrictHom (A : 𝔼 → 𝔼) (hA : ContinuousOn A W) :
    TopCat.of W ⟶ TopCat.of 𝔼 :=
  TopCat.ofHom ⟨W.domRestrict A, hA.domRestrict⟩

@[simp]
lemma restrictHom_apply {A : 𝔼 → 𝔼} {hA : ContinuousOn A W} (x : TopCat.of W) :
    restrictHom A hA x = A x.1 := rfl

variable (R) in
/-- **The local degree** `deg(A, W, y) ∈ R`, defined by `A_*(o^W_K) = deg • o_y` in
`H_{m+1}(𝔼 | y)`, where `K = A⁻¹(y) ∩ W` is assumed compact. -/
noncomputable def degree (hW : IsOpen W) (A : 𝔼 → 𝔼) (hA : ContinuousOn A W) (y : 𝔼)
    (hK : IsCompact {w : W | A w = y}) : R :=
  (exists_eq_smul_orient_convex (R := R) (convex_singleton y) Bornology.isBounded_singleton
    (Set.singleton_nonempty y) (push R (restrictHom A hA) (L := {w : W | A w = y}) (L' := {y})
      (fun _ hw => Set.mem_singleton_iff.1 hw) (m + 1) (orientOn R hW hK))).choose

variable {hW : IsOpen W} {A : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
  {hA : ContinuousOn A W} {y : EuclideanSpace ℝ (Fin (m + 1))}

theorem degree_spec (hK : IsCompact {w : W | A w = y}) :
    push R (restrictHom A hA) (L := {w : W | A w = y}) (L' := {y})
      (fun _ hw => Set.mem_singleton_iff.1 hw) (m + 1) (orientOn R hW hK) =
      degree R hW A hA y hK • orient R m {y} :=
  (exists_eq_smul_orient_convex (R := R) (convex_singleton y) Bornology.isBounded_singleton
    (Set.singleton_nonempty y) (push R (restrictHom A hA) (L := {w : W | A w = y}) (L' := {y})
      (fun _ hw => Set.mem_singleton_iff.1 hw) (m + 1) (orientOn R hW hK))).choose_spec

lemma smul_orient_singleton_injective {c c' : R} (y : 𝔼)
    (h : c • orient R m {y} = c' • orient R m {y}) : c = c' := by
  rw [← sub_eq_zero, ← smul_orient_eq_zero_iff (convex_singleton y) Bornology.isBounded_singleton
    (Set.singleton_nonempty y), sub_smul, h, sub_self]

/-- The degree can be computed from any compact `K ⊇ A⁻¹(y) ∩ W`. -/
theorem push_orientOn_eq_degree_smul (hK : IsCompact {w : W | A w = y}) {K : Set W}
    (hK' : IsCompact K) (hsub : ∀ w : W, A w = y → w ∈ K) :
    push R (restrictHom A hA) (L := K) (L' := {y}) (fun w hw => hsub w hw) (m + 1)
      (orientOn R hW hK') = degree R hW A hA y hK • orient R m {y} := by
  rw [← degree_spec hK, ← res_orientOn hW hK' hK (fun w hw => hsub w hw)]
  exact (push_push_apply (L' := {w : W | A w = y}) (L'' := {y}) (𝟙 (TopCat.of W))
    (restrictHom A hA) (restrictHom A hA) (Category.id_comp _) (fun w hw => hsub w hw)
    (fun _ hw => Set.mem_singleton_iff.1 hw) (fun w hw => hsub w hw) (m + 1)
    (orientOn R hW hK')).symm

/-- Characterisation of the degree through any compact `K ⊇ A⁻¹(y) ∩ W`. -/
theorem degree_eq_of_push (hK : IsCompact {w : W | A w = y}) {K : Set W} (hK' : IsCompact K)
    (hsub : ∀ w : W, A w = y → w ∈ K) {c : R}
    (h : push R (restrictHom A hA) (L := K) (L' := {y}) (fun w hw => hsub w hw) (m + 1)
      (orientOn R hW hK') = c • orient R m {y}) : degree R hW A hA y hK = c :=
  smul_orient_singleton_injective y ((push_orientOn_eq_degree_smul hK hK' hsub).symm.trans h)

/-- The inclusion `W' ⟶ W` of open subsets of `𝔼`. -/
abbrev openIncl {W' W : Set (EuclideanSpace ℝ (Fin (m + 1)))} (h : W' ⊆ W) :
    TopCat.of W' ⟶ TopCat.of W :=
  TopCat.ofHom (ContinuousMap.inclusion h)

omit [CommRing R] in
lemma openIncl_comp_incl {W' : Set 𝔼} (h : W' ⊆ W) :
    openIncl h ≫ incl (X := TopCat.of 𝔼) W = incl (X := TopCat.of 𝔼) W' := rfl

omit [CommRing R] in
lemma openIncl_comp_restrictHom {W' : Set 𝔼} (h : W' ⊆ W) :
    openIncl h ≫ restrictHom A hA = restrictHom A (hA.mono h) := rfl

/-- Naturality of `o^W_K` in `W`: the inclusion `W' ⊆ W` carries `o^{W'}_{K'}` to `o^W_K` when
`K'` and `K` are the same subset of `𝔼`. -/
lemma push_openIncl_orientOn {W' : Set 𝔼} (hW' : IsOpen W') (hW : IsOpen W) (hWW : W' ⊆ W)
    {K' : Set W'} {K : Set W} (hK' : IsCompact K') (hK : IsCompact K)
    (himg : Subtype.val '' K' = Subtype.val '' K) (h : ∀ x, openIncl hWW x ∈ K → x ∈ K') :
    push R (openIncl hWW) h (m + 1) (orientOn R hW' hK') = orientOn R hW hK := by
  apply push_incl_image_injective (R := R) hW hK (m + 1)
  rw [push_incl_orientOn hW hK]
  refine (push_push_apply (L' := K) (L'' := Subtype.val '' K) (openIncl hWW)
    (incl (X := TopCat.of 𝔼) W) (incl (X := TopCat.of 𝔼) W') (openIncl_comp_incl hWW) h
    (fun x => (incl_mem_image_iff x).1) (fun x hx => h x ((incl_mem_image_iff _).1 hx)) (m + 1)
    (orientOn R hW' hK')).trans ?_
  exact push_incl_orientOn_of_subset hW' hK' _ himg.symm.le

/-- Fibres over `y` in an open `W' ⊆ W` containing the fibre in `W` are compact. -/
lemma isCompact_fibre_of_subset {W' : Set 𝔼} (hWW : W' ⊆ W)
    (hfib : ∀ w ∈ W, A w = y → w ∈ W') (hK : IsCompact {w : W | A w = y}) :
    IsCompact {w : W' | A w = y} := by
  have hemb : IsEmbedding (Set.inclusion hWW) := IsEmbedding.inclusion hWW
  rw [hemb.isCompact_iff]
  convert hK using 1
  ext w
  constructor
  · rintro ⟨w', hw', rfl⟩; exact hw'
  · intro hw; exact ⟨⟨w.1, hfib w.1 w.2 hw⟩, hw, rfl⟩

/-- **(D-loc)** The degree only depends on a neighbourhood of the fibre. -/
theorem degree_congr_open {W' : Set 𝔼} (hW' : IsOpen W') (hWW : W' ⊆ W)
    (hK : IsCompact {w : W | A w = y}) (hK' : IsCompact {w : W' | A w = y})
    (hfib : ∀ w ∈ W, A w = y → w ∈ W') :
    degree R hW' A (hA.mono hWW) y hK' = degree R hW A hA y hK := by
  refine degree_eq_of_push hK' hK' (fun _ hw => hw) ?_
  refine (push_push_apply (L' := {w : W | A w = y}) (L'' := {y}) (openIncl hWW)
    (restrictHom A hA) (restrictHom A (hA.mono hWW)) (openIncl_comp_restrictHom hWW)
    (fun _ hw => hw) (fun _ hw => Set.mem_singleton_iff.1 hw)
    (fun _ hw => Set.mem_singleton_iff.1 hw) (m + 1) (orientOn R hW' hK')).symm.trans ?_
  have himg : Subtype.val '' {w : W' | A w = y} = Subtype.val '' {w : W | A w = y} := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩; exact ⟨⟨w.1, hWW w.2⟩, hw, rfl⟩
    · rintro ⟨w, hw, rfl⟩; exact ⟨⟨w.1, hfib w.1 w.2 hw⟩, hw, rfl⟩
  have e := push_openIncl_orientOn (R := R) hW' hW hWW hK' hK himg (fun _ hw => hw)
  exact (congrArg (push R (restrictHom A hA) (L := {w : W | A w = y}) (L' := {y})
    (fun _ hw => Set.mem_singleton_iff.1 hw) (m + 1)) e).trans (degree_spec hK)

omit [CommRing R] in
lemma restrictHom_id : restrictHom (W := W) id continuousOn_id = incl (X := TopCat.of 𝔼) W := rfl

/-- **(D-id)** `deg(id, W, y) = 1` for `y ∈ W`. -/
theorem degree_id (hy : y ∈ W) (hK : IsCompact {w : W | id w.1 = y}) :
    degree R hW id continuousOn_id y hK = 1 := by
  refine degree_eq_of_push hK hK (fun _ hw => hw) ?_
  rw [one_smul]
  refine (ConcreteCategory.congr_hom (push_congr (R := R) restrictHom_id _
    (fun _ hw => Set.mem_singleton_iff.1 hw) (m + 1)) _).trans ?_
  exact push_incl_orientOn_of_subset hW hK _
    (Set.singleton_subset_iff.2 ⟨⟨y, hy⟩, rfl, rfl⟩)

omit [CommRing R] in
/-- The straight-line homotopy `(1 - t) z + t A z` from the inclusion `W ⟶ 𝔼` to `A|W`. -/
noncomputable def straightHomotopy (hA : ContinuousOn A W) :
    ContinuousMap.Homotopy (incl (X := TopCat.of 𝔼) W).hom (restrictHom A hA).hom where
  toFun p := (1 - (p.1 : ℝ)) • (p.2 : 𝔼) + (p.1 : ℝ) • A p.2
  continuous_toFun := by
    have h1 : Continuous fun p : unitInterval × W => A p.2 :=
      hA.domRestrict.comp continuous_snd
    have h2 : Continuous fun p : unitInterval × W => (p.1 : ℝ) :=
      continuous_subtypeVal.comp continuous_fst
    have h3 : Continuous fun p : unitInterval × W => (p.2 : 𝔼) :=
      continuous_subtypeVal.comp continuous_snd
    exact ((continuous_const.sub h2).smul h3).add (h2.smul h1)
  map_zero_left z := by
    change (1 - (0 : ℝ)) • (z : 𝔼) + (0 : ℝ) • A z = z
    simp
  map_one_left z := by
    change (1 - (1 : ℝ)) • (z : 𝔼) + (1 : ℝ) • A z = A z
    simp

/-- **Degree one by a straight-line homotopy.** If every point `z` of `W` with
`(1 - t) z + t A z = y` for some `t ∈ [0, 1]` lies in the compact `K ⊆ W`, and `y ∈ K`, then
`deg(A, W, y) = 1`. -/
theorem degree_eq_one_of_straightLine (hK : IsCompact {w : W | A w = y}) {K : Set W}
    (hKc : IsCompact K) (hyK : y ∈ Subtype.val '' K)
    (hline : ∀ (t : ℝ), t ∈ Set.Icc (0 : ℝ) 1 → ∀ z : W, (1 - t) • (z : 𝔼) + t • A z = y → z ∈ K) :
    degree R hW A hA y hK = 1 := by
  have hsub : ∀ w : W, A w = y → w ∈ K := fun w hw =>
    hline 1 ⟨zero_le_one, le_rfl⟩ w (by simpa using hw)
  refine degree_eq_of_push hK hKc hsub ?_
  rw [one_smul]
  have h0 : ∀ x : TopCat.of W, incl (X := TopCat.of 𝔼) W x ∈ ({y} : Set 𝔼) → x ∈ K :=
    fun x hx => hline 0 ⟨le_rfl, zero_le_one⟩ x (by simpa using hx)
  have hh := push_eq_of_homotopy (R := R) (straightHomotopy hA) (L := K) (L' := {y})
    (fun t x hx => hline t t.2 x hx) h0 (fun w hw => hsub w hw) (m + 1)
  have h1 := ConcreteCategory.congr_hom hh (orientOn R hW hKc)
  have h2 := push_incl_orientOn_of_subset (R := R) hW hKc h0 (Set.singleton_subset_iff.2 hyK)
  exact h1.symm.trans h2

/-- **(DEG1) Near-identity.** On `W = ball c r`, if `|y - c| < r'` and the segments
`[z, A z]` for `r' ≤ |z - c| < r` avoid `y`, then `deg(A, ball c r, y) = 1`. -/
theorem degree_eq_one_of_segment {c : 𝔼} {r r' : ℝ} (hrr : r' < r) (hy : dist y c < r')
    {hA : ContinuousOn A (ball c r)}
    (hseg : ∀ z, r' ≤ dist z c → dist z c < r → ∀ t ∈ Set.Icc (0 : ℝ) 1,
      (1 - t) • z + t • A z ≠ y)
    (hK : IsCompact {w : ball c r | A w = y}) :
    degree R isOpen_ball A hA y hK = 1 := by
  have hKc : IsCompact (Subtype.val ⁻¹' closedBall c r' : Set (ball c r)) := by
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      Set.inter_eq_right.2 (closedBall_subset_ball hrr)]
    exact isCompact_closedBall c r'
  have hyb : y ∈ ball c r := mem_ball.2 (hy.trans hrr)
  have hyc : y ∈ closedBall c r' := mem_closedBall.2 hy.le
  have hyK : y ∈ Subtype.val '' (Subtype.val ⁻¹' closedBall c r' : Set (ball c r)) :=
    ⟨⟨y, hyb⟩, Set.mem_preimage.2 hyc, rfl⟩
  refine degree_eq_one_of_straightLine (R := R) (W := ball c r) (hW := isOpen_ball) (A := A)
    (hA := hA) (y := y) hK hKc hyK fun t ht z hz => ?_
  by_contra hzK
  exact hseg z (le_of_lt (not_le.1 hzK)) z.2 t ht hz

/-- **(SEG)** The degree is constant along a segment `[y, y']` whose preimage in `W` is
compact. -/
theorem degree_eq_of_segment {y y' : 𝔼} (hL : IsCompact {w : W | A w ∈ segment ℝ y y'})
    (hK : IsCompact {w : W | A w = y}) (hK' : IsCompact {w : W | A w = y'}) :
    degree R hW A hA y hK = degree R hW A hA y' hK' := by
  have hb : Bornology.IsBounded (segment ℝ y y') :=
    isBounded_closedBall.subset (segment_subset_closedBall_left y y')
  obtain ⟨c, hc⟩ := exists_eq_smul_orient_convex (R := R) (convex_segment y y') hb
    ⟨y, left_mem_segment ℝ y y'⟩
    (push R (restrictHom A hA) (L := {w : W | A w ∈ segment ℝ y y'}) (L' := segment ℝ y y')
      (fun _ hw => hw) (m + 1) (orientOn R hW hL))
  have key : ∀ (z : 𝔼) (hz : z ∈ segment ℝ y y') (hKz : IsCompact {w : W | A w = z}),
      degree R hW A hA z hKz = c := by
    intro z hz hKz
    have hsub : ∀ w : W, A w = z → w ∈ {w : W | A w ∈ segment ℝ y y'} :=
      fun w hw => show A w ∈ segment ℝ y y' from hw ▸ hz
    refine degree_eq_of_push hKz hL hsub ?_
    have hzs : ({z} : Set 𝔼) ⊆ segment ℝ y y' := Set.singleton_subset_iff.2 hz
    refine (push_push_apply (L' := segment ℝ y y') (L'' := {z}) (restrictHom A hA)
      (𝟙 (TopCat.of 𝔼)) (restrictHom A hA) (Category.comp_id _) (fun _ hw => hw)
      (fun _ hw => hzs hw) (fun w hw => hsub w (Set.mem_singleton_iff.1 hw)) (m + 1)
      (orientOn R hW hL)).symm.trans ?_
    have e1 := congrArg (fun a => res R hzs (m + 1) a) hc
    refine e1.trans ?_
    simp only
    rw [map_smul, res_orient hb hzs]
  exact (key y (left_mem_segment ℝ y y') hK).trans (key y' (right_mem_segment ℝ y y') hK').symm

end Degree

section LocalDegree

variable {W : Set (EuclideanSpace ℝ (Fin (m + 1)))} {hW : IsOpen W}
  {h : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))} {hc : ContinuousOn h W}
  {hinj : Set.InjOn h W}

omit [CommRing R] in
lemma isCompact_fibre_of_injOn (hinj : Set.InjOn h W) {w : 𝔼} (hw : w ∈ W) :
    IsCompact {z : W | h z = h w} := by
  have : {z : W | h z = h w} = {⟨w, hw⟩} := by
    ext z
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
    exact ⟨fun hz => Subtype.ext (hinj z.2 hw hz), fun hz => hz ▸ rfl⟩
  rw [this]
  exact isCompact_singleton

variable (R) in
/-- **The local degree** `ldeg_w(h) = deg(h, W, h w)` of a continuous injective `h` on `W` at
`w ∈ W` (the fibre is `{w}`). -/
noncomputable def ldeg (hW : IsOpen W) (h : 𝔼 → 𝔼) (hc : ContinuousOn h W)
    (hinj : Set.InjOn h W) (w : 𝔼) (hw : w ∈ W) : R :=
  degree R hW h hc (h w) (isCompact_fibre_of_injOn hinj hw)

/-- **(LD1)** If `h` moves the points of `B̄(w, ρ) ⊆ W` by at most `ρ / 8`, then
`ldeg_w(h) = 1`. -/
theorem ldeg_eq_one_of_dist_le {w : 𝔼} {ρ : ℝ} (hρ : 0 < ρ) (hball : closedBall w ρ ⊆ W)
    (hnear : ∀ z ∈ closedBall w ρ, dist (h z) z ≤ ρ / 8) (hw : w ∈ W) :
    ldeg R hW h hc hinj w hw = 1 := by
  have hbW : ball w ρ ⊆ W := ball_subset_closedBall.trans hball
  have hfib : ∀ z ∈ W, h z = h w → z ∈ ball w ρ := fun z hz hzw =>
    (hinj hz hw hzw) ▸ mem_ball_self hρ
  have hK := isCompact_fibre_of_injOn hinj hw
  have hK' := isCompact_fibre_of_subset (A := h) (y := h w) hbW hfib hK
  rw [ldeg, ← degree_congr_open (hW := hW) (hA := hc) isOpen_ball hbW hK hK' hfib]
  have hww : dist (h w) w ≤ ρ / 8 := hnear w (mem_closedBall_self hρ.le)
  refine degree_eq_one_of_segment (r' := ρ / 3) (by linarith) (by linarith) ?_ hK'
  intro z hz1 hz2 t ht heq
  have hzn : dist (h z) z ≤ ρ / 8 := hnear z (mem_closedBall.2 hz2.le)
  rw [dist_eq_norm] at hz1 hzn hww
  have hzw : z - w = (h w - w) - t • (h z - z) := by
    rw [← heq]; module
  have : ‖z - w‖ ≤ ρ / 8 + ρ / 8 := by
    rw [hzw]
    refine (norm_sub_le _ _).trans (add_le_add hww ?_)
    rw [norm_smul, Real.norm_of_nonneg ht.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) ht.2).trans hzn
  linarith

/-- The local degree is locally constant. -/
theorem ldeg_eventually_eq {w₀ : 𝔼} (hw₀ : w₀ ∈ W) :
    ∀ᶠ w in 𝓝 w₀, ∀ hw : w ∈ W, ldeg R hW h hc hinj w hw = ldeg R hW h hc hinj w₀ hw₀ := by
  obtain ⟨ε, hε, hεW⟩ := Metric.isOpen_iff.1 hW w₀ hw₀
  set r := ε / 2 with hr
  have hr0 : 0 < r := by positivity
  have hcbW : closedBall w₀ r ⊆ W := (closedBall_subset_ball (by linarith)).trans hεW
  -- the compact `D = B̄(w₀, r)`, in `W` and its image in `𝔼`
  let D : Set W := Subtype.val ⁻¹' closedBall w₀ r
  have hD : IsCompact D := by
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      Set.inter_eq_right.2 hcbW]
    exact isCompact_closedBall w₀ r
  have hE : IsCompact (h '' closedBall w₀ r) :=
    (isCompact_closedBall w₀ r).image_of_continuousOn (hc.mono hcbW)
  have hcond : ∀ x : TopCat.of W, restrictHom h hc x ∈ h '' closedBall w₀ r → x ∈ D := by
    rintro x ⟨z, hz, hzx⟩
    have : z = x.1 := hinj (hcbW hz) x.2 hzx
    show x.1 ∈ closedBall w₀ r
    exact this ▸ hz
  let β := push R (restrictHom h hc) (L := D) (L' := h '' closedBall w₀ r) hcond (m + 1)
    (orientOn R hW hD)
  have hw₀E : h w₀ ∈ h '' closedBall w₀ r := ⟨w₀, mem_closedBall_self hr0.le, rfl⟩
  obtain ⟨t, ht, c, hct⟩ := exists_locallyConstant_res hE β hw₀E
  -- every `w ∈ ball w₀ r` with `h w` close to `h w₀` has local degree `c`
  have key : ∀ w (hw : w ∈ W), w ∈ ball w₀ r → dist (h w) (h w₀) < t →
      ldeg R hW h hc hinj w hw = c := by
    intro w hw hwb hwt
    have hwE : h w ∈ h '' closedBall w₀ r := ⟨w, ball_subset_closedBall hwb, rfl⟩
    have hsub : ∀ z : W, h z = h w → z ∈ D := fun z hz => by
      show z.1 ∈ closedBall w₀ r
      rw [hinj z.2 hw hz]
      exact ball_subset_closedBall hwb
    refine degree_eq_of_push (isCompact_fibre_of_injOn hinj hw) hD hsub ?_
    have hsing : ({h w} : Set 𝔼) ⊆ h '' closedBall w₀ r := Set.singleton_subset_iff.2 hwE
    refine (push_push_apply (L' := h '' closedBall w₀ r) (L'' := {h w}) (restrictHom h hc)
      (𝟙 (TopCat.of 𝔼)) (restrictHom h hc) (Category.comp_id _) hcond
      (fun _ hv => hsing hv) (fun z hz => hsub z (Set.mem_singleton_iff.1 hz)) (m + 1)
      (orientOn R hW hD)).symm.trans ?_
    exact hct (h w) hwE hwt
  have hev : ∀ᶠ w in 𝓝 w₀, w ∈ ball w₀ r ∧ dist (h w) (h w₀) < t :=
    (show ∀ᶠ w in 𝓝 w₀, w ∈ ball w₀ r from ball_mem_nhds w₀ hr0).and ((hc.continuousAt (hW.mem_nhds hw₀)).eventually
      (ball_mem_nhds (h w₀) ht))
  filter_upwards [hev] with w hw hwW
  rw [key w hwW hw.1 hw.2, key w₀ hw₀ (mem_ball_self hr0) (by simpa using ht)]

/-- **(LOC)** The local degree is constant on preconnected subsets of `W`. -/
theorem ldeg_eq_of_isPreconnected {S : Set 𝔼} (hS : _root_.IsPreconnected S) (hSW : S ⊆ W)
    {w₁ w₂ : 𝔼} (h₁ : w₁ ∈ S) (h₂ : w₂ ∈ S) :
    ldeg R hW h hc hinj w₁ (hSW h₁) = ldeg R hW h hc hinj w₂ (hSW h₂) := by
  let f : W → R := fun w => ldeg R hW h hc hinj w.1 w.2
  have hf : IsLocallyConstant f := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro x
    have := (continuous_subtypeVal.continuousAt (x := x)).eventually
      (ldeg_eventually_eq (R := R) (hW := hW) (hc := hc) (hinj := hinj) x.2)
    filter_upwards [this] with y hy
    exact hy y.2
  have hT : _root_.IsPreconnected (Subtype.val ⁻¹' S : Set W) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      Set.inter_eq_right.2 hSW]
    exact hS
  exact hf.apply_eq_of_isPreconnected hT (x := ⟨w₁, hSW h₁⟩) (y := ⟨w₂, hSW h₂⟩) h₁ h₂

end LocalDegree

end HSFormal.Newman

end

end _Consolidated_006

-- Source: HSFormal.Newman.TransferStatement
section _Consolidated_007

@[expose] public section

/-!
# N7 statement: transfer vanishing (frozen)

`DegreeEqZeroOfFree` is the statement of the blueprint's hardest lemma
(`newman.md` §2.4, §5), adjusted to the real N5 (`degree`, `ldeg`) and N6 (`injOn_iterate`) APIs,
with coefficients `ZMod p`. It is proved as `HSFormal.Newman.degreeEqZeroOfFree` in
`HSFormal/Newman/Transfer.lean`; the theorem form `HSFormal.Newman.degree_eq_zero_of_free` has
the same binders in the same order. This file exists so that N8 can be written against the
statement independently of the proof.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Newman

/-- **Transfer vanishing** (blueprint §2.4, the hardest lemma), as a proposition: the degree of a
`⟨g⟩`-invariant map over a value whose fibre is acted on freely by the prime-order `g` is `0` in
`ZMod p`, provided every iterate `g^[j]`, `0 < j < p`, has local degree `1` everywhere. -/
def DegreeEqZeroOfFree : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] {m : ℕ} {W : Set (EuclideanSpace ℝ (Fin (m + 1)))} (hW : IsOpen W)
    {g : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
    (hgW : Set.MapsTo g W W) (hgc : ContinuousOn g W) (hper : ∀ w ∈ W, g^[p] w = w),
    (∀ w ∈ W, g w ≠ w) →
    (∀ j, 0 < j → j < p → ∀ w (hw : w ∈ W),
      ldeg (ZMod p) hW (g^[j]) (hgc.iterate hgW j) (injOn_iterate hgW hper j) w hw = 1) →
    ∀ {A : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
      (hA : ContinuousOn A W), (∀ w ∈ W, A (g w) = A w) →
    ∀ {y : EuclideanSpace ℝ (Fin (m + 1))} (hK : IsCompact {w : W | A w = y}),
      degree (ZMod p) hW A hA y hK = 0

end HSFormal.Newman

end

end _Consolidated_007

-- Source: HSFormal.Newman.Claims
section _Consolidated_008

@[expose] public section

/-!
# N8. Claims 1 and 2′ (Newman blueprint, module N8)

Throughout, `𝔼 = EuclideanSpace ℝ (Fin (m + 1))`, `V ⊆ 𝔼` is open and `g : 𝔼 → 𝔼` maps `V`
to itself, is continuous on `V` and satisfies `g^[q] = id` on `V` for a prime `q`. The transfer
vanishing lemma (N7, blueprint §2.4) enters as the hypothesis `hT : DegreeEqZeroOfFree`
(`HSFormal/Newman/TransferStatement.lean`).

* `avg q g z = q⁻¹ ∑_{k<q} g^[k] z`, the averaging map (§2.5), and
  `avgPol q g a z = a + (q⁻¹ ∑_{k<q} ‖g^[k] z - a‖) • v / ‖v‖` with `v = ∑_{k<q} (g^[k] z - a)`,
  the polar averaging map (§2.6). Both are `g`-invariant (`avg_apply_eq`, `avgPol_apply_eq`)
  and are the identity on fixed points (`avg_eq_self_of_fixed`, `avgPol_eq_self_of_fixed`).
* **Claim 1** `fixed_of_small_orbits`: if every orbit of a point of `B̄(c, r) ⊆ V` stays within
  `r / 32` of it, then `g = id` on `B(c, r / 2)`.
* **Claim 2′** `false_of_fixed_ball_touching`: a pointwise fixed closed ball `B̄(a, r) ⊆ V`
  cannot touch, at a point `b` of its boundary sphere, the closure of the non-fixed locus.

## Deviations from the blueprint

* `R` (§2.6) is only required to satisfy `R ≤ r` (instead of `R ≤ r / 2`): `v ≠ 0` is proved by
  the reverse triangle inequality `‖v - q (b - a)‖ < q R ≤ q r = ‖q (b - a)‖` rather than by an
  inner product estimate.
* The frontier of `W* = ⋃_{k<q} g^[k] B(b, ρ)` is replaced by `C* \ W*` with
  `C* = ⋃_{k<q} g^[k] B̄(b, ρ)` compact: `b ∉ A (C* \ W*)` (a fixed point of `C* \ W*` is `≠ b`
  since `b ∈ W*`; a non-fixed one is mapped outside `B̄(a, r)`), and the compactness of the
  fibres of `A` over `B(b, s)` in `W*` follows.
* Degree one at `y'` is obtained from the straight-line homotopy on `W* ∩ B(a, r)`, where
  `A = id`, and (D-loc).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Function Metric Topology Filter

namespace HSFormal.Newman

/-! ### Generalities -/

section General

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Reindexing a sum over an orbit of period dividing `q`. -/
lemma sum_range_iterate_comp {X M : Type*} [AddCancelCommMonoid M] {g : X → X} {q : ℕ} {z : X}
    (hz : g^[q] z = z) (F : X → M) :
    ∑ k ∈ Finset.range q, F (g^[k] (g z)) = ∑ k ∈ Finset.range q, F (g^[k] z) := by
  have h1 := Finset.sum_range_succ' (fun k => F (g^[k] z)) q
  have h2 := Finset.sum_range_succ (fun k => F (g^[k] z)) q
  simp only [iterate_succ_apply, iterate_zero_apply] at h1
  simp only [hz] at h2
  exact add_right_cancel (h1.symm.trans h2)

omit [NormedSpace ℝ E] in
/-- Compactness of `{w : W | A w ∈ S}` from a compact `C` on which `A` is continuous and which
has the same points over `S` as `W`. -/
lemma isCompact_setOf_mem_of_iff {W C S : Set E} {A : E → E} (hC : IsCompact C)
    (hA : ContinuousOn A C) (hS : IsClosed S) (hWC : ∀ z, A z ∈ S → (z ∈ W ↔ z ∈ C)) :
    IsCompact {w : W | A w ∈ S} := by
  rw [Topology.IsInducing.subtypeVal.isCompact_iff]
  have : Subtype.val '' {w : W | A w ∈ S} = C ∩ A ⁻¹' S := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact ⟨(hWC w hw).1 w.2, hw⟩
    · rintro ⟨hzC, hzS⟩
      exact ⟨⟨z, (hWC z hzS).2 hzC⟩, hzS, rfl⟩
  rw [this]
  exact hC.of_isClosed_subset (hA.preimage_isClosed_of_isClosed hC.isClosed hS) inter_subset_left

omit [NormedSpace ℝ E] in
lemma isCompact_fibre_of_iff {W C : Set E} {A : E → E} {y : E} (hC : IsCompact C)
    (hA : ContinuousOn A C) (hWC : ∀ z, A z = y → (z ∈ W ↔ z ∈ C)) :
    IsCompact {w : W | A w = y} :=
  isCompact_setOf_mem_of_iff (S := {y}) hC hA isClosed_singleton hWC

/-! #### The averaging map -/

/-- The averaging map `z ↦ q⁻¹ ∑_{k<q} g^[k] z` (§2.5). -/
noncomputable def avg (q : ℕ) (g : E → E) (z : E) : E :=
  (q : ℝ)⁻¹ • ∑ k ∈ Finset.range q, g^[k] z

lemma continuousOn_avg {q : ℕ} {V : Set E} {g : E → E} (hgV : MapsTo g V V)
    (hgc : ContinuousOn g V) : ContinuousOn (avg q g) V :=
  (continuousOn_finsetSum _ fun k _ => hgc.iterate hgV k).const_smul _

lemma avg_apply_eq {q : ℕ} {g : E → E} {z : E} (hz : g^[q] z = z) : avg q g (g z) = avg q g z := by
  unfold avg
  rw [sum_range_iterate_comp hz (fun x => x)]

lemma smul_nsmul_inv_eq {q : ℕ} (hq : 0 < q) (x : E) : (q : ℝ)⁻¹ • (q • x) = x := by
  rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ (by exact_mod_cast hq.ne'),
    one_smul]

lemma avg_eq_self_of_fixed {q : ℕ} (hq : 0 < q) {g : E → E} {z : E} (hz : g z = z) :
    avg q g z = z := by
  simp only [avg, iterate_fixed hz, Finset.sum_const, Finset.card_range]
  exact smul_nsmul_inv_eq hq z

lemma dist_avg_le {q : ℕ} (hq : 0 < q) {g : E → E} {z : E} {δ : ℝ}
    (hδ : ∀ k, dist (g^[k] z) z ≤ δ) : dist (avg q g z) z ≤ δ := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have e : avg q g z - z = (q : ℝ)⁻¹ • ∑ k ∈ Finset.range q, (g^[k] z - z) := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, smul_sub,
      smul_nsmul_inv_eq hq]
    rfl
  rw [dist_eq_norm, e, norm_smul, Real.norm_of_nonneg (inv_nonneg.2 hq'.le)]
  calc (q : ℝ)⁻¹ * ‖∑ k ∈ Finset.range q, (g^[k] z - z)‖
      ≤ (q : ℝ)⁻¹ * ∑ k ∈ Finset.range q, δ := by
        gcongr
        refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun k _ => ?_)
        rw [← dist_eq_norm]
        exact hδ k
    _ = δ := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_assoc,
          inv_mul_cancel₀ hq'.ne', one_mul]

/-! #### The polar averaging map -/

/-- The polar averaging map `z ↦ a + (q⁻¹ ∑_{k<q} ‖g^[k] z - a‖) • v / ‖v‖`, where
`v = ∑_{k<q} (g^[k] z - a)` (§2.6). -/
noncomputable def avgPol (q : ℕ) (g : E → E) (a z : E) : E :=
  a + ((q : ℝ)⁻¹ * ∑ k ∈ Finset.range q, ‖g^[k] z - a‖) •
    (‖∑ k ∈ Finset.range q, (g^[k] z - a)‖⁻¹ • ∑ k ∈ Finset.range q, (g^[k] z - a))

lemma avgPol_apply_eq {q : ℕ} {g : E → E} {a z : E} (hz : g^[q] z = z) :
    avgPol q g a (g z) = avgPol q g a z := by
  unfold avgPol
  rw [sum_range_iterate_comp hz (fun x => ‖x - a‖), sum_range_iterate_comp hz (fun x => x - a)]

lemma avgPol_eq_self_of_fixed {q : ℕ} (hq : 0 < q) {g : E → E} {a z : E} (hz : g z = z) :
    avgPol q g a z = z := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  simp only [avgPol, iterate_fixed hz, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  rw [← Nat.cast_smul_eq_nsmul ℝ, norm_smul, Real.norm_of_nonneg hq'.le, smul_smul, smul_smul]
  rcases eq_or_ne (z - a) 0 with h | h
  · rw [h, smul_zero, add_zero, ← sub_eq_zero.1 h]
  · have hn : ‖z - a‖ ≠ 0 := norm_ne_zero_iff.2 h
    have : (q : ℝ)⁻¹ * (q * ‖z - a‖) * (q * ‖z - a‖)⁻¹ * q = 1 := by
      field_simp
    rw [this, one_smul, add_sub_cancel]

lemma sum_iterate_sub_ne_zero {q : ℕ} (hq : 0 < q) {g : E → E} {a b z : E} {R : ℝ}
    (hR : R ≤ dist b a) (h : ∀ k < q, dist (g^[k] z) b < R) :
    ∑ k ∈ Finset.range q, (g^[k] z - a) ≠ 0 := by
  intro hv
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have e : ∑ k ∈ Finset.range q, (g^[k] z - a) - (q : ℝ) • (b - a) =
      ∑ k ∈ Finset.range q, (g^[k] z - b) := by
    have : ∑ k ∈ Finset.range q, (g^[k] z - b) =
        ∑ k ∈ Finset.range q, ((g^[k] z - a) - (b - a)) :=
      Finset.sum_congr rfl fun k _ => by abel
    rw [this, Finset.sum_sub_distrib (fun k => g^[k] z - a) (fun _ => b - a), Finset.sum_const,
      Finset.card_range, Nat.cast_smul_eq_nsmul]
  have h1 : ‖∑ k ∈ Finset.range q, (g^[k] z - b)‖ < q * R := by
    refine (norm_sum_le _ _).trans_lt ?_
    calc ∑ k ∈ Finset.range q, ‖g^[k] z - b‖ < ∑ k ∈ Finset.range q, R :=
          Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.2 hq.ne') fun k hk => by
            rw [← dist_eq_norm]; exact h k (Finset.mem_range.1 hk)
      _ = q * R := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  rw [← e, hv, zero_sub, norm_neg, norm_smul, Real.norm_of_nonneg hq'.le, ← dist_eq_norm] at h1
  nlinarith

lemma continuousOn_avgPol {q : ℕ} {V S : Set E} {g : E → E} (hgV : MapsTo g V V)
    (hgc : ContinuousOn g V) (hSV : S ⊆ V) (a : E)
    (hv : ∀ z ∈ S, ∑ k ∈ Finset.range q, (g^[k] z - a) ≠ 0) :
    ContinuousOn (avgPol q g a) S := by
  have hit : ∀ k, ContinuousOn (g^[k]) S := fun k => (hgc.iterate hgV k).mono hSV
  have hsum : ContinuousOn (fun z => ∑ k ∈ Finset.range q, (g^[k] z - a)) S :=
    continuousOn_finsetSum _ fun k _ => (hit k).sub continuousOn_const
  have hnorm : ContinuousOn (fun z => ∑ k ∈ Finset.range q, ‖g^[k] z - a‖) S :=
    continuousOn_finsetSum _ fun k _ => ((hit k).sub continuousOn_const).norm
  refine continuousOn_const.add ((continuousOn_const.mul hnorm).smul ?_)
  exact (hsum.norm.inv₀ fun z hz => norm_ne_zero_iff.2 (hv z hz)).smul hsum

lemma dist_avgPol_eq {q : ℕ} {g : E → E} {a z : E}
    (hv : ∑ k ∈ Finset.range q, (g^[k] z - a) ≠ 0) :
    dist (avgPol q g a z) a = (q : ℝ)⁻¹ * ∑ k ∈ Finset.range q, ‖g^[k] z - a‖ := by
  rw [dist_eq_norm, avgPol, add_sub_cancel_left, norm_smul, norm_smul, norm_inv, norm_norm,
    inv_mul_cancel₀ (norm_ne_zero_iff.2 hv), mul_one, Real.norm_of_nonneg]
  exact mul_nonneg (inv_nonneg.2 (Nat.cast_nonneg q))
    (Finset.sum_nonneg fun k _ => norm_nonneg _)

lemma lt_dist_avgPol {q : ℕ} (hq : 0 < q) {g : E → E} {a z : E} {r : ℝ}
    (hv : ∑ k ∈ Finset.range q, (g^[k] z - a) ≠ 0) (h : ∀ k < q, r < dist (g^[k] z) a) :
    r < dist (avgPol q g a z) a := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [dist_avgPol_eq hv]
  have : ∑ k ∈ Finset.range q, r < ∑ k ∈ Finset.range q, ‖g^[k] z - a‖ :=
    Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.2 hq.ne') fun k hk => by
      rw [← dist_eq_norm]; exact h k (Finset.mem_range.1 hk)
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at this
  rw [lt_inv_mul_iff₀ hq']
  exact this

end General

/-! ### Claim 1 -/

section Claims

variable {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- **Claim 1** (§2.5). Let `g` be continuous on the open `V ⊆ 𝔼`, with `g (V) ⊆ V` and
`g^[q] = id` on `V` for a prime `q`. If `B̄(c, r) ⊆ V` and every point of `B̄(c, r)` is moved by at
most `r / 32` by every iterate of `g`, then `g` fixes `B(c, r / 2)` pointwise. -/
theorem fixed_of_small_orbits (hT : DegreeEqZeroOfFree) {q : ℕ} (hq : q.Prime) {V : Set 𝔼}
    (hV : IsOpen V) {g : 𝔼 → 𝔼} (hgV : MapsTo g V V) (hgc : ContinuousOn g V)
    (hper : ∀ z ∈ V, g^[q] z = z) {c : 𝔼} {r : ℝ} (hr : 0 < r) (hball : closedBall c r ⊆ V)
    (hsmall : ∀ z ∈ closedBall c r, ∀ k, dist (g^[k] z) z ≤ r / 32) :
    ∀ y ∈ ball c (r / 2), g y = y := by
  have : Fact q.Prime := ⟨hq⟩
  have hq0 : 0 < q := hq.pos
  intro y hy
  by_contra hgy
  have hyc : dist y c < r / 2 := mem_ball.1 hy
  have hbV : ball c r ⊆ V := ball_subset_closedBall.trans hball
  have hAc : ContinuousOn (avg q g) V := continuousOn_avg hgV hgc
  have hAnear : ∀ z ∈ closedBall c r, dist (avg q g z) z ≤ r / 32 := fun z hz =>
    dist_avg_le hq0 (hsmall z hz)
  -- the fibre over `y` in `B(c, r)` lies in `B̄(c, 17 r / 32)`
  have hfibc : ∀ z ∈ ball c r, avg q g z = y → dist z c < 17 * r / 32 := by
    intro z hz hAz
    have h1 := hAnear z (ball_subset_closedBall hz)
    rw [hAz, dist_comm] at h1
    have h2 := dist_triangle z y c
    linarith
  have hKball : IsCompact {w : ball c r | avg q g w = y} :=
    isCompact_fibre_of_iff (C := closedBall c (17 * r / 32)) (isCompact_closedBall _ _)
      (hAc.mono ((closedBall_subset_closedBall (by linarith)).trans hball)) fun z hz =>
        ⟨fun h => mem_closedBall.2 (hfibc z h hz).le,
          fun h => closedBall_subset_ball (by linarith) h⟩
  -- degree one on `B(c, r)` (DEG1 with `r' = 3 r / 4`)
  have hdeg1 : degree (ZMod q) isOpen_ball (avg q g) (hAc.mono hbV) y hKball = 1 := by
    refine degree_eq_one_of_segment (r' := 3 * r / 4) (by linarith) (by linarith) ?_ hKball
    intro z hz1 hz2 t ht heq
    have hzn := hAnear z (mem_closedBall.2 hz2.le)
    have hyz : dist y z ≤ r / 32 := by
      rw [← heq, dist_eq_norm,
        show (1 - t) • z + t • avg q g z - z = t • (avg q g z - z) by module, norm_smul,
        Real.norm_of_nonneg ht.1]
      rw [dist_eq_norm] at hzn
      exact (mul_le_of_le_one_left (norm_nonneg _) ht.2).trans hzn
    have h2 := dist_triangle z y c
    rw [dist_comm z y] at h2
    linarith
  -- the free invariant open set `W = (⋂_{k<q} g^{-k} B(c, 3r/4)) \ Fix g`
  have hW₀ : IsOpen {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ ball c (3 * r / 4)} :=
    isOpen_setOf_iterate_mem hV hgV hgc isOpen_ball q
  have hgW₀ : MapsTo g {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ ball c (3 * r / 4)}
      {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ ball c (3 * r / 4)} :=
    mapsTo_setOf_iterate_mem hgV hper hq0 _
  have hW₀V : {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ ball c (3 * r / 4)} ⊆ V := fun z hz => hz.1
  have hinjg : InjOn g V := by
    simpa using injOn_iterate (p := q) hgV hper 1
  generalize hW₀def : {z | z ∈ V ∧ ∀ k < q, g^[k] z ∈ ball c (3 * r / 4)} = W₀ at hW₀ hgW₀ hW₀V
  have hW : IsOpen (W₀ \ {z | g z = z}) := isOpen_diff_fixedPoints hW₀ (hgc.mono hW₀V)
  have hgW : MapsTo g (W₀ \ {z | g z = z}) (W₀ \ {z | g z = z}) :=
    mapsTo_diff_fixedPoints hgW₀ (hinjg.mono hW₀V)
  have hWV : W₀ \ {z | g z = z} ⊆ V := sdiff_subset.trans hW₀V
  have hWb : W₀ \ {z | g z = z} ⊆ ball c (3 * r / 4) := by
    intro z hz
    have := hz.1
    rw [← hW₀def] at this
    exact this.2 0 hq0
  have hfibW : ∀ w ∈ ball c r, avg q g w = y → w ∈ W₀ \ {z | g z = z} := by
    intro w hw hAw
    have hwc := hfibc w hw hAw
    refine ⟨?_, fun hgw => hgy ?_⟩
    · rw [← hW₀def]
      refine ⟨hbV hw, fun k _ => mem_ball.2 ?_⟩
      have h1 := hsmall w (ball_subset_closedBall hw) k
      have h2 := dist_triangle (g^[k] w) w c
      linarith
    · have hwy : w = y := (avg_eq_self_of_fixed hq0 hgw).symm.trans hAw
      exact hwy ▸ hgw
  generalize hWdef : W₀ \ {z | g z = z} = W at hW hgW hWV hWb hfibW
  have hfree : ∀ w ∈ W, g w ≠ w := by
    rw [← hWdef]; exact fun w hw => hw.2
  have hperW : ∀ w ∈ W, g^[q] w = w := fun w hw => hper w (hWV hw)
  have hgcW : ContinuousOn g W := hgc.mono hWV
  -- local degrees of the iterates are one (LD1 on `V`, then D-loc)
  have hldeg : ∀ j, 0 < j → j < q → ∀ w (hw : w ∈ W),
      ldeg (ZMod q) hW (g^[j]) (hgcW.iterate hgW j) (injOn_iterate hgW hperW j) w hw = 1 := by
    intro j _ _ w hw
    have hwc : dist w c < 3 * r / 4 := mem_ball.1 (hWb hw)
    have hcb : closedBall w (r / 4) ⊆ closedBall c r := fun z hz => by
      have h1 := mem_closedBall.1 hz
      have h2 := dist_triangle z w c
      exact mem_closedBall.2 (by linarith)
    have h1 : ldeg (ZMod q) hV (g^[j]) (hgc.iterate hgV j) (injOn_iterate hgV hper j) w
        (hWV hw) = 1 :=
      ldeg_eq_one_of_dist_le (by positivity) (hcb.trans hball)
        (fun z hz => (hsmall z (hcb hz) j).trans (by linarith)) (hWV hw)
    rw [← h1]
    exact degree_congr_open (hW := hV) (hA := hgc.iterate hgV j) hW hWV _ _
      fun z hz hzw => (injOn_iterate hgV hper j hz (hWV hw) hzw) ▸ hw
  have hWball : W ⊆ ball c r := hWb.trans (ball_subset_ball (by linarith))
  have hKW : IsCompact {w : W | avg q g w = y} := isCompact_fibre_of_subset hWball hfibW hKball
  have h0 := hT q hW hgW hgcW hperW hfree hldeg (hAc.mono hWV)
    (fun w hw => avg_apply_eq (hper w (hWV hw))) hKW
  have h1 := degree_congr_open (R := ZMod q) (hW := isOpen_ball) (hA := hAc.mono hbV) hW hWball
    hKball hKW hfibW
  rw [hdeg1] at h1
  exact zero_ne_one (h0.symm.trans h1)

/-! ### Claim 2′ -/

/-- **Claim 2′** (§2.6). Let `g` be as in Claim 1 and let `B̄(a, r) ⊆ V` be pointwise fixed. Then
no point `b` of the sphere `S(a, r)` is a limit of non-fixed points. -/
theorem false_of_fixed_ball_touching (hT : DegreeEqZeroOfFree) {q : ℕ} (hq : q.Prime)
    {V : Set 𝔼} (hV : IsOpen V) {g : 𝔼 → 𝔼} (hgV : MapsTo g V V) (hgc : ContinuousOn g V)
    (hper : ∀ z ∈ V, g^[q] z = z) {a b : 𝔼} {r : ℝ} (hr : 0 < r) (hball : closedBall a r ⊆ V)
    (hfix : ∀ z ∈ closedBall a r, g z = z) (hb : b ∈ sphere a r)
    (hacc : ∀ s > 0, ∃ z ∈ V ∩ ball b s, g z ≠ z) : False := by
  have : Fact q.Prime := ⟨hq⟩
  have hq0 : 0 < q := hq.pos
  have hbV : b ∈ V := hball (sphere_subset_closedBall hb)
  have hgb : g b = b := hfix b (sphere_subset_closedBall hb)
  have hba : dist b a = r := mem_sphere.1 hb
  have hinjg : InjOn g V := by
    simpa using injOn_iterate (p := q) hgV hper 1
  -- the radius `R`
  obtain ⟨R₀, hR₀, hR₀V⟩ := Metric.isOpen_iff.1 hV b hbV
  obtain ⟨R, hR, hRR₀, hRr⟩ : ∃ R, 0 < R ∧ R ≤ R₀ ∧ R ≤ r :=
    ⟨min R₀ r, lt_min hR₀ hr, min_le_left _ _, min_le_right _ _⟩
  have hRV : ball b R ⊆ V := (ball_subset_ball hRR₀).trans hR₀V
  -- the radius `ρ`: `g^[k] B̄(b, ρ) ⊆ B(b, R)` for `k < q`
  have hev : ∀ᶠ z in 𝓝 b, ∀ k ∈ Iio q, g^[k] z ∈ ball b R := by
    rw [(finite_Iio q).eventually_all]
    intro k _
    have hc : ContinuousAt (g^[k]) b := (hgc.iterate hgV k).continuousAt (hV.mem_nhds hbV)
    have hk : ball b R ∈ 𝓝 (g^[k] b) := by
      rw [iterate_fixed hgb k]; exact ball_mem_nhds b hR
    exact hc.preimage_mem_nhds hk
  obtain ⟨ρ₀, hρ₀, hρ₀'⟩ := Metric.eventually_nhds_iff.1 hev
  have hρ : 0 < ρ₀ / 2 := by positivity
  have hρmem : ∀ z ∈ closedBall b (ρ₀ / 2), ∀ k < q, g^[k] z ∈ ball b R := fun z hz k hk =>
    hρ₀' (lt_of_le_of_lt (mem_closedBall.1 hz) (by linarith)) k hk
  generalize ρ₀ / 2 = ρ at hρ hρmem
  have hρV : closedBall b ρ ⊆ V := fun z hz => hRV (by simpa using hρmem z hz 0 hq0)
  have hbρV : ball b ρ ⊆ V := ball_subset_closedBall.trans hρV
  -- `C* = ⋃_{k<q} g^[k] B̄(b, ρ)` and `W* = ⋃_{k<q} g^[k] B(b, ρ)`
  have hCR : (⋃ k ∈ Iio q, g^[k] '' closedBall b ρ) ⊆ ball b R := by
    intro z hz
    obtain ⟨k, hk, x, hx, rfl⟩ := mem_iUnion₂.1 hz
    exact hρmem x hx k hk
  have hCV : (⋃ k ∈ Iio q, g^[k] '' closedBall b ρ) ⊆ V := hCR.trans hRV
  have hWsC : (⋃ k ∈ Iio q, g^[k] '' ball b ρ) ⊆ ⋃ k ∈ Iio q, g^[k] '' closedBall b ρ :=
    iUnion₂_mono fun k _ => image_mono ball_subset_closedBall
  have hCc : IsCompact (⋃ k ∈ Iio q, g^[k] '' closedBall b ρ) :=
    (finite_Iio q).isCompact_biUnion fun k _ =>
      (isCompact_closedBall b ρ).image_of_continuousOn ((hgc.iterate hgV k).mono hρV)
  have hgC : MapsTo g (⋃ k ∈ Iio q, g^[k] '' closedBall b ρ)
      (⋃ k ∈ Iio q, g^[k] '' closedBall b ρ) := mapsTo_iUnion_image_iterate hper hρV
  have hgWs : MapsTo g (⋃ k ∈ Iio q, g^[k] '' ball b ρ) (⋃ k ∈ Iio q, g^[k] '' ball b ρ) :=
    mapsTo_iUnion_image_iterate hper hbρV
  have hWso : IsOpen (⋃ k ∈ Iio q, g^[k] '' ball b ρ) :=
    isOpen_biUnion fun k _ => isOpen_image_iterate hgV hgc hper hV isOpen_ball hbρV k
  have hbWs : ball b ρ ⊆ ⋃ k ∈ Iio q, g^[k] '' ball b ρ := fun z hz =>
    mem_iUnion₂.2 ⟨0, hq0, z, hz, rfl⟩
  have hWsconn : IsPreconnected (⋃ k ∈ Iio q, g^[k] '' ball b ρ) := by
    refine isPreconnected_of_forall b fun z hz => ?_
    obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 hz
    exact ⟨g^[k] '' ball b ρ, subset_biUnion_of_mem (u := fun k => g^[k] '' ball b ρ) hk,
      ⟨b, mem_ball_self hρ, iterate_fixed hgb k⟩, hzk,
      (convex_ball b ρ).isPreconnected.image _ ((hgc.iterate hgV k).mono hbρV)⟩
  generalize hCdef : (⋃ k ∈ Iio q, g^[k] '' closedBall b ρ) = C at hCR hCV hWsC hCc hgC
  generalize hWsdef : (⋃ k ∈ Iio q, g^[k] '' ball b ρ) = Ws at hWsC hgWs hWso hbWs hWsconn
  have hWsV : Ws ⊆ V := hWsC.trans hCV
  have hCorb : ∀ z ∈ C, ∀ k < q, dist (g^[k] z) b < R := fun z hz k _ =>
    mem_ball.1 (hCR (hgC.iterate k hz))
  -- the polar averaging map `A`
  have hv : ∀ z ∈ C, ∑ k ∈ Finset.range q, (g^[k] z - a) ≠ 0 := fun z hz =>
    sum_iterate_sub_ne_zero hq0 (hRr.trans hba.ge) (hCorb z hz)
  have hAc : ContinuousOn (avgPol q g a) C := continuousOn_avgPol hgV hgc hCV a hv
  have hAfix : ∀ z, g z = z → avgPol q g a z = z := fun z hz => avgPol_eq_self_of_fixed hq0 hz
  have hAfar : ∀ z ∈ C, g z ≠ z → r < dist (avgPol q g a z) a := by
    intro z hz hgz
    refine lt_dist_avgPol hq0 (hv z hz) fun k hk => ?_
    by_contra hle
    have hfk : g (g^[k] z) = g^[k] z := hfix _ (mem_closedBall.2 (not_lt.1 hle))
    have h1 : g^[q - k] (g^[k] z) = z := iterate_sub_iterate hper hk.le (hCV hz)
    rw [iterate_fixed hfk] at h1
    exact hgz (h1 ▸ hfk)
  -- avoiding `C* \ W*`
  have hK₀ : IsCompact (avgPol q g a '' (C \ Ws)) :=
    (hCc.diff hWso).image_of_continuousOn (hAc.mono sdiff_subset)
  have hbK₀ : b ∉ avgPol q g a '' (C \ Ws) := by
    rintro ⟨z, ⟨hzC, hzWs⟩, hAz⟩
    by_cases hgz : g z = z
    · rw [hAfix z hgz] at hAz
      exact hzWs (hAz ▸ hbWs (mem_ball_self hρ))
    · have := hAfar z hzC hgz
      rw [hAz, hba] at this
      exact lt_irrefl _ this
  obtain ⟨s₀, hs₀, hs₀K⟩ := Metric.isOpen_iff.1 hK₀.isClosed.isOpen_compl b hbK₀
  obtain ⟨s, hs, hss₀, hsρ, hsr⟩ : ∃ s, 0 < s ∧ s ≤ s₀ ∧ s ≤ ρ ∧ s ≤ r :=
    ⟨min (min s₀ ρ) r, lt_min (lt_min hs₀ hρ) hr, (min_le_left _ _).trans (min_le_left _ _),
      (min_le_left _ _).trans (min_le_right _ _), min_le_right _ _⟩
  have havoid : ∀ z ∈ C, avgPol q g a z ∈ ball b s → z ∈ Ws := by
    intro z hzC hAz
    by_contra hzWs
    exact hs₀K (ball_subset_ball hss₀ hAz) ⟨z, ⟨hzC, hzWs⟩, rfl⟩
  have hcomp : ∀ S, IsClosed S → S ⊆ ball b s → IsCompact {w : Ws | avgPol q g a w ∈ S} :=
    fun S hS hSs => isCompact_setOf_mem_of_iff hCc hAc hS fun z hz =>
      ⟨fun h => hWsC h, fun h => havoid z h (hSs hz)⟩
  have hAWs : ContinuousOn (avgPol q g a) Ws := hAc.mono hWsC
  -- (SEG) the degree is constant on `B(b, s)`
  have hconst : ∀ y₁ ∈ ball b s, ∀ y₂ ∈ ball b s, ∀ (hK₁ : IsCompact {w : Ws | avgPol q g a w = y₁})
      (hK₂ : IsCompact {w : Ws | avgPol q g a w = y₂}),
      degree (ZMod q) hWso (avgPol q g a) hAWs y₁ hK₁ =
        degree (ZMod q) hWso (avgPol q g a) hAWs y₂ hK₂ := by
    intro y₁ h₁ y₂ h₂ hK₁ hK₂
    refine degree_eq_of_segment (hcomp _ ?_ ((convex_ball b s).segment_subset h₁ h₂)) hK₁ hK₂
    rw [← convexHull_pair]
    exact (toFinite _).isClosed_convexHull ℝ
  -- the point `y' ∈ B(a, r) ∩ B(b, s)`
  have hy'b : dist (b + (s / 2 / r) • (a - b)) b = s / 2 := by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, ← dist_eq_norm, dist_comm, hba,
      Real.norm_of_nonneg (by positivity)]
    field_simp
  have hy'a : dist (b + (s / 2 / r) • (a - b)) a = r - s / 2 := by
    rw [dist_eq_norm, show b + (s / 2 / r) • (a - b) - a = (1 - s / 2 / r) • (b - a) by module,
      norm_smul, ← dist_eq_norm b a, hba, Real.norm_of_nonneg]
    · field_simp
    · rw [sub_nonneg, div_le_one hr]; linarith
  generalize b + (s / 2 / r) • (a - b) = y' at hy'b hy'a
  have hy'bs : y' ∈ ball b s := mem_ball.2 (by linarith)
  have hy'ar : y' ∈ ball a r := mem_ball.2 (by linarith)
  have hy'Ws : y' ∈ Ws := hbWs (ball_subset_ball hsρ hy'bs)
  -- degree one at `y'`
  have hO : IsOpen (Ws ∩ ball a r) := hWso.inter isOpen_ball
  have hAO : ∀ z ∈ Ws ∩ ball a r, avgPol q g a z = z := fun z hz =>
    hAfix z (hfix z (ball_subset_closedBall hz.2))
  have hKO : IsCompact {w : (Ws ∩ ball a r : Set 𝔼) | avgPol q g a w = y'} :=
    isCompact_fibre_of_iff (C := {y'}) isCompact_singleton (continuousOn_singleton _ _)
      fun z hz => ⟨fun h => by rw [← hz, hAO z h]; rfl, fun h => (mem_singleton_iff.1 h) ▸
        ⟨hy'Ws, hy'ar⟩⟩
  have hfibO : ∀ w ∈ Ws, avgPol q g a w = y' → w ∈ Ws ∩ ball a r := by
    intro w hw hAw
    by_cases hgw : g w = w
    · rw [hAfix w hgw] at hAw
      exact hAw ▸ ⟨hy'Ws, hy'ar⟩
    · have := hAfar w (hWsC hw) hgw
      rw [hAw, hy'a] at this
      linarith
  have hKy' : IsCompact {w : Ws | avgPol q g a w = y'} :=
    hcomp {y'} isClosed_singleton (singleton_subset_iff.2 hy'bs)
  have hdeg1 : degree (ZMod q) hWso (avgPol q g a) hAWs y' hKy' = 1 := by
    rw [← degree_congr_open (hA := hAWs) hO inter_subset_left hKy' hKO hfibO]
    refine degree_eq_one_of_straightLine hKO hKO ⟨⟨y', hy'Ws, hy'ar⟩, hAO y' ⟨hy'Ws, hy'ar⟩, rfl⟩
      fun t _ z hz => ?_
    have hz' := hAO z z.2
    rw [hz', ← add_smul, sub_add_cancel, one_smul] at hz
    show avgPol q g a z = y'
    rw [hz', hz]
  -- a non-fixed value `y ∈ B(b, s)`
  obtain ⟨y, ⟨hyV, hyb⟩, hgy⟩ := hacc s hs
  have hKy : IsCompact {w : Ws | avgPol q g a w = y} :=
    hcomp {y} isClosed_singleton (singleton_subset_iff.2 hyb)
  -- degree zero at `y`, on the free part `W* \ Fix g`
  have hgcWs : ContinuousOn g Ws := hgc.mono hWsV
  have hperWs : ∀ w ∈ Ws, g^[q] w = w := fun w hw => hper w (hWsV hw)
  have hW' : IsOpen (Ws \ {z | g z = z}) := isOpen_diff_fixedPoints hWso hgcWs
  have hgW' : MapsTo g (Ws \ {z | g z = z}) (Ws \ {z | g z = z}) :=
    mapsTo_diff_fixedPoints hgWs (hinjg.mono hWsV)
  have hW'Ws : Ws \ {z | g z = z} ⊆ Ws := sdiff_subset
  have hfree : ∀ w ∈ Ws \ {z | g z = z}, g w ≠ w := fun w hw => hw.2
  have hfib' : ∀ w ∈ Ws, avgPol q g a w = y → w ∈ Ws \ {z | g z = z} := by
    intro w hw hAw
    refine ⟨hw, fun hgw => hgy ?_⟩
    have hwy : w = y := (hAfix w hgw).symm.trans hAw
    exact hwy ▸ hgw
  generalize hW'def : Ws \ {z | g z = z} = W' at hW' hgW' hW'Ws hfree hfib'
  have hgcW' : ContinuousOn g W' := hgcWs.mono hW'Ws
  have hperW' : ∀ w ∈ W', g^[q] w = w := fun w hw => hperWs w (hW'Ws hw)
  have hldeg : ∀ j, 0 < j → j < q → ∀ w (hw : w ∈ W'),
      ldeg (ZMod q) hW' (g^[j]) (hgcW'.iterate hgW' j) (injOn_iterate hgW' hperW' j) w hw = 1 := by
    intro j _ _ w hw
    -- `g^[j] = id` near `y'`, so `ldeg_{y'} (g^[j]) = 1` on `W*`
    obtain ⟨τ, hτ, hτO⟩ := Metric.isOpen_iff.1 hO y' ⟨hy'Ws, hy'ar⟩
    have hτ' : closedBall y' (τ / 2) ⊆ Ws ∩ ball a r :=
      (closedBall_subset_ball (by linarith)).trans hτO
    have h1 : ldeg (ZMod q) hWso (g^[j]) (hgcWs.iterate hgWs j) (injOn_iterate hgWs hperWs j) y'
        hy'Ws = 1 :=
      ldeg_eq_one_of_dist_le (by positivity) (hτ'.trans inter_subset_left)
        (fun z hz => by
          rw [iterate_fixed (hfix z (ball_subset_closedBall (hτ' hz).2)) j, dist_self]
          positivity) hy'Ws
    -- (LOC) on the connected `W*`
    have h2 : ldeg (ZMod q) hWso (g^[j]) (hgcWs.iterate hgWs j) (injOn_iterate hgWs hperWs j) w
        (hW'Ws hw) = 1 :=
      (ldeg_eq_of_isPreconnected hWsconn subset_rfl (hW'Ws hw) hy'Ws).trans h1
    rw [← h2]
    -- (D-loc) from `W*` to `W* \ Fix g`
    exact degree_congr_open (hW := hWso) (hA := hgcWs.iterate hgWs j) hW' hW'Ws _ _
      fun z hz hzw => (injOn_iterate hgWs hperWs j hz (hW'Ws hw) hzw) ▸ hw
  have hKW' : IsCompact {w : W' | avgPol q g a w = y} := isCompact_fibre_of_subset hW'Ws hfib' hKy
  have h0 := hT q hW' hgW' hgcW' hperW' hfree hldeg (hAWs.mono hW'Ws)
    (fun w hw => avgPol_apply_eq (hperW' w hw)) hKW'
  have h1 := degree_congr_open (R := ZMod q) (hW := hWso) (hA := hAWs) hW' hW'Ws hKy hKW' hfib'
  rw [hconst y hyb y' hy'bs hKy hKy', hdeg1] at h1
  exact zero_ne_one (h0.symm.trans h1)

end Claims

end HSFormal.Newman

end

end _Consolidated_008

-- Source: HSFormal.Newman.Main
section _Consolidated_009

@[expose] public section

/-!
# N9. Newman's theorem for prime order (Newman blueprint, module N9)

`newmanPrimeOrder_of_degreeEqZeroOfFree : DegreeEqZeroOfFree → NewmanPrimeOrder`: the transfer
vanishing lemma (N7, `HSFormal/Newman/TransferStatement.lean`) implies
`HSFormal.NewmanPrimeOrder` (blueprint §2.7).

* `subsingleton_of_chartedSpace_zero`: a connected manifold modelled on `ℝ⁰` is a point.
* `chartDom φ f q`, `chartConj φ f`: the transport of a periodic `f` to a chart `φ`
  (`chartConj φ f = φ ∘ f ∘ φ⁻¹` on `φ (chartDom φ f q)`, the points whose first `q` iterates
  stay in the chart source).
* `exists_uniform_radius`: the uniform `ε` for `(M, U)`, chosen from one chart ball in `U`
  before `q` and `f`; Claim 1 then gives a nonempty open set of fixed points.
* `isClosed_interior_fixedPoints`: the interior of the fixed point set is closed (Claim 2′ at a
  point of the closure of the non-fixed locus nearest to the centre of a fixed ball).
* `newmanPrimeOrder_of_degreeEqZeroOfFree`: connectedness concludes.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Function Metric Topology Filter

namespace HSFormal.Newman

/-! ### Dimension zero -/

/-- A connected Hausdorff manifold modelled on `ℝ⁰` is a point. -/
theorem subsingleton_of_chartedSpace_zero (M : Type*) [TopologicalSpace M] [T1Space M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 0)) M] [ConnectedSpace M] : Subsingleton M := by
  refine ⟨fun x y => ?_⟩
  have hsrc : (chartAt (EuclideanSpace ℝ (Fin 0)) x).source = {x} := by
    ext z
    constructor
    · intro hz
      exact (chartAt (EuclideanSpace ℝ (Fin 0)) x).injOn hz (mem_chart_source _ x)
        (Subsingleton.elim _ _)
    · rintro rfl
      exact mem_chart_source _ z
  have hopen : IsOpen ({x} : Set M) := hsrc ▸ (chartAt (EuclideanSpace ℝ (Fin 0)) x).open_source
  rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h | h
  · exact absurd h (singleton_nonempty x).ne_empty
  · have : y ∈ ({x} : Set M) := h ▸ mem_univ y
    exact (mem_singleton_iff.1 this).symm

/-! ### Transport of a periodic map to a chart -/

section Transport

variable {M : Type*} [TopologicalSpace M] {H : Type*} [TopologicalSpace H]

/-- The points whose first `q` iterates under `f` lie in the source of `φ`. -/
def chartDom (φ : OpenPartialHomeomorph M H) (f : M → M) (q : ℕ) : Set M :=
  {x | ∀ k < q, f^[k] x ∈ φ.source}

/-- The conjugate `φ ∘ f ∘ φ⁻¹`. -/
def chartConj (φ : OpenPartialHomeomorph M H) (f : M → M) : H → H :=
  fun z => φ (f (φ.symm z))

variable {φ : OpenPartialHomeomorph M H} {f : M → M} {q : ℕ}

lemma isOpen_chartDom (hf : Continuous f) : IsOpen (chartDom φ f q) := by
  have : chartDom φ f q = ⋂ k ∈ Iio q, f^[k] ⁻¹' φ.source := by
    ext x
    simp [chartDom]
  rw [this]
  exact (finite_Iio q).isOpen_biInter fun k _ => φ.open_source.preimage (hf.iterate k)

lemma chartDom_subset (hq : 0 < q) : chartDom φ f q ⊆ φ.source := fun _ hx => hx 0 hq

lemma mapsTo_chartDom (hper : ∀ x, f^[q] x = x) :
    MapsTo f (chartDom φ f q) (chartDom φ f q) := by
  intro x hx k hk
  rw [← iterate_succ_apply]
  rcases Nat.lt_or_ge (k + 1) q with h | h
  · exact hx _ h
  · rw [show k.succ = q by omega, hper x]
    exact hx 0 (by omega)

lemma isOpen_image_chartDom (hf : Continuous f) (hq : 0 < q) : IsOpen (φ '' chartDom φ f q) :=
  φ.isOpen_image_of_subset_source (isOpen_chartDom hf) (chartDom_subset hq)

lemma image_chartDom_subset_target (hq : 0 < q) : φ '' chartDom φ f q ⊆ φ.target := by
  rintro _ ⟨x, hx, rfl⟩
  exact φ.map_source (chartDom_subset hq hx)

lemma symm_mem_chartDom (hq : 0 < q) {z : H} (hz : z ∈ φ '' chartDom φ f q) :
    φ.symm z ∈ chartDom φ f q := by
  obtain ⟨x, hx, rfl⟩ := hz
  rwa [φ.left_inv (chartDom_subset hq hx)]

lemma mapsTo_chartConj (hq : 0 < q) (hper : ∀ x, f^[q] x = x) :
    MapsTo (chartConj φ f) (φ '' chartDom φ f q) (φ '' chartDom φ f q) := fun _ hz =>
  ⟨_, mapsTo_chartDom hper (symm_mem_chartDom hq hz), rfl⟩

lemma chartConj_iterate (hq : 0 < q) (hper : ∀ x, f^[q] x = x) (k : ℕ) {z : H}
    (hz : z ∈ φ '' chartDom φ f q) : (chartConj φ f)^[k] z = φ (f^[k] (φ.symm z)) := by
  induction k generalizing z with
  | zero => exact (φ.right_inv (image_chartDom_subset_target hq hz)).symm
  | succ k ih =>
    rw [iterate_succ_apply, ih (mapsTo_chartConj hq hper hz)]
    change φ (f^[k] (φ.symm (φ (f (φ.symm z))))) = _
    rw [φ.left_inv (chartDom_subset hq (mapsTo_chartDom hper (symm_mem_chartDom hq hz))),
      ← iterate_succ_apply]

lemma chartConj_iterate_self (hq : 0 < q) (hper : ∀ x, f^[q] x = x) {z : H}
    (hz : z ∈ φ '' chartDom φ f q) : (chartConj φ f)^[q] z = z := by
  rw [chartConj_iterate hq hper q hz, hper, φ.right_inv (image_chartDom_subset_target hq hz)]

lemma continuousOn_chartConj (hf : Continuous f) (hq : 0 < q) (hper : ∀ x, f^[q] x = x) :
    ContinuousOn (chartConj φ f) (φ '' chartDom φ f q) := by
  have h1 : ContinuousOn φ.symm (φ '' chartDom φ f q) :=
    φ.continuousOn_symm.mono (image_chartDom_subset_target hq)
  have h2 : ContinuousOn (fun z => f (φ.symm z)) (φ '' chartDom φ f q) :=
    hf.comp_continuousOn h1
  exact φ.continuousOn.comp h2 fun z hz =>
    chartDom_subset hq (mapsTo_chartDom hper (symm_mem_chartDom hq hz))

lemma chartConj_eq_iff (hq : 0 < q) (hper : ∀ x, f^[q] x = x) {z : H}
    (hz : z ∈ φ '' chartDom φ f q) : chartConj φ f z = z ↔ f (φ.symm z) = φ.symm z := by
  have hx := symm_mem_chartDom hq hz
  have hzt := φ.right_inv (image_chartDom_subset_target hq hz)
  constructor
  · intro h
    refine φ.injOn (chartDom_subset hq (mapsTo_chartDom hper hx)) (chartDom_subset hq hx) ?_
    change chartConj φ f z = φ (φ.symm z)
    rw [h, hzt]
  · intro h
    change φ (f (φ.symm z)) = z
    rw [h, hzt]

end Transport

/-! ### The uniform `ε` and Claim 1 -/

section Main

/-- **The uniform `ε`** (§2.7). For a nonempty open `U` there is `ε > 0`, chosen before `q` and
`f`, such that every `f` of prime period `q` moving the points of `U` by less than `ε` along
their orbits fixes a nonempty open set pointwise. -/
theorem exists_uniform_radius (hT : DegreeEqZeroOfFree) {m : ℕ} {M : Type*} [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin (m + 1))) M] {U : Set M} (hU : IsOpen U)
    (hne : U.Nonempty) :
    ∃ ε > 0, ∀ q : ℕ, q.Prime → ∀ f : M ≃ₜ M, (∀ x, f^[q] x = x) →
      (∀ k : ℕ, ∀ x ∈ U, dist (f^[k] x) x < ε) → (interior {x | f x = x}).Nonempty := by
  obtain ⟨x₀, hx₀⟩ := hne
  set φ := chartAt (EuclideanSpace ℝ (Fin (m + 1))) x₀ with hφ
  have hsrc : x₀ ∈ φ.source := mem_chart_source _ x₀
  have hUo : IsOpen (φ '' (U ∩ φ.source)) :=
    φ.isOpen_image_of_subset_source (hU.inter φ.open_source) inter_subset_right
  obtain ⟨r₀, hr₀, hr₀U⟩ := Metric.isOpen_iff.1 hUo (φ x₀) ⟨x₀, ⟨hx₀, hsrc⟩, rfl⟩
  have hr : 0 < r₀ / 2 := by positivity
  have hcU : closedBall (φ x₀) (r₀ / 2) ⊆ φ '' (U ∩ φ.source) :=
    (closedBall_subset_ball (by linarith)).trans hr₀U
  generalize r₀ / 2 = r at hr hcU
  have htgt : closedBall (φ x₀) r ⊆ φ.target := by
    intro z hz
    obtain ⟨x, hx, rfl⟩ := hcU hz
    exact φ.map_source hx.2
  -- the compact `D₁ = φ⁻¹ B̄(c, r) ⊆ U`
  have hD₁c : IsCompact (φ.symm '' closedBall (φ x₀) r) :=
    (isCompact_closedBall _ r).image_of_continuousOn (φ.continuousOn_symm.mono htgt)
  have hD₁U : φ.symm '' closedBall (φ x₀) r ⊆ U ∩ φ.source := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨x, hx, rfl⟩ := hcU hz
    rwa [φ.left_inv hx.2]
  obtain ⟨δ₁, hδ₁, hδ₁s⟩ :=
    hD₁c.exists_thickening_subset_open φ.open_source (hD₁U.trans inter_subset_right)
  have hunif := hD₁c.uniformContinuousAt_of_continuousAt φ
    (fun x hx => φ.continuousAt (hD₁U hx).2)
    (Metric.dist_mem_uniformity (show (0 : ℝ) < r / 32 by positivity))
  obtain ⟨δ₂, hδ₂, hδ₂'⟩ := Metric.mem_uniformity_dist.1 hunif
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun q hq f hfq hsmall => ?_⟩
  have hq0 : 0 < q := hq.pos
  -- transport to the chart
  have hD₁dom : φ.symm '' closedBall (φ x₀) r ⊆ chartDom φ f q := fun x hx k _ =>
    hδ₁s (mem_thickening_iff.2 ⟨x, hx, (hsmall k x (hD₁U hx).1).trans_le (min_le_left _ _)⟩)
  have hballV : closedBall (φ x₀) r ⊆ φ '' chartDom φ f q := fun z hz =>
    ⟨φ.symm z, hD₁dom ⟨z, hz, rfl⟩, φ.right_inv (htgt hz)⟩
  have hsmall' : ∀ z ∈ closedBall (φ x₀) r, ∀ k,
      dist ((chartConj φ f)^[k] z) z ≤ r / 32 := by
    intro z hz k
    rw [chartConj_iterate hq0 hfq k (hballV hz)]
    have hx : φ.symm z ∈ φ.symm '' closedBall (φ x₀) r := ⟨z, hz, rfl⟩
    have hd : dist (φ.symm z) (f^[k] (φ.symm z)) < δ₂ := by
      rw [dist_comm]
      exact (hsmall k _ (hD₁U hx).1).trans_le (min_le_right _ _)
    have h' : dist (φ (φ.symm z)) (φ (f^[k] (φ.symm z))) < r / 32 := hδ₂' hd hx
    rw [φ.right_inv (htgt hz)] at h'
    rw [dist_comm]
    exact h'.le
  have hfixball := fixed_of_small_orbits hT hq (isOpen_image_chartDom f.continuous hq0)
    (mapsTo_chartConj hq0 hfq) (continuousOn_chartConj f.continuous hq0 hfq)
    (fun z hz => chartConj_iterate_self hq0 hfq hz) (by positivity) hballV hsmall'
  -- `f` fixes `φ⁻¹ B(c, r / 2)`
  have hbt : ball (φ x₀) (r / 2) ⊆ closedBall (φ x₀) r :=
    ball_subset_closedBall.trans (closedBall_subset_closedBall (by linarith))
  refine ⟨x₀, mem_interior.2 ⟨φ.symm '' ball (φ x₀) (r / 2), ?_,
    φ.isOpen_image_symm_of_subset_target isOpen_ball (hbt.trans htgt),
    ⟨φ x₀, mem_ball_self (by positivity), φ.left_inv hsrc⟩⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  exact (chartConj_eq_iff hq0 hfq (hballV (hbt hz))).1 (hfixball z hz)

/-! ### Closedness of the interior of the fixed point set (Claim 2′) -/

/-- The interior of the fixed point set of a homeomorphism of prime period is closed (§2.7). -/
theorem isClosed_interior_fixedPoints (hT : DegreeEqZeroOfFree) {m : ℕ} {M : Type*}
    [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin (m + 1))) M] {q : ℕ} (hq : q.Prime)
    (f : M ≃ₜ M) (hfq : ∀ x, f^[q] x = x) : IsClosed (interior {x | f x = x}) := by
  have hq0 : 0 < q := hq.pos
  rw [← closure_subset_iff_isClosed]
  intro x₁ hx₁
  by_contra hx₁O
  have hFcl : IsClosed {x | f x = x} := isClosed_eq f.continuous continuous_id
  have hfx₁ : f x₁ = x₁ := by
    have := closure_mono interior_subset hx₁
    rwa [hFcl.closure_eq] at this
  set ψ := chartAt (EuclideanSpace ℝ (Fin (m + 1))) x₁ with hψ
  have hx₁src : x₁ ∈ ψ.source := mem_chart_source _ x₁
  have hx₁dom : x₁ ∈ chartDom ψ f q := fun k _ => by rw [iterate_fixed hfx₁]; exact hx₁src
  have hV : IsOpen (ψ '' chartDom ψ f q) := isOpen_image_chartDom f.continuous hq0
  have hgc : ContinuousOn (chartConj ψ f) (ψ '' chartDom ψ f q) :=
    continuousOn_chartConj f.continuous hq0 hfq
  have hz₁V : ψ x₁ ∈ ψ '' chartDom ψ f q := ⟨x₁, hx₁dom, rfl⟩
  obtain ⟨η, hη, hηV⟩ := Metric.isOpen_iff.1 hV (ψ x₁) hz₁V
  -- a point `x'` of `O = interior (Fix f)` with `ψ x'` within `η / 4` of `ψ x₁`
  have hnhd : chartDom ψ f q ∩ ψ ⁻¹' ball (ψ x₁) (η / 4) ∈ 𝓝 x₁ :=
    inter_mem ((isOpen_chartDom f.continuous).mem_nhds hx₁dom)
      ((ψ.continuousAt hx₁src).preimage_mem_nhds (ball_mem_nhds _ (by positivity)))
  obtain ⟨x', ⟨hx'dom, hx'b⟩, hx'O⟩ := mem_closure_iff_nhds.1 hx₁ _ hnhd
  have hOV : IsOpen (ψ '' (interior {x | f x = x} ∩ chartDom ψ f q)) :=
    ψ.isOpen_image_of_subset_source (isOpen_interior.inter (isOpen_chartDom f.continuous))
      (inter_subset_right.trans (chartDom_subset hq0))
  obtain ⟨t₀, ht₀, ht₀O⟩ := Metric.isOpen_iff.1 hOV (ψ x') ⟨x', ⟨hx'O, hx'dom⟩, rfl⟩
  have ha₀ : dist (ψ x') (ψ x₁) < η / 4 := hx'b
  generalize ψ x' = a₀ at ha₀ ht₀O
  -- `B(a₀, t₀)` is fixed by the conjugate `g`
  have hfixO : ∀ z ∈ ball a₀ t₀, z ∈ ψ '' chartDom ψ f q ∧ chartConj ψ f z = z := by
    intro z hz
    obtain ⟨x, ⟨hxO, hxdom⟩, rfl⟩ := ht₀O hz
    have hzV : ψ x ∈ ψ '' chartDom ψ f q := ⟨x, hxdom, rfl⟩
    refine ⟨hzV, (chartConj_eq_iff hq0 hfq hzV).2 ?_⟩
    rw [ψ.left_inv (chartDom_subset hq0 hxdom)]
    have h2 : x ∈ {x | f x = x} := interior_subset hxO
    exact h2
  -- the non-fixed locus `NF` of `g`, and `ψ x₁ ∈ closure NF`
  have hNFo : IsOpen ((ψ '' chartDom ψ f q) \ {z | chartConj ψ f z = z}) :=
    isOpen_diff_fixedPoints hV hgc
  have hz₁NF : ψ x₁ ∈ closure ((ψ '' chartDom ψ f q) \ {z | chartConj ψ f z = z}) := by
    rw [Metric.mem_closure_iff]
    intro s hs
    have hopen : IsOpen (ψ.symm '' (ball (ψ x₁) s ∩ ψ '' chartDom ψ f q)) :=
      ψ.isOpen_image_symm_of_subset_target (isOpen_ball.inter hV)
        (inter_subset_right.trans (image_chartDom_subset_target hq0))
    have hmem : x₁ ∈ ψ.symm '' (ball (ψ x₁) s ∩ ψ '' chartDom ψ f q) :=
      ⟨ψ x₁, ⟨mem_ball_self hs, hz₁V⟩, ψ.left_inv hx₁src⟩
    have hns : ¬ (ψ.symm '' (ball (ψ x₁) s ∩ ψ '' chartDom ψ f q) ⊆ {x | f x = x}) :=
      fun hsub => hx₁O (mem_interior.2 ⟨_, hsub, hopen, hmem⟩)
    obtain ⟨_, ⟨z, ⟨hzb, hzV⟩, rfl⟩, hnf⟩ := not_subset.1 hns
    exact ⟨z, ⟨hzV, fun hgz => hnf ((chartConj_eq_iff hq0 hfq hzV).1 hgz)⟩, by
      rw [dist_comm]; exact hzb⟩
  generalize hNFdef : (ψ '' chartDom ψ f q) \ {z | chartConj ψ f z = z} = NF at hNFo hz₁NF
  have hNF : ∀ z, z ∈ NF ↔ z ∈ ψ '' chartDom ψ f q ∧ chartConj ψ f z ≠ z := by
    intro z; rw [← hNFdef]; rfl
  -- the point `b` of `closure NF ∩ B̄(a₀, η / 2)` nearest to `a₀`
  have hNc : IsCompact (closure NF ∩ closedBall a₀ (η / 2)) :=
    (isCompact_closedBall a₀ (η / 2)).inter_left isClosed_closure
  have hz₁N : ψ x₁ ∈ closure NF ∩ closedBall a₀ (η / 2) :=
    ⟨hz₁NF, mem_closedBall.2 (by rw [dist_comm]; linarith)⟩
  obtain ⟨b, hbN, hbmin⟩ := hNc.exists_isMinOn ⟨_, hz₁N⟩
    (f := fun z => dist z a₀) (continuous_id.dist continuous_const).continuousOn
  have hrz : dist b a₀ ≤ dist (ψ x₁) a₀ := hbmin hz₁N
  have hrt : t₀ ≤ dist b a₀ := by
    by_contra hlt'
    have hlt := not_le.1 hlt'
    have hdisj : Disjoint (ball a₀ t₀) NF :=
      disjoint_left.2 fun z hz hzNF => ((hNF z).1 hzNF).2 (hfixO z hz).2
    exact disjoint_left.1 (hdisj.closure_right isOpen_ball) (mem_ball.2 hlt) hbN.1
  generalize hrdef : dist b a₀ = r at hrz hrt
  have hr : 0 < r := ht₀.trans_le hrt
  have hballNF : Disjoint (ball a₀ r) NF := by
    refine disjoint_left.2 fun z hz hzNF => ?_
    have hza := mem_ball.1 hz
    have hzN : z ∈ closure NF ∩ closedBall a₀ (η / 2) :=
      ⟨subset_closure hzNF, mem_closedBall.2 (by rw [dist_comm] at ha₀; linarith)⟩
    have h1 : dist b a₀ ≤ dist z a₀ := hbmin hzN
    linarith
  have hcballNF : Disjoint (closedBall a₀ r) NF := by
    rw [← closure_ball a₀ hr.ne']
    exact (hballNF.symm.closure_right hNFo).symm
  have hcballV : closedBall a₀ r ⊆ ψ '' chartDom ψ f q := fun z hz => hηV (mem_ball.2 (by
    have h1 := mem_closedBall.1 hz
    have h2 := dist_triangle z a₀ (ψ x₁)
    have h3 := dist_comm (ψ x₁) a₀
    linarith))
  have hfixball : ∀ z ∈ closedBall a₀ r, chartConj ψ f z = z := fun z hz => by
    by_contra h
    exact disjoint_left.1 hcballNF hz ((hNF z).2 ⟨hcballV hz, h⟩)
  have hb : b ∈ sphere a₀ r := mem_sphere.2 hrdef
  have hacc : ∀ s > 0, ∃ z ∈ ψ '' chartDom ψ f q ∩ ball b s, chartConj ψ f z ≠ z := by
    intro s hs
    obtain ⟨z, hzNF, hzb⟩ := Metric.mem_closure_iff.1 hbN.1 s hs
    obtain ⟨hzV, hgz⟩ := (hNF z).1 hzNF
    exact ⟨z, ⟨hzV, mem_ball.2 (by rw [dist_comm]; exact hzb)⟩, hgz⟩
  exact false_of_fixed_ball_touching hT hq hV (mapsTo_chartConj hq0 hfq) hgc
    (fun z hz => chartConj_iterate_self hq0 hfq hz) hr hcballV hfixball hb hacc

end Main

/-! ### Newman's theorem for prime order -/

/-- **Newman's theorem for prime order**, from the transfer vanishing lemma (N7). -/
theorem newmanPrimeOrder_of_degreeEqZeroOfFree (hT : DegreeEqZeroOfFree) : NewmanPrimeOrder := by
  intro n M _ _ _ _ U hU hUne
  cases n with
  | zero =>
    have := subsingleton_of_chartedSpace_zero M
    exact ⟨1, one_pos, fun _ _ _ _ _ _ => Subsingleton.elim _ _⟩
  | succ m =>
    obtain ⟨ε, hε, hfix⟩ := exists_uniform_radius (m := m) hT hU hUne
    refine ⟨ε, hε, fun q hq f hfq hsmall => ?_⟩
    rcases isClopen_iff.1 ⟨isClosed_interior_fixedPoints (m := m) hT hq f hfq, isOpen_interior⟩
      with h | h
    · exact absurd h (hfix q hq f hfq hsmall).ne_empty
    · intro x
      have h1 : x ∈ interior {x | f x = x} := h ▸ mem_univ x
      have h2 : x ∈ {x | f x = x} := interior_subset h1
      exact h2

end HSFormal.Newman

end

end _Consolidated_009

-- Source: HSFormal.Newman.Transfer
section _Consolidated_010

@[expose] public section

/-!
# N7. Transfer vanishing (Newman blueprint, module N7; §2.4, §5)

Main result: `degree_eq_zero_of_free` (statement frozen in `TransferStatement.lean` as
`DegreeEqZeroOfFree`, proved by `degreeEqZeroOfFree`): for `p` prime, `g` of period `p` and
fixed-point free on the open `W ⊆ 𝔼 = ℝ^{m+1}`, with `ldeg(g^[j]) = 1` on `W` for `0 < j < p`,
and `A` continuous, `g`-invariant, with compact fibre over `y`, `deg(A, W, y) = 0` in `ZMod p`.
It is the `R = ZMod p` case of `degree_eq_zero_of_free_of_natCast_eq_zero` (any commutative
ring `R` with `(p : R) = 0`).

Proof (blueprint T1–T5):
* **T5, local part** `push_restrictMapsTo_orientOn`: for `φ` continuous injective on `W` mapping
  an open `V ⊆ W` into an open `U`, `φ_*(o^V_u) = ldeg_u(φ) • o^U_{φ u}` (excision injectivity
  `push_incl_injective_of_iff` + `degree_spec` + `push_openIncl_orientOn`).
* **T4** `orientOn_orbit_eq_sum`: for a slice `B(x, δ)` (from N6 `exists_slice`), with
  `U_k = g^[k] B(x, δ)`, `o^W_O = Σ_{k : Fin p} (U_k ⊆ W)_*(o^{U_k}_{g^k x})`, `O = π⁻¹(π x)`
  (`orbitSet`), by `pointInj_of_isOpen_of_finite` (N5) and `push_eq_zero_of_forall_notMem` for
  the off-diagonal terms.
* **T5** `push_orbitHom_orientOn_orbitSet`: `π_*(o^W_O) = 0` in `H_{m+1}(W/⟨g⟩ | π x)`: on `U_k`,
  `π = π|U ∘ g^[p-k]`, every term equals `(π|U)_*(o^U_x)` (using `hldeg`, and
  `ldeg_iterate_period_eq_one` for `k = 0`), and `p = 0` in `R`.
* **T1–T3** in `degree_eq_zero_of_free_of_natCast_eq_zero`: half slices `B̄(x_j, δ_j / 2)` cover
  the fibre; `M = π(⋃_j B̄(x_j, δ_j / 2))` is the union of the chart-convex pieces
  `(sliceChart_j).symm '' B̄(x_j, δ_j / 2)`, so `PointInj (W/⟨g⟩) M` (N4); `K' = π⁻¹ M` is
  compact, saturated and contains the fibre; `A = Ā ∘ π` (`descend`), and every pointwise
  restriction of `π_*(o^W_{K'})` is `π_*(o^W_O) = 0`.

## Deviations from the blueprint

* `π` is N6's `orbitMk` packaged as `orbitHom : TopCat.of W ⟶ TopCat.of (OrbitQuot …)`; the orbit
  is the fibre `orbitSet … x = π⁻¹ {π x}`, and T4 sums over `Fin p`.
* The ring is general (`(p : R) = 0`) in the auxiliary results; only `degree_eq_zero_of_free`
  fixes `R = ZMod p`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology Metric Set Function

namespace HSFormal.Newman

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

section LocalTransfer

omit [CommRing R] in
lemma isCompact_setOf_val_eq (V : Set (EuclideanSpace ℝ (Fin (m + 1))))
    (t : EuclideanSpace ℝ (Fin (m + 1))) : IsCompact {v : V | (v : 𝔼) = t} :=
  Set.Subsingleton.isCompact fun _ ha _ hb => Subtype.ext (ha.trans hb.symm)

/-- Excision injectivity `H_i(V | K) ⟶ H_i(𝔼 | L')` for `K = V ∩ L'`, `L'` closed in `V`. -/
lemma push_incl_injective_of_iff {V : Set 𝔼} (hV : IsOpen V) {K : Set V} {L' : Set 𝔼}
    (hL'c : IsClosed L') (hsub : L' ⊆ V) (hiff : ∀ v : V, (v : 𝔼) ∈ L' ↔ v ∈ K) (i : ℕ) :
    Function.Injective (push R (incl (X := TopCat.of 𝔼) V) (L := K) (L' := L')
      (fun v hv => (hiff v).1 hv) i) := by
  have hrange : L' ⊆ Set.range (incl (X := TopCat.of 𝔼) V) := fun z hz => ⟨⟨z, hsub hz⟩, rfl⟩
  have := isIso_push_of_isOpenEmbedding (R := R) (f := incl (X := TopCat.of 𝔼) V)
    (isOpenEmbedding_incl hV) (L := K) (L' := L')
    (fun v hv => (hiff v).1 hv) (fun v hv => (hiff v).2 hv) hL'c hrange i
  exact injective_of_isIso _

/-- `φ|V : V ⟶ U` as a morphism of `TopCat`, for `φ` mapping `V` into `U`. -/
noncomputable def restrictMapsTo {V U : Set (EuclideanSpace ℝ (Fin (m + 1)))}
    (φ : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1)))
    (hφ : ContinuousOn φ V) (hVU : MapsTo φ V U) : TopCat.of V ⟶ TopCat.of U :=
  TopCat.ofHom ⟨hVU.restrict, hφ.mapsToRestrict hVU⟩

omit [CommRing R] in
lemma restrictMapsTo_cond {W V U : Set 𝔼} (hVW : V ⊆ W) {φ : 𝔼 → 𝔼} (hφc : ContinuousOn φ V)
    (hφi : InjOn φ W) (hVU : MapsTo φ V U) {u t : 𝔼} (hu : u ∈ V) (ht : φ u = t) :
    ∀ v, restrictMapsTo φ hφc hVU v ∈ {w : U | (w : 𝔼) = t} → v ∈ {v : V | (v : 𝔼) = u} :=
  fun v hv => hφi (hVW v.2) (hVW hu) (hv.trans ht.symm)

/-- **Local transfer (T5).** For `φ` continuous and injective on `W`, mapping the open `V ⊆ W`
into the open `U`, and `u ∈ V` with `φ u = t`, the map `H(V | u) ⟶ H(U | t)` induced by `φ`
sends `o^V_u` to `ldeg_u(φ) • o^U_t`. -/
theorem push_restrictMapsTo_orientOn {W V U : Set 𝔼} (hW : IsOpen W) (hV : IsOpen V)
    (hU : IsOpen U) (hVW : V ⊆ W) {φ : 𝔼 → 𝔼} (hφc : ContinuousOn φ W) (hφi : InjOn φ W)
    (hVU : MapsTo φ V U) {u t : 𝔼} (hu : u ∈ V) (ht : φ u = t) :
    push R (restrictMapsTo φ (hφc.mono hVW) hVU)
        (restrictMapsTo_cond hVW (hφc.mono hVW) hφi hVU hu ht) (m + 1)
        (orientOn R hV (isCompact_setOf_val_eq V u)) =
      ldeg R hW φ hφc hφi u (hVW hu) • orientOn R hU (isCompact_setOf_val_eq U t) := by
  subst ht
  have hmem : φ u ∈ U := hVU hu
  apply push_incl_injective_of_iff (R := R) hU (K := {w : U | (w : 𝔼) = φ u}) (L' := {φ u})
    isClosed_singleton (singleton_subset_iff.2 hmem) (fun w => Iff.rfl) (m + 1)
  have hK := isCompact_fibre_of_injOn hφi (hVW hu)
  have himg : Subtype.val '' {v : V | (v : 𝔼) = u} = Subtype.val '' {w : W | φ w = φ u} := by
    ext z
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact ⟨⟨v, hVW v.2⟩, congrArg φ hv, rfl⟩
    · rintro ⟨w, hw, rfl⟩
      have : (w : 𝔼) = u := hφi w.2 (hVW hu) hw
      exact ⟨⟨u, hu⟩, rfl, this.symm⟩
  have h1 := push_openIncl_orientOn (R := R) hV hW hVW (isCompact_setOf_val_eq V u) hK himg
    (fun v hv => hφi (hVW v.2) (hVW hu) hv)
  have h2 := degree_spec (R := R) (hW := hW) (A := φ) (hA := hφc) (y := φ u) hK
  -- left-hand side
  refine (push_push_apply (L' := {w : U | (w : 𝔼) = φ u}) (L'' := {φ u})
    (restrictMapsTo φ (hφc.mono hVW) hVU) (incl (X := TopCat.of 𝔼) U)
    (openIncl hVW ≫ restrictHom φ hφc) rfl _ _
    (fun v hv => hφi (hVW v.2) (hVW hu) hv) (m + 1) _).trans ?_
  refine (push_push_apply (L' := {w : W | φ w = φ u}) (L'' := {φ u}) (openIncl hVW)
    (restrictHom φ hφc) (openIncl hVW ≫ restrictHom φ hφc) rfl
    (fun v hv => hφi (hVW v.2) (hVW hu) hv) (fun _ hw => Set.mem_singleton_iff.1 hw)
    (fun v hv => hφi (hVW v.2) (hVW hu) hv) (m + 1) _).symm.trans ?_
  rw [h1, h2, map_smul]
  congr 1
  exact (push_incl_orientOn_of_subset hU (isCompact_setOf_val_eq U (φ u)) _
    (singleton_subset_iff.2 ⟨⟨φ u, hmem⟩, rfl, rfl⟩)).symm

end LocalTransfer

section Orbit

variable {p : ℕ} [NeZero p] {W : Set (EuclideanSpace ℝ (Fin (m + 1)))}
  {g : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}

/-- The quotient map `π : W ⟶ W / ⟨g⟩`, as a morphism of `TopCat`. -/
noncomputable def orbitHom (hgW : MapsTo g W W) (hgc : ContinuousOn g W)
    (hper : ∀ w ∈ W, g^[p] w = w) : TopCat.of W ⟶ TopCat.of (OrbitQuot hgW hgc hper) :=
  TopCat.ofHom ⟨orbitMk hgW hgc hper, continuous_orbitMk⟩

/-- The orbit of `x`, as the fibre `π⁻¹ (π x) ⊆ W`. -/
def orbitSet (hgW : MapsTo g W W) (hgc : ContinuousOn g W) (hper : ∀ w ∈ W, g^[p] w = w)
    (x : W) : Set W :=
  orbitMk hgW hgc hper ⁻¹' {orbitMk hgW hgc hper x}

variable {hgW : MapsTo g W W} {hgc : ContinuousOn g W} {hper : ∀ w ∈ W, g^[p] w = w}

omit [CommRing R] in
lemma mem_orbitSet_iff {x w : W} :
    w ∈ orbitSet hgW hgc hper x ↔ ∃ k < p, (w : 𝔼) = g^[k] x :=
  orbitMk_eq_orbitMk_iff

omit [CommRing R] in
lemma orbitSet_finite (x : W) : (orbitSet hgW hgc hper x).Finite := by
  have : orbitSet hgW hgc hper x = Subtype.val ⁻¹' ((fun k => g^[k] (x : 𝔼)) '' Iio p) :=
    orbitMk_preimage_singleton x
  rw [this]
  exact ((finite_Iio p).image _).preimage Subtype.val_injective.injOn

omit [CommRing R] in
lemma isCompact_orbitSet (x : W) : IsCompact (orbitSet hgW hgc hper x) :=
  (orbitSet_finite x).isCompact

omit [CommRing R] [NeZero p] in
lemma image_iterate_ball_subset (hgW : MapsTo g W W) {x : 𝔼} {δ : ℝ}
    (hcb : closedBall x δ ⊆ W) (k : ℕ) : g^[k] '' ball x δ ⊆ W :=
  image_iterate_subset hgW (ball_subset_closedBall.trans hcb) k

omit [CommRing R] in
lemma isOpen_image_iterate_ball (hW : IsOpen W) (hgW : MapsTo g W W) (hgc : ContinuousOn g W)
    (hper : ∀ w ∈ W, g^[p] w = w) {x : 𝔼} {δ : ℝ} (hcb : closedBall x δ ⊆ W) (k : ℕ) :
    IsOpen (g^[k] '' ball x δ) :=
  isOpen_image_iterate hgW hgc hper hW isOpen_ball (ball_subset_closedBall.trans hcb) k

omit [CommRing R] in
/-- In a slice, a point of `g^[k] B(x, δ)` lying on the orbit of `x` is `g^[k] x`. -/
lemma eq_of_mem_slice_of_mem_orbit {x : W} {δ : ℝ} (hδ : 0 < δ)
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j →
      Disjoint (g^[k] '' ball (x : 𝔼) δ) (g^[j] '' ball (x : 𝔼) δ))
    {k : ℕ} (hk : k < p) {z : 𝔼} (hz : z ∈ g^[k] '' ball (x : 𝔼) δ) {w : W}
    (hw : w ∈ orbitSet hgW hgc hper x) (hzw : z = w) : z = g^[k] x := by
  obtain ⟨j, hj, hwj⟩ := mem_orbitSet_iff.1 hw
  have : z ∈ g^[k] '' ball (x : 𝔼) δ ∩ (fun j => g^[j] (x : 𝔼)) '' Iio p :=
    ⟨hz, j, hj, (hzw.trans hwj).symm⟩
  rw [image_iterate_ball_inter_orbit hδ hdisj hk] at this
  exact this

/-- **(T4) Orbit decomposition.** For a slice `B(x, δ)` with translates `U_k = g^[k] B(x, δ)`,
`o^W_O = Σ_k e_k (o^{U_k}_{g^k x})` in `H_{m+1}(W | O)`, `O` the orbit of `x`. -/
theorem orientOn_orbit_eq_sum (hW : IsOpen W) (x : W) {δ : ℝ} (hδ : 0 < δ)
    (hcb : closedBall (x : 𝔼) δ ⊆ W)
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j →
      Disjoint (g^[k] '' ball (x : 𝔼) δ) (g^[j] '' ball (x : 𝔼) δ)) :
    orientOn R hW (isCompact_orbitSet (hgW := hgW) (hgc := hgc) (hper := hper) x) =
      ∑ k : Fin p, push R (openIncl (image_iterate_ball_subset hgW hcb k))
        (L := {u : g^[k] '' ball (x : 𝔼) δ | (u : 𝔼) = g^[k] x})
        (L' := orbitSet hgW hgc hper x)
        (fun u hu => eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hu rfl) (m + 1)
        (orientOn R (isOpen_image_iterate_ball hW hgW hgc hper hcb k)
          (isCompact_setOf_val_eq _ _)) := by
  classical
  have hPI := pointInj_of_isOpen_of_finite (R := R) hW
    (orbitSet_finite (hgW := hgW) (hgc := hgc) (hper := hper) x)
  rw [← sub_eq_zero]
  refine hPI _ fun w hw => ?_
  obtain ⟨k₀, hk₀, hwk₀⟩ := mem_orbitSet_iff.1 hw
  have hxb : (x : 𝔼) ∈ ball (x : 𝔼) δ := mem_ball_self hδ
  have hw1 : res R (singleton_subset_iff.2 hw) (m + 1)
      (orientOn R hW (isCompact_orbitSet (hgW := hgW) (hgc := hgc) (hper := hper) x)) =
      orientOn R hW (isCompact_singleton (x := w)) :=
    res_orientOn hW _ _ _
  have hterm : ∀ k : Fin p, res R (singleton_subset_iff.2 hw) (m + 1)
      (push R (openIncl (image_iterate_ball_subset hgW hcb k))
        (L := {u : g^[k] '' ball (x : 𝔼) δ | (u : 𝔼) = g^[k] x})
        (L' := orbitSet hgW hgc hper x)
        (fun u hu => eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hu rfl) (m + 1)
        (orientOn R (isOpen_image_iterate_ball hW hgW hgc hper hcb k)
          (isCompact_setOf_val_eq _ _))) =
      if k = ⟨k₀, hk₀⟩ then orientOn R hW (isCompact_singleton (x := w)) else 0 := by
    intro k
    have hc : ∀ u : TopCat.of (g^[k] '' ball (x : 𝔼) δ),
        openIncl (image_iterate_ball_subset hgW hcb k) u ∈ ({w} : Set W) →
          u ∈ {u : g^[k] '' ball (x : 𝔼) δ | (u : 𝔼) = g^[k] x} := fun u hu =>
      eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hw (congrArg Subtype.val hu)
    refine (push_push_apply (L' := orbitSet hgW hgc hper x) (L'' := ({w} : Set W))
      (openIncl (image_iterate_ball_subset hgW hcb k)) (𝟙 _)
      (openIncl (image_iterate_ball_subset hgW hcb k)) (Category.comp_id _)
      (fun u hu => eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hu rfl)
      (fun _ hu => singleton_subset_iff.2 hw hu) hc (m + 1) _).trans ?_
    split_ifs with hk
    · subst hk
      refine push_openIncl_orientOn (R := R) _ hW _ _ _ ?_ hc
      ext z
      constructor
      · rintro ⟨u, hu, rfl⟩
        exact ⟨w, rfl, (hu.trans hwk₀.symm).symm⟩
      · rintro ⟨w', hw', rfl⟩
        rw [mem_singleton_iff.1 hw']
        exact ⟨⟨g^[k₀] x, ⟨x, hxb, rfl⟩⟩, rfl, hwk₀.symm⟩
    · have hz : push R (openIncl (image_iterate_ball_subset hgW hcb k)) hc (m + 1) = 0 := by
        refine push_eq_zero_of_forall_notMem hc (fun u hu => ?_) (m + 1)
        have h1 : (u : 𝔼) = g^[k] x :=
        eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hw (congrArg Subtype.val hu)
        have h2 : (u : 𝔼) = g^[k₀] x := (congrArg Subtype.val hu).trans hwk₀
        have hne : (k : ℕ) ≠ k₀ := fun h => hk (Fin.ext h)
        exact Set.disjoint_left.1 (hdisj k k.2 k₀ hk₀ hne) ⟨x, hxb, rfl⟩
          ⟨x, hxb, (h1.symm.trans h2).symm⟩
      rw [hz]; rfl
  rw [map_sub, map_sum, hw1]
  simp_rw [hterm]
  simp

omit [NeZero p] in
/-- `ldeg(g^[p]) = 1` when `g^[p] = id` on `W`. -/
lemma ldeg_iterate_period_eq_one [NeZero p] (hW : IsOpen W) {w : 𝔼} (hw : w ∈ W) :
    ldeg R hW (g^[p]) (hgc.iterate hgW p) (injOn_iterate hgW hper p) w hw = 1 := by
  have hK : IsCompact {v : W | (v : 𝔼) = w} := isCompact_setOf_val_eq W w
  refine degree_eq_one_of_straightLine (R := R) (hW := hW) (A := g^[p])
    (hA := hgc.iterate hgW p) (y := g^[p] w) _ hK ⟨⟨w, hw⟩, rfl, (hper w hw).symm⟩ ?_
  intro t _ z hz
  rw [hper z z.2, hper w hw, ← add_smul, sub_add_cancel, one_smul] at hz
  exact hz

/-- The restriction `π|U : U ⟶ W / ⟨g⟩` of the quotient map to an open `U ⊆ W`. -/
noncomputable abbrev orbitHomOn {U : Set 𝔼} (hUW : U ⊆ W) :
    TopCat.of U ⟶ TopCat.of (OrbitQuot hgW hgc hper) :=
  openIncl hUW ≫ orbitHom hgW hgc hper

omit [CommRing R] [NeZero p] in
lemma mapsTo_iterate_sub_slice (hper : ∀ w ∈ W, g^[p] w = w) {x : 𝔼} {δ : ℝ} (hcb : closedBall x δ ⊆ W) {k : ℕ} (hk : k ≤ p) :
    MapsTo g^[p - k] (g^[k] '' ball x δ) (ball x δ) := by
  rintro _ ⟨b, hb, rfl⟩
  rw [iterate_sub_iterate hper hk (ball_subset_closedBall.trans hcb hb)]
  exact hb

omit [CommRing R] in
lemma orbitHomOn_cond {x : W} {δ : ℝ} (hδ : 0 < δ) (hcb : closedBall (x : 𝔼) δ ⊆ W)
    (hdisj : ∀ k < p, ∀ j < p, k ≠ j →
      Disjoint (g^[k] '' ball (x : 𝔼) δ) (g^[j] '' ball (x : 𝔼) δ)) :
    ∀ u, orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) (ball_subset_closedBall.trans hcb) u ∈
      ({orbitMk hgW hgc hper x} : Set (OrbitQuot hgW hgc hper)) →
      u ∈ {u : ball (x : 𝔼) δ | (u : 𝔼) = x} := fun u hu =>
  eq_of_mem_slice_of_mem_orbit (hgW := hgW) (hgc := hgc) (hper := hper) hδ hdisj
    (Nat.pos_of_neZero p) ⟨u, u.2, rfl⟩ (w := ⟨u, ball_subset_closedBall.trans hcb u.2⟩) hu rfl

/-- **(T5) The orbit class dies in the quotient.** With `ldeg(g^[j]) = 1` for `0 < j < p` and
`p = 0` in `R`, the image of `o^W_O`, `O` the orbit of `x`, in `H_{m+1}(W/⟨g⟩ | π x)` is `0`. -/
theorem push_orbitHom_orientOn_orbitSet [Fact p.Prime] (hW : IsOpen W)
    (hfree : ∀ w ∈ W, g w ≠ w)
    (hldeg : ∀ j, 0 < j → j < p → ∀ w (hw : w ∈ W),
      ldeg R hW (g^[j]) (hgc.iterate hgW j) (injOn_iterate hgW hper j) w hw = 1)
    (hpR : (p : R) = 0) (x : W) :
    push R (orbitHom hgW hgc hper) (L := orbitSet hgW hgc hper x)
      (L' := {orbitMk hgW hgc hper x}) (fun _ h => h) (m + 1)
      (orientOn R hW (isCompact_orbitSet x)) = 0 := by
  obtain ⟨δ, hδ, hcb, hdisj⟩ := exists_slice hW hgW hgc hper hfree x.2
  have hUW : ball (x : 𝔼) δ ⊆ W := ball_subset_closedBall.trans hcb
  set c := push R (orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) hUW)
    (L := {u : ball (x : 𝔼) δ | (u : 𝔼) = x}) (L' := {orbitMk hgW hgc hper x})
    (orbitHomOn_cond hδ hcb hdisj) (m + 1)
    (orientOn R isOpen_ball (isCompact_setOf_val_eq _ (x : 𝔼))) with hc_def
  have hterm : ∀ k : Fin p,
      push R (orbitHom hgW hgc hper) (L := orbitSet hgW hgc hper x)
        (L' := {orbitMk hgW hgc hper x}) (fun _ h => h) (m + 1)
        (push R (openIncl (image_iterate_ball_subset hgW hcb k))
          (L := {u : g^[k] '' ball (x : 𝔼) δ | (u : 𝔼) = g^[k] x})
          (L' := orbitSet hgW hgc hper x)
          (fun u hu => eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hu rfl) (m + 1)
          (orientOn R (isOpen_image_iterate_ball hW hgW hgc hper hcb k)
            (isCompact_setOf_val_eq _ _))) = c := by
    intro k
    have hkp : (k : ℕ) ≤ p := k.2.le
    have hVU := mapsTo_iterate_sub_slice hper hcb hkp
    have hVW := image_iterate_ball_subset hgW hcb k
    have hfac : openIncl hVW ≫ orbitHom hgW hgc hper =
        restrictMapsTo (g^[p - k]) ((hgc.iterate hgW (p - k)).mono hVW) hVU ≫
          orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) hUW := by
      ext u
      exact (orbitMk_iterate (hgW := hgW) (hgc := hgc) (hper := hper) (p - k) ⟨u, hVW u.2⟩
        (hUW (hVU u.2))).symm
    have hu : g^[k] (x : 𝔼) ∈ g^[k] '' ball (x : 𝔼) δ := ⟨x, mem_ball_self hδ, rfl⟩
    have ht : g^[p - k] (g^[k] (x : 𝔼)) = x := iterate_sub_iterate hper hkp x.2
    have h5 := push_restrictMapsTo_orientOn (R := R) hW
      (isOpen_image_iterate_ball hW hgW hgc hper hcb k) isOpen_ball hVW
      (hgc.iterate hgW (p - k)) (injOn_iterate hgW hper (p - k)) hVU hu ht
    have hld : ldeg R hW (g^[p - k]) (hgc.iterate hgW (p - k)) (injOn_iterate hgW hper (p - k))
        (g^[k] x) (hVW hu) = 1 := by
      rcases Nat.eq_zero_or_pos (k : ℕ) with h0 | hpos
      · simp only [h0, Nat.sub_zero]
        exact ldeg_iterate_period_eq_one (hgW := hgW) (hgc := hgc) (hper := hper) hW _
      · exact hldeg _ (by omega) (by omega) _ _
    rw [hld, one_smul] at h5
    have hKcond : ∀ u : TopCat.of (g^[k] '' ball (x : 𝔼) δ),
        (restrictMapsTo (g^[p - k]) ((hgc.iterate hgW (p - k)).mono hVW) hVU ≫
          orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) hUW) u ∈
            ({orbitMk hgW hgc hper x} : Set (OrbitQuot hgW hgc hper)) →
        u ∈ {u : g^[k] '' ball (x : 𝔼) δ | (u : 𝔼) = g^[k] x} := by
      intro u hu
      have e := ConcreteCategory.congr_hom hfac u
      have hu' : (openIncl hVW ≫ orbitHom hgW hgc hper) u ∈
          ({orbitMk hgW hgc hper x} : Set (OrbitQuot hgW hgc hper)) := by
        rw [e]; exact hu
      exact eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hu' rfl
    refine (push_push_apply (L' := orbitSet hgW hgc hper x)
      (L'' := {orbitMk hgW hgc hper x}) (openIncl hVW) (orbitHom hgW hgc hper)
      (restrictMapsTo (g^[p - k]) ((hgc.iterate hgW (p - k)).mono hVW) hVU ≫
          orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) hUW) hfac
      (fun u hu => eq_of_mem_slice_of_mem_orbit hδ hdisj k.2 u.2 hu rfl) (fun _ h => h)
      hKcond (m + 1) _).trans ?_
    refine (push_push_apply (L' := {w : ball (x : 𝔼) δ | (w : 𝔼) = x})
      (L'' := {orbitMk hgW hgc hper x})
      (restrictMapsTo (g^[p - k]) ((hgc.iterate hgW (p - k)).mono hVW) hVU)
      (orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) hUW)
      (restrictMapsTo (g^[p - k]) ((hgc.iterate hgW (p - k)).mono hVW) hVU ≫
          orbitHomOn (hgW := hgW) (hgc := hgc) (hper := hper) hUW) rfl
      (restrictMapsTo_cond hVW _ (injOn_iterate hgW hper (p - k)) hVU hu ht)
      (orbitHomOn_cond hδ hcb hdisj) hKcond (m + 1) _).symm.trans ?_
    rw [h5]
  rw [orientOn_orbit_eq_sum hW x hδ hcb hdisj, map_sum]
  simp_rw [hterm]
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul R, hpR,
    zero_smul]

end Orbit

section Main

/-- **Transfer vanishing** (blueprint §2.4), for any coefficient ring in which `p = 0`. -/
theorem degree_eq_zero_of_free_of_natCast_eq_zero {p : ℕ} [Fact p.Prime]
    {W : Set (EuclideanSpace ℝ (Fin (m + 1)))} (hW : IsOpen W)
    {g : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
    (hgW : MapsTo g W W) (hgc : ContinuousOn g W) (hper : ∀ w ∈ W, g^[p] w = w)
    (hfree : ∀ w ∈ W, g w ≠ w)
    (hldeg : ∀ j, 0 < j → j < p → ∀ w (hw : w ∈ W),
      ldeg R hW (g^[j]) (hgc.iterate hgW j) (injOn_iterate hgW hper j) w hw = 1)
    (hpR : (p : R) = 0)
    {A : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
    (hA : ContinuousOn A W) (hAg : ∀ w ∈ W, A (g w) = A w) {y : EuclideanSpace ℝ (Fin (m + 1))}
    (hK : IsCompact {w : W | A w = y}) : degree R hW A hA y hK = 0 := by
  classical
  -- (T1) a nice cover of the fibre by half slices
  have hsl : ∀ w : W, ∃ δ > 0, closedBall (w : 𝔼) δ ⊆ W ∧ ∀ k < p, ∀ j < p, k ≠ j →
      Disjoint (g^[k] '' ball (w : 𝔼) δ) (g^[j] '' ball (w : 𝔼) δ) :=
    fun w => exists_slice hW hgW hgc hper hfree w.2
  choose δ hδ hcb hdisj using hsl
  obtain ⟨t, -, htK⟩ := hK.elim_nhds_subcover
    (fun w : W => (Subtype.val ⁻¹' ball (w : 𝔼) (δ w / 2) : Set W))
    (fun w _ => (isOpen_ball.preimage continuous_subtypeVal).mem_nhds
      (mem_ball_self (half_pos (hδ w))))
  set S : Set 𝔼 := ⋃ w ∈ t, closedBall (w : 𝔼) (δ w / 2) with hS_def
  have hSW : S ⊆ W := iUnion₂_subset fun w _ =>
    (closedBall_subset_closedBall (half_le_self (hδ w).le)).trans (hcb w)
  have hSc : IsCompact S := t.isCompact_biUnion fun w _ => isCompact_closedBall _ _
  set π := orbitMk hgW hgc hper
  set M : Set (OrbitQuot hgW hgc hper) := π '' (Subtype.val ⁻¹' S) with hM_def
  set K' : Set W := π ⁻¹' M with hK'_def
  have hK'c : IsCompact K' := by
    have e : K' = Subtype.val ⁻¹' (⋃ k ∈ Iio p, g^[k] '' S) := orbitMk_preimage_image hSW
    have hT : IsCompact (⋃ k ∈ Iio p, g^[k] '' S) :=
      (finite_Iio p).isCompact_biUnion fun k _ =>
        hSc.image_of_continuousOn ((hgc.iterate hgW k).mono hSW)
    have hTW : (⋃ k ∈ Iio p, g^[k] '' S) ⊆ W :=
      iUnion₂_subset fun k _ => image_iterate_subset hgW hSW k
    rw [e, Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      Set.inter_eq_right.2 hTW]
    exact hT
  have hfib : ∀ w : W, A w = y → w ∈ K' := by
    intro w hw
    have hw' := htK hw
    simp only [mem_iUnion, mem_preimage, exists_prop] at hw'
    obtain ⟨j, hj, hwj⟩ := hw'
    refine ⟨w, ?_, rfl⟩
    show (w : 𝔼) ∈ S
    exact mem_iUnion₂.2 ⟨j, hj, ball_subset_closedBall hwj⟩
  -- (T2) factorisation `A = Ā ∘ π`
  let Abar : TopCat.of (OrbitQuot hgW hgc hper) ⟶ TopCat.of 𝔼 :=
    TopCat.ofHom (descend hgW hgc hper A hA hAg)
  have hfac : orbitHom hgW hgc hper ≫ Abar = restrictHom A hA := rfl
  have hAbar : ∀ q, Abar q ∈ ({y} : Set 𝔼) → q ∈ M := by
    intro q hq
    obtain ⟨w, rfl⟩ := surjective_orbitMk (hgW := hgW) (hgc := hgc) (hper := hper) q
    exact hfib w hq
  have hdeg := push_orientOn_eq_degree_smul (R := R) (hW := hW) (hA := hA) hK hK'c hfib
  have hdeg2 := (push_push_apply (R := R) (L := K') (L' := M) (L'' := {y})
    (orbitHom hgW hgc hper) Abar (restrictHom A hA) hfac (fun _ h => h) hAbar
    (fun w hw => hfib w hw) (m + 1) (orientOn R hW hK'c)).trans hdeg
  -- (T3–T5) the class `π_* o_{K'}` vanishes
  have hzero : push R (orbitHom hgW hgc hper) (L := K') (L' := M) (fun _ h => h) (m + 1)
      (orientOn R hW hK'c) = 0 := by
    -- `P(π K')` from the chart-convex pieces `π (B̄(x_j, δ_j / 2))`
    let P : W → ConvexPiece (TopCat.of (OrbitQuot hgW hgc hper)) m := fun j =>
      { e := sliceChart hgW hgc hper (hδ j) (hcb j) (hdisj j)
        C := closedBall (j : 𝔼) (δ j / 2)
        convex := convex_closedBall _ _
        compact := isCompact_closedBall _ _
        subset := closedBall_subset_ball (half_lt_self (hδ j)) }
    have hT2 : T2Space (TopCat.of (OrbitQuot hgW hgc hper)) :=
      inferInstanceAs (T2Space (OrbitQuot hgW hgc hper))
    have hPI := (vanishAbove_pointInj_biUnion_pieces (R := R) t P).2
    have hMU : (⋃ j ∈ t, (P j).carrier) = M := by
      rw [hM_def, hS_def, preimage_iUnion₂, image_iUnion₂]
      refine iUnion₂_congr fun j _ => ?_
      exact sliceChart_symm_image (hδ := hδ j) (hcb := hcb j) (hdisj := hdisj j)
        (closedBall_subset_ball (half_lt_self (hδ j)))
    rw [hMU] at hPI
    -- (T3) pointwise reduction to orbits
    refine hPI _ fun z hz => ?_
    obtain ⟨x, rfl⟩ := surjective_orbitMk (hgW := hgW) (hgc := hgc) (hper := hper) z
    have hOK : orbitSet hgW hgc hper x ⊆ K' := fun w hw => by
      show π w ∈ M
      rw [show π w = π x from hw]
      exact hz
    refine (push_res_apply (orbitHom hgW hgc hper) (L₂' := {π x}) hOK
      (singleton_subset_iff.2 hz) (fun _ h => h) (fun _ h => h) (m + 1) _).trans ?_
    rw [res_orientOn hW hK'c (isCompact_orbitSet x) hOK]
    exact push_orbitHom_orientOn_orbitSet hW hfree hldeg hpR x
  rw [hzero, map_zero] at hdeg2
  exact (smul_orient_eq_zero_iff (convex_singleton y) Bornology.isBounded_singleton
    (singleton_nonempty y) _).1 hdeg2.symm

end Main

end HSFormal.Newman

namespace HSFormal.Newman

/-- **Transfer vanishing** (blueprint §2.4, the hardest lemma): the degree, in `ZMod p`, of a
`⟨g⟩`-invariant map over a value whose fibre is acted on freely by `g` (of prime period `p`) is
`0`, provided every iterate `g^[j]`, `0 < j < p`, has local degree `1` everywhere on `W`. -/
theorem degree_eq_zero_of_free (p : ℕ) [Fact p.Prime] {m : ℕ}
    {W : Set (EuclideanSpace ℝ (Fin (m + 1)))} (hW : IsOpen W)
    {g : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
    (hgW : Set.MapsTo g W W) (hgc : ContinuousOn g W) (hper : ∀ w ∈ W, g^[p] w = w)
    (hfree : ∀ w ∈ W, g w ≠ w)
    (hldeg : ∀ j, 0 < j → j < p → ∀ w (hw : w ∈ W),
      ldeg (ZMod p) hW (g^[j]) (hgc.iterate hgW j) (injOn_iterate hgW hper j) w hw = 1)
    {A : EuclideanSpace ℝ (Fin (m + 1)) → EuclideanSpace ℝ (Fin (m + 1))}
    (hA : ContinuousOn A W) (hAg : ∀ w ∈ W, A (g w) = A w)
    {y : EuclideanSpace ℝ (Fin (m + 1))} (hK : IsCompact {w : W | A w = y}) :
    degree (ZMod p) hW A hA y hK = 0 :=
  degree_eq_zero_of_free_of_natCast_eq_zero hW hgW hgc hper hfree hldeg (ZMod.natCast_self p)
    hA hAg hK

/-- The frozen statement `DegreeEqZeroOfFree` holds. -/
theorem degreeEqZeroOfFree : DegreeEqZeroOfFree := by
  intro p _ m W hW g hgW hgc hper hfree hldeg A hA hAg y hK
  exact degree_eq_zero_of_free p hW hgW hgc hper hfree hldeg hA hAg hK

end HSFormal.Newman

end

end _Consolidated_010

-- Source: HSFormal.Newman.Newman
section _Consolidated_011

@[expose] public section

/-!
# Newman's theorem for prime-order periodic homeomorphisms

`HSFormal.NewmanPrimeOrder` (the published input of `HSFormal.WeakInputs`), proved: the mod-`p`
transfer `degreeEqZeroOfFree` (N7) combined with Claims 1, 2′ and the main argument (N8, N9).
See `blueprint/newman.md`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Newman

theorem newmanPrimeOrder : NewmanPrimeOrder :=
  newmanPrimeOrder_of_degreeEqZeroOfFree degreeEqZeroOfFree

end HSFormal.Newman

end

end _Consolidated_011
