/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Mostowski
public import TopologyByExample.Forcing.Satisfaction.InModel

/-!
# Skolem hulls

The Skolem hull of a subset `X` of a set `A` with a strict well-order `R`: the closure of `X` under
least witnesses for all formulas. By the Tarski–Vaught criterion it is an elementary substructure of
`A`. If `A`, `R` and `X` belong to a transitive model of ZFC, then so does the hull, and it is
definable from `X` there.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- One-step Skolem hull inside `(A, R)` (with `F = finSeqs A`, `S = satRel A`):
adds to `Y` every `R`-least witness `x ∈ A` of an existential formula with parameters in `Y`. -/
def skolemStep (A R F S Y : ZFSet.{u}) : ZFSet.{u} :=
  Y ∪ ZFSet.sep (fun x =>
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Y) ∧
      (∃ s' ∈ F, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ S) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ F, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ S)) A

theorem pureDelta0_skolemStep_elem :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=A, 2=R, 3=F, 4=S, 5=Y, 6=C, 7=w`
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ ρ 5) ∧
        (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
        (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
          ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
  PureDelta0.bex 6 (PureDelta0.bex 4
    ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
      ((PureDelta0.bex 5 ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
       (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
        (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
          (PureDelta0.pair_mem 3 0 8).not)))))))

theorem skolemStep_mem {A R Y : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hYM : Y ∈ M) :
    skolemStep A R (finSeqs A) (satRel A) Y ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM := finSeqs_mem_of_mem hAM
  have hSM := satRel_mem hAM
  have hD1 := pureDelta0_skolemStep_elem.toDefinable1 (M := M)
    [A, R, finSeqs A, satRel A, Y, codedFormulas, ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.union_mem hYM
    (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM)

/-- Iteration step for `skolemHull`: for `X ⊆ A`, `H_0 = X` and `H_{n+1} = skolemStep H_n`. -/
def skolemRecStep (A R F S X : ZFSet.{u}) (k r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x =>
    (k = ∅ ∧ x ∈ X) ∨
    (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran r, ZFSet.pair m Y ∈ r ∧
      (x ∈ Y ∨
       (∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
         (∃ s' ∈ F, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ S) ∧
         (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
           ∀ s' ∈ F, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ S))))) A

/-- The `ω`-step Skolem hull `skolemHull A R X = ⋃_{n ∈ ω} H_n` inside `(A, R)`. -/
def skolemHull (A R X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ran (wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}))

theorem pureDelta0_skolemRecStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=k, 2=r, 3=A, 4=R, 5=F, 6=S, 7=X, 8=C, 9=w`
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨
         (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
           (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
           (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
             ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
  let shift : ℕ → ℕ
    | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
  exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
    (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
      (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        ((PureDelta0.mem 2 0).or (pureDelta0_skolemStep_elem.reindex shift))))))

theorem skolemRecStep_wfRec_zero {A R X : ZFSet.{u}} (hXA : X ⊆ A) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} 0) = X := by
  rw [wfRec_eq]; ext x
  simp only [skolemRecStep, ZFSet.mem_sep, zfNat]
  constructor
  · rintro ⟨_, ⟨_, hxX⟩ | ⟨m, hm, _⟩⟩
    · exact hxX
    · exact (ZFSet.notMem_empty _ hm).elim
  · intro hxX; exact ⟨hXA hxX, Or.inl ⟨trivial, hxX⟩⟩

theorem skolemRecStep_wfRec_succ {A R X : ZFSet.{u}} (n : ℕ) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} (n + 1)) =
      skolemStep A R (finSeqs A) (satRel A)
        (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) := by
  have hSubA : ∀ k : ℕ, wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} k) ⊆ A := by
    intro k; rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
  rw [wfRec_eq]; ext x
  simp only [skolemRecStep, skolemStep, ZFSet.mem_sep, ZFSet.mem_union]
  constructor
  · rintro ⟨hxA, ⟨h0, _⟩ | ⟨m, hmn, hmeq, Y, _, hmY, hOr⟩⟩
    · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert (zfNat n) (zfNat n))).elim
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hmn (zfNat_mem_omega (n + 1)))
      have hkn : k = n := Nat.succ.inj (zfNat_injective hmeq.symm)
      subst hkn
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases hOr with hxY | hWit
      · exact Or.inl hxY
      · exact Or.inr ⟨hxA, hWit⟩
  · rintro (hxY | ⟨hxA, hWit⟩)
    · refine ⟨hSubA n hxY, Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, _,
        mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩, Or.inl hxY⟩⟩
    · refine ⟨hxA, Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, _,
        mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩, Or.inr hWit⟩⟩

theorem skolemHull_mem_iff {A R X x : ZFSet.{u}} :
    x ∈ skolemHull A R X ↔
      ∃ n : ℕ, x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) := by
  simp only [skolemHull, ZFSet.mem_sUnion, mem_ran, mem_wfRecGraph]
  constructor
  · rintro ⟨Y, ⟨k, k', hk'W, hp⟩, hxY⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'W
    exact ⟨n, hxY⟩
  · rintro ⟨n, hx⟩
    exact ⟨_, ⟨_, _, zfNat_mem_omega n, rfl⟩, hx⟩

theorem skolemHull_stage_mono {A R X : ZFSet.{u}} {m n : ℕ} (hmn : m ≤ n) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} m) ⊆
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) := by
  induction hmn with
  | refl => exact fun _ h => h
  | step _ ih =>
    intro x hx
    rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union]
    exact Or.inl (ih hx)

theorem skolemHull_mem {A R X : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) :
    skolemHull A R X ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM := finSeqs_mem_of_mem hAM
  have hSM := satRel_mem hAM
  let l := [A, R, finSeqs A, satRel A, X, codedFormulas, ZFSet.omega]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemRecStep hAM l hl
  exact TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem hGM hGDef hW))

theorem skolemHull_subset_base {A R X : ZFSet.{u}} (hXA : X ⊆ A) : X ⊆ skolemHull A R X :=
  fun _ hx => skolemHull_mem_iff.mpr ⟨0, (skolemRecStep_wfRec_zero hXA).symm ▸ hx⟩

theorem skolemHull_subset_ambient {A R X : ZFSet.{u}} : skolemHull A R X ⊆ A := by
  intro x hx
  obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx
  rw [wfRec_eq] at hxn; exact (ZFSet.mem_sep.mp hxn).1

theorem skolemStep_mono {A R F S Y₁ Y₂ : ZFSet.{u}} (h : Y₁ ⊆ Y₂) :
    skolemStep A R F S Y₁ ⊆ skolemStep A R F S Y₂ := by
  intro x hx
  simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep] at hx ⊢
  rcases hx with hx | ⟨hxA, c, hc, s, hs, hRange, hEx, hMin⟩
  · exact Or.inl (h hx)
  · refine Or.inr ⟨hxA, c, hc, s, hs, fun p hp => ?_, hEx, hMin⟩
    obtain ⟨k, v, hpEq, hv⟩ := hRange p hp
    exact ⟨k, v, hpEq, h hv⟩

theorem skolemHull_mono {A R X₁ X₂ : ZFSet.{u}} (hX₁A : X₁ ⊆ A) (hX₂A : X₂ ⊆ A)
    (h : X₁ ⊆ X₂) : skolemHull A R X₁ ⊆ skolemHull A R X₂ := by
  have hStage : ∀ n : ℕ,
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₁) (zfNat.{u} n) ⊆
        wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₂) (zfNat.{u} n) := by
    intro n; induction n with
    | zero => rw [skolemRecStep_wfRec_zero hX₁A, skolemRecStep_wfRec_zero hX₂A]; exact h
    | succ n ih =>
      rw [skolemRecStep_wfRec_succ, skolemRecStep_wfRec_succ]
      exact skolemStep_mono ih
  intro x hx
  obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx
  exact skolemHull_mem_iff.mpr ⟨n, hStage n hxn⟩

/-- Every finite sequence with values in `skolemHull A R X` has all its values in a single
finite stage `H_N`. -/
theorem skolemHull_finSeq_bounded {A R X s : ZFSet.{u}}
    {n : ℕ} (hsF : ZFSet.IsFunc (zfNat.{u} n) (skolemHull A R X) s) :
    ∃ N : ℕ, ∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧
      v ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} N) := by
  induction n generalizing s with
  | zero =>
    refine ⟨0, fun p hp => ?_⟩
    obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
    exact (ZFSet.notMem_empty _ hk).elim
  | succ n ih =>
    let s' := restrict s (zfNat.{u} n)
    have hs'F : ZFSet.IsFunc (zfNat.{u} n) (skolemHull A R X) s' := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨hps, j, hjn, v, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hjn, (ZFSet.pair_mem_prod.mp (hsF.1 hps)).2⟩
      · obtain ⟨v, hkv, hvU⟩ := hsF.2 k (ZFSet.mem_insert_of_mem _ hk)
        exact ⟨v, mem_restrict.mpr ⟨hkv, k, hk, v, rfl⟩,
          fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
    obtain ⟨N₁, hN₁⟩ := ih hs'F
    obtain ⟨a, hna, haU⟩ := hsF.2 (zfNat n) (ZFSet.mem_insert _ _)
    obtain ⟨N₂, hN₂⟩ := skolemHull_mem_iff.mp (ZFSet.pair_mem_prod.mp (hsF.1 hna)).2
    refine ⟨max N₁ N₂, fun p hp => ?_⟩
    obtain ⟨k, hkn1, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
    rcases ZFSet.mem_insert_iff.mp hkn1 with rfl | hkn
    · rw [haU v hp]
      exact ⟨zfNat n, a, rfl, skolemHull_stage_mono (le_max_right N₁ N₂) hN₂⟩
    · obtain ⟨k', v', hp', hv'⟩ := hN₁ _ (mem_restrict.mpr ⟨hp, k, hkn, v, rfl⟩)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ⟨k, v, rfl, skolemHull_stage_mono (le_max_left N₁ N₂) hv'⟩

/-- Directed union continuity of `skolemHull`: if `{X_i | i ∈ I}` is a nonempty directed family
of subsets of `A`, then `skolemHull A R (⋃_i X_i) = ⋃_i skolemHull A R (X_i)`. -/
theorem skolemHull_directed_union {A R : ZFSet.{u}} {ι : Type*} [Nonempty ι]
    (X : ι → ZFSet.{u}) (hXA : ∀ i, X i ⊆ A)
    (hDir : ∀ i j : ι, ∃ k : ι, X i ⊆ X k ∧ X j ⊆ X k)
    {U : ZFSet.{u}} (hU : ∀ x, x ∈ U ↔ ∃ i : ι, x ∈ X i) :
    ∀ x, x ∈ skolemHull A R U ↔ ∃ i : ι, x ∈ skolemHull A R (X i) := by
  have hUA : U ⊆ A := fun x hx => let ⟨i, hxi⟩ := (hU x).mp hx; hXA i hxi
  have hStage : ∀ n : ℕ, ∀ x,
      x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) U) (zfNat.{u} n) →
        ∃ i : ι, x ∈ skolemHull A R (X i) := by
    intro n; induction n with
    | zero =>
      intro x hx
      rw [skolemRecStep_wfRec_zero hUA] at hx
      obtain ⟨i, hxi⟩ := (hU x).mp hx
      exact ⟨i, skolemHull_subset_base (hXA i) hxi⟩
    | succ n ih =>
      intro x hx
      rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep] at hx
      rcases hx with hx | ⟨hxA, c, hcC, s, hsF, hRange, hEx, hMin⟩
      · exact ih x hx
      · obtain ⟨len, hlenW, hsFunc⟩ := mem_finSeqs.mp hsF
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hlenW
        have hAll : ∃ i : ι, ∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ skolemHull A R (X i) := by
          clear hEx hMin hsF
          induction m generalizing s with
          | zero =>
            obtain ⟨i₀⟩ := ‹Nonempty ι›
            refine ⟨i₀, fun p hp => ?_⟩
            obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
            exact (ZFSet.notMem_empty _ hk).elim
          | succ m ihm =>
            let s' := restrict s (zfNat.{u} m)
            have hs'F : ZFSet.IsFunc (zfNat.{u} m) A s' := by
              refine ⟨fun p hp => ?_, fun k hk => ?_⟩
              · obtain ⟨hps, j, hjm, v, rfl⟩ := mem_restrict.mp hp
                exact ZFSet.pair_mem_prod.mpr ⟨hjm, (ZFSet.pair_mem_prod.mp (hsFunc.1 hps)).2⟩
              · obtain ⟨v, hkv, hvU⟩ := hsFunc.2 k (ZFSet.mem_insert_of_mem _ hk)
                exact ⟨v, mem_restrict.mpr ⟨hkv, k, hk, v, rfl⟩,
                  fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
            have hRange' : ∀ p ∈ s', ∃ k v, p = ZFSet.pair k v ∧
                v ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) U) (zfNat.{u} n) :=
              fun p hp => hRange p (mem_restrict.mp hp).1
            obtain ⟨i₁, hi₁⟩ := ihm s' hRange' (zfNat_mem_omega m) hs'F
            obtain ⟨a, hma, haU⟩ := hsFunc.2 (zfNat m) (ZFSet.mem_insert _ _)
            obtain ⟨_, _, hp', haStage⟩ := hRange _ hma
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨i₂, hi₂⟩ := ih a haStage
            obtain ⟨i, h1i, h2i⟩ := hDir i₁ i₂
            refine ⟨i, fun p hp => ?_⟩
            obtain ⟨k, hkm1, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
            rcases ZFSet.mem_insert_iff.mp hkm1 with rfl | hkm
            · rw [haU v hp]
              exact ⟨zfNat m, a, rfl, skolemHull_mono (hXA i₂) (hXA i) h2i hi₂⟩
            · obtain ⟨k', v', hp'', hv'⟩ := hi₁ _ (mem_restrict.mpr ⟨hp, k, hkm, v, rfl⟩)
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
              exact ⟨k, v, rfl, skolemHull_mono (hXA i₁) (hXA i) h1i hv'⟩
        obtain ⟨i, hi⟩ := hAll
        have hsH : ZFSet.IsFunc (zfNat.{u} m) (skolemHull A R (X i)) s :=
          ⟨fun p hp => by
            obtain ⟨k, hkm, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
            obtain ⟨_, _, hp', hv⟩ := hi (ZFSet.pair k v) hp
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
            exact ZFSet.pair_mem_prod.mpr ⟨hkm, hv⟩, hsFunc.2⟩
        obtain ⟨N, hN⟩ := skolemHull_finSeq_bounded hsH
        refine ⟨i, skolemHull_mem_iff.mpr ⟨N + 1, ?_⟩⟩
        rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
        exact Or.inr ⟨hxA, c, hcC, s, hsF, hN, hEx, hMin⟩
  intro x; constructor
  · intro hx; obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx; exact hStage n x hxn
  · rintro ⟨i, hxi⟩
    exact skolemHull_mono (hXA i) hUA (fun z hz => (hU z).mpr ⟨i, hz⟩) hxi

/-- **Tarski–Vaught Test for `skolemHull`**: if `R` is a strict well-order on `A` and `X ⊆ A`,
then `skolemHull A R X` is an elementary substructure of `A` for all `ZFFormula`s. -/
theorem skolemHull_realize_iff {A R X : ZFSet.{u}} (hWO : IsStrictWellOrder A R)
    (φ : ZFFormula) :
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ skolemHull A R X) →
      (Realize { z : ZFSet.{u} | z ∈ skolemHull A R X } φ ρ ↔
        Realize { z : ZFSet.{u} | z ∈ A } φ ρ) := by
  induction φ with
  | mem i j => intro _ _; rfl
  | eq i j => intro _ _; rfl
  | not ψ ih => intro ρ hρ; exact not_congr (ih ρ hρ)
  | and ψ₁ ψ₂ ih₁ ih₂ => intro ρ hρ; exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex ψ ih =>
    intro ρ hρ
    simp only [Realize, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, haH, hreal⟩
      exact ⟨a, skolemHull_subset_ambient haH, (ih _ (fun i => by
        cases i with | zero => exact haH | succ i => exact hρ i)).mp hreal⟩
    · rintro ⟨a₀, ha₀A, hreal₀⟩
      let m := ψ.freeBound
      let l : List ZFSet.{u} := List.ofFn (fun i : Fin m => ρ i.val)
      have hlH : ∀ z ∈ l, z ∈ skolemHull A R X := fun z hz => by
        obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hz; exact hρ i.val
      have hlA : ∀ z ∈ l, z ∈ A := fun z hz => skolemHull_subset_ambient (hlH z hz)
      -- Build the finite sequence `s : m → skolemHull A R X` with `s(i) = ρ i`.
      let s := ZFSet.sep (fun p => ∃ i : Fin m, p = ZFSet.pair (zfNat.{u} i.val) (ρ i.val))
        (ZFSet.prod (zfNat.{u} m) (skolemHull A R X))
      have hsH : ZFSet.IsFunc (zfNat.{u} m) (skolemHull A R X) s := by
        refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun k hk => ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega m))
        have hi : i < m := zfNat_mem_iff.mp hk
        refine ⟨ρ i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hρ i⟩, ⟨i, hi⟩, rfl⟩,
          fun v hv => ?_⟩
        obtain ⟨_, j, hp⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [zfNat_injective h1]
      have hsA : ZFSet.IsFunc (zfNat.{u} m) A s :=
        ⟨fun p hp => by
          obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsH.1 hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hk, skolemHull_subset_ambient hv⟩, hsH.2⟩
      have hsFin : s ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hsA⟩
      have hEnvEq : ∀ i < m, envOfFinSeq s i = ρ i := fun i hi => by
        have him : zfNat.{u} i ∈ zfNat.{u} m := zfNat_mem_iff.mpr hi
        have hmem : ZFSet.pair (zfNat.{u} i) (ρ i) ∈ s :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨him, hρ i⟩, ⟨i, hi⟩, rfl⟩
        unfold envOfFinSeq
        rw [dom_eq_of_isFunc hsA]
        split_ifs
        exact apply_eq_of_mem (isFunction_of_isFunc hsA) hmem
      have hCongr : ∀ a, Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a (envOfFinSeq s)) ↔
          Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a ρ) := fun a =>
        realize_congr fun i hi => by
          cases i with
          | zero => rfl
          | succ i => exact hEnvEq i (by omega)
      -- Pick the `R`-least `a ∈ A` satisfying `ψ` with `envCons a (envOfFinSeq s)`.
      let W : Set { x : ZFSet.{u} // x ∈ A } :=
        { a | Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a.val (envOfFinSeq s)) }
      have hWne : W.Nonempty := ⟨⟨a₀, ha₀A⟩, (hCongr a₀).mpr hreal₀⟩
      let aSub := hWO.2.2.2.2.min W hWne
      let a := aSub.val
      have haA : a ∈ A := aSub.property
      have haReal : Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a (envOfFinSeq s)) :=
        hWO.2.2.2.2.min_mem W hWne
      have haMin : ∀ x' ∈ A, Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons x' (envOfFinSeq s)) →
          ZFSet.pair x' a ∉ R := fun x' hx'A hreal' =>
        hWO.2.2.2.2.not_lt_min W (x := ⟨x', hx'A⟩) hreal'
      obtain ⟨N, hN⟩ := skolemHull_finSeq_bounded hsH
      have haH : a ∈ skolemHull A R X := by
        refine skolemHull_mem_iff.mpr ⟨N + 1, ?_⟩
        rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
        have hcs := consFinSeq_isConsFinSeq haA (zfNat_mem_omega m) hsA
        have hcsFin : consFinSeq a s ∈ finSeqs A := by
          obtain ⟨n', hn'W, _, hcsF, _, _⟩ := hcs
          obtain ⟨k', rfl⟩ := mem_omega_iff.mp hn'W
          exact mem_finSeqs.mpr ⟨zfNat (k' + 1), zfNat_mem_omega (k' + 1), hcsF⟩
        refine Or.inr ⟨haA, codeFormula ψ, codeFormula_mem_codedFormulas ψ, s, hsFin, hN,
          ⟨consFinSeq a s, hcsFin, hcs, (pair_mem_satRel hcsFin).mpr
            (by rw [envOfFinSeq_consFinSeq haA (zfNat_mem_omega m) hsA]; exact haReal)⟩,
          fun x' hx'A hx'a s' hs'Fin hcs' hsat' => ?_⟩
        have hs'Eq := isConsFinSeq_unique hcs'; subst hs'Eq
        have hreal' := (pair_mem_satRel hs'Fin).mp hsat'
        rw [envOfFinSeq_consFinSeq hx'A (zfNat_mem_omega m) hsA] at hreal'
        exact haMin x' hx'A hreal' hx'a
      refine ⟨a, haH, (ih _ (fun i => by
        cases i with | zero => exact haH | succ i => exact hρ i)).mpr ((hCongr a).mp haReal)⟩

/-- If `A` is transitive and `R` is a strict well-order on `A`, then `skolemHull A R X` is
extensional (when `X ⊆ A`). -/
theorem skolemHull_isExtensionalIn {A R X : ZFSet.{u}} (hTrans : ZFSet.IsTransitive A)
    (hWO : IsStrictWellOrder A R) :
    IsExtensionalIn { z : ZFSet.{u} | z ∈ skolemHull A R X } := by
  intro x hx y hy hiff
  have hxA : x ∈ A := skolemHull_subset_ambient hx
  have hyA : y ∈ A := skolemHull_subset_ambient hy
  -- Formula `∃ z, (z ∈ x ∧ z ∉ y) ∨ (z ∈ y ∧ z ∉ x)` is false in `H`, hence false in `A`.
  let diffForm : ZFFormula :=
    ZFFormula.ex
      (((ZFFormula.mem 0 1).and (ZFFormula.not (ZFFormula.mem 0 2))).or
        ((ZFFormula.mem 0 2).and (ZFFormula.not (ZFFormula.mem 0 1))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | _ => y
  have hρ : ∀ i, ρ i ∈ skolemHull A R X := fun i => by cases i <;> assumption
  have hNotH : ¬ Realize { z : ZFSet.{u} | z ∈ skolemHull A R X } diffForm ρ := by
    simp only [diffForm, realize_ex, realize_or, realize_and, realize_not, realize_mem,
      envCons_zero, envCons_succ, ρ, not_exists, not_and, Set.mem_ofPred_eq]
    intro z hzH hOr
    rcases hOr with ⟨hzx, hzy⟩ | ⟨hzy, hzx⟩
    · exact hzy ((hiff z hzH).mp hzx)
    · exact hzx ((hiff z hzH).mpr hzy)
  have hNotA : ¬ Realize { z : ZFSet.{u} | z ∈ A } diffForm ρ :=
    fun h => hNotH ((skolemHull_realize_iff hWO diffForm ρ hρ).mpr h)
  ext z
  by_contra hne
  apply hNotA
  simp only [diffForm, realize_ex, realize_or, realize_and, realize_not, realize_mem,
    envCons_zero, envCons_succ, ρ, Set.mem_ofPred_eq]
  by_cases hzx : z ∈ x
  · exact ⟨z, hTrans x hxA hzx, Or.inl ⟨hzx, fun hzy => hne (iff_of_true hzx hzy)⟩⟩
  · have hzy : z ∈ y := by tauto
    exact ⟨z, hTrans y hyA hzy, Or.inr ⟨hzy, hzx⟩⟩

/-- The Skolem hull is an element of the model: another name for `skolemHull_mem`. -/
theorem skolemHull_mem_general {A R X : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) : skolemHull A R X ∈ M :=
  skolemHull_mem hAM hRM hXM

/-- Helper: uniqueness of the Skolem recursion graph determines `skolemHull A R X`. -/
private theorem skolemHull_eq_of_graph {A R X Gr : ZFSet.{u}}
    (hFn : IsFunction Gr) (hDom : dom Gr = ZFSet.omega.{u})
    (hStep : ∀ k ∈ ZFSet.omega.{u}, ∀ Z ∈ ran Gr, ZFSet.pair k Z ∈ Gr →
      Z ⊆ A ∧
      ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ X) ∨
       (∃ m ∈ k, k = insert m m ∧ ∃ Z' ∈ ran Gr, ZFSet.pair m Z' ∈ Gr ∧
         ∀ x ∈ A, x ∈ Z ↔ (x ∈ Z' ∨
           ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
             (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Z') ∧
             (∃ s' ∈ finSeqs A,
               IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
             (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
               ∀ s' ∈ finSeqs A,
                 IsConsFinSeq ZFSet.omega.{u} A x' s s' → ZFSet.pair c s' ∉ satRel A)))))
    {H : ZFSet.{u}} (hSU1 : ∀ z ∈ H, ∃ Z ∈ ran Gr, z ∈ Z) (hSU2 : ∀ Z ∈ ran Gr, Z ⊆ H) :
    H = skolemHull A R X := by
  have hGrEq : ∀ n : ℕ, apply Gr (zfNat.{u} n) =
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) := by
    intro n; induction n with
    | zero =>
      have hpr := pair_apply_mem hFn (hDom.symm ▸ zfNat_mem_omega 0)
      obtain ⟨hSub, hOr⟩ := hStep _ (zfNat_mem_omega 0) _ (mem_ran.mpr ⟨_, hpr⟩) hpr
      rcases hOr with ⟨_, hIff⟩ | ⟨m, hm, _⟩
      · rw [wfRec_eq]; ext x
        simp only [skolemRecStep, ZFSet.mem_sep, zfNat]
        exact ⟨fun hx => ⟨hSub hx, Or.inl ⟨trivial, (hIff x (hSub hx)).mp hx⟩⟩,
          fun ⟨hxA, h⟩ => by
            rcases h with ⟨_, hxX⟩ | ⟨m, hm, _⟩
            · exact (hIff x hxA).mpr hxX
            · exact (ZFSet.notMem_empty _ hm).elim⟩
      · exact (ZFSet.notMem_empty _ hm).elim
    | succ n ih =>
      have hpr := pair_apply_mem hFn (hDom.symm ▸ zfNat_mem_omega (n + 1))
      obtain ⟨hSub, hOr⟩ := hStep _ (zfNat_mem_omega (n + 1)) _ (mem_ran.mpr ⟨_, hpr⟩) hpr
      rcases hOr with ⟨h0, _⟩ | ⟨m, hm, hmEq, Z', _, hmZ', hIff⟩
      · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert _ _)).elim
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (n + 1)))
        have hjn : j = n := Nat.succ.inj (zfNat_injective hmEq.symm)
        subst j
        have hZ'Eq : Z' = wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) :=
          (apply_eq_of_mem hFn hmZ').symm.trans ih
        subst hZ'Eq
        rw [skolemRecStep_wfRec_succ]; ext x
        simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
        constructor
        · intro hx
          rcases (hIff x (hSub hx)).mp hx with hx1 | hx2
          · exact Or.inl hx1
          · exact Or.inr ⟨hSub hx, hx2⟩
        · rintro (hx1 | ⟨hxA, hx2⟩)
          · have hSubPrev :
                wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) ⊆ A := by
              rw [wfRec_eq]; exact fun _ h => (ZFSet.mem_sep.mp h).1
            exact (hIff x (hSubPrev hx1)).mpr (Or.inl hx1)
          · exact (hIff x hxA).mpr (Or.inr hx2)
  ext x
  rw [skolemHull_mem_iff]
  constructor
  · intro hxH
    obtain ⟨Z, hZR, hxZ⟩ := hSU1 x hxH
    obtain ⟨k, hkZ⟩ := mem_ran.mp hZR
    have hkW : k ∈ ZFSet.omega.{u} := hDom ▸ mem_dom.mpr ⟨Z, hkZ⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
    have hZEq : Z = wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) :=
      (apply_eq_of_mem hFn hkZ).symm.trans (hGrEq n)
    exact ⟨n, hZEq ▸ hxZ⟩
  · rintro ⟨n, hxn⟩
    have hpr := pair_apply_mem hFn (hDom.symm ▸ zfNat_mem_omega n)
    exact hSU2 _ (mem_ran.mpr ⟨zfNat n, hpr⟩) ((hGrEq n).symm ▸ hxn)

/-- The function which takes `Y` to its Skolem hull in `(A, R)` is definable. -/
theorem definable2_skolemHull {A R : ZFSet.{u}} (hAM : A ∈ M) (hRM : R ∈ M) :
    Definable2 M (fun Y H => H = skolemHull A R Y) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hSM : satRel A ∈ M := satRel_mem hAM
  -- Express `Gr = wfRecGraph (skolemRecStep A R F S Y) ω` by a `PureDelta0` predicate in `(Gr, Y)`!
  have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=A, 2=R, 3=F, 4=S, 5=Y, 6=C, 7=w`
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
        (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
        (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
          ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
    PureDelta0.bex 6 (PureDelta0.bex 4
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
        ((PureDelta0.bex 5
            ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
         (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
          (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
            (PureDelta0.pair_mem 3 0 8).not)))))))
  -- `IsSkolemGraph(Gr, X, A, R, F, S, C, w)`:
  -- `IsFunction Gr ∧ dom Gr = w ∧
  --  (∀ k ∈ w, ∀ Z ∈ ran Gr, (k, Z) ∈ Gr → Z ⊆ A ∧
  --   ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ X) ∨
  --    (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran Gr, (m, Y) ∈ Gr ∧
  --      ∀ x ∈ A, x ∈ Z ↔ (x ∈ Y ∨ Wit(x, A, R, F, S, Y, C, w)))))`
  -- Indices: `0=Gr, 1=X, 2=A, 3=R, 4=F, 5=S, 6=C, 7=w`
  have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ k ∈ dom (ρ 0), k ∈ ρ 7) ∧ ∀ k ∈ ρ 7, k ∈ dom (ρ 0)) :=
    (PureDelta0.ball_dom 0 (PureDelta0.mem 0 8)).and (PureDelta0.ball 7 (PureDelta0.mem_dom 0 1))
  -- Inside `ball 7 (k)` (+1), `ball_ran 1 (Z)` (+2):
  -- `0=Z, 1=k, 2=Gr, 3=X, 4=A, 5=R, 6=F, 7=S, 8=C, 9=w`
  -- Inside `bex 1 (m)` (+3), `bex_ran 3 (Y)` (+4):
  -- `0=Y, 1=m, 2=Z, 3=k, 4=Gr, 5=X, 6=A, 7=R, 8=F, 9=S, 10=C, 11=w`
  -- Inside `ball 6 (x)` (+5):
  -- `0=x, 1=Y, 2=m, 3=Z, 4=k, 5=Gr, 6=X, 7=A, 8=R, 9=F, 10=S, 11=C, 12=w`
  let shW : ℕ → ℕ := fun | 0 => 0 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 10 | 5 => 1 | 6 => 11 | _ => 12
  have hStepChar : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 7, ∀ Z ∈ ran (ρ 0), ZFSet.pair k Z ∈ ρ 0 →
        Z ⊆ ρ 2 ∧
        ((k = ∅ ∧ ∀ x ∈ ρ 2, x ∈ Z ↔ x ∈ ρ 1) ∨
         (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran (ρ 0), ZFSet.pair m Y ∈ ρ 0 ∧
           ∀ x ∈ ρ 2, x ∈ Z ↔ (x ∈ Y ∨
             ∃ c ∈ ρ 6, ∃ s ∈ ρ 4, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x s s' ∧ ZFSet.pair c s' ∈ ρ 5) ∧
               (∀ x' ∈ ρ 2, ZFSet.pair x' x ∈ ρ 3 →
                 ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x' s s' → ZFSet.pair c s' ∉ ρ 5))))) :=
    PureDelta0.ball 7 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      ((PureDelta0.subset 0 4).and
        (((PureDelta0.isEmpty 1).and
            (PureDelta0.ball 4 ((PureDelta0.mem 0 1).iff (PureDelta0.mem 0 4)))).or
          (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
            (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.ball 6 ((PureDelta0.mem 0 3).iff
                ((PureDelta0.mem 0 1).or (hWit.reindex shW))))))))))))
  have hIsGr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsFunction (ρ 0) ∧ ((∀ k ∈ dom (ρ 0), k ∈ ρ 7) ∧ ∀ k ∈ ρ 7, k ∈ dom (ρ 0)) ∧
      (∀ k ∈ ρ 7, ∀ Z ∈ ran (ρ 0), ZFSet.pair k Z ∈ ρ 0 →
        Z ⊆ ρ 2 ∧
        ((k = ∅ ∧ ∀ x ∈ ρ 2, x ∈ Z ↔ x ∈ ρ 1) ∨
         (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran (ρ 0), ZFSet.pair m Y ∈ ρ 0 ∧
           ∀ x ∈ ρ 2, x ∈ Z ↔ (x ∈ Y ∨
             ∃ c ∈ ρ 6, ∃ s ∈ ρ 4, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x s s' ∧ ZFSet.pair c s' ∈ ρ 5) ∧
               (∀ x' ∈ ρ 2, ZFSet.pair x' x ∈ ρ 3 →
                 ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 2) x' s s' → ZFSet.pair c s' ∉ ρ 5)))))) :=
    (pureDelta0_isFunction 0).and (hDomEq.and hStepChar)
  have hIsSUnionRan : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=Gr, 1=H`
      (∀ z ∈ ρ 1, ∃ Y ∈ ran (ρ 0), z ∈ Y) ∧ ∀ Y ∈ ran (ρ 0), Y ⊆ ρ 1) :=
    (PureDelta0.ball 1 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball_ran 0 (PureDelta0.subset 0 2))
  -- Combine into `Definable2 M`: `∃ Gr ∈ M, IsSkolemGraph(Gr, Y, ...) ∧ H = ⋃₀ ran Gr`!
  -- `0=Gr, 1=Y, 2=H`
  have hGrPred : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧ dom (ρ 0) = ZFSet.omega.{u} ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ Z ∈ ran (ρ 0), ZFSet.pair k Z ∈ ρ 0 →
        Z ⊆ A ∧
        ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ ρ 1) ∨
         (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran (ρ 0), ZFSet.pair m Y ∈ ρ 0 ∧
           ∀ x ∈ A, x ∈ Z ↔ (x ∈ Y ∨
             ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
               (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ finSeqs A,
                 IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
               (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
                 ∀ s' ∈ finSeqs A,
                   IsConsFinSeq ZFSet.omega.{u} A x' s s' → ZFSet.pair c s' ∉ satRel A))))) := by
    have hD := (((((((hIsGr.toDefinablePred (M := M)).reindex
      (fun | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 4 | 4 => 3 | 5 => 2 | 6 => 1 | _ => 0)).spec hW).spec
      hC).spec hSM).spec hFM).spec hRM).spec hAM
    refine hD.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr ?_ Iff.rfl
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun k => ⟨h1 k, h2 k⟩,
      fun h => h ▸ ⟨fun _ hk => hk, fun _ hk => hk⟩⟩
  have hEx : Definable2 M (fun Y H => ∃ Gr ∈ M,
      (IsFunction Gr ∧ dom Gr = ZFSet.omega.{u} ∧
        ∀ k ∈ ZFSet.omega.{u}, ∀ Z ∈ ran Gr, ZFSet.pair k Z ∈ Gr →
          Z ⊆ A ∧
          ((k = ∅ ∧ ∀ x ∈ A, x ∈ Z ↔ x ∈ Y) ∨
           (∃ m ∈ k, k = insert m m ∧ ∃ Z' ∈ ran Gr, ZFSet.pair m Z' ∈ Gr ∧
             ∀ x ∈ A, x ∈ Z ↔ (x ∈ Z' ∨
               ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
                 (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Z') ∧
                 (∃ s' ∈ finSeqs A,
                   IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
                 (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
                   ∀ s' ∈ finSeqs A,
                     IsConsFinSeq ZFSet.omega.{u} A x' s s' → ZFSet.pair c s' ∉ satRel A))))) ∧
      ((∀ z ∈ H, ∃ Z ∈ ran Gr, z ∈ Z) ∧ ∀ Z ∈ ran Gr, Z ⊆ H)) :=
    DefinablePred.ex ((hGrPred.reindex (fun | 0 => 0 | _ => 1)).and
      ((hIsSUnionRan.toDefinablePred (M := M)).reindex (fun | 0 => 0 | _ => 2)))
  refine hEx.of_iff fun ρ hρ => ?_
  set X := ρ 0
  set H := ρ 1
  have hXM : X ∈ M := hρ 0
  constructor
  · rintro ⟨Gr, _, ⟨hFn, hDom, hStep⟩, hSU1, hSU2⟩
    exact skolemHull_eq_of_graph hFn hDom hStep hSU1 hSU2
  · intro hHEq
    let l := [A, R, finSeqs A, satRel A, X, codedFormulas.{u}, ZFSet.omega.{u}]
    have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemRecStep hAM l hl
    let Gr := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}
    have hGrM : Gr ∈ M := wfRecGraph_mem hGM hGDef hW
    have hGrFn : IsFunction Gr :=
      ⟨fun p hp => let ⟨k, _, hE⟩ := mem_wfRecGraph.mp hp; ⟨k, _, hE⟩,
       fun k v₁ v₂ h1 h2 => by
         obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1
         obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl⟩
    have hGrDom : dom Gr = ZFSet.omega.{u} := by
      ext k; rw [mem_dom]
      exact ⟨fun ⟨v, hkv⟩ =>
        let ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkv; (ZFSet.pair_inj.mp hp).1 ▸ hk',
        fun hk => ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩⟩⟩
    refine ⟨Gr, hGrM, ⟨hGrFn, hGrDom, fun k hkW Z _ hkZ => ?_⟩,
      fun z hz => ZFSet.mem_sUnion.mp (by rw [hHEq] at hz; exact hz),
      fun Z hZR z hz => by rw [hHEq]; exact ZFSet.mem_sUnion.mpr ⟨Z, hZR, hz⟩⟩
    obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hkZ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨fun x hx => by rw [wfRec_eq] at hx; exact (ZFSet.mem_sep.mp hx).1, ?_⟩
    cases n with
    | zero =>
      refine Or.inl ⟨rfl, fun x hxA => ?_⟩
      rw [wfRec_eq]; simp only [skolemRecStep, ZFSet.mem_sep, zfNat, hxA, true_and]
      exact ⟨fun h => h.elim id (fun ⟨m, hm, _⟩ => (ZFSet.notMem_empty _ hm).elim), Or.inl⟩
    | succ n =>
      refine Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl,
        wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat n),
        mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩, fun x hxA => ?_⟩
      rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep, and_iff_right hxA]

/-- The function which takes a subset `Y` of `A` to its Skolem hull is definable. -/
theorem definable2_subset_and_skolemHull {A R : ZFSet.{u}} (hAM : A ∈ M) (hRM : R ∈ M) :
    Definable2 M (fun Y H => Y ⊆ A ∧ H = skolemHull A R Y) :=
  ((Delta0Pred.subset TransitiveModel.trans TransitiveModel.nonempty 1 0).toDefinable.spec
    hAM).and (definable2_skolemHull hAM hRM)

end TopologyByExample.Forcing
