/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Order.Completion
public import Mathlib.Tactic.DeriveCountable
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar
public import Mathlib.SetTheory.Ordinal.FixedPoint

/-!
# `TopologyByExample.Spaces.SparseTwin013`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BennettLutzerMooreSpace
section _Consolidated_001

/-!
# The Bennett–Lutzer Čech-complete non-Scott-domain-representable Moore space

We formalize the space `Z` of H. Bennett and D. Lutzer (2008), constructed to refute K. Martin's
conjecture that a Moore space is Scott-domain representable if and only if it is Čech-complete.

## Construction

Let `Cantor := ℕ → Bool`. The carrier `Space` is the disjoint union of:
- `limit y` for `y : Cantor`, and
- `iso k d S` for `k : ℕ`, `d : Fin k → Bool`, and `S : Finset Cantor` with `S.Nonempty`.

Each `iso k d S` is isolated, and a basic clopen neighborhood of `limit y` is
`basicNbhd y m := {limit y} ∪ {iso k d S | m ≤ k ∧ (∀ i : Fin k, d i = y i.val) ∧ y ∈ S}`.

## Main results

- `t35Space`, `regularSpace`, `t1Space`: `Space` is zero-dimensional `T₁`, hence Tychonoff.
- `devCover_isDevelopment`: the covers `devCover m` form a development, so `Space` is a Moore
  space.
- `isGDelta_range_stoneCechUnit`: `Space` is a `G_δ` subset of `StoneCech Space` (Čech-complete).
- `not_cocompact_base`: `Space` admits no open neighborhood assignment `y ↦ (B_y, C_y)` with
  `y ∈ B_y ⊆ C_y ⊆ basicNbhd y 0` whose family `{C_y}` satisfies the finite intersection property
  compactness principle, which rules out Scott-domain representability.

## References

* H. Bennett, D. Lutzer, *Scott-representability of some spaces of Tall and Miškin*,
  Applied General Topology 9(2) (2008), 281–292, Lemma 2.3, Corollary 2.4, §3(d).
* H. Bennett, D. Lutzer, G. M. Reed, *Domain representability and the Choquet game in Moore
  and BCO-spaces*, Topology Appl. 155 (2008), 445–458.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BennettLutzerMooreSpace

/-- Points of the Cantor cube `2^ω`. -/
abbrev Cantor : Type := ℕ → Bool

/-- Carrier of the Bennett–Lutzer Moore space: limit points `limit y` (`y ∈ 2^ω`) together with
isolated points `iso k d S` indexed by a length `k : ℕ`, a finite binary prefix `d : Fin k → Bool`,
and a nonempty finite subset `S ⊆ 2^ω`. -/
inductive Space : Type
  | limit (y : Cantor) : Space
  | iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) : Space

/-- Basic clopen neighborhood of `limit y` at level `m`. -/
def basicNbhd (y : Cantor) (m : ℕ) : Set Space :=
  {z | z = Space.limit y ∨ ∃ k d S, z = Space.iso k d S ∧ m ≤ k ∧
    (∀ i : Fin k, d i = y i.val) ∧ y ∈ S}

theorem limit_mem_basicNbhd (y : Cantor) (m : ℕ) : Space.limit y ∈ basicNbhd y m :=
  Or.inl rfl

theorem basicNbhd_anti (y : Cantor) {m n : ℕ} (h : m ≤ n) :
    basicNbhd y n ⊆ basicNbhd y m := by
  rintro z (rfl | ⟨k, d, S, rfl, hk, hd, hS⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨k, d, S, rfl, h.trans hk, hd, hS⟩

/-- Topology on `Space`: a set `U` is open iff every `limit y ∈ U` has some `basicNbhd y m ⊆ U`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U := ∀ y : Cantor, Space.limit y ∈ U → ∃ m : ℕ, basicNbhd y m ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    obtain ⟨m₁, hm₁⟩ := hU y hy.1
    obtain ⟨m₂, hm₂⟩ := hV y hy.2
    exact ⟨max m₁ m₂, fun z hz =>
      ⟨hm₁ (basicNbhd_anti y (le_max_left m₁ m₂) hz),
       hm₂ (basicNbhd_anti y (le_max_right m₁ m₂) hz)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 y hy := by
    obtain ⟨U, hU, hyU⟩ := hy
    obtain ⟨m, hm⟩ := h𝒮 U hU y hyU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    IsOpen ({Space.iso k d S} : Set Space) := by
  intro y hy
  exact absurd hy (by simp only [mem_singleton_iff, reduceCtorEq, not_false_eq_true])

theorem isClosed_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    IsClosed ({Space.iso k d S} : Set Space) := by
  rw [← isOpen_compl_iff]
  intro y _
  refine ⟨k + 1, fun z hz hEq => ?_⟩
  rcases hz with rfl | ⟨k', d', S', rfl, hk', -, -⟩
  · exact Space.noConfusion hEq
  · cases hEq
    omega

theorem isClopen_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    IsClopen ({Space.iso k d S} : Set Space) :=
  ⟨isClosed_singleton_iso k d S, isOpen_singleton_iso k d S⟩

theorem isOpen_basicNbhd (y : Cantor) (m : ℕ) : IsOpen (basicNbhd y m) := by
  intro y' hy'
  rcases hy' with hEq | ⟨_, _, _, hEq, -, -, -⟩
  · cases hEq
    exact ⟨m, Subset.rfl⟩
  · exact Space.noConfusion hEq

theorem isClosed_basicNbhd (y : Cantor) (m : ℕ) : IsClosed (basicNbhd y m) := by
  rw [← isOpen_compl_iff]
  intro y' hy'
  have hne : y' ≠ y := fun h => hy' (h ▸ limit_mem_basicNbhd y m)
  have hex : ∃ j : ℕ, y' j ≠ y j := by
    by_contra h
    push Not at h
    exact hne (funext h)
  obtain ⟨j, hj⟩ := hex
  refine ⟨j + 1, fun z hz hzm => ?_⟩
  rcases hz with rfl | ⟨k, d, S, rfl, hk, hd', -⟩
  · rcases hzm with hEq | ⟨_, _, _, hEq, -, -, -⟩
    · cases hEq; exact hne rfl
    · exact Space.noConfusion hEq
  · rcases hzm with hEq | ⟨k', d', S', hEq, -, hd, -⟩
    · exact Space.noConfusion hEq
    · cases hEq
      have h1 := hd' ⟨j, by omega⟩
      have h2 := hd ⟨j, by omega⟩
      exact hj (h1.symm.trans h2)

theorem isClopen_basicNbhd (y : Cantor) (m : ℕ) : IsClopen (basicNbhd y m) :=
  ⟨isClosed_basicNbhd y m, isOpen_basicNbhd y m⟩

instance instT1Space : T1Space Space := ⟨by
  rintro (y | ⟨k, d, S⟩)
  · rw [← isOpen_compl_iff]
    intro y' hy'
    have hne : y' ≠ y := fun h => hy' (h ▸ rfl)
    refine ⟨0, fun z hz hEq => ?_⟩
    rcases hz with rfl | ⟨_, _, _, rfl, -, -, -⟩
    · exact hne (Space.limit.inj hEq)
    · exact Space.noConfusion hEq
  · exact isClosed_singleton_iso k d S⟩

private theorem continuous_if_clopen {A : Set Space} [DecidablePred (· ∈ A)] (hA : IsClopen A) :
    Continuous (fun z : Space => if z ∈ A then (0 : unitInterval) else 1) := by
  classical
  rw [continuous_def]
  intro U _
  have h1 : (fun z : Space => if z ∈ A then (0 : unitInterval) else 1) ⁻¹' U =
      (if (0 : unitInterval) ∈ U then A else ∅) ∪
      (if (1 : unitInterval) ∈ U then Aᶜ else ∅) := by
    ext z
    by_cases hz : z ∈ A <;> simp [hz]
  rw [h1]
  refine IsOpen.union ?_ ?_
  · split_ifs
    · exact hA.2
    · exact isOpen_empty
  · split_ifs
    · exact hA.1.isOpen_compl
    · exact isOpen_empty

instance instCompletelyRegularSpace : CompletelyRegularSpace Space := by
  refine ⟨fun x s hs hxs => ?_⟩
  cases x with
  | limit y =>
    obtain ⟨m, hm⟩ := hs.isOpen_compl y hxs
    classical
    refine ⟨fun z => if z ∈ basicNbhd y m then 0 else 1,
      continuous_if_clopen (isClopen_basicNbhd y m), ?_, ?_⟩
    · simp only [limit_mem_basicNbhd, ↓reduceIte]
    · intro z hz
      have hnot : z ∉ basicNbhd y m := fun h => hm h hz
      simp only [hnot, ↓reduceIte, Pi.one_apply]
  | iso k d S =>
    classical
    refine ⟨fun z => if z = Space.iso k d S then 0 else 1,
      continuous_if_clopen (isClopen_singleton_iso k d S), ?_, ?_⟩
    · simp only [↓reduceIte]
    · intro z hz
      have hne : z ≠ Space.iso k d S := fun h => hxs (h ▸ hz)
      simp only [hne, ↓reduceIte, Pi.one_apply]

instance instT35Space : T35Space Space := ⟨⟩

/-! ### Development (Moore space structure) -/

/-- The `m`-th cover in the development of `Space`. -/
def devCover (m : ℕ) : Set (Set Space) :=
  (range fun y : Cantor => basicNbhd y m) ∪
  (range fun p : Σ k : ℕ, (Fin k → Bool) × Finset Cantor => {Space.iso p.1 p.2.1 p.2.2})

theorem devCover_isOpen (m : ℕ) : ∀ U ∈ devCover m, IsOpen U := by
  rintro U (⟨y, rfl⟩ | ⟨⟨k, d, S⟩, rfl⟩)
  · exact isOpen_basicNbhd y m
  · exact isOpen_singleton_iso k d S

theorem devCover_sUnion (m : ℕ) : ⋃₀ devCover m = univ := by
  ext z
  simp only [mem_sUnion, mem_univ, iff_true]
  cases z with
  | limit y =>
    exact ⟨basicNbhd y m, Or.inl ⟨y, rfl⟩, limit_mem_basicNbhd y m⟩
  | iso k d S =>
    exact ⟨{Space.iso k d S}, Or.inr ⟨⟨k, d, S⟩, rfl⟩, rfl⟩

theorem devCover_star_subset (z : Space) (U : Set Space) (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ m : ℕ, (⋃ V ∈ {V ∈ devCover m | z ∈ V}, V) ⊆ U := by
  cases z with
  | limit y =>
    obtain ⟨m, hm⟩ := hU y hzU
    refine ⟨m, ?_⟩
    rintro w ⟨_, ⟨V, rfl⟩, _, ⟨⟨hVm, hyV⟩, rfl⟩, hwV⟩
    rcases hVm with ⟨y', rfl⟩ | ⟨⟨k, d, S⟩, rfl⟩
    · rcases hyV with hEq | ⟨_, _, _, hEq, -, -, -⟩
      · cases hEq
        exact hm hwV
      · exact Space.noConfusion hEq
    · exact Space.noConfusion hyV
  | iso k d S =>
    refine ⟨k + 1, ?_⟩
    rintro w ⟨_, ⟨V, rfl⟩, _, ⟨⟨hVm, hzV⟩, rfl⟩, hwV⟩
    rcases hVm with ⟨y', rfl⟩ | ⟨⟨k', d', S'⟩, rfl⟩
    · rcases hzV with hEq | ⟨k'', d'', S'', hEq, hk'', -, -⟩
      · exact Space.noConfusion hEq
      · cases hEq
        omega
    · rw [mem_singleton_iff] at hzV hwV
      rw [hwV, ← hzV]
      exact hzU

/-! ### Čech-completeness (`IsGδ (range stoneCechUnit)`) -/

/-- Continuous indicator map of a clopen subset `A ⊆ Space` into `Bool`. -/
def clopenIndicator (A : Set Space) : Space → Bool :=
  letI := Classical.decPred (· ∈ A)
  fun z => if z ∈ A then true else false

theorem continuous_clopenIndicator {A : Set Space} (hA : IsClopen A) :
    Continuous (clopenIndicator A) := by
  rw [continuous_discrete_rng]
  intro b
  cases b
  · convert hA.1.isOpen_compl using 1
    ext z
    simp only [mem_preimage, clopenIndicator, Bool.ite_false_right, Bool.and_true,
        mem_singleton_iff, decide_eq_false_iff_not, mem_compl_iff]
  · convert hA.2 using 1
    ext z
    simp only [mem_preimage, clopenIndicator, Bool.ite_false_right, Bool.and_true,
        mem_singleton_iff, decide_eq_true_eq]

/-- The clopen extension of a clopen subset `A ⊆ Space` to `StoneCech Space`. -/
def clopenExt (A : Set Space) (hA : IsClopen A) : Set (StoneCech Space) :=
  stoneCechExtend (continuous_clopenIndicator hA) ⁻¹' {true}

theorem isOpen_clopenExt {A : Set Space} (hA : IsClopen A) :
    IsOpen (clopenExt A hA) :=
  (continuous_stoneCechExtend (continuous_clopenIndicator hA)).isOpen_preimage {true} trivial

theorem isClosed_clopenExt {A : Set Space} (hA : IsClopen A) :
    IsClosed (clopenExt A hA) :=
  (isClosed_discrete (s := ({true} : Set Bool))).preimage
    (continuous_stoneCechExtend (continuous_clopenIndicator hA))

theorem stoneCechUnit_mem_clopenExt_iff {A : Set Space} (hA : IsClopen A) (z : Space) :
    stoneCechUnit z ∈ clopenExt A hA ↔ z ∈ A := by
  simp only [clopenExt, mem_preimage, mem_singleton_iff]
  have h := congrFun (stoneCechExtend_extends (continuous_clopenIndicator hA)) z
  simp only [Function.comp_apply] at h
  rw [h]
  classical
  simp only [clopenIndicator, Bool.ite_false_right, Bool.and_true, decide_eq_true_eq]

theorem clopenExt_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    clopenExt {Space.iso k d S} (isClopen_singleton_iso k d S) =
      {stoneCechUnit (Space.iso k d S)} := by
  apply Subset.antisymm
  · intro p hp
    by_contra hne
    have hopen : IsOpen (clopenExt {Space.iso k d S} (isClopen_singleton_iso k d S) \
        {stoneCechUnit (Space.iso k d S)}) :=
      (isOpen_clopenExt _).sdiff isClosed_singleton
    obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open hopen ⟨p, hp, hne⟩
    have hz' : z = Space.iso k d S :=
      (stoneCechUnit_mem_clopenExt_iff (isClopen_singleton_iso k d S) z).1 hz.1
    exact hz.2 (congrArg stoneCechUnit hz')
  · rintro _ rfl
    exact (stoneCechUnit_mem_clopenExt_iff (isClopen_singleton_iso k d S) _).2 rfl

/-- `Space` is a `G_δ` subset of its Stone–Čech compactification. -/
theorem isGDelta_range_stoneCechUnit :
    IsGδ (range (stoneCechUnit : Space → StoneCech Space)) := by
  let U : ℕ → Set (StoneCech Space) := fun m =>
    (⋃ y : Cantor, clopenExt (basicNbhd y m) (isClopen_basicNbhd y m)) ∪
    (⋃ p : Σ k : ℕ, (Fin k → Bool) × Finset Cantor,
      clopenExt {Space.iso p.1 p.2.1 p.2.2} (isClopen_singleton_iso p.1 p.2.1 p.2.2))
  have hUopen : ∀ m, IsOpen (U m) := fun m =>
    (isOpen_iUnion fun y => isOpen_clopenExt _).union
      (isOpen_iUnion fun p => isOpen_clopenExt _)
  have heq : range (stoneCechUnit : Space → StoneCech Space) = ⋂ m : ℕ, U m := by
    apply Subset.antisymm
    · rintro _ ⟨z, rfl⟩
      rw [mem_iInter]
      intro m
      cases z with
      | limit y =>
        exact Or.inl (mem_iUnion.2 ⟨y,
          (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd y m) _).2 (limit_mem_basicNbhd y m)⟩)
      | iso k d S =>
        exact Or.inr (mem_iUnion.2 ⟨⟨k, d, S⟩,
          (stoneCechUnit_mem_clopenExt_iff (isClopen_singleton_iso k d S) _).2 rfl⟩)
    · intro p hp
      rw [mem_iInter] at hp
      by_cases hiso : ∃ m : ℕ, ∃ q : Σ k : ℕ, (Fin k → Bool) × Finset Cantor,
          p ∈ clopenExt {Space.iso q.1 q.2.1 q.2.2} (isClopen_singleton_iso q.1 q.2.1 q.2.2)
      · obtain ⟨_, ⟨k, d, S⟩, hpq⟩ := hiso
        rw [clopenExt_singleton_iso] at hpq
        exact ⟨Space.iso k d S, hpq.symm⟩
      · have hlim : ∀ m : ℕ, ∃ y : Cantor,
            p ∈ clopenExt (basicNbhd y m) (isClopen_basicNbhd y m) := by
          intro m
          rcases hp m with h1 | h2
          · exact mem_iUnion.1 h1
          · obtain ⟨q, hq⟩ := mem_iUnion.1 h2
            exact absurd ⟨m, q, hq⟩ hiso
        choose y hy using hlim
        have hy_const : ∀ m : ℕ, y m = y 0 := by
          intro m
          by_contra hne
          have hex : ∃ j : ℕ, y m j ≠ y 0 j := by
            by_contra h
            push Not at h
            exact hne (funext h)
          obtain ⟨j, hj⟩ := hex
          let M := max m (j + 1)
          have hopen : IsOpen (clopenExt (basicNbhd (y m) m) (isClopen_basicNbhd (y m) m) ∩
              clopenExt (basicNbhd (y 0) 0) (isClopen_basicNbhd (y 0) 0) ∩
              clopenExt (basicNbhd (y M) M) (isClopen_basicNbhd (y M) M)) :=
            ((isOpen_clopenExt _).inter (isOpen_clopenExt _)).inter (isOpen_clopenExt _)
          obtain ⟨z, ⟨hz1, hz2⟩, hz3⟩ := denseRange_stoneCechUnit.exists_mem_open hopen
            ⟨p, ⟨hy m, hy 0⟩, hy M⟩
          have hzm : z ∈ basicNbhd (y m) m :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y m) m) z).1 hz1
          have hz0 : z ∈ basicNbhd (y 0) 0 :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y 0) 0) z).1 hz2
          have hzM : z ∈ basicNbhd (y M) M :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y M) M) z).1 hz3
          cases z with
          | limit w =>
            rcases hzm with h1 | ⟨_, _, _, h1, -, -, -⟩
            · rcases hz0 with h2 | ⟨_, _, _, h2, -, -, -⟩
              · exact hne ((Space.limit.inj h1).symm.trans (Space.limit.inj h2))
              · exact Space.noConfusion h2
            · exact Space.noConfusion h1
          | iso k d S =>
            rcases hzm with h1 | ⟨_, _, _, h1, -, hdm, -⟩
            · exact Space.noConfusion h1
            · cases h1
              rcases hz0 with h2 | ⟨_, _, _, h2, -, hd0, -⟩
              · exact Space.noConfusion h2
              · cases h2
                rcases hzM with h3 | ⟨_, _, _, h3, hkM, -, -⟩
                · exact Space.noConfusion h3
                · cases h3
                  have hjk : j < k := lt_of_lt_of_le (Nat.lt_succ_self j)
                    ((le_max_right m (j + 1)).trans hkM)
                  exact hj ((hdm ⟨j, hjk⟩).symm.trans (hd0 ⟨j, hjk⟩))
        have hpeq : p = stoneCechUnit (Space.limit (y 0)) := by
          by_contra hne
          obtain ⟨V, W, hVo, hWo, hpV, hyW, hdisj⟩ := t2_separation hne
          have hpre : IsOpen (stoneCechUnit ⁻¹' W) := hWo.preimage continuous_stoneCechUnit
          obtain ⟨m, hm⟩ := hpre (y 0) hyW
          have hp_cl : p ∈ clopenExt (basicNbhd (y 0) m) (isClopen_basicNbhd (y 0) m) := by
            have hcongr : ∀ a b : Cantor, a = b →
                clopenExt (basicNbhd a m) (isClopen_basicNbhd a m) =
                clopenExt (basicNbhd b m) (isClopen_basicNbhd b m) := by
              rintro a _ rfl; rfl
            rw [← hcongr (y m) (y 0) (hy_const m)]
            exact hy m
          obtain ⟨z, hzV, hzB⟩ := denseRange_stoneCechUnit.exists_mem_open
            (hVo.inter (isOpen_clopenExt _)) ⟨p, hpV, hp_cl⟩
          have hzB' : z ∈ basicNbhd (y 0) m :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y 0) m) z).1 hzB
          exact Set.disjoint_left.1 hdisj hzV (hm hzB')
        exact ⟨Space.limit (y 0), hpeq.symm⟩
  rw [heq]
  exact IsGδ.iInter_of_isOpen hUopen

/-! ### Non-cocompactness obstruction against Scott-domain representability -/

/-- `Space` fails the finite-intersection-property compactness principle for any choice of sets
`B y ⊆ C y ⊆ basicNbhd y 0` with `B y` open containing `limit y`. -/
theorem not_fip_intersection_basicNbhd
    (B C : Cantor → Set Space)
    (hBo : ∀ y, IsOpen (B y))
    (hyB : ∀ y, Space.limit y ∈ B y)
    (hBC : ∀ y, B y ⊆ C y)
    (hCN : ∀ y, C y ⊆ basicNbhd y 0) :
    ∃ I : Set Cantor,
      (∀ F : Finset Cantor, F.Nonempty → (↑F : Set Cantor) ⊆ I →
        (⋂ y ∈ F, C y).Nonempty) ∧
      (⋂ y ∈ I, C y) = ∅ := by
  have hpick : ∀ y : Cantor, ∃ m : ℕ, basicNbhd y m ⊆ B y := fun y => hBo y y (hyB y)
  choose m hm using hpick
  -- Pigeonhole on `(m y, y |_{Fin (m y)})` over the uncountable set `Cantor`.
  let key : Cantor → Σ k : ℕ, Fin k → Bool := fun y => ⟨m y, fun i => y i.val⟩
  have hkey_count : Countable (Σ k : ℕ, Fin k → Bool) := inferInstance
  have hcantor_uncount : ¬ (univ : Set Cantor).Countable := by
    intro h
    have : Countable Cantor := (countable_univ_iff).1 h
    obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
    obtain ⟨n, hn⟩ := hf fun k => !(f k k)
    have := congrFun hn n
    cases h' : f n n <;> simp [h'] at this
  have hinf : ∃ p : Σ k : ℕ, Fin k → Bool, (key ⁻¹' {p}).Infinite := by
    by_contra h
    push Not at h
    have huniv : (univ : Set Cantor) = ⋃ p : Σ k : ℕ, Fin k → Bool, key ⁻¹' {p} := by
      ext y
      simp only [mem_univ, mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
    rw [huniv] at hcantor_uncount
    exact hcantor_uncount (countable_iUnion fun p => (h p).countable)
  obtain ⟨⟨k, d⟩, hIinf⟩ := hinf
  refine ⟨key ⁻¹' {⟨k, d⟩}, ?_, ?_⟩
  · intro F hFne hFI
    refine ⟨Space.iso k d F, ?_⟩
    rw [mem_iInter₂]
    intro y hyF
    have hyI : key y = ⟨k, d⟩ := hFI hyF
    have hmy : m y = k := congrArg Sigma.fst hyI
    have hdy : ∀ i : Fin k, d i = y i.val := by
      intro i
      have h2 : (fun j : Fin (m y) => y j.val) ≍ d := (Sigma.mk.inj_iff.1 hyI).2
      have h3 : (fun j : Fin k => y j.val) = d := eq_of_heq (by subst hmy; exact h2)
      exact (congrFun h3 i).symm
    apply hBC y
    apply hm y
    rw [hmy]
    exact Or.inr ⟨k, d, F, rfl, le_rfl, hdy, hyF⟩
  · rw [eq_empty_iff_forall_notMem]
    intro z hz
    rw [mem_iInter₂] at hz
    cases z with
    | limit w =>
      obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hIinf.nontrivial
      have h1 := hCN y₁ (hz y₁ hy₁)
      have h2 := hCN y₂ (hz y₂ hy₂)
      rcases h1 with h1 | ⟨_, _, _, h1, -, -, -⟩
      · rcases h2 with h2 | ⟨_, _, _, h2, -, -, -⟩
        · cases h1; cases h2; exact hne rfl
        · exact Space.noConfusion h2
      · exact Space.noConfusion h1
    | iso k' d' S =>
      have hsub : key ⁻¹' {⟨k, d⟩} ⊆ (S : Set Cantor) := by
        intro y hy
        rcases hCN y (hz y hy) with h1 | ⟨_, _, _, h1, -, -, hyS⟩
        · exact Space.noConfusion h1
        · cases h1
          exact hyS
      exact hIinf (S.finite_toSet.subset hsub)

end TopologyByExample.BennettLutzerMooreSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BranchCard
section _Consolidated_002

/-!
# Distinct uncountable labels for the vertices of a tree

At a fixed point of the ordinal omega function, the corresponding initial ordinal
has cardinality equal to its own aleph. Thus we can label finite lists of elements
of this ordinal by distinct uncountable cardinals bounded by its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Ordinal Order

noncomputable section

namespace TopologyByExample.Spaces.BranchCard

private def θ : Ordinal.{0} := nfp Ordinal.omega (succ (2 ^ 𝔠 : Cardinal.{0}).ord)

/-- The set of possible entries of a vertex. -/
def I : Type := θ.ToType

private theorem size : #I = aleph θ := by
  rw [I, mk_toType, ← card_omega]
  exact congrArg Ordinal.card (nfp_fp isNormal_omega _).symm

/-- The alphabet can be taken larger than the power set of the continuum. -/
theorem huge : 2 ^ 𝔠 < #I := by
  rw [size]
  exact (le_aleph_ord _).trans_lt (aleph_lt_aleph.mpr
    ((lt_succ _).trans_le (le_nfp Ordinal.omega _)))

instance : Infinite I := Cardinal.infinite_iff.mpr (size.symm ▸ aleph0_le_aleph θ)

private def code : List I ≃ I := Classical.choice (Cardinal.eq.mp (mk_list_eq_mk I))

private def index (x : List I) : Ordinal.{0} :=
  typein (α := θ.ToType) (· < ·) (code x)

/-- Give each vertex the successor aleph at its index. -/
def k (x : List I) : Cardinal.{0} := aleph (succ (index x))

theorem large (x : List I) : ℵ₀ < k x :=
  aleph0_lt_aleph.mpr (bot_le.trans_lt (lt_succ _))

theorem bound (x : List I) : k x ≤ #I := by
  rw [size]
  exact aleph_le_aleph.mpr (succ_le_of_lt (typein_lt_self (o := θ) (code x)))

theorem inj : Function.Injective k := by
  intro x y h
  exact code.injective (typein_injective (α := θ.ToType) (· < ·)
    (succ_injective (aleph.injective h)))

/-- Each label is the successor of an infinite cardinal. -/
theorem successor (x : List I) : ∃ c : Cardinal.{0}, ℵ₀ ≤ c ∧ k x = succ c := by
  refine ⟨aleph (index x), aleph0_le_aleph _, ?_⟩
  rw [k, succ_aleph, succ_eq_add_one]

end TopologyByExample.Spaces.BranchCard

end
end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CompleteErdos
section _Consolidated_003

/-!
# The reciprocal-coordinate model of complete Erdős space

We take the closed subspace of real ℓ² whose coordinates are zero or reciprocals of
positive integers. `ErdosClosure` identifies it with the closure of the strictly
positive reciprocal-coordinate subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open scoped ENNReal

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CompleteErdos

/-- The allowed coordinates, including their limit zero. -/
def coordinates : Set ℝ := insert 0 (range fun n : ℕ ↦ 1 / ((n : ℝ) + 1))

/-- The coordinate alphabet is compact. -/
theorem isCompact_coordinates : IsCompact coordinates :=
  tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range

/-- The coordinate alphabet is countable. -/
theorem countable_coordinates : coordinates.Countable :=
  (countable_range _).insert _

/-- The ambient real Hilbert sequence space. -/
abbrev Ambient : Type := lp (fun _ : ℕ ↦ ℝ) (2 : ℝ≥0∞)

/-- The reciprocal-coordinate subset of the Hilbert sequence space. -/
def carrier : Set Ambient := {x | ∀ n, x n ∈ coordinates}

set_option backward.isDefEq.respectTransparency false in
/-- Coordinate restrictions define a closed subset in the norm topology. -/
theorem isClosed_carrier : IsClosed carrier := by
  simpa only [carrier, ofPred_forall, preimage, Function.comp_def] using
    isClosed_iInter fun n ↦ isCompact_coordinates.isClosed.preimage
      ((continuous_apply n).comp
      (lp.uniformContinuous_coe (E := fun _ : ℕ ↦ ℝ) (p := 2)).continuous)

end CompleteErdos

/-- The reciprocal-coordinate model of complete Erdős space. -/
def CompleteErdos := CompleteErdos.carrier

namespace CompleteErdos

noncomputable instance : MetricSpace CompleteErdos :=
  inferInstanceAs (MetricSpace carrier)

instance : CompleteSpace CompleteErdos :=
  isClosed_carrier.completeSpace_coe

/-- Zero belongs to the reciprocal-coordinate model. -/
def origin : CompleteErdos := ⟨0, fun _ ↦ Or.inl rfl⟩

instance : Nonempty CompleteErdos := ⟨origin⟩

/-- Evaluation on complete Erdős space is continuous for every coordinate. -/
theorem continuous_coordinate (n : ℕ) :
    Continuous (fun x : CompleteErdos ↦ (x.val : Ambient) n) :=
  ((continuous_apply n).comp
      (lp.uniformContinuous_coe (E := fun _ : ℕ ↦ ℝ) (p := 2)).continuous).comp
    continuous_subtypeVal

/-- Distinct points can be separated by their coordinates. -/
instance : TotallyDisconnectedSpace CompleteErdos := by
  rw [totallyDisconnectedSpace_iff]
  intro s _ hs x hx y hy
  apply Subtype.ext
  apply lp.ext
  funext n
  exact countable_coordinates.isTotallyDisconnected _
    (by rintro _ ⟨z, _, rfl⟩; exact z.property n)
    (hs.image _ (continuous_coordinate n).continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

/-- Points supported in the first `n` coordinates. -/
def finiteStage (n : ℕ) : Set CompleteErdos := {x | ∀ i, n ≤ i → x.val i = 0}

/-- Each finite-coordinate stage is countable. -/
theorem countable_finiteStage (n : ℕ) : (finiteStage n).Countable := by
  have : Countable coordinates := countable_coordinates.to_subtype
  let f : finiteStage n → (Fin n → coordinates) :=
    fun x i ↦ ⟨x.val.val i, x.val.property i⟩
  have hf : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    apply lp.ext
    funext i
    by_cases hi : i < n
    · exact congrArg Subtype.val (congrFun h ⟨i, hi⟩)
    · exact (x.property i (Nat.le_of_not_gt hi)).trans
        (y.property i (Nat.le_of_not_gt hi)).symm
  have : Countable (finiteStage n) := hf.countable
  exact to_countable _

/-- The truncation of a point to its first `n` coordinates. -/
def truncate (x : CompleteErdos) (n : ℕ) : CompleteErdos :=
  ⟨∑ i ∈ Finset.range n, lp.single 2 i (x.val i), by
    intro j
    simp only [lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply,
      Finset.sum_pi_single, Finset.mem_range]
    split_ifs
    · exact x.property j
    · exact Or.inl rfl⟩

/-- Truncations have the prescribed finite support. -/
theorem truncate_mem_finiteStage (x : CompleteErdos) (n : ℕ) :
    truncate x n ∈ finiteStage n := by
  intro i hi
  change (∑ j ∈ Finset.range n, lp.single 2 j (x.val j) : Ambient) i = 0
  simp only [lp.coeFn_sum, lp.coeFn_single, Finset.sum_apply, Finset.sum_pi_single,
    Finset.mem_range, Nat.not_lt.mpr hi, ite_false]

/-- Finite truncations converge in the norm topology. -/
theorem tendsto_truncate (x : CompleteErdos) :
    Tendsto (truncate x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  exact (lp.hasSum_single (by norm_num : (2 : ℝ≥0∞) ≠ ⊤) x.val).tendsto_sum_nat

/-- The union of the finite-coordinate stages is dense. -/
theorem dense_finiteStages : Dense (⋃ n, finiteStage n) := by
  intro x
  exact mem_closure_of_tendsto (tendsto_truncate x) (.of_forall fun n ↦
    mem_iUnion.mpr ⟨n, truncate_mem_finiteStage x n⟩)

instance : SeparableSpace CompleteErdos :=
  ⟨⟨_, countable_iUnion countable_finiteStage, dense_finiteStages⟩⟩

end CompleteErdos

end TopologyByExample

end
end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CompleteQBranchingTree.Basic
section _Consolidated_004

/-!
# A complete tree with countably many branches at a dense set of points

An edge is indexed by the reversed list of the choices leading to it. A child
edge starts at the rational position in its label, and the natural number
distinguishes children with the same starting point. Edges at depth (n) have
length (2^{-n}). Each edge has its own coordinate in the space of bounded
real sequences with the supremum norm. We take the closure of all these segments.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.BranchingTree

/-- The attachment position and sibling index of an outgoing edge. -/
abbrev Label := ({r : ℚ // 0 < r ∧ r < 1} × ℕ)

/-- A finite address, with its most recent branch choice first. -/
abbrev Word := List Label

/-- The ambient space of bounded edge coordinates. -/
abbrev E := lp (fun _ : Word ↦ ℝ) ⊤

/-- Attachment coordinate along the parent in units of the parent's length. -/
def attach (k : Label) : ℝ := k.1.val

theorem attach_pos (k : Label) : 0 < attach k := by unfold attach; exact_mod_cast k.1.property.1

theorem attach_lt_one (k : Label) : attach k < 1 := by unfold attach; exact_mod_cast k.1.property.2

/-- Maximum length of an edge at this address. -/
def scale (w : Word) : ℝ := (1 / 2 : ℝ) ^ w.length

theorem scale_pos (w : Word) : 0 < scale w := by unfold scale; positivity

theorem scale_le_one (w : Word) : scale w ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

theorem scale_anti {u v : Word} (h : u.length ≤ v.length) : scale v ≤ scale u :=
  pow_le_pow_of_le_one (by norm_num) (by norm_num) h

/-- Edge coordinate axis in the ambient supremum norm. -/
def axis (w : Word) (s : ℝ) : E := lp.single ⊤ w s

@[simp] theorem axis_self (w : Word) (s : ℝ) : axis w s w = s := lp.single_apply_self ..

theorem axis_other (w : Word) (s : ℝ) {j : Word} (h : j ≠ w) : axis w s j = 0 :=
  lp.single_apply_ne (E := fun _ : Word ↦ ℝ) ⊤ w s h

/-- Initial point of an edge. -/
def base : Word → E
  | [] => 0
  | k :: w => base w + axis w (scale w * attach k)

/-- The normalized affine parametrization of an edge. -/
def edge (w : Word) (s : ℝ) : E := base w + axis w (scale w * s)

@[simp] theorem edge_zero (w : Word) : edge w 0 = base w := by simp [edge, axis]

@[simp] theorem base_cons (k : Label) (w : Word) : base (k :: w) = edge w (attach k) := rfl

theorem base_coord_zero {j w : Word} (h : w.length ≤ j.length) : base w j = 0 := by
  induction w with
  | nil => rfl
  | cons k w ih =>
    change base w j + axis w (scale w * attach k) j = 0
    have hj : j ≠ w := fun he ↦ by subst j; simp only [List.length_cons, add_le_iff_nonpos_right,
        nonpos_iff_eq_zero, one_ne_zero] at h
    rw [ih (by simpa only using (Nat.le_of_succ_le h)), axis_other _ _ hj, add_zero]

@[simp] theorem edge_self (w : Word) (s : ℝ) : edge w s w = scale w * s := by
  change base w w + axis w _ w = _
  rw [base_coord_zero le_rfl, axis_self, zero_add]

theorem edge_other (w : Word) (s : ℝ) {j : Word} (hj : j ≠ w) : edge w s j = base w j := by
  change base w j + axis w _ j = _; rw [axis_other _ _ hj, add_zero]

theorem edge_coord_zero {j w : Word} (s : ℝ) (h : w.length ≤ j.length) (hj : j ≠ w) :
    edge w s j = 0 := (edge_other _ _ hj).trans (base_coord_zero h)

theorem coordinate_continuous (j : Word) : Continuous (fun x : E ↦ x j) :=
  (lp.evalCLM ℝ (fun _ : Word ↦ ℝ) ⊤ j).continuous

theorem continuous_edge (w : Word) : Continuous (edge w) :=
  continuous_const.add ((lp.isometry_single (E := fun _ : Word ↦ ℝ) (p := ⊤) w).continuous.comp
    (continuous_const.mul continuous_id))

theorem edge_dist (w : Word) (s t : ℝ) : dist (edge w s) (edge w t) = scale w * |s - t| := by
  rw [edge, edge, dist_add_left, show dist (axis w (scale w * s)) (axis w (scale w * t)) =
    dist (scale w * s) (scale w * t) from (lp.isometry_single (p := ⊤) w).dist_eq _ _]
  rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos (scale_pos _)]

theorem edge_coord_bounds (w j : Word) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    edge w t j ∈ Icc (0 : ℝ) (scale j) := by
  by_cases hj : j = w
  · subst j; rw [edge_self]; exact ⟨mul_nonneg (scale_pos _).le ht.1,
      mul_le_of_le_one_right (scale_pos _).le ht.2⟩
  · induction w generalizing t with
    | nil => rw [edge_other _ _ hj]; exact ⟨le_rfl, (scale_pos _).le⟩
    | cons k w ih =>
      rw [edge_other _ _ hj, base_cons]
      by_cases he : j = w
      · subst j; rw [edge_self]; exact ⟨mul_nonneg (scale_pos _).le (attach_pos _).le,
          mul_le_of_le_one_right (scale_pos _).le (attach_lt_one _).le⟩
      · exact ih ⟨(attach_pos _).le, (attach_lt_one _).le⟩ he

/-- Whenever an edge coordinate is nonzero, it determines every coordinate up
to that depth. -/
theorem edge_low_match (v w j : Word) (t : ℝ) (hw : edge v t w ≠ 0)
    (hj : j.length ≤ w.length) :
    edge v t j = edge w (edge v t w / scale w) j := by
  induction v generalizing t with
  | nil =>
    by_cases he : w = []
    · subst w; rw [edge_self, mul_div_cancel_left₀ _ (scale_pos _).ne']
    · exact (hw (edge_coord_zero _ (Nat.zero_le _) he)).elim
  | cons k u ih =>
    by_cases he : w = k :: u
    · subst w; rw [edge_self, mul_div_cancel_left₀ _ (scale_pos _).ne']
    have hlen : w.length < (k :: u).length :=
      lt_of_not_ge fun h ↦ hw (edge_coord_zero _ h he)
    have hjne : j ≠ k :: u := fun hh ↦ by subst j; omega
    rw [edge_other _ _ he, base_cons] at hw
    rw [edge_other _ _ hjne, edge_other _ _ he, base_cons]
    exact ih (attach k) hw

/-- Points on the finite edges. -/
def skeleton : Set E := ⋃ w : Word, range (fun t : unitInterval ↦ edge w t)

/-- The completed tree. -/
abbrev Space := ↥(closure skeleton)

instance : CompleteSpace Space := isClosed_closure.isComplete.completeSpace_coe

theorem skeleton_separable : IsSeparable skeleton :=
  IsSeparable.iUnion fun w ↦ isSeparable_range ((continuous_edge w).comp continuous_subtypeVal)

instance : SeparableSpace Space := skeleton_separable.closure.separableSpace

/-- A point on a finite edge, as a point of the completed tree. -/
def point (w : Word) (t : unitInterval) : Space :=
  ⟨edge w t, subset_closure (mem_iUnion.2 ⟨w, mem_range_self t⟩)⟩

theorem continuous_point (w : Word) : Continuous (point w) :=
  ((continuous_edge w).comp continuous_subtypeVal).subtype_mk _

theorem bounds (x : Space) (j : Word) : x.val j ∈ Icc (0 : ℝ) (scale j) := by
  refine closure_minimal ?_ (isClosed_Icc.preimage (coordinate_continuous j)) x.property
  rintro z hz
  obtain ⟨w, t, rfl⟩ := mem_iUnion.1 hz
  exact edge_coord_bounds w j t.property

theorem low_match (x : Space) {w j : Word} (hw : x.val w ≠ 0) (hj : j.length ≤ w.length) :
    x.val j = edge w (x.val w / scale w) j := by
  let K : Set E := {y | y w = 0} ∪ {y | y j = edge w (y w / scale w) j}
  have hC : IsClosed K := (isClosed_eq (coordinate_continuous w) continuous_const).union
    (isClosed_eq (coordinate_continuous j) ((coordinate_continuous j).comp
      ((continuous_edge w).comp ((coordinate_continuous w).div_const _))))
  apply (show x.val ∈ K from closure_minimal ?_ hC x.property).resolve_left hw
  rintro z hz
  obtain ⟨v, t, rfl⟩ := mem_iUnion.1 hz
  exact (eq_or_ne (edge v t w) 0).imp_right fun h ↦ edge_low_match v w j _ h hj

/-- A positive child coordinate pins the parent at its attachment point. -/
theorem parent_eq (x : Space) {k : Label} {w : Word} (h : x.val (k :: w) ≠ 0) :
    x.val w = scale w * attach k := by
  have he := low_match (j := w) x h (by simp)
  rwa [edge_other _ _ (by simp), base_cons, edge_self] at he

end TopologyByExample.OpenProblems.Solutions.BranchingTree

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.CountableScottLattice.Poset
section _Consolidated_005

/-!
# The countable poset underlying TBE-OP-0626

This file builds the countable poset `Pt` underlying a countable complete lattice with a
non-sober Scott topology, a variant of the construction of Miao, Xi, Li and Zhao.

The poset is a disjoint union of *rows*. Each row `r` consists of a top `top r`, a chain
`cnode r 0 < cnode r 1 < ⋯` and a tree `tnode r a l` indexed by nonempty finite words (stored
reversed, as `a :: l`, so that the prefix order on words is the suffix order on lists); the chain
and every branch of the tree have supremum `top r`. Besides the rows there are comparisons
between a node and the top of another row: for every ordered pair of rows `(n, m)` and every
reversed word `a :: l` there is a row `gad n m a l` whose top lies above
* the tree nodes of row `n` given by the suffixes of `a :: l`, and
* the chain nodes `cnode (par n m l) j` with `j ≤ a`, where `par n m [] = m` and
  `par n m (b :: l) = gad n m b l`.

## Main definitions

* `Row`, `Pt`: the rows and the points.
* `InF z r`: the point `z` is a node of another row lying below `top r`.
* the partial order on `Pt`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

/-- The rows of the poset: a base row, and a gadget row `gad n m a l` for every ordered pair of
rows and every reversed nonempty word `a :: l`. -/
inductive Row : Type
  | base : Row
  | gad : Row → Row → ℕ → List ℕ → Row
  deriving DecidableEq, Countable

/-- The points of the poset: the top of a row, a chain node, or a tree node (indexed by a
reversed nonempty word `a :: l`). -/
inductive Pt : Type
  | top : Row → Pt
  | cnode : Row → ℕ → Pt
  | tnode : Row → ℕ → List ℕ → Pt
  deriving DecidableEq, Countable

namespace Row

/-- The row whose chain feeds the gadget row `gad n m a l`: `m` if `l = []`, otherwise the
gadget row of the reversed word `l`. -/
def par (n m : Row) : List ℕ → Row
  | [] => m
  | b :: l => gad n m b l

@[simp] lemma par_nil (n m : Row) : par n m [] = m := rfl

@[simp] lemma par_cons (n m : Row) (b : ℕ) (l : List ℕ) : par n m (b :: l) = gad n m b l := rfl

end Row

open Row

namespace Pt

/-- The row of a point. -/
def rowOf : Pt → Row
  | top r => r
  | cnode r _ => r
  | tnode r _ _ => r

/-- `InF z r`: the point `z` is a node of another row lying below `top r` through the gadget
comparisons. -/
def InF : Pt → Row → Prop
  | tnode q b l', gad n _ a l => q = n ∧ (b :: l') <:+ (a :: l)
  | cnode q j, gad n m a l => q = par n m l ∧ j ≤ a
  | _, _ => False

/-- The order relation on points. -/
def le : Pt → Pt → Prop
  | top r, y => y = top r
  | cnode q k, cnode q' k' => q = q' ∧ k ≤ k'
  | tnode q a l, tnode q' a' l' => q = q' ∧ (a :: l) <:+ (a' :: l')
  | cnode q k, top r => q = r ∨ InF (cnode q k) r
  | tnode q a l, top r => q = r ∨ InF (tnode q a l) r
  | _, _ => False

lemma le_refl' : ∀ x : Pt, le x x
  | top _ => rfl
  | cnode _ _ => ⟨rfl, le_rfl⟩
  | tnode _ _ _ => ⟨rfl, List.suffix_refl _⟩

lemma InF_mono_c {q : Row} {k k' : ℕ} {r : Row} (hk : k ≤ k') (h : InF (cnode q k') r) :
    InF (cnode q k) r := by
  cases r with
  | base => exact h.elim
  | gad n m a l => exact ⟨h.1, hk.trans h.2⟩

lemma InF_mono_t {q : Row} {a a' : ℕ} {l l' : List ℕ} {r : Row}
    (hs : (a :: l) <:+ (a' :: l')) (h : InF (tnode q a' l') r) : InF (tnode q a l) r := by
  cases r with
  | base => exact h.elim
  | gad n m b l₀ => exact ⟨h.1, hs.trans h.2⟩

lemma le_trans' : ∀ x y z : Pt, le x y → le y z → le x z
  | top _, _, _, h₁, h₂ => by cases h₁; exact h₂
  | cnode _ _, cnode _ _, cnode _ _, ⟨h₁, h₁'⟩, ⟨h₂, h₂'⟩ => ⟨h₁.trans h₂, h₁'.trans h₂'⟩
  | cnode _ _, cnode _ _, top _, ⟨h₁, h₁'⟩, h₂ => by
      subst h₁
      rcases h₂ with h₂ | h₂
      · exact Or.inl h₂
      · exact Or.inr (InF_mono_c h₁' h₂)
  | cnode _ _, top _, z, h₁, h₂ => by
      simp only [le] at h₂
      subst h₂
      exact h₁
  | tnode _ _ _, tnode _ _ _, tnode _ _ _, ⟨h₁, h₁'⟩, ⟨h₂, h₂'⟩ => ⟨h₁.trans h₂, h₁'.trans h₂'⟩
  | tnode _ _ _, tnode _ _ _, top _, ⟨h₁, h₁'⟩, h₂ => by
      subst h₁
      rcases h₂ with h₂ | h₂
      · exact Or.inl h₂
      · exact Or.inr (InF_mono_t h₁' h₂)
  | tnode _ _ _, top _, z, h₁, h₂ => by
      simp only [le] at h₂
      subst h₂
      exact h₁
  | cnode _ _, tnode _ _ _, _, h₁, _ => h₁.elim
  | tnode _ _ _, cnode _ _, _, h₁, _ => h₁.elim
  | cnode _ _, cnode _ _, tnode _ _ _, _, h₂ => h₂.elim
  | tnode _ _ _, tnode _ _ _, cnode _ _, _, h₂ => h₂.elim

lemma le_antisymm' : ∀ x y : Pt, le x y → le y x → x = y
  | top _, _, h₁, _ => h₁.symm
  | _, top _, _, h₂ => h₂
  | cnode _ _, cnode _ _, ⟨h₁, h₁'⟩, ⟨_, h₂'⟩ => by subst h₁; rw [le_antisymm h₁' h₂']
  | tnode _ _ _, tnode _ _ _, ⟨h₁, h₁'⟩, ⟨_, h₂'⟩ => by
      subst h₁
      have := h₁'.eq_of_length (le_antisymm h₁'.length_le h₂'.length_le)
      simp only [List.cons.injEq] at this
      rw [this.1, this.2]
  | cnode _ _, tnode _ _ _, h₁, _ => h₁.elim
  | tnode _ _ _, cnode _ _, h₁, _ => h₁.elim

instance : PartialOrder Pt where
  le := le
  le_refl := le_refl'
  le_trans := le_trans'
  le_antisymm := le_antisymm'

@[simp] lemma top_le_iff {r : Row} {y : Pt} : top r ≤ y ↔ y = top r := Iff.rfl

lemma cnode_le_cnode {q q' : Row} {k k' : ℕ} : cnode q k ≤ cnode q' k' ↔ q = q' ∧ k ≤ k' :=
  Iff.rfl

lemma tnode_le_tnode {q q' : Row} {a a' : ℕ} {l l' : List ℕ} :
    tnode q a l ≤ tnode q' a' l' ↔ q = q' ∧ (a :: l) <:+ (a' :: l') := Iff.rfl

lemma cnode_le_top {q r : Row} {k : ℕ} : cnode q k ≤ top r ↔ q = r ∨ InF (cnode q k) r :=
  Iff.rfl

lemma tnode_le_top {q r : Row} {a : ℕ} {l : List ℕ} :
    tnode q a l ≤ top r ↔ q = r ∨ InF (tnode q a l) r := Iff.rfl

lemma not_cnode_le_tnode {q q' : Row} {k a : ℕ} {l : List ℕ} : ¬ cnode q k ≤ tnode q' a l :=
  fun h ↦ h

lemma not_tnode_le_cnode {q q' : Row} {k a : ℕ} {l : List ℕ} : ¬ tnode q a l ≤ cnode q' k :=
  fun h ↦ h

/-- Every point lies below the top of its row. -/
lemma le_top_rowOf : ∀ x : Pt, x ≤ top x.rowOf
  | top _ => le_rfl
  | cnode _ _ => Or.inl rfl
  | tnode _ _ _ => Or.inl rfl

lemma top_le_top {r r' : Row} : top r ≤ top r' ↔ r = r' := by
  rw [top_le_iff, top.injEq, eq_comm]

/-- A tree node lies below the gadget top built on its word. -/
lemma tnode_le_top_gad (n m : Row) (a : ℕ) (l : List ℕ) : tnode n a l ≤ top (gad n m a l) :=
  Or.inr ⟨rfl, List.suffix_refl _⟩

/-- A chain node of `par n m l` with index `a` lies below the top of `gad n m a l`. -/
lemma cnode_le_top_gad (n m : Row) (a : ℕ) (l : List ℕ) :
    cnode (par n m l) a ≤ top (gad n m a l) :=
  Or.inr ⟨rfl, le_rfl⟩

/-- The only upper bound of a set of chain nodes of row `r` with unbounded indices is `top r`. -/
lemma eq_top_of_unbounded_cnode {r : Row} {y : Pt}
    (h : ∀ N, ∃ k, N ≤ k ∧ cnode r k ≤ y) : y = top r := by
  cases y with
  | top r' =>
    cases r' with
    | base =>
      obtain ⟨k, -, hk | hk⟩ := h 0
      · rw [hk]
      · exact hk.elim
    | gad n m a l =>
      obtain ⟨k, hk, hk' | hk'⟩ := h (a + 1)
      · rw [hk']
      · exact absurd hk'.2 (by omega)
  | cnode r' k' =>
    obtain ⟨k, hk, hk'⟩ := h (k' + 1)
    exact absurd hk'.2 (by omega)
  | tnode r' a l =>
    obtain ⟨k, -, hk⟩ := h 0
    exact hk.elim

/-- The only upper bound of a set of tree nodes of row `r` with unbounded lengths is `top r`. -/
lemma eq_top_of_unbounded_tnode {r : Row} {y : Pt}
    (h : ∀ N, ∃ a l, N ≤ l.length ∧ tnode r a l ≤ y) : y = top r := by
  cases y with
  | top r' =>
    cases r' with
    | base =>
      obtain ⟨a, l, -, hk | hk⟩ := h 0
      · rw [hk]
      · exact hk.elim
    | gad n m b l₀ =>
      obtain ⟨a, l, hl, hk | hk⟩ := h (l₀.length + 1)
      · rw [hk]
      · have := hk.2.length_le
        simp only [List.length_cons] at this
        omega
  | cnode r' k' =>
    obtain ⟨a, l, -, hk⟩ := h 0
    exact hk.elim
  | tnode r' a' l' =>
    obtain ⟨a, l, hl, hk⟩ := h (l'.length + 1)
    have := hk.2.length_le
    simp only [List.length_cons] at this
    omega

/-- Nothing lies strictly above a top. -/
lemma eq_of_top_le {r : Row} {y : Pt} (h : top r ≤ y) : y = top r := h

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp0626

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.CountableScottLattice.Lattice
section _Consolidated_006

/-!
# The Dedekind–MacNeille completion of `Pt` and its Scott topology

We equip the Dedekind–MacNeille completion `DedekindCut Pt` (a complete lattice whose elements
are determined by their left sets, which are the intersections of principal ideals of `Pt`) with
its Scott topology, and prove:

* `countable`: the completion is countable, since the left set of a cut is the whole of `Pt`, the
  principal ideal of a top, or finite;
* `isIrreducible_A`: the set `A` of cuts other than the top is irreducible;
* `not_closure_singleton_eq_A`: `A` is not the closure of a point.

The irreducibility argument follows Lemma 4.3 of Miao, Xi, Li and Zhao, transported along the
principal embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

open Row Pt

/-! ### Cuts -/

lemma mem_left_iff {X : DedekindCut Pt} {x : Pt} : x ∈ X.left ↔ ∀ w ∈ X.right, x ≤ w := by
  rw [← lowerBounds_right]
  rfl

lemma mem_right_principal (x : Pt) : x ∈ (principal x).right := by
  rw [← upperBounds_left, left_principal]
  exact fun _ hy ↦ hy

lemma le_principal_of_mem_right {X : DedekindCut Pt} {w : Pt} (hw : w ∈ X.right) :
    X ≤ principal w := by
  rw [← left_subset_left_iff, left_principal]
  exact fun x hx ↦ mem_left_iff.1 hx w hw

/-- The cuts other than the top: those with a nonempty right set. -/
def A : Set (DedekindCut Pt) := {X | X.right.Nonempty}

lemma principal_mem_A (x : Pt) : principal x ∈ A := ⟨x, mem_right_principal x⟩

/-- If the upper bounds of `D` in `Pt` are exactly `top r`, then the principal cut of `top r` is
the least upper bound of the principal cuts of the members of `D`. -/
lemma isLUB_principal_image {D : Set Pt} {r : Row}
    (hD : ∀ y, y ∈ upperBounds D ↔ y = top r) :
    IsLUB (principal '' D) (principal (top r)) := by
  constructor
  · rintro _ ⟨d, hd, rfl⟩
    exact principal_le_principal.2 ((hD _).2 rfl hd)
  · intro X hX
    rw [principal_le_iff, mem_left_iff]
    intro w hw
    have hub : w ∈ upperBounds D := fun d hd ↦ by
      have := hX ⟨d, hd, rfl⟩
      rw [principal_le_iff, mem_left_iff] at this
      exact this w hw
    rw [(hD w).1 hub]

/-! ### The Scott topology -/

instance : TopologicalSpace (DedekindCut Pt) := Topology.scott _ univ

instance : Topology.IsScott (DedekindCut Pt) univ := ⟨rfl⟩

lemma isOpen_iff' {W : Set (DedekindCut Pt)} : IsOpen W ↔ IsUpperSet W ∧ DirSupInacc W := by
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]

lemma exists_principal_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {D : Set Pt}
    (hne : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D) {r : Row}
    (hD : ∀ y, y ∈ upperBounds D ↔ y = top r) (hr : principal (top r) ∈ W) :
    ∃ d ∈ D, principal d ∈ W := by
  have hdir' : DirectedOn (· ≤ ·) (principal '' D) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨_, ⟨c, hc, rfl⟩, principal_le_principal.2 hac, principal_le_principal.2 hbc⟩
  obtain ⟨_, ⟨d, hd, rfl⟩, hdW⟩ :=
    (isOpen_iff'.1 hW).2 (hne.image _) hdir' (isLUB_principal_image hD) hr
  exact ⟨d, hd, hdW⟩

lemma principal_mem_of_le {W : Set (DedekindCut Pt)} (hW : IsOpen W) {x y : Pt} (hxy : x ≤ y)
    (hx : principal x ∈ W) : principal y ∈ W :=
  (isOpen_iff'.1 hW).1 (principal_le_principal.2 hxy) hx

/-- A Scott open set containing the principal cut of `top c` contains that of a chain node of
row `c`. -/
lemma exists_cnode_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {c : Row}
    (h : principal (top c) ∈ W) : ∃ a, principal (cnode c a) ∈ W := by
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := exists_principal_mem hW (range_nonempty (cnode c))
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact ⟨_, ⟨max a b, rfl⟩, ⟨rfl, le_max_left a b⟩, ⟨rfl, le_max_right a b⟩⟩)
    (r := c)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_cnode fun N ↦ ⟨N, le_rfl, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) h
  exact ⟨a, ha⟩

/-! ### The sequence built inside the second open set -/

section Seq

variable (G : List ℕ → Prop) (step : ∀ l, G l → ∃ a, G (a :: l)) (h0 : G [])

/-- The reversed words built by repeatedly applying `step`. -/
noncomputable def vseq : ℕ → {l : List ℕ // G l}
  | 0 => ⟨[], h0⟩
  | k + 1 => ⟨Classical.choose (step _ (vseq k).property) :: (vseq k).val,
      Classical.choose_spec (step _ (vseq k).property)⟩

/-- The letter added at stage `k`. -/
noncomputable def vlet (k : ℕ) : ℕ := Classical.choose (step _ (vseq G step h0 k).property)

lemma vseq_succ (k : ℕ) :
    (vseq G step h0 (k + 1)).val = vlet G step h0 k :: (vseq G step h0 k).val := rfl

lemma length_vseq (k : ℕ) : (vseq G step h0 k).val.length = k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [vseq_succ, List.length_cons, ih]

lemma vseq_suffix {k k' : ℕ} (h : k ≤ k') : (vseq G step h0 k).val <:+ (vseq G step h0 k').val := by
  induction k', h using Nat.le_induction with
  | base => exact List.suffix_refl _
  | succ k' _ ih => rw [vseq_succ]; exact ih.trans (List.suffix_cons _ _)

end Seq

/-- **Irreducibility, core step** (after Miao–Xi–Li–Zhao, Lemma 4.3): two Scott open sets
containing principal cuts of tops contain a common principal cut of a top. -/
lemma exists_common_top {W₁ W₂ : Set (DedekindCut Pt)} (h₁ : IsOpen W₁) (h₂ : IsOpen W₂)
    {n m : Row} (hn : principal (top n) ∈ W₁) (hm : principal (top m) ∈ W₂) :
    ∃ r, principal (top r) ∈ W₁ ∧ principal (top r) ∈ W₂ := by
  let G : List ℕ → Prop := fun l ↦ principal (top (par n m l)) ∈ W₂
  have step : ∀ l, G l → ∃ a, G (a :: l) := fun l hl ↦ by
    obtain ⟨a, ha⟩ := exists_cnode_mem h₂ hl
    exact ⟨a, principal_mem_of_le h₂ (cnode_le_top_gad n m a l) ha⟩
  have h0 : G [] := hm
  let f : ℕ → Pt := fun k ↦ tnode n (vlet G step h0 k) (vseq G step h0 k).val
  have hmono : Monotone f := fun k k' hkk' ↦ by
    refine ⟨rfl, ?_⟩
    rw [← vseq_succ, ← vseq_succ]
    exact vseq_suffix G step h0 (Nat.succ_le_succ hkk')
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := exists_principal_mem h₁ (range_nonempty f)
    (directedOn_range.2 hmono.directed_le) (r := n)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_tnode fun N ↦
        ⟨vlet G step h0 N, (vseq G step h0 N).val, (length_vseq G step h0 N).ge, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) hn
  refine ⟨gad n m (vlet G step h0 k) (vseq G step h0 k).val,
    principal_mem_of_le h₁ (tnode_le_top_gad _ _ _ _) hk, ?_⟩
  have := (vseq G step h0 (k + 1)).property
  simp only [G, vseq_succ, par_cons] at this
  exact this

lemma exists_top_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {X : DedekindCut Pt}
    (hX : X ∈ A) (hXW : X ∈ W) : ∃ q, principal (top q) ∈ W := by
  obtain ⟨w, hw⟩ := hX
  exact ⟨w.rowOf, principal_mem_of_le hW (le_top_rowOf w)
    ((isOpen_iff'.1 hW).1 (le_principal_of_mem_right hw) hXW)⟩

/-- The set `A` of cuts other than the top is irreducible in the Scott topology. -/
theorem isIrreducible_A : IsIrreducible A := by
  refine ⟨⟨_, principal_mem_A (top base)⟩, ?_⟩
  rintro W₁ W₂ h₁ h₂ ⟨X₁, hX₁A, hX₁W⟩ ⟨X₂, hX₂A, hX₂W⟩
  obtain ⟨n, hn⟩ := exists_top_mem h₁ hX₁A hX₁W
  obtain ⟨m, hm⟩ := exists_top_mem h₂ hX₂A hX₂W
  obtain ⟨r, hr₁, hr₂⟩ := exists_common_top h₁ h₂ hn hm
  exact ⟨_, principal_mem_A _, hr₁, hr₂⟩

/-- `A` is not the closure of a point. -/
theorem not_closure_singleton_eq_A (X : DedekindCut Pt) : closure {X} ≠ A := by
  intro h
  rw [Topology.IsScott.closure_singleton] at h
  have hX : X ∈ A := h ▸ (le_refl X)
  have h₁ : principal (top base) ≤ X := by
    rw [← mem_Iic, h]; exact principal_mem_A _
  have h₂ : principal (top (gad base base 0 [])) ≤ X := by
    rw [← mem_Iic, h]; exact principal_mem_A _
  obtain ⟨w, hw⟩ := hX
  rw [principal_le_iff, mem_left_iff] at h₁ h₂
  have e₁ : w = top base := h₁ w hw
  have e₂ : w = top (gad base base 0 []) := h₂ w hw
  rw [e₁] at e₂
  simp only [top.injEq, reduceCtorEq] at e₂

/-! ### Countability -/

lemma finite_Iic_cnode (r : Row) (k : ℕ) : (Iic (cnode r k)).Finite := by
  refine ((finite_Iic k).image (cnode r)).subset ?_
  intro z hz
  cases z with
  | top r' => exact absurd (top_le_iff.1 hz) (by simp only [reduceCtorEq, not_false_eq_true])
  | cnode q j => obtain ⟨rfl, hj⟩ := hz; exact ⟨j, hj, rfl⟩
  | tnode q b l => exact hz.elim

/-- Tree nodes of row `r` indexed by a list (junk value on the empty list). -/
def tn (r : Row) : List ℕ → Pt
  | [] => top base
  | b :: l => tnode r b l

lemma finite_tn (r : Row) (l : List ℕ) : (tn r '' {s | s ∈ l.tails}).Finite :=
  (List.finite_toSet _).image _

lemma tnode_mem_tn {r : Row} {b : ℕ} {l' l : List ℕ} (h : (b :: l') <:+ l) :
    tnode r b l' ∈ tn r '' {s | s ∈ l.tails} :=
  ⟨b :: l', (List.mem_tails _ _).2 h, rfl⟩

lemma finite_Iic_tnode (r : Row) (a : ℕ) (l : List ℕ) : (Iic (tnode r a l)).Finite := by
  refine (finite_tn r (a :: l)).subset ?_
  intro z hz
  cases z with
  | top r' => exact absurd (top_le_iff.1 hz) (by simp only [reduceCtorEq, not_false_eq_true])
  | cnode q j => exact hz.elim
  | tnode q b l' => obtain ⟨rfl, h⟩ := hz; exact tnode_mem_tn h

lemma finite_InF (r : Row) : {z | InF z r}.Finite := by
  cases r with
  | base => exact (finite_empty).subset fun z hz ↦ by cases z <;> exact hz.elim
  | gad n m a l =>
    refine ((finite_tn n (a :: l)).union ((finite_Iic a).image (cnode (par n m l)))).subset ?_
    intro z hz
    cases z with
    | top r' => exact hz.elim
    | cnode q j => obtain ⟨rfl, hj⟩ := hz; exact Or.inr ⟨j, hj, rfl⟩
    | tnode q b l' => obtain ⟨rfl, h⟩ := hz; exact Or.inl (tnode_mem_tn h)

lemma InF_of_le_top_of_le_top {z : Pt} {r₁ r₂ : Row} (hr : r₁ ≠ r₂) (h₁ : z ≤ top r₁)
    (h₂ : z ≤ top r₂) : InF z r₁ ∨ InF z r₂ := by
  cases z with
  | top r =>
    rw [top_le_top] at h₁ h₂
    exact absurd (h₁.symm.trans h₂) hr
  | cnode q k =>
    rcases h₁ with rfl | h₁
    · rcases h₂ with rfl | h₂
      · exact absurd rfl hr
      · exact Or.inr h₂
    · exact Or.inl h₁
  | tnode q a l =>
    rcases h₁ with rfl | h₁
    · rcases h₂ with rfl | h₂
      · exact absurd rfl hr
      · exact Or.inr h₂
    · exact Or.inl h₁

lemma finite_Iic_inter {r₁ r₂ : Row} (hr : r₁ ≠ r₂) :
    (Iic (top r₁) ∩ Iic (top r₂)).Finite :=
  ((finite_InF r₁).union (finite_InF r₂)).subset fun _ hz ↦
    InF_of_le_top_of_le_top hr hz.1 hz.2

lemma finite_Iic_of_not_top {y : Pt} (hy : ∀ r, y ≠ top r) : (Iic y).Finite := by
  cases y with
  | top r => exact absurd rfl (hy r)
  | cnode r k => exact finite_Iic_cnode r k
  | tnode r a l => exact finite_Iic_tnode r a l

/-- The left set of a cut is everything, the principal ideal of a top, or finite. -/
lemma left_cases (X : DedekindCut Pt) :
    X.left = univ ∨ (∃ r, X.left = Iic (top r)) ∨ X.left.Finite := by
  by_cases hR : X.right.Nonempty
  · obtain ⟨w, hw⟩ := hR
    by_cases hnode : ∃ y ∈ X.right, ∀ r, y ≠ top r
    · obtain ⟨y, hy, hy'⟩ := hnode
      exact Or.inr (Or.inr ((finite_Iic_of_not_top hy').subset
        fun x hx ↦ mem_left_iff.1 hx y hy))
    push Not at hnode
    obtain ⟨r₁, rfl⟩ := hnode w hw
    by_cases hall : ∀ y ∈ X.right, y = top r₁
    · refine Or.inr (Or.inl ⟨r₁, ?_⟩)
      ext x
      rw [mem_left_iff, mem_Iic]
      exact ⟨fun h ↦ h _ hw, fun h y hy ↦ (hall y hy).symm ▸ h⟩
    push Not at hall
    obtain ⟨y, hy, hyne⟩ := hall
    obtain ⟨r₂, rfl⟩ := hnode y hy
    have hr : r₁ ≠ r₂ := fun e ↦ hyne (e ▸ rfl)
    exact Or.inr (Or.inr ((finite_Iic_inter hr).subset
      fun x hx ↦ ⟨mem_left_iff.1 hx _ hw, mem_left_iff.1 hx _ hy⟩))
  · refine Or.inl ?_
    rw [not_nonempty_iff_eq_empty] at hR
    rw [← lowerBounds_right, hR, lowerBounds_empty]

/-- The completion of `Pt` is countable. -/
instance countable : Countable (DedekindCut Pt) := by
  have hinj : Function.Injective fun X : DedekindCut Pt ↦ X.left := fun _ _ h ↦ DedekindCut.ext h
  have hfin : {s : Set Pt | s.Finite}.Countable := by
    refine (countable_ofPred_finite_subset (countable_univ (α := Pt))).mono ?_
    intro s hs
    exact ⟨hs, subset_univ s⟩
  have hS : (range fun X : DedekindCut Pt ↦ X.left).Countable := by
    refine (((countable_singleton univ).union (countable_range fun r ↦ Iic (top r))).union
      hfin).mono ?_
    rintro _ ⟨X, rfl⟩
    rcases left_cases X with h | ⟨r, h⟩ | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr ⟨r, h.symm⟩)
    · exact Or.inr h
  have := hS.to_subtype
  exact Function.Injective.countable (f := rangeFactorization fun X : DedekindCut Pt ↦ X.left)
    fun X Y h ↦ hinj (congrArg Subtype.val h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0626

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.CountableScottLattice.Closed
section _Consolidated_007

/-!
# The cuts other than the top form a Scott closed set

The key point is that a directed family of cuts, none of them the top, has an upper bound
`principal y` with `y ∈ Pt` (this is the content of Lemma 4.4 of Miao, Xi, Li and Zhao). Let `U`
be the union of the left sets of the family. Either some left set contains a top `top r`, and
then every member lies below `principal (top r)`; or `U` contains chain nodes of some row `q` with
unbounded indices, or tree nodes of some row `q` with unbounded lengths, and then `U` lies below
`top q`; or `U` is finite (it meets at most four rows, and finitely many nodes of each), and then
`U` lies in a single member of the family.

## Main results

* `exists_upper_bound`: the upper bound described above.
* `isClosed_A`: the set `A` of cuts other than the top is Scott closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

open Row Pt

/-! ### Bounds attached to points -/

/-- The last letter of the word of a gadget row. -/
def rowA : Row → ℕ
  | base => 0
  | gad _ _ a _ => a

/-- The length of the word of a gadget row, minus one. -/
def rowLen : Row → ℕ
  | base => 0
  | gad _ _ _ l => l.length

/-- A bound used when chain nodes of a row have unbounded indices. -/
def bndC : Pt → ℕ
  | top r => rowA r
  | cnode r _ => rowA r
  | tnode r a _ => rowA r + a

/-- A bound used when tree nodes of a row have unbounded lengths. -/
def bndT (z : Pt) : ℕ := rowLen z.rowOf + 1

/-- The rows other than `r` meeting the principal ideal of `top r`. -/
def infRows : Row → Finset Row
  | base => ∅
  | gad n m _ l => {n, par n m l}

lemma card_infRows_le (r : Row) : (infRows r).card ≤ 2 := by
  cases r with
  | base => simp only [infRows, Finset.card_empty, zero_le]
  | gad n m a l => exact (Finset.card_insert_le _ _).trans (by simp)

lemma rowOf_mem_infRows {z : Pt} {r : Row} (h : InF z r) : z.rowOf ∈ infRows r := by
  cases r with
  | base => cases z <;> exact h.elim
  | gad n m a l =>
    cases z with
    | top _ => exact h.elim
    | cnode q j => obtain ⟨rfl, -⟩ := h; simp only [infRows, rowOf, Finset.mem_insert,
        Finset.mem_singleton, or_true]
    | tnode q b l' => obtain ⟨rfl, -⟩ := h; simp only [infRows, rowOf, Finset.mem_insert,
        Finset.mem_singleton, true_or]

lemma rowOf_eq_of_le_node {z y : Pt} (hy : ∀ r, y ≠ top r) (h : z ≤ y) : z.rowOf = y.rowOf := by
  cases y with
  | top r => exact absurd rfl (hy r)
  | cnode r k =>
    cases z with
    | top _ => exact absurd (top_le_iff.1 h) (by simp only [reduceCtorEq, not_false_eq_true])
    | cnode q j => exact h.1
    | tnode _ _ _ => exact h.elim
  | tnode r a l =>
    cases z with
    | top _ => exact absurd (top_le_iff.1 h) (by simp only [reduceCtorEq, not_false_eq_true])
    | cnode _ _ => exact h.elim
    | tnode q b l' => exact h.1

/-- If a top above a chain node of row `q` with a large index lies above `z`, then `z` lies below
`top q`. -/
lemma le_top_of_cnode {q : Row} {k : ℕ} {z w : Pt} (hcw : cnode q k ≤ w) (hzw : z ≤ w)
    (hk : bndC z < k) : z ≤ top q := by
  cases w with
  | top r =>
    rcases hcw with rfl | hcw
    · exact hzw
    cases r with
    | base => exact hcw.elim
    | gad n m a l =>
      obtain ⟨rfl, hka⟩ := hcw
      cases z with
      | top r' =>
        rw [top_le_top] at hzw
        subst hzw
        simp only [bndC, rowA] at hk
        omega
      | cnode q' j =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndC, rowA] at hk
          omega
        · exact Or.inl rfl
      | tnode q' b l' =>
        rcases hzw with rfl | ⟨rfl, hs⟩
        · simp only [bndC, rowA] at hk
          omega
        rcases List.suffix_cons_iff.1 hs with he | hs
        · simp only [List.cons.injEq] at he
          simp only [bndC] at hk
          omega
        cases l with
        | nil => exact absurd (List.suffix_nil.1 hs) (by simp)
        | cons c l'' => exact Or.inr ⟨rfl, hs⟩
  | cnode q' k' =>
    obtain ⟨rfl, -⟩ := hcw
    cases z with
    | top _ => exact absurd (top_le_iff.1 hzw) (by simp only [reduceCtorEq, not_false_eq_true])
    | cnode q'' j => obtain ⟨rfl, -⟩ := hzw; exact Or.inl rfl
    | tnode _ _ _ => exact hzw.elim
  | tnode _ _ _ => exact hcw.elim

/-- If a top above a long tree node of row `q` lies above `z`, then `z` lies below `top q`. -/
lemma le_top_of_tnode {q : Row} {a : ℕ} {l : List ℕ} {z w : Pt} (htw : tnode q a l ≤ w)
    (hzw : z ≤ w) (hl : bndT z < l.length) : z ≤ top q := by
  cases w with
  | top r =>
    rcases htw with rfl | htw
    · exact hzw
    cases r with
    | base => exact htw.elim
    | gad n m a' l₀ =>
      obtain ⟨rfl, hs⟩ := htw
      have hlen := hs.length_le
      simp only [List.length_cons] at hlen
      cases z with
      | top r' =>
        rw [top_le_top] at hzw
        subst hzw
        simp only [bndT, rowOf, rowLen] at hl
        omega
      | cnode q' j =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndT, rowOf, rowLen] at hl
          omega
        cases l₀ with
        | nil => simp only [List.length_nil] at hlen; omega
        | cons c l₁ =>
          simp only [bndT, rowOf, par_cons, rowLen, List.length_cons] at hl hlen
          omega
      | tnode q' b l' =>
        rcases hzw with rfl | ⟨rfl, -⟩
        · simp only [bndT, rowOf, rowLen] at hl
          omega
        · exact Or.inl rfl
  | cnode _ _ => exact htw.elim
  | tnode q' a' l' =>
    obtain ⟨rfl, -⟩ := htw
    cases z with
    | top _ => exact absurd (top_le_iff.1 hzw) (by simp only [reduceCtorEq, not_false_eq_true])
    | cnode _ _ => exact hzw.elim
    | tnode q'' b l'' => obtain ⟨rfl, -⟩ := hzw; exact Or.inl rfl

/-- A set of lists, pairwise comparable for the suffix order and of bounded length, is finite. -/
lemma finite_of_suffix_chain {S : Set (List ℕ)} {B : ℕ} (hB : ∀ s ∈ S, s.length ≤ B)
    (hc : ∀ s ∈ S, ∀ t ∈ S, s <:+ t ∨ t <:+ s) : S.Finite := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact finite_empty
  have hbdd : BddAbove (List.length '' S) := ⟨B, by rintro _ ⟨s, hs, rfl⟩; exact hB s hs⟩
  obtain ⟨s₀, hs₀, hlen⟩ := Nat.sSup_mem (hne.image _) hbdd
  refine (List.finite_toSet s₀.tails).subset fun t ht ↦ ?_
  change t ∈ s₀.tails
  rw [List.mem_tails]
  rcases hc t ht s₀ hs₀ with h | h
  · exact h
  · have : t.length ≤ s₀.length := hlen ▸ le_csSup hbdd ⟨t, ht, rfl⟩
    rw [h.eq_of_length (le_antisymm h.length_le this)]

/-! ### Directed families of cuts -/

section Directed

variable {d : Set (DedekindCut Pt)} (hne : d.Nonempty) (hdir : DirectedOn (· ≤ ·) d)

include hne hdir in
lemma exists_mem_forall_mem_left (S : Finset Pt) (hS : ∀ z ∈ S, ∃ X ∈ d, z ∈ X.left) :
    ∃ Z ∈ d, ∀ z ∈ S, z ∈ Z.left := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    obtain ⟨X, hX⟩ := hne
    exact ⟨X, hX, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩
  | insert z S _ ih =>
    obtain ⟨Z₁, hZ₁, h₁⟩ := ih fun y hy ↦ hS y (Finset.mem_insert_of_mem hy)
    obtain ⟨X, hX, hz⟩ := hS z (Finset.mem_insert_self z S)
    obtain ⟨Z, hZ, hZ₁Z, hXZ⟩ := hdir Z₁ hZ₁ X hX
    refine ⟨Z, hZ, fun y hy ↦ ?_⟩
    rcases Finset.mem_insert.1 hy with rfl | hy
    · exact left_subset_left_iff.2 hXZ hz
    · exact left_subset_left_iff.2 hZ₁Z (h₁ y hy)

include hdir in
lemma exists_mem_two {z₁ z₂ : Pt} (h₁ : ∃ X ∈ d, z₁ ∈ X.left) (h₂ : ∃ X ∈ d, z₂ ∈ X.left) :
    ∃ Z ∈ d, z₁ ∈ Z.left ∧ z₂ ∈ Z.left := by
  obtain ⟨X₁, hX₁, hz₁⟩ := h₁
  obtain ⟨X₂, hX₂, hz₂⟩ := h₂
  obtain ⟨Z, hZ, h₁Z, h₂Z⟩ := hdir X₁ hX₁ X₂ hX₂
  exact ⟨Z, hZ, left_subset_left_iff.2 h₁Z hz₁, left_subset_left_iff.2 h₂Z hz₂⟩

end Directed

lemma exists_right_ne_top {Z : DedekindCut Pt} {r : Row} (hr : top r ∉ Z.left) :
    ∃ w ∈ Z.right, w ≠ top r := by
  by_contra! h
  exact hr (mem_left_iff.2 fun w hw ↦ (h w hw).symm ▸ le_rfl)

/-- A cut other than the top whose left set contains no top has its left set inside at most four
rows. -/
lemma exists_rows {Z : DedekindCut Pt} (hZ : Z ∈ A) (hT : ∀ r, top r ∉ Z.left) :
    ∃ R : Finset Row, R.card ≤ 4 ∧ ∀ z ∈ Z.left, z.rowOf ∈ R := by
  classical
  obtain ⟨w₁, hw₁⟩ := hZ
  by_cases h₁ : ∃ r, w₁ = top r
  · obtain ⟨r₁, rfl⟩ := h₁
    obtain ⟨w₂, hw₂, hne⟩ := exists_right_ne_top (hT r₁)
    by_cases h₂ : ∃ r, w₂ = top r
    · obtain ⟨r₂, rfl⟩ := h₂
      have hr : r₁ ≠ r₂ := fun e ↦ hne (e ▸ rfl)
      refine ⟨infRows r₁ ∪ infRows r₂, ?_, fun z hz ↦ ?_⟩
      · exact (Finset.card_union_le _ _).trans
          (by have := card_infRows_le r₁; have := card_infRows_le r₂; omega)
      · rcases InF_of_le_top_of_le_top hr (mem_left_iff.1 hz _ hw₁)
          (mem_left_iff.1 hz _ hw₂) with h | h
        · exact Finset.mem_union_left _ (rowOf_mem_infRows h)
        · exact Finset.mem_union_right _ (rowOf_mem_infRows h)
    · push Not at h₂
      exact ⟨{w₂.rowOf}, by simp only [Finset.card_singleton, Nat.one_le_ofNat], fun z hz ↦ by
        rw [Finset.mem_singleton]; exact rowOf_eq_of_le_node h₂ (mem_left_iff.1 hz _ hw₂)⟩
  · push Not at h₁
    exact ⟨{w₁.rowOf}, by simp only [Finset.card_singleton, Nat.one_le_ofNat], fun z hz ↦ by
      rw [Finset.mem_singleton]; exact rowOf_eq_of_le_node h₁ (mem_left_iff.1 hz _ hw₁)⟩

/-- **Directed families are bounded** (after Miao–Xi–Li–Zhao, Lemma 4.4): a nonempty directed
family of cuts, none of them the top, lies below the principal cut of some point. -/
theorem exists_upper_bound {d : Set (DedekindCut Pt)} (hne : d.Nonempty)
    (hdir : DirectedOn (· ≤ ·) d) (hA : d ⊆ A) : ∃ y : Pt, ∀ X ∈ d, X.left ⊆ Iic y := by
  classical
  set U : Set Pt := {z | ∃ X ∈ d, z ∈ X.left} with hU
  have hsub : ∀ X ∈ d, X.left ⊆ U := fun X hX z hz ↦ ⟨X, hX, hz⟩
  -- Case 1: some left set contains a top.
  by_cases hT : ∃ X ∈ d, ∃ r, top r ∈ X.left
  · obtain ⟨X, hX, r, hr⟩ := hT
    refine ⟨top r, fun X' hX' z hz ↦ ?_⟩
    obtain ⟨Z, hZ, hXZ, hX'Z⟩ := hdir X hX X' hX'
    obtain ⟨w, hw⟩ := hA hZ
    have hrw : top r ≤ w := mem_left_iff.1 (left_subset_left_iff.2 hXZ hr) w hw
    rw [top_le_iff] at hrw
    subst hrw
    exact mem_left_iff.1 (left_subset_left_iff.2 hX'Z hz) _ hw
  push Not at hT
  -- Case 2: unbounded chain nodes in some row.
  by_cases hC : ∃ q, ∀ N, ∃ k, N ≤ k ∧ cnode q k ∈ U
  · obtain ⟨q, hq⟩ := hC
    refine ⟨top q, fun X hX z hz ↦ ?_⟩
    obtain ⟨k, hk, hkU⟩ := hq (bndC z + 1)
    obtain ⟨Z, hZ, hzZ, hkZ⟩ := exists_mem_two hdir ⟨X, hX, hz⟩ hkU
    obtain ⟨w, hw⟩ := hA hZ
    exact le_top_of_cnode (mem_left_iff.1 hkZ w hw) (mem_left_iff.1 hzZ w hw) (by omega)
  push Not at hC
  -- Case 3: unbounded tree nodes in some row.
  by_cases hTr : ∃ q, ∀ N, ∃ a l, N ≤ l.length ∧ tnode q a l ∈ U
  · obtain ⟨q, hq⟩ := hTr
    refine ⟨top q, fun X hX z hz ↦ ?_⟩
    obtain ⟨a, l, hl, hlU⟩ := hq (bndT z + 1)
    obtain ⟨Z, hZ, hzZ, hlZ⟩ := exists_mem_two hdir ⟨X, hX, hz⟩ hlU
    obtain ⟨w, hw⟩ := hA hZ
    exact le_top_of_tnode (mem_left_iff.1 hlZ w hw) (mem_left_iff.1 hzZ w hw) (by omega)
  push Not at hTr
  -- Case 4: `U` is finite.
  have hnoTop : ∀ r, top r ∉ U := fun r ⟨X, hX, h⟩ ↦ hT X hX r h
  -- Tree nodes of a row in `U` are pairwise comparable.
  have hcomp : ∀ q a l a' l', tnode q a l ∈ U → tnode q a' l' ∈ U →
      (a :: l) <:+ (a' :: l') ∨ (a' :: l') <:+ (a :: l) := by
    intro q a l a' l' h h'
    obtain ⟨Z, hZ, hz, hz'⟩ := exists_mem_two hdir h h'
    obtain ⟨w, hw, hwne⟩ := exists_right_ne_top (hT Z hZ q)
    have e := mem_left_iff.1 hz w hw
    have e' := mem_left_iff.1 hz' w hw
    cases w with
    | top r =>
      rcases e with rfl | e
      · exact absurd rfl hwne
      rcases e' with rfl | e'
      · exact absurd rfl hwne
      cases r with
      | base => exact e.elim
      | gad n m b l₀ => exact List.suffix_or_suffix_of_suffix e.2 e'.2
    | cnode _ _ => exact e.elim
    | tnode _ _ _ => exact List.suffix_or_suffix_of_suffix e.2 e'.2
  -- Each row meets `U` in a finite set.
  have hrow : ∀ q, (U ∩ {z | z.rowOf = q}).Finite := by
    intro q
    obtain ⟨N, hN⟩ := hC q
    obtain ⟨N', hN'⟩ := hTr q
    let S : Set (List ℕ) := {s | ∃ a l, s = a :: l ∧ tnode q a l ∈ U}
    have hS : S.Finite := by
      refine finite_of_suffix_chain (B := N') ?_ ?_
      · rintro _ ⟨a, l, rfl, h⟩
        by_contra! hlt
        exact hN' a l (by simp only [List.length_cons] at hlt; omega) h
      · rintro _ ⟨a, l, rfl, h⟩ _ ⟨a', l', rfl, h'⟩
        exact hcomp q a l a' l' h h'
    refine ((hS.image (tn q)).union ((finite_Iio N).image (cnode q))).subset ?_
    rintro z ⟨hzU, hzq⟩
    cases z with
    | top r => exact absurd hzU (hnoTop r)
    | cnode q' k =>
      simp only [rowOf, mem_ofPred_eq] at hzq
      subst hzq
      exact Or.inr ⟨k, lt_of_not_ge fun h ↦ hN k h hzU, rfl⟩
    | tnode q' a l =>
      simp only [rowOf, mem_ofPred_eq] at hzq
      subst hzq
      exact Or.inl ⟨a :: l, ⟨a, l, rfl, hzU⟩, rfl⟩
  -- `U` meets finitely many rows.
  have hrows : (Pt.rowOf '' U).Finite := by
    by_contra hinf
    obtain ⟨R, hRsub, hRcard⟩ := Set.Infinite.exists_subset_card_eq hinf 5
    have hch : ∀ q, ∃ z, q ∈ Pt.rowOf '' U → z ∈ U ∧ z.rowOf = q := fun q ↦ by
      by_cases hq : q ∈ Pt.rowOf '' U
      · obtain ⟨z, hz, rfl⟩ := hq
        exact ⟨z, fun _ ↦ ⟨hz, rfl⟩⟩
      · exact ⟨top base, fun h ↦ absurd h hq⟩
    choose g hg using hch
    obtain ⟨Z, hZ, hgZ⟩ := exists_mem_forall_mem_left hne hdir (R.image g) fun z hz ↦ by
      obtain ⟨q, hq, rfl⟩ := Finset.mem_image.1 hz
      exact (hg q (hRsub hq)).1
    obtain ⟨R₄, hR₄, hR₄mem⟩ := exists_rows (hA hZ) (hT Z hZ)
    have hRR : R ⊆ R₄ := fun q hq ↦ by
      have := hR₄mem _ (hgZ _ (Finset.mem_image_of_mem g hq))
      rwa [(hg q (hRsub hq)).2] at this
    have := Finset.card_le_card hRR
    omega
  have hUfin : U.Finite := by
    refine (hrows.biUnion fun q _ ↦ hrow q).subset fun z hz ↦ ?_
    exact mem_biUnion (mem_image_of_mem _ hz) ⟨hz, rfl⟩
  obtain ⟨Z, hZ, hUZ⟩ := exists_mem_forall_mem_left hne hdir hUfin.toFinset
    fun z hz ↦ (hUfin.mem_toFinset.1 hz)
  obtain ⟨w, hw⟩ := hA hZ
  refine ⟨w, fun X hX z hz ↦ ?_⟩
  exact mem_left_iff.1 (hUZ z (hUfin.mem_toFinset.2 (hsub X hX hz))) w hw

/-- The set `A` of cuts other than the top is closed in the Scott topology. -/
theorem isClosed_A : IsClosed A := by
  rw [Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed]
  refine ⟨fun X Y hYX hX ↦ ?_, fun d hdA hne hdir a ha ↦ ?_⟩
  · obtain ⟨w, hw⟩ := hX
    exact ⟨w, right_subset_right_iff.2 hYX hw⟩
  · obtain ⟨y, hy⟩ := exists_upper_bound hne hdir hdA
    have hle : a ≤ principal y := ha.2 fun X hX ↦ by
      rw [← left_subset_left_iff, left_principal]
      exact hy X hX
    exact ⟨y, right_subset_right_iff.2 hle (mem_right_principal y)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0626

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.DowVanMillEDDowker.RegularOpenStone
section _Consolidated_008

/-!
# The Stone space of the regular open algebra

For a topological space `Q`, the regular open subsets of `Q` form a complete Boolean algebra. We
do not build that algebra as a Mathlib structure; we only need its Stone space, realised here as
the set `RegularOpenStone Q` of maps `f` from regular open sets to `Bool` that preserve the top
element, binary meets and complements. It is a closed subset of a product of copies of `Bool`,
hence compact Hausdorff, and the sets `{f | f U}` form a base of clopen sets.

The main result is that this space is extremally disconnected: the closure of an open set `W` is
the basic clopen set of the regular open set `int (cl ⋃ {U | {f | f U} ⊆ W})`.

Points of the Stone space are produced from ultrafilters on `Q` containing every dense open set
(`exists_of_filter`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

variable (Q : Type*) [TopologicalSpace Q]

/-- The regular open subsets of `Q`: the sets equal to the interior of their closure. -/
def RegOpen : Type _ := {U : Set Q // interior (closure U) = U}

variable {Q}

namespace RegOpen

@[ext]
theorem ext {U V : RegOpen Q} (h : U.val = V.val) : U = V := Subtype.ext h

theorem isOpen (U : RegOpen Q) : IsOpen U.val := by
  rw [← U.property]; exact isOpen_interior

/-- The interior of the closure of a set is regular open. -/
theorem interior_closure_interior_closure (A : Set Q) :
    interior (closure (interior (closure A))) = interior (closure A) := by
  refine subset_antisymm (interior_mono ?_) ?_
  · exact closure_minimal interior_subset isClosed_closure
  · exact isOpen_interior.subset_interior_iff.2 subset_closure

/-- The regularisation `int (cl A)` of a set `A`. -/
def reg (A : Set Q) : RegOpen Q := ⟨interior (closure A), interior_closure_interior_closure A⟩

/-- An open set is contained in its regularisation. -/
theorem subset_reg {A : Set Q} (hA : IsOpen A) : A ⊆ (reg A).val :=
  hA.subset_interior_iff.2 subset_closure

/-- The whole space, as a regular open set. -/
def top : RegOpen Q := ⟨univ, by simp only [isClosed_univ, IsClosed.closure_eq, interior_univ]⟩

/-- The meet of two regular open sets is their intersection. -/
def inf (U V : RegOpen Q) : RegOpen Q :=
  ⟨U.val ∩ V.val, by
    refine subset_antisymm (subset_inter ?_ ?_) ((U.isOpen.inter V.isOpen).subset_interior_iff.2
      subset_closure)
    · exact (interior_mono (closure_mono inter_subset_left)).trans U.property.le
    · exact (interior_mono (closure_mono inter_subset_right)).trans V.property.le⟩

/-- The complement of a regular open set `U` is the interior of `Uᶜ`. -/
def compl (U : RegOpen Q) : RegOpen Q :=
  ⟨interior U.valᶜ, by
    refine subset_antisymm (interior_mono ?_) (isOpen_interior.subset_interior_iff.2
      subset_closure)
    exact closure_minimal interior_subset U.isOpen.isClosed_compl⟩

/-- The empty set, as a regular open set. -/
def bot : RegOpen Q := top.compl

@[simp] theorem top_val : (top : RegOpen Q).val = univ := rfl
@[simp] theorem inf_val (U V : RegOpen Q) : (U.inf V).val = U.val ∩ V.val := rfl
@[simp] theorem compl_val (U : RegOpen Q) : U.compl.val = interior U.valᶜ := rfl
@[simp] theorem reg_val (A : Set Q) : (reg A).val = interior (closure A) := rfl
@[simp] theorem bot_val : (bot : RegOpen Q).val = ∅ := by simp [bot]

/-- A regular open set and its complement have dense open union. -/
theorem dense_union_compl (U : RegOpen Q) : Dense (U.val ∪ U.compl.val) := by
  rw [dense_iff_closure_eq, closure_union, compl_val, interior_compl, eq_univ_iff_forall]
  intro x
  by_cases hx : x ∈ closure U.val
  · exact Or.inl hx
  · exact Or.inr (subset_closure hx)

theorem disjoint_compl (U : RegOpen Q) : Disjoint U.val U.compl.val := by
  rw [compl_val]
  exact disjoint_compl_right.mono_right interior_subset

end RegOpen

/-- A map from regular open sets to `Bool` is a Boolean homomorphism if it preserves the top
element, binary meets and complements. -/
def IsBoolHom (f : RegOpen Q → Bool) : Prop :=
  f RegOpen.top = true ∧ (∀ U V, f (U.inf V) = (f U && f V)) ∧ ∀ U, f U.compl = !f U

variable (Q) in
/-- The Stone space of the regular open algebra of `Q`: Boolean homomorphisms to `Bool`, with
the topology of pointwise convergence. -/
def RegularOpenStone : Type _ := {f : RegOpen Q → Bool // IsBoolHom f}

instance : TopologicalSpace (RegularOpenStone Q) := instTopologicalSpaceSubtype

namespace RegularOpenStone

theorem isClosed_setOf_isBoolHom : IsClosed {f : RegOpen Q → Bool | IsBoolHom f} := by
  have : {f : RegOpen Q → Bool | IsBoolHom f} = {f | f RegOpen.top = true} ∩
      (⋂ U, ⋂ V, {f | f (RegOpen.inf U V) = (f U && f V)}) ∩
      ⋂ U, {f | f (RegOpen.compl U) = !f U} := by
    ext f; simp only [IsBoolHom, mem_ofPred_eq, mem_inter_iff, mem_iInter, and_assoc]
  rw [this]
  refine ((isClosed_eq (continuous_apply _) continuous_const).inter
    (isClosed_iInter fun U ↦ isClosed_iInter fun V ↦ isClosed_eq (continuous_apply _) ?_)).inter
    (isClosed_iInter fun U ↦ isClosed_eq (continuous_apply _) ?_)
  · have h1 : Continuous fun x : RegOpen Q → Bool ↦ (x U, x V) :=
      (continuous_apply U).prodMk (continuous_apply V)
    exact Continuous.comp (g := fun p : Bool × Bool ↦ p.1 && p.2)
      continuous_of_discreteTopology h1
  · exact (continuous_of_discreteTopology (f := not)).comp (continuous_apply U)

instance : CompactSpace (RegularOpenStone Q) :=
  isCompact_iff_compactSpace.mp isClosed_setOf_isBoolHom.isCompact

instance : T2Space (RegularOpenStone Q) := inferInstanceAs (T2Space (Subtype _))

/-- The basic clopen set of a regular open set `U`. -/
def basic (U : RegOpen Q) : Set (RegularOpenStone Q) := {f | f.val U = true}

theorem continuous_eval (U : RegOpen Q) : Continuous fun f : RegularOpenStone Q ↦ f.val U :=
  (continuous_apply U).comp continuous_subtypeVal

theorem isClopen_basic (U : RegOpen Q) : IsClopen (basic U) :=
  (isClopen_discrete {true}).preimage (continuous_eval U)

section hom

variable (f : RegularOpenStone Q)

@[simp] theorem map_top : f.val RegOpen.top = true := f.property.1
@[simp] theorem map_inf (U V : RegOpen Q) : f.val (U.inf V) = (f.val U && f.val V) :=
  f.property.2.1 U V
@[simp] theorem map_compl (U : RegOpen Q) : f.val U.compl = !f.val U := f.property.2.2 U
@[simp] theorem map_bot : f.val RegOpen.bot = false := by simp [RegOpen.bot]

theorem map_mono {U V : RegOpen Q} (h : U.val ⊆ V.val) (hU : f.val U = true) : f.val V = true := by
  have : U.inf V = U := RegOpen.ext (by simpa using h)
  have h2 := map_inf f U V
  rw [this, hU] at h2
  simpa only [Bool.true_and] using h2.symm

theorem map_eq_of_val_eq {U V : RegOpen Q} (h : U.val = V.val) : f.val U = f.val V := by
  rw [RegOpen.ext h]

theorem nonempty_of_map {U V : RegOpen Q} (hU : f.val U = true) (hV : f.val V = true) :
    (U.val ∩ V.val).Nonempty := by
  rw [← ne_empty_iff_nonempty]
  intro h
  have : U.inf V = RegOpen.bot := RegOpen.ext (by simpa using h)
  have h2 := map_inf f U V
  rw [this, hU, hV, map_bot] at h2
  exact Bool.false_ne_true h2

end hom

/-- For every point `f` and finite set `I` of regular open sets there is a regular open set `U`
with `f U` such that every `g` with `g U` agrees with `f` on `I`. -/
theorem exists_basic_agree (f : RegularOpenStone Q) (I : Finset (RegOpen Q)) :
    ∃ U : RegOpen Q, f.val U = true ∧ ∀ g : RegularOpenStone Q, g.val U = true →
      ∀ a ∈ I, g.val a = f.val a := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨RegOpen.top, map_top f, by simp⟩
  | insert a I _ ih =>
    obtain ⟨U, hfU, hU⟩ := ih
    let V : RegOpen Q := if f.val a then a else a.compl
    have hfV : f.val V = true := by
      by_cases ha : f.val a <;> simp [V, ha]
    refine ⟨U.inf V, by simp [hfU, hfV], fun g hg b hb ↦ ?_⟩
    simp only [map_inf, Bool.and_eq_true] at hg
    rcases Finset.mem_insert.1 hb with rfl | hb
    · by_cases ha : f.val b
      · simpa [V, ha] using hg.2
      · simp only [V, ha] at hg
        simpa only [ha, Bool.false_eq_true, ↓reduceIte, map_compl, Bool.not_eq_eq_eq_not,
            Bool.not_true] using hg.2
    · exact hU g hg.1 b hb

/-- The basic clopen sets form a base: every open set is a union of basic sets. -/
theorem exists_basic_subset {W : Set (RegularOpenStone Q)} (hW : IsOpen W)
    {f : RegularOpenStone Q} (hf : f ∈ W) : ∃ U : RegOpen Q, f ∈ basic U ∧ basic U ⊆ W := by
  obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hW' f.val hf
  obtain ⟨U, hfU, hU⟩ := exists_basic_agree f I
  refine ⟨U, hfU, fun g hg ↦ hIu fun a ha ↦ ?_⟩
  rw [hU g hg a ha]
  exact (hu a ha).2

/-- The filter of supersets of dense open sets. -/
def denseOpenFilter (Q : Type*) [TopologicalSpace Q] : Filter Q where
  sets := {S | ∃ D, IsOpen D ∧ Dense D ∧ D ⊆ S}
  univ_sets := ⟨univ, isOpen_univ, dense_univ, subset_rfl⟩
  sets_of_superset := fun ⟨D, hD, hD', hDS⟩ hST ↦ ⟨D, hD, hD', hDS.trans hST⟩
  inter_sets := fun ⟨D, hD, hD', hDS⟩ ⟨E, hE, hE', hET⟩ ↦
    ⟨D ∩ E, hD.inter hE, hD'.inter_of_isOpen_left hE' hD, inter_subset_inter hDS hET⟩

/-- A filter whose members all meet every dense open set gives a point of the Stone space that
contains every regular open member of the filter. -/
theorem exists_of_filter (F : Filter Q)
    (hF : ∀ A ∈ F, ∀ D : Set Q, IsOpen D → Dense D → (A ∩ D).Nonempty) :
    ∃ f : RegularOpenStone Q, ∀ U : RegOpen Q, U.val ∈ F → f.val U = true := by
  classical
  have hne : NeBot (F ⊓ denseOpenFilter Q) := by
    refine Filter.inf_neBot_iff.2 fun A hA S ⟨D, hD, hD', hDS⟩ ↦ ?_
    exact (hF A hA D hD hD').mono (inter_subset_inter_right _ hDS)
  let u := Ultrafilter.of (F ⊓ denseOpenFilter Q)
  have hu : ∀ S ∈ denseOpenFilter Q, S ∈ u := fun S hS ↦
    Ultrafilter.of_le _ (mem_inf_of_right hS)
  let f : RegOpen Q → Bool := fun U ↦ decide (U.val ∈ u)
  have hhom : IsBoolHom f := by
    refine ⟨decide_eq_true univ_mem, fun U V ↦ ?_, fun U ↦ ?_⟩
    · have hi : U.val ∩ V.val ∈ u ↔ U.val ∈ u ∧ V.val ∈ u :=
        Filter.inter_mem_iff (f := (u : Filter Q))
      change decide (U.val ∩ V.val ∈ u) = (decide (U.val ∈ u) && decide (V.val ∈ u))
      by_cases hU : U.val ∈ u <;> by_cases hV : V.val ∈ u <;> simp [hi, hU, hV]
    · have hunion : U.val ∪ U.compl.val ∈ u :=
        hu _ ⟨_, U.isOpen.union U.compl.isOpen, U.dense_union_compl, subset_rfl⟩
      have hnot : ¬ (U.val ∈ u ∧ U.compl.val ∈ u) := by
        rintro ⟨h1, h2⟩
        have := u.inter_mem h1 h2
        rw [U.disjoint_compl.inter_eq] at this
        exact u.empty_notMem this
      rcases (Ultrafilter.union_mem_iff (f := u)).1 hunion with h | h
      · have : U.compl.val ∉ u := fun h' ↦ hnot ⟨h, h'⟩
        change decide (U.compl.val ∈ u) = !decide (U.val ∈ u)
        simp only [h, this, decide_true, decide_false, Bool.not_true]
      · have : U.val ∉ u := fun h' ↦ hnot ⟨h', h⟩
        change decide (U.compl.val ∈ u) = !decide (U.val ∈ u)
        simp only [h, this, decide_true, decide_false, Bool.not_false]
  refine ⟨⟨f, hhom⟩, fun U hU ↦ ?_⟩
  simpa [f] using Ultrafilter.of_le _ (mem_inf_of_left hU)

/-- Every nonempty regular open set lies in some point of the Stone space. -/
theorem exists_of_nonempty {U : RegOpen Q} (hU : U.val.Nonempty) :
    ∃ f : RegularOpenStone Q, f.val U = true := by
  obtain ⟨f, hf⟩ := exists_of_filter (𝓟 U.val) fun A hA D hD hD' ↦
    ((dense_iff_inter_open.1 hD') U.val U.isOpen hU).mono
      fun x (hx : x ∈ U.val ∩ D) ↦ ⟨hA hx.1, hx.2⟩
  exact ⟨f, hf U (mem_principal_self _)⟩

/-- The Stone space of the regular open algebra is extremally disconnected. -/
instance : ExtremallyDisconnected (RegularOpenStone Q) where
  open_closure W hW := by
    let A : Set Q := ⋃ (U : RegOpen Q) (_ : basic U ⊆ W), U.val
    have hA : IsOpen A := isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦ U.isOpen
    let M : RegOpen Q := RegOpen.reg A
    suffices h : closure W = basic M by rw [h]; exact (isClopen_basic M).isOpen
    refine subset_antisymm (closure_minimal (fun f hf ↦ ?_) (isClopen_basic M).isClosed)
      (fun f hfM ↦ ?_)
    · obtain ⟨U, hfU, hUW⟩ := exists_basic_subset hW hf
      have hUA : U.val ⊆ A :=
        subset_iUnion₂ (s := fun (U : RegOpen Q) (_ : basic U ⊆ W) ↦ U.val) U hUW
      exact map_mono f (hUA.trans (RegOpen.subset_reg hA)) hfU
    · by_contra hf
      obtain ⟨o, ho, hfo, hoW⟩ : ∃ o, IsOpen o ∧ f ∈ o ∧ o ∩ W = ∅ := by
        simpa [mem_closure_iff, not_nonempty_iff_eq_empty] using hf
      obtain ⟨V, hfV, hVo⟩ := exists_basic_subset ho hfo
      have hVA : Disjoint V.val A := by
        refine disjoint_iUnion₂_right.2 fun U hUW ↦ ?_
        rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
        intro hne
        obtain ⟨g, hg⟩ := exists_of_nonempty (U := V.inf U) hne
        simp only [map_inf, Bool.and_eq_true] at hg
        have : g ∈ o ∩ W := ⟨hVo hg.1, hUW hg.2⟩
        rw [hoW] at this
        exact this
      have hVM : Disjoint V.val M.val :=
        (hVA.closure_right V.isOpen).mono_right interior_subset
      exact (nonempty_of_map f hfV hfM).ne_empty hVM.inter_eq

end RegularOpenStone

end TopologyByExample.OpenProblems.Solutions.TbeOp0265

end
end
end _Consolidated_008
