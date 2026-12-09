/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Spaces.OmegaOne

/-!
# Compact spaces with a `ℙ`-diagonal: the final recursion of Dow and Hart

A space `X` has a *`ℙ`-diagonal* if the complement of the diagonal in `X × X` is covered by
compact sets `A f`, indexed by `f : ℕ → ℕ`, with `A f ⊆ A g` whenever `f ≤ g` pointwise. The
catalogue problem `RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable` asks
whether every compact Hausdorff space with a `ℙ`-diagonal is metrizable. Dow and Hart (2016)
proved that it is. Their proof has three parts:

1. a reduction, due to Dow and Guerrero Sánchez (2015), of a non-metrizable compact space with a
   `ℙ`-diagonal to a closed subspace mapping continuously onto the Cantor cube `2^{ω₁}`;
2. a Baire-category type lemma: every monotone compact cover of a "big" closed subset of such a
   space has a big member (`BigCoverProperty`);
3. a recursion over finite sequences of naturals and a cluster-point argument showing that a
   compact space mapping onto `2^{ω₁}` has no `ℙ`-diagonal, given the lemma.

This file formalizes part 3 in full, and assembles the three parts: the catalogue statement
follows from parts 1 and 2, which are stated here as propositions (`ReductionToCantorCube`,
`BigCoverProperty`). They are proved in `FreeSequenceCube.lean` and (from `TodorcevicLemma`,
proved in `TodDensity.lean` and `TodJump.lean`) in `Cases.lean`. The catalogue statement itself is
proved more directly in `NoFreeSequence.lean`.

## Main results

* `not_hasPDiagonal_of_bigFamily`: the recursion, for an abstract family of big closed sets that
  is closed under decreasing countable intersections, can avoid any given point, and satisfies
  the covering lemma.
* `not_hasPDiagonal_of_surjective_cantorCube`: given `BigCoverProperty Ω`, no compact Hausdorff
  space maps continuously onto `Ω → Bool` and has a `ℙ`-diagonal (Ω a linear order without a
  largest element in which every countable set is bounded, such as `ω₁`).
* `proved_of_reduction_of_bigCover`: the reduction and the covering lemma for `ω₁` together imply
  the catalogue statement.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726.
* A. Dow and D. Guerrero Sánchez, *Domination conditions under which a compact space is
  metrisable*, Bull. Aust. Math. Soc. 91 (2015) 502–507.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- A space has a *`ℙ`-diagonal* if the complement of its diagonal is covered by compact sets
`A f`, `f : ℕ → ℕ`, monotone for the pointwise order. This is literally the hypothesis of
`RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable`. -/
def HasPDiagonal (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ A : (ℕ → ℕ) → Set (X × X),
    (∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2) ∧
    (∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) ∧
    ⋃ α, A α = {p : X × X | p.1 ≠ p.2}

/-- A closed subspace of a space with a `ℙ`-diagonal has a `ℙ`-diagonal. -/
theorem hasPDiagonal_subtype {X : Type*} [TopologicalSpace X] {Y : Set X} (hY : IsClosed Y)
    (h : HasPDiagonal X) : HasPDiagonal Y := by
  obtain ⟨A, hA, hmono, hcov⟩ := h
  have he : Topology.IsClosedEmbedding (Prod.map ((↑) : Y → X) ((↑) : Y → X)) :=
    hY.isClosedEmbedding_subtypeVal.prodMap hY.isClosedEmbedding_subtypeVal
  refine ⟨fun α ↦ Prod.map (↑) (↑) ⁻¹' A α, fun α ↦ ⟨he.isCompact_preimage (hA α).1, ?_⟩,
    fun α β hαβ ↦ preimage_mono (hmono α β hαβ), ?_⟩
  · intro p hp hpe
    exact (hA α).2 _ hp (congrArg Subtype.val hpe)
  · ext p
    simp only [mem_iUnion, mem_preimage, mem_ofPred_eq]
    constructor
    · rintro ⟨α, hα⟩ hpe
      exact (hA α).2 _ hα (congrArg Subtype.val hpe)
    · intro hp
      have : (Prod.map ((↑) : Y → X) ((↑) : Y → X) p) ∈ ⋃ α, A α := by
        rw [hcov]
        exact fun h ↦ hp (Subtype.ext h)
      simpa using this

/-! ## The abstract recursion -/

section Abstract

variable {X : Type*} [TopologicalSpace X]

/-- `f` extends the finite sequence `t`. -/
def Extends (f : ℕ → ℕ) (t : List ℕ) : Prop :=
  ∀ i (h : i < t.length), f i = t[i]

/-- Splice the finite sequence `t` in front of the tail of `f`. -/
def splice (t : List ℕ) (f : ℕ → ℕ) : ℕ → ℕ :=
  fun i ↦ if h : i < t.length then t[i] else f i

theorem extends_splice (t : List ℕ) (f : ℕ → ℕ) : Extends (splice t f) t := by
  intro i h
  simp [splice, h]

theorem le_splice {t : List ℕ} {f : ℕ → ℕ} (ht : ∀ i (h : i < t.length), f i ≤ t[i]) (i : ℕ) :
    f i ≤ splice t f i := by
  unfold splice
  split_ifs with h
  · exact ht i h
  · exact le_rfl

/-- **The final recursion of Dow and Hart.** Let `𝔅` be a nonempty family of nonempty subsets of
a compact Hausdorff space `X` such that

* the intersection of a decreasing sequence of members is a member;
* every member has a member inside it avoiding any given point;
* for every member `Y` and every monotone family of closed sets `C f`, `f : ℕ → ℕ`, covering
  `Y`, some `Y ∩ C f` contains a member.

Then `X` has no `ℙ`-diagonal. -/
theorem not_hasPDiagonal_of_bigFamily [CompactSpace X] [T2Space X] (𝔅 : Set (Set X))
    (hne : 𝔅.Nonempty) (hnonempty : ∀ Y ∈ 𝔅, Y.Nonempty)
    (hinter : ∀ Z : ℕ → Set X, Antitone Z → (∀ n, Z n ∈ 𝔅) → ⋂ n, Z n ∈ 𝔅)
    (hsep : ∀ Y ∈ 𝔅, ∀ y, ∃ Y' ∈ 𝔅, Y' ⊆ Y ∧ y ∉ Y')
    (hcov : ∀ Y ∈ 𝔅, ∀ C : (ℕ → ℕ) → Set X, (∀ f, IsClosed (C f)) →
      (∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → C f ⊆ C g) → Y ⊆ ⋃ f, C f →
      ∃ f, ∃ Y' ∈ 𝔅, Y' ⊆ Y ∩ C f) :
    ¬ HasPDiagonal X := by
  classical
  rintro ⟨A, hA, hmono, hcovA⟩
  have hAcl : ∀ f, IsClosed (A f) := fun f ↦ (hA f).1.isClosed
  -- `W` is bad for `t`: no point of `W` and member inside `W` fit in some `A f` with `f ⊒ t`.
  let Bad : List ℕ → Set X → Prop := fun t W ↦
    ∀ z ∈ W, ∀ V ∈ 𝔅, V ⊆ W → ∀ f, Extends f t → ¬ ∀ v ∈ V, (z, v) ∈ A f
  let tt : ℕ → List ℕ := fun n ↦ Denumerable.ofNat (List ℕ) n
  -- The preparatory decreasing sequence.
  let next : ℕ → Set X → Set X := fun n W ↦
    if h : ∃ V ∈ 𝔅, V ⊆ W ∧ Bad (tt n) V then h.choose else W
  let Z : ℕ → Set X := fun n ↦ Nat.rec hne.some (fun n W ↦ next n W) n
  have hZsucc : ∀ n, Z (n + 1) = next n (Z n) := fun _ ↦ rfl
  have hnext : ∀ n W, W ∈ 𝔅 → next n W ∈ 𝔅 ∧ next n W ⊆ W := by
    intro n W hW
    simp only [next]
    split_ifs with h
    · exact ⟨h.choose_spec.1, h.choose_spec.2.1⟩
    · exact ⟨hW, subset_rfl⟩
  have hZmem : ∀ n, Z n ∈ 𝔅 := by
    intro n
    induction n with
    | zero => exact hne.some_mem
    | succ n ih => rw [hZsucc]; exact (hnext n _ ih).1
  have hZanti : Antitone Z := antitone_nat_of_succ_le fun n ↦ by
    rw [hZsucc]; exact (hnext n _ (hZmem n)).2
  have hZbad : ∀ n, (∃ V ∈ 𝔅, V ⊆ Z n ∧ Bad (tt n) V) → Bad (tt n) (Z (n + 1)) := by
    intro n h
    rw [hZsucc]
    simp only [next, dite_eq_left_of_eq_true (eq_true h)]
    exact h.choose_spec.2.2
  set Y := ⋂ n, Z n with hYdef
  have hY : Y ∈ 𝔅 := hinter Z hZanti hZmem
  -- The first point and the first member.
  obtain ⟨y₀, hy₀⟩ := hnonempty Y hY
  obtain ⟨Y₀, hY₀, hY₀Y, hy₀Y₀⟩ := hsep Y hY y₀
  obtain ⟨f₀, Y₁, hY₁, hY₁sub⟩ := hcov Y₀ hY₀ (fun f ↦ Prod.mk y₀ ⁻¹' A f)
    (fun f ↦ (hAcl f).preimage (Continuous.prodMk_right y₀))
    (fun f g hfg ↦ preimage_mono (hmono f g hfg)) (by
      intro z hz
      have : (y₀, z) ∈ ⋃ f, A f := by
        rw [hcovA]
        intro h
        simp only at h
        exact hy₀Y₀ (h ▸ hz)
      simpa using this)
  -- The key claim.
  have claim : ∀ t : List ℕ, (∀ i (h : i < t.length), f₀ i ≤ t[i]) → ∀ W ∈ 𝔅, W ⊆ Y →
      ∃ z ∈ W, ∃ W' ∈ 𝔅, W' ⊆ W ∧ ∃ f, Extends f t ∧ ∀ w ∈ W', (z, w) ∈ A f := by
    intro t ht W hW hWY
    by_contra hcon
    have hbad : Bad t W := by
      intro z hz V hV hVW f hf hzV
      exact hcon ⟨z, hz, V, hV, hVW, f, hf, hzV⟩
    set n := Encodable.encode t
    have htn : tt n = t := by simp [tt, n]
    have hZn : Bad (tt n) (Z (n + 1)) :=
      hZbad n ⟨W, hW, hWY.trans (iInter_subset _ n), htn ▸ hbad⟩
    rw [htn] at hZn
    have hYsub : Y ⊆ Z (n + 1) := fun x hx ↦ by rw [hYdef] at hx; exact mem_iInter.1 hx (n + 1)
    refine hZn y₀ (hYsub hy₀) Y₁ hY₁ ((hY₁sub.trans inter_subset_left).trans
      (hY₀Y.trans hYsub)) (splice t f₀) (extends_splice t f₀) ?_
    intro v hv
    exact hmono f₀ _ (le_splice ht) (hY₁sub hv).2
  -- The recursion.
  let Good : X × Set X × (ℕ → ℕ) → Prop := fun s ↦
    s.2.1 ∈ 𝔅 ∧ s.2.1 ⊆ Y ∧ f₀ ≤ s.2.2 ∧ ∀ w ∈ s.2.1, (s.1, w) ∈ A s.2.2
  have hstep : ∀ n (s : X × Set X × (ℕ → ℕ)), Good s → ∃ s' : X × Set X × (ℕ → ℕ),
      Good s' ∧ s'.1 ∈ s.2.1 ∧ s'.2.1 ⊆ s.2.1 ∧ s.2.2 ≤ s'.2.2 ∧
        ∀ i ≤ n, s'.2.2 i = s.2.2 i := by
    rintro n ⟨y, W, F⟩ ⟨hW, hWY, hF0, -⟩
    let t := List.ofFn fun i : Fin (n + 1) ↦ F i
    have ht : ∀ i (h : i < t.length), f₀ i ≤ t[i] := by
      intro i h
      rw [List.getElem_ofFn]
      exact hF0 i
    obtain ⟨z, hz, W', hW', hW'W, g, hg, hzW'⟩ := claim t ht W hW hWY
    refine ⟨(z, W', g ⊔ F), ⟨hW', hW'W.trans hWY, hF0.trans le_sup_right, ?_⟩, hz, hW'W,
      le_sup_right, ?_⟩
    · intro w hw
      exact hmono g _ (fun i ↦ le_sup_left) (hzW' w hw)
    · intro i hi
      have hlen : i < t.length := by simp [t]; omega
      have := hg i hlen
      simp only [t, List.getElem_ofFn] at this
      simp [this]
  let s₀ : X × Set X × (ℕ → ℕ) := (y₀, Y₁, f₀)
  have hs₀ : Good s₀ := ⟨hY₁, (hY₁sub.trans inter_subset_left).trans hY₀Y, le_rfl,
    fun w hw ↦ (hY₁sub hw).2⟩
  let stepFn : ℕ → X × Set X × (ℕ → ℕ) → X × Set X × (ℕ → ℕ) := fun n s ↦
    if h : Good s then (hstep n s h).choose else s
  let S : ℕ → X × Set X × (ℕ → ℕ) := fun n ↦ Nat.rec s₀ (fun n s ↦ stepFn n s) n
  have hSsucc : ∀ n, S (n + 1) = stepFn n (S n) := fun _ ↦ rfl
  have hSgood : ∀ n, Good (S n) := by
    intro n
    induction n with
    | zero => exact hs₀
    | succ n ih =>
      rw [hSsucc]
      simp only [stepFn, dite_eq_left_of_eq_true (eq_true ih)]
      exact (hstep n _ ih).choose_spec.1
  have hSrel : ∀ n, (S (n + 1)).1 ∈ (S n).2.1 ∧ (S (n + 1)).2.1 ⊆ (S n).2.1 ∧
      (S n).2.2 ≤ (S (n + 1)).2.2 ∧ ∀ i ≤ n, (S (n + 1)).2.2 i = (S n).2.2 i := by
    intro n
    rw [hSsucc]; simp only [stepFn, dite_eq_left_of_eq_true (eq_true (hSgood n))]
    exact (hstep n _ (hSgood n)).choose_spec.2
  let y : ℕ → X := fun n ↦ (S n).1
  let W : ℕ → Set X := fun n ↦ (S n).2.1
  let F : ℕ → ℕ → ℕ := fun n ↦ (S n).2.2
  have hWanti : Antitone W := antitone_nat_of_succ_le fun n ↦ (hSrel n).2.1
  have hFmono : Monotone F := monotone_nat_of_le_succ fun n ↦ (hSrel n).2.2.1
  have hFstab : ∀ i m, i ≤ m → F m i = F i i := by
    intro i m him
    induction m, him using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact ((hSrel m).2.2.2 i hm).trans ih
  let g : ℕ → ℕ := fun i ↦ F i i
  have hFg : ∀ m, ∀ i, F m i ≤ g i := by
    intro m i
    rcases le_total m i with h | h
    · exact hFmono h i
    · exact (hFstab i m h).le
  have hpair : ∀ m n, m < n → (y m, y n) ∈ A g := by
    intro m n hmn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
    have hyn : y (m + k + 1) ∈ W m :=
      hWanti (by omega : m ≤ m + k) (hSrel (m + k)).1
    exact hmono (F m) g (hFg m) ((hSgood m).2.2.2 _ hyn)
  -- A cluster point gives a point of the diagonal in `A g`.
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_clusterPt (f := map y atTop)
    (le_principal_iff.2 univ_mem)
  have hmx : ∀ m, (y m, x) ∈ A g := by
    intro m
    have hcl : IsClosed (Prod.mk (y m) ⁻¹' A g) :=
      (hAcl g).preimage (Continuous.prodMk_right (y m))
    have hmem : Prod.mk (y m) ⁻¹' A g ∈ map y atTop :=
      mem_map.2 (mem_atTop_sets.2 ⟨m + 1, fun n hn ↦ hpair m n (by omega)⟩)
    exact hcl.closure_subset (hx.mem_closure_of_mem _ hmem)
  have hxx : (x, x) ∈ A g := by
    have hcl : IsClosed ((fun z ↦ (z, x)) ⁻¹' A g) :=
      (hAcl g).preimage (Continuous.prodMk_left x)
    have hmem : (fun z ↦ (z, x)) ⁻¹' A g ∈ map y atTop :=
      mem_map.2 (Filter.Eventually.of_forall hmx)
    exact hcl.closure_subset (hx.mem_closure_of_mem _ hmem)
  exact (hA g).2 _ hxx rfl

end Abstract

/-! ## Big closed sets for a map onto a Cantor cube -/

section Cube

variable {X : Type*} [TopologicalSpace X] {Ω : Type*} [LinearOrder Ω]

/-- A subset `Y` of `X` is *big* for `φ : X → (Ω → Bool)` if it is closed and its image meets
every basic open set of the cube whose support lies above some fixed `δ`. -/
def IsBig (φ : X → Ω → Bool) (Y : Set X) : Prop :=
  IsClosed Y ∧ ∃ δ : Ω, ∀ (s : Finset Ω) (v : Ω → Bool), (∀ α ∈ s, δ ≤ α) →
    ∃ y ∈ Y, ∀ α ∈ s, φ y α = v α

/-- The Baire-category type lemma of Dow and Hart (their Lemma on order-preserving covers, in
the form of their remarks): for every continuous `φ` from a compact Hausdorff space to `Ω → Bool`
and every big set `Y`, every monotone family of closed sets covering `Y` has a member `C f` with
`Y ∩ C f` big. -/
def BigCoverProperty (Ω : Type*) [LinearOrder Ω] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ∀ φ : X → Ω → Bool, Continuous φ → ∀ Y : Set X, IsBig φ Y →
      ∀ C : (ℕ → ℕ) → Set X, (∀ f, IsClosed (C f)) →
        (∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → C f ⊆ C g) → Y ⊆ ⋃ f, C f →
          ∃ f, IsBig φ (Y ∩ C f)

omit [LinearOrder Ω] in
/-- A coordinate condition `φ x α = b` defines a closed set. -/
theorem isClosed_coord_eq {φ : X → Ω → Bool} (hφ : Continuous φ) (α : Ω) (b : Bool) :
    IsClosed {x | φ x α = b} :=
  isClosed_eq ((continuous_apply α).comp hφ) continuous_const

theorem IsBig.nonempty {φ : X → Ω → Bool} {Y : Set X} (h : IsBig φ Y) : Y.Nonempty := by
  obtain ⟨-, δ, hδ⟩ := h
  obtain ⟨y, hy, -⟩ := hδ ∅ (fun _ ↦ true) (by simp)
  exact ⟨y, hy⟩

theorem isBig_univ {φ : X → Ω → Bool} (hφ : Function.Surjective φ) [Nonempty Ω] :
    IsBig φ univ := by
  refine ⟨isClosed_univ, Classical.arbitrary Ω, fun s v _ ↦ ?_⟩
  obtain ⟨x, hx⟩ := hφ v
  exact ⟨x, mem_univ _, fun α _ ↦ by rw [hx]⟩

theorem isBig_iInter [CompactSpace X] {φ : X → Ω → Bool} (hφ : Continuous φ)
    (hbdd : ∀ s : Set Ω, s.Countable → BddAbove s) (Z : ℕ → Set X) (hZ : Antitone Z)
    (hZb : ∀ n, IsBig φ (Z n)) : IsBig φ (⋂ n, Z n) := by
  choose hcl δ hδ using hZb
  obtain ⟨d, hd⟩ := hbdd (range δ) (countable_range δ)
  refine ⟨isClosed_iInter hcl, d, fun s v hs ↦ ?_⟩
  let T : ℕ → Set X := fun n ↦ Z n ∩ ⋂ α ∈ s, {x | φ x α = v α}
  have hTcl : ∀ n, IsClosed (T n) := fun n ↦
    (hcl n).inter (isClosed_biInter fun α _ ↦ isClosed_coord_eq hφ α (v α))
  have hTne : ∀ n, (T n).Nonempty := by
    intro n
    obtain ⟨x, hx, hxv⟩ := hδ n s v fun α hα ↦ (hd (mem_range_self n)).trans (hs α hα)
    exact ⟨x, hx, mem_iInter₂.2 hxv⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
    (fun n ↦ inter_subset_inter_left _ (hZ (Nat.le_succ n))) hTne
    (hTcl 0).isCompact hTcl
  simp only [mem_iInter, T, mem_inter_iff] at hx
  exact ⟨x, mem_iInter.2 fun n ↦ (hx n).1, fun α hα ↦ (hx 0).2 α hα⟩

theorem IsBig.exists_avoid [NoMaxOrder Ω] {φ : X → Ω → Bool} (hφ : Continuous φ) {Y : Set X}
    (hY : IsBig φ Y) (y : X) : ∃ Y', IsBig φ Y' ∧ Y' ⊆ Y ∧ y ∉ Y' := by
  classical
  obtain ⟨hcl, δ, hδ⟩ := hY
  obtain ⟨δ', hδ'⟩ := exists_gt δ
  obtain ⟨γ, hγ⟩ := exists_gt δ'
  refine ⟨Y ∩ {x | φ x δ' = !φ y δ'}, ⟨hcl.inter (isClosed_coord_eq hφ _ _), γ, ?_⟩,
    inter_subset_left, fun h ↦ by simpa using h.2⟩
  intro s v hs
  obtain ⟨x, hx, hxv⟩ := hδ (insert δ' s) (Function.update v δ' (!φ y δ')) (by
    intro α hα
    rcases Finset.mem_insert.1 hα with rfl | hα
    · exact hδ'.le
    · exact hδ'.le.trans (hγ.le.trans (hs α hα)))
  refine ⟨x, ⟨hx, ?_⟩, fun α hα ↦ ?_⟩
  · simpa using hxv δ' (Finset.mem_insert_self _ _)
  · have hne : α ≠ δ' := (hγ.trans_le (hs α hα)).ne'
    simpa [Function.update_of_ne hne] using hxv α (Finset.mem_insert_of_mem hα)

/-- **Dow and Hart's theorem, given the covering lemma.** Let `Ω` be a linear order with no
largest element in which every countable set is bounded above. If `BigCoverProperty Ω` holds,
then no compact Hausdorff space that maps continuously onto `Ω → Bool` has a `ℙ`-diagonal. -/
theorem not_hasPDiagonal_of_surjective_cantorCube [NoMaxOrder Ω] [Nonempty Ω]
    (hbdd : ∀ s : Set Ω, s.Countable → BddAbove s) (hB : BigCoverProperty Ω)
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {φ : X → Ω → Bool}
    (hφ : Continuous φ) (hsurj : Function.Surjective φ) : ¬ HasPDiagonal X := by
  refine not_hasPDiagonal_of_bigFamily {Y | IsBig φ Y} ⟨univ, isBig_univ hsurj⟩
    (fun Y hY ↦ IsBig.nonempty hY) (fun Z hZ hZb ↦ isBig_iInter hφ hbdd Z hZ hZb)
    (fun Y hY y ↦ by
      obtain ⟨Y', h1, h2, h3⟩ := IsBig.exists_avoid hφ hY y
      exact ⟨Y', h1, h2, h3⟩) ?_
  intro Y hY C hC hmono hcov
  obtain ⟨f, hf⟩ := hB X ‹_› ‹_› φ hφ Y hY C hC hmono hcov
  exact ⟨f, Y ∩ C f, hf, subset_rfl⟩

end Cube

/-! ## Assembly -/

/-- The reduction of Dow and Guerrero Sánchez: every non-metrizable compact Hausdorff space with
a `ℙ`-diagonal has a closed subset that maps continuously onto the Cantor cube `2^{ω₁}`. -/
def ReductionToCantorCube : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → HasPDiagonal K →
    ¬ TopologicalSpace.MetrizableSpace K →
      ∃ Y : Set K, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ

/-- The catalogue statement follows from the reduction of Dow and Guerrero Sánchez and the
covering lemma of Dow and Hart for `ω₁`. -/
theorem proved_of_reduction_of_bigCover (hR : ReductionToCantorCube)
    (hB : BigCoverProperty OmegaOne) :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable := by
  intro K _ hK hT hP
  by_contra hM
  obtain ⟨Y, hY, φ, hφ, hsurj⟩ := hR K hK hT hP hM
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  exact not_hasPDiagonal_of_surjective_cantorCube (fun s hs ↦ OmegaOne.bddAbove_of_countable hs)
    hB hφ hsurj (hasPDiagonal_subtype hY hP)

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
