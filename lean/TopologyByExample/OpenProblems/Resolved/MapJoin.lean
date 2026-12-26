/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.LightExtensor
import TopologyByExample.OpenProblems.Resolved.CountableSum
import TopologyByExample.OpenProblems.Resolved.JoinRaise
import TopologyByExample.OpenProblems.Resolved.Circle
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic

/-!
# Extension dimension and maps of compact metrizable spaces

Let `f` be a map from a compact metrizable space `X` to a compact metrizable space `Y`. If `M` is an
absolute extensor for the fibres and `P` is an absolute extensor for `Y`, then the join `M * P` is
an absolute extensor for `X`. This is a theorem of M. Levin and W. Lewis, *Some mapping theorems for
extensional dimension*, arXiv:math/0103199, who show it for the product of `X` and an interval.

The product `X × I` contains a sequence of compact sets, each of which is homeomorphic to a space
with a map to the Cantor set whose fibres embed in fibres of `f`, such that a connected set in a
fibre of the map to `Y` which misses the whole sequence has at most one point. Thus `M` is an
absolute extensor for the members of the sequence, and compact sets in the complement of the
sequence have a light map to `Y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.MapJoin

open QagtPartQ1 NbhdExtensor JoinCoord

/-- The Cantor space. -/
abbrev Cantor : Type := ℕ → Bool

/-- An absolute extensor for the fibres of a map to the Cantor space is an absolute extensor for
the domain. -/
theorem isAbsExtensor_of_cantor {S M : Type} [TopologicalSpace S] [CompactSpace S]
    [MetrizableSpace S] [TopologicalSpace M] [Nonempty M] (hM : NbhdExt M) {q : S → Cantor}
    (hq : Continuous q) (h : ∀ c, IsAbsExtensor ↥(q ⁻¹' {c}) M) : IsAbsExtensor S M := by
  classical
  intro F hF f hf
  let φ : S → M := fun z ↦ if hz : z ∈ F then f ⟨z, hz⟩ else Classical.arbitrary M
  have hφ : ∀ z : F, φ z = f z := fun z ↦ dite_eq_left z.property
  have hφF : ContinuousOn φ F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ
  have h1 : ∀ c, ∃ (W : Set Cantor) (g : S → M), IsClopen W ∧ c ∈ W ∧ ContinuousOn g (q ⁻¹' W) ∧
      EqOn g φ (F ∩ q ⁻¹' W) := fun c ↦ by
    obtain ⟨U, g, hU, -, hcU, hg, hgφ⟩ := CountableSum.exists_extension hM hF
      (A := fun _ ↦ q ⁻¹' {c}) (fun _ ↦ isClosed_singleton.preimage hq) (fun _ ↦ h c) hφF
    obtain ⟨W, hW, hcW, hWU⟩ := exists_isClopen_mem_of_isOpen
      (hq.isClosedMap _ hU.isClosed_compl).isOpen_compl (x := c) (by
        rintro ⟨z, hz, h2⟩
        exact hz (hcU 0 h2))
    have hWU' : q ⁻¹' W ⊆ U := fun z hz ↦ not_not.1 fun h2 ↦ hWU hz ⟨z, h2, rfl⟩
    exact ⟨W, g, hW, hcW, hg.mono hWU', hgφ.mono inter_subset_left⟩
  choose W g hW hcW hg hgφ using h1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W (fun c ↦ (hW c).isOpen)
    fun c _ ↦ mem_iUnion.2 ⟨c, hcW c⟩
  -- glue along the finite clopen cover
  have key : ∀ t : Finset Cantor, ∃ G : S → M, ContinuousOn G (q ⁻¹' ⋃ c ∈ t, W c) ∧
      EqOn G φ (F ∩ q ⁻¹' ⋃ c ∈ t, W c) := fun t ↦ by
    induction t using Finset.induction_on with
    | empty => exact ⟨φ, by simp, by simp [EqOn]⟩
    | insert c t _ ih =>
      obtain ⟨G, hG, hGφ⟩ := ih
      let G' : S → M := fun z ↦ if q z ∈ W c then g c z else G z
      have h2 : EqOn G' (g c) (q ⁻¹' W c) := fun z hz ↦ ite_eq_left hz
      have h3 : EqOn G' G (q ⁻¹' ((⋃ d ∈ t, W d) \ W c)) := fun z hz ↦ ite_eq_right hz.2
      have h4 : q ⁻¹' (⋃ d ∈ insert c t, W d) =
          q ⁻¹' W c ∪ q ⁻¹' ((⋃ d ∈ t, W d) \ W c) := by
        rw [Finset.set_biUnion_insert, ← preimage_union, union_sdiff_self]
      refine ⟨G', ?_, fun z hz ↦ ?_⟩
      · rw [h4]
        exact ((hg c).congr h2).union_of_isOpen
          ((hG.mono (preimage_mono sdiff_subset)).congr h3) ((hW c).isOpen.preimage hq)
          (((isOpen_biUnion fun d _ ↦ (hW d).isOpen).sdiff (hW c).isClosed).preimage hq)
      · rw [h4] at hz
        rcases hz.2 with h5 | h5
        · exact (h2 h5).trans (hgφ c ⟨hz.1, h5⟩)
        · exact (h3 h5).trans (hGφ ⟨hz.1, h5.1⟩)
  obtain ⟨G, hG, hGφ⟩ := key t
  rw [univ_subset_iff.1 ht, preimage_univ] at hG hGφ
  exact ⟨G, continuousOn_univ.1 hG, fun x ↦ (hGφ ⟨x.property, mem_univ _⟩).trans (hφ x)⟩

variable {X Y M P : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] [TopologicalSpace M]
  [TopologicalSpace P]

/-- A copy of the Cantor set in the interval from `a` to `b`. -/
noncomputable def cantorIn (a b : ℝ) (c : Cantor) : ℝ :=
  a + (b - a) * (cantorSetHomeomorphNatToBool.symm c : ℝ)

theorem continuous_cantorIn (a b : ℝ) : Continuous (cantorIn a b) := by
  unfold cantorIn
  have := cantorSetHomeomorphNatToBool.symm.continuous
  fun_prop

theorem cantorIn_mem {a b : ℝ} (hab : a ≤ b) (c : Cantor) : cantorIn a b c ∈ Icc a b := by
  have h := cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm c).property
  have h1 := mul_nonneg (sub_nonneg.2 hab) h.1
  have h2 := mul_le_mul_of_nonneg_left h.2 (sub_nonneg.2 hab)
  exact ⟨le_add_of_nonneg_right h1, by unfold cantorIn; linarith⟩

theorem cantorIn_injective {a b : ℝ} (hab : a < b) : Function.Injective (cantorIn a b) :=
  fun _ _ h ↦ cantorSetHomeomorphNatToBool.symm.injective (Subtype.ext
    (mul_left_cancel₀ (sub_pos.2 hab).ne' (add_left_cancel h)))

/-- The parameter space of one of the sheets. -/
def Param (f : X → Y) (ψ : Cantor → Y) (u : X → ℝ) (a b : ℝ) : Set (X × Cantor) :=
  {p | f p.1 = ψ p.2 ∧ u p.1 + cantorIn a b p.2 ∈ I}

/-- One of the sheets in the product of the space and the interval. -/
def sheet (f : X → Y) (ψ : Cantor → Y) (u : X → ℝ) (a b : ℝ) : Set (X × I) :=
  {p | ∃ c, f p.1 = ψ c ∧ (p.2 : ℝ) = u p.1 + cantorIn a b c}

omit [CompactSpace Y] in
theorem isAbsExtensor_sheet [Nonempty M] (hM : NbhdExt M) {f : X → Y} (hf : Continuous f)
    (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M) {ψ : Cantor → Y} (hψ : Continuous ψ) {u : X → ℝ}
    (hu : Continuous u) {a b : ℝ} (hab : a < b) :
    IsClosed (sheet f ψ u a b) ∧ IsAbsExtensor (sheet f ψ u a b) M := by
  have hc := continuous_cantorIn a b
  have hP : IsClosed (Param f ψ u a b) :=
    (isClosed_eq (by fun_prop) (by fun_prop)).inter (isClosed_Icc.preimage (by fun_prop))
  have := isCompact_iff_compactSpace.1 hP.isCompact
  have hPM : IsAbsExtensor (Param f ψ u a b) M := by
    refine isAbsExtensor_of_cantor hM (q := fun p ↦ p.val.2) (by fun_prop) fun c ↦ ?_
    have hfib : IsClosed ((fun p : Param f ψ u a b ↦ p.val.2) ⁻¹' {c}) :=
      isClosed_singleton.preimage (by fun_prop)
    have := isCompact_iff_compactSpace.1 hfib.isCompact
    refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding (Continuous.isClosedEmbedding
      (f := fun p : (fun p : Param f ψ u a b ↦ p.val.2) ⁻¹' {c} ↦
        (⟨p.val.val.1, p.val.property.1.trans (congrArg ψ p.property)⟩ : f ⁻¹' {ψ c}))
      (by fun_prop) fun p q hpq ↦ ?_) (h (ψ c))
    refine Subtype.ext (Subtype.ext (Prod.ext (congrArg Subtype.val hpq) ?_))
    exact (p.property : _ = _).trans (q.property : _ = _).symm
  let i : Param f ψ u a b → X × I := fun p ↦ (p.val.1, ⟨_, p.property.2⟩)
  have hi : Continuous i := by fun_prop
  have hie : IsClosedEmbedding i := hi.isClosedEmbedding fun p q hpq ↦ by
    have h1 : p.val.1 = q.val.1 := congrArg (fun p : X × I ↦ p.1) hpq
    have h2 : u p.val.1 + cantorIn a b p.val.2 = u q.val.1 + cantorIn a b q.val.2 :=
      congrArg (fun p : X × I ↦ (p.2 : ℝ)) hpq
    rw [h1] at h2
    exact Subtype.ext (Prod.ext h1 (cantorIn_injective hab (add_left_cancel h2)))
  have hr : range i = sheet f ψ u a b := by
    ext ⟨x, t⟩
    constructor
    · rintro ⟨p, hp⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hp
      exact ⟨p.val.2, p.property.1, rfl⟩
    · rintro ⟨c, h1, h2⟩
      exact ⟨⟨(x, c), h1, h2 ▸ t.property⟩, Prod.ext rfl (Subtype.ext h2.symm)⟩
  rw [← hr]
  exact ⟨hie.isClosed_range,
    Attach.isAbsExtensor_congr hie.isEmbedding.toHomeomorph hPM⟩

/-- The mapping theorem for the join of two absolute extensors. -/
public theorem isAbsExtensor_join [CompactSpace M] [CompactSpace P] [Nonempty M] [Nonempty P]
    (hM : NbhdExt M) (hP : NbhdExt P) {f : X → Y} (hf : Continuous f)
    (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M) (hY : IsAbsExtensor Y P) :
    IsAbsExtensor X (TopJoin M P) := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · exact fun _ _ _ _ ↦ ⟨isEmptyElim, continuous_of_const isEmptyElim,
      fun x ↦ isEmptyElim x.val⟩
  have : Nonempty Y := ⟨f x₀⟩
  let _ := metrizableSpaceMetric Y
  obtain ⟨ψ, hψ, hψs⟩ := exists_nat_bool_continuous_surjective_of_compact Y
  obtain ⟨e, he⟩ := exists_embedding_l_infty X
  let u : Option ℕ → X → ℝ := fun n x ↦ n.elim 0 fun n ↦ e x n
  have hu : ∀ n, Continuous (u n) := by
    rintro (_ | n)
    · exact continuous_const
    · exact (BoundedContinuousFunction.lipschitz_eval_const n).continuous.comp he.continuous
  let D : Type := Option ℕ × {p : ℚ × ℚ // p.1 < p.2}
  let A : D → Set (X × I) := fun d ↦ sheet f ψ (u d.1) d.2.val.1 d.2.val.2
  have hA : ∀ d, IsClosed (A d) ∧ IsAbsExtensor (A d) M := fun d ↦
    isAbsExtensor_sheet hM hf h hψ (hu d.1) (by exact_mod_cast d.2.property)
  have : Nonempty D := ⟨none, ⟨(0, 1), by norm_num⟩⟩
  obtain ⟨n, hn⟩ := exists_surjective_nat D
  -- connected sets in the fibres which miss the sheets
  have hl : ∀ T : Set (X × I), IsPreconnected T → (∀ p ∈ T, ∀ q ∈ T, f p.1 = f q.1) →
      (∀ d, Disjoint T (A d)) → T.Subsingleton := fun T hT hTf hTA p hp q hq ↦ by
    have h1 : ∀ i, (p.2 : ℝ) - u i p.1 = q.2 - u i q.1 := fun i ↦ by
      have h2 : ∀ p ∈ T, ∀ q ∈ T, ¬ (p.2 : ℝ) - u i p.1 < q.2 - u i q.1 := fun p hp q hq hlt ↦ by
        obtain ⟨a, ha, ha'⟩ := exists_rat_btwn hlt
        obtain ⟨b, hb, hb'⟩ := exists_rat_btwn ha'
        obtain ⟨c, hc⟩ := hψs (f p.1)
        have hc' := cantorIn_mem hb.le c
        have h3 : ContinuousOn (fun p : X × I ↦ (p.2 : ℝ) - u i p.1) T := by
          have := hu i
          fun_prop
        obtain ⟨r, hr, hr'⟩ := hT.intermediate_value hp hq h3
          ⟨ha.le.trans hc'.1, hc'.2.trans hb'.le⟩
        refine disjoint_left.1 (hTA (i, ⟨(a, b), by exact_mod_cast hb⟩)) hr ⟨c, ?_, ?_⟩
        · exact (hTf r hr p hp).trans hc.symm
        · exact sub_eq_iff_eq_add'.1 hr'
      exact le_antisymm (not_lt.1 (h2 q hq p hp)) (not_lt.1 (h2 p hp q hq))
    have h2 : (p.2 : ℝ) = q.2 := by simpa [u] using h1 none
    refine Prod.ext (he.injective (BoundedContinuousFunction.ext fun n ↦ ?_)) (Subtype.ext h2)
    have h3 := h1 (some n)
    rw [h2] at h3
    exact sub_right_injective h3
  have hW : IsAbsExtensor (X × I) (TopJoin M P) := by
    refine JoinRaise.isAbsExtensor_join hM hP fun F φ hF hφ ↦ ?_
    obtain ⟨U, φ', hU, hFU, hAU, hφ', hφφ⟩ := CountableSum.exists_extension hM hF
      (A := fun i ↦ A (n i)) (fun i ↦ (hA _).1) (fun i ↦ (hA _).2) hφ
    have hUc : IsClosed Uᶜ := hU.isClosed_compl
    have := isCompact_iff_compactSpace.1 hUc.isCompact
    refine ⟨Uᶜ, φ', hUc, ?_, disjoint_left.2 fun p hp hpF ↦ hp (hFU hpF), by rwa [compl_compl],
      hφφ⟩
    refine LightMaps.isAbsExtensor_of_light hP hY (g := fun p : ↥Uᶜ ↦ f p.val.1) (by fun_prop)
      fun T hT hTf p hp q hq ↦ Subtype.ext ?_
    refine hl _ (hT.image _ continuous_subtypeVal.continuousOn) ?_ (fun d ↦ ?_)
      (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
      exact hTf p hp q hq
    · obtain ⟨i, rfl⟩ := hn d
      refine disjoint_left.2 ?_
      rintro _ ⟨p, -, rfl⟩ hpA
      exact p.property (hAU i hpA)
  exact CircleExtensor.isAbsExtensor_of_isClosedEmbedding (Continuous.isClosedEmbedding
    (f := fun x : X ↦ (x, (0 : I))) (by fun_prop) fun x y h ↦ congrArg Prod.fst h) hW

end TopologyByExample.OpenProblems.Resolved.MapJoin
