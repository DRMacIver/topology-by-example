/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorFanPoleCaps
public import TopologyByExample.Theorems.CantorFanProperties
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Spaces.Circle
import Mathlib.SetTheory.Cardinal.Free

/-!
# Loops in the suspension of a Cantor cube

For each coordinate of the cube a circle-valued map records that bit
on paths from one pole to the other. Appending a fixed return path
gives an injection of the cube into the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.CantorFan

variable {J : Type}

private def armPath (a : J → Bool) : Path (axis J true 0) (axis J true 1) where
  toFun t := join J true (a, t)
  continuous_toFun := (continuous_join J true).comp (continuous_const.prodMk continuous_id)
  source' := collapse J true a (fun _ ↦ false) ((width_zero _ _).mpr (.inl rfl))
  target' := collapse J true a (fun _ ↦ false) ((width_zero _ _).mpr (.inr ⟨rfl, rfl⟩))

private theorem circle_loop :
    ∃ p : Path (1 : Circle) 1, ¬p.Homotopic (Path.refl 1) := by
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  have : Nontrivial (FundamentalGroup Circle 1) := e.toEquiv.nontrivial
  obtain ⟨a, ha⟩ := exists_ne (1 : FundamentalGroup Circle 1)
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  refine ⟨p, fun hn ↦ ha ?_⟩
  exact congrArg FundamentalGroup.fromPath (hp.symm.trans (Path.Homotopic.Quotient.eq.mpr hn))

private theorem coordinate_map (j : J) (p : Path (1 : Circle) 1) :
    ∃ f : C(Space J true, Circle), ∀ a : J → Bool, ∀ t : I,
      f (armPath a t) = (if a j then p else Path.refl 1) t := by
  let F (b : Bool) : Path (1 : Circle) 1 := if b then p else Path.refl 1
  have hF : Continuous (fun b ↦ (F b).toContinuousMap) := continuous_of_discreteTopology
  let g : C((J → Bool) × I, Circle) :=
    ⟨fun z ↦ F (z.1 j) z.2,
      (hF.comp ((continuous_apply j).comp continuous_fst)).eval continuous_snd⟩
  let q : C((J → Bool) × I, Space J true) := ⟨_, continuous_join J true⟩
  have hq : IsQuotientMap q := quotient J true
  have hg : FactorsThrough g q := by
    rintro ⟨a, t⟩ ⟨b, u⟩ h
    have e : t = u := congrArg (height J true) h
    subst u
    change F (a j) t = F (b j) t
    by_cases hw : width true t = 0
    · rcases (width_zero _ _).mp hw with rfl | ⟨_, rfl⟩
      · rw [Path.source, Path.source]
      · rw [Path.target, Path.target]
    rw [slice_injective J true hw h]
  exact ⟨hq.lift g hg, fun a t ↦ DFunLike.congr_fun (hq.lift_comp g hg) (a, t)⟩

open Path.Homotopic.Quotient

private theorem arm_classes :
    Injective fun a : J → Bool ↦ mk (armPath a) := by
  intro a b h
  funext j
  obtain ⟨p, hp⟩ := circle_loop
  obtain ⟨f, hf⟩ := coordinate_map j p
  have hm : (f.comp (armPath a).toContinuousMap).HomotopicRel
      (f.comp (armPath b).toContinuousMap) {0, 1} :=
    (Path.Homotopic.Quotient.eq.mp h).map f
  have he (z : J → Bool) : f.comp (armPath z).toContinuousMap =
      (if z j then p else Path.refl 1).toContinuousMap := ContinuousMap.ext (hf z)
  rw [he, he] at hm
  cases ha : a j <;> cases hb : b j
  · rfl
  · rw [ha, hb] at hm
    exact (hp (Path.Homotopic.symm (show (Path.refl 1).Homotopic p from hm))).elim
  · rw [ha, hb] at hm
    exact (hp hm).elim
  · rfl

/-- The cube injects into the fundamental group of its suspension at the lower pole. -/
theorem suspension_cube_injection (J : Type) :
    ∃ f : (J → Bool) → FundamentalGroup (Space J true) (axis J true 0), Injective f := by
  let r := mk (armPath (fun _ : J ↦ false))
  refine ⟨fun a ↦ FundamentalGroup.fromPath ((mk (armPath a)).trans r.symm), ?_⟩
  intro a b e
  apply arm_classes
  have he := congrArg (fun z : FundamentalGroup (Space J true) (axis J true 0) ↦
    z.toPath.trans r) e
  change ((mk (armPath a)).trans r.symm).trans r = ((mk (armPath b)).trans r.symm).trans r at he
  simpa only [trans_assoc, symm_trans, trans_refl] using he

/-- With infinitely many coordinates the fundamental group at the lower pole is uncountable. -/
theorem suspension_fundamentalGroup_uncountable (J : Type) [Infinite J] :
    Uncountable (FundamentalGroup (Space J true) (axis J true 0)) := by
  obtain ⟨f, hf⟩ := suspension_cube_injection J
  constructor
  intro hc
  have : Countable (J → Bool) := hf.countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (J → Bool)
  have hs := hg.comp (invFun_surjective (Infinite.natEmbedding J).injective)
  obtain ⟨b, hb⟩ := exists_fixed_point_of_surjective _ hs Bool.not
  cases b <;> contradiction

/-- The suspension of an infinite Cantor cube fails finite generation at the lower pole. -/
theorem suspension_not_finitelyGeneratedFundamentalGroup (J : Type) [Infinite J] :
    ¬FinitelyGeneratedFundamentalGroupSpace (Space J true) := by
  intro h
  obtain ⟨α, hα, f, hf⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp
    (h.out (axis J true 0))
  exact (suspension_fundamentalGroup_uncountable J).not_countable hf.countable

end TopologyByExample.CantorFan
