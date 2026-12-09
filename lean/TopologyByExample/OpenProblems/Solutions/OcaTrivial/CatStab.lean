/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.CatBasic

/-!
# Stabilization: from liftings on comeagre sets to liftings on all of `P(A)`

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` this file proves:

* `mem_Jcont_of_relComeager` (Step D(e)): if a continuous `G` agrees with `Φ` modulo finite
  sets on a relatively comeagre subset of a nonempty clopen piece `Cyl A d t` of `P(A)`, then
  `Φ` has a continuous lifting on all of `P(A)`;
* `mem_Jsigma_of_baireMeasurable` (Step D(f)): if countably many Baire measurable functions on
  `P(A)` together lift `Φ` on `P(A)` (each subset of `A` is lifted by one of them), then
  countably many continuous functions do;
* `continuousOn_residual_of_baireMeasurable`: a Baire measurable map into a second-countable
  space is continuous on a comeagre set.

Both stabilization results use the same even/odd trick: the comeagre set contains every member of
the piece following fixed patterns `s n` on infinitely many intervals `[a n, a (n + 1))`
(`exists_blocks_of_relComeager`); the subsets of the union `A0` of the even intervals are padded
with the odd patterns (and vice versa), and the two halves of the lifting are glued.

The argument follows B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*,
arXiv:2412.09716 (preprint). Working directly on the clopen piece rather than translating it to
all of `P(A)`, and using continuous instead of Borel functions in the definition of `Jsigma`,
are our own simplifications; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Small Boolean lemmas -/

/-- Adding a finite set is a finite modification. -/
lemma almostEq_union_finite {X F : Set ℕ} (hF : F.Finite) : X ∪ F =* X :=
  hF.subset fun m hm => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hm
    tauto

/-- Removing a finite set is a finite modification. -/
lemma almostEq_diff_finite {X F : Set ℕ} (hF : F.Finite) : X \ F =* X :=
  hF.subset fun m hm => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hm
    tauto

/-- A lifted endomorphism respects almost equality. -/
lemma LiftedHom.congr {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {X Y : Set ℕ} (h : X =* Y) :
    Φ X =* Φ Y := by
  have key : ∀ X Y : Set ℕ, (X \ Y).Finite → Φ X =* Φ (X ∩ Y) := by
    intro X Y hXY
    have h1 : Φ X =* Φ (X ∩ Y) ∪ Φ (X \ Y) := by
      simpa [inter_union_sdiff] using hΦ.union (X ∩ Y) (X \ Y)
    exact h1.trans (almostEq_union_finite (hΦ.finite _ hXY))
  rw [almostEq_iff] at h
  have h2 := key Y X h.2
  rw [inter_comm] at h2
  exact (key X Y h.1).trans h2.symm

/-- Gluing two halves of a lifting. -/
lemma LiftedHom.glue {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A0 A1 B X0 X1 g0 g1 : Set ℕ}
    (h0 : g0 =* Φ X0) (h1 : g1 =* Φ X1) (he0 : X0 ∩ A0 =* B ∩ A0) (he1 : X1 ∩ A1 =* B ∩ A1)
    (hB : B ⊆ A0 ∪ A1) : (g0 ∩ Φ A0) ∪ (g1 ∩ Φ A1) =* Φ B := by
  have k0 : g0 ∩ Φ A0 =* Φ (B ∩ A0) :=
    ((h0.inter (AlmostEq.refl _)).trans (hΦ.inter X0 A0).symm).trans (hΦ.congr he0)
  have k1 : g1 ∩ Φ A1 =* Φ (B ∩ A1) :=
    ((h1.inter (AlmostEq.refl _)).trans (hΦ.inter X1 A1).symm).trans (hΦ.congr he1)
  have hB' : B ∩ A0 ∪ B ∩ A1 = B := by
    rw [← inter_union_distrib_left, inter_eq_left.2 hB]
  have k2 := (hΦ.union (B ∩ A0) (B ∩ A1)).symm
  rw [hB'] at k2
  exact (k0.union k1).trans k2

/-! ### The even/odd padding -/

/-- Padding a set `Y` that avoids the `Q`-intervals with the `Q`-patterns and with `t ∩ d`
gives a member of `Cyl A d t` following the patterns on every `Q`-interval, and changes the
trace on any set avoiding the `Q`-intervals only inside `d`. -/
lemma pad_spec {A d t : Set ℕ} (hd : d.Finite) (htA : t ∩ d ⊆ A) {a : ℕ → ℕ}
    (ha : StrictMono a) (hda : d ⊆ Iio (a 0)) {s : ℕ → Set ℕ}
    (hsA : ∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) (Q : ℕ → Prop) {Y P : Set ℕ} (hYA : Y ⊆ A)
    (hYd : ∀ m ∈ Y, m ∉ d) (hYQ : ∀ m ∈ Y, ∀ n, Q n → m ∉ Ico (a n) (a (n + 1)))
    (hPQ : ∀ m ∈ P, ∀ n, Q n → m ∉ Ico (a n) (a (n + 1))) :
    Y ∪ {m | ∃ k, Q k ∧ m ∈ s k} ∪ t ∩ d ∈ Cyl A d t ∧
      (∀ n, Q n → (Y ∪ {m | ∃ k, Q k ∧ m ∈ s k} ∪ t ∩ d) ∩ Ico (a n) (a (n + 1)) = s n) ∧
      (Y ∪ {m | ∃ k, Q k ∧ m ∈ s k} ∪ t ∩ d) ∩ P =* Y ∩ P := by
  have hlt : ∀ m ∈ d, ∀ n, m ∉ Ico (a n) (a (n + 1)) := fun m hm n hmn =>
    absurd (lt_of_lt_of_le (hda hm) (ha.monotone (Nat.zero_le n))) (not_lt.2 hmn.1)
  have huniq : ∀ m n k, m ∈ Ico (a n) (a (n + 1)) → m ∈ Ico (a k) (a (k + 1)) → n = k :=
    fun m n k h1 h2 => by_contra fun hnk =>
      Set.disjoint_left.1 (disjoint_Ico_of_strictMono ha hnk) h1 h2
  refine ⟨⟨union_subset (union_subset hYA fun m ⟨k, _, hm⟩ => (hsA k hm).1) htA, ?_⟩,
    fun n hn => ?_, ?_⟩
  · ext m
    simp only [mem_inter_iff, mem_union, mem_ofPred_eq]
    constructor
    · rintro ⟨(h | ⟨k, -, hk⟩) | h, hmd⟩
      · exact absurd hmd (hYd m h)
      · exact absurd (hsA k hk).2 (hlt m hmd k)
      · exact h
    · rintro ⟨hmt, hmd⟩
      exact ⟨Or.inr ⟨hmt, hmd⟩, hmd⟩
  · ext m
    simp only [mem_inter_iff, mem_union, mem_ofPred_eq]
    constructor
    · rintro ⟨(h | ⟨k, -, hk⟩) | h, hmn⟩
      · exact absurd hmn (hYQ m h n hn)
      · rwa [huniq m n k hmn (hsA k hk).2]
      · exact absurd hmn (hlt m h.2 n)
    · intro hm
      exact ⟨Or.inl (Or.inr ⟨n, hn, hm⟩), (hsA n hm).2⟩
  · refine hd.subset fun m hm => ?_
    simp only [symmDiff_def, mem_union, Set.mem_sdiff, mem_inter_iff, mem_ofPred_eq] at hm
    rcases hm with ⟨⟨(h | ⟨k, hk, hmk⟩) | h, hmP⟩, hn⟩ | ⟨⟨hmY, hmP⟩, hn⟩
    · exact absurd ⟨h, hmP⟩ hn
    · exact absurd (hsA k hmk).2 (hPQ m hmP k hk)
    · exact h.2
    · exact absurd ⟨Or.inl (Or.inl hmY), hmP⟩ hn

/-- The union of the even intervals `[a n, a (n + 1))`. -/
def evenBlocks (a : ℕ → ℕ) : Set ℕ := {m | ∃ n, Even n ∧ m ∈ Ico (a n) (a (n + 1))}

/-- The even/odd padding applied to both halves. With `A0 := A ∩ evenBlocks a` and
`A1 := A \ evenBlocks a`, the maps `f0 X := (X ∩ A0) ∪ C1 ∪ (t ∩ d)` and
`f1 X := (X ∩ A1 \ d) ∪ C0 ∪ (t ∩ d)`, with `C0`, `C1` the unions of the even and odd patterns,
land in `Cyl A d t`, follow the patterns on all odd (resp. even) intervals, and recover the trace
of `X` on `A0` (resp. `A1`) modulo finite sets. -/
lemma pad_both {A d t : Set ℕ} (hd : d.Finite) (htA : t ∩ d ⊆ A) {a : ℕ → ℕ}
    (ha : StrictMono a) (hda : d ⊆ Iio (a 0)) {s : ℕ → Set ℕ}
    (hsA : ∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) (X : Set ℕ) :
    let A0 := A ∩ evenBlocks a
    let A1 := A \ evenBlocks a
    let C0 := {m | ∃ k, Even k ∧ m ∈ s k}
    let C1 := {m | ∃ k, ¬ Even k ∧ m ∈ s k}
    (X ∩ A0 ∪ C1 ∪ t ∩ d ∈ Cyl A d t ∧
      (∀ n, ¬ Even n → (X ∩ A0 ∪ C1 ∪ t ∩ d) ∩ Ico (a n) (a (n + 1)) = s n) ∧
      (X ∩ A0 ∪ C1 ∪ t ∩ d) ∩ A0 =* X ∩ A0) ∧
    ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d ∈ Cyl A d t ∧
      (∀ n, Even n → ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d) ∩ Ico (a n) (a (n + 1)) = s n) ∧
      ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d) ∩ A1 =* X ∩ A1) := by
  intro A0 A1 C0 C1
  have huniq : ∀ m n k, m ∈ Ico (a n) (a (n + 1)) → m ∈ Ico (a k) (a (k + 1)) → n = k :=
    fun m n k h1 h2 => by_contra fun hnk =>
      Set.disjoint_left.1 (disjoint_Ico_of_strictMono ha hnk) h1 h2
  have hA0 : ∀ m ∈ A0, ∀ n, ¬ Even n → m ∉ Ico (a n) (a (n + 1)) := by
    rintro m ⟨-, k, hk, hmk⟩ n hn hmn
    exact hn (huniq m k n hmk hmn ▸ hk)
  have hA1 : ∀ m ∈ A1, ∀ n, Even n → m ∉ Ico (a n) (a (n + 1)) :=
    fun m hm n hn hmn => hm.2 ⟨n, hn, hmn⟩
  have hA0d : ∀ m ∈ A0, m ∉ d := by
    rintro m ⟨-, k, -, hmk⟩ hmd
    exact absurd (lt_of_lt_of_le (hda hmd) (ha.monotone (Nat.zero_le k))) (not_lt.2 hmk.1)
  obtain ⟨h0c, h0m, h0e⟩ := pad_spec hd htA ha hda hsA (fun n => ¬ Even n) (Y := X ∩ A0)
    (P := A0) (inter_subset_right.trans inter_subset_left) (fun m hm => hA0d m hm.2)
    (fun m hm => hA0 m hm.2) hA0
  obtain ⟨h1c, h1m, h1e⟩ := pad_spec hd htA ha hda hsA Even (Y := (X ∩ A1) \ d) (P := A1)
    (sdiff_subset.trans (inter_subset_right.trans sdiff_subset)) (fun m hm => hm.2)
    (fun m hm => hA1 m hm.1.2) hA1
  refine ⟨⟨h0c, h0m, ?_⟩, ⟨h1c, h1m, ?_⟩⟩
  · rwa [inter_assoc, inter_self] at h0e
  · refine h1e.trans ?_
    have : (X ∩ A1) \ d ∩ A1 = (X ∩ A1) \ d := inter_eq_left.2 (sdiff_subset.trans
      inter_subset_right)
    rw [this]
    exact almostEq_diff_finite hd

/-- There are arbitrarily large odd numbers. -/
lemma exists_ge_odd (N : ℕ) : ∃ n ≥ N, ¬ Even n :=
  ⟨2 * N + 1, by omega, by simp⟩

/-- There are arbitrarily large even numbers. -/
lemma exists_ge_even (N : ℕ) : ∃ n ≥ N, Even n := ⟨2 * N, by omega, even_two_mul N⟩

/-- A subset of `A` is covered by `A ∩ E` and `A \ E`. -/
lemma subset_A0_union_A1 {A B E : Set ℕ} (hB : B ⊆ A) : B ⊆ A ∩ E ∪ A \ E := by
  rwa [inter_union_sdiff]

/-- The first padding map is continuous. -/
lemma continuous_pad (A0 C D : Set ℕ) : Continuous fun X : Set ℕ => X ∩ A0 ∪ C ∪ D :=
  (continuous_union_const D).comp ((continuous_union_const C).comp (continuous_inter_const A0))

/-- The second padding map is continuous. -/
lemma continuous_pad' (A1 d C D : Set ℕ) : Continuous fun X : Set ℕ => (X ∩ A1) \ d ∪ C ∪ D :=
  (continuous_union_const D).comp ((continuous_union_const C).comp
    ((continuous_diff_const d).comp (continuous_inter_const A1)))

/-! ### Stabilization -/

/-- **Step D(e), stabilization.** If a continuous `G` agrees with the lifted endomorphism `Φ`
modulo finite sets on a relatively comeagre subset of a nonempty clopen piece `Cyl A d t` of
`P(A)`, then `Φ` has a continuous lifting on `P(A)`. -/
theorem mem_Jcont_of_relComeager {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A d t : Set ℕ}
    (hd : d.Finite) (htA : t ∩ d ⊆ A) {G : Set ℕ → Set ℕ} (hG : Continuous G)
    (hT : RelComeager (Cyl A d t) {X | G X =* Φ X}) : A ∈ Jcont Φ := by
  obtain ⟨a, ha, hda, s, hsA, hC⟩ := exists_blocks_of_relComeager hd hT
  set A0 := A ∩ evenBlocks a
  set A1 := A \ evenBlocks a
  set C0 := {m | ∃ k, Even k ∧ m ∈ s k}
  set C1 := {m | ∃ k, ¬ Even k ∧ m ∈ s k}
  refine ⟨fun X => G (X ∩ A0 ∪ C1 ∪ t ∩ d) ∩ Φ A0 ∪ G ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d) ∩ Φ A1,
    ?_, fun B hB => ?_⟩
  · exact continuous_union.comp
      (((continuous_inter_const _).comp (hG.comp (continuous_pad _ _ _))).prodMk
        ((continuous_inter_const _).comp (hG.comp (continuous_pad' _ _ _ _))))
  · obtain ⟨⟨h0c, h0m, h0e⟩, ⟨h1c, h1m, h1e⟩⟩ := pad_both hd htA ha hda hsA B
    have hG0 : G (B ∩ A0 ∪ C1 ∪ t ∩ d) =* Φ (B ∩ A0 ∪ C1 ∪ t ∩ d) := hC _ h0c fun N => by
      obtain ⟨n, hn, hne⟩ := exists_ge_odd N
      exact ⟨n, hn, h0m n hne⟩
    have hG1 : G ((B ∩ A1) \ d ∪ C0 ∪ t ∩ d) =* Φ ((B ∩ A1) \ d ∪ C0 ∪ t ∩ d) :=
      hC _ h1c fun N => by
        obtain ⟨n, hn, hne⟩ := exists_ge_even N
        exact ⟨n, hn, h1m n hne⟩
    exact hΦ.glue hG0 hG1 h0e h1e (subset_A0_union_A1 hB)

/-- A Baire measurable map into a second-countable space is continuous on a comeagre set. -/
theorem continuousOn_residual_of_baireMeasurable {X Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] [SecondCountableTopology Z] {f : X → Z}
    (hf : ∀ V : Set Z, IsOpen V → BaireMeasurableSet (f ⁻¹' V)) :
    ∃ R ∈ residual X, ContinuousOn f R := by
  have : ∀ V : countableBasis Z, ∃ W : Set X, IsOpen W ∧ f ⁻¹' (V : Set Z) =ᵇ W := fun V =>
    (hf V (isOpen_of_mem_countableBasis V.property)).residualEq_isOpen
  choose W hWo hW using this
  have : Countable (countableBasis Z) := (countable_countableBasis Z).to_subtype
  refine ⟨⋂ V : countableBasis Z, {x | x ∈ f ⁻¹' (V : Set Z) ↔ x ∈ W V},
    countable_iInter_mem.2 fun V => by exact (hW V).mem_iff, ?_⟩
  rw [continuousOn_iff_continuous_domRestrict, (isBasis_countableBasis Z).continuous_iff]
  intro V hV
  convert (hWo ⟨V, hV⟩).preimage continuous_subtypeVal using 1
  ext x
  exact mem_iInter.1 x.property ⟨V, hV⟩

/-- **Step D(f).** If countably many functions `Θ k`, Baire measurable on `P(A)`, together lift
the lifted endomorphism `Φ` on `P(A)`, then countably many continuous functions do. -/
theorem mem_Jsigma_of_baireMeasurable {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A : Set ℕ}
    (Θ : ℕ → Set ℕ → Set ℕ)
    (hΘ : ∀ k, ∀ V : Set (Set ℕ), IsOpen V →
      BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V})
    (hcov : ∀ B ⊆ A, ∃ k, Θ k B =* Φ B) : A ∈ Jsigma Φ := by
  choose R hR hRc using fun k => continuousOn_residual_of_baireMeasurable (hΘ k)
  have hRall : (⋂ k, R k) ∈ residual (Cyl A ∅ ∅) := countable_iInter_mem.2 hR
  have hRel : RelComeager (Cyl A ∅ ∅) (Subtype.val '' ⋂ k, R k) := by
    unfold RelComeager
    filter_upwards [hRall] with x hx
    exact ⟨x, hx, rfl⟩
  obtain ⟨a, ha, hda, s, hsA, hC⟩ := exists_blocks_of_relComeager finite_empty hRel
  have htA : (∅ : Set ℕ) ∩ ∅ ⊆ A := by simp
  set A0 := A ∩ evenBlocks a
  set A1 := A \ evenBlocks a
  set C0 := {m | ∃ k, Even k ∧ m ∈ s k}
  set C1 := {m | ∃ k, ¬ Even k ∧ m ∈ s k}
  have hP := fun X => pad_both finite_empty htA ha hda hsA X
  -- the two padding maps, as maps into the piece, land in the comeagre set
  have hmem0 : ∀ X, (⟨X ∩ A0 ∪ C1 ∪ ∅ ∩ ∅, (hP X).1.1⟩ : Cyl A ∅ ∅) ∈ ⋂ k, R k := by
    intro X
    obtain ⟨y, hy, hyX⟩ := hC _ (hP X).1.1 fun N => by
      obtain ⟨n, hn, hne⟩ := exists_ge_odd N
      exact ⟨n, hn, (hP X).1.2.1 n hne⟩
    have : y = ⟨_, (hP X).1.1⟩ := Subtype.ext hyX
    exact this ▸ hy
  have hmem1 : ∀ X, (⟨(X ∩ A1) \ ∅ ∪ C0 ∪ ∅ ∩ ∅, (hP X).2.1⟩ : Cyl A ∅ ∅) ∈ ⋂ k, R k := by
    intro X
    obtain ⟨y, hy, hyX⟩ := hC _ (hP X).2.1 fun N => by
      obtain ⟨n, hn, hne⟩ := exists_ge_even N
      exact ⟨n, hn, (hP X).2.2.1 n hne⟩
    have : y = ⟨_, (hP X).2.1⟩ := Subtype.ext hyX
    exact this ▸ hy
  have hc0 : ∀ k, Continuous fun X => Θ k (X ∩ A0 ∪ C1 ∪ ∅ ∩ ∅) := fun k =>
    (hRc k).comp_continuous ((continuous_pad _ _ _).subtype_mk fun X => (hP X).1.1)
      fun X => mem_iInter.1 (hmem0 X) k
  have hc1 : ∀ k, Continuous fun X => Θ k ((X ∩ A1) \ ∅ ∪ C0 ∪ ∅ ∩ ∅) := fun k =>
    (hRc k).comp_continuous ((continuous_pad' _ _ _ _).subtype_mk fun X => (hP X).2.1)
      fun X => mem_iInter.1 (hmem1 X) k
  refine ⟨fun p X => Θ (Nat.unpair p).1 (X ∩ A0 ∪ C1 ∪ ∅ ∩ ∅) ∩ Φ A0 ∪
      Θ (Nat.unpair p).2 ((X ∩ A1) \ ∅ ∪ C0 ∪ ∅ ∩ ∅) ∩ Φ A1, fun p => ?_, fun B hB => ?_⟩
  · exact continuous_union.comp (((continuous_inter_const _).comp (hc0 _)).prodMk
      ((continuous_inter_const _).comp (hc1 _)))
  · obtain ⟨⟨h0c, -, h0e⟩, ⟨h1c, -, h1e⟩⟩ := hP B
    obtain ⟨k, hk⟩ := hcov _ h0c.1
    obtain ⟨l, hl⟩ := hcov _ h1c.1
    refine ⟨Nat.pair k l, ?_⟩
    simp only [Nat.unpair_pair]
    exact hΦ.glue hk hl h0e h1e (subset_A0_union_A1 hB)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
