/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Resolved.EscapePowers
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.SparseTwin008
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Order.WellFoundedSet

/-!
# Reducing products of first-countable countably compact spaces to powers

Take the Gδ points of a well-ordered space with a last point. They form
a sequentially compact space, with as many points as needed. Use a distinct
point as a label for each factor, allowing only that coordinate to vary at
the label. In the resulting subspace of the product, every point is a Gδ
and every sequence has a convergent subsequence. Diagonal evaluation maps
a power of this one space onto the original product.

For sequentially compact factors the corresponding reduction uses a Σ-product, as in
`Solutions.EscapePowers` and `CountablyCompactPowerTransfer`. With uncountably many nontrivial
factors that space is not first countable, and the labels replace it here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FirstCountablePower

section Labels

variable {L : Type} [LinearOrder L] [WellFoundedLT L]
    [TopologicalSpace L] [OrderTopology L]

private theorem open_initial (x : L) : IsOpen (Iic x) := by
  by_cases h : (Ioi x).Nonempty
  · obtain ⟨y, hy, hmin⟩ := wellFounded_lt.has_min _ h
    have he : Iic x = Iio y := by
      ext z
      exact ⟨fun hz ↦ lt_of_le_of_lt hz hy,
        fun hz ↦ le_of_not_gt fun hx ↦ hmin z hx hz⟩
    exact he.symm ▸ isOpen_Iio
  have he : Iic x = Set.univ := eq_univ_of_forall fun z ↦
    le_of_not_gt fun hx ↦ h ⟨z, hx⟩
  exact he.symm ▸ isOpen_univ

private abbrev Label (L : Type) [TopologicalSpace L] := {x : L // IsGδ ({x} : Set L)}

private theorem compact_labels [OrderTop L] : SeqCompactSpace (Label L) := by
  apply isSeqCompact_univ_iff.mp
  intro u _
  obtain ⟨φ, hφ⟩ := wellQuasiOrdered_le.exists_monotone_subseq (fun n ↦ (u n).val)
  let v := fun n ↦ (u (φ n)).val
  obtain ⟨x, hx, hmin⟩ := wellFounded_lt.has_min (upperBounds (range v))
    ⟨⊤, fun _ _ ↦ le_top⟩
  have hl : IsLUB (range v) x := ⟨hx, fun y hy ↦ le_of_not_gt (hmin y hy)⟩
  have hg : IsGδ ({x} : Set L) := by
    by_cases he : x ∈ range v
    · obtain ⟨n, rfl⟩ := he
      exact (u (φ n)).property
    have e : {x} = Iic x ∩ ⋂ n, Ioi (v n) := by
      ext y
      constructor
      · rintro rfl
        exact ⟨le_rfl, mem_iInter.mpr fun n ↦ lt_of_le_of_ne (hx (mem_range_self n))
          fun h ↦ he ⟨n, h⟩⟩
      rintro ⟨hy, hy'⟩
      exact le_antisymm hy (hl.2 (by
        rintro _ ⟨n, rfl⟩
        exact (show v n < y from mem_iInter.mp hy' n).le))
    rw [e]
    exact (open_initial x).isGδ.inter (IsGδ.iInter_of_isOpen fun _ ↦ isOpen_Ioi)
  have hm : Monotone v := fun m n h ↦ hφ m n h
  exact ⟨⟨x, hg⟩, mem_univ _, φ, φ.strictMono,
    tendsto_subtype_rng.mpr (tendsto_atTop_isLUB hm hl)⟩

private theorem many_labels (ι : Type) : ∃ (Y : Type) (_ : TopologicalSpace Y),
    T3Space Y ∧ SeqCompactSpace Y ∧ FirstCountableTopology Y ∧ Nonempty (ι ↪ Y) := by
  let A := (#ι).ord.ToType
  let L := WithTop A
  let : TopologicalSpace L := Preorder.topology L
  have : OrderTopology L := ⟨rfl⟩
  have : SeqCompactSpace (Label L) := compact_labels
  have : FirstCountableTopology (Label L) := by
    apply firstCountable_of_countablyCompact_of_gdeltaPoints
    intro x
    have e : {x} = (Subtype.val : Label L → L) ⁻¹' {x.val} := by
      ext y
      exact ⟨fun h ↦ congrArg Subtype.val h, fun h ↦ Subtype.ext h⟩
    rw [e]
    exact x.property.preimage continuous_subtypeVal
  have succ (x : A) : ∃ y : Label L, (x : L) < y.val ∧ ∀ z : L, (x : L) < z → y.val ≤ z := by
    obtain ⟨y, hy, hmin⟩ := wellFounded_lt.has_min (Ioi (x : L))
      ⟨⊤, WithTop.coe_lt_top x⟩
    have he : {y} = Ioi (x : L) ∩ Iic y := by
      ext z
      exact ⟨by rintro rfl; exact ⟨hy, self_mem_Iic⟩,
        fun hz ↦ le_antisymm hz.2 (le_of_not_gt (hmin z hz.1))⟩
    exact ⟨⟨y, he.symm ▸ (isOpen_Ioi.inter (open_initial y)).isGδ⟩, hy,
      fun z hz ↦ le_of_not_gt (hmin z hz)⟩
  choose f hf hl using succ
  have hm : StrictMono f := by
    intro x y h
    change (f x).val < (f y).val
    exact lt_of_le_of_lt (hl x y (WithTop.coe_lt_coe.mpr h)) (hf y)
  obtain ⟨e⟩ : Nonempty (ι ≃ A) := Cardinal.eq.mp (by simp [A])
  exact ⟨Label L, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨e.toEmbedding.trans ⟨_, hm.injective⟩⟩⟩

end Labels

section Assembly

variable {ι Y : Type} {X : ι → Type}
    (e : ι ↪ Y) (b : ∀ i, X i)

private abbrev Bundle := {p : Y × (∀ i, X i) // ∀ j, p.1 ≠ e j → p.2 j = b j}

private theorem active [Nonempty ι] (y : Y) : ∃ i, ∀ j, j ≠ i → y ≠ e j := by
  by_cases h : y ∈ range e
  · obtain ⟨i, rfl⟩ := h
    exact ⟨i, fun j hj he ↦ hj (e.injective he.symm)⟩
  exact ⟨Classical.arbitrary _, fun j _ he ↦ h ⟨j, he.symm⟩⟩

variable [TopologicalSpace Y] [∀ i, TopologicalSpace (X i)]

private theorem compact_bundle [Nonempty ι] [T1Space Y] [∀ i, T2Space (X i)]
    [SeqCompactSpace Y] [∀ i, SeqCompactSpace (X i)] :
    SeqCompactSpace (Bundle e b) := by
  classical
  apply isSeqCompact_univ_iff.mp
  intro u _
  obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ (u n).val.1)
  obtain ⟨i, hi⟩ := active e y
  obtain ⟨x, ψ, hψ, hx⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ (u (φ n)).val.2 i)
  let f := update b i x
  have hy : Tendsto (fun n ↦ (u (φ (ψ n))).val.1) atTop (𝓝 y) :=
    ht.comp hψ.tendsto_atTop
  have hb (j) (hj : y ≠ e j) :
      Tendsto (fun n ↦ (u (φ (ψ n))).val.2 j) atTop (𝓝 (b j)) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [hy.eventually (isClosed_singleton.isOpen_compl.mem_nhds hj)] with n hn
    exact ((u (φ (ψ n))).property j hn).symm
  have hmem : ∀ j, y ≠ e j → f j = b j := by
    intro j hj
    by_cases hji : j = i
    · subst j
      rw [show f i = x from update_self ..]
      exact tendsto_nhds_unique hx (hb i hj)
    exact update_of_ne hji _ _
  refine ⟨⟨(y, f), hmem⟩, mem_univ _, φ ∘ ψ, hφ.comp hψ, tendsto_subtype_rng.mpr
    (hy.prodMk_nhds (tendsto_pi_nhds.mpr ?_))⟩
  intro j
  change Tendsto (fun n ↦ (u (φ (ψ n))).val.2 j) atTop (𝓝 (f j))
  by_cases hji : j = i
  · subst j
    rw [show f i = x from update_self ..]
    exact hx
  rw [hmem j (hi j hji)]
  exact hb j (hi j hji)

private theorem gdelta [Nonempty ι] [T1Space Y] [∀ i, T1Space (X i)]
    [FirstCountableTopology Y] [∀ i, FirstCountableTopology (X i)]
    (p : Bundle e b) : IsGδ ({p} : Set (Bundle e b)) := by
  obtain ⟨i, hi⟩ := active e p.val.1
  let r : Bundle e b → Y := fun q ↦ q.val.1
  let s : Bundle e b → X i := fun q ↦ q.val.2 i
  have hr : Continuous r := continuous_fst.comp continuous_subtypeVal
  have hs : Continuous s :=
    (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)
  have he : {p} = r ⁻¹' {r p} ∩ s ⁻¹' {s p} := by
    ext q
    constructor
    · rintro rfl
      exact ⟨rfl, rfl⟩
    rintro ⟨(hy : q.val.1 = p.val.1), (hx : q.val.2 i = p.val.2 i)⟩
    refine Subtype.ext (Prod.ext hy (funext fun j ↦ ?_))
    by_cases h : j = i
    · subst j
      exact hx
    exact (q.property j (fun he ↦ hi j h (hy.symm.trans he))).trans (p.property j (hi j h)).symm
  rw [he]
  exact ((IsGδ.singleton _).preimage hr).inter ((IsGδ.singleton _).preimage hs)

private theorem project [CountablyCompactSpace (ι → Bundle e b)] :
    CountablyCompactSpace (∀ i, X i) := by
  classical
  let π : (ι → Bundle e b) → ∀ i, X i := fun u i ↦ (u i).val.2 i
  have hc : Continuous π := continuous_pi fun i ↦ (continuous_apply i).comp
    (continuous_snd.comp (continuous_subtypeVal.comp (continuous_apply i)))
  have hs : Surjective π := by
    intro x
    refine ⟨fun i ↦ ⟨(e i, update b i (x i)), ?_⟩, funext fun i ↦ update_self ..⟩
    intro j hj
    exact update_of_ne (fun h ↦ hj (congrArg e h.symm)) _ _
  refine ⟨?_⟩
  simpa only [image_univ, hs.range_eq] using
    CountablyCompactSpace.isCountablyCompact_univ.image hc

end Assembly

/-- TBE-OP-0954 is precisely the negation of TBE-OP-0735. -/
theorem equivalence :
    EncyclopediaAndHandbook.ZfcSingleFirstCountableCountCompactNonCountCompactPower ↔
      ¬ Opit1SetTheoretic.NyikosFirstCountableCountablyCompactProductive := by
  constructor
  · rintro ⟨X, _, I, _, _, hf, hc, hn⟩ h
    exact hn (h I (fun _ ↦ X) fun _ ↦ ⟨inferInstance, hf, hc⟩)
  intro hn
  by_contra h
  apply hn
  intro ι X t hx
  have ht : ∀ i, T2Space (X i) := fun i ↦ (hx i).1
  have hf : ∀ i, FirstCountableTopology (X i) := fun i ↦ (hx i).2.1
  have hc : ∀ i, CountablyCompactSpace (X i) := fun i ↦ (hx i).2.2
  have hr : ∀ i, RegularSpace (X i) := fun i ↦
    regularSpace_of_firstCountableTopology_of_countablyCompactSpace
  cases isEmpty_or_nonempty ι with
  | inl => infer_instance
  | inr =>
    cases isEmpty_or_nonempty (∀ i, X i) with
    | inl => infer_instance
    | inr hb =>
      obtain ⟨b⟩ := hb
      obtain ⟨Y, _, _, _, _, ⟨e⟩⟩ := many_labels ι
      have := compact_bundle e b
      have hfc : FirstCountableTopology (Bundle e b) :=
        firstCountable_of_countablyCompact_of_gdeltaPoints (gdelta e b)
      have : CountablyCompactSpace (ι → Bundle e b) := by
        by_contra hbad
        exact h ⟨Bundle e b, inferInstance, ι, inferInstance, inferInstance, hfc,
          inferInstance, hbad⟩
      exact project e b

/-- Under CH there is a single first countable countably compact space with a bad power.
J. E. Vaughan credits K. Kunen with such a space from the first two steps of GCH. -/
theorem example_of_ch (h : continuum.{0} = ℵ₁) :
    EncyclopediaAndHandbook.ZfcSingleFirstCountableCountCompactNonCountCompactPower :=
  equivalence.mpr (Solutions.EscapePowers.op0735 h)

end TopologyByExample.OpenProblems.Resolved.FirstCountablePower
