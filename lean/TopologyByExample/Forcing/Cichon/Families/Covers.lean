/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Range
public import TopologyByExample.Forcing.Cichon.Families.Flatten
public import TopologyByExample.Forcing.Cichon.Reflection.Interpret

/-!
# Internal covers and small sets of functions

Internal families on K and subsets of the internal Baire space with an
internal injection into K give the same notion of a relational cover.
This works for every relation, independently of the choice of forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K : ZFSet.{u}}
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop}

theorem covers_iff (hK : K ∈ N) :
    CoversIn N r K ↔ ∃ d ∈ N, HasInjectionIn N d K ∧ d ⊆ omegaFunsIn N ∧
      ∀ x, Inside N x → ∃ g ∈ d, ∃ y, ReadsReal g y ∧ r x y := by
  constructor
  · rintro ⟨T, hT, h⟩
    obtain ⟨d, hd, hi, hs, he⟩ := hT.range hK
    refine ⟨d, hd, hi, hs, fun x hx => ?_⟩
    obtain ⟨i, hik, y, hy, hxy⟩ := h x hx
    obtain ⟨g, hg, hr⟩ := he i hik y hy
    exact ⟨g, hg, y, hr, hxy⟩
  · rintro ⟨d, hd, hi, hs, he⟩
    obtain ⟨x, hx, _⟩ := readsReal_inside (id_mem_omegaFunsIn (N := N))
    obtain ⟨g, hg, _⟩ := he x hx
    obtain ⟨T, hT, h⟩ := enumeration hK hd ⟨g, hg⟩ hi hs
    refine ⟨T, hT, fun z hz => ?_⟩
    obtain ⟨f, hf, y, hy, hzy⟩ := he z hz
    obtain ⟨i, hik, hr⟩ := h f hf y hy
    exact ⟨i, hik, y, hr, hzy⟩

/-- Translate a cover directly to any equivalent relation on internal graphs. -/
theorem covers_graph_iff (hK : K ∈ N) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn N, ∀ x y,
      ReadsReal f x → ReadsReal g y → (P f g ↔ r x y)) :
    CoversIn N r K ↔ ∃ d ∈ N, HasInjectionIn N d K ∧ d ⊆ omegaFunsIn N ∧
      ∀ f ∈ omegaFunsIn N, ∃ g ∈ d, P f g := by
  rw [covers_iff hK]
  refine exists_congr fun d => and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun hs => ⟨?_, ?_⟩
  · intro h f hf
    obtain ⟨x, hx, hr⟩ := readsReal_inside hf
    obtain ⟨g, hg, y, hy, he⟩ := h x hx
    exact ⟨g, hg, (hp f hf g (hs hg) x y hr hy).mpr he⟩
  · intro h x hx
    obtain ⟨f, hf, hr⟩ := inside_iff.mp hx
    obtain ⟨g, hg, he⟩ := h f hf
    obtain ⟨y, _, hy⟩ := readsReal_inside (hs hg)
    exact ⟨g, hg, y, hy, (hp f hf g (hs hg) x y hr hy).mp he⟩

/-- K is the least internal cardinal indexing an internal set with property P. -/
def LeastSizeIn (M : Set ZFSet.{u}) (P : ZFSet.{u} → Prop) (K : ZFSet.{u}) : Prop :=
  K ∈ M ∧ IsCardinalIn M K ∧
    (∃ d ∈ M, HasInjectionIn M d K ∧ P d) ∧
    ∀ a ∈ K, ¬∃ d ∈ M, HasInjectionIn M d a ∧ P d

theorem minimum_iff_leastSize {P : ZFSet.{u} → Prop}
    (hp : ∀ a ∈ N, CoversIn N r a ↔ ∃ d ∈ N, HasInjectionIn N d a ∧ P d) :
    MinimumIn N r K ↔ LeastSizeIn N P K := by
  refine and_congr_right fun hK => and_congr_right fun _ => and_congr (hp K hK) ?_
  exact forall_congr' fun a => forall_congr' fun ha =>
    not_congr (hp a (TransitiveModel.trans hK ha))

end TopologyByExample.Forcing.Reflection
