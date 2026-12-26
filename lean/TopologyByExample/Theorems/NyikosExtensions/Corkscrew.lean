/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableCorkscrewSequences
public import TopologyByExample.Theorems.NyikosExtensions.Basic

/-!
# Weight and embeddings for the corkscrew sequence construction

The uniform variant uses boxes with eventually constant sides. A finite
list of basic open sets, a common tail and a starting index suffice to
specify a smaller box. Thus the construction preserves the bound on weight.
The first-coordinate copy with constant tail embeds, and still embeds in
the Kolmogorov quotient if the original space is T₀.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CorkscrewSequences OpenProblems

variable {Z : Type} [TopologicalSpace Z] {a b : Z}

private def axis (a b z : Z) : Seqs True a b := cut 1 fun _ ↦ z

omit [TopologicalSpace Z] in
private theorem zero_axis (a b z : Z) : (axis a b z).val 0 = z :=
  cut_of_lt Nat.zero_lt_one _

/-- The first coordinate gives an embedded copy of the original space. -/
private theorem isEmbedding_axis [T1Space Z] (hab : a ≠ b) : IsEmbedding (axis a b) := by
  have hc : Continuous (axis a b) :=
    (continuous_cut 1).comp (continuous_pi fun _ ↦ continuous_id)
  refine ⟨isInducing_iff_nhds.mpr ?_, fun x y h ↦ ?_⟩
  · intro z
    refine le_antisymm (tendsto_iff_comap.mp hc.continuousAt) ?_
    intro U hu
    let O (i : ℕ) : Set Z := if i = 0 then interior U else {b}ᶜ
    have ho : IsOpen (box 0 O : Set (Seqs True a b)) := by
      refine isOpen_box hab ?_ (fun _ ↦ ⟨{b}ᶜ, ?_⟩) ?_
      · intro i
        unfold O
        split
        · exact isOpen_interior
        exact isClosed_singleton.isOpen_compl
      · exact (eventually_gt_atTop 0).mono fun i hi ↦ ite_eq_right hi.ne'
      · intro i hi
        simp [O, hi.ne']
    have hz : axis a b z ∈ box 0 O := by
      intro i hi
      rcases hi.eq_or_lt with rfl | hi
      · simpa only [O, ite_eq_left, zero_axis] using mem_interior_iff_mem_nhds.mpr hu
      simp only [O, ite_eq_right hi.ne', axis, cut_of_ge (show 1 ≤ i from hi)]
      exact hab
    refine ⟨_, ho.mem_nhds hz, fun x hx ↦ interior_subset ?_⟩
    simpa only [O, ite_eq_left, zero_axis] using hx 0 le_rfl
  rw [← zero_axis a b x, ← zero_axis a b y, h]

/-- A finite list of basic sides and one side repeated on the tail. -/
private abbrev Code (B : Set (Set Z)) := ℕ × List B × B

private def sides {B : Set (Set Z)} (b : Z) (p : Code B) (i : ℕ) : Set Z :=
  (p.2.1[i]?.getD p.2.2).val ∩ {z | p.1 < i → z ≠ b}

private theorem open_box [T1Space Z] (hab : a ≠ b)
    {B : Set (Set Z)} (hb : IsTopologicalBasis B) (p : Code B) :
    IsOpen (box p.1 (sides b p) : Set (Seqs True a b)) := by
  refine isOpen_box hab ?_ (fun _ ↦ ⟨p.2.2.val ∩ {b}ᶜ, ?_⟩) (fun _ h hx ↦ hx.2 h rfl)
  · intro i
    refine (hb.isOpen (p.2.1[i]?.getD p.2.2).property).inter ?_
    by_cases h : p.1 < i
    · simpa [h] using (isOpen_ne (x := b))
    simp [h]
  · filter_upwards [eventually_ge_atTop p.2.1.length, eventually_gt_atTop p.1] with i hi hi'
    simp only [sides, List.getElem?_eq_none hi, Option.getD_none, hi', forall_const]
    rfl

private theorem basis [T1Space Z] (hab : a ≠ b) {B : Set (Set Z)} (hb : IsTopologicalBasis B) :
    IsTopologicalBasis (range fun p : Code B ↦ (box p.1 (sides b p) : Set (Seqs True a b))) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨p, rfl⟩
    exact open_box hab hb p
  intro x U hx hu
  obtain ⟨O, ho, htail, hxO, hOU⟩ := CorkscrewSequences.isOpen_iff.mp hu x hx
  obtain ⟨n, hn⟩ := x.property
  obtain ⟨T, ht⟩ := htail trivial
  obtain ⟨k, hk⟩ := eventually_atTop.mp ht
  let N := max (max n k) (start x)
  have he (i : ℕ) : ∃ V : B, start x ≤ i → x.val i ∈ V.val ∧ V.val ⊆ O i := by
    by_cases hi : start x ≤ i
    · obtain ⟨V, hv, hV, hs⟩ := hb.exists_subset_of_mem_open (hxO i hi) (ho i)
      exact ⟨⟨V, hv⟩, fun _ ↦ ⟨hV, hs⟩⟩
    obtain ⟨V, hv, -⟩ := hb.exists_subset_of_mem_open (mem_univ a) isOpen_univ
    exact ⟨⟨V, hv⟩, fun h ↦ (hi h).elim⟩
  choose V hV using he
  let p : Code B := (start x, List.ofFn (fun i : Fin N ↦ V i), V N)
  have hc (i : ℕ) (hi : start x ≤ i) :
      x.val i ∈ (p.2.1[i]?.getD p.2.2).val ∧ (p.2.1[i]?.getD p.2.2).val ⊆ O i := by
    by_cases h : i < N
    · have hl : i < p.2.1.length := by simpa [p] using h
      simpa [List.getElem?_eq_getElem hl, p, h] using hV i hi
    have hl : p.2.1.length ≤ i := by simpa [p] using le_of_not_gt h
    have he₁ : x.val i = x.val N := (hn i (by omega)).trans (hn N (by omega)).symm
    have he₂ : O i = O N := (hk i (by omega)).trans (hk N (by omega)).symm
    rw [List.getElem?_eq_none hl, Option.getD_none, he₁, he₂]
    exact hV N (le_max_right _ _)
  exact ⟨_, mem_range_self p, fun i hi ↦ ⟨(hc i hi).1, ne_of_start_lt hab x⟩,
    fun y hy ↦ hOU fun i hi ↦ (hc i hi).2 (hy i hi).1⟩

/-- The uniform corkscrew sequence space preserves weight below the continuum. -/
public theorem sequences_weight [T1Space Z] (hab : a ≠ b) (h : topWeight Z < 𝔠) :
    topWeight (Seqs True a b) < 𝔠 := by
  obtain ⟨B, hb, hc⟩ := exists_basis Z
  refine (topWeight_le (basis hab hb)).trans_lt (mk_range_le.trans_lt ?_)
  let κ := max ℵ₀ #B
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  have hB : #B ≤ κ := le_max_right _ _
  simp only [Code, mk_prod, lift_id, mk_nat]
  exact (mul_le_of_le hκ hκ (mul_le_of_le hκ (mk_list_le_max _) hB)).trans_lt
    (max_lt aleph0_lt_continuum (hc.trans_lt h))

/-- Given two points indistinguishable by continuous real functions, the
uniform corkscrew and its Kolmogorov quotient give an ℝ-rigid extension
preserving first countability, separability and the weight bound. -/
public theorem rigid_from_pair [T3Space Z] [FirstCountableTopology Z] [SeparableSpace Z]
    (hab : a ≠ b) (h : topWeight Z < 𝔠) (he : ∀ f : Z → ℝ, Continuous f → f a = f b) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T3Space Y ∧ FirstCountableTopology Y ∧
      SeparableSpace Y ∧ StronglyConnectedSpace Y ∧ topWeight Y < 𝔠 ∧
      ∃ e : Z → Y, IsEmbedding e := by
  let S := Seqs True a b
  have hr : RegularSpace (SeparationQuotient S) :=
    KolmogorovQuotient.regularSpace_iff.mpr (regularSpace hab)
  have hf : FirstCountableTopology (SeparationQuotient S) :=
    KolmogorovQuotient.firstCountableTopology_iff.mpr
      (SeparableCorkscrewSequences.firstCountableTopology hab)
  have hs : SeparableSpace (SeparationQuotient S) :=
    KolmogorovQuotient.separableSpace_iff.mpr SeparableCorkscrewSequences.separableSpace
  have hc : StronglyConnectedSpace (SeparationQuotient S) :=
    KolmogorovQuotient.stronglyConnectedSpace_iff.mpr (stronglyConnectedSpace hab he)
  have hi := SeparationQuotient.isInducing_mk.comp (isEmbedding_axis hab).isInducing
  refine ⟨SeparationQuotient S, inferInstance, inferInstance, hf, hs, hc, ?_,
    _, hi, hi.injective⟩
  obtain ⟨B, hb, hB⟩ := exists_basis S
  exact (topWeight_le (KolmogorovQuotient.isInducing_mkSection.isTopologicalBasis hb)).trans_lt
    (mk_image_le.trans_lt (hB.trans_lt (sequences_weight hab h)))

end TopologyByExample.Nyikos
