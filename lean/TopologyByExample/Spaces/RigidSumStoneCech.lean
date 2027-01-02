/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidSlots
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.ProjectionGroupCrossing
import TopologyByExample.Theorems.ProjectionGroupSupports
import TopologyByExample.Theorems.TinyBundle063

/-!
# The compactification of a rigid sum and its double

The countable sum of pairwise nonhomeomorphic rigid dendrites stays rigid in its Stone–Čech
compactification. The double of the compactification admits independent swaps of the copies of the
individual dendrites, one for every set of natural numbers, and a fixed-point-free swap of the two
copies. All its homeomorphisms are commuting involutions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open IndependentProjection

/-- The Stone–Čech compactification of the sum of a sequence of pairwise nonhomeomorphic rigid
dendrites. -/
abbrev RigidSumStoneCech : Type := StoneCech (Σ n : ℕ, RigidSubtree n)

/-- Two copies of the compactification of the sum of the rigid dendrites. -/
abbrev RigidSumStoneCechDouble : Type := RigidSumStoneCech ⊕ RigidSumStoneCech

namespace RigidSumStoneCech

private abbrev Y := Σ n : ℕ, RigidSubtree n
private abbrev K := StoneCech Y

private noncomputable def incl (n : ℕ) : RigidSubtree n → K :=
  stoneCechUnit ∘ Sigma.mk n

private theorem emb (n : ℕ) : IsEmbedding (incl n) :=
  isEmbedding_stoneCechUnit.comp IsEmbedding.sigmaMk

private theorem clopen (n : ℕ) : IsClopen (range (incl n)) := by
  have hc := (isCompact_range (emb n).continuous).isClosed
  refine ⟨hc, ?_⟩
  obtain ⟨U, ho, hu⟩ := (isEmbedding_stoneCechUnit (X := Y)).isInducing.isOpen_iff.mp
    (isClopen_range_sigmaMk (X := RigidSubtree) (i := n)).isOpen
  have he : U = range (incl n) := by
    refine Subset.antisymm (fun x hx ↦ ?_) ?_
    · by_contra hn
      obtain ⟨y, hy, hny⟩ := denseRange_stoneCechUnit.exists_mem_open
        (ho.inter hc.isOpen_compl) ⟨x, hx, hn⟩
      obtain ⟨a, rfl⟩ := hu ▸ (show y ∈ stoneCechUnit ⁻¹' U from hy)
      exact hny (mem_range_self a)
    · rintro _ ⟨a, rfl⟩
      change Sigma.mk n a ∈ stoneCechUnit ⁻¹' U
      rw [hu]
      exact mem_range_self a
  exact he ▸ ho

private theorem fixed (h : K ≃ₜ K) (n : ℕ) (y : RigidSubtree n) :
    h (incl n y) = incl n y := by
  let g := h ∘ incl n
  have hg : IsEmbedding g := h.isEmbedding.comp (emb n)
  have hc : IsClopen (range g) := by
    rw [show range g = h '' range (incl n) from (range_comp _ _)]
    exact ⟨h.isClosedMap _ (clopen n).isClosed, h.isOpenMap _ (clopen n).isOpen⟩
  obtain ⟨⟨m, z⟩, hz⟩ := denseRange_stoneCechUnit.exists_mem_open
    hc.isOpen ⟨g y, mem_range_self _⟩
  have hz' : incl m z ∈ range g := hz
  have hr : range g = range (incl m) :=
    Subset.antisymm
      ((isPreconnected_range hg.continuous).subset_isClopen (clopen m)
        ⟨_, hz', mem_range_self _⟩)
      ((isPreconnected_range (emb m).continuous).subset_isClopen hc
        ⟨_, mem_range_self _, hz'⟩)
  let e := (hg.toHomeomorph.trans (Homeomorph.setCongr hr)).trans
    (emb m).toHomeomorph.symm
  have he : incl m (e y) = g y := congrArg Subtype.val
    ((emb m).toHomeomorph.apply_symm_apply (Homeomorph.setCongr hr (hg.toHomeomorph y)))
  have hnm := RigidSubtree.homeomorph_eq e
  subst m
  rw [(RigidSubtree.rigidSpace n).out e] at he
  exact he.symm

/-- The identity is the only homeomorphism. -/
theorem rigid : RigidSpace RigidSumStoneCech := by
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  exact congrFun (stoneCech_hom_ext h.continuous continuous_id
    (funext fun ⟨n, y⟩ ↦ fixed h n y)) x

/-- The compactification maps onto the Stone–Čech compactification of the natural numbers, so it is
not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace RigidSumStoneCech := by
  intro h
  let f : Y → Ultrafilter ℕ := fun p ↦ pure p.1
  have hcont : Continuous f := continuous_sigma_iff.mpr fun n ↦
    (continuous_const (y := (pure n : Ultrafilter ℕ)))
  let g : K → Ultrafilter ℕ := stoneCechExtend hcont
  have hg : Continuous g := continuous_stoneCechExtend hcont
  have hsurj : Surjective g := by
    have hsub : range (pure : ℕ → Ultrafilter ℕ) ⊆ range g := by
      rintro _ ⟨n, rfl⟩
      exact ⟨incl n (RigidSubtree.root n), stoneCechExtend_stoneCechUnit hcont _⟩
    exact fun p ↦ closure_minimal hsub (isCompact_range hg).isClosed (denseRange_pure p)
  apply StoneCechNaturals.not_seqCompactSpace
  rw [seqCompactSpace_iff]
  intro u _
  choose v hv using fun n ↦ hsurj (u n)
  obtain ⟨z, ψ, hψ, hz⟩ := SeqCompactSpace.tendsto_subseq v
  refine ⟨g z, mem_univ _, ψ, hψ, ?_⟩
  have he : u = g ∘ v :=
    funext fun n ↦ (hv n).symm
  rw [he]
  exact (hg.tendsto z).comp hz

/-- The space is compact. -/
theorem compactSpace : CompactSpace RigidSumStoneCech := inferInstance

/-- The space is Hausdorff. -/
theorem t2Space : T2Space RigidSumStoneCech := inferInstance

/-- The space is separable. -/
theorem separableSpace : SeparableSpace RigidSumStoneCech :=
  denseRange_stoneCechUnit.separableSpace continuous_stoneCechUnit

instance : Nonempty RigidSumStoneCech := ⟨incl 0 (RigidSubtree.root 0)⟩

/-- The space is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace RigidSumStoneCech := by
  intro h
  rcases isClopen_iff.1 (clopen 0) with h1 | h1
  · exact (h1 ▸ mem_range_self (RigidSubtree.root 0) : incl 0 (RigidSubtree.root 0) ∈ ∅)
  · obtain ⟨y, hy⟩ : incl 1 (RigidSubtree.root 1) ∈ range (incl 0) := h1 ▸ mem_univ _
    exact absurd (congrArg Sigma.fst (isEmbedding_stoneCechUnit.injective hy)) zero_ne_one

/-- The closure of the sum of the dendrites with indices in a set of natural numbers is open and
closed. -/
private theorem exists_clopen (A : Set ℕ) :
    ∃ U : Set K, IsClopen U ∧ ∀ n y, incl n y ∈ U ↔ n ∈ A := by
  classical
  have hf : Continuous fun p : Y ↦ decide (p.1 ∈ A) := continuous_sigma_iff.2 fun n ↦
    continuous_const (y := decide (n ∈ A))
  refine ⟨stoneCechExtend hf ⁻¹' {true},
    (isClopen_discrete _).preimage (continuous_stoneCechExtend hf), fun n y ↦ ?_⟩
  rw [mem_preimage, mem_singleton_iff]
  exact (iff_of_eq (congrArg (· = true) (stoneCechExtend_stoneCechUnit hf ⟨n, y⟩))).trans
    decide_eq_true_iff

end RigidSumStoneCech

namespace RigidSumStoneCechDouble

open RigidSumStoneCech hiding not_metrizable

/-- The homeomorphism group is uncountable. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup RigidSumStoneCechDouble := by
  rintro ⟨h⟩
  have hs : (matchingClopens K K).Countable := by
    rw [← range_leftSupport]
    exact countable_range _
  choose U hU hUA using exists_clopen
  have hi : Injective U := fun A B hAB ↦ by
    ext n
    rw [← hUA A n (RigidSubtree.root n), hAB, hUA]
  have h1 : (range U).Countable := hs.mono <| by
    rintro _ ⟨A, rfl⟩
    exact ⟨hU A, _, hU A, ⟨Homeomorph.refl _⟩⟩
  have := h1.to_subtype
  have := (Equiv.ofInjective U hi).injective.countable
  obtain ⟨f, hf⟩ := exists_injective_nat (Set ℕ)
  exact cantor_injective f hf

/-- The homeomorphism group is abelian. -/
theorem abelian : AbelianHomeomorphismGroup RigidSumStoneCechDouble :=
  have := rigid
  abelianHomeomorphismGroup_sum_of_rigid

/-- Every homeomorphism is an involution. -/
theorem torsion : TorsionHomeomorphismGroup RigidSumStoneCechDouble := by
  have := rigid
  refine ⟨fun f ↦ ⟨2, two_pos, funext fun x ↦ ?_⟩⟩
  exact DFunLike.congr_fun (square_eq_one_of_rigid f) x

/-- The exchange of the two copies has no fixed points. -/
theorem not_fixedPoint : ¬HomeomorphismFixedPointProperty RigidSumStoneCechDouble := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm K K)
  cases x <;> simp at hx

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace RigidSumStoneCechDouble := by
  intro h
  have := abelian
  have := separableSpace
  have : Countable (K ⊕ K) := HomeoGroups.separable_cdh_abelian_countable
  exact not_countable (α := RigidSubtree 0)
    (Injective.countable (Sum.inl_injective (β := K) |>.comp (emb 0).injective))

/-- The space is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace RigidSumStoneCechDouble := fun _ ↦
  RigidSumStoneCech.not_metrizable
    (IsEmbedding.inl (X := RigidSumStoneCech) (Y := RigidSumStoneCech)).metrizableSpace

end RigidSumStoneCechDouble

end TopologyByExample
