/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ArrayGeneric
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Model
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Definability
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# The full product of compact-promise factors

Given ground sets of labels and a function assigning promises to labels,
the simultaneous product has the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta Forcing.OpenSplit
open Forcing.TreePoset (Uniform)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I X T Y : ZFSet.{u}}

private theorem term_reals : Forcing.CaptureFormula.Term.{u} fun V _ _ ↦ cantorRealsIn V := by
  unfold cantorRealsIn
  uform_auto

private theorem uniform_cond :
    Uniform.{u} fun V _ ρ ↦ ρ 1 ∈ conditions V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ a ∈ sepA V, ∃ E ∈ sepB V (ρ 0),
      ρ 1 = ZFSet.pair a E ∧ Valid V (ρ 0) a E := by
    unfold Valid Keeps Covered sepA sepB
    uform_auto [term_reals]
  exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_pairSep.symm

private theorem uniform_le :
    Uniform.{u} fun V _ ρ ↦ Stronger V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Stronger Keeps sepA sepB
  uform_auto [term_reals]

/-- The value is in the model even outside the domain. -/
theorem entry_mem (hT : T ∈ V) (i : ZFSet.{u}) : apply T i ∈ V := by
  by_cases h : i ∈ dom T
  · exact apply_mem hT (trans (dom_mem hT) h)
  rw [apply_eq_empty_of_notMem_dom h]
  exact empty_mem V

/-- Bound the second component of a factor by a common set. -/
theorem bound_B (hT : T ∈ V) (hf : ZFSet.IsFunc I Y T) {i : ZFSet.{u}} (hi : i ∈ I) :
    sepB V (apply T i) ⊆ sepB V (ZFSet.sUnion (ran T)) := by
  intro E hE
  obtain ⟨hsub, hfin⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem (entry_mem hT i))).1 hE
  refine mem_finSubsetsIn_of_finite (prod_mem omega_mem (sUnion_mem (ran_mem hT))) hfin ?_
  intro p hp
  obtain ⟨n, hn, F, hF, rfl⟩ := ZFSet.mem_prod.1 (hsub hp)
  have ht := pair_apply_mem (isFunction_of_isFunc hf) (show i ∈ dom T by
    rwa [dom_eq_of_isFunc hf])
  exact ZFSet.pair_mem_prod.2 ⟨hn, ZFSet.mem_sUnion.2 ⟨_, mem_ran.2 ⟨i, ht⟩, hF⟩⟩

/-- The array of factors determined by a ground function T on the label set I. -/
def array (hI : I ∈ V) (hT : T ∈ V) (hf : ZFSet.IsFunc I Y T) : Factors V where
  I := I
  B := ZFSet.prod (sepA V) (sepB V (ZFSet.sUnion (ran T)))
  memI := hI
  memB := prod_mem sepA_mem (sepB_mem (sUnion_mem (ran_mem hT)))
  part i := poset (entry_mem hT i)
  bounded := by
    intro i hi p hp
    obtain ⟨a, ha, E, hE, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨ha, bound_B hT hf hi hE⟩
  domain := by
    have hd : Definable2 V fun X p ↦ p ∈ conditions V X := uniform_toDefinablePred uniform_cond V
    change Definable2 V fun i p ↦ i ∈ I ∧ p ∈ conditions V (apply T i)
    zfdef [hd]
  order := by
    have hd : Definable2 V fun X p ↦ p ∈ conditions V X := uniform_toDefinablePred uniform_cond V
    have hl : Definable3 V fun X p q ↦ Stronger V X p q := uniform_toDefinablePred uniform_le V
    have h : Definable3 V fun i p q ↦ i ∈ I ∧ p ∈ conditions V (apply T i) ∧
        q ∈ conditions V (apply T i) ∧ Stronger V (apply T i) p q := by zfdef [hd, hl]
    exact h.of_iff fun _ _ ↦ and_congr_right fun _ ↦ ForcingPoset.mem_relation.symm

/-- Two conditions with the same included cylinders are compatible. -/
theorem linked (hX : X ∈ V) {a E D : ZFSet.{u}}
    (hp : ZFSet.pair a E ∈ conditions V X) (hq : ZFSet.pair a D ∈ conditions V X) :
    (poset hX).Compat (ZFSet.pair a E) (ZFSet.pair a D) := by
  obtain ⟨ha, hE, hv⟩ := mem_conditions.1 hp
  obtain ⟨_, hD, hw⟩ := mem_conditions.1 hq
  have hr : ZFSet.pair a (E ∪ D) ∈ conditions V X := by
    refine mem_conditions.2 ⟨ha, union_mem_finSubsetsIn (prod_mem omega_mem hX) hE hD, ?_⟩
    rintro i hi x hx ⟨K, hk, hK, hxK⟩
    rcases ZFSet.mem_union.1 hK with h | h
    · exact hv _ hi _ hx ⟨K, hk, h, hxK⟩
    exact hw _ hi _ hx ⟨K, hk, h, hxK⟩
  exact ⟨_, hr, le_of_subset hr hp (fun _ h ↦ h) (fun _ h ↦ ZFSet.mem_union.2 (Or.inl h)),
    le_of_subset hr hq (fun _ h ↦ h) (fun _ h ↦ ZFSet.mem_union.2 (Or.inr h))⟩

/-- The simultaneous product is ccc in the ground model. -/
theorem array_ccc (hI : I ∈ V) (hT : T ∈ V) (hf : ZFSet.IsFunc I Y T) :
    HasCCC V (array hI hT hf).product := by
  have hB := sepB_mem (sUnion_mem (ran_mem hT))
  have hc : IsCountableIn V (sepA V) :=
    isCountableIn_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
      (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)
  refine (array hI hT hf).ccc sepA_mem hc
    (R := fun p a ↦ ∃ E ∈ sepB V (ZFSet.sUnion (ran T)), p = ZFSet.pair a E)
    (by zfdef) ?_ ?_
  · intro i hi p hp
    change p ∈ conditions V (apply T i) at hp
    obtain ⟨a, ha, E, hE, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
    exact ⟨a, ha, E, bound_B hT hf hi hE, rfl⟩
  rintro i _ p hp q hq a _ ⟨E, _, rfl⟩ ⟨D, _, rfl⟩
  exact linked (entry_mem hT i) hp hq

variable {hI : I ∈ V} {hT : T ∈ V} {hf : ZFSet.IsFunc I Y T} {G : Set ZFSet.{u}}

/-- A uniform description of the opens at all labels using only the
product generic and ground bounds. -/
theorem mem_list (hG : IsGeneric (array hI hT hf).product G) {i z : ZFSet.{u}}
    (hi : i ∈ I) :
    z ∈ openList (entry_mem hT i) ((array hI hT hf).project i G) ↔
      z ∈ ZFSet.prod ZFSet.omega rndBinSeqs ∧
      ∃ p ∈ genericSet (array hI hT hf).product G, i ∈ dom p ∧
        ∃ a ∈ sepA V, ∃ E ∈ sepB V (ZFSet.sUnion (ran T)),
          apply p i = ZFSet.pair a E ∧ z ∈ a := by
  let A := array hI hT hf
  have hg : IsGeneric (poset (entry_mem hT i)) (A.project i G) := A.generic hi hG
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)
  constructor
  · rintro ⟨a, _, E, _, he, hz⟩
    obtain ⟨p, hp, hpi, hle⟩ := (mem_genericSet hg.subset).1 he
    have hc : apply p i ∈ conditions V (apply T i) := (A.at_label (hG.subset hp) hpi).2
    obtain ⟨b, hb, D, hD, he, _⟩ := ZFSet.mem_pairSep.1 hc
    change (poset (entry_mem hT i)).Le (apply p i) (ZFSet.pair a E) at hle
    rw [he] at hle
    exact ⟨p, (mem_genericSet hG.subset).2 hp, hpi, b, hb, D, bound_B hT hf hi hD, he,
      (le_iff.1 hle).2.2.1 hz⟩
  rintro ⟨p, hp, hpi, a, ha, E, _, he, hz⟩
  have hpG := (mem_genericSet hG.subset).1 hp
  have hc : apply p i ∈ conditions V (apply T i) := (A.at_label (hG.subset hpG) hpi).2
  have he' : ZFSet.pair a E ∈ conditions V (apply T i) := he ▸ hc
  refine ⟨a, ha, E, (mem_conditions.1 he').2.1, (mem_genericSet hg.subset).2 ?_, hz⟩
  exact ⟨p, hpG, hpi, he ▸ (A.part i).le_refl _ (A.at_label (hG.subset hpG) hpi).2⟩

/-- The simultaneous array is itself in the extension. -/
theorem array_lists (hG : IsGeneric (array hI hT hf).product G) :
    ∃ U ∈ genericExtension V (array hI hT hf).product.P G, ∀ i ∈ I,
      apply U i = openList (entry_mem hT i) ((array hI hT hf).project i G) := by
  let A := array hI hT hf
  let W := genericExtension V A.product.P G
  let : TransitiveModel W := transitiveModel_genericExtension hG
  have hV : V ⊆ W := subset_genericExtension _ hG.one_mem
  have ha : sepA V ∈ W := hV sepA_mem
  have he := hV (sepB_mem (sUnion_mem (ran_mem hT)))
  have hg : genericSet A.product G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  let D := ZFSet.prod ZFSet.omega rndBinSeqs.{u}
  have hd : D ∈ W := prod_mem omega_mem rndBinSeqs_mem
  let R (i z : ZFSet.{u}) :=
    ∃ p ∈ genericSet A.product G, i ∈ dom p ∧ ∃ a ∈ sepA V,
      ∃ E ∈ sepB V (ZFSet.sUnion (ran T)), apply p i = ZFSet.pair a E ∧ z ∈ a
  have hr : Definable2 W R := by unfold R; zfdef
  let L (i U : ZFSet.{u}) := ∀ z ∈ D, z ∈ U ↔ R i z
  have hl : Definable2 W L := by unfold L; zfdef [hr]
  obtain ⟨U, hU, hfunc, hL⟩ := exists_selector_of_definable (hV hI) (powersetIn_mem hd) hl (by
    intro i hi
    have hiv := trans (hV hI) hi
    have hRi : Definable1 W (R i) := by zfdef [hr]
    exact ⟨_, (mem_powersetIn hd).2 ⟨sep_mem_of_definable hRi hd, ZFSet.sep_subset⟩,
      fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩)
  refine ⟨U, hU, fun i hi ↦ ?_⟩
  ext z
  rw [mem_list hG hi]
  have hs := ((mem_powersetIn hd).1 (apply_mem_codomain hfunc hi)).2
  exact ⟨fun hz ↦ ⟨hs hz, (hL i hi z (hs hz)).1 hz⟩, fun hz ↦ (hL i hi z hz.1).2 hz.2⟩

/-- Ground promise families with a suitable coloring. -/
structure ColoredArray (V : Set ZFSet.{u}) [TransitiveModel V] (I T : ZFSet.{u}) where
  /-- Point colors. -/
  color : ZFSet.{u} → Set I
  /-- The compact families are closed under point and union promises. -/
  promises : ∀ i ∈ I, Promises V (apply T i)
  /-- Every color omits at least one label. -/
  omission : ∀ x ∈ cantorRealsIn V, ∃ i, i ∉ color x
  /-- Each promise has finitely many colors. -/
  few : ∀ i : I, ∀ F ∈ apply T i.val, (color '' {x | x ∈ F}).Finite
  /-- At most finitely many exceptions to carrying the label. -/
  good : ∀ i : I, ∀ F ∈ apply T i.val, {x | x ∈ F ∧ i ∉ color x}.Finite

/-- A genuine block with its old-model promise families and all its open lists. -/
theorem exists_block (hG : IsGeneric (array hI hT hf).product G) (D : ColoredArray V I T) :
    ∃ U ∈ genericExtension V (array hI hT hf).product.P G, Nonempty (Block V I U) := by
  obtain ⟨U, hU, hu⟩ := array_lists hG
  exact ⟨U, hU, ⟨⟨fun i ↦ apply T i.val, fun i ↦ entry_mem hT i.val,
    fun i ↦ D.promises _ i.property, D.color, D.omission, D.few, D.good,
    fun i ↦ ⟨_, i.property, _, (array hI hT hf).generic i.property hG, hu _ i.property⟩⟩⟩⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor
