/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.DoubleNodes
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Norms on the union of two isomorphic systems

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

private theorem finite_level_support (hp : IsSys T R p) (j : ℕ) :
    {x | ∃ E a, Nd p j E a ∧ x ∈ E}.Finite := by
  let S := fun z ↦ {x | ∃ E a, z = ZFSet.pair E a ∧ Nd p j E a ∧ x ∈ E}
  refine ((hp.level j).biUnion (t := S) ?_).subset ?_
  · rintro _ ⟨E, a, rfl, hn⟩
    refine (hp.fin hn).subset ?_
    rintro x ⟨F, b, he, -, hx⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hx
  · rintro x ⟨E, a, hn, hx⟩
    exact Set.mem_iUnion₂.mpr ⟨ZFSet.pair E a, ⟨E, a, rfl, hn⟩, E, a, rfl, hn, hx⟩

private theorem finite_chain_bound (ht : IsThinTree V T R) {s : Set ZFSet.{u}} (hs : s.Finite)
    (hts : ∀ x ∈ s, x ∈ T)
    (hc : ∀ x ∈ s, ∀ y ∈ s, ZFSet.pair x y ∈ R ∨ ZFSet.pair y x ∈ R) (hne : s.Nonempty) :
    ∃ z ∈ s, ∀ x ∈ s, ZFSet.pair x z ∈ R := by
  let f := fun y ↦ {x | x ∈ T ∧ ZFSet.pair x y ∈ R}
  obtain ⟨z, hz, hm⟩ := hs.exists_maximalFor f s hne
  refine ⟨z, hz, fun x hx ↦ ?_⟩
  rcases hc x hx z hz with h | h
  · exact h
  · have le : f z ⊆ f x := fun a ha ↦ ⟨ha.1, ht.trans a ha.1 z (hts z hz) x (hts x hx) ha.2 h⟩
    have h' : f x ⊆ f z := hm hx le
    exact (h' (show x ∈ f x from ⟨hts x hx, ht.refl x (hts x hx)⟩)).2


/-- Each forbidden point excludes at most one chain of image points on a finite level.
Its highest preimage therefore suffices as the extra forbidden point. -/
theorem Mirrors.norm (ht : IsThinTree V T R) (hp : IsSys T R p) (m : Mirrors T R p h)
    (d : IsDouble p h q) (hn : Nd p j E a) {n : ℕ} (hN : Norm T R p (n + n) j E a) :
    Norm T R q n j (dup h E) (dup h a) := by
  classical
  intro Y hY hc
  let s := fun y ↦ {x | (∃ F b, Nd p (j + 1) F b ∧ x ∈ F) ∧ ZFSet.pair (apply h x) y ∈ R}
  have bound (y : ZFSet.{u}) : ∃ z, y ∈ T → z ∈ T ∧ ∀ x ∈ s y, ZFSet.pair x z ∈ R := by
    by_cases hy : y ∈ T
    · by_cases hs : (s y).Nonempty
      · have hd : ∀ x ∈ s y, InDom p x := fun x hx ↦ by
          obtain ⟨_, _, h, h'⟩ := hx.1
          exact h.inDom h'
        have hst : ∀ x ∈ s y, x ∈ T := fun x hx ↦ by
          obtain ⟨_, _, h, h'⟩ := hx.1
          exact hp.sub h h'
        have hchain : ∀ x ∈ s y, ∀ z ∈ s y, ZFSet.pair x z ∈ R ∨ ZFSet.pair z x ∈ R :=
          fun x hx z hz ↦ (ht.tree _ (m.mem (hd x hx)) _ (m.mem (hd z hz)) _ hy hx.2 hz.2).imp
            (m.le (hd x hx) (hd z hz)) (m.le (hd z hz) (hd x hx))
        obtain ⟨z, hz, h⟩ := finite_chain_bound ht (s := s y)
          ((finite_level_support hp _).subset fun _ hx ↦ hx.1) hst hchain hs
        exact ⟨z, fun _ ↦ ⟨hst z hz, h⟩⟩
      · exact ⟨y, fun _ ↦ ⟨hy, fun x hx ↦ (hs ⟨x, hx⟩).elim⟩⟩
    · exact ⟨y, fun h ↦ (hy h).elim⟩
  choose f hf using bound
  obtain ⟨F, b, hn', ha, hoff⟩ := hN (Y ∪ f '' Y) (by
    rintro _ (hy | ⟨y, hy, rfl⟩)
    · exact hY _ hy
    · exact (hf y (hY y hy)).1)
    ((Set.encard_union_le _ _).trans (by
      rw [Nat.cast_add]
      exact add_le_add hc ((Set.encard_image_le f Y).trans hc)))
  refine ⟨_, _, d.lift hn', m.above ht hp hn hn' ha, fun x hx hxE y hy hxy ↦ ?_⟩
  rcases mem_dup.mp hx with hx | ⟨z, hz, rfl⟩
  · exact hoff _ hx (fun h ↦ hxE (dup_sub _ _ h)) _ (.inl hy) hxy
  · exact hoff _ hz (fun h ↦ hxE (dup_image _ h)) _ (.inr (Set.mem_image_of_mem f hy))
      ((hf y (hY _ hy)).2 z ⟨⟨F, b, hn', hp.mem hn' hz⟩, hxy⟩)

end TopologyByExample.Forcing.CompactLSpaces
