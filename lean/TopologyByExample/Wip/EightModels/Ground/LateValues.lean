/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Wip.EightModels.Ground.NormalForm
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Few values on a box of late points

We consider a bounded sequence of natural numbers which depends in a Borel way on a tuple of points
of the ground model. After some stage each tuple of a given number of different points belongs to a
box on which the term with the number `j` has at most `h j` values, for all `j`. Here `h` is a
function of the ground model which tends to infinity. This is the Sacks property of the finite
powers of the family of trees, stated for the points of the ground model.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess IndependentSplitting
  CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r α β γ : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}
  {m s : ℕ} {S S' : Set ℕ} {c : List (Pt (points V U))}

/-! ### Slaloms given by definable relations -/

omit [TransitiveModel V] in
/-- The sections of a slalom have few natural numbers. -/
theorem encard_le_of_slim {h : ℕ → ℕ} {A : ZFSet.{u}} (hA : Slim V ZFSet.omega h A) (j : ℕ) :
    {w : ℕ | ZFSet.pair (zfNat j) (zfNat w) ∈ A}.encard ≤ h j := by
  rw [← zfNat_injective.{u}.encard_image]
  refine (Set.encard_le_encard ?_).trans (hA.bound j)
  rintro _ ⟨w, hw, rfl⟩
  exact hw

/-- A definable relation with few values gives a slalom. -/
theorem slim_pairSep {h : ℕ → ℕ} {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (hh : ∀ j, {w : ℕ | P (zfNat j) (zfNat w)}.encard ≤ h j) :
    Slim V ZFSet.omega h (ZFSet.pairSep P ZFSet.omega ZFSet.omega) := by
  have hω := omega_mem (M := V)
  refine ⟨pairSep_mem hP hω hω, fun z hz ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · refine (Set.encard_le_encard (t := zfNat '' {w : ℕ | P (zfNat j) (zfNat w)}) ?_).trans
      ((zfNat_injective.encard_image _).trans_le (hh j))
    intro z hz
    obtain ⟨a, -, b, hb, he, h⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨w, rfl⟩ := mem_omega_iff.mp hb
    exact ⟨w, h, rfl⟩

omit [TransitiveModel V] in
theorem pair_mem_pairSep {P : ZFSet.{u} → ZFSet.{u} → Prop} {j w : ℕ} :
    ZFSet.pair (zfNat j) (zfNat w) ∈ ZFSet.pairSep P ZFSet.omega ZFSet.omega ↔
      P (zfNat j) (zfNat w) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr
    ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, h⟩⟩
  obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-! ### Boxes which decide a value -/

/-- All tuples of `m` points after `β` in the box have no value or the value `v`. -/
def Dec (β : ZFSet.{u}) (m : ℕ) (Q : List (Pt (points V U)) → ℕ → Prop) (S : Set ℕ) (v : ℕ) :
    Prop :=
  ∀ x : List (Pt (points V U)), Spot m β x → Within S x → ∀ w, Q x w → w = v

theorem Dec.mono {Q : List (Pt (points V U)) → ℕ → Prop} {v : ℕ} (h : Dec γ m Q S v)
    (hγβ : γ ∈ β) : Dec β m Q S v := fun x hx ↦ h x (hx.mono hγβ)

/-- After some stage each tuple belongs to a box on which the sequence has few values. -/
def FewValues (h : ℕ → ℕ) (β : ZFSet.{u}) (m : ℕ) (Q : List (Pt (points V U)) → ℕ → ℕ → Prop) :
    Prop :=
  ∀ x : List (Pt (points V U)), Spot m β x → ∃ S, IsBox V U m β S ∧ Within S x ∧
    ∀ j, {w | ∃ x', Spot m β x' ∧ Within S x' ∧ Q x' j w}.encard ≤ h j

/-- A box with the entries given by a list of indices of trees. -/
def boxOf (g : Set ℕ) (q : List ℕ) : Set ℕ := codeTuple (entry (treeOf g) q)

/-- The relation between a stage, a box and its list of indices is definable. -/
theorem exists_boxOfRel : ∃ E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V E ∧
    ∀ g ∈ reals V, ∀ S ∈ reals V, ∀ k : ℕ, E (natSet g) (natSet S) (zfNat k) ↔
      ∃ q : List ℕ, encode q = k ∧ S = boxOf g q := by
  obtain ⟨E, hE, hE'⟩ := exists_definable3 (N := V) (R := fun g S k ↦ ∃ q : List ℕ, encode q = k ∧
    ∀ a, a ∈ S ↔ ∃ (i : ℕ) (t : Str), a = encode (i, t) ∧
      ∀ r', q[i]? = some r' → encode ((0 : ℕ), r', t) ∈ g) (by uarith)
  refine ⟨E, hE, fun g hg S hS k ↦ (hE' g hg S hS k).trans (exists_congr fun q ↦
    and_congr_right fun _ ↦ ⟨fun h ↦ Set.ext h, fun h a ↦ ?_⟩)⟩
  rw [h]
  rfl

/-- A finite number of stages with a monotone property have a common bound. -/
theorem exists_forall_lt {P : ℕ → ZFSet.{u} → Prop}
    (hP : ∀ i, ∀ β ∈ aleph1In V, ∀ γ ∈ β, P i γ → P i β)
    (h : ∀ i, ∃ β ∈ aleph1In V, P i β) (n : ℕ) :
    ∃ β ∈ aleph1In V, ∀ i < n, P i β := by
  induction n with
  | zero => exact ⟨∅, zero_mem_aleph1, by simp⟩
  | succ n ih =>
    obtain ⟨β, hβ, h₁⟩ := ih
    obtain ⟨γ, hγ, h₂⟩ := h n
    obtain ⟨δ, hδ, hβδ, hγδ⟩ := exists_max hβ hγ
    refine ⟨δ, hδ, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact hP i δ hδ β hβδ (h₁ i hi)
    · exact hP i δ hδ γ hγδ h₂

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

theorem boxOf_real (hβ : β ∈ aleph1In V) (q : List ℕ) : boxOf (U β) q ∈ reals V :=
  (H.isCond_codeTuple (n := q.length) (fun i ↦ ⟨β, hβ, entry_mem (H.admissible hβ) q i⟩)
    fun _ hi ↦ entry_of_none (List.getElem?_eq_none hi)).real

omit H in
/-- Every box is given by a list. -/
theorem exists_boxOf (h : IsBox V U m β S) : ∃ q, S = boxOf (U β) q := by
  obtain ⟨q, hq⟩ := exists_entry h.tree h.cond.finitary
  exact ⟨q, h.cond.code.trans (congrArg codeTuple (funext hq)).symm⟩

/-- Below each box there is a box which decides a bounded Borel value. -/
theorem exists_decide {Q : List (Pt (points V U)) → ℕ → Prop} {b : ℕ}
    (hQ : ∀ v, ∃ β ∈ aleph1In V, LocConst β m fun x ↦ Q x v) (hb : ∀ x v, Q x v → v < b)
    (hu : ∀ x v w, Q x v → Q x w → v = w) (hS : IsCond V U m S) :
    ∃ S', IsCond V U m S' ∧ S' ⊆ S ∧ ∃ γ ∈ aleph1In V, ∃ v, Dec γ m Q S' v := by
  obtain ⟨α, hα, hαQ⟩ := exists_forall_lt (P := fun v β ↦ LocConst β m fun x ↦ Q x v)
    (fun v β hβ γ hγ h ↦ H.locConst_mono hβ hγ h) hQ b
  obtain ⟨β, hβ, hSβ⟩ := H.exists_isBox hS
  obtain ⟨δ, hδ, hαδ, hβδ⟩ := exists_max hα hβ
  obtain ⟨ε, hε, hap⟩ := H.exists_apart hδ
  obtain ⟨γ, hγ, hδγ, hεγ⟩ := exists_max hδ hε
  by_cases h : ∃ x v, Spot m γ x ∧ Within S x ∧ Q x v
  · obtain ⟨x, v, hx, hSx, hv⟩ := h
    obtain ⟨S', hS', hSx', h'⟩ := hαQ v (hb x v hv) x (hx.mono (mem_trans_aleph1 hγ hαδ hδγ))
    obtain ⟨p, hp, h₁, h₂⟩ := (H.power_compat_iff hS hS'.cond).mpr fun i ↦ by
      rcases Nat.lt_or_ge i m with hi | hi
      · have hi : i < x.length := hx.length.symm ▸ hi
        exact hap _ ((H.isBox_mono hδ hβδ hSβ).tree i) _ ((H.isBox_mono hδ hαδ hS').tree i)
          x[i] ((hx.after _ (List.getElem_mem hi)).mono hεγ)
          (hSx i _ (List.getElem?_eq_getElem hi)) (hSx' i _ (List.getElem?_eq_getElem hi))
      · rw [hS.full i hi, hS'.cond.full i hi]
        exact ⟨_, H.admissible_all.full, subset_rfl, subset_rfl⟩
    obtain ⟨p, hpc, rfl⟩ := H.exists_isCond hp
    refine ⟨p, hpc, hpc.subset_iff.mpr ((H.power_le_iff hpc hS).mp h₁), α, hα, v,
      fun y hy hpy w hw ↦ hu y w v hw ?_⟩
    exact (h' y hy (hpy.mono (hpc.subset_iff.mpr ((H.power_le_iff hpc hS'.cond).mp h₂)))).mpr hv
  · exact ⟨S, hS, subset_rfl, γ, hγ, 0, fun x hx hSx w hw ↦ (h ⟨x, w, hx, hSx, hw⟩).elim⟩

/-- The relation between stages, boxes and numbers for which the box decides the value is
definable. -/
theorem exists_decRel {Q : List (Pt (points V U)) → ℕ → ℕ → Prop}
    {W : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hW : Definable3 V W)
    (hWQ : ∀ x (j w : ℕ), W (natSet (code (x ++ c) s)) (zfNat j) (zfNat w) ↔ Q x j w) :
    ∃ D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V D ∧ ∀ β ∈ aleph1In V, ∀ S,
      IsCond V U m S → ∀ j : ℕ, D β (natSet S) (zfNat j) ↔ ∃ v, Dec β m (fun x ↦ Q x j) S v := by
  obtain ⟨Z, hZ, hZ'⟩ := H.exists_spotRel
  obtain ⟨I, hI, hI'⟩ := H.exists_withinRel
  have hC : natSet.{u} (code c (Nat.pair m s)) ∈ V := H.isSpace_points.code_real _ _
  have hT := H.isSpace_points.tspace.mem
  have hω := omega_mem (M := V)
  refine ⟨fun β S j ↦ ∃ v ∈ ZFSet.omega.{u}, ∀ z ∈ tspace (points V U),
    Z (natSet (code c (Nat.pair m s))) β z → I S z → ∀ w ∈ ZFSet.omega.{u}, W z j w → w = v,
    by zfdef [hZ, hI, hW], fun β hβ S hS j ↦ ?_⟩
  refine exists_nat.trans ?_
  refine exists_congr fun v ↦ ⟨fun h x hx hSx w hw ↦ ?_, ?_⟩
  · exact zfNat_injective (h _ (code_mem_tspace _ _) ((hZ' c m s β hβ _).mpr ⟨x, hx, rfl⟩)
      ((hI' S hS.real _ _).mpr ((within_append hx.length hS.full).mpr hSx)) _ (zfNat_mem_omega w)
        ((hWQ x j w).mpr hw))
  · rintro h _ - hz hI w hw hzw
    obtain ⟨x, hx, rfl⟩ := (hZ' c m s β hβ _).mp hz
    obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
    exact congrArg zfNat (h x hx ((within_append hx.length hS.full).mp ((hI' S hS.real _ _).mp hI))
      w ((hWQ x j w).mp hzw))

/-- **One stage for all values.** There is a stage `β` such that for each `j` the boxes of the stage
`β` which decide the value with the number `j` form a predense set. -/
theorem exists_decide_all {Q : List (Pt (points V U)) → ℕ → ℕ → Prop}
    {W : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hW : Definable3 V W)
    (hWQ : ∀ x (j w : ℕ), W (natSet (code (x ++ c) s)) (zfNat j) (zfNat w) ↔ Q x j w) {b : ℕ → ℕ}
    (hQ : ∀ j v, ∃ β ∈ aleph1In V, LocConst β m fun x ↦ Q x j v) (hb : ∀ x j v, Q x j v → v < b j)
    (hu : ∀ x j v w, Q x j v → Q x j w → v = w) :
    ∃ β ∈ aleph1In V, ∀ j, ∀ T, IsCond V U m T → ∃ S, IsBox V U m β S ∧
      (H.power m).Compat (natSet T) (natSet S) ∧ ∃ v, Dec β m (fun x ↦ Q x j) S v := by
  obtain ⟨D, hD, hD'⟩ := H.exists_decRel (m := m) hW hWQ
  obtain ⟨B, hB, hB'⟩ := H.exists_boxRel
  have hC : natSet.{u} (code c (Nat.pair m s)) ∈ V := H.isSpace_points.code_real _ _
  have hω := omega_mem (M := V)
  have ho := aleph1In_mem (M := V)
  have hPω := powersetIn_mem hω
  have hPm := (H.power m).P_mem
  have hle := definable_le (H.power m)
  let K (j β : ZFSet.{u}) : Prop := ∀ t ∈ (H.power m).P, ∃ a ∈ (H.power m).P,
    B (natSet (code c (Nat.pair m s))) β a ∧ (∃ q ∈ (H.power m).P, (H.power m).Le q t ∧
      (H.power m).Le q a) ∧ D β a j
  have hK : Definable2 V K := by zfdef [hB, hle, hD]
  have hKi {j : ℕ} {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) :
      K (zfNat j) β ↔ ∀ T, IsCond V U m T → ∃ S,
      IsBox V U m β S ∧ (H.power m).Compat (natSet T) (natSet S) ∧
        ∃ v, Dec β m (fun x ↦ Q x j) S v := by
    constructor
    · intro h T hT
      obtain ⟨a, ha, h₁, h₂, h₃⟩ := h _ (H.mem_power.mpr hT)
      obtain ⟨S, hS, rfl⟩ := H.exists_isCond ha
      exact ⟨S, (hB' c m s β hβ S hS.real).mp h₁, h₂, (hD' β hβ S hS j).mp h₃⟩
    · intro h t ht
      obtain ⟨T, hT, rfl⟩ := H.exists_isCond ht
      obtain ⟨S, h₁, h₂, h₃⟩ := h T hT
      exact ⟨_, H.mem_power.mpr h₁.cond, (hB' c m s β hβ S h₁.cond.real).mpr h₁, h₂,
        (hD' β hβ S h₁.cond j).mpr h₃⟩
  obtain ⟨β, hβ, h⟩ := exists_countable_bound hω isCountableIn_omega hK fun j hj ↦ by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    let E := ZFSet.sep (fun a ↦ ∃ γ ∈ aleph1In V, D γ a (zfNat j)) (H.power m).P
    have hj' : zfNat.{u} j ∈ V := trans hω hj
    have hE : E ∈ V := sep_mem_of_definable (by zfdef [hD]) hPm
    obtain ⟨E', hE', hsub, hc, hpre, -⟩ := H.exists_sealed_power hE ZFSet.sep_subset fun p hp ↦ by
      obtain ⟨T, hT, rfl⟩ := H.exists_isCond hp
      obtain ⟨S, hS, hST, γ, hγ, h⟩ := H.exists_decide (hQ j) (fun x ↦ hb x j) (fun x ↦ hu x j) hT
      have hS' := H.mem_power.mpr hS
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hS', γ, hγ, (hD' γ hγ S hS j).mpr h⟩, _, hS',
        (H.power_le_iff hS hT).mpr (hS.subset_iff.mp hST),
        (H.power_le_iff hS hS).mpr fun _ ↦ subset_rfl⟩
    have hEP := hsub.trans (ZFSet.sep_subset (p := fun a ↦ ∃ γ ∈ aleph1In V, D γ a (zfNat j)))
    obtain ⟨γ, hγ, hbox⟩ := H.exists_isBox_all hE' hEP hc
    obtain ⟨γ', hγ', hdec⟩ := exists_countable_bound hE' hc (R := fun a γ ↦ D γ a (zfNat j))
      (by zfdef [hD]) fun a ha ↦ (ZFSet.mem_sep.mp (hsub ha)).2
    obtain ⟨β, hβ, h₁, h₂⟩ := exists_max hγ hγ'
    refine ⟨β, hβ, (hKi hβ).mpr fun T hT ↦ ?_⟩
    obtain ⟨a, ha, hTa⟩ := hpre _ (H.mem_power.mpr hT)
    obtain ⟨S, hS, rfl⟩ := H.exists_isCond (hEP ha)
    obtain ⟨ε, hε, h⟩ := hdec _ ha
    have hε1 := mem_aleph1_trans hε hγ'
    obtain ⟨v, hv⟩ := (hD' ε hε1 S hS j).mp h
    exact ⟨S, H.isBox_mono hβ h₁ (hbox S ha), hTa, v, hv.mono (mem_trans_aleph1 hβ hε h₂)⟩
  refine ⟨β, hβ, fun j T hT ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := h _ (zfNat_mem_omega j)
  obtain ⟨S, h₁, h₂, v, h₃⟩ := (hKi (mem_aleph1_trans hγ hβ)).mp h T hT
  exact ⟨S, H.isBox_mono hβ hγ h₁, h₂, v, h₃.mono hγ⟩

/-- **The Sacks property for late points.** -/
theorem exists_few {Q : List (Pt (points V U)) → ℕ → ℕ → Prop}
    {W : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hW : Definable3 V W)
    (hWQ : ∀ x (j w : ℕ), W (natSet (code (x ++ c) s)) (zfNat j) (zfNat w) ↔ Q x j w)
    (hu : ∀ x j v w, Q x j v → Q x j w → v = w) (hβ : β ∈ aleph1In V)
    (hdec : ∀ j, ∀ T, IsCond V U m T → ∃ S, IsBox V U m β S ∧
      (H.power m).Compat (natSet T) (natSet S) ∧ ∃ v, Dec β m (fun x ↦ Q x j) S v)
    {h : ℕ → ℕ} (hh : Ar (reals V) fun x : ℕ × ℕ ↦ h x.1 = x.2) (hpos : ∀ j, 1 ≤ h j)
    (htop : Grows h) (hS : IsCond V U m S) :
    ∃ S', IsCond V U m S' ∧ S' ⊆ S ∧
      ∀ j, {w | ∃ x, Spot m β x ∧ Within S' x ∧ Q x j w}.encard ≤ h j := by
  classical
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · refine ⟨S, hS, subset_rfl, fun j ↦ (Set.encard_le_one_iff.mpr ?_).trans
      (by exact_mod_cast hpos j)⟩
    rintro v w ⟨x, hx, -, hv⟩ ⟨y, hy, -, hw⟩
    obtain rfl := List.length_eq_zero_iff.mp hx.length
    obtain rfl := List.length_eq_zero_iff.mp hy.length
    exact hu _ j v w hv hw
  have h𝒩 := arithClosed_reals (V := V)
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have hC : natSet.{u} (code c (Nat.pair m s)) ∈ V := H.isSpace_points.code_real _ _
  have hg : natSet.{u} (U β) ∈ V := H.real hβ
  have hβV := trans aleph1In_mem hβ
  obtain ⟨D, hD, hD'⟩ := H.exists_decRel (m := m) hW hWQ
  obtain ⟨B, hB, hB'⟩ := H.exists_boxRel
  obtain ⟨E, hE, hE'⟩ := exists_boxOfRel (V := V)
  -- the lists of indices of the boxes which decide a value
  obtain ⟨A, hA, hA'⟩ := exists_real_of_definable (V := V) (P := fun j k ↦
    ∃ a ∈ powersetIn V ZFSet.omega.{u}, E (natSet (U β)) a k ∧
      B (natSet (code c (Nat.pair m s))) β a ∧ D β a j) (by zfdef [hE, hB, hD])
  have hAi (j : ℕ) (q : List ℕ) : Nat.pair j (encode q) ∈ A ↔ IsBox V U m β (boxOf (U β) q) ∧
      ∃ v, Dec β m (fun x ↦ Q x j) (boxOf (U β) q) v := by
    rw [hA']
    constructor
    · rintro ⟨a, ha, h₁, h₂, h₃⟩
      obtain ⟨a, ka, rfl⟩ := exists_real ha
      obtain ⟨q', hq, rfl⟩ := (hE' _ (H.real hβ) _ ka _).mp h₁
      obtain rfl := encode_injective hq
      have hb := (hB' c m s β hβ _ ka).mp h₂
      exact ⟨hb, (hD' β hβ _ hb.cond j).mp h₃⟩
    · rintro ⟨h₁, h₂⟩
      have hr := H.boxOf_real hβ q
      exact ⟨_, natSet_mem_powerset hr, (hE' _ (H.real hβ) _ hr _).mpr ⟨q, rfl, rfl⟩,
        (hB' c m s β hβ _ hr).mpr h₁, (hD' β hβ _ h₁.cond j).mpr h₂⟩
  let F (j : ℕ) : Family := fun k i ↦ {t | (Nat.pair j k ∈ A ∧ ∃ q : List ℕ, encode q = k ∧
    ∀ r', q[i]? = some r' → encode ((0 : ℕ), r', t) ∈ U β) ∨ (Nat.pair j k ∉ A ∧ 1 ≤ i)}
  have hF {j : ℕ} {q : List ℕ} (hq : Nat.pair j (encode q) ∈ A) (i : ℕ) :
      F j (encode q) i = entry (treeOf (U β)) q i := by
    ext t
    simp only [F, hq, Set.mem_ofPred_eq, true_and, not_true_eq_false, false_and, or_false]
    exact ⟨fun ⟨q', h, h'⟩ ↦ encode_injective h ▸ h', fun h ↦ ⟨q, rfl, h⟩⟩
  have hAA := ar_mem hA
  have hUA := ar_mem (H.real hβ)
  have hFA : Ar (reals V) fun x : (ℕ × ℕ × ℕ) × Str ↦ x.2 ∈ F x.1.1 x.1.2.1 x.1.2.2 := by
    simp only [F, Set.mem_ofPred_eq]
    arith h𝒩 [hAA, hUA, Primrec₂.natPair]
  have hFf (j k : ℕ) : Finitary (F j k) := by
    by_cases hk : Nat.pair j k ∈ A
    · by_cases hq : ∃ q : List ℕ, encode q = k
      · obtain ⟨q, rfl⟩ := hq
        rw [show F j (encode q) = entry (treeOf (U β)) q from funext (hF hk)]
        exact finitary_entry _ _
      · obtain ⟨a, ha, h, -⟩ := (hA' j k).mp hk
        obtain ⟨a, ka, rfl⟩ := exists_real ha
        obtain ⟨q, h, -⟩ := (hE' _ (H.real hβ) _ ka _).mp h
        exact (hq ⟨q, h⟩).elim
    · refine ⟨1, fun i hi ↦ Set.eq_univ_of_forall fun t ↦ .inr ⟨hk, hi⟩⟩
  have hFp (j : ℕ) : Predense (AllTrees V U) (F j) := by
    intro p hp _
    have hT := H.isCond_codeTuple (n := m) (p := fun i ↦ if i < m then p i else Set.univ)
      (fun i ↦ by split_ifs; exacts [hp i, H.admissible_all.full])
      fun i hi ↦ ite_eq_right (by omega)
    obtain ⟨S, hS, hTS, hv⟩ := hdec j _ hT
    obtain ⟨q, rfl⟩ := exists_boxOf hS
    refine ⟨encode q, fun i ↦ ?_⟩
    have hc := (H.power_compat_iff hT hS.cond).mp hTS i
    rw [hF ((hAi j q).mpr ⟨hS, hv⟩)]
    simp only [boxOf, tupleOf_codeTuple] at hc
    split_ifs at hc with hi
    · exact hc
    · obtain ⟨R, hR, -, hR'⟩ := hc
      have hfull := hS.cond.full i (not_lt.mp hi)
      rw [boxOf, tupleOf_codeTuple] at hfull
      exact ⟨p i, hp i, subset_rfl, hfull ▸ Set.subset_univ _⟩
  obtain ⟨T, hT, L, hL⟩ := H.exists_sacks (l := m) (p := tupleOf S) (fun i _ ↦ hS.tree i) hFp hFf
    hFA hh hpos htop
  have hT' := H.isCond_codeTuple (n := m) (p := fun i ↦ if i < m then T i else Set.univ)
    (fun i ↦ by split_ifs with hi; exacts [(hT i hi).1, H.admissible_all.full])
    fun i hi ↦ ite_eq_right (by omega)
  refine ⟨_, hT', hT'.subset_iff.mpr fun i ↦ ?_, fun j ↦ ?_⟩
  · rw [tupleOf_codeTuple]
    split_ifs with hi
    · exact (hT i hi).2
    · rw [hS.full i (not_lt.mp hi)]
  -- each value is the value decided by one of the chosen boxes
  have hval (k : ℕ) : ∃ v, ∀ q : List ℕ, encode q = k → Nat.pair j (encode q) ∈ A →
      Dec β m (fun x ↦ Q x j) (boxOf (U β) q) v := by
    by_cases h : ∃ q : List ℕ, encode q = k ∧ Nat.pair j (encode q) ∈ A
    · obtain ⟨q, rfl, hq⟩ := h
      obtain ⟨v, hv⟩ := ((hAi j q).mp hq).2
      exact ⟨v, fun q' h _ ↦ encode_injective h ▸ hv⟩
    · exact ⟨0, fun q hq hA ↦ (h ⟨q, hq, hA⟩).elim⟩
  choose v hv using hval
  refine (Set.encard_le_encard (t := ((L j).toFinset.image v : Finset ℕ)) ?_).trans ?_
  · rintro w ⟨x, hx, hSx, hw⟩
    choose y hy using fun i : ℕ ↦ show ∃ y : ℕ → Bool, ∀ h : i < x.length,
        ∃ α, y = pt U α ∧ x[i].val = pset U α from by
      by_cases h : i < x.length
      · obtain ⟨α, -, h'⟩ := exists_stage_of_pt x[i]
        exact ⟨_, fun _ ↦ ⟨α, rfl, h'⟩⟩
      · exact ⟨fun _ ↦ true, fun h' ↦ (h h').elim⟩
    have hyT (i : ℕ) (hi : i < m) (n : ℕ) : seg (y i) n ∈ T i := by
      have hi' : i < x.length := hx.length.symm ▸ hi
      obtain ⟨α, hα, hα'⟩ := hy i hi'
      have h := hSx i _ (List.getElem?_eq_getElem hi')
      rw [hα', meets_pset, ← hα, tupleOf_codeTuple, ite_eq_left hi] at h
      exact h n
    have hrow (n : ℕ) := (hL j).2 (fun i ↦ seg (y i) n) fun i hi ↦ hyT i hi n
    have hgood {k n : ℕ} (h : ∀ i < m, seg (y i) n ∈ F j k i) :
        ∃ q : List ℕ, encode q = k ∧ Nat.pair j (encode q) ∈ A := by
      rcases h 0 hm with ⟨h, q, hq, -⟩ | ⟨-, h⟩
      · exact ⟨q, hq, hq ▸ h⟩
      · omega
    obtain ⟨k, hk, hkx⟩ : ∃ k ∈ L j, ∀ n, ∀ i < m, seg (y i) n ∈ F j k i := by
      by_contra! hcon
      choose! N hN using hcon
      obtain ⟨k, hk, h⟩ := hrow ((L j).toFinset.sup N)
      obtain ⟨i, hi, hni⟩ := hN k hk
      obtain ⟨q, rfl, hq⟩ := hgood h
      refine hni ?_
      have h := h i hi
      rw [hF hq] at h ⊢
      exact ((H.admissible hβ).perfect _ (entry_mem (H.admissible hβ) q i)).closed _ h _
        (seg_prefix _ (Finset.le_sup (f := N) (List.mem_toFinset.mpr hk)))
    obtain ⟨q, rfl, hq⟩ := hgood (hkx 0)
    refine Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨_, List.mem_toFinset.mpr hk, ?_⟩)
    refine (hv _ q rfl hq x hx (fun i z hz ↦ ?_) w hw).symm
    obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hz
    obtain ⟨α, hα, hα'⟩ := hy i hi
    rw [hα', meets_pset, ← hα, boxOf, tupleOf_codeTuple]
    exact fun n ↦ hF hq i ▸ hkx n i (hx.length ▸ hi)
  · rw [Set.encard_coe_eq_coe_finsetCard]
    exact_mod_cast (Finset.card_image_le.trans (List.toFinset_card_le _)).trans (hL j).1

/-- The relation between stages and boxes for which there are few values is definable. -/
theorem exists_fewRel {W : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hW : Definable3 V W)
    {h : ℕ → ℕ} {γ : ZFSet.{u}} (hh : Width V h γ) :
    ∃ F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V F ∧
      ∀ (c : List (Pt (points V U))) (m s : ℕ) (Q : List (Pt (points V U)) → ℕ → ℕ → Prop),
        (∀ x (j w : ℕ), W (natSet (code (x ++ c) s)) (zfNat j) (zfNat w) ↔ Q x j w) →
          ∀ β ∈ aleph1In V, ∀ S, IsCond V U m S →
            (F (natSet (code c (Nat.pair m s))) β (natSet S) ↔
              ∀ j, {w | ∃ x, Spot m β x ∧ Within S x ∧ Q x j w}.encard ≤ h j) := by
  obtain ⟨Z, hZ, hZ'⟩ := H.exists_spotRel
  obtain ⟨I, hI, hI'⟩ := H.exists_withinRel
  have hT := H.isSpace_points.tspace.mem
  have hω := omega_mem (M := V)
  have hsl := definable_slim hh hω
  have hP2 := powersetIn_mem (prod_mem hω hω)
  refine ⟨fun C β S ↦ ∃ a ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} ZFSet.omega),
    Slim V ZFSet.omega h a ∧ ∀ z ∈ tspace (points V U), Z C β z → I S z →
      ∀ j ∈ ZFSet.omega.{u}, ∀ w ∈ ZFSet.omega.{u}, W z j w → ZFSet.pair j w ∈ a,
    by zfdef [hZ, hI, hW, hsl], fun c m s Q hWQ β hβ S hS ↦ ?_⟩
  have hC : natSet.{u} (code c (Nat.pair m s)) ∈ V := H.isSpace_points.code_real _ _
  constructor
  · rintro ⟨a, -, ha, h⟩ j
    refine (Set.encard_le_encard ?_).trans (encard_le_of_slim ha j)
    rintro w ⟨x, hx, hSx, hw⟩
    exact h _ (code_mem_tspace _ _) ((hZ' c m s β hβ _).mpr ⟨x, hx, rfl⟩)
      ((hI' S hS.real _ _).mpr ((within_append hx.length hS.full).mpr hSx)) _ (zfNat_mem_omega j) _
        (zfNat_mem_omega w) ((hWQ x j w).mpr hw)
  · intro hf
    have hβV := trans aleph1In_mem hβ
    have hSV : natSet.{u} S ∈ V := hS.real
    let P (j w : ZFSet.{u}) : Prop := ∃ z ∈ tspace (points V U),
      Z (natSet (code c (Nat.pair m s))) β z ∧ I (natSet S) z ∧ W z j w
    have hP : Definable2 V P := by zfdef [hZ, hI, hW]
    have ha := slim_pairSep hP (h := h) fun j ↦ (Set.encard_le_encard ?_).trans (hf j)
    · refine ⟨_, (mem_powersetIn (prod_mem hω hω)).mpr ⟨ha.mem, ha.sub⟩, ha,
        fun z hz h₁ h₂ j hj w hw h₃ ↦ ZFSet.mem_pairSep.mpr ⟨j, hj, w, hw, rfl, z, hz, h₁, h₂, h₃⟩⟩
    · rintro w ⟨z, -, h₁, h₂, h₃⟩
      obtain ⟨x, hx, rfl⟩ := (hZ' c m s β hβ _).mp h₁
      exact ⟨x, hx, (within_append hx.length hS.full).mp ((hI' S hS.real _ _).mp h₂),
        (hWQ x j w).mp h₃⟩

/-- **Few values.** After some stage each tuple belongs to a box on which the sequence has few
values. -/
theorem exists_fewValues {Q : List (Pt (points V U)) → ℕ → ℕ → Prop}
    {W : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hW : Definable3 V W)
    (hWQ : ∀ x (j w : ℕ), W (natSet (code (x ++ c) s)) (zfNat j) (zfNat w) ↔ Q x j w) {b : ℕ → ℕ}
    (hQ : ∀ j v, ∃ β ∈ aleph1In V, LocConst β m fun x ↦ Q x j v) (hb : ∀ x j v, Q x j v → v < b j)
    (hu : ∀ x j v w, Q x j v → Q x j w → v = w) {h : ℕ → ℕ} {γ : ZFSet.{u}} (hh : Width V h γ)
    (hpos : ∀ j, 1 ≤ h j) (htop : Grows h) : ∃ β ∈ aleph1In V, FewValues h β m Q := by
  obtain ⟨β, hβ, hdec⟩ := H.exists_decide_all hW hWQ hQ hb hu
  obtain ⟨F, hF, hF'⟩ := H.exists_fewRel hW hh
  have hC : natSet.{u} (code c (Nat.pair m s)) ∈ V := H.isSpace_points.code_real _ _
  have hγ := hh.mem
  have hhA : Ar (reals V) fun x : ℕ × ℕ ↦ h x.1 = x.2 := by
    obtain ⟨A, hA, hA'⟩ := exists_real_of_definable (V := V) (P := fun i m ↦ ZFSet.pair i m ∈ γ)
      (by zfdef)
    have hAA := ar_mem hA
    have h𝒩 := arithClosed_reals (V := V)
    have he (x : ℕ × ℕ) : h x.1 = x.2 ↔ Nat.pair x.1 x.2 ∈ A := by
      rw [hA', CreatureQSet.Width.pair_iff hh, eq_comm]
    simp only [he]
    arith h𝒩 [hAA, Primrec₂.natPair]
  have hPm := (H.power m).P_mem
  have hβV := trans aleph1In_mem hβ
  obtain ⟨β', hβ', hseal⟩ := H.exists_sealed_box (m := m)
    (D := ZFSet.sep (fun a ↦ F (natSet (code c (Nat.pair m s))) β a) (H.power m).P)
    (sep_mem_of_definable (by zfdef [hF]) hPm) ZFSet.sep_subset fun p hp ↦ by
      obtain ⟨T, hT, rfl⟩ := H.exists_isCond hp
      obtain ⟨S, hS, hST, h⟩ := H.exists_few hW hWQ hu hβ hdec hhA hpos htop hT
      have hS' := H.mem_power.mpr hS
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hS', (hF' c m s Q hWQ β hβ S hS).mpr h⟩, _, hS',
        (H.power_le_iff hS hT).mpr (hS.subset_iff.mp hST),
        (H.power_le_iff hS hS).mpr fun _ ↦ subset_rfl⟩
  obtain ⟨δ, hδ, h₁, h₂⟩ := exists_max hβ hβ'
  refine ⟨δ, hδ, fun x hx ↦ ?_⟩
  obtain ⟨S, hS, hSb, hSx⟩ := hseal x (hx.mono h₂)
  refine ⟨S, H.isBox_mono hδ h₂ hSb, hSx, fun j ↦ (Set.encard_le_encard ?_).trans
    ((hF' c m s Q hWQ β hβ S hSb.cond).mp (ZFSet.mem_sep.mp hS).2 j)⟩
  exact fun w ⟨x', hx', h⟩ ↦ ⟨x', hx'.mono h₁, h⟩

end IsSystem

end TopologyByExample.Forcing.EightModels
