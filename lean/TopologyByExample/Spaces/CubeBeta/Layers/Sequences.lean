/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Basis
public import TopologyByExample.Spaces.CubeBeta.Layers.Limits
public import TopologyByExample.Spaces.CubeBeta.Layers.Structure

/-!
# Sequence tests and compact subsets of levels

The joint and full points require separate arguments. We also obtain
finiteness estimates for compact sets in the fibre construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Sequence tests at the countable pieces

For the fibre topology, countably many joints in other integer levels
can be omitted by one open set. Indeed their domains all lie in a fixed
countable set. Horizontal cones and the uniform upper tails then give
a countable family of sequence tests.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {n : ℤ} {p : Piece P}

/-- Omit small domains contained in a given countable set at other levels. -/
theorem avoid_open (hs : P.style = .fiber) (n k : ℤ) {Q : Set P.B} (hQ : Q.Countable) :
    IsOpen (rows fun m (q : Piece P) ↦ m = n ∨ (k ≤ m ∧ ¬q.dom ⊆ Q)) := by
  obtain ⟨b, hb⟩ := P.outside hQ
  refine rows_open hs _ k ?_ fun m hm t ↦ .inr ⟨hm, fun h ↦ hb (h trivial)⟩
  intro m r hr
  rcases hr with h | ⟨h, hn⟩
  · exact ⟨∅, by simp, fun _ _ _ ↦ .inl h⟩
  obtain ⟨c, hc, hn⟩ := not_subset.mp hn
  exact ⟨{c}, by simpa, fun q _ hq ↦ .inr ⟨h,
    fun h' ↦ hn (h' (hq (Finset.mem_singleton_self _)))⟩⟩

theorem sequence_domains (u : ℕ → Core P) :
    ∃ Q : Set P.B, Q.Countable ∧ ∀ i, (u i).piece.dom = univ ∨ (u i).piece.dom ⊆ Q := by
  let I := {i | (u i).piece.dom ∈ P.d.family}
  exact ⟨_, (to_countable I).biUnion (t := fun i _ ↦ (u i).piece.dom)
    (fun i hi ↦ P.d.small _ hi), fun i ↦ (u i).piece.valid.symm.imp_right fun h ↦
    subset_iUnion₂_of_subset i h Subset.rfl⟩

/-- At a level point restrict attention to the given horizontal cone,
permitting only high full points and the top in the fibre case. -/
def window (n : ℤ) (p : Piece P) (F : Finset P.B) (k : ℤ) : Set (Core P) :=
  cone n p ∩ cyl p F ∩ {y | P.style = .fiber →
    y ∈ rows (fun m (q : Piece P) ↦ m = n ∨ (k ≤ m ∧ q.dom = univ))}

theorem window_small {U : Set (Core P)} (ho : IsOpen U) (hx : node n p ∈ U) :
    ∃ (F : Finset P.B) (k : ℤ), (F : Set P.B) ⊆ p.dom ∧ window n p F k ⊆ U := by
  classical
  obtain ⟨F, hf, hh⟩ := row_test ho hx
  cases hs : P.style with
  | cross =>
    exact ⟨F, 0, hf, fun _ hy ↦ hh _ (atRow_of_cone hs hy.1.1) hy.1.2⟩
  | fiber =>
    obtain ⟨G, k, hg, hk⟩ := fibre_tail hs ho hx
    refine ⟨F ∪ G, k, by rw [Finset.coe_union]; exact union_subset hf hg, fun y hy ↦ ?_⟩
    have h := hy.2 hs
    have hG := Match.down hy.1.2 Finset.subset_union_right
    cases y with
    | tip t => exact (hk t hG).1
    | node m q =>
      rcases h with h | ⟨hm, hq⟩
      · subst m
        exact hh _ (.inl ⟨q, level_cone.mp hy.1.1, rfl⟩)
          (Match.down hy.1.2 Finset.subset_union_left)
      obtain ⟨t, ht⟩ := choose_full q
      rw [eq_full hq ht] at hG ⊢
      exact (hk _ hG).2 _ hm

theorem window_eventually {u : ℕ → Core P} (hu : Tendsto u atTop (𝓝 (node n p)))
    {F : Finset P.B} (hf : (F : Set P.B) ⊆ p.dom) (k : ℤ) :
    ∀ᶠ i in atTop, u i ∈ window n p F k := by
  have hc := hu.eventually ((cone_open n p).mem_nhds (self_cone ..))
  have hm := hu.eventually ((cyl_open p F).mem_nhds (x := node n p) (match_self hf))
  refine (hc.and hm).and ?_
  by_cases hs : P.style = .fiber
  · obtain ⟨Q, hQ, h⟩ := sequence_domains u
    have ho := avoid_open hs n k hQ
    filter_upwards [hu (ho.mem_nhds (x := node n p) (Or.inl rfl))] with i hi
    intro _
    have hi' := h i
    rw [mem_preimage] at hi
    cases he : u i <;> rw [he] at hi hi'
    · exact Or.imp_right (fun hh ↦ ⟨hh.1, hi'.resolve_right hh.2⟩) hi
    trivial
  exact Eventually.of_forall fun _ h ↦ (hs h).elim

theorem window_mono {F G : Finset P.B} {k m : ℤ} (hf : F ⊆ G) (hk : k ≤ m) :
    window n p G m ⊆ window n p F k := by
  rintro y ⟨⟨hc, hh⟩, he⟩
  refine ⟨⟨hc, Match.down hh hf⟩, fun h ↦ ?_⟩
  specialize he h
  cases y with
  | tip _ => trivial
  | node _ _ => exact Or.imp_right (fun h' ↦ ⟨hk.trans h'.1, h'.2⟩) he

theorem small_tests (n : ℤ) (hd : p.dom ∈ P.d.family) : SequenceTests (node n p) := by
  obtain ⟨f, hf, he⟩ := exhaust (P.d.small _ hd)
  refine ⟨fun i ↦ window n p (f i) i, ?_, fun u hu i ↦ window_eventually hu (hf i) i⟩
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, k, hF, hk⟩ := window_small ho hx
  obtain ⟨i, hi, hi'⟩ := ((he F hF).and (eventually_ge_atTop k.toNat)).exists
  exact ⟨i, (window_mono hi (show k ≤ (i : ℤ) by omega)).trans (hk.trans hv)⟩

end Core

end

/-! ## Convergence at full assignments

A countable family of partial assignments misses one coordinate outside
the union of their small domains. Hence a sequence approaching a full
assignment eventually consists of full assignments. Their values have
to converge in the top space and so eventually stabilize.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {x : Core P} {t : P.T} {u : ℕ → Core P}

theorem eventually_full (hu : Tendsto u atTop (𝓝 x)) (hx : x.piece = full t) :
    ∀ᶠ i in atTop, (u i).piece = full t := by
  choose v hv using fun i ↦ (u i).piece.choose_full
  have hv' : Tendsto v atTop (𝓝 t) := by
    intro U hU
    obtain ⟨F, h⟩ := band_basis hU
    have hm : x ∈ cyl (full t) F := hx.symm ▸ (match_full t F)
    exact (hu.eventually ((cyl_open _ _).mem_nhds hm)).mono fun i hi ↦ h (Match.up hi (hv i))
  obtain ⟨Q, hQ, hd⟩ := sequence_domains u
  obtain ⟨b, hb⟩ := P.outside hQ
  have hm : x ∈ cyl (full t) {b} := by
    change x.piece.Match _ _
    rw [hx]
    exact match_full _ _
  filter_upwards [P.still v t hv', hu.eventually ((cyl_open _ _).mem_nhds hm)] with i hi hi'
  have he := (hd i).resolve_right fun h ↦ hb (h (Match.left hi' (Finset.mem_singleton_self _)))
  rw [eq_full he (hv i), hi]

theorem cross_full_constant (hs : P.style = .cross) {n : ℤ}
    (hu : Tendsto u atTop (𝓝 (node n (full t)))) :
    ∀ᶠ i in atTop, u i = node n (full t) := by
  filter_upwards [eventually_full hu rfl, hu.eventually ((cone_open _ _).mem_nhds
    (self_cone n (full t)))] with i hi hh
  obtain ⟨p, hp, he⟩ := cone_cross hs hh (fun hc ↦ hc.not_le hi.le)
  rw [he] at hi ⊢
  exact congrArg _ hi

theorem full_tests (n : ℤ) (t : P.T) : SequenceTests (node n (full t)) := by
  let B (i : ℕ) := window n (full t) ∅ i ∩ {x | x.piece = full t}
  refine ⟨B, ?_, fun u hu i ↦ (window_eventually hu (by simp) i).and (eventually_full hu rfl)⟩
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, k, _, hk⟩ := window_small ho hx
  refine ⟨k.toNat, fun y hy ↦ hv (hk ?_)⟩
  have he : y.piece = full t := hy.2
  have hw : y ∈ window n (full t) ∅ k :=
    window_mono (Finset.Subset.refl _) (by omega : k ≤ (k.toNat : ℤ)) hy.1
  exact ⟨⟨hw.1.1, show y.piece.Match _ _ from he.symm ▸ match_full _ _⟩, hw.2⟩

theorem tip_tests (t : P.T) : SequenceTests (tip t) := by
  let B (i : ℕ) := {y : Core P | Above i y ∧ y.piece = full t}
  refine ⟨B, ?_, fun u hu i ↦ (hu.eventually ((above_open i).mem_nhds
    (x := tip t) trivial)).and (eventually_full hu rfl)⟩
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, k, hk⟩ := tip_tail ho hx
  refine ⟨k.toNat, ?_⟩
  rintro (⟨m, q⟩ | v) ⟨ha, he⟩
  · have h : (k.toNat : ℤ) < m := ha
    rw [show q = full t from he]
    exact hv ((hk t (match_full _ _)).2 m (by omega))
  rw [full_injective (show full v = full t from he)]
  exact hv hx

theorem tests (x : Core P) : SequenceTests x := by
  cases x with
  | tip t => exact tip_tests t
  | node n p =>
    rcases p.forms with ⟨t, D, rfl⟩ | ⟨t, rfl⟩
    · exact small_tests n D.property
    exact full_tests n t

end Core

end

/-! ## Compact sets and the integer levels

In the fibre construction an entire integer level is closed. A compact
set meets the small pieces in only finitely many levels. Otherwise a
sequence choosing one per level would have a cluster point, but its
domains have countable union and away from one level they can all be
removed by a single open set.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {K : Set (Core P)}

theorem row_closed (hs : P.style = .fiber) (n : ℤ) : IsClosed (row P n) := by
  have he : (row P n)ᶜ = rows (fun m _ ↦ m ≠ n) := by
    ext x
    cases x with
    | tip _ => simp [row, rows]
    | node m q => simp [row, rows, ne_comm]
  rw [← isOpen_compl_iff, he]
  exact rows_open hs _ (n + 1) (fun _ _ h ↦ ⟨∅, by simp, fun _ _ _ ↦ h⟩)
    fun _ hm _ ↦ by omega

theorem node_closed (hs : P.style = .fiber) (n : ℤ) (p : Piece P) :
    IsClosed {node n p} := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
  by_cases h : y ∈ row P n
  · obtain ⟨q, rfl⟩ := h
    have hn : q ≠ p := fun he ↦ hy (congrArg _ he)
    obtain ⟨U, V, hu, _, hx, hk, he⟩ := separate_row (n := n) hn
    exact mem_of_superset (hu.mem_nhds hx) fun _ h' h'' ↦ he p (h'' ▸ h') hk
  exact mem_of_superset ((row_closed hs n).isOpen_compl.mem_nhds h) (compl_subset_compl.mpr
    (singleton_subset_iff.mpr (mem_range_self p)))

/-- The integer levels of small pieces occurring in a set. -/
def jointLevels (K : Set (Core P)) : Set ℤ :=
  {n | ∃ p : Piece P, node n p ∈ K ∧ p.dom ∈ P.d.family}

theorem finite_jointLevels (hs : P.style = .fiber) (hk : IsCompact K) :
    (jointLevels K).Finite := by
  by_contra hn
  let e := Set.Infinite.natEmbedding _ hn
  choose p hK hd using fun i ↦ (e i).property
  let Q := ⋃ i, (p i).dom
  have hQ : Q.Countable := countable_iUnion fun i ↦ P.d.small _ (hd i)
  let u (i : ℕ) := node (e i).val (p i)
  obtain ⟨x, _, hx⟩ := hk.exists_mapClusterPt (u := u) (f := atTop)
    (le_principal_iff.mpr (mem_map.mpr (Eventually.of_forall hK)))
  have h (n : ℤ) : x ∈ rows (fun m (q : Piece P) ↦ m = n ∨ (0 ≤ m ∧ ¬q.dom ⊆ Q)) → False := by
    intro h'
    have hh := mapClusterPt_iff_frequently.mp hx _ ((avoid_open hs n 0 hQ).mem_nhds h')
    have hf : ∃ᶠ i in atTop, (e i).val = n :=
      hh.mono fun i hi ↦ Or.resolve_right hi fun h'' ↦ h''.2 (subset_iUnion (fun j ↦ (p j).dom) i)
    obtain ⟨i, hi⟩ := hf.exists
    obtain ⟨j, hj, hh⟩ := (hf.and_eventually (eventually_gt_atTop i)).exists
    exact hh.ne (e.injective (Subtype.ext (hi.trans hj.symm)))
  cases x with
  | tip _ => exact h 0 trivial
  | node n _ => exact h n (Or.inl rfl)

theorem unique_row_limit (hs : P.style = .fiber) {n : ℤ} {f : Ultrafilter (Core P)}
    (h : row P n ∈ f) {x y} (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y) : x = y := by
  have hm {z : Core P} (hz : f.toFilter ≤ 𝓝 z) : z ∈ row P n :=
    (row_closed hs n).mem_of_tendsto (show Tendsto id f.toFilter (𝓝 z) from by simpa)
      (show ∀ᶠ x in f.toFilter, id x ∈ row P n from h)
  obtain ⟨p, rfl⟩ := hm hx
  obtain ⟨q, rfl⟩ := hm hy
  by_contra hn
  obtain ⟨U, V, hu, hv, hp, hq, he⟩ :=
    separate_row (n := n) (show p ≠ q from fun h' ↦ hn (congrArg _ h'))
  obtain ⟨_, ⟨r, rfl⟩, hr, hr'⟩ := Filter.nonempty_of_mem
    (inter_mem h (inter_mem (hx (hu.mem_nhds hp)) (hy (hv.mem_nhds hq))))
  exact he r hr hr'

end Core

end

end TopologyByExample.CubeBeta.Layers
