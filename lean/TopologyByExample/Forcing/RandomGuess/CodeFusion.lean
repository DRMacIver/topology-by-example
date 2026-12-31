/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeCatch
public import TopologyByExample.Forcing.RandomGuess.CodeGeneric
public import TopologyByExample.Forcing.RandomGuess.CodePoset

/-!
# Fusion for the forcing which codes a set

In a model with the catching property, all countable elementary submodels which contain a few
parameters have generic conditions for the forcing which codes a set of countable ordinals of the
ground model. This holds for each sequence of requirements which are met densely often.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N P Y : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The countable ordinals of the ground model with index in `Y`. -/
abbrev indices (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :
    Set {l // l ∈ aleph1In V} := {l | l.val ∈ Y}

/-- The values of the point of a stage. -/
theorem ptX_iff {S : Set ℕ} {i : ℕ} : ptX S i = true ↔ Nat.pair 2 i ∈ S := by
  simp only [ptX, pt, row, Set.mem_ofPred_eq]
  classical exact decide_eq_true_iff

/-- The stages with indices in the submodel belong to the submodel. -/
theorem IsGround.stage_mem (h : IsGround V ι r U) (hm : ArithModel W θ N) (hr : r ∈ N)
    (hPV : powersetIn V ZFSet.omega ∈ N) {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) (hβN : β ∈ N) :
    U β ∈ reals N := by
  have hne := hm.nonempty
  have hf := isFunction_of_isFunc h.func
  have hpt := pair_apply_mem hf (a := β) (by rwa [dom_eq_of_isFunc h.func])
  rw [(h.real β hβ).2] at hpt
  obtain ⟨w, hw, h3⟩ := hm.model.pick (A := ZFSet.sep (fun w ↦ ZFSet.pair β w ∈ r)
    (powersetIn V ZFSet.omega)) (sep_mem_model hm.model hPV (by bdef hne))
      ⟨_, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.func.1 hpt)).2, hpt⟩⟩
  obtain rfl := hf.2 _ _ _ (ZFSet.mem_sep.mp h3).2 hpt
  exact hw

/-- **The enumerations for the fusion at a stage** whose set of strings catches the sequences of the
submodel. The points outside `Y` are treated at odd times. -/
theorem exists_lists_at (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hm : ArithModel W θ N) (hr : r ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hP : P ∈ W) (hY : Y ∈ W) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V)
    (hcatch : ∀ (z : ℕ → ℕ → Bool) (f : ℕ → Prop), (∀ j, f j → ∃ β ∈ δ, β ∉ N ∧
      z j = ptX (U β)) → Catches V (reals N) (setS (U δ)) z f) : ∃ z z' f e e' b,
      Lists V W N P (points V U) (indices V Y) (setS (U δ)) z z' f e e' b ∧
      (∀ j, e' j → j % 2 = 1 ∧ ∃ l ∈ aleph1In V, l ∈ N ∧ l ∉ Y ∧ z' j = ptX (U l)) ∧
      ∀ j, f j → ∃ β ∈ δ, β ∉ N := by
  have hAN := hm.arithClosed
  have hAW := arithClosed_reals (V := W)
  have hω := omega_mem (M := W)
  have hNW : N ∈ W := hm.model.elem.1
  have hrW := hm.model.trans hr
  have hPVW := hm.model.trans hPV
  have hne := hm.nonempty
  have ho := isOrdinal_aleph1In (M := V)
  have hf := isFunction_of_isFunc h.func
  have hpt {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) : ZFSet.pair β (natSet (U β)) ∈ r := by
    have := pair_apply_mem hf (a := β) (by rwa [dom_eq_of_isFunc h.func])
    rwa [(h.real β hβ).2] at this
  have hδW : δ ∈ W := trans (hVW (aleph1In_mem (M := V))) hδ
  obtain ⟨b, hb, hbN⟩ := exists_rows_eq (W := W) (X := ZFSet.sep (fun w ↦ w ⊆ ZFSet.omega) N)
    (sep_mem_of_definable (by zfdef) hNW) (fun w hw ↦ (ZFSet.mem_sep.mp hw).2)
    (isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hNW) hNW ZFSet.sep_subset
      hm.model.elem.2.1) ⟨_, ZFSet.mem_sep.mpr ⟨hm.omega, fun _ h ↦ h⟩⟩
  obtain ⟨g, hg, -, hgU, -⟩ := h.stage δ hδ
  have hgW : g ∈ reals W := hVW hg
  have hdiv : Primrec fun j : ℕ ↦ j / 2 := Primrec.nat_div2.of_eq fun n ↦ Nat.div2_val n
  have hmod : Primrec fun j : ℕ ↦ j % 2 := Primrec.nat_mod.comp .id (.const 2)
  -- the points, given by the rows of `g`
  have hpoint : Ar (reals W) fun p : ℕ × ℕ ↦ ptX (row g p.1) p.2 = true := by
    have h2 := ar_mem hgW
    have : Ar (reals W) fun p : ℕ × ℕ ↦ Nat.pair p.1 (Nat.pair 2 p.2) ∈ g := by
      arith hAW [h2, Primrec₂.natPair]
    exact this.of_iff fun p ↦ (ptX_iff (S := row g p.1)).symm
  have hset {D : ZFSet.{u} → Prop} (hD : Definable1 W D) :
      Ar (reals W) fun j : ℕ ↦ D (natSet (row g j)) :=
    (ar_definable (R := fun _ w ↦ D w) (by zfdef [hD]) hgW).comp hAW (f := fun j : ℕ ↦ (0, j))
      (Primrec.pair (.const 0) .id)
  have hval {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) {j : ℕ} :
      ZFSet.pair β (natSet (row g j)) ∈ r → row g j = U β :=
    fun h2 ↦ natSet_injective (hf.2 _ _ _ h2 (hpt hβ))
  let F (w : ZFSet.{u}) : Prop := ∃ β ∈ δ, ZFSet.pair β w ∈ r ∧ β ∉ N
  let E (w : ZFSet.{u}) : Prop := ∃ β ∈ δ, ZFSet.pair β w ∈ r ∧ β ∈ N ∧ β ∈ Y
  let E' (w : ZFSet.{u}) : Prop := ∃ β ∈ δ, ZFSet.pair β w ∈ r ∧ β ∈ N ∧ β ∉ Y
  have hF := hset (D := F) (by unfold F; zfdef)
  have hE := hset (D := E) (by unfold E; zfdef)
  have hE' := hset (D := E') (by unfold E'; zfdef)
  have hδ1 {β : ZFSet.{u}} (hβ : β ∈ δ) : β ∈ aleph1In V := ho.isTransitive.mem_trans hβ hδ
  refine ⟨fun j ↦ ptX (row g j), fun j ↦ ptX (row g (j / 2)),
    fun j ↦ F (natSet (row g j)), fun j ↦ E (natSet (row g (j / 2))),
    fun j ↦ j % 2 = 1 ∧ E' (natSet (row g (j / 2))), b, ?_, ?_,
    fun j ⟨β, hβ, _, hβN⟩ ↦ ⟨β, hβ, hβN⟩⟩
  · refine ⟨hb, fun G ↦ ?_, ?_, ?_, hpoint,
      hpoint.comp hAW (f := fun p : ℕ × ℕ ↦ (p.1 / 2, p.2)) (Primrec.pair (hdiv.comp .fst) .snd),
      hF, hE.comp hAW hdiv, ?_, ?_, ?_, ⟨h.ar_setS hδ, h.small hδ⟩, hcatch _ _ ?_, ?_⟩
    · rw [← hbN, ZFSet.mem_sep, and_iff_left (natSet_subset _)]
      rfl
    · exact (ar_definable (R := fun _ w ↦ w ∈ P) (by zfdef) hb).comp hAW
        (f := fun j : ℕ ↦ (0, j)) (Primrec.pair (.const 0) .id)
    · refine ((ar_definable (R := fun _ w ↦ w ∈ powersetIn V ZFSet.omega) (by zfdef) hb).comp hAW
        (f := fun j : ℕ ↦ (0, j)) (Primrec.pair (.const 0) .id)).of_iff fun c ↦ ?_
      exact (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset _))
    · obtain ⟨Q, hQ, h2⟩ : ∃ Q : ℕ → Prop, Ar (reals W) Q ∧ ∀ j, E' (natSet (row g j)) ↔ Q j :=
        ⟨_, hE', fun _ ↦ Iff.rfl⟩
      simp only [h2]
      arith hAW [hQ, hdiv, hmod]
    · rintro j ⟨β, hβ, h2, hβN, -⟩
      simp only [hval (hδ1 hβ) h2]
      have h3 : Ar (reals N) fun n : ℕ ↦ n ∈ U β := by
        have := h.stage_mem hm hr hPV (hδ1 hβ) hβN
        simpa [Ar] using this
      have : Ar (reals N) fun i : ℕ ↦ Nat.pair 2 i ∈ U β := by arith hAN [h3, Primrec₂.natPair]
      exact this.of_iff fun i ↦ ptX_iff.symm
    · rintro j ⟨β, hβ, h2, -, hβY⟩
      exact ⟨⟨β, hδ1 hβ⟩, hβY, by simp only [points, hval (hδ1 hβ) h2]⟩
    · rintro j ⟨β, hβ, h2, hβN⟩
      exact ⟨β, hβ, hβN, by simp only [hval (hδ1 hβ) h2]⟩
    · rintro ⟨l, hl⟩
      by_cases hlδ : l ∈ δ
      · obtain ⟨n, hn⟩ := hgU l hlδ
        have h2 : ZFSet.pair l (natSet (row g n)) ∈ r := hn ▸ hpt hl
        by_cases hlN : l ∈ N
        · refine .inr (.inr ⟨2 * n + 1, ?_, fun hlY ↦ ?_, fun hlY ↦ ⟨by omega, ?_⟩⟩) <;>
            simp only [show (2 * n + 1) / 2 = n by omega]
          · simp only [hn, points]
          · exact ⟨l, hlδ, h2, hlN, hlY⟩
          · exact ⟨l, hlδ, h2, hlN, hlY⟩
        · exact .inr (.inl ⟨n, ⟨l, hlδ, h2, hlN⟩, by simp only [hn, points]⟩)
      · exact .inl (h.passes_setS hδ hl hlδ)
  · rintro j ⟨hj, β, hβ, h2, hβN, hβY⟩
    exact ⟨hj, β, hδ1 hβ, hβN, hβY, by simp only [hval (hδ1 hβ) h2]⟩

/-- **The enumerations for the fusion.** The points outside `Y` are treated at odd times. -/
theorem exists_lists (h : IsGround V ι r U) (hVW : V ⊆ W) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hP : P ∈ W) (hY : Y ∈ W) : ∃ S z z' f e e' b,
      Lists V W N P (points V U) (indices V Y) S z z' f e e' b ∧
      ∀ j, e' j → j % 2 = 1 ∧ ∃ l ∈ aleph1In V, l ∈ N ∧ l ∉ Y ∧ z' j = ptX (U l) := by
  obtain ⟨δ, hδ, hcatch⟩ := exists_catches h hVW hc hm hr h1 hPV
  obtain ⟨z, z', f, e, e', b, hL, he', -⟩ := exists_lists_at h hVW hm hr hPV hP hY hδ hcatch
  exact ⟨_, z, z', f, e, e', b, hL, he'⟩

/-- Avoiding the point of a stage is arithmetical. -/
theorem par_avoid : PAr.{u} fun G F (_ : ℕ) ↦
    ∃ m : ℕ, treeOf F ⊆ avoid (treeOf F) (ptX G) m := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, PAr.{u} Q ∧
      ∀ G F s, Pre (row G 2) s ↔ Q G F s := by
    refine ⟨_, ?_, fun _ _ _ ↦ Iff.rfl⟩
    refine PAr.of_iff (R := fun G _ (c : Str) ↦ ∀ i : ℕ, i < c.length →
      (c[i]? = some true ↔ Nat.pair 2 i ∈ G)) ?_ fun G F c ↦ Iff.rfl
    parith [Primrec₂.natPair]
  refine PAr.of_iff (R := fun G F (_ : ℕ) ↦ ∃ m : ℕ, ∀ t : Seq, encode t ∈ F → ∀ i : ℕ, m ≤ i →
    ∀ v : Str, Q G F v ∧ v.length = len i → ¬ t[i]? = some v) ?_ fun G F _ ↦ ?_
  · parith [hQ, primrec_len]
  · simp only [← h G F, ← lab_iff, forall_eq]
    exact exists_congr fun m ↦ forall₂_congr fun t ht ↦ (and_iff_right ht).symm

/-- Each condition has a stronger condition which avoids a given point outside `Y`. -/
theorem exists_avoiding (h : IsGround V ι r U) (hP : IsCodes V W (points V U) (indices V Y) P)
    {F : Set ℕ} (hF : natSet F ∈ P) {l : ZFSet.{u}} (hl : l ∈ aleph1In V) (hlY : l ∉ Y) :
    ∃ F' ⊆ F, natSet F' ∈ P ∧ ∃ m, treeOf F' ⊆ avoid (treeOf F') (ptX (U l)) m := by
  have hAW := arithClosed_reals (V := W)
  have hAV := arithClosed_reals (V := V)
  obtain ⟨hFW, -, hFc⟩ := (hP.mem F).mp hF
  obtain ⟨n, hn⟩ := hFc.exists_avoid hAV hP.point (IsGround.points_injective h) (l := ⟨l, hl⟩) hlY
  let F' : Set ℕ := {m | ∃ s ∈ avoid (treeOf F) (ptX (U l)) n, encode s = m}
  have hF't : treeOf F' = avoid (treeOf F) (ptX (U l)) n := by
    ext s
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩
  refine ⟨F', ?_, (hP.mem F').mpr ⟨?_, fun m ⟨s, _, hs⟩ ↦ ⟨s, hs⟩, hF't ▸ hn n le_rfl⟩, n,
    fun s hs ↦ ⟨hs, (hF't ▸ hs).2⟩⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact hs.1
  have h2 := ar_mem hFW
  have h3 : Ar (reals W) fun p : (ℕ × ℕ) × Str ↦ p.2 = lab (ptX (U l)) p.1.2 :=
    ar_lab hAW (z := fun _ : ℕ ↦ ptX (U l)) ((ar_mono hP.sub (hP.point ⟨l, hl⟩)).comp hAW
      (f := fun p : ℕ × ℕ ↦ p.2) .snd)
  obtain ⟨Q, hQ, hQl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
    v = lab (ptX (U l)) m ↔ Q ((j, m), v) := ⟨_, h3, fun _ _ _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun m : ℕ ↦ ∃ s : Seq, (encode s ∈ F ∧ ∀ i : ℕ, n ≤ i → ∀ v : Str,
      Q ((0, i), v) → ¬ s[i]? = some v) ∧ encode s = m := by arith hAW [h2, hQ]
  simp only [← hQl, forall_eq] at this
  exact mem_of_ar this

/-- Interleave the given fusion steps with the avoidance of points in the submodel.
The steps can use parameters outside the submodel. -/
theorem exists_fusion_of_steps (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hPN : P ∈ N)
    {R : ℕ → Set ℕ → Prop}
    (hRb : ∀ b ∈ reals W, Ar (reals W) fun p : ℕ × ℕ ↦ R p.1 (row b p.2))
    (hstep : ∀ {S z z' f e e' b}, Lists V W N P (points V U) (indices V Y) S z z' f e e' b →
      ∀ j k s, CodeCarries V P S z f b k s →
        ∃ c a u, StepTo V P S z z' f e b k s c a u ∧ R j (row b c))
    {G₀ : Set ℕ} (hG₀ : G₀ ∈ reals N) (hGP : natSet G₀ ∈ P) :
    ∃ G ∈ reals W, natSet G ∈ P ∧ G ⊆ G₀ ∧ ∀ k, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ P ∧ R k F ∧ restrict (treeOf G) t ⊆ treeOf F := by
  have hAW := arithClosed_reals (V := W)
  have hAV := arithClosed_reals (V := V)
  have hne := hm.nonempty
  obtain ⟨S, z, z', f, e, e', b, hL, he'⟩ :=
    exists_lists h hP.sub hc hm hr h1 hPV (hm.model.trans hPN) hY
  let R' (k : ℕ) (F : Set ℕ) : Prop := (k % 2 = 0 → R (k / 2) F) ∧
    (e' k → ∃ m, treeOf F ⊆ avoid (treeOf F) (z' k) m)
  have hdiv : Primrec fun j : ℕ ↦ j / 2 := Primrec.nat_div2.of_eq fun n ↦ Nat.div2_val n
  have hmod : Primrec fun j : ℕ ↦ j % 2 := Primrec.nat_mod.comp .id (.const 2)
  have hRb' : Ar (reals W) fun p : ℕ × ℕ ↦ R' p.1 (row b p.2) := by
    have h2 := hRb b hL.mem
    have h3 := ar_treeOf hAW hL.mem
    have h4 := ar_lab hAW hL.near
    have h5 := hL.ar_e'
    obtain ⟨T, hT, hTt⟩ : ∃ Q : ℕ × Seq → Prop, Ar (reals W) Q ∧ ∀ i s,
      s ∈ treeOf (row b i) ↔ Q (i, s) := ⟨_, h3, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨B, hB, hBl⟩ : ∃ Q : (ℕ × ℕ) × Str → Prop, Ar (reals W) Q ∧ ∀ j m v,
      v = lab (z' j) m ↔ Q ((j, m), v) := ⟨_, h4, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨D, hD, hDK⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ k c,
      R k (row b c) ↔ Q (k, c) := ⟨_, h2, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals W) fun p : ℕ × ℕ ↦ (p.1 % 2 = 0 → D (p.1 / 2, p.2)) ∧
        (e' p.1 → ∃ m : ℕ, ∀ t : Seq, T (p.2, t) → ∀ (i : ℕ) (v : Str), m ≤ i →
          t[i]? = some v → ¬ B ((p.1, i), v)) := by arith hAW [hD, hT, hB, h5, hdiv, hmod]
    refine this.of_iff fun ⟨k, c⟩ ↦ and_congr (imp_congr_right fun _ ↦ (hDK _ _).symm)
      (imp_congr_right fun _ ↦ exists_congr fun m ↦ ?_)
    simp only [← hTt, ← hBl]
    refine forall₂_congr fun t ht ↦ ⟨fun h6 ↦ ⟨ht, fun i hi h7 ↦ h6 i _ hi h7 rfl⟩, ?_⟩
    rintro ⟨-, h6⟩ i v hi hv rfl
    exact h6 i hi hv
  have hR' (k : ℕ) (s : CodeState)
      (hs : CodeCarries V P S z f b k s) :
      ∃ c a u, StepTo V P S z z' f e b k s c a u ∧ R' k (row b c) := by
    by_cases hk : k % 2 = 0
    · have hk' : ¬ e' k := fun h2 ↦ by
        have := (he' k h2).1
        omega
      obtain ⟨c, a, u, hcu, hr⟩ := hstep hL (k / 2) k s hs
      exact ⟨c, a, u, hcu, fun _ ↦ hr, fun h ↦ (hk' h).elim⟩
    · by_cases hk' : e' k
      · obtain ⟨-, l, hl, hlN, hlY, hz⟩ := he' k hk'
        obtain ⟨K, hK, hKa⟩ := par_avoid.bdef hm (h.stage_mem hm hr hPV hl hlN)
        obtain ⟨i, -, c, a, u, h2, hcu⟩ := hs.exists_step hm hP hPN hPV hL hK (fun i t ht ↦ by
          obtain ⟨F, hF, hFt⟩ := hP.exists_restrict hs.mem ht
          obtain ⟨F', hFF, hFP, m, hm'⟩ := exists_avoiding h hP hF hl hlY
          exact ⟨F', hFP, fun s hs ↦ hFt ▸ hFF hs, (hKa i F').mpr ⟨m, hm'⟩⟩) 0
        refine ⟨c, a, u, hcu, fun h ↦ (hk h).elim, fun _ ↦ ?_⟩
        rw [hz]
        exact (hKa i _).mp h2
      · obtain ⟨c, a, u, hcu, -⟩ := hs.exists_stepTo hm hP hPN hPV hL (K := fun p ↦ p = p)
          (by bdef hne) fun p hp ↦ ⟨p, hp, fun _ h ↦ h, rfl⟩
        exact ⟨c, a, u, hcu, fun h ↦ (hk h).elim, fun h ↦ (hk' h).elim⟩
  obtain ⟨G, hG, hGP', hGG, hGk⟩ := hL.exists_generic_of_steps hm hP hPN hPV (R := R') hR' hRb'
    (fun j hj F hF h ↦ h.2 hj) hG₀ hGP
  refine ⟨G, hG, hGP', hGG, fun k ↦ (hGk (2 * k)).imp fun m h2 t ht hl ↦ ?_⟩
  obtain ⟨F, hF, hFP, h3, h4⟩ := h2 t ht hl
  refine ⟨F, hF, hFP, ?_, h4⟩
  simpa using h3.1 (by omega)

/-- **Fusion.** Let `R k` be requirements such that below all nodes of each condition in the
submodel there are conditions with a stronger property which is definable in the submodel. Then
there are conditions whose restrictions to long nodes are contained in conditions in the submodel
which meet the requirements. -/
theorem exists_fusion (h : IsGround V ι r U) (hc : Catching V W U)
    (hm : ArithModel W θ N) (hr : r ∈ N) (h1 : aleph1In V ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hY : Y ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hPN : P ∈ N)
    {R : ℕ → Set ℕ → Prop}
    (hRb : ∀ b ∈ reals W, Ar (reals W) fun p : ℕ × ℕ ↦ R p.1 (row b p.2))
    (hR : ∀ k, ∀ G ∈ reals N, natSet G ∈ P → ∃ K : ZFSet.{u} → ZFSet.{u} → Prop,
      BDef N (fun ρ ↦ K (ρ 0) (ρ 1)) ∧ (∀ i : ℕ, ∀ t ∈ treeOf G, ∃ F, natSet F ∈ P ∧
        treeOf F ⊆ restrict (treeOf G) t ∧ K (zfNat i) (natSet F)) ∧
      ∀ i ≥ k, ∀ F, natSet F ∈ P → K (zfNat i) (natSet F) → R k F)
    {G₀ : Set ℕ} (hG₀ : G₀ ∈ reals N) (hGP : natSet G₀ ∈ P) :
    ∃ G ∈ reals W, natSet G ∈ P ∧ G ⊆ G₀ ∧ ∀ k, ∃ m, ∀ t ∈ treeOf G, m ≤ t.length →
      ∃ F ∈ reals N, natSet F ∈ P ∧ R k F ∧ restrict (treeOf G) t ⊆ treeOf F := by
  refine exists_fusion_of_steps h hc hm hr h1 hPV hY hP hPN hRb ?_ hG₀ hGP
  intro S z z' f e e' b hL j k s hs
  obtain ⟨K, hK, hKd, hKR⟩ := hR j _ ((hL.rows _).mpr ⟨_, rfl⟩) hs.mem
  obtain ⟨i, hi, c, a, u, h1, hcu⟩ := hs.exists_step hm hP hPN hPV hL hK hKd j
  exact ⟨c, a, u, hcu, hKR i hi _ hcu.carries.mem h1⟩

end TopologyByExample.Forcing.RandomGuess
