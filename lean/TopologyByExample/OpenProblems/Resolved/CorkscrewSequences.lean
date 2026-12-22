/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
public import TopologyByExample.Theorems.QuotientCoherence
public import TopologyByExample.Theorems.SparseTwin009

/-!
# A regular, countably paracompact, strongly connected space that is not Baire

Let `Z` be a sequentially compact `T₃` space with distinct points `a` and `b` at which every
continuous real function takes the same value, and suppose that `a` has a countable neighbourhood
basis and is not isolated. The Tychonoff corkscrew built from the deleted square
`[0, ω₁]² \ {(ω₁, ω₁)}`, with its two ends, is an example.

The points of the new space are the sequences in `Z` that are eventually `a`. The start of a
sequence is the last index at which it takes the value `b`, or zero if there is none. A
neighbourhood of `x` is given by open sets `O i ∋ x i` for `i` at least the start of `x`; it
consists of all `y` with `y i ∈ O i` for these `i`. The coordinates before the start are thus
irrelevant. In a variant of the topology the sets `O i` must be equal for almost all `i`. Let `T k`
be the set of sequences equal to `a` from the index `k` on.

* The space is regular, because boxes with closed sides that avoid `b` after the first index are
  closed.
* Each `T k` is closed and nowhere dense, and the sets `T k` cover the space, so the space is not
  a Baire space.
* Each `T k` is a continuous image of the sequentially compact space `Z ^ ℕ`, and any open set
  containing `T k` contains the closure of an open set containing `T k`. This gives countable
  paracompactness.
* Let `f` be continuous and real-valued. If `x ∈ T n`, replacing the coordinate `a` of `x` at `n`
  by `b` does not change the value of `f`, and afterwards the earlier coordinates are irrelevant.
  Hence `f` is constant on `T n`, and so on the whole space.

The Kolmogorov quotient of the space is in addition Hausdorff. The space is pseudocompact, since
continuous real functions are constant.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CorkscrewSequences

variable {Z : Type*} [TopologicalSpace Z] {u : Prop} {a b : Z}

/-- The sequences that are eventually `a`. The point `b` and the proposition `u` enter into the
topology. -/
def Seqs (_u : Prop) (a _b : Z) : Type _ := {x : ℕ → Z // ∃ n, ∀ i ≥ n, x i = a}

/-- The last index at which a sequence takes the value `b`, or zero. -/
def start (x : Seqs u a b) : ℕ := sSup {i | x.val i = b}

/-- The sequences whose coordinates from the index `n` on lie in given sets. -/
def box (n : ℕ) (O : ℕ → Set Z) : Set (Seqs u a b) := {y | ∀ i ≥ n, y.val i ∈ O i}

/-- The sequences of sets that are eventually constant. -/
def Uniform (O : ℕ → Set Z) : Prop := ∃ U, ∀ᶠ i in atTop, O i = U

instance : TopologicalSpace (Seqs u a b) where
  IsOpen W := ∀ x ∈ W, ∃ O : ℕ → Set Z,
    (∀ i, IsOpen (O i)) ∧ (u → Uniform O) ∧ x ∈ box (start x) O ∧ box (start x) O ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ,
    fun _ ↦ ⟨univ, Eventually.of_forall fun _ ↦ rfl⟩, fun _ _ ↦ mem_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro A B hA hB x ⟨hxA, hxB⟩
    obtain ⟨O, hO, htO, hxO, hOA⟩ := hA x hxA
    obtain ⟨P, hP, htP, hxP, hPB⟩ := hB x hxB
    refine ⟨fun i ↦ O i ∩ P i, fun i ↦ (hO i).inter (hP i), fun hu ↦ ?_,
      fun i hi ↦ ⟨hxO i hi, hxP i hi⟩, fun y hy ↦
        ⟨hOA fun i hi ↦ (hy i hi).1, hPB fun i hi ↦ (hy i hi).2⟩⟩
    obtain ⟨U, hU⟩ := htO hu
    obtain ⟨V, hV⟩ := htP hu
    exact ⟨U ∩ V, (hU.and hV).mono fun i hi ↦ by
      beta_reduce
      rw [hi.1, hi.2]⟩
  isOpen_sUnion := by
    rintro S hS x ⟨A, hA, hx⟩
    obtain ⟨O, hO, htO, hxO, hOA⟩ := hS A hA x hx
    exact ⟨O, hO, htO, hxO, hOA.trans (subset_sUnion_of_mem hA)⟩

/-- The defining description of open sets. -/
theorem isOpen_iff {W : Set (Seqs u a b)} : IsOpen W ↔ ∀ x ∈ W, ∃ O : ℕ → Set Z,
    (∀ i, IsOpen (O i)) ∧ (u → Uniform O) ∧ x ∈ box (start x) O ∧ box (start x) O ⊆ W :=
  Iff.rfl

omit [TopologicalSpace Z] in
/-- The indices at which a sequence takes the value `b` are bounded. -/
theorem bddAbove_eq (hab : a ≠ b) (x : Seqs u a b) : BddAbove {i | x.val i = b} := by
  obtain ⟨n, hn⟩ := x.property
  refine ⟨n, fun i hi ↦ ?_⟩
  by_contra h
  exact hab ((hn i (not_le.mp h).le).symm.trans hi)

omit [TopologicalSpace Z] in
/-- The value `b` does not occur after the start. -/
theorem ne_of_start_lt (hab : a ≠ b) (x : Seqs u a b) {i : ℕ} (hi : start x < i) : x.val i ≠ b :=
  fun h ↦ hi.not_ge (le_csSup (bddAbove_eq hab x) h)

omit [TopologicalSpace Z] in
/-- The start is zero or an index with value `b`. -/
theorem start_eq_zero_or (hab : a ≠ b) (x : Seqs u a b) : start x = 0 ∨ x.val (start x) = b := by
  rcases {i | x.val i = b}.eq_empty_or_nonempty with h | h
  · exact Or.inl (by rw [start, h, csSup_empty]; rfl)
  · exact Or.inr (Nat.sSup_mem h (bddAbove_eq hab x))

omit [TopologicalSpace Z] in
/-- The start is at most any index after which `b` does not occur. -/
theorem start_le (hab : a ≠ b) (x : Seqs u a b) {n : ℕ} (h : ∀ i > n, x.val i ≠ b) :
    start x ≤ n := by
  by_contra! hn
  rcases start_eq_zero_or hab x with h₀ | h₀
  · omega
  · exact h _ hn h₀

omit [TopologicalSpace Z] in
/-- The start is the last index with value `b`. -/
theorem start_eq (hab : a ≠ b) (x : Seqs u a b) {n : ℕ} (h : ∀ i > n, x.val i ≠ b)
    (hn : x.val n = b) : start x = n :=
  (start_le hab x h).antisymm (le_csSup (bddAbove_eq hab x) hn)

/-- A box with open sides is open if the later sides avoid `b`. -/
theorem isOpen_box (hab : a ≠ b) {n : ℕ} {O : ℕ → Set Z} (hO : ∀ i, IsOpen (O i))
    (ht : u → Uniform O)
    (hb : ∀ i > n, b ∉ O i) : IsOpen (box n O : Set (Seqs u a b)) := by
  refine isOpen_iff.mpr fun x hx ↦ ?_
  have hs : start x ≤ n := start_le hab x fun i hi he ↦ hb i hi (he ▸ hx i (le_of_lt hi))
  refine ⟨fun i ↦ {z | n ≤ i → z ∈ O i}, fun i ↦ ?_, fun hu ↦ ?_, fun i _ hi ↦ hx i hi,
    fun y hy i hi ↦ hy i (hs.trans hi) hi⟩
  · by_cases hi : n ≤ i
    · simpa [hi] using hO i
    · simp [hi]
  · obtain ⟨U, hU⟩ := ht hu
    refine ⟨U, ?_⟩
    filter_upwards [hU, eventually_ge_atTop n] with i hi hn
    simp [hn, hi]

/-- A box with closed sides is closed if the later sides avoid `b`. -/
theorem isClosed_box (hab : a ≠ b) {n : ℕ} {C : ℕ → Set Z} (hC : ∀ i, IsClosed (C i))
    (hb : ∀ i > n, b ∉ C i) : IsClosed (box n C : Set (Seqs u a b)) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun x hx ↦ ?_)
  obtain ⟨i, hn, hs, hi⟩ : ∃ i ≥ n, start x ≤ i ∧ x.val i ∉ C i := by
    obtain ⟨i, hn, hi⟩ : ∃ i ≥ n, x.val i ∉ C i := by
      by_contra! h
      exact hx h
    by_cases hs : start x ≤ i
    · exact ⟨i, hn, hs, hi⟩
    · have hlt := not_le.mp hs
      rcases start_eq_zero_or hab x with h | h
      · omega
      · exact ⟨start x, hn.trans hlt.le, le_rfl, h.symm ▸ hb _ (lt_of_le_of_lt hn hlt)⟩
  refine ⟨fun j ↦ {z | i = j → z ∉ C i}, fun j ↦ ?_, fun _ ↦ ⟨univ, ?_⟩, ?_,
    fun y hy hy' ↦ hy i hs rfl (hy' i hn)⟩
  · by_cases hj : i = j
    · subst hj
      simpa [compl_def] using (hC i).isOpen_compl
    · simp [hj]
  · filter_upwards [eventually_gt_atTop i] with j hj
    simp [hj.ne]
  · rintro j _ rfl
    exact hi

/-- The space of sequences is regular. -/
theorem regularSpace [T3Space Z] (hab : a ≠ b) : RegularSpace (Seqs u a b) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x W hW ↦ ?_
  obtain ⟨V, hVW, hV, hxV⟩ := mem_nhds_iff.mp hW
  obtain ⟨O, hO, htO, hxO, hOV⟩ := isOpen_iff.mp hV x hxV
  have hex (i : ℕ) : ∃ P : Set Z, IsOpen P ∧ (start x ≤ i → x.val i ∈ P) ∧ closure P ⊆ O i ∧
      (start x < i → b ∉ closure P) := by
    by_cases hi : start x ≤ i
    · have hN : O i ∩ {z | start x < i → z ≠ b} ∈ 𝓝 (x.val i) := by
        refine inter_mem ((hO i).mem_nhds (hxO i hi)) ?_
        by_cases hlt : start x < i
        · simpa [hlt] using isOpen_ne.mem_nhds (ne_of_start_lt hab x hlt)
        · simp [hlt]
      obtain ⟨C, hC, hCc, hCN⟩ := exists_mem_nhds_isClosed_subset hN
      have hcl : closure (interior C) ⊆ C := closure_minimal interior_subset hCc
      exact ⟨interior C, isOpen_interior, fun _ ↦ mem_interior_iff_mem_nhds.mpr hC,
        fun z hz ↦ (hCN (hcl hz)).1, fun h hb ↦ (hCN (hcl hb)).2 h rfl⟩
    · exact ⟨∅, isOpen_empty, fun h ↦ (hi h).elim, by simp, by simp⟩
  obtain ⟨P, hP, htP, hxP, hPO, hPb⟩ : ∃ P : ℕ → Set Z, (∀ i, IsOpen (P i)) ∧ (u → Uniform P) ∧
      (∀ i, start x ≤ i → x.val i ∈ P i) ∧ (∀ i, closure (P i) ⊆ O i) ∧
        ∀ i, start x < i → b ∉ closure (P i) := by
    choose P hP hxP hPO hPb using hex
    by_cases hu : u
    · obtain ⟨U, hU⟩ := htO hu
      obtain ⟨n, hn⟩ := x.property
      obtain ⟨m, hm⟩ := eventually_atTop.mp hU
      let k := max (max n m) (start x + 1)
      have hk (i : ℕ) (hi : ¬ i ≤ k) : start x < k ∧ x.val i = x.val k ∧ O i = O k :=
        ⟨by omega, (hn i (by omega)).trans (hn k (by omega)).symm,
          (hm i (by omega)).trans (hm k (by omega)).symm⟩
      refine ⟨fun i ↦ P (min i k), fun i ↦ hP _, fun _ ↦ ⟨P k, ?_⟩, fun i hi ↦ ?_, fun i ↦ ?_,
        fun i hi ↦ hPb _ (by omega)⟩
      · filter_upwards [eventually_ge_atTop k] with i hi
        rw [min_eq_right hi]
      · beta_reduce
        by_cases h : i ≤ k
        · rw [min_eq_left h]
          exact hxP i hi
        · rw [min_eq_right (by omega), (hk i h).2.1]
          exact hxP k (hk i h).1.le
      · beta_reduce
        by_cases h : i ≤ k
        · rw [min_eq_left h]
          exact hPO i
        · rw [min_eq_right (by omega), (hk i h).2.2]
          exact hPO k
    · exact ⟨P, hP, fun h ↦ (hu h).elim, hxP, hPO, hPb⟩
  refine ⟨box (start x) fun i ↦ closure (P i), mem_of_superset
    ((isOpen_box hab hP htP fun i hi h ↦ hPb i hi (subset_closure h)).mem_nhds hxP)
    fun y hy i hi ↦ subset_closure (hy i hi),
    isClosed_box hab (fun _ ↦ isClosed_closure) hPb, fun y hy ↦ hVW (hOV fun i hi ↦ ?_)⟩
  exact hPO i (hy i hi)

/-- Replace all coordinates from the index `k` on by `a`. -/
def cut (k : ℕ) (v : ℕ → Z) : Seqs u a b :=
  ⟨fun i ↦ if i < k then v i else a, k, fun _ hi ↦ ite_eq_right (not_lt.mpr hi)⟩

omit [TopologicalSpace Z] in
/-- Coordinates before the cut are unchanged. -/
theorem cut_of_lt {k i : ℕ} (h : i < k) (v : ℕ → Z) : (cut k v : Seqs u a b).val i = v i :=
  ite_eq_left h

omit [TopologicalSpace Z] in
/-- Coordinates after the cut are `a`. -/
theorem cut_of_ge {k i : ℕ} (h : k ≤ i) (v : ℕ → Z) : (cut k v : Seqs u a b).val i = a :=
  ite_eq_right (not_lt.mpr h)

omit [TopologicalSpace Z] in
/-- A sequence equal to `a` from the index `k` on is not changed by the cut at `k`. -/
theorem cut_eq {k : ℕ} (x : Seqs u a b) (h : ∀ i ≥ k, x.val i = a) : cut k x.val = x := by
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i < k
  · exact cut_of_lt hi _
  · exact (cut_of_ge (not_lt.mp hi) _).trans (h i (not_lt.mp hi)).symm

/-- Cutting is continuous for the product topology on all sequences. -/
theorem continuous_cut (k : ℕ) : Continuous (cut k : (ℕ → Z) → Seqs u a b) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_mem_nhds.mpr fun v hv ↦ ?_
  obtain ⟨O, hO, -, hvO, hOW⟩ := isOpen_iff.mp hW _ hv
  have hN : ∀ᶠ w : ℕ → Z in 𝓝 v, ∀ i ∈ Iio k, start (cut k v : Seqs u a b) ≤ i → w i ∈ O i := by
    refine (eventually_all_finite (finite_Iio k)).mpr fun i hi ↦ ?_
    by_cases hs : start (cut k v : Seqs u a b) ≤ i
    · have hm := hvO i hs
      rw [cut_of_lt hi] at hm
      filter_upwards [(continuous_apply i).continuousAt.preimage_mem_nhds
        ((hO i).mem_nhds hm)] with w hw _ using hw
    · exact Eventually.of_forall fun _ h ↦ (hs h).elim
  filter_upwards [hN] with w hw
  refine hOW fun i hi ↦ ?_
  by_cases hik : i < k
  · rw [cut_of_lt hik]
    exact hw i hik hi
  · have hm := hvO i hi
    rw [cut_of_ge (not_lt.mp hik)] at hm ⊢
    exact hm

/-- The sequences equal to `a` from the index `k` on. -/
def stage (k : ℕ) : Set (Seqs u a b) := box k fun _ ↦ {a}

/-- The stages are closed. -/
theorem isClosed_stage [T1Space Z] (hab : a ≠ b) (k : ℕ) :
    IsClosed (stage k : Set (Seqs u a b)) :=
  isClosed_box hab (fun _ ↦ isClosed_singleton) fun _ _ h ↦ hab h.symm

omit [TopologicalSpace Z] in
/-- Every sequence lies in some stage. -/
theorem exists_mem_stage (x : Seqs u a b) : ∃ k, x ∈ stage k := x.property

omit [TopologicalSpace Z] in
/-- The stages increase. -/
theorem stage_mono {k l : ℕ} (h : k ≤ l) : (stage k : Set (Seqs u a b)) ⊆ stage l :=
  fun _ hx i hi ↦ hx i (h.trans hi)

/-- No stage contains a nonempty open set if `a` is not isolated. -/
theorem dense_compl_stage [(𝓝[≠] a).NeBot] (k : ℕ) : Dense (stage k : Set (Seqs u a b))ᶜ := by
  refine dense_iff_inter_open.mpr ?_
  rintro W hW ⟨x, hx⟩
  obtain ⟨O, hO, -, hxO, hOW⟩ := isOpen_iff.mp hW x hx
  obtain ⟨n, hn⟩ := x.property
  let m := max (max n k) (start x)
  have ham : a ∈ O m := hn m (by omega) ▸ hxO m (by omega)
  obtain ⟨z, hz, hza⟩ := (frequently_nhdsWithin_iff.mp
    (Eventually.frequently (self_mem_nhdsWithin : {a}ᶜ ∈ 𝓝[≠] a))).and_eventually
      ((hO m).mem_nhds ham) |>.exists
  let y : Seqs u a b := ⟨Function.update x.val m z, m + 1, fun i hi ↦ by
    rw [Function.update_of_ne (by omega)]
    exact hn i (by omega)⟩
  refine ⟨y, hOW fun i hi ↦ ?_, fun hy ↦ hz.1 ?_⟩
  · by_cases him : i = m
    · subst him
      simpa [y] using hza
    · simpa [y, him] using hxO i hi
  · simpa [y] using hy m (by omega)

/-- The space of sequences is not a Baire space. -/
theorem not_baireSpace [T1Space Z] [(𝓝[≠] a).NeBot] (hab : a ≠ b) : ¬ BaireSpace (Seqs u a b) := by
  intro _
  have hd := dense_iInter_of_isOpen_nat
    (fun k ↦ (isClosed_stage (u := u) (a := a) (b := b) hab k).isOpen_compl) dense_compl_stage
  obtain ⟨x, hx⟩ := hd.nonempty_iff.mpr ⟨⟨fun _ ↦ a, 0, fun _ _ ↦ rfl⟩⟩
  obtain ⟨k, hk⟩ := exists_mem_stage x
  exact mem_iInter.mp hx k hk

/-- One step of the tube argument: a closed set of sequences whose cuts at `k` lie in an open set
can be restricted to a neighbourhood of `a` at `k` so that the cuts at `k + 1` lie there as
well. -/
theorem exists_step [T3Space Z] [SeqCompactSpace Z] [(𝓝 a).IsCountablyGenerated] (hab : a ≠ b)
    {W : Set (Seqs False a b)} (hW : IsOpen W) (k : ℕ) {D : Set (ℕ → Z)} (hD : IsClosed D)
    (hDW : ∀ v ∈ D, cut k v ∈ W) : ∃ U : Set Z, IsOpen U ∧ a ∈ U ∧ b ∉ closure U ∧
      ∀ v ∈ D, v k ∈ closure U → cut (k + 1) v ∈ W := by
  obtain ⟨K, hK, hKb⟩ := (closed_nhds_basis a).exists_antitone_subbasis
  by_contra! h
  have hev : ∀ᶠ m in atTop, K m ⊆ {b}ᶜ :=
    hKb.eventually_subset (isOpen_compl_singleton.mem_nhds hab)
  have hv (m : ℕ) : ∃ v ∈ D, (K m ⊆ {b}ᶜ → v k ∈ K m) ∧ (K m ⊆ {b}ᶜ → cut (k + 1) v ∉ W) := by
    have hcl : closure (interior (K m)) ⊆ K m := closure_minimal interior_subset (hK m).2
    by_cases hm : K m ⊆ {b}ᶜ
    · obtain ⟨v, hvD, hvk, hvW⟩ := h (interior (K m)) isOpen_interior
        (mem_interior_iff_mem_nhds.mpr (hK m).1) fun hb ↦ hm (hcl hb) rfl
      exact ⟨v, hvD, fun _ ↦ hcl hvk, fun _ ↦ hvW⟩
    · obtain ⟨M, hM⟩ := hev.exists
      have hcl' : closure (interior (K M)) ⊆ K M := closure_minimal interior_subset (hK M).2
      obtain ⟨v, hvD, -⟩ := h (interior (K M)) isOpen_interior
        (mem_interior_iff_mem_nhds.mpr (hK M).1) fun hb ↦ hM (hcl' hb) rfl
      exact ⟨v, hvD, fun h ↦ (hm h).elim, fun h ↦ (hm h).elim⟩
  choose v hvD hvK hvW using hv
  obtain ⟨w, φ, hφ, hw⟩ := SeqCompactSpace.tendsto_subseq v
  have hwD : w ∈ D := hD.mem_of_tendsto hw (Eventually.of_forall fun _ ↦ hvD _)
  have hφt := hφ.tendsto_atTop
  have hwk : w k = a := by
    refine tendsto_nhds_unique ((tendsto_pi_nhds.mp hw) k) ?_
    refine hKb.toHasBasis.tendsto_right_iff.mpr fun m _ ↦ ?_
    filter_upwards [hφt.eventually hev, hφt.eventually_ge_atTop m] with n hn hmn
    exact hKb.antitone hmn (hvK _ hn)
  have hcut : (cut (k + 1) w : Seqs False a b) = cut k w := by
    refine Subtype.ext (funext fun i ↦ ?_)
    rcases lt_trichotomy i k with hi | rfl | hi
    · rw [cut_of_lt hi, cut_of_lt (by omega)]
    · rw [cut_of_ge le_rfl, cut_of_lt (by omega), hwk]
    · rw [cut_of_ge hi.le, cut_of_ge (by omega)]
  have hmem : cut (k + 1) w ∈ W := hcut ▸ hDW w hwD
  have hlim := ((continuous_cut (u := False) (a := a) (b := b) (k + 1)).tendsto w).comp hw
  obtain ⟨n, hn, hn'⟩ := ((hlim.eventually (hW.mem_nhds hmem)).and (hφt.eventually hev)).exists
  exact hvW _ hn' hn

/-- Every open set containing a stage contains the closure of an open set containing it. -/
theorem exists_isOpen_closure_subset [T3Space Z] [SeqCompactSpace Z]
    [(𝓝 a).IsCountablyGenerated] (hab : a ≠ b) {W : Set (Seqs False a b)} (hW : IsOpen W) (k : ℕ)
    (hk : stage k ⊆ W) : ∃ N, IsOpen N ∧ stage k ⊆ N ∧ closure N ⊆ W := by
  let S (j : ℕ) := {D : Set (ℕ → Z) // IsClosed D ∧ ∀ v ∈ D, cut (k + j) v ∈ W}
  choose U hU haU hbU hUW using fun (j : ℕ) (D : S j) ↦
    exists_step hab hW (k + j) D.property.1 D.property.2
  let next (j : ℕ) (D : S j) : S (j + 1) := ⟨D.val ∩ {v | v (k + j) ∈ closure (U j D)},
    D.property.1.inter (isClosed_closure.preimage (continuous_apply _)),
    fun v hv ↦ hUW j D v hv.1 hv.2⟩
  let D₀ : S 0 := ⟨univ, isClosed_univ, fun v _ ↦ hk fun i hi ↦ cut_of_ge hi v⟩
  let D : (j : ℕ) → S j := fun j ↦ Nat.rec D₀ next j
  let P : ℕ → Set Z := fun i ↦ U (i - k) (D (i - k))
  refine ⟨box k P, isOpen_box hab (fun _ ↦ hU _ _) False.elim
      (fun i _ h ↦ hbU _ _ (subset_closure h)),
    fun x hx i hi ↦ (show x.val i = a from hx i hi).symm ▸ haU _ _, ?_⟩
  have hPc : closure (box k P : Set (Seqs False a b)) ⊆ box k fun i ↦ closure (P i) :=
    closure_minimal (fun x hx i hi ↦ subset_closure (hx i hi))
      (isClosed_box hab (fun _ ↦ isClosed_closure) fun _ _ ↦ hbU _ _)
  refine hPc.trans fun x hx ↦ ?_
  have hD (j : ℕ) : x.val ∈ (D j).val := by
    induction j with
    | zero => exact mem_univ _
    | succ j ih =>
      refine ⟨ih, ?_⟩
      have h : x.val (k + j) ∈ closure (U (k + j - k) (D (k + j - k))) :=
        hx (k + j) (Nat.le_add_right k j)
      rw [Nat.add_sub_cancel_left] at h
      exact h
  obtain ⟨n, hn⟩ := x.property
  have := (D n).property.2 _ (hD n)
  rwa [cut_eq x fun i hi ↦ hn i (by omega)] at this

/-- Countably many open sets covering the space have finite subfamilies covering each stage. -/
theorem exists_stage_subset [SeqCompactSpace Z] {U : ℕ → Set (Seqs False a b)}
    (hU : ∀ n, IsOpen (U n)) (hc : ⋃ n, U n = univ) (k : ℕ) :
    ∃ m, k ≤ m ∧ stage k ⊆ ⋃ i < m, U i := by
  by_contra! h
  choose x hx hxU using fun j ↦ not_subset.mp (h (k + j) (Nat.le_add_right k j))
  obtain ⟨w, φ, hφ, hw⟩ := SeqCompactSpace.tendsto_subseq fun j ↦ (x j).val
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (cut k w : Seqs False a b))
  have hlim := ((continuous_cut (u := False) (a := a) (b := b) k).tendsto w).comp hw
  obtain ⟨n, hn, hin⟩ := ((hlim.eventually ((hU i).mem_nhds hi)).and
    (hφ.tendsto_atTop.eventually_gt_atTop i)).exists
  have hn' : x (φ n) ∈ U i := cut_eq (x (φ n)) (hx (φ n)) ▸ hn
  exact hxU (φ n) (mem_iUnion₂.mpr ⟨i, by omega, hn'⟩)

/-- The space of sequences is countably paracompact. -/
theorem countablyParacompactSpace [T3Space Z] [SeqCompactSpace Z] [(𝓝 a).IsCountablyGenerated]
    (hab : a ≠ b) : CountablyParacompactSpace (Seqs False a b) := by
  refine ⟨fun 𝒰 h𝒰 hO hc ↦ ?_⟩
  let x₀ : Seqs False a b := ⟨fun _ ↦ a, 0, fun _ _ ↦ rfl⟩
  obtain ⟨A, hA, -⟩ : x₀ ∈ ⋃₀ 𝒰 := hc.symm ▸ mem_univ x₀
  obtain ⟨U, rfl⟩ := h𝒰.exists_eq_range ⟨A, hA⟩
  have hUo (n : ℕ) : IsOpen (U n) := hO _ (mem_range_self n)
  rw [sUnion_range] at hc
  choose m hkm hm using exists_stage_subset hUo hc
  choose N hN hkN hNU using fun k ↦ exists_isOpen_closure_subset hab
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ : i < m k ↦ hUo i) k (hm k)
  let V : ℕ → Set (Seqs False a b) := fun n ↦ U n \ ⋃ k ∈ {k | m k ≤ n}, closure (N k)
  have hfin (n : ℕ) : {k | m k ≤ n}.Finite :=
    (finite_Iic n).subset fun k hk ↦ (hkm k).trans hk
  have hV (n : ℕ) : IsOpen (V n) :=
    (hUo n).sdiff ((hfin n).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  refine ⟨range V, forall_mem_range.mpr hV, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : ∃ n, x ∈ U n := mem_iUnion.mp (hc.symm ▸ mem_univ x)
    classical
    refine ⟨_, mem_range_self (Nat.find hx), Nat.find_spec hx, fun h ↦ ?_⟩
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp h
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hNU k hxk)
    exact Nat.find_min hx (lt_of_lt_of_le hi hk) hxi
  · refine LocallyFinite.on_range (f := V) fun x ↦ ?_
    obtain ⟨k, hk⟩ := exists_mem_stage x
    refine ⟨N k, (hN k).mem_nhds (hkN k hk), (finite_Iio (m k)).subset fun n hn ↦ ?_⟩
    obtain ⟨y, hyV, hyN⟩ := hn
    by_contra h
    have hk' : m k ≤ n := not_lt.mp h
    exact hyV.2 (mem_iUnion₂.mpr ⟨k, hk', subset_closure hyN⟩)
  · rintro _ ⟨n, rfl⟩
    exact ⟨U n, mem_range_self n, sdiff_subset⟩

/-- Coordinates before the start are irrelevant to the topology. -/
theorem inseparable_of_eq {x y : Seqs u a b} (hs : start x = start y)
    (h : ∀ i ≥ start x, x.val i = y.val i) : Inseparable x y := by
  refine inseparable_iff_forall_isOpen.mpr fun W hW ↦ ⟨fun hx ↦ ?_, fun hy ↦ ?_⟩
  · obtain ⟨O, -, -, hxO, hOW⟩ := isOpen_iff.mp hW x hx
    exact hOW fun i hi ↦ h i hi ▸ hxO i hi
  · obtain ⟨O, -, -, hyO, hOW⟩ := isOpen_iff.mp hW y hy
    exact hOW fun i hi ↦ h i (hs ▸ hi) ▸ hyO i hi

/-- The space of sequences is strongly connected if continuous real functions on `Z` do not
separate `a` from `b`. -/
theorem stronglyConnectedSpace (hab : a ≠ b) (hf : ∀ f : Z → ℝ, Continuous f → f a = f b) :
    StronglyConnectedSpace (Seqs u a b) := by
  refine ⟨fun f ↦ ?_⟩
  let p (n : ℕ) (v : ℕ → Z) (z : Z) : Seqs u a b := cut (n + 1) (Function.update v n z)
  have hp (n : ℕ) (v : ℕ → Z) : Continuous (p n v) :=
    (continuous_cut (n + 1)).comp (continuous_const.update n continuous_id)
  have hpn (n : ℕ) (v : ℕ → Z) (z : Z) : (p n v z).val n = z :=
    (cut_of_lt (Nat.lt_succ_self n) _).trans (Function.update_self n z v)
  have hpg (n : ℕ) (v : ℕ → Z) (z : Z) (i : ℕ) (hi : n < i) : (p n v z).val i = a :=
    cut_of_ge hi _
  have hpa (n : ℕ) (x : Seqs u a b) (hx : x ∈ stage n) : p n x.val a = x := by
    have hu : Function.update x.val n a = x.val :=
      Function.update_eq_self_iff.mpr (hx n le_rfl).symm
    change cut (n + 1) (Function.update x.val n a) = x
    rw [hu]
    exact cut_eq x fun i hi ↦ hx i (by omega)
  have hps (n : ℕ) (v : ℕ → Z) : start (p n v b) = n :=
    start_eq hab _ (fun i hi ↦ (hpg n v b i hi).symm ▸ hab) (hpn n v b)
  have key (n : ℕ) (x y : Seqs u a b) (hx : x ∈ stage n) (hy : y ∈ stage n) : f x = f y := by
    have hi : Inseparable (p n x.val b) (p n y.val b) := by
      refine inseparable_of_eq ((hps n _).trans (hps n _).symm) fun i hi ↦ ?_
      rw [hps] at hi
      rcases hi.eq_or_lt with rfl | hi
      · rw [hpn, hpn]
      · rw [hpg n _ _ i hi, hpg n _ _ i hi]
    have h₁ := hf _ (f.continuous.comp (hp n x.val))
    have h₂ := hf _ (f.continuous.comp (hp n y.val))
    simp only [Function.comp_apply, hpa n x hx, hpa n y hy] at h₁ h₂
    rw [h₁, h₂]
    exact (hi.map f.continuous).eq
  intro x y
  obtain ⟨k, hk⟩ := exists_mem_stage x
  obtain ⟨l, hl⟩ := exists_mem_stage y
  exact key (max k l) x y (stage_mono (le_max_left k l) hk) (stage_mono (le_max_right k l) hl)

/-! ### The corkscrew -/

open RegularNotCompletelyRegular.SquareCorkscrew TopologyByExample.DoubleJones

/-- The upper end of the corkscrew has a countable neighbourhood basis. -/
instance isCountablyGenerated_nhds_pos : (𝓝 (Space.pos : Corkscrew)).IsCountablyGenerated := by
  have hfib : gluing.quotient ⁻¹' {(Space.pos : Corkscrew)} = {Raw.pos} := by
    ext z
    rcases z with _ | _ | ⟨n, y⟩ <;> simp [Data.quotient, Data.chart]
  have hc := gluing.isClosedMap.comap_nhds_eq gluing.isQuotientMap.continuous
    (Space.pos : Corkscrew)
  rw [hfib, nhdsSet_singleton] at hc
  have := (RegularNotCompletelyRegular.DoubleJones.hasBasis_nhds_pos
    (Y := Plank)).isCountablyGenerated
  rw [← map_comap_of_surjective gluing.surjective_quotient (𝓝 (Space.pos : Corkscrew)), hc]
  infer_instance

/-- The upper end of the corkscrew is not isolated. -/
instance neBot_nhdsNE_pos : (𝓝[≠] (Space.pos : Corkscrew)).NeBot := by
  have ht := gluing.tendsto_pos fun _ ↦ Plank.top ⊥
  exact (tendsto_nhdsWithin_iff.mpr ⟨ht, Eventually.of_forall fun n h ↦ by
    simp [Data.chart] at h⟩).neBot

/-- The Kolmogorov quotient of the space of sequences in the corkscrew that are eventually its
upper end. -/
abbrev CorkscrewSeqs : Type :=
  SeparationQuotient (Seqs False (Space.pos : Corkscrew) (Space.neg : Corkscrew))

private theorem pos_ne_neg : (Space.pos : Corkscrew) ≠ Space.neg := by simp

instance : T3Space CorkscrewSeqs :=
  have := regularSpace (u := False) pos_ne_neg
  inferInstance

instance : CountablyParacompactSpace CorkscrewSeqs :=
  KolmogorovQuotient.countablyParacompactSpace_iff.mpr (countablyParacompactSpace pos_ne_neg)

instance : StronglyConnectedSpace CorkscrewSeqs :=
  KolmogorovQuotient.stronglyConnectedSpace_iff.mpr
    (stronglyConnectedSpace pos_ne_neg fun _ hf ↦ (ideal_values_eq hf).symm)

instance : PseudocompactSpace CorkscrewSeqs where
  bddAbove_and_bddBelow_range f := by
    have h (x : CorkscrewSeqs) : f x = f (SeparationQuotient.mk ⟨fun _ ↦ .pos, 0, fun _ _ ↦ rfl⟩) :=
      StronglyConnectedSpace.apply_eq_apply f _ _
    exact ⟨⟨_, forall_mem_range.mpr fun x ↦ (h x).le⟩, ⟨_, forall_mem_range.mpr fun x ↦ (h x).ge⟩⟩

/-- The space of corkscrew sequences is not a Baire space. -/
theorem not_baireSpace_corkscrewSeqs : ¬ BaireSpace CorkscrewSeqs := fun h ↦
  not_baireSpace pos_ne_neg (KolmogorovQuotient.baireSpace_iff.mp h)

/-- A regular, countably paracompact, pseudocompact space need not be a Baire space, even if it is
also Hausdorff and strongly connected. -/
theorem exists_t3_countablyParacompact_pseudocompact_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), T3Space X ∧ CountablyParacompactSpace X ∧
      PseudocompactSpace X ∧ StronglyConnectedSpace X ∧ ¬ BaireSpace X :=
  ⟨CorkscrewSeqs, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    not_baireSpace_corkscrewSeqs⟩

end TopologyByExample.OpenProblems.Solutions.CorkscrewSequences
