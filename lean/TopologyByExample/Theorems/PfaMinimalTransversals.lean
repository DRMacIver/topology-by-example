/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaPseudoradial
import all TopologyByExample.Theorems.PfaPseudoradial

/-!
# Minimal closed transversals for sequences in compact spaces

For each infinite set of indices consider a minimal closed set meeting the
cluster points of every further subsequence. Minimality replaces the use of
closed neighbourhoods in a Hausdorff compact domain. Thus under PFA a sequence
without a convergent subsequence gives conditions even in a compact domain
without separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

universe u

namespace TopologyByExample.PfaPseudoradial

open SetTheory CardinalCharacteristics

variable {X : Type u} [TopologicalSpace X]

private abbrev Indices := Infinites.{0}

private theorem lower_indices (hPFA : PFA) {J : Type} [Nonempty J] (hJ : #J ≤ ℵ₁)
    (f : J → Indices) (hf : Directed (· ≥ ·) f) : ∃ s, ∀ j, s ≤ f j := by
  classical
  have hs : HasSFIP (range fun j ↦ (f j).val.down) := by
    intro G hG
    have hG' : ∀ s, ∃ j, s ∈ G → (f j).val.down = s := fun s ↦ by
      by_cases hs : s ∈ G
      · exact (hG hs).imp fun _ h _ ↦ h
      exact ⟨Classical.arbitrary J, fun h ↦ (hs h).elim⟩
    choose i hi using hG'
    obtain ⟨z, hz⟩ := hf.finset_le (G.image i)
    have hfin : ∀ s ∈ (G : Set (Set ℕ)), ((f z).val.down \ (f (i s)).val.down).Finite :=
      fun s hs ↦ hz (i s) (Finset.mem_image_of_mem i hs)
    refine ((f z).property.sdiff (G.finite_toSet.biUnion hfin)).mono ?_
    intro n hn
    refine mem_iInter₂.2 fun s hs ↦ ?_
    by_contra hns
    exact hn.2 (mem_iUnion₂.2 ⟨s, hs, hn.1, by rwa [show (f (i s)).val.down = s from hi s hs]⟩)
  obtain ⟨S, hS, hSf⟩ := hasPseudoIntersection_of_maAlephOne
    (martinsAxiomKappa_alephOne_of_pfa hPFA) hs (mk_range_le.trans hJ)
  exact ⟨⟨⟨S⟩, hS⟩, fun j ↦ hSf _ ⟨j, rfl⟩⟩

variable [CompactSpace X] (h : ℕ → X)

private def Transversal (s : Indices) (A : Set X) : Prop :=
  IsClosed A ∧ ∀ t : Indices, t ≤ s → (A ∩ clusters h t.val.down).Nonempty

private theorem inter_transversal {s : Indices} {I : Type*} [Nonempty I] (A : I → Set X)
    (hd : Directed (· ⊇ ·) A) (ha : ∀ i, Transversal h s (A i)) :
    Transversal h s (⋂ i, A i) := by
  refine ⟨isClosed_iInter fun i ↦ (ha i).1, fun t ht ↦ ?_⟩
  let B (i : I) := A i ∩ clusters h t.val.down
  have hb (i) : IsClosed (B i) := (ha i).1.inter (isClosed_clusters _ _)
  have hdir : Directed (· ⊇ ·) B := by
    intro i j
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, inter_subset_inter_left _ hi, inter_subset_inter_left _ hj⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    B hdir (fun i ↦ (ha i).2 t ht) (fun i ↦ (hb i).isCompact) hb
  exact ⟨x, mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1,
    (mem_iInter.mp hx (Classical.arbitrary I)).2⟩

private def MinimalPiece :=
  {p : Indices × Set X // Minimal (Transversal h p.1) p.2}

private instance : Preorder (MinimalPiece h) := inferInstanceAs
  (Preorder {p : Indices × Set X // Minimal (Transversal h p.1) p.2})

private theorem minimize {s : Indices} {A : Set X} (hA : Transversal h s A) :
    ∃ p : MinimalPiece h, p.val.1 = s ∧ p.val.2 ⊆ A := by
  obtain ⟨M, hs, hm⟩ := zorn_superset_nonempty {U : Set X | Transversal h s U}
    (fun c hc hch hn ↦ by
      have : Nonempty c := hn.to_subtype
      have hd : Directed (· ⊇ ·) (Subtype.val : c → Set X) := by
        intro i j
        rcases hch.total i.property j.property with hij | hji
        · exact ⟨i, le_rfl, hij⟩
        exact ⟨j, hji, le_rfl⟩
      exact ⟨_, inter_transversal h _ hd (fun i ↦ hc i.property),
        fun U hu ↦ iInter_subset (fun i : c ↦ i.val) ⟨U, hu⟩⟩) A hA
  exact ⟨⟨(s, M), hm⟩, rfl, hs⟩

private theorem refine_indices (p : MinimalPiece h) (t : Indices) (ht : t ≤ p.val.1) :
    ∃ q ≤ p, q.val.2 ⊆ clusters h t.val.down := by
  have ha : Transversal h t (p.val.2 ∩ clusters h t.val.down) := by
    refine ⟨p.property.1.1.inter (isClosed_clusters _ _), fun s hs ↦ ?_⟩
    obtain ⟨x, hx, hx'⟩ := p.property.1.2 s (hs.trans ht)
    exact ⟨x, ⟨hx, clusters_mono hs hx'⟩, hx'⟩
  obtain ⟨q, hq, hsub⟩ := minimize h ha
  exact ⟨q, ⟨hq.le.trans ht, hsub.trans inter_subset_left⟩, hsub.trans inter_subset_right⟩

private theorem nonempty_pieces : Nonempty (MinimalPiece h) := by
  let s : Indices := ⟨⟨univ⟩, infinite_univ⟩
  have ha : Transversal h s univ :=
    ⟨isClosed_univ, fun t _ ↦ by simpa using clusters_nonempty h t.property⟩
  obtain ⟨p, -⟩ := minimize h ha
  exact ⟨p⟩

private theorem lower_pieces (hPFA : PFA) {I : Type} [Nonempty I] (hi : #I ≤ ℵ₁)
    (f : I → MinimalPiece h) (hf : Directed (· ≥ ·) f) : ∃ p, ∀ i, p ≤ f i := by
  obtain ⟨s, hs⟩ := lower_indices hPFA hi (fun i ↦ (f i).val.1) (by
    intro i j
    obtain ⟨k, hk, hk'⟩ := hf i j
    exact ⟨k, hk.1, hk'.1⟩)
  have ha : Transversal h s (⋂ i, (f i).val.2) := by
    refine inter_transversal h _ ?_ fun i ↦ ⟨(f i).property.1.1, fun t ht ↦ ?_⟩
    · intro i j
      obtain ⟨k, hk, hk'⟩ := hf i j
      exact ⟨k, hk.2, hk'.2⟩
    exact (f i).property.1.2 t (ht.trans (hs i))
  obtain ⟨q, hq, hsub⟩ := minimize h ha
  exact ⟨q, fun i ↦ ⟨hq.le.trans (hs i), hsub.trans (iInter_subset _ i)⟩⟩

variable {Y : Type u} [TopologicalSpace Y] {g : X → Y}

private def sequence_pieces (hPFA : PFA) (hg : Continuous g)
    (hn : ∀ x : X, ∀ φ : ℕ → ℕ, StrictMono φ → ¬ Tendsto (g ∘ h ∘ φ) atTop (𝓝 (g x))) :
    Conditions.{u, u} g where
  P := MinimalPiece h
  st p := p.val.2
  isClosed p := p.property.1.1
  nonempty p := (p.property.1.2 _ le_rfl).mono inter_subset_left
  anti := by
    intro p q hp
    exact hp.2
  restrict := by
    rintro p U hU ⟨x, hx, hxU⟩
    have hm : ¬ Transversal h p.val.1 (p.val.2 \ U) := fun h' ↦
      (p.property.2 h' sdiff_subset hx).2 hxU
    have hex : ∃ t ≤ p.val.1, p.val.2 ∩ clusters h t.val.down ⊆ U := by
      by_contra! hh
      refine hm ⟨p.property.1.1.sdiff hU, fun t ht ↦ ?_⟩
      obtain ⟨y, ⟨hy, hy'⟩, hyU⟩ := not_subset.mp (hh t ht)
      exact ⟨y, ⟨hy, hyU⟩, hy'⟩
    obtain ⟨t, ht, hsub⟩ := hex
    obtain ⟨q, hq, hq'⟩ := refine_indices h p t ht
    exact ⟨q, hq, fun y hy ↦ hsub ⟨hq.2 hy, hq' hy⟩⟩
  escape := by
    intro p x _
    let s := p.val.1.val.down
    have hs : s.Infinite := p.val.1.property
    have hex : ∃ U, IsOpen U ∧ g x ∈ U ∧ {n ∈ s | g (h n) ∉ U}.Infinite := by
      by_contra! hall
      refine hn x _ (Nat.nth_strictMono hs) (tendsto_nhds.mpr fun U hu hx ↦ ?_)
      obtain ⟨N, hN⟩ := (hall U hu hx).bddAbove
      filter_upwards [(Nat.nth_strictMono hs).tendsto_atTop.eventually (eventually_gt_atTop N)]
        with i hi
      by_contra hnot
      exact (hN ⟨Nat.nth_mem_of_infinite hs i, hnot⟩).not_gt hi
    obtain ⟨U, hu, hx, hi⟩ := hex
    let t : Indices := ⟨⟨{n ∈ s | g (h n) ∉ U}⟩, hi⟩
    obtain ⟨q, hq, hq'⟩ := refine_indices h p t
      (Set.finite_empty.subset fun _ hn ↦ hn.2 hn.1.1)
    refine ⟨U, hu, hx, q, hq, fun y hy ↦ ?_⟩
    exact clusters_subset_of_isClosed (h := h) (C := t.val.down)
      (hu.isClosed_compl.preimage hg) (Set.finite_empty.subset fun _ hn ↦ hn.2 hn.1.2) (hq' hy)
  lower := lower_pieces h hPFA

/-- Under PFA a continuous map on a compact domain and a sequence there
whose images have no subsequence converging in the image give conditions. -/
theorem conditions_of_no_subsequence (hPFA : PFA) (hg : Continuous g)
    (hn : ∀ x : X, ∀ φ : ℕ → ℕ, StrictMono φ → ¬ Tendsto (g ∘ h ∘ φ) atTop (𝓝 (g x))) :
    ∃ C : Conditions.{u, u} g, Nonempty C.P :=
  ⟨sequence_pieces h hPFA hg hn, nonempty_pieces h⟩

end TopologyByExample.PfaPseudoradial
