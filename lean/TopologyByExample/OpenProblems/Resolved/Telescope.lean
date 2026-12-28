/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Cylinder
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CellLike.LimitUpper
import TopologyByExample.Theorems.CoveringDimCountableSum
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# The telescope of an inverse sequence

The inverse limit of a sequence of compact metrizable neighbourhood extensors `P n` is a closed
subspace of a compact metrizable absolute extensor. The dimension of the latter is at most the
bound for the dimensions of the products of the spaces `P n` with the unit interval.

Let `S 0` be a point, and let `S (n + 1)` be the mapping cylinder of the map of `P n` to `S n`,
where the map of `P (n + 1)` to `S (n + 1)` is the bonding map followed by the inclusion of `P n` as
the top of the cylinder. The inverse limit of the spaces `S n` along the projections of the
cylinders is the telescope of the given sequence, compactified by its inverse limit.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CellLikeAnr

open NbhdExtensor SequentialInverseLimit

/-- A sequence of continuous functions with small successive distances has a continuous limit. -/
theorem exists_continuous_limit {M X : Type} [TopologicalSpace M] [MetricSpace X] [CompleteSpace X]
    {u : ℕ → M → X} {j : ℕ} (hu : ∀ k, j ≤ k → Continuous (u k))
    (hd : ∀ k, j ≤ k → ∀ x, dist (u k x) (u (k + 1) x) ≤ 1 / 2 / 2 ^ k) :
    ∃ H : M → X, Continuous H ∧ ∀ x, Tendsto (fun k ↦ u k x) atTop (𝓝 (H x)) := by
  let v : ℕ → M → X := fun k ↦ u (k + j)
  have hv : ∀ k x, dist (v k x) (v (k + 1) x) ≤ 1 / 2 / 2 ^ k := fun k x ↦ by
    have h1 := hd (k + j) (by omega) x
    have h2 : v (k + 1) x = u (k + j + 1) x := by
      change u (k + 1 + j) x = _
      rw [show k + 1 + j = k + j + 1 by omega]
    rw [h2]
    refine h1.trans ?_
    gcongr
    exacts [one_le_two, by omega]
  choose H hH using fun x ↦ cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two (hv · x))
  have hunif : TendstoUniformly v H atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε hε
    have h1 : Tendsto (fun k : ℕ ↦ (1 : ℝ) / 2 ^ k) atTop (𝓝 0) := by
      simpa using tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
        (by norm_num)
    filter_upwards [h1.eventually (gt_mem_nhds hε)] with k hk x
    rw [dist_comm]
    exact (dist_le_of_le_geometric_two_of_tendsto (hv · x) (hH x) k).trans_lt hk
  refine ⟨H, hunif.continuous (Frequently.of_forall fun k ↦ hu _ (by omega)), fun x ↦ ?_⟩
  exact (tendsto_add_atTop_iff_nat j).1 (hH x)

variable {S : ℕ → Type} [∀ n, TopologicalSpace (S n)] (r : ∀ n, C(S (n + 1), S n))

/-- The first coordinates of a filled sequence depend on one coordinate. -/
theorem fill_congr (n : ℕ) {x y : ∀ i, S i} (h : x n = y n) (j : ℕ) (hj : j ≤ n) :
    fill r n x j = fill r n y j := by
  induction n generalizing x y with
  | zero =>
    obtain rfl : j = 0 := by omega
    exact h
  | succ n ih =>
    rcases Nat.lt_or_ge n j with h1 | h1
    · obtain rfl : j = n + 1 := by omega
      rw [fill_eq_above r _ _ _ le_rfl, fill_eq_above r _ _ _ le_rfl, h]
    · refine ih ?_ h1
      rw [Function.update_self, Function.update_self, h]

/-- An inverse limit of compact metrizable absolute extensors is an absolute extensor, if maps to
the stages can be extended with control of the projection to the previous stage. -/
theorem absExt_limit [∀ n, CompactSpace (S n)] [∀ n, MetrizableSpace (S n)] [∀ n, Nonempty (S n)]
    (h0 : AbsExt (S 0))
    (hs : ∀ n, ∀ (M : Type) [TopologicalSpace M] [MetrizableSpace M] (A : Set M) (g : M → S (n + 1))
      (G₀ : M → S n), IsClosed A → ContinuousOn g A → Continuous G₀ → (∀ a ∈ A, G₀ a = r n (g a)) →
      ∀ W : Set (S n × S n), IsOpen W → (∀ s, (s, s) ∈ W) →
      ∃ G : M → S (n + 1), Continuous G ∧ EqOn G g A ∧ ∀ x, (G₀ x, r n (G x)) ∈ W) :
    AbsExt (Limit r) := by
  intro M _ _ A g hA hg
  let _ : ∀ n, MetricSpace (S n) := fun n ↦ metrizableSpaceMetric (S n)
  let d : ∀ i, S i := fun i ↦ Classical.arbitrary _
  let down : ∀ k j, S k → S j := fun k j s ↦ fill r k (Function.update d k s) j
  have hdown : ∀ k j, Continuous (down k j) := fun k j ↦
    (continuous_apply j).comp ((continuous_fill r k).comp (continuous_const.update k continuous_id))
  have hdown' : ∀ k (x : ∀ i, S i) j, j ≤ k → fill r k x j = down k j (x k) := fun k x j hj ↦
    fill_congr r k (by rw [Function.update_self]) j hj
  let W : ∀ k, Set (S k × S k) := fun k ↦
    ⋂ j : Fin (k + 1), {p | dist (down k j p.1) (down k j p.2) < 1 / 2 / 2 ^ k}
  have hW : ∀ k, IsOpen (W k) := fun k ↦ isOpen_iInter_of_finite fun j ↦
    isOpen_lt (((hdown k j).comp continuous_fst).dist ((hdown k j).comp continuous_snd))
      continuous_const
  have hWd : ∀ k s, (s, s) ∈ W k := fun k s ↦ mem_iInter.2 fun j ↦ by
    change dist _ _ < _
    rw [dist_self]
    positivity
  have hgi : ∀ i, ContinuousOn (fun x ↦ (g x).val i) A := fun i ↦
    ((continuous_apply i).comp continuous_subtypeVal).comp_continuousOn hg
  obtain ⟨G0, hG0, hG0g⟩ := h0 M A (fun x ↦ (g x).val 0) hA (hgi 0)
  let St : ℕ → Type := fun n ↦ {G : M → S n // Continuous G ∧ EqOn G (fun x ↦ (g x).val n) A}
  have hnext : ∀ n (G : St n), ∃ G' : St (n + 1), ∀ x, (G.val x, r n (G'.val x)) ∈ W n := by
    intro n G
    obtain ⟨G', h1, h2, h3⟩ := hs n M A (fun x ↦ (g x).val (n + 1)) G.val hA (hgi _) G.property.1
      (fun a ha ↦ (G.property.2 ha).trans ((g a).property n).symm) (W n) (hW n) (hWd n)
    exact ⟨⟨G', h1, h2⟩, h3⟩
  choose F hF using hnext
  let G : ∀ n, St n := fun n ↦ Nat.rec ⟨G0, hG0, hG0g⟩ F n
  have hG : ∀ n x, ((G n).val x, r n ((G (n + 1)).val x)) ∈ W n := fun n ↦ hF n (G n)
  let E : ℕ → M → ∀ i, S i := fun k x ↦ fill r k fun i ↦ (G i).val x
  have hE : ∀ k, Continuous (E k) := fun k ↦
    (continuous_fill r k).comp (continuous_pi fun i ↦ (G i).property.1)
  have hEd : ∀ j k, j ≤ k → ∀ x, dist (E k x j) (E (k + 1) x j) ≤ 1 / 2 / 2 ^ k := by
    intro j k hj x
    have h1 : E k x j = down k j ((G k).val x) := hdown' k _ j hj
    have h2 : E (k + 1) x j = down k j (r k ((G (k + 1)).val x)) := by
      refine (hdown' k (Function.update (fun i ↦ (G i).val x) k _) j hj).trans ?_
      rw [Function.update_self]
    rw [h1, h2]
    exact (mem_iInter.1 (hG k x) ⟨j, by omega⟩).le
  choose H hH hHE using fun j ↦ exists_continuous_limit (u := fun k x ↦ E k x j) (j := j)
    (fun k _ ↦ (continuous_apply j).comp (hE k)) (hEd j)
  have hHc : ∀ x, (fun j ↦ H j x) ∈ carrier r := fun x j ↦ by
    refine tendsto_nhds_unique (((r j).continuous.tendsto _).comp (hHE (j + 1) x)) ?_
    refine (hHE j x).congr' ?_
    filter_upwards [eventually_gt_atTop j] with k hk
    exact (fill_mem_prefix r k _ j hk).symm
  refine ⟨fun x ↦ ⟨fun j ↦ H j x, hHc x⟩, (continuous_pi hH).subtype_mk _, fun a ha ↦ ?_⟩
  refine Subtype.ext (funext fun j ↦ tendsto_nhds_unique (hHE j a) ?_)
  refine tendsto_const_nhds.congr fun k ↦ ?_
  have h1 : (fun i ↦ (G i).val a) = (g a).val := funext fun i ↦ (G i).property.2 ha
  change _ = fill r k (fun i ↦ (G i).val a) j
  rw [h1, fill_eq_self r k _ (mem_iInter.1 ((carrier_eq_iInter_prefix r).subset (g a).property) k)]

/-- The dimension of a mapping cylinder. -/
theorem Cyl.coveringDimLe {P S T : Type} [TopologicalSpace P] [TopologicalSpace S]
    [TopologicalSpace T] {q : P → S} (C : Cyl q T) [CompactSpace T] [MetrizableSpace T] [T2Space P]
    [T2Space S] {d : ℕ} (hP : TopologyByExample.CoveringDimLe (P × I) d)
    (hS : TopologyByExample.CoveringDimLe S d) :
    TopologyByExample.CoveringDimLe T d := by
  obtain ⟨K, hK0', hK1'⟩ : ∃ K : ℕ → Set T, K 0 = {x | C.height x = 0} ∧
      ∀ n : ℕ, K (n + 1) = {x | (1 : ℝ) / (n + 1) ≤ C.height x} :=
    ⟨fun n ↦ Nat.casesOn n {x | C.height x = 0} fun n ↦ {x | (1 : ℝ) / (n + 1) ≤ C.height x},
      rfl, fun _ ↦ rfl⟩
  have hval : Continuous fun x ↦ (C.height x : ℝ) :=
    continuous_subtypeVal.comp C.continuous_height
  have hK0 : IsClosed (K 0) := hK0' ▸ isClosed_singleton.preimage C.continuous_height
  have hK1 : ∀ n, IsClosed (K (n + 1)) := fun n ↦ hK1' n ▸ isClosed_le continuous_const hval
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed K (fun n ↦ ?_) ?_ fun n ↦ ?_
  · cases n with
    | zero => exact hK0
    | succ n => exact hK1 n
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : C.height x = 0
    · exact mem_iUnion.2 ⟨0, hK0' ▸ hx⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_of_le_of_ne (C.height x).property.1 fun h ↦
        hx (Subtype.ext h.symm))
      exact mem_iUnion.2 ⟨n + 1, hK1' n ▸ hn.le⟩
  · cases n with
    | zero =>
      have : CompactSpace ↥(K 0) := isCompact_iff_compactSpace.1 hK0.isCompact
      refine PolishSpaces.coveringDimLe_of_isClosedEmbedding (f := fun x : K 0 ↦ C.proj x.val) ?_ hS
      have hc : Continuous fun x : K 0 ↦ C.proj x.val :=
        C.continuous_proj.comp continuous_subtypeVal
      refine hc.isClosedEmbedding fun x y h ↦ Subtype.ext ?_
      rw [← C.base_proj x (hK0'.subset x.property), ← C.base_proj y (hK0'.subset y.property)]
      exact congrArg C.base h
    | succ n =>
      have : CompactSpace ↥(K (n + 1)) := isCompact_iff_compactSpace.1 (hK1 n).isCompact
      have hne : ∀ x ∈ K (n + 1), C.height x ≠ 0 := fun x hx h ↦ by
        have h1 : (1 : ℝ) / (n + 1) ≤ C.height x := (hK1' n).subset hx
        rw [h] at h1
        exact absurd h1 (not_le.2 (by positivity))
      refine PolishSpaces.coveringDimLe_of_isClosedEmbedding
        (f := fun x : K (n + 1) ↦ (C.top x.val, C.height x.val)) ?_ hP
      refine ((C.continuousOn_top.mono hne).domRestrict.prodMk
        (C.continuous_height.comp continuous_subtypeVal)).isClosedEmbedding fun x y h ↦ ?_
      refine Subtype.ext ?_
      rw [← C.seg_top x (hne x x.property), ← C.seg_top y (hne y y.property)]
      exact congrArg C.seg h

/-- A stage of the telescope: a compact absolute extensor with a map of the next space to it. -/
structure Stage (Q : Type) [TopologicalSpace Q] (d : ℕ) where
  /-- The part of the telescope built so far. -/
  S : Type
  [top : TopologicalSpace S]
  [compact : CompactSpace S]
  [metric : MetrizableSpace S]
  [nonempty : Nonempty S]
  ext : AbsExt S
  dim : TopologyByExample.CoveringDimLe S d
  /-- The attaching map. -/
  q : Q → S
  cont : Continuous q

attribute [instance] Stage.top Stage.compact Stage.metric Stage.nonempty

section Telescope

variable {P : ℕ → Type} [∀ i, TopologicalSpace (P i)] [∀ i, CompactSpace (P i)]
  [∀ i, MetrizableSpace (P i)] [∀ i, Nonempty (P i)] (p : ∀ i, C(P (i + 1), P i)) {d : ℕ}

/-- The next stage is the mapping cylinder of the attaching map. -/
def Next (i : ℕ) (D : Stage (P i) d) (E : Stage (P (i + 1)) d) : Prop :=
  ∃ C : Cyl D.q E.S, ∀ y, E.q y = C.seg (p i y, 1)

omit [∀ i, CompactSpace (P i)] [∀ i, MetrizableSpace (P i)] [∀ i, Nonempty (P i)] in
theorem exists_first : Nonempty (Stage (P 0) d) :=
  ⟨{ S := Unit
     ext := fun _ _ _ _ _ _ _ ↦ ⟨fun _ ↦ (), continuous_const, fun _ _ ↦ rfl⟩
     dim := PolishSpaces.coveringDimLe_of_subsingleton d
     q := fun _ ↦ ()
     cont := continuous_const }⟩

theorem exists_next (hP : ∀ i, NbhdExt (P i))
    (hd : ∀ i, TopologyByExample.CoveringDimLe (P i × I) d) (i : ℕ)
    (D : Stage (P i) d) : ∃ E, Next p i D E := by
  obtain ⟨T, _, _, _, ⟨C⟩⟩ := exists_cyl D.cont
  exact ⟨{
    S := T
    nonempty := ⟨C.base (Classical.arbitrary _)⟩
    ext := C.absExt D.cont (hP i) D.ext
    dim := C.coveringDimLe (hd i) D.dim
    q := fun y ↦ C.seg (p i y, 1)
    cont := C.continuous_seg.comp ((p i).continuous.prodMk continuous_const) }, C, fun _ ↦ rfl⟩

/-- The inverse limit of a sequence of compact neighbourhood extensors is a closed subspace of a
compact absolute extensor whose dimension is at most the bound for the products with an interval. -/
theorem exists_telescope (hP : ∀ i, NbhdExt (P i))
    (hd : ∀ i, TopologyByExample.CoveringDimLe (P i × I) d) :
    ∃ (T : Type) (_ : TopologicalSpace T), CompactSpace T ∧ MetrizableSpace T ∧ AbsExt T ∧
      TopologyByExample.CoveringDimLe T d ∧ ∃ e : Limit p → T, IsEmbedding e := by
  choose F hF using exists_next p hP hd
  obtain ⟨D₀⟩ := exists_first (P := P) (d := d)
  obtain ⟨D, hD⟩ : ∃ D : ∀ i, Stage (P i) d, ∀ i, Next p i (D i) (D (i + 1)) :=
    ⟨fun i ↦ Nat.rec D₀ F i, fun i ↦ hF i _⟩
  choose C hC using hD
  have hr : ∀ i, Continuous (C i).proj := fun i ↦ (C i).continuous_proj
  let r : ∀ i, C((D (i + 1)).S, (D i).S) := fun i ↦ ⟨(C i).proj, hr i⟩
  have hdim : ∀ i, TopologyByExample.CoveringDimLe (D i).S d := fun i ↦ (D i).dim
  have hT : TopologyByExample.CoveringDimLe (Limit (X := fun i ↦ (D i).S) r) d :=
    CellLike.Inverse.upper r hdim
  refine ⟨Limit (X := fun i ↦ (D i).S) r, inferInstance, inferInstance, inferInstance, ?_, hT, ?_⟩
  · refine absExt_limit (S := fun i ↦ (D i).S) r (D 0).ext
      fun n M _ _ A g G₀ hA hg hG₀ hgG W hW hWd ↦ ?_
    exact (C n).soft (D n).cont (hP n) (D n).ext hA hg hG₀ hgG hW hWd
  · have hq : ∀ i (x : Limit p), r i ((D (i + 1)).q (x.val (i + 1))) = (D i).q (x.val i) := by
      intro i x
      change (C i).proj _ = _
      rw [hC i, (C i).proj_seg]
      exact congrArg _ (x.property i)
    let e : Limit p → Limit (X := fun i ↦ (D i).S) r := fun x ↦
      ⟨fun i ↦ (D i).q (x.val i), fun i ↦ hq i x⟩
    have he : Continuous e := (continuous_pi fun i ↦ (D i).cont.comp
      ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _
    refine ⟨e, (he.isClosedEmbedding fun x y h ↦ Subtype.ext (funext fun i ↦ ?_)).isEmbedding⟩
    have h1 : (D (i + 1)).q (x.val (i + 1)) = (D (i + 1)).q (y.val (i + 1)) :=
      congrFun (congrArg Subtype.val h) (i + 1)
    rw [hC i, hC i] at h1
    have h2 := congrArg (C i).top h1
    rw [(C i).top_seg _ one_ne_zero, (C i).top_seg _ one_ne_zero] at h2
    exact (x.property i).symm.trans (h2.trans (y.property i))

end Telescope

end TopologyByExample.OpenProblems.Resolved.CellLikeAnr
