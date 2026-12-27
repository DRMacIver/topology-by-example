/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.OpenProblems.Resolved.TightModel.Tail
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Across
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Decisions
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Models
import TopologyByExample.Forcing.CoherentTree.Truth
import all TopologyByExample.OpenProblems.Resolved.TreeIncidence.Across

/-!
# The asymmetric partition principle after forcing with a Souslin tree

A countable table and earlier ordinal labels are fixed by the time the branch
chooses the partition bit. The opposite bit gives another natural number working
against all earlier labels on the same side. The argument adapts the proofs in
TreeIncidence.Across and TreeIncidence.SplitModel by Deklan Webster, following Larson and Tall.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TailSplit

open TransitiveModel CoherentTree
open TreeSplit (Partition exists_partition)

/-- A condition preserves all cross-partition requirements, with the bits read
from the new generic branch. -/
theorem force_across (N : CTM.{u}) (P : ForcingPoset N.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {κ f R A h : ZFSet.{u}} (hκ : κ ∈ N.carrier) (hf : f ∈ N.carrier)
    (hR : R ∈ N.carrier) (hnR : IsName P.P R) (hA : A ∈ N.carrier) (hnA : IsName P.P A)
    (hh : h ∈ N.carrier) (hnh : IsName P.P h)
    (hp : Partition κ f (genericSet P G) (zfNat 1) (val G A))
    (hfun : ZFSet.IsFunc κ κ (val G h))
    (hx : Across ZFSet.omega κ (val G R) (val G A) (val G h)) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H →
      Partition κ f (genericSet P H) (zfNat 1) (val H A) ∧
      ZFSet.IsFunc κ κ (val H h) ∧
      Across ZFSet.omega κ (val H R) (val H A) (val H h) := by
  let ρ : ℕ → ZFSet.{u}
    | 0 => R
    | 1 => A
    | 2 => h
    | 3 => gDot P.P P.one
    | 4 => check P.one κ
    | 5 => check P.one f
    | 6 => check P.one (zfNat 1)
    | _ => check P.one ZFSet.omega
  let D (v : ℕ → ZFSet.{u}) :=
    Partition (v 4) (v 5) (v 3) (v 6) (v 1) ∧ ZFSet.IsFunc (v 4) (v 4) (v 2) ∧
      Across (v 7) (v 4) (v 0) (v 1) (v 2)
  have hd : PureDelta0 D := (TreeSplit.partition_def 4 5 3 6 1).and
    ((PureDelta0.isFunc 4 4 2).and (across_def 7 4 0 1 2))
  have he {H} (hH : IsGeneric P H) : D (val H ∘ ρ) ↔
      Partition κ f (genericSet P H) (zfNat 1) (val H A) ∧
      ZFSet.IsFunc κ κ (val H h) ∧
      Across ZFSet.omega κ (val H R) (val H A) (val H h) := by
    simp only [D, Function.comp_apply, ρ, val_check hH.one_mem, val_gDot hH.toIsFilter]
  obtain ⟨p, hp', hu⟩ := hd.toPureFormula.exists_forcing N P hG (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      exacts [hR, hA, hh, gDot_mem P, check_mem P.one_mem hκ, check_mem P.one_mem hf,
        check_mem P.one_mem (trans omega_mem (zfNat_mem_omega 1)), check_mem P.one_mem omega_mem])
    (fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      exacts [hnR, hnA, hnh, isName_gDot P.one_mem_P, isName_check P.one_mem_P _,
        isName_check P.one_mem_P _, isName_check P.one_mem_P _, isName_check P.one_mem_P _])
    ((he hG).mpr ⟨hp, hfun, hx⟩)
  exact ⟨p, hp', fun H hH h ↦ (he hH).mp (hu H hH h)⟩

private theorem table_subset {a x : ZFSet.{u}} (hx : Table ZFSet.omega a x) :
    x ⊆ ZFSet.prod a (ZFSet.prod ZFSet.omega a) := by
  intro z hz
  obtain ⟨b, hb, n, hn, m, hm, rfl⟩ := hx z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩⟩

variable (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
  (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

include hG in
private theorem table_ground {a x : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier)
    (hx : x ∈ (N.extend _ hG).carrier) (h : Table ZFSet.omega a x) :
    x ∈ powersetIn N.carrier
      (ZFSet.prod (aleph1In N.carrier) (ZFSet.prod ZFSet.omega (aleph1In N.carrier))) := by
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have han := trans (aleph1In_mem (M := N.carrier)) ha
  have hp := prod_mem hw han
  have hq := isCountableIn_prod hw han isCountableIn_omega (isCountableIn_of_mem_aleph1In ha)
  refine (mem_powersetIn (prod_mem aleph1In_mem (prod_mem hw aleph1In_mem))).mpr
    ⟨souslinTree_subset_mem N hS hT hG hx (prod_mem han hp)
      (isCountableIn_prod han hp (isCountableIn_of_mem_aleph1In ha) hq)
      (table_subset h), fun z hz ↦ ?_⟩
  obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp (table_subset h hz)
  obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp ht
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ ha hb,
    ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ ha hm⟩⟩

include hG in
/-- Every binary Souslin extension satisfies the partition principle. -/
theorem splitIn_extension : SplitIn (N.extend _ hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let κ := aleph1In N.carrier
  let W := (N.extend P hG).carrier
  have hs : N.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hbr := isBranch_of_isGeneric hS hT hG
  unfold SplitIn
  rw [ccc_aleph1In_eq N P (b3SouslinTreePoset_hasCCC S hS hT) hG]
  rintro _ ⟨R, hR, hnR, rfl⟩ hfun
  obtain ⟨f, hf, hff, hread⟩ := exists_reading_levels N hS hT hR hnR
    (powersetIn_mem (prod_mem hκ (prod_mem hw hκ)))
  obtain ⟨_, ⟨A, hA, hnA, rfl⟩, hsub, hpart⟩ := exists_partition (hs hκ) (hs hf) hff
    (show genericSet P G ∈ W from genericSet_mem_genericExtension _ hG.toIsFilter)
  refine ⟨_, ⟨A, hA, hnA, rfl⟩, hsub, ?_⟩
  rintro _ ⟨h, hh, hnh, rfl⟩ hhh hx
  obtain ⟨p, hp, hforce⟩ := force_across N P hG hκ hf hR hnR hA hnA hh hnh hpart hhh hx
  obtain ⟨g, hg, hgg, hlabel⟩ := exists_reading_levels N hS hT hh hnh hκ
  refine ⟨_, hT.isOrdinal_dom (hG.subset hp), f, hs hf, g, hs hg, hff, hgg, ?_⟩
  intro a x hax ha htab hra hfa hga
  obtain ⟨δ, hδ, -⟩ := hff.2 _ ha
  have hδκ := (ZFSet.pair_mem_prod.mp (hff.1 hδ)).2
  obtain ⟨haδ, hdec⟩ := hread a δ hδ
  obtain ⟨t, ht, hd⟩ := hbr.node_at hT hδκ
  obtain ⟨H, hH, htH, hbit⟩ := exists_generic_bit N hS hT (hG.subset ht) (a ∉ val G A)
  rw [hd] at hbit
  have hbr' := isBranch_of_isGeneric hS hT hH
  have hdo := isOrdinal_aleph1In.mem hδκ
  have hap := hbr.persist hbr' hp ht htH (hd.symm ▸ hdo.isTransitive _ haδ hra)
  obtain ⟨hpart', -, hx'⟩ := hforce H hH hap
  have hae : a ∈ val H A ↔ a ∉ val G A := (hpart' a ha δ hδκ hδ).trans hbit
  have hxW : x ∈ W := trans (ran_mem (show val G R ∈ W from ⟨R, hR, hnR, rfl⟩))
    (mem_ran.mpr ⟨a, hax⟩)
  have hax' := hdec G H hG hH hfun t ht htH (hd.symm ▸ fun _ h ↦ h)
    x (table_ground N hS hT hG ha hxW htab) hax
  obtain ⟨n, hn, htail⟩ := hx' a x hax' ha
  refine ⟨n, hn, fun b hb m hm hbm he ↦ ?_⟩
  have hbκ := isOrdinal_aleph1In.isTransitive _ ha hb
  obtain ⟨ε, hε, -⟩ := hgg.2 _ hbκ
  have hεa := hga _ hb _ (ZFSet.pair_mem_prod.mp (hgg.1 hε)).2 hε
  have hεt : ε ∈ dom t := hd.symm ▸ hdo.isTransitive _ haδ hεa
  have hbm' := (hlabel _ _ hε).2 G H hG hH (isFunction_of_isFunc hhh)
    t ht htH ((isOrdinal_aleph1In.mem (hT.isOrdinal_dom (hG.subset ht))).subset_of_mem hεt)
    m (isOrdinal_aleph1In.isTransitive _ ha hm) hbm
  refine htail b hb m hm hbm' ?_
  obtain ⟨β, hβ, -⟩ := hff.2 _ hbκ
  have hβκ := (ZFSet.pair_mem_prod.mp (hff.1 hβ)).2
  have hβt : β ∈ dom t := hd.symm ▸ hdo.isTransitive _ haδ (hfa _ hb _ hβκ hβ)
  have hbe : b ∈ val H A ↔ b ∈ val G A :=
    (hpart' b hbκ β hβκ hβ).trans ((bit_iff_of_node hS hT hH htH hβt _).trans
      ((bit_iff_of_node hS hT hG ht hβt _).symm.trans (hpart b hbκ β hβκ hβ).symm))
  rw [hae, hbe, ← he]
  tauto

/-- Consistency of the partition principle at the first uncountable ordinal. -/
noncomputable def splitConsistent : ConsistentWithZFC (SplitIn (Set.univ : Set ZFSet.{0})) := by
  classical
  let σ := Classical.choose exists_sentence
  have hσ := Classical.choose_spec exists_sentence
  refine ⟨σ, hσ.1, hσ.2 _, ?_⟩
  obtain ⟨N, S, hS, hT, G, hG, -⟩ := exists_merging_extension.{0}
  exact ⟨N.extend _ hG, (hσ.2 _).mpr (splitIn_extension N hS hT hG)⟩

end TopologyByExample.Forcing.TailSplit
