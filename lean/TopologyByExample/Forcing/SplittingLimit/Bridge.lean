/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Principle
public import TopologyByExample.Theorems.FanGuessing.Principle
import TopologyByExample.Forcing.SplittingCompacta.Bridge

/-!
# Capturing in the universe of all sets

Code each point by its positive coordinates. A basic neighbourhood of a point prescribes
agreement on just a finite set of coordinates, exactly the test in the internal formulation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

open TransitiveModel Set
open _root_.TopologyByExample.Forcing.SplittingCompacta
open _root_.TopologyByExample.Capturing
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

local notation "ov" => SplittingCompacta.val

namespace Capturing

private def code (x : Point) := enc ov {a | x a = true}

private theorem bit {x : Point} {a : OmegaOne} : ov a ∈ code x ↔ x a = true :=
  code_mem_enc val_injective

private theorem code_inj : Function.Injective code := by
  intro x y h
  funext a
  have e : ov a ∈ code x ↔ ov a ∈ code y := h ▸ Iff.rfl
  exact Bool.eq_iff_iff.mpr (bit.symm.trans (e.trans bit))

private theorem code_sub (x : Point) : code x ⊆ aleph1In U := by
  intro z hz
  obtain ⟨a, _, rfl⟩ := mem_enc.mp hz
  exact val_mem a

private theorem decode {z} (hz : z ⊆ aleph1In U) : ∃ x, code x = z := by
  classical
  refine ⟨fun a ↦ decide (ov a ∈ z), ?_⟩
  simpa [code] using (enc_read (g := ov) (B := z) fun i hi ↦ (mem_aleph1 i).mp (hz hi))

private theorem agree {x y : Point} {d : OmegaOne} :
    Agree (ov d) (code x) (code y) ↔
      _root_.TopologyByExample.SplittingCompacta.AgreeBelow x y d := by
  constructor
  · exact fun h a ha ↦ Bool.eq_iff_iff.mpr
      (bit.symm.trans ((h _ (val_mem_val.mpr ha)).trans bit))
  intro h i hi
  obtain ⟨a, ha, rfl⟩ := SplittingCompacta.mem_val.mp hi
  rw [bit, bit, h a ha]

private theorem agree_fin {x y : Point} {s : Finset OmegaOne} :
    Agree (enc ov (s : Set OmegaOne)) (code x) (code y) ↔ ∀ i ∈ s, x i = y i := by
  constructor
  · exact fun h i hi ↦ Bool.eq_iff_iff.mpr
      (bit.symm.trans ((h _ (mem_enc.mpr ⟨i, hi, rfl⟩)).trans bit))
  intro h i hi
  obtain ⟨a, ha, rfl⟩ := mem_enc.mp hi
  rw [bit, bit, h a ha]

private theorem encode_fin (s : Finset OmegaOne) {b : ZFSet.{0}} (hb : b ∈ U)
    (hs : ∀ i ∈ s, ov i ∈ b) : enc ov (s : Set OmegaOne) ∈ finSubsetsIn U b := by
  refine mem_finSubsetsIn_of_finite hb ((s.finite_toSet.image ov).subset fun _ h ↦
    mem_enc.mp h) ?_
  intro j hj
  obtain ⟨i, hi, rfl⟩ := mem_enc.mp hj
  exact hs i hi

private theorem decode_fin {z} (hz : z ∈ finSubsetsIn U (aleph1In U)) :
    ∃ s : Finset OmegaOne, enc ov (s : Set OmegaOne) = z := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff aleph1In_mem).mp hz
  have h : {i | ov i ∈ z}.Finite := hf.preimage val_injective.injOn
  refine ⟨h.toFinset, ?_⟩
  rw [h.coe_toFinset]
  exact enc_read fun _ hi ↦ (mem_aleph1 _).mp (hs hi)

private theorem closed {K : ZFSet.{0}} (h : ∀ x ∈ powersetIn U (aleph1In U),
    (∀ s ∈ finSubsetsIn U (aleph1In U), ∃ y ∈ K, Agree s y x) → x ∈ K) :
    IsClosed {x : Point | code x ∈ K} := by
  refine isClosed_of_closure_subset fun x hx ↦
    h _ ((mem_powersetIn aleph1In_mem).mpr ⟨mem_univ _, code_sub x⟩) ?_
  intro t ht
  obtain ⟨s, rfl⟩ := decode_fin ht
  obtain ⟨y, hy, hK⟩ := mem_closure_iff.mp hx (⋂ i ∈ s, {y | y i = x i})
    (isOpen_biInter_finset fun i _ ↦
      (isOpen_discrete {x i}).preimage (f := fun y : Point ↦ y i) (continuous_apply i))
    (mem_iInter₂.mpr fun _ _ ↦ rfl)
  exact ⟨code y, hK, agree_fin.mpr fun i hi ↦ mem_iInter₂.mp hy i hi⟩

private theorem codes_sequence {K : ZFSet.{0}} {y : OmegaOne → Point}
    (hy : ∀ i, code (y i) ∈ K) : ZFSet.IsFunc (aleph1In U) K (graphCode ov code y) := by
  refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨val_mem i, hy i⟩
  obtain ⟨i, rfl⟩ := (mem_aleph1 _).mp hz
  refine ⟨code (y i), ZFSet.mem_range.mpr ⟨i, rfl⟩, fun z hz ↦ ?_⟩
  obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hz
  obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp hj
  rw [← he', val_injective he]

end Capturing

open Capturing

/-- The model-theoretic property in the universe gives the capturing principle. -/
theorem CapturingIn.capturingPrinciple (h : CapturingIn (Set.univ : Set ZFSet.{0})) :
    CapturingPrinciple := by
  obtain ⟨K, hK, hs, hn, hc, hp, h⟩ := h
  have dec {z} (hz : z ∈ K) := decode ((mem_powersetIn aleph1In_mem).mp (hs hz)).2
  refine ⟨{x | code x ∈ K}, closed hc, ?_, ?_, ?_⟩
  · obtain ⟨z, hz⟩ := not_forall.mp (mt (ZFSet.eq_empty K).mpr hn)
    obtain ⟨x, rfl⟩ := dec (not_not.mp hz)
    exact ⟨x, not_not.mp hz⟩
  · intro y hy f
    have hyf := codes_sequence hy
    have hff := isFunc_graphCode val_injective mem_aleph1 mem_aleph1 f
    have ey (i) : apply (graphCode ov code y) (ov i) = code (y i) :=
      apply_eq_of_mem (isFunction_of_isFunc hyf) (ZFSet.mem_range.mpr ⟨i, rfl⟩)
    have ef (i) : apply (graphCode ov ov f) (ov i) = ov (f i) :=
      apply_eq_of_mem (isFunction_of_isFunc hff) (ZFSet.mem_range.mpr ⟨i, rfl⟩)
    obtain ⟨a, ha, hne, he, hcap⟩ := h _
      ((mem_funsIn aleph1In_mem hK).mpr ⟨mem_univ _, hyf⟩) _
      ((mem_funsIn aleph1In_mem aleph1In_mem).mpr ⟨mem_univ _, hff⟩)
    obtain ⟨d, rfl⟩ := (mem_aleph1 a).mp ha
    obtain ⟨z, hz⟩ := not_forall.mp (mt (ZFSet.eq_empty _).mpr hne)
    obtain ⟨i, hi, _⟩ := SplittingCompacta.mem_val.mp (not_not.mp hz)
    refine ⟨d, ⟨i, hi⟩, fun j hj ↦
      val_mem_val.mp (ef j ▸ he _ (val_mem_val.mpr hj)), ?_⟩
    intro x hx hlim s
    have h' := hcap (code x) hx
    have hl : ∀ t ∈ finSubsetsIn U (ov d), ∃ j ∈ ov d,
        Agree t (apply (graphCode ov code y) j) (code x) ∧
          ¬Agree (ov d) (apply (graphCode ov code y) j) (code x) := by
      intro t ht
      have ht' := (mem_finSubsetsIn_iff (mem_univ _)).mp ht
      obtain ⟨u, rfl⟩ := decode_fin (mem_finSubsetsIn_of_finite aleph1In_mem ht'.2
        fun _ h ↦ isOrdinal_aleph1In.isTransitive _ (val_mem d) (ht'.1 h))
      obtain ⟨_, ⟨j, hj, rfl⟩, he, hn⟩ := hlim u fun j hj ↦
        val_mem_val.mp (ht'.1 (mem_enc.mpr ⟨j, hj, rfl⟩))
      exact ⟨ov j, val_mem_val.mpr hj, by rw [ey]; exact
        ⟨agree_fin.mpr he, fun e ↦ hn (agree.mp e)⟩⟩
    obtain ⟨z, hz, hu, hn⟩ := h' hl _ (encode_fin s aleph1In_mem fun i _ ↦ val_mem i)
    obtain ⟨j, hj, rfl⟩ := SplittingCompacta.mem_val.mp hz
    rw [ey] at hu hn
    exact ⟨y j, ⟨j, hj, rfl⟩, agree_fin.mp hu, fun e ↦ hn (congrArg Capturing.code e)⟩
  intro x hx a
  obtain ⟨z, hz, he, hn⟩ := hp (code x) hx _ (val_mem a)
  obtain ⟨p, rfl⟩ := dec hz
  exact ⟨p, hz, agree.mp he, fun e ↦ hn (congrArg Capturing.code e)⟩

end TopologyByExample.Forcing
