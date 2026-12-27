/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitSetup
public import TopologyByExample.Forcing.PartitionTight.Extension
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Labels with tables

In the fusion for limit stages each label consists of a condition, a table and a node. Below a
condition which forces that the tree of the table meets the line, a label can be refined so that its
condition belongs to a given dense set and its table is a join of the old table with a given
positive table. The set of labels and the refinement are definable over the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PPointLimit.Setup CreatureQSet Encodable PartitionForcing

variable {M : CTM.{u}} {κ β k r s a x x' O D U T C Ω B N t θ q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {ℓ : Line.{u}} {w w₀ : Node}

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

/-! ### Refinements -/

/-- Each node attached by `T'` to a condition and lying on the line above `w'` gives a node attached
by `T` to this condition, at least as long and lying on the line above `w`. -/
def Finer (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O T' w' T w : ZFSet.{u}) : Prop :=
  ∀ r ∈ (P S hβ).P, ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair r u ∈ T' → ZFSet.pair w' u ∈ O →
    ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair r v ∈ T ∧ ZFSet.pair w v ∈ O ∧ ZFSet.pair u v ∈ longRel

/-- A task: a positive table, a dense set and a node which gives a lower bound for the length. -/
def tasks (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ U ∈ tabs S hβ C Ω N, ∃ D ∈ N, ∃ y ∈ ZFSet.omega.{u},
    t = ZFSet.pair U (ZFSet.pair D y) ∧ ∀ r ∈ (P S hβ).P, ∃ r' ∈ (P S hβ).P,
      (P S hβ).Le r' r ∧ r' ∈ D) N

/-- The label `x'` refines the label `x` and fulfils the task `t`. -/
def Fulfils (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O N t x' x : ZFSet.{u}) : Prop :=
  ∃ U ∈ N, ∃ D ∈ N, ∃ y ∈ ZFSet.omega.{u}, t = ZFSet.pair U (ZFSet.pair D y) ∧
    ∃ s ∈ (P S hβ).P, ∃ T ∈ N, ∃ w ∈ ZFSet.omega.{u}, x = ZFSet.pair s (ZFSet.pair T w) ∧
      ∃ s' ∈ (P S hβ).P, ∃ T' ∈ N, ∃ w' ∈ ZFSet.omega.{u}, x' = ZFSet.pair s' (ZFSet.pair T' w') ∧
        (P S hβ).Le s' s ∧ s' ∈ D ∧ ZFSet.pair y w' ∈ longRel ∧ ZFSet.pair s' w' ∈ T' ∧
          Finer S hβ O T' w' T w ∧ ∃ v ∈ ZFSet.omega.{u}, Finer S hβ O T' w' U v

/-- The table of a join gives nodes for both tables. -/
theorem finer_joined {s₁ : Node} (hw : w₀ <+: w) (hon : On C ℓ w₀.length w)
    (hs : s₁.length = w.length) :
    Finer S hβ (lineRel C ℓ) (joined (P S hβ).P (P S hβ).le T U r w s₁) (nd w) T (nd w₀) ∧
      Finer S hβ (lineRel C ℓ) (joined (P S hβ).P (P S hβ).le T U r w s₁) (nd w) U (nd s₁) := by
  constructor <;> refine fun a _ ↦ forall_node.mpr fun u hu hO ↦ ?_
  · obtain ⟨-, -, v, v', hm, h1, -⟩ := mem_joined.mp hu
    obtain ⟨-, h3⟩ := mem_nodeRel.mp hO
    exact ⟨_, nd_mem_omega v, h1, mem_nodeRel.mpr ⟨hw.trans hm.left, hon.glue h3 hm.left hm.under⟩,
      mem_nodeRel.mpr hm.under.1.ge⟩
  · obtain ⟨-, -, v, v', hm, -, h2⟩ := mem_joined.mp hu
    obtain ⟨-, h3⟩ := mem_nodeRel.mp hO
    refine ⟨_, nd_mem_omega v', h2, mem_nodeRel.mpr ⟨hm.right, ?_⟩, mem_nodeRel.mpr hm.under'.1.ge⟩
    rw [hs]
    exact h3.under hm.under' le_rfl

/-- **Refining a label.** Below each condition at stage `k` which forces that the tree of a label
meets the line there is a condition with a finer label which fulfils a given task. -/
theorem exists_finer (E : Ctx S hβ C Ω θ N) (hℓ : IsLine M.carrier C Ω B N ℓ)
    (hk : k ∈ insert κ κ) (hkb : k ⊆ β) (hkN : k ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) k q) (ht : t ∈ tasks S hβ C Ω N)
    (hlab : lab s T w₀ ∈ labs S hβ C Ω N) (haq : (P S hk).Le a q)
    (has : (P S hk).Le a (restrict s k))
    (hm : MeetP S hβ (lineRel C ℓ) k T s (nd w₀) a) :
    ∃ a', (P S hk).Le a' a ∧ ∃ s' T' w', lab s' T' w' ∈ labs S hβ C Ω N ∧
      (P S hk).Le a' (restrict s' k) ∧ MeetP S hβ (lineRel C ℓ) k T' s' (nd w') a' ∧
      (P S hβ).Le s' s ∧ Fulfils S hβ (lineRel C ℓ) N t (lab s' T' w') (lab s T w₀) := by
  obtain ⟨htN, U, hU, D, hDN, y, hy, rfl, hD⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨hUN, hU⟩ := ZFSet.mem_sep.mp hU
  obtain ⟨y, rfl⟩ := exists_node.mp ⟨y, hy, rfl⟩
  obtain ⟨hsP, hsN, hTN, hT⟩ := E.mem_labs.mp hlab
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  have Ek := E.stage hk hkb hkN
  obtain ⟨K, hK, haK⟩ := exists_generic M (P S hk) haq.mem_left
  have hqK := hK.upward haK hq.1 haq
  have hskK := hK.upward haK has.mem_right has
  have hTM := E.trans hTN
  have hUM := E.trans hUN
  have hDM := E.trans hDN
  have hs := E.stepSet_mem
  have hU' : PosTable C Ω (P S hβ).P (P S hβ).le U s [] :=
    hU.table.mono (preord_poset _) (P S hβ).one_mem_P hsP ((P S hβ).le_one s hsP) List.prefix_rfl
  have hsQ : s ∈ quot S hβ k K := mem_quot.mpr ⟨hsP, hskK⟩
  have h00 : nd [] ∈ M.carrier := nat_mem _
  obtain ⟨r, hrK, hrQ, hrD, hrs, w, s₁, hw, hlw, hon, hsl, hrT, hrU, hmeet⟩ :=
    join (P := (P S hβ).P) (D := D) (Ek.extend hK hq hqK) (E.fast hk hkb hkN hO hq hF hK hqK)
      hℓ.steep E.ne preord_quot (E.quot_mem hk hkb hkN hq hK hqK) (Ek.sub hK E.order)
      (Ek.sub hK hTN) (Ek.sub hK hUN) (Ek.sub hK hDN) quot_subset hsQ (Ek.sub hK hsN)
      (hT.quot hkb hK hs hTM hsP) (hm.meets hkb hO hTM hsP hK haK) (hU'.quot hkb hK hs hUM hsP)
      (fun r hr _ ↦ quot_dense hkb hK (R := fun r ↦ ZFSet.pair r (nd []) ∈ U) (by zfdef) hr
        fun r hr ↦ hU.root r hr.mem_left)
      (fun r hr _ ↦ by
        obtain ⟨r', h1, h2, h3⟩ := quot_dense hkb hK (R := fun r ↦ r ∈ D) (by zfdef) hr
          fun r hr ↦ by
            obtain ⟨r', -, h⟩ := hD r hr.mem_left
            exact ⟨r', h⟩
        exact ⟨r', h1, h3, h2⟩) y.length
  obtain ⟨hrP, hrkK⟩ := mem_quot.mp hrQ
  have hrN : r ∈ N := Ek.ground hK hq hqK hrK E.carrier hrP
  have hJN : joined (P S hβ).P (P S hβ).le T U r w s₁ ∈ N :=
    joined_mem E.arith E.carrier E.order hTN hUN hrN
  obtain ⟨b, hbK, hba, hbr⟩ := hK.directed haK hrkK
  obtain ⟨a', -, ha', hm'⟩ := exists_meetP hkb hO (E.trans hJN) hrP hK hmeet hbK
  have hfin := finer_joined (S := S) (hβ := hβ) (T := T) (U := U) (r := r) hw hon hsl
  exact ⟨a', ha'.trans hba, r, _, w, E.mem_labs.mpr ⟨hrP, hrN, hJN, posTable_joined hT hU'
    (preord_poset _) (fun _ h ↦ h) hsP hrP hrs hw List.nil_prefix⟩, ha'.trans hbr, hm', hrs,
    U, hUN, D, hDN, _, nd_mem_omega y, rfl, s, hsP, T, hTN, _, nd_mem_omega w₀, rfl, r, hrP, _, hJN,
    _, nd_mem_omega w, rfl, hrs, hrD, mem_nodeRel.mpr hlw,
    mem_joined.mpr ⟨hrP, (P S hβ).le_refl r hrP, w, s₁, .root hsl, hrT, hrU⟩, hfin.1, _,
    nd_mem_omega s₁, hfin.2⟩

/-- The relation is definable over the model. -/
theorem definable_fulfils (hN : N ∈ M.carrier) (hO : O ∈ M.carrier) :
    Definable3 M.carrier (Fulfils S hβ O N) := by
  have hP := (P S hβ).P_mem
  have hL := definable_le (P S hβ)
  have hlong : longRel ∈ M.carrier := longRel_mem
  unfold Fulfils Finer
  zfdef [hL]

/-- The components of a label which refines another one. -/
theorem Fulfils.unpack {O : ZFSet.{u}} (h : Fulfils S hβ O N t x' x) :
    ∃ U D y s T w s' T' w', t = ZFSet.pair U (ZFSet.pair D (nd y)) ∧ x = lab s T w ∧
      x' = lab s' T' w' ∧ (P S hβ).Le s' s ∧ s' ∈ D ∧ y.length ≤ w'.length ∧
      ZFSet.pair s' (nd w') ∈ T' ∧
      Finer S hβ O T' (nd w') T (nd w) ∧ ∃ v : Node, Finer S hβ O T' (nd w') U (nd v) := by
  obtain ⟨U, -, D, -, y, hy, rfl, s, -, T, -, w, hw, rfl, s', -, T', -, w', hw', rfl, h1, h2, h3,
    h0, h4, v, hv, h5⟩ := h
  obtain ⟨y, rfl⟩ := exists_node.mp ⟨y, hy, rfl⟩
  obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
  obtain ⟨w', rfl⟩ := exists_node.mp ⟨w', hw', rfl⟩
  obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
  exact ⟨U, D, y, s, T, w, s', T', w', rfl, rfl, rfl, h1, h2, mem_nodeRel.mp h3, h0, h4, v, h5⟩

end TopologyByExample.Forcing.PartitionTight
