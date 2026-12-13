/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A noncompact pseudocompact space with a point-countable base

For the question recorded as C30 by Pearl see W. Stephen Watson,
*A pseudocompact meta-Lindelöf space which is not compact*, Topology Appl. 20
(1985), 237–243. We give a separate construction by finite sets.
A block codes a pointwise convergent sequence of finite
sets of older coordinates. Its point has the limiting support and its own private
sequence of markers. We add a block only if no old support is contained in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0535

/-- A tree coding a sequence of finite sets of earlier coordinates, with a tag to
distinguish infinitely many trees encoding the empty sequence of sets. -/
inductive Block where
  /-- The children at each index are listed with their marker numbers. -/
  | node (tag : ℕ) (d : ℕ → List (Block × ℕ))

/-- Each block supplies a countable set of markers. -/
abbrev Vertex := Block × ℕ

open Classical in
/-- Decode the finite sets stored at the root. -/
def row : Block → ℕ → Finset Vertex
  | .node _ d, n => (d n).toFinset

/-- Encode a sequence with a chosen tag. -/
def code (t : ℕ) (d : ℕ → Finset Vertex) : Block :=
  .node t fun n => (d n).toList

@[simp]
theorem row_code (t : ℕ) (d : ℕ → Finset Vertex) : row (code t d) = d := by
  classical
  funext n
  exact Finset.toList_toFinset (d n)

/-- Direct precedence between blocks. -/
def Earlier (a b : Block) : Prop := ∃ n i, (a, i) ∈ row b n

theorem earlier_wf : WellFounded Earlier := by
  classical
  refine ⟨Block.rec (motive_1 := Acc Earlier)
    (motive_2 := fun l => ∀ v ∈ l, Acc Earlier v.1)
    (motive_3 := fun v => Acc Earlier v.1) ?_ ?_ ?_ ?_⟩
  · intro t d ih
    refine Acc.intro _ ?_
    rintro a ⟨n, i, hi⟩
    exact ih n (a, i) (List.mem_toFinset.mp hi)
  · simp
  · intro v l hv hl w hw
    rcases List.mem_cons.mp hw with rfl | hw
    · exact hv
    · exact hl _ hw
  · exact fun _ _ ih => ih

/-- The old markers eventually present, and all markers of the block itself. -/
def support (b : Block) : Set Vertex :=
  {v | v.1 = b ∨ ∀ᶠ n in atTop, v ∈ row b n}

theorem marker_mem (b : Block) (i : ℕ) : (b, i) ∈ support b := Or.inl rfl

theorem support_countable (b : Block) : (support b).Countable := by
  have h := (countable_range (fun i : ℕ => (b, i))).union
    (countable_iUnion fun n => (row b n).finite_toSet.countable)
  apply h.mono
  rintro ⟨a, i⟩ (ha | ha)
  · exact Or.inl ⟨i, Prod.ext ha.symm rfl⟩
  · exact Or.inr (mem_iUnion.mpr ha.exists)

/-- Every coordinate has a limiting truth value. -/
def Stable (d : ℕ → Finset Vertex) : Prop :=
  ∀ v, (∀ᶠ n in atTop, v ∈ d n) ∨ (∀ᶠ n in atTop, v ∉ d n)

/-- A sequence needs a new block if it fails to capture any existing support. -/
def Fresh (d : ℕ → Finset Vertex) : Prop :=
  ∀ b, ∃ v ∈ support b, ∀ᶠ n in atTop, v ∉ d n

/-- A face at block `b` uses one row and markers through the index of that row. -/
inductive Face : Finset Vertex → Prop where
  /-- The empty set is the initial face. -/
  | empty : Face ∅
  /-- Old coordinates come from a single row and all new indices are bounded. -/
  | step (b : Block) (hs : Stable (row b)) (hf : Fresh (row b))
      (hd : ∀ n, Face (row b n)) (n : ℕ) (F : Finset Vertex)
      (h : ∀ v ∈ F, v ∈ row b n ∨ v.1 = b ∧ v.2 ≤ n) : Face F

/-- Points of the space are the blocks with stable fresh sequences of faces. -/
def Valid (b : Block) : Prop :=
  Stable (row b) ∧ Fresh (row b) ∧ ∀ n, Face (row b n)

/-- The space of points. -/
abbrev Point := {b : Block // Valid b}

/-- The positive cylinder of a finite set of coordinates. -/
def cylinder (F : Finset Vertex) : Set Point := {x | ↑F ⊆ support x.val}

theorem eventually_row {b : Block} {A : Finset Vertex}
    (hA : ↑A ⊆ support b) :
    ∀ᶠ n in atTop, ∀ v ∈ A, v ∈ row b n ∨ v.1 = b ∧ v.2 ≤ n := by
  apply (A.eventually_all).mpr
  intro v hv
  rcases hA hv with h | h
  · exact (eventually_ge_atTop v.2).mono fun _ hn => Or.inr ⟨h, hn⟩
  · exact h.mono fun _ hn => Or.inl hn

theorem face_of_mem {x : Point} {A : Finset Vertex} (h : x ∈ cylinder A) : Face A := by
  obtain ⟨n, hn⟩ := (eventually_row (b := x.val) h).exists
  exact .step x.val x.property.1 x.property.2.1 x.property.2.2 n A hn

theorem Face.valid {F : Finset Vertex} (h : Face F) : ∀ v ∈ F, Valid v.1 := by
  induction h with
  | empty => simp
  | step b hs hf hd n _ h ih =>
    intro v hv
    rcases h v hv with h' | ⟨h', -⟩
    · exact ih n v h'
    · rw [h']
      exact ⟨hs, hf, hd⟩

theorem fresh_const (F : Finset Vertex) : Fresh (fun _ => F) := by
  classical
  intro b
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset (F.image Prod.snd)
  exact ⟨(b, i), marker_mem b i, Eventually.of_forall fun _ hv =>
    hi (Finset.mem_image_of_mem Prod.snd hv)⟩

/-- A point whose old coordinates are exactly a prescribed face. -/
def constantPoint (t : ℕ) (F : Finset Vertex) (hF : Face F) : Point :=
  ⟨code t (fun _ => F), by
    rw [Valid, row_code]
    refine ⟨?_, fresh_const F, fun _ => hF⟩
    intro v
    by_cases h : v ∈ F
    · exact Or.inl (Eventually.of_forall fun _ => h)
    · exact Or.inr (Eventually.of_forall fun _ => h)⟩

theorem Face.realize {F : Finset Vertex} (hF : Face F) : (cylinder F).Nonempty := by
  refine ⟨constantPoint 0 F hF, ?_⟩
  intro v hv
  right
  simp only [constantPoint, row_code]
  exact Eventually.of_forall fun _ => hv


/-! ### Finite witnesses to exclusion -/

/-- Two coordinates of any old support never occur together in a fresh sequence. -/
theorem Fresh.witness {d : ℕ → Finset Vertex} (hd : Fresh d) (b : Block) :
    ∃ w ∈ support b, ∃ j, ∀ n, w ∈ d n → (b, j) ∉ d n := by
  classical
  obtain ⟨w, hw, hw'⟩ := hd b
  obtain ⟨m, hm⟩ := eventually_atTop.mp hw'
  let H := (Finset.range m).biUnion d
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (H.image Prod.snd)
  refine ⟨w, hw, j, ?_⟩
  intro n hn hnj
  have hnm : n < m := lt_of_not_ge fun h => hm n h hn
  exact hj (Finset.mem_image_of_mem Prod.snd
    (Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr hnm, hnj⟩ : (b, j) ∈ H))

theorem predecessor_ne {a b : Block} {n i : ℕ} (h : (b, i) ∈ row a n) {w : Vertex}
    (hw : w ∈ support b) (hne : b ≠ a) : w.1 ≠ a := by
  intro he
  rcases hw with hw | hw
  · exact hne (hw.symm.trans he)
  obtain ⟨m, hm⟩ := hw.exists
  have hab : Earlier a b := by
    rw [← he]
    exact ⟨m, w.2, hm⟩
  exact earlier_wf.asymm.asymm _ _ hab ⟨n, i, h⟩

/-- A face containing both sufficiently late markers of `b` and the witness `w`
cannot contain the unwanted vertex `v`. -/
theorem Face.exclude {b : Block} {v w : Vertex} {k j : ℕ}
    (hv : v.1 ≠ b) (hk : ∀ n ≥ k, v ∉ row b n)
    (hw : w ∈ support b) (hj : ∀ n, w ∈ row v.1 n → (b, j) ∉ row v.1 n)
    {F : Finset Vertex} (hF : Face F) :
    (b, k) ∈ F → (b, j) ∈ F → w ∈ F → v ∉ F := by
  induction hF with
  | empty => simp
  | step a _ _ _ n _ h ih =>
    intro hbk hbj hfw hfv
    by_cases hba : b = a
    · subst a
      have hm : k ≤ n := by
        rcases h _ hbk with hr | hnew
        · exact False.elim (earlier_wf.irrefl.irrefl b ⟨n, k, hr⟩)
        · exact hnew.2
      exact hk n hm ((h _ hfv).resolve_right fun ht => hv ht.1)
    have hbkr := (h _ hbk).resolve_right fun ht => hba ht.1
    have hbjr := (h _ hbj).resolve_right fun ht => hba ht.1
    have hwr := (h _ hfw).resolve_right fun ht => predecessor_ne hbkr hw hba ht.1
    rcases h _ hfv with hr | ⟨ha, -⟩
    · exact ih n hbkr hbjr hwr hr
    · subst a
      exact hj n hwr hbjr

/-- Every missing coordinate can be excluded using finitely many positive coordinates. -/
theorem exists_guard (x : Point) (v : Vertex) (h : v ∉ support x.val) :
    ∃ A : Finset Vertex, x ∈ cylinder A ∧ ∀ y ∈ cylinder A, v ∉ support y.val := by
  classical
  by_cases hf : Fresh (row v.1)
  · obtain ⟨w, hw, j, hj⟩ := hf.witness x.val
    have hn : ∀ᶠ n in atTop, v ∉ row x.val n :=
      (x.property.1 v).resolve_left fun he => h (Or.inr he)
    obtain ⟨k, hk⟩ := eventually_atTop.mp hn
    let A : Finset Vertex := {(x.val, k), (x.val, j), w}
    refine ⟨A, ?_, ?_⟩
    · intro z hz
      simp only [A, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl
      · exact marker_mem _ _
      · exact marker_mem _ _
      · exact hw
    · intro y hy hv
      have hm : y ∈ cylinder (insert v A) := by
        intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hv
        · exact hy hz
      exact (face_of_mem hm).exclude (fun he => h (Or.inl he)) hk hw hj
        (by simp [A]) (by simp [A]) (by simp [A]) (by simp)
  · refine ⟨∅, by simp [cylinder], ?_⟩
    intro y _ hy
    have hm : y ∈ cylinder {v} := by simpa [cylinder] using hy
    exact hf ((face_of_mem hm).valid v (by simp)).2.1

/-! ### The topology and separation -/

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ F, x ∈ cylinder F ∧ cylinder F ⊆ U
  isOpen_univ _ _ := ⟨∅, by simp [cylinder], subset_univ _⟩
  isOpen_inter _ _ hU hV x hx := by
    classical
    obtain ⟨F, hxF, hF⟩ := hU x hx.1
    obtain ⟨G, hxG, hG⟩ := hV x hx.2
    refine ⟨F ∪ G, ?_, ?_⟩
    · change ↑(F ∪ G) ⊆ support x.val
      rw [Finset.coe_union]
      exact union_subset hxF hxG
    · intro y hy
      change ↑(F ∪ G) ⊆ support y.val at hy
      rw [Finset.coe_union] at hy
      exact ⟨hF ((subset_union_left.trans hy) : y ∈ cylinder F),
        hG ((subset_union_right.trans hy) : y ∈ cylinder G)⟩
  isOpen_sUnion _ hU x hx := by
    obtain ⟨U, hU', hx'⟩ := mem_sUnion.mp hx
    obtain ⟨F, hxF, hF⟩ := hU U hU' x hx'
    exact ⟨F, hxF, hF.trans (subset_sUnion_of_mem hU')⟩

theorem isOpen_cylinder (F : Finset Vertex) : IsOpen (cylinder F) :=
  fun _ hx => ⟨F, hx, Subset.rfl⟩

theorem isClisOpen_cylinder (F : Finset Vertex) : IsClopen (cylinder F) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_cylinder F⟩
  intro x hx
  obtain ⟨v, hv, hv'⟩ := Set.not_subset.mp (show ¬ ↑F ⊆ support x.val from hx)
  obtain ⟨A, hA, ha⟩ := exists_guard x v hv'
  exact ⟨A, hA, fun y hy h => ha y hy (h hv)⟩

instance : T1Space Point := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨v, hv, he⟩ := y.property.2.1 x.val
  have hne : x.val ≠ y.val := fun h => hxy (Subtype.ext h)
  have h : ¬ support x.val ⊆ support y.val := by
    intro hsub
    have hm := (show x.val = y.val ∨ ∀ᶠ n in atTop, (x.val, 0) ∈ row y.val n from
      hsub (marker_mem _ 0)).resolve_left hne
    obtain ⟨n, hn⟩ := hm.exists
    rcases hsub hv with h | h
    · exact predecessor_ne hn hv hne h
    · obtain ⟨m, hm, hm'⟩ := (h.and he).exists
      exact hm' hm
  obtain ⟨z, hz, hz'⟩ := not_subset.mp h
  exact ⟨cylinder {z}, isOpen_cylinder _, by simpa [cylinder] using hz,
    by simpa [cylinder] using hz'⟩

instance : CompletelyRegularSpace Point where
  completely_regular x K hK hx := by
    classical
    obtain ⟨F, hxF, hF⟩ := hK.isOpen_compl x hx
    refine ⟨(cylinder F).piecewise (fun _ => 0) (fun _ => 1), ?_, ?_, ?_⟩
    · apply continuous_piecewise _ continuousOn_const continuousOn_const
      simp [(isClisOpen_cylinder F).frontier_eq]
    · simp [hxF]
    · intro y hy
      have hn : y ∉ cylinder F := fun h => hF h hy
      simp [hn]


/-! ### Point-countability and noncompactness -/

theorem point_countable : IsPointCountable cylinder := by
  classical
  intro x
  let S := support x.val
  let : Countable S := (support_countable _).to_subtype
  let g : Finset S → Finset Vertex := Finset.map (Embedding.subtype (· ∈ S))
  apply (countable_range g).mono
  intro F hF
  refine ⟨F.subtype (· ∈ S), ?_⟩
  unfold g
  rw [Finset.subtype_map]
  exact Finset.filter_true_of_mem fun _ hv => hF hv

theorem isMetaLindelof : IsMetaLindelof Point := by
  intro 𝒰 h𝒰 hcover
  let I := {F : Finset Vertex // ∃ U ∈ 𝒰, cylinder F ⊆ U}
  refine ⟨I, fun i => cylinder i.val, ?_, fun i => ⟨isOpen_cylinder _, i.property⟩, ?_⟩
  · intro x
    exact (point_countable x).preimage (Subtype.val_injective (p := fun F =>
      ∃ U ∈ 𝒰, cylinder F ⊆ U))
  · apply eq_univ_of_forall
    intro x
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hcover.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
    obtain ⟨F, hxF, hFU⟩ := h𝒰 U hU x hx
    exact mem_iUnion.mpr ⟨⟨F, U, hU, hFU⟩, hxF⟩

/-- The tag distinguishes points with pairwise disjoint supports. -/
def tag : Block → ℕ
  | .node t _ => t

theorem not_compactSpace : ¬ CompactSpace Point := by
  intro h
  let U (v : Vertex) := cylinder {v}
  have hU : (univ : Set Point) ⊆ ⋃ v, U v := by
    intro x _
    exact mem_iUnion.mpr ⟨(x.val, 0), by simpa [U, cylinder] using marker_mem x.val 0⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover U (fun _ => isOpen_cylinder _) hU
  obtain ⟨t, ht⟩ := Infinite.exists_notMem_finset (F.image fun v => tag v.1)
  let x := constantPoint t ∅ .empty
  obtain ⟨v, hv, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
  have hmem : v ∈ support x.val := by simpa [U, cylinder] using hx
  rcases hmem with he | he
  · exact ht (Finset.mem_image.mpr ⟨v, hv, congrArg tag he⟩)
  · obtain ⟨n, hn⟩ := he.exists
    simp [x, constantPoint] at hn

/-! ### Pseudocompactness -/

/-- A sequence of finite sets has a subsequence with stabilizing membership. -/
theorem stable_subseq (d : ℕ → Finset Vertex) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Stable (d ∘ φ) := by
  classical
  let S := ⋃ n, (↑(d n) : Set Vertex)
  let : Countable S :=
    (countable_iUnion fun n => (d n).finite_toSet.countable).to_subtype
  let f (n : ℕ) (v : S) : Bool := decide (v.val ∈ d n)
  obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq f
  refine ⟨φ, hφ, ?_⟩
  intro v
  by_cases hv : v ∈ S
  · let w : S := ⟨v, hv⟩
    have he : ∀ᶠ n in atTop, (f ∘ φ) n w = a w :=
      (tendsto_pi_nhds.mp ha w).eventually
        ((isOpen_discrete {a w}).mem_nhds (mem_singleton _))
    cases e : a w with
    | false => right; simpa [e, f, w, Function.comp_def] using he
    | true => left; simpa [e, f, w, Function.comp_def] using he
  · exact Or.inr (Eventually.of_forall fun n hn => hv (mem_iUnion.mpr ⟨φ n, hn⟩))

/-- A stable sequence of faces clusters at a point in the sense of the positive cylinders. -/
theorem cluster_point {d : ℕ → Finset Vertex} (hs : Stable d) (hd : ∀ n, Face (d n)) :
    ∃ x : Point, ∀ A, x ∈ cylinder A →
      ∀ᶠ n in atTop, (cylinder A ∩ cylinder (d n)).Nonempty := by
  classical
  by_cases hf : Fresh d
  · let b := code 0 d
    have hb : Valid b := by
      rw [Valid, show row b = d from row_code 0 d]
      exact ⟨hs, hf, hd⟩
    refine ⟨⟨b, hb⟩, ?_⟩
    intro A hA
    filter_upwards [eventually_row (b := b) hA] with n hn
    have hF : Face (A ∪ d n) := by
      apply Face.step b hb.1 hb.2.1 hb.2.2 n
      intro v hv
      rcases Finset.mem_union.mp hv with h | h
      · exact hn v h
      · left
        rwa [show row b = d from row_code 0 d]
    obtain ⟨y, hy⟩ := hF.realize
    change ↑(A ∪ d n) ⊆ support y.val at hy
    rw [Finset.coe_union] at hy
    exact ⟨y, subset_union_left.trans hy, subset_union_right.trans hy⟩
  · have hex : ∃ b, ∀ v ∈ support b, ∀ᶠ n in atTop, v ∈ d n := by
      by_contra! h
      apply hf
      intro b
      obtain ⟨v, hv, he⟩ := h b
      exact ⟨v, hv, (hs v).resolve_left fun h => he (h.mono fun _ hi hni => hni hi)⟩
    obtain ⟨b, hb⟩ := hex
    obtain ⟨n, hn⟩ := (hb _ (marker_mem b 0)).exists
    refine ⟨⟨b, (hd n).valid _ hn⟩, ?_⟩
    intro A hA
    have he : ∀ᶠ m in atTop, ∀ v ∈ A, v ∈ d m :=
      (A.eventually_all).mpr fun v hv => hb v (hA hv)
    filter_upwards [he] with m hm
    obtain ⟨y, hy⟩ := (hd m).realize
    exact ⟨y, fun v hv => hy (hm v hv), hy⟩

theorem bounded_above (f : Point → ℝ) (hf : Continuous f) : BddAbove (range f) := by
  by_contra h
  have hex (n : ℕ) : ∃ F, Face F ∧ cylinder F ⊆ {x | (n : ℝ) < f x} := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp h n
    obtain ⟨F, hxF, hF⟩ := (isOpen_lt continuous_const hf) x hx
    exact ⟨F, face_of_mem hxF, hF⟩
  choose d hd hbound using hex
  obtain ⟨φ, hφ, hs⟩ := stable_subseq d
  obtain ⟨x, hx⟩ := cluster_point hs (fun n => hd (φ n))
  obtain ⟨m, hm⟩ := exists_nat_gt (f x)
  obtain ⟨A, hxA, hA⟩ := (isOpen_lt hf continuous_const) x hm
  obtain ⟨n, hmn, y, hy, hy'⟩ := ((eventually_ge_atTop m).and (hx A hxA)).exists
  have hle : (m : ℝ) ≤ φ n := Nat.cast_le.mpr (hmn.trans (hφ.id_le n))
  exact (not_lt_of_ge hle) (lt_trans (hbound _ hy') (hA hy))

instance : PseudocompactSpace Point where
  bddAbove_and_bddBelow_range f := by
    refine ⟨bounded_above _ f.continuous, ?_⟩
    obtain ⟨a, ha⟩ := bounded_above _ f.continuous.neg
    refine ⟨-a, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact neg_le.mp (ha (mem_range_self x))

/-- The Tychonoff example answers Watson's question, Pearl C30, in ZFC. -/
theorem solution :
    PearlTopologyProceedings1.PearlC30PseudocompactMetaLindelofNoncompactZfc :=
  ⟨Point, inferInstance, T35Space.mk, inferInstance, isMetaLindelof, not_compactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0535
