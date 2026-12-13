/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullCode
public import TopologyByExample.Wip.FiniteT0FullHomologyCertFastSound
public import TopologyByExample.Wip.FiniteT0FullHomologyCertTorsion
public import TopologyByExample.Wip.FiniteT0FullPi1CertBridge

/-!
# The homology values of a certificate

A sound homology certificate (`Cert.Sound`) determines the four homology coordinates of the
space of its code, by a computation on its blocks alone (`HomologyValues.ofCert`):

* acyclic: no free cell, and every pair `∂ b = v a` has `v = ±1`;
* rationally acyclic: no free cell;
* torsion-free homology: every pair has `v = ±1`;
* trivial first homology: no free cell and no pair with `v ≠ ±1` at level `2` (chains with two
  points, that is, edges).

`HomologyValues.agrees_ofCert` proves that these are the values of the space, given the check
`lowOK` that no pair with `v ≠ ±1` sits at level `0` or `1` (such a pair would be torsion in
`H̃₋₁` or `H̃₀`, which the space does not have, but the converse direction of the torsion-free
coordinate is only proved for pairs at levels `2` and above).

`HomotopyValues.ofParts` puts the four values of the fundamental group (`Pi1Cert.Pi1Values`),
asphericity and these four values together into the nine values of
`TopologyByExample.Wip.FiniteT0FullCode`, and `ComponentHomotopyData.ofCert` and
`ComponentHomotopyData.ofFast` build the data of a component from a sound certificate or from a
fast certificate that passes its checks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open HomologyCert Pi1Cert

/-- The four homology coordinates. -/
structure HomologyValues where
  /-- Acyclic. -/
  acyclic : Bool
  /-- Rationally acyclic. -/
  rationallyAcyclic : Bool
  /-- Torsion-free integral homology. -/
  torsionFreeHomology : Bool
  /-- Trivial first integral homology. -/
  trivialFirstHomology : Bool
  deriving DecidableEq

/-- The values agree with the four homology coordinates of `Y`. -/
structure HomologyValues.Agrees (v : HomologyValues) (Y : Type*) [TopologicalSpace Y] :
    Prop where
  acyclic : AcyclicSpace Y ↔ v.acyclic = true
  rationallyAcyclic : RationallyAcyclicSpace Y ↔ v.rationallyAcyclic = true
  torsionFreeHomology : TorsionFreeHomologySpace Y ↔ v.torsionFreeHomology = true
  trivialFirstHomology : TrivialFirstHomologySpace Y ↔ v.trivialFirstHomology = true

namespace HomologyCert

/-- Whether a block is not a pair with coefficient other than `±1` at level `0` or `1`. -/
def Block.lowOK : Block → Bool
  | .free .. => true
  | .pair L v a b => Nat.blt 1 L || Block.unitZ (.pair L v a b)

theorem isz_eq_false {x : ℤ} (h : x ≠ 0) : isz x = false := by
  cases h' : isz x
  · rfl
  · exact absurd ((isz_iff x).mp h') h

theorem exists_free_of {C : Cert} (h : lall (fun B ↦ !B.isFree) C.blocks = false) :
    ∃ L a, Block.free L a ∈ C.blocks := by
  simp only [lall_eq, List.all_eq_false] at h
  obtain ⟨B, hB, hf⟩ := h
  exact exists_free (List.any_eq_true.mpr ⟨B, hB, by simpa using hf⟩)

theorem exists_nonunit_of {C : Cert} (h : lall Block.unitZ C.blocks = false) :
    ∃ L v a b, Block.pair L v a b ∈ C.blocks ∧ ¬(v = 1 ∨ v = -1) := by
  simp only [lall_eq, List.all_eq_false] at h
  obtain ⟨B, hB, hu⟩ := h
  cases B with
  | free => simp [Block.unitZ] at hu
  | pair L v a b =>
    refine ⟨L, v, a, b, hB, fun hv ↦ ?_⟩
    rcases hv with rfl | rfl <;> simp [Block.unitZ] at hu

end HomologyCert

/-- **The homology values of a certificate**, read off its blocks. -/
def HomologyValues.ofCert (C : Cert) : HomologyValues where
  acyclic := lall (fun B ↦ !B.isFree) C.blocks && lall Block.unitZ C.blocks
  rationallyAcyclic := lall (fun B ↦ !B.isFree) C.blocks
  torsionFreeHomology := lall Block.unitZ C.blocks
  trivialFirstHomology := !C.blocks.any (Block.badAt 2)

/-- **The homology values of a sound certificate are those of the space.** -/
theorem HomologyValues.agrees_ofCert {c : Code} {C : Cert} {T : ℕ} (h : C.Sound c T)
    (hlow : lall Block.lowOK C.blocks = true) : (ofCert C).Agrees c.Space where
  acyclic := by
    constructor
    · intro hac
      simp only [ofCert, Bool.and_eq_true]
      refine ⟨?_, ?_⟩
      · by_contra hf
        obtain ⟨L, a, ha⟩ := exists_free_of (by simpa using hf)
        exact not_rationallyAcyclicSpace_of_free h ha
          (CWComplexes.acyclic_rationallyAcyclic (h := hac))
      · by_contra hu
        obtain ⟨L, v, a, b, hB, hv⟩ := exists_nonunit_of (by simpa using hu)
        exact not_acyclicSpace_of_pair h hB hv hac
    · intro hv
      simp only [ofCert, Bool.and_eq_true] at hv
      exact acyclicSpace_of_cert h (no_free hv.1) (units hv.2)
  rationallyAcyclic := by
    constructor
    · intro hra
      by_contra hf
      obtain ⟨L, a, ha⟩ := exists_free_of (by simpa [ofCert] using hf)
      exact not_rationallyAcyclicSpace_of_free h ha hra
    · intro hv
      exact rationallyAcyclicSpace_of_cert h (no_free hv)
  torsionFreeHomology := by
    constructor
    · intro htf
      by_contra hu
      obtain ⟨L, v, a, b, hB, hv⟩ := exists_nonunit_of (by simpa [ofCert] using hu)
      rcases Nat.lt_or_ge L 2 with hL | hL
      · simp only [lall_eq, List.all_eq_true] at hlow
        have := hlow _ hB
        simp only [Block.lowOK, Block.unitZ, Bool.or_eq_true, Nat.blt_eq, isz_iff,
          sub_eq_zero] at this
        omega
      · obtain ⟨k, rfl⟩ : ∃ k, L = k + 2 := ⟨L - 2, by omega⟩
        exact not_torsionFreeHomologySpace_of_cert h hB hv htf
    · intro hv
      exact torsionFreeHomologySpace_of_cert h (units hv)
  trivialFirstHomology := by
    constructor
    · intro ht
      by_contra hb
      exact not_subsingleton_singularHomology_one h (exists_bad (by simpa [ofCert] using hb))
        ht.out
    · intro hv
      simp only [ofCert, Bool.not_eq_true', List.any_eq_false] at hv
      refine ⟨subsingleton_singularHomology_one_of_cert h (fun a ha ↦ ?_)
        fun v a b hB ↦ ?_⟩
      · exact hv _ ha (by simp [Block.badAt])
      · by_contra hu
        refine hv _ hB ?_
        simp only [Block.badAt, Block.unitZ, Nat.beq_refl, Bool.true_and, Bool.not_eq_true',
          Bool.or_eq_false_iff]
        exact ⟨isz_eq_false (by omega), isz_eq_false (by omega)⟩

/-- The nine homotopy values from the values of the fundamental group, asphericity and the
homology values. -/
def HomotopyValues.ofParts (p : Pi1Values) (aspherical : Bool) (h : HomologyValues) :
    HomotopyValues where
  simplyConnected := p.simplyConnected
  aspherical := aspherical
  abelianFundamentalGroup := p.abelianFundamentalGroup
  finiteFundamentalGroup := p.finiteFundamentalGroup
  torsionFreeFundamentalGroup := p.torsionFreeFundamentalGroup
  acyclic := h.acyclic
  rationallyAcyclic := h.rationallyAcyclic
  torsionFreeHomology := h.torsionFreeHomology
  trivialFirstHomology := h.trivialFirstHomology

theorem HomotopyValues.agrees_ofParts {Y : Type*} [TopologicalSpace Y] {p : Pi1Values}
    {aspherical : Bool} {h : HomologyValues} (hp : p.Agrees Y)
    (ha : AsphericalSpace Y ↔ aspherical = true) (hh : h.Agrees Y) :
    (ofParts p aspherical h).Agrees Y :=
  ⟨hp.simplyConnected, ha, hp.abelianFundamentalGroup, hp.finiteFundamentalGroup,
    hp.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology⟩

/-- The homotopy data of a component from the values of its fundamental group, its asphericity
and a sound homology certificate. -/
def ComponentHomotopyData.ofCert {k : Code} (p : Pi1Values) (aspherical : Bool)
    (hp : p.Agrees k.Space) (ha : AsphericalSpace k.Space ↔ aspherical = true) {C : Cert}
    {T : ℕ} (hC : C.Sound k T) (hlow : lall Block.lowOK C.blocks = true) :
    ComponentHomotopyData k :=
  ⟨.ofParts p aspherical (.ofCert C), HomotopyValues.agrees_ofParts hp ha
    (HomologyValues.agrees_ofCert hC hlow)⟩

/-- The homotopy data of a component from the values of its fundamental group, its asphericity
and a fast homology certificate that passes its checks. -/
def ComponentHomotopyData.ofFast {k : Code} (p : Pi1Values) (aspherical : Bool)
    (hp : p.Agrees k.Space) (ha : AsphericalSpace k.Space ↔ aspherical = true) {F : FCert}
    (hF : F.ok k = true) (hlow : lall Block.lowOK (F.toCert k).blocks = true) :
    ComponentHomotopyData k :=
  .ofCert p aspherical hp ha (F.sound hF) hlow

theorem ComponentHomotopyData.ofFast_values {k : Code} (p : Pi1Values) (aspherical : Bool)
    (hp : p.Agrees k.Space) (ha : AsphericalSpace k.Space ↔ aspherical = true) {F : FCert}
    (hF : F.ok k = true) (hlow : lall Block.lowOK (F.toCert k).blocks = true) :
    (ofFast p aspherical hp ha hF hlow).values =
      .ofParts p aspherical (.ofCert (F.toCert k)) :=
  rfl

end TopologyByExample.FinitePoset
