/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.History

/-!
# Proper coanalytic vertical sections

At an unmarked longitude each pair of graphs contributes heights. A height
decodes its originating real via one of countably many Borel maps. A second
family of maps reads the earlier reals. This yields a Borel relation with
countable forward sections that compares every two deleted heights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open PolishBiconnectedVL

namespace History

attribute [local instance] instTopologicalSpaceFinsetNat instDiscreteTopologyFinsetNat
  instMeasurableSpaceKInd instBorelSpaceKInd instPolishSpaceTaskParam instMeasurableSpaceTaskParam
  instBorelSpaceTaskParam

/-- The possible heights in the open chart. -/
abbrev Height := ↥(Ioo (0 : ℝ) 1)

/-- The graph pair specified by a real, using the task in its even positions. -/
def pair (a : Cantor) : AdmissiblePair := codePair a (pOf a).val.2

/-- The union of the unmarked parts of the selected pairs. -/
def deleted (S : Set Cantor) : Set K := ⋃ a ∈ S, (pair a).carrier \ D

/-- The deleted heights above a fixed longitude. -/
def heights (S : Set Cantor) (x : Cantor) : Set Height :=
  (fun t ↦ openChart (x, t)) ⁻¹' deleted S

private theorem countable_graph (x : Cantor) {w : List Bool}
    (g : cylinder w → Height) :
    {t : Height | openChart (x, t) ∈ range fun y : cylinder w ↦
      openChart (y.val, g y)}.Countable := by
  apply Set.Subsingleton.countable
  rintro s ⟨y, hy⟩ t ⟨z, hz⟩
  obtain ⟨hys, hst⟩ := Prod.mk.inj (openChart_injective hy)
  obtain ⟨hzt, htt⟩ := Prod.mk.inj (openChart_injective hz)
  have he : y = z := Subtype.ext (hys.trans hzt.symm)
  exact hst.symm.trans ((congrArg g he).trans htt)

private theorem countable_pair (x : Cantor) (J : AdmissiblePair) :
    {t : Height | openChart (x, t) ∈ J.carrier}.Countable :=
  (countable_graph x J.g₀).union (countable_graph x J.g₁)

private def relation (x : Cantor) : Set (Height × Height) :=
  ⋃ j : ℕ, ⋃ i : Track, {p | openChart (x, p.2) ∈
    (pair (read i (decoder j p.1.val))).carrier}

private theorem measurable_relation (x : Cantor) : MeasurableSet (relation x) := by
  refine MeasurableSet.iUnion fun j ↦ MeasurableSet.iUnion fun i ↦ ?_
  have hm : Measurable (fun p : Height × Height ↦ read i (decoder j p.1.val)) :=
    (continuous_read i).measurable.comp ((measurable_decoder j).comp
      (measurable_subtypeVal.comp measurable_fst))
  have hq := (continuous_snd.comp continuous_subtypeVal).measurable.comp (measurable_pOf.comp hm)
  exact measurableSet_mem_codePair.preimage ((hm.prodMk hq).prodMk
    (continuous_openChart.measurable.comp (measurable_const.prodMk measurable_snd)))

private theorem countable_relation (x : Cantor) (t : Height) :
    {s : Height | (t, s) ∈ relation x}.Countable := by
  have h := countable_iUnion fun j : ℕ ↦ countable_iUnion fun i : Track ↦
    countable_pair x (pair (read i (decoder j t.val)))
  apply h.mono
  intro s hs
  obtain ⟨j, i, he⟩ := mem_iUnion₂.mp hs
  exact mem_iUnion₂.mpr ⟨j, i, he⟩

private theorem reads_height {x : Cantor} {s t : Height} {a b : Cantor}
    (ha : openChart (x, t) ∈ (pair a).carrier \ D)
    (hb : openChart (x, s) ∈ (pair b).carrier \ D)
    (he : ∃ i, read i a = b) : (t, s) ∈ relation x := by
  obtain ⟨j, -, hj⟩ := exists_decoder_of_mem_codePair_sdiff_D ha
  obtain ⟨i, rfl⟩ := he
  exact mem_iUnion₂.mpr ⟨j, i, show openChart (x, s) ∈
    (pair (read i (decoder j t.val))).carrier from by rw [hj]; exact hb.1⟩

/-- Every analytic subset of a vertical section of the deleted region is countable. -/
theorem Comparable.heights_thin {S : Set Cantor} (hs : Comparable S) (x : Cantor)
    {T : Set Height} (ht : T ⊆ heights S x) (ha : AnalyticSet T) : T.Countable := by
  have hr : @MeasurableSet (Height × Height) (borel _) (relation x) := by
    rw [← BorelSpace.measurable_eq]
    exact measurable_relation x
  apply countable_of_analytic_clique ha hr (countable_relation x)
  intro t ht' s hs'
  obtain ⟨a, ha', hat⟩ := mem_iUnion₂.mp (ht ht')
  obtain ⟨b, hb, hbs⟩ := mem_iUnion₂.mp (ht hs')
  exact (hs a ha' b hb).imp (reads_height hat hbs) (reads_height hbs hat)

private theorem uncountable_word {S : Set Cantor} (hs : ¬S.Countable) :
    ∃ w, ¬{a ∈ S | (pair a).word = w}.Countable := by
  by_contra! h
  have hc : (⋃ w, {a ∈ S | (pair a).word = w}).Countable := countable_iUnion h
  apply hs
  apply hc.mono
  intro a ha
  simp only [mem_iUnion, mem_ofPred_eq]
  exact ⟨(pair a).word, ha, rfl⟩

/-- Above all but countably many longitudes in some cylinder the deleted
heights form an uncountable set. -/
theorem large_sections {S : Set Cantor} (hs : ¬S.Countable) :
    ∃ w, ∀ x ∈ cylinder w \ range pickPt, ¬(heights S x).Countable := by
  obtain ⟨w, hw⟩ := uncountable_word hs
  refine ⟨w, fun x hx h ↦ hw ?_⟩
  apply (h.biUnion (fun t _ ↦ countable_range (fun j ↦ decoder j t.val))).mono
  rintro a ⟨ha, he⟩
  let y : cylinder (pair a).word := ⟨x, by rw [he]; exact hx.1⟩
  let t := (pair a).g₀ y
  have hmem : openChart (x, t) ∈ (pair a).carrier \ D := by
    refine ⟨Or.inl ⟨y, rfl⟩, ?_⟩
    rintro ⟨n, hn⟩
    exact hx.2 ⟨n, congrArg Prod.fst (openChart_injective hn)⟩
  obtain ⟨j, -, hj⟩ := exists_decoder_of_mem_codePair_sdiff_D hmem
  exact mem_iUnion₂.mpr ⟨t, mem_iUnion₂.mpr ⟨a, ha, hmem⟩, j, hj⟩

/-- For uncountably many comparable codes the deleted region is nonanalytic. -/
theorem Comparable.not_analytic_deleted {S : Set Cantor} (h : Comparable S)
    (hs : ¬S.Countable) : ¬AnalyticSet (deleted S) := by
  intro ha
  obtain ⟨w, hw⟩ := large_sections hs
  obtain ⟨x, hx⟩ := Set.not_subset.mp (show ¬cylinder w ⊆ range pickPt from
    fun he ↦ uncountable_cylinder w ((countable_range _).mono he))
  have : PolishSpace Height := isOpen_Ioo.polishSpace
  exact hw x hx (h.heights_thin x Subset.rfl
    (ha.preimage (continuous_openChart.comp (continuous_const.prodMk continuous_id))))

end History
end TopologyByExample.LiphamComplexity
