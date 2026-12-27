/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Supports of partial assignments

The vertices and tuples which occur in a condition of `Add(ω₁, κ)` form small sets of the model, and
conditions with the same pattern of ones on them agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem isCountableIn_ran_of_tuple {n A x : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (ha : A ∈ M) (hx : x ∈ TransitiveModel.funsIn M n A) : IsCountableIn M (ran x) := by
  have hm := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hn
  obtain ⟨hxm, hf⟩ := (TransitiveModel.mem_funsIn hm ha).mp hx
  refine isCountableIn_of_hasSurjectionIn (ran_mem hxm) hm
    ⟨x, hxm, (isFunction_of_isFunc hf).isFunc_dom_ran |> fun h ↦ ?_, ?_⟩
    (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hn))
  · rwa [dom_eq_of_isFunc hf] at h
  · intro y hy
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, hi⟩

theorem isCountableIn_fields {s A B : ZFSet.{u}} (hs : s ∈ M) (hsb : s ⊆ ZFSet.prod A B)
    (hc : IsCountableIn M s) : IsCountableIn M (dom s) ∧ IsCountableIn M (ran s) := by
  have ht := TransitiveModel.trans (M := M)
  have hu := TransitiveModel.sUnion_mem hs
  have huu := TransitiveModel.sUnion_mem hu
  have huc : IsCountableIn M (ZFSet.sUnion s) := by
    refine isCountableIn_sUnion_of_isCountableIn hs hc (fun z hz ↦ ?_)
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsb hz)
    exact isCountableIn_upair (ht hu (ZFSet.mem_sUnion.mpr
      ⟨_, hz, ZFSet.mem_pair.mpr (Or.inl rfl)⟩)) (ht hu (ZFSet.mem_sUnion.mpr
      ⟨_, hz, ZFSet.mem_pair.mpr (Or.inr rfl)⟩))
  have hc' : IsCountableIn M (ZFSet.sUnion (ZFSet.sUnion s)) := by
    refine isCountableIn_sUnion_of_isCountableIn hu huc (fun u h ↦ ?_)
    obtain ⟨z, hz, huz⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsb hz)
    have ha := ht huu (fst_mem_sUnion_sUnion hz)
    rcases ZFSet.mem_pair.mp huz with rfl | rfl
    · exact isCountableIn_singleton ha
    · exact isCountableIn_upair ha (ht huu (snd_mem_sUnion_sUnion hz))
  exact ⟨isCountableIn_of_subset (dom_mem hs) huu
    (fun _ h ↦ fst_mem_sUnion_sUnion (mem_dom.mp h).choose_spec) hc',
    isCountableIn_of_subset (ran_mem hs) huu
    (fun _ h ↦ snd_mem_sUnion_sUnion (mem_ran.mp h).choose_spec) hc'⟩

theorem bit_eq {b c : ZFSet.{u}} (hb : b ∈ zfNat 2) (hc : c ∈ zfNat 2)
    (h : b = zfNat 1 ↔ c = zfNat 1) : b = c := by
  have h01 (x : ZFSet.{u}) (hx : x ∈ zfNat 2) : x = zfNat 1 ∨ x = zfNat 0 := by
    rcases ZFSet.mem_insert_iff.mp hx with he | he
    · exact Or.inl he
    · exact Or.inr (ZFSet.mem_singleton.mp he)
  rcases h01 b hb with rfl | he
  · exact (h.mp rfl).symm
  · rcases h01 c hc with rfl | rfl
    · exact h.mpr rfl
    · exact he

theorem exists_bits {A T : ZFSet.{u}} (ha : A ∈ M) (ht : T ∈ M)
    (hs : T ⊆ ZFSet.prod A (aleph1In M)) (hc : IsCountableIn M T)
    {f : ZFSet.{u} → Prop} (hd : Definable1 M f) :
    ∃ p ∈ (addOmega1Poset M A ha).P, dom p = T ∧ ∀ z ∈ T, ∀ b ∈ zfNat 2,
      (ZFSet.pair z b ∈ p ↔ (b = zfNat 1 ↔ f z)) := by
  have htr := TransitiveModel.trans (M := M)
  have h1 := htr TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2 := htr TransitiveModel.omega_mem (zfNat_mem_omega 2)
  let p := ZFSet.sep (fun w ↦ ∃ z ∈ T, ∃ b ∈ zfNat 2, w = ZFSet.pair z b ∧
    (b = zfNat 1 ↔ f z)) (ZFSet.prod T (zfNat 2))
  have hp : p ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const htr ht (DefinablePred.bex_const htr h2
      ((Delta0Pred.isPair htr TransitiveModel.nonempty 1 0 2).toDefinable.and
        ((DefinablePred.eq_const h1 0).iff (hd.reindex (fun _ ↦ 1)))))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply])
    (TransitiveModel.prod_mem ht h2)
  have hm {z b} : ZFSet.pair z b ∈ p ↔
      z ∈ T ∧ b ∈ zfNat 2 ∧ (b = zfNat 1 ↔ f z) := by
    constructor
    · intro h
      obtain ⟨_, _, hz, _, hb, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, hb, h⟩
    · rintro ⟨hz, hb, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩, _, hz, _, hb, rfl, h⟩
  have he : dom p = T := by
    ext z
    rw [mem_dom]
    constructor
    · rintro ⟨b, h⟩
      exact (hm.mp h).1
    · intro hz
      by_cases h : f z
      · exact ⟨_, hm.mpr ⟨hz, zfNat_mem_iff.mpr (show 1 < 2 by decide), iff_of_true rfl h⟩⟩
      · exact ⟨_, hm.mpr ⟨hz, zfNat_mem_iff.mpr (show 0 < 2 by decide),
          iff_of_false (fun e ↦ (Nat.zero_ne_one (zfNat_injective e))) h⟩⟩
  refine ⟨p, (mem_addOmega1Poset_P ha).mpr ⟨hp, ?_, ⟨?_, ?_⟩, he.symm ▸ hc⟩,
    he, fun _ hz _ hb ↦ ⟨fun h ↦ (hm.mp h).2.2, fun h ↦ hm.mpr ⟨hz, hb, h⟩⟩⟩
  · intro w hw
    obtain ⟨z, hz, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hw).1
    exact ZFSet.pair_mem_prod.mpr ⟨hs hz, hb⟩
  · intro w hw
    obtain ⟨z, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hw).1
    exact ⟨z, b, rfl⟩
  · intro z b c hb hc
    exact bit_eq (hm.mp hb).2.1 (hm.mp hc).2.1 ((hm.mp hb).2.2.trans (hm.mp hc).2.2.symm)

end TopologyByExample.Forcing.Singular
