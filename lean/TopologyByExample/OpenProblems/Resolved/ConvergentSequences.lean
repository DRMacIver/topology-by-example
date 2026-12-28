/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Expansion
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.ConvergentFreeSequence
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import Mathlib.Topology.NatEmbedding

/-!
# Compacta whose square has disjoint expansions of discrete subspaces

Let `X` be a compact Hausdorff space such that the points of every discrete subspace of `X × X` have
pairwise disjoint open neighbourhoods.

* `X` is countably tight. Otherwise, by a theorem of I. Juhász and Z. Szentmiklóssy, either there is
  a discrete sequence of length `ω₁` converging to a point `p`, or a closed subspace maps onto the
  Cantor cube of weight `ℵ₁`. In the first case the points `(q, y α)` and `(c n, p)`, where `c` is a
  discrete sequence accumulating at `q`, form a discrete set without a disjoint expansion. In the
  second case some separable subspace contains an uncountable discrete set.
* Under Martin's axiom for `ℵ₁` dense sets the closures of countable subsets of `X` are second
  countable, and if `X` itself is not second countable then it contains an `ω₁`-sequence of points
  each of which is isolated in the closure of the sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ConvergentSequences

open SetTheory CompactHausdorff Expansion

/-- The diagonal embedding of a space in its square. -/
theorem isEmbedding_diag {X : Type*} [TopologicalSpace X] :
    IsEmbedding fun x : X ↦ (x, x) :=
  Function.LeftInverse.isEmbedding (f := Prod.fst) (fun _ ↦ rfl) continuous_fst (by fun_prop)

/-- No closed subspace maps onto the Cantor cube of weight `ℵ₁`. -/
theorem not_surjective_cube {X : Type} [TopologicalSpace X] [CompactSpace X]
    (hX : Expands (X × X)) {Y : Set X} (hY : IsClosed Y) {φ : Y → OmegaOne → Bool}
    (hφ : Continuous φ) (hs : Function.Surjective φ) : False := by
  classical
  have hO : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ : #OmegaOne ≤ #(ℕ → Bool) := by
    rw [hO]
    simpa using aleph_one_le_continuum
  have : SeparableSpace (OmegaOne → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (OmegaOne → Bool)
  choose y hy using fun n ↦ hs (d n)
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  let K : Set Y := closure (range y)
  have hK (f : OmegaOne → Bool) : ∃ x : K, φ x = f := by
    have hc : IsClosed (φ '' K) := (isClosed_closure.isCompact.image hφ).isClosed
    have hr : range d ⊆ φ '' K := by
      rintro _ ⟨n, rfl⟩
      exact ⟨y n, subset_closure ⟨n, rfl⟩, hy n⟩
    obtain ⟨x, hx, h⟩ := closure_minimal hr hc (hd f)
    exact ⟨⟨x, hx⟩, h⟩
  choose t ht using fun α : OmegaOne ↦ hK fun β ↦ decide (β = α)
  have : SeparableSpace K :=
    separableSpace_coe_of_subset_closure (countable_range y) subset_closure Subset.rfl
  have hEK : Expands K := hX.of_isEmbedding
    (isEmbedding_diag.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
  have := hEK.countableSpread
  have key (α β : OmegaOne) (h : φ (t β) α = true) : β = α := by
    rw [ht β] at h
    exact (of_decide_eq_true h).symm
  have hd : IsDiscrete (range t) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨α, rfl⟩
    refine ⟨{x : K | φ x α = true}, ?_, ?_⟩
    · exact (isOpen_discrete {true}).preimage
        ((continuous_apply α).comp (hφ.comp continuous_subtypeVal))
    · ext x
      constructor
      · rintro ⟨hx, β, rfl⟩
        rw [key α β hx]
        rfl
      · rintro rfl
        refine ⟨?_, α, rfl⟩
        change φ (t α) α = true
        rw [ht α]
        simp
  have hinj : Function.Injective t := fun α β h ↦ key β α (by
    rw [h, ht β]
    simp)
  have hr : Countable (range t) := (CountableSpread.out _ hd).to_subtype
  exact not_countable (rangeFactorization_injective.2 hinj).countable

/-- No discrete `ω₁`-sequence converges. -/
theorem not_tendsto {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hX : Expands (X × X)) {y : OmegaOne → X} {p : X}
    (hy : ∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α)))
    (hp : Tendsto y atTop (𝓝 p)) : False := by
  have hsep (α β : OmegaOne) (h : β < α) : y β ≠ y α := fun he ↦
    disjoint_left.1 (hy α) (subset_closure ⟨β, h, rfl⟩) (he ▸ subset_closure ⟨α, self_mem_Ici, rfl⟩)
  have hinj : Function.Injective y := by
    intro α β h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact hsep β α hlt h
    · exact hsep α β hlt h.symm
  have : Infinite X := Infinite.of_injective y hinj
  obtain ⟨c, hc⟩ := exists_topology_isEmbedding_nat X
  obtain ⟨q, hq⟩ : ∃ q, AccPt q (𝓟 (range c)) :=
    (infinite_range_of_injective hc.injective).exists_accPt_principal
  have hO (n : ℕ) : ∃ O : Set X, IsOpen O ∧ c n ∈ O ∧ ∀ m, c m ∈ O → m = n := by
    obtain ⟨O, hO, h⟩ := hc.isInducing.isOpen_iff.1 (isOpen_discrete {n})
    refine ⟨O, hO, ?_, fun m hm ↦ ?_⟩
    · have : n ∈ c ⁻¹' O := h ▸ mem_singleton n
      exact this
    · have : m ∈ c ⁻¹' O := hm
      rwa [h] at this
  choose O hO hcO hOc using hO
  have hqc (n : ℕ) : c n ≠ q := by
    rintro rfl
    obtain ⟨_, ⟨hx, m, rfl⟩, hne⟩ := accPt_iff_nhds.1 hq _ ((hO n).mem_nhds (hcO n))
    exact hne (congrArg c (hOc n m hx))
  have hU (α : OmegaOne) : ∃ U : Set X, IsOpen U ∧ y α ∈ U ∧ ∀ β, y β ∈ U → β = α := by
    refine ⟨(closure (y '' Iio α) ∪ closure (y '' Ici (Order.succ α)))ᶜ,
      (isClosed_closure.union isClosed_closure).isOpen_compl, ?_, fun β hβ ↦ ?_⟩
    · rintro (h | h)
      · exact disjoint_left.1 (hy α) h (subset_closure ⟨α, self_mem_Ici, rfl⟩)
      · exact disjoint_left.1 (hy (Order.succ α))
          (subset_closure ⟨α, Order.lt_succ α, rfl⟩) h
    · by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · exact hβ (Or.inl (subset_closure ⟨β, hlt, rfl⟩))
      · exact hβ (Or.inr (subset_closure ⟨β, Order.succ_le_of_lt hlt, rfl⟩))
  choose U hU hyU hUy using hU
  let T : Set OmegaOne := {α | y α ≠ p}
  let E : Set (X × X) := (fun α ↦ (q, y α)) '' T ∪ range fun n ↦ (c n, p)
  have hE : IsDiscrete E := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ (⟨α, hα, rfl⟩ | ⟨n, rfl⟩)
    · refine ⟨Set.univ ×ˢ (U α \ {p}), isOpen_univ.prod ((hU α).sdiff isClosed_singleton), ?_⟩
      ext z
      constructor
      · rintro ⟨hz, ⟨β, hβ, rfl⟩ | ⟨n, rfl⟩⟩
        · rw [hUy α β hz.2.1]
          rfl
        · exact (hz.2.2 rfl).elim
      · rintro rfl
        exact ⟨⟨mem_univ _, hyU α, hα⟩, Or.inl ⟨α, hα, rfl⟩⟩
    · refine ⟨(O n \ {q}) ×ˢ Set.univ, ((hO n).sdiff isClosed_singleton).prod isOpen_univ, ?_⟩
      ext z
      constructor
      · rintro ⟨hz, ⟨β, hβ, rfl⟩ | ⟨m, rfl⟩⟩
        · exact (hz.1.2 rfl).elim
        · rw [hOc n m hz.1.1]
          rfl
      · rintro rfl
        exact ⟨⟨⟨hcO n, hqc n⟩, mem_univ _⟩, Or.inr ⟨n, rfl⟩⟩
  obtain ⟨G, hG, hd⟩ := hX E hE
  have hW (n : ℕ) : ∃ β, ∀ α, β ≤ α → (c n, y α) ∈ G (c n, p) := by
    have h := hG (c n, p) (Or.inr ⟨n, rfl⟩)
    have h' : {x | (c n, x) ∈ G (c n, p)} ∈ 𝓝 p :=
      (h.1.preimage (by fun_prop : Continuous fun x ↦ (c n, x))).mem_nhds h.2
    exact eventually_atTop.1 (hp h')
  choose b hb using hW
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨α, hα, hαp⟩ : ∃ α, β ≤ α ∧ y α ≠ p := by
    by_cases h : y β = p
    · obtain ⟨α, hα⟩ := exists_gt β
      exact ⟨α, hα.le, fun h' ↦ hα.ne (hinj (h.trans h'.symm))⟩
    · exact ⟨β, le_rfl, h⟩
  have hαE : (q, y α) ∈ E := Or.inl ⟨α, hαp, rfl⟩
  have h := hG (q, y α) hαE
  have h' : {x | (x, y α) ∈ G (q, y α)} ∈ 𝓝 q :=
    (h.1.preimage (by fun_prop : Continuous fun x ↦ (x, y α))).mem_nhds h.2
  obtain ⟨_, ⟨hx, n, rfl⟩, -⟩ := accPt_iff_nhds.1 hq _ h'
  exact disjoint_left.1 (hd _ hαE (c n, p) (Or.inr ⟨n, rfl⟩) fun h ↦
    hqc n (congrArg Prod.fst h).symm) hx (hb n α ((hβ ⟨n, rfl⟩).trans hα))

/-- A compact Hausdorff space whose square has disjoint expansions is countably tight. -/
theorem countablyTightSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hX : Expands (X × X)) : CountablyTightSpace X := by
  by_contra hn
  by_cases h : ∃ Y : Set X, IsClosed Y ∧
      ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ
  · obtain ⟨Y, hY, φ, hφ, hs⟩ := h
    exact not_surjective_cube hX hY hφ hs
  · obtain ⟨y, p, hy, hp⟩ :=
      ConvergentFreeSequence.exists_tendsto_freeSequence_of_not_countablyTight hn h
    exact not_tendsto hX hy hp

/-- Under Martin's axiom the closures of countable sets are second countable. -/
theorem secondCountable_closure (hMA : MartinsAxiomKappa ℵ₁) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : Expands (X × X)) {A : Set X} (hA : A.Countable) :
    SecondCountableTopology (closure A) := by
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have : SeparableSpace (closure A) :=
    separableSpace_coe_of_subset_closure hA subset_closure Subset.rfl
  exact secondCountable_of_expands hMA
    (hX.of_isEmbedding (IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal))

/-- Under Martin's axiom, a space with the expansion property for its square that is not second
countable has an uncountable family of disjoint nonempty open sets. -/
theorem exists_disjoint_sequence (hMA : MartinsAxiomKappa ℵ₁) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : Expands (X × X)) (hn : ¬SecondCountableTopology X) :
    ∃ (y : OmegaOne → X) (O : OmegaOne → Set X), (∀ α, IsOpen (O α) ∧ y α ∈ O α) ∧
      ∀ α β, α ≠ β → Disjoint (O α) (O β) := by
  have := countablyTightSpace hX
  have hs : ¬SeparableSpace X := fun _ ↦ hn (secondCountable_of_expands hMA hX)
  obtain ⟨S, hS, hd, hc⟩ : ∃ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) ∧
      S.PairwiseDisjoint id ∧ ¬S.Countable := by
    by_contra! h
    exact hs (maAlephOne_compact_t2_ccc_countablyTight_separable h hMA)
  have hO : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨f⟩ : #OmegaOne ≤ #S := by
    rw [hO, ← succ_aleph0, Order.succ_le_iff]
    exact not_le.1 fun h ↦ hc (le_aleph0_iff_set_countable.1 h)
  choose y hy using fun α ↦ (hS _ (f α).property).2
  exact ⟨y, fun α ↦ f α, fun α ↦ ⟨(hS _ (f α).property).1, hy α⟩, fun α β hne ↦
    hd (f α).property (f β).property fun h ↦ hne (f.injective (Subtype.ext h))⟩

end TopologyByExample.OpenProblems.Resolved.ConvergentSequences
