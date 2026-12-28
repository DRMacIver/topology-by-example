/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.NoNewReals.Codes
public import TopologyByExample.Forcing.NoNewReals.Run
public import TopologyByExample.Forcing.NoNewReals.Transfer
import Mathlib.Data.Set.Finite.Range
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Comparing codes in two generic extensions

Let two generic filters have a common element in each dense set of the submodel `K`. The codes of
the members of level `δ` of a promise in the first extension are a valid set of branches for the
corresponding promise in the second extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
variable {θ θ' B C K N Z a c d e s t x y α δ ζ τ 𝒴 : ZFSet.{u}}

/-- The generic filters have a common element in each dense set of `K`. -/
@[expose] def Agree (P : ForcingPoset M.carrier) (K : ZFSet.{u}) (G G' : Set ZFSet.{u}) : Prop :=
  ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ G ∧ u ∈ G'

/-- Agreement is symmetric. -/
theorem Agree.symm (h : Agree P K G G') : Agree P K G' G := fun D hD hs hd ↦ by
  obtain ⟨u, hu, h₁, h₂⟩ := h D hD hs hd
  exact ⟨u, hu, h₂, h₁⟩

/-- The branches described by the codes for `ζ` in `𝒴`. -/
@[expose] def branches (V : Set ZFSet.{u}) [TransitiveModel V] (G : Set ZFSet.{u})
    (b ζ 𝒴 : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ B, ZFSet.pair ζ B ∈ 𝒴 ∧ Ev G B t) (finSubsetsIn V (ZFSet.prod (trees V) b))

section Agree

variable (hS : Setting P C) (hK : Base P C θ K) (hG : IsGeneric P G) (hqK : GenFor P K G)
  (hG' : IsGeneric P G') (hqK' : GenFor P K G') (ha : Agree P K G G')

include hK hG hG' ha

/-- Bounded properties of names in the submodel agree. -/
theorem Base.transfer {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ names P K) :
    R (envOfList (l.map (val G))) ↔ R (envOfList (l.map (val G'))) :=
  NoNewReals.transfer hK.model hK.P_mem hK.le_mem hK.pow hG hG' ha hR l
    (fun x hx ↦ (mem_names.mp (hl x hx)).1) fun x hx ↦ (mem_names.mp (hl x hx)).2

omit hG hG' ha in
/-- Check names of elements of the submodel. -/
theorem Base.check_mem (hx : x ∈ K) : check P.one x ∈ names P K :=
  mem_names.mpr ⟨hK.model.check_mem hK.one_mem hx, isName_check P.one_mem_P x⟩

include hS

/-- Being used agrees. -/
theorem Base.used_iff (hζ : ζ ∈ names P K) : Used (conds (M.extend P hG).carrier) (val G ζ) ↔
    Used (conds (M.extend P hG').carrier) (val G' ζ) := by
  have h := hK.transfer hG hG' ha (pureDelta0_used 0 1) [C, ζ] (by
    simpa [hζ] using mem_names.mpr ⟨hK.name_mem, hS.name⟩)
  rw [← hS.val_eq G hG, ← hS.val_eq G' hG']
  exact h

include hqK hqK'

/-- **Validity.** The codes for the first extension give a valid set in the second one. -/
theorem valid_branches (hζ : ζ ∈ names P K)
    (hu : Used (conds (M.extend P hG').carrier) (val G' ζ))
    (h𝒴 : ∀ ζ B, ZFSet.pair ζ B ∈ 𝒴 ↔ ζ ∈ names P K ∧
      B ∈ finSubsetsIn M.carrier (ZFSet.prod (names P K) (binPairs M.carrier)) ∧
        IsCode (M.extend P hG).carrier G (Model.height M.carrier K) ζ B) :
    Valid (M.extend P hG').carrier (genericSubmodel P K G') (Model.height M.carrier K) (val G' ζ)
      (branches (M.extend P hG').carrier G' (binPairs M.carrier) ζ 𝒴) := by
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
  have hKG := hK.extend hS hG hqK
  have hKG' := hK.extend hS hG' hqK'
  set δ := Model.height M.carrier K
  have hδ : δ ∈ aleph1In (M.extend P hG).carrier := by
    rw [hS.aleph1 G hG]
    exact hK.model.height_mem
  have hδM := TransitiveModel.trans aleph1In_mem hK.model.height_mem
  have hAM : names P K ∈ M.carrier := by
    exact sep_mem_of_definable (definable1_isName P.P_mem) hK.model.elem.1
  have hZ := ((hK.used_iff hS hG hG' ha hζ).mpr hu)
  have hZp := hZ.mem_proms
  have hZp' := hu.mem_proms
  intro s' hs' α hα hαs
  obtain ⟨σ, hσK, hσn, rfl⟩ := (mem_genericSubmodel_iff P hG'.one_mem).mp hs'
  have hσ := mem_names.mpr ⟨hσK, hσn⟩
  have hαK := (ZFSet.mem_inter.mp hα).1
  have hαs₀ : ZFSet.pair α (val G σ) ∈ val G ζ := by
    have h := (hK.transfer hG hG' ha (PureDelta0.pair_mem 0 1 2) [check P.one α, σ, ζ]
      (by simpa [hσ, hζ] using hK.check_mem hαK)).mpr
    simp only [List.map_cons, val_check hG.one_mem, val_check hG'.one_mem] at h
    exact h hαs
  obtain ⟨-, hZs, hZi⟩ := mem_proms.mp hZp
  obtain ⟨hα1, hsf⟩ := ZFSet.pair_mem_prod.mp (hZs hαs₀)
  obtain ⟨t, ht, htZ, hts⟩ := (hZi α hα1 _ hsf hαs₀).2 δ hδ
    ((isOrdinal_aleph1In.mem hδ).isTransitive _ hα)
  have hsG : val G σ ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hσK, hσn, rfl⟩
  have hsub := hKG.countable_subset hsG (isCountableIn_of_isFiniteIn (hKG.trans hsG)
    (isFiniteIn_of_finite (hKG.trans hsG) (mem_fins.mp hsf).2))
  -- the codes of the elements of `t`
  have hcode (c : {c // c ∈ t}) : ∃ τ x y, τ ∈ names P K ∧ x ∈ binPairs M.carrier ∧
      c = ZFSet.pair (val G τ) x ∧ ZFSet.pair (val G τ) y ∈ val G σ ∧ y ∈ K ∧ y ⊆ x := by
    obtain ⟨d, hd, T, y, rfl, _, x, hc, rfl, hyx⟩ := hts c c.property
    obtain ⟨hT, hy⟩ := hK.node hS hG hqK ((mem_fins.mp hsf).1 hd) (hsub hd)
    obtain ⟨τ, hτK, hτn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hT
    have hcn := pair_mem_nodes.mp (hc ▸ (mem_fins.mp ht).1 c.property)
    exact ⟨τ, x, y, mem_names.mpr ⟨hτK, hτn⟩, hS.tree_mem hG hcn.1 hcn.2, hc, hd, hy, hyx⟩
  choose τ x y hτ hx hc hy hyK hyx using hcode
  have hfin : Finite {c // c ∈ t} := (mem_fins.mp ht).2.to_subtype
  obtain ⟨B, hBM, -, hB⟩ := exists_isFiniteIn_of_finite (M := M.carrier)
    (Set.finite_range fun c ↦ ZFSet.pair (τ c) (x c)) (by
      rintro _ ⟨c, rfl⟩
      exact pair_mem (TransitiveModel.trans hAM (hτ c)) (TransitiveModel.trans binPairs_mem (hx c)))
  have hMV {z} (hz : z ∈ M.carrier) : z ∈ (M.extend P hG').carrier :=
    subset_genericExtension P hG'.one_mem hz
  have hx' (c) : x c ∈ (M.extend P hG').carrier :=
    hMV (TransitiveModel.trans binPairs_mem (hx c))
  obtain ⟨t', ht'V, -, ht'⟩ := exists_isFiniteIn_of_finite (M := (M.extend P hG').carrier)
    (Set.finite_range fun c ↦ ZFSet.pair (val G' (τ c)) (x c)) (by
      rintro _ ⟨c, rfl⟩
      exact pair_mem ⟨_, TransitiveModel.trans hAM (hτ c), (mem_names.mp (hτ c)).2, rfl⟩ (hx' c))
  have hBf : B ∈ finSubsetsIn M.carrier (ZFSet.prod (names P K) (binPairs M.carrier)) := by
    refine (mem_finSubsetsIn_iff (prod_mem hAM binPairs_mem)).mpr ⟨fun b hb ↦ ?_,
      (Set.finite_range _).subset fun b hb ↦ (hB b).mp hb⟩
    obtain ⟨c, rfl⟩ := (hB b).mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨hτ c, hx c⟩
  have hBt : Ev G B t := fun c ↦ by
    constructor
    · intro h
      exact ⟨_, _, (hB _).mpr ⟨⟨c, h⟩, rfl⟩, hc ⟨c, h⟩⟩
    · rintro ⟨τ', x', h, rfl⟩
      obtain ⟨c, h⟩ := (hB _).mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hc c ▸ c.property
  have hBt' : Ev G' B t' := fun c ↦ by
    rw [ht']
    constructor
    · rintro ⟨c, rfl⟩
      exact ⟨_, _, (hB _).mpr ⟨c, rfl⟩, rfl⟩
    · rintro ⟨τ', x', h, rfl⟩
      obtain ⟨c, h⟩ := (hB _).mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨c, rfl⟩
  have hsf' := (ZFSet.pair_mem_prod.mp ((mem_proms.mp hZp').2.1 hαs)).2
  have hy' (c) : ZFSet.pair (val G' (τ c)) (y c) ∈ val G' σ := by
    have h := (hK.transfer hG hG' ha (PureDelta0.pair_mem 0 1 2) [τ c, check P.one (y c), σ]
      (by simpa [hσ, hτ c] using hK.check_mem (hyK c))).mp
    simp only [List.map_cons, val_check hG.one_mem, val_check hG'.one_mem] at h
    exact h (hy c)
  have hT' (c) : val G' (τ c) ∈ trees (M.extend P hG').carrier :=
    (pair_mem_nodes.mp ((mem_fins.mp hsf').1 (hy' c))).1
  refine ⟨t', ZFSet.mem_sep.mpr ⟨(mem_finSubsetsIn_iff (prod_mem trees_mem
    (hMV binPairs_mem))).mpr ⟨fun b hb ↦ ?_,
      (Set.finite_range _).subset fun b hb ↦ (ht' b).mp hb⟩, B,
        (h𝒴 ζ B).mpr ⟨hζ, hBf, t, ht, hBt, htZ, hZ⟩, hBt'⟩, fun b hb ↦ ?_, fun b hb ↦ ?_⟩
  all_goals obtain ⟨c, rfl⟩ := (ht' b).mp hb
  · exact ZFSet.pair_mem_prod.mpr ⟨hT' c, hx c⟩
  · have hcn := pair_mem_nodes.mp (hc c ▸ (mem_fins.mp ht).1 c.property)
    have hTt := (mem_trees.mp hcn.1).2
    have hd : dom (x c) = δ := lev_pair.mp (hc c ▸ isPromise_level hZp htZ c.property)
    refine ⟨_, _, rfl, hT' c, tree_isFunction hTt hcn.2, hd, fun γ hγ ↦ ?_⟩
    have hγK := (ZFSet.mem_inter.mp hγ).1
    obtain ⟨z, hz, hzd, hzx⟩ := exists_restrict hTt hcn.2
      (isOrdinal_aleph1In.isTransitive _ hδ hγ)
        (hd ▸ (isOrdinal_aleph1In.mem hδ).isTransitive _ hγ)
    have hTK : val G (τ c) ∈ genericSubmodel P K G := (mem_genericSubmodel_iff P hG.one_mem).mpr
      ⟨_, (mem_names.mp (hτ c)).1, (mem_names.mp (hτ c)).2, rfl⟩
    have hzK := hK.ground hG hqK (level_subset hKG hcn.1 hTK hz (hzd ▸ hK.sub hG hγK)) hK.pairs
      (hS.tree_mem hG hcn.1 hz)
    refine ⟨z, ?_, hzd, hzx⟩
    have h := (hK.transfer hG hG' ha (PureDelta0.mem 0 1) [check P.one z, τ c]
      (by simpa [hτ c] using hK.check_mem hzK)).mp
    simp only [List.map_cons, val_check hG.one_mem, val_check hG'.one_mem] at h
    exact h hz
  · exact ⟨_, hy' c, nodeLe_pair.mpr ⟨rfl, hyx c⟩⟩

end Agree

end TopologyByExample.Forcing.NoNewReals
