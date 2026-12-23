/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.TowerData
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TowerKeeps
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.CohenSplit
public import TopologyByExample.Forcing.QSetIteration.Class

/-!
# Preorders of the first uncountable cardinal for towers

The poset of a tower along a filtration is equivalent to a preorder of `ω₁` with largest element `∅`
(`exists_relData`), and each such preorder satisfies the countable chain condition
(`RelData.bounded`). In the ground model there is also a preorder of `ω₁` which is equivalent to
Cohen forcing in all larger models (`exists_cohenRel`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
  Forcing.OCAZFC Forcing.MillerReflect IndependentSplitting

variable {W : Set ZFSet.{u}} [TransitiveModel W]

private theorem pair_mem_sep2 {P : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep P A B ↔ a ∈ A ∧ b ∈ B ∧ P a b := by
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, h₁, _, h₂, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁, h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ⟨_, h₁, _, h₂, rfl, h⟩

/-- Some map of `ω₁` onto a set of size at most `ℵ₁` has a given value at `∅`. -/
theorem exists_index {J j₀ : ZFSet.{u}} (hJ : J ∈ W) (hj₀ : j₀ ∈ J)
    (hi : HasInjectionIn W J (aleph1In W)) : ∃ π ∈ W, ZFSet.IsFunc (aleph1In W) J π ∧
      ZFSet.pair ∅ j₀ ∈ π ∧ ∀ j ∈ J, ∃ ξ ∈ aleph1In W, ZFSet.pair ξ j ∈ π := by
  have hO := aleph1In_mem (M := W)
  have ho := isOrdinal_aleph1In (M := W)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hJ hO hj₀ hi
  have hj₀W := trans hJ hj₀
  let P (ξ j : ZFSet.{u}) : Prop := (∃ η ∈ ξ, ξ = insert η η ∧ ZFSet.pair η j ∈ e) ∨
    ((¬ ∃ η ∈ ξ, ξ = insert η η) ∧ j = j₀)
  have hinj {η η' : ZFSet.{u}} (h : insert η η = insert η' η') : η = η' := by
    rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert η η : η ∈ insert η' η') with h1 | h1
    · exact h1
    rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert η' η' : η' ∈ insert η η) with h2 | h2
    · exact h2.symm
    · exact (ZFSet.mem_asymm h1 h2).elim
  refine ⟨ZFSet.pairSep P (aleph1In W) J, pairSep_mem (by zfdef) hO hJ,
    ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, ?_, fun j hj ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · by_cases h : ∃ η ∈ ξ, ξ = insert η η
    · obtain ⟨η, hη, rfl⟩ := h
      have hη1 := ho.isTransitive _ hξ hη
      refine ⟨apply e η, pair_mem_sep2.mpr ⟨hξ, apply_mem_codomain hef hη1,
        .inl ⟨η, hη, rfl, (pair_mem_iff_apply hef hη1).mpr rfl⟩⟩, fun j hj ↦ ?_⟩
      rcases (pair_mem_sep2.mp hj).2.2 with ⟨η', hη', he, h1⟩ | ⟨h1, -⟩
      · obtain rfl := hinj he
        exact (pair_mem_iff_apply hef hη1).mp h1
      · exact (h1 ⟨η, hη, rfl⟩).elim
    · refine ⟨j₀, pair_mem_sep2.mpr ⟨hξ, hj₀, .inr ⟨h, rfl⟩⟩, fun j hj ↦ ?_⟩
      rcases (pair_mem_sep2.mp hj).2.2 with ⟨η, hη, he, -⟩ | ⟨-, h1⟩
      exacts [(h ⟨η, hη, he⟩).elim, h1]
  · exact pair_mem_sep2.mpr ⟨zero_mem_aleph1, hj₀, .inr ⟨fun ⟨η, hη, _⟩ ↦
      ZFSet.notMem_empty _ hη, rfl⟩⟩
  · obtain ⟨η, hη, h⟩ := hes j hj
    exact ⟨insert η η, succ_mem_aleph1 hη, pair_mem_sep2.mpr ⟨succ_mem_aleph1 hη, hj,
      .inl ⟨η, ZFSet.mem_insert _ _, rfl, h⟩⟩⟩

/-- **A preorder of `ω₁` for each tower.** -/
theorem exists_relData {u : ZFSet.{u}} (hu : u ∈ W) : ∃ R ∈ W, ∃ π ∈ W,
    R ⊆ ZFSet.prod (aleph1In W) (aleph1In W) ∧ RelData (aleph1In W) R u π := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  let i₀ : Idx := (0, (∅, ∅))
  have hj₀ : ZFSet.pair ∅ (en i₀) ∈ ZFSet.prod (aleph1In W) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨zero_mem_aleph1, en_mem_omega _⟩
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := exists_index (prod_mem hO hω) hj₀
    (hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hO hω
      (hasInjectionIn_of_subset hO fun _ h ↦ h)
        (hasInjectionIn_of_subset hω omega_subset_aleph1In))
  have hfam : STerm W (fun ρ ↦ rowOf u (ρ 0)) := pair_en_def hu (.var 1) (.ofDef (.var 0))
  let P (q p : ZFSet.{u}) : Prop := ∃ ξ ∈ aleph1In W, ∃ ζ ∈ aleph1In W, ∃ i k : Idx,
    ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π ∧ ZFSet.pair q (ZFSet.pair ζ (en k)) ∈ π ∧
      Extends (gcond (rowOf u) ζ k) (gcond (rowOf u) ξ i)
  have hpp {t : (ℕ → ZFSet.{u}) → Idx} (ht : Term W t) (a b : ℕ) : DefinablePred W
      (fun ρ ↦ ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (en (t ρ))) ∈ π) := by
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ (a + 1)) (ZFSet.pair (ρ (b + 1)) (ρ 0)) ∈ π) := by zfdef
    have h : DefinablePred W (fun ρ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), de Idx n = t ρ ∧
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) n) ∈ π) :=
      .bex_const trans omega_mem (.and (Term.eq (.ofDef (.var 0)) ht.shift) h1)
    refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, h⟩⟩
    rintro ⟨n, hn, h1, h2⟩
    rwa [← h1, en_de hn]
  have hP : Definable2 W P := by
    have h : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i k : Idx,
        ZFSet.pair (ρ 3) (ZFSet.pair (ρ 1) (en i)) ∈ π ∧
          ZFSet.pair (ρ 2) (ZFSet.pair (ρ 0) (en k)) ∈ π ∧
            Extends (gcond (rowOf u) (ρ 0) k) (gcond (rowOf u) (ρ 1) i)) :=
      ex_coded (ex_coded (.and (hpp (.ofDef (.var 1)) 5 3) (.and (hpp (.ofDef (.var 0)) 4 2)
        (gcond_extends hfam 2 3 (.ofDef (.var 0)) (.ofDef (.var 1))))))
    exact .bex_const trans hO (.bex_const trans hO h)
  have huniq {p ξ ζ : ZFSet.{u}} (hp : p ∈ aleph1In W) {i k : Idx}
      (h : ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π) (h' : ZFSet.pair p (ZFSet.pair ζ (en k)) ∈ π) :
      ξ = ζ ∧ i = k := by
    rw [pair_mem_iff_apply hπf hp] at h h'
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (h.trans h'.symm)
    exact ⟨h1, by rw [← de_en i, h2, de_en]⟩
  refine ⟨ZFSet.pairSep P (aleph1In W) (aleph1In W), pairSep_mem hP hO hO, π, hπ, fun z hz ↦ ?_,
    fun ξ hξ ↦ ?_, fun p hp ↦ ?_, fun ξ hξ i ↦ ?_, fun p hp ξ _ ζ _ i k ↦ huniq hp,
    fun p hp q hq ξ hξ ζ hζ i k h1 h2 ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨ζ, hζ, n, hn, h1⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hπf hξ)
    refine pair_mem_sep2.mpr ⟨hξ, zero_mem_aleph1, ∅, zero_mem_aleph1, ζ, hζ, i₀, de Idx n, hπ0,
      ?_, ?_⟩
    · rw [en_de hn]
      exact (pair_mem_iff_apply hπf hξ).mpr h1.symm
    · have h2 (n : ℕ) : n ∉ (gcond (rowOf u) ∅ i₀).1 := fun h ↦ h (iff_of_false id
        (Finset.notMem_empty n))
      exact ⟨fun n hn ↦ (h2 n hn).elim, fun n hn ↦ (h2 n hn).elim⟩
  · obtain ⟨ζ, hζ, n, hn, h1⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hπf hp)
    exact ⟨ζ, hζ, de Idx n, by rw [en_de hn]; exact (pair_mem_iff_apply hπf hp).mpr h1.symm⟩
  · exact hπs _ (ZFSet.pair_mem_prod.mpr ⟨hξ, en_mem_omega i⟩)
  · constructor
    · intro h
      obtain ⟨-, -, ξ', -, ζ', -, i', k', h3, h4, h5⟩ := pair_mem_sep2.mp h
      obtain ⟨rfl, rfl⟩ := huniq hp h1 h3
      obtain ⟨rfl, rfl⟩ := huniq hq h2 h4
      exact h5
    · exact fun h ↦ pair_mem_sep2.mpr ⟨hq, hp, ξ, hξ, ζ, hζ, i, k, h1, h2, h⟩

namespace RelData

variable {N : ZFSet.{u} → Set ZFSet.{u}} [∀ ε, TransitiveModel (N ε)] {F R π v : ZFSet.{u}}
  {ε : ZFSet.{u} → ZFSet.{u}} {G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)}

theorem towerRel (h : RelData (aleph1In W) R v π) (hπ : π ∈ W) :
    TowerRel W (aleph1In W) R (rowOf v) π :=
  ⟨hπ, h.total, h.surj, h.le_iff⟩

/-- **The preorder of a tower satisfies the countable chain condition.** -/
theorem bounded (h : RelData (aleph1In W) R v π) (hπ : π ∈ W) (hN : Filtration W N)
    (hG : CodedRun W N F ε G (rowOf v)) : BoundedPreorder W (aleph1In W) R := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  refine ⟨fun p hp ↦ ?_, h.top, fun p hp q hq r hr h1 h2 ↦ ?_, fun A hA hAa ↦ ?_⟩
  · obtain ⟨ξ, hξ, i, h1⟩ := h.total p hp
    exact (h.le_iff p hp p hp ξ hξ ξ hξ i i h1 h1).mpr (.refl _)
  · obtain ⟨ξ, hξ, i, h3⟩ := h.total p hp
    obtain ⟨ζ, hζ, k, h4⟩ := h.total q hq
    obtain ⟨η, hη, l, h5⟩ := h.total r hr
    exact (h.le_iff r hr p hp η hη ξ hξ l i h5 h3).mpr
      (((h.le_iff q hq p hp ζ hζ ξ hξ k i h4 h3).mp h1).trans
        ((h.le_iff r hr q hq η hη ζ hζ l k h5 h4).mp h2))
  -- the numbers of the conditions of an antichain
  let A' := ZFSet.sep (fun j ↦ ∃ p ∈ A, ZFSet.pair p j ∈ π) (ZFSet.prod (aleph1In W) ZFSet.omega)
  have hA' : A' ∈ W := sep_mem_of_definable (by zfdef) (prod_mem hO hω)
  have hcomp {p q ξ ζ : ZFSet.{u}} (hp : p ∈ A) (hq : q ∈ A) (hξ : ξ ∈ aleph1In W)
      (hζ : ζ ∈ aleph1In W) {i k : Idx} (h1 : ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π)
      (h2 : ZFSet.pair q (ZFSet.pair ζ (en k)) ∈ π) (hr : ∃ r ∈ fullPoset W (rowOf v),
        Extends r (gcond (rowOf v) ξ i) ∧ Extends r (gcond (rowOf v) ζ k)) : p = q := by
    by_contra hpq
    obtain ⟨r, hr, h3, h4⟩ := hr
    obtain ⟨η, hη, l, rfl⟩ := exists_gcond zero_mem_aleph1 hr
    obtain ⟨s, hs, h5⟩ := h.surj η hη l
    exact (hAa p hp).2 q hq hpq ⟨s, hs, (h.le_iff p (hAa p hp).1 s hs ξ hξ η hη i l h1 h5).mpr h3,
      (h.le_iff q (hAa q hq).1 s hs ζ hζ η hη k l h2 h5).mpr h4⟩
  have hc : IsCountableIn W A' := hG.isCountableIn_of_antichain hN hA' ZFSet.sep_subset
    fun ξ ζ i k h1 h2 hr ↦ by
      obtain ⟨h3, p, hp, h4⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨h5, q, hq, h6⟩ := ZFSet.mem_sep.mp h2
      have hξ := (ZFSet.pair_mem_prod.mp h3).1
      have hζ := (ZFSet.pair_mem_prod.mp h5).1
      obtain rfl := hcomp hp hq hξ hζ h4 h6 hr
      exact h.uniq p (hAa p hp).1 ξ hξ ζ hζ i k h4 h6
  have hAO : A ⊆ aleph1In W := fun p hp ↦ (hAa p hp).1
  have hAc : IsCountableIn W A := by
    refine hasInjectionIn_trans hA hA' hω ⟨ZFSet.sep (fun z ↦ ∃ p ∈ A, ∃ j ∈ A',
      z = ZFSet.pair p j ∧ ZFSet.pair p j ∈ π) (ZFSet.prod A A'),
        sep_mem_of_definable (by zfdef) (prod_mem hA hA'), ⟨ZFSet.sep_subset, fun p hp ↦ ?_⟩,
          fun p hp q hq j _ h1 h2 ↦ ?_⟩ hc
    · obtain ⟨ξ, hξ, i, h1⟩ := h.total p (hAO hp)
      have h2 : ZFSet.pair ξ (en i) ∈ A' :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, en_mem_omega i⟩, p, hp, h1⟩
      refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h2⟩, p, hp, _, h2, rfl, h1⟩,
        fun j hj ↦ ?_⟩
      obtain ⟨-, p', -, j', hj', he, h3⟩ := ZFSet.mem_sep.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨ζ, hζ, n, hn, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hj').1
      rw [← en_de (α := Idx) hn] at h3 ⊢
      obtain ⟨rfl, h4⟩ := h.uniq p (hAO hp) ξ hξ ζ hζ i _ h1 h3
      rw [h4]
    · obtain ⟨-, p', -, j', hj', he, h3⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨-, q', -, j'', -, he, h4⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨ξ, hξ, n, hn, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hj').1
      rw [← en_de (α := Idx) hn] at h3 h4
      exact hcomp hp hq hξ hξ h3 h4 ⟨_, gcond_mem hξ _, .refl _, .refl _⟩
  obtain ⟨β, hβ, hb⟩ := regular_bound hO isRegularCardinalIn_aleph1In omega_mem_aleph1In hA hAc
    (P := fun x y ↦ y = x) (by zfdef) fun x hx ↦ ⟨x, hAO hx, rfl⟩
  refine ⟨β, hβ, fun ξ hξ h1 ↦ ?_⟩
  obtain ⟨y, hy, rfl⟩ := hb ξ hξ
  exact ZFSet.mem_asymm h1 hy

end RelData

/-- **Cohen forcing on `ω₁`.** Some preorder of `ω₁` in the model with largest element `∅` is
equivalent to Cohen forcing in all larger models with the same `ω₁`. -/
theorem exists_cohenRel : ∃ R ∈ W, ∃ e, R ⊆ ZFSet.prod (aleph1In W) (aleph1In W) ∧
    (∀ ξ ∈ aleph1In W, ZFSet.pair ξ ∅ ∈ R) ∧ CohenRel W (aleph1In W) R e := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  obtain ⟨e, he, hef, he0, hes⟩ := exists_index hω (en_mem_omega ((0, ∅) : ℕ × Finset ℕ))
    (hasInjectionIn_of_subset hω omega_subset_aleph1In)
  have h0 : finCond e ∅ = (0, ∅) := by
    rw [finCond, ← (pair_mem_iff_apply hef zero_mem_aleph1).mp he0, de_en]
  have hP : Definable2 W (fun q p ↦ Above (finCond e q) (finCond e p)) := by
    have h := finCond_term he
    exact .and (Term.le (.fst (h 1)) (.fst (h 0))) (all_coded (.imp
      (Term.lt (.ofDef (.var 0)) (.fst (h 2))) (.iff
        (Term.finMem (.ofDef (.var 0)) (.snd (h 1))) (Term.finMem (.ofDef (.var 0))
          (.snd (h 2))))))
  refine ⟨ZFSet.pairSep (fun q p ↦ Above (finCond e q) (finCond e p)) (aleph1In W) (aleph1In W),
    pairSep_mem hP hO hO, e, fun z hz ↦ ?_, fun ξ hξ ↦ ?_, he, hef, fun p hp q hq ↦ ?_, fun s ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · refine pair_mem_sep2.mpr ⟨hξ, zero_mem_aleph1, ?_⟩
    rw [h0]
    exact ⟨Nat.zero_le _, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  · exact pair_mem_sep2.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hq, hp, h⟩⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (en_mem_omega s)
    exact ⟨ξ, hξ, by rw [finCond, ← (pair_mem_iff_apply hef hξ).mp h, de_en]⟩

namespace CohenRel

variable {P R e : ZFSet.{u}}

theorem Above.trans {r s t : ℕ × Finset ℕ} (h : Above r s) (h' : Above s t) : Above r t :=
  ⟨h'.1.trans h.1, fun i hi ↦ (h.2 i (hi.trans_le h'.1)).trans (h'.2 i hi)⟩

omit [TransitiveModel W] in
theorem mono {W' : Set ZFSet.{u}} (hs : W ⊆ W') (h : CohenRel W P R e) : CohenRel W' P R e :=
  ⟨hs h.mem, h.func, h.le_iff, h.surj⟩

omit [TransitiveModel W] in
theorem refl (h : CohenRel W P R e) (p : ZFSet.{u}) (hp : p ∈ P) : ZFSet.pair p p ∈ R :=
  (h.le_iff p hp p hp).mpr (.refl _)

omit [TransitiveModel W] in
theorem trans_rel (h : CohenRel W P R e) (p : ZFSet.{u}) (hp : p ∈ P) (q : ZFSet.{u}) (hq : q ∈ P)
    (r : ZFSet.{u}) (hr : r ∈ P) (h1 : ZFSet.pair p q ∈ R) (h2 : ZFSet.pair q r ∈ R) :
    ZFSet.pair p r ∈ R :=
  (h.le_iff r hr p hp).mpr (Above.trans ((h.le_iff q hq p hp).mp h1) ((h.le_iff r hr q hq).mp h2))

/-- Preorders equivalent to Cohen forcing have no names for fillers of unfilled towers. -/
theorem noFill (h : CohenRel W P R e) (hP : P ∈ W) (hR : R ∈ W) : NoFill W P R :=
  h.linked.noFill hP hR h.refl h.trans_rel

end CohenRel

/-- Linked preorders of `ω₁` satisfy the countable chain condition. -/
theorem LinkedRel.bounded {R : ZFSet.{u}} (h : LinkedRel W (aleph1In W) R)
    (hr : ∀ p ∈ aleph1In W, ZFSet.pair p p ∈ R) (ht : ∀ ξ ∈ aleph1In W, ZFSet.pair ξ ∅ ∈ R)
    (htr : ∀ p ∈ aleph1In W, ∀ q ∈ aleph1In W, ∀ r ∈ aleph1In W, ZFSet.pair p q ∈ R →
      ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) : BoundedPreorder W (aleph1In W) R := by
  have hO := aleph1In_mem (M := W)
  have hω := omega_mem (M := W)
  refine ⟨hr, ht, htr, fun A hA hAa ↦ ?_⟩
  obtain ⟨L, hL, hL1, hL2⟩ := h
  obtain ⟨β, hβ, hb⟩ := regular_bound hO isRegularCardinalIn_aleph1In omega_mem_aleph1In hω
    (isCountableIn_omega (M := W)) (P := fun n p ↦ ∀ q ∈ A, ZFSet.pair q n ∈ L → q = p)
      (by zfdef) fun n hn ↦ by
        by_cases h : ∃ q ∈ A, ZFSet.pair q n ∈ L
        · obtain ⟨p, hp, h1⟩ := h
          refine ⟨p, (hAa p hp).1, fun q hq h2 ↦ ?_⟩
          by_contra hpq
          obtain ⟨r, hr, h3, h4⟩ := hL2 n hn q (hAa q hq).1 p (hAa p hp).1 h2 h1
          exact (hAa q hq).2 p hp hpq ⟨r, hr, h3, h4⟩
        · exact ⟨∅, zero_mem_aleph1, fun q hq h1 ↦ (h ⟨q, hq, h1⟩).elim⟩
  refine ⟨β, hβ, fun ξ hξ h1 ↦ ?_⟩
  obtain ⟨n, hn, h2⟩ := hL1 ξ (hAa ξ hξ).1
  obtain ⟨p, hp, h3⟩ := hb n hn
  exact ZFSet.mem_asymm h1 (h3 ξ hξ h2 ▸ hp)

end TopologyByExample.TrivialAutomorphisms
