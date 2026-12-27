/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeTrack
public import TopologyByExample.Theorems.ConnectedGluing.Conj5BridgeSeed
public import TopologyByExample.Theorems.ConnectedCuts.Conj5Restoration

/-!
# Two dense kinds of identifications

One piece projects onto a space of pairs and the other onto the space of
their entries. The two coordinate projections give different rules for
matching the distinguished points. Density forces every continuous binary
colouring to descend through both rules at once. It suffices that every
continuous binary function agreeing on all pairs is constant on each fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

variable {L R Y K A B W : Type} [TopologicalSpace L] [TopologicalSpace R]
  [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace W]

/-- Two nondegenerate connected sets have at least two marked points in common. -/
def Shared (T : Set Y) : Prop :=
  ∀ C D : Set Y, IsPreconnected C → C.Nontrivial → IsPreconnected D → D.Nontrivial →
    ((C ∩ D) ∩ T).Nontrivial

theorem Shared.biconnected [PreconnectedSpace Y] {T : Set Y} (h : Shared T) :
    BiconnectedSpace Y := by
  constructor
  intro C D hc hd hcd _
  by_cases hn : C.Nontrivial
  · right
    apply not_nontrivial_iff.mp
    intro hm
    obtain ⟨x, ⟨hx, hy⟩, _⟩ := (h C D hc hn hd hm).nonempty
    exact disjoint_left.mp hcd hx hy
  exact Or.inl (not_nontrivial_iff.mp hn)

theorem Shared.no_dispersion [PreconnectedSpace Y] [Nontrivial Y] [T1Space Y]
    {T : Set Y} (h : Shared T) : ¬HasDispersionPoint Y := by
  intro hp
  obtain ⟨p, ht⟩ := hp.exists_point
  obtain ⟨C, D, hn, hm, hc, hd, he⟩ := Conj5Restoration.exists_preconnected_pair_inter_singleton ht
  have hn' := (h C D hc hn hd hm).mono inter_subset_left
  rw [he] at hn'
  exact hn'.not_subsingleton subsingleton_singleton

/-- A factorization through a space of labels with singleton marked fibers. -/
structure Strip (A L : Type) [TopologicalSpace A] [TopologicalSpace L] (l : K → L) where
  /-- Projection onto the label space. -/
  π : A → L
  continuous : Continuous π
  surj : Function.Surjective π
  /-- The distinguished point over each specified label. -/
  mark : K → A
  at_mark : ∀ k, π (mark k) = l k
  unique : ∀ k x, π x = l k → x = mark k
  closed : IsClosed (range mark)
  discrete : IsDiscrete (range mark)
  factor : ∀ f : A → Bool, Continuous f → ∃ g : L → Bool, Continuous g ∧ f = g ∘ π

/-- Realize a countable dense list in the zero-dimensional label space. -/
theorem exists_strip [PolishSpace L] [Nonempty L] [ZeroDimensionalSpace L]
    [NowhereLocallyCompactSpace L] [Countable K] {l : K → L} (hl : DenseRange l) :
    ∃ (A : Type) (_ : TopologicalSpace A), PolishSpace A ∧ TotallyDisconnectedSpace A ∧
      Nonempty (Strip A L l) := by
  obtain ⟨A, _, hp, ht, π, hc, hs, hcl, hd, hu, hf⟩ := exists_seed (countable_range l) hl
  choose m hm using fun k ↦ hs (l k)
  have unique (k) (x) (hx : π x = l k) : x = m k := hu _ (mem_range_self k) hx (hm k)
  have he : range m = π ⁻¹' range l := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨_, (hm k).symm⟩
    rintro ⟨k, hk⟩
    exact ⟨k, (unique k _ hk.symm).symm⟩
  rw [← he] at hcl hd
  exact ⟨A, inferInstance, hp, ht, ⟨π, hc, hs, m, hm, unique, hcl, hd, hf⟩⟩

variable {l : K → L} {r : K → R} (F : Strip A L l) (G : Strip B R r)
  (J : Join F.mark G.mark W) {q : R → Y} {a b : L → R}

include J in
/-- The two dense families of matched labels force connectedness of the union. -/
theorem preconnected_join [PreconnectedSpace Y] (hq : IsQuotientMap q)
    (ha : Continuous a) (hb : Continuous b)
    (hall : ∀ g : R → Bool, Continuous g → (∀ x, g (a x) = g (b x)) →
      ∀ u v, q u = q v → g u = g v)
    (h₁ : Dense (l '' {k | a (l k) = r k})) (h₂ : Dense (l '' {k | b (l k) = r k})) :
    PreconnectedSpace W := by
  apply preconnectedSpace_of_forall_constant
  intro f hf
  obtain ⟨g, hg, hfg⟩ := F.factor _ (hf.comp J.hl.continuous)
  obtain ⟨h, hh, hfh⟩ := G.factor _ (hf.comp J.hr.continuous)
  have match' (k : K) : g (l k) = h (r k) := by
    calc
      g (l k) = (g ∘ F.π) (F.mark k) := by rw [Function.comp_apply, F.at_mark]
      _ = (h ∘ G.π) (G.mark k) := by
        rw [← hfg, ← hfh]
        exact congrArg f (J.port_right k)
      _ = h (r k) := by rw [Function.comp_apply, G.at_mark]
  have rule (p : L → R) (hp : Continuous p) (hd : Dense (l '' {k | p (l k) = r k})) :
      g = h ∘ p := by
    apply Continuous.ext_on hd hg (hh.comp hp)
    rintro _ ⟨k, hk, rfl⟩
    exact (match' k).trans (congrArg h (show p (l k) = r k from hk).symm)
  have hga := rule a ha h₁
  have hgb := rule b hb h₂
  choose s hs using hq.surjective
  have he : (h ∘ s) ∘ q = h := by
    ext z
    exact hall h hh (fun x ↦ congrFun (hga.symm.trans hgb) x) _ _ (hs (q z))
  have hc : Continuous (h ∘ s) := hq.continuous_iff.mpr (by rw [he]; exact hh)
  have const (z w : R) : h z = h w :=
    (congrFun he z).symm.trans ((isPreconnected_univ.constant hc.continuousOn
      (mem_univ (q z)) (mem_univ (q w))).trans (congrFun he w))
  have val (z : W) : ∃ u, f z = h u := by
    rcases J.cases z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨_, (congrFun hfg x).trans (congrFun hga (F.π x))⟩
    exact ⟨_, congrFun hfh y⟩
  intro x y
  obtain ⟨u, hu⟩ := val x
  obtain ⟨v, hv⟩ := val y
  exact hu.trans ((const u v).trans hv.symm)

end TopologyByExample.Conj5Bridge
