/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.OpenProblems.Resolved.TowerPathsDiagonal
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Square.Bound

/-!
# Ground requests for a pair of names

A condition in the filter witnesses that the two lists of requests will
remain compatible with a prescribed relation. Conditions with equal stems
are compatible, so their requests can be treated together.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid Filling


namespace Crossing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {G : Set ZFSet.{u}}
  {X Y I R : ZFSet.{u}}

/-- The membership decisions for a set in the extension. -/
structure Table (P : ForcingPoset N) (G : Set ZFSet.{u}) (I X D : ZFSet.{u}) : Prop where
  mem : D ∈ N
  down : ∀ p q i, P.Le q p → ZFSet.pair p i ∈ D → ZFSet.pair q i ∈ D
  eval : ∀ i ∈ I, i ∈ X ↔ ∃ p ∈ G, ZFSet.pair p i ∈ D

/-- Monotone decision tables exist for arbitrary names. -/
theorem table (hG : IsGeneric P G) (hi : I ∈ N) (hx : X ∈ genericExtension N P.P G) :
    ∃ D, Table P G I X D := by
  obtain ⟨τ, hτ, ht, rfl⟩ := hx
  let D := ZFSet.pairSep (fun p i ↦ ForcesMem P p (check P.one i) τ) P.P I
  have hm : D ∈ N := by
    have hd : Definable2 N fun p i ↦ ∃ u ∈ N, u = check P.one i ∧ ForcesMem P p u τ := by
      zfdef [definable2_check P.one_mem, definable3_forcesMem P]
    refine pairSep_mem (hd.of_iff fun ρ hρ ↦ ?_) P.P_mem hi
    exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
      fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩
  refine ⟨D, hm, fun p q i h hh ↦ ?_, fun i hii ↦ ?_⟩
  · obtain ⟨-, hi, hf⟩ := pair_mem_pairSep.mp hh
    exact pair_mem_pairSep.mpr ⟨h.mem_left, hi, hf.mono h⟩
  have h := truth_mem hG (check_mem P.one_mem (trans hi hii)) hτ
    (isName_check P.one_mem_P i) ht
  rw [val_check hG.one_mem] at h
  exact h.trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    by unfold D; rw [pair_mem_pairSep, and_iff_right hii,
      and_iff_right (show p ∈ P.P from hG.subset hp)])

/-- A relation respected by two lists of actual requests is already respected below
a condition in the filter. -/
theorem agree {D E : ZFSet.{u}} (hG : IsGeneric P G) (hi : I ∈ N) (hr : R ∈ N)
    (hd : Table P G I X D) (he : Table P G I Y E)
    (ha : ∀ i ∈ X, ∀ j ∈ Y, ZFSet.pair i j ∈ R) :
    ∃ p ∈ G, ∀ q, P.Le q p → ∀ i ∈ I, ∀ j ∈ I,
      ZFSet.pair q i ∈ D → ZFSet.pair q j ∈ E → ZFSet.pair i j ∈ R := by
  let A q := ∀ i ∈ I, ∀ j ∈ I,
    ZFSet.pair q i ∈ D → ZFSet.pair q j ∈ E → ZFSet.pair i j ∈ R
  have hD := hd.mem
  have hE := he.mem
  have hP := P.P_mem
  have hl := P.le_mem
  have hdef : Definable1 N fun p ↦ ¬ A p ∨ (∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → A q) := by
    unfold A
    zfdef
  obtain ⟨p, hp, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hdef fun q hq _ ↦ by
    by_cases h : ∀ r ∈ P.P, ZFSet.pair r q ∈ P.le → A r
    · exact ⟨q, hq, P.le_refl _ hq, .inr h⟩
    push Not at h
    obtain ⟨r, hr, hle, h⟩ := h
    exact ⟨r, hr, hle, .inl h⟩
  have hap : A p := fun i hii j hj h1 h2 ↦
    ha i ((hd.eval i hii).mpr ⟨p, hp, h1⟩) j ((he.eval j hj).mpr ⟨p, hp, h2⟩)
  exact ⟨p, hp, fun q hq ↦ h.resolve_left (not_not.mpr hap) q hq.mem_left hq⟩


/-- Every pair of compatible subfamilies has a separator on the natural numbers. -/
@[expose] def Separates (N : Set ZFSet.{u}) [TransitiveModel N] (I R K : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, X ⊆ I → ∀ Y ∈ N, Y ⊆ I → (∀ i ∈ X, ∀ j ∈ Y, ZFSet.pair i j ∈ R) →
    ∃ U ∈ powersetIn N ZFSet.omega,
      (∀ i ∈ X, ∃ b ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, b ∈ j → ZFSet.pair i j ∈ K → j ∈ U) ∧
      (∀ i ∈ Y, ∃ b ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, b ∈ j → ZFSet.pair i j ∈ K → j ∉ U)

/-- A condition at this stem asks for i. -/
@[expose] def Ask (P : ForcingPoset N) (F e p D t i : ZFSet.{u}) : Prop :=
  ∃ q ∈ P.P, ZFSet.pair q p ∈ P.le ∧ ZFSet.pair q i ∈ D ∧
    ∃ φ ∈ F, ZFSet.pair q (ZFSet.pair t φ) ∈ e

variable {O B e p D E K : ZFSet.{u}}

/-- Choose a ground separator at every stem. -/
theorem select (hc : IsCopy (blocks N O B) P.le P.P e)
    (he : e ∈ N) (hO : O ∈ N) (hB : B ∈ N) (hp : p ∈ P.P)
    (hi : I ∈ N) (hk : K ∈ N) (hd : Table P G I X D) (he' : Table P G I Y E)
    (ha : ∀ q, P.Le q p → ∀ i ∈ I, ∀ j ∈ I,
      ZFSet.pair q i ∈ D → ZFSet.pair q j ∈ E → ZFSet.pair i j ∈ R)
    (hs : Separates N I R K) :
    ∃ L ∈ N, ∀ t ∈ natSeqs.{u}, ∀ i ∈ I,
      (Ask P (blocks N O B) e p D t i → ∃ b ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        b ∈ j → ZFSet.pair i j ∈ K → ZFSet.pair t j ∈ L) ∧
      (Ask P (blocks N O B) e p E t i → ∃ b ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
        b ∈ j → ZFSet.pair i j ∈ K → ZFSet.pair t j ∉ L) := by
  let F := blocks N O B
  have hF : F ∈ N := blocks_mem hO hB
  have hP := P.P_mem
  have hl := P.le_mem
  have hpm := trans hP hp
  have hD := hd.mem
  have hE := he'.mem
  let W (t U : ZFSet.{u}) := ∀ i ∈ I,
    (Ask P F e p D t i → ∃ b ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      b ∈ j → ZFSet.pair i j ∈ K → j ∈ U) ∧
    (Ask P F e p E t i → ∃ b ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      b ∈ j → ZFSet.pair i j ∈ K → j ∉ U)
  have hw : Definable2 N W := by unfold W Ask; zfdef
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hfs : natSeqs.{u} ∈ N := natSeqs_mem
  have hpow := powersetIn_mem hω
  obtain ⟨f, hf, hfun, hW⟩ := exists_selector_of_definable hfs hpow hw fun t ht ↦ by
    have htm := trans hfs ht
    have hm {Z : ZFSet.{u}} (hZ : Z ∈ N) : ZFSet.sep (Ask P F e p Z t) I ∈ N :=
      sep_mem_of_definable (by unfold Ask; zfdef) hi
    obtain ⟨U, hu, hu₁, hu₂⟩ := hs _ (hm hD) ZFSet.sep_subset _ (hm hE) ZFSet.sep_subset
      fun i hii j hj ↦ by
        obtain ⟨hii, q, hq, hqp, hqi, φ, hφ, heq⟩ := ZFSet.mem_sep.mp hii
        obtain ⟨hj, r, hr, -, hrj, ψ, hψ, her⟩ := ZFSet.mem_sep.mp hj
        have hu := union_blocks hφ hψ
        obtain ⟨s, hs, hes⟩ := hc.surj t ht _ hu
        have hsq := (hc.le_iff _ hs _ hq _ ht _ ht _ hu _ hφ hes heq).mpr
          (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
        have hsr := (hc.le_iff _ hs _ hr _ ht _ ht _ hu _ hψ hes her).mpr
          (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
        exact ha s (P.le_trans hsq hqp) i hii j hj (hd.down q s i hsq hqi)
          (he'.down r s j hsr hrj)
    exact ⟨U, hu, fun i hii ↦ ⟨fun h ↦ hu₁ i (ZFSet.mem_sep.mpr ⟨hii, h⟩),
      fun h ↦ hu₂ i (ZFSet.mem_sep.mpr ⟨hii, h⟩)⟩⟩
  let L := ZFSet.pairSep (fun t j ↦ ∃ U ∈ powersetIn N ZFSet.omega,
    ZFSet.pair t U ∈ f ∧ j ∈ U) natSeqs ZFSet.omega
  have hm : L ∈ N := pairSep_mem (by zfdef) hfs hω
  refine ⟨L, hm, fun t ht i hii ↦ ?_⟩
  have hu := hW t ht i hii
  have hiff (j) (hj : j ∈ ZFSet.omega.{u}) : ZFSet.pair t j ∈ L ↔ j ∈ apply f t := by
    unfold L
    rw [pair_mem_pairSep, and_iff_right ht, and_iff_right hj]
    exact ⟨fun ⟨_, _, h, h'⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc hfun) h).symm ▸ h',
      fun h ↦ ⟨_, apply_mem_codomain hfun ht, pair_apply_mem (isFunction_of_isFunc hfun)
        ((dom_eq_of_isFunc hfun).symm ▸ ht), h⟩⟩
  constructor
  · intro h
    obtain ⟨b, hb, h⟩ := hu.1 h
    exact ⟨b, hb, fun j hj hbj hk ↦ (hiff j hj).mpr (h j hj hbj hk)⟩
  · intro h
    obtain ⟨b, hb, h⟩ := hu.2 h
    exact ⟨b, hb, fun j hj hbj hk hl ↦ h j hj hbj hk ((hiff j hj).mp hl)⟩

end Crossing

end TopologyByExample.Forcing.Dow
