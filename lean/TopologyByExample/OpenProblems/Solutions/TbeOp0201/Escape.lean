/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.TreeCodes
public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.CaseA

/-!
# Escaping the members handled by the code of a Miller tree

Let `p` be a tree whose successor sets are almost disjoint from every member of a good family, and
let `q ⊆ p` be a Miller tree with code `τ`. A member of the family is *handled* by `τ` if its code
is an initial segment of `τ` or disagrees with `τ` below the length of `τ`. Fewer than `𝔡`
members have codes that are initial segments of `τ`, and each disagreement at `ζ` comes with a
single bound catching the splitting values on the wrong side of `S ζ`. Lemma 22 then prunes `q`
so that, along every strictly increasing branch, no finite set of handled members covers the range
modulo finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Ordinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- The code `c` is an initial segment of `τ` or disagrees with `τ` below both lengths. -/
def Handled (τ c : Code) : Prop :=
  CodeLE c τ ∨ ∃ ζ < τ.1, ζ < c.1 ∧ c.2 ζ ≠ τ.2 ζ

theorem Handled.mono {τ τ' c : Code} (h : Handled τ c) (hτ : CodeLE τ τ') : Handled τ' c := by
  rcases h with h | ⟨ζ, h1, h2, h3⟩
  · exact Or.inl (h.trans hτ)
  · exact Or.inr ⟨ζ, h1.trans_le hτ.1, h2, by rwa [← hτ.2 ζ h1]⟩

/-- Finite sets of a type of size below `𝔡` are fewer than `𝔡`. -/
theorem mk_finset_lt_dominating {α : Type} (h : #α < dominatingNumber) :
    #(Finset α) < dominatingNumber := by
  classical
  have h1 : #(Finset α) ≤ #(List α) :=
    mk_le_of_surjective (f := fun l : List α => l.toFinset) fun s =>
      ⟨s.toList, Finset.toList_toFinset s⟩
  exact h1.trans_lt ((mk_list_le_max α).trans_lt
    (max_lt aleph0_lt_dominatingNumber h))

section Escape

variable {S : Ordinal.{0} → Set ℕ} {G : Set (Set ℕ × Code)} {p : Set (List ℕ)}

/-- **The escaping subtree.** -/
theorem exists_escape (hS : OmegaSplitting S) (hG : GoodFam S G)
    (hp : ∀ s, ∀ A ∈ fam G, (succSet p s ∩ A).Finite) {q : Set (List ℕ)} (hq : IsMiller q)
    (hqp : q ⊆ p) :
    ∃ Gb : List ℕ → ℕ, ∀ f, IsBranch (prune q fun s k => Gb s ≤ k) f → StrictMono f →
      ∀ F : Finset (Set ℕ), (∀ A ∈ F, ∃ x ∈ G, x.1 = A ∧ Handled (treeCode S q) x.2) →
        (range f \ ⋃ A ∈ F, A).Infinite := by
  classical
  set τ := treeCode S q with hτdef
  have hτlt : τ.1 < dOrd := treeAlpha_lt hS hq
  set D : Set (Set ℕ) := Prod.fst '' {x ∈ G | CodeLE x.2 τ}
  -- bounds for the members with codes below `τ`
  have hbA : ∀ (s : List ℕ) (A : D), ∃ m, ∀ k ∈ succSet p s ∩ A.val, k < m := by
    rintro s ⟨A, ⟨x, hx, rfl⟩⟩
    obtain ⟨m, hm⟩ := (hp s x.1 ⟨x, hx.1, rfl⟩).bddAbove
    exact ⟨m + 1, fun k hk => Nat.lt_succ_of_le (hm hk)⟩
  choose bA hbA using hbA
  -- bounds for the disagreements
  have hbZ : ∀ t : τ.1.ToType, ∃ H : List ℕ → ℕ, ∀ f, IsBranch q f →
      ∀ᶠ n in atTop, pre f n ∈ Split q →
        f n ∈ side (S (Ordinal.ToType.mk.symm t).val) (!τ.2 (Ordinal.ToType.mk.symm t).val) →
        f n < H (pre f n) :=
    fun t => exists_bound_of_not_good hq (not_good_opp_of_lt hq (Ordinal.ToType.mk.symm t).property)
  choose bZ hbZ using hbZ
  let bound : D ⊕ τ.1.ToType → List ℕ → ℕ := fun j s =>
    match j with
    | Sum.inl A => bA s A
    | Sum.inr t => bZ t s
  let H : Finset (D ⊕ τ.1.ToType) → List ℕ → ℕ := fun i s => i.sup fun j => bound j s
  have hcard : #(Finset (D ⊕ τ.1.ToType)) < dominatingNumber := by
    refine mk_finset_lt_dominating ?_
    rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_toType]
    exact add_lt_of_lt aleph0_lt_dominatingNumber.le (mk_prefixes_lt hG hτlt)
      (card_lt_dominating hτlt)
  obtain ⟨Gb, hGb⟩ := exists_escaping_subtree hq H hcard
  refine ⟨Gb, fun f hf hmono F hF => ?_⟩
  have hfq : IsBranch q f := (isBranch_prune_iff.1 hf).1
  have hfp : IsBranch p f := hfq.mono hqp
  -- each handled member is avoided at the positions exceeding a suitable bound
  have hj : ∀ A ∈ F, ∃ j : D ⊕ τ.1.ToType, ∀ᶠ n in atTop, pre f n ∈ Split q →
      bound j (pre f n) ≤ f n → f n ∉ A := by
    intro A hA
    obtain ⟨x, hxG, rfl, hx⟩ := hF A hA
    rcases hx with hle | ⟨ζ, hζτ, hζx, hne⟩
    · refine ⟨Sum.inl ⟨x.1, x, ⟨hxG, hle⟩, rfl⟩, Eventually.of_forall fun n _ hb hn => ?_⟩
      have hsucc : f n ∈ succSet p (pre f n) := by
        change pre f n ++ [f n] ∈ p
        rw [← pre_succ]; exact hfp (n + 1)
      exact absurd (hbA (pre f n) _ (f n) ⟨hsucc, hn⟩) (not_lt.mpr hb)
    · set t : τ.1.ToType := Ordinal.ToType.mk ⟨ζ, hζτ⟩
      have htζ : (Ordinal.ToType.mk.symm t).val = ζ := by simp [t]
      refine ⟨Sum.inr t, ?_⟩
      have hfin := hG.bits x hxG ζ hζx
      have hside : x.2.2 ζ = !τ.2 ζ := by
        cases h1 : x.2.2 ζ <;> cases h2 : τ.2 ζ <;> simp_all
      obtain ⟨m, hm⟩ := hfin.bddAbove
      have hlarge : ∀ᶠ n in atTop, m < f n :=
        hmono.tendsto_atTop.eventually (eventually_gt_atTop m)
      filter_upwards [hbZ t f hfq, hlarge] with n h1 h2 hs hb hn
      rw [htζ] at h1
      refine absurd (h1 hs ?_) (not_lt.mpr hb)
      by_contra hns
      rw [← hside] at hns
      exact absurd (hm ⟨hn, hns⟩) (not_le.mpr h2)
  choose j hj using hj
  let i : Finset (D ⊕ τ.1.ToType) := F.attach.image fun A => j A.val A.property
  have hev : ∀ᶠ n in atTop, ∀ A ∈ F.attach, pre f n ∈ Split q →
      bound (j A.val A.property) (pre f n) ≤ f n → f n ∉ A.val :=
    (Finset.eventually_all F.attach).2 fun A _ => hj A.val A.property
  have hfreq : ∃ᶠ n in atTop, f n ∉ ⋃ A ∈ F, A := by
    refine ((hGb f hf i).and_eventually hev).mono fun n ⟨⟨hs, hle⟩, hA⟩ => ?_
    simp only [mem_iUnion, not_exists]
    intro A hAF
    refine hA ⟨A, hAF⟩ (Finset.mem_attach _ _) hs
      ((Finset.le_sup (f := fun j => bound j (pre f n)) ?_).trans hle)
    exact Finset.mem_image_of_mem (fun A : F => j A.val A.property) (Finset.mem_attach _ ⟨A, hAF⟩)
  rw [Nat.frequently_atTop_iff_infinite] at hfreq
  refine ((hfreq.image hmono.injective.injOn)).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨⟨n, rfl⟩, hn⟩

end Escape

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
