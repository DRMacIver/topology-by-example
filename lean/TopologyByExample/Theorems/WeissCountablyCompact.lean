/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Axioms.PseudoIntersectionAlephOne
public import TopologyByExample.Spaces.OmegaOne

/-!
# Weiss's theorem: countably compact perfect regular spaces are compact under `𝔭 > ℵ₁`

If every family of at most `ℵ₁` subsets of `ℕ` with the strong finite intersection property has
an infinite pseudo-intersection (that is, `ℵ₁ < 𝔭`), then every countably compact regular space
in which every closed set is a `G_δ` is Lindelöf, and hence compact. Since `MA(ℵ₁)` implies
`ℵ₁ < 𝔭`, under `MA(ℵ₁)` every countably compact perfectly normal space is compact. No `T₁`
assumption is needed: a perfectly normal space is regular.

Weiss states the theorem for `T₁` spaces, assuming that every family of fewer than `2^ℵ₀`
subsets of `ℕ` with the strong finite intersection property has an infinite pseudo-intersection,
together with `2^ℵ₀ > ℵ₁`. The argument below restructures his proof; it uses pseudo-intersections
only of families of size `ℵ₁`, and no separation axiom other than regularity.

## The argument

Suppose such a space `X` is not Lindelöf.

1. There are points `y α` and open sets `V α ∋ y α`, for `α < ω₁`, with `y β ∉ closure (V α)`
   whenever `α < β` (`exists_closure_rightSeparated`; this uses regularity).
2. The open set `⋃ α, V α` is a countable union of closed sets, one of which, `F`, contains
   `y α` for uncountably many `α`, say for `α` in `S`.
3. In a countably compact space whose closed sets are `G_δ`, there is no uncountable family of
   points `z i` with open sets `Q i ∋ z i` such that `Q i` contains no other `z j`
   (`false_of_separated`). It follows that some countable `C ⊆ S` has uncountably many of the
   points `y α` in the closure of `y '' C` (`exists_countable_closure_uncountable`).
4. Enumerate `y '' C` as `d : ℕ → X`. For each finite set `s` of countable ordinals, let `A s` be
   the set of `n` with `d n` outside `⋃ β ∈ s, V β`. If every `A s` is infinite, these `ℵ₁` sets
   have the strong finite intersection property, and a cluster point of `d` along an infinite
   pseudo-intersection lies in `F`, hence in some `V β`, which `d` almost avoids along that
   pseudo-intersection. If some `A s` is finite, the closure of `y '' C` lies in finitely many
   sets `closure (V β)`, which miss `y γ` for all large `γ`. Either way there is a contradiction
   (`false_of_pseudoIntersection`).

## Main results

* `TopologyByExample.lindelofSpace_of_countablyCompact_regular_perfect`: under `ℵ₁ < 𝔭`, a
  countably compact regular space whose closed sets are `G_δ` is Lindelöf.
* `TopologyByExample.compactSpace_of_countablyCompact_regular_perfect`: such a space is compact.
* `TopologyByExample.compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne`: under
  `MA(ℵ₁)`, every countably compact perfectly normal space is compact; with the variants for
  sequentially compact spaces and the Lindelöf and `σ`-compact forms.

## References

* W. Weiss, *Countably compact spaces and Martin's axiom*, Canad. J. Math. 30 (1978), 243–249.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal
open TopologyByExample.SetTheory TopologyByExample.CardinalCharacteristics

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### A closure-right-separated `ω₁`-sequence -/

/-- A space that is not Lindelöf has an `ω₁`-sequence of points `y α` with open sets `U α ∋ y α`
such that `y β ∉ U α` whenever `α < β`. -/
theorem exists_rightSeparated_of_not_lindelofSpace (h : ¬LindelofSpace X) :
    ∃ (y : OmegaOne → X) (U : OmegaOne → Set X), (∀ α, IsOpen (U α)) ∧ (∀ α, y α ∈ U α) ∧
      ∀ α β, α < β → y β ∉ U α := by
  classical
  -- An open cover with no countable subcover.
  obtain ⟨𝒰, h𝒰o, h𝒰cov, hno⟩ : ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
      ∀ 𝒱 ⊆ 𝒰, 𝒱.Countable → ⋃₀ 𝒱 ≠ univ := by
    by_contra! hall
    refine h ⟨isLindelof_of_countable_subcover fun {ι} U hUo _ ↦ ?_⟩
    obtain ⟨𝒱, h𝒱, h𝒱c, h𝒱cov⟩ := hall (range U) (by rintro _ ⟨i, rfl⟩; exact hUo i)
      (eq_univ_of_forall fun x ↦ by simpa using mem_iUnion.1 (‹univ ⊆ ⋃ i, U i› (mem_univ x)))
    choose idx hidx using fun W : 𝒱 ↦ h𝒱 W.property
    have : Countable 𝒱 := h𝒱c.to_subtype
    refine ⟨range idx, countable_range idx, fun x _ ↦ ?_⟩
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 (h𝒱cov ▸ mem_univ x)
    exact mem_iUnion₂.2 ⟨idx ⟨W, hW⟩, mem_range_self _, by rwa [hidx ⟨W, hW⟩]⟩
  -- For each countable subfamily of the cover, a point it misses and a member containing it.
  have key : ∀ 𝒱 : Set (Set X), ∃ p : X × Set X, 𝒱 ⊆ 𝒰 → 𝒱.Countable →
      p.1 ∉ ⋃₀ 𝒱 ∧ p.2 ∈ 𝒰 ∧ p.1 ∈ p.2 := by
    intro 𝒱
    by_cases h𝒱 : 𝒱 ⊆ 𝒰 ∧ 𝒱.Countable
    · obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 (hno 𝒱 h𝒱.1 h𝒱.2)
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (h𝒰cov ▸ mem_univ x)
      exact ⟨(x, U), fun _ _ ↦ ⟨hx, hU, hxU⟩⟩
    · obtain ⟨x⟩ : Nonempty X := by
        by_contra hX
        rw [not_nonempty_iff] at hX
        exact h inferInstance
      exact ⟨(x, univ), fun h1 h2 ↦ (h𝒱 ⟨h1, h2⟩).elim⟩
  choose g hg using key
  let seq : OmegaOne → X × Set X :=
    wellFounded_lt.fix fun α f ↦ g (range fun β : Iio α ↦ (f β.val β.property).2)
  have hseq : ∀ α, seq α = g (range fun β : Iio α ↦ (seq β.val).2) :=
    fun α ↦ wellFounded_lt.fix_eq _ α
  have hcnt : ∀ α, (range fun β : Iio α ↦ (seq β.val).2).Countable := fun α ↦
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    countable_range _
  have hmem : ∀ α, (seq α).2 ∈ 𝒰 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hseq α]
      refine (hg _ ?_ (hcnt α)).2.1
      rintro _ ⟨β, rfl⟩
      exact ih β.val β.property
  have hsub : ∀ α, (range fun β : Iio α ↦ (seq β.val).2) ⊆ 𝒰 := by
    rintro α _ ⟨β, rfl⟩
    exact hmem β
  refine ⟨fun α ↦ (seq α).1, fun α ↦ (seq α).2, fun α ↦ h𝒰o _ (hmem α), fun α ↦ ?_,
    fun α β hαβ hβ ↦ ?_⟩
  · have := (hg _ (hsub α) (hcnt α)).2.2
    rwa [← hseq α] at this
  · have := (hg _ (hsub β) (hcnt β)).1
    rw [← hseq β] at this
    exact this (mem_sUnion.2 ⟨_, ⟨⟨α, hαβ⟩, rfl⟩, hβ⟩)

/-- **A closure-right-separated `ω₁`-sequence.** A regular space that is not Lindelöf has an
`ω₁`-sequence of points `y α` with open sets `V α ∋ y α` such that `y β ∉ closure (V α)` whenever
`α < β`. -/
theorem exists_closure_rightSeparated [RegularSpace X] (h : ¬LindelofSpace X) :
    ∃ (y : OmegaOne → X) (V : OmegaOne → Set X), (∀ α, IsOpen (V α)) ∧ (∀ α, y α ∈ V α) ∧
      ∀ α β, α < β → y β ∉ closure (V α) := by
  obtain ⟨y, U, hU, hyU, hsep⟩ := exists_rightSeparated_of_not_lindelofSpace h
  have hreg : ∀ α, ∃ V : Set X, IsOpen V ∧ y α ∈ V ∧ closure V ⊆ U α := fun α ↦ by
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset ((hU α).mem_nhds (hyU α))
    exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
      (closure_minimal interior_subset htc).trans htU⟩
  choose V hVo hyV hVU using hreg
  exact ⟨y, V, hVo, hyV, fun α β hαβ hβ ↦ hsep α β hαβ (hVU α hβ)⟩

/-! ### No uncountable separated family -/

/-- An injective sequence takes any given value only finitely often. -/
private lemma not_frequently_eq_of_injective {α : Type*} {f : ℕ → α} (hf : f.Injective) (a : α) :
    ¬∃ᶠ k in atTop, f k = a := by
  rw [Nat.frequently_atTop_iff_infinite, not_infinite]
  exact Subsingleton.finite fun i hi j hj ↦ hf (hi.trans hj.symm)

/-- **No uncountable separated family.** In a countably compact space whose closed sets are
`G_δ`, there is no uncountable family of points `z i` with open sets `Q i ∋ z i` such that each
`Q i` contains no `z j` with `j ≠ i`. -/
theorem false_of_separated [CountablyCompactSpace X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s) {ι : Type*} [Uncountable ι]
    (z : ι → X) (Q : ι → Set X) (hQ : ∀ i, IsOpen (Q i)) (hzQ : ∀ i, z i ∈ Q i)
    (hsep : ∀ i j, z j ∈ Q i → j = i) : False := by
  -- `⋃ Q i` is open, hence a countable union of closed sets `(G n)ᶜ`.
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hQ).isClosed_compl)
  have hW : (⋃ i, Q i) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  obtain ⟨n, hn⟩ : ∃ n, {i | z i ∈ (G n)ᶜ}.Infinite := by
    by_contra! hfin
    refine not_countable_univ (α := ι) ?_
    refine (countable_iUnion fun n ↦ (hfin n).countable).mono fun i _ ↦ ?_
    have : z i ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨i, hzQ i⟩
    simpa using this
  let e := hn.natEmbedding
  obtain ⟨x, hxG, hx⟩ := (hGo n).isClosed_compl.isCountablyCompact.seq_clusterPt
    (fun k ↦ z (e k)) (Eventually.of_forall fun k ↦ (e k).property)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hW ▸ mem_iUnion.2 ⟨n, hxG⟩ : x ∈ ⋃ i, Q i)
  have hfr := mapClusterPt_iff_frequently.1 hx _ ((hQ i).mem_nhds hi)
  refine not_frequently_eq_of_injective (f := fun k ↦ (e k : ι))
    (Subtype.val_injective.comp e.injective) i (hfr.mono fun k hk ↦ hsep i _ hk)

/-! ### A countable set with uncountably many points of the sequence in its closure -/

/-- In a countably compact space whose closed sets are `G_δ`, let `y α` be points and
`V α ∋ y α` open sets with `y β ∉ closure (V α)` whenever `α < β`. Then for every uncountable
`S`, some countable `C ⊆ S` has `y α` in the closure of `y '' C` for uncountably many
`α ∈ S`. -/
theorem exists_countable_closure_uncountable [CountablyCompactSpace X]
    (hperf : ∀ s : Set X, IsClosed s → IsGδ s)
    (y : OmegaOne → X) (V : OmegaOne → Set X) (hV : ∀ α, IsOpen (V α)) (hyV : ∀ α, y α ∈ V α)
    (hsep : ∀ α β, α < β → y β ∉ closure (V α)) {S : Set OmegaOne} (hS : ¬S.Countable) :
    ∃ C ⊆ S, C.Countable ∧ ¬{α ∈ S | y α ∈ closure (y '' C)}.Countable := by
  classical
  by_contra! H
  -- Above any countable `C ⊆ S` there is a point of `S` outside the closure of `y '' C`.
  have key : ∀ C : Set OmegaOne, ∃ μ : OmegaOne, C ⊆ S → C.Countable →
      μ ∈ S ∧ (∀ γ ∈ C, γ < μ) ∧ y μ ∉ closure (y '' C) := by
    intro C
    by_cases hC : C ⊆ S ∧ C.Countable
    · obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hC.2
      have hcnt : ({α ∈ S | y α ∈ closure (y '' C)} ∪ Iic b).Countable :=
        (H C hC.1 hC.2).union (OmegaOne.countable_Iic b)
      obtain ⟨μ, hμS, hμ⟩ : (S \ ({α ∈ S | y α ∈ closure (y '' C)} ∪ Iic b)).Nonempty := by
        by_contra hne
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
        exact hS (hcnt.mono hne)
      simp only [mem_union, mem_ofPred_eq, mem_Iic, not_or, not_and, not_le] at hμ
      exact ⟨μ, fun _ _ ↦ ⟨hμS, fun γ hγ ↦ (hb hγ).trans_lt hμ.2, hμ.1 hμS⟩⟩
    · exact ⟨⊥, fun h1 h2 ↦ (hC ⟨h1, h2⟩).elim⟩
  choose g hg using key
  -- A strictly increasing `ω₁`-sequence in `S`, each term avoiding the closure of the earlier
  -- points.
  let μ : OmegaOne → OmegaOne :=
    wellFounded_lt.fix fun ξ f ↦ g (range fun η : Iio ξ ↦ f η.val η.property)
  have hμ : ∀ ξ, μ ξ = g (range fun η : Iio ξ ↦ μ η.val) := fun ξ ↦ wellFounded_lt.fix_eq _ ξ
  have hcnt : ∀ ξ, (range fun η : Iio ξ ↦ μ η.val).Countable := fun ξ ↦
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    countable_range _
  have hμS : ∀ ξ, μ ξ ∈ S := by
    intro ξ
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      rw [hμ ξ]
      refine (hg _ ?_ (hcnt ξ)).1
      rintro _ ⟨η, rfl⟩
      exact ih η.val η.property
  have hspec : ∀ ξ, (∀ γ ∈ range (fun η : Iio ξ ↦ μ η.val), γ < μ ξ) ∧
      y (μ ξ) ∉ closure (y '' range fun η : Iio ξ ↦ μ η.val) := by
    intro ξ
    have h := (hg _ (by rintro _ ⟨η, rfl⟩; exact hμS η.val) (hcnt ξ)).2
    rwa [← hμ ξ] at h
  have hmono : StrictMono μ := fun η ξ h ↦ (hspec ξ).1 _ ⟨⟨η, h⟩, rfl⟩
  refine false_of_separated hperf (fun ξ ↦ y (μ ξ))
    (fun ξ ↦ V (μ ξ) \ closure (y '' range fun η : Iio ξ ↦ μ η.val))
    (fun ξ ↦ (hV _).sdiff isClosed_closure) (fun ξ ↦ ⟨hyV _, (hspec ξ).2⟩) ?_
  intro ξ ζ hζ
  rcases lt_trichotomy ζ ξ with h | h | h
  · exact (hζ.2 (subset_closure ⟨μ ζ, ⟨⟨ζ, h⟩, rfl⟩, rfl⟩)).elim
  · exact h
  · exact (hsep _ _ (hmono h) (subset_closure hζ.1)).elim

/-! ### The pseudo-intersection step -/

/-- The type `OmegaOne` has cardinality `ℵ₁`. -/
theorem OmegaOne.mk_eq_aleph_one : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- **The pseudo-intersection step.** Assume `ℵ₁ < 𝔭`. In a countably compact space, let
`y α` be points and `V α ∋ y α` open sets with `y β ∉ closure (V α)` whenever `α < β`, and let
`F` be a closed set covered by the sets `V α`. Then no countable `C` with `y '' C ⊆ F` has
uncountably many of the points `y α` in the closure of `y '' C`. -/
theorem false_of_pseudoIntersection [CountablyCompactSpace X]
    (hP : ℵ₁ < pseudoIntersectionNumber)
    (y : OmegaOne → X) (V : OmegaOne → Set X) (hV : ∀ α, IsOpen (V α)) (hyV : ∀ α, y α ∈ V α)
    (hsep : ∀ α β, α < β → y β ∉ closure (V α))
    {F : Set X} (hF : IsClosed F) (hFV : F ⊆ ⋃ α, V α)
    {C : Set OmegaOne} (hC : C.Countable) (hCF : y '' C ⊆ F)
    (hT : ¬{α | y α ∈ closure (y '' C)}.Countable) : False := by
  classical
  have hCne : C.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    exact hT (by simp)
  obtain ⟨c, rfl⟩ := hC.exists_eq_range hCne
  -- `A s`: the indices `n` with `y (c n)` outside every `V β`, `β ∈ s`.
  let A : Finset OmegaOne → Set ℕ := fun s ↦ {n | ∀ β ∈ s, y (c n) ∉ V β}
  have hAanti : ∀ s t, s ⊆ t → A t ⊆ A s := fun s t hst n hn β hβ ↦ hn β (hst hβ)
  by_cases hinf : ∀ s, (A s).Infinite
  · have hsfip : HasSFIP (range A) := by
      intro G hG
      obtain ⟨s, hs⟩ : ∃ s, A s ⊆ ⋂ x ∈ G, x := by
        induction G using Finset.induction_on with
        | empty => exact ⟨∅, by simp⟩
        | insert a G _ ih =>
          obtain ⟨s, hs⟩ := ih ((Finset.coe_subset.2 (Finset.subset_insert a G)).trans hG)
          obtain ⟨t, rfl⟩ := hG (Finset.mem_coe.2 (Finset.mem_insert_self _ G))
          refine ⟨s ∪ t, ?_⟩
          rw [Finset.set_biInter_insert]
          exact subset_inter (hAanti _ _ Finset.subset_union_right)
            ((hAanti _ _ Finset.subset_union_left).trans hs)
      exact (hinf s).mono hs
    have hcard : #(range A) < pseudoIntersectionNumber :=
      calc #(range A) ≤ #(Finset OmegaOne) := Cardinal.mk_range_le
        _ = #OmegaOne := Cardinal.mk_finset_of_infinite _
        _ = ℵ₁ := OmegaOne.mk_eq_aleph_one
        _ < pseudoIntersectionNumber := hP
    obtain ⟨B, hBinf, hB⟩ := hasPseudoIntersection_of_mk_lt hsfip hcard
    -- A cluster point of `y ∘ c` along `B` lies in `F`, hence in some `V β`.
    let e := hBinf.natEmbedding
    obtain ⟨x, hxF, hx⟩ := hF.isCountablyCompact.seq_clusterPt (fun k ↦ y (c (e k)))
      (Eventually.of_forall fun k ↦ hCF ⟨c (e k), mem_range_self _, rfl⟩)
    obtain ⟨β, hβ⟩ := mem_iUnion.1 (hFV hxF)
    have hfr := mapClusterPt_iff_frequently.1 hx _ ((hV β).mem_nhds hβ)
    rw [Nat.frequently_atTop_iff_infinite] at hfr
    -- But `B ⊆* A {β}`, so `y (c n) ∈ V β` for only finitely many `n ∈ B`.
    have hfin : (B \ A {β}).Finite := hB _ (mem_range_self _)
    refine hfr ((hfin.preimage (f := fun k ↦ (e k : ℕ))
      (Subtype.val_injective.comp e.injective).injOn).subset fun k hk ↦ ?_)
    exact ⟨(e k).property, fun hA ↦ hA β (Finset.mem_singleton_self β) hk⟩
  · -- Some `A s` is finite: then the closure of `y '' C` lies in finitely many `closure (V β)`.
    simp only [not_forall, not_infinite] at hinf
    obtain ⟨s, hs⟩ := hinf
    let t : Set OmegaOne := ↑s ∪ c '' A s
    have ht : t.Finite := s.finite_toSet.union (hs.image c)
    have hclosed : IsClosed (⋃ β ∈ t, closure (V β)) :=
      ht.isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hsub : y '' range c ⊆ ⋃ β ∈ t, closure (V β) := by
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      by_cases hn : n ∈ A s
      · exact mem_biUnion (Or.inr ⟨n, hn, rfl⟩) (subset_closure (hyV _))
      · simp only [A, mem_ofPred_eq, not_forall, not_not] at hn
        obtain ⟨β, hβ, hβV⟩ := hn
        exact mem_biUnion (Or.inl hβ) (subset_closure hβV)
    obtain ⟨b, hb⟩ := ht.bddAbove
    obtain ⟨γ, hγT, hγb⟩ : ({α | y α ∈ closure (y '' range c)} \ Iic b).Nonempty := by
      by_contra hne
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
      exact hT ((OmegaOne.countable_Iic b).mono hne)
    obtain ⟨β, hβt, hγβ⟩ := mem_iUnion₂.1 (closure_minimal hsub hclosed hγT)
    exact hsep β γ ((hb hβt).trans_lt (not_le.1 hγb)) hγβ

/-! ### The main theorem -/

/-- **Weiss's theorem.** Assume `ℵ₁ < 𝔭`. Then every countably compact regular space in which
every closed set is a `G_δ` is Lindelöf. -/
theorem lindelofSpace_of_countablyCompact_regular_perfect [CountablyCompactSpace X]
    [RegularSpace X] (hperf : ∀ s : Set X, IsClosed s → IsGδ s)
    (hP : ℵ₁ < pseudoIntersectionNumber) : LindelofSpace X := by
  by_contra hL
  obtain ⟨y, V, hV, hyV, hsep⟩ := exists_closure_rightSeparated hL
  -- `⋃ V α` is open, hence a countable union of closed sets `(G n)ᶜ`.
  obtain ⟨G, hGo, hG⟩ :=
    isGδ_iff_eq_iInter_nat.1 (hperf _ (isOpen_iUnion hV).isClosed_compl)
  have hW : (⋃ α, V α) = ⋃ n, (G n)ᶜ := by rw [← compl_iInter, ← hG, compl_compl]
  -- Some closed piece `(G m)ᶜ` contains uncountably many `y α`.
  have hcov : (univ : Set OmegaOne) = ⋃ n, {α | y α ∈ (G n)ᶜ} := by
    refine (eq_univ_of_forall fun α ↦ ?_).symm
    have : y α ∈ ⋃ n, (G n)ᶜ := hW ▸ mem_iUnion.2 ⟨α, hyV α⟩
    simpa using this
  obtain ⟨m, hm⟩ : ∃ m, ¬{α | y α ∈ (G m)ᶜ}.Countable := by
    by_contra! h
    exact not_countable_univ (hcov ▸ countable_iUnion h)
  obtain ⟨C, hCS, hCc, hT⟩ := exists_countable_closure_uncountable hperf y V hV hyV hsep hm
  refine false_of_pseudoIntersection hP y V hV hyV hsep (hGo m).isClosed_compl
    (hW ▸ subset_iUnion (fun n ↦ (G n)ᶜ) m) hCc ?_ (fun h ↦ hT (h.mono fun α hα ↦ hα.2))
  rintro _ ⟨β, hβ, rfl⟩
  exact hCS hβ

/-- **Weiss's theorem, compact form.** Assume `ℵ₁ < 𝔭`. Then every countably compact regular
space in which every closed set is a `G_δ` is compact. -/
theorem compactSpace_of_countablyCompact_regular_perfect [CountablyCompactSpace X]
    [RegularSpace X] (hperf : ∀ s : Set X, IsClosed s → IsGδ s)
    (hP : ℵ₁ < pseudoIntersectionNumber) : CompactSpace X :=
  have := lindelofSpace_of_countablyCompact_regular_perfect hperf hP
  LindelofSpace.compactSpace

/-! ### Corollaries for perfectly normal spaces under `MA(ℵ₁)` -/

/-- Under `MA(ℵ₁)`, every countably compact perfectly normal space is Lindelöf. -/
theorem lindelofSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    LindelofSpace X :=
  lindelofSpace_of_countablyCompact_regular_perfect (fun _ hs ↦ hs.isGδ)
    (aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA)

/-- **Weiss.** Under `MA(ℵ₁)`, every countably compact perfectly normal space is compact. -/
theorem compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    CompactSpace X :=
  have := lindelofSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  LindelofSpace.compactSpace

/-- Under `MA(ℵ₁)`, every countably compact perfectly normal space is `σ`-compact. -/
theorem sigmaCompactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    SigmaCompactSpace X :=
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  inferInstance

/-- Under `MA(ℵ₁)`, every sequentially compact perfectly normal space is Lindelöf. -/
theorem lindelofSpace_of_seqCompact_perfectlyNormal_of_maAlephOne
    [SeqCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    LindelofSpace X :=
  lindelofSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA

/-- Under `MA(ℵ₁)`, every sequentially compact perfectly normal space is compact. -/
theorem compactSpace_of_seqCompact_perfectlyNormal_of_maAlephOne
    [SeqCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    CompactSpace X :=
  compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA

/-- Under `MA(ℵ₁)`, every sequentially compact perfectly normal space is `σ`-compact. -/
theorem sigmaCompactSpace_of_seqCompact_perfectlyNormal_of_maAlephOne
    [SeqCompactSpace X] [PerfectlyNormalSpace X] (hMA : MartinsAxiomKappa ℵ₁) :
    SigmaCompactSpace X :=
  sigmaCompactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA

end TopologyByExample
