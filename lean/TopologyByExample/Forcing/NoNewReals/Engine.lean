/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Building a descending sequence of conditions with a lower bound

A descending sequence of conditions of the tree poset has a lower bound if, at some height `δ`
above all its nodes, each of its promises has members missing any given finite set and free of
all antichains in the sequence. We construct such sequences inside a given set `A` of conditions,
for a countable set of tasks, keeping the elements of a growing finite set of branches of length
`δ` free. There are two sorts of tasks, to enter a dense set, and to choose a new member of a set
`Y` of finite sets of branches when the condition contains a given promise `Z`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C E G N Q R U W X Y Z a b c d e p q r s t w x y δ 𝒴 : ZFSet.{u}}

/-- A good descending sequence of conditions has a lower bound. -/
theorem exists_lower {a F : ℕ → ZFSet.{u}} (hR : R ∈ V)
    (hr : ∀ x, x ∈ R ↔ ∃ n, x = ZFSet.pair (a n) (F n)) (hc : ∀ n, ZFSet.pair (a n) (F n) ∈ conds V)
    (ha : ∀ n, a n ⊆ a (n + 1)) (hU : U ∈ V)
    (hUc : IsCountableIn V U) (hsa : ∀ n, a n ⊆ U) (hsF : ∀ n, F n ⊆ U) (hδ : δ ∈ aleph1In V)
    (hl : ∀ n, ∀ c ∈ a n, LevLe c δ) (hgood : ∀ n, ∀ Z ∈ F n, ∀ E ∈ fins V, ∃ s ∈ fins V,
      ZFSet.pair δ s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ ∀ m, Free s (a m)) :
    ∃ Q O, ZFSet.pair Q O ∈ conds V ∧ (∀ c, c ∈ Q ↔ ∃ n, c ∈ a n) ∧
      ∀ Z, Z ∈ O ↔ ∃ n, Z ∈ F n := by
  have ham {m n : ℕ} (hmn : m ≤ n) : a m ⊆ a n := by
    induction n, hmn using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ ha n (ih h)
  let Q := ZFSet.sep (fun c ↦ ∃ x ∈ R, ∃ b G, x = ZFSet.pair b G ∧ c ∈ b) U
  let O := ZFSet.sep (fun c ↦ ∃ x ∈ R, ∃ b G, x = ZFSet.pair b G ∧ c ∈ G) U
  have hQV : Q ∈ V := sep_mem_of_definable (((PureDelta0.bex 1 (.bex_pair 0
    (PureDelta0.mem 3 1))).toDefinable1 (M := V) [R] (by simpa using hR)).of_iff
      fun _ _ ↦ Iff.rfl) hU
  have hOV : O ∈ V := sep_mem_of_definable (((PureDelta0.bex 1 (.bex_pair 0
    (PureDelta0.mem 3 0))).toDefinable1 (M := V) [R] (by simpa using hR)).of_iff
      fun _ _ ↦ Iff.rfl) hU
  have hQ (c) : c ∈ Q ↔ ∃ n, c ∈ a n := by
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
  refine ⟨Q, O, pair_mem_conds.mpr ⟨⟨hQV, fun c hc ↦ ?_, isCountableIn_of_subset hQV hU
    ZFSet.sep_subset hUc⟩, ⟨hOV, fun c hc ↦ ?_, isCountableIn_of_subset hOV hU
    ZFSet.sep_subset hUc⟩, fun c hc d hd hcd ↦ ?_, fun c hc ↦ ?_, δ, hδ, fun c hc ↦ ?_,
      fun Z hZ E hE ↦ ?_⟩, hQ, hO⟩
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
    obtain ⟨s, hs, hsZ, hsE, hsa⟩ := hgood n Z h E hE
    refine ⟨s, hs, hsZ, hsE, fun c hc e he ↦ ?_⟩
    obtain ⟨m, hm⟩ := (hQ e).mp he
    exact hsa m c hc e hm

/-- The finite set `B` of branches of length `δ` is free for the condition `p`. -/
@[expose] def Keeps (V : Set ZFSet.{u}) [TransitiveModel V] (δ p B : ZFSet.{u}) : Prop :=
  (∀ d ∈ B, IsBranch V δ d) ∧ ∃ a F, p = ZFSet.pair a F ∧ Free B a

/-- Finite sets of pairs of a tree and a countable binary sequence. -/
@[expose] def fbr (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  finSubsetsIn V (ZFSet.prod (trees V) (binPairs V))

/-- The set `fbr V` belongs to the model. -/
theorem fbr_mem : fbr V ∈ V := finSubsetsIn_mem (prod_mem trees_mem binPairs_mem)

/-- The defining property of `fbr V`. -/
theorem mem_fbr : B ∈ fbr V ↔ B ⊆ ZFSet.prod (trees V) (binPairs V) ∧ Set.Finite {x | x ∈ B} :=
  mem_finSubsetsIn_iff (prod_mem trees_mem binPairs_mem)

/-- Finite sets of nodes belong to `fbr V`. -/
theorem fbr_of_fins (hs : s ∈ fins V) : s ∈ fbr V := by
  obtain ⟨h, hf⟩ := mem_fins.mp hs
  refine mem_fbr.mpr ⟨fun c hc ↦ ?_, hf⟩
  obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp (h hc)
  exact ZFSet.pair_mem_prod.mpr ⟨hT, (pair_mem_pairSep.mp (h hc)).2.1⟩

/-- Being free is a bounded relation. -/
theorem pureDelta0_keeps (t δ p B : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ d ∈ ρ B, ∃ T x, d = ZFSet.pair T x ∧ T ∈ ρ t ∧ IsFunction x ∧ dom x = ρ δ ∧
      ∀ γ ∈ ρ δ, ∃ y ∈ T, dom y = γ ∧ y ⊆ x) ∧ ∃ a F, ρ p = ZFSet.pair a F ∧ Free (ρ B) a) :=
  (PureDelta0.ball B (pureDelta0_isBranch (t + 1) (δ + 1) 0)).and
    (.bex_pair p (pureDelta0_free (B + 2) 1))

/-- One step of the construction, for the task `w`. -/
private def Step (A W 𝒴 : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → Prop) (w x y : ZFSet.{u}) : Prop :=
  (∃ p B, x = ZFSet.pair p B ∧ ∃ q C, y = ZFSet.pair q C ∧ CondLe q p ∧ B ⊆ C ∧
    (w ∈ 𝒴 → ∃ Z Y, w = ZFSet.pair Z Y ∧ ∃ a F, p = ZFSet.pair a F ∧
      (Z ∈ F → ∃ s ∈ Y, s ⊆ C ∧ ∀ c ∈ s, c ∉ B))) ∧
    (w ∈ W → ∃ q ∈ A, (∃ q' C, y = ZFSet.pair q' C ∧ q' = q) ∧ H w q)

/-- Infinitely many sets, each disjoint from the earlier ones, cannot all meet a finite set. -/
theorem exists_avoid {B v : ℕ → ZFSet.{u}} (hB : ∀ {m n}, m ≤ n → B m ⊆ B n) {n₀ : ℕ}
    (hv : ∀ N, ∃ n > N, v n = w)
    (hN : ∀ n, n₀ ≤ n → v n = w → ∃ s ∈ Y, s ⊆ B (n + 1) ∧ ∀ c ∈ s, c ∉ B n)
    (hE : Set.Finite {x | x ∈ E}) : ∃ n, ∃ s ∈ Y, s ⊆ B (n + 1) ∧ ∀ c ∈ s, c ∉ E := by
  by_contra hno
  push Not at hno
  have hc (n : {n // n₀ ≤ n ∧ v n = w}) : ∃ c ∈ E, c ∈ B (n + 1) ∧ c ∉ B n := by
    obtain ⟨s, hs, hsB, hsl⟩ := hN n n.property.1 n.property.2
    obtain ⟨c, hc, hcE⟩ := hno n s hs hsB
    exact ⟨c, hcE, hsB hc, hsl c hc⟩
  choose c hcE hcl hcn using hc
  have hlt {m n} (hmn : m.val < n.val) : c m ≠ c n := fun he ↦ hcn n (he ▸ hB hmn (hcl m))
  have hinj : Function.Injective c := fun m n he ↦ by
    rcases lt_trichotomy m.val n.val with h | h | h
    exacts [(hlt h he).elim, Subtype.ext h, (hlt h he.symm).elim]
  have hinf : Set.Infinite {n | n₀ ≤ n ∧ v n = w} :=
    Set.infinite_of_forall_exists_gt fun N ↦ by
      obtain ⟨n, hn, hvn⟩ := hv (max N n₀)
      exact ⟨n, ⟨(le_max_right N n₀).trans hn.le, hvn⟩, (le_max_left N n₀).trans_lt hn⟩
  have : Infinite {n // n₀ ≤ n ∧ v n = w} := hinf.to_subtype
  exact Set.infinite_of_injective_forall_mem hinj hcE hE

/-- **The construction.** The tasks in `W` ask for `H`, and those in `𝒴` for new members. -/
theorem exists_good_run (hA : A ∈ V) (hAc : A ⊆ conds V) (hδ : δ ∈ V) (hW : W ∈ V)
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
  have hTc := isCountableIn_insert (empty_mem V) hU (isCountableIn_union hW h𝒴 hWc h𝒴c)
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
  have hSm {p B} : ZFSet.pair p B ∈ 𝒮 ↔ p ∈ A ∧ B ∈ fbr V ∧ Keeps V δ p B := pair_mem_pairSep
  obtain ⟨f, hf, hfA, x, v, hran, hxA, hx0, hxR, hv⟩ := exists_run h𝒮 (hSm.mpr ⟨hp, hB, hpB⟩) hT
    hTc (ZFSet.mem_insert _ _) hSd fun w _ x hx ↦ by
      obtain ⟨p, -, B, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨hp, hB, hpB⟩ := hSm.mp hx
      have ⟨q, hq, hqp, hqB, hqH⟩ : ∃ q ∈ A, CondLe q p ∧ Keeps V δ q B ∧ (w ∈ W → H w q) := by
        by_cases hw : w ∈ W
        · obtain ⟨q, hq, h⟩ := h₁ w hw p hp B hB hpB
          exact ⟨q, hq, h.1, h.2.1, fun _ ↦ h.2.2⟩
        · obtain ⟨a, F, rfl⟩ := exists_of_mem_conds (hAc hp)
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

end TopologyByExample.Forcing.NoNewReals
