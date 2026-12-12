/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3062.FreeSets
public import TopologyByExample.Spaces.ConcentricCircles
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.OpenProblems.Definitions

/-!
# The space for TBE-OP-3062

Let `ι = Set ℝ`, so that `#ι = 2^𝔠`, and let `K = ι → Bool` be the Cantor cube. Its points `z α`
(the indicator of `{α}`) form a discrete subset. Let `L` be the Alexandroff duplicate of `K`,
whose outer points are isolated and dense, and let `ℕ∞ = OnePoint ℕ`. The space is
`(L × ℕ) ∪ ({inner (z α) | α ∈ ι} × {∞}) ⊆ L × ℕ∞`, a variant of M. V. Matveev's space
`(Dᵏ × ω) ∪ (Z × {ω})` (in the form described by Y.-K. Song), with the Cantor cube replaced by its
Alexandroff duplicate.

The main step is `exists_closed_discrete_star`: for every open cover `𝒰` and every dense set
`D` there is a countable closed discrete `E ⊆ D` with `St(E, 𝒰) = X`. The top points are reached
through a countable set of points of `K`, built from a colouring of the finite set mapping
given by the basic neighbourhoods of the points `z α` (`FreeSets.lean`); a pair of coordinates
`γ₀, γ₁` that no relevant neighbourhood mentions keeps the chosen points away from the top
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologyByExample.AlexandroffDuplicate OnePoint
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

/-- The index set, of cardinality `2^𝔠`. -/
abbrev Idx : Type := Set ℝ

/-- The Cantor cube `2^Idx`. -/
abbrev Cube : Type := Idx → Bool

/-- The Alexandroff duplicate of the Cantor cube. -/
abbrev Dup : Type := AlexandroffDuplicate Cube

open Classical in
/-- The indicator of a singleton. -/
def z (α : Idx) : Cube := fun β => decide (β = α)

/-- The points of `Dup × OnePoint ℕ` making up the space. -/
def carrier : Set (Dup × OnePoint ℕ) :=
  {p | p.2 ≠ ∞ ∨ ∃ α, p.1 = inner (z α)}

/-- The space: levels `Dup × {n}` and the top points `(inner (z α), ∞)`. -/
abbrev Space : Type := ↥carrier

/-- The point `(l, n)` of the `n`th level. -/
def pt (l : Dup) (n : ℕ) : Space := ⟨(l, (n : OnePoint ℕ)), Or.inl (OnePoint.coe_ne_infty n)⟩

/-- The top point over `α`. -/
def topPt (α : Idx) : Space := ⟨(inner (z α), ∞), Or.inr ⟨α, rfl⟩⟩

/-- The cylinder of points agreeing with `y` on `G`. -/
def cyl (G : Finset Idx) (y : Cube) : Set Cube := {x | ∀ β ∈ G, x β = y β}

/-- A point lies in its own cylinders. -/
theorem mem_cyl_self (G : Finset Idx) (y : Cube) : y ∈ cyl G y := fun _ _ => rfl

/-- Cylinders are open. -/
theorem isOpen_cyl (G : Finset Idx) (y : Cube) : IsOpen (cyl G y) := by
  have : cyl G y = ⋂ β ∈ G, (fun x : Cube => x β) ⁻¹' {y β} := by
    ext x; simp [cyl]
  rw [this]
  exact isOpen_biInter_finset fun β _ => (isOpen_discrete _).preimage (continuous_apply β)

/-- Every neighbourhood in the Cantor cube contains a cylinder. -/
theorem exists_cyl_subset {y : Cube} {V : Set Cube} (hV : V ∈ 𝓝 y) :
    ∃ G : Finset Idx, cyl G y ⊆ V := by
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hsub⟩ := hV
  refine ⟨hI.toFinset, fun x hx => hsub fun i hi => ?_⟩
  have := hx i (hI.mem_toFinset.2 hi)
  rw [this]
  exact mem_of_mem_nhds (ht i)

/-- A neighbourhood of `∞` in `OnePoint ℕ` contains a tail of `ℕ`. -/
theorem eventually_coe_mem {M : Set (OnePoint ℕ)} (hM : M ∈ 𝓝 (∞ : OnePoint ℕ)) :
    ∃ m : ℕ, ∀ j ≥ m, ((j : ℕ) : OnePoint ℕ) ∈ M := by
  have h := OnePoint.tendsto_coe_infty (X := ℕ) hM
  rw [Filter.coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at h
  exact Filter.eventually_atTop.1 h

/-- Basic neighbourhoods of the points `(inner y, k)`. -/
theorem exists_basic {y : Cube} {k : OnePoint ℕ} {u : Set (Dup × OnePoint ℕ)}
    (hu : u ∈ 𝓝 (inner y, k)) :
    ∃ G : Finset Idx, ∃ M ∈ 𝓝 k, ∀ q : Dup, ∀ k' ∈ M, fst q ∈ cyl G y → q ≠ outer y →
      (q, k') ∈ u := by
  obtain ⟨W, hW, M, hM, hWM⟩ := mem_nhds_prod_iff.1 hu
  obtain ⟨V, hV, hVW⟩ := mem_nhds_inner_iff.1 hW
  obtain ⟨G, hG⟩ := exists_cyl_subset hV
  exact ⟨G, M, hM, fun q k' hk' hq hne => hWM ⟨hVW q (hG hq) hne, hk'⟩⟩

/-- The inclusion of a level is continuous. -/
theorem continuous_pt (n : ℕ) : Continuous fun l : Dup => pt l n :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The natural numbers are isolated in `OnePoint ℕ`. -/
theorem isOpen_coe_singleton (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)

/-- The outer points of the levels are isolated. -/
theorem isOpen_singleton_pt_outer (x : Cube) (n : ℕ) : IsOpen ({pt (outer x) n} : Set Space) := by
  have : ({pt (outer x) n} : Set Space) =
      Subtype.val ⁻¹' ({outer x} ×ˢ {(n : OnePoint ℕ)}) := by
    ext ⟨⟨l, k⟩, hp⟩
    simp only [mem_singleton_iff, mem_preimage, mem_prod, pt, Subtype.ext_iff, Prod.ext_iff]
  rw [this]
  exact ((isOpen_singleton_outer x).prod (isOpen_coe_singleton n)).preimage
    continuous_subtypeVal

/-- The `n`th level. -/
def level (n : ℕ) : Set Space := {p | p.val.2 = (n : OnePoint ℕ)}

/-- Each level is open. -/
theorem isOpen_level (n : ℕ) : IsOpen (level n) :=
  (isOpen_coe_singleton n).preimage (continuous_snd.comp continuous_subtypeVal)

/-- The point `pt l n` lies on the `n`th level. -/
theorem pt_mem_level (l : Dup) (n : ℕ) : pt l n ∈ level n := rfl

/-- Every point is on a level or a top point. -/
theorem pt_or_top (p : Space) : (∃ l n, p = pt l n) ∨ ∃ α, p = topPt α := by
  obtain ⟨⟨l, k⟩, hp⟩ := p
  induction k using OnePoint.rec with
  | infty =>
    rcases hp with h | ⟨α, h⟩
    · exact (h rfl).elim
    · right; exact ⟨α, Subtype.ext (Prod.ext h rfl)⟩
  | coe n => left; exact ⟨l, n, rfl⟩

/-- The index set is uncountable. -/
theorem uncountable_idx : ¬ Countable Idx := fun _ =>
  Cardinal.not_countable_real (countable_univ_iff.2
    (Function.Injective.countable (f := fun x : ℝ => ({x} : Set ℝ)) singleton_injective))

/-- A countable set of indices misses some index. -/
theorem exists_not_mem_of_countable {s : Set Idx} (hs : s.Countable) : ∃ x, x ∉ s := by
  by_contra! h
  exact uncountable_idx (countable_univ_iff.1 (hs.mono fun x _ => h x))

/-! ### The countable set reaching the top points -/

section TopSet

variable (Gt : Idx → Finset Idx) (c : Idx → ℕ) (γ₀ γ₁ : Idx)

/-- The colour classes. -/
def cls (m : ℕ) : Cube := fun β => decide (c β = m)

open Classical in
/-- A colour class with `γ₀, γ₁` added. -/
def cls' (m : ℕ) : Cube := fun β => cls c m β || decide (β = γ₀) || decide (β = γ₁)

/-- The countable family. -/
def sq (k : ℕ) : Cube := if Even k then cls c (k / 2) else cls' c γ₀ γ₁ (k / 2)

open Classical in
/-- A representative of each nonempty colour class. -/
def rep (m : ℕ) : Idx := if h : ∃ α, c α = m then h.choose else ∅

open Classical in
/-- The second element of the colour class of `α`, if any. -/
def other (α : Idx) : Idx :=
  if h : ∃ β, β ≠ α ∧ c β = c α then h.choose else α

open Classical in
/-- The finite set separating `z α` from the family. -/
def sepSet (α : Idx) : Finset Idx := {α, γ₀, γ₁, other c α}

variable {Gt c γ₀ γ₁}

/-- Every basic neighbourhood of `z α` (determined by `Gt α`) contains a point of the family
other than `z α`. -/
theorem sq_reach (hc : ∀ a, ∀ b ∈ (Gt a).erase a, c b ≠ c a) (hγ : γ₀ ≠ γ₁)
    (hγ₀ : ∀ m, γ₀ ∉ Gt (rep c m)) (hγ₁ : ∀ m, γ₁ ∉ Gt (rep c m)) (α : Idx) :
    ∃ k, sq c γ₀ γ₁ k ∈ cyl (Gt α) (z α) ∧ sq c γ₀ γ₁ k ≠ z α := by
  have hmem : cls c (c α) ∈ cyl (Gt α) (z α) := by
    intro β hβ
    by_cases h : β = α
    · subst h; simp [cls, z]
    · have := hc α β (Finset.mem_erase.2 ⟨h, hβ⟩)
      simp [cls, z, this, h]
  by_cases hne : cls c (c α) ≠ z α
  · refine ⟨2 * c α, ?_⟩
    have : sq c γ₀ γ₁ (2 * c α) = cls c (c α) := by
      simp [sq, show (2 * c α) / 2 = c α by omega]
    rw [this]; exact ⟨hmem, hne⟩
  · push Not at hne
    have hsing : ∀ β, c β = c α ↔ β = α := fun β => by
      have := congrFun hne β
      simpa [cls, z] using this
    have hrep : rep c (c α) = α := by
      have h : ∃ β, c β = c α := ⟨α, rfl⟩
      simp only [rep, h, dite_true]
      exact (hsing _).1 h.choose_spec
    refine ⟨2 * c α + 1, ?_⟩
    have : sq c γ₀ γ₁ (2 * c α + 1) = cls' c γ₀ γ₁ (c α) := by
      have : ¬ Even (2 * c α + 1) := by simp
      simp [sq, this, show (2 * c α + 1) / 2 = c α by omega]
    rw [this]
    refine ⟨fun β hβ => ?_, fun h => ?_⟩
    · have h0 : β ≠ γ₀ := fun e => hγ₀ (c α) (by rw [hrep, ← e]; exact hβ)
      have h1 : β ≠ γ₁ := fun e => hγ₁ (c α) (by rw [hrep, ← e]; exact hβ)
      have := hmem β hβ
      simp only [cls'] at this ⊢
      simp [h0, h1, this]
    · have h0 := congrFun h γ₀
      have h1 := congrFun h γ₁
      simp only [cls', z] at h0 h1
      by_cases e : γ₀ = α
      · subst e; simp [Ne.symm hγ] at h1
      · simp [e] at h0

/-- Each `z α` is separated from the other points of the family by the finite set
`sepSet c γ₀ γ₁ α`. -/
theorem sq_sep (α : Idx) (hγ : γ₀ ≠ γ₁) (k : ℕ) (hk : sq c γ₀ γ₁ k ≠ z α) :
    ∃ β ∈ sepSet c γ₀ γ₁ α, sq c γ₀ γ₁ k β ≠ z α β := by
  by_cases he : Even k
  · simp only [sq, he, ite_true] at hk ⊢
    set m := k / 2
    by_cases hm : m = c α
    · -- the class of `α` has a second element
      have hex : ∃ β, β ≠ α ∧ c β = c α := by
        by_contra! h
        apply hk
        funext β
        by_cases hβ : β = α
        · subst hβ; simp [cls, z, hm]
        · simp [cls, z, hβ, hm, h β hβ]
      refine ⟨other c α, by simp [sepSet], ?_⟩
      have hspec := hex.choose_spec
      simp only [other, hex, dite_true, cls, z, hm, hspec.2, hspec.1]
      simp
    · exact ⟨α, by simp [sepSet], by simp [cls, z, Ne.symm hm]⟩
  · simp only [sq, he, ite_false] at hk ⊢
    by_cases e : α = γ₀
    · subst e
      exact ⟨γ₁, by simp [sepSet], by simp [cls', z, Ne.symm hγ]⟩
    · exact ⟨γ₀, by simp [sepSet], by simp [cls', z, Ne.symm e]⟩

end TopSet

/-! ### Auxiliary points and the main covering argument -/

open Classical in
/-- A point agreeing with `x` on `G`, equal to `true` at `γ₀, γ₁`, and different from `x`. -/
def yC (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : Cube := fun β =>
  if β ∈ G then x β else if β = γ₀ ∨ β = γ₁ then true else !x β

/-- `yC` agrees with `x` on `G`. -/
theorem yC_mem (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : yC γ₀ γ₁ G x ∈ cyl G x :=
  fun β hβ => by simp [yC, hβ]

/-- `yC` differs from `x`. -/
theorem yC_ne (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : yC γ₀ γ₁ G x ≠ x := by
  obtain ⟨β, hβ⟩ := exists_not_mem_of_countable
    ((G.finite_toSet.union (toFinite {γ₀, γ₁})).countable)
  simp only [mem_union, Finset.mem_coe, mem_insert_iff, mem_singleton_iff, not_or] at hβ
  intro h
  have := congrFun h β
  simp [yC, hβ.1, hβ.2.1, hβ.2.2] at this

/-- `yC` is `true` at `γ₀` and `γ₁` when they are not in `G`. -/
theorem yC_γ {γ₀ γ₁ γ : Idx} {G : Finset Idx} (x : Cube) (hγ : γ ∉ G) (h : γ = γ₀ ∨ γ = γ₁) :
    yC γ₀ γ₁ G x γ = true := by
  simp [yC, hγ, h]

/-- A point of the duplicate that is not inner is outer. -/
theorem eq_outer_of_ne_inner {l : Dup} (h : l ≠ inner (fst l)) : l = outer (fst l) := by
  induction l using AlexandroffDuplicate.induction with
  | inner y => exact (h rfl).elim
  | outer y => rfl

/-- Every dense set contains the outer points of the levels. -/
theorem mem_of_dense_of_outer {D : Set Space} (hD : Dense D) (x : Cube) (n : ℕ) :
    pt (outer x) n ∈ D := by
  obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty _ (isOpen_singleton_pt_outer x n)
    (singleton_nonempty _)
  rw [mem_singleton_iff.1 hp] at hpD
  exact hpD

/-- For every open cover and dense set there is a countable closed discrete subset of the dense
set whose star is the whole space. -/
theorem exists_closed_discrete_star (𝒰 : Set (Set Space)) (hU : ∀ U ∈ 𝒰, IsOpen U)
    (hcov : ⋃₀ 𝒰 = univ) (D : Set Space) (hD : Dense D) :
    ∃ E ⊆ D, E.Countable ∧ IsClosed E ∧ IsDiscrete E ∧ starSet E 𝒰 = univ := by
  classical
  have hmem : ∀ p : Space, ∃ U ∈ 𝒰, p ∈ U := fun p => by
    have : p ∈ ⋃₀ 𝒰 := hcov ▸ mem_univ p
    simpa only [mem_sUnion] using this
  choose Uof hUof hpUof using hmem
  have hnhds : ∀ p, Uof p ∈ 𝓝 p := fun p => (hU _ (hUof p)).mem_nhds (hpUof p)
  -- the basic neighbourhoods of the top points
  have htop : ∀ α, ∃ G : Finset Idx, ∃ M ∈ 𝓝 (∞ : OnePoint ℕ), ∀ q : Dup, ∀ k' ∈ M,
      fst q ∈ cyl G (z α) → q ≠ outer (z α) → ∀ h, (⟨(q, k'), h⟩ : Space) ∈ Uof (topPt α) := by
    intro α
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 (hnhds (topPt α))
    obtain ⟨G, M, hM, hG⟩ := exists_basic hu
    exact ⟨G, M, hM, fun q k' hk' hq hne _ => hsub (hG q k' hk' hq hne)⟩
  choose Gt Mt hMt hGt using htop
  -- the basic neighbourhoods of the inner points of the levels
  have hlev : ∀ (n : ℕ) (x : Cube), ∃ G : Finset Idx, ∀ q : Dup, fst q ∈ cyl G x →
      q ≠ outer x → pt q n ∈ Uof (pt (inner x) n) := by
    intro n x
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 (hnhds (pt (inner x) n))
    obtain ⟨G, M, hM, hG⟩ := exists_basic hu
    exact ⟨G, fun q hq hne => hsub (hG q _ (mem_of_mem_nhds hM) hq hne)⟩
  choose Gl hGl using hlev
  let B : ℕ → Dup → Set Dup := fun n l =>
    if l = inner (fst l) then {q | fst q ∈ cyl (Gl n (fst l)) (fst l) ∧ q ≠ outer (fst l)}
    else {l}
  have hBopen : ∀ n l, IsOpen (B n l) := by
    intro n l
    by_cases hl : l = inner (fst l)
    · rw [show B n l = _ from ite_eq_left hl]
      exact (isOpen_fst_preimage (isOpen_cyl _ _)).inter (isOpen_compl_singleton_outer _)
    · rw [show B n l = _ from ite_eq_right hl, eq_outer_of_ne_inner hl]
      exact isOpen_singleton_outer _
  have hBmem : ∀ n l, l ∈ B n l := by
    intro n l
    by_cases hl : l = inner (fst l)
    · rw [show B n l = _ from ite_eq_left hl]
      refine ⟨mem_cyl_self _ _, ?_⟩
      rw [hl]; exact inner_ne_outer _ _
    · rw [show B n l = _ from ite_eq_right hl]; exact mem_singleton l
  -- the parts of the levels not covered through the top points
  let R : ℕ → Set Dup := fun n => {l | ∀ α, pt l n ∉ Uof (topPt α)}
  have hRc : ∀ n, IsCompact (R n) := by
    intro n
    refine IsClosed.isCompact ?_
    have : (R n)ᶜ = ⋃ α, (fun l => pt l n) ⁻¹' Uof (topPt α) := by
      ext l; simp [R]
    rw [← isOpen_compl_iff, this]
    exact isOpen_iUnion fun α => (hU _ (hUof _)).preimage (continuous_pt n)
  have hfin : ∀ n, ∃ t : Finset Dup, R n ⊆ ⋃ l ∈ t, B n l := fun n =>
    (hRc n).elim_finite_subcover (B n) (hBopen n) (fun l _ => mem_iUnion.2 ⟨l, hBmem n l⟩)
  choose T hT using hfin
  -- the colouring and the two fresh coordinates
  obtain ⟨c, hc⟩ := exists_coloring (fun α => (Gt α).erase α) (fun α => Finset.notMem_erase α _)
  let Bad : Set Idx :=
    (⋃ n, ⋃ l ∈ T n, (Gl n (fst l) : Set Idx)) ∪ ⋃ m, (Gt (rep c m) : Set Idx)
  have hBad : Bad.Countable :=
    (countable_iUnion fun n => (T n).countable_toSet.biUnion fun l _ =>
      (Gl n (fst l)).countable_toSet).union
      (countable_iUnion fun m => (Gt (rep c m)).countable_toSet)
  obtain ⟨γ₀, h₀⟩ := exists_not_mem_of_countable hBad
  obtain ⟨γ₁, h₁⟩ := exists_not_mem_of_countable (hBad.union (countable_singleton γ₀))
  simp only [mem_union, mem_singleton_iff, not_or] at h₁
  have hγ : γ₀ ≠ γ₁ := Ne.symm h₁.2
  have hBad₀ : ∀ n, ∀ l ∈ T n, γ₀ ∉ Gl n (fst l) := fun n l hl h =>
    h₀ (Or.inl (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨l, hl, h⟩⟩))
  have hBad₁ : ∀ n, ∀ l ∈ T n, γ₁ ∉ Gl n (fst l) := fun n l hl h =>
    h₁.1 (Or.inl (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨l, hl, h⟩⟩))
  have hrep₀ : ∀ m, γ₀ ∉ Gt (rep c m) := fun m h => h₀ (Or.inr (mem_iUnion.2 ⟨m, h⟩))
  have hrep₁ : ∀ m, γ₁ ∉ Gt (rep c m) := fun m h => h₁.1 (Or.inr (mem_iUnion.2 ⟨m, h⟩))
  set s := sq c γ₀ γ₁ with hs
  -- the chosen points of the levels
  let F : ℕ → Set Dup := fun n => {q | ∃ l ∈ T n,
    (l = inner (fst l) ∧ q = outer (yC γ₀ γ₁ (Gl n (fst l)) (fst l))) ∨
      (l ≠ inner (fst l) ∧ l ∈ R n ∧ q = l)}
  have hFfin : ∀ n, (F n).Finite := by
    intro n
    refine ((T n).finite_toSet.image
      (fun l => outer (yC γ₀ γ₁ (Gl n (fst l)) (fst l)))).union (T n).finite_toSet |>.subset ?_
    rintro q ⟨l, hl, ⟨-, rfl⟩ | ⟨-, -, rfl⟩⟩
    · exact Or.inl ⟨l, hl, rfl⟩
    · exact Or.inr hl
  let E : Set Space := {p | ∃ i j, i < j ∧ p = pt (outer (s i)) j} ∪
    {p | ∃ n, ∃ q ∈ F n, p = pt q n}
  have hEouter : ∀ p ∈ E, ∃ x n, p = pt (outer x) n := by
    rintro p (⟨i, j, -, rfl⟩ | ⟨n, q, ⟨l, -, ⟨-, rfl⟩ | ⟨hl, -, rfl⟩⟩, rfl⟩)
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, n, by rw [← eq_outer_of_ne_inner hl]⟩
  refine ⟨E, fun p hp => ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨x, n, rfl⟩ := hEouter p hp
    exact mem_of_dense_of_outer hD x n
  · refine Countable.union ?_ ?_
    · refine (countable_range fun ij : ℕ × ℕ => pt (outer (s ij.1)) ij.2).mono ?_
      rintro p ⟨i, j, -, rfl⟩
      exact ⟨(i, j), rfl⟩
    · refine (countable_iUnion fun n => ((hFfin n).image fun q => pt q n).countable).mono ?_
      rintro p ⟨n, q, hq, rfl⟩
      exact mem_iUnion.2 ⟨n, q, hq, rfl⟩
  · -- closedness
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro p hp
    rcases pt_or_top p with ⟨l, n, rfl⟩ | ⟨α, rfl⟩
    · let Fn : Set Space := {p | ∃ i < n, p = pt (outer (s i)) n} ∪ (fun q => pt q n) '' F n
      have hFn : Fn.Finite := by
        refine Finite.union ?_ ((hFfin n).image _)
        refine ((finite_lt_nat n).image fun i => pt (outer (s i)) n).subset ?_
        rintro p ⟨i, hi, rfl⟩
        exact ⟨i, hi, rfl⟩
      have hEn : E ∩ level n ⊆ Fn := by
        rintro e ⟨⟨i, j, hij, rfl⟩ | ⟨m, q, hq, rfl⟩, he⟩
        · have : j = n := by simpa [level, pt] using he
          subst this
          exact Or.inl ⟨i, hij, rfl⟩
        · have : m = n := by simpa [level, pt] using he
          subst this
          exact Or.inr ⟨q, hq, rfl⟩
      have hFnE : Fn ⊆ E := by
        rintro e (⟨i, hi, rfl⟩ | ⟨q, hq, rfl⟩)
        · exact Or.inl ⟨i, n, hi, rfl⟩
        · exact Or.inr ⟨n, q, hq, rfl⟩
      refine mem_of_superset ((isOpen_level n).inter hFn.isClosed.isOpen_compl |>.mem_nhds
        ⟨pt_mem_level l n, fun h => hp (hFnE h)⟩) ?_
      rintro e ⟨he, heF⟩ heE
      exact heF (hEn ⟨heE, he⟩)
    · let Y : Set (Dup × OnePoint ℕ) :=
        ({q | fst q ∈ cyl (Gt α ∪ sepSet c γ₀ γ₁ α) (z α)} ∩ {outer (z α)}ᶜ) ×ˢ Mt α
      have hY : Y ∈ 𝓝 ((topPt α : Space) : Dup × OnePoint ℕ) :=
        prod_mem_nhds (((isOpen_fst_preimage (isOpen_cyl _ _)).inter
          (isOpen_compl_singleton_outer _)).mem_nhds ⟨mem_cyl_self _ _, inner_ne_outer _ _⟩)
          (hMt α)
      refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hY) ?_
      rintro e ⟨⟨hcyl, hne⟩, hM⟩ heE
      have hcyl' : ∀ β, β ∈ Gt α ∨ β ∈ sepSet c γ₀ γ₁ α → fst e.val.1 β = z α β :=
        fun β hβ => hcyl β (Finset.mem_union.2 hβ)
      rcases heE with ⟨i, j, -, rfl⟩ | ⟨n, q, ⟨l, hl, ⟨hli, rfl⟩ | ⟨hli, hlR, hql⟩⟩, rfl⟩
      · have hne' : s i ≠ z α := fun h => hne (by simp [pt, h])
        obtain ⟨β, hβ, hβne⟩ := sq_sep α hγ i hne'
        exact hβne (hcyl' β (Or.inr hβ))
      · have e0 := hcyl' γ₀ (Or.inr (by simp [sepSet]))
        have e1 := hcyl' γ₁ (Or.inr (by simp [sepSet]))
        simp only [pt, fst_outer] at e0 e1
        rw [yC_γ _ (hBad₀ n l hl) (Or.inl rfl)] at e0
        rw [yC_γ _ (hBad₁ n l hl) (Or.inr rfl)] at e1
        simp [z] at e0 e1
        exact hγ (e0.trans e1.symm)
      · have hqR : q ∈ R n := hql ▸ hlR
        exact hqR α (hGt α q _ hM (fun β hβ => hcyl' β (Or.inl hβ)) hne _)
  · -- discreteness
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hp⟩
    obtain ⟨x, n, rfl⟩ := hEouter p hp
    have : ({⟨pt (outer x) n, hp⟩} : Set E) = Subtype.val ⁻¹' {pt (outer x) n} := by
      ext ⟨q, hq⟩; simp [Subtype.ext_iff]
    rw [this]
    exact (isOpen_singleton_pt_outer x n).preimage continuous_subtypeVal
  · -- the star is everything
    have hhit : ∀ α, (E ∩ Uof (topPt α)).Nonempty := by
      intro α
      obtain ⟨k, hk, hkne⟩ := sq_reach (Gt := Gt) hc hγ hrep₀ hrep₁ α
      obtain ⟨m, hm⟩ := eventually_coe_mem (hMt α)
      refine ⟨pt (outer (s k)) (max m (k + 1)), Or.inl ⟨k, _, by omega, rfl⟩, ?_⟩
      exact hGt α (outer (s k)) _ (hm _ (le_max_left _ _)) hk (by simpa using hkne) _
    refine eq_univ_of_forall fun p => ?_
    have key : ∃ U ∈ 𝒰, (E ∩ U).Nonempty ∧ p ∈ U := by
      rcases pt_or_top p with ⟨l, n, rfl⟩ | ⟨α, rfl⟩
      · by_cases h : ∃ α, pt l n ∈ Uof (topPt α)
        · obtain ⟨α, hα⟩ := h
          exact ⟨_, hUof _, hhit α, hα⟩
        · push Not at h
          obtain ⟨l', hl'T, hlB⟩ := mem_iUnion₂.1 (hT n (show l ∈ R n from h))
          by_cases hli : l' = inner (fst l')
          · rw [show B n l' = _ from ite_eq_left hli] at hlB
            have hl'U := hGl n (fst l') l hlB.1 hlB.2
            refine ⟨_, hUof _, ⟨pt (outer (yC γ₀ γ₁ (Gl n (fst l')) (fst l'))) n,
              Or.inr ⟨n, _, ⟨l', hl'T, Or.inl ⟨hli, rfl⟩⟩, rfl⟩, ?_⟩, hl'U⟩
            exact hGl n (fst l') _ (yC_mem _ _ _ _)
              (by simpa using yC_ne γ₀ γ₁ (Gl n (fst l')) (fst l'))
          · rw [show B n l' = _ from ite_eq_right hli, mem_singleton_iff] at hlB
            exact ⟨_, hUof _, ⟨pt l n, Or.inr ⟨n, l, ⟨l', hl'T, Or.inr ⟨hli, hlB ▸ h, hlB⟩⟩,
              rfl⟩, hpUof _⟩, hpUof _⟩
      · exact ⟨_, hUof _, hhit α, hpUof _⟩
    obtain ⟨U, hU𝒰, hEU, hpU⟩ := key
    exact mem_sUnion.2 ⟨U, ⟨hU𝒰, hEU⟩, hpU⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3062

end
