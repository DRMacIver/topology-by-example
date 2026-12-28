/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.ProfileGap
import TopologyByExample.Theorems.GapObstruction
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A countable Fréchet space outside every Hausdorff sequential group

Use the gap wedge with the paired layers from `ProfileGap`. In an
ambient group, form the quotients between the images of the two
points with each label. The identity is adherent to these quotients
but misses the closure of their restriction to any single paired layer.
The range together with all the latter closures is sequentially closed.

The wedge is Evgenii Pavlov's, from `Spaces.GapWedge`. The adherence of the
quotients to the identity and the obstruction for a single layer are adapted
from the proof in `Theorems.GapObstruction`.

The adapted parts were written by OpenAI Codex (GPT-6) under the direction of
Evgenii Pavlov. This file was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileGap

open FrechetGap Wedge QagtPartQ3

variable {ι : Type} [Nonempty ι] {L R : ι → Set ℕ}

private theorem capture {Y : Type} [TopologicalSpace Y] [T1Space Y] [SequentialSpace Y]
    (h : Gap L R) (w : ℕ → Y) (z : Y) (hz : z ∈ closure (range w))
    (hn : z ∉ range w) : ∃ i, z ∈ closure (w '' (L i ∪ R i)) := by
  classical
  let U (i) := L i ∪ R i
  let C (i) := closure (w '' U i)
  let Z := range w ∪ ⋃ i, C i
  have hc : IsSeqClosed Z := by
    intro y a hy ha
    by_contra hbad
    have avoid (i) : ∀ᶠ n in atTop, y n ∉ C i :=
      ha.eventually (isClosed_closure.isOpen_compl.mem_nhds
        (fun h' ↦ hbad (Or.inr (mem_iUnion.mpr ⟨i, h'⟩))))
    have he (n) : ∃ i, y n ∈ range w ∨ y n ∈ C i := by
      rcases hy n with h' | h'
      · exact ⟨Classical.arbitrary _, Or.inl h'⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp h'
      exact ⟨i, Or.inr hi⟩
    choose f hf using he
    obtain ⟨i, hi⟩ := h.bound f
    have hr : ∀ᶠ n in atTop, y n ∈ range w := by
      filter_upwards [avoid i] with n he
      rcases hf n with h' | h'
      · exact h'
      have hs : w '' U (f n) ⊆ w '' U i ∪ w '' (U (f n) \ U i) := by
        rw [← image_union]
        exact image_mono fun k hk ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hk, hn⟩
      have hv := closure_mono hs h'
      rw [closure_union, ((hi n).image w).isClosed.closure_eq] at hv
      exact image_subset_range _ _ (hv.resolve_left he)
    have label (n) : ∃ k, y n ∈ range w → w k = y n := by
      by_cases h : y n ∈ range w
      · obtain ⟨k, hk⟩ := h
        exact ⟨k, fun _ ↦ hk⟩
      exact ⟨0, fun h' ↦ (h h').elim⟩
    choose d hd using label
    have hfinite : (range d).Finite := by
      by_contra hinf
      obtain ⟨j, hj⟩ := h.tall _ hinf
      obtain ⟨m, hm⟩ := eventually_atTop.mp (hr.and (avoid j))
      apply hj
      refine ((finite_Iio m).image d).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hk⟩
      refine ⟨n, lt_of_not_ge fun hmn ↦ (hm n hmn).2 (subset_closure ?_), rfl⟩
      exact ⟨_, hk, hd n (hm n hmn).1⟩
    apply hbad
    left
    refine image_subset_range _ _ ((hfinite.image w).isClosed.mem_of_tendsto ha ?_)
    exact hr.mono fun n h' ↦ ⟨d n, mem_range_self _, hd n h'⟩
  have h' : z ∈ Z := closure_minimal subset_union_left hc.isClosed hz
  exact mem_iUnion.mp (h'.resolve_left hn)

omit [Nonempty ι] in
private theorem missed {Y : Type} [TopologicalSpace Y] {e : Wedge L R → Y}
    (he : IsEmbedding e) {q : ℕ → Wedge L R} {S : Set ℕ}
    (hc : IsClosed (q '' S)) (ht : tip ∉ q '' S) :
    e tip ∉ closure ((fun n ↦ e (q n)) '' S) := by
  have h : tip ∉ closure (q '' S) := by rwa [hc.closure_eq]
  rw [he.closure_eq_preimage_closure_image, image_image] at h
  exact h

private theorem obstruction (h : Gap L R) {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [SequentialSpace G] {e : Wedge L R → G}
    (he : IsEmbedding e) : False := by
  let w (n : ℕ) := (e (left n))⁻¹ * e (right n)
  have hf : Continuous (fun a : Wedge L R × Wedge L R ↦ (e a.1)⁻¹ * e a.2) :=
    (he.continuous.comp continuous_fst).inv.mul (he.continuous.comp continuous_snd)
  have ha : (1 : G) ∈ closure (range w) := by
    apply mem_closure_iff.mpr
    intro U hu hU
    have hp := hf.continuousAt (x := (tip, tip)) (hu.mem_nhds (by simpa using hU))
    rw [nhds_prod_eq] at hp
    obtain ⟨V, hv, W, hw, hs⟩ := mem_prod_iff.mp hp
    obtain ⟨V', hv', hvo, hvt⟩ := mem_nhds_iff.mp hv
    obtain ⟨W', hw', hwo, hwt⟩ := mem_nhds_iff.mp hw
    obtain ⟨n, hn, hm⟩ := h.gap _ _ (hvo hvt).1 (hwo hwt).2
    exact ⟨w n, hs (a := (left n, right n)) ⟨hv' (not_not.mp hn), hw' (not_not.mp hm)⟩,
      mem_range_self n⟩
  have ne (n) : (1 : G) ≠ w n := by
    intro h
    cases he.injective (inv_mul_eq_one.mp h.symm)
  have hm (n) : (1 : G) ∉ closure ({w n} : Set G) := by
    rw [isClosed_singleton.closure_eq, mem_singleton_iff]
    exact ne n
  obtain ⟨i, hi⟩ := capture h w 1 ha (by rintro ⟨n, h⟩; exact ne n h.symm)
  rw [image_union, closure_union] at hi
  rcases hi with hl | hr
  · have ht := Test.converges (L := L) (R := R) (q := right) (F := L)
      (fun _ ho h' ↦ (ho h').2) i
    refine avoids (e ∘ right) w (e tip) 1 (L i) hm ((he.continuous.tendsto tip).comp ht)
      (fun z ↦ z.1 * z.2⁻¹) (continuous_fst.mul continuous_snd.inv).continuousAt
      (by simp) ?_ hl
    simpa [w] using missed he (left_closed h.cross i) (by simp)
  have ht := Test.converges (L := L) (R := R) (q := left) (F := R)
    (fun _ ho h' ↦ (ho h').1) i
  refine avoids (e ∘ left) w (e tip) 1 (R i) hm ((he.continuous.tendsto tip).comp ht)
    (fun z ↦ z.1 * z.2) (continuous_fst.mul continuous_snd).continuousAt
    (by simp) ?_ hr
  simpa [w] using missed he (right_closed h.cross i) (by simp)

omit [Nonempty ι] in
private theorem countable : Countable (Wedge L R) := by
  let f : Wedge L R → Option (ℕ ⊕ ℕ)
    | tip => none
    | left n => some (.inl n)
    | right n => some (.inr n)
  exact Function.Injective.countable (f := f) (by
    intro x y h
    cases x <;> cases y <;> simp_all [f])

/-- A countable regular Fréchet space outside every Hausdorff sequential group. -/
public theorem op11156 : HrusakShibakovCountableRegularFrechetNotEmbedInSeqGroupZfc := by
  obtain ⟨ι, hι, L, R, h⟩ := exists_gap
  refine ⟨Wedge L R, inferInstance, countable, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, g, t, e, hg, ht, hs, he⟩
  exact obstruction h he

/-- The same gap wedge answers the sequential variant. -/
public theorem op11157 : HrusakShibakovCountableRegularSequentialNotEmbedInSeqGroupZfc := by
  obtain ⟨X, t, hc, hr, ht, hf, he⟩ := op11156
  exact ⟨X, t, hc, hr, ht, inferInstance, he⟩

assert_standard_axioms op11156
assert_standard_axioms op11157

end TopologyByExample.OpenProblems.Resolved.ProfileGap
