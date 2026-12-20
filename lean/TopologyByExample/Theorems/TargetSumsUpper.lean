/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TargetSums
import all TopologyByExample.Theorems.TargetSums
public import TopologyByExample.Theorems.TargetFamilies
import all TopologyByExample.Theorems.TargetFamilies
import all TopologyByExample.Theorems.CoverGames

/-!
# Scheduled games on upper Vietoris spaces

Change the underlying space of a game without changing the observation relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {k : Kind} {q : Quota} {H : ℕ → ℕ → Prop}

namespace Rule

open Targets

/-- The upper Vietoris correspondence holds also for arbitrary observation relations
and for countable responses. -/
theorem upper (hc : ∀ n, H n n) :
    Rule k q H X ↔ Rule .point q H (Upper {K : Set X | k.target K}) := by
  classical
  let T := {K : Set X | k.target K}
  constructor
  · intro h
    let A (V : Set (Set (Upper T))) :=
      {u ∈ allowed X (k ≠ .point) | ∃ v ∈ V, box T u ⊆ v}
    have refines (V : Set (Set (Upper T))) (hV : Legal .point V) (hne : univ ∉ V) :
        Legal k (A V) := by
      have cov (K : Upper T) : ∃ u ∈ A V, K.val ⊆ u := by
        obtain ⟨v, hv, hK⟩ := pick K V hV
        obtain ⟨u, hu, hku, hs⟩ := hV.2.1 _ hv K hK
        refine ⟨u, ⟨⟨hu, fun _ he ↦ ?_⟩, v, hv, hs⟩, hku⟩
        subst u
        exact hne ((eq_univ_of_forall fun _ ↦ hs (subset_univ _)) ▸ hv)
      refine ⟨?_, fun _ h ↦ h.1.1, fun h e ↦ e.1.2 h rfl, fun K hk ↦ cov ⟨K, hk⟩⟩
      obtain ⟨v, hv⟩ := hV.1
      obtain ⟨K, -⟩ := nonempty_compl.mpr (show v ≠ univ from fun he ↦ hne (he ▸ hv))
      obtain ⟨u, hu, -⟩ := cov K
      exact ⟨u, hu⟩
    by_cases hx : ∃ U : Set (Set X), Legal k U
    · obtain ⟨U, hU⟩ := hx
      choose! g hg he using fun V u (hu : u ∈ A V) ↦ hu.2
      refine h.transfer hc A g (fun V hV ↦ ?_) (fun _ _ _ hu ↦ hg _ _ hu) ?_
      · by_cases htop : univ ∈ V
        · have hs : U ⊆ A V := fun u hu ↦
            ⟨⟨hU.2.1 _ hu, fun hk he ↦ hU.2.2.1 hk (he ▸ hu)⟩, univ, htop, subset_univ _⟩
          refine ⟨hU.1.mono hs, fun _ h ↦ h.1.1, fun h e ↦ e.1.2 h rfl, fun K hk ↦ ?_⟩
          obtain ⟨u, hu, hs'⟩ := hU.2.2.2 K hk
          exact ⟨u, hs hu, hs'⟩
        exact refines V hV htop
      rintro _ ⟨K, rfl⟩
      exact ⟨K.val, K.mem, fun _ _ _ hu hs ↦ singleton_subset_iff.mpr (he _ _ hu hs)⟩
    refine ⟨fun _ _ ↦ {univ}, fun _ _ _ _ ↦ rfl, fun V hV ↦ ⟨fun n ↦
      ⟨singleton_subset_iff.mpr ?_, q.singleton _⟩, fun K _ ↦
        ⟨univ, mem_iUnion.mpr ⟨0, mem_singleton _⟩, subset_univ _⟩⟩⟩
    exact by_contra fun hn ↦ hx ⟨_, refines _ (hV n) hn⟩
  intro h
  choose! g hg he using fun U v (hv : v ∈ box T '' U) ↦ hv
  refine h.transfer hc (Set.image (box T)) g (fun U hU ↦ ?_)
    (fun _ _ _ hv ↦ hg _ _ hv) (fun K hk ↦ ?_)
  · refine ⟨hU.1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact isOpen_box (hU.2.1 _ hu)
    rintro _ ⟨K, rfl⟩
    obtain ⟨u, hu, hs⟩ := hU.2.2.2 K.val K.mem
    exact ⟨_, mem_image_of_mem _ hu, singleton_subset_iff.mpr hs⟩
  refine ⟨{⟨K, hk⟩}, ⟨_, rfl⟩, fun U _ v hv hs ↦ ?_⟩
  change (⟨K, hk⟩ : Upper T) ∈ box T (g U v)
  rw [he _ _ hv]
  exact hs rfl

end Rule

open Targets Topology

namespace Targets

/-- The upper Vietoris space for a standard kind of target. -/
abbrev Space (k : Kind) (X : Type*) [TopologicalSpace X] :=
  Upper {K : Set X | k.target K}

private theorem space_ext {K L : Space k X} (h : K.val = L.val) : K = L := by
  cases K
  cases L
  cases h
  rfl

/-- All standard targets are compact. -/
theorem compact (K : Space k X) : IsCompact K.val := by
  cases k with
  | point =>
    obtain ⟨x, hx⟩ := K.mem
    rw [hx]
    exact isCompact_singleton
  | omega => exact Set.Finite.isCompact K.mem
  | compact => exact K.mem

/-- Adding a point preserves both finite and compact targets. -/
theorem insert (hk : k ≠ .point) (K : Space k X) (x : X) :
    k.target (Insert.insert x K.val) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact Set.Finite.insert _ K.mem
  | compact => exact (compact K).insert _

/-- Both non-point families contain the empty target. -/
theorem empty (hk : k ≠ .point) : k.target (∅ : Set X) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact finite_empty
  | compact => exact isCompact_empty

/-- Union in a finite or compact target family. -/
theorem union (hk : k ≠ .point) {K L : Set X} (hK : k.target K) (hL : k.target L) :
    k.target (K ∪ L) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact Set.Finite.union hK hL
  | compact => exact IsCompact.union hK hL

private theorem preimage {f : X → Y} (hk : k ≠ .point) (hf : IsClosedEmbedding f)
    (K : Space k Y) : k.target (f ⁻¹' K.val) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact Set.Finite.preimage hf.injective.injOn K.mem
  | compact => exact hf.isCompact_preimage (compact K)

private theorem image {f : X → Y} (hf : Continuous f) (K : Space k X) :
    k.target (f '' K.val) := by
  cases k with
  | point =>
    obtain ⟨x, hx⟩ := K.mem
    exact ⟨f x, by rw [hx, image_singleton]⟩
  | omega => exact Set.Finite.image _ K.mem
  | compact => exact (compact K).image hf

private theorem continuous_iff {f : Y → Space k X} :
    Continuous f ↔ ∀ U : Set X, IsOpen U → IsOpen {y | (f y).val ⊆ U} := by
  refine ⟨fun h _ hu ↦ (isOpen_box hu).preimage h, fun h ↦ continuous_def.mpr ?_⟩
  intro W hW
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨U, hu, hs, ht⟩ := hW (f y) hy
  exact ⟨_, (fun _ hz ↦ ht hz), h _ hu, hs⟩

private theorem continuous_image {f : X → Y} (hf : Continuous f) :
    Continuous (fun K : Space k X ↦ (⟨_, image hf K⟩ : Space k Y)) := by
  refine continuous_iff.mpr (fun U hu ↦ ?_)
  simp only [image_subset_iff]
  exact isOpen_box (hu.preimage hf)

private def splitSum (hk : k ≠ .point) (K : Space k (X ⊕ Y)) : Space k X × Space k Y :=
  (⟨_, preimage hk IsClosedEmbedding.inl K⟩, ⟨_, preimage hk IsClosedEmbedding.inr K⟩)

private def joinSum (hk : k ≠ .point) (p : Space k X × Space k Y) : Space k (X ⊕ Y) :=
  ⟨_, union hk (image continuous_inl p.1) (image continuous_inr p.2)⟩

open Sum in
/-- Restriction to the summands is an upper Vietoris homeomorphism. The two
empty traces are retained, so this also holds for an empty summand. -/
def sumHomeomorph (hk : k ≠ .point) :
    Space k (X ⊕ Y) ≃ₜ Space k X × Space k Y where
  toFun := splitSum hk
  invFun := joinSum hk
  left_inv K := by
    apply space_ext
    ext z
    cases z <;> simp [splitSum, joinSum]
  right_inv p := by
    apply Prod.ext <;> apply space_ext <;> ext z <;> simp [splitSum, joinSum]
  continuous_toFun := by
    apply Continuous.prodMk
    · refine continuous_iff.mpr fun U hU ↦ ?_
      have he : {K : Space k (X ⊕ Y) | ((splitSum hk K).1).val ⊆ U} =
          box _ (inl '' U ∪ range inr) := by
        ext K
        change (inl ⁻¹' K.val ⊆ U) ↔ K.val ⊆ inl '' U ∪ range inr
        constructor
        · rintro h (x | y) hz
          · exact Or.inl (mem_image_of_mem _ (h hz))
          exact Or.inr (mem_range_self _)
        intro h x hx
        simpa using h (show inl x ∈ K.val from hx)
      change IsOpen {K : Space k (X ⊕ Y) | (splitSum hk K).1.val ⊆ U}
      rw [he]
      exact isOpen_box ((isOpenMap_inl U hU).union isOpen_range_inr)
    refine continuous_iff.mpr fun V hV ↦ ?_
    have he : {K : Space k (X ⊕ Y) | ((splitSum hk K).2).val ⊆ V} =
        box _ (range inl ∪ inr '' V) := by
      ext K
      change (inr ⁻¹' K.val ⊆ V) ↔ K.val ⊆ range inl ∪ inr '' V
      constructor
      · rintro h (x | y) hz
        · exact Or.inl (mem_range_self _)
        exact Or.inr (mem_image_of_mem _ (h hz))
      intro h y hy
      simpa using h (show inr y ∈ K.val from hy)
    change IsOpen {K : Space k (X ⊕ Y) | (splitSum hk K).2.val ⊆ V}
    rw [he]
    exact isOpen_box (isOpen_range_inl.union (isOpenMap_inr V hV))
  continuous_invFun := by
    refine continuous_iff.mpr fun W hW ↦ ?_
    simp only [joinSum, union_subset_iff, image_subset_iff]
    exact (isOpen_box (hW.preimage continuous_inl)).prod
      (isOpen_box (hW.preimage continuous_inr))

/-- Every finite or compact rectangle is a target of the same kind. -/
theorem rect (K : Space k X) (L : Space k Y) : k.target (K.val ×ˢ L.val) := by
  cases k with
  | point =>
    obtain ⟨x, hx⟩ := K.mem
    obtain ⟨y, hy⟩ := L.mem
    exact ⟨(x, y), by rw [hx, hy, singleton_prod_singleton]⟩
  | omega => exact Set.Finite.prod K.mem L.mem
  | compact => exact (compact K).prod (compact L)

/-- Forming rectangles is continuous in the upper Vietoris topologies. -/
theorem continuous_rect :
    Continuous (fun p : Space k X × Space k Y ↦ (⟨_, rect p.1 p.2⟩ : Space k (X × Y))) := by
  refine continuous_iff.mpr (fun W hW ↦ isOpen_prod_iff.mpr fun K L h ↦ ?_)
  obtain ⟨U, V, hu, hv, hs, ht, hw⟩ := generalized_tube_lemma (compact K) (compact L) hW h
  exact ⟨_, _, isOpen_box hu, isOpen_box hv, hs, ht, fun _ hz ↦
    (Set.prod_mono hz.1 hz.2).trans hw⟩

/-- Taking rectangles sends a rule on the pair of hyperspaces to the
hyperspace of the product. No nonemptiness hypothesis is needed. -/
theorem of_rect (hc : ∀ n, H n n) (h : Rule .point q H (Space k X × Space k Y)) :
    Rule .point q H (Space k (X × Y)) := by
  refine h.map hc continuous_rect fun K ↦
    ⟨(⟨_, image continuous_fst K⟩, ⟨_, image continuous_snd K⟩), fun W hW hk ↦ ?_⟩
  obtain ⟨U, -, hs, ht⟩ := hW _ hk
  exact ht (fun _ hx ↦ hs ⟨mem_image_of_mem _ hx, mem_image_of_mem _ hx⟩)

private theorem pad {Z : Type*} [TopologicalSpace Z] [Nonempty Z] (K : Space k Z) :
    ∃ L : Space k Z, K.val ⊆ L.val ∧ L.val.Nonempty := by
  by_cases hk : k = .point
  · subst k
    obtain ⟨x, hx⟩ := K.mem
    exact ⟨K, subset_rfl, x, hx.symm ▸ mem_singleton _⟩
  let x := Classical.arbitrary Z
  exact ⟨⟨_, insert hk K x⟩, subset_insert _ _, x, mem_insert _ _⟩

/-- The projections of targets need not give all pairs, because the two
projections of the empty set are both empty. The image is nevertheless cofinal. -/
theorem to_rect [Nonempty X] [Nonempty Y] (hc : ∀ n, H n n)
    (h : Rule .point q H (Space k (X × Y))) : Rule .point q H (Space k X × Space k Y) := by
  refine h.map hc ((continuous_image continuous_fst).prodMk (continuous_image continuous_snd))
    (fun p ↦ ?_)
  obtain ⟨K, hk, x, hx⟩ := pad p.1
  obtain ⟨L, hl, y, hy⟩ := pad p.2
  refine ⟨⟨_, rect K L⟩, fun W hW hw ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hW _ _ hw
  obtain ⟨A, -, ha, hb⟩ := hu _ hU
  obtain ⟨B, -, hc', hd⟩ := hv _ hV
  exact hs ⟨hb (fun a h ↦ ha ⟨(a, y), ⟨hk h, hy⟩, rfl⟩),
    hd (fun b h ↦ hc' ⟨(x, b), ⟨hx, hl h⟩, rfl⟩)⟩

end Targets

namespace Rule

/-- A finite or compact target game on a sum is the point game on the product
of the two upper Vietoris spaces. -/
theorem sum (hk : k ≠ .point) (hc : ∀ n, H n n) :
    Rule k q H (X ⊕ Y) ↔ Rule .point q H (Space k X × Space k Y) := by
  let e := sumHomeomorph (X := X) (Y := Y) hk
  rw [upper hc]
  exact ⟨fun h ↦ h.surj hc e.continuous e.surjective,
    fun h ↦ h.surj hc e.symm.continuous e.symm.surjective⟩

/-- Point, finite and compact targets in a product have the same rules as
points of the two upper spaces taken in pairs. -/
theorem prod [Nonempty X] [Nonempty Y] (hc : ∀ n, H n n) :
    Rule k q H (X × Y) ↔ Rule .point q H (Space k X × Space k Y) := by
  rw [upper hc]
  exact ⟨to_rect hc, of_rect hc⟩

/-- Sums and products of two inhabited spaces give exactly the same
finite-target and compact-target games, even for prescribed observations. -/
theorem sum_iff_prod [Nonempty X] [Nonempty Y] (hk : k ≠ .point) (hc : ∀ n, H n n) :
    Rule k q H (X ⊕ Y) ↔ Rule k q H (X × Y) :=
  (sum hk hc).trans (prod hc).symm

end Rule

end TopologyByExample.CoverGames
