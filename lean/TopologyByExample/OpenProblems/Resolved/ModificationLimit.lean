/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModificationTower
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Decomposition
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic

/-!
# Limits of towers of modifications

Let countably many compacta be given which are absolute neighbourhood extensors, connected, of
dimension at most two, and absolute extensors for compacta of dimension at most one. Over every
compactum `D` of dimension at most two there is a compactum `X` of dimension at most two for which
all these spaces are absolute extensors. A map of a closed subset of `D` which extends over `X` to
an absolute neighbourhood extensor extends over a finite stage, that is, over a compactum which
maps onto `D` with connected fibres and is acyclic for local cocycles when `D` and the given spaces
are.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open TopologyByExample.OpenProblems.QagtPartQ1 Cocycle NbhdExtensor

section

variable {D : Type} {P : ℕ → Type} [TopologicalSpace D] [∀ n, TopologicalSpace (P n)]
  [CompactSpace D] [MetrizableSpace D] [∀ n, CompactSpace (P n)] [∀ n, MetrizableSpace (P n)]
  {o : ∀ n, P n} {B : ℕ → Set (Amb D P)} {f : ∀ n, Amb D P → P n}

/-- The limit of a tower has dimension at most two. -/
theorem Tower.small_limit (T : Tower o B f) : SmallInductiveDimLe 2 T.limit := by
  have : CompactSpace T.limit := isCompact_iff_compactSpace.1 T.isClosed_limit.isCompact
  have hS : ∀ n, CompactSpace (T.S n) := fun n ↦
    isCompact_iff_compactSpace.1 (T.stage n).isClosed.isCompact
  refine Decomposition.coveringDimLe_iff_small.1 (DimBasic.coveringDimLe_iff.2 ?_)
  intro m U hU hUc
  -- a finite stage separates enough points
  obtain ⟨K, hKc, hK, hKU⟩ := exists_iUnion_eq_closed_subset hU (fun _ ↦ toFinite _) hUc
  choose U' hU' hUU' using fun i ↦ isOpen_induced_iff.1 (hU i)
  have hK' : ∀ i, IsClosed (Subtype.val '' K i) := fun i ↦
    T.isClosed_limit.isClosedEmbedding_subtypeVal.isClosedMap _ (hK i)
  obtain ⟨N, hN⟩ := exists_index (D := D) (P := P)
    (W := ⋂ i, {p | p.1 ∉ Subtype.val '' K i} ∪ {p | p.2 ∈ U' i})
    (isOpen_iInter_of_finite fun i ↦ ((hK' i).isOpen_compl.preimage continuous_fst).union
      ((hU' i).preimage continuous_snd)) fun h ↦ mem_iInter.2 fun i ↦ by
      by_cases hh : h ∈ Subtype.val '' K i
      · obtain ⟨x, hx, rfl⟩ := hh
        have : x ∈ Subtype.val ⁻¹' U' i := by rw [hUU']; exact hKU i hx
        exact Or.inr this
      · exact Or.inl hh
  have h2 : TopologyByExample.CoveringDimLe (T.S N) 2 :=
    DimBasic.coveringDimLe_iff.1 (Decomposition.coveringDimLe_iff_small.2 (T.stage N).small)
  let p : T.limit → T.S N := fun x ↦ ⟨cut o N x.val, x.property N⟩
  have hp : Continuous p := ((continuous_cut o N).comp continuous_subtypeVal).subtype_mk _
  let V : Fin m → Set (T.S N) := fun i ↦ (p '' (U i)ᶜ)ᶜ
  have hV : ∀ i, IsOpen (V i) := fun i ↦ (hp.isClosedMap _ (hU i).isClosed_compl).isOpen_compl
  rcases isEmpty_or_nonempty T.limit with he | ⟨⟨x₀⟩⟩
  · exact ⟨U, hU, fun _ ↦ Subset.rfl, hUc, fun x ↦ isEmptyElim x⟩
  have hVc : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ range p
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hKc ▸ mem_univ x)
      refine mem_iUnion.2 ⟨i, ?_⟩
      rintro ⟨x', hx', hxx⟩
      have h1 : cut o N x'.val = cut o N x.val := congrArg Subtype.val hxx
      have h3 := mem_iInter.1 (hN x.val x'.val (congrArg Prod.fst h1).symm fun k hk ↦ by
        have := congrFun (congrArg Prod.snd h1) k
        simp only [cut, hk, ite_true] at this
        exact this.symm) i
      refine hx' ?_
      rw [← hUU' i]
      exact h3.resolve_left fun h ↦ h ⟨x, hi, rfl⟩
    · obtain ⟨i, -⟩ := mem_iUnion.1 (hUc ▸ mem_univ x₀)
      exact mem_iUnion.2 ⟨i, fun ⟨x, _, hx⟩ ↦ hy ⟨x, hx⟩⟩
  obtain ⟨W, hW, hWV, hWc, hWn⟩ := h2 m V hV hVc
  refine ⟨fun i ↦ p ⁻¹' W i, fun i ↦ (hW i).preimage hp, fun i x hx ↦ ?_, ?_, fun x ↦ hWn (p x)⟩
  · by_contra h
    exact hWV i hx ⟨x, h, rfl⟩
  · rw [← preimage_iUnion, hWc, preimage_univ]

end

/-- Compacta of dimension at most two over a given one for which countably many given compacta are
absolute extensors. -/
theorem exists_compactum {D κ : Type} [TopologicalSpace D] [CompactSpace D] [MetrizableSpace D]
    [Countable κ] [Nonempty κ] {L : κ → Type} [∀ i, MetricSpace (L i)] [∀ i, CompactSpace (L i)]
    (hL : ∀ i, IsFibre (L i)) (hD : SmallInductiveDimLe 2 D) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X) (_ : MetrizableSpace X)
      (π : X → D), SmallInductiveDimLe 2 X ∧ Continuous π ∧ (∀ i, IsAbsExtensor X (L i)) ∧
      ∀ (A : Type) [AddCommGroup A], Acyclic A D → (∀ i, Acyclic A (L i)) →
        ∀ (Q : Type) [TopologicalSpace Q] (Γ : Set D) (h : D → Q), NbhdExt Q → IsClosed Γ →
          ContinuousOn h Γ → ∀ G : X → Q, Continuous G → (∀ x, π x ∈ Γ → G x = h (π x)) →
          ∃ (Y : Type) (_ : TopologicalSpace Y) (ρ : Y → D) (G' : Y → Q), Continuous ρ ∧
            IsClosedMap ρ ∧ (∀ d, IsConnected (ρ ⁻¹' {d})) ∧ Acyclic A Y ∧ Continuous G' ∧
            ∀ y, ρ y ∈ Γ → G' y = h (ρ y) := by
  classical
  have hne : ∀ i, Nonempty (L i) := fun i ↦ (hL i).connected.toNonempty
  -- the schedule of the partial maps
  obtain ⟨e, he⟩ := exists_surjective_nat ((κ × ℕ) × ℕ)
  let c : ℕ → κ := fun n ↦ (e n).1.1
  let t : ℕ → ℕ := fun n ↦ (e n).1.2
  have hct : ∀ i k N, ∃ n ≥ N, c n = i ∧ t n = k := by
    intro i k N
    by_contra! hcon
    have hinj : Function.Injective fun j : ℕ ↦ (((i, k), j) : (κ × ℕ) × ℕ) := fun a b h ↦
      congrArg Prod.snd h
    refine (infinite_range_of_injective hinj) (((finite_lt_nat N).image e).subset ?_)
    rintro _ ⟨j, rfl⟩
    obtain ⟨n, hn⟩ := he ((i, k), j)
    refine ⟨n, ?_, hn⟩
    by_contra hnN
    exact hcon n (not_lt.1 hnN) (by simp [c, hn]) (by simp [t, hn])
  let P : ℕ → Type := fun n ↦ L (c n)
  let H := Amb D P
  choose K V ψ hK hV hKV hψ happ using fun i ↦
    exists_countable_family (hL i).nbhdExt H
  choose K' hK' hKK' hK'V using fun i k ↦
    normal_exists_closure_subset (hK i k) (hV i k) (hKV i k)
  let o : ∀ n, P n := fun n ↦ (hne (c n)).some
  let B : ℕ → Set H := fun n ↦ closure (K' (c n) (t n))
  let f : ∀ n, H → P n := fun n ↦ ψ (c n) (t n)
  obtain ⟨T⟩ := exists_tower (P := P) hD (fun n ↦ hL (c n)) o (B := B)
    (fun n ↦ isClosed_closure) (f := f) fun n ↦ (hψ _ _).mono (hK'V _ _)
  have : CompactSpace T.limit := isCompact_iff_compactSpace.1 T.isClosed_limit.isCompact
  refine ⟨T.limit, inferInstance, inferInstance, inferInstance, fun x ↦ x.val.1, T.small_limit,
    by fun_prop, fun i ↦ ?_, ?_⟩
  · obtain ⟨δ, hδ, hclose⟩ := exists_extension_of_close (hL i).nbhdExt
    intro F hF φ hφ
    let φ' : H → L i := fun h ↦ if hh : ∃ x : F, x.val.val = h then φ hh.choose else (hne i).some
    have hφ' : ∀ x : F, φ' x.val.val = φ x := by
      intro x
      have hh : ∃ y : F, y.val.val = x.val.val := ⟨x, rfl⟩
      simp only [φ', hh, dite_true]
      exact congrArg φ (Subtype.ext (Subtype.ext hh.choose_spec))
    have hj : IsClosedEmbedding fun x : F ↦ x.val.val :=
      T.isClosed_limit.isClosedEmbedding_subtypeVal.comp hF.isClosedEmbedding_subtypeVal
    have hφ'c : ContinuousOn φ' (range fun x : F ↦ x.val.val) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hφ.comp hj.isEmbedding.toHomeomorph.symm.continuous using 1
      ext ⟨_, x, rfl⟩
      refine (hφ' x).trans (congrArg φ ?_)
      exact ((Homeomorph.symm_apply_eq _).2 rfl).symm
    obtain ⟨k, hk, hkφ⟩ := happ i _ φ' hj.isClosed_range hφ'c (δ / 2) (half_pos hδ)
    -- the values at truncated points
    obtain ⟨N, hN⟩ := exists_index (D := D) (P := P)
      (W := {p | p.1 ∉ range fun x : F ↦ x.val.val} ∪ ((K' i k ×ˢ K' i k) ∩
        {p | dist (ψ i k p.1) (ψ i k p.2) < δ / 2}))
      ((hj.isClosed_range.isOpen_compl.preimage continuous_fst).union (by
        have h1 : ContinuousOn (fun p : H × H ↦ (ψ i k p.1, ψ i k p.2)) (K' i k ×ˢ K' i k) := by
          have h2 := (hψ i k).mono (subset_closure.trans (hK'V i k))
          exact (h2.comp (t := K' i k) continuousOn_fst fun p hp ↦ (mem_prod.1 hp).1).prodMk
            (h2.comp (t := K' i k) continuousOn_snd fun p hp ↦ (mem_prod.1 hp).2)
        exact h1.isOpen_inter_preimage ((hK' i k).prod (hK' i k))
          (isOpen_lt continuous_dist continuous_const))) fun h ↦ by
        by_cases hh : h ∈ range fun x : F ↦ x.val.val
        · have := hKK' i k (hk hh)
          exact Or.inr ⟨⟨this, this⟩, by simpa using half_pos hδ⟩
        · exact Or.inl hh
    obtain ⟨n, hn, rfl, rfl⟩ := hct i k N
    obtain ⟨g, hg, hgφ⟩ := hclose T.limit F (fun x ↦ φ' x.val) (fun x ↦ x.val.2 n) hF
      (hφ'c.comp continuous_subtypeVal.continuousOn fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
      (by fun_prop) fun x hx ↦ by
        have h1 := (hN x.val (cut o n x.val) rfl fun k hk ↦ by
          simp [cut, hk.trans_le hn]).resolve_left fun h ↦ h ⟨⟨x, hx⟩, rfl⟩
        have h2 := T.value_limit x.property n (subset_closure h1.1.2)
        have h3 := hkφ x.val ⟨⟨x, hx⟩, rfl⟩
        have h4 : dist (ψ (c n) (t n) x.val) (ψ (c n) (t n) (cut o n x.val)) < δ / 2 := h1.2
        rw [h2]
        have := dist_triangle (φ' x.val) (ψ (c n) (t n) x.val)
          (ψ (c n) (t n) (cut o n x.val))
        change dist (φ' x.val) (ψ (c n) (t n) (cut o n x.val)) < δ
        linarith
    exact ⟨g, hg, fun x ↦ (hgφ x.property).trans (hφ' x)⟩
  · intro A _ hAD hAL Q _ Γ h hQ hΓ hh G hG hGh
    let g : H → Q := fun z ↦ if hz : z ∈ T.limit then G ⟨z, hz⟩ else h z.1
    have hgl : ∀ x : T.limit, g x.val = G x := fun x ↦ by
      simp only [g, x.property, dite_true]
    have hgΓ : ∀ z : H, z.1 ∈ Γ → g z = h z.1 := fun z hz ↦ by
      by_cases hz' : z ∈ T.limit
      · exact (hgl ⟨z, hz'⟩).trans (hGh ⟨z, hz'⟩ hz)
      · simp only [g, hz', dite_false]
    have hc1 : ContinuousOn g T.limit := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hG using 1
      exact funext hgl
    have hc2 : ContinuousOn g (Prod.fst ⁻¹' Γ) :=
      (hh.comp continuous_fst.continuousOn fun _ hz ↦ hz).congr hgΓ
    obtain ⟨O, g', hO, hOsub, hg', hgg'⟩ := hQ H (T.limit ∪ Prod.fst ⁻¹' Γ) g
      (T.isClosed_limit.union (hΓ.preimage continuous_fst))
      (hc1.union_of_isClosed hc2 T.isClosed_limit (hΓ.preimage continuous_fst))
    obtain ⟨n, hn⟩ := T.exists_stage_subset hO (subset_union_left.trans hOsub)
    have : CompactSpace (T.S n) := isCompact_iff_compactSpace.1 (T.stage n).isClosed.isCompact
    refine ⟨T.S n, inferInstance, T.base n, fun y ↦ g' y.val, T.continuous_base n,
      (T.continuous_base n).isClosedMap, T.isConnected_base n,
      T.acyclic_stage hAD (fun n ↦ hAL (c n)) n, ?_, fun y hy ↦ ?_⟩
    · exact hg'.comp_continuous continuous_subtypeVal fun y ↦ hn y.property
    · exact (hgg' (Or.inr hy)).trans (hgΓ _ hy)

end TopologyByExample.OpenProblems.Resolved.Modification
