/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Book
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.MixedIteration.Order

/-!
# Orbit comparisons with a proposed name as input

Reading a translate of the incoming filter uses the stage types and
the tables of codes. It does not use the list of proposed names.
Consequently the comparison at a given stage only inspects one entry
of that list. We can supply the entry as an input to a book rule.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel TreePoset MixedTower MixedTower.Orbit IndependentSplitting FSFrame

variable {M : CTM.{u}} {V : Set ZFSet.{u}} {c : Config.{u}}

/-- Only the proposed name changes, leaving the layout and stage types intact. -/
def propose (c : Config.{u}) (α F : ZFSet.{u}) : Config.{u} :=
  { c with raw := {ZFSet.pair (ZFSet.sUnion α) F} }

private theorem proposal (c : Config.{u}) (α F : ZFSet.{u}) :
    (propose c α F).proposal α = F := by
  refine apply_eq_of_mem ?_ (ZFSet.mem_singleton.mpr rfl)
  constructor
  · intro p hp
    exact ⟨_, _, ZFSet.mem_singleton.mp hp⟩
  exact fun _ _ _ hx hy ↦
    (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).2

/-- With the same proposed name at this stage, the comparisons coincide. -/
theorem free_propose (c : Config.{u}) (raw α G O i j : ZFSet.{u}) :
    Free V (propose c α (apply raw (ZFSet.sUnion α))).pack α G O i j ↔
      Free V ({ c with raw } : Config.{u}).pack α G O i j := by
  simp only [Free, Tabulated, Config.unpack_pack, Config.Tables, Config.Voted, proposal]
  rfl

private def patch (r α F : ZFSet.{u}) :=
  let l := pairSnd r
  let t := pairSnd l
  ZFSet.pair (pairFst r) (ZFSet.pair (pairFst l) (ZFSet.pair (pairFst t)
    (ZFSet.pair {ZFSet.pair (ZFSet.sUnion α) F} (pairSnd (pairSnd t)))))

private theorem patch_pack (c : Config.{u}) (α F : ZFSet.{u}) :
    patch c.pack α F = (propose c α F).pack := by
  simp only [patch, propose, Config.pack, pairFst_pair, pairSnd_pair]

private theorem uniform_patch : Uniform.{u} fun V _ ρ ↦
    ∀ i ∈ ρ 2, ∀ j ∈ ρ 2, ZFSet.pair i j ∈ ρ 0 ↔
      Free V (patch (pairSnd (ρ 3)) (pairFst (pairFst (ρ 3))) (pairSnd (pairFst (ρ 3))))
        (pairFst (pairFst (ρ 3))) (ρ 1) (ρ 2) i j := by
  simp only [patch]
  uform_auto [uniform_free, term_fst, term_snd]

/-- The incoming name is used to define the free order at this stage. -/
def orderRule (c : Config.{u}) : Book.Rule M := fun B F₀ F α hα ↦
  ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hα)) G, ∀ i ∈ aleph1In M.carrier,
    ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ B.listed (B.index_lt hα) F G ↔
      Free (M.extend _ hg).carrier (propose c α F₀).pack α
        (genericSet (B.poset (B.index_lt hα)) G) (aleph1In M.carrier) i j

private theorem isRule_order (h : c.Valid M) : Book.IsRule (orderRule (M := M) c) := by
  obtain ⟨φ, hφ⟩ := uniform_patch.{u}
  obtain ⟨θ, hθ⟩ := exists_formula_filter (Φ := fun V ρ ↦ Realize V φ ρ)
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  refine ⟨fun F₀ α l F ↦ FSBook.Loc M.carrier θ (ZFSet.pair (ZFSet.pair α F₀) c.pack) α l ∅ F,
    ?_, fun B F₀ hF₀ F hF α hα ↦ ?_⟩
  · have hd := FSBook.definable_loc_pair θ h.pack_mem 2 3 4 0
    refine ((PureDelta0.isPair 2 1 0).toDefinablePred.and hd).ex.of_iff fun ρ hρ ↦ ?_
    refine ⟨?_, fun h ↦ ⟨_, pair_mem (hρ 1) (hρ 0), rfl, h⟩⟩
    rintro ⟨x, -, hx, h⟩
    obtain rfl : x = ZFSet.pair (ρ 1) (ρ 0) := hx
    exact h
  have hp := pair_mem (pair_mem (trans aleph2In_mem hα) (trans fsNicePreorders_mem hF₀)) h.pack_mem
  refine (FSBook.loc_iff_realize M B.mem B.func hp hF hα).trans ?_
  unfold orderRule
  refine forall₂_congr fun G hg ↦ ?_
  let N := M.extend _ hg
  have hm : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  have hf := B.listed_mem (B.index_lt hα) hF hg
  have hx := genericSet_mem_genericExtension _ hg.toIsFilter
  refine (hθ M.carrier N.carrier (trans (M := N.carrier)) _ (hm (trans fsNicePreorders_mem hF))
    hF _ hx (hm aleph1In_mem) _ (hm hp) hf).trans ?_
  have he := hφ N.carrier (stageEnv (B.listed (B.index_lt hα) F G)
    (genericSet (B.poset (B.index_lt hα)) G) (aleph1In M.carrier)
    (ZFSet.pair (ZFSet.pair α F₀) c.pack)) fun
      | 0 => hf
      | 1 => hx
      | 2 => hm aleph1In_mem
      | _ + 3 => hm hp
  simp only [stageEnv, envCons_zero, envCons_succ, pairFst_pair, pairSnd_pair, patch_pack] at he
  exact he

theorem followable_order (h : c.Valid M) : (orderRule (M := M) c).Followable := by
  refine ⟨isRule_order h, fun B F₀ hF₀ α hα ↦ ?_⟩
  have hp : (propose c α F₀).Valid M := { h with
    names := singleton_mem (pair_mem (sUnion_mem (trans aleph2In_mem hα))
      (trans fsNicePreorders_mem hF₀)) }
  exact (Book.followable_order hp.pack_mem (fun V _ ↦ Free V) uniform_free).exists_name
    B F₀ hF₀ α hα

end TopologyByExample.Forcing.FreeTower
