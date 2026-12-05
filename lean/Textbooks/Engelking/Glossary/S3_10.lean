module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_5
public import Engelking.Glossary.S3_1
public import Engelking.Glossary.S3_2

@[expose] public section

/-!
# Glossary for Engelking, Section 3.10 (Countably compact spaces. Pseudocompact spaces. Sequentially compact spaces)

Conventions (book pp. 205–216):

* "Compact" is Engelking's notion, `Engelking.IsCompactSpace` (§3.1): Hausdorff and quasi-compact. The book's
  "bicompact space" (3.10.D.bicompact) is this same notion; the book's terminology note there says that
  compact spaces used to be called bicompact. No new Lean definition is needed.
* A *countably compact space* is Hausdorff and every countable open cover has a finite subcover. Covers are
  unindexed here, i.e. `Set (Set X)`, and a countable cover is a countable set of open sets (D1).
* A *pseudocompact space* is a Tychonoff space on which every continuous real-valued function is bounded.
* A *sequentially compact space* is Hausdorff and every sequence has a convergent subsequence.
* Neighbourhoods are open sets containing the point (`Engelking.IsNbhd`, §1.1). Inclusion `⊂` in the book
  means `⊆`.
* Item ids refer to `items/3.10.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Countably compact spaces (3.10.D.countably-compact) -/

/-- Engelking 3.10.D.countably-compact: `X` is a *countably compact space* if `X` is a Hausdorff space and every
countable open cover of `X` has a finite subcover. An open cover is a set `𝒰` of open sets with `⋃ 𝒰 = X`
(covers unindexed, as in D1). -/
def IsCountablyCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ 𝒰 : Set (Set X), 𝒰.Countable → (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Finite ∧ ⋃₀ 𝒱 = univ

/-- Engelking 3.10.D.countably-compact (bridge): Engelking's countably compact space is Mathlib's
`CountablyCompactSpace` together with `T2Space`. -/
theorem isCountablyCompactSpace_iff {X : Type u} [TopologicalSpace X] :
    IsCountablyCompactSpace X ↔ T2Space X ∧ CountablyCompactSpace X := by
  constructor
  · rintro ⟨h2, hc⟩
    refine ⟨h2, ⟨?_⟩⟩
    rw [isCountablyCompact_iff_countable_open_cover']
    intro U hU hcov
    have hcov' : ⋃₀ Set.range U = univ := by
      rw [Set.sUnion_range]
      exact univ_subset_iff.1 hcov
    obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
      hc (Set.range U) (Set.countable_range U) (by rintro _ ⟨i, rfl⟩; exact hU i) hcov'
    have hch : ∀ V ∈ 𝒱, ∃ i, U i = V := by
      intro V hV
      obtain ⟨i, rfl⟩ := h𝒱sub hV
      exact ⟨i, rfl⟩
    choose! g hg using hch
    refine ⟨g '' 𝒱, h𝒱fin.image g, ?_⟩
    intro x _
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; trivial
    obtain ⟨V, hV, hxV⟩ := hx
    rw [mem_iUnion₂]
    exact ⟨g V, mem_image_of_mem g hV, by rw [hg V hV]; exact hxV⟩
  · rintro ⟨h2, hc⟩
    refine ⟨h2, ?_⟩
    intro 𝒰 hcount hopen hcov
    have hAU : (univ : Set X) ⊆ ⋃ V ∈ 𝒰, V := by
      rw [← Set.sUnion_eq_biUnion]
      exact univ_subset_iff.2 hcov
    obtain ⟨t, ht, htfin, hsub⟩ :=
      hc.isCountablyCompact_univ.elim_finite_subcover_image (U := fun V : Set X => V) hcount
        (fun V hV => hopen V hV) hAU
    refine ⟨t, ht, htfin, ?_⟩
    rw [Set.sUnion_eq_biUnion]
    exact univ_subset_iff.1 hsub

/-- Engelking 3.10.D.countably-compact (consequence of the definition): every compact space in Engelking's sense
(Hausdorff and quasi-compact, 3.1.D) is countably compact. -/
theorem IsCompactSpace.isCountablyCompactSpace {X : Type u} [TopologicalSpace X] (h : IsCompactSpace X) :
    IsCountablyCompactSpace X := by
  have := h.2
  exact isCountablyCompactSpace_iff.2 ⟨h.1, ⟨isCompact_univ.isCountablyCompact⟩⟩

/-! ## Bicompact spaces (3.10.D.bicompact)

Terminology only: the book's "bicompact space" is Engelking's compact space `Engelking.IsCompactSpace`
(3.1.D.compact-space), and no new definition is introduced. -/

/-! ## Pseudocompact spaces (3.10.D.pseudocompact) -/

/-- Engelking 3.10.D.pseudocompact: `X` is a *pseudocompact space* if `X` is a Tychonoff space and every
continuous real-valued function on `X` is bounded (3.2.D.bounded, `IsBoundedFunction`). -/
def IsPseudocompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  IsTychonoff X ∧ ∀ f : X → ℝ, Continuous f → IsBoundedFunction f

/-- Engelking 3.10.D.pseudocompact-attains-bounds, auxiliary step: a continuous real function that is bounded above
attains its supremum, provided every continuous real function on `X` is bounded above. -/
theorem exists_max_of_bddAbove {X : Type*} [TopologicalSpace X] [Nonempty X]
    (hbd : ∀ g : X → ℝ, Continuous g → BddAbove (Set.range g)) {f : X → ℝ} (hf : Continuous f) :
    ∃ a, ∀ x, f x ≤ f a := by
  by_contra hcon
  push Not at hcon
  set M := sSup (Set.range f) with hM
  have hle : ∀ x, f x ≤ M := fun x => le_csSup (hbd f hf) ⟨x, rfl⟩
  have hlt : ∀ x, f x < M := fun x => by
    obtain ⟨y, hy⟩ := hcon x
    exact lt_of_lt_of_le hy (hle y)
  have hcont : Continuous fun x => (M - f x)⁻¹ :=
    (continuous_const.sub hf).inv₀ (fun x => (sub_pos.2 (hlt x)).ne')
  obtain ⟨C, hC⟩ := hbd _ hcont
  set N : ℝ := max C 0 + 1 with hN
  have hNpos : 0 < N := by
    have := le_max_right C 0
    linarith
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ :=
    exists_lt_of_lt_csSup (Set.range_nonempty f) (show M - 1 / N < M by linarith [one_div_pos.2 hNpos])
  have hd : 0 < M - f x := sub_pos.2 (hlt x)
  have hd' : M - f x < 1 / N := by linarith
  have h3 : N < (M - f x)⁻¹ := by
    have := one_div_lt_one_div_of_lt hd hd'
    rwa [one_div_one_div, one_div] at this
  have h4 : (M - f x)⁻¹ ≤ C := hC ⟨x, rfl⟩
  have h5 : C ≤ max C 0 := le_max_left C 0
  linarith

/-- Engelking 3.10.D.pseudocompact-attains-bounds (bridge, the book's "one can readily check"): for a nonempty space,
`X` is pseudocompact iff `X` is Tychonoff and every continuous real-valued function on `X` attains its bounds
(there are `a, b` with `f b ≤ f x ≤ f a` for all `x`). -/
theorem isPseudocompactSpace_iff_attainsBounds {X : Type u} [TopologicalSpace X] [Nonempty X] :
    IsPseudocompactSpace X ↔
      IsTychonoff X ∧ ∀ f : X → ℝ, Continuous f → ∃ a b : X, ∀ x, f b ≤ f x ∧ f x ≤ f a := by
  constructor
  · rintro ⟨ht, hb⟩
    refine ⟨ht, fun f hf => ?_⟩
    have hbd : ∀ g : X → ℝ, Continuous g → BddAbove (Set.range g) := fun g hg =>
      (isBoundedFunction_iff.1 (hb g hg)).1
    obtain ⟨a, ha⟩ := exists_max_of_bddAbove hbd hf
    obtain ⟨b, hbb⟩ := exists_max_of_bddAbove hbd hf.neg
    refine ⟨a, b, fun x => ⟨?_, ha x⟩⟩
    have h1 : -f x ≤ -f b := hbb x
    linarith
  · rintro ⟨ht, hat⟩
    refine ⟨ht, fun f hf => ?_⟩
    obtain ⟨a, b, hab⟩ := hat f hf
    rw [isBoundedFunction_iff]
    constructor
    · exact ⟨f a, by rintro _ ⟨x, rfl⟩; exact (hab x).2⟩
    · exact ⟨f b, by rintro _ ⟨x, rfl⟩; exact (hab x).1⟩

/-! ## Sequentially compact spaces (3.10.D.sequentially-compact) -/

/-- Engelking 3.10.D.sequentially-compact: `X` is a *sequentially compact space* if `X` is a Hausdorff space and
every sequence of points of `X` has a convergent subsequence. -/
def IsSequentiallyCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ SeqCompactSpace X

/-- Engelking 3.10.D.sequentially-compact (bridge): Engelking's sequentially compact space is Mathlib's
`SeqCompactSpace` together with `T2Space`. -/
theorem isSequentiallyCompactSpace_iff {X : Type u} [TopologicalSpace X] :
    IsSequentiallyCompactSpace X ↔ T2Space X ∧ SeqCompactSpace X :=
  Iff.rfl

/-- Engelking 3.10.30 (API for 3.10.D.sequentially-compact): a sequentially compact space is countably compact. -/
theorem IsSequentiallyCompactSpace.isCountablyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsSequentiallyCompactSpace X) : IsCountablyCompactSpace X :=
  isCountablyCompactSpace_iff.2 ⟨h.1, ⟨h.2.isSeqCompact_univ.isCountablyCompact⟩⟩

/-! ## Locally sequentially compact spaces (3.10.D.locally-sequentially-compact) -/

/-- Engelking 3.10.D.locally-sequentially-compact: `X` is a *locally sequentially compact space* if for every
`x ∈ X` and every neighbourhood `U` of `x` (an open set containing `x`, `IsNbhd`) there is a neighbourhood `V`
of `x` such that the closure `V̄` is a sequentially compact subspace (`IsSequentiallyCompactSpace`) and
`V̄ ⊆ U`. -/
def IsLocallySequentiallyCompactSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (U : Set X), IsNbhd x U →
    ∃ V : Set X, IsNbhd x V ∧ closure V ⊆ U ∧ IsSequentiallyCompactSpace ↥(closure V)

/-! ## Named spaces introduced in §3.10 -/

/-- Engelking 3.10.17 (Example): the space `X` of points `{x_t}` of the cube `I^ℝ = ∏_{t∈ℝ} I_t`
(`I = [0,1]`, product topology) having at most countably many coordinates distinct from zero. This is the
subspace of the product, so its topology is the subspace topology inherited from the product. -/
abbrev Example31017Space : Type := {x : ℝ → unitInterval // {t : ℝ | x t ≠ 0}.Countable}

/-- Engelking 3.10.17 (named-space check): the open sets of `Example31017Space` are exactly the traces on it of open
sets of the cube `ℝ → unitInterval`, so the topology used in Lean is the intended one. -/
theorem isOpen_example31017Space {A : Set Example31017Space} :
    IsOpen A ↔ ∃ V : Set (ℝ → unitInterval), IsOpen V ∧ Subtype.val ⁻¹' V = A :=
  isOpen_induced_iff

end Engelking
