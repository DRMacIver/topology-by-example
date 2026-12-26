/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Instances.CantorSet
import TopologyByExample.OpenProblems.Resolved.LadderSystem
import TopologyByExample.OpenProblems.Resolved.LongTrees
import TopologyByExample.Spaces.CantorSetPerfect

/-!
# Sets of reals with prescribed embeddability

Let `ν ξ ≤ ξ` for all countable ordinals `ξ`. Under the continuum hypothesis there are sets of reals
`X A`, for every set `A` of countable ordinals, such that `X A` embeds into `X B` if and only if
`ν` is bounded on `A \ B`.

The sets are first found in the space of sequences of points of the Cantor space. Two sequences
`e ξ` and `z ξ` of points are chosen by recursion, generic for more and more partial continuous
functions, and `X A` consists of the sequences whose first term is some `z ξ` and whose other terms
are eventually zero and otherwise among the points `e c`, such that `ξ ∈ A` or some `e c` with
`ν ξ ≤ c` occurs.
This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Topology Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.EmbeddableSets

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The Cantor space. -/
local notation "𝒩" => (ℕ → Bool)

/-- The space of sequences in the Cantor space. -/
local notation "𝒲" => (ℕ → ℕ → Bool)

/-- The function with values in the Cantor space which a sequence of open sets describes. -/
private noncomputable def F (O : ℕ → TopologicalSpace.Opens 𝒲) (w : 𝒲) : 𝒩 :=
  open Classical in fun n ↦ decide (w ∈ O n)

private theorem F_eq_true {O : ℕ → TopologicalSpace.Opens 𝒲} {w : 𝒲} {n : ℕ} :
    F O w n = true ↔ w ∈ O n := by
  simp [F]

private theorem exists_code {S : Set 𝒲} {g : S → 𝒩} (hg : Continuous g) :
    ∃ O, ∀ w : S, F O w.val = g w := by
  have h (n : ℕ) : ∃ U : TopologicalSpace.Opens 𝒲, ∀ w : S, w.val ∈ U ↔ g w n = true := by
    have h1 : IsOpen {w | g w n = true} :=
      (isOpen_discrete {true}).preimage ((continuous_apply n).comp hg)
    obtain ⟨U, hU, h2⟩ := isOpen_induced_iff.1 h1
    exact ⟨⟨U, hU⟩, fun w ↦ Set.ext_iff.1 h2 w⟩
  choose O hO using h
  refine ⟨O, fun w ↦ funext fun n ↦ ?_⟩
  rw [Bool.eq_iff_iff, ← hO, F_eq_true]

/-- A point of the Cantor space as a sequence whose other terms are zero. -/
private def c (z : 𝒩) : 𝒲 := fun n ↦ n.casesOn z fun _ _ ↦ false

private theorem continuous_c : Continuous c := by
  refine continuous_pi fun n ↦ ?_
  cases n with
  | zero => exact continuous_id
  | succ n => exact continuous_const

private theorem baireMeasurable_fibre (O : ℕ → TopologicalSpace.Opens 𝒲) (v : 𝒩) :
    BaireMeasurableSet {z | F O (c z) = v} := by
  have h : {z | F O (c z) = v} = ⋂ n, {z | F O (c z) n = v n} := by
    ext z
    rw [mem_iInter]
    exact funext_iff
  rw [h]
  refine BaireMeasurableSet.iInter fun n ↦ ?_
  have h1 : IsOpen {z | F O (c z) n = true} := by
    have h2 : {z | F O (c z) n = true} = c ⁻¹' (O n : Set 𝒲) := by
      ext z
      exact F_eq_true
    rw [h2]
    exact (O n).isOpen.preimage continuous_c
  cases v n with
  | true => exact h1.baireMeasurableSet
  | false =>
    refine (congrArg BaireMeasurableSet (Set.ext fun z ↦ ?_)).mp h1.baireMeasurableSet.compl
    exact iff_of_eq (Bool.not_eq_true _)

/-- Only countably many fibres of a function described by open sets are not meagre. -/
private theorem countable_heavy (O : ℕ → TopologicalSpace.Opens 𝒲) :
    {v | ¬ IsMeagre {z | F O (c z) = v}}.Countable := by
  choose U hU hUe using fun v ↦ (baireMeasurable_fibre O v).residualEq_isOpen
  refine PairwiseDisjoint.countable_of_isOpen (s := U) (fun v _ v' _ hne ↦ ?_) (fun v _ ↦ hU v)
    fun v hv ↦ ?_
  · rw [Function.onFun, disjoint_iff_inter_eq_empty]
    by_contra h
    have h1 := dense_of_mem_residual ((hUe v).and (hUe v'))
    obtain ⟨z, hz, h2, h3⟩ := h1.inter_open_nonempty _ ((hU v).inter (hU v'))
      (ne_empty_iff_nonempty.1 h)
    have h4 : F O (c z) = v := h2.2 hz.1
    have h5 : F O (c z) = v' := h3.2 hz.2
    exact hne (h4.symm.trans h5)
  · by_contra h
    refine hv ?_
    filter_upwards [hUe v] with z hz h1
    exact h ⟨z, hz.1 h1⟩

private theorem countable_tails {T : Set 𝒩} (hT : T.Countable) :
    {w : 𝒲 | (∀ i, w i ∈ T) ∧ ∃ n, ∀ i ≥ n, w (i + 1) = fun _ ↦ false}.Countable := by
  have := hT.to_subtype
  refine (countable_iUnion fun n : ℕ ↦ countable_range fun (t : Fin (n + 1) → T) (i : ℕ) ↦
    if h : i < n + 1 then (t ⟨i, h⟩).val else fun _ ↦ false).mono ?_
  rintro w ⟨hw, n, hn⟩
  refine mem_iUnion.2 ⟨n, fun i ↦ ⟨w i, hw i⟩, funext fun i ↦ ?_⟩
  dsimp only
  split_ifs with h
  · rfl
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ i by omega)
    exact (hn j (by omega)).symm

/-- A point outside a countable set and countably many meagre sets. -/
private theorem exists_generic {S : Set 𝒩} (hS : S.Countable) {J : Set (Set 𝒩)}
    (hJ : J.Countable) (hJm : ∀ s ∈ J, IsMeagre s) : ∃ z, z ∉ S ∧ ∀ s ∈ J, z ∉ s := by
  have h1 : (⋂ v ∈ S, {v}ᶜ) ∩ ⋂ s ∈ J, sᶜ ∈ residual 𝒩 := by
    refine inter_mem ((countable_bInter_mem hS).2 fun v _ ↦ ?_)
      ((countable_bInter_mem hJ).2 fun s hs ↦ hJm s hs)
    exact residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton v)
  obtain ⟨z, h2, h3⟩ := (dense_of_mem_residual h1).nonempty
  exact ⟨z, fun h ↦ mem_iInter₂.1 h2 z h rfl, fun s hs ↦ mem_iInter₂.1 h3 s hs⟩

/-- The requirements for the choice of a pair of points. -/
private structure Good (O : Ω₁ → ℕ → TopologicalSpace.Opens 𝒲) (f : Ω₁ → 𝒩 × 𝒩) (ξ : Ω₁)
    (p : 𝒩 × 𝒩) : Prop where
  z_ne : ∀ ζ < ξ, p.2 ≠ (f ζ).2
  z_ne_F : ∀ d ≤ ξ, ∀ ζ < ξ, p.2 ≠ F (O d) (c (f ζ).2)
  z_ne_tail : ∀ d ≤ ξ, ∀ w : 𝒲, (∃ ζ < ξ, w 0 = (f ζ).2) →
    (∀ i, (w (i + 1) = fun _ ↦ false) ∨ ∃ b < ξ, w (i + 1) = (f b).1) →
    (∃ n, ∀ i ≥ n, w (i + 1) = fun _ ↦ false) → p.2 ≠ F (O d) w
  z_light : ∀ d ≤ ξ, ∀ ζ < ξ, IsMeagre {z | F (O d) (c z) = (f ζ).1} →
    F (O d) (c p.2) ≠ (f ζ).1
  e_zero : p.1 ≠ fun _ ↦ false
  e_ne : ∀ ζ < ξ, p.1 ≠ (f ζ).1
  e_light : ∀ d ≤ ξ, IsMeagre {z | F (O d) (c z) = p.1}
  e_ne_F : ∀ d ≤ ξ, ∀ ζ < ξ, p.1 ≠ F (O d) (c (f ζ).2)
  e_ne_F' : ∀ d ≤ ξ, p.1 ≠ F (O d) (c p.2)

private theorem exists_good (O : Ω₁ → ℕ → TopologicalSpace.Opens 𝒲) (f : Ω₁ → 𝒩 × 𝒩) (ξ : Ω₁) :
    ∃ p, Good O f ξ p := by
  have h1 := LongTrees.countable_Iic ξ
  have h2 : (Iio ξ).Countable := h1.mono Iio_subset_Iic_self
  let T : Set 𝒩 := insert (fun _ ↦ false)
    (((fun ζ ↦ (f ζ).2) '' Iio ξ) ∪ (fun ζ ↦ (f ζ).1) '' Iio ξ)
  have hT : T.Countable := ((h2.image _).union (h2.image _)).insert _
  let S : Set 𝒩 := ((fun ζ ↦ (f ζ).2) '' Iio ξ) ∪
    (image2 (fun d ζ ↦ F (O d) (c (f ζ).2)) (Iic ξ) (Iio ξ) ∪
    image2 (fun d w ↦ F (O d) w) (Iic ξ)
      {w : 𝒲 | (∀ i, w i ∈ T) ∧ ∃ n, ∀ i ≥ n, w (i + 1) = fun _ ↦ false})
  have hS : S.Countable := (h2.image _).union ((h1.image2 h2 _).union
    (h1.image2 (countable_tails hT) _))
  let J : Set (Set 𝒩) := {s ∈ image2 (fun d ζ ↦ {z | F (O d) (c z) = (f ζ).1}) (Iic ξ) (Iio ξ) |
    IsMeagre s}
  have hJ : J.Countable := (h1.image2 h2 _).mono (sep_subset _ _)
  obtain ⟨z, hz, hzJ⟩ := exists_generic hS hJ fun s hs ↦ hs.2
  let S' : Set 𝒩 := insert (fun _ ↦ false) (((fun ζ ↦ (f ζ).1) '' Iio ξ) ∪
    ((⋃ d ∈ Iic ξ, {v | ¬ IsMeagre {z | F (O d) (c z) = v}}) ∪
    (image2 (fun d ζ ↦ F (O d) (c (f ζ).2)) (Iic ξ) (Iio ξ) ∪
    (fun d ↦ F (O d) (c z)) '' Iic ξ)))
  have hS' : S'.Countable := ((h2.image _).union ((h1.biUnion fun d _ ↦ countable_heavy (O d)).union
    ((h1.image2 h2 _).union (h1.image _)))).insert _
  obtain ⟨e, he, -⟩ := exists_generic hS' countable_empty fun s hs ↦ hs.elim
  refine ⟨(e, z), ⟨fun ζ hζ h ↦ hz (Or.inl ⟨ζ, hζ, h.symm⟩),
    fun d hd ζ hζ h ↦ hz (Or.inr (Or.inl ⟨d, hd, ζ, hζ, h.symm⟩)),
    fun d hd w h3 h4 h5 h ↦ hz (Or.inr (Or.inr ⟨d, hd, w, ⟨fun i ↦ ?_, h5⟩, h.symm⟩)),
    fun d hd ζ hζ h3 h ↦ hzJ _ ⟨⟨d, hd, ζ, hζ, rfl⟩, h3⟩ h,
    fun h ↦ he (Or.inl h), fun ζ hζ h ↦ he (Or.inr (Or.inl ⟨ζ, hζ, h.symm⟩)),
    fun d hd ↦ not_not.1 fun h ↦ he (Or.inr (Or.inr (Or.inl (mem_biUnion hd h)))),
    fun d hd ζ hζ h ↦ he (Or.inr (Or.inr (Or.inr (Or.inl ⟨d, hd, ζ, hζ, h.symm⟩)))),
    fun d hd h ↦ he (Or.inr (Or.inr (Or.inr (Or.inr ⟨d, hd, h.symm⟩))))⟩⟩
  cases i with
  | zero =>
    obtain ⟨ζ, hζ, h6⟩ := h3
    exact Or.inr (Or.inl ⟨ζ, hζ, h6.symm⟩)
  | succ i =>
    rcases h4 i with h6 | ⟨b, hb, h6⟩
    · exact Or.inl h6
    · exact Or.inr (Or.inr ⟨b, hb, h6.symm⟩)

private theorem exists_points (O : Ω₁ → ℕ → TopologicalSpace.Opens 𝒲) :
    ∃ f : Ω₁ → 𝒩 × 𝒩, ∀ ξ, Good O f ξ (f ξ) := by
  refine LadderSystem.exists_rec (Good O) (fun f f' ξ p h hp ↦ ?_) fun f ξ _ ↦ exists_good O f ξ
  refine ⟨fun ζ hζ ↦ h ζ hζ ▸ hp.z_ne ζ hζ, fun d hd ζ hζ ↦ h ζ hζ ▸ hp.z_ne_F d hd ζ hζ,
    fun d hd w h3 h4 h5 ↦ hp.z_ne_tail d hd w ?_ (fun i ↦ (h4 i).imp_right ?_) h5,
    fun d hd ζ hζ ↦ h ζ hζ ▸ hp.z_light d hd ζ hζ, hp.e_zero, fun ζ hζ ↦ h ζ hζ ▸ hp.e_ne ζ hζ,
    hp.e_light, fun d hd ζ hζ ↦ h ζ hζ ▸ hp.e_ne_F d hd ζ hζ, hp.e_ne_F'⟩
  · obtain ⟨ζ, hζ, h6⟩ := h3
    exact ⟨ζ, hζ, h6.trans (by rw [h ζ hζ])⟩
  · rintro ⟨b, hb, h6⟩
    exact ⟨b, hb, h6.trans (by rw [h b hb])⟩

/-- The set of sequences which belongs to a set of countable ordinals. -/
private def Y (f : Ω₁ → 𝒩 × 𝒩) (ν : Ω₁ → Ω₁) (A : Set Ω₁) : Set 𝒲 :=
  {w | ∃ ξ, w 0 = (f ξ).2 ∧ (∀ i, (w (i + 1) = fun _ ↦ false) ∨ ∃ b, w (i + 1) = (f b).1) ∧
    (∃ n, ∀ i ≥ n, w (i + 1) = fun _ ↦ false) ∧
    (ξ ∈ A ∨ ∃ i b, w (i + 1) = (f b).1 ∧ ν ξ ≤ b)}

private theorem c_mem_Y {f : Ω₁ → 𝒩 × 𝒩} {ν : Ω₁ → Ω₁} {A : Set Ω₁} {ξ : Ω₁} (hξ : ξ ∈ A) :
    c (f ξ).2 ∈ Y f ν A :=
  ⟨ξ, rfl, fun _ ↦ Or.inl rfl, ⟨0, fun _ _ ↦ rfl⟩, Or.inl hξ⟩

/-- The sequence with a new second term. -/
private def shift (v : 𝒩) (w : 𝒲) : 𝒲 :=
  fun n ↦ n.casesOn (w 0) fun n ↦ n.casesOn v fun n ↦ w (n + 1)

private theorem isEmbedding_shift (v : 𝒩) : IsEmbedding (shift v) := by
  let g (w : 𝒲) : 𝒲 := fun n ↦ n.casesOn (w 0) fun n ↦ w (n + 2)
  have hg : Continuous g := continuous_pi fun n ↦ by
    cases n with
    | zero => exact continuous_apply 0
    | succ n => exact continuous_apply (n + 2)
  refine Function.LeftInverse.isEmbedding (f := g) (fun w ↦ funext fun n ↦ ?_) hg
    (continuous_pi fun n ↦ ?_)
  · cases n <;> rfl
  · rcases n with - | - | n
    · exact continuous_apply 0
    · exact continuous_const
    · exact continuous_apply (n + 1)

private theorem exists_embedding {f : Ω₁ → 𝒩 × 𝒩} {ν : Ω₁ → Ω₁} {A B : Set Ω₁} {δ : Ω₁}
    (h : ∀ ξ ∈ A, ξ ∉ B → ν ξ ≤ δ) : ∃ g : Y f ν A → Y f ν B, IsEmbedding g := by
  have h1 (w : Y f ν A) : shift (f δ).1 w.val ∈ Y f ν B := by
    obtain ⟨ξ, h0, h1, ⟨n, hn⟩, h2⟩ := w.property
    refine ⟨ξ, h0, fun i ↦ ?_, ⟨n + 1, fun i hi ↦ ?_⟩, ?_⟩
    · cases i with
      | zero => exact Or.inr ⟨δ, rfl⟩
      | succ i => exact h1 i
    · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ i by omega)
      exact hn j (by omega)
    · rcases h2 with h2 | ⟨i, b, h2, h3⟩
      · by_cases hB : ξ ∈ B
        · exact Or.inl hB
        · exact Or.inr ⟨0, δ, rfl, h ξ h2 hB⟩
      · exact Or.inr ⟨i + 1, b, h2, h3⟩
  exact ⟨fun w ↦ ⟨_, h1 w⟩, ((isEmbedding_shift _).comp IsEmbedding.subtypeVal).codRestrict _ h1⟩

private theorem bounded_of_embedding {O : Ω₁ → ℕ → TopologicalSpace.Opens 𝒲}
    (hO : Function.Surjective O) {f : Ω₁ → 𝒩 × 𝒩} (hf : ∀ ξ, Good O f ξ (f ξ)) {ν : Ω₁ → Ω₁}
    (hν : ∀ ξ, ν ξ ≤ ξ) {A B : Set Ω₁} {g : Y f ν A → Y f ν B} (hg : IsEmbedding g) :
    ∃ δ, ∀ ξ ∈ A, ξ ∉ B → ν ξ ≤ δ := by
  have h1 (l : ℕ) : ∃ d, ∀ w : Y f ν A, F (O d) w.val = (g w).val l := by
    obtain ⟨o, ho⟩ := exists_code (g := fun w ↦ (g w).val l)
      ((continuous_apply l).comp (continuous_subtypeVal.comp hg.continuous))
    obtain ⟨d, rfl⟩ := hO o
    exact ⟨d, ho⟩
  choose d hd using h1
  obtain ⟨d', hd'⟩ : ∃ d', ∀ w : Y f ν A, F (O d') (g w).val = w.val 0 := by
    let G : Y f ν A → 𝒲 := fun w ↦ (g w).val
    have hG : IsEmbedding G := IsEmbedding.subtypeVal.comp hg
    obtain ⟨o, ho⟩ := exists_code (S := range G) (g := fun w ↦ (hG.toHomeomorph.symm w).val 0)
      ((continuous_apply 0).comp (continuous_subtypeVal.comp hG.toHomeomorph.symm.continuous))
    obtain ⟨d, rfl⟩ := hO o
    refine ⟨d, fun w ↦ ?_⟩
    have h2 := ho ⟨G w, mem_range_self w⟩
    have h3 : hG.toHomeomorph.symm ⟨G w, mem_range_self w⟩ = w :=
      hG.toHomeomorph.symm_apply_apply w
    rw [h3] at h2
    exact h2
  obtain ⟨δ, hδ⟩ := OrdinalCombinatorics.exists_bound_of_countable
    ((countable_range d).insert d')
  refine ⟨δ, fun ξ hA hB ↦ not_lt.1 fun h ↦ hB ?_⟩
  have hξ : δ < ξ := h.trans_le (hν ξ)
  have hdξ (l) : d l < δ := hδ (Or.inr (mem_range_self l))
  let w : Y f ν A := ⟨_, c_mem_Y hA⟩
  obtain ⟨ζ, h2, h3, h4, h5⟩ := (g w).property
  -- the terms of the image have small indices
  have h6 (l : ℕ) (b : Ω₁) (hb : (g w).val (l + 1) = (f b).1) : b < δ := by
    by_contra h7
    have h8 : d (l + 1) ≤ b := (hdξ _).le.trans (not_lt.1 h7)
    have h9 : F (O (d (l + 1))) (c (f ξ).2) = (f b).1 := (hd (l + 1) w).trans hb
    rcases lt_trichotomy b ξ with h10 | rfl | h10
    · exact (hf ξ).z_light _ ((hdξ _).le.trans hξ.le) b h10 ((hf b).e_light _ h8) h9
    · exact (hf b).e_ne_F' _ h8 h9.symm
    · exact (hf b).e_ne_F _ h8 ξ h10 h9.symm
  have h7 : F (O (d 0)) (c (f ξ).2) = (f ζ).2 := (hd 0 w).trans h2
  have h8 : F (O d') (g w).val = (f ξ).2 := hd' w
  have h9 : ζ = ξ := by
    rcases lt_trichotomy ζ ξ with h10 | h10 | h10
    · refine ((hf ξ).z_ne_tail d' ((hδ (Or.inl rfl)).le.trans hξ.le) _ ⟨ζ, h10, h2⟩ (fun i ↦ ?_) h4
        h8.symm).elim
      exact (h3 i).imp_right fun ⟨b, hb⟩ ↦ ⟨b, (h6 i b hb).trans hξ, hb⟩
    · exact h10
    · exact ((hf ζ).z_ne_F _ ((hdξ _).le.trans (hξ.trans h10).le) ξ h10 h7.symm).elim
  subst h9
  rcases h5 with h5 | ⟨i, b, hb, h5⟩
  · exact h5
  · exact ((h6 i b hb).not_ge (h.le.trans h5)).elim

private theorem mk_codes : #(ℕ → TopologicalSpace.Opens 𝒲) ≤ 𝔠 := by
  have h : #(TopologicalSpace.Opens 𝒲) ≤ 𝔠 := by
    let B := TopologicalSpace.countableBasis 𝒲
    have h : #(TopologicalSpace.Opens 𝒲) ≤ #(Set B) := by
      refine mk_le_of_injective (f := fun U ↦ {b | b.val ⊆ U}) fun U V h ↦ ?_
      have key (U V : TopologicalSpace.Opens 𝒲)
          (h : {b : B | b.val ⊆ U} ⊆ {b | b.val ⊆ V}) : U ≤ V := by
        intro x hx
        obtain ⟨b, hb, hxb, hbU⟩ :=
          (TopologicalSpace.isBasis_countableBasis 𝒲).exists_subset_of_mem_open hx U.isOpen
        exact h (show (⟨b, hb⟩ : B).val ⊆ U from hbU) hxb
      exact (key U V h.subset).antisymm (key V U h.superset)
    refine h.trans ?_
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero
      (le_aleph0_iff_set_countable.mpr (TopologicalSpace.countable_countableBasis 𝒲))
  rw [← power_def, mk_nat, ← continuum_power_aleph0]
  exact power_le_power_right h

/-- Under the continuum hypothesis there are sets of reals `X A` such that `X A` embeds into `X B`
if and only if `ν` is bounded on `A \ B`. -/
theorem exists_sets (hCH : continuum.{0} = aleph 1) {ν : Ω₁ → Ω₁} (hν : ∀ ξ, ν ξ ≤ ξ) :
    ∃ X : Set Ω₁ → Set ℝ, ∀ A B, (∃ g : X A → X B, IsEmbedding g) ↔
      ∃ δ, ∀ ξ ∈ A, ξ ∉ B → ν ξ ≤ δ := by
  have h1 : #Ω₁ = aleph 1 := by
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  obtain ⟨⟨i, hi⟩⟩ : #(ℕ → TopologicalSpace.Opens 𝒲) ≤ #Ω₁ :=
    mk_codes.trans (hCH.trans h1.symm).le
  obtain ⟨f, hf⟩ := exists_points (Function.invFun i)
  let j : 𝒲 → ℝ := fun w ↦
    (cantorSetHomeomorphNatToBool.symm (cantorSpaceHomeomorphNatToCantorSpace.symm w)).val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp
      cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding)
  let H (A : Set Ω₁) : Y f ν A ≃ₜ j '' Y f ν A := hj.homeomorphImage _
  refine ⟨fun A ↦ j '' Y f ν A, fun A B ↦ ⟨fun ⟨g, hg⟩ ↦ ?_, fun ⟨δ, h⟩ ↦ ?_⟩⟩
  · exact bounded_of_embedding (Function.invFun_surjective hi) hf hν
      (((H B).symm.isEmbedding.comp hg).comp (H A).isEmbedding)
  · obtain ⟨g, hg⟩ := exists_embedding (f := f) h
    exact ⟨_, ((H B).isEmbedding.comp hg).comp (H A).symm.isEmbedding⟩

end TopologyByExample.OpenProblems.Resolved.EmbeddableSets
