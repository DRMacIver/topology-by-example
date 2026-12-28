/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.OmegaResolvable
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequence amalgamation and countable resolvability under cofinite refinement

Deleting finitely many points from open sets leaves convergence of sets
unchanged. Grouping disjoint dense sets into infinite collections gives
new dense sets which survive such deletions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofiniteRefinement

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem converges_val {x : CofiniteRefinement X} {S : Set (CofiniteRefinement X)}
    (h : Alpha.Converges x S) : Alpha.Converges x.val (val '' S) := by
  intro U hu
  refine ((h _ (continuous_val.continuousAt.preimage_mem_nhds hu)).image val).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
  exact ⟨p, ⟨hp, hn⟩, rfl⟩

private theorem converges_mk {x : X} {S : Set X} (h : Alpha.Converges x S) :
    Alpha.Converges (mk x) (mk '' S) := by
  intro W hw
  obtain ⟨U, F, hu, hf, hx, hs⟩ := mem_nhds_iff.mp hw
  refine (((h _ (hu.mem_nhds hx.1)).union hf).image mk).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
  exact ⟨p, or_iff_not_imp_right.mpr fun h ↦ ⟨hp, fun h' ↦ hn (hs ⟨h', h⟩)⟩, rfl⟩

private theorem of_converges {k : Alpha.Kind} (e : X ≃ Y)
    (h₁ : ∀ {x : X} {S}, Alpha.Converges x S → Alpha.Converges (e x) (e '' S))
    (h₂ : ∀ {y : Y} {S}, Alpha.Converges y S → Alpha.Converges (e.symm y) (e.symm '' S))
    (h : Alpha.Space k Y) : Alpha.Space k X := by
  constructor
  intro x s hs hd
  obtain ⟨A, ha, hc, hi, ht, hk⟩ := h.out (e x) (fun n ↦ e '' s n)
    (fun n ↦ ⟨(hs n).1.image e, (hs n).2.1.image e.injective.injOn, h₁ (hs n).2.2⟩)
    (fun he _ _ hij ↦ disjoint_image_of_injective e.injective (hd he hij))
  rw [← image_iUnion] at ha
  refine ⟨e.symm '' A, ?_, hc.image e.symm, hi.image e.symm.injective.injOn,
    by simpa only [Equiv.symm_apply_apply] using h₂ ht, Alpha.captures_image e.injective ?_⟩
  · simpa using image_mono (f := e.symm) ha
  · simpa using hk

/-- The cofinite refinement preserves and reflects all five α-properties. -/
theorem alpha_iff {k : Alpha.Kind} :
    Alpha.Space k (CofiniteRefinement X) ↔ Alpha.Space k X :=
  ⟨of_converges equiv.symm converges_mk converges_val,
    of_converges equiv converges_val converges_mk⟩

/-- Countable resolvability is unchanged by the cofinite refinement. -/
theorem omegaResolvable_iff : OmegaResolvableSpace (CofiniteRefinement X) ↔
    OmegaResolvableSpace X := by
  refine ⟨OmegaResolvableSpace.map continuous_val val_injective val_surjective.denseRange, ?_⟩
  rintro ⟨D, hd, hp⟩
  let E (n : ℕ) := ⋃ m, D (Nat.pair n m)
  refine ⟨fun n ↦ val ⁻¹' E n, fun n ↦ dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro W hw ⟨x, hx⟩
    obtain ⟨U, F, hu, hf, hxu, hs⟩ := hw _ hx
    choose f hfu hfd using fun m ↦
      (hd (Nat.pair n m)).inter_open_nonempty U hu ⟨x.val, hxu.1⟩
    have hi : Function.Injective f := by
      intro i j he
      by_contra h
      exact disjoint_left.mp (hp fun h' ↦ h (Nat.pair_eq_pair.mp h').2)
        (hfd i) (he.symm ▸ hfd j)
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := ((infinite_range_of_injective hi).sdiff hf).nonempty
    exact ⟨mk (f m), hs ⟨hfu m, hm⟩, mem_iUnion.mpr ⟨m, hfd m⟩⟩
  · intro i j hij
    apply Disjoint.preimage
    refine disjoint_left.mpr fun _ hi hj ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.mp hi
    obtain ⟨l, hl⟩ := mem_iUnion.mp hj
    exact disjoint_left.mp (hp fun h ↦ hij (Nat.pair_eq_pair.mp h).1) hk hl

/-- In a hyperconnected ω-resolvable space, intersections survive finite deletions. -/
theorem hyperconnected [PreirreducibleSpace X] (h : OmegaResolvableSpace X) :
    PreirreducibleSpace (CofiniteRefinement X) := by
  refine (preirreducibleSpace_iff_open_dense _).mpr ?_
  rintro S hs ⟨x, hx⟩
  refine dense_iff_inter_open.mpr ?_
  rintro T ht ⟨y, hy⟩
  obtain ⟨U, F, hu, hf, hxu, hs'⟩ := hs _ hx
  obtain ⟨V, G, hv, hg, hyv, ht'⟩ := ht _ hy
  have hn := nonempty_preirreducible_inter hu hv ⟨_, hxu.1⟩ ⟨_, hyv.1⟩
  obtain ⟨z, hz, hm⟩ := ((h.infinite_open (hu.inter hv) hn).sdiff (hf.union hg)).nonempty
  exact ⟨mk z, ht' ⟨hz.2, fun h ↦ hm (.inr h)⟩, hs' ⟨hz.1, fun h ↦ hm (.inl h)⟩⟩

end TopologyByExample.CofiniteRefinement
