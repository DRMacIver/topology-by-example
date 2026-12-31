/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Twin
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Forcing statements about the twin of a restriction

Let `b` be a stage and suppose that generic filters for the stages `c` with `x ⊆ c` and `c ∈ b` have
twins. For a generic filter `L` for the stage `b` we consider the statement that the twin of the
restriction of `L` to `c` contains a given condition `u` and gives a name `σ` the value which `L`
gives to a name `τ`. The statement is first-order in the model given by `L`, uniformly in `c`: the
twin is the only filter for the stage `c` which meets the dense sets of the ground model, has the
prescribed restriction to stage `x` and has the same coordinates as `L`. So the pairs of a condition
and a quadruple `(c, u, σ, τ)` for which the condition forces the statement form a set of the ground
model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor CanjarIteration

/-- The set `E` contains the graph of the valuation by `Y` of the names in `B`. -/
def ValF (T : Set ZFSet.{u}) (B Y E : ZFSet.{u}) : Prop :=
  ∀ σ ∈ B, (∃ y ∈ T, ZFSet.pair σ y ∈ E) ∧ ∀ y ∈ T, ZFSet.pair σ y ∈ E →
    (∀ v ∈ y, ∃ π ∈ T, ∃ p ∈ Y, ZFSet.pair π p ∈ σ ∧ ZFSet.pair π v ∈ E) ∧
    ∀ π ∈ T, ∀ p ∈ Y, ∀ v ∈ T, ZFSet.pair π p ∈ σ → ZFSet.pair π v ∈ E → v ∈ y

/-- The set `X` is the twin at the stage `c` of the filter `G`. -/
def TwinF (T : Set ZFSet.{u}) (G N x D C le B c X E F : ZFSet.{u}) : Prop :=
  ((∀ p ∈ X, ZFSet.pair c p ∈ C) ∧
    (∀ p ∈ X, ∀ q ∈ T, ZFSet.pair c q ∈ C → ZFSet.pair p q ∈ le → q ∈ X) ∧
    (∀ p ∈ X, ∀ q ∈ X, ∃ r ∈ X, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) ∧
    ∀ A ∈ T, ZFSet.pair c A ∈ D → ∃ p ∈ X, p ∈ A) ∧
  (∀ p ∈ T, ZFSet.pair x p ∈ C → (p ∈ X → p ∈ N) ∧ (p ∈ N → p ∈ X)) ∧
  ValF T B X E ∧ ValF T B G F ∧
  ∀ d ∈ c, d ∉ x → ∀ y ∈ T,
    ((∃ r ∈ X, ∃ τ ∈ T, ZFSet.pair d τ ∈ r ∧ ZFSet.pair τ y ∈ E) →
      ∃ r ∈ G, ∃ τ ∈ T, ZFSet.pair d τ ∈ r ∧ ZFSet.pair τ y ∈ F) ∧
    ((∃ r ∈ G, ∃ τ ∈ T, ZFSet.pair d τ ∈ r ∧ ZFSet.pair τ y ∈ F) →
      ∃ r ∈ X, ∃ τ ∈ T, ZFSet.pair d τ ∈ r ∧ ZFSet.pair τ y ∈ E)

/-- The twin contains `u` and gives `σ` the value which the filter gives to `τ`. -/
def RelF (T : Set ZFSet.{u}) (z G N x D C le B : ZFSet.{u}) : Prop :=
  ∃ c ∈ T, ∃ v ∈ T, ∃ σ ∈ T, ∃ τ ∈ T, ∃ a ∈ T, ∃ a' ∈ T, z = ZFSet.pair a a' ∧
    a = ZFSet.pair c v ∧ a' = ZFSet.pair σ τ ∧
    ∃ X ∈ T, ∃ E ∈ T, ∃ F ∈ T, TwinF T G N x D C le B c X E F ∧ v ∈ X ∧
      ∀ y ∈ T, ZFSet.pair σ y ∈ E → ZFSet.pair τ y ∈ F

private theorem pure_relF : PureFormula (fun (T : Set ZFSet.{u}) ρ ↦
    RelF T (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7)) := by
  unfold RelF TwinF ValF
  pure_terms
  all_goals exact (PureDelta0.isPair _ _ _).toPureFormula

section Val

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B Y E : ZFSet.{u}} {X : Set ZFSet.{u}}

private theorem valF_eq (hB : B ∈ V) (hBc : ∀ σ ∈ B, ∀ π p, ZFSet.pair π p ∈ σ → π ∈ B)
    (hX : ∀ p, p ∈ Y ↔ p ∈ X) (h : ValF V B Y E) {σ y : ZFSet.{u}} (hσ : σ ∈ B) (hy : y ∈ V) :
    ZFSet.pair σ y ∈ E ↔ y = val X σ := by
  have key : ∀ σ ∈ B, ∀ y ∈ V, ZFSet.pair σ y ∈ E → y = val X σ := by
    intro σ
    induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
    | ind r ih =>
      intro hσ y hy hE
      obtain ⟨h1, h2⟩ := (h σ hσ).2 y hy hE
      ext v
      rw [mem_val]
      constructor
      · intro hv
        obtain ⟨π, -, p, hp, h3, h4⟩ := h1 v hv
        exact ⟨π, p, h3, (hX p).mp hp, (ih π.rank (hr ▸ rank_lt_of_pair_mem_left h3) π rfl
          (hBc σ hσ π p h3) v (trans hy hv) h4).symm⟩
      · rintro ⟨π, p, h3, hp, rfl⟩
        have hπ := hBc σ hσ π p h3
        obtain ⟨w, hw, h4⟩ := (h π hπ).1
        have h5 := ih π.rank (hr ▸ rank_lt_of_pair_mem_left h3) π rfl hπ w hw h4
        exact h2 π (trans hB hπ) p ((hX p).mpr hp) _ (h5 ▸ hw) h3 (h5 ▸ h4)
  refine ⟨key σ hσ y hy, ?_⟩
  rintro rfl
  obtain ⟨w, hw, h1⟩ := (h σ hσ).1
  exact key σ hσ w hw h1 ▸ h1

private theorem exists_valF (hB : B ∈ V) (hBc : ∀ σ ∈ B, ∀ π p, ZFSet.pair π p ∈ σ → π ∈ B)
    (hY : Y ∈ V) (hX : ∀ p, p ∈ Y ↔ p ∈ X) : ∃ E ∈ V, ValF V B Y E := by
  obtain ⟨E, hE, h⟩ := CSIter.valuation_graph hY hX hB
  have hv {σ : ZFSet.{u}} (hσ : σ ∈ B) : ZFSet.pair σ (val X σ) ∈ E := (h σ hσ _).mpr rfl
  have hvV {σ : ZFSet.{u}} (hσ : σ ∈ B) : val X σ ∈ V :=
    trans (trans (trans hE (hv hσ)) (show {σ, val X σ} ∈ _ by simp [ZFSet.pair])) (by simp)
  refine ⟨E, hE, fun σ hσ ↦ ⟨⟨val X σ, hvV hσ, hv hσ⟩, fun y _ hy ↦ ?_⟩⟩
  obtain rfl := (h σ hσ y).mp hy
  refine ⟨fun v hv' ↦ ?_, fun π _ p hp v _ h1 h2 ↦ ?_⟩
  · obtain ⟨π, p, h1, hp, rfl⟩ := mem_val.mp hv'
    have hπ := hBc σ hσ π p h1
    exact ⟨π, trans hB hπ, p, (hX p).mpr hp, h1, hv hπ⟩
  · exact mem_val.mpr ⟨π, p, h1, (hX p).mp hp, ((h π (hBc σ hσ π p h1) v).mp h2).symm⟩

/-- Name evaluation is definable in both the filter and the name. -/
theorem definable_valSet : Definable3 V fun y g σ ↦ y = val {p | p ∈ g} σ := by
  let closed (B : ZFSet.{u}) := ∀ σ ∈ B, ∀ z ∈ σ, ∀ x ∈ z, ∀ π ∈ x, π ∈ B
  have hdef : Definable3 V fun y g σ ↦ ∃ B ∈ V, σ ∈ B ∧ closed B ∧
      ∃ E ∈ V, ValF V B g E ∧ ZFSet.pair σ y ∈ E := by
    unfold closed ValF
    zfdef
  have hc {B : ZFSet.{u}} (h : closed B) : ∀ σ ∈ B, ∀ π p, ZFSet.pair π p ∈ σ → π ∈ B :=
    fun σ hσ π p hp ↦ h σ hσ _ hp {π} (by simp [ZFSet.pair]) π (by simp)
  refine hdef.of_iff fun ρ hρ ↦ ?_
  let X := {p | p ∈ ρ 1}
  have he : ∀ p, p ∈ ρ 1 ↔ p ∈ X := fun _ ↦ Iff.rfl
  constructor
  · rintro ⟨B, hB, hσ, h, E, -, hE, hy⟩
    exact (valF_eq hB (hc h) he hE hσ (hρ 0)).mp hy
  · intro hy
    have hB := tc_mem (singleton_mem (hρ 2))
    have hσ : ρ 2 ∈ tc {ρ 2} := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
    have ht := isTransitive_tc ({ρ 2} : ZFSet.{u})
    have h : closed (tc {ρ 2}) := fun _ h1 _ h2 _ h3 _ h4 ↦ ht _ (ht _ (ht _ h1 h2) h3) h4
    obtain ⟨E, hEV, hE⟩ := exists_valF hB (hc h) (hρ 1) he
    exact ⟨_, hB, hσ, h, E, hEV, hE, (valF_eq hB (hc h) he hE hσ (hρ 0)).mpr hy⟩

end Val

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c d x : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {hx : x ∈ insert κ κ} {F : Flip (P S hx)}
  {L A A' : Set ZFSet.{u}}

/-- The names used to describe conditions of the stage `b`. -/
@[expose] noncomputable def namesOf (S : CSIterSpec M κ) (hb : b ∈ insert κ κ) : ZFSet.{u} :=
  ZFSet.sep (IsName (P S hb).P) (tc (P S hb).P)

theorem namesOf_mem : namesOf S hb ∈ M.carrier :=
  sep_mem_of_definable (definable1_isName (P S hb).P_mem) (tc_mem (P S hb).P_mem)

theorem empty_mem_namesOf : ∅ ∈ namesOf S hb :=
  ZFSet.mem_sep.mpr ⟨subset_tc _ (P S hb).one_mem_P, isName_empty _⟩

theorem apply_mem_namesOf (hdb : d ∈ b) {r : ZFSet.{u}} (hr : r ∈ (P S hb).P)
    (hd : d ∈ dom r) : apply r d ∈ namesOf S hb := by
  have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
  have hsub : ∀ p ∈ (P S hdi).P, p ∈ (P S hb).P :=
    fun p hp ↦ mem_mono hb ((csIter_isOrdinal S hb).isTransitive d hdb) hp
  refine ZFSet.mem_sep.mpr ⟨?_, ?_⟩
  · have ht := isTransitive_tc (P S hb).P
    have h1 := ht _ (subset_tc _ hr) (pair_apply_mem ((mem_csIterP S hb).mp hr).2.1 hd)
    exact ht _ (ht _ h1 (show {d, apply r d} ∈ _ by simp [ZFSet.pair])) (by simp)
  · have key : ∀ τ, IsName (P S hdi).P τ → IsName (P S hb).P τ := by
      intro τ
      induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
      | ind r ih =>
        intro hτ
        refine isName_iff.mpr fun z hz ↦ ?_
        obtain ⟨π, p, rfl, hp, hπ⟩ := isName_iff.mp hτ z hz
        exact ⟨π, p, rfl, hsub p hp, ih π.rank (hr ▸ rank_lt_of_pair_mem_left hz) π rfl hπ⟩
    exact key _ (coord_name hb hdb hr hd hdi).2

private theorem namesOf_closed : ∀ σ ∈ namesOf S hb, ∀ π p, ZFSet.pair π p ∈ σ →
    π ∈ namesOf S hb := by
  intro σ hσ π p h
  obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hσ
  have ht := isTransitive_tc (P S hb).P
  exact ZFSet.mem_sep.mpr ⟨ht _ (ht _ (ht _ h1 h) (show {π, p} ∈ _ by simp [ZFSet.pair]))
    (by simp), (h2.of_pair_mem h).1⟩

/-- The conditions of the stages below `b`. -/
private noncomputable def condTable (S : CSIterSpec M κ) (hb : b ∈ insert κ κ) : ZFSet.{u} :=
  ZFSet.pairSep (fun c p ↦ restrict p c = p) b (P S hb).P

/-- The dense sets of the stages below `b`. -/
private noncomputable def denseTable (S : CSIterSpec M κ) (hb : b ∈ insert κ κ) : ZFSet.{u} :=
  ZFSet.pairSep (fun c D ↦ ∀ p ∈ (P S hb).P, restrict p c = p →
    ∃ d ∈ D, restrict d c = d ∧ (P S hb).Le d p) b (powersetIn M.carrier (P S hb).P)

private theorem mem_condTable (hcb : c ∈ b) {p : ZFSet.{u}} :
    ZFSet.pair c p ∈ condTable S hb ↔ p ∈ (P S hc).P := by
  have hcb' := (csIter_isOrdinal S hb).isTransitive c hcb
  constructor
  · intro h
    obtain ⟨c', -, p', hp, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h ▸ res_mem hc hp
  · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨c, hcb, p, mem_mono hb hcb' h, rfl, res_self h⟩

private theorem condTable_mem : condTable S hb ∈ M.carrier := by
  refine pairSep_mem ?_ (csIter_mem_M S hb) (P S hb).P_mem
  zfdef

private theorem denseTable_mem : denseTable S hb ∈ M.carrier := by
  have hP := (P S hb).P_mem
  have hle := definable_le (P S hb)
  refine pairSep_mem ?_ (csIter_mem_M S hb) (powersetIn_mem hP)
  zfdef [hle]

private theorem mem_denseTable (hcb : c ∈ b) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    (hDP : D ⊆ (P S hc).P) : ZFSet.pair c D ∈ denseTable S hb ↔ (P S hc).IsDense D := by
  have hcb' := (csIter_isOrdinal S hb).isTransitive c hcb
  constructor
  · intro h p hp
    obtain ⟨c', -, D', -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨d, hd, -, hle⟩ := h p (mem_mono hb hcb' hp) (res_self hp)
    exact ⟨d, hd, (csIter_le_iff_of_mem S hc hb hcb' (hDP hd) hp).mp hle⟩
  · refine fun h ↦ ZFSet.mem_pairSep.mpr ⟨c, hcb, D, (mem_powersetIn (P S hb).P_mem).mpr
      ⟨hD, fun d hd ↦ mem_mono hb hcb' (hDP hd)⟩, rfl, fun p hp he ↦ ?_⟩
    obtain ⟨d, hd, hle⟩ := h p (he ▸ res_mem hc hp)
    exact ⟨d, hd, res_self (hDP hd), lift_le hb hcb' hle⟩

private theorem coord_pairs {V : Set ZFSet.{u}} [TransitiveModel V] {Y E y : ZFSet.{u}}
    {X : Set ZFSet.{u}} (hB : namesOf S hb ∈ V) (hX : ∀ p, p ∈ Y ↔ p ∈ X)
    (hXP : X ⊆ ((P S hb).P : Set ZFSet.{u})) (h : ValF V (namesOf S hb) Y E) (hdb : d ∈ b)
    (hy : y ∈ V) : (∃ r ∈ Y, ∃ τ ∈ V, ZFSet.pair d τ ∈ r ∧ ZFSet.pair τ y ∈ E) ↔
      y ∈ coord X d := by
  constructor
  · rintro ⟨r, hr, τ, -, h1, h2⟩
    have hrX := (hX r).mp hr
    have hd := mem_dom.mpr ⟨τ, h1⟩
    obtain rfl := apply_eq_of_mem ((mem_csIterP S hb).mp (hXP hrX)).2.1 h1
    exact ⟨r, hrX, hd, ((valF_eq hB namesOf_closed hX h
      (apply_mem_namesOf hdb (hXP hrX) hd) hy).mp h2).symm⟩
  · rintro ⟨r, hr, hd, he⟩
    have hn := apply_mem_namesOf (hb := hb) hdb (hXP hr) hd
    exact ⟨r, (hX r).mpr hr, _, trans hB hn,
      pair_apply_mem ((mem_csIterP S hb).mp (hXP hr)).2.1 hd,
      (valF_eq hB namesOf_closed hX h hn hy).mpr he.symm⟩

/-- The twin of the restriction of `L` to `c` contains `v` and gives `σ` the value which `L` gives
to `τ`. -/
@[expose] def TwinRel (S : CSIterSpec M κ) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (hc : c ∈ insert κ κ) (L : Set ZFSet.{u}) (v σ τ : ZFSet.{u}) : Prop :=
  ∃ A', Twin S hx F hc (upTo S hc L) A' ∧ v ∈ A' ∧ val A' σ = val L τ

/-- The model of an earlier stage is contained in the model of a later one. -/
theorem carrier_upTo (hcb : c ⊆ b) (hL : IsGeneric (P S hb) L) :
    carrier S hc (upTo S hc L) ⊆ carrier S hb L := by
  have := transitiveModel_genericExtension hL
  have hu := upTo_generic hc hcb hL
  have hM := subset_genericExtension (P S hb) hL.one_mem
  refine genericExtension_subset_of_mem _ hu.subset hM ?_
  have hg := genericSet_mem_genericExtension (P S hb) hL.toIsFilter
  have h1 := hM (P S hc).P_mem
  have : genericSet (P S hc) (upTo S hc L) =
      ZFSet.sep (fun p ↦ p ∈ genericSet (P S hb) L) (P S hc).P := by
    ext p
    rw [mem_genericSet hu.subset, ZFSet.mem_sep, mem_genericSet hL.subset]
    rfl
  rw [this]
  exact sep_mem_of_definable (by zfdef) h1

private theorem relF_iff (hL : IsGeneric (P S hb) L) (hcb : c ∈ b) (hxc : x ⊆ c)
    (htw : ∃ A', Twin S hx F hc (upTo S hc L) A') {v σ τ : ZFSet.{u}} (hv : v ∈ (P S hc).P)
    (hσ : σ ∈ namesOf S hb) (hτ : τ ∈ namesOf S hb) :
    RelF (carrier S hb L) (ZFSet.pair (ZFSet.pair c v) (ZFSet.pair σ τ)) (genericSet (P S hb) L)
      (val L F.ν) x (denseTable S hb) (condTable S hb) (P S hb).le (namesOf S hb) ↔
      TwinRel S hx F hc L v σ τ := by
  have := transitiveModel_genericExtension hL
  have hbo := csIter_isOrdinal S hb
  have hcb' := hbo.isTransitive c hcb
  have hu := upTo_generic hc hcb' hL
  have hM := subset_genericExtension (P S hb) hL.one_mem
  have hB := hM (namesOf_mem (S := S) (hb := hb))
  have hG := genericSet_mem_genericExtension (P S hb) hL.toIsFilter
  have hGm (p : ZFSet.{u}) : p ∈ genericSet (P S hb) L ↔ p ∈ L := mem_genericSet hL.subset
  have hxb : x ∈ b := by
    by_cases he : x = c
    · exact he ▸ hcb
    · rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hx) (csIter_isOrdinal S hc)
        with h | h | h
      · exact hcb' h
      · exact (he h).elim
      · exact (ZFSet.mem_irrefl c (hxc h)).elim
  have hxn : val (upTo S hx L) F.ν = val L F.ν := val_upTo (hc := hx) L F.name
  have hlepr {p q : ZFSet.{u}} (hp : p ∈ (P S hc).P) (hq : q ∈ (P S hc).P) :
      ZFSet.pair p q ∈ (P S hb).le ↔ (P S hc).Le p q := csIter_le_iff_of_mem S hc hb hcb' hp hq
  constructor
  · rintro ⟨c', -, v', -, σ', -, τ', -, a, -, a', -, he, rfl, rfl, X, hX, E, hE, F', hF,
      ⟨⟨h1, h2, h3, h4⟩, h5, h6, h7, h8⟩, hvX, h9⟩
    obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    let A : Set ZFSet.{u} := {p | p ∈ X}
    have hXA (p : ZFSet.{u}) : p ∈ X ↔ p ∈ A := Iff.rfl
    have hXP {p : ZFSet.{u}} (hp : p ∈ X) : p ∈ (P S hc).P :=
      (mem_condTable hcb).mp (h1 p hp)
    have hmeet (D : ZFSet.{u}) (hD : D ∈ M.carrier) (hd : (P S hc).IsDense D) : ∃ p ∈ X, p ∈ D := by
      have hP := (P S hc).P_mem
      let D' := ZFSet.sep (fun d ↦ d ∈ (P S hc).P) D
      have hD' : D' ∈ M.carrier := sep_mem_of_definable (by zfdef) hD
      obtain ⟨p, hp, hpD⟩ := h4 D' (hM hD') ((mem_denseTable (hc := hc) hcb hD'
        fun d hd ↦ (ZFSet.mem_sep.mp hd).2).mpr fun p hp ↦ by
          obtain ⟨d, hd, hle⟩ := hd p hp
          exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hle.mem_left⟩, hle⟩)
      exact ⟨p, hp, (ZFSet.mem_sep.mp hpD).1⟩
    have hA : IsGeneric (P S hc) A := by
      have hup {p q : ZFSet.{u}} (hp : p ∈ X) (hq : q ∈ (P S hc).P) (hle : (P S hc).Le p q) :
          q ∈ X := h2 p hp q (hM (trans (P S hc).P_mem hq)) ((mem_condTable hcb).mpr hq)
            ((hlepr (hXP hp) hq).mpr hle)
      refine ⟨⟨fun p hp ↦ hXP hp, ?_, fun p q hp hq hle ↦ hup hp hq hle, fun p q hp hq ↦ ?_⟩,
        fun D hD hd ↦ hmeet D hD hd⟩
      · obtain ⟨p, hp, -⟩ := hmeet (P S hc).P (P S hc).P_mem fun p hp ↦ ⟨p, hp, .refl hp⟩
        exact hup hp (P S hc).one_mem_P (ForcingPoset.le_one' (hXP hp))
      · obtain ⟨r, hr, h1, h2⟩ := h3 p hp q hq
        exact ⟨r, hr, (hlepr (hXP hr) (hXP hp)).mp h1, (hlepr (hXP hr) (hXP hq)).mp h2⟩
    obtain ⟨A', hA'⟩ := htw
    have hAb : A ⊆ ((P S hb).P : Set ZFSet.{u}) := fun p hp ↦ mem_mono hb hcb' (hXP hp)
    have hco (d) (hd : d ∈ c) (hdx : d ∉ x) : coord L d = coord A d := by
      have hdb := hcb' hd
      have hdi := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hdb)
      have hin {G : Set ZFSet.{u}} {Y E : ZFSet.{u}} (hY : ∀ p, p ∈ Y ↔ p ∈ G)
          (hGP : G ⊆ ((P S hb).P : Set ZFSet.{u})) (h : ValF (carrier S hb L) (namesOf S hb) Y E)
          {T : ZFSet.{u}} (hT : T ∈ coord G d) : T ∈ carrier S hb L := by
        obtain ⟨r, hr, hdr, rfl⟩ := hT
        have hn := apply_mem_namesOf (hb := hb) hdb (hGP hr) hdr
        obtain ⟨y, hy, h'⟩ := (h _ hn).1
        exact (valF_eq hB namesOf_closed hY h hn hy).mp h' ▸ hy
      ext T
      constructor
      · intro hT
        have hTV := hin hGm hL.subset h7 hT
        exact (coord_pairs hB hXA hAb h6 hdb hTV).mp ((h8 d hd hdx T hTV).2
          ((coord_pairs hB hGm hL.subset h7 hdb hTV).mpr hT))
      · intro hT
        have hTV := hin hXA hAb h6 hT
        exact (coord_pairs hB hGm hL.subset h7 hdb hTV).mp ((h8 d hd hdx T hTV).1
          ((coord_pairs hB hXA hAb h6 hdb hTV).mpr hT))
    have heq : A' = A := by
      refine generic_unique hx c hc hxc _ _ hA'.right hA (hA'.base.trans ?_) fun d hd hdx ↦ ?_
      · rw [upTo_upTo hxc]
        have hg := F.generic _ (upTo_generic hx (hxc.trans hcb') hL)
        ext p
        change p ∈ val _ F.ν ↔ p ∈ (P S hx).P ∧ p ∈ X
        rw [hxn]
        constructor
        · intro hp
          have hpP : p ∈ (P S hx).P := hg.subset (show p ∈ val _ F.ν from hxn ▸ hp)
          exact ⟨hpP, (h5 p (hM (trans (P S hx).P_mem hpP)) ((mem_condTable hxb).mpr hpP)).2 hp⟩
        · rintro ⟨hpP, hp⟩
          exact (h5 p (hM (trans (P S hx).P_mem hpP)) ((mem_condTable hxb).mpr hpP)).1 hp
      · rw [← hA'.coord d hd hdx, coord_upTo hcb' hL hd, hco d hd hdx]
    subst heq
    refine ⟨_, hA', hvX, ?_⟩
    obtain ⟨y, hy, h'⟩ := (h6 σ hσ).1
    rw [← (valF_eq hB namesOf_closed hXA h6 hσ hy).mp h',
      ← (valF_eq hB namesOf_closed hGm h7 hτ hy).mp (h9 y hy h')]
  · rintro ⟨A', hA', hvA, hval⟩
    have hA := hA'.right
    have hXV : genericSet (P S hc) A' ∈ carrier S hb L :=
      carrier_upTo hcb' hL (Set.ext_iff.mp hA'.carrier _ |>.mpr
      (genericSet_mem_genericExtension (P S hc) hA.toIsFilter))
    have hXm (p : ZFSet.{u}) : p ∈ genericSet (P S hc) A' ↔ p ∈ A' := mem_genericSet hA.subset
    obtain ⟨E, hE, h6⟩ := exists_valF hB namesOf_closed hXV hXm
    obtain ⟨F', hF, h7⟩ := exists_valF hB namesOf_closed hG hGm
    have hcV := hM (csIter_mem_M S hc)
    have hvV := hM (trans (P S hc).P_mem hv)
    have hσV := trans hB hσ
    have hτV := trans hB hτ
    have hAb : A' ⊆ ((P S hb).P : Set ZFSet.{u}) := fun p hp ↦ mem_mono hb hcb' (hA.subset hp)
    refine ⟨c, hcV, v, hvV, σ, hσV, τ, hτV, _, pair_mem hcV hvV, _, pair_mem hσV hτV, rfl, rfl,
      rfl, _, hXV, E, hE, F', hF, ⟨⟨fun p hp ↦ (mem_condTable hcb).mpr (hA.subset ((hXm p).mp hp)),
      fun p hp q _ hq hle ↦ ?_, fun p hp q hq ↦ ?_, fun D hD hd ↦ ?_⟩, fun p hp hpx ↦ ?_, h6, h7,
      fun d hd hdx y hy ↦ ?_⟩, (hXm v).mpr hvA, fun y hy h ↦ ?_⟩
    · have hq := (mem_condTable (hc := hc) hcb).mp hq
      have hp := (hXm p).mp hp
      exact (hXm q).mpr (hA.upward hp hq ((hlepr (hA.subset hp) hq).mp hle))
    · have hp := (hXm p).mp hp
      have hq := (hXm q).mp hq
      obtain ⟨r, hr, h1, h2⟩ := hA.directed hp hq
      exact ⟨r, (hXm r).mpr hr, (hlepr (hA.subset hr) (hA.subset hp)).mpr h1,
        (hlepr (hA.subset hr) (hA.subset hq)).mpr h2⟩
    · obtain ⟨c', -, D', hD', he, h⟩ := ZFSet.mem_pairSep.mp hd
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hP := (P S hc).P_mem
      have hDM := ((mem_powersetIn (P S hb).P_mem).mp hD').1
      obtain ⟨p, hp, hpD⟩ := hA.meets_dense (ZFSet.sep (fun d ↦ d ∈ (P S hc).P) D)
        (sep_mem_of_definable (by zfdef) hDM) fun p hp ↦ by
          obtain ⟨d, hd, he, hle⟩ := h p (mem_mono hb hcb' hp) (res_self hp)
          have hdP : d ∈ (P S hc).P := he ▸ res_mem hc hle.mem_left
          exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdP⟩, (hlepr hdP hp).mp hle⟩
      exact ⟨p, (hXm p).mpr hp, (ZFSet.mem_sep.mp hpD).1⟩
    · have hpP := (mem_condTable (hc := hx) hxb).mp hpx
      have h := Set.ext_iff.mp hA'.base p
      rw [upTo_upTo hxc] at h
      change (p ∈ (P S hx).P ∧ p ∈ A') ↔ p ∈ val _ F.ν at h
      rw [hxn] at h
      exact ⟨fun h1 ↦ h.mp ⟨hpP, (hXm p).mp h1⟩, fun h1 ↦ (hXm p).mpr (h.mpr h1).2⟩
    · have hdb := hcb' hd
      have h := Set.ext_iff.mp (hA'.coord d hd hdx) y
      rw [coord_upTo hcb' hL hd] at h
      rw [coord_pairs hB hXm hAb h6 hdb hy, coord_pairs hB hGm hL.subset h7 hdb hy]
      exact ⟨h.mpr, h.mp⟩
    · rw [valF_eq hB namesOf_closed hXm h6 hσ hy] at h
      exact (valF_eq hB namesOf_closed hGm h7 hτ hy).mpr (h.trans hval)

/-- **The forcing relation for statements about twins.** -/
theorem exists_twin_relation (hxb : x ⊆ b) (htw : ∀ c (hc : c ∈ insert κ κ), c ∈ b → x ⊆ c →
    ∀ A, IsGeneric (P S hc) A → ∃ A', Twin S hx F hc A A') :
    ∃ E ∈ M.carrier, ∀ c (hc : c ∈ insert κ κ), c ∈ b → x ⊆ c → ∀ v ∈ (P S hc).P,
      ∀ σ ∈ namesOf S hb, ∀ τ ∈ namesOf S hb,
      (∀ p, ZFSet.pair p (ZFSet.pair (ZFSet.pair c v) (ZFSet.pair σ τ)) ∈ E ↔ p ∈ (P S hb).P ∧
        ∀ L, IsGeneric (P S hb) L → p ∈ L → TwinRel S hx F hc L v σ τ) ∧
      ∀ L, IsGeneric (P S hb) L → (TwinRel S hx F hc L v σ τ ↔
        ∃ p ∈ L, ZFSet.pair p (ZFSet.pair (ZFSet.pair c v) (ZFSet.pair σ τ)) ∈ E) := by
  have hB := namesOf_mem (S := S) (hb := hb)
  have hbM := csIter_mem_M S hb
  have hPM := (P S hb).P_mem
  have hν : IsName (P S hb).P F.ν := by
    have key : ∀ τ, IsName (P S hx).P τ → IsName (P S hb).P τ := by
      intro τ
      induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
      | ind r ih =>
        intro hτ
        refine isName_iff.mpr fun z hz ↦ ?_
        obtain ⟨π, p, rfl, hp, hπ⟩ := isName_iff.mp hτ z hz
        exact ⟨π, p, rfl, mem_mono hb hxb hp,
          ih π.rank (hr ▸ rank_lt_of_pair_mem_left hz) π rfl hπ⟩
    exact key _ F.name
  obtain ⟨E, hE, h1, h2⟩ := exists_forcing_relation M (P S hb) pure_relF
    (Z := ZFSet.prod (ZFSet.prod b (P S hb).P) (ZFSet.prod (namesOf S hb) (namesOf S hb)))
    (names := [F.ν]) (consts := [x, denseTable S hb, condTable S hb, (P S hb).le, namesOf S hb])
    (prod_mem (prod_mem hbM hPM) (prod_mem hB hB))
    (fun σ hσ ↦ by
      obtain rfl := List.mem_singleton.mp hσ
      exact ⟨F.mem, hν⟩)
    (fun a ha ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
      rcases ha with rfl | rfl | rfl | rfl | rfl
      exacts [csIter_mem_M S hx, denseTable_mem, condTable_mem, (P S hb).le_mem, hB])
  refine ⟨E, hE, fun c hc hcb hxc v hv σ hσ τ hτ ↦ ?_⟩
  have hcb' := (csIter_isOrdinal S hb).isTransitive c hcb
  have hz : ZFSet.pair (ZFSet.pair c v) (ZFSet.pair σ τ) ∈ ZFSet.prod (ZFSet.prod b (P S hb).P)
      (ZFSet.prod (namesOf S hb) (namesOf S hb)) := by
    simp only [ZFSet.pair_mem_prod]
    exact ⟨⟨hcb, mem_mono hb hcb' hv⟩, hσ, hτ⟩
  have key (L : Set ZFSet.{u}) (hL : IsGeneric (P S hb) L) :=
    relF_iff hL hcb hxc (htw c hc hcb hxc _ (upTo_generic hc hcb' hL)) hv hσ hτ
  refine ⟨fun p ↦ (h1 p _).trans (and_congr_right fun _ ↦ ?_), fun L hL ↦
    (key L hL).symm.trans (h2 L hL _ hz)⟩
  exact ⟨fun h L hL hp ↦ (key L hL).mp (h.2 L hL hp),
    fun h ↦ ⟨hz, fun L hL hp ↦ (key L hL).mpr (h L hL hp)⟩⟩

end TopologyByExample.Forcing.Unpredictable
