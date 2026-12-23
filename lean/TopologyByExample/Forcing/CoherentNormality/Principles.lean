/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.Topology.Separation.Regular

/-!
# A colouring principle and a separation principle for `ω₁`

The colouring principle is the case of families indexed by `ω₁` of a lemma of Gruenhage and
Koszmider. Let `B a` be sets indexed by `ω₁` such that no uncountable subfamily is centred, and let
`Y a` be countable sets, no one of which is almost covered by finitely many of the other sets `B b`.
Then `ω₁` is a union of countably many pieces such that infinitely many points of `Y a` lie outside
all sets `B b` for the other members `b` of the piece of `a`. The principle only mentions the
relation between `a`, `m` and `b` that the `m`-th point of `Y a` belongs to `B b`.

The separation principle concerns the relation that the `i`-th neighbourhood of the point `a` meets
the `j`-th neighbourhood of the point `b`, for a closed discrete set of points indexed by `ω₁` in a
first countable space. It says that some set `A` of indices is a test: if the points of `A` can be
separated from the other points by some choice `p` of neighbourhoods, then for a club of ordinals
`d` each point beyond `d` has a neighbourhood missing all those chosen for the points before `d`.
If each set of indices can be separated from its complement then all points can be separated
simultaneously. So normal first countable `T₁` spaces are `ℵ₁`-collectionwise Hausdorff.

## References

* G. Gruenhage and P. Koszmider, *The Arkhangel'skiĭ–Tall problem under Martin's Axiom*,
  Fund. Math. 149 (1996), 275–285, Lemma 1.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CoherentNormality

open OrdinalCombinatorics

/-- **The colouring principle.** Let `R` be a relation such that no uncountable set `A` has a common
pair `(a, m)` for each of its finite subsets, and such that for each `a` infinitely many `m` avoid
any given finite set of other indices. Then there is a colouring by natural numbers such that for
each `a` infinitely many `m` avoid all other indices of the colour of `a`. -/
@[expose] def ColouringPrinciple : Prop :=
  ∀ R : OmegaOne → ℕ → OmegaOne → Prop,
    (∀ A : Set OmegaOne, (∀ H : Finset OmegaOne, (∀ b ∈ H, b ∈ A) → ∃ a m, ∀ b ∈ H, R a m b) →
      A.Countable) →
    (∀ a, ∀ H : Finset OmegaOne, a ∉ H → ∀ k : ℕ, ∃ m, k ≤ m ∧ ∀ b ∈ H, ¬ R a m b) →
    ∃ c : OmegaOne → ℕ, ∀ a, ∀ k : ℕ, ∃ m, k ≤ m ∧ ∀ b, b ≠ a → c b = c a → ¬ R a m b

/-- **The separation principle.** For each relation `E a i b j` which is preserved by decreasing `i`
and `j` there is a set `A` with the following property. Whenever `p` is a function such that
`E a (p a) b (p b)` fails for `a` in `A` and `b` not in `A`, and conversely, there is a function `h`
such that for each `d` closed under `h` and each `g ≥ d` some `j` satisfies `¬ E b (p b) g j` for
all `b < d`. -/
@[expose] def SeparationPrinciple : Prop :=
  ∀ E : OmegaOne → ℕ → OmegaOne → ℕ → Prop,
    (∀ a i b j i' j', i' ≤ i → j' ≤ j → E a i b j → E a i' b j') →
    ∃ A : Set OmegaOne, ∀ p : OmegaOne → ℕ,
      (∀ a ∈ A, ∀ b ∉ A, ¬ E a (p a) b (p b) ∧ ¬ E b (p b) a (p a)) →
      ∃ h : OmegaOne → OmegaOne, ∀ d, (∀ b < d, h b < d) → ∀ g, d ≤ g →
        ∃ j, ∀ b < d, ¬ E b (p b) g j

/-- The colouring principle for sets: the lemma of Gruenhage and Koszmider for families indexed by
`ω₁`, with the hypothesis that no uncountable subfamily of the sets `B a` is centred. -/
theorem ColouringPrinciple.of_sets (h : ColouringPrinciple) {X ι : Type*}
    (e : ι → OmegaOne) (he : Function.Injective e) (B Y : ι → Set X)
    (hB : ∀ A : Set ι, (∀ H : Finset ι, (∀ a ∈ H, a ∈ A) → ∃ x, ∀ a ∈ H, x ∈ B a) →
      A.Countable)
    (hYc : ∀ a, (Y a).Countable)
    (hY : ∀ a, ∀ F : Finset ι, a ∉ F → (Y a \ ⋃ b ∈ F, B b).Infinite) :
    ∃ c : ι → ℕ, ∀ a, (Y a \ ⋃ b ∈ {b | b ≠ a ∧ c b = c a}, B b).Infinite := by
  classical
  have hen (a : ι) : ∃ y : ℕ → X, Function.Injective y ∧ range y = Y a := by
    have hi : (Y a).Infinite := by simpa using hY a ∅ (by simp)
    have := hi.to_subtype
    have := (hYc a).to_subtype
    obtain ⟨f⟩ := nonempty_equiv_of_countable (α := ℕ) (β := Y a)
    exact ⟨fun n ↦ f n, Subtype.val_injective.comp f.injective, by
      ext x
      exact ⟨fun ⟨n, h⟩ ↦ h ▸ (f n).property, fun hx ↦ ⟨f.symm ⟨x, hx⟩, by simp⟩⟩⟩
  choose y hyi hyr using hen
  let R (a : OmegaOne) (m : ℕ) (b : OmegaOne) : Prop :=
    ∃ s t, e s = a ∧ e t = b ∧ s ≠ t ∧ y s m ∈ B t
  have key {s t : ι} {m : ℕ} : R (e s) m (e t) ↔ s ≠ t ∧ y s m ∈ B t :=
    ⟨fun ⟨_, _, hs, ht, h⟩ ↦ he hs ▸ he ht ▸ h, fun h ↦ ⟨s, t, rfl, rfl, h⟩⟩
  -- an uncountable set of indices would give a centred family
  have h₁ (A : Set OmegaOne)
      (hA : ∀ H : Finset OmegaOne, (∀ b ∈ H, b ∈ A) → ∃ a m, ∀ b ∈ H, R a m b) :
      A.Countable := by
    have hAe : A ⊆ e '' (e ⁻¹' A) := fun a ha ↦ by
      obtain ⟨_, _, h⟩ := hA {a} fun b hb ↦ Finset.mem_singleton.mp hb ▸ ha
      obtain ⟨-, t, -, rfl, -⟩ := h a (Finset.mem_singleton_self a)
      exact ⟨t, ha, rfl⟩
    refine (Countable.image ?_ e).mono hAe
    rcases (e ⁻¹' A).eq_empty_or_nonempty with h0 | ⟨s₀, -⟩
    · exact h0 ▸ countable_empty
    refine hB _ fun H hH ↦ ?_
    rcases H.eq_empty_or_nonempty with rfl | ⟨t₀, ht₀⟩
    · exact ⟨y s₀ 0, by simp⟩
    obtain ⟨a, m, h⟩ := hA (H.image e) fun b hb ↦ by
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hb
      exact hH t ht
    obtain ⟨s, -, rfl, -⟩ := h (e t₀) (Finset.mem_image_of_mem e ht₀)
    exact ⟨y s m, fun t ht ↦ (key.mp (h _ (Finset.mem_image_of_mem e ht))).2⟩
  have h₂ (a : OmegaOne) (F : Finset OmegaOne) (haF : a ∉ F) (k : ℕ) :
      ∃ m, k ≤ m ∧ ∀ b ∈ F, ¬ R a m b := by
    by_cases ha : ∃ s, e s = a
    · obtain ⟨s, rfl⟩ := ha
      have hs := hY s (F.preimage e he.injOn) (by simpa using haF)
      have : {m | y s m ∉ ⋃ b ∈ F.preimage e he.injOn, B b}.Infinite := by
        refine Set.Infinite.of_image (y s) (hs.mono ?_)
        rintro x ⟨hx, hx'⟩
        obtain ⟨m, rfl⟩ := hyr s ▸ hx
        exact ⟨m, hx', rfl⟩
      obtain ⟨m, hm, hk⟩ := this.exists_gt k
      refine ⟨m, hk.le, fun b hb hR ↦ hm ?_⟩
      obtain ⟨-, t, -, rfl, -⟩ := id hR
      exact mem_iUnion₂.mpr ⟨t, by simpa using hb, (key.mp hR).2⟩
    exact ⟨k, le_rfl, fun b _ ⟨s, _, h, _⟩ ↦ ha ⟨s, h⟩⟩
  obtain ⟨c, hc⟩ := h R h₁ h₂
  refine ⟨c ∘ e, fun a ↦ ?_⟩
  have hinf : {m | ∀ b, b ≠ e a → c b = c (e a) → ¬ R (e a) m b}.Infinite :=
    infinite_of_forall_exists_gt fun k ↦
      let ⟨m, hm, h⟩ := hc (e a) (k + 1)
      ⟨m, h, hm⟩
  refine (hinf.image (hyi a).injOn).mono ?_
  rintro _ ⟨m, hm, rfl⟩
  refine ⟨hyr a ▸ mem_range_self m, fun hx ↦ ?_⟩
  obtain ⟨b, ⟨hne, hcb⟩, hb⟩ := mem_iUnion₂.mp hx
  exact hm (e b) (fun h ↦ hne (he h)) hcb (key.mpr ⟨hne.symm, hb⟩)

end TopologyByExample.CoherentNormality
