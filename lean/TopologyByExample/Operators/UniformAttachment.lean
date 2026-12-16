/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformAttachment
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CountablyMetacompactProducts
public import TopologyByExample.Theorems.SmallClasses

/-!
# Uniform ultrafilter attachment

A countably incomplete ultrafilter preserves countable metacompactness for every
choice of the marked subset. For the unary operation we mark the entire space
and fix the uniform ultrafilter on the product of the first uncountable ordinal
and the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace UltrafilterAttachment

variable {A : Type*} {D : Type*} [TopologicalSpace D] {F : Ultrafilter A} {K : Set D}

/-- A natural-valued function tending to infinity along the ultrafilter lets one
extend open envelopes from the closed base without a separation hypothesis. -/
theorem countablyMetacompact_iff (g : A → ℕ) (hg : ∀ n, {a | n ≤ g a} ∈ F) :
    CountablyMetacompactSpace (UltrafilterAttachment F K) ↔ CountablyMetacompactSpace D := by
  constructor
  · intro _
    exact (isClosedEmbedding_base (F := F) (K := K)).countablyMetacompactSpace
  intro _
  apply countablyMetacompactSpace_of_open_envelopes
  intro C hc hm he
  obtain ⟨V, hv, hcv, hev⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ base ⁻¹' C n) (fun n ↦ (hc n).preimage isClosedEmbedding_base.continuous)
    (fun _ _ h ↦ preimage_mono (hm h)) (by rw [← preimage_iInter, he, preimage_empty])
  let U (n : ℕ) : Set (UltrafilterAttachment F K) :=
    {x | Sum.elim (fun a ↦ core a ∈ C n ∨ n ≤ g a) (fun d ↦ d ∈ V n) x}
  refine ⟨U, fun n ↦ ⟨hv n, fun _ _ _ ↦ mem_of_superset (hg n)
    (fun _ h ↦ Or.inr h)⟩, ?_, ?_⟩
  · rintro n (a | d) hx
    · exact Or.inl hx
    · exact hcv n hx
  apply eq_empty_of_forall_notMem
  rintro (a | d) hx
  · have hh : core a ∈ ⋂ n, C n := by
      refine mem_iInter.mpr fun n ↦ ?_
      let m := max n (g a + 1)
      have h : core a ∈ C m ∨ m ≤ g a := mem_iInter.mp hx m
      exact hm (le_max_left n _) (h.resolve_right (not_le.mpr
        (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right n _))))
    rw [he] at hh
    exact hh
  · have hh : d ∈ ⋂ n, V n := mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
    rw [hev] at hh
    exact hh

/-- Missing a nonempty clopen set leaves it clopen in the attachment. -/
theorem connected_iff :
    PreconnectedSpace (UltrafilterAttachment F K) ↔
      ∀ S : Set D, IsClopen S → S.Nonempty → (S ∩ K).Nonempty := by
  refine ⟨fun h S hs hn ↦ ?_, preconnected_of_hits⟩
  by_contra hmiss
  let e : D → UltrafilterAttachment F K := base
  have hc : IsClopen (e '' S) := by
    refine ⟨isClosedEmbedding_base.isClosedMap _ hs.isClosed, ?_⟩
    apply isOpen_iff.mpr
    refine ⟨?_, ?_⟩
    · rw [show base ⁻¹' (e '' S) = S from
        preimage_image_eq _ (show Function.Injective e from Sum.inr_injective)]
      exact hs.isOpen
    · rintro _ ⟨d, hd, rfl⟩ hm
      exact (hmiss ⟨d, hd, hm⟩).elim
  have hall := (preconnectedSpace_iff_clopen.mp h _ hc).resolve_left (hn.image e).ne_empty
  obtain ⟨a, _⟩ := F.nonempty_of_mem univ_mem
  obtain ⟨_, _, he⟩ := (show core a ∈ e '' S from hall.symm ▸ mem_univ _)
  exact Sum.inr_ne_inl he

/-- With at least two core points, biconnectedness also requires total disconnectedness
of the base. -/
theorem biconnected_iff [Nontrivial A] :
    BiconnectedSpace (UltrafilterAttachment F K) ↔ TotallyDisconnectedSpace D ∧
      ∀ S : Set D, IsClopen S → S.Nonempty → (S ∩ K).Nonempty := by
  constructor
  · intro h
    refine ⟨?_, connected_iff.mp h.toPreconnectedSpace⟩
    let f : A → UltrafilterAttachment F K := core
    have connected : IsPreconnected (range f) := by
      rintro U V hu hv _ ⟨_, ⟨a, rfl⟩, ha⟩ ⟨_, ⟨b, rfl⟩, hb⟩
      obtain ⟨x, hx⟩ := F.nonempty_of_mem
        (inter_mem (hu.2 (f a) ha trivial) (hv.2 (f b) hb trivial))
      exact ⟨f x, mem_range_self _, hx⟩
    have nondegenerate : ¬ (range f).Subsingleton := by
      obtain ⟨a, b, hab⟩ := exists_pair_ne A
      exact fun h ↦ hab (Sum.inl.inj (h (mem_range_self a) (mem_range_self b)))
    refine ⟨fun S _ hs ↦ ?_⟩
    let e : D → UltrafilterAttachment F K := base
    have he : IsPreconnected (e '' S) := hs.image e isClosedEmbedding_base.continuous.continuousOn
    have hd : Disjoint (e '' S) (range f) := by
      apply disjoint_left.mpr
      rintro _ ⟨d, _, rfl⟩ ⟨a, ha⟩
      exact Sum.inl_ne_inr ha
    have h := (BiconnectedSpace.subsingleton_or_subsingleton he connected hd).resolve_right
      nondegenerate
    exact fun _ hx _ hy ↦ Sum.inr.inj (h (mem_image_of_mem e hx) (mem_image_of_mem e hy))
  · rintro ⟨_, hits⟩
    exact biconnectedSpace hits

/-- All nonempty opens have large trace if every point of the base is marked. -/
theorem hyperconnected (F : Ultrafilter A) (D : Type*) [TopologicalSpace D] :
    PreirreducibleSpace (UltrafilterAttachment F (univ : Set D)) where
  isPreirreducible_univ U V hu hv hU hV := by
    rw [univ_inter] at hU hV ⊢
    have allMarked (x : UltrafilterAttachment F (univ : Set D)) : marked x := by
      cases x <;> trivial
    obtain ⟨u, hu'⟩ := hU
    obtain ⟨v, hv'⟩ := hV
    obtain ⟨a, ha⟩ := F.nonempty_of_mem
      (inter_mem (hu.2 u hu' (allMarked u)) (hv.2 v hv' (allMarked v)))
    exact ⟨core a, ha⟩

end UltrafilterAttachment

/-- The uniform ultrafilter attachment with the entire base marked. -/
abbrev UniformAttachment (D : Type*) :=
  UltrafilterAttachment UniformUltrafilterOmegaOne.ultra (univ : Set D)

namespace UniformAttachment

open UltrafilterAttachment UniformUltrafilterOmegaOne

variable {D : Type*} [TopologicalSpace D]

/-- With all points marked, the space is hyperconnected. -/
theorem hyperconnected : PreirreducibleSpace (UniformAttachment D) :=
  UltrafilterAttachment.hyperconnected ultra D

/-- The core survives every countable deletion. -/
theorem no_countable_dispersion : ¬ HasCountableDispersionSet (UniformAttachment D) :=
  not_hasCountableDispersionSet

/-- Countable metacompactness is equivalent to that of the base. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (UniformAttachment D) ↔ CountablyMetacompactSpace D :=
  UltrafilterAttachment.countablyMetacompact_iff (fun a ↦ a.2) tail_mem_ultra

/-- A nondegenerate connected subset in the base would be disjoint from the core. -/
theorem biconnected_iff :
    BiconnectedSpace (UniformAttachment D) ↔ TotallyDisconnectedSpace D := by
  rw [UltrafilterAttachment.biconnected_iff]
  exact ⟨And.left, fun h ↦ ⟨h, fun S _ hn ↦ by rwa [inter_univ]⟩⟩

/-- The core singletons are closed, and the base is closed. -/
theorem t1_iff : T1Space (UniformAttachment D) ↔ T1Space D := by
  constructor
  · intro _
    exact (isClosedEmbedding_base (F := ultra) (K := (univ : Set D))).isEmbedding.t1Space
  intro _
  constructor
  rintro (a | d)
  · rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ _ _ ↦ mem_ultra_of_countable_compl ?_⟩
    · have h : base ⁻¹' ({core a}ᶜ : Set (UniformAttachment D)) = univ :=
        eq_univ_of_forall fun _ h ↦ Sum.inr_ne_inl h
      rw [show Sum.inl a = (core a : UniformAttachment D) from rfl, h]
      exact isOpen_univ
    · rw [preimage_compl, compl_compl]
      exact (countable_singleton _).preimage Sum.inl_injective
  · change IsClosed ({base d} : Set (UniformAttachment D))
    simpa only [image_singleton] using
      (isClosedEmbedding_base (F := ultra) (K := (univ : Set D))).isClosedMap
        {d} isClosed_singleton

/-- Collapse the base to a chosen point of the core. -/
def project (p : UniformUltrafilterOmegaOne) : UniformAttachment D → UniformUltrafilterOmegaOne :=
  Sum.elim id (fun _ ↦ p)

/-- Inverse images of open sets have either empty or full trace on the base. -/
theorem continuous_project (p : UniformUltrafilterOmegaOne) :
    Continuous (project (D := D) p) := by
  refine continuous_def.mpr fun U hu ↦ ⟨?_, ?_⟩
  · exact hu.preimage (continuous_const (X := D) (y := p))
  · intro x hx _
    exact mem_ultra_of_isOpen hu ⟨project p x, hx⟩

omit [TopologicalSpace D] in
/-- The projection fixes the whole core. -/
theorem surjective_project (p : UniformUltrafilterOmegaOne) :
    Function.Surjective (project (D := D) p) := fun a ↦ ⟨core a, rfl⟩

/-- The core is a nonseparable continuous image. -/
theorem not_separable : ¬ SeparableSpace (UniformAttachment D) := by
  intro _
  let p : UniformUltrafilterOmegaOne := (⊥, 0)
  exact not_separableSpace ((surjective_project (D := D) p).denseRange.separableSpace
    (continuous_project p))

/-- The core is a non-Lindelöf continuous image. -/
theorem not_lindelof : ¬ LindelofSpace (UniformAttachment D) := by
  intro _
  let p : UniformUltrafilterOmegaOne := (⊥, 0)
  exact not_lindelofSpace (LindelofSpace.of_continuous_surjective
    (continuous_project (D := D) p) (surjective_project p))

/-- Every compact subset meets the core in a finite set. -/
theorem anticompact_iff : AnticompactSpace (UniformAttachment D) ↔ AnticompactSpace D := by
  have he := isClosedEmbedding_base (F := ultra) (K := (univ : Set D))
  constructor
  · intro h
    exact ⟨fun S hs ↦ (h.finite_of_isCompact _ (hs.image he.continuous)).of_finite_image
      he.injective.injOn⟩
  intro h
  refine ⟨fun S hs ↦ ?_⟩
  let p : UniformUltrafilterOmegaOne := (⊥, 0)
  have h₁ := anticompactSpace _ (hs.image (continuous_project p))
  have h₂ := h.finite_of_isCompact _ (he.isCompact_preimage hs)
  refine ((h₁.image (core (K := (univ : Set D)) (F := ultra))).union
    (h₂.image (base (F := ultra) (K := (univ : Set D))))).subset ?_
  rintro (a | d) hx
  · exact Or.inl ⟨a, ⟨core a, hx, rfl⟩, rfl⟩
  · exact Or.inr ⟨d, hx, rfl⟩

/-- The size of the closed copy bounds the cardinality of the base. -/
theorem cardinality_bound (h : Cardinal.mk (UniformAttachment D) ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk D ≤ 2 ^ Cardinal.continuum :=
  (Cardinal.mk_le_of_injective
    (isClosedEmbedding_base (F := ultra) (K := (univ : Set D))).injective).trans h

end UniformAttachment
end TopologyByExample
