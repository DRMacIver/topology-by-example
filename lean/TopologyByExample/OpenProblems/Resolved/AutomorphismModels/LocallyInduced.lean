/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
public import TopologyByExample.Forcing.TrivialGluing.Model
public import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Reflect

/-!
# Locally induced automorphisms in a transitive model

The gluing theorem for a function `F` in a transitive model `N` of ZFC which lifts an automorphism
of the sets of natural numbers in `N` modulo finite sets, in the terms of `AutomorphismsInducedIn`.

* `LocallyInduced`: the restriction of a function to a smaller model is induced on the subsets of
  densely many sets.
* `exists_inducesMap`: if `F` is induced by one-to-one partial functions in `N` on densely many sets
  in `N`, and a sequence in `N` of one-to-one partial functions contains all of these functions
  modulo finite sets, then `F` is induced by a relation in `N` with finite rows.
* `automorphismsInducedIn_of_local`: the principle `AutomorphismsInducedIn N` holds if every
  automorphism in `N` has these properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}

/-- The map on sets of natural numbers given by a function between sets of subsets of `ω`. -/
@[expose] noncomputable def mapOf (F : ZFSet.{u}) (c : Set ℕ) : Set ℕ := rd ℕ (apply F (st c))

/-- The one-to-one partial function `X` induces the function `F` on those subsets of its domain
which are in `N`. -/
@[expose] def InducesOn (N : Set ZFSet.{u}) (F : ZFSet.{u}) (X : Set (ℕ × ℕ)) : Prop :=
  PartialInj X ∧
    ∀ c, Real N c → (∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* mapOf F c

/-- The restriction of `Φ` to the model `W` is induced by relations in `W` with finite rows on the
subsets of densely many infinite sets. -/
@[expose] def LocallyInduced (W : Set ZFSet.{u}) [TransitiveModel W] (Φ : ZFSet.{u}) : Prop :=
  ∀ c : Set ℕ, Real W c → c.Infinite → ∃ b g, Real W b ∧ b ⊆ c ∧ b.Infinite ∧ Real W g ∧
    (∀ l, {j | (l, j) ∈ g}.Finite) ∧ ∀ d, Real W d → d ⊆ b →
      image g d =* mapOf (TrivialAutomorphisms.below W Φ) d

/-- Reading a subset of `ω` and representing the result gives it back. -/
theorem st_rd {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega) : st (rd ℕ x) = x := by
  ext y
  rw [mem_st]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · intro hy
    have h := en_de (α := ℕ) (hx hy)
    exact ⟨de ℕ y, by rwa [rd, mem_ofPred_eq, h], h.symm⟩

private theorem st_mem {c : Set ℕ} (hc : Real N c) : st c ∈ powersetIn N ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hc, st_subset c⟩

private theorem eventually_iff {P : ZFSet.{u} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n) ↔ {n : ℕ | ¬ P (zfNat n)}.Finite := by
  constructor
  · rintro ⟨k, hk, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (finite_Iic k).subset fun n hn ↦ not_lt.mp fun h1 ↦
      hn (h _ (zfNat_mem_omega n) ((zfNat_mem_zfNat_iff k n).mpr h1))
  · intro h
    obtain ⟨b, hb⟩ := h.bddAbove
    refine ⟨_, zfNat_mem_omega b, fun n hn hbn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact by_contra fun h1 ↦ ((zfNat_mem_zfNat_iff b n).mp hbn).not_ge (hb h1)

private theorem eventually_iff_almostEq {P : ZFSet.{u} → Prop} {A B : Set ℕ}
    (h : ∀ n, P (zfNat n) ↔ (n ∈ A ↔ n ∈ B)) :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n) ↔ A =* B := by
  rw [eventually_iff, AlmostEq]
  refine Iff.of_eq (congrArg Set.Finite (Set.ext fun n ↦ ?_))
  rw [mem_ofPred_eq, h, mem_symmDiff]
  tauto

private theorem zfNat_mem_iff {x : ZFSet.{u}} {n : ℕ} : zfNat n ∈ x ↔ n ∈ rd ℕ x := Iff.rfl

section Function

variable (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)

include hF

private theorem pair_mem {c : Set ℕ} (hc : Real N c) : ZFSet.pair (st c) (apply F (st c)) ∈ F :=
  pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ st_mem hc)

private theorem rd_eq_mapOf {x y : ZFSet.{u}} (hx : x ⊆ ZFSet.omega) (h : ZFSet.pair x y ∈ F) :
    rd ℕ y = mapOf F (rd ℕ x) := by
  rw [mapOf, st_rd hx, apply_eq_of_mem (isFunction_of_isFunc hF) h]

private theorem apply_mem {c : Set ℕ} (hc : Real N c) :
    apply F (st c) ∈ powersetIn N ZFSet.omega :=
  apply_mem_codomain hF (st_mem hc)

private theorem real_mapOf {c : Set ℕ} (hc : Real N c) : Real N (mapOf F c) :=
  real_rd ((mem_powersetIn omega_mem).mp (apply_mem hF hc)).1

/-- A set in `N` contains the codes of the partial functions which induce `F` on their domains. -/
private theorem exists_family (hFN : F ∈ N) : ∃ W ∈ N, ∀ X : Set (ℕ × ℕ),
    X ∈ reads W ↔ Real N X ∧ InducesOn N F X := by
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ PartialInj (rd (ℕ × ℕ) (ρ 0))) :=
    all_coded (.imp (Term.mem (w 0) (.ofDef (.var 1))) (all_coded
      (.imp (Term.mem (w 0) (.ofDef (.var 2))) (.iff (Term.eq (w 1).fst (w 0).fst)
        (Term.eq (w 1).snd (w 0).snd)))))
  have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ F →
      (∀ l : ℕ, l ∈ rd ℕ (ρ 1) → ∃ j : ℕ, (l, j) ∈ rd (ℕ × ℕ) (ρ 2)) →
        {j : ℕ | ¬((∃ l : ℕ, l ∈ rd ℕ (ρ 1) ∧ (l, j) ∈ rd (ℕ × ℕ) (ρ 2)) ↔
          j ∈ rd ℕ (ρ 0))}.Finite) :=
    .imp (((Delta0Pred.pair_mem_const trans nonempty hFN 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
      (.imp (all_coded (.imp (Term.mem (v 0) (.ofDef (.var 2)))
          (ex_coded (Term.mem (.prodMk (v 1) (v 0)) (.ofDef (.var 4))))))
        (finite_def (.setOf (.not (.iff (ex_coded (.and (Term.mem (v 0) (.ofDef (.var 3)))
          (Term.mem (.prodMk (v 0) (v 1)) (.ofDef (.var 4)))))
            (Term.mem (v 0) (.ofDef (.var 1))))))))
  have h3 : Definable1 N (fun x ↦ PartialInj (rd (ℕ × ℕ) x) ∧
      ∀ y ∈ powersetIn N ZFSet.omega, ∀ z ∈ powersetIn N ZFSet.omega, ZFSet.pair y z ∈ F →
        (∀ l : ℕ, l ∈ rd ℕ y → ∃ j : ℕ, (l, j) ∈ rd (ℕ × ℕ) x) →
          {j : ℕ | ¬((∃ l : ℕ, l ∈ rd ℕ y ∧ (l, j) ∈ rd (ℕ × ℕ) x) ↔ j ∈ rd ℕ z)}.Finite) :=
    .and h1 (.ball_const trans (powersetIn_mem omega_mem)
      (.ball_const trans (powersetIn_mem omega_mem) h2))
  have hfin {A B : Set ℕ} : {j | ¬(j ∈ A ↔ j ∈ B)}.Finite ↔ A =* B := by
    rw [AlmostEq]
    refine Iff.of_eq (congrArg Set.Finite (Set.ext fun n ↦ ?_))
    rw [mem_ofPred_eq, mem_symmDiff]
    tauto
  refine ⟨_, sep_mem_of_definable h3 (powersetIn_mem (M := N) omega_mem), fun X ↦ ?_⟩
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨hx, h4, h5⟩ := ZFSet.mem_sep.mp hx
    refine ⟨real_rd ((mem_powersetIn omega_mem).mp hx).1, h4, fun c hc hcX ↦ hfin.mp ?_⟩
    have h6 := h5 _ (st_mem hc) _ (apply_mem hF hc) (pair_mem hF hc)
    simp only [rd_st] at h6
    exact h6 hcX
  · rintro ⟨hX, h4, h5⟩
    refine ⟨st X, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨hX, st_subset X⟩, ?_⟩, rd_st X⟩
    rw [rd_st]
    refine ⟨h4, fun y hy z hz hyz hyX ↦
      (hfin (A := image X (rd ℕ y)) (B := rd ℕ z)).mpr ?_⟩
    have hy' := (mem_powersetIn omega_mem).mp hy
    rw [rd_eq_mapOf hF hy'.2 hyz]
    exact h5 _ (real_rd hy'.1) hyX

end Function

/-- A function in `N` which lifts an automorphism gives a map which preserves the sets of natural
numbers in `N`, their intersections and finiteness, and is onto, modulo finite sets. -/
theorem mapOf_spec (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hL : LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F) :
    (∀ A, Real N A → Real N (mapOf F A)) ∧
    (∀ A, Real N A → ∀ B, Real N B → mapOf F (A ∩ B) =* mapOf F A ∩ mapOf F B) ∧
    (∀ A, Real N A → ((mapOf F A).Finite ↔ A.Finite)) ∧
    ∀ E, Real N E → ∃ C, Real N C ∧ mapOf F C =* E := by
  obtain ⟨hL1, -, hL3, hL4⟩ := hL
  have hr (c : Set ℕ) (n : ℕ) : zfNat.{u} n ∈ st c ↔ n ∈ c := en_mem_st
  have hfin (x : ZFSet.{u}) : (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∉ x) ↔
      (rd ℕ x).Finite := by
    refine eventually_iff.trans (Iff.of_eq (congrArg Set.Finite (Set.ext fun n ↦ ?_)))
    exact not_not
  refine ⟨fun A hA ↦ real_mapOf hF hA, fun A hA B hB ↦ ?_, fun A hA ↦ ?_, fun E hE ↦ ?_⟩
  · have hAB : Real N (A ∩ B) := STerm.real (.inter (.const hA) (.const hB))
    refine (eventually_iff_almostEq fun n ↦ Iff.rfl).mp ((hL1 _ (st_mem hA) _ (st_mem hB) _
      (st_mem hAB) _ (apply_mem hF hA) _ (apply_mem hF hB) _ (apply_mem hF hAB) (pair_mem hF hA)
      (pair_mem hF hB) (pair_mem hF hAB)).2 fun n hn ↦ ?_)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    simp only [hr, mem_inter_iff]
  · have h1 := hL3 _ (st_mem hA) _ (apply_mem hF hA) (pair_mem hF hA)
    rw [hfin, hfin, rd_st] at h1
    exact h1.symm
  · obtain ⟨x, hx, x', -, hxx, h1⟩ := hL4 _ (st_mem hE)
    have hx' := (mem_powersetIn omega_mem).mp hx
    refine ⟨rd ℕ x, real_rd hx'.1, ?_⟩
    rw [← rd_eq_mapOf hF hx'.2 hxx]
    exact (eventually_iff_almostEq fun n ↦ by rw [hr]; rfl).mp h1

/-- **Locally induced automorphisms are induced.** Let the function `F` in `N` lift an automorphism
of the sets of natural numbers in `N` modulo finite sets. Suppose that for each infinite set
in `N` there is a one-to-one partial function in `N` which induces `F` on the subsets of its
domain and is defined at infinitely many points of the set, and that every one-to-one partial
function in `N` inducing `F` on the subsets of its domain is contained modulo a finite set in a term
of the sequence `h` in `N` of one-to-one partial functions. Then `F` is induced by a relation in `N`
with finite rows. -/
theorem exists_inducesMap (hFN : F ∈ N)
    (hF : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F)
    (hL : LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F)
    {h : ℕ → Set (ℕ × ℕ)} (hN : Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1}) (hh : ∀ k, PartialInj (h k))
    (hcov : ∀ X, Real N X → InducesOn N F X → ∃ k, (X \ h k).Finite)
    (hl : ∀ c : Set ℕ, Real N c → c.Infinite →
      ∃ X, Real N X ∧ InducesOn N F X ∧ {q ∈ X | q.1 ∈ c}.Infinite) :
    ∃ G ∈ N, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn N ZFSet.omega) ZFSet.omega F G := by
  obtain ⟨h1, h2, h3, h4⟩ := mapOf_spec hF hL
  obtain ⟨W, hWN, hW⟩ := exists_family hF hFN
  obtain ⟨H, hHN, hHf, hH⟩ := exists_induced_real (W := W) (h := h) h1 h2
    (fun A hA ↦ (h3 A hA).mpr) h4 hWN (fun X hX ↦ ((hW X).mp hX).2.1)
    (fun X hX ↦ ((hW X).mp hX).2.2) hN hh (fun X hX ↦ hcov X ((hW X).mp hX).1 ((hW X).mp hX).2)
    fun c hc hci ↦ let ⟨X, h1, h2, h3⟩ := hl c hc hci; ⟨X, (hW X).mpr ⟨h1, h2⟩, h3⟩
  have hG : Definable2 N (fun x y ↦ (de ℕ x, de ℕ y) ∈ H) :=
    Term.mem (.prodMk (.ofDef (.var 0)) (.ofDef (.var 1))) (.const hHN)
  have hGm (m n : ℕ) : ZFSet.pair (zfNat m) (zfNat n) ∈
      ZFSet.pairSep (fun x y ↦ (de ℕ x, de ℕ y) ∈ H) ZFSet.omega.{u} ZFSet.omega ↔ (m, n) ∈ H := by
    have hd (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, -, b, -, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      simpa only [hd] using h2
    · exact fun h1 ↦ ⟨_, zfNat_mem_omega m, _, zfNat_mem_omega n, rfl, by simpa only [hd] using h1⟩
  refine ⟨_, pairSep_mem hG omega_mem omega_mem, fun p hp ↦ ?_, fun m hm ↦ ?_,
    fun x hx x' _ hxx ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact eventually_iff.mpr (by simpa only [hGm, not_not] using hHf m)
  · have hx' := (mem_powersetIn omega_mem).mp hx
    refine (eventually_iff_almostEq (A := image H (rd ℕ x)) (B := rd ℕ x') fun n ↦
      iff_congr ⟨?_, ?_⟩ Iff.rfl).mpr ?_
    · rintro ⟨m, hm, h1⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hx'.2 hm)
      exact ⟨m, hm, (hGm m n).mp h1⟩
    · rintro ⟨m, hm, h1⟩
      exact ⟨_, hm, (hGm m n).mpr h1⟩
    · rw [rd_eq_mapOf hF hx'.2 hxx]
      exact hH _ (real_rd hx'.1)

/-- If each automorphism in `N` of the sets of natural numbers modulo finite sets is induced by
one-to-one partial functions in `N` on densely many sets, and a sequence in `N` of one-to-one
partial functions contains all of these modulo finite sets, then all these automorphisms are induced
by relations in `N` with finite rows. -/
theorem automorphismsInducedIn_of_local
    (hloc : ∀ F ∈ N, ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) F →
      LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega F →
      (∀ c : Set ℕ, Real N c → c.Infinite →
        ∃ X, Real N X ∧ InducesOn N F X ∧ {q ∈ X | q.1 ∈ c}.Infinite) ∧
      ∃ h : ℕ → Set (ℕ × ℕ), Real N {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧ (∀ k, PartialInj (h k)) ∧
        ∀ X, Real N X → InducesOn N F X → ∃ k, (X \ h k).Finite) :
    AutomorphismsInducedIn N := by
  intro F hFN hF hL
  obtain ⟨h1, h, h2, h3, h4⟩ := hloc F hFN hF hL
  exact exists_inducesMap hFN hF hL h2 h3 h4 h1

end TopologyByExample.TrivialGluing
