/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import all TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2

/-!
# Non-isomorphic spaces of continuous functions on small almost disjoint families

We use the clopen indicator and duality lemmas of the solution of TBE-OP-1724.
The dual bound holds also when the family has size below the continuum. Among the
infinite subfamilies of one almost disjoint family, at most continuum many can
yield function spaces isomorphic to a given one. This applies at every infinite
cardinal `κ ≤ 𝔠` satisfying `𝔠 < 2 ^ κ`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set _root_.OnePoint CardinalCharacteristics RecentProgress3Part2 TbeOp1724
open Cardinal hiding univ

private theorem seq_le {X : Type} (hx : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, mk_nat, lift_aleph0]
  exact (power_le_power_right hx).trans_eq continuum_power_aleph0

private theorem pair_le {X Y : Type} (hx : #X ≤ 𝔠) (hy : #Y ≤ 𝔠) : #(X × Y) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hx hy).trans_eq continuum_mul_self

/-- A countable support suffices to code the branch weights. -/
private theorem dual_le {A : Set (Set ℕ)} [Nonempty A]
    (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    #(BoundedFunctional (OnePoint (Psi A))) ≤ 𝔠 := by
  classical
  choose b hb using fun φ : BoundedFunctional (OnePoint (Psi A)) ↦
    countable_iff_exists_subset_range.mp (φ.countable_support_weight hA)
  let code (φ : BoundedFunctional (OnePoint (Psi A))) :
      ℝ × (ℕ → ℝ) × (ℕ → A) × (ℕ → ℝ) :=
    (φ.mu univ isClopen_univ, φ.atom, b φ, φ.weight hA ∘ b φ)
  have hinj : Function.Injective code := by
    intro φ ψ heq
    obtain ⟨hu, ha, hb', hw⟩ : φ.mu univ isClopen_univ = ψ.mu univ isClopen_univ ∧
        φ.atom = ψ.atom ∧ b φ = b ψ ∧ φ.weight hA ∘ b φ = ψ.weight hA ∘ b ψ := by
      simpa only [code, Prod.mk.injEq] using heq
    apply BoundedFunctional.eq_of_mu_eq hA
    refine BoundedFunctional.mu_eq_of_data_eq hA ha ?_ hu
    funext a
    rw [← hb'] at hw
    by_cases h : a ∈ range (b φ)
    · obtain ⟨i, rfl⟩ := h
      exact congrFun hw i
    have h' : a ∉ range (b ψ) := hb' ▸ h
    exact (not_not.mp (fun hn ↦ h (hb φ hn)) : φ.weight hA a = 0).trans
      (not_not.mp (fun hn ↦ h' (hb ψ hn)) : ψ.weight hA a = 0).symm
  have hcard : #A ≤ 𝔠 := (mk_le_of_injective Subtype.val_injective).trans_eq mk_set_nat
  exact (mk_le_of_injective hinj).trans (pair_le mk_real.le
    (pair_le (seq_le mk_real.le) (pair_le (seq_le hcard) (seq_le mk_real.le))))

private theorem subfamily {D A : Set (Set ℕ)}
    (hd : CardinalCharacteristics.IsAlmostDisjointFamily D)
    (ha : A ⊆ D) : CardinalCharacteristics.IsAlmostDisjointFamily A :=
  ⟨fun x hx ↦ hd.1 x (ha hx), fun x hx y hy ↦ hd.2 x (ha hx) y (ha hy)⟩

/-- Restriction of a bounded operator to the evaluation at a single point. -/
private def evalOperator {K L : Type} [TopologicalSpace K] [TopologicalSpace L]
    {T : C(K, ℝ) → C(L, ℝ)} (hT : IsBoundedLinearCK T) (y : L) : BoundedFunctional K where
  toFun f := T f y
  map_add f g := hT.1 f g y
  map_smul c f := hT.2.1 c f y
  bound := by
    obtain ⟨M, hM, hb⟩ := hT.2.2
    exact ⟨M, hM, fun f r hr h ↦ hb f r hr h y⟩

/-- At most `𝔠` distinct infinite subfamilies of one almost disjoint family
can yield function spaces isomorphic to a fixed `C(F(A))`. -/
private theorem copies_le {D A : Set (Set ℕ)} [Nonempty A]
    (hd : CardinalCharacteristics.IsAlmostDisjointFamily D)
    (ha : CardinalCharacteristics.IsAlmostDisjointFamily A) {I : Type} {B : I → Set (Set ℕ)}
    (hs : ∀ i, B i ⊆ D) (hi : ∀ i, (B i).Infinite) (hb : Function.Injective B)
    (he : ∀ i, AreBanachIsomorphicCK (OnePoint (Psi A)) (OnePoint (Psi (B i)))) :
    #I ≤ 𝔠 := by
  classical
  choose T S hT _ _ ht using he
  let eval (i : I) (n : ℕ) := evalOperator (hT i) (natPt (B i) n)
  have mem (i : I) {a : Set ℕ} (had : a ∈ D) :
      a ∈ B i ↔ ∃ f, ∀ n, (eval i n).toFun f = a.indicator (fun _ ↦ (1 : ℝ)) n := by
    constructor
    · intro hai
      obtain ⟨g, hg⟩ := indicator_mem_range_restrictNat (subfamily hd (hs i)) hai
      refine ⟨S i g, fun n ↦ ?_⟩
      change T i (S i g) (natPt (B i) n) = _
      rw [ht i g]
      exact congrFun hg n
    · rintro ⟨f, hf⟩
      by_contra hn
      exact indicator_notMem_range_restrictNat hd (hs i) (hi i) had hn ⟨T i f, funext hf⟩
  have inj : Function.Injective eval := by
    intro i j hij
    apply hb
    ext a
    by_cases had : a ∈ D
    · rw [mem i had, mem j had, hij]
    exact iff_of_false (fun h ↦ had (hs i h)) (fun h ↦ had (hs j h))
  exact (mk_le_of_injective inj).trans (seq_le (dual_le ha))

/-- An almost disjoint family supplies a pair of disjointly indexed collections
of size `κ`. Varying one half gives `2 ^ κ` subfamilies of that size. -/
private theorem families {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {D : Set (Set ℕ)} (hd : κ ≤ #D) :
    ∃ B : Set κ.out → Set (Set ℕ), Function.Injective B ∧
      (∀ i, B i ⊆ D) ∧ ∀ i, #(B i) = κ := by
  have he : #(κ.out ⊕ κ.out) ≤ #D := by
    simpa only [mk_sum, lift_id, mk_out, Cardinal.add_eq_self hκ] using hd
  obtain ⟨e⟩ := he
  let f (t : κ.out ⊕ κ.out) := (e t).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let B (s : Set κ.out) := range (f ∘ Sum.inl) ∪ (f ∘ Sum.inr) '' s
  have test (s : Set κ.out) (x : κ.out) : f (Sum.inr x) ∈ B s ↔ x ∈ s := by
    constructor
    · rintro (⟨y, hy⟩ | ⟨y, hy, h⟩)
      · exact (Sum.inl_ne_inr (hf hy)).elim
      exact Sum.inr.inj (hf h) ▸ hy
    exact fun hx ↦ Or.inr ⟨x, hx, rfl⟩
  have sub (i : Set κ.out) : B i ⊆ range f := by
    rintro _ (⟨x, rfl⟩ | ⟨x, -, rfl⟩)
    · exact ⟨Sum.inl x, rfl⟩
    exact ⟨Sum.inr x, rfl⟩
  refine ⟨B, ?_, fun i ↦ (sub i).trans (range_subset_iff.mpr fun t ↦ (e t).property), ?_⟩
  · intro i j h
    ext x
    rw [← test i x, ← test j x, h]
  intro i
  apply le_antisymm
  · have h : #(range f) ≤ κ := by
      refine mk_range_le.trans ?_
      simp only [mk_sum, lift_id, mk_out, Cardinal.add_eq_self hκ, le_refl]
    exact (mk_le_mk_of_subset (sub i)).trans h
  · have h : κ ≤ #(range (f ∘ Sum.inl)) := by
      simpa only [mk_out, lift_id] using (mk_range_eq_of_injective
        (hf.comp Sum.inl_injective)).ge
    exact h.trans (mk_le_mk_of_subset subset_union_left)

/-- If all families of size `κ` give isomorphic function spaces, then
`2 ^ κ ≤ 𝔠`. This includes the obstruction at the continuum itself. -/
private theorem power_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hc : κ ≤ 𝔠)
    (he : ∀ A B : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A →
      CardinalCharacteristics.IsAlmostDisjointFamily B →
      #A = κ → #B = κ → AreBanachIsomorphicCK (OnePoint (Psi A)) (OnePoint (Psi B))) :
    2 ^ κ ≤ 𝔠 := by
  obtain ⟨D, hD, hcard⟩ := exists_mad_family_card_continuum
  have hd := hD.2.1
  obtain ⟨B, hb, hs, hm⟩ := families hκ (hc.trans_eq hcard.symm)
  have hi (i : Set κ.out) : Infinite (B i) := infinite_iff.mpr (hκ.trans_eq (hm i).symm)
  have h := copies_le hd (subfamily hd (hs ∅)) hs (fun i ↦ infinite_coe_iff.mp (hi i)) hb
    fun i ↦ he _ _ (subfamily hd (hs ∅)) (subfamily hd (hs i)) (hm ∅) (hm i)
  simpa only [mk_set, mk_out] using h

/-- TBE-OP-3418 fails if some power below the continuum exceeds the continuum. -/
public theorem not_isomorphic_of_large_power
    (h : ∃ κ : Cardinal.{0}, κ < 𝔠 ∧ 𝔠 < 2 ^ κ) :
    ¬ KoszmiderMaSmallEqualCardAdIsomorphicCf := by
  obtain ⟨κ, hc, hh⟩ := h
  have hκ : ℵ₀ ≤ κ := le_of_not_ge fun h' ↦
    hh.not_ge ((power_le_power_left two_ne_zero h').trans_eq two_power_aleph0)
  intro he
  apply hh.not_ge
  refine power_le hκ hc.le fun A B ha hb hA hB ↦ ?_
  exact he A B (OnePoint (Psi A)) (OnePoint (Psi B)) ∞ ∞ ha hb
    (hA.trans hB.symm) (hA.trans_lt hc) inferInstance (t2Space_onePoint_psi ha)
    inferInstance (t2Space_onePoint_psi hb) (nonempty_homeomorph_onePoint_psi A)
    (nonempty_homeomorph_onePoint_psi B)

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
