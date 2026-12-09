/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Hat
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Basic.Finite.Sigma
public import Mathlib.Basic.Finite.Prod

/-!
# Independence from independence of the hats

If the hat of a finite system is independent on a condition, the hat map is injective on its
members of positive arity, and its `0`-ary members are linearly independent vectors, then the
system itself is independent on some condition. Over a finite field. This combines Kunen's
Lemma 3.5 (splitting off the `0`-ary members) and Lemma 3.7 into one statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E] {u : Ultrafilter ℕ}

/-- If `f ∘ Φ` is linearly independent for a surjective `Φ`, then so is `f`. -/
theorem linearIndependent_of_comp_surjective {ι ι' : Type*} {f : ι' → E} (Φ : ι → ι')
    (hΦ : Function.Surjective Φ) (hv : LinearIndependent K (f ∘ Φ)) :
    LinearIndependent K f := by
  have hinj : Function.Injective Φ := fun a b hab => hv.injective (by simp [hab])
  exact (linearIndependent_equiv (Equiv.ofBijective Φ ⟨hinj, hΦ⟩)).1 hv

/-- The indices of the hat family of a system `W` over `τ`: a member `w` of positive arity
`m + 1` and a strictly increasing `m`-tuple with values in `τ`. -/
def HIdx (W : Set (Seq E)) (τ : Set ℕ) : Type _ :=
  {q : Σ m : ℕ, ((Fin (m + 1) → ℕ) → E) × (Fin m → ℕ) //
    (⟨q.1 + 1, q.2.1⟩ : Seq E) ∈ W ∧ StrictMono q.2.2 ∧ ∀ j, q.2.2 j ∈ τ}

/-- Appending a larger element `β` to the tuple of a hat index gives an index of the family
over `insert β τ`. -/
def HIdx.toFam {W : Set (Seq E)} {τ : Finset ℕ} {β : ℕ} (hβ : ∀ x ∈ τ, x < β)
    (q : HIdx W (τ : Set ℕ)) : FamIdx W ((insert β τ : Finset ℕ) : Set ℕ) :=
  ⟨⟨⟨q.val.1 + 1, q.val.2.1⟩, Fin.snoc q.val.2.2 β⟩, q.property.1, by
    intro i j hij
    refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
    · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
      simpa using hβ _ (q.property.2.2 i)
    · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
      · exact absurd hij (not_lt.2 (Fin.le_last _))
      · simpa using q.property.2.1 (Fin.castSucc_lt_castSucc_iff.1 hij), by
    intro j
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simp
    · simpa using Or.inr (q.property.2.2 i)⟩

omit [AddCommGroup E] in
/-- Distinct hat indices give distinct indices over `insert β τ`. -/
theorem HIdx.toFam_injective {W : Set (Seq E)} {τ : Finset ℕ} {β : ℕ}
    (hβ : ∀ x ∈ τ, x < β) : Function.Injective (HIdx.toFam (W := W) hβ) := by
  rintro ⟨⟨m, w, t⟩, hq⟩ ⟨⟨m', w', t'⟩, hq'⟩ h
  have h' := congrArg Subtype.val h
  obtain ⟨hmw, ht⟩ := Sigma.mk.inj_iff.1 h'
  obtain ⟨hm, hw⟩ := Sigma.mk.inj_iff.1 hmw
  obtain rfl : m = m' := Nat.succ.inj hm
  obtain rfl := eq_of_heq hw
  have ht' := congrArg Fin.init (eq_of_heq ht)
  simp only [Fin.init_snoc] at ht'
  subst ht'
  rfl

omit [AddCommGroup E] in
/-- A finite system has finitely many indices over a finite set. -/
theorem finite_famIdx {W : Set (Seq E)} (hW : W.Finite) (τ : Finset ℕ) :
    Finite (FamIdx W (τ : Set ℕ)) := by
  have := hW.to_subtype
  refine Finite.of_injective (β := Σ w : W, Fin w.val.1 → τ)
    (fun p => ⟨⟨p.val.1, p.property.1⟩, fun j => ⟨p.val.2 j, p.property.2.2 j⟩⟩) ?_
  rintro ⟨⟨w, a⟩, hp⟩ ⟨⟨w', a'⟩, hq⟩ h
  simp only [Sigma.mk.inj_iff, Subtype.mk.injEq] at h
  obtain ⟨rfl, h⟩ := h
  have : a = a' := funext fun j => congrArg Subtype.val (congrFun (eq_of_heq h) j)
  subst this
  rfl

omit [AddCommGroup E] in
/-- A finite system has finitely many hat indices over a finite set. -/
theorem finite_hIdx {W : Set (Seq E)} (hW : W.Finite) (τ : Finset ℕ) :
    Finite (HIdx W (τ : Set ℕ)) := by
  have hβ : ∀ x ∈ τ, x < τ.sup id + 1 := fun x hx =>
    Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)
  have := finite_famIdx hW (insert (τ.sup id + 1) τ)
  exact Finite.of_injective _ (HIdx.toFam_injective (W := W) hβ)

/-- Over a good set, the hats indexed by `HIdx` are linearly independent. -/
theorem hat_linearIndependent {W : Set (Seq E)} {C₀ : Cond u} (hinj : HatInj K u W)
    (hhat : C₀.IndepOn K (hatSet K u W)) {τ : Finset ℕ} (hτ : C₀.Good τ) :
    LinearIndependent K (fun q : HIdx W (τ : Set ℕ) => hatQ K u q.val.2.1 q.val.2.2) := by
  let χ : HIdx W (τ : Set ℕ) → FamIdx (hatSet K u W) (τ : Set ℕ) := fun q =>
    ⟨⟨⟨q.val.1, hatQ K u q.val.2.1⟩, q.val.2.2⟩, ⟨q.val.1, q.val.2.1, q.property.1, rfl⟩,
      q.property.2.1, q.property.2.2⟩
  have hχ : Function.Injective χ := by
    rintro ⟨⟨m, w, t⟩, hq⟩ ⟨⟨m', w', t'⟩, hq'⟩ h
    have h' := congrArg Subtype.val h
    obtain ⟨hmw, ht⟩ := Sigma.mk.inj_iff.1 h'
    obtain ⟨rfl, hw⟩ := Sigma.mk.inj_iff.1 hmw
    obtain rfl := hinj m w w' hq.1 hq'.1 (eq_of_heq hw)
    obtain rfl := eq_of_heq ht
    rfl
  exact (hhat τ hτ).comp χ hχ

/-- The family over `insert β τ` (with `β` above `τ`) is independent as soon as the family over
`τ` together with the values of the hat indices at `β` is. -/
theorem linearIndependent_insert_of_sum {W : Set (Seq E)} {τ : Finset ℕ} {β : ℕ}
    (hβ : ∀ x ∈ τ, x < β)
    (h : LinearIndependent K (Sum.elim (fam W (τ : Set ℕ))
      (fun q : HIdx W (τ : Set ℕ) => q.val.2.1 (Fin.snoc q.val.2.2 β)))) :
    LinearIndependent K (fam W ((insert β τ : Finset ℕ) : Set ℕ)) := by
  refine linearIndependent_of_comp_surjective (Sum.elim
    (fun p : FamIdx W (τ : Set ℕ) => ⟨p.val, p.property.1, p.property.2.1,
      fun j => Finset.mem_coe.2 (Finset.mem_insert_of_mem (p.property.2.2 j))⟩)
    (HIdx.toFam hβ)) ?_ ?_
  · rintro ⟨⟨⟨k, w⟩, α⟩, hW, hα, hmem⟩
    by_cases hτ : ∀ j, α j ∈ τ
    · exact ⟨Sum.inl ⟨⟨⟨k, w⟩, α⟩, hW, hα, hτ⟩, rfl⟩
    · push Not at hτ
      obtain ⟨j, hj⟩ := hτ
      have hjβ : α j = β := by simpa [hj] using hmem j
      cases k with
      | zero => exact j.elim0
      | succ m =>
        have hlast : α (Fin.last m) = β := by
          have h1 := hmem (Fin.last m)
          simp only [Finset.coe_insert, Set.mem_insert_iff, Finset.mem_coe] at h1
          rcases h1 with h1 | h1
          · exact h1
          · exact absurd (hβ _ h1) (not_lt.2 (hjβ ▸ hα.monotone (Fin.le_last j)))
        have hinit : ∀ i, Fin.init α i ∈ (τ : Set ℕ) := by
          intro i
          have h1 := hmem i.castSucc
          have hlt : α i.castSucc < β := hlast ▸ hα (Fin.castSucc_lt_last i)
          simp only [Finset.coe_insert, Set.mem_insert_iff, Finset.mem_coe] at h1
          rcases h1 with h1 | h1
          · exact absurd h1 hlt.ne
          · exact h1
        refine ⟨Sum.inr ⟨⟨m, w, Fin.init α⟩, hW, hα.comp Fin.strictMono_castSucc, hinit⟩, ?_⟩
        apply Subtype.ext
        change (⟨⟨m + 1, w⟩, Fin.snoc (Fin.init α) β⟩ : Σ w : Seq E, Fin w.1 → ℕ) =
          ⟨⟨m + 1, w⟩, α⟩
        rw [← hlast, Fin.snoc_init_self]
  · convert h using 1
    ext (_ | _) <;> rfl

/-- For `τ` good for `C₀` with an independent family, the family over `insert β τ` is
independent for `u`-almost all `β` above `τ`. -/
theorem eventually_linearIndependent_insert [Finite K] {W : Set (Seq E)} (hW : W.Finite)
    {C₀ : Cond u} (hinj : HatInj K u W) (hhat : C₀.IndepOn K (hatSet K u W)) {τ : Finset ℕ}
    (hτ : C₀.Good τ) (hli : LinearIndependent K (fam W (τ : Set ℕ))) :
    ∀ᶠ β in (u : Filter ℕ), (∀ x ∈ τ, x < β) →
      LinearIndependent K (fam W ((insert β τ : Finset ℕ) : Set ℕ)) := by
  classical
  have := finite_famIdx hW τ
  have := finite_hIdx hW τ
  have : Fintype (FamIdx W (τ : Set ℕ)) := Fintype.ofFinite _
  have : Fintype (HIdx W (τ : Set ℕ)) := Fintype.ofFinite _
  let F : HIdx W (τ : Set ℕ) → ℕ → E := fun q β => q.val.2.1 (Fin.snoc q.val.2.2 β)
  let v : ℕ → FamIdx W (τ : Set ℕ) ⊕ HIdx W (τ : Set ℕ) → E := fun β =>
    Sum.elim (fam W (τ : Set ℕ)) (fun q => F q β)
  by_contra hcon
  rw [← Ultrafilter.eventually_not] at hcon
  have hex : ∀ᶠ β in (u : Filter ℕ), ∃ g : FamIdx W (τ : Set ℕ) ⊕ HIdx W (τ : Set ℕ) → K,
      g ≠ 0 ∧ ∑ i, g i • v β i = 0 := by
    filter_upwards [hcon] with β hβ
    push Not at hβ
    obtain ⟨hlt, hβ⟩ := hβ
    have hnot : ¬ LinearIndependent K (v β) := fun h =>
      hβ (linearIndependent_insert_of_sum hlt h)
    rw [Fintype.linearIndependent_iff] at hnot
    push Not at hnot
    obtain ⟨g, hg, i, hi⟩ := hnot
    exact ⟨g, fun h => hi (by simp [h]), hg⟩
  obtain ⟨g, hg⟩ := Ultrafilter.eventually_exists_iff.1 hex
  obtain ⟨β₀, hg0, -⟩ := hg.exists
  have hsplit : ∀ β, ∑ i, g i • v β i =
      (∑ o, g (Sum.inl o) • fam W (τ : Set ℕ) o) + ∑ q, g (Sum.inr q) • F q β := by
    intro β
    simp [v, Fintype.sum_sum_type]
  set z := ∑ o, g (Sum.inl o) • fam W (τ : Set ℕ) o with hz
  have hN : ∀ q, g (Sum.inr q) = 0 := by
    have hfun : (fun β => ∑ q, g (Sum.inr q) • F q β) = ∑ q, g (Sum.inr q) • F q := by
      ext β
      simp [Finset.sum_apply]
    have hgerm : (∑ q, g (Sum.inr q) • hat u q.val.2.1 q.val.2.2) = constL K u (-z) := by
      have : (∑ q, g (Sum.inr q) • hat u q.val.2.1 q.val.2.2) =
          germL K u (fun β => ∑ q, g (Sum.inr q) • F q β) := by
        rw [hfun, map_sum]
        simp only [map_smul]
        rfl
      rw [this]
      refine Germ.coe_eq.2 ?_
      filter_upwards [hg] with β hβ
      rw [hsplit] at hβ
      exact eq_neg_of_add_eq_zero_right hβ.2
    have hrel : ∑ q, g (Sum.inr q) • hatQ K u q.val.2.1 q.val.2.2 = 0 := by
      have : ∑ q, g (Sum.inr q) • hatQ K u q.val.2.1 q.val.2.2 =
          Submodule.mkQ _ (∑ q, g (Sum.inr q) • hat u q.val.2.1 q.val.2.2) := by
        simp only [hatQ, map_sum, map_smul]
      rw [this, hgerm, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      exact LinearMap.mem_range_self _ _
    exact Fintype.linearIndependent_iff.1 (hat_linearIndependent hinj hhat hτ) _ hrel
  have hO : ∀ o, g (Sum.inl o) = 0 := by
    obtain ⟨β, -, hβ⟩ := hg.exists
    rw [hsplit] at hβ
    simp only [hN, zero_smul, Finset.sum_const_zero, add_zero] at hβ
    exact Fintype.linearIndependent_iff.1 hli _ hβ
  exact hg0 (funext fun i => by cases i <;> simp [hN, hO])

/-- The family over the empty set is independent if the `0`-ary members are. -/
theorem linearIndependent_fam_empty {W : Set (Seq E)}
    (hzero : LinearIndepOn K id (zeroVecs W)) :
    LinearIndependent K (fam W ((∅ : Finset ℕ) : Set ℕ)) := by
  refine linearIndependent_of_comp_surjective (fun e : zeroVecs W =>
    (⟨⟨⟨0, fun _ => e.val⟩, Fin.elim0⟩, e.property, fun i => i.elim0, fun i => i.elim0⟩ :
      FamIdx W ((∅ : Finset ℕ) : Set ℕ))) ?_ hzero
  rintro ⟨⟨⟨k, w⟩, α⟩, hW, -, hmem⟩
  cases k with
  | succ m => simpa using hmem 0
  | zero =>
    have hw : (fun _ => w α) = w := funext fun x => congrArg w (Subsingleton.elim _ _)
    refine ⟨⟨w α, by simpa [zeroVecs, hw] using hW⟩, ?_⟩
    apply Subtype.ext
    exact Sigma.ext (show (⟨0, fun _ => w α⟩ : Seq E) = ⟨0, w⟩ from congrArg _ hw)
      (heq_of_eq (Subsingleton.elim _ _))

/-- **Kunen's Lemmas 3.5 and 3.7** (combined, condition form). -/
theorem exists_indepOn_of_hatSet [Finite K] {W : Set (Seq E)} (hW : W.Finite)
    {C₀ : Cond u} (hinj : HatInj K u W) (hhat : C₀.IndepOn K (hatSet K u W))
    (hzero : LinearIndepOn K id (zeroVecs W)) : ∃ C : Cond u, C.IndepOn K W := by
  classical
  let A : Finset ℕ → Set ℕ := fun τ => {β | C₀.Good τ → LinearIndependent K (fam W (τ : Set ℕ)) →
    (∀ x ∈ τ, x < β) → LinearIndependent K (fam W ((insert β τ : Finset ℕ) : Set ℕ))}
  have hA : ∀ τ, A τ ∈ u := by
    intro τ
    by_cases h : C₀.Good τ ∧ LinearIndependent K (fam W (τ : Set ℕ))
    · filter_upwards [eventually_linearIndependent_insert hW hinj hhat h.1 h.2] with β hβ _ _
        using hβ
    · exact Filter.univ_mem' fun β h1 h2 => absurd ⟨h1, h2⟩ h
  let C : Cond u := ⟨fun τ => C₀ τ ∩ A τ, fun τ => Filter.inter_mem (C₀.mem τ) (hA τ)⟩
  refine ⟨C, fun σ => ?_⟩
  induction σ using Finset.induction_on_max with
  | empty => exact fun _ => linearIndependent_fam_empty hzero
  | insert a s hlt ih =>
    intro hσ
    have hs : C.Good s := hσ.mono (Finset.subset_insert a s)
    have ha : a ∈ C s := hσ a (Finset.mem_insert_self a s) s (Finset.subset_insert a s) hlt
    exact ha.2 (hs.of_le fun _ => Set.inter_subset_left) (ih hs) hlt

end TopologyByExample.Bohr.NormalForm
