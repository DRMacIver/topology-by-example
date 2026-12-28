/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.FarRelationRows.CopyForm
public import TopologyByExample.Forcing.SequentialModels.LeastOrder
public import TopologyByExample.Forcing.SymmetricSystems.InfPoset
import TopologyByExample.Forcing.FarRelationRows.TotallyProper
import TopologyByExample.Forcing.ProperIteration.Guarded

/-!
# Iterands with small names

Let `A` be a definable iterand of a countable support iteration. We replace each of its posets by a
copy on the pairs of ordinals below `ω₂`. The new iterand has small names, so it may be used in an
iteration of length `ω₂` together with bookkeeping, and it has the same generic extensions as the
iterand `A` at all stages at which the posets of `A` have small conditions and `2^ℵ₁ ≤ ℵ₂`. We also
define the iterand which is a copy of the infinite sets of natural numbers modulo finite sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting SymmetricSystems

/-! ### Posets with one condition -/

section Trivial

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {X r : ZFSet.{u}} {hX : X ∈ N} {hr : r ∈ N} {h : IsOrderOn X r}

theorem eq_empty_of_trivial (he : r = trivialOrder) : ∀ p ∈ (orderPoset hX hr h).P, p = ∅ := by
  intro p hp
  have hp := (mem_orderPoset.mp hp).2
  rw [he] at hp
  exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hp)).1

theorem totallyProper_trivial (he : r = trivialOrder) : TotallyProper N (orderPoset hX hr h) :=
  totallyProper_of_subsingleton fun p hp q hq ↦
    (eq_empty_of_trivial he p hp).trans (eq_empty_of_trivial he q hq).symm

theorem isPicIn_trivial (he : r = trivialOrder) : IsPicIn N (orderPoset hX hr h) := by
  refine isPicIn_of_countable (totallyProper_trivial he).isProperIn fun p hp ↦ ?_
  rw [eq_empty_of_trivial he p hp]
  exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

/-- A default iterand for stages where no action is required. -/
theorem exists_trivial_pic (N : Set ZFSet.{u}) [TransitiveModel N] :
    ∃ Q : ForcingPoset N, Q.one = ∅ ∧ IsPicIn N Q ∧ TotallyProper N Q := by
  have hX : ({∅} : ZFSet.{u}) ∈ N := singleton_mem (empty_mem _)
  have hr : trivialOrder ∈ N := singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  have ho := isOrderOn_trivialOrder (ZFSet.mem_singleton.mpr rfl : ∅ ∈ ({∅} : ZFSet.{u}))
  exact ⟨orderPoset hX hr ho, rfl, isPicIn_trivial rfl, totallyProper_trivial rfl⟩

end Trivial

/-! ### Small conditions -/

/-- Small sets remain small in generic extensions. -/
theorem small_extend {M : CTM.{u}} (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    PartitionForcing.Small M.carrier ⊆ PartitionForcing.Small (M.extend P hG).carrier := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro x hx
  have hxM := trans PartitionForcing.small_mem hx
  have ht := tc_mem hxM
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨e, he, hi⟩ := PartitionForcing.small_size hx
  have h : HasInjectionIn (M.extend P hG).carrier (aleph1In M.carrier)
      (aleph1In (M.extend P hG).carrier) :=
    hasInjectionIn_of_subset (hs h1) (aleph1In_subset_of_subset hs)
  exact (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mpr ⟨hs hxM, _,
    aleph1In_mem_aleph2In, hasInjectionIn_trans (hs ht) (hs h1) aleph1In_mem ⟨e, hs he, hi⟩ h⟩

variable {M : CTM.{u}}

/-! ### Chosen orders as iterands -/

/-- The set of possible conditions. -/
abbrev Pairs (M : CTM.{u}) : ZFSet.{u} := pairs (aleph2In M.carrier)

theorem pairs_small : Pairs M ⊆ PartitionForcing.Small M.carrier := by
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact PartitionForcing.small_empty
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    have hs {i} (hi : i ∈ aleph2In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
      ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In hi
    exact PartitionForcing.small_pair (hs ha) (hs hb)

section Chosen

variable {X : ZFSet.{u}} (E : Choice M X)

/-- If the formula of the choice gives a property of the poset, and posets with one condition have
the property, then the iterand has the property. -/
theorem supplies_of_form {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ β ∈ aleph2In M.carrier, ∀ (P : ForcingPoset M.carrier), P.one = ∅ →
      ∀ G (hG : IsGeneric P G), ∀ r (hX : X ∈ (M.extend P hG).carrier)
        (hr : r ∈ (M.extend P hG).carrier) (ho : IsOrderOn X r),
          E.form (M.extend P hG).carrier (vars r (val G (E.aux β P.P P.le)) E.par) ∨
            r = trivialOrder → Φ (M.extend P hG) (orderPoset hX hr ho)) :
    Supplies E.orders.spec Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  have hβM := trans aleph2In_mem hβ
  rw [E.orders.eval_eq hβM P ho Q h₁ h₂ h₃ hK]
  refine h β hβ P ho K hK _ _ _ _ ?_
  rcases E.orders.trivial_or hβM P ho with ⟨hcc, hs⟩ | h
  · exact (E.chosen hβM P ho hcc hs hK).2.imp_right (·.2)
  · exact .inr (h K hK)

/-- If some order has the property of the choice, then the chosen order has this property. -/
theorem form_of_exists {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h : ∃ r ∈ (M.extend P hG).carrier, IsOrderOn X r ∧
      E.form (M.extend P hG).carrier (vars r (val G (E.aux β P.P P.le)) E.par)) :
    E.form (M.extend P hG).carrier
      (vars (val G (E.orders.name β P.P P.le)) (val G (E.aux β P.P P.le)) E.par) :=
  (E.chosen hβ P ho hcc hs hG).2.resolve_right fun h' ↦ h'.1 h

/-- The conditions of the chosen orders are small. -/
theorem supplies_choice_small : Supplies E.orders.spec fun N Q ↦
    Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_of_form _ fun _ _ P _ _ hG _ _ _ _ _ _ hx ↦
    small_extend P hG (E.X_small (mem_orderPoset.mp hx).1)

end Chosen

/-! ### Small copies of an iterand -/

section Copy

variable (A : CSIterSpec M (aleph2In M.carrier))

/-- The formula for copies of the poset which is given by a pair. -/
def PairForm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ P ∈ T, ∃ le ∈ T, ρ 1 = ZFSet.pair P le ∧ CopyF T (ρ 0) P le

theorem pure_pairForm : PureFormula (PairForm.{u}) :=
  pure_ex (pure_ex ((PureDelta0.isPair 1 0 3).toPureFormula.and (pure_copyF 2 1 0)))

/-- The name for the poset of `A`. -/
def pairName (β P le : ZFSet.{u}) : ZFSet.{u} :=
  opairName ∅ (A.stageQP β P le) (A.stageQle β P le)

open Classical in
/-- **The small copies of an iterand.** -/
def copyChoice : Choice M (Pairs M) where
  form := PairForm
  par := fun _ ↦ ∅
  aux β P le := (if β ∈ aleph2In M.carrier then pairName A else fun _ _ _ ↦ ∅) β P le
  pure := pure_pairForm
  par_mem := fun _ ↦ empty_mem _
  X_mem := pairs_mem aleph2In_mem
  X_small := pairs_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem {β P le} hβ hP hl := by
    split_ifs
    · exact opairName_mem (empty_mem _) (A.stageQP_mem β P le hβ hP hl)
        (A.stageQle_mem β P le hβ hP hl)
    · exact empty_mem _
  definable_aux := by
    refine definable_ite aleph2In_mem ?_ ?_
    · have h0 := empty_mem M.carrier
      have h1 := A.stageQP_def.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | _ => 1)
      have h2 := A.stageQle_def.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | _ => 0)
      have h3 : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 5 = opairName ∅ (ρ 1) (ρ 0) :=
        ((definable3_opairName h0).reindex (fun | 0 => 1 | 1 => 0 | _ => 5)).of_iff
          fun _ _ ↦ Iff.rfl
      refine (DefinablePred.ex (DefinablePred.ex (h1.and (h2.and h3)))).of_iff fun ρ hρ ↦ ?_
      constructor
      · rintro ⟨x, -, y, -, hx, hy, h⟩
        change x = A.stageQP (ρ 0) (ρ 1) (ρ 2) at hx
        change y = A.stageQle (ρ 0) (ρ 1) (ρ 2) at hy
        change ρ 3 = opairName ∅ x y at h
        rwa [hx, hy] at h
      · exact fun h ↦ ⟨_, A.stageQP_mem _ _ _ (hρ 0) (hρ 1) (hρ 2), _,
          A.stageQle_mem _ _ _ (hρ 0) (hρ 1) (hρ 2), rfl, rfl, h⟩
    · have h0 := empty_mem M.carrier
      exact DefinablePred.of_iff (by zfdef : DefinablePred M.carrier fun ρ ↦ ρ 3 = ∅)
        fun _ _ ↦ Iff.rfl
  isName_aux {β} hβ P ho := by
    split_ifs with h
    · obtain ⟨Q, -, h1, h2, -⟩ := A.stage_forced β h P ho
      exact isName_opairName (ho ▸ P.one_mem_P) (h1 ▸ Q.Q_P_name) (h2 ▸ Q.Q_le_name)
    · exact isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim

variable {A} {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (P : ForcingPoset M.carrier)
  (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hβ ho in
/-- The value of the name for the poset of `A`. -/
theorem val_copy_aux (Q : ForcedPosetData M P) (h₁ : Q.qP = A.stageQP β P.P P.le)
    (h₂ : Q.qLe = A.stageQle β P.P P.le) :
    val G ((copyChoice A).aux β P.P P.le) = ZFSet.pair (Q.eval hG).P (Q.eval hG).le := by
  have h : (copyChoice A).aux β P.P P.le = pairName A β P.P P.le := by
    simp only [copyChoice, ite_eq_left hβ]
  rw [h, pairName, val_opairName (ho ▸ hG.one_mem), Q.eval_P hG, Q.eval_le hG, h₁, h₂]

include hβ ho in
/-- The meaning of the formula for the small copies. -/
theorem copy_form_iff (Q : ForcedPosetData M P) (h₁ : Q.qP = A.stageQP β P.P P.le)
    (h₂ : Q.qLe = A.stageQle β P.P P.le) {r : ZFSet.{u}} :
    (copyChoice A).form (M.extend P hG).carrier
      (vars r (val G ((copyChoice A).aux β P.P P.le)) (copyChoice A).par) ↔
        CopyF (M.extend P hG).carrier r (Q.eval hG).P (Q.eval hG).le := by
  rw [val_copy_aux hβ P ho hG Q h₁ h₂]
  constructor
  · rintro ⟨_, -, _, -, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  · exact fun h ↦ ⟨_, (Q.eval hG).P_mem, _, (Q.eval hG).le_mem, rfl, h⟩

/-- A restriction of the isomorphism condition to selected pairs transfers to the small copies. -/
theorem supplies_copy_transfersPic {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hA : Supplies A Φ) (ht : ∀ N Q R, Φ N Q → TransfersPic Q R → Φ N R)
    (htriv : ∀ N R, IsPicIn N.carrier R → Φ N R) : Supplies (copyChoice A).orders.spec Φ := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
    exact ht _ _ _ (hA β hβ P ho Q h₁ h₂ h₃ G hG) ((copyF_iff hX hr hor _).mp h).2.1
  · exact htriv _ _ (isPicIn_trivial h)

/-- The small copies satisfy the isomorphism condition if the iterand does. -/
theorem supplies_copy_isPicIn (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    Supplies (copyChoice A).orders.spec fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_copy_transfersPic hA (fun _ _ _ h ht ↦ ht.isPicIn h) (fun _ _ h ↦ h)

/-- The small copies are totally proper if the iterand is. -/
theorem supplies_copy_totallyProper (hA : Supplies A fun N Q ↦ TotallyProper N.carrier Q) :
    Supplies (copyChoice A).orders.spec fun N Q ↦ TotallyProper N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · obtain ⟨Q, -, h₁, h₂, h₃⟩ := A.stage_forced β hβ P ho
    rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
    exact ((copyF_iff hX hr hor _).mp h).2.2 (hA β hβ P ho Q h₁ h₂ h₃ G hG)
  · exact totallyProper_trivial h

include ho in
/-- **The small copy is a copy.** -/
theorem exists_isCopy (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerOneLeTwoIn (M.extend P hG).carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier)
    (Q : ForcedPosetData M P) (h₁ : Q.qP = A.stageQP β P.P P.le)
    (h₂ : Q.qLe = A.stageQle β P.P P.le)
    (hQ : (Q.eval hG).P ⊆ PartitionForcing.Small (M.extend P hG).carrier) :
    ∃ π, IsCopy ((copyChoice A).orders.stagePoset P ho hG (trans aleph2In_mem hβ))
      (Q.eval hG) π := by
  have hβM := trans aleph2In_mem hβ
  obtain ⟨r, hr, hor, h⟩ := exists_copyF hpw (Q.eval hG) hQ
  rw [h2] at hor
  have h := form_of_exists (copyChoice A) hβM P ho hcc hs hG
    ⟨r, hr, hor, (copy_form_iff hβ P ho hG Q h₁ h₂).mpr h⟩
  rw [copy_form_iff hβ P ho hG Q h₁ h₂] at h
  exact ((copyF_iff _ _ _ _).mp h).1

end Copy

/-! ### Infinite sets modulo finite sets -/

section Inf

/-- The formula for the infinite sets of natural numbers and their order. -/
def InfF (T : Set ZFSet.{u}) (w P le : ZFSet.{u}) : Prop :=
  (∀ a ∈ T, a ∈ P ↔ a ⊆ w ∧ ∀ m ∈ w, ∃ n ∈ a, m ∈ n) ∧
    ∀ z ∈ T, z ∈ le ↔ ∃ a ∈ P, ∃ b ∈ P, z = ZFSet.pair a b ∧ ∃ m ∈ w, ∀ n ∈ a, m ∈ n → n ∈ b

theorem infF_iff {V : Set ZFSet.{u}} [TransitiveModel V] {P le : ZFSet.{u}} (hP : P ∈ V)
    (hle : le ∈ V) : InfF V ZFSet.omega P le ↔ P = (infPoset V).P ∧ le = (infPoset V).le := by
  have hl {z : ZFSet.{u}} : z ∈ (infPoset V).le ↔ ∃ a ∈ infs V, ∃ b ∈ infs V,
      z = ZFSet.pair a b ∧ AlmostSubset a b := by
    dsimp only [infPoset]
    refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
    rintro ⟨a, ha, b, hb, rfl, -⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  constructor
  · rintro ⟨h1, h2⟩
    obtain rfl : P = infs V := ZFSet.ext fun a ↦ ⟨fun ha ↦
      mem_infs.mpr ⟨trans hP ha, (h1 a (trans hP ha)).mp ha⟩, fun ha ↦
        (h1 a (trans infs_mem ha)).mpr (mem_infs.mp ha).2⟩
    exact ⟨rfl, ZFSet.ext fun z ↦ ⟨fun hz ↦ hl.mpr ((h2 z (trans hle hz)).mp hz), fun hz ↦
      (h2 z (trans (infPoset V).le_mem hz)).mpr (hl.mp hz)⟩⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨fun a ha ↦ mem_infs.trans (and_iff_right ha), fun z _ ↦ hl⟩

/-- The formula for copies of the poset of infinite sets. -/
def InfForm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ P ∈ T, ∃ le ∈ T, InfF T (ρ 2) P le ∧ CopyF T (ρ 0) P le

theorem pure_infForm : PureFormula (InfForm.{u}) := by
  refine pure_ex (pure_ex (.and ?_ (pure_copyF 2 1 0)))
  unfold InfF
  refine .and (pure_all ((PureDelta0.mem 0 2).toPureFormula.iff ?_))
    (pure_all ((PureDelta0.mem 0 1).toPureFormula.iff (pure_bex 2 (pure_bex 3
      (.and (PureDelta0.isPair 1 0 2).toPureFormula ?_)))))
  all_goals pure_terms

variable (M) in
/-- **The iterand which adds a generic filter for the infinite sets modulo finite sets.** -/
def infChoice : Choice M (Pairs M) where
  form := InfForm
  par := fun _ ↦ ZFSet.omega
  aux _ _ _ := ∅
  pure := pure_infForm
  par_mem := fun _ ↦ omega_mem
  X_mem := pairs_mem aleph2In_mem
  X_small := pairs_small
  empty_mem_X := ZFSet.mem_insert _ _
  aux_mem _ _ _ := empty_mem _
  definable_aux := by
    have h0 := empty_mem M.carrier
    zfdef
  isName_aux _ _ _ := isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim

theorem inf_form_iff {V : Set ZFSet.{u}} [TransitiveModel V] {r a : ZFSet.{u}} :
    InfForm V (vars r a fun _ ↦ ZFSet.omega) ↔ CopyF V r (infPoset V).P (infPoset V).le := by
  constructor
  · rintro ⟨P, hP, le, hle, h, h'⟩
    obtain ⟨rfl, rfl⟩ := (infF_iff hP hle).mp h
    exact h'
  · exact fun h ↦ ⟨_, (infPoset V).P_mem, _, (infPoset V).le_mem,
      (infF_iff (infPoset V).P_mem (infPoset V).le_mem).mpr ⟨rfl, rfl⟩, h⟩

theorem supplies_inf_isPicIn :
    Supplies (infChoice M).orders.spec fun N Q ↦ IsPicIn N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · exact ((copyF_iff hX hr hor (infPoset _)).mp (inf_form_iff.mp h)).2.1.isPicIn isPicIn_infPoset
  · exact isPicIn_trivial h

/-- The iterand which adds a generic filter for the infinite sets is totally proper. -/
theorem supplies_inf_totallyProper :
    Supplies (infChoice M).orders.spec fun N Q ↦ TotallyProper N.carrier Q := by
  refine supplies_of_form _ fun β hβ P ho G hG r hX hr hor h ↦ ?_
  rcases h with h | h
  · exact ((copyF_iff hX hr hor (infPoset _)).mp (inf_form_iff.mp h)).2.2
      (totallyProper_of_isCountablyClosedIn infPoset_isCountablyClosed)
  · exact totallyProper_trivial h

variable {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
  (ho : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem infs_small {V : Set ZFSet.{u}} [TransitiveModel V] :
    infs V ⊆ PartitionForcing.Small V := fun _ ha ↦
  subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In (mem_infs.mp ha).1
    PartitionForcing.omega_small (infs_omega ha)

/-- The iterand is a copy of the infinite sets modulo finite sets. -/
theorem exists_isCopy_inf (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) (hpw : PowerOneLeTwoIn (M.extend P hG).carrier)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier) :
    ∃ π, IsCopy ((infChoice M).orders.stagePoset P ho hG hβ)
      (infPoset (M.extend P hG).carrier) π := by
  obtain ⟨r, hr, hor, h⟩ := exists_copyF hpw (infPoset (M.extend P hG).carrier) infs_small
  rw [h2] at hor
  have h := form_of_exists (infChoice M) hβ P ho hcc hs hG ⟨r, hr, hor, inf_form_iff.mpr h⟩
  exact ((copyF_iff _ _ _ (infPoset _)).mp (inf_form_iff.mp h)).1

end Inf

end TopologyByExample.Forcing.FarRelationRows
