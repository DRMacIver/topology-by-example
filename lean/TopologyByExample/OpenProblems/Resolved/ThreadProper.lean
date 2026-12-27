/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThreadPoset
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Countable
import Mathlib.Topology.Bases

/-!
# The partial order for closed threads is proper

We show that the partial order of `ThreadPoset` is proper. In the properness game the second
player collects countably many conditions, such that for each collected condition `p`, each dense
set `D` which has been played and each set `W` of a countable family of open sets there is a
collected extension of `p` in `D` with new points only in `W`, if there is any extension of this
form. Finally a point `x` is chosen such that its value is the supremum of the values which have
been considered, and a sequence of collected conditions is chosen such that the new points converge
to `x`. The sequence has an upper bound.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.ThreadPFA

open TopologyByExample.SetTheory

variable {X : Type} [TopologicalSpace X] {f : X → OmegaOne} {F : Set (Set X)}

/-- The positions in the game: countably many conditions, a countable ordinal and a point. -/
structure Position (f : X → OmegaOne) (F : Set (Set X)) where
  /-- The collected conditions. -/
  R : Set (Cond f F)
  /-- A bound for the values which have been considered. -/
  a : OmegaOne
  /-- The last point. -/
  x : X
  countable : R.Countable

/-- One move of the second player. The sets `G φ` consist of points which lie in many of the
neighbourhoods given by `φ`, the sets `H p D` consist of points such that there are extensions of
`p` in `D` with new points nearby, and `B a` is a countable family of open sets. -/
structure Move (G : Promise X → Set X) (H : Cond f F → Set (Cond f F) → Set X)
    (B : OmegaOne → Set (Set X)) (L : List (Set (Cond f F))) (s t : Position f F) : Prop where
  sub : s.R ⊆ t.R
  bound : ∀ p ∈ t.R, ∀ y ∈ p.K, f y < t.a
  lt : s.a < f t.x
  lt' : f t.x < t.a
  close : ∀ p ∈ s.R, ∀ D ∈ L, ∀ W ∈ B s.a, (∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ W) →
    ∃ q ∈ t.R, q ∈ D ∧ p ≤ q ∧ q.K \ p.K ⊆ W
  good : ∀ p ∈ t.R, ∀ φ ∈ p.P, t.x ∈ G φ
  near : ∀ p ∈ t.R, ∀ D ∈ L, t.x ∈ lim f (H p D)

theorem exists_move (hF : Big f F) (h : Layered f) {G : Promise X → Set X} (hG : ∀ φ, G φ ∈ F)
    {H : Cond f F → Set (Cond f F) → Set X} (hH : ∀ p D, H p D ∈ F)
    {B : OmegaOne → Set (Set X)} (hB : ∀ a, (B a).Countable) (L : List (Set (Cond f F)))
    (s : Position f F) : ∃ t, Move G H B L s t := by
  have h1 : ∀ (p : Cond f F) (D : Set (Cond f F)) (W : Set X), ∃ q,
      (∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ W) → q ∈ D ∧ p ≤ q ∧ q.K \ p.K ⊆ W := by
    intro p D W
    by_cases hq : ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ W
    · obtain ⟨q, hq⟩ := hq
      exact ⟨q, fun _ ↦ hq⟩
    · exact ⟨p, fun h ↦ (hq h).elim⟩
  choose e he using h1
  have hL : {D | D ∈ L}.Countable := (List.finite_toSet L).countable
  let R : Set (Cond f F) := s.R ∪
    (fun z : Cond f F × Set (Cond f F) × Set X ↦ e z.1 z.2.1 z.2.2) '' (s.R ×ˢ {D | D ∈ L} ×ˢ B s.a)
  have hR : R.Countable :=
    s.countable.union ((s.countable.prod (hL.prod (hB s.a))).image _)
  have h2 : (⋃ p ∈ R, G '' p.P ∪ (fun D ↦ lim f (H p D)) '' {D | D ∈ L}).Countable :=
    hR.biUnion fun p _ ↦ (p.countable.image _).union (hL.image _)
  obtain ⟨x, hx, hxa⟩ := hF.unb _ (hF.sInter h h2 (by
    refine iUnion₂_subset fun p _ ↦ union_subset ?_ ?_
    · rintro _ ⟨φ, -, rfl⟩
      exact hG φ
    · rintro _ ⟨D, -, rfl⟩
      exact (hF.pos (hH p D)).lim_mem hF h)) s.a
  choose b hb using fun p : Cond f F ↦ p.bdd
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hR.image b)
  refine ⟨⟨R, succ (c ⊔ f x), x, hR⟩, subset_union_left, fun p hp y hy ↦ ?_, hxa, ?_, ?_, ?_, ?_⟩
  · exact lt_succ_iff.2 (((hb p y hy).trans (hc ⟨p, hp, rfl⟩)).trans le_sup_left)
  · exact lt_succ_iff.2 le_sup_right
  · intro p hp D hD W hW hq
    exact ⟨e p D W, .inr ⟨(p, D, W), ⟨hp, hD, hW⟩, rfl⟩, he p D W hq⟩
  · exact fun p hp φ hφ ↦ hx _ (mem_iUnion₂.2 ⟨p, hp, .inl ⟨φ, hφ, rfl⟩⟩)
  · exact fun p hp D hD ↦ hx _ (mem_iUnion₂.2 ⟨p, hp, .inr ⟨D, hD, rfl⟩⟩)

/-- Each point has a decreasing sequence of open neighbourhoods which is a base at this point. -/
theorem Layered.exists_nhds (h : Layered f) (x : X) : ∃ V : ℕ → Set X, Antitone V ∧
    (∀ n, IsOpen (V n) ∧ x ∈ V n) ∧ ∀ O, IsOpen O → x ∈ O → ∃ n, V n ⊆ O := by
  obtain ⟨B, hB, hB1, hB2⟩ := h.base (f x)
  have h1 : (𝓝 x).HasBasis (fun W : Set X ↦ W ∈ B ∧ x ∈ W) id := by
    refine ⟨fun O ↦ ⟨fun hO ↦ ?_, ?_⟩⟩
    · obtain ⟨W, hW, hxW, hWO⟩ := hB2 x le_rfl _ isOpen_interior (mem_interior_iff_mem_nhds.2 hO)
      exact ⟨W, ⟨hW, hxW⟩, hWO.trans interior_subset⟩
    · rintro ⟨W, ⟨hW, hxW⟩, hWO⟩
      exact mem_of_superset ((hB1 W hW).mem_nhds hxW) hWO
  have : (𝓝 x).IsCountablyGenerated :=
    HasCountableBasis.isCountablyGenerated ⟨h1, hB.mono (sep_subset _ _)⟩
  obtain ⟨V, hV, hV'⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  refine ⟨V, hV'.antitone, fun n ↦ ⟨(hV n).2, (hV n).1⟩, fun O hO hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hV'.mem_iff.1 (hO.mem_nhds hx)
  exact ⟨n, hn⟩

/-- A sequence of conditions in a countable set which meets given dense sets and has an upper
bound. -/
theorem exists_fusion [T2Space X] {R : Set (Cond f F)} (hR : R.Countable) (hF : Big f F)
    (h : Layered f) {D : ℕ → Set (Cond f F)} {x : X} (h1 : ∀ p ∈ R, ∀ y ∈ p.K, f y < f x)
    (h2 : ∀ p ∈ R, ∀ φ ∈ p.P, Pos F {y ∈ φ.1 | x ∈ φ.2 y})
    (h3 : ∀ p ∈ R, ∀ n, ∀ V, IsOpen V → x ∈ V → ∃ q ∈ R, q ∈ D n ∧ p ≤ q ∧ q.K \ p.K ⊆ V)
    {p₀ : Cond f F} (hp₀ : p₀ ∈ R) :
    ∃ q, p₀ ≤ q ∧ ∀ n, ∃ p ∈ R, p ∈ D n ∧ p ≤ q := by
  obtain ⟨V, hV, hV1, hV2⟩ := h.exists_nhds x
  obtain ⟨g, hg⟩ : ∃ g : ℕ → Cond f F × Promise X, ∀ p ∈ R, ∀ φ ∈ p.P, ∃ i, g i = (p, φ) := by
    have h4 : (⋃ p ∈ R, (fun φ ↦ (p, φ)) '' p.P).Countable :=
      hR.biUnion fun p _ ↦ p.countable.image _
    have : Nonempty (Cond f F × Promise X) := ⟨(p₀, (∅, fun _ ↦ ∅))⟩
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.1 h4
    exact ⟨g, fun p hp φ hφ ↦ hg (mem_iUnion₂.2 ⟨p, hp, φ, hφ, rfl⟩)⟩
  -- one step of the construction
  have step : ∀ (m : ℕ) (s : {s : Cond f F × ℕ // s.1 ∈ R}), ∃ t : {t : Cond f F × ℕ // t.1 ∈ R},
      s.val.1 ≤ t.val.1 ∧ t.val.1 ∈ D m ∧ s.val.2 ≤ t.val.2 ∧ m ≤ t.val.2 ∧
      t.val.1.K \ s.val.1.K ⊆ V t.val.2 ∧ ∀ r φ, g m.unpair.1 = (r, φ) → φ ∈ r.P → r ≤ s.val.1 →
        Pos F {y ∈ φ.1 | s.val.1.K \ r.K ⊆ φ.2 y ∧ V t.val.2 ⊆ φ.2 y} := by
    rintro m ⟨⟨p, k⟩, hp⟩
    obtain ⟨j, hj⟩ : ∃ j, ∀ r φ, g m.unpair.1 = (r, φ) → φ ∈ r.P → r ≤ p →
        Pos F {y ∈ φ.1 | p.K \ r.K ⊆ φ.2 y ∧ V j ⊆ φ.2 y} := by
      rcases g m.unpair.1 with ⟨r, φ⟩
      by_cases h4 : φ ∈ r.P ∧ r ≤ p
      · obtain ⟨hφ, hrp⟩ := h4
        have h5 := h2 p hp _ (hrp.2.2 φ hφ)
        have h6 := (h5.mono (T := ⋃ j, {y ∈ φ.1 | p.K \ r.K ⊆ φ.2 y ∧ V j ⊆ φ.2 y})
          fun y hy ↦ by
            obtain ⟨j, hj⟩ := hV2 _ ((r.prom φ hφ).2 y hy.1.1).1 hy.2
            exact mem_iUnion.2 ⟨j, hy.1.1, hy.1.2, hj⟩).exists_of_iUnion hF h
        obtain ⟨j, hj⟩ := h6
        refine ⟨j, fun r' φ' h7 _ _ ↦ ?_⟩
        cases h7
        exact hj
      · exact ⟨0, fun r' φ' h5 h6 h7 ↦ (h4 (by cases h5; exact ⟨h6, h7⟩)).elim⟩
    let k' := k ⊔ (m ⊔ j)
    obtain ⟨q, hq, hqD, hpq, hqV⟩ := h3 p hp m _ (hV1 k').1 (hV1 k').2
    refine ⟨⟨(q, k'), hq⟩, hpq, hqD, le_sup_left, le_sup_left.trans le_sup_right, hqV,
      fun r φ h5 h6 h7 ↦ (hj r φ h5 h6 h7).mono fun y hy ↦ ⟨hy.1, hy.2.1, ?_⟩⟩
    exact (hV (le_sup_right.trans le_sup_right)).trans hy.2.2
  choose t ht1 ht2 ht3 ht4 ht5 ht6 using step
  let s : ℕ → {s : Cond f F × ℕ // s.1 ∈ R} := fun n ↦ Nat.rec ⟨(p₀, 0), hp₀⟩ (fun m s ↦ t m s) n
  let p : ℕ → Cond f F := fun n ↦ (s n).val.1
  let k : ℕ → ℕ := fun n ↦ (s n).val.2
  have hp : Monotone p := monotone_nat_of_le_succ fun n ↦ ht1 n (s n)
  have hk : Monotone k := monotone_nat_of_le_succ fun n ↦ ht3 n (s n)
  have hnew : ∀ m, ∀ j ≥ m, (p j).K \ (p m).K ⊆ V (k (m + 1)) := by
    intro m j hj
    induction j, hj using Nat.le_induction with
    | base => exact fun y hy ↦ (hy.2 hy.1).elim
    | succ j hj ih =>
      rw [← diff_union (hp hj).1 (hp (Nat.le_succ j)).1]
      exact union_subset ih ((ht5 j (s j)).trans (hV (hk (by omega : m + 1 ≤ j + 1))))
  obtain ⟨q, hq⟩ := Cond.exists_limit hp (fun n ↦ h1 _ (s n).property) (fun O hO hxO ↦ by
      obtain ⟨m, hm⟩ := hV2 O hO hxO
      exact ⟨m, fun j hj ↦ (hnew m j hj).trans ((hV (ht4 m (s m))).trans hm)⟩)
    fun n φ hφ ↦ by
      obtain ⟨i, hi⟩ := hg _ (s n).property φ hφ
      have hin : n ≤ Nat.pair i n := Nat.right_le_pair i n
      refine ⟨Nat.pair i n, hin, _, (hV1 _).2, hnew _, ?_⟩
      exact ht6 (Nat.pair i n) (s (Nat.pair i n)) (p n) φ (by rwa [Nat.unpair_pair]) hφ (hp hin)
  exact ⟨q, hq 0, fun n ↦ ⟨p (n + 1), (s (n + 1)).property, ht2 n (s n), hq (n + 1)⟩⟩

/-- The partial order is proper. -/
theorem isProper [T2Space X] (hF : Big f F) (h : Layered f) : IsProper (Cond f F) := by
  intro p₀
  have h1 : ∀ φ : Promise X, ∃ A ∈ F, IsPromise F φ → ∀ z ∈ A, Pos F {x ∈ φ.1 | z ∈ φ.2 x} := by
    intro φ
    by_cases hφ : IsPromise F φ
    · obtain ⟨A, hA, h2⟩ := hφ.1.exists_good hF h hφ.2
      exact ⟨A, hA, fun _ ↦ h2⟩
    · exact ⟨_, hF.univ, fun h ↦ (hφ h).elim⟩
  have h2 : ∀ (p : Cond f F) (D : Set (Cond f F)), ∃ A ∈ F, IsCofinal D →
      ∀ z ∈ A, ∀ V, IsOpen V → z ∈ V → ∃ q ∈ D, p ≤ q ∧ q.K \ p.K ⊆ V := by
    intro p D
    by_cases hD : IsCofinal D
    · obtain ⟨A, hA, h2⟩ := p.exists_near hF hD
      exact ⟨A, hA, fun _ ↦ h2⟩
    · exact ⟨_, hF.univ, fun h ↦ (hD h).elim⟩
  choose G hG hG' using h1
  choose H hH hH' using h2
  choose B hB hB1 hB2 using h.base
  choose mv hmv using exists_move hF h hG hH hB
  obtain ⟨x₀⟩ := h.nonempty
  let run : List (Set (Cond f F)) → Position f F := fun L ↦
    List.rec ⟨{p₀}, ⊥, x₀, countable_singleton _⟩ (fun D L s ↦ mv (D :: L) s) L
  refine ⟨fun L ↦ (run L.reverse).R, fun L ↦ (run _).countable, fun D hD ↦ ?_⟩
  let L : ℕ → List (Set (Cond f F)) := fun n ↦ ((List.range n).map D).reverse
  let s : ℕ → Position f F := fun n ↦ run (L n)
  have hL : ∀ n, L (n + 1) = D n :: L n := fun n ↦ by
    simp [L, List.range_succ]
  have hs : ∀ n, Move G H B (D n :: L n) (s n) (s (n + 1)) := fun n ↦ by
    have h3 : s (n + 1) = mv (D n :: L n) (s n) := by
      change run (L (n + 1)) = _
      rw [hL]
    rw [h3]
    exact hmv _ _
  have hDL : ∀ j n, j ≤ n → D j ∈ D n :: L n := fun j n hj ↦ by
    rw [← hL, List.mem_reverse, List.mem_map]
    exact ⟨j, List.mem_range.2 (by omega), rfl⟩
  have hR : Monotone fun n ↦ (s n).R := monotone_nat_of_le_succ fun n ↦ (hs n).sub
  have ha : StrictMono fun n ↦ (s n).a :=
    strictMono_nat_of_lt_succ fun n ↦ (hs n).lt.trans (hs n).lt'
  have hx : StrictMono (f ∘ fun n ↦ (s (n + 1)).x) :=
    strictMono_nat_of_lt_succ fun n ↦ (hs n).lt'.trans (hs (n + 1)).lt
  obtain ⟨x, hx1, hx2, hx3⟩ := h.exists_cluster hx
  have hcl : ∀ C, IsClosed C → ∀ N, (∀ n ≥ N, (s (n + 1)).x ∈ C) → x ∈ C := fun C hC N hN ↦ by
    by_contra h3
    obtain ⟨n, hn, h4⟩ := hx1 _ hC.isOpen_compl h3 N
    exact h4 (hN n hn)
  let R : Set (Cond f F) := ⋃ n, (s n).R
  have hmem : ∀ p ∈ R, ∀ N, ∃ n ≥ N, p ∈ (s n).R := fun p hp N ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact ⟨n ⊔ N, le_sup_right, hR le_sup_left hn⟩
  have f1 : ∀ p ∈ R, ∀ y ∈ p.K, f y < f x := by
    intro p hp y hy
    obtain ⟨n, hn, h3⟩ := hmem p hp 1
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    exact (((hs m).bound p h3 y hy).trans (hs (m + 1)).lt).trans (hx2 (m + 1))
  have f2 : ∀ p ∈ R, ∀ φ ∈ p.P, Pos F {y ∈ φ.1 | x ∈ φ.2 y} := by
    intro p hp φ hφ
    obtain ⟨N, hN⟩ := mem_iUnion.1 hp
    refine hG' φ (p.prom φ hφ) x (hcl _ (hF.closed _ (hG φ)) N fun n hn ↦ ?_)
    exact (hs n).good p (hR (by omega : N ≤ n + 1) hN) φ hφ
  have f3 : ∀ p ∈ R, ∀ n, ∀ V, IsOpen V → x ∈ V →
      ∃ q ∈ R, q ∈ D n ∧ p ≤ q ∧ q.K \ p.K ⊆ V := by
    intro p hp j V hV hxV
    obtain ⟨N, hN⟩ := mem_iUnion.1 hp
    have h3 : x ∈ lim f (H p (D j)) := by
      refine hcl _ (hF.closed _ ((hF.pos (hH p (D j))).lim_mem hF h)) (N ⊔ j) fun n hn ↦ ?_
      have hn1 : N ≤ n := le_sup_left.trans hn
      have hn2 : j ≤ n := le_sup_right.trans hn
      exact (hs n).near p (hR (by omega : N ≤ n + 1) hN) _ (hDL j n hn2)
    obtain ⟨z, hz, hzV, hzx⟩ := h3 V hV hxV
    obtain ⟨m, hm⟩ := hx3 _ hzx
    let n := N ⊔ j ⊔ (m + 2)
    have hn1 : N ≤ n := le_sup_left.trans le_sup_left
    have hn2 : j ≤ n := le_sup_right.trans le_sup_left
    have hn3 : m + 2 ≤ n := le_sup_right
    have hzn : f z ≤ (s n).a :=
      (hm.trans (((hs (m)).lt').trans_le (ha.monotone (by omega : m + 1 ≤ n)))).le
    obtain ⟨W, hW, hzW, hWV⟩ := hB2 (s n).a z hzn V hV hzV
    obtain ⟨q, hq, hqD, hpq, hqW⟩ := (hs n).close p (hR hn1 hN) (D j) (hDL j n hn2) W hW
      (hH' p (D j) (hD j) z hz W (hB1 _ W hW) hzW)
    exact ⟨q, mem_iUnion.2 ⟨n + 1, hq⟩, hqD, hpq, hqW.trans hWV⟩
  obtain ⟨q, hq, hq'⟩ := exists_fusion (R := R) (D := D) (x := x)
    (countable_iUnion fun n ↦ (s n).countable) hF h f1 f2 f3 (mem_iUnion.2 ⟨0, mem_singleton p₀⟩)
  refine ⟨q, hq, fun n r hqr ↦ ?_⟩
  obtain ⟨p, hpR, hpD, hpq⟩ := hq' n
  obtain ⟨m, hm⟩ := mem_iUnion.1 hpR
  exact ⟨p, ⟨hpD, mem_iUnion.2 ⟨m, hR (Nat.le_succ m) hm⟩⟩, r, le_rfl, hpq.trans hqr⟩

end TopologyByExample.OpenProblems.Resolved.ThreadPFA
