/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Tasks
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Meeting dense sets with names

Interleave requests to meet dense sets with the possible commitments
from all tables in the auxiliary model. Each request is repeated
arbitrarily late and a commitment, once made, is kept forever.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit
open FarRelationRows (fst fst_pair definable_fst)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K T σ b p E C N a : ZFSet.{u}} {v : ZFSet.{u} → ZFSet.{u}}

/-- The properties of the run that are shared by all extensions. -/
structure Descent {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} (A : Diagram Q)
    (N T : ZFSet.{u}) (v : ZFSet.{u} → ZFSet.{u}) (r : ℕ → ZFSet.{u}) : Prop where
  step : ∀ n, Q.Le (v (r (n + 1))) (v (r n))
  commit : ∀ t ∈ T, ∀ f ∈ N, ∀ i, ∃ j > i, (∃ k ∈ ZFSet.omega, ZFSet.pair (r j) k ∈ f) →
    ∃ k ∈ ZFSet.omega, ZFSet.pair (r j) k ∈ f ∧
      Future V ∅ (fun n ↦ apply A.π (v (r n))) j (row t k)

namespace Diagram

variable (A : Diagram Q)

/-- Read the names visited in a run. -/
@[expose] def visited (C f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∃ x ∈ ran f, c = fst x) C

/-- Every run attending to each task arbitrarily late gives the required descent. -/
theorem descend_of_run (hP : Q.P ∈ K) (h : Represents V K C E)
    (he : ∀ c ∈ C, apply E c = v c) (ha : a ∈ N) (hTN : T ⊆ N)
    {f : ZFSet.{u}} (hf : f ∈ V) (s w : ℕ → ZFSet.{u})
    (hran : ∀ x, x ∈ ran f ↔ ∃ n, x = s n)
    (hmem : ∀ n, s n ∈ states Q C E T) (hs0 : s 0 = ZFSet.pair p ∅)
    (hstep : ∀ n, A.Task K C E N T (w n) (s n) (s (n + 1)))
    (hw : ∀ z ∈ ZFSet.prod K (ZFSet.prod N N), ∀ i, ∃ j > i, w j = z) :
    let W := visited C f
    W ∈ V ∧ W ⊆ C ∧ p ∈ W ∧ (∀ x ∈ W, v x ∈ Q.P) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ W, v x ∈ D) ∧
      ∃ r : ℕ → ZFSet.{u}, (∀ x, x ∈ W ↔ ∃ n, x = r n) ∧ Descent A N T v r := by
  choose r hr L _ hrel using fun n ↦ ZFSet.mem_prod.mp (hmem n)
  have hv (n) := he (r n) (ZFSet.mem_sep.mp (hr n)).1
  have hact (n) : ∃ D t g, w n = ZFSet.pair D (ZFSet.pair t g) ∧
      A.Action E T D t g (r n) (L n) (r (n + 1)) (L (n + 1)) := by
    obtain ⟨D, _, t, _, g, _, hz, _, _, _, _, _, _, _, _, h₁, h₂, h'⟩ := hstep n
    rw [hrel] at h₁ h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact ⟨D, t, g, hz, h'⟩
  have hex (D) (hD : D ∈ K) (t) (ht : t ∈ N) (g) (hg : g ∈ N) (i) :
      ∃ j > i, A.Action E T D t g (r j) (L j) (r (j + 1)) (L (j + 1)) := by
    obtain ⟨j, hj, hz⟩ := hw _ (ZFSet.pair_mem_prod.mpr ⟨hD, ZFSet.pair_mem_prod.mpr
      ⟨ht, hg⟩⟩) i
    obtain ⟨D', t', g', hz', h'⟩ := hact j
    obtain ⟨rfl, htg⟩ := ZFSet.pair_inj.mp (hz'.symm.trans hz)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htg
    exact ⟨j, hj, h'⟩
  have hmono {i j : ℕ} (hij : i ≤ j) : L i ⊆ L j := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih =>
      obtain ⟨_, _, _, _, h⟩ := hact j
      exact fun _ hx ↦ h.1 (ih hx)
  let W := visited C f
  have hW : W ∈ V := by
    have hR := ran_mem hf
    exact sep_mem_of_definable (by zfdef [definable_fst]) h.names
  have hm (x) : x ∈ W ↔ ∃ n, x = r n := by
    rw [show W = visited C f from rfl, visited, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, y, hy, rfl⟩
      obtain ⟨n, rfl⟩ := (hran y).mp hy
      exact ⟨n, by rw [hrel, fst_pair]⟩
    · rintro ⟨n, rfl⟩
      exact ⟨(ZFSet.mem_sep.mp (hr n)).1, _, (hran _).mpr ⟨n, rfl⟩, by rw [hrel, fst_pair]⟩
  have hp0 := (ZFSet.pair_inj.mp ((hrel 0).symm.trans hs0)).1
  refine ⟨hW, ZFSet.sep_subset, (hm p).mpr ⟨0, hp0.symm⟩, ?_, ?_, r, hm, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, rfl⟩ := (hm x).mp hx
    exact hv n ▸ (ZFSet.mem_sep.mp (hr n)).2
  · intro D hD hDP hd
    obtain ⟨j, _, h⟩ := hex D hD _ ha _ ha 0
    exact ⟨_, (hm _).mpr ⟨j + 1, rfl⟩, hv (j + 1) ▸ h.2.2.2.1 hDP hd⟩
  · intro n
    obtain ⟨_, _, _, _, h⟩ := hact n
    rw [← hv, ← hv]
    exact h.2.2.1
  · intro t ht g hg i
    obtain ⟨j, hj, h⟩ := hex _ hP t (hTN ht) g hg i
    refine ⟨j, hj, fun h' ↦ ?_⟩
    obtain ⟨k, hk, hg, hL⟩ := h.2.1 ht h'
    refine ⟨k, hk, hg, fun n hn ↦ ?_⟩
    obtain ⟨_, _, _, _, h⟩ := hact n
    change Within V ∅ (row t k) (apply A.π (v (r n))) (apply A.π (v (r (n + 1))))
    rw [← hv, ← hv]
    exact h.2.2.2.2 t ht k hk (hmono (Nat.succ_le_succ hn) hL)

theorem descend (hK : Model V θ K) (hP : Q.P ∈ K) (h : Represents V K C E)
    (he : ∀ c ∈ C, apply E c = v c) (hN : N ∈ V) (hn : IsCountableIn V N) (ha : a ∈ N)
    (hs : Sample V A.points A.J K σ) (hi : IsInfiniteSubOmega b)
    (hT : T ∈ V) (hTN : T ⊆ N) (hc : ∀ t ∈ T, Converges σ b t)
    (hp : p ∈ C) (hpQ : v p ∈ Q.P) :
    ∃ W ∈ V, W ⊆ C ∧ p ∈ W ∧ (∀ x ∈ W, v x ∈ Q.P) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ W, v x ∈ D) ∧
      ∃ r : ℕ → ZFSet.{u}, (∀ x, x ∈ W ↔ ∃ n, x = r n) ∧ Descent A N T v r := by
  have h0 : ZFSet.pair p ∅ ∈ states Q C E T :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hp, (he _ hp).symm ▸ hpQ⟩,
      empty_mem_finSubsetsIn (prod_mem hT omega_mem)⟩
  have ht := prod_mem hN hN
  obtain ⟨f, hf, -, s, w, hran, hmem, hs0, hstep, hw⟩ := TreePoset.exists_run
    (states_mem h hT) h0 (prod_mem hK.elem.1 ht)
    (isCountableIn_prod hK.elem.1 ht hK.elem.2.1 (isCountableIn_prod hN hN hn hn))
    (ZFSet.pair_mem_prod.mpr ⟨hP, ZFSet.pair_mem_prod.mpr ⟨ha, ha⟩⟩)
    (A.definable_task h hK.elem.1 hN hT) fun _ hz _ hx ↦ A.next_task hK hP h hs hi hT hc hz hx
  exact ⟨_, A.descend_of_run hP h he ha hTN hf s w hran hmem hs0 hstep hw⟩

end Diagram

end TopologyByExample.Forcing.PointProduct.Single
