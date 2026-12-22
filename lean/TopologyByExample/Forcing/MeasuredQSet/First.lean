/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Combine
public import TopologyByExample.Forcing.MeasuredQSet.Thread
import TopologyByExample.Forcing.RandomGuess.Merge
import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# The choice of the first stage

A submodel is given which is good for a point `y` and a slalom `W`: small tests in double sequences
of the submodel are not bad from some place on. We choose the first stage below a sequence of
conditions which interprets the first rows of a table of names. The tests of the possible first
stages form double sequences in the submodel, so that there is a level from which on none of them is
bad.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration CreatureQSet CreatureQSet.Params PointKept RandomKept Filter
open RandomGuess hiding Table Le

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N Γ Λ r δ : ZFSet.{u}} {l : ℕ → ℕ} {c : ℕ} {y : ℕ → Bool}
  {W : ℕ → Set ℕ}

/-- Small tests in double sequences in the submodel are not bad from some place on. -/
def Free (𝒩 : Set (Set ℕ)) (y : ℕ → Bool) (W : ℕ → Set ℕ) : Prop :=
  ∀ (E : ℕ) (t : ℕ → ℕ → Test), Ar 𝒩 (fun p : (ℕ × ℕ) × Test ↦ t p.1.1 p.1.2 = p.2) →
    (∀ L i, Small E i (t L i)) → ∃ k, ∀ L ≥ k, ∀ i ≥ L, ¬ Bad y W (t L i)

/-- **Good submodels are free.** -/
theorem free_of_goodR (hN : ArithModel V θ N) (hg : GoodR (valueTests V y W δ) rates N) :
    Free (reals N) y W := by
  intro E t ht hE
  have hne := hN.nonempty
  have hω := hN.omega
  have h𝒩 := hN.arithClosed
  obtain ⟨A, hA, hAi⟩ : ∃ A : (ℕ × ℕ) × Test → Prop, Ar (reals N) A ∧ ∀ i m s,
      t i m = s ↔ A ((i, m), s) := ⟨_, ht, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun i m n ↦ ∃ s : Test, encode s = n ∧
    A ((i, m), s)) (by arith h𝒩 [hA])
  simp only [← hAi] at hφi
  have hgr := prod_mem_submodel hN.model hω hω
  have hgN := sep_mem_model hN.model (prod_mem_submodel hN.model hgr hω) (R := fun z ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      ∃ x ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, x = ZFSet.pair i m ∧ z = ZFSet.pair x n ∧
        ZFSet.pair i (ZFSet.pair m n) ∈ φ) (by bdef hne)
  set g := ZFSet.sep (fun z ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      ∃ x ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, x = ZFSet.pair i m ∧ z = ZFSet.pair x n ∧
        ZFSet.pair i (ZFSet.pair m n) ∈ φ)
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega) ZFSet.omega) with hgd
  have hgi (i m : ℕ) (b : ZFSet.{u}) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) b ∈ g ↔
      b = zfNat (encode (t i m)) := by
    rw [hgd, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, i', -, m', -, n, hn, _, -, rfl, he, h⟩
      obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, rfl, rfl⟩ := (hφi _ _ _).mp h
      rfl
    · rintro rfl
      have h1 := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} i, zfNat_mem_omega.{u} m⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h1, zfNat_mem_omega _⟩, _, zfNat_mem_omega i, _,
        zfNat_mem_omega m, _, zfNat_mem_omega _, _, h1, rfl, rfl, (hφi _ _ _).mpr ⟨_, rfl, rfl⟩⟩
  have hf : ZFSet.IsFunc grid (valueTests V y W δ).A g := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨-, i, hi, m, hm, n, -, _, h1, rfl, rfl, -⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ZFSet.pair_mem_prod.mpr ⟨h1, mem_valueTests_A.mpr ⟨_, (hgi _ _ _).mp hz⟩⟩
    · obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨_, (hgi _ _ _).mpr rfl, fun b hb ↦ (hgi _ _ _).mp hb⟩
  have hap (i m : ℕ) : apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat (encode (t i m)) :=
    apply_eq_of_mem (isFunction_of_isFunc hf) ((hgi _ _ _).mpr rfl)
  obtain ⟨k, hk⟩ := hg.avoid _ (mem_rates.mpr ⟨E, rfl⟩) g hgN hf fun i m ↦ by
    rw [hap]
    exact mem_rate.mpr (hE i m)
  refine ⟨k, fun L hL i hi hb ↦ hk L hL i hi ?_⟩
  rw [hap]
  exact mem_valueTests_bad.mpr hb

/-- **The choice of the first stage.** -/
theorem exists_first (h : Setting D V T Y H θ N l) (hfix : ∀ i, D.sys.fix i ≤ patt i)
    (hfree : Free (reals N) y W)
    (hΓ : RandomGuess.Table (D.poset h.sub h.T_mem h.Y_mem) grid testCodes Λ Γ) (hΓN : Γ ∈ N)
    (hR : Rated rates Λ) (hr : r ∈ N) (hrf : ZFSet.IsFunc ZFSet.omega (D.conds V T Y) r) (c : ℕ) :
    ∃ (j : ℕ) (s : ZFSet.{u}) (Z : Set ℕ) (E : ℕ) (w : List ℕ), s ∈ D.conds V T Y ∧
      s ⊆ apply r (zfNat j) ∧
      (∀ m, ∃ k, DecidesVal s (combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c) m k) ∧
      Z ∈ reals N ∧ (codeStage Z).S = (fun u ↦ node u ∈ s) ∧
      (codeStage Z).dec = decAt (combRow (D.poset h.sub h.T_mem h.Y_mem) Γ c) s j ∧
      (codeStage Z).Ok c E ∧
      (∀ i ≥ (codeStage Z).l, ∀ t, Run.IsTst (BigIn D T) (fixedPts D T)
        ((codeStage Z).run (BigIn D T)) i t → ¬ Bad y W t) ∧
      w.length = (codeStage Z).l ∧ (∃ s, ((codeStage Z).run (BigIn D T)).KeptAt y w s) ∧
      ∀ u s, u.length = (codeStage Z).l → ((codeStage Z).run (BigIn D T)).KeptAt y u s →
        u = w ∧ ((codeStage Z).run (BigIn D T)).Pos y u s ∧ Caught W s := by
  classical
  have hN := h.model
  have hne := hN.nonempty
  have h𝒩 := hN.arithClosed
  have hC : D.conds V T Y ∈ N := h.env.C
  set P := D.poset h.sub h.T_mem h.Y_mem with hP
  have hFB := fixes_fixedPts (D := D) hfix T
  have hB := ar_bigIn (T := T) hN h.large h.env
  have hF := ar_fixedPts (T := T) hN h.env h.x_mem
  have hGN : combRow P Γ c ∈ N := combRow_mem hN (P := P) hC hΓN c
  have hGV := hN.model.trans hGN
  set G := combRow P Γ c with hG
  obtain ⟨f, s, hs, hsr⟩ := exists_refinements h hr hrf hGN (table_combRow hΓ hGV)
  -- the rates
  have hE (e : ℕ) : ∃ E : ℕ, ∀ (m : ℕ) (t : Test),
      ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat (encode t)) ∈ Λ → Small E m t := by
    obtain ⟨ρ, hρ, h1⟩ := hR _ (zfNat_mem_omega e)
    obtain ⟨E, rfl⟩ := mem_rates.mp hρ
    exact ⟨E, fun m t ht ↦ mem_rate.mp (h1 _ _ ht)⟩
  choose E hE using hE
  obtain ⟨E', hE1, hE2⟩ := exists_sum_width E c
  -- the possible first stages
  let S (j : ℕ) (u : List ℕ) : Prop := node u ∈ s j
  let dec (j : ℕ) := decAt G (s j) j
  have htree (j : ℕ) : (Stage.bare (S j) (dec j)).IsTree c E' :=
    isTree_decAt h hΓ hGV (fun e _ ↦ hE e) hE1 hE2 (hs.val j) (hsr j).2 j
  have hS0 (j : ℕ) : S j [] := by
    have h1 := ((mem_conds_of_valid h.sub h.valid).mp (hs.val j)).2.ne
    change node [] ∈ s j
    rwa [node_nil]
  have hSA : Ar (reals N) fun p : ℕ × List ℕ ↦ S p.1 p.2 := hs.ar_tree hN
  have hdA : Ar (reals N) fun p : ℕ × List ℕ × ℕ × Test ↦ dec p.1 p.2.1 p.2.2.1 p.2.2.2 := by
    have hGs : ({G} : ZFSet.{u}) ∈ N := by
      have := elemSubmodel_insert_mem hN.model.mem hN.model.regular hN.model.omega
        hN.model.elem.2.2 hGN h.env.empty
      rwa [insert_empty_eq] at this
    obtain ⟨g, hg⟩ := family_const hN hGs hGN (ZFSet.mem_singleton.mpr rfl)
    have h1 := hs.ar_val hN hg hC fun j v hv ↦ cone_mem_conds h.sub h.valid (hs.val j) hv
    obtain ⟨A, hA, hAi⟩ : ∃ A : (ℕ × ℕ) × List ℕ × ℕ × ℕ → Prop, Ar (reals N) A ∧ ∀ i j u m a,
      Val G (s j) u m a ↔ A ((i, j), u, m, a) := ⟨_, h1, fun _ _ _ _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun p : ℕ × List ℕ × ℕ × Test ↦ (p.2.2.1 < p.1 ∧ p.2.2.2 = ([], [])) ∨
        (p.1 ≤ p.2.2.1 ∧ A ((0, p.1), p.2.1, p.2.2.1, encode p.2.2.2)) := by arith h𝒩 [hA]
    refine this.of_iff fun p ↦ ?_
    rw [← hAi]
    exact Iff.rfl
  have hstA := arStage_start h𝒩 hSA hdA (j := fun j : ℕ ↦ j) .id
  -- the threshold
  obtain ⟨J, hJ⟩ := eventually_atTop.mp eventually_gro_le
  let J' := max (J + 1) c
  have hok : ∀ j ≥ J', (Stage.start (S j) (dec j) j).Ok c E' := fun j hj ↦
    Stage.ok_start (htree j) (hS0 j) (by omega)
      (((le_max_right _ _).trans hj).trans Nat.lt_two_pow_self.le) fun i hi ↦ hJ i (by omega)
  -- the tests of the stages
  obtain ⟨E₃, hE₃⟩ := Run.exists_rate E'
  let t (L i : ℕ) : Test := pick (fun t ↦ J' ≤ L ∧ L ≤ i ∧ Run.IsTst (BigIn D T) (fixedPts D T)
    ((Stage.start (S L) (dec L) L).run (BigIn D T)) i t) ([], [])
  have ht : ∀ L ≥ J', ∀ i ≥ L, Run.IsTst (BigIn D T) (fixedPts D T)
      ((Stage.start (S L) (dec L) L).run (BigIn D T)) i (t L i) := by
    intro L hL i hi
    obtain ⟨t', ht'⟩ := ((hok L hL).valid (B := BigIn D T)).exists_isTst hFB hi
    exact (pick_spec (Q := fun t ↦ J' ≤ L ∧ L ≤ i ∧ Run.IsTst (BigIn D T) (fixedPts D T)
      ((Stage.start (S L) (dec L) L).run (BigIn D T)) i t) ⟨t', hL, hi, ht'⟩ ([], [])).2.2
  obtain ⟨k, hk⟩ := hfree E₃ t (by
    obtain ⟨T', hT, hTi⟩ : ∃ A : (ℕ × ℕ) × Test → Prop, Ar (reals N) A ∧ ∀ L i t,
        Run.IsTst (BigIn D T) (fixedPts D T)
          ((Stage.start (S L) (dec L) L).run (BigIn D T)) i t ↔ A ((L, i), t) :=
      ⟨_, hstA.ar_isTst h𝒩 hB hF, fun _ _ _ ↦ Iff.rfl⟩
    refine ar_pick h𝒩 (Q := fun (p : ℕ × ℕ) t ↦ J' ≤ p.1 ∧ p.1 ≤ p.2 ∧
      Run.IsTst (BigIn D T) (fixedPts D T)
        ((Stage.start (S p.1) (dec p.1) p.1).run (BigIn D T)) p.2 t) ?_ ([], [])
    simp only [hTi]
    arith h𝒩 [hT]) fun L i ↦ by
      by_cases h : J' ≤ L ∧ L ≤ i
      · exact hE₃ ((hok L h.1).valid (B := BigIn D T)) hFB h.2 (ht L h.1 i h.2)
      · have : t L i = ([], []) := pick_eq (by
          rintro ⟨t, h1, h2, -⟩
          exact h ⟨h1, h2⟩) _
        rw [this]
        exact small_empty _ _
  -- the additional tests
  let x (i : ℕ) : Test := pick (Stage.IsExtra (S (i + (c + 2))) (dec (i + (c + 2))) (i + (c + 2)))
    ([], [])
  have hx (i : ℕ) : Stage.IsExtra (S (i + (c + 2))) (dec (i + (c + 2))) (i + (c + 2)) (x i) :=
    pick_spec (Stage.exists_isExtra _ _ _) _
  obtain ⟨k', hk'⟩ := hfree 0 (fun _ i ↦ x i) (by
    obtain ⟨A, hA, hAi⟩ : ∃ A : ℕ × Test → Prop, Ar (reals N) A ∧ ∀ j t,
      Stage.IsExtra (S j) (dec j) j t ↔ A (j, t) :=
        ⟨_, ar_isExtra h𝒩 hSA hdA (j := fun j : ℕ ↦ j) .id, fun _ _ ↦ Iff.rfl⟩
    refine ar_pick h𝒩 (Q := fun (p : ℕ × ℕ) t ↦
      Stage.IsExtra (S (p.2 + (c + 2))) (dec (p.2 + (c + 2))) (p.2 + (c + 2)) t) ?_ ([], [])
    simp only [hAi]
    arith h𝒩 [hA]) fun _ i ↦ by
      have := (hx i).small (htree _) (Nat.lt_two_pow_self (n := c)).le (Nat.le_add_left _ _) 0
      rwa [Nat.add_sub_cancel] at this
  -- the level
  let i := max (max J' k) k'
  let j := i + (c + 2)
  have hj : J' ≤ j := by omega
  have hJ1 : 1 ≤ J' := (Nat.le_add_left 1 J).trans (le_max_left _ _)
  have hO := hok j hj
  obtain ⟨Z, hZ, hZσ, -⟩ := exists_code h𝒩 (hstA.comp h𝒩 (f := fun _ : ℕ ↦ j) (.const j))
    (D := dec j) (hdA.comp h𝒩 (f := fun p : List ℕ × ℕ × Test ↦ (j, p)) (by arith h𝒩))
  obtain ⟨h1, h2⟩ := Stage.start_pos (B := BigIn D T) (y := y) (W := W) (htree j) (hS0 j)
    (hJ1.trans hj) hO.le_pow hO.gro_le (fun u m hm t ht ↦ by
      rcases ht with ⟨-, ht⟩ | ⟨h1, -⟩
      · exact ht
      · exact (h1.not_gt hm).elim) (hx i) (hk' i (by omega) i le_rfl)
  refine ⟨j, s j, Z, E', Stage.top (S j) j, hs.val j, (hsr j).1, (hsr j).2, hZ, ?_⟩
  rw [hZσ]
  refine ⟨rfl, rfl, hO, fun i' hi t' ht' ↦ ?_, ((htree j).top_mem (hS0 j) j).2, h1, h2⟩
  have h3 := ht j hj i' hi
  refine fun hb ↦ hk j (by omega) i' hi (hb.mono (fun z hz ↦ (h3.1 z).mpr ((ht'.1 z).mp hz)) ?_)
  rintro ⟨q, z, v⟩ hz
  exact (h3.2 q z v).mpr ((ht'.2 q z v).mp hz)

end TopologyByExample.Forcing.MeasuredQSet
