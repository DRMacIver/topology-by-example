/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.OpenColouring.CliquePoset
import TopologyByExample.Forcing.Cardinals.DefinableInjection
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.OpenColouring.Avoiding
import TopologyByExample.Forcing.Poset.Superset

/-!
# The poset of finite sets of points for an open colouring

Assume `CH`, and let `X` be a set of at most `ℵ₁` reals with a symmetric open colouring which is not
a countable union of sets without pairs of the first colour. The clique poset for a sequence `y` of
points of `X` has finite sets of indices as conditions. We replace these sets by their images under
`y`. This gives a poset of finite subsets of `X` whose pairs have the first colour. In each larger
model with the same `ω₁` and the same countable sets of finite sequences, the clique poset has the
countable chain condition, and hence the new poset has no uncountable antichain
(`exists_thinOver_poset_of_ch`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The poset `Q` of the model `M` has no uncountable antichain in any larger model with the same
`ω₁` and the same countable sets of finite sequences of elements of `X`. -/
@[expose] def ThinOver {M : Set ZFSet.{u}} [TransitiveModel M] (X : ZFSet.{u})
    (Q : ForcingPoset M) : Prop :=
  ∀ K : Set ZFSet.{u}, ∀ _ : TransitiveModel K, M ⊆ K → aleph1In K = aleph1In M →
    (∀ Z ∈ cntSubsetsIn K (finSeqs X), Z ∈ cntSubsetsIn M (finSeqs X)) → ThinIn K Q

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ThinOver.hasCCC {X : ZFSet.{u}} {Q : ForcingPoset M} (h : ThinOver X Q) : HasCCC M Q :=
  fun A hA hanti ↦ h M inferInstance subset_rfl rfl (fun _ hZ ↦ hZ) A hA hanti.1 hanti.2

/-- The set `F` consists of the values of `y` on `F₀`. -/
private def Img (X y F₀ F : ZFSet.{u}) : Prop :=
  F ⊆ X ∧ ∀ x ∈ X, x ∈ F ↔ ∃ a ∈ F₀, ZFSet.pair a x ∈ y

private theorem Img.eq {X y F₀ F F' : ZFSet.{u}} (h : Img X y F₀ F) (h' : Img X y F₀ F') :
    F = F' :=
  ZFSet.ext fun x ↦ ⟨fun hx ↦ (h'.2 x (h.1 hx)).mpr ((h.2 x (h.1 hx)).mp hx),
    fun hx ↦ (h.2 x (h'.1 hx)).mpr ((h'.2 x (h'.1 hx)).mp hx)⟩

private theorem Img.subset_iff {O X y F₀ F F₀' F' : ZFSet.{u}} (hy : IsInjection O X y)
    (hF₀ : F₀ ⊆ O) (hF₀' : F₀' ⊆ O) (h : Img X y F₀ F) (h' : Img X y F₀' F') :
    F ⊆ F' ↔ F₀ ⊆ F₀' := by
  have hp {a : ZFSet.{u}} (ha : a ∈ O) :=
    pair_apply_mem (isFunction_of_isFunc hy.1) ((dom_eq_of_isFunc hy.1).symm ▸ ha)
  constructor
  · intro hs a ha
    have hx := apply_mem_codomain hy.1 (hF₀ ha)
    obtain ⟨b, hb, hbx⟩ := (h'.2 _ hx).mp (hs ((h.2 _ hx).mpr ⟨a, ha, hp (hF₀ ha)⟩))
    exact hy.2 a (hF₀ ha) b (hF₀' hb) _ hx (hp (hF₀ ha)) hbx ▸ hb
  · intro hs x hx
    obtain ⟨a, ha, hax⟩ := (h.2 x (h.1 hx)).mp hx
    exact (h'.2 x (h.1 hx)).mpr ⟨a, hs ha, hax⟩

/-- **The poset for an open colouring**: under `CH`, if `X ⊆ ω^ω` has size `≤ ℵ₁` (via
`eX : X ↪ ω₁`) and the symmetric `B` is not `σ`-`K₁`-homogeneous on `X`, then there is a poset
`Q` in `M` which is thin in larger models, whose conditions are finite `K₀`-homogeneous subsets of
`X` ordered by `⊇`, and in which
`{ q ∈ Q.P | ∃ x ∈ q, ∀ β ∈ γ, (x, β) ∉ eX }` is dense for every `γ ∈ ω₁`. -/
theorem exists_thinOver_poset_of_ch (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) (heXM : eX ∈ M)
    (heXInj : IsInjection X (aleph1In M) eX) (hBM : B ∈ M) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ Q : ForcingPoset M, ThinOver X Q ∧
      Q.P ⊆ nsvFinSubsetsIn M X ∧
      (∀ q ∈ Q.P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
      ∀ γ ∈ aleph1In M, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧
        ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
  have h1 := aleph1In_mem (M := M)
  obtain ⟨e, he, hef, hes⟩ := oca_ch_enum_cntFinSeqs hCH hXM ⟨eX, heXM, heXInj⟩
  obtain ⟨y, hy, hyi, hya⟩ := oca_build_y_seq hXM hBM he hef hNot
  obtain ⟨Q₀, hQ₀, hQ₀c⟩ := exists_isCliquePoset hXM hBM hy hXSub hBSymm hyi hes hya
  obtain ⟨r, Q, hQ, -, hQu⟩ := hQ₀.exists_unbounded hQ₀c hy hyi heXM heXInj
  have hQs {F₀ : ZFSet.{u}} (h : F₀ ∈ Q.P) : F₀ ⊆ aleph1In M := ((hQ.mem_iff _).mp h).2.1
  have hyv {a x : ZFSet.{u}} (h : ZFSet.pair a x ∈ y) : a ∈ aleph1In M ∧ x = apply y a :=
    ⟨(ZFSet.pair_mem_prod.mp (hyi.1.1 h)).1, (apply_eq_of_mem (isFunction_of_isFunc hyi.1) h).symm⟩
  -- the images of the conditions
  have hF := nsvFinSubsetsIn_mem hXM
  have hd {K : Set ZFSet.{u}} [TransitiveModel K] (hXK : X ∈ K) (hyK : y ∈ K) :
      Definable2 K (Img X y) := by
    unfold Img
    zfdef
  have hI (F₀) (h : F₀ ∈ Q.P) : ∃ F ∈ nsvFinSubsetsIn M X, Img X y F₀ F := by
    have hFM : ZFSet.sep (fun x ↦ ∃ a ∈ F₀, ZFSet.pair a x ∈ y) X ∈ M := by
      have h' := trans Q.P_mem h
      exact sep_mem_of_definable (by zfdef) hXM
    refine ⟨_, (mem_nsvFinSubsetsIn hXM).mpr
      ⟨hFM, ZFSet.sep_subset, CohenSymmetry.finite_in hFM ?_⟩, ZFSet.sep_subset,
        fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
    refine (((hQ.mem_iff _).mp h).2.2.1.image (apply y)).subset fun x hx ↦ ?_
    obtain ⟨-, a, ha, hax⟩ := ZFSet.mem_sep.mp hx
    exact ⟨a, ha, (hyv hax).2.symm⟩
  let P := ZFSet.sep (fun F ↦ ∃ F₀ ∈ Q.P, Img X y F₀ F) (nsvFinSubsetsIn M X)
  have hP : P ∈ M := by
    have h' := Q.P_mem
    exact sep_mem_of_definable (by zfdef [hd hXM hy]) hF
  have hsub {F₀ F F₀' F' : ZFSet.{u}} (h₀ : F₀ ∈ Q.P) (h₀' : F₀' ∈ Q.P) (h : Img X y F₀ F)
      (h' : Img X y F₀' F') := h.subset_iff hyi (hQs h₀) (hQs h₀') h'
  have hPm {F : ZFSet.{u}} : F ∈ P ↔ F ∈ nsvFinSubsetsIn M X ∧ ∃ F₀ ∈ Q.P, Img X y F₀ F :=
    ZFSet.mem_sep
  have hIP {F₀ : ZFSet.{u}} (h : F₀ ∈ Q.P) : ∃ F ∈ P, Img X y F₀ F :=
    let ⟨F, hF, h'⟩ := hI F₀ h
    ⟨F, hPm.mpr ⟨hF, F₀, h, h'⟩, h'⟩
  -- the image of the stem
  have hone : ∀ F₀ ∈ Q.P, Q.one ⊆ F₀ := fun F₀ h ↦ ((hQ.le_iff _ _).mp (Q.le_one _ h)).2.2
  obtain ⟨o, ho, hoI⟩ := hIP Q.one_mem_P
  have hoP : ∀ F ∈ P, o ⊆ F := fun F hF ↦ by
    obtain ⟨-, F₀, h, h'⟩ := hPm.mp hF
    exact (hsub Q.one_mem_P h hoI h').mpr (hone F₀ h)
  have hPP : (supersetPoset hP ho hoP).P = P := supersetPoset_P
  refine ⟨supersetPoset hP ho hoP, ?_, ?_⟩
  · intro K _ hMK hK1 hKc A hA hAP hanti
    rw [hPP] at hAP
    -- the poset of indices is thin in `K`
    have hQK : ThinIn K Q := by
      obtain ⟨Q', hQ', hQ'c⟩ := exists_isCliquePoset (M := K) (hMK hXM) (hMK hBM) (hMK hy)
        (fun x hx ↦ (mem_omegaFunsIn.mpr ⟨hMK (mem_omegaFunsIn.mp (hXSub hx)).1,
          (mem_omegaFunsIn.mp (hXSub hx)).2⟩)) hBSymm (hK1.symm ▸ hyi)
        (fun W hW ↦ hK1.symm ▸ hes W (hKc W hW)) (hK1.symm ▸ hya)
      rw [hK1] at hQ'
      exact hQ.thinIn hQ' (ZFSet.empty_subset _) hQ'c
    have hQM := hMK Q.P_mem
    have hdK := hd (hMK hXM) (hMK hy)
    have hA₀ : ZFSet.sep (fun F₀ ↦ ∃ F ∈ A, Img X y F₀ F) Q.P ∈ K :=
      sep_mem_of_definable (by zfdef [hdK]) hQM
    refine SouslinPair.countable_of_relation hA hA₀ (hQK _ hA₀ ZFSet.sep_subset ?_)
      (R := fun F F₀ ↦ Img X y F₀ F) (by zfdef [hdK]) (fun F hF ↦ ?_)
      fun F _ F' _ F₀ _ h h' ↦ h.eq h'
    · rintro F₀ h₀ F₀' h₀' hne ⟨E, hE, h1, h2⟩
      obtain ⟨h₀, F, hF, hFI⟩ := ZFSet.mem_sep.mp h₀
      obtain ⟨h₀', F', hF', hFI'⟩ := ZFSet.mem_sep.mp h₀'
      obtain ⟨E', hE', hEI⟩ := hIP hE
      refine hanti F hF F' hF' (fun h ↦ hne ?_) ⟨E', hPP.symm ▸ hE', supersetPoset_le.mpr
        ⟨hE', hAP hF, (hsub h₀ hE hFI hEI).mpr ((hQ.le_iff _ _).mp h1).2.2⟩,
          supersetPoset_le.mpr ⟨hE', hAP hF', (hsub h₀' hE hFI' hEI).mpr
            ((hQ.le_iff _ _).mp h2).2.2⟩⟩
      subst h
      exact ((hsub h₀ h₀' hFI hFI').mp subset_rfl).antisymm ((hsub h₀' h₀ hFI' hFI).mp subset_rfl)
    · obtain ⟨-, F₀, h, h'⟩ := hPm.mp (hAP hF)
      exact ⟨F₀, ZFSet.mem_sep.mpr ⟨h, F, hF, h'⟩, h'⟩
  rw [hPP]
  refine ⟨ZFSet.sep_subset, ?_, fun F hF F' hF' ↦ ?_, fun γ hγ F hF ↦ ?_⟩
  · intro F hF x hx x' hx' hne
    obtain ⟨-, F₀, h, h'⟩ := hPm.mp hF
    obtain ⟨a, ha, hax⟩ := (h'.2 x (h'.1 hx)).mp hx
    obtain ⟨b, hb, hbx⟩ := (h'.2 x' (h'.1 hx')).mp hx'
    rw [(hyv hax).2, (hyv hbx).2] at hne ⊢
    exact ((hQ.mem_iff _).mp h).2.2.2 a ha b hb fun he ↦ hne (he ▸ rfl)
  · exact supersetPoset_le.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hF, hF', h⟩⟩
  · obtain ⟨-, F₀, h, h'⟩ := hPm.mp hF
    obtain ⟨E, hE, hs, δ, hδ, hδγ⟩ := hQu F₀ h γ hγ
    obtain ⟨E', hE', hEI⟩ := hIP hE
    have hδ1 := hQs hE hδ
    have hx := apply_mem_codomain hyi.1 hδ1
    refine ⟨E', hE', supersetPoset_le.mpr ⟨hE', hF, (hsub h hE h' hEI).mpr hs⟩, apply y δ,
      (hEI.2 _ hx).mpr ⟨δ, hδ, pair_apply_mem (isFunction_of_isFunc hyi.1)
        ((dom_eq_of_isFunc hyi.1).symm ▸ hδ1)⟩, fun β hβ hp ↦ ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc heXInj.1) hp] at hδγ
    exact ZFSet.mem_asymm hβ hδγ

end TopologyByExample.Forcing
