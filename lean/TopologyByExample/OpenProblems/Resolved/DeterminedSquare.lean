/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Spaces.SequentialFan

/-!
# A countable determining cover by closed metrizable sets with a square of uncountable tightness

One summand is the sequential fan with vertex `∞` and points `(m, k)`. The other consists of a
point `q`, points `z_λ` for `λ = (n, h)` with `n` a natural number and `h : ℕ → ℕ`, and isolated
points `y_{λ, m}`. Here `y_{λ, m}` converges to `z_λ`, and a neighbourhood of `q` contains all
`z_λ` whose first index is large, together with their neighbourhoods. The fan is determined by its
convergent spines, and the second space is determined by the closed metrizable set of `q` and all
`z_λ` together with the sums of the convergent sequences of a given first index.

In the product consider the points `((m, h m), y_{λ, m})`. The point `(∞, q)` is in their closure,
but no countable subset has it in its closure, since countably many functions `h` are eventually
dominated by a single one. This refutes the statement of TBE-OP-2674, a question of Liu and Tanaka.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DeterminedSquare

/-- A subspace whose topology is given by countably many locally constant functions is
metrizable. -/
private theorem metrizable_of_labels {X D : Type} [TopologicalSpace X] [T1Space X] (P : Set X)
    (f : ℕ → X → D) (h1 : ∀ i, ∀ x ∈ P, ∃ O, IsOpen O ∧ x ∈ O ∧ ∀ y ∈ O ∩ P, f i y = f i x)
    (h2 : ∀ x ∈ P, ∀ O, IsOpen O → x ∈ O → ∃ i, ∀ y ∈ P, f i y = f i x → y ∈ O) :
    MetrizableSpace P := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  let g : P → ℕ → D := fun x i => f i x
  have hg : Continuous g := by
    refine continuous_pi fun i => ?_
    refine (IsLocallyConstant.iff_exists_open _).mpr (fun x => ?_) |>.continuous
    obtain ⟨O, hO, hx, h⟩ := h1 i x.val x.property
    exact ⟨Subtype.val ⁻¹' O, hO.preimage continuous_subtypeVal, hx,
      fun y hy => h y.val ⟨hy, y.property⟩⟩
  have hi : IsInducing g := by
    refine isInducing_iff_nhds.mpr fun x => le_antisymm (hg.tendsto x).le_comap ?_
    intro U hU
    obtain ⟨V, hV, hVU⟩ := mem_nhds_subtype _ _ _ |>.mp hU
    obtain ⟨O, hOV, hO, hx⟩ := mem_nhds_iff.mp hV
    obtain ⟨i, hi⟩ := h2 x.val x.property O hO hx
    refine mem_comap.mpr ⟨{u | u i = g x i}, ?_, fun y hy => hVU (hOV (hi y.val y.property hy))⟩
    have ho : IsOpen ((fun u : ℕ → D => u i) ⁻¹' {g x i}) :=
      (isOpen_discrete _).preimage (continuous_apply i)
    exact ho.mem_nhds rfl
  have he : IsEmbedding g := ⟨hi, hi.injective⟩
  exact he.metrizableSpace

/-! ### The second space -/

private abbrev Index : Type := ℕ × (ℕ → ℕ)

private inductive Q : Type
  | q
  | z (l : Index)
  | y (l : Index) (m : ℕ)

private instance : TopologicalSpace Q where
  IsOpen O := (∀ l, Q.z l ∈ O → ∃ i, ∀ m ≥ i, Q.y l m ∈ O) ∧
    (Q.q ∈ O → ∃ i, ∀ l : Index, i ≤ l.1 → Q.z l ∈ O)
  isOpen_univ := ⟨fun _ _ => ⟨0, fun _ _ => trivial⟩, fun _ => ⟨0, fun _ _ => trivial⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hU'⟩ ⟨hV, hV'⟩
    constructor
    · intro l hl
      obtain ⟨i, hi⟩ := hU l hl.1
      obtain ⟨j, hj⟩ := hV l hl.2
      exact ⟨max i j, fun m hm => ⟨hi m (le_of_max_le_left hm), hj m (le_of_max_le_right hm)⟩⟩
    · intro hq
      obtain ⟨i, hi⟩ := hU' hq.1
      obtain ⟨j, hj⟩ := hV' hq.2
      exact ⟨max i j, fun m hm => ⟨hi m (le_of_max_le_left hm), hj m (le_of_max_le_right hm)⟩⟩
  isOpen_sUnion := by
    intro 𝒮 h
    constructor
    · rintro l ⟨U, hU, hl⟩
      exact ((h U hU).1 l hl).imp fun i hi m hm => ⟨U, hU, hi m hm⟩
    · rintro ⟨U, hU, hl⟩
      exact ((h U hU).2 hl).imp fun i hi m hm => ⟨U, hU, hi m hm⟩

private theorem isOpen_Q {O : Set Q} : IsOpen O ↔
    (∀ l, Q.z l ∈ O → ∃ i, ∀ m ≥ i, Q.y l m ∈ O) ∧
      (Q.q ∈ O → ∃ i, ∀ l : Index, i ≤ l.1 → Q.z l ∈ O) := Iff.rfl

private theorem isOpen_y (l : Index) (m : ℕ) : IsOpen {Q.y l m} := by
  refine isOpen_Q.mpr ⟨fun l' h => ?_, fun h => ?_⟩ <;> cases h

private instance : T1Space Q := by
  refine ⟨fun x => isOpen_compl_iff.mp (isOpen_Q.mpr ⟨fun l _ => ?_, fun _ => ?_⟩)⟩
  · cases x with
    | q => exact ⟨0, fun m _ => by simp⟩
    | z l' => exact ⟨0, fun m _ => by simp⟩
    | y l' m' =>
      refine ⟨m' + 1, fun m hm => ?_⟩
      simp only [mem_compl_iff, mem_singleton_iff, Q.y.injEq, not_and]
      intro _ h
      lia
  · cases x with
    | q => exact ⟨0, fun l _ => by simp⟩
    | y l' m' => exact ⟨0, fun l _ => by simp⟩
    | z l' =>
      refine ⟨l'.1 + 1, fun l hl => ?_⟩
      simp only [mem_compl_iff, mem_singleton_iff, Q.z.injEq]
      rintro rfl
      lia

/-- The basic neighbourhood of `z l`. -/
private def tail (l : Index) (i : ℕ) : Set Q := {x | x = Q.z l ∨ ∃ m ≥ i, x = Q.y l m}

/-- The basic neighbourhood of `q`. -/
private def cone (i : ℕ) (g : Index → ℕ) : Set Q :=
  {x | x = Q.q ∨ ∃ l : Index, i ≤ l.1 ∧ x ∈ tail l (g l)}

private theorem z_mem_tail {l l' : Index} {i : ℕ} : Q.z l' ∈ tail l i ↔ l' = l := by simp [tail]

private theorem y_mem_tail {l l' : Index} {i m : ℕ} : Q.y l' m ∈ tail l i ↔ l' = l ∧ i ≤ m := by
  simp only [tail, mem_ofPred_eq, reduceCtorEq, false_or, Q.y.injEq]
  exact ⟨fun ⟨k, hk, h, h'⟩ => ⟨h, h' ▸ hk⟩, fun ⟨h, h'⟩ => ⟨m, h', h, rfl⟩⟩

private theorem q_notMem_tail {l : Index} {i : ℕ} : Q.q ∉ tail l i := by simp [tail]

private theorem q_mem_cone {i : ℕ} {g : Index → ℕ} : Q.q ∈ cone i g := Or.inl rfl

private theorem z_mem_cone {l : Index} {i : ℕ} {g : Index → ℕ} : Q.z l ∈ cone i g ↔ i ≤ l.1 := by
  simp only [cone, mem_ofPred_eq, reduceCtorEq, false_or, z_mem_tail]
  exact ⟨fun ⟨k, hk, h⟩ => h ▸ hk, fun h => ⟨l, h, rfl⟩⟩

private theorem y_mem_cone {l : Index} {i m : ℕ} {g : Index → ℕ} :
    Q.y l m ∈ cone i g ↔ i ≤ l.1 ∧ g l ≤ m := by
  simp only [cone, mem_ofPred_eq, reduceCtorEq, false_or, y_mem_tail]
  exact ⟨fun ⟨k, hk, h, h'⟩ => ⟨h ▸ hk, h ▸ h'⟩, fun h => ⟨l, h.1, rfl, h.2⟩⟩

private theorem isClopen_tail (l : Index) (i : ℕ) : IsClopen (tail l i) := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_Q.mpr ⟨fun l' h => ⟨0, fun m _ h' => ?_⟩, fun _ => ?_⟩)
    · exact h (z_mem_tail.mpr (y_mem_tail.mp h').1)
    · refine ⟨l.1 + 1, fun l' hl' h' => ?_⟩
      rw [z_mem_tail.mp h'] at hl'
      lia
  · refine isOpen_Q.mpr ⟨fun l' h => ⟨i, fun m hm => ?_⟩, fun h => (q_notMem_tail h).elim⟩
    exact y_mem_tail.mpr ⟨z_mem_tail.mp h, hm⟩

private theorem isClopen_cone (i : ℕ) (g : Index → ℕ) : IsClopen (cone i g) := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_Q.mpr ⟨fun l h => ⟨0, fun m _ h' => ?_⟩, fun h => ?_⟩)
    · exact h (z_mem_cone.mpr (y_mem_cone.mp h').1)
    · exact (h q_mem_cone).elim
  · refine isOpen_Q.mpr ⟨fun l h => ⟨g l, fun m hm => ?_⟩, fun _ => ⟨i, fun l hl => ?_⟩⟩
    · exact y_mem_cone.mpr ⟨z_mem_cone.mp h, hm⟩
    · exact z_mem_cone.mpr hl

private theorem exists_cone {O : Set Q} (hO : IsOpen O) (h : Q.q ∈ O) :
    ∃ i g, cone i g ⊆ O := by
  classical
  obtain ⟨i, hi⟩ := (isOpen_Q.mp hO).2 h
  have hg (l : Index) : ∃ j, i ≤ l.1 → ∀ m ≥ j, Q.y l m ∈ O := by
    by_cases hl : i ≤ l.1
    · exact ((isOpen_Q.mp hO).1 l (hi l hl)).imp fun j hj _ => hj
    · exact ⟨0, fun h => (hl h).elim⟩
  choose g hg using hg
  refine ⟨i, g, fun x hx => ?_⟩
  cases x with
  | q => exact h
  | z l => exact hi l (z_mem_cone.mp hx)
  | y l m => exact hg l (y_mem_cone.mp hx).1 m (y_mem_cone.mp hx).2

private instance : RegularSpace Q := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU => ?_
  obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
  cases x with
  | q =>
    obtain ⟨i, g, h⟩ := exists_cone hO hx
    exact ⟨cone i g, (isClopen_cone i g).isOpen.mem_nhds q_mem_cone, (isClopen_cone i g).isClosed,
      h.trans hOU⟩
  | z l =>
    obtain ⟨i, hi⟩ := (isOpen_Q.mp hO).1 l hx
    refine ⟨tail l i, (isClopen_tail l i).isOpen.mem_nhds (z_mem_tail.mpr rfl),
      (isClopen_tail l i).isClosed, fun y hy => hOU ?_⟩
    rcases hy with rfl | ⟨m, hm, rfl⟩
    exacts [hx, hi m hm]
  | y l m =>
    exact ⟨{Q.y l m}, (isOpen_y l m).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (hOU hx)⟩

/-! ### The sum and its determining cover -/

private abbrev X : Type := SequentialFan ⊕ Q

private def spine (n : ℕ) : Set X := {x | x = .inl .vertex ∨ ∃ k, x = .inl (.pt n k)}

private def base : Set X := {x | x = .inr .q ∨ ∃ l, x = .inr (.z l)}

private def level (n : ℕ) : Set X :=
  {x | ∃ l : Index, l.1 = n ∧ (x = .inr (.z l) ∨ ∃ m, x = .inr (.y l m))}

private theorem isClosed_spine (n : ℕ) : IsClosed (spine n) := by
  refine isClosed_sum_iff.mpr ⟨SequentialFan.isClosed_of_vertex_mem (Or.inl rfl), ?_⟩
  convert isClosed_empty using 1
  ext x
  simp [spine]

private theorem isClosed_base : IsClosed base := by
  refine isClosed_sum_iff.mpr ⟨?_, ?_⟩
  · convert isClosed_empty using 1
    ext x
    simp [base]
  · refine isOpen_compl_iff.mp (isOpen_Q.mpr ⟨fun l h => ?_, fun h => ?_⟩)
    · exact (h (Or.inr ⟨l, rfl⟩)).elim
    · exact (h (Or.inl rfl)).elim

private theorem isClosed_level (n : ℕ) : IsClosed (level n) := by
  refine isClosed_sum_iff.mpr ⟨?_, ?_⟩
  · convert isClosed_empty using 1
    ext x
    simp [level]
  · refine isOpen_compl_iff.mp (isOpen_Q.mpr ⟨fun l h => ⟨0, fun m _ h' => ?_⟩, fun _ => ?_⟩)
    · obtain ⟨l', hl', h' | ⟨m', h'⟩⟩ := h'
      · cases h'
      · cases h'
        exact h ⟨l, hl', Or.inl rfl⟩
    · refine ⟨n + 1, fun l hl h' => ?_⟩
      obtain ⟨l', hl', h' | ⟨m', h'⟩⟩ := h'
      · cases h'
        lia
      · cases h'

private theorem isOpen_inl_image {U : Set SequentialFan} (hU : IsOpen U) :
    IsOpen (Sum.inl '' U : Set X) := isOpenMap_inl U hU

private theorem isOpen_inr_image {U : Set Q} (hU : IsOpen U) :
    IsOpen (Sum.inr '' U : Set X) := isOpenMap_inr U hU

private theorem metrizable_spine (n : ℕ) : MetrizableSpace (spine n) := by
  classical
  refine metrizable_of_labels (D := Option ℕ) _ (fun i x => match x with
    | .inl (some (_, k)) => if k < i then some k else none
    | _ => none) ?_ ?_
  · rintro i _ (rfl | ⟨k, rfl⟩)
    · refine ⟨Sum.inl '' ({.vertex} ∪ {x | ∀ k, x = .pt n k → i ≤ k}),
        isOpen_inl_image (SequentialFan.isOpen_of_vertex_mem fun m => ?_),
        ⟨_, Or.inl rfl, rfl⟩, ?_⟩
      · refine (finite_Iio i).subset fun k hk => ?_
        by_contra h
        refine hk (Or.inr fun k' hk' => ?_)
        rw [← (SequentialFan.pt_inj.mp hk').2]
        exact not_lt.mp h
      · rintro _ ⟨⟨x, hx, rfl⟩, h | ⟨k, h⟩⟩
        · rw [h]
        · cases h
          rcases hx with hx | hx
          · cases hx
          · exact ite_eq_right (not_lt.mpr (hx k rfl))
    · refine ⟨{.inl (.pt n k)}, ?_, rfl, ?_⟩
      · rw [← image_singleton]
        exact isOpen_inl_image (SequentialFan.isOpen_singleton_pt n k)
      · rintro _ ⟨rfl, -⟩
        rfl
  · rintro _ (rfl | ⟨k, rfl⟩) O hO hx
    · have hfin := SequentialFan.isOpen_iff.mp (isOpen_sum_iff.mp hO).1 hx n
      obtain ⟨i, hi⟩ := hfin.bddAbove
      refine ⟨i + 1, ?_⟩
      rintro _ (rfl | ⟨k, rfl⟩) hk
      · exact hx
      · by_contra h
        have hki : k < i + 1 := Nat.lt_succ_of_le (hi h)
        have hk' : (if k < i + 1 then some k else none) = none := hk
        rw [ite_eq_left hki] at hk'
        cases hk'
    · refine ⟨k + 1, ?_⟩
      have h0 : (if k < k + 1 then some k else none) = some k := ite_eq_left (Nat.lt_succ_self k)
      rintro _ (rfl | ⟨k', rfl⟩) hk
      · have hk' : none = (if k < k + 1 then some k else none) := hk
        rw [h0] at hk'
        cases hk'
      · have hk' : (if k' < k + 1 then some k' else none) =
          (if k < k + 1 then some k else none) := hk
        rw [h0] at hk'
        split_ifs at hk'
        cases hk'
        exact hx

private theorem metrizable_base : MetrizableSpace base := by
  classical
  refine metrizable_of_labels (D := Option Index) _ (fun i x => match x with
    | .inr (.z l) => if l.1 < i then some l else none
    | _ => none) ?_ ?_
  · rintro i _ (rfl | ⟨l, rfl⟩)
    · refine ⟨Sum.inr '' cone i 0, isOpen_inr_image (isClopen_cone i 0).isOpen,
        ⟨_, q_mem_cone, rfl⟩, ?_⟩
      rintro _ ⟨⟨x, hx, rfl⟩, h | ⟨l, h⟩⟩
      · rw [h]
      · cases h
        exact ite_eq_right (not_lt.mpr (z_mem_cone.mp hx))
    · refine ⟨Sum.inr '' tail l 0, isOpen_inr_image (isClopen_tail l 0).isOpen,
        ⟨_, z_mem_tail.mpr rfl, rfl⟩, ?_⟩
      rintro _ ⟨⟨x, hx, rfl⟩, h | ⟨l, h⟩⟩
      · cases h
        exact (q_notMem_tail hx).elim
      · cases h
        rw [z_mem_tail.mp hx]
  · rintro _ (rfl | ⟨l, rfl⟩) O hO hx
    · obtain ⟨i, hi⟩ := (isOpen_Q.mp (isOpen_sum_iff.mp hO).2).2 hx
      refine ⟨i, ?_⟩
      rintro _ (rfl | ⟨l, rfl⟩) hk
      · exact hx
      · refine hi l (not_lt.mp fun h => ?_)
        have hk' : (if l.1 < i then some l else none) = none := hk
        rw [ite_eq_left h] at hk'
        cases hk'
    · refine ⟨l.1 + 1, ?_⟩
      have h0 : (if l.1 < l.1 + 1 then some l else none) = some l :=
        ite_eq_left (Nat.lt_succ_self _)
      rintro _ (rfl | ⟨l', rfl⟩) hk
      · have hk' : none = (if l.1 < l.1 + 1 then some l else none) := hk
        rw [h0] at hk'
        cases hk'
      · have hk' : (if l'.1 < l.1 + 1 then some l' else none) =
          (if l.1 < l.1 + 1 then some l else none) := hk
        rw [h0] at hk'
        split_ifs at hk'
        cases hk'
        exact hx

private theorem metrizable_level (n : ℕ) : MetrizableSpace (level n) := by
  classical
  refine metrizable_of_labels (D := Option (Index × Option ℕ)) _ (fun i x => match x with
    | .inr (.z l) => some (l, none)
    | .inr (.y l m) => if m < i then some (l, some m) else some (l, none)
    | _ => none) ?_ ?_
  · rintro i _ ⟨l, hl, rfl | ⟨m, rfl⟩⟩
    · refine ⟨Sum.inr '' tail l i, isOpen_inr_image (isClopen_tail l i).isOpen,
        ⟨_, z_mem_tail.mpr rfl, rfl⟩, ?_⟩
      rintro _ ⟨⟨x, hx, rfl⟩, l', hl', h | ⟨m, h⟩⟩
      · cases h
        rw [z_mem_tail.mp hx]
      · cases h
        obtain ⟨rfl, hm⟩ := y_mem_tail.mp hx
        exact ite_eq_right (not_lt.mpr hm)
    · refine ⟨{.inr (.y l m)}, ?_, rfl, ?_⟩
      · rw [← image_singleton]
        exact isOpen_inr_image (isOpen_y l m)
      · rintro _ ⟨rfl, -⟩
        rfl
  · rintro _ ⟨l, hl, rfl | ⟨m, rfl⟩⟩ O hO hx
    · obtain ⟨i, hi⟩ := (isOpen_Q.mp (isOpen_sum_iff.mp hO).2).1 l hx
      refine ⟨i, ?_⟩
      rintro _ ⟨l', hl', rfl | ⟨m, rfl⟩⟩ hk
      · have hk' : some (l', (none : Option ℕ)) = some (l, none) := hk
        cases hk'
        exact hx
      · have hk' : (if m < i then some (l', some m) else some (l', none)) = some (l, none) := hk
        split_ifs at hk' with hmi
        · cases hk'
        · cases hk'
          exact hi m (not_lt.mp hmi)
    · refine ⟨m + 1, ?_⟩
      have h0 : (if m < m + 1 then some (l, some m) else some (l, none)) = some (l, some m) :=
        ite_eq_left (Nat.lt_succ_self _)
      rintro _ ⟨l', hl', rfl | ⟨m', rfl⟩⟩ hk
      · have hk' : some (l', (none : Option ℕ)) =
          (if m < m + 1 then some (l, some m) else some (l, none)) := hk
        rw [h0] at hk'
        cases hk'
      · have hk' : (if m' < m + 1 then some (l', some m') else some (l', none)) =
          (if m < m + 1 then some (l, some m) else some (l, none)) := hk
        rw [h0] at hk'
        split_ifs at hk'
        · cases hk'
          exact hx
        · cases hk'

private def cover : Set (Set X) := insert base (range spine ∪ range level)

private theorem local_trace {P U : Set X} (h : IsOpen ((Subtype.val : P → X) ⁻¹' U)) {x : X}
    (hxP : x ∈ P) (hxU : x ∈ U) : ∃ O, IsOpen O ∧ x ∈ O ∧ O ∩ P ⊆ U := by
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.mp h
  refine ⟨O, hO, ?_, fun y hy => ?_⟩
  · exact (Set.ext_iff.mp hOU ⟨x, hxP⟩).mpr hxU
  · exact (Set.ext_iff.mp hOU ⟨y, hy.2⟩).mp hy.1

private theorem determining : Opit2Ch01To17.IsDeterminingCover cover := by
  constructor
  · refine eq_univ_of_forall fun x => ?_
    rcases x with x | x
    · rcases SequentialFan.eq_vertex_or_exists_pt x with rfl | ⟨m, k, rfl⟩
      · exact ⟨spine 0, Or.inr (Or.inl ⟨0, rfl⟩), Or.inl rfl⟩
      · exact ⟨spine m, Or.inr (Or.inl ⟨m, rfl⟩), Or.inr ⟨k, rfl⟩⟩
    · cases x with
      | q => exact ⟨base, Or.inl rfl, Or.inl rfl⟩
      | z l => exact ⟨base, Or.inl rfl, Or.inr ⟨l, rfl⟩⟩
      | y l m => exact ⟨level l.1, Or.inr (Or.inr ⟨l.1, rfl⟩), l, rfl, Or.inr ⟨m, rfl⟩⟩
  · intro U
    refine ⟨fun h P _ => h.preimage continuous_subtypeVal, fun h => ?_⟩
    refine isOpen_sum_iff.mpr ⟨SequentialFan.isOpen_iff.mpr fun hv m => ?_, isOpen_Q.mpr ⟨?_, ?_⟩⟩
    · obtain ⟨O, hO, hvO, hOU⟩ := local_trace (h (spine m) (Or.inr (Or.inl ⟨m, rfl⟩)))
        (Or.inl rfl) hv
      refine (SequentialFan.isOpen_iff.mp (isOpen_sum_iff.mp hO).1 hvO m).subset fun k hk hk' => ?_
      exact hk (hOU ⟨hk', Or.inr ⟨k, rfl⟩⟩)
    · intro l hl
      obtain ⟨O, hO, hvO, hOU⟩ := local_trace (h (level l.1) (Or.inr (Or.inr ⟨l.1, rfl⟩)))
        ⟨l, rfl, Or.inl rfl⟩ hl
      obtain ⟨i, hi⟩ := (isOpen_Q.mp (isOpen_sum_iff.mp hO).2).1 l hvO
      exact ⟨i, fun m hm => hOU ⟨hi m hm, l, rfl, Or.inr ⟨m, rfl⟩⟩⟩
    · intro hq
      obtain ⟨O, hO, hvO, hOU⟩ := local_trace (h base (Or.inl rfl)) (Or.inl rfl) hq
      obtain ⟨i, hi⟩ := (isOpen_Q.mp (isOpen_sum_iff.mp hO).2).2 hvO
      exact ⟨i, fun l hl => hOU ⟨hi l hl, Or.inr ⟨l, rfl⟩⟩⟩

/-! ### The square -/

private def pt (l : Index) (m : ℕ) : X × X := (.inl (.pt m (l.2 m)), .inr (.y l m))

private def corner : X × X := (.inl .vertex, .inr .q)

private theorem corner_mem : corner ∈ closure (range fun p : Index × ℕ => pt p.1 p.2) := by
  refine mem_closure_iff_nhds.mpr fun t ht => ?_
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.mp ht
  obtain ⟨U, hUu, hU, hxU⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hVv, hV, hxV⟩ := mem_nhds_iff.mp hv
  have hf (m : ℕ) : ∃ k, Sum.inl (SequentialFan.pt m k) ∈ U := by
    have := SequentialFan.isOpen_iff.mp (isOpen_sum_iff.mp hU).1 hxU m
    obtain ⟨k, hk⟩ := this.infinite_compl.nonempty
    exact ⟨k, not_not.mp hk⟩
  choose f hf using hf
  have hV' := isOpen_Q.mp (isOpen_sum_iff.mp hV).2
  obtain ⟨i, hi⟩ := hV'.2 hxV
  obtain ⟨j, hj⟩ := hV'.1 (i, f) (hi (i, f) le_rfl)
  exact ⟨pt (i, f) j, huv ⟨hUu (hf j), hVv (hj j le_rfl)⟩, ((i, f), j), rfl⟩

private theorem corner_notMem {B : Set (X × X)} (hB : B.Countable)
    (hBA : B ⊆ range fun p : Index × ℕ => pt p.1 p.2) : corner ∉ closure B := by
  classical
  have hex (b : X × X) : ∃ p : Index × ℕ, b ∈ B → pt p.1 p.2 = b := by
    by_cases hb : b ∈ B
    · exact (hBA hb).imp fun p hp _ => hp
    · exact ⟨default, fun h => (hb h).elim⟩
  choose r hr using hex
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp (hB.image fun b => (r b).1)
  let f : ℕ → ℕ := fun m => (Finset.range (m + 1)).sup (fun k => (e k).2 m) + 1
  have hf (k m : ℕ) (hkm : k ≤ m) : (e k).2 m < f m :=
    Nat.lt_succ_of_le (Finset.le_sup (f := fun k => (e k).2 m)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hkm)))
  let g : Index → ℕ := fun l => if h : ∃ k, e k = l then h.choose else 0
  have hg (l : Index) (hl : l ∈ range e) (m : ℕ) (hm : g l ≤ m) : l.2 m < f m := by
    have h : ∃ k, e k = l := hl
    have h1 : g l = h.choose := dite_eq_left h
    have h2 := hf h.choose m (h1 ▸ hm)
    rwa [h.choose_spec] at h2
  let U : Set X := Sum.inl '' {x : SequentialFan | ∀ m k, x = .pt m k → f m ≤ k}
  let V : Set X := Sum.inr '' cone 0 g
  have hU : IsOpen U := by
    refine isOpen_inl_image (SequentialFan.isOpen_of_vertex_mem fun m => ?_)
    refine (finite_Iio (f m)).subset fun k hk => ?_
    by_contra h
    refine hk fun m' k' hk' => ?_
    obtain ⟨rfl, rfl⟩ := SequentialFan.pt_inj.mp hk'
    exact not_lt.mp h
  have hV : IsOpen V := isOpen_inr_image (isClopen_cone 0 g).isOpen
  intro hc
  have hxU : (.inl .vertex : X) ∈ U :=
    ⟨_, fun m k h => (SequentialFan.vertex_ne_pt m k h).elim, rfl⟩
  obtain ⟨b, ⟨hbU, hbV⟩, hbB⟩ := mem_closure_iff.mp hc (U ×ˢ V) (hU.prod hV)
    ⟨hxU, ⟨_, q_mem_cone, rfl⟩⟩
  have hrb := hr b hbB
  have hl : (r b).1 ∈ range e := he ⟨b, hbB, rfl⟩
  rw [← hrb] at hbU hbV
  obtain ⟨x, hx, hx'⟩ := hbU
  obtain ⟨y, hy, hy'⟩ := hbV
  have h1 := hx (r b).2 ((r b).1.2 (r b).2) (Sum.inl.inj hx')
  have h2 : (Q.y (r b).1 (r b).2) ∈ cone 0 g := Sum.inr.inj hy' ▸ hy
  exact absurd (hg _ hl _ (y_mem_cone.mp h2).2) (not_lt.mpr h1)

/-- A regular `T₁` space with a countable determining cover by closed metrizable subspaces may have
a square of uncountable tightness. -/
theorem op2674 : ¬ Opit2Ch01To17.LiuTanakaCountableDeterminingClosedMetricCoverSquareTightness := by
  intro h
  have ht := h X inferInstance inferInstance ⟨cover, ?_, determining, ?_⟩
  · have hmem : topTightness (X × X) ∈ {κ : Cardinal.{0} | ∀ (A : Set (X × X)) (x : X × X),
        x ∈ closure A → ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B} :=
      csInf_mem ⟨#(X × X), fun A x hx => ⟨A, Subset.rfl, mk_set_le A, hx⟩⟩
    obtain ⟨B, hBA, hB, hx⟩ := hmem _ _ corner_mem
    exact corner_notMem (le_aleph0_iff_set_countable.mp (hB.trans ht)) hBA hx
  · exact ((countable_range _).union (countable_range _)).insert _
  · rintro P (rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact ⟨isClosed_base, metrizable_base⟩
    · exact ⟨isClosed_spine n, metrizable_spine n⟩
    · exact ⟨isClosed_level n, metrizable_level n⟩

end TopologyByExample.OpenProblems.Resolved.DeterminedSquare
