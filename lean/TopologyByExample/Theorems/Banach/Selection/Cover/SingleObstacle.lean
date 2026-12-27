/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Cover.Outside
public import TopologyByExample.Theorems.Banach.Selection.Cover.Open

/-!
# Avoiding obstacles with σ-compact fibers

For closed convex values which are not σ-compact, any compact
family inside an open constraint can be contracted there locally
if the forbidden part of each fiber is σ-compact. Over a C-space
the constraint can therefore be attained by a continuous selection
within any prescribed positive continuous tolerance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Given compactly many permitted initial points, choose an apex
in the given ball such that the corresponding segments stay inside
the permitted part of the ball. -/
theorem exists_cone_avoiding {H K U : Set E} (hcl : IsClosed H) (hcv : Convex ℝ H)
    (hH : ¬ IsSigmaCompact H) (hs : IsSigmaCompact (H \ U))
    {v : E} (hv : v ∈ H) {d : ℝ} (hp : 0 < d)
    (hk : IsCompact K) (hsub : K ⊆ H ∩ (ball v d ∩ U)) :
    ∃ p ∈ H ∩ (ball v d ∩ U), ∀ w ∈ K, segment ℝ w p ⊆ ball v d ∩ U := by
  let V := Submodule.span ℝ (K ∪ (H \ U))
  obtain ⟨p, hph, hpb, hout⟩ := exists_near_outside_span hcl hcv hH
    (isSigmaCompact_union hk.isSigmaCompact hs) hv hp
  have hmem (q : E) (hq : q ∈ H) (hq' : q ∉ V) : q ∈ U := by
    by_contra hn
    exact hq' (Submodule.subset_span (Or.inr ⟨hq, hn⟩))
  refine ⟨p, ⟨hph, hpb, hmem p hph hout⟩, fun w hw ↦ ?_⟩
  obtain ⟨hwh, hwb, hwu⟩ := hsub hw
  refine subset_inter ((convex_ball _ _).segment_subset hwb hpb) ?_
  rintro _ ⟨a, b, ha, hb, he, rfl⟩
  by_cases h : b = 0
  · rw [h, add_zero] at he
    simpa only [h, he, zero_smul, add_zero, one_smul] using hwu
  exact hmem _ (hcv hwh hph ha hb he)
    (combo_notMem_submodule (V := V) (Submodule.subset_span (Or.inl hw)) hout a h)

variable [CompleteSpace E] [ParacompactSpace X] [T2Space X]
  {H U : X → Set E} {f : X → E} {d : X → ℝ}

/-- Continuous selections over a C-space can be perturbed to
avoid a closed graph whose intersection with each fiber is
σ-compact, provided the fibers themselves are not σ-compact. -/
theorem HasHaverPropertyC.exists_near_selection_avoiding (hc : HasHaverPropertyC X)
    (hu : LowerHemicontinuous H) (hcv : ∀ x, Convex ℝ (H x))
    (hcl : ∀ x, IsClosed (H x)) (hH : ∀ x, ¬ IsSigmaCompact (H x))
    (ho : HasOpenCGraph U) (hs : ∀ x, IsSigmaCompact (H x \ U x))
    (hf : Continuous f) (hm : ∀ x, f x ∈ H x) (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ g : X → E, Continuous g ∧ (∀ x, g x ∈ H x ∩ U x) ∧ ∀ x, dist (f x) (g x) < d x := by
  let A (x : X) := ball (f x) (d x) ∩ U x
  have ha : HasOpenCGraph A := by
    have hb : HasOpenCGraph (fun x ↦ ball (f x) (d x)) :=
      isOpen_lt (continuous_snd.dist (hf.comp continuous_fst)) (hd.comp continuous_fst)
    exact hb.inter ho
  have h : HasLocalSelectionCones (fun x ↦ H x ∩ A x) := by
    intro K hku hkc hks x
    obtain ⟨p, ⟨hpm, hpA⟩, hseg⟩ := exists_cone_avoiding (hcl x) (hcv x)
      (hH x) (hs x) (hm x) (hp x) (hkc x) (hks x)
    obtain ⟨a, hca, hma, he⟩ := exists_selection_through hu (fun y ↦ ⟨f y, hm y⟩)
      hcv hcl hpm
    let b : X × E → E := fun z ↦ a z.1
    have hb : Continuous b := hca.comp continuous_fst
    let c := SelectionCone.via hca hb
    have ht : c.trace K x ⊆ A x := by
      refine SelectionCone.trace_via_subset hca hb (he.symm ▸ hpA) (fun w hw ↦ ?_)
        (fun w _ ↦ ?_)
      · simpa only [b, he] using hseg w hw
      · simp only [b, he, segment_same]
        exact singleton_subset_iff.mpr hpA
    refine ⟨c, ?_⟩
    filter_upwards [eventually_subset_of_open_graph (c.upper_trace hku hkc) ha
      (c.isCompact_trace (hkc x)) ht] with y hy
    exact subset_inter (SelectionCone.trace_via_subset hca hb (hma y)
      (fun w hw ↦ (hcv y).segment_subset (hks y hw).1 (hma y))
      (fun _ _ ↦ (hcv y).segment_subset (hma y) (hma y))) hy
  obtain ⟨g, hg, hmem⟩ := h.exists_selection hc
  exact ⟨g, hg, fun x ↦ ⟨(hmem x).1, (hmem x).2.2⟩,
    fun x ↦ (dist_comm _ _).trans_lt (mem_ball.mp (hmem x).2.1)⟩

end TopologyByExample.Banach
