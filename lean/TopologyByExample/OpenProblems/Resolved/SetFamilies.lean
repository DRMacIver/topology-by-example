/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic

/-!
# Continuous families of subcontinua

We call a family of sets continuous on a set of parameters if it is continuous for the Vietoris
topology. A family with a closed graph is upper semicontinuous, and it is lower semicontinuous if
its points can be followed continuously. Unions of continuous families are continuous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SineLoop

open Hyperspaces

variable {P Q X : Type*} [TopologicalSpace P] [TopologicalSpace Q] [TopologicalSpace X]

/-- A family of sets which is continuous on a set of parameters. -/
@[expose] public def Fam (S : Set P) (F : P → Set X) : Prop :=
  ∀ u ∈ S, ∀ O : Set X, IsOpen O → (F u ⊆ O → ∀ᶠ v in 𝓝[S] u, F v ⊆ O) ∧
    ((F u ∩ O).Nonempty → ∀ᶠ v in 𝓝[S] u, (F v ∩ O).Nonempty)

public theorem Fam.union {S : Set P} {F G : P → Set X} (hF : Fam S F) (hG : Fam S G) :
    Fam S fun u ↦ F u ∪ G u := by
  refine fun u hu O hO ↦ ⟨fun h ↦ ?_, ?_⟩
  · filter_upwards [(hF u hu O hO).1 (subset_union_left.trans h),
      (hG u hu O hO).1 (subset_union_right.trans h)] with v h1 h2 using union_subset h1 h2
  · rintro ⟨x, hx | hx, hxO⟩
    · filter_upwards [(hF u hu O hO).2 ⟨x, hx, hxO⟩] with v ⟨y, hy, hyO⟩ using ⟨y, Or.inl hy, hyO⟩
    · filter_upwards [(hG u hu O hO).2 ⟨x, hx, hxO⟩] with v ⟨y, hy, hyO⟩ using ⟨y, Or.inr hy, hyO⟩

public theorem Fam.comp {S : Set P} {S' : Set Q} {F : P → Set X} (hF : Fam S F) {g : Q → P}
    (hg : ContinuousOn g S') (hm : MapsTo g S' S) : Fam S' (F ∘ g) := by
  intro u hu O hO
  have h1 : Tendsto g (𝓝[S'] u) (𝓝[S] (g u)) := (hg u hu).tendsto_nhdsWithin hm
  exact ⟨fun h ↦ h1.eventually ((hF _ (hm hu) O hO).1 h),
    fun h ↦ h1.eventually ((hF _ (hm hu) O hO).2 h)⟩

/-- A family with a closed graph in which the points can be followed is continuous. -/
public theorem fam_of_graph [CompactSpace X] {S : Set P} {F : P → Set X}
    (hF : IsClosed {p : P × X | p.2 ∈ F p.1})
    (h : ∀ u ∈ S, ∀ O : Set X, IsOpen O → (F u ∩ O).Nonempty →
      ∃ s : P → X, ContinuousWithinAt s S u ∧ s u ∈ O ∧ ∀ᶠ v in 𝓝[S] u, s v ∈ F v) :
    Fam S F := by
  refine fun u hu O hO ↦ ⟨fun h1 ↦ mem_nhdsWithin_of_mem_nhds ?_, fun h1 ↦ ?_⟩
  · have h2 : IsClosed (Prod.fst '' ({p : P × X | p.2 ∈ F p.1} ∩ Prod.snd ⁻¹' Oᶜ)) :=
      isClosedMap_fst_of_compactSpace _ (hF.inter (hO.isClosed_compl.preimage continuous_snd))
    refine mem_of_superset (h2.isOpen_compl.mem_nhds ?_) fun v hv x hx ↦ by_contra fun hn ↦
      hv ⟨(v, x), ⟨hx, hn⟩, rfl⟩
    rintro ⟨⟨v, x⟩, ⟨h3, h4⟩, rfl⟩
    exact h4 (h1 h3)
  · obtain ⟨s, hs, hsO, hsF⟩ := h u hu O hO h1
    filter_upwards [hsF, hs (hO.mem_nhds hsO)] with v h2 h3 using ⟨s v, h2, h3⟩

/-- The subcontinuum with a given set of points; an arbitrary one if there is none. -/
public noncomputable def mkC [Nonempty X] [T1Space X] (K : Set X) : SubcontinuumHyperspace X :=
  open Classical in
  if h : IsClosed K ∧ IsConnected K then ⟨⟨K, h.1, h.2.nonempty⟩, h.2⟩
  else ⟨⟨{Classical.arbitrary X}, isClosed_singleton, singleton_nonempty _⟩, isConnected_singleton⟩

public theorem mkC_val [Nonempty X] [T1Space X] {K : Set X} (h : IsClosed K) (h' : IsConnected K) :
    (mkC K).val.val = K := by
  have h1 : mkC K = ⟨⟨K, h, h'.nonempty⟩, h'⟩ := dite_eq_left ⟨h, h'⟩
  rw [h1]

public theorem ext_val {K L : SubcontinuumHyperspace X} (h : K.val.val = L.val.val) : K = L :=
  Subtype.ext (Subtype.ext h)

public theorem mkC_self [Nonempty X] [T1Space X] (K : SubcontinuumHyperspace X) :
    mkC K.val.val = K := ext_val (mkC_val K.val.property.1 K.property)

public theorem Fam.continuousOn {S : Set P} {F : P → Set X} (hF : Fam S F)
    {f : P → SubcontinuumHyperspace X} (hf : ∀ u ∈ S, (f u).val.val = F u) : ContinuousOn f S := by
  intro u hu
  refine tendsto_subtype_rng.2 (TopologicalSpace.tendsto_nhds_generateFrom_iff.2 ?_)
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩) h
  · change ∀ᶠ v in 𝓝[S] u, (f v).val.val ⊆ U
    change (f u).val.val ⊆ U at h
    filter_upwards [(hF u hu U hU).1 (hf u hu ▸ h), self_mem_nhdsWithin] with v h1 h2
    rwa [hf v h2]
  · change ∀ᶠ v in 𝓝[S] u, ((f v).val.val ∩ U).Nonempty
    change ((f u).val.val ∩ U).Nonempty at h
    filter_upwards [(hF u hu U hU).2 (hf u hu ▸ h), self_mem_nhdsWithin] with v h1 h2
    rwa [hf v h2]

public theorem Fam.continuousOn_mkC [Nonempty X] [T1Space X] {S : Set P} {F : P → Set X}
    (hF : Fam S F) (hc : ∀ u ∈ S, IsClosed (F u) ∧ IsConnected (F u)) :
    ContinuousOn (fun u ↦ mkC (F u)) S :=
  hF.continuousOn fun u hu ↦ mkC_val (hc u hu).1 (hc u hu).2

end TopologyByExample.OpenProblems.Resolved.SineLoop
