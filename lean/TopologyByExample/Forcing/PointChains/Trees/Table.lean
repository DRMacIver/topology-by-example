/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Trees.Names

/-!
# Keeping stage parameters in the ground model

In a table of names for the top elements, ordinal indices are reserved
for those names. The pair `(i, i)` can therefore carry auxiliary data
at coordinate `i`. A model with the table and the index has that data.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CSIter PPointLimit NoNewReals TreePoset

variable {M : CTM.{u}} {κ o : ZFSet.{u}} {S : CSIterSpec M κ}

/-- Tabulate extra data alongside a constant name for the top element. -/
theorem NoNewReals.TopName.withData (h : TopName S (ZFSet.prod κ {o}))
    {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hd : DefTerm M.carrier fun ρ ↦ d (ρ 0) (ρ 1) (ρ 2)) :
    ∃ u, TopName S u ∧ ∀ i (hi : i ∈ κ) θ K, Model M.carrier θ K → u ∈ K → i ∈ K →
      d i (before S hi).P (before S hi).le ∈ K := by
  let R (i z : ZFSet.{u}) := ∃ p ∈ M.carrier, ∃ l ∈ M.carrier,
    ZFSet.pair i (ZFSet.pair p l) ∈ csIterGraph M S ∧ z = ZFSet.pair (ZFSet.pair i i) (d i p l)
  have hr : Definable2 M.carrier R :=
    .ex' (.ex' ((DefinablePred.mem' (.pair (.var 2) (.pair (.var 1) (.var 0)))
      (.const (csIterGraph_mem S))).and (.eq' (.var 3)
        (.pair (.pair (.var 2) (.var 2)) (hd.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))))
  let f (i) (hi : i ∈ κ) := d i (before S hi).P (before S hi).le
  have he (i) (hi : i ∈ κ) (z) : R i z ↔ z = ZFSet.pair (ZFSet.pair i i) (f i hi) := by
    have hv := trans S.κ_mem hi
    refine ⟨?_, fun h ↦ ⟨_, csIterP_mem S hv, _, csIterLe_mem S hv,
      (pair_mem_wfRecGraph_csIter S).mpr ⟨ZFSet.mem_insert_of_mem _ hi, rfl, rfl⟩, h⟩⟩
    rintro ⟨_, -, _, -, h, rfl⟩
    obtain ⟨-, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp h
    rfl
  have hm (i) (hi : i ∈ κ) : ZFSet.pair (ZFSet.pair i i) (f i hi) ∈ M.carrier := by
    have hv := trans S.κ_mem hi
    refine pair_mem (pair_mem hv hv) (hd.mem
      (fun | 0 => i | 1 => (before S hi).P | _ => (before S hi).le) ?_)
    rintro (_ | _ | k)
    exacts [hv, (before S hi).P_mem, (before S hi).le_mem]
  obtain ⟨t, ht, htf⟩ := replacement_of_definable hr S.κ_mem fun i hi ↦
    ⟨_, ⟨hm i hi, (he i hi _).mpr rfl⟩, fun _ h ↦ (he i hi _).mp h.2⟩
  have mem {x y} (hx : ZFSet.pair x y ∈ t) :
      ∃ i, ∃ hi : i ∈ κ, x = ZFSet.pair i i ∧ y = f i hi :=
    let ⟨_, i, hi, hr⟩ := (htf _).mp hx
    ⟨_, hi, ZFSet.pair_inj.mp ((he i hi _).mp hr)⟩
  have hdj {i} : ZFSet.pair i i ∉ κ := by
    intro hi
    have hv : ({i} : ZFSet.{u}) ∈ ZFSet.pair i i := ZFSet.mem_pair.mpr (.inl rfl)
    have hx := (S.κ_ord.mem hi).isTransitive _ hv (ZFSet.mem_singleton.mpr rfl)
    have hy : i = ({i} : ZFSet.{u}) := by simpa [ZFSet.pair] using hx
    have hmem : i ∈ ({i} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← hy] at hmem
    exact ZFSet.mem_irrefl i hmem
  let u := ZFSet.prod κ {o} ∪ t
  have hu : IsFunction u := by
    constructor
    · intro z hz
      rcases ZFSet.mem_union.mp hz with h₁ | h₂
      · exact h.func.1 z h₁
      obtain ⟨-, i, hi, h⟩ := (htf _).mp h₂
      exact ⟨_, _, (he i hi _).mp h⟩
    intro x y z hy hz
    rcases ZFSet.mem_union.mp hy with hy | hy
    · rcases ZFSet.mem_union.mp hz with hz | hz
      · exact h.func.2 _ _ _ hy hz
      obtain ⟨i, -, rfl, -⟩ := mem hz
      exact (hdj (ZFSet.pair_mem_prod.mp hy).1).elim
    obtain ⟨i, hi, rfl, rfl⟩ := mem hy
    rcases ZFSet.mem_union.mp hz with hz | hz
    · exact (hdj (ZFSet.pair_mem_prod.mp hz).1).elim
    obtain ⟨j, hj, hij, rfl⟩ := mem hz
    obtain rfl := (ZFSet.pair_inj.mp hij).1
    rfl
  refine ⟨u, ⟨union_mem h.mem ht, hu, fun i hi ↦ ZFSet.mem_union.mpr (.inl (h.entry i hi))⟩,
    fun i hi θ K hK huK hiK ↦ ?_⟩
  have hp : ZFSet.pair (ZFSet.pair i i) (f i hi) ∈ u :=
    ZFSet.mem_union.mpr (.inr ((htf _).mpr ⟨hm i hi, i, hi, (he i hi _).mpr rfl⟩))
  change f i hi ∈ K
  rw [← apply_eq_of_mem hu hp]
  exact elemSubmodel_apply_mem hK.mem hK.regular hK.elem.2.2 huK
    (hK.pair hiK hiK) hu (mem_dom.mpr ⟨_, hp⟩)

namespace PartitionForcing.SmallTrees

/-- The three tree parameters are available in each submodel. -/
theorem exists_table (h : TopName S (ZFSet.prod κ {o})) :
    ∃ u, TopName S u ∧ ∀ i (hi : i ∈ κ) θ K, Model M.carrier θ K → u ∈ K → i ∈ K →
      let P := before S hi
      (iterand M).stageQP i P.P P.le ∈ K ∧ (iterand M).stageQle i P.P P.le ∈ K ∧
        codeName M i P.P P.le ∈ K := by
  have hd {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
      (hm : ∀ {i p l}, i ∈ M.carrier → p ∈ M.carrier → l ∈ M.carrier → d i p l ∈ M.carrier)
      (hf : DefinablePred M.carrier (fun ρ ↦ ρ 3 = d (ρ 0) (ρ 1) (ρ 2))) :
      DefTerm M.carrier fun ρ ↦ d (ρ 0) (ρ 1) (ρ 2) :=
    ⟨fun _ h ↦ hm (h 0) (h 1) (h 2), hf.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)⟩
  let I := iterand M
  have hA := hd I.stageQP_mem I.definable_stageQP
  have hL := hd I.stageQle_mem I.definable_stageQle
  have hE := hd ((coded M).relationName_mem I (decoding M))
    ((coded M).definable_relationName I (decoding M))
  obtain ⟨u, hu, hm⟩ := h.withData (d := fun i p l ↦ ZFSet.pair (I.stageQP i p l)
    (ZFSet.pair (I.stageQle i p l) (codeName M i p l))) (hA.pair (hL.pair hE))
  refine ⟨u, hu, fun i hi θ K hK huK hiK ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := hK.unpair (hm i hi θ K hK huK hiK)
  exact ⟨h₁, hK.unpair h₂⟩

end PartitionForcing.SmallTrees

end TopologyByExample.Forcing
