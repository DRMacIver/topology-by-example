/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.SouslinTops
import TopologyByExample.Theorems.FleissnerAronszajnNormal

/-!
# A collectionwise Hausdorff tree that is not countably paracompact

Suppose that there is a Souslin tree. Then there is a tree of height `ω₁` with countable levels
which is collectionwise Hausdorff in the tree topology and not countably paracompact.

Take the Souslin tree `T` enlarged by the maximal nodes `top s n`, where `s` is a node whose height
`λ` is zero or a limit and `top s n` lies above `s` on level `λ + ω`.

A closed discrete set contains only countably many nodes of `T`, since the tree has only countable
antichains. The added nodes have pairwise disjoint neighbourhoods, and countable discrete sets can
be separated by induction. So the tree is collectionwise Hausdorff.

The sets `F n = {top s m : m ≥ n}` are closed, they decrease, and their intersection is empty. Let
`c a < a` for each added node `a`. For each `n` the nodes `t` of `T` with `c a < t < a` for some
`a ∈ F n` are dense in `T`. As `T` is a Souslin tree, there is a level such that each node on it
is a limit of such nodes `t`, for all `n`. So a locally finite open cover cannot refine the cover by
the complements of the sets `F n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SouslinTops

open SuslinLine BranchSums

namespace Point

variable {T : BinarySouslinTree}

noncomputable local instance : TopologicalSpace (Point T) :=
  SpecialAronszajn.treeTopology _ fun _ _ _ ↦ lin

private theorem isOpen_iff {U : Set (Point T)} :
    IsOpen U ↔ ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x | s < x ∧ x ≤ t} ⊆ U := Iff.rfl

private theorem isOpen_Iic (p : Point T) : IsOpen (Iic p) := by
  refine isOpen_iff.mpr fun t ht ↦ ?_
  by_cases h : ∀ s, ¬ s < t
  · exact .inl h
  · push Not at h
    obtain ⟨s, hs⟩ := h
    exact .inr ⟨s, hs, fun x hx ↦ hx.2.trans ht⟩

private theorem isOpen_compl_Iic (p : Point T) : IsOpen (Iic p)ᶜ := by
  refine isOpen_iff.mpr fun t ht ↦ .inr ?_
  obtain ⟨r, hr, h⟩ := exists_bound ht
  exact ⟨r, hr, fun x hx ↦ h x hx.1 hx.2⟩

private theorem isOpen_ht_gt (α : OmegaOne) : IsOpen {p : Point T | α < ht p} := by
  refine isOpen_iff.mpr fun t h ↦ .inr ?_
  obtain ⟨r, hr, he⟩ := exists_ht t h
  exact ⟨_, hr, fun x hx ↦ he.symm.trans_lt (ht_lt hx.1)⟩

/-- Each point has small convex open neighbourhoods. -/
private theorem exists_convex {N : Set (Point T)} (hN : IsOpen N) {t : Point T} (ht : t ∈ N) :
    ∃ O, IsOpen O ∧ t ∈ O ∧ O ⊆ N ∧ O ⊆ Iic t ∧ ∀ x ∈ O, ∀ y, x ≤ y → y ≤ t → y ∈ O := by
  rcases isOpen_iff.mp hN t ht with h | ⟨s, hs, h⟩
  · have he : Iic t = {t} := by
      ext x
      exact ⟨fun hx ↦ by_contra fun hne ↦ h x (lt_of_le_of_ne hx hne), fun hx ↦ hx.le⟩
    exact ⟨Iic t, isOpen_Iic t, mem_Iic.mpr le_rfl, he ▸ singleton_subset_iff.mpr ht, subset_rfl,
      fun _ _ _ _ h ↦ h⟩
  · refine ⟨{x | s < x ∧ x ≤ t}, isOpen_iff.mpr fun y hy ↦ .inr ⟨s, hy.1, fun x hx ↦
      ⟨hx.1, hx.2.trans hy.2⟩⟩, ⟨hs, le_rfl⟩, h, fun _ hx ↦ hx.2, fun x hx y hxy hy ↦
      ⟨hx.1.trans_le hxy, hy⟩⟩

/-- The points of a countable discrete set have disjoint neighbourhoods. -/
private theorem exists_separation {D : Set (Point T)} (hc : D.Countable)
    (hD : ∀ p ∈ D, ∃ N, IsOpen N ∧ p ∈ N ∧ N ∩ D ⊆ {p}) :
    ∃ U : Point T → Set (Point T), (∀ p ∈ D, IsOpen (U p) ∧ p ∈ U p ∧ U p ⊆ Iic p) ∧
      D.PairwiseDisjoint U := by
  classical
  have hex (p : Point T) : ∃ O : Set (Point T), p ∈ D → IsOpen O ∧ p ∈ O ∧ O ∩ D ⊆ {p} ∧
      O ⊆ Iic p ∧ ∀ x ∈ O, ∀ y, x ≤ y → y ≤ p → y ∈ O := by
    by_cases hp : p ∈ D
    · obtain ⟨N, hN, hpN, h⟩ := hD p hp
      obtain ⟨O, hO, hpO, hON, h1, h2⟩ := exists_convex hN hpN
      exact ⟨O, fun _ ↦ ⟨hO, hpO, (inter_subset_inter_left _ hON).trans h, h1, h2⟩⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose O hO using hex
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.mp hc
  let F (p : Point T) : Set (Point T) := {q | q ∈ D ∧ e q < e p ∧ ¬ p ≤ q}
  have hF (p) : (F p).Finite := Finite.of_injOn (f := e) (fun q hq ↦ hq.2.1)
    (he.mono fun q hq ↦ hq.1) (finite_Iio (e p))
  let U (p : Point T) : Set (Point T) := O p ∩ ⋂ q ∈ F p, (Iic q)ᶜ
  have key : ∀ p ∈ D, ∀ q ∈ D, e q < e p → Disjoint (U p) (U q) := by
    intro p hp q hq hlt
    refine disjoint_left.mpr fun x hxp hxq ↦ ?_
    have hx1 : x ≤ q := (hO q hq).2.2.2.1 hxq.1
    have hpq : p ≤ q := by
      by_contra hn
      exact mem_iInter₂.mp hxp.2 q ⟨hq, hlt, hn⟩ hx1
    have : p ∈ O q := (hO q hq).2.2.2.2 x hxq.1 p ((hO p hp).2.2.2.1 hxp.1) hpq
    obtain rfl : p = q := (hO q hq).2.2.1 ⟨this, hp⟩
    exact hlt.false
  refine ⟨U, fun p hp ↦ ⟨(hO p hp).1.inter ((hF p).isOpen_biInter fun q _ ↦ isOpen_compl_Iic q),
    ⟨(hO p hp).2.1, mem_iInter₂.mpr fun q hq ↦ hq.2.2⟩,
    inter_subset_left.trans (hO p hp).2.2.2.1⟩, fun p hp q hq hne ↦ ?_⟩
  rcases lt_trichotomy (e p) (e q) with h | h | h
  · exact (key q hq p hp h).symm
  · exact (hne (he hp hq h)).elim
  · exact key p hp q hq h

/-- The added nodes have disjoint neighbourhoods. -/
private theorem exists_tops_separation : ∃ U : Point T → Set (Point T),
    (∀ s n h, IsOpen (U (top s n h)) ∧ top s n h ∈ U (top s n h)) ∧
      ∀ s n h t m k, top s n h ≠ top t m k → Disjoint (U (top s n h)) (U (top t m k)) := by
  have hex (δ : OmegaOne) := exists_separation (T := T)
    (D := {p | ht p = δ ∧ ∃ s n h, p = top s n h}) ((countable_le δ).mono fun p hp ↦ hp.1.le)
    fun p _ ↦ ⟨Iic p, isOpen_Iic p, mem_Iic.mpr le_rfl, by
      rintro _ ⟨hq, -, s, n, h, rfl⟩
      exact (eq_of_top_le hq).symm⟩
  choose U hU hd using hex
  let V : Point T → Set (Point T)
    | node _ => ∅
    | top s n h => U (lim (T.height s)) (top s n h) ∩ {p | T.height s < ht p}
  have hV (s n h) : V (top s n h) =
    U (lim (T.height s)) (top s n h) ∩ {p | T.height s < ht p} := rfl
  have hle (s n h) {x} (hx : x ∈ V (top s n h)) : ht x ≤ lim (T.height s) :=
    ht_mono ((hU _ (top s n h) ⟨rfl, s, n, h, rfl⟩).2.2 hx.1)
  refine ⟨V, fun s n h ↦ ?_, fun s n h t m k hne ↦ ?_⟩
  · obtain ⟨h1, h2, -⟩ := hU _ (top s n h) ⟨rfl, s, n, h, rfl⟩
    exact ⟨h1.inter (isOpen_ht_gt _), h2, lt_lim _⟩
  · rcases lt_trichotomy (T.height s) (T.height t) with h1 | h1 | h1
    · exact disjoint_left.mpr fun x hx hy ↦
        (((hle _ _ _ hx).trans (lim_le k h1)).trans_lt hy.2).false
    · rw [hV, hV, h1]
      exact (hd (lim (T.height t)) (x := top s n h) ⟨congrArg lim h1, s, n, h, rfl⟩
        (y := top t m k) ⟨rfl, t, m, k, rfl⟩ hne).mono inter_subset_left inter_subset_left
    · exact disjoint_left.mpr fun x hx hy ↦
        (((hle _ _ _ hy).trans (lim_le h h1)).trans_lt hx.2).false

/-- A closed discrete set contains no nodes of the Souslin tree above some level. -/
private theorem exists_height_bound {D : Set (Point T)}
    (hD : ∀ p, ∃ N, IsOpen N ∧ p ∈ N ∧ N ∩ D ⊆ {p}) :
    ∃ δ, ∀ t : T.Node, node t ∈ D → T.height t ≤ δ := by
  have h1 (β : OmegaOne) : ∃ α, ∀ t : T.Node, α ≤ T.height t →
      (∀ v, node v ∈ D → ¬ T.Prefix t v) ∨
        ∃ v, node v ∈ D ∧ T.Prefix v t ∧ v ≠ t ∧ β < T.height v := by
    refine exists_level (D := {t | (∀ v, node v ∈ D → ¬ T.Prefix t v) ∨
      ∃ v, node v ∈ D ∧ T.Prefix v t ∧ v ≠ t ∧ β < T.height v}) ?_ fun s ↦ ?_
    · rintro s (hs | ⟨v, hv, hvs, hne, hβ⟩) t hst
      · exact .inl fun v hv htv ↦ hs v hv (T.prefix_trans hst htv)
      · refine .inr ⟨v, hv, T.prefix_trans hvs hst, ?_, hβ⟩
        rintro rfl
        exact hne (SouslinSuccessors.eq_of_prefix hvs hst.1)
    · obtain ⟨b, hb, hβ⟩ : ∃ b, T.height s ≤ b ∧ β < b :=
        ⟨Order.succ (max (T.height s) β), (le_max_left _ _).trans (Order.le_succ _),
          (le_max_right _ _).trans_lt (Order.lt_succ _)⟩
      obtain ⟨s', hs', hss'⟩ := T.normal s b hb
      by_cases h2 : ∃ v, node v ∈ D ∧ T.Prefix s' v
      · obtain ⟨v, hv, hs'v⟩ := h2
        by_cases h3 : ∃ w, node w ∈ D ∧ T.Prefix (T.left v) w
        · obtain ⟨w, hw, hvw⟩ := h3
          refine ⟨w, .inr ⟨v, hv, T.prefix_trans (T.prefix_left v) hvw, ?_,
            (hs' ▸ hβ).trans_le hs'v.1⟩, T.prefix_trans hss' (T.prefix_trans hs'v
              (T.prefix_trans (T.prefix_left v) hvw))⟩
          rintro rfl
          exact (hvw.1.trans_lt' (T.height_left v ▸ Order.lt_succ _)).false
        · push Not at h3
          exact ⟨T.left v, .inl h3, T.prefix_trans hss' (T.prefix_trans hs'v (T.prefix_left v))⟩
      · push Not at h2
        exact ⟨s', .inl h2, hss'⟩
  choose g hg using h1
  obtain ⟨δ, h0, hδ⟩ := exists_closed (fun _ ↦ g) ⊥
  refine ⟨δ, fun v hv ↦ ?_⟩
  by_contra! hlt
  obtain ⟨t, ht, htv⟩ := T.initial v δ hlt.le
  obtain ⟨N, hN, htN, hND⟩ := hD (node t)
  rcases isOpen_iff.mp hN _ htN with h | ⟨r, hr, h⟩
  · obtain ⟨s, hs, -⟩ := exists_ht (node t) (h0.trans_eq ht.symm)
    exact h _ hs
  · obtain ⟨γ, hγ, hrγ, hgγ⟩ := hδ (Point.ht r) ((ht_lt hr).trans_eq ht)
    rcases hg γ t ((hgγ 0).le.trans_eq ht.symm) with h2 | ⟨w, hw, hwt, hne, hγw⟩
    · exact h2 v hv htv
    · have hwt' : node w ≤ node t := hwt
      have : node w ∈ N := h ⟨lt_of_ht hr.le hwt' (hrγ.trans hγw), hwt'⟩
      have := hND ⟨this, hw⟩
      injection this with this
      exact hne this

private theorem isCollectionwiseHausdorff : IsCollectionwiseHausdorff (Point T) := by
  classical
  intro D hc hd
  have hD (p) : ∃ N, IsOpen N ∧ p ∈ N ∧ N ∩ D ⊆ {p} := by
    by_cases hp : p ∈ D
    · obtain ⟨N, hN, h⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd p hp
      exact ⟨N, hN, (h.symm ▸ mem_singleton p : p ∈ N ∩ D).1, h.le⟩
    · exact ⟨Dᶜ, hc.isOpen_compl, hp, by simp⟩
  obtain ⟨δ, hδ⟩ := exists_height_bound hD
  obtain ⟨U, hU, hUd⟩ := exists_separation (D := {p | p ∈ D ∧ ht p ≤ δ})
    ((countable_le δ).mono fun p hp ↦ hp.2) fun p _ ↦ by
      obtain ⟨N, hN, hp, h⟩ := hD p
      exact ⟨N, hN, hp, (inter_subset_inter_right N
        (show {p | p ∈ D ∧ ht p ≤ δ} ⊆ D from fun _ h ↦ h.1)).trans h⟩
  obtain ⟨V, hV, hVd⟩ := exists_tops_separation (T := T)
  have htop (p) (hp : p ∈ D) (h : ¬ ht p ≤ δ) : ∃ s n h, p = top s n h := by
    cases p with
    | node t => exact (h (hδ t hp)).elim
    | top s n k => exact ⟨s, n, k, rfl⟩
  refine ⟨fun p ↦ if ht p.val ≤ δ then U p else V p ∩ {q | δ < ht q}, fun ⟨p, hp⟩ ↦ ?_,
    fun ⟨p, hp⟩ ⟨q, hq⟩ hne ↦ ?_⟩
  · dsimp only
    split_ifs with h
    · exact ⟨(hU p ⟨hp, h⟩).1, (hU p ⟨hp, h⟩).2.1⟩
    · obtain ⟨s, n, k, rfl⟩ := htop p hp h
      exact ⟨(hV s n k).1.inter (isOpen_ht_gt δ), (hV s n k).2, not_le.mp h⟩
  · have hne' : p ≠ q := fun h ↦ hne (Subtype.ext h)
    have hlow (p) (hp : p ∈ D) (h : ht p ≤ δ) (x) (hx : x ∈ U p) : ht x ≤ δ :=
      (ht_mono ((hU p ⟨hp, h⟩).2.2 hx)).trans h
    dsimp only
    split_ifs with h k k
    · exact hUd ⟨hp, h⟩ ⟨hq, k⟩ hne'
    · exact disjoint_left.mpr fun x hx hy ↦ (hlow p hp h x hx).not_gt hy.2
    · exact disjoint_left.mpr fun x hx hy ↦ (hlow q hq k x hy).not_gt hx.2
    · obtain ⟨s, n, h', rfl⟩ := htop p hp h
      obtain ⟨t, m, k', rfl⟩ := htop q hq k
      exact (hVd s n h' t m k' hne').mono inter_subset_left inter_subset_left

/-- If a node is chosen below each added node, then some node of the Souslin tree is a limit of
nodes in the corresponding intervals below added nodes with arbitrarily large index. -/
private theorem exists_limit (c : Point T → Point T) (hc : ∀ s n h, c (top s n h) < top s n h) :
    ∃ x : Point T, ∀ N, IsOpen N → x ∈ N → ∀ n, ∃ s m h, n ≤ m ∧
      ∃ y ∈ N, c (top s m h) < y ∧ y ≤ top s m h := by
  have h1 (n : ℕ) (β : OmegaOne) : ∃ α, ∀ t : T.Node, α ≤ T.height t →
      ∃ v, T.Prefix v t ∧ β < T.height v ∧ ∃ s m h, n ≤ m ∧ c (top s m h) < node v ∧
        node v ≤ top s m h := by
    refine exists_level (D := {t | ∃ v, T.Prefix v t ∧ β < T.height v ∧ ∃ s m h, n ≤ m ∧
      c (top s m h) < node v ∧ node v ≤ top s m h}) ?_ fun s ↦ ?_
    · rintro s ⟨v, hvs, h⟩ t hst
      exact ⟨v, T.prefix_trans hvs hst, h⟩
    · have hb : max (T.height s) β < lim (max (T.height s) β) := lt_lim _
      obtain ⟨u, hu, hsu⟩ := T.normal s _ ((le_max_left _ _).trans hb.le)
      have hl : Lim (T.height u) := hu ▸ lim_lim _
      obtain ⟨k, hk⟩ := exists_lt_plus (ht_lt (hc u n hl))
      have hle : node (up u n k) ≤ top u n hl := ⟨k, T.prefix_refl _⟩
      have huk : T.Prefix u (up u n k) := up_mono u n (Nat.zero_le k)
      exact ⟨up u n k, ⟨up u n k, T.prefix_refl _,
        (((le_max_right _ _).trans_lt hb).trans_eq hu.symm).trans_le huk.1, u, n, hl, le_rfl,
        lt_of_ht (hc u n hl).le hle (hk.trans_eq (height_up _ _ _).symm), hle⟩,
        T.prefix_trans hsu huk⟩
  choose g hg using h1
  obtain ⟨δ, h0, hδ⟩ := exists_closed g ⊥
  obtain ⟨t, ht⟩ := exists_node T δ
  refine ⟨node t, fun N hN htN n ↦ ?_⟩
  rcases isOpen_iff.mp hN _ htN with h | ⟨r, hr, h⟩
  · obtain ⟨s, hs, -⟩ := exists_ht (node t) (h0.trans_eq ht.symm)
    exact (h _ hs).elim
  · obtain ⟨γ, hγ, hrγ, hgγ⟩ := hδ (Point.ht r) ((ht_lt hr).trans_eq ht)
    obtain ⟨v, hvt, hγv, s, m, k, hm, h2, h3⟩ := hg n γ t ((hgγ n).le.trans_eq ht.symm)
    have hvt' : node v ≤ node t := hvt
    exact ⟨s, m, k, hm, node v, h ⟨lt_of_ht hr.le hvt' (hrγ.trans hγv), hvt'⟩, h2, h3⟩

private theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace (Point T) := by
  intro hP
  let F (n : ℕ) : Set (Point T) := {p | ∃ s m h, n ≤ m ∧ p = top s m h}
  have hF (n) : IsOpen (F n)ᶜ := by
    refine isOpen_iff.mpr fun p hp ↦ ?_
    by_cases h : ∀ s, ¬ s < p
    · exact .inl h
    · push Not at h
      obtain ⟨r, hr⟩ := h
      refine .inr ⟨r, hr, ?_⟩
      rintro _ hx ⟨s, m, h, hm, rfl⟩
      exact hp ⟨s, m, h, hm, eq_of_top_le hx.2⟩
  obtain ⟨V, hVo, hVc, hVl, hVr⟩ := hP.locallyFinite_refinement (range fun n ↦ (F n)ᶜ)
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact hF n) (by
      refine eq_univ_of_forall fun p ↦ ?_
      cases p with
      | node t =>
        refine ⟨_, ⟨0, rfl⟩, ?_⟩
        rintro ⟨s, m, h, -, he⟩
        cases he
      | top s n h =>
        refine ⟨_, ⟨n + 1, rfl⟩, ?_⟩
        rintro ⟨t, m, k, hm, he⟩
        cases he
        omega)
  have hbd (v : V) : ∃ n, ∀ s m h, top s m h ∈ (v : Set (Point T)) → m < n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVr v v.property
    exact ⟨n, fun s m h hv ↦ by_contra fun hnm ↦ hn hv ⟨s, m, h, not_lt.mp hnm, rfl⟩⟩
  choose M hM using hbd
  have hex (p : Point T) : ∃ v : V, p ∈ (v : Set (Point T)) := by
    obtain ⟨v, hv, hp⟩ := (hVc ▸ mem_univ p : p ∈ ⋃₀ V)
    exact ⟨⟨v, hv⟩, hp⟩
  choose v hv using hex
  have hcex (p : Point T) : ∃ r, ∀ s n h, p = top s n h →
      r < p ∧ {x | r < x ∧ x ≤ p} ⊆ (v p : Set (Point T)) := by
    cases p with
    | node t => exact ⟨node t, fun s n h he ↦ by cases he⟩
    | top s n h =>
      rcases isOpen_iff.mp (hVo _ (v (top s n h)).property) _ (hv _) with h1 | ⟨r, hr, h1⟩
      · exact (h1 (node s) (lt_of_ht (r := top s n h) ⟨0, T.prefix_refl _⟩ le_rfl
          (lt_lim _))).elim
      · exact ⟨r, fun _ _ _ _ ↦ ⟨hr, h1⟩⟩
  choose c hc using hcex
  obtain ⟨x, hx⟩ := exists_limit c fun s n h ↦ (hc _ s n h rfl).1
  obtain ⟨N, hN, hfin⟩ := hVl x
  obtain ⟨O, hON, hO, hxO⟩ := mem_nhds_iff.mp hN
  obtain ⟨B, hB⟩ := (hfin.image M).bddAbove
  obtain ⟨s, m, h, hm, y, hyO, hy1, hy2⟩ := hx O hO hxO B
  have h1 : M (v (top s m h)) ≤ B :=
    hB (mem_image_of_mem M ⟨y, (hc _ s m h rfl).2 ⟨hy1, hy2⟩, hON hyO⟩)
  exact ((hM _ s m h (hv _)).trans_le (h1.trans hm)).false

/-- If there is a Souslin tree, then some tree of height `ω₁` with countable levels is
collectionwise Hausdorff and not countably paracompact in the tree topology. -/
public theorem _root_.TopologyByExample.OpenProblems.Resolved.SouslinTops.op3687_not_of_souslin
    (h : ExistsBinarySouslinTree) :
    ¬ Opit1SetTheoretic.WatsonCwhOmegaOneTreeCountablyParacompact := by
  obtain ⟨T⟩ := h
  intro hW
  refine not_countablyParacompactSpace (T := T) (hW (Point T) ht (fun _ _ ↦ ht_lt)
    (fun t β hβ ↦ ?_) (fun _ _ _ ↦ lin) (fun α ↦ ⟨(countable_le α).mono fun p hp ↦ hp.le, ?_⟩)
    (fun _ ↦ isOpen_iff) isCollectionwiseHausdorff)
  · obtain ⟨s, hs, he⟩ := exists_ht t hβ
    exact ⟨_, hs, he⟩
  · obtain ⟨t, ht⟩ := exists_node T α
    exact ⟨node t, ht⟩

end Point

end TopologyByExample.OpenProblems.Resolved.SouslinTops
