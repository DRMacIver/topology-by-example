/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedLocalization.RemainderSlaloms
public import TopologyByExample.Theorems.FilteredReals.PartialAutomorphism
import TopologyByExample.Theorems.TinyBundle022

/-!
# Filtrations of the sets of natural numbers and autohomeomorphisms of `ℕ*`

Suppose that the sets of natural numbers form the union of an increasing sequence of length `ω₂` of
families of at most `ℵ₁` sets, and that for each level and each set `x` countably many subsets of
`x` in earlier families contain all other subsets of `x` in earlier families. The sets of natural
numbers in the intermediate models of an extension by `ℵ₂` Cohen reals form such a sequence. If
moreover the real line is not the union of `ℵ₁` meagre sets, then some autohomeomorphism of
`ℕ* = βℕ \ ℕ` is not induced by any self-map of `ℕ`.

We extend partial automorphisms by recursion of length `ω₂`. At each stage the members of the pairs
are the sets of the families before some level, and so a partial automorphism has countable traces.
We pass from one stage to the next one by a recursion of length `ω₁`, in which each partial
automorphism arises from the previous stage by countably many steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Filter TopologyByExample.CardinalCharacteristics

namespace TopologyByExample

/-- The sets of natural numbers have a filtration of length `ω₂` with countable traces: they form
the union of an increasing sequence `A α`, `α < ω₂`, of families of at most `ℵ₁` sets, and for each
`α` and each set `x` there are countably many subsets of `x` in the families before `α` such that
each subset of `x` in a family before `α` is contained in one of them. -/
@[expose] def SetTheory.TracedFiltration : Prop :=
  ∃ A : (Ordinal.omega (2 : Ordinal.{0})).ToType → Set (Set ℕ),
    (∀ α, #(A α) ≤ ℵ₁) ∧ (∀ β, ∀ α < β, A α ⊆ A β) ∧ (∀ x, ∃ α, x ∈ A α) ∧
    ∀ α x, ∃ C : Set (Set ℕ), C.Countable ∧ (∀ c ∈ C, c ⊆ x ∧ ∃ β < α, c ∈ A β) ∧
      ∀ β < α, ∀ a ∈ A β, a ⊆ x → ∃ c ∈ C, a ⊆ c

namespace FilteredReals

/-! ### Recursion -/

/-- Recursion along a well-order in which each value satisfies a condition on the earlier ones. -/
private theorem exists_rec {ι E : Type*} [LinearOrder ι] [WellFoundedLT ι] [Nonempty E]
    {R : ι → (ι → E) → E → Prop}
    (hR : ∀ α f g y, (∀ β < α, f β = g β) → R α f y → R α g y)
    (h : ∀ α f, (∀ β < α, R β f (f β)) → ∃ y, R α f y) : ∃ f : ι → E, ∀ α, R α f (f α) := by
  classical
  let e : E := Classical.arbitrary E
  let F (α : ι) (r : ∀ β < α, E) : E :=
    Classical.epsilon (R α fun β ↦ if hβ : β < α then r β hβ else e)
  let f : ι → E := wellFounded_lt.fix F
  have hf (α) : f α = F α fun β _ ↦ f β := WellFounded.fix_eq _ _ _
  refine ⟨f, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have h1 (β) (hβ : β < α) : (if _ : β < α then f β else e) = f β := dite_eq_left hβ
    rw [hf]
    refine hR α _ _ _ h1 (Classical.epsilon_spec (h α _ fun β hβ ↦ ?_))
    rw [h1 β hβ]
    exact hR β _ _ _ (fun γ hγ ↦ (h1 γ (hγ.trans hβ)).symm) (ih β hβ)

/-- The countable ordinals. -/
abbrev I : Type := (Ordinal.omega (1 : Ordinal.{0})).ToType

/-- The ordinals below `ω₂`. -/
abbrev L : Type := (Ordinal.omega (2 : Ordinal.{0})).ToType

private theorem countable_Iio (i : I) : (Iio i).Countable := by
  have h := mk_Iio_lt i (by simp)
  rw [mk_toType, Ordinal.card_omega, ← succ_aleph0, Order.lt_succ_iff] at h
  exact le_aleph0_iff_set_countable.mp h

private theorem mk_level : #L = Order.succ ℵ₁ := by
  rw [mk_toType, Ordinal.card_omega, succ_aleph, one_add_one_eq_two]

private theorem mk_Iio_le (α : L) : #(Iio α) ≤ ℵ₁ :=
  Order.lt_succ_iff.mp (mk_level ▸ mk_Iio_lt α (by simp))

private theorem mk_biUnion_le {ι E : Type} {s : Set ι} (hs : #s ≤ ℵ₁) {f : ι → Set E}
    (hf : ∀ i ∈ s, #(f i) ≤ ℵ₁) : #(⋃ i ∈ s, f i) ≤ ℵ₁ := by
  rw [← sUnion_image]
  exact mk_sUnion_le (mk_image_le.trans hs) (forall_mem_image.mpr hf)

/-- At most `ℵ₁` ordinals below `ω₂` have a common strict upper bound below `ω₂`. -/
private theorem exists_bound {S : Set L} (hS : #S ≤ ℵ₁) : ∃ γ, ∀ β ∈ S, β < γ := by
  by_contra! h
  have h1 : (⋃ β ∈ S, Iic β) = Set.univ := eq_univ_of_forall fun γ ↦ by
    obtain ⟨β, hβ, h2⟩ := h γ
    exact mem_biUnion hβ h2
  have h2 : #(⋃ β ∈ S, Iic β) ≤ ℵ₁ := mk_biUnion_le hS fun β _ ↦ by
    rw [← insert_Iio]
    exact (mk_insert_le).trans (add_le_of_le aleph0_lt_aleph_one.le (mk_Iio_le β)
      (one_lt_aleph0.trans aleph0_lt_aleph_one).le)
  rw [h1, mk_univ, mk_level] at h2
  exact (Order.lt_succ ℵ₁).not_ge h2

/-! ### Extensions to a level -/

section Levels

variable {A : L → Set (Set ℕ)}

/-- The sets in the families before `γ`. -/
private def Below (A : L → Set (Set ℕ)) (γ : L) : Set (Set ℕ) := {x | ∃ β < γ, x ∈ A β}

/-- The first members of the pairs in `F` and the second ones are exactly the sets in the families
before `γ`. -/
private def Full (A : L → Set (Set ℕ)) (F : Set (Set ℕ × Set ℕ)) (γ : L) : Prop :=
  (∀ p ∈ F, p.1 ∈ Below A γ ∧ p.2 ∈ Below A γ) ∧
    ∀ x ∈ Below A γ, (∃ z, (x, z) ∈ F) ∧ ∃ z, (z, x) ∈ F

/-- For each level `α` and each set `x` the subsets of `x` in the families before `α` are contained
in countably many of them. -/
private def Traced (A : L → Set (Set ℕ)) : Prop :=
  ∀ α x, ∃ C : Set (Set ℕ), C.Countable ∧ (∀ c ∈ C, c ⊆ x ∧ ∃ β < α, c ∈ A β) ∧
    ∀ β < α, ∀ a ∈ A β, a ⊆ x → ∃ c ∈ C, a ⊆ c

private theorem hasTraces_of_traced (hA : Traced A) {E : Type*} {S : Set E} {f : E → Set ℕ} {γ : L}
    (hS : ∀ a ∈ S, f a ∈ Below A γ) (hS' : ∀ x ∈ Below A γ, ∃ a ∈ S, f a = x) :
    HasTraces S f := fun x ↦ by
  choose g hg hg' using fun x : Below A γ ↦ hS' x x.property
  choose C h1 h2 h3 using fun t : Finset ℕ ↦ hA γ (x ∪ t)
  refine ⟨g '' (Subtype.val ⁻¹' ⋃ t, C t), ?_,
    ((countable_iUnion h1).preimage Subtype.val_injective).image _, ?_, fun a ha hx ↦ ?_⟩
  · rintro _ ⟨c, -, rfl⟩
    exact hg c
  · rintro _ ⟨c, hc, rfl⟩
    obtain ⟨t, hc⟩ := mem_iUnion.mp hc
    rw [hg' c]
    exact t.finite_toSet.subset fun n hn ↦ ((h2 t c hc).1 hn.1).resolve_left hn.2
  · obtain ⟨β, hβ, ha'⟩ := hS a ha
    obtain ⟨c, hc, h4⟩ := h3 hx.toFinset β hβ _ ha' (by simp)
    refine ⟨_, ⟨⟨c, (h2 _ c hc).2⟩, mem_iUnion.mpr ⟨_, hc⟩, rfl⟩, ?_⟩
    rw [hg', sdiff_eq_empty.mpr h4]
    exact finite_empty

private theorem Full.isSmall (hA : Traced A) {F : Set (Set ℕ × Set ℕ)} {γ : L} (h : Full A F γ)
    (hF : IsPartial F) (hc : #F ≤ ℵ₁) : IsSmall F where
  toIsPartial := hF
  fst := hasTraces_of_traced hA (fun p hp ↦ (h.1 p hp).1) fun x hx ↦
    have ⟨_, hz⟩ := (h.2 x hx).1
    ⟨_, hz, rfl⟩
  snd := hasTraces_of_traced hA (fun p hp ↦ (h.1 p hp).2) fun x hx ↦
    have ⟨_, hz⟩ := (h.2 x hx).2
    ⟨_, hz, rfl⟩
  card := hc

private theorem below_mono {γ δ : L} (h : γ ≤ δ) : Below A γ ⊆ Below A δ :=
  fun _ ⟨β, hβ, hx⟩ ↦ ⟨β, hβ.trans_le h, hx⟩

/-- A union of at most `ℵ₁` full partial automorphisms is full. -/
private theorem full_sUnion (A : L → Set (Set ℕ)) {ι : Type} {s : Set ι} (hs : #s ≤ ℵ₁)
    {f : ι → Set (Set ℕ × Set ℕ)}
    {γ : ι → L} (hf : ∀ i ∈ s, ∀ p ∈ f i, p.1 ∈ Below A (γ i) ∧ p.2 ∈ Below A (γ i))
    (hf' : ∀ i ∈ s, ∀ x ∈ Below A (γ i), ∃ j ∈ s, (∃ z, (x, z) ∈ f j) ∧ ∃ z, (z, x) ∈ f j) :
    ∃ μ, (∀ i ∈ s, γ i ≤ μ) ∧ Full A (⋃₀ (f '' s)) μ := by
  obtain ⟨δ, hδ⟩ := exists_bound (S := γ '' s) (mk_image_le.trans hs)
  have h1 : IsLowerSet {β | ∃ i ∈ s, β < γ i} := fun β β' h ⟨i, hi, h1⟩ ↦ ⟨i, hi, h.trans_lt h1⟩
  obtain h1 | ⟨μ, hμ⟩ := h1.eq_univ_or_Iio
  · obtain ⟨i, hi, h2⟩ := (h1 ▸ mem_univ δ : δ ∈ {β | ∃ i ∈ s, β < γ i})
    exact absurd h2 (hδ _ (mem_image_of_mem γ hi)).not_gt
  have hμ' (β : L) : β < μ ↔ ∃ i ∈ s, β < γ i := (Set.ext_iff.mp hμ β).symm
  have h2 (i) (hi : i ∈ s) : γ i ≤ μ :=
    not_lt.mp fun h ↦ lt_irrefl μ ((hμ' μ).mpr ⟨i, hi, h⟩)
  refine ⟨μ, h2, ?_, ?_⟩
  · rintro p ⟨_, ⟨i, hi, rfl⟩, hp⟩
    exact ⟨below_mono (h2 i hi) (hf i hi p hp).1, below_mono (h2 i hi) (hf i hi p hp).2⟩
  · rintro x ⟨β, hβ, hx⟩
    obtain ⟨i, hi, h3⟩ := (hμ' β).mp hβ
    obtain ⟨j, hj, ⟨z, hz⟩, z', hz'⟩ := hf' i hi x ⟨β, h3, hx⟩
    exact ⟨⟨z, _, mem_image_of_mem f hj, hz⟩, z', _, mem_image_of_mem f hj, hz'⟩

private theorem isChain_image {ι : Type*} [LinearOrder ι] {s : Set ι}
    {f : ι → Set (Set ℕ × Set ℕ)} (h : ∀ j ∈ s, ∀ i < j, f i ⊆ f j) :
    IsChain (· ⊆ ·) (f '' s) := by
  rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hij
  rcases lt_trichotomy i j with h1 | rfl | h1
  · exact .inl (h j hj i h1)
  · exact (hij rfl).elim
  · exact .inr (h i hi j h1)

/-- A small partial automorphism has an extension whose members are exactly the sets in the families
before some level, which can be chosen large. -/
private theorem exists_full (hcov : ℵ₁ < meagreCoveringNumber) (hc : ∀ α, #(A α) ≤ ℵ₁)
    (hA : ∀ x, ∃ α, x ∈ A α) {F : Set (Set ℕ × Set ℕ)} (hF : IsSmall F) (γ₀ : L) :
    ∃ F', F ⊆ F' ∧ IsPartial F' ∧ #F' ≤ ℵ₁ ∧ ∃ μ, γ₀ < μ ∧ Full A F' μ := by
  classical
  choose lev hlev using hA
  -- Each small family of pairs is bounded by a level.
  have hbd (S : Set (Set ℕ × Set ℕ)) : ∃ γ, γ₀ < γ ∧
      (#S ≤ ℵ₁ → ∀ p ∈ S, p.1 ∈ Below A γ ∧ p.2 ∈ Below A γ) := by
    by_cases hS : #S ≤ ℵ₁
    · obtain ⟨γ, hγ⟩ := exists_bound
        (S := insert γ₀ ((fun p ↦ lev p.1) '' S ∪ (fun p ↦ lev p.2) '' S)) (by
          have h1 : ℵ₀ ≤ ℵ₁ := aleph0_lt_aleph_one.le
          exact mk_insert_le.trans (add_le_of_le h1 ((mk_union_le _ _).trans
            (add_le_of_le h1 (mk_image_le.trans hS) (mk_image_le.trans hS)))
              (one_lt_aleph0.le.trans h1)))
      exact ⟨γ, hγ _ (mem_insert _ _), fun _ p hp ↦
        ⟨⟨_, hγ _ (.inr (.inl (mem_image_of_mem _ hp))), hlev _⟩,
          ⟨_, hγ _ (.inr (.inr (mem_image_of_mem _ hp))), hlev _⟩⟩⟩
    · obtain ⟨γ, hγ⟩ := exists_bound (S := {γ₀}) (by simpa using
        (one_lt_aleph0.trans aleph0_lt_aleph_one).le)
      exact ⟨γ, hγ _ rfl, fun h ↦ (hS h).elim⟩
  choose bd hbd hbd' using hbd
  -- The sets below a level are listed by the countable ordinals.
  have hI : #I = ℵ₁ := by rw [mk_toType, Ordinal.card_omega]
  have hlist (γ : L) : ∃ s : I → Set ℕ, Below A γ ⊆ range s := by
    have h1 : #(Below A γ) ≤ #I := by
      have h2 : Below A γ = ⋃ β ∈ Iio γ, A β := by
        ext x
        simp only [Below, mem_ofPred_eq, mem_iUnion, mem_Iio, exists_prop]
      rw [h2, hI]
      exact mk_biUnion_le (mk_Iio_le γ) fun β _ ↦ hc β
    obtain ⟨g⟩ := Cardinal.le_def _ _ |>.mp h1
    refine ⟨fun i ↦ if h : ∃ x : Below A γ, g x = i then h.choose else ∅,
      fun x hx ↦ ⟨g ⟨x, hx⟩, ?_⟩⟩
    have h2 : ∃ y : Below A γ, g y = g ⟨x, hx⟩ := ⟨_, rfl⟩
    have h3 := g.injective h2.choose_spec
    dsimp only
    rw [dite_eq_left h2, h3]
  choose s hs using hlist
  -- Each pair of countable ordinals is listed after each countable ordinal.
  obtain ⟨e, he⟩ : ∃ e : I → I × I, ∀ p i, ∃ j, i < j ∧ e j = p := by
    have h1 : #I = #((I × I) × I) := by
      rw [mk_prod, mk_prod, lift_id, lift_id, hI, aleph_mul_aleph, max_self, aleph_mul_aleph,
        max_self]
    obtain ⟨g⟩ := Cardinal.eq.mp h1
    refine ⟨fun i ↦ (g i).1, fun p i ↦ ?_⟩
    by_contra! h
    have h2 : (range fun k ↦ g.symm (p, k)) ⊆ Iic i := by
      rintro _ ⟨k, rfl⟩
      exact not_lt.mp fun hk ↦ h _ hk (by simp)
    have h3 : (Iic i).Countable := by
      rw [← insert_Iio]
      exact (countable_Iio i).insert i
    have h4 : Function.Injective fun k ↦ g.symm (p, k) := fun a b hab ↦ by simpa using hab
    have h5 := mk_range_eq _ h4
    exact aleph0_lt_aleph_one.not_ge (hI ▸ h5 ▸ le_aleph0_iff_set_countable.mpr (h3.mono h2))
  -- The recursion.
  let R (i : I) (f : I → Set (Set ℕ × Set ℕ)) (y : Set (Set ℕ × Set ℕ)) : Prop :=
    F ⊆ y ∧ IsSmall y ∧ (∀ j < i, f j ⊆ y) ∧ ((e i).1 < i →
      (∃ z, (s (bd (f (e i).1)) (e i).2, z) ∈ y) ∧ ∃ z, (z, s (bd (f (e i).1)) (e i).2) ∈ y)
  obtain ⟨f, hf⟩ : ∃ f : I → Set (Set ℕ × Set ℕ), ∀ i, R i f (f i) := by
    refine exists_rec (fun i f g y hfg ⟨h1, h2, h3, h4⟩ ↦ ⟨h1, h2, fun j hj ↦ hfg j hj ▸ h3 j hj,
      fun hi ↦ hfg _ hi ▸ h4 hi⟩) fun i f hf ↦ ?_
    let G := insert F (f '' Iio i)
    have h1 : IsChain (· ⊆ ·) G := by
      refine (isChain_image fun j hj k hk ↦ (hf j hj).2.2.1 k hk).insert ?_
      rintro _ ⟨j, hj, rfl⟩ -
      exact .inl (hf j hj).1
    have h2 : IsSmall (⋃₀ G) := .sUnion h1 ⟨F, mem_insert _ _⟩
      (((countable_Iio i).image f).insert F)
      (forall_mem_insert.mpr ⟨hF, forall_mem_image.mpr fun j hj ↦ (hf j hj).2.1⟩)
    obtain ⟨y, h3, h4, h5⟩ := h2.exists_adjoin_both hcov (s (bd (f (e i).1)) (e i).2)
    exact ⟨y, (subset_sUnion_of_mem (mem_insert _ _)).trans h3, h4, fun j hj ↦
      (subset_sUnion_of_mem (mem_insert_of_mem _ (mem_image_of_mem f hj))).trans h3, fun _ ↦ h5⟩
  have hu : #(Set.univ : Set I) ≤ ℵ₁ := by rw [mk_univ, hI]
  have i₀ : I := Classical.choice (mk_ne_zero_iff.mp (hI ▸ (aleph_pos 1).ne'))
  obtain ⟨μ, h1, h2⟩ := full_sUnion A hu (f := f) (γ := fun i ↦ bd (f i))
    (fun i _ ↦ hbd' _ (hf i).2.1.card) fun i _ x hx ↦ by
      obtain ⟨k, rfl⟩ := hs _ hx
      obtain ⟨j, hj, h3⟩ := he (i, k) i
      have := (hf j).2.2.2 (by rwa [h3])
      rw [h3] at this
      exact ⟨j, mem_univ _, this⟩
  refine ⟨_, (hf i₀).1.trans (subset_sUnion_of_mem (mem_image_of_mem f (mem_univ i₀))),
    .sUnion (isChain_image fun j _ k hk ↦ (hf j).2.2.1 k hk) ⟨_, mem_image_of_mem f (mem_univ i₀)⟩
      (forall_mem_image.mpr fun j _ ↦ (hf j).2.1.toIsPartial),
    mk_sUnion_le (mk_image_le.trans hu) (forall_mem_image.mpr fun j _ ↦ (hf j).2.1.card), μ,
    (hbd _).trans_le (h1 i₀ (mem_univ _)), h2⟩

end Levels

/-! ### The automorphism -/

private theorem isSmall_finite : IsSmall {p : Set ℕ × Set ℕ | p.1.Finite ∧ p.2.Finite ∨
    p.1ᶜ.Finite ∧ p.2ᶜ.Finite} := by
  have hc : {p : Set ℕ × Set ℕ | p.1.Finite ∧ p.2.Finite ∨
      p.1ᶜ.Finite ∧ p.2ᶜ.Finite}.Countable := by
    have h1 : {x : Set ℕ | x.Finite}.Countable := by
      simpa using countable_ofPred_finite_subset (countable_univ (α := ℕ))
    have h2 : {x : Set ℕ | xᶜ.Finite}.Countable := h1.preimage compl_injective
    exact ((h1.prod h1).union (h2.prod h2)).mono fun p hp ↦ hp
  have ht {f : Set ℕ × Set ℕ → Set ℕ} : HasTraces {p : Set ℕ × Set ℕ | p.1.Finite ∧ p.2.Finite ∨
      p.1ᶜ.Finite ∧ p.2ᶜ.Finite} f := fun x ↦
    ⟨_, sep_subset _ fun c ↦ (f c \ x).Finite, hc.mono (sep_subset _ _), fun c hc ↦ hc.2,
      fun a ha hx ↦ ⟨a, ⟨ha, hx⟩, by simp⟩⟩
  have hinf {x : Set ℕ} (h : xᶜ.Finite) : ¬x.Finite := h.infinite_compl.mono (compl_compl x).le
  refine ⟨⟨fun x z hx hz ↦ .inl ⟨hx, hz⟩, fun p hp ↦ ?_, fun p hp q hq ↦ ?_, fun p hp ↦ ?_⟩, ht, ht,
    (le_aleph0_iff_set_countable.mpr hc).trans aleph0_lt_aleph_one.le⟩
  · exact hp.symm.imp id fun h ↦ by simpa using h
  · rcases hp with hp | hp
    · rcases hq with hq | hq
      · exact .inl ⟨hp.1.union hq.1, hp.2.union hq.2⟩
      · exact .inr ⟨hq.1.subset (compl_subset_compl.mpr subset_union_right),
          hq.2.subset (compl_subset_compl.mpr subset_union_right)⟩
    · exact .inr ⟨hp.1.subset (compl_subset_compl.mpr subset_union_left),
        hp.2.subset (compl_subset_compl.mpr subset_union_left)⟩
  · rcases hp with hp | hp
    · exact iff_of_true hp.1 hp.2
    · exact iff_of_false (hinf hp.1) (hinf hp.2)

/-- There is a partial automorphism which is defined everywhere and which no self-map of `ℕ`
induces. -/
private theorem exists_total (h : SetTheory.TracedFiltration) (hcov : ℵ₁ < meagreCoveringNumber) :
    ∃ H : Set (Set ℕ × Set ℕ), IsPartial H ∧ (∀ x, (∃ z, (x, z) ∈ H) ∧ ∃ z, (z, x) ∈ H) ∧
      ∀ g : ℕ → ℕ, ∃ p ∈ H, (symmDiff p.2 (g ⁻¹' p.1)).Infinite := by
  classical
  obtain ⟨A, hc, -, hA, ht⟩ := h
  have hc' : ℵ₁ < #(Set ℕ) := by
    rw [mk_set, mk_nat, two_power_aleph0]
    exact hcov.trans_le meagreCoveringNumber_le_continuum
  -- The self-maps of `ℕ` are listed by the levels.
  obtain ⟨g, hg⟩ : ∃ g : L → ℕ → ℕ, Function.Surjective g := by
    have h1 : #(ℕ → ℕ) ≤ #L := by
      have h2 : (⋃ α, A α) = Set.univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hA x)
      have h3 : #(ℕ → ℕ) = #(Set ℕ) := by simp
      rw [h3, ← mk_univ, ← h2]
      refine (mk_iUnion_le A).trans (mul_le_of_le ?_ le_rfl (ciSup_le' fun α ↦ ?_))
      · rw [mk_level]
        exact aleph0_lt_aleph_one.le.trans (Order.le_succ _)
      · rw [mk_level]
        exact (hc α).trans (Order.le_succ _)
    obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.mp h1
    exact ⟨Function.invFun φ, Function.invFun_surjective φ.injective⟩
  let R (α : L) (f : L → Set (Set ℕ × Set ℕ)) (y : Set (Set ℕ × Set ℕ)) : Prop :=
    IsPartial y ∧ #y ≤ ℵ₁ ∧ (∃ μ, α < μ ∧ Full A y μ) ∧ (∀ β < α, f β ⊆ y) ∧
      ∃ p ∈ y, (symmDiff p.2 (g α ⁻¹' p.1)).Infinite
  obtain ⟨f, hf⟩ : ∃ f : L → Set (Set ℕ × Set ℕ), ∀ α, R α f (f α) := by
    refine exists_rec (fun α f g y hfg ⟨h1, h2, h3, h4, h5⟩ ↦
      ⟨h1, h2, h3, fun β hβ ↦ hfg β hβ ▸ h4 β hβ, h5⟩) fun α f hf ↦ ?_
    obtain ⟨F, hF, hF'⟩ : ∃ F, IsSmall F ∧ ∀ β < α, f β ⊆ F := by
      by_cases hα : (Iio α).Nonempty
      · choose! γ h1 h2 using fun β hβ ↦ (hf β hβ).2.2.1
        obtain ⟨μ, -, h3⟩ := full_sUnion A (mk_Iio_le α) (f := f) (γ := γ)
          (fun β hβ ↦ (h2 β hβ).1) fun β hβ x hx ↦ ⟨β, hβ, (h2 β hβ).2 x hx⟩
        exact ⟨_, h3.isSmall ht (.sUnion (isChain_image fun β hβ δ hδ ↦ (hf β hβ).2.2.2.1 δ hδ)
          (hα.image f) (forall_mem_image.mpr fun β hβ ↦ (hf β hβ).1))
            (mk_sUnion_le (mk_image_le.trans (mk_Iio_le α))
              (forall_mem_image.mpr fun β hβ ↦ (hf β hβ).2.1)),
          fun β hβ ↦ subset_sUnion_of_mem (mem_image_of_mem f hβ)⟩
      · exact ⟨_, isSmall_finite, fun β hβ ↦ (hα ⟨β, hβ⟩).elim⟩
    obtain ⟨x, hx⟩ : ∃ x, ∀ z, (x, z) ∉ F := by
      by_contra! h1
      have h2 : Prod.fst '' F = Set.univ := eq_univ_of_forall fun x ↦
        have ⟨z, hz⟩ := h1 x
        ⟨_, hz, rfl⟩
      have h3 := (mk_image_le (f := Prod.fst) (s := F)).trans hF.card
      rw [h2, mk_univ] at h3
      exact hc'.not_ge h3
    obtain ⟨z, F₁, h1, h2, h3, h4⟩ := hF.exists_adjoin hcov x (g α ⁻¹' x)
    obtain ⟨F₂, h5, h6, h7, h8⟩ := exists_full hcov hc hA h2 α
    exact ⟨F₂, h6, h7, h8, fun β hβ ↦ (hF' β hβ).trans (h1.trans h5), _, h5 h3, h4 hx⟩
  obtain ⟨α₀, -⟩ := hA ∅
  refine ⟨⋃₀ (f '' Set.univ), .sUnion (isChain_image fun β _ δ hδ ↦ (hf β).2.2.2.1 δ hδ)
    ⟨_, mem_image_of_mem f (mem_univ α₀)⟩ (forall_mem_image.mpr fun β _ ↦ (hf β).1), fun x ↦ ?_,
    fun k ↦ ?_⟩
  · obtain ⟨α, hx⟩ := hA x
    obtain ⟨μ, h1, h2⟩ := (hf α).2.2.1
    obtain ⟨⟨z, hz⟩, z', hz'⟩ := h2.2 x ⟨α, h1, hx⟩
    exact ⟨⟨z, _, mem_image_of_mem f (mem_univ α), hz⟩, z', _, mem_image_of_mem f (mem_univ α), hz'⟩
  · obtain ⟨α, rfl⟩ := hg k
    obtain ⟨p, hp, h1⟩ := (hf α).2.2.2.2
    exact ⟨p, ⟨_, mem_image_of_mem f (mem_univ α), hp⟩, h1⟩

open StoneCechRemainder

private theorem mem_iff {H : Set (Set ℕ × Set ℕ)} (hH : IsPartial H) {x z z' : Set ℕ}
    (h : (x, z) ∈ H) (h' : (x, z') ∈ H) (u : StoneCechRemainder) :
    z ∈ u.val ↔ z' ∈ u.val := by
  have h1 : (z \ z').Finite := (hH.finite_sdiff h h').mp (by simp)
  have h2 : (z' \ z).Finite := (hH.finite_sdiff h' h).mp (by simp)
  refine Filter.congr_sets (f := (u.val : Filter ℕ)) ?_
  filter_upwards [le_cofinite u h1.compl_mem_cofinite, le_cofinite u h2.compl_mem_cofinite]
    with n h3 h4
  simp only [mem_compl_iff, Set.mem_sdiff] at h3 h4
  tauto

/-- A partial automorphism which is defined everywhere gives a map of `ℕ*` to itself. -/
private theorem exists_map {H : Set (Set ℕ × Set ℕ)} (hH : IsPartial H)
    (ht : ∀ x, ∃ z, (x, z) ∈ H) : ∃ F : StoneCechRemainder → StoneCechRemainder, Continuous F ∧
      ∀ p ∈ H, ∀ u, p.1 ∈ (F u).val ↔ p.2 ∈ u.val := by
  choose φ hφ using ht
  have hm {x z} (h : (x, z) ∈ H) (u : StoneCechRemainder) : φ x ∈ u.val ↔ z ∈ u.val :=
    mem_iff hH (hφ x) h u
  have hmono {x y : Set ℕ} (h : x ⊆ y) (u : StoneCechRemainder) (hx : φ x ∈ u.val) :
      φ y ∈ u.val := by
    have h1 : (φ x \ φ y).Finite := (hH.finite_sdiff (hφ x) (hφ y)).mp (by
      rw [sdiff_eq_empty.mpr h]
      exact finite_empty)
    filter_upwards [hx, le_cofinite u h1.compl_mem_cofinite] with n h2 h3
    exact not_not.mp fun h4 ↦ h3 ⟨h2, h4⟩
  let F₀ (u : StoneCechRemainder) : Filter ℕ :=
    { sets := {x | φ x ∈ u.val}
      univ_sets := (hm hH.univ_mem u).mpr univ_mem
      sets_of_superset := fun hx h ↦ hmono h u hx
      inter_sets := fun hx hy ↦ (hm (hH.inter (hφ _) (hφ _)) u).mpr (inter_mem hx hy) }
  let F₁ (u : StoneCechRemainder) : Ultrafilter ℕ := .ofComplNotMemIff (F₀ u) fun x ↦ by
    change φ xᶜ ∉ u.val ↔ φ x ∈ u.val
    rw [hm (hH.compl _ (hφ x)) u, Ultrafilter.compl_notMem_iff]
  have hF₁ (u x) : x ∈ F₁ u ↔ φ x ∈ u.val := Iff.rfl
  refine ⟨fun u ↦ ⟨F₁ u,
    (StoneCechRemainder.not_mem_range_pure_iff_le_cofinite _).mpr fun x hx ↦ ?_⟩, ?_,
    fun p hp u ↦ hm hp u⟩
  · have h1 := hφ x
    refine (hF₁ u x).mpr (le_cofinite u (mem_cofinite.mpr ?_))
    exact (hH.finite _ (hH.compl _ h1)).mp (mem_cofinite.mp hx)
  · refine Continuous.subtype_mk (f := F₁) ?_ _
    refine ultrafilterBasis_is_basis.continuous_iff.mpr ?_
    rintro _ ⟨x, rfl⟩
    exact (ultrafilter_isOpen_basic (φ x)).preimage continuous_subtypeVal

private theorem exists_homeomorph_of_total {H : Set (Set ℕ × Set ℕ)} (hH : IsPartial H)
    (ht : ∀ x, (∃ z, (x, z) ∈ H) ∧ ∃ z, (z, x) ∈ H) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ p ∈ H, ∀ u, p.1 ∈ (h u).val ↔ p.2 ∈ u.val := by
  obtain ⟨F, hF, h1⟩ := exists_map hH fun x ↦ (ht x).1
  obtain ⟨F', hF', h2⟩ := exists_map hH.swap fun x ↦ (ht x).2
  refine ⟨⟨⟨F, F', fun u ↦ ?_, fun u ↦ ?_⟩, hF, hF'⟩, h1⟩
  · refine Subtype.ext (Ultrafilter.ext fun x ↦ ?_)
    obtain ⟨z, hz⟩ := (ht x).2
    exact (h2 (x, z) hz _).trans (h1 (z, x) hz _)
  · refine Subtype.ext (Ultrafilter.ext fun x ↦ ?_)
    obtain ⟨z, hz⟩ := (ht x).1
    exact (h1 (x, z) hz _).trans (h2 (z, x) hz _)

end FilteredReals

open FilteredReals StoneCechRemainder in
/-- **Filtrations and `ℕ*`.** If the sets of natural numbers have a filtration of length `ω₂` with
countable traces and the real line is not the union of `ℵ₁` meagre sets, then some autohomeomorphism
of `ℕ*` is not induced by any self-map of `ℕ`. -/
theorem StoneCechRemainder.exists_homeomorph_not_map_of_tracedFiltration
    (h : SetTheory.TracedFiltration) (hcov : ℵ₁ < meagreCoveringNumber) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g := by
  obtain ⟨H, hH, h1, h2⟩ := exists_total h hcov
  obtain ⟨h, hh⟩ := exists_homeomorph_of_total hH h1
  refine ⟨h, fun g ↦ ?_⟩
  obtain ⟨p, hp, h3⟩ := h2 g
  obtain ⟨u, hu⟩ := exists_free h3
  refine ⟨u, fun h4 ↦ ?_⟩
  have h5 := hh p hp u
  rw [h4, Ultrafilter.mem_map] at h5
  by_cases h6 : p.2 ∈ u.val
  · obtain ⟨n, ⟨h7, h8⟩, h9⟩ := u.val.nonempty_of_mem (inter_mem (inter_mem h6 (h5.mpr h6)) hu)
    rw [mem_symmDiff] at h9
    exact h9.elim (fun h ↦ h.2 h8) fun h ↦ h.2 h7
  · obtain ⟨n, ⟨h7, h8⟩, h9⟩ := u.val.nonempty_of_mem (inter_mem (inter_mem
      (Ultrafilter.compl_mem_iff_notMem.mpr h6)
      (Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ h6 (h5.mp h))) hu)
    rw [mem_symmDiff] at h9
    exact h9.elim (fun h ↦ h7 h.1) fun h ↦ h8 h.1

end TopologyByExample
