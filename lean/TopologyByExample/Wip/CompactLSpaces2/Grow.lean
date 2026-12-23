/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CompactLSpaces2.Systems
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Growing systems of nodes

From a system and one of its nodes we get a stronger system whose root lies above this node. We omit
the nodes with a new element below an element of a finite antichain `ρ`, add `ρ` to the second
coordinates and further elements of the tree to the first ones, and skip some levels. The norms
decrease at most by the number of elements of `ρ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

variable {T R p q E E₀ E' a a₀ a' b ρ x y : ZFSet.{u}} {e : ℕ → ZFSet.{u}} {c i j k l m n : ℕ}

/-- The level `i`, followed by the levels after `i + k`. -/
def skip (i k j : ℕ) : ℕ := if j = 0 then i else i + k + j

theorem le_skip : i + j ≤ skip i k j := by unfold skip; split <;> omega

theorem skip_zero : skip i k 0 = i := rfl

theorem skip_succ : skip i k (j + 1) = i + k + (j + 1) := rfl

theorem skip_lt : skip i k j < skip i k (j + 1) := by
  rw [skip_succ]
  unfold skip
  split <;> omega

/-- The system `q` arises from the part of `p` above the node `(E₀, a₀)` of level `i`: we skip `k`
levels, omit the nodes with a new element below an element of `ρ`, and add `ρ` and the sets
`e j`. -/
structure IsGrown (R p : ZFSet.{u}) (i k : ℕ) (E₀ a₀ ρ : ZFSet.{u}) (e : ℕ → ZFSet.{u})
    (q : ZFSet.{u}) : Prop where
  shape : ∀ z ∈ q, ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)
  nd : ∀ {j E' b}, Nd q j E' b ↔ ∃ E a, Nd p (skip i k j) E a ∧ Above E₀ a₀ E a ∧
    Off R a E₀ {y | y ∈ ρ} ∧ E' = E ∪ e j ∧ b = a ∪ ρ

/-- The sets `e j` and the antichain `ρ` can be added to the part of `p` above `(E₀, a₀)`. -/
structure Fits (T R p a₀ ρ : ZFSet.{u}) (e : ℕ → ZFSet.{u}) : Prop where
  mono : ∀ {i j}, i ≤ j → e i ⊆ e j
  fin : ∀ j, {x | x ∈ e j}.Finite
  sub : ∀ j, e j ⊆ T
  new : ∀ {j x}, x ∈ e j → ¬ InDom p x
  mem : ρ ⊆ e 0
  anti : ∀ x ∈ ρ, ∀ y ∈ ρ, ZFSet.pair x y ∈ R → x = y
  free : ∀ x ∈ a₀, ∀ y ∈ ρ, ZFSet.pair x y ∉ R
  down : ∀ {x y j}, x ∈ e j → y ∈ T → ZFSet.pair y x ∈ R → InDom p y ∨ ∃ i, y ∈ e i

namespace IsGrown

variable (hp : IsSys T R p) (h₀ : Nd p i E₀ a₀) (hf : Fits T R p a₀ ρ e)
  (hq : IsGrown R p i k E₀ a₀ ρ e q)

include hq

include h₀ in
/-- The root of the new system. -/
theorem nd_root (hp : IsSys T R p) : Nd q 0 (E₀ ∪ e 0) (a₀ ∪ ρ) :=
  hq.nd.mpr ⟨E₀, a₀, h₀, .refl, fun _ hx h ↦ (h (hp.mem h₀ hx)).elim, rfl, rfl⟩

omit hq in
include hf in
/-- The traces of the new nodes are the old ones. -/
theorem trace (j : ℕ) : Trace p (E ∪ e j) (a ∪ ρ) E a := by
  refine ⟨fun x hx ↦ ZFSet.mem_union.mpr (.inl hx), fun x hx hd ↦ ?_, fun x hd ↦ ?_⟩
  · exact (ZFSet.mem_union.mp hx).resolve_right fun h ↦ hf.new h hd
  · exact ZFSet.mem_union.trans (or_iff_left fun h ↦ hf.new (hf.mem h) hd)

omit hq in
include hp hf in
/-- New nodes are above others if the old ones are. -/
theorem above (h : Nd p l E a) (h' : Nd p n E' a') (ha : Above E a E' a') (hij : j ≤ m) :
    Above (E ∪ e j) (a ∪ ρ) (E' ∪ e m) (a' ∪ ρ) := by
  refine ⟨fun x hx ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp (fun h ↦ ha.1 h)
    fun h ↦ hf.mono hij h), fun x hx ↦ ?_⟩
  rw [ZFSet.mem_union, ZFSet.mem_union]
  by_cases hE : x ∈ E
  · rw [ha.2 x hE]
  have hx := (ZFSet.mem_union.mp hx).resolve_left hE
  exact or_congr_left ⟨fun h₁ ↦ (hf.new hx (h'.inDom (hp.mem h' h₁))).elim,
    fun h₁ ↦ (hE (hp.mem h h₁)).elim⟩

include hp hf in
/-- The norms decrease at most by the number of elements which are added. -/
theorem norm (hc : {x | x ∈ ρ}.encard ≤ c) (hn : NormFrom T R p (n + c) l)
    (hl : l ≤ skip i k j) (h : Nd q j E' b) : Norm T R q n j E' b := by
  obtain ⟨E, a, g, ha, ho, rfl, rfl⟩ := hq.nd.mp h
  intro Y hY hYc
  obtain ⟨E₁, a₁, h₁, ha₁, ho₁⟩ := hp.exists_off hn hl skip_lt.le g
    (Y := Y ∪ {x | x ∈ ρ}) (fun y hy ↦ hy.elim (hY y) fun h ↦ hf.sub 0 (hf.mem h))
    ((Set.encard_union_le _ _).trans (by push_cast; exact add_le_add hYc hc))
  refine ⟨E₁ ∪ e (j + 1), a₁ ∪ ρ, hq.nd.mpr ⟨E₁, a₁, h₁, ha.trans ha₁, fun x hx hxE y hy ↦ ?_, rfl,
    rfl⟩, above hp hf g h₁ ha₁ j.le_succ, fun x hx hxE y hy ↦ ?_⟩
  · by_cases hxE' : x ∈ E
    · exact ho x ((ha₁.2 x hxE').mp hx) hxE y hy
    · exact ho₁ x hx hxE' y (.inr hy)
  · rw [ZFSet.mem_union, not_or] at hxE
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact ho₁ x hx hxE.1 y (.inl hy)
    · exact (hxE.2 (hf.mono (Nat.zero_le j) (hf.mem hx))).elim

include hp h₀ hf in
/-- The elements which occur in the new system. -/
theorem inDom_iff (hc : {x | x ∈ ρ}.encard ≤ c) (hn : NormFrom T R p c i) :
    InDom q x ↔ InDom p x ∨ ∃ j, x ∈ e j := by
  constructor
  · rintro ⟨j, _, _, h, hx⟩
    obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
    exact (ZFSet.mem_union.mp hx).imp (fun hx ↦ g.inDom hx) fun hx ↦ ⟨j, hx⟩
  have key (j) : ∃ E a, Nd p (skip i k j) E a ∧ Nd q j (E ∪ e j) (a ∪ ρ) := by
    obtain ⟨E, a, h, ha, ho⟩ := hp.exists_off hn le_rfl ((Nat.le_add_right i j).trans le_skip) h₀
      (Y := {x | x ∈ ρ}) (fun y hy ↦ hf.sub 0 (hf.mem hy)) hc
    exact ⟨E, a, h, hq.nd.mpr ⟨E, a, h, ha, ho, rfl, rfl⟩⟩
  rintro (hx | ⟨j, hx⟩)
  · obtain ⟨m, hm⟩ := hp.exists_full hx
    obtain ⟨E, a, h, h'⟩ := key m
    exact h'.inDom (ZFSet.mem_union.mpr (.inl (hm _ ((Nat.le_add_left m i).trans le_skip) _ _ h)))
  · obtain ⟨E, a, -, h'⟩ := key j
    exact h'.inDom (ZFSet.mem_union.mpr (.inr hx))

include hp h₀ hf in
/-- **Growing.** The new system is a system of nodes. -/
theorem isSys (hc : {x | x ∈ ρ}.encard ≤ c) (hn : NormFrom T R p c i) : IsSys T R q where
  shape := hq.shape
  sub {j E' b} h x hx := by
    obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
    exact (ZFSet.mem_union.mp hx).elim (fun hx ↦ hp.sub g hx) fun hx ↦ hf.sub j hx
  fin {j E' b} h := by
    obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
    exact ((hp.fin g).union (hf.fin j)).subset fun x hx ↦ ZFSet.mem_union.mp hx
  mem {j E' b} h x hx := by
    obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp (fun hx ↦ hp.mem g hx)
      fun hx ↦ hf.mono (Nat.zero_le j) (hf.mem hx))
  anti {j E' b} h x hx y hy hxy := by
    obtain ⟨E, a, g, ha, ho, rfl, rfl⟩ := hq.nd.mp h
    rcases ZFSet.mem_union.mp hx with hx | hx <;> rcases ZFSet.mem_union.mp hy with hy | hy
    · exact hp.anti g x hx y hy hxy
    · by_cases hE : x ∈ E₀
      · exact (hf.free x ((ha.2 x hE).mp hx) y hy hxy).elim
      · exact (ho x hx hE y hy hxy).elim
    · exact (hf.new (hf.mem hx) (hp.down (g.inDom (hp.mem g hy))
        (hf.sub 0 (hf.mem hx)) hxy)).elim
    · exact hf.anti x hx y hy hxy
  root := by
    refine ⟨_, _, hq.nd_root h₀ hp, fun E' b h ↦ ?_⟩
    obtain ⟨E, a, g, ha, -, rfl, rfl⟩ := hq.nd.mp h
    obtain ⟨rfl, rfl⟩ := hp.eq_of_above h₀ g ha .refl
    exact ⟨rfl, rfl⟩
  level j := by
    refine CohenSymmetry.finite_relation (hp.level (skip i k j))
      (fun z z' ↦ ∃ E a, z = ZFSet.pair E a ∧ z' = ZFSet.pair (E ∪ e j) (a ∪ ρ)) ?_ ?_
    · rintro _ - _ _ ⟨E, a, rfl, rfl⟩ ⟨E', a', he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
    · rintro _ ⟨_, _, rfl, h⟩
      obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
      exact ⟨_, ⟨E, a, rfl, g⟩, E, a, rfl, rfl⟩
  pred {j E' b} h := by
    obtain ⟨E, a, g, ha, ho, rfl, rfl⟩ := hq.nd.mp h
    obtain ⟨E₁, a₁, h₁, ha₁⟩ := hp.exists_pred (i := skip i k j) skip_lt.le g
    refine ⟨_, _, hq.nd.mpr ⟨E₁, a₁, h₁, hp.above_of_above ((Nat.le_add_right i j).trans le_skip)
      h₀ h₁ ha ha₁, fun x hx hxE ↦ ho x ((ha₁.2 x (hp.mem h₁ hx)).mpr hx) hxE, rfl, rfl⟩,
        above hp hf h₁ g ha₁ j.le_succ⟩
  sep {j E' b E'' b'} h h' hc := by
    obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
    obtain ⟨E₁, a₁, h₁, -, -, rfl, rfl⟩ := hq.nd.mp h'
    obtain ⟨rfl, rfl⟩ := hp.sep g h₁ fun x hx hx' ↦ by
      have := hc x (ZFSet.mem_union.mpr (.inl hx)) (ZFSet.mem_union.mpr (.inl hx'))
      have hρ : x ∉ ρ := fun h' ↦ hf.new (hf.mem h') (g.inDom hx)
      simpa [ZFSet.mem_union, hρ] using this
    exact ⟨rfl, rfl⟩
  norm n := by
    obtain ⟨l, -, hl⟩ := hp.exists_normFrom (n + c) 0
    exact ⟨l, fun j hj E a h ↦ hq.norm hp hf hc hl (hj.le.trans ((Nat.le_add_left j i).trans
      le_skip)) h⟩
  succ {j E a} h := hq.norm hp hf hc (by simpa using hn)
    ((Nat.le_add_right i j).trans le_skip) h
  full {x} hx := by
    rcases (hq.inDom_iff hp h₀ hf hc hn).mp hx with hx | ⟨j, hx⟩
    · obtain ⟨m, hm⟩ := hp.exists_full hx
      refine ⟨m, fun {E' b} h ↦ ?_⟩
      obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
      exact ZFSet.mem_union.mpr (.inl (hm _ ((Nat.le_add_left m i).trans le_skip) _ _ g))
    · refine ⟨j, fun {E' b} h ↦ ?_⟩
      obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
      exact ZFSet.mem_union.mpr (.inr hx)
  down {x y} hx hy hxy := by
    refine (hq.inDom_iff hp h₀ hf hc hn).mpr ?_
    rcases (hq.inDom_iff hp h₀ hf hc hn).mp hx with hx | ⟨j, hx⟩
    exacts [.inl (hp.down hx hy hxy), hf.down hx hy hxy]

include hp h₀ hf in
/-- The new system is stronger. -/
theorem below (hc : {x | x ∈ ρ}.encard ≤ c) (hn : NormFrom T R p c i) : Below q p := by
  refine ⟨fun x hx ↦ (hq.inDom_iff hp h₀ hf hc hn).mpr (.inl hx), fun j E' b h ↦ ?_⟩
  obtain ⟨E, a, g, -, -, rfl, rfl⟩ := hq.nd.mp h
  exact ⟨_, E, a, g, trace hf j⟩

end IsGrown

end TopologyByExample.Forcing.CompactLSpaces
