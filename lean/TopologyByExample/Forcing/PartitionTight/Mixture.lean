/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Extension
public import TopologyByExample.Forcing.PPoint.LimitSetup
import TopologyByExample.Forcing.Iteration.Mix
import TopologyByExample.Forcing.PPoint.LimitMixture
import TopologyByExample.Forcing.LaverHitting.LimitFusion

/-!
# Mixing master conditions with tables

In the fusion for limit stages each label consists of a condition, a table and a node. We choose
master conditions for the labels on an antichain, mix them, and record the labels at the next stage.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's
AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PPointLimit.Setup CreatureQSet Encodable PartitionForcing

variable {M : CTM.{u}} {κ β k l p q q' r s u v a x A O 𝒯 g T C Ω B X F H n : ZFSet.{u}}
  {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N : ZFSet.{u}} {ℓ : Line.{u}} {w w₀ : Node}

/-- A label: a condition, a table and a node. -/
def lab (s T : ZFSet.{u}) (w : Node) : ZFSet.{u} := ZFSet.pair s (ZFSet.pair T (nd w))

/-- Labels determine their components. -/
theorem lab_inj {s' T' : ZFSet.{u}} {w' : Node} (h : lab s T w = lab s' T' w') :
    s = s' ∧ T = T' ∧ w = w' := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
  exact ⟨h1, h2, nd_injective h3⟩

/-- The labels in the submodel whose table is positive below the condition and above the node. -/
def labs (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s ∈ (P S hβ).P, ∃ T ∈ N, ∃ w : Node, x = lab s T w ∧
    PosTable C Ω (P S hβ).P (P S hβ).le T s w) N

namespace Ctx

variable (E : Ctx S hβ C Ω θ N)

include E

/-- The labels of the submodel. -/
theorem mem_labs : lab s T w ∈ labs S hβ C Ω N ↔ s ∈ (P S hβ).P ∧ s ∈ N ∧ T ∈ N ∧
    PosTable C Ω (P S hβ).P (P S hβ).le T s w := by
  have hm := E.arith.model
  rw [labs, ZFSet.mem_sep]
  constructor
  · rintro ⟨h, s', hs, T', hT, w', he, hp⟩
    obtain ⟨rfl, rfl, rfl⟩ := lab_inj he
    exact ⟨hs, (elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h).1, hT, hp⟩
  · rintro ⟨hs, hsN, hT, hp⟩
    exact ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hsN
      (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hT (E.arith.nat _)),
      s, hs, T, hT, w, rfl, hp⟩

omit E in
/-- Members of the set of labels are labels. -/
theorem exists_lab (hx : x ∈ labs S hβ C Ω N) : ∃ s T w, x = lab s T w := by
  obtain ⟨-, s, -, T, -, w, h, -⟩ := ZFSet.mem_sep.mp hx
  exact ⟨s, T, w, h⟩

/-- The parameters of the formula for positivity belong to the model. -/
theorem definable_pos : Definable3 M.carrier (PosF (stepSet C Ω) oneStep initial
    (ZFSet.prod Ω ZFSet.omega) (P S hβ).P (P S hβ).le) :=
  definable_posF E.stepSet_mem (E.trans E.arith.oneStep_mem) (E.trans E.arith.initial_mem)
    (prod_mem (E.trans E.index) omega_mem) (P S hβ).P_mem (P S hβ).le_mem

/-- The set of labels belongs to the model. -/
theorem labs_mem : labs S hβ C Ω N ∈ M.carrier := by
  have hN := E.arith.model.elem.1
  have hP := (P S hβ).P_mem
  have hd := E.definable_pos
  have h : Definable1 M.carrier (fun x ↦ ∃ s ∈ (P S hβ).P, ∃ T ∈ N, ∃ w ∈ ZFSet.omega.{u},
      x = ZFSet.pair s (ZFSet.pair T w) ∧ PosF (stepSet C Ω) oneStep initial
        (ZFSet.prod Ω ZFSet.omega) (P S hβ).P (P S hβ).le T s w) := by zfdef [hd]
  have := sep_mem_of_definable h hN
  simp only [exists_node, posF_iff] at this
  exact this

/-- The set of tables belongs to the model. -/
theorem tabs_mem : tabs S hβ C Ω N ∈ M.carrier := by
  have hN := E.arith.model.elem.1
  have hP := (P S hβ).P_mem
  have hd := E.definable_pos
  have hL := definable_le (P S hβ)
  have h0 := (P S hβ).one_mem
  have h1 : nd ([] : Node) ∈ M.carrier := nat_mem _
  have h : Definable1 M.carrier (fun T ↦ PosF (stepSet C Ω) oneStep initial
      (ZFSet.prod Ω ZFSet.omega) (P S hβ).P (P S hβ).le T (P S hβ).one (nd []) ∧
      ∀ r ∈ (P S hβ).P, ∃ r' ∈ (P S hβ).P, (P S hβ).Le r' r ∧ ZFSet.pair r' (nd []) ∈ T) := by
    zfdef [hd, hL]
  convert sep_mem_of_definable h hN using 1
  ext T
  rw [tabs, ZFSet.mem_sep, ZFSet.mem_sep, posF_iff]
  refine and_congr_right fun _ ↦ ⟨fun h ↦ ⟨h.table, fun r hr ↦ ?_⟩, fun h ↦ ⟨h.1, fun r hr ↦ ?_⟩⟩
  · obtain ⟨r', h1, h2⟩ := h.root r hr
    exact ⟨r', h1.mem_left, h1, h2⟩
  · obtain ⟨r', -, h1⟩ := h.2 r hr
    exact ⟨r', h1⟩

end Ctx

/-! ### Master conditions for labels -/

/-- The condition `e` at stage `l` is a master condition for the label `x`. -/
def IsMaster (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (hk : k ∈ insert κ κ)
    (hl : l ∈ insert κ κ) (O 𝒯 N q x e : ZFSet.{u}) : Prop :=
  ∃ s ∈ (P S hβ).P, ∃ T ∈ N, ∃ w ∈ ZFSet.omega.{u}, x = ZFSet.pair s (ZFSet.pair T w) ∧
    Master (P S hl) N k q (restrict s l) e ∧ FastP S hβ O 𝒯 l e ∧
    ∀ v ∈ (P S hl).P, (P S hl).Le v e → (P S hk).Le (restrict v k) (restrict s k) →
      MeetP S hβ O k T s w (restrict v k) → MeetP S hβ O l T s w v

/-- The relation is definable over the model. -/
theorem definable_isMaster (hN : N ∈ M.carrier) (hO : O ∈ M.carrier) (h𝒯 : 𝒯 ∈ M.carrier)
    (hq : q ∈ M.carrier) : Definable2 M.carrier (IsMaster S hβ hk hl O 𝒯 N q) := by
  have hkM := csIter_mem_M S hk
  have hlM := csIter_mem_M S hl
  have hP := (P S hβ).P_mem
  have hPl := (P S hl).P_mem
  have hL := definable_le (P S hβ)
  have hLl := definable_le (P S hl)
  have hLk := definable_le (P S hk)
  have hlong : longRel ∈ M.carrier := longRel_mem
  have hm := def_master (P S hl) hN hkM hq hlM
  unfold IsMaster FastP MeetP Wit
  zfdef [hL, hLl, hLk, hm]

/-- Choose master conditions for the labels on an antichain. -/
theorem master_map (ih : ExtendsAt S C Ω B X hl) (E : Ctx S hβ C Ω θ N) (hB : B ∈ N)
    (hX : X ∈ N) (hℓ : IsLine M.carrier C Ω B N ℓ) (hkl : k ⊆ l) (hlb : l ⊆ β) (hkN : k ∈ N)
    (hlN : l ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) k q)
    (hA : A ∈ M.carrier) (hg : g ∈ M.carrier) (hgf : ZFSet.IsFunc A (labs S hβ C Ω N) g) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc A (P S hl).P h ∧ IsCountableIn M.carrier (ran h) ∧
      ∀ a ∈ A, IsMaster S hβ hk hl (lineRel C ℓ) (tabs S hβ C Ω N) N q (apply g a) (apply h a) := by
  have hm := E.arith.model
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  have hd := definable_isMaster (S := S) (hβ := hβ) (hk := hk) (hl := hl) hm.elem.1 hO E.tabs_mem
    (M.model.trans (P S hk).P_mem hq.1)
  have hs : ran g ⊆ labs S hβ C Ω N := by
    intro s h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hgf.1 ha)).2
  have hc := isCountableIn_of_subset (ran_mem hg) hm.elem.1
    (fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).1) hm.elem.2.1
  obtain ⟨f, hf, hff, hmaster⟩ := exists_selector_of_definable (ran_mem hg) (P S hl).P_mem hd
    fun x hx ↦ by
      obtain ⟨s, T, w, rfl⟩ := Ctx.exists_lab (hs hx)
      obtain ⟨hsP, hsN, hT, hp⟩ := E.mem_labs.mp (hs hx)
      obtain ⟨e, he, h1, h2⟩ := exists_label_master ih E hB hX hℓ hkl hlb hkN hlN hq
        (fun K hK hqK ↦ E.fast hk (hkl.trans hlb) hkN hO hq hF hK hqK) hsN hsP hT hp
      exact ⟨e, he.2.1.1, s, hsP, T, hT, _, nd_mem_omega w, rfl, he, h1, fun v _ ↦ h2 v⟩
  have hfn := isFunction_of_isFunc hgf
  have hfr : ZFSet.IsFunc A (ran g) g := (dom_eq_of_isFunc hgf) ▸ hfn.isFunc_dom_ran
  let h := compFunc A (ran g) (P S hl).P g f
  have hh : h ∈ M.carrier := compFunc_mem hA (ran_mem hg) (P S hl).P_mem hg hf
  have hG : ZFSet.IsFunc A (P S hl).P h := isFunc_compFunc hfr hff
  have hwr := countable_ran_of_isFunction hf (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hc)
  have hgr : ran h ⊆ ran f := by
    intro e he
    obtain ⟨a, ha⟩ := mem_ran.mp he
    obtain ⟨-, -, s, -, -, hw⟩ := pair_mem_compFunc.mp ha
    exact mem_ran.mpr ⟨s, hw⟩
  refine ⟨h, hh, hG, isCountableIn_of_subset (ran_mem hh) (ran_mem hf) hgr hwr, fun a ha ↦ ?_⟩
  have hav := apply_mem_codomain hfr ha
  have he : apply h a = apply f (apply g a) :=
    apply_eq_of_mem (isFunction_of_isFunc hG) (pair_mem_compFunc.mpr
      ⟨ha, apply_mem_codomain hff hav, _, hav,
        pair_apply_mem hfn ((dom_eq_of_isFunc hgf).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hav)⟩)
  rw [he]
  exact hmaster _ hav

/-- Advance from `k` to `l` using an antichain of conditions carrying labels. -/
theorem mix_labels (ih : ExtendsAt S C Ω B X hl) (E : Ctx S hβ C Ω θ N) (hB : B ∈ N)
    (hX : X ∈ N) (hℓ : IsLine M.carrier C Ω B N ℓ) (hkl : k ⊆ l) (hlb : l ⊆ β) (hkN : k ∈ N)
    (hlN : l ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) k q)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hlow : ∀ a ∈ A, (P S hk).Le a q)
    (hg : g ∈ M.carrier) (hgf : ZFSet.IsFunc A (labs S hβ C Ω N) g)
    (hres : ∀ a ∈ A, ∀ s T w, apply g a = lab s T w → (P S hβ).Le a (restrict s k) ∧
      MeetP S hβ (lineRel C ℓ) k T s (nd w) a) :
    ∃ q', IsNGenericIn M.carrier (P S hl) N q' ∧
      FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) l q' ∧ restrict q' k = q ∧
      ∀ a ∈ A, ∀ s T w, apply g a = lab s T w → ∀ v, (P S hl).Le v q' → (P S hl).Le v a →
        (P S hl).Le v (restrict s l) ∧ MeetP S hβ (lineRel C ℓ) l T s (nd w) v := by
  obtain ⟨h, hh, hhf, hc, hmaster⟩ := master_map (hk := hk) ih E hB hX hℓ hkl hlb hkN hlN hq hF
    hA hg hgf
  have hkb := hkl.trans hlb
  obtain ⟨q', hq', he, hbranch⟩ := csIter_mix S hk hl hkl hq.1 hA ha hd hlow
    hh hhf hc fun _ h ↦ by
      obtain ⟨_, -, _, -, _, -, -, h, -⟩ := hmaster _ h
      exact h.1
  have hcase (v) (hv : (P S hl).Le v q') :
      ∃ w, (P S hl).Le w v ∧ ∃ a ∈ A, (P S hl).Le w (apply h a) := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hwv, a, ha', hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hwv, a, ha', hbranch w (hwv.trans hv) a ha' hwa⟩
  refine ⟨q', ⟨hq', ?_⟩, ?_, he, ?_⟩
  · intro D hdn hds hdd v hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨_, -, _, -, _, -, -, h, -⟩ := hmaster a ha'
    obtain ⟨d, hd', u, hu, huw, hud⟩ := h.2.1.2 D hdn hds hdd w hwe
    exact ⟨d, hd', u, hu, huw.trans hwv, hud⟩
  · refine (fastP_iff hlb hq').mpr fun T hT v hv ↦ ?_
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨_, -, _, -, _, -, -, h1, h2, -⟩ := hmaster a ha'
    obtain ⟨u, hu, h⟩ := (fastP_iff hlb h1.2.1.1).mp h2 T hT w hwe
    exact ⟨u, hu.trans hwv, h⟩
  intro a ha' s T w hlab v hv hva
  obtain ⟨hr1, hr2⟩ := hres a ha' s T w hlab
  obtain ⟨s', hs', T', -, w', -, hlab', h1, -, h2⟩ := hmaster a ha'
  rw [hlab] at hlab'
  obtain ⟨rfl, hTw⟩ := ZFSet.pair_inj.mp hlab'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hTw
  have hvk := proj_le hk hva (ha.1 ha')
  have has := (csIter_le_iff_of_mem S hk hβ hkb (ha.1 ha') (res_mem hk hs')).mp hr1
  have hve := hbranch v hv a ha' hvk
  constructor
  · apply h1.2.2 v hv.mem_left hve
    rw [restrict_restrict_of_subset hkl]
    exact hva.trans (lift_le hl hkl has)
  · exact h2 v hv.mem_left hve (hvk.trans has) (hr2.mono (lift_le hβ hkb hvk))

/-! ### Recording labels -/

/-- The labels in `H` belong to labels in `F`, and the conditions force that the trees meet the
line. -/
structure Marked (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O L l q F H : ZFSet.{u}) : Prop where
  dense : PrefixDense (P S hβ) l q fun t ↦ ∃ x ∈ L, ZFSet.pair t x ∈ H
  label : ∀ t ∈ (P S hβ).P, ∀ s ∈ (P S hβ).P, ∀ T ∈ M.carrier, ∀ w ∈ ZFSet.omega.{u},
    ZFSet.pair t (ZFSet.pair s (ZFSet.pair T w)) ∈ H →
      ZFSet.pair t s ∈ F ∧ MeetP S hβ O l T s w t
  agree : ∀ t ∈ (P S hβ).P, ∀ x ∈ L, ZFSet.pair t x ∈ H → ∀ t' ∈ (P S hβ).P, ∀ x' ∈ L,
    ZFSet.pair t' x' ∈ H → (∃ u ∈ (P S hβ).P, (P S hβ).Le u t ∧ (P S hβ).Le u t') → x = x'

/-- The set of possible relations between conditions and labels. -/
abbrev LabPool (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (L : ZFSet.{u}) :=
  powersetIn M.carrier (ZFSet.prod (P S hβ).P L)

/-- Record the labels at the next stage on all conditions below the corresponding member of the
antichain. -/
theorem record (E : Ctx S hβ C Ω θ N) (hkl : k ⊆ l) (hlb : l ⊆ β)
    (hq : q ∈ (P S hk).P) (hq' : q' ∈ (P S hl).P) (he : restrict q' k = q)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hg : g ∈ M.carrier) (hgf : ZFSet.IsFunc A (labs S hβ C Ω N) g)
    (hnext : ∀ a ∈ A, ∀ s T w, apply g a = lab s T w → ∃ b ∈ (P S hβ).P, ∃ r ∈ (P S hβ).P,
      (P S hβ).Le a b ∧ b = restrict b k ∧ ZFSet.pair b r ∈ F ∧ (P S hβ).Le s r)
    (hbranch : ∀ a ∈ A, ∀ s T w, apply g a = lab s T w → ∀ v, (P S hl).Le v q' →
      (P S hl).Le v a → (P S hl).Le v (restrict s l) ∧
        MeetP S hβ (lineRel C ℓ) l T s (nd w) v) :
    ∃ F' ∈ Pool S hβ, ∃ H' ∈ LabPool S hβ (labs S hβ C Ω N),
      Valid (P S hβ) ∅ ∅ N ∅ l n q' F' ∧ Progress (P S hβ) k l q F q' F' ∧
      Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) l q' F' H' ∧
      ∀ t x, ZFSet.pair t x ∈ H' → ∃ a ∈ A, (P S hβ).Le t a ∧ apply g a = x := by
  let L := P S hl
  let Q := P S hβ
  have hkb : k ⊆ β := hkl.trans hlb
  let R (v s) := L.Le v q' ∧ ∃ a ∈ A, L.Le v a ∧ ∃ y ∈ M.carrier, ZFSet.pair a (ZFSet.pair s y) ∈ g
  let R' (v x) := L.Le v q' ∧ ∃ a ∈ A, L.Le v a ∧ ZFSet.pair a x ∈ g
  let F' := ZFSet.pairSep R L.P Q.P
  let H' := ZFSet.pairSep R' L.P (labs S hβ C Ω N)
  have ht := M.model.trans
  have hLP := L.P_mem
  have hQP := Q.P_mem
  have hLd := definable_le L
  have hq'M := ht hLP hq'
  have hlabs := E.labs_mem
  have hm : F' ∈ M.carrier := pairSep_mem (by unfold R; zfdef [hLd]) hLP hQP
  have hm' : H' ∈ M.carrier := pairSep_mem (by unfold R'; zfdef [hLd]) hLP hlabs
  have hgp {a} (ha : a ∈ A) : ZFSet.pair a (apply g a) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ ha)
  have hga {a} (ha : a ∈ A) := apply_mem_codomain hgf ha
  have hpair {v a s T w} (hv : L.Le v q') (ha : a ∈ A) (hva : L.Le v a)
      (hs : apply g a = lab s T w) : ZFSet.pair v s ∈ F' := by
    have h := hgp ha
    have h' := hga ha
    rw [hs] at h h'
    obtain ⟨h1, -, h3, -⟩ := E.mem_labs.mp h'
    exact ZFSet.mem_pairSep.mpr ⟨v, hv.mem_left, _, h1, rfl, hv, a, ha, hva, _,
      pair_mem (E.trans h3) (nat_mem _), h⟩
  have hunpack {v s} (h : ZFSet.pair v s ∈ F') :
      L.Le v q' ∧ ∃ a ∈ A, L.Le v a ∧ ∃ T w, apply g a = lab s T w := by
    obtain ⟨u, -, r, -, he, hv, a, ha, hua, y, -, har⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hgf) har
    obtain ⟨s', T, w, h2⟩ := Ctx.exists_lab (hga ha)
    rw [h1] at h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hv, a, ha, hua, T, w, h1⟩
  have hunpack' {v x} (h : ZFSet.pair v x ∈ H') :
      L.Le v q' ∧ ∃ a ∈ A, L.Le v a ∧ apply g a = x := by
    obtain ⟨u, -, r, -, he, hv, a, ha, hua, har⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hv, a, ha, hua, apply_eq_of_mem (isFunction_of_isFunc hgf) har⟩
  -- Compatible conditions lie below the same member of the antichain.
  have huniq {t v a b} (ha' : a ∈ A) (hb : b ∈ A) (hta : L.Le t a) (hvb : L.Le v b)
      (h : ∃ u ∈ Q.P, Q.Le u t ∧ Q.Le u v) : a = b := by
    obtain ⟨w, -, hwt, hwv⟩ := h
    have hwa := proj_le hk (hwt.trans (lift_le hβ hlb hta)) (ha.1 ha')
    have hwb := proj_le hk (hwv.trans (lift_le hβ hlb hvb)) (ha.1 hb)
    by_contra h
    exact ha.2 a ha' b hb h ⟨_, hwa.mem_left, hwa, hwb⟩
  have hden (v) (hv : L.Le v q') : ∃ w, L.Le w v ∧ ∃ a ∈ A, L.Le w a := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hw, a, ha, hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hw, a, ha, le_prefix_of_proj hkl hw.mem_left hwa⟩
  refine ⟨F', (mem_powersetIn (prod_mem hQP hQP)).mpr ⟨hm, fun z hz ↦ ?_⟩, H',
    (mem_powersetIn (prod_mem hQP hlabs)).mpr ⟨hm', fun z hz ↦ ?_⟩, ⟨?_, ?_, ?_⟩, ?_, ⟨?_, ?_, ?_⟩,
    fun t x h ↦ ?_⟩
  · obtain ⟨v, -, s, hs, rfl, hv, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(lift_le hβ hlb hv).mem_left, hs⟩
  · obtain ⟨v, -, s, hs, rfl, hv, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(lift_le hβ hlb hv).mem_left, hs⟩
  · refine (dense_iff hl hlb hq').mpr fun v hv ↦ ?_
    obtain ⟨w, hw, a, ha, hwa⟩ := hden v hv
    obtain ⟨s, T, w₁, hs⟩ := Ctx.exists_lab (hga ha)
    exact ⟨w, hw, s, (E.mem_labs.mp (hs ▸ hga ha)).1, hpair (hw.trans hv) ha hwa hs⟩
  · intro t _ s _ hts v _ r _ hvr htv
    obtain ⟨-, a, ha', hta, T, w, h1⟩ := hunpack hts
    obtain ⟨-, b, hb, hvb, T', w', h2⟩ := hunpack hvr
    obtain rfl := huniq ha' hb hta hvb htv
    exact (lab_inj (h1.symm.trans h2)).1
  · intro v _ s hsP hvs
    obtain ⟨hv, a, ha', hva, T, w, h1⟩ := hunpack hvs
    have h2 := E.mem_labs.mp (h1 ▸ hga ha')
    exact ⟨lift_le hβ hlb (hbranch a ha' s T w h1 v hv hva).1, h2.2.1, Q.le_one s hsP,
      fun i hi ↦ (ZFSet.notMem_empty i hi).elim, LaverHitting.empty_app hlb hl s⟩
  · refine (dense_iff hk hkb hq).mpr fun x hx ↦ ?_
    obtain ⟨a, ha', t, -, htx, hta⟩ := hd x hx
    obtain ⟨s, T, w, hs⟩ := Ctx.exists_lab (hga ha')
    obtain ⟨b, hb, r, hr, hab, hbe, hbr, hsr⟩ := hnext a ha' s T w hs
    refine ⟨t, htx, b, hb, r, hr, s, hsr.mem_left, (lift_le hβ hkb hta).trans hab,
      hbe, hbr, hsr, ?_⟩
    intro v hv he hvq hvt
    have hv' := (prefix_iff (S := S) (hβ := hβ) hl hlb).mpr ⟨hv, he⟩
    exact hpair ((csIter_le_iff_of_mem S hl hβ hlb hv' hq').mp hvq) ha'
      (((csIter_le_iff_of_mem S hl hβ hlb hv' (lift_le hl hkl hta).mem_left).mp hvt).trans
        (lift_le hl hkl hta)) hs
  · refine (dense_iff hl hlb hq').mpr fun v hv ↦ ?_
    obtain ⟨w, hw, a, ha, hwa⟩ := hden v hv
    exact ⟨w, hw, _, hga ha, ZFSet.mem_pairSep.mpr ⟨w, hw.mem_left, _, hga ha, rfl, hw.trans hv, a,
      ha, hwa, hgp ha⟩⟩
  · intro t _ s _ T _ w hw h
    obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
    obtain ⟨hv, a, ha', hva, h1⟩ := hunpack' h
    exact ⟨hpair hv ha' hva h1, (hbranch a ha' s T w h1 t hv hva).2⟩
  · intro t _ x _ h t' _ x' _ h' hc
    obtain ⟨-, a, ha', hta, rfl⟩ := hunpack' h
    obtain ⟨-, b, hb, hvb, rfl⟩ := hunpack' h'
    rw [huniq ha' hb hta hvb hc]
  · obtain ⟨-, a, ha', hta, rfl⟩ := hunpack' h
    exact ⟨a, ha', lift_le hβ hlb hta, rfl⟩

end TopologyByExample.Forcing.PartitionTight
