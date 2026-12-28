/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.LongMixedTower.WideQSet
public import TopologyByExample.Forcing.NarrowColumns.ClosedStage
public import TopologyByExample.Forcing.NarrowColumns.Read

/-!
# Reflecting witnesses for codes in an iteration of length ω₃

A definable total relation on the subsets of `ω₁` admits a stage whose
subsets of `ω₁` are closed under choosing witnesses. We use the cofinality
of the stage to capture names for codes, each of size at most `ℵ₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel MillerReflect _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
  {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)

private theorem twice_res (hα : α ∈ I.L) (hβ : β ∈ α) (G : Set ZFSet.{u}) :
    I.res (I.res G α) β = I.res G β := by
  have hs := (I.L_ord.mem hα).isTransitive _ hβ
  have ha := trans I.L_mem hα
  ext p
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦
    ⟨⟨h.1, I.conds_mono (trans ha hβ) ha hs h.2⟩, h.2⟩⟩

include hG in
private theorem stageRead_mono (hα : α ∈ I.L) (hβ : β ∈ I.L) (h : α ∈ β)
    (x : ZFSet.{u}) (hx : I.StageRead
      (genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) α x) :
    I.StageRead (genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) β x := by
  have hK := I.isGeneric_stage hb hbf hα hG
  have hH := I.isGeneric_stage hb hbf hβ hG
  have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hH).carrier :=
    I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert_of_mem _ hα)
      ((I.L_ord.mem hβ).isTransitive _ h) hK hH (I.twice_res hβ h G)
  have h1 := aleph1In_mem (M := M.carrier)
  have ha : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨hxN, hxs⟩ := (mem_powersetIn (ha h1)).mp
    ((I.stageRead_iff hb hbf hG hα x).mp hx)
  exact (I.stageRead_iff hb hbf hG hβ x).mpr
    ((mem_powersetIn (hsub (ha h1))).mpr ⟨hsub hxN, hxs⟩)

/-- No `ω₁`-sized subset of `ω₃` is cofinal. -/
private theorem omegaOneBounded {N : Set ZFSet.{u}} [TransitiveModel N] {L : ZFSet.{u}}
    (hL : L = aleph3In N) (S) (hS : S ∈ N) (hi : HasInjectionIn N S (aleph1In N))
    (hs : S ⊆ L) : ∃ γ ∈ L, S ⊆ γ := by
  subst L
  have h3 : IsRegularCardinalIn N (aleph3In N) :=
    (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)).1
  have h13 : aleph1In N ∈ aleph3In N := alephNatIn_mem_of_lt (by decide : 1 < 3)
  obtain ⟨γ, hγ, h⟩ := regular_bound aleph3In_mem h3 h13 hS hi
    (P := fun x y ↦ x = y) (PureDelta0.eq 0 1).toDefinablePred
    (fun x hx ↦ ⟨x, hs hx, rfl⟩)
  refine ⟨γ, hγ, fun x hx ↦ ?_⟩
  obtain ⟨_, hh, rfl⟩ := h x hx
  exact hh

private theorem stageRead_cover (hL : I.L = aleph3In M.carrier)
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    (x) (hx : x ∈ powersetIn (M.extend _ hG).carrier (aleph1In M.carrier)) :
    ∃ α ∈ I.L, I.StageRead
      (genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) α x := by
  have h1 := aleph1In_mem (M := M.carrier)
  have ha : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨hxW, hxs⟩ := (mem_powersetIn (ha h1)).mp hx
  have hl : IsLimitOrdinal I.L := hL.symm ▸ isLimitOrdinal_of_isCardinalIn aleph3In_mem
    isCardinalIn_aleph3In (omega_subset_alephNatIn 3)
  obtain ⟨α, hα, hK, hxN⟩ := I.no_new_limit (ZFSet.mem_insert _ _) hc hl.2.1 hl.2.2
    h1 omega_subset_aleph1In (omegaOneBounded hL) hG h1 (hasInjectionIn_refl h1) hxW hxs
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact ⟨α, hα, (I.stageRead_iff hb hbf hG hα x).mpr
    ((mem_powersetIn (hsub h1)).mpr ⟨hxN, hxs⟩)⟩

private theorem stageRead_size (hW : I.W = aleph1In M.carrier)
    (hL : I.L = aleph3In M.carrier)
    (hg : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hcc : ∀ α, ∀ hα : α ∈ insert I.L I.L, HasCCC M.carrier (I.poset book hb hbf α hα))
    (α) (hα : α ∈ I.L) :
    ∃ B ∈ (M.extend _ hG).carrier, HasInjectionIn (M.extend _ hG).carrier B
      (aleph2In (M.extend _ hG).carrier) ∧ ∀ x, I.StageRead
        (genericSet (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) α x ↔ x ∈ B := by
  have hK := I.isGeneric_stage hb hbf hα hG
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hNW := I.stage_subset_final hb hbf hα hG
  have h1 := aleph1In_mem (M := M.carrier)
  refine ⟨_, hNW (powersetIn_mem (hMN h1)), ?_, I.stageRead_iff hb hbf hG hα⟩
  have hc := hcc _ (ZFSet.mem_insert_of_mem I.L hα)
  have hi := stage_power_le_aleph2 hW hL hg hα hc hK
  rw [ccc_aleph2In_eq M _ (hcc _ _) hG]
  obtain ⟨f, hf, hi⟩ := hi
  exact ⟨f, hNW hf, hi⟩

/-- Reflect a definable choice of witnesses for subsets of `ω₁` to an intermediate
extension. The parameters of the relation need only belong to the final model. -/
theorem exists_reflecting_stage (hW : I.W = aleph1In M.carrier)
    (hL : I.L = aleph3In M.carrier)
    (hg : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hcc : ∀ α, ∀ hα : α ∈ insert I.L I.L, HasCCC M.carrier (I.poset book hb hbf α hα))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 (M.extend _ hG).carrier R)
    (h : ∀ x ∈ powersetIn (M.extend _ hG).carrier (aleph1In M.carrier),
      ∃ y ∈ powersetIn (M.extend _ hG).carrier (aleph1In M.carrier), R x y) :
    ∃ α, ∃ hα : α ∈ I.L,
      ∀ x ∈ powersetIn (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier
        (aleph1In M.carrier),
        ∃ y ∈ powersetIn (M.extend _ (I.isGeneric_stage hb hbf hα hG)).carrier
          (aleph1In M.carrier), R x y := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hMW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hc := hcc I.L (ZFSet.mem_insert _ _)
  have hL' : I.L = aleph3In (M.extend _ hG).carrier :=
    hL.trans (ccc_alephNatIn_eq M _ hc hG 3).symm
  obtain ⟨α, hα, hl, hbound, hclose⟩ := exists_closed_stage hL'
    (powersetIn_mem (hMW h1)) (I.definable_stageRead hb hbf hG)
    (I.stageRead_size hb hbf hG hW hL hg hcc)
    (fun _ ha _ hb' ↦ I.stageRead_mono hb hbf hG ha hb')
    (I.stageRead_cover hb hbf hG hL hc) hd h
  have hK := I.isGeneric_stage hb hbf hα hG
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hNW := I.stage_subset_final hb hbf hα hG
  have hno (S) (hS : S ∈ M.carrier) (hi : HasInjectionIn M.carrier S (aleph1In M.carrier))
      (hs : S ⊆ α) : ∃ δ ∈ α, S ⊆ δ := by
    refine hbound S (hMW hS) ?_ hs
    rw [ccc_aleph1In_eq M _ hc hG]
    obtain ⟨f, hf, hfi⟩ := hi
    exact ⟨f, hMW hf, hfi⟩
  refine ⟨α, hα, fun x hx ↦ ?_⟩
  obtain ⟨hxN, hxs⟩ := (mem_powersetIn (hMN h1)).mp hx
  obtain ⟨β, hβ, hH, hxB⟩ := I.no_new_limit (ZFSet.mem_insert_of_mem I.L hα)
    (hcc _ _) hl.2.1 hl.2.2 h1 omega_subset_aleph1In hno hK h1 (hasInjectionIn_refl h1) hxN hxs
  have hβL := I.L_ord.isTransitive _ hα hβ
  have hx' : x ∈ (M.extend _ (I.isGeneric_stage hb hbf hβL hG)).carrier := by
    revert hxB hH
    rw [I.twice_res hα hβ G]
    exact fun _ hxB ↦ hxB
  have hMB : M.carrier ⊆ (M.extend _ (I.isGeneric_stage hb hbf hβL hG)).carrier :=
    subset_genericExtension _ (I.isGeneric_stage hb hbf hβL hG).one_mem
  obtain ⟨y, -, hy, hxy⟩ := hclose β hβ x
    ((mem_powersetIn (hMW h1)).mpr ⟨hNW hxN, hxs⟩)
    ((I.stageRead_iff hb hbf hG hβL x).mpr ((mem_powersetIn (hMB h1)).mpr ⟨hx', hxs⟩))
  exact ⟨y, (I.stageRead_iff hb hbf hG hα y).mp hy, hxy⟩

end TopologyByExample.Forcing.FSFrame

assert_standard_axioms TopologyByExample.Forcing.FSFrame.exists_reflecting_stage
