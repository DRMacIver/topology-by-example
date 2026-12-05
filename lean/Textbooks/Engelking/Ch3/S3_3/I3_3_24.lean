import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_6.I1_6_19
import Engelking.Ch1.S1_6.I1_6_20
import Engelking.Ch3.S3_3.I3_3_1
import Engelking.Ch3.S3_3.I3_3_16
import Engelking.Ch3.S3_3.I3_3_20
import Engelking.Ch1.S1_5.I1_5_6
open Set Topology
namespace Engelking

-- LOCAL DEF: the modified space `Y = X \ {1, 1/2, 1/3, …}` of Example 1.6.20, a subspace of the
-- space `X` of Example 1.6.19 (the subtype topology is the subspace topology of the book).
/-- Engelking 3.3.24 (local construction): the space `Y` of Example 1.6.20, the points `1/i`
(`i ≥ 1`) of Example 1.6.19 removed, with the subspace topology. -/
abbrev Example1620Y : Type := {x : Example1619Space // ∀ i : ℕ, 0 < i → x.1 ≠ 1 / (i : ℝ)}

-- LOCAL DEF: the discrete space `D(ℵ₀)` of countable cardinality, as a type synonym for `ℕ`
-- so that its topology is not confused with any other topology on `ℕ`.
/-- Engelking 3.3.24 (local construction): the discrete space `D(ℵ₀)`. -/
def DAleph0 : Type := ℕ

instance : TopologicalSpace DAleph0 := ⊥

private instance instDiscreteDAleph0 : DiscreteTopology DAleph0 := ⟨rfl⟩

private instance instT2Ex1619 : T2Space Example1619Space := t2Space_example1619

/-! ## Auxiliary facts about `Y` (private helpers) -/

/-- Engelking's compact subspaces are Mathlib's compact sets. -/
private lemma cs_isCompact {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) : IsCompact Z :=
  isCompact_iff_compactSpace.2 (Engelking.isCompactSpace_iff.1 hZ).2

private lemma Y_iso_of_ne_zero {y : Example1620Y} (h0 : y.1.1 ≠ 0) : y.1.1 ∈ example1619Iso :=
  e19_iso_of_set y.1.2 h0 (fun m hm => y.2 m hm)

private lemma Y_isOpen_singleton {y : Example1620Y} (h0 : y.1.1 ≠ 0) :
    IsOpen ({y} : Set Example1620Y) := by
  have hU : IsOpen ({y.1} : Set Example1619Space) :=
    isOpen_singleton_of_mem_example1619Iso y.1 (Y_iso_of_ne_zero h0)
  have hpre : (Subtype.val ⁻¹' ({y.1} : Set Example1619Space) : Set Example1620Y) = {y} := by
    ext w
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    exact ⟨fun h => Subtype.ext h, fun h => by rw [h]⟩
  rw [← hpre]
  exact hU.preimage continuous_subtype_val

private lemma Y_eq_of_zero {y y' : Example1620Y} (h : y.1.1 = 0) (h' : y'.1.1 = 0) : y = y' :=
  Subtype.ext (Subtype.ext (h.trans h'.symm))

private lemma Y_nonneg (y : Example1620Y) : 0 ≤ y.1.1 := by
  rcases e19_set_classify y.1.2 with h | ⟨i, hi, hcol⟩
  · simp [h]
  · have h1 := ex1620_le_of_mem_col hcol
    have h2 := e19_recip_pos hi
    linarith

/-! ## The blocks `(1/n, 1/n + 1/n²]` -/

private lemma Y_block_col {n : ℕ} (hn : 0 < n) {y : Example1620Y}
    (hy : y.1.1 ∈ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2)) :
    y.1.1 ∈ example1619Col n := by
  have hpos : (0:ℝ) < 1 / (n:ℝ) := e19_recip_pos hn
  have hne : y.1.1 ≠ 0 := (lt_trans hpos hy.1).ne'
  obtain ⟨m, j, hm, hj, heq⟩ := e19_iso_iff.1 (Y_iso_of_ne_zero hne)
  have hjpos : (0:ℝ) < 1 / (j:ℝ) := by
    have hj0 : 0 < j := lt_of_lt_of_le (pow_pos hm 2) hj
    have hj0' : (0:ℝ) < j := by exact_mod_cast hj0
    positivity
  have hsq : (1:ℝ) / (j:ℝ) ≤ 1 / ((m:ℝ))^2 :=
    one_div_le_one_div_of_le (pow_pos (by exact_mod_cast hm) 2) (by exact_mod_cast hj)
  rcases lt_trichotomy m n with hmn | rfl | hnm
  · exfalso
    have h1 := e19_ineq hm hmn
    have h2 : 1 / (m:ℝ) < y.1.1 := by rw [heq]; linarith
    linarith [hy.2]
  · exact e19_col_iff.2 (Or.inr ⟨j, hj, heq⟩)
  · exfalso
    have h1 := e19_ineq hn hnm
    have h2 : y.1.1 ≤ 1 / (m:ℝ) + 1 / ((m:ℝ))^2 := by rw [heq]; linarith
    linarith [hy.1]

/-- The set of points of `Y` whose coordinate lies in `(1/n, 1/n + 1/n²]`. -/
private abbrev blk (n : ℕ) : Set Example1620Y :=
  {y | y.1.1 ∈ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2)}

private lemma mem_blk {n : ℕ} {y : Example1620Y} :
    y ∈ blk n ↔ y.1.1 ∈ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2) := Iff.rfl

private lemma blk_ne_zero {n : ℕ} (hn : 0 < n) {y : Example1620Y} (hy : y ∈ blk n) :
    y.1.1 ≠ 0 := by
  have h := (mem_blk.1 hy).1
  exact (lt_trans (e19_recip_pos hn) h).ne'

private lemma blk_closed {n : ℕ} (hn : 0 < n) : IsClosed (blk n) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  have hy' : y.1.1 ∉ Set.Ioc (1 / (n:ℝ)) (1 / (n:ℝ) + 1 / (n:ℝ)^2) := hy
  by_cases h0 : y.1.1 = 0
  · have hI : ∀ i ∈ ({n} : Set ℕ), 0 < i := fun i hi => by
      rw [Set.mem_singleton_iff.1 hi]; exact hn
    have hP : ∀ i, ((fun _ : ℕ => (∅ : Set ℝ)) i).Finite ∧
        (fun _ : ℕ => (∅ : Set ℝ)) i ⊆ example1619Iso ∩ example1619Col i :=
      fun i => ⟨Set.finite_empty, Set.empty_subset _⟩
    have hmem : V19 {n} (fun _ => (∅ : Set ℝ)) ∈ example1619Nbhd y.1 :=
      nbhd_mem_V19 h0 {n} (Set.finite_singleton n) hI (fun _ => ∅) hP
    have hyV : y.1 ∈ V19 {n} (fun _ => (∅ : Set ℝ)) :=
      V19_zero_mem h0 hI hP
    refine ⟨Subtype.val ⁻¹' V19 {n} (fun _ => (∅ : Set ℝ)),
      fun w hw hwB => ?_, (isOpen_of_mem hmem).preimage continuous_subtype_val, hyV⟩
    have hw' : w.1 ∈ V19 {n} (fun _ => (∅ : Set ℝ)) := hw
    exact V19_not_col hw' (Set.mem_singleton n) (Y_block_col hn (mem_blk.1 hwB))
  · exact ⟨{y}, Set.singleton_subset_iff.2 hy, Y_isOpen_singleton h0, rfl⟩

/-- A compact set in which every point has an open neighbourhood meeting it only in that point
is finite. -/
private lemma finite_of_compact_nhds {X : Type} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K)
    (h : ∀ x ∈ K, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ w ∈ K, w ∈ U → w = x) : K.Finite := by
  classical
  choose! U hUo hxU hUK using h
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K => U x.1) (fun x => hUo x.1 x.2)
    (fun x hx => Set.mem_iUnion.2 ⟨⟨x, hx⟩, hxU x hx⟩)
  refine (t.image (fun x : K => x.1)).finite_toSet.subset fun w hw => ?_
  obtain ⟨i, hi, hwi⟩ := Set.mem_iUnion₂.1 (ht hw)
  exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨i, hi, (hUK i.1 i.2 w hw hwi).symm⟩)

private lemma blk_compact_finite {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) {n : ℕ}
    (hn : 0 < n) : (Z ∩ blk n).Finite := by
  have hZc : IsCompact Z := cs_isCompact hZ
  exact finite_of_compact_nhds (hZc.inter_right (blk_closed hn)) fun x hx =>
    ⟨{x}, Y_isOpen_singleton (blk_ne_zero hn hx.2), rfl, fun w _ hw => hw⟩

/-- For `δ > 0`, only finitely many points of a compact `Z ⊆ Y` have coordinate `≥ δ`. -/
private lemma tail_finite {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) {δ : ℝ} (hδ : 0 < δ) :
    (Z ∩ {y : Example1620Y | δ ≤ y.1.1}).Finite := by
  refine (Set.Finite.biUnion (Finset.Icc 1 ⌈2 / δ⌉₊ : Finset ℕ).finite_toSet
    (fun n hn => blk_compact_finite hZ (Nat.lt_of_lt_of_le Nat.zero_lt_one
      (Finset.mem_Icc.1 (Finset.mem_coe.1 hn)).1))).subset ?_
  rintro y ⟨hyZ, hδy⟩
  have hδy' : δ ≤ y.1.1 := hδy
  have hne : y.1.1 ≠ 0 := (lt_of_lt_of_le hδ hδy').ne'
  obtain ⟨m, j, hm, hj, heq⟩ := e19_iso_iff.1 (Y_iso_of_ne_zero hne)
  have hmr : (1:ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0:ℝ) < m := by linarith
  have hjpos : (0:ℝ) < 1 / (j:ℝ) := by
    have hj0 : 0 < j := lt_of_lt_of_le (pow_pos hm 2) hj
    have hj0' : (0:ℝ) < j := by exact_mod_cast hj0
    positivity
  have hsq : (1:ℝ) / (j:ℝ) ≤ 1 / ((m:ℝ))^2 :=
    one_div_le_one_div_of_le (pow_pos hmpos 2) (by exact_mod_cast hj)
  have hsq2 : (1:ℝ) / ((m:ℝ))^2 ≤ 1 / (m:ℝ) :=
    one_div_le_one_div_of_le hmpos (by nlinarith)
  have hmem : y ∈ blk m := by
    rw [mem_blk]
    refine ⟨?_, ?_⟩
    · have : 1 / (m:ℝ) < y.1.1 := by rw [heq]; linarith
      exact this
    · rw [heq]; linarith
  have hbound : δ ≤ 2 / (m:ℝ) := by
    have h1 : y.1.1 ≤ 1 / (m:ℝ) + 1 / ((m:ℝ))^2 := by rw [heq]; linarith
    have h2 : 1 / (m:ℝ) + 1 / ((m:ℝ))^2 ≤ 2 / (m:ℝ) := by
      have : 2 / (m:ℝ) = 1 / (m:ℝ) + 1 / (m:ℝ) := by ring
      linarith
    linarith
  have hmδ : (m:ℝ) * δ ≤ 2 := by
    have := (le_div_iff₀ hmpos).1 hbound
    linarith
  have hmle : (m:ℝ) ≤ 2 / δ := (le_div_iff₀ hδ).2 (by linarith)
  have hmceil : (m:ℝ) ≤ ((⌈2 / δ⌉₊ : ℕ) : ℝ) := le_trans hmle (Nat.le_ceil _)
  have hmM : m ≤ ⌈2 / δ⌉₊ := by exact_mod_cast hmceil
  exact Set.mem_iUnion₂.2 ⟨m, Finset.mem_coe.2 (Finset.mem_Icc.2 ⟨hm, hmM⟩), ⟨hyZ, hmem⟩⟩

/-! ## Injective sequences tending to `0` -/

private lemma seq_of_infinite {Z : Set Example1620Y} (hZ : IsCompactSpace ↥Z) (hinf : Z.Infinite) :
    ∃ x : ℕ → Example1620Y, Function.Injective x ∧ (∀ n, x n ∈ Z) ∧
      Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0) := by
  have : Infinite ↥Z := hinf.to_subtype
  let e : ℕ ↪ ↥Z := Infinite.natEmbedding ↥Z
  have hfreq : ∀ δ : ℝ, 0 < δ → ∃ᶠ k in Filter.atTop, (e k : Example1620Y).1.1 < δ := by
    intro δ hδ
    by_contra hnot
    rw [Filter.not_frequently] at hnot
    have hS : {k | δ ≤ (e k : Example1620Y).1.1}.Infinite := by
      apply Nat.frequently_atTop_iff_infinite.1
      exact (hnot.mono fun k hk => not_lt.1 hk).frequently
    have himg : (fun k => ((e k : ↥Z) : Example1620Y)) '' {k | δ ≤ (e k : Example1620Y).1.1} ⊆
        Z ∩ {y : Example1620Y | δ ≤ y.1.1} := by
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨(e k).2, hk⟩
    have hinj : Set.InjOn (fun k => ((e k : ↥Z) : Example1620Y))
        {k | δ ≤ (e k : Example1620Y).1.1} :=
      (Subtype.val_injective.comp e.injective).injOn
    exact hS (Set.Finite.of_finite_image ((tail_finite hZ hδ).subset himg) hinj)
  obtain ⟨φ, hφmono, hφ⟩ := Filter.extraction_forall_of_frequently
    (P := fun (n k : ℕ) => (e k : Example1620Y).1.1 < 1 / ((n:ℝ) + 1))
    (fun n => hfreq _ (by positivity))
  refine ⟨fun n => (e (φ n) : Example1620Y), ?_, fun n => (e (φ n)).2, ?_⟩
  · intro a b hab
    exact hφmono.injective (e.injective (Subtype.ext hab))
  · exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun n => Y_nonneg _) (fun n => (hφ n).le)

/-! ## Sequences in `Y` converging to `0` -/

private lemma zero_nbhd (x : ℕ → Example1620Y)
    (hx : Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0)) :
    ∃ O : Set Example1620Y, IsOpen O ∧ (∀ y : Example1620Y, y.1.1 = 0 → y ∈ O) ∧
      ∀ n, (x n).1.1 ≠ 0 → x n ∉ O := by
  let P : ℕ → Set ℝ := fun i =>
    (fun n => (x n).1.1) '' {n | 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i}
  have hfin : ∀ i : ℕ, {n | 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i}.Finite := by
    intro i
    by_cases hi : 0 < i
    · have hpos : (0:ℝ) < 1 / (i:ℝ) := e19_recip_pos hi
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hx.eventually (gt_mem_nhds hpos))
      refine (Set.finite_Iio N).subset fun n hn => ?_
      have hn' : 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i := hn
      show n < N
      by_contra hnN
      have hle : N ≤ n := not_lt.1 hnN
      have hlt : (x n).1.1 < 1 / (i:ℝ) := hN n hle
      have h1 := ex1620_le_of_mem_col hn'.2.2
      linarith
    · exact Set.Finite.subset Set.finite_empty fun n hn => absurd (show 0 < i from hn.1) hi
  have hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i := by
    intro i
    refine ⟨(hfin i).image _, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact (show 0 < i ∧ (x n).1.1 ∈ example1619Iso ∩ example1619Col i from hn).2
  refine ⟨Subtype.val ⁻¹' V19 ∅ P, ?_, ?_, ?_⟩
  · have hmem : V19 ∅ P ∈ example1619Nbhd ex1620Z0 :=
      nbhd_mem_V19 rfl ∅ Set.finite_empty (fun i hi => by simp at hi) P hP
    exact (isOpen_of_mem hmem).preimage continuous_subtype_val
  · intro y hy
    show y.1 ∈ V19 ∅ P
    exact V19_zero_mem hy (fun i hi => by simp at hi) hP
  · intro n hn hmem
    have hmem' : (x n).1 ∈ V19 ∅ P := hmem
    have hnot : ∀ i, (x n).1.1 ∉ P i := (V19_mem_iff.1 hmem').2
    obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := (x n).1) hn
    exact hnot i ⟨n, ⟨hi, Y_iso_of_ne_zero hn, hcol⟩, rfl⟩

private lemma range_isClosed {x : ℕ → Example1620Y}
    (hx : Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0)) :
    IsClosed (Set.range x) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases h0 : y.1.1 = 0
  · obtain ⟨O, hO, hz, hnot⟩ := zero_nbhd x hx
    refine ⟨O, ?_, hO, hz y h0⟩
    intro w hwO
    rw [Set.mem_compl_iff]
    rintro ⟨n, rfl⟩
    by_cases hc : (x n).1.1 = 0
    · exact hy ⟨n, Y_eq_of_zero hc h0⟩
    · exact hnot n hc hwO
  · exact ⟨{y}, Set.singleton_subset_iff.2 hy, Y_isOpen_singleton h0, rfl⟩

private lemma range_finite {x : ℕ → Example1620Y}
    (hx : Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0))
    (hK : IsCompact (Set.range x)) : (Set.range x).Finite := by
  refine finite_of_compact_nhds hK fun r hr => ?_
  by_cases h0 : r.1.1 = 0
  · obtain ⟨O, hO, hz, hnot⟩ := zero_nbhd x hx
    refine ⟨O, hO, hz r h0, ?_⟩
    rintro w ⟨n, rfl⟩ hwO
    by_cases hc : (x n).1.1 = 0
    · exact Y_eq_of_zero hc h0
    · exact absurd hwO (hnot n hc)
  · exact ⟨{r}, Y_isOpen_singleton h0, rfl, fun w _ hw => hw⟩

/-! ## Compact subsets of `Y` are finite -/

private lemma Y_compact_finite : ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Finite := by
  intro Z hZ
  by_contra hinf
  obtain ⟨x, hinj, hmem, hx⟩ := seq_of_infinite hZ hinf
  have hRc : IsClosed (Set.range x) := range_isClosed hx
  have hZc : IsCompact Z := cs_isCompact hZ
  have hsub : Set.range x ⊆ Z := by
    rintro _ ⟨n, rfl⟩
    exact hmem n
  have hRcompact : IsCompact (Set.range x) := by
    have h := hZc.inter_right hRc
    rwa [Set.inter_eq_right.2 hsub] at h
  exact Set.infinite_range_of_injective hinj (range_finite hx hRcompact)

/-! ## Closedness criterion for k-spaces -/

private lemma closed_of_locally_compact {W : Type} [TopologicalSpace W]
    (hW : IsLocallyCompactSpace W) (B : Set W)
    (hB : ∀ K : Set W, IsCompactSpace ↥K → IsClosed (Subtype.val ⁻¹' B : Set ↥K)) :
    IsClosed B := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hcl⟩ := hW x
  have hKB : IsClosed (closure U ∩ B) := by
    have h := (isClosed_closure.isClosedEmbedding_subtypeVal).isClosedMap _ (hB (closure U) hcl)
    rwa [Subtype.image_preimage_coe] at h
  have hxBU : x ∈ closure (B ∩ U) := by
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨y, ⟨hyo, hyU⟩, hyB⟩ := mem_closure_iff.1 hx (o ∩ U) (ho.inter hUo) ⟨hxo, hxU⟩
    exact ⟨y, hyo, hyB, hyU⟩
  have h2 : closure (B ∩ U) ⊆ closure (closure U ∩ B) :=
    closure_mono fun y hy => ⟨subset_closure hy.2, hy.1⟩
  rw [hKB.closure_eq] at h2
  exact (h2 hxBU).2

private lemma isClosed_of_isKSpace {X : Type} [TopologicalSpace X] (hX : IsKSpace X) (A : Set X)
    (hA : ∀ Z : Set X, IsCompactSpace ↥Z → IsClosed (Subtype.val ⁻¹' A : Set ↥Z)) :
    IsClosed A := by
  obtain ⟨hT2, W, _, f, hLC, hq⟩ := hX
  have : T2Space X := hT2
  obtain ⟨hf, hqm⟩ := isQuotientMapping_iff.1 hq
  rw [← hqm.isClosed_preimage]
  refine closed_of_locally_compact hLC (f ⁻¹' A) fun K hK => ?_
  have hKc : IsCompact K := by
    have := (Engelking.isCompactSpace_iff.1 hK).2
    exact isCompact_iff_compactSpace.2 this
  have hfK : IsCompact (f '' K) := hKc.image hf
  have hfKs : IsCompactSpace ↥(f '' K) :=
    Engelking.isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hfK⟩
  have hAf := hA (f '' K) hfKs
  have hg : Continuous (fun k : K => (⟨f k.1, Set.mem_image_of_mem f k.2⟩ : ↥(f '' K))) :=
    Continuous.subtype_mk (hf.comp continuous_subtype_val) _
  exact hAf.preimage hg

/-! ## The closed set `Y \ {0}` -/

/-- The homeomorphism between `Y` (as defined locally) and the space of Example 1.6.20. -/
private noncomputable def Y_homeo : Example1620Y ≃ₜ Example1620Space :=
  Homeomorph.setCongr (s := {x : Example1619Space | ∀ i : ℕ, 0 < i → x.1 ≠ 1 / (i : ℝ)})
    (t := example1620Removed ᶜ) (by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, example1620Removed]
      constructor
      · rintro h ⟨i, hi, he⟩
        exact h i hi he
      · intro h i hi he
        exact h ⟨i, hi, he⟩)

private lemma Y_not_closed : ¬ IsClosed {y : Example1620Y | y.1.1 ≠ 0} := by
  intro h
  apply ex1620_not_closed_nonzero
  have h' : IsClosed (Y_homeo ⁻¹' {y : Example1620Space | y.1.1 ≠ 0}) := h
  exact Y_homeo.isClosed_preimage.1 h'

private lemma Y_not_isKSpace : ¬ IsKSpace Example1620Y := by
  intro hK
  refine Y_not_closed (isClosed_of_isKSpace hK _ fun Z hZ => ?_)
  have : Finite ↥Z := (Y_compact_finite Z hZ).to_subtype
  exact (Set.toFinite _).isClosed

private lemma Y_isPerfectlyNormal : Engelking.IsPerfectlyNormal Example1620Y := by
  have : Countable Example1619Space := countable_example1619
  have : NormalSpace Example1620Space := (isNormalSpace_iff.1 ex1620_normal).2
  refine ⟨isNormalSpace_iff.2 ⟨inferInstance, Y_homeo.symm.normalSpace⟩, fun F _ => ?_⟩
  have := (Set.to_countable Fᶜ).isGδ_compl
  simpa using this

/-! ## The first-countable Hausdorff space of Example 1.5.6 -/

/-- The neighbourhood system of Example 1.5.6 is countable at each point, so that space is first
countable. -/
private lemma example156Nbhd_countable (x : ℝ) : (example156Nbhd x).Countable := by
  refine (Set.countable_range (fun i : ℕ => if x = 0 then
      Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)) \ {z | ∃ n : ℤ, n ≠ 0 ∧ z = 1 / (n : ℝ)}
      else Ioo (x - 1 / (i : ℝ)) (x + 1 / (i : ℝ)))).mono ?_
  rintro U ⟨i, _, rfl⟩
  exact ⟨i, rfl⟩

private lemma example156_firstCountable : FirstCountable Example156Space := by
  unfold FirstCountable
  rw [character_le_iff]
  intro x
  rw [charAt_le_iff]
  refine ⟨example156Nbhd x, example156Nbhd_nbhdSystemAxioms.isNbhdSystem x, ?_⟩
  exact Cardinal.mk_le_aleph0_iff.2 (example156Nbhd_countable (x : ℝ)).to_subtype

/-! ## Theorems of Engelking 3.3.24 -/

/-- Engelking 3.3.24. There exist k-spaces which are not regular. -/
theorem exists_isKSpace_not_isRegularSpace :
    ∃ (X : Type) (_ : TopologicalSpace X), IsKSpace X ∧ ¬ IsRegularSpace X := by
  refine ⟨Example156Space, inferInstance, ?_, example156Space_not_isRegularSpace⟩
  have : T2Space Example156Space := example156Space_t2Space
  exact isKSpace_of_firstCountable example156_firstCountable

/-- Engelking 3.3.24. The space `Y` of Example 1.6.20 is perfectly normal. -/
theorem isPerfectlyNormal_example1620Y : Engelking.IsPerfectlyNormal Example1620Y :=
  Y_isPerfectlyNormal

/-- Engelking 3.3.24. There exist perfectly normal spaces which are not k-spaces. -/
theorem exists_perfectlyNormal_not_isKSpace :
    ∃ (X : Type) (_ : TopologicalSpace X), Engelking.IsPerfectlyNormal X ∧ ¬ IsKSpace X :=
  ⟨Example1620Y, inferInstance, Y_isPerfectlyNormal, Y_not_isKSpace⟩

/-- Engelking 3.3.24. The space `Y` of Example 1.6.20 is not a k-space. -/
theorem not_isKSpace_example1620Y : ¬ IsKSpace Example1620Y :=
  Y_not_isKSpace

/-- Engelking 3.3.24. In `Y` the set `Y \ {0}` is not closed. -/
theorem not_isClosed_example1620Y_nonzero : ¬ IsClosed {y : Example1620Y | y.1.1 ≠ 0} :=
  Y_not_closed

/-- Engelking 3.3.24. In `Y` the intersection of `Y \ {0}` with any finite set is closed. -/
theorem isClosed_example1620Y_nonzero_inter_finite :
    ∀ A : Set Example1620Y, A.Finite → IsClosed ({y : Example1620Y | y.1.1 ≠ 0} ∩ A) := by
  intro A hA
  exact (hA.subset Set.inter_subset_right).isClosed

/-- Engelking 3.3.24. If every compact subspace of `Y` is finite, then `Y` is not a k-space. -/
theorem not_isKSpace_example1620Y_of_compact_finite :
    (∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Finite) → ¬ IsKSpace Example1620Y :=
  fun _ => Y_not_isKSpace

/-- Engelking 3.3.24. Every compact subspace of `Y` is finite. -/
theorem compact_example1620Y_finite :
    ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Finite :=
  Y_compact_finite

/-- Engelking 3.3.24. For a compact subspace `Z` of `Y` and `n ≥ 1`, the intersection of `Z` with
the set of points whose real coordinate lies in `(1/n, 1/n + 1/n²]` is finite. -/
theorem finite_compact_inter_block_example1620Y :
    ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → ∀ n : ℕ, 0 < n →
      (Z ∩ {y : Example1620Y | y.1.1 ∈ Set.Ioc (1 / (n : ℝ)) (1 / (n : ℝ) + 1 / (n : ℝ) ^ 2)}).Finite :=
  fun _ hZ _ hn => blk_compact_finite hZ hn

/-- Engelking 3.3.24. An infinite compact subspace `Z` of `Y` contains an injective sequence of
points which converges to `0` in the real line. -/
theorem exists_injective_seq_tendsto_zero_of_infinite_compact :
    ∀ Z : Set Example1620Y, IsCompactSpace ↥Z → Z.Infinite →
      ∃ x : ℕ → Example1620Y, Function.Injective x ∧ (∀ n, x n ∈ Z) ∧
        Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0) :=
  fun _ hZ hinf => seq_of_infinite hZ hinf

/-- Engelking 3.3.24. An injective sequence in `Y` whose real coordinates tend to `0` has a
closed range in `Y`, and that range, as a subspace, is homeomorphic to `D(ℵ₀)`. -/
theorem isClosed_and_homeomorph_range_of_injective_tendsto_zero :
    ∀ x : ℕ → Example1620Y, Function.Injective x →
      Filter.Tendsto (fun n => (x n).1.1) Filter.atTop (nhds 0) →
        IsClosed (Set.range x) ∧ Nonempty (↥(Set.range x) ≃ₜ DAleph0) := by
  intro x hxinj hx
  have hsing : ∀ r : ↥(Set.range x), IsOpen ({r} : Set ↥(Set.range x)) := by
    intro r
    obtain ⟨O, hO, hz, hnot⟩ := zero_nbhd x hx
    by_cases h0 : r.1.1.1 = 0
    · have hpre : (Subtype.val ⁻¹' O : Set (Set.range x)) = {r} := by
        ext s
        constructor
        · intro hs
          obtain ⟨n, hn⟩ := s.2
          by_cases hc : (x n).1.1 = 0
          · exact Subtype.ext (hn.symm.trans (Y_eq_of_zero hc h0))
          · have hxO : x n ∈ O := by rw [hn]; exact hs
            exact absurd hxO (hnot n hc)
        · intro hs
          rw [Set.mem_singleton_iff.1 hs]
          exact hz r.1 h0
      rw [← hpre]
      exact hO.preimage continuous_subtype_val
    · have hpre : (Subtype.val ⁻¹' ({r.1} : Set Example1620Y) : Set (Set.range x)) = {r} := by
        ext s
        simp only [Set.mem_preimage, Set.mem_singleton_iff]
        exact ⟨fun h => Subtype.ext h, fun h => by rw [h]⟩
      rw [← hpre]
      exact (Y_isOpen_singleton h0).preimage continuous_subtype_val
  have hdisc : DiscreteTopology ↥(Set.range x) := discreteTopology_iff_isOpen_singleton.2 hsing
  let f : DAleph0 → ↥(Set.range x) := fun n => ⟨x n, n, rfl⟩
  have hbij : Function.Bijective f := by
    refine ⟨fun a b h => hxinj (congrArg Subtype.val h), fun s => ?_⟩
    obtain ⟨n, hn⟩ := s.2
    exact ⟨n, Subtype.ext hn⟩
  exact ⟨range_isClosed hx, ⟨Homeomorph.mk (Equiv.ofBijective f hbij).symm
    continuous_of_discreteTopology continuous_of_discreteTopology⟩⟩

/-- Engelking 3.3.24. The discrete space `D(ℵ₀)` is a k-space. -/
theorem isKSpace_dAleph0 : IsKSpace DAleph0 := by
  refine isKSpace_of_isLocallyCompactSpace fun x => ?_
  refine ⟨{x}, show IsOpen ({x} : Set DAleph0) ∧ x ∈ ({x} : Set DAleph0) from
    ⟨isOpen_discrete _, rfl⟩, ?_⟩
  rw [(isClosed_discrete ({x} : Set DAleph0)).closure_eq]
  exact Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.3.24. The space `Y` is a continuous image of `D(ℵ₀)`. -/
theorem exists_continuous_surjection_dAleph0_example1620Y :
    ∃ f : DAleph0 → Example1620Y, Continuous f ∧ Function.Surjective f := by
  have hne : Nonempty Example1620Y :=
    ⟨⟨ex1620Z0, fun i hi h => (ex1620_one_div_pos hi).ne h⟩⟩
  have hc : Countable Example1620Y := by
    have : Countable Example1619Space := countable_example1619
    infer_instance
  obtain ⟨f, hf⟩ := exists_surjective_nat Example1620Y
  exact ⟨f, continuous_of_discreteTopology, hf⟩

/-- Engelking 3.3.24. A continuous image of a k-space need not be a k-space, even when the image
is perfectly normal: there are a k-space `X`, a perfectly normal space `Z` which is not a k-space,
and a continuous surjection `X → Z`. -/
theorem exists_continuous_image_kSpace_perfectlyNormal_not_kSpace :
    ∃ (X : Type) (_ : TopologicalSpace X) (Z : Type) (_ : TopologicalSpace Z),
      IsKSpace X ∧ Engelking.IsPerfectlyNormal Z ∧ ¬ IsKSpace Z ∧
        ∃ f : X → Z, Continuous f ∧ Function.Surjective f := by
  obtain ⟨f, hf1, hf2⟩ := exists_continuous_surjection_dAleph0_example1620Y
  exact ⟨DAleph0, inferInstance, Example1620Y, inferInstance, isKSpace_dAleph0,
    Y_isPerfectlyNormal, Y_not_isKSpace, f, hf1, hf2⟩

/-- Engelking 3.3.24. The concrete instance: the space `Y` of Example 1.6.20 is a perfectly normal
space which is not a k-space, and it is a continuous image of the k-space `D(ℵ₀)`. -/
theorem concrete_dAleph0_image_example1620Y :
    IsKSpace DAleph0 ∧ Engelking.IsPerfectlyNormal Example1620Y ∧ ¬ IsKSpace Example1620Y ∧
      ∃ f : DAleph0 → Example1620Y, Continuous f ∧ Function.Surjective f := by
  exact ⟨isKSpace_dAleph0, Y_isPerfectlyNormal, Y_not_isKSpace,
    exists_continuous_surjection_dAleph0_example1620Y⟩

/-- Engelking 3.3.24. The space `X` of Example 1.6.19 is sequential. -/
theorem isSequentialSpace_example1619Space : IsSequentialSpace Example1619Space :=
  isSequentialSpace_example1619

/-- Engelking 3.3.24. The space `Y` of Example 1.6.20 is a subspace of the space `X` of
Example 1.6.19, via the inclusion of the underlying sets. -/
theorem isEmbedding_example1620Y_val :
    IsEmbedding (fun y : Example1620Y => y.1) :=
  IsEmbedding.subtypeVal

/-- Engelking 3.3.24. The property of being a k-space is not hereditary: some subspace of a
k-space is not a k-space. -/
theorem not_forall_subspace_isKSpace :
    ¬ ∀ (X : Type) (_ : TopologicalSpace X), IsKSpace X → ∀ A : Set X, IsKSpace ↥A := by
  intro h
  have hk : IsKSpace Example1619Space :=
    isKSpace_of_isSequentialSpace isSequentialSpace_example1619
  exact not_isKSpace_example1620Y (h Example1619Space inferInstance hk {x | ∀ i : ℕ, 0 < i → x.1 ≠ 1 / (i : ℝ)})

end Engelking
