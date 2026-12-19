/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeRows

/-!
# The topology determined by compatible rows

Earlier basic neighbourhoods form the pieces of a convergent sequence of
compact sets at each new point. Late pieces avoid any earlier generator.
Consequently the escaping sets have finite traces on the basic compact
neighbourhoods and are closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.Escaping

@[instance_reducible] private def rowTopology (R : I → Row) : TopologicalSpace I where
  IsOpen U := ∀ i ∈ U, ∃ n, (R i).N i n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv := by
    rintro i ⟨hi, hj⟩
    obtain ⟨m, hm⟩ := hu i hi
    obtain ⟨n, hn⟩ := hv i hj
    exact ⟨max m n, subset_inter (((R i).anti i (le_max_left m n)).trans hm)
      (((R i).anti i (le_max_right m n)).trans hn)⟩
  isOpen_sUnion T ht := by
    rintro i ⟨U, hu, hi⟩
    obtain ⟨n, hn⟩ := ht U hu i hi
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

variable {R : I → Row}

private theorem basic_open (h : RegularRows R) (i : I) :
    ∀ n, @IsOpen I (rowTopology R) ((R i).N i n) := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro n x hx
    rcases hx with rfl | hx
    · exact ⟨n, Subset.rfl⟩
    obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hx
    rcases (h i).piece k with he | ⟨j, m, he⟩
    · exact (he ▸ hx : x ∈ (∅ : Set I)).elim
    obtain ⟨l, hl⟩ := ih j j.property m x (he ▸ hx)
    exact ⟨l, fun y hy ↦ Or.inr (mem_iUnion₂.mpr ⟨k, hk, he.symm ▸ hl hy⟩)⟩

private theorem first_countable (h : RegularRows R) :
    @FirstCountableTopology I (rowTopology R) := by
  let := rowTopology R
  constructor
  intro i
  have hb : (𝓝 i).HasBasis (fun _ : ℕ ↦ True) ((R i).N i) := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨V, hs, ho, hi⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := ho i hi
      exact ⟨n, trivial, hn.trans hs⟩
    rintro ⟨n, _, hn⟩
    exact mem_of_superset ((basic_open h i n).mem_nhds ((R i).mem i n)) hn
  exact hb.isCountablyGenerated

private theorem separate_rows (h : RegularRows R) {i j : I} (hij : i < j) :
    ∃ n, Disjoint ((R i).D i) ((R j).N j n) := by
  obtain ⟨n, hn⟩ := (h j).late ⟨i, hij⟩
  refine ⟨n, disjoint_left.mpr ?_⟩
  rintro x hx (rfl | hy)
  · exact hij.not_ge ((h i).below (Or.inl hx))
  obtain ⟨k, hk, hx'⟩ := mem_iUnion₂.mp hy
  exact disjoint_left.mp (hn k hk) hx' (Or.inl hx)

private theorem hausdorff (h : RegularRows R) : @T2Space I (rowTopology R) := by
  let := rowTopology R
  apply (t2Space_iff I).mpr
  intro i j hij
  rcases lt_or_gt_of_ne hij with hlt | hlt
  · obtain ⟨n, hn⟩ := separate_rows h hlt
    exact ⟨_, _, basic_open h i 0, basic_open h j n, (R i).mem i 0, (R j).mem j n, hn⟩
  obtain ⟨n, hn⟩ := separate_rows h hlt
  exact ⟨_, _, basic_open h i n, basic_open h j 0, (R i).mem i n, (R j).mem j 0, hn.symm⟩

private theorem basic_compact (h : RegularRows R) (i : I) :
    ∀ n, @IsCompact I (rowTopology R) ((R i).N i n) := by
  let := rowTopology R
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have hc (k : ℕ) : IsCompact ((R i).P k) := by
      rcases (h i).piece k with he | ⟨j, m, he⟩
      · rw [he]
        exact isCompact_empty
      rw [he]
      exact ih j j.property m
    intro n
    refine isCompact_of_finite_subcover fun {ι} U ho hcov ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov ((R i).mem i n))
    obtain ⟨m, hm⟩ := ho a i ha
    have hs := (finite_Ico n m).isCompact_biUnion (fun k _ ↦ hc k)
    obtain ⟨t, ht⟩ := hs.elim_finite_subcover U ho (fun x hx ↦ by
      obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hx
      exact hcov (Or.inr (mem_iUnion₂.mpr ⟨k, hk.1, hx⟩)))
    classical
    refine ⟨insert a t, fun x hx ↦ ?_⟩
    by_cases he : x ∈ (R i).N i m
    · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, hm he⟩
    rcases hx with rfl | hx
    · exact (he ((R x).mem x m)).elim
    obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hx
    have hkm : k < m := lt_of_not_ge fun h ↦ he (Or.inr (mem_iUnion₂.mpr ⟨k, h, hx⟩))
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨k, ⟨hk, hkm⟩, hx⟩))
    exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hxb⟩

private theorem finite_trace (h : RegularRows R) (i j : I) :
    ((R i).E ∩ (R j).D j).Finite := by
  induction j using WellFoundedLT.induction with
  | ind j ih =>
    rcases lt_trichotomy j i with hji | rfl | hij
    · exact (h i).finite ⟨j, hji⟩
    · rcases (h j).separate with he | he
      · simp [he]
      simp only [Row.D, Row.N, he, iUnion_empty, insert_empty_eq]
      exact (finite_singleton _).subset inter_subset_right
    obtain ⟨n, hn⟩ := (h j).late ⟨i, hij⟩
    have hf (k : ℕ) : ((R i).E ∩ (R j).P k).Finite := by
      rcases (h j).piece k with he | ⟨l, m, he⟩
      · simp [he]
      rw [he]
      exact (ih l l.property).subset (inter_subset_inter_right _ ((R l).anti l (Nat.zero_le m)))
    refine ((finite_Iio n).biUnion (fun k _ ↦ hf k)).subset ?_
    rintro x ⟨hx, rfl | hx'⟩
    · exact (hij.not_gt ((h i).prior hx)).elim
    obtain ⟨k, _, hx'⟩ := mem_iUnion₂.mp hx'
    have hk : k < n := lt_of_not_ge fun h ↦ disjoint_left.mp (hn k h) hx' (Or.inr hx)
    exact mem_iUnion₂.mpr ⟨k, hk, hx, hx'⟩

private theorem closed_escaping (h : RegularRows R) (i : I) :
    @IsClosed I (rowTopology R) (R i).E := by
  let := rowTopology R
  have := hausdorff h
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun j hj ↦ ?_
  have hc : IsClosed ((R i).E ∩ (R j).D j) := (finite_trace h i j).isClosed
  exact ⟨(R j).D j ∩ ((R i).E ∩ (R j).D j)ᶜ, fun _ hx he ↦ hx.2 ⟨he, hx.1⟩,
    (basic_open h j 0).inter hc.isOpen_compl,
    (R j).mem j 0, fun he ↦ hj he.1⟩

/-- Compatible rows yield the required locally compact topology and
intersections with every member of a row witness closure at its centre. -/
theorem regular_data (h : RegularRows R) :
    ∃ b : LocalData, b.D = (fun i ↦ (R i).D i) ∧ b.E = (fun i ↦ (R i).E) ∧
      b.d = (fun i ↦ (R i).d) ∧ ∀ (i : I) (s : Set I),
      (∀ n, ((R i).N i n ∩ s).Nonempty) → i ∈ @closure I b.t s := by
  let := rowTopology R
  have hd (i : I) : ((R i).D i).Countable := by
    have hc : (Iic i).Countable := by
      rw [← insert_Iio]
      exact (to_countable (Iio i)).insert _
    exact hc.mono fun _ hx ↦ (h i).below (Or.inl hx)
  let b : LocalData :=
    { t := rowTopology R
      fst := first_countable h
      t2 := hausdorff h
      D := fun i ↦ (R i).D i
      E := fun i ↦ (R i).E
      d := fun i ↦ (R i).d
      cpt := fun i ↦ basic_compact h i 0
      op := fun i ↦ basic_open h i 0
      mem := fun i ↦ (R i).mem i 0
      cnt := hd
      closedE := closed_escaping h
      cntE := fun i ↦ (to_countable (Iio i)).mono (h i).prior
      finite := finite_trace h }
  refine ⟨b, rfl, rfl, rfl, fun i s hs ↦ mem_closure_iff.mpr ?_⟩
  intro U hu hi
  obtain ⟨n, hn⟩ := hu i hi
  exact (hs n).mono (inter_subset_inter_left _ hn)

end TopologyByExample.Escaping
