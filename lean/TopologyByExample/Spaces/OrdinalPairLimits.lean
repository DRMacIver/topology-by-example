/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPairTopology
public import TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# Sequential traces on the two ordinal sources

No infinite sequence of distinct points reaches the endpoint. At an
ordinary point a countable family of unions of neighbourhoods on the
two sources absorbs all convergent sets. This suffices for α₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology Cardinal

namespace TopologyByExample.OrdinalPair

noncomputable section


open OrdinalGrid (Label label ordinal_limits)

private theorem finite_on_block {A : Set OmegaOne} {S : Set Space} {x : Space}
    (h : Alpha.Converges x S) (ha : OrdinalGrid.OrdinalBlock A) (hx : x ∉ base '' A) :
    (A ∩ base ⁻¹' S).Finite := by
  have hc := h _ ((block_closed ha).isOpen_compl.mem_nhds hx)
  refine (hc.preimage base_inj.injOn).subset fun a ha' ↦ ?_
  exact ⟨ha'.2, fun hn ↦ hn (mem_image_of_mem _ ha'.1)⟩

/-- There are no infinite converging sets at the endpoint. -/
theorem finite_at_top {S : Set Space} (h : Alpha.Converges top S) : S.Finite := by
  have hf : (base ⁻¹' S).Finite := by
    by_contra hi
    obtain ⟨A, ha, hi', -⟩ := ordinal_limits _ hi
    refine hi' (finite_on_block h ha ?_)
    rintro ⟨a, -, he⟩
    exact top_ne_base _ he.symm
  refine ((hf.image base).insert top).subset ?_
  intro x hx
  rcases cases x with rfl | ⟨a, rfl⟩
  · exact .inl rfl
  · exact .inr ⟨a, hx, rfl⟩

/-- The complement is sequentially closed despite the dense ordinal source. -/
theorem not_sequential : ¬SequentialSpace Space := by
  intro h
  have hs : IsSeqClosed ({top}ᶜ : Set Space) := by
    intro u x hu ht he
    have he' : x = top := he
    subst x
    exact WeakLimits.infinite_range ht (by
      rintro ⟨n, hn⟩
      exact hu n hn) (finite_at_top (WeakLimits.range_converges ht))
  have hc := hs.isClosed.preimage interval_continuous
  have hsub : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆ interval ⁻¹' {top}ᶜ :=
    range_subset_iff.mpr fun a h ↦ top_ne_base a (Eq.symm h)
  exact closure_minimal hsub hc (OnePoint.denseRange_coe OnePoint.infty) rfl

/-- The union of a set in each source, transported to the target. -/
def patch (U : Set OmegaOne) (V : Set Label) : Set Space :=
  base '' (U ∪ label ⁻¹' V)

/-- A converging set at an ordinary point is eventually in each patch. -/
theorem absorbs {a : OmegaOne} {S : Set Space} (h : Alpha.Converges (base a) S)
    {U : Set OmegaOne} {V : Set Label} (hu : U ∈ 𝓝 a) (hv : V ∈ 𝓝 (label a)) :
    (S \ patch U V).Finite := by
  let R := base ⁻¹' (S \ patch U V)
  have hf : R.Finite := by
    by_contra hi
    obtain ⟨A, ha, hi', ht, -⟩ := ordinal_limits R hi
    have hn : base a ∉ base '' A := by
      rw [base_inj.mem_set_image]
      intro hA
      rcases ht hA with h₁ | h₂
      · obtain ⟨b, hb, hr⟩ := mem_closure_iff_nhds.mp h₁ U hu
        exact hr.2 (mem_image_of_mem base (Or.inl hb))
      · obtain ⟨_, hb, b, hr, rfl⟩ := mem_closure_iff_nhds.mp h₂ V hv
        exact hr.2 (mem_image_of_mem base (Or.inr hb))
    exact hi' ((finite_on_block h ha hn).subset fun _ hx ↦ ⟨hx.1, hx.2.1⟩)
  refine ((hf.image base).insert top).subset ?_
  intro x hx
  rcases cases x with rfl | ⟨b, rfl⟩
  · exact .inl rfl
  · exact .inr ⟨b, hx, rfl⟩

/-- The patches also refine every neighbourhood. -/
theorem local_basis (x : Space) :
    ∃ B : ℕ → Set Space, Antitone B ∧
      (∀ S, Alpha.Converges x S → ∀ n, (S \ B n).Finite) ∧
      ∀ U, IsOpen (interval ⁻¹' U) → IsOpen (coded ⁻¹' U) → x ∈ U → ∃ n, B n ⊆ U := by
  rcases cases x with rfl | ⟨a, rfl⟩
  · exact ⟨fun _ ↦ {top}, antitone_const, fun _ h _ ↦ (finite_at_top h).subset sdiff_subset,
      fun _ _ _ hx ↦ ⟨0, singleton_subset_iff.mpr hx⟩⟩
  obtain ⟨U, hu⟩ := (𝓝 a).exists_antitone_basis
  obtain ⟨V, hv⟩ := (𝓝 (label a)).exists_antitone_basis
  refine ⟨fun n ↦ patch (U n) (V n), ?_,
    fun _ h n ↦ absorbs h (hu.mem n) (hv.mem n), ?_⟩
  · intro i j hij
    exact image_mono (union_subset_union (hu.antitone hij) (preimage_mono (hv.antitone hij)))
  intro W hi hc hx
  have hbase : IsOpen (base ⁻¹' W) := hi.preimage OnePoint.continuous_coe
  obtain ⟨m, hm⟩ := hu.mem_iff.mp (hbase.mem_nhds hx)
  obtain ⟨O, ho, ho'⟩ := isOpen_induced_iff.mp hc
  have memO (b : OmegaOne) : label b ∈ O ↔ base b ∈ W := by
    change codes b ∈ Subtype.val ⁻¹' O ↔ _
    rw [ho', mem_preimage, coded_codes]
  obtain ⟨n, hn⟩ := hv.mem_iff.mp (ho.mem_nhds ((memO a).mpr hx))
  refine ⟨max m n, image_subset_iff.mpr ?_⟩
  rintro b (hb | hb)
  · exact hm (hu.antitone (le_max_left _ _) hb)
  · exact (memO b).mp (hn (hv.antitone (le_max_right _ _) hb))

/-- The conclusion also holds for the original two-map final topology.
The extra endpoint tests can be dropped in any combination. -/
theorem intermediate (t : TopologicalSpace Space)
    (hi : @Continuous _ _ _ t interval) (hc : @Continuous _ _ _ t coded)
    (hl : @Continuous Space Space t instTopologicalSpaceSpace id) :
    @Alpha.Space .one Space t := by
  choose B ha hb hr using local_basis
  refine @WeakLimits.alpha_of_absorbs Space t B ha
    (fun x U hu hx ↦ hr x U (hu.preimage hi) (hu.preimage hc) hx) ?_
  intro x S h n
  have h₀ := @Continuous.tendsto Space Space t instTopologicalSpaceSpace id hl x
  exact hb x S (fun U hu ↦ h U (h₀ hu)) n

/-- Countably many converging sets can all be amalgamated up to finite errors. -/
theorem one : Alpha.Space .one Space :=
  intermediate _ interval_continuous coded_continuous continuous_id

end

end TopologyByExample.OrdinalPair
