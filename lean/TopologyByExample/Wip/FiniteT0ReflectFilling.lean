/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.LocallyFiniteComparison
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reflecting singular fillings into order chains on locally finite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set

universe u

namespace TopologyByExample.OrderHomologyR

variable (R : Type) [CommRing R]

private theorem reflect_boundary {S T : ShortComplex (ModuleCat.{u} R)} (φ : S ⟶ T)
    (h : ShortComplex.QuasiIso φ) (c : S.X₂) (hc : S.g c = 0)
    (hb : φ.τ₂ c ∈ LinearMap.range T.f.hom) : c ∈ LinearMap.range S.f.hom := by
  have := (ShortComplex.quasiIso_iff φ).mp h
  let z := S.moduleCatCyclesIso.inv ⟨c, hc⟩
  have hz : S.iCycles z = c := S.moduleCatCyclesIso_inv_iCycles_apply ⟨c, hc⟩
  have he : S.homologyπ z = 0 := by
    apply (ModuleCat.mono_iff_injective (ShortComplex.homologyMap φ ≫ T.homologyι)).mp
      inferInstance
    rw [map_zero, ← ConcreteCategory.comp_apply, ShortComplex.π_homologyMap_ι]
    simpa only [ConcreteCategory.comp_apply, hz] using
      (T.moduleCat_pOpcycles_eq_zero_iff _).mpr hb
  apply (S.moduleCat_pOpcycles_eq_zero_iff _).mp
  have eq := congrArg (fun a ↦ S.homologyι a) he
  rw [map_zero, ← ConcreteCategory.comp_apply, ShortComplex.homology_π_ι] at eq
  simpa only [ConcreteCategory.comp_apply, hz] using eq

variable {P : Type u} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]

theorem reflect_finite [Finite P] (n : ℕ) (x : ChainSpace R P (n + 2))
    (hx : boundary R P (n + 1) x = 0) (b : ConcreteChain R P (n + 2))
    (hb : concreteBoundary R P (n + 1) b = compareChain R P (n + 1) x) :
    x ∈ LinearMap.range (boundary R P (n + 2)) := by
  have := quasiIso_comparison R P
  have h := (quasiIsoAt_iff' (comparison R P) (n + 2) (n + 1) n (by simp) (by simp)).mp
    inferInstance
  obtain ⟨y, hy⟩ := reflect_boundary R _ h x (by
    change (orderChainComplex R P).d (n + 1) n x = 0
    rwa [orderChainComplex_d]) ⟨b, by
      change (concreteSingularChainComplex R P).d (n + 2) (n + 1) b =
        (comparison R P).f (n + 1) x
      rwa [concreteSingularChainComplex_d_succ, comparison_f]⟩
  refine ⟨y, ?_⟩
  change (orderChainComplex R P).d (n + 2) (n + 1) y = x at hy
  rwa [orderChainComplex_d] at hy

/-- A finite order cycle embedded in a locally finite space bounds there if
singular homology vanishes in its degree. The finite subspace in which we
apply comparison includes both the given cycle and a singular filling. -/
theorem fill_embedded (hfin : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (n : ℕ) [Subsingleton (SingularHomology R P (n + 1))]
    {A : Type u} [PartialOrder A] [Finite A] (e : A ↪o P)
    (x : ChainSpace R A (n + 2)) (hx : boundary R A (n + 1) x = 0) :
    mapChainSpace R e (n + 2) x ∈ LinearMap.range (boundary R P (n + 2)) := by
  classical
  obtain ⟨b, hb⟩ := FiniteT0.exists_boundary_of_subsingleton R n
    (compareChain R P (n + 1) (mapChainSpace R e (n + 2) x)) (by
      rw [← LinearMap.comp_apply, concreteBoundary_comp_compareChain, LinearMap.comp_apply,
        boundary_mapChainSpace, hx, map_zero, map_zero])
  choose V hVo hxV hVf using hfin
  let K := ⋃ s ∈ b.support, range s
  have hK : IsCompact K :=
    b.support.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo fun y _ ↦ mem_iUnion.mpr ⟨y, hxV y⟩
  let W := range e ∪ ⋃ y ∈ t, V y
  let : Finite W := ((finite_range e).union
    (t.finite_toSet.biUnion fun y _ ↦ hVf y)).to_subtype
  let f : A ↪o W := e.codRestrict W fun a ↦ Or.inl (mem_range_self a)
  let i := OrderHomology.inclSub W
  let j : C(W, P) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨b', hb'⟩ := FiniteT0.exists_chain_subtype R W b fun s hs _ hz ↦
    Or.inr (ht (mem_iUnion₂.mpr ⟨s, hs, hz⟩))
  have hinj : Function.Injective (concreteMapChain R j (n + 1)) :=
    Finsupp.mapDomain_injective fun s s' h ↦ ContinuousMap.ext fun t ↦
      Subtype.val_injective (DFunLike.congr_fun h t)
  have eq : f.trans i = e := by ext; rfl
  obtain ⟨y, hy⟩ := reflect_finite R n (mapChainSpace R f (n + 2) x)
    (by rw [boundary_mapChainSpace, hx, map_zero]) b' (by
      apply hinj
      erw [← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply,
        ← LinearMap.comp_apply (concreteMapChain R j (n + 1)), ← compareChain_naturality R i
          continuous_subtypeVal, LinearMap.comp_apply,
        ← LinearMap.comp_apply (mapChainSpace R i (n + 2)), mapChainSpace_comp, eq]
      exact (congrArg (concreteBoundary R P (n + 1)) hb').trans hb)
  refine ⟨mapChainSpace R i (n + 3) y, ?_⟩
  rw [boundary_mapChainSpace, hy, ← LinearMap.comp_apply, mapChainSpace_comp, eq]

assert_standard_axioms fill_embedded

end TopologyByExample.OrderHomologyR
