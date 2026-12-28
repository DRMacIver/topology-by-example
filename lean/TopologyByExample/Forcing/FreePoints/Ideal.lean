/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.FreePoints.Boxes
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Existence of the maximal ideal

For all point families of a transitive model there is a maximal ideal of families of boxes as in
`MaxIdeal`. We enumerate all families of boxes with countably many indices, and accept a family if
finitely many families, which were accepted before or are given by a member of a cover, do not
cover the product together with it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A O α β ξ p : ZFSet.{u}}

/-- The family `O` consists of the box given by the pair `p`. -/
private def Single (p O : ZFSet.{u}) : Prop :=
  ∃ b ∈ O, p ∈ b ∧ (∀ z ∈ b, z = p) ∧ ∀ c ∈ O, c = b

private theorem single_iff : Single p O ↔ O = {{p}} := by
  constructor
  · rintro ⟨b, hb, hp, h1, h2⟩
    have hb' : b = {p} := ZFSet.ext fun z ↦ by
      rw [ZFSet.mem_singleton]
      exact ⟨h1 z, fun h ↦ h ▸ hp⟩
    refine ZFSet.ext fun c ↦ ?_
    rw [ZFSet.mem_singleton, ← hb']
    exact ⟨h2 c, fun h ↦ h ▸ hb⟩
  · rintro rfl
    exact ⟨_, ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl,
      fun _ h ↦ ZFSet.mem_singleton.mp h, fun _ h ↦ ZFSet.mem_singleton.mp h⟩

namespace Fams

variable (S₀ : Fams V X τ φ)

include S₀

/-- Finitely many members of the covers do not cover the product. -/
private theorem exists_avoid_singles {F : ZFSet.{u}} (hF : F ∈ V) (hf : {x | x ∈ F}.Finite)
    (hs : ∀ O ∈ F, ∃ p ∈ φ, p ∈ ZFSet.prod X (realsIn V) ∧ Single p O) :
    ∃ x ∈ pts V X τ, ∀ O ∈ F, ¬ InSome V X x O := by
  have hX := S₀.index_mem
  have hω := omega_mem (M := V)
  have h3 := S₀.cover_mem
  have hR := realsIn_mem (V := V)
  obtain ⟨x, hx, h⟩ := S₀.exists_point (P := fun ξ t ↦ ∀ A ∈ realsIn V, ZFSet.pair ξ A ∈ φ →
      (∃ O ∈ F, Single (ZFSet.pair ξ A) O) → ¬ NearIn t (· ∈ A))
    (by unfold Single NearIn; zfdef) fun ξ hξ ↦ by
      have hξV := trans hX hξ
      have hT := S₀.family ξ hξ
      let C := ZFSet.sep (fun A ↦ ZFSet.pair ξ A ∈ φ ∧ ∃ O ∈ F, Single (ZFSet.pair ξ A) O)
        (realsIn V)
      have hC : C ∈ V := sep_mem_of_definable (by unfold Single; zfdef) hR
      have hCF : {A | A ∈ C}.Finite := by
        refine Set.Finite.of_finite_image (f := fun A ↦ {{ZFSet.pair ξ A}}) (hf.subset ?_) ?_
        · rintro _ ⟨A, hA, rfl⟩
          obtain ⟨-, -, O, hO, h⟩ := ZFSet.mem_sep.mp hA
          change {{ZFSet.pair ξ A}} ∈ F
          rwa [← single_iff.mp h]
        · intro A _ B _ h
          have h1 := ZFSet.singleton_injective (ZFSet.singleton_injective h)
          exact (ZFSet.pair_inj.mp h1).2
      have hCs : C ⊆ sec V ZFSet.omega φ ξ := fun A hA ↦ by
        obtain ⟨h1, h2, -⟩ := ZFSet.mem_sep.mp hA
        exact ZFSet.mem_sep.mpr ⟨h1, h2⟩
      by_cases hne : ∃ A, A ∈ C
      swap
      · obtain ⟨t, ht⟩ := hT.nonempty
        exact ⟨t, ht, fun A hA h1 h2 ↦ (hne ⟨A, ZFSet.mem_sep.mpr ⟨hA, h1, h2⟩⟩).elim⟩
      obtain ⟨A₀, hA₀⟩ := hne
      obtain ⟨a, ha, haf, has⟩ := hasSurjectionIn_of_hasInjectionIn hC hω hA₀
        (isCountableIn_of_finite hC hCF)
      obtain ⟨t, ht, h⟩ := hT.not_covered a ha ⟨fun z hz ↦ by
        obtain ⟨n, hn, A, hA, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hCs hA⟩, haf.2⟩
      refine ⟨t, ht, fun A hA h1 h2 ↦ ?_⟩
      have hAC : A ∈ C := ZFSet.mem_sep.mpr ⟨hA, h1, h2⟩
      obtain ⟨n, hn, hnA⟩ := has A hAC
      exact h n hn A (hCs hAC) hnA
  refine ⟨x, hx, fun O hO hxO ↦ ?_⟩
  obtain ⟨p, hp, hpX, hs⟩ := hs O hO
  obtain ⟨ξ, hξ, A, hA, rfl⟩ := ZFSet.mem_prod.mp hpX
  obtain ⟨t, -, hpk, h⟩ := h ξ hξ
  rw [single_iff.mp hs, inSome_single hξ hA, hpk.near_iff] at hxO
  exact h A hA hp ⟨O, hO, hs⟩ hxO

/-- **Existence of the maximal ideal.** -/
theorem exists_maxIdeal : ∃ J, MaxIdeal V X τ φ J := by
  have hX := S₀.index_mem
  have hφ := S₀.cover_mem
  have hR := realsIn_mem (V := V)
  have hXR := prod_mem hX hR
  have hY := S₀.pts_mem
  have hE := fms_mem hX
  have hFE : finSubsetsIn V (fms V X) ∈ V := finSubsetsIn_mem hE
  have hsome := definable_inSome hX
  have hω := omega_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by simpa using zfNat_injective h
  obtain ⟨γ, hγ, hγo, e, he, hef, hes⟩ := TransitiveModel.choice hE
  have heF := isFunction_of_isFunc hef
  let Sg (O : ZFSet.{u}) : Prop := ∃ p ∈ φ, p ∈ ZFSet.prod X (realsIn V) ∧ Single p O
  let G (α r : ZFSet.{u}) : Prop := ∀ F ∈ finSubsetsIn V (fms V X), (∀ O ∈ F,
    (∃ β ∈ α, ZFSet.pair β (zfNat 1) ∈ r ∧ ZFSet.pair β O ∈ e) ∨ Sg O) →
      ∃ x ∈ pts V X τ, (∀ O ∈ fms V X, ZFSet.pair α O ∈ e → ¬ InSome V X x O) ∧
        ∀ O ∈ F, ¬ InSome V X x O
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable (M := V)
    (R := fun α r y ↦ (G α r → y = zfNat.{u} 1) ∧ (y = zfNat.{u} 1 → G α r)) hγ hγo h2 h02 (by
      unfold G Sg Single
      zfdef [hsome])
  have hTi := isFunction_of_isFunc hTf
  have hmem {α} (hα : α ∈ γ) : ZFSet.pair α (zfNat 1) ∈ T ↔ G α T := by
    have hp := pair_apply_mem hTi ((dom_eq_of_isFunc hTf).symm ▸ hα)
    have hG : G α (restrict T α) ↔ G α T := by
      refine forall₂_congr fun F _ ↦ imp_congr_left (forall₂_congr fun O _ ↦ or_congr_left
        (exists_congr fun β ↦ and_congr_right fun hβ ↦ and_congr_left fun _ ↦ ?_))
      rw [pair_mem_restrict, and_iff_left hβ]
    have h := hTs α hα (by
      by_cases h : G α (restrict T α)
      · exact ⟨_, h12, fun _ ↦ rfl, fun _ ↦ h⟩
      · exact ⟨_, h02, fun h' ↦ (h h').elim, fun h' ↦ (h01 h').elim⟩)
    rw [← hG]
    exact ⟨fun h' ↦ h.2 (apply_eq_of_mem hTi h'), fun h' ↦ h.1 h' ▸ hp⟩
  let J := ZFSet.sep (fun O ↦ ∃ β ∈ γ, ZFSet.pair β (zfNat 1) ∈ T ∧ ZFSet.pair β O ∈ e) (fms V X)
  have hJ : J ∈ V := sep_mem_of_definable (by zfdef) hE
  have hSgE {O} (h : Sg O) : O ∈ fms V X := by
    obtain ⟨p, -, hp, h⟩ := h
    obtain ⟨ξ, hξ, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    exact single_iff.mp h ▸ single_mem_fms hX hξ hA
  have key (F : Set ZFSet.{u}) (hF : F.Finite) (h : ∀ O ∈ F, O ∈ J ∨ Sg O) :
      ∃ x ∈ pts V X τ, ∀ O ∈ F, ¬ InSome V X x O := by
    have hind (O : {O // O ∈ F ∧ ¬ Sg O}) : ∃ β ∈ γ, ZFSet.pair β (zfNat 1) ∈ T ∧
        ZFSet.pair β O.val ∈ e :=
      (ZFSet.mem_sep.mp ((h O.val O.property.1).resolve_right O.property.2)).2
    choose i hi hiT hie using hind
    have : Finite {O // O ∈ F ∧ ¬ Sg O} := hF.subset (s := F) (t := {O | O ∈ F ∧ ¬ Sg O})
      fun _ h ↦ h.1
    by_cases hne : Nonempty {O // O ∈ F ∧ ¬ Sg O}
    · obtain ⟨m, hm⟩ := Finite.exists_max fun O ↦ (i O).rank
      obtain ⟨F', hF', hm'⟩ := exists_finite_mem hE
        (hF.subset (Set.sep_subset F (· ≠ m.val))).toFinset fun O hO ↦ by
          have hO := (Set.Finite.mem_toFinset _).mp hO
          exact (h O hO.1).elim (fun h ↦ (ZFSet.mem_sep.mp h).1) hSgE
      obtain ⟨x, hx, h1, h2⟩ := (hmem (hi m)).mp (hiT m) F' hF' fun O hO ↦ by
        obtain ⟨hOF, hOm⟩ := (Set.Finite.mem_toFinset _).mp ((hm' O).mp hO)
        by_cases hs : Sg O
        · exact .inr hs
        refine .inl ⟨i ⟨O, hOF, hs⟩, ?_, hiT _, hie _⟩
        rcases (hγo.mem (hi ⟨O, hOF, hs⟩)).mem_trichotomous (hγo.mem (hi m)) with h | h | h
        · exact h
        · exact (hOm ((apply_eq_of_mem heF (hie ⟨O, hOF, hs⟩)).symm.trans
            ((congrArg (apply e) h).trans (apply_eq_of_mem heF (hie m))))).elim
        · exact ((ZFSet.rank_lt_of_mem h).not_ge (hm _)).elim
      refine ⟨x, hx, fun O hO ↦ ?_⟩
      by_cases hOm : O = m.val
      · exact hOm ▸ h1 _ (ZFSet.pair_mem_prod.mp (hef.1 (hie m))).2 (hie m)
      · exact h2 O ((hm' O).mpr ((Set.Finite.mem_toFinset _).mpr ⟨hO, hOm⟩))
    · have hs (O) (hO : O ∈ F) : Sg O := by
        by_contra hn
        exact hne ⟨⟨O, hO, hn⟩⟩
      obtain ⟨F', hF', hm'⟩ := exists_finite_mem hE hF.toFinset fun O hO ↦
        hSgE (hs O (hF.mem_toFinset.mp hO))
      obtain ⟨x, hx, h⟩ := S₀.exists_avoid_singles (trans hFE hF')
        ((mem_finSubsetsIn_iff hE).mp hF').2 fun O hO ↦ hs O (hF.mem_toFinset.mp ((hm' O).mp hO))
      exact ⟨x, hx, fun O hO ↦ h O ((hm' O).mpr (hF.mem_toFinset.mpr hO))⟩
  have hJm {O} (hO : O ∈ fms V X) : O ∈ J ↔ ∀ F : Set ZFSet.{u}, F.Finite →
      (∀ O ∈ F, O ∈ J ∨ Sg O) → ∃ x ∈ pts V X τ, ¬ InSome V X x O ∧ ∀ O ∈ F, ¬ InSome V X x O := by
    constructor
    · intro h F hF hFJ
      obtain ⟨x, hx, h⟩ := key (insert O F) (hF.insert O) (by
        rintro _ (rfl | hO)
        exacts [.inl h, hFJ _ hO])
      exact ⟨x, hx, h O (.inl rfl), fun O' hO' ↦ h O' (.inr hO')⟩
    · intro h
      obtain ⟨β, hβ, hβO⟩ := hes O hO
      refine ZFSet.mem_sep.mpr ⟨hO, β, hβ, (hmem hβ).mpr fun F hF hFJ ↦ ?_, hβO⟩
      obtain ⟨hFs, hFf⟩ := (mem_finSubsetsIn_iff hE).mp hF
      obtain ⟨x, hx, h1, h2⟩ := h {x | x ∈ F} hFf fun O hO ↦ (hFJ O hO).imp_left
        fun ⟨α, hα, h1, h2⟩ ↦ ZFSet.mem_sep.mpr ⟨hFs hO, α, hγo.isTransitive.mem_trans hα hβ, h1,
          h2⟩
      exact ⟨x, hx, fun O' _ h ↦ (apply_eq_of_mem heF hβO).symm.trans (apply_eq_of_mem heF h) ▸ h1,
        h2⟩
  have hsJ {O} (h : Sg O) : O ∈ J := by
    refine (hJm (hSgE h)).mpr fun F hF hFJ ↦ ?_
    obtain ⟨x, hx, h⟩ := key (insert O F) (hF.insert O) (by
      rintro _ (rfl | hO)
      exacts [.inr h, hFJ _ hO])
    exact ⟨x, hx, h O (.inl rfl), fun O' hO' ↦ h O' (.inr hO')⟩
  refine ⟨J, hJ, ZFSet.sep_subset, fun F hF h ↦ key F hF fun O hO ↦ .inl (h O hO),
    fun O hO hn ↦ ?_, fun ξ hξ A hA h ↦ hsJ ⟨_, h, ZFSet.pair_mem_prod.mpr ⟨hξ, hA⟩,
      single_iff.mpr rfl⟩⟩
  rw [hJm hO] at hn
  push Not at hn
  obtain ⟨F, hF, hFJ, h⟩ := hn
  exact ⟨F, hF, fun O hO ↦ (hFJ O hO).elim id hsJ, fun x hx ↦
    or_iff_not_imp_left.mpr fun h' ↦ h x hx h'⟩

end Fams

end TopologyByExample.Forcing.PointProduct
