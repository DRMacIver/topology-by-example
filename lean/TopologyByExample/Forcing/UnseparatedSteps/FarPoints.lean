/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeFusion

/-!
# Enumerations for a fusion with two light sets

The fusion for the forcing which codes a set uses a light set of the ground model which catches the
sequences of a countable elementary submodel `N`. If we also want to catch sequences which do not
belong to `N`, then we need the union of two such sets. We show that the set of a stage controls all
points which do not belong to `N`, and we give the enumerations for the fusion for each light set
with this property. The points outside `N` are treated only at the times `4 n`.

The enumerations are adapted from `Forcing/RandomGuess/CodeFusion.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N P Y : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The strings in a set of small weight are long. -/
theorem le_length_of_weight {A : Set Str} {i : ℕ} (h : weight A ≤ 2⁻¹ ^ i) {v : Str} (hv : v ∈ A) :
    i ≤ v.length := by
  have h1 := (weight_mono (Set.singleton_subset_iff.mpr hv)).trans h
  rw [weight_singleton, ← ENNReal.inv_pow, ← ENNReal.inv_pow, ENNReal.inv_le_inv] at h1
  have h2 : 2 ^ i ≤ 2 ^ v.length := by exact_mod_cast h1
  exact (Nat.pow_le_pow_iff_right (by norm_num)).mp h2

omit [TransitiveModel V] in
/-- Larger sets catch more sequences. -/
theorem Catches.mono {𝒩 : Set (Set ℕ)} {S S' : Set Str}
    {z : ℕ → ℕ → Bool} {f : ℕ → Prop} (h : Catches V 𝒩 S z f) (hS : S ⊆ S') :
    Catches V 𝒩 S' z f := fun A hA hAV hw k j ↦ by
  obtain ⟨i, hi, h1, h2⟩ := h A hA hAV hw k j
  exact ⟨i, hi, h1.trans hS, h2⟩

/-- The set of a stage controls all points which do not belong to the submodel, if it controls those
of the earlier stages. -/
theorem IsGround.catches_far (h : IsGround V ι r U) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V)
    (hc : ∀ (z : ℕ → ℕ → Bool) (f : ℕ → Prop), (∀ j, f j → ∃ β ∈ δ, β ∉ N ∧ z j = ptX (U β)) →
      Catches V (reals N) (setS (U δ)) z f) {z : ℕ → ℕ → Bool} {f : ℕ → Prop}
    (hz : ∀ j, f j → ∃ β ∈ aleph1In V, β ∉ N ∧ z j = ptX (U β)) :
    Catches V (reals N) (setS (U δ)) z f := by
  intro A hA hAV hw k j
  obtain ⟨n, hn⟩ : ∃ n, ∀ j' < j, f j' → (¬ ∃ β ∈ δ, β ∉ N ∧ z j' = ptX (U β)) →
      ∀ m ≥ n, seg (z j') m ∉ setS (U δ) := by
    clear hA hAV hw
    induction j with
    | zero => exact ⟨0, fun j' hj ↦ absurd hj (Nat.not_lt_zero j')⟩
    | succ j ih =>
      obtain ⟨n, hn⟩ := ih
      by_cases h1 : f j ∧ ¬ ∃ β ∈ δ, β ∉ N ∧ z j = ptX (U β)
      · obtain ⟨hfj, h1⟩ := h1
        obtain ⟨β, hβ, hβN, hzj⟩ := hz j hfj
        obtain ⟨n', hn'⟩ := h.passes_setS hδ hβ fun h2 ↦ h1 ⟨β, h2, hβN, hzj⟩
        refine ⟨max n n', fun j' hj hf h2 m hm ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · exact hn j' hj hf h2 m (le_trans (le_max_left ..) hm)
        · exact hzj ▸ hn' m (le_trans (le_max_right ..) hm)
      · refine ⟨n, fun j' hj hf h2 m hm ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · exact hn j' hj hf h2 m hm
        · exact (h1 ⟨hf, h2⟩).elim
  obtain ⟨i, hi, hS, hf⟩ := hc z (fun j ↦ f j ∧ ∃ β ∈ δ, β ∉ N ∧ z j = ptX (U β)) (fun _ h ↦ h.2) A
    hA hAV hw (max k n) j
  refine ⟨i, le_trans (le_max_left ..) hi, hS, fun j' hj hfj v hv m he ↦ ?_⟩
  by_cases h1 : ∃ β ∈ δ, β ∉ N ∧ z j' = ptX (U β)
  · exact hf j' hj ⟨hfj, h1⟩ v hv m he
  · have h2 := le_length_of_weight (hw i) hv
    subst he
    rw [length_seg] at h2
    exact hn j' hj hfj h1 m (le_trans (le_max_right ..) (hi.trans h2)) (hS hv)

/-- **The enumerations for the fusion** with a light set which catches the sequences of the submodel
and which is passed by all points from the stage `δ` on. The points which do not belong to the
submodel are treated at the times `4 n`, and the other points outside `Y` at the times `4 n + 1`. -/
theorem exists_lists_on (h : IsGround V ι r U) (hVW : V ⊆ W)
    (hm : ArithModel W θ N) (hr : r ∈ N) (hPV : powersetIn V ZFSet.omega ∈ N)
    (hP : P ∈ W) (hY : Y ∈ W) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V)
    {S : Set Str} (hS : Small (reals V) S)
    (hpass : ∀ l ∈ aleph1In V, l ∉ δ → Passes (ptX (U l)) S)
    (hcatch : ∀ (z : ℕ → ℕ → Bool) (f : ℕ → Prop), (∀ j, f j → ∃ β ∈ aleph1In V, β ∉ N ∧
      z j = ptX (U β)) → Catches V (reals N) S z f) {b : Set ℕ} (hb : b ∈ reals W)
    (hbN : ∀ G : Set ℕ, G ∈ reals N ↔ ∃ n, row b n = G) : ∃ z z' f e e',
      Lists V W N P (points V U) (indices V Y) S z z' f e e' b ∧
      (∀ j, e' j → j % 4 = 1 ∧ ∃ l ∈ aleph1In V, l ∈ N ∧ l ∉ Y ∧ z' j = ptX (U l)) ∧
      ∀ j, f j → j % 4 = 0 ∧ ∃ β ∈ aleph1In V, β ∉ N ∧ z j = ptX (U β) := by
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
  obtain ⟨g, hg, -, hgU, -⟩ := h.stage δ hδ
  have hgW : g ∈ reals W := hVW hg
  have hdiv : Primrec fun j : ℕ ↦ j / 4 := Primrec.nat_div.comp .id (.const 4)
  have hmod : Primrec fun j : ℕ ↦ j % 4 := Primrec.nat_mod.comp .id (.const 4)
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
  refine ⟨fun j ↦ ptX (row g (j / 4)), fun j ↦ ptX (row g (j / 4)),
    fun j ↦ j % 4 = 0 ∧ F (natSet (row g (j / 4))), fun j ↦ E (natSet (row g (j / 4))),
    fun j ↦ j % 4 = 1 ∧ E' (natSet (row g (j / 4))), ?_, ?_, ?_⟩
  · have hpoint' : Ar (reals W) fun p : ℕ × ℕ ↦ ptX (row g (p.1 / 4)) p.2 = true :=
      hpoint.comp hAW (f := fun p : ℕ × ℕ ↦ (p.1 / 4, p.2)) (Primrec.pair (hdiv.comp .fst) .snd)
    refine ⟨hb, hbN, ?_, ?_, hpoint', hpoint', ?_, hE.comp hAW hdiv, ?_, ?_, ?_, hS,
      hcatch _ _ ?_, ?_⟩
    · exact (ar_definable (R := fun _ w ↦ w ∈ P) (by zfdef) hb).comp hAW
        (f := fun j : ℕ ↦ (0, j)) (Primrec.pair (.const 0) .id)
    · refine ((ar_definable (R := fun _ w ↦ w ∈ powersetIn V ZFSet.omega) (by zfdef) hb).comp hAW
        (f := fun j : ℕ ↦ (0, j)) (Primrec.pair (.const 0) .id)).of_iff fun c ↦ ?_
      exact (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset _))
    · obtain ⟨Q, hQ, h2⟩ : ∃ Q : ℕ → Prop, Ar (reals W) Q ∧ ∀ j, F (natSet (row g j)) ↔ Q j :=
        ⟨_, hF, fun _ ↦ Iff.rfl⟩
      simp only [h2]
      arith hAW [hQ, hdiv, hmod]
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
    · rintro j ⟨-, β, hβ, h2, hβN⟩
      exact ⟨β, hδ1 hβ, hβN, by simp only [hval (hδ1 hβ) h2]⟩
    · rintro ⟨l, hl⟩
      by_cases hlδ : l ∈ δ
      · obtain ⟨n, hn⟩ := hgU l hlδ
        have h2 : ZFSet.pair l (natSet (row g n)) ∈ r := hn ▸ hpt hl
        by_cases hlN : l ∈ N
        · refine .inr (.inr ⟨4 * n + 1, ?_, fun hlY ↦ ?_, fun hlY ↦ ⟨by omega, ?_⟩⟩) <;>
            simp only [show (4 * n + 1) / 4 = n by omega]
          · simp only [hn, points]
          · exact ⟨l, hlδ, h2, hlN, hlY⟩
          · exact ⟨l, hlδ, h2, hlN, hlY⟩
        · have h3 : 4 * n / 4 = n := by omega
          exact .inr (.inl ⟨4 * n, ⟨by omega, l, hlδ, h3.symm ▸ h2, hlN⟩, by
            simp only [h3, hn, points]⟩)
      · exact .inl (hpass l hl hlδ)
  · rintro j ⟨hj, β, hβ, h2, hβN, hβY⟩
    exact ⟨hj, β, hδ1 hβ, hβN, hβY, by simp only [hval (hδ1 hβ) h2]⟩
  · rintro j ⟨hj, β, hβ, h2, hβN⟩
    exact ⟨hj, β, hδ1 hβ, hβN, by simp only [hval (hδ1 hβ) h2]⟩

end TopologyByExample.Forcing.RandomGuess
