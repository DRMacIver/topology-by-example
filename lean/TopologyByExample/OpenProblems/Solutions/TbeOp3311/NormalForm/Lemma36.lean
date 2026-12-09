/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Hat

/-!
# Hats of an independent system are independent

If a system is independent on a condition `C`, then its hat is independent on `C` in the quotient
of the ultrapower by the constants, and distinct members of positive arity have distinct hats
(Kunen's Lemma 3.6).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E] {u : Ultrafilter ℕ}

/-- The indices of the hat family of a system `W` over a set `σ`: a member `w` of `W` of arity
`m + 1` and a strictly increasing `m`-tuple with values in `σ`. -/
def HatIdx (W : Set (Seq E)) (σ : Set ℕ) : Type _ :=
  {q : Σ m : ℕ, ((Fin (m + 1) → ℕ) → E) × (Fin m → ℕ) //
    (⟨q.1 + 1, q.2.1⟩ : Seq E) ∈ W ∧ StrictMono q.2.2 ∧ ∀ j, q.2.2 j ∈ σ}

variable (K u) in
/-- The hat family of a system `W` over a set `σ`, indexed by `HatIdx W σ`. -/
def hatFam (W : Set (Seq E)) (σ : Set ℕ) : HatIdx W σ → UQuot K E u :=
  fun q => hatQ K u q.val.2.1 q.val.2.2

/-- Appending a large element `β` of `τ` to the tuple of a hat index over `σ ⊆ τ` gives an index
of the family of `W` over `τ`. -/
def snocIdx {W : Set (Seq E)} {σ τ : Set ℕ} (β : ℕ) (hβ : β ∈ τ) (hlt : ∀ x ∈ σ, x < β)
    (hsub : σ ⊆ τ) (q : HatIdx W σ) : FamIdx W τ :=
  ⟨⟨⟨q.val.1 + 1, q.val.2.1⟩, Fin.snoc q.val.2.2 β⟩, q.property.1, by
    refine ⟨?_, ?_⟩
    · intro i j hij
      refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
      · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
        simpa using hlt _ (q.property.2.2 i)
      · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
        · exact absurd hij (not_lt.2 (Fin.le_last _))
        · simpa using q.property.2.1 (Fin.castSucc_lt_castSucc_iff.1 hij)
    · intro j
      refine Fin.lastCases ?_ (fun i => ?_) j
      · simpa using hβ
      · simpa using hsub (q.property.2.2 i)⟩

omit [AddCommGroup E] in
/-- Appending elements to hat indices is injective, and remembers the appended element. -/
theorem snocIdx_eq_snocIdx {W : Set (Seq E)} {σ τ : Set ℕ} {β β' : ℕ} {hβ : β ∈ τ}
    {hβ' : β' ∈ τ} {hlt : ∀ x ∈ σ, x < β} {hlt' : ∀ x ∈ σ, x < β'} {hsub : σ ⊆ τ}
    {q q' : HatIdx W σ} (h : snocIdx β hβ hlt hsub q = snocIdx β' hβ' hlt' hsub q') :
    β = β' ∧ q = q' := by
  obtain ⟨⟨m, w, t⟩, hq⟩ := q
  obtain ⟨⟨m', w', t'⟩, hq'⟩ := q'
  obtain ⟨h1, ht⟩ := Sigma.mk.inj_iff.1 (congrArg Subtype.val h)
  obtain ⟨hm, hw⟩ := Sigma.mk.inj_iff.1 h1
  dsimp only at hm hw
  obtain rfl : m = m' := by omega
  obtain rfl := eq_of_heq hw
  have ht := eq_of_heq ht
  have h1 : β = β' := by simpa [snocIdx] using congrFun ht (Fin.last m)
  have h2 : t = t' := by
    funext j
    simpa [snocIdx] using congrFun ht j.castSucc
  subst h1 h2
  exact ⟨rfl, rfl⟩

/-- Over a good set, the hat family of a system independent on `C` is linearly independent. -/
theorem linearIndependent_hatFam (hu : (u : Filter ℕ) ≤ cofinite) {C : Cond u}
    {W : Set (Seq E)} (h : C.IndepOn K W) {σ : Finset ℕ} (hσ : C.Good σ) :
    LinearIndependent K (hatFam K u W (σ : Set ℕ)) := by
  classical
  rw [linearIndependent_iff']
  intro s g hrel
  set F : HatIdx W (σ : Set ℕ) → ℕ → E := fun q β => q.val.2.1 (Fin.snoc q.val.2.2 β)
  have hrel' : Submodule.mkQ (LinearMap.range (constL (E := E) K u))
      (germL K u (∑ i ∈ s, g i • F i)) = 0 := by
    rw [← hrel]
    simp only [map_sum, map_smul]
    rfl
  rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, LinearMap.mem_range] at hrel'
  obtain ⟨z, hz⟩ := hrel'
  change ((fun _ => z : ℕ → E) : Germ (u : Filter ℕ) E) = ((∑ i ∈ s, g i • F i : ℕ → E) :
    Germ (u : Filter ℕ) E) at hz
  have hU : {β | ∑ i ∈ s, g i • F i β = z} ∈ u := by
    filter_upwards [Germ.coe_eq.1 hz] with β hβ
    simp only [← Finset.sum_apply, ← Pi.smul_apply]
    exact hβ.symm
  obtain ⟨β, hβU, hβN, hβC⟩ := C.exists_next hu σ (σ.sup id) hU
  have hltβ : ∀ x ∈ σ, x < β := fun x hx => (Finset.le_sup (f := id) hx).trans_lt hβN
  set σ₁ := insert β σ
  have hσ₁ : C.Good σ₁ := hσ.insert_of_lt hltβ hβC
  obtain ⟨β', hβ'U, hβ'N, hβ'C⟩ := C.exists_next hu σ₁ (σ₁.sup id) hU
  have hltβ' : ∀ x ∈ σ₁, x < β' := fun x hx => (Finset.le_sup (f := id) hx).trans_lt hβ'N
  set σ₂ := insert β' σ₁
  have hσ₂ : C.Good σ₂ := hσ₁.insert_of_lt hltβ' hβ'C
  have hsub₁ : (σ : Set ℕ) ⊆ σ₂ := fun x hx => by
    simp only [Finset.coe_insert, σ₂, σ₁]; exact Or.inr (Or.inr hx)
  have hmem₁ : β ∈ (σ₂ : Set ℕ) := by simp [σ₂, σ₁]
  have hmem₂ : β' ∈ (σ₂ : Set ℕ) := by simp [σ₂]
  have hlt₂ : ∀ x ∈ (σ : Set ℕ), x < β' :=
    fun x hx => hltβ' x (Finset.mem_insert_of_mem hx)
  have hne : β ≠ β' := (hltβ' β (Finset.mem_insert_self _ _)).ne
  set φ₁ := snocIdx (W := W) β hmem₁ hltβ hsub₁
  set φ₂ := snocIdx (W := W) β' hmem₂ hlt₂ hsub₁
  have hinj : Function.Injective (Sum.elim φ₁ φ₂) :=
    Function.Injective.sumElim (fun _ _ h => (snocIdx_eq_snocIdx h).2)
      (fun _ _ h => (snocIdx_eq_snocIdx h).2) (fun _ _ h => hne (snocIdx_eq_snocIdx h).1)
  have hli := linearIndependent_iff'.1 ((h σ₂ hσ₂).comp _ hinj) (s.disjSum s)
    (Sum.elim g (-g))
  intro i hi
  refine hli ?_ (Sum.inl i) (Finset.inl_mem_disjSum.2 hi)
  rw [Finset.sum_disjSum]
  change ∑ i ∈ s, g i • F i β + ∑ i ∈ s, (-g) i • F i β' = 0
  simp only [Pi.neg_apply, neg_smul, Finset.sum_neg_distrib]
  rw [show ∑ i ∈ s, g i • F i β = z from hβU, show ∑ i ∈ s, g i • F i β' = z from hβ'U,
    add_neg_cancel]

/-- **Kunen's Lemma 3.6** (condition form). The hat of a system independent on `C` is
independent on `C`, and the hat map is injective on the members of positive arity. -/
theorem hatSet_indepOn_of_indepOn (hu : (u : Filter ℕ) ≤ cofinite) {C : Cond u}
    {W : Set (Seq E)} (h : C.IndepOn K W) : C.IndepOn K (hatSet K u W) ∧ HatInj K u W := by
  classical
  have hinj : HatInj K u W := by
    intro m w w' hw hw' heq
    obtain ⟨t, ht⟩ := C.exists_goodTup hu m
    let q : HatIdx W ((Finset.univ.image t : Finset ℕ) : Set ℕ) :=
      ⟨⟨m, (w, t)⟩, hw, ht.1, fun j => by simp⟩
    let q' : HatIdx W ((Finset.univ.image t : Finset ℕ) : Set ℕ) :=
      ⟨⟨m, (w', t)⟩, hw', ht.1, fun j => by simp⟩
    have hqq : q = q' := (linearIndependent_hatFam hu h ht.2).injective (congrFun heq t)
    have := (Sigma.mk.inj_iff.1 (congrArg Subtype.val hqq)).2
    exact (Prod.mk.inj (eq_of_heq this)).1
  refine ⟨fun σ hσ => ?_, hinj⟩
  let f : HatIdx W (σ : Set ℕ) → FamIdx (hatSet K u W) (σ : Set ℕ) := fun q =>
    ⟨⟨⟨q.val.1, hatQ K u q.val.2.1⟩, q.val.2.2⟩,
      ⟨q.val.1, q.val.2.1, q.property.1, rfl⟩, q.property.2⟩
  have hf : Function.Bijective f := by
    refine ⟨fun q q' hqq => ?_, fun p => ?_⟩
    · obtain ⟨⟨m, w, t⟩, hq⟩ := q
      obtain ⟨⟨m', w', t'⟩, hq'⟩ := q'
      obtain ⟨h1, ht⟩ := Sigma.mk.inj_iff.1 (congrArg Subtype.val hqq)
      obtain ⟨hm, hw⟩ := Sigma.mk.inj_iff.1 h1
      dsimp only at hm hw ht
      subst hm
      obtain rfl := eq_of_heq ht
      obtain rfl := hinj m w w' hq.1 hq'.1 (eq_of_heq hw)
      rfl
    · obtain ⟨⟨⟨k, g⟩, t⟩, hmem, hp⟩ := p
      obtain ⟨m, w, hw, hs⟩ := hmem
      obtain ⟨rfl, hg⟩ := Sigma.mk.inj_iff.1 hs
      obtain rfl := eq_of_heq hg
      exact ⟨⟨⟨_, (w, t)⟩, hw, hp⟩, rfl⟩
  exact (linearIndependent_equiv (Equiv.ofBijective f hf)).1 (linearIndependent_hatFam hu h hσ)

end TopologyByExample.Bohr.NormalForm
