/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CccComplexSpace
import Mathlib.Tactic.TypeStar

/-!
# Chain-condition complexes and posets without uncountable centred families

This file relates ccc complexes (`IsCccComplex`) to a statement about partial orders. In a
preorder in which larger elements are stronger, a set `A` of conditions is a *precaliber
counterexample* (`IsPrecaliberCounterexample`) when

* there is a least (weakest) element, and every set of pairwise incompatible elements is
  countable;
* two compatible elements have a weakest common extension;
* every element is compatible with a member of `A` outside any prescribed countable subset
  of `A`;
* no upward directed lower set contains uncountably many members of `A`.

A ccc complex on an uncountable set gives such a counterexample on a partial order of size at
most `ℵ₁` (`exists_precaliberCounterexample_of_existsCccComplex`): the conditions are the
members of the complex containing a suitable member `F₀`, ordered by inclusion, and `A` consists
of the one-point extensions of `F₀`. Conversely the finite subsets of `A` with an upper bound
form a ccc complex on `A` (`IsPrecaliberCounterexample.isCccComplex_centredFinsets`).

The complex of finite centred subsets is the one used by Todorčević and Veličković to show that
Martin's axiom at `ℵ₁` is equivalent to the statement that every uncountable subset of a ccc
poset has an uncountable centred subset.

## References

* S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987),
  391–408.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.CorsonCcc

universe u

/-- In a preorder in which larger elements are stronger, the set `A` witnesses the failure of
the small precaliber principle: `bot` is a least element, antichains are countable, compatible
elements have a weakest common extension, every element is compatible with a member of `A`
outside any given countable subset of `A`, and no upward directed lower set contains
uncountably many members of `A`. -/
structure IsPrecaliberCounterexample {P : Type u} [Preorder P] (bot : P) (A : Set P) : Prop where
  /-- `bot` is the weakest condition. -/
  bot_le : ∀ p : P, bot ≤ p
  /-- Every set of pairwise incompatible conditions is countable. -/
  ccc : ∀ S : Set P, (∀ a ∈ S, ∀ b ∈ S, a ≠ b → ¬ ∃ r : P, a ≤ r ∧ b ≤ r) → S.Countable
  /-- Compatible conditions have a weakest common extension. -/
  exists_weakest : ∀ p q : P, (∃ r : P, p ≤ r ∧ q ≤ r) →
    ∃ m : P, p ≤ m ∧ q ≤ m ∧ ∀ s : P, p ≤ s → q ≤ s → m ≤ s
  /-- Every condition is compatible with a member of `A` outside a given countable subset. -/
  exists_compatible : ∀ (p : P) (Z : Set P), Z ⊆ A → Z.Countable →
    ∃ a ∈ A, a ∉ Z ∧ ∃ r : P, a ≤ r ∧ p ≤ r
  /-- An upward directed lower set contains only countably many members of `A`. -/
  countable_of_filter : ∀ H : Set P, bot ∈ H → IsLowerSet H → DirectedOn (· ≤ ·) H →
    ∀ Z : Set P, Z ⊆ A → Z ⊆ H → Z.Countable

/-! ### From a precaliber counterexample to a ccc complex -/

namespace IsPrecaliberCounterexample

variable {P : Type u} [Preorder P] {bot : P} {A : Set P}

/-- The set `A` of a precaliber counterexample is uncountable. -/
theorem not_countable (h : IsPrecaliberCounterexample bot A) : ¬ A.Countable := fun hA ↦ by
  obtain ⟨a, ha, haA, -⟩ := h.exists_compatible bot A Subset.rfl hA
  exact haA ha

/-- A finite family of conditions with an upper bound has a weakest upper bound. -/
theorem exists_weakest_finset (h : IsPrecaliberCounterexample bot A) {ι : Type*} (g : ι → P)
    (F : Finset ι) (hF : ∃ p : P, ∀ i ∈ F, g i ≤ p) :
    ∃ m : P, (∀ i ∈ F, g i ≤ m) ∧ ∀ s : P, (∀ i ∈ F, g i ≤ s) → m ≤ s := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨bot, by simp, fun s _ ↦ h.bot_le s⟩
  | insert a F _ ih =>
    obtain ⟨p, hp⟩ := hF
    obtain ⟨m, hm, hmin⟩ := ih ⟨p, fun b hb ↦ hp b (Finset.mem_insert_of_mem hb)⟩
    obtain ⟨r, har, hmr, hr⟩ := h.exists_weakest (g a) m
      ⟨p, hp a (Finset.mem_insert_self a F), hmin p fun b hb ↦ hp b (Finset.mem_insert_of_mem hb)⟩
    refine ⟨r, fun b hb ↦ ?_, fun s hs ↦ hr s (hs a (Finset.mem_insert_self a F))
      (hmin s fun b hb ↦ hs b (Finset.mem_insert_of_mem hb))⟩
    rcases Finset.mem_insert.1 hb with rfl | hb
    · exact har
    · exact (hm b hb).trans hmr

end IsPrecaliberCounterexample

/-- The finite subsets of `A` with an upper bound. -/
def centredFinsets {P : Type u} [Preorder P] (A : Set P) : Set (Finset A) :=
  {F | ∃ p : P, ∀ a ∈ F, a.val ≤ p}

namespace IsPrecaliberCounterexample

variable {P : Type u} [Preorder P] {bot : P} {A : Set P}

/-- The finite subsets with an upper bound of the set `A` of a precaliber counterexample form a
ccc complex on `A`. -/
theorem isCccComplex_centredFinsets (h : IsPrecaliberCounterexample bot A) :
    IsCccComplex (centredFinsets A) := by
  classical
  have : Nonempty P := ⟨bot⟩
  have hw : ∀ F : Finset A, F ∈ centredFinsets A →
      ∃ m : P, (∀ a ∈ F, a.val ≤ m) ∧ ∀ s : P, (∀ a ∈ F, a.val ≤ s) → m ≤ s :=
    fun F hF ↦ h.exists_weakest_finset (fun a : A ↦ a.val) F hF
  choose! m hm hmin using hw
  refine ⟨fun F G ⟨p, hp⟩ hFG ↦ ⟨p, fun a ha ↦ hp a (hFG ha)⟩,
    fun e ↦ ⟨e.val, fun a ha ↦ by rw [Finset.mem_singleton.1 ha]⟩, fun 𝒜 h𝒜 hc ↦ ?_,
    fun B hB ↦ ?_⟩
  · -- the weakest upper bounds of the members of `𝒜` would form an uncountable antichain
    by_contra hno
    have hno' : ∀ F ∈ 𝒜, ∀ G ∈ 𝒜, F ≠ G → ¬ ∃ r : P, m F ≤ r ∧ m G ≤ r := by
      rintro F hF G hG hne ⟨r, hFr, hGr⟩
      refine hno ⟨F, hF, G, hG, hne, F ∪ G, ⟨r, fun a ha ↦ ?_⟩, Finset.subset_union_left,
        Finset.subset_union_right⟩
      rcases Finset.mem_union.1 ha with ha | ha
      · exact (hm F (h𝒜 hF) a ha).trans hFr
      · exact (hm G (h𝒜 hG) a ha).trans hGr
    have hinj : InjOn m 𝒜 := fun F hF G hG hFG ↦ by
      by_contra hne
      exact hno' F hF G hG hne ⟨m F, le_rfl, hFG.ge⟩
    have hS : (m '' 𝒜).Countable := h.ccc _ (by
      rintro _ ⟨F, hF, rfl⟩ _ ⟨G, hG, rfl⟩ hne hr
      exact hno' F hF G hG (fun hFG ↦ hne (by rw [hFG])) hr)
    exact hc (countable_of_injective_of_countable_image hinj hS)
  · -- a homogeneous set generates an upward directed lower set
    let H : Set P := {p | ∃ F : Finset A, (F : Set A) ⊆ B ∧ p ≤ m F}
    have hbot : bot ∈ H := ⟨∅, by simp, h.bot_le _⟩
    have hlow : IsLowerSet H := fun p q hqp ⟨F, hF, hpF⟩ ↦ ⟨F, hF, hqp.trans hpF⟩
    have hdir : DirectedOn (· ≤ ·) H := by
      rintro p ⟨F, hF, hpF⟩ q ⟨G, hG, hqG⟩
      have hFG : ((F ∪ G : Finset A) : Set A) ⊆ B := by
        rw [Finset.coe_union]
        exact union_subset hF hG
      have hmem := hB (F ∪ G) hFG
      refine ⟨m (F ∪ G), ⟨F ∪ G, hFG, le_rfl⟩, hpF.trans ?_, hqG.trans ?_⟩
      · exact hmin F (hB F hF) _ fun a ha ↦ hm _ hmem a (Finset.mem_union_left _ ha)
      · exact hmin G (hB G hG) _ fun a ha ↦ hm _ hmem a (Finset.mem_union_right _ ha)
    have hZ : (Subtype.val '' B).Countable := by
      refine h.countable_of_filter H hbot hlow hdir _ ?_ ?_
      · rintro _ ⟨a, -, rfl⟩
        exact a.property
      · rintro _ ⟨a, ha, rfl⟩
        have hs : (({a} : Finset A) : Set A) ⊆ B := by simpa using ha
        exact ⟨{a}, hs, hm _ (hB _ hs) a (Finset.mem_singleton_self a)⟩
    exact countable_of_injective_of_countable_image Subtype.val_injective.injOn hZ

/-- A precaliber counterexample on a small preorder gives a ccc complex on an uncountable
type in `Type`. -/
theorem existsCccComplex [Small.{0} P] (h : IsPrecaliberCounterexample bot A) :
    ExistsCccComplex :=
  ⟨Shrink.{0} A, _,
    ⟨fun _ ↦ h.not_countable (countable_coe_iff.1 (Countable.of_equiv _ (equivShrink A).symm))⟩,
    h.isCccComplex_centredFinsets.comap (equivShrink A).symm.toEmbedding⟩

end IsPrecaliberCounterexample

/-! ### From a ccc complex to a precaliber counterexample -/

section CccComplexMembersAbove

variable {E : Type u} [DecidableEq E] {𝒞 : Set (Finset E)}

/-- In a ccc complex on an uncountable set some member `F₀` has the property that every member
containing it can be extended by uncountably many points. -/
theorem IsCccComplex.exists_base [Uncountable E] (h : IsCccComplex 𝒞) :
    ∃ F₀ ∈ 𝒞, ∀ F ∈ 𝒞, F₀ ⊆ F → ¬ {e | insert e F ∈ 𝒞}.Countable := by
  by_contra hno
  push Not at hno
  -- families of pairwise incompatible members with countably many one-point extensions
  let 𝔉 : Set (Set (Finset E)) := {𝒜 | (∀ F ∈ 𝒜, F ∈ 𝒞 ∧ {e | insert e F ∈ 𝒞}.Countable) ∧
    ∀ F ∈ 𝒜, ∀ G ∈ 𝒜, F ≠ G → F ∪ G ∉ 𝒞}
  obtain ⟨𝒜, h𝒜⟩ : ∃ 𝒜, Maximal (· ∈ 𝔉) 𝒜 := by
    refine zorn_subset 𝔉 fun c hc hchain ↦ ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro F ⟨s, hs, hF⟩
      exact (hc hs).1 F hF
    · rintro F ⟨s, hs, hF⟩ G ⟨t, ht, hG⟩ hne
      rcases hchain.total hs ht with hst | hts
      · exact (hc ht).2 F (hst hF) G hG hne
      · exact (hc hs).2 F hF G (hts hG) hne
  have hcount : 𝒜.Countable := by
    by_contra hc
    obtain ⟨F, hF, G, hG, hne, K, hK, hFK, hGK⟩ := h.ccc 𝒜 (fun F hF ↦ (h𝒜.prop.1 F hF).1) hc
    exact h𝒜.prop.2 F hF G hG hne (h.hereditary hK (Finset.union_subset hFK hGK))
  have hC : (⋃ F ∈ 𝒜, {e | insert e F ∈ 𝒞}).Countable :=
    hcount.biUnion fun F hF ↦ (h𝒜.prop.1 F hF).2
  obtain ⟨e, he⟩ : ∃ e, e ∉ ⋃ F ∈ 𝒜, {e | insert e F ∈ 𝒞} := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hC.mono fun e _ ↦ hall e)
  obtain ⟨G, hG, heG, hGc⟩ := hno {e} (h.singleton_mem e)
  have heG' : e ∈ G := heG (Finset.mem_singleton_self e)
  have hinc : ∀ F ∈ 𝒜, F ∪ G ∉ 𝒞 := fun F hF hFG ↦ he <| mem_biUnion hF <|
    h.hereditary hFG <| Finset.insert_subset (Finset.mem_union_right _ heG')
      Finset.subset_union_left
  have hG𝒜 : G ∉ 𝒜 := fun hGA ↦ hinc G hGA (by rwa [Finset.union_self])
  have hmem : insert G 𝒜 ∈ 𝔉 := by
    refine ⟨?_, ?_⟩
    · rintro F (rfl | hF)
      · exact ⟨hG, hGc⟩
      · exact h𝒜.prop.1 F hF
    · rintro F (rfl | hF) F' (rfl | hF') hne
      · exact absurd rfl hne
      · rw [Finset.union_comm]
        exact hinc F' hF'
      · exact hinc F hF
      · exact h𝒜.prop.2 F hF F' hF' hne
  exact hG𝒜 ((h𝒜.eq_of_subset hmem (subset_insert G 𝒜)).symm ▸ mem_insert G 𝒜)

variable (𝒞) in
/-- The members of `𝒞` that contain `F₀`, ordered by inclusion. -/
abbrev CccComplexMembersAbove (F₀ : Finset E) : Type u :=
  {F : Finset E // F ∈ 𝒞 ∧ F₀ ⊆ F}

variable (𝒞) in
/-- The one-point extensions of `F₀` in `𝒞`. -/
def onePointExtensions (F₀ : Finset E) : Set (CccComplexMembersAbove 𝒞 F₀) :=
  {p | ∃ e ∉ F₀, p.val = insert e F₀}

/-- If every member of a ccc complex containing `F₀` has uncountably many one-point extensions,
the one-point extensions of `F₀` form a precaliber counterexample in the members of the complex
containing `F₀`. -/
theorem IsCccComplex.isPrecaliberCounterexample_onePointExtensions (h : IsCccComplex 𝒞)
    {F₀ : Finset E} (hF₀ : F₀ ∈ 𝒞)
    (hbig : ∀ F ∈ 𝒞, F₀ ⊆ F → ¬ {e | insert e F ∈ 𝒞}.Countable) :
    IsPrecaliberCounterexample (⟨F₀, hF₀, Subset.rfl⟩ : CccComplexMembersAbove 𝒞 F₀)
      (onePointExtensions 𝒞 F₀) where
  bot_le p := p.property.2
  ccc S hS := by
    by_contra hc
    obtain ⟨_, ⟨p, hp, rfl⟩, _, ⟨q, hq, rfl⟩, hne, K, hK, hpK, hqK⟩ :=
      h.ccc (Subtype.val '' S) (by rintro _ ⟨p, -, rfl⟩; exact p.property.1)
        (fun hcount ↦ hc (countable_of_injective_of_countable_image
          Subtype.val_injective.injOn hcount))
    refine hS p hp q hq (fun hpq ↦ hne (by rw [hpq])) ⟨⟨p.val ∪ q.val,
      h.hereditary hK (Finset.union_subset hpK hqK),
      p.property.2.trans Finset.subset_union_left⟩, ?_, ?_⟩
    · exact Finset.subset_union_left (s₁ := p.val) (s₂ := q.val)
    · exact Finset.subset_union_right (s₁ := p.val) (s₂ := q.val)
  exists_weakest p q := by
    rintro ⟨r, hpr, hqr⟩
    refine ⟨⟨p.val ∪ q.val, h.hereditary r.property.1 (Finset.union_subset hpr hqr),
      p.property.2.trans Finset.subset_union_left⟩, ?_, ?_, fun s hps hqs ↦ ?_⟩
    · exact Finset.subset_union_left (s₁ := p.val) (s₂ := q.val)
    · exact Finset.subset_union_right (s₁ := p.val) (s₂ := q.val)
    · exact Finset.union_subset hps hqs
  exists_compatible p Z _ hZ := by
    have hsmall : ((F₀ : Set E) ∪ ⋃ z ∈ Z, (z.val : Set E)).Countable :=
      F₀.countable_toSet.union (hZ.biUnion fun z _ ↦ z.val.countable_toSet)
    obtain ⟨e, he, hne⟩ :
        ∃ e, insert e p.val ∈ 𝒞 ∧ e ∉ (F₀ : Set E) ∪ ⋃ z ∈ Z, (z.val : Set E) := by
      by_contra hall
      push Not at hall
      exact hbig p.val p.property.1 p.property.2 (hsmall.mono fun e he ↦ hall e he)
    have heF₀ : e ∉ F₀ := fun h' ↦ hne (Or.inl (Finset.mem_coe.2 h'))
    refine ⟨⟨insert e F₀, h.hereditary he (Finset.insert_subset_insert e p.property.2),
      Finset.subset_insert e F₀⟩, ⟨e, heF₀, rfl⟩, fun hmem ↦ ?_,
      ⟨insert e p.val, he, p.property.2.trans (Finset.subset_insert e p.val)⟩, ?_, ?_⟩
    · exact hne (Or.inr (mem_biUnion hmem (Finset.mem_coe.2 (Finset.mem_insert_self e F₀))))
    · exact Finset.insert_subset_insert e p.property.2
    · exact Finset.subset_insert e p.val
  countable_of_filter H hbot _ hdir Z hZA hZH := by
    -- the points occurring in members of `H` form a homogeneous set
    let B : Set E := {e | ∃ p ∈ H, e ∈ p.val}
    have hbound : ∀ F : Finset E, (F : Set E) ⊆ B → ∃ r ∈ H, F ⊆ r.val := by
      intro F
      induction F using Finset.induction_on with
      | empty => exact fun _ ↦ ⟨_, hbot, Finset.empty_subset _⟩
      | insert e F _ ih =>
        intro hF
        rw [Finset.coe_insert, insert_subset_iff] at hF
        obtain ⟨⟨p, hp, hep⟩, hF⟩ := hF
        obtain ⟨q, hq, hFq⟩ := ih hF
        obtain ⟨r, hr, hpr, hqr⟩ := hdir p hp q hq
        exact ⟨r, hr, Finset.insert_subset (hpr hep) (hFq.trans hqr)⟩
    have hB : B.Countable := h.countable_of_homogeneous B fun F hF ↦ by
      obtain ⟨r, -, hFr⟩ := hbound F hF
      exact h.hereditary r.property.1 hFr
    have hcover : Z ⊆ ⋃ e ∈ B, {p : CccComplexMembersAbove 𝒞 F₀ | p.val = insert e F₀} := by
      intro z hz
      obtain ⟨e, -, hze⟩ := hZA hz
      exact mem_biUnion (⟨z, hZH hz, hze ▸ Finset.mem_insert_self e F₀⟩ : e ∈ B) hze
    refine (hB.biUnion fun e _ ↦ Set.Subsingleton.countable ?_).mono hcover
    intro p hp q hq
    exact Subtype.ext (hp.trans hq.symm)

end CccComplexMembersAbove

/-- A ccc complex on an uncountable type gives a precaliber counterexample on a partial order
of size at most `ℵ₁`. -/
theorem exists_precaliberCounterexample_of_existsCccComplex (h : ExistsCccComplex) :
    ∃ (P : Type) (_ : PartialOrder P) (bot : P) (A : Set P),
      #P ≤ ℵ₁ ∧ IsPrecaliberCounterexample bot A := by
  classical
  obtain ⟨E, 𝒞, hE, h𝒞⟩ := h
  have hle : ℵ₁ ≤ #E := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (Cardinal.aleph0_lt_mk_iff.2 hE)
  obtain ⟨S, hS⟩ := Cardinal.le_mk_iff_exists_set.1 hle
  have hunc : Uncountable S := Cardinal.aleph0_lt_mk_iff.1 (hS ▸ Cardinal.aleph0_lt_aleph_one)
  have h𝒞' := h𝒞.comap (Function.Embedding.subtype (· ∈ S))
  obtain ⟨F₀, hF₀, hbig⟩ := h𝒞'.exists_base
  refine ⟨CccComplexMembersAbove {F : Finset S | F.map (Function.Embedding.subtype (· ∈ S)) ∈ 𝒞} F₀,
    inferInstance, ⟨F₀, hF₀, Subset.rfl⟩, onePointExtensions _ F₀, ?_,
    h𝒞'.isPrecaliberCounterexample_onePointExtensions hF₀ hbig⟩
  calc #(CccComplexMembersAbove {F : Finset S | F.map (Function.Embedding.subtype (· ∈ S)) ∈ 𝒞} F₀)
      ≤ #(Finset S) := Cardinal.mk_subtype_le _
    _ = #S := Cardinal.mk_finset_of_infinite S
    _ = ℵ₁ := hS

end TopologyByExample.CorsonCcc
