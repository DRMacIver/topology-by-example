/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeNames
public import TopologyByExample.Forcing.RandomGuess.CodeSelect
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand

/-!
# Continuous reading of a set meeting every row

A possible value need not be unique. The set of all values read along the walk belongs to
the elementary submodel and meets every row. Any external real hitting all such sets can
therefore be served by stopping the walk at a single finite node.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open RowHitting

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r θ N Y E D H : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {Q : ForcingPoset W}
  {S : Set Str} {z z' : ℕ → ℕ → Bool} {f e e' : ℕ → Prop} {b : Set ℕ}

/-- A cut reads `i` for row `m` when it lies below a condition putting `i` into the named set. -/
@[expose] def readsRow (Q : ForcingPoset W) (E D : ZFSet.{u}) (F : Set ℕ) (_ m i : ℕ) : Prop :=
  natSet F ∈ Q.P ∧ ZFSet.pair (zfNat m) (zfNat i) ∈ E ∧
    ∃ p ∈ Q.P, natSet F ⊆ p ∧ ZFSet.pair p (zfNat i) ∈ D

/-- A name for a set supplies a table of possible values in the submodel. -/
theorem tabled_readsRow (hm : ArithModel W θ N) (hP : Q.P ∈ N) (hE : E ∈ N) (hD : D ∈ N) :
    TabledIn N (readsRow Q E D) := by
  have hω := hm.omega
  have hne := hm.nonempty
  let g := ZFSet.prod.{u} ZFSet.omega ZFSet.omega
  have hg : g ∈ N := Model.prod_mem hm.model hω hω
  have hA := Model.prod_mem hm.model hg hω
  let A := ZFSet.sep (fun x ↦ ∃ q ∈ Q.P, ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ s ∈ g,
      s = ZFSet.pair n m ∧ ∃ i ∈ ZFSet.omega, ∃ y ∈ ZFSet.prod g ZFSet.omega,
      y = ZFSet.pair s i ∧ x = ZFSet.pair q y ∧ ZFSet.pair m i ∈ E ∧
        ∃ p ∈ Q.P, (∀ a ∈ q, a ∈ p) ∧ ZFSet.pair p i ∈ D)
    (ZFSet.prod Q.P (ZFSet.prod g ZFSet.omega))
  have hAN : A ∈ N := sep_mem_model hm.model (Model.prod_mem hm.model hP hA) (by bdef hne)
  refine ⟨A, hAN, fun F n m i ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨hq, hmi, p, hp, hqp, hpi⟩
    have hs : ZFSet.pair (zfNat n) (zfNat m) ∈ g :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩
    have hy := ZFSet.pair_mem_prod.mpr ⟨hs, zfNat_mem_omega i⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hy⟩, _, hq, _, zfNat_mem_omega n,
      _, zfNat_mem_omega m, _, hs, rfl, _, zfNat_mem_omega i, _, hy, rfl, rfl, hmi,
      p, hp, fun _ ha ↦ hqp ha, hpi⟩
  · intro hx
    obtain ⟨-, q, hq, n', -, m', -, s, -, rfl, i', -, y, -, rfl, h1, hmi, p, hp, hqp, hpi⟩ :=
      ZFSet.mem_sep.mp hx
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    exact ⟨hq, hmi, p, hp, fun a ha ↦ hqp a ha, hpi⟩

/-- The dense set of conditions reading a choice in each row continuously. -/
theorem dense_readsRow (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q)
    (ht : TabledIn N (readsRow Q E D)) (hD : SetTable Q E D)
    {F : Set ℕ} (hF : natSet F ∈ Q.P) : ∃ G ⊆ F, natSet G ∈ Q.P ∧ ReadsC (readsRow Q E D) G 1 := by
  obtain ⟨A, hA, he⟩ := ht
  refine exists_readsC h hc hY Q.P_mem hP ?_ ?_ (hm.model.trans hA) he hF 1
  · rintro F G n m i hF hFG ⟨-, hmi, p, hp, hGp, hpi⟩
    exact ⟨hF, hmi, p, hp, fun _ hx ↦ hGp (natSet_mono hFG hx), hpi⟩
  · intro G hG n m
    obtain ⟨i, hi, hmi, a, ha, haG, hai⟩ := hD _ hG _ (zfNat_mem_omega m)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨G', rfl⟩ := exists_natSet (hP.omega a ha)
    exact ⟨G', subset_of_natSet ((hle _ _).mp haG).2.2, ha, i, ha, hmi, _, ha,
      fun _ h ↦ h, hai⟩

/-- Stop a walk as soon as a cut reads a member of the external hitting set. -/
theorem exists_walk_hit (hm : ArithModel W θ N) (hP : IsCodes V W (points V U) (indices V Y) Q.P)
    (hPN : Q.P ∈ N) (ht : TabledIn N (readsRow Q E D))
    (hit : ∀ A ∈ N, MeetsSet E A → ∃ i ∈ A, i ∈ H)
    {F L : Set ℕ} {u : Seq} (hF : F ∈ reals N) (hL : L ∈ reals N) (hFP : natSet F ∈ Q.P)
    (hu : u ∈ treeOf F) (hw : Within (treeOf F) (strings L) u.length)
    (hr : ReadsC (readsRow Q E D) F 1) :
    ∃ t, IsWalk (treeOf F) (strings L) u t ∧
      ∃ p ∈ Q.P, natSet (cut F t) ⊆ p ∧ ∃ i ∈ H, ZFSet.pair p i ∈ D := by
  have hA := hm.arithClosed
  let A : Set ℕ := {i | ∃ m, WalkVal (readsRow Q E D) F L u 0 m i}
  have hAN : A ∈ reals N := by
    obtain ⟨f, hf, hfr⟩ := exists_repeated_rows hA hF
    obtain ⟨l, hl, hlr⟩ := exists_repeated_rows hA hL
    have hv := ar_walkVal hm hP hPN ht hf hl fun j ↦ hfr j ▸ hFP
    simp only [hfr, hlr] at hv
    obtain ⟨B, hB, hBr⟩ : ∃ B : (ℕ × Seq) × ℕ × ℕ × ℕ → Prop, Ar (reals N) B ∧
        ∀ j s n m i, WalkVal (readsRow Q E D) F L s n m i ↔ B ((j, s), n, m, i) :=
      ⟨_, hv, fun _ _ _ _ _ ↦ Iff.rfl⟩
    have hmem : Ar (reals N) fun i : ℕ ↦ ∃ m, B ((0, u), 0, m, i) := by arith hA [hB]
    exact mem_of_ar (hmem.of_iff fun i ↦ exists_congr fun m ↦ (hBr 0 u 0 m i).symm)
  have hrow : MeetsSet E (natSet A) := by
    refine ⟨natSet_subset _, fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hn⟩ := hr 0 (by decide) m
    obtain ⟨t, h1, h2, h3⟩ := ((hP.mem F).mp hFP).2.2.exists_walk hw hu le_rfl
      (Nat.le_add_right u.length n)
    obtain ⟨i, hi⟩ := hn t h1 (by omega)
    exact ⟨_, zfNat_mem_natSet.mpr (show i ∈ A from ⟨m, hu, t, h2, hi⟩), hi.2.1⟩
  obtain ⟨i, hi, hiH⟩ := hit _ hAN hrow
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset A hi)
  obtain ⟨m, -, t, ht, -, -, p, hp, htp, hpi⟩ := zfNat_mem_natSet.mp hi
  exact ⟨t, ht, p, hp, htp, _, hiH, hpi⟩

end TopologyByExample.Forcing.RandomGuess
