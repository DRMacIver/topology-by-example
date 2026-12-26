/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Brouwer
public import TopologyByExample.OpenProblems.Resolved.TailSplits
import Mathlib.Tactic

/-!
# Zero-dimensional cuts

A compact Hausdorff space has Dimensionsgrad at most one if disjoint closed sets can be separated by
closed zero-dimensional cuts. This property passes to products with zero-dimensional compact
spaces, and to spaces obtained by attaching long products to a base, if the connected subsets
of the pieces lie over one point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Brouwer

open ClosedUnions TopologyByExample.OpenProblems.Resolved.Splits

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

theorem cut_one_of_dg {C : Set X} (hC : IsClosed C) (h : Dg 1 C) : Cut 1 C := by
  refine (cut_one_iff hC).2 fun T hT hTp x hx y hy ↦ ?_
  exact eq_of_dg_one h (closure_minimal hT hC) isClosed_closure.isCompact hTp.closure
    (subset_closure hx) (subset_closure hy)

/-- Closed zero-dimensional cuts between disjoint closed sets. -/
theorem dg_two_iff : Dg 2 (univ : Set X) ↔ ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ C : Set X, IsClosed C ∧ Disjoint C A ∧ Disjoint C B ∧ Cut 1 C ∧
      ∀ K, IsCompact K → IsPreconnected K → (K ∩ A).Nonempty → (K ∩ B).Nonempty →
        (K ∩ C).Nonempty := by
  constructor
  · intro h A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h A B hA hB hAB
    rw [univ_inter] at h4
    exact ⟨C, hC, h1, h2, cut_one_of_dg hC h4, fun K hK hKp hKA ↦
      h3 K (subset_univ _) hK ⟨hKA.mono inter_subset_left, hKp⟩ hKA⟩
  · intro h A B hA hB hAB
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h A B hA hB hAB
    exact ⟨C, hC, h1, h2, fun K _ hK hKp ↦ h4 K hK hKp.isPreconnected,
      dg_of_cut (h3.mono inter_subset_right)⟩

variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D] [TotallyDisconnectedSpace D]

omit [T2Space X] [TotallyDisconnectedSpace D] in
theorem exists_section_nhds {F : Set (D × X)} (hF : IsClosed F) {d : D} {O : Set X} (hO : IsOpen O)
    (h : ∀ x, (d, x) ∈ F → x ∈ O) : ∀ᶠ e in 𝓝 d, ∀ x, (e, x) ∈ F → x ∈ O := by
  have h1 : IsClosed (Prod.fst '' (F ∩ Prod.snd ⁻¹' Oᶜ)) :=
    ((hF.inter (hO.isClosed_compl.preimage continuous_snd)).isCompact.image continuous_fst).isClosed
  have h2 : d ∉ Prod.fst '' (F ∩ Prod.snd ⁻¹' Oᶜ) := by
    rintro ⟨⟨_, x⟩, ⟨hx, hx'⟩, rfl⟩
    exact hx' (h x hx)
  filter_upwards [h1.isOpen_compl.mem_nhds h2] with e he x hx
  exact not_not.1 fun hxO ↦ he ⟨(e, x), ⟨hx, hxO⟩, rfl⟩

/-- Products with zero-dimensional spaces. -/
theorem dg_two_prod (h : Dg 2 (univ : Set X)) : Dg 2 (univ : Set (D × X)) := by
  rw [dg_two_iff] at h ⊢
  intro A B hA hB hAB
  let p : D → Set X → Prop := fun d C ↦ IsClosed C ∧ Cut 1 C ∧ (∀ x ∈ C, (d, x) ∉ A) ∧
    (∀ x ∈ C, (d, x) ∉ B) ∧ ∀ K, IsCompact K → IsPreconnected K → (∃ x ∈ K, (d, x) ∈ A) →
      (∃ x ∈ K, (d, x) ∈ B) → (K ∩ C).Nonempty
  obtain ⟨n, f, C, hf, hC⟩ := exists_locallyConstant (p := p) fun d ↦ by
    have hs {F : Set (D × X)} (hF : IsClosed F) : IsClosed {x | (d, x) ∈ F} :=
      hF.preimage (by fun_prop)
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation
      (hs hA) (hs hB) (disjoint_left.2 fun x hx hx' ↦ hAB.le_bot ⟨hx, hx'⟩)
    obtain ⟨U', hU', hAU', hUU⟩ := normal_exists_closure_subset (hs hA) hU hAU
    obtain ⟨V', hV', hBV', hVV⟩ := normal_exists_closure_subset (hs hB) hV hBV
    obtain ⟨C, hC, h1, h2, h3, h4⟩ := h _ _ isClosed_closure isClosed_closure (hUV.mono hUU hVV)
    refine ⟨C, ?_⟩
    filter_upwards [exists_section_nhds hA hU' fun x hx ↦ hAU' hx,
      exists_section_nhds hB hV' fun x hx ↦ hBV' hx] with e he he'
    refine ⟨hC, h3, fun x hx hxA ↦ h1.le_bot ⟨hx, subset_closure (he x hxA)⟩,
      fun x hx hxB ↦ h2.le_bot ⟨hx, subset_closure (he' x hxB)⟩, ?_⟩
    rintro K hK hKp ⟨x, hx, hxA⟩ ⟨y, hy, hyB⟩
    exact h4 K hK hKp ⟨x, hx, subset_closure (he x hxA)⟩ ⟨y, hy, subset_closure (he' y hyB)⟩
  let F : Set (D × X) := {q | q.2 ∈ C (f q.1)}
  have hF : IsClosed F := by
    have h1 : F = ⋃ k, (f ⁻¹' {k}) ×ˢ (C k ∩ {x | ∃ d, f d = k}) := by
      ext ⟨d, x⟩
      simp only [F, mem_ofPred_eq, mem_iUnion, mem_prod, mem_preimage,
        mem_singleton_iff, mem_inter_iff]
      exact ⟨fun h ↦ ⟨f d, rfl, h, d, rfl⟩, fun ⟨k, h1, h2, _⟩ ↦ h1 ▸ h2⟩
    rw [h1]
    refine isClosed_iUnion_of_finite fun k ↦ (hf.isClosed_fiber k).prod ?_
    by_cases hk : ∃ d, f d = k
    · obtain ⟨d, rfl⟩ := hk
      refine (hC d).1.inter ?_
      simp
    · simp [hk]
  have hfst {K : Set (D × X)} (hK : IsPreconnected K) {a b : D × X} (ha : a ∈ K) (hb : b ∈ K) :
      a.1 = b.1 := isTotallyDisconnected_of_totallyDisconnectedSpace univ _ (subset_univ _)
    (hK.image Prod.fst continuous_fst.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
  refine ⟨F, hF, disjoint_left.2 fun q hq hA ↦ (hC q.1).2.2.1 q.2 hq hA,
    disjoint_left.2 fun q hq hB ↦ (hC q.1).2.2.2.1 q.2 hq hB, (cut_one_iff hF).2 ?_, ?_⟩
  · intro T hT hTp a ha b hb
    have h1 := hfst hTp ha hb
    refine Prod.ext h1 ((cut_one_iff (hC a.1).1).1 (hC a.1).2.1 (Prod.snd '' T) ?_
      (hTp.image _ continuous_snd.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    rintro _ ⟨q, hq, rfl⟩
    have h2 : q.2 ∈ C (f q.1) := hT hq
    rwa [hfst hTp hq ha] at h2
  · rintro K hK hKp ⟨a, ha, haA⟩ ⟨b, hb, hbB⟩
    obtain ⟨_, ⟨q, hq, rfl⟩, hqC⟩ := (hC a.1).2.2.2.2 (Prod.snd '' K) (hK.image continuous_snd)
      (hKp.image _ continuous_snd.continuousOn) ⟨a.2, ⟨a, ha, rfl⟩, haA⟩
        ⟨b.2, ⟨b, hb, rfl⟩, by rwa [hfst hKp ha hb]⟩
    refine ⟨q, hq, ?_⟩
    change q.2 ∈ C (f q.1)
    rwa [hfst hKp hq ha]

/-! ### Long products over a base -/

open Tails

variable {T K ι : Type} {E : ι → Type} {g : ∀ i, E i → K} [TopologicalSpace K]
  [∀ i, TopologicalSpace (E i)] [CompactSpace K] [T2Space K] [∀ i, CompactSpace (E i)]
  [∀ i, T2Space (E i)]

theorem mem_preimage_of_eq {α β γ : Type} {f : α → γ} {f' : β → γ} {a : α} {b : β} {F : Set γ}
    (h : f a = f' b) (hb : f' b ∈ F) : a ∈ f ⁻¹' F := by
  rw [mem_preimage, h]
  exact hb

omit [T2Space K] in
/-- Outside finitely many bounded parts no connected subset of a piece meets both of two disjoint
closed sets. -/
theorem exists_box (hgc : ∀ i (t : Set (E i)), IsPreconnected t → (g i '' t).Subsingleton)
    {A B : Set (Tails T g)} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ (b : Rank T) (Φ : Finset ι), ∀ a i, ¬(a ≤ b ∧ i ∈ Φ) → ∀ t : Set (E i), IsPreconnected t →
      (∃ x ∈ t, pt g a i x ∈ A) → (∃ x ∈ t, pt g a i x ∈ B) → False := by
  classical
  have h1 (k : K) : ∃ U, IsOpen U ∧ k ∈ U ∧ ∃ (b : Rank T) (Φ : Finset ι),
      (∀ x, proj x ∈ U → x ∉ box g b Φ → x ∉ A) ∨
      ∀ x, proj x ∈ U → x ∉ box g b Φ → x ∉ B := by
    have h2 {F : Set (Tails T g)} (hF : IsClosed F) (hk : base g k ∉ F) :
        ∃ U, IsOpen U ∧ k ∈ U ∧ ∃ (b : Rank T) (Φ : Finset ι),
          ∀ x, proj x ∈ U → x ∉ box g b Φ → x ∉ F := by
      obtain ⟨U, hU, b, Φ, h⟩ := mem_nhds_base.1 (hF.isOpen_compl.mem_nhds hk)
      obtain ⟨U', hU', hUo, hk'⟩ := mem_nhds_iff.1 hU
      exact ⟨U', hUo, hk', b, Φ, fun x hx ↦ h x (hU' hx)⟩
    by_cases hk : base g k ∈ A
    · obtain ⟨U, hU, hkU, b, Φ, h⟩ := h2 hB fun h' ↦ hAB.le_bot ⟨hk, h'⟩
      exact ⟨U, hU, hkU, b, Φ, .inr h⟩
    · obtain ⟨U, hU, hkU, b, Φ, h⟩ := h2 hA hk
      exact ⟨U, hU, hkU, b, Φ, .inl h⟩
  choose U hU hkU b Φ h using h1
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hU fun k _ ↦ mem_iUnion.2 ⟨k, hkU k⟩
  obtain ⟨β, hβ⟩ := (s.image b).exists_le
  refine ⟨β, s.biUnion Φ, fun a i hai t ht ⟨x, hx, hxA⟩ ⟨y, hy, hyB⟩ ↦ ?_⟩
  obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (hs (mem_univ (g i x)))
  have hbox (z : E i) : pt g a i z ∉ box g (b k) (Φ k) := fun hz ↦ by
    have h3 := pt_mem_box.1 hz
    exact hai ⟨h3.1.trans (hβ _ (Finset.mem_image_of_mem b hk)),
      Finset.mem_biUnion.2 ⟨k, hk, h3.2⟩⟩
  have hyk : g i y ∈ U k := hgc i t ht ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ ▸ hxk
  exact (h k).elim (fun h ↦ h (pt g a i x) hxk (hbox x) hxA)
    fun h ↦ h (pt g a i y) hyk (hbox y) hyB

theorem dg_two_tails (hg : ∀ i, Continuous (g i))
    (hgc : ∀ i (t : Set (E i)), IsPreconnected t → (g i '' t).Subsingleton)
    (hK : Dg 2 (univ : Set K)) (hE : ∀ (b : Rank T) i, Dg 2 (univ : Set (Iic b × E i))) :
    Dg 2 (univ : Set (Tails T g)) := by
  classical
  have := Tails.compactSpace (T := T) hg
  have := Tails.t2Space (T := T) (g := g)
  have hCI (b : Rank T) : CompactSpace (Iic b) :=
    isCompact_iff_compactSpace.1 (Rank.isCompact_Iic b)
  rw [dg_two_iff]
  intro A B hA hB hAB
  obtain ⟨b, Φ, hb⟩ := exists_box hgc hA hB hAB
  have hbe : IsClosedEmbedding (base (T := T) g) := isClosedEmbedding_base
  have hf (b) (i) := isClosedEmbedding_pt (T := T) hg b i
  obtain ⟨C₀, hC₀, h1, h2, h3, h4⟩ := dg_two_iff.1 hK _ _ (hA.preimage hbe.continuous)
    (hB.preimage hbe.continuous) (hAB.preimage _)
  choose C hC h1' h2' h3' h4' using fun i ↦ dg_two_iff.1 (hE b i) _ _
    (hA.preimage (hf b i).continuous) (hB.preimage (hf b i).continuous) (hAB.preimage _)
  have hcl (i) := (hf b i).isClosedMap _ (hC i)
  have hdisj {F : Set (Tails T g)} (hF : Disjoint C₀ (base g ⁻¹' F)) (hF' : ∀ i, Disjoint (C i)
      ((fun p : Iic b × E i ↦ pt g p.1.val i p.2) ⁻¹' F)) : Disjoint (base g '' C₀ ∪
        ⋃ i ∈ Φ, (fun p : Iic b × E i ↦ pt g p.1.val i p.2) '' C i) F := by
    refine disjoint_left.2 ?_
    rintro _ (⟨k, hk, rfl⟩ | hx) hxF
    · exact hF.le_bot ⟨hk, hxF⟩
    · obtain ⟨i, -, p, hp, rfl⟩ := mem_iUnion₂.1 hx
      exact (hF' i).le_bot ⟨hp, hxF⟩
  refine ⟨base g '' C₀ ∪ ⋃ i ∈ Φ, (fun p : Iic b × E i ↦ pt g p.1.val i p.2) '' C i,
    (hbe.isClosedMap _ hC₀).union (isClosed_biUnion_finset fun i _ ↦ hcl i), hdisj h1 h1',
    hdisj h2 h2', Cut.union_one (cut_image hbe h3) (cut_one_biUnion_finset Φ (fun i _ ↦ hcl i)
      fun i _ ↦ cut_image (hf b i) (h3' i)) (hbe.isClosedMap _ hC₀)
        (isClosed_biUnion_finset fun i _ ↦ hcl i), ?_⟩
  rintro S hS hSp ⟨x, hx, hxA⟩ ⟨y, hy, hyB⟩
  have hpull {Y : Type} [TopologicalSpace Y] {j : Y → Tails T g} (hj : IsClosedEmbedding j)
      (hSj : S ⊆ range j) : IsCompact (j ⁻¹' S) ∧ IsPreconnected (j ⁻¹' S) := by
    refine ⟨hj.isCompact_preimage hS, ?_⟩
    rw [← hj.isInducing.isPreconnected_image, image_preimage_eq_of_subset hSj]
    exact hSp
  by_cases hSb : S ⊆ range (base g)
  · obtain ⟨h5, h6⟩ := hpull hbe hSb
    obtain ⟨x', rfl⟩ := hSb hx
    obtain ⟨y', rfl⟩ := hSb hy
    obtain ⟨z, hz, hzC⟩ := h4 _ h5 h6 ⟨x', hx, hxA⟩ ⟨y', hy, hyB⟩
    exact ⟨_, hz, .inl ⟨z, hzC, rfl⟩⟩
  obtain ⟨z, hzS, hz⟩ := not_subset.1 hSb
  obtain ⟨a, i, d, rfl⟩ := (Tails.cases z).resolve_left fun ⟨k, hk⟩ ↦ hz ⟨k, hk.symm⟩
  have hrange (c : Rank T) (hc : a ≤ c) :
      S ⊆ range fun p : Iic c × E i ↦ pt g p.1.val i p.2 := by
    have h5 := isClopen_image_pt (T := T) hg (b := c) (i := i) isClopen_univ
    rw [image_univ] at h5
    exact hSp.subset_isClopen h5 ⟨_, hzS, (⟨a, hc⟩, d), rfl⟩
  obtain ⟨-, h6⟩ := hpull (hf a i) (hrange a le_rfl)
  have hlev {p : Iic a × E i} (hp : pt g p.1.val i p.2 ∈ S) : p.1.val = a := by
    have h7 := isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set (Rank T)) _
      (subset_univ _) (h6.image (fun p ↦ p.1.val) (by fun_prop)) ⟨p, hp, rfl⟩
        ⟨(⟨a, mem_Iic.2 le_rfl⟩, d), hzS, rfl⟩
    exact h7
  obtain ⟨p, rfl⟩ := hrange a le_rfl hx
  obtain ⟨r, rfl⟩ := hrange a le_rfl hy
  by_cases hai : a ≤ b ∧ i ∈ Φ
  · obtain ⟨h7, h8⟩ := hpull (hf b i) (hrange b hai.1)
    obtain ⟨p', hp'⟩ := hrange b hai.1 hx
    obtain ⟨r', hr'⟩ := hrange b hai.1 hy
    obtain ⟨z, hz, hzC⟩ := h4' i _ h7 h8
      ⟨p', mem_preimage_of_eq hp' hx, mem_preimage_of_eq hp' hxA⟩
      ⟨r', mem_preimage_of_eq hr' hy, mem_preimage_of_eq hr' hyB⟩
    exact ⟨_, hz, .inr (mem_biUnion (Finset.mem_coe.2 hai.2) ⟨z, hzC, rfl⟩)⟩
  · refine (hb a i hai _ (h6.image Prod.snd continuous_snd.continuousOn) ⟨p.2, ⟨p, hx, rfl⟩, ?_⟩
      ⟨r.2, ⟨r, hy, rfl⟩, ?_⟩).elim
    · rw [show pt g a i p.2 = pt g p.1.val i p.2 from
        congrArg (fun c ↦ pt g c i p.2) (hlev hx).symm]
      exact hxA
    · rw [show pt g a i r.2 = pt g r.1.val i r.2 from
        congrArg (fun c ↦ pt g c i r.2) (hlev hy).symm]
      exact hyB

end TopologyByExample.OpenProblems.Resolved.Brouwer
