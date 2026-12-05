import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_10

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a set is open in a metric-induced topology iff it is a union of balls in the metric. -/
private theorem isOpen_iff_of_isMetricOn {Y : Type u} [TopologicalSpace Y] {σ : Y → Y → ℝ}
    (hσ : IsMetricOn σ) (U : Set Y) :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, σ x y < r → y ∈ U := by
  have h := isOpen_metricTopology_iff (ρ := σ) (U := U)
  rw [hσ.2] at h
  exact h

/-- Auxiliary: open balls are open. -/
private theorem isOpen_ball_of_isMetricOn {Y : Type u} [TopologicalSpace Y] {σ : Y → Y → ℝ}
    (hσ : IsMetricOn σ) (y : Y) (r : ℝ) : IsOpen {s : Y | σ y s < r} := by
  rw [isOpen_iff_of_isMetricOn hσ]
  intro s hs
  have hs' : σ y s < r := hs
  refine ⟨r - σ y s, by linarith, fun t ht => ?_⟩
  have htri := hσ.1.1.2.2.2 y s t
  show σ y t < r
  linarith

/-- Auxiliary: a real number bounded by `b + e` for all small `e > 0` is bounded by `b`. -/
private theorem le_of_small {a b : ℝ} (h : ∀ e : ℝ, 0 < e → a ≤ b + e) : a ≤ b := by
  by_contra hc
  rw [not_le] at hc
  have := h ((a - b) / 2) (by linarith)
  linarith

/-- Auxiliary: if all pairs in `S` are within `c`, so are all pairs in the closure of `S`. -/
private theorem closure_pair_le {Y : Type u} [TopologicalSpace Y] {σ : Y → Y → ℝ}
    (hσ : IsMetricOn σ) {S : Set Y} {c : ℝ} (hS : ∀ z ∈ S, ∀ z' ∈ S, σ z z' ≤ c)
    {y y' : Y} (hy : y ∈ closure S) (hy' : y' ∈ closure S) : σ y y' ≤ c := by
  have htri := hσ.1.1.2.2.2
  have hsymm := hσ.1.1.2.2.1
  have hrefl := hσ.1.1.1
  have hnear : ∀ v ∈ closure S, ∀ r : ℝ, 0 < r → ∃ s ∈ S, σ v s < r := by
    intro v hv r hr
    have hmem : v ∈ {s : Y | σ v s < r} := by
      show σ v v < r
      rw [hrefl]
      exact hr
    obtain ⟨s, hso, hsS⟩ := mem_closure_iff.1 hv _ (isOpen_ball_of_isMetricOn hσ v r) hmem
    exact ⟨s, hsS, hso⟩
  apply le_of_small
  intro e he
  obtain ⟨s, hsS, hs⟩ := hnear y hy (e / 2) (by linarith)
  obtain ⟨s', hs'S, hs'⟩ := hnear y' hy' (e / 2) (by linarith)
  have h1 := hS s hsS s' hs'S
  have h2 := htri y s y'
  have h3 := htri s s' y'
  have h4 := hsymm s' y'
  linarith

/-- Auxiliary: a set whose pairwise distances are at most `c` has diameter at most `ofReal c`. -/
private theorem diam_le_of_pairwise_le {Y : Type u} {σ : Y → Y → ℝ} {S : Set Y} {c : ℝ}
    (hS : ∀ z ∈ S, ∀ z' ∈ S, σ z z' ≤ c) : diam σ S ≤ ENNReal.ofReal c := by
  unfold diam
  exact iSup₂_le fun z hz => iSup₂_le fun z' hz' => ENNReal.ofReal_le_ofReal (hS z hz z' hz')

/-- Auxiliary: each distance inside `S` is bounded by the diameter of `S`. -/
private theorem ofReal_le_diam {Y : Type u} {σ : Y → Y → ℝ} {S : Set Y} {z z' : Y}
    (hz : z ∈ S) (hz' : z' ∈ S) : ENNReal.ofReal (σ z z') ≤ diam σ S := by
  unfold diam
  exact le_iSup₂_of_le z hz (le_iSup₂_of_le z' hz' le_rfl)

/-- Auxiliary: a diameter strictly below `ofReal c` (with `c > 0`) bounds all pairwise distances by `c`. -/
private theorem pairwise_le_of_diam_lt {Y : Type u} {σ : Y → Y → ℝ} {S : Set Y} {c : ℝ}
    (hc : 0 < c) (h : diam σ S < ENNReal.ofReal c) : ∀ z ∈ S, ∀ z' ∈ S, σ z z' ≤ c :=
  fun _ hz _ hz' =>
    ((ENNReal.ofReal_lt_ofReal_iff hc).1 (lt_of_le_of_lt (ofReal_le_diam hz hz') h)).le

/-- Engelking 4.3.16 (presupposed by the statement and its proof). For a continuous mapping `f` of a
subset `A` of a topological space `X` into a metric space `(Y, σ)`, every point of `A` has oscillation
zero, so `A` lies in the set of points of zero oscillation of `f`. -/
theorem subset_oscillationZeroSet_of_continuous {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] (σ : Y → Y → ℝ) (hσ : IsMetricOn σ)
    (A : Set X) (f : A → Y) (hf : Continuous f) :
    A ⊆ oscillationZeroSet σ A f := by
  intro x hx
  show OscillationZeroAt σ A f x
  intro ε hε
  have hpre : IsOpen (f ⁻¹' {s : Y | σ (f ⟨x, hx⟩) s < ε / 3}) :=
    hf.isOpen_preimage _ (isOpen_ball_of_isMetricOn hσ _ _)
  obtain ⟨V, hV, hVpre⟩ := isOpen_induced_iff.1 hpre
  have hall : ∀ q : A, (q : X) ∈ V → σ (f ⟨x, hx⟩) (f q) < ε / 3 := by
    intro q hq
    have hq' : q ∈ Subtype.val ⁻¹' V := hq
    rw [hVpre] at hq'
    exact hq'
  refine ⟨V, hV, ?_, ?_⟩
  · have hmem : (⟨x, hx⟩ : A) ∈ Subtype.val ⁻¹' V := by
      rw [hVpre]
      show σ (f ⟨x, hx⟩) (f ⟨x, hx⟩) < ε / 3
      rw [hσ.1.1.1]
      linarith
    exact hmem
  · have hbound : ∀ z ∈ f '' {p : A | (p : X) ∈ V}, ∀ z' ∈ f '' {p : A | (p : X) ∈ V},
        σ z z' ≤ 2 * (ε / 3) := by
      rintro _ ⟨q, hq, rfl⟩ _ ⟨q', hq', rfl⟩
      have h1 := hall q hq
      have h2 := hall q' hq'
      have h3 := hσ.1.1.2.2.2 (f q) (f ⟨x, hx⟩) (f q')
      have h4 := hσ.1.1.2.2.1 (f q) (f ⟨x, hx⟩)
      linarith
    have hc := diam_le_of_pairwise_le hbound
    exact lt_of_le_of_lt hc ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))

/-- Engelking 4.3.16. Let `X` be a topological space, `(Y, σ)` a complete metric space, and `A` a dense
subset of `X`. Every continuous mapping `f : A → Y` extends to a continuous mapping `F` defined on the set
of points of `X` at which the oscillation of `f` is zero. -/
theorem exists_continuous_extension_on_oscillationZeroSet {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] (σ : Y → Y → ℝ) (hσ : IsMetricOn σ)
    (hcomplete : IsCompleteMetric σ)
    (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    ∃ F : oscillationZeroSet σ A f → Y, Continuous F ∧
      ∀ (a : A) (h : (a : X) ∈ oscillationZeroSet σ A f), F ⟨a, h⟩ = f a := by
  -- Continuity of `f` is not needed for the extension argument itself.
  have _ := hf
  -- Step 1: each point of the zero-oscillation set lies in the intersection of the closures.
  have key : ∀ x : oscillationZeroSet σ A f, ∃ y : Y, ∀ U : Set X, IsOpen U → (x : X) ∈ U →
      y ∈ closure (f '' {a : A | (a : X) ∈ U}) := by
    rintro ⟨x, hx⟩
    have hx' : OscillationZeroAt σ A f x := hx
    have hclosed : ∀ U : {U : Set X // IsOpen U ∧ x ∈ U},
        @IsClosed Y (metricTopology σ) (closure (f '' {a : A | (a : X) ∈ U.1})) := by
      intro U
      rw [hσ.2]
      exact isClosed_closure
    have hfip : FiniteIntersectionProperty
        (fun U : {U : Set X // IsOpen U ∧ x ∈ U} => closure (f '' {a : A | (a : X) ∈ U.1})) := by
      unfold FiniteIntersectionProperty
      refine ⟨⟨⟨univ, isOpen_univ, mem_univ x⟩⟩, ?_⟩
      intro T _
      have hUo : IsOpen (⋂ s ∈ T, s.1) :=
        isOpen_biInter_finset (f := fun s : {U : Set X // IsOpen U ∧ x ∈ U} => s.1)
          fun s _ => s.2.1
      have hxU : x ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
      obtain ⟨a, haU, haA⟩ := hA.inter_open_nonempty _ hUo ⟨x, hxU⟩
      refine ⟨f ⟨a, haA⟩, mem_iInter₂.2 fun s hs => subset_closure ⟨⟨a, haA⟩, ?_, rfl⟩⟩
      exact mem_iInter₂.1 haU s hs
    have hsmall : ∀ ε : ℝ, 0 < ε → ∃ s : {U : Set X // IsOpen U ∧ x ∈ U},
        diam σ (closure (f '' {a : A | (a : X) ∈ s.1})) < ENNReal.ofReal ε := by
      intro ε hε
      obtain ⟨U, hUo, hxU, hd⟩ := hx' (ε / 2) (by linarith)
      refine ⟨⟨U, hUo, hxU⟩, ?_⟩
      have hS := pairwise_le_of_diam_lt (by linarith : (0 : ℝ) < ε / 2) hd
      have hc : diam σ (closure (f '' {a : A | (a : X) ∈ U})) ≤ ENNReal.ofReal (ε / 2) :=
        diam_le_of_pairwise_le (fun y hy y' hy' => closure_pair_le hσ hS hy hy')
      exact lt_of_le_of_lt hc ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))
    obtain ⟨y, hy⟩ := (isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam σ hσ.1).1 hcomplete
      {U : Set X // IsOpen U ∧ x ∈ U}
      (fun U => closure (f '' {a : A | (a : X) ∈ U.1})) hclosed hfip hsmall
    exact ⟨y, fun U hU hxU => Set.mem_iInter.1 hy ⟨U, hU, hxU⟩⟩
  choose F hF using key
  refine ⟨F, ?_, ?_⟩
  · -- Step 2: continuity of the extension at each point.
    refine continuous_iff_continuousAt.2 fun p => tendsto_nhds.2 fun V hVo hFp => ?_
    obtain ⟨r, hr, hball⟩ := (isOpen_iff_of_isMetricOn hσ V).1 hVo (F p) hFp
    have hpX : OscillationZeroAt σ A f p.1 := p.2
    obtain ⟨U, hUo, hpU, hd⟩ := hpX (r / 2) (by linarith)
    have hS := pairwise_le_of_diam_lt (by linarith : (0 : ℝ) < r / 2) hd
    have hUB : IsOpen (Subtype.val ⁻¹' U : Set (oscillationZeroSet σ A f)) :=
      hUo.preimage continuous_subtype_val
    filter_upwards [hUB.mem_nhds hpU] with q hq
    apply hball
    have h1 := closure_pair_le hσ hS (hF p U hUo hpU) (hF q U hUo hq)
    linarith
  · -- Step 3: the extension agrees with `f` on `A`.
    intro a h
    have hx' : OscillationZeroAt σ A f a := h
    have h0 : σ (F ⟨a, h⟩) (f a) ≤ 0 := by
      apply le_of_small
      intro e he
      obtain ⟨U, hUo, haU, hd⟩ := hx' (e / 2) (by linarith)
      have hS := pairwise_le_of_diam_lt (by linarith : (0 : ℝ) < e / 2) hd
      have hfa : f a ∈ closure (f '' {p : A | (p : X) ∈ U}) := subset_closure ⟨a, haU, rfl⟩
      have h1 := closure_pair_le hσ hS (hF ⟨a, h⟩ U hUo haU) hfa
      linarith
    exact hσ.1.2 _ _ (le_antisymm h0 (hσ.1.1.2.1 _ _))

end Engelking
