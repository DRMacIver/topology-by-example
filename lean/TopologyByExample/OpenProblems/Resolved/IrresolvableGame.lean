/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.BigSets
import TopologyByExample.OpenProblems.Resolved.CoherentFinite
import TopologyByExample.Spaces.OmegaOne

/-!
# A countable irresolvable space on which player ONE wins

Assume the continuum hypothesis. We construct a countable, crowded, regular, irresolvable space `X`
such that from any sequence of dense sets one can choose points forming a dense set, although
player ONE has a winning strategy in the corresponding game `G₁(𝒟, 𝒟)`. So the equivalence in
Problem 2 of M. Scheepers' chapter of *Open Problems in Topology II* is not provable in ZFC
(TBE-OP-1754).

The points are the finite sets of natural numbers, and the *blocks* are the sets of points with the
same maximum. In a recursion of length `ω₁` we enlarge a countable algebra of clopen sets and choose
sets `A ξ`, such that finitely many of the sets `A ξ` and a nonempty clopen set always have many
common points in one block. Each set is decided at some step, so a dense set almost contains the
later sets `A ξ`, and it contains a nonempty open set. A set with at most one point in each block is
not dense, so ONE wins by excluding the blocks of the points already chosen.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IrresolvableGame

open BigSets

/-- The points. -/
private abbrev P : Type := Finset ℕ

/-- The block of a point. -/
private def blk (F : P) : ℕ := F.sup id

private theorem finite_block (k : ℕ) : {F : P | blk F = k}.Finite := by
  refine (Finset.finite_toSet (Finset.range (k + 1)).powerset).subset fun F hF ↦ ?_
  refine Finset.mem_coe.2 (Finset.mem_powerset.2 fun n hn ↦ Finset.mem_range.2 ?_)
  have : n ≤ F.sup id := Finset.le_sup (f := id) hn
  exact Nat.lt_succ_of_le (this.trans_eq hF)

/-! ### The initial algebra -/

/-- The clopen sets given by finitely many coordinates. -/
private def base : Set (Set P) :=
  range fun p : ℕ × Finset P ↦ {F : P | F ∩ Finset.range p.1 ∈ p.2}

private theorem mem_base {n : ℕ} {B : Set P}
    (h : ∀ F F' : P, F ∩ Finset.range n = F' ∩ Finset.range n → F ∈ B → F' ∈ B) : B ∈ base := by
  classical
  refine ⟨(n, (Finset.range n).powerset.filter (· ∈ B)), Set.ext fun F ↦ ?_⟩
  have h1 : F ∩ Finset.range n ∩ Finset.range n = F ∩ Finset.range n := by
    rw [Finset.inter_assoc, Finset.inter_self]
  constructor
  · intro hF
    have h2 : F ∩ Finset.range n ∈ (Finset.range n).powerset.filter (· ∈ B) := hF
    exact h _ _ h1 (Finset.mem_filter.1 h2).2
  · intro hF
    exact Finset.mem_filter.2 ⟨Finset.mem_powerset.2 Finset.inter_subset_right, h _ _ h1.symm hF⟩

private theorem base_spec {B : Set P} (hB : B ∈ base) :
    ∃ n, ∀ m ≥ n, ∀ F F' : P, F ∩ Finset.range m = F' ∩ Finset.range m → F ∈ B → F' ∈ B := by
  obtain ⟨⟨n, T⟩, rfl⟩ := hB
  refine ⟨n, fun m hm F F' h hF ↦ ?_⟩
  have h1 (G : P) : G ∩ Finset.range m ∩ Finset.range n = G ∩ Finset.range n := by
    rw [Finset.inter_assoc, Finset.inter_eq_right.2 (Finset.range_mono hm)]
  change F' ∩ Finset.range n ∈ T
  rw [← h1, ← h, h1]
  exact hF

private theorem alg_base : Alg base where
  countable := countable_range _
  univ_mem := mem_base (n := 0) fun _ _ _ _ ↦ mem_univ _
  compl_mem B hB := by
    obtain ⟨n, h⟩ := base_spec hB
    exact mem_base (n := n) fun F F' hF h1 h2 ↦ h1 (h n le_rfl F' F hF.symm h2)
  inter_mem B hB B' hB' := by
    obtain ⟨n, h⟩ := base_spec hB
    obtain ⟨n', h'⟩ := base_spec hB'
    exact mem_base (n := max n n') fun F F' hF h1 ↦
      ⟨h _ (le_max_left _ _) F F' hF h1.1, h' _ (le_max_right _ _) F F' hF h1.2⟩

private theorem base_separates {F F' : P} (h : F ≠ F') : ∃ B ∈ base, F ∈ B ∧ F' ∉ B := by
  classical
  obtain ⟨n, hn⟩ := (F ∪ F').exists_nat_subset_range
  have h1 : F ∩ Finset.range n = F :=
    Finset.inter_eq_left.2 (Finset.subset_union_left.trans hn)
  have h2 : F' ∩ Finset.range n = F' :=
    Finset.inter_eq_left.2 (Finset.subset_union_right.trans hn)
  refine ⟨{G | G ∩ Finset.range n = F}, mem_base (n := n) fun G G' hG h3 ↦ hG.symm.trans h3, h1,
    fun h3 ↦ h (h3.symm.trans h2)⟩

private theorem big_base {B : Set P} (hB : B ∈ base) (hne : B.Nonempty) : Big blk B := by
  classical
  intro m
  obtain ⟨n, h⟩ := base_spec hB
  obtain ⟨F, hF⟩ := hne
  let g (i : ℕ) : P := (F ∩ Finset.range n) ∪ {n + i, n + m}
  have hg {i j : ℕ} (hi : i < m) (h1 : g i = g j) : i = j := by
    have h2 : n + i ∈ g j := h1 ▸ by simp [g]
    simp only [g, Finset.mem_union, Finset.mem_inter, Finset.mem_range, Finset.mem_insert,
      Finset.mem_singleton] at h2
    omega
  refine ⟨n + m, (Finset.range m).image g, fun G hG ↦ ?_, ?_, fun G hG ↦ ?_⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hG
    refine h n le_rfl F _ (Finset.ext fun a ↦ ?_) hF
    simp only [g, Finset.mem_union, Finset.mem_inter, Finset.mem_range, Finset.mem_insert,
      Finset.mem_singleton]
    have h1 : ¬ (n + i < n) ∧ ¬ (n + m < n) := by omega
    constructor
    · exact fun h2 ↦ ⟨Or.inl h2, h2.2⟩
    · rintro ⟨h2 | rfl | rfl, h3⟩
      exacts [h2, (h1.1 h3).elim, (h1.2 h3).elim]
  · rw [Finset.card_image_of_injOn fun i hi j _ h1 ↦ hg (Finset.mem_range.1 hi) h1,
      Finset.card_range]
  · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hG
    have hi := Finset.mem_range.1 hi
    refine le_antisymm (Finset.sup_le fun a ha ↦ ?_)
      (Finset.le_sup (f := id) (show n + m ∈ g i by simp [g]))
    simp only [g, Finset.mem_union, Finset.mem_inter, Finset.mem_range, Finset.mem_insert,
      Finset.mem_singleton] at ha
    change a ≤ n + m
    omega

/-! ### One step -/

/-- All finite intersections of members of `𝒜` are good. -/
private def FinGood (𝓑 𝒜 : Set (Set P)) : Prop := ∀ G ⊆ 𝒜, G.Finite → Good blk 𝓑 (⋂₀ G)

/-- The new algebra and the new set solve the tasks `E` and `D`. -/
private structure Step (𝓑 𝒜 : Set (Set P)) (E : Set P) (D : ℕ → Set P)
    (t : Set (Set P) × Set P) : Prop where
  alg : Alg t.1
  subset : 𝓑 ⊆ t.1
  good : FinGood t.1 (insert t.2 𝒜)
  decide : ∃ C ∈ t.1, C.Nonempty ∧ (Disjoint C E ∨ C ⊆ E ∧ t.2 ⊆ E)
  select : (∀ n, (D n).Nonempty) → (∀ n, ∃ A ∈ 𝒜, A ⊆ D n) →
    ∃ d : ℕ → P, (∀ n, d n ∈ D n) ∧ t.2 ⊆ range d

private theorem exists_step {𝓑 𝒜 : Set (Set P)} (h𝓑 : Alg 𝓑) (h𝒜 : 𝒜.Countable)
    (h : FinGood 𝓑 𝒜) (E : Set P) (D : ℕ → Set P) : ∃ t, Step 𝓑 𝒜 E D t := by
  obtain ⟨A, hA, hA𝒜⟩ := exists_pseudointersection h𝓑 h𝒜 h
  obtain ⟨C, A', hC, hA', hg, hd⟩ := exists_decide h𝓑 hA inferInstance E
  have key {A'' : Set P} (h1 : A'' ⊆ A') (h2 : Good blk (ext 𝓑 C) A'')
      (h3 : (∀ n, (D n).Nonempty) → (∀ n, ∃ A ∈ 𝒜, A ⊆ D n) →
        ∃ d : ℕ → P, (∀ n, d n ∈ D n) ∧ A'' ⊆ range d) : ∃ t, Step 𝓑 𝒜 E D t := by
    refine ⟨(ext 𝓑 C, A''), alg_ext h𝓑 C, subset_ext C, fun G hG hfin B hB hne ↦ ?_,
      ⟨C, mem_ext h𝓑 C, hC, hd.imp id fun h ↦ ⟨h.1, h1.trans h.2⟩⟩, h3⟩
    refine (h2 B hB hne).of_almost ?_
    refine (hfin.biUnion (t := fun S ↦ {x | x ∈ A'' \ S ∧ S ∈ 𝒜}) fun S _ ↦ ?_).subset ?_
    · by_cases hS : S ∈ 𝒜
      · exact (hA𝒜 S hS).subset fun x hx ↦ ⟨hA' (h1 hx.1.1), hx.1.2⟩
      · exact finite_empty.subset fun x hx ↦ hS hx.2
    · rintro x ⟨hx, hx'⟩
      have h4 : ∃ S ∈ G, x ∉ S := by
        by_contra! h5
        exact hx' ⟨h5, hx.2⟩
      obtain ⟨S, hS, hxS⟩ := h4
      refine mem_iUnion₂.2 ⟨S, hS, ⟨hx.1, hxS⟩, (hG hS).resolve_left ?_⟩
      rintro rfl
      exact hxS hx.1
  by_cases hD : (∀ n, (D n).Nonempty) ∧ ∀ n, ∃ A ∈ 𝒜, A ⊆ D n
  · obtain ⟨d, hdD, hgd⟩ := exists_selection (alg_ext h𝓑 C) hg hD.1 fun n ↦ by
      obtain ⟨S, hS, hSD⟩ := hD.2 n
      exact (hA𝒜 S hS).subset fun x hx ↦ ⟨hA' hx.1, fun h ↦ hx.2 (hSD h)⟩
    exact key inter_subset_left hgd fun _ _ ↦ ⟨d, hdD, inter_subset_right⟩
  · exact key Subset.rfl hg fun h1 h2 ↦ absurd ⟨h1, h2⟩ hD

/-! ### The recursion -/

/-- The algebra before step `ξ`. -/
private noncomputable def prevB (F : OmegaOne → Set (Set P) × Set P) (ξ : OmegaOne) : Set (Set P) :=
  base ∪ ⋃ t ∈ F '' Iio ξ, t.1

/-- The sets chosen before step `ξ`. -/
private noncomputable def prevA (F : OmegaOne → Set (Set P) × Set P) (ξ : OmegaOne) : Set (Set P) :=
  Prod.snd '' (F '' Iio ξ)

private theorem exists_sequence (E : OmegaOne → Set P) (D : OmegaOne → ℕ → Set P) :
    ∃ F : OmegaOne → Set (Set P) × Set P, ∀ ξ, Step (prevB F ξ) (prevA F ξ) (E ξ) (D ξ) (F ξ) := by
  classical
  refine CoherentFinite.exists_rec
    (fun ξ F ↦ Step (prevB F ξ) (prevA F ξ) (E ξ) (D ξ) (F ξ)) (fun ξ F F' h hF ↦ ?_)
    fun ξ F ih ↦ ?_
  · have h1 : F '' Iio ξ = F' '' Iio ξ := image_congr fun η hη ↦ h η (le_of_lt hη)
    simpa only [prevB, prevA, h1, h ξ le_rfl] using hF
  · have h0 (t) : Function.update F ξ t '' Iio ξ = F '' Iio ξ :=
      image_congr fun η hη ↦ Function.update_of_ne (ne_of_lt hη) _ _
    have h1 : ∃ t, Step (prevB F ξ) (prevA F ξ) (E ξ) (D ξ) t := by
      have hB {η} (hη : η < ξ) : base ⊆ (F η).1 := subset_union_left.trans (ih η hη).subset
      have hmono {η θ} (hθ : θ < ξ) (h : η ≤ θ) : (F η).1 ⊆ (F θ).1 := by
        rcases h.eq_or_lt with rfl | h
        · exact Subset.rfl
        · exact (subset_biUnion_of_mem (u := fun t : Set (Set P) × Set P ↦ t.1)
            (mem_image_of_mem F h)).trans (subset_union_right.trans (ih θ hθ).subset)
      have hsub {η} (hη : η < ξ) : (F η).1 ⊆ prevB F ξ :=
        (subset_biUnion_of_mem (u := fun t : Set (Set P) × Set P ↦ t.1)
            (mem_image_of_mem F hη)).trans subset_union_right
      have hcases {B} (h : B ∈ prevB F ξ) : B ∈ base ∨ ∃ η < ξ, B ∈ (F η).1 := by
        refine h.imp id fun h ↦ ?_
        obtain ⟨_, ⟨η, hη, rfl⟩, h⟩ := mem_iUnion₂.1 h
        exact ⟨η, hη, h⟩
      refine exists_step ⟨?_, Or.inl alg_base.univ_mem, fun B hB' ↦ ?_, fun B hB₁ B' hB₂ ↦ ?_⟩
        (((OmegaOne.countable_Iio ξ).image F).image _) (fun G hG hfin B hB' hne ↦ ?_) _ _
      · refine alg_base.countable.union (((OmegaOne.countable_Iio ξ).image F).biUnion ?_)
        rintro _ ⟨η, hη, rfl⟩
        exact (ih η hη).alg.countable
      · rcases hcases hB' with h | ⟨η, hη, h⟩
        exacts [Or.inl (alg_base.compl_mem B h), hsub hη ((ih η hη).alg.compl_mem B h)]
      · rcases hcases hB₁ with h | ⟨η, hη, h⟩ <;> rcases hcases hB₂ with h' | ⟨θ, hθ, h'⟩
        · exact Or.inl (alg_base.inter_mem B h B' h')
        · exact hsub hθ ((ih θ hθ).alg.inter_mem B (hB hθ h) B' h')
        · exact hsub hη ((ih η hη).alg.inter_mem B h B' (hB hη h'))
        · rcases le_total η θ with hle | hle
          · exact hsub hθ ((ih θ hθ).alg.inter_mem B (hmono hθ hle h) B' h')
          · exact hsub hη ((ih η hη).alg.inter_mem B h B' (hmono hη hle h'))
      · rw [image_image] at hG
        obtain ⟨I, hI, hIfin, rfl⟩ := exists_subset_image_finite_and.1 ⟨G, hG, hfin, rfl⟩
        have key {J : Set OmegaOne} (hJ : J ⊆ Iio ξ) (hJfin : J.Finite) (hIJ : I ⊆ J)
            (hJne : J.Nonempty) (hBJ : B ∈ base ∨ ∃ η ∈ J, B ∈ (F η).1) :
            Big blk (⋂₀ ((fun η ↦ (F η).2) '' I) ∩ B) := by
          obtain ⟨θ, hθ, hmax⟩ := hJfin.exists_maximalFor id J hJne
          have hle {η} (hη : η ∈ J) : η ≤ θ := (le_total η θ).elim id fun h ↦ hmax hη h
          refine (ih θ (hJ hθ)).good _ ?_ (hIfin.image _) B ?_ hne
          · rintro _ ⟨η, hη, rfl⟩
            rcases (hle (hIJ hη)).eq_or_lt with rfl | h
            · exact mem_insert _ _
            · exact mem_insert_of_mem _ (mem_image_of_mem _ (mem_image_of_mem F h))
          · rcases hBJ with h | ⟨η, hη, h⟩
            exacts [hB (hJ hθ) h, hmono (hJ hθ) (hle hη) h]
        rcases hcases hB' with h | ⟨η, hη, h⟩
        · rcases I.eq_empty_or_nonempty with rfl | hIne
          · simpa using big_base h hne
          · exact key hI hIfin Subset.rfl hIne (Or.inl h)
        · exact key (insert_subset hη hI) (hIfin.insert η) (subset_insert _ _) (insert_nonempty _ _)
            (Or.inr ⟨η, mem_insert _ _, h⟩)
    obtain ⟨t, ht⟩ := h1
    refine ⟨t, ?_⟩
    simpa only [prevB, prevA, h0, Function.update_self] using ht

/-! ### The space -/

/-- The points with the topology generated by a family of sets. -/
private def Space (_ : Set (Set P)) : Type := P

private instance (𝓑 : Set (Set P)) : TopologicalSpace (Space 𝓑) := generateFrom 𝓑

/-- TBE-OP-1754 fails under the continuum hypothesis. -/
theorem not_op1754_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ Opit2Ch01To17.ScheepersCountableIrresolvableS1DDGameEquivalence := by
  classical
  intro hall
  -- the tasks
  obtain ⟨e, he⟩ : ∃ e : OmegaOne → Set P × (ℕ → Set P), Function.Surjective e := by
    have h1 : #(Set P × (ℕ → Set P)) = #OmegaOne := by
      have h2 : #(Set P) = 𝔠 := by rw [mk_set, mk_eq_aleph0, two_power_aleph0]
      rw [mk_prod, lift_id, lift_id, ← power_def, h2, mk_nat, continuum_power_aleph0,
        continuum_mul_self, hCH]
      simp [OmegaOne]
    obtain ⟨e⟩ := Cardinal.eq.1 h1
    exact ⟨e.symm, e.symm.surjective⟩
  obtain ⟨F, hF⟩ := exists_sequence (fun ξ ↦ (e ξ).1) fun ξ ↦ (e ξ).2
  have hbase (ξ) : base ⊆ (F ξ).1 := subset_union_left.trans (hF ξ).subset
  have hmono {η θ} (h : η ≤ θ) : (F η).1 ⊆ (F θ).1 := by
    rcases h.eq_or_lt with rfl | h
    · exact Subset.rfl
    · exact (subset_biUnion_of_mem (u := fun t : Set (Set P) × Set P ↦ t.1)
        (mem_image_of_mem F h)).trans (subset_union_right.trans (hF θ).subset)
  let 𝓑 : Set (Set P) := ⋃ ξ, (F ξ).1
  have hmem {B} : B ∈ 𝓑 ↔ ∃ ξ, B ∈ (F ξ).1 := mem_iUnion
  have hbasis : IsTopologicalBasis (α := Space 𝓑) 𝓑 := by
    refine ⟨fun B hB B' hB' x hx ↦ ⟨B ∩ B', ?_, hx, Subset.rfl⟩, ?_, rfl⟩
    · obtain ⟨ξ, h⟩ := hmem.1 hB
      obtain ⟨η, h'⟩ := hmem.1 hB'
      exact hmem.2 ⟨max ξ η, (hF _).alg.inter_mem _ (hmono (le_max_left _ _) h) _
        (hmono (le_max_right _ _) h')⟩
    · refine eq_univ_of_forall fun x ↦ ⟨Set.univ, hmem.2 ⟨Classical.arbitrary _, ?_⟩, mem_univ x⟩
      exact (hF _).alg.univ_mem
  have hopen {B : Set (Space 𝓑)} (h : B ∈ 𝓑) : IsOpen B := hbasis.isOpen h
  have hclosed {B : Set (Space 𝓑)} (h : B ∈ 𝓑) : IsClosed B := by
    obtain ⟨ξ, h⟩ := hmem.1 h
    exact ⟨hopen (hmem.2 ⟨ξ, (hF ξ).alg.compl_mem B h⟩)⟩
  -- the later sets meet all clopen sets
  have hbig {B} (h : B ∈ 𝓑) (hne : B.Nonempty) (ξ) : Big blk ((F ξ).2 ∩ B) := by
    obtain ⟨η, h⟩ := hmem.1 h
    have h1 : (F ξ).2 ∈ insert (F (max ξ η)).2 (prevA F (max ξ η)) := by
      rcases (le_max_left ξ η).eq_or_lt with h2 | h2
      · rw [← h2]
        exact mem_insert _ _
      · exact mem_insert_of_mem _ (mem_image_of_mem _ (mem_image_of_mem F h2))
    have h2 := (hF (max ξ η)).good {(F ξ).2} (singleton_subset_iff.2 h1) (finite_singleton _) B
      (hmono (le_max_right _ _) h) hne
    rwa [sInter_singleton] at h2
  have hbig' {B} (h : B ∈ 𝓑) (hne : B.Nonempty) : Big blk B :=
    (hbig h hne (Classical.arbitrary _)).mono inter_subset_right
  have hdense {E : Set (Space 𝓑)} : Dense E ↔ ∀ B ∈ 𝓑, B.Nonempty → (B ∩ E).Nonempty :=
    hbasis.dense_iff
  -- dense sets
  have hdec {E : Set (Space 𝓑)} (h : Dense E) {ξ} (hξ : (e ξ).1 = E) :
      (∃ C ∈ 𝓑, C.Nonempty ∧ C ⊆ E) ∧ (F ξ).2 ⊆ E := by
    obtain ⟨C, hC, hne, h1⟩ := (hF ξ).decide
    rw [hξ] at h1
    have hC' : C ∈ 𝓑 := hmem.2 ⟨ξ, hC⟩
    rcases h1 with h1 | h1
    · obtain ⟨x, hx, hx'⟩ := hdense.1 h C hC' hne
      exact (disjoint_left.1 h1 hx hx').elim
    · exact ⟨⟨C, hC', hne, h1.1⟩, h1.2⟩
  have hopen' {E : Set (Space 𝓑)} (h : Dense E) : ∃ C ∈ 𝓑, C.Nonempty ∧ C ⊆ E := by
    obtain ⟨ξ, hξ⟩ := he (E, fun _ ↦ ∅)
    exact (hdec h (congrArg Prod.fst hξ)).1
  have hT1 : T1Space (Space 𝓑) := by
    refine t1Space_iff_exists_open.2 fun x y hxy ↦ ?_
    obtain ⟨B, hB, h1, h2⟩ := base_separates hxy
    exact ⟨B, hopen (hmem.2 ⟨Classical.arbitrary _, hbase _ hB⟩), h1, h2⟩
  have hreg : RegularSpace (Space 𝓑) := by
    refine .of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
    obtain ⟨B, hB, hx, hBs⟩ := hbasis.mem_nhds_iff.1 hs
    exact ⟨B, (hopen hB).mem_nhds hx, hclosed hB, hBs⟩
  have hinf {U : Set (Space 𝓑)} (hU : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨B, hB, hxB, hBU⟩ := hbasis.exists_subset_of_mem_open hx hU
    exact Set.Infinite.mono hBU (hbig' hB ⟨x, hxB⟩).infinite
  have hcrowded : Opit2Ch01To17.IsCrowded (Space 𝓑) := fun x hx ↦
    hinf hx (singleton_nonempty x) (finite_singleton x)
  have hirr : ¬ IsResolvableSpace (Space 𝓑) := by
    rintro ⟨E, E', hE, hE', hd⟩
    obtain ⟨C, hC, hne, hCE⟩ := hopen' hE
    obtain ⟨x, hx, hx'⟩ := hdense.1 hE' C hC hne
    exact disjoint_left.1 hd (hCE hx) hx'
  have hcount : Countable (Space 𝓑) := inferInstanceAs (Countable P)
  refine (hall (Space 𝓑) hcount hreg hT1 hcrowded hirr).1 (fun D hD ↦ ?_)
    ⟨fun n h ↦ {x | ∀ i, blk (h i) ≠ blk x}, fun n h ↦ ?_, fun t ht hdt ↦ ?_⟩
  · -- the selection principle
    choose η hη using fun n ↦ he (D n, fun _ ↦ ∅)
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range η)
    obtain ⟨ξ, hβξ, hξ⟩ : ∃ ξ, β < ξ ∧ (e ξ).2 = D := by
      by_contra! h
      have h1 : (Set.univ : Set (Set P)) ⊆ (fun ξ ↦ (e ξ).1) '' Iic β := fun S _ ↦ by
        obtain ⟨ξ, hξ⟩ := he (S, D)
        refine ⟨ξ, mem_Iic.2 (not_lt.1 fun h2 ↦ h ξ h2 (congrArg Prod.snd hξ)), ?_⟩
        exact congrArg Prod.fst hξ
      have h2 := ((OmegaOne.countable_Iic β).image _).mono h1
      have : Uncountable (Set P) := by
        rw [← aleph0_lt_mk_iff, mk_set, mk_eq_aleph0]
        exact cantor _
      exact not_countable_univ h2
    obtain ⟨d, hdD, hd⟩ := (hF ξ).select (fun n ↦ by
      rw [hξ]
      exact (hdense.1 (hD n) Set.univ (hmem.2 ⟨β, (hF β).alg.univ_mem⟩) ⟨∅, mem_univ _⟩).mono
        inter_subset_right) fun n ↦ by
        rw [hξ]
        exact ⟨(F (η n)).2, mem_image_of_mem _ (mem_image_of_mem F
          ((hβ (mem_range_self n)).trans_lt hβξ)), (hdec (hD n) (congrArg Prod.fst (hη n))).2⟩
    rw [hξ] at hdD
    refine ⟨d, hdD, hdense.2 fun B hB hne ↦ ?_⟩
    obtain ⟨x, hx, hxB⟩ := (hbig hB hne ξ).nonempty
    exact ⟨x, hxB, hd hx⟩
  · -- the moves of ONE are dense
    refine hdense.2 fun B hB hne ↦ ?_
    have h1 : (⋃ i, {x : P | blk x = blk (h i)}).Finite := finite_iUnion fun i ↦ finite_block _
    obtain ⟨x, hx, hx'⟩ := ((hbig' hB hne).infinite.sdiff h1).nonempty
    exact ⟨x, hx, fun i hi ↦ hx' (mem_iUnion.2 ⟨i, hi.symm⟩)⟩
  · -- the points chosen by TWO lie in different blocks
    obtain ⟨C, hC, hne, hCt⟩ := hopen' hdt
    obtain ⟨k, c, hc, h2, hk⟩ := hbig' hC hne 2
    obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.1 h2
    obtain ⟨i, rfl⟩ := hCt (hc hx)
    obtain ⟨j, rfl⟩ := hCt (hc hy)
    have h3 : blk (t i) = blk (t j) := (hk _ hx).trans (hk _ hy).symm
    rcases lt_trichotomy i j with h | rfl | h
    · exact ht j ⟨i, h⟩ h3
    · exact hxy rfl
    · exact ht i ⟨j, h⟩ h3.symm

end TopologyByExample.OpenProblems.Resolved.IrresolvableGame

end
