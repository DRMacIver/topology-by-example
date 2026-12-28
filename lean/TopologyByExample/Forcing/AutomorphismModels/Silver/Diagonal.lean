/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Cube
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OCAZFC.Books

/-!
# Automorphisms covered by countably many partial functions

Let `Φ` be an automorphism of the sets of natural numbers in a transitive model modulo finite sets,
and let `B` be an infinite set in the model. Suppose that the model contains countably many pairs
`(V, h)`, where `V` is a set and `h` is a partial function, such that for each `d ⊆ B` in the model
one of them gives the trace of `Φ d` on `Φ B` as `V ∪ h⁻¹[d]`. Then a relation with finite rows in
the model induces `Φ` on the subsets of some infinite `B' ⊆ B` (`exists_inducedOn_of_cover`).

If this fails, then for each pair `(V, h)` and each condition, given by a set `p` and an infinite
reservoir `R`, some stronger condition refutes the pair (`exists_refuting`). For the proof divide
the reservoir into three parts: if `Φ (R₀)` were always computed by `h`, with the help of points of
`R₁`, and also with the help of points of `R₂`, then `h` would map almost all of `Φ (R₀)` to `R₀`,
and it would induce `Φ` on the subsets of `R₀`. A sequence of conditions gives a set refuting all
pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel TrivialAutomorphisms OpenProblems.Solutions.OcaTrivial
open FilterMiller hiding Ext

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem notMem_of_finite {A : Set ℕ} (h : A.Finite) : ∀ᶠ j in atTop, j ∉ A := by
  obtain ⟨m, hm⟩ := h.bddAbove
  filter_upwards [eventually_gt_atTop m] with j hj hjA
  exact absurd (hm hjA) (not_le.mpr hj)

/-- An infinite set contains three disjoint infinite sets in the model. -/
theorem exists_three {R : Set ℕ} (hR : Real N R) (hi : R.Infinite) :
    ∃ R' : ℕ → Set ℕ, (∀ i, Real N (R' i)) ∧ (∀ i, (R' i).Infinite) ∧ (∀ i, R' i ⊆ R) ∧
      ∀ i < 3, ∀ j < 3, i ≠ j → Disjoint (R' i) (R' j) := by
  have v : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  obtain ⟨f, hf, -, hf'⟩ := exists_chain (N := N) (S := {q : ℕ × ℕ × ℕ | q.2.1 < q.2.2 ∧ q.2.2 ∈ R})
    (STerm.real (.setOf (.and (Term.lt v.snd.fst v.snd.snd) (Term.mem v.snd.snd (.const hR)))))
    (fun _ a ↦ let ⟨b, h, h'⟩ := hi.exists_gt a; ⟨b, h', h⟩) 0
  have hm : StrictMono f := strictMono_nat_of_lt_succ fun k ↦ (hf' k).1
  refine ⟨fun i ↦ {n | ∃ k, n = f (3 * k + i + 1)}, fun i ↦ ?_, fun i ↦ ?_, ?_,
    fun i hi j hj hij ↦ ?_⟩
  · have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
    have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
        (3 * de ℕ (ρ 0) + i + 1, de ℕ (ρ 1)) ∈ {p : ℕ × ℕ | p.2 = f p.1}) :=
      Term.mem (.prodMk (.succ (.add (.mul (.const 3) (w 0)) (.const i))) (w 1)) (.const hf)
    exact STerm.real (.setOf (ex_coded h1))
  · exact infinite_of_forall_exists_le fun m ↦ ⟨_, ⟨m, rfl⟩, by
      have := hm.le_apply (x := 3 * m + i + 1)
      omega⟩
  · rintro i _ ⟨k, rfl⟩
    exact (hf' _).2
  · rw [disjoint_left]
    rintro _ ⟨k, rfl⟩ ⟨l, h⟩
    have := hm.injective h
    omega

/-- The value of the pair `(V, H)` at the set `d`. Membership of `(j, l)` in `H` means that the
partial function has the value `l` at `j`. -/
@[expose] def pull (V : Set ℕ) (H : Set (ℕ × ℕ)) (d : Set ℕ) : Set ℕ :=
  {j | j ∈ V ∨ ∃ l : ℕ, l ∈ d ∧ (j, l) ∈ H}

variable {Φ : Set ℕ → Set ℕ}

/-- **One step.** If `Φ` is not induced on the subsets of any infinite subset of `R`, then a pair
`(V, H)` is refuted by some part of the reservoir. -/
theorem exists_refuting (hΦ : PartialAut Φ {A | Real N A}) (hm : ∀ A, Real N A → Real N (Φ A))
    {V : Set ℕ} {H : Set (ℕ × ℕ)} (hH : Real N H)
    (hf : ∀ j l l', (j, l) ∈ H → (j, l') ∈ H → l = l')
    {B p R : Set ℕ} (hB : Real N B) (hp : Real N p) (hR : Real N R) (hRi : R.Infinite)
    (hRB : R ⊆ B) (hpR : Disjoint p R)
    (hno : ∀ R₀ ⊆ R, Real N R₀ → R₀.Infinite → ¬ ∃ g, Real N g ∧ InducedOn N Φ R₀ g) :
    ∃ u R', Real N u ∧ Real N R' ∧ u ⊆ R ∧ R' ⊆ R ∧ R'.Infinite ∧ Disjoint u R' ∧
      ∀ e ⊆ R', Real N e → ¬ ∀ᶠ j in atTop, j ∈ Φ B → (j ∈ Φ (p ∪ u ∪ e) ↔
        j ∈ pull V H (p ∪ u ∪ e)) := by
  by_contra! hcon
  obtain ⟨R', h1, h2, h3, h4⟩ := exists_three hR hRi
  have hd1 := h4 0 (by omega) 1 (by omega) (by omega)
  have hd2 := h4 0 (by omega) 2 (by omega) (by omega)
  have hd3 := h4 1 (by omega) 2 (by omega) (by omega)
  have h0B := almostEq_iff_eventually.mp (hΦ.inter _ (h1 0) B hB)
  rw [inter_eq_self_of_subset_left ((h3 0).trans hRB)] at h0B
  have key (i : ℕ) (hi : i < 3) (hi0 : i ≠ 0) (u : Set ℕ) (hu : Real N u) (hu0 : u ⊆ R' 0) :
      ∃ e ⊆ R' i, ∀ᶠ j in atTop, j ∈ Φ (R' 0) →
        (j ∈ Φ u ↔ j ∈ pull V H (p ∪ u ∪ e)) := by
    have hd := h4 0 (by omega) i hi hi0.symm
    obtain ⟨e, he, heN, h⟩ := hcon u (R' i) hu (h1 i) (hu0.trans (h3 0)) (h3 i) (h2 i)
      (hd.mono_left hu0)
    refine ⟨e, he, ?_⟩
    have hU : Real N (p ∪ u ∪ e) :=
      STerm.real (.union (.union (.const hp) (.const hu)) (.const heN))
    have h5 := almostEq_iff_eventually.mp (hΦ.inter _ hU _ (h1 0))
    have h6 : (p ∪ u ∪ e) ∩ R' 0 = u := by
      ext n
      have a1 : n ∈ p → n ∉ R' 0 := fun h h' ↦ disjoint_left.mp hpR h (h3 0 h')
      have a2 : n ∈ e → n ∉ R' 0 := fun h h' ↦ disjoint_left.mp hd h' (he h)
      have a3 := @hu0 n
      simp only [mem_inter_iff, mem_union]
      tauto
    rw [h6] at h5
    filter_upwards [h, h5, h0B] with j h h5 h0 hj
    rw [h5, mem_inter_iff, and_iff_left hj]
    exact h (h0.mp hj).2
  -- the pair is not satisfied by `p` on the image of the first part
  obtain ⟨e₀, -, k0⟩ := key 1 (by omega) (by omega) ∅ (STerm.real (.setOf (.prop' False)))
    (empty_subset _)
  have hem : (Φ ∅).Finite := (hΦ.finite ∅ (STerm.real (.setOf (.prop' False)))).mpr finite_empty
  have k1 : ∀ᶠ j in atTop, j ∈ Φ (R' 0) → j ∉ pull V H p := by
    have := notMem_of_finite hem
    filter_upwards [k0, this] with j h h' hj hj'
    refine h' ((h hj).mpr (hj'.imp_right fun ⟨l, hl, h⟩ ↦ ⟨l, .inl (.inl hl), h⟩))
  obtain ⟨e₁, he₁, k2⟩ := key 1 (by omega) (by omega) _ (h1 0) Subset.rfl
  obtain ⟨e₂, he₂, k3⟩ := key 2 (by omega) (by omega) _ (h1 0) Subset.rfl
  have k4 : ∀ᶠ j in atTop, j ∈ Φ (R' 0) → ∃ l ∈ R' 0, (j, l) ∈ H := by
    filter_upwards [k1, k2, k3] with j k1 k2 k3 hj
    have k1 := k1 hj
    simp only [pull, mem_union, mem_ofPred_eq, not_or, not_exists, not_and] at k1 k2 k3
    obtain ⟨l, h5, hl⟩ := ((k2 hj).mp hj).resolve_left k1.1
    obtain ⟨l', h5', hl'⟩ := ((k3 hj).mp hj).resolve_left k1.1
    obtain rfl := hf _ _ _ hl hl'
    rcases h5 with (h5 | h5) | h5
    · exact (k1.2 l h5 hl).elim
    · exact ⟨l, h5, hl⟩
    rcases h5' with (h5' | h5') | h5'
    · exact (k1.2 l h5' hl).elim
    · exact ⟨l, h5', hl⟩
    · exact (disjoint_left.mp hd3 (he₁ h5) (he₂ h5')).elim
  have k5 (u : Set ℕ) (hu : Real N u) (hu0 : u ⊆ R' 0) :
      ∀ᶠ j in atTop, j ∈ Φ (R' 0) → (j ∈ Φ u ↔ ∃ l ∈ u, (j, l) ∈ H) := by
    obtain ⟨e, he, k⟩ := key 1 (by omega) (by omega) u hu hu0
    filter_upwards [k, k1, k4] with j k k1 k4 hj
    have k1 := k1 hj
    simp only [pull, mem_union, mem_ofPred_eq, not_or, not_exists, not_and] at k1 k
    rw [k hj]
    refine ⟨fun h ↦ ?_, fun ⟨l, hl, h⟩ ↦ .inr ⟨l, .inl (.inr hl), h⟩⟩
    obtain ⟨l, h5, hl⟩ := h.resolve_left k1.1
    obtain ⟨l', hl0, hl'⟩ := k4 hj
    obtain rfl := hf _ _ _ hl hl'
    rcases h5 with (h5 | h5) | h5
    · exact (k1.2 l h5 hl).elim
    · exact ⟨l, h5, hl⟩
    · exact (disjoint_left.mp hd1 hl0 (he h5)).elim
  refine hno _ (h3 0) (h1 0) (h2 0)
    ⟨{q | q.2 ∈ Φ (R' 0) ∧ q.1 ∈ R' 0 ∧ (q.2, q.1) ∈ H}, ?_, fun l ↦ ?_, fun u hu hu0 ↦ ?_⟩
  · have v : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (.and (Term.mem v.snd (.const (hm _ (h1 0))))
      (.and (Term.mem v.fst (.const (h1 0))) (Term.mem (.prodMk v.snd v.fst) (.const hH)))))
  · by_cases hl : l ∈ R' 0
    · have hs : Real N ({l} : Set ℕ) :=
        STerm.real (.setOf (Term.eq (.ofDef (.var 0)) (.const l)))
      have hfin := notMem_of_finite ((hΦ.finite _ hs).mpr (finite_singleton l))
      obtain ⟨m, hm'⟩ := eventually_atTop.mp ((k5 _ hs (singleton_subset_iff.mpr hl)).and hfin)
      refine (finite_Iio m).subset fun j ⟨hj, _, hjl⟩ ↦ ?_
      by_contra hjm
      obtain ⟨h5, h6⟩ := hm' j (not_lt.mp hjm)
      exact h6 ((h5 hj).mpr ⟨l, rfl, hjl⟩)
    · exact finite_empty.subset fun j hj ↦ hl hj.2.1
  · have h5 := almostEq_iff_eventually.mp (hΦ.inter _ hu _ (h1 0))
    rw [inter_eq_self_of_subset_left hu0] at h5
    refine almostEq_iff_eventually.mpr ?_
    filter_upwards [h5, k5 u hu hu0] with j h5 k5
    rw [mem_img]
    constructor
    · rintro ⟨l, hl, hj, -, h⟩
      exact (k5 hj).mpr ⟨l, hl, h⟩
    · intro hj
      have hj0 := (h5.mp hj).2
      obtain ⟨l, hl, h⟩ := (k5 hj0).mp hj
      exact ⟨l, hl, hj0, hu0 hl, h⟩

/-! ### The sequence of conditions -/

/-- The set of natural numbers `d` is given by the pair with number `n` in the family. -/
@[expose] def GivenBy (Φ : Set ℕ → Set ℕ) (B : Set ℕ) (V : Set (ℕ × ℕ)) (H : Set (ℕ × ℕ × ℕ))
    (n : ℕ) (d : Set ℕ) : Prop :=
  ∀ᶠ j in atTop, j ∈ Φ B → (j ∈ Φ d ↔ j ∈ pull {j | (n, j) ∈ V} {q | (n, q) ∈ H} d)

private theorem pull_sterm {V : (ℕ → ZFSet.{u}) → Set ℕ} {H : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)}
    {d : (ℕ → ZFSet.{u}) → Set ℕ} (hV : STerm N V) (hH : STerm N H) (hd : STerm N d) :
    STerm N (fun ρ ↦ pull (V ρ) (H ρ) (d ρ)) := by
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  exact .setOf (.or (Term.mem (w 0) hV.shift) (ex_coded (.and (Term.mem (w 0) hd.shift.shift)
    (Term.mem (.prodMk (w 1) (w 0)) hH.shift.shift))))

/-- **Covered automorphisms are locally induced.** -/
theorem exists_inducedOn_of_cover (hΦ : PartialAut Φ {A | Real N A})
    (hm : ∀ A, Real N A → Real N (Φ A))
    (hdef : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm N T → STerm N (fun ρ ↦ Φ (T ρ)))
    {B : Set ℕ} (hB : Real N B) (hBi : B.Infinite) {V : Set (ℕ × ℕ)} {H : Set (ℕ × ℕ × ℕ)}
    (hV : Real N V) (hH : Real N H) (hf : ∀ n j l l', (n, j, l) ∈ H → (n, j, l') ∈ H → l = l')
    (hcov : ∀ d ⊆ B, Real N d → ∃ n, GivenBy Φ B V H n d) :
    ∃ B' ⊆ B, Real N B' ∧ B'.Infinite ∧ ∃ g, Real N g ∧ InducedOn N Φ B' g := by
  by_contra! hcon
  have hno (R₀ : Set ℕ) (h1 : R₀ ⊆ B) (h2 : Real N R₀) (h3 : R₀.Infinite) :
      ¬ ∃ g, Real N g ∧ InducedOn N Φ R₀ g := fun ⟨g, hg, h⟩ ↦ hcon R₀ h1 h2 h3 g hg h
  -- a condition is coded by the set of pairs `(0, i)` with `i ∈ p` and `(1, i)` with `i ∈ R`
  let P (i : ℕ) (X : ZFSet.{u}) : Set ℕ := {l | (i, l) ∈ rd (ℕ × ℕ) X}
  let mk (p R : Set ℕ) : ZFSet.{u} := st {q : ℕ × ℕ | (q.1 = 0 ∧ q.2 ∈ p) ∨ (q.1 = 1 ∧ q.2 ∈ R)}
  have hP0 (p R : Set ℕ) : P 0 (mk p R) = p := by ext; simp [P, mk]
  have hP1 (p R : Set ℕ) : P 1 (mk p R) = R := by ext; simp [P, mk]
  have hmk {p R : Set ℕ} (hp : Real N p) (hR : Real N R) :
      mk p R ∈ powersetIn N ZFSet.omega := by
    refine (mem_powersetIn omega_mem).mpr ⟨?_, st_subset _⟩
    have v : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (.or (.and (Term.eq v.fst (.const 0)) (Term.mem v.snd (.const hp)))
      (.and (Term.eq v.fst (.const 1)) (Term.mem v.snd (.const hR)))))
  have hPd (i k : ℕ) : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ P i (ρ k)) :=
    .setOf (Term.mem (.prodMk (.const i) (.ofDef (.var 0))) (.ofDef (.var (k + 1))))
  have hPr {i : ℕ} {X : ZFSet.{u}} (hX : X ∈ powersetIn N ZFSet.omega) : Real N (P i X) := by
    have hX : Real N (rd (ℕ × ℕ) X) := real_rd ((mem_powersetIn omega_mem).mp hX).1
    exact STerm.real (.setOf (Term.mem (.prodMk (.const i) (.ofDef (.var 0))) (.const hX)))
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  let Inv (X : ZFSet.{u}) : Prop :=
    (∀ m : ℕ, ∃ l : ℕ, m < l ∧ l ∈ P 1 X) ∧ P 1 X ⊆ B ∧ ∀ l : ℕ, l ∈ P 0 X → l ∉ P 1 X
  have hInv (k : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ Inv (ρ k)) :=
    .and (all_coded (ex_coded (.and (Term.lt (w 1) (w 0)) (Term.mem (w 0) (hPd 1 (k + 2))))))
      (.and (STerm.subset (hPd 1 k) (.const hB)) (all_coded (.imp (Term.mem (w 0) (hPd 0 (k + 1)))
        (Term.mem (w 0) (hPd 1 (k + 1))).not)))
  let S (n X Y : ZFSet.{u}) : Prop := Inv X → Inv Y ∧ P 0 X ⊆ P 0 Y ∧ P 1 Y ⊆ P 1 X ∧
    P 0 Y ⊆ P 0 X ∪ P 1 X ∧
    ∀ e, Real N e → e ⊆ P 1 Y → ¬ ∃ m : ℕ, ∀ j : ℕ, m ≤ j → j ∈ Φ B →
      (j ∈ Φ (P 0 Y ∪ e) ↔
        j ∈ pull {j | (de ℕ n, j) ∈ V} {q | (de ℕ n, q) ∈ H} (P 0 Y ∪ e))
  have hS : Definable3 N S := by
    have he : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd ℕ (ρ 0)) := .ofDef (.var 0)
    have hu : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ P 0 (ρ 3) ∪ rd ℕ (ρ 0)) := (hPd 0 3).union he
    have hVn : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ {j : ℕ | (de ℕ (ρ 1), j) ∈ V}) :=
      .setOf (Term.mem (.prodMk (w 2) (w 0)) (.const hV))
    have hHn : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ {q : ℕ × ℕ | (de ℕ (ρ 1), q) ∈ H}) :=
      .setOf (Term.mem (.prodMk (w 2) (.ofDef (.var 0))) (.const hH))
    exact .imp (hInv 1) (.and (hInv 2) (.and (STerm.subset (hPd 0 1) (hPd 0 2))
      (.and (STerm.subset (hPd 1 2) (hPd 1 1))
        (.and (STerm.subset (hPd 0 2) ((hPd 0 1).union (hPd 1 1)))
          (all_real (.imp (STerm.subset he (hPd 1 3)) (DefinablePred.not
            (ex_coded (all_coded (.imp (Term.le (w 1) (w 0)) (.imp
              (Term.mem (w 0) (.const (hm B hB)))
                (.iff (Term.mem (w 0) (hdef _ hu).shift.shift)
                  (Term.mem (w 0) (pull_sterm hVn hHn hu).shift.shift)))))))))))))
  have hInvI {X : ZFSet.{u}} : Inv X → (P 1 X).Infinite := fun h ↦
    infinite_of_forall_exists_le fun m ↦ let ⟨l, h1, h2⟩ := h.1 m; ⟨l, h2, h1.le⟩
  obtain ⟨f, hfN, h0, hstep⟩ := exists_omega_chain_of_step (M := N)
    (powersetIn_mem omega_mem) (hmk (p := ∅) (STerm.real (.setOf (.prop' False))) hB) hS
    fun n _ X hX ↦ by
      by_cases hI : Inv X
      swap
      · exact ⟨X, hX, fun h ↦ (hI h).elim⟩
      have hVn : Real N {j | (de ℕ n, j) ∈ V} :=
        STerm.real (.setOf (Term.mem (.prodMk (.const _) (w 0)) (.const hV)))
      have hHn : Real N {q : ℕ × ℕ | (de ℕ n, q) ∈ H} :=
        STerm.real (.setOf (Term.mem (.prodMk (.const _) (.ofDef (.var 0))) (.const hH)))
      obtain ⟨d, R', h1, h2, h3, h4, h5, h6, h7⟩ := exists_refuting hΦ hm
        (V := {j | (de ℕ n, j) ∈ V}) hHn (fun j l l' ↦ hf _ j l l') hB
        (hPr (i := 0) hX) (hPr (i := 1) hX) (hInvI hI) hI.2.1
        (disjoint_left.mpr hI.2.2) fun R₀ h ↦ hno R₀ (h.trans hI.2.1)
      refine ⟨mk (P 0 X ∪ d) R', hmk (STerm.real (.union (.const (hPr hX)) (.const h1))) h2,
        fun _ ↦ ?_⟩
      simp only [Inv, hP0, hP1]
      refine ⟨⟨fun m ↦ let ⟨l, h, h'⟩ := h5.exists_gt m; ⟨l, h', h⟩, h4.trans hI.2.1, ?_⟩,
        subset_union_left, h4, union_subset_union_right _ h3, fun e he heR ⟨m, hm'⟩ ↦
          h7 e heR he (eventually_atTop.mpr ⟨m, hm'⟩)⟩
      rintro l (hl | hl) hl'
      exacts [hI.2.2 l hl (h4 hl'), disjoint_left.mp h6 hl hl']
  obtain ⟨hfN, hff⟩ := (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp hfN
  let X (n : ℕ) : ZFSet.{u} := apply f (zfNat n)
  have hX (n : ℕ) : X n ∈ powersetIn N ZFSet.omega := apply_mem_codomain hff (zfNat_mem_omega n)
  have hX0 : X 0 = mk ∅ B := h0
  have hI (n : ℕ) : Inv (X n) := by
    induction n with
    | zero =>
      rw [hX0]
      simp only [Inv, hP0, hP1]
      exact ⟨fun m ↦ let ⟨l, h, h'⟩ := hBi.exists_gt m; ⟨l, h', h⟩, Subset.rfl, by simp⟩
    | succ n ih => exact (hstep n ih).1
  have hs (n : ℕ) := (hstep n (hI n)).2
  have hR {m n : ℕ} (h : m ≤ n) : P 1 (X n) ⊆ P 1 (X m) := by
    induction n, h using Nat.le_induction with
    | base => exact Subset.rfl
    | succ n _ ih => exact (hs n).2.1.trans ih
  have hp {m n : ℕ} (h : m ≤ n) : P 0 (X m) ⊆ P 0 (X n) := by
    induction n, h using Nat.le_induction with
    | base => exact Subset.rfl
    | succ n _ ih => exact ih.trans (hs n).1
  have hpR {m n : ℕ} (h : m ≤ n) : P 0 (X n) ⊆ P 0 (X m) ∪ P 1 (X m) := by
    induction n, h using Nat.le_induction with
    | base => exact subset_union_left
    | succ n h ih => exact (hs n).2.2.1.trans (union_subset ih ((hR h).trans subset_union_right))
  let d : Set ℕ := {l | ∃ n, l ∈ P 0 (X n)}
  have hdN : Real N d := by
    have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
        ∃ Y ∈ powersetIn N ZFSet.omega, ZFSet.pair n Y ∈ f ∧ de ℕ (ρ 0) ∈ P 0 Y) := by
      have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ f) :=
        ((Delta0Pred.pair_mem_const trans nonempty hfN 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
      exact .bex_const trans omega_mem (.bex_const trans (powersetIn_mem omega_mem)
        (.and h2 (Term.mem (w 2) (hPd 0 0))))
    refine STerm.real (.setOf (h1.of_iff fun ρ _ ↦ ⟨?_, fun ⟨n, h⟩ ↦ ?_⟩))
    · rintro ⟨n, hn, Y, hY, h3, h4⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨n, ?_⟩
      rwa [show X n = Y from apply_eq_of_mem (isFunction_of_isFunc hff) h3]
    · exact ⟨_, zfNat_mem_omega n, _, hX n,
        (pair_mem_iff_eq_apply hff (zfNat_mem_omega n)).mpr rfl, h⟩
  have hdB : d ⊆ B := by
    rintro l ⟨n, hn⟩
    have := hpR (Nat.zero_le n) hn
    rw [hX0, hP0, hP1, empty_union] at this
    exact this
  obtain ⟨n, hn⟩ := hcov d hdB hdN
  obtain ⟨m, hm'⟩ := eventually_atTop.mp hn
  refine (hs n).2.2.2 (d \ P 0 (X (n + 1))) (hdN.diff (hPr (hX _))) ?_ ⟨m, ?_⟩
  · rintro l ⟨⟨k, hk⟩, hl⟩
    rcases le_total k (n + 1) with h | h
    exacts [(hl (hp h hk)).elim, (hpR h hk).resolve_left hl]
  · rw [union_sdiff_cancel (show P 0 (X (n + 1)) ⊆ d from fun l hl ↦ ⟨_, hl⟩),
      show de ℕ (zfNat.{u} n) = n from nt_zfNat n]
    exact hm'

end TopologyByExample.Forcing.TrivialInPowerRows
