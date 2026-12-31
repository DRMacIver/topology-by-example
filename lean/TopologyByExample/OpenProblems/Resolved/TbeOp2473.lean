/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import all TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Condition R₂ outside a countable set

We use the splitting idea of Levin and Tymchatyn, *On the dimension of almost n-dimensional
spaces*, Theorem 2.3. We bound the covering dimension of the split space by open exhaustions
and descend to the original space by choosing countably many disjoint zero-dimensional
levels avoiding the exceptional fibers.

The separation sequence argument adapts the proof in `ProductZeroDimDimension`, written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2473

open PolishSpaces HoustonAndNadlerContinua

variable {Z : Type} [MetricSpace Z] [SecondCountableTopology Z]

private def Avoid (A B : ℕ → Set Z) (i : ℕ) (D : Set Z) : Set (SepSeq A B) :=
  {g | ∃ δ : ℝ, 0 < δ ∧ ∀ z ∈ D, δ ≤ |g.val i z - 1 / 2|}

omit [SecondCountableTopology Z] in
private theorem open_avoid (A B : ℕ → Set Z) (i : ℕ) (D : Set Z) :
    IsOpen (Avoid A B i D) := by
  rw [isOpen_iff_mem_nhds]
  rintro g ⟨δ, hd, hg⟩
  have hc : Continuous (fun h : SepSeq A B ↦ h.val i) :=
    (continuous_apply _).comp continuous_subtypeVal
  filter_upwards [hc.continuousAt (Metric.ball_mem_nhds (g.val i) (half_pos hd))]
    with h hh
  refine ⟨δ / 2, half_pos hd, fun z hz ↦ ?_⟩
  have hl := (BoundedContinuousFunction.dist_coe_le_dist (f := h.val i) (g := g.val i) z).trans_lt
    (Metric.mem_ball.mp hh)
  rw [Real.dist_eq] at hl
  have := hg z hz
  rw [le_abs] at this ⊢
  rw [abs_lt] at hl
  grind

private theorem dense_avoid (A B : ℕ → Set Z) (i : ℕ) {D : Set Z}
    (hd : IsClosed D) [ZeroDimensionalSpace D] : Dense (Avoid A B i D) := by
  classical
  rw [dense_iff_inter_open]
  rintro W ho ⟨g, hg⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, ε, he, he', hs⟩ := exists_uniform_ball_in_pi_open hv hg
  let f := g.val i
  let p : ClosedPair Z :=
    ⟨{z | f z ≤ 1 / 2 - ε / 4}, {z | 1 / 2 + ε / 4 ≤ f z},
      isClosed_le f.continuous continuous_const, isClosed_le continuous_const f.continuous,
      disjoint_left.mpr fun z (l : f z ≤ 1 / 2 - ε / 4) (r : 1 / 2 + ε / 4 ≤ f z) ↦ by linarith⟩
  obtain ⟨q, hl, hr, hc⟩ := extend_closedPair_zd p hd
  obtain ⟨u, hu, hu', hb⟩ := exists_continuous_zero_one_of_isClosed
    q.closed_left q.closed_right q.disjoint
  have low (z : Z) (hz : f z ≤ 1 / 2 - ε / 4) : u z = 0 := hu (interior_subset (hl hz))
  have high (z : Z) (hz : 1 / 2 + ε / 4 ≤ f z) : u z = 1 := hu' (interior_subset (hr hz))
  let v : C(Z, ℝ) := ⟨fun z ↦ min (f z + ε / 2) (max (f z - ε / 2) (u z)),
    (f.continuous.add continuous_const).min ((f.continuous.sub continuous_const).max u.continuous)⟩
  have hmem (z : Z) : v z ∈ Icc (0 : ℝ) 1 := by
    have hf : 0 ≤ f z ∧ f z ≤ 1 := (g.property i).1 z
    change 0 ≤ min _ _ ∧ min _ _ ≤ _
    exact ⟨le_min (by linarith) (le_max_of_le_right (hb z).1),
      min_le_of_right_le (max_le (by linarith) (hb z).2)⟩
  let w : Z →ᵇ ℝ := .mkOfBound v 1 fun x y ↦ by
    rw [Real.dist_eq, abs_le]
    constructor <;> linarith [(hmem x).1, (hmem x).2, (hmem y).1, (hmem y).2]
  have hw : (∀ z, 0 ≤ w z ∧ w z ≤ 1) ∧ (∀ z ∈ A i, w z = 0) ∧ ∀ z ∈ B i, w z = 1 := by
    refine ⟨hmem, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · have h : f z = 0 := (g.property i).2.1 z hz
      change min (f z + ε / 2) (max (f z - ε / 2) (u z)) = 0
      rw [low z (by linarith), max_eq_right (by linarith), min_eq_right (by linarith)]
    · have h : f z = 1 := (g.property i).2.2 z hz
      change min (f z + ε / 2) (max (f z - ε / 2) (u z)) = 1
      rw [high z (by linarith), max_eq_right (by linarith), min_eq_right (by linarith)]
  let t : SepSeq A B := ⟨update g.val i w, fun j ↦ by
    by_cases h : j = i
    · subst j
      rw [update_self]
      exact hw
    · rw [update_of_ne h]
      exact g.property j⟩
  refine ⟨t, hs (fun j _ ↦ ?_), ε / 4, by positivity, fun z hz ↦ ?_⟩
  · change update g.val i w j ∈ Metric.ball (g.val j) ε
    by_cases h : j = i
    · subst j
      rw [update_self]
      refine Metric.mem_ball.mpr (lt_of_le_of_lt ?_ (half_lt_self he))
      apply (BoundedContinuousFunction.dist_le (half_pos he).le).mpr
      intro z
      rw [Real.dist_eq, abs_le]
      change _ ≤ min (f z + ε / 2) (max (f z - ε / 2) (u z)) - f z ∧
        min (f z + ε / 2) (max (f z - ε / 2) (u z)) - f z ≤ _
      grind
    rw [update_of_ne h]
    exact Metric.mem_ball_self he
  · change ε / 4 ≤ |update g.val i w i z - 1 / 2|
    rw [update_self]
    change ε / 4 ≤ |min (f z + ε / 2) (max (f z - ε / 2) (u z)) - 1 / 2|
    rcases hc hz with l | r
    · have h : u z = 0 := hu (interior_subset l)
      have h' : f z < 1 / 2 + ε / 4 := lt_of_not_ge fun h' ↦ by linarith [high z h']
      rw [le_abs]
      grind
    · have h : u z = 1 := hu' (interior_subset r)
      have h' : 1 / 2 - ε / 4 < f z := lt_of_not_ge fun h' ↦ by linarith [low z h']
      rw [le_abs]
      grind

/-- Choose a disjoint sequence of separating levels avoiding every prescribed piece. -/
private theorem choose_levels {ι : Type} [Countable ι] (D : ι → Set Z)
    (hc : ∀ i, IsClosed (D i)) (hz : ∀ i, ZeroDimensionalSpace (D i))
    (hd : DimAtMostOneSpace Z) :
    ∃ L : ℕ → Set Z, (∀ n, IsClosed (L n)) ∧ (∀ n, ZeroDimensionalSpace (L n)) ∧
      (∀ n i, Disjoint (L n) (D i)) ∧ ZeroDimensionalSpace ↥(⋃ n, L n)ᶜ := by
  classical
  obtain ⟨A, B, hab, hb⟩ := exists_countable_basis_closed_pairs (X := Z)
  have : IsCompletelyMetrizableSpace (SepSeq A B) :=
    (isClosed_sepSeq A B).isCompletelyMetrizableSpace
  have : Nonempty (SepSeq A B) := (nonempty_sepSeq A B hab).to_subtype
  let I := {s : Finset ℕ // s.card = 2}
  let P : I ⊕ (ℕ × ι) → Set (SepSeq A B) :=
    Sum.elim (fun s ↦ AvoidCenter A B s.val) (fun p ↦ Avoid A B p.1 (D p.2))
  have hp : Dense (⋂ i, P i) := by
    apply dense_iInter_of_isOpen
    · rintro (s|p)
      · exact isOpen_avoidCenter A B s.val
      · exact open_avoid A B p.1 _
    · rintro (s|p)
      · exact dense_avoidCenter hd.out A B s.val s.property
      · have := hz p.2
        exact dense_avoid A B p.1 (hc p.2)
  obtain ⟨g, hg⟩ := hp.nonempty
  let L (n : ℕ) := {z | g.val n z = 1 / 2}
  have hpair : Pairwise (Disjoint on L) := by
    intro i j h
    obtain ⟨δ, hδ, hsep⟩ := show ∃ δ : ℝ, 0 < δ ∧
        ∀ z : Z, ∃ m ∈ ({i, j} : Finset ℕ), δ ≤ |g.val m z - 1 / 2| from
      mem_iInter.mp hg (.inl ⟨{i, j}, Finset.card_pair h⟩)
    apply disjoint_left.mpr
    intro z (hi : g.val i z = 1 / 2) (hj : g.val j z = 1 / 2)
    obtain ⟨m, hm, hm'⟩ := hsep z
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with rfl | rfl <;> simp [hi, hj, hδ.not_ge] at hm'
  have key (S : Set Z) (h : ∀ i, (S ∩ A i).Nonempty → Disjoint S (L i)) :
      ZeroDimensionalSpace S := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun z U hu ho ↦ ?_
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨i, hi, hi'⟩ := hb z.val V hv hu
    have hn := disjoint_left.mp (h i ⟨z.val, z.property, hi⟩)
    let f (y : S) := g.val i y.val
    have hf : Continuous f := (g.val i).continuous.comp continuous_subtypeVal
    refine ⟨{y | f y < 1 / 2}, ⟨?_, isOpen_lt hf continuous_const⟩, ?_, ?_⟩
    · rw [show {y | f y < 1 / 2} = {y | f y ≤ 1 / 2} from Set.ext fun y ↦
        lt_iff_le_and_ne.trans (and_iff_left (hn y.property))]
      exact isClosed_le hf continuous_const
    · change g.val i z.val < 1 / 2
      rw [(g.property i).2.1 _ hi]
      norm_num
    · intro y (hy : g.val i y.val < 1 / 2)
      apply hi'
      intro hy'
      rw [(g.property i).2.2 _ hy'] at hy
      norm_num at hy
  refine ⟨L, fun n ↦ isClosed_singleton.preimage (g.val n).continuous, fun n ↦ key _ ?_,
    fun n i ↦ disjoint_left.mpr ?_, key _ ?_⟩
  · rintro i ⟨z, (hz : g.val n z = 1 / 2), ha⟩
    apply hpair
    rintro rfl
    rw [(g.property n).2.1 _ ha] at hz
    norm_num at hz
  · intro z (hz : g.val n z = 1 / 2) hd'
    obtain ⟨δ, hδ, hf⟩ := show ∃ δ : ℝ, 0 < δ ∧
        ∀ z ∈ D i, δ ≤ |g.val n z - 1 / 2| from mem_iInter.mp hg (.inr (n, i))
    simpa [hz, hδ.not_ge] using hf z hd'
  · exact fun i _ ↦ disjoint_left.mpr fun z hz hzi ↦ hz (mem_iUnion.mpr ⟨i, hzi⟩)

/-- A countable family of closed zero-dimensional sets has zero-dimensional union. -/
private theorem zd_union {ι : Type} [Countable ι] (D : ι → Set Z)
    (hc : ∀ i, IsClosed (D i)) (hz : ∀ i, ZeroDimensionalSpace (D i))
    {S : Set Z} (hs : ∀ z ∈ S, ∃ i, z ∈ D i) : ZeroDimensionalSpace S := by
  rcases isEmpty_or_nonempty ι with h | h
  · have : IsEmpty S := ⟨fun z ↦ (hs z z.property).elim fun i _ ↦ h.elim i⟩
    infer_instance
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  let F (n : ℕ) := (Subtype.val ⁻¹' D (e n) : Set S)
  refine zeroDimensionalSpace_of_countable_isClosed_union F
    (fun n ↦ (hc _).preimage continuous_subtypeVal) (eq_univ_of_forall fun z ↦ ?_) fun n ↦ ?_
  · obtain ⟨i, hi⟩ := hs z z.property
    obtain ⟨n, rfl⟩ := he i
    exact mem_iUnion.mpr ⟨n, hi⟩
  have := hz (e n)
  let f (z : F n) : D (e n) := ⟨z.val.val, z.property⟩
  exact zeroDimensionalSpace_of_isInducing (f := f)
    ((IsInducing.subtypeVal (t := D (e n))).of_comp_iff.mp
      (show IsInducing ((Subtype.val : S → Z) ∘ (Subtype.val : F n → S)) from
        IsInducing.subtypeVal.comp IsInducing.subtypeVal))

omit [SecondCountableTopology Z] in
/-- Shrink an increasing open cover to layers overlapping only at successive indices. -/
private theorem bands (E : ℕ → Set Z) (ho : ∀ n, IsOpen (E n)) (hm : Monotone E)
    (hc : ∀ z, ∃ n, z ∈ E n) :
    ∃ H : ℕ → Set Z, (∀ n, IsOpen (H n)) ∧ (∀ n, H n ⊆ E n) ∧
      (∀ z, ∃ n, z ∈ H n) ∧ ∀ z, ∃ n, ∀ k, z ∈ H k → k = n ∨ k = n + 1 := by
  classical
  choose O hop he using fun n ↦ (ho n).isClosed_compl.isGδ.eq_iInter_nat
  let K (n : ℕ) := ⋃ i ∈ Iic n, ⋃ j ∈ Iic n, (O i j)ᶜ
  have hk (n : ℕ) : IsClosed (K n) :=
    (finite_Iic n).isClosed_biUnion fun i _ ↦
      (finite_Iic n).isClosed_biUnion fun j _ ↦ (hop i j).isClosed_compl
  have hke (n : ℕ) : K n ⊆ E n := by
    refine iUnion₂_subset fun i hi ↦ iUnion₂_subset fun j _ ↦ Subset.trans ?_ (hm hi)
    intro z hz
    by_contra h
    exact hz (mem_iInter.mp (he i ▸ (show z ∈ (E i)ᶜ from h)) j)
  have hkc (z : Z) : ∃ n, z ∈ K n := by
    obtain ⟨i, hi⟩ := hc z
    have hn : z ∉ ⋂ j, O i j := by rw [← he]; exact not_not.mpr hi
    obtain ⟨j, hj⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact ⟨max i j, mem_iUnion₂.mpr ⟨i, le_max_left i j,
      mem_iUnion₂.mpr ⟨j, le_max_right i j, hj⟩⟩⟩
  let T (n : ℕ) := {U : Set Z // IsOpen U ∧ closure U ⊆ E n ∧ K n ⊆ U}
  have step (n : ℕ) (U : T n) : ∃ V : T (n + 1), closure U.val ⊆ V.val := by
    obtain ⟨V, hv, hs, ht⟩ := normal_exists_closure_subset (isClosed_closure.union (hk (n + 1)))
      (ho (n + 1)) (union_subset (U.property.2.1.trans (hm (Nat.le_succ _))) (hke _))
    exact ⟨⟨V, hv, ht, subset_union_right.trans hs⟩, subset_union_left.trans hs⟩
  obtain ⟨U, hu, hs, ht⟩ := normal_exists_closure_subset (hk 0) (ho 0) (hke 0)
  let V : ∀ n, T n := Nat.rec ⟨U, hu, ht, hs⟩ fun n v ↦ (step n v).choose
  have hv (n : ℕ) : closure (V n).val ⊆ (V (n + 1)).val := (step n (V n)).choose_spec
  let H (n : ℕ) := (V n).val \ ⋃ i ∈ Iio (n - 1), closure (V i).val
  have hmin (z : Z) : ∃ n, z ∈ H n ∧ ∀ k, z ∈ H k → k = n ∨ k = n + 1 := by
    have h : ∃ n, z ∈ (V n).val := by
      obtain ⟨n, hn⟩ := hkc z
      exact ⟨n, (V n).property.2.2 hn⟩
    let n := Nat.find h
    have hn : z ∈ (V n).val := Nat.find_spec h
    have hle : ∀ i, z ∈ (V i).val → n ≤ i := fun _ hi ↦ Nat.find_min' h hi
    refine ⟨n, ⟨hn, fun hz ↦ ?_⟩, fun k hk ↦ ?_⟩
    · obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hz
      have : i < n - 1 := hi
      have := hle (i + 1) (hv i hi')
      omega
    · have hl := hle k hk.1
      have hb : ¬n < k - 1 := fun h ↦ hk.2 (mem_iUnion₂.mpr ⟨n, h, subset_closure hn⟩)
      omega
  exact ⟨H, fun n ↦ (V n).property.1.sdiff
    ((finite_Iio _).isClosed_biUnion fun _ _ ↦ isClosed_closure),
    fun n ↦ sdiff_subset.trans (subset_closure.trans (V n).property.2.1),
    fun z ↦ (hmin z).imp fun _ h ↦ h.1, fun z ↦ (hmin z).imp fun _ h ↦ h.2⟩

omit [SecondCountableTopology Z] in
private theorem glue {m : ℕ} (U : Fin m → Set Z) (E : ℕ → Set Z)
    (ho : ∀ n, IsOpen (E n)) (hm : Monotone E) (hc : ∀ z, ∃ n, z ∈ E n)
    (href : ∀ n, ∃ V : Fin m → Set Z, (∀ i, IsOpen (V i)) ∧ Pairwise (Disjoint on V) ∧
      (∀ i, V i ⊆ U i) ∧ E n ⊆ ⋃ i, V i) :
    ∃ V : Fin m → Set Z, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (⋃ i, V i) = univ ∧ ∀ z, {i | z ∈ V i}.ncard ≤ 1 + 1 := by
  obtain ⟨H, hh, he, hcov, htwo⟩ := bands E ho hm hc
  choose V hvo hvd hvu hvc using href
  refine ⟨fun i ↦ ⋃ n, H n ∩ V n i, fun i ↦ isOpen_iUnion fun n ↦ (hh n).inter (hvo n i),
    fun i ↦ iUnion_subset fun n ↦ inter_subset_right.trans (hvu n i),
    eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hcov z
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvc n (he n hn))
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨n, hn, hi⟩⟩
  · obtain ⟨n, hn⟩ := htwo z
    let S (k : ℕ) := {i | z ∈ V k i}
    have hs (k : ℕ) : (S k).ncard ≤ 1 :=
      (ncard_le_one_iff (hs := toFinite _)).mpr fun {i j} hi hj ↦
        by_contra fun h ↦ disjoint_left.mp (hvd k h) hi hj
    refine (ncard_le_ncard (t := S n ∪ S (n + 1)) ?_).trans
      ((ncard_union_le _ _).trans (Nat.add_le_add (hs _) (hs _)))
    intro i hi
    obtain ⟨k, hk, hki⟩ := mem_iUnion.mp hi
    rcases hn k hk with rfl | rfl
    · exact Or.inl hki
    · exact Or.inr hki

omit [SecondCountableTopology Z] in
/-- In each finite cell, group the active basic sets with the pieces meeting them. -/
private theorem stage {m r : ℕ} (U K : Fin m → Set Z) (G : Fin r → Set Z) (W : ℕ → Set Z)
    (hku : ∀ i, K i ⊆ U i) (hgo : ∀ j, IsOpen (G j)) (hgd : Pairwise (Disjoint on G))
    (hgu : ∀ j, ∃ i, G j ⊆ U i) (htouch : ∀ j i, (G j ∩ K i).Nonempty → G j ⊆ U i)
    (hwo : ∀ i, IsOpen (W i)) (a : ℕ → Fin m) (Q : ℕ → ℕ → Set Z)
    (hQ : ∀ i j, IsClopen (Q i j))
    (hsep : ∀ i j, W j ⊆ K (a i) ∨ (W i ⊆ Q i j ∧ Disjoint (W j) (Q i j)))
    (n : ℕ) : ∃ V : Fin m → Set Z, (∀ i, IsOpen (V i)) ∧ Pairwise (Disjoint on V) ∧
      (∀ i, V i ⊆ U i) ∧ (⋃ j, G j) ∪ (⋃ i < n, W i) ⊆ ⋃ i, V i := by
  classical
  let S := ⋃ i < n, W i
  have so : IsOpen S := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hwo i
  let code (z : Z) (p : Fin n × Fin n) := z ∈ Q p.1 p.2
  let cell (d : Fin n × Fin n → Prop) := {z | code z = d}
  have co (d) : IsOpen (cell d) := by
    rw [show cell d = ⋂ p : Fin n × Fin n, {z | code z p = d p} by
          ext z; simp [cell, funext_iff]]
    apply isOpen_iInter_of_finite
    intro p
    by_cases h : d p
    · simpa [code, h] using (hQ p.1 p.2).isOpen
    · simpa [code, h, compl_def] using (hQ p.1 p.2).isClosed.isOpen_compl
  have label (d) : ∃ i, cell d ∩ S ⊆ K i := by
    rcases (cell d ∩ S).eq_empty_or_nonempty with h | ⟨x, hx, hxs⟩
    · exact ⟨a 0, by rw [h]; exact empty_subset _⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxs
    refine ⟨a i, fun y hy ↦ ?_⟩
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hy.2
    rcases hsep i j with hab | ⟨hu, hd⟩
    · exact hab hyj
    have he : code x = code y := (show code x = d from hx).trans
      (show code y = d from hy.1).symm
    have eq : (x ∈ Q i j) = (y ∈ Q i j) := congrFun he (⟨i, hi⟩, ⟨j, hj⟩)
    exact (disjoint_left.mp hd hyj (eq.mp (hu hxi))).elim
  choose b hb using label
  choose c hc using hgu
  let e d j := if (cell d ∩ S ∩ G j).Nonempty then b d else c j
  let V i := {z | (z ∈ S ∧ b (code z) = i) ∨ ∃ j, z ∈ G j ∧ e (code z) j = i}
  have agree {z} (hs : z ∈ S) (j) (hg : z ∈ G j) : e (code z) j = b (code z) :=
    ite_eq_left (show (cell (code z) ∩ S ∩ G j).Nonempty from ⟨z, ⟨rfl, hs⟩, hg⟩)
  refine ⟨V, fun i ↦ isOpen_iff_mem_nhds.mpr ?_, fun i j hij ↦ disjoint_left.mpr ?_,
    fun i z hz ↦ ?_, fun z hz ↦ ?_⟩
  · rintro z (⟨hs, he⟩ | ⟨j, hj, he⟩)
    · exact mem_of_superset (((co (code z)).inter so).mem_nhds ⟨rfl, hs⟩)
        fun y hy ↦ Or.inl ⟨hy.2, (congrArg b hy.1).trans he⟩
    · exact mem_of_superset (((co (code z)).inter (hgo j)).mem_nhds ⟨rfl, hj⟩)
        fun y hy ↦ Or.inr ⟨j, hy.2, (congrArg (fun d ↦ e d j) hy.1).trans he⟩
  · rintro z (⟨hs, rfl⟩ | ⟨k, hk, rfl⟩) (⟨ht, rfl⟩ | ⟨l, hl, rfl⟩)
    · exact hij rfl
    · exact hij (agree hs l hl).symm
    · exact hij (agree ht k hk)
    · by_cases h : k = l
      · exact hij (h ▸ rfl)
      exact disjoint_left.mp (hgd h) hk hl
  · rcases hz with ⟨hs, rfl⟩ | ⟨j, hj, rfl⟩
    · exact hku _ (hb (code z) ⟨rfl, hs⟩)
    unfold e
    split_ifs with h
    · obtain ⟨x, hx, hx'⟩ := h
      exact htouch j _ ⟨x, hx', hb _ hx⟩ hj
    · exact hc j hj
  · rcases hz with h | h
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨_, Or.inr ⟨j, hj, rfl⟩⟩
    · exact mem_iUnion.mpr ⟨_, Or.inl ⟨h, rfl⟩⟩

omit [SecondCountableTopology Z] in
private theorem small_cover {m : ℕ} (U : Fin m → Set Z) (ho : ∀ i, IsOpen (U i))
    (hc : (⋃ i, U i) = univ) :
    ∃ (K : Fin m → Set Z) (r : ℕ) (T : Fin r → Set Z) (a : Fin r → Fin m),
      (∀ i, K i ⊆ U i) ∧ (∀ j, IsOpen (T j)) ∧ (⋃ j, T j) = univ ∧
      (∀ j, T j ⊆ U (a j)) ∧
      (∀ j i, (T j ∩ K i).Nonempty → T j ⊆ U i) ∧
      ∀ j k, (T j ∩ T k).Nonempty → T k ⊆ K (a j) := by
  classical
  obtain ⟨K, ko, ku, kc⟩ := normal_finite_shrinking U ho hc
  obtain ⟨L, lo, lk, lc⟩ := normal_finite_shrinking K ko kc
  let I := Fin m × Set (Fin m) × Set (Fin m)
  let e := (Fintype.equivFin I).symm
  let T (j : I) := L j.1 ∩
    (⋂ i, if i ∈ j.2.1 then U i else (closure (K i))ᶜ) ∩
    (⋂ i, if i ∈ j.2.2 then K i else (closure (L i))ᶜ)
  refine ⟨K, _, T ∘ e, fun j ↦ (e j).1, fun i ↦ subset_closure.trans (ku i), fun j ↦ ?_,
    eq_univ_of_forall fun z ↦ ?_, fun j z hz ↦ ku _ (subset_closure (lk _ (subset_closure hz.1.1))),
    fun j i h ↦ ?_, fun j k h ↦ ?_⟩
  · refine ((lo _).inter (isOpen_iInter_of_finite fun i ↦ ?_)).inter
      (isOpen_iInter_of_finite fun i ↦ ?_)
    · split_ifs
      · exact ho i
      · exact isClosed_closure.isOpen_compl
    · split_ifs
      · exact ko i
      · exact isClosed_closure.isOpen_compl
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (lc ▸ mem_univ z)
    obtain ⟨j, hj⟩ := e.surjective (i, {k | z ∈ closure (K k)}, {k | z ∈ closure (L k)})
    refine mem_iUnion.mpr ⟨j, ?_⟩
    rw [comp_apply, hj]
    refine ⟨⟨hi, mem_iInter.mpr fun k ↦ ?_⟩, mem_iInter.mpr fun k ↦ ?_⟩
    · split_ifs with h
      · exact ku k h
      · exact h
    · split_ifs with h
      · exact lk k h
      · exact h
  · obtain ⟨z, hz, hz'⟩ := h
    intro y hy
    have h1 := mem_iInter.mp hz.1.2 i
    have h2 := mem_iInter.mp hy.1.2 i
    split_ifs at h1 h2
    · exact h2
    · exact (h1 (subset_closure hz')).elim
  · obtain ⟨z, hz, hz'⟩ := h
    intro y hy
    have h1 := mem_iInter.mp hz'.2 (e j).1
    have h2 := mem_iInter.mp hy.2 (e j).1
    split_ifs at h1 h2
    · exact h2
    · exact (h1 (subset_closure hz.1.1)).elim

/-- Lifted closed basic neighborhoods can be separated by clopens. -/
private theorem split_dim {Y : Type} [TopologicalSpace Y] [Nonempty Y]
    {f : Y → Z} (hf : IsEmbedding f) (hd : DenseRange f)
    (he : ZeroDimensionalSpace ↥(range f)ᶜ)
    (B : ℕ → Set Y)
    (hb : ∀ y V, IsOpen V → y ∈ V → ∃ i, y ∈ interior (B i) ∧ B i ⊆ V)
    (hsep : ∀ i j, Disjoint (B i) (B j) →
      ∃ Q : Set Z, IsClopen Q ∧ MapsTo f (B i) Q ∧ MapsTo f (B j) Qᶜ) :
    DimAtMostOneSpace Z := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨K, r, T, a, ku, hot, hct, tu, tk, tt⟩ := small_cover U ho hc
  obtain ⟨G, go, gd, gt, gc⟩ := metric_open_disjoint_cover_of_zd_subset (S := (range f)ᶜ) T hot
    (by rw [hct]; exact subset_univ _)
  have step (y : Y) : ∃ (i : ℕ) (j : Fin r) (W : Set Z), IsOpen W ∧ f y ∈ W ∧
      W ⊆ T j ∧ f ⁻¹' W ⊆ B i ∧ MapsTo f (B i) (T j) := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hct ▸ mem_univ (f y))
    obtain ⟨i, hi, hs⟩ := hb y _ ((hot j).preimage hf.continuous) hj
    obtain ⟨W, hw, hw'⟩ := hf.isInducing.isOpen_iff.mp (isOpen_interior (s := B i))
    refine ⟨i, j, W ∩ T j, hw.inter (hot j), ⟨?_, hj⟩, inter_subset_right, ?_, hs⟩
    · exact show y ∈ f ⁻¹' W from hw'.symm ▸ hi
    · exact (preimage_mono inter_subset_left).trans ((subset_of_eq hw').trans interior_subset)
  choose b t W hw hy wt wb bt using step
  obtain ⟨S, hsc, heq⟩ := isOpen_iUnion_countable W hw
  obtain ⟨e, henum⟩ := (hsc.insert (Classical.arbitrary Y)).exists_eq_range
    (insert_nonempty _ _)
  let E (n : ℕ) := (⋃ j, G j) ∪ ⋃ i < n, W (e i)
  have hcover (z : Z) : ∃ n, z ∈ E n := by
    by_cases h : z ∈ range f
    · obtain ⟨y, rfl⟩ := h
      obtain ⟨y', hy', hyy⟩ := mem_iUnion₂.mp
        (show f y ∈ ⋃ i ∈ S, W i by rw [heq]; exact mem_iUnion.mpr ⟨y, hy y⟩)
      obtain ⟨i, rfl⟩ := show y' ∈ range e from henum ▸ mem_insert_of_mem _ hy'
      exact ⟨i + 1, Or.inr (mem_iUnion₂.mpr ⟨i, Nat.lt_succ_self i, hyy⟩)⟩
    · exact ⟨0, Or.inl (gc h)⟩
  have sep (x y : Y) : ∃ Q : Set Z, IsClopen Q ∧
      (W y ⊆ K (a (t x)) ∨ W x ⊆ Q ∧ Disjoint (W y) Q) := by
    by_cases h : Disjoint (B (b x)) (B (b y))
    · obtain ⟨Q, hq, hx, hy⟩ := hsep _ _ h
      refine ⟨Q, hq, Or.inr ⟨fun z hz ↦ ?_, disjoint_left.mpr fun z hz hz' ↦ ?_⟩⟩
      · by_contra hn
        obtain ⟨w, h1, h2⟩ := hd.exists_mem_open ((hw x).inter hq.compl.isOpen) ⟨z, hz, hn⟩
        exact h2 (hx (wb x h1))
      · obtain ⟨w, h1, h2⟩ := hd.exists_mem_open ((hw y).inter hq.isOpen) ⟨z, hz, hz'⟩
        exact hy (wb y h1) h2
    obtain ⟨z, hx, hy⟩ := not_disjoint_iff.mp h
    exact ⟨∅, isClopen_empty, Or.inl ((wt y).trans (tt _ _ ⟨f z, bt x hx, bt y hy⟩))⟩
  choose Q hQ hsep' using sep
  exact glue U E (fun n ↦ (isOpen_iUnion go).union
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hw _))
    (fun _ _ h ↦ union_subset_union_right _ (iUnion₂_mono' fun i hi ↦
      ⟨i, lt_of_lt_of_le hi h, subset_rfl⟩)) hcover
    (stage U K G (W ∘ e) ku go gd (fun j ↦ ⟨_, (gt j).trans (tu j)⟩)
      (fun j i h ↦ (gt j).trans (tk j i (h.mono (inter_subset_inter_left _ (gt j)))))
      (fun i ↦ hw _) (fun i ↦ a (t (e i))) (fun i j ↦ Q (e i) (e j))
      (fun i j ↦ hQ _ _) (fun i j ↦ hsep' _ _))

variable {X : Type} [MetricSpace X] [SecondCountableTopology X]

/-- Project the closed levels and add the exceptional points to their union. -/
private theorem descend {C : Set X} (hc : C.Countable)
    (f : ↥Cᶜ → Z) (hf : IsEmbedding f) (p : Z → X) (hp : IsClosedMap p)
    (hpf : ∀ y, p (f y) = y.val) (hs : ∀ z, p z ∉ C → z ∈ range f)
    (hpc : Continuous p) (hz : ∀ c : C, ZeroDimensionalSpace ↥(p ⁻¹' {c.val}))
    (hd : DimAtMostOneSpace Z) : DimAtMostOneSpace X := by
  have : Countable C := hc.to_subtype
  obtain ⟨L, hl, hlz, hld, hlc⟩ := choose_levels (fun c : C ↦ p ⁻¹' {c.val})
    (fun _ ↦ isClosed_singleton.preimage hpc) hz hd
  let P (n : ℕ) := p '' L n
  have lift (n : ℕ) {x : X} (h : x ∈ P n) : ∃ y, y.val = x ∧ f y ∈ L n := by
    obtain ⟨z, hz, rfl⟩ := h
    have hn : p z ∉ C := fun h ↦ disjoint_left.mp (hld n ⟨p z, h⟩) hz rfl
    obtain ⟨y, rfl⟩ := hs z hn
    exact ⟨y, (hpf _).symm, hz⟩
  have hP (n : ℕ) : ZeroDimensionalSpace (P n) := by
    have := hlz n
    choose g hg hg' using fun x : P n ↦ lift n x.property
    have hgi : IsInducing g := by
      apply IsInducing.subtypeVal.of_comp_iff.mp
      rw [show Subtype.val ∘ g = (Subtype.val : P n → X) from funext hg]
      exact IsInducing.subtypeVal
    let l (x : P n) : L n := ⟨f (g x), hg' x⟩
    exact zeroDimensionalSpace_of_isInducing (f := l)
      (IsInducing.subtypeVal.of_comp_iff.mp (hf.isInducing.comp hgi))
  let S := C ∪ ⋃ n, P n
  have hzS : ZeroDimensionalSpace S := by
    let D : C ⊕ ℕ → Set X := Sum.elim (fun c ↦ {c.val}) P
    refine zd_union D ?_ ?_ ?_
    · rintro (c|n)
      · exact isClosed_singleton
      · exact hp _ (hl n)
    · rintro (c|n)
      · change ZeroDimensionalSpace ↥({c.val} : Set X)
        infer_instance
      · exact hP n
    · rintro x (h|h)
      · exact ⟨.inl ⟨x, h⟩, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ⟨.inr n, hn⟩
  have hzS' : ZeroDimensionalSpace ↥Sᶜ := by
    have hsub : Sᶜ ⊆ Cᶜ := compl_subset_compl.mpr subset_union_left
    let g := f ∘ inclusion hsub
    have hg : IsInducing g := hf.isInducing.comp (IsEmbedding.inclusion hsub).isInducing
    have hg' (x : ↥Sᶜ) : g x ∉ ⋃ n, L n := by
      intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact x.property (Or.inr (mem_iUnion.mpr ⟨n, g x, hn, hpf (inclusion hsub x)⟩))
    let l (x : ↥Sᶜ) : ↥(⋃ n, L n)ᶜ := ⟨g x, hg' x⟩
    exact zeroDimensionalSpace_of_isInducing (f := l) (IsInducing.subtypeVal.of_comp_iff.mp hg)
  exact dimAtMostOne_of_union_two_zeroDimensional S Sᶜ (union_compl_self _)

/-- Code clopen separations of disjoint members of a countable closed neighborhood basis. -/
private theorem binary {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] [Nonempty Y]
    (h : SatisfiesConditionR2 Y) :
    ∃ (B : ℕ → Set Y) (u : Y → (ℕ × ℕ → Bool)), Continuous u ∧
      (∀ y V, IsOpen V → y ∈ V → ∃ i, y ∈ interior (B i) ∧ B i ⊆ V) ∧
      ∀ i j, Disjoint (B i) (B j) →
        (∀ y ∈ B i, u y (i, j) = true) ∧ ∀ y ∈ B j, u y (i, j) ≠ true := by
  classical
  obtain ⟨𝔅, _, hb, hs⟩ := h
  let T (V : countableBasis Y) := {K ∈ 𝔅 | K ⊆ V.val}
  choose S hS hSc hSe using fun V ↦ isOpen_biUnion_countable (T V) interior
    (fun _ _ ↦ isOpen_interior)
  let A := ⋃ V, S V
  have key (y : Y) (V : Set Y) (ho : IsOpen V) (hy : y ∈ V) :
      ∃ K ∈ A, y ∈ interior K ∧ K ⊆ V := by
    obtain ⟨W, hw, hyw, hwv⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hy ho
    let w : countableBasis Y := ⟨W, hw⟩
    obtain ⟨K, hk, hyk, hkw⟩ := hb _ _ (isOpen_of_mem_countableBasis hw) hyw
    have hy' : y ∈ ⋃ K ∈ S w, interior K := by
      rw [hSe]
      exact mem_iUnion₂.mpr ⟨K, ⟨hk, hkw⟩, hyk⟩
    obtain ⟨L, hl, hyl⟩ := mem_iUnion₂.mp hy'
    exact ⟨L, mem_iUnion.mpr ⟨w, hl⟩, hyl, (hS w hl).2.trans hwv⟩
  obtain ⟨K, hk, _⟩ := key (Classical.arbitrary Y) univ isOpen_univ trivial
  obtain ⟨B, he⟩ := (countable_iUnion hSc).exists_eq_range ⟨K, hk⟩
  have hm (i) : B i ∈ 𝔅 := by
    obtain ⟨V, hv⟩ := mem_iUnion.mp (show B i ∈ ⋃ V, S V from he.symm ▸ mem_range_self i)
    exact (hS V hv).1
  have cut (i j) : ∃ Q : Set Y, IsClopen Q ∧
      (Disjoint (B i) (B j) → B i ⊆ Q ∧ B j ⊆ Qᶜ) := by
    by_cases h : Disjoint (B i) (B j)
    · by_contra! hn
      refine hs _ (hm i) _ (hm j) h fun U V hu hv hd hc hi hj ↦ ?_
      have heq : U = Vᶜ := Subset.antisymm (fun _ hx ↦ disjoint_left.mp hd hx)
        fun x hx ↦ (show x ∈ U ∪ V from hc ▸ mem_univ x).resolve_right hx
      have hcl : IsClopen U := ⟨heq.symm ▸ hv.isClosed_compl, hu⟩
      exact (hn U hcl).2 hi (fun _ hy hx ↦ disjoint_left.mp hd hx (hj hy))
    exact ⟨∅, isClopen_empty, fun h' ↦ (h h').elim⟩
  choose Q hQ hcut using cut
  refine ⟨B, fun y p ↦ (Q p.1 p.2).boolIndicator y,
    continuous_pi fun p ↦ (continuous_boolIndicator_iff_isClopen _).mpr (hQ _ _),
    fun y V ho hy ↦ ?_, fun i j h ↦ ?_⟩
  · obtain ⟨L, hl, hyl, hlv⟩ := key y V ho hy
    obtain ⟨n, rfl⟩ := show L ∈ range B from he ▸ hl
    exact ⟨n, hyl, hlv⟩
  · exact ⟨fun y hy ↦ (mem_iff_boolIndicator _ _).mp ((hcut i j h).1 hy),
      fun y hy h' ↦ (hcut i j h).2 hy ((mem_iff_boolIndicator _ _).mpr h')⟩

/-- Split along the chosen clopens by taking the closure of the coding graph. -/
private theorem dimension {C : Set X} (hc : C.Countable) (h : SatisfiesConditionR2 ↥Cᶜ) :
    DimAtMostOneSpace X := by
  classical
  have : Countable C := hc.to_subtype
  cases isEmpty_or_nonempty ↥Cᶜ with
  | inl hem =>
    have : ZeroDimensionalSpace X := by
      have hz : ZeroDimensionalSpace (univ : Set X) := by
        refine zd_union (fun c : C ↦ {c.val}) (fun _ ↦ isClosed_singleton)
          (fun _ ↦ by infer_instance) fun x _ ↦ ?_
        exact ⟨⟨x, by_contra fun hx ↦ hem.elim ⟨x, hx⟩⟩, rfl⟩
      exact zeroDimensionalSpace_of_isInducing (Homeomorph.Set.univ X).symm.isInducing
    exact zeroDimensional_lindelof_dimAtMostOne
  | inr hne =>
    obtain ⟨B, u, hu, hb, hcut⟩ := binary h
    let K := ℕ × ℕ → Bool
    let g (y : ↥Cᶜ) : X × K := (y.val, u y)
    let S := closure (range g)
    let f (y : ↥Cᶜ) : S := ⟨g y, subset_closure (mem_range_self y)⟩
    let p (z : S) := z.val.1
    let q (z : S) := z.val.2
    have hp : Continuous p := continuous_fst.comp continuous_subtypeVal
    have hq : Continuous q := continuous_snd.comp continuous_subtypeVal
    have hpc : IsClosedMap p :=
      isClosedMap_fst_of_compactSpace.comp isClosed_closure.isClosedMap_subtypeVal
    have hfe : IsEmbedding f :=
      .of_comp ((continuous_subtypeVal.prodMk hu).subtype_mk _) hp IsEmbedding.subtypeVal
    have hfd : DenseRange f := by
      intro z
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
      exact z.property
    have single (z : S) (hz : p z ∉ C) : z ∈ range f := by
      let y : ↥Cᶜ := ⟨p z, hz⟩
      let j : ↥Cᶜ × K → X × K := Prod.map Subtype.val id
      have hj : IsEmbedding j := IsEmbedding.subtypeVal.prodMap IsEmbedding.id
      let R := {w : ↥Cᶜ × K | u w.1 = w.2}
      have hr : IsClosed R := isClosed_eq (hu.comp continuous_fst) continuous_snd
      have hsub : range g ⊆ j '' R := by
        rintro _ ⟨w, rfl⟩
        exact ⟨(w, u w), rfl, rfl⟩
      have hy : (y, q z) ∈ closure R := by
        rw [hj.closure_eq_preimage_closure_image]
        exact closure_mono hsub z.property
      have heq : u y = q z := by rw [hr.closure_eq] at hy; exact hy
      exact ⟨y, Subtype.ext (Prod.ext rfl heq)⟩
    let D (c : C) := p ⁻¹' {c.val}
    have hdc (c : C) : IsClosed (D c) := isClosed_singleton.preimage hp
    have hdz (c : C) : ZeroDimensionalSpace (D c) := by
      let v (z : D c) := q z.val
      let w (k : K) : X × K := (c.val, k)
      have hcomp : w ∘ v = (Subtype.val : S → X × K) ∘ (Subtype.val : D c → S) :=
        funext fun z ↦ Prod.ext (show p z.val = c.val from z.property).symm rfl
      have he : IsEmbedding (w ∘ v) := hcomp.symm ▸ IsEmbedding.subtypeVal.comp
        IsEmbedding.subtypeVal
      exact zeroDimensionalSpace_of_isInducing
        (IsEmbedding.of_comp (hq.comp continuous_subtypeVal)
          (continuous_const.prodMk continuous_id) he).isInducing
    have hex : ZeroDimensionalSpace ↥(range f)ᶜ := by
      let _ := metrizableSpaceMetric S
      refine zd_union D hdc hdz fun z hz ↦ ?_
      exact ⟨⟨p z, by_contra fun h' ↦ hz (single z h')⟩, rfl⟩
    let _ := metrizableSpaceMetric S
    refine descend hc f hfe p hpc (fun _ ↦ rfl) single hp hdz (split_dim hfe hfd hex B hb ?_)
    intro i j hij
    let v (z : S) := q z (i, j)
    have hv : Continuous v := (continuous_apply _).comp hq
    exact ⟨v ⁻¹' {true}, (isClopen_discrete _).preimage hv,
      fun y hy ↦ (hcut i j hij).1 y hy, fun y hy ↦ (hcut i j hij).2 y hy⟩

/-- Tymchatyn's Problem 205 holds for every countable exceptional set. -/
public theorem proved : TymchatynConditionRTwoModuloCountableDimAtMostOne := by
  intro X t C hs hm hc h
  let _ := metrizableSpaceMetric X
  have := UniformSpace.secondCountable_of_separable X
  intro m U ho hu
  obtain ⟨V, hv, hsub, hvu, hord⟩ := (dimension hc h).out m U ho hu
  exact ⟨m, V, fun i ↦ ⟨hv i, i, hsub i⟩, hvu, hord⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2473
