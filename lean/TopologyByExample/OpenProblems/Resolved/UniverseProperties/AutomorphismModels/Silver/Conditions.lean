/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Trace
public import TopologyByExample.Forcing.SilverModels.Poset

/-!
# Silver conditions and sets of natural numbers

A Silver condition is given by the set of its places and by the set of the places with the value
one. Let the set `x` fit the condition `f`. The conditions `restr f x m` agree with `f`, and with
`x` below `m`.

* `exists_subset_restr`: if finitely many conditions are predense below `f` then one of them is
  weaker than `restr f x m` for some `m`. So each decision made below `f` by finitely many
  conditions depends only on a finite part of `x`.
* `real`, `fits_real`, `restr_mem`: the set given by a generic filter fits all its members, and the
  filter contains the finite extensions which agree with it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel TrivialAutomorphisms Silver
open FilterMiller hiding Ext

/-- The places of a condition. -/
@[expose] def places (f : ZFSet.{u}) : Set ℕ :=
  {n | ZFSet.pair (zfNat n) (zfNat 0) ∈ f ∨ ZFSet.pair (zfNat n) (zfNat 1) ∈ f}

/-- The places where a condition has the value one. -/
@[expose] def ones (f : ZFSet.{u}) : Set ℕ := {n | ZFSet.pair (zfNat n) (zfNat 1) ∈ f}

open Classical in
/-- The digit of the set `X` at the place `n`. -/
@[expose] noncomputable def digit (X : Set ℕ) (n : ℕ) : ZFSet.{u} := zfNat (if n ∈ X then 1 else 0)

/-- The condition with places `D` which agrees with `X`. -/
@[expose] noncomputable def graph (D X : Set ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ D, z = ZFSet.pair (zfNat n) (digit X n)) cells

theorem digit_mem (X : Set ℕ) (n : ℕ) : digit.{u} X n ∈ zfNat.{u} 2 := by
  rw [digit, zfNat_mem_iff]
  split_ifs <;> omega

theorem digit_eq_one {X : Set ℕ} {n : ℕ} : digit.{u} X n = zfNat 1 ↔ n ∈ X := by
  unfold digit
  split_ifs with h
  · exact iff_of_true rfl h
  · exact iff_of_false (fun h ↦ absurd (zfNat_injective h) zero_ne_one) h

theorem digit_eq_zero {X : Set ℕ} {n : ℕ} : digit.{u} X n = zfNat 0 ↔ n ∉ X := by
  unfold digit
  split_ifs with h
  · exact iff_of_false (fun h ↦ absurd (zfNat_injective h) one_ne_zero) (not_not.mpr h)
  · exact iff_of_true rfl h

theorem digit_eq_iff {X Y : Set ℕ} {n : ℕ} : digit.{u} X n = digit Y n ↔ (n ∈ X ↔ n ∈ Y) := by
  by_cases h : n ∈ Y
  · rw [digit_eq_one.mpr h, digit_eq_one, iff_true_right h]
  · rw [digit_eq_zero.mpr h, digit_eq_zero, iff_false_right h]

theorem pair_mem_graph {D X : Set ℕ} {n : ℕ} {b : ZFSet.{u}} :
    ZFSet.pair (zfNat n) b ∈ graph D X ↔ n ∈ D ∧ b = digit X n := by
  rw [graph, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, k, hk, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    obtain rfl := zfNat_injective h1
    exact ⟨hk, h2⟩
  · rintro ⟨h, rfl⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, digit_mem X n⟩, n, h, rfl⟩

theorem graph_subset {D X D' X' : Set ℕ} :
    graph.{u} D X ⊆ graph D' X' ↔ ∀ n ∈ D, n ∈ D' ∧ (n ∈ X ↔ n ∈ X') := by
  constructor
  · intro h n hn
    obtain ⟨h1, h2⟩ := pair_mem_graph.mp (h (pair_mem_graph.mpr ⟨hn, rfl⟩))
    exact ⟨h1, digit_eq_iff.mp h2⟩
  · intro h z hz
    obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨h1, h2⟩ := h n hn
    exact pair_mem_graph.mpr ⟨h1, digit_eq_iff.mpr h2⟩

@[simp] theorem places_graph (D X : Set ℕ) : places (graph.{u} D X) = D := by
  ext n
  simp only [places, mem_ofPred_eq, pair_mem_graph, eq_comm (b := digit.{u} X n), digit_eq_zero,
    digit_eq_one]
  tauto

@[simp] theorem ones_graph (D X : Set ℕ) : ones (graph.{u} D X) = D ∩ X := by
  ext n
  simp only [ones, mem_ofPred_eq, pair_mem_graph, eq_comm (b := digit.{u} X n), digit_eq_one,
    mem_inter_iff]

private theorem eq_zero_or_one {b : ZFSet.{u}} (h : b ∈ zfNat.{u} 2) :
    b = zfNat 0 ∨ b = zfNat 1 := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) h)
  have hn : n < 2 := zfNat_mem_iff.mp h
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_lt_succ hn) with rfl | rfl
  exacts [.inl rfl, .inr rfl]

variable {f g r : ZFSet.{u}} {x : Set ℕ}

/-- A condition is given by its places and by the set of its places with the value one. -/
theorem graph_places (hf : IsSilver f) : graph (places f) (ones f) = f := by
  ext z
  constructor
  · intro hz
    obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp hz
    by_cases h : n ∈ ones f
    · rw [digit_eq_one.mpr h]
      exact h
    · rw [digit_eq_zero.mpr h]
      exact hn.resolve_right h
  · intro hz
    obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    rw [pair_mem_graph]
    rcases eq_zero_or_one hb with rfl | rfl
    · refine ⟨.inl hz, (digit_eq_zero.mpr fun h ↦ ?_).symm⟩
      exact zero_ne_one (zfNat_injective (hf.2.1 _ hi _ hb _ (zfNat_mem_iff.mpr one_lt_two) hz h))
    · exact ⟨.inr hz, (digit_eq_one.mpr hz).symm⟩

theorem isSilver_graph {D X : Set ℕ} (hD : Dᶜ.Infinite) : IsSilver (graph.{u} D X) := by
  refine ⟨ZFSet.sep_subset, fun i hi b _ c _ hb hc ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact (pair_mem_graph.mp hb).2.trans (pair_mem_graph.mp hc).2.symm
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, hm, hnm⟩ := hD.exists_gt n
    refine ⟨_, zfNat_mem_omega m, ?_,
      fun b _ h ↦ hm (pair_mem_graph.mp h).1⟩
    exact (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ (zfNat_mem_iff.mpr hnm)

theorem infinite_free (hf : IsSilver f) : (places f)ᶜ.Infinite :=
  infinite_of_forall_exists_le fun n ↦ by
    obtain ⟨m, hm, hnm, h⟩ := hf.2.2 _ (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun h' ↦ h'.elim (h _ (zfNat_mem_iff.mpr two_pos))
      (h _ (zfNat_mem_iff.mpr one_lt_two)), ?_⟩
    by_contra hlt
    exact ZFSet.mem_irrefl _ (hnm (zfNat_mem_iff.mpr (not_le.mp hlt)))

theorem subset_iff (hf : IsSilver f) (hg : IsSilver g) :
    f ⊆ g ↔ ∀ n ∈ places f, n ∈ places g ∧ (n ∈ ones f ↔ n ∈ ones g) := by
  conv_lhs => rw [← graph_places hf, ← graph_places hg]
  exact graph_subset

/-- The set `x` fits the condition `f`. -/
@[expose] def Fits (x : Set ℕ) (f : ZFSet.{u}) : Prop := ∀ n ∈ places f, n ∈ x ↔ n ∈ ones f

/-- The condition which agrees with `f` and, at the places below `m`, with `x`. -/
@[expose] noncomputable def restr (f : ZFSet.{u}) (x : Set ℕ) (m : ℕ) : ZFSet.{u} :=
  graph (places f ∪ Iio m) x

theorem subset_restr (hf : IsSilver f) (hx : Fits x f) (m : ℕ) : f ⊆ restr f x m := by
  conv_lhs => rw [← graph_places hf]
  exact graph_subset.mpr fun n hn ↦ ⟨.inl hn, (hx n hn).symm⟩

theorem isSilver_restr (hf : IsSilver f) (m : ℕ) : IsSilver (restr f x m) := by
  refine isSilver_graph ?_
  rw [compl_union]
  refine ((infinite_free hf).sdiff (finite_Iio m)).mono fun n hn ↦ hn

theorem restr_congr {y : Set ℕ} {m : ℕ} (hx : Fits x f) (hy : Fits y f)
    (h : ∀ n, n < m → (n ∈ x ↔ n ∈ y)) : restr f x m = restr f y m := by
  refine ZFSet.ext fun z ↦ ?_
  have key {x y : Set ℕ} (hx : Fits x f) (hy : Fits y f) (h : ∀ n, n < m → (n ∈ x ↔ n ∈ y)) :
      restr f x m ⊆ restr f y m := graph_subset.mpr fun n hn ↦
    ⟨hn, hn.elim (fun hn ↦ (hx n hn).trans (hy n hn).symm) fun hn ↦ h n hn⟩
  exact ⟨fun hz ↦ key hx hy h hz, fun hz ↦ key hy hx (fun n hn ↦ (h n hn).symm) hz⟩

theorem restr_mono {m n : ℕ} (h : m ≤ n) : restr f x m ⊆ restr f x n :=
  graph_subset.mpr fun _ hk ↦ ⟨hk.imp_right fun hk ↦ hk.trans_le h, Iff.rfl⟩

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem places_sterm {k : ℕ} : STerm V (fun ρ : ℕ → ZFSet.{u} ↦ places (ρ k)) := by
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hd : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      de ℕ n = de ℕ (ρ 0) ∧ (ZFSet.pair n (zfNat 0) ∈ ρ (k + 1) ∨
        ZFSet.pair n (zfNat 1) ∈ ρ (k + 1))) := by
    have he : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0) = de ℕ (ρ 1)) :=
      Term.eq (.ofDef (.var 0)) (.ofDef (.var 1))
    zfdef [he]
  refine hd.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, zfNat_mem_omega _, nt_zfNat _, h⟩⟩
  rintro ⟨n, hn, h, h'⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at h
  exact h ▸ h'

theorem ones_sterm {k : ℕ} : STerm V (fun ρ : ℕ → ZFSet.{u} ↦ ones (ρ k)) := by
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hd : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      de ℕ n = de ℕ (ρ 0) ∧ ZFSet.pair n (zfNat 1) ∈ ρ (k + 1)) := by
    have he : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0) = de ℕ (ρ 1)) :=
      Term.eq (.ofDef (.var 0)) (.ofDef (.var 1))
    zfdef [he]
  refine hd.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, zfNat_mem_omega _, nt_zfNat _, h⟩⟩
  rintro ⟨n, hn, h, h'⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at h
  exact h ▸ h'

theorem real_places (hf : f ∈ V) : Real V (places f) :=
  STerm.real_of (ρ := fun _ ↦ f) (places_sterm (k := 0)) fun _ ↦ hf

theorem real_ones (hf : f ∈ V) : Real V (ones f) :=
  STerm.real_of (ρ := fun _ ↦ f) (ones_sterm (k := 0)) fun _ ↦ hf

theorem graph_mem {D X : Set ℕ} (hD : Real V D) (hX : Real V X) : graph.{u} D X ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have k1 : Definable1 V (fun n ↦ de ℕ n ∈ D) := Term.mem (.ofDef (.var 0)) (.const hD)
  have k2 : Definable1 V (fun n ↦ de ℕ n ∈ X) := Term.mem (.ofDef (.var 0)) (.const hX)
  have h := sep_mem_of_definable (M := V) (P := fun z ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    de ℕ n ∈ D ∧ ((de ℕ n ∈ X ∧ z = ZFSet.pair n (zfNat 1)) ∨
      (de ℕ n ∉ X ∧ z = ZFSet.pair n (zfNat 0)))) (by zfdef [k1, k2]) cells_mem
  convert h using 1
  unfold graph
  congr 1
  funext z
  refine propext ⟨?_, ?_⟩
  · rintro ⟨n, hn, rfl⟩
    refine ⟨_, zfNat_mem_omega n, by rwa [show de ℕ (zfNat.{u} n) = n from nt_zfNat n], ?_⟩
    rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n]
    by_cases h : n ∈ X
    · exact .inl ⟨h, by rw [digit_eq_one.mpr h]⟩
    · exact .inr ⟨h, by rw [digit_eq_zero.mpr h]⟩
  · rintro ⟨n, hn, h, h'⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at h h'
    refine ⟨n, h, ?_⟩
    rcases h' with ⟨h, rfl⟩ | ⟨h, rfl⟩
    exacts [by rw [digit_eq_one.mpr h], by rw [digit_eq_zero.mpr h]]

/-- Finite extensions of conditions in the model are in the model. The set need not be in the
model. -/
theorem restr_mem_model (hf : f ∈ V) (hx : Fits x f) (m : ℕ) : restr f x m ∈ V := by
  classical
  let y : Set ℕ := {n | n ∈ ones f ∨ (n ∉ places f ∧ n ∈ (Finset.range m).filter (· ∈ x))}
  have hy : Real V y := STerm.real (.setOf (.or (Term.mem (.ofDef (.var 0)) (.const (real_ones hf)))
    (.and (Term.mem (.ofDef (.var 0)) (.const (real_places hf))).not
      (Term.finMem (.ofDef (.var 0)) (.const _)))))
  have h1 : Real V (places f ∪ Iio m) := STerm.real (.union (.const (real_places hf))
    (.setOf (Term.lt (.ofDef (.var 0)) (.const m))))
  have h2 : restr f x m = graph (places f ∪ Iio m) y := by
    have hs : ∀ n ∈ places f ∪ Iio m, n ∈ x ↔ n ∈ y := by
      intro n hn
      simp only [y, mem_ofPred_eq, Finset.mem_filter, Finset.mem_range]
      by_cases hf : n ∈ places f
      · rw [hx n hf]
        tauto
      · have h3 : n ∉ ones f := fun h ↦ hf (.inr h)
        have h4 : n < m := hn.resolve_left hf
        tauto
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    exacts [graph_subset.mpr (fun n hn ↦ ⟨hn, hs n hn⟩) hz,
      graph_subset.mpr (fun n hn ↦ ⟨hn, (hs n hn).symm⟩) hz]
  rw [h2]
  exact graph_mem h1 hy

variable {M : CTM.{u}} (hV : M.carrier ⊆ V)

theorem compat_agree {d e : ZFSet.{u}} (h : (silver hV).Compat d e) {n : ℕ} (hd : n ∈ places d)
    (he : n ∈ places e) : n ∈ ones d ↔ n ∈ ones e := by
  obtain ⟨r, -, h1, h2⟩ := h
  obtain ⟨hr, hd', h1⟩ := (silver_le hV).mp h1
  obtain ⟨-, he', h2⟩ := (silver_le hV).mp h2
  exact (((subset_iff hd'.2 hr.2).mp h1 n hd).2).trans ((subset_iff he'.2 hr.2).mp h2 n he).2.symm

/-- **Finite decisions.** If the finite set `A` of conditions is predense below `f`, and the set `x`
fits `f`, then some member of `A` is contained in a finite extension of `f` which agrees with
`x`. -/
theorem exists_subset_restr (hf : f ∈ (silver hV).P) {A : Set ZFSet.{u}} (hA : A.Finite)
    (hAP : ∀ d ∈ A, d ∈ (silver hV).P)
    (hpre : ∀ r, (silver hV).Le r f → ∃ d ∈ A, (silver hV).Compat r d) (hx : Fits x f) :
    ∃ d ∈ A, ∃ m, d ⊆ restr f x m := by
  classical
  obtain ⟨hfV, hfs⟩ := (mem_silver hV).mp hf
  by_contra! hno
  -- a member of `A` contradicts `x`, or it has infinitely many places outside `f`
  have h1 (d : ZFSet.{u}) (hd : d ∈ A) : (∃ n ∈ places d, ¬(n ∈ ones d ↔ n ∈ x)) ∨
      ((∀ n ∈ places d, n ∈ ones d ↔ n ∈ x) ∧ ∀ m, ∃ n ∈ places d, m ≤ n ∧ n ∉ places f) := by
    refine or_iff_not_imp_left.mpr fun h ↦ ?_
    push Not at h
    refine ⟨h, fun m ↦ ?_⟩
    by_contra! hm
    refine hno d hd m ?_
    rw [← graph_places ((mem_silver hV).mp (hAP d hd)).2]
    refine graph_subset.mpr fun n hn ↦ ⟨or_iff_not_imp_right.mpr fun h' ↦ ?_, h n hn⟩
    exact hm n hn (not_lt.mp h')
  have h2 : ∃ M₀, ∀ d ∈ A, (∃ n ∈ places d, n < M₀ ∧ ¬(n ∈ ones d ↔ n ∈ x)) ∨
      ((∀ n ∈ places d, n ∈ ones d ↔ n ∈ x) ∧ ∀ m, ∃ n ∈ places d, m ≤ n ∧ n ∉ places f) := by
    clear hno hpre
    induction A, hA using Set.Finite.induction_on with
    | empty => exact ⟨0, fun d hd ↦ hd.elim⟩
    | @insert a S _ _ ih =>
      obtain ⟨m, hm⟩ := ih (fun d hd ↦ hAP d (.inr hd)) fun d hd ↦ h1 d (.inr hd)
      obtain ⟨k, hk⟩ : ∃ k, (∃ n ∈ places a, n < k ∧ ¬(n ∈ ones a ↔ n ∈ x)) ∨
          ((∀ n ∈ places a, n ∈ ones a ↔ n ∈ x) ∧
            ∀ m, ∃ n ∈ places a, m ≤ n ∧ n ∉ places f) := by
        rcases h1 a (.inl rfl) with ⟨n, hn, h⟩ | h
        exacts [⟨n + 1, .inl ⟨n, hn, Nat.lt_succ_self n, h⟩⟩, ⟨0, .inr h⟩]
      refine ⟨m + k, fun d hd ↦ ?_⟩
      rcases hd with rfl | hd
      · exact hk.imp_left fun ⟨n, h1, h2, h3⟩ ↦ ⟨n, h1, by omega, h3⟩
      · exact (hm d hd).imp_left fun ⟨n, h1, h2, h3⟩ ↦ ⟨n, h1, by omega, h3⟩
  obtain ⟨M₀, h2⟩ := h2
  have h3 : ∀ d : ZFSet.{u}, ∃ n, d ∈ A → (∀ n ∈ places d, n ∈ ones d ↔ n ∈ x) →
      (n ∈ places d ∧ M₀ ≤ n ∧ n ∉ places f) := fun d ↦ by
    by_cases h : d ∈ A ∧ ∀ n ∈ places d, n ∈ ones d ↔ n ∈ x
    · rcases h2 d h.1 with ⟨n, hn, -, h'⟩ | h'
      · exact (h' (h.2 n hn)).elim
      · obtain ⟨n, hn⟩ := h'.2 M₀
        exact ⟨n, fun _ _ ↦ hn⟩
    · exact ⟨0, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
  choose p hp using h3
  let B : Set ℕ := p '' {d ∈ A | ∀ n ∈ places d, n ∈ ones d ↔ n ∈ x}
  have hB : ∀ n ∈ B, M₀ ≤ n ∧ n ∉ places f := by
    rintro _ ⟨d, ⟨hd, h⟩, rfl⟩
    exact (hp d hd h).2
  obtain ⟨M₁, hM₁⟩ := ((hA.subset (sep_subset A _)).image p : B.Finite).bddAbove
  let y : Set ℕ := {n | n ∈ x ↔ n ∉ B}
  have hy : Fits y f := fun n hn ↦ by
    have : n ∉ B := fun h ↦ (hB n h).2 hn
    rw [← hx n hn]
    simp only [y, mem_ofPred_eq, this, not_false_eq_true, iff_true]
  obtain ⟨d, hd, hc⟩ := hpre (restr f y (M₀ + M₁ + 1)) ((silver_le hV).mpr
    ⟨⟨restr_mem_model hfV hy _, isSilver_restr hfs _⟩, ⟨hfV, hfs⟩, subset_restr hfs hy _⟩)
  have hag {n : ℕ} (hn : n < M₀ + M₁ + 1) (hnd : n ∈ places d) : n ∈ y ↔ n ∈ ones d := by
    have h4 : n ∈ places (restr f y (M₀ + M₁ + 1)) := by
      rw [restr, places_graph]
      exact .inr hn
    have h5 := compat_agree hV hc h4 hnd
    rw [restr, ones_graph] at h5
    rw [← h5]
    exact ⟨fun h ↦ ⟨.inr hn, h⟩, fun h ↦ h.2⟩
  rcases h2 d hd with ⟨n, hn, hnM, h⟩ | ⟨h, -⟩
  · refine h ((hag (by omega) hn).symm.trans ?_)
    have : n ∉ B := fun h ↦ by
      have := (hB n h).1
      omega
    simp only [y, mem_ofPred_eq, this, not_false_eq_true, iff_true]
  · have hpd := hp d hd h
    have hpB : p d ∈ B := ⟨d, ⟨hd, h⟩, rfl⟩
    have h5 := (hag (by have := hM₁ hpB; omega) hpd.1).trans (h _ hpd.1)
    simp only [y, mem_ofPred_eq, hpB, not_true, iff_false] at h5
    tauto

/-! ### Generic filters -/

/-- The set given by a filter. -/
@[expose] def real (H : Set ZFSet.{u}) : Set ℕ := {n | ∃ f ∈ H, n ∈ ones f}

variable {H : Set ZFSet.{u}} (hH : IsGeneric (silver hV) H)

include hH

theorem fits_real (hf : f ∈ H) : Fits (real H) f := fun n hn ↦ by
  refine ⟨fun ⟨g, hg, h⟩ ↦ ?_, fun h ↦ ⟨f, hf, h⟩⟩
  exact (compat_agree hV (hH.compat hf hg) hn (.inr h)).mpr h

/-- A generic filter contains the finite extensions of its members which agree with it. -/
theorem restr_mem (hf : f ∈ H) (m : ℕ) : restr f (real H) m ∈ H := by
  obtain ⟨hfV, hfs⟩ := (mem_silver hV).mp (hH.subset hf)
  have hd : Definable1 V (fun e ↦ ∀ n : ℕ, n < m → n ∈ places e) :=
    all_coded (.imp (Term.lt (.ofDef (.var 0)) (.const m))
      (Term.mem (.ofDef (.var 0)) (places_sterm (k := 1))))
  obtain ⟨e, he, h1, h2⟩ := hH.meets_definable_denseBelow hf hd fun e he _ ↦ by
    obtain ⟨heV, hes⟩ := (mem_silver hV).mp he
    have h3 : Fits (ones e) e := fun _ _ ↦ Iff.rfl
    have h4 := restr_mem_model heV h3 m
    refine ⟨restr e (ones e) m, (mem_silver hV).mpr ⟨h4, isSilver_restr hes m⟩,
      (silver_le hV).mpr ⟨⟨h4, isSilver_restr hes m⟩, ⟨heV, hes⟩, subset_restr hes h3 m⟩,
      fun n hn ↦ ?_⟩
    rw [restr, places_graph]
    exact .inr hn
  obtain ⟨hes, -, hfe⟩ := (silver_le hV).mp h2
  have h3 : restr f (real H) m ∈ V ∧ IsSilver (restr f (real H) m) :=
    ⟨restr_mem_model hfV (fits_real hV hH hf) m, isSilver_restr hfs m⟩
  refine hH.upward he ((mem_silver hV).mpr h3) ((silver_le hV).mpr ⟨hes, h3, ?_⟩)
  rw [← graph_places hes.2]
  refine graph_subset.mpr fun n hn ↦ ?_
  have h4 : n ∈ places e := hn.elim (fun hn ↦ ((subset_iff hfs hes.2).mp hfe n hn).1) (h1 n)
  exact ⟨h4, fits_real hV hH he n h4⟩

end Model

end TopologyByExample.Forcing.TrivialInPowerRows
