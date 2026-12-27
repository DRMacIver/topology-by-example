/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cichon.Families.Small

/-!
# Collecting subsets over an internal index set

A family of sections of a definable relation is internal and no larger
than its index set. Indexing countably many sections at each point of
an infinite ordinal preserves its size bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Small

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K D X : ZFSet.{u}}

/-- Collect all sections of a definable relation. -/
theorem collect (hd : Small N K D) (hK : K ∈ N) (hX : X ∈ N)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 N R) :
    ∃ F, Small N K F ∧ ∀ S, S ∈ F ↔ ∃ d ∈ D, S = ZFSet.sep (R d) X := by
  let P (d S : ZFSet.{u}) := ∀ x ∈ X, x ∈ S ↔ R d x
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hp : Definable2 N P := DefinablePred.ball_const ht hX
    ((DefinablePred.mem hn 0 2).iff (hr.reindex (fun | 0 => 1 | _ => 0)))
  have he (d) (h : d ∈ D) : ∃ S ∈ TransitiveModel.powersetIn N X, P d S := by
    have hs : ZFSet.sep (R d) X ∈ N :=
      TransitiveModel.sep_mem_of_definable (P := R d) (hr.spec (ht hd.1 h)) hX
    refine ⟨_, (TransitiveModel.mem_powersetIn hX).mpr ⟨hs, sep_subset⟩, fun _ hx => ?_⟩
    exact mem_sep.trans (and_iff_right hx)
  obtain ⟨F, hf, hsub, hto, hfrom⟩ := hd.matching hK (TransitiveModel.powersetIn_mem hX) hp he
  have eq (d S) (hS : S ∈ F) (hh : P d S) : S = ZFSet.sep (R d) X := by
    have hx := ((TransitiveModel.mem_powersetIn hX).mp (hsub hS)).2
    ext x
    exact ⟨fun h => mem_sep.mpr ⟨hx h, (hh x (hx h)).mp h⟩,
      fun h => (hh x (mem_sep.mp h).1).mpr (mem_sep.mp h).2⟩
  refine ⟨F, hf, fun S => ⟨fun hS => ?_, ?_⟩⟩
  · obtain ⟨d, h, hh⟩ := hfrom S hS
    exact ⟨d, h, eq d S hS hh⟩
  · rintro ⟨d, h, rfl⟩
    obtain ⟨S, hS, hh⟩ := hto d h
    exact eq d S hS hh ▸ hS

theorem prod_omega (hd : Small N K D) (hK : K ∈ N) (ho : IsOrdinal K) (hi : omega ⊆ K) :
    Small N K (prod D omega) := by
  have hw : omega ∈ N := TransitiveModel.omega_mem
  have hp := TransitiveModel.prod_mem hd.1 hw
  exact ⟨hp, hasInjectionIn_trans hp (TransitiveModel.prod_mem hK hw) hK
    (hasInjectionIn_prod_map hd.1 hw hK hw hd.2 (hasInjectionIn_refl hw))
    (hasInjectionIn_infinite_ord_prod_omega hK ho hi)⟩

theorem collect_omega (hd : Small N K D) (hK : K ∈ N) (ho : IsOrdinal K) (hi : omega ⊆ K)
    (hX : X ∈ N) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable3 N R) :
    ∃ F, Small N K F ∧ ∀ S, S ∈ F ↔ ∃ d ∈ D, ∃ n : ℕ, S = ZFSet.sep (R d (zfNat n)) X := by
  let P (z x : ZFSet.{u}) := ∃ d ∈ D, ∃ n ∈ omega, z = pair d n ∧ R d n x
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hp : Definable2 N P := DefinablePred.bex_const ht hd.1
    (DefinablePred.bex_const ht TransitiveModel.omega_mem
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (hr.reindex (fun | 0 => 1 | 1 => 0 | _ => 3))))
  have eq (d) (h : d ∈ D) (n : ℕ) : P (pair d (zfNat n)) = R d (zfNat n) := by
    funext x
    refine propext ⟨?_, fun hr => ⟨d, h, _, zfNat_mem_omega n, rfl, hr⟩⟩
    rintro ⟨a, _, b, _, he, hr⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    exact hr
  obtain ⟨F, hf, he⟩ := (hd.prod_omega hK ho hi).collect hK hX hp
  refine ⟨F, hf, fun S => (he S).trans ⟨?_, ?_⟩⟩
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨d, hd, n, hn, rfl⟩ := mem_prod.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨d, hd, n, by rw [eq d hd n]⟩
  · rintro ⟨d, hd, n, rfl⟩
    exact ⟨_, pair_mem_prod.mpr ⟨hd, zfNat_mem_omega n⟩, by rw [eq d hd n]⟩

end TopologyByExample.Forcing.Reflection.Small
