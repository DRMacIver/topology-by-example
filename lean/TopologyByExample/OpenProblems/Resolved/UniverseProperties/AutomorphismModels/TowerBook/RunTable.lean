/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.UniformStep
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Chain

/-!
# Tables of towers

A tower along a sequence of models is described by sets in the last model `W`: a table `C` of the
sets of numbers in the models of the sequence, a table `C'` of the subsets of `ω₁ × ω` in these
models, the automorphism `F`, the function `f` which gives the numbers of the models, and a set `u`
whose rows are the codes of the pairs of the tower. The description is given by one formula with
parameters in a ground model (`runData_def`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- The row with number `δ` of a set of pairs whose second components are codes. -/
@[expose] def rowOf (u δ : ZFSet.{u}) : Set (ℕ × ℕ) := {a | ZFSet.pair δ (en a) ∈ u}

/-- The value of the function `F` on the subsets of `ω` at the set `T`, as a formula in `W`. -/
@[expose] def valIn (W : Set ZFSet.{u}) (F : ZFSet.{u}) (T : Set ℕ) : Set ℕ :=
  {j | ∃ S : Set ℕ, FilterMiller.Real W S ∧ ZFSet.pair (st T) (st S) ∈ F ∧ j ∈ S}

/-- Some relation in `W` induces `F` on the subsets of `a`, as a formula in `W`. -/
@[expose] def IndIn (W : Set ZFSet.{u}) (F : ZFSet.{u}) (a : Set ℕ) : Prop :=
  ∃ h : Set (ℕ × ℕ), FilterMiller.Real W h ∧ (∀ l : ℕ, ∃ m : ℕ, ∀ j : ℕ, (l, j) ∈ h → j ≤ m) ∧
    ∀ Δ : Set ℕ, FilterMiller.Real W Δ → (∀ n : ℕ, n ∈ Δ → n ∈ a) →
      ∃ m : ℕ, ∀ j : ℕ, m ≤ j → ((∃ l : ℕ, l ∈ Δ ∧ (l, j) ∈ h) ↔ j ∈ valIn W F Δ)

/-- The code `g` in the model with number `a` describes the tower before the stage `δ`, and the pair
of the stage `δ` is generic. -/
structure StageData (W : Set ZFSet.{u}) (C C' u δ a : ZFSet.{u}) (g : Set (ℕ × ℕ × ℕ)) :
    Prop where
  code : ZFSet.pair a (st g) ∈ C
  tower : IsTower (range (stream g))
  hits : ∀ n : ℕ, (∀ k : ℕ, k ∉ (stream g n).1) ∨ ∃ γ ∈ δ,
    (∀ k : ℕ, k ∈ (stream g n).1 ↔ k ∈ (stream (copies (rowOf u γ)) 1).1) ∧
      ∀ k : ℕ, k ∈ (stream g n).2 ↔ k ∈ (stream (copies (rowOf u γ)) 1).2
  table : ∃ e ∈ W, ZFSet.pair a e ∈ C' ∧ (∀ γ ∈ δ, ∃ n : ℕ, ZFSet.pair γ (en n) ∈ e) ∧
    ∀ γ ∈ δ, ∀ n : ℕ, ZFSet.pair γ (en n) ∈ e →
      (∀ k : ℕ, k ∈ (stream g (n + 1)).1 ↔ k ∈ (stream (copies (rowOf u γ)) 1).1) ∧
        ∀ k : ℕ, k ∈ (stream g (n + 1)).2 ↔ k ∈ (stream (copies (rowOf u γ)) 1).2
  codes : Codes (part ℕ 1 (rowOf u δ)) (range (stream g))
  generic : ∀ D : Set Idx, FilterMiller.Real W D → ZFSet.pair a (st D) ∈ C →
    (∀ i : Idx, ∃ i' : Idx, i' ∈ D ∧ Extends (cond (stream g) i') (cond (stream g) i)) →
      ∀ σ : Finset ℕ, ∃ i : Idx, i ∈ D ∧
        Fits (cond (stream g) i) {n | ¬ (n ∈ part ℕ 1 (rowOf u δ) ↔ n ∈ σ)}

/-- The set `u` describes a tower along the models with the tables `C` and `C'`, with the
numbers of models given by `f`, which defeats all names. -/
structure RunData (W : Set ZFSet.{u}) (O C C' F f u : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc O O f
  lt : ∀ δ ∈ O, ∀ γ ∈ δ, ∀ a ∈ O, ∀ b ∈ O, ZFSet.pair γ a ∈ f → ZFSet.pair δ b ∈ f → a ∈ b
  above : ∀ δ ∈ O, ∀ a ∈ O, ZFSet.pair δ a ∈ f → δ ∈ a
  sub : ∀ δ ∈ O, ∀ γ ∈ δ, ∃ m : ℕ, ∀ n : ℕ, m ≤ n → n ∈ part ℕ 0 (rowOf u γ) →
    n ∈ part ℕ 0 (rowOf u δ)
  large : ∀ δ ∈ O, ¬ IndIn W F (part ℕ 0 (rowOf u δ))ᶜ
  stage : ∀ δ ∈ O, ∀ a ∈ O, ZFSet.pair δ a ∈ f → ∃ g : Set (ℕ × ℕ × ℕ), FilterMiller.Real W g ∧
    StageData W C C' u δ a g
  kills : ∀ y : Set (ℕ × ℕ), FilterMiller.Real W y → ∀ β ∈ O, ∃ δ ∈ O, β ∈ δ ∧ ∃ a ∈ O,
    ZFSet.pair δ a ∈ f ∧ ZFSet.pair a (st y) ∈ C ∧ ∃ g : Set (ℕ × ℕ × ℕ), FilterMiller.Real W g ∧
      StageData W C C' u δ a g ∧ (Valid g y → ∀ σ : Finset ℕ,
        ¬ ∃ m : ℕ, ∀ n : ℕ, m ≤ n →
          (n ∈ valIn W F (part ℕ 1 (rowOf u δ) ∩ part ℕ 0 (rowOf u δ)) ↔
            n ∈ (nameOf y).val (towerPoset (range (stream g)))
              {n | ¬ (n ∈ part ℕ 1 (rowOf u δ) ↔ n ∈ σ)} ∩ valIn W F (part ℕ 0 (rowOf u δ))))

namespace Unif

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem rowOf_sterm (i j : ℕ) : STerm M (fun _ ρ ↦ rowOf (ρ i) (ρ j)) :=
  pair_en (.var 0) (j + 1) (i + 1)

theorem pair_mem_def (i j k : ℕ) : UPred M (fun _ ρ ↦ ZFSet.pair (ρ i) (ρ j) ∈ ρ k) :=
  .of_pure nonempty (PureDelta0.pair_mem i j k).toPureFormula

theorem copies_sterm {y : UFun (Set (ℕ × ℕ))} (hy : STerm M y) :
    STerm M (fun N ρ ↦ copies (y N ρ)) :=
  .setOf (Term.mem (.snd (.var 0)) hy.shift)

theorem valIn_sterm {T : UFun (Set ℕ)} (hT : STerm M T) (i : ℕ) :
    STerm M (fun N ρ ↦ valIn N (ρ i) (T N ρ)) := by
  have h : UPred M (fun N ρ ↦ ∃ x ∈ N, (∀ y ∈ x, y ∈ (ZFSet.omega : ZFSet.{u})) ∧
      (∀ a : ℕ, a ∈ rd ℕ x ↔ a ∈ T N (fun n ↦ ρ (n + 1))) ∧
        ∃ S : Set ℕ, FilterMiller.Real N S ∧ ZFSet.pair x (st S) ∈ ρ (i + 1) ∧ de ℕ (ρ 0) ∈ S) :=
    .ex (.and (.ball nonempty 0 (.mem_const omega_mem 0)) (.and
      (all_coded (.iff (Term.mem (.var 0) (.var 1)) (Term.mem (.var 0) hT.shift.shift.shift)))
      (ex_real (.and (pair_st (.var 0) 1 (i + 3)) (Term.mem (.var 2) (.var 0))))))
  refine h.of_iff fun N _ _ ρ hρ ↦ ⟨?_, fun ⟨S, hS, h1, h2⟩ ↦ ⟨_, ?_, fun y hy ↦ st_subset _ hy,
    fun a ↦ ?_, S, hS, h1, h2⟩⟩
  · rintro ⟨x, -, h1, h2, S, hS, h3, h4⟩
    refine ⟨S, hS, ?_, h4⟩
    have : x = st (T N (fun n ↦ ρ (n + 1))) := by
      ext y
      rw [mem_st]
      constructor
      · intro hy
        exact ⟨de ℕ y, (h2 _).mp (by simpa [rd, en_de (h1 y hy)] using hy), (en_de (h1 y hy)).symm⟩
      · rintro ⟨a, ha, rfl⟩
        exact (h2 a).mpr ha
    rwa [← this]
  · exact trans (trans (trans (hρ (i + 1)) h1) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inl rfl))
  · rw [rd_st]

theorem indIn_def {T : UFun (Set ℕ)} (hT : STerm M T) (i : ℕ) :
    UPred M (fun N ρ ↦ IndIn N (ρ i) (T N ρ)) :=
  ex_real (.and
    (all_coded (ex_coded (all_coded (.imp (Term.mem (.prodMk (.var 2) (.var 0)) (.var 3))
      (Term.le (.var 0) (.var 1))))))
    (all_real (.imp (all_coded (.imp (Term.mem (.var 0) (.var 1))
      (Term.mem (.var 0) hT.shift.shift.shift)))
      (ex_coded (all_coded (.imp (Term.le (.var 1) (.var 0)) (.iff
        (ex_coded (.and (Term.mem (.var 0) (.var 3)) (Term.mem (.prodMk (.var 0) (.var 1))
          (.var 4)))) (Term.mem (.var 0) (valIn_sterm (.var 2) (i + 4))))))))))

/-- Two members of streams are equal. -/
theorem same_def {g g' : UFun (Set (ℕ × ℕ × ℕ))} {k k' : UFun ℕ} (hg : STerm M g)
    (hg' : STerm M g') (hk : Term M k) (hk' : Term M k') : UPred M (fun N ρ ↦
      (∀ n : ℕ, n ∈ (stream (g N ρ) (k N ρ)).1 ↔ n ∈ (stream (g' N ρ) (k' N ρ)).1) ∧
        ∀ n : ℕ, n ∈ (stream (g N ρ) (k N ρ)).2 ↔ n ∈ (stream (g' N ρ) (k' N ρ)).2) :=
  .and (all_coded (.iff (stream_dom hg.shift hk.shift (.var 0))
    (stream_dom hg'.shift hk'.shift (.var 0))))
    (all_coded (.iff (stream_val hg.shift hk.shift (.var 0))
      (stream_val hg'.shift hk'.shift (.var 0))))

theorem change_sterm {S : UFun (Set ℕ)} {σ : UFun (Finset ℕ)} (hS : STerm M S) (hσ : Term M σ) :
    STerm M (fun N ρ ↦ {n : ℕ | ¬ (n ∈ S N ρ ↔ n ∈ σ N ρ)}) :=
  .setOf (.not (.iff (Term.mem (.var 0) hS.shift) (Term.finMem (.var 0) hσ.shift)))

/-- The variables are `C`, `C'`, `u`, `δ`, `a`, and `g` is a term. -/
theorem stageData_def {g : UFun (Set (ℕ × ℕ × ℕ))} (hg : STerm M g) (c c' u d a : ℕ) :
    UPred M (fun N ρ ↦ StageData N (ρ c) (ρ c') (ρ u) (ρ d) (ρ a) (g N ρ)) := by
  have hne := nonempty (M := M)
  have h1 : UPred M (fun N ρ ↦ ∀ n : ℕ, (∀ k : ℕ, k ∉ (stream (g N ρ) n).1) ∨ ∃ γ ∈ ρ d,
      (∀ k : ℕ, k ∈ (stream (g N ρ) n).1 ↔ k ∈ (stream (copies (rowOf (ρ u) γ)) 1).1) ∧
        ∀ k : ℕ, k ∈ (stream (g N ρ) n).2 ↔ k ∈ (stream (copies (rowOf (ρ u) γ)) 1).2) :=
    all_coded (.or (all_coded (.not (stream_dom hg.shift.shift (.var 1) (.var 0))))
      (.bex hne (d + 1) (same_def hg.shift.shift (copies_sterm (rowOf_sterm (u + 2) 0))
        (.var 1) (.const 1))))
  have h2 : UPred M (fun N ρ ↦ ∃ e ∈ N, ZFSet.pair (ρ a) e ∈ ρ c' ∧
      (∀ γ ∈ ρ d, ∃ n : ℕ, ZFSet.pair γ (en n) ∈ e) ∧
      ∀ γ ∈ ρ d, ∀ n : ℕ, ZFSet.pair γ (en n) ∈ e →
        (∀ k : ℕ, k ∈ (stream (g N ρ) (n + 1)).1 ↔ k ∈ (stream (copies (rowOf (ρ u) γ)) 1).1) ∧
          ∀ k : ℕ, k ∈ (stream (g N ρ) (n + 1)).2 ↔ k ∈ (stream (copies (rowOf (ρ u) γ)) 1).2) :=
    .ex (.and (pair_mem_def (a + 1) 0 (c' + 1)) (.and
      (.ball hne (d + 1) (ex_coded (pair_en (.var 0) 1 2)))
      (.ball hne (d + 1) (all_coded (.imp (pair_en (.var 0) 1 2)
        (same_def hg.shift.shift.shift (copies_sterm (rowOf_sterm (u + 3) 1))
          (Term.succ (.var 0)) (.const 1)))))))
  have h3 : UPred M (fun N ρ ↦ ∀ D : Set Idx, FilterMiller.Real N D →
      ZFSet.pair (ρ a) (st D) ∈ ρ c →
        (∀ i : Idx, ∃ i' : Idx, i' ∈ D ∧
          Extends (cond (stream (g N ρ)) i') (cond (stream (g N ρ)) i)) →
        ∀ σ : Finset ℕ, ∃ i : Idx, i ∈ D ∧ Fits (cond (stream (g N ρ)) i)
          {n | ¬ (n ∈ part ℕ 1 (rowOf (ρ u) (ρ d)) ↔ n ∈ σ)}) := by
    refine all_real (.imp (pair_st (.var 0) (a + 1) (c + 1)) (.imp ?_ ?_))
    · exact all_coded (ex_coded (.and (Term.mem (.var 0) (.var 2))
        (cond_extends hg.shift.shift.shift (.var 0) hg.shift.shift.shift (.var 1))))
    · exact all_coded (ex_coded (.and (Term.mem (.var 0) (.var 2))
        (cond_fits hg.shift.shift.shift (.var 0)
          (change_sterm (part_sterm (rowOf_sterm (u + 3) (d + 3)) 1) (.var 1)))))
  refine ((pair_st hg a c).and ((isTower_def hg).and (h1.and (h2.and ((codes_def hg
    (part_sterm (rowOf_sterm u d) 1)).and h3))))).of_iff fun N _ _ ρ _ ↦ ?_
  exact ⟨fun ⟨h1, h2, h3, h4, h5, h6⟩ ↦ ⟨h1, h2, h3, h4, h5, h6⟩,
    fun h ↦ ⟨h.code, h.tower, h.hits, h.table, h.codes, h.generic⟩⟩

/-- **The description of towers is uniform.** The variables are `C`, `C'`, `F`, `f`, `u`. -/
theorem runData_def {O : ZFSet.{u}} (hO : O ∈ M) (c c' F f u : ℕ) :
    UPred M (fun N ρ ↦ RunData N O (ρ c) (ρ c') (ρ F) (ρ f) (ρ u)) := by
  have hne := nonempty (M := M)
  have h0 : UPred M (fun _ ρ ↦ ZFSet.IsFunc O O (ρ f)) :=
    ((UPred.of_pure hne (PureDelta0.isFunc 0 0 (f + 1)).toPureFormula).spec hO).of_iff
      fun _ _ _ _ _ ↦ Iff.rfl
  have h1 : UPred M (fun _ ρ ↦ ∀ δ ∈ O, ∀ γ ∈ δ, ∀ a ∈ O, ∀ b ∈ O, ZFSet.pair γ a ∈ ρ f →
      ZFSet.pair δ b ∈ ρ f → a ∈ b) :=
    .ball_const hO (.ball hne 0 (.ball_const hO (.ball_const hO (.imp (pair_mem_def 2 1 (f + 4))
      (.imp (pair_mem_def 3 0 (f + 4)) (.mem hne 1 0))))))
  have h2 : UPred M (fun _ ρ ↦ ∀ δ ∈ O, ∀ a ∈ O, ZFSet.pair δ a ∈ ρ f → δ ∈ a) :=
    .ball_const hO (.ball_const hO (.imp (pair_mem_def 1 0 (f + 2)) (.mem hne 1 0)))
  have h3 : UPred M (fun _ ρ ↦ ∀ δ ∈ O, ∀ γ ∈ δ, ∃ m : ℕ, ∀ n : ℕ, m ≤ n →
      n ∈ part ℕ 0 (rowOf (ρ u) γ) → n ∈ part ℕ 0 (rowOf (ρ u) δ)) :=
    .ball_const hO (.ball hne 0 (ex_coded (all_coded (.imp (Term.le (.var 1) (.var 0))
      (.imp (Term.mem (.var 0) (part_sterm (rowOf_sterm (u + 4) 2) 0))
        (Term.mem (.var 0) (part_sterm (rowOf_sterm (u + 4) 3) 0)))))))
  have h4 : UPred M (fun N ρ ↦ ∀ δ ∈ O, ¬ IndIn N (ρ F) (part ℕ 0 (rowOf (ρ u) δ))ᶜ) :=
    .ball_const hO (.not (indIn_def (part_sterm (rowOf_sterm (u + 1) 0) 0).compl (F + 1)))
  have h5 : UPred M (fun N ρ ↦ ∀ δ ∈ O, ∀ a ∈ O, ZFSet.pair δ a ∈ ρ f →
      ∃ g : Set (ℕ × ℕ × ℕ), FilterMiller.Real N g ∧ StageData N (ρ c) (ρ c') (ρ u) δ a g) :=
    .ball_const hO (.ball_const hO (.imp (pair_mem_def 1 0 (f + 2))
      (ex_real (stageData_def (.var 0) (c + 3) (c' + 3) (u + 3) 2 1))))
  have h6 : UPred M (fun N ρ ↦ ∀ y : Set (ℕ × ℕ), FilterMiller.Real N y → ∀ β ∈ O, ∃ δ ∈ O,
      β ∈ δ ∧ ∃ a ∈ O, ZFSet.pair δ a ∈ ρ f ∧ ZFSet.pair a (st y) ∈ ρ c ∧
        ∃ g : Set (ℕ × ℕ × ℕ), FilterMiller.Real N g ∧
          StageData N (ρ c) (ρ c') (ρ u) δ a g ∧ (Valid g y → ∀ σ : Finset ℕ,
            ¬ ∃ m : ℕ, ∀ n : ℕ, m ≤ n →
              (n ∈ valIn N (ρ F) (part ℕ 1 (rowOf (ρ u) δ) ∩ part ℕ 0 (rowOf (ρ u) δ)) ↔
                n ∈ (nameOf y).val (towerPoset (range (stream g)))
                  {n | ¬ (n ∈ part ℕ 1 (rowOf (ρ u) δ) ↔ n ∈ σ)} ∩
                    valIn N (ρ F) (part ℕ 0 (rowOf (ρ u) δ))))) := by
    refine all_real (.ball_const hO (.bex_const hO (.and (.mem hne 1 0) (.bex_const hO (.and
      (pair_mem_def 1 0 (f + 4)) (.and (pair_st (.var 3) 0 (c + 4)) (ex_real (.and
        (stageData_def (.var 0) (c + 5) (c' + 5) (u + 5) 2 1) (.imp
          (valid_def (.var 0) (.var 4)) (all_coded (.not (ex_coded (all_coded
            (.imp (Term.le (.var 1) (.var 0)) ?_))))))))))))))
    -- the variables are `n`, `m`, `σ`, `g`, `a`, `δ`, `β`, `y`
    have hB : STerm M (fun _ ρ ↦ part ℕ 0 (rowOf (ρ (u + 8)) (ρ 5))) :=
      part_sterm (rowOf_sterm (u + 8) 5) 0
    have hX : STerm M (fun _ ρ ↦ part ℕ 1 (rowOf (ρ (u + 8)) (ρ 5))) :=
      part_sterm (rowOf_sterm (u + 8) 5) 1
    exact .iff (Term.mem (.var 0) (valIn_sterm (hX.inter hB) (F + 8)))
      (Term.mem (.var 0) (.inter (val_sterm (.var 3) (.var 7) (change_sterm hX (.var 2)))
        (valIn_sterm hB (F + 8))))
  refine (h0.and (h1.and (h2.and (h3.and (h4.and (h5.and h6)))))).of_iff fun N _ _ ρ _ ↦ ?_
  exact ⟨fun ⟨h0, h1, h2, h3, h4, h5, h6⟩ ↦ ⟨h0, h1, h2, h3, h4, h5, h6⟩,
    fun h ↦ ⟨h.func, h.lt, h.above, h.sub, h.large, h.stage, h.kills⟩⟩

end Unif

end TopologyByExample.TrivialAutomorphisms
