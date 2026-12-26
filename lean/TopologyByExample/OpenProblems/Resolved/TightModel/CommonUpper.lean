/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LocalUpper

/-!
# One bound valid on a whole cone

Choose an accepted upper set at each node of the common level.
Interpolate between the given family and those countably many upper
sets. The interpolant belongs to the ideal on every continuation.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace CoherentTree SouslinPair

namespace Data

variable (D : Data V)
  {M : CTM.{u}} (E : Data M.carrier) {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

include hg in
/-- A generic branch through t reaches any higher countable level. -/
theorem at_level (ht : t ∈ G) (hα : α ∈ aleph1In M.carrier) (hle : dom t ⊆ α) :
    ∃ r ∈ G, dom r = α ∧ t ⊆ r := by
  have := M.model
  have hv := trans aleph1In_mem hα
  obtain ⟨s, hs, has, hst⟩ := hg.meets_definable_denseBelow ht
    (Q := fun s ↦ α ⊆ dom s) (by zfdef) (by
      intro r hr _
      obtain ⟨s, hs, he, hrs⟩ := E.souslin.2.2.2.2.1 r hr _
        (union_mem_of_isOrdinal isOrdinal_aleph1In (E.souslin.isOrdinal_dom hr) hα)
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
      refine ⟨s, hs, (souslinTreePoset_le_iff M E.tree E.souslin).mpr ⟨hs, hr, hrs⟩, ?_⟩
      rw [he]
      exact fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  obtain ⟨r, hr, he, hrs⟩ := TreePoset.exists_restrict E.souslin (hg.subset hs) hα has
  have h := @souslinTreePoset_le_iff M E.T E.tree E.souslin
  exact ⟨r, hg.upward hs hr (h.mpr ⟨hg.subset hs, hr, hrs⟩), he,
    TreePoset.subset_of_dom (TreePoset.tree_isFunction E.souslin (hg.subset hs))
      (h.mp hst).2.2 hrs (he.symm ▸ hle)⟩

/-- The family of alternatives is countable and supplies a member
on every branch through t. -/
theorem alternatives (h : E.Valid) (ht : t ∈ E.T) (hl : L ∈ M.carrier)
    (hc : IsCountableIn M.carrier L) (hs : L ⊆ pool M.carrier)
    (ha : ∀ A ∈ L, E.Accept t A) :
    ∃ U ∈ M.carrier, IsCountableIn M.carrier U ∧ (∀ A ∈ L, ∀ B ∈ U, AlmostSub A B) ∧
      ∀ G, IsGeneric E.treePoset G → t ∈ G → ∃ B ∈ U, B ∈ E.ideal G := by
  have := M.model
  obtain ⟨α, hα, hle, hu⟩ := E.upper_level h ht hl hc hs ha
  let W := ZFSet.sep (fun r ↦ t ⊆ r) (level E.T α)
  have htv := trans E.tree ht
  have hw : W ∈ M.carrier := sep_mem_of_definable (by zfdef) (level_mem E.tree hα)
  have hcw := isCountableIn_of_subset hw (level_mem E.tree hα) ZFSet.sep_subset
    (level_count E.tree E.souslin hα)
  obtain ⟨f, hf, hfun, hy⟩ := Singular.select_rel hw pool_mem (E.upper_def hl) (by
    intro r hr
    obtain ⟨hr, htr⟩ := ZFSet.mem_sep.mp hr
    obtain ⟨hr, he⟩ := ZFSet.mem_sep.mp hr
    exact hu r hr he htr)
  refine ⟨_, ran_mem hf, countable_ran_of_isFunction hf (isFunction_of_isFunc hfun)
    (by rwa [dom_eq_of_isFunc hfun]), fun A ha B hb ↦ ?_, fun G hg ht ↦ ?_⟩
  · obtain ⟨r, h⟩ := mem_ran.mp hb
    exact (hy r B h).2 A ha
  obtain ⟨r, hr, he, htr⟩ := E.at_level hg ht hα hle
  have hrw : r ∈ W := ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hg.subset hr, he⟩, htr⟩
  have hrf := graph hfun hrw
  exact ⟨_, mem_ran.mpr ⟨r, hrf⟩, (E.accepts_iff (hg.subset hr)
    (apply_mem_codomain hfun hrw)).mp (hy _ _ hrf).1 G hg hr⟩

/-- A single ground upper bound is accepted by t itself. -/
theorem common_upper (h : E.Valid) (ht : t ∈ E.T) (hl : L ∈ M.carrier)
    (hc : IsCountableIn M.carrier L) (hs : L ⊆ pool M.carrier)
    (ha : ∀ A ∈ L, E.Accept t A) (hb : ∀ A ∈ L, A ⊆ dom t) :
    ∃ B ∈ pool M.carrier, B ⊆ dom t ∧ E.Upper L t B := by
  have := M.model
  obtain ⟨U, hu, hcu, hrel, hsel⟩ := E.alternatives h ht hl hc hs ha
  have hδ := E.souslin.isOrdinal_dom ht
  have hv := trans aleph1In_mem hδ
  obtain ⟨B, hm, hsub, hcov, hlo, hhi⟩ := interpolate hv hl hu hc hcu hb hrel
  have hB : B ∈ pool M.carrier := (mem_cntSubsetsIn aleph1In_mem).mpr
    ⟨hm, fun _ hx ↦ isOrdinal_aleph1In.isTransitive.mem_trans (hsub hx) hδ,
      isCountableIn_of_subset hm hv hsub (isCountableIn_of_mem_aleph1In hδ)⟩
  refine ⟨B, hB, hsub, (E.accepts_iff ht hB).mpr ?_, hlo⟩
  intro G hg ht'
  have := (M.extend _ hg).model
  obtain ⟨A, hA, hAj⟩ := hsel G hg ht'
  have hj := (h G hg).2.1
  apply of_almost (E.ideal_mem hg) hj (subset_genericExtension _ hg.one_mem hm) _ hAj (hhi _ hA)
  intro i hi
  obtain ⟨B', hB', hib⟩ := hcov i hi
  exact (hj.1 B' ((E.accepts_iff ht (hs hB')).mp (ha _ hB') G hg ht')).1 hib

end Data

end IdealRead

end TopologyByExample.Forcing.TreePromises
