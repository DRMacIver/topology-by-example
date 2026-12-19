/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiCompact
import TopologyByExample.OpenProblems.Resolved.SeparatedMad
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A nonseparable compactum with functionally countable deleted square

This answers Problems 75, 76 and 77 of V. V. Tkachuk, *Cₚ-theory in 2022*,
Questions and Answers in General Topology 41 (2023), 75–133, p. 120.

Start with the discrete reals. For each member of an almost disjoint family
of countable sets add a point to which that set converges. Compactify by
one further point. We choose the family so that any uncountable matching
off the diagonal meets some rectangle of two distinct members infinitely
often. A rational cut separating infinitely many matched pairs lets us use
a maximal family of sets that are eventually on one side of each cut.

For a continuous real function on the deleted square, each row at an
isolated point takes its value at infinity except in countably many columns.
Look for a matching of exceptions with deviation at least a fixed positive
number. Insist that of the two cross entries between any two pairs, at least
one is ordinary. If the matching were uncountable, continuity at the two
distinct added points would force the oscillation in each row of a tail
rectangle to be small. Two surviving pairs contradict this.

Maximality of such matchings gives a countable cover of the exceptions by
rows and columns. The density argument below then gives countable
range on the entire deleted square.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Resolved.PsiCompact
open TopologyByExample.OpenProblems.Resolved.PsiCompact.Space

namespace TopologyByExample.OpenProblems.Resolved.PuncturedMad

open QagtPartQ3

/-! ## Continuity at the added points -/

/-- At the limit of the cocountable filter there are only countably many exceptions. -/
public theorem thin_values {X : Type} [TopologicalSpace X] {p : X}
    (ht : Tendsto (id : X → X) cocountable (𝓝 p))
    {g : X → ℝ} (hg : ContinuousAt g p) : {x | g x ≠ g p}.Countable := by
  have ht' : Tendsto g cocountable (𝓝 (g p)) := hg.tendsto.comp ht
  have small (n : ℕ) : ((g ⁻¹' Metric.ball (g p) (1 / (n + 1)))ᶜ).Countable :=
    mem_cocountable.mp (ht' (Metric.ball_mem_nhds _ (by positivity)))
  apply (countable_iUnion small).mono
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr (show g x ≠ g p from hx))
  exact mem_iUnion.mpr ⟨n, fun h ↦ lt_asymm hn (Metric.mem_ball.mp h)⟩

/-- Continuity at two limits gives uniform control except for finitely many rows and columns. -/
public theorem small_rectangle {X : Type} [TopologicalSpace X] {j : ℝ → X}
    {a b : Set ℝ} {p q : X}
    (hp : Tendsto (fun x : a ↦ j x.val) cofinite (𝓝 p))
    (hq : Tendsto (fun x : b ↦ j x.val) cofinite (𝓝 q))
    {F : X → X → ℝ} (hc : ContinuousAt (Function.uncurry F) (p, q))
    (ε : ℝ) (he : 0 < ε) :
    ∃ s t : Set ℝ, s.Finite ∧ t.Finite ∧
      ∀ x ∈ a \ s, ∀ y ∈ b \ t, ∀ z ∈ b \ t, |F (j x) (j y) - F (j x) (j z)| < ε := by
  obtain ⟨U, hu, V, hv, h⟩ := mem_nhds_prod_iff.mp
    (hc.preimage_mem_nhds (Metric.ball_mem_nhds _ (half_pos he)))
  have outside {d : Set ℝ} {W : Set X}
      (hw : (fun x : d ↦ j x.val) ⁻¹' W ∈ cofinite) :
      ∃ s : Set ℝ, s.Finite ∧ ∀ x ∈ d \ s, j x ∈ W := by
    refine ⟨_, (mem_cofinite.mp hw).image Subtype.val, ?_⟩
    rintro x ⟨hx, hs⟩
    exact by_contra fun hn ↦ hs ⟨⟨x, hx⟩, hn, rfl⟩
  obtain ⟨s, hs, hx⟩ := outside (hp hu)
  obtain ⟨t, ht, hy⟩ := outside (hq hv)
  refine ⟨s, t, hs, ht, fun x hxs y hyt z hzt ↦ ?_⟩
  have near (w : ℝ) (hw : w ∈ b \ t) : dist (F (j x) (j w)) (F p q) < ε / 2 :=
    Metric.mem_ball.mp (h (a := (j x, j w)) ⟨hx x hxs, hy w hw⟩)
  rw [← Real.dist_eq]
  exact (dist_triangle_right _ _ (F p q)).trans_lt
    ((add_lt_add (near y hyt) (near z hzt)).trans_eq (add_halves ε))

/-! ## From a countable cover to countable range

Let a function on the deleted square have a usual value in each ordinary row
and column, given by evaluation at a distinguished point. Suppose that on a
dense set the exceptions lie in countably many rows and columns. After
absorbing the exceptions in those rows into the list of columns, all other
columns agree. Continuity extends this to the whole space. Testing on the
countably many listed columns and one further column now suffices to
distinguish rows. Consequently all but countably many rows agree on their
common domains and the function has countable range.
-/

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem outside {Y : Type} [Uncountable Y] {s : Set Y} (hs : s.Countable) :
    ∃ x, x ∉ s :=
  nonempty_compl.mpr fun he ↦ not_countable_univ (he ▸ hs)

private theorem from_dense {j : ℝ → X} (hd : Dense (range j)) {a b x : X}
    {f g : X → ℝ} (hf : ContinuousAt f x) (hg : ContinuousAt g x)
    (ha : x ≠ a) (hb : x ≠ b)
    (h : ∀ i, j i ≠ a → j i ≠ b → f (j i) = g (j i)) : f x = g x := by
  have := mem_closure_iff_nhdsWithin_neBot.mp (hd x)
  apply tendsto_nhds_unique_of_eventuallyEq
    (hf.continuousWithinAt (s := range j)) (hg.continuousWithinAt (s := range j))
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (isOpen_ne_fun continuous_id continuous_const |>.mem_nhds ha),
    mem_nhdsWithin_of_mem_nhds (isOpen_ne_fun continuous_id continuous_const |>.mem_nhds hb)]
    with z hz hza hzb
  obtain ⟨i, rfl⟩ := hz
  exact h i hza hzb

private theorem common_rows {j : ℝ → X} (hd : Dense (range j)) {p : X}
    (hp : ∀ i, j i ≠ p) {F : X → X → ℝ}
    (hrow : ∀ x y, x ≠ y → ContinuousAt (F x) y)
    (hcol : ∀ x y, x ≠ y → ContinuousAt (fun z ↦ F z y) x)
    (hc : ∀ y, y ≠ p → {x | F x y ≠ F p y}.Countable)
    {t : Set ℝ} (ht : t.Countable)
    (h : ∀ i k, k ∉ t → j i ≠ j k → F (j i) (j k) = F (j i) p) :
    ∃ E : Set X, E.Countable ∧ p ∈ E ∧
      ∀ x ∉ E, ∀ z ∉ E, ∀ y, x ≠ y → z ≠ y → F x y = F z y := by
  obtain ⟨k, hk⟩ := outside ht
  have good (x : X) (hx : x ≠ p) (i : ℝ) (hi : i ∉ t) (hxi : x ≠ j i) :
      F x (j i) = F x p :=
    from_dense hd (hcol _ _ hxi) (hcol _ _ hx) hxi hx fun n hn _ ↦ h n i hi hn
  let E := ⋃ i ∈ insert k t, {x | F x (j i) ≠ F p (j i)}
  have he : E.Countable := (ht.insert k).biUnion fun i _ ↦ hc _ (hp i)
  have agree (x : X) (hx : x ∉ insert p E) (i : ℝ) (hi : i ∈ insert k t) :
      F x (j i) = F p (j i) := by
    by_contra ne
    exact hx (Or.inr (mem_iUnion₂.mpr ⟨i, hi, ne⟩))
  refine ⟨insert (j k) (insert p E), (he.insert p).insert _, by simp, ?_⟩
  intro x hx z hz y hxy hzy
  simp only [mem_insert_iff, not_or] at hx hz
  have same : F x p = F z p := by
    rw [← good x hx.2.1 k hk hx.1, ← good z hz.2.1 k hk hz.1]
    exact (agree x (by simp [hx.2]) k (by simp)).trans
      (agree z (by simp [hz.2]) k (by simp)).symm
  apply from_dense hd (hrow _ _ hxy) (hrow _ _ hzy) hxy.symm hzy.symm
  intro i hix hiz
  by_cases hi : i ∈ t
  · exact (agree x (by simp [hx.2]) i (Or.inr hi)).trans
      (agree z (by simp [hz.2]) i (Or.inr hi)).symm
  · rw [good x hx.2.1 i hi hix.symm, good z hz.2.1 i hi hiz.symm, same]

private theorem few_values {Y : Type} {f : Y → ℝ} {c : ℝ}
    (h : {y | f y ≠ c}.Countable) : (range f).Countable := by
  apply ((h.image f).insert c).mono
  rintro _ ⟨y, rfl⟩
  by_cases hy : f y = c
  · exact Or.inl hy
  · exact Or.inr ⟨y, hy, rfl⟩

/-- A countable cover on a dense set suffices to control the whole deleted square. -/
public theorem countable_values {j : ℝ → X} (hj : Function.Injective j)
    (hd : Dense (range j)) {p : X} (hp : ∀ i, j i ≠ p) (F : X → X → ℝ)
    (hrow : ∀ x y, x ≠ y → ContinuousAt (F x) y)
    (hcol : ∀ x y, x ≠ y → ContinuousAt (fun z ↦ F z y) x)
    (hr : ∀ x, x ≠ p → {y | F x y ≠ F x p}.Countable)
    (hc : ∀ y, y ≠ p → {x | F x y ≠ F p y}.Countable)
    {s t : Set ℝ} (hs : s.Countable) (ht : t.Countable)
    (h : ∀ i ∉ s, ∀ k ∉ t, i ≠ k → F (j i) (j k) = F (j i) p) :
    {v | ∃ x y, x ≠ y ∧ F x y = v}.Countable := by
  have : Uncountable X := hj.uncountable
  let T := t ∪ ⋃ i ∈ s, {k | F (j i) (j k) ≠ F (j i) p}
  have hT : T.Countable := ht.union (hs.biUnion fun i _ ↦ (hr _ (hp i)).preimage hj)
  have all_rows : ∀ i k, k ∉ T → j i ≠ j k → F (j i) (j k) = F (j i) p := by
    intro i k hk hne
    by_cases hi : i ∈ s
    · exact by_contradiction fun ne ↦ hk (Or.inr (mem_iUnion₂.mpr ⟨i, hi, ne⟩))
    · exact h i hi k (fun hkt ↦ hk (Or.inl hkt)) (fun e ↦ hne (congrArg j e))
  obtain ⟨E, he, pe, heq⟩ := common_rows hd hp hrow hcol hc hT all_rows
  obtain ⟨r, hrE⟩ := outside he
  have rp : r ≠ p := fun e ↦ hrE (e.symm ▸ pe)
  have ex : (⋃ x ∈ E \ {p}, range (F x)).Countable :=
    (he.mono sdiff_subset).biUnion fun x hx ↦ few_values (hr x hx.2)
  apply ((ex.union (few_values (hr r rp))).union (few_values (hc r rp))).mono
  rintro _ ⟨x, y, hxy, rfl⟩
  by_cases hy : r = y
  · subst y
    exact Or.inr ⟨x, rfl⟩
  left
  by_cases hx : x = p
  · subst x
    obtain ⟨z, hz⟩ := outside ((he.union (hc y hxy.symm)).insert y)
    simp only [mem_insert_iff, mem_union, mem_ofPred_eq, not_or, not_not] at hz
    exact Or.inr ⟨y, (heq r hrE z hz.2.1 y hy hz.1).trans hz.2.2⟩
  by_cases he' : x ∈ E
  · exact Or.inl (mem_iUnion₂.mpr ⟨x, ⟨he', hx⟩, y, rfl⟩)
  · exact Or.inr ⟨y, heq r hrE x he' y hy hxy⟩

/-! ## Application to the compactification -/

/-- The matching property is sufficient for functional countability. -/
public theorem deleted_square (A : Set (Set ℝ))
    (hc : ∀ a : A, a.val.Countable) (hi : ∀ a : A, a.val.Infinite)
    (had : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite)
    (hit : ∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ),
      Function.Injective x → Function.Injective y → (∀ i, x i ≠ y i) →
      ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite) :
    IsFunctionallyCountable {p : Space A × Space A | p.1 ≠ p.2} := by
  classical
  have : T2Space (Space A) := hausdorff had
  intro f
  let F (x y : Space A) : ℝ := if h : x ≠ y then f ⟨(x, y), h⟩ else 0
  have hcont : ContinuousOn (Function.uncurry F) {p | p.1 ≠ p.2} := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    convert f.continuous using 1
    funext p
    exact dite_eq_left p.property
  have off (x y : Space A) (h : x ≠ y) : ContinuousAt (Function.uncurry F) (x, y) :=
    hcont.continuousAt ((isOpen_ne_fun continuous_fst continuous_snd).mem_nhds h)
  have row (x y : Space A) (h : x ≠ y) : ContinuousAt (F x) y :=
    (off x y h).comp (f := fun z ↦ (x, z)) (x := y) (continuousAt_const.prodMk continuousAt_id)
  have col (x y : Space A) (h : x ≠ y) : ContinuousAt (fun z ↦ F z y) x :=
    (off x y h).comp (f := fun z ↦ (z, y)) (x := x) (continuousAt_id.prodMk continuousAt_const)
  have hr (x : Space A) (hx : x ≠ Space.star) : {y | F x y ≠ F x Space.star}.Countable :=
    thin_values (tendsto_id_star hc) (row x Space.star hx)
  have hk (y : Space A) (hy : y ≠ Space.star) : {x | F x y ≠ F Space.star y}.Countable :=
    thin_values (tendsto_id_star hc) (col Space.star y hy.symm)
  have hinj : Function.Injective (pt (𝒜 := A)) := fun _ _ e ↦ pt.inj e
  have hp : ∀ x, pt (𝒜 := A) x ≠ Space.star := by simp
  obtain ⟨s, t, hs, ht, h⟩ := countable_cover A hit
    (fun x y ↦ F (pt x) (pt y)) (fun x ↦ F (pt x) Space.star)
    (fun x ↦ (hr _ (hp x)).preimage hinj)
    (fun a b hab ↦ small_rectangle (j := pt (𝒜 := A)) (tendsto_pt a) (tendsto_pt b)
      (F := F) (off (tip a) (tip b) (fun e ↦ hab (tip.inj e))))
  apply (countable_values hinj (dense_pt hc hi) hp F row col hr hk hs ht h).mono
  rintro _ ⟨p, rfl⟩
  exact ⟨p.val.1, p.val.2, p.property, dite_eq_left p.property⟩

/-- One compact Hausdorff example simultaneously fails separability, metrizability
and the countable chain condition. -/
public theorem example_space :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ¬ SeparableSpace X ∧ ¬ MetrizableSpace X ∧ ¬ topCellularity X ≤ Cardinal.aleph0 ∧
      IsFunctionallyCountable {p : X × X | p.1 ≠ p.2} := by
  obtain ⟨A, ha, hd, hit⟩ := exists_family
  have ad : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite :=
    fun a b h ↦ hd _ a.property _ b.property (fun e ↦ h (Subtype.ext e))
  exact ⟨Space A, inferInstance, inferInstance, hausdorff ad, not_separable A,
    nonmetrizable A, not_ccc A, deleted_square A (fun a ↦ (ha _ a.property).1)
      (fun a ↦ (ha _ a.property).2) ad hit⟩

/-- Tkachuk's Problem 75, TBE-OP-0439. -/
public theorem nonmetrizable_example :
    TkachukZfcNonmetrizableCompactPuncturedSquareFuncCountable := by
  obtain ⟨X, t, hc, ht, _, hm, _, hf⟩ := example_space
  exact ⟨X, t, hc, ht, hm, hf⟩

/-- Tkachuk's Problem 76, TBE-OP-0827. -/
public theorem not_separable_implication :
    ¬ TkachukCompactPuncturedSquareFuncCountableSeparable := by
  obtain ⟨X, t, hc, ht, hn, _, _, hf⟩ := example_space
  exact fun h ↦ hn (h X hc ht hf)

/-- Tkachuk's Problem 77, TBE-OP-3184. -/
public theorem not_cellularity_implication :
    ¬ TkachukSigmaCompactPuncturedSquareFuncCountableCcc := by
  obtain ⟨X, t, hc, ht, _, _, hn, hf⟩ := example_space
  exact fun h ↦ hn (h X inferInstance inferInstance hf)

assert_standard_axioms nonmetrizable_example
assert_standard_axioms not_separable_implication
assert_standard_axioms not_cellularity_implication

end TopologyByExample.OpenProblems.Resolved.PuncturedMad
