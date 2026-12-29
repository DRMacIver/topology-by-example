/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Window
public import TopologyByExample.Forcing.SplittingLimit.Sequence
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse

/-!
# Obtaining a plate from arbitrarily large lists

If each row of a separated list admits a point matching all its decisions, the number
of possible points is at least the length of the list. An infinite set of such points
in a cylinder gives a plate meeting the cylinder, all of whose neighbourhoods meet
the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R p U A : ZFSet.{u}} {n : ℕ}

theorem Large.outside (h : Large P H J R U (zfNat n) p)
    {T : Set ZFSet.{u}} (hf : T.Finite) (hn : T.ncard < n)
    {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (he : ∀ i ∈ aleph1In V, Valid P H J R p i → Fixes P R p i U →
      Pinned P R p i ∨ Fresh P R p i → ∃ x, Matches P R p i x ∧ F i x) :
    ∃ i ∈ aleph1In V, ∃ x, x ∉ T ∧ F i x := by
  obtain ⟨f, -, hs⟩ := h
  have hw (m : ℕ) (hm : m < n) := hs (zfNat m) (zfNat_mem_iff.mpr hm)
  choose! i hi hi' hv hu hp ha using hw
  choose! x hx hx' using fun m hm ↦ he (i m) (hi m hm) (hv m hm) (hu m hm) (hp m hm)
  by_contra h
  have hs' : Set.MapsTo x (Finset.range n : Set ℕ) T :=
    fun m hm ↦ Classical.byContradiction fun hn ↦ h ⟨_, hi m (Finset.mem_range.mp hm),
      _, hn, hx' m (Finset.mem_range.mp hm)⟩
  have hi' : Set.InjOn x (Finset.range n : Set ℕ) := by
    intro m hm l hl heq
    have hm' := Finset.mem_range.mp hm
    have hl' := Finset.mem_range.mp hl
    by_contra hn
    exact (hx m hm').ne (hx l hl') (ha m hm' _ (zfNat_mem_iff.mpr hl') _ (hi l hl')
      (fun h ↦ hn (zfNat_injective h).symm) (hi' l hl')) heq
  have hle := Set.ncard_le_ncard_of_injOn x hs' hi' hf
  rw [Set.ncard_coe_finset, Finset.card_range] at hle
  exact hn.not_ge hle

theorem plate_of_sequence (hr : Rich V H J) (h : System V H J)
    (hu : U ∈ basic V (aleph1In V)) {f : ZFSet.{u}} (hf : f ∈ V)
    (hi : IsInjection ZFSet.omega (branches V H) f)
    (hh : ∀ n ∈ ZFSet.omega, Hits (apply f n) U) :
    ∃ j ∈ J, Meets V H j U ∧ ∀ B ∈ basic V (aleph1In V), Meets V H j B →
      ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ Hits (apply f m) B := by
  obtain ⟨j, hj, he⟩ := hr.sequence h hf hi
  obtain ⟨x, hx⟩ := (h.perfect_plate hj).2.1
  obtain ⟨m, hm, _, hm'⟩ := he _ (hood_mem aleph1In_mem (mem_basic hu).2.1)
    ⟨x, hx, hits_self⟩ _ ZFSet.omega_zero
  exact ⟨j, hj, ⟨x, hx, (hh m hm).congr fun k hk ↦ (hits_hood.mp hm' k hk).symm⟩, he⟩

theorem plate_of_infinite (hr : Rich V H J) (h : System V H J)
    (hu : U ∈ basic V (aleph1In V)) (hA : A ∈ V) (hs : A ⊆ branches V H)
    (hh : ∀ x ∈ A, Hits x U) (hi : {x | x ∈ A}.Infinite) :
    ∃ j ∈ J, Meets V H j U ∧ ∀ B ∈ basic V (aleph1In V), Meets V H j B →
      ∃ x ∈ A, Hits x B := by
  have hω : HasInjectionIn V ZFSet.omega A := by
    by_contra hn
    exact hi ((isFiniteIn_iff_exists_hasInjectionIn_omega hA).mpr
      (exists_mem_hasInjectionIn_of_not_hasInjectionIn omega_mem isOrdinal_omega hA hn)).finite
  obtain ⟨f, hf, hinj⟩ := hω
  have hi' : IsInjection ZFSet.omega (branches V H) f := by
    refine ⟨⟨fun _ h ↦ ?_, hinj.1.2⟩, fun i h j h' x _ he he' ↦
      hinj.2 i h j h' x (ZFSet.pair_mem_prod.mp (hinj.1.1 he)).2 he he'⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hinj.1.1 h)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hs hb⟩
  obtain ⟨j, hj, hm, he⟩ := plate_of_sequence hr h hu hf hi'
    fun _ hn ↦ hh _ (apply_mem_codomain hinj.1 hn)
  refine ⟨j, hj, hm, fun B hb hb' ↦ ?_⟩
  obtain ⟨m, hm, _, hm'⟩ := he B hb hb' _ ZFSet.omega_zero
  exact ⟨_, apply_mem_codomain hinj.1 hm, hm'⟩

end TopologyByExample.Forcing.SplittingLimit.Frame
