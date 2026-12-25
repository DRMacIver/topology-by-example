/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PerfectFilter
public import TopologyByExample.Axioms.ProperForcingAxiom
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.OpenProblems.Resolved.ThreadProper
import Mathlib.Order.IsNormal
import Mathlib.Topology.Order.IsNormal

/-!
# Copies of the space of countable ordinals under the Proper Forcing Axiom

Let `f : X → ω₁` be a continuous unbounded map on a Hausdorff space such that the preimages of the
initial segments are compact and have countable bases. Under the Proper Forcing Axiom `X` has a
closed unbounded subset on which `f` is injective, and this subset is homeomorphic to `ω₁`. This is
a case of a theorem of Z. Balogh, *On compact Hausdorff spaces of countable tightness*, 1989, and of
D. H. Fremlin. The proof given here uses the partial order of T. Eisworth and P. Nyikos.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThreadPFA

open TopologyByExample.SetTheory

variable {X : Type} [TopologicalSpace X] {f : X → OmegaOne}

/-- Under the Proper Forcing Axiom there is a closed unbounded set on which the map is
injective. -/
theorem exists_thread (hPFA : PFA) [T2Space X] (h : Layered f) :
    ∃ E : Set X, IsClosed E ∧ InjOn f E ∧ Unb f E := by
  obtain ⟨F, hF⟩ := h.exists_big
  let D : OmegaOne → Set (Cond f F) := fun α ↦ {p | ∃ x ∈ p.K, α < f x}
  have hD : ∀ d ∈ range D, IsCofinal d := by
    rintro _ ⟨α, rfl⟩ p
    obtain ⟨q, hq, h1⟩ := p.exists_ge hF h α
    exact ⟨q, h1, hq⟩
  have hc : #(range D) ≤ ℵ₁ :=
    Cardinal.mk_range_le.trans (OrdinalCardinalities.omegaOne).le
  obtain ⟨G, hG, hGD⟩ := pfa_iff_cofinal.1 hPFA (Cond f F) (isProper hF h) (range D) hD hc
  -- the conditions in the filter have the same initial parts
  have key : ∀ p ∈ G, ∀ q ∈ G, ∀ x ∈ p.K, ∀ y ∈ q.K, f y ≤ f x → y ∈ p.K := by
    intro p hp q hq x hx y hy hyx
    obtain ⟨r, -, hpr, hqr⟩ := hG.2.1 p hp q hq
    by_contra h1
    exact not_lt.2 hyx (hpr.2.1 y ⟨hqr.1 hy, h1⟩ x hx)
  refine ⟨⋃ p ∈ G, p.K, isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_), ?_, fun α ↦ ?_⟩
  · obtain ⟨p, hp, x, hx, hyx⟩ := hGD _ ⟨f y, rfl⟩
    have h1 : y ∉ p.K := fun h ↦ hy (mem_iUnion₂.2 ⟨p, hp, h⟩)
    filter_upwards [p.closed.isOpen_compl.mem_nhds h1,
      ((OmegaOne.isOpen_Iic (f y)).preimage h.cont).mem_nhds (le_refl (f y))] with z hz hz' hzE
    obtain ⟨q, hq, hzq⟩ := mem_iUnion₂.1 hzE
    exact hz (key p hp q hq x hx z hzq ((show f z ≤ f y from hz').trans hyx.le))
  · intro x hx y hy hxy
    obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 hx
    obtain ⟨q, hq, hyq⟩ := mem_iUnion₂.1 hy
    exact p.inj hxp (key p hp q hq x hxp y hyq hxy.ge) hxy
  · obtain ⟨p, hp, x, hx, h1⟩ := hGD _ ⟨α, rfl⟩
    exact ⟨x, mem_iUnion₂.2 ⟨p, hp, hx⟩, h1⟩

/-- A continuous map to the countable ordinals is closed if the preimages of initial segments are
compact. -/
theorem isClosedMap_of_compact {Y : Type} [TopologicalSpace Y] {g : Y → OmegaOne}
    (hg : Continuous g) (hg' : ∀ α, IsCompact (g ⁻¹' Iic α)) : IsClosedMap g := by
  intro C hC
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun α hα ↦ ?_)
  have h1 : IsClosed (g '' (g ⁻¹' Iic α ∩ C)) := (((hg' α).inter_right hC).image hg).isClosed
  have h2 : α ∉ g '' (g ⁻¹' Iic α ∩ C) := fun ⟨y, hy, h⟩ ↦ hα ⟨y, hy.2, h⟩
  filter_upwards [h1.isOpen_compl.mem_nhds h2, (OmegaOne.isOpen_Iic α).mem_nhds (le_refl α)]
    with β hβ hβα
  rintro ⟨y, hy, rfl⟩
  exact hβ ⟨y, ⟨hβα, hy⟩, rfl⟩

/-- A closed unbounded set of countable ordinals is the range of an increasing continuous map. -/
theorem exists_enum {S : Set OmegaOne} (hS : IsClosed S) (hS' : ∀ α, ∃ s ∈ S, α < s) :
    ∃ g : OmegaOne → OmegaOne, StrictMono g ∧ Continuous g ∧ range g = S := by
  have h0 : ∀ (α : OmegaOne) (g : ∀ β < α, OmegaOne), ∃ s, s ∈ S ∧ (∀ β hβ, g β hβ < s) ∧
      ∀ t ∈ S, (∀ β hβ, g β hβ < t) → s ≤ t := by
    intro α g
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (countable_range fun β : Iio α ↦ g β.val β.property)
    obtain ⟨s, hs, hbs⟩ := hS' b
    have hne : {s | s ∈ S ∧ ∀ β hβ, g β hβ < s}.Nonempty :=
      ⟨s, hs, fun β hβ ↦ (hb ⟨⟨β, hβ⟩, rfl⟩).trans_lt hbs⟩
    have h1 := wellFounded_lt.min_mem _ hne
    exact ⟨_, h1.1, h1.2, fun t ht ht' ↦ not_lt.1
      (wellFounded_lt.not_lt_min _ (show t ∈ {s | s ∈ S ∧ ∀ β hβ, g β hβ < s} from ⟨ht, ht'⟩))⟩
  choose next hn1 hn2 hn3 using h0
  let g : OmegaOne → OmegaOne := wellFounded_lt.fix fun α g ↦ next α g
  have hg : ∀ α, g α = next α fun β _ ↦ g β := fun α ↦ wellFounded_lt.fix_eq _ α
  have hmono : StrictMono g := fun β α hβ ↦ by
    rw [hg α]
    exact hn2 α _ β hβ
  have hmem : ∀ α, g α ∈ S := fun α ↦ by
    rw [hg α]
    exact hn1 α _
  have hrange : range g = S := by
    refine (range_subset_iff.2 hmem).antisymm fun s hs ↦ ?_
    have hne : {α | s ≤ g α}.Nonempty := ⟨s, hmono.le_apply⟩
    refine ⟨wellFounded_lt.min _ hne, le_antisymm ?_ (wellFounded_lt.min_mem _ hne)⟩
    rw [hg]
    exact hn3 _ _ s hs fun β hβ ↦ not_le.1 fun h ↦ wellFounded_lt.not_lt_min _ h hβ
  refine ⟨g, hmono, ?_, hrange⟩
  refine (Order.isNormal_iff.2 ⟨hmono, fun a ha b hb ↦ ?_⟩).continuous
  -- the values below a limit converge to a point of the set
  let c : OmegaOne := sSup (g '' Iio a)
  have hne : (g '' Iio a).Nonempty := ha.nonempty_Iio.image g
  have hbd : BddAbove (g '' Iio a) := ⟨g a, by
    rintro _ ⟨d, hd, rfl⟩
    exact (hmono hd).le⟩
  have hc : c ∈ S := hS.closure_subset_iff.2 (by
    rintro _ ⟨d, -, rfl⟩
    exact hmem d) (csSup_mem_closure hne hbd)
  have h1 : g a ≤ c := by
    rw [hg]
    refine hn3 a _ c hc fun β hβ ↦ ?_
    exact (hmono (lt_succ β)).trans_le (le_csSup hbd ⟨_, ha.succ_lt hβ, rfl⟩)
  refine h1.trans (csSup_le hne ?_)
  rintro _ ⟨d, hd, rfl⟩
  exact hb d hd

/-- Under the Proper Forcing Axiom the space contains a closed copy of the space of countable
ordinals. -/
theorem exists_closedEmbedding (hPFA : PFA) [T2Space X] (h : Layered f) :
    ∃ e : OmegaOne → X, IsClosedEmbedding e := by
  obtain ⟨E, hE, hinj, hunb⟩ := exists_thread hPFA h
  have hf : IsClosedMap f := isClosedMap_of_compact h.cont h.compact
  obtain ⟨g, hg, hg', hgE⟩ := exists_enum (hf E hE) fun α ↦
    let ⟨x, hx, h1⟩ := hunb α
    ⟨f x, ⟨x, hx, rfl⟩, h1⟩
  have h1 : ∀ α, ∃ x ∈ E, f x = g α := fun α ↦ hgE.subset (mem_range_self α)
  choose e he he' using h1
  have hgc : IsClosedMap g := isClosedMap_of_compact hg' fun α ↦
    (OmegaOne.isCompact_Iic α).of_isClosed_subset (isClosed_Iic.preimage hg')
      fun β hβ ↦ hg.le_apply.trans hβ
  refine ⟨e, .of_continuous_injective_isClosedMap (continuous_iff_isClosed.2 fun C hC ↦ ?_)
    (fun α β hαβ ↦ hg.injective (by rw [← he', ← he', hαβ])) fun C hC ↦ ?_⟩
  · have h2 : e ⁻¹' C = g ⁻¹' (f '' (C ∩ E)) := by
      ext α
      constructor
      · exact fun hα ↦ ⟨e α, ⟨hα, he α⟩, he' α⟩
      · rintro ⟨x, ⟨hx, hxE⟩, h3⟩
        change e α ∈ C
        rwa [hinj (he α) hxE ((he' α).trans h3.symm)]
    rw [h2]
    exact (hf _ (hC.inter hE)).preimage hg'
  · have h2 : e '' C = E ∩ f ⁻¹' (g '' C) := by
      ext x
      constructor
      · rintro ⟨α, hα, rfl⟩
        exact ⟨he α, α, hα, (he' α).symm⟩
      · rintro ⟨hx, α, hα, h3⟩
        exact ⟨α, hα, hinj (he α) hx ((he' α).trans h3)⟩
    rw [h2]
    exact hE.inter ((hgc C hC).preimage h.cont)

end TopologyByExample.OpenProblems.Resolved.ThreadPFA
