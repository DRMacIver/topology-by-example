/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Chain
public import TopologyByExample.Forcing.NoNewReals.Engine
public import TopologyByExample.Wip.EightModels.Mixed.Avoid

/-!
# Descending sequences of conditions with a lower bound

A poset `Q` is thin if for every countable elementary submodel `K` there is a countable set of
generic filters over `K` such that every condition of `Q` has an extension whose trace on `K` is
one of them. For the patterns this holds since there are only countably many patterns on a given
countable set.

We construct descending sequences of conditions of the poset of targets with a lower bound at a
given height `δ`. The sequence keeps a growing finite set of branches of length `δ` free. For each
promise `Z` which it contains and each filter `h`, over a submodel containing `δ`, some element of
which is active for `Z`, it chooses infinitely often a new set of nodes of height `δ` which an
element of `h` puts into `Z`, and keeps this set free. The run of tasks is stated for arbitrary
countable sets of filters and tasks, so that it can serve several larger submodels at once.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {A B C E G K N R U W X Y Z F a b c d e h p q r s t u v w x y δ θ 𝒴 𝓗 : ZFSet.{u}}

/-- One step of the construction, for the task `w`. -/
private def Step (A W 𝒴 : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → Prop) (w x y : ZFSet.{u}) : Prop :=
  (∃ p B, x = ZFSet.pair p B ∧ ∃ q C, y = ZFSet.pair q C ∧ CondLe q p ∧ B ⊆ C ∧
    (w ∈ 𝒴 → ∃ Z Y, w = ZFSet.pair Z Y ∧ ∃ a F, p = ZFSet.pair a F ∧
      (Z ∈ F → ∃ s ∈ Y, s ⊆ C ∧ ∀ c ∈ s, c ∉ B))) ∧
    (w ∈ W → ∃ q ∈ A, (∃ q' C, y = ZFSet.pair q' C ∧ q' = q) ∧ H w q)

/-- **The construction.** The tasks in `W` ask for `H`, and those in `𝒴` for new members. -/
theorem exists_good_run (hA : A ∈ V) (hAc : ∀ p ∈ A, ∃ a F, p = ZFSet.pair a F) (hδ : δ ∈ V)
    (hW : W ∈ V)
    (hWc : IsCountableIn V W) (h𝒴 : 𝒴 ∈ V) (h𝒴c : IsCountableIn V 𝒴)
    {H : ZFSet.{u} → ZFSet.{u} → Prop} (hH : Definable2 V H)
    (h₁ : ∀ w ∈ W, ∀ p ∈ A, ∀ B ∈ fbr V, Keeps V δ p B →
      ∃ q ∈ A, CondLe q p ∧ Keeps V δ q B ∧ H w q)
    (h₂ : ∀ w ∈ 𝒴, ∃ Z Y, w = ZFSet.pair Z Y ∧ ∀ a F, ZFSet.pair a F ∈ A → Z ∈ F →
      ∀ B ∈ fbr V, Keeps V δ (ZFSet.pair a F) B →
        ∃ s ∈ Y, s ∈ fbr V ∧ Keeps V δ (ZFSet.pair a F) s ∧ ∀ c ∈ s, c ∉ B)
    (hp : p ∈ A) (hB : B ∈ fbr V) (hpB : Keeps V δ p B) :
    ∃ R ∈ V, ∃ a F : ℕ → ZFSet.{u}, (∀ x, x ∈ R ↔ ∃ n, x = ZFSet.pair (a n) (F n)) ∧
      (∀ n, ZFSet.pair (a n) (F n) ∈ A) ∧ p = ZFSet.pair (a 0) (F 0) ∧
      (∀ n, a n ⊆ a (n + 1)) ∧ (∀ n, F n ⊆ F (n + 1)) ∧ (∀ n, Free B (a n)) ∧
      (∀ w ∈ W, ∃ n, H w (ZFSet.pair (a n) (F n))) ∧
      ∀ Z Y, ZFSet.pair Z Y ∈ 𝒴 → ∀ n, Z ∈ F n → ∀ E : ZFSet.{u}, Set.Finite {x | x ∈ E} →
        ∃ s ∈ Y, (∀ c ∈ s, c ∉ E) ∧ ∀ m, Free s (a m) := by
  let 𝒮 := ZFSet.pairSep (Keeps V δ) A (fbr V)
  have hKd : Definable2 V (Keeps V δ) := ((pureDelta0_keeps 2 3 0 1).toDefinable2 (M := V)
    [trees V, δ] (by simp [trees_mem, hδ])).of_iff fun _ _ ↦ Iff.rfl
  have h𝒮 : 𝒮 ∈ V := pairSep_mem hKd hA fbr_mem
  let T := insert ∅ (W ∪ 𝒴)
  have hU := union_mem hW h𝒴
  have hT : T ∈ V := insert_mem (empty_mem V) hU
  have hTc := insert_countable (empty_mem V) hU (isCountableIn_union hW h𝒴 hWc h𝒴c)
  have hSd : Definable3 V (Step A W 𝒴 H) := by
    -- `C = 0`, `q = 1`, `B = 2`, `p = 3`, `w = 4`, `x = 5`, `y = 6`, `𝒴 = 7`
    have hR := PureDelta0.bex_pair 1 (.bex_pair 4 ((pureDelta0_condLe 1 3).and
      ((PureDelta0.subset 2 0).and ((PureDelta0.mem 4 7).imp (.bex_pair 4 (.bex_pair 5
        ((PureDelta0.mem 3 0).imp (.bex 2 ((PureDelta0.subset 0 5).and
          (.ball 0 (PureDelta0.mem 0 8).not))))))))))
    have h₁ := (hR.toDefinable3 (M := V) [𝒴] (by simp [h𝒴]))
    have hP : Definable2 V (fun y q ↦ ∃ q' C, y = ZFSet.pair q' C ∧ q' = q) :=
      ((PureDelta0.bex_pair 0 (PureDelta0.eq 1 3)).toDefinable2 (M := V) []
        (by simp)).of_iff fun _ _ ↦ Iff.rfl
    have hW' : Definable1 V (fun w ↦ w ∈ W) := ((PureDelta0.mem 0 1).toDefinable1 (M := V)
      [W] (by simpa using hW)).of_iff fun _ _ ↦ Iff.rfl
    have h₂ := DefinablePred.bex_const trans hA ((hP.reindex (fun | 0 => 3 | _ => 0)).and
      (hH.reindex (fun | 0 => 1 | _ => 0)))
    exact (h₁.and ((hW'.reindex (fun _ ↦ 0)).imp h₂)).of_iff fun _ _ ↦ Iff.rfl
  have hSm {p B} : ZFSet.pair p B ∈ 𝒮 ↔ p ∈ A ∧ B ∈ fbr V ∧ Keeps V δ p B := pair_mem_sep
  obtain ⟨f, hf, hfA, x, v, hran, hxA, hx0, hxR, hv⟩ := exists_run h𝒮 (hSm.mpr ⟨hp, hB, hpB⟩) hT
    hTc (ZFSet.mem_insert _ _) hSd fun w _ x hx ↦ by
      obtain ⟨p, -, B, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨hp, hB, hpB⟩ := hSm.mp hx
      have ⟨q, hq, hqp, hqB, hqH⟩ : ∃ q ∈ A, CondLe q p ∧ Keeps V δ q B ∧ (w ∈ W → H w q) := by
        by_cases hw : w ∈ W
        · obtain ⟨q, hq, h⟩ := h₁ w hw p hp B hB hpB
          exact ⟨q, hq, h.1, h.2.1, fun _ ↦ h.2.2⟩
        · obtain ⟨a, F, rfl⟩ := hAc p hp
          exact ⟨_, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩, hpB, fun h ↦ (hw h).elim⟩
      have hd C : w ∈ W → ∃ q' ∈ A, (∃ q'' D, ZFSet.pair q C = ZFSet.pair q'' D ∧ q'' = q') ∧
          H w q' := fun hw ↦ ⟨q, hq, ⟨_, _, rfl, rfl⟩, hqH hw⟩
      obtain ⟨a, F, rfl, b, G, rfl, hba, hGF⟩ := hqp
      have hle : CondLe (ZFSet.pair a F) (ZFSet.pair b G) := condLe_pair.mpr ⟨hba, hGF⟩
      by_cases hw : ∃ Z ∈ G, ∃ Y, w = ZFSet.pair Z Y ∧ w ∈ 𝒴
      · obtain ⟨Z, hZ, Y, rfl, hw⟩ := hw
        obtain ⟨Z', Y', he, h⟩ := h₂ _ hw
        obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp he
        rw [← h₃, ← h₄] at h
        obtain ⟨s, hs, hsf, hsK, hsB⟩ := h a F hq (hGF hZ) B hB hqB
        refine ⟨_, hSm.mpr ⟨hq, mem_fbr.mpr ⟨fun c hc ↦ ?_, ?_⟩, fun c hc ↦ ?_, a, F, rfl,
          fun c hc ↦ ?_⟩, ⟨_, _, rfl, _, B ∪ s, rfl, hle, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
            fun _ ↦ ⟨Z, Y, rfl, b, G, rfl, fun _ ↦ ⟨s, hs, fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
              hsB⟩⟩⟩, hd _⟩
        · exact (ZFSet.mem_union.mp hc).elim (@(mem_fbr.mp hB).1 c) (@(mem_fbr.mp hsf).1 c)
        · exact ((mem_fbr.mp hB).2.union (mem_fbr.mp hsf).2).subset fun c hc ↦
            ZFSet.mem_union.mp hc
        · exact (ZFSet.mem_union.mp hc).elim (hqB.1 c) (hsK.1 c)
        · obtain ⟨_, _, he, hf⟩ := hqB.2
          obtain ⟨_, _, he', hf'⟩ := hsK.2
          rw [← (ZFSet.pair_inj.mp he).1] at hf
          rw [← (ZFSet.pair_inj.mp he').1] at hf'
          exact (ZFSet.mem_union.mp hc).elim (hf c) (hf' c)
      · refine ⟨_, hSm.mpr ⟨hq, hB, hqB⟩, ⟨_, _, rfl, _, B, rfl, hle, fun _ h ↦ h, fun h𝒴 ↦ ?_⟩,
          hd _⟩
        obtain ⟨Z, Y, rfl, -⟩ := h₂ _ h𝒴
        exact ⟨Z, Y, rfl, b, G, rfl, fun hZ ↦ (hw ⟨Z, hZ, Y, rfl, h𝒴⟩).elim⟩
  have hex (n) : ∃ a F B, x n = ZFSet.pair (ZFSet.pair a F) B ∧ ZFSet.pair a F ∈ A ∧
      B ∈ fbr V ∧ (∀ d ∈ B, IsBranch V δ d) ∧ Free B a := by
    obtain ⟨p, -, B, -, he, -⟩ := ZFSet.mem_pairSep.mp (hxA n)
    obtain ⟨hp, hB, h, a, F, rfl, hf⟩ := hSm.mp (he ▸ hxA n)
    exact ⟨a, F, B, he, hp, hB, h, hf⟩
  choose a F B' hx hpA hBf hBr hfr using hex
  have hstep (n) : a n ⊆ a (n + 1) ∧ F n ⊆ F (n + 1) ∧ B' n ⊆ B' (n + 1) ∧
      (∀ Z Y, v n = ZFSet.pair Z Y → ZFSet.pair Z Y ∈ 𝒴 → Z ∈ F n → ∃ s ∈ Y, s ⊆ B' (n + 1) ∧
        ∀ c ∈ s, c ∉ B' n) ∧ (v n ∈ W → H (v n) (ZFSet.pair (a (n + 1)) (F (n + 1)))) := by
    obtain ⟨⟨p, C, h₁, q, D, h₂, hle, hCD, hy⟩, hw⟩ := hxR n
    rw [hx] at h₁
    rw [hx] at h₂ hw
    obtain ⟨h₁, h₃⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨h₂, h₄⟩ := ZFSet.pair_inj.mp h₂
    rw [← h₁, ← h₂] at hle
    rw [← h₃, ← h₄] at hCD
    refine ⟨(condLe_pair.mp hle).1, (condLe_pair.mp hle).2, hCD, fun Z Y hv hZY hZ ↦ ?_,
      fun hW ↦ ?_⟩
    · obtain ⟨Z', Y', he, a', F', he', h⟩ := hy (hv ▸ hZY)
      rw [hv] at he
      rw [← h₁] at he'
      rw [← h₃, ← h₄, ← (ZFSet.pair_inj.mp he).1, ← (ZFSet.pair_inj.mp he).2,
        ← (ZFSet.pair_inj.mp he').2] at h
      exact h hZ
    · obtain ⟨q', -, ⟨q'', C', he, rfl⟩, h⟩ := hw hW
      rwa [← (ZFSet.pair_inj.mp he).1] at h
  have hm {f : ℕ → ZFSet.{u}} (h : ∀ n, f n ⊆ f (n + 1)) {m n : ℕ} (hmn : m ≤ n) :
      f m ⊆ f n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h' ↦ h n (ih h')
  have ham {m n : ℕ} := hm (fun n ↦ (hstep n).1) (m := m) (n := n)
  have hFm {m n : ℕ} := hm (fun n ↦ (hstep n).2.1) (m := m) (n := n)
  have hBm {m n : ℕ} := hm (fun n ↦ (hstep n).2.2.1) (m := m) (n := n)
  obtain ⟨h0, hB0⟩ := ZFSet.pair_inj.mp ((hx 0).symm.trans hx0)
  have hfree {k m : ℕ} {s : ZFSet.{u}} (hs : s ⊆ B' k) : Free s (a m) := fun c hc e he ↦
    hfr (max k m) c (hBm (le_max_left _ _) (hs hc)) e (ham (le_max_right _ _) he)
  have hfd : Definable2 V (fun x p ↦ ∃ q B, x = ZFSet.pair q B ∧ p = q) :=
    ((PureDelta0.bex_pair 0 (PureDelta0.eq 3 1)).toDefinable2 (M := V) [] (by simp)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨R, hR, hRm⟩ := replacement_of_definable hfd (ran_mem hf) fun y hy ↦ by
    obtain ⟨n, rfl⟩ := (hran y).mp hy
    refine ⟨_, ⟨trans hA (hpA n), _, _, hx n, rfl⟩, ?_⟩
    rintro p ⟨-, q, B, h, rfl⟩
    rw [hx] at h
    exact (ZFSet.pair_inj.mp h).1.symm
  refine ⟨R, hR, a, F, fun p ↦ ?_, hpA, h0.symm, fun n ↦ (hstep n).1, fun n ↦ (hstep n).2.1,
    fun n ↦ hfree (k := 0) fun _ h ↦ hB0 ▸ h, fun w hw ↦ ?_, fun Z Y hZY n hZ E hE ↦ ?_⟩
  · rw [hRm]
    constructor
    · rintro ⟨-, y, hy, q, B, h, rfl⟩
      obtain ⟨n, rfl⟩ := (hran y).mp hy
      rw [hx] at h
      exact ⟨n, (ZFSet.pair_inj.mp h).1.symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨trans hA (hpA n), _, (hran _).mpr ⟨n, rfl⟩, _, _, hx n, rfl⟩
  · obtain ⟨n, -, hn⟩ := hv w (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hw))) 0
    exact ⟨n + 1, hn ▸ (hstep n).2.2.2.2 (hn ▸ hw)⟩
  · obtain ⟨m, s, hs, hsB, hsE⟩ := exists_avoid hBm (n₀ := n)
      (hv _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr hZY))))
      (fun m hm hvm ↦ (hstep m).2.2.2.1 Z Y hvm hZY (hFm hm hZ)) hE
    exact ⟨s, hs, hsE, fun k ↦ hfree hsB⟩

/-- For every countable elementary submodel there are countably many generic filters such that the
traces of densely many conditions are among them. -/
def Thin (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ K, Model V θ K → Q.P ∈ K → Q.le ∈ K → ∃ 𝓗 ∈ V, IsCountableIn V 𝓗 ∧ (∀ h ∈ 𝓗, IsFilt Q K h) ∧
    ∀ u ∈ Q.P, ∃ v, Q.Le v u ∧ ∃ h ∈ 𝓗, ∀ q, q ∈ h ↔ (q ∈ Q.P ∧ q ∈ K) ∧ Q.Le v q

/-- A good descending sequence of conditions has a lower bound. -/
theorem exists_lower {a F : ℕ → ZFSet.{u}} (hR : R ∈ V)
    (hr : ∀ x, x ∈ R ↔ ∃ n, x = ZFSet.pair (a n) (F n))
    (hc : ∀ n, ZFSet.pair (a n) (F n) ∈ conds V Q) (ha : ∀ n, a n ⊆ a (n + 1)) (hU : U ∈ V)
    (hUc : IsCountableIn V U) (hsa : ∀ n, a n ⊆ U) (hsF : ∀ n, F n ⊆ U) (hδ : δ ∈ aleph1In V)
    (hl : ∀ n, ∀ c ∈ a n, LevLe c δ) (hgood : ∀ n, ∀ Z ∈ F n, ∀ E ∈ tfins V Q, ∀ u ∈ Q.P,
      Act Q.le Z u → ∃ v ∈ Q.P, ZFSet.pair v u ∈ Q.le ∧ ∃ s ∈ tfins V Q, On Q.le Z v δ s ∧
        (∀ c ∈ s, c ∉ E) ∧ ∀ m, Free s (a m)) :
    ∃ q O, ZFSet.pair q O ∈ conds V Q ∧ (∀ c, c ∈ q ↔ ∃ n, c ∈ a n) ∧
      ∀ Z, Z ∈ O ↔ ∃ n, Z ∈ F n := by
  have ham {m n : ℕ} (hmn : m ≤ n) : a m ⊆ a n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ ha n (ih h)
  let q := ZFSet.sep (fun c ↦ ∃ x ∈ R, ∃ b G, x = ZFSet.pair b G ∧ c ∈ b) U
  let O := ZFSet.sep (fun c ↦ ∃ x ∈ R, ∃ b G, x = ZFSet.pair b G ∧ c ∈ G) U
  have hQV : q ∈ V := sep_mem_of_definable (((PureDelta0.bex 1 (.bex_pair 0
    (PureDelta0.mem 3 1))).toDefinable1 (M := V) [R] (by simpa using hR)).of_iff
      fun _ _ ↦ Iff.rfl) hU
  have hOV : O ∈ V := sep_mem_of_definable (((PureDelta0.bex 1 (.bex_pair 0
    (PureDelta0.mem 3 0))).toDefinable1 (M := V) [R] (by simpa using hR)).of_iff
      fun _ _ ↦ Iff.rfl) hU
  have hQ (c) : c ∈ q ↔ ∃ n, c ∈ a n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, b, G, rfl, hcb⟩
      obtain ⟨n, hn⟩ := (hr _).mp hx
      exact ⟨n, (ZFSet.pair_inj.mp hn).1 ▸ hcb⟩
    · exact fun ⟨n, h⟩ ↦ ⟨hsa n h, _, (hr _).mpr ⟨n, rfl⟩, _, _, rfl, h⟩
  have hO (c) : c ∈ O ↔ ∃ n, c ∈ F n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, b, G, rfl, hcb⟩
      obtain ⟨n, hn⟩ := (hr _).mp hx
      exact ⟨n, (ZFSet.pair_inj.mp hn).2 ▸ hcb⟩
    · exact fun ⟨n, h⟩ ↦ ⟨hsF n h, _, (hr _).mpr ⟨n, rfl⟩, _, _, rfl, h⟩
  have hg (n) := pair_mem_conds.mp (hc n)
  refine ⟨q, O, pair_mem_conds.mpr ⟨⟨hQV, fun c hc ↦ ?_, isCountableIn_of_subset hQV hU
    ZFSet.sep_subset hUc⟩, ⟨hOV, fun c hc ↦ ?_, isCountableIn_of_subset hOV hU
    ZFSet.sep_subset hUc⟩, fun c hc d hd hcd ↦ ?_, fun c hc ↦ ?_, δ, hδ, fun c hc ↦ ?_,
      fun Z hZ E hE u hu hact ↦ ?_⟩, hQ, hO⟩
  · obtain ⟨n, h⟩ := (hQ c).mp hc
    exact (hg n).1.2.1 h
  · obtain ⟨n, h⟩ := (hO c).mp hc
    exact (hg n).2.1.2.1 h
  · obtain ⟨m, h⟩ := (hQ c).mp hc
    obtain ⟨n, h'⟩ := (hQ d).mp hd
    exact (hg (max m n)).2.2.1 c (ham (le_max_left _ _) h) d (ham (le_max_right _ _) h') hcd
  · obtain ⟨n, h⟩ := (hQ c).mp hc
    obtain ⟨Z, hZ, hw⟩ := (hg n).2.2.2.1 c h
    exact ⟨Z, (hO Z).mpr ⟨n, hZ⟩, hw⟩
  · obtain ⟨n, h⟩ := (hQ c).mp hc
    exact hl n c h
  · obtain ⟨n, h⟩ := (hO Z).mp hZ
    obtain ⟨v, hv, hvu, s, hs, hsZ, hsE, hsa⟩ := hgood n Z h E hE u hu hact
    refine ⟨v, hv, hvu, s, hs, hsZ, hsE, fun c hc e he ↦ ?_⟩
    obtain ⟨m, hm⟩ := (hQ e).mp he
    exact hsa m c hc e hm

/-- **Choosing a new set of nodes.** Let `h` be a generic filter over `K` some element of which is
active for a promise `Z` of the condition. Then for every finite set `B` an element of `h` puts a
set of `K` into `Z` at the height `δ ∈ K` which misses `B` and is free for the condition. -/
theorem exists_pick (hK : Model V θ K) (hH : Has V Q K) (hh : IsFilt Q K h) (hδ : δ ∈ K)
    (hs : Room Q.P Q.le (tfins V Q) a F δ) (hZ : Z ∈ F) (haK : a ∈ K) (hZK : Z ∈ K)
    (hact : ∃ w ∈ h, Act Q.le Z w) (hB : Set.Finite {x | x ∈ B}) :
    ∃ s ∈ tfins V Q, (s ∈ K ∧ ∃ w ∈ h, On Q.le Z w δ s) ∧ Free s a ∧ ∀ c ∈ s, c ∉ B := by
  let B' := ZFSet.sep (fun c ↦ c ∈ tnodes V Q ∧ c ∈ K) B
  have hf : Set.Finite {x | x ∈ B'} := hB.subset fun _ h ↦ (ZFSet.mem_sep.mp h).1
  have hB'K : B' ∈ K := hK.finite_mem hδ hf fun _ h ↦ (ZFSet.mem_sep.mp h).2.2
  have hB' : B' ∈ tfins V Q := mem_tfins.mpr ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).2.1, hf⟩
  let D := ZFSet.sep (fun w ↦ (∃ s ∈ tfins V Q, On Q.le Z w δ s ∧ (∀ c ∈ s, c ∉ B') ∧ Free s a) ∨
    ∀ v ∈ Q.P, ZFSet.pair v w ∈ Q.le → ¬ Act Q.le Z v) Q.P
  have hD : D ∈ K := hK.sep hH.carrier (R := fun ρ ↦ (∃ s ∈ ρ 1, On (ρ 2) (ρ 3) (ρ 0) (ρ 4) s ∧
      (∀ c ∈ s, c ∉ ρ 5) ∧ Free s (ρ 6)) ∨
        ∀ v ∈ ρ 7, ZFSet.pair v (ρ 0) ∈ ρ 2 → ¬ Act (ρ 2) (ρ 3) v)
    ((PureDelta0.bex 1 ((pureDelta0_on 3 4 1 5 0).and ((PureDelta0.ball 0
      (PureDelta0.mem 0 7).not).and (pureDelta0_free 0 7)))).or (.ball 7
        ((PureDelta0.pair_mem 0 1 3).imp (pureDelta0_act 3 4 0).not)))
    [tfins V Q, Q.le, Z, δ, B', a, Q.P]
    (by simp [hH.fins, hH.le, hZK, hδ, hB'K, haK, hH.carrier]) fun _ _ ↦ Iff.rfl
  obtain ⟨w, hwD, hwh⟩ := hh.meets D hD ZFSet.sep_subset fun p hp ↦ by
    by_cases hex : ∃ v ∈ Q.P, ZFSet.pair v p ∈ Q.le ∧ Act Q.le Z v
    · obtain ⟨v, hv, hvp, ha⟩ := hex
      obtain ⟨v', hv', hvv, s, hs, h⟩ := hs Z hZ B' hB' v hv ha
      exact ⟨v', ZFSet.mem_sep.mpr ⟨hv', .inl ⟨s, hs, h⟩⟩, Q.le_trans hvv hvp⟩
    · push Not at hex
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hex⟩, .refl hp⟩
  rcases (ZFSet.mem_sep.mp hwD).2 with hs | hno
  swap
  · obtain ⟨w', hw', ha⟩ := hact
    obtain ⟨r, -, hrw, hrw'⟩ := hh.directed w hwh w' hw'
    exact (hno r hrw.mem_left hrw (ha.mono hrw')).elim
  obtain ⟨s, hsK, hsf, hon, hsB, hsa⟩ := hK.witness hH.fins (P := fun s ↦ On Q.le Z w δ s ∧
      (∀ c ∈ s, c ∉ B') ∧ Free s a) ((pureDelta0_on 1 2 3 4 0).and ((PureDelta0.ball 0
        (PureDelta0.mem 0 6).not).and (pureDelta0_free 0 6))) [Q.le, Z, w, δ, B', a]
    (by simp [hH.le, hZK, (hh.mem w hwh).2, hδ, hB'K, haK]) (fun _ _ ↦ Iff.rfl) hs
  exact ⟨s, hsf, ⟨hsK, w, hwh, hon⟩, hsa, fun c hc hcB ↦ hsB c hc
    (ZFSet.mem_sep.mpr ⟨hcB, (mem_tfins.mp hsf).1 hc, tfins_sub hK hsf hsK hc⟩)⟩

/-- A condition whose trace is a generic filter is active only if some element of the filter is. -/
theorem exists_act (hK : Model V θ K) (hH : Has V Q K) (hh : IsFilt Q K h) (hZK : Z ∈ K)
    (hv : ∀ q ∈ h, Q.Le v q) (ha : Act Q.le Z v) : ∃ w ∈ h, Act Q.le Z w := by
  let D := ZFSet.sep (fun w ↦ Act Q.le Z w ∨ ∀ v ∈ Q.P, ZFSet.pair v w ∈ Q.le → ¬ Act Q.le Z v) Q.P
  have hD : D ∈ K := hK.sep hH.carrier ((pureDelta0_act 1 2 0).or (.ball 3
    ((PureDelta0.pair_mem 0 1 2).imp (pureDelta0_act 2 3 0).not))) [Q.le, Z, Q.P]
    (by simp [hH.le, hZK, hH.carrier]) fun _ _ ↦ Iff.rfl
  obtain ⟨w, hwD, hwh⟩ := hh.meets D hD ZFSet.sep_subset fun p hp ↦ by
    by_cases hex : ∃ v ∈ Q.P, ZFSet.pair v p ∈ Q.le ∧ Act Q.le Z v
    · obtain ⟨v, hv, hvp, ha⟩ := hex
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl ha⟩, hvp⟩
    · push Not at hex
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hex⟩, .refl hp⟩
  exact ⟨w, hwh, (ZFSet.mem_sep.mp hwD).2.resolve_right fun hno ↦
    hno v (hv w hwh).mem_left (hv w hwh) ha⟩

/-- **Lower bounds from the construction.** -/
theorem exists_limit (hQ : Thin V Q) (hA : A ∈ V) (hAc : A ⊆ conds V Q) (hU : U ∈ V)
    (hUc : IsCountableIn V U) (hAU : ∀ a F, ZFSet.pair a F ∈ A → ZFSet.pair a F ∈ U ∧ a ⊆ U ∧ F ⊆ U)
    (hδ : δ ∈ aleph1In V) (hsp : ∀ a F, ZFSet.pair a F ∈ A →
      Room Q.P Q.le (tfins V Q) a F δ ∧ ∀ c ∈ a, LevLe c δ)
    (hW : W ∈ V) (hWc : IsCountableIn V W) {H : ZFSet.{u} → ZFSet.{u} → Prop}
    (hH : Definable2 V H) (h₁ : ∀ w ∈ W, ∀ p ∈ A, ∀ B ∈ fbr V, Keeps V δ p B →
      ∃ q ∈ A, CondLe q p ∧ Keeps V δ q B ∧ H w q)
    (hp : p ∈ A) (hB : B ∈ fbr V) (hpB : Keeps V δ p B) :
    ∃ b G, ZFSet.pair b G ∈ conds V Q ∧ CondLe (ZFSet.pair b G) p ∧ (∀ c ∈ b, LevLe c δ) ∧
      Free B b ∧ ∀ w ∈ W, ∃ q ∈ A, CondLe (ZFSet.pair b G) q ∧ H w q := by
  have hδV := trans aleph1In_mem hδ
  obtain ⟨θ, K, hK, hHK, hl⟩ := exists_model_has Q [δ, U] (by simp [hδV, hU])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hδK, hUK⟩ := hl
  have hUs := hK.countable_subset hUK hUc
  have hKV := hK.elem.1
  obtain ⟨𝓗, h𝓗, h𝓗c, hfil, hth⟩ := hQ θ K hK hHK.carrier hHK.le
  let M (Z h s : ZFSet.{u}) : Prop := s ∈ K ∧ ∃ w ∈ h, On Q.le Z w δ s
  let S (Z h : ZFSet.{u}) := ZFSet.sep (M Z h) (tfins V Q)
  have hSV {Z h} (hZ : Z ∈ V) (hh : h ∈ V) : S Z h ∈ V := sep_mem_of_definable
    (((PureDelta0.mem 0 1).and (PureDelta0.bex 2 (pureDelta0_on 4 5 0 6 1))).toDefinable1 (M := V)
      [K, h, Q.le, Z, δ] (by simp [hKV, hh, Q.le_mem, hZ, hδV]) |>.of_iff fun _ _ ↦ Iff.rfl)
      tfins_mem
  let P (z y : ZFSet.{u}) : Prop := ∃ Z h, z = ZFSet.pair Z h ∧ ∃ Z' Y, y = ZFSet.pair Z' Y ∧
    Z' = Z ∧ (∀ s ∈ Y, s ∈ tfins V Q ∧ M Z h s) ∧ ∀ s ∈ tfins V Q, M Z h s → s ∈ Y
  have hP : Definable2 V P := ((PureDelta0.bex_pair 0 (.bex_pair 3 ((PureDelta0.eq 1 3).and
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 7).and ((PureDelta0.mem 0 8).and
      (.bex 3 (pureDelta0_on 11 5 0 10 1))))).and (.ball 6 (((PureDelta0.mem 0 8).and
        (.bex 3 (pureDelta0_on 11 5 0 10 1))).imp (PureDelta0.mem 0 1))))))).toDefinable2 (M := V)
          [tfins V Q, K, δ, Q.le] (by simp [tfins_mem, hKV, hδV, Q.le_mem])).of_iff
            fun _ _ ↦ Iff.rfl
  have hPS {Z h y} : P (ZFSet.pair Z h) y ↔ y = ZFSet.pair Z (S Z h) := by
    constructor
    · rintro ⟨_, _, he, _, Y, rfl, rfl, h₁, h₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact congrArg _ (ZFSet.ext fun s ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr (h₁ s h),
        fun h ↦ h₂ s (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h).2⟩)
    · rintro rfl
      exact ⟨Z, h, rfl, _, _, rfl, rfl, fun s hs ↦ ZFSet.mem_sep.mp hs,
        fun s hs h ↦ ZFSet.mem_sep.mpr ⟨hs, h⟩⟩
  let I := ZFSet.sep (fun z ↦ ∃ Z h, z = ZFSet.pair Z h ∧ ∃ w ∈ h, Act Q.le Z w) (ZFSet.prod U 𝓗)
  have hPV := prod_mem hU h𝓗
  have hI : I ∈ V := sep_mem_of_definable (((PureDelta0.bex_pair 0 (.bex 0
    (pureDelta0_act 4 2 0))).toDefinable1 (M := V) [Q.le] (by simp [Q.le_mem])).of_iff
      fun _ _ ↦ Iff.rfl) hPV
  have hIm {Z h} : ZFSet.pair Z h ∈ I ↔ (Z ∈ U ∧ h ∈ 𝓗) ∧ ∃ w ∈ h, Act Q.le Z w := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    refine and_congr_right fun _ ↦ ⟨?_, fun h' ↦ ⟨Z, h, rfl, h'⟩⟩
    rintro ⟨_, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hIp {z} (hz : z ∈ I) : ∃ Z h, z = ZFSet.pair Z h := by
    obtain ⟨Z, -, h, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨Z, h, rfl⟩
  obtain ⟨𝒴, h𝒴, h𝒴c, hm⟩ := exists_countable_image hP hI (isCountableIn_of_subset hI hPV
    ZFSet.sep_subset (isCountableIn_prod hU h𝓗 hUc h𝓗c)) fun z hz ↦ by
      obtain ⟨Z, h, rfl⟩ := hIp hz
      obtain ⟨⟨hZ, hh⟩, -⟩ := hIm.mp hz
      exact ⟨_, ⟨pair_mem (trans hU hZ) (hSV (trans hU hZ) (trans h𝓗 hh)), hPS.mpr rfl⟩,
        fun y hy ↦ hPS.mp hy.2⟩
  obtain ⟨R, hR, a, F, hr, hrA, rfl, ha, hF, hfr, hw, hgood⟩ := exists_good_run hA
    (fun p hp ↦ exists_of_mem_conds (hAc hp)) hδV hW hWc h𝒴 h𝒴c hH h₁ (fun w hw ↦ by
      obtain ⟨-, z, hz, hzw⟩ := (hm w).mp hw
      obtain ⟨Z, h, rfl⟩ := hIp hz
      obtain ⟨⟨hZ, hh⟩, hact⟩ := hIm.mp hz
      obtain rfl := hPS.mp hzw
      refine ⟨Z, _, rfl, fun a F hp hZF B hB _ ↦ ?_⟩
      obtain ⟨s, hs, hsM, hsa, hsB⟩ := exists_pick hK hHK (hfil h hh) hδK (hsp a F hp).1 hZF
        (hK.unpair (hUs (hAU a F hp).1)).1 (hUs hZ) hact (mem_fbr.mp hB).2
      have hsn := (mem_fins.mp (tfins_subset hs)).1
      obtain ⟨-, w, -, hon⟩ := id hsM
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, hsM⟩, fbr_of_fins (tfins_subset hs), ⟨fun c hc ↦
        isBranch_of_node hδ (hsn hc) ((prom_spec ((pair_mem_conds.mp (hAc hp)).2.1.2.1 hZF)
          hon).1 c hc), a, F, rfl, hsa⟩, hsB⟩) hp hB hpB
  obtain ⟨q, O, hq, hqm, hO⟩ := exists_lower hR hr (fun n ↦ hAc (hrA n)) ha hU hUc
    (fun n ↦ (hAU _ _ (hrA n)).2.1) (fun n ↦ (hAU _ _ (hrA n)).2.2) hδ
    (fun n ↦ (hsp _ _ (hrA n)).2) fun n Z hZ E hE u hu hact ↦ by
      have hZU := (hAU _ _ (hrA n)).2.2 hZ
      obtain ⟨v, hvu, h, hh, hhv⟩ := hth u hu
      have hhI : ZFSet.pair Z h ∈ I := hIm.mpr ⟨⟨hZU, hh⟩, exists_act hK hHK (hfil h hh) (hUs hZU)
        (fun q hq ↦ ((hhv q).mp hq).2) (hact.mono hvu)⟩
      obtain ⟨s, hs, hsE, hsa⟩ := hgood Z _ ((hm _).mpr ⟨pair_mem (trans hU hZU)
        (hSV (trans hU hZU) (trans h𝓗 hh)), _, hhI, hPS.mpr rfl⟩) n hZ E (mem_tfins.mp hE).2
      obtain ⟨hsf, -, w, hwh, hon⟩ := ZFSet.mem_sep.mp hs
      exact ⟨v, hvu.mem_left, hvu, s, hsf, hon.mono ((hhv w).mp hwh).2, hsE, hsa⟩
  have hle (n) : CondLe (ZFSet.pair q O) (ZFSet.pair (a n) (F n)) :=
    condLe_pair.mpr ⟨fun c hc ↦ (hqm c).mpr ⟨n, hc⟩, fun c hc ↦ (hO c).mpr ⟨n, hc⟩⟩
  refine ⟨q, O, hq, hle 0, fun c hc ↦ ?_, fun c hc e he ↦ ?_, fun w h ↦ ?_⟩
  · obtain ⟨n, h⟩ := (hqm c).mp hc
    exact (hsp _ _ (hrA n)).2 c h
  · obtain ⟨n, h⟩ := (hqm e).mp he
    exact hfr n c hc e h
  · obtain ⟨n, hn⟩ := hw w h
    exact ⟨_, hrA n, hle n, hn⟩

end TopologyByExample.Forcing.EightModels.Mixed
