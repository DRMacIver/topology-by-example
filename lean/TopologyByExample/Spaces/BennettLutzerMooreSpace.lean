/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Data.Finset.Basic
public import Mathlib.Order.Zorn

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
  exact absurd hy (by simp)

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
    · simp [limit_mem_basicNbhd]
    · intro z hz
      have hnot : z ∉ basicNbhd y m := fun h => hm h hz
      simp [hnot]
  | iso k d S =>
    classical
    refine ⟨fun z => if z = Space.iso k d S then 0 else 1,
      continuous_if_clopen (isClopen_singleton_iso k d S), ?_, ?_⟩
    · simp
    · intro z hz
      have hne : z ≠ Space.iso k d S := fun h => hxs (h ▸ hz)
      simp [hne]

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
    simp [clopenIndicator]
  · convert hA.2 using 1
    ext z
    simp [clopenIndicator]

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
  simp [clopenIndicator]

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
      simp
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
