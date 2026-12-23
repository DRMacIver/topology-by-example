/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.TreePoset.Model

/-!
# A name of a power set

The power set of a set of the ground model in a generic extension has a canonical name. Its elements
are the sets of pairs of a name of a ground model element and a condition. The name is definable by
bounded formulas from the poset and from the power set of a large product, so that it belongs to
elementary submodels which contain these sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {θ N C A : ZFSet.{u}}

/-- The canonical names of the elements of `C`. -/
noncomputable def checks (o C : ZFSet.{u}) : ZFSet.{u} := dom (check o C)

theorem mem_checks {o e : ZFSet.{u}} : e ∈ checks o C ↔ ∃ x ∈ C, e = check o x := by
  rw [checks, mem_dom]
  constructor
  · rintro ⟨v, h⟩
    obtain ⟨x, hx, he⟩ := mem_check.mp h
    exact ⟨x, hx, (ZFSet.pair_inj.mp he).1⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨o, mem_check.mpr ⟨x, hx, rfl⟩⟩

/-- The names of elements of `C` form a set of the model. -/
theorem checks_mem {V : Set ZFSet.{u}} [TransitiveModel V] {o : ZFSet.{u}} (ho : o ∈ V)
    (hC : C ∈ V) : checks o C ∈ V := dom_mem (check_mem ho hC)

/-- The canonical name of the power set of `C`. -/
noncomputable def powName (V : Set ZFSet.{u}) [TransitiveModel V] (o C A : ZFSet.{u}) :
    ZFSet.{u} := ZFSet.prod (powersetIn V (ZFSet.prod (checks o C) A)) {o}

/-- The canonical name gives the power set in the extension. -/
theorem val_powName (hG : IsGeneric P G) (hC : C ∈ M.carrier) :
    val G (powName M.carrier P.one C P.P) = powersetIn (M.extend P hG).carrier C := by
  have h1 := P.one_mem
  have hE := checks_mem h1 hC
  have hEP := prod_mem hE P.P_mem
  have hCG : C ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hC
  ext y
  rw [mem_val, mem_powersetIn hCG]
  constructor
  · rintro ⟨ν, p, h, -, rfl⟩
    obtain ⟨hν, hνs⟩ := (mem_powersetIn hEP).mp (ZFSet.pair_mem_prod.mp h).1
    have hn : IsName P.P ν := isName_iff.mpr fun z hz ↦ by
      obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hνs hz)
      obtain ⟨x, -, rfl⟩ := mem_checks.mp he
      exact ⟨_, p, rfl, hp, isName_check P.one_mem_P x⟩
    refine ⟨⟨ν, hν, hn, rfl⟩, fun x hx ↦ ?_⟩
    obtain ⟨σ, p, h, -, rfl⟩ := mem_val.mp hx
    obtain ⟨x, hx, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hνs h)).1
    rwa [val_check hG.one_mem]
  · rintro ⟨⟨τ, hτ, hn, rfl⟩, hs⟩
    have hd := definable3_forcesMem P
    refine ⟨ZFSet.pairSep (fun e p ↦ ForcesMem P p e τ) (checks P.one C) P.P, P.one,
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hEP).mpr ⟨?_, fun z hz ↦ ?_⟩,
        ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem, ?_⟩
    · exact pairSep_mem (by zfdef [hd]) hE P.P_mem
    · obtain ⟨e, he, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨he, hp⟩
    · have ht {x : ZFSet.{u}} (hx : x ∈ C) :
          x ∈ val G τ ↔ ∃ p ∈ G, ForcesMem P p (check P.one x) τ := by
        have h := truth_mem hG (check_mem h1 (trans hC hx)) hτ (isName_check P.one_mem_P x) hn
        rwa [val_check hG.one_mem] at h
      ext x
      rw [mem_val]
      constructor
      · rintro ⟨e, p, h, hp, rfl⟩
        obtain ⟨he, -, h⟩ := pair_mem_pairSep.mp h
        obtain ⟨x, hx, rfl⟩ := mem_checks.mp he
        rw [val_check hG.one_mem]
        exact (ht hx).mpr ⟨p, hp, h⟩
      · intro hx
        obtain ⟨p, hp, h⟩ := (ht (hs hx)).mp hx
        exact ⟨_, p, pair_mem_pairSep.mpr ⟨mem_checks.mpr ⟨x, hs hx, rfl⟩, hG.subset hp, h⟩,
          hp, val_check hG.one_mem x⟩

/-- The canonical name is a name. -/
theorem isName_powName (hC : C ∈ M.carrier) :
    IsName P.P (powName M.carrier P.one C P.P) := isName_iff.mpr fun z hz ↦ by
  obtain ⟨ν, hν, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain rfl := ZFSet.mem_singleton.mp ho
  refine ⟨ν, _, rfl, P.one_mem_P, isName_iff.mpr fun z hz ↦ ?_⟩
  obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp
    (((mem_powersetIn (prod_mem (checks_mem P.one_mem hC) P.P_mem)).mp hν).2 hz)
  obtain ⟨x, -, rfl⟩ := mem_checks.mp he
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P x⟩

/-- An elementary submodel which contains the power set of a product contains the canonical name for
each smaller poset in the submodel. -/
theorem powName_in {V : Set ZFSet.{u}} [TransitiveModel V] {o B : ZFSet.{u}} (hm : Model V θ N)
    (ho : o ∈ N) (hE : checks o C ∈ N) (hB : powersetIn V (ZFSet.prod (checks o C) B) ∈ N)
    (hBV : B ∈ V) (hA : A ∈ N) (hAB : A ⊆ B) : powName V o C A ∈ N := by
  have hne : ∃ a, a ∈ N := ⟨_, ho⟩
  have hEA := prod_in hm hE hA
  have hEV := hm.trans hE
  have he : powersetIn V (ZFSet.prod (checks o C) A) =
      ZFSet.sep (fun x ↦ ∀ z ∈ x, z ∈ ZFSet.prod (checks o C) A)
        (powersetIn V (ZFSet.prod (checks o C) B)) := by
    ext x
    rw [mem_powersetIn (hm.trans hEA), ZFSet.mem_sep, mem_powersetIn (prod_mem hEV hBV)]
    refine ⟨fun h ↦ ⟨⟨h.1, fun z hz ↦ ?_⟩, fun z hz ↦ h.2 hz⟩, fun h ↦ ⟨h.1.1, fun z hz ↦ h.2 z hz⟩⟩
    obtain ⟨e, he, a, ha, rfl⟩ := ZFSet.mem_prod.mp (h.2 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨he, hAB ha⟩
  refine prod_in hm ?_ ?_
  · rw [he]
    exact sep_mem_model hm hB (by bdef hne)
  · exact hm.finite_mem ho (Set.finite_singleton o |>.subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ ho

end TopologyByExample.Forcing.RandomGuess
