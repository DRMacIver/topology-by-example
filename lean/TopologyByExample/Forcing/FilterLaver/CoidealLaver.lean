/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealProper
public import TopologyByExample.Forcing.ProperPreservation.OneStep
import all TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
import TopologyByExample.Forcing.Internal.DependentChoice
import Mathlib.Data.Set.Finite.Lattice

/-!
# Laver forcing relative to a family of coideals has the Laver property

Let a function with values in finite sets be named. At a stem `t` a decreasing sequence of
conditions with this stem decides longer and longer parts of the function. A diagonal intersection
of the sets of their first terms gives a member of the coideal at `t`, such that above a term `k`
the parts are decided up to the number of the term before `k`. These numbers increase along
each branch and determine the terms. So there are at most `2 ^ a` sequences with numbers below `a`,
and each of them is responsible for one value at an argument of width `a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias PartitionForcing ProperPreservation CreatureTower

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B C D F G R₀ X Y Z s t v f p q r i x y k l n μ : ZFSet.{u}}

/-! ### Deciding values -/

/-- The value at `i` is decided to be `x` below `q`. -/
private def Settles (P : ForcingPoset V) (D i x q : ZFSet.{u}) : Prop :=
  ∀ r, P.Le r q → ∃ w, P.Le w r ∧ ZFSet.pair w (ZFSet.pair i x) ∈ D

private theorem definable_settles (P : ForcingPoset V) (hD : D ∈ V) :
    Definable3 V (Settles P D) := by
  have hP := P.P_mem
  have hle := definable_le P
  have h : Definable3 V (fun i x q ↦ ∀ r ∈ P.P, P.Le r q →
      ∃ w ∈ P.P, P.Le w r ∧ ZFSet.pair w (ZFSet.pair i x) ∈ D) := by zfdef [hle]
  exact h.of_iff fun ρ _ ↦ ⟨fun h r hr ↦ let ⟨w, _, hw⟩ := h r hr.mem_left hr
    ⟨w, hw⟩, fun h r _ hr ↦ let ⟨w, hw⟩ := h r hr
      ⟨w, hw.1.mem_left, hw⟩⟩

private theorem Settles.below {P : ForcingPoset V} (h : Settles P D i x q) (hr : P.Le r q) :
    Settles P D i x r := fun w hw ↦ h w (hw.trans hr)

private theorem Settles.unique {P : ForcingPoset V} (hD : Table P p Z D) (h : Settles P D i x q)
    (h' : Settles P D i y q) (hq : q ∈ P.P) : x = y := by
  obtain ⟨w, hw, h1⟩ := h q (.refl hq)
  obtain ⟨w', hw', h2⟩ := h' w hw
  exact hD.uniq _ _ _ _ (hD.down _ _ _ _ h1 hw') h2

variable (hC : Family V C)

/-- One value is decided by a condition with the same stem. -/
private theorem exists_settles (hFin : ∀ n, (slice F n).Finite) (hD : Table (poset hC) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    (hX : Body V C X) (hs : s ∈ finSeqs ZFSet.omega) (hp : (poset hC).Le (ZFSet.pair s X) p)
    (i : ℕ) :
    ∃ Y, Body V C Y ∧ Thin s Y X ∧ ∃ x ∈ Z, Settles (poset hC) D (zfNat i) x (ZFSet.pair s Y) := by
  let P := poset hC
  have hDV := hD.mem
  have hiV : zfNat.{u} i ∈ V := trans omega_mem (zfNat_mem_omega i)
  have := (hFin i).to_subtype
  let E (x : slice F i) := ZFSet.sep (fun w ↦ ZFSet.pair w (ZFSet.pair (zfNat i) x.val) ∈ D) P.P
  obtain ⟨Y, hY, hYX, x, hx⟩ := hX.exists_colour hC hs E (fun x ↦ by
      by_cases hxV : x.val ∈ V
      · exact sep_mem_of_definable (by zfdef) P.P_mem
      · refine Eq.mp (congrArg (· ∈ V) ?_) (empty_mem V)
        exact ((ZFSet.eq_empty _).mpr fun w hw ↦
          hxV (hD.pair_mem (ZFSet.mem_sep.mp hw).2).2.2).symm)
    fun r hr ↦ by
      obtain ⟨w, hw, x, hx⟩ := hD.dense _ (zfNat_mem_omega i) r (hr.trans hp)
      exact ⟨⟨x, hDF _ _ _ hx⟩, w, ZFSet.mem_sep.mpr ⟨hw.mem_left, hx⟩, hw⟩
  have hset : Settles P D (zfNat i) x (ZFSet.pair s Y) := fun r hr ↦ by
    obtain ⟨a, ha, w, -, hwr, hwa⟩ := hx r hr
    exact ⟨w, hwr, hD.down _ _ _ _ (ZFSet.mem_sep.mp ha).2 hwa⟩
  obtain ⟨w, -, hw⟩ := hset _ (.refl (hY.mem_P hC hs))
  exact ⟨Y, hY, hYX, x, (hD.sub _ _ _ hw).2.2, hset⟩

/-! ### One node -/

/-- The relation `μ` assigns to each term permitted at `t` a number larger than `n`. Different
terms have different numbers. Above a term with number `l` the values at arguments of width at most
`l` are decided, in the same way for all terms. -/
private def Good (P : ForcingPoset V) (D R₀ Z t n X μ : ZFSet.{u}) : Prop :=
  (∀ k ∈ sec X t, ∃ l ∈ ZFSet.omega, ZFSet.pair k l ∈ μ) ∧
  (∀ k ∈ sec X t, ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ μ → n ∈ l) ∧
  (∀ k ∈ sec X t, ∀ k' ∈ sec X t, ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ μ → ZFSet.pair k' l ∈ μ →
    k = k') ∧
  ∀ i ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair i a ∈ R₀ →
    ∃ x ∈ Z, ∀ k ∈ sec X t, ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ μ → a ⊆ l →
      Settles P D i x (ZFSet.pair (snoc t k) X)

private theorem definable_good (P : ForcingPoset V) (hD : D ∈ V) (hR : R₀ ∈ V) (hZ : Z ∈ V) :
    DefinablePred V fun ρ ↦ Good P D R₀ Z (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hs := definable_settles P hD
  have h0 {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a) (hb : DefTerm V b) :=
    dt_sec (N := V) ha hb
  have h1 : DefinablePred V fun ρ ↦ ∀ k ∈ sec (ρ 2) (ρ 0), ∃ l ∈ ZFSet.omega,
      ZFSet.pair k l ∈ ρ 3 := .ball' (h0 (.var 2) (.var 0)) (by zfdef)
  have h2 : DefinablePred V fun ρ ↦ ∀ k ∈ sec (ρ 2) (ρ 0), ∀ l ∈ ZFSet.omega,
      ZFSet.pair k l ∈ ρ 3 → ρ 1 ∈ l := .ball' (h0 (.var 2) (.var 0)) (by zfdef)
  have h3 : DefinablePred V fun ρ ↦ ∀ k ∈ sec (ρ 2) (ρ 0), ∀ k' ∈ sec (ρ 2) (ρ 0),
      ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ ρ 3 → ZFSet.pair k' l ∈ ρ 3 → k = k' :=
    .ball' (h0 (.var 2) (.var 0)) (.ball' (h0 (.var 3) (.var 1)) (by zfdef))
  have h4 : DefinablePred V fun ρ ↦ ∀ i ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair i a ∈ R₀ →
      ∃ x ∈ Z, ∀ k ∈ sec (ρ 2) (ρ 0), ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ ρ 3 → a ⊆ l →
        Settles P D i x (ZFSet.pair (snoc (ρ 0) k) (ρ 2)) :=
    .ball' (.const omega_mem) (.ball' (.const omega_mem) (.imp (by zfdef) (.bex' (.const hZ)
      (.ball' (h0 (.var 5) (.var 3)) (.ball' (.const omega_mem) (.imp (by zfdef)
        (.imp (by zfdef) (hs.app (.var 4) (.var 2) (.pair (dt_snoc (.var 5) (.var 1))
          (.var 7))))))))))
  exact h1.and (h2.and (h3.and h4))

/-- The number of the largest member of `B` below a given number. -/
private theorem exists_pred {a : ℕ} (hBo : B ⊆ ZFSet.omega) {b : ℕ} (hb : zfNat b ∈ B)
    (hba : b < a) : ∃ c : ℕ, zfNat.{u} c ∈ B ∧ c < a ∧ b ≤ c ∧
      ∀ j ∈ B, j ∈ zfNat a → j ⊆ zfNat c := by
  classical
  let Q (c : ℕ) := zfNat.{u} c ∈ B ∧ c < a
  have h0 : Q b := ⟨hb, hba⟩
  have h1 : Q (Nat.findGreatest Q a) := Nat.findGreatest_spec hba.le h0
  refine ⟨_, h1.1, h1.2, Nat.le_findGreatest hba.le h0, fun j hj hja ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hBo hj)
  have hja := zfNat_mem_iff.mp hja
  exact zfNat_subset_iff.mpr (Nat.le_findGreatest hja.le ⟨hj, hja⟩)

/-- A decreasing sequence of conditions with the same stem which decide longer and longer
parts of the function. -/
private theorem exists_chain (hFin : ∀ n, (slice F n).Finite) (hD : Table (poset hC) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hρg : Grows ρ)
    (hX : Body V C X) (ht : t ∈ finSeqs ZFSet.omega) (hp : (poset hC).Le (ZFSet.pair t X) p) :
    ∃ f ∈ V, (∀ j : ℕ, Body V C (apply f (zfNat j)) ∧ Thin t (apply f (zfNat j)) X) ∧
      ZFSet.IsFunc ZFSet.omega (bodies V C) f ∧
      (∀ j : ℕ, Thin t (apply f (zfNat (j + 1))) (apply f (zfNat j))) ∧
      ∀ i j : ℕ, ρ i ≤ j → ∃ x ∈ Z,
        Settles (poset hC) D (zfNat i) x (ZFSet.pair t (apply f (zfNat (j + 1)))) := by
  let P := poset hC
  have hB : bodies V C ∈ V := bodies_mem hC.mem
  have hXV := hX.mem
  have htV := seq_mem (N := V) ht
  have hZ := hD.set
  have hR := hρ.mem
  have hth := definable_thin (N := V)
  have hset := definable_settles P hD.mem
  let S := ZFSet.sep (fun Y ↦ Thin t Y X) (bodies V C)
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hth]) hB
  have hSi {Y} : Y ∈ S ↔ Body V C Y ∧ Thin t Y X :=
    ZFSet.mem_sep.trans (and_congr_left' mem_bodies)
  obtain ⟨f, hf, hff, -, hfs⟩ := exists_sequence_of_definable hS (hSi.mpr ⟨hX, .refl⟩)
    (R := fun j Y W ↦ Thin t W Y ∧ ∀ i ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair i a ∈ R₀ →
      a ⊆ j → ∃ x ∈ Z, Settles P D i x (ZFSet.pair t W)) (by zfdef [hth, hset])
    fun j hj Y hY ↦ by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨hY, hYX⟩ := hSi.mp hY
      obtain ⟨m, hm⟩ := hρg (j + 1)
      have key (m : ℕ) : ∃ W, Body V C W ∧ Thin t W Y ∧ ∀ i < m, ∃ x ∈ Z,
          Settles P D (zfNat i) x (ZFSet.pair t W) := by
        induction m with
        | zero => exact ⟨Y, hY, .refl, by simp⟩
        | succ m ih =>
          obtain ⟨W, hW, hWY, hWs⟩ := ih
          obtain ⟨W', hW', hWW, x, hx, hs⟩ := exists_settles hC hFin hD hDF hW ht
            ((hX.thin_le hC ht hW (hWY.trans hYX)).trans hp) m
          refine ⟨W', hW', hWW.trans hWY, fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · obtain ⟨x, hx, hs⟩ := hWs i hi
            exact ⟨x, hx, hs.below (hW.thin_le hC ht hW' hWW)⟩
          · exact ⟨x, hx, hs⟩
      obtain ⟨W, hW, hWY, hWs⟩ := key m
      refine ⟨W, hSi.mpr ⟨hW, hWY.trans hYX⟩, hWY, fun i hi a _ hia haj ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := hρ.eq hia
      refine hWs i (not_le.mp fun hmi ↦ ?_)
      have := zfNat_subset_iff.mp haj
      have := hm i hmi
      omega
  have hfS (j : ℕ) := hSi.mp (apply_mem_codomain hff (zfNat_mem_omega j))
  refine ⟨f, hf, hfS, ⟨fun z hz ↦ ?_, hff.2⟩, fun j ↦ (hfs _ (zfNat_mem_omega j)).1,
    fun i j hij ↦ (hfs _ (zfNat_mem_omega j)).2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega _)
      (hρ.val i) (zfNat_subset_iff.mpr hij)⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hb).1⟩

/-- A diagonal intersection of the first terms of a decreasing sequence of conditions. -/
private theorem exists_diag (ht : t ∈ finSeqs ZFSet.omega) (hf : f ∈ V)
    (hff : ZFSet.IsFunc ZFSet.omega (bodies V C) f)
    (hfs : ∀ j : ℕ, Thin t (apply f (zfNat (j + 1))) (apply f (zfNat j))) (hC : Family V C) :
    ∃ B ∈ sec C t, B ⊆ sec (apply f ∅) t ∧ ∀ n : ℕ, zfNat n ∈ B → ∀ k ∈ B, zfNat n ∈ k →
      k ∈ sec (apply f (zfNat (n + 1))) t := by
  have hB : bodies V C ∈ V := bodies_mem hC.mem
  have htV := seq_mem (N := V) ht
  have hH := hC.coideal t ht
  have hHV := hH.mem
  let g := ZFSet.pairSep (fun j A ↦ ∃ Y ∈ bodies V C, ZFSet.pair j Y ∈ f ∧ A = sec Y t)
    ZFSet.omega (sec C t)
  have hg : g ∈ V := pairSep_mem (by zfdef [dt_sec (N := V) (.var 0) (.const htV)])
    omega_mem hHV
  have hfi := isFunction_of_isFunc hff
  have hfb (j : ℕ) : apply f (zfNat j) ∈ bodies V C := apply_mem_codomain hff (zfNat_mem_omega j)
  have hgi (j : ℕ) (A) : ZFSet.pair (zfNat j) A ∈ g ↔ A = sec (apply f (zfNat j)) t := by
    constructor
    · intro hz
      obtain ⟨_, -, _, -, he, Y, -, hY, hA⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hA, apply_eq_of_mem hfi hY]
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _, (mem_bodies.mp (hfb j)).part t ht, rfl,
        _, hfb j, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega j), rfl⟩
  have hgf : ZFSet.IsFunc ZFSet.omega (sec C t) g := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, Y, hY, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hY⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, (hgi n _).mpr rfl, fun Y hY ↦ (hgi n Y).mp hY⟩
  have hga (n : ℕ) : apply g (zfNat n) = sec (apply f (zfNat n)) t :=
    apply_eq_of_mem (isFunction_of_isFunc hgf) ((hgi n _).mpr rfl)
  obtain ⟨B, hB, hB0, hBd⟩ := hH.diag g hg hgf fun n ↦ by
    rw [hga, hga]
    exact hfs n t ht fun _ h ↦ h
  refine ⟨B, hB, hga 0 ▸ hB0, fun n hn k hk hnk ↦ hga (n + 1) ▸ hBd n hn k hk hnk⟩

/-- Each condition has a good stronger condition with the same stem. -/
private theorem exists_good (hFin : ∀ n, (slice F n).Finite) (hD : Table (poset hC) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hρg : Grows ρ)
    (hX : Body V C X) (ht : t ∈ finSeqs ZFSet.omega) (hp : (poset hC).Le (ZFSet.pair t X) p)
    (n : ℕ) : ∃ Y, Body V C Y ∧ Thin t Y X ∧
      ∃ μ ∈ powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega),
        Good (poset hC) D R₀ Z t (zfNat n) Y μ := by
  let P := poset hC
  have hBV : bodies V C ∈ V := bodies_mem hC.mem
  have htV := seq_mem (N := V) ht
  have hH := hC.coideal t ht
  obtain ⟨f, hf, hfb, hff, hfs, hfd⟩ := exists_chain hC hFin hD hDF hρ hρg hX ht hp
  obtain ⟨B, hB, hB0, hBd⟩ := exists_diag ht hf hff hfs hC
  have hBo := (hH.inf B hB).1
  have hBm := hH.trans_mem hB
  have hmono {i j : ℕ} (hij : i ≤ j) : Thin t (apply f (zfNat j)) (apply f (zfNat i)) := by
    induction j, hij using Nat.le_induction with
    | base => exact .refl
    | succ j _ ih => exact (hfs j).trans ih
  obtain ⟨b, hb, hnb⟩ := (hH.inf B hB).2 _ (zfNat_mem_omega n)
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp (hBo hb)
  have hnb := zfNat_mem_iff.mp hnb
  let A := beyond (zfNat b) B
  have hA : A ∈ sec C t := hH.beyond_mem hB (zfNat_mem_omega b)
  have hAV := hH.trans_mem hA
  let μ := ZFSet.pairSep (fun k l ↦ k ∈ A ∧ l ∈ B ∧ l ∈ k ∧ ∀ j ∈ B, j ∈ k → j ⊆ l)
    ZFSet.omega ZFSet.omega
  have hμ : μ ∈ V := pairSep_mem (by zfdef) omega_mem omega_mem
  have hμi {k l} : ZFSet.pair k l ∈ μ ↔ k ∈ A ∧ l ∈ B ∧ l ∈ k ∧ ∀ j ∈ B, j ∈ k → j ⊆ l := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨_, hBo (beyond_subset h.1), _, hBo h.2.1, rfl, h⟩⟩
    rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hex {k} (hk : k ∈ A) : ∃ l : ℕ, n < l ∧ ZFSet.pair k (zfNat l) ∈ μ := by
    obtain ⟨hkB, hbk⟩ := mem_beyond.mp hk
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hBo hkB)
    obtain ⟨c, hc, hca, hbc, h⟩ := exists_pred hBo hb (zfNat_mem_iff.mp hbk)
    exact ⟨c, by omega, hμi.mpr ⟨hk, hc, zfNat_mem_iff.mpr hca, h⟩⟩
  obtain ⟨Y, hY, hYX, hYt, hYk⟩ := hX.exists_glue hC ht hA
    (fun k hk ↦ (hfb 0).2 t ht (fun _ h ↦ h) (hB0 (beyond_subset hk)))
    (Q := fun k G ↦ ∃ l ∈ ZFSet.omega, ZFSet.pair k l ∈ μ ∧ ∀ W ∈ bodies V C,
      ZFSet.pair (insert l l) W ∈ f → Thin (snoc t k) G W)
    (by zfdef [definable_thin (N := V), dt_snoc (N := V) (.const htV) (.var 2)]) fun k hk ↦ by
      obtain ⟨l, -, hl⟩ := hex hk
      refine ⟨_, (hfb (l + 1)).1, (hfb (l + 1)).2.mono (subset_snoc _ _), _, zfNat_mem_omega l, hl,
        fun W _ hW ↦ ?_⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hW
      exact .refl
  have hfun {k l l'} (h : ZFSet.pair k l ∈ μ) (h' : ZFSet.pair k l' ∈ μ) : l = l' := by
    obtain ⟨-, h1, h2, h3⟩ := hμi.mp h
    obtain ⟨-, h1', h2', h3'⟩ := hμi.mp h'
    exact sub_antisymm (h3' _ h1 h2) (h3 _ h1' h2')
  have hYl {k} {l : ℕ} (hk : k ∈ A) (hl : ZFSet.pair k (zfNat l) ∈ μ) :
      Thin (snoc t k) Y (apply f (zfNat (l + 1))) := by
    obtain ⟨W, hW, ⟨l', -, hl', h⟩, hYW⟩ := hYk k hk
    obtain rfl := hfun hl hl'
    refine hYW.trans (h _ (mem_bodies.mpr (hfb _).1) ?_)
    exact pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega (l + 1))
  refine ⟨Y, hY, hYX, μ, (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨hμ, fun z hz ↦ ?_⟩,
    fun k hk ↦ ?_, fun k hk l hl hkl ↦ ?_, fun k hk k' hk' l hl hkl hkl' ↦ ?_,
    fun i hi a ha hia ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨l, -, hl⟩ := hex (hYt ▸ hk)
    exact ⟨_, zfNat_mem_omega l, hl⟩
  · obtain ⟨m, hm, h⟩ := hex (hYt ▸ hk)
    exact hfun h hkl ▸ zfNat_mem_iff.mpr hm
  · obtain ⟨h0, h1, h2, h3⟩ := hμi.mp hkl
    obtain ⟨h0', h1', h2', h3'⟩ := hμi.mp hkl'
    have hkB := beyond_subset h0
    have hkB' := beyond_subset h0'
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (hBo hkB)
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp (hBo hkB')
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    have h2 := zfNat_mem_iff.mp h2
    have h2' := zfNat_mem_iff.mp h2'
    rcases lt_trichotomy a b with h | rfl | h
    · have := zfNat_subset_iff.mp (h3' _ hkB (zfNat_mem_iff.mpr h))
      omega
    · rfl
    · have := zfNat_subset_iff.mp (h3 _ hkB' (zfNat_mem_iff.mpr h))
      omega
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl := hρ.eq hia
    obtain ⟨x, hx, hs⟩ := hfd i (ρ i) le_rfl
    refine ⟨x, hx, fun k hk l hl hkl hal ↦ hs.below ?_⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    have hal := zfNat_subset_iff.mp hal
    have hkA : k ∈ A := hYt ▸ hk
    obtain ⟨-, h1, h2, -⟩ := hμi.mp hkl
    have hko := hBo (beyond_subset hkA)
    have hle := hmono (Nat.succ_le_succ hal)
    exact (hfb _).1.le hC ht hY (snoc_mem_finSeqs ht hko)
      (.step .refl ht hko (hle t ht (fun _ h ↦ h) (hBd l h1 k (beyond_subset hkA) h2)))
      ((hYl hkA hkl).trans (hle.mono (subset_snoc _ _)))

/-! ### The tree of good conditions -/

/-- A tree of good conditions: at each sequence `t` a number `m t`, a set of permitted terms `K t`
and numbers `μ t` for the terms are given, and the number of `t` followed by `k` is that of `k`. -/
private structure Tree (hC : Family V C) (D R₀ Z s F Φ G : ZFSet.{u}) (m : ZFSet.{u} → ℕ)
    (K μ : ZFSet.{u} → ZFSet.{u}) : Prop where
  val : ∀ t ∈ finSeqs ZFSet.omega, ZFSet.pair t (ZFSet.pair (zfNat (m t))
    (ZFSet.pair (K t) (μ t))) ∈ Φ
  uniq : ∀ t ∈ finSeqs ZFSet.omega, ∀ n X ν, ZFSet.pair t (ZFSet.pair n (ZFSet.pair X ν)) ∈ Φ →
    n = zfNat (m t) ∧ X = K t ∧ ν = μ t
  start : m s = 0
  body : ∀ t ∈ finSeqs ZFSet.omega, Body V C (K t)
  sub : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → Thin t (K t) F
  good : ∀ t ∈ finSeqs ZFSet.omega, Reach s F t →
    Good (poset hC) D R₀ Z t (zfNat (m t)) (K t) (μ t)
  next : ∀ t ∈ finSeqs ZFSet.omega, Reach s F t → ∀ k ∈ sec (K t) t,
    ZFSet.pair k (zfNat (m (snoc t k))) ∈ μ t
  diag : Body V C G
  diag_sec : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → sec G t = sec (K t) t
  diag_thin : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → Thin t G (K t)

/-- Below a condition there is a tree of good conditions. -/
private theorem exists_tree (hFin : ∀ n, (slice F n).Finite) (hD : Table (poset hC) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    {ρ : ℕ → ℕ} (hρ : Width V ρ R₀) (hρg : Grows ρ)
    (hX : Body V C X) (hs : s ∈ finSeqs ZFSet.omega) (hp : (poset hC).Le (ZFSet.pair s X) p) :
    ∃ Φ ∈ V, ∃ G m K μ, Tree hC D R₀ Z s X Φ G m K μ := by
  let P := poset hC
  have hFS : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hBV : bodies V C ∈ V := bodies_mem hC.mem
  have hsV := seq_mem (N := V) hs
  have hXV := hX.mem
  have hth := definable_thin (N := V)
  have hre := definable_reach (N := V)
  have hgd := definable_good P hD.mem hρ.mem hD.set
  let W := powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hW : W ∈ V := powersetIn_mem (prod_mem omega_mem omega_mem)
  let A := ZFSet.prod ZFSet.omega (ZFSet.prod (bodies V C) W)
  have hA : A ∈ V := prod_mem omega_mem (prod_mem hBV hW)
  obtain ⟨X₀, hX₀, hX₀X, μ₀, hμ₀, hg₀⟩ := exists_good hC hFin hD hDF hρ hρg hX hs hp 0
  let E (t x k y : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, ∃ Y ∈ bodies V C, ∃ ν ∈ W,
    x = ZFSet.pair m (ZFSet.pair Y ν) ∧ ∃ m' ∈ ZFSet.omega, ∃ Y' ∈ bodies V C, ∃ ν' ∈ W,
      y = ZFSet.pair m' (ZFSet.pair Y' ν') ∧ Thin (snoc t k) Y' Y ∧
        (Thin t Y X → Reach s X (snoc t k) → Good P D R₀ Z t m Y ν →
          (k ∈ sec Y t → ZFSet.pair k m' ∈ ν) ∧ Good P D R₀ Z (snoc t k) m' Y' ν')
  have hE : DefinablePred V fun ρ ↦ E (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
    have hg1 : DefinablePred V fun ρ ↦ Good P D R₀ Z (ρ 6) (ρ 5) (ρ 4) (ρ 3) :=
      app4 hgd (.var 6) (.var 5) (.var 4) (.var 3)
    have hg2 : DefinablePred V fun ρ ↦ Good P D R₀ Z (snoc (ρ 6) (ρ 8)) (ρ 2) (ρ 1) (ρ 0) :=
      app4 hgd (dt_snoc (.var 6) (.var 8)) (.var 2) (.var 1) (.var 0)
    have h1 : DefinablePred V fun ρ ↦ Thin (snoc (ρ 6) (ρ 8)) (ρ 1) (ρ 4) :=
      hth.app (dt_snoc (.var 6) (.var 8)) (.var 1) (.var 4)
    have h2 : DefinablePred V fun ρ ↦ Reach s X (snoc (ρ 6) (ρ 8)) :=
      hre.app (.const hsV) (.const hXV) (dt_snoc (.var 6) (.var 8))
    have h3 : DefinablePred V fun ρ ↦ ρ 8 ∈ sec (ρ 4) (ρ 6) :=
      .mem' (.var 8) (dt_sec (.var 4) (.var 6))
    refine DefinablePred.bex' (.const omega_mem) ?_
    refine DefinablePred.bex' (.const hBV) ?_
    refine DefinablePred.bex' (.const hW) ?_
    refine DefinablePred.and (by zfdef) ?_
    refine DefinablePred.bex' (.const omega_mem) ?_
    refine DefinablePred.bex' (.const hBV) ?_
    refine DefinablePred.bex' (.const hW) ?_
    refine DefinablePred.and (by zfdef) (DefinablePred.and h1 ?_)
    refine DefinablePred.imp (by zfdef [hth]) (DefinablePred.imp h2 (DefinablePred.imp hg1 ?_))
    exact DefinablePred.and (DefinablePred.imp h3 (by zfdef)) hg2
  obtain ⟨Φ, hΦ, hΦf, hΦs, hΦE⟩ := exists_recursion hs hA
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ZFSet.pair_mem_prod.mpr
      ⟨mem_bodies.mpr hX₀, hμ₀⟩⟩) hE fun t ht hst z hz k hk ↦ by
      obtain ⟨m, hm, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨Y, hY, ν, hν, rfl⟩ := ZFSet.mem_prod.mp hx
      have hsk := snoc_mem_finSeqs ht hk
      by_cases h : Thin t Y X ∧ Reach s X (snoc t k) ∧ Good P D R₀ Z t m Y ν
      · obtain ⟨h1, h2, h3⟩ := h
        obtain ⟨l, hl⟩ : ∃ l : ℕ, k ∈ sec Y t → ZFSet.pair k (zfNat l) ∈ ν := by
          by_cases hkY : k ∈ sec Y t
          · obtain ⟨l, hl, h⟩ := h3.1 k hkY
            obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
            exact ⟨l, fun _ ↦ h⟩
          · exact ⟨0, fun h ↦ (hkY h).elim⟩
        obtain ⟨Y', hY', hYY, ν', hν', hg⟩ := exists_good hC hFin hD hDF hρ hρg
          (mem_bodies.mp hY) hsk ((hX.le hC hs (mem_bodies.mp hY) hsk h2
            (h1.mono (subset_snoc _ _))).trans hp) l
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, ZFSet.pair_mem_prod.mpr
          ⟨mem_bodies.mpr hY', hν'⟩⟩, m, hm, Y, hY, ν, hν, rfl, _, zfNat_mem_omega l, Y',
            mem_bodies.mpr hY', ν', hν', rfl, hYY, fun _ _ _ ↦ ⟨hl, hg⟩⟩
      · exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.pair_mem_prod.mpr ⟨hY, hν⟩⟩, m, hm, Y, hY, ν,
          hν, rfl, m, hm, Y, hY, ν, hν, rfl, .refl, fun h1 h2 h3 ↦ (h ⟨h1, h2, h3⟩).elim⟩
  have hΦi := isFunction_of_isFunc hΦf
  have hval : ∀ t, ∃ (m : ℕ) (Y ν : ZFSet.{u}), t ∈ finSeqs ZFSet.omega →
      apply Φ t = ZFSet.pair (zfNat m) (ZFSet.pair Y ν) ∧ Body V C Y ∧ ν ∈ W := by
    intro t
    by_cases ht : t ∈ finSeqs ZFSet.omega
    · obtain ⟨m, hm, x, hx, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hΦf ht)
      obtain ⟨Y, hY, ν, hν, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, Y, ν, fun _ ↦ ⟨he, mem_bodies.mp hY, hν⟩⟩
    · exact ⟨0, ∅, ∅, fun h ↦ (ht h).elim⟩
  choose m K μ hK using hval
  have hin {t} (ht : t ∈ finSeqs ZFSet.omega) :
      ZFSet.pair t (ZFSet.pair (zfNat (m t)) (ZFSet.pair (K t) (μ t))) ∈ Φ :=
    (hK t ht).1 ▸ pair_apply_mem hΦi ((dom_eq_of_isFunc hΦf).symm ▸ ht)
  have huniq : ∀ t ∈ finSeqs ZFSet.omega, ∀ n X ν,
      ZFSet.pair t (ZFSet.pair n (ZFSet.pair X ν)) ∈ Φ →
        n = zfNat (m t) ∧ X = K t ∧ ν = μ t := fun t ht n X ν h ↦ by
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hΦi.2 _ _ _ h (hin ht))
    exact ⟨h1, ZFSet.pair_inj.mp h2⟩
  have hstep : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ k ∈ ZFSet.omega,
      Thin (snoc t k) (K (snoc t k)) (K t) ∧ (Thin t (K t) X → Reach s X (snoc t k) →
        Good P D R₀ Z t (zfNat (m t)) (K t) (μ t) →
          (k ∈ sec (K t) t → ZFSet.pair k (zfNat (m (snoc t k))) ∈ μ t) ∧
            Good P D R₀ Z (snoc t k) (zfNat (m (snoc t k))) (K (snoc t k)) (μ (snoc t k))) := by
    intro t ht hst k hk
    obtain ⟨a, -, Y, -, ν, -, he, a', -, Y', -, ν', -, he', h⟩ := hΦE t ht hst k hk
    rw [(hK t ht).1] at he
    rw [(hK _ (snoc_mem_finSeqs ht hk)).1] at he'
    obtain ⟨rfl, h1⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp ((hK s hs).1.symm.trans hΦs)
  obtain ⟨hKs, hμs⟩ := ZFSet.pair_inj.mp h2
  have hms : m s = 0 := zfNat_injective h1
  have hinv : ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → Thin t (K t) X ∧
      (Reach s X t → Good P D R₀ Z t (zfNat (m t)) (K t) (μ t)) := by
    intro t ht hst
    refine seq_induction hs (P := fun t ↦ Thin t (K t) X ∧
      (Reach s X t → Good P D R₀ Z t (zfNat (m t)) (K t) (μ t))) ?_
      (fun t ht hst k hk ih ↦ ?_) ht hst
    · rw [hms, hKs, hμs]
      exact ⟨hX₀X, fun _ ↦ hg₀⟩
    · obtain ⟨h1, h2⟩ := hstep t ht hst k hk
      exact ⟨h1.trans (ih.1.mono (subset_snoc _ _)), fun h ↦
        (h2 ih.1 h (ih.2 (h.initial hst (subset_snoc _ _)))).2⟩
  let f := ZFSet.pairSep (fun t Y ↦ ∃ a ∈ ZFSet.omega, ∃ ν ∈ W,
    ZFSet.pair t (ZFSet.pair a (ZFSet.pair Y ν)) ∈ Φ) (finSeqs ZFSet.omega) (bodies V C)
  have hf : f ∈ V := pairSep_mem (by zfdef) hFS hBV
  have hfi {t Y} (ht : t ∈ finSeqs ZFSet.omega) : ZFSet.pair t Y ∈ f ↔ Y = K t := by
    refine ZFSet.mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨_, -, _, -, he, a, -, ν, -, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (huniq _ ht _ _ _ h).2.1
    · rintro rfl
      exact ⟨t, ht, K t, mem_bodies.mpr (hK t ht).2.1, rfl, _, zfNat_mem_omega _, _,
        (hK t ht).2.2, hin ht⟩
  have hff : ZFSet.IsFunc (finSeqs ZFSet.omega) (bodies V C) f := by
    refine ⟨fun z hz ↦ ?_, fun t ht ↦ ⟨K t, (hfi ht).mpr rfl, fun Y hY ↦ (hfi ht).mp hY⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hfa {t} (ht : t ∈ finSeqs ZFSet.omega) : apply f t = K t :=
    apply_eq_of_mem (isFunction_of_isFunc hff) ((hfi ht).mpr rfl)
  obtain ⟨G, hG, hGf⟩ := hX.exists_diagonal hs hBV (fun Y hY ↦ mem_bodies.mp hY) hf hff
    fun t ht hst k hk ↦ by
      rw [hfa ht, hfa (snoc_mem_finSeqs ht hk)]
      exact (hstep t ht hst k hk).1
  refine ⟨Φ, hΦ, G, m, K, μ, fun t ht ↦ hin ht, huniq, hms, fun t ht ↦ (hK t ht).2.1,
    fun t ht hst ↦ (hinv t ht hst).1, fun t ht hst ↦ (hinv t ht hst.1).2 hst,
    fun t ht hst k hk ↦ ?_, hG, fun t ht hst ↦ hfa ht ▸ (hGf t ht hst).1,
    fun t ht hst ↦ hfa ht ▸ (hGf t ht hst).2⟩
  have hko := (hK t ht).2.1.omega hk
  have hKX := (hinv t ht hst.1).1
  exact ((hstep t ht hst.1 k hko).2 hKX (hst.step ht hko (hKX t ht (fun _ h ↦ h) hk))
    ((hinv t ht hst.1).2 hst)).1 hk

namespace Tree

variable {hC} {Φ : ZFSet.{u}} {m : ZFSet.{u} → ℕ} {K : ZFSet.{u} → ZFSet.{u}}
  {N : ZFSet.{u} → ZFSet.{u}}

/-- The sequences with small numbers. -/
private def low (s G : ZFSet.{u}) (m : ZFSet.{u} → ℕ) (a : ℕ) : Set ZFSet.{u} :=
  {t | t ∈ finSeqs ZFSet.omega ∧ Reach s G t ∧ (t = s ∨ m t < a)}

/-- There are few sequences with small numbers. -/
private theorem low_le (h : Tree hC D R₀ Z s F Φ G m K N) (hs : s ∈ finSeqs ZFSet.omega) (a : ℕ) :
    (low s G m a).encard ≤ 2 ^ a := by
  classical
  induction a with
  | zero =>
    refine (Set.encard_le_encard (t := {s}) fun t ht ↦ ?_).trans (by simp)
    exact ht.2.2.resolve_right (Nat.not_lt_zero _)
  | succ a ih =>
    let g (t : ZFSet.{u}) : ZFSet.{u} := snoc t (Classical.epsilon fun k ↦
      k ∈ sec (K t) t ∧ ZFSet.pair k (zfNat a) ∈ N t)
    have hsub : low s G m (a + 1) ⊆ low s G m a ∪ g '' low s G m a := by
      rintro t ⟨ht, hst, hta⟩
      by_cases hts : t = s
      · exact .inl ⟨ht, hst, .inl hts⟩
      have hta := hta.resolve_left hts
      rcases Nat.lt_succ_iff_lt_or_eq.mp hta with hlt | heq
      · exact .inl ⟨ht, hst, .inr hlt⟩
      refine .inr ?_
      refine hst.rec_on hs ht (P := fun t ↦ t ≠ s → m t = a → t ∈ g '' low s G m a)
        (fun h ↦ (h rfl).elim) (fun t ht hst k hk hkG _ _ hma ↦ ?_) hts heq
      rw [h.diag_sec t ht hst.1] at hkG
      have hstF := hst.mono ((h.diag_thin s hs fun _ h ↦ h).trans (h.sub s hs fun _ h ↦ h))
      have hn := h.next t ht hstF k hkG
      rw [hma] at hn
      have hgd := h.good t ht hstF
      have hlt := zfNat_mem_iff.mp (hgd.2.1 k hkG _ (zfNat_mem_omega a) hn)
      refine ⟨t, ⟨ht, hst, .inr hlt⟩, ?_⟩
      have he := Classical.epsilon_spec (p := fun k ↦
        k ∈ sec (K t) t ∧ ZFSet.pair k (zfNat a) ∈ N t) ⟨k, hkG, hn⟩
      exact congrArg (snoc t) (hgd.2.2.1 _ he.1 _ hkG _ (zfNat_mem_omega a) he.2 hn)
    refine (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans ?_)
    rw [pow_succ, mul_two]
    exact add_le_add ih ((Set.encard_image_le _ _).trans ih)

/-- Along each branch the numbers pass each bound. -/
private theorem exists_cross (h : Tree hC D R₀ Z s F Φ G m K N) (hs : s ∈ finSeqs ZFSet.omega)
    {X : ZFSet.{u}} (hX : Body V C X) (ht : t ∈ finSeqs ZFSet.omega)
    (hst : Reach s G t) (hXG : Thin t X G) {a : ℕ} (ha : 1 ≤ a) :
    ∃ v ∈ finSeqs ZFSet.omega, Reach t X v ∧ ∃ u ∈ finSeqs ZFSet.omega, Reach s G u ∧ m u < a ∧
      ∃ k ∈ sec (K u) u, a ≤ m (snoc u k) ∧ snoc u k ⊆ v ∧ Reach s G v := by
  have hGF : Thin s G F := (h.diag_thin s hs fun _ h ↦ h).trans (h.sub s hs fun _ h ↦ h)
  have hinc {u k} (hu : u ∈ finSeqs ZFSet.omega) (hsu : Reach s G u) (hk : k ∈ sec G u) :
      m u < m (snoc u k) := by
    rw [h.diag_sec u hu hsu.1] at hk
    exact zfNat_mem_iff.mp ((h.good u hu (hsu.mono hGF)).2.1 k hk _ (zfNat_mem_omega _)
      (h.next u hu (hsu.mono hGF) k hk))
  have key (j : ℕ) : ∃ v ∈ finSeqs ZFSet.omega, Reach t X v ∧ j ≤ m v := by
    induction j with
    | zero => exact ⟨t, ht, .refl, Nat.zero_le _⟩
    | succ j ih =>
      obtain ⟨v, hv, htv, hj⟩ := ih
      obtain ⟨k, hk, hkX, -⟩ := hX.exists_large hC hv ZFSet.omega_zero
      have hkG := hXG v hv htv.1 hkX
      have := hinc hv (hst.trans (htv.mono hXG) ht hv) hkG
      exact ⟨_, snoc_mem_finSeqs hv hk, htv.step hv hk hkX, by omega⟩
  obtain ⟨v, hv, htv, hav⟩ := key a
  have hsv := hst.trans (htv.mono hXG) ht hv
  refine ⟨v, hv, htv, ?_⟩
  have := hsv.rec_on hs hv (P := fun v ↦ m v < a ∨ ∃ u ∈ finSeqs ZFSet.omega, Reach s G u ∧
    m u < a ∧ ∃ k ∈ sec (K u) u, a ≤ m (snoc u k) ∧ snoc u k ⊆ v) (.inl (by rw [h.start]; omega))
    fun v hv hsv k _ hkG ih ↦ by
      rcases ih with ih | ⟨u, hu, hsu, hua, l, hl, hal, hlv⟩
      · by_cases hlt : m (snoc v k) < a
        · exact .inl hlt
        · exact .inr ⟨v, hv, hsv, ih, k, h.diag_sec v hv hsv.1 ▸ hkG, not_lt.mp hlt, fun _ h ↦ h⟩
      · exact .inr ⟨u, hu, hsu, hua, l, hl, hal, fun _ h ↦ subset_snoc _ _ (hlv h)⟩
  obtain ⟨u, hu, hsu, hua, k, hk, hak, hkv⟩ := this.resolve_left (not_lt.mpr hav)
  exact ⟨u, hu, hsu, hua, k, hk, hak, hkv, hsv⟩

end Tree

/-- **Laver forcing relative to a family of selective coideals has the Laver property.** -/
theorem hasLaverProperty_poset : HasLaverProperty (poset hC) := by
  refine .of_hit fun c γ hc hg h1 Z p₀ D F _ hFin hD hDF hp₀ ↦ ?_
  let P := poset hC
  obtain ⟨ρ, R₀, hρ, hρg, hρc⟩ := hc.exists_log hg h1
  have hR₀ := hρ.mem
  have hDV := hD.mem
  have hZ := hD.set
  have hset := definable_settles P hDV
  have hre := definable_reach (N := V)
  have hFS : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hBV : bodies V C ∈ V := bodies_mem hC.mem
  obtain ⟨M, hM⟩ := hρg 1
  obtain ⟨p, hp, hpd⟩ := hD.decide_many (.refl hp₀) M
  obtain ⟨s, hs, A, hA, rfl⟩ := (mem_poset hC).mp hp.mem_left
  obtain ⟨Φ, hΦ, G, m, K, μ, hT⟩ := exists_tree hC hFin hD hDF hρ hρg hA hs hp
  have hG := hT.diag
  have hGV := hG.mem
  have hsV := seq_mem (N := V) hs
  have hGA : Thin s G A := (hT.diag_thin s hs fun _ h ↦ h).trans (hT.sub s hs fun _ h ↦ h)
  let W := powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hW : W ∈ V := powersetIn_mem (prod_mem omega_mem omega_mem)
  let T (i x : ZFSet.{u}) := ∃ t ∈ finSeqs ZFSet.omega, Reach s G t ∧ ∃ n ∈ ZFSet.omega,
    ∃ Y ∈ V, ∃ ν ∈ V, ZFSet.pair t (ZFSet.pair n (ZFSet.pair Y ν)) ∈ Φ ∧
      ∃ a ∈ ZFSet.omega, ZFSet.pair i a ∈ R₀ ∧ n ∈ a ∧ ∃ k ∈ sec Y t, ∃ l ∈ ZFSet.omega,
        ZFSet.pair k l ∈ ν ∧ a ⊆ l ∧ Settles P D i x (ZFSet.pair (snoc t k) Y)
  have hTd : Definable2 V T := by
    have hs1 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦
        Settles P D (ρ 7) (ρ 8) (ZFSet.pair (snoc (ρ 6) (ρ 1)) (ρ 4))) :=
      hset.app (.var 7) (.var 8) (.pair (dt_snoc (.var 6) (.var 1)) (.var 4))
    unfold T
    zfdef [hre, hs1, dt_sec (N := V) (.var 2) (.var 4)]
  let S := ZFSet.pairSep (fun i x ↦ (i ∈ zfNat M ∧ ZFSet.pair (ZFSet.pair s A)
    (ZFSet.pair i x) ∈ D) ∨ (i ∉ zfNat M ∧ T i x)) ZFSet.omega Z
  have hpV : ZFSet.pair s A ∈ V := trans P.P_mem hp.mem_left
  have hMV : zfNat.{u} M ∈ V := trans omega_mem (zfNat_mem_omega M)
  have hS : S ∈ V := pairSep_mem (by zfdef [hTd]) omega_mem hZ
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ ZFSet.omega ∧ x ∈ Z ∧ ((i ∈ zfNat M ∧
      ZFSet.pair (ZFSet.pair s A) (ZFSet.pair i x) ∈ D) ∨ (i ∉ zfNat M ∧ T i x)) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hi, hx, h⟩ ↦ ⟨_, hi, _, hx, rfl, h⟩⟩
    rintro ⟨_, hi, _, hx, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hi, hx, h⟩
  refine ⟨ZFSet.pair s G, (hA.thin_le hC hs hG hGA).trans hp, S, ⟨hS, fun z hz ↦ ?_, fun i ↦ ?_⟩,
    fun i hi ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · -- the number of values
    by_cases hiM : i < M
    · have : (slice S i).Subsingleton := fun x hx y hy ↦ by
        have key {x} (hx : x ∈ slice S i) :
            ZFSet.pair (ZFSet.pair s A) (ZFSet.pair (zfNat i) x) ∈ D :=
          (hSi.mp hx).2.2.elim And.right fun h ↦ (h.1 (zfNat_mem_iff.mpr hiM)).elim
        exact hD.uniq _ _ _ _ (key hx) (key hy)
      exact (Set.encard_le_one_iff_subsingleton.mpr this).trans (by exact_mod_cast h1 i)
    let val (t : ZFSet.{u}) : ZFSet.{u} := Classical.epsilon fun x ↦
      ∀ k ∈ sec (K t) t, ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ μ t → zfNat (ρ i) ⊆ l →
        Settles P D (zfNat i) x (ZFSet.pair (snoc t k) (K t))
    have hsub : slice S i ⊆ val '' Tree.low s G m (ρ i) := fun x hx ↦ by
      obtain ⟨-, t, ht, hst, n, -, Y, -, ν, -, hY, a, -, hia, hna, k, hk, l, hl, hkl, hal, hx⟩ :=
        (hSi.mp hx).2.2.resolve_left fun h ↦ hiM (zfNat_mem_iff.mp h.1)
      obtain rfl := hρ.eq hia
      obtain ⟨rfl, rfl, rfl⟩ := hT.uniq t ht _ _ _ hY
      refine ⟨t, ⟨ht, hst, .inr (zfNat_mem_iff.mp hna)⟩, ?_⟩
      obtain ⟨x', -, hx'⟩ := (hT.good t ht (hst.mono hGA)).2.2.2 _ (zfNat_mem_omega i) _
        (zfNat_mem_omega _) hia
      have he := Classical.epsilon_spec (p := fun x ↦ ∀ k ∈ sec (K t) t, ∀ l ∈ ZFSet.omega,
        ZFSet.pair k l ∈ μ t → zfNat (ρ i) ⊆ l →
          Settles P D (zfNat i) x (ZFSet.pair (snoc t k) (K t))) ⟨x', hx'⟩
      exact Settles.unique hD (he k hk l hl hkl hal) hx ((hT.body t ht).mem_P hC
        (snoc_mem_finSeqs ht ((hT.body t ht).omega hk)))
    refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans
      ((hT.low_le hs _).trans ?_))
    exact_mod_cast hρc i
  · -- the values are in the slalom
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    intro r hr
    by_cases hiM : i < M
    · obtain ⟨x, hx⟩ := hpd i hiM
      exact ⟨r, .refl hr.mem_left, x, hD.down _ _ _ _ hx (hr.trans (hA.thin_le hC hs hG hGA)),
        hSi.mpr ⟨hi, (hD.sub _ _ _ hx).2.2, .inl ⟨zfNat_mem_iff.mpr hiM, hx⟩⟩⟩
    obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC hr
    obtain ⟨v, hv, htv, u, hu, hsu, hua, k, hk, hak, hkv, hsv⟩ := hT.exists_cross hs hX ht hst
      hXG (hM i (not_lt.mp hiM))
    have hsuA := hsu.mono hGA
    obtain ⟨x, hx, hxs⟩ := (hT.good u hu hsuA).2.2.2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega _)
      (hρ.val i)
    have hal := zfNat_subset_iff.mpr hak
    have hkl := hT.next u hu hsuA k hk
    have hxk := hxs k hk _ (zfNat_mem_omega _) hkl hal
    have huv : u ⊆ v := fun _ h ↦ hkv (subset_snoc _ _ h)
    have hle : P.Le (ZFSet.pair v X) (ZFSet.pair (snoc u k) (K u)) :=
      (hT.body u hu).le hC (snoc_mem_finSeqs hu ((hT.body u hu).omega hk)) hX hv
        (((hsv.of_le hsu.1 huv).mono (hT.diag_thin u hu hsu.1)).of_le (subset_snoc _ _) hkv)
        ((hXG.mono htv.1).trans ((hT.diag_thin u hu hsu.1).mono huv))
    obtain ⟨w, hw, hwD⟩ := hxk _ hle
    obtain ⟨-, hKV⟩ := pair_parts (trans hΦ (hT.val u hu))
    obtain ⟨-, hKV⟩ := pair_parts hKV
    obtain ⟨hKV, hμV⟩ := pair_parts hKV
    exact ⟨w, hw.trans (hX.le hC ht hX hv htv .refl), x, hwD, hSi.mpr ⟨hi, hx, .inr
      ⟨fun h ↦ hiM (zfNat_mem_iff.mp h), u, hu, hsu, _, zfNat_mem_omega _, _, hKV, _, hμV,
        hT.val u hu, _, zfNat_mem_omega _, hρ.val i, zfNat_mem_iff.mpr hua, k, hk, _,
        zfNat_mem_omega _, hkl, hal, hxk⟩⟩⟩

end TopologyByExample.Forcing.CoidealTree
