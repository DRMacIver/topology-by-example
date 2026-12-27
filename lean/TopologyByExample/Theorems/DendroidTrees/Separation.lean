/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DendroidTrees.Paths
import Mathlib.Tactic.Linarith

/-!
# Clopen cuts in the contact graph

A connected component of a restricted union that touches two members gives a
walk between them inside that union. Thus separation by connected components
in the original space supplies the clopen cut in the compact vertex space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
It was integrated into the library by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendroidTrees.Family

variable {X V : Type} [MetricSpace X] [TopologicalSpace V]

private theorem partition {A B Z : Set X} (hz : IsCompact Z)
    (ha : IsClosed A) (hb : IsClosed B) (haz : A ⊆ Z) (hbz : B ⊆ Z)
    (hn : ∀ K ⊆ Z, IsCompact K → IsConnected K → (K ∩ A).Nonempty → ¬ (K ∩ B).Nonempty) :
    ∃ U W : Set X, IsClosed U ∧ IsClosed W ∧ Disjoint U W ∧ A ⊆ U ∧ B ⊆ W ∧ Z ⊆ U ∪ W := by
  let : CompactSpace Z := isCompact_iff_compactSpace.mp hz
  let q : Z → ConnectedComponents Z := ConnectedComponents.mk
  have hq : Continuous q := ConnectedComponents.continuous_coe
  let M (T : Set X) := q '' (Subtype.val ⁻¹' T)
  have hma : IsClosed (M A) := ((ha.preimage continuous_subtypeVal).isCompact.image hq).isClosed
  have hmb : IsClosed (M B) := ((hb.preimage continuous_subtypeVal).isCompact.image hq).isClosed
  have hsub : M A ⊆ (M B)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hyx : y ∈ connectedComponent x := ConnectedComponents.coe_eq_coe'.mp he
    exact hn (Subtype.val '' connectedComponent x) (by rintro _ ⟨z, _, rfl⟩; exact z.property)
      (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      ⟨x.val, ⟨x, mem_connectedComponent, rfl⟩, hx⟩ ⟨y.val, ⟨y, hyx, rfl⟩, hy⟩
  obtain ⟨C, hc, hac, hbc⟩ := exists_clopen_of_closed_subset_open hma hmb.isOpen_compl hsub
  refine ⟨Subtype.val '' (q ⁻¹' C), Subtype.val '' (q ⁻¹' Cᶜ),
    ((hc.isClosed.preimage hq).isCompact.image continuous_subtypeVal).isClosed,
    ((hc.compl.isClosed.preimage hq).isCompact.image continuous_subtypeVal).isClosed,
    ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hy ((Subtype.ext he : y = x).symm ▸ hx)
  · exact fun x hx ↦ ⟨⟨x, haz hx⟩, hac ⟨⟨x, haz hx⟩, hx, rfl⟩, rfl⟩
  · exact fun y hy ↦ ⟨⟨y, hbz hy⟩, fun e ↦ hbc e ⟨⟨y, hbz hy⟩, hy, rfl⟩, rfl⟩
  · intro x hx
    by_cases h : q ⟨x, hx⟩ ∈ C
    · exact .inl ⟨⟨x, hx⟩, h, rfl⟩
    · exact .inr ⟨⟨x, hx⟩, h, rfl⟩

variable [CompactSpace X] [CompactSpace V] [T2Space V] [TotallySeparatedSpace V]

/-- A finite connected union suffices to join two members in any closed
connected union that contains them. -/
theorem finite_inside (d : Family X V) (hX : Dendroids.Dendroid X)
    {B : Set V} (hb : IsClosed B) (hcb : IsConnected (d.body B)) (v w : V)
    (hv : v ∈ B) (hw : w ∈ B) :
    ∃ A ⊆ B, A.Finite ∧ IsConnected (d.body A) ∧ v ∈ A ∧ w ∈ A := by
  obtain ⟨A, ha, hc, h₁, h₂⟩ := d.finite_connection hX v w
  refine ⟨A ∩ B, inter_subset_right, ha.subset inter_subset_left, ?_, ⟨h₁, hv⟩, ⟨h₂, hw⟩⟩
  refine ⟨(d.conn v).nonempty.mono (subset ⟨h₁, hv⟩), ?_⟩
  rw [← inter_body (hereditary hX) ha hb hc hcb ⟨v, h₁, hv⟩]
  exact hereditary hX _ _ (d.compact ha.isClosed) hc.isPreconnected (d.compact hb)
    hcb.isPreconnected

/-- Closed unions containing a root and an endpoint contain all unavoidable vertices. -/
theorem required_closed (d : Family X V) (hX : Dendroids.Dendroid X)
    {B : Set V} (hb : IsClosed B) (hcb : IsConnected (d.body B)) {o x y : V}
    (ho : o ∈ B) (hx : x ∈ B) (hy : d.required o y x) : y ∈ B := by
  obtain ⟨A, hsub, ha, hc, h₁, h₂⟩ := d.finite_inside hX hb hcb o x ho hx
  exact hsub (hy A ha hc h₁ h₂)

/-- Clopen cuts detect disconnection in every clopen induced contact graph. -/
theorem cuts (d : Family X V) (hX : Dendroids.Dendroid X) (o : V) : (d.graph o).Cuts := by
  intro A B W ha hb hw haw hbw h
  have ha' : A ⊆ Wᶜ := fun _ e ↦ disjoint_left.mp haw e
  have hb' : B ⊆ Wᶜ := fun _ e ↦ disjoint_left.mp hbw e
  have hn (K : Set X) (hs : K ⊆ d.body (Wᶜ)) (hk : IsCompact K) (hkc : IsConnected K)
      (h₁ : (K ∩ d.body A).Nonempty) (h₂ : (K ∩ d.body B).Nonempty) : False := by
    obtain ⟨x, hx, hxa⟩ := h₁
    obtain ⟨y, hy, hyb⟩ := h₂
    obtain ⟨a, hax, hda⟩ := mem.mp hxa
    obtain ⟨b, hby, hdb⟩ := mem.mp hyb
    obtain ⟨L, hsub, hl, hc, hal, hbl⟩ := d.finite_inside hX
      (d.closed_hits hw.compl.isClosed hk.isClosed) (d.connected_hits hkc hs) a b
      ⟨ha' hax, x, hda, hx⟩ ⟨hb' hby, y, hdb, hy⟩
    obtain ⟨n, p, hp, he, hp'⟩ := walk_of_connected hl hc hal hbl o
    obtain ⟨i, hi, hwi⟩ := h a hax n p hp (he.symm ▸ hby)
    exact (hsub (hp' i hi)).1 hwi
  obtain ⟨U, T, hu, ht, hut, hau, hbt, hcov⟩ := partition (d.compact hw.compl.isClosed)
    (d.compact ha).isClosed (d.compact hb).isClosed (mono ha') (mono hb') hn
  let L := d.hits Wᶜ U
  have hl : IsClosed L := d.closed_hits hw.compl.isClosed hu
  have sub (v : V) (hv : v ∈ L) : d.D v ⊆ U := by
    intro x hx
    rcases hcov (subset hv.1 hx) with hxu | hxt
    · exact hxu
    obtain ⟨z, _, hzu, hzt⟩ :=
      isPreconnected_closed_iff.mp (d.conn v).isPreconnected U T hu ht
        ((subset hv.1).trans hcov) hv.2 ⟨x, hx, hxt⟩
    exact (disjoint_left.mp hut hzu hzt).elim
  have hc : Lᶜ = W ∪ d.hits Wᶜ T := by
    ext v
    constructor
    · intro hv
      by_cases e : v ∈ W
      · exact .inl e
      obtain ⟨x, hx⟩ := (d.conn v).nonempty
      exact .inr ⟨e, x, hx, (hcov (subset (show v ∈ Wᶜ from e) hx)).resolve_left
        fun he ↦ hv ⟨e, x, hx, he⟩⟩
    · rintro (hv | ⟨_, x, hx, hxt⟩) hv'
      · exact hv'.1 hv
      exact disjoint_left.mp hut (sub v hv' hx) hxt
  refine ⟨L, ⟨hl, isClosed_compl_iff.mp ?_⟩, ?_, ?_, ?_⟩
  · rw [hc]
    exact hw.isClosed.union (d.closed_hits hw.compl.isClosed ht)
  · intro v hv
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact ⟨ha' hv, x, hx, hau (subset hv hx)⟩
  · apply disjoint_left.mpr
    intro v hv hv'
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact disjoint_left.mp hut (sub v hv' hx) (hbt (subset hv hx))
  · rintro v hv w hww ⟨x, hx, hy⟩
    exact ⟨fun h₁ ↦ ⟨hww, x, hy, sub _ h₁ hx⟩, fun h₂ ↦ ⟨hv, x, hx, sub _ h₂ hy⟩⟩

end TopologyByExample.DendroidTrees.Family

end

/-!
# Excluding infinite rays in the compact contact graph

The cluster set of a ray must contain a tail of the ray. Indeed a finite
connection to one cluster vertex, together with any closed tail, contains
every root path to the tail. On the other hand, countably many closed sets
cover the vertex space, each meeting the ray only finitely often. These are
obtained by taking connected components away from a member of the ray.
Baire category gives the contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.DendroidTrees

variable {V : Type} [TopologicalSpace V] {G : RootedGraph V}

/-- From any infinite chain of strict descendants, extract a ray that takes
one step at each level. -/
theorem RootedGraph.Paths.ray (t : G.Paths)
    (hn : ¬ WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p) :
    ∃ a : ℕ → V, Function.Injective a ∧ (∀ n, G.adj (a n) (a (n+1))) ∧
      ∀ i j, i ≤ j → G.ancestor (a i) (a j) := by
  rw [wellFounded_iff_isEmpty_descending_chain, not_isEmpty_iff] at hn
  obtain ⟨⟨b, hb⟩⟩ := hn
  have lt (n : ℕ) : t.height (b n) < t.height (b (n + 1)) :=
    t.lower (hb n).1 (fun e ↦ (hb n).2 (e ▸ t.refl (b n)))
  have hn (n : ℕ) : n ≤ t.height (b n) := by
    induction n with
    | zero => omega
    | succ n ih => exact ih.trans_lt (lt n)
  choose p hp he using fun n ↦ t.shortest (b n)
  let a (n : ℕ) := p n n
  have ha (n : ℕ) : t.height (a n) = n :=
    t.exact_height (hp n) (by rw [he]) n (hn n)
  have hac (n : ℕ) : G.ancestor (a n) (b n) := by
    have e := t.along (hp n) (by rw [he]) n _ (hn n) le_rfl
    rwa [he] at e
  have eq (n : ℕ) : a n = p (n+1) n := by
    have h₁ := t.trans _ _ _ (hac n) (hb n).1
    have h₂ := t.along (hp (n+1)) (by rw [he]) n _ (Nat.le_of_succ_le (hn (n+1))) le_rfl
    rw [he] at h₂
    have h₃ := t.exact_height (hp (n+1)) (by rw [he]) n (Nat.le_of_succ_le (hn (n+1)))
    by_contra hne
    rcases t.chain _ _ _ h₁ h₂ with h | h
    · have h' := t.lower h hne
      rw [h₃, ha] at h'
      exact h'.false
    · have h' := t.lower h (Ne.symm hne)
      rw [h₃, ha] at h'
      exact h'.false
  refine ⟨a, fun i j e ↦ (ha i).symm.trans ((congrArg t.height e).trans (ha j)), ?_, ?_⟩
  · intro n
    rw [eq n]
    exact (hp (n+1)).2 n (hn (n+1))
  · intro i j h
    induction j, h using Nat.le_induction with
    | base => exact t.refl _
    | succ j _ ih =>
      apply t.trans _ _ _ ih
      rw [eq j]
      exact t.along (hp (j+1)) (by rw [he]) j (j+1) (Nat.le_succ j) (hn (j+1))

namespace Family

variable {X : Type} [MetricSpace X] [CompactSpace X] [CompactSpace V] [T2Space V]
    [TotallySeparatedSpace V] (d : Family X V)

omit [TotallySeparatedSpace V] in
/-- Taking the closure of a family with connected union preserves connectedness. -/
theorem connected_closure {A : Set V} (hc : IsConnected (d.body A)) :
    IsConnected (d.body (closure A)) := by
  have hs : closure (d.body A) ⊆ d.body (closure A) :=
    closure_minimal (mono subset_closure) (d.compact isClosed_closure).isClosed
  have he : d.hits (closure A) (closure (d.body A)) = closure A := by
    refine Subset.antisymm (fun _ hx ↦ hx.1) (closure_minimal ?_
      (d.closed_hits isClosed_closure isClosed_closure))
    intro v hv
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact ⟨subset_closure hv, x, hx, subset_closure (subset hv hx)⟩
  have h := d.connected_hits hc.closure hs
  rwa [he] at h

private theorem recurrent (hX : Dendroids.Dendroid X) (o : V) (a : ℕ → V)
    (hi : Function.Injective a) (he : ∀ n, (d.graph o).adj (a n) (a (n + 1)))
    (ha : ∀ i j, i ≤ j → d.required o (a i) (a j)) :
    ∃ C : Set V, IsClosed C ∧ C.Nonempty ∧
      (∃ N, ∀ i > N, a i ∈ C) ∧ ∀ n, C ⊆ closure (a '' Ici n) := by
  let E (n : ℕ) := closure (a '' Ici n)
  have hn (n : ℕ) : a n ∈ E n := subset_closure ⟨n, self_mem_Ici, rfl⟩
  have hc (n : ℕ) : IsConnected (d.body (E n)) := by
    apply d.connected_closure
    have h : d.body (a '' Ici n) = ⋃ j ∈ Ici n, d.D (a j) := by
      ext z
      simp only [body, mem_image, mem_Ici, iUnion_exists, biUnion_and', iUnion_iUnion_eq_right,
          mem_iUnion, exists_prop]
    rw [h]
    exact IsConnected.biUnion_of_chain nonempty_Ici ordConnected_Ici
      (fun _ _ ↦ d.conn _) (fun j _ _ ↦ he j)
  have hne := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed E
    (fun n ↦ closure_mono (image_mono (Ici_subset_Ici.mpr (Nat.le_succ n))))
    (fun n ↦ ⟨a n, hn n⟩) isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  refine ⟨⋂ n, E n, isClosed_iInter (fun _ ↦ isClosed_closure), hne, ?_, iInter_subset E⟩
  obtain ⟨y, hy⟩ := hne
  obtain ⟨A, hA, hca, ho, hya⟩ := d.finite_connection hX o y
  obtain ⟨N, hN⟩ := (hA.preimage hi.injOn).bddAbove
  refine ⟨N, ?_⟩
  intro i hni
  apply mem_iInter.mpr
  intro n
  have hc' : IsConnected (d.body (A ∪ E n)) := by
    obtain ⟨x, hx⟩ := (d.conn y).nonempty
    rw [union]
    exact IsConnected.union ⟨x, subset hya hx, subset (mem_iInter.mp hy n) hx⟩ hca (hc n)
  let j := max i n
  have hj : a j ∈ E n := subset_closure ⟨j, show n ≤ j from le_max_right _ _, rfl⟩
  have h := d.required_closed hX (hA.isClosed.union (show IsClosed (E n) from isClosed_closure))
    hc' (.inl ho) (.inr hj) (ha i j (le_max_left _ _))
  exact h.resolve_left fun e ↦ hni.not_ge (hN (show i ∈ a ⁻¹' A from e))

/-- Given a compact connected set through the root, all later contacts are
excluded once a single ray vertex is missed. -/
private theorem bounded_hits (hX : Dendroids.Dendroid X) (o : V) (a : ℕ → V)
    (ha : ∀ i j, i ≤ j → d.required o (a i) (a j))
    {x : X} (hx : x ∈ d.D o) {K : Set X} (hk : IsCompact K) (hc : IsConnected K)
    (hxk : x ∈ K) {j : ℕ} (hj : Disjoint K (d.D (a j))) :
    ∀ i ≥ j, a i ∉ d.hits univ K := by
  intro i hi h
  have hsub : K ⊆ d.body univ := by
    intro z _
    obtain ⟨A, _, he⟩ := d.arcs (fun _ ↦ z) continuous_const
    exact mono (subset_univ A) (he (mem_range_self 0))
  have h' := d.required_closed hX (d.closed_hits isClosed_univ hk.isClosed)
    (d.connected_hits hc hsub) ⟨mem_univ o, x, hx, hxk⟩ h (ha j i hi)
  obtain ⟨z, hz, hzk⟩ := h'.2
  exact disjoint_left.mp hj hzk hz

private theorem exhaustion (hX : Dendroids.Dendroid X) (o : V) (a : ℕ → V)
    (hi : Function.Injective a) (ha : ∀ i j, i ≤ j → d.required o (a i) (a j)) :
    ∃ B : ℕ × ℕ → Set V, (∀ i, IsClosed (B i)) ∧ (∀ i, ∀ n ≥ i.1, a n ∉ B i) ∧
      (⋃ i, B i) = univ := by
  obtain ⟨x, hx⟩ := (d.conn o).nonempty
  let T (i : ℕ × ℕ) := {z | 1 / ((i.2 : ℝ) + 1) ≤ infDist z (d.D (a i.1))}
  have ht (i) : IsClosed (T i) := isClosed_le continuous_const (continuous_infDist_pt _)
  let K (i) := connectedComponentIn (T i) x
  have hk (i) : IsClosed (K i) := by
    by_cases e : x ∈ T i
    · rw [show K i = _ from connectedComponentIn_eq_image e]
      exact (ht i).isClosedMap_subtypeVal _ isClosed_connectedComponent
    · rw [show K i = ∅ from connectedComponentIn_eq_empty e]
      exact isClosed_empty
  refine ⟨fun i ↦ d.hits univ (K i), fun i ↦ d.closed_hits isClosed_univ (hk i), ?_, ?_⟩
  · intro i n hn
    by_cases e : x ∈ T i
    · refine d.bounded_hits hX o a ha hx (hk i).isCompact
        (isConnected_connectedComponentIn_iff.mpr e) (mem_connectedComponentIn e) ?_ n hn
      apply disjoint_left.mpr
      intro z hz hz'
      have h : 1 / ((i.2 : ℝ) + 1) ≤ infDist z (d.D (a i.1)) :=
        connectedComponentIn_subset (T i) x hz
      rw [infDist_zero_of_mem hz'] at h
      exact (show (0 : ℝ) < 1 / ((i.2 : ℝ) + 1) by positivity).not_ge h
    · intro h
      obtain ⟨z, _, hz⟩ := h.2
      rw [show K i = ∅ from connectedComponentIn_eq_empty e] at hz
      exact hz.elim
  · apply eq_univ_of_forall
    intro v
    obtain ⟨A, hA, hc, ho, hv⟩ := d.finite_connection hX o v
    obtain ⟨N, hN⟩ := (hA.preimage hi.injOn).bddAbove
    let j := N + 2
    have hdis : Disjoint (d.body A) (d.D (a j)) := by
      apply disjoint_left.mpr
      intro z hz hz'
      have hconn : IsConnected (d.body (A ∪ {a j})) := by
        rw [union, singleton]
        exact IsConnected.union ⟨z, hz, hz'⟩ hc (d.conn _)
      have h := ha (N+1) j (by omega) _ (hA.union (finite_singleton _)) hconn
        (.inl ho) (.inr rfl)
      have e : a (N+1) ∈ A := h.resolve_right fun e ↦
        (show N + 1 ≠ j by omega) (hi (mem_singleton_iff.mp e))
      exact (Nat.lt_succ_self N).not_ge (hN (show N+1 ∈ a ⁻¹' A from e))
    obtain ⟨y, hy, hmin⟩ := (d.compact hA.isClosed).exists_isMinOn hc.nonempty
      (continuous_infDist_pt (d.D (a j))).continuousOn
    have hpos : 0 < infDist y (d.D (a j)) := lt_of_le_of_ne infDist_nonneg fun e ↦
      disjoint_left.mp hdis hy (((d.compact_member _).isClosed.mem_iff_infDist_zero
        (d.conn _).nonempty).mpr e.symm)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
    have hsub : d.body A ⊆ T (j, k) := fun _ hz ↦ hk.le.trans (hmin hz)
    obtain ⟨z, hz⟩ := (d.conn v).nonempty
    exact mem_iUnion.mpr ⟨(j, k), mem_univ _, z, hz,
      hc.isPreconnected.subset_connectedComponentIn (subset ho hx) hsub (subset hv hz)⟩

variable [ZeroDimensionalSpace V]

/-- No infinite ray occurs in the contact graph. -/
theorem no_ray (hX : Dendroids.Dendroid X) (o : V) :
    WellFounded fun q p ↦ d.required o p q ∧ ¬ d.required o q p := by
  by_contra hn
  obtain ⟨a, hi, he, ha⟩ := (d.paths hX o).ray hn
  obtain ⟨C, hc, hne, ⟨N, hN⟩, hsub⟩ := d.recurrent hX o a hi he ha
  obtain ⟨B, hb, hmiss, hall⟩ := d.exhaustion hX o a hi ha
  obtain ⟨M, _, hm, ⟨x, hx, hxm⟩, i, hbi⟩ := RootedGraph.clopen_refinement hc isOpen_univ
    ⟨hne.choose, hne.choose_spec, mem_univ _⟩ B hb (by rw [hall]; exact subset_univ _)
  obtain ⟨_, h', n, hn', rfl⟩ :=
    mem_closure_iff.mp (hsub (max (N + 1) i.1) hx) M hm.isOpen hxm
  exact hmiss i n ((le_max_right _ _).trans hn')
    (hbi ⟨hN n (Nat.lt_of_succ_le ((le_max_left _ _).trans hn')), h'⟩)

end Family
end TopologyByExample.DendroidTrees

end
