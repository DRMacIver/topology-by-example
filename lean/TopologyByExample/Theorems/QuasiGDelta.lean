/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiPi
public import TopologyByExample.Theorems.QuasiTransfers

/-!
# Completely quasi-metrizable subspaces

For each open set in the intersection, take the reciprocal of the directed
distance to its complement, truncating the distance at one before inverting.
Only increases in these reciprocals incur a penalty, so forward balls
remain neighbourhoods. Along a forward Cauchy sequence each reciprocal
is eventually bounded, keeping the symmetric limit inside every open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace Y]

namespace QuasiGDelta

variable (q : CompatibleQuasiMetric Y)

private noncomputable def radii (V : Set Y) (x : Y) : Set ℝ :=
  insert 1 (q.d x '' Vᶜ)

private noncomputable def radius (V : Set Y) (x : Y) : ℝ :=
  sInf (radii q V x)

private theorem bounded (V : Set Y) (x : Y) : BddBelow (radii q V x) := by
  refine ⟨0, ?_⟩
  rintro _ (rfl | ⟨y, _, rfl⟩)
  · exact zero_le_one
  exact q.nonneg _ _

private theorem radius_le {V : Set Y} {x y : Y} (hy : y ∉ V) :
    radius q V x ≤ q.d x y :=
  csInf_le (bounded q V x) (Or.inr ⟨y, hy, rfl⟩)

private theorem radius_pos {V : Set Y} {x : Y} (hV : V ∈ 𝓝 x) : 0 < radius q V x := by
  obtain ⟨ε, hε, he⟩ := (q.basis x).mem_iff.mp hV
  refine lt_of_lt_of_le (lt_min hε zero_lt_one) (le_csInf (insert_nonempty _ _) ?_)
  rintro _ (rfl | ⟨y, hy, rfl⟩)
  · exact min_le_right _ _
  exact min_le_of_left_le (le_of_not_gt fun h ↦ hy (he h))

private theorem radius_sub (V : Set Y) (x y : Y) :
    radius q V x - radius q V y ≤ q.d x y := by
  rw [sub_le_comm]
  refine le_csInf (insert_nonempty _ _) ?_
  rintro _ (rfl | ⟨z, hz, rfl⟩)
  · exact (sub_le_self _ (q.nonneg x y)).trans <|
      csInf_le (bounded q V x) (Or.inl rfl)
  rw [sub_le_iff_le_add']
  exact (radius_le q hz).trans (q.triangle _ _ _)

private noncomputable def cap (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem cap_pos (n : ℕ) : 0 < cap n := by
  unfold cap
  positivity

variable {f : X → Y} (V : ℕ → Set Y)

private noncomputable def penalty (x y : X) (f : X → Y) : ℝ :=
  ⨆ n, min (max 0 ((radius q (V n) (f y))⁻¹ - (radius q (V n) (f x))⁻¹)) (cap n)

private theorem pen_nonneg (x y : X) : 0 ≤ penalty q V x y f :=
  Real.iSup_nonneg fun n ↦ le_min (le_max_left _ _) (cap_pos n).le

private theorem diff_le (x y : X) {i : ℕ} (h : penalty q V x y f < cap i) :
    (radius q (V i) (f y))⁻¹ - (radius q (V i) (f x))⁻¹ ≤ penalty q V x y f := by
  have hi : min (max 0 ((radius q (V i) (f y))⁻¹ - (radius q (V i) (f x))⁻¹))
      (cap i) ≤ penalty q V x y f := by
    unfold penalty
    refine le_ciSup (f := fun n ↦
      min (max 0 ((radius q (V n) (f y))⁻¹ - (radius q (V n) (f x))⁻¹)) (cap n)) ?_ i
    refine ⟨1, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact (min_le_right _ _).trans (div_le_self zero_le_one (le_add_of_nonneg_left
      (Nat.cast_nonneg _)))
  exact (le_max_right 0 _).trans ((min_le_iff.mp hi).resolve_right h.not_ge)

private theorem pen_triangle (x y z : X) :
    penalty q V x z f ≤ penalty q V x y f + penalty q V y z f := by
  have h₁ : 0 ≤ penalty q V x y f := pen_nonneg q V _ _
  have h₂ : 0 ≤ penalty q V y z f := pen_nonneg q V _ _
  refine Real.iSup_le (fun i ↦ ?_) (add_nonneg h₁ h₂)
  by_cases hi : cap i ≤ penalty q V x y f + penalty q V y z f
  · exact min_le_of_right_le hi
  refine min_le_of_left_le (max_le (add_nonneg h₁ h₂) ?_)
  have he := add_le_add
    (diff_le q V x y ((le_add_of_nonneg_right h₂).trans_lt (lt_of_not_ge hi)))
    (diff_le q V y z ((le_add_of_nonneg_left h₁).trans_lt (lt_of_not_ge hi)))
  rw [add_comm, sub_add_sub_cancel] at he
  exact he

private theorem pen_small {α : Type*} {l : Filter α} (x y : α → X)
    (h : ∀ i, ∀ δ : ℝ, 0 < δ → ∀ᶠ a in l,
      (radius q (V i) (f (y a)))⁻¹ - (radius q (V i) (f (x a)))⁻¹ < δ)
    {ε : ℝ} (hε : 0 < ε) : ∀ᶠ a in l, penalty q V (x a) (y a) f < ε := by
  obtain ⟨δ, hδ, hd⟩ := exists_between hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  have h' : ∀ᶠ a in l, ∀ i ∈ Iio N,
      (radius q (V i) (f (y a)))⁻¹ - (radius q (V i) (f (x a)))⁻¹ < δ :=
    (eventually_all_finite (finite_Iio N)).2 fun i _ ↦ h i δ hδ
  filter_upwards [h'] with a ha
  refine lt_of_le_of_lt (Real.iSup_le (fun i ↦ ?_) hδ.le) hd
  rcases lt_or_ge i N with hi | hi
  · exact min_le_of_left_le (max_le hδ.le (ha i hi).le)
  · refine min_le_of_right_le (le_trans ?_ hN.le)
    exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hi)

variable [TopologicalSpace X]

private theorem forward (hf : Continuous f) (x : X) (hx : ∀ i, V i ∈ 𝓝 (f x))
    {ε : ℝ} (hε : 0 < ε) : ∀ᶠ y in 𝓝 x, penalty q V x y f < ε := by
  refine pen_small q V (fun _ ↦ x) id (fun i δ hδ ↦ ?_) hε
  let r := radius q (V i) (f x)
  have hr : 0 < r := radius_pos q (hx i)
  obtain ⟨s, hs, hsr⟩ := exists_between (show (δ + r⁻¹)⁻¹ < r by
    simpa using one_div_lt_one_div_of_lt (inv_pos.mpr hr) (lt_add_of_pos_left r⁻¹ hδ))
  have hs' := lt_trans (inv_pos.mpr (add_pos hδ (inv_pos.mpr hr))) hs
  filter_upwards [hf.continuousAt.preimage_mem_nhds
    ((q.basis (f x)).mem_of_mem (sub_pos.mpr hsr))] with y hy
  have h : s < radius q (V i) (f y) := by
    rw [← sub_lt_sub_iff_left r]
    exact (radius_sub q _ _ _).trans_lt hy
  rw [sub_lt_iff_lt_add]
  exact ((inv_lt_inv₀ (hs'.trans h) hs').2 h).trans (by
    simpa using one_div_lt_one_div_of_lt
      (inv_pos.mpr (add_pos hδ (inv_pos.mpr hr))) hs)

private noncomputable def adjusted (hf : IsEmbedding f) (ho : ∀ x i, V i ∈ 𝓝 (f x)) :
    CompatibleQuasiMetric X where
  d x y := q.d (f x) (f y) + penalty q V x y f
  nonneg x y := add_nonneg (q.nonneg _ _) (pen_nonneg q V _ _)
  self x := by
    rw [q.self, zero_add]
    refine le_antisymm (Real.iSup_le (fun n ↦ min_le_of_left_le ?_) le_rfl)
      (pen_nonneg q V _ _)
    simp
  sep x y h k := by
    apply hf.injective
    exact q.sep _ _
      (((le_add_of_nonneg_right (pen_nonneg q V _ _)).trans h.le).antisymm (q.nonneg _ _))
      (((le_add_of_nonneg_right (pen_nonneg q V _ _)).trans k.le).antisymm (q.nonneg _ _))
  triangle x y z := by
    rw [add_add_add_comm]
    exact add_le_add (q.triangle _ _ _) (pen_triangle q V _ _ _)
  basis x := by
    constructor
    intro s
    constructor
    · intro hs
      rw [hf.nhds_eq_comap] at hs
      obtain ⟨ε, hε, he⟩ := ((q.basis (f x)).comap f).mem_iff.mp hs
      exact ⟨ε, hε, fun y hy ↦ he (show q.d (f x) (f y) < ε from
        lt_of_le_of_lt (le_add_of_nonneg_right (pen_nonneg q V x y)) hy)⟩
    · rintro ⟨ε, hε, h⟩
      refine mem_of_superset (inter_mem
        (hf.continuous.continuousAt.preimage_mem_nhds
          ((q.basis (f x)).mem_of_mem (half_pos hε)))
        (forward q V hf.continuous x (ho x) (half_pos hε))) ?_
      intro y hy
      apply h
      exact lt_of_lt_of_eq (add_lt_add
        (show q.d (f x) (f y) < ε / 2 from hy.1) hy.2) (add_halves _)

private theorem radius_limit {x : Y} {v : ℕ → Y}
    (hv : ∀ ε : ℝ, 0 < ε → ∀ᶠ i in atTop, q.d x (v i) < ε ∧ q.d (v i) x < ε)
    (U : Set Y) : Tendsto (fun i ↦ radius q U (v i)) atTop (𝓝 (radius q U x)) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [hv ε hε] with i hi
  rw [Real.dist_eq, abs_lt, neg_lt_sub_iff_lt_add]
  exact ⟨sub_lt_iff_lt_add.mp ((radius_sub q U x _).trans_lt hi.1),
    (radius_sub q U _ x).trans_lt hi.2⟩

private theorem adjusted_complete (hf : IsEmbedding f) (ho : ∀ x i, V i ∈ 𝓝 (f x))
    (hq : q.SmythComplete) {C : Set Y} (hc : IsClosed C)
    (he : range f = C ∩ ⋂ n, V n) : (adjusted q V hf ho).SmythComplete := by
  intro u hu
  have hu' : q.ForwardCauchy (f ∘ u) := by
    intro ε hε
    obtain ⟨N, hN⟩ := hu ε hε
    exact ⟨N, fun i hi j hj ↦
      lt_of_le_of_lt (le_add_of_nonneg_right (pen_nonneg q V (u i) (u j))) (hN i hi j hj)⟩
  obtain ⟨y, hy⟩ := hq _ hu'
  have ht : Tendsto (f ∘ u) atTop (𝓝 y) :=
    (q.basis _).tendsto_right_iff.mpr fun ε hε ↦ (hy ε hε).mono fun _ h ↦ h.1
  have hC : y ∈ C := hc.mem_of_tendsto ht (Eventually.of_forall fun i ↦
    (show f (u i) ∈ C ∩ ⋂ n, V n by rw [← he]; exact mem_range_self _).1)
  have hV (n : ℕ) : y ∈ V n := by
    obtain ⟨N, hN⟩ := hu (cap n) (cap_pos n)
    let B := cap n + (radius q (V n) (f (u N)))⁻¹
    have hp : 0 < B := add_pos (cap_pos n) (inv_pos.mpr (radius_pos q (ho _ _)))
    obtain ⟨i, hi, hge⟩ := ((hy _ (inv_pos.mpr hp)).and (eventually_ge_atTop N)).exists
    have hd : penalty q V (u N) (u i) f < cap n :=
      lt_of_le_of_lt (le_add_of_nonneg_left (q.nonneg _ _)) (hN _ le_rfl _ hge)
    have hb : (radius q (V n) (f (u i)))⁻¹ < B :=
      sub_lt_iff_lt_add.mp ((diff_le q V _ _ hd).trans_lt hd)
    by_contra hn
    have ht' := (inv_lt_inv₀ (radius_pos q (ho (u i) n)) (inv_pos.mpr hp)).mp
      (by rw [inv_inv]; exact hb)
    exact ht'.not_ge ((radius_le q hn).trans hi.2.le)
  obtain ⟨x, rfl⟩ : y ∈ range f := by rw [he]; exact ⟨hC, mem_iInter.mpr hV⟩
  refine ⟨x, fun ε hε ↦ ?_⟩
  have h₁ := (forward q V hf.continuous x (ho x) (half_pos hε))
  have ht' : Tendsto u atTop (𝓝 x) := hf.tendsto_nhds_iff.mpr ht
  have h₂ : ∀ᶠ i in atTop, penalty q V (u i) x f < ε / 2 := by
    refine pen_small q V u (fun _ ↦ x) (fun i δ hδ ↦ ?_) (half_pos hε)
    have hr := (radius_limit q hy (V i)).inv₀ (radius_pos q (ho x i)).ne'
    exact (tendsto_const_nhds.sub hr).eventually
      (gt_mem_nhds (by rwa [sub_self] : (radius q (V i) (f x))⁻¹ - _ < δ))
  filter_upwards [hy _ (half_pos hε), ht'.eventually h₁, h₂] with i hi h₁i h₂i
  exact ⟨lt_of_lt_of_eq (add_lt_add hi.1 h₁i) (add_halves _),
    lt_of_lt_of_eq (add_lt_add hi.2 h₂i) (add_halves _)⟩

end QuasiGDelta

variable [TopologicalSpace X]

/-- Intersections of closed sets and Gδ sets inherit complete quasi-metrizability. -/
theorem CompletelyQuasiMetrizableSpace.of_inter (h : CompletelyQuasiMetrizableSpace Y)
    {f : X → Y} (hf : IsEmbedding f) {C G : Set Y} (hc : IsClosed C) (hg : IsGδ G)
    (he : range f = C ∩ G) : CompletelyQuasiMetrizableSpace X := by
  obtain ⟨q, hq⟩ := h
  obtain ⟨V, hv, rfl⟩ := hg.eq_iInter_nat
  have ho (x : X) (n : ℕ) : V n ∈ 𝓝 (f x) := by
    have hx := mem_range_self (f := f) x
    rw [he] at hx
    exact (hv n).mem_nhds (mem_iInter.mp hx.2 n)
  exact ⟨_, QuasiGDelta.adjusted_complete q V hf ho hq hc he⟩

/-- Gδ subspaces inherit complete quasi-metrizability. -/
theorem CompletelyQuasiMetrizableSpace.gdelta (h : CompletelyQuasiMetrizableSpace X)
    {s : Set X} (hs : IsGδ s) : CompletelyQuasiMetrizableSpace s :=
  h.of_inter IsEmbedding.subtypeVal isClosed_univ hs (by rw [Subtype.range_val, univ_inter])

/-- A point of a quasi-metrizable space is the intersection of its closure
with a Gδ set. -/
theorem QuasiMetrizableSpace.singleton (h : QuasiMetrizableSpace X) (x : X) :
    ∃ G : Set X, IsGδ G ∧ ({x} : Set X) = closure {x} ∩ G := by
  obtain ⟨q⟩ := h
  let B (n : ℕ) := {y | q.d x y < 1 / (n + 1 : ℝ)}
  refine ⟨⋂ n, interior (B n), .iInter_of_isOpen (fun _ ↦ isOpen_interior),
    Subset.antisymm (singleton_subset_iff.mpr ⟨subset_closure rfl,
      mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr
        ((q.basis x).mem_of_mem (show 0 < 1 / (n + 1 : ℝ) by positivity))⟩) ?_⟩
  rintro y ⟨hy, hy'⟩
  refine q.sep y x (le_antisymm ?_ (q.nonneg _ _)) (le_antisymm ?_ (q.nonneg _ _))
  · by_contra! hp
    obtain ⟨z, hz, rfl⟩ := mem_closure_iff_nhds.mp hy _
      ((q.basis y).mem_of_mem hp)
    exact lt_irrefl (q.d y z) hz
  · by_contra! hp
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hp
    exact hn.asymm (interior_subset (mem_iInter.mp hy' n))

/-- Fibres over points of quasi-metrizable spaces inherit complete quasi-metrizability. -/
theorem CompletelyQuasiMetrizableSpace.fibre {Z : Type*} [TopologicalSpace Z]
    (h : CompletelyQuasiMetrizableSpace X) {f : X → Y} (hf : Continuous f)
    (k : QuasiMetrizableSpace Y) {e : Z → X} (he : IsEmbedding e)
    (y : Y) (he' : range e = f ⁻¹' {y}) : CompletelyQuasiMetrizableSpace Z := by
  obtain ⟨G, hg, heq⟩ := k.singleton y
  exact h.of_inter he (isClosed_closure.preimage hf) (hg.preimage hf)
    (by rw [he', heq, preimage_inter])

/-- Complete quasi-metrizability is reflected in nonempty products. -/
theorem CompletelyQuasiMetrizableSpace.prod_iff [Nonempty X] [Nonempty Y] :
    CompletelyQuasiMetrizableSpace (X × Y) ↔
      CompletelyQuasiMetrizableSpace X ∧ CompletelyQuasiMetrizableSpace Y := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.1.prod h.2⟩
  obtain ⟨hx, hy⟩ := QuasiMetrizableSpace.prod_iff.mp (show QuasiMetrizableSpace (X × Y)
    from ⟨h.choose⟩)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  constructor
  · refine h.fibre continuous_snd hy (isEmbedding_prodMkLeft y) y ?_
    ext ⟨a, b⟩
    simp [eq_comm]
  · refine h.fibre continuous_fst hx (isEmbedding_prodMkRight x) x ?_
    ext ⟨a, b⟩
    simp [eq_comm]

/-- A space embeds as the constant sequences in its countable power. -/
private theorem const_embedding : IsEmbedding (fun x : X ↦ fun _ : ℕ ↦ x) :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_apply 0) (continuous_pi fun _ ↦
    continuous_id)

/-- Countable powers preserve and reflect quasi-metrizability. -/
theorem QuasiMetrizableSpace.power_iff :
    QuasiMetrizableSpace (ℕ → X) ↔ QuasiMetrizableSpace X :=
  ⟨fun h ↦ h.of_embedding const_embedding, fun h ↦ h.power⟩

/-- Fix all entries except the first to realize a space as a fibre in its power. -/
theorem CompletelyQuasiMetrizableSpace.power_iff :
    CompletelyQuasiMetrizableSpace (ℕ → X) ↔ CompletelyQuasiMetrizableSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.power⟩
  cases isEmpty_or_nonempty X with
  | inl hi =>
    exact h.of_closedEmbedding ⟨const_embedding, by rw [range_eq_empty]; exact isClosed_empty⟩
  | inr hn =>
    obtain ⟨x⟩ := hn
    let e (y : X) : ℕ → X
      | 0 => y
      | _ + 1 => x
    have he : IsEmbedding e := IsEmbedding.of_leftInverse (fun _ ↦ rfl)
      (continuous_apply 0) (continuous_pi fun i ↦ by
        cases i
        · exact continuous_id
        · exact continuous_const)
    let t (u : ℕ → X) (n : ℕ) := u (n + 1)
    have ht : Continuous t := continuous_pi fun n ↦ continuous_apply (n + 1)
    refine h.fibre ht ⟨h.choose⟩ he (fun _ ↦ x) ?_
    ext u
    constructor
    · rintro ⟨y, rfl⟩
      exact rfl
    · intro hu
      refine ⟨u 0, ?_⟩
      funext i
      cases i with
      | zero => rfl
      | succ n => exact (congrFun (show t u = fun _ ↦ x from hu) n).symm

/-- Countable powers preserve and reflect quasi-Polishness. -/
theorem QuasiPolishSpace.power_iff : QuasiPolishSpace (ℕ → X) ↔ QuasiPolishSpace X :=
  ⟨fun h ↦ by
    have := h.1
    exact ⟨const_embedding.secondCountableTopology,
      CompletelyQuasiMetrizableSpace.power_iff.mp h.2⟩, fun h ↦ h.power⟩

/-- Quasi-Polishness is invariant under homeomorphisms. -/
theorem QuasiPolishSpace.invariant (e : X ≃ₜ Y) : QuasiPolishSpace X ↔ QuasiPolishSpace Y := by
  constructor
  · rintro ⟨h, k⟩
    exact ⟨e.symm.isEmbedding.secondCountableTopology,
      (CompletelyQuasiMetrizableSpace.invariant e).mp k⟩
  · rintro ⟨h, k⟩
    exact ⟨e.isEmbedding.secondCountableTopology,
      (CompletelyQuasiMetrizableSpace.invariant e).mpr k⟩

/-- Quasi-Polish spaces are closed under binary products. -/
theorem QuasiPolishSpace.prod (h : QuasiPolishSpace X) (k : QuasiPolishSpace Y) :
    QuasiPolishSpace (X × Y) := by
  have := h.1
  have := k.1
  exact ⟨inferInstance, h.2.prod k.2⟩

/-- A product of two nonempty spaces is quasi-Polish exactly when both factors are. -/
theorem QuasiPolishSpace.prod_iff [Nonempty X] [Nonempty Y] :
    QuasiPolishSpace (X × Y) ↔ QuasiPolishSpace X ∧ QuasiPolishSpace Y := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.1.prod h.2⟩
  have := h.1
  obtain ⟨hx, hy⟩ := CompletelyQuasiMetrizableSpace.prod_iff.mp h.2
  exact ⟨⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).secondCountableTopology, hx⟩,
    ⟨(isEmbedding_prodMkRight (Classical.arbitrary X)).secondCountableTopology, hy⟩⟩

/-- Closed subspaces of quasi-Polish spaces are quasi-Polish. -/
theorem QuasiPolishSpace.of_closedEmbedding (h : QuasiPolishSpace Y)
    {f : X → Y} (hf : IsClosedEmbedding f) : QuasiPolishSpace X := by
  have := h.1
  exact ⟨hf.toIsEmbedding.secondCountableTopology, h.2.of_closedEmbedding hf⟩

/-- Disjoint sums preserve and reflect quasi-Polishness. -/
theorem QuasiPolishSpace.sum_iff :
    QuasiPolishSpace (X ⊕ Y) ↔ QuasiPolishSpace X ∧ QuasiPolishSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding .inl, h.of_closedEmbedding .inr⟩, ?_⟩
  rintro ⟨⟨hx, hx'⟩, ⟨hy, hy'⟩⟩
  exact ⟨inferInstance, CompletelyQuasiMetrizableSpace.sum_iff.mpr ⟨hx', hy'⟩⟩

/-- Gδ subspaces of quasi-Polish spaces are quasi-Polish. -/
theorem QuasiPolishSpace.gdelta (h : QuasiPolishSpace X)
    {s : Set X} (hs : IsGδ s) : QuasiPolishSpace s := by
  have := h.1
  exact ⟨inferInstance, h.2.gdelta hs⟩

end TopologyByExample
