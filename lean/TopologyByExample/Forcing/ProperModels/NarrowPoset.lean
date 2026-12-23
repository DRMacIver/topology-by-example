/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ProperModels.Stem
public import TopologyByExample.Forcing.RandomTreeIteration.Copy
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Sacks.Tree
import all TopologyByExample.Forcing.QSetIteration.Bookkeeping
import all TopologyByExample.Forcing.RandomTreeIteration.Reals

/-!
# The poset which makes the old reals meagre as an iterand

Code the finite binary sequences by natural numbers. A set of codes is narrow if there is a bound
for the number of its elements which code sequences of the same length. A condition is a pair of a
finite sequence `s` of natural numbers and a narrow set `Y`, and a stronger condition adds no term
in `Y` to `s`. We use the union of `s` and `Y` as a condition.

The poset satisfies the countable chain condition. It adds a Cohen real, and it adds countably many
nowhere dense trees which cover the reals of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel CanjarIteration Hechler Narrow

/-- The formulas for the pairs of a finite sequence and a narrow set. -/
def narrowBounded (M : CTM.{u}) {L : ZFSet.{u}} (hL : L ∈ M.carrier) : BoundedPoset M where
  env := fun | 0 => ZFSet.omega | 1 => FS | _ => L
  env_mem := by
    rintro (_ | _ | i)
    exacts [omega_mem, FS_mem, hL]
  C := fun ρ ↦ ∃ s ∈ ρ 2, (s ⊆ ρ 0 ∧ ∀ z ∈ ρ 0, z ∈ s ∨ z ∈ ρ 1) ∧ ∃ k ∈ ρ 1, ∀ n ∈ ρ 1, ∃ g ∈ ρ 2,
    ∀ i ∈ ρ 1, i ∈ ρ 0 → ZFSet.pair i n ∈ ρ 3 → ∃ j ∈ k, ZFSet.pair j i ∈ g
  C_def := .bex 2 (((PureDelta0.subset 0 1).and (.ball 1 ((PureDelta0.mem 0 1).or (.mem 0 3)))).and
    (.bex 2 (.ball 3 (.bex 5 (.ball 5 ((PureDelta0.mem 0 5).imp ((PureDelta0.pair_mem 0 2 8).imp
      (.bex 3 (.pair_mem 0 1 2)))))))))
  L := fun ρ ↦ ρ 1 ⊆ ρ 0 ∧ ∀ j ∈ ρ 2, j ∈ ρ 1 → ∀ i ∈ ρ 2, ZFSet.pair i j ∈ ρ 0 →
    ZFSet.pair i j ∈ ρ 1
  L_def := (PureDelta0.subset 1 0).and (.ball 2 ((PureDelta0.mem 0 2).imp
    (.ball 3 ((PureDelta0.pair_mem 0 1 2).imp (.pair_mem 0 1 3)))))
  refl := fun _ _ _ ↦ ⟨fun _ h ↦ h, fun _ _ _ _ _ h ↦ h⟩
  trans := fun _ _ _ _ _ _ _ _ _ h h' ↦ ⟨fun _ hz ↦ h.1 (h'.1 hz), fun j hj hjz i hi hij ↦
    h'.2 j hj hjz i hi (h.2 j hj (h'.1 hjz) i hi hij)⟩
  empty := ⟨∅, empty_mem_finSeqs_omega, ⟨fun _ h ↦ h, fun _ h ↦ .inl h⟩, ∅, ZFSet.omega_zero,
    fun _ _ ↦ ⟨∅, empty_mem_finSeqs_omega, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  le_empty := fun _ _ _ ↦ ⟨ZFSet.empty_subset _, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

section Poset

variable {M : CTM.{u}} {L : ZFSet.{u}} (hL : L ∈ M.carrier) {V : Set ZFSet.{u}} [TransitiveModel V]
  (hV : M.carrier ⊆ V)

/-- The union of a sequence and a narrow set is a condition. -/
theorem narrow_mem {s Y : ZFSet.{u}} (hs : s ∈ FS.{u}) (hY : Y ∈ V)
    (h : IsNarrow ZFSet.omega FS L Y) : s ∪ Y ∈ ((narrowBounded M hL).poset hV).P := by
  refine (BoundedPoset.mem_poset hV).mpr ⟨union_mem (TransitiveModel.trans FS_mem hs) hY,
    union_subset_base hs h.1, s, hs, hasStem_union h.1, ?_⟩
  obtain ⟨-, k, hk, hg⟩ := h
  refine ⟨k, hk, fun n hn ↦ ?_⟩
  obtain ⟨g, hg, h⟩ := hg n hn
  exact ⟨g, hg, fun i hi hix ↦ h i ((ZFSet.mem_union.mp hix).resolve_left
    fun his ↦ notMem_omega_of_mem hs his hi)⟩

/-- Every condition is the union of a sequence and a narrow set. -/
theorem exists_narrow {x : ZFSet.{u}} (hx : x ∈ ((narrowBounded M hL).poset hV).P) :
    ∃ s ∈ FS.{u}, ∃ Y ∈ V, IsNarrow ZFSet.omega FS L Y ∧ x = s ∪ Y := by
  obtain ⟨hxV, -, s, hs, hst, k, hk, hg⟩ := (BoundedPoset.mem_poset hV).mp hx
  refine ⟨s, hs, x ∩ ZFSet.omega, inter_mem hxV omega_mem,
    ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, k, hk, fun n hn ↦ ?_⟩, ZFSet.ext fun z ↦ ?_⟩
  · obtain ⟨g, hg, h⟩ := hg n hn
    exact ⟨g, hg, fun i hi ↦ h i (ZFSet.mem_inter.mp hi).2 (ZFSet.mem_inter.mp hi).1⟩
  · rw [ZFSet.mem_union, ZFSet.mem_inter]
    exact ⟨fun hz ↦ (hst.2 z hz).imp_right fun h ↦ ⟨hz, h⟩, fun h ↦ h.elim (hst.1 ·) (·.1)⟩

/-- The order between unions of sequences and narrow sets. -/
theorem narrow_le {s t Y Z : ZFSet.{u}} (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u}) (hY : Y ∈ V)
    (hZ : Z ∈ V) (hY' : IsNarrow ZFSet.omega FS L Y) (hZ' : IsNarrow ZFSet.omega FS L Z) :
    ((narrowBounded M hL).poset hV).Le (s ∪ Y) (t ∪ Z) ↔ NLe ZFSet.omega s Y t Z := by
  have h1 := hasStem_union (s := s) hY'.1
  have h2 := hasStem_union (s := t) hZ'.1
  have hx := (BoundedPoset.mem_poset hV).mp (narrow_mem hL hV hs hY hY')
  have hy := (BoundedPoset.mem_poset hV).mp (narrow_mem hL hV ht hZ hZ')
  rw [BoundedPoset.poset_le]
  constructor
  · rintro ⟨-, -, -, -, h, h'⟩
    have h : t ∪ Z ⊆ s ∪ Y := h
    refine ⟨(h1.subset_iff ht).mp (h2.1.trans h), fun j hj ↦ ?_, fun j hj i hi hij ↦
      h2.pair_mem_iff.mp (h' j (hZ'.1 hj) (ZFSet.mem_union.mpr (.inr hj)) i hi (h1.1 hij))⟩
    exact (ZFSet.mem_union.mp (h (ZFSet.mem_union.mpr (.inr hj)))).resolve_left
      fun hjs ↦ notMem_omega_of_mem hs hjs (hZ'.1 hj)
  · rintro ⟨h, h', h3⟩
    refine ⟨hx.1, hy.1, hx.2, hy.2, fun z hz ↦ ?_, fun j hj hjt i hi hij ↦ ?_⟩
    · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp (h ·) (h' ·))
    · exact h2.1 (h3 j ((ZFSet.mem_union.mp hjt).resolve_left fun h ↦
        notMem_omega_of_mem ht h hj) i hi (h1.pair_mem_iff.mp hij))

/-- The poset satisfies the countable chain condition. -/
theorem hasCCC_narrow : HasCCC V ((narrowBounded M hL).poset hV) := by
  refine hasCCC_of_stems (fun x hx ↦ ?_) fun r _ x hx y hy hrx hry ↦ ?_
  · obtain ⟨s, hs, Y, -, hY, rfl⟩ := exists_narrow hL hV hx
    exact ⟨s, hs, hasStem_union hY.1⟩
  · obtain ⟨s, hs, Y, hYV, hY, rfl⟩ := exists_narrow hL hV hx
    obtain ⟨t, ht, Z, hZV, hZ, rfl⟩ := exists_narrow hL hV hy
    obtain rfl := HasStem.unique ‹_› hs hrx (hasStem_union hY.1)
    obtain rfl := HasStem.unique hs ht hry (hasStem_union hZ.1)
    have hU := union_mem hYV hZV
    exact ⟨_, narrow_mem hL hV hs hU (hY.union hZ),
      (narrow_le hL hV hs hs hU hYV (hY.union hZ) hY).mpr ⟨fun _ h ↦ h,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩,
      (narrow_le hL hV hs hs hU hZV (hY.union hZ) hZ).mpr ⟨fun _ h ↦ h,
        fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ _ _ _ h ↦ h⟩⟩

/-- The poset satisfies the isomorphism condition. -/
theorem isPicIn_narrow : IsPicIn V ((narrowBounded M hL).poset hV) :=
  BoundedPoset.isPicIn_poset hV (isProperIn_of_hasCCC _ (hasCCC_narrow hL hV))

/-- The poset is a copy of the forcing with pairs. -/
theorem exists_isCopy_narrow : ∃ e ∈ V, IsCopy V ZFSet.omega FS L
    ((narrowBounded M hL).poset hV).le ((narrowBounded M hL).poset hV).P e := by
  let Q := (narrowBounded M hL).poset hV
  have hP : Q.P ∈ V := Q.P_mem
  have hF : FS.{u} ∈ V := FS_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hw
  let e := ZFSet.pairSep (fun x q ↦ ∃ s ∈ FS.{u}, ∃ Y ∈ powersetIn V ZFSet.omega,
    q = ZFSet.pair s Y ∧ x = s ∪ Y) Q.P (ZFSet.prod FS (powersetIn V ZFSet.omega))
  have he : e ∈ V := pairSep_mem (by
    unfold Definable2
    definable_terms) hP (prod_mem hF hp)
  have hm {x s Y : ZFSet.{u}} : ZFSet.pair x (ZFSet.pair s Y) ∈ e ↔
      x ∈ Q.P ∧ s ∈ FS.{u} ∧ Y ∈ powersetIn V ZFSet.omega ∧ x = s ∪ Y := by
    refine Filling.pair_mem_pairSep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨-, s', hs, Y', hY, h, hx⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hs, hY, hx⟩
    · exact fun ⟨hs, hY, hx⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hY⟩, s, hs, Y, hY, rfl, hx⟩
  have hpw {Y : ZFSet.{u}} (hY : Y ∈ V) (h : IsNarrow ZFSet.omega FS L Y) :
      Y ∈ powersetIn V ZFSet.omega := (mem_powersetIn hw).mpr ⟨hY, h.1⟩
  refine ⟨e, he, fun x hx ↦ ?_, fun s hs Y hY hY' ↦ ?_, ?_, ?_⟩
  · obtain ⟨s, hs, Y, hY, hY', rfl⟩ := exists_narrow hL hV hx
    exact ⟨s, hs, Y, hY, hY', hm.mpr ⟨hx, hs, hpw hY hY', rfl⟩⟩
  · have hx := narrow_mem hL hV hs hY hY'
    exact ⟨_, hx, hm.mpr ⟨hx, hs, hpw hY hY', rfl⟩⟩
  · rintro _ - rfl
    have h0 : (∅ : ZFSet.{u}) = ∅ ∪ ∅ := ZFSet.ext fun _ ↦ by simp
    exact hm.mpr ⟨Q.one_mem_P, empty_mem_finSeqs_omega, hpw (empty_mem V) isNarrow_empty, h0⟩
  · intro x _ y _ s hs t ht Y hY Z hZ hY' hZ' hx hy
    rw [(hm.mp hx).2.2.2, (hm.mp hy).2.2.2]
    exact narrow_le hL hV hs ht hY hZ hY' hZ'

end Poset

section Reals

variable {M N : CTM.{u}} {J : ZFSet.{u}} (hJ : IsInjection rndBinSeqs ZFSet.omega J)
  (hJM : J ∈ M.carrier) (hL : levels J ∈ M.carrier) (hN : M.carrier ⊆ N.carrier)

private theorem exists_narrow_stems {H : Set ZFSet.{u}}
    (hH : IsGeneric ((narrowBounded M hL).poset hN) H) :
    ∃ S ∈ (N.extend _ hH).carrier, IsStems N.carrier (levels J) S := by
  obtain ⟨e, he, hc⟩ := exists_isCopy_narrow hL hN
  obtain ⟨h1, h2, h3, h4⟩ := genericSet_spec hH
  exact exists_stems hc (hN hL) (ForcingPoset.P_mem _) he
    (subset_genericExtension _ hH.one_mem) h1 h2 h3 h4

include hJ hJM

/-- The poset adds a Cohen real. -/
theorem addsCohen_narrow : AddsCohen N ((narrowBounded M hL).poset hN) := fun H hH ↦ by
  obtain ⟨S, hS, h⟩ := exists_narrow_stems hL hN hH
  obtain ⟨E, hE, h1, h2⟩ := exists_digit hJ (hN hJM)
  exact h.exists_cohen hE h1 h2 (subset_genericExtension _ hH.one_mem) hS

/-- The poset makes the reals of the ground model a meagre set. -/
theorem makesMeagre_narrow : MakesMeagre N ((narrowBounded M hL).poset hN) := fun H hH ↦ by
  obtain ⟨S, hS, h⟩ := exists_narrow_stems hL hN hH
  exact h.exists_trees hJ (hN hJM) (subset_genericExtension _ hH.one_mem) hS

end Reals

/-- A code of the finite binary sequences by natural numbers in the model. -/
def binCode (M : CTM.{u}) : ZFSet.{u} :=
  Classical.choose (isCountableIn_rndBinSeqs (M := M.carrier))

/-- The code of the binary sequences belongs to the model. -/
theorem binCode_mem (M : CTM.{u}) : binCode M ∈ M.carrier :=
  (Classical.choose_spec (isCountableIn_rndBinSeqs (M := M.carrier))).1

/-- The code of the binary sequences is injective. -/
theorem isInjection_binCode (M : CTM.{u}) : IsInjection rndBinSeqs ZFSet.omega (binCode M) :=
  (Classical.choose_spec (isCountableIn_rndBinSeqs (M := M.carrier))).2

/-- The levels of the codes belong to the model. -/
theorem levels_binCode_mem (M : CTM.{u}) : levels (binCode M) ∈ M.carrier := by
  have hJ := binCode_mem M
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 2, ZFSet.pair t (ρ 0) ∈ ρ 3 ∧
      (∀ m ∈ ρ 1, m ∈ dom t) ∧ ∀ m ∈ dom t, m ∈ ρ 1 :=
    .bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2 (.mem_dom 0 1)).and
      (.ball_dom 0 (.mem 0 3))))
  exact pairSep_mem ((h.toDefinablePred.spec_tail 2 (ν := fun | 0 => rndBinSeqs | _ => binCode M)
    fun i ↦ by rcases i with _ | i <;> assumption).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem

section Spec

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- **The poset which makes the old reals meagre, as an iterand.** -/
def narrowSpec : CSIterSpec M κ := (narrowBounded M (levels_binCode_mem M)).spec hκ ho

/-- The iterands with narrow sets satisfy the isomorphism condition. -/
theorem supplies_narrow_isPicIn : Supplies (narrowSpec M hκ ho) fun N Q ↦ IsPicIn N.carrier Q :=
  (narrowBounded M _).supplies hκ ho fun _ hN ↦ isPicIn_narrow _ hN

/-- The iterands with narrow sets add Cohen reals. -/
theorem supplies_narrow_addsCohen : Supplies (narrowSpec M hκ ho) AddsCohen :=
  (narrowBounded M _).supplies hκ ho fun _ hN ↦
    addsCohen_narrow (isInjection_binCode M) (binCode_mem M) _ hN

/-- The iterands with narrow sets make the reals of the preceding extension meagre. -/
theorem supplies_narrow_makesMeagre : Supplies (narrowSpec M hκ ho) MakesMeagre :=
  (narrowBounded M _).supplies hκ ho fun _ hN ↦
    makesMeagre_narrow (isInjection_binCode M) (binCode_mem M) _ hN

/-- The iterands with narrow sets add reals. -/
theorem supplies_narrow_addsReal : Supplies (narrowSpec M hκ ho) AddsReal :=
  (supplies_narrow_addsCohen M hκ ho).mono fun _ _ h ↦ h.addsReal

end Spec

end TopologyByExample.Forcing.ProperIteration
