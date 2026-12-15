/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Spaces.Circle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# A two-manifold with infinitely many homeomorphism orbits

For compact Hausdorff spaces with a basis of neighbourhoods connected
after deleting their centre, recover the number of punctures in a dense
cofinite subspace. Apply this to tori punctured along one meridian.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PuncturedTori

section Complements

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open neighbourhoods which stay preconnected on deleting their centre form a basis. -/
def PuncturedBasis (T : Type*) [TopologicalSpace T] : Prop :=
  ∀ x : T, ∀ U : Set T, IsOpen U → x ∈ U →
    ∃ V : Set T, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsPreconnected (V \ {x})

private theorem send_complement [CompactSpace X] [T2Space Y] {A : Set X} {B : Set Y}
    (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) {U : Set X} (hu : IsOpen U) (ha : A ⊆ U) :
    ∃ W : Set Y, IsOpen W ∧ B ⊆ W ∧ ∀ x : (Aᶜ : Set X), (h x).val ∈ W → x.val ∈ U := by
  let K : Set (Aᶜ : Set X) := Subtype.val ⁻¹' Uᶜ
  have hk : IsCompact K := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    unfold K
    rw [image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact compl_subset_compl.mpr ha)]
    exact hu.isClosed_compl.isCompact
  let f : (Aᶜ : Set X) → Y := Subtype.val ∘ h
  have hc := hk.image (continuous_subtypeVal.comp h.continuous)
  refine ⟨(f '' K)ᶜ, hc.isClosed.isOpen_compl, ?_, ?_⟩
  · rintro _ hb ⟨x, _, rfl⟩
    exact (h x).property hb
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩

private theorem unique_piece {ι : Type*} {V : ι → Set X} {T : Set X}
    (ho : ∀ i, IsOpen (V i)) (hd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    (ht : IsPreconnected T) (hs : T ⊆ ⋃ i, V i) {i j : ι}
    (hi : (T ∩ V i).Nonempty) (hj : (T ∩ V j).Nonempty) : i = j := by
  by_contra hne
  let W := ⋃ k, ⋃ (_ : i ≠ k), V k
  have hw : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _
  have hu : T ⊆ V i ∪ W := by
    intro x hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hs hx)
    by_cases e : i = k
    · exact Or.inl (e.symm ▸ hk)
    · exact Or.inr (mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨e, hk⟩⟩)
  obtain ⟨x, hx, hx'⟩ := hj
  obtain ⟨z, _, hz, hz'⟩ := ht _ _ (ho i) hw hu hi
    ⟨x, hx, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hne, hx'⟩⟩⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hz'
  obtain ⟨e, hz''⟩ := mem_iUnion.mp hk
  exact disjoint_left.mp (hd e) hz hz''

private theorem card_le [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : A.Finite) (hb : B.Finite)
    (hd : Dense Aᶜ) (hp : PuncturedBasis Y) (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) :
    A.ncard ≤ B.ncard := by
  obtain ⟨U, hu, hud⟩ := ha.t2_separation
  let V : A → Set X := fun a ↦ U a.val
  have hver (a : A) : IsOpen (V a) := (hu _).2
  have hdis : Pairwise fun a b ↦ Disjoint (V a) (V b) :=
    fun a b hab ↦ hud a.property b.property (fun he ↦ hab (Subtype.ext he))
  obtain ⟨O, ho, hbo, hj⟩ := send_complement h (isOpen_iUnion hver) (by
    intro a ha'
    exact mem_iUnion.mpr ⟨⟨a, ha'⟩, (hu a).1⟩)
  have hbasis (b : B) := hp b.val (O \ (B \ {b.val}))
    (ho.sdiff (hb.sdiff).isClosed) ⟨hbo b.property, fun e ↦ e.2 rfl⟩
  choose W hw hw' hwo hc using hbasis
  let T : B → Set X := fun b ↦
    (Subtype.val ∘ h.symm) '' (Subtype.val ⁻¹' (W b \ {b.val}))
  have ht (b : B) : IsPreconnected (T b) := by
    apply IsPreconnected.image _ _ (continuous_subtypeVal.comp h.symm.continuous).continuousOn
    rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset]
    · exact hc b
    rw [Subtype.range_val]
    exact fun y hy hy' ↦ (hwo b hy.1).2 ⟨hy', hy.2⟩
  have hts (b : B) : T b ⊆ ⋃ a, V a := by
    rintro _ ⟨y, hy, rfl⟩
    apply hj (h.symm y)
    rw [h.apply_symm_apply]
    exact (hwo b hy.1).1
  obtain ⟨P, hp', hap, hk⟩ := send_complement h.symm (isOpen_iUnion hw) (by
    intro b hb'
    exact mem_iUnion.mpr ⟨⟨b, hb'⟩, hw' _⟩)
  have hit (a : A) : ∃ b : B, (T b ∩ V a).Nonempty := by
    obtain ⟨x, ⟨hx, hx'⟩, hx''⟩ := hd.inter_open_nonempty _ (hp'.inter (hver a))
      ⟨a.val, hap a.property, (hu _).1⟩
    let y := h ⟨x, hx''⟩
    have he : (h.symm y).val = x := by simp [y]
    obtain ⟨b, hb'⟩ := mem_iUnion.mp (hk y (by rwa [he]))
    refine ⟨b, x, ⟨y, ⟨hb', ?_⟩, he⟩, hx'⟩
    intro hn
    exact y.property ((mem_singleton_iff.mp hn).symm ▸ b.property)
  choose f hf using hit
  have := hb.to_subtype
  rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq]
  apply Nat.card_le_card_of_injective f
  intro i j e
  exact unique_piece hver hdis (ht (f i)) (hts _) (hf i) (by rw [e]; exact hf j)

/-- A homeomorphism between dense cofinite subspaces preserves the number of missing points. -/
theorem card_eq [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : A.Finite) (hb : B.Finite)
    (hda : Dense Aᶜ) (hdb : Dense Bᶜ) (hp : PuncturedBasis X) (hq : PuncturedBasis Y)
    (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) : A.ncard = B.ncard :=
  le_antisymm (card_le ha hb hda hq h) (card_le hb ha hdb hp h.symm)

end Complements

private theorem circle_dense (x : Circle) : Dense ({x}ᶜ : Set Circle) := by
  rw [dense_compl_singleton_iff_not_open]
  intro h
  have h' := (show IsClopen {x} from ⟨isClosed_singleton, h⟩).eq_univ (singleton_nonempty _)
  have he (y : Circle) : y = x := mem_singleton_iff.mp (by rw [h']; exact mem_univ _)
  exact Circle.one_ne_neg_one ((he 1).trans (he (-1)).symm)

/-- Open rectangles of connected arcs give connected punctured neighbourhoods on the torus. -/
theorem torus_basis : PuncturedBasis (Circle × Circle) := by
  rintro ⟨x, y⟩ O ho hxy
  obtain ⟨P, hp, Q, hq, hpq⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hxy)
  obtain ⟨U, ⟨hu, hx, hc⟩, hup⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hp
  obtain ⟨V, ⟨hv, hy, hd⟩, hvq⟩ := (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp hq
  refine ⟨U ×ˢ V, hu.prod hv, ⟨hx, hy⟩, (prod_mono hup hvq).trans hpq, ?_⟩
  obtain ⟨a, ha, ha'⟩ := (circle_dense x).inter_open_nonempty _ hu ⟨x, hx⟩
  obtain ⟨b, hb, hb'⟩ := (circle_dense y).inter_open_nonempty _ hv ⟨y, hy⟩
  have col (s : Circle) (hs : s ∈ U) (hsx : s ≠ x) :
      {s} ×ˢ V ⊆ (U ×ˢ V) \ {(x, y)} := by
    rintro ⟨z, t⟩ ⟨hz, ht⟩
    change z = s at hz
    subst z
    exact ⟨⟨hs, ht⟩, fun e ↦ hsx (congrArg Prod.fst e)⟩
  have row (t : Circle) (ht : t ∈ V) (hty : t ≠ y) :
      U ×ˢ {t} ⊆ (U ×ˢ V) \ {(x, y)} := by
    rintro ⟨s, z⟩ ⟨hs, hz⟩
    change z = t at hz
    subst z
    exact ⟨⟨hs, ht⟩, fun e ↦ hty (congrArg Prod.snd e)⟩
  apply isPreconnected_of_forall (a, b)
  rintro ⟨s, t⟩ ⟨⟨hs, ht⟩, hst⟩
  by_cases he : s = x
  · have hty : t ≠ y := fun h ↦ hst (Prod.ext he h)
    exact ⟨_, union_subset (col a ha ha') (row t ht hty), Or.inl ⟨rfl, hb⟩, Or.inr ⟨hs, rfl⟩,
      (isPreconnected_singleton.prod hd.2).union (a, t) ⟨rfl, ht⟩ ⟨ha, rfl⟩
        (hc.2.prod isPreconnected_singleton)⟩
  · exact ⟨_, union_subset (row b hb hb') (col s hs he), Or.inl ⟨ha, rfl⟩, Or.inr ⟨rfl, ht⟩,
      (hc.2.prod isPreconnected_singleton).union (s, b) ⟨hs, rfl⟩ ⟨rfl, hb⟩
        (isPreconnected_singleton.prod hd.2)⟩

/-- A fixed sequence of distinct points on one meridian. -/
def mark (k : ℕ) : Circle × Circle :=
  (1, (@Infinite.natEmbedding Circle Circle.infinite) k)

/-- The first n punctures. -/
def holes (n : ℕ) : Set (Circle × Circle) :=
  range (fun i : Fin n ↦ mark i.val)

private theorem holes_finite (n : ℕ) : (holes n).Finite := finite_range _

private theorem holes_card (n : ℕ) : (holes n).ncard = n := by
  have hi : Function.Injective (fun i : Fin n ↦ mark i.val) := fun i j e ↦
    Fin.ext ((@Infinite.natEmbedding Circle Circle.infinite).injective (congrArg Prod.snd e))
  exact (ncard_range_of_injective hi).trans (Nat.card_fin _)

/-- The torus with n punctures. -/
abbrev Torus (n : ℕ) := ↥(holes n)ᶜ

/-- The manifold formed by the countable sum of the punctured tori. -/
abbrev Space := Σ n : ℕ, Torus n

private theorem avoids (n : ℕ) : {1}ᶜ ×ˢ (univ : Set Circle) ⊆ (holes n)ᶜ := by
  rintro _ hx ⟨i, rfl⟩
  exact hx.1 rfl

private theorem dense (n : ℕ) : Dense (holes n)ᶜ :=
  ((circle_dense 1).prod dense_univ).mono (avoids n)

/-- The once-punctured circle times a circle is a dense connected subset of every summand. -/
theorem connected (n : ℕ) : ConnectedSpace (Torus n) := by
  apply isConnected_iff_connectedSpace.mp
  have hs := (_root_.Circle.isPathConnected_compl_singleton 1).isConnected.prod
    (isConnected_univ (α := Circle))
  apply hs.subset_closure (avoids n)
  exact fun _ _ ↦ ((circle_dense 1).prod dense_univ) _

/-- The compactification by finitely many punctures distinguishes the summands. -/
theorem distinguish {m n : ℕ} (h : Torus m ≃ₜ Torus n) : m = n := by
  have he := card_eq (holes_finite m) (holes_finite n) (dense m) (dense n) torus_basis torus_basis h
  rwa [holes_card, holes_card] at he

/-- The sum is a Hausdorff second-countable two-manifold. -/
theorem manifold : LocalModels.Manifold false Space := by
  refine ⟨⟨2, ?_⟩, inferInstance, inferInstance⟩
  rintro ⟨n, z⟩
  have h := ((LocalModels.circle.out z.val.1).prod (LocalModels.circle.out z.val.2)).change
    _root_.Homeomorph.finTwoArrow.symm
  have ha : LocalModels.At z (Fin 2 → ℝ) :=
    LocalModels.At.pull (holes_finite n).isClosed.isOpen_compl.isOpenEmbedding_subtypeVal h
  exact ha.push IsOpenEmbedding.sigmaMk

private def point (n : ℕ) : Space :=
  ⟨n, (connected n).toNonempty.some⟩

/-- Distinct indices give distinct points. -/
theorem nontrivial : Nontrivial Space :=
  ⟨point 0, point 1, fun e ↦ Nat.zero_ne_one (congrArg Sigma.fst e)⟩

private def component (n : ℕ) : Set Space := range (Sigma.mk n)

private theorem maps_component (h : Space ≃ₜ Space) (x : Space) :
    h '' component x.1 ⊆ component (h x).1 := by
  have := connected x.1
  have hc : IsPreconnected (component x.1) := isPreconnected_range continuous_sigmaMk
  have hm : h x ∈ h '' component x.1 := ⟨x, ⟨x.2, rfl⟩, rfl⟩
  exact ((hc.image h h.continuous.continuousOn).subset_connectedComponent hm).trans
    (isClopen_range_sigmaMk.connectedComponent_subset ⟨(h x).2, rfl⟩)

/-- Every homeomorphism preserves each summand. -/
theorem preserves (h : Space ≃ₜ Space) (x : Space) : x.1 = (h x).1 := by
  have he : h '' component x.1 = component (h x).1 := by
    refine Subset.antisymm (maps_component h x) ?_
    have hs := maps_component h.symm (h x)
    rw [h.symm_apply_apply] at hs
    exact fun y hy ↦ ⟨h.symm y, hs ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩
  have e (n : ℕ) : Torus n ≃ₜ component n := IsEmbedding.sigmaMk.toHomeomorph
  exact distinguish (((e x.1).trans (h.image _)).trans
    ((_root_.Homeomorph.setCongr he).trans (e (h x).1).symm))

/-- A finite set meets only finitely many of the invariant summands. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image Sigma.fst).bddAbove
  obtain ⟨s, hs', u, hu⟩ := he (point (n+1))
  have hm : s.1 ≤ n := hn ⟨s, hs', rfl⟩
  rw [preserves u s, hu] at hm
  exact Nat.not_succ_le_self n hm

end TopologyByExample.PuncturedTori
