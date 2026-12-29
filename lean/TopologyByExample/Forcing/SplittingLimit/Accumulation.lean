/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Family

/-!
# Accumulation tests in the full limit

The test at all later levels gives a designated set of accumulation points in the full
inverse limit. For a sequence of designated sets, the lower limit test gives simultaneous
intersection with each finite family of prescribed open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a H J f t R : ZFSet.{u}}

theorem late_common {S : Set ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hs : S.Finite) (h : ∀ U ∈ S, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P U n) :
    ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ∀ U ∈ S, P U n := by
  choose! k hk hm using h
  obtain ⟨m, hm', hmk⟩ := exists_omega_bound_finite (hs.image k)
    (by rintro _ ⟨U, hu, rfl⟩; exact hk U hu)
  exact ⟨m, hm', fun n hn hmn U hu ↦ hm _ hu _ hn
    ((isOrdinal_omega.mem hn).isTransitive _ hmn (hmk _ ⟨U, hu, rfl⟩))⟩

theorem increasing_ge (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hs : ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → apply f i ∈ apply f j)
    {n} (hn : n ∈ ZFSet.omega) : n ⊆ apply f n := by
  induction n using ZFSet.inductionOn with
  | _ n ih =>
    intro i hi
    have hio := isOrdinal_omega.isTransitive _ hn hi
    have hi' := hs i hio n hn hi
    have h₁ := ih i hi hio
    rcases ((isOrdinal_omega.mem hio).subset_iff_eq_or_mem
      (isOrdinal_omega.mem (apply_mem_codomain hf hio))).mp h₁ with he | he
    · exact he ▸ hi'
    exact (isOrdinal_omega.mem (apply_mem_codomain hf hn)).isTransitive _ hi' he

theorem Reaches.common (h : Reaches V H a t f) {S : Set ZFSet.{u}}
    (hf : S.Finite) (hs : ∀ U ∈ S, U ∈ basic V (aleph1In V))
    (hh : ∀ U ∈ S, ∃ y ∈ fibre V H a t, Hits y U) :
    ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ∀ U ∈ S, Meets V H (apply f n) U :=
  late_common hf fun U hU ↦ h U (hs U hU) (hh U hU)

theorem Recurrent.plate (h : Recurrent V H f) (hs : System V H J) :
    ∃ j ∈ J, ∀ S : Set ZFSet.{u}, S.Finite → (∀ U ∈ S, U ∈ basic V (aleph1In V)) →
      (∀ U ∈ S, Meets V H j U) → ∀ k ∈ ZFSet.omega,
        ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ U ∈ S, Meets V H (apply f n) U := by
  obtain ⟨a, ha, hf, t, ht, g, hg, hu, hc⟩ := h
  have hgf := ((mem_funsIn omega_mem omega_mem).mp hg).2
  obtain ⟨j, hj, hj'⟩ := hs.plate_in_fibre ha ht
  refine ⟨j, hj, ?_⟩
  intro S hS hs' hh k hk
  have h (U) (hU : U ∈ S) : ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      m ∈ n → Meets V H (apply f (apply g n)) U := by
    obtain ⟨b, hb, hab, hub⟩ := exists_basic_level (hs' U hU) ha
    obtain ⟨y, hy, hy'⟩ := hh U hU
    obtain ⟨hy, he⟩ := mem_fibre.mp (hj' hy)
    obtain ⟨m, hm, hm'⟩ := hc b hb hab U hub ⟨_, branch_at hy hb,
      (cut_cut hab).trans he, (inter_hits (basic_support (trans aleph1In_mem hb) hub)).mpr hy'⟩
    exact ⟨m, hm, fun n hn hmn ↦ (hs.meets_iff hb
      (fun _ h ↦ hab (hf _ (apply_mem_codomain hgf hn) h)) hub).mpr (hm' n hn hmn)⟩
  obtain ⟨m, hm, hm'⟩ := late_common hS h
  obtain ⟨n, hn, h⟩ := exists_omega_bound_finite ((Set.finite_singleton m).insert k) fun _ hi ↦
    hi.elim (· ▸ hk) (fun he ↦ he ▸ hm)
  exact ⟨_, apply_mem_codomain hgf hn, increasing_ge hgf hu hn (h k (.inl rfl)),
    hm' _ hn (h m (.inr rfl))⟩

theorem Accumulates.plate (h : Accumulates V H a R) (hs : System V H J) :
    ∃ j ∈ J, ∀ U ∈ basic V (aleph1In V), Meets V H j U → ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ row a R ∅ n ∈ apply H a ∧
        ∃ c ∈ aleph1In V, a ⊆ c ∧ U ∈ basic V c ∧ Covers H a c (row a R ∅ n) U := by
  obtain ⟨b, hb, hab, t, ht, hc⟩ := h
  obtain ⟨j, hj, hj'⟩ := hs.plate_in_fibre hb ht
  refine ⟨j, hj, ?_⟩
  rintro U hU ⟨y, hy, hh⟩ k hk
  obtain ⟨c, hcc, hbc, huc⟩ := exists_basic_level hU hb
  obtain ⟨hy, he⟩ := mem_fibre.mp (hj' hy)
  have hu := basic_support (trans aleph1In_mem hcc) huc
  obtain ⟨n, hn, hkn, hm, hn'⟩ := hc c hcc hbc U huc
    ⟨_, branch_at hy hcc, (cut_cut hbc).trans he, (inter_hits hu).mpr hh⟩ k hk
  exact ⟨n, hn, hkn, hm, c, hcc, fun _ h ↦ hbc (hab h), huc, hn'⟩

end TopologyByExample.Forcing.SplittingLimit
