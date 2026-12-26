/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
public import TopologyByExample.Forcing.Layer017
public import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.Internal.ElementarySeparation
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Totally proper iterands and Cohen forcing are row preserving

A poset is totally proper if below each condition of a countable elementary submodel N there is
a condition which lies below a member in N of each dense set in N, so that it decides the
generic filter on N. Such posets are proper and add no sets of natural numbers.

For Cohen forcing each condition r has a reduction to N, a condition of N all of whose
extensions in N are compatible with r. This suffices too, for every poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {θ N D T : ZFSet.{u}}

/-! ### Totally proper posets -/

/-- Below each condition of a countable elementary submodel there is a condition deciding the
generic filter on the submodel. -/
def TotallyProper (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ ∈ V, IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    ∀ N, IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N →
      ∀ T ∈ Q.P, T ∈ N → ∃ S, Q.Le S T ∧
        ∀ D ∈ N, D ⊆ Q.P → Q.IsDense D → ∃ d ∈ D, d ∈ N ∧ Q.Le S d

/-- Totally proper posets are proper. -/
theorem TotallyProper.isProperIn (h : TotallyProper V Q) : IsProperIn V Q := by
  intro θ hθ hr h1 hp N hn hP hl T hT hTN
  obtain ⟨S, hS, hd⟩ := h θ hθ hr h1 hp N hn hP hl T hT hTN
  refine ⟨S, hS.mem_left, hS, hS.mem_left, fun D hD hs hden r hr' ↦ ?_⟩
  obtain ⟨d, hd, hdN, hSd⟩ := hd D hD hs hden
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, r, hr'.mem_left, .refl hr'.mem_left, hr'.trans hSd⟩

/-- Every set of V and every condition belong to a countable elementary submodel. -/
theorem exists_submodel (Q : ForcingPoset V) (hD : D ∈ V) (hT : T ∈ Q.P) :
    ∃ θ ∈ V, IsRegularCardinalIn V θ ∧ aleph1In V ∈ θ ∧
      powersetIn V Q.P ∈ heredCardLtIn V θ ∧ ∃ N,
        IsCountableElemSubmodel V N (heredCardLtIn V θ) ∧ Q.P ∈ N ∧ Q.le ∈ N ∧ D ∈ N ∧ T ∈ N := by
  have hx := pair_mem (pair_mem Q.P_mem Q.le_mem) (pair_mem hD (trans Q.P_mem hT))
  have hs := singleton_mem hx
  obtain ⟨θ, ht, hr, hl, hh⟩ :=
    exists_regular_uncountable_cardinal_with (insert_mem (powersetIn_mem Q.P_mem) hs)
  have tr := heredCardLtIn_isTransitive ht hr.1
  obtain ⟨N, _, hn, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem ht) hs
    (fun _ hi ↦ tr _ hh (ZFSet.mem_insert_of_mem _ hi)) (isCountableIn_singleton hx)
  obtain ⟨a, b⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 (hn (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨hP, hL⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 a
  obtain ⟨hD', hT'⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 b
  exact ⟨θ, ht, hr, hl, tr _ hh (ZFSet.mem_insert _ _), N, he, hP, hL, hD', hT'⟩

/-- In a totally proper poset each table can be settled below each condition. -/
theorem TotallyProper.exists_settles (h : TotallyProper V Q) (hD : D ∈ V) (hT : T ∈ Q.P) :
    ∃ S, Q.Le S T ∧ Settles Q D S := by
  obtain ⟨θ, hθ, hr, h1, hp, N, hn, hP, hl, hDN, hTN⟩ := exists_submodel Q hD hT
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨S, hS, hd⟩ := h θ hθ hr h1 hp N hn hP hl T hT hTN
  refine ⟨S, hS, fun i hi ↦ ?_⟩
  have hiN := elemSubmodel_omega_subset hθ hr hw hn.2.2 ⟨_, hP⟩ hi
  let Z := ZFSet.sep (fun t ↦ (∃ a ∈ Q.P, Q.Le t a ∧ ZFSet.pair a i ∈ D) ∨
    ∀ a ∈ Q.P, Q.Le a t → ZFSet.pair a i ∉ D) Q.P
  have hZ : Z ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hP
      ((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.pair_mem 0 5 4))).or (PureDelta0.ball 1 ((PureDelta0.pair_mem 0 1 3).imp
          (PureDelta0.pair_mem 0 5 4).not))) [Q.P, Q.le, D, i] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  obtain ⟨d, hdZ, -, hSd⟩ := hd Z hZ ZFSet.sep_subset fun p hp ↦ by
    by_cases hc : ∃ a ∈ Q.P, Q.Le a p ∧ ZFSet.pair a i ∈ D
    · obtain ⟨a, ha, hap, haD⟩ := hc
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, .inl ⟨a, ha, .refl ha, haD⟩⟩, hap⟩
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun a ha hap haD ↦ hc ⟨a, ha, hap, haD⟩⟩, .refl hp⟩
  rcases (ZFSet.mem_sep.mp hdZ).2 with ⟨a, ha, hda, h⟩ | h
  · exact .inl ⟨a, ha, hSd.trans hda, h⟩
  exact .inr fun a ha haS ↦ h a ha (haS.trans hSd)

/-- Totally proper posets are row preserving, for every set of indices. -/
theorem _root_.TopologyByExample.Forcing.IndexedRows.rowPreserving_of_totallyProper
    (h : TotallyProper V Q) : IndexedRows.RowPreserving V Q :=
  IndexedRows.rowPreserving_of_settles h.isProperIn fun _ hD _ hT ↦ h.exists_settles hD hT

/-- Totally proper posets are row preserving. -/
theorem TotallyProper.rowPreserving (h : TotallyProper V Q) : RowPreserving V Q :=
  .of_indexed (IndexedRows.rowPreserving_of_totallyProper h)

/-! ### Posets with reductions -/

/-- Each condition has a reduction to each countable elementary submodel. -/
def HasReductions (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ {θ N : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N →
    ∀ r ∈ Q.P, ∃ t ∈ N, t ∈ Q.P ∧ ∀ a ∈ N, Q.Le a t → ∃ s ∈ Q.P, Q.Le s r ∧ Q.Le s a

/-- A poset with reductions is row preserving for every set of indices, and every condition
serves. -/
theorem _root_.TopologyByExample.Forcing.IndexedRows.rowPreserving_of_hasReductions
    (h : HasReductions V Q) : IndexedRows.RowPreserving V Q := by
  intro J e θ N H T hθ hr h1 _ hn hP hl _ _ _ _ hit _ hTP
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  refine ⟨T, .refl hTP, ⟨hTP, fun D hD hs hden r hr' ↦ ?_⟩, fun D hD hD' r hr' ↦ ?_⟩
  · obtain ⟨t, ht, htP, hc⟩ := h hθ hr h1 hn hP hl r hr'.mem_left
    obtain ⟨X, hX, hXN, hXt⟩ := elemSubmodel_dense_witness hθ hr hn.2.2 Q hP hl hD hden htP ht
    exact ⟨X, ZFSet.mem_inter.mpr ⟨hX, hXN⟩, hc X hXN hXt⟩
  · obtain ⟨t, ht, htP, hc⟩ := h hθ hr h1 hn hP hl r hr'.mem_left
    obtain ⟨X, hX, i, -, hi, hXD, hXt⟩ :=
      IndexedRows.choice_below hθ hr hw hn hP hl hit hD hD' ht htP
    exact ⟨X, ZFSet.mem_sep.mpr ⟨hXt.mem_left, i, hi, hXD⟩, hc X hX hXt⟩

/-- A poset with reductions is row preserving. -/
theorem HasReductions.rowPreserving (h : HasReductions V Q) : RowPreserving V Q :=
  .of_indexed (IndexedRows.rowPreserving_of_hasReductions h)

/-- A countable poset has reductions, since it is contained in each elementary submodel. -/
theorem HasReductions.of_countable (hc : IsCountableIn V Q.P) : HasReductions V Q := by
  intro θ N hθ hr h1 hn hP _ r hr'
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  exact ⟨r, elemSubmodel_countable_subset hθ hr hw hn.2.2 hP hc hr', hr', fun a _ ha ↦
    ⟨a, ha.mem_left, ha, .refl ha.mem_left⟩⟩

/-- Countable posets are row preserving, for every set of indices. -/
theorem _root_.TopologyByExample.Forcing.IndexedRows.rowPreserving_of_countable
    (hc : IsCountableIn V Q.P) : IndexedRows.RowPreserving V Q :=
  IndexedRows.rowPreserving_of_hasReductions (HasReductions.of_countable hc)

/-- Countable posets are row preserving. -/
theorem rowPreserving_of_countable (hc : IsCountableIn V Q.P) : RowPreserving V Q :=
  HasReductions.rowPreserving (HasReductions.of_countable hc)

/-- Every finite collection of elements of an elementary submodel belongs to the submodel. -/
private theorem finite_mem (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (hw : ZFSet.omega ∈ θ)
    (he : IsElemSubmodel (heredCardLtIn V θ) N) (hne : ∃ x, x ∈ N) {s : Set ZFSet.{u}}
    (hs : s.Finite) (hN : ∀ z ∈ s, z ∈ N) : ∃ a ∈ N, ∀ z, z ∈ a ↔ z ∈ s := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, elemSubmodel_empty_mem hθ hr hw he hne, fun z ↦ by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨a, ha, has⟩ := ih fun z hz ↦ hN z (.inr hz)
    exact ⟨insert x a, elemSubmodel_insert_mem hθ hr hw he (hN x (.inl rfl)) ha, fun z ↦ by
      rw [ZFSet.mem_insert_iff, has, Set.mem_insert_iff]⟩

/-- Adding any number of Cohen reals has reductions, by restriction to the submodel. -/
theorem hasReductions_cohen {κ : ZFSet.{u}} (hκ : κ ∈ V) :
    HasReductions V (cohenPoset V κ hκ) := by
  intro θ N hθ hr h1 hn hP hl r hr'
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨hrV, hrs, hrf, hrd⟩ := (mem_cohenPoset_P hκ).mp hr'
  have hfin : {z | z ∈ r ∧ z ∈ N}.Finite := by
    refine (hrd.finite.image fun x ↦ ZFSet.pair x (apply r x)).subset fun z ⟨hz, _⟩ ↦ ?_
    obtain ⟨x, y, rfl⟩ := hrf.1 z hz
    exact ⟨x, mem_dom.mpr ⟨y, hz⟩, by simp only [apply_eq_of_mem hrf hz]⟩
  obtain ⟨t, ht, htr⟩ := finite_mem hθ hr hw hn.2.2 ⟨_, hP⟩ hfin fun z hz ↦ hz.2
  have hts : t ⊆ r := fun z hz ↦ ((htr z).mp hz).1
  have htV := trans hn.1 ht
  have htP : t ∈ (cohenPoset V κ hκ).P := (mem_cohenPoset_P hκ).mpr
    ⟨htV, fun _ hz ↦ hrs (hts hz), ⟨fun z hz ↦ hrf.1 z (hts hz),
      fun x y z hy hz ↦ hrf.2 x y z (hts hy) (hts hz)⟩,
      isFiniteIn_of_subset (dom_mem htV) (dom_mem hrV) (fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact mem_dom.mpr ⟨y, hts hy⟩) hrd⟩
  refine ⟨t, ht, htP, fun a haN hat ↦ ?_⟩
  obtain ⟨haP, -, hta⟩ := (cohenPoset_le_iff hκ).mp hat
  obtain ⟨haV, has, haf, had⟩ := (mem_cohenPoset_P hκ).mp haP
  -- The two conditions agree where both are defined.
  have hag {x y z : ZFSet.{u}} (hy : ZFSet.pair x y ∈ a) (hz : ZFSet.pair x z ∈ r) : y = z := by
    have hxN := elemSubmodel_dom_subset hθ hr hw hn haN haV
      (isCountableIn_of_isFiniteIn (dom_mem haV) had) (mem_dom.mpr ⟨y, hy⟩)
    have hz2 := (ZFSet.pair_mem_prod.mp (hrs hz)).2
    have hzN := elemSubmodel_omega_subset hθ hr hw hn.2.2 ⟨_, hP⟩
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz2)
    exact haf.2 x y z hy (hta ((htr _).mpr
      ⟨hz, elemSubmodel_pair_mem hθ hr hw hn.2.2 hxN hzN⟩))
  have hu : a ∪ r ∈ (cohenPoset V κ hκ).P := by
    refine (mem_cohenPoset_P hκ).mpr ⟨union_mem haV hrV, fun z hz ↦ ?_, ⟨fun z hz ↦ ?_,
      fun x y z hy hz ↦ ?_⟩, ?_⟩
    · exact (ZFSet.mem_union.mp hz).elim (fun h ↦ has h) (fun h ↦ hrs h)
    · exact (ZFSet.mem_union.mp hz).elim (haf.1 z) (hrf.1 z)
    · rcases ZFSet.mem_union.mp hy with hy | hy <;> rcases ZFSet.mem_union.mp hz with hz | hz
      · exact haf.2 x y z hy hz
      · exact hag hy hz
      · exact (hag hz hy).symm
      · exact hrf.2 x y z hy hz
    refine isFiniteIn_of_subset (dom_mem (union_mem haV hrV))
      (union_mem (dom_mem haV) (dom_mem hrV)) (fun x hx ↦ ?_)
      (isFiniteIn_union (dom_mem haV) (dom_mem hrV) had hrd)
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hy).imp
      (fun h ↦ mem_dom.mpr ⟨y, h⟩) fun h ↦ mem_dom.mpr ⟨y, h⟩)
  exact ⟨a ∪ r, hu,
    (cohenPoset_le_iff hκ).mpr ⟨hu, hr', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩,
    (cohenPoset_le_iff hκ).mpr ⟨hu, haP, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩

/-- Adding any number of Cohen reals is row preserving. -/
theorem rowPreserving_cohen {κ : ZFSet.{u}} (hκ : κ ∈ V) :
    RowPreserving V (cohenPoset V κ hκ) :=
  HasReductions.rowPreserving (hasReductions_cohen hκ)

end TopologyByExample.Forcing.RowHitting
