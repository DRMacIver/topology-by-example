/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Order
import TopologyByExample.Forcing.Examples.HigherSouslinGCH

/-!
# Finitely many pieces of a Mathias condition

A property which can be achieved by pure extensions of all extensions of a condition can be
achieved for `2 ^ n` pieces of an `n`-extension, where every further extension is compatible with
one of the pieces. So Mathias forcing satisfies Axiom A and is proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t v A B C D X Y a p q r k m : ZFSet.{u}}

omit [TransitiveModel N] in
/-- A term that is excluded by the stem may be removed. -/
theorem Node.of_insert (hs : s ∈ finSeqs ZFSet.omega) (hC : C ⊆ ZFSet.omega)
    (ha : a ∈ ZFSet.omega) (hsa : ¬ Above s a) (h : Node s (insert a C) t) : Node s C t := by
  have hB : insert a C ⊆ ZFSet.omega := fun k hk ↦
    (ZFSet.mem_insert_iff.mp hk).elim (fun h ↦ h ▸ ha) fun h ↦ hC h
  refine (h.of_subset hs hB .base h.subset).mono fun k hk ↦ ?_
  obtain ⟨h1, h2⟩ := mem_tail.mp hk
  exact (ZFSet.mem_insert_iff.mp h1).resolve_left fun h ↦ hsa (h ▸ h2)

/-- A number is not above a sequence of which it is a term. -/
theorem not_above_snoc : ¬ Above (snoc s a) a := fun h ↦
  ZFSet.mem_irrefl _ (above_snoc_iff.mp h).2

/-- A member of `A` outside `B` below `k` gives one more member of `A` below `k`. -/
theorem keeps_succ {n : ℕ} (hA : A ⊆ ZFSet.omega) (hBA : B ⊆ A) (haA : a ∈ A) (haB : a ∉ B)
    (hk : k ∈ A) (hak : a ∈ k) (h : HasBelow (zfNat n) B k) : HasBelow (zfNat (n + 1)) A k := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (hA hk)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hA haA)
  exact hasBelow_iff.mpr ((Nat.succ_le_succ (hasBelow_iff.mp h)).trans
    (cnt_lt hBA haA haB (zfNat_mem_iff.mp hak)))

/-- The number of pieces doubles with each level. -/
def piecesEquiv (n : ℕ) : Fin (2 ^ (n + 1)) ≃ Fin (2 ^ n) ⊕ Fin (2 ^ n) :=
  (finCongr (by rw [pow_succ]; omega)).trans finSumFinEquiv.symm

/-- A property achieved by pure extensions holds for finitely many pieces of an `n`-extension.
The parameter `i` may increase finitely often. -/
theorem keep_pieces {ι : Type*} [Preorder ι] {P : ι → ZFSet.{u} → Prop}
    (hm : ∀ i j p, i ≤ j → P i p → P j p) (n : ℕ) {s A : ZFSet.{u}} (h : Cond N s A)
    (hP : ∀ i t X, Node s A t → Cond N t X → X ⊆ A → ∃ j ≥ i, ∃ Y, Cond N t Y ∧ Y ⊆ X ∧
      P j (code t Y)) (i : ι) :
    ∃ j ≥ i, ∃ B, Cond N s B ∧ B ⊆ A ∧ Keeps (zfNat n) A B ∧ ∃ F : Fin (2 ^ n) → ZFSet.{u},
      (∀ k, P j (F k)) ∧ ∀ r, (mathiasPoset N).Le r (code s B) →
        ∃ r', (mathiasPoset N).Le r' r ∧ ∃ k, (mathiasPoset N).Le r' (F k) := by
  induction n generalizing s A i with
  | zero =>
    obtain ⟨j, hj, B, hB, hBA, hPB⟩ := hP i s A .base h fun _ h ↦ h
    refine ⟨j, hj, B, hB, hBA, fun k _ _ ↦ ?_, fun _ ↦ code s B, fun _ ↦ hPB, fun r hr ↦
      ⟨r, .refl hr.mem_left, 0, hr⟩⟩
    exact ⟨∅, empty_mem_finSeqs_omega, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim, fun v hv ↦ by
        obtain ⟨_, h⟩ := mem_ran.mp hv
        exact (ZFSet.notMem_empty _ h).elim⟩
  | succ n ih =>
    obtain ⟨a₀, ha₀⟩ := nonempty_of_inf h.inf
    obtain ⟨a, haA, hal⟩ := exists_least h.inf.1 ha₀
    have hao := h.inf.1 haA
    have hna : Node s A (snoc s a) := .step .base haA (h.above a haA)
    have hc := h.node hna
    let A' := tail (snoc s a) A
    have hA'A : A' ⊆ A := tail_subset _ _
    have hA' {k} (hk : k ∈ A) (hka : k ≠ a) : k ∈ A' := mem_tail.mpr ⟨hk, above_snoc_iff.mpr
      ⟨h.above k hk, (hal k hk).resolve_left fun h ↦ hka h.symm⟩⟩
    have haA' {k} (hk : k ∈ A') : a ∈ k := (above_snoc_iff.mp (mem_tail.mp hk).2).2
    have hs' : Cond N s A' := h.shrink hc.mem hc.inf hA'A
    obtain ⟨j₁, hj₁, B₁, hB₁, hBA₁, hk₁, F₁, hF₁, hr₁⟩ := ih hs' (fun i t X ht hX hXA ↦
      hP i t X (ht.mono hA'A) hX fun _ h ↦ hA'A (hXA h)) i
    have hc₁ : Cond N (snoc s a) B₁ := hc.shrink hB₁.mem hB₁.inf hBA₁
    obtain ⟨j₂, hj₂, B₂, hB₂, hBA₂, hk₂, F₂, hF₂, hr₂⟩ := ih hc₁ (fun i t X ht hX hXA ↦
      hP i t X (hna.trans ht fun _ h ↦ hA'A (hBA₁ h)) hX
        fun _ h ↦ hA'A (hBA₁ (hXA h))) j₁
    have hBA : insert a B₂ ⊆ A := fun k hk ↦ (ZFSet.mem_insert_iff.mp hk).elim
      (fun h ↦ h ▸ haA) fun h ↦ hA'A (hBA₁ (hBA₂ h))
    have hB : Cond N s (insert a B₂) := h.shrink (insert_mem (trans h.mem haA) hB₂.mem)
      ⟨fun _ h' ↦ h.inf.1 (hBA h'), fun n hn ↦
        let ⟨k, hk, hnk⟩ := hB₂.inf.2 n hn
        ⟨k, ZFSet.mem_insert_iff.mpr (.inr hk), hnk⟩⟩ hBA
    have hs₂ : Cond N s B₂ := hB₁.shrink hB₂.mem hB₂.inf hBA₂
    refine ⟨j₂, hj₁.trans hj₂, _, hB, hBA, fun k hk hkB ↦ ?_,
      fun k ↦ (piecesEquiv n k).elim F₁ F₂, fun k ↦ ?_, fun r hr ↦ ?_⟩
    · have hkA' := hA' hk fun h ↦ hkB (ZFSet.mem_insert_iff.mpr (.inl h))
      have ha' : a ∉ A' := fun h ↦ ZFSet.mem_irrefl _ (haA' h)
      by_cases hkB₁ : k ∈ B₁
      · exact keeps_succ h.inf.1 (fun _ h ↦ hA'A (hBA₁ h)) haA (fun h ↦ ha' (hBA₁ h)) hk
          (haA' hkA') (hk₂ k hkB₁ fun h ↦ hkB (ZFSet.mem_insert_iff.mpr (.inr h)))
      · exact keeps_succ h.inf.1 hA'A haA ha' hk (haA' hkA') (hk₁ k hkA' hkB₁)
    · beta_reduce
      cases piecesEquiv n k with
      | inl k => exact hm _ _ _ hj₂ (hF₁ k)
      | inr k => exact hF₂ k
    obtain ⟨t, X, hX, rfl, ht, hXB⟩ := cond_of_le hB hr
    have hl₁ {t Y} (hY : Cond N t Y) (hn : Node s B₂ t) (hYB : Y ⊆ B₂)
        (hle : (mathiasPoset N).Le (code t Y) (code t X)) :
        ∃ r', (mathiasPoset N).Le r' (code t X) ∧
          ∃ k, (mathiasPoset N).Le r' ((piecesEquiv n k).elim F₁ F₂) := by
      obtain ⟨r', h1, k, h2⟩ := hr₁ _ (code_le_code hB₁ hY (hn.mono hBA₂)
        fun _ h ↦ hBA₂ (hYB h))
      refine ⟨r', h1.trans hle, (piecesEquiv n).symm (.inl k), ?_⟩
      rw [Equiv.apply_symm_apply]
      exact h2
    have hXs {u} (hu : u ⊆ t) (hua : ¬ Above u a) : X ⊆ B₂ := fun k hk ↦
      (ZFSet.mem_insert_iff.mp (hXB hk)).resolve_left fun he ↦ hua fun v hv ↦ by
        obtain ⟨b, hb⟩ := mem_ran.mp hv
        exact he ▸ hX.above k hk v (mem_ran.mpr ⟨b, hu hb⟩)
    have hBo := hB₂.inf.1
    rcases ht.eq_or_first with rfl | ⟨k, hk, hka, ht'⟩
    · have hY : Cond N t (tail (snoc t a) X) := hX.shrink
        (tail_mem (extBin_mem (trans (finSeqs_mem_of_mem omega_mem) h.seq) (trans h.mem haA))
          hX.mem) (inf_tail hc.seq hc.incr hX.inf) (tail_subset _ _)
      refine hl₁ hY .base (fun k hk ↦ ?_) (hX.le_shrink hY (tail_subset _ _))
      obtain ⟨h1, h2⟩ := mem_tail.mp hk
      exact (ZFSet.mem_insert_iff.mp (hXB h1)).resolve_left fun he ↦ not_above_snoc (he ▸ h2)
    · rcases ZFSet.mem_insert_iff.mp hk with rfl | hk'
      · have hn := ht'.of_insert hc.seq hBo hao not_above_snoc
        obtain ⟨r', h1, k, h2⟩ := hr₂ _ (code_le_code hB₂ hX hn
          (hXs ht'.subset not_above_snoc))
        refine ⟨r', h1, (piecesEquiv n).symm (.inr k), ?_⟩
        beta_reduce
        rw [Equiv.apply_symm_apply]
        exact h2
      · have hak := haA' (hBA₁ (hBA₂ hk'))
        have hna' : ¬ Above (snoc s k) a := fun h ↦
          ZFSet.mem_asymm hak (above_snoc_iff.mp h).2
        have hn := ht'.of_insert (snoc_mem_finSeqs h.seq (hBo hk')) hBo hao hna'
        exact hl₁ hX ((Node.step .base hk' hka).trans hn fun _ h ↦ h) (hXs ht'.subset hna')
          (.refl (code_mem_P hX))

/-- The members of `W` compatible with `p`. -/
noncomputable def compatible (N : Set ZFSet.{u}) [TransitiveModel N] (W p : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun a ↦ (mathiasPoset N).Compat p a) W

/-- The set of members compatible with a condition belongs to the model. -/
theorem compatible_mem {W : ZFSet.{u}} (hW : W ∈ N) (hp : p ∈ (mathiasPoset N).P) :
    compatible N W p ∈ N :=
  sep_mem_of_definable ((((mathiasPoset N).delta0_compat 0 1).toDefinable.spec
    (trans (mathiasPoset N).P_mem hp)).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hW

omit [TransitiveModel N] in
/-- A finite union of countable sets of the model is countable in the model. -/
theorem exists_countable_cover [TransitiveModel N] {m : ℕ} (C : Fin m → ZFSet.{u})
    (h : ∀ k, C k ∈ N) (hc : ∀ k, IsCountableIn N (C k)) :
    ∃ U ∈ N, IsCountableIn N U ∧ ∀ k, C k ⊆ U := by
  induction m with
  | zero => exact ⟨∅, empty_mem N, isCountableIn_empty, fun k ↦ k.elim0⟩
  | succ m ih =>
    obtain ⟨U, hU, hUc, hs⟩ := ih (fun k ↦ C k.castSucc) (fun _ ↦ h _) fun _ ↦ hc _
    refine ⟨U ∪ C (Fin.last m), union_mem hU (h _), isCountableIn_union hU (h _) hUc (hc _), ?_⟩
    refine Fin.lastCases (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
      fun k _ h ↦ ZFSet.mem_union.mpr (.inl (hs k h))

/-- Few members of an antichain are compatible with a suitable `n`-extension. -/
theorem axiomA_compat {W : ZFSet.{u}} (hp : p ∈ (mathiasPoset N).P) (n : ℕ) (hW : W ∈ N)
    (ha : (mathiasPoset N).IsAntichain W) :
    ∃ q ∈ (mathiasPoset N).P, LeAt N (zfNat n) q p ∧ IsCountableIn N (compatible N W q) := by
  obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
  obtain ⟨-, -, B, hB, hBA, hk, F, hF, hr⟩ := keep_pieces (ι := Unit)
    (P := fun _ q ↦ q ∈ (mathiasPoset N).P ∧ IsCountableIn N (compatible N W q))
    (fun _ _ _ _ h ↦ h) n h (fun _ t X _ hX _ ↦
      let ⟨Y, hY, hYX, hc⟩ := exists_countable hX hW ha
      ⟨(), le_refl _, Y, hY, hYX, code_mem_P hY, hc⟩) ()
  have hBP := code_mem_P hB
  refine ⟨_, hBP, (leAt_code_iff h hB).mpr ⟨hBA, hk⟩, ?_⟩
  obtain ⟨U, hU, hUc, hs⟩ := exists_countable_cover (fun k ↦ compatible N W (F k))
    (fun k ↦ compatible_mem hW (hF k).1) fun k ↦ (hF k).2
  refine isCountableIn_of_subset (compatible_mem hW hBP) hU (fun a haC ↦ ?_) hUc
  obtain ⟨haW, r, -, h1, h2⟩ := ZFSet.mem_sep.mp haC
  obtain ⟨r', h3, k, h4⟩ := hr r h1
  exact hs k (ZFSet.mem_sep.mpr ⟨haW, r', h3.mem_left, h4, h3.trans h2⟩)

/-- An `n`-extension meets at most `2 ^ n` colours and countably many members of a predense
antichain. -/
theorem narrow {W : ZFSet.{u}} (hp : p ∈ (mathiasPoset N).P) (n : ℕ) (hW : W ∈ N)
    (ha : (mathiasPoset N).IsAntichain W) (hd : IsPredenseBelow (mathiasPoset N) W p)
    {ι : Type*} [Finite ι] (E : ι → ZFSet.{u}) (hE : ∀ i, E i ∈ N) (hEW : ∀ i, E i ⊆ W)
    (hcov : ∀ a ∈ W, ∃ i, a ∈ E i) :
    ∃ q, LeAt N (zfNat n) q p ∧ ∃ C ∈ N, IsCountableIn N C ∧ ∃ f : Fin (2 ^ n) → ι,
      ∀ a ∈ W, (mathiasPoset N).Compat q a → a ∈ C ∧ ∃ j, a ∈ E (f j) := by
  obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
  obtain ⟨-, -, B, hB, hBA, hk, F, hF, hr⟩ := keep_pieces (ι := Unit)
    (P := fun _ q ↦ (q ∈ (mathiasPoset N).P ∧ IsCountableIn N (compatible N W q)) ∧
      ∃ i, ∀ a ∈ W, (mathiasPoset N).Compat q a → a ∈ E i)
    (fun _ _ _ _ h ↦ h) n h (fun _ t X ht hX hXA ↦ by
      obtain ⟨Y, hY, hYX, i, hi⟩ := exists_colour hX ha
        (predense_mono _ hd (code_le_code h hX ht hXA)) E hE hEW hcov
      obtain ⟨Z, hZ, hZY, hc⟩ := exists_countable hY hW ha
      exact ⟨(), le_refl _, Z, hZ, fun _ h ↦ hYX (hZY h), ⟨code_mem_P hZ, hc⟩, i,
        fun a haW ⟨r, hr, h1, h2⟩ ↦ hi a haW ⟨r, hr, h1.trans (hY.le_shrink hZ hZY), h2⟩⟩) ()
  obtain ⟨U, hU, hUc, hs⟩ := exists_countable_cover (fun k ↦ compatible N W (F k))
    (fun k ↦ compatible_mem hW (hF k).1.1) fun k ↦ (hF k).1.2
  choose f hf using fun k ↦ (hF k).2
  refine ⟨_, (leAt_code_iff h hB).mpr ⟨hBA, hk⟩, U, hU, hUc, f, fun a haW ⟨r, _, h1, h2⟩ ↦ ?_⟩
  obtain ⟨r', h3, k, h4⟩ := hr r h1
  have hc : (mathiasPoset N).Compat (F k) a := ⟨r', h3.mem_left, h4, h3.trans h2⟩
  exact ⟨hs k (ZFSet.mem_sep.mpr ⟨haW, hc⟩), k, hf k a haW hc⟩

/-- The pairs in the `n`-th fusion order. -/
noncomputable def leAtSet (N : Set ZFSet.{u}) [TransitiveModel N] (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q p, z = ZFSet.pair q p ∧
    LeAtOn q p ZFSet.omega (finSeqs ZFSet.omega) n) (mathiasPoset N).le

/-- The members of the set coding a fusion order. -/
theorem pair_mem_leAtSet {n : ZFSet.{u}} : ZFSet.pair q p ∈ leAtSet N n ↔ LeAt N n q p := by
  have hP := (mathiasPoset N).P_mem
  rw [leAtSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨h, _, _, he, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have h : (mathiasPoset N).Le q p := h
    exact (leAtOn_iff (trans hP h.mem_left) (trans hP h.mem_right)).mp h'
  · intro h
    exact ⟨h.le, _, _, rfl, (leAtOn_iff (trans hP h.le.mem_left)
      (trans hP h.le.mem_right)).mpr h⟩

/-- The fusion orders form a sequence in the model. -/
theorem exists_leSeq : ∃ S ∈ N, ZFSet.IsFunc ZFSet.omega (powersetIn N (mathiasPoset N).le) S ∧
    ∀ n ∈ ZFSet.omega, apply S n = leAtSet N n := by
  let L := (mathiasPoset N).le
  let E := powersetIn N L
  have hL : L ∈ N := (mathiasPoset N).le_mem
  have hE : E ∈ N := powersetIn_mem hL
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hset {n} (hn : n ∈ N) : leAtSet N n ∈ N := sep_mem_of_definable
    ((((((PureDelta0.bex_pair 3 (delta0_leAtOn 1 0 2 3 4)).toDefinablePred.spec omega_mem).spec
      hF).spec hn)).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hL
  have hR : Definable2 N (fun n X ↦ X = leAtSet N n) := by
    refine (((((PureDelta0.ball 4 ((PureDelta0.mem 0 3).and (PureDelta0.bex_pair 0
      (delta0_leAtOn 1 0 3 4 6)))).and (PureDelta0.ball 2 ((PureDelta0.bex_pair 0
        (delta0_leAtOn 1 0 3 4 6)).imp (PureDelta0.mem 0 5)))).toDefinablePred (M := N)).spec
          omega_mem).spec hF |>.spec hL).of_iff fun ρ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun h ↦ ZFSet.ext fun y ↦ ⟨fun hy ↦ ZFSet.mem_sep.mpr (h.1 y hy),
      fun hy ↦ h.2 y (ZFSet.mem_sep.mp hy).1 (ZFSet.mem_sep.mp hy).2⟩, fun h ↦ h ▸
        ⟨fun y hy ↦ ZFSet.mem_sep.mp hy, fun y h1 h2 ↦ ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩⟩
  obtain ⟨S, hS, hf, hr⟩ := Singular.select_rel omega_mem hE hR fun n hn ↦
    ⟨_, (mem_powersetIn hL).mpr ⟨hset (trans omega_mem hn), ZFSet.sep_subset⟩, rfl⟩
  exact ⟨S, hS, hf, fun n hn ↦ hr _ _ (pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hn))⟩

/-- Mathias forcing satisfies Axiom A. -/
theorem isAxiomA : IsAxiomAIn N (mathiasPoset N) := by
  obtain ⟨S, hS, hf, he⟩ := exists_leSeq (N := N)
  refine ⟨S, hS, isFunction_of_isFunc hf, dom_eq_of_isFunc hf, ?_, ?_, ?_⟩
  · intro n hn
    rw [he n hn, he _ (ZFSet.omega_succ hn)]
    simp only [pair_mem_leAtSet]
    exact ⟨fun _ h ↦ (mathiasPoset N).le_subset (ZFSet.sep_subset h), fun _ h ↦ .refl h,
      fun _ _ _ h h' ↦ h.trans h', fun _ _ h ↦ h.le,
      fun _ _ h ↦ h.mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
  · intro r hr hr' hd
    obtain ⟨q, hq, h⟩ := fusion_bound hr hr' fun n hn ↦ by
      have hl := hd n hn
      rwa [he n hn, pair_mem_leAtSet] at hl
    exact ⟨q, hq, fun n hn ↦ by rw [he n hn, pair_mem_leAtSet]; exact h n hn⟩
  · intro p hp n hn W hW ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨q, hq, hl, hc⟩ := axiomA_compat hp m hW ha
    exact ⟨q, hq, by rw [he _ hn, pair_mem_leAtSet]; exact hl, hc⟩

end TopologyByExample.Forcing.Mathias

/-- Mathias forcing is proper. -/
theorem TopologyByExample.Forcing.mathiasPoset_isProper {N : Set ZFSet.{u}} [TransitiveModel N] :
    IsProperIn N (mathiasPoset N) := isProperIn_of_isAxiomA _ Mathias.isAxiomA
