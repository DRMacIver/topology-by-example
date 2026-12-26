/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.Consolidated.FreeBoolean

/-!
# A Lindelöf space with a weakly uniform base that is not first countable

There is a regular Lindelöf `T₁` space with a weakly uniform base that is not first countable. This
answers Problem 1 of Peregudov, from the Oxford 2000 list in the *Problems from Topology
Proceedings*, in the negative.

Let `M` be a set of reals with uncountable complement such that all finite powers of the line `Q`
in which the points outside `M` are isolated are Lindelöf; such sets were constructed by
Przymusiński and by Okunev and Tamano. The space is the sum of the finite powers of `Q` together
with a point `p`; a neighbourhood of `p` contains, for some finite set `a` of isolated points of
`Q`, all tuples in which every point of `a` occurs. A tuple contains only finitely many sets `a`,
so these neighbourhoods belong to a weakly uniform base, and there are uncountably many of them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TuplePoint

open PearlTopologyProceedings2 FreeBoolean FreeBoolean.IsolatedOutside

variable {M : Set ℝ}

/-- The line with the points outside `M` isolated. -/
private abbrev Q (M : Set ℝ) : Type := IsolatedOutside M

private instance : T2Space (Q M) :=
  T2Space.of_injective_continuous toReal.injective continuous_toReal

private instance : RegularSpace (Q M) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  by_cases hx : toReal x ∈ M
  · rw [nhds_of_mem hx] at hs ⊢
    obtain ⟨t, ht, hts⟩ := hs
    obtain ⟨u, hu, huc, hut⟩ := exists_mem_nhds_isClosed_subset ht
    exact ⟨toReal ⁻¹' u, preimage_mem_comap hu, huc.preimage continuous_toReal,
      (preimage_mono hut).trans hts⟩
  · exact ⟨{x}, (isOpen_singleton hx).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.mpr (mem_of_mem_nhds hs)⟩

/-- The tuples. -/
private abbrev Z (M : Set ℝ) : Type := Σ n : ℕ, Fin n → Q M

/-- The tuples and one more point. -/
private inductive X (M : Set ℝ) : Type
  | pt
  | tup (z : Z M)

/-- Every point of `a` occurs in the tuple `z`. -/
private def Occ (a : Finset (Q M)) (z : Z M) : Prop := ∀ b ∈ a, ∃ i, z.2 i = b

/-- The points of `a` are isolated. -/
private def Iso (a : Finset (Q M)) : Prop := ∀ b ∈ a, toReal b ∉ M

private instance : TopologicalSpace (X M) where
  IsOpen U := IsOpen {z | X.tup z ∈ U} ∧
    (X.pt ∈ U → ∃ a : Finset (Q M), Iso a ∧ ∀ z, Occ a z → X.tup z ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨∅, by simp [Iso], fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha, h1⟩ := hU.2 h.1
    obtain ⟨b, hb, h2⟩ := hV.2 h.2
    classical
    refine ⟨a ∪ b, fun c hc ↦ (Finset.mem_union.mp hc).elim (ha c) (hb c), fun z hz ↦
      ⟨h1 z fun c hc ↦ hz c (Finset.mem_union_left _ hc),
        h2 z fun c hc ↦ hz c (Finset.mem_union_right _ hc)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · have : {z | X.tup z ∈ ⋃₀ S} = ⋃ U ∈ S, {z | X.tup z ∈ U} := by
        ext z
        simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hU, h⟩
      obtain ⟨a, ha, h1⟩ := (hS U hU).2 h
      exact ⟨a, ha, fun z hz ↦ ⟨U, hU, h1 z hz⟩⟩

private theorem isOpen_X {U : Set (X M)} : IsOpen U ↔ IsOpen {z | X.tup z ∈ U} ∧
    (X.pt ∈ U → ∃ a : Finset (Q M), Iso a ∧ ∀ z, Occ a z → X.tup z ∈ U) := Iff.rfl

private theorem tup_injective : Function.Injective (X.tup (M := M)) := fun _ _ h ↦ by
  injection h

private theorem continuous_tup : Continuous (X.tup (M := M)) :=
  continuous_def.mpr fun _ hU ↦ hU.1

private theorem isOpenMap_tup : IsOpenMap (X.tup (M := M)) := by
  intro U hU
  refine isOpen_X.mpr ⟨?_, ?_⟩
  · convert hU using 1
    exact preimage_image_eq U tup_injective
  · rintro ⟨z, -, h⟩
    cases h

private theorem isClopen_occ {b : Q M} (hb : toReal b ∉ M) :
    IsClopen {z : Z M | ∃ i, z.2 i = b} := by
  have h1 : IsClopen {b} := ⟨isClosed_singleton, isOpen_singleton hb⟩
  have h2 (n : ℕ) : IsClopen {y : Fin n → Q M | ∃ i, y i = b} := by
    have : {y : Fin n → Q M | ∃ i, y i = b} = ⋃ i, (fun y ↦ y i) ⁻¹' {b} := by
      ext y
      simp
    rw [this]
    exact isClopen_iUnion_of_finite fun i ↦ h1.preimage (continuous_apply i)
  exact ⟨isClosed_sigma_iff.mpr fun n ↦ (h2 n).isClosed, isOpen_sigma_iff.mpr fun n ↦ (h2 n).isOpen⟩

/-- The basic neighbourhoods of the additional point. -/
private def V (a : Finset (Q M)) : Set (X M) := insert X.pt (X.tup '' {z | Occ a z})

private theorem tup_mem_V {a : Finset (Q M)} {z : Z M} : X.tup z ∈ V a ↔ Occ a z := by
  constructor
  · rintro (h | ⟨w, hw, h⟩)
    · cases h
    · exact tup_injective h ▸ hw
  · exact fun h ↦ Or.inr ⟨z, h, rfl⟩

private theorem isClopen_V {a : Finset (Q M)} (ha : Iso a) : IsClopen (V a) := by
  have h : IsClopen {z : Z M | X.tup z ∈ V a} := by
    have : {z : Z M | X.tup z ∈ V a} = ⋂ b ∈ a, {z | ∃ i, z.2 i = b} := by
      ext z
      simp only [mem_iInter]
      exact tup_mem_V
    rw [this]
    exact isClopen_biInter_finset fun b hb ↦ isClopen_occ (ha b hb)
  refine ⟨isOpen_compl_iff.mp (isOpen_X.mpr ⟨h.compl.isOpen, fun h ↦ absurd (Or.inl rfl) h⟩),
    isOpen_X.mpr ⟨h.isOpen, fun _ ↦ ⟨a, ha, fun z hz ↦ tup_mem_V.mpr hz⟩⟩⟩

private theorem exists_V {U : Set (X M)} (hU : IsOpen U) (h : X.pt ∈ U) :
    ∃ a : Finset (Q M), Iso a ∧ V a ⊆ U := by
  obtain ⟨a, ha, h1⟩ := hU.2 h
  refine ⟨a, ha, ?_⟩
  rintro _ (rfl | ⟨z, hz, rfl⟩)
  · exact h
  · exact h1 z hz

/-- A tuple omits some isolated point. -/
private theorem exists_not_occ (hM : ¬ (Mᶜ).Countable) (z : Z M) :
    ∃ b : Q M, toReal b ∉ M ∧ ¬ ∃ i, z.2 i = b := by
  by_contra! hno
  refine hM ((countable_range fun i ↦ toReal (z.2 i)).mono fun r hr ↦ ?_)
  obtain ⟨i, hi⟩ := hno (toReal.symm r) (by simpa using hr)
  exact ⟨i, by simp [hi]⟩

private theorem isClosed_tup {n : ℕ} {t : Set (Fin n → Q M)}
    (ht : IsClosed t) {b : Q M} (hb : toReal b ∉ M) :
    IsClosed (X.tup '' (Sigma.mk n '' t ∩ {z | ∃ i, z.2 i = b}ᶜ)) := by
  refine isOpen_compl_iff.mp (isOpen_X.mpr ⟨?_, fun _ ↦ ⟨{b}, ?_, ?_⟩⟩)
  · have h := ((isClosedMap_sigmaMk _ ht).inter (isClopen_occ hb).compl.isClosed).isOpen_compl
    convert h using 1
    ext w
    exact not_congr (tup_injective.mem_set_image)
  · intro c hc
    rwa [Finset.mem_singleton.mp hc]
  · rintro w hw ⟨w', hw', h⟩
    rw [tup_injective h] at hw'
    exact hw'.2 (hw b (Finset.mem_singleton_self b))

private theorem regularSpace_X (hM : ¬ (Mᶜ).Countable) : RegularSpace (X M) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hU, hx⟩ := mem_nhds_iff.mp hs
  rcases x with _ | z
  · obtain ⟨a, ha, h⟩ := exists_V hU hx
    exact ⟨V a, (isClopen_V ha).isOpen.mem_nhds (Or.inl rfl), (isClopen_V ha).isClosed,
      h.trans hUs⟩
  · obtain ⟨b, hb, hzb⟩ := exists_not_occ hM z
    obtain ⟨n, z⟩ := z
    have h1 : {y : Fin n → Q M | X.tup ⟨n, y⟩ ∈ U} ∈ 𝓝 z :=
      ((hU.1).preimage continuous_sigmaMk).mem_nhds hx
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset h1
    refine ⟨X.tup '' (Sigma.mk n '' t ∩ {z | ∃ i, z.2 i = b}ᶜ), ?_,
      isClosed_tup htc hb, ?_⟩
    · refine isOpenMap_tup.image_mem_nhds (inter_mem (isOpenMap_sigmaMk.image_mem_nhds ht) ?_)
      exact (isClopen_occ hb).compl.isOpen.mem_nhds hzb
    · rintro _ ⟨_, ⟨⟨y, hy, rfl⟩, -⟩, rfl⟩
      exact hUs (htU hy)

private theorem t1Space_X (hM : ¬ (Mᶜ).Countable) : T1Space (X M) := by
  refine ⟨fun x ↦ ?_⟩
  rcases x with _ | z
  · refine isOpen_compl_iff.mp (isOpen_X.mpr ⟨?_, fun h ↦ absurd rfl h⟩)
    convert isOpen_univ using 1
    refine eq_univ_of_forall fun z h ↦ ?_
    cases (show X.tup z = X.pt from h)
  · obtain ⟨b, hb, hzb⟩ := exists_not_occ hM z
    convert isClosed_tup (isClosed_singleton (x := z.2)) hb using 1
    refine Subset.antisymm ?_ ?_
    · rintro _ rfl
      exact ⟨z, ⟨⟨z.2, rfl, rfl⟩, hzb⟩, rfl⟩
    · rintro _ ⟨_, ⟨⟨y, rfl, rfl⟩, -⟩, rfl⟩
      rfl

private theorem lindelofSpace_X (hL : ∀ n : ℕ, LindelofSpace (Fin n → Q M)) :
    LindelofSpace (X M) := by
  refine ⟨?_⟩
  have h1 : IsLindelof (range (X.tup (M := M))) := by
    have : range (X.tup (M := M)) = ⋃ n, range fun y ↦ X.tup ⟨n, y⟩ := by
      ext x
      constructor
      · rintro ⟨⟨n, y⟩, rfl⟩
        exact mem_iUnion.mpr ⟨n, y, rfl⟩
      · intro h
        obtain ⟨n, y, rfl⟩ := mem_iUnion.mp h
        exact ⟨_, rfl⟩
    rw [this]
    exact isLindelof_iUnion fun n ↦ isLindelof_range (continuous_tup.comp continuous_sigmaMk)
  have h2 : (univ : Set (X M)) = range X.tup ∪ {X.pt} := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    rcases x with _ | z
    · exact Or.inr rfl
    · exact Or.inl ⟨z, rfl⟩
  rw [h2]
  exact h1.union isLindelof_singleton

private theorem not_firstCountable (hM : ¬ (Mᶜ).Countable) : ¬ FirstCountableTopology (X M) := by
  intro h
  obtain ⟨O, hO⟩ := (𝓝 (X.pt : X M)).exists_antitone_basis
  have h1 (i : ℕ) : ∃ a : Finset (Q M), Iso a ∧ V a ⊆ O i := by
    obtain ⟨U, hUO, hU, hx⟩ := mem_nhds_iff.mp (hO.mem i)
    obtain ⟨a, ha, h⟩ := exists_V hU hx
    exact ⟨a, ha, h.trans hUO⟩
  choose a _ haO using h1
  refine hM (((countable_iUnion fun i ↦ (a i).countable_toSet).image toReal).mono fun r hr ↦ ?_)
  let b : Q M := toReal.symm r
  have hb : Iso {b} := fun c hc ↦ by
    rw [Finset.mem_singleton.mp hc]
    simpa [b] using hr
  obtain ⟨i, hi⟩ := hO.mem_iff.mp ((isClopen_V hb).isOpen.mem_nhds (Or.inl rfl))
  let z : Z M := ⟨(a i).card, fun j ↦ ((a i).equivFin.symm j).val⟩
  have hz : Occ (a i) z := fun c hc ↦ ⟨(a i).equivFin ⟨c, hc⟩, by simp [z]⟩
  obtain ⟨j, hj⟩ := tup_mem_V.mp (hi (haO i (tup_mem_V.mpr hz))) b (Finset.mem_singleton_self b)
  refine ⟨b, mem_iUnion.mpr ⟨i, ?_⟩, by simp [b]⟩
  rw [← hj]
  exact ((a i).equivFin.symm j).property

/-! ### The weakly uniform base -/

/-- The basic sets of the line at stage `k`: an isolated point, or an open interval. -/
private def cell (k : ℕ) : Q M ⊕ ℤ → Set (Q M)
  | Sum.inl b => {b}
  | Sum.inr m => {q | |((k : ℝ) + 1) * toReal q - m| < 1}

/-- The code names an open set. -/
private def Good : Q M ⊕ ℤ → Prop
  | Sum.inl b => toReal b ∉ M
  | Sum.inr _ => True

private theorem isOpen_cell (k : ℕ) {s : Q M ⊕ ℤ} (hs : Good s) : IsOpen (cell k s) := by
  rcases s with b | m
  · exact isOpen_singleton hs
  · exact isOpen_lt (((continuous_const.mul continuous_toReal).sub continuous_const).abs)
      continuous_const

private theorem finite_cells (k : ℕ) (q : Q M) : {s | q ∈ cell k s}.Finite := by
  refine ((finite_singleton (Sum.inl q)).union ((finite_Icc
    (⌊((k : ℝ) + 1) * toReal q⌋) (⌊((k : ℝ) + 1) * toReal q⌋ + 1)).image Sum.inr)).subset ?_
  rintro (b | m) h
  · exact Or.inl (congrArg _ (show q = b from h).symm)
  · have h1 := abs_lt.mp (show |((k : ℝ) + 1) * toReal q - m| < 1 from h)
    refine Or.inr ⟨m, ⟨?_, ?_⟩, rfl⟩
    · refine Int.lt_add_one_iff.mp (Int.floor_lt.mpr ?_)
      push_cast
      linarith
    · refine Int.lt_add_one_iff.mp ((Int.cast_lt (R := ℝ)).mp ?_)
      have := Int.lt_floor_add_one (((k : ℝ) + 1) * toReal q)
      push_cast
      linarith

private theorem exists_cell (q : Q M) {t : Set (Q M)} (ht : t ∈ 𝓝 q) :
    ∀ᶠ k in atTop, ∃ s, Good s ∧ q ∈ cell k s ∧ cell k s ⊆ t := by
  by_cases hq : toReal q ∈ M
  · rw [nhds_of_mem hq] at ht
    obtain ⟨u, hu, hut⟩ := ht
    obtain ⟨ε, hε, hεu⟩ := Metric.mem_nhds_iff.mp hu
    obtain ⟨K, hK⟩ := exists_nat_gt (2 / ε)
    refine (eventually_ge_atTop K).mono fun k hk ↦
      ⟨Sum.inr ⌊((k : ℝ) + 1) * toReal q⌋, trivial, ?_, fun r hr ↦ hut (hεu ?_)⟩
    · have h1 := Int.lt_floor_add_one (((k : ℝ) + 1) * toReal q)
      have h2 := Int.floor_le (((k : ℝ) + 1) * toReal q)
      exact show |((k : ℝ) + 1) * toReal q - ⌊((k : ℝ) + 1) * toReal q⌋| < 1 from
        abs_lt.mpr ⟨by linarith, by linarith⟩
    · have h1 := Int.lt_floor_add_one (((k : ℝ) + 1) * toReal q)
      have h2 := Int.floor_le (((k : ℝ) + 1) * toReal q)
      have h3 := abs_lt.mp (show |((k : ℝ) + 1) * toReal r - _| < 1 from hr)
      have h4 : (K : ℝ) ≤ k := Nat.cast_le.mpr hk
      have h5 : 2 < ((k : ℝ) + 1) * ε := by
        have := (div_lt_iff₀ hε).mp hK
        nlinarith
      have h6 : (0 : ℝ) < k + 1 := by positivity
      change toReal r ∈ Metric.ball (toReal q) ε
      rw [Metric.mem_ball, Real.dist_eq]
      refine lt_of_mul_lt_mul_left ?_ h6.le
      rw [← abs_of_pos h6, ← abs_mul, abs_of_pos h6, mul_sub]
      refine lt_trans ?_ h5
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
  · exact Eventually.of_forall fun k ↦ ⟨Sum.inl q, hq, rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds ht)⟩

/-- The basic sets of tuples. -/
private def box (k n : ℕ) (s : Fin n → Q M ⊕ ℤ) : Set (X M) :=
  (fun y ↦ X.tup ⟨n, y⟩) '' {y | ∀ i, y i ∈ cell k (s i)}

private theorem mem_box {k n m : ℕ} {s : Fin n → Q M ⊕ ℤ} {y : Fin m → Q M}
    (h : X.tup ⟨m, y⟩ ∈ box k n s) : ∃ e : n = m, ∀ i, y (Fin.cast e i) ∈ cell k (s i) := by
  obtain ⟨y', hy', he⟩ := h
  have := tup_injective he
  cases this
  exact ⟨rfl, hy'⟩

/-- The base. -/
private def base (M : Set ℝ) : Set (Set (X M)) :=
  {B | ∃ k n s, (∀ i, Good (s i)) ∧ B = box k n s} ∪ {B | ∃ a, Iso a ∧ B = V a}

private theorem isTopologicalBasis_base : IsTopologicalBasis (base M) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro B (⟨k, n, s, hs, rfl⟩ | ⟨a, ha, rfl⟩)
    · refine (isOpenMap_tup.comp isOpenMap_sigmaMk) _ ?_
      simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun i ↦ (isOpen_cell k (hs i)).preimage (continuous_apply i)
    · exact (isClopen_V ha).isOpen
  · rintro (_ | ⟨n, z⟩) U hx hU
    · obtain ⟨a, ha, h⟩ := exists_V hU hx
      exact ⟨V a, Or.inr ⟨a, ha, rfl⟩, Or.inl rfl, h⟩
    · have h1 : {y : Fin n → Q M | X.tup ⟨n, y⟩ ∈ U} ∈ 𝓝 z :=
        ((hU.1).preimage continuous_sigmaMk).mem_nhds hx
      rw [nhds_pi, Filter.mem_pi'] at h1
      obtain ⟨I, t, ht, hI⟩ := h1
      obtain ⟨k, hk⟩ := (eventually_all.mpr fun i ↦ exists_cell (z i) (ht i)).exists
      choose s hs hzs hst using hk
      refine ⟨box k n s, Or.inl ⟨k, n, s, hs, rfl⟩, ⟨z, hzs, rfl⟩, ?_⟩
      rintro _ ⟨y, hy, rfl⟩
      exact hI fun i _ ↦ hst i (hy i)

private theorem finite_V (z : Z M) : {B : Set (X M) | ∃ a, Occ a z ∧ B = V a}.Finite := by
  classical
  refine ((Finset.univ.image z.2).powerset.finite_toSet.image V).subset ?_
  rintro B ⟨a, ha, rfl⟩
  refine ⟨a, Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun b hb ↦ ?_), rfl⟩
  obtain ⟨i, hi⟩ := ha b hb
  exact Finset.mem_image.mpr ⟨i, Finset.mem_univ i, hi⟩

private theorem finite_box {n m : ℕ} {x : Fin n → Q M} {y : Fin m → Q M}
    (hxy : X.tup ⟨n, x⟩ ≠ X.tup ⟨m, y⟩) :
    {B | (∃ k n s, B = box k n s) ∧ X.tup ⟨n, x⟩ ∈ B ∧ X.tup ⟨m, y⟩ ∈ B}.Finite := by
  by_cases hnm : n = m
  · subst hnm
    have : x ≠ y := fun h ↦ hxy (by rw [h])
    obtain ⟨i, hi⟩ := Function.ne_iff.mp this
    have hpos : 0 < |toReal (x i) - toReal (y i)| :=
      abs_pos.mpr (sub_ne_zero.mpr fun h ↦ hi (toReal.injective h))
    obtain ⟨K, hK⟩ := exists_nat_gt (2 / |toReal (x i) - toReal (y i)|)
    refine ((finite_Iio K).biUnion fun k _ ↦ (Finite.pi' fun j ↦ finite_cells k (x j)).image
      (box k n)).subset ?_
    rintro B ⟨⟨k, n', s, rfl⟩, hx, hy⟩
    obtain ⟨rfl, hx⟩ := mem_box hx
    obtain ⟨_, hy'⟩ := mem_box hy
    refine mem_biUnion (x := k) ?_ ⟨s, fun j ↦ hx j, rfl⟩
    rw [mem_Iio]
    by_contra hlt
    have hx' := hx i
    have hy' := hy' i
    rcases hsi : s i with b | l
    · rw [hsi] at hx' hy'
      exact hi ((show x i = b from hx').trans (show y i = b from hy').symm)
    · rw [hsi] at hx' hy'
      have h1 := abs_lt.mp (show |((k : ℝ) + 1) * toReal (x i) - l| < 1 from hx')
      have h2 := abs_lt.mp (show |((k : ℝ) + 1) * toReal (y i) - l| < 1 from hy')
      have h3 : |((k : ℝ) + 1) * (toReal (x i) - toReal (y i))| < 2 :=
        abs_lt.mpr ⟨by linarith, by linarith⟩
      have h6 : (0 : ℝ) < k + 1 := by positivity
      rw [abs_mul, abs_of_pos h6] at h3
      have h4 : (K : ℝ) ≤ k := Nat.cast_le.mpr (not_lt.mp hlt)
      have h5 := (div_lt_iff₀ hpos).mp hK
      nlinarith
  · refine finite_empty.subset ?_
    rintro B ⟨⟨k, n', s, rfl⟩, hx, hy⟩
    exact hnm ((mem_box hx).choose.symm.trans (mem_box hy).choose)

private theorem hasWeaklyUniformBase_X : HasWeaklyUniformBase (X M) := by
  refine ⟨base M, isTopologicalBasis_base, ?_⟩
  have hbox (B : Set (X M)) (hB : ∃ k n s, B = box k n s) : X.pt ∉ B := by
    obtain ⟨k, n, s, rfl⟩ := hB
    rintro ⟨y, -, h⟩
    cases h
  have key (z : Z M) (x : X M) (h : x ≠ X.tup z) : {B ∈ base M | x ∈ B ∧ X.tup z ∈ B}.Finite := by
    have h1 : {B : Set (X M) | (∃ k n s, B = box k n s) ∧ x ∈ B ∧ X.tup z ∈ B}.Finite := by
      rcases x with _ | ⟨n, x⟩
      · exact finite_empty.subset fun B hB ↦ hbox B hB.1 hB.2.1
      · exact finite_box h
    refine (h1.union (finite_V z)).subset ?_
    rintro B ⟨⟨k, n, s, -, rfl⟩ | ⟨a, ha, rfl⟩, hx, hz⟩
    · exact Or.inl ⟨⟨k, n, s, rfl⟩, hx, hz⟩
    · exact Or.inr ⟨a, tup_mem_V.mp hz, rfl⟩
  rintro x (_ | z) h
  · rcases x with _ | z
    · exact absurd rfl h
    · refine (key z X.pt h.symm).subset fun B hB ↦ ⟨hB.1, hB.2.2, hB.2.1⟩
  · exact key z x h

/-- **TBE-OP-3840**, answered in the negative: there is a regular Lindelöf `T₁` space with a weakly
uniform base that is not first countable. -/
public theorem op3840 : ¬ OxfordPeregudov1LindelofRegularWeaklyUniformBaseFirstCountable := by
  intro h
  obtain ⟨M, B, -, hM, -, -, hc⟩ := exists_okunevTamano_partition
  have hc' : ¬ (Mᶜ).Countable := fun h ↦ hc (h.mono (compl_subset_compl.mpr subset_union_left))
  exact not_firstCountable hc' (h (X M) (regularSpace_X hc') (t1Space_X hc')
    (lindelofSpace_X (lindelofSpace_fin_pi hM)) hasWeaklyUniformBase_X)

end TopologyByExample.OpenProblems.Resolved.TuplePoint
