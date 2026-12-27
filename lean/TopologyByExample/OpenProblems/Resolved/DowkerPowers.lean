/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Spaces.RudinPart02
import TopologyByExample.Theorems.Paracompactness

/-!
# The finite powers of Rudin's Dowker space

The points of Rudin's Dowker space `R` are functions `x` on the natural numbers, where `x n` is an
ordinal of uncountable cofinality at most `ω_{n+1}` and these cofinalities are bounded by a common
`ℵ_i`; basic open sets are the products of half-open intervals. Given two points `x` and `y`, let
`z (2 n) = x n` and `z (2 n + 1) = y n`. Since the bounds `ω_{n+1}` increase with `n`, this defines
a point of `R`. The map is an embedding of `R × R` into `R`, and its image is a basic open set, so
it is closed.

So `R × R`, and by induction every finite power of `R`, is homeomorphic to a closed subspace of
`R` and is normal. It contains a closed copy of `R`, so it is not countably paracompact. The
normality of the powers is known: K. P. Hart is credited with the theorem that the space is
homeomorphic to its square, and T. Eisworth, M. Kojman, C. Lambie-Hanson and P. Marun treat all
finite powers of a class of similar spaces. This settles TBE-OP-0967, TBE-OP-0611 and TBE-OP-0418.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.DowkerPowers

open RudinDowker

private theorem omega_half (k : ℕ) :
    Ordinal.omega ((k / 2 : ℕ) + 1) ≤ Ordinal.omega ((k : ℕ) + 1) := by
  refine Ordinal.omega_le_omega.mpr ?_
  gcongr
  exact Nat.div_le_self k 2

/-- Move a coordinate to a later position. -/
private noncomputable def lift (k : ℕ) (a : Coordinate (k / 2)) : Coordinate k :=
  coordinate k (ordinal a) ((ordinal_le a).trans (omega_half k))

private theorem ordinal_lift (k : ℕ) (a : Coordinate (k / 2)) : ordinal (lift k a) = ordinal a :=
  ordinal_coordinate _ _ _

private theorem lift_lt {k : ℕ} {a b : Coordinate (k / 2)} : lift k a < lift k b ↔ a < b := by
  rw [← ordinal_lt_ordinal, ordinal_lift, ordinal_lift, ordinal_lt_ordinal]

private theorem lift_le {k : ℕ} {a b : Coordinate (k / 2)} : lift k a ≤ lift k b ↔ a ≤ b := by
  rw [← ordinal_le_ordinal, ordinal_lift, ordinal_lift, ordinal_le_ordinal]

/-- Two functions at the even and at the odd positions. -/
private noncomputable def interleave (u v : Ambient) : Ambient := fun k =>
  if k % 2 = 0 then lift k (u (k / 2)) else lift k (v (k / 2))

/-- Two points of the space at the even and at the odd positions. -/
private noncomputable def merge (p : Space × Space) : Space where
  coord := interleave p.1.coord p.2.coord
  cofinalities := by
    obtain ⟨i, hi⟩ := p.1.cofinalities
    obtain ⟨j, hj⟩ := p.2.cofinalities
    refine ⟨max i j, fun k => ?_⟩
    have h1 : ℵ_ (i : Ordinal) ≤ ℵ_ ((max i j : ℕ) : Ordinal) :=
      Cardinal.aleph_le_aleph.mpr (by exact_mod_cast le_max_left i j)
    have h2 : ℵ_ (j : Ordinal) ≤ ℵ_ ((max i j : ℕ) : Ordinal) :=
      Cardinal.aleph_le_aleph.mpr (by exact_mod_cast le_max_right i j)
    unfold interleave
    split_ifs
    · rw [ordinal_lift]
      exact ⟨(hi _).1, (hi _).2.trans_le h1⟩
    · rw [ordinal_lift]
      exact ⟨(hj _).1, (hj _).2.trans_le h2⟩

private theorem merge_mem_box {p : Space × Space} {l l' u u' : Ambient} :
    merge p ∈ box (interleave l l') (interleave u u') ↔ p.1 ∈ box l u ∧ p.2 ∈ box l' u' := by
  constructor
  · intro h
    constructor
    · intro n
      have h1 := h (2 * n)
      have h0 : 2 * n % 2 = 0 := Nat.mul_mod_right 2 n
      simp only [merge, interleave, h0, ite_true, lift_lt, lift_le] at h1
      rwa [Nat.mul_div_cancel_left n two_pos] at h1
    · intro n
      have h1 := h (2 * n + 1)
      have h0 : ¬ (2 * n + 1) % 2 = 0 := by lia
      simp only [merge, interleave, h0, ite_false, lift_lt, lift_le] at h1
      rwa [show (2 * n + 1) / 2 = n by lia] at h1
  · rintro ⟨h1, h2⟩ k
    by_cases h0 : k % 2 = 0
    · simp only [merge, interleave, h0, ite_true, lift_lt, lift_le]
      exact h1 _
    · simp only [merge, interleave, h0, ite_false, lift_lt, lift_le]
      exact h2 _

/-- Every function below a merged function is bounded by a merged function. -/
private theorem exists_lower {x y : Space} {l : Ambient}
    (h : merge (x, y) ∈ box l (merge (x, y)).coord) :
    ∃ u v, x ∈ box u x.coord ∧ y ∈ box v y.coord ∧
      box (interleave u v) (merge (x, y)).coord ⊆ box l (merge (x, y)).coord := by
  have key (x : Space) (n k : ℕ) (hk : k / 2 = n) (h : l k < lift k (x.coord (k / 2))) :
      ∃ a : Coordinate n, a < x.coord n ∧ ordinal a = ordinal (l k) := by
    subst hk
    rw [← ordinal_lt_ordinal, ordinal_lift] at h
    refine ⟨coordinate _ (ordinal (l k)) (h.le.trans (ordinal_le _)), ?_, ordinal_coordinate _ _ _⟩
    rwa [← ordinal_lt_ordinal, ordinal_coordinate]
  have h1 (n : ℕ) : ∃ a : Coordinate n, a < x.coord n ∧ ordinal a = ordinal (l (2 * n)) := by
    refine key x n (2 * n) (by lia) ?_
    have := (h (2 * n)).1
    simpa only [merge, interleave, Nat.mul_mod_right, ite_true] using this
  have h2 (n : ℕ) : ∃ a : Coordinate n, a < y.coord n ∧ ordinal a = ordinal (l (2 * n + 1)) := by
    refine key y n (2 * n + 1) (by lia) ?_
    have := (h (2 * n + 1)).1
    have h0 : ¬ (2 * n + 1) % 2 = 0 := by lia
    simpa only [merge, interleave, h0, ite_false] using this
  choose u hu hu' using h1
  choose v hv hv' using h2
  refine ⟨u, v, fun n => ⟨hu n, le_rfl⟩, fun n => ⟨hv n, le_rfl⟩, fun z hz k => ⟨?_, (hz k).2⟩⟩
  refine lt_of_le_of_lt ?_ (hz k).1
  rw [← ordinal_le_ordinal, interleave]
  split_ifs with h0
  · rw [ordinal_lift, hu', show 2 * (k / 2) = k by lia]
  · rw [ordinal_lift, hv', show 2 * (k / 2) + 1 = k by lia]

/-- The largest function with bounds as for merged functions. -/
private noncomputable def cap : Ambient := interleave top top

private theorem range_merge : range merge = box zero cap := by
  ext z
  constructor
  · rintro ⟨p, rfl⟩ k
    refine ⟨zero_lt_coord _ k, ?_⟩
    have h (x : Space) (n : ℕ) : x.coord n ≤ top n := by
      rw [← ordinal_le_ordinal, top, ordinal_coordinate]
      exact ordinal_le _
    by_cases h0 : k % 2 = 0
    · simp only [merge, cap, interleave, h0, ite_true, lift_le]
      exact h _ _
    · simp only [merge, cap, interleave, h0, ite_false, lift_le]
      exact h _ _
  · intro hz
    have hle (k : ℕ) : ordinal (z.coord k) ≤ Ordinal.omega ((k / 2 : ℕ) + 1) := by
      have h1 := ordinal_le_ordinal.mpr (hz k).2
      have h2 : ordinal (cap k) = Ordinal.omega ((k / 2 : ℕ) + 1) := by
        rw [cap, interleave]
        split_ifs
        · rw [ordinal_lift, top, ordinal_coordinate]
        · rw [ordinal_lift, top, ordinal_coordinate]
      exact h1.trans h2.le
    obtain ⟨i, hi⟩ := z.cofinalities
    -- the part of `z` at the positions `f n`
    have part (f : ℕ → ℕ) (hf : ∀ n, f n / 2 = n) :
        ∃ x : Space, ∀ n, ordinal (x.coord n) = ordinal (z.coord (f n)) := by
      have hf' (n : ℕ) : ordinal (z.coord (f n)) ≤ Ordinal.omega ((n : ℕ) + 1) := by
        have := hle (f n)
        rwa [hf n] at this
      refine ⟨⟨fun n => coordinate n _ (hf' n), i, fun n => ?_⟩, fun n =>
        ordinal_coordinate _ _ (hf' n)⟩
      rw [ordinal_coordinate]
      exact hi (f n)
    obtain ⟨x, hx⟩ := part (fun n => 2 * n) fun n => by lia
    obtain ⟨y, hy⟩ := part (fun n => 2 * n + 1) fun n => by lia
    refine ⟨(x, y), Space.ext (funext fun k => le_antisymm ?_ ?_)⟩
    all_goals
      rw [← ordinal_le_ordinal]
      simp only [merge, interleave]
      split_ifs with h0
      · rw [ordinal_lift, hx, show 2 * (k / 2) = k by lia]
      · rw [ordinal_lift, hy, show 2 * (k / 2) + 1 = k by lia]

private theorem isClosedEmbedding_merge : IsClosedEmbedding merge := by
  have hi : IsInducing merge := by
    refine isInducing_iff_nhds.mpr fun ⟨x, y⟩ => le_antisymm ?_ ?_
    · refine tendsto_iff_comap.mp fun U hU => mem_map.mpr ?_
      obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
      obtain ⟨l, hl, hlO⟩ := exists_box_self_subset hO hxO
      obtain ⟨u, v, hu, hv, huv⟩ := exists_lower hl
      refine mem_of_superset (prod_mem_nhds ((isOpen_box u x.coord).mem_nhds hu)
        ((isOpen_box v y.coord).mem_nhds hv)) fun p hp => ?_
      exact hOU (hlO (huv (merge_mem_box.mpr hp)))
    · intro U hU
      obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hU
      obtain ⟨O, hOA, hO, hxO⟩ := mem_nhds_iff.mp hA
      obtain ⟨O', hOB, hO', hyO⟩ := mem_nhds_iff.mp hB
      obtain ⟨u, hu, huO⟩ := exists_box_self_subset hO hxO
      obtain ⟨v, hv, hvO⟩ := exists_box_self_subset hO' hyO
      refine mem_comap.mpr ⟨box (interleave u v) (merge (x, y)).coord,
        (isOpen_box _ _).mem_nhds (merge_mem_box.mpr ⟨hu, hv⟩), fun p hp => hAB ?_⟩
      have := merge_mem_box.mp hp
      exact ⟨hOA (huO this.1), hOB (hvO this.2)⟩
  refine ⟨⟨hi, hi.injective⟩, ?_⟩
  rw [range_merge]
  exact isClosed_box _ _

private theorem exists_isClosedEmbedding (n : ℕ) :
    ∃ f : (Fin (n + 1) → Space) → Space, IsClosedEmbedding f := by
  induction n with
  | zero => exact ⟨_, (Homeomorph.funUnique (Fin 1) Space).isClosedEmbedding⟩
  | succ n ih =>
    obtain ⟨f, hf⟩ := ih
    exact ⟨_, (isClosedEmbedding_merge.comp (hf.prodMap (.id))).comp
      ((Fin.appendHomeomorph (n + 1) 1).symm.trans
        ((Homeomorph.refl _).prodCongr (Homeomorph.funUnique (Fin 1) Space))).isClosedEmbedding⟩

/-- A space with a closed embedding into Rudin's space that contains a closed copy of it is a
Dowker space. -/
private theorem isDowkerSpace {Y : Type} [TopologicalSpace Y] {f : Y → Space}
    (hf : IsClosedEmbedding f) {g : Space → Y} (hg : IsClosedEmbedding g) : IsDowkerSpace Y :=
  ⟨hf.normalSpace, hf.isEmbedding.t1Space, fun _ =>
    not_countablyParacompactSpace hg.countablyParacompactSpace⟩

/-- All finite powers of Rudin's Dowker space are Dowker spaces. -/
theorem op0967 : PearlTopologyProceedings1.PearlP39DowkerSpaceAllFinitePowersDowker := by
  refine ⟨Space, inferInstance, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding m
  refine isDowkerSpace hf (g := fun x _ => x) ?_
  exact Function.LeftInverse.isClosedEmbedding (f := fun p : Fin (m + 1) → Space => p 0)
    (fun _ => rfl) (by fun_prop) (by fun_prop)

private theorem isDowkerSpace_self : IsDowkerSpace Space :=
  isDowkerSpace .id .id

private theorem isDowkerSpace_prod : IsDowkerSpace (Space × Space) :=
  isDowkerSpace isClosedEmbedding_merge (g := fun x => (x, x))
    (Function.LeftInverse.isClosedEmbedding (f := Prod.fst) (fun _ => rfl) (by fun_prop)
      (by fun_prop))

/-- Rudin's Dowker space has a Dowker square. -/
theorem op0611 : GeneralAndOrdered.GalwayDowkerSpaceWithDowkerSquare :=
  ⟨Space, inferInstance, isDowkerSpace_self, isDowkerSpace_prod⟩

/-- Rudin's Dowker space is a normal space with a Dowker square. -/
theorem op0418 : GeneralAndOrdered.GalwayNormalSpaceWithDowkerSquareZfc :=
  ⟨Space, inferInstance, inferInstance, inferInstance, isDowkerSpace_prod⟩

end TopologyByExample.OpenProblems.Resolved.DowkerPowers
