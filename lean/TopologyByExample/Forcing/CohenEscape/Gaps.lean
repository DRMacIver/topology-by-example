/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Density
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cohen.Gaps
import TopologyByExample.Forcing.Definability.Choice

/-!
# A sequence of Cohen gap functions

Each selected Cohen real is divided into infinitely many columns. Reading the
first one in each column gives a function on the natural numbers. Internal
choice puts the whole sequence of these functions in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

private def hit (π F i n k : ZFSet.{u}) : Prop :=
  ∃ t ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair n k) t ∈ π ∧
    ZFSet.pair (ZFSet.pair i t) (zfNat 1) ∈ F

private theorem hit_iff {π F i n k : ZFSet.{u}}
    (hinj : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π)
    (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) :
    hit π F i n k ↔ ZFSet.pair (ZFSet.pair i (apply π (ZFSet.pair n k))) (zfNat 1) ∈ F := by
  have hnk := ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  constructor
  · rintro ⟨t, _, ht, h⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hinj.1) ht]
  exact fun h ↦ ⟨_, apply_mem_codomain hinj.1 hnk, pair_apply_mem_of_isFunc hinj.1 hnk, h⟩

private def tracks (κ j π F a f : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, ZFSet.pair a i ∈ j → ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega,
    hit π F i n k → (∀ r ∈ k, ¬hit π F i n r) → ZFSet.pair n k ∈ f

private theorem tracks_definable {E : Set ZFSet.{u}} [TransitiveModel E]
    {κ j π F : ZFSet.{u}} (hκ : κ ∈ E) (hj : j ∈ E) (hπ : π ∈ E) (hF : F ∈ E) :
    Definable2 E (tracks κ j π F) := by
  have hw : ZFSet.omega.{u} ∈ E := omega_mem
  have h1 : zfNat.{u} 1 ∈ E := trans hw (zfNat_mem_omega 1)
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ i ∈ ρ 2, ZFSet.pair (ρ 0) i ∈ ρ 3 → ∀ n ∈ ρ 4, ∀ k ∈ ρ 4,
        (∃ t ∈ ρ 4, ZFSet.pair (ZFSet.pair n k) t ∈ ρ 5 ∧
          ZFSet.pair (ZFSet.pair i t) (ρ 6) ∈ ρ 7) →
        (∀ r ∈ k, ¬∃ t ∈ ρ 4, ZFSet.pair (ZFSet.pair n r) t ∈ ρ 5 ∧
          ZFSet.pair (ZFSet.pair i t) (ρ 6) ∈ ρ 7) → ZFSet.pair n k ∈ ρ 1) :=
    PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.ball 5 (PureDelta0.ball 6
        ((PureDelta0.bex 7
          ((rnd_pureDelta0_pairPairMem 2 1 0 9).and (rnd_pureDelta0_pairPairMem 3 0 10 11))).imp
          ((PureDelta0.ball 0 (PureDelta0.bex 8
            ((rnd_pureDelta0_pairPairMem 3 1 0 10).and
              (rnd_pureDelta0_pairPairMem 4 0 11 12))).not).imp
            (PureDelta0.pair_mem 1 0 4))))))
  have hd := h.toDefinable2 (M := E) [κ, j, ZFSet.omega, π, zfNat 1, F] (fun x hx ↦ by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact hd.of_iff fun _ _ ↦ by
    simp only [tracks, hit, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]

/-- In the extension, a single sequence of gap functions reads all the chosen
coordinates. A finite condition setting the first one in a column fixes its value. -/
theorem gap_sequence (M : CTM.{u}) {j π : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hi : IsInjection (aleph1In M.carrier) (aleph2In M.carrier) j) (hπ : π ∈ M.carrier)
    (hinj : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G) :
    let E := (M.extend (Add M.carrier) hG).carrier
    ∃ g ∈ funsIn E (aleph1In M.carrier) (omegaFunsIn E),
      ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ p ∈ G,
        ZFSet.pair (ZFSet.pair (apply j a) (apply π (ZFSet.pair n k))) (zfNat 1) ∈ p →
        (∀ r ∈ k,
          ZFSet.pair (ZFSet.pair (apply j a) (apply π (ZFSet.pair n r))) (zfNat 0) ∈ p) →
        apply (apply g a) n = k := by
  let P := CohenSymmetry.Add M.carrier
  let E := (M.extend P hG).carrier
  let F := ZFSet.sUnion (genericSet P G)
  have : TransitiveModel E := (M.extend P hG).model
  have hsub : M.carrier ⊆ E := subset_genericExtension P hG.one_mem
  have hF : F ∈ E := sUnion_mem (genericSet_mem_genericExtension P hG.toIsFilter)
  have gap (a : ZFSet.{u}) (ha : a ∈ aleph1In M.carrier) :=
    rnd_cohen_generic_gap_fun M aleph2In_mem (apply_mem_codomain hi.1 ha) hπ hinj hG
  have hex : ∀ a ∈ aleph1In M.carrier, ∃ f ∈ omegaFunsIn E,
      tracks (aleph2In M.carrier) j π F a f := by
    intro a ha
    obtain ⟨f, hf, he⟩ := (gap a ha).2
    refine ⟨f, hf, ?_⟩
    intro i _ hai n hn k hk hh hm
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hi.1) hai
    have heq := he n hn k hk ((hit_iff hinj hn hk).mp hh) fun r hr hr1 ↦
      hm r hr ((hit_iff hinj hn (isOrdinal_omega.isTransitive _ hk hr)).mpr hr1)
    exact heq ▸ pair_apply_mem_of_isFunc (mem_omegaFunsIn.mp hf).2 hn
  have hω₁ : aleph1In M.carrier ∈ E := hsub aleph1In_mem
  obtain ⟨g, hg, hgf, ht⟩ := exists_selector_of_definable hω₁ omegaFunsIn_mem
    (tracks_definable (hsub aleph2In_mem) (hsub hj) (hsub hπ) hF) hex
  refine ⟨g, (mem_funsIn hω₁ omegaFunsIn_mem).mpr ⟨hg, hgf⟩, ?_⟩
  intro a ha n hn k hk p hp h1 h0
  have hup : p ⊆ F := fun _ hz ↦
    ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hp, hz⟩
  have hf := (mem_omegaFunsIn.mp (apply_mem_codomain hgf ha)).2
  apply apply_eq_of_mem (isFunction_of_isFunc hf)
  refine ht a ha _ (apply_mem_codomain hi.1 ha) (pair_apply_mem_of_isFunc hi.1 ha) n hn k hk
    ((hit_iff hinj hn hk).mpr (hup h1)) ?_
  intro r hr h
  have hr1 := (hit_iff hinj hn (isOrdinal_omega.isTransitive _ hk hr)).mp h
  exact Nat.zero_ne_one (zfNat_injective ((gap a ha).1.2 _ _ _ (hup (h0 r hr)) hr1))

end TopologyByExample.Forcing.CohenEscape
