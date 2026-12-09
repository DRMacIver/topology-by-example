/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.CatBasic

/-!
# A light Kuratowski–Ulam theorem, and the clopen pieces `Cyl A d t`

General topology:

* `residual_sections_of_mem_residual` (and the symmetric
  `residual_sections_of_mem_residual'`): if `Q ⊆ X × Y` is comeagre and `Y` is second countable,
  then comeagre many vertical sections of `Q` are comeagre; no Baire hypothesis is needed;
* `isMeagre_sections_of_isMeagre`: the same for meagre sets;
* `mem_residual_of_sections`: conversely, a Baire measurable set with comeagre many comeagre
  sections is comeagre, for Baire spaces `X`, `Y` with `Y` second countable;
* `prod_mem_residual`: products of comeagre sets are comeagre.

Clopen pieces of `P(A)`: `Cyl A d t` is closed (hence a compact Baire space as a subtype), it is
nonempty iff `t ∩ d ⊆ A`, and a non-meagre Baire measurable subset of a piece with `d` finite is
relatively comeagre in some nonempty smaller piece `Cyl A d' t'` with `d ⊆ d'` finite
(`exists_relComeager_subCyl`).

These are standard facts (the Kuratowski–Ulam theorem in the light form needed by B. De Bondt,
I. Farah, A. Vignati, *Trivial isomorphisms between reduced products*, arXiv:2307.06731
(preprint)); the proofs here are the usual ones, written out in our own words, and are not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace Set.Notation

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

section KU

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Preimages of comeagre sets under homeomorphisms are comeagre. -/
lemma preimage_mem_residual_homeomorph {s : Set Y} (e : X ≃ₜ Y) (hs : s ∈ residual Y) :
    e ⁻¹' s ∈ residual X := by
  rw [← e.residual_map_eq] at hs
  exact hs

/-- For a dense open `O ⊆ X × Y` with `Y` second countable, comeagre many vertical sections of
`O` are dense. -/
lemma dense_sections_of_isOpen_of_dense [SecondCountableTopology Y] {O : Set (X × Y)}
    (ho : IsOpen O) (hd : Dense O) : {x | Dense {y | (x, y) ∈ O}} ∈ residual X := by
  set B := {V ∈ countableBasis Y | V.Nonempty}
  have hBc : B.Countable := (countable_countableBasis Y).mono fun _ h => h.1
  have hW : ∀ V ∈ B, Prod.fst '' (O ∩ univ ×ˢ V) ∈ residual X := by
    intro V hV
    refine residual_of_dense_open
      (isOpenMap_fst _ (ho.inter (isOpen_univ.prod (isOpen_of_mem_countableBasis hV.1)))) ?_
    rw [dense_iff_inter_open]
    intro U hU hUne
    obtain ⟨⟨x, y⟩, hxy, hO⟩ := hd.inter_open_nonempty _ (hU.prod
      (isOpen_of_mem_countableBasis hV.1)) (hUne.prod hV.2)
    exact ⟨x, hxy.1, ⟨(x, y), ⟨hO, mem_univ _, hxy.2⟩, rfl⟩⟩
  refine mem_of_superset ((countable_bInter_mem hBc).2 hW) fun x hx => ?_
  rw [mem_ofPred_eq, (isBasis_countableBasis Y).dense_iff]
  intro V hV hVne
  obtain ⟨⟨x', y⟩, ⟨hO, -, hy⟩, rfl⟩ := mem_iInter₂.1 hx V ⟨hV, hVne⟩
  exact ⟨y, hy, hO⟩

/-- **Kuratowski–Ulam, light form.** If `Q ⊆ X × Y` is comeagre and `Y` is second countable,
then comeagre many vertical sections of `Q` are comeagre. -/
theorem residual_sections_of_mem_residual [SecondCountableTopology Y] {Q : Set (X × Y)}
    (hQ : Q ∈ residual (X × Y)) : {x | {y | (x, y) ∈ Q} ∈ residual Y} ∈ residual X := by
  obtain ⟨S, hSo, hSd, hSc, hS⟩ := mem_residual_iff.1 hQ
  refine mem_of_superset ((countable_bInter_mem hSc).2 fun t ht =>
    dense_sections_of_isOpen_of_dense (hSo t ht) (hSd t ht)) fun x hx => ?_
  have hx' := mem_iInter₂.1 hx
  refine mem_of_superset ((countable_bInter_mem hSc).2 fun t ht => residual_of_dense_open
    ((hSo t ht).preimage (continuous_const.prodMk continuous_id)) (hx' t ht)) fun y hy => ?_
  exact hS fun t ht => mem_iInter₂.1 hy t ht

/-- **Kuratowski–Ulam, light form, horizontal sections.** If `Q ⊆ X × Y` is comeagre and `X` is
second countable, then comeagre many horizontal sections of `Q` are comeagre. -/
theorem residual_sections_of_mem_residual' [SecondCountableTopology X] {Q : Set (X × Y)}
    (hQ : Q ∈ residual (X × Y)) : {y | {x | (x, y) ∈ Q} ∈ residual X} ∈ residual Y :=
  residual_sections_of_mem_residual
    (preimage_mem_residual_homeomorph (Homeomorph.prodComm Y X) hQ)

/-- If `M ⊆ X × Y` is meagre and `Y` is second countable, then comeagre many vertical sections
of `M` are meagre. -/
theorem isMeagre_sections_of_isMeagre [SecondCountableTopology Y] {M : Set (X × Y)}
    (hM : IsMeagre M) : {x | IsMeagre {y | (x, y) ∈ M}} ∈ residual X :=
  residual_sections_of_mem_residual hM

/-- If `M ⊆ X × Y` is meagre and `X` is second countable, then comeagre many horizontal sections
of `M` are meagre. -/
theorem isMeagre_sections_of_isMeagre' [SecondCountableTopology X] {M : Set (X × Y)}
    (hM : IsMeagre M) : {y | IsMeagre {x | (x, y) ∈ M}} ∈ residual Y :=
  residual_sections_of_mem_residual' hM

/-- Products of comeagre sets are comeagre. -/
theorem prod_mem_residual {s : Set X} {t : Set Y} (hs : s ∈ residual X) (ht : t ∈ residual Y) :
    s ×ˢ t ∈ residual (X × Y) := by
  have h1 : Prod.fst ⁻¹' s ∈ residual (X × Y) :=
    tendsto_residual_of_isOpenMap continuous_fst isOpenMap_fst hs
  have h2 : Prod.snd ⁻¹' t ∈ residual (X × Y) :=
    tendsto_residual_of_isOpenMap continuous_snd isOpenMap_snd ht
  rw [Set.prod_eq]
  exact inter_mem h1 h2

/-- **Kuratowski–Ulam, converse direction.** In a product of Baire spaces with `Y` second
countable, a Baire measurable set comeagre many of whose vertical sections are comeagre is
comeagre. -/
theorem mem_residual_of_sections [BaireSpace X] [BaireSpace Y] [SecondCountableTopology Y]
    {E : Set (X × Y)} (hE : BaireMeasurableSet E)
    (h : {x | {y | (x, y) ∈ E} ∈ residual Y} ∈ residual X) : E ∈ residual (X × Y) := by
  by_contra hE'
  obtain ⟨U, hU, hEU⟩ := hE.compl.residualEq_isOpen
  obtain ⟨⟨x0, y0⟩, hp⟩ : U.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    apply hE'
    filter_upwards [hEU.mem_iff] with p hp
    simpa using hp
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x0 y0 hp
  have hG : {p : X × Y | p ∈ Eᶜ ↔ p ∈ U} ∈ residual (X × Y) := hEU.mem_iff
  obtain ⟨x, hxu', hx1, hx2⟩ := (dense_of_mem_residual
    (inter_mem (residual_sections_of_mem_residual hG) h)).inter_open_nonempty u hu ⟨x0, hxu⟩
  obtain ⟨y, hyv', hy1, hy2⟩ := (dense_of_mem_residual (inter_mem hx1 hx2)).inter_open_nonempty
    v hv ⟨y0, hyv⟩
  exact (hy1.2 (huv ⟨hxu', hyv'⟩)) hy2

/-- **Kuratowski–Ulam, converse direction, on an open set.** If `E` is Baire measurable and
comeagre many `x ∈ U` (with `U` open) have comeagre vertical section, then comeagre many points of
`U × Y` lie in `E`. -/
theorem mem_residual_of_sections_on [BaireSpace X] [BaireSpace Y] [SecondCountableTopology Y]
    {E : Set (X × Y)} (hE : BaireMeasurableSet E) {U : Set X} (hU : IsOpen U)
    (h : ∀ᶠ x in residual X, x ∈ U → {y | (x, y) ∈ E} ∈ residual Y) :
    ∀ᶠ p in residual (X × Y), p.1 ∈ U → p ∈ E := by
  have hE' : BaireMeasurableSet (E ∪ Prod.fst ⁻¹' Uᶜ) :=
    hE.union (hU.preimage continuous_fst).baireMeasurableSet.compl
  have hres := mem_residual_of_sections hE' (by
    filter_upwards [h] with x hx
    by_cases hxU : x ∈ U
    · exact mem_of_superset (hx hxU) fun y hy => Or.inl hy
    · exact Filter.univ_mem' fun _ => Or.inr hxU)
  filter_upwards [hres] with p hp hpU
  exact hp.resolve_right (not_not.2 hpU)

end KU

/-! ### The clopen pieces `Cyl A d t` -/

/-- The pieces `Cyl A d t` are closed in `P(ℕ)` (for any `d`). -/
lemma isClosed_Cyl (A d t : Set ℕ) : IsClosed (Cyl A d t) := by
  have h : Cyl A d t = (⋂ n ∈ Aᶜ, {X : Set ℕ | n ∉ X}) ∩
      ⋂ n ∈ d, {X : Set ℕ | n ∈ X ↔ n ∈ t} := by
    ext X
    simp only [Cyl, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_compl_iff]
    rw [← mem_cyl_iff (d := d) (Y := t)]
    simp only [cyl, mem_ofPred_eq]
    exact and_congr_left' ⟨fun h n hn hnX => hn (h hnX), fun h n hnX => by_contra fun hn =>
      h n hn hnX⟩
  rw [h]
  refine (isClosed_biInter fun n _ => (isClopen_mem n).compl.isClosed).inter
    (isClosed_biInter fun n _ => ?_)
  by_cases hnt : n ∈ t
  · simpa [hnt] using (isClopen_mem n).isClosed
  · convert (isClopen_mem n).compl.isClosed using 1
    ext X
    simp [hnt]

/-- A closed subset of `P(ℕ)` is compact as a subspace. -/
lemma compactSpace_of_isClosed {S : Set (Set ℕ)} (hS : IsClosed S) : CompactSpace S :=
  isCompact_iff_compactSpace.1 hS.isCompact

/-- A closed subset of `P(ℕ)` is a Baire space. -/
lemma baireSpace_of_isClosed {S : Set (Set ℕ)} (hS : IsClosed S) : BaireSpace S :=
  haveI := compactSpace_of_isClosed hS
  inferInstance

/-- The pieces `Cyl A d t` are compact. -/
instance (A d t : Set ℕ) : CompactSpace (Cyl A d t) := compactSpace_of_isClosed (isClosed_Cyl _ _ _)

/-- The pieces `Cyl A d t` are Baire spaces. -/
instance (A d t : Set ℕ) : BaireSpace (Cyl A d t) := baireSpace_of_isClosed (isClosed_Cyl _ _ _)

/-- `t ∩ d` lies in `Cyl A d t` when it is a subset of `A`. -/
lemma inter_mem_Cyl {A d t : Set ℕ} (htA : t ∩ d ⊆ A) : t ∩ d ∈ Cyl A d t :=
  ⟨htA, by rw [inter_assoc, inter_self]⟩

/-- `Cyl A d t` is nonempty iff `t ∩ d ⊆ A`. -/
lemma Cyl_nonempty_iff {A d t : Set ℕ} : (Cyl A d t).Nonempty ↔ t ∩ d ⊆ A :=
  ⟨fun ⟨_, hXA, hX⟩ => hX ▸ inter_subset_left.trans hXA, fun h => ⟨_, inter_mem_Cyl h⟩⟩

/-- `Cyl A ∅ ∅` is the power set of `A`. -/
lemma Cyl_empty_empty (A : Set ℕ) : Cyl A ∅ ∅ = {X | X ⊆ A} := by
  ext X; simp [Cyl]

/-- A non-meagre Baire measurable subset of a clopen piece `Cyl A d t` (with `d` finite) is
relatively comeagre in some nonempty smaller piece `Cyl A d' t'` with `d ⊆ d'` finite. -/
theorem exists_relComeager_subCyl {A d t : Set ℕ} (hd : d.Finite) {T : Set (Set ℕ)}
    (hT : BaireMeasurableSet {x : Cyl A d t | x.val ∈ T}) (hm : ¬ RelMeagre (Cyl A d t) T) :
    ∃ d' t' : Set ℕ, d ⊆ d' ∧ d'.Finite ∧ Cyl A d' t' ⊆ Cyl A d t ∧ (Cyl A d' t').Nonempty ∧
      RelComeager (Cyl A d' t') T := by
  obtain ⟨W, hW, hTW⟩ := hT.residualEq_isOpen
  obtain ⟨z, hz⟩ : W.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    apply hm
    change _ ∈ residual _
    filter_upwards [hTW.mem_iff] with p hp
    simpa using hp
  obtain ⟨W0, hW0, hW0W⟩ := isOpen_induced_iff.1 hW
  have hzW0 : z.val ∈ W0 := by rw [← hW0W] at hz; exact hz
  obtain ⟨m, hm⟩ := exists_cyl_subset hW0 hzW0
  have hsub : Cyl A (d ∪ Iio m) z.val ⊆ Cyl A d t := by
    rintro X ⟨hXA, hX⟩
    refine ⟨hXA, ?_⟩
    rw [← z.property.2]
    have h1 := mem_cyl_iff.1 (show X ∈ cyl (d ∪ Iio m) z.val from hX)
    exact mem_cyl_iff.2 fun n hn => h1 n (Or.inl hn)
  refine ⟨d ∪ Iio m, z.val, subset_union_left, hd.union (finite_Iio m), hsub,
    ⟨z.val, z.property.1, rfl⟩, ?_⟩
  have hopen : IsOpen (Cyl A d t ↓∩ Cyl A (d ∪ Iio m) z.val) := by
    have : Cyl A d t ↓∩ Cyl A (d ∪ Iio m) z.val =
        Subtype.val ⁻¹' cyl (d ∪ Iio m) z.val := by
      ext x
      exact ⟨fun h => h.2, fun h => ⟨x.property.1, h⟩⟩
    rw [this]
    exact (isClopen_cyl (hd.union (finite_Iio m)) _).isOpen.preimage continuous_subtypeVal
  have hemb := Topology.IsOpenEmbedding.inclusion hsub hopen
  have hG := tendsto_residual_of_isOpenMap hemb.continuous hemb.isOpenMap hTW.mem_iff
  unfold RelComeager
  filter_upwards [hG] with x hx
  have hxW : inclusion hsub x ∈ W := by
    rw [← hW0W]
    refine hm (mem_cyl_iff.2 fun n hn => ?_)
    exact mem_cyl_iff.1 (show x.val ∈ cyl (d ∪ Iio m) z.val from x.property.2) n (Or.inr hn)
  exact (hx.2 hxW : (inclusion hsub x).val ∈ T)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
