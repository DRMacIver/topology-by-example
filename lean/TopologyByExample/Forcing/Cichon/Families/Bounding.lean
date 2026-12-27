/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cichon.Families.Covers
public import TopologyByExample.Forcing.Cichon.MeagreOrder.Domination
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Exact bounding, dominating and Baire cardinalities in a model

The two directions of eventual domination recover the library predicates
`IsUnboundedIn` and `IsDominatingIn`. For equality a covering set of
functions has to be the entire internal Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K : ZFSet.{u}}

theorem covers_dominating_iff (hK : K ∈ N) :
    CoversIn N BooleanCategory.Order.Dom K ↔ ∃ d ∈ N, HasInjectionIn N d K ∧ IsDominatingIn N d :=
  covers_graph_iff hK (P := EventuallyLe) fun _ hf _ hg _ _ hx hy =>
    hx.eventuallyLe hy (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hg).2

theorem covers_unbounded_iff (hK : K ∈ N) :
    CoversIn N (fun x y => ¬ BooleanCategory.Order.Dom y x) K ↔
      ∃ d ∈ N, HasInjectionIn N d K ∧ IsUnboundedIn N d :=
  covers_graph_iff hK (P := fun f g => ¬ EventuallyLe g f) fun _ hf _ hg _ _ hx hy =>
    not_congr (hy.eventuallyLe hx (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp hf).2)

theorem minimum_dominating_iff :
    MinimumIn N BooleanCategory.Order.Dom K ↔ LeastSizeIn N (IsDominatingIn N) K :=
  minimum_iff_leastSize fun _ ha => covers_dominating_iff ha

theorem minimum_unbounded_iff :
    MinimumIn N (fun x y => ¬ BooleanCategory.Order.Dom y x) K ↔
      LeastSizeIn N (IsUnboundedIn N) K :=
  minimum_iff_leastSize fun _ ha => covers_unbounded_iff ha

theorem covers_eq_iff (hK : K ∈ N) :
    CoversIn N Eq K ↔ HasInjectionIn N (omegaFunsIn N) K := by
  have hp (f) (hf : f ∈ omegaFunsIn N) (g) (hg : g ∈ omegaFunsIn N) (x y)
      (hx : ReadsReal f x) (hy : ReadsReal g y) : f = g ↔ x = y := by
    constructor
    · rintro rfl
      exact hx.unique hy
    · rintro rfl
      exact hx.eq hy (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hg).2
  rw [covers_graph_iff hK (P := Eq) hp]
  constructor
  · rintro ⟨d, _, hi, hs, h⟩
    have he : d = omegaFunsIn N := by
      ext g
      refine ⟨fun hg => hs hg, fun hg => ?_⟩
      obtain ⟨_, hgd, rfl⟩ := h g hg
      exact hgd
    exact he ▸ hi
  · exact fun hi => ⟨_, omegaFunsIn_mem, hi, fun _ h => h, fun g hg => ⟨g, hg, rfl⟩⟩

theorem minimum_eq_iff :
    MinimumIn N Eq K ↔ K ∈ N ∧ IsCardinalIn N K ∧ HasInjectionIn N (omegaFunsIn N) K ∧
      ∀ a ∈ K, ¬ HasInjectionIn N (omegaFunsIn N) a := by
  refine and_congr_right fun hK => and_congr_right fun _ => and_congr (covers_eq_iff hK) ?_
  exact forall_congr' fun a => forall_congr' fun ha =>
    not_congr (covers_eq_iff (TransitiveModel.trans hK ha))

end TopologyByExample.Forcing.Reflection
