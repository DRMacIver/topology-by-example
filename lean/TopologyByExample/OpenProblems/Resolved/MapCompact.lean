/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.MapStep
import TopologyByExample.OpenProblems.Resolved.MapLimit
import TopologyByExample.OpenProblems.Resolved.MapJoin
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Extension dimension and maps of compact Hausdorff spaces

Let `f` be a map from a compact Hausdorff space `X` to a compact Hausdorff space `Y`. If the compact
metrizable neighbourhood extensor `M` is an absolute extensor for the fibres and `P` is one for `Y`,
then the join `M * P` is an absolute extensor for `X`. A map from a closed subset of `X` to the join
factors through a map of `f` to a map between compact metrizable spaces with the same
properties. That map is the limit of a sequence in which each step takes care of the extension
problems of the step before.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MapFactor

open QagtPartQ1 NbhdExtensor JoinCoord

variable {X Y M P : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologicalSpace Y]
  [CompactSpace Y] [T2Space Y] [Nonempty M] [Nonempty P]

section Metric

variable [MetricSpace M] [CompactSpace M] [MetricSpace P] [CompactSpace P]

/-- A pair of maps to the space of sequences. -/
structure Stage (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The map of the domain. -/
  a : X → Seq
  /-- The map of the range. -/
  b : Y → Seq
  ha : Continuous a
  hb : Continuous b

/-- The second stage takes care of the extension problems of the first one. -/
structure Next (M P : Type) [MetricSpace M] [MetricSpace P] (f : X → Y) (s s' : Stage X Y) :
    Prop where
  left : ∃ π : Seq → Seq, Continuous π ∧ ∀ x, s.a x = π (s'.a x)
  right : ∃ π : Seq → Seq, Continuous π ∧ ∀ y, s.b y = π (s'.b y)
  map : ∃ θ : Seq → Seq, Continuous θ ∧ ∀ x, s'.b (f x) = θ (s'.a x)
  fibre : ∀ (C : Set Seq) (φ : Seq → M), IsClosed C → ContinuousOn φ C → ∀ ε : ℝ, 0 < ε → ∀ y,
    ∃ g : Seq → M, ContinuousOn g (s'.a '' {x | s'.b (f x) = s'.b y}) ∧
      ∀ x, s.a x ∈ C → s'.b (f x) = s'.b y → dist (g (s'.a x)) (φ (s.a x)) < ε
  range : ∀ (C : Set Seq) (φ : Seq → P), IsClosed C → ContinuousOn φ C → ∀ ε : ℝ, 0 < ε →
    ∃ g : Seq → P, ContinuousOn g (range s'.b) ∧
      ∀ y, s.b y ∈ C → dist (g (s'.b y)) (φ (s.b y)) < ε

theorem exists_next [Nonempty Y] (hM : NbhdExt M) (hP : NbhdExt P) {f : X → Y} (hf : Continuous f)
    (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M) (hY : IsAbsExtensor Y P) (s : Stage X Y) :
    ∃ s' : Stage X Y, Next M P f s s' := by
  obtain ⟨p, q, hp, hq, hpq⟩ := exists_step hM hf h s.ha
  obtain ⟨r, r', hr, -, hrr⟩ := exists_step hP (X := Y) (f := fun _ ↦ PUnit.unit)
    continuous_const (fun y ↦ CircleExtensor.isAbsExtensor_of_isClosedEmbedding
      (isClosed_singleton.preimage continuous_const).isClosedEmbedding_subtypeVal hY) s.hb
  obtain ⟨κ, δ, hκ, hδ, hκδ⟩ := exists_code (Fin 3)
  have hc : ∀ {Z : Type} [TopologicalSpace Z] {u v w : Z → Seq}, Continuous u → Continuous v →
      Continuous w → Continuous fun z ↦ κ ![u z, v z, w z] := fun hu hv hw ↦
    hκ.comp (continuous_pi fun i ↦ by fin_cases i <;> assumption)
  let b' : Y → Seq := fun y ↦ κ ![s.b y, q y, r y]
  have hb' : Continuous b' := hc s.hb hq hr
  let a' : X → Seq := fun x ↦ κ ![s.a x, p x, b' (f x)]
  have ha' : Continuous a' := hc s.ha hp (hb'.comp hf)
  have hδi : ∀ i, Continuous fun u ↦ δ u i := fun i ↦ (continuous_apply i).comp hδ
  have hb : ∀ i y, δ (b' y) i = ![s.b y, q y, r y] i := fun i y ↦ congrFun (hκδ _) i
  have ha : ∀ i x, δ (a' x) i = ![s.a x, p x, b' (f x)] i := fun i x ↦ congrFun (hκδ _) i
  refine ⟨⟨a', b', ha', hb'⟩, ⟨_, hδi 0, fun x ↦ (ha 0 x).symm⟩, ⟨_, hδi 0, fun y ↦ (hb 0 y).symm⟩,
    ⟨_, hδi 2, fun x ↦ (ha 2 x).symm⟩, fun C φ hC hφ ε hε y ↦ ?_, fun C φ hC hφ ε hε ↦ ?_⟩
  · obtain ⟨g, hg, hgφ⟩ := hpq C φ hC hφ ε hε y
    have h1 : ∀ x, b' (f x) = b' y → q (f x) = q y := fun x hx ↦
      (hb 1 (f x)).symm.trans ((congrArg (fun u ↦ δ u 1) hx).trans (hb 1 y))
    refine ⟨fun u ↦ g (δ u 1), hg.comp (hδi 1).continuousOn ?_, fun x hxC hx ↦ ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨x, h1 x hx, (ha 1 x).symm⟩
    · change dist (g (δ (a' x) 1)) _ < ε
      rw [ha]
      exact hgφ x hxC (h1 x hx)
  · obtain ⟨g, hg, hgφ⟩ := hrr C φ hC hφ ε hε PUnit.unit
    refine ⟨fun u ↦ g (δ u 2), hg.comp (hδi 2).continuousOn ?_, fun y hyC ↦ ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact ⟨y, rfl, (hb 2 y).symm⟩
    · change dist (g (δ (b' y) 2)) _ < ε
      rw [hb]
      exact hgφ y hyC rfl

/-- The mapping theorem for compact Hausdorff spaces, with metrics on the extensors. -/
theorem isAbsExtensor_join_metric (hM : NbhdExt M) (hP : NbhdExt P) {f : X → Y}
    (hf : Continuous f) (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M) (hY : IsAbsExtensor Y P) :
    IsAbsExtensor X (TopJoin M P) := by
  classical
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · exact fun _ _ _ _ ↦ ⟨isEmptyElim, continuous_of_const isEmptyElim,
      fun x ↦ isEmptyElim x.val⟩
  have : Nonempty Y := ⟨f x₀⟩
  intro F hF φ hφ
  have : MetrizableSpace (TopJoin M P) := JoinCoord.metrizableSpace
  have : Nonempty (TopJoin M P) := ⟨mk (Classical.arbitrary M) (Classical.arbitrary P) 0⟩
  obtain ⟨i, hi⟩ := exists_embedding (TopJoin M P)
  obtain ⟨A, hA⟩ := ContinuousMap.exists_restrict_eq hF ⟨i ∘ φ, hi.continuous.comp hφ⟩
  have hAφ : ∀ x : F, A x = i (φ x) := fun x ↦ DFunLike.congr_fun hA x
  choose nxt hnxt using exists_next hM hP hf h hY
  let s : ℕ → Stage X Y := fun n ↦
    Nat.rec ⟨A, fun _ ↦ 0, A.continuous, continuous_const⟩ (fun _ s ↦ nxt s) n
  have hs : ∀ n, Next M P f (s n) (s (n + 1)) := fun n ↦ hnxt (s n)
  let a : X → ℕ → Seq := fun x n ↦ (s n).a x
  let b : Y → ℕ → Seq := fun y n ↦ (s n).b y
  have ha : Continuous a := continuous_pi fun n ↦ (s n).ha
  have hb : Continuous b := continuous_pi fun n ↦ (s n).hb
  have := isCompact_iff_compactSpace.1 (isCompact_range ha)
  have := isCompact_iff_compactSpace.1 (isCompact_range hb)
  -- the map between the limits
  choose π hπ hπb using fun n ↦ (hs n).right
  choose θ hθ hθb using fun n ↦ (hs n).map
  have hab : ∀ x, (fun n ↦ π n (θ n (a x (n + 1)))) = b (f x) := fun x ↦ funext fun n ↦
    ((hπb n (f x)).trans (congrArg (π n) (hθb n x))).symm
  let f' : range a → range b := fun w ↦ ⟨fun n ↦ π n (θ n (w.val (n + 1))), by
    obtain ⟨x, hx⟩ := w.property
    exact ⟨f x, by rw [← hx, ← hab]⟩⟩
  have hf' : Continuous f' := Continuous.subtype_mk (continuous_pi fun n ↦ (hπ n).comp
    ((hθ n).comp ((continuous_apply (n + 1)).comp continuous_subtypeVal))) _
  have hPb : IsAbsExtensor (range b) P := isAbsExtensor_limit hP (a := fun n y ↦ (s n).b y)
    (isCompact_range hb) (fun n ↦ (hs n).right) fun n ↦ (hs n).range
  have hMf : ∀ y, IsAbsExtensor ↥(f' ⁻¹' {y}) M := by
    rintro ⟨_, y, rfl⟩
    let S : Set X := {x | b (f x) = b y}
    have hS : IsClosed S := isClosed_eq (hb.comp hf) continuous_const
    have hSc : IsCompact (range fun (x : S) n ↦ (s n).a x) := by
      have := isCompact_iff_compactSpace.1 hS.isCompact
      exact isCompact_range (ha.comp continuous_subtypeVal)
    have h1 := isAbsExtensor_limit hM (a := fun n (x : S) ↦ (s n).a x) hSc
      (fun n ↦ by
        obtain ⟨π, hπ1, hπ2⟩ := (hs n).left
        exact ⟨π, hπ1, fun x ↦ hπ2 x⟩) fun n C φ hC hφ ε hε ↦ by
        obtain ⟨g, hg, hgφ⟩ := (hs n).fibre C φ hC hφ ε hε y
        have h2 : ∀ x : S, (s (n + 1)).b (f x) = (s (n + 1)).b y := fun x ↦
          congrFun x.property (n + 1)
        refine ⟨g, hg.mono ?_, fun x hx ↦ hgφ x hx (h2 x)⟩
        rintro _ ⟨x, rfl⟩
        exact ⟨x, h2 x, rfl⟩
    have hfib : IsClosed (f' ⁻¹' {⟨b y, y, rfl⟩}) := isClosed_singleton.preimage hf'
    have := isCompact_iff_compactSpace.1 hfib.isCompact
    refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding (Continuous.isClosedEmbedding
      (f := fun w : f' ⁻¹' {⟨b y, y, rfl⟩} ↦ (⟨w.val.val, by
        obtain ⟨⟨_, x, rfl⟩, hx⟩ := w
        exact ⟨⟨x, (hab x).symm.trans (congrArg Subtype.val hx)⟩, rfl⟩⟩ :
          range fun (x : S) n ↦ (s n).a x)) (by fun_prop) fun v w hvw ↦ ?_) h1
    have h2 : v.val.val = w.val.val := congrArg
      (fun u : range fun (x : S) n ↦ (s n).a x ↦ u.val) hvw
    exact Subtype.ext (Subtype.ext h2)
  -- the extension problem factors through the limit
  have hX' := MapJoin.isAbsExtensor_join hM hP hf' hMf hPb
  let a' : X → range a := rangeFactorization a
  have ha' : Continuous a' := ha.subtype_mk _
  let ψ : a' '' F → TopJoin M P := fun w ↦ Function.invFun i (w.val.val 0)
  have hψ : ∀ x : F, ψ ⟨a' x, mem_image_of_mem _ x.property⟩ = φ x := fun x ↦ by
    change Function.invFun i (A x) = φ x
    rw [hAφ]
    exact Function.leftInverse_invFun hi.injective _
  have hψi : ∀ w, i (ψ w) = w.val.val 0 := by
    rintro ⟨_, x, hx, rfl⟩
    exact (congrArg i (hψ ⟨x, hx⟩)).trans (hAφ ⟨x, hx⟩).symm
  obtain ⟨G, hG, hGψ⟩ := hX' (a' '' F) (ha'.isClosedMap _ hF) ψ
    (hi.isEmbedding.continuous_iff.2 (Continuous.congr (f := fun w ↦ w.val.val 0)
      ((continuous_apply 0).comp (continuous_subtypeVal.comp continuous_subtypeVal))
      fun w ↦ (hψi w).symm))
  exact ⟨G ∘ a', hG.comp ha', fun x ↦
    (hGψ ⟨a' x, mem_image_of_mem _ x.property⟩).trans (hψ x)⟩

end Metric

/-- The mapping theorem for compact Hausdorff spaces. -/
public theorem isAbsExtensor_join [TopologicalSpace M] [TopologicalSpace P] [MetrizableSpace M]
    [MetrizableSpace P] [CompactSpace M] [CompactSpace P] (hM : NbhdExt M) (hP : NbhdExt P)
    {f : X → Y} (hf : Continuous f) (h : ∀ y, IsAbsExtensor ↥(f ⁻¹' {y}) M)
    (hY : IsAbsExtensor Y P) : IsAbsExtensor X (TopJoin M P) := by
  let _ := metrizableSpaceMetric M
  let _ := metrizableSpaceMetric P
  exact isAbsExtensor_join_metric hM hP hf h hY

end TopologyByExample.OpenProblems.Resolved.MapFactor
