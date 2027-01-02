/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.SharpAlgebra

/-!
# Uniquely homogeneous graphs have no cut points

If two closed sets cover the graph and have at most one point in common, then one of them has at
most one point. Indeed the map that is the identity on one set and constant on the other one is
continuous, hence affine in each visible coordinate. In particular the graph is connected for any
countable number of visible coordinates, and it stays connected when a point is removed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
The theorem that collects the statements at the end was added by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [PathConnectedSpace M]
  {K U : Type} [Countable K] {k₀ : K}
  [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}
  {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}

omit [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] in
/-- If a coordinate is not constant on `P`, then it is constant on `Q`. -/
private theorem const_of_ne {P Q : Set (Sharp S refl)} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : P ∪ Q = univ) {o : Sharp S refl} (hoP : o ∈ P) (ho : P ∩ Q ⊆ {o})
    {x : Sharp S refl} (hx : x ∈ P) {k : K} (hk : vis k x.val ≠ vis k o.val)
    {z : Sharp S refl} (hz : z ∈ Q) : vis k z.val = vis k o.val := by
  classical
  by_cases hzo : z = o
  · rw [hzo]
  have hzP : z ∉ P := fun h ↦ hzo (ho ⟨h, hz⟩)
  let f : Sharp S refl → Sharp S refl := P.piecewise id fun _ ↦ o
  have hf : Continuous f := by
    refine continuous_id.piecewise (fun u hu ↦ ?_) continuous_const
    rw [frontier_eq_closure_inter_closure, hP.closure_eq] at hu
    have h1 : Pᶜ ⊆ Q := fun v hv ↦
      ((hPQ ▸ mem_univ v : v ∈ P ∪ Q)).resolve_left hv
    exact ho ⟨hu.1, closure_minimal h1 hQ hu.2⟩
  obtain ⟨t, c, h⟩ := exists_affine (F := F) (fun k ↦ continuous_vis k)
    sharp_meets sharp_escapes sharp_tripod f hf k ⟨x, o, hk⟩
  have hx1 := h x
  have ho1 := h o
  have hz1 := h z
  rw [show f x = x from P.piecewise_eq_of_mem _ _ hx] at hx1
  rw [show f o = o from P.piecewise_eq_of_mem _ _ hoP] at ho1
  rw [show f z = o from P.piecewise_eq_of_notMem _ _ hzP] at hz1
  have ht : t = 1 := by
    have h2 : (1 - t) • (vis k x.val - vis k o.val) = 0 := by
      have h3 : vis k x.val - vis k o.val = t • (vis k x.val - vis k o.val) := by
        conv_lhs => rw [hx1, ho1]
        rw [add_sub_add_right_eq_sub, smul_sub]
      rw [sub_smul, one_smul, ← h3, sub_self]
    exact (sub_eq_zero.mp ((smul_eq_zero.mp h2).resolve_right (sub_ne_zero.mpr hk))).symm
  subst ht
  rw [one_smul] at ho1 hz1
  have hc : c = 0 := left_eq_add.mp ho1
  rw [hc, add_zero] at hz1
  exact hz1.symm

omit [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] in
private theorem noCut_origin {P Q : Set (Sharp S refl)}
    (hP : IsClosed P) (hQ : IsClosed Q) (hPQ : P ∪ Q = univ) (hoP : origin ∈ P)
    (hoQ : origin ∈ Q) (ho : P ∩ Q ⊆ {origin}) : P ⊆ {origin} ∨ Q ⊆ {origin} := by
  by_contra! h
  obtain ⟨⟨x, hx, hxo⟩, y, hy, hyo⟩ := h.imp not_subset.1 not_subset.1
  have key {r : Sharp S refl} (hr : r ≠ origin) :
      ∃ k, vis k r.val ≠ vis k (origin : Sharp S refl).val := by
    by_contra! h
    exact hr (sharp_ext h)
  obtain ⟨k, hk⟩ := key hxo
  obtain ⟨j, hj⟩ := key hyo
  have hQP : Q ∪ P = univ := (union_comm _ _).trans hPQ
  have ho' : Q ∩ P ⊆ {origin} := (inter_comm _ _).trans_subset ho
  have h1 {z} (hz : z ∈ Q) := const_of_ne hP hQ hPQ hoP ho hx hk hz
  have h2 {z} (hz : z ∈ P) := const_of_ne hQ hP hQP hoQ ho' hy hj hz
  have hs (r : Sharp S refl) (i : K) (v : Visible F M') (h : sign r i • v = 0) : v = 0 := by
    rw [← one_smul F v, ← sign_sq r i, mul_smul, h, smul_zero]
  have e0 (i : K) : vis i (origin : Sharp S refl).val = 0 := vis_mkPoint _ _ _
  rcases (hPQ ▸ mem_univ (act x y) : act x y ∈ P ∪ Q) with h | h
  · have := h2 h
    rw [vis_act, h2 hx, e0, add_zero] at this
    exact hj ((hs _ _ _ this).trans (e0 j).symm)
  · have := h1 h
    rw [vis_act, h1 hy, e0, smul_zero, zero_add] at this
    exact hk (this.trans (e0 k).symm)

/-- If two closed sets cover the graph and have at most one point in common, then one of them has
at most that point. -/
theorem noCut (hc : Compatible q refl k₀) {P Q : Set (Sharp S refl)}
    (hP : IsClosed P) (hQ : IsClosed Q) (hPQ : P ∪ Q = univ) {o : Sharp S refl}
    (ho : P ∩ Q ⊆ {o}) : P ⊆ {o} ∨ Q ⊆ {o} := by
  let e := move hc o
  have he : e origin = o := act_origin o
  have h1 (R : Set (Sharp S refl)) (h : e ⁻¹' (insert o R) ⊆ {origin}) : R ⊆ {o} := fun x hx ↦ by
    have : e.symm x ∈ e ⁻¹' (insert o R) := by
      rw [mem_preimage, e.apply_symm_apply]
      exact .inr hx
    have h2 : e.symm x = origin := h this
    rw [mem_singleton_iff, ← he, ← h2, e.apply_symm_apply]
  have hins (R : Set (Sharp S refl)) (h : IsClosed R) : IsClosed (insert o R) :=
    isClosed_singleton.union h
  refine (noCut_origin ((hins P hP).preimage e.continuous) ((hins Q hQ).preimage e.continuous)
    (eq_univ_of_forall fun x ↦ ?_) (.inl he) (.inl he) fun x hx ↦ ?_).imp (h1 P) (h1 Q)
  · exact ((hPQ ▸ mem_univ (e x) : e x ∈ P ∪ Q)).imp .inr .inr
  · have hx' : e x = o := by
      rcases hx.1 with h | h
      · exact h
      · exact hx.2.elim id fun h' ↦ ho ⟨h, h'⟩
    exact e.injective (hx'.trans he.symm)

/-- The graph is connected. -/
theorem preconnectedSpace_of_compatible (hc : Compatible q refl k₀) :
    PreconnectedSpace (Sharp S refl) := by
  refine preconnectedSpace_iff_clopen.mpr fun s hs ↦ ?_
  have := uncountable_sharp S refl
  have hd : s ∩ sᶜ = ∅ := inter_compl_self s
  obtain ⟨o, o', hoo⟩ := exists_pair_ne (Sharp S refl)
  have h1 (p : Sharp S refl) := noCut hc hs.isClosed hs.compl.isClosed (union_compl_self s)
    (o := p) (hd.trans_subset (empty_subset _))
  have key (r : Set (Sharp S refl)) (h : ∀ p, r ⊆ {p}) : r = ∅ := by
    by_contra! hne
    obtain ⟨x, hx⟩ := hne
    exact hoo ((h o hx).symm.trans (h o' hx))
  by_cases hsub : s.Subsingleton
  · left
    by_contra! hne
    obtain ⟨x, hx⟩ := hne
    obtain ⟨p, hp⟩ : ∃ p, p ≠ x := exists_ne x
    have h2 := (h1 p).resolve_left fun h ↦ hp (h hx).symm
    exact not_countable (α := Sharp S refl) (countable_univ_iff.mp
      ((hsub.countable.union ((countable_singleton p).mono h2)).mono fun x _ ↦ em (x ∈ s)))
  · right
    refine compl_empty_iff.mp (key _ fun p ↦ (h1 p).resolve_left fun h ↦ hsub ?_)
    exact subsingleton_singleton.anti h

/-- The graph is connected and has no cut points: if two closed sets cover it and have at most one
point in common, then one of them has at most that point, and the complement of every point is
connected. -/
theorem connected_noCut (hc : Compatible q refl k₀) :
    ConnectedSpace (Sharp S refl) ∧ ∀ o : Sharp S refl,
      (∀ P Q : Set (Sharp S refl), IsClosed P → IsClosed Q → P ∪ Q = univ → P ∩ Q ⊆ {o} →
        P ⊆ {o} ∨ Q ⊆ {o}) ∧ IsConnected ({o}ᶜ : Set (Sharp S refl)) := by
  have := uncountable_sharp S refl
  have h0 := preconnectedSpace_of_compatible (S := S) hc
  refine ⟨⟨inferInstance⟩, fun o ↦ ⟨fun P Q hP hQ hPQ ho ↦ noCut hc hP hQ hPQ ho,
    exists_ne o, isPreconnected_closed_iff.2 fun P Q hP hQ hsub ⟨x, hxo, hx⟩ ⟨y, hyo, hy⟩ ↦ ?_⟩⟩
  by_contra hne
  have h1 (z : Sharp S refl) (hzP : z ∈ P) (hzQ : z ∈ Q) : z = o := by
    by_contra hz
    exact hne ⟨z, hz, hzP, hzQ⟩
  have h2 := noCut hc (isClosed_singleton.union hP) (isClosed_singleton.union hQ) (o := o)
    (eq_univ_of_forall fun z ↦ by
      by_cases hz : z = o
      · exact .inl (.inl hz)
      · exact (hsub hz).imp .inr .inr)
    (fun z hz ↦ hz.1.elim id fun h ↦ hz.2.elim id fun h' ↦ h1 z h h')
  exact h2.elim (fun h ↦ hxo (h (.inr hx))) fun h ↦ hyo (h (.inr hy))

end TopologyByExample.SharpGraphs
