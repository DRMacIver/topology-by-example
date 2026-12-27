/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SharpAlgebra
import Mathlib.Topology.UniformSpace.CompactConvergence
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Order.Filter.Curry

/-!
# The compact-open topology on the homeomorphism groups of the graphs

The homeomorphism group of a uniquely homogeneous graph is a topological group in the compact-open
topology if the quadratic function vanishes, or if the polar form is controlled uniformly by its
values on a compact set. It is not a topological group if there is a double sequence of points
whose homeomorphisms tend to the identity uniformly on compact sets, while the values of the polar
form at pairs of points of the sequence stay away from zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

/-- If evaluation and inverse evaluation are jointly continuous in the compact-open topology, then
the homeomorphism group is a topological group. -/
theorem compactOpenHomeoGroup_of_eval {X : Type} [TopologicalSpace X]
    (h1 : let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
      Continuous fun p : (X ≃ₜ X) × X ↦ p.1 p.2)
    (h2 : let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
      Continuous fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine ⟨continuous_induced_rng.mpr ?_, continuous_induced_rng.mpr ?_⟩
  · refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    change Continuous fun p : ((X ≃ₜ X) × (X ≃ₜ X)) × X ↦ p.1.2 (p.1.1 p.2)
    exact h1.comp ((continuous_snd.comp continuous_fst).prodMk
      (h1.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))
  · exact ContinuousMap.continuous_of_continuous_uncurry _ h2

private theorem continuous_toMap {X : Type} [TopologicalSpace X] :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    Continuous fun f : X ≃ₜ X ↦ f.toContinuousMap := continuous_induced_dom

private theorem continuous_apply_homeo {X : Type} [TopologicalSpace X] (x : X) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    Continuous fun f : X ≃ₜ X ↦ f x := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  exact (continuous_eval_const (F := C(X, X)) x).comp continuous_toMap

section

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [PathConnectedSpace M]
  {K U : Type} [Countable K] {k₀ : K}

/-- A limit of vectors tending to zero is not changed by signs. -/
private theorem tendsto_signs {ι E : Type} [TopologicalSpace E] [AddCommGroup E]
    [IsTopologicalAddGroup E] {l : Filter ι} {d e : ι → E} (hd : Tendsto d l (𝓝 0))
    (h : ∀ i, e i = d i ∨ e i = -d i) : Tendsto e l (𝓝 0) := by
  intro N hN
  have hd' := hd.neg
  rw [neg_zero] at hd'
  have e1 : ∀ᶠ i in l, d i ∈ N := hd hN
  have e2 : ∀ᶠ i in l, -d i ∈ N := hd' hN
  change ∀ᶠ i in l, e i ∈ N
  filter_upwards [e1, e2] with i h1 h2
  rcases h i with h | h
  · rwa [h]
  · rwa [h]

section Isometric

variable [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}
  {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}

omit [T2Space U] in
/-- If the polar form vanishes, then the homeomorphism group is a topological group. -/
theorem compactOpen_of_polar_eq_zero (hc : Compatible q refl k₀) (ha : Anchored S refl)
    (hp : ∀ m n, q.polar m n = 0) [Subsingleton K] : CompactOpenHomeoGroup (Sharp S refl) := by
  let : TopologicalSpace (Sharp S refl ≃ₜ Sharp S refl) := compactOpenHomeoTopology _
  have key (f : Sharp S refl ≃ₜ Sharp S refl) (x y : Sharp S refl) :
      (f x).val - (f y).val = x.val - y.val ∨ (f x).val - (f y).val = -(x.val - y.val) := by
    rw [eq_move hc ha f]
    generalize f origin = z
    have h1 (k : K) : (((act z x).val - (act z y).val).1 k) =
        sign z k₀ • ((x.val - y.val).1 k) := by
      obtain rfl : k = k₀ := Subsingleton.elim _ _
      have e (u : Sharp S refl) : (act z u).val.1 k = sign z k • u.val.1 k + z.val.1 k :=
        vis_inj (e' := ((fun _ ↦ sign z k • u.val.1 k + z.val.1 k), (0 : U))) rfl
      change (act z x).val.1 k - (act z y).val.1 k = sign z k • (x.val.1 k - y.val.1 k)
      rw [e, e, smul_sub, add_sub_add_right_eq_sub]
    have h2 : ((act z x).val - (act z y).val).2 = sign z k₀ • (x.val - y.val).2 := by
      rw [Prod.snd_sub, act_snd hc, act_snd hc, hp, hp, Prod.snd_sub, smul_sub]
      abel
    rcases sign_eq z k₀ with ⟨-, e⟩ | ⟨-, -, e⟩
    · left
      refine Prod.ext (funext fun k ↦ ?_) ?_
      · exact (h1 k).trans (by rw [e, one_smul])
      · exact h2.trans (by rw [e, one_smul])
    · right
      refine Prod.ext (funext fun k ↦ ?_) ?_
      · exact (h1 k).trans (by rw [e, neg_one_smul]; rfl)
      · exact h2.trans (by rw [e, neg_one_smul]; rfl)
  have lim {ι : Type} {l : Filter ι} {u : ι → Sharp S refl} {x : Sharp S refl} :
      Tendsto u l (𝓝 x) ↔ Tendsto (fun i ↦ (u i).val - x.val) l (𝓝 0) := by
    rw [tendsto_subtype_rng, ← tendsto_sub_nhds_zero_iff]
  refine compactOpenHomeoGroup_of_eval ?_ ?_
  · refine continuous_iff_continuousAt.mpr fun ⟨f, x⟩ ↦ lim.mpr ?_
    have h1 : Tendsto (fun p : (Sharp S refl ≃ₜ Sharp S refl) × Sharp S refl ↦
        (p.1 p.2).val - (p.1 x).val) (𝓝 (f, x)) (𝓝 0) :=
      tendsto_signs (lim.mp continuous_snd.continuousAt) fun p ↦ key p.1 p.2 x
    have h2 := lim.mp (((continuous_apply_homeo x).comp continuous_fst).tendsto (f, x))
    have h3 := h1.add h2
    rw [add_zero] at h3
    refine h3.congr fun p ↦ ?_
    exact sub_add_sub_cancel _ _ _
  · refine continuous_iff_continuousAt.mpr fun ⟨f, x⟩ ↦ lim.mpr ?_
    have h2 : Tendsto (fun p : (Sharp S refl ≃ₜ Sharp S refl) × Sharp S refl ↦
        p.2.val - (p.1 (f.symm x)).val) (𝓝 (f, x)) (𝓝 0) := by
      have h3 := (continuous_subtypeVal.comp continuous_snd).tendsto (f, x) |>.sub
        ((continuous_subtypeVal.comp ((continuous_apply_homeo (f.symm x)).comp
          continuous_fst)).tendsto (f, x))
      simpa using h3
    refine tendsto_signs h2 fun p ↦ ?_
    have := key p.1 (p.1.symm p.2) (f.symm x)
    rw [Homeomorph.apply_symm_apply] at this
    rcases this with h | h
    · exact .inl h.symm
    · exact .inr (by rw [h, neg_neg])

end Isometric

section Normed

variable [NormedAddCommGroup U] [NormedSpace F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}
  {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}

/-- If the polar form is controlled uniformly by its values on a compact set, then the
homeomorphism group is a topological group. -/
theorem compactOpen_of_control (hc : Compatible q refl k₀) (ha : Anchored S refl)
    (hr : ∀ k, ¬ refl k) (hsub : ∀ l m n, q.polar (l - m) n = q.polar l n - q.polar m n)
    {C : Set (Sharp S refl)} (hC : IsCompact C) {c : ℝ}
    (hcon : ∀ m (ε : ℝ), (∀ x ∈ C, ‖q.polar m (x.val.1 k₀).2‖ ≤ ε) → ∀ n,
      ‖q.polar m n‖ ≤ c * ε) : CompactOpenHomeoGroup (Sharp S refl) := by
  let : TopologicalSpace (Sharp S refl ≃ₜ Sharp S refl) := compactOpenHomeoTopology _
  let m (z : Sharp S refl) : M := (z.val.1 k₀).2
  have hm : Continuous m := continuous_snd.comp ((continuous_apply k₀).comp
    (continuous_fst.comp continuous_subtypeVal))
  have hor : Continuous fun f : Sharp S refl ≃ₜ Sharp S refl ↦ f origin := continuous_apply_homeo _
  have hsnd (f : Sharp S refl ≃ₜ Sharp S refl) (x) :
      (f x).val.2 = x.val.2 + q.polar (m (f origin)) (m x) + (f origin).val.2 := by
    conv_lhs => rw [eq_move hc ha f, move_apply, act_snd hc, sign_of_not_refl (hr k₀), one_smul]
  have hvis (f : Sharp S refl ≃ₜ Sharp S refl) (x) (k) :
      vis k (f x).val = vis k x.val + vis k (f origin).val := by
    conv_lhs => rw [eq_move hc ha f, move_apply, vis_act, sign_of_not_refl (hr k), one_smul]
  have hms (f : Sharp S refl ≃ₜ Sharp S refl) (x) : m (f x) = m x + m (f origin) :=
    Subtype.ext (Prod.ext_iff.mp (hvis f x k₀)).2
  -- the polar form is uniformly small near a given homeomorphism
  have unif (f : Sharp S refl ≃ₜ Sharp S refl) (ε : ℝ) (hε : 0 < ε) :
      ∀ᶠ g in 𝓝 f, ∀ n, ‖q.polar (m (g origin)) n - q.polar (m (f origin)) n‖ < ε := by
    let P : C(Sharp S refl, Sharp S refl) → C(Sharp S refl, U) :=
      ContinuousMap.comp ⟨fun x ↦ x.val.2, continuous_snd.comp continuous_subtypeVal⟩
    have hP : Continuous fun g : Sharp S refl ≃ₜ Sharp S refl ↦ P g.toContinuousMap :=
      (ContinuousMap.continuous_postcomp _).comp continuous_toMap
    have h1 := ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn.mp (hP.tendsto f) C hC
    let δ := ε / (4 * (|c| + 1))
    have hδ : 0 < δ := by positivity
    have h2 := Metric.tendstoUniformlyOn_iff.mp h1 δ hδ
    have h3 := Metric.tendsto_nhds.mp (((continuous_snd.comp continuous_subtypeVal).comp
      hor).tendsto f) δ hδ
    filter_upwards [h2, h3] with g h2 h3 n
    rw [← hsub]
    refine (hcon _ (2 * δ) (fun x hx ↦ ?_) n).trans_lt ?_
    · have h4 : ‖(f x).val.2 - (g x).val.2‖ < δ := by
        rw [← dist_eq_norm]
        exact h2 x hx
      have h5 : ‖(g origin).val.2 - (f origin).val.2‖ < δ := by
        rw [← dist_eq_norm]
        exact h3
      rw [hsub]
      have e : q.polar (m (g origin)) (x.val.1 k₀).2 - q.polar (m (f origin)) (x.val.1 k₀).2 =
          -(((f x).val.2 - (g x).val.2) + ((g origin).val.2 - (f origin).val.2)) := by
        rw [hsnd f x, hsnd g x]
        abel
      rw [e, norm_neg]
      exact (norm_add_le _ _).trans (by linarith)
    · calc c * (2 * δ) ≤ (|c| + 1) * (2 * δ) := by
            gcongr
            linarith [le_abs_self c]
        _ = ε / 2 := by
            simp only [δ]
            field_simp
            ring
        _ < ε := half_lt_self hε
  have pol {ι : Type} {l : Filter ι} {g : ι → Sharp S refl ≃ₜ Sharp S refl} {f} {n : ι → M} {n₀}
      (hg : Tendsto g l (𝓝 f)) (hn : Tendsto n l (𝓝 n₀)) :
      Tendsto (fun i ↦ q.polar (m (g i origin)) (n i)) l (𝓝 (q.polar (m (f origin)) n₀)) := by
    have h1 : Tendsto (fun i ↦ q.polar (m (g i origin)) (n i) - q.polar (m (f origin)) (n i)) l
        (𝓝 0) := by
      refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
      filter_upwards [hg.eventually (unif f ε hε)] with i hi
      rw [dist_zero_right]
      exact hi _
    have h2 := ((q.continuous_polar (m (f origin))).tendsto n₀).comp hn
    have h3 := h1.add h2
    rw [zero_add] at h3
    exact h3.congr fun i ↦ sub_add_cancel _ _
  have toX {Z : Type} [TopologicalSpace Z] {f : Z → Sharp S refl}
      (h1 : ∀ k, Continuous fun z ↦ vis k (f z).val) (h2 : Continuous fun z ↦ (f z).val.2) :
      Continuous f :=
    continuous_induced_rng.mpr (continuous_to_ambient (fun k ↦ (h1 k).fst)
      (fun k ↦ (h1 k).snd) h2)
  have hv (k : K) : Continuous fun x : Sharp S refl ↦ vis k x.val :=
    (continuous_vis k).comp continuous_subtypeVal
  have h2 : Continuous fun x : Sharp S refl ↦ x.val.2 := continuous_snd.comp continuous_subtypeVal
  have hmc : Continuous fun p : (Sharp S refl ≃ₜ Sharp S refl) × Sharp S refl ↦
      m (p.1.symm p.2) := by
    have e (p : (Sharp S refl ≃ₜ Sharp S refl) × Sharp S refl) :
        m (p.1.symm p.2) = m p.2 - m (p.1 origin) := by
      have := hms p.1 (p.1.symm p.2)
      rw [Homeomorph.apply_symm_apply] at this
      exact eq_sub_of_add_eq this.symm
    simp only [e]
    exact (hm.comp continuous_snd).sub (hm.comp (hor.comp continuous_fst))
  refine compactOpenHomeoGroup_of_eval (toX (fun k ↦ ?_) ?_) (toX (fun k ↦ ?_) ?_)
  · exact (((hv k).comp continuous_snd).add ((hv k).comp (hor.comp continuous_fst))).congr
      fun p ↦ (hvis p.1 p.2 k).symm
  · refine Continuous.congr (((h2.comp continuous_snd).add ?_).add
      (h2.comp (hor.comp continuous_fst))) fun p ↦ (hsnd p.1 p.2).symm
    exact continuous_iff_continuousAt.mpr fun p ↦
      pol continuous_fst.continuousAt (hm.comp continuous_snd).continuousAt
  · have e (p : (Sharp S refl ≃ₜ Sharp S refl) × Sharp S refl) :
        vis k (p.1.symm p.2).val = vis k p.2.val - vis k (p.1 origin).val := by
      have := hvis p.1 (p.1.symm p.2) k
      rw [Homeomorph.apply_symm_apply] at this
      exact eq_sub_of_add_eq this.symm
    simp only [e]
    exact ((hv k).comp continuous_snd).sub ((hv k).comp (hor.comp continuous_fst))
  · have e (p : (Sharp S refl ≃ₜ Sharp S refl) × Sharp S refl) :
        (p.1.symm p.2).val.2 = p.2.val.2 - (p.1 origin).val.2 -
          q.polar (m (p.1 origin)) (m (p.1.symm p.2)) := by
      have := hsnd p.1 (p.1.symm p.2)
      rw [Homeomorph.apply_symm_apply] at this
      rw [this]
      abel
    simp only [e]
    refine ((h2.comp continuous_snd).sub (h2.comp (hor.comp continuous_fst))).sub ?_
    exact continuous_iff_continuousAt.mpr fun p ↦
      pol continuous_fst.continuousAt hmc.continuousAt

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsCompletelyMetrizableSpace M']
  [PathConnectedSpace ↥M] [Countable K] [PathConnectedSpace U] in
/-- Tendency to the identity in the compact-open topology, for translations. -/
private theorem tendsto_move (hc : Compatible q refl k₀) {ι : Type} {l : Filter ι}
    {s : ι → Sharp S refl} (h1 : ∀ i k, vis k (s i).val ∈ S.B k)
    (hs : Tendsto s l (𝓝 origin))
    (hu : ∀ C : Set M, IsCompact C → ∀ ε > 0, ∀ᶠ i in l, ∀ n ∈ C,
      ‖q.polar ((s i).val.1 k₀).2 n‖ < ε) :
    let : TopologicalSpace (Sharp S refl ≃ₜ Sharp S refl) := compactOpenHomeoTopology _
    Tendsto (fun i ↦ move hc (s i)) l (𝓝 (Homeomorph.refl _)) := by
  let : TopologicalSpace (Sharp S refl ≃ₜ Sharp S refl) := compactOpenHomeoTopology _
  have hsign (i) (k) : sign (s i) k = 1 := by
    unfold sign
    rw [ite_eq_left (h1 i k)]
  let X := Sharp S refl
  let m : C(X, M) := ⟨fun x ↦ (x.val.1 k₀).2, continuous_snd.comp ((continuous_apply k₀).comp
    (continuous_fst.comp continuous_subtypeVal))⟩
  let pol (i : ι) : C(X, U) := ⟨fun x ↦ q.polar ((s i).val.1 k₀).2 (m x),
    (q.continuous_polar _).comp m.continuous⟩
  have hpol : Tendsto pol l (𝓝 0) := by
    refine ContinuousMap.tendsto_iff_forall_isCompact_tendstoUniformlyOn.mpr fun C hC ↦ ?_
    refine Metric.tendstoUniformlyOn_iff.mpr fun ε hε ↦ ?_
    filter_upwards [hu _ (hC.image m.continuous) ε hε] with i hi x hx
    rw [ContinuousMap.zero_apply, dist_zero_left]
    exact hi _ (mem_image_of_mem _ hx)
  let inc : C(X, Ambient F M K U) := ⟨Subtype.val, continuous_subtypeVal⟩
  let inr : C(U, Ambient F M K U) := ⟨fun u ↦ (0, u), continuous_const.prodMk continuous_id⟩
  have hind : IsInducing fun f : X ≃ₜ X ↦ inc.comp f.toContinuousMap :=
    (ContinuousMap.isInducing_postcomp inc IsInducing.subtypeVal).comp ⟨rfl⟩
  refine hind.tendsto_nhds_iff.mpr ?_
  have e (i) : inc.comp (move hc (s i)).toContinuousMap =
      inc + ContinuousMap.const X (s i).val + inr.comp (pol i) := by
    ext1 x
    change (act (s i) x).val = x.val + (s i).val + (0, q.polar ((s i).val.1 k₀).2 (m x))
    refine Prod.ext (funext fun k ↦ ?_) ?_
    · refine vis_inj (e' := x.val + (s i).val) ?_ |>.trans (add_zero _).symm
      rw [vis_act, hsign, one_smul]
      rfl
    · rw [act_snd hc, hsign, one_smul]
      exact add_right_comm _ _ _
  change Tendsto (fun i ↦ inc.comp (move hc (s i)).toContinuousMap) l (𝓝 _)
  simp only [e]
  have h2 : Tendsto (fun i ↦ ContinuousMap.const X (s i).val) l
      (𝓝 (ContinuousMap.const X (0 : Ambient F M K U))) := by
    refine (ContinuousMap.continuous_const'.tendsto _).comp ?_
    rw [← origin_val (S := S) (refl := refl)]
    exact (continuous_subtypeVal.tendsto _).comp hs
  have h3 := ((ContinuousMap.continuous_postcomp (X := X) inr).tendsto 0).comp hpol
  have h4 := ((tendsto_const_nhds (x := inc)).add h2).add h3
  have h5 : inc + ContinuousMap.const X (0 : Ambient F M K U) + inr.comp 0 =
      inc.comp (Homeomorph.refl X).toContinuousMap := by
    ext1 x
    change x.val + 0 + 0 = x.val
    rw [add_zero, add_zero]
  rw [← h5]
  exact h4

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsCompletelyMetrizableSpace M']
  [PathConnectedSpace ↥M] [Countable K] [PathConnectedSpace U] in
/-- A double sequence of points witnesses that the homeomorphism group is not a topological
group. -/
theorem not_compactOpen (hc : Compatible q refl k₀) {ι : Type} {l : Filter ι} [l.NeBot]
    {s t : ι → Sharp S refl} (hs1 : ∀ i k, vis k (s i).val ∈ S.B k)
    (ht1 : ∀ i k, vis k (t i).val ∈ S.B k)
    (hs : Tendsto s l (𝓝 origin)) (ht : Tendsto t l (𝓝 origin))
    (hsu : ∀ C : Set M, IsCompact C → ∀ ε > 0, ∀ᶠ i in l, ∀ n ∈ C,
      ‖q.polar ((s i).val.1 k₀).2 n‖ < ε)
    (htu : ∀ C : Set M, IsCompact C → ∀ ε > 0, ∀ᶠ i in l, ∀ n ∈ C,
      ‖q.polar ((t i).val.1 k₀).2 n‖ < ε)
    (hst : ∀ i, 1 ≤ ‖q.polar ((s i).val.1 k₀).2 ((t i).val.1 k₀).2‖) :
    ¬ CompactOpenHomeoGroup (Sharp S refl) := by
  intro hG
  let : TopologicalSpace (Sharp S refl ≃ₜ Sharp S refl) := compactOpenHomeoTopology _
  have h1 := (hG.continuous_comp.tendsto (Homeomorph.refl _, Homeomorph.refl _)).comp
    ((tendsto_move hc ht1 ht htu).prodMk_nhds (tendsto_move hc hs1 hs hsu))
  have h2 := ((continuous_apply_homeo (origin : Sharp S refl)).tendsto _).comp h1
  have h3 := ((continuous_snd.comp continuous_subtypeVal).tendsto _).comp h2
  have e (i) : (act (s i) (t i)).val.2 = (t i).val.2 +
      q.polar ((s i).val.1 k₀).2 ((t i).val.1 k₀).2 + (s i).val.2 := by
    have hsign : sign (s i) k₀ = 1 := by
      unfold sign
      rw [ite_eq_left (hs1 i k₀)]
    rw [act_snd hc, hsign, one_smul]
  have h4 : Tendsto (fun i ↦ (t i).val.2 + q.polar ((s i).val.1 k₀).2 ((t i).val.1 k₀).2 +
      (s i).val.2) l (𝓝 0) := by
    have e0 : ((origin : Sharp S refl).val).2 = 0 := by rw [origin_val]; rfl
    rw [← e0]
    refine Tendsto.congr (fun i ↦ ?_) h3
    change (act (s i) (act (t i) origin)).val.2 = _
    rw [act_origin, e]
  have z {r : ι → Sharp S refl} (hr : Tendsto r l (𝓝 origin)) :
      Tendsto (fun i ↦ (r i).val.2) l (𝓝 0) := by
    have := ((continuous_snd.comp continuous_subtypeVal).tendsto _).comp hr
    rw [show (Prod.snd ∘ Subtype.val) (origin : Sharp S refl) = (0 : U) by
      rw [comp_apply, origin_val]; rfl] at this
    exact this
  have h5 := (h4.sub (z ht)).sub (z hs)
  rw [sub_zero, sub_zero] at h5
  have h6 : Tendsto (fun i ↦ q.polar ((s i).val.1 k₀).2 ((t i).val.1 k₀).2) l (𝓝 0) :=
    h5.congr fun i ↦ by abel
  have h7 := h6.norm
  rw [norm_zero] at h7
  exact absurd (ge_of_tendsto h7 (Eventually.of_forall hst)) (by norm_num)

end Normed

end

end TopologyByExample.SharpGraphs
