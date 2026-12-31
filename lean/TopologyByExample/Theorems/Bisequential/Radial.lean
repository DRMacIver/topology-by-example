/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Trace
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PseudoradialSequences
import all TopologyByExample.Theorems.PseudoradialSequences
import all TopologyByExample.Theorems.Bisequential.Local
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.FrechetAlpha
import TopologyByExample.Theorems.CompactTraceSelection

/-!
# Compact sets and countable intersections in radial α₄ spaces

Under the Proper Forcing Axiom every compact set in a radial α₄ k-Menger space
has a compact enlargement all of whose Gδ supersets are neighbourhoods of the
original set. First use bisequentiality of compact traces to obtain compact
bounds near a compact set on any fixed countable sample. A second application
of the ultrafilter tests produces a single compact bound for all samples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Bisequential

universe u

open CoverGames SetTheory

variable {X : Type u} [TopologicalSpace X]

private theorem countable_frechet [RadialSpace X] (D : Set X) (hd : D.Countable) :
    FrechetUrysohnSpace D := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out _ _ (closure_subtype.mp hx)
  have hsd : S ⊆ D := hs.trans (image_subset_iff.mpr fun y _ ↦ y.property)
  have := (hd.mono hsd).to_subtype
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter S)
  refine ⟨fun n ↦ ⟨(u n).val, hsd (u n).property⟩, fun n ↦ ?_, ?_⟩
  · obtain ⟨y, hy, he⟩ := hs (u n).property
    have hyx : y = (⟨(u n).val, hsd (u n).property⟩ : D) := Subtype.ext he
    exact Eq.mp (congrArg (fun z ↦ z ∈ A) hyx) hy
  rw [nhds_subtype_eq_comap, tendsto_comap_iff]
  exact ht.comp hu

private theorem compact_hits_descending [RadialSpace X] [Alpha.Space .four X]
    (x : X) {D : Set X} (hd : D.Countable) (S : ℕ → Set X)
    (hs : ∀ n, S n ⊆ D) (hm : Antitone S) (hx : ∀ n, x ∈ closure (S n)) :
    ∃ L : Set X, IsCompact L ∧ ∀ n, (S n ∩ L).Nonempty := by
  let T := insert x D
  let y : T := ⟨x, mem_insert _ _⟩
  have := countable_frechet T (hd.insert x)
  have : Alpha.Space .four T := Alpha.of_embedding IsEmbedding.subtypeVal
  let A (n : ℕ) := (Subtype.val : T → X) ⁻¹' S n
  have ha (n) : y ∈ closure (A n) := by
    apply closure_subtype.mpr
    refine closure_mono ?_ (hx n)
    exact fun z hz ↦ ⟨⟨z, Or.inr (hs n hz)⟩, hz, rfl⟩
  obtain ⟨u, hu, ht⟩ := StronglyFrechetUrysohn.of_alphaFour A y
    (fun _ _ h ↦ preimage_mono (hm h)) ha
  have h : Tendsto (Subtype.val ∘ u) atTop (𝓝 x) :=
    continuous_subtypeVal.continuousAt.tendsto.comp ht
  exact ⟨_, h.isCompact_insert_range, fun n ↦
    ⟨_, hu n, mem_insert_of_mem _ (mem_range_self n)⟩⟩

private theorem bound_on_countable [RadialSpace X] [Alpha.Space .four X] (hp : PFAFor.{u})
    (h : Wins .compact .fin .sequence X) {K : Set X} (hk : IsCompact K)
    (D : Set X) (hd : D.Countable) :
    ∃ L : Set X, IsCompact L ∧ ∃ U ∈ 𝓝ˢ K, D ∩ U ⊆ L := by
  by_contra hn
  have hn' (L : Set X) (hl : IsCompact L) : L ∉ 𝓝ˢ K ⊓ 𝓟 D := by
    intro hm
    exact hn ⟨L, hl, _, mem_inf_principal.mp hm, fun _ hx ↦ hx.2 hx.1⟩
  obtain ⟨q, hq, hc⟩ := ultrafilter _ hn'
  obtain ⟨S, hs, hd', hm, hdis⟩ := trace hp h q hc D hd
    ((hq.trans inf_le_right) (mem_principal_self D))
  have hcl (n) : (K ∩ closure (S n)).Nonempty := by
    by_contra hn'
    have hks : K ⊆ (closure (S n))ᶜ := fun _ hz hz' ↦ hn' ⟨_, hz, hz'⟩
    obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem
      ((hq.trans inf_le_left) (isClosed_closure.isOpen_compl.mem_nhdsSet.mpr hks))
      (hs n) : (closure (S n))ᶜ ∩ S n ∈ (q : Filter X))
    exact hz (subset_closure hz')
  obtain ⟨x, -, hx⟩ := hk.inter_iInter_nonempty (fun n ↦ closure (S n))
    (fun _ ↦ isClosed_closure) (fun s ↦ by
      obtain ⟨x, hx, hxs⟩ := hcl (s.sup id)
      exact ⟨x, hx, mem_iInter₂.mpr fun i hi ↦
        closure_mono (hm (Finset.le_sup (f := id) hi)) hxs⟩)
  obtain ⟨L, hl, hL⟩ := compact_hits_descending x hd S hd' hm (mem_iInter.mp hx)
  obtain ⟨n, hdis⟩ := hdis L hl
  exact not_disjoint_iff_nonempty_inter.mpr (hL n) hdis

private def samplesNear (K : Set X) : Filter X where
  sets := {U | ∀ D : Set X, D.Countable → ∃ V ∈ 𝓝ˢ K, D ∩ V ⊆ U}
  univ_sets := fun _ _ ↦ ⟨_, univ_mem, subset_univ _⟩
  sets_of_superset := fun h hsub D hd ↦ by
    obtain ⟨V, hv, hV⟩ := h D hd
    exact ⟨V, hv, hV.trans hsub⟩
  inter_sets := fun hu hw D hd ↦ by
    obtain ⟨V, hv, hV⟩ := hu D hd
    obtain ⟨W, hw, hW⟩ := hw D hd
    exact ⟨V ∩ W, inter_mem hv hw, fun _ hx ↦
      ⟨hV ⟨hx.1, hx.2.1⟩, hW ⟨hx.1, hx.2.2⟩⟩⟩

private theorem sample_near (h : CountableSubcover .compact X) {K : Set X}
    {q : Ultrafilter X} (hq : (q : Filter X) ≤ samplesNear K)
    (hc : (q : Filter X) ≤ cocompact X) (A : Set X) :
    ∃ D : Set X, D.Countable ∧ (A ∈ q →
      (∀ U ∈ 𝓝ˢ K, (A ∩ D ∩ U).Nonempty) ∧
      ¬∃ L : Set X, IsCompact L ∧ A ∩ D ⊆ L) := by
  by_cases ha : A ∈ q
  · have hs : ∃ S : Set X, S.Countable ∧ ∀ U ∈ 𝓝ˢ K, (A ∩ S ∩ U).Nonempty := by
      by_contra! hn
      have hm : Aᶜ ∈ samplesNear K := by
        intro S hd
        obtain ⟨U, hu, hU⟩ := hn S hd
        refine ⟨U, hu, fun x hx h ↦ ?_⟩
        exact (show (A ∩ S ∩ U).Nonempty from ⟨x, ⟨h, hx.1⟩, hx.2⟩).ne_empty hU
      obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem
        (inter_mem ha (hq hm) : A ∩ Aᶜ ∈ (q : Filter X))
      exact hx' hx
    obtain ⟨S, hd, hS⟩ := hs
    have hseq : ∃ f : ℕ → X, (∀ n, f n ∈ A) ∧
        ¬∃ L : Set X, IsCompact L ∧ range f ⊆ L := by
      by_contra! ht
      obtain ⟨L, hl, hL⟩ := compact_of_sequence_bounds h
        (B := A) fun f hf ↦ by simpa using ht f hf
      obtain ⟨x, hx, hm⟩ := Filter.nonempty_of_mem
        (inter_mem ha (hc hl.compl_mem_cocompact) : A ∩ Lᶜ ∈ (q : Filter X))
      exact hm (hL hx)
    obtain ⟨f, hf, hm⟩ := hseq
    refine ⟨S ∪ range f, hd.union (countable_range _), fun _ ↦ ⟨fun U hu ↦ ?_, ?_⟩⟩
    · obtain ⟨x, ⟨hx, hx'⟩, hxU⟩ := hS U hu
      exact ⟨x, ⟨hx, Or.inl hx'⟩, hxU⟩
    rintro ⟨L, hl, hL⟩
    exact hm ⟨_, hl, (subset_inter (range_subset_iff.mpr hf) subset_union_right).trans hL⟩
  exact ⟨∅, countable_empty, fun h ↦ (ha h).elim⟩

private theorem compact_samples [RadialSpace X] [Alpha.Space .four X] (hp : PFAFor.{u})
    (h : Wins .compact .fin .sequence X) {K : Set X} (hk : IsCompact K) :
    ∃ L : Set X, IsCompact L ∧ L ∈ samplesNear K := by
  by_contra hn
  obtain ⟨q, hq, hc⟩ := ultrafilter (samplesNear K) fun L hl he ↦ hn ⟨L, hl, he⟩
  choose pick hd hm using sample_near h.countable hq hc
  refine impossible hp h.countable q pick ?_
    (open_tests h q pick fun A ha ↦ (hm A ha).2) hd
  intro F hf hs
  obtain ⟨L, hl, U, hu, hL⟩ := bound_on_countable hp h hk _
    (hf.biUnion fun A _ ↦ hd A)
  refine ⟨L, hl, fun A ha ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := (hm A (hs ha)).1 U hu
  exact ⟨x, hL ⟨mem_iUnion₂.mpr ⟨A, ha, hx.2⟩, hx'⟩, hx⟩

/-- In a radial α₄ k-Menger space under PFA each compact set has a compact
enlargement whose Gδ supersets are all neighbourhoods of the original set. -/
theorem compactEnlargement [RadialSpace X] [Alpha.Space .four X] (hp : PFAFor.{u})
    (h : Wins .compact .fin .sequence X) {K : Set X} (hk : IsCompact K) :
    ∃ L : Set X, IsCompact L ∧ K ⊆ L ∧
      (∀ D : Set X, D.Countable → ∃ V ∈ 𝓝ˢ K, D ∩ V ⊆ L) ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) →
      (∀ n, L ⊆ U n) → K ⊆ interior (⋂ n, U n) := by
  obtain ⟨L, hl, hL⟩ := compact_samples hp h hk
  refine ⟨K ∪ L, hk.union hl, subset_union_left, ?_, fun U ho hU x hx ↦ ?_⟩
  · intro D hd
    obtain ⟨V, hv, hV⟩ := hL D hd
    exact ⟨V, hv, hV.trans subset_union_right⟩
  by_contra hn
  have hc : x ∈ closure (⋂ n, U n)ᶜ := by rwa [closure_compl]
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out _ _ hc
  choose b hb using fun n ↦
    eventually_atTop.mp (ht ((ho n).mem_nhds (hU n (Or.inl hx))))
  have hco (i : S) : ∃ n, i < b n := by
    by_contra! hn
    exact hs i.property (mem_iInter.mpr fun n ↦ hb n i (hn n))
  obtain ⟨s, -, htop⟩ := SequenceLimits.strictCofinal hco
  obtain ⟨V, hv, hV⟩ := hL _ (countable_range fun n ↦ (s n).val)
  have he : ∀ᶠ n in (atTop : Filter ℕ), (s n).val ∈ V :=
    (ht.comp htop) (mem_nhdsSet_iff_forall.mp hv x hx)
  obtain ⟨n, hn⟩ := he.exists
  have hy : (s n).val ∈ L := hV ⟨mem_range_self n, hn⟩
  exact hs (s n).property (mem_iInter.mpr fun i ↦ hU i (Or.inr hy))

end TopologyByExample.Bisequential
