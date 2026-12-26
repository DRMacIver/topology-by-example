/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.FixedName
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.Iteration.Mix
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Hitting sets for a sequence of relations

Let `e b`, for natural numbers `b`, be relations between natural numbers in the ground model. We
consider master conditions which force that a set `H` meets each set `W` in the extension of a
submodel such that, for some `b`, the set `W` meets all rows of `e b`. It does not suffice to treat
the numbers `b` one after the other, because an iterand may preserve the property for one number
only if it holds for larger numbers before. This occurs for limits of errors.

We state the extension property of master conditions for a fixed name of `H`, mix master conditions,
and carry out one step of the fusion for limit stages.

The argument follows the files on the preservation of one set in `ProperPreservation`, which adapt
the proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelHitting

open PPointLimit PPointLimit.Setup TransitiveModel RowHitting
open IndexedRows (HitAt Guard RowTable Rows)
open LaverHitting (Reads reads_later name_later Joint)

/-- The relation with index `b` in the sequence `e`, which consists of the pairs `(b, (m, i))`. -/
@[expose] noncomputable def level (e b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ZFSet.pair b z ∈ e) (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The table for the relation with index `b`. -/
@[expose] noncomputable def tab (e b : ZFSet.{u}) : ZFSet.{u} := constTable (level e b)

/-- All rows of the relations in the sequence are nonempty. -/
@[expose] def Levels (e : ZFSet.{u}) : Prop := ∀ b ∈ ZFSet.omega.{u}, NonemptyRows (level e b)

theorem pair_level {e b m i : ZFSet.{u}} : ZFSet.pair m i ∈ level e b ↔
    (m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega) ∧ ZFSet.pair b (ZFSet.pair m i) ∈ e := by
  rw [level, ZFSet.mem_sep, ZFSet.pair_mem_prod]

section Model

variable {M : CTM.{u}} {θ N L b x y : ZFSet.{u}}

theorem prod_mem_submodel (h : Model M.carrier θ N) (hx : x ∈ N) (hy : y ∈ N) :
    ZFSet.prod x y ∈ N := by
  have h' := LaverHitting.reflect_relation h.mem h.regular h.omega h.elem.2.2 hx hy
    (P := fun a _ ↦ a = a) (Delta0Pred.eq nonempty 0 0).toDefinable
    (PureDelta0.eq 1 1).toPureFormula (ρ := fun _ ↦ x) (fun _ ↦ hx) fun _ _ _ _ ↦ Iff.rfl
  convert h' using 1
  ext z
  simp [ZFSet.mem_pairSep, ZFSet.mem_prod]

theorem level_mem_submodel (h : Model M.carrier θ N) (hL : L ∈ N) (hb : b ∈ ZFSet.omega.{u}) :
    level L b ∈ N := by
  have hw := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hL⟩
  refine elemSubmodel_sep_mem_of_pureDelta0 h.mem h.regular h.omega h.elem
    (prod_mem_submodel h hw hw) (PureDelta0.pair_mem 1 0 2) [b, L] ?_ fun _ _ ↦ Iff.rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl)
  exacts [elemSubmodel_omega_subset h.mem h.regular h.omega h.elem.2.2 ⟨_, hL⟩ hb, hL]

theorem tab_mem_submodel (h : Model M.carrier θ N) (hL : L ∈ N) (hb : b ∈ ZFSet.omega.{u}) :
    tab L b ∈ N := by
  unfold tab constTable
  refine prod_mem_submodel h ?_ (level_mem_submodel h hL hb)
  have h1 := elemSubmodel_omega_subset h.mem h.regular h.omega h.elem.2.2 ⟨_, hL⟩
    (zfNat_mem_omega 1)
  convert h1 using 1
  ext z
  simp [zfNat]

/-- The tables have full rows at all stages. -/
theorem rows {κ k : ZFSet.{u}} {S : CSIterSpec M κ} (hk : k ∈ insert κ κ)
    (h : Model M.carrier θ N) (hL : L ∈ N) (hl : Levels L) (hb : b ∈ ZFSet.omega.{u}) :
    Rows ZFSet.omega S hk N (tab L b) :=
  rows_constTable S hk (hl b hb)
    (elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, hL⟩) (tab_mem_submodel h hL hb)

end Model

section Defs

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Some relation in the sequence has its rows met by the set named by `D`. -/
@[expose] def Good (Q : ForcingPoset V) (L D : ZFSet.{u}) : Prop :=
  ∃ b ∈ ZFSet.omega.{u}, RowTable ZFSet.omega Q (tab L b) D

/-- The tables of the submodel can be met together with `X` densely below `q`, for all relations
in the sequence. -/
@[expose] def GuardA (Q : ForcingPoset V) (N L X q : ZFSet.{u}) : Prop :=
  ∀ b ∈ ZFSet.omega.{u}, Guard ZFSet.omega Q N (tab L b) X q

/-- A prefix and a continuation jointly address the given requirement. -/
@[expose] def UsefulA (Q : ForcingPoset V) (L X D t s : ZFSet.{u}) : Prop :=
  Good Q L D → ∃ b ∈ Q.P, ∃ i ∈ ZFSet.omega, Q.Le t b ∧
    ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X

/-- All recorded pairs meet the specified requirement. -/
@[expose] def RecordedA (Q : ForcingPoset V) (L X D F : ZFSet.{u}) : Prop :=
  ∀ a ∈ Q.P, ∀ s ∈ Q.P, ZFSet.pair a s ∈ F → UsefulA Q L X D a s

/-- The formula for the tables of one relation. -/
private def RawT (A K w L b D : ZFSet.{u}) : Prop :=
  ∀ R ∈ A, ∀ m ∈ w, ∃ i ∈ w, ∃ a ∈ A, ZFSet.pair a R ∈ K ∧
    ZFSet.pair b (ZFSet.pair m i) ∈ L ∧ ZFSet.pair a i ∈ D

private theorem rowTable_iff {Q : ForcingPoset V} (ho : Q.one = ∅) {L b D : ZFSet.{u}} :
    RowTable ZFSet.omega Q (tab L b) D ↔ RawT Q.P Q.le ZFSet.omega L b D := by
  refine forall₂_congr fun R _ ↦ forall₂_congr fun m hm ↦ exists_congr fun i ↦
    and_congr_right fun hi ↦ exists_congr fun a ↦ and_congr_right fun ha ↦
      and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
  constructor
  · rintro ⟨c, -, -, hc⟩
    exact (pair_level.mp (pair_constTable.mp hc).2).2
  · exact fun h ↦ ⟨Q.one, Q.one_mem_P, Q.le_one a ha,
      pair_constTable.mpr ⟨ho, pair_level.mpr ⟨⟨hm, hi⟩, h⟩⟩⟩

private def RawG (A K w N L X q : ZFSet.{u}) : Prop :=
  ∀ b ∈ w, ∀ D ∈ N, RawT A K w L b D → ∀ r ∈ A, ZFSet.pair r q ∈ K → ∃ v ∈ A,
    ZFSet.pair v r ∈ K ∧ ∃ a ∈ A, ∃ b ∈ A, ∃ i ∈ w, ZFSet.pair v a ∈ K ∧ ZFSet.pair v b ∈ K ∧
      ZFSet.pair a i ∈ D ∧ ZFSet.pair b i ∈ X

private theorem guard_iff {Q : ForcingPoset V} (ho : Q.one = ∅) {N L X q : ZFSet.{u}} :
    GuardA Q N L X q ↔ RawG Q.P Q.le ZFSet.omega N L X q :=
  forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ imp_congr (rowTable_iff ho) Iff.rfl

variable {N L X : ZFSet.{u}}

theorem definable_guardA (Q : ForcingPoset V) (ho : Q.one = ∅) (hN : N ∈ V) (hL : L ∈ V)
    (hX : X ∈ V) : Definable1 V (GuardA Q N L X) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := Q.P_mem
  have hK := Q.le_mem
  have h : Definable1 V (RawG Q.P Q.le ZFSet.omega N L X) := by
    unfold RawG RawT
    zfdef
  exact h.of_iff fun _ _ ↦ (guard_iff ho).symm

theorem def_usefulA (Q : ForcingPoset V) (ho : Q.one = ∅) (hL : L ∈ V) (hX : X ∈ V) :
    Definable3 V (UsefulA Q L X) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := Q.P_mem
  have hK := Q.le_mem
  have h : Definable3 V fun D t s ↦ (∃ b ∈ ZFSet.omega.{u}, RawT Q.P Q.le ZFSet.omega L b D) →
      ∃ b ∈ Q.P, ∃ i ∈ ZFSet.omega, ZFSet.pair t b ∈ Q.le ∧
        ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X := by
    unfold RawT
    zfdef
  exact h.of_iff fun _ _ ↦ imp_congr (exists_congr fun _ ↦ and_congr_right fun _ ↦
    (rowTable_iff ho).symm) Iff.rfl

theorem def_recordedA (Q : ForcingPoset V) (ho : Q.one = ∅) (hL : L ∈ V) (hX : X ∈ V) :
    Definable2 V (RecordedA Q L X) := by
  have hu := def_usefulA Q ho hL hX
  have hP := Q.P_mem
  unfold RecordedA
  zfdef [hu]

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The guard at a variable stage. -/
@[expose] def GuardAtA (S : CSIterSpec M κ) (N L X k q : ZFSet.{u}) : Prop :=
  ∃ hk : k ∈ insert κ κ, GuardA (P S hk) N L X q

theorem def_guard_atA (S : CSIterSpec M κ) (hN : N ∈ M.carrier) (hL : L ∈ M.carrier)
    (hX : X ∈ M.carrier) : Definable2 M.carrier (GuardAtA S N L X) := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hG := csIterGraph_mem S
  have h : Definable2 M.carrier fun k q ↦ ∃ A ∈ M.carrier, ∃ K ∈ M.carrier,
      ZFSet.pair k (ZFSet.pair A K) ∈ csIterGraph M S ∧ RawG A K ZFSet.omega N L X q := by
    unfold RawG RawT
    zfdef
  refine h.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨A, -, K, -, hg, h⟩
    obtain ⟨hk, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp hg
    exact ⟨hk, (guard_iff (Q := P S hk) rfl).mpr h⟩
  · rintro ⟨hk, h⟩
    exact ⟨_, (P S hk).P_mem, _, (P S hk).le_mem,
      (pair_mem_wfRecGraph_csIter S).mpr ⟨hk, rfl, rfl⟩, (guard_iff (Q := P S hk) rfl).mp h⟩

/-- The interpretation of the name meets every set in the generic submodel which meets all rows of
some relation in the sequence. -/
@[expose] def HitA (M : CTM.{u}) (P : ForcingPoset M.carrier) (N L τ q : ZFSet.{u}) : Prop :=
  ∀ b ∈ ZFSet.omega.{u}, HitAt ZFSet.omega M P N (tab L b) τ q

end Defs

/-- The conditional extension property for a fixed name `τ` of a set of natural numbers and for
submodels which contain the parameter `c`. -/
@[expose] def Extends (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (L c τ : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : Prop :=
  ∀ {θ N β q p : ZFSet.{u}},
    θ ∈ M.carrier → IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    csIterP M spec α ∈ N → csIterLe M spec α ∈ N → c ∈ N → L ∈ N →
    (hβ : β ∈ insert κ κ) → β ⊆ α → β ∈ N →
    q ∈ (csIterPoset M spec hβ).P → IsNGenericIn M.carrier (csIterPoset M spec hβ) N q →
    τ ∈ M.carrier → IsName (csIterPoset M spec hβ).P τ →
    HitA M (csIterPoset M spec hβ) N L τ q →
    p ∈ N → p ∈ (csIterPoset M spec hα).P →
    ∃ r, PPointLimit.Master (csIterPoset M spec hα) N β q p r ∧
      HitA M (csIterPoset M spec hα) N L τ r

section Mix

variable {M : CTM.{u}} {κ k l β θ τ X N L A c f q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

private theorem guard_map (ih : Extends M S L c τ hl)
    (hm : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N) (hcN : c ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (ht : τ ∈ M.carrier)
    (hn : IsName (P S hk).P τ) (hLN : L ∈ N)
    (hh : HitA M (P S hk) N L τ q)
    (hx : X ∈ M.carrier) (hread : Reads (P S hl) X τ)
    (hA : A ∈ M.carrier) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc A (P S hβ).P f) (hlabel : ∀ a ∈ A, apply f a ∈ N) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc A (P S hl).P g ∧ IsCountableIn M.carrier (ran g) ∧
      ∀ a ∈ A, Master (P S hl) N k q (restrict (apply f a) l) (apply g a) ∧
        GuardA (P S hl) N L X (apply g a) := by
  obtain ⟨hP, hL, hPow⟩ :=
    csIter_reflect_stage S hm.mem hm.regular hβ hp hm.elem hpn hln hl hlb hln'
  have hd := def_master (P S hl) hm.elem.1 (hm.trans hkn)
    (M.model.trans (P S hk).P_mem hq.1) (hm.trans hln')
  have hd' : Definable2 M.carrier (fun s e ↦
      Master (P S hl) N k q (restrict s l) e ∧ GuardA (P S hl) N L X e) :=
    hd.and ((definable_guardA (P S hl) rfl hm.elem.1 (hm.trans hLN) hx).reindex (fun _ ↦ 1))
  have hs : ran f ⊆ N := by
    intro s h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hF) ha]
    exact hlabel _ (ZFSet.pair_mem_prod.mp (hF.1 ha)).1
  have hc := isCountableIn_of_subset (ran_mem hf) hm.elem.1 hs hm.elem.2.1
  obtain ⟨w, hw, hW, hmaster⟩ := exists_selector_of_definable (ran_mem hf) (P S hl).P_mem hd'
    fun s hsr ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hsr
      obtain ⟨e, he, hit⟩ := ih hm.mem hm.regular hm.large hPow hm.elem hP hL hcN hLN hk hkl hkn
        hq.1 hq ht hn hh (hm.restrict_mem (hs hsr) hln')
        (res_mem hl (show s ∈ (P S hβ).P from (ZFSet.pair_mem_prod.mp (hF.1 ha)).2))
      exact ⟨e, he.2.1.1, he, fun b hb ↦ (hit b hb).guard hm hP rfl omega_mem
        (hm.trans (tab_mem_submodel hm hLN hb)) hread⟩
  have hfn := isFunction_of_isFunc hF
  have hfr : ZFSet.IsFunc A (ran f) f := (dom_eq_of_isFunc hF) ▸ hfn.isFunc_dom_ran
  let g := compFunc A (ran f) (P S hl).P f w
  have hg : g ∈ M.carrier := compFunc_mem hA (ran_mem hf) (P S hl).P_mem hf hw
  have hG : ZFSet.IsFunc A (P S hl).P g := isFunc_compFunc hfr hW
  have hwr := countable_ran_of_isFunction hw (isFunction_of_isFunc hW)
    ((dom_eq_of_isFunc hW).symm ▸ hc)
  have hgr : ran g ⊆ ran w := by
    intro e he
    obtain ⟨a, ha⟩ := mem_ran.mp he
    obtain ⟨-, -, s, -, -, hw⟩ := pair_mem_compFunc.mp ha
    exact mem_ran.mpr ⟨s, hw⟩
  refine ⟨g, hg, hG, isCountableIn_of_subset (ran_mem hg) (ran_mem hw) hgr hwr,
    fun a ha ↦ ?_⟩
  have hav := apply_mem_codomain hfr ha
  have he : apply g a = apply w (apply f a) :=
    apply_eq_of_mem (isFunction_of_isFunc hG) (pair_mem_compFunc.mpr
      ⟨ha, apply_mem_codomain hW hav, _, hav,
        pair_apply_mem hfn ((dom_eq_of_isFunc hF).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hW) ((dom_eq_of_isFunc hW).symm ▸ hav)⟩)
  rw [he]
  exact hmaster _ hav

/-- Advance from k to l using an antichain of prefixes carrying labels in N. -/
theorem mix_guard (ih : Extends M S L c τ hl)
    (hm : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N) (hcN : c ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (ht : τ ∈ M.carrier)
    (hn : IsName (P S hk).P τ) (hLN : L ∈ N)
    (hh : HitA M (P S hk) N L τ q)
    (hx : X ∈ M.carrier) (hread : Reads (P S hl) X τ)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hlow : ∀ a ∈ A, (P S hk).Le a q)
    (hf : f ∈ M.carrier) (hF : ZFSet.IsFunc A (P S hβ).P f)
    (hlabel : ∀ a ∈ A, apply f a ∈ N) (hres : ∀ a ∈ A, (P S hβ).Le a (restrict (apply f a) k)) :
    ∃ q', IsNGenericIn M.carrier (P S hl) N q' ∧ GuardA (P S hl) N L X q' ∧ restrict q' k = q ∧
      ∀ v, (P S hl).Le v q' → ∀ a ∈ A, (P S hl).Le v a →
        (P S hl).Le v (restrict (apply f a) l) := by
  obtain ⟨g, hg, hG, hc, hmaster⟩ := guard_map ih hm hp hpn hln hcN hkl hlb hkn hln'
    hq ht hn hLN hh hx hread hA hf hF hlabel
  obtain ⟨q', hq', he, hbranch⟩ := csIter_mix S hk hl hkl hq.1 hA ha hd hlow
    hg hG hc (fun _ h ↦ (hmaster _ h).1.1)
  have hcase (v) (hv : (P S hl).Le v q') :
      ∃ w, (P S hl).Le w v ∧ ∃ a ∈ A, (P S hl).Le w (apply g a) := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hwv, a, ha', hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hwv, a, ha', hbranch w (hwv.trans hv) a ha' hwa⟩
  refine ⟨q', ⟨hq', ?_⟩, ?_, he, ?_⟩
  · intro D hdn hds hdd v hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨d, hd', u, hu, huw, hud⟩ := (hmaster a ha').1.2.1.2 D hdn hds hdd w hwe
    exact ⟨d, hd', u, hu, huw.trans hwv, hud⟩
  · intro b hb D hdn hu v _ hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨u, hu', huw, hj⟩ := (hmaster a ha').2 b hb D hdn hu w hwv.mem_left hwe
    exact ⟨u, hu', huw.trans hwv, hj⟩
  intro v hv a ha' hva
  have hvk := proj_le hk hva (ha.1 ha')
  have has := (csIter_le_iff_of_mem S hk hβ (fun _ h ↦ hlb (hkl h)) (ha.1 ha')
    (res_mem hk (show apply f a ∈ (P S hβ).P from apply_mem_codomain hF ha'))).mp (hres a ha')
  apply (hmaster a ha').1.2.2 v hv.mem_left (hbranch v hv a ha' hvk)
  rw [restrict_restrict_of_subset hkl]
  exact hva.trans (lift_le hl hkl has)

end Mix

section Fusion

variable {N L X w e q q' F F' : ZFSet.{u}}
  {M : CTM.{u}} {κ β θ τ c : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}

/-- A transition keeping the next guard and recording the current table. -/
@[expose] def AdvanceA (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (N L X w e n q F q' F' : ZFSet.{u}) : Prop :=
  Advance S hβ ∅ ∅ N ∅ w n q F q' F' ∧
    (∃ l ∈ β, ZFSet.pair (insert n n) l ∈ w ∧ GuardAtA S N L X l q') ∧
      ∃ D ∈ N, ZFSet.pair n D ∈ e ∧ RecordedA (P S hβ) L X D F'

theorem def_advanceA (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ)
    (hn : N ∈ M.carrier) (hE : L ∈ M.carrier) (hx : X ∈ M.carrier) (hw : w ∈ M.carrier)
    (he : e ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ ↦ AdvanceA S hβ N L X w e (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := M.model.trans
  have hne := nonempty (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hg := (def_guard_atA S hn hE hx).reindex (fun | 0 => 0 | _ => 5)
  have h := DefinablePred.ex
    ((Delta0Pred.isSucc ht hne 1 0).toDefinable.and
      (DefinablePred.bex_const ht (csIter_mem_M S hβ)
        ((Delta0Pred.pair_mem_const ht hne hw 1 0).toDefinable.and hg)))
  have hr := DefinablePred.bex_const ht hn
    ((Delta0Pred.pair_mem_const ht hne he 1 0).toDefinable.and
    ((def_recordedA (P S hβ) rfl hE hx).reindex (fun | 0 => 0 | _ => 5)))
  refine ((def_advance S hβ h0 h0 hn h0 hw).and (h.and hr)).of_iff fun ρ hρ ↦
    and_congr Iff.rfl (and_congr ?_ Iff.rfl)
  simp only [envCons_zero, envCons_succ, Function.comp_apply]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, insert_mem (hρ 0) (hρ 0), rfl, h⟩⟩

/-- Select the next continuation for the current table below any prefix. The relation in the
sequence whose rows are met by the table is fixed first. -/
private theorem exists_index (Q : ForcingPoset M.carrier) (L D : ZFSet.{u}) :
    ∃ b ∈ ZFSet.omega.{u}, Good Q L D → RowTable ZFSet.omega Q (tab L b) D := by
  by_cases h : Good Q L D
  · obtain ⟨b, hb, h⟩ := h
    exact ⟨b, hb, fun _ ↦ h⟩
  · exact ⟨_, zfNat_mem_omega 0, fun h' ↦ (h h').elim⟩

/-- All parameters of one fusion, including the enumeration of requirements. -/
structure Plan (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (θ N w e c τ L X : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ
  carrier : (P S hβ).P ∈ N
  order : (P S hβ).le ∈ N
  param : c ∈ N
  seq : L ∈ N
  levels : Levels L
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  inc : ∀ i : ℕ, stage w i ∈ stage w (i+1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i
  enum_mem : e ∈ M.carrier
  enum : IsSurjection ZFSet.omega N e
  name_mem : τ ∈ M.carrier
  table_mem : X ∈ M.carrier
  names : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → IsName (P S hk).P τ
  reads : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → Reads (P S hk) X τ
  earlier : ∀ l (hl : l ∈ insert κ κ), l ∈ β → Extends M S L c τ hl

namespace Plan

variable (H : Plan S hβ θ N w e c τ L X)

include H

theorem info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain H.func (zfNat_mem_omega i))

theorem index (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (H.info i).2)

theorem sub (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (H.info i).2

theorem grow (i : ℕ) : stage w i ⊆ stage w (i+1) :=
  ((csIter_isOrdinal S hβ).mem (H.info (i+1)).2).isTransitive _ (H.inc i)

theorem mono {i j : ℕ} (hij : i ≤ j) : stage w i ⊆ stage w j := by
  induction hij with
  | refl => exact fun _ h ↦ h
  | @step j _ ih => exact fun _ h ↦ H.grow j (ih h)

theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ zfNat_mem_omega i)

theorem step (i : ℕ) (hq : IsNGenericIn M.carrier (P S (H.index i)) N q)
    (hg : GuardA (P S (H.index i)) N L X q)
    (hf : F ∈ Pool S hβ) (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) q F) :
    ∃ q' ∈ (P S hβ).P, ∃ F' ∈ Pool S hβ, AdvanceA S hβ N L X w e (zfNat i) q F q' F' := by
  let D := apply e (zfNat i)
  have hd : D ∈ N := apply_mem_codomain H.enum.1 (zfNat_mem_omega i)
  have hD := H.model.trans hd
  have ht := M.model.trans
  have h0 := empty_mem M.carrier
  have hEm := H.model.trans H.seq
  obtain ⟨b, hb, hbD⟩ := exists_index (P S hβ) L D
  have hqM := ht (P S (H.index i)).P_mem hq.1
  have hn := def_next (P S hβ) h0 h0 H.model.elem.1 h0 (csIter_mem_M S (H.index i))
    (csIter_mem_M S (H.index (i+1))) (ht omega_mem (zfNat_mem_omega (i+1)))
    hqM (ht (pool_mem S hβ) hf)
  have hu := (def_usefulA (P S hβ) rfl hEm H.table_mem).spec hD
  have hdef : Definable2 M.carrier (fun t s ↦ Next (P S hβ) ∅ ∅ N ∅ (stage w i)
      (stage w (i+1)) (zfNat (i+1)) q F t s ∧ UsefulA (P S hβ) L X D t s) := hn.and hu
  obtain ⟨hK, hKl, hpow⟩ := csIter_reflect_stage S H.model.mem H.model.regular hβ H.power
    H.model.elem H.carrier H.order (H.index i) (H.sub i) (H.info i).1
  obtain ⟨A, hA, ha, hden, hlow, f, hf, hF, hn⟩ :=
    labelled_antichain hdef (P S hβ).P_mem hq.1 fun _ hx ↦ by
      obtain ⟨t, ht, s, hs, h1, h2⟩ := IndexedRows.next_useful H.model (H.sub i) (H.sub (i+1))
        (H.index (i+1)) (H.info i).1 H.carrier H.order hK hKl hd hq
        (rows (S := S) (H.index i) H.model H.seq H.levels hb) (hg b hb) hv hx
      exact ⟨t, ht, s, hs, h1, fun h ↦ h2 (hbD h)⟩
  have hh : HitA M (P S (H.index i)) N L τ q := fun b hb ↦ by
    have hE := rows (S := S) (H.index i) H.model H.seq H.levels hb
    exact (hg b hb).hitAt H.model hpow hK hKl rfl hE.index hE.mem hE.full hE.sub H.table_mem
      (H.reads _ (H.index i) (H.mono (Nat.zero_le _)))
  obtain ⟨u, he, hg', heq, hb'⟩ := mix_guard (H.earlier _ (H.index (i+1)) (H.info (i+1)).2)
    H.model H.power H.carrier H.order H.param (H.grow i) (H.sub (i+1)) (H.info i).1 (H.info (i+1)).1
    hq H.name_mem (H.names _ (H.index i) (H.mono (Nat.zero_le _))) H.seq hh H.table_mem
    (H.reads _ (H.index (i+1)) (H.mono (Nat.zero_le _))) hA ha hden hlow hf hF
    (fun a h ↦ (hn a h).1.2.2.1) (fun a h ↦ (hn a h).1.2.1)
  obtain ⟨F', hf', hv', hprog, hrec⟩ := IndexedRows.record_useful (H.grow i) (H.sub (i+1))
    hq.1 he.1 heq hA ha hden hf hF (fun a h ↦ ⟨(hn a h).1, fun h' ↦ (hn a h).2 ⟨b, hb, h'⟩⟩) hb'
  have hep := ((prefix_iff (S := S) (hβ := hβ) (H.index (i+1)) (H.sub _)).mp he.1).1
  exact ⟨u, hep, F', hf', ⟨_, zfNat_mem_omega (i+1), rfl, _, (H.info i).2, H.entry i,
    _, (H.info (i+1)).2, H.entry (i+1), heq.symm, ⟨_, he⟩, hv', hprog⟩,
    ⟨_, (H.info (i+1)).2, H.entry (i+1), _, hg'⟩, D, hd, pair_apply_mem
      (isFunction_of_isFunc H.enum.1) ((dom_eq_of_isFunc H.enum.1).symm ▸ zfNat_mem_omega i),
      fun a h s hs h1 h2 ↦ hrec a h s hs h1 (hbD h2)⟩

theorem unpack (i : ℕ) (h : AdvanceA S hβ N L X w e (zfNat i) q F q' F') :
    restrict q' (stage w i) = q ∧ IsNGenericIn M.carrier (P S (H.index (i+1))) N q' ∧
      GuardA (P S (H.index (i+1))) N L X q' ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w (i+1)) (zfNat (i+1)) q' F' ∧
      Progress (P S hβ) (stage w i) (stage w (i+1)) q F q' F' ∧
      RecordedA (P S hβ) L X (apply e (zfNat i)) F' := by
  obtain ⟨⟨m, -, rfl, k, -, hk, l, -, hl, heq, ⟨_, hg⟩, hv, hp⟩,
    ⟨l', _, hl', _, hg'⟩, D, _, hd, hr⟩ := h
  have he₁ : stage w i = k := apply_eq_of_mem (isFunction_of_isFunc H.func) hk
  have he₂ : stage w (i+1) = l := apply_eq_of_mem (isFunction_of_isFunc H.func) hl
  have he₃ : stage w (i+1) = l' := apply_eq_of_mem (isFunction_of_isFunc H.func) hl'
  have he₄ := apply_eq_of_mem (isFunction_of_isFunc H.enum.1) hd
  subst k l l' D
  exact ⟨heq.symm, hg, hg', hv, hp, hr⟩

end Plan

end Fusion

end TopologyByExample.Forcing.LevelHitting
