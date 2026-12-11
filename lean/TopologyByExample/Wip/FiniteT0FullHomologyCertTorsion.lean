/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertClass
public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Torsion-free homology from certificates

`torsionFreeHomologySpace_of_chain`: if, at every level `m + 2`, a cycle a nonzero multiple of
which is a boundary is a boundary, then the integral singular homology of a poset code is
torsion-free in every degree (degree `0` always is). `torsionFreeHomologySpace_of_cert` reads the
hypothesis off a certificate whose pairs all have coefficient `±1`;
`not_torsionFreeHomologySpace_of_cert` gives the converse failure from a pair at a level `k + 2`
whose coefficient is not `±1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open CategoryTheory Code OrderHomologyR

variable {c : Code}

/-- The integral homology of a poset code in degree `m + 1` as cycles modulo boundaries. -/
noncomputable def homologyEquiv (m : ℕ) :
    SingularHomology ℤ c.Space (m + 1) ≃ₗ[ℤ]
      ((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).moduleCatLeftHomologyData.H := by
  let K := orderChainComplex ℤ c.Space
  exact ((homologyIsoSingularHomology ℤ c.Space (m + 1)).symm ≪≫
    ShortComplex.homologyMapIso (K.isoSc' (m + 2) (m + 1) m (by simp) (by simp)) ≪≫
    (K.sc' (m + 2) (m + 1) m).moduleCatHomologyIso).toLinearEquiv

theorem sc'_g_hom (m : ℕ) :
    ((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).g.hom = boundary ℤ c.Space (m + 1) := by
  change ((orderChainComplex ℤ c.Space).d (m + 1) m).hom = _
  rw [orderChainComplex_d]
  rfl

theorem toCycles_val (m : ℕ) (a : ChainSpace ℤ c.Space (m + 3)) :
    (((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).moduleCatToCycles a).val =
      boundary ℤ c.Space (m + 2) a := by
  change ((orderChainComplex ℤ c.Space).d (m + 2) (m + 1)).hom a = _
  rw [orderChainComplex_d]
  rfl

theorem mem_ker_sc' {m : ℕ} {x : ChainSpace ℤ c.Space (m + 2)}
    (hx : boundary ℤ c.Space (m + 1) x = 0) :
    x ∈ LinearMap.ker ((orderChainComplex ℤ c.Space).sc' (m + 2) (m + 1) m).g.hom := by
  rw [LinearMap.mem_ker, sc'_g_hom]
  exact hx

/-- **Torsion-free homology from chains.** -/
theorem torsionFreeHomologySpace_of_chain
    (htf : ∀ m (x : ChainSpace ℤ c.Space (m + 2)), boundary ℤ _ (m + 1) x = 0 →
      ∀ k : ℕ, k ≠ 0 → (k : ℤ) • x ∈ LinearMap.range (boundary ℤ _ (m + 2)) →
        x ∈ LinearMap.range (boundary ℤ _ (m + 2))) :
    TorsionFreeHomologySpace c.Space := by
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  cases n with
  | zero => exact CWComplexes.singularHomology_zero_torsionFree x k hk hkx
  | succ m =>
    let e := homologyEquiv (c := c) m
    apply e.injective
    rw [map_zero]
    have hkx' : k • e x = 0 := by rw [← map_nsmul, hkx, map_zero]
    generalize e x = y at hkx' ⊢
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    rw [← Submodule.mkQ_apply, ← map_nsmul, Submodule.mkQ_apply,
      Submodule.Quotient.mk_eq_zero] at hkx'
    rw [Submodule.Quotient.mk_eq_zero]
    obtain ⟨a, ha⟩ := hkx'
    have hw : boundary ℤ c.Space (m + 1) w.val = 0 := by
      rw [← sc'_g_hom]
      exact w.property
    have ha' : boundary ℤ c.Space (m + 2) a = (k : ℤ) • w.val := by
      have := congrArg Subtype.val ha
      rw [toCycles_val, AddSubmonoidClass.coe_nsmul] at this
      rw [natCast_zsmul]
      exact this
    obtain ⟨b, hb⟩ := htf m w.val hw k hk ⟨a, ha'⟩
    exact ⟨b, Subtype.ext ((toCycles_val m b).trans hb)⟩

/-- **Torsion-free homology from a certificate**: every pair has coefficient `±1`. -/
theorem torsionFreeHomologySpace_of_cert {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    (hunit : ∀ L v a b, Block.pair L v a b ∈ C.blocks → v = 1 ∨ v = -1) :
    TorsionFreeHomologySpace c.Space :=
  torsionFreeHomologySpace_of_chain fun m x hx k hk hkx ↦
    mem_range_of_smul_mem_range h (fun v a b hB ↦ by
      rcases hunit _ v a b hB with rfl | rfl <;> simp) x hx (by exact_mod_cast hk) hkx

/-- **Torsion from a certificate**: a pair `∂ b = v a` at a level `k + 2` with `v ≠ ±1`, `v ≠ 0`,
gives a nonzero torsion class in `H_{k+1}`. -/
theorem not_torsionFreeHomologySpace_of_cert {C : Cert} {T : ℕ} (h : Cert.ok c C T = true)
    {k : ℕ} {v : ℤ} {a b : Cell} (hB : Block.pair (k + 2) v a b ∈ C.blocks)
    (hv : ¬(v = 1 ∨ v = -1)) : ¬TorsionFreeHomologySpace c.Space := fun htf ↦ by
  obtain ⟨hz, hzb, hunit⟩ := not_mem_range_of_pair (R := ℤ) h hB
  have hzb' : boundary ℤ c.Space (k + 2) (cycle ℤ (k + 3) b.z) = v • cycle ℤ (k + 2) a.z := by
    simpa using hzb
  let K := orderChainComplex ℤ c.Space
  let w : LinearMap.ker (K.sc' (k + 2) (k + 1) k).g.hom := ⟨cycle ℤ (k + 2) a.z, mem_ker_sc' hz⟩
  let x := (homologyEquiv (c := c) k).symm (Submodule.Quotient.mk w)
  have hx0 : x ≠ 0 := by
    intro hx
    have : Submodule.Quotient.mk
        (p := LinearMap.range (K.sc' (k + 2) (k + 1) k).moduleCatToCycles) w = 0 := by
      simpa [x] using congrArg (homologyEquiv (c := c) k) hx
    rw [Submodule.Quotient.mk_eq_zero] at this
    obtain ⟨y, hy⟩ := this
    have := hunit ⟨y, (toCycles_val k y).symm.trans (congrArg Subtype.val hy)⟩
    exact hv (by simpa [Int.isUnit_iff] using this)
  have hv0 : v ≠ 0 := (Block.ok_pair ((List.all_eq_true.mp (blocks_ok h)) _ hB)).1
  refine hx0 (htf.out (k + 1) x v.natAbs (Int.natAbs_ne_zero.mpr hv0) ?_)
  have hmk : v.natAbs • w ∈ LinearMap.range (K.sc' (k + 2) (k + 1) k).moduleCatToCycles := by
    rcases Int.natAbs_eq v with hv' | hv'
    · refine ⟨cycle ℤ (k + 3) b.z, Subtype.ext ?_⟩
      rw [toCycles_val, AddSubmonoidClass.coe_nsmul, hzb', ← natCast_zsmul]
      congr 1
    · refine ⟨-cycle ℤ (k + 3) b.z, Subtype.ext ?_⟩
      rw [toCycles_val, AddSubmonoidClass.coe_nsmul, map_neg, hzb', ← natCast_zsmul, ← neg_smul]
      congr 1
      omega
  change v.natAbs • (homologyEquiv (c := c) k).symm (Submodule.Quotient.mk w) = 0
  rw [← map_nsmul, ← Submodule.mkQ_apply, ← map_nsmul, Submodule.mkQ_apply,
    (Submodule.Quotient.mk_eq_zero _).mpr hmk, map_zero]

assert_standard_axioms torsionFreeHomologySpace_of_cert
assert_standard_axioms not_torsionFreeHomologySpace_of_cert

end TopologyByExample.FinitePoset.HomologyCert
