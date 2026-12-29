/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Prod
public import Mathlib.Basic.Countable.Defs
public import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Preimage
public import Mathlib.Basic.Finite.Defs

/-!
# Cayley graphs for the two contact topologies

The common data specify generators, points reserved for the identity, and a way
to exclude unwanted automorphisms. The additional separation property for thin
topologies is stated separately, so both topologies can use the same graph.

The structure `RegularGraphData` and the conditions `CanExclude` and `HasEscapingProducts` are
adapted from Evgenii Pavlov's `HomeomorphismProfilesPart03` and `HomeomorphismProfilesPart04`,
written by Antigravity (Google's Gemini 4 Neon) working under their direction. The central
translation property and its consequences, including the exclusion of inversion, replace
separate calculations in those files. The exclusion of a product of permutations generalises
their arguments for the two products with the symmetric group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

/-- A finite stage can separate the image of one point under every permutation in
a given class from the specified translates, apart from reserved translations. -/
@[expose] public def CanExclude {G : Type} [Group G] (P : G → Prop) (R : Set G)
    (K : (G ≃ G) → Prop) : Prop :=
  ∀ D T : Finset G, ∃ (w : G) (C : Finset G),
    (∀ t ∈ T, t * w ∉ D) ∧ (∀ t ∈ T, t * w ∉ R) ∧
    (∀ t ∈ T, ∀ d ∈ D, ¬P (d⁻¹ * (t * w))) ∧
    (∀ v ∈ C, v ∉ D) ∧ (∀ v ∈ C, ∀ t ∈ T, v = t * w → t ∈ R) ∧
    (∀ f : G ≃ G, K f → f w ∈ C)

/-- A countably infinite group with a connected Cayley graph and witnesses to rigidity. -/
public structure RegularGraphData where
  /-- The vertex group, acting by left translations. -/
  G : Type
  instGroup : Group G
  instDecEq : DecidableEq G
  instCount : Countable G
  instInf : Infinite G
  /-- Neighbours of the identity, closed under inverses and conjugation. -/
  IsGen : G → Prop
  one_not_gen : ¬IsGen 1
  gen_inv : ∀ g : G, IsGen g → IsGen g⁻¹
  gen_conj : ∀ g p : G, IsGen (p⁻¹ * g * p) ↔ IsGen g
  connected : ∀ P : G → Prop, (∀ x y : G, IsGen (x⁻¹ * y) → (P x ↔ P y)) → ∀ x y : G, P x ↔ P y
  /-- Vertices whose colour must remain the singleton `{1}` throughout the construction. -/
  Reserved : Set G
  one_not_reserved : (1 : G) ∉ Reserved
  avoid_pair : ∀ (D : Finset G) (x y : G),
    ∃ t : G, t * x ∉ D ∧ t * y ∉ D ∧ t * x ∉ Reserved ∧ t * y ∉ Reserved ∧
      (∀ d ∈ D, ¬IsGen (d⁻¹ * (t * x))) ∧ (∀ d ∈ D, ¬IsGen (d⁻¹ * (t * y)))
  avoid_pt : ∀ (D T : Finset G),
    ∃ w : G,
      (∀ t ∈ T, t * w ∉ D) ∧
      (∀ t ∈ T, t * w ∉ Reserved) ∧
      (∀ t ∈ T, ∀ d ∈ D, ¬IsGen (d⁻¹ * (t * w)))
  /-- Indices for the countable family of tests excluding unwanted automorphisms. -/
  KillIdx : Type
  instCountKill : Countable KillIdx
  /-- `Kills i f` means that test `i` is designed to rule out the permutation `f`. -/
  Kills : KillIdx → (G ≃ G) → Prop
  catch_all : ∀ f : G ≃ G,
    (∀ x y : G, IsGen ((f x)⁻¹ * f y) ↔ IsGen (x⁻¹ * y)) →
    f 1 = 1 → f ≠ Equiv.refl G → ∃ i : KillIdx, Kills i f
  kill_step : ∀ i, CanExclude IsGen Reserved (Kills i)

attribute [instance] RegularGraphData.instGroup RegularGraphData.instDecEq
  RegularGraphData.instCount RegularGraphData.instInf RegularGraphData.instCountKill

/-- The two central translates needed to disrupt continuity of multiplication in the
thin topology. The ordinary contact topology does not require this condition. -/
@[expose] public def HasEscapingProducts {G : Type} [Group G] (IsGen : G → Prop)
    (Reserved : Set G) : Prop :=
  ∀ (D : Finset G), ∃ a b : G,
    (∀ t : G, t * a = a * t) ∧ (∀ t : G, t * b = b * t) ∧
    a * b ∉ D ∧ a * b ∉ Reserved ∧
    (∀ d ∈ D, a * d ∉ D ∧ b * d ∉ D ∧ a * d ∉ Reserved ∧ b * d ∉ Reserved ∧
      a * d ≠ a * b ∧ b * d ≠ a * b ∧ ¬IsGen (d⁻¹ * (a * b))) ∧
    (∀ d₁ ∈ D, ∀ d₂ ∈ D, a * d₁ ≠ b * d₂ ∧
      ¬IsGen (d₁⁻¹ * (a * d₂)) ∧ ¬IsGen (d₁⁻¹ * (b * d₂)) ∧
      ¬IsGen ((a * d₁)⁻¹ * (b * d₂)))

/-- Right translation by a central element can move any finite set off itself and
the reserved set without creating an edge back to the original set. -/
@[expose] public def HasCentralTranslates {G : Type} [Group G] (P : G → Prop)
    (R : Set G) : Prop :=
  ∀ D : Finset G, ∃ w : G, (∀ t, t * w = w * t) ∧
    ∀ t ∈ D, t * w ∉ D ∧ t * w ∉ R ∧ ∀ d ∈ D, ¬P (d⁻¹ * (t * w))

namespace HasCentralTranslates

variable {G : Type} [Group G] {P : G → Prop} {R : Set G}

/-- A left translate of a prescribed pair can be placed away from a finite set. -/
public theorem avoid_pair (h : HasCentralTranslates P R) (D : Finset G) (x y : G) :
    ∃ t : G, t * x ∉ D ∧ t * y ∉ D ∧ t * x ∉ R ∧ t * y ∉ R ∧
      (∀ d ∈ D, ¬P (d⁻¹ * (t * x))) ∧ (∀ d ∈ D, ¬P (d⁻¹ * (t * y))) := by
  classical
  obtain ⟨t, ht, hs⟩ := h (insert x (insert y D))
  have hx := hs x (by simp)
  have hy := hs y (by simp)
  have hd : D ⊆ insert x (insert y D) :=
    fun _ h ↦ Finset.mem_insert_of_mem (Finset.mem_insert_of_mem h)
  rw [ht] at hx hy
  exact ⟨t, fun h ↦ hx.1 (hd h), fun h ↦ hy.1 (hd h), hx.2.1, hy.2.1,
    fun d h ↦ hx.2.2 d (hd h), fun d h ↦ hy.2.2 d (hd h)⟩

/-- A common right translate works simultaneously for all the prescribed points. -/
public theorem avoid_pt (h : HasCentralTranslates P R) (D T : Finset G) :
    ∃ w : G, (∀ t ∈ T, t * w ∉ D) ∧ (∀ t ∈ T, t * w ∉ R) ∧
      ∀ t ∈ T, ∀ d ∈ D, ¬P (d⁻¹ * (t * w)) := by
  classical
  obtain ⟨w, -, hs⟩ := h (D ∪ T)
  have ht (t) (ht : t ∈ T) := hs t (Finset.mem_union_right _ ht)
  exact ⟨w, fun t h h' ↦ (ht t h).1 (Finset.mem_union_left _ h'),
    fun t h ↦ (ht t h).2.1, fun t h d hd ↦ (ht t h).2.2 d (Finset.mem_union_left _ hd)⟩

/-- Exclude inversion when squaring is injective. The unwanted equality
`w⁻¹ = t * w` determines the square of `w`, so finitely many extra points
in the avoidance set suffice. -/
public theorem kill_inversion (h : HasCentralTranslates P ∅)
    (hsq : Function.Injective (fun x : G ↦ x * x)) :
    CanExclude P ∅ (fun f ↦ ∀ x, f x = x⁻¹) := by
  intro D T
  classical
  let bad := (T.image Inv.inv).preimage (fun x ↦ x * x) hsq.injOn
  let A := D ∪ (D.image Inv.inv ∪ bad)
  have hd : D ⊆ A := Finset.subset_union_left
  obtain ⟨w, hw, -, he⟩ := h.avoid_pt A (insert 1 T)
  have hw' : w ∉ A := by simpa using hw 1 (Finset.mem_insert_self ..)
  refine ⟨w, {w⁻¹}, fun t ht hm ↦ hw t (Finset.mem_insert_of_mem ht) (hd hm),
    fun _ _ ↦ Set.notMem_empty _,
    fun t ht d hm ↦ he t (Finset.mem_insert_of_mem ht) d (hd hm), ?_, ?_,
    fun f hf ↦ Finset.mem_singleton.mpr (hf w)⟩
  · intro v hv hm
    obtain rfl := Finset.mem_singleton.mp hv
    exact hw' (Finset.mem_union_right _ (Finset.mem_union_left _
      (Finset.mem_image.mpr ⟨_, hm, inv_inv _⟩)))
  · intro v hv t ht hvt
    obtain rfl := Finset.mem_singleton.mp hv
    have heq : t⁻¹ = w * w := by
      rw [← mul_inv_cancel_right t w, ← hvt, mul_inv_rev, inv_inv]
    exact (hw' (Finset.mem_union_right _ (Finset.mem_union_right _
      (Finset.mem_preimage.mpr (Finset.mem_image.mpr ⟨t, ht, heq⟩))))).elim

/-- First move the set by `a`. Moving both copies and `a` by `b` also separates
the product `a * b` from the two translates. -/
public theorem escapingProducts (h : HasCentralTranslates P R) : HasEscapingProducts P R := by
  classical
  intro D
  obtain ⟨a, ha, ha₀⟩ := h (insert 1 D)
  have haD : a ∉ D := fun hd ↦ (ha₀ 1 (by simp)).1 (by simp [hd])
  have ha' (d) (hd : d ∈ D) := ha₀ d (Finset.mem_insert_of_mem hd)
  let E := insert a (D ∪ D.image (a * ·))
  have hD : D ⊆ E :=
    fun _ h ↦ Finset.mem_insert_of_mem (Finset.mem_union_left _ h)
  have himg (d) (hd : d ∈ D) : a * d ∈ E :=
    Finset.mem_insert_of_mem (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hd))
  obtain ⟨b, hb, hb₀⟩ := h E
  obtain ⟨hab, habR, habP⟩ := hb₀ a (by simp [E])
  refine ⟨a, b, ha, hb, fun h ↦ hab (hD h), habR, ?_, ?_⟩
  · intro d hd
    obtain ⟨hda, hdaR, -⟩ := ha' d hd
    obtain ⟨hdb, hdbR, -⟩ := hb₀ d (hD hd)
    rw [ha] at hda hdaR
    rw [hb] at hdb hdbR
    exact ⟨fun h ↦ hda (Finset.mem_insert_of_mem h), fun h ↦ hdb (hD h), hdaR, hdbR,
      fun e ↦ hab (e ▸ himg d hd), fun e ↦ haD (mul_right_cancel ((hb d).trans e) ▸ hd),
      habP d (hD hd)⟩
  · intro d hd e he
    obtain ⟨heD, -, heP⟩ := hb₀ e (hD he)
    have haP := (ha' e he).2.2
    rw [ha e] at haP
    rw [hb e] at heD heP
    exact ⟨fun h ↦ heD (h ▸ himg d hd), haP d (Finset.mem_insert_of_mem hd),
      heP d (hD hd), heP (a * d) (himg d hd)⟩

/-- Translates lift to a direct product if generators project to generators or
the identity and all reserved points project to the identity. -/
public theorem prod {A : Type} [Group A] (h : HasCentralTranslates P R)
    {Q : A × G → Prop} {S : Set (A × G)}
    (hQ : ∀ p, Q p → p.2 = 1 ∨ P p.2) (hS : ∀ p ∈ S, p.2 = 1) :
    HasCentralTranslates Q S := by
  classical
  intro D
  let E := insert 1 (D.image Prod.snd)
  have hD (d) (hd : d ∈ D) : d.2 ∈ E :=
    Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hd)
  obtain ⟨w, hw, hs⟩ := h E
  refine ⟨(1, w), fun t ↦ Prod.ext (by simp) (hw t.2), ?_⟩
  intro t ht
  obtain ⟨hne, -, hP⟩ := hs t.2 (hD t ht)
  refine ⟨fun ht ↦ hne (hD _ ht), fun ht ↦ hne ?_, fun d hd hg ↦ ?_⟩
  · change (t * (1, w)).2 ∈ E
    rw [hS _ ht]
    exact Finset.mem_insert_self _ _
  · rcases hQ _ hg with he | hp
    · have : d.2 = t.2 * w := inv_mul_eq_one.mp he
      exact hne (this ▸ hD d hd)
    · exact hP d.2 (hD d hd) hp

/-- Exclude a product of permutations by looking at the second coordinate.
If only the first factor moves, a coincidence with a translate forces the
translation to be a nonidentity element of the first factor, hence reserved. -/
public theorem kill_prod {A : Type} [Group A] (h : HasCentralTranslates P ∅)
    {Q : A × G → Prop} (hQ : ∀ p, Q p → p.2 = 1 ∨ P p.2) (α : A ≃ A) (β : G ≃ G)
    (hm : (α ≠ Equiv.refl A ∧ β = Equiv.refl G) ∨
      CanExclude P ∅ (fun f ↦ ∀ x, f x = β x)) :
    CanExclude Q {p | p.1 ≠ 1 ∧ p.2 = 1}
      (fun f ↦ ∀ σ x, f (σ, x) = (α σ, β x)) := by
  classical
  intro D T
  let E := insert 1 (D.image Prod.snd)
  let U := insert 1 (T.image Prod.snd)
  have hd (d) (h : d ∈ D) : d.2 ∈ E :=
    Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ h)
  have ht (t) (h : t ∈ T) : t.2 ∈ U :=
    Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ h)
  obtain ⟨σ, w, hw, he, hβ, hσ⟩ : ∃ (σ : A) (w : G),
      (∀ t ∈ U, t * w ∉ E) ∧ (∀ t ∈ U, ∀ d ∈ E, ¬P (d⁻¹ * (t * w))) ∧
      β w ∉ E ∧ (∀ t ∈ U, β w = t * w → α σ ≠ σ ∧ t = 1) := by
    rcases hm with ⟨hα, rfl⟩ | hk
    · obtain ⟨σ, hs⟩ : ∃ σ, α σ ≠ σ := by
        by_contra! he
        exact hα (Equiv.ext he)
      obtain ⟨w, hw, -, he⟩ := h.avoid_pt E U
      refine ⟨σ, w, hw, he, ?_, fun t _ htw ↦ ⟨hs, ?_⟩⟩
      · simpa using hw 1 (Finset.mem_insert_self ..)
      · exact mul_right_cancel (htw.symm.trans (one_mul w).symm)
    · obtain ⟨w, C, hw, -, he, hc, hsep, hf⟩ := hk E U
      have hw' := hf β (fun _ ↦ rfl)
      exact ⟨1, w, hw, he, hc _ hw',
        fun t h h' ↦ (Set.notMem_empty _ (hsep _ hw' t h h')).elim⟩
  refine ⟨(σ, w), {(α σ, β w)}, fun t h h' ↦ hw _ (ht _ h) (hd _ h'), ?_, ?_, ?_, ?_,
    fun f hf ↦ Finset.mem_singleton.mpr (hf σ w)⟩
  · intro t h hr
    apply hw _ (ht t h)
    change (t * (σ, w)).2 ∈ E
    rw [hr.2]
    exact Finset.mem_insert_self ..
  · intro t h d h' hg
    rcases hQ _ hg with heq | hgen
    · exact hw _ (ht t h) ((inv_mul_eq_one.mp heq : d.2 = t.2 * w) ▸ hd d h')
    · exact he _ (ht t h) _ (hd d h') hgen
  · intro v hv hm
    obtain rfl := Finset.mem_singleton.mp hv
    exact hβ (hd _ hm)
  · intro v hv t h hvt
    obtain rfl := Finset.mem_singleton.mp hv
    have h1 : α σ = t.1 * σ := congrArg Prod.fst hvt
    obtain ⟨hne, heq⟩ := hσ _ (ht t h) (congrArg Prod.snd hvt)
    exact ⟨fun ht1 ↦ hne (by rw [h1, ht1, one_mul]), heq⟩

end HasCentralTranslates

end TopologyByExample.OpenProblems.Solutions.Cayley
