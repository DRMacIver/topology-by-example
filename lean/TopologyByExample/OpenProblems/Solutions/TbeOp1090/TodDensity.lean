/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.TodDensityCore

/-!
# A theorem of Todorčević on `𝔟 = ℵ₁`, from the jump lemma

We prove `TodorcevicLemma` from the jump lemma `JumpProp`: if some family of functions `ℕ → ℕ`
indexed by `ω₁` is unbounded modulo finite sets, there is `T : ω₁ → 2^{ω₁}` such that every
uncountable `A ⊆ ω₁` has a countable subset `D` whose image under `T` meets every basic open set
of `2^{ω₁}` with support above some `δ`.

The family is first replaced by a chain `F` (`IsTodChain`), and `T α γ` (for `α < γ`) is the
colour of the pair `(F α, F γ)`, read off from the oscillation of `F α` over `F γ`. If the
conclusion failed for `A`, a basic open set `box s v` witnessing the failure for `A ∩ [0, α]`
can be chosen for each `α`, giving an uncountable interleaved family of points of `A` and finite
sets above them. Since the oscillations realise every tuple `b + r + 1`
(`TodDensity.exists_osc_eq`), the colours realise every pattern, a contradiction.

## Main results

* `TodDensity.exists_pre_injective`: separating the members of the tuples by fixed prefixes;
* `TodDensity.exists_colour_eq`: the colours realise every pattern;
* `todorcevicLemma_of_jumpProp`: `JumpProp → TodorcevicLemma`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  for the statement, which they attribute to S. Todorčević, *Partition Problems in Topology*,
  Contemp. Math. 84, AMS, 1989, Theorem 1.3. That book was not consulted.
* L. Fontanella and B. Veličković, arXiv:1110.0614, §4, for the oscillation method used here.
  The step from nodes to oscillations is proved here by a different argument (a jump lemma) from
  the one given there.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

namespace TodDensity

/-- Uncountably many of the tuples `F (s ξ ·)` have the same prefixes of a fixed length `K`, and
these prefixes are pairwise distinct. -/
theorem exists_pre_injective {F : OmegaOne → ℕ → ℕ} (hF : IsTodChain F) {n : ℕ}
    {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (s : OmegaOne → Fin n → OmegaOne)
    (hs : ∀ ξ ∈ Ξ, StrictMono (s ξ)) :
    ∃ K : ℕ, ∃ ρ : Fin n → List ℕ, Function.Injective ρ ∧ ∃ Ξ' ⊆ Ξ, ¬ Ξ'.Countable ∧
      ∀ ξ ∈ Ξ', ∀ j, pre (F (s ξ j)) K = ρ j := by
  classical
  have hK : ∀ ξ ∈ Ξ, ∃ K, Function.Injective fun j ↦ pre (F (s ξ j)) K := by
    intro ξ hξ
    have : ∀ p : Fin n × Fin n, ∃ k, p.1 ≠ p.2 → F (s ξ p.1) k ≠ F (s ξ p.2) k := fun p ↦ by
      by_cases h : p.1 = p.2
      · exact ⟨0, fun h' ↦ absurd h h'⟩
      · have : F (s ξ p.1) ≠ F (s ξ p.2) := fun he ↦
          h ((hs ξ hξ).injective (hF.injective he))
        obtain ⟨k, hk⟩ := Function.ne_iff.1 this
        exact ⟨k, fun _ ↦ hk⟩
    choose k hk using this
    refine ⟨Finset.univ.sup fun p ↦ k p + 1, fun j j' he ↦ ?_⟩
    by_contra hne
    have hlt : k (j, j') < Finset.univ.sup fun p ↦ k p + 1 :=
      Nat.lt_of_succ_le (Finset.le_sup (f := fun p ↦ k p + 1) (Finset.mem_univ (j, j')))
    have hext := extends_pre_self (F (s ξ j)) (Finset.univ.sup fun p ↦ k p + 1)
    simp only at he
    rw [he] at hext
    exact hk (j, j') hne (extends_pre_iff.1 hext _ hlt)
  choose! K hK using hK
  obtain ⟨ξ₀, hξ₀, hfib⟩ := exists_not_countable_fiber hΞ fun ξ ↦
    (K ξ, fun j ↦ pre (F (s ξ j)) (K ξ))
  refine ⟨K ξ₀, fun j ↦ pre (F (s ξ₀ j)) (K ξ₀), hK ξ₀ hξ₀, _, sep_subset _ _, hfib, ?_⟩
  intro ξ hξ j
  obtain ⟨h1, h2⟩ := Prod.mk.inj hξ.2
  have := congrFun h2 j
  rwa [h1] at this

/-- **The colours realise every pattern**: for every `w`, some `η < ξ` in the family have the
colour of `(F (a η), F (s ξ j))` equal to `w j` for every `j`. -/
theorem exists_colour_eq (hJ : JumpProp) {F : OmegaOne → ℕ → ℕ} (hF : IsTodChain F) {n : ℕ}
    {Ξ : Set OmegaOne} (hΞ : ¬ Ξ.Countable) (a : OmegaOne → OmegaOne)
    (s : OmegaOne → Fin n → OmegaOne) (hs : ∀ ξ ∈ Ξ, StrictMono (s ξ))
    (has : ∀ ξ ∈ Ξ, ∀ j, a ξ < s ξ j)
    (hint : ∀ η ∈ Ξ, ∀ ξ ∈ Ξ, η < ξ → a η < a ξ ∧ ∀ j, s η j < a ξ) (w : Fin n → Bool) :
    ∃ η ∈ Ξ, ∃ ξ ∈ Ξ, η < ξ ∧ ∀ j, colour (F (a η)) (F (s ξ j)) = w j := by
  classical
  obtain ⟨K, ρ, hρ, Ξ', hΞ'Ξ, hΞ', hpre⟩ := exists_pre_injective hF hΞ s hs
  obtain ⟨b, hb⟩ := exists_osc_eq hJ hF hΞ' a s (fun ξ hξ ↦ (hs ξ (hΞ'Ξ hξ)).monotone)
    (fun ξ hξ ↦ has ξ (hΞ'Ξ hξ)) (fun η hη ξ hξ ↦ hint η (hΞ'Ξ hη) ξ (hΞ'Ξ hξ))
  set S : Finset (List ℕ) := (Finset.univ.filter fun j ↦ w j = true).image ρ
  set i := Nat.pair (Encodable.encode (K, S)) (Finset.univ.sup b)
  have hbi : ∀ j, b j < 2 ^ i := fun j ↦
    (Finset.le_sup (f := b) (Finset.mem_univ j)).trans_lt
      ((Nat.right_le_pair _ _).trans_lt Nat.lt_two_pow_self)
  obtain ⟨η, hη, ξ, hξ, hηξ, hosc⟩ := hb (2 ^ i - 1)
  refine ⟨η, hΞ'Ξ hη, ξ, hΞ'Ξ hξ, hηξ, fun j ↦ ?_⟩
  have h1 : 1 ≤ 2 ^ i := Nat.one_le_two_pow
  have key : osc (F (a η)) (F (s ξ j)) = b j + 2 ^ i := by rw [hosc j]; omega
  rw [colour_eq (hbi j) key, hpre ξ hξ j]
  cases hw : w j <;> simp [S, hρ.eq_iff, hw]

/-- A recursion on `ω₁` with countable look-back: for every `R` there is `ξ` with
`R β (ξ β) ≤ ξ α` whenever `β < α`. -/
theorem exists_omegaOne_rec_bound (R : OmegaOne → OmegaOne → OmegaOne) :
    ∃ ξ : OmegaOne → OmegaOne, ∀ α β, β < α → R β (ξ β) ≤ ξ α := by
  have hb : ∀ s : Set OmegaOne, s.Countable → ∃ b, ∀ a ∈ s, a ≤ b :=
    fun s hs ↦ OmegaOne.bddAbove_of_countable hs
  choose! bnd hbnd using hb
  let ξ : OmegaOne → OmegaOne := (wellFounded_lt (α := OmegaOne)).fix
    (fun α rec ↦ bnd (range fun b : Iio α ↦ R b (rec b b.property)))
  refine ⟨ξ, fun α β hβ ↦ ?_⟩
  have hξ : ξ α = bnd (range fun b : Iio α ↦ R b (ξ b)) :=
    WellFounded.fix_eq _ _ _
  have := (OmegaOne.countable_Iio α).to_subtype
  rw [hξ]
  exact hbnd _ (countable_range _) _ ⟨⟨β, hβ⟩, rfl⟩

end TodDensity

open TodDensity in
/-- **The statement Dow and Hart attribute to Todorčević** (for `𝔟 = ℵ₁`, two-valued form), from
the jump lemma: if some `ω₁`-family of functions `ℕ → ℕ` is unbounded modulo finite sets, there is
`T : ω₁ → 2^{ω₁}` such that for every uncountable `A ⊆ ω₁`, some countable `D ⊆ A` has image
meeting every basic open set of `2^{ω₁}` with support above some `δ`. -/
theorem todorcevicLemma_of_jumpProp (hJ : JumpProp) : TodorcevicLemma := by
  classical
  rintro ⟨F₀, hF₀⟩
  obtain ⟨F, hF⟩ := exists_isTodChain F₀ hF₀
  set T : OmegaOne → OmegaOne → Bool := fun α γ ↦ if α < γ then colour (F α) (F γ) else false
  refine ⟨T, fun A hA ↦ ?_⟩
  by_contra hbad
  -- For each `x`, a basic open set above `x` missed by `T` on `A ∩ [0, x]`.
  have hbad' : ∀ x : OmegaOne, ∃ S : Finset OmegaOne, ∃ V : OmegaOne → Bool,
      (∀ γ ∈ S, x < γ) ∧ ∀ α ∈ A, α ≤ x → T α ∉ box S V := by
    intro x
    by_contra hx
    push Not at hx
    obtain ⟨δ, hδ⟩ := exists_gt x
    refine hbad ⟨A ∩ Iic x, inter_subset_left, (OmegaOne.countable_Iic x).mono inter_subset_right,
      δ, fun S V hS ↦ ?_⟩
    obtain ⟨α, hαA, hαx, hαT⟩ := hx S V fun γ hγ ↦ hδ.trans_le (hS γ hγ)
    exact ⟨α, ⟨hαA, hαx⟩, hαT⟩
  choose S V hS hSV using hbad'
  -- An interleaved `ω₁`-sequence of points of `A`.
  have hpA : ∀ x, ∃ y ∈ A, x ≤ y := by
    intro x
    by_contra h
    push Not at h
    exact hA ((OmegaOne.countable_Iio x).mono fun y hy ↦ h y hy)
  choose pA hpAA hpAle using hpA
  have hub : ∀ x, ∃ u, ∀ γ ∈ insert (pA x) (S (pA x) : Set OmegaOne), γ < u := fun x ↦
    exists_forall_lt_of_countable ((S (pA x)).finite_toSet.insert _).countable
  choose ub hub using hub
  obtain ⟨ζ, hζ⟩ := exists_omegaOne_rec_bound fun _ x ↦ ub x
  set a : OmegaOne → OmegaOne := fun ξ ↦ pA (ζ ξ)
  have haA : ∀ ξ, a ξ ∈ A := fun ξ ↦ hpAA _
  have hlt : ∀ η ξ, η < ξ → ∀ γ ∈ insert (a η) (S (a η) : Set OmegaOne), γ < a ξ :=
    fun η ξ h γ hγ ↦ ((hub (ζ η) γ hγ).trans_le (hζ ξ η h)).trans_le (hpAle _)
  -- Fixing the size of `S (a ξ)` and the pattern of `V (a ξ)` on it.
  obtain ⟨ξ₀, -, hfib₁⟩ := exists_not_countable_fiber not_countable_univ fun ξ ↦ (S (a ξ)).card
  set n := (S (a ξ₀)).card
  set Ξ₁ := {ξ ∈ univ | (S (a ξ)).card = n}
  set s : OmegaOne → Fin n → OmegaOne := fun ξ j ↦
    if h : (S (a ξ)).card = n then (S (a ξ)).orderEmbOfFin h j else a ξ
  have hs_eq : ∀ ξ (h : (S (a ξ)).card = n) j, s ξ j = (S (a ξ)).orderEmbOfFin h j :=
    fun ξ h j ↦ by simp only [s, h, ↓reduceDIte]
  obtain ⟨ξ₁, -, hfib₂⟩ := exists_not_countable_fiber hfib₁ fun ξ (j : Fin n) ↦ V (a ξ) (s ξ j)
  set Ξ₂ := {ξ ∈ Ξ₁ | (fun j ↦ V (a ξ) (s ξ j)) = fun j ↦ V (a ξ₁) (s ξ₁ j)}
  have hcard : ∀ ξ ∈ Ξ₂, (S (a ξ)).card = n := fun ξ hξ ↦ hξ.1.2
  have hsmem : ∀ ξ ∈ Ξ₂, ∀ j, s ξ j ∈ S (a ξ) := fun ξ hξ j ↦ by
    rw [hs_eq ξ (hcard ξ hξ)]
    exact Finset.orderEmbOfFin_mem _ _ _
  obtain ⟨η, hη, ξ, hξ, hηξ, hcol⟩ := exists_colour_eq hJ hF hfib₂ a s
    (fun ξ hξ ↦ by
      intro j j' h
      rw [hs_eq ξ (hcard ξ hξ), hs_eq ξ (hcard ξ hξ)]
      exact ((S (a ξ)).orderEmbOfFin (hcard ξ hξ)).strictMono h)
    (fun ξ hξ j ↦ hS _ _ (hsmem ξ hξ j))
    (fun η _ ξ _ h ↦ ⟨hlt η ξ h _ (mem_insert _ _),
      fun j ↦ hlt η ξ h _ (mem_insert_of_mem _ (Finset.mem_coe.2 (hsmem η ‹_› j)))⟩)
    fun j ↦ V (a ξ₁) (s ξ₁ j)
  refine hSV (a ξ) (a η) (haA η) (hlt η ξ hηξ _ (mem_insert _ _)).le fun γ hγ ↦ ?_
  have : γ ∈ Set.range ((S (a ξ)).orderEmbOfFin (hcard ξ hξ)) := by
    rw [Finset.range_orderEmbOfFin]
    exact hγ
  obtain ⟨j, rfl⟩ := this
  rw [← hs_eq ξ (hcard ξ hξ) j]
  have hlt' : a η < s ξ j := (hlt η ξ hηξ _ (mem_insert _ _)).trans (hS _ _ (hsmem ξ hξ j))
  simp only [T, hlt', ↓reduceIte, hcol j]
  exact (congrFun hξ.2 j).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
