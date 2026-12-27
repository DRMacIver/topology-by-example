/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidEnds
import Mathlib.Tactic.Linarith

/-!
# Retractions avoiding every endpoint of a finite tree

At each endpoint choose an arc leaving it. For a finite tree the
other arcs, taken from a common root, are a closed set missing this
endpoint. Cut off an initial segment in a prescribed neighbourhood.
The cuts may be made in disjoint neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

open scoped unitInterval

variable {X : Type} [TopologicalSpace X] (hX : Dendroid X)


include hX

private theorem terminal_arc (hf : {e : X | IsEnd e}.Finite) {e : X} (he : IsEnd e) :
    ∃ (f : I → X) (S : Set X), Continuous f ∧ Function.Injective f ∧ f 0 = e ∧
      IsClosed S ∧ e ∉ S ∧ range f ∪ S = univ := by
  have : Nontrivial X := hX.1.1.1
  obtain ⟨b, hb⟩ := exists_ne e
  obtain ⟨f, hc, hi, hf₀, hf₁⟩ := exists_arc hX hb.symm
  let D := {x : X | IsEnd x} \ {e}
  let S := ⋃ x ∈ D, hull b x
  have hr : hull b e = range f := by
    rw [hull_comm, ← hf₀, ← hf₁, hull_eq_range hX hc hi]
  refine ⟨f, S, hc, hi, hf₀,
    (show D.Finite from hf.sdiff).isClosed_biUnion (fun x _ ↦ isClosed_hull b x),
    ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro h
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp h
    exact (he _ _ hx).elim hb.symm (fun h ↦ hz.2 h.symm)
  obtain ⟨z, hz, hx⟩ := exists_isEnd hX b x
  rcases eq_or_ne z e with rfl | h
  · exact .inl (hr ▸ hx)
  · exact .inr (mem_iUnion₂.mpr ⟨z, ⟨hz, h⟩, hx⟩)

/-- Retract off one endpoint. All moved points stay in the prescribed neighbourhood
and land on fixed non-endpoints. -/
theorem trim_one (hf : {e : X | IsEnd e}.Finite) {e : X} (he : IsEnd e)
    {U : Set X} (hu : U ∈ 𝓝 e) :
    ∃ r : C(X, X), (∀ x, r x ≠ e) ∧
      ∀ x, r x = x ∨ x ∈ U ∧ r x ∈ U ∧ ¬IsEnd (r x) ∧ r (r x) = r x := by
  classical
  have : T2Space X := hX.1.1.2.2.2
  obtain ⟨f, S, hc, hi, hf₀, hs, he', hcov⟩ := terminal_arc hX hf he
  have h0 : f ⁻¹' (U ∩ Sᶜ) ∈ 𝓝 (0 : I) := hc.continuousAt.preimage_mem_nhds
    (hf₀.symm ▸ inter_mem hu (hs.isOpen_compl.mem_nhds he'))
  obtain ⟨b, hb, hsub⟩ := (nhdsGE_basis_of_exists_gt
    (show ∃ b : I, 0 < b from ⟨1, zero_lt_one⟩)).mem_iff.mp (nhdsWithin_le_nhds h0)
  obtain ⟨a, ha, ha'⟩ := exists_between hb
  have haU := hsub (show a ∈ Ico 0 b from ⟨ha.le, ha'⟩)
  let g := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph
  let r (x : X) := if h : x ∈ range f then f (max (g.symm ⟨x, h⟩) a) else x
  have hr (t : I) : r (f t) = f (max t a) := by
    rw [show r (f t) = _ from dite_eq_left (mem_range_self t)]
    change f (max (g.symm (g t)) a) = _
    rw [g.symm_apply_apply]
  have hS (x : X) (hx : x ∈ S) : r x = x := by
    by_cases h : x ∈ range f
    · obtain ⟨t, rfl⟩ := h
      have ht : a ≤ t := le_of_not_gt fun h ↦
        (hsub (show t ∈ Ico 0 b from ⟨bot_le, h.trans ha'⟩)).2 hx
      rw [hr, max_eq_left ht]
    exact dite_eq_right h
  have hcont : Continuous r := by
    have hR : ContinuousOn r (range f) := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      refine (hc.comp (g.symm.continuous.max (continuous_const (y := a)))).congr fun x ↦ ?_
      change f (max (g.symm x) a) = r x
      unfold r
      rw [dite_eq_left x.property]
    rw [← continuousOn_univ, ← hcov]
    exact hR.union_of_isClosed (continuous_id.continuousOn.congr hS)
      (isCompact_range hc).isClosed hs
  refine ⟨⟨r, hcont⟩, fun x ↦ ?_, fun x ↦ ?_⟩
  · change r x ≠ e
    by_cases h : x ∈ range f
    · obtain ⟨t, rfl⟩ := h
      rw [hr, ← hf₀]
      exact hi.ne (ha.trans_le (le_max_right t a)).ne'
    exact fun h' ↦ h ⟨0, hf₀.trans (h'.symm.trans (dite_eq_right h))⟩
  change r x = x ∨ _
  by_cases h : x ∈ range f
  · obtain ⟨t, rfl⟩ := h
    rcases le_or_gt a t with ht | ht
    · exact .inl (by rw [hr, max_eq_left ht])
    right
    change f t ∈ U ∧ r (f t) ∈ U ∧ ¬IsEnd (r (f t)) ∧ r (r (f t)) = r (f t)
    rw [hr, max_eq_right ht.le, hr, max_self]
    refine ⟨(hsub (show t ∈ Ico 0 b from ⟨bot_le, ht.trans ha'⟩)).1, haU.1, ?_, rfl⟩
    intro h
    rcases h (f 0) (f 1) (by rw [hull_eq_range hX hc hi]; exact ⟨a, rfl⟩) with h | h
    · exact ha.ne' (hi h)
    · exact (ha'.trans_le le_top).ne (hi h)
  exact .inl (dite_eq_right h)

omit hX in
private theorem combine {E : Set X} (hf : E.Finite) (U : X → Set X)
    (hd : E.PairwiseDisjoint U) (f : X → C(X, X))
    (hm : ∀ i ∈ E, MapsTo (f i) (U i) (U i))
    (hi : ∀ i ∈ E, ∀ x ∉ U i, f i x = x) :
    ∃ g : C(X, X), (∀ i ∈ E, EqOn g (f i) (U i)) ∧ (∀ x, (∀ i ∈ E, x ∉ U i) → g x = x) := by
  induction E, hf using Set.Finite.induction_on with
  | empty => exact ⟨ContinuousMap.id X, fun _ h ↦ h.elim, fun _ _ ↦ rfl⟩
  | @insert a s ha _ ih =>
    have sub : s ⊆ insert a s := subset_insert _ _
    obtain ⟨g, hg, hg'⟩ := ih (fun _ h _ k ↦ hd (sub h) (sub k))
      (fun i h ↦ hm i (sub h)) (fun i h ↦ hi i (sub h))
    have disj {i} (h : i ∈ s) : Disjoint (U a) (U i) :=
      hd (mem_insert a s) (sub h) (fun he ↦ ha (he.symm ▸ h))
    refine ⟨(f a).comp g, ?_, fun x hx ↦ ?_⟩
    · intro i h x hx
      change f a (g x) = _
      rcases h with rfl | h
      · rw [hg' x (fun _ h ↦ disjoint_left.mp (disj h) hx)]
      rw [hg i h hx]
      exact hi _ (mem_insert _ _) _ (disjoint_right.mp (disj h) (hm i (sub h) hx))
    change f a (g x) = x
    rw [hg' _ (fun _ h ↦ hx _ (sub h))]
    exact hi a (mem_insert _ _) _ (hx a (mem_insert _ _))

omit hX in
/-- Arbitrarily small retractions can avoid all the endpoints at once. -/
theorem trim {Y : Type} [MetricSpace Y] (hY : Dendroid Y)
    (hf : {e : Y | IsEnd e}.Finite) {δ : ℝ} (hδ : 0 < δ) :
    ∃ r : C(Y, Y), (∀ x, r (r x) = r x) ∧
      (∀ x, dist x (r x) < δ) ∧ ∀ x, ¬IsEnd (r x) := by
  classical
  obtain ⟨V, hv, hd⟩ := hf.t2_separation
  let U (e : Y) := V e ∩ Metric.ball e (δ / 2)
  have hu (e) : U e ∈ 𝓝 e :=
    inter_mem ((hv e).2.mem_nhds (hv e).1) (Metric.ball_mem_nhds e (half_pos hδ))
  have hd' : {e : Y | IsEnd e}.PairwiseDisjoint U :=
    fun _ hx _ hy hn ↦ (hd hx hy hn).mono inter_subset_left inter_subset_left
  have : Nonempty C(Y, Y) := ⟨ContinuousMap.id _⟩
  choose! f h₁ h₂ using fun e (h : IsEnd e) ↦ trim_one hY hf h (hu e)
  have hm (e) (he : IsEnd e) : MapsTo (f e) (U e) (U e) := by
    intro x hx
    rcases h₂ e he x with h | h
    · rwa [h]
    exact h.2.1
  have hi (e) (he : IsEnd e) (x) (hx : x ∉ U e) : f e x = x :=
    (h₂ e he x).resolve_right fun h ↦ hx h.1
  obtain ⟨g, hg, hg'⟩ := combine hf U hd' f hm hi
  have spec (x : Y) : g (g x) = g x ∧ dist x (g x) < δ ∧ ¬IsEnd (g x) := by
    by_cases he : ∃ e, IsEnd e ∧ x ∈ U e
    · obtain ⟨e, h, hx⟩ := he
      rw [hg e h hx, hg e h (hm e h hx)]
      have hdist : dist x (f e x) < δ := by
        linarith [Metric.mem_ball.mp hx.2, Metric.mem_ball.mp (hm e h hx).2,
          dist_triangle_right x (f e x) e]
      rcases h₂ e h x with hfix | hmv
      · refine ⟨congrArg (f e) hfix, hdist, fun hh ↦ ?_⟩
        have hend : IsEnd x := hfix ▸ hh
        exact disjoint_left.mp (hd' h hend (fun heq ↦ h₁ e h x (hfix.trans heq.symm)))
          hx (mem_of_mem_nhds (hu x))
      exact ⟨hmv.2.2.2, hdist, hmv.2.2.1⟩
    have hgx := hg' x fun e h hx ↦ he ⟨e, h, hx⟩
    rw [hgx, dist_self]
    exact ⟨hgx, hδ, fun h ↦ he ⟨x, h, mem_of_mem_nhds (hu x)⟩⟩
  exact ⟨g, fun x ↦ (spec x).1, fun x ↦ (spec x).2.1, fun x ↦ (spec x).2.2⟩

end TopologyByExample.Dendroids
