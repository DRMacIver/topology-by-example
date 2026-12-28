/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.NowhereDense
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.CantorSpace.NullCodes
import TopologyByExample.Forcing.CantorSpace.Rothberger
import TopologyByExample.Forcing.CantorSpace.Sierpinski
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Reals

/-!
# Cardinals from the slalom property

If `V` satisfies CH and `W` is an extension with the same `ω₁` and the slalom property, then
`𝔡 = ℵ₁` and `non(ℳ) = ℵ₁` hold in `W`, and there is a Luzin set in `W`. The functions of `V`
dominate, and each Luzin set of `V` stays a Luzin set, because every closed nowhere dense set of `W`
is contained in one coded in `V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- The slalom property over a model of CH gives `𝔡 = ℵ₁`. -/
theorem Slalom.dominatingNumberEqAleph1In (hVW : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) (hs : Slalom V W) : DominatingNumberEqAleph1In W := by
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem)
    aleph1In_mem (rnd_hasInjectionIn_omegaFunsIn_powerset (M := V)) hCH
  refine ⟨omegaFunsIn V, hVW omegaFunsIn_mem, ⟨i, hVW hi, h1 ▸ hinj⟩, fun f hf ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨h, hf⟩ := mem_omegaFunsIn.mp hf
    exact mem_omegaFunsIn.mpr ⟨hVW h, hf⟩
  · obtain ⟨g, hg, hfg⟩ := hs.dominated hf
    exact ⟨g, hg, ∅, ZFSet.omega_zero, fun n hn _ ↦ (isOrdinal_omega.mem
      (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn)).isTransitive _ (hfg n hn)⟩

/-- An uncountable set of the ground model stays uncountable if `ω₁` is preserved. -/
theorem not_isCountableIn_of_aleph1_eq (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) {X : ZFSet.{u}}
    (hX : X ∈ V) (h : ¬ IsCountableIn V X) : ¬ IsCountableIn W X := fun hc ↦ by
  obtain ⟨e, he, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX h
  exact not_isCountableIn_aleph1In (M := W) (hasInjectionIn_trans aleph1In_mem (hVW hX) omega_mem
    ⟨e, hVW he, h1.symm ▸ hi⟩ hc)

theorem cantorRealsIn_mono (hVW : V ⊆ W) : cantorRealsIn V ⊆ cantorRealsIn W := fun _ hx ↦
  let ⟨h, hx⟩ := mem_cantorRealsIn.mp hx
  mem_cantorRealsIn.mpr ⟨hVW h, hx⟩

/-- **Luzin sets.** Each Luzin set of the ground model stays a Luzin set in an extension with the
same `ω₁` and the slalom property. -/
theorem Slalom.preserves_luzinSet (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) (hs : Slalom V W)
    {L : ZFSet.{u}} (hL : L ∈ V) (hLc : ¬ IsCountableIn V L) (hLs : L ⊆ cantorRealsIn V)
    (hLn : ∀ T ∈ V, IsNowhereDenseTree T →
      IsCountableIn V (ZFSet.sep (fun x ↦ InTreeBody x T) L)) :
    L ∈ W ∧ ¬ IsCountableIn W L ∧ L ⊆ cantorRealsIn W ∧ ∀ T ∈ W, IsNowhereDenseTree T →
      IsCountableIn W (ZFSet.sep (fun x ↦ InTreeBody x T) L) := by
  refine ⟨hVW hL, not_isCountableIn_of_aleph1_eq hVW h1 hL hLc,
    fun _ hx ↦ cantorRealsIn_mono hVW (hLs hx), fun T hT hn ↦ ?_⟩
  obtain ⟨T', hT', hn', hTT⟩ := hs.exists_nowhereDense hVW hT hn
  obtain ⟨f, hf, hi⟩ := hLn T' hT' hn'
  exact isCountableIn_of_subset (sep_inTreeBody_mem (hVW hL) hT) (hVW (sep_inTreeBody_mem hL hT'))
    (fun x hx ↦ ZFSet.mem_sep.mpr ((ZFSet.mem_sep.mp hx).imp_right (hTT x))) ⟨f, hVW hf, hi⟩

/-- The slalom property over a model of CH gives a Luzin set. -/
theorem Slalom.existsLuzinSetIn (hVW : V ⊆ W) (hCH : CHIn V) (h1 : aleph1In W = aleph1In V)
    (hs : Slalom V W) : ExistsLuzinSetIn W :=
  let ⟨L, hL, hLc, hLs, hLn⟩ := chIn_implies_existsLuzinSetIn hCH
  ⟨L, hs.preserves_luzinSet hVW h1 hL hLc hLs hLn⟩

/-- The slalom property over a model of CH gives `non(ℳ) = ℵ₁`. -/
theorem Slalom.meagreUniformityEqAleph1In (hsub : V ⊆ W) (hCH : CHIn V)
    (h1 : aleph1In W = aleph1In V) (hs : Slalom V W) : MeagreUniformityEqAleph1In W :=
  existsLuzinSetIn_implies_meagreUniformityEqAleph1In (hs.existsLuzinSetIn hsub hCH h1)

end TopologyByExample.Forcing.PartitionForcing
