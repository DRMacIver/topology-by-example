/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Commitments

/-!
# Making commitments while meeting dense sets

Use a list of names and its evaluation map. A task requests membership
in a dense set and a new row commitment, given by a table on the names
and a candidate limit point. This includes arbitrary tables as well as
those recording promises in other extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K T σ b p q D L E C N f t x : ZFSet.{u}}

/-- If possible, record a new commitment at `t` specified by `f`. -/
@[expose] def Record (T t f p L : ZFSet.{u}) : Prop :=
  t ∈ T → (∃ k ∈ ZFSet.omega, ZFSet.pair p k ∈ f) →
    ∃ k ∈ ZFSet.omega, ZFSet.pair p k ∈ f ∧ ZFSet.pair t k ∈ L

theorem exists_record (hT : T ∈ V) (hL : L ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega))
    (t f p : ZFSet.{u}) :
    ∃ L' ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega), L ⊆ L' ∧ Record T t f p L' := by
  by_cases h : t ∈ T ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair p k ∈ f
  · obtain ⟨ht, k, hk, h⟩ := h
    exact ⟨_, insert_mem_finSubsetsIn (prod_mem hT omega_mem)
      (ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩) hL, fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h),
        fun _ _ ↦ ⟨k, hk, h, ZFSet.mem_insert _ _⟩⟩
  · exact ⟨L, hL, fun _ h ↦ h, fun ht hf ↦ (h ⟨ht, hf⟩).elim⟩

namespace Diagram

variable (A : Diagram Q)

/-- The names for conditions. -/
@[expose] def active (Q : ForcingPoset V) (C E : ZFSet.{u}) :=
  ZFSet.sep (fun c ↦ apply E c ∈ Q.P) C

theorem active_mem (h : Represents V K C E) : active Q C E ∈ V := by
  have he := h.eval
  have hP := Q.P_mem
  exact sep_mem_of_definable (by zfdef) h.names

/-- The state consists of a name for a condition and a finite list of commitments. -/
@[expose] def states (Q : ForcingPoset V) (C E T : ZFSet.{u}) :=
  ZFSet.prod (active Q C E) (finSubsetsIn V (ZFSet.prod T ZFSet.omega))

theorem states_mem (h : Represents V K C E) (hT : T ∈ V) : states Q C E T ∈ V :=
  prod_mem (active_mem h) (finSubsetsIn_mem (prod_mem hT omega_mem))

/-- A move meets a dense set and respects all commitments including the new one. -/
@[expose] def Action (E T D t f p L q L' : ZFSet.{u}) : Prop :=
  L ⊆ L' ∧ Record T t f p L' ∧ Q.Le (apply E q) (apply E p) ∧
    (D ⊆ Q.P → Q.IsDense D → apply E q ∈ D) ∧
    Respects V T L' (apply A.π (apply E p)) (apply A.π (apply E q))

/-- A task consists of a prospective dense set, a candidate point and a table. -/
@[expose] def Task (K C E N T z x y : ZFSet.{u}) : Prop :=
  ∃ D ∈ K, ∃ t ∈ N, ∃ f ∈ N, z = ZFSet.pair D (ZFSet.pair t f) ∧
    ∃ p ∈ C, ∃ L ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega),
      ∃ q ∈ C, ∃ L' ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega),
        x = ZFSet.pair p L ∧ y = ZFSet.pair q L' ∧ A.Action E T D t f p L q L'

theorem definable_task (h : Represents V K C E) (hK : K ∈ V) (hN : N ∈ V) (hT : T ∈ V) :
    Definable3 V (A.Task K C E N T) := by
  have hL := finSubsetsIn_mem (prod_mem hT omega_mem)
  have hC := h.names
  have hE := h.eval
  have hp := Q.P_mem
  have hl := Q.le_mem
  have hπ := A.copy.mem
  have hr := definable_respects hT
  unfold Task Action Record ForcingPoset.IsDense ForcingPoset.Le
  zfdef [hr]

theorem next_task (hK : Model V θ K) (hP : Q.P ∈ K) (h : Represents V K C E)
    (hs : Sample V A.points A.J K σ) (hi : IsInfiniteSubOmega b)
    (hT : T ∈ V) (hc : ∀ t ∈ T, Converges σ b t)
    {z} (hz : z ∈ ZFSet.prod K (ZFSet.prod N N)) (hx : x ∈ states Q C E T) :
    ∃ y ∈ states Q C E T, A.Task K C E N T z x y := by
  obtain ⟨D, hD, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨t, ht, f, hf, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain ⟨p, hp, L, hL, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨hp, hp'⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨L', hL', hLL', hr⟩ := exists_record hT hL t f p
  obtain ⟨D', hD'K, hD'P, hd', hDD'⟩ :
      ∃ D' ∈ K, D' ⊆ Q.P ∧ Q.IsDense D' ∧ (D ⊆ Q.P → Q.IsDense D → D' = D) := by
    by_cases hd : D ⊆ Q.P ∧ Q.IsDense D
    · exact ⟨D, hD, hd.1, hd.2, fun _ _ ↦ rfl⟩
    · exact ⟨Q.P, hP, fun _ h ↦ h, fun p hp ↦ ⟨p, hp, .refl hp⟩,
        fun h₁ h₂ ↦ (hd ⟨h₁, h₂⟩).elim⟩
  obtain ⟨q, hq, hqK, hle, hr'⟩ := A.move hK hP hs hi hT hc hL' hp' (h.sub _ hp)
    hD'K hD'P hd'
  obtain ⟨a, ha, rfl⟩ := h.onto _ hqK
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hD'P hq⟩, hL'⟩, D, hD, t, ht,
    f, hf, rfl, p, hp, L, hL, a, ha, L', hL', rfl, rfl, hLL', hr, hle,
    fun h₁ h₂ ↦ hDD' h₁ h₂ ▸ hq, hr'⟩

end Diagram

end TopologyByExample.Forcing.PointProduct.Single
