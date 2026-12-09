/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Defs
public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.Kunen41Combinatorics
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The last step of Kunen's theorem on Bohr topologies

Let `V` be a vector space over `ZMod 3` and `X` a `4`-ary sequence in `V` such that for every
linear functional `φ : V → ZMod 3` there is a colouring `κ` of `ℕ` with finitely many colours
with `φ (X α) = 0` whenever `α` is strictly increasing and its entries split into two pairs of
equal colour (`Paired κ α`). If `X` agrees, at strictly increasing tuples, with a sequence
derived from a finite independent system `W`, then `X` vanishes at some strictly increasing
tuple (`exists_eq_zero_of_paired_of_normalForm`). This is the final step of Kunen's proof that
the Bohr topologies of the countable vector spaces over `𝔽₂` and `𝔽₃` are not homeomorphic.

The proof: write the derived sequence as a combination of the sequences `α ↦ w (α ∘ ι)`. Assuming
`X` does not vanish at `(0, 1, 2, 3)`, linear independence gives a member `w₀` of `W` whose
coefficients, grouped by the range of `ι`, are not all zero. Linear independence again gives a
functional `φ` that sees only `w₀`, and evaluates it through the weight `Kunen41.posMonoInd`.
The combinatorial lemma `Kunen41.exists_paired_sum_ne_zero` then produces a paired tuple at which
`φ ∘ X` does not vanish, contradicting the choice of the colouring.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Bohr

open NormalForm

namespace Kunen41

variable {V : Type*} [AddCommGroup V] [Module (ZMod 3) V]

/-- Any function on the index set of a linearly independent family is the restriction of a
linear functional. -/
theorem exists_linearMap_fam {W : Set (Seq V)}
    (hind : LinearIndependent (ZMod 3) (fam W Set.univ)) (h : FamIdx W Set.univ → ZMod 3) :
    ∃ φ : V →ₗ[ZMod 3] ZMod 3, ∀ p, φ (fam W Set.univ p) = h p := by
  obtain ⟨φ, hφ⟩ := LinearMap.exists_extend (Finsupp.linearCombination (ZMod 3) h ∘ₗ hind.repr)
  refine ⟨φ, fun p => ?_⟩
  have hp : fam W Set.univ p ∈ Submodule.span (ZMod 3) (Set.range (fam W Set.univ)) :=
    Submodule.subset_span ⟨p, rfl⟩
  have := LinearMap.congr_fun hφ ⟨_, hp⟩
  simp only [LinearMap.comp_apply, Submodule.subtype_apply] at this
  rw [this, hind.repr_eq_single p _ rfl, Finsupp.linearCombination_single, one_smul]

variable {n : ℕ} (f : Fin n → ZMod 3) (w : Fin n → Seq V) (ι : ∀ i, Fin (w i).1 → Fin 4)

/-- The coefficient of the member `w₀` and the set `s ⊆ Fin 4` in the combination
`∑ i, f i • (w i).2 (α ∘ ι i)`: the sum of the `f i` with `w i = w₀` and `ι i` of range `s`. -/
def coeff [DecidableEq (Seq V)] (w₀ : Seq V) (s : Finset (Fin 4)) : ZMod 3 :=
  ∑ i ∈ Finset.univ.filter (fun i => w i = w₀ ∧ Finset.univ.image (ι i) = s), f i

omit [AddCommGroup V] [Module (ZMod 3) V] in
/-- Grouping the terms that involve one member `w₀` by the range of `ι`. -/
theorem sum_ite_eq_sum_coeff [DecidableEq (Seq V)] (w₀ : Seq V) (Γ : Finset ℕ → ZMod 3)
    (α : Fin 4 → ℕ) :
    ∑ i, f i * (if w i = w₀ then Γ ((Finset.univ.image (ι i)).image α) else 0) =
      ∑ s, coeff f w ι w₀ s * Γ (s.image α) := by
  rw [← Finset.sum_fiberwise Finset.univ (fun i => Finset.univ.image (ι i))]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [coeff, Finset.sum_mul, Finset.sum_filter, Finset.sum_filter]
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h₁ : w i = w₀ <;> by_cases h₂ : Finset.univ.image (ι i) = s <;> simp [h₁, h₂]

omit [AddCommGroup V] [Module (ZMod 3) V] in
/-- If all coefficients vanish, then so does every expression built from the members of the
system and the ranges of the maps `ι i`. -/
theorem sum_eq_zero_of_coeff_eq_zero [DecidableEq (Seq V)]
    (hc : ∀ w₀ s, coeff f w ι w₀ s = 0) (H : Seq V → Finset ℕ → ZMod 3) (α : Fin 4 → ℕ) :
    ∑ i, f i * H (w i) ((Finset.univ.image (ι i)).image α) = 0 := by
  rw [← Finset.sum_fiberwise_of_maps_to (t := Finset.univ.image fun i =>
    (w i, Finset.univ.image (ι i))) (g := fun i => (w i, Finset.univ.image (ι i)))
    (fun i _ => Finset.mem_image_of_mem _ (Finset.mem_univ i))]
  refine Finset.sum_eq_zero fun q _ => ?_
  rw [Finset.sum_congr rfl (g := fun i => f i * H q.1 (q.2.image α)) fun i hi => by
    rw [← (Finset.mem_filter.1 hi).2], ← Finset.sum_mul]
  have hq : ∑ i ∈ Finset.univ with (w i, Finset.univ.image (ι i)) = q, f i =
      coeff f w ι q.1 q.2 :=
    Finset.sum_congr (Finset.filter_congr fun i _ => Prod.ext_iff) fun _ _ => rfl
  rw [hq, hc, zero_mul]

end Kunen41

open Kunen41

/-- Final step of Kunen's theorem: a `4`-ary sequence over `ZMod 3` that vanishes on paired
tuples for a suitable finite colouring under each functional, and agrees at strictly increasing
tuples with a sequence derived from a finite independent system, vanishes at some strictly
increasing tuple. -/
theorem exists_eq_zero_of_paired_of_normalForm {V : Type*} [AddCommGroup V]
    [Module (ZMod 3) V]
    (X : (Fin 4 → ℕ) → V)
    (hcont : ∀ φ : V →ₗ[ZMod 3] ZMod 3, ∃ (T : Type) (_ : Finite T) (κ : ℕ → T),
      ∀ α : Fin 4 → ℕ, StrictMono α → Paired κ α → φ (X α) = 0)
    (W : Set (NormalForm.Seq V)) (_hW : W.Finite)
    (hind : LinearIndependent (ZMod 3) (NormalForm.fam W Set.univ))
    (Y : (Fin 4 → ℕ) → V) (hY : Y ∈ Submodule.span (ZMod 3) (NormalForm.simpleDerived W 4))
    (hXY : ∀ α, StrictMono α → X α = Y α) :
    ∃ α : Fin 4 → ℕ, StrictMono α ∧ X α = 0 := by
  classical
  by_contra hcon
  -- The tuple `(0, 1, 2, 3)`.
  have hα₀ : StrictMono (fun j : Fin 4 => (j : ℕ)) := fun _ _ h => h
  have hY₀ : Y (fun j : Fin 4 => (j : ℕ)) ≠ 0 := fun h =>
    hcon ⟨_, hα₀, (hXY _ hα₀).trans h⟩
  -- A representation of `Y`.
  obtain ⟨n, f, g, hg⟩ := Submodule.mem_span_set'.1 hY
  choose w hwW ι hι hgw using fun i => (g i).property
  have hYα : ∀ α, Y α = ∑ i, f i • (w i).2 (α ∘ ι i) := by
    intro α
    rw [← hg, Finset.sum_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Pi.smul_apply, hgw i]
  -- Functionals depending on a member of `W` and the range of a tuple.
  have hfun : ∀ H : Seq V → Finset ℕ → ZMod 3, ∃ φ : V →ₗ[ZMod 3] ZMod 3,
      (∀ p, φ (fam W Set.univ p) = H p.val.1 (Finset.univ.image p.val.2)) ∧
      ∀ α, StrictMono α →
        φ (Y α) = ∑ i, f i * H (w i) ((Finset.univ.image (ι i)).image α) := by
    intro H
    obtain ⟨φ, hφ⟩ := exists_linearMap_fam hind fun p => H p.val.1 (Finset.univ.image p.val.2)
    refine ⟨φ, hφ, fun α hα => ?_⟩
    rw [hYα, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, smul_eq_mul, Finset.image_image]
    exact congrArg (f i * ·) (hφ ⟨⟨w i, α ∘ ι i⟩, hwW i, hα.comp (hι i), fun _ => trivial⟩)
  -- Some coefficient is nonzero.
  have hex : ∃ w₀ s₀, coeff f w ι w₀ s₀ ≠ 0 := by
    by_contra hc
    simp only [not_exists, not_not] at hc
    have hmem : Y (fun j : Fin 4 => (j : ℕ)) ∈
        Submodule.span (ZMod 3) (Set.range (fam W Set.univ)) := by
      rw [hYα]
      refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ?_)
      exact ⟨⟨⟨w i, _⟩, hwW i, hα₀.comp (hι i), fun _ => trivial⟩, rfl⟩
    set y : Submodule.span (ZMod 3) (Set.range (fam W Set.univ)) := ⟨_, hmem⟩
    have hrepr : hind.repr y ≠ 0 := fun h => hY₀ (by
      change (y : V) = 0
      rw [← hind.linearCombination_repr y, h, map_zero])
    obtain ⟨p, hp⟩ := Finsupp.ne_iff.1 hrepr
    obtain ⟨φ, hφp, hφY⟩ := hfun fun v A => if v = p.val.1 ∧ A = Finset.univ.image p.val.2
      then 1 else 0
    have hφp' : ∀ q, φ (fam W Set.univ q) = if q = p then 1 else 0 := by
      intro q
      rw [hφp]
      refine if_congr ⟨fun ⟨h₁, h₂⟩ => ?_, fun h => by rw [h]; exact ⟨rfl, rfl⟩⟩ rfl rfl
      obtain ⟨⟨vq, βq⟩, hq⟩ := q
      obtain ⟨⟨vp, βp⟩, hpp⟩ := p
      dsimp only at h₁ h₂
      subst h₁
      have h₃ := congrArg (fun s : Finset ℕ => (s : Set ℕ)) h₂
      simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ] at h₃
      have := (hq.2.1.range_inj_of_wellFoundedLT hpp.2.1).1 h₃
      subst this
      rfl
    have h1 : φ (Y (fun j : Fin 4 => (j : ℕ))) = hind.repr y p := by
      change φ (y : V) = _
      rw [← hind.linearCombination_repr y, Finsupp.apply_linearCombination,
        Finsupp.linearCombination_apply, Finsupp.sum]
      simp only [Function.comp_apply, hφp', smul_eq_mul, mul_ite, mul_one, mul_zero,
        Finset.sum_ite_eq', Finsupp.mem_support_iff]
      split_ifs with h
      · rfl
      · exact (not_not.1 h).symm
    refine hp ?_
    rw [← h1, hφY _ hα₀]
    exact sum_eq_zero_of_coeff_eq_zero f w ι hc
      (fun v A => if v = p.val.1 ∧ A = Finset.univ.image p.val.2 then 1 else 0) _
  obtain ⟨w₀, s₀, hs₀⟩ := hex
  -- The sets with nonzero coefficient all have size `w₀.1`.
  have hcard : ∀ s, coeff f w ι w₀ s ≠ 0 → s.card = w₀.1 := by
    intro s hs
    obtain ⟨i, hi, -⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
    obtain ⟨hw, hs⟩ := (Finset.mem_filter.1 hi).2
    rw [← hs, Finset.card_image_of_injective _ (hι i).injective, Finset.card_univ,
      Fintype.card_fin, hw]
  -- The functional seeing only `w₀`, through the weight `posMonoInd`.
  obtain ⟨φ, -, hφY⟩ := hfun fun v A => if v = w₀ then posMonoInd A else 0
  obtain ⟨T, hT, κ, hκ⟩ := hcont φ
  obtain ⟨α, hα, hpair, hne⟩ := exists_paired_sum_ne_zero (coeff f w ι w₀) hs₀
    (fun s hs => (hcard s hs).trans (hcard s₀ hs₀).symm) κ
  apply hne
  rw [← sum_ite_eq_sum_coeff, ← hφY α hα, ← hXY α hα]
  exact hκ α hα hpair

end TopologyByExample.Bohr
