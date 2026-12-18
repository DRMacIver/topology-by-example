/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CountableSupportCoarse

/-!
# A large anticompact countably compact space

Fix a free ultrafilter `p` on `ℕ` and a set `D` of cardinality `2 ^ 2 ^ 𝔠`. Close the principal
ultrafilters of `βD` under `p`-limits of sequences. The `p`-limit of a sequence is a cluster
point of it, so the closure `S` is countably compact, and it has more than `2 ^ 𝔠` points.

Every point of `S` contains a countable subset of `D`. If a point contains a countable set `B`,
then it is the value of a term all of whose leaves lie in `B`: the `p`-limit only depends on the
terms of the sequence on a `p`-large set of indices, and the other terms may be replaced by a
fixed point of `B`. Hence at most `𝔠` points of `S` contain `B`. An infinite compact subset of
`S` would contain a countable infinite set, which lies in the closed slice of points containing
one countable set `B`, giving an infinite compact subset of `βD` with at most `𝔠` points; but
such sets have at least `2 ^ 𝔠` points. So every compact subset of `S` is finite.

This settles TBE-OP-10513 positively.

The declarations are in the namespace `TopologyByExample.PLimitClosure`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.PLimitClosure

variable {D : Type}

/-- The limit of a sequence of ultrafilters along the free ultrafilter `hyperfilter ℕ`. -/
noncomputable def plim (s : ℕ → Ultrafilter D) : Ultrafilter D := (hyperfilter ℕ).bind s

/-- Membership in a `p`-limit. -/
theorem mem_plim {s : ℕ → Ultrafilter D} {A : Set D} :
    A ∈ plim s ↔ {n | A ∈ s n} ∈ hyperfilter ℕ :=
  Filter.mem_bind'

/-- The `p`-limit only depends on a `p`-large set of terms. -/
theorem plim_congr {s s' : ℕ → Ultrafilter D} (h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), s n = s' n) :
    plim s = plim s' := by
  ext A
  rw [mem_plim, mem_plim]
  exact Filter.eventually_congr (h.mono fun n hn ↦ by rw [hn])

/-- The `p`-limit of a sequence is a cluster point of it. -/
theorem mapClusterPt_plim (s : ℕ → Ultrafilter D) : MapClusterPt (plim s) atTop s := by
  rw [mapClusterPt_iff_frequently]
  intro U hU
  obtain ⟨_, ⟨A, rfl⟩, hA, hAU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
  have h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), A ∈ s n := mem_plim.mp hA
  refine (h.frequently.filter_mono ?_).mono fun n hn ↦ hAU hn
  rw [← Nat.cofinite_eq_atTop]
  exact hyperfilter_le_cofinite

/-- Well-founded terms with leaves in `L`, built by the countable operation of `p`-limits. -/
inductive Term (L : Type) : Type
  /-- A leaf. -/
  | base (l : L) : Term L
  /-- The `p`-limit of a sequence of terms. -/
  | lim (s : ℕ → Term L) : Term L

/-- The value of a term in `βD`, given the values of the leaves. -/
noncomputable def Term.eval {L : Type} (f : L → D) : Term L → Ultrafilter D
  | .base l => pure (f l)
  | .lim s => plim fun n ↦ (s n).eval f

/-- The labelled tree of a term. -/
def Term.code {L : Type} : Term L → List ℕ → Option (Option L)
  | .base l, [] => some (some l)
  | .base _, _ :: _ => none
  | .lim _, [] => some none
  | .lim s, n :: l => (s n).code l

/-- A term is determined by its labelled tree. -/
theorem Term.code_injective {L : Type} : Injective (Term.code (L := L)) := by
  intro t
  induction t with
  | base b =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp_all [Term.code]
    | lim s' => have := congrFun h []; simp [Term.code] at this
  | lim s ih =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp [Term.code] at this
    | lim s' =>
      congr 1
      funext n
      exact ih n (funext fun l ↦ congrFun h (n :: l))

/-- There are at most `𝔠` terms with leaves in a countable type. -/
theorem Term.mk_le {L : Type} [Countable L] : #(Term L) ≤ 𝔠 := by
  refine (mk_le_of_injective Term.code_injective).trans ?_
  rw [← power_def, mk_list_eq_aleph0, ← aleph0_power_aleph0]
  exact power_le_power_right mk_le_aleph0

/-- Every term contains a countable subset of `D`. -/
theorem exists_support (t : Term D) : ∃ A : Set D, A.Countable ∧ A ∈ t.eval id := by
  induction t with
  | base d => exact ⟨{d}, countable_singleton d, Ultrafilter.mem_pure.mpr rfl⟩
  | lim s ih =>
    choose A hA hAs using ih
    refine ⟨⋃ n, A n, countable_iUnion hA, mem_plim.mpr (univ_mem' fun n ↦ ?_)⟩
    exact mem_of_superset (hAs n) (subset_iUnion A n)

/-- A term whose value contains `B` has the same value as a term with leaves in `B`. -/
theorem exists_term_of_mem (B : Set D) (b : D) (hb : b ∈ B) (t : Term D) (h : B ∈ t.eval id) :
    ∃ t' : Term B, t'.eval Subtype.val = t.eval id := by
  classical
  induction t with
  | base d => exact ⟨.base ⟨d, Ultrafilter.mem_pure.mp h⟩, rfl⟩
  | lim s ih =>
    let s' : ℕ → Term B := fun n ↦
      if hn : B ∈ (s n).eval id then (ih n hn).choose else .base ⟨b, hb⟩
    refine ⟨.lim s', plim_congr ?_⟩
    filter_upwards [mem_plim.mp h] with n hn
    simp only [s', hn, ↓reduceDIte]
    exact (ih n hn).choose_spec

/-- The index set, of cardinality `2 ^ 2 ^ 𝔠`. -/
abbrev Big : Type := Set (Set (Set ℕ))

/-- The closure of the principal ultrafilters on `Big` under `p`-limits. -/
abbrev Space : Type := range (Term.eval (D := Big) id)

/-- The closure is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_)
  choose τ hτ using fun n ↦ (x n).property
  refine ⟨⟨(Term.lim τ).eval id, mem_range_self _⟩, mem_univ _, ?_⟩
  refine Topology.IsInducing.subtypeVal.mapClusterPt_iff.1 ?_
  have : (Subtype.val ∘ x) = fun n ↦ (τ n).eval id := funext fun n ↦ (hτ n).symm
  change MapClusterPt (plim fun n ↦ (τ n).eval id) atTop (Subtype.val ∘ x)
  rw [this]
  exact mapClusterPt_plim _

/-- The closure has more than `2 ^ 𝔠` points. -/
theorem not_mk_space_le : ¬ #Space ≤ 2 ^ 𝔠 := by
  intro h
  have hinj : Injective fun d : Big ↦ (⟨(Term.base d).eval id, mem_range_self _⟩ : Space) :=
    fun d d' hd ↦ Ultrafilter.pure_injective (congrArg Subtype.val hd)
  have h1 := (mk_le_of_injective hinj).trans h
  have h2 : #Big = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by simp
  rw [h2] at h1
  exact (cantor (2 ^ 𝔠)).not_ge h1

/-- Every compact subset of the closure is finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  obtain ⟨E, hEK, hEinf, hEc⟩ : ∃ E ⊆ K, E.Infinite ∧ E.Countable := by
    let e := Set.Infinite.natEmbedding K hinf
    obtain ⟨f, hf⟩ : ∃ f : ℕ → K, Injective f := ⟨e, e.injective⟩
    refine ⟨range (Subtype.val ∘ f), range_subset_iff.mpr fun n ↦ (f n).property,
      infinite_range_of_injective (Subtype.val_injective.comp hf), countable_range _⟩
  have hsupp : ∀ p : Space, ∃ A : Set Big, A.Countable ∧ A ∈ p.val := fun p ↦ by
    obtain ⟨t, ht⟩ := p.property
    rw [← ht]
    exact exists_support t
  choose A hA hAp using hsupp
  let B : Set Big := ⋃ p ∈ E, A p
  have hB : B.Countable := hEc.biUnion fun p _ ↦ hA p
  obtain ⟨p₀, hp₀⟩ := hEinf.nonempty
  obtain ⟨b, hb⟩ := (p₀.val).nonempty_of_mem (hAp p₀)
  have hbB : b ∈ B := mem_biUnion hp₀ hb
  let F : Set Space := {q | B ∈ q.val}
  have hFc : IsClosed F := (ultrafilter_isClosed_basic B).preimage continuous_subtypeVal
  have hEF : E ⊆ F := fun p hp ↦ mem_of_superset (hAp p) (subset_biUnion_of_mem hp)
  have hKF : IsCompact (K ∩ F) := hK.inter_right hFc
  have hKFinf : (K ∩ F).Infinite := hEinf.mono fun p hp ↦ ⟨hEK hp, hEF hp⟩
  have himg : IsCompact (Subtype.val '' (K ∩ F) : Set (Ultrafilter Big)) :=
    hKF.image continuous_subtypeVal
  have h1 := CountableSupportCoarse.mk_ultrafilter_le_of_isCompact himg
    (hKFinf.image Subtype.val_injective.injOn)
  have hsub : (Subtype.val '' (K ∩ F) : Set (Ultrafilter Big)) ⊆
      range (Term.eval (L := B) Subtype.val) := by
    rintro _ ⟨q, ⟨_, hqF⟩, rfl⟩
    obtain ⟨t, ht⟩ := q.property
    obtain ⟨t', ht'⟩ := exists_term_of_mem B b hbB t (by rw [ht]; exact hqF)
    exact ⟨t', ht'.trans ht⟩
  have : Countable B := hB.to_subtype
  have h2 := (mk_le_mk_of_subset hsub).trans (mk_range_le.trans Term.mk_le)
  have h3 := h1.trans h2
  rw [UltrafilterCardinalities.stoneCech] at h3
  exact (cantor 𝔠).not_ge h3

end TopologyByExample.PLimitClosure
