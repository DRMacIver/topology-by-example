/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import all TopologyByExample.OpenProblems.Resolved.SequentialPushout
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.TinyBundle023
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.KCSquare

/-!
# Open overlaps in compact-subspace obstructions

An infinite compact subspace of a space without injective convergent sequences
cannot be Noetherian. Take the subspace saturated and glue two copies of the
ambient space along an open set whose trace on the compactum is noncompact.
The two sheets are open. This preserves countable tightness and allows us to
reflect copies of βℕ by restricting an embedding to an infinite closed subset
in one sheet.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OpenOverlap

open FrontierMined CompactHausdorff SequentialPushout

variable {X : Type} [TopologicalSpace X] {A : Set X}

omit [TopologicalSpace X] in
private theorem meeting (A : Set X) (x y : X) :
    Double.first x = second A y ↔ x = y ∧ y ∈ A := by
  by_cases h : y ∈ A <;> simp [second, h]

private theorem opens (ha : IsOpen A) :
    IsOpenMap (Double.first (A := A)) ∧ IsOpenMap (second A) := by
  have h₁ : Function.Injective (Double.first (A := A)) := fun _ _ h ↦ congrArg (fold A) h
  have h₂ : Function.Injective (second A) := Function.LeftInverse.injective (fold_second A)
  constructor
  · intro S ho
    apply isOpen_coinduced.mpr
    rw [isOpen_sum_iff]
    change IsOpen (Double.first ⁻¹' (Double.first (A := A) '' S)) ∧
      IsOpen (second A ⁻¹' (Double.first '' S))
    have e : second A ⁻¹' (Double.first '' S) = S ∩ A := by
      ext y
      simp only [mem_preimage, mem_image, meeting, mem_inter_iff]
      constructor
      · rintro ⟨_, hx, rfl, hy⟩
        exact ⟨hx, hy⟩
      · exact fun h ↦ ⟨y, h.1, rfl, h.2⟩
    rw [e, preimage_image_eq _ h₁]
    exact ⟨ho, ho.inter ha⟩
  · intro S ho
    apply isOpen_coinduced.mpr
    rw [isOpen_sum_iff]
    change IsOpen (Double.first ⁻¹' (second A '' S)) ∧ IsOpen (second A ⁻¹' (second A '' S))
    have e : Double.first ⁻¹' (second A '' S) = S ∩ A := by
      ext y
      constructor
      · rintro ⟨x, hx, h⟩
        obtain ⟨rfl, hy⟩ := (meeting A y x).mp h.symm
        exact ⟨hx, hy⟩
      · exact fun h ↦ ⟨y, h.1, ((meeting A y y).mpr ⟨rfl, h.2⟩).symm⟩
    rw [e, preimage_image_eq _ h₂]
    exact ⟨ho.inter ha, ho⟩

private theorem chart (ha : IsOpen A) (y : Double A) :
    ∃ f : X → Double A, Continuous f ∧ IsOpenMap f ∧
      Function.LeftInverse (fold A) f ∧ f (fold A y) = y := by
  obtain ⟨x | x, rfl⟩ := onto A y
  · exact ⟨Double.first, (cont A).comp continuous_inl, (opens ha).1, fun _ ↦ rfl, rfl⟩
  · refine ⟨second A, (cont A).comp continuous_inr, (opens ha).2, fold_second A, ?_⟩
    change second A (fold A (second A x)) = second A x
    rw [fold_second]

private theorem noSeq (ha : IsOpen A) (h : ¬ HasNontrivialConvergentSequence X) :
    ¬ HasNontrivialConvergentSequence (Double A) := by
  rintro ⟨⟨u, y, hi, hu⟩⟩
  obtain ⟨f, -, ho, hf, hy⟩ := chart ha y
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (hu.eventually (ho.isOpen_range.mem_nhds ⟨_, hy⟩))
  refine h ⟨⟨fun n ↦ fold A (u (n + N)), fold A y, ?_,
    ((cont_fold A).tendsto y).comp (hu.comp (tendsto_add_atTop_nat N))⟩⟩
  have he (n : ℕ) : f (fold A (u (n + N))) = u (n + N) := by
    obtain ⟨x, hx⟩ := hN (n + N) (Nat.le_add_left _ _)
    rw [← hx, hf x]
  intro n m e
  exact Nat.add_right_cancel (hi ((he n).symm.trans ((congrArg f e).trans (he m))))

private theorem noBeta (ha : IsOpen A) (h : ¬ ContainsBetaNat X) :
    ¬ ContainsBetaNat (Double A) := by
  rintro ⟨e, he⟩
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  obtain ⟨x, hx⟩ := exists_nhds_ne_neBot (Ultrafilter ℕ)
  obtain ⟨f, hc, ho, hf, hy⟩ := chart ha (e x)
  obtain ⟨K, hK, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
    ((ho.isOpen_range.preimage he.continuous).mem_nhds (show e x ∈ range f from ⟨_, hy⟩))
  obtain ⟨g, hg⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed
    (infinite_of_mem_nhds x hK) hcl
  let j := e ∘ Subtype.val ∘ g
  have hj : IsEmbedding j := he.comp (IsEmbedding.subtypeVal.comp hg.isEmbedding)
  have eq : f ∘ (fold A ∘ j) = j := by
    funext z
    obtain ⟨u, hu⟩ := (show j z ∈ range f from hs (g z).prop)
    change f (fold A (j z)) = j z
    rw [← hu, hf u]
  exact h ⟨⟨_, IsEmbedding.of_comp ((cont_fold A).comp hj.continuous) hc
    (by rw [eq]; exact hj)⟩⟩

private theorem tight (ha : IsOpen A) [CountablyTightSpace X] :
    CountablyTightSpace (Double A) := by
  refine ⟨fun S y hy ↦ ?_⟩
  obtain ⟨f, hc, ho, -, hfy⟩ := chart ha y
  have h : fold A y ∈ closure (f ⁻¹' S) :=
    ho.preimage_closure_subset_closure_preimage (show f (fold A y) ∈ closure S by rwa [hfy])
  obtain ⟨C, hs, hC, hx⟩ := CountablyTightSpace.out _ _ h
  exact ⟨f '' C, image_subset_iff.mpr hs, hC.image _, hfy ▸
    mem_closure_image hc.continuousAt hx⟩

private theorem cut (h : ¬ AnticompactSpace X) (hn : ¬ HasNontrivialConvergentSequence X) :
    ∃ A : Set X, IsOpen A ∧ ¬ CoherentSpace (Double A) := by
  have hi : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
    by_contra! he
    exact h ⟨he⟩
  obtain ⟨L, hl, hi⟩ := hi
  let K := saturation L
  have hk : IsCompact K := IsCompact.saturation hl
  have hno : ¬ NoetherianSpace K := by
    intro hN
    have : SeqCompactSpace K := NoetherianValues.sequentiallyCompact
    refine (hi.mono (subset_saturation L)) (finite_coe_iff.mp
      (finite_of_seqCompact_not_hasNontrivialConvergentSequence ?_))
    rintro ⟨⟨u, x, hu, hx⟩⟩
    exact hn ⟨⟨Subtype.val ∘ u, x.val, Subtype.val_injective.comp hu,
      (continuous_subtypeVal.tendsto x).comp hx⟩⟩
  obtain ⟨U, hu⟩ := not_forall.mp (mt (noetherianSpace_iff_opens K).mpr hno)
  obtain ⟨A, ha, hU⟩ := isOpen_induced_iff.mp U.isOpen
  have hbad : ¬ IsCompact (K ∩ A) := by
    intro hh
    apply hu
    rw [← hU, IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe]
    exact hh
  refine ⟨A, ha, fun hco ↦ ?_⟩
  have hsat (f : X → Double A) (ho : IsOpenMap f) (hf : Function.LeftInverse (fold A) f) :
      IsSaturated (f '' K) := by
    apply subset_antisymm _ (subset_saturation _)
    intro y hy
    obtain ⟨x, rfl⟩ := hy (range f) ⟨ho.isOpen_range, image_subset_range _ _⟩
    refine mem_image_of_mem _ ?_
    intro W hW
    have hx : fold A (f x) ∈ W := hy (fold A ⁻¹' W) ⟨hW.1.preimage (cont_fold A), by
      rintro _ ⟨z, hz, rfl⟩
      change fold A (f z) ∈ W
      rw [hf z]
      exact hz W hW⟩
    rwa [hf x] at hx
  have h₁ : Continuous (Double.first (A := A)) := (cont A).comp continuous_inl
  have h₂ : Continuous (second A) := (cont A).comp continuous_inr
  have hc := hco.isCompact_inter _ _ (hk.image h₁) (hsat _ (opens ha).1 fun _ ↦ rfl)
    (hk.image h₂) (hsat _ (opens ha).2 (fold_second A))
  have he : fold A '' (Double.first '' K ∩ second A '' K) = K ∩ A := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨z, hz, rfl⟩, ⟨w, _, hw⟩⟩, rfl⟩
      obtain ⟨rfl, ha⟩ := (meeting A z w).mp hw.symm
      exact ⟨hz, ha⟩
    · exact fun hx ↦ ⟨.first x, ⟨⟨x, hx.1, rfl⟩, ⟨x, hx.1,
        ((meeting A x x).mpr ⟨rfl, hx.2⟩).symm⟩⟩, rfl⟩
  exact hbad (he ▸ hc.image (cont_fold A))

private theorem seqCut [SequentiallyDiscreteSpace X] (h : ¬ AnticompactSpace X) :
    ∃ A : Set X, IsOpen A ∧ ¬ CoherentSpace (Double A) :=
  cut h sequentiallyDiscrete_not_hasNontrivialConvergentSequence

private theorem anti [SequentiallyDiscreteSpace X] [AnticompactSpace X] :
    KCSquare X := by
  have : T1Space X := SequentiallyDiscreteSpace.t1Space
  exact kcSquare_of_t1Space_of_anticompactSpace

private theorem allCoherent [AnticompactSpace X] : CoherentSpace X :=
  ⟨fun K _ hk _ _ _ ↦ ((AnticompactSpace.finite_of_isCompact K hk).subset
    inter_subset_left).isCompact⟩

private theorem failure (h : ¬ CoherentSpace X) : ¬ KCSquare X := by
  intro hsq
  have : KCSpace X := kcSpace_of_kcSquare
  exact h coherentSpace_of_kcSpace

/-- TBE-OP-7308 and 7194, spaces of cardinality continuum. -/
public theorem op7308_iff_op7194 : Curated100Frontier7308 ↔ Curated100Frontier7194 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn anti⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨B, -, hb⟩ := seqCut hn
    exact ⟨Double B, inferInstance, size B hc, seq B, failure hb⟩

/-- TBE-OP-7445 and 7304, countably tight spaces. -/
public theorem op7445_iff_op7304 : Curated100Frontier7445 ↔ Curated100Frontier7304 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn allCoherent⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨B, ho, hb⟩ := seqCut hn
    exact ⟨Double B, inferInstance, tight ho, seq B, hb⟩

/-- TBE-OP-7309 lies between 7445 and 7304. -/
public theorem op7309_iff_op7304 : Curated100Frontier7309 ↔ Curated100Frontier7304 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn anti⟩
  · intro h
    obtain ⟨X, t, hc, hd, hn⟩ := op7445_iff_op7304.mpr h
    exact ⟨X, t, hc, hd, failure hn⟩

/-- TBE-OP-7447 lies between 7445 and 7309. -/
public theorem op7447_iff_op7304 : Curated100Frontier7447 ↔ Curated100Frontier7304 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact op7309_iff_op7304.mp ⟨X, t, hc, hd, fun _ ↦ hn kcSpace_of_kcSquare⟩
  · intro h
    obtain ⟨X, t, hc, hd, hn⟩ := op7445_iff_op7304.mpr h
    exact ⟨X, t, hc, hd, fun _ ↦ hn coherentSpace_of_kcSpace⟩

/-- TBE-OP-7444 and 7432, spaces of cardinality less than continuum. -/
public theorem op7444_iff_op7432 : Curated100Frontier7444 ↔ Curated100Frontier7432 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨B, -, hb⟩ := seqCut hn
    refine ⟨Double B, inferInstance, ?_, seq B, hb⟩
    apply lt_of_le_of_lt (Cardinal.mk_le_of_surjective (onto B))
    rw [Cardinal.mk_sum, Cardinal.lift_id]
    exact Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hc hc
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn allCoherent⟩

/-- TBE-OP-7589 lies between 7444 and 7432. -/
public theorem op7589_iff_op7432 : Curated100Frontier7589 ↔ Curated100Frontier7432 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact op7444_iff_op7432.mp ⟨X, t, hc, hd, fun _ ↦ hn anti⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, failure hn⟩

/-- TBE-OP-7449 lies between 7589 and 7432. -/
public theorem op7449_iff_op7432 : Curated100Frontier7449 ↔ Curated100Frontier7432 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    exact op7589_iff_op7432.mp ⟨X, t, hc, hd, fun _ ↦ hn kcSpace_of_kcSquare⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn coherentSpace_of_kcSpace⟩

/-- TBE-OP-8424 and 7970, hereditarily separable spaces. -/
public theorem op8424_iff_op7970 : Curated100Frontier8424 ↔ Curated100Frontier7970 := by
  constructor
  · rintro ⟨X, t, hc, hd, hn⟩
    obtain ⟨B, -, hb⟩ := seqCut hn
    exact ⟨Double B, inferInstance, hs B, seq B, hb⟩
  · rintro ⟨X, t, hc, hd, hn⟩
    exact ⟨X, t, hc, hd, fun _ ↦ hn allCoherent⟩

/-- TBE-OP-8208 and 8182, without assuming sequential discreteness. -/
public theorem op8208_iff_op8182 : Curated100Frontier8208 ↔ Curated100Frontier8182 := by
  constructor
  · rintro ⟨X, t, hc, hn, hd⟩
    obtain ⟨B, ho, hb⟩ := cut hn hd
    exact ⟨Double B, inferInstance, hs B, hb, noSeq ho hd⟩
  · rintro ⟨X, t, hc, hn, hd⟩
    exact ⟨X, t, hc, (fun _ ↦ hn allCoherent), hd⟩

/-- TBE-OP-7862 and 7112, spaces omitting βℕ. -/
public theorem op7862_iff_op7112 : Curated100Frontier7862 ↔ Curated100Frontier7112 := by
  constructor
  · rintro ⟨X, t, hd, hn, hc⟩
    exact ⟨X, t, hd, fun _ ↦ hn allCoherent, hc⟩
  · rintro ⟨X, t, hd, hn, hc⟩
    obtain ⟨B, ho, hb⟩ := seqCut hn
    exact ⟨Double B, inferInstance, seq B, hb, noBeta ho hc⟩

/-- TBE-OP-7242 lies between 7862 and 7112. -/
public theorem op7242_iff_op7112 : Curated100Frontier7242 ↔ Curated100Frontier7112 := by
  constructor
  · rintro ⟨X, t, hd, hc, hn⟩
    exact ⟨X, t, hd, fun _ ↦ hn anti, hc⟩
  · intro h
    obtain ⟨X, t, hd, hn, hc⟩ := op7862_iff_op7112.mpr h
    exact ⟨X, t, hd, hc, failure hn⟩

/-- TBE-OP-7258 lies between 7862 and 7242. -/
public theorem op7258_iff_op7112 : Curated100Frontier7258 ↔ Curated100Frontier7112 := by
  constructor
  · rintro ⟨X, t, hd, hc, hn⟩
    exact op7242_iff_op7112.mp ⟨X, t, hd, hc, fun _ ↦ hn kcSpace_of_kcSquare⟩
  · intro h
    obtain ⟨X, t, hd, hn, hc⟩ := op7862_iff_op7112.mpr h
    exact ⟨X, t, hd, hc, fun _ ↦ hn coherentSpace_of_kcSpace⟩

/-- TBE-OP-8153 and 7214, omitting βℕ and injective convergent sequences. -/
public theorem op8153_iff_op7214 : Curated100Frontier8153 ↔ Curated100Frontier7214 := by
  constructor
  · rintro ⟨X, t, hn, hc, hd⟩
    exact ⟨X, t, fun _ ↦ hn allCoherent, hc, hd⟩
  · rintro ⟨X, t, hn, hc, hd⟩
    obtain ⟨B, ho, hb⟩ := cut hn hd
    exact ⟨Double B, inferInstance, hb, noBeta ho hc, noSeq ho hd⟩

assert_standard_axioms op7308_iff_op7194
assert_standard_axioms op7445_iff_op7304
assert_standard_axioms op7309_iff_op7304
assert_standard_axioms op7447_iff_op7304
assert_standard_axioms op7444_iff_op7432
assert_standard_axioms op7589_iff_op7432
assert_standard_axioms op7449_iff_op7432
assert_standard_axioms op8424_iff_op7970
assert_standard_axioms op8208_iff_op8182
assert_standard_axioms op7862_iff_op7112
assert_standard_axioms op7242_iff_op7112
assert_standard_axioms op7258_iff_op7112
assert_standard_axioms op8153_iff_op7214

end TopologyByExample.OpenProblems.Solutions.OpenOverlap
