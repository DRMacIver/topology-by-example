/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Anti
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Syntax
import TopologyByExample.Forcing.CoherentTree.Models

/-!
# A certificate for escaping countable predictions

Bounded lists are precisely countable lists. A partial colouring
extends to a total one by assigning zero elsewhere.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.Forcing.RowEscape

open Set TransitiveModel

private abbrev U := (Set.univ : Set ZFSet.{0})
private abbrev κ := aleph1In U
private def code (a : OmegaOne) : ZFSet.{0} := (aleph1InUnivOrderIso a).val

private theorem code_mem (a : OmegaOne) : code a ∈ κ := (aleph1InUnivOrderIso a).property

private theorem code_lt {a b : OmegaOne} : code a ∈ code b ↔ a < b :=
  aleph1InUnivOrderIso_mem_iff

private theorem inj : Function.Injective code :=
  fun _ _ h ↦ aleph1InUnivOrderIso.injective (Subtype.ext h)

private theorem decode {x : ZFSet.{0}} (hx : x ∈ κ) : ∃ a : OmegaOne, code a = x :=
  ⟨aleph1InUnivOrderIso.symm ⟨x, hx⟩, congrArg Subtype.val
    (aleph1InUnivOrderIso.apply_symm_apply ⟨x, hx⟩)⟩

private theorem hit_iff {R C : ZFSet.{0}} {r : OmegaOne → Set OmegaOne}
    {c : Set (OmegaOne × ℕ)} {b : OmegaOne}
    (hr : ∀ a i, ZFSet.pair (code a) (code i) ∈ R ↔ i ∈ r a)
    (hc : ∀ i n, ZFSet.pair (code i) (zfNat n) ∈ C ↔ (i, n) ∈ c)
    (hb : ∀ i n, (i, n) ∈ c → i < b) (a : OmegaOne) (n : ℕ) :
    Hit R C (code b) (code a) (zfNat n) ↔ ∃ i ∈ r a, (i, n) ∈ c := by
  constructor
  · rintro ⟨i, hi, h, h'⟩
    obtain ⟨i, rfl⟩ := decode (isOrdinal_aleph1In.isTransitive _ (code_mem b) hi)
    exact ⟨i, (hr a i).mp h, (hc i n).mp h'⟩
  · rintro ⟨i, h, h'⟩
    exact ⟨_, code_lt.mpr (hb i n h'), (hr a i).mpr h, (hc i n).mpr h'⟩

private theorem to_external (h : EscapeAt U ZFSet.omega κ) : TopologyByExample.RowEscape := by
  classical
  intro r
  let R := ZFSet.range fun p : {p : OmegaOne × OmegaOne // p.2 ∈ r p.1} ↦
    ZFSet.pair (code p.val.1) (code p.val.2)
  have hr (a i) : ZFSet.pair (code a) (code i) ∈ R ↔ i ∈ r a := by
    unfold R
    rw [ZFSet.mem_range]
    refine ⟨?_, fun h ↦ ⟨⟨(a, i), h⟩, rfl⟩⟩
    rintro ⟨⟨⟨a', i'⟩, h'⟩, e⟩
    obtain ⟨e₁, e₂⟩ := ZFSet.pair_inj.mp e
    obtain rfl : a' = a := inj e₁
    obtain rfl : i' = i := inj e₂
    exact h'
  obtain ⟨F, -, hu, hm⟩ := h R (mem_univ _)
  have hfn (a : OmegaOne) : ∃ m : ℕ, ∀ n, ZFSet.pair (code a) (zfNat n) ∈ F → m = n := by
    by_cases hx : ∃ n, ZFSet.pair (code a) (zfNat n) ∈ F
    · obtain ⟨m, hm⟩ := hx
      exact ⟨m, fun n hn ↦ zfNat_injective (hu _ (code_mem a) _ (zfNat_mem_omega m)
        _ (zfNat_mem_omega n) hm hn)⟩
    exact ⟨0, fun n hn ↦ (hx ⟨n, hn⟩).elim⟩
  choose f hf using hfn
  refine ⟨f, fun c hcount hmiss ↦ ?_⟩
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (hcount.image Prod.fst)
  obtain ⟨b, hb⟩ := exists_gt d
  have hlt (i n) (h : (i, n) ∈ c) : i < b := lt_of_le_of_lt (hd (mem_image_of_mem _ h)) hb
  let C := ZFSet.range fun p : c ↦ ZFSet.pair (code p.val.1) (zfNat p.val.2)
  have hc (i n) : ZFSet.pair (code i) (zfNat n) ∈ C ↔ (i, n) ∈ c := by
    unfold C
    rw [ZFSet.mem_range]
    refine ⟨?_, fun h ↦ ⟨⟨(i, n), h⟩, rfl⟩⟩
    rintro ⟨⟨⟨i', n'⟩, h'⟩, e⟩
    obtain ⟨e₁, e₂⟩ := ZFSet.pair_inj.mp e
    obtain rfl : i' = i := inj e₁
    obtain rfl : n' = n := zfNat_injective e₂
    exact h'
  have hi := hit_iff hr hc hlt
  have hsub : ∀ z ∈ C, ∃ i ∈ code b, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n := by
    intro z hz
    obtain ⟨⟨⟨i, n⟩, h⟩, rfl⟩ := ZFSet.mem_range.mp hz
    exact ⟨_, code_lt.mpr (hlt i n h), _, zfNat_mem_omega n, rfl⟩
  obtain ⟨a, ha, m, hm', hF, hno⟩ := hm _ (code_mem b) C (mem_univ _) hsub fun a ha ↦ by
    obtain ⟨i, rfl⟩ := decode ha
    obtain ⟨n, hn⟩ := hmiss i
    exact ⟨_, zfNat_mem_omega n, fun h ↦ hn ((hi i n).mp h)⟩
  obtain ⟨i, rfl⟩ := decode ha
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'
  refine ⟨i, ?_⟩
  rw [hf i n hF]
  exact fun h ↦ hno ((hi i n).mpr h)

private theorem to_internal (h : TopologyByExample.RowEscape) : EscapeAt U ZFSet.omega κ := by
  intro R _
  let r (a : OmegaOne) := {i | ZFSet.pair (code a) (code i) ∈ R}
  obtain ⟨f, hf⟩ := h r
  let F := ZFSet.range fun a ↦ ZFSet.pair (code a) (zfNat (f a))
  refine ⟨F, mem_univ _, ?_, ?_⟩
  · intro a _ n _ m _ hn hm
    obtain ⟨i, hi⟩ := ZFSet.mem_range.mp hn
    obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hm
    obtain ⟨hi, hn⟩ := ZFSet.pair_inj.mp hi
    obtain ⟨hj, hm⟩ := ZFSet.pair_inj.mp hj
    obtain rfl : i = j := inj (hi.trans hj.symm)
    exact hn.symm.trans hm
  intro b hb C _ hsub hmiss
  obtain ⟨b, rfl⟩ := decode hb
  let c := {p : OmegaOne × ℕ | ZFSet.pair (code p.1) (zfNat p.2) ∈ C}
  have hlt (i n) (hi : (i, n) ∈ c) : i < b := by
    obtain ⟨_, h, _, -, he⟩ := hsub (ZFSet.pair (code i) (zfNat n)) hi
    exact code_lt.mp ((ZFSet.pair_inj.mp he).1.symm ▸ h)
  have hcnt : c.Countable := by
    refine Set.Countable.mono (s₂ := Set.Iio b ×ˢ (Set.univ : Set ℕ)) ?_ ?_
    · exact fun ⦃p⦄ hp ↦ ⟨hlt p.1 p.2 hp, trivial⟩
    · exact (OmegaOne.countable_Iio b).prod countable_univ
  have hi := hit_iff (R := R) (C := C) (r := r) (fun _ _ ↦ Iff.rfl)
    (fun _ _ ↦ Iff.rfl) hlt
  obtain ⟨a, ha⟩ := hf c hcnt fun i ↦ by
    obtain ⟨m, hm, hno⟩ := hmiss _ (code_mem i)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨n, fun h ↦ hno ((hi i n).mpr h)⟩
  exact ⟨_, code_mem a, _, zfNat_mem_omega (f a), ZFSet.mem_range.mpr ⟨a, rfl⟩,
    fun h ↦ ha ((hi a _).mp h)⟩

/-- The internal statement is faithful to the matrix principle. -/
theorem univ_iff : EscapeAt (Set.univ : Set ZFSet.{0}) ZFSet.omega (aleph1In Set.univ) ↔
    TopologyByExample.RowEscape :=
  ⟨to_external, to_internal⟩

/-- The colouring principle holds in a Souslin tree extension. -/
def consistent : ConsistentWithZFC TopologyByExample.RowEscape where
  sentence := sentence_exists.choose
  isSentence := sentence_exists.choose_spec.1
  faithful := (sentence_exists.choose_spec.2 U).trans univ_iff
  model := by
    obtain ⟨N, S, hS, hT, -⟩ := CoherentTree.exists_ctm_martinAxiomFor_coherent.{0}
    let P := b3SouslinTreePoset S hS hT
    obtain ⟨G, hG, -⟩ := exists_generic N P P.one_mem_P
    exact ⟨N.extend P hG, (sentence_exists.choose_spec.2 _).mpr (tree_escape N hS hT hG)⟩

end TopologyByExample.Forcing.RowEscape
