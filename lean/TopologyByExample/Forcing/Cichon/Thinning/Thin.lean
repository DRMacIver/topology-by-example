/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Coordinate
public import TopologyByExample.Forcing.Cichon.Thinning.Heights

/-!
# Simultaneous thinning for nested cardinal intervals

Process the coordinates from the innermost interval outwards. Each stage
makes two restrictions and retains the witnesses already constructed.
Finally close a set of size at most the target continuum under the
countable operations. This proves the combinatorial restriction argument
of Goldstern, Kellner, Mejía and Shelah, *Cichoń’s maximum without large
cardinals*, §3, for arbitrary finitely many pairs of relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {n : ℕ} {p : Targets.{u} n} {h : Heights p}
  {R E : Fin n → X → X → Prop} {ops : Set ((ℕ → X) → X)} {seed : Set X}

private def Done (p : Targets.{u} n) (R E : Fin n → X → X → Prop) (m : ℕ) (Y : Set X) : Prop :=
  ∀ j, m ≤ j.val → Witnesses (R j) (E j) (p.b j) (p.d j) Y

private theorem retain_done {Y : Set X} {m : ℕ} {κ : Cardinal.{u}} (hk : p.c ≤ κ)
    (hY : Done p R E m Y) : Retain κ (Done p R E m) Y := by
  have hω := p.c_uncountable.le.trans hk
  unfold Done
  apply Retain.all hω
  intro j
  apply Retain.conditional
  intro hj
  exact (hY j hj).retain hω ((p.le j).trans ((p.le_c j).trans hk)) ((p.le_c j).trans hk)

private def Earlier (h : Heights p) (E : Fin n → X → X → Prop) (i : Fin n)
    (Y : Set X) : Prop :=
  ∀ j, j < i → Escape (E j) (h.hi j) Y ∧
    ∀ k, j < k → k ≤ i → Escape (E j) (h.lo k) Y

private theorem retain_earlier {Y : Set X} {i : Fin n} (he : Earlier h E i Y) :
    Retain (h.lo i) (Earlier h E i) Y := by
  have hω := (h.lo_regular i).aleph0_le
  unfold Earlier
  apply Retain.all hω
  intro j
  apply Retain.conditional
  intro hj
  apply Retain.and ((he j hj).1.retain (h.gap j i hj).le) hω
  apply Retain.all hω
  intro k
  apply Retain.conditional
  intro hk
  apply Retain.conditional
  intro hki
  apply ((he j hj).2 k hk hki).retain
  rcases lt_or_eq_of_le hki with hki | rfl
  · exact ((h.lt k).trans (h.gap k i hki)).le
  · exact le_rfl

private theorem restrict_all (h : Heights p) (R E : Fin n → X → X → Prop)
    (hop : #ops ≤ p.c) (hsize : #seed ≤ p.c) (m : ℕ) (hm : m ≤ n)
    (Y : Set X) (B : Set (Set X)) (hs : seed ⊆ Y) (hcl : ClosedUnder ops Y)
    (hcov : ∀ i, i.val < m → Covers (p.b i) (p.d i) Y B)
    (hloc : BlockBounds h R m B)
    (hself : ∀ j, j.val < m → Escape (E j) (h.hi j) Y)
    (hlo : ∀ j k, j < k → k.val < m → Escape (E j) (h.lo k) Y)
    (hlong : ∀ j, j.val < m → ∃ θ : Cardinal.{u},
      θ.IsRegular ∧ h.hi j < θ ∧ Escape (E j) θ Y)
    (hdone : Done p R E m Y) :
    ∃ Z : Set X, seed ⊆ Z ∧ #Z ≤ p.c ∧ ClosedUnder ops Z ∧ Realises p R E Z := by
  induction m generalizing Y B with
  | zero =>
    obtain ⟨s, hsub, hsmall, hsave⟩ := retain_done le_rfl hdone
    obtain ⟨Z, hZ, hcard, hseed, hc⟩ := hcl.shrink (union_subset hs hsub)
      (Size.union p.c_uncountable.le hsize hsmall) hop p.c_uncountable p.c_power.le
    exact ⟨Z, subset_union_left.trans hseed, hcard, hc,
      fun j ↦ hsave Z hZ (subset_union_right.trans hseed) j (Nat.zero_le _)⟩
  | succ m ih =>
    let i : Fin n := ⟨m, hm⟩
    have hlt : i.val < m + 1 := Nat.lt_succ_self m
    have he : Earlier h E i Y := by
      intro j hj
      exact ⟨hself j (Nat.lt_succ_of_lt hj), fun k hk hki ↦ hlo j k hk
        (Nat.lt_succ_of_le hki)⟩
    have hω := (h.lo_regular i).aleph0_le
    obtain ⟨s, hsub, hsmall, hsave⟩ :=
      (retain_earlier he).and hω (retain_done (h.above i).le hdone)
    obtain ⟨θ, hθ, hhi, hesc⟩ := hlong i hlt
    obtain ⟨Z, hZ, hseed, hc, hw, B', hcov', hloc'⟩ :=
      thin_coordinate (E := E) (hcov i hlt) hloc (hself i hlt) hθ hhi hesc hop hcl
        (union_subset hs hsub) (Size.union hω (hsize.trans (h.above i).le) hsmall)
    obtain ⟨he', hd⟩ := hsave Z hZ (subset_union_right.trans hseed)
    refine ih (Nat.le_of_succ_le hm) Z B' (subset_union_left.trans hseed) hc ?_ hloc'
      (fun j hj ↦ (he' j hj).1) ?_ ?_ ?_
    · intro j hj
      have hji : j < i := hj
      exact hcov'.widen (p.b_mono hji.le) (p.d_anti hji.le)
    · intro j k hjk hk
      have hki : k < i := hk
      exact (he' j (hjk.trans hki)).2 k hjk hki.le
    · intro j hj
      exact ⟨h.lo i, h.lo_regular i, h.gap j i hj, (he' j hj).2 i hj le_rfl⟩
    · intro j hj
      rcases eq_or_lt_of_le (show i ≤ j from hj) with rfl | hij
      · exact hw
      · exact hd j hij

/-- Restrict all the relations at once. The domain can be required to
contain any prescribed set of at most `p.c` elements and to be closed under
at most `p.c` countable operations. All the cardinal arithmetic required,
apart from the continuum equation in `p`, occurs in `h`. -/
theorem thin (h : Heights p) {X : Type u} (bound escape : Fin n → X → X → Prop)
    (ops : Set ((ℕ → X) → X)) (seed : Set X) (hops : #ops ≤ p.c) (hs : #seed ≤ p.c)
    (prep : Prepared h bound escape) :
    ∃ Y : Set X, seed ⊆ Y ∧ #Y ≤ p.c ∧ ClosedUnder ops Y ∧ Realises p bound escape Y := by
  refine restrict_all h bound escape hops hs n le_rfl Set.univ {Set.univ} (subset_univ _)
    (fun _ _ _ _ ↦ mem_univ _) ?_ ?_ (fun j _ ↦ prep.self j)
    (fun j k hjk _ ↦ prep.longer j k hjk)
    (fun j _ ↦ ⟨h.top, h.top_regular, h.below j, prep.top j⟩) ?_
  · intro i _
    refine ⟨fun A _ ↦ subset_univ A, ?_, fun s hs _ ↦ ⟨Set.univ, mem_singleton _, hs⟩⟩
    rw [mk_singleton]
    exact (one_lt_aleph0.trans_le (p.d_regular i).aleph0_le).le
  · intro j _ A hA
    rw [mem_singleton_iff] at hA
    rw [hA]
    exact prep.bounds j
  · exact fun j hj ↦ (j.isLt.not_ge hj).elim

end TopologyByExample.Forcing.Thinning
