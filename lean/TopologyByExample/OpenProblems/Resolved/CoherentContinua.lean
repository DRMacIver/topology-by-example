/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.TreeCovers
import TopologyByExample.OpenProblems.Resolved.AttachedContinua
import Mathlib.Tactic

/-!
# Absolute retracts for hereditarily unicoherent continua have coherent systems of small continua

Let `X` be a metric continuum which is a retract of every hereditarily unicoherent metric continuum
containing it. Then the maps to a normed space containing `X` of hereditarily unicoherent continua,
if their images are close to `X`, are close to maps to `X`. We use this for maps to graphs spanned
by nets of `X`, and see that the points of a fine net have small neighbourhoods with components
which meet for neighbouring points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeFamilies

open Labels

/-- `X` is a retract of each hereditarily unicoherent metric continuum which contains it. -/
@[expose] public def IsRetractHU (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [ConnectedSpace Y] [MetrizableSpace Y]
    (i : X → Y), Unicoherent Y → IsEmbedding i → ∃ r : Y → X, Continuous r ∧ ∀ x, r (i x) = x

/-- Maps from hereditarily unicoherent continua with values near `X` are close to maps to `X`. -/
public theorem IsRetractHU.exists_close {X E : Type} {W : ℕ → Type} [MetricSpace X]
    [NormedAddCommGroup E]
    [∀ n, MetricSpace (W n)] [CompactSpace X] [∀ n, CompactSpace (W n)] [ConnectedSpace X]
    [∀ n, ConnectedSpace (W n)] (hX : IsRetractHU X) (uX : Unicoherent X)
    (uW : ∀ n, Unicoherent (W n)) {e : X → E} (he : Continuous e) (hi : Injective e)
    (φ : ∀ n, C(W n, E))
    (lim : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ w, ∃ x, dist (φ n w) (e x) < ε) :
    ∃ ψ : ∀ n, C(W n, X), ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ w, dist (φ n w) (e (ψ n w)) < ε := by
  have h1 : ∀ n, ∃ (w : W n) (x : X), ∀ y, dist (φ n w) (e x) ≤ dist (φ n w) (e y) := fun n ↦ by
    obtain ⟨w⟩ : Nonempty (W n) := inferInstance
    obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMinOn (univ_nonempty (α := X))
      (f := fun x ↦ dist (φ n w) (e x)) (by fun_prop)
    exact ⟨w, x, fun y ↦ hx (mem_univ y)⟩
  choose w x hx using h1
  let φ' : ∀ n, C(W n, E) := fun n ↦ ⟨fun z ↦ φ n z + (e (x n) - φ n (w n)), by fun_prop⟩
  have hφ' : ∀ n z, dist (φ' n z) (φ n z) = dist (φ n (w n)) (e (x n)) := fun n z ↦ by
    change dist (φ n z + (e (x n) - φ n (w n))) (φ n z) = _
    rw [dist_comm (φ n (w n)), dist_eq_norm, dist_eq_norm, add_sub_cancel_left]
  have hsmall : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, dist (φ n (w n)) (e (x n)) < ε := fun ε hε ↦
    (lim ε hε).mono fun n hn ↦ by
      obtain ⟨y, hy⟩ := hn (w n)
      exact (hx n y).trans_lt hy
  obtain ⟨Y, _, _, _, _, i, uY, hiY, h⟩ := AttachedContinua.exists_attached uX uW he hi φ'
    (fun n ↦ ⟨w n, x n, by simp [φ']⟩) fun ε hε ↦ by
      filter_upwards [lim (ε / 2) (by positivity), hsmall (ε / 2) (by positivity)] with n h1 h2 z
      obtain ⟨y, hy⟩ := h1 z
      refine ⟨y, (dist_triangle _ (φ n z) _).trans_lt ?_⟩
      rw [hφ']
      linarith
  obtain ⟨r, hr, hri⟩ := hX Y i uY hiY
  obtain ⟨ψ, hψ⟩ := h r hr hri
  refine ⟨ψ, fun ε hε ↦ ?_⟩
  filter_upwards [hψ (ε / 2) (by positivity), hsmall (ε / 2) (by positivity)] with n h1 h2 z
  refine (dist_triangle _ (φ' n z) _).trans_lt ?_
  rw [dist_comm (φ n z), hφ']
  linarith [h1 z]

/-- The isometric embedding of a compact metric space in the space of continuous functions. -/
public theorem exists_isometry (X : Type) [MetricSpace X] [CompactSpace X] :
    ∃ e : X → C(X, ℝ), Isometry e := by
  refine ⟨fun x ↦ ⟨fun y ↦ dist x y, by fun_prop⟩, Isometry.of_dist_eq fun x y ↦ ?_⟩
  refine le_antisymm ((ContinuousMap.dist_le dist_nonneg).2 fun z ↦ ?_) ?_
  · exact abs_dist_sub_le x y z
  · have := ContinuousMap.dist_apply_le_dist (f := (⟨fun z ↦ dist x z, by fun_prop⟩ : C(X, ℝ)))
      (g := ⟨fun z ↦ dist y z, by fun_prop⟩) y
    simpa [Real.dist_eq] using this

section Classes

variable {X V : Type} [MetricSpace X] (p : V → X) (δ ε : ℝ)

/-- Two points of a ball with distance less than `ε`. -/
private def Near (v : V) (x y : Metric.closedBall (p v) δ) : Prop := dist x y < ε

/-- The classes of the points of a ball which can be joined by chains with steps `ε`. -/
private abbrev Cls (v : V) : Type :=
  Quot (Near p δ ε v)

/-- Two classes meet in a point of both balls. -/
private def Meet (u v : V) (a : Cls p δ ε u) (b : Cls p δ ε v) : Prop :=
  ∃ (x : X) (hu : x ∈ Metric.closedBall (p u) δ) (hv : x ∈ Metric.closedBall (p v) δ),
    Quot.mk _ ⟨x, hu⟩ = a ∧ Quot.mk _ ⟨x, hv⟩ = b

variable {ε}

private theorem finite_cls [CompactSpace X] (hε : 0 < ε) (v : V) : Finite (Cls p δ ε v) := by
  let _ : TopologicalSpace (Cls p δ ε v) := ⊥
  have : DiscreteTopology (Cls p δ ε v) := ⟨rfl⟩
  have h1 : Continuous (Quot.mk _ : Metric.closedBall (p v) δ → Cls p δ ε v) :=
    continuous_discrete_rng.2 fun a ↦ Metric.isOpen_iff.2 fun x hx ↦
      ⟨ε, hε, fun y hy ↦ (Quot.sound (r := Near p δ ε v) (Metric.mem_ball.1 hy)).trans hx⟩
  have : CompactSpace (Metric.closedBall (p v) δ) :=
    isCompact_iff_compactSpace.1 Metric.isClosed_closedBall.isCompact
  have : CompactSpace (Cls p δ ε v) := Quot.mk_surjective.compactSpace h1
  exact finite_of_compact_of_discrete

variable {p δ}

private theorem mem_iff_of_mk_eq {v : V} {O : Set (Metric.closedBall (p v) δ)}
    (hO : ∀ x y, dist x y < ε → (x ∈ O ↔ y ∈ O)) {x y : Metric.closedBall (p v) δ}
    (h : (Quot.mk _ x : Cls p δ ε v) = Quot.mk _ y) : x ∈ O ↔ y ∈ O :=
  iff_of_eq (congrArg (Quot.lift (fun x ↦ x ∈ O) fun a b hab ↦ propext (hO a b hab)) h)

/-- Limits of coherent choices of classes. -/
private theorem exists_continua [CompactSpace X] {A : V → V → Prop}
    (h : ∀ n : ℕ, ∃ c : ∀ v, Cls p δ (1 / ((n : ℝ) + 1)) v, ∀ u v,
      A u v → Meet p δ _ u v (c u) (c v)) :
    ∃ K : V → Set X,
      (∀ v, IsCompact (K v) ∧ IsConnected (K v) ∧ K v ⊆ Metric.closedBall (p v) δ) ∧
      ∀ u v, A u v → (K u ∩ K v).Nonempty := by
  classical
  have hcomp : ∀ v, CompactSpace (Metric.closedBall (p v) δ) := fun v ↦
    isCompact_iff_compactSpace.1 Metric.isClosed_closedBall.isCompact
  choose c hc using h
  have h1 : ∀ n v, ∃ x : Metric.closedBall (p v) δ, Quot.mk _ x = c n v := fun n v ↦
    Quot.exists_rep _
  choose x hx using h1
  let l : Ultrafilter ℕ := Ultrafilter.of atTop
  have hl : (l : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  have hlim : ∀ {Z : Type} [TopologicalSpace Z] [CompactSpace Z] (f : ℕ → Z),
      ∃ z, Tendsto f l (𝓝 z) := fun f ↦ by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (l.map f) (by simp)
    exact ⟨z, hz⟩
  choose z hz using fun v ↦ hlim fun n ↦ x n v
  have key : ∀ v (y : ℕ → Metric.closedBall (p v) δ) (y₀),
      Tendsto y l (𝓝 y₀) →
      (∀ᶠ n : ℕ in l, (Quot.mk _ (y n) : Cls p δ (1 / ((n : ℝ) + 1)) v) = c n v) →
      y₀ ∈ connectedComponent (z v) := fun v y y₀ hy hyc ↦ by
    rw [connectedComponent_eq_iInter_isClopen, mem_iInter]
    rintro ⟨O, hO, hzO⟩
    obtain ⟨ε, hε, h2⟩ : ∃ ε : ℝ, 0 < ε ∧ ∀ a b : Metric.closedBall (p v) δ, dist a b < ε →
        (a ∈ O ↔ b ∈ O) := by
      obtain ⟨ε, hε, h2⟩ := lebesgue_number_lemma_of_metric
        (c := fun b : Bool ↦ if b then O else Oᶜ) isCompact_univ (by
          rintro (_ | _)
          · simpa using hO.isClosed
          · simpa using hO.isOpen) fun a _ ↦ mem_iUnion.2 (by
            by_cases ha : a ∈ O
            exacts [⟨true, by simpa using ha⟩, ⟨false, by simpa using ha⟩])
      refine ⟨ε, hε, fun a b hab ↦ ?_⟩
      obtain ⟨i, hi⟩ := h2 b (mem_univ b)
      have ha := hi hab
      have hb := hi (Metric.mem_ball_self hε)
      cases i
      · exact iff_of_false (by simpa using ha) (by simpa using hb)
      · exact iff_of_true (by simpa using ha) (by simpa using hb)
    have h3 : ∀ᶠ n : ℕ in l, 1 / ((n : ℝ) + 1) < ε :=
      hl (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε)
    have h4 : ∀ᶠ n in l, y n ∈ O := by
      filter_upwards [h3, hyc, hz v (hO.isOpen.mem_nhds hzO)] with n hn hn' hn''
      exact (mem_iff_of_mk_eq (fun a b hab ↦ h2 a b (hab.trans hn))
        (hn'.trans (hx n v).symm)).2 hn''
    exact hO.isClosed.mem_of_tendsto hy h4
  refine ⟨fun v ↦ Subtype.val '' connectedComponent (z v), fun v ↦
    ⟨isClosed_connectedComponent.isCompact.image continuous_subtypeVal,
      isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn, ?_⟩,
    fun u v huv ↦ ?_⟩
  · rintro _ ⟨a, -, rfl⟩
    exact a.property
  · choose a ha hb h5 h6 using fun n ↦ hc n u v huv
    obtain ⟨a₀, ha₀⟩ := hlim a
    have h7 : a₀ ∈ Metric.closedBall (p u) δ :=
      Metric.isClosed_closedBall.mem_of_tendsto ha₀ (.of_forall ha)
    have h8 : a₀ ∈ Metric.closedBall (p v) δ :=
      Metric.isClosed_closedBall.mem_of_tendsto ha₀ (.of_forall hb)
    exact ⟨a₀, ⟨⟨a₀, h7⟩, key u (fun n ↦ ⟨a n, ha n⟩) _ (tendsto_subtype_rng.2 ha₀)
      (.of_forall h5), rfl⟩, ⟨a₀, h8⟩, key v (fun n ↦ ⟨a n, hb n⟩) _ (tendsto_subtype_rng.2 ha₀)
      (.of_forall h6), rfl⟩

end Classes

/-- If there is no coherent choice of labels at the points `a v`, then some hereditarily unicoherent
continuum near these points has no labelling. -/
private theorem exists_unlabelled {V : Type} [Finite V] {L : V → Type} [∀ v, Finite (L v)]
    {Rel : ∀ u v, L u → L v → Prop} {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (a : V → E) {r S : ℝ} (hr : 0 ≤ r) (hS : r < S)
    (h : ¬ ∃ c : ∀ v, L v, ∀ u v, dist (a u) (a v) ≤ r → Rel u v (c u) (c v)) :
    ∃ (W : Type) (_ : MetricSpace W) (_ : CompactSpace W) (_ : ConnectedSpace W)
      (φ : C(W, E)), Unicoherent W ∧ (∀ w, ∃ v, dist (φ w) (a v) ≤ r) ∧
      ¬ Lab Rel (fun w v ↦ dist (φ w) (a v)) S := by
  let P : Type := {b : V × V // dist (a b.1) (a b.2) ≤ r}
  let _ : TopologicalSpace P := ⊥
  have : DiscreteTopology P := ⟨rfl⟩
  let g : P × unitInterval → E := fun b ↦
    AffineMap.lineMap (k := ℝ) (a b.1.val.1) (a b.1.val.2) (b.2 : ℝ)
  have hg : Continuous g := continuous_prod_of_discrete_left.2 fun b ↦ by
    have h1 : Continuous (AffineMap.lineMap (k := ℝ) (a b.val.1) (a b.val.2)) :=
      AffineMap.lineMap_continuous
    exact h1.comp continuous_subtypeVal
  have hsegm : ∀ b t, dist (g (b, t)) (a b.val.1) ≤ r ∧ dist (g (b, t)) (a b.val.2) ≤ r :=
    fun b t ↦ by
      have h1 : dist (a b.val.1) (a b.val.2) ≤ r := b.property
      simp only [g]
      rw [dist_lineMap_left, dist_lineMap_right, Real.norm_of_nonneg t.property.1,
        Real.norm_of_nonneg (sub_nonneg.2 t.property.2)]
      exact ⟨(mul_le_of_le_one_left dist_nonneg t.property.2).trans h1,
        (mul_le_of_le_one_left dist_nonneg (sub_le_self _ t.property.1)).trans h1⟩
  have : CompactSpace (range g) := isCompact_iff_compactSpace.1 (isCompact_range hg)
  have hg' : Continuous (rangeFactorization g) := hg.subtype_mk _
  have hq : IsQuotientMap (rangeFactorization g) :=
    hg'.isClosedMap.isQuotientMap hg' rangeFactorization_surjective
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have : LocallyConnectedSpace (range g) := hq.isCoinducing.locallyConnectedSpace
  let d : C(range g, V → ℝ) := ⟨fun z v ↦ dist z.val (a v), by fun_prop⟩
  have hno : ¬ Lab Rel d r := by
    rintro ⟨q, h1, h2⟩
    have hself : ∀ v, dist (a v) (a v) ≤ r := fun v ↦ by rwa [dist_self]
    let pt : V → range g := fun v ↦ ⟨g (⟨(v, v), hself v⟩, 0), mem_range_self _⟩
    refine h ⟨fun v ↦ q v (pt v), fun u v huv ↦ ?_⟩
    let γ : unitInterval → range g := fun t ↦ ⟨g (⟨(u, v), huv⟩, t), mem_range_self _⟩
    have hγ : Continuous γ := (hg.comp (Continuous.prodMk_right _)).subtype_mk _
    have hγu : γ 0 = pt u := Subtype.ext (by simp [γ, pt, g])
    have hγv : γ 1 = pt v := Subtype.ext (by simp [γ, pt, g])
    have h3 : IsLocallyConstant fun t ↦ q v (γ t) := (IsLocallyConstant.iff_eventually_eq _).2
      fun t ↦ (hγ.continuousAt.eventually (h1 v (γ t) (hsegm _ t).2)).mono fun s hs ↦
        hs (hsegm _ s).2
    have h4 := h3.apply_eq_of_preconnectedSpace 0 1
    simp only [hγu, hγv] at h4
    change Rel u v (q u (pt u)) (q v (pt v))
    rw [← h4]
    have h5 := hsegm ⟨(u, v), huv⟩ 0
    have h6 := h2 (γ 0) u v h5.1 h5.2
    rwa [hγu] at h6
  obtain ⟨W, _, _, _, φ, h1, h2⟩ := exists_continuum d hS hno
  refine ⟨W, inferInstance, inferInstance, inferInstance,
    ⟨fun w ↦ (φ w).val, by fun_prop⟩, h2, fun w ↦ ?_, h1⟩
  obtain ⟨⟨b, t⟩, hb⟩ := (φ w).property
  refine ⟨b.val.1, ?_⟩
  change dist (φ w).val _ ≤ _
  rw [← hb]
  exact (hsegm b t).1

/-- The coherent systems of continua in absolute retracts. -/
public theorem IsRetractHU.coherent {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    (hX : IsRetractHU X) (uX : Unicoherent X) : Coherent X := by
  intro δ hδ
  by_contra hcon
  let η : ℕ → ℝ := fun n ↦ δ / 8 * (1 / (n + 1))
  have hη : ∀ n, 0 < η n := fun n ↦ by positivity
  have hηδ : ∀ n, η n ≤ δ / 8 := fun n ↦ by
    refine mul_le_of_le_one_right (by positivity) ?_
    rw [div_le_one (by positivity)]
    linarith [n.cast_nonneg (α := ℝ)]
  have hηlim : Tendsto η atTop (𝓝 0) := by
    simpa only [mul_zero] using
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (δ / 8)
  have hnet : ∀ n, ∃ s : Set X, s.Finite ∧ univ ⊆ ⋃ x ∈ s, Metric.ball x (η n) := fun n ↦ by
    obtain ⟨s, -, hs, h⟩ := isCompact_univ.finite_cover_balls (X := X) (hη n)
    exact ⟨s, hs, h⟩
  choose s hs hsn using hnet
  have hfin : ∀ n, Finite (s n) := fun n ↦ (hs n).to_subtype
  let p : ∀ n, s n → X := fun n ↦ Subtype.val
  obtain ⟨e, he⟩ := exists_isometry X
  have h1 : ∀ n, ∃ ε : ℝ, 0 < ε ∧ ¬ ∃ c : ∀ v, Cls (p n) δ ε v, ∀ u v,
      dist (p n u) (p n v) ≤ 2 * η n → Meet (p n) δ ε u v (c u) (c v) := fun n ↦ by
    by_contra! h2
    obtain ⟨K, hK, hKK⟩ := exists_continua fun k : ℕ ↦ h2 (1 / (k + 1)) (by positivity)
    refine hcon ⟨s n, hfin n, p n, η n, K, hη n, by linarith [hηδ n], fun x ↦ ?_, hK, hKK⟩
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hsn n (mem_univ x))
    exact ⟨⟨y, hy⟩, (Metric.mem_ball.1 hxy).le⟩
  choose ε hε hno using h1
  have := fun n v ↦ finite_cls (p n) δ (hε n) v
  choose W _ _ _ φ uW hφ hlab using fun n ↦
    exists_unlabelled (Rel := Meet (p n) δ (ε n)) (fun v ↦ e (p n v)) (r := 2 * η n) (S := δ / 2)
      (by linarith [hη n]) (by linarith [hηδ n]) (by simpa only [he.dist_eq] using hno n)
  obtain ⟨ψ, hψ⟩ := hX.exists_close uX uW he.continuous he.injective φ fun r hr ↦ by
    filter_upwards [hηlim.eventually_lt_const (half_pos hr)] with n hn w
    obtain ⟨v, hv⟩ := hφ n w
    exact ⟨p n v, by linarith⟩
  obtain ⟨n, hn⟩ := (hψ (δ / 8) (by positivity)).exists
  refine hlab n ?_
  classical
  let q : ∀ v : s n, W n → Cls (p n) δ (ε n) v := fun v w ↦
    if h : ψ n w ∈ Metric.closedBall (p n v) δ then Quot.mk _ ⟨ψ n w, h⟩ else
      Quot.mk _ ⟨p n v, Metric.mem_closedBall_self hδ.le⟩
  have hq : ∀ w v, dist (φ n w) (e (p n v)) ≤ δ / 2 → ∃ h : ψ n w ∈ Metric.closedBall (p n v) δ,
      q v w = Quot.mk _ ⟨ψ n w, h⟩ := fun w v hv ↦ by
    have h : ψ n w ∈ Metric.closedBall (p n v) δ := by
      rw [Metric.mem_closedBall, ← he.dist_eq]
      have h2 := hn w
      rw [dist_comm] at h2
      linarith [dist_triangle (e (ψ n w)) (φ n w) (e (p n v))]
    exact ⟨h, dite_eq_left h⟩
  refine ⟨q, fun v w hw ↦ ?_, fun w u v hu hv ↦ ?_⟩
  · filter_upwards [(ψ n).continuous.continuousAt.eventually (Metric.ball_mem_nhds _ (hε n))]
      with y hy hyv
    obtain ⟨h2, h3⟩ := hq w v hw
    obtain ⟨h4, h5⟩ := hq y v hyv
    rw [h3, h5]
    exact Quot.sound hy
  · obtain ⟨h2, h3⟩ := hq w u hu
    obtain ⟨h4, h5⟩ := hq w v hv
    exact ⟨ψ n w, h2, h4, h3.symm, h5.symm⟩

end TopologyByExample.OpenProblems.Resolved.TreeFamilies
