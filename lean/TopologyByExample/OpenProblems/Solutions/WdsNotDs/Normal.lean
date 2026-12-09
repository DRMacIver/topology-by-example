/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WdsNotDs.Basic

/-!
# A normal space weakly determined by a selection: normality

This file shows that the space `Pt` of `TopologyByExample.OpenProblems.Solutions.WdsNotDs.Basic`
is normal.

* The map `Pt.br` from the Cantor space `ℕ → Bool` is continuous, so the piece `K` of infinite
  sequences is compact.
* `Pt` is T₁, and every string is an isolated point; the rays at strings are clopen.
* Every ray contains, around each of its points, a clopen set, so `Pt` is zero-dimensional and
  hence regular.
* `Pt` is the union of the countable set `Kᶜ` and the compact set `K`, so it is Lindelöf; a
  regular Lindelöf space is normal.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. It is not taken from a published source, is
not claimed as new, and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WdsNotDs

/-! ### The Cantor piece is compact -/

/-- The lexicographic order on sequences: the first difference decides. -/
theorem toLex_lt_iff {c b : ℕ → Bool} :
    toLex c < toLex b ↔ ∃ i, (∀ j < i, c j = b j) ∧ c i < b i :=
  Iff.rfl

/-- The sequences extending a fixed string form a clopen set of the Cantor space. -/
theorem isClopen_setOf_isPre (s : List Bool) : IsClopen {c : ℕ → Bool | IsPre s c} := by
  have h : {c : ℕ → Bool | IsPre s c} =
      ⋂ i : Fin s.length, (fun c : ℕ → Bool => c i) ⁻¹' {s[i]} := by
    ext c
    simp only [mem_ofPred_eq, IsPre, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h i => h i i.isLt, fun h i hi => h ⟨i, hi⟩⟩
  rw [h]
  exact isClopen_iInter_of_finite fun i => (isClopen_discrete _).preimage (continuous_apply _)

/-- The sequences that agree with `b` below `i` and are smaller at `i` form an open set. -/
theorem isOpen_setOf_lt_at (b : ℕ → Bool) (i : ℕ) :
    IsOpen {c : ℕ → Bool | (∀ j < i, c j = b j) ∧ c i < b i} := by
  have h : {c : ℕ → Bool | (∀ j < i, c j = b j) ∧ c i < b i} =
      (⋂ j ∈ Iio i, (fun c : ℕ → Bool => c j) ⁻¹' {b j}) ∩
        (fun c : ℕ → Bool => c i) ⁻¹' {v | v < b i} := by
    ext c
    simp [mem_ofPred_eq]
  rw [h]
  exact ((finite_Iio i).isOpen_biInter fun j _ =>
    (isOpen_discrete _).preimage (continuous_apply j)).inter
      ((isOpen_discrete _).preimage (continuous_apply i))

/-- The sequences that agree with `b` below `i` and are larger at `i` form an open set. -/
theorem isOpen_setOf_gt_at (b : ℕ → Bool) (i : ℕ) :
    IsOpen {c : ℕ → Bool | (∀ j < i, b j = c j) ∧ b i < c i} := by
  have h : {c : ℕ → Bool | (∀ j < i, b j = c j) ∧ b i < c i} =
      (⋂ j ∈ Iio i, (fun c : ℕ → Bool => c j) ⁻¹' {b j}) ∩
        (fun c : ℕ → Bool => c i) ⁻¹' {v | b i < v} := by
    ext c
    simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage, mem_singleton_iff,
      mem_Iio]
    exact ⟨fun ⟨h₁, h₂⟩ => ⟨fun j hj => (h₁ j hj).symm, h₂⟩,
      fun ⟨h₁, h₂⟩ => ⟨fun j hj => (h₁ j hj).symm, h₂⟩⟩
  rw [h]
  exact ((finite_Iio i).isOpen_biInter fun j _ =>
    (isOpen_discrete _).preimage (continuous_apply j)).inter
      ((isOpen_discrete _).preimage (continuous_apply i))

/-- The lexicographic lower ray at `b` is open in the Cantor space. -/
theorem isOpen_lexLt (b : ℕ → Bool) : IsOpen {c : ℕ → Bool | toLex c < toLex b} := by
  have h : {c : ℕ → Bool | toLex c < toLex b} =
      ⋃ i, {c : ℕ → Bool | (∀ j < i, c j = b j) ∧ c i < b i} := by
    ext c
    simp only [mem_ofPred_eq, mem_iUnion]
    exact toLex_lt_iff
  rw [h]
  exact isOpen_iUnion fun i => isOpen_setOf_lt_at b i

/-- The lexicographic upper ray at `b` is open in the Cantor space. -/
theorem isOpen_lexGt (b : ℕ → Bool) : IsOpen {c : ℕ → Bool | toLex b < toLex c} := by
  have h : {c : ℕ → Bool | toLex b < toLex c} =
      ⋃ i, {c : ℕ → Bool | (∀ j < i, b j = c j) ∧ b i < c i} := by
    ext c
    simp only [mem_ofPred_eq, mem_iUnion]
    exact toLex_lt_iff
  rw [h]
  exact isOpen_iUnion fun i => isOpen_setOf_gt_at b i

/-- The preimage of a left ray under `Pt.br` is open. -/
theorem isOpen_preimage_br_rayL (x : Pt) : IsOpen (Pt.br ⁻¹' rayL x) := by
  rcases x with _ | s | b
  · have h : Pt.br ⁻¹' rayL .p = ∅ := by ext c; simp
    rw [h]; exact isOpen_empty
  · have h : Pt.br ⁻¹' rayL (.str s) = {c | IsPre s c} := by ext c; simp
    rw [h]; exact (isClopen_setOf_isPre s).isOpen
  · have h : Pt.br ⁻¹' rayL (.br b) = {c | toLex c < toLex b} := by ext c; simp
    rw [h]; exact isOpen_lexLt b

/-- The preimage of a right ray under `Pt.br` is open. -/
theorem isOpen_preimage_br_rayR (x : Pt) : IsOpen (Pt.br ⁻¹' rayR x) := by
  rcases x with _ | s | b
  · have h : Pt.br ⁻¹' rayR .p = univ := by ext c; simp
    rw [h]; exact isOpen_univ
  · have h : Pt.br ⁻¹' rayR (.str s) = {c | IsPre s c}ᶜ := by ext c; simp
    rw [h]; exact (isClopen_setOf_isPre s).compl.isOpen
  · have h : Pt.br ⁻¹' rayR (.br b) = {c | toLex b < toLex c} := by ext c; simp
    rw [h]; exact isOpen_lexGt b

/-- The inclusion of the Cantor space `ℕ → Bool` (product topology) into `Pt` is continuous. -/
theorem continuous_br : Continuous Pt.br := by
  refine continuous_generateFrom_iff.2 ?_
  rintro g (⟨x, rfl⟩ | ⟨x, rfl⟩)
  · exact isOpen_preimage_br_rayL x
  · exact isOpen_preimage_br_rayR x

/-- The piece `K` of infinite sequences is compact. -/
theorem isCompact_K : IsCompact K := isCompact_range continuous_br

/-! ### Separation and isolated strings -/

/-- The two rays at `x` cover every point other than `x`. -/
theorem rayL_union_rayR (x : Pt) : rayL x ∪ rayR x = {x}ᶜ := by
  ext y
  simp only [rayL, rayR, mem_union, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro (⟨h, -⟩ | ⟨h, -⟩) <;> exact h
  · intro h
    rcases isWeakSelectionMap_psi.2 y x with h' | h'
    · exact Or.inl ⟨h, h'⟩
    · exact Or.inr ⟨h, (isWeakSelectionMap_psi.1 x y).trans h'⟩

/-- The two rays at a point are disjoint. -/
theorem disjoint_rayL_rayR (x : Pt) : Disjoint (rayL x) (rayR x) := by
  refine disjoint_left.2 fun y hL hR => hL.1 ?_
  exact hL.2.symm.trans ((isWeakSelectionMap_psi.1 y x).trans hR.2)

/-- The complement of the left ray at `x` is the right ray together with `x`. -/
theorem compl_rayL (x : Pt) : (rayL x)ᶜ = rayR x ∪ {x} := by
  ext y
  constructor
  · intro h
    by_cases hy : y = x
    · exact Or.inr hy
    · have hy' : y ∈ rayL x ∪ rayR x := (rayL_union_rayR x).symm ▸ hy
      exact Or.inl (hy'.resolve_left h)
  · rintro (hR | rfl)
    · exact fun hL => disjoint_left.1 (disjoint_rayL_rayR x) hL hR
    · exact fun hL => hL.1 rfl

/-- The complement of the right ray at `x` is the left ray together with `x`. -/
theorem compl_rayR (x : Pt) : (rayR x)ᶜ = rayL x ∪ {x} := by
  ext y
  constructor
  · intro h
    by_cases hy : y = x
    · exact Or.inr hy
    · have hy' : y ∈ rayL x ∪ rayR x := (rayL_union_rayR x).symm ▸ hy
      exact Or.inl (hy'.resolve_right h)
  · rintro (hL | rfl)
    · exact fun hR => disjoint_left.1 (disjoint_rayL_rayR x) hL hR
    · exact fun hR => hR.1 rfl

/-- `Pt` is a T₁ space: the complement of a point is the union of the two rays at it. -/
instance : T1Space Pt :=
  ⟨fun x => isOpen_compl_iff.1 (rayL_union_rayR x ▸ (isOpen_rayL x).union (isOpen_rayR x))⟩

/-- Every finite string is an isolated point of `Pt`. -/
theorem isClopen_singleton_str (s : List Bool) : IsClopen {Pt.str s} := by
  classical
  have hfin : {t : List Bool | Encodable.encode t ≤ Encodable.encode s}.Finite :=
    (Set.finite_Iic _).preimage Encodable.encode_injective.injOn
  obtain ⟨u, hu⟩ := hfin.exists_notMem
  simp only [mem_ofPred_eq, not_le] at hu
  set A : Set Pt := Kᶜ ∩ rayL (.str u)
  have hA : IsOpen A := isOpen_compl_K.inter (isOpen_rayL _)
  have hsA : Pt.str s ∈ A := ⟨str_notMem_K s, str_mem_rayL_str.2 hu⟩
  have hAfin : A.Finite := by
    have hfu : {t : List Bool | Encodable.encode t < Encodable.encode u}.Finite :=
      (Set.finite_Iio _).preimage Encodable.encode_injective.injOn
    refine (hfu.image Pt.str).subset ?_
    rintro (_ | t | c) ⟨h₁, h₂⟩
    · exact absurd h₂ p_notMem_rayL_str
    · exact ⟨t, str_mem_rayL_str.1 h₂, rfl⟩
    · exact absurd (br_mem_K c) h₁
  refine ⟨isClosed_singleton, ?_⟩
  rw [← sdiff_sdiff_cancel_left (singleton_subset_iff.2 hsA)]
  exact hA.sdiff (hAfin.subset sdiff_subset).isClosed

/-- The left ray at a string is clopen. -/
theorem isClopen_rayL_str (s : List Bool) : IsClopen (rayL (.str s)) := by
  refine ⟨?_, isOpen_rayL _⟩
  rw [← isOpen_compl_iff, compl_rayL]
  exact (isOpen_rayR _).union (isClopen_singleton_str s).isOpen

/-- The right ray at a string is clopen. -/
theorem isClopen_rayR_str (s : List Bool) : IsClopen (rayR (.str s)) := by
  refine ⟨?_, isOpen_rayR _⟩
  rw [← isOpen_compl_iff, compl_rayR]
  exact (isOpen_rayL _).union (isClopen_singleton_str s).isOpen

/-! ### Zero-dimensionality -/

/-- The cylinder of sequences extending the string `t` is clopen. -/
theorem isClopen_cyl (t : List Bool) : IsClopen (K ∩ rayL (.str t)) :=
  isClopen_K.inter (isClopen_rayL_str t)

/-- The point `p` with the strings that are not prefixes of `b` form a clopen set. -/
theorem isClopen_compl_K_inter_rayL_br (b : ℕ → Bool) : IsClopen (Kᶜ ∩ rayL (.br b)) := by
  refine ⟨?_, isOpen_compl_K.inter (isOpen_rayL _)⟩
  have h : (Kᶜ ∩ rayL (.br b))ᶜ = K ∪ ⋃ (s : List Bool) (_ : IsPre s b), {Pt.str s} := by
    ext (_ | s | c) <;> simp
  rw [← isOpen_compl_iff, h]
  exact isOpen_K.union (isOpen_iUnion fun s => isOpen_iUnion fun _ =>
    (isClopen_singleton_str s).isOpen)

/-- A sequence lies in the cylinder of each of its initial segments. -/
theorem br_mem_cyl (c : ℕ → Bool) (n : ℕ) : Pt.br c ∈ K ∩ rayL (.str (pre c n)) :=
  ⟨br_mem_K c, br_mem_rayL_str.2 (isPre_pre c n)⟩

/-- Each point of a left ray has a clopen neighbourhood inside the ray. -/
theorem exists_isClopen_rayL {x y : Pt} (hy : y ∈ rayL x) :
    ∃ C, IsClopen C ∧ y ∈ C ∧ C ⊆ rayL x := by
  rcases x with _ | s | b
  · rcases y with _ | t | c
    · exact absurd hy p_notMem_rayL_p
    · exact ⟨_, isClopen_singleton_str t, rfl, singleton_subset_iff.2 hy⟩
    · exact absurd hy br_notMem_rayL_p
  · exact ⟨_, isClopen_rayL_str s, hy, subset_rfl⟩
  · rcases y with _ | t | c
    · exact ⟨_, isClopen_compl_K_inter_rayL_br b, ⟨p_notMem_K, hy⟩, inter_subset_right⟩
    · exact ⟨_, isClopen_singleton_str t, rfl, singleton_subset_iff.2 hy⟩
    · obtain ⟨i, hi, hlt⟩ := toLex_lt_iff.1 (br_mem_rayL_br.1 hy)
      refine ⟨_, isClopen_cyl (pre c (i + 1)), br_mem_cyl c _, ?_⟩
      rintro (_ | u | d) ⟨hK, hd⟩
      · exact absurd hK p_notMem_K
      · exact absurd hK (str_notMem_K u)
      · have hd' := isPre_pre_iff.1 (br_mem_rayL_str.1 hd)
        refine br_mem_rayL_br.2 (toLex_lt_iff.2
          ⟨i, fun j hj => (hd' j (by omega)).trans (hi j hj), ?_⟩)
        rw [hd' i (by omega)]
        exact hlt

/-- Each point of a right ray has a clopen neighbourhood inside the ray. -/
theorem exists_isClopen_rayR {x y : Pt} (hy : y ∈ rayR x) :
    ∃ C, IsClopen C ∧ y ∈ C ∧ C ⊆ rayR x := by
  rcases x with _ | s | b
  · exact ⟨K, isClopen_K, rayR_p ▸ hy, rayR_p.symm.subset⟩
  · exact ⟨_, isClopen_rayR_str s, hy, subset_rfl⟩
  · rcases y with _ | t | c
    · exact absurd hy p_notMem_rayR_br
    · exact ⟨_, isClopen_singleton_str t, rfl, singleton_subset_iff.2 hy⟩
    · obtain ⟨i, hi, hlt⟩ := toLex_lt_iff.1 (br_mem_rayR_br.1 hy)
      refine ⟨_, isClopen_cyl (pre c (i + 1)), br_mem_cyl c _, ?_⟩
      rintro (_ | u | d) ⟨hK, hd⟩
      · exact absurd hK p_notMem_K
      · exact absurd hK (str_notMem_K u)
      · have hd' := isPre_pre_iff.1 (br_mem_rayL_str.1 hd)
        refine br_mem_rayR_br.2 (toLex_lt_iff.2
          ⟨i, fun j hj => (hi j hj).trans (hd' j (by omega)).symm, ?_⟩)
        rw [hd' i (by omega)]
        exact hlt

/-- Every neighbourhood of a point of `Pt` contains a clopen neighbourhood of it. -/
theorem exists_isClopen_subset {x : Pt} {S : Set Pt} (hS : S ∈ 𝓝 x) :
    ∃ C, (IsClopen C ∧ x ∈ C) ∧ C ⊆ S := by
  set ι := {C : Set Pt // IsClopen C ∧ x ∈ C}
  set G : Filter Pt := ⨅ C : ι, 𝓟 C.val
  have hdir : Directed (· ≥ ·) fun C : ι => 𝓟 C.val := by
    intro C D
    refine ⟨⟨C.val ∩ D.val, C.property.1.inter D.property.1, C.property.2, D.property.2⟩,
      ?_, ?_⟩ <;>
      simp only [ge_iff_le, principal_mono]
    · exact inter_subset_left
    · exact inter_subset_right
  have hmem : ∀ T : Set Pt, (∃ C, IsClopen C ∧ x ∈ C ∧ C ⊆ T) → T ∈ G := by
    rintro T ⟨C, hC, hxC, hCT⟩
    exact mem_iInf_of_mem ⟨C, hC, hxC⟩ (mem_principal.2 hCT)
  have hle : G ≤ 𝓝 x :=
    le_nhds_selectionTopology psi x G (fun y hy hxy => hmem _ (exists_isClopen_rayL ⟨hy, hxy⟩))
      (fun y hy hxy => hmem _ (exists_isClopen_rayR ⟨hy, hxy⟩))
  have : Nonempty ι := ⟨⟨univ, isClopen_univ, mem_univ x⟩⟩
  obtain ⟨C, hC⟩ := (mem_iInf_of_directed hdir S).1 (hle hS)
  exact ⟨C.val, C.property, mem_principal.1 hC⟩

/-- `Pt` is zero-dimensional: the clopen sets form a base. -/
instance : ZeroDimensionalSpace Pt := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  refine fun x => ⟨fun S => ⟨exists_isClopen_subset, ?_⟩⟩
  rintro ⟨C, ⟨hC, hxC⟩, hCS⟩
  exact mem_of_superset (hC.isOpen.mem_nhds hxC) hCS

/-- `Pt` is regular. -/
theorem regularSpace : RegularSpace Pt := inferInstance

/-! ### Normality -/

/-- `Pt` is Lindelöf: it is the union of the countable set `Kᶜ` and the compact set `K`. -/
instance : LindelofSpace Pt := by
  refine ⟨?_⟩
  have hc : (Kᶜ : Set Pt).Countable := by
    refine ((countable_singleton Pt.p).union (countable_range Pt.str)).mono ?_
    rintro (_ | s | c) h
    · exact Or.inl rfl
    · exact Or.inr ⟨s, rfl⟩
    · exact absurd (br_mem_K c) h
  rw [← compl_union_self K]
  exact hc.isLindelof.union isCompact_K.isLindelof

/-- `Pt` is normal. -/
theorem normalSpace : NormalSpace Pt := inferInstance

end TopologyByExample.OpenProblems.Solutions.WdsNotDs
