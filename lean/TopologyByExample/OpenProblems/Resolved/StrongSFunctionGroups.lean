/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.TodorcevicStrongS
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.Separation
import TopologyByExample.Operators.Product

/-!
# Function groups on Todorčević's strong S-space

Under CH let S be the locally countable strong S-space, and let G be the group of continuous
integer-valued functions on S with the pointwise topology. Each finite power of G is hereditarily
Lindelöf. Indeed, after fixing a finite pattern of integer values in a basic open set, we can
thin the tuples of evaluation points to a countable dense set without changing the union.

The countably supported functions approximate the constant one, but no countable family of
them can do so. Evaluation on this subspace also detects the failure of hereditary Lindelöfness
in the next function space.

This file was written by Codex (OpenAI's GPT-6.3 Astra model) working under the direction
of Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StrongSFunctionGroups

open FrontierMined TkachukCpOpenProblems

private abbrev S := TodorcevicStrongSSpace

private def functions : AddSubgroup (S → ℤ) where
  carrier := {f | Continuous f}
  zero_mem' := continuous_const
  add_mem' := fun hf hg => Continuous.add hf hg
  neg_mem' := fun hf => Continuous.neg hf

private abbrev G := ↥functions

private theorem cont (f : G) : Continuous f.val := f.property

private abbrev Pattern (n : ℕ) := Σ k : ℕ, Fin k → Fin n × ℤ

private def cell {n : ℕ} (p : Pattern n) (s : Fin p.1 → S) : Set (Fin n → G) :=
  {g | ∀ i, (g (p.2 i).1).val (s i) = (p.2 i).2}

private theorem cell_basis {n : ℕ} {U : Set (Fin n → G)} (ho : IsOpen U)
    {f : Fin n → G} (hf : f ∈ U) :
    ∃ (p : Pattern n) (s : Fin p.1 → S), f ∈ cell p s ∧ cell p s ⊆ U := by
  classical
  obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp ho f hf
  have aux (j : F) : ∃ t : Finset S, ∀ g : G, (∀ x ∈ t, g.val x = (f j).val x) → g ∈ V j := by
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (hv j j.prop).1
    have hmem := (hv j j.prop).2
    rw [← he] at hmem ⊢
    obtain ⟨t, u, hu, hs⟩ := isOpen_pi_iff.mp hw _ hmem
    exact ⟨t, fun g hg => hs fun x hx => (hg x hx).symm ▸ (hu x hx).2⟩
  choose t ht using aux
  let J := Σ j : F, ↥(t j)
  let e := (Fintype.equivFin J).symm
  refine ⟨⟨Fintype.card J, fun i => ⟨(e i).1, (f (e i).1).val (e i).2⟩⟩,
    fun i => (e i).2, fun _ => rfl, fun g hg => hsub fun j hj => ?_⟩
  apply ht ⟨j, hj⟩
  intro x hx
  obtain ⟨i, hi⟩ := e.surjective ⟨⟨j, hj⟩, ⟨x, hx⟩⟩
  have h : (g (e i).1).val (e i).2 = (f (e i).1).val (e i).2 := hg i
  rw [hi] at h
  exact h

private theorem power_hl (ch : (𝔠 : Cardinal.{0}) = ℵ₁) (n : ℕ) :
    HereditarilyLindelofSpace (Fin n → G) := by
  classical
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  refine ⟨fun A _ => isLindelof_of_countable_subcover ?_⟩
  intro ι U ho hcov
  let T (p : Pattern n) := {s : Fin p.1 → S | ∃ i, cell p s ⊆ U i}
  have sep (p : Pattern n) : SeparableSpace (T p) :=
    TodorcevicStrongSSpace.separableSpace_finite_power_subtype hb _ _
  choose D hc hd using fun p => exists_countable_dense (T p)
  let idx (p : Pattern n) (s : T p) := s.prop.choose
  refine ⟨⋃ p, idx p '' D p, countable_iUnion fun p => (hc p).image _, ?_⟩
  intro f hf
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hf)
  obtain ⟨p, s, hs, hu⟩ := cell_basis (ho i) hi
  let W : Set (T p) := ⋂ j, {t | (f (p.2 j).1).val (t.val j) = (p.2 j).2}
  have hw : IsOpen W := isOpen_iInter_of_finite fun j =>
    (isOpen_discrete ({(p.2 j).2} : Set ℤ)).preimage
      ((cont _).comp ((continuous_apply j).comp continuous_subtypeVal))
  obtain ⟨t, ht, htd⟩ := dense_iff_inter_open.mp (hd p) W hw
    ⟨⟨s, i, hu⟩, mem_iInter.mpr hs⟩
  exact mem_iUnion₂.mpr ⟨idx p t, mem_iUnion.mpr ⟨p, mem_image_of_mem _ htd⟩,
    t.prop.choose_spec (mem_iInter.mp ht)⟩

private theorem hl (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : HereditarilyLindelofSpace G := by
  have := power_hl ch 1
  let e : (Fin 1 → G) → G := fun f => f 0
  have he : Function.Surjective e := fun x => ⟨fun _ => x, rfl⟩
  refine ⟨fun A _ => ?_⟩
  simpa only [image_preimage_eq _ he] using
    (HereditarilyLindelofSpace.isLindelof (e ⁻¹' A)).image
      (show Continuous e from continuous_apply _)

private def A : Set G := {f | {s | f.val s ≠ 0}.Countable}

private theorem small_values (ch : (𝔠 : Cardinal.{0}) = ℵ₁) (t : Finset S) :
    ∃ f ∈ A, ∀ x ∈ t, f.val x = 1 := by
  classical
  have := TodorcevicStrongSSpace.zeroDimensionalSpace
    (TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch)
  have aux (x : S) : ∃ U : Set S, IsClopen U ∧ U.Countable ∧ x ∈ U := by
    obtain ⟨V, hc, ho, hx⟩ := TodorcevicStrongSSpace.exists_countable_open_nhds x
    obtain ⟨U, hu, hxu, hs⟩ :=
      isTopologicalBasis_isClopen.exists_subset_of_mem_open hx ho
    exact ⟨U, hu, hc.mono hs, hxu⟩
  choose U hu hc hx using aux
  let W := ⋃ x : t, U x
  have hw : IsClopen W :=
    ⟨isClosed_iUnion_of_finite (fun x => (hu x).1), isOpen_iUnion (fun x => (hu x).2)⟩
  refine ⟨⟨W.indicator (fun _ => 1), hw.continuous_indicator continuous_const⟩, ?_, ?_⟩
  · exact (countable_iUnion fun x : t => hc x).mono fun x h =>
      by_contra fun h' => h (indicator_of_notMem h' (fun _ => (1 : ℤ)))
  · exact fun x h => indicator_of_mem (show x ∈ W from mem_iUnion.mpr ⟨⟨x, h⟩, hx x⟩)
      (fun _ => (1 : ℤ))

private theorem missed {B : Set G} (hBA : B ⊆ A) (hb : B.Countable) :
    ∃ x : S, ∀ f ∈ B, f.val x = 0 := by
  have h := hb.biUnion fun f hf => (show {x | f.val x ≠ 0}.Countable from hBA hf)
  by_contra! hn
  apply TodorcevicStrongSSpace.not_countable
  refine countable_univ_iff.mp (h.mono fun x _ => ?_)
  obtain ⟨f, hf, hx⟩ := hn x
  exact mem_iUnion₂.mpr ⟨f, hf, hx⟩

private theorem not_tight (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ CountablyTightSpace G := by
  let g : G := ⟨fun _ => 1, continuous_const⟩
  have h : g ∈ closure A := by
    rw [mem_closure_iff]
    intro U ho hx
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨t, u, hu, hs⟩ := isOpen_pi_iff.mp hv _ hx
    obtain ⟨f, hf, ht⟩ := small_values ch t
    refine ⟨f, hs (fun x h' => ?_), hf⟩
    rw [ht x h']
    exact (hu x h').2
  intro ht
  obtain ⟨B, hBA, hb, hcl⟩ := ht.out A g h
  obtain ⟨x, hx⟩ := missed hBA hb
  have hc : IsClosed {f : G | f.val x = 0} :=
    isClosed_eq ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  exact one_ne_zero (show (1 : ℤ) = 0 from closure_minimal (fun f hf => hx f hf) hc hcl)

private theorem not_sep (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ SeparableSpace A := by
  intro h
  obtain ⟨D, hd, he⟩ := exists_countable_dense A
  obtain ⟨x, hx⟩ := missed (image_subset_iff.mpr (fun f _ => f.prop)) (hd.image Subtype.val)
  obtain ⟨f, hf, hfx⟩ := small_values ch {x}
  have hc : IsClosed {g : A | g.val.val x = 0} :=
    isClosed_eq (((continuous_apply x).comp continuous_subtypeVal).comp continuous_subtypeVal)
      continuous_const
  have hz : f.val x = 0 :=
    closure_minimal (fun g hg => hx _ (mem_image_of_mem _ hg)) hc (he ⟨f, hf⟩)
  exact one_ne_zero ((hfx x (Finset.mem_singleton_self _)).symm.trans hz)

private theorem nice (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : PerfectlyNormalSpace G :=
  letI := hl ch
  perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

private theorem group : AdmitsTopologicalGroupStructure G :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- TBE-OP-7892. The function group is Lindelöf and perfectly normal. -/
public theorem op7892 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier7892 :=
  letI := hl ch
  ⟨G, inferInstance, inferInstance, nice ch, not_tight ch⟩

/-- TBE-OP-9221. Every subspace of the group is Lindelöf. -/
public theorem op9221 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier9221 :=
  ⟨G, inferInstance, group, hl ch, not_tight ch⟩

/-- TBE-OP-9503. The function group is semiregular. -/
public theorem op9503 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier9503 :=
  ⟨G, inferInstance, hl ch, inferInstance, not_tight ch⟩

/-- TBE-OP-9538. The function group has a clopen basis. -/
public theorem op9538 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier9538 :=
  ⟨G, inferInstance, hl ch, zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal, not_tight ch⟩

/-- TBE-OP-10790. Translation makes the space homogeneous. -/
public theorem op10790 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier10790 := by
  refine ⟨G, inferInstance, ⟨fun x y => ⟨Homeomorph.addLeft (y - x), ?_⟩⟩, nice ch, not_tight ch⟩
  exact sub_add_cancel y x

/-- TBE-OP-10812. The group also has perfect normality. -/
public theorem op10812 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier10812 :=
  ⟨G, inferInstance, group, nice ch, not_tight ch⟩

open Filter TodorcevicStrongS

private theorem sep (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : SeparableSpace G := by
  classical
  let c : S → ℕ → ℕ := chosenScale
  have hinc := (chosenScale_spec (boundingNumber_eq_aleph_one_of_ch ch)).2.1
  let read (R : Finset (ℕ × ℤ)) (k : ℕ) :=
    if h : ∃ z, (k, z) ∈ R then h.choose else 0
  let d (p : ℕ × Finset (ℕ × ℤ)) : G :=
    ⟨fun x => read p.2 (c x p.1),
      (show Continuous (read p.2) from continuous_of_discreteTopology).comp
        ((continuous_apply p.1).comp (Space.continuous_code chosenScale chosenScale))⟩
  refine ⟨⟨range d, countable_range d, dense_iff_inter_open.mpr ?_⟩⟩
  rintro U hu ⟨f, hf⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv _ hf
  have hi : ∀ᶠ n in atTop, ∀ x ∈ F, ∀ y ∈ F, c x n = c y n → x = y := by
    refine (eventually_all_finset F).mpr fun x _ => (eventually_all_finset F).mpr fun y _ => ?_
    rcases lt_trichotomy (show OmegaOne from x) y with h|h|h
    · exact (hinc x y h).mono fun _ h' he => (ne_of_lt h' he).elim
    · exact Eventually.of_forall fun _ _ => h
    · exact (hinc y x h).mono fun _ h' he => (ne_of_gt h' he).elim
  obtain ⟨n, hn⟩ := hi.exists
  let R := F.image fun x => (c x n, f.val x)
  refine ⟨d (n, R), hs (fun x hx => ?_), mem_range_self _⟩
  have hz : ∃ z, (c x n, z) ∈ R := ⟨_, Finset.mem_image_of_mem _ hx⟩
  change read R (c x n) ∈ W x
  rw [show read R (c x n) = hz.choose from dite_eq_left hz]
  obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hz.choose_spec
  have hyx := hn y hy x hx (congrArg Prod.fst he)
  subst y
  rw [← show f.val x = hz.choose from congrArg Prod.snd he]
  exact (hw x hx).2

/-- TBE-OP-8958. Finite lookup tables on the Baire scale give a countable dense set. -/
public theorem op8958 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier8958 :=
  ⟨G, inferInstance, nice ch, sep ch, not_tight ch⟩

/-- TBE-OP-8438. Separability implies the countable chain condition. -/
public theorem op8438 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier8438 :=
  letI := sep ch
  ⟨G, inferInstance, fun _ ho hd => hd.countable_of_isOpen (fun s h => (ho s h).1)
    (fun s h => (ho s h).2), nice ch, not_tight ch⟩

private abbrev RPattern := Σ n : ℕ, Fin n → ↥(countableBasis ℝ)

private def test {X : Type} [TopologicalSpace X] (p : RPattern) (f : CpSpace X) :
    Set (Fin p.1 → X) := {s | ∀ i, f.val (s i) ∈ (p.2 i).val}

private theorem cp_spread {X : Type} [TopologicalSpace X]
    (hlX : ∀ n : ℕ, HereditarilyLindelofSpace (Fin n → X)) :
    topSpread (CpSpace X) ≤ ℵ₀ := by
  classical
  refine csSup_le' ?_
  rintro _ ⟨D, hd, rfl⟩
  apply Cardinal.le_aleph0_iff_set_countable.mpr
  have hP : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  have hopen (p : RPattern) (f : D) : IsOpen (test p f.val) := by
    rw [test, ofPred_forall]
    exact isOpen_iInter_of_finite fun i => (isOpen_of_mem_countableBasis (p.2 i).prop).preimage
      (f.val.prop.comp (continuous_apply _))
  choose T hc he using fun p => eq_open_union_countable (fun f : D => test p f.val) (hopen p)
  refine (countable_iUnion fun p => (hc p).image (fun f : D => f.val)).mono ?_
  intro f hf
  obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd f hf
  have hfu : f ∈ U := (show f ∈ U ∩ D from hu.symm ▸ (mem_singleton f)).1
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv _ hfu
  choose B hb hfb hbw using fun x : F =>
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (hw x x.prop).2 (hw x x.prop).1
  let e := (Fintype.equivFin F).symm
  let p : RPattern := ⟨Fintype.card F, fun i => ⟨B (e i), hb _⟩⟩
  let s : Fin p.1 → X := fun i => e i
  have hm : s ∈ ⋃ g ∈ T p, test p g.val := by
    rw [he p]
    exact mem_iUnion.mpr ⟨⟨f, hf⟩, fun i => hfb (e i)⟩
  obtain ⟨g, hg, hgt⟩ := mem_iUnion₂.mp hm
  have hgu : g.val ∈ Subtype.val ⁻¹' V := by
    apply hs
    intro x hx
    obtain ⟨i, hi⟩ := e.surjective ⟨x, hx⟩
    have h : g.val.val (e i) ∈ B (e i) := hgt i
    rw [hi] at h
    exact hbw ⟨x, hx⟩ h
  have heq : g.val ∈ ({f} : Set (CpSpace X)) := by rw [← hu]; exact ⟨hgu, g.prop⟩
  exact mem_iUnion.mpr ⟨p, g, hg, heq⟩

private theorem spread_A (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : topSpread (CpSpace A) ≤ ℵ₀ := by
  apply cp_spread
  intro n
  have := power_hl ch n
  have e : IsEmbedding (fun f : Fin n → A => fun i => (f i).val) :=
    IsEmbedding.piMap (fun _ => IsEmbedding.subtypeVal)
  exact ⟨fun t _ => e.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

/-- TBE-OP-1469. The pointwise function group has uncountable tightness. -/
public theorem op1469 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ MaNotChCpCountableSpreadImpliesCountablyTight :=
  fun h => not_tight ch (h G inferInstance (cp_spread (power_hl ch)))

/-- TBE-OP-1470. Its subspace of countably supported functions is nonseparable. -/
public theorem op1470 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ MaNotChCpCountableSpreadImpliesSeparable :=
  fun h => not_sep ch (h A inferInstance (spread_A ch))

/-- TBE-OP-1106. The evaluations on the countably supported functions witness the failure
of hereditary Lindelöfness even in a single factor. -/
public theorem op1106 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ MaNotChCpCountableSpreadImpliesOmegaPowerHlHs := by
  intro h
  have := (h A inferInstance (spread_A ch)).1
  let V (f : A) : Set (ℕ → CpSpace A) := {g | (g 0).val f ≠ 0}
  have hv (f : A) : IsOpen (V f) := by
    apply isOpen_ne_fun _ continuous_const
    exact (continuous_apply f).comp (continuous_subtypeVal.comp (continuous_apply 0))
  obtain ⟨t, ht, he⟩ := eq_open_union_countable V hv
  obtain ⟨x, hx⟩ := missed (image_subset_iff.mpr (fun f _ => f.prop)) (ht.image Subtype.val)
  let a : CpSpace A := ⟨fun f => (f.val.val x : ℝ), by
    exact (show Continuous (fun i : ℤ => (i : ℝ)) from continuous_of_discreteTopology).comp
      (((continuous_apply x).comp continuous_subtypeVal).comp continuous_subtypeVal)⟩
  obtain ⟨f, hf, hfx⟩ := small_values ch {x}
  have ha : (fun _ : ℕ => a) ∈ ⋃ g ∈ t, V g := by
    rw [he]
    refine mem_iUnion.mpr ⟨⟨f, hf⟩, ?_⟩
    change (f.val x : ℝ) ≠ 0
    rw [hfx x (Finset.mem_singleton_self _), Int.cast_one]
    exact one_ne_zero
  obtain ⟨g, hg, hga⟩ := mem_iUnion₂.mp ha
  apply hga
  change (g.val.val x : ℝ) = 0
  rw [hx _ (mem_image_of_mem _ hg), Int.cast_zero]

end TopologyByExample.OpenProblems.Resolved.StrongSFunctionGroups
