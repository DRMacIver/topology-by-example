/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.TypeStar

/-!
# Wedges with a flexible summand are not rigid

A homeomorphism `φ` of `X` that fixes the basepoint `x₀` extends to the wedge `X ∨ Y` by the
identity on `Y`, and the extension is not the identity when `φ` is not. So the closed-point wedge
`ClosedPointWedge X Y` is not rigid as soon as `X` has a homeomorphism other than the identity
fixing its canonical basepoint (`ClosedPointWedge.not_rigidSpace_of_fix_left`), and symmetrically
for `Y`. Three cases supply such a homeomorphism:

* `X` is a `T₁` space with a dispersion point that is not rigid: its canonical basepoint is its
  unique dispersion point (`ClosedPointWedge.eq_of_isTotallyDisconnected_compl`), which every
  homeomorphism fixes;
* `X` is homogeneous but not uniquely homogeneous: two homeomorphisms with the same value at some
  point give a nontrivial homeomorphism fixing that point, and homogeneity moves it to the
  basepoint;
* `X` is strongly locally homogeneous and not discrete: a point other than the basepoint that is
  not isolated can be moved by a homeomorphism that is the identity outside a neighbourhood
  missing the (closed) basepoint.

The `T₁` hypothesis in the first case cannot be dropped. In the three-point space `{p, a, b}` whose
nonempty open sets are those containing `p`, the point `p` is the only dispersion point and it is
not closed; the canonical basepoint is then `a` or `b`, no homeomorphism other than the identity
fixes it, and the wedge with the Sierpiński space at its closed point is rigid.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

universe u v

namespace TopologyByExample

namespace WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem exists_inl_or_inr (z : WedgeAt X Y x₀ y₀) : (∃ x, z = inl x) ∨ ∃ y, z = inr y := by
  rcases z with _ | ⟨x, hx⟩ | ⟨y, hy⟩
  · exact Or.inl ⟨x₀, (inl_base).symm⟩
  · exact Or.inl ⟨x, (inl_of_ne hx).symm⟩
  · exact Or.inr ⟨y, (inr_of_ne hy).symm⟩

/-- A homeomorphism of `X` fixing `x₀`, extended to the wedge by the identity on `Y`. -/
def extendLeft (φ : X ≃ₜ X) (hφ : φ x₀ = x₀) : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀ :=
  have hφ' : φ.symm x₀ = x₀ := by rw [φ.symm_apply_eq, hφ]
  have hb : ∀ ψ : X ≃ₜ X, ψ x₀ = x₀ →
      (inl ∘ ψ) x₀ = (inr : Y → WedgeAt X Y x₀ y₀) y₀ := fun ψ hψ ↦ by
    simp [hψ]
  have key : ∀ ψ χ : X ≃ₜ X, ψ x₀ = x₀ → χ x₀ = x₀ → (∀ x, χ (ψ x) = x) →
      ∀ z : WedgeAt X Y x₀ y₀, paste (inl ∘ χ) inr (paste (inl ∘ ψ) inr z) = z := by
    intro ψ χ hψ hχ hχψ z
    rcases exists_inl_or_inr z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · simp [hχψ]
    · rw [paste_inr _ _ (hb ψ hψ), paste_inr _ _ (hb χ hχ)]
  { toFun := paste (inl ∘ φ) inr
    invFun := paste (inl ∘ φ.symm) inr
    left_inv := key φ φ.symm hφ hφ' (by simp)
    right_inv := key φ.symm φ hφ' hφ (by simp)
    continuous_toFun := continuous_paste (continuous_inl.comp φ.continuous) continuous_inr
      (hb φ hφ)
    continuous_invFun := continuous_paste (continuous_inl.comp φ.symm.continuous)
      continuous_inr (hb φ.symm hφ') }

theorem extendLeft_inl (φ : X ≃ₜ X) (hφ : φ x₀ = x₀) (x : X) :
    extendLeft (Y := Y) (y₀ := y₀) φ hφ (inl x) = inl (φ x) :=
  paste_inl _ _ x

/-- If `X` has a homeomorphism other than the identity fixing `x₀`, the wedge is not rigid. -/
theorem not_rigidSpace_of_fix_left (φ : X ≃ₜ X) (hφ : φ x₀ = x₀)
    (hne : φ ≠ Homeomorph.refl X) : ¬RigidSpace (WedgeAt X Y x₀ y₀) := fun h ↦ hne <| by
  have hΦ := h.out (extendLeft φ hφ)
  ext x
  have := congrArg (fun f : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀ ↦ f (inl x)) hΦ
  simp only [extendLeft_inl, Homeomorph.refl_apply] at this
  exact inl_injective this

end WedgeAt

namespace ClosedPointWedge

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The closed-point wedge is not rigid if `X` has a homeomorphism other than the identity
fixing its canonical basepoint. -/
theorem not_rigidSpace_of_fix_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y] (φ : X ≃ₜ X)
    (hφ : φ (canonicalBasepoint hX) = canonicalBasepoint hX) (hne : φ ≠ Homeomorph.refl X) :
    ¬RigidSpace (ClosedPointWedge X Y) := fun h ↦
  WedgeAt.not_rigidSpace_of_fix_left (Y := Y) (y₀ := canonicalBasepoint hY) φ hφ hne
    ((Homeomorph.rigidSpace_iff equivWedgeAt).1 h)

/-- The two closed-point wedges `X ∨ Y` and `Y ∨ X` are homeomorphic. -/
def wedgeComm [hX : HasClosedPoint X] [hY : HasClosedPoint Y] :
    ClosedPointWedge X Y ≃ₜ ClosedPointWedge Y X :=
  equivWedgeAt.trans (WedgeAt.swapHomeomorph.trans equivWedgeAt.symm)

/-- The closed-point wedge is not rigid if `Y` has a homeomorphism other than the identity
fixing its canonical basepoint. -/
theorem not_rigidSpace_of_fix_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y] (ψ : Y ≃ₜ Y)
    (hψ : ψ (canonicalBasepoint hY) = canonicalBasepoint hY) (hne : ψ ≠ Homeomorph.refl Y) :
    ¬RigidSpace (ClosedPointWedge X Y) := fun h ↦
  not_rigidSpace_of_fix_left (Y := X) ψ hψ hne ((Homeomorph.rigidSpace_iff wedgeComm).1 h)

/-! ### Dispersion points -/

/-- The image of a totally disconnected set under a homeomorphism is totally disconnected. -/
theorem _root_.IsTotallyDisconnected.image_homeomorph {s : Set X} (hs : IsTotallyDisconnected s)
    (φ : X ≃ₜ X) : IsTotallyDisconnected (φ '' s) := by
  intro t hts ht
  have hpre : φ.symm '' t ⊆ s := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, rfl⟩ := hts hy
    simpa using hx
  have := (hs _ hpre (ht.image _ φ.symm.continuous.continuousOn)).image φ
  simpa [Set.image_image] using this

/-- In a preconnected `T₁` space, two points with totally disconnected complements coincide. -/
theorem eq_of_isTotallyDisconnected_compl [T1Space X] [PreconnectedSpace X]
    {p q : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (hq : IsTotallyDisconnected ({q}ᶜ : Set X)) : p = q := by
  by_contra hpq
  -- `{q}ᶜ` is open and not a singleton, so it is not preconnected.
  have hqo : IsOpen ({q}ᶜ : Set X) := isOpen_compl_singleton
  have hns : ¬({q}ᶜ : Set X).Subsingleton := by
    intro hsub
    have hpq' : p ∈ ({q}ᶜ : Set X) := hpq
    have heq : ({q}ᶜ : Set X) = {p} :=
      eq_singleton_iff_unique_mem.2 ⟨hpq', fun z hz ↦ hsub hz hpq'⟩
    have hopen : IsOpen ({p} : Set X) := heq ▸ hqo
    rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h | h
    · exact (singleton_nonempty p).ne_empty h
    · have : q ∈ ({p} : Set X) := h ▸ mem_univ q
      exact hpq this.symm
  have hnc : ¬IsPreconnected ({q}ᶜ : Set X) := fun hc ↦ hns (hq _ subset_rfl hc)
  simp only [IsPreconnected, not_forall, exists_prop] at hnc
  obtain ⟨u, v, hu, hv, hcov, ⟨a, ha, hau⟩, ⟨b, hb, hbv⟩, hdisj⟩ := hnc
  rw [not_nonempty_iff_eq_empty] at hdisj
  -- Without loss of generality `p ∈ u`.
  wlog hpu : p ∈ u generalizing u v a b
  · have hpv : p ∈ v := (hcov (show p ∈ ({q}ᶜ : Set X) from hpq)).resolve_left hpu
    exact this v u hv hu (by rwa [union_comm]) b hb hbv (by rwa [inter_comm v u]) a ha hau hpv
  -- `A = {q}ᶜ ∩ u` is open; its complement `B ∪ {q}` is preconnected and misses `p`.
  set A : Set X := {q}ᶜ ∩ u with hA
  have hAo : IsOpen A := hqo.inter hu
  have hAc : IsPreconnected Aᶜ := by
    rw [isPreconnected_iff_subset_of_disjoint]
    intro u' v' hu' hv' hcov' hdisj'
    have hqA : q ∈ Aᶜ := fun h ↦ h.1 rfl
    rcases hcov' hqA with hq' | hq'
    · left
      -- `D = Aᶜ ∩ v'` is clopen and misses `q`, hence empty.
      set D : Set X := Aᶜ ∩ v' with hD
      have hDc : IsClosed D := by
        have : D = Aᶜ ∩ u'ᶜ := by
          ext z
          refine ⟨fun ⟨hzA, hzv⟩ ↦ ⟨hzA, fun hzu ↦ ?_⟩, fun ⟨hzA, hzu⟩ ↦
            ⟨hzA, (hcov' hzA).resolve_left hzu⟩⟩
          have : z ∈ Aᶜ ∩ (u' ∩ v') := ⟨hzA, hzu, hzv⟩
          rw [hdisj'] at this
          exact this
        rw [this]
        exact hAo.isClosed_compl.inter hu'.isClosed_compl
      have hDo : IsOpen D := by
        have : D = ({q}ᶜ ∩ v) ∩ v' := by
          ext z
          constructor
          · rintro ⟨hzA, hzv'⟩
            have hzq : z ≠ q := fun hzq ↦ by
              subst hzq
              have : z ∈ Aᶜ ∩ (u' ∩ v') := ⟨hqA, hq', hzv'⟩
              rw [hdisj'] at this
              exact this
            have hzu : z ∉ u := fun hzu ↦ hzA ⟨hzq, hzu⟩
            exact ⟨⟨hzq, (hcov hzq).resolve_left hzu⟩, hzv'⟩
          · rintro ⟨⟨hzq, hzv⟩, hzv'⟩
            refine ⟨fun ⟨_, hzu⟩ ↦ ?_, hzv'⟩
            have : z ∈ {q}ᶜ ∩ (u ∩ v) := ⟨hzq, hzu, hzv⟩
            rw [hdisj] at this
            exact this
        rw [this]
        exact (hqo.inter hv).inter hv'
      rcases isClopen_iff.1 ⟨hDc, hDo⟩ with h | h
      · intro z hz
        refine (hcov' hz).resolve_right fun hzv ↦ ?_
        have : z ∈ D := ⟨hz, hzv⟩
        rw [h] at this
        exact this
      · exfalso
        have : q ∈ D := h ▸ mem_univ q
        have : q ∈ Aᶜ ∩ (u' ∩ v') := ⟨hqA, hq', this.2⟩
        rw [hdisj'] at this
        exact this
    · right
      set D : Set X := Aᶜ ∩ u' with hD
      have hDc : IsClosed D := by
        have : D = Aᶜ ∩ v'ᶜ := by
          ext z
          refine ⟨fun ⟨hzA, hzu⟩ ↦ ⟨hzA, fun hzv ↦ ?_⟩, fun ⟨hzA, hzv⟩ ↦
            ⟨hzA, (hcov' hzA).resolve_right hzv⟩⟩
          have : z ∈ Aᶜ ∩ (u' ∩ v') := ⟨hzA, hzu, hzv⟩
          rw [hdisj'] at this
          exact this
        rw [this]
        exact hAo.isClosed_compl.inter hv'.isClosed_compl
      have hDo : IsOpen D := by
        have : D = ({q}ᶜ ∩ v) ∩ u' := by
          ext z
          constructor
          · rintro ⟨hzA, hzu'⟩
            have hzq : z ≠ q := fun hzq ↦ by
              subst hzq
              have : z ∈ Aᶜ ∩ (u' ∩ v') := ⟨hqA, hzu', hq'⟩
              rw [hdisj'] at this
              exact this
            have hzu : z ∉ u := fun hzu ↦ hzA ⟨hzq, hzu⟩
            exact ⟨⟨hzq, (hcov hzq).resolve_left hzu⟩, hzu'⟩
          · rintro ⟨⟨hzq, hzv⟩, hzu'⟩
            refine ⟨fun ⟨_, hzu⟩ ↦ ?_, hzu'⟩
            have : z ∈ {q}ᶜ ∩ (u ∩ v) := ⟨hzq, hzu, hzv⟩
            rw [hdisj] at this
            exact this
        rw [this]
        exact (hqo.inter hv).inter hu'
      rcases isClopen_iff.1 ⟨hDc, hDo⟩ with h | h
      · intro z hz
        refine (hcov' hz).resolve_left fun hzu ↦ ?_
        have : z ∈ D := ⟨hz, hzu⟩
        rw [h] at this
        exact this
      · exfalso
        have : q ∈ D := h ▸ mem_univ q
        have : q ∈ Aᶜ ∩ (u' ∩ v') := ⟨hqA, this.2, hq'⟩
        rw [hdisj'] at this
        exact this
  -- `Aᶜ` lies in `{p}ᶜ` and contains the two points `q` and `b`.
  have hsub : Aᶜ ⊆ ({p}ᶜ : Set X) := by
    intro z hz hzp
    rw [mem_singleton_iff] at hzp
    subst hzp
    exact hz ⟨hpq, hpu⟩
  have hbA : b ∈ Aᶜ := fun h ↦ by
    have : b ∈ {q}ᶜ ∩ (u ∩ v) := ⟨hb, h.2, hbv⟩
    rw [hdisj] at this
    exact this
  have hqA : q ∈ Aᶜ := fun h ↦ h.1 rfl
  exact hb (hp _ hsub hAc hqA hbA).symm

/-- Every homeomorphism of a preconnected `T₁` space fixes a point with totally disconnected
complement. -/
theorem homeomorph_apply_eq_of_isTotallyDisconnected_compl [T1Space X] [PreconnectedSpace X]
    {p : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (φ : X ≃ₜ X) : φ p = p := by
  refine (eq_of_isTotallyDisconnected_compl hp ?_).symm
  have := hp.image_homeomorph φ
  rwa [Set.image_compl_eq φ.bijective, image_singleton] at this

/-- Case (a): a non-rigid `T₁` summand with a dispersion point makes the wedge non-rigid. -/
theorem not_rigidSpace_of_hasDispersionPoint_left [hX : HasClosedPoint X] [HasClosedPoint Y]
    [T1Space X] [HasDispersionPoint X] (hrig : ¬RigidSpace X) :
    ¬RigidSpace (ClosedPointWedge X Y) := by
  obtain ⟨φ, hφ⟩ : ∃ φ : X ≃ₜ X, φ ≠ Homeomorph.refl X := by
    by_contra h
    push Not at h
    exact hrig ⟨h⟩
  have hd := isTotallyDisconnected_compl_canonicalBasepoint hX exists_closed_dispersion_of_t1
  exact not_rigidSpace_of_fix_left φ (homeomorph_apply_eq_of_isTotallyDisconnected_compl hd φ) hφ

/-! ### Homogeneous spaces -/

/-- A homogeneous space that is not uniquely homogeneous has, at every point, a homeomorphism other
than the identity fixing it. -/
theorem exists_homeomorph_fix_of_homogeneous [HomogeneousSpace X]
    (h : ¬UniquelyHomogeneousSpace X) (x₀ : X) :
    ∃ φ : X ≃ₜ X, φ x₀ = x₀ ∧ φ ≠ Homeomorph.refl X := by
  obtain ⟨x, y, hxy⟩ : ∃ x y : X, ¬∃! g : X ≃ₜ X, g x = y := by
    by_contra hc
    push Not at hc
    exact h ⟨hc⟩
  obtain ⟨g₁, hg₁⟩ := HomogeneousSpace.out x y
  obtain ⟨g₂, hg₂, hne⟩ : ∃ g₂ : X ≃ₜ X, g₂ x = y ∧ g₂ ≠ g₁ := by
    by_contra hc
    push Not at hc
    exact hxy ⟨g₁, hg₁, fun g hg ↦ hc g hg⟩
  obtain ⟨γ, hγ⟩ := HomogeneousSpace.out x x₀
  -- `ψ = g₂⁻¹ g₁` fixes `x`; conjugate it by `γ`.
  let ψ : X ≃ₜ X := g₁.trans g₂.symm
  have hψx : ψ x = x := by simp [ψ, hg₁, ← hg₂]
  have hψ : ψ ≠ Homeomorph.refl X := fun hψ ↦ hne <| by
    ext z
    have := congrArg (fun f : X ≃ₜ X ↦ g₂ (f z)) hψ
    simp only [ψ, Homeomorph.trans_apply, Homeomorph.apply_symm_apply,
      Homeomorph.refl_apply] at this
    exact this.symm
  refine ⟨γ.symm.trans (ψ.trans γ), by simp [← hγ, hψx], fun hφ ↦ hψ ?_⟩
  ext z
  have := congrArg (fun f : X ≃ₜ X ↦ γ.symm (f (γ z))) hφ
  simpa using this

/-- Case (b): a homogeneous summand that is not uniquely homogeneous makes the wedge
non-rigid. -/
theorem not_rigidSpace_of_homogeneous_left [hX : HasClosedPoint X] [HasClosedPoint Y]
    [HomogeneousSpace X] (h : ¬UniquelyHomogeneousSpace X) :
    ¬RigidSpace (ClosedPointWedge X Y) := by
  obtain ⟨φ, hφ, hne⟩ := exists_homeomorph_fix_of_homogeneous h (canonicalBasepoint hX)
  exact not_rigidSpace_of_fix_left φ hφ hne

/-- Case (a) for the right summand. -/
theorem not_rigidSpace_of_hasDispersionPoint_right [HasClosedPoint X] [HasClosedPoint Y]
    [T1Space Y] [HasDispersionPoint Y] (hrig : ¬RigidSpace Y) :
    ¬RigidSpace (ClosedPointWedge X Y) := fun h ↦
  not_rigidSpace_of_hasDispersionPoint_left (Y := X) hrig
    ((Homeomorph.rigidSpace_iff wedgeComm).1 h)

/-- Case (b) for the right summand. -/
theorem not_rigidSpace_of_homogeneous_right [HasClosedPoint X] [HasClosedPoint Y]
    [HomogeneousSpace Y] (h : ¬UniquelyHomogeneousSpace Y) :
    ¬RigidSpace (ClosedPointWedge X Y) := fun hr ↦
  not_rigidSpace_of_homogeneous_left (Y := X) h ((Homeomorph.rigidSpace_iff wedgeComm).1 hr)

/-! ### Strongly locally homogeneous spaces -/

/-- An open set containing a point that is not isolated contains another point. -/
theorem exists_ne_of_not_isOpen_singleton {U : Set X} (hU : IsOpen U) {a : X} (ha : a ∈ U)
    (hna : ¬IsOpen ({a} : Set X)) : ∃ b ∈ U, b ≠ a := by
  by_contra h
  push Not at h
  exact hna (by rwa [show U = {a} from eq_singleton_iff_unique_mem.2 ⟨ha, h⟩] at hU)

/-- A strongly locally homogeneous space that is not discrete has a homeomorphism other than the
identity fixing any given closed point. -/
theorem exists_homeomorph_fix_of_stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X]
    (hdisc : ¬DiscreteTopology X) {x₀ : X} (hx₀ : IsClosed ({x₀} : Set X)) :
    ∃ φ : X ≃ₜ X, φ x₀ = x₀ ∧ φ ≠ Homeomorph.refl X := by
  obtain ⟨w, hw⟩ : ∃ w : X, ¬IsOpen ({w} : Set X) := by
    by_contra h
    push Not at h
    exact hdisc (discreteTopology_iff_isOpen_singleton.2 h)
  -- a point other than `x₀` that is not isolated
  obtain ⟨z, hz, hzx⟩ : ∃ z : X, ¬IsOpen ({z} : Set X) ∧ z ≠ x₀ := by
    by_cases hwx : w = x₀
    · subst hwx
      obtain ⟨U, hU, hwU, -, hmove⟩ := StronglyLocallyHomogeneousSpace.out w univ isOpen_univ
        (mem_univ w)
      obtain ⟨y, hyU, hyw⟩ := exists_ne_of_not_isOpen_singleton hU hwU hw
      obtain ⟨h, hh, -⟩ := hmove w hwU y hyU
      refine ⟨y, fun hy ↦ hw ?_, hyw⟩
      have := h.symm.isOpenMap _ hy
      rwa [image_singleton, ← hh, Homeomorph.symm_apply_apply] at this
    · exact ⟨w, hw, hwx⟩
  obtain ⟨U, hU, hzU, hUsub, hmove⟩ :=
    StronglyLocallyHomogeneousSpace.out z _ hx₀.isOpen_compl hzx
  obtain ⟨z', hz'U, hz'z⟩ := exists_ne_of_not_isOpen_singleton hU hzU hz
  obtain ⟨φ, hφz, hφout⟩ := hmove z hzU z' hz'U
  refine ⟨φ, hφout x₀ fun h ↦ hUsub h (mem_singleton x₀), fun he ↦ hz'z ?_⟩
  rw [← hφz, he, Homeomorph.refl_apply, id]

/-- Case (c): a strongly locally homogeneous summand that is not discrete makes the wedge
non-rigid. -/
theorem not_rigidSpace_of_stronglyLocallyHomogeneous_left [hX : HasClosedPoint X]
    [HasClosedPoint Y] [StronglyLocallyHomogeneousSpace X] (h : ¬DiscreteTopology X) :
    ¬RigidSpace (ClosedPointWedge X Y) := by
  obtain ⟨φ, hφ, hne⟩ :=
    exists_homeomorph_fix_of_stronglyLocallyHomogeneous h (isClosed_canonicalBasepoint hX)
  exact not_rigidSpace_of_fix_left φ hφ hne

/-- Case (c) for the right summand. -/
theorem not_rigidSpace_of_stronglyLocallyHomogeneous_right [HasClosedPoint X] [HasClosedPoint Y]
    [StronglyLocallyHomogeneousSpace Y] (h : ¬DiscreteTopology Y) :
    ¬RigidSpace (ClosedPointWedge X Y) := fun hr ↦
  not_rigidSpace_of_stronglyLocallyHomogeneous_left (Y := X) h
    ((Homeomorph.rigidSpace_iff wedgeComm).1 hr)

/-! ### The transfer statements -/

/-- Transfer clauses for case (a): if the wedge is rigid, so is a `T₁` summand with a dispersion
point. -/
theorem wedge_dispersion_not_rigid :
    (HasClosedPoint X → HasClosedPoint Y → T1Space X → HasDispersionPoint X →
        RigidSpace (ClosedPointWedge X Y) → RigidSpace X) ∧
      (HasClosedPoint X → HasClosedPoint Y → T1Space Y → HasDispersionPoint Y →
        RigidSpace (ClosedPointWedge X Y) → RigidSpace Y) :=
  ⟨fun _ _ _ _ h ↦ by_contra fun hX ↦ not_rigidSpace_of_hasDispersionPoint_left hX h,
    fun _ _ _ _ h ↦ by_contra fun hY ↦ not_rigidSpace_of_hasDispersionPoint_right hY h⟩

/-- Transfer clauses for case (b): if the wedge is rigid, a homogeneous summand is uniquely
homogeneous. -/
theorem wedge_homogeneous_not_rigid :
    (HasClosedPoint X → HasClosedPoint Y → HomogeneousSpace X →
        RigidSpace (ClosedPointWedge X Y) → UniquelyHomogeneousSpace X) ∧
      (HasClosedPoint X → HasClosedPoint Y → HomogeneousSpace Y →
        RigidSpace (ClosedPointWedge X Y) → UniquelyHomogeneousSpace Y) :=
  ⟨fun _ _ _ h ↦ by_contra fun hX ↦ not_rigidSpace_of_homogeneous_left hX h,
    fun _ _ _ h ↦ by_contra fun hY ↦ not_rigidSpace_of_homogeneous_right hY h⟩

/-- Transfer clauses for case (c): if the wedge is rigid, a strongly locally homogeneous summand is
discrete. -/
theorem wedge_stronglyLocallyHomogeneous_not_rigid :
    (HasClosedPoint X → HasClosedPoint Y → StronglyLocallyHomogeneousSpace X →
        RigidSpace (ClosedPointWedge X Y) → DiscreteTopology X) ∧
      (HasClosedPoint X → HasClosedPoint Y → StronglyLocallyHomogeneousSpace Y →
        RigidSpace (ClosedPointWedge X Y) → DiscreteTopology Y) :=
  ⟨fun _ _ _ h ↦ by_contra fun hX ↦ not_rigidSpace_of_stronglyLocallyHomogeneous_left hX h,
    fun _ _ _ h ↦ by_contra fun hY ↦ not_rigidSpace_of_stronglyLocallyHomogeneous_right hY h⟩

end ClosedPointWedge

end TopologyByExample
