/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Hechler forcing adds no unsplit set

Consider a name for an infinite set of natural numbers. For a finite sequence `t`, let `F(t)`
be the set of numbers that no condition with first coordinate `t` can exclude. Let `x(t)` be the
set of least elements of the nonempty differences `F(t ⌢ k) \ F(t)`. These countably many sets
belong to the ground model. If a set `a` of natural numbers meets each infinite set among them in
an infinite set, then it meets the named set in an infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

/-- Arbitrarily large natural numbers have the property `P`. -/
def Often (P : ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ P j

/-- The set `a` meets each infinite section of `W` over `I` in an infinite set. -/
def Meets (W I a : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, Often (fun j ↦ ZFSet.pair i j ∈ W) → Often fun j ↦ j ∈ a ∧ ZFSet.pair i j ∈ W

/-- The union of two natural numbers is a natural number. -/
theorem omega_union {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    a ∪ b ∈ ZFSet.omega.{u} := by
  rcases (isOrdinal_omega.mem ha).subset_total (isOrdinal_omega.mem hb) with h | h
  · rwa [show a ∪ b = b from ZFSet.ext fun x ↦
      ⟨fun hx ↦ (ZFSet.mem_union.mp hx).elim (h ·) id, fun hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩]
  · rwa [show a ∪ b = a from ZFSet.ext fun x ↦
      ⟨fun hx ↦ (ZFSet.mem_union.mp hx).elim id (h ·), fun hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩]

/-- A natural number `a` that is not a member of `b` contains `b`. -/
theorem omega_subset_of_not_mem {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hb : b ∈ ZFSet.omega.{u}) (h : a ∉ b) : b ⊆ a := by
  rcases (isOrdinal_omega.mem ha).mem_trichotomous (isOrdinal_omega.mem hb) with h' | rfl | h'
  · exact (h h').elim
  · exact fun _ h ↦ h
  · exact (isOrdinal_omega.mem ha).isTransitive _ h'

/-- If `a ⊆ c ∈ j` for natural numbers `a` and `j` then `a ∈ j`. -/
theorem mem_of_subset_of_mem {a c j : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hj : j ∈ ZFSet.omega.{u}) (h : a ⊆ c) (hc : c ∈ j) : a ∈ j := by
  by_contra hn
  exact ZFSet.mem_irrefl _ (h (omega_subset_of_not_mem ha hj hn hc))

/-- A property that is not frequent has a bound. -/
theorem not_often {P : ZFSet.{u} → Prop} (h : ¬ Often P) :
    ∃ c ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, P j → j ∈ c := by
  simp only [Often, not_forall, not_exists, not_and] at h
  obtain ⟨m, hm, h⟩ := h
  refine ⟨insert m m, ZFSet.omega_succ hm, fun j hj hP ↦ ?_⟩
  rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hm) with h' | rfl | h'
  · exact ZFSet.mem_insert_of_mem _ h'
  · exact ZFSet.mem_insert _ _
  · exact (h j hj h' hP).elim

/-- Finitely many bounds have a common bound. -/
theorem uniform {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : ∀ k b c, b ⊆ c → P k b → P k c)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (h : ∀ k ∈ n, ∃ b ∈ ZFSet.omega.{u}, P k b) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ n, P k b := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction n with
  | zero => exact ⟨∅, ZFSet.omega_zero, fun k hk ↦ (ZFSet.notMem_empty _ hk).elim⟩
  | succ n ih =>
    obtain ⟨b, hb, h1⟩ := ih fun k hk ↦ h k (ZFSet.mem_insert_of_mem _ hk)
    obtain ⟨c, hc, h2⟩ := h (zfNat n) (ZFSet.mem_insert _ _)
    refine ⟨b ∪ c, omega_union hb hc, fun k hk ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    · exact hP _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) h2
    · exact hP _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)) (h1 k hk)

/-- A nonempty set of natural numbers has a least element. -/
theorem exists_least {P : ZFSet.{u} → Prop} {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u})
    (h : P j) : ∃ i ∈ ZFSet.omega.{u}, P i ∧ ∀ l ∈ i, ¬ P l := by
  induction j using ZFSet.inductionOn with
  | h j ih =>
    by_cases hl : ∃ l ∈ j, P l
    · obtain ⟨l, hl, hP⟩ := hl
      exact ih l hl (isOrdinal_omega.isTransitive _ hj hl) hP
    · exact ⟨j, hj, h, fun l hl' hP ↦ hl ⟨l, hl', hP⟩⟩

/-- Every nonempty finite sequence is obtained by appending its last value. -/
theorem eq_empty_or_snoc {t : ZFSet.{u}} (ht : t ∈ FS.{u}) :
    t = ∅ ∨ ∃ r ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u}, t = snoc r k := by
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
  cases n with
  | zero =>
    left
    refine (ZFSet.eq_empty _).mpr fun p hp ↦ ?_
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction ht).1 p hp
    exact ZFSet.notMem_empty a (show a ∈ zfNat 0 from hn ▸ mem_dom.mpr ⟨b, hp⟩)
  | succ n =>
    right
    have hm : zfNat n ∈ dom t := hn ▸ ZFSet.mem_insert _ _
    refine ⟨restrict t (zfNat n), restrict_mem_finSeqs ht
      ((isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hm) (zfNat_mem_omega n),
      apply t (zfNat n),
      apply_mem_codomain (finSeqs_isFunc_dom ht) hm, ?_⟩
    rw [← restrict_succ_eq_snoc ht hm, ← show dom t = insert (zfNat n) (zfNat n) from hn]
    exact (finSeqs_restrict_self ht).symm

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O e : ZFSet.{u}}

/-- No condition with first coordinate `t` puts `j` in the relation `Neg`. -/
def Open (N : Set ZFSet.{u}) [TransitiveModel N] (O e Neg t j : ZFSet.{u}) : Prop :=
  j ∈ ZFSet.omega.{u} ∧ ∀ ξ ∈ O, ∀ φ ∈ funsIn N FS.{u} ZFSet.omega.{u},
    ZFSet.pair ξ (ZFSet.pair t φ) ∈ e → ZFSet.pair j ξ ∉ Neg

/-- The set `j` becomes open when `k` is added to the sequence `t`. -/
def Gap (N : Set ZFSet.{u}) [TransitiveModel N] (O e Neg t k j : ZFSet.{u}) : Prop :=
  Open N O e Neg (snoc t k) j ∧ ¬ Open N O e Neg t j

private theorem delta0_open (w O F e n t j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ j ∈ ρ w ∧ ∀ ξ ∈ ρ O, ∀ φ ∈ ρ F, ZFSet.pair ξ (ZFSet.pair (ρ t) φ) ∈ ρ e →
      ZFSet.pair (ρ j) ξ ∉ ρ n) :=
  (PureDelta0.mem j w).and (PureDelta0.ball O (PureDelta0.ball (F + 1)
    ((pair_pair_mem 1 (t + 2) 0 (e + 2)).imp (PureDelta0.pair_mem (j + 2) 1 (n + 2)).not)))

section Definable

variable {Neg : ZFSet.{u}} (hO : O ∈ N) (he : e ∈ N) (hn : Neg ∈ N)
include hO he hn

private theorem params {z : ZFSet.{u}} (hz : z ∈ [ZFSet.omega, FS, O,
    funsIn N FS.{u} ZFSet.omega.{u}, e, Neg]) : z ∈ N := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
  rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
  exacts [omega_mem, FS_mem, hO, funsIn_mem FS_mem omega_mem, he, hn]

private theorem exists_open_set : ∃ W ∈ N, ∀ t ∈ FS.{u}, ∀ j,
    ZFSet.pair t j ∈ W ↔ Open N O e Neg t j := by
  have h1 := PureDelta0.bex.{u} 2 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
    (delta0_open 3 5 6 7 8 1 0)))
  refine ⟨ZFSet.sep (fun p ↦ ∃ t ∈ FS.{u}, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair t j ∧
    Open N O e Neg t j) (ZFSet.prod FS ZFSet.omega), ?_, fun t ht j ↦ ?_⟩
  · refine sep_mem_of_definable ((h1.toDefinable1 (M := N) _
      fun z hz ↦ params hO he hn hz).of_iff fun p hp ↦ ?_) (prod_mem FS_mem omega_mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl
  · refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h.1⟩, t, ht, j, h.1,
      rfl, h⟩⟩
    rintro ⟨-, t', -, j', -, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact h

private theorem exists_gap_set : ∃ W ∈ N, ∀ t ∈ FS.{u}, ∀ j, ZFSet.pair t j ∈ W ↔
    ∃ k ∈ ZFSet.omega.{u}, Gap N O e Neg t k j ∧ ∀ i ∈ j, ¬ Gap N O e Neg t k i := by
  have g (w O F e n t s j : ℕ) :=
    (delta0_open.{u} w O F e n s j).and (delta0_open w O F e n t j).not
  have h1 := PureDelta0.bex.{u} 2 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
    (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isSnoc 3 1 0).and
      ((g 5 7 8 9 10 3 0 2).and (PureDelta0.ball 2 (g 6 8 9 10 11 4 1 0).not)))))))
  refine ⟨ZFSet.sep (fun p ↦ ∃ t ∈ FS.{u}, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair t j ∧
    ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ FS.{u}, s = snoc t k ∧
      ((Open N O e Neg s j ∧ ¬ Open N O e Neg t j) ∧
        ∀ i ∈ j, ¬ (Open N O e Neg s i ∧ ¬ Open N O e Neg t i))) (ZFSet.prod FS ZFSet.omega),
    ?_, fun t ht j ↦ ?_⟩
  · refine sep_mem_of_definable ((h1.toDefinable1 (M := N) _
      fun z hz ↦ params hO he hn hz).of_iff fun p hp ↦ ?_) (prod_mem FS_mem omega_mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl
  · refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, t', -, j', -, hp, k, hk, _, -, rfl, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨k, hk, h⟩
    · rintro ⟨k, hk, h⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h.1.1.1⟩, t, ht, j, h.1.1.1, rfl, k, hk, _,
        snoc_mem_finSeqs ht hk, rfl, h⟩

/-- From some point on, the immediate successors of `u` have no new open values. -/
def Good (N : Set ZFSet.{u}) [TransitiveModel N] (O e Neg u b : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, b ⊆ k → ∀ j, ¬ Gap N O e Neg u k j

theorem exists_bound {φ : ZFSet.{u}} (hφ : φ ∈ funsIn N FS.{u} ZFSet.omega.{u}) :
    ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ∀ u ∈ FS.{u}, apply φ u ⊆ apply ψ u ∧
      ((∃ b ∈ ZFSet.omega.{u}, Good N O e Neg u b) → Good N O e Neg u (apply ψ u)) := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hφ := (mem_funsIn FS_mem hW).mp hφ
  have g (w O F e n t s j : ℕ) :=
    (delta0_open.{u} w O F e n s j).and (delta0_open w O F e n t j).not
  -- parameters `ω, FS, O, F, e, Neg, φ` start at `i`; the arguments are `u` and `b`
  have hg (i u b : ℕ) := PureDelta0.ball.{u} i ((PureDelta0.subset (b + 1) 0).imp
    (PureDelta0.ball (i + 1) (PureDelta0.bex (i + 3) ((PureDelta0.isSnoc (u + 3) 2 0).and
      (g (i + 3) (i + 5) (i + 6) (i + 7) (i + 8) (u + 3) 0 1))).not))
  have h1 := (PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.subset 0 2))).and
    ((PureDelta0.bex 2 (hg 3 1 0)).imp (hg 2 0 1))
  have hsem {u b : ZFSet.{u}} (hu : u ∈ FS.{u}) : (∀ k ∈ ZFSet.omega.{u}, b ⊆ k →
      ∀ j ∈ ZFSet.omega.{u}, ¬ ∃ s ∈ FS.{u}, s = snoc u k ∧
        (Open N O e Neg s j ∧ ¬ Open N O e Neg u j)) ↔ Good N O e Neg u b := by
    refine forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦ ⟨fun h j hj ↦
      h j hj.1.1 ⟨_, snoc_mem_finSeqs hu hk, rfl, hj⟩, ?_⟩
    rintro h j - ⟨_, -, rfl, hj⟩
    exact h j hj
  obtain ⟨ψ, hψ, hψf, hψP⟩ := exists_selector_of_definable (M := N) FS_mem hW
    (h1.toDefinable2 (M := N) [ZFSet.omega, FS, O, funsIn N FS ZFSet.omega, e, Neg, φ]
      fun z hz ↦ by
        rcases List.mem_append.mp (show z ∈ [ZFSet.omega, FS, O, funsIn N FS ZFSet.omega, e, Neg] ++
          [φ] from hz) with hz | hz
        · exact params hO he hn hz
        · exact List.mem_singleton.mp hz ▸ hφ.1)
    fun u hu ↦ by
      have hφu := apply_mem_codomain hφ.2 hu
      have hpair := pair_apply_mem (isFunction_of_isFunc hφ.2) ((dom_eq_of_isFunc hφ.2).symm ▸ hu)
      by_cases hex : ∃ b ∈ ZFSet.omega.{u}, Good N O e Neg u b
      · obtain ⟨b, hb, hg⟩ := hex
        exact ⟨_, omega_union hφu hb, ⟨_, hφu, hpair, fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)⟩,
          fun _ ↦ (hsem hu).mpr fun k hk h' ↦
            hg k hk (Set.Subset.trans (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) h')⟩
      · refine ⟨_, hφu, ⟨_, hφu, hpair, fun _ h ↦ h⟩, fun ⟨b, hb, hg⟩ ↦ (hex ⟨b, hb, ?_⟩).elim⟩
        exact (hsem hu).mp hg
  refine ⟨ψ, (mem_funsIn FS_mem hW).mpr ⟨hψ, hψf⟩, fun u hu ↦ ?_⟩
  obtain ⟨⟨a, ha, hua, hac⟩, h2⟩ := hψP u hu
  refine ⟨?_, fun ⟨b, hb, hg⟩ ↦ (hsem hu).mp (h2 ⟨b, hb, (hsem hu).mpr hg⟩)⟩
  have hau : apply φ u = a := apply_eq_of_mem (isFunction_of_isFunc hφ.2) hua
  rw [hau]
  exact hac

end Definable

/-- For a name of an infinite set there are countably many ground model sets such that any set
that meets the infinite ones in infinite sets also meets the named set in an infinite set. Here
`Neg` and `Pos` relate a number to the conditions that exclude it and that include it. -/
theorem exists_test_sets (h : IsCopy N R O e) (hO : O ∈ N) (he : e ∈ N) {Neg Pos : ZFSet.{u}}
    (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Meets V FS a → Meets W FS a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  obtain ⟨V, hV, hVo⟩ := exists_open_set (N := N) hO he hn
  obtain ⟨W, hW, hWg⟩ := exists_gap_set (N := N) hO he hn
  refine ⟨V, hV, W, hW, fun a haV haW ξ₁ hξ₁ m hm ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have hle {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ R) := ZFSet.pair_mem_prod.mp (hRO h)
  obtain ⟨s, hs, φ, hφ, hc₁⟩ := h.total ξ₁ (hle hξ₁).1
  have hsn {t k : ZFSet.{u}} (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) :=
    snoc_mem_finSeqs ht hk
  have hval {ψ t : ZFSet.{u}} (hψ : ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}) (ht : t ∈ FS.{u}) :
      apply ψ t ∈ ZFSet.omega.{u} :=
    apply_mem_codomain ((mem_funsIn FS_mem omega_mem).mp hψ).2 ht
  -- numbers open at a sequence allowed by `φ` avoid `a` from `m` on
  have hA {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : HLe t φ s φ)
      (hj : Open N O e Neg t j) (hja : j ∈ a) (hmj : m ∈ j) : False := by
    obtain ⟨η, hη, hc⟩ := h.surj t ht φ hφ
    have hηξ := (h.le_iff η hη ξ₁ (hle hξ₁).1 t ht s hs φ hφ φ hφ hc hc₁).mpr hal
    exact hj.2 η hη φ hφ hc (hnm _ _ _ (hcon j hja hmj) hηξ)
  have hAo {t : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : HLe t φ s φ) :
      ¬ Often (Open N O e Neg t) := fun ho ↦ by
    obtain ⟨j, -, hmj, hja, hj⟩ := haV t ht (fun m hm ↦ by simpa only [hVo t ht] using ho m hm) m hm
    exact hA ht hal ((hVo t ht j).mp hj) hja hmj
  -- a number open at infinitely many immediate successors is open
  have hB {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hj : j ∈ ZFSet.omega.{u})
      (ho : ¬ Open N O e Neg t j) :
      ∃ b ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, b ⊆ k → ¬ Open N O e Neg (snoc t k) j := by
    have : ∃ ξ ∈ O, ∃ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u},
        ZFSet.pair ξ (ZFSet.pair t ψ) ∈ e ∧ ZFSet.pair j ξ ∈ Neg := by
      by_contra hno
      push Not at hno
      exact ho ⟨hj, hno⟩
    obtain ⟨ξ, hξ, ψ, hψ, hc, hjξ⟩ := this
    refine ⟨_, hval hψ ht, fun k hk hψk ho' ↦ ?_⟩
    obtain ⟨η, hη, hc'⟩ := h.surj _ (hsn ht hk) ψ hψ
    exact ho'.2 η hη ψ hψ hc' (hnm _ _ _ hjξ ((h.le_iff η hη ξ hξ _ (hsn ht hk) t ht ψ hψ ψ hψ
      hc' hc).mpr (.step ht hk hψk)))
  have hG {t : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : HLe t φ s φ) :
      ∃ b ∈ ZFSet.omega.{u}, Good N O e Neg t b := by
    have hfin : ¬ Often fun j ↦ ZFSet.pair t j ∈ W := fun ho ↦ by
      obtain ⟨c, hc, hcb⟩ := uniform (P := fun k b ↦ ∀ j ∈ ZFSet.omega.{u}, Gap N O e Neg t k j →
        (∀ i ∈ j, ¬ Gap N O e Neg t k i) → j ⊆ b) (fun k b c hbc h j hj h1 h2 ↦
          (h j hj h1 h2).trans hbc) (hval hφ ht) fun k hk ↦ by
        by_cases hg : ∃ j ∈ ZFSet.omega.{u}, Gap N O e Neg t k j ∧ ∀ i ∈ j, ¬ Gap N O e Neg t k i
        · obtain ⟨j, hj, h1, h2⟩ := hg
          refine ⟨j, hj, fun i hi h3 h4 ↦ omega_subset_of_not_mem hj hi fun h5 ↦ h4 j h5 h1⟩
        · exact ⟨∅, ZFSet.omega_zero, fun j hj h1 h2 ↦ (hg ⟨j, hj, h1, h2⟩).elim⟩
      obtain ⟨j, hj, hmj, hja, hjW⟩ := haW t ht ho _ (omega_union hm hc)
      obtain ⟨k, hk, h1, h2⟩ := (hWg t ht j).mp hjW
      by_cases hkφ : k ∈ apply φ t
      · exact ZFSet.mem_irrefl _ (hcb k hkφ j hj h1 h2 |>.trans
          (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) hmj)
      · refine hA (hsn ht hk) ((HLe.step ht hk (omega_subset_of_not_mem hk (hval hφ ht) hkφ)).trans
          hal (hsn ht hk) ht) h1.1 hja ?_
        exact mem_of_subset_of_mem hm hj (fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)) hmj
    obtain ⟨c, hc, hcb⟩ := not_often hfin
    obtain ⟨b, hb, hbb⟩ := uniform (P := fun j b ↦ ¬ Open N O e Neg t j →
      ∀ k ∈ ZFSet.omega.{u}, b ⊆ k → ¬ Open N O e Neg (snoc t k) j)
      (fun _ _ _ hbc h h1 k hk h2 ↦ h h1 k hk (hbc.trans h2)) hc fun j hj ↦ by
        by_cases ho : Open N O e Neg t j
        · exact ⟨∅, ZFSet.omega_zero, fun h ↦ (h ho).elim⟩
        · obtain ⟨b, hb, h⟩ := hB ht (isOrdinal_omega.isTransitive _ hc hj) ho
          exact ⟨b, hb, fun _ ↦ h⟩
    refine ⟨b, hb, fun k hk hbk j hj ↦ ?_⟩
    obtain ⟨i, hi, h1, h2⟩ := exists_least (P := Gap N O e Neg t k) hj.1.1 hj
    exact hbb i (hcb i hi ((hWg t ht i).mpr ⟨k, hk, h1, h2⟩)) h1.2 k hk hbk h1.1
  obtain ⟨ψ, hψ, hψg⟩ := exists_bound hO he hn hφ
  have hal' {t : ZFSet.{u}} (hal : HLe t ψ s ψ) : HLe t φ s φ :=
    ⟨hal.1, fun _ _ _ h ↦ h, fun u hu k hk h1 h2 ↦ (hψg u hu).1.trans (hal.2.2 u hu k hk h1 h2)⟩
  have hD {t : ZFSet.{u}} (ht : t ∈ FS.{u}) :
      HLe t ψ s ψ → ∀ j, Open N O e Neg t j → Open N O e Neg s j := by
    generalize hd : dom t = d
    induction d using ZFSet.inductionOn generalizing t with
    | h d ih =>
      intro hal j hj
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · rwa [(ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hal.1 hx)]
      · rcases (subset_snoc_iff hs hr hk).mp hal.1 with rfl | hsr
        · exact hj
        · have hal₂ : HLe r ψ s ψ := ⟨hsr, fun _ _ _ h ↦ h, fun u hu k' hk' h1 h2 ↦
            hal.2.2 u hu k' hk' h1 (h2.trans (subset_snoc r k))⟩
          refine ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl hal₂ j ?_
          by_contra hjr
          exact (hψg r hr).2 (hG hr (hal' hal₂)) k hk
            (hal.2.2 r hr k hk hsr fun _ h ↦ h) j ⟨hj, hjr⟩
  obtain ⟨c, hc, hcb⟩ := not_often (hAo hs .refl)
  obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs ψ hψ
  have hζ₁ : ZFSet.pair ζ ξ₁ ∈ R := (h.le_iff ζ hζ ξ₁ (hle hξ₁).1 s hs s hs ψ hψ φ hφ hcζ hc₁).mpr
    (.of_values fun u hu ↦ (hψg u hu).1)
  obtain ⟨η, hηζ, j, hj, hcj, hjη⟩ := hex ζ
    (h.trans hζ (hle hξ₁).1 (hle hξ₁).2 hζ₁ hξ₁) c hc
  have hη := (hle hηζ).1
  obtain ⟨t, ht, χ, hχ, hcη⟩ := h.total η hη
  have h1 := (h.le_iff η hη ζ hζ t ht s hs χ hχ ψ hψ hcη hcζ).mp hηζ
  refine ZFSet.mem_asymm hcj (hcb j hj (hD ht ⟨h1.1, fun _ _ _ h ↦ h, h1.2.2⟩ j
    ⟨hj, fun η' hη' χ' hχ' hc' hjn ↦ ?_⟩))
  obtain ⟨θ, hθ, hu⟩ := exists_upper hχ hχ'
  obtain ⟨ν, hν, hcν⟩ := h.surj t ht θ hθ
  exact hnp j ν (hnm _ _ _ hjn ((h.le_iff ν hν η' hη' t ht t ht θ hθ χ' hχ' hcν hc').mpr
    (.of_values fun u hu' ↦ (hu u hu').2))) (hpm _ _ _ hjη ((h.le_iff ν hν η hη t ht t ht θ hθ χ hχ
      hcν hcη).mpr (.of_values fun u hu' ↦ (hu u hu').1)))

end Hechler

end TopologyByExample.Forcing
