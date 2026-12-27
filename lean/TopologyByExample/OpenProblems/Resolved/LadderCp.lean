/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderSokolov
import TopologyByExample.OpenProblems.Resolved.Stationary
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Point-finite families in `C_p` of a ladder compactum

Let `X` be the one-point compactification of the space of a guessing ladder of tuples. We prove
that every point-finite family of nonempty open subsets of `C_p(X)` is countable.

A nonempty open set `U α` contains all functions with values close to given rational numbers at the
points of a finite set, which consists of a part of level less than `α` and a tuple `w α` of points
of level at least `α`. If there are uncountably many sets `U α`, then the first part, the rational
numbers and the length of the tuples are constant for stationarily many `α`, by the pressing-down
lemma. The ladder guesses the family of the tuples `w α`, so there is a sequence of these tuples
which converges to a tuple of distinct points. A continuous function with suitable values at the
limit points belongs to infinitely many of the sets `U α`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CptLadderSpace

open CountableStationary

/-- Basic neighbourhoods in `C_p(X)`. -/
theorem exists_finset {X : Type} [TopologicalSpace X] {U : Set (CpSpace X)} (hU : IsOpen U)
    {f : CpSpace X} (hf : f ∈ U) : ∃ (s : Finset X) (N : ℕ), ∀ g : CpSpace X,
      (∀ x ∈ s, |g.val x - f.val x| < 2 * (1 / ((N : ℝ) + 1))) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨s, u, hu, hsV⟩ := isOpen_pi_iff.1 hV f.val hf
  have h : ∀ᶠ N : ℕ in atTop, ∀ x ∈ s, ∀ y, |y - f.val x| < 2 * (1 / ((N : ℝ) + 1)) → y ∈ u x := by
    refine (Finset.eventually_all _).2 fun x hx ↦ ?_
    obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 (hu x hx).1 _ (hu x hx).2
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds (half_pos hε))] with N hN y hy
    refine hεu ?_
    rw [Metric.mem_ball, Real.dist_eq]
    linarith
  obtain ⟨N, hN⟩ := h.exists
  exact ⟨s, N, fun g hg ↦ hsV fun x hx ↦ hN x hx _ (hg x hx)⟩

/-- Continuous functions on compact Hausdorff spaces with given values on a finite set. -/
theorem exists_interpolation {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {T : Set X} (hT : T.Finite) (v : X → ℝ) : ∃ g : CpSpace X, ∀ x ∈ T, g.val x = v x := by
  have := hT.to_subtype
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hT.isClosed
    (⟨fun x : T ↦ v x, continuous_of_discreteTopology⟩ : C(T, ℝ))
  exact ⟨⟨g, g.continuous⟩, fun x hx ↦ congrArg (fun h : C(T, ℝ) ↦ h ⟨x, hx⟩) hg⟩

variable {L : Ladder}

/-- A nonempty open set of functions contains all functions with values close to given rational
numbers at finitely many points of level less than `α` and at the points of a tuple of points of
level at least `α`. -/
theorem exists_data {U : Set (CpSpace (OnePoint (Space L)))} (hU : IsOpen U) (hne : U.Nonempty)
    {α : OmegaOne} (hα : ⊥ < α) :
    ∃ (N : ℕ) (ρ : Finset (OnePoint (Space L) × ℚ)) (q : ℕ) (w : ℕ → Space L) (c : ℕ → ℚ),
      0 < q ∧ InjOn w (Iio q) ∧ (∀ i < q, α ≤ (w i).lev) ∧ (∀ x ∈ ρ, lev' x.1 < α) ∧
      (∀ g : CpSpace (OnePoint (Space L)), (∀ x ∈ ρ, |g.val x.1 - x.2| < 1 / ((N : ℝ) + 1)) →
        (∀ i < q, |g.val (w i) - c i| < 1 / ((N : ℝ) + 1)) → g ∈ U) ∧
      ∃ g : CpSpace (OnePoint (Space L)), ∀ x ∈ ρ, |g.val x.1 - x.2| < 1 / ((N : ℝ) + 1) := by
  classical
  obtain ⟨f, hf⟩ := hne
  obtain ⟨s, N, hs⟩ := exists_finset hU hf
  have hN : 0 < 1 / ((N : ℝ) + 1) := Nat.one_div_pos_of_nat
  have hr (x : OnePoint (Space L)) : ∃ r : ℚ, |f.val x - r| < 1 / ((N : ℝ) + 1) :=
    exists_rat_near _ hN
  choose r hr using hr
  have hU' (g : CpSpace (OnePoint (Space L)))
      (hg : ∀ x ∈ s, |g.val x - r x| < 1 / ((N : ℝ) + 1)) : g ∈ U := by
    refine hs g fun x hx ↦ ?_
    have h₁ := abs_lt.1 (hg x hx)
    have h₂ := abs_lt.1 (hr x)
    exact abs_lt.2 ⟨by linarith, by linarith⟩
  -- the points of level at least `α`, together with an additional one
  let p₀ : Space L := ((α, 0) : Pt)
  have hfin : (insert p₀ {y : Space L | (y : OnePoint (Space L)) ∈ s ∧ α ≤ y.lev}).Finite :=
    ((s.finite_toSet.preimage OnePoint.coe_injective.injOn).subset
      (t := {y : Space L | (y : OnePoint (Space L)) ∈ s ∧ α ≤ y.lev}) fun y hy ↦ hy.1).insert _
  let A : Finset (Space L) := hfin.toFinset
  have hA (y) : y ∈ A ↔ y = p₀ ∨ (y : OnePoint (Space L)) ∈ s ∧ α ≤ y.lev := by
    simp only [A, Finite.mem_toFinset, mem_insert_iff, mem_ofPred_eq]
  let e := A.equivFin
  let w (i : ℕ) : Space L := if h : i < A.card then (e.symm ⟨i, h⟩).val else p₀
  have hwA (i) (h : i < A.card) : w i ∈ A := by
    simp only [w, h, dite_true]
    exact (e.symm ⟨i, h⟩).property
  refine ⟨N, (s.filter fun x ↦ lev' x < α).image fun x ↦ (x, r x), A.card, w, fun i ↦ r (w i),
    Finset.card_pos.2 ⟨p₀, (hA _).2 (Or.inl rfl)⟩, fun i hi j hj hij ↦ ?_, fun i hi ↦ ?_,
    fun x hx ↦ ?_, fun g h₁ h₂ ↦ hU' g fun x hx ↦ ?_, f, fun x hx ↦ ?_⟩
  · have hi : i < A.card := hi
    have hj : j < A.card := hj
    simp only [w, hi, hj, dite_true] at hij
    exact congrArg Fin.val (e.symm.injective (Subtype.ext hij))
  · rcases (hA _).1 (hwA i hi) with h | h
    · rw [h]
      exact le_rfl
    · exact h.2
  · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hx
    exact (Finset.mem_filter.1 hy).2
  · by_cases hlt : lev' x < α
    · exact h₁ (x, r x) (Finset.mem_image.2 ⟨x, Finset.mem_filter.2 ⟨hx, hlt⟩, rfl⟩)
    · induction x using OnePoint.rec with
      | infty => exact (hlt hα).elim
      | coe y =>
        have hy : y ∈ A := (hA y).2 (Or.inr ⟨hx, not_lt.1 hlt⟩)
        have h := h₂ (e ⟨y, hy⟩) (e ⟨y, hy⟩).isLt
        have hw : w (e ⟨y, hy⟩) = y := by simp [w]
        change |g.val (w (e ⟨y, hy⟩)) - r (w (e ⟨y, hy⟩))| < _ at h
        rwa [hw] at h
  · obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hx
    exact hr y

/-- The guessing property of a ladder. -/
def Guesses (L : Ladder) : Prop :=
  ∀ (q : ℕ), 0 < q → ∀ (S : Set OmegaOne) (w : OmegaOne → Fin q → Pt), (∀ β, ∃ α ∈ S, β < α) →
    (∀ α ∈ S, Function.Injective (w α)) → (∀ α ∈ S, ∀ i, α ≤ (w α i).1) →
    ∀ β, ∃ μ, β < μ ∧ L.q μ = q ∧ ∀ k, ∃ α ∈ S, ∀ i : Fin q, L.z μ k i = w α i

/-- An uncountable set contains the values of an injective function on `ω₁`. -/
theorem exists_injective_of_not_countable {Y : Type} {A : Set Y} (hA : ¬A.Countable) :
    ∃ u : OmegaOne → Y, Function.Injective u ∧ ∀ α, u α ∈ A := by
  have h₁ : #OmegaOne = ℵ₁ := (Cardinal.mk_toType _).trans (Ordinal.card_omega 1)
  have h₂ : #OmegaOne ≤ #A := by
    rw [h₁, ← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.1 fun h ↦ hA (le_aleph0_iff_set_countable.1 h))
  obtain ⟨u⟩ := h₂
  exact ⟨fun α ↦ u α, Subtype.val_injective.comp u.injective, fun α ↦ (u α).property⟩

/-- **Point-finite families in `C_p` are countable.** -/
theorem countable_of_pointFinite (hL : Guesses L) (𝒰 : Set (Set (CpSpace (OnePoint (Space L)))))
    (hU : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (hfin : ∀ f : CpSpace (OnePoint (Space L)), {U ∈ 𝒰 | f ∈ U}.Finite) : 𝒰.Countable := by
  classical
  by_contra hc
  obtain ⟨U, hinj, hUm⟩ := exists_injective_of_not_countable hc
  have : Nonempty (Space L) := ⟨((⊥, 0) : Pt)⟩
  have : Nonempty (CpSpace (OnePoint (Space L))) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  choose! N ρ q w c hq hw hlev hρ hUd f₀ hf₀ using fun α (hα : ⊥ < α) ↦
    exists_data (hU _ (hUm α)).1 (hU _ (hUm α)).2 hα
  -- constant data on a stationary set
  obtain ⟨⟨N₀, ρ₀, l⟩, hS⟩ := exists_constant
    ((isClub_Ioi (⊥ : OmegaOne)).isStationary cof_ne)
    (fun α ↦ (N α, ρ α, (List.range (q α)).map (c α)))
    (fun α ↦ (ρ α).sup fun x ↦ lev' x.1)
    (fun α (hα : ⊥ < α) ↦ (Finset.sup_lt_iff hα).2 fun x hx ↦ hρ α hα x hx) (fun μ ↦ by
      have h₁ : {t : Finset (OnePoint (Space L) × ℚ) |
          (t : Set (OnePoint (Space L) × ℚ)) ⊆ {x | lev' x ≤ μ} ×ˢ Set.univ}.Countable := by
        refine ((countable_ofPred_finite_subset ((countable_lev'_le (L := L) μ).prod
          (countable_univ (α := ℚ)))).preimage Finset.coe_injective).mono fun t ht ↦ ?_
        exact ⟨t.finite_toSet, ht⟩
      refine ((countable_univ (α := ℕ)).prod (h₁.prod (countable_univ (α := List ℚ)))).mono ?_
      rintro _ ⟨α, ⟨-, rfl⟩, rfl⟩
      exact ⟨trivial, fun x hx ↦ ⟨Finset.le_sup (f := fun x ↦ lev' x.1) hx, trivial⟩, trivial⟩)
  set S : Set OmegaOne := {α ∈ Ioi ⊥ | (N α, ρ α, (List.range (q α)).map (c α)) = (N₀, ρ₀, l)}
  have hSd (α) (hα : α ∈ S) : ⊥ < α ∧ N α = N₀ ∧ ρ α = ρ₀ ∧ q α = l.length ∧
      ∀ i < l.length, (c α i : ℚ) = l.getD i 0 := by
    obtain ⟨h₁, h₂⟩ := hα
    simp only [Prod.mk.injEq] at h₂
    obtain ⟨h₂, h₃, rfl⟩ := h₂
    refine ⟨h₁, h₂, h₃, by simp, fun i hi ↦ ?_⟩
    have hi : i < q α := by simpa using hi
    simp [hi]
  obtain ⟨α₀, hα₀⟩ := hS.nonempty
  obtain ⟨hα₀', hN₀, hρ₀, hq₀, -⟩ := hSd α₀ hα₀
  have hl : 0 < l.length := hq₀ ▸ hq α₀ hα₀'
  -- a level at which the tuples are guessed
  obtain ⟨δ, hδ, hδq, hz⟩ := hL l.length hl S (fun α i ↦ w α i)
    (exists_gt_mem (not_countable_of_isStationary hS)) (fun α hα i j hij ↦ by
      obtain ⟨h₁, -, -, h₂, -⟩ := hSd α hα
      exact Fin.ext (hw α h₁ (i.isLt.trans_eq h₂.symm) (j.isLt.trans_eq h₂.symm) hij))
    (fun α hα i ↦ by
      obtain ⟨h₁, -, -, h₂, -⟩ := hSd α hα
      exact hlev α h₁ i (i.isLt.trans_eq h₂.symm)) α₀
  choose a haS ha using hz
  have haw (k i) (hi : i < l.length) : L.z δ k i = w (a k) i := ha k ⟨i, hi⟩
  -- a function with suitable values
  let v (x : OnePoint (Space L)) : ℝ := x.elim ((f₀ α₀).val ∞) fun y ↦
    if y.lev < δ then (f₀ α₀).val y else ((l.getD y.2 0 : ℚ) : ℝ)
  have hv (x : OnePoint (Space L)) (hx : lev' x < δ) : v x = (f₀ α₀).val x := by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe y => exact ite_eq_left hx
  let t (i : ℕ) : Space L := ((δ, i) : Pt)
  obtain ⟨g, hg⟩ := exists_interpolation (T := (ρ₀.image Prod.fst : Set (OnePoint (Space L))) ∪
    (fun i ↦ (t i : OnePoint (Space L))) '' Iio l.length)
    ((Finset.finite_toSet _).union ((finite_Iio _).image _)) v
  have hgρ (x) (hx : x ∈ ρ₀) : |g.val x.1 - x.2| < 1 / ((N₀ : ℝ) + 1) := by
    have hx' : x ∈ ρ α₀ := hρ₀ ▸ hx
    rw [hg x.1 (Or.inl (Finset.mem_coe.2 (Finset.mem_image_of_mem _ hx))),
      hv _ ((hρ α₀ hα₀' x hx').trans hδ), ← hN₀]
    exact hf₀ α₀ hα₀' x hx'
  have hgt (i) (hi : i < l.length) : g.val (t i) = ((l.getD i 0 : ℚ) : ℝ) :=
    (hg _ (Or.inr ⟨i, hi, rfl⟩)).trans (ite_eq_right (lt_irrefl δ))
  have hev : ∀ᶠ k in atTop, ∀ i ∈ Finset.range l.length,
      |g.val (w (a k) i) - ((l.getD i 0 : ℚ) : ℝ)| < 1 / ((N₀ : ℝ) + 1) := by
    refine (Finset.eventually_all _).2 fun i hi ↦ ?_
    have hi := Finset.mem_range.1 hi
    have h₁ : Tendsto (fun k ↦ g.val (w (a k) i)) atTop (𝓝 (g.val (t i))) := by
      have h := ((g.property.comp OnePoint.continuous_coe).tendsto (t i)).comp
        (Space.tendsto (L := L) δ (hδq ▸ hi))
      refine h.congr fun k ↦ ?_
      exact congrArg (fun y : Space L ↦ g.val y) (haw k i hi)
    rw [hgt i hi] at h₁
    exact (Metric.tendsto_nhds.1 h₁ _ Nat.one_div_pos_of_nat).mono fun k hk ↦ by
      rwa [Real.dist_eq] at hk
  obtain ⟨k₀, hk₀⟩ := eventually_atTop.1 hev
  have hmem (k) (hk : k₀ ≤ k) : g ∈ U (a k) := by
    obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := hSd _ (haS k)
    refine hUd _ h₁ g (fun x hx ↦ ?_) fun i hi ↦ ?_
    · rw [h₂]
      exact hgρ x (h₃ ▸ hx)
    · rw [h₂, h₅ i (h₄ ▸ hi)]
      exact hk₀ k hk i (Finset.mem_range.2 (h₄ ▸ hi))
  have hne (j k : ℕ) (hjk : j < k) : a j ≠ a k := by
    intro h
    have h₁ : L.z δ j 0 = L.z δ k 0 := by rw [haw j 0 hl, haw k 0 hl, h]
    have h₂ := L.step δ j k 0 (hδq ▸ hl) hjk
    have h₃ := L.lt_z δ k 0 (hδq ▸ hl)
    rw [h₁] at h₂
    exact h₂.not_gt h₃
  have hainj : Function.Injective a := by
    intro j k h
    rcases lt_trichotomy j k with hjk | hjk | hjk
    · exact (hne j k hjk h).elim
    · exact hjk
    · exact (hne k j hjk h.symm).elim
  refine infinite_of_injective_forall_mem (s := {V ∈ 𝒰 | g ∈ V})
    (f := fun k ↦ U (a (k₀ + k))) (fun i j h ↦ ?_)
    (fun k ↦ ⟨hUm _, hmem _ (Nat.le_add_right _ _)⟩) (hfin g)
  exact Nat.add_left_cancel (hainj (hinj h))

end TopologyByExample.OpenProblems.Resolved.CptLadderSpace
