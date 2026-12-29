/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Conditions

/-!
# The joint order

An extension keeps every old entry on the old active coordinates. Its new
entries avoid the old commitments. Each promise passes to the family of those
of its opens containing all the new entries. These requirements compose
because each old open is determined by the old active coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J P T U W x i v C p q r δ a Φ α : ZFSet.{u}}

/-- Every entry newly added by `q` lies in `U`. -/
def Hits (q p U : ZFSet.{u}) : Prop :=
  ∀ α ∈ len q, α ∉ len p → apply (seq q) α ∈ U

/-- Restrict a promise to those opens containing all the new entries. -/
def residual (q p P : ZFSet.{u}) := ZFSet.sep (Hits q p) P

theorem mem_residual : U ∈ residual q p P ↔ U ∈ P ∧ Hits q p U := ZFSet.mem_sep

theorem def_hits : Definable3 V Hits :=
  .ball' (.app1 def_len (fun _ ↦ len_mem) (.var 0))
    (.imp (.not (.mem' (.var 0) (.app1 def_len (fun _ ↦ len_mem) (.var 2))))
      (.mem' (.apply (.app1 def_seq (fun _ ↦ seq_mem) (.var 1)) (.var 0)) (.var 3)))

theorem residual_mem (hq : q ∈ V) (hp : p ∈ V) (hP : P ∈ V) : residual q p P ∈ V :=
  sep_mem_of_definable (by zfdef [def_hits]) hP

theorem residual_same (h : len q ⊆ len p) : residual q p P = P :=
  ZFSet.ext fun _ ↦ mem_residual.trans (and_iff_left fun _ hα h' ↦ (h' (h hα)).elim)

/-- The requirements for an extension `q` of `p`. -/
structure Below (q p : ZFSet.{u}) : Prop where
  /-- More coordinates are active. -/
  coords : active p ⊆ active q
  /-- The sequence grows. -/
  length : len p ⊆ len q
  /-- More commitments may be added. -/
  commit : commits p ⊆ commits q
  /-- Old values on old active coordinates are kept. -/
  agree : ∀ α ∈ len p, Agree (active p) (apply (seq p) α) (apply (seq q) α)
  /-- The new entries satisfy the old commitments. -/
  avoids : ∀ U ∈ commits p, ∀ α ∈ len q, α ∉ len p → apply (seq q) α ∉ U
  /-- The residual of each old promise is a new promise. -/
  pro : ∀ P ∈ keep p, residual q p P ∈ keep q

theorem definable_below : Definable2 V Below := by
  let R (q p : ZFSet.{u}) := active p ⊆ active q ∧ len p ⊆ len q ∧ commits p ⊆ commits q ∧
    (∀ α ∈ len p, Agree (active p) (apply (seq p) α) (apply (seq q) α)) ∧
    (∀ U ∈ commits p, ∀ α ∈ len q, α ∉ len p → apply (seq q) α ∉ U) ∧
    ∀ P ∈ keep p, residual q p P ∈ keep q
  have ha (n : ℕ) : DefTerm V (fun ρ ↦ active (ρ n)) :=
    .app1 def_active (fun _ ↦ active_mem) (.var n)
  have hl (n : ℕ) : DefTerm V (fun ρ ↦ len (ρ n)) := .app1 def_len (fun _ ↦ len_mem) (.var n)
  have hs (n : ℕ) : DefTerm V (fun ρ ↦ seq (ρ n)) := .app1 def_seq (fun _ ↦ seq_mem) (.var n)
  have hc (n : ℕ) : DefTerm V (fun ρ ↦ commits (ρ n)) :=
    .app1 def_commits (fun _ ↦ commits_mem) (.var n)
  have hk (n : ℕ) : DefTerm V (fun ρ ↦ keep (ρ n)) := .app1 def_keep (fun _ ↦ keep_mem) (.var n)
  have hr : DefTerm V (fun ρ ↦ residual (ρ 1) (ρ 2) (ρ 0)) :=
    .sep (P := fun U ρ ↦ Hits (ρ 1) (ρ 2) U) (.var 0) (def_hits.app (.var 2) (.var 3) (.var 0))
  have hd : Definable2 V R := by
    refine .and (.subset' (ha 1) (ha 0)) (.and (.subset' (hl 1) (hl 0))
      (.and (.subset' (hc 1) (hc 0)) (.and ?_ (.and ?_ (.ball' (hk 1) (.mem' hr (hk 1)))))))
    · exact .ball' (hl 1) (definable_agree.app (ha 2)
        (.apply (hs 2) (.var 0)) (.apply (hs 1) (.var 0)))
    · exact .ball' (hc 1) (.ball' (hl 1) (.imp (.not (.mem' (.var 0) (hl 3)))
        (.not (.mem' (.apply (hs 2) (.var 0)) (.var 1)))))
  refine hd.of_iff fun ρ _ ↦ ?_
  exact ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩,
    fun h ↦ ⟨h.coords, h.length, h.commit, h.agree, h.avoids, h.pro⟩⟩

theorem Below.refl : Below p p :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ _ ↦ rfl,
    fun _ _ _ h h' ↦ (h' h).elim, fun _ h ↦ by rwa [residual_same (fun _ h ↦ h)]⟩

theorem Below.entry_iff (h : Below q p) (hq : Cond V I J q) (hp : Cond V I J p)
    (hα : α ∈ len p) (hu : U ∈ opens V I (active p)) :
    apply (seq p) α ∈ U ↔ apply (seq q) α ∈ U :=
  ⟨fun h' ↦ agree_mem hu (h.agree _ hα) h' (hq.point (h.length hα)),
    fun h' ↦ agree_mem hu (fun i hi ↦ (h.agree _ hα i hi).symm) h' (hp.point hα)⟩

theorem Below.residual_twice (h : Below r q) (h' : Below q p) (hr : Cond V I J r)
    (hq : Cond V I J q) (hp : Cond V I J p) (hP : P ∈ keep p) :
    residual r q (residual q p P) = residual r p P := by
  refine ZFSet.ext fun U ↦ ?_
  rw [mem_residual, mem_residual, mem_residual]
  have he (hu : U ∈ P) (α) (hα : α ∈ len q) :=
    h.entry_iff hr hq hα (opens_mono h'.coords (hp.sides P hP hu))
  constructor
  · rintro ⟨⟨hu, hq⟩, hr⟩
    refine ⟨hu, fun α hα hn ↦ ?_⟩
    by_cases h : α ∈ len q
    exacts [(he hu α h).mp (hq α h hn), hr α hα h]
  · rintro ⟨hu, hr⟩
    exact ⟨⟨hu, fun α hα hn ↦ (he hu α hα).mpr (hr α (h.length hα) hn)⟩,
      fun α hα hn ↦ hr α hα fun h ↦ hn (h'.length h)⟩

theorem Below.trans (h : Below r q) (h' : Below q p) (hr : Cond V I J r)
    (hq : Cond V I J q) (hp : Cond V I J p) : Below r p := by
  refine ⟨fun _ h₀ ↦ h.coords (h'.coords h₀), fun _ h₀ ↦ h.length (h'.length h₀),
    fun _ h₀ ↦ h.commit (h'.commit h₀), fun α hα i hi ↦ (h'.agree _ hα i hi).trans
      (h.agree _ (h'.length hα) i (h'.coords hi)), fun U hU α hα hn ↦ ?_, fun P hP ↦ ?_⟩
  · by_cases ha : α ∈ len q
    · exact fun hx ↦ h'.avoids U hU α ha hn
        ((h.entry_iff hr hq ha (opens_mono h'.coords (hp.support hU))).mpr hx)
    · exact h.avoids U (h'.commit hU) α hα ha
  · rw [← h.residual_twice h' hr hq hp hP]
    exact h.pro _ (h'.pro P hP)

namespace Ideal

variable (H : Ideal V I J)
include H

theorem initial : Cond V I J (pack V I J ∅ ∅ ∅ ∅ ∅) := by
  refine cond_pack (ctbl_empty H.mem) zero_mem_aleph1 (empty_mem V)
    ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩ (fun i hi ↦ ?_)
    (ctbl_empty H.memJ) (ZFSet.empty_subset _) (ctbl_empty (promises_mem H.mem H.memJ))
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  refine (H.small_empty hi).mono fun x hx ↦ ?_
  obtain ⟨a, ha⟩ := mem_ran.mp hx
  exact (ZFSet.notMem_empty _ ha).elim

omit H in
theorem below_initial : Below p (pack V I J ∅ ∅ ∅ ∅ ∅) := by
  constructor <;> simp [Agree]

/-- The forcing for all omitted points of the system. -/
def poset : ForcingPoset V where
  P := conds V I J
  le := ZFSet.pairSep Below (conds V I J) (conds V I J)
  one := pack V I J ∅ ∅ ∅ ∅ ∅
  P_mem := H.conds_mem
  le_mem := pairSep_mem definable_below H.conds_mem H.conds_mem
  one_mem := H.initial.mem H
  one_mem_P := H.cond_iff.mpr H.initial
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun _ hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun _ _ _ h h' ↦ by
    obtain ⟨hp, hq, h₁⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr,
      h₁.trans h₂ (H.cond_iff.mp hp) (H.cond_iff.mp hq) (H.cond_iff.mp hr)⟩
  le_one := fun _ hp ↦ pair_mem_pairSep.mpr ⟨hp, H.cond_iff.mpr H.initial, below_initial⟩

theorem le_iff : H.poset.Le q p ↔ Cond V I J q ∧ Cond V I J p ∧ Below q p :=
  pair_mem_pairSep.trans (and_congr H.cond_iff (and_congr_left' H.cond_iff))

end Ideal

end TopologyByExample.Forcing.CompactPoints.Joint
