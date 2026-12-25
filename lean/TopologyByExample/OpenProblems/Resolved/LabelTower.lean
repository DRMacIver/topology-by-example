/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LabelStep
public import Mathlib.Topology.MetricSpace.Basic
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.OpenProblems.Resolved.CircleDegrees
import TopologyByExample.OpenProblems.Resolved.LabelTransfer
import Mathlib.Tactic

/-!
# Hereditarily unicoherent spaces without labellings

Let `Z` be a compact metrizable locally connected space without labelling. Then there is a compact
connected metric space over `Z` which has no labelling either and in which any two subcontinua have
a connected intersection. It is a component of the limit of an inverse sequence over `Z`, in which
each step separates the parts of one intersection; the steps run through dense sequences of
continuous functions on all stages.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Labels

variable {J : Type} {L : J → Type} {Rel : ∀ v w, L v → L w → Prop}

/-- A space of the inverse sequence, with a list of functions which describe the later steps. -/
structure Stage (Rel : ∀ v w, L v → L w → Prop) (S : ℝ) where
  /-- The space. -/
  Z : Type
  [top : TopologicalSpace Z]
  [compact : CompactSpace Z]
  [metrizable : MetrizableSpace Z]
  [locConn : LocallyConnectedSpace Z]
  /-- The functions which define the regions. -/
  d : C(Z, J → ℝ)
  /-- The size of the regions. -/
  s : ℝ
  lt : s < S
  noLab : ¬ Lab Rel d s
  /-- The functions for the later steps. -/
  task : ℕ → ℕ → C(Z, ℝ × ℝ × ℝ)

attribute [instance] Stage.top Stage.compact Stage.metrizable Stage.locConn

/-- The two regions of the function do not meet over the value `0`. -/
def Valid {Z : Type*} [TopologicalSpace Z] (u : C(Z, ℝ × ℝ × ℝ)) : Prop :=
  ∀ z, 0 ≤ (u z).1 → 0 ≤ (u z).2.1 → (u z).2.2 ≠ 0

/-- Connected sets over the two regions do not meet over both sides. -/
def Separates {Z Z' : Type*} [TopologicalSpace Z'] (g : Z' → Z) (u : Z → ℝ × ℝ × ℝ) : Prop :=
  ∀ E F : Set Z', IsPreconnected E → IsPreconnected F → (∀ e ∈ E, 1 ≤ (u (g e)).1) →
    (∀ e ∈ F, 1 ≤ (u (g e)).2.1) → ∀ a ∈ E ∩ F, ∀ b ∈ E ∩ F, (u (g a)).2.2 < 0 →
      ¬ 0 < (u (g b)).2.2

theorem Stage.exists_next [Finite J] [∀ v, Finite (L v)] {S : ℝ} (n : ℕ) (A : Stage Rel S) :
    ∃ (B : Stage Rel S) (g : C(B.Z, A.Z)), Surjective g ∧ (∀ z, B.d z = A.d (g z)) ∧
      DenseRange (B.task (n + 1)) ∧ (∀ j, j ≠ n + 1 → ∀ k z, B.task j k z = A.task j k (g z)) ∧
      (Valid (A.task n.unpair.1.unpair.1 n.unpair.1.unpair.2) →
        Separates g (A.task n.unpair.1.unpair.1 n.unpair.1.unpair.2)) := by
  classical
  have hs : A.s < (A.s + S) / 2 := by linarith [A.lt]
  obtain ⟨Z', h1, h2, h3, h4, g, hg, hL, hsep⟩ := exists_step A.d.continuous
    (A.task n.unpair.1.unpair.1 n.unpair.1.unpair.2) hs A.noLab
  let B : Stage Rel S :=
    { Z := Z'
      d := A.d.comp g
      s := (A.s + S) / 2
      lt := by linarith [A.lt]
      noLab := hL
      task := fun j k ↦ if j = n + 1 then denseSeq C(Z', ℝ × ℝ × ℝ) k else (A.task j k).comp g }
  refine ⟨B, g, hg, fun z ↦ rfl, ?_, fun j hj k z ↦ ?_, fun h ↦ hsep h⟩
  · have h5 : B.task (n + 1) = denseSeq C(Z', ℝ × ℝ × ℝ) := funext fun k ↦ ite_eq_left rfl
    rw [h5]
    exact denseRange_denseSeq _
  · have h5 : B.task j k = (A.task j k).comp g := ite_eq_right hj
    rw [h5]
    rfl

/-- The maps of a separating sequence have small fibres in the end. -/
theorem exists_small_fibres {P : Type*} [MetricSpace P] [CompactSpace P] {X : ℕ → Type*}
    [∀ n, TopologicalSpace (X n)] [∀ n, T2Space (X n)] {π : ∀ n, C(P, X n)}
    (hπ : ∀ n x y, π (n + 1) x = π (n + 1) y → π n x = π n y)
    (hinj : ∀ x y, (∀ n, π n x = π n y) → x = y) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ x y, π n x = π n y → dist x y < ε := by
  by_contra! hcon
  let K : ℕ → Set (P × P) := fun n ↦ {q | π n q.1 = π n q.2} ∩ {q | ε ≤ dist q.1 q.2}
  have hK : ∀ n, IsClosed (K n) := fun n ↦
    (isClosed_eq (by fun_prop) (by fun_prop)).inter (isClosed_le (by fun_prop) (by fun_prop))
  obtain ⟨q, hq⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun n q hq ↦ ⟨hπ _ _ _ hq.1, hq.2⟩)
    (fun n ↦ by
      obtain ⟨x, y, h1, h2⟩ := hcon n
      exact ⟨(x, y), h1, h2⟩) (hK 0).isCompact hK
  have h1 := fun n ↦ mem_iInter.1 hq n
  have h2 : ε ≤ dist q.1 q.2 := (h1 0).2
  rw [hinj q.1 q.2 fun n ↦ (h1 n).1, dist_self] at h2
  exact absurd h2 (not_le.2 hε)

/-- Any two subcontinua have a connected intersection. -/
@[expose] public def Unicoherent (W : Type*) [TopologicalSpace W] : Prop :=
  ∀ E F : Set W, IsCompact E → IsPreconnected E → IsCompact F → IsPreconnected F →
    IsPreconnected (E ∩ F)

theorem Unicoherent.of_injective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space Y] (h : Unicoherent Y) {f : X → Y} (hf : Continuous f)
    (hi : Injective f) : Unicoherent X := by
  intro E F hE hEc hF hFc
  have h1 := h (f '' E) (f '' F) (hE.image hf) (hEc.image _ hf.continuousOn) (hF.image hf)
    (hFc.image _ hf.continuousOn)
  rw [← image_inter hi] at h1
  exact (hf.isClosedEmbedding hi).isInducing.isPreconnected_image.1 h1

/-- Functions which describe the failure of unicoherence. -/
theorem exists_functions {W : Type*} [MetricSpace W] {E F : Set W}
    (hE : IsCompact E) (hF : IsCompact F) (h : ¬ IsPreconnected (E ∩ F)) :
    ∃ f : C(W, ℝ × ℝ × ℝ), (∀ x ∈ E, (f x).1 = 2) ∧ (∀ x ∈ F, (f x).2.1 = 2) ∧
      (∃ a ∈ E ∩ F, (f a).2.2 = -2) ∧ (∃ a ∈ E ∩ F, (f a).2.2 = 2) ∧
      ∀ x, -1 ≤ (f x).1 → -1 ≤ (f x).2.1 → 1 < |(f x).2.2| := by
  rw [isPreconnected_closed_iff] at h
  push Not at h
  obtain ⟨t, t', ht, ht', hcov, ⟨a, haE, hat⟩, ⟨b, hbE, hbt⟩, hdis⟩ := h
  have hEF : IsClosed (E ∩ F) := hE.isClosed.inter hF.isClosed
  obtain ⟨r, hr0, hr1, -⟩ := exists_continuous_zero_one_of_isClosed (hEF.inter ht) (hEF.inter ht')
    (disjoint_left.2 fun x hx hx' ↦ by
      have h1 : x ∈ E ∩ F ∩ (t ∩ t') := ⟨hx.1, hx.2, hx'.2⟩
      rw [hdis] at h1
      exact h1)
  let C : Set W := {x | |4 * r x - 2| ≤ 1}
  have hC : IsClosed C := isClosed_le (by fun_prop) continuous_const
  have hCE : Disjoint (C ∩ E) (C ∩ F) := disjoint_left.2 fun x hx hx' ↦ by
    have h1 : |4 * r x - 2| ≤ 1 := hx.1
    rcases hcov ⟨hx.2, hx'.2⟩ with h2 | h2
    · rw [hr0 ⟨⟨hx.2, hx'.2⟩, h2⟩] at h1
      norm_num at h1
    · rw [hr1 ⟨⟨hx.2, hx'.2⟩, h2⟩] at h1
      norm_num at h1
  obtain ⟨O, O', hO, hO', hEO, hFO, hOO⟩ := normal_separation (hC.inter hE.isClosed)
    (hC.inter hF.isClosed) hCE
  obtain ⟨f₁, h10, h11, -⟩ := exists_continuous_zero_one_of_isClosed (hC.inter hO.isClosed_compl)
    hE.isClosed (disjoint_left.2 fun x hx hx' ↦ hx.2 (hEO ⟨hx.1, hx'⟩))
  obtain ⟨f₂, h20, h21, -⟩ := exists_continuous_zero_one_of_isClosed (hC.inter hO'.isClosed_compl)
    hF.isClosed (disjoint_left.2 fun x hx hx' ↦ hx.2 (hFO ⟨hx.1, hx'⟩))
  refine ⟨⟨fun x ↦ (4 * f₁ x - 2, 4 * f₂ x - 2, 4 * r x - 2), by fun_prop⟩, fun x hx ↦ ?_,
    fun x hx ↦ ?_, ⟨a, haE, ?_⟩, ⟨b, hbE, ?_⟩, fun x h1 h2 ↦ ?_⟩
  · change 4 * f₁ x - 2 = 2
    rw [h11 hx, Pi.one_apply]
    norm_num
  · change 4 * f₂ x - 2 = 2
    rw [h21 hx, Pi.one_apply]
    norm_num
  · change 4 * r a - 2 = -2
    rw [hr0 ⟨haE, hat⟩, Pi.zero_apply]
    norm_num
  · change 4 * r b - 2 = 2
    rw [hr1 ⟨hbE, hbt⟩, Pi.one_apply]
    norm_num
  · change -1 ≤ 4 * f₁ x - 2 at h1
    change -1 ≤ 4 * f₂ x - 2 at h2
    change 1 < |4 * r x - 2|
    by_contra! h3
    by_cases h4 : x ∈ O
    · rw [h20 ⟨h3, fun h5 ↦ disjoint_left.1 hOO h4 h5⟩, Pi.zero_apply] at h2
      norm_num at h2
    · rw [h10 ⟨h3, h4⟩, Pi.zero_apply] at h1
      norm_num at h1

/-- One step of the sequence. -/
def IsNext {S : ℝ} (n : ℕ) (A B : Stage Rel S) (g : C(B.Z, A.Z)) : Prop :=
  Surjective g ∧ (∀ z, B.d z = A.d (g z)) ∧
    DenseRange (B.task (n + 1)) ∧ (∀ j, j ≠ n + 1 → ∀ k z, B.task j k z = A.task j k (g z)) ∧
    (Valid (A.task n.unpair.1.unpair.1 n.unpair.1.unpair.2) →
      Separates g (A.task n.unpair.1.unpair.1 n.unpair.1.unpair.2))

theorem exists_sequence [Finite J] [∀ v, Finite (L v)] {S : ℝ} (T₀ : Stage Rel S) :
    ∃ (T : ℕ → Stage Rel S) (f : ∀ n, C((T (n + 1)).Z, (T n).Z)), T 0 = T₀ ∧
      ∀ n, IsNext n (T n) (T (n + 1)) (f n) := by
  choose N g hg using fun (n : ℕ) (A : Stage Rel S) ↦ A.exists_next n
  let T : ℕ → Stage Rel S := fun n ↦ Nat.rec T₀ (fun n A ↦ N n A) n
  exact ⟨T, fun n ↦ g n (T n), rfl, fun n ↦ hg n (T n)⟩

/-- The limit of the sequence. -/
theorem exists_limit [Finite J] {S : ℝ} (T : ℕ → Stage Rel S)
    (f : ∀ n, C((T (n + 1)).Z, (T n).Z)) (hT : ∀ n, IsNext n (T n) (T (n + 1)) (f n))
    (hden₀ : DenseRange ((T 0).task 0)) :
    ∃ (W : Type) (_ : MetricSpace W) (_ : CompactSpace W) (φ : C(W, (T 0).Z)),
      ¬ Lab Rel (fun w ↦ (T 0).d (φ w)) S ∧ Unicoherent W := by
  let W := SequentialInverseLimit.Limit (X := fun n ↦ (T n).Z) f
  let _ : MetricSpace W := metrizableSpaceMetric W
  let π : ∀ n : ℕ, C(W, (T n).Z) := SequentialInverseLimit.projection (X := fun n ↦ (T n).Z) f
  have hπ : ∀ n w, f n (π (n + 1) w) = π n w :=
    SequentialInverseLimit.bonding_projection (X := fun n ↦ (T n).Z) f
  have hinj : ∀ x y : W, (∀ n, π n x = π n y) → x = y := fun x y h ↦ Subtype.ext (funext h)
  have hTne : ∀ n, Nonempty (T n).Z := fun n ↦ by
    by_contra hne
    have : IsEmpty (T n).Z := not_nonempty_iff.1 hne
    exact (T n).noLab ⟨fun _ z ↦ isEmptyElim z, fun _ z ↦ isEmptyElim z, fun z ↦ isEmptyElim z⟩
  have hs' : ∀ n, Surjective (π n) := fun n ↦
    SequentialInverseLimit.surjective_projection (X := fun n ↦ (T n).Z) f (fun m ↦ (hT m).1) n
  have hfib : ∀ ε : ℝ, 0 < ε → ∃ n, ∀ x y, π n x = π n y → dist x y < ε := fun ε hε ↦
    exists_small_fibres (fun n x y h ↦ by rw [← hπ, ← hπ n y, h]) hinj hε
  have hdW : ∀ n w, (T n).d (π n w) = (T 0).d (π 0 w) := fun n w ↦ by
    induction n with
    | zero => rfl
    | succ n ih => rw [← ih, ← hπ n w]; exact (hT n).2.1 _
  have htW : ∀ n m, n ≤ m → ∀ k w, (T m).task n k (π m w) = (T n).task n k (π n w) := by
    intro n m hnm k w
    induction m, hnm using Nat.le_induction with
    | base => rfl
    | succ m hnm ih =>
      rw [← ih, ← hπ m w]
      exact (hT m).2.2.2.1 n (by omega) k _
  have hden : ∀ n, DenseRange ((T n).task n) := fun n ↦ by
    cases n with
    | zero => exact hden₀
    | succ n => exact (hT n).2.2.1
  have hnoLab : ¬ Lab Rel (fun w ↦ (T 0).d (π 0 w)) S := fun hL ↦ by
    obtain ⟨η, hη, h1⟩ := hL.transfer ((T 0).d.continuous.comp (π 0).continuous)
    obtain ⟨n, hn⟩ := hfib η hη
    choose σ hσ using hs' n
    refine (T n).noLab (h1 _ _ σ (fun z v hz ↦ ?_) fun z ↦ ?_)
    · change (T 0).d (π 0 (σ z)) v ≤ _
      rw [← hdW n, hσ]
      exact hz.trans (T n).lt.le
    · have h2 : IsClosed (π n '' {w | η ≤ dist w (σ z)}) :=
        ((isClosed_le continuous_const (by fun_prop)).isCompact.image (π n).continuous).isClosed
      have h3 : z ∉ π n '' {w | η ≤ dist w (σ z)} := by
        rintro ⟨w, hw, hwz⟩
        exact absurd hw (not_le.2 (hn w (σ z) (by rw [hσ, hwz])))
      filter_upwards [h2.isOpen_compl.mem_nhds h3] with y hy
      by_contra! h4
      exact hy ⟨σ y, h4, hσ y⟩
  have hU : Unicoherent W := by
    intro E F hE hEc hF hFc
    by_contra hcon
    obtain ⟨φ, hφE, hφF, ⟨a, ha, hφa⟩, ⟨b, hb, hφb⟩, hφ⟩ := exists_functions hE hF hcon
    obtain ⟨ε, hε, h1⟩ := CircleLogs.exists_factor_vec φ.continuous (by norm_num : (0 : ℝ) < 1 / 2)
    obtain ⟨n, hn⟩ := hfib ε hε
    obtain ⟨G, hG⟩ := h1 (π n) (π n).continuous hn
    obtain ⟨k, hk⟩ := (hden n).exists_dist_lt G (by norm_num : (0 : ℝ) < 1 / 2)
    have hm : n ≤ Nat.pair (Nat.pair n k) n := Nat.right_le_pair _ _
    generalize hmm : Nat.pair (Nat.pair n k) n = m at hm
    have hm1 : m.unpair.1.unpair.1 = n := by rw [← hmm]; simp
    have hm2 : m.unpair.1.unpair.2 = k := by rw [← hmm]; simp
    have hsepm := (hT m).2.2.2.2
    rw [hm1, hm2] at hsepm
    have hclose : ∀ w, |((T m).task n k (π m w)).1 - (φ w).1| < 1 ∧
        |((T m).task n k (π m w)).2.1 - (φ w).2.1| < 1 ∧
        |((T m).task n k (π m w)).2.2 - (φ w).2.2| < 1 := fun w ↦ by
      rw [htW n m hm k w]
      have h2 : dist ((T n).task n k (π n w)) (φ w) < 1 := by
        have h3 := (ContinuousMap.dist_apply_le_dist (f := G) (g := (T n).task n k)
          (π n w)).trans_lt hk
        have h4 := hG w
        rw [← dist_eq_norm] at h4
        rw [dist_comm] at h3
        linarith [dist_triangle ((T n).task n k (π n w)) (G (π n w)) (φ w)]
      rw [Prod.dist_eq, max_lt_iff, Prod.dist_eq, max_lt_iff] at h2
      exact h2
    refine hsepm (fun z h2 h3 h4 ↦ ?_) (π (m + 1) '' E) (π (m + 1) '' F)
      (hEc.image _ (π (m + 1)).continuous.continuousOn)
      (hFc.image _ (π (m + 1)).continuous.continuousOn) ?_ ?_ (π (m + 1) a)
      ⟨mem_image_of_mem _ ha.1, mem_image_of_mem _ ha.2⟩ (π (m + 1) b)
      ⟨mem_image_of_mem _ hb.1, mem_image_of_mem _ hb.2⟩ ?_ ?_
    · obtain ⟨w, rfl⟩ := hs' m z
      obtain ⟨h5, h6, h7⟩ := hclose w
      rw [abs_lt] at h5 h6
      have h8 := hφ w (by linarith [h5.2]) (by linarith [h6.2])
      rw [h4, zero_sub, abs_neg] at h7
      exact lt_asymm h7 h8
    · rintro _ ⟨w, hw, rfl⟩
      have h5 := (hclose w).1
      rw [abs_lt, hφE w hw] at h5
      change 1 ≤ ((T m).task n k (f m (π (m + 1) w))).1
      rw [hπ m w]
      linarith [h5.1]
    · rintro _ ⟨w, hw, rfl⟩
      have h5 := (hclose w).2.1
      rw [abs_lt, hφF w hw] at h5
      change 1 ≤ ((T m).task n k (f m (π (m + 1) w))).2.1
      rw [hπ m w]
      linarith [h5.1]
    · have h5 := (hclose a).2.2
      rw [abs_lt, hφa] at h5
      change ((T m).task n k (f m (π (m + 1) a))).2.2 < 0
      rw [hπ m a]
      linarith [h5.2]
    · have h5 := (hclose b).2.2
      rw [abs_lt, hφb] at h5
      change 0 < ((T m).task n k (f m (π (m + 1) b))).2.2
      rw [hπ m b]
      linarith [h5.1]
  exact ⟨W, inferInstance, inferInstance, π 0, hnoLab, hU⟩

/-- Over each compact locally connected space without labelling there is a hereditarily
unicoherent continuum without labelling. -/
public theorem exists_continuum [Finite J] [∀ v, Finite (L v)] {Z : Type} [TopologicalSpace Z]
    [CompactSpace Z] [MetrizableSpace Z] [LocallyConnectedSpace Z] (d : C(Z, J → ℝ)) {s S : ℝ}
    (hs : s < S) (h : ¬ Lab Rel d s) :
    ∃ (W : Type) (_ : MetricSpace W) (_ : CompactSpace W) (_ : ConnectedSpace W) (φ : C(W, Z)),
      ¬ Lab Rel (fun w ↦ d (φ w)) S ∧ Unicoherent W := by
  obtain ⟨S', hsm, hS'⟩ := exists_between hs
  obtain ⟨T, f, hT0, hT⟩ := exists_sequence (⟨Z, d, s, hsm, h, fun _ ↦ denseSeq _⟩ : Stage Rel S')
  have h1 := exists_limit T f hT (by rw [hT0]; exact denseRange_denseSeq _)
  rw [hT0] at h1
  obtain ⟨W, _, _, φ, hnoLab, hU⟩ := h1
  change ¬ Lab Rel (fun w ↦ d (φ w)) S' at hnoLab
  obtain ⟨w, hw⟩ := exists_component (d := fun w ↦ d (φ w)) (by fun_prop)
    hS' hnoLab
  have : CompactSpace (connectedComponent w) :=
    isCompact_iff_compactSpace.1 isClosed_connectedComponent.isCompact
  have : ConnectedSpace (connectedComponent w) :=
    isConnected_iff_connectedSpace.1 isConnected_connectedComponent
  exact ⟨connectedComponent w, inferInstance, inferInstance, inferInstance,
    φ.comp ⟨Subtype.val, continuous_subtypeVal⟩, hw,
    hU.of_injective continuous_subtypeVal Subtype.val_injective⟩

end TopologyByExample.OpenProblems.Resolved.Labels
