/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Sentences

/-!
# Choosing small families of witnesses in a transitive model

An internal relation total on a set of size at most κ has a set of at most κ
witnesses. Index the domain by κ and use the existing ordinal recursion theorem
for the choices. The range of the resulting function is the required family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- Collect witnesses without increasing an ordinal bound on the size of the domain. -/
theorem selectFamily {B κ : ZFSet.{0}} (ha : A ∈ M) (hb : B ∈ M)
    (hk : κ ∈ M) (ho : κ.IsOrdinal) (hi : HasInjectionIn M A κ)
    {R : ZFSet.{0} → ZFSet.{0} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y) :
    ∃ C ∈ M, C ⊆ B ∧ HasInjectionIn M C κ ∧ (∀ x ∈ A, ∃ y ∈ C, R x y) ∧
      ∀ y ∈ C, ∃ x ∈ A, R x y := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, h⟩
  · exact ⟨∅, ha, ZFSet.empty_subset _, hi,
      fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim, fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
  obtain ⟨b, hbb, _⟩ := hex a h
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn ha hk h hi
  let step : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop :=
    fun i _ y ↦ ∃ x ∈ A, ZFSet.pair i x ∈ e ∧ R x y
  have hd : Definable3 M step :=
    DefinablePred.bex_const trans ha
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.and
        (DefinablePred.reindex hr (fun | 0 => 0 | _ => 3)))
  obtain ⟨f, hfm, hf⟩ := exists_ord_seq_of_step hk ho hb hbb hd (by
    intro i hii _ _ _ _
    obtain ⟨x, hix, _⟩ := hef.2 i hii
    have hx := (ZFSet.pair_mem_prod.mp (hef.1 hix)).2
    obtain ⟨y, hy, hrxy⟩ := hex _ hx
    exact ⟨y, hy, x, hx, hix, hrxy⟩)
  obtain ⟨hm, hfunc⟩ := (mem_funsIn hk hb).mp hfm
  have hsub : ran f ⊆ B := by
    intro y hy
    obtain ⟨i, hi'⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfunc.1 hi')).2
  have hs : IsSurjection κ (ran f) f := by
    refine ⟨⟨fun p hp ↦ ?_, hfunc.2⟩, fun y hy ↦ ?_⟩
    · obtain ⟨i, hii, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hii, mem_ran.mpr ⟨i, hp⟩⟩
    · obtain ⟨i, hi'⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (hfunc.1 hi')).1, hi'⟩
  refine ⟨ran f, ran_mem hm, hsub,
    hasInjectionIn_of_hasSurjectionIn (ran_mem hm) hk ⟨f, hm, hs⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hii, hix⟩ := hes x hx
    obtain ⟨z, _, hiz, hzy⟩ := hf i hii
    have : z = x := (apply_eq_of_mem (isFunction_of_isFunc hef) hiz).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hef) hix)
    exact ⟨_, apply_mem_codomain hs.1 hii, this ▸ hzy⟩
  · intro y hy
    obtain ⟨i, hii, hiy⟩ := hs.2 y hy
    obtain ⟨x, hx, _, hrxy⟩ := hf i hii
    exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hfunc) hiy ▸ hrxy⟩

/-- The countable case of internal choice for a family of sets. -/
theorem selectCountable {B : ZFSet.{0}} (ha : A ∈ M) (hb : B ∈ M) (hi : IsCountableIn M A)
    {R : ZFSet.{0} → ZFSet.{0} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y) :
    ∃ C ∈ M, C ⊆ B ∧ IsCountableIn M C ∧ (∀ x ∈ A, ∃ y ∈ C, R x y) ∧
      ∀ y ∈ C, ∃ x ∈ A, R x y :=
  selectFamily ha hb omega_mem isOrdinal_omega hi hr hex

/-- A countable collection of pairs has countable domain. -/
theorem countable_dom {B : ZFSet.{0}} (ha : A ∈ M) (hx : X ∈ M) (hb : B ∈ M)
    (hsub : A ⊆ ZFSet.prod X B) (hc : IsCountableIn M A) :
    IsCountableIn M (dom A) := by
  have hd : Definable2 M (fun p x ↦ ∃ U ∈ B, p = ZFSet.pair x U) :=
    (Delta0Pred.bex_const trans hb (Delta0Pred.isPair trans nonempty 2 0 1)).toDefinable
  obtain ⟨D, hm, _, hd', hh, _⟩ := selectCountable ha hx hc hd (by
    intro p hp
    obtain ⟨x, hxx, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hsub hp)
    exact ⟨x, hxx, U, hu, rfl⟩)
  refine isCountableIn_of_subset (dom_mem ha) hm ?_ hd'
  intro x hhx
  obtain ⟨U, hu⟩ := mem_dom.mp hhx
  obtain ⟨y, hy, V, _, eq⟩ := hh _ hu
  exact (ZFSet.pair_inj.mp eq).1.symm ▸ hy

/-- If the collection of pairs has size at most ω₁, so does its second projection. -/
theorem small_ran {B : ZFSet.{0}} (ha : A ∈ M) (hx : X ∈ M) (hb : B ∈ M)
    (hsub : A ⊆ ZFSet.prod X B) (hc : HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M (ran A) (aleph1In M) := by
  have hd : Definable2 M (fun p U ↦ ∃ x ∈ X, p = ZFSet.pair x U) :=
    (Delta0Pred.bex_const trans hx (Delta0Pred.isPair trans nonempty 0 2 1)).toDefinable
  obtain ⟨D, hm, _, hd', hh, _⟩ :=
    selectFamily ha hb aleph1In_mem isOrdinal_aleph1In hc hd (by
      intro p hp
      obtain ⟨x, hxx, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hsub hp)
      exact ⟨U, hu, x, hxx, rfl⟩)
  refine hasInjectionIn_trans (ran_mem ha) hm aleph1In_mem
    (hasInjectionIn_of_subset (ran_mem ha) ?_) hd'
  intro U hu
  obtain ⟨x, hp⟩ := mem_ran.mp hu
  obtain ⟨V, hv, y, _, eq⟩ := hh _ hp
  exact (ZFSet.pair_inj.mp eq).2.symm ▸ hv

omit [TransitiveModel M] in
/-- The union of an internal family of opens is open. -/
theorem union_open (hb : IsTopologyIn M X T) (ha : A ∈ M) (hao : A ⊆ T) :
    ZFSet.sUnion A ∈ T := by
  obtain ⟨W, hw, he⟩ := hb.2.2.2 A ha hao
  suffices W = ZFSet.sUnion A by rwa [← this]
  refine ZFSet.ext fun x ↦ ⟨fun h ↦ ZFSet.mem_sUnion.mpr ((he x (hb.2.1 W hw h)).mp h), ?_⟩
  intro h
  obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp h
  exact (he x (hb.2.1 U (hao hu) hxu)).mpr ⟨U, hu, hxu⟩

omit [TransitiveModel M] in
/-- An open set containing a point and contained in both given opens. -/
theorem intersect_open {U V x : ZFSet.{0}} (hb : IsTopologyIn M X T)
    (hu : U ∈ T) (hv : V ∈ T) (hxu : x ∈ U) (hxv : x ∈ V) :
    ∃ W ∈ T, x ∈ W ∧ W ⊆ U ∧ W ⊆ V := by
  obtain ⟨W, hw, he⟩ := hb.2.2.1 V hv U hu
  exact ⟨W, hw, (he _ (hb.2.1 _ hu hxu)).mpr ⟨hxu, hxv⟩,
    fun y hy ↦ ((he y (hb.2.1 _ hw hy)).mp hy).1,
    fun y hy ↦ ((he y (hb.2.1 _ hw hy)).mp hy).2⟩

omit [TransitiveModel M] in
/-- Internal finiteness is enough to take a finite intersection of neighbourhoods. -/
theorem avoid_finite {x : ZFSet.{0}} (hb : IsTopologyIn M X T) (hx : x ∈ X)
    (hf : IsFiniteIn M A) (h : ∀ U ∈ A, ∃ V ∈ T, x ∈ V ∧ ∀ y ∈ V, y ∉ U) :
    ∃ W ∈ T, x ∈ W ∧ ∀ U ∈ A, ∀ y ∈ W, y ∉ U := by
  obtain ⟨n, f, _, _, hfn, hsur⟩ := hf
  have aux : ∀ k : ℕ, zfNat k ⊆ zfNat n →
      ∃ W ∈ T, x ∈ W ∧ ∀ i ∈ zfNat k, ∀ y ∈ W, y ∉ apply f i := by
    intro k
    induction k with
    | zero => exact fun _ ↦ ⟨X, hb.1, hx, fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
    | succ k ih =>
      intro hle
      obtain ⟨W, hw, hxw, he⟩ := ih (fun _ hi ↦ hle (ZFSet.mem_insert_of_mem _ hi))
      obtain ⟨V, hv, hxv, hav⟩ :=
        h _ (apply_mem_codomain hfn (hle (ZFSet.mem_insert (zfNat k) (zfNat k))))
      obtain ⟨Z, hz, hxz, hzw, hzv⟩ := intersect_open hb hw hv hxw hxv
      refine ⟨Z, hz, hxz, fun i hi y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
      · exact hav y (hzv hy)
      · exact he i hi' y (hzw hy)
  obtain ⟨W, hw, hxw, he⟩ := aux n fun _ hi ↦ hi
  refine ⟨W, hw, hxw, fun U hu ↦ ?_⟩
  obtain ⟨i, hi, hip⟩ := hsur _ hu
  exact apply_eq_of_mem (isFunction_of_isFunc hfn) hip ▸ he i hi

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
