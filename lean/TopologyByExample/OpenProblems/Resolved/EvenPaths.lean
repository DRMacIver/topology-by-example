/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EvenFinite
import TopologyByExample.OpenProblems.Resolved.Insertion
import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Tactic

/-!
# The bundle of all halves over a Peano continuum is path connected

Let `Y` be a compact connected locally connected metric space. Take a countable family of loops with
sizes converging to zero that detects all maps `Y → ℝ / ℤ` which are not doubles, and a path which
is onto `Y`. We insert the loops into this path at suitable times. By duality and compactness each
character of order two is the sum of the turns along a subfamily of the loops. Hence any two points
of a fibre of the bundle of all halves are joined by a path.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace unitInterval

universe u

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

variable {Y : Type u} [MetricSpace Y] {o : Y}

/-- Based maps to the circle separate points. -/
theorem exists_separate {m m' : Y} (h : m ≠ m') : ∃ u : Based o, u.val m ≠ u.val m' := by
  have hd : 0 < dist m' m := dist_pos.2 h.symm
  let f : C(Y, T) := ⟨fun y ↦ ((dist y m / dist m' m / 2 : ℝ) : T), by fun_prop⟩
  refine ⟨toBased o f, fun h1 ↦ ?_⟩
  have h2 : f m = f m' := sub_left_injective (b := f o) h1
  have h3 : ((dist m m / dist m' m / 2 : ℝ) : T) = ((dist m' m / dist m' m / 2 : ℝ) : T) := h2
  have h4 : ‖((1 / 2 : ℝ) : T)‖ = 1 / 2 := by
    have := AddCircle.norm_half_period_eq (p := (1 : ℝ))
    simpa using this
  rw [dist_self, div_self hd.ne', zero_div, zero_div] at h3
  rw [← h3] at h4
  norm_num at h4

variable [CompactSpace Y]

/-- The total space embeds into a product of circles. -/
theorem isEmbedding_snd : IsEmbedding fun p : Total o ↦ p.val.2 := by
  have h : Continuous fun p : Total o ↦ p.val.2 := by fun_prop
  refine (h.isClosedEmbedding fun p p' hpp ↦ ?_).isEmbedding
  refine Subtype.ext (Prod.ext (by_contra fun hne ↦ ?_) hpp)
  obtain ⟨u, hu⟩ := exists_separate (o := o) hne
  refine hu ?_
  rw [← p.property.2, ← p'.property.2]
  exact congrArg (2 • ·) (congrFun hpp u)

/-- Small loops have small halves. -/
theorem exists_small_half (u : Based o) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ (x : Y) (p : Path x x), Small δ p → ∀ t, ‖half u.val p t‖ < ε := by
  obtain ⟨η, hη, h⟩ := exists_half_lt hε
  obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous u.val.continuous) η hη
  refine ⟨δ, hδ, fun x p hp ↦ h Y x x u.val p fun t ↦ ?_⟩
  rw [← dist_eq_norm]
  exact h1 (hp t)

variable {ι : Type*} {c : ι → Y}

/-- Only finitely many loops of a null family have a turn. -/
theorem finite_turn {p : ∀ i, Path (c i) (c i)} (hp : ∀ δ > 0, {i | ¬ Small δ (p i)}.Finite)
    (u : Based o) : {i | turn u.val (p i) ≠ 0}.Finite := by
  obtain ⟨δ, hδ, h⟩ := exists_even u
  exact (hp δ hδ).subset fun i hi h1 ↦ hi (h _ _ h1)

/-- Loops of a null family can be inserted into a path which is onto. -/
theorem joined_insert [Countable ι] {x y : Y} (w : Path x y) (hw : Function.Surjective w)
    {p : ∀ i, Path (c i) (c i)} (hp : ∀ δ > 0, {i | ¬ Small δ (p i)}.Finite) {z : Based o → T}
    (hz : (x, z) ∈ Total o) :
    ∃ hz' : (y, fun u ↦ z u + turn u.val w + ∑ᶠ i, turn u.val (p i)) ∈ Total o,
      Joined (⟨_, hz⟩ : Total o) ⟨_, hz'⟩ := by
  classical
  choose s hs using fun i ↦ hw (c i)
  obtain ⟨g, v, hg, hv, hg0, hg1, hv0, hv1, hgv⟩ := exists_stops s
  let P (t : I) : I := projIcc 0 1 zero_le_one (g t)
  have hP : Continuous P := continuous_projIcc.comp hg
  have hP0 : P 0 = 0 := by simp [P, hg0]
  have hP1 : P 1 = 1 := by simp [P, hg1]
  let A (u : Based o) (i : ι) (t : I) : T := half u.val (p i) (v i t)
  have hA (u : Based o) (i : ι) : Continuous (A u i) := (half u.val (p i)).continuous.comp (hv i)
  have hsupp (u : Based o) (t : I) (E : Set ι) (hE : ∀ i ∉ E, turn u.val (p i) = 0) (i : ι)
      (hi : A u i t ≠ 0) (hiE : i ∉ E) : v i t ≠ 0 ∧ v i t ≠ 1 := by
    refine ⟨fun h ↦ hi ?_, fun h ↦ hi ?_⟩
    · change half _ _ (v i t) = 0
      rw [h, half_zero]
    · change half _ _ (v i t) = 0
      rw [h]
      exact hE i hiE
  have hactive (t : I) (i j : ι) (hi : v i t ≠ 0 ∧ v i t ≠ 1) (hj : v j t ≠ 0 ∧ v j t ≠ 1) :
      j = i := by
    by_contra hne
    exact ((hgv t i hi.1 hi.2).2 j hne).elim hj.1 hj.2
  have hfin (u : Based o) (t : I) : (Function.support fun i ↦ A u i t).Finite := by
    have h1 : {i | v i t ≠ 0 ∧ v i t ≠ 1}.Subsingleton := fun i hi j hj ↦ hactive t j i hj hi
    refine ((finite_turn hp u).union h1.finite).subset fun i hi ↦ ?_
    by_contra hcon
    rw [mem_union, not_or] at hcon
    exact hcon.2 (hsupp u t _ (fun i hi ↦ not_not.1 hi) i hi hcon.1)
  let m (t : I) : Y :=
    if h : ∃ i, v i t ≠ 0 ∧ v i t ≠ 1 then p h.choose (v h.choose t) else w (P t)
  let ζ (t : I) (u : Based o) : T := z u + half u.val w (P t) + ∑ᶠ i, A u i t
  have hmem (t : I) : (m t, ζ t) ∈ Total o := by
    constructor
    · intro u u'
      change z (u + u') + half (u.val + u'.val) w (P t) +
          ∑ᶠ i, half (u.val + u'.val) (p i) (v i t) =
        (z u + half u.val w (P t) + ∑ᶠ i, A u i t) + (z u' + half u'.val w (P t) + ∑ᶠ i, A u' i t)
      rw [show z (u + u') = z u + z u' from hz.1 u u', half_add,
        finsum_congr fun i ↦ half_add u.val u'.val (p i) (v i t),
        finsum_add_distrib (hfin u t) (hfin u' t)]
      abel
    · intro u
      change 2 • (z u + half u.val w (P t) + ∑ᶠ i, A u i t) = u.val (m t)
      rw [smul_add, two_add_half u.val w (hz.2 u), smul_finsum' 2 (hfin u t),
        finsum_congr fun i ↦ two_half u.val (p i) (v i t)]
      by_cases h : ∃ i, v i t ≠ 0 ∧ v i t ≠ 1
      · have h1 := h.choose_spec
        rw [show m t = p h.choose (v h.choose t) from dite_eq_left h,
          finsum_eq_single _ h.choose fun j hj ↦ ?_]
        · have h2 : w (P t) = c h.choose := by
            rw [← hs]
            congr 1
            change projIcc 0 1 _ (g t) = _
            rw [(hgv t _ h1.1 h1.2).1, projIcc_val]
          rw [h2, add_sub_cancel]
        · rcases (hgv t _ h1.1 h1.2).2 j hj with h3 | h3
          · rw [h3, (p j).source, sub_self]
          · rw [h3, (p j).target, sub_self]
      · rw [show m t = w (P t) from dite_eq_right h, finsum_congr fun i ↦ ?_, finsum_zero, add_zero]
        by_cases h3 : v i t = 0
        · rw [h3, (p i).source, sub_self]
        · rw [show v i t = 1 from not_not.1 fun h4 ↦ h ⟨i, h3, h4⟩, (p i).target, sub_self]
  have hcont : Continuous fun t ↦ (⟨_, hmem t⟩ : Total o) := by
    refine isEmbedding_snd.continuous_iff.2 (continuous_pi fun u ↦ ?_)
    change Continuous fun t ↦ z u + half u.val w (P t) + ∑ᶠ i, A u i t
    refine (continuous_const.add ((half u.val w).continuous.comp hP)).add ?_
    refine continuous_of_uniform_approx_of_continuous fun V hV ↦ ?_
    obtain ⟨ε, hε, hεV⟩ := Metric.mem_uniformity_dist.1 hV
    obtain ⟨δ, hδ, h1⟩ := exists_small_half u hε
    let E : Finset ι := ((hp δ hδ).union (finite_turn hp u)).toFinset
    have hE (i : ι) (hi : i ∉ E) : Small δ (p i) ∧ turn u.val (p i) = 0 := by
      simpa [E, not_or] using hi
    refine ⟨fun t ↦ ∑ i ∈ E, A u i t, continuous_finsetSum _ fun i _ ↦ hA u i, fun t ↦ hεV ?_⟩
    by_cases h : ∃ i, i ∉ E ∧ A u i t ≠ 0
    · obtain ⟨i, hi, hi0⟩ := h
      have h2 := hsupp u t E (fun j hj ↦ (hE j hj).2) i hi0 hi
      rw [finsum_eq_sum_of_support_subset (s := insert i E) _ fun j hj ↦ ?_,
        Finset.sum_insert hi, dist_eq_norm, add_sub_cancel_right]
      · exact h1 _ _ (hE i hi).1 _
      · by_cases hjE : j ∈ E
        · simp [hjE]
        · simp [hactive t i j h2 (hsupp u t E (fun j hj ↦ (hE j hj).2) j hj hjE)]
    · push Not at h
      rw [finsum_eq_sum_of_support_subset (s := E) _ fun j hj ↦ by_contra fun hjE ↦ hj (h j hjE),
        dist_self]
      exact hε
  have hm1 : m 1 = y := by
    rw [show m 1 = w (P 1) from dite_eq_right fun ⟨i, _, h⟩ ↦ h (hv1 i), hP1, w.target]
  have h1 : (m 1, ζ 1) = (y, fun u ↦ z u + turn u.val w + ∑ᶠ i, turn u.val (p i)) := by
    refine Prod.ext hm1 (funext fun u ↦ ?_)
    change z u + half u.val w (P 1) + ∑ᶠ i, half u.val (p i) (v i 1) = _
    rw [hP1, finsum_congr (fun i ↦ by rw [hv1 i])]
    rfl
  refine ⟨h1 ▸ hmem 1, ⟨⟨⟨_, hcont⟩, isEmbedding_snd.injective (funext fun u ↦ ?_),
    Subtype.ext h1⟩⟩⟩
  change z u + half u.val w (P 0) + ∑ᶠ i, half u.val (p i) (v i 0) = z u
  rw [hP0, half_zero, finsum_congr (fun i ↦ by rw [hv0 i, half_zero]), finsum_zero, add_zero,
    add_zero]

/-- A subfamily of the loops has given turns. -/
theorem exists_subfamily {p : ∀ i, Path (c i) (c i)}
    (hp : ∀ δ > 0, {i | ¬ Small δ (p i)}.Finite)
    (hd : ∀ u : Based o, (∀ i, turn u.val (p i) = 0) → ∃ v : Based o, u = 2 • v)
    {χ : Based o →+ T} (hχ : ∀ u, 2 • χ u = 0) :
    ∃ J : ι → Bool, ∀ u : Based o, ∑ᶠ i, (if J i then turn u.val (p i) else 0) = χ u := by
  classical
  let θ (J : ι → Bool) (u : Based o) : T := ∑ᶠ i, if J i then turn u.val (p i) else 0
  have hθs (u : Based o) (J : ι → Bool) : θ J u =
      ∑ i ∈ (finite_turn hp u).toFinset, if J i then turn u.val (p i) else 0 := by
    refine finsum_eq_sum_of_support_subset _ fun i hi ↦ ?_
    rw [Finite.coe_toFinset]
    intro h
    exact hi (by change (if J i then turn u.val (p i) else 0) = 0; rw [h, ite_self])
  have hθ : Continuous θ := by
    refine continuous_pi fun u ↦ ?_
    rw [funext (hθs u)]
    refine continuous_finsetSum _ fun i _ ↦ ?_
    exact (continuous_of_discreteTopology
      (f := fun b : Bool ↦ if b then turn u.val (p i) else 0)).comp (continuous_apply i)
  let R : AddSubgroup (Based o →+ T) :=
    AddSubgroup.closure (range fun i ↦ turnBased (o := o) (p i))
  have hR (r : Based o →+ T) (hr : r ∈ R) :
      ∃ E : Finset ι, ∀ u : Based o, r u = ∑ i ∈ E, turn u.val (p i) := by
    induction hr using AddSubgroup.closure_induction with
    | mem r hr =>
      obtain ⟨i, rfl⟩ := hr
      exact ⟨{i}, fun u ↦ by rw [Finset.sum_singleton]; rfl⟩
    | zero => exact ⟨∅, fun u ↦ rfl⟩
    | add r r' _ _ h h' =>
      obtain ⟨E, hE⟩ := h
      obtain ⟨E', hE'⟩ := h'
      refine ⟨(E \ E') ∪ (E' \ E), fun u ↦ ?_⟩
      have h1 : 2 • ∑ i ∈ E ∩ E', turn u.val (p i) = 0 := by
        rw [Finset.smul_sum]
        exact Finset.sum_eq_zero fun i _ ↦ two_turn_loop _ _
      rw [Finset.sum_union (Finset.disjoint_left.2 fun i hi hi' ↦
        (Finset.mem_sdiff.1 hi').2 (Finset.mem_sdiff.1 hi).1), AddMonoidHom.add_apply, hE, hE',
        ← Finset.sum_inter_add_sum_sdiff E E', ← Finset.sum_inter_add_sum_sdiff E' E,
        Finset.inter_comm E' E, add_add_add_comm, ← two_nsmul, h1, zero_add]
    | neg r _ h =>
      obtain ⟨E, hE⟩ := h
      refine ⟨E, fun u ↦ ?_⟩
      rw [AddMonoidHom.neg_apply, hE, neg_eq_iff_add_eq_zero, ← two_nsmul, Finset.smul_sum]
      exact Finset.sum_eq_zero fun i _ ↦ two_turn_loop _ _
  have h1 : (χ : Based o → T) ∈ closure (range θ) := by
    refine mem_closure_of_finset fun S ↦ ?_
    have h2 (r : Based o →+ T) (hr : r ∈ R) (u : Based o) : 2 • r u = 0 := by
      obtain ⟨E, hE⟩ := hR r hr
      rw [hE, Finset.smul_sum]
      exact Finset.sum_eq_zero fun i _ ↦ two_turn_loop _ _
    have h3 (u : Based o) (hu : ∀ r ∈ R, r u = 0) : χ u = 0 := by
      obtain ⟨v, rfl⟩ := hd u fun i ↦
        hu (turnBased (p i)) (AddSubgroup.subset_closure (mem_range_self i))
      rw [map_nsmul, hχ]
    obtain ⟨r, hr, hrS⟩ := exists_eq_on_finset S R χ h2 hχ fun u _ ↦ h3 u
    obtain ⟨E, hE⟩ := hR r hr
    refine ⟨_, ⟨fun i ↦ decide (i ∈ E), rfl⟩, fun s hs ↦ ?_⟩
    rw [← hrS s hs, hE]
    change (∑ᶠ i, if decide (i ∈ E) = true then turn s.val (p i) else 0) = _
    rw [finsum_eq_sum_of_support_subset (s := E) _ fun i hi ↦ by_contra fun h ↦ hi (by
      simpa using fun h' ↦ absurd (Finset.mem_coe.2 h') h)]
    exact Finset.sum_congr rfl fun i hi ↦ by simp [hi]
  rw [(isCompact_range hθ).isClosed.closure_eq] at h1
  obtain ⟨J, hJ⟩ := h1
  exact ⟨J, congrFun hJ⟩

/-- The bundle of all halves over a Peano continuum is path connected. -/
theorem pathConnectedSpace_total [ConnectedSpace Y] [LocallyConnectedSpace Y] (o : Y) :
    PathConnectedSpace (Total o) := by
  classical
  have : LocallyPathConnectedSpace Y := by
    have := Peano.locallyInjectivelyPathConnectedSpace (X := Y)
    infer_instance
  have : PathConnectedSpace Y := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨ι, _, c, p, hp, hd⟩ := exists_loops o
  obtain ⟨g, hg⟩ := Peano.exists_interval_surjection (X := Y)
  have key (m : Y) (z : Based o → T) (hz : (m, z) ∈ Total o) (χ : Based o →+ T)
      (hχ : ∀ u, 2 • χ u = 0) : Joined (⟨_, hz⟩ : Total o) ⟨_, Total.add_mem hz hχ⟩ := by
    let w : Path m (g 1) := (PathConnectedSpace.somePath m (g 0)).trans ⟨g, rfl, rfl⟩
    have hw : Function.Surjective w := fun y ↦ by
      have h1 : y ∈ range w := by
        rw [Path.trans_range]
        exact Or.inr (hg y)
      exact h1
    obtain ⟨J, hJ⟩ := exists_subfamily hp hd hχ
    let p' (i : ι) : Path (c i) (c i) := if J i then p i else Path.refl (c i)
    have hp' (δ : ℝ) (hδ : 0 < δ) : {i | ¬ Small δ (p' i)}.Finite := by
      refine (hp δ hδ).subset fun i hi h ↦ hi ?_
      by_cases h1 : J i
      · rwa [show p' i = p i from ite_eq_left h1]
      · rw [show p' i = Path.refl _ from ite_eq_right h1]
        intro t
        simpa using hδ
    have hturn (u : Based o) (i : ι) :
        turn u.val (p' i) = if J i then turn u.val (p i) else 0 := by
      by_cases h1 : J i
      · rw [show p' i = p i from ite_eq_left h1, ite_eq_left h1]
      · rw [show p' i = Path.refl _ from ite_eq_right h1, ite_eq_right h1, turn_refl]
    obtain ⟨h1, h2⟩ := joined_insert w hw hp' hz
    obtain ⟨h3, q, -⟩ := exists_lift w (Total.add_mem hz hχ)
    have h4 : (⟨_, h1⟩ : Total o) = ⟨_, h3⟩ := by
      refine Subtype.ext (Prod.ext rfl (funext fun u ↦ ?_))
      change z u + turn u.val w + ∑ᶠ i, turn u.val (p' i) = z u + χ u + turn u.val w
      rw [finsum_congr (hturn u), hJ]
      abel
    exact (h4 ▸ h2).trans ⟨q.symm⟩
  refine (pathConnectedSpace_iff _).2 ⟨⟨_, base_mem⟩, fun x x' ↦ ?_⟩
  obtain ⟨h1, q, -⟩ := exists_lift (PathConnectedSpace.somePath x.val.1 x'.val.1) x.property
  obtain ⟨χ, hχ, h2⟩ := Total.exists_character h1 x'.property
  have h3 := key _ _ h1 χ hχ
  have h4 : (⟨_, Total.add_mem h1 hχ⟩ : Total o) = x' := Subtype.ext (Prod.ext rfl h2.symm)
  rw [← h4]
  exact Joined.trans ⟨q⟩ h3

end TopologyByExample.OpenProblems.Resolved.EvenCovers
