/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Point-countable bases and weak bases for regular spaces without T₁

Tag the points of the one-point compactification of an uncountable
discrete space, with the topology induced by forgetting tags. In the
metric presentation, dense partitions ensure that the points over each
class are topologically indistinguishable. Further summands mapping onto
convergent sequences with fixed tags force the cofinite neighborhoods at
infinity.

In a second presentation use pairs of tags over infinity. At one member
of each pair, require a tail of the corresponding sequence and the other
member of the pair. At the latter member require the whole class. This
weak base is point-countable, but the image under the closed sequence-
covering projection admits no point-countable weak base.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Topology TopologicalSpace Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.TaggedClasses

open SpmAndArxivSurveys

private abbrev K := ℕ → Bool
private structure D where
  val : K

private instance : TopologicalSpace D := ⊥
private instance : DiscreteTopology D := ⟨rfl⟩

private abbrev Tag := ℕ → K
private abbrev Words := ℕ → Tag

private structure X where
  cls : OnePoint D
  tag : Tag

private instance : TopologicalSpace X := induced X.cls inferInstance
private instance : RegularSpace X := regularSpace_induced _
private theorem forget : Surjective X.cls := fun a ↦ ⟨⟨a, default⟩, rfl⟩

private instance : CompactSpace X := by
  have h : IsInducing X.cls := ⟨rfl⟩
  exact ⟨h.isCompact_iff.mpr (by rw [image_univ, range_eq_univ.mpr forget]; exact isCompact_univ)⟩

private theorem feeble : IsFeeblyCompact X := by
  intro S hs hl
  have hf := hl.finite_of_compact fun i ↦ (hs _ i.property).2
  exact finite_univ_iff.mp hf

private theorem small_compl {U : Set X} (hu : IsOpen U) (h : (⟨∞, default⟩ : X) ∈ U) :
    {d : D | (⟨d, default⟩ : X) ∉ U}.Finite := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  exact ((OnePoint.isOpen_iff_of_mem' (show ∞ ∈ V from h)).mp hv).1.finite_of_discrete

private theorem large (h : (univ : Set D).Countable) : False := by
  have : Countable D := countable_univ_iff.mp h
  have hi : Injective D.mk := fun _ _ h ↦ D.mk.inj h
  obtain ⟨g, hg⟩ := countable_iff_exists_surjective.mp hi.countable
  obtain ⟨n, hn⟩ := hg fun i ↦ !(g i i)
  have he := congrFun hn n
  simp at he

private theorem no_base : ¬ HasPointCountableBase X := by
  rintro ⟨B, hb, hc⟩
  let x : X := ⟨∞, default⟩
  have h : (univ : Set D).Countable := by
    refine ((hc x).biUnion fun U hu ↦ (small_compl (hb.isOpen hu.1) hu.2).countable).mono ?_
    intro d _
    have ho : IsOpen (X.cls ⁻¹' {(d : OnePoint D)}ᶜ) :=
      isOpen_induced_iff.mpr ⟨_, isClosed_singleton.isOpen_compl, rfl⟩
    obtain ⟨V, hv, hx, hsub⟩ := hb.exists_subset_of_mem_open (show x ∈ _ from
      OnePoint.infty_ne_coe d) ho
    exact mem_iUnion₂.mpr ⟨V, ⟨hv, hx⟩, fun hV ↦ hsub hV rfl⟩
  exact large h

private noncomputable def readTag (w : Words) : Tag := by
  classical
  exact if h : ∃ t, ∀ᶠ n in atTop, w n = t then h.choose else default

/-- Every prescribed tag occurs on every nonempty open set in the word space. -/
private theorem dense_tags (t : Tag) {U : Set Words} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ w ∈ U, readTag w = t := by
  classical
  obtain ⟨v, hv⟩ := hne
  obtain ⟨I, W, hw, hsub⟩ := isOpen_pi_iff.mp hu v hv
  let w : Words := fun n ↦ if n ∈ I then v n else t
  have he : ∀ᶠ n in atTop, w n = t := by
    filter_upwards [eventually_gt_atTop (I.sup id)] with n hn
    have h : n ∉ I := fun h ↦ hn.not_ge (Finset.le_sup (f := id) h)
    simp [w, h]
  refine ⟨w, hsub ?_, ?_⟩
  · intro i hi
    simpa [w, show i ∈ I from hi] using (hw i hi).2
  · unfold readTag
    split
    · rename_i h
      obtain ⟨n, hn, ht⟩ := (h.choose_spec.and he).exists
      exact hn.symm.trans ht
    · exact False.elim (by rename_i h; exact h ⟨t, he⟩)

private abbrev I := ℕ ↪ D

private def code (s : I) : Tag := fun n ↦ (s n).val

private theorem code_injective : Injective code := by
  intro s t h
  ext n
  exact congrArg D.mk (congrFun h n)

private abbrev M := (Σ _ : OnePoint D, Words) ⊕ Σ _ : I, OnePoint ℕ

private theorem metric : MetrizableSpace M := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  have : MetrizableSpace (OnePoint ℕ) := metrizableSpace_of_t3_secondCountable _
  have : IsCompletelyMetrizableSpace (OnePoint ℕ) := by
    let := TopologicalSpace.metrizableSpaceMetric (OnePoint ℕ)
    infer_instance
  infer_instance

private def arm (s : I) : OnePoint ℕ → OnePoint D :=
  OnePoint.rec ∞ (fun n ↦ s n)

private noncomputable def proj : M → X
  | .inl ⟨a, w⟩ => ⟨a, readTag w⟩
  | .inr ⟨s, n⟩ => ⟨arm s n, code s⟩

private theorem onto : Surjective proj := by
  rintro ⟨a, t⟩
  obtain ⟨w, -, hw⟩ := dense_tags t isOpen_univ univ_nonempty
  exact ⟨.inl ⟨a, w⟩, by simp [proj, hw]⟩

private theorem quotient : IsQuotientMap proj := by
  refine ⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, onto⟩
  rw [isOpen_coinduced, isOpen_sum_iff, isOpen_sigma_iff, isOpen_sigma_iff]
  constructor
  · intro hu
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    constructor
    · intro a
      change IsOpen {w : Words | a ∈ V}
      by_cases ha : a ∈ V <;> simp [ha]
    · intro s
      rw [OnePoint.isOpen_def]
      refine ⟨fun h ↦ ?_, isOpen_discrete _⟩
      have hfin := ((OnePoint.isOpen_iff_of_mem' (show ∞ ∈ V from h)).mp hv).1.finite_of_discrete
      exact (hfin.preimage s.injective.injOn).isCompact
  · rintro ⟨hL, hR⟩
    have sat (a : OnePoint D) (t u : Tag) (h : (⟨a, t⟩ : X) ∈ U) :
        (⟨a, u⟩ : X) ∈ U := by
      obtain ⟨w, -, hw⟩ := dense_tags t isOpen_univ univ_nonempty
      have ho : IsOpen {v : Words | (⟨a, readTag v⟩ : X) ∈ U} := hL a
      obtain ⟨v, hv, he⟩ := dense_tags u ho ⟨w, by simpa [hw] using h⟩
      exact he ▸ (show (⟨a, readTag v⟩ : X) ∈ U from hv)
    let V := {a : OnePoint D | (⟨a, default⟩ : X) ∈ U}
    refine isOpen_induced_iff.mpr ⟨V, ?_, ?_⟩
    · rw [OnePoint.isOpen_def]
      refine ⟨fun h ↦ Set.Finite.isCompact ?_, isOpen_discrete _⟩
      let E := (OnePoint.some ⁻¹' V : Set D)ᶜ
      by_contra hE
      let e := Set.Infinite.natEmbedding E hE
      let s : I := e.trans (Embedding.subtype _)
      have hfin := (((OnePoint.isOpen_def.mp (hR s)).1 (sat ∞ _ _ h))).finite_of_discrete
      obtain ⟨n, hn⟩ := hfin.eventually_cofinite_notMem.exists
      exact (e n).property (sat (s n) (code s) _ (of_not_not hn))
    · ext ⟨a, t⟩
      exact ⟨sat a _ _, sat a _ _⟩

private theorem separable (x : X) : SeparableSpace (proj ⁻¹' {x}) := by
  have := metric
  let l : Words → M := fun w ↦ .inl ⟨x.cls, w⟩
  have hl : Continuous l := continuous_inl.comp continuous_sigmaMk
  let J := {s : I // code s = x.tag}
  have : Subsingleton J := ⟨fun i j ↦
    Subtype.ext (code_injective (i.property.trans j.property.symm))⟩
  let r : J → OnePoint ℕ → M := fun s n ↦ .inr ⟨s.val, n⟩
  have hr (s : J) : Continuous (r s) := continuous_inr.comp continuous_sigmaMk
  have hs := (isSeparable_range hl).union
    (IsSeparable.iUnion fun s : J ↦ isSeparable_range (hr s))
  refine (hs.mono ?_).separableSpace
  rintro (⟨a, w⟩ | ⟨s, n⟩) h
  · have he : a = x.cls := congrArg X.cls (show proj (.inl ⟨a, w⟩) = x from h)
    subst a
    exact Or.inl ⟨w, rfl⟩
  · have he : code s = x.tag := congrArg X.tag (show proj (.inr ⟨s, n⟩) = x from h)
    exact Or.inr (mem_iUnion.mpr ⟨⟨s, he⟩, n, rfl⟩)

/-- TBE-OP-3102 is false under its regularity assumption without T₁. -/
public theorem op3102 : ¬ LinZhangFeeblyCompactQuotientSImageHasPointCountableBase := by
  have := metric
  let := TopologicalSpace.metrizableSpaceMetric M
  exact fun h ↦ no_base (h X feeble ⟨M, inferInstance, proj, quotient, separable⟩)

assert_standard_axioms op3102

/-! ## A closed sequence-covering map -/

private inductive Z
  | ordinary (d : D) (s : Option I)
  | marker (s : Option I)
  | lead (s : I)

open Z

private def erase : Z → OnePoint D
  | ordinary d _ => d
  | marker _ => ∞
  | lead _ => ∞

private def label : Z → Option I
  | ordinary _ s | marker s => s
  | lead s => some s

private instance : TopologicalSpace Z := induced erase inferInstance
private instance : RegularSpace Z := regularSpace_induced _
private theorem inducing : IsInducing erase := ⟨rfl⟩

private theorem seq : IsSequenceCoveringMap erase := by
  have h : Surjective erase := by
    intro a
    cases a using OnePoint.rec with
    | coe d => exact ⟨ordinary d none, rfl⟩
    | infty => exact ⟨marker none, rfl⟩
  refine ⟨inducing.continuous, h, ?_⟩
  intro s a hs
  obtain ⟨z, rfl⟩ := h a
  choose u hu using fun n ↦ h (s n)
  exact ⟨u, z, inducing.tendsto_nhds_iff.mpr (by rwa [show erase ∘ u = s from funext hu]),
    rfl, hu⟩

private theorem closed : IsClosedMap erase := by
  intro U hu
  obtain ⟨V, hv, rfl⟩ := inducing.isClosed_iff.mp hu
  rwa [image_preimage_eq _ seq.2.1]

private def ray (s : I) (n : ℕ) : Set Z :=
  insert (lead s) (insert (marker (some s)) {z | ∃ m ≥ n, z = ordinary (s m) (some s)})

private def near : Z → ℕ → Set Z
  | lead s => ray s
  | ordinary d _ => fun _ ↦ erase ⁻¹' {(d : OnePoint D)}
  | marker _ => fun _ ↦ erase ⁻¹' {∞}

private theorem near_anti (z : Z) : Antitone (near z) := by
  intro m n h
  cases z with
  | lead s =>
    rintro x (h' | h' | ⟨k, hk, rfl⟩)
    · exact Or.inl h'
    · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr ⟨k, h.trans hk, rfl⟩)
  | ordinary | marker => exact Subset.rfl

private theorem pc : IsPointCountableSet (⋃ z, range (near z)) := by
  intro z
  have hf : {s : I | some s = label z}.Subsingleton :=
    fun _ h _ h' ↦ Option.some.inj (h.trans h'.symm)
  refine ((hf.finite.countable.biUnion fun s _ ↦ countable_range (ray s)).insert
    (erase ⁻¹' {erase z})).mono ?_
  rintro U ⟨hu, hz⟩
  obtain ⟨x, n, rfl⟩ := mem_iUnion.mp hu
  cases x with
  | lead s =>
    refine Or.inr (mem_iUnion₂.mpr ⟨s, ?_, mem_range_self n⟩)
    rcases hz with rfl | rfl | ⟨m, -, rfl⟩ <;> rfl
  | marker s =>
    have he : erase z = ∞ := hz
    exact Or.inl (by rw [he]; rfl)
  | ordinary d s =>
    have he : erase z = d := hz
    exact Or.inl (by rw [he]; rfl)

private theorem weak : IsWeakBase (fun z ↦ range (near z)) := by
  constructor
  · intro z
    refine ⟨range_nonempty _, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      cases z with
      | lead => exact Or.inl rfl
      | marker | ordinary => rfl
    · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
      exact ⟨_, mem_range_self (max m n), subset_inter
        (near_anti z (le_max_left _ _)) (near_anti z (le_max_right _ _))⟩
  intro U
  constructor
  · intro hu
    obtain ⟨V, hv, rfl⟩ := inducing.isOpen_iff.mp hu
    rintro (⟨d, s⟩ | ⟨s⟩ | ⟨s⟩) hx
    · exact ⟨_, mem_range_self 0, preimage_mono (singleton_subset_iff.mpr hx)⟩
    · exact ⟨_, mem_range_self 0, preimage_mono (singleton_subset_iff.mpr hx)⟩
    · have hf := ((OnePoint.isOpen_iff_of_mem' (show ∞ ∈ V from hx)).mp hv).1.finite_of_discrete
      have he := (hf.preimage s.injective.injOn).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      obtain ⟨n, hn⟩ := eventually_atTop.mp he
      refine ⟨_, mem_range_self n, ?_⟩
      rintro x (rfl | rfl | ⟨m, hm, rfl⟩)
      · exact hx
      · exact hx
      · exact of_not_not (hn m hm)
  · intro h
    have hn (z : Z) (hz : z ∈ U) : ∃ n, near z n ⊆ U := by
      obtain ⟨_, ⟨n, rfl⟩, hs⟩ := h z hz
      exact ⟨n, hs⟩
    have sat (z : Z) (hz : z ∈ U) : erase ⁻¹' {erase z} ⊆ U := by
      obtain ⟨n, hs⟩ := hn z hz
      cases z with
      | ordinary | marker => exact hs
      | lead s =>
        obtain ⟨m, hm⟩ := hn (marker (some s)) (hs (Or.inr (Or.inl rfl)))
        exact hm
    refine inducing.isOpen_iff.mpr ⟨erase '' U, ?_, ?_⟩
    · rw [OnePoint.isOpen_def]
      refine ⟨fun hinf ↦ Set.Finite.isCompact ?_, isOpen_discrete _⟩
      let E := (OnePoint.some ⁻¹' (erase '' U) : Set D)ᶜ
      by_contra hE
      let e := Set.Infinite.natEmbedding E hE
      let s : I := e.trans (Embedding.subtype _)
      obtain ⟨z, hz, he⟩ := hinf
      obtain ⟨n, hs⟩ := hn (lead s) (sat z hz he.symm)
      exact (e n).property ⟨_, hs (Or.inr (Or.inr ⟨n, le_rfl, rfl⟩)), rfl⟩
    · refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro z ⟨x, hx, he⟩
      exact sat x hx he.symm

private theorem weak_open {B : OnePoint D → Set (Set (OnePoint D))} (hb : IsWeakBase B)
    {V : Set (OnePoint D)} (hv : V ∈ B ∞) : IsOpen V := by
  apply (hb.2 V).mpr
  intro x hx
  cases x using OnePoint.rec with
  | infty => exact ⟨V, hv, Subset.rfl⟩
  | coe d =>
    have ho : IsOpen ({(d : OnePoint D)} : Set (OnePoint D)) :=
      (OnePoint.isOpen_iff_of_notMem (OnePoint.infty_ne_coe d)).mpr (isOpen_discrete _)
    obtain ⟨U, hu, hs⟩ := (hb.2 _).mp ho _ (mem_singleton _)
    exact ⟨U, hu, hs.trans (singleton_subset_iff.mpr hx)⟩

/-- TBE-OP-4378 is false when the regular source need not be T₁. -/
public theorem op4378 : ¬ LinZhangSeqCoveringClosedImageRegularPointCountableWeakBase := by
  intro h
  obtain ⟨B, hb, hc⟩ := h Z (OnePoint D) erase seq closed ⟨_, weak, pc⟩
  have hcount : (B ∞).Countable := by
    apply (hc ∞).mono
    intro V hv
    exact ⟨mem_iUnion.mpr ⟨∞, hv⟩, (hb.1 ∞).2.1 V hv⟩
  have hf (V : Set (OnePoint D)) (hv : V ∈ B ∞) : {d : D | (d : OnePoint D) ∉ V}.Finite :=
    ((OnePoint.isOpen_iff_of_mem' ((hb.1 ∞).2.1 V hv)).mp (weak_open hb hv)).1.finite_of_discrete
  apply large
  refine (hcount.biUnion fun V hv ↦ (hf V hv).countable).mono ?_
  intro d _
  have ho : IsOpen ({(d : OnePoint D)} : Set (OnePoint D))ᶜ := isClosed_singleton.isOpen_compl
  obtain ⟨V, hv, hs⟩ := (hb.2 _).mp ho ∞ (OnePoint.infty_ne_coe _)
  exact mem_iUnion₂.mpr ⟨V, hv, fun hd ↦ hs hd rfl⟩

assert_standard_axioms op4378

end TopologyByExample.OpenProblems.Resolved.TaggedClasses
