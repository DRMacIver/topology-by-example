/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Mixture
public import TopologyByExample.Forcing.PPoint.LimitGeneric
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# One step of the fusion

In one step of the fusion for limit stages each label is refined so that its condition belongs to a
given dense set and its table is a join of the old table with a given positive table. All
requirements on the next state are definable over the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PPointLimit.Setup CreatureQSet Encodable PartitionForcing

variable {M : CTM.{u}} {κ β k l p q q' r s u v a x x' y O D U T T' C Ω B X F H n t e W :
  ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ} {θ N : ZFSet.{u}} {ℓ : Line.{u}} {w w' w₀ : Node}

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

/-! ### Definability -/

/-- The relation is definable over the model. -/
theorem definable_fulfils (hN : N ∈ M.carrier) (hO : O ∈ M.carrier) :
    Definable3 M.carrier (Fulfils S hβ O N) := by
  have hP := (P S hβ).P_mem
  have hL := definable_le (P S hβ)
  have hlong : longRel ∈ M.carrier := longRel_mem
  unfold Fulfils Finer
  zfdef [hL]

/-- The relation is definable over the model. -/
theorem definable_marked {L : ZFSet.{u}} (hO : O ∈ M.carrier) (hL : L ∈ M.carrier) :
    DefinablePred M.carrier (fun ρ ↦ Marked S hβ O L (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hP := (P S hβ).P_mem
  have hle := definable_le (P S hβ)
  have hlong : longRel ∈ M.carrier := longRel_mem
  have h1 : DefinablePred M.carrier (fun ρ ↦
      PrefixDense (P S hβ) (ρ 0) (ρ 1) fun t ↦ ∃ x ∈ L, ZFSet.pair t x ∈ ρ 3) := by
    unfold PrefixDense
    zfdef [hle]
  have h2 : DefinablePred M.carrier (fun ρ ↦ ∀ t ∈ (P S hβ).P, ∀ s ∈ (P S hβ).P,
      ∀ T ∈ M.carrier, ∀ w ∈ ZFSet.omega.{u},
        ZFSet.pair t (ZFSet.pair s (ZFSet.pair T w)) ∈ ρ 3 →
          ZFSet.pair t s ∈ ρ 2 ∧ MeetP S hβ O (ρ 0) T s w t) := by
    unfold MeetP Wit
    zfdef [hle]
  have h3 : DefinablePred M.carrier (fun ρ ↦ ∀ t ∈ (P S hβ).P, ∀ x ∈ L, ZFSet.pair t x ∈ ρ 3 →
      ∀ t' ∈ (P S hβ).P, ∀ x' ∈ L, ZFSet.pair t' x' ∈ ρ 3 →
        (∃ u ∈ (P S hβ).P, (P S hβ).Le u t ∧ (P S hβ).Le u t') → x = x') := by zfdef [hle]
  exact (h1.and (h2.and h3)).of_iff fun ρ _ ↦
    ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.dense, h.label, h.agree⟩⟩

/-- The relation is definable over the model. -/
theorem definable_fastP {𝒯 : ZFSet.{u}} (hO : O ∈ M.carrier) (h𝒯 : 𝒯 ∈ M.carrier) :
    Definable2 M.carrier (FastP S hβ O 𝒯) := by
  have hP := (P S hβ).P_mem
  have hle := definable_le (P S hβ)
  have hlong : longRel ∈ M.carrier := longRel_mem
  unfold FastP MeetP Wit
  zfdef [hle]

/-- The labels in `H'` refine labels in `H` and fulfil the task `t`. -/
def Linked (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O N L t H H' : ZFSet.{u}) : Prop :=
  ∀ a ∈ (P S hβ).P, ∀ x' ∈ L, ZFSet.pair a x' ∈ H' → ∃ b ∈ (P S hβ).P, ∃ x ∈ L,
    (P S hβ).Le a b ∧ ZFSet.pair b x ∈ H ∧ Fulfils S hβ O N t x' x

/-- A transition of the fusion: the next prefix keeps all trees, and the labels are refined
according to the current task. The sequences `W` and `e` give the stages and the tasks. -/
def Moves (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O 𝒯 L N W e n q z q' z' : ZFSet.{u}) : Prop :=
  ∃ F ∈ Pool S hβ, ∃ F' ∈ Pool S hβ, ∃ H ∈ LabPool S hβ L, ∃ H' ∈ LabPool S hβ L,
    z = ZFSet.pair F H ∧ z' = ZFSet.pair F' H' ∧ Advance S hβ ∅ ∅ N ∅ W n q F q' F' ∧
    (∃ l ∈ β, ZFSet.pair (insert n n) l ∈ W ∧ FastP S hβ O 𝒯 l q' ∧ Marked S hβ O L l q' F' H') ∧
    ∃ t ∈ M.carrier, ZFSet.pair n t ∈ e ∧ Linked S hβ O N L t H H'

/-- The relation is definable over the model. -/
theorem definable_moves {𝒯 L : ZFSet.{u}} (hO : O ∈ M.carrier) (h𝒯 : 𝒯 ∈ M.carrier)
    (hL : L ∈ M.carrier) (hN : N ∈ M.carrier) (hW : W ∈ M.carrier) (he : e ∈ M.carrier) :
    DefinablePred M.carrier
      (fun ρ ↦ Moves S hβ O 𝒯 L N W e (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hP := (P S hβ).P_mem
  have hle := definable_le (P S hβ)
  have h0 := empty_mem M.carrier
  have hβM := csIter_mem_M S hβ
  have h1 : Pool S hβ ∈ M.carrier := pool_mem S hβ
  have h2 : LabPool S hβ L ∈ M.carrier := powersetIn_mem (prod_mem hP hL)
  have h3 := definable_fulfils (S := S) (hβ := hβ) hN hO
  have h4 := definable_fastP (S := S) (hβ := hβ) hO h𝒯
  have h5 := (def_advance S hβ h0 h0 hN h0 hW).reindex
    (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 7 | 4 => 2 | m => m)
  have h6 := (definable_marked (S := S) (hβ := hβ) hO hL).reindex
    (fun | 0 => 0 | 1 => 8 | 2 => 3 | 3 => 1 | m => m)
  refine .bex' (.const h1) (.bex' (.const h1) (.bex' (.const h2) (.bex' (.const h2)
    (.and (by zfdef) (.and (by zfdef) (.and (h5.of_iff fun _ _ ↦ Iff.rfl) (.and ?_ ?_)))))))
  · exact .bex' (.const hβM) (.and (by zfdef) (.and (by zfdef [h4]) (h6.of_iff fun _ _ ↦ Iff.rfl)))
  · unfold Linked
    zfdef [h3, hle]

end TopologyByExample.Forcing.PartitionTight
