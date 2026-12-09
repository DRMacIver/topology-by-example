/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.CatKU
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.CatStab

/-!
# From σ-continuous to continuous liftings, part 1: the continuous Lemma A.3′

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` this file proves `UnionH.mem_Jcont_of_sections`,
a continuous form of Lemma A.3 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms
between reduced products*, arXiv:2307.06731 (preprint), Appendix A:

> Let `S` be a nonempty compact metrizable space and `H : P(ℕ) × S → P(ℕ)` continuous. If, for
> relatively comeagre many `a` in a nonempty clopen piece `Cyl A d t` of `P(A)`, comeagre many
> `b ∈ S` satisfy `H (a, b) =* Φ a`, then `Φ` has a continuous lifting on `P(A)`.

In the application `S` is a clopen piece of `P(B)` for some `B` disjoint from `A` and
`H (a, b) = F (a ∪ b) ∩ Φ A` for a continuous `F`. The set `E` of triples `(a, b, b')` with
`H (a, b) =* H (a, b')` is `F_σ`, hence has the Baire property; its sections are comeagre over the
comeagre set of good `a`; by the light Kuratowski–Ulam theorem (one use of the converse
direction, then two uses of the direct one) there is a single `b₀` such that `a ↦ H (a, b₀)`
lifts `Φ` on a relatively comeagre subset of the piece, and the stabilization lemma
`mem_Jcont_of_relComeager` finishes. This replaces the use of Novikov's theorem and the
Jankov–von Neumann uniformization theorem in De Bondt–Farah–Vignati; this continuous route is our
own arrangement of standard arguments, and nothing here is claimed as new.

The file also contains the small tools used by the recursion of `UnionH2` and `UnionH`:
almost equality as eventual agreement, the Baire property of `{z | f z =* g z}` for continuous
`f`, `g`, the splitting `Cyl A d (t ∩ A) × Cyl B d (t ∩ B) ≃ₜ Cyl (A ∪ B) d t` for disjoint `A`,
`B`, restriction of relative comeagreness to smaller pieces, and heredity of `Jsigma`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace Set.Notation

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace UnionH

/-! ### Almost equality as eventual agreement -/

/-- Almost equality is eventual agreement of membership. -/
lemma almostEq_iff_eventually {X Y : Set ℕ} :
    X =* Y ↔ ∃ N, ∀ m, N ≤ m → (m ∈ X ↔ m ∈ Y) := by
  unfold AlmostEq
  rw [Set.finite_iff_bddAbove]
  constructor
  · rintro ⟨N, hN⟩
    refine ⟨N + 1, fun m hm => ?_⟩
    by_contra h
    have hm' : m ∈ symmDiff X Y := by
      simp only [Set.mem_symmDiff]
      tauto
    have := hN hm'
    omega
  · rintro ⟨N, hN⟩
    refine ⟨N, fun m hm => ?_⟩
    by_contra h
    simp only [Set.mem_symmDiff] at hm
    have := hN m (not_le.1 h).le
    tauto

/-- Failure of almost equality: disagreement beyond every bound. -/
lemma not_almostEq_iff {X Y : Set ℕ} :
    ¬ X =* Y ↔ ∀ k, ∃ m, k ≤ m ∧ m ∈ symmDiff X Y := by
  rw [almostEq_iff_eventually]
  push Not
  refine forall_congr' fun k => exists_congr fun m => and_congr_right fun _ => ?_
  simp only [Set.mem_symmDiff]
  tauto

/-- Membership of a fixed point in the symmetric difference with a fixed set is clopen. -/
lemma isClopen_mem_symmDiff (c : Set ℕ) (m : ℕ) : IsClopen {S : Set ℕ | m ∈ symmDiff S c} := by
  by_cases hm : m ∈ c
  · convert (isClopen_mem m).compl using 1
    ext S
    simp [Set.mem_symmDiff, hm]
  · convert isClopen_mem m using 1
    ext S
    simp [Set.mem_symmDiff, hm]

/-- For continuous `f`, `g`, agreement of `f z` and `g z` at a fixed point is clopen in `z`. -/
lemma isClopen_agree {Z : Type*} [TopologicalSpace Z] {f g : Z → Set ℕ} (hf : Continuous f)
    (hg : Continuous g) (m : ℕ) : IsClopen {z | (m ∈ f z ↔ m ∈ g z)} := by
  have h1 := isClopen_preimage_mem hf m
  have h2 := isClopen_preimage_mem hg m
  convert (h1.inter h2).union (h1.compl.inter h2.compl) using 1
  ext z
  simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff]
  tauto

/-- For continuous `f`, `g`, the set where `f z =* g z` has the Baire property (it is `F_σ`). -/
lemma baireMeasurableSet_almostEq {Z : Type*} [TopologicalSpace Z] {f g : Z → Set ℕ}
    (hf : Continuous f) (hg : Continuous g) : BaireMeasurableSet {z | f z =* g z} := by
  have h : {z | f z =* g z} = ⋃ N : ℕ, ⋂ m : ℕ, {z | N ≤ m → (m ∈ f z ↔ m ∈ g z)} := by
    ext z
    simp [almostEq_iff_eventually]
  rw [h]
  refine BaireMeasurableSet.iUnion fun N => BaireMeasurableSet.iInter fun m => ?_
  by_cases hNm : N ≤ m
  · simp only [hNm, true_implies]
    exact (isClopen_agree hf hg m).isOpen.baireMeasurableSet
  · simp only [hNm, false_implies, ofPred_true]
    exact isOpen_univ.baireMeasurableSet

/-- For continuous `G` and a fixed set `c`, disagreement of `G y` and `c` beyond `k` is open. -/
lemma isOpen_disagree_beyond {G : Set ℕ → Set ℕ} (hG : Continuous G) (c : Set ℕ) (k : ℕ) :
    IsOpen {y | ∃ m, k ≤ m ∧ m ∈ symmDiff (G y) c} := by
  have : {y | ∃ m, k ≤ m ∧ m ∈ symmDiff (G y) c} =
      ⋃ m, ⋃ (_ : k ≤ m), G ⁻¹' {S | m ∈ symmDiff S c} := by
    ext y
    simp
  rw [this]
  exact isOpen_iUnion fun m => isOpen_iUnion fun _ =>
    (isClopen_mem_symmDiff c m).isOpen.preimage hG

/-! ### Splitting a piece along a disjoint union -/

/-- The union of members of the two halves of a split piece lies in the piece. -/
lemma union_mem_Cyl {A B d t a z : Set ℕ} (ht : t ∩ d ⊆ A ∪ B) (ha : a ∈ Cyl A d (t ∩ A))
    (hz : z ∈ Cyl B d (t ∩ B)) : a ∪ z ∈ Cyl (A ∪ B) d t := by
  obtain ⟨haA, had⟩ := ha
  obtain ⟨hzB, hzd⟩ := hz
  refine ⟨union_subset_union haA hzB, ?_⟩
  ext m
  have h1 := Set.ext_iff.1 had m
  have h2 := Set.ext_iff.1 hzd m
  have h3 := @ht m
  have h4 := @haA m
  have h5 := @hzB m
  simp only [mem_inter_iff, mem_union] at h1 h2 h3 h4 h5 ⊢
  tauto

/-- The trace on `A` of a member of `Cyl (A ∪ B) d t` lies in `Cyl A d (t ∩ A)`. -/
lemma inter_mem_Cyl_left {A B d t z : Set ℕ} (hz : z ∈ Cyl (A ∪ B) d t) :
    z ∩ A ∈ Cyl A d (t ∩ A) := by
  refine ⟨inter_subset_right, ?_⟩
  ext m
  have h1 := Set.ext_iff.1 hz.2 m
  simp only [mem_inter_iff] at h1 ⊢
  tauto

/-- The trace on `B` of a member of `Cyl (A ∪ B) d t` lies in `Cyl B d (t ∩ B)`. -/
lemma inter_mem_Cyl_right {A B d t z : Set ℕ} (hz : z ∈ Cyl (A ∪ B) d t) :
    z ∩ B ∈ Cyl B d (t ∩ B) := by
  refine ⟨inter_subset_right, ?_⟩
  ext m
  have h1 := Set.ext_iff.1 hz.2 m
  simp only [mem_inter_iff] at h1 ⊢
  tauto

/-- For disjoint `A` and `B`, the piece `Cyl (A ∪ B) d t` is the product of its traces
`Cyl A d (t ∩ A)` and `Cyl B d (t ∩ B)`, via `(a, b) ↦ a ∪ b`. -/
def unionHomeo {A B d t : Set ℕ} (hAB : Disjoint A B) (ht : t ∩ d ⊆ A ∪ B) :
    Cyl A d (t ∩ A) × Cyl B d (t ∩ B) ≃ₜ Cyl (A ∪ B) d t where
  toFun p := ⟨p.1.val ∪ p.2.val, union_mem_Cyl ht p.1.property p.2.property⟩
  invFun z := (⟨z.val ∩ A, inter_mem_Cyl_left z.property⟩,
    ⟨z.val ∩ B, inter_mem_Cyl_right z.property⟩)
  left_inv p := by
    obtain ⟨⟨a, haA, -⟩, ⟨z, hzB, -⟩⟩ := p
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;> ext m <;>
    · have h4 := @haA m
      have h5 := @hzB m
      have h6 : m ∈ A → m ∉ B := fun h => Set.disjoint_left.1 hAB h
      simp only [mem_inter_iff, mem_union] at h4 h5 h6 ⊢
      tauto
  right_inv z := by
    obtain ⟨z, hzAB, -⟩ := z
    refine Subtype.ext ?_
    ext m
    have h4 := @hzAB m
    simp only [mem_inter_iff, mem_union] at h4 ⊢
    tauto
  continuous_toFun := (continuous_union.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  continuous_invFun :=
    (((continuous_inter_const A).comp continuous_subtypeVal).subtype_mk _).prodMk
      (((continuous_inter_const B).comp continuous_subtypeVal).subtype_mk _)

/-- The splitting homeomorphism takes a pair to its union. -/
@[simp] lemma unionHomeo_apply_val {A B d t : Set ℕ} (hAB : Disjoint A B) (ht : t ∩ d ⊆ A ∪ B)
    (p : Cyl A d (t ∩ A) × Cyl B d (t ∩ B)) : (unionHomeo hAB ht p).val = p.1.val ∪ p.2.val :=
  rfl

/-! ### Relative comeagreness in pieces -/

/-- Relative comeagreness passes to smaller pieces with a finite window. -/
lemma relComeager_of_subset {C d t d' t' : Set ℕ} (hd' : d'.Finite)
    (hsub : Cyl C d' t' ⊆ Cyl C d t) {T : Set (Set ℕ)} (hT : RelComeager (Cyl C d t) T) :
    RelComeager (Cyl C d' t') T := by
  have hopen : IsOpen (Cyl C d t ↓∩ Cyl C d' t') := by
    have : Cyl C d t ↓∩ Cyl C d' t' = Subtype.val ⁻¹' cyl d' t' := by
      ext x
      exact ⟨fun h => h.2, fun h => ⟨x.property.1, h⟩⟩
    rw [this]
    exact (isClopen_cyl hd' _).isOpen.preimage continuous_subtypeVal
  have hemb := Topology.IsOpenEmbedding.inclusion hsub hopen
  exact tendsto_residual_of_isOpenMap hemb.continuous hemb.isOpenMap hT

/-- A relatively comeagre subset of a nonempty piece meets it. -/
lemma exists_mem_of_relComeager {C d t : Set ℕ} (hne : (Cyl C d t).Nonempty)
    {T : Set (Set ℕ)} (hT : RelComeager (Cyl C d t) T) : ∃ x ∈ Cyl C d t, x ∈ T := by
  have : Nonempty (Cyl C d t) := hne.to_subtype
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hT).nonempty
  exact ⟨x.val, x.property, hx⟩

/-- `Jsigma Φ` is hereditary. -/
lemma Jsigma_mono {Φ : Set ℕ → Set ℕ} {X Y : Set ℕ} (h : Y ⊆ X) (hX : X ∈ Jsigma Φ) :
    Y ∈ Jsigma Φ := by
  obtain ⟨F, hF, hc⟩ := hX
  exact ⟨F, hF, fun B hB => hc B (hB.trans h)⟩

/-! ### Lemma A.3′ -/

/-- **Lemma A.3′ (continuous form).** Let `S` be a nonempty compact Hausdorff second-countable
space and `H : Set ℕ × S → Set ℕ` continuous. If relatively comeagre many `a` in a nonempty piece
`Cyl A d t` (with `d` finite) have comeagre many `b ∈ S` with `H (a, b) =* Φ a`, then `Φ` has a
continuous lifting on `P(A)`. -/
theorem mem_Jcont_of_sections {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A d t : Set ℕ}
    (hd : d.Finite) (htA : t ∩ d ⊆ A) {S : Type*} [TopologicalSpace S] [CompactSpace S]
    [T2Space S] [SecondCountableTopology S] [Nonempty S] {H : Set ℕ × S → Set ℕ}
    (hH : Continuous H)
    (hT : RelComeager (Cyl A d t) {a | {b : S | H (a, b) =* Φ a} ∈ residual S}) :
    A ∈ Jcont Φ := by
  let E : Set (Cyl A d t × (S × S)) := {p | H (p.1.val, p.2.1) =* H (p.1.val, p.2.2)}
  have hE : BaireMeasurableSet E := baireMeasurableSet_almostEq
    (hH.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_fst.comp continuous_snd)))
    (hH.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_snd.comp continuous_snd)))
  have hsec : {x : Cyl A d t | {q : S × S | (x, q) ∈ E} ∈ residual (S × S)} ∈
      residual (Cyl A d t) := by
    filter_upwards [hT] with x hx
    refine mem_of_superset (prod_mem_residual hx hx) ?_
    rintro ⟨b, b'⟩ ⟨h1, h2⟩
    exact h1.trans h2.symm
  have hEres : E ∈ residual (Cyl A d t × (S × S)) := mem_residual_of_sections hE hsec
  have hE' : (Homeomorph.prodAssoc (Cyl A d t) S S) ⁻¹' E ∈ residual ((Cyl A d t × S) × S) :=
    preimage_mem_residual_homeomorph _ hEres
  have hR := residual_sections_of_mem_residual hE'
  have hR' := residual_sections_of_mem_residual' hR
  obtain ⟨b0, hb0⟩ := (dense_of_mem_residual hR').nonempty
  refine mem_Jcont_of_relComeager hΦ hd htA (G := fun a => H (a, b0))
    (hH.comp (continuous_id.prodMk continuous_const)) ?_
  unfold RelComeager
  filter_upwards [hT, hb0] with x hx1 hx2
  obtain ⟨b', hb'1, hb'2⟩ := (dense_of_mem_residual (inter_mem hx1 hx2)).nonempty
  exact (hb'2 : H (x.val, b0) =* H (x.val, b')).trans hb'1

end UnionH

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
