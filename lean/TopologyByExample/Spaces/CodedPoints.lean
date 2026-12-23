/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseProduct
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin044

/-!
# Spaces of coded points

Let `M` be a set with at least two elements, and let `N` be the set of all sequences in `M`. We
define a dense subspace of a power of the unit interval. A point consists of a level, which is a
natural number, an element of `N`, and a code for countably many prescribed values. A coordinate
is given by a point `p`, a sequence of points and a natural number `n`. It has the value `1` at
`p`, the value `0` at the other points of the sequence and at the other points of level less than
`n`, and the coded value at all other points. In a second version `n` is replaced by the minimum
of `n` and `1`.

Both spaces are connected and locally connected Tychonoff spaces that satisfy the countable chain
condition. Their countable subsets are closed and discrete, and they are neither metacompact nor
countably paracompact. The first space is countably metacompact and meagre in itself. The second
one is pseudocompact, and it is not countably metacompact.

## Main definitions

* `TopologyByExample.CodedPoints`: the spaces.

## Main statements

* `TopologyByExample.CodedPoints.exists_points`: countably many coordinates can be prescribed.
* `TopologyByExample.CodedPoints.isPreconnected_box`
* `TopologyByExample.CodedPoints.pseudocompactSpace`
* `TopologyByExample.CodedPoints.not_countablyMetacompactSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

universe u

namespace TopologyByExample

/-- The points: a level, a sequence in `M`, and a code, which consists of a sequence of sequences
in `M`, a sequence of sets of natural numbers and a sequence of values. -/
@[nolint unusedArguments]
def CodedPoints (M : Type u) (_ : Bool) : Type u :=
  ℕ × (ℕ → M) × (ℕ → ℕ → M) × (ℕ → Set ℕ) × (ℕ → unitInterval)

namespace CodedPoints

variable {M : Type u} {b : Bool}

/-- The level of a point. -/
def level (t : CodedPoints M b) : ℕ := t.1

variable (M b) in
/-- The coordinates. -/
abbrev Coordinate : Type u := CodedPoints M b × (ℕ → CodedPoints M b) × ℕ

/-- The bound for the levels on which a coordinate vanishes. -/
def height (b : Bool) (n : ℕ) : ℕ := if b then n else min n 1

/-! ### Cardinality -/

section Cardinality

variable [Nontrivial M]

/-- There are at least continuum many sequences. -/
theorem continuum_le_seq : 𝔠 ≤ #(ℕ → M) := by
  have : (2 : Cardinal) ≤ #M := (Cardinal.two_le_iff.2 (exists_pair_ne M))
  simpa using Cardinal.power_le_power_right (c := ℵ₀) this

omit [Nontrivial M] in
/-- The number of sequences does not change when we pass to sequences of sequences. -/
theorem seq_power : #(ℕ → M) ^ ℵ₀ = #(ℕ → M) := by simp [← Cardinal.power_mul]

/-- The points are as many as the sequences in `M`. -/
theorem mk_eq : #(CodedPoints M b) = #(ℕ → M) := by
  have h := continuum_le_seq (M := M)
  have h0 : ℵ₀ ≤ #(ℕ → M) := aleph0_le_continuum.trans h
  have hp : (#M ^ ℵ₀) ^ ℵ₀ = #M ^ ℵ₀ := by simp [← Cardinal.power_mul]
  have he : #(ℕ → M) = #M ^ ℵ₀ := by simp
  have h2 : (𝔠 : Cardinal.{0}) ^ ℵ₀ = 𝔠 := by simp
  rw [he] at h h0 ⊢
  simp only [CodedPoints, mk_prod, mk_pi, prod_const, lift_id, lift_uzero, mk_nat, lift_aleph0,
    mk_set, two_power_aleph0, mk_unitInterval, hp, h2, lift_continuum, continuum_mul_self]
  rw [Cardinal.mul_eq_left h0 h continuum_ne_zero, Cardinal.mul_eq_self h0,
    Cardinal.mul_eq_right h0 h0 aleph0_ne_zero]

/-- There are enough sets of sequences to name all coordinates. -/
theorem mk_coordinate_le : #(Coordinate M b) ≤ #(Set (ℕ → M)) := by
  have h0 : ℵ₀ ≤ #(ℕ → M) := aleph0_le_continuum.trans continuum_le_seq
  have h1 : #(ℕ → CodedPoints M b) = #(ℕ → M) := by
    have : #(ℕ → CodedPoints M b) = #(CodedPoints M b) ^ ℵ₀ := by simp
    rw [this, mk_eq, seq_power]
  rw [Coordinate, mk_prod, mk_prod, h1]
  simp only [lift_id, mk_eq, mk_nat, lift_aleph0, lift_uzero]
  rw [Cardinal.mul_eq_left h0 h0 aleph0_ne_zero, Cardinal.mul_eq_self h0, mk_set]
  exact (Cardinal.cantor _).le

/-- If `M` has at most continuum many elements, then the space has cardinality continuum. -/
theorem mk_eq_continuum (h : #M ≤ 𝔠) : #(CodedPoints M b) = 𝔠 := by
  refine le_antisymm ?_ (mk_eq (M := M) (b := b) ▸ continuum_le_seq)
  rw [mk_eq]
  simpa using Cardinal.power_le_power_right (c := ℵ₀) h

/-- If `M` has more than continuum many elements, then so has the space. -/
theorem lt_mk {κ : Cardinal} (h : κ < #M) : κ < #(CodedPoints M b) := by
  rw [mk_eq]
  refine h.trans_le ?_
  simpa using Cardinal.self_le_power #M one_le_aleph0

/-- If `M` has at most `2 ^ 𝔠` elements, then so has the space. -/
theorem mk_le (h : #M ≤ 2 ^ 𝔠) : #(CodedPoints M b) ≤ 2 ^ 𝔠 := by
  rw [mk_eq]
  have := Cardinal.power_le_power_right (c := ℵ₀) h
  rw [← Cardinal.power_mul, continuum_mul_aleph0] at this
  simpa using this

end Cardinality

variable [Nontrivial M]

/-- An injective assignment of sets of sequences to the coordinates. -/
def name : Coordinate M b ↪ Set (ℕ → M) :=
  ((Cardinal.le_def _ _).1 mk_coordinate_le).some

open Classical in
/-- The coded value at a point. -/
def coded (t : CodedPoints M b) (A : Set (ℕ → M)) : unitInterval :=
  if h : ∃ i, t.2.2.1 ⁻¹' A = t.2.2.2.1 i then t.2.2.2.2 (Nat.find h) else 0

open Classical in
/-- The value of a coordinate at a point. -/
def eval (t : CodedPoints M b) (c : Coordinate M b) : unitInterval :=
  if t = c.1 then 1 else if t ∈ range c.2.1 ∨ level t < height b c.2.2 then 0 else coded t (name c)

/-- The topology is that of pointwise convergence of the coordinates. -/
instance : TopologicalSpace (CodedPoints M b) := .induced eval inferInstance

theorem isInducing_eval : IsInducing (eval (M := M) (b := b)) := ⟨rfl⟩

omit [Nontrivial M] in
/-- The family of values with zeros at the coordinates of height greater than `k`. -/
def mask (b : Bool) (k : ℕ) (z : Coordinate M b → unitInterval) (c : Coordinate M b) :
    unitInterval :=
  if k < height b c.2.2 then 0 else z c

/-- There are uncountably many sequences. -/
theorem uncountable_seq : Uncountable (ℕ → M) :=
  Cardinal.aleph0_lt_mk_iff.1 (aleph0_lt_continuum.trans_le continuum_le_seq)

/-- On countably many coordinates, all values that are allowed by the level can be prescribed. -/
theorem exists_points {J : Set (Coordinate M b)} (hJ : J.Countable)
    (z : Coordinate M b → unitInterval) (k : ℕ) :
    ∃ g : (ℕ → M) → CodedPoints M b, Function.Injective g ∧ (∀ ξ, level (g ξ) = k) ∧
      {ξ | ¬EqOn (eval (g ξ)) (mask b k z) J}.Countable := by
  classical
  have := uncountable_seq (M := M)
  rcases J.eq_empty_or_nonempty with rfl | hne
  · refine ⟨fun ξ ↦ (k, ξ, fun _ ↦ ξ, fun _ ↦ ∅, fun _ ↦ 0), fun ξ η h ↦ ?_, fun _ ↦ rfl, by simp⟩
    exact congrArg (fun t : ℕ × (ℕ → M) × (ℕ → ℕ → M) × (ℕ → Set ℕ) × (ℕ → unitInterval) ↦ t.2.1) h
  obtain ⟨j, rfl⟩ := hJ.exists_eq_range hne
  have hd (p : ℕ × ℕ) : ∃ y : ℕ → M, name (j p.1) ≠ name (j p.2) →
      ¬(y ∈ name (j p.1) ↔ y ∈ name (j p.2)) := by
    by_cases h : name (j p.1) = name (j p.2)
    · exact ⟨Classical.arbitrary _, fun h' ↦ (h' h).elim⟩
    · by_contra! hc
      exact h (Set.ext fun y ↦ (hc y).2)
  choose y hy using hd
  obtain ⟨D, hD⟩ : ∃ D : ℕ → ℕ → M, ∀ p, ∃ i, D i = y p :=
    ⟨fun i ↦ y (Nat.unpair i), fun p ↦ ⟨Nat.pair p.1 p.2, by simp⟩⟩
  have hinj (i i' : ℕ) (h : D ⁻¹' name (j i) = D ⁻¹' name (j i')) : j i = j i' := by
    refine name.injective ?_
    by_contra hne
    obtain ⟨m, hm⟩ := hD (i, i')
    exact hy (i, i') hne (hm ▸ Set.ext_iff.1 h m)
  let g (ξ : ℕ → M) : CodedPoints M b := (k, ξ, D, fun i ↦ D ⁻¹' name (j i), fun i ↦ z (j i))
  have hg : Function.Injective g := fun ξ η h ↦ congrArg
    (fun t : ℕ × (ℕ → M) × (ℕ → ℕ → M) × (ℕ → Set ℕ) × (ℕ → unitInterval) ↦ t.2.1) h
  refine ⟨g, hg, fun _ ↦ rfl, ?_⟩
  refine (countable_iUnion fun i ↦
    (((countable_range (j i).2.1).insert (j i).1).preimage hg)).mono fun ξ hξ ↦ ?_
  by_contra hc
  refine hξ (forall_mem_range.2 fun i ↦ ?_)
  have h1 : g ξ ∉ insert (j i).1 (range (j i).2.1) := fun h ↦ hc (mem_iUnion.2 ⟨i, h⟩)
  rw [mem_insert_iff, not_or] at h1
  have h2 : ∃ i', D ⁻¹' name (j i) = D ⁻¹' name (j i') := ⟨i, rfl⟩
  have h3 : coded (g ξ) (name (j i)) = z (j i) := by
    have : coded (g ξ) (name (j i)) = z (j (Nat.find h2)) := dite_eq_left h2
    exact this.trans (congrArg z (hinj _ _ (Nat.find_spec h2)).symm)
  simp only [eval, h1.1, h1.2, ite_false, false_or, h3, mask]
  rfl

/-- A point of a given level with prescribed values outside a countable set. -/
theorem exists_point {J : Set (Coordinate M b)} (hJ : J.Countable)
    (z : Coordinate M b → unitInterval) (k : ℕ) {D : Set (CodedPoints M b)} (hD : D.Countable) :
    ∃ t ∉ D, level t = k ∧ EqOn (eval t) (mask b k z) J := by
  have := uncountable_seq (M := M)
  obtain ⟨g, hg, hl, hc⟩ := exists_points hJ z k
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ {ξ | ¬EqOn (eval (g ξ)) (mask b k z) J} ∪ g ⁻¹' D := by
    by_contra! h
    exact not_countable_univ ((hc.union (hD.preimage hg)).mono fun ξ _ ↦ h ξ)
  exact ⟨g ξ, fun h ↦ hξ (.inr h), hl ξ, not_not.1 fun h ↦ hξ (.inl h)⟩

omit [Nontrivial M] in
/-- Finitely many coordinates have a common bound for their heights. -/
theorem exists_height_le (s : Finset (Coordinate M b)) : ∃ k, ∀ c ∈ s, height b c.2.2 ≤ k :=
  ⟨s.sup fun c ↦ height b c.2.2, fun _ hc ↦ Finset.le_sup (f := fun c ↦ height b c.2.2) hc⟩

/-- The points are dense in the power of the unit interval. -/
theorem denseRange_eval : DenseRange (eval (M := M) (b := b)) := by
  refine dense_iff_inter_open.2 fun O hO ⟨z, hz⟩ ↦ ?_
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hO z hz
  obtain ⟨k, hk⟩ := exists_height_le s
  obtain ⟨t, -, -, ht⟩ := exists_point s.countable_toSet z k countable_empty
  refine ⟨_, hs fun c hc ↦ ?_, t, rfl⟩
  rw [ht hc, mask, ite_eq_right (hk c hc).not_gt]
  exact (hA c hc).2

/-! ### Closed sets -/

/-- A set is closed if all its points are in a given sequence or of small level. -/
theorem isClosed_of {S : Set (CodedPoints M b)} (E : ℕ → CodedPoints M b) (n : ℕ)
    (hS : ∀ t ∈ S, t ∈ range E ∨ level t < height b n) : IsClosed S := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun p hp ↦ ?_)
  have hc : Continuous fun t : CodedPoints M b ↦ eval t (p, E, n) :=
    (continuous_apply _).comp isInducing_eval.continuous
  refine mem_of_superset ((isOpen_ne_fun hc continuous_const).mem_nhds
    (show eval p (p, E, n) ≠ 0 by simp [eval])) fun t ht hts ↦ ht ?_
  have : t ≠ p := fun h ↦ hp (h ▸ hts)
  exact (ite_eq_right this).trans (ite_eq_left (hS t hts))

/-- Countable sets are closed. -/
theorem isClosed_of_countable {S : Set (CodedPoints M b)} (hS : S.Countable) : IsClosed S := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact isClosed_empty
  obtain ⟨E, rfl⟩ := hS.exists_eq_range hne
  exact isClosed_of E 0 fun t ht ↦ .inl ht

/-- There is a point. -/
instance : Nonempty (CodedPoints M b) :=
  ⟨(0, fun _ ↦ Classical.arbitrary M, fun _ _ ↦ Classical.arbitrary M, fun _ ↦ ∅, fun _ ↦ 0)⟩

/-- There are uncountably many points. -/
theorem uncountable : Uncountable (CodedPoints M b) := by
  refine Cardinal.aleph0_lt_mk_iff.1 ?_
  rw [mk_eq]
  exact aleph0_lt_continuum.trans_le continuum_le_seq

/-- There are different points. -/
instance : Nontrivial (CodedPoints M b) :=
  have := uncountable (M := M) (b := b)
  inferInstance

/-- Points are closed. -/
instance t1Space : T1Space (CodedPoints M b) :=
  ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

/-- The space has the initial topology for real functions. -/
instance completelyRegularSpace : CompletelyRegularSpace (CodedPoints M b) :=
  isInducing_eval.completelyRegularSpace

/-- The spaces are not separable. -/
theorem not_separableSpace : ¬SeparableSpace (CodedPoints M b) := by
  rintro ⟨D, hD, hd⟩
  have := uncountable (M := M) (b := b)
  exact not_countable_univ (α := CodedPoints M b)
    (hd.closure_eq ▸ (isClosed_of_countable hD).closure_eq.symm ▸ hD)

/-- Compact sets are finite. -/
theorem anticompactSpace : AnticompactSpace (CodedPoints M b) := by
  refine ⟨fun K hK ↦ not_infinite.1 fun hi ↦ ?_⟩
  obtain ⟨S, hSK, hS⟩ := hi.exists_subset_countable_infinite
  obtain ⟨x, -, hx⟩ := hS.2.exists_accPt_of_subset_isCompact hK hSK
  have hx' := accPt_principal_iff_clusterPt.1 hx
  rw [← mem_closure_iff_clusterPt,
    (isClosed_of_countable (hS.1.mono sdiff_subset)).closure_eq] at hx'
  exact hx'.2 rfl

/-- The spaces satisfy the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set (CodedPoints M b)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  DenseProduct.countableChainCondition isInducing_eval denseRange_eval

/-! ### Connected sets -/

/-- The points outside a countable set whose values at finitely many coordinates are in given
connected open sets form a connected set. -/
theorem isPreconnected_box (s : Finset (Coordinate M b)) {A : Coordinate M b → Set unitInterval}
    (hA : ∀ c, IsOpen (A c)) (hA' : ∀ c, IsPreconnected (A c)) {D : Set (CodedPoints M b)}
    (hD : D.Countable) : IsPreconnected (eval ⁻¹' (s : Set (Coordinate M b)).pi A ∩ Dᶜ) := by
  classical
  refine DenseProduct.isPreconnected isInducing_eval denseRange_eval
    (((isOpen_set_pi s.finite_toSet fun c _ ↦ hA c).preimage isInducing_eval.continuous).inter
      (isClosed_of_countable hD).isOpen_compl) fun J hJ x hx y hy ↦ ?_
  obtain ⟨k₀, hk₀⟩ := exists_height_le s
  have hm {k : ℕ} (hk : k₀ ≤ k) (z : Coordinate M b → unitInterval) : EqOn (mask b k z) z s :=
    fun c hc ↦ ite_eq_right ((hk₀ c hc).trans hk).not_gt
  have hbox : IsPreconnected ((s : Set (Coordinate M b)).pi A) := by
    have : (s : Set (Coordinate M b)).pi A = univ.pi fun c ↦ if c ∈ s then A c else univ := by
      ext f
      simp only [Set.mem_pi, mem_univ, true_imp_iff, Finset.mem_coe]
      exact forall_congr' fun c ↦ by split_ifs with h <;> simp [h]
    rw [this]
    refine isPreconnected_univ_pi fun c ↦ ?_
    split_ifs
    exacts [hA' c, isPreconnected_univ]
  let V : Set (Coordinate M b → unitInterval) :=
    ⋃ k : ℕ, mask b (k₀ + k) '' (s : Set (Coordinate M b)).pi A
  have hmask (k : ℕ) : Continuous (mask (M := M) b k) := continuous_pi fun c ↦ by
    unfold mask
    split_ifs
    exacts [continuous_const, continuous_apply c]
  have hV : IsPreconnected V := by
    refine isPreconnected_iUnion ⟨mask b k₀ (eval x), mem_iInter.2 fun k ↦
      ⟨mask b k₀ (eval x), fun c hc ↦ ?_, ?_⟩⟩ fun k ↦ hbox.image _ (hmask _).continuousOn
    · exact hm le_rfl (eval x) hc ▸ hx.1 c hc
    · funext c
      simp only [mask]
      split_ifs with h1 h2 h2 <;> first | rfl | omega
  have hcl {w : CodedPoints M b} (hw : w ∈ eval ⁻¹' (s : Set (Coordinate M b)).pi A ∩ Dᶜ) :
      eval w ∈ closure V := by
    refine mem_closure_of_tendsto (f := fun k ↦ mask b (k₀ + k) (eval w)) (b := atTop)
      (tendsto_pi_nhds.2 fun c ↦ ?_) (.of_forall fun k ↦ mem_iUnion.2 ⟨k, _, hw.1, rfl⟩)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (height b c.2.2)] with k hk
    exact (ite_eq_right (by omega)).symm
  refine ⟨V ∪ {eval x, eval y}, hV.subset_closure subset_union_left (union_subset subset_closure
    (insert_subset (hcl hx) (singleton_subset_iff.2 (hcl hy)))), by simp, by simp, ?_⟩
  rintro f (hf | rfl | rfl)
  · obtain ⟨k, z, hz, rfl⟩ := mem_iUnion.1 hf
    obtain ⟨t, htD, -, ht⟩ := exists_point (hJ.union s.countable_toSet) z (k₀ + k) hD
    refine ⟨t, ⟨fun c hc ↦ ?_, htD⟩, fun c hc ↦ (ht (.inl hc)).symm⟩
    rw [ht (.inr hc), hm (Nat.le_add_right _ _) z hc]
    exact hz c hc
  · exact ⟨x, hx, fun _ _ ↦ rfl⟩
  · exact ⟨y, hy, fun _ _ ↦ rfl⟩

/-- Complements of countable sets are connected. -/
theorem isPreconnected_compl {D : Set (CodedPoints M b)} (hD : D.Countable) :
    IsPreconnected Dᶜ := by
  simpa using isPreconnected_box (M := M) ∅ (A := fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ isPreconnected_univ) hD

/-- The spaces are connected. -/
instance preconnectedSpace : PreconnectedSpace (CodedPoints M b) :=
  ⟨by simpa using isPreconnected_compl (M := M) (b := b) countable_empty⟩

/-- The spaces are connected and nonempty. -/
instance connectedSpace : ConnectedSpace (CodedPoints M b) where
  toNonempty := inferInstance

/-- The spaces are locally connected. -/
instance locallyConnectedSpace : LocallyConnectedSpace (CodedPoints M b) := by
  have : LocallyConnectedSpace unitInterval :=
    locallyConnectedSpace_of_orderTopology_of_preconnectedSpace
  refine locallyConnectedSpace_iff_connected_subsets.2 fun x U hU ↦ ?_
  rw [isInducing_eval.nhds_eq_comap] at hU
  obtain ⟨W, hW, hWU⟩ := hU
  obtain ⟨O, hOW, hO, hx⟩ := mem_nhds_iff.1 hW
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hO _ hx
  classical
  let B (c : Coordinate M b) : Set unitInterval :=
    if c ∈ s then connectedComponentIn (A c) (eval x c) else univ
  have hB (c) : IsOpen (B c) := by
    by_cases h : c ∈ s
    · simpa [B, h] using (hA c h).1.connectedComponentIn
    · simp [B, h]
  have hB' (c) : IsPreconnected (B c) := by
    by_cases h : c ∈ s
    · simpa [B, h] using isPreconnected_connectedComponentIn
    · simpa [B, h] using isPreconnected_univ
  refine ⟨eval ⁻¹' (s : Set (Coordinate M b)).pi B, ?_, ?_, fun t ht ↦ hWU (hOW (hs fun c hc ↦ ?_))⟩
  · refine ((isOpen_set_pi s.finite_toSet fun c _ ↦ hB c).preimage
      isInducing_eval.continuous).mem_nhds fun c hc ↦ ?_
    simpa [B, Finset.mem_coe.1 hc] using mem_connectedComponentIn (hA c hc).2
  · simpa using isPreconnected_box s hB hB' (D := ∅) countable_empty
  · have := ht c hc
    simp only [B, Finset.mem_coe.1 hc, ite_true] at this
    exact connectedComponentIn_subset _ _ this

/-- The spaces are not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (CodedPoints M b) := by
  intro h
  let x : CodedPoints M b := Classical.arbitrary _
  obtain ⟨S, hS, hSc, hx⟩ := h.out {x}ᶜ x (dense_compl_singleton x x)
  rw [(isClosed_of_countable hSc).closure_eq] at hx
  exact hS hx rfl

/-- The spaces have no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (CodedPoints M b) := by
  rintro ⟨D, hD, hd⟩
  have := uncountable (M := M) (b := b)
  exact not_countable_univ ((hD.union (hd _ Subset.rfl (isPreconnected_compl hD)).countable).mono
    fun x _ ↦ em (x ∈ D))

/-! ### The layered space -/

section Layered

/-- In the layered space, sets of points of bounded level are closed. -/
theorem isClosed_of_level {S : Set (CodedPoints M true)} (n : ℕ)
    (hS : ∀ t ∈ S, level t < n) : IsClosed S :=
  isClosed_of (fun _ ↦ Classical.arbitrary _) n fun t ht ↦ .inr (hS t ht)

/-- In the layered space, closed sets are countable intersections of open sets. -/
theorem gDeltaSpace : GDeltaSpace (CodedPoints M true) := by
  refine ⟨fun F hF ↦ ?_⟩
  have h : F = ⋂ n : ℕ, ({t | level t < n} \ F)ᶜ := by
    ext t
    simp only [mem_iInter, mem_compl_iff, Set.mem_sdiff, not_and, not_not]
    exact ⟨fun h _ _ ↦ h, fun h ↦ h (level t + 1) (Nat.lt_succ_self _)⟩
  rw [h]
  exact .iInter_of_isOpen fun n ↦
    (isClosed_of_level (S := {t | level t < n} \ F) n fun t ht ↦ ht.1).isOpen_compl

/-- The layered space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set (CodedPoints M true)) := by
  have h : (univ : Set (CodedPoints M true)) = ⋃ n : ℕ, {t | level t < n} :=
    (eq_univ_of_forall fun t ↦ mem_iUnion.2 ⟨level t + 1, Nat.lt_succ_self _⟩).symm
  rw [h]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [(isClosed_of_level n fun t ht ↦ ht).isNowhereDense_iff]
  by_contra hne
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
  have : IsOpen ({x} : Set (CodedPoints M true)) := by
    have h1 := (isOpen_interior (s := {t : CodedPoints M true | level t < n})).inter
      (isClosed_of_level (S := {t : CodedPoints M true | level t < n} \ {x}) n
        fun t ht ↦ ht.1).isOpen_compl
    convert h1 using 1
    ext t
    constructor
    · rintro rfl
      exact ⟨hx, fun h ↦ h.2 rfl⟩
    · exact fun h ↦ not_not.1 fun h' ↦ h.2 ⟨interior_subset h.1, h'⟩
  exact not_isOpen_singleton x this

end Layered

/-! ### Pseudocompactness -/

omit [Nontrivial M] in
/-- In the space without layers, all heights are at most one. -/
theorem height_false_le (n : ℕ) : height false n ≤ 1 := min_le_right _ _

/-- The space without layers is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace (CodedPoints M false) := by
  suffices h : ∀ f : C(CodedPoints M false, ℝ), ∃ n : ℕ, ∀ t, |f t| ≤ n by
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨n, hn⟩ := h f
    exact ⟨⟨n, forall_mem_range.2 fun t ↦ (abs_le.1 (hn t)).2⟩,
      ⟨-n, forall_mem_range.2 fun t ↦ (abs_le.1 (hn t)).1⟩⟩
  intro f
  by_contra! hf
  let U (n : ℕ) : Set (CodedPoints M false) := {t | (n : ℝ) < |f t|}
  have hU (n : ℕ) : IsOpen (U n) := isOpen_lt continuous_const f.continuous.abs
  choose W hW hWU using fun n ↦ isInducing_eval.isOpen_iff.1 (hU n)
  choose J hJ hJW using fun n ↦ DenseProduct.exists_countable_control (hW n)
  obtain ⟨z, hz⟩ : (⋂ n, closure (eval '' U n)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _ (fun n ↦ ?_)
      (fun n ↦ ?_) isClosed_closure.isCompact fun n ↦ isClosed_closure
    · refine closure_mono (image_mono fun t (ht : ((n + 1 : ℕ) : ℝ) < |f t|) ↦ ?_)
      push_cast at ht
      exact show (n : ℝ) < |f t| by linarith
    · obtain ⟨t, ht⟩ := hf n
      exact ⟨_, subset_closure (mem_image_of_mem _ ht)⟩
  obtain ⟨t, -, -, ht⟩ := exists_point (countable_iUnion hJ) z 1 countable_empty
  obtain ⟨n, hn⟩ := exists_nat_gt |f t|
  have h1 : z ∈ closure (W n) := closure_mono (image_subset_iff.2 (hWU n).ge) (mem_iInter.1 hz n)
  have h2 : t ∈ closure (U n) := by
    rw [← hWU n, DenseProduct.closure_preimage isInducing_eval denseRange_eval (hW n)]
    refine hJW n z _ (fun c hc ↦ ?_) h1
    rw [ht (mem_iUnion.2 ⟨n, hc⟩), mask, ite_eq_right (height_false_le _).not_gt]
  have h3 : closure (U n) ⊆ {t | (n : ℝ) ≤ |f t|} := by
    refine closure_minimal (fun s hs ↦ ?_) (isClosed_le continuous_const f.continuous.abs)
    exact (show (n : ℝ) < |f s| from hs).le
  exact hn.not_ge (h3 h2)

/-! ### A closed discrete family -/

variable (b) in
/-- Points of level zero whose coded values are all zero. -/
def zero (ξ : ℕ → M) : CodedPoints M b := (0, ξ, fun _ ↦ ξ, fun _ ↦ ∅, fun _ ↦ 0)

omit [Nontrivial M] in
/-- The family is injective. -/
theorem injective_zero : Function.Injective (zero (M := M) b) := fun _ _ h ↦ congrArg
  (fun t : ℕ × (ℕ → M) × (ℕ → ℕ → M) × (ℕ → Set ℕ) × (ℕ → unitInterval) ↦ t.2.1) h

/-- The coordinates of the points of the family are zero, except those that belong to the point. -/
theorem eval_zero {ξ : ℕ → M} {c : Coordinate M b} (h : zero b ξ ≠ c.1) :
    eval (zero b ξ) c = 0 := by
  have : coded (zero b ξ) (name c) = 0 := by
    unfold coded
    split_ifs <;> rfl
  simp [eval, h, this]

/-- The points of the family form a thick family. -/
theorem isThick_zero : IsThick (zero (M := M) b) where
  injective := injective_zero
  uncountable := uncountable_seq
  isClosed S := isClosed_of (fun _ ↦ Classical.arbitrary _) 1 fun t ht ↦ .inr (by
    obtain ⟨ξ, -, rfl⟩ := ht
    cases b <;> simp [height, zero, level])
  closure U hU hc := by
    refine DenseProduct.closure_of_const isInducing_eval denseRange_eval (fun J hJ ↦
      ⟨fun _ ↦ 0, ?_⟩) hU hc
    refine (hJ.biUnion fun c _ ↦ ((countable_singleton c.1).preimage
      (injective_zero (M := M) (b := b)))).mono fun ξ hξ ↦ ?_
    by_contra h
    refine hξ fun c hc ↦ eval_zero fun h' ↦ h (mem_iUnion₂.2 ⟨c, hc, h'⟩)

/-- The spaces are not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (CodedPoints M b) :=
  isThick_zero.not_countablyParacompactSpace

/-- For a map from a set to its finite subsets and a sequence of uncountable subsets there is a
free sequence of members. -/
theorem exists_free {N : Type*} {S : N → Set N} (hS : ∀ ξ, (S ξ).Finite) {A : ℕ → Set N}
    (hA : ∀ n, ¬(A n).Countable) :
    ∃ σ : ℕ → N, ∀ n, σ n ∈ A n ∧ ∀ m, m ≠ n → σ m ∉ S (σ n) := by
  let P := {A : ℕ → Set N // ∀ n, ¬(A n).Countable}
  have step (A : P) (n : ℕ) :
      ∃ ξ ∈ A.val n, ∀ m, ¬(A.val m \ (S ξ ∪ {η | ξ ∈ S η})).Countable := by
    have hbad (m : ℕ) : {ξ | (A.val m \ {η | ξ ∈ S η}).Countable}.Finite := by
      by_contra hi
      obtain ⟨T, hT, hTc, hTi⟩ := Set.Infinite.exists_subset_countable_infinite hi
      obtain ⟨η, hη, hη'⟩ : ∃ η ∈ A.val m, η ∉ ⋃ ξ ∈ T, A.val m \ {η | ξ ∈ S η} := by
        by_contra! h
        exact A.property m ((hTc.biUnion fun ξ hξ ↦ hT hξ).mono h)
      refine hTi ((hS η).subset fun ξ hξ ↦ ?_)
      by_contra h
      exact hη' (mem_iUnion₂.2 ⟨ξ, hξ, hη, h⟩)
    obtain ⟨ξ, hξ, hξ'⟩ : ∃ ξ ∈ A.val n, ξ ∉ ⋃ m, {ξ | (A.val m \ {η | ξ ∈ S η}).Countable} := by
      by_contra! h
      exact A.property n ((countable_iUnion fun m ↦ (hbad m).countable).mono h)
    refine ⟨ξ, hξ, fun m hc ↦ hξ' (mem_iUnion.2 ⟨m, ?_⟩)⟩
    refine (hc.union (hS ξ).countable).mono fun η hη ↦ ?_
    by_cases h : η ∈ S ξ
    · exact .inr h
    · exact .inl ⟨hη.1, fun h' ↦ h'.elim h hη.2⟩
  choose f hf hf' using step
  let B : ℕ → P := fun n ↦ Nat.rec ⟨A, hA⟩ (fun n A ↦ ⟨_, hf' A n⟩) n
  have hB (n m : ℕ) : (B (n + 1)).val m =
      (B n).val m \ (S (f (B n) n) ∪ {η | f (B n) n ∈ S η}) := rfl
  have hBm (m : ℕ) : Antitone fun n ↦ (B n).val m :=
    antitone_nat_of_succ_le fun n ↦ (hB n m).le.trans sdiff_subset
  have h {m n : ℕ} (hmn : m < n) : f (B n) n ∉ S (f (B m) m) ∪ {η | f (B m) m ∈ S η} :=
    ((hB m n).le (hBm n (Nat.succ_le_of_lt hmn) (hf (B n) n))).2
  refine ⟨fun n ↦ f (B n) n, fun n ↦ ⟨hBm n (Nat.zero_le n) (hf (B n) n), fun m hmn ↦ ?_⟩⟩
  rcases lt_or_gt_of_ne hmn with h' | h'
  · exact fun hm ↦ h h' (.inr hm)
  · exact fun hm ↦ h h' (.inl hm)

/-- Suppose that each point of the family has a neighbourhood, and that uncountably many members
in each of countably many sets have neighbourhoods given by coordinates of bounded height. Then
there are different members, one in each set, such that their neighbourhoods have a common point. -/
theorem exists_common {W : (ℕ → M) → Set (CodedPoints M b)} (hW : ∀ ξ, IsOpen (W ξ))
    (hW' : ∀ ξ, zero b ξ ∈ W ξ) : ∃ k : (ℕ → M) → ℕ, (b = false → ∀ ξ, k ξ ≤ 1) ∧
      ∀ (A : ℕ → Set (ℕ → M)) (l : ℕ), (∀ n, ¬(A n).Countable) → (∀ n, ∀ ξ ∈ A n, k ξ ≤ l) →
        ∃ σ : ℕ → ℕ → M, Function.Injective σ ∧ (∀ n, σ n ∈ A n) ∧ ∃ t, ∀ n, t ∈ W (σ n) := by
  classical
  have h (ξ : ℕ → M) : ∃ (s : Finset (Coordinate M b)) (B : Coordinate M b → Set unitInterval),
      eval (zero b ξ) ∈ (s : Set (Coordinate M b)).pi B ∧
        eval ⁻¹' (s : Set (Coordinate M b)).pi B ⊆ W ξ := by
    obtain ⟨O, hO, hOW⟩ := isInducing_eval.isOpen_iff.1 (hW ξ)
    obtain ⟨s, B, hB, hs⟩ := isOpen_pi_iff.1 hO (eval (zero b ξ)) (hOW.ge (hW' ξ))
    exact ⟨s, B, fun c hc ↦ (hB c hc).2, (preimage_mono hs).trans hOW.le⟩
  choose s B hs hB using h
  refine ⟨fun ξ ↦ (s ξ).sup fun c ↦ height b c.2.2, ?_, fun A l hA hl ↦ ?_⟩
  · rintro rfl ξ
    exact Finset.sup_le fun c _ ↦ height_false_le _
  let S (ξ : ℕ → M) : Set (ℕ → M) := {ξ} ∪ zero b ⁻¹' ((s ξ).image Prod.fst : Finset _)
  have hS (ξ) : (S ξ).Finite := (finite_singleton ξ).union
    ((Finset.finite_toSet _).preimage (injective_zero.injOn))
  obtain ⟨σ, hσ⟩ := exists_free hS hA
  have hσi : Function.Injective σ := fun m n hmn ↦ by
    by_contra hne
    exact (hσ n).2 m hne (.inl hmn)
  refine ⟨σ, hσi, fun n ↦ (hσ n).1, ?_⟩
  let z (c : Coordinate M b) : unitInterval :=
    if ∃ n, c ∈ s (σ n) ∧ zero b (σ n) = c.1 then 1 else 0
  obtain ⟨t, -, -, ht⟩ := exists_point (countable_iUnion fun n ↦ (s (σ n)).countable_toSet) z l
    countable_empty
  refine ⟨t, fun n ↦ hB _ fun c hc ↦ ?_⟩
  have h1 : height b c.2.2 ≤ l :=
    (Finset.le_sup (f := fun c : Coordinate M b ↦ height b c.2.2) hc).trans (hl n _ (hσ n).1)
  have h2 : eval t c = eval (zero b (σ n)) c := by
    rw [ht (mem_iUnion.2 ⟨n, hc⟩), mask, ite_eq_right h1.not_gt]
    by_cases h : zero b (σ n) = c.1
    · rw [show z c = 1 from ite_eq_left ⟨n, hc, h⟩]
      exact (ite_eq_left h).symm
    · rw [eval_zero h]
      refine ite_eq_right ?_
      rintro ⟨m, -, hm⟩
      refine (hσ n).2 m (fun hmn ↦ h (hmn ▸ hm)) (.inr ?_)
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨c, hc, hm.symm⟩)
  exact h2 ▸ hs _ c hc

/-- The spaces are not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace (CodedPoints M b) := by
  intro h
  have := uncountable_seq (M := M)
  have hc (ξ : ℕ → M) : IsOpen (zero b '' {ξ}ᶜ)ᶜ := (isThick_zero.isClosed _).isOpen_compl
  obtain ⟨V, hV, hVc, hVf, hVr⟩ := h.pointFinite_refinement
    (range fun ξ ↦ (zero b '' {ξ}ᶜ)ᶜ) (forall_mem_range.2 hc) (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : ∃ ξ, zero b ξ = x
      · obtain ⟨ξ, rfl⟩ := hx
        exact mem_sUnion.2 ⟨_, ⟨ξ, rfl⟩, fun ⟨η, hη, h'⟩ ↦ hη (injective_zero h')⟩
      · exact mem_sUnion.2 ⟨_, ⟨Classical.arbitrary _, rfl⟩, fun ⟨η, _, h'⟩ ↦ hx ⟨η, h'⟩⟩)
  choose v hv hv' using fun ξ ↦ mem_sUnion.1 (hVc.ge (mem_univ (zero b ξ)))
  have hinj : Function.Injective v := fun ξ η hξη ↦ by
    obtain ⟨_, ⟨ζ, rfl⟩, h1⟩ := hVr _ (hv ξ)
    have h2 (θ) (hθ : zero b θ ∈ v ξ) : θ = ζ := by
      by_contra hne
      exact h1 hθ ⟨θ, hne, rfl⟩
    exact (h2 ξ (hv' ξ)).trans (h2 η (hξη ▸ hv' η)).symm
  obtain ⟨k, -, hk⟩ := exists_common (fun ξ ↦ hV _ (hv ξ)) hv'
  obtain ⟨l, hl⟩ : ∃ l, ¬{ξ | k ξ ≤ l}.Countable := by
    by_contra! h
    exact not_countable_univ ((countable_iUnion h).mono fun ξ _ ↦ mem_iUnion.2 ⟨k ξ, le_refl (k ξ)⟩)
  obtain ⟨σ, hσ, -, t, ht⟩ := hk (fun _ ↦ {ξ | k ξ ≤ l}) l (fun _ ↦ hl) fun _ _ h ↦ h
  have := (hVf t).to_subtype
  refine not_injective_infinite_finite (fun n ↦ (⟨⟨v (σ n), hv _⟩, ht n⟩ :
    {w : V | t ∈ (w : Set (CodedPoints M b))})) fun m n hmn ↦ ?_
  exact hσ (hinj (congrArg (fun w ↦ (w.val : Set (CodedPoints M b))) hmn))

/-- The space without layers is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (CodedPoints M false) := by
  intro h
  have := uncountable_seq (M := M)
  obtain ⟨p, hp⟩ : ∃ p : (ℕ → M) → ℕ, ∀ n, ¬(p ⁻¹' {n}).Countable := by
    obtain ⟨φ⟩ : Nonempty ((ℕ → M) ≃ (ℕ → M) × ℕ) := by
      refine Cardinal.eq.1 ?_
      rw [mk_prod, mk_nat, lift_aleph0, lift_uzero,
        Cardinal.mul_eq_left (Cardinal.aleph0_le_mk _) (Cardinal.aleph0_le_mk _) aleph0_ne_zero]
    refine ⟨fun i ↦ (φ i).2, fun n hn ↦ not_countable_univ (α := ℕ → M) ?_⟩
    refine (hn.preimage (f := fun i ↦ φ.symm (i, n)) fun i j hij ↦ ?_).mono fun i _ ↦ by simp
    exact congrArg Prod.fst (φ.symm.injective hij)
  obtain ⟨G, hG, hFG, hGe⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ zero (M := M) false '' {ξ | n ≤ p ξ}) (fun n ↦ isThick_zero.isClosed _)
    (fun m n hmn ↦ image_mono fun ξ (hξ : n ≤ p ξ) ↦ hmn.trans hξ) (by
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨ξ, -, rfl⟩ := mem_iInter.1 hx 0
      obtain ⟨η, hη, he⟩ := mem_iInter.1 hx (p ξ + 1)
      rw [injective_zero he] at hη
      exact absurd hη (by simp))
  obtain ⟨k, hk, hk'⟩ := exists_common (M := M) (b := false) (W := fun ξ ↦ G (p ξ))
    (fun ξ ↦ hG _) fun ξ ↦ hFG _ ⟨ξ, le_refl (p ξ), rfl⟩
  obtain ⟨σ, -, hσ, t, ht⟩ := hk' (fun n ↦ p ⁻¹' {n}) 1 hp fun _ ξ _ ↦ hk rfl ξ
  exact eq_empty_iff_forall_notMem.1 hGe t (mem_iInter.2 fun n ↦ by
    simpa only [show p (σ n) = n from hσ n] using ht n)

end CodedPoints

end TopologyByExample
