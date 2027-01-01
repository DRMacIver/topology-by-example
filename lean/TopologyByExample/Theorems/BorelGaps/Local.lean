/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Thinning.Criterion
public import TopologyByExample.Theorems.BorelGaps.Hard.Reduction

/-!
# A local obstruction to countable separation

Failure of separation persists when a parameter digit and a fresh
point are prescribed suitably. The small ground sets form an ideal.
The countable containment criterion then gives diagonal unions for
the orthogonal without any parametrisation of that family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

namespace Direct

variable {X : Type} {f : (ℕ → ℕ) → Set X} {U : Set (ℕ → ℕ)} {K V : Set X}

/-- On K countably many separators suffice to separate each set coded
in U from any member of the orthogonal, allowing finitely many errors. -/
private def SmallOn (f : (ℕ → ℕ) → Set X) (U : Set (ℕ → ℕ)) (K : Set X) : Prop :=
  ∃ L : Set (Set X), L.Countable ∧ ∀ a ∈ U, ∀ B ∈ orth (range f), ∃ W ∈ L,
    ((f a ∩ K) \ W).Finite ∧ ((B ∩ K) ∩ W).Finite

private theorem SmallOn.mono (h : SmallOn f U K) (hv : V ⊆ K) : SmallOn f U V := by
  obtain ⟨L, hl, hs⟩ := h
  refine ⟨L, hl, fun a ha B hb ↦ ?_⟩
  obtain ⟨W, hw, h₁, h₂⟩ := hs a ha B hb
  exact ⟨W, hw, h₁.subset fun _ hx ↦ ⟨⟨hx.1.1, hv hx.1.2⟩, hx.2⟩,
    h₂.subset fun _ hx ↦ ⟨⟨hx.1.1, hv hx.1.2⟩, hx.2⟩⟩

private theorem SmallOn.union (h : SmallOn f U K) (h' : SmallOn f U V) :
    SmallOn f U (K ∪ V) := by
  obtain ⟨L, hl, hs⟩ := h
  obtain ⟨M, hm, ht⟩ := h'
  let join (r : Set X × Set X) := (K ∩ r.1) ∪ (r.2 \ K)
  refine ⟨join '' (L ×ˢ M), (hl.prod hm).image _, fun a ha B hb ↦ ?_⟩
  obtain ⟨W, hw, h₁, h₂⟩ := hs a ha B hb
  obtain ⟨Z, hz, h₃, h₄⟩ := ht a ha B hb
  refine ⟨join (W, Z), mem_image_of_mem join ⟨hw, hz⟩, (h₁.union h₃).subset ?_,
    (h₂.union h₄).subset ?_⟩
  · rintro x ⟨⟨hx, hv⟩, hn⟩
    by_cases hk : x ∈ K
    · exact .inl ⟨⟨hx, hk⟩, fun h ↦ hn (.inl ⟨hk, h⟩)⟩
    exact .inr ⟨⟨hx, hv.resolve_left hk⟩, fun h ↦ hn (.inr ⟨h, hk⟩)⟩
  rintro x ⟨⟨hx, hv⟩, (⟨hk, h⟩ | ⟨h, hk⟩)⟩
  · exact .inl ⟨⟨hx, hk⟩, h⟩
  exact .inr ⟨⟨hx, hv.resolve_left hk⟩, h⟩

private theorem small_of_finite (f : (ℕ → ℕ) → Set X) (U : Set (ℕ → ℕ)) (h : K.Finite) :
    SmallOn f U K :=
  ⟨{∅}, countable_singleton _, fun _ _ _ _ ↦
    ⟨∅, rfl, (h.inter_of_right _).sdiff, finite_empty.inter_of_right _⟩⟩

private def smallIdeal (f : (ℕ → ℕ) → Set X) (U : Set (ℕ → ℕ)) (K : Set X) :
    Order.Ideal (Set X) where
  carrier := {D | SmallOn f U (K ∩ D)}
  lower' := fun _ _ h hs ↦ hs.mono (inter_subset_inter_right _ h)
  nonempty' := ⟨∅, small_of_finite _ _ (finite_empty.inter_of_right _)⟩
  directed' := by
    intro A ha B hb
    refine ⟨A ∪ B, ?_, subset_union_left, subset_union_right⟩
    change SmallOn f U (K ∩ (A ∪ B))
    rw [inter_union_distrib_left]
    exact ha.union hb

private theorem small_of_cover {E : ℕ → Set X} (he : ∀ n, SmallOn f U (K ∩ E n))
    (hc : ∀ B ∈ orth (range f), ∃ n, B ⊆ E n) : SmallOn f U K := by
  choose L hl hs using he
  let extend (n : ℕ) (W : Set X) := W ∪ (E n)ᶜ
  refine ⟨⋃ n, extend n '' L n, countable_iUnion fun n ↦ (hl n).image _, fun a ha B hb ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc B hb
  obtain ⟨W, hw, h₁, h₂⟩ := hs n a ha B hb
  refine ⟨extend n W, mem_iUnion_of_mem n (mem_image_of_mem _ hw),
    h₁.subset ?_, h₂.subset ?_⟩
  · rintro x ⟨⟨hx, hk⟩, hm⟩
    exact ⟨⟨hx, hk, by_contra fun h ↦ hm (.inr h)⟩, fun h ↦ hm (.inl h)⟩
  rintro x ⟨⟨hx, hk⟩, hm⟩
  exact ⟨⟨hx, hk, hn hx⟩, hm.resolve_right fun h ↦ h (hn hx)⟩

variable [Countable X]

private theorem prescribe (h : ¬ SmallOn f U K) {L : Set X} (hl : L.Finite) (n : ℕ) :
    ∃ d ∈ K, d ∉ L ∧ ∃ k, ¬ SmallOn f {a ∈ U | a n = k ∧ d ∈ f a} K := by
  by_contra! hb
  choose C hc hs using fun (d : (K \ L : Set X)) k ↦ hb d.val d.property.1 d.property.2 k
  refine h ⟨insert ∅ (⋃ d, ⋃ k, C d k), (countable_iUnion fun d ↦
    countable_iUnion (hc d)).insert _, fun a ha B hB ↦ ?_⟩
  by_cases hm : f a ∩ K ⊆ L
  · exact ⟨∅, mem_insert _ _, (hl.subset hm).sdiff, finite_empty.inter_of_right _⟩
  obtain ⟨d, ⟨hd, hk⟩, hn⟩ := not_subset.mp hm
  obtain ⟨W, hw, ht⟩ := hs ⟨d, hk, hn⟩ (a n) a ⟨ha, rfl, hd⟩ B hB
  exact ⟨W, mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨_, _, hw⟩), ht⟩

private theorem diagonal (hf : ∀ x, IsClopen {a | x ∈ f a}) (hi : Bipolar (range f))
    (h : ¬ SmallOn f U K) :
    ∃ μ : Ultrafilter X, (∀ V ∈ μ, ¬ SmallOn f U (K ∩ V)) ∧ DiagonalAt (orth (range f)) μ := by
  by_contra! hn
  obtain ⟨E, -, he, hc⟩ := (hi.cover_iff ⟨f, rfl, hf⟩ (smallIdeal f U K)
    (fun x ↦ small_of_finite _ _ ((finite_singleton x).inter_of_right _))).mpr hn
  exact h (small_of_cover he hc)

/-- Without countable separation every coanalytic set on Baire space
reduces continuously to the orthogonal, using only a parametrisation
of the original bipolar family. -/
public theorem hard_of_not_separated (hf : ∀ x, IsClopen {a | x ∈ f a})
    (hi : Bipolar (range f)) (hn : ¬ CountablySeparated (range f) (orth (range f))) :
    ∀ A : Set (ℕ → ℕ), MeasureTheory.AnalyticSet Aᶜ →
      Control.Reduces A (incidence (orth (range f))) := by
  apply hard_of_refinement (fun x ↦ (hf x).isClosed) (fun U K ↦ ¬ SmallOn f U K)
  · refine ⟨univ, univ, ?_⟩
    rintro ⟨L, hl, hs⟩
    apply hn
    refine ⟨L, hl, ?_⟩
    rintro _ ⟨a, rfl⟩ B hb
    simpa only [inter_univ] using hs a (mem_univ _) B hb
  · intro U K h
    by_contra he
    exact h ⟨∅, countable_empty, fun a ha ↦ (he ⟨a, ha⟩).elim⟩
  intro U K h L hl n
  obtain ⟨d, hd, hn, k, h'⟩ := prescribe h hl n
  obtain ⟨μ, hμ, D, hD, -, hu⟩ := diagonal hf hi h'
  refine ⟨d, hd, hn, k, fun m ↦ K ∩ D m, fun m ↦
    ⟨inter_subset_left, hμ _ (hD m)⟩, ?_⟩
  intro B hb hs A ha
  refine ((hu B hb (fun m _ hm ↦ (hs m hm).2) A ha).insert d).subset ?_
  rintro x ⟨(hx | hx), hy⟩
  · exact Or.inl hx
  exact Or.inr ⟨hx, hy⟩

end Direct

end TopologyByExample.Alpha.Transversal.Separation
