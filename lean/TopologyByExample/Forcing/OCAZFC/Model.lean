/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OCAZFC.Reflect
public import TopologyByExample.Forcing.OpenColouring.NoTower
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.OpenColouring.Covers

/-!
# A model of the full Open Colouring Axiom with `MA(ℵ₁)` and `𝔠 = 2^{ℵ₁} = ℵ₂`

Start from a countable transitive model of `V = L` and iterate ccc orders with finite supports in
`ω₂` steps, along the bookkeeping of `exists_guessing_books`. Let `X` be a set of reals of the
extension which is not `σ`-`K₁`-homogeneous, listed in type `ω₂`. By guessing and reflection
there is a stage `α` at which the reals of `X` with index below `α` are not
`σ`-`K₁`-homogeneous, and the iteration adds an uncountable homogeneous subset of them there.

* `exists_iteration_ocaIn`: an iteration forcing the full axiom.
* `exists_ctm_oca_ma_aleph1`: the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel MillerReflect PartitionForcing

/-- The full Open Colouring Axiom holds in the extension by an iteration that guesses names and
adds homogeneous sets at the good stages. -/
theorem exists_iteration_ocaIn (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    (hD : DiamondStatIn M.carrier) :
    ∃ (book : ZFSet.{u}) (hBookM : book ∈ M.carrier)
      (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (iter₂ M hBookM hBookFunc) G),
        OCAIn (M.extend (iter₂ M hBookM hBookFunc) hG).carrier := by
  obtain ⟨tag, htag, htagf, maBook, hma, hmaf, ocaBook, hoca, hocaf, hMa, hguess⟩ :=
    exists_guessing_books hGCH hD
  obtain ⟨book, hBookM, hBookFunc, h0, h1⟩ :=
    exists_iteration M hGCH htag htagf hma hmaf hoca hocaf
  refine ⟨book, hBookM, hBookFunc, fun F hF α₀ hα₀ ↦ ?_, fun G hG ↦ ?_⟩
  · obtain ⟨α, hα, hαα, ht, hm⟩ := hMa F hF α₀ hα₀
    exact ⟨α, hα, hαα, (h0 α hα ht).trans hm⟩
  let P₂ := iter₂ M hBookM hBookFunc
  let MG := (M.extend P₂ hG).carrier
  have hccc : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)
  have hSub : M.carrier ⊆ MG := subset_genericExtension P₂ hG.one_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have h2G : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M P₂ hccc hG
  have hW : ZFSet.omega.{u} ∈ MG := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ MG := prod_mem hW hW
  intro X hX hXs B hB hBs hsymm
  by_cases hσ : OCASigmaK1HomIn MG X B
  · exact Or.inr hσ
  left
  -- enumerate the set of reals
  obtain ⟨x₀, hx₀⟩ : ∃ x, x ∈ X := by
    by_contra hno
    push Not at hno
    exact hσ (oca_sigmaK1HomIn_of_isCountableIn hX
      (hasInjectionIn_of_subset hX fun x hx ↦ (hno x hx).elim))
  have hPi : HasInjectionIn M.carrier P₂.P (aleph2In M.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M.carrier)
  obtain ⟨hc, -, -⟩ := ccc_aleph2_poset_cardinal_bounds M P₂ hccc hPi hGCH hG
  have hXi : HasInjectionIn MG X (aleph2In MG) := by
    refine hasInjectionIn_trans hX (powersetIn_mem hWW) aleph2In_mem
      (hasInjectionIn_of_subset hX fun x hx ↦ ?_)
      (hasInjectionIn_trans (powersetIn_mem hWW) (powersetIn_mem hW) aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hc)
    obtain ⟨hxM, hxf⟩ := (mem_funsIn hW hW).mp (hXs hx)
    exact (mem_powersetIn hWW).mpr ⟨hxM, hxf.1⟩
  obtain ⟨xE, hxE, hxEf, hxEs⟩ := hasSurjectionIn_of_hasInjectionIn hX aleph2In_mem hx₀ hXi
  rw [h2G] at hxEf hxEs
  have hxfun := isFunction_of_isFunc hxEf
  have hran : ran xE = X := ZFSet.ext fun x ↦ by
    rw [mem_ran]
    constructor
    · rintro ⟨i, hi⟩
      exact (ZFSet.pair_mem_prod.mp (hxEf.1 hi)).2
    · intro hx
      obtain ⟨i, -, hi⟩ := hxEs x hx
      exact ⟨i, hi⟩
  have hxf : ZFSet.IsFunc (aleph2In M.carrier) (omegaFunsIn MG) xE := ⟨fun p hp ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hxEf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hXs hx⟩, hxEf.2⟩
  -- names, the bound and the guess
  obtain ⟨τ, hτ, τB, hτB, b, hb, hbf, hτv, hτBv, p₁, hp₁, hforce⟩ :=
    exists_bounding_condition hG hxE hxf hB hBs hsymm (by rw [hran]; exact hσ)
  have hpP : p₁ ∈ fsDomain M.carrier (aleph2In M.carrier) := hG.subset hp₁
  have hτM := ((mem_ocaNames (prod_mem h2 (prod_mem omega_mem omega_mem))).mp hτ).1
  obtain ⟨α, hα, hαb, hcl, ht, e, he, hef, hes, τX, hτX, hbk, hXs'⟩ :=
    hguess p₁ hpP τ hτ τB hτB (OCAClosed M.carrier b τ p₁ τB)
      (definable2_ocaClosed hb hτM (TransitiveModel.trans (fsDomain_mem h2) hpP)
        (TransitiveModel.trans ocaNamesB_mem hτB))
      (closed_cofinal (gchIn_implies_chIn hGCH) hb hbf hτ hpP hτB)
      (fun _ _ _ _ _ hz hyz h ↦ closed_mono hz hyz h)
  obtain ⟨hpα, hXα, hBα⟩ := stage_supports hα hαb hcl hτ hτB hpP hef hXs'
  have hstage := h1 α hα ht p₁ hpα τX hτX τB hτB hbk hXα hBα
    (fun K hK hpK ↦ not_sigmaK1HomIn_stage hα hαb hcl hbf hpP hforce hef hes hτX hXs'
      hpα hXα hBα K hK hpK) G hG hp₁
  -- the reals listed before the stage
  have h1M := aleph1In_mem (M := M.carrier)
  have hαs : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα
  have hen {ξ} (hξ : ξ ∈ aleph1In M.carrier) : apply e ξ ∈ aleph2In M.carrier :=
    hαs (apply_mem_codomain hef hξ)
  have heG := hSub he
  have hd : Definable2 MG (fun ξ x ↦ ∃ i ∈ MG, ZFSet.pair ξ i ∈ e ∧ ZFSet.pair i x ∈ xE) := by
    zfdef
  obtain ⟨xA, hxA, hxAf, hxAs⟩ := exists_selector_of_definable (hSub h1M)
    (funsIn_mem hW hW) hd fun ξ hξ ↦ ⟨apply xE (apply e ξ), apply_mem_codomain hxf (hen hξ),
      apply e ξ, hSub (TransitiveModel.trans h2 (hen hξ)), (pair_mem_iff_eq_apply hef hξ).mpr rfl,
      (pair_mem_iff_eq_apply hxf (hen hξ)).mpr rfl⟩
  have hxAv {ξ} (hξ : ξ ∈ aleph1In M.carrier) : apply xA ξ = apply xE (apply e ξ) := by
    obtain ⟨i, -, hi, hx⟩ := hxAs ξ hξ
    obtain rfl := (pair_mem_iff_eq_apply hef hξ).mp hi
    exact (pair_mem_iff_eq_apply hxf (hen hξ)).mp hx
  obtain ⟨H, hH, hHs, hHu, hHh⟩ := hstage xA hxA hxAf fun ξ hξ n hn m hm ↦ by
    have hk := ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩
    rw [hxAv hξ, ← hτv _ (hen hξ) _ hk, mem_ocaVal, mem_ocaVal, hXs' ξ hξ _ hk,
      and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩),
      and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hen hξ, hk⟩)]
  refine ⟨H, hH, fun x hx ↦ ?_, hHu, fun x hx y hy hxy ↦ hτBv ▸ hHh x hx y hy hxy⟩
  obtain ⟨ξ, hξx⟩ := mem_ran.mp (hHs hx)
  have hξ := (ZFSet.pair_mem_prod.mp (hxAf.1 hξx)).1
  rw [(pair_mem_iff_eq_apply hxAf hξ).mp hξx, hxAv hξ]
  exact apply_mem_codomain hxEf (hen hξ)

/-- **The full Open Colouring Axiom with Martin's axiom.** A countable transitive model of ZFC
satisfies the full Open Colouring Axiom, `MA(ℵ₁)` and `𝔠 = 2^{ℵ₁} = ℵ₂`, satisfies `2^𝔠 < ℵ_ω`, and
has no NSV tower. -/
theorem exists_ctm_oca_ma_aleph1 :
    ∃ N : CTM.{u}, OCAIn N.carrier ∧ MartinAxiomAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧ ¬ ExistsNSVTowerIn N.carrier := by
  obtain ⟨M, hL, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hhit, hoca⟩ :=
    exists_iteration_ocaIn M hGCH (diamondStatIn_of_satisfies_axL hL)
  let P₂ := iter₂ M hBookM hBookFunc
  obtain ⟨G, hG, -⟩ := exists_generic M P₂ P₂.one_mem_P
  let N := M.extend P₂ hG
  have : TransitiveModel N.carrier := N.model
  have hccc : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)
  have hMA : MartinAxiomAleph1In N.carrier :=
    fsIter_satisfies_MA_aleph1 M hBookM hBookFunc hhit hG
  have hCH : ¬ CHIn N.carrier := fun h ↦
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
      (chIn_implies_towerNumberEqAleph1In h)
  have h2c : HasInjectionIn N.carrier (aleph2In N.carrier)
      (TransitiveModel.powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨hc2, hp2, hpc⟩ := ccc_aleph2_poset_cardinal_bounds M P₂ hccc
    (hasInjectionIn_fsDomain_aleph2 (M := M.carrier)) hGCH hG
  exact ⟨N, hoca G hG, hMA, ⟨h2c, hc2⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      hp2 h2c, hpc,
    ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
      (ocaIn_implies_ocaAleph1In (hoca G hG)) hMA⟩

end TopologyByExample.Forcing.OCAZFC
