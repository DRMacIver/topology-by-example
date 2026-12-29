/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Spaces.PrueferScale
import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos

/-!
# δ-normality of Prüfer surfaces over Q-sets

Above only countably many centres can a regular Gδ set meet part of a
boundary line and miss the rest. For Q-set centres the remaining whole
fibres can be separated. Thus Model 7a supplies a nonmetrizable, locally
compact and locally connected δ-normal Moore space (TBE-OP-1829).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.PrueferDelta

open Set Topology TopologicalSpace Cardinal Pruefer Opit2Ch57To70

variable {A : Set ℝ}

/-- Count the boundary lines where one open set is met at a lower slope
than the other. The gap between the slopes can be bounded below. -/
private theorem ordered_crossings {U V : Set (Space A)} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) :
    {a : A | ∃ s t, s < t ∧ edge a s ∈ U ∧ edge a t ∈ V}.Countable := by
  let r (n : ℕ) := 1 / (n + 1 : ℝ)
  let E (n : ℕ) (q p : ℚ) := {a : A | a.val < p ∧ (p : ℝ) < a.val + r n * r n ∧
    ∃ s t : ℝ, s < q ∧ (q : ℝ) + r n < t ∧
      ∀ y : Ioi (0 : ℝ), y.val < r n → ray a s y ∈ U ∧ ray a t y ∈ V}
  have sep (n : ℕ) (q p : ℚ) (a b : A) (ha : a ∈ E n q p) (hb : b ∈ E n q p) :
      a.val ≤ b.val := by
    by_contra! h
    obtain ⟨hap, -, s, _, hs, -, hU⟩ := ha
    obtain ⟨-, hbp, _, t, -, ht, hV⟩ := hb
    have hr : 0 < r n := Nat.one_div_pos_of_nat
    have hst : r n < t - s := by linarith
    let y : Ioi (0 : ℝ) :=
      ⟨(a.val - b.val) / (t - s), div_pos (sub_pos.mpr h) (hr.trans hst)⟩
    have hy : y.val < r n :=
      (div_lt_iff₀ (hr.trans hst)).mpr (by linarith [mul_lt_mul_of_pos_left hst hr])
    have he : ray a s y = ray b t y := by
      dsimp only [ray, y]
      have hpos := sub_pos.mpr h
      congr 2
      field_simp
      ring
    exact disjoint_left.mp hd (hU y hy).1 (he.symm ▸ (hV y hy).2)
  have sub (n : ℕ) (q p : ℚ) : (E n q p).Subsingleton := fun a ha b hb ↦
    Subtype.ext (le_antisymm (sep n q p a b ha hb) (sep n q p b a hb ha))
  apply (countable_iUnion fun n ↦ countable_iUnion fun q ↦
    countable_iUnion fun p ↦ (sub n q p).countable).mono
  rintro a ⟨s, t, hst, hs, ht⟩
  obtain ⟨q, hsq, hqt⟩ := exists_rat_btwn hst
  obtain ⟨u, hu, hu'⟩ := ray_mem_of_mem hu hs
  obtain ⟨v, hv, hv'⟩ := ray_mem_of_mem hv ht
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min (lt_min hu hv) (sub_pos.mpr hqt))
  have hr : 0 < r n := Nat.one_div_pos_of_nat
  obtain ⟨p, hap, hpa⟩ := exists_rat_btwn (lt_add_of_pos_right a.val (mul_pos hr hr))
  obtain ⟨huv, hq⟩ := lt_min_iff.mp hn
  refine mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨q, p, hap, hpa, s, t, hsq, ?_, fun y hy ↦
    ⟨hu' y (hy.trans (lt_min_iff.mp huv).1), hv' y (hy.trans (lt_min_iff.mp huv).2)⟩⟩⟩
  exact lt_sub_iff_add_lt'.mp hq

/-- Only countably many lines can meet both disjoint open sets. -/
private theorem both_open {U V : Set (Space A)} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) : (centres U ∩ centres V).Countable := by
  apply ((ordered_crossings hu hv hd).union (ordered_crossings hv hu hd.symm)).mono
  rintro a ⟨⟨s, hs⟩, t, ht⟩
  rcases lt_trichotomy s t with h | rfl | h
  · exact .inl ⟨s, t, h, hs, ht⟩
  · exact (disjoint_left.mp hd hs ht).elim
  exact .inr ⟨t, s, h, ht, hs⟩

private theorem common {F K : Set (Space A)} (hr : IsRegularGDelta K)
    (hd : Disjoint F K) : (centres F ∩ centres K).Countable := by
  obtain ⟨U, hu, he, hc⟩ := hr
  have ht (n : ℕ) := both_open (isClosed_closure (s := U n)).isOpen_compl (hu n)
    (disjoint_compl_left.mono_right subset_closure)
  apply (countable_iUnion ht).mono
  rintro a ⟨⟨s, hs⟩, t, ht⟩
  have hn : edge a s ∉ ⋂ n, closure (U n) := hc ▸ disjoint_left.mp hd hs
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
  exact mem_iUnion.mpr ⟨n, ⟨s, hn⟩, t, mem_iInter.mp (he ▸ ht) n⟩

/-- A whole line missed by F can be kept out of the expansion of F.
Separate simultaneously on all these lines by the Q-set property. -/
private theorem away (hQ : ∀ S : Set A, IsGδ S) {F : Set (Space A)} (hf : IsClosed F) :
    SeparatedNhds F (portion (centres F)ᶜ univ) := by
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := separated_fibres (hQ (centres F)) (hQ _)
  refine ⟨U ∪ expansion F, V \ closure (expansion F), hu.union (isOpen_expansion _),
    hv.sdiff isClosed_closure, ?_, ?_, disjoint_left.mpr ?_⟩
  · intro p hp
    rcases cases_space p with ⟨q, rfl⟩ | ⟨a, s, rfl⟩
    · exact .inr (sky_mem_expansion hp)
    exact .inl (hU (edge_mem_portion.mpr ⟨⟨s, hp⟩, trivial⟩))
  · intro p hp
    refine ⟨hV hp, ?_⟩
    obtain ⟨a, ha, s, _, rfl⟩ := hp
    exact fun h ↦ ha ⟨s, edge_mem_of_mem_closure_expansion hf h⟩
  rintro _ (h | h) ⟨ht, hn⟩
  · exact disjoint_left.mp hd h ht
  exact hn (subset_closure h)

private theorem separate_edge (hQ : ∀ S : Set A, IsGδ S) {F K : Set (Space A)}
    (hf : IsClosed F) (hk : IsClosed K) (hd : Disjoint F K)
    (hc : (centres F ∩ centres K).Countable) :
    SeparatedNhds F (K ∩ portion univ univ) := by
  let M := centres F ∩ centres K
  let D := K ∩ portion M univ
  have ht : (centres D).Countable :=
    hc.mono fun _ ⟨_, h⟩ ↦ (edge_mem_portion.mp h.2).1
  have h := separated_of_centres (hk.inter (isClosed_portion M isClosed_univ))
    hf (hd.symm.mono_left inter_subset_left) ht (hQ _)
  apply ((away hQ hf).union_right h.symm).mono Subset.rfl
  rintro _ ⟨hp, a, _, s, _, rfl⟩
  by_cases ha : a ∈ centres F
  · exact .inr ⟨hp, edge_mem_portion.mpr ⟨⟨ha, s, hp⟩, trivial⟩⟩
  exact .inl (edge_mem_portion.mpr ⟨ha, trivial⟩)

private theorem sky_separation {F K : Set (Space A)}
    (hf : IsClosed F) (hk : IsClosed K) (hd : Disjoint F K) :
    SeparatedNhds (F ∩ range (sky A)) (K ∩ range (sky A)) := by
  have he := isOpenEmbedding_sky A
  obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation (hf.preimage he.continuous)
    (hk.preimage he.continuous) (hd.preimage _)
  refine ⟨_, _, he.isOpenMap _ hu, he.isOpenMap _ hv, ?_, ?_,
    disjoint_image_of_injective he.injective h⟩
  · rintro _ ⟨hp, q, rfl⟩
    exact ⟨q, hU hp, rfl⟩
  rintro _ ⟨hp, q, rfl⟩
  exact ⟨q, hV hp, rfl⟩

/-- The Prüfer surface over a real Q-set is δ-normal. -/
public theorem delta_normal (hQ : ∀ S : Set A, IsGδ S) : IsDeltaNormal (Space A) := by
  intro F K hf hk hr hd
  have hc := common hr hd
  have hF := (separate_edge hQ hk hf hd.symm (inter_comm _ _ ▸ hc)).symm
  have hK := separate_edge hQ hf hk hd hc
  have cover (S : Set (Space A)) :
      S ⊆ (S ∩ portion univ univ) ∪ (S ∩ range (sky A)) := by
    intro p hp
    rcases cases_space p with ⟨q, rfl⟩ | ⟨a, s, rfl⟩
    · exact .inr ⟨hp, mem_range_self _⟩
    exact .inl ⟨hp, edge_mem_portion.mpr ⟨trivial, trivial⟩⟩
  have h := ((hK.mono inter_subset_left Subset.rfl).union_right
    (sky_separation hf hk hd)).mono Subset.rfl (cover K)
  exact (hF.union_left h).mono (cover F) Subset.rfl

private theorem moore_space {X : Type} [TopologicalSpace X] (h : Develop.Moore X) :
    IsMooreSpace X := by
  obtain ⟨⟨hr, ht⟩, ⟨V, hv, hs⟩⟩ := h
  refine ⟨hr, inferInstance, fun n ↦ range (V n), fun n ↦
    ⟨forall_mem_range.mpr fun x ↦ (hv n x).1, eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨_, mem_range_self x, (hv n x).2⟩⟩, ?_⟩
  intro x U hu hx
  obtain ⟨n, hn⟩ := hs x U (hu.mem_nhds hx)
  refine ⟨n, sUnion_subset ?_⟩
  rintro _ ⟨⟨z, rfl⟩, hz⟩
  exact hn z hz

open SetTheory SuslinLine

/-- The negative consistency direction of TBE-OP-1829 in Model 7a. -/
public theorem op1829 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    ¬ GalwayLocallyCompactLocallyConnectedDeltaNormalMooreMetrizable := by
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp
    (mk_real ▸ aleph_one_le_continuum : ℵ₁ ≤ #ℝ)
  have hu : ¬ A.Countable :=
    fun hc ↦ aleph0_lt_aleph_one.not_ge (hA ▸ le_aleph0_iff_set_countable.mpr hc)
  have hQ (S : Set A) : IsGδ S := by
    obtain ⟨G, hg, he⟩ := GruenhageNyikos.exists_gDelta_of_maSigmaCentred_not_ch
      h.2.1 h.2.2.1 hA.le (show Subtype.val '' S ⊆ A from
        image_subset_iff.mpr fun a _ ↦ a.property)
    have hs : S = Subtype.val ⁻¹' ⋂ n, G n := by
      rw [← preimage_image_eq S Subtype.val_injective, he]
      ext a
      exact and_iff_right a.property
    rw [hs]
    exact (IsGδ.iInter_of_isOpen hg).preimage continuous_subtypeVal
  obtain ⟨hM, hL, hC, -, hn⟩ := counterexample hu fun S _ ↦ hQ S
  exact fun hP ↦ hn (hP (Space A) hC hL (delta_normal hQ) (moore_space hM))

end TopologyByExample.OpenProblems.Resolved.PrueferDelta
