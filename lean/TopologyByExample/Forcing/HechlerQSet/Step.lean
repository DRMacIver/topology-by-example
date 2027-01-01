/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Avoiding an ideal adds no unsplit set

Consider a name for an infinite set of natural numbers in the forcing with finite sequences and
assignments of small sets. For a finite sequence `t`, let `F(t)` be the set of numbers that no
condition with first coordinate `t` can exclude. Let `K(t)` be the set of `k` such that
`F(t ⌢ k) \ F(t)` is not empty, and let `m(t, k)` be the least element of this difference. If `K(t)`
is not small then it has an infinite subset `D(t)` with finite intersection with each small set,
and `k ↦ m(t, k)` is finite-to-one on `D(t)`. The sets `F(t)` and `m(t, D(t))` belong to the ground
model. If a set `a` of natural numbers meets each infinite set among them in an infinite set, then
it meets the named set in an infinite set.

`exists_test_sets_of_selects` states this for any set of assignments which is closed under unions
and has such subsets. In place of one set `D(t)` it takes a sequence of infinite sets such that each
assignment is almost disjoint from one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Filling

namespace Avoid

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O B S F e : ZFSet.{u}}

/-- An uncaught infinite set has finite intersection with each small set. -/
theorem not_often_of_not_caught {D φ u : ZFSet.{u}} (hD : D ∈ N) (hDw : D ⊆ ZFSet.omega)
    (hc : ¬ Caught B S D) (hφ : φ ∈ small N B S) (hu : u ∈ natSeqs.{u}) :
    ¬ Often fun k ↦ k ∈ D ∧ ZFSet.pair u k ∈ φ := by
  intro ho
  obtain ⟨hφN, -, hφ⟩ := mem_small.mp hφ
  have hD' : ZFSet.sep (fun k ↦ ZFSet.pair u k ∈ φ) D ∈ N := sep_mem_of_definable
    (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N) [u, φ]
      (by simp [TransitiveModel.trans natSeqs_mem hu, hφN])).of_iff fun _ _ ↦ Iff.rfl) hD
  exact hc ((hφ u hu _ hD' (fun _ h ↦ hDw (ZFSet.mem_sep.mp h).1) (fun m hm ↦
    let ⟨j, hj, hmj, h⟩ := ho m hm; ⟨j, hj, hmj, ZFSet.mem_sep.mpr h⟩)
      fun k hk ↦ (ZFSet.mem_sep.mp hk).2).mono fun k hk ↦ (ZFSet.mem_sep.mp hk).1)

/-- No condition with first coordinate `t` puts `j` in the relation `Neg`. -/
@[expose] def Open (F O e Neg t j : ZFSet.{u}) : Prop :=
  j ∈ ZFSet.omega.{u} ∧ ∀ ξ ∈ O, ∀ φ ∈ F,
    ZFSet.pair ξ (ZFSet.pair t φ) ∈ e → ZFSet.pair j ξ ∉ Neg

/-- The number `j` belongs to the section of `V` at `t ⌢ k` and not to the section at `t`. -/
@[expose] def Gap (V t k j : ZFSet.{u}) : Prop :=
  ZFSet.pair (snoc t k) j ∈ V ∧ ZFSet.pair t j ∉ V

theorem delta0_gap (p V t k j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ s ∈ ρ p, s = snoc (ρ t) (ρ k) ∧ ZFSet.pair s (ρ j) ∈ ρ V ∧ ZFSet.pair (ρ t) (ρ j) ∉ ρ V) :=
  PureDelta0.bex p ((PureDelta0.isSnoc (t + 1) (k + 1) 0).and
    ((PureDelta0.pair_mem 0 (j + 1) (V + 1)).and (PureDelta0.pair_mem (t + 1) (j + 1) (V + 1)).not))

theorem gap_iff {V t k j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    (∃ s ∈ natSeqs.{u}, s = snoc t k ∧ ZFSet.pair s j ∈ V ∧ ZFSet.pair t j ∉ V) ↔ Gap V t k j :=
  ⟨fun ⟨_, _, he, h⟩ ↦ by subst he; exact h, fun h ↦ ⟨_, snoc_mem_finSeqs ht hk, rfl, h⟩⟩

theorem exists_open_set (hF : F ∈ N) (hO : O ∈ N) (he : e ∈ N) {Neg : ZFSet.{u}}
    (hn : Neg ∈ N) : ∃ V ∈ N, V ⊆ ZFSet.prod natSeqs ZFSet.omega ∧
      ∀ t ∈ natSeqs.{u}, ∀ j, ZFSet.pair t j ∈ V ↔ Open F O e Neg t j := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h : Definable2 N (Open F O e Neg) :=
    (((PureDelta0.mem 1 2).and (PureDelta0.ball 4 (PureDelta0.ball 4
      ((pair_pair_mem 1 2 0 7).imp (PureDelta0.pair_mem 3 1 8).not)))).toDefinable2 (M := N)
        [ZFSet.omega, F, O, e, Neg] (by simp [hw, hF, hO, he, hn])).of_iff fun _ _ ↦ Iff.rfl
  exact ⟨_, pairSep_mem h natSeqs_mem hw, pairSep_subset, fun t ht j ↦ pair_mem_pairSep.trans
    ⟨fun h ↦ h.2.2, fun h ↦ ⟨ht, h.1, h⟩⟩⟩

/-- The selection of successors. The sections of `E` are infinite subsets of `K(t)`, for each number
`j` a section has only finitely many members at which `j` is a new open number, and each assignment
in `F` is almost disjoint from some section. -/
@[expose] def Selects (F K V t E : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega.{u}, Often fun k ↦ ZFSet.pair i k ∈ E) ∧
  (∀ i ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E → ZFSet.pair t k ∈ K) ∧
  (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ¬ Often fun k ↦ ZFSet.pair i k ∈ E ∧ Gap V t k j) ∧
  ∀ φ ∈ F, ∃ i ∈ ZFSet.omega.{u}, ¬ Often fun k ↦ ZFSet.pair i k ∈ E ∧ ZFSet.pair t k ∈ φ

/-- One infinite set which is almost disjoint from each assignment can be used for all sections. -/
theorem selects_prod {K V t D : ZFSet.{u}} (hDN : D ∈ N) (hDw : D ⊆ ZFSet.omega)
    (hD : Often (· ∈ D))
    (hK : ∀ k ∈ D, ZFSet.pair t k ∈ K) (hF : ∀ φ ∈ F, ¬ Often fun k ↦ k ∈ D ∧ ZFSet.pair t k ∈ φ)
    (hV : ∀ j ∈ ZFSet.omega.{u}, ∃ ψ ∈ F, ∀ k ∈ ZFSet.omega.{u}, Gap V t k j →
      ZFSet.pair t k ∈ ψ) :
    ZFSet.prod ZFSet.omega D ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega) ∧
      Selects F K V t (ZFSet.prod ZFSet.omega D) := by
  refine ⟨(mem_powersetIn (prod_mem omega_mem omega_mem)).mpr ⟨prod_mem omega_mem hDN,
    fun z hz ↦ by
      obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hDw hk⟩⟩,
    fun i hi ↦ hD.mono fun k _ hk ↦ ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩,
    fun i _ k _ h ↦ hK k (ZFSet.pair_mem_prod.mp h).2, fun i _ j hj ho ↦ ?_,
    fun φ hφ ↦ ⟨∅, ZFSet.omega_zero, fun ho ↦ hF φ hφ (ho.mono fun k _ h ↦
      ⟨(ZFSet.pair_mem_prod.mp h.1).2, h.2⟩)⟩⟩
  obtain ⟨ψ, hψ, h⟩ := hV j hj
  exact hF ψ hψ (ho.mono fun k _ hk ↦
    ⟨(ZFSet.pair_mem_prod.mp hk.1).2, h k (hDw (ZFSet.pair_mem_prod.mp hk.1).2) hk.2⟩)

/-- **The least new open numbers along selected successors.** The set `K` consists of the pairs of a
sequence and a value with a new open number, and `K₀` of those pairs at whose sequence no selection
with the property `C` exists. At the other sequences the section of `W` at `t ⌢ i` is the set of
least new open numbers at the members of the section at `i` of a selection. -/
private theorem exists_gap_sets (hF : F ∈ N) {C : ZFSet.{u} → Prop} (hC : Definable1 N C)
    {V : ZFSet.{u}} (hV : V ∈ N) :
    ∃ K ∈ N, (∀ t k, ZFSet.pair t k ∈ K ↔ t ∈ natSeqs.{u} ∧ k ∈ ZFSet.omega.{u} ∧
        ∃ j ∈ ZFSet.omega.{u}, Gap V t k j) ∧
      ∃ K₀ ∈ N, K₀ ⊆ ZFSet.prod natSeqs ZFSet.omega ∧ (∀ t k, ZFSet.pair t k ∈ K₀ ↔
        ZFSet.pair t k ∈ K ∧ ¬ ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega),
          C E ∧ Selects F K V t E) ∧
      ∃ W ∈ N, (∀ s, (∃ j, ZFSet.pair s j ∈ W) → ∃ t ∈ natSeqs.{u}, ∃ i ∈ ZFSet.omega.{u},
          s = snoc t i ∧ ∃ E, C E ∧ ∀ j, ZFSet.pair s j ∈ W → ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair i k ∈ E ∧ Gap V t k j) ∧
        ∀ t ∈ natSeqs.{u}, (∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega),
            C E ∧ Selects F K V t E) →
          ∃ E, Selects F K V t E ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
            ZFSet.pair (snoc t i) j ∈ W ↔ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E ∧
              Gap V t k j ∧ ∀ l ∈ j, ¬ Gap V t k l := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have hQ := powersetIn_mem (prod_mem hw hw)
  let K := ZFSet.pairSep (fun t k ↦ ∃ j ∈ ZFSet.omega.{u}, Gap V t k j) natSeqs ZFSet.omega
  have hK : K ∈ N := pairSep_mem (by unfold Gap snoc; zfdef) hFS hw
  let G := fun t E ↦ C E ∧ Selects F K V t E
  have hG : Definable2 N G := by
    unfold G Selects Often Gap snoc
    zfdef [hC]
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun t E ↦
      (∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), G t E) → G t E) hFS hQ
        (by zfdef [hG]) fun t _ ↦ by
    by_cases h : ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), G t E
    · obtain ⟨E, hE, h⟩ := h
      exact ⟨E, hE, fun _ ↦ h⟩
    · exact ⟨∅, (mem_powersetIn (prod_mem hw hw)).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩,
        fun h' ↦ (h h').elim⟩
  let W := ZFSet.pairSep (fun s j ↦ ∃ t ∈ natSeqs.{u}, ∃ i ∈ ZFSet.omega.{u}, s = snoc t i ∧
    ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), ZFSet.pair t E ∈ f ∧ G t E ∧
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E ∧ Gap V t k j ∧ ∀ l ∈ j, ¬ Gap V t k l)
        natSeqs ZFSet.omega
  have hW : W ∈ N := pairSep_mem (by unfold Gap snoc; zfdef [hG]) hFS hw
  have hfi := isFunction_of_isFunc hff
  have key {t i j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hi : i ∈ ZFSet.omega.{u})
      (h : ZFSet.pair (snoc t i) j ∈ W) : G t (apply f t) ∧ ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair i k ∈ apply f t ∧ Gap V t k j ∧ ∀ l ∈ j, ¬ Gap V t k l := by
    obtain ⟨-, -, t', ht', i', hi', he, E, -, htE, h⟩ := pair_mem_pairSep.mp h
    obtain rfl := snoc_left_inj ht ht' hi hi' he
    obtain rfl := snoc_inj ht hi hi' he
    rwa [apply_eq_of_mem hfi htE]
  refine ⟨K, hK, fun _ _ ↦ pair_mem_pairSep, ZFSet.pairSep (fun t k ↦ ZFSet.pair t k ∈ K ∧
    ¬ ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), G t E) natSeqs ZFSet.omega,
      pairSep_mem (by zfdef [hG]) hFS hw, pairSep_subset, fun t k ↦ pair_mem_pairSep.trans
        ⟨fun h ↦ h.2.2, fun h ↦ ⟨(pair_mem_pairSep.mp h.1).1, (pair_mem_pairSep.mp h.1).2.1, h⟩⟩,
      W, hW, fun s ⟨j, hj⟩ ↦ ?_, fun t ht hex ↦ ?_⟩
  · obtain ⟨-, -, t, ht, i, hi, rfl, -⟩ := pair_mem_pairSep.mp hj
    refine ⟨t, ht, i, hi, rfl, _, (key ht hi hj).1.1, fun j hj ↦ ?_⟩
    obtain ⟨k, hk, hik, hg, -⟩ := (key ht hi hj).2
    exact ⟨k, hk, hik, hg⟩
  · exact ⟨_, (hfs t ht hex).2, fun i hi j hj ↦ ⟨fun h ↦ (key ht hi h).2, fun h ↦
      pair_mem_pairSep.mpr ⟨snoc_mem_finSeqs ht hi, hj, t, ht, i, hi, rfl, _,
        apply_mem_codomain hff ht, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ ht),
          hfs t ht hex, h⟩⟩⟩

/-- **Test sets for a name.** Let `F` be a set of assignments which is closed under unions, and
suppose that a set of pairs belongs to `F` if at each sequence no selection with the property `C`
exists. For a name of an infinite set there are countably many ground model sets such that any set
that meets the infinite ones in infinite sets also meets the named set in an infinite set. Here
`Neg` and `Pos` relate a number to the conditions that exclude it and that include it. Each test set
consists of open numbers or of new open numbers along a selection with the property `C`. -/
theorem exists_test_sets_of_selects (h : IsCopy F R O e) (hF : F ∈ N)
    (hFu : ∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F) (hO : O ∈ N) (he : e ∈ N)
    {C : ZFSet.{u} → Prop} (hC : Definable1 N C)
    (hsel : ∀ V K, V ∈ N → K ∈ N → K ⊆ ZFSet.prod natSeqs ZFSet.omega →
      (∀ t ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ ψ ∈ F, ∀ k ∈ ZFSet.omega.{u}, Gap V t k j →
        ZFSet.pair t k ∈ ψ) →
      (∀ t ∈ natSeqs.{u}, ∀ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), C E →
        ¬ Selects F K V t E) → K ∈ F)
    {Neg Pos : ZFSet.{u}} (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, (∀ t ∈ natSeqs.{u}, ∀ j, ZFSet.pair t j ∈ V ↔ Open F O e Neg t j) ∧
      (∀ s, (∃ j, ZFSet.pair s j ∈ W) → ∃ t ∈ natSeqs.{u}, ∃ i ∈ ZFSet.omega.{u}, s = snoc t i ∧
        ∃ E, C E ∧ ∀ j, ZFSet.pair s j ∈ W → ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair i k ∈ E ∧ Gap V t k j) ∧
      ∀ a : ZFSet.{u}, Meets V natSeqs a → Meets W natSeqs a →
        ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
          ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  obtain ⟨V, hV, hVs, hVo⟩ := exists_open_set (N := N) hF hO he hn
  obtain ⟨K, hK, hKm, K₀, hK₀N, hK₀s, hK₀m, W, hW, hWC, hWm⟩ := exists_gap_sets hF hC hV
  have hsn {t k : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) :=
    snoc_mem_finSeqs ht hk
  refine ⟨V, hV, W, hW, hVo, hWC, fun a haV haW ξ₁ hξ₁ m hm ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have hle {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ R) := ZFSet.pair_mem_prod.mp (hRO h)
  obtain ⟨s, hs, φ, hφ, hc₁⟩ := h.total ξ₁ (hle hξ₁).1
  have hVw {t j : ZFSet.{u}} (h : ZFSet.pair t j ∈ V) : j ∈ ZFSet.omega.{u} :=
    (ZFSet.pair_mem_prod.mp (hVs h)).2
  -- a number which is not open at `t` is open only at successors which some assignment excludes
  have hgap (t : ZFSet.{u}) (ht : t ∈ natSeqs.{u}) (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) :
      ∃ ψ ∈ F, ∀ k ∈ ZFSet.omega.{u}, Gap V t k j → ZFSet.pair t k ∈ ψ := by
    by_cases ho : ZFSet.pair t j ∈ V
    · exact ⟨φ, hφ, fun k _ hg ↦ (hg.2 ho).elim⟩
    rw [hVo t ht] at ho
    simp only [Open, not_and, not_forall, not_not] at ho
    obtain ⟨ξ, hξ, ψ, hψ, hc, hjξ⟩ := ho hj
    refine ⟨ψ, hψ, fun k hk hjk ↦ ?_⟩
    by_contra hψk
    obtain ⟨η, hη, hc'⟩ := h.surj _ (hsn ht hk) ψ hψ
    exact ((hVo _ (hsn ht hk) j).mp hjk.1).2 η hη ψ hψ hc' (hnm _ _ _ hjξ
      ((h.le_iff η hη ξ hξ _ (hsn ht hk) t ht ψ hψ ψ hψ hc' hc).mpr (.step ht hk hψk)))
  have hK₀ : K₀ ∈ F := hsel V K₀ hV hK₀N hK₀s hgap fun t ht E hE hCE hs ↦ by
    obtain ⟨k, -, -, hk⟩ := hs.1 ∅ ZFSet.omega_zero ∅ ZFSet.omega_zero
    exact ((hK₀m t k).mp (hs.2.1 ∅ ZFSet.omega_zero k (ZFSet.pair_mem_prod.mp
      (((mem_powersetIn (prod_mem omega_mem omega_mem)).mp hE).2 hk)).2 hk)).2 ⟨E, hE, hCE, hs.1,
        fun i hi k hk h ↦ ((hK₀m t k).mp (hs.2.1 i hi k hk h)).1, hs.2.2⟩
  -- numbers open at a sequence allowed by `φ` avoid `a` from `m` on
  have hA {t j : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hal : ALe t φ s φ)
      (hj : ZFSet.pair t j ∈ V) (hja : j ∈ a) (hmj : m ∈ j) : False := by
    obtain ⟨η, hη, hc⟩ := h.surj t ht φ hφ
    have hηξ := (h.le_iff η hη ξ₁ (hle hξ₁).1 t ht s hs φ hφ φ hφ hc hc₁).mpr hal
    exact ((hVo t ht j).mp hj).2 η hη φ hφ hc (hnm _ _ _ (hcon j hja hmj) hηξ)
  -- at sequences allowed by `φ` there is no selection
  have hG {t : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) (hal : ALe t φ s φ) : ¬ ∃ E ∈ powersetIn N
      (ZFSet.prod ZFSet.omega ZFSet.omega), C E ∧ Selects F K V t E := fun hex ↦ by
    obtain ⟨E, ⟨hEo, hEK, hEf, hEF⟩, hEW⟩ := hWm t ht hex
    obtain ⟨i, hi, hiφ⟩ := hEF φ hφ
    have hfin {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ n,
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E → Gap V t k j → k ∈ b :=
      uniform (P := fun j b ↦ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E → Gap V t k j → k ∈ b)
        (fun _ _ _ hbc h k hk hkE hg ↦ hbc (h k hk hkE hg)) hn fun j hj ↦ by
          obtain ⟨b, hb, h⟩ := not_often (hEf i hi j (isOrdinal_omega.isTransitive _ hn hj))
          exact ⟨b, hb, fun k hk hkE hg ↦ h k hk ⟨hkE, hg⟩⟩
    have hWo : Often fun j ↦ ZFSet.pair (snoc t i) j ∈ W := fun n hn ↦ by
      obtain ⟨b, hb, hbn⟩ := hfin (ZFSet.omega_succ hn)
      obtain ⟨k, hkw, hbk, hk⟩ := hEo i hi b hb
      obtain ⟨j', hj', hg'⟩ := ((hKm t k).mp (hEK i hi k hkw hk)).2.2
      obtain ⟨j, hj, hg, hl⟩ := exists_least hj' hg'
      refine ⟨j, hj, ?_, (hEW i hi j hj).mpr ⟨k, hkw, hk, hg, hl⟩⟩
      by_contra hnj
      refine ZFSet.mem_asymm hbk (hbn j ?_ k hkw hk hg)
      rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hj) with h | rfl | h
      exacts [(hnj h).elim, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h]
    obtain ⟨c, hc, hcφ⟩ := not_often hiφ
    obtain ⟨d, hd, hdc⟩ := uniform (P := fun k b ↦ ∀ j ∈ ZFSet.omega.{u}, Gap V t k j →
      (∀ i ∈ j, ¬ Gap V t k i) → j ⊆ b) (fun k b c hbc h j hj h1 h2 ↦
        (h j hj h1 h2).trans hbc) hc fun k hk ↦ by
      by_cases hg : ∃ j ∈ ZFSet.omega.{u}, Gap V t k j ∧ ∀ i ∈ j, ¬ Gap V t k i
      · obtain ⟨j, hj, h1, h2⟩ := hg
        exact ⟨j, hj, fun i hi h3 h4 ↦ omega_subset_of_not_mem hj hi fun h5 ↦ h4 j h5 h1⟩
      · exact ⟨∅, ZFSet.omega_zero, fun j hj h1 h2 ↦ (hg ⟨j, hj, h1, h2⟩).elim⟩
    obtain ⟨j, hj, hmj, hja, hjW⟩ := haW _ (hsn ht hi) hWo _ (union_mem_omega hm hd)
    obtain ⟨k, hkw, hk, h1, h2⟩ := (hEW i hi j hj).mp hjW
    by_cases hkφ : ZFSet.pair t k ∈ φ
    · exact ZFSet.mem_irrefl _ (hdc k (hcφ k hkw ⟨hk, hkφ⟩) j hj h1 h2 |>.trans
        (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) hmj)
    · refine hA (hsn ht hkw) ((ALe.step ht hkw hkφ).trans hal (hsn ht hkw) ht) h1.1 hja ?_
      exact mem_of_subset_of_mem hm hj (fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)) hmj
  have hψ := hFu φ hφ K₀ hK₀
  have hal' {t : ZFSet.{u}} (hal : ALe t (φ ∪ K₀) s (φ ∪ K₀)) : ALe t φ s φ :=
    ⟨hal.1, fun _ h ↦ h, fun u hu k hk h1 h2 h3 ↦
      hal.2.2 u hu k hk h1 h2 (ZFSet.mem_union.mpr (.inl h3))⟩
  have hD {t : ZFSet.{u}} (ht : t ∈ natSeqs.{u}) :
      ALe t (φ ∪ K₀) s (φ ∪ K₀) → ∀ j, ZFSet.pair t j ∈ V → ZFSet.pair s j ∈ V := by
    generalize hd : dom t = d
    induction d using ZFSet.inductionOn generalizing t with
    | h d ih =>
      intro hal j hj
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · rwa [(ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hal.1 hx)]
      · rcases (subset_snoc_iff hs hr hk).mp hal.1 with rfl | hsr
        · exact hj
        · have hal₂ : ALe r (φ ∪ K₀) s (φ ∪ K₀) := ⟨hsr, fun _ h ↦ h, fun u hu k' hk' h1 h2 ↦
            hal.2.2 u hu k' hk' h1 (h2.trans (subset_snoc r k))⟩
          refine ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl hal₂ j ?_
          by_contra hjr
          exact hal.2.2 r hr k hk hsr (fun _ h ↦ h) (ZFSet.mem_union.mpr (.inr ((hK₀m r k).mpr
            ⟨(hKm r k).mpr ⟨hr, hk, j, hVw hj, hj, hjr⟩, hG hr (hal' hal₂)⟩)))
  have hfs : ¬ Often fun j ↦ ZFSet.pair s j ∈ V := fun ho ↦ by
    obtain ⟨j, -, hmj, hja, hj⟩ := haV s hs ho m hm
    exact hA hs .refl hj hja hmj
  obtain ⟨c, hc, hcb⟩ := not_often hfs
  obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs _ hψ
  have hζ₁ : ZFSet.pair ζ ξ₁ ∈ R := (h.le_iff ζ hζ ξ₁ (hle hξ₁).1 s hs s hs _ hψ φ hφ hcζ hc₁).mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨η, hηζ, j, hj, hcj, hjη⟩ := hex ζ
    (h.trans hζ (hle hξ₁).1 (hle hξ₁).2 hζ₁ hξ₁) c hc
  have hη := (hle hηζ).1
  obtain ⟨t, ht, χ, hχ, hcη⟩ := h.total η hη
  have h1 := (h.le_iff η hη ζ hζ t ht s hs χ hχ _ hψ hcη hcζ).mp hηζ
  refine ZFSet.mem_asymm hcj (hcb j hj (hD ht ⟨h1.1, fun _ h ↦ h, h1.2.2⟩ j
    ((hVo t ht j).mpr ⟨hj, fun η' hη' χ' hχ' hc' hjn ↦ ?_⟩)))
  have hθ := hFu χ hχ χ' hχ'
  obtain ⟨ν, hν, hcν⟩ := h.surj t ht _ hθ
  exact hnp j ν (hnm _ _ _ hjn ((h.le_iff ν hν η' hη' t ht t ht _ hθ χ' hχ' hcν hc').mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))) (hpm _ _ _ hjη ((h.le_iff ν hν η hη t ht t
      ht _ hθ χ hχ hcν hcη).mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))))

/-- For a name of an infinite set there are countably many ground model sets such that any set
that meets the infinite ones in infinite sets also meets the named set in an infinite set. Here
`Neg` and `Pos` relate a number to the conditions that exclude it and that include it. -/
theorem exists_test_sets (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N) (hO : O ∈ N)
    (he : e ∈ N) {Neg Pos : ZFSet.{u}} (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Meets V natSeqs a → Meets W natSeqs a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  have hsel (V K : ZFSet.{u}) (_ : V ∈ N) (hK : K ∈ N) (hKs : K ⊆ ZFSet.prod natSeqs ZFSet.omega)
      (hgap : ∀ t ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ ψ ∈ small N B S, ∀ k ∈ ZFSet.omega.{u},
        Gap V t k j → ZFSet.pair t k ∈ ψ)
      (hno : ∀ t ∈ natSeqs.{u}, ∀ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), True →
        ¬ Selects (small N B S) K V t E) : K ∈ small N B S := by
    refine mem_small.mpr ⟨hK, hKs, fun t ht D hD hDw ho hDK ↦ ?_⟩
    by_contra hc
    have hs := selects_prod hD hDw ho hDK
      (fun φ hφ ↦ not_often_of_not_caught hD hDw hc hφ ht) (hgap t ht)
    exact hno t ht _ hs.1 trivial hs.2
  obtain ⟨V, hV, W, hW, -, -, h⟩ := exists_test_sets_of_selects (C := fun _ ↦ True) h
    (small_mem hB hS) (fun _ h _ h' ↦ union_small h h') hO he (by unfold Definable1; zfdef) hsel
    hn hnm hpm hnp hRO hex
  exact ⟨V, hV, W, hW, h⟩

end Avoid

end TopologyByExample.Forcing
