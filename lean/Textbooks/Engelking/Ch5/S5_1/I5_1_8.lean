import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_1.I2_1_12
open Set Topology
namespace Engelking

universe u v

/-- The values of the functions of a partition of unity are bounded above by `1`, so the pointwise
supremum over the index set is a real number. -/
private lemma bdd_range_of_le_one {X : Type*} {S : Type*} (a : S → X → ℝ)
    (ha1 : ∀ s x, a s x ≤ 1) (x : X) : BddAbove (Set.range fun s => a s x) :=
  ⟨1, by rintro _ ⟨s, rfl⟩; exact ha1 s x⟩

/-- In a partition of unity every point has some index with positive value. -/
private lemma exists_pos_of_hasSum {X : Type*} {S : Type*} (a : S → X → ℝ)
    (ha0 : ∀ s x, 0 ≤ a s x) (hasum : ∀ x, HasSum (fun s => a s x) 1) (x : X) :
    ∃ s, 0 < a s x := by
  by_contra h
  have h' : ∀ s, a s x = 0 := fun s =>
    le_antisymm (not_lt.1 (fun hs => h ⟨s, hs⟩)) (ha0 s x)
  have h1 : HasSum (fun s => a s x) 0 := by simp [h']
  have := (hasum x).unique h1
  norm_num at this

/-- Local finiteness of the tail: near `x0`, all but finitely many terms of the partition of unity
are smaller than a given positive continuous function `g`. -/
private lemma exists_finite_tail {X : Type*} {S : Type*} [DecidableEq S] [TopologicalSpace X]
    (a : S → X → ℝ)
    (hac : ∀ s, Continuous (a s)) (ha0 : ∀ s x, 0 ≤ a s x)
    (hasum : ∀ x, HasSum (fun s => a s x) 1) (g : X → ℝ) (hg : Continuous g)
    (x0 : X) (hgx : 0 < g x0) :
    ∃ T : Finset S, ∃ U : Set X, IsOpen U ∧ x0 ∈ U ∧
      ∀ x ∈ U, ∀ s, s ∉ T → a s x < g x := by
  obtain ⟨T, hT⟩ := (Filter.Tendsto.eventually (hasum x0)
    (lt_mem_nhds (show 1 - g x0 < 1 by linarith))).exists
  refine ⟨T, {x | 1 - ∑ t ∈ T, a t x < g x}, ?_, ?_, ?_⟩
  · exact isOpen_lt (continuous_const.sub (continuous_finsetSum _ fun t _ => hac t)) hg
  · show 1 - ∑ t ∈ T, a t x0 < g x0
    linarith
  · intro x hx s hsT
    have hle : ∑ i ∈ insert s T, a i x ≤ 1 :=
      sum_le_hasSum _ (fun i _ => ha0 i x) (hasum x)
    rw [Finset.sum_insert hsT] at hle
    have hx' : 1 - ∑ t ∈ T, a t x < g x := hx
    linarith

/-- On a neighbourhood where all terms outside a finite set `T` are dominated by `a s0`, the
supremum of the whole family coincides with the maximum over the finite set `insert s0 T`. -/
private lemma iSup_eq_finset_sup' {X : Type*} {S : Type*} [DecidableEq S] (a : S → X → ℝ)
    (ha0 : ∀ s x, 0 ≤ a s x) (ha1 : ∀ s x, a s x ≤ 1) (s0 : S) (T : Finset S) (x : X)
    (hT : ∀ s, s ∉ T → a s x < a s0 x) :
    (⨆ s, a s x) = (insert s0 T).sup' (Finset.insert_nonempty s0 T) (fun s => a s x) := by
  apply le_antisymm
  · refine Real.iSup_le (fun s => ?_) (le_trans (ha0 s0 x)
      (Finset.le_sup' (fun s => a s x) (Finset.mem_insert_self s0 T)))
    by_cases hsT : s ∈ insert s0 T
    · exact Finset.le_sup' (fun s => a s x) hsT
    · have hsT' : s ∉ T := fun h => hsT (Finset.mem_insert_of_mem h)
      exact (hT s hsT').le.trans (Finset.le_sup' (fun s => a s x) (Finset.mem_insert_self s0 T))
  · apply Finset.sup'_le
    intro s _
    exact le_ciSup (bdd_range_of_le_one a ha1 x) s

/-- The pointwise supremum of a locally finite partition of unity is continuous. -/
private lemma continuous_iSup_of_hasSum {X : Type*} {S : Type*} [DecidableEq S] [TopologicalSpace X]
    (a : S → X → ℝ) (hac : ∀ s, Continuous (a s)) (ha0 : ∀ s x, 0 ≤ a s x)
    (ha1 : ∀ s x, a s x ≤ 1) (hasum : ∀ x, HasSum (fun s => a s x) 1) :
    Continuous fun x => ⨆ s, a s x := by
  refine continuous_iff_continuousAt.2 fun x0 => ?_
  obtain ⟨s0, hs0⟩ := exists_pos_of_hasSum a ha0 hasum x0
  obtain ⟨T, U, hUo, hx0U, hU⟩ :=
    exists_finite_tail a hac ha0 hasum (a s0) (hac s0) x0 hs0
  have hG : Continuous fun x => (insert s0 T).sup' (Finset.insert_nonempty s0 T) (fun s => a s x) :=
    Continuous.finset_sup'_apply _ fun s _ => hac s
  have hEq : Set.EqOn (fun x => ⨆ s, a s x)
      (fun x => (insert s0 T).sup' (Finset.insert_nonempty s0 T) (fun s => a s x)) U :=
    fun x hx => iSup_eq_finset_sup' a ha0 ha1 s0 T x (hU x hx)
  exact (ContinuousOn.congr hG.continuousOn hEq).continuousAt (hUo.mem_nhds hx0U)

/-- Engelking 5.1.8. If an open cover `𝒰` of a space `X` has a partition of unity subordinated to it, then
`𝒰` has an open locally finite refinement. The index type of the partition of unity is arbitrary (in
universe `v`), and the refinement is indexed by a type in the same universe. -/
theorem exists_isOpenCover_locallyFinite_refinement_of_subordinated_partitionOfUnity
    {X : Type u} [TopologicalSpace X] (𝒰 : Set (Set X)) (h𝒰 : IsOpenCoverSet 𝒰)
    {S : Type v} (f : S → X → unitInterval) (hf : IsSubordinatedPartitionOfUnity f 𝒰) :
    ∃ (T : Type v) (B : T → Set X), IsOpenCover B ∧
      IsRefinement B (fun A : 𝒰 => (A : Set X)) ∧ LocallyFiniteFamily B := by
  classical
  -- The open cover hypothesis is not needed: the cover property follows from the partition of unity.
  have _hcover : IsOpenCoverSet 𝒰 := h𝒰
  obtain ⟨⟨hc, hsum⟩, href⟩ := hf
  -- Work with the real-valued functions `f s x`.
  let a : S → X → ℝ := fun s x => (f s x : ℝ)
  have hac : ∀ s, Continuous (a s) := fun s => (hc s).subtype_val
  have ha0 : ∀ s x, 0 ≤ a s x := fun s x => (f s x).2.1
  have ha1 : ∀ s x, a s x ≤ 1 := fun s x => (f s x).2.2
  have hasum : ∀ x, HasSum (fun s => a s x) 1 := hsum
  -- The supremum `F x = ⨆ s, a s x` is continuous and positive.
  have hF : Continuous fun x => ⨆ s, a s x := continuous_iSup_of_hasSum a hac ha0 ha1 hasum
  have hFpos : ∀ x, 0 < ⨆ s, a s x := by
    intro x
    obtain ⟨s, hs⟩ := exists_pos_of_hasSum a ha0 hasum x
    exact lt_of_lt_of_le hs (le_ciSup (bdd_range_of_le_one a ha1 x) s)
  -- The open sets `V s = {x | F x / 2 < f s x}` form the refinement.
  refine ⟨S, fun s => {x : X | (⨆ t, a t x) / 2 < a s x}, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- Cover.
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨s0, _⟩ := exists_pos_of_hasSum a ha0 hasum x
    have : Nonempty S := ⟨s0⟩
    obtain ⟨s, hs⟩ := exists_lt_of_lt_ciSup (half_lt_self (hFpos x))
    exact ⟨s, hs⟩
  · -- Openness.
    intro s
    exact isOpen_lt (hF.div_const 2) (hac s)
  · -- Refinement of `𝒰`.
    intro s
    obtain ⟨A, hA⟩ := href s
    exact ⟨A, fun x hx => hA (lt_of_le_of_lt (le_of_lt (half_pos (hFpos x))) hx)⟩
  · -- Local finiteness.
    intro x0
    obtain ⟨T, U, hUo, hx0U, hU⟩ := exists_finite_tail a hac ha0 hasum
      (fun x => (⨆ t, a t x) / 2) (hF.div_const 2) x0 (half_pos (hFpos x0))
    refine ⟨U, ⟨hUo, hx0U⟩, T.finite_toSet.subset ?_⟩
    rintro s ⟨y, hyU, hyV⟩
    rw [Finset.mem_coe]
    by_contra hsT
    have h3 : a s y < (⨆ t, a t y) / 2 := hU y hyU s hsT
    have h4 : (⨆ t, a t y) / 2 < a s y := hyV
    linarith
