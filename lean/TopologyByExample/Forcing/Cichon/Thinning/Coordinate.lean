/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Cut
public import TopologyByExample.Forcing.Cichon.Thinning.Retain

/-!
# Producing one pair of cardinal characteristics

The first chain produces an escape sequence at the right endpoint. The
second chain produces one at the left endpoint. To bound all small families
in the final domain, at each stage of the second chain we add one bound for
the previous stages inside each old block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {Y s : Set X} {B : Set (Set X)} {ops : Set ((ℕ → X) → X)}
  {b d θ : Cardinal.{u}}

private def boundEach (B : Set (Set X)) (r : X → X → Prop) (v t : Set X) : Prop :=
  ∀ A ∈ B, ∃ y ∈ t, ∀ x ∈ A ∩ v, r x y

private theorem choose_bounds {r : X → X → Prop} (hcov : Covers b d Y B)
    (hloc : ∀ A ∈ B, Bounds r θ A A) {v : Set X} (hv : #v < θ) :
    ∃ t ⊆ Y, #t ≤ d ∧ boundEach B r v t := by
  choose f hf hR using fun A : B ↦ hloc A.val A.property (A.val ∩ v) inter_subset_left
    ((mk_le_mk_of_subset inter_subset_right).trans_lt hv)
  refine ⟨range f, range_subset_iff.mpr fun A ↦ hcov.sub _ A.property (hf A),
    mk_range_le.trans hcov.size, ?_⟩
  exact fun A hA ↦ ⟨f ⟨A, hA⟩, mem_range_self _, hR ⟨A, hA⟩⟩

private theorem collect_bounds {r : X → X → Prop} (hcov : Covers b d Y B)
    (hb : b.IsRegular) (hbd : b ≤ d) {c : b.ord.ToType → Set X} (hc : (⋃ i, c i) ⊆ Y)
    (hex : ∀ i, ∃ t ⊆ c i, #t ≤ d ∧ boundEach B r (before c i) t) :
    ∃ D ⊆ ⋃ i, c i, #D ≤ d ∧ Bounds r b (⋃ i, c i) D := by
  choose t ht hsize hR using hex
  refine ⟨⋃ i, t i, iUnion_mono ht,
    Size.indexed (hb.aleph0_le.trans hbd) ((mk_ord_toType b).le.trans hbd) hsize, ?_⟩
  intro u hu hu'
  obtain ⟨i, hi⟩ := subset_before hb hu hu'
  obtain ⟨A, hA, huA⟩ := hcov.contains u (hu.trans hc) hu'
  obtain ⟨y, hy, h⟩ := hR i A hA
  exact ⟨y, mem_iUnion.mpr ⟨i, hy⟩, fun x hx ↦ h x ⟨huA hx, hi hx⟩⟩

variable {n : ℕ} {p : Targets.{u} n} {h : Heights p}
  {R E : Fin n → X → X → Prop} {i : Fin n}

/-- The second chain covers all families of size below the desired left
endpoint with a family of bounds of size at most the desired right endpoint. -/
private theorem left_cut (hcov : Covers (p.b i) (p.d i) Y B)
    (hloc : BlockBounds h R (i.val + 1) B) (he : Escape (E i) (h.hi i) Y)
    (hop : #ops ≤ p.c) (hc : ClosedUnder ops Y)
    (hs : s ⊆ Y) (hs' : #s ≤ h.lo i) :
    ∃ Z ⊆ Y, s ⊆ Z ∧ ClosedUnder ops Z ∧ Escape (E i) (p.b i) Z ∧
      (∃ D ⊆ Z, #D ≤ p.d i ∧ Bounds (R i) (p.b i) Z D) ∧
      ∃ B', Covers (p.b i) (p.d i) Z B' ∧ BlockBounds h R i.val B' := by
  have hloc' : BlockBounds h R i.val B :=
    fun j hj ↦ hloc j (Nat.lt_succ_of_lt hj)
  have hhi (j : Fin n) (hj : j.val < i.val) : h.hi j ≤ h.lo i :=
    (h.gap j i hj).le
  obtain ⟨c, hY, hseed, hcl, hcov', hloc'', hesc, hnew⟩ :=
    cut_chain (p.b_regular i) (p.uncountable i) le_rfl (p.le i)
      ((p.le_c i).trans (h.above i).le) (h.lo_regular i) (h.lo_power i)
      (h.hi_regular i) (h.lt i) he hcov hloc' hhi
      (fun j hj => Or.inr (h.lo_below i j hj)) (hop.trans (h.above i).le)
      hc hs hs' (boundEach B (R i)) fun _ _ hv ↦
        choose_bounds hcov (hloc i (Nat.lt_succ_self _)) (hv.trans_lt (h.lt i))
  exact ⟨_, hY, hseed, hcl, hesc, collect_bounds hcov (p.b_regular i) (p.le i) hY hnew,
    _, hcov', hloc''⟩

/-- Produce both witnesses at coordinate `i` preserving local bounds for
all earlier coordinates. The two chains need only one long and one short
escape sequence for this coordinate. -/
theorem thin_coordinate (hcov : Covers (p.b i) (p.d i) Y B)
    (hloc : BlockBounds h R (i.val + 1) B) (he : Escape (E i) (h.hi i) Y)
    (hθ : θ.IsRegular) (hlt : h.hi i < θ) (hlong : Escape (E i) θ Y)
    (hop : #ops ≤ p.c) (hc : ClosedUnder ops Y)
    (hs : s ⊆ Y) (hs' : #s ≤ h.lo i) :
    ∃ Z ⊆ Y, s ⊆ Z ∧ ClosedUnder ops Z ∧ Witnesses (R i) (E i) (p.b i) (p.d i) Z ∧
      ∃ B', Covers (p.b i) (p.d i) Z B' ∧ BlockBounds h R i.val B' := by
  have hu := (p.uncountable i).trans_le (p.le i)
  have hhi (j : Fin n) (hj : j.val < i.val + 1) : h.hi j ≤ h.hi i := by
    rcases lt_or_eq_of_le (show j ≤ i from Nat.le_of_lt_succ hj) with hj | rfl
    · exact ((h.gap j i hj).trans (h.lt i)).le
    · exact le_rfl
  have hpow (j : Fin n) (hj : j.val < i.val + 1) :
      h.hi j = h.hi i ∨ h.hi i ^< h.hi j ≤ h.hi i := by
    rcases lt_or_eq_of_le (show j ≤ i from Nat.le_of_lt_succ hj) with h' | rfl
    · exact Or.inr (h.hi_below i j h')
    · exact Or.inl rfl
  have hcδ := (h.above i).trans (h.lt i)
  obtain ⟨a, ha, ha', hkeep⟩ := he.retain le_rfl
  obtain ⟨c, hY, hseed, hcl, hcov', hloc', hesc, -⟩ :=
    cut_chain (p.d_regular i) hu (p.le i) le_rfl ((p.le_c i).trans hcδ.le)
      (h.hi_regular i) (h.hi_power i) hθ hlt hlong hcov hloc hhi hpow (hop.trans hcδ.le) hc
      (union_subset hs ha)
      (Size.union (h.hi_regular i).aleph0_le (hs'.trans (h.lt i).le) ha') (fun _ _ ↦ True)
      fun _ _ _ ↦ ⟨∅, empty_subset _, (mk_eq_zero (∅ : Set X)).le.trans zero_le, trivial⟩
  have he' := hkeep _ hY (subset_union_right.trans hseed)
  obtain ⟨t, ht, ht', hright⟩ := hesc.retain ((p.le_c i).trans (h.above i).le)
  obtain ⟨Z, hZ, hz, hclosed, hl, hbd, hrest⟩ :=
    left_cut (E := E) hcov' hloc' he' hop hcl
      (union_subset (subset_union_left.trans hseed) ht)
      (Size.union (h.lo_regular i).aleph0_le hs' ht')
  exact ⟨Z, hZ.trans hY, subset_union_left.trans hz, hclosed,
    ⟨hbd, hl, hright Z hZ (subset_union_right.trans hz)⟩, hrest⟩

end TopologyByExample.Forcing.Thinning
