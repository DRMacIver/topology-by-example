import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_22
import Engelking.Ch5.S5_1.I5_1_D_XM_hereditarily_paracompact
open Set Topology
namespace Engelking

-- LOCAL DEF: the space `ℙ` of irrationals, defined in this file only.
/-- Engelking 5.1.32. The space `ℙ` of irrational numbers, as a subspace of `ℝ`
(the complement of the rationals, which are the set `M` of the Michael line). -/
abbrev Irrationals : Type := ↥((Set.range (Rat.cast : ℚ → ℝ))ᶜ : Set ℝ)

/-- The underlying real number of a point of the Michael line (the identity on points). -/
private abbrev mlToReal (x : MichaelLine) : ℝ := x

/-- The identity `X_M → X` is continuous, since `X_M` is finer than `X`. -/
private theorem continuous_modified_val {X : Type} [TopologicalSpace X] (M : Set X) :
    @Continuous (ModifiedSpace X M) X (modifiedSpaceTopology M) _ id :=
  continuous_def.2 fun _ hS => @isOpen_modified_of_isOpen X _ M _ hS

private theorem continuous_michaelLine_val :
    @Continuous MichaelLine ℝ (modifiedSpaceTopology (Set.range (Rat.cast : ℚ → ℝ))) _ mlToReal :=
  continuous_modified_val (Set.range (Rat.cast : ℚ → ℝ))

private theorem continuous_irrationals_val : Continuous (Subtype.val : Irrationals → ℝ) :=
  continuous_subtype_val

/-- The rationals form a closed subset of the Michael line. -/
private theorem isClosed_michaelLine_rat :
    IsClosed {x : MichaelLine | mlToReal x ∈ (Set.range (Rat.cast : ℚ → ℝ))} :=
  isClosed_self_modifiedTopology (Set.range (Rat.cast : ℚ → ℝ))

/-- Engelking 5.1.32. The Michael line `X = ℝ_ℚ` is hereditarily paracompact. The book obtains this
from Example 5.1.22 (the modified topology `X_M` with `M = ℚ`). -/
theorem michaelLine_isHereditarilyParacompact : IsHereditarilyParacompact MichaelLine := by
  exact isHereditarilyParacompact_modifiedSpace _ (isHereditarilyParacompact_of_metrizableSpace (X := ℝ))

/-- Core of the book's argument. If `U` is open in `X × Y` and contains the diagonal `A`, then some
point `(q, y)` with `q` rational lies in the closure of `U`. -/
private theorem exists_rat_mem_closure_of_diagonal_subset (U : Set (MichaelLine × Irrationals))
    (hU : IsOpen U) (hA : ∀ y : Irrationals, (toMichaelLine y.1, y) ∈ U) :
    ∃ (q : ℚ) (y : Irrationals), (toMichaelLine (q : ℝ), y) ∈ closure U := by
  -- For each irrational `y`, a neighbourhood `P y` in `ℙ` such that `{y} × P y ⊆ U`.
  have hP : ∀ y : Irrationals, ∃ P : Set Irrationals, IsOpen P ∧ y ∈ P ∧
      ∀ z ∈ P, (toMichaelLine y.1, z) ∈ U := by
    intro y
    obtain ⟨u, v, -, hv, hau, hyv, huv⟩ := isOpen_prod_iff.1 hU _ _ (hA y)
    exact ⟨v, hv, hyv, fun z hz => huv (mk_mem_prod hau hz)⟩
  choose P hPo hPy hPU using hP
  have : Nonempty Irrationals := ⟨⟨√2, irrational_sqrt_two⟩⟩
  -- A dense sequence `p` in `ℙ`, and for each `y` an index `idx y` with `p (idx y) ∈ P y`.
  obtain ⟨p, hp⟩ := TopologicalSpace.exists_dense_seq Irrationals
  have hidx : ∀ y : Irrationals, ∃ i : ℕ, p i ∈ P y := by
    intro y
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := Dense.exists_mem_open hp (hPo y) ⟨y, hPy y⟩
    exact ⟨i, hi⟩
  choose idx hidx' using hidx
  -- The sets `P_i = {y : idx y = i}` (viewed in `ℝ`) and their closures; `ℝ` is the union of the
  -- closures together with the singletons of rationals, so by Baire one has interior.
  let S : ℕ → Set ℝ := fun i => Subtype.val '' {y : Irrationals | idx y = i}
  let F : ℚ ⊕ ℕ → Set ℝ :=
    Sum.elim (fun q : ℚ => ({(q : ℝ)} : Set ℝ)) (fun i => closure (S i))
  have hFc : ∀ j, IsClosed (F j) := by
    rintro (q | i)
    · exact isClosed_singleton
    · exact isClosed_closure
  have hFU : ⋃ j, F j = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ Set.range (Rat.cast : ℚ → ℝ)
    · obtain ⟨q, rfl⟩ := hx
      exact mem_iUnion.2 ⟨Sum.inl q, rfl⟩
    · exact mem_iUnion.2 ⟨Sum.inr (idx ⟨x, hx⟩), subset_closure ⟨⟨x, hx⟩, rfl, rfl⟩⟩
  obtain ⟨j, hj⟩ := nonempty_interior_of_iUnion_of_closed hFc hFU
  rcases j with q | i
  · exfalso
    obtain ⟨x, hx⟩ := hj
    have hx' : x ∈ interior ({(q : ℝ)} : Set ℝ) := hx
    rw [interior_singleton] at hx'
    exact hx'
  · obtain ⟨_, ⟨q, rfl⟩, hq⟩ := Dense.exists_mem_open Rat.denseRange_cast isOpen_interior hj
    have hqS : (q : ℝ) ∈ closure (S i) := interior_subset hq
    refine ⟨q, p i, ?_⟩
    rw [mem_closure_iff_nhds]
    intro t ht
    rw [nhds_prod_eq, Filter.mem_prod_iff] at ht
    obtain ⟨s, hs, r, hr, hsr⟩ := ht
    obtain ⟨O, hOs, hOo, hqO⟩ := mem_nhds_iff.1 hs
    obtain ⟨V, hVo, K, hK, hOeq⟩ := (isOpen_michaelLine_iff O).1 hOo
    have hUO : ∀ z : ℝ, z ∈ V → toMichaelLine z ∈ O := fun z hz => by
      rw [hOeq]
      exact Or.inl hz
    have hqV : (q : ℝ) ∈ V := by
      rw [hOeq] at hqO
      rcases hqO with h | h
      · exact h
      · exact (hK h ⟨q, rfl⟩).elim
    obtain ⟨x, hxV, hxS⟩ := mem_closure_iff_nhds.1 hqS V (hVo.mem_nhds hqV)
    obtain ⟨y, hyi, rfl⟩ := hxS
    have hyi' : idx y = i := hyi
    have hsmem : toMichaelLine y.1 ∈ s := hOs (hUO _ hxV)
    have hPmem : p i ∈ P y := by
      have h := hidx' y
      rw [hyi'] at h
      exact h
    have hmemU : (toMichaelLine y.1, p i) ∈ U := hPU y (p i) hPmem
    exact ⟨(toMichaelLine y.1, p i), hsr (mk_mem_prod hsmem (mem_of_mem_nhds hr)), hmemU⟩

/-- Engelking 5.1.32. The product of the Michael line with the irrationals is not normal. -/
theorem not_isNormalSpace_michaelLine_prod_irrationals :
    ¬ IsNormalSpace (MichaelLine × Irrationals) := by
  intro hN
  have hf : Continuous (fun p : MichaelLine × Irrationals => mlToReal p.1) :=
    continuous_michaelLine_val.comp continuous_fst
  have hg : Continuous (fun p : MichaelLine × Irrationals => (p.2 : ℝ)) :=
    continuous_irrationals_val.comp continuous_snd
  have hAc : IsClosed {p : MichaelLine × Irrationals | mlToReal p.1 = (p.2 : ℝ)} :=
    isClosed_eq hf hg
  have hBc : IsClosed
      {p : MichaelLine × Irrationals | mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ)} :=
    isClosed_michaelLine_rat.preimage continuous_fst
  have hdisj : {p : MichaelLine × Irrationals | mlToReal p.1 = (p.2 : ℝ)} ∩
      {p : MichaelLine × Irrationals | mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ)} = ∅ := by
    ext p
    constructor
    · rintro ⟨hA, hB⟩
      have hA' : mlToReal p.1 = (p.2 : ℝ) := hA
      have hB' : mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ) := hB
      exact absurd (by rw [← hA']; exact hB' : (p.2 : ℝ) ∈ Set.range (Rat.cast : ℚ → ℝ)) p.2.2
    · intro h
      exact h.elim
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN.2 _ _ hAc hBc hdisj
  have hA : ∀ y : Irrationals, (toMichaelLine y.1, y) ∈ U := fun y =>
    hAU (show (toMichaelLine y.1, y) ∈
      {p : MichaelLine × Irrationals | mlToReal p.1 = (p.2 : ℝ)} from rfl)
  obtain ⟨q, y, hmem⟩ := exists_rat_mem_closure_of_diagonal_subset U hU hA
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hmem V hV
    (hBV (show (toMichaelLine (q : ℝ), y) ∈
      {p : MichaelLine × Irrationals | mlToReal p.1 ∈ Set.range (Rat.cast : ℚ → ℝ)} from ⟨q, rfl⟩))
  have hz : z ∈ U ∩ V := ⟨hzU, hzV⟩
  simp [hUV] at hz

end Engelking
