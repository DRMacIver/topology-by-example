/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# A compact F-space whose character is smaller than its weight

This disproves the statement that every infinite compact Hausdorff F-space satisfies
`χ(X) = w(X)`.

Let `S` be the Cantor cube `ℝ → Bool`, so `#S = 2 ^ 𝔠`, and let `𝓐` be the σ-algebra of sets
which differ from a set of the product σ-algebra on `S` by a countable set. The space is the
Stone space of `𝓐`, realised as the image of `βS` in `𝓐 → Bool`. It is an F-space because `𝓐`
is closed under countable unions, and its weight is at least `2 ^ 𝔠` because every point of `S`
gives an isolated point. The product σ-algebra has only `𝔠` members and separates disjoint
countable sets, which yields a local base of size at most `𝔠` at every point.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.PearlTopologyProceedings1
open scoped symmDiff MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0588

/-- The underlying set of the algebra. -/
private abbrev S : Type := ℝ → Bool

/-- A set differs from a set of the product σ-algebra by a countable set. -/
private def Good (a : Set S) : Prop := ∃ b : Set S, MeasurableSet b ∧ (a ∆ b).Countable

private theorem good_measurable {b : Set S} (hb : MeasurableSet b) : Good b :=
  ⟨b, hb, by simp⟩

private theorem good_countable {c : Set S} (hc : c.Countable) : Good c :=
  ⟨∅, MeasurableSet.empty, by rwa [← bot_eq_empty, symmDiff_bot]⟩

private theorem good_compl {a : Set S} (ha : Good a) : Good aᶜ := by
  obtain ⟨b, hb, h⟩ := ha
  exact ⟨bᶜ, hb.compl, by rwa [compl_symmDiff_compl]⟩

private theorem good_iUnion {ι : Type*} [Countable ι] {a : ι → Set S} (ha : ∀ i, Good (a i)) :
    Good (⋃ i, a i) := by
  choose b hb h using ha
  refine ⟨⋃ i, b i, MeasurableSet.iUnion hb, (countable_iUnion h).mono ?_⟩
  intro s hs
  simp only [mem_symmDiff, mem_iUnion, not_exists] at hs ⊢
  rcases hs with ⟨⟨i, hi⟩, hn⟩ | ⟨⟨i, hi⟩, hn⟩
  · exact ⟨i, Or.inl ⟨hi, hn i⟩⟩
  · exact ⟨i, Or.inr ⟨hi, hn i⟩⟩

private theorem good_iInter {ι : Type*} [Countable ι] {a : ι → Set S} (ha : ∀ i, Good (a i)) :
    Good (⋂ i, a i) := by
  have h := good_compl (good_iUnion fun i ↦ good_compl (ha i))
  rwa [compl_iUnion, iInter_congr fun i ↦ compl_compl (a i)] at h

private theorem good_inter {a b : Set S} (ha : Good a) (hb : Good b) : Good (a ∩ b) := by
  rw [inter_eq_iInter]
  exact good_iInter fun i ↦ by cases i <;> assumption

/-- The algebra. -/
private abbrev A : Type := {a : Set S // Good a}

open scoped Classical in
/-- The trace of an ultrafilter on the algebra. -/
private noncomputable def e (p : Ultrafilter S) : A → Bool := fun a ↦ decide (a.val ∈ p)

private theorem e_eq_true (p : Ultrafilter S) (a : A) : e p a = true ↔ a.val ∈ p := by
  simp [e]

private theorem continuous_e : Continuous e := by
  refine continuous_pi fun a ↦ continuous_discrete_rng.2 fun v ↦ ?_
  cases v
  · have h : (fun p ↦ e p a) ⁻¹' {false} = {p : Ultrafilter S | a.valᶜ ∈ p} := by
      ext p
      simp [e, Ultrafilter.compl_mem_iff_notMem]
    rw [h]
    exact ultrafilter_isOpen_basic _
  · have h : (fun p ↦ e p a) ⁻¹' {true} = {p : Ultrafilter S | a.val ∈ p} := by
      ext p
      simp [e]
    rw [h]
    exact ultrafilter_isOpen_basic _

/-- The Stone space of the algebra. -/
private abbrev X : Type := range e

private instance : CompactSpace X := isCompact_iff_compactSpace.1 (isCompact_range continuous_e)

/-- The point of the Stone space given by an ultrafilter on `S`. -/
private noncomputable def pt (p : Ultrafilter S) : X := ⟨e p, mem_range_self p⟩

private theorem exists_pt (x : X) : ∃ p, pt p = x := by
  obtain ⟨p, hp⟩ := x.property
  exact ⟨p, Subtype.ext hp⟩

/-- The basic clopen set given by a member of the algebra. -/
private def box (a : A) : Set X := {x | x.val a = true}

private theorem pt_mem_box (p : Ultrafilter S) (a : A) : pt p ∈ box a ↔ a.val ∈ p :=
  e_eq_true p a

private theorem isClopen_box (a : A) : IsClopen (box a) :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply a).comp continuous_subtypeVal)

private theorem box_mono {a b : A} (h : a.val ⊆ b.val) : box a ⊆ box b := by
  intro x hx
  obtain ⟨p, rfl⟩ := exists_pt x
  rw [pt_mem_box] at hx ⊢
  exact mem_of_superset hx h

private theorem isBasis_box : IsTopologicalBasis (range box) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
  · rintro _ ⟨a, rfl⟩
    exact (isClopen_box a).isOpen
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hV x.val hx
  obtain ⟨p, rfl⟩ := exists_pt x
  let c : F → Set S := fun i ↦ if e p i.val = true then i.val.val else i.val.valᶜ
  have hc : ∀ i, Good (c i) := fun i ↦ by
    simp only [c]
    split
    · exact i.val.property
    · exact good_compl i.val.property
  have hcp : ∀ i, c i ∈ p := fun i ↦ by
    simp only [c]
    split
    · next h => exact (e_eq_true p _).1 h
    · next h => exact Ultrafilter.compl_mem_iff_notMem.2 fun h' ↦ h ((e_eq_true p _).2 h')
  refine ⟨box ⟨⋂ i, c i, good_iInter hc⟩, mem_range_self _,
    (pt_mem_box _ _).2 (iInter_mem.2 hcp), fun y hy ↦ ?_⟩
  obtain ⟨q, rfl⟩ := exists_pt y
  rw [pt_mem_box] at hy
  refine hsub fun a ha ↦ ?_
  have h : e q a = e p a := by
    have hq : c ⟨a, ha⟩ ∈ q := mem_of_superset hy (iInter_subset c ⟨a, ha⟩)
    simp only [c] at hq
    split at hq
    · next h => rw [h, e_eq_true]; exact hq
    · next h =>
      rw [Bool.not_eq_true] at h
      rw [h, Bool.eq_false_iff, Ne, e_eq_true]
      exact Ultrafilter.compl_mem_iff_notMem.1 hq
  change e q a ∈ u a
  rw [h]
  exact (hu a ha).2

private theorem exists_box_subset {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ a : A, x ∈ box a ∧ box a ⊆ U := by
  obtain ⟨_, ⟨a, rfl⟩, h⟩ := isBasis_box.exists_subset_of_mem_open hx hU
  exact ⟨a, h⟩

/-- A singleton, as a member of the algebra. -/
private def single (s : S) : A := ⟨{s}, good_countable (countable_singleton s)⟩

private theorem box_single (s : S) : box (single s) = {pt (pure s)} := by
  ext x
  obtain ⟨p, rfl⟩ := exists_pt x
  rw [pt_mem_box, mem_singleton_iff]
  constructor
  · intro h
    obtain ⟨t, ht, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton s) h
    rw [mem_singleton_iff.1 ht]
  · intro h
    have h' : pt p ∈ box (single s) := by
      rw [h, pt_mem_box]
      exact Ultrafilter.mem_pure.2 rfl
    exact (pt_mem_box _ _).1 h'

private theorem pt_pure_injective : Injective fun s : S ↦ pt (pure s) := by
  intro s t h
  have h' : pt (pure s) ∈ box (single t) := by
    rw [box_single]
    exact h
  exact (pt_mem_box _ _).1 h'

private theorem mk_S : #S = 2 ^ 𝔠 := by
  simp [mk_real]

private theorem le_topWeight : (2 : Cardinal) ^ 𝔠 ≤ topWeight X := by
  refine le_csInf ⟨_, range box, isBasis_box, rfl⟩ ?_
  rintro _ ⟨B, hB, rfl⟩
  rw [← mk_S]
  have h : ∀ s : S, ∃ V : B, (V : Set X) = {pt (pure s)} := fun s ↦ by
    obtain ⟨V, hV, hmem, hsub⟩ := hB.exists_subset_of_mem_open
      (mem_singleton (pt (pure s))) (box_single s ▸ (isClopen_box (single s)).isOpen)
    exact ⟨⟨V, hV⟩, hsub.antisymm (singleton_subset_iff.2 hmem)⟩
  choose V hV using h
  refine mk_le_of_injective (f := V) fun s t hst ↦ pt_pure_injective ?_
  exact singleton_injective ((hV s).symm.trans ((congrArg Subtype.val hst).trans (hV t)))

/-- A cozero set is a countable union of basic clopen sets. -/
private theorem exists_cover (f : C(X, ℝ)) :
    ∃ T : Set A, T.Countable ∧ {x | f x ≠ 0} = ⋃ a ∈ T, box a := by
  have h : ∀ n : ℕ, ∃ t : Finset A, (∀ a ∈ t, box a ⊆ {x | f x ≠ 0}) ∧
      {x | 1 / ((n : ℝ) + 1) ≤ |f x|} ⊆ ⋃ a ∈ t, box a := by
    intro n
    have hK : IsCompact {x | 1 / ((n : ℝ) + 1) ≤ |f x|} :=
      (isClosed_le continuous_const (map_continuous f).abs).isCompact
    have hopen : IsOpen {x | f x ≠ 0} := isOpen_ne_fun (map_continuous f) continuous_const
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover
      (fun a : {a : A // box a ⊆ {x | f x ≠ 0}} ↦ box a.val) (fun a ↦ (isClopen_box _).isOpen) (by
        intro x hx
        have hx0 : f x ≠ 0 := by
          intro h0
          have : 1 / ((n : ℝ) + 1) ≤ 0 := by simpa [h0] using hx
          exact absurd this (not_le.2 Nat.one_div_pos_of_nat)
        obtain ⟨a, ha, hsub⟩ := exists_box_subset hopen hx0
        exact mem_iUnion.2 ⟨⟨a, hsub⟩, ha⟩)
    classical
    refine ⟨t.image Subtype.val, fun a ha ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 ha
      exact b.property
    · obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 (ht hx)
      exact mem_iUnion₂.2 ⟨b.val, Finset.mem_image_of_mem _ hb, hxb⟩
  choose t ht hcov using h
  refine ⟨⋃ n, (t n : Set A), countable_iUnion fun n ↦ (t n).countable_toSet, ?_⟩
  refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun a ha ↦ ?_)
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hx)
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov n hn.le)
    exact mem_iUnion₂.2 ⟨a, mem_iUnion.2 ⟨n, ha⟩, hxa⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 ha
    exact ht n a hn

private instance : FSpace X where
  out f g hfg := by
    obtain ⟨T, hT, hf⟩ := exists_cover f
    obtain ⟨T', -, hg⟩ := exists_cover g
    have : Countable T := hT.to_subtype
    let W : A := ⟨⋃ a : T, a.val.val, good_iUnion fun a ↦ a.val.property⟩
    have h1 : {x | f x ≠ 0} ⊆ box W := by
      rw [hf]
      exact iUnion₂_subset fun a ha ↦ box_mono (subset_iUnion (fun a : T ↦ a.val.val) ⟨a, ha⟩)
    have h2 : {x | g x ≠ 0} ⊆ (box W)ᶜ := by
      rw [hg]
      refine iUnion₂_subset fun b hb x hx hxW ↦ ?_
      obtain ⟨p, rfl⟩ := exists_pt x
      rw [pt_mem_box] at hx hxW
      obtain ⟨s, hsb, hsW⟩ := p.nonempty_of_mem (inter_mem hx hxW)
      obtain ⟨a, hsa⟩ := mem_iUnion.1 hsW
      have hf' : pt (pure s) ∈ {x | f x ≠ 0} := by
        rw [hf]
        exact mem_iUnion₂.2 ⟨a.val, a.property, (pt_mem_box _ _).2 (Ultrafilter.mem_pure.2 hsa)⟩
      have hg' : pt (pure s) ∈ {x | g x ≠ 0} := by
        rw [hg]
        exact mem_iUnion₂.2 ⟨b, hb, (pt_mem_box _ _).2 (Ultrafilter.mem_pure.2 hsb)⟩
      exact disjoint_left.1 hfg hf' hg'
    exact disjoint_compl_right.mono (closure_minimal h1 (isClopen_box W).isClosed)
      (closure_minimal h2 (isClopen_box W).compl.isClosed)

private theorem mk_measurable : #{b : Set S | MeasurableSet b} ≤ 𝔠 := by
  let G : Set (Set S) := range fun i : ℝ ↦ {s : S | s i = true}
  have hG : (inferInstance : MeasurableSpace S) ≤ MeasurableSpace.generateFrom G := by
    refine iSup_le fun i ↦ ?_
    rintro _ ⟨t, -, rfl⟩
    have htrue : MeasurableSet[MeasurableSpace.generateFrom G] {s : S | s i = true} :=
      MeasurableSpace.measurableSet_generateFrom (mem_range_self i)
    have h : ∀ v : Bool,
        MeasurableSet[MeasurableSpace.generateFrom G] ((fun s : S ↦ s i) ⁻¹' {v}) := by
      intro v
      cases v
      · have he : (fun s : S ↦ s i) ⁻¹' {false} = {s : S | s i = true}ᶜ := by
          ext s
          simp
        rw [he]
        exact htrue.compl
      · exact htrue
    have he : (fun s : S ↦ s i) ⁻¹' t = ⋃ v ∈ t, (fun s : S ↦ s i) ⁻¹' {v} := by
      ext s
      simp
    rw [he]
    exact MeasurableSet.biUnion t.to_countable fun v _ ↦ h v
  refine (mk_le_mk_of_subset (t := {b | MeasurableSet[MeasurableSpace.generateFrom G] b})
    fun b hb ↦ hG b hb).trans ((MeasurableSpace.cardinal_measurableSet_le G).trans ?_)
  refine (power_le_power_right (max_le ?_ (nat_lt_continuum 2).le)).trans
    continuum_power_aleph0.le
  exact mk_range_le.trans mk_real.le

/-- The product σ-algebra separates disjoint countable sets. -/
private theorem exists_separator {C D : Set S} (hC : C.Countable) (hD : D.Countable)
    (h : Disjoint C D) : ∃ E : Set S, MeasurableSet E ∧ C ⊆ E ∧ Disjoint E D := by
  have hne : ∀ c ∈ C, ∀ d ∈ D, ∃ i, c i ≠ d i := fun c hc d hd ↦
    Function.ne_iff.1 fun hcd ↦ disjoint_left.1 h hc (hcd ▸ hd)
  choose i hi using hne
  let j : C → D → ℝ := fun c d ↦ i c.val c.property d.val d.property
  refine ⟨⋃ c : C, ⋂ d : D, {s | s (j c d) = c.val (j c d)}, ?_, ?_, ?_⟩
  · have : Countable C := hC.to_subtype
    have : Countable D := hD.to_subtype
    refine MeasurableSet.iUnion fun c ↦ MeasurableSet.iInter fun d ↦ ?_
    exact measurable_pi_apply _ (measurableSet_singleton _)
  · exact fun c hc ↦ mem_iUnion.2 ⟨⟨c, hc⟩, mem_iInter.2 fun d ↦ rfl⟩
  · refine disjoint_left.2 fun s hs hsD ↦ ?_
    obtain ⟨c, hc⟩ := mem_iUnion.1 hs
    exact hi c.val c.property s hsD (mem_iInter.1 hc ⟨s, hsD⟩).symm

private theorem topCharacterAt_le (x : X) : topCharacterAt X x ≤ 𝔠 := by
  have key : ∀ T : Set A, #T ≤ 𝔠 → (∀ a ∈ T, x ∈ box a) →
      (∀ a : A, x ∈ box a → ∃ b ∈ T, box b ⊆ box a) → topCharacterAt X x ≤ 𝔠 := by
    intro T hT hx hbase
    refine le_trans (csInf_le' ?_) (mk_image_le.trans hT : #(box '' T) ≤ 𝔠)
    refine ⟨box '' T, ?_, fun U hU hxU ↦ ?_, rfl⟩
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨(isClopen_box a).isOpen, hx a ha⟩
    · obtain ⟨a, hxa, haU⟩ := exists_box_subset hU hxU
      obtain ⟨b, hb, hsub⟩ := hbase a hxa
      exact ⟨box b, mem_image_of_mem _ hb, hsub.trans haU⟩
  obtain ⟨p, rfl⟩ := exists_pt x
  by_cases hp : ∃ c : Set S, c.Countable ∧ c ∈ p
  · obtain ⟨c, hc, hcp⟩ := hp
    refine key {a | a.val ⊆ c ∧ a.val ∈ p} ?_ (fun a ha ↦ (pt_mem_box _ _).2 ha.2) fun a ha ↦ ?_
    · have hle : #{a : A | a.val ⊆ c ∧ a.val ∈ p} ≤ #(𝒫 c) :=
        mk_le_of_injective (f := fun a ↦ (⟨a.val.val, a.property.1⟩ : 𝒫 c)) fun a b hab ↦
          Subtype.ext (Subtype.ext (congrArg (fun z : 𝒫 c ↦ z.val) hab))
      refine hle.trans ?_
      rw [mk_powerset, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero hc.le_aleph0
    · rw [pt_mem_box] at ha
      let b : A := ⟨a.val ∩ c, good_inter a.property (good_countable hc)⟩
      exact ⟨b, ⟨inter_subset_right, inter_mem ha hcp⟩, box_mono inter_subset_left⟩
  · have hnot : ∀ c : Set S, c.Countable → cᶜ ∈ p := fun c hc ↦
      Ultrafilter.compl_mem_iff_notMem.2 fun h ↦ hp ⟨c, hc, h⟩
    obtain ⟨C, hC, hsep⟩ : ∃ C : Set S, C.Countable ∧ ∀ D : Set S, D.Countable →
        ∃ E : Set S, MeasurableSet E ∧ E ∈ p ∧ Disjoint E (D \ C) := by
      by_cases h : ∀ D : Set S, D.Countable →
          ∃ E : Set S, MeasurableSet E ∧ E ∈ p ∧ Disjoint E D
      · refine ⟨∅, countable_empty, fun D hD ↦ ?_⟩
        rw [sdiff_empty]
        exact h D hD
      · push Not at h
        obtain ⟨C, hC, hmeet⟩ := h
        refine ⟨C, hC, fun D hD ↦ ?_⟩
        obtain ⟨E, hE, hCE, hED⟩ := exists_separator hC (hD.mono sdiff_subset) disjoint_sdiff_right
        refine ⟨E, hE, ?_, hED⟩
        by_contra hEp
        exact hmeet Eᶜ hE.compl (Ultrafilter.compl_mem_iff_notMem.2 hEp)
          (disjoint_compl_left_iff_subset.2 hCE)
    let g : {b : Set S | MeasurableSet b} → A := fun b ↦
      ⟨b.val ∩ Cᶜ, good_inter (good_measurable b.property) (good_compl (good_countable hC))⟩
    refine key (g '' {b | b.val ∈ p}) ?_ ?_ fun a ha ↦ ?_
    · exact mk_image_le.trans ((mk_set_le _).trans mk_measurable)
    · rintro _ ⟨b, hb, rfl⟩
      exact (pt_mem_box _ _).2 (inter_mem hb (hnot C hC))
    · rw [pt_mem_box] at ha
      obtain ⟨b₀, hb₀, hD⟩ := a.property
      have hb₀p : b₀ ∈ p := by
        refine mem_of_superset (inter_mem ha (hnot _ hD)) fun s hs ↦ ?_
        by_contra h
        exact hs.2 (Or.inl ⟨hs.1, h⟩)
      obtain ⟨E, hE, hEp, hdis⟩ := hsep _ hD
      let b : {b : Set S | MeasurableSet b} := ⟨b₀ ∩ E, hb₀.inter hE⟩
      refine ⟨g b, mem_image_of_mem _ (inter_mem hb₀p hEp), box_mono fun s hs ↦ ?_⟩
      obtain ⟨⟨hsb, hsE⟩, hsC⟩ := hs
      by_contra h
      exact disjoint_left.1 hdis hsE ⟨Or.inr ⟨hsb, h⟩, hsC⟩

/-- There is an infinite compact Hausdorff F-space whose character differs from its weight. -/
theorem disproved : ¬ PearlA10CompactFSpaceCharacterEqualsWeight := by
  intro h
  have hinf : Infinite X := Infinite.of_injective _ pt_pure_injective
  have heq := h X hinf inferInstance inferInstance inferInstance
  have hchar : topCharacter X ≤ 𝔠 := ciSup_le' topCharacterAt_le
  exact (cantor 𝔠).not_ge (le_topWeight.trans (heq ▸ hchar))

end TopologyByExample.OpenProblems.Resolved.TbeOp0588
