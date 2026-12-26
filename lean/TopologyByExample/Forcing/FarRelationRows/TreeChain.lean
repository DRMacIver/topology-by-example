/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.GuessForm
public import TopologyByExample.Forcing.FarRelationRows.TotallyProper
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Souslin trees as relations between sets of natural numbers

An injection of a Souslin tree into the sets of natural numbers turns the order of the tree into a
relation between sets of natural numbers. A generic branch of the tree gives a chain of length `ω₁`
for this relation, and if there is such a chain in a larger model with the same `ω₁`, then the tree
is not a Souslin tree of this model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder

/-- The function `f` from `o` to `p` is a chain for the relation `R`. -/
def IsLongChain (o p R f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc o p f ∧ ∀ η ∈ o, ∀ ξ ∈ η, ∀ a ∈ p, ∀ b ∈ p, ZFSet.pair ξ a ∈ f →
    ZFSet.pair η b ∈ f → ZFSet.pair a b ∈ R

/-- The set `x` consists of a cardinal, a set of sets of natural numbers and a relation, and the
relation has a chain indexed by the cardinal. -/
def LongChainF (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ o ∈ T, ∃ p ∈ T, ∃ q ∈ T, ∃ R ∈ T, q = ZFSet.pair o p ∧ x = ZFSet.pair q R ∧
    ∃ f ∈ T, IsLongChain o p R f

theorem pure_longChainF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ LongChainF T (ρ 0) := by
  unfold LongChainF
  refine pure_ex (pure_ex (pure_ex (pure_ex ((PureDelta0.isPair 3 2 1).toPureFormula.and
    ((PureDelta0.isPair 1 0 4).toPureFormula.and (pure_ex ?_))))))
  exact ((PureDelta0.isFunc 4 3 0).and (.ball 4 (.ball 0 (.ball 5 (.ball 6
    ((PureDelta0.pair_mem 2 1 4).imp ((PureDelta0.pair_mem 3 0 4).imp
      (PureDelta0.pair_mem 1 0 5)))))))).toPureFormula

theorem longChainF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {o p R : ZFSet.{u}} (ho : o ∈ T)
    (hp : p ∈ T) (hR : R ∈ T) : LongChainF T (ZFSet.pair (ZFSet.pair o p) R) ↔
      ∃ f ∈ T, IsLongChain o p R f := by
  constructor
  · rintro ⟨o', -, p', -, _, -, R', -, rfl, h, h'⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h'
  · exact fun h ↦ ⟨o, ho, p, hp, _, pair_mem ho hp, R, hR, rfl, rfl, h⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c : ZFSet.{u}}

/-- A Souslin tree is not larger than the set of sets of natural numbers. -/
theorem souslinTree_code (hT : T ∈ V) (hS : IsBinarySouslinTreeIn V T) :
    HasInjectionIn V T (powersetIn V ZFSet.omega) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  exact hasInjectionIn_trans hT aleph1In_mem (powersetIn_mem hω)
    (souslinTree_empty_and_inj hT hS).2
    (hasInjectionIn_cardSuccIn_powersetIn hω)

/-- The order of the tree as a relation between codes. -/
noncomputable def treeRel (V : Set ZFSet.{u}) [TransitiveModel V] (T c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun a b ↦ ∃ s ∈ T, ∃ t ∈ T, s ⊆ t ∧ s ≠ t ∧ ZFSet.pair s a ∈ c ∧
    ZFSet.pair t b ∈ c) (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega)

theorem pair_mem_treeRel {a b : ZFSet.{u}} : ZFSet.pair a b ∈ treeRel V T c ↔
    (a ∈ powersetIn V ZFSet.omega ∧ b ∈ powersetIn V ZFSet.omega) ∧ ∃ s ∈ T, ∃ t ∈ T, s ⊆ t ∧
      s ≠ t ∧ ZFSet.pair s a ∈ c ∧ ZFSet.pair t b ∈ c := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨⟨ha, hb⟩, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨a', ha, b', hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨⟨ha, hb⟩, h⟩

theorem treeRel_mem (hT : T ∈ V) (hc : c ∈ V) : treeRel V T c ∈ V := by
  have hP : powersetIn V ZFSet.omega ∈ V := powersetIn_mem omega_mem
  exact pairSep_mem (by zfdef) hP hP

/-- The relation does not depend on the model. -/
theorem treeRel_eq {W : Set ZFSet.{u}} [TransitiveModel W] (hVW : V ⊆ W)
    (hci : IsInjection T (powersetIn V ZFSet.omega) c) : treeRel W T c = treeRel V T c := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hup {a : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega) : a ∈ powersetIn W ZFSet.omega :=
    let ⟨h, h'⟩ := (mem_powersetIn hω).mp ha
    (mem_powersetIn (hVW hω)).mpr ⟨hVW h, h'⟩
  ext z
  constructor <;> intro hz
  all_goals
    obtain ⟨a, ha, b, hb, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
  · obtain ⟨s, -, t, -, -, -, hs, ht⟩ := id h
    exact pair_mem_treeRel.mpr ⟨⟨(ZFSet.pair_mem_prod.mp (hci.1.1 hs)).2,
      (ZFSet.pair_mem_prod.mp (hci.1.1 ht)).2⟩, h⟩
  · exact pair_mem_treeRel.mpr ⟨⟨hup ha, hup hb⟩, h⟩

/-- **A generic branch gives a chain.** -/
theorem longChain_of_branch (N : CTM.{u}) (hT : T ∈ N.carrier)
    (hS : IsBinarySouslinTreeIn N.carrier T) (hc : c ∈ N.carrier)
    (hci : IsInjection T (powersetIn N.carrier ZFSet.omega) c) {b : Set ZFSet.{u}}
    (hb : IsGeneric (b3SouslinTreePoset T hT hS) b) :
    ∃ f ∈ (N.extend _ hb).carrier, IsLongChain (aleph1In N.carrier)
      (powersetIn N.carrier ZFSet.omega) (treeRel N.carrier T c) f := by
  have hbr := CoherentTree.isBranch_of_isGeneric hT hS hb
  have hsub : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have ho : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hP : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  obtain ⟨g, hg, hgb⟩ : ∃ g ∈ (N.extend _ hb).carrier, ∀ s, s ∈ g ↔ s ∈ b :=
    ⟨_, genericSet_mem_genericExtension _ hb.toIsFilter, fun s ↦
      mem_genericSet hb.subset⟩
  have hfun {s} (hs : s ∈ b) : IsFunction s :=
    let ⟨_, _, h⟩ := hS.1 s (hbr.subset s hs); isFunction_of_isFunc h
  have hsame {s t} (hs : s ∈ b) (ht : t ∈ b) (hd : dom s ⊆ dom t) : s ⊆ t := by
    rcases hbr.chain s hs t ht with h | h
    · exact h
    · intro z hz
      obtain ⟨a, b, rfl⟩ := (hfun hs).1 z hz
      obtain ⟨b', hb'⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨b, hz⟩))
      rwa [(hfun hs).2 _ _ _ hz (h hb')]
  have hlev {ξ} (hξ : ξ ∈ aleph1In N.carrier) : ∃ s ∈ b, dom s = ξ := by
    obtain ⟨s, hs, h⟩ := hbr.cofinal ξ hξ
    obtain ⟨y, hy, hyd, hys⟩ := TreePoset.exists_restrict hS (hbr.subset s hs) hξ h
    exact ⟨y, hbr.down s hs y hy hys, hyd⟩
  let Rf (ξ a : ZFSet.{u}) := ∃ s ∈ g, dom s = ξ ∧ ZFSet.pair s a ∈ c
  have hc' := hsub hc
  have hf : ZFSet.pairSep Rf (aleph1In N.carrier) (powersetIn N.carrier ZFSet.omega) ∈
      (N.extend _ hb).carrier := pairSep_mem (by unfold Rf; zfdef) (hsub ho) (hsub hP)
  have hmem {ξ a : ZFSet.{u}} (h : ZFSet.pair ξ a ∈ ZFSet.pairSep Rf (aleph1In N.carrier)
      (powersetIn N.carrier ZFSet.omega)) : ∃ s ∈ b, dom s = ξ ∧ ZFSet.pair s a ∈ c := by
    obtain ⟨ξ', -, a', -, he, s, hs, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨s, (hgb s).mp hs, h⟩
  refine ⟨_, hf, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, fun η hη ξ hξ a ha a' ha' h h' ↦ ?_⟩
  · obtain ⟨ξ, hξ, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, ha⟩
  · obtain ⟨s, hs, hd⟩ := hlev hξ
    obtain ⟨a, ha, hu⟩ := hci.1.2 s (hbr.subset s hs)
    refine ⟨a, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, a, (ZFSet.pair_mem_prod.mp (hci.1.1 ha)).2, rfl, s,
      (hgb s).mpr hs, hd, ha⟩, fun a' h ↦ ?_⟩
    obtain ⟨t, ht, hd', h⟩ := hmem h
    obtain rfl : t = s := ZFSet.ext fun z ↦
      ⟨fun hz ↦ hsame ht hs (hd'.trans hd.symm ▸ fun _ h ↦ h) hz,
        fun hz ↦ hsame hs ht (hd.trans hd'.symm ▸ fun _ h ↦ h) hz⟩
    exact hu a' h
  · obtain ⟨s, hs, rfl, hsa⟩ := hmem h
    obtain ⟨t, ht, rfl, hta⟩ := hmem h'
    refine pair_mem_treeRel.mpr ⟨⟨ha, ha'⟩, s, hbr.subset s hs, t, hbr.subset t ht,
      hsame hs ht ((isOrdinal_aleph1In.mem hη).isTransitive _ hξ), ?_, hsa, hta⟩
    rintro rfl
    exact ZFSet.mem_irrefl _ hξ

/-- **A chain destroys the tree.** -/
theorem not_souslinTree_of_longChain {L : Set ZFSet.{u}} [TransitiveModel L] (hT : T ∈ L)
    (hc : c ∈ L) (hci : IsInjection T (powersetIn V ZFSet.omega) c)
    (h1 : aleph1In V = aleph1In L) {f : ZFSet.{u}} (hf : f ∈ L)
    (h : IsLongChain (aleph1In V) (powersetIn V ZFSet.omega) (treeRel V T c) f) :
    ¬ IsBinarySouslinTreeIn L T := by
  intro hS
  obtain ⟨hff, hfc⟩ := h
  rw [h1] at hff hfc
  have hcF := isFunction_of_isFunc hci.1
  have ho : ZFSet.IsOrdinal (aleph1In L) := isOrdinal_aleph1In
  have h1L : aleph1In L ∈ L := aleph1In_mem
  have hinj {s t a : ZFSet.{u}} (h : ZFSet.pair s a ∈ c) (h' : ZFSet.pair t a ∈ c) : s = t :=
    have hs := ZFSet.pair_mem_prod.mp (hci.1.1 h)
    hci.2 s hs.1 t (ZFSet.pair_mem_prod.mp (hci.1.1 h')).1 a hs.2 h h'
  -- The node of the chain with a given index.
  have hnode {ξ η : ZFSet.{u}} (hη : η ∈ aleph1In L) (hξ : ξ ∈ η) {s t a b : ZFSet.{u}}
      (ha : ZFSet.pair ξ a ∈ f) (hb : ZFSet.pair η b ∈ f) (hs : ZFSet.pair s a ∈ c)
      (ht : ZFSet.pair t b ∈ c) : s ⊆ t ∧ s ≠ t := by
    obtain ⟨-, s', -, t', -, hst, hne, hs', ht'⟩ := pair_mem_treeRel.mp (hfc η hη ξ hξ a
      (ZFSet.pair_mem_prod.mp (hff.1 ha)).2 b (ZFSet.pair_mem_prod.mp (hff.1 hb)).2 ha hb)
    obtain rfl := hinj hs hs'
    obtain rfl := hinj ht ht'
    exact ⟨hst, hne⟩
  have hex {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In L) :
      ∃ a, ZFSet.pair ξ a ∈ f ∧ ∃ s ∈ T, ZFSet.pair s a ∈ c := by
    obtain ⟨a, ha, -⟩ := hff.2 ξ hξ
    have hξ' := isLimitOrdinal_aleph1In.2.2 ξ hξ
    obtain ⟨b, hb, -⟩ := hff.2 _ hξ'
    obtain ⟨-, s, hs, -, -, -, -, h, -⟩ := pair_mem_treeRel.mp (hfc _ hξ' ξ (ZFSet.mem_insert _ _) a
      (ZFSet.pair_mem_prod.mp (hff.1 ha)).2 b (ZFSet.pair_mem_prod.mp (hff.1 hb)).2 ha hb)
    exact ⟨a, ha, s, hs, h⟩
  have hfun {s : ZFSet.{u}} (hs : s ∈ T) : ∃ α ∈ aleph1In L, IsFunction s ∧ dom s = α :=
    let ⟨α, hα, h⟩ := hS.1 s hs; ⟨α, hα, isFunction_of_isFunc h, dom_eq_of_isFunc h⟩
  have hheight : ∀ ξ ∈ aleph1In L, ∀ a, ZFSet.pair ξ a ∈ f → ∀ s ∈ T, ZFSet.pair s a ∈ c →
      ξ ⊆ dom s := by
    intro ξ hξ a ha s hs hsa ζ hζ
    induction ξ using ZFSet.inductionOn generalizing a s ζ with
    | _ ξ ih =>
      have hζ1 := ho.isTransitive.mem_trans hζ hξ
      obtain ⟨b, hb, t, ht, htb⟩ := hex hζ1
      have hsub : ζ ⊆ dom t := fun x hx ↦ ih ζ hζ hζ1 b hb t ht htb hx
      obtain ⟨hts, hne⟩ := hnode hξ hζ hb ha htb hsa
      obtain ⟨α, hα, hsF, hsd⟩ := hfun hs
      obtain ⟨β, hβ, htF, htd⟩ := hfun ht
      have hlt : dom t ∈ dom s := by
        rw [hsd, htd]
        rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with h | h | h
        · exact h
        all_goals
          refine (hne (ZFSet.ext fun z ↦ ⟨fun hz ↦ hts hz, fun hz ↦ ?_⟩)).elim
          obtain ⟨x, y, rfl⟩ := hsF.1 z hz
          have hx : x ∈ β := by
            have hx := mem_dom.mpr ⟨y, hz⟩
            rw [hsd] at hx
            first | exact h ▸ hx | exact (ho.mem hβ).isTransitive.mem_trans hx h
          obtain ⟨y', hy'⟩ := mem_dom.mp (htd.symm ▸ hx)
          rwa [hsF.2 _ _ _ hz (hts hy')]
      have hso : ZFSet.IsOrdinal (dom s) := hsd ▸ ho.mem hα
      rcases (ho.mem hζ1).mem_trichotomous hso with h | h | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (hsub (h ▸ hlt))).elim
      · exact (ZFSet.mem_asymm hlt (hsub h)).elim
  let H := ZFSet.sep (fun s ↦ ∃ ξ ∈ aleph1In L, ∃ z ∈ f, ∃ a ∈ ran f, z = ZFSet.pair ξ a ∧
    ZFSet.pair s a ∈ c) T
  have hH : H ∈ L := by
    have h2 := ran_mem hf
    exact sep_mem_of_definable (by zfdef) hT
  have hHm {s : ZFSet.{u}} : s ∈ H ↔ s ∈ T ∧ ∃ ξ ∈ aleph1In L, ∃ a, ZFSet.pair ξ a ∈ f ∧
      ZFSet.pair s a ∈ c := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ exists_congr fun ξ ↦ and_congr_right
      fun _ ↦ ⟨?_, fun ⟨a, ha, h⟩ ↦ ⟨_, ha, a, mem_ran.mpr ⟨ξ, ha⟩, rfl, h⟩⟩)
    rintro ⟨_, hz, a, -, rfl, h⟩
    exact ⟨a, hz, h⟩
  refine souslinTree_no_filter hT hS hH ZFSet.sep_subset (fun s hs t ht ↦ ?_) fun α hα ↦ ?_
  · obtain ⟨-, ξ, hξ, a, ha, hsa⟩ := hHm.mp hs
    obtain ⟨-, η, hη, b, hb, htb⟩ := hHm.mp ht
    rcases (ho.mem hξ).mem_trichotomous (ho.mem hη) with h | rfl | h
    · exact ⟨t, ht, (hnode hη h ha hb hsa htb).1, fun _ h ↦ h⟩
    · obtain rfl := (isFunction_of_isFunc hff).2 _ _ _ ha hb
      obtain rfl := hinj hsa htb
      exact ⟨s, hs, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨s, hs, fun _ h ↦ h, (hnode hξ h hb ha htb hsa).1⟩
  · have hα' := isLimitOrdinal_aleph1In.2.2 α hα
    obtain ⟨a, ha, s, hs, hsa⟩ := hex hα'
    exact ⟨s, hHm.mpr ⟨hs, _, hα', a, ha, hsa⟩, hheight _ hα' a ha s hs hsa (ZFSet.mem_insert _ _)⟩

end TopologyByExample.Forcing.FarRelationRows
