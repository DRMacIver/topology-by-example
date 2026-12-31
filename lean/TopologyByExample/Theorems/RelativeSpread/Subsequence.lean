/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeSpread.Transversals
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# A subsequence theorem for relatively compact sequences

In a Lindelöf space, a countably generated filter suffices to separate a closed
set from all the limits of an ultrafilter refining it. This gives the refinement
rule for minimal closed transversals. The escape rule follows from failure of
convergence along every subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

universe u

namespace TopologyByExample.RelativeSpread

variable {X : Type u} [TopologicalSpace X] {f : ℕ → X}

namespace Condition

private theorem avoid [LindelofSpace X] (p : Ultrafilter ℕ) (B : Set X) (hb : IsClosed B)
    (hd : ¬ (limits f p ∩ B).Nonempty) :
    ∃ (F : Filter ℕ) (O : Set X), F.IsCountablyGenerated ∧ p.toFilter ≤ F ∧ IsOpen O ∧
      B ⊆ O ∧ ∀ q : Ultrafilter ℕ, q.toFilter ≤ F → limits f q ⊆ Oᶜ := by
  have h (b : B) : ∃ V, IsOpen V ∧ b.val ∈ V ∧ f ⁻¹' V ∉ p := by
    by_contra! hn
    apply hd
    refine ⟨b, ?_, b.property⟩
    intro U hu
    obtain ⟨V, hv, ho, hV⟩ := mem_nhds_iff.mp hu
    exact mem_of_superset (hn V ho hV) (preimage_mono hv)
  choose V ho hv hp using h
  obtain ⟨D, hc, hs⟩ := hb.isLindelof.elim_countable_subcover V ho
    (fun b h ↦ mem_iUnion.mpr ⟨⟨b, h⟩, hv _⟩)
  have : Countable D := hc.to_subtype
  let W (d : D) := (f ⁻¹' V d.val)ᶜ
  let F := ⨅ d, 𝓟 (W d)
  refine ⟨F, ⋃ b ∈ D, V b, inferInstance, le_iInf fun d ↦ le_principal_iff.mpr
    (Ultrafilter.compl_mem_iff_notMem.mpr (hp d.val)), isOpen_biUnion fun b _ ↦ ho b, hs, ?_⟩
  intro q hq x hx he
  obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp he
  have hw : (f ⁻¹' V b)ᶜ ∈ q :=
    le_principal_iff.mp (hq.trans (iInf_le (fun d ↦ 𝓟 (W d)) (⟨b, hb⟩ : D)))
  exact (Ultrafilter.compl_mem_iff_notMem.mp hw) (hx ((ho b).mem_nhds hxb))

variable (hk : ∀ p : Ultrafilter ℕ, IsCompact (limits f p))

include hk in
/-- Minimize after passing to a finer filter and deleting the unwanted closed part. -/
theorem restrict [LindelofSpace X] (c : Condition f) (U : Set X) (hu : IsOpen U)
    (hm : (c.T ∩ U).Nonempty) : ∃ d ≤ c, d.T ⊆ U := by
  obtain ⟨x, hx, hxu⟩ := hm
  have hb := c.hits.1.sdiff hu
  have h : ∃ p : Ultrafilter ℕ, p.toFilter ≤ c.F ∧ ¬ (limits f p ∩ (c.T \ U)).Nonempty := by
    by_contra! hn
    exact (c.min _ sdiff_subset ⟨hb, hn⟩ hx).2 hxu
  obtain ⟨p, hp, hd⟩ := h
  obtain ⟨G, O, hG, hpg, ho, hs, hn⟩ := avoid p _ hb hd
  have : c.F.IsCountablyGenerated := c.cg
  have : (c.F ⊓ G).NeBot := p.neBot.mono (le_inf hp hpg)
  have ht : Transversal f (c.F ⊓ G) (c.T \ O) := by
    refine ⟨c.hits.1.sdiff ho, fun q hq ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := c.hits.2 q (hq.trans inf_le_left)
    exact ⟨y, hy, hy', hn q (hq.trans inf_le_right) hy⟩
  obtain ⟨d, he, hsub⟩ := shrink hk _ (inf_le_left.trans c.tail) ht
  refine ⟨d, ⟨he.le.trans inf_le_left, hsub.trans sdiff_subset⟩, fun y hy ↦ ?_⟩
  by_contra hn
  exact (hsub hy).2 (hs ⟨(hsub hy).1, hn⟩)

include hk in
/-- If no subsequence converges, one can refine away from a neighbourhood of any point. -/
theorem escape (hn : ¬ ∃ (φ : ℕ → ℕ) (x : X), StrictMono φ ∧ Tendsto (f ∘ φ) atTop (𝓝 x))
    (c : Condition f) (x : X) : ∃ U, IsOpen U ∧ x ∈ U ∧ ∃ d ≤ c, ∀ y ∈ d.T, y ∉ U := by
  have : c.F.IsCountablyGenerated := c.cg
  have : c.F.NeBot := c.ne
  have h : ∃ U, IsOpen U ∧ x ∈ U ∧ f ⁻¹' U ∉ c.F := by
    by_contra! h
    have ht : Tendsto f c.F (𝓝 x) := by
      intro U hu
      obtain ⟨V, hv, ho, hV⟩ := mem_nhds_iff.mp hu
      exact mem_of_superset (h V ho hV) (preimage_mono hv)
    obtain ⟨g, hg⟩ := c.F.exists_seq_tendsto
    obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop (hg.mono_right c.tail)
    exact hn ⟨_, x, hm, ht.comp (hg.comp hφ.tendsto_atTop)⟩
  obtain ⟨U, ho, hx, hu⟩ := h
  let G := c.F ⊓ 𝓟 (f ⁻¹' U)ᶜ
  have : G.NeBot := by
    apply inf_principal_neBot_iff.mpr
    intro V hv
    by_contra he
    exact hu (mem_of_superset hv fun y hy ↦ by_contra fun hn ↦ he ⟨y, hy, hn⟩)
  have ht : Transversal f G (c.T \ U) := by
    refine ⟨c.hits.1.sdiff ho, fun q hq ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := c.hits.2 q (hq.trans inf_le_left)
    have hw : (f ⁻¹' U)ᶜ ∈ q := le_principal_iff.mp (hq.trans inf_le_right)
    exact ⟨y, hy, hy', fun h ↦ (Ultrafilter.compl_mem_iff_notMem.mp hw) (hy (ho.mem_nhds h))⟩
  obtain ⟨d, he, hsub⟩ := shrink hk _ (inf_le_left.trans c.tail) ht
  exact ⟨U, ho, hx, d, ⟨he.le.trans inf_le_left, hsub.trans sdiff_subset⟩, fun _ hy ↦
    (hsub hy).2⟩

end Condition

/-- Under PFA, a Lindelöf finite-dimensional space with compact point
closures has convergent subsequences in every relatively compact sequence,
assuming countable spread or assuming countable tightness and the continuum bound. -/
theorem subsequence [LindelofSpace X] [FiniteDimensionalSpace X]
    (hp : SetTheory.PFA)
    (hsmall : CountableSpread X ∨ CountablyTightSpace X ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hw : WayBelowOpen (range f) univ) :
    ∃ (φ : ℕ → ℕ) (x : X), StrictMono φ ∧ Tendsto (f ∘ φ) atTop (𝓝 x) := by
  by_contra hn
  have hk (p : Ultrafilter ℕ) : IsCompact (limits f p) :=
    TailDimension.compact_limits hc (Filter.map f p.toFilter)
  have : Nonempty (Condition f) := Condition.exists_of_wayBelow hk hw
  let C : PfaPseudoradial.Conditions.{u, u} (id : X → X) :=
    { P := Condition f
      pre := inferInstance
      st := Condition.T
      isClosed := fun c ↦ c.hits.1
      nonempty := fun c ↦ (Condition.nonempty hc c).imp fun _ h ↦ h.1
      anti := fun h ↦ h.2
      lower := Condition.lower hk hp
      restrict := Condition.restrict hk
      escape := fun c x _ ↦ Condition.escape hk hn c x }
  exact impossible C hsmall (Condition.nonempty hc) hp

end TopologyByExample.RelativeSpread
