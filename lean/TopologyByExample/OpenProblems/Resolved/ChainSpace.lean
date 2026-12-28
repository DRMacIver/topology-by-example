/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.GDelta.Basic
import all TopologyByExample.OpenProblems.Resolved.RankSpaces

/-!
# First countable linearly Lindelöf spaces that are not Lindelöf

Suppose that there are sets `A α ⊆ ℕ` for `α < ω_ω` that increase strictly modulo finite sets, and
that the real line is not the union of `ℵ_ω` meagre sets. For `x ⊆ ℕ` let `ρ x ≤ ω_ω` be the least
`α` such that `x` is almost contained in `A α`, where `A ω_ω = ℕ`. The sets
`{z | z ∩ l = s, z \ l ⊆ A α}` for `l ∈ ℕ`, `s ⊆ l` and `α ≤ ω_ω` form a base of a first countable
topology with a base of clopen sets on the Cantor set. Let `Y` be the set of all sequences `x` of
subsets of `ℕ` with `ρ (x n) < ω_{n+1}` for all but finitely many `n`, with the topology induced by
the product.

* The set of all sequences `x` with `ρ (x n) ≤ f n` for all `n` is Lindelöf for every `f`. It is a
  Borel set in the usual topology, so there is a finer Polish topology in which it is closed. A
  filter with the countable intersection property has a closed member `H` whose nonempty open
  subsets meet every member of the filter. For every `n`, `l` and `α` the boundary in `H` of the
  closed set of all `x` with `x n \ l ⊆ A α` is nowhere dense. A point of `H` outside of these `ℵ_ω`
  boundaries is a cluster point of the filter in the topology of `Y`.
* `Y` is linearly Lindelöf. For a counterexample one may take a chain of at most `ℵ_m` open sets and
  points outside its members. Cofinally many of these points have ranks bounded by one sequence `f`
  whose set of points lies in `Y`, since `ω_{n+1}` is regular for `n > m`.
* `Y` is not Lindelöf, by the cover with the sets `{x | ρ (x n) ≤ α}` for `α < ω_{n+1}`.

O. Pavlov constructed a first countable linearly Lindelöf space that is not Lindelöf under Martin's
axiom and `ℵ_ω < 𝔠` (*A first countable linearly Lindelöf not Lindelöf topological space*,
Topology Appl. 158 (2011)). The hypothesis used here follows from these assumptions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongChain

open GenericRank CardinalCharacteristics

local instance : PolishSpace Z := {}

/-! ### A point of accumulation -/

/-- A filter with the countable intersection property that contains a closed set of a Polish space
accumulates at a point of this set, even relative to the members of a family of fewer than `cov(ℳ)`
closed sets that contain the point. -/
theorem exists_point {E J : Type} [TopologicalSpace E] [PolishSpace E] {F : Filter E} [NeBot F]
    [CountableInterFilter F] {P : Set E} (hP : IsClosed P) (hPF : P ∈ F) {S : J → Set E}
    (hS : ∀ j, IsClosed (S j)) (hJ : #J < meagreCoveringNumber) :
    ∃ y ∈ P, ∀ U, IsOpen U → y ∈ U → ∀ J' : Finset J, (∀ j ∈ J', y ∈ S j) →
      ∃ᶠ z in F, z ∈ U ∧ ∀ j ∈ J', z ∈ S j := by
  classical
  let B : Set (Set E) := {b ∈ countableBasis E | bᶜ ∈ F}
  let H : Set E := P ∩ ⋂ b ∈ B, bᶜ
  have hHF : H ∈ F := inter_mem hPF ((countable_bInter_mem
    ((countable_countableBasis E).mono (sep_subset _ _))).mpr fun b hb ↦ hb.2)
  have hH : IsClosed H := hP.inter (isClosed_biInter fun b hb ↦
    (isOpen_of_mem_countableBasis hb.1).isClosed_compl)
  have key {U : Set E} (hU : IsOpen U) {y : E} (hy : y ∈ U ∩ H) : ∃ᶠ z in F, z ∈ U ∩ H := by
    intro h
    obtain ⟨b, hb, hyb, hbU⟩ := (isBasis_countableBasis E).mem_nhds_iff.mp (hU.mem_nhds hy.1)
    have : bᶜ ∈ F := by
      filter_upwards [h, hHF] with z hz hzH hzb using hz ⟨hbU hzb, hzH⟩
    exact mem_iInter₂.mp hy.2.2 b ⟨hb, this⟩ hyb
  have : PolishSpace H := hH.polishSpace
  have : Nonempty H := (Filter.nonempty_of_mem hHF).to_subtype
  by_cases hi : HasIsolatedPoint H
  · obtain ⟨y, hy⟩ := hi.exists_isOpen_singleton
    obtain ⟨V, hV, hVy⟩ := isOpen_induced_iff.mp hy
    have hyV : y.val ∈ V := by
      have : y ∈ ((↑) : H → E) ⁻¹' V := hVy.ge rfl
      exact this
    refine ⟨y, y.prop.1, fun U hU hyU J' hJ' ↦ (key hV ⟨hyV, y.prop⟩).mono fun z hz ↦ ?_⟩
    have : (⟨z, hz.2⟩ : H) = y := hVy.le (show z ∈ V from hz.1)
    have : z = y.val := congrArg Subtype.val this
    subst this
    exact ⟨hyU, hJ'⟩
  let T (j : J) : Set H := ((↑) : H → E) ⁻¹' S j
  have hT (j : J) : IsClosed (T j) := (hS j).preimage continuous_subtypeVal
  have hne := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber_polish hi
    (ℱ := range fun j ↦ frontier (T j)) (by
      rintro _ ⟨j, rfl⟩
      refine IsNowhereDense.isMeagre ?_
      rw [IsNowhereDense, isClosed_frontier.closure_eq, interior_frontier (hT j)])
    (mk_range_le.trans_lt hJ)
  obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem _).mp hne
  refine ⟨y, y.prop.1, fun U hU hyU J' hJ' ↦ ?_⟩
  have hyT (j : J) (hj : j ∈ J') : y ∈ interior (T j) := by
    by_contra h
    refine hy (mem_sUnion.mpr ⟨_, ⟨j, rfl⟩, ?_⟩)
    change y ∈ frontier (T j)
    rw [(hT j).frontier_eq]
    exact ⟨hJ' j hj, h⟩
  have ho : IsOpen (((↑) : H → E) ⁻¹' U ∩ ⋂ j ∈ J', interior (T j)) :=
    (hU.preimage continuous_subtypeVal).inter
      (isOpen_biInter_finset fun _ _ ↦ isOpen_interior)
  obtain ⟨V, hV, hVe⟩ := isOpen_induced_iff.mp ho
  have hyV : y ∈ ((↑) : H → E) ⁻¹' V := hVe.ge ⟨hyU, mem_iInter₂.mpr hyT⟩
  refine (key hV ⟨hyV, y.prop⟩).mono fun z hz ↦ ?_
  have : (⟨z, hz.2⟩ : H) ∈ ((↑) : H → E) ⁻¹' U ∩ ⋂ j ∈ J', interior (T j) := hVe.le hz.1
  exact ⟨this.1, fun j hj ↦ interior_subset (s := T j) (mem_iInter₂.mp this.2 j hj)⟩

/-! ### Ranks -/

variable {W : Type} [LinearOrder W] [WellFoundedLT W] [OrderTop W]

/-- A family of subsets of `ℕ`, indexed by a well-ordered set with a largest element, that increases
modulo finite sets, strictly below the largest index, for which the set is `ℕ`. -/
structure IsChain (A : W → C) : Prop where
  top : ∀ m, A ⊤ m = true
  mono : ∀ {α β}, α ≤ β → ∃ l, ∀ m ≥ l, A α m ≤ A β m
  strict : ∀ {α β}, α < β → β < ⊤ → ∀ l, ∃ m ≥ l, ¬A β m ≤ A α m

variable {A : W → C}

/-- The set of `x` is almost contained in the set with index `α`. -/
def Below (A : W → C) (x : C) (α : W) : Prop := ∃ l, ∀ m ≥ l, x m ≤ A α m

omit [WellFoundedLT W] in
theorem IsChain.exists_below (hA : IsChain A) (x : C) : ∃ α, Below A x α :=
  ⟨⊤, 0, fun m _ ↦ (hA.top m).symm ▸ Bool.le_true _⟩

open Classical in
/-- The least index of a set that almost contains the set of `x`. -/
noncomputable def rank (A : W → C) (x : C) : W :=
  if h : ∃ α, Below A x α then WellFounded.min wellFounded_lt {α | Below A x α} h else ⊤

theorem IsChain.below_rank (hA : IsChain A) (x : C) : Below A x (rank A x) := by
  rw [rank, dite_eq_left (hA.exists_below x)]
  exact WellFounded.min_mem wellFounded_lt {α | Below A x α} _

theorem IsChain.below_iff (hA : IsChain A) {x : C} {α : W} : Below A x α ↔ rank A x ≤ α := by
  constructor
  · intro h
    rw [rank, dite_eq_left (hA.exists_below x)]
    exact not_lt.mp (WellFounded.not_lt_min wellFounded_lt {α | Below A x α} h)
  · intro h
    obtain ⟨l, hl⟩ := hA.below_rank x
    obtain ⟨k, hk⟩ := hA.mono h
    exact ⟨max l k, fun m hm ↦ (hl m ((le_max_left _ _).trans hm)).trans
      (hk m ((le_max_right _ _).trans hm))⟩

theorem IsChain.rank_eq (hA : IsChain A) {α : W} (hα : α < ⊤) : rank A (A α) = α := by
  refine le_antisymm (hA.below_iff.mp ⟨0, fun _ _ ↦ le_rfl⟩) (not_lt.mp fun h ↦ ?_)
  obtain ⟨l, hl⟩ := hA.below_rank (A α)
  obtain ⟨m, hm, h'⟩ := hA.strict h hα l
  exact h' (hl m hm)

/-- The points that extend the finite sequence `q.1` and are bounded by `A q.2` from there on. -/
def cone (A : W → C) (q : List Bool × W) : Set C :=
  {z | (∀ m < q.1.length, z m = q.1.getD m false) ∧ ∀ m ≥ q.1.length, z m ≤ A q.2 m}

/-- The first `l` values of `x`. -/
def init (x : C) (l : ℕ) : List Bool := List.ofFn fun i : Fin l ↦ x i

theorem length_init (x : C) (l : ℕ) : (init x l).length = l := List.length_ofFn

omit [LinearOrder W] [WellFoundedLT W] [OrderTop W] in
theorem mem_cone_init {x z : C} {l : ℕ} {α : W} :
    z ∈ cone A (init x l, α) ↔ (∀ m < l, z m = x m) ∧ ∀ m ≥ l, z m ≤ A α m := by
  simp only [cone, mem_ofPred_eq, length_init]
  refine and_congr_left' (forall₂_congr fun m hm ↦ ?_)
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by rwa [length_init])]
  simp [init]

/-- The cones at `x` whose index is the rank of `x` refine every cone that contains `x`. -/
theorem IsChain.exists_cone (hA : IsChain A) {x : C} {q : List Bool × W} (hx : x ∈ cone A q)
    {l₀ : ℕ} :
    ∃ l₁ ≥ l₀, ∀ l ≥ l₁, ∀ z : C, (∀ m < l, z m = x m) → (∀ m ≥ l₀, z m ≤ A (rank A x) m) →
      z ∈ cone A q := by
  obtain ⟨k, hk⟩ := hA.mono (hA.below_iff.mp (show Below A x q.2 from ⟨_, hx.2⟩))
  refine ⟨max l₀ (max k q.1.length), le_max_left _ _, fun l hl z hz hz' ↦ ⟨fun m hm ↦ ?_,
    fun m hm ↦ ?_⟩⟩
  · rw [hz m (hm.trans_le ((le_max_right _ _).trans ((le_max_right _ _).trans hl))), hx.1 m hm]
  · by_cases hml : m < l
    · rw [hz m hml]
      exact hx.2 m hm
    · have hml := hl.trans (not_lt.mp hml)
      exact (hz' m ((le_max_left _ _).trans hml)).trans
        (hk m ((le_max_left _ _).trans ((le_max_right _ _).trans hml)))

omit [LinearOrder W] [WellFoundedLT W] [OrderTop W] in
theorem isClosed_bounded (α : W) (l : ℕ) : IsClosed {z : C | ∀ m ≥ l, z m ≤ A α m} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
    (isClosed_discrete {b | b ≤ A α m}).preimage (f := fun z : C ↦ z m) (continuous_apply m)

/-! ### The space -/

/-- The sequences whose ranks are finally below the `κ n`. -/
def Space (A : W → C) (κ : ℕ → W) : Type := {x : Z // ∃ k, ∀ n ≥ k, rank A (x n) < κ n}

variable {κ : ℕ → W}

/-- The sequence of a point. -/
def Space.seq (x : Space A κ) : Z := x.val

theorem seq_injective : Function.Injective (Space.seq : Space A κ → Z) := Subtype.val_injective

open Classical in
/-- A sequence together with the cones that contain its members. -/
noncomputable def enc (A : W → C) (x : Z) : Z × (ℕ × List Bool × W → Bool) :=
  (x, fun q ↦ decide (x q.1 ∈ cone A q.2))

omit [LinearOrder W] [WellFoundedLT W] [OrderTop W] in
theorem enc_injective : Function.Injective (enc A) := fun _ _ h ↦ congrArg Prod.fst h

noncomputable instance : TopologicalSpace (Space A κ) :=
  .induced (enc A ∘ Space.seq) inferInstance

theorem isInducing_space : IsInducing (enc A ∘ (Space.seq : Space A κ → Z)) := ⟨rfl⟩

instance : T35Space (Space A κ) :=
  (IsEmbedding.mk isInducing_space (enc_injective.comp seq_injective)).t35Space

theorem isOpen_cone (n : ℕ) (q : List Bool × W) : IsOpen {x : Space A κ | x.seq n ∈ cone A q} := by
  have h : Continuous fun x : Space A κ ↦ (enc A x.seq).2 (n, q) :=
    (continuous_apply _).comp (continuous_snd.comp isInducing_space.continuous)
  have := (isOpen_discrete ({true} : Set Bool)).preimage h
  convert this using 1
  ext x
  simp [enc]

theorem continuous_seq : Continuous (Space.seq : Space A κ → Z) :=
  continuous_fst.comp isInducing_space.continuous

/-- The basic open sets. -/
def box (A : W → C) (O : Set Z) (s : List (ℕ × List Bool × W)) : Set Z :=
  {x | x ∈ O ∧ ∀ q ∈ s, x q.1 ∈ cone A q.2}

theorem isOpen_box {O : Set Z} (hO : IsOpen O) (s : List (ℕ × List Bool × W)) :
    IsOpen (Space.seq ⁻¹' box A O s : Set (Space A κ)) := by
  classical
  have : (Space.seq ⁻¹' box A O s : Set (Space A κ)) =
      Space.seq ⁻¹' O ∩ ⋂ q ∈ s.toFinset, {x | x.seq q.1 ∈ cone A q.2} := by
    ext x
    simp [box]
  rw [this]
  exact (hO.preimage continuous_seq).inter (isOpen_biInter_finset fun q _ ↦ isOpen_cone _ _)

omit [LinearOrder W] [WellFoundedLT W] [OrderTop W] in
theorem isClosed_cone (q : List Bool × W) : IsClosed (cone A q) := by
  have : cone A q = (⋂ m, ⋂ _ : m < q.1.length, {z | z m = q.1.getD m false}) ∩
      {z | ∀ m ≥ q.1.length, z m ≤ A q.2 m} := by
    ext z
    simp [cone]
  rw [this]
  exact (isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply m) continuous_const).inter (isClosed_bounded _ _)

theorem exists_box {x : Space A κ} {U : Set (Space A κ)} (hU : U ∈ 𝓝 x) :
    ∃ O ∈ countableBasis Z, ∃ s, x.seq ∈ box A O s ∧ Space.seq ⁻¹' box A O s ⊆ U := by
  classical
  rw [isInducing_space.nhds_eq_comap, mem_comap] at hU
  obtain ⟨t, ht, htU⟩ := hU
  obtain ⟨S, hS, B, hB, hSB⟩ := mem_nhds_prod_iff.mp ht
  obtain ⟨V, hVB, hV, hxV⟩ := mem_nhds_iff.mp hB
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp hV _ hxV
  let I' := I.filter fun q ↦ x.seq q.1 ∉ cone A q.2
  have hS' : S ∩ ⋂ q ∈ I', (fun z : Z ↦ z q.1) ⁻¹' (cone A q.2)ᶜ ∈ 𝓝 x.seq := by
    refine inter_mem hS ((biInter_finset_mem I').mpr fun q hq ↦ ?_)
    exact ((isClosed_cone q.2).isOpen_compl.preimage (continuous_apply q.1)).mem_nhds
      (Finset.mem_filter.mp hq).2
  obtain ⟨O, hO, hxO, hOS⟩ := (isBasis_countableBasis Z).mem_nhds_iff.mp hS'
  refine ⟨O, hO, (I.filter fun q ↦ x.seq q.1 ∈ cone A q.2).toList, ⟨hxO, fun q hq ↦ ?_⟩, ?_⟩
  · exact (Finset.mem_filter.mp (Finset.mem_toList.mp hq)).2
  rintro y ⟨hy, hy'⟩
  refine htU (hSB ⟨(hOS hy).1, hVB (hI fun q hq ↦ ?_)⟩)
  have : decide (y.seq q.1 ∈ cone A q.2) = decide (x.seq q.1 ∈ cone A q.2) := by
    refine decide_eq_decide.mpr ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · by_contra hx
      exact mem_iInter₂.mp (hOS hy).2 q (Finset.mem_filter.mpr ⟨hq, hx⟩) h
    · exact hy' q (Finset.mem_toList.mpr (Finset.mem_filter.mpr ⟨hq, h⟩))
  change decide (y.seq q.1 ∈ cone A q.2) ∈ u q
  rw [this]
  exact (hu q hq).2

theorem IsChain.firstCountableTopology (hA : IsChain A) : FirstCountableTopology (Space A κ) := by
  classical
  refine ⟨fun x ↦ ?_⟩
  choose l₀ hl₀ using fun n ↦ hA.below_rank (x.seq n)
  let L (n l : ℕ) : List (ℕ × List Bool × W) :=
    (List.range n).map fun i ↦ (i, init (x.seq i) (max l (l₀ i)), rank A (x.seq i))
  let N (n l : ℕ) (O : Set Z) : Set (Space A κ) := Space.seq ⁻¹' box A O (L n l)
  let 𝒩 : Set (Set (Space A κ)) := (fun p : (ℕ × ℕ) × Set Z ↦ N p.1.1 p.1.2 p.2) ''
    (Set.univ ×ˢ {O ∈ countableBasis Z | x.seq ∈ O})
  have h𝒩 : 𝒩.Countable := ((to_countable _).prod
    ((countable_countableBasis Z).mono (sep_subset _ _))).image _
  have hx (n l : ℕ) {O : Set Z} (hO : x.seq ∈ O) : x.seq ∈ box A O (L n l) := by
    refine ⟨hO, fun q hq ↦ ?_⟩
    obtain ⟨i, -, rfl⟩ := List.mem_map.mp hq
    exact mem_cone_init.mpr ⟨fun _ _ ↦ rfl, fun m hm ↦ hl₀ i m ((le_max_right _ _).trans hm)⟩
  refine ⟨𝒩, h𝒩, le_antisymm ?_ fun U hU ↦ ?_⟩
  · refine le_generate_iff.mpr ?_
    rintro _ ⟨⟨⟨n, l⟩, O⟩, ⟨-, hO, hxO⟩, rfl⟩
    exact (isOpen_box (isOpen_of_mem_countableBasis hO) _).mem_nhds (hx n l hxO)
  · obtain ⟨O, hO, s, hxs, hs⟩ := exists_box hU
    choose! l₁ hl₁ h using fun q (hq : q ∈ s) ↦ hA.exists_cone (hxs.2 q hq) (l₀ := l₀ q.1)
    obtain ⟨n, hn⟩ : ∃ n, ∀ q ∈ s, q.1 < n :=
      ⟨(s.map Prod.fst).sum + 1, fun q hq ↦ Nat.lt_succ_of_le
        (List.single_le_sum (by simp) _ (List.mem_map_of_mem hq))⟩
    obtain ⟨l, hl⟩ : ∃ l, ∀ q ∈ s, l₁ q ≤ l :=
      ⟨(s.map l₁).sum, fun q hq ↦ List.single_le_sum (by simp) _ (List.mem_map_of_mem hq)⟩
    have hN : N n l O ∈ 𝒩 := ⟨((n, l), O), ⟨mem_univ _, hO, hxs.1⟩, rfl⟩
    refine mem_of_superset (mem_generate_of_mem hN) fun y hy ↦ hs ⟨hy.1, fun q hq ↦ ?_⟩
    have hy' := mem_cone_init.mp
      (hy.2 _ (List.mem_map.mpr ⟨q.1, List.mem_range.mpr (hn q hq), rfl⟩))
    have hm := (hl q hq).trans (le_max_left l (l₀ q.1))
    refine h q hq _ hm _ hy'.1 fun m hm' ↦ ?_
    by_cases hml : m < max l (l₀ q.1)
    · rw [hy'.1 m hml]
      exact hl₀ _ m hm'
    · exact hy'.2 m (not_lt.mp hml)

/-- The sequences whose ranks are bounded by `f`. -/
def Bounded (A : W → C) (f : ℕ → W) : Set Z := {x | ∀ n, rank A (x n) ≤ f n}

theorem IsChain.exists_clusterPt (hA : IsChain A) (hW : #W < meagreCoveringNumber)
    {F : Filter (Space A κ)} [NeBot F] [CountableInterFilter F] {f : ℕ → W}
    (hf : Space.seq ⁻¹' Bounded A f ∈ F) (hr : Bounded A f ⊆ range (Space.seq : Space A κ → Z)) :
    ∃ x, ClusterPt x F := by
  classical
  let _ : MeasurableSpace Z := borel Z
  have : BorelSpace Z := ⟨rfl⟩
  let S (j : ℕ × ℕ × W) : Set Z := (fun x : Z ↦ x j.1) ⁻¹' {z | ∀ m ≥ j.2.1, z m ≤ A j.2.2 m}
  have hS (j : ℕ × ℕ × W) : IsClosed (S j) := (isClosed_bounded _ _).preimage (continuous_apply _)
  have hP : MeasurableSet (Bounded A f) := by
    have : Bounded A f = ⋂ n, ⋃ l, S (n, l, f n) := by
      ext x
      simp only [Bounded, mem_ofPred_eq, mem_iInter, mem_iUnion]
      exact forall_congr' fun n ↦ hA.below_iff.symm
    rw [this]
    exact .iInter fun n ↦ .iUnion fun l ↦ (hS _).measurableSet
  have hc : #(ℕ × ℕ × W) < meagreCoveringNumber := by
    have h₀ : ℵ₀ < meagreCoveringNumber :=
      aleph0_lt_aleph_one.trans_le aleph_one_le_meagreCoveringNumber
    simp only [mk_prod, lift_id, mk_nat]
    exact mul_lt_of_lt h₀.le h₀ (mul_lt_of_lt h₀.le h₀ hW)
  obtain ⟨y, hy, h⟩ : ∃ y ∈ Bounded A f, ∀ U : Set Z, IsOpen U → y ∈ U →
      ∀ J' : Finset (ℕ × ℕ × W), (∀ j ∈ J', y ∈ S j) →
        ∃ᶠ z in map Space.seq F, z ∈ U ∧ ∀ j ∈ J', z ∈ S j := by
    have hF₁ : NeBot (map (Space.seq : Space A κ → Z) F) := inferInstance
    have hF₂ : CountableInterFilter (map (Space.seq : Space A κ → Z) F) := inferInstance
    obtain ⟨t, ht, htP, hPc, -⟩ := hP.isClopenable
    obtain ⟨y, hy, h⟩ := @exists_point Z _ t htP (map Space.seq F) hF₁ hF₂ _ hPc hf S
      (fun j ↦ (hS j).mono ht) hc
    exact ⟨y, hy, fun U hU ↦ h U (ht _ hU)⟩
  obtain ⟨x, rfl⟩ := hr hy
  refine ⟨x, clusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hO, s, hxs, hs⟩ := exists_box hU
  choose l₀ hl₀ using fun n ↦ hA.below_rank (x.seq n)
  choose! l₁ hl₁ h' using fun q (hq : q ∈ s) ↦ hA.exists_cone (hxs.2 q hq) (l₀ := l₀ q.1)
  let O' : Set Z := O ∩ ⋂ q ∈ s.toFinset, ⋂ m ∈ Finset.range (l₁ q), {z | z q.1 m = x.seq q.1 m}
  have hO' : IsOpen O' := (isOpen_of_mem_countableBasis hO).inter
    (isOpen_biInter_finset fun q _ ↦ isOpen_biInter_finset fun m _ ↦
      (isOpen_discrete {x.seq q.1 m}).preimage
        ((continuous_apply m).comp (continuous_apply (A := fun _ ↦ C) q.1)))
  have := h O' hO' ⟨hxs.1, mem_iInter₂.mpr fun q _ ↦ mem_iInter₂.mpr fun m _ ↦ rfl⟩
    (s.map fun q ↦ (q.1, l₀ q.1, rank A (x.seq q.1))).toFinset fun j hj ↦ by
      obtain ⟨q, -, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hj)
      exact hl₀ q.1
  refine (frequently_map.mp this).mono fun z hz ↦ hs ⟨hz.1.1, fun q hq ↦ ?_⟩
  exact h' q hq _ le_rfl _ (fun m hm ↦ mem_iInter₂.mp (mem_iInter₂.mp hz.1.2 q
    (List.mem_toFinset.mpr hq)) m (Finset.mem_range.mpr hm))
    (hz.2 (q.1, l₀ q.1, rank A (x.seq q.1))
      (List.mem_toFinset.mpr (List.mem_map.mpr ⟨q, hq, rfl⟩)))

/-! ### Lindelöf properties -/

theorem IsChain.isOpen_rank (hA : IsChain A) (n : ℕ) (α : W) :
    IsOpen {x : Space A κ | rank A (x.seq n) ≤ α} := by
  have : {x : Space A κ | rank A (x.seq n) ≤ α} =
      ⋃ s : List Bool, {x | x.seq n ∈ cone A (s, α)} := by
    ext x
    simp only [mem_ofPred_eq, mem_iUnion]
    constructor
    · intro h
      obtain ⟨l, hl⟩ := hA.below_iff.mpr h
      exact ⟨init (x.seq n) l, mem_cone_init.mpr ⟨fun _ _ ↦ rfl, hl⟩⟩
    · rintro ⟨s, hs⟩
      exact hA.below_iff.mp ⟨_, hs.2⟩
  rw [this]
  exact isOpen_iUnion fun s ↦ isOpen_cone _ _

theorem IsChain.not_lindelofSpace (hA : IsChain A) (hW : Ranks W κ) :
    ¬LindelofSpace (Space A κ) := by
  intro h
  let U (q : Σ n, Iio (κ n)) : Set (Space A κ) := {x | rank A (x.seq q.1) ≤ q.2.val}
  obtain ⟨D, hD, hU⟩ := isLindelof_univ.elim_countable_subcover U (fun q ↦ hA.isOpen_rank _ _)
    fun x _ ↦ by
      obtain ⟨k, hk⟩ := x.prop
      exact mem_iUnion.mpr ⟨⟨k, _, hk k le_rfl⟩, le_rfl⟩
  have hb (n : ℕ) : ∃ β < κ n, ∀ q ∈ D, ∀ h : q.1 = n, q.2.val < β := by
    let S : Set W := {w | ∃ q ∈ D, q.1 = n ∧ q.2.val = w}
    obtain ⟨β, hβ, h⟩ := hW.exists_bound n S (by
      rintro _ ⟨q, -, rfl, rfl⟩
      exact q.2.prop) (by
      have hS : S.Countable := (hD.image fun q ↦ q.2.val).mono (by
        rintro _ ⟨q, hq, -, rfl⟩
        exact mem_image_of_mem _ hq)
      refine (le_aleph0_iff_set_countable.mpr hS).trans_lt ?_
      rw [← aleph_zero]
      exact aleph_lt_aleph.mpr (by exact_mod_cast n.succ_pos))
    exact ⟨β, hβ, fun q hq hn ↦ h _ ⟨q, hq, hn, rfl⟩⟩
  choose β hβ hβ' using hb
  have hr (n : ℕ) : rank A (A (β n)) = β n := hA.rank_eq ((hβ n).trans_le le_top)
  let y : Space A κ := ⟨fun n ↦ A (β n), 0, fun n _ ↦ (hr n).trans_lt (hβ n)⟩
  obtain ⟨q, hq, hy⟩ := mem_iUnion₂.mp (hU (mem_univ y))
  exact ((hr q.1).symm.trans_le hy).not_gt (hβ' _ q hq rfl)

theorem IsChain.linearlyLindelofSpace (hA : IsChain A) (hW : Ranks W κ)
    (hcov : ℵ_ Ordinal.omega0 < meagreCoveringNumber) : LinearlyLindelofSpace (Space A κ) := by
  classical
  intro 𝒰 ho hcov hc
  by_contra hno'
  have hno (g : ℕ → Set (Space A κ)) (hg : ∀ n, g n ∈ 𝒰) : ∃ y, ∀ n, y ∉ g n := by
    by_contra! h
    refine hno' ⟨range g, ?_, countable_range g, eq_univ_of_forall fun y ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact hg n
    · obtain ⟨n, hn⟩ := h y
      exact mem_sUnion.mpr ⟨g n, ⟨n, rfl⟩, hn⟩
  have hmem (y : Space A κ) : ∃ U ∈ 𝒰, y ∈ U := mem_sUnion.mp (hcov.ge (mem_univ y))
  have hne : ∃ U, U ∈ 𝒰 := by
    by_contra! h
    refine hno' ⟨∅, empty_subset _, countable_empty, ?_⟩
    rw [← hcov, eq_empty_of_forall_notMem h]
  -- A family of `ℵ_ω` members of the chain that covers the space.
  let J : Type := {b : countableBasis Z × List (ℕ × List Bool × W) //
    ∃ U ∈ 𝒰, Space.seq ⁻¹' box A b.1 b.2 ⊆ U}
  have hJ : #J ≤ ℵ_ Ordinal.omega0 := by
    have h₀ : ℵ₀ ≤ ℵ_ Ordinal.omega0 := aleph0_le_aleph _
    have hB : #(countableBasis Z) ≤ ℵ₀ :=
      le_aleph0_iff_set_countable.mpr (countable_countableBasis Z)
    have hK : #(ℕ × List Bool × W) ≤ ℵ_ Ordinal.omega0 := by
      rw [mk_prod, mk_prod]
      simp only [lift_id]
      exact mul_le_of_le h₀ (mk_le_aleph0.trans h₀)
        (mul_le_of_le h₀ (mk_le_aleph0.trans h₀) hW.card_le)
    refine (mk_subtype_le _).trans ?_
    rw [mk_prod]
    simp only [lift_id]
    exact mul_le_of_le h₀ (hB.trans h₀) ((mk_list_le_max _).trans (max_le h₀ hK))
  choose V hV hbV using fun j : J ↦ j.prop
  have hVcov (y : Space A κ) : ∃ j, y ∈ V j := by
    obtain ⟨U, hU, hy⟩ := hmem y
    obtain ⟨O, hO, s, hx, hs⟩ := exists_box ((ho U hU).mem_nhds hy)
    exact ⟨⟨(⟨O, hO⟩, s), U, hU, hs⟩, hbV _ hx⟩
  obtain ⟨J', hJ', hcard⟩ := hW.exists_layers hJ
  obtain ⟨m, hm⟩ := exists_cofinal hc hno hV hVcov hJ'
  -- Points outside of the members of a cofinal family of size `ℵ_{m+1}`.
  choose p hp using fun j : J ↦ (hno (fun _ ↦ V j) fun _ ↦ hV j).imp fun _ h ↦ h 0
  obtain ⟨k', hk'⟩ := exists_cofinal (J := J' m) (V := fun j ↦ V j.val) hc hno (fun j ↦ hV _)
    (fun y ↦ by
      obtain ⟨U, hU, hy⟩ := hmem y
      obtain ⟨j, hj, hUj⟩ := hm U hU
      exact ⟨⟨j, hj⟩, hUj hy⟩)
    (J' := fun k ↦ {j | ∀ n ≥ max k (m + 1), rank A ((p j.val).seq n) < κ n})
    fun j ↦ by
      obtain ⟨k, hk⟩ := (p j.val).prop
      exact ⟨k, fun n hn ↦ hk n ((le_max_left _ _).trans hn)⟩
  set k := max k' (m + 1)
  let L : Set (J' m) := {j | ∀ n ≥ k, rank A ((p j.val).seq n) < κ n}
  have hL (n : ℕ) : ∃ β, (k ≤ n → β < κ n) ∧ ∀ j ∈ L, rank A ((p j.val).seq n) ≤ β := by
    by_cases hn : k ≤ n
    · let S : Set W := (fun j : J' m ↦ rank A ((p j.val).seq n)) '' L
      have hS : #S < ℵ_ (n + 1 : ℕ) := by
        refine ((mk_image_le.trans (mk_subtype_le _)).trans (hcard m)).trans_lt
          (aleph_lt_aleph.mpr (Nat.cast_lt.mpr ?_))
        have := (le_max_right k' (m + 1)).trans hn
        omega
      obtain ⟨β, hβ, h⟩ := hW.exists_bound n S (by
        rintro _ ⟨j, hj, rfl⟩
        exact hj n hn) hS
      exact ⟨β, fun _ ↦ hβ, fun j hj ↦ (h _ (mem_image_of_mem _ hj)).le⟩
    · exact ⟨⊤, fun h ↦ absurd h hn, fun _ _ ↦ le_top⟩
  choose f hf hf' using hL
  -- The filter of tails.
  let l : Set (Set (Space A κ)) := {S | ∃ U ∈ 𝒰, ∀ j ∈ L, U ⊆ V j.val → p j.val ∈ S}
  have hl (S : Set (Set (Space A κ))) (hS : S.Countable) (hSl : S ⊆ l) : ⋂₀ S ∈ l := by
    rcases S.eq_empty_or_nonempty with rfl | hne'
    · obtain ⟨U, hU⟩ := hne
      exact ⟨U, hU, fun _ _ _ ↦ by simp⟩
    · obtain ⟨g, rfl⟩ := hS.exists_eq_range hne'
      choose U hU hU' using fun n ↦ hSl (mem_range_self n)
      obtain ⟨y, hy⟩ := hno U hU
      obtain ⟨U', hU'', hy'⟩ := hmem y
      refine ⟨U', hU'', fun j hj h ↦ mem_sInter.mpr ?_⟩
      rintro _ ⟨n, rfl⟩
      exact hU' n j hj (((hc _ (hU n) _ hU'').resolve_right fun h' ↦ hy n (h' hy')).trans h)
  let F : Filter (Space A κ) := Filter.ofCountableInter l hl fun S T ⟨U, hU, h⟩ hST ↦
    ⟨U, hU, fun j hj hj' ↦ hST (h j hj hj')⟩
  have : CountableInterFilter F := countableInter_ofCountableInter _ _ _
  have hF {S : Set (Space A κ)} : S ∈ F ↔ ∃ U ∈ 𝒰, ∀ j ∈ L, U ⊆ V j.val → p j.val ∈ S := Iff.rfl
  have : NeBot F := by
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨U, hU, h⟩ := hF.mp (empty_mem_iff_bot.mpr h)
    obtain ⟨j, hj, hUj⟩ := hk' U hU
    exact h j hj hUj
  obtain ⟨x, hx⟩ := hA.exists_clusterPt (hW.card_le.trans_lt ‹_›) (f := f) (F := F) (by
    obtain ⟨U, hU⟩ := hne
    exact hF.mpr ⟨U, hU, fun j hj _ n ↦ hf' n j hj⟩) fun y hy ↦
      ⟨⟨y, k, fun n hn ↦ (hy n).trans_lt (hf n hn)⟩, rfl⟩
  obtain ⟨U, hU, hxU⟩ := hmem x
  have h₁ := clusterPt_iff_frequently.mp hx U ((ho U hU).mem_nhds hxU)
  exact h₁ (hF.mpr ⟨U, hU, fun j _ hj h ↦ hp _ (hj h)⟩)

/-! ### The hypothesis -/

/-- There is a sequence of length `ω_ω` of sets of natural numbers that increases strictly modulo
finite sets. -/
@[expose] public def HasLongChain : Prop :=
  ∃ A : Ordinal.{0} → Set ℕ, ∀ β α, β < α → α < Ordinal.omega Ordinal.omega0 →
    (A β \ A α).Finite ∧ (A α \ A β).Infinite

/-- There is a sequence of length `ω_ω` of sets of natural numbers that increases strictly modulo
finite sets, and the real line is not the union of `ℵ_ω` meagre sets. -/
@[expose] public def Hypothesis : Prop :=
  HasLongChain ∧ ℵ_ Ordinal.omega0 < meagreCoveringNumber

omit [WellFoundedLT W] in
open Classical in
theorem exists_isChain [IsWellOrder W (· < ·)] (h : HasLongChain) (hW : Ranks W κ) :
    ∃ A : W → C, IsChain A := by
  obtain ⟨A, hA⟩ := h
  let r (α : W) : Ordinal.{0} := Ordinal.typein (· < ·) α
  have hlt {α β : W} (h : α < β) : r α < r β := (Ordinal.typein_lt_typein _).mpr h
  have hω {α : W} (h : α < ⊤) : r α < Ordinal.omega Ordinal.omega0 := by
    obtain ⟨n, hn⟩ := hW.exists_lt α h
    rw [← ord_aleph, lt_ord]
    calc (r α).card = #(Iio α) := rfl
      _ ≤ #(Iio (κ n)) := mk_le_mk_of_subset (Iio_subset_Iio hn.le)
      _ ≤ ℵ_ (n + 1 : ℕ) := hW.card_Iio n
      _ < _ := aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)
  refine ⟨fun α m ↦ decide (α = ⊤ ∨ m ∈ A (r α)), ⟨fun m ↦ by simp, fun {α β} h ↦ ?_,
    fun {α β} h hβ l ↦ ?_⟩⟩
  · by_cases hβ : β = ⊤
    · exact ⟨0, fun m _ ↦ by simp [hβ]⟩
    have hβ' := lt_top_iff_ne_top.mpr hβ
    have hα : α ≠ ⊤ := (h.trans_lt hβ').ne
    rcases h.eq_or_lt with rfl | h
    · exact ⟨0, fun _ _ ↦ le_rfl⟩
    obtain ⟨l, hl⟩ := (hA _ _ (hlt h) (hω hβ')).1.bddAbove
    refine ⟨l + 1, fun m hm ↦ ?_⟩
    simp only [hα, hβ, false_or]
    refine Bool.le_iff_imp.mpr fun h' ↦ decide_eq_true (not_not.mp fun h'' ↦ ?_)
    exact absurd (hl ⟨of_decide_eq_true h', h''⟩) (by omega)
  · obtain ⟨m, hm, hlm⟩ := (hA _ _ (hlt h) (hω hβ)).2.exists_gt l
    refine ⟨m, hlm.le, fun h' ↦ hm.2 ?_⟩
    simp only [(h.trans hβ).ne, hβ.ne, false_or] at h'
    exact of_decide_eq_true (Bool.le_iff_imp.mp h' (decide_eq_true hm.1))

/-- Under the hypothesis there is a first countable linearly Lindelöf Tychonoff space that is not
Lindelöf. -/
theorem exists_space (h : Hypothesis) : ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧
    FirstCountableTopology X ∧ LinearlyLindelofSpace X ∧ ¬LindelofSpace X := by
  obtain ⟨W, _, _, _, κ, hW⟩ := exists_ranks
  obtain ⟨A, hA⟩ := exists_isChain h.1 hW
  exact ⟨Space A κ, inferInstance, inferInstance, hA.firstCountableTopology,
    hA.linearlyLindelofSpace hW h.2, hA.not_lindelofSpace hW⟩

/-- TBE-OP-0745. A first countable linearly Lindelöf Tychonoff space need not be Lindelöf if there
is a sequence of length `ω_ω` that increases strictly modulo finite sets and `cov(ℳ) > ℵ_ω`. -/
public theorem not_op0745_of_hypothesis (h : Hypothesis) :
    ¬PearlTopologyProceedings2.OxfordArhangelskiiFirstCountableLinearlyLindelofIsLindelof := by
  obtain ⟨X, _, h₁, h₂, h₃, h₄⟩ := exists_space h
  exact fun H ↦ h₄ (H X h₁ h₂ h₃)

/-- TBE-OP-0960. There is a sequential linearly Lindelöf Tychonoff space that is not Lindelöf if
there is a sequence of length `ω_ω` that increases strictly modulo finite sets and
`cov(ℳ) > ℵ_ω`. -/
public theorem op0960_of_hypothesis (h : Hypothesis) :
    Opit2Ch18To37.KojmanLubitchSequentialLinearlyLindelofNonLindelofZfc := by
  obtain ⟨X, _, h₁, h₂, h₃, h₄⟩ := exists_space h
  exact ⟨X, _, h₁, inferInstance, h₃, h₄⟩

end TopologyByExample.OpenProblems.Resolved.LongChain
