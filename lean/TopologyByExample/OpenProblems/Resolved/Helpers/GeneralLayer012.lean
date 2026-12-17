/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.LocallyClosed
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.GeneralLayer024

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer012`

DAG-level domain-clustered bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0375/Space.lean
section _Consolidated_001

/-!
# Kunen's locally compact linearly Lindelöf space that is not Lindelöf

Let `Lim` be the inverse limit of the spaces `β (K n)` of ultrafilters on the levels, under the
maps induced by the first projections, and let `P = (p n)_n ∈ Lim`. Following Kunen
(*Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002)), the
space `Space = Lim \ {P}` is locally compact and Hausdorff, linearly Lindelöf, and not Lindelöf.

Our proofs of the last two facts are arranged differently from Kunen's, who shows that `P` has
uncountable character and that no `κ`-sequence with `κ` regular uncountable converges to `P`.

* Not Lindelöf: the complements of the basic neighbourhoods `{x | A ∈ x n}` of `P` cover
  `Space`. For countably many of them, every finite intersection of the neighbourhoods contains
  a thread of principal ultrafilters; their level-`1` points form a countable set `C`, which is
  not in `p 1` because `p 1` is a weak `P`-point; compactness then gives a point other than `P`
  in all the neighbourhoods.
* Linearly Lindelöf: let `𝒰` be an increasing open cover with no countable subcover. For each
  basic neighbourhood `(k, A)` some member `U (k, A)` of `𝒰` contains its complement, and we
  pick `q (k, A) ∉ U (k, A)`. Call `(k, A)` good at `n` if `k ≤ n` and `q (k, A)` differs from
  `P` at level `n + 2`. If for every `n` the members `U (k, A)` good at `n` were bounded in `𝒰`,
  countably many bounds would cover `Space`. So for some `n` they are cofinal, and then `p (n + 2)`
  lies in the closure of at most `|K (n + 1)|` other ultrafilters, contradicting the weak
  `P`-point property of `p (n + 2)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- The map induced on ultrafilters by a function is continuous. -/
theorem continuous_ultrafilter_map {α β : Type} (f : α → β) :
    Continuous (Ultrafilter.map f : Ultrafilter α → Ultrafilter β) := by
  rw [ultrafilterBasis_is_basis.continuous_iff]
  rintro _ ⟨s, rfl⟩
  exact ultrafilter_isOpen_basic (f ⁻¹' s)

/-- Sequences of ultrafilters, one on each level, with the product topology. -/
abbrev Seq := ∀ n, Ultrafilter (K n)

/-- The inverse limit. -/
def Lim : Set Seq := {x | ∀ n, (x (n + 1)).map Prod.fst = x n}

theorem isClosed_lim : IsClosed Lim := by
  simp only [Lim, ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq
    ((continuous_ultrafilter_map _).comp (continuous_apply _)) (continuous_apply _)

/-- The point removed: the sequence of chosen ultrafilters. -/
def P : Seq := p

theorem P_mem : P ∈ Lim := map_fst_p

/-- The underlying set of the space. -/
def Ys : Set Seq := Lim ∩ {P}ᶜ

/-- **Kunen's space**: the inverse limit with the point `P` removed. -/
abbrev Space := ↥Ys

instance : LocallyCompactSpace Space :=
  (isClosed_lim.isLocallyClosed.inter isOpen_compl_singleton.isLocallyClosed).locallyCompactSpace

/-- The basic clopen sets. -/
def bas (n : ℕ) (A : Set (K n)) : Set Seq := {x | A ∈ x n}

theorem isOpen_bas (n : ℕ) (A : Set (K n)) : IsOpen (bas n A) :=
  (continuous_apply (A := fun n ↦ Ultrafilter (K n)) n).isOpen_preimage _
    (ultrafilter_isOpen_basic A)

theorem isClosed_bas (n : ℕ) (A : Set (K n)) : IsClosed (bas n A) :=
  (ultrafilter_isClosed_basic A).preimage (continuous_apply (A := fun n ↦ Ultrafilter (K n)) n)

/-- A point of the limit that differs from `P` at some level differs at all higher levels. -/
theorem ne_of_le {x : Seq} (hx : x ∈ Lim) {m n : ℕ} (hmn : m ≤ n) (h : x m ≠ p m) :
    x n ≠ p n := by
  induction hmn with
  | refl => exact h
  | step _ ih =>
    intro he
    apply ih
    rw [← hx, he, map_fst_p]

/-- A point of the limit other than `P` lies outside some basic neighbourhood of `P`. -/
theorem exists_level_ne {x : Seq} (hx : x ≠ P) : ∃ n, x n ≠ p n := by
  by_contra hc
  push Not at hc
  exact hx (funext hc)

/-! ### Threads -/

/-- The point of the limit given by a thread of principal ultrafilters. -/
def threadPt {N : ℕ} (a : K N) : Seq := fun m ↦ pure (thread a m)

theorem threadPt_mem {N : ℕ} (a : K N) : threadPt a ∈ Lim := by
  intro m
  simp only [threadPt, Ultrafilter.map_pure, thread_fst]

/-- Projecting `p N` to a lower level along threads gives the chosen ultrafilter there. -/
theorem map_thread_p (d m : ℕ) :
    (p (m + d)).map (fun a : K (m + d) ↦ thread a m) = p m := by
  induction d generalizing m with
  | zero =>
    have : (fun a : K (m + 0) ↦ thread a m) = id := funext fun a ↦ thread_self a
    rw [this, Ultrafilter.map_id]
    rfl
  | succ d ih =>
    rw [show m + (d + 1) = m + 1 + d by omega]
    have hf : (fun a : K (m + 1 + d) ↦ thread a m) =
        Prod.fst ∘ (fun a : K (m + 1 + d) ↦ thread a (m + 1)) :=
      funext fun a ↦ (thread_fst a m).symm
    rw [hf, ← Ultrafilter.map_map, ih, map_fst_p]

/-- The set of points of level `N` whose thread passes through a member of `p m` at level `m`
is a member of `p N`. -/
theorem mem_p_thread {m N : ℕ} (h : m ≤ N) {A : Set (K m)} (hA : A ∈ p m) :
    {a : K N | thread a m ∈ A} ∈ p N := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [← map_thread_p d m, Ultrafilter.mem_map] at hA
  exact hA

/-! ### Not Lindelöf -/

/-- Indices of basic neighbourhoods of `P`. -/
abbrev Ix := Σ k : ℕ, {A : Set (K k) // A ∈ p k}

/-- The complement in the space of the basic neighbourhood with index `i`. -/
def cpl (i : Ix) : Set Space := {y | i.2.val ∉ y.val i.1}

theorem isOpen_cpl (i : Ix) : IsOpen (cpl i) :=
  ((isClosed_bas i.1 i.2.val).isOpen_compl).preimage continuous_subtypeVal

theorem iUnion_cpl : (⋃ i, cpl i) = Set.univ := by
  refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
  obtain ⟨n, hn⟩ := exists_level_ne y.property.2
  obtain ⟨A, hA, hAy⟩ := exists_mem_notMem_of_ne hn
  exact ⟨⟨n, A, hA⟩, hAy⟩

theorem card_K_zero_lt_one : ℵ₀ < #(K 1) := by
  have := card_K_lt_succ 0
  simpa using this

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro hL
  obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover cpl isOpen_cpl
    iUnion_cpl.symm.subset
  let i₀ : Ix := ⟨0, Set.univ, univ_mem⟩
  obtain ⟨f, hf⟩ := (hr.insert i₀).exists_eq_range (insert_nonempty _ _)
  -- A thread through every finite intersection of the neighbourhoods.
  have hthread : ∀ j : ℕ, ∃ N, ∃ a : K N, ∀ k < j, (f k).2.val ∈ threadPt a (f k).1 := by
    intro j
    let N := (Finset.range j).sup fun k ↦ (f k).1
    have hle : ∀ k < j, (f k).1 ≤ N := fun k hk ↦
      Finset.le_sup (f := fun k ↦ (f k).1) (Finset.mem_range.mpr hk)
    have hmem : ∀ k < j, {a : K N | thread a (f k).1 ∈ (f k).2.val} ∈ p N := fun k hk ↦
      mem_p_thread (hle k hk) (f k).2.property
    have hall : {a : K N | ∀ k < j, thread a (f k).1 ∈ (f k).2.val} ∈ p N := by
      have : {a : K N | ∀ k < j, thread a (f k).1 ∈ (f k).2.val} =
          ⋂ k ∈ Finset.range j, {a : K N | thread a (f k).1 ∈ (f k).2.val} := by
        ext a; simp
      rw [this]
      exact (biInter_finset_mem _).mpr fun k hk ↦ hmem k (Finset.mem_range.mp hk)
    obtain ⟨a, ha⟩ := (p N).nonempty_of_mem hall
    exact ⟨N, a, fun k hk ↦ by simpa [threadPt] using ha k hk⟩
  choose N a ha using hthread
  -- The level-one points of these threads form a countable set outside `p 1`.
  let C : Set (K 1) := range fun j ↦ thread (a j) 1
  have hC : C ∉ p 1 := by
    obtain ⟨A, hA, hAC⟩ := p_avoid 0 (pure '' C) (fun ⟨c, _, hc⟩ ↦ p_ne_pure 1 c hc.symm)
      (mk_image_le.trans_lt (mk_range_le.trans_lt (by simpa using card_K_zero_lt_one)))
    intro hCp
    obtain ⟨c, hcA, hcC⟩ := (p 1).nonempty_of_mem (inter_mem hA hCp)
    exact hAC _ ⟨c, hcC, rfl⟩ (by simpa using hcA)
  -- Compactness gives a point other than `P` in all the neighbourhoods.
  let T : ℕ → Set Seq := fun j ↦
    Lim ∩ bas 1 C ∩ ⋂ k ∈ Finset.range j, bas (f k).1 (f k).2.val
  have hTc : ∀ j, IsClosed (T j) := fun j ↦
    (isClosed_lim.inter (isClosed_bas _ _)).inter
      (isClosed_biInter fun k _ ↦ isClosed_bas _ _)
  have hTne : ∀ j, (T j).Nonempty := by
    intro j
    refine ⟨threadPt (a j), ⟨threadPt_mem _, ?_⟩, ?_⟩
    · change C ∈ (pure (thread (a j) 1) : Ultrafilter (K 1))
      exact mem_range_self j
    · simp only [mem_iInter, Finset.mem_range]
      exact fun k hk ↦ ha j k hk
  have hTanti : ∀ j, T (j + 1) ⊆ T j := by
    intro j x hx
    obtain ⟨h1, h2⟩ := hx
    refine ⟨h1, ?_⟩
    simp only [mem_iInter, Finset.mem_range] at h2 ⊢
    exact fun k hk ↦ h2 k (by omega)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T hTanti
    hTne (hTc 0).isCompact hTc
  have hz' : ∀ j, z ∈ T j := mem_iInter.mp hz
  have hzP : z ≠ P := fun h ↦ hC (by have := (hz' 0).1.2; rw [h] at this; exact this)
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hcov (mem_univ (⟨z, (hz' 0).1.1, hzP⟩ : Space)))
  have hir : i ∈ range f := hf ▸ mem_insert_of_mem _ hi
  obtain ⟨k, rfl⟩ := hir
  have := (hz' (k + 1)).2
  simp only [mem_iInter, Finset.mem_range] at this
  exact hzi (this k (by omega))

/-! ### Linearly Lindelöf -/

/-- The complement of a basic neighbourhood of `P` is compact. -/
theorem isCompact_cpl (i : Ix) : IsCompact (cpl i) := by
  rw [Subtype.isCompact_iff]
  have : Subtype.val '' cpl i = Lim ∩ (bas i.1 i.2.val)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property.1, hy⟩
    · rintro ⟨hx, hxA⟩
      refine ⟨⟨x, hx, fun h ↦ hxA ?_⟩, hxA, rfl⟩
      rw [mem_singleton_iff.mp h]
      exact i.2.property
  rw [this]
  exact (isClosed_lim.inter (isOpen_bas _ _).isClosed_compl).isCompact

theorem card_Ix_le (n : ℕ) : #{i : Ix // i.1 ≤ n} ≤ #(K (n + 1)) := by
  have h1 : #{i : Ix // i.1 ≤ n} ≤ #(Σ k : Fin (n + 1), Set (K k)) := by
    refine mk_le_of_injective
      (f := fun i ↦ ⟨⟨i.val.1, Nat.lt_succ_of_le i.property⟩, i.val.2.val⟩) ?_
    rintro ⟨⟨k, A, hA⟩, hk⟩ ⟨⟨k', A', hA'⟩, hk'⟩ h
    simp only [Sigma.mk.injEq, Fin.mk.injEq] at h
    obtain ⟨rfl, h⟩ := h
    simp only [heq_eq_eq] at h
    subst h
    rfl
  refine h1.trans ?_
  rw [mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ #(K (n + 1))) fun k ↦ ?_).trans ?_
  · rw [← card_K_succ]
    exact card_K_mono (by omega)
  · rw [sum_const', mk_fin]
    refine (mul_le_mul' (natCast_lt_aleph0 (n := n + 1)).le le_rfl).trans ?_
    rw [aleph0_mul_eq (aleph0_le_mk _)]

/-- The space is linearly Lindelöf. -/
theorem linearlyLindelofSpace : LinearlyLindelofSpace Space := by
  intro 𝒰 hopen hcover hchain
  by_contra hno
  push Not at hno
  -- No single member is everything.
  have hne_univ : ∀ U ∈ 𝒰, U ≠ Set.univ := fun U hU hUu ↦
    hno {U} (by simpa using hU) (countable_singleton U) (by simpa using hUu)
  have h𝒰ne : 𝒰.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hno ∅ (empty_subset _) countable_empty (by simpa [h] using hcover)
  have : Nonempty 𝒰 := h𝒰ne.to_subtype
  -- A member of the cover containing each compact complement.
  have hU : ∀ i : Ix, ∃ U ∈ 𝒰, cpl i ⊆ U := by
    intro i
    obtain ⟨U, hU⟩ := (isCompact_cpl i).elim_directed_cover (fun U : 𝒰 ↦ (U : Set Space))
      (fun U ↦ hopen U U.property) (by rw [← sUnion_eq_iUnion, hcover]; exact subset_univ _)
      (fun U V ↦ by
        rcases hchain U U.property V V.property with h | h
        · exact ⟨V, h, le_rfl⟩
        · exact ⟨U, le_rfl, h⟩)
    exact ⟨U, U.property, hU⟩
  choose U hU𝒰 hcplU using hU
  have hq : ∀ i, ∃ q : Space, q ∉ U i := fun i ↦ by
    by_contra h
    push Not at h
    exact hne_univ _ (hU𝒰 i) (eq_univ_of_forall h)
  choose q hqU using hq
  -- Every member of the cover lies below some `U i`.
  have hcof : ∀ W ∈ 𝒰, ∃ i, W ⊆ U i := by
    intro W hW
    by_contra h
    push Not at h
    apply hne_univ W hW
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (iUnion_cpl ▸ mem_univ y : y ∈ ⋃ i, cpl i)
    rcases hchain W hW (U i) (hU𝒰 i) with h' | h'
    · exact absurd h' (h i)
    · exact h' (hcplU i hi)
  let good : ℕ → Ix → Prop := fun n i ↦ i.1 ≤ n ∧ (q i).val (n + 2) ≠ p (n + 2)
  -- For some `n`, the members `U i` good at `n` are cofinal in the cover.
  have hn : ∃ n, ∀ W ∈ 𝒰, ∃ i, good n i ∧ W ⊆ U i := by
    by_contra h
    push Not at h
    choose V hV𝒰 hV using h
    apply hno (range V) (by rintro _ ⟨n, rfl⟩; exact hV𝒰 n) (countable_range V)
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨W, hW, hyW⟩ := mem_sUnion.mp (hcover ▸ mem_univ y : y ∈ ⋃₀ 𝒰)
    obtain ⟨i, hWi⟩ := hcof W hW
    obtain ⟨j, hj⟩ := exists_level_ne (q i).property.2
    let n := i.1 + j
    have hgood : good n i :=
      ⟨by omega, ne_of_le (q i).property.1 (by omega) hj⟩
    have hUV : U i ⊆ V n := by
      rcases hchain (U i) (hU𝒰 i) (V n) (hV𝒰 n) with h' | h'
      · exact h'
      · exact absurd h' (hV n i hgood)
    exact mem_sUnion.mpr ⟨V n, ⟨n, rfl⟩, hUV (hWi hyW)⟩
  obtain ⟨n, hn⟩ := hn
  -- The level `n + 2` coordinates of the good points accumulate at `p (n + 2)`.
  let S : Set (Ultrafilter (K (n + 2))) := {u | ∃ i, good n i ∧ u = (q i).val (n + 2)}
  have hpS : p (n + 2) ∉ S := by
    rintro ⟨i, hi, he⟩
    exact hi.2 he.symm
  have hS : #S < #(K (n + 2)) := by
    have hsub : S ⊆ range fun i : {i : Ix // i.1 ≤ n} ↦ (q i.val).val (n + 2) := by
      rintro _ ⟨i, hi, rfl⟩
      exact ⟨⟨i, hi.1⟩, rfl⟩
    exact (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt
      ((card_Ix_le n).trans_lt (card_K_lt_succ _)))
  obtain ⟨B, hB, hBS⟩ := p_avoid (n + 1) S hpS hS
  obtain ⟨i, hi, hsub⟩ := hn (U ⟨n + 2, B, hB⟩) (hU𝒰 _)
  have hqi : q i ∉ cpl ⟨n + 2, B, hB⟩ := fun h ↦ hqU i (hsub (hcplU _ h))
  exact hBS _ ⟨i, hi, rfl⟩ (by simpa [cpl] using hqi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end

end _Consolidated_001

-- Source: TbeOp3453/Power.lean
section _Consolidated_002

/-!
# The countable power of the complement of a `λ′`-set

Let `Y ⊆ ℕ → Bool` be closed under tail equivalence, without eventually constant members, with the
`λ′` covering property (for every countable `C`, the points of `Y` outside `C` lie in countably many
closed sets disjoint from `C`), and uncountable. Put `X = Yᶜ`.

* `X` is not a `G_δ`: otherwise `Y` would be an uncountable `F_σ`, so it would contain a nonempty
  perfect compact set `Q`; applying the covering property to a countable dense subset of `Q`
  writes `Q` as a countable union of closed nowhere dense subsets, against the Baire category
  theorem.
* `X^ℕ` is countable dense homogeneous: inside `ℕ → ℕ → Bool` the set of sequences with all rows
  in `X` is closed under moves (tail saturation) and countably controlled (the covering property,
  row by row), so the matching theorem applies, and the homeomorphism restricts to `X^ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TbeOp0149

variable {Y : Set Cantor}

/-- The sequences of rows all lying outside `Y`. -/
def rows (Y : Set Cantor) : Set Z := {z | ∀ i, z i ∉ Y}

theorem move_mem_rows (hs : TailSaturated Y) (qs ps : List (List Bool)) {z : Z}
    (hz : z ∈ rows Y) : move qs ps z ∈ rows Y :=
  fun i hy ↦ hz i (hs (tailEq_move qs ps z i) hy)

/-- The set `rows Y` is countably controlled. -/
theorem rows_control (hL : LambdaPrime Y) (D : Set Z) (hD : D.Countable) (hDP : D ⊆ rows Y) :
    ∃ K : ℕ → Set Z, (∀ j, IsClosed (K j)) ∧ (∀ j, Disjoint (K j) D) ∧
      ∀ z ∉ rows Y, ∃ j, z ∈ K j := by
  have h : ∀ i, ∃ K : ℕ → Set Cantor, (∀ j, IsClosed (K j)) ∧
      (∀ j, Disjoint (K j) ((fun z : Z ↦ z i) '' D)) ∧
      ∀ y ∈ Y, y ∉ (fun z : Z ↦ z i) '' D → ∃ j, y ∈ K j := fun i ↦ hL _ (hD.image _)
  choose K hKc hKd hKY using h
  refine ⟨fun n ↦ (fun z : Z ↦ z n.unpair.1) ⁻¹' K n.unpair.1 n.unpair.2,
    fun n ↦ (hKc _ _).preimage (continuous_apply _), fun n ↦ ?_, fun z hz ↦ ?_⟩
  · exact disjoint_left.2 fun z hz hzD ↦ disjoint_left.1 (hKd _ _) hz ⟨z, hzD, rfl⟩
  · simp only [rows, Set.mem_ofPred_eq, not_forall, not_not] at hz
    obtain ⟨i, hi⟩ := hz
    obtain ⟨j, hj⟩ := hKY i (z i) hi fun ⟨w, hw, hwz⟩ ↦
      hDP hw i (by rw [show w i = z i from hwz]; exact hi)
    exact ⟨Nat.pair i j, by simpa [Nat.unpair_pair] using hj⟩

theorem dense_compl (hY : NoEventuallyConst Y) : Dense Yᶜ := by
  refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO x hx
  let z : Cantor := fun i ↦ if i < I.sup id + 1 then x i else false
  refine ⟨z, hsub fun i hi ↦ ?_, fun hzY ↦ ?_⟩
  · have hlt := lt_finset_sup_succ (I := I) (by exact_mod_cast hi)
    have : z i = x i := ite_eq_left hlt
    rw [this]
    exact (hu i hi).2
  · obtain ⟨i, hi, hzi⟩ := hY z hzY true (I.sup id + 1)
    simp only [z, show ¬ i < I.sup id + 1 by omega] at hzi
    simp at hzi

theorem dense_rows (hY : NoEventuallyConst Y) : Dense (rows Y) := by
  have : rows Y = univ.pi fun _ ↦ Yᶜ := by ext; simp [rows]
  rw [this]
  exact dense_pi _ fun _ _ ↦ dense_compl hY

/-- The complement of an uncountable `λ′`-set is not a `G_δ`. -/
theorem not_isGδ_compl (hL : LambdaPrime Y) (hc : ¬ Y.Countable) : ¬ IsGδ Yᶜ := by
  rintro ⟨T, hTo, hTc, hT⟩
  have hY : Y = ⋃ t ∈ T, tᶜ := by
    rw [← compl_compl Y, hT, compl_sInter, sUnion_image]
  obtain ⟨t, htT, htc⟩ : ∃ t ∈ T, ¬ (tᶜ).Countable := by
    by_contra h
    simp only [not_exists, not_and, not_not] at h
    exact hc (hY ▸ hTc.biUnion h)
  obtain ⟨Q, hQp, hQne, hQsub⟩ :=
    exists_perfect_nonempty_of_isClosed_of_not_countable (hTo t htT).isClosed_compl htc
  have hQY : Q ⊆ Y := fun q hq ↦ hY ▸ mem_biUnion htT (hQsub hq)
  obtain ⟨C₀, hC₀c, hC₀d⟩ := exists_countable_dense Q
  obtain ⟨K, hKc, hKd, hKY⟩ := hL (Subtype.val '' C₀) (hC₀c.image _)
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQp.isClosed.isCompact
  have : Nonempty Q := hQne.to_subtype
  have : BaireSpace Q := BaireSpace.of_t2Space_locallyCompactSpace
  let f : ℕ ⊕ C₀ → Set Q := Sum.elim (fun j ↦ Subtype.val ⁻¹' K j) fun c ↦ {c.val}
  have hfc : ∀ i, IsClosed (f i) := by
    rintro (j | c)
    · exact (hKc j).preimage continuous_subtypeVal
    · exact isClosed_singleton
  have hfU : ⋃ i, f i = univ := by
    refine eq_univ_of_forall fun q ↦ ?_
    by_cases hq : q ∈ C₀
    · exact mem_iUnion.2 ⟨Sum.inr ⟨q, hq⟩, rfl⟩
    · obtain ⟨j, hj⟩ := hKY q.val (hQY q.property) fun ⟨c, hc, hcq⟩ ↦ hq (Subtype.ext hcq ▸ hc)
      exact mem_iUnion.2 ⟨Sum.inl j, hj⟩
  have : Countable C₀ := hC₀c.to_subtype
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hfc hfU
  rcases i with j | c
  · obtain ⟨c, hci, hcC⟩ := hC₀d.inter_open_nonempty _ isOpen_interior hi
    have h₁ : (c : Cantor) ∈ K j := interior_subset (s := f (Sum.inl j)) hci
    exact disjoint_left.1 (hKd j) h₁ ⟨c, hcC, rfl⟩
  · obtain ⟨q, hq⟩ := hi
    have hqc : q = c.val := interior_subset hq
    subst hqc
    obtain ⟨V, hV, hVeq⟩ := isOpen_induced_iff.1 (isOpen_interior (s := f (Sum.inr c)))
    have hqV : (c.val : Cantor) ∈ V := by
      have : c.val ∈ Subtype.val ⁻¹' V := hVeq ▸ hq
      exact this
    obtain ⟨y, ⟨hyV, hyQ⟩, hyq⟩ :=
      accPt_iff_nhds.1 (hQp.preperfect c.val c.val.property) V (hV.mem_nhds hqV)
    have : (⟨y, hyQ⟩ : Q) ∈ f (Sum.inr c) := by
      apply interior_subset
      rw [← hVeq]
      exact hyV
    exact hyq (congrArg Subtype.val this)

/-- The embedding of `X^ℕ` into `ℕ → ℕ → Bool`. -/
def incl (Y : Set Cantor) (w : ℕ → (Yᶜ : Set Cantor)) : Z := fun i ↦ (w i).val

theorem continuous_incl : Continuous (incl Y) :=
  continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)

theorem incl_injective : Function.Injective (incl Y) :=
  fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)

theorem range_incl : range (incl Y) = rows Y := by
  ext z
  exact ⟨fun ⟨w, hw⟩ i ↦ hw ▸ (w i).property, fun hz ↦ ⟨fun i ↦ ⟨z i, hz i⟩, rfl⟩⟩

/-- The countable power of the complement of `Y` is countable dense homogeneous. -/
theorem cdh_power (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    IsCountablyDenseHomogeneous (ℕ → (Yᶜ : Set Cantor)) := by
  refine ⟨inferInstance, fun D₁ D₂ h₁ hd₁ h₂ hd₂ ↦ ?_⟩
  have hdr : DenseRange (incl Y) := by
    rw [DenseRange, range_incl]
    exact dense_rows hY
  obtain ⟨h, hP, hAB⟩ := exists_homeomorph_match (P := rows Y) (A := incl Y '' D₁)
    (B := incl Y '' D₂) (fun qs ps _ hz ↦ move_mem_rows hs qs ps hz)
    (range_incl (Y := Y) ▸ image_subset_range _ _) (range_incl (Y := Y) ▸ image_subset_range _ _)
    (h₁.image _) (h₂.image _) (hdr.dense_image continuous_incl hd₁)
    (hdr.dense_image continuous_incl hd₂) (rows_control hL)
  have hrow : ∀ w, incl Y w ∈ rows Y := fun w ↦ range_incl (Y := Y) ▸ mem_range_self w
  have hmem : ∀ w i, h (incl Y w) i ∈ (Yᶜ : Set Cantor) := fun w ↦ by
    have := mem_image_of_mem h (hrow w)
    rw [hP] at this
    exact this
  have hmem' : ∀ w i, h.symm (incl Y w) i ∈ (Yᶜ : Set Cantor) := by
    intro w
    obtain ⟨x, hx, hxw⟩ : incl Y w ∈ h '' rows Y := hP.symm ▸ hrow w
    rw [← hxw, h.symm_apply_apply]
    exact hx
  let Φ : (ℕ → (Yᶜ : Set Cantor)) ≃ₜ (ℕ → (Yᶜ : Set Cantor)) :=
    { toFun := fun w i ↦ ⟨h (incl Y w) i, hmem w i⟩
      invFun := fun w i ↦ ⟨h.symm (incl Y w) i, hmem' w i⟩
      left_inv := fun w ↦ funext fun i ↦ Subtype.ext <| by
        change h.symm (h (incl Y w)) i = (w i).val
        rw [h.symm_apply_apply]
        rfl
      right_inv := fun w ↦ funext fun i ↦ Subtype.ext <| by
        change h (h.symm (incl Y w)) i = (w i).val
        rw [h.apply_symm_apply]
        rfl
      continuous_toFun := continuous_pi fun i ↦ Continuous.subtype_mk
        ((continuous_apply i).comp (h.continuous.comp continuous_incl)) _
      continuous_invFun := continuous_pi fun i ↦ Continuous.subtype_mk
        ((continuous_apply i).comp (h.symm.continuous.comp continuous_incl)) _ }
  refine ⟨Φ, incl_injective.image_injective ?_⟩
  rw [image_image, ← hAB, image_image]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end

end _Consolidated_002
