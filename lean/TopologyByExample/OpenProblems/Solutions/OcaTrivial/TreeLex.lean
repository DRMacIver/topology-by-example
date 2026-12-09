/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Basic

/-!
# A Baire measurable selector for closed subsets of `P(ℕ) × P(ℕ)`

For a closed set `Z ⊆ P(ℕ) × P(ℕ)` we define `Tree.lex Z X`, the lexicographically least element
of the section `{Y | (X, Y) ∈ Z}` (when the section is nonempty), by choosing its bits greedily:
the bit at `i` is `0` exactly when some element of the section has the bits chosen so far and
omits `i`. We prove:

* `Tree.lex_mem`: if the section at `X` is nonempty, then `(X, lex Z X) ∈ Z`;
* `Tree.baireMeasurableSet_mem_lex`: for a continuous `e : W → P(ℕ)` each set
  `{w | k ∈ lex Z (e w)}` is Baire measurable (it is a countable Boolean combination of
  projections of closed subsets of the compact space `P(ℕ) × P(ℕ)`, which are closed);
* `Tree.baireMeasurableSet_preimage_of_mem`: a map into `P(ℕ)` all of whose membership sets are
  Baire measurable has Baire measurable preimages of open sets.

This selector takes the place of the Jankov–von Neumann uniformization theorem in the proof of
I. Farah, *Biba's trick, with applications*, arXiv:2412.09716 (preprint), Lemma 3.4
(Veličković's argument), as applied in B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms
between reduced products*, arXiv:2307.06731 (preprint). The replacement (possible because the
guessing sets are closed here) and the greedy coding are our own; they are not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace Tree

/-! ### Cylinders below a bound -/

/-- Membership in a cylinder on `Iio m`. -/
lemma mem_cyl_Iio {m : ℕ} {Y t : Set ℕ} : Y ∈ cyl (Iio m) t ↔ ∀ k < m, (k ∈ Y ↔ k ∈ t) := by
  simp only [cyl, mem_ofPred_eq, Set.ext_iff, mem_inter_iff, mem_Iio]
  exact forall_congr' fun k => by by_cases hk : k < m <;> simp [hk]

/-- Every open neighbourhood of `X` contains all sets agreeing with `X` below some bound. -/
lemma exists_cyl_Iio_subset {U : Set (Set ℕ)} (hU : IsOpen U) {X : Set ℕ} (hX : X ∈ U) :
    ∃ m, ∀ Y : Set ℕ, (∀ k < m, (k ∈ Y ↔ k ∈ X)) → Y ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hV (chi X) hX
  refine ⟨I.sup id + 1, fun Y hY => hsub fun a ha => ?_⟩
  have ha' : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
  have hchi : chi Y a = chi X a := by
    rw [Bool.eq_iff_iff, chi_eq_true, chi_eq_true]
    exact hY a ha'
  change chi Y a ∈ u a
  rw [hchi]
  exact (hu a ha).2

/-! ### The greedy selector -/

variable (Z : Set (Set ℕ × Set ℕ))

/-- Some element of the section of `Z` at `X` agrees with `t` below `i + 1`. -/
def LexOK (i : ℕ) (t : Finset ℕ) (X : Set ℕ) : Prop :=
  ∃ Y, (X, Y) ∈ Z ∧ Y ∈ cyl (Iio (i + 1)) (t : Set ℕ)

open Classical in
/-- The greedily chosen bits below `i`, as a finite set. -/
def lexPre (X : Set ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | i + 1 => if LexOK Z i (lexPre X i) X then lexPre X i else insert i (lexPre X i)

/-- The lexicographically least element of the section of `Z` at `X` (when it is nonempty). -/
def lex (X : Set ℕ) : Set ℕ := {k | k ∈ lexPre Z X (k + 1)}

variable {Z}

/-- No bits are chosen below `0`. -/
lemma lexPre_zero (X : Set ℕ) : lexPre Z X 0 = ∅ := rfl

open Classical in
/-- The greedy step. -/
lemma lexPre_succ (X : Set ℕ) (i : ℕ) : lexPre Z X (i + 1) =
    if LexOK Z i (lexPre Z X i) X then lexPre Z X i else insert i (lexPre Z X i) := rfl

/-- The bits chosen below `i` are below `i`. -/
lemma lt_of_mem_lexPre {X : Set ℕ} : ∀ {i k : ℕ}, k ∈ lexPre Z X i → k < i
  | 0, k, h => by simp [lexPre_zero] at h
  | i + 1, k, h => by
    classical
    rw [lexPre_succ] at h
    split_ifs at h
    · exact (lt_of_mem_lexPre h).trans (Nat.lt_succ_self i)
    · rcases Finset.mem_insert.1 h with rfl | h
      · exact Nat.lt_succ_self _
      · exact (lt_of_mem_lexPre h).trans (Nat.lt_succ_self i)

/-- One greedy step does not change the bits below `i`. -/
lemma mem_lexPre_succ_iff {X : Set ℕ} {i k : ℕ} (hk : k < i) :
    k ∈ lexPre Z X (i + 1) ↔ k ∈ lexPre Z X i := by
  classical
  rw [lexPre_succ]
  split_ifs
  · exact Iff.rfl
  · rw [Finset.mem_insert]
    exact ⟨fun h => h.resolve_left (by omega), Or.inr⟩

/-- Later greedy steps do not change the bits below `i`. -/
lemma mem_lexPre_iff_of_le {X : Set ℕ} {i j k : ℕ} (hij : i ≤ j) (hk : k < i) :
    k ∈ lexPre Z X j ↔ k ∈ lexPre Z X i := by
  induction j, hij using Nat.le_induction with
  | base => exact Iff.rfl
  | succ j hij ih => exact (mem_lexPre_succ_iff (by omega)).trans ih

/-- `lex Z X` agrees with the greedy prefix below `i`. -/
lemma mem_lex_iff {X : Set ℕ} {i k : ℕ} (hk : k < i) : k ∈ lex Z X ↔ k ∈ lexPre Z X i :=
  (mem_lexPre_iff_of_le (by omega) (Nat.lt_succ_self k)).symm

/-- The invariant of the greedy choice: some element of a nonempty section agrees with the bits
chosen so far. -/
lemma exists_agree_lexPre {X Y₀ : Set ℕ} (hY₀ : (X, Y₀) ∈ Z) :
    ∀ i, ∃ Y, (X, Y) ∈ Z ∧ ∀ k < i, (k ∈ Y ↔ k ∈ lexPre Z X i)
  | 0 => ⟨Y₀, hY₀, fun k hk => absurd hk (Nat.not_lt_zero k)⟩
  | i + 1 => by
    classical
    obtain ⟨Y, hY, hYi⟩ := exists_agree_lexPre hY₀ i
    by_cases hok : LexOK Z i (lexPre Z X i) X
    · obtain ⟨Y', hY', hY'c⟩ := hok
      refine ⟨Y', hY', fun k hk => ?_⟩
      rw [lexPre_succ, ite_eq_left ⟨Y', hY', hY'c⟩]
      exact mem_cyl_Iio.1 hY'c k hk
    · have hiY : i ∈ Y := by
        by_contra hiY
        refine hok ⟨Y, hY, mem_cyl_Iio.2 fun k hk => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
        · exact hYi k hk
        · simp only [Finset.mem_coe]
          exact iff_of_false hiY fun h => (lt_irrefl _ (lt_of_mem_lexPre h))
      refine ⟨Y, hY, fun k hk => ?_⟩
      rw [lexPre_succ, ite_eq_right hok, Finset.mem_insert]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · rw [hYi k hk]
        exact ⟨Or.inr, fun h => h.resolve_left (by omega)⟩
      · exact iff_of_true hiY (Or.inl rfl)

/-- **The selector selects.** If the section of the closed set `Z` at `X` is nonempty, then
`lex Z X` lies in it. -/
theorem lex_mem (hZ : IsClosed Z) {X Y₀ : Set ℕ} (hY₀ : (X, Y₀) ∈ Z) : (X, lex Z X) ∈ Z := by
  by_contra hnot
  have hopen : IsOpen {Y : Set ℕ | (X, Y) ∉ Z} :=
    (hZ.preimage (continuous_const.prodMk continuous_id)).isOpen_compl
  obtain ⟨m, hm⟩ := exists_cyl_Iio_subset hopen (show (X, lex Z X) ∉ Z from hnot)
  obtain ⟨Y, hY, hYm⟩ := exists_agree_lexPre hY₀ m
  exact hm Y (fun k hk => (hYm k hk).trans (mem_lex_iff hk).symm) hY

/-! ### Baire measurability of the selector -/

/-- The sets `{X | LexOK Z i t X}` are closed: they are projections of closed subsets of a
compact space. -/
lemma isClosed_lexOK (hZ : IsClosed Z) (i : ℕ) (t : Finset ℕ) : IsClosed {X | LexOK Z i t X} := by
  have hc : IsClosed (Z ∩ Prod.snd ⁻¹' cyl (Iio (i + 1)) (t : Set ℕ)) :=
    hZ.inter ((isClopen_cyl (finite_Iio _) _).isClosed.preimage continuous_snd)
  have heq : {X | LexOK Z i t X} =
      Prod.fst '' (Z ∩ Prod.snd ⁻¹' cyl (Iio (i + 1)) (t : Set ℕ)) := by
    ext X
    constructor
    · rintro ⟨Y, hY, hYc⟩
      exact ⟨(X, Y), ⟨hY, hYc⟩, rfl⟩
    · rintro ⟨⟨X', Y⟩, ⟨hY, hYc⟩, rfl⟩
      exact ⟨Y, hY, hYc⟩
  rw [heq]
  exact (hc.isCompact.image continuous_fst).isClosed

variable {W : Type*} [TopologicalSpace W]

/-- A set given by a constant proposition is Baire measurable. -/
lemma baireMeasurableSet_const (p : Prop) : BaireMeasurableSet {_w : W | p} := by
  by_cases hp : p
  · simpa [hp] using (isOpen_univ (X := W)).baireMeasurableSet
  · simpa [hp] using (isOpen_empty (X := W)).baireMeasurableSet

/-- Closed sets are Baire measurable. -/
lemma baireMeasurableSet_of_isClosed {s : Set W} (hs : IsClosed s) : BaireMeasurableSet s :=
  hs.isOpen_compl.baireMeasurableSet.of_compl

/-- The greedy prefixes are Baire measurable along a continuous map. -/
lemma baireMeasurableSet_lexPre_eq (hZ : IsClosed Z) {e : W → Set ℕ} (he : Continuous e) :
    ∀ (i : ℕ) (t : Finset ℕ), BaireMeasurableSet {w | lexPre Z (e w) i = t}
  | 0, t => by simpa [lexPre_zero] using baireMeasurableSet_const (W := W) (∅ = t)
  | i + 1, t => by
    classical
    have heq : {w | lexPre Z (e w) (i + 1) = t} = ⋃ s : Finset ℕ,
        {w | lexPre Z (e w) i = s} ∩ (({w | LexOK Z i s (e w)} ∩ {_w | s = t}) ∪
          ({w | ¬ LexOK Z i s (e w)} ∩ {_w | insert i s = t})) := by
      ext w
      simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_union]
      constructor
      · intro h
        refine ⟨_, rfl, ?_⟩
        rw [lexPre_succ] at h
        split_ifs at h with hok
        · exact Or.inl ⟨hok, h⟩
        · exact Or.inr ⟨hok, h⟩
      · rintro ⟨s, rfl, h⟩
        rw [lexPre_succ]
        rcases h with ⟨hok, h⟩ | ⟨hok, h⟩
        · rw [ite_eq_left hok, h]
        · rw [ite_eq_right hok, h]
    rw [heq]
    refine BaireMeasurableSet.iUnion fun s => (baireMeasurableSet_lexPre_eq hZ he i s).inter ?_
    have hc : BaireMeasurableSet {w | LexOK Z i s (e w)} :=
      baireMeasurableSet_of_isClosed ((isClosed_lexOK hZ i s).preimage he)
    exact (hc.inter (baireMeasurableSet_const _)).union
      (hc.compl.inter (baireMeasurableSet_const _))

/-- **Measurability of the selector.** Along a continuous map `e`, each membership set of
`lex Z` is Baire measurable. -/
theorem baireMeasurableSet_mem_lex (hZ : IsClosed Z) {e : W → Set ℕ} (he : Continuous e)
    (k : ℕ) : BaireMeasurableSet {w | k ∈ lex Z (e w)} := by
  have heq : {w | k ∈ lex Z (e w)} =
      ⋃ t : Finset ℕ, {w | lexPre Z (e w) (k + 1) = t} ∩ {_w | k ∈ t} := by
    ext w
    simp only [lex, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    exact ⟨fun h => ⟨_, rfl, h⟩, fun ⟨t, ht, h⟩ => ht ▸ h⟩
  rw [heq]
  exact BaireMeasurableSet.iUnion fun t =>
    (baireMeasurableSet_lexPre_eq hZ he _ t).inter (baireMeasurableSet_const _)

/-- A map into `P(ℕ)` whose membership sets are Baire measurable has Baire measurable preimages
of open sets. -/
theorem baireMeasurableSet_preimage_of_mem {g : W → Set ℕ}
    (hg : ∀ k, BaireMeasurableSet {w | k ∈ g w}) {V : Set (Set ℕ)} (hV : IsOpen V) :
    BaireMeasurableSet {w | g w ∈ V} := by
  classical
  have hcyl : ∀ (m : ℕ) (t : Finset ℕ),
      BaireMeasurableSet {w | g w ∈ cyl (Iio m) (t : Set ℕ)} := by
    intro m t
    have heq : {w | g w ∈ cyl (Iio m) (t : Set ℕ)} =
        ⋂ k : ℕ, {w | k < m → (k ∈ g w ↔ k ∈ t)} := by
      ext w
      simp only [mem_ofPred_eq, mem_iInter, mem_cyl_Iio, Finset.mem_coe]
    rw [heq]
    refine BaireMeasurableSet.iInter fun k => ?_
    by_cases hk : k < m
    · by_cases hkt : k ∈ t
      · simpa [hk, hkt] using hg k
      · simp only [hk, hkt, true_implies, iff_false]
        exact (hg k).compl
    · simpa [hk] using baireMeasurableSet_const (W := W) True
  have heq : {w | g w ∈ V} = ⋃ p : ℕ × Finset ℕ,
      ⋃ (_ : cyl (Iio p.1) (p.2 : Set ℕ) ⊆ V), {w | g w ∈ cyl (Iio p.1) (p.2 : Set ℕ)} := by
    ext w
    simp only [mem_ofPred_eq, mem_iUnion]
    constructor
    · intro hw
      obtain ⟨m, hm⟩ := exists_cyl_Iio_subset hV hw
      set t : Finset ℕ := (Finset.range m).filter (· ∈ g w)
      have ht : ∀ k < m, (k ∈ (t : Set ℕ) ↔ k ∈ g w) := by
        intro k hk
        simp [t, hk]
      refine ⟨(m, t), fun Y hY => hm Y fun k hk => ?_, mem_cyl_Iio.2 fun k hk => (ht k hk).symm⟩
      exact (mem_cyl_Iio.1 hY k hk).trans (ht k hk)
    · rintro ⟨p, hp, hw⟩
      exact hp hw
  rw [heq]
  exact BaireMeasurableSet.iUnion fun p => BaireMeasurableSet.iUnion fun _ => hcyl p.1 p.2

end Tree

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
