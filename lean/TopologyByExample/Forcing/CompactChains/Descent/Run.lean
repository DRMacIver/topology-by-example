/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Definable
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Running the descent

The sequence of names belongs to the extension where we construct
it. Each dense set of the submodel is met, and each table is used
arbitrarily late for any given earlier condition and promise name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Presentation

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PointProduct.Single (Represents)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K X E N J p z : ZFSet.{u}}
variable (U : Presentation Q)

/-- Respect a table on the tail after stage `j`, whenever the table
offers a valid response at that stage. -/
def Respects (K X N : ZFSet.{u}) (v : ZFSet.{u} → ZFSet.{u}) (r : ℕ → ZFSet.{u})
    (T : ZFSet.{u}) (i : ℕ) (a : ZFSet.{u}) (j : ℕ) (A : ZFSet.{u}) : Prop :=
  (∃ B ∈ N, ∃ s ∈ labels V K, U.Response K X v T (r i) a (r j) A B s) →
    ∃ B ∈ N, ∃ s ∈ labels V K, U.Response K X v T (r i) a (r j) A B s ∧
      ∀ m ≥ j, ∀ y ∈ U.support v (r m), y ∉ U.support v (r j) → Cell V U.R U.k U.I K B s y

/-- The properties shared by the descents on all sides. -/
structure Descent (K X N J : ZFSet.{u}) (v : ZFSet.{u} → ZFSet.{u}) (r : ℕ → ZFSet.{u}) : Prop where
  mem : ∀ n, r n ∈ X
  good : ∀ n, v (r n) ∈ Q.P
  step : ∀ n, Q.Le (v (r (n + 1))) (v (r n))
  commit : ∀ T ∈ J, ∀ i, ∀ a ∈ X, ∃ j > i, ∃ A ∈ N, U.available K A ∧
    U.Respects K X N v r T i a j A

/-- The descent meeting all dense sets in the model. -/
theorem descend (hK : Model V θ K) (hP : Q.P ∈ K) (h : Represents V K X E)
    (hc : IsCountableIn V X) (hN : N ∈ V) (hδ : Model.height V K ∈ N)
    (hJ : J ∈ V) (hj : IsCountableIn V J) (hz : z ∈ J) (hp : p ∈ X) (hpQ : apply E p ∈ Q.P) :
    ∃ W ∈ V, W ⊆ X ∧ p ∈ W ∧ (∀ x ∈ W, apply E x ∈ Q.P) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ W, apply E x ∈ D) ∧
      ∃ r : ℕ → ZFSet.{u}, (∀ x, x ∈ W ↔ ∃ n, x = r n) ∧ U.Descent K X N J (apply E) r := by
  have hpar := U.params hK hP
  obtain ⟨u, hu⟩ := hpar.one
  have h0 : ZFSet.pair p (ZFSet.pair (Model.height V K) u) ∈ U.states K X E N :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hp, hpQ⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hδ, fun _ h ↦ h, hpar.usable U.S⟩, hu⟩⟩
  have hxx := prod_mem h.names h.names
  have hxxc := isCountableIn_prod h.names h.names hc hc
  have hzV := prod_mem hJ hxx
  obtain ⟨f, hf, -, s, w, hran, hmem, hs0, hstep, hw⟩ := TreePoset.exists_run
    (U.states_mem h hK.elem.1 hN) h0 (prod_mem hK.elem.1 hzV)
    (isCountableIn_prod hK.elem.1 hzV hK.elem.2.1 (isCountableIn_prod hJ hxx hj hxxc))
    (ZFSet.pair_mem_prod.mpr ⟨hP, ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩⟩⟩)
    (U.definable_task h hK.elem.1 hN hJ) fun _ hz _ hx ↦ U.next hK hP h hz hx
  choose r hr L hL h₁ using fun n ↦ ZFSet.mem_prod.mp (hmem n)
  choose A hA t ht h₂ using fun n ↦ ZFSet.mem_prod.mp (hL n)
  have hrX (n) := (ZFSet.mem_sep.mp (hr n)).1
  have hA' (n) := ZFSet.mem_sep.mp (hA n)
  have hact (n) : ∃ D T i a, w n = ZFSet.pair D (ZFSet.pair T (ZFSet.pair i a)) ∧
      U.Action K X E N D T i a (r n) (A n) (t n) (r (n + 1)) (A (n + 1)) (t (n + 1)) := by
    obtain ⟨D, _, T, _, i, _, a, _, hz, _, _, _, _, _, _, _, _, _, _, _, _, hx, hy, h'⟩ := hstep n
    rw [h₁, h₂] at hx hy
    obtain ⟨rfl, h₃⟩ := ZFSet.pair_inj.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
    obtain ⟨rfl, h₄⟩ := ZFSet.pair_inj.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₄
    exact ⟨D, T, i, a, hz, h'⟩
  have hex (D) (hD : D ∈ K) (T) (hT : T ∈ J) (i) (hi : i ∈ X) (a) (ha : a ∈ X) (n) :
      ∃ j > n, U.Action K X E N D T i a (r j) (A j) (t j)
        (r (j + 1)) (A (j + 1)) (t (j + 1)) := by
    obtain ⟨j, hj, he⟩ := hw _ (ZFSet.pair_mem_prod.mpr ⟨hD, ZFSet.pair_mem_prod.mpr
      ⟨hT, ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩⟩⟩) n
    obtain ⟨D', T', i', a', he', h'⟩ := hact j
    obtain ⟨rfl, e⟩ := ZFSet.pair_inj.mp (he'.symm.trans he)
    obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact ⟨j, hj, h'⟩
  have hmono {i j : ℕ} (hij : i ≤ j) : A j ⊆ A i ∧ IndexLe (t i) (t j) := by
    induction j, hij using Nat.le_induction with
    | base => exact ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩
    | succ j _ ih =>
      obtain ⟨_, _, _, _, _, h⟩ := hact j
      exact ⟨fun _ hx ↦ ih.1 (h.1 hx), ih.2.trans h.2.1⟩
  let W := ZFSet.sep (fun c ↦ ∃ x ∈ ran f, c = fst x) X
  have hW : W ∈ V := by
    have hR := ran_mem hf
    exact sep_mem_of_definable (by zfdef [definable_fst]) h.names
  have hm (x) : x ∈ W ↔ ∃ n, x = r n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, y, hy, rfl⟩
      obtain ⟨n, rfl⟩ := (hran y).mp hy
      exact ⟨n, by rw [h₁, fst_pair]⟩
    · rintro ⟨n, rfl⟩
      exact ⟨hrX n, _, (hran _).mpr ⟨n, rfl⟩, by rw [h₁, fst_pair]⟩
  have hp0 := (ZFSet.pair_inj.mp ((h₁ 0).symm.trans hs0)).1
  have hmQ (n) := (ZFSet.mem_sep.mp (hr n)).2
  refine ⟨W, hW, ZFSet.sep_subset, (hm p).mpr ⟨0, hp0.symm⟩, ?_, ?_, r, hm,
    hrX, hmQ, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, rfl⟩ := (hm x).mp hx
    exact hmQ n
  · intro D hD hDP hd
    obtain ⟨j, _, h⟩ := hex D hD z hz p hp p hp 0
    exact ⟨_, (hm _).mpr ⟨j + 1, rfl⟩, h.2.2.2.2.1 hDP hd⟩
  · intro n
    obtain ⟨_, _, _, _, _, h⟩ := hact n
    exact h.2.2.2.1
  · intro T hT i a ha
    obtain ⟨j, hj, h⟩ := hex _ hP T hT _ (hrX i) a ha i
    refine ⟨j, hj, A j, (hA' j).1, (hA' j).2, fun h' ↦ ?_⟩
    obtain ⟨v, hv, hres, hv'⟩ := h.2.2.1 h'
    refine ⟨A (j + 1), (hA' _).1, v, hv, hres, fun m hjm ↦ ?_⟩
    induction m, hjm using Nat.le_induction with
    | base => exact fun _ h hn ↦ (hn h).elim
    | succ m hjm ih =>
      obtain ⟨_, _, _, _, _, hm⟩ := hact m
      intro y hy hn
      by_cases hprev : y ∈ U.support (apply E) (r m)
      · exact ih y hprev hn
      · have hmt := hmono (Nat.succ_le_succ hjm)
        exact (hm.2.2.2.2.2 y hy hprev).mono hmt.1 (hv'.trans hmt.2)

end TopologyByExample.Forcing.CompactPoints.Cells.Presentation
