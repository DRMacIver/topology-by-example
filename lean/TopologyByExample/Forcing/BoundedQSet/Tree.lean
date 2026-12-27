/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.BoundedQSet.Decide
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# A Souslin tree as an iterand

A set given by a bookkeeping function and the generic filter of an iteration describe a relation on
`ω₁`, whose rows code countable binary sequences. If these sequences form a Souslin tree, then the
iterand is this tree, and otherwise it is the poset with one condition. In both cases the iterand is
proper and adds no countable sequences. The tree has an uncountable branch in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration

section Decode

variable (N : Set ZFSet.{u}) [TransitiveModel N]

/-- The set of all binary sequences coded by the rows of the relation described by `c` and `g`. The
set `k` codes the elements of `X` by elements of `w`. -/
def treeOf (X w k c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ ξ ∈ w, ∀ z ∈ X, z ∈ t ↔ ∃ η ∈ w, ZFSet.pair z η ∈ k ∧
    ∃ p ∈ g, ZFSet.pair p (ZFSet.pair ξ η) ∈ c) (powersetIn N X)

variable {N} {X w k c g : ZFSet.{u}}

/-- The set of coded sequences belongs to the model. -/
theorem treeOf_mem (hX : X ∈ N) (hw : w ∈ N) (hk : k ∈ N) (hc : c ∈ N) (hg : g ∈ N) :
    treeOf N X w k c g ∈ N :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem hX)

variable (N) in
/-- The poset with one condition. -/
def onePoset : ForcingPoset N where
  P := {∅}
  le := {ZFSet.pair ∅ ∅}
  one := ∅
  P_mem := singleton_mem (empty_mem N)
  le_mem := singleton_mem (pair_mem (empty_mem N) (empty_mem N))
  one_mem := empty_mem N
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun z hz ↦ by
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
  le_refl := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact ZFSet.mem_singleton.mpr rfl
  le_trans := fun p q r h h' ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
    exact h'
  le_one := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact ZFSet.mem_singleton.mpr rfl

/-- The order of the poset with one condition. -/
theorem onePoset_le {p q : ZFSet.{u}} : (onePoset N).Le p q ↔ p = ∅ ∧ q = ∅ :=
  ZFSet.mem_singleton.trans ZFSet.pair_inj

variable (N) in
/-- The set `T` is a Souslin tree, and `w` is the first uncountable ordinal. -/
def IsTask (w T : ZFSet.{u}) : Prop := w = aleph1In N ∧ IsBinarySouslinTreeIn N T

open Classical in
variable (N) in
/-- The decoded tree as a poset, if it is a Souslin tree. -/
def treeStage (hX : X ∈ N) (hw : w ∈ N) (hk : k ∈ N) (hc : c ∈ N) (hg : g ∈ N) : ForcingPoset N :=
  if h : IsTask N w (treeOf N X w k c g) then
    b3SouslinTreePoset _ (treeOf_mem hX hw hk hc hg) h.2
  else onePoset N

variable {hX : X ∈ N} {hw : w ∈ N} {hk : k ∈ N} {hc : c ∈ N} {hg : g ∈ N}

/-- The iterand for a Souslin tree. -/
theorem treeStage_tree (h : IsTask N w (treeOf N X w k c g)) : treeStage N hX hw hk hc hg =
    b3SouslinTreePoset _ (treeOf_mem hX hw hk hc hg) h.2 := dite_eq_left h

/-- The iterand if no Souslin tree is given. -/
theorem treeStage_one (h : ¬IsTask N w (treeOf N X w k c g)) :
    treeStage N hX hw hk hc hg = onePoset N := dite_eq_right h

/-- The largest condition is the empty sequence. -/
theorem treeStage_one_eq : (treeStage N hX hw hk hc hg).one = ∅ := by
  by_cases h : IsTask N w (treeOf N X w k c g)
  · rw [treeStage_tree h]; rfl
  · rw [treeStage_one h]; rfl

/-- The conditions are subsets of `X`. -/
theorem treeStage_subset {t : ZFSet.{u}} (ht : t ∈ (treeStage N hX hw hk hc hg).P) : t ⊆ X := by
  by_cases h : IsTask N w (treeOf N X w k c g)
  · rw [treeStage_tree h] at ht
    replace ht : t ∈ treeOf N X w k c g := ht
    exact ((mem_powersetIn hX).mp (ZFSet.mem_sep.mp ht).1).2
  · rw [treeStage_one h] at ht
    rw [ZFSet.mem_singleton.mp ht]
    exact ZFSet.empty_subset _

/-- The order of the iterand. -/
theorem treeStage_le {s t : ZFSet.{u}} : (treeStage N hX hw hk hc hg).Le s t ↔
    (IsTask N w (treeOf N X w k c g) ∧ s ∈ treeOf N X w k c g ∧ t ∈ treeOf N X w k c g ∧ t ⊆ s) ∨
      (¬IsTask N w (treeOf N X w k c g) ∧ s = ∅ ∧ t = ∅) := by
  by_cases h : IsTask N w (treeOf N X w k c g)
  · rw [treeStage_tree h, b3SouslinTreePoset_le_iff]
    simp only [h, true_and, not_true_eq_false, false_and, or_false]
  · rw [treeStage_one h, onePoset_le]
    simp only [h, false_and, not_false_eq_true, true_and, false_or]

/-- The poset with one condition is finitely decisive. -/
theorem onePoset_finitelyDecisive : FinitelyDecisive N (onePoset N) :=
  finitelyDecisive_of_single fun _ hp ↦ ZFSet.mem_singleton.mp hp

/-- The iterand satisfies the isomorphism condition. -/
theorem treeStage_isPicIn : IsPicIn N (treeStage N hX hw hk hc hg) := by
  by_cases h : IsTask N w (treeOf N X w k c g)
  · rw [treeStage_tree h]
    exact isPicIn_of_countable (isProperIn_of_hasCCC _ (b3SouslinTreePoset_hasCCC _ _ h.2))
      fun x hx ↦ TreePoset.node_hered
        (TreePoset.mem_trees.mpr ⟨treeOf_mem hX hw hk hc hg, h.2⟩) hx
  · rw [treeStage_one h]
    refine isPicIn_of_countable onePoset_finitelyDecisive.isProper fun x hx ↦ ?_
    rw [ZFSet.mem_singleton.mp hx]
    exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

end Decode

/-- The iterand adds no countable sequences and hence has the slalom property. -/
theorem treeStage_slalom (N : CTM.{u}) {X w k c g : ZFSet.{u}} {hX : X ∈ N.carrier}
    {hw : w ∈ N.carrier} {hk : k ∈ N.carrier} {hc : c ∈ N.carrier} {hg : g ∈ N.carrier}
    {H : Set ZFSet.{u}} (hH : IsGeneric (treeStage N.carrier hX hw hk hc hg) H) :
    Slalom N.carrier (N.extend _ hH).carrier := by
  by_cases h : IsTask N.carrier w (treeOf N.carrier X w k c g)
  · revert hH
    rw [treeStage_tree h]
    intro hH d _ _ _ h1 Y hY f hf hff
    have hfN := souslinTree_sequence_mem N _ h.2 hH hY hf hff
    refine ⟨f, ⟨hfN, hff.1, fun n ↦ ?_⟩, fun _ h ↦ h⟩
    have hs : (slice f n).Subsingleton := fun x hx y hy ↦
      (isFunction_of_isFunc hff).2 _ _ _ hx hy
    exact (Set.encard_le_one_iff_subsingleton.mpr hs).trans (by exact_mod_cast h1 n)
  · revert hH
    rw [treeStage_one h]
    exact fun hH ↦ onePoset_finitelyDecisive.slalom hH

/-- A Souslin tree which is used as an iterand is not a Souslin tree in larger models with the same
`ω₁`. -/
theorem not_souslinTree_of_generic (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {H : Set ZFSet.{u}}
    (hH : IsGeneric (b3SouslinTreePoset S hS hT) H) {W : Set ZFSet.{u}} [TransitiveModel W]
    (hW : (N.extend _ hH).carrier ⊆ W) (h1 : aleph1In W = aleph1In N.carrier) :
    ¬IsBinarySouslinTreeIn W S := by
  intro hSW
  have hle {s t : ZFSet.{u}} := b3SouslinTreePoset_le_iff hS hT (s := s) (t := t)
  have hg {s} : s ∈ genericSet (b3SouslinTreePoset S hS hT) H ↔ s ∈ H := mem_genericSet hH.subset
  refine souslinTree_no_filter (hW (subset_genericExtension _ hH.one_mem hS)) hSW
    (hW (genericSet_mem_genericExtension _ hH.toIsFilter)) (fun s hs ↦ hH.subset (hg.mp hs))
    (fun s hs t ht ↦ ?_) fun α hα ↦ ?_
  · obtain ⟨r, hr, hrs, hrt⟩ := hH.directed (hg.mp hs) (hg.mp ht)
    exact ⟨r, hg.mpr hr, (hle.mp hrs).2.2, (hle.mp hrt).2.2⟩
  · have hα' : α ∈ aleph1In N.carrier := h1 ▸ hα
    have hQ : Definable1 N.carrier (fun s ↦ α ∈ dom s) :=
      ((PureDelta0.mem_dom 1 0).toDefinable1 (M := N.carrier) [α]
        (by simpa using trans aleph1In_mem hα')).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨s, hs, hαs, -⟩ := hH.meets_definable_denseBelow hH.one_mem hQ fun q hq _ ↦ by
      have ho := isOrdinal_aleph1In (M := N.carrier)
      have hq' : q ∈ S := hq
      obtain ⟨r, hr, hrd, hqr⟩ := hT.2.2.2.2.1 q hq' (insert α α ∪ dom q)
        (union_mem_of_isOrdinal ho (isLimitOrdinal_aleph1In.2.2 α hα') (hT.isOrdinal_dom hq'))
        fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      exact ⟨r, hr, hle.mpr ⟨hr, hq', hqr⟩,
        hrd ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    exact ⟨s, hg.mpr hs, hαs⟩

/-! ### The formula -/

/-- The set `T` is the decoded set and it is a Souslin tree, for the formula below. -/
def TaskOn (W : Set ZFSet.{u}) (T : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ t ∈ W, t ∈ T ↔ t ⊆ ρ 2 ∧ ∃ ξ ∈ ρ 6, ∀ z ∈ ρ 2, z ∈ t ↔ ∃ η ∈ ρ 6, ZFSet.pair z η ∈ ρ 11 ∧
    ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair ξ η) ∈ ρ 9) ∧
  ¬HasInjectionIn W (ρ 6) (ρ 7) ∧ Realize W (ZFFormula.isBinarySouslinTreeF 8 7 9 0) (envCons T ρ)

/-- The formula for the order. -/
def TreeOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∃ T ∈ W, TaskOn W T ρ ∧ ρ 0 ∈ T ∧ ρ 1 ∈ T ∧ ρ 1 ⊆ ρ 0) ∨
    (¬(∃ T ∈ W, TaskOn W T ρ) ∧ ρ 0 = ρ 3 ∧ ρ 1 = ρ 3)

open CanjarIteration in
private theorem pure_taskOn : PureFormula (fun W (ρ : ℕ → ZFSet.{u}) ↦
    TaskOn W (ρ 0) fun i ↦ ρ (i + 1)) := by
  unfold TaskOn
  refine .and (pure_all ?_) ((PureFormula.hasInjectionIn 7 8).not.and
    ⟨ZFFormula.isBinarySouslinTreeF 8 7 9 0, fun T _ ρ _ ↦ ?_⟩)
  · refine (PureDelta0.mem 0 1).toPureFormula.iff ((PureDelta0.subset 0 4).toPureFormula.and
      (pure_bex 8 (pure_ball 5 ((PureDelta0.mem 0 2).toPureFormula.iff (pure_bex 10
        ((PureDelta0.pair_mem 1 0 16).toPureFormula.and (pure_bex 15 (pure_triple 0 3 1 15))))))))
  · have : ρ = envCons (ρ 0) fun i ↦ ρ (i + 1) := by
      funext i
      cases i <;> rfl
    rw [← this]

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_treeOn : PureFormula (TreeOn.{u}) := by
  unfold TreeOn
  exact (pure_ex (pure_taskOn.and ((PureDelta0.mem 1 0).toPureFormula.and
    ((PureDelta0.mem 2 0).toPureFormula.and (PureDelta0.subset 2 1).toPureFormula)))).or
      ((pure_ex pure_taskOn).not.and ((PureDelta0.eq 0 3).toPureFormula.and
        (PureDelta0.eq 1 3).toPureFormula))

section Spec

variable (M : CTM.{u}) {k : ZFSet.{u}} (hk : k ∈ M.carrier)

/-- The set of all pairs of a countable ordinal and a digit. -/
def digits (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (aleph1In M) (zfNat 2)

/-- The set of all digits belongs to the model. -/
theorem digits_mem {M : Set ZFSet.{u}} [TransitiveModel M] : digits M ∈ M :=
  prod_mem aleph1In_mem (trans omega_mem (zfNat_mem_omega 2))

/-- The parameters of the formula. -/
def treePar (k : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 2 => digits M.carrier
  | 6 => aleph1In M.carrier
  | 7 => ZFSet.omega
  | 8 => zfNat 2
  | 11 => k
  | _ => ∅

variable {M} in
/-- The formula describes the order of the iterand. -/
theorem treeOn_iff {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M.carrier ⊆ N) {c g : ZFSet.{u}}
    (hc : c ∈ N) (hg : g ∈ N) {σ τ : ZFSet.{u}} :
    TreeOn N (assign (treePar M k) c g σ τ) ↔ (treeStage N (hN digits_mem) (hN aleph1In_mem)
      (hN hk) hc hg).Le σ τ := by
  let T := treeOf N (digits M.carrier) (aleph1In M.carrier) k c g
  have hX : digits M.carrier ∈ N := hN digits_mem
  have hT : T ∈ N := treeOf_mem hX (hN aleph1In_mem) (hN hk) hc hg
  have hw : (¬HasInjectionIn N (aleph1In M.carrier) ZFSet.omega) ↔
      aleph1In M.carrier = aleph1In N := by
    refine ⟨fun h ↦ eq_aleph1In_of_char (hN aleph1In_mem) isOrdinal_aleph1In h fun i hi ↦ ?_,
      fun h ↦ ?_⟩
    · obtain ⟨f, hf, h⟩ := isCountableIn_of_mem_aleph1In hi
      exact ⟨f, hN hf, h⟩
    · rw [h]
      exact not_isCountableIn_aleph1In
  have hr (S) (hS : S ∈ N) (h : aleph1In M.carrier = aleph1In N) :
      Realize N (ZFFormula.isBinarySouslinTreeF 8 7 9 0)
        (envCons S (assign (treePar M k) c g σ τ)) ↔ IsBinarySouslinTreeIn N S :=
    realize_isBinarySouslinTreeF (w := 8) (w1 := 7) (two := 9) (T := 0) rfl h rfl hS
  have key (S) (hS : S ∈ N) : TaskOn N S (assign (treePar M k) c g σ τ) ↔
      S = T ∧ IsTask N (aleph1In M.carrier) T := by
    have hd : (∀ t ∈ N, t ∈ S ↔ t ⊆ digits M.carrier ∧ ∃ ξ ∈ aleph1In M.carrier,
        ∀ z ∈ digits M.carrier, z ∈ t ↔ ∃ η ∈ aleph1In M.carrier, ZFSet.pair z η ∈ k ∧
          ∃ p ∈ g, ZFSet.pair p (ZFSet.pair ξ η) ∈ c) ↔ S = T := by
      have hi {t} (ht : t ∈ N) : t ∈ T ↔ t ⊆ digits M.carrier ∧ ∃ ξ ∈ aleph1In M.carrier,
          ∀ z ∈ digits M.carrier, z ∈ t ↔ ∃ η ∈ aleph1In M.carrier, ZFSet.pair z η ∈ k ∧
            ∃ p ∈ g, ZFSet.pair p (ZFSet.pair ξ η) ∈ c := by
        change _ ∈ treeOf _ _ _ _ _ _ ↔ _
        rw [treeOf, ZFSet.mem_sep, mem_powersetIn hX, and_iff_right ht]
      constructor
      · exact fun h ↦ ZFSet.ext fun t ↦ ⟨fun ht ↦
          (hi (trans hS ht)).mpr ((h t (trans hS ht)).mp ht),
          fun ht ↦ (h t (trans hT ht)).mpr ((hi (trans hT ht)).mp ht)⟩
      · rintro rfl t ht
        exact hi ht
    refine (and_congr hd (and_congr hw Iff.rfl)).trans ?_
    refine ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, h1 ▸ ?_⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h2, ?_⟩⟩
    · exact (hr S hS h2).mp h3
    · exact (hr S hS h2).mpr (h1 ▸ h3)
  have hex : (∃ S ∈ N, TaskOn N S (assign (treePar M k) c g σ τ)) ↔
      IsTask N (aleph1In M.carrier) T :=
    ⟨fun ⟨S, hS, h⟩ ↦ ((key S hS).mp h).2, fun h ↦ ⟨T, hT, (key T hT).mpr ⟨rfl, h⟩⟩⟩
  rw [treeStage_le, TreeOn, hex]
  refine or_congr ⟨?_, fun ⟨h, h'⟩ ↦ ⟨T, hT, (key T hT).mpr ⟨rfl, h⟩, h'⟩⟩ Iff.rfl
  rintro ⟨S, hS, h, h'⟩
  obtain ⟨he, ht⟩ := (key S hS).mp h
  subst he
  exact ⟨ht, h'⟩

/-- The posets given by the decoded trees. -/
def treeData : Described M.carrier where
  form := TreeOn
  par := treePar M k
  X := digits M.carrier
  one := ∅
  pure := pure_treeOn
  par_mem i := by
    unfold treePar
    split
    exacts [digits_mem, aleph1In_mem, omega_mem, trans omega_mem (zfNat_mem_omega 2), hk,
      empty_mem _]
  X_mem := digits_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset := fun N _ hN _ _ hc hg ↦
    treeStage N (hN digits_mem) (hN aleph1In_mem) (hN hk) hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ treeStage_one_eq
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ treeStage_subset
  form_iff := fun _ _ hN _ _ hc hg _ _ _ _ ↦ treeOn_iff hk hN hc hg

variable {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iteration of the decoded trees. -/
abbrev treeSpec : CSIterSpec M (aleph2In M.carrier) := (treeData M hk).spec hb

/-- The decoded trees satisfy the isomorphism condition. -/
theorem supplies_tree_isPicIn : Supplies (treeSpec M hk hb) fun N Q ↦ IsPicIn N.carrier Q :=
  (treeData M hk).supplies_spec hb fun _ hN _ _ hc hg ↦
    treeStage_isPicIn (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
      (hg := hg)

/-- The decoded trees have the slalom property. -/
theorem supplies_tree_slalom : Supplies (treeSpec M hk hb) fun N Q ↦
    ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier :=
  (treeData M hk).supplies_spec hb fun N hN _ _ hc hg _ hH ↦
    treeStage_slalom N (hX := hN digits_mem) (hw := hN aleph1In_mem) (hk := hN hk) (hc := hc)
      (hg := hg) hH

/-- The decoded trees give bounding extensions. -/
theorem supplies_tree_givesBounding : Supplies (treeSpec M hk hb) GivesBounding :=
  (supplies_tree_slalom M hk hb).mono fun _ _ h H hH ↦ (h H hH).bounding

/-- The names of the nodes are small. -/
theorem treeSpec_small (γ : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (treeSpec M hk hb).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have h2w : zfNat.{u} 2 ⊆ aleph1In M.carrier := fun x hx ↦
    hsub (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hss : digits M.carrier ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    fun z hz ↦ by
      obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, h2w hi⟩
  refine (treeData M hk).names_small hcc hs (fun z hz ↦ ?_)
    (hasInjectionIn_trans digits_mem (prod_mem h1 h1) h1 (hasInjectionIn_of_subset digits_mem hss)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub))
  obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hss hz)
  exact small_pair (hsm ha) (hsm hi)

end Spec

end TopologyByExample.Forcing.BoundedQSet
