/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.Criterion
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Order.WellQuasiOrder

/-!
# The two factors `K` and `(0, 1]`

This file sets up the two `C_σ`-determined dcpos of Chen and He's product counterexample
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
§5.1 and §5.2).

* `KDcpo` is the dcpo `K` of finite-support profiles `ℕ → ℕ∞` (a profile has finitely many
  coordinates different from `⊤`), ordered coordinatewise. Every nonempty subset has the
  coordinatewise supremum (Chen–He, Proposition 5.1), so `K` is a dcpo with a greatest element,
  and principal filters contain no infinite antichain (by Dickson's lemma on the finitely many
  non-`⊤` coordinates). Chen–He index the coordinates by positive integers and take the values in
  the positive integers with `∞` adjoined; we use `ℕ` and `ℕ∞`, an isomorphic choice.
* `UnitIoc` is the chain `(0, 1]` of real numbers.

Both are `C_σ`-determined (`KDcpo.isCSigmaDetermined`, Chen–He Theorem 5.4;
`UnitIoc.isCSigmaDetermined`), by the criterion `isCSigmaDetermined_of_lowerClosure`. Chen–He
deduce the second from the continuity of `(0, 1]` and a result of Zhao and Xu (not read); we use
the criterion instead, which applies because in a chain every nonempty set has a supremum.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

/-! ### The dcpo `K` -/

/-- Chen–He's dcpo `K`: profiles `ℕ → ℕ∞` with finitely many coordinates different from `⊤`,
ordered coordinatewise. -/
noncomputable def KDcpo : Type := {f : ℕ → ℕ∞ // {i | f i ≠ ⊤}.Finite}

namespace KDcpo

noncomputable instance : PartialOrder KDcpo := Subtype.partialOrder _

/-- The support of a profile: the coordinates whose value is finite. -/
def supp (f : KDcpo) : Set ℕ := {i | f.val i ≠ ⊤}

theorem supp_finite (f : KDcpo) : f.supp.Finite := f.property

theorem le_def {f g : KDcpo} : f ≤ g ↔ ∀ i, f.val i ≤ g.val i := Iff.rfl

theorem ext {f g : KDcpo} (h : ∀ i, f.val i = g.val i) : f = g := Subtype.ext (funext h)

/-- Supports decrease along the order. -/
theorem supp_anti {f g : KDcpo} (h : f ≤ g) : g.supp ⊆ f.supp := fun i hi hf ↦
  hi (top_unique ((le_of_eq hf.symm).trans (le_def.1 h i)))

/-- The greatest profile, constantly `⊤`. -/
noncomputable def top : KDcpo := ⟨fun _ ↦ ⊤, by simp⟩

theorem le_top' (f : KDcpo) : f ≤ top := le_def.2 fun _ ↦ le_top

/-- The coordinatewise supremum of a nonempty set of profiles. -/
noncomputable def sup (A : Set KDcpo) (hA : A.Nonempty) : KDcpo :=
  ⟨fun i ↦ ⨆ f ∈ A, f.val i, by
    obtain ⟨f0, hf0⟩ := hA
    refine f0.property.subset fun i hi hf ↦ hi (top_unique ?_)
    exact (le_of_eq hf.symm).trans
      (le_iSup₂ (f := fun (f : KDcpo) (_ : f ∈ A) ↦ f.val i) f0 hf0)⟩

/-- **Chen–He, Proposition 5.1.** The coordinatewise supremum is the least upper bound. -/
theorem isLUB_sup (A : Set KDcpo) (hA : A.Nonempty) : IsLUB A (sup A hA) :=
  ⟨fun f hf ↦ le_def.2 fun i ↦ le_iSup₂ (f := fun (f : KDcpo) (_ : f ∈ A) ↦ f.val i) f hf,
    fun _ hg ↦ le_def.2 fun i ↦ iSup₂_le fun _ hf ↦ le_def.1 (hg hf) i⟩

/-- Least upper bounds in `K` of nonempty sets are coordinatewise. -/
theorem val_of_isLUB {A : Set KDcpo} (hA : A.Nonempty) {x : KDcpo} (h : IsLUB A x) (i : ℕ) :
    x.val i = ⨆ f ∈ A, f.val i := by
  rw [h.unique (isLUB_sup A hA)]
  rfl

/-- A coordinate is outside the support iff its value is `⊤`. -/
theorem not_mem_supp {f : KDcpo} {i : ℕ} : i ∉ f.supp ↔ f.val i = ⊤ := not_not

/-- `K` is a dcpo. -/
theorem isDcpo : IsDcpo KDcpo := fun A hA _ ↦
  ⟨sup A hA, (isLUB_sup A hA).1, fun _ hu ↦ (isLUB_sup A hA).2 hu⟩

/-- Restriction of a profile to the support of `f`. -/
def restr (f : KDcpo) (g : KDcpo) : f.supp → ℕ∞ := fun i ↦ g.val i.val

/-- **Chen–He, Proposition 5.1.** No principal filter of `K` contains an infinite antichain. -/
theorem finite_of_isAntichain (f : KDcpo) (M : Set KDcpo) (hM : M ⊆ Ici f)
    (hA : IsAntichain (· ≤ ·) M) : M.Finite := by
  have : Finite f.supp := f.supp_finite.to_subtype
  -- on `Ici f`, the order is the order of the restrictions to the support of `f`
  have hle : ∀ g ∈ M, ∀ h ∈ M, restr f g ≤ restr f h → g ≤ h := by
    intro g hg h hh hgh
    refine le_def.2 fun i ↦ ?_
    by_cases hi : i ∈ f.supp
    · exact hgh ⟨i, hi⟩
    · have : h.val i = ⊤ := top_unique (by
        have := le_def.1 (hM hh) i
        rwa [not_mem_supp.1 hi] at this)
      rw [this]; exact le_top
  have hinj : InjOn (restr f) M := fun g hg h hh hgh ↦
    le_antisymm (hle g hg h hh hgh.le) (hle h hh g hg hgh.ge)
  have hA' : IsAntichain (· ≤ ·) (restr f '' M) := by
    rintro _ ⟨g, hg, rfl⟩ _ ⟨h, hh, rfl⟩ hne hgh
    exact hA hg hh (fun heq ↦ hne (heq ▸ rfl)) (hle g hg h hh hgh)
  exact (Set.finite_image_iff hinj).1 (WellQuasiOrderedLE.finite_of_isAntichain hA')

/-- `K` is lower-closure stable (Chen–He, Lemma 5.2). -/
theorem lowerClosureStable : LowerClosureStable KDcpo :=
  lowerClosureStable_of_antichain isDcpo finite_of_isAntichain

/-- **Chen–He, Theorem 5.4.** `K` is `C_σ`-determined. -/
theorem isCSigmaDetermined : IsCSigmaDetermined KDcpo :=
  isCSigmaDetermined_of_lowerClosure isDcpo lowerClosureStable

/-- `K` is countable. -/
instance : Countable KDcpo := by
  classical
  let φ : KDcpo → Σ s : Finset ℕ, (s → ℕ∞) := fun f ↦
    ⟨f.supp_finite.toFinset, fun i ↦ f.val i.val⟩
  let ψ : (Σ s : Finset ℕ, (s → ℕ∞)) → ℕ → ℕ∞ := fun p i ↦
    if hi : i ∈ p.1 then p.2 ⟨i, hi⟩ else ⊤
  have hψφ : ∀ f, ψ (φ f) = f.val := fun f ↦ funext fun i ↦ by
    by_cases hi : i ∈ f.supp
    · have hi' : i ∈ f.supp_finite.toFinset := by simpa using hi
      simp [ψ, φ, hi']
    · have hi' : i ∉ f.supp_finite.toFinset := by simpa using hi
      simp only [ψ, φ, hi', dite_false]
      exact (not_mem_supp.1 hi).symm
  refine Function.Injective.countable (f := φ) fun f g hfg ↦ Subtype.ext ?_
  rw [← hψφ f, ← hψφ g, hfg]

end KDcpo

/-! ### The chain `(0, 1]` -/

/-- The chain `(0, 1]` of real numbers. -/
abbrev UnitIoc : Type := Ioc (0 : ℝ) 1

namespace UnitIoc

/-- Least upper bounds in `(0, 1]` are least upper bounds in `ℝ`. -/
theorem isLUB_val {A : Set UnitIoc} {x : UnitIoc} (hA : A.Nonempty) (h : IsLUB A x) :
    IsLUB (Subtype.val '' A) x.val := by
  have hbdd : BddAbove (Subtype.val '' A) := ⟨1, by rintro _ ⟨a, -, rfl⟩; exact a.property.2⟩
  have hne : (Subtype.val '' A).Nonempty := hA.image _
  have hs := isLUB_csSup hne hbdd
  obtain ⟨a, ha⟩ := hA
  have hpos : 0 < sSup (Subtype.val '' A) := lt_of_lt_of_le a.property.1 (hs.1 ⟨a, ha, rfl⟩)
  have hle1 : sSup (Subtype.val '' A) ≤ 1 := hs.2 (by rintro _ ⟨b, -, rfl⟩; exact b.property.2)
  let s : UnitIoc := ⟨_, hpos, hle1⟩
  have hs' : IsLUB A s := ⟨fun b hb ↦ hs.1 ⟨b, hb, rfl⟩, fun u hu ↦ hs.2 (by
    rintro _ ⟨b, hb, rfl⟩; exact hu hb)⟩
  rw [h.unique hs']
  exact hs

/-- Every nonempty subset of `(0, 1]` has a least upper bound. -/
theorem exists_isLUB {A : Set UnitIoc} (hA : A.Nonempty) : ∃ x, IsLUB A x := by
  have hbdd : BddAbove (Subtype.val '' A) := ⟨1, by rintro _ ⟨a, -, rfl⟩; exact a.property.2⟩
  have hs := isLUB_csSup (hA.image Subtype.val) hbdd
  obtain ⟨a, ha⟩ := hA
  have hpos : 0 < sSup (Subtype.val '' A) := lt_of_lt_of_le a.property.1 (hs.1 ⟨a, ha, rfl⟩)
  have hle1 : sSup (Subtype.val '' A) ≤ 1 := hs.2 (by rintro _ ⟨b, -, rfl⟩; exact b.property.2)
  exact ⟨⟨_, hpos, hle1⟩, fun b hb ↦ hs.1 ⟨b, hb, rfl⟩, fun u hu ↦ hs.2 (by
    rintro _ ⟨b, hb, rfl⟩; exact hu hb)⟩

/-- `(0, 1]` is a dcpo. -/
theorem isDcpo : IsDcpo UnitIoc := fun A hA _ ↦ by
  obtain ⟨x, hx⟩ := exists_isLUB hA
  exact ⟨x, hx.1, fun _ hu ↦ hx.2 hu⟩

/-- `(0, 1]` is lower-closure stable: a nonempty subset closed under directed suprema contains its
supremum. -/
theorem lowerClosureStable : LowerClosureStable UnitIoc := by
  intro T hT d hd hne hdir a ha
  have hTne : T.Nonempty := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨t, ht, -⟩ := hd hx
    exact ⟨t, ht⟩
  obtain ⟨s, hs⟩ := exists_isLUB hTne
  have hsT : s ∈ T := hT subset_rfl hTne (IsChain.directedOn (isChain_of_trichotomous T)) hs
  refine ⟨s, hsT, ha.2 fun x hx ↦ ?_⟩
  obtain ⟨t, ht, hxt⟩ := hd hx
  exact hxt.trans (hs.1 ht)

/-- `(0, 1]` is `C_σ`-determined. -/
theorem isCSigmaDetermined : IsCSigmaDetermined UnitIoc :=
  isCSigmaDetermined_of_lowerClosure isDcpo lowerClosureStable

end UnitIoc

end TopologyByExample.OpenProblems.Solutions.CSigma
