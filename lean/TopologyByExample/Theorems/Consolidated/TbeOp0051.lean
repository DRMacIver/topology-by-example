/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.Wallace.FullTopologyMain

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0051`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0051/Basic.lean
section _Consolidated_001

/-!
# Tomita's free abelian group with non-countably-compact square: common definitions

This file fixes the index types and the predicates shared by the files of this directory, which
formalize the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like ZFC theorem for small
powers of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259
(2019) 347–364 (arXiv:1909.03357).

* `Kap` is a well-ordered type whose order type is the initial ordinal of the continuum.
* `Idx = (Fin 2 ×ₗ ℕ) ⊕ Kap`, well-ordered lexicographically (all elements `badIdx p` first),
  indexes the free generators. The generators `bad n i = single (badIdx (n, i)) 1` carry the two
  sequences whose pair will have no cluster point; the generators `genIdx α` serve as cluster
  points of injective sequences.
* `supported I` is the subgroup of finitely supported functions with support in `I`.
* `TestEmbedding P` packages an injective homomorphism of the free group into a topological group
  `P` together with continuous characters `χ D : P → ℝ/ℤ`, one for each `D : Fin 2 × ℕ → ℝ/ℤ`,
  that take the value `D (n, i)` on the image of `bad n i`.
* `badUltrafilters E I` is the set of free ultrafilters `U` along which both sequences
  `e (bad 0 i)` and `e (bad 1 i)` converge to images of elements `ℓ₀, ℓ₁` of the free group, some
  nonzero integer combination of which lies in `supported I`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

/-- A well-ordered type of order type the initial ordinal of the continuum. -/
abbrev Kap : Type := TopologyByExample.Wallace.TriangularPreprocess.ContinuumIndex

/-- The index type of the free generators, ordered lexicographically. -/
abbrev Idx : Type := Lex ((Fin 2 ×ₗ ℕ) ⊕ Kap)

/-- The index of the `i`-th term of the `n`-th bad sequence. -/
def badIdx (p : Fin 2 × ℕ) : Idx := toLex (Sum.inl (toLex p))

/-- The index of the generator attached to `α : Kap`. -/
def genIdx (α : Kap) : Idx := toLex (Sum.inr α)

/-- The free abelian group on `Idx`. -/
abbrev Free : Type := Idx →₀ ℤ

/-- Injective sequences in the free group. -/
abbrev Seq : Type := {h : ℕ → Free // Function.Injective h}

/-- The `i`-th term of the `n`-th bad sequence. -/
def bad (n : Fin 2) (i : ℕ) : Free := Finsupp.single (badIdx (n, i)) 1

/-- The subgroup of elements of the free group supported in `I`. -/
def supported (I : Set Idx) : AddSubgroup Free :=
  (Finsupp.supported ℤ ℤ I).toAddSubgroup

theorem mem_supported {I : Set Idx} {v : Free} : v ∈ supported I ↔ ↑v.support ⊆ I :=
  Finsupp.mem_supported ℤ v

/-- The parameters of the test characters. -/
abbrev Dir : Type := Fin 2 × ℕ → UnitAddCircle

/-- An injective homomorphism of the free group into a topological group `P`, together with a
continuous character `χ D` for each `D : Dir` taking the value `D (n, i)` at `e (bad n i)`. -/
structure TestEmbedding (P : Type) [AddCommGroup P] [TopologicalSpace P] where
  /-- The embedding of the free group. -/
  e : Free →+ P
  e_injective : Function.Injective e
  /-- The test characters. -/
  χ : Dir → P →+ UnitAddCircle
  χ_continuous : ∀ D, Continuous (χ D)
  χ_bad : ∀ D n i, χ D (e (bad n i)) = D (n, i)

variable {P : Type} [AddCommGroup P] [TopologicalSpace P]

/-- `ℓ` is the `U`-limit (through `e`) of the combination `r 0 • bad 0 i + r 1 • bad 1 i`. -/
def IsComboLimit (E : TestEmbedding P) (U : Ultrafilter ℕ) (r : Fin 2 → ℤ) (ℓ : Free) : Prop :=
  Tendsto (fun i => E.e (r 0 • bad 0 i + r 1 • bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ))

/-- The free ultrafilters along which both bad sequences converge (through `e`) to images of
`ℓ₀, ℓ₁`, some nonzero combination of which is supported in `I`. -/
def badUltrafilters (E : TestEmbedding P) (I : Set Idx) : Set (Ultrafilter ℕ) :=
  {U | (U : Filter ℕ) ≤ cofinite ∧ ∃ ℓ₀ ℓ₁ : Free,
    Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)) ∧
    Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁)) ∧
    ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ r 0 • ℓ₀ + r 1 • ℓ₁ ∈ supported I}

end

end TopologyByExample.Tomita

end
end _Consolidated_001

-- Source: TbeOp0051/ClusterPoints.lean
section _Consolidated_002

/-!
# Many cluster points of injective sequences

This file proves the first two counting steps of the proof of the case `M = 1` of Theorem 10 of
A. H. Tomita, *A van Douwen-like ZFC theorem for small powers of countably compact groups without
non-trivial convergent sequences*, Topology Appl. 259 (2019) 347–364. They replace his Lemma 5,
Proposition 6 and the counting in Proposition 7, which work for non-torsion groups; we assume the
group torsion-free, which suffices for our application. The arguments here are our own, standard
ones (Tomita states without proof that such sequences have continuum many accumulation points).

* `continuum_le_mk_clusterPts`: in a regular Hausdorff countably compact space without nontrivial
  convergent sequences, every injective sequence has at least continuum many cluster points. The
  proof is a Cantor scheme of countably generated filters on `ℕ`: each such filter along which
  the sequence does not converge splits into two finer ones whose images lie in open sets with
  disjoint closures.
* `mk_setOf_exists_zsmul_mem_lt`: in a torsion-free abelian group, the set of elements having a
  nonzero multiple in a set of size less than the continuum also has size less than the
  continuum.
* `exists_clusterPt_not_zsmul_mem`: the combination of the two in a Hausdorff countably compact
  topological group.
* `exists_free_ultrafilter_of_mapClusterPt`: a cluster point of a sequence is the limit of the
  sequence along a free ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Set
open scoped Cardinal

namespace TopologyByExample.Tomita

/-- A cluster point of a sequence is its limit along some free ultrafilter on `ℕ`. -/
theorem exists_free_ultrafilter_of_mapClusterPt {X : Type} [TopologicalSpace X] {y : ℕ → X}
    {a : X} (h : MapClusterPt a atTop y) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ Tendsto y U (𝓝 a) := by
  rw [Nat.cofinite_eq_atTop]
  exact mapClusterPt_iff_ultrafilter.mp h

section Scheme

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T2Space X] [CountablyCompactSpace X]

/-- One splitting step of the Cantor scheme: a countably generated proper filter `F ≤ atTop`
has two countably generated proper refinements along which `y` lies eventually in two open sets
with disjoint closures. -/
private theorem exists_split
    (hconv : ∀ (s : ℕ → X) (x : X), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {y : ℕ → X} (hy : Function.Injective y) (F : Filter ℕ) [F.NeBot] [F.IsCountablyGenerated]
    (hF : F ≤ atTop) :
    ∃ G : Bool → Filter ℕ, (∀ j, G j ≤ F ∧ (G j).NeBot ∧ (G j).IsCountablyGenerated) ∧
      ∃ W : Bool → Set X, (∀ i j, i ≠ j → Disjoint (closure (W i)) (closure (W j))) ∧
        ∀ j, ∀ᶠ n in G j, y n ∈ W j := by
  -- a cluster point `p` of `y` along `F`
  obtain ⟨p, -, hp⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ (f := map y F) (le_principal_iff.2 univ_mem)
  -- `y` does not converge to `p` along `F`
  have hnt : ¬ Tendsto y F (𝓝 p) := by
    intro ht
    obtain ⟨s, hs⟩ := F.exists_seq_tendsto
    have h1 := hconv (y ∘ s) p (ht.comp hs)
    have h2 : Tendsto s atTop atTop := hs.mono_right hF
    obtain ⟨n, hn1, hn2⟩ := (h1.and (h2.eventually_ne_atTop 0)).exists
    have h3 := (h1.and (h2.eventually_ne_atTop (s n))).exists
    obtain ⟨m, hm1, hm2⟩ := h3
    exact hm2 (hy (hm1.trans hn1.symm))
  obtain ⟨U, hU, hUev⟩ : ∃ U ∈ 𝓝 p, ¬ ∀ᶠ n in F, y n ∈ U := by
    by_contra! h
    exact hnt fun U hU => h U hU
  obtain ⟨O, hOU, hO, hpO⟩ := mem_nhds_iff.1 hU
  have hfr : ∃ᶠ n in F, y n ∈ Oᶜ := by
    rw [Filter.Frequently]
    intro h
    exact hUev (h.mono fun n hn => hOU (by simpa only [mem_compl_iff, not_not] using hn))
  rw [frequently_iff_neBot] at hfr
  set G' := F ⊓ 𝓟 {n | y n ∈ Oᶜ}
  obtain ⟨q, -, hq⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ (f := map y G') (le_principal_iff.2 univ_mem)
  have hqO : q ∈ Oᶜ := by
    have : Oᶜ ∈ map y G' := mem_map.2 (mem_inf_of_right (mem_principal_self _))
    simpa only [mem_compl_iff, hO.isClosed_compl.closure_eq] using hq.mem_closure_of_mem _ this
  have hpq : p ≠ q := fun h => hqO (h ▸ hpO)
  obtain ⟨W₀, hpW, hW₀, W₁, hqW, hW₁, hdisj⟩ := exists_open_nhds_disjoint_closure hpq
  have hne0 : (F ⊓ 𝓟 {n | y n ∈ W₀}).NeBot := by
    rw [← frequently_iff_neBot]
    exact (mapClusterPt_iff_frequently.1 hp) W₀ (hW₀.mem_nhds hpW)
  have hne1 : (G' ⊓ 𝓟 {n | y n ∈ W₁}).NeBot := by
    rw [← frequently_iff_neBot]
    exact (mapClusterPt_iff_frequently.1 hq) W₁ (hW₁.mem_nhds hqW)
  refine ⟨fun j => bif j then G' ⊓ 𝓟 {n | y n ∈ W₁} else F ⊓ 𝓟 {n | y n ∈ W₀}, ?_,
    fun j => bif j then W₁ else W₀, ?_, ?_⟩
  · intro j
    cases j
    · exact ⟨inf_le_left, hne0, show (F ⊓ 𝓟 _).IsCountablyGenerated from inferInstance⟩
    · exact ⟨inf_le_left.trans inf_le_left, hne1,
        show (F ⊓ 𝓟 _ ⊓ 𝓟 _).IsCountablyGenerated from inferInstance⟩
  · intro i j hij
    cases i <;> cases j <;> simp_all [hdisj.symm]
  · intro j
    cases j
    · exact mem_inf_of_right (mem_principal_self _)
    · exact mem_inf_of_right (mem_principal_self _)

/-- Countably generated proper filters on `ℕ` finer than `atTop`. -/
private abbrev Node : Type := {F : Filter ℕ // F.NeBot ∧ F.IsCountablyGenerated ∧ F ≤ atTop}

/-- In a regular Hausdorff countably compact space without nontrivial convergent sequences, every
injective sequence has at least continuum many cluster points. -/
theorem continuum_le_mk_clusterPts
    (hconv : ∀ (s : ℕ → X) (x : X), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {y : ℕ → X} (hy : Function.Injective y) :
    𝔠 ≤ #{a : X | MapClusterPt a atTop y} := by
  classical
  have hsplit : ∀ F : Node, ∃ G : Bool → Node, (∀ j, (G j).val ≤ F.val) ∧
      ∃ W : Bool → Set X, (∀ i j, i ≠ j → Disjoint (closure (W i)) (closure (W j))) ∧
        ∀ j, ∀ᶠ n in (G j).val, y n ∈ W j := by
    rintro ⟨F, hF1, hF2, hF3⟩
    obtain ⟨G, hG, W, hW, hGW⟩ := exists_split hconv hy F hF3
    refine ⟨fun j => ⟨G j, ?_, ?_, ?_⟩, fun j => ?_, W, hW, hGW⟩
    exacts [(hG j).2.1, (hG j).2.2, (hG j).1.trans hF3, (hG j).1]
  choose child hchild W hW hchildW using hsplit
  let root : Node := ⟨atTop, inferInstance, inferInstance, le_rfl⟩
  let filt : (ℕ → Bool) → ℕ → Node := fun f k => Nat.rec root (fun i N => child N (f i)) k
  have filt_zero (f) : filt f 0 = root := rfl
  have filt_succ (f k) : filt f (k + 1) = child (filt f k) (f k) := rfl
  have hanti (f) : Antitone fun k => (filt f k).val :=
    antitone_nat_of_succ_le fun k => by rw [filt_succ]; exact hchild _ _
  let lim : (ℕ → Bool) → Filter ℕ := fun f => ⨅ k, (filt f k).val
  have hlimNe (f) : (lim f).NeBot :=
    iInf_neBot_of_directed (hanti f).directed_ge fun k => (filt f k).property.1
  have hlimCG (f) : (lim f).IsCountablyGenerated := by
    have := fun k => (filt f k).property.2.1
    exact Filter.iInf.isCountablyGenerated _
  have hex (f) : ∃ a, MapClusterPt a (lim f) y := by
    have := hlimNe f; have := hlimCG f
    obtain ⟨a, -, ha⟩ :=
      CountablyCompactSpace.isCountablyCompact_univ (f := map y (lim f))
        (le_principal_iff.2 univ_mem)
    exact ⟨a, ha⟩
  choose pt hpt using hex
  have hmem (f k) : pt f ∈ closure (W (filt f k) (f k)) := by
    refine (hpt f).mem_closure_of_mem _ (mem_map.2 ?_)
    have : lim f ≤ (filt f (k + 1)).val := iInf_le (fun i => (filt f i).val) (k + 1)
    exact this (by rw [filt_succ]; exact hchildW _ _)
  let e : (ℕ → Bool) → {a : X | MapClusterPt a atTop y} := fun f =>
    ⟨pt f, (hpt f).mono (iInf_le _ 0)⟩
  have he : Function.Injective e := by
    intro f g hfg
    have hfg' : pt f = pt g := congrArg Subtype.val hfg
    by_contra hne
    have hex : ∃ k, f k ≠ g k := by
      by_contra! h
      exact hne (funext h)
    let k := Nat.find hex
    have hk : f k ≠ g k := Nat.find_spec hex
    have hlt : ∀ i < k, f i = g i := fun i hi => by
      by_contra h; exact Nat.find_min hex hi h
    have hagree : ∀ i ≤ k, filt f i = filt g i := by
      intro i
      induction i with
      | zero => intro; rfl
      | succ i ih =>
        intro hi
        rw [filt_succ, filt_succ, ih (by omega), hlt i (by omega)]
    have h1 := hmem f k
    have h2 := hmem g k
    rw [← hagree k le_rfl, ← hfg'] at h2
    exact (hW _ _ _ hk).ne_of_mem h1 h2 rfl
  have hc : 𝔠 = #(ℕ → Bool) := by simp only [Cardinal.mk_pi, Cardinal.mk_fintype,
      Fintype.card_bool, Nat.cast_ofNat, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
      Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
  rw [hc]
  exact Cardinal.mk_le_of_injective he

end Scheme

/-- In a torsion-free abelian group, the elements having a nonzero integer multiple in a set of
size less than the continuum form a set of size less than the continuum. -/
theorem mk_setOf_exists_zsmul_mem_lt {H : Type} [AddCommGroup H]
    (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)
    {K : Set H} (hK : #K < 𝔠) : #{a : H | ∃ n : ℤ, n ≠ 0 ∧ n • a ∈ K} < 𝔠 := by
  classical
  let T := {a : H | ∃ n : ℤ, n ≠ 0 ∧ n • a ∈ K}
  let g : T → ℤ × K := fun a =>
    (a.property.choose, ⟨a.property.choose • a.val, a.property.choose_spec.2⟩)
  have hg : Function.Injective g := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ h
    simp only [g, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    rw [h1] at h2
    exact Subtype.ext (htf _ a b hb.choose_spec.1 h2)
  calc #T ≤ #(ℤ × K) := Cardinal.mk_le_of_injective hg
    _ = ℵ₀ * #K := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_eq_aleph0,
        id_eq]
    _ < 𝔠 := Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum Cardinal.aleph0_lt_continuum hK

/-- In a Hausdorff countably compact torsion-free abelian topological group without nontrivial
convergent sequences, every injective sequence has a cluster point no nonzero multiple of which
lies in a given set of size less than the continuum. -/
theorem exists_clusterPt_not_zsmul_mem {H : Type} [AddCommGroup H] [TopologicalSpace H]
    [IsTopologicalAddGroup H] [T2Space H] [CountablyCompactSpace H]
    (hconv : ∀ (s : ℕ → H) (x : H), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)
    {y : ℕ → H} (hy : Function.Injective y) {K : Set H} (hK : #K < 𝔠) :
    ∃ a, MapClusterPt a atTop y ∧ ∀ n : ℤ, n ≠ 0 → n • a ∉ K := by
  have h1 := continuum_le_mk_clusterPts hconv hy
  have h2 := mk_setOf_exists_zsmul_mem_lt htf hK
  have hns : ¬ {a : H | MapClusterPt a atTop y} ⊆ {a : H | ∃ n : ℤ, n ≠ 0 ∧ n • a ∈ K} :=
    fun hs => (h1.trans (Cardinal.mk_le_mk_of_subset hs)).not_gt h2
  obtain ⟨a, ha, hna⟩ := Set.not_subset.1 hns
  exact ⟨a, ha, fun n hn hnK => hna ⟨n, hn, hnK⟩⟩

end TopologyByExample.Tomita

end
end _Consolidated_002

-- Source: TbeOp0051/Bookkeeping.lean
section _Consolidated_003

/-!
# Tomita's construction: cardinal bookkeeping

This file collects the set-theoretic bookkeeping for the transfinite construction in Tomita's
Theorem 10 (case `M = 1`), whose common definitions are in the file `Basic`.

* Initial segments of `Kap` and of `Idx` have cardinality below the continuum, and every
  countable subset of `Kap` is strictly bounded (the continuum has uncountable cofinality).
* The subgroup of the free group supported on a set of fewer than continuum indices has fewer
  than continuum elements, and there are exactly continuum injective sequences in the free group.
* A fixed enumeration `enum : Kap → Seq` composed with the first coordinate of a bijection
  `Kap ≃ Kap × Kap` lists every injective sequence continuum many times (`stageSeq`), so that
  each sequence is handled at stages outside any set of fewer than continuum stages.
* `task α` is the sequence attached to the generator `genIdx α`: the sequence `stageSeq α` if
  all its supports lie below `genIdx α`, and nothing otherwise. Every injective sequence is the
  task of continuum many stages (`exists_task_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.Tomita

open TopologyByExample.Wallace.TriangularPreprocess

noncomputable section

/-! ## The order on `Idx` -/

theorem genIdx_lt_genIdx {β ρ : Kap} : genIdx β < genIdx ρ ↔ β < ρ :=
  Sum.Lex.inr_lt_inr_iff

theorem badIdx_lt_genIdx (p : Fin 2 × ℕ) (α : Kap) : badIdx p < genIdx α :=
  Sum.Lex.inl_lt_inr (toLex p) α

theorem genIdx_injective : Function.Injective genIdx := fun _ _ h =>
  Sum.inr_injective (toLex.injective h)

theorem badIdx_injective : Function.Injective badIdx := fun _ _ h =>
  toLex.injective (Sum.inl_injective (toLex.injective h))

/-- Every index is a `badIdx` or a `genIdx`. -/
theorem idx_cases (x : Idx) : (∃ p, x = badIdx p) ∨ ∃ γ, x = genIdx γ := by
  rcases h : ofLex x with p | γ
  · exact Or.inl ⟨ofLex p, by rw [← toLex_ofLex x, h]; rfl⟩
  · exact Or.inr ⟨γ, by rw [← toLex_ofLex x, h]; rfl⟩

/-! ## Cardinal facts -/

theorem mk_Iio_kap_lt (α : Kap) : #(Set.Iio α) < 𝔠 := by
  have h := Cardinal.mk_Iio_lt α (by rw [mk_continuumIndex, Ordinal.type_toType])
  rwa [mk_continuumIndex] at h

theorem mk_Iic_kap_lt (α : Kap) : #(Set.Iic α) < 𝔠 := by
  rw [← Set.insert_Iio]
  exact (Cardinal.mk_insert_le).trans_lt <| Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum
    (mk_Iio_kap_lt α) (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum)

theorem exists_gt_of_countable {C : Set Kap} (hC : C.Countable) : ∃ β : Kap, ∀ γ ∈ C, γ < β :=
  exists_strict_upperBound_of_countable hC

theorem mk_range_badIdx_lt : #(Set.range badIdx) < 𝔠 :=
  (Cardinal.le_aleph0_iff_set_countable.mpr (Set.countable_range badIdx)).trans_lt
    Cardinal.aleph0_lt_continuum

theorem mk_Iio_idx_lt (s : Idx) : #(Set.Iio s) < 𝔠 := by
  rcases idx_cases s with ⟨p, rfl⟩ | ⟨α, rfl⟩
  · refine (Cardinal.mk_le_mk_of_subset ?_).trans_lt mk_range_badIdx_lt
    intro x hx
    rcases idx_cases x with ⟨q, rfl⟩ | ⟨γ, rfl⟩
    · exact ⟨q, rfl⟩
    · exact absurd hx Sum.Lex.not_inr_lt_inl
  · have hsub : Set.Iio (genIdx α) ⊆ Set.range badIdx ∪ genIdx '' Set.Iio α := by
      intro x hx
      rcases idx_cases x with ⟨q, rfl⟩ | ⟨γ, rfl⟩
      · exact Or.inl ⟨q, rfl⟩
      · exact Or.inr ⟨γ, genIdx_lt_genIdx.mp hx, rfl⟩
    refine (Cardinal.mk_le_mk_of_subset hsub).trans_lt <| (Cardinal.mk_union_le _ _).trans_lt <|
      Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum mk_range_badIdx_lt <|
        Cardinal.mk_image_le.trans_lt (mk_Iio_kap_lt α)

theorem mk_supported_lt {I : Set Idx} (hI : #I < 𝔠) : #(supported I) < 𝔠 := by
  classical
  have h1 : #(supported I) = #(I →₀ ℤ) :=
    Cardinal.mk_congr (Finsupp.supportedEquivFinsupp (M := ℤ) (R := ℤ) I).toEquiv
  have h2 : #(I →₀ ℤ) ≤ #(List (I × ℤ)) :=
    (Cardinal.mk_le_of_injective (Finsupp.graph_injective I ℤ)).trans
      (Cardinal.mk_le_of_surjective List.toFinset_surjective)
  have h3 : #(I × ℤ) < 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_int]
    exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hI Cardinal.aleph0_lt_continuum
  rw [h1]
  exact h2.trans_lt <| (Cardinal.mk_list_le_max _).trans_lt <|
    max_lt Cardinal.aleph0_lt_continuum h3

theorem mk_idx : #Idx = 𝔠 := by
  change #((Fin 2 × ℕ) ⊕ Kap) = 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, mk_continuumIndex]
  have hc : #(Fin 2 × ℕ) ≤ 𝔠 :=
    (Cardinal.mk_le_aleph0 (α := Fin 2 × ℕ)).trans Cardinal.aleph0_le_continuum
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum hc

theorem mk_free : #Free = 𝔠 := by
  have : Infinite Idx := Cardinal.aleph0_le_mk_iff.mp <| by
    simpa only [mk_idx] using Cardinal.aleph0_le_continuum
  change #(Idx →₀ ℤ) = 𝔠
  rw [Cardinal.mk_finsupp_of_infinite, mk_idx, Cardinal.mk_int]
  exact max_eq_left Cardinal.aleph0_le_continuum

theorem mk_seq : #Seq = 𝔠 := by
  apply le_antisymm
  · refine (Cardinal.mk_subtype_le _).trans_eq ?_
    rw [Cardinal.mk_arrow, mk_free, Cardinal.mk_nat]
    simpa only [Cardinal.lift_id] using Cardinal.continuum_power_aleph0
  · rw [← mk_continuumIndex]
    let f : Kap → Seq := fun α =>
      ⟨fun n => Finsupp.single (genIdx α) (n : ℤ), fun m n h => by
        simpa using congrArg (fun z : Free => z (genIdx α)) h⟩
    refine Cardinal.mk_le_of_injective (f := f) fun α β h => ?_
    have h1 := congrArg (fun s : Seq => s.val 1 (genIdx α)) h
    by_contra hne
    have hne' : genIdx β ≠ genIdx α := fun e => hne (genIdx_injective e).symm
    simp only [Nat.cast_one, Finsupp.single_eq_same, ne_eq, hne', not_false_eq_true,
        Finsupp.single_eq_of_ne', one_ne_zero, f] at h1

/-! ## Bookkeeping -/

/-- A fixed bijection of `Kap` with the injective sequences of the free group. -/
def enumEquiv : Kap ≃ Seq :=
  Classical.choice (Cardinal.eq.mp (mk_continuumIndex.trans mk_seq.symm))

/-- A fixed surjection of `Kap` onto the injective sequences of the free group. -/
def enum : Kap → Seq := enumEquiv

theorem enum_surjective : Function.Surjective enum :=
  enumEquiv.surjective

theorem mk_kap_prod : #(Kap × Kap) = 𝔠 := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, mk_continuumIndex]
  exact Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

/-- A fixed bijection of `Kap` with `Kap × Kap`. -/
def pairEquiv : Kap ≃ Kap × Kap :=
  Classical.choice (Cardinal.eq.mp (mk_continuumIndex.trans mk_kap_prod.symm))

/-- The sequence handled at stage `α`. -/
def stageSeq (α : Kap) : Seq := enum (pairEquiv α).fst

theorem exists_stageSeq_eq_notMem (h : Seq) {Y : Set Kap} (hY : #Y < 𝔠) :
    ∃ α, α ∉ Y ∧ stageSeq α = h := by
  obtain ⟨γ, hγ⟩ := enum_surjective h
  let f : Kap → Kap := fun β => pairEquiv.symm (γ, β)
  have hf : Function.Injective f := fun a b hab => by
    simpa only [EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq, true_and, f] using hab
  have hrange : ¬ Set.range f ⊆ Y := by
    intro hsub
    have := (Cardinal.mk_le_mk_of_subset hsub).trans_lt hY
    rw [Cardinal.mk_range_eq f hf, mk_continuumIndex] at this
    exact lt_irrefl _ this
  obtain ⟨_, ⟨β, rfl⟩, hβ⟩ := Set.not_subset.mp hrange
  exact ⟨f β, hβ, by simp only [stageSeq, Equiv.apply_symm_apply, hγ, f]⟩

theorem exists_stageSeq_eq (h : Seq) (β : Kap) : ∃ α, β < α ∧ stageSeq α = h := by
  obtain ⟨α, hα, he⟩ := exists_stageSeq_eq_notMem h (mk_Iic_kap_lt β)
  exact ⟨α, not_le.mp hα, he⟩

open scoped Classical in
/-- The task attached to the generator `genIdx α`: the sequence `stageSeq α` when all of its
supports lie below `genIdx α`. -/
def task (α : Kap) : Option Seq :=
  if ∀ k, ↑((stageSeq α).val k).support ⊆ Set.Iio (genIdx α) then some (stageSeq α) else none

theorem task_support {α : Kap} {h : Seq} (hα : task α = some h) (k : ℕ) :
    ↑(h.val k).support ⊆ Set.Iio (genIdx α) := by
  unfold task at hα
  split_ifs at hα with hc
  cases hα
  exact hc k

theorem exists_task_eq (h : Seq) {Y : Set Kap} (hY : #Y < 𝔠) :
    ∃ ρ, ρ ∉ Y ∧ task ρ = some h := by
  let C : Set Kap := ⋃ k, genIdx ⁻¹' ↑(h.val k).support
  have hC : C.Countable := Set.countable_iUnion fun k =>
    ((h.val k).support.finite_toSet.preimage genIdx_injective.injOn).countable
  obtain ⟨β, hβ⟩ := exists_gt_of_countable hC
  have hY' : #(Y ∪ Set.Iic β : Set Kap) < 𝔠 :=
    (Cardinal.mk_union_le _ _).trans_lt <|
      Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hY (mk_Iic_kap_lt β)
  obtain ⟨ρ, hρ, he⟩ := exists_stageSeq_eq_notMem h hY'
  have hβρ : β < ρ := not_le.mp fun hle => hρ (Or.inr hle)
  refine ⟨ρ, fun hy => hρ (Or.inl hy), ?_⟩
  have hsupp : ∀ k, ↑((stageSeq ρ).val k).support ⊆ Set.Iio (genIdx ρ) := by
    intro k x hx
    rw [he] at hx
    rcases idx_cases x with ⟨p, rfl⟩ | ⟨γ, rfl⟩
    · exact badIdx_lt_genIdx p ρ
    · exact genIdx_lt_genIdx.mpr ((hβ γ (Set.mem_iUnion.mpr ⟨k, hx⟩)).trans hβρ)
  rw [task]
  split_ifs with hc
  · rw [he]
  · exact absurd hsupp hc

end

end TopologyByExample.Tomita

end
end _Consolidated_003

-- Source: TbeOp0051/LimitSeparation.lean
section _Consolidated_004

/-!
# Tomita's construction: limits of the bad sequences

Given a `TestEmbedding E` of the free group into a topological group, the test characters
separate the possible limits of integer combinations of the two bad sequences:

* `notMem_supported_range_badIdx`: along a free ultrafilter, a limit of a nonzero combination
  `r 0 • bad 0 i + r 1 • bad 1 i` is never supported on the indices of the bad sequences;
* `comboLimit_ne`: limits of combinations along two different ultrafilters are different, as
  soon as the second combination is nonzero.

Consequently no free ultrafilter is "bad" for the set of bad indices
(`badUltrafilters_range_badIdx`), and there are at most as many bad ultrafilters for `I` as
elements of the free group supported in `I` (`mk_badUltrafilters_le`). This is Step 5 of the
proof of the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like ZFC theorem for small
powers of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259
(2019) 347–364; we use a single coordinate of the circle where Tomita uses an independent set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

/-- For every nonzero integer `m` some point of the circle is not killed by `m`. -/
theorem exists_zsmul_ne_zero (m : ℤ) (hm : m ≠ 0) : ∃ a : UnitAddCircle, m • a ≠ 0 := by
  refine ⟨((1 / (2 * m) : ℝ) : UnitAddCircle), ?_⟩
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, Ne, AddCircle.coe_eq_zero_iff]
  rintro ⟨k, hk⟩
  have hm' : (m : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hm
  have h2 : (k : ℝ) * 2 = 1 := by
    field_simp at hk
    simpa only [zsmul_eq_mul, mul_one] using hk
  have h3 : (k * 2 : ℤ) = 1 := by exact_mod_cast h2
  omega

open Classical in
/-- The test direction equal to `a` at the coordinates `(m, i)` with `i ∈ B`, and `0`
elsewhere. -/
def dirOn (m : Fin 2) (B : Set ℕ) (a : UnitAddCircle) : Dir :=
  fun q => if q.1 = m ∧ q.2 ∈ B then a else 0

variable {P : Type} [AddCommGroup P] [TopologicalSpace P] (E : TestEmbedding P)

/-- The test character on a combination of the bad sequences. -/
theorem χ_combo (D : Dir) (r : Fin 2 → ℤ) (i : ℕ) :
    E.χ D (E.e (r 0 • bad 0 i + r 1 • bad 1 i)) = r 0 • D (0, i) + r 1 • D (1, i) := by
  simp only [Fin.isValue, map_add, map_zsmul, E.χ_bad]

/-- The test character on a multiple of a bad generator. -/
theorem χ_single (D : Dir) (q : Fin 2 × ℕ) (k : ℤ) :
    E.χ D (E.e (Finsupp.single (badIdx q) k)) = k • D q := by
  have : Finsupp.single (badIdx q) k = k • bad q.1 q.2 := by
    simp only [bad, Prod.mk.eta, Finsupp.smul_single, Int.zsmul_eq_mul, mul_one]
  rw [this, map_zsmul, map_zsmul, E.χ_bad]

/-- Applying a test character to a combination limit. -/
theorem tendsto_χ_of_isComboLimit {U : Ultrafilter ℕ} {r : Fin 2 → ℤ} {ℓ : Free}
    (h : IsComboLimit E U r ℓ) (D : Dir) :
    Tendsto (fun i => r 0 • D (0, i) + r 1 • D (1, i)) (U : Filter ℕ) (𝓝 (E.χ D (E.e ℓ))) := by
  have := ((E.χ_continuous D).tendsto _).comp h
  simpa only [Fin.isValue, map_add, map_zsmul, Function.comp_def, E.χ_bad] using this

/-- The character `χ (dirOn m B a)` at a combination limit along an ultrafilter containing `B`. -/
theorem χ_dirOn_of_mem {U : Ultrafilter ℕ} {r : Fin 2 → ℤ} {ℓ : Free}
    (h : IsComboLimit E U r ℓ) (m : Fin 2) {B : Set ℕ} (hB : B ∈ U) (a : UnitAddCircle) :
    E.χ (dirOn m B a) (E.e ℓ) = r m • a := by
  refine tendsto_nhds_unique (tendsto_χ_of_isComboLimit E h _) (tendsto_const_nhds.congr' ?_)
  filter_upwards [hB] with i hi
  fin_cases m <;> simp [dirOn, hi]

/-- The character `χ (dirOn m B a)` vanishes at a combination limit along an ultrafilter
containing the complement of `B`. -/
theorem χ_dirOn_of_compl_mem {U : Ultrafilter ℕ} {r : Fin 2 → ℤ} {ℓ : Free}
    (h : IsComboLimit E U r ℓ) (m : Fin 2) {B : Set ℕ} (hB : Bᶜ ∈ U) (a : UnitAddCircle) :
    E.χ (dirOn m B a) (E.e ℓ) = 0 := by
  refine tendsto_nhds_unique (tendsto_χ_of_isComboLimit E h _) (tendsto_const_nhds.congr' ?_)
  filter_upwards [hB] with i hi
  simp only [Set.mem_compl_iff] at hi
  simp only [Fin.isValue, dirOn, hi, and_false, ↓reduceIte, smul_zero, add_zero]

/-- (5a) Along a free ultrafilter, a limit of a nonzero combination of the bad sequences is not
supported on the bad indices. -/
theorem notMem_supported_range_badIdx {U : Ultrafilter ℕ} (hU : (U : Filter ℕ) ≤ cofinite)
    {r : Fin 2 → ℤ} (hr : r ≠ 0) {ℓ : Free} (h : IsComboLimit E U r ℓ) :
    ℓ ∉ supported (Set.range badIdx) := by
  intro hℓ
  by_cases h0 : ℓ = 0
  · obtain ⟨m, hm⟩ : ∃ m, r m ≠ 0 := by
      by_contra! H
      exact hr (funext H)
    obtain ⟨a, ha⟩ := exists_zsmul_ne_zero _ hm
    have := χ_dirOn_of_mem E h m Filter.univ_mem a
    rw [h0, map_zero, map_zero] at this
    exact ha this.symm
  · obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.mpr h0
    obtain ⟨p, rfl⟩ := mem_supported.mp hℓ hx
    obtain ⟨a, ha⟩ := exists_zsmul_ne_zero _ (Finsupp.mem_support_iff.mp hx)
    have hB : ({p.2} : Set ℕ)ᶜ ∈ U := hU (Set.finite_singleton _).compl_mem_cofinite
    have h1 := χ_dirOn_of_compl_mem E h p.1 hB a
    have hsum : E.χ (dirOn p.1 {p.2} a) (E.e ℓ) =
        ∑ x ∈ ℓ.support, E.χ (dirOn p.1 {p.2} a) (E.e (Finsupp.single x (ℓ x))) := by
      conv_lhs => rw [← Finsupp.sum_single ℓ]
      rw [Finsupp.sum, map_sum, map_sum]
    apply ha
    rw [← h1, hsum, Finset.sum_eq_single (badIdx p)]
    · rw [χ_single]
      simp only [dirOn, Set.mem_singleton_iff, and_self, ↓reduceIte]
    · intro y hy hyp
      obtain ⟨q, rfl⟩ := mem_supported.mp hℓ hy
      rw [χ_single]
      have hq : q ≠ p := fun hq => hyp (hq ▸ rfl)
      have : ¬ (q.1 = p.1 ∧ q.2 ∈ ({p.2} : Set ℕ)) := by
        rintro ⟨h1, h2⟩
        exact hq (Prod.ext h1 h2)
      unfold dirOn
      simp only [this, ↓reduceIte, smul_zero]
    · intro hp
      exact absurd hx hp

/-- (5b) Limits of combinations of the bad sequences along different ultrafilters differ, provided
the second combination is nonzero. -/
theorem comboLimit_ne {U U' : Ultrafilter ℕ} (hUU' : U ≠ U') {r r' : Fin 2 → ℤ} (hr' : r' ≠ 0)
    {ℓ ℓ' : Free} (h : IsComboLimit E U r ℓ) (h' : IsComboLimit E U' r' ℓ') : ℓ ≠ ℓ' := by
  rintro rfl
  obtain ⟨B, hB', hB⟩ : ∃ B, B ∈ U' ∧ B ∉ U := by
    by_contra! H
    exact hUU' (Ultrafilter.eq_of_le fun B hB => H B hB)
  obtain ⟨m, hm⟩ : ∃ m, r' m ≠ 0 := by
    by_contra! H
    exact hr' (funext H)
  obtain ⟨a, ha⟩ := exists_zsmul_ne_zero _ hm
  have h1 := χ_dirOn_of_compl_mem E h m (Ultrafilter.compl_mem_iff_notMem.mpr hB) a
  have h2 := χ_dirOn_of_mem E h' m hB' a
  exact ha (h2.symm.trans h1)

/-- If both bad sequences converge, every combination of them converges to the corresponding
combination of the limits. -/
theorem isComboLimit_of_tendsto [IsTopologicalAddGroup P] {U : Ultrafilter ℕ} {ℓ₀ ℓ₁ : Free}
    (h₀ : Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)))
    (h₁ : Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁))) (r : Fin 2 → ℤ) :
    IsComboLimit E U r (r 0 • ℓ₀ + r 1 • ℓ₁) := by
  unfold IsComboLimit
  simp only [map_add, map_zsmul]
  exact (((continuous_zsmul _).tendsto _).comp h₀).add (((continuous_zsmul _).tendsto _).comp h₁)

/-- Bad ultrafilters are monotone in the index set. -/
theorem badUltrafilters_mono {I I' : Set Idx} (h : I ⊆ I') :
    badUltrafilters E I ⊆ badUltrafilters E I' := by
  rintro U ⟨hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, hs⟩
  exact ⟨hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, (Finsupp.supported_mono (R := ℤ) (M := ℤ) h) hs⟩

/-- No free ultrafilter is bad for the set of bad indices. -/
theorem badUltrafilters_range_badIdx [IsTopologicalAddGroup P] :
    badUltrafilters E (Set.range badIdx) = ∅ := by
  ext U
  simp only [Set.mem_empty_iff_false, iff_false]
  rintro ⟨hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, hs⟩
  exact notMem_supported_range_badIdx E hU hr (isComboLimit_of_tendsto E h₀ h₁ r) hs

/-- There are at most as many bad ultrafilters for `I` as elements supported in `I`. -/
theorem mk_badUltrafilters_le [IsTopologicalAddGroup P] (I : Set Idx) :
    #(badUltrafilters E I) ≤ #(supported I) := by
  have key : ∀ U : badUltrafilters E I, ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ ∃ ℓ : supported I,
      IsComboLimit E U r ℓ := by
    rintro ⟨U, hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, hs⟩
    exact ⟨r, hr, ⟨_, hs⟩, isComboLimit_of_tendsto E h₀ h₁ r⟩
  choose r hr ℓ hℓ using key
  refine Cardinal.mk_le_of_injective (f := ℓ) fun U U' hUU' => ?_
  by_contra hne
  exact comboLimit_ne E (fun h => hne (Subtype.ext h)) (hr U') (hℓ U) (hℓ U')
    (congrArg Subtype.val hUU')

/-- The limit of a bad sequence through `e` is unique. -/
theorem tendsto_bad_unique [T2Space P] {U : Ultrafilter ℕ} {n : Fin 2} {ℓ ℓ' : Free}
    (h : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ)))
    (h' : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ'))) : ℓ = ℓ' :=
  E.e_injective (tendsto_nhds_unique h h')

end

end TopologyByExample.Tomita

end
end _Consolidated_004

-- Source: TbeOp0051/Refinement.lean
section _Consolidated_005

/-!
# Tomita's construction: the embedding of the free group

This file carries out the two recursive constructions of the proof of the case `M = 1` of
Theorem 10 of A. H. Tomita, *A van Douwen-like ZFC theorem for small powers of countably compact
groups without non-trivial convergent sequences*, Topology Appl. 259 (2019) 347–364 (the analogues
of his Propositions 7 and 9). Departures, which are ours: the generators are chosen using
torsion-freeness of `H` (see `ClusterPoints`) instead of his Proposition 6; the characters are
indexed by `D : Fin 2 × ℕ → ℝ/ℤ` instead of functions on `ω × ω`, and are defined on the free group
by their values on its basis, so no divisibility of the circle is used.

Let `H` be a Hausdorff countably compact torsion-free abelian topological group in which every
convergent sequence is eventually constant.

* Generators `gen s : H`, `s : Idx`, are chosen by well-founded recursion: `gen s` is a cluster
  point of the sequence `k ↦ ∑ (task α k) t • gen t` when `s = genIdx α` and this sequence is
  injective (and of a fixed injective sequence otherwise), no nonzero multiple of which lies in
  the subgroup generated by the earlier generators (`exists_clusterPt_not_zsmul_mem`). The
  generators are therefore independent, and the induced homomorphism `ι` of the free group into
  `H` is injective; along a free ultrafilter `taskUltrafilter ρ` the sequence `ι ∘ task ρ`
  converges to `gen (genIdx ρ)`.
* For each `D : Dir` a homomorphism `φ D` of the free group into `ℝ/ℤ` is defined by recursion:
  it takes the value `D p` at the generator `badIdx p`, and at `genIdx ρ` the limit along
  `taskUltrafilter ρ` of its values on the task sequence (which exists since `ℝ/ℤ` is compact).
* `refinedEmbedding` is `v ↦ (ι v, (φ D v)_D)`, an injective homomorphism into
  `H × (Dir → ℝ/ℤ)` with the evaluation characters, and `tendsto_task` records that the image of
  every task sequence converges along `taskUltrafilter ρ` to the image of `genIdx ρ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Set
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

/-! ## Masked histories -/

/-- The restriction of a history `f` to the indices below `s` (zero elsewhere). -/
def mask {β : Type} [Zero β] (s : Idx) (f : Idx → β) : Idx → β :=
  fun t => if t < s then f t else 0

theorem linearCombination_mask {β : Type} [AddCommGroup β] {s : Idx} (f : Idx → β) {v : Free}
    (hv : v ∈ supported (Set.Iio s)) :
    Finsupp.linearCombination ℤ (mask s f) v = Finsupp.linearCombination ℤ f v := by
  rw [mem_supported] at hv
  simp only [Finsupp.linearCombination_apply, Finsupp.sum]
  refine Finset.sum_congr rfl fun t ht => ?_
  simp only [mask, show t < s from hv ht, ↓reduceIte]

/-- The generator attached to an index, if it is a `genIdx`. -/
def idxGen (s : Idx) : Option Kap := Sum.elim (fun _ => none) some (ofLex s)

theorem idxGen_genIdx (α : Kap) : idxGen (genIdx α) = some α := rfl

theorem idxGen_badIdx (p : Fin 2 × ℕ) : idxGen (badIdx p) = none := rfl

/-- The task sequence attached to the index `s`, if any. -/
def idxTask (s : Idx) : Option Seq := (idxGen s).bind task

/-! ## The generators -/

variable {H : Type} [AddCommGroup H] [TopologicalSpace H] [IsTopologicalAddGroup H]
  [T2Space H] [CountablyCompactSpace H] [Infinite H]
  (hconv : ∀ (s : ℕ → H) (x : H), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
  (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b)

/-- A fixed injective sequence in `H`. -/
def baseSeq (H : Type) [Infinite H] : ℕ → H := Infinite.natEmbedding H

omit [AddCommGroup H] [TopologicalSpace H] [IsTopologicalAddGroup H] [T2Space H]
  [CountablyCompactSpace H] in
theorem baseSeq_injective : Function.Injective (baseSeq H) :=
  (Infinite.natEmbedding H).injective

/-- The candidate sequence at stage `s` with history `prev`. -/
def candSeq (s : Idx) (prev : Idx → H) : ℕ → H :=
  (idxTask s).elim (baseSeq H) fun h k => Finsupp.linearCombination ℤ prev (h.val k)

open scoped Classical in
/-- The candidate sequence, replaced by `baseSeq` when it is not injective. -/
def candInj (s : Idx) (prev : Idx → H) : ℕ → H :=
  if Function.Injective (candSeq s prev) then candSeq s prev else baseSeq H

omit [TopologicalSpace H] [IsTopologicalAddGroup H] [T2Space H] [CountablyCompactSpace H] in
theorem candInj_injective (s : Idx) (prev : Idx → H) : Function.Injective (candInj s prev) := by
  unfold candInj
  split_ifs with h
  · exact h
  · exact baseSeq_injective

/-- The subgroup generated by the earlier generators. -/
def earlier (s : Idx) (prev : Idx → H) : Set H :=
  Finsupp.linearCombination ℤ prev '' (supported (Set.Iio s) : Set Free)

omit [TopologicalSpace H] [IsTopologicalAddGroup H] [T2Space H] [CountablyCompactSpace H]
  [Infinite H] in
theorem mk_earlier_lt (s : Idx) (prev : Idx → H) : #(earlier s prev) < 𝔠 :=
  Cardinal.mk_image_le.trans_lt (mk_supported_lt (mk_Iio_idx_lt s))

include hconv htf in
theorem exists_step (s : Idx) (prev : Idx → H) :
    ∃ a, MapClusterPt a atTop (candInj s prev) ∧ ∀ n : ℤ, n ≠ 0 → n • a ∉ earlier s prev :=
  exists_clusterPt_not_zsmul_mem hconv htf (candInj_injective s prev) (mk_earlier_lt s prev)

/-- One step of the recursion defining the generators. -/
def stepGen (s : Idx) (prev : Idx → H) : H := (exists_step hconv htf s prev).choose

theorem stepGen_spec (s : Idx) (prev : Idx → H) :
    MapClusterPt (stepGen hconv htf s prev) atTop (candInj s prev) ∧
      ∀ n : ℤ, n ≠ 0 → n • stepGen hconv htf s prev ∉ earlier s prev :=
  (exists_step hconv htf s prev).choose_spec

/-- The generators. -/
def gen : Idx → H :=
  wellFounded_lt.fix fun s g => stepGen hconv htf s fun t => if h : t < s then g t h else 0

theorem gen_eq (s : Idx) : gen hconv htf s = stepGen hconv htf s (mask s (gen hconv htf)) := by
  rw [gen, WellFounded.fix_eq]
  rfl

/-- The homomorphism of the free group into `H` induced by the generators. -/
def iota : Free →ₗ[ℤ] H := Finsupp.linearCombination ℤ (gen hconv htf)

theorem iota_injective : Function.Injective (iota hconv htf) := by
  classical
  refine (injective_iff_map_eq_zero (iota hconv htf).toAddMonoidHom).mpr fun v hv => ?_
  by_contra hne
  have hsupp : v.support.Nonempty := Finsupp.support_nonempty_iff.mpr hne
  set s := v.support.max' hsupp
  have hs : v s ≠ 0 := Finsupp.mem_support_iff.mp (v.support.max'_mem hsupp)
  set v' := v.erase s
  have hv' : v' ∈ supported (Set.Iio s) := by
    rw [mem_supported]
    intro t ht
    rw [Finset.mem_coe, Finsupp.support_erase, Finset.mem_erase] at ht
    exact lt_of_le_of_ne (v.support.le_max' t ht.2) ht.1
  have hsplit : v = v' + Finsupp.single s (v s) := (Finsupp.erase_add_single s v).symm
  have h1 : v s • gen hconv htf s = Finsupp.linearCombination ℤ (gen hconv htf) (-v') := by
    have : iota hconv htf v = iota hconv htf v' + v s • gen hconv htf s := by
      conv_lhs => rw [hsplit]
      simp only [iota, map_add, Finsupp.linearCombination_single]
    rw [map_neg, eq_neg_iff_add_eq_zero, add_comm]
    change iota hconv htf v' + _ = 0
    rw [← this]
    exact hv
  have h2 := (stepGen_spec hconv htf s (mask s (gen hconv htf))).2 (v s) hs
  rw [← gen_eq] at h2
  apply h2
  refine ⟨-v', neg_mem hv', ?_⟩
  rw [linearCombination_mask _ (neg_mem hv'), h1]

theorem idxTask_genIdx {ρ : Kap} {h : Seq} (hρ : task ρ = some h) :
    idxTask (genIdx ρ) = some h := by
  simp only [idxTask, idxGen_genIdx, Option.bind_some, hρ]

theorem mapClusterPt_task {ρ : Kap} {h : Seq} (hρ : task ρ = some h) :
    MapClusterPt (gen hconv htf (genIdx ρ)) atTop (fun k => iota hconv htf (h.val k)) := by
  have hc : candSeq (genIdx ρ) (mask (genIdx ρ) (gen hconv htf)) =
      fun k => iota hconv htf (h.val k) := by
    funext k
    simp only [candSeq, idxTask_genIdx hρ, Option.elim_some]
    exact linearCombination_mask _ (mem_supported.mpr (task_support hρ k))
  have hinj : Function.Injective (fun k => iota hconv htf (h.val k)) :=
    (iota_injective hconv htf).comp h.property
  have hci : candInj (genIdx ρ) (mask (genIdx ρ) (gen hconv htf)) =
      fun k => iota hconv htf (h.val k) := by
    rw [candInj, ite_eq_left (hc ▸ hinj), hc]
  have := (stepGen_spec hconv htf (genIdx ρ) (mask (genIdx ρ) (gen hconv htf))).1
  rwa [← gen_eq, hci] at this

/-! ## The task ultrafilters -/

open scoped Classical in
/-- A free ultrafilter along which the image of the task sequence of `ρ` converges to the
generator `gen (genIdx ρ)`. -/
def taskUltrafilter (ρ : Kap) : Ultrafilter ℕ :=
  if hex : ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ ∀ h : Seq, task ρ = some h →
      Tendsto (fun k => iota hconv htf (h.val k)) (U : Filter ℕ) (𝓝 (gen hconv htf (genIdx ρ)))
  then hex.choose else Filter.hyperfilter ℕ

theorem taskUltrafilter_le_cofinite (ρ : Kap) :
    (taskUltrafilter hconv htf ρ : Filter ℕ) ≤ cofinite := by
  unfold taskUltrafilter
  split_ifs with hex
  · exact hex.choose_spec.1
  · exact Filter.hyperfilter_le_cofinite

theorem tendsto_iota_task {ρ : Kap} {h : Seq} (hρ : task ρ = some h) :
    Tendsto (fun k => iota hconv htf (h.val k)) (taskUltrafilter hconv htf ρ : Filter ℕ)
      (𝓝 (gen hconv htf (genIdx ρ))) := by
  have hex : ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ ∀ h : Seq, task ρ = some h →
      Tendsto (fun k => iota hconv htf (h.val k)) (U : Filter ℕ)
        (𝓝 (gen hconv htf (genIdx ρ))) := by
    obtain ⟨U, hU, hT⟩ := exists_free_ultrafilter_of_mapClusterPt (mapClusterPt_task hconv htf hρ)
    refine ⟨U, hU, fun h' hρ' => ?_⟩
    rw [hρ] at hρ'
    cases hρ'
    exact hT
  unfold taskUltrafilter
  rw [dite_eq_left hex]
  exact hex.choose_spec.2 h hρ

/-! ## The characters -/

/-- One step of the recursion defining the values of the character `φ D` on the generators. -/
def stepPsi (D : Dir) (s : Idx) (prev : Idx → UnitAddCircle) : UnitAddCircle :=
  Sum.elim (fun p => D (ofLex p))
    (fun α => (task α).elim 0 fun h =>
      limUnder (taskUltrafilter hconv htf α : Filter ℕ)
        fun k => Finsupp.linearCombination ℤ prev (h.val k))
    (ofLex s)

/-- The values of the character `φ D` on the generators. -/
def psi (D : Dir) : Idx → UnitAddCircle :=
  wellFounded_lt.fix fun s g => stepPsi hconv htf D s fun t => if h : t < s then g t h else 0

theorem psi_eq (D : Dir) (s : Idx) :
    psi hconv htf D s = stepPsi hconv htf D s (mask s (psi hconv htf D)) := by
  rw [psi, WellFounded.fix_eq]
  rfl

/-- The character of the free group determined by `D`. -/
def phi (D : Dir) : Free →ₗ[ℤ] UnitAddCircle := Finsupp.linearCombination ℤ (psi hconv htf D)

theorem phi_single_badIdx (D : Dir) (p : Fin 2 × ℕ) :
    phi hconv htf D (Finsupp.single (badIdx p) 1) = D p := by
  rw [phi, Finsupp.linearCombination_single, one_smul, psi_eq]
  rfl

theorem tendsto_phi_task (D : Dir) {ρ : Kap} {h : Seq} (hρ : task ρ = some h) :
    Tendsto (fun k => phi hconv htf D (h.val k)) (taskUltrafilter hconv htf ρ : Filter ℕ)
      (𝓝 (psi hconv htf D (genIdx ρ))) := by
  set U := taskUltrafilter hconv htf ρ
  set g : ℕ → UnitAddCircle := fun k =>
    Finsupp.linearCombination ℤ (mask (genIdx ρ) (psi hconv htf D)) (h.val k)
  have hg : (fun k => phi hconv htf D (h.val k)) = g := by
    funext k
    exact (linearCombination_mask _ (mem_supported.mpr (task_support hρ k))).symm
  have hval : psi hconv htf D (genIdx ρ) = limUnder (U : Filter ℕ) g := by
    rw [psi_eq]
    change (task ρ).elim 0 _ = _
    rw [hρ]
    rfl
  rw [hg, hval]
  apply tendsto_nhds_limUnder
  obtain ⟨a, -, ha⟩ := isCompact_univ.ultrafilter_le_nhds (U.map g) (by simp)
  exact ⟨a, ha⟩

/-! ## The embedding -/

/-- The embedding `v ↦ (ι v, (φ D v)_D)` of the free group into `H × (Dir → ℝ/ℤ)`, with the
evaluation characters. -/
def refinedEmbedding : TestEmbedding (H × (Dir → UnitAddCircle)) where
  e := (iota hconv htf).toAddMonoidHom.prod
    (AddMonoidHom.pi fun D => (phi hconv htf D).toAddMonoidHom)
  e_injective := fun _ _ hvw => iota_injective hconv htf (congrArg Prod.fst hvw)
  χ D := (Pi.evalAddMonoidHom (fun _ : Dir => UnitAddCircle) D).comp
    (AddMonoidHom.snd H (Dir → UnitAddCircle))
  χ_continuous D := (continuous_apply D).comp continuous_snd
  χ_bad D n i := phi_single_badIdx hconv htf D (n, i)

theorem tendsto_task {ρ : Kap} {h : Seq} (hρ : task ρ = some h) :
    Tendsto (fun k => (refinedEmbedding hconv htf).e (h.val k))
      (taskUltrafilter hconv htf ρ : Filter ℕ)
      (𝓝 ((refinedEmbedding hconv htf).e (Finsupp.single (genIdx ρ) 1))) := by
  have h1 : iota hconv htf (Finsupp.single (genIdx ρ) 1) = gen hconv htf (genIdx ρ) := by
    simp only [iota, Finsupp.linearCombination_single, one_smul]
  have h2 (D : Dir) : phi hconv htf D (Finsupp.single (genIdx ρ) 1) =
      psi hconv htf D (genIdx ρ) := by
    simp only [phi, Finsupp.linearCombination_single, one_smul]
  refine Tendsto.prodMk_nhds ?_ (tendsto_pi_nhds.mpr fun D => ?_)
  · change Tendsto (fun k => iota hconv htf (h.val k)) _
      (𝓝 (iota hconv htf (Finsupp.single (genIdx ρ) 1)))
    rw [h1]
    exact tendsto_iota_task hconv htf hρ
  · change Tendsto (fun k => phi hconv htf D (h.val k)) _
      (𝓝 (phi hconv htf D (Finsupp.single (genIdx ρ) 1)))
    rw [h2]
    exact tendsto_phi_task hconv htf D hρ

end

end TopologyByExample.Tomita

end
end _Consolidated_005

-- Source: TbeOp0051/Thinning.lean
section _Consolidated_006

/-!
# Tomita's construction: thinning the index set

Given a `TestEmbedding E` of the free group into a Hausdorff abelian topological group, we choose
by transfinite recursion over `Kap` a set `I` of generator indices, containing all the indices of
the two bad sequences, such that

* every injective sequence supported in `I` is the task of some stage `ρ` with `genIdx ρ ∈ I`;
* along no free ultrafilter do both bad sequences converge (through `e`) to images of elements
  supported in `I`.

At stage `α` the recursion looks at the sequence `stageSeq α`; if all its supports lie among the
indices chosen so far, it adds a generator `genIdx σ` whose task is that sequence, avoiding a set
`Jpre` of fewer than continuum forbidden indices. The forbidden indices are witnesses: for each
free ultrafilter `U` that first becomes bad (in the sense of `badUltrafilters`) at a stage `μ`,
some index in the support of one of the two limits that has not been chosen up to stage `μ`
(`wit`). Such a witness exists because a bad ultrafilter for the indices chosen up to `μ` would
otherwise, after eliminating the generator added at stage `μ`, be bad at an earlier stage or for
the bad indices alone. Since a witness is never chosen later, the limits of the bad sequences
along any free ultrafilter cannot both be supported in the final set.

This is Step 6 of the proof of the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like
ZFC theorem for small powers of countably compact groups without non-trivial convergent
sequences*, Topology Appl. 259 (2019) 347–364 (arXiv:1909.03357). Tomita's conditions on the
recursion are reorganised here as the existence of witnesses (`wit_spec`), the fact that they are
never chosen (`wit_notMem_thinSet`) and the cardinal bounds (`mk_Ipre_lt`, `mk_Jpre_lt`); the
bookkeeping by `stageSeq` replaces Tomita's choice of the least admissible index.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

variable {P : Type} [AddCommGroup P] [TopologicalSpace P] (E : TestEmbedding P)

/-! ## Chosen limits of the bad sequences -/

open scoped Classical in
/-- A chosen limit (through `e`) of the `n`-th bad sequence along `U`, if there is one. -/
def badLim (n : Fin 2) (U : Ultrafilter ℕ) : Free :=
  if h : ∃ ℓ, Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ)) then h.choose else 0

/-- The chosen limit is a limit as soon as there is one. -/
theorem tendsto_badLim {n : Fin 2} {U : Ultrafilter ℕ} {ℓ : Free}
    (h : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ))) :
    Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e (badLim E n U))) := by
  have h' : ∃ ℓ, Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ)) := ⟨ℓ, h⟩
  rw [badLim, dite_eq_left h']
  exact h'.choose_spec

/-- In a Hausdorff group the chosen limit is the limit. -/
theorem badLim_eq [T2Space P] {n : Fin 2} {U : Ultrafilter ℕ} {ℓ : Free}
    (h : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ))) : badLim E n U = ℓ :=
  tendsto_bad_unique E (tendsto_badLim E h) h

/-- Once `U` is bad for some index set, it is bad for `I` exactly when a nonzero combination of
the chosen limits is supported in `I`. -/
theorem mem_badUltrafilters_iff [T2Space P] {I I' : Set Idx} {U : Ultrafilter ℕ}
    (hU : U ∈ badUltrafilters E I') :
    U ∈ badUltrafilters E I ↔
      ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ r 0 • badLim E 0 U + r 1 • badLim E 1 U ∈ supported I := by
  obtain ⟨hc, ℓ₀, ℓ₁, h₀, h₁, -⟩ := hU
  constructor
  · rintro ⟨-, m₀, m₁, g₀, g₁, r, hr, hs⟩
    rw [badLim_eq E g₀, badLim_eq E g₁]
    exact ⟨r, hr, hs⟩
  · rintro ⟨r, hr, hs⟩
    exact ⟨hc, _, _, tendsto_badLim E h₀, tendsto_badLim E h₁, r, hr, hs⟩

/-! ## Histories -/

/-- The generator indices chosen at the stages in `S` by the history `r`. -/
def chosen (r : Kap → Option Kap) (S : Set Kap) : Set Idx :=
  {x | ∃ ν ∈ S, ∃ σ, r ν = some σ ∧ x = genIdx σ}

/-- The indices available after stage `μ`: the bad indices and those chosen up to `μ`. -/
def Ihist (r : Kap → Option Kap) (μ : Kap) : Set Idx :=
  Set.range badIdx ∪ chosen r (Set.Iic μ)

/-- The indices available before stage `α`: the bad indices and those chosen before `α`. -/
def Ipre (r : Kap → Option Kap) (α : Kap) : Set Idx :=
  Set.range badIdx ∪ chosen r (Set.Iio α)

/-- `U` becomes bad exactly at stage `μ` of the history `r`. -/
def IsFirst (r : Kap → Option Kap) (U : Ultrafilter ℕ) (μ : Kap) : Prop :=
  U ∈ badUltrafilters E (Ihist r μ) ∧ ∀ ν < μ, U ∉ badUltrafilters E (Ihist r ν)

open scoped Classical in
/-- An index in the support of one of the chosen limits along `U` that is not available after
stage `μ`, if there is one. -/
def wit (r : Kap → Option Kap) (U : Ultrafilter ℕ) (μ : Kap) : Idx :=
  if h : ∃ s, s ∉ Ihist r μ ∧ (s ∈ (badLim E 0 U).support ∨ s ∈ (badLim E 1 U).support) then
    h.choose
  else badIdx (0, 0)

/-- The indices forbidden at stage `α`: the witnesses of the ultrafilters that became bad before
stage `α`. -/
def Jpre (r : Kap → Option Kap) (α : Kap) : Set Idx :=
  {s | ∃ μ < α, ∃ U, IsFirst E r U μ ∧ s = wit E r U μ}

open scoped Classical in
/-- The choice at stage `α`, given the available indices `A` and the forbidden indices `B`. -/
def stepOf (α : Kap) (A B : Set Idx) : Option Kap :=
  if h : (∀ k, ↑((stageSeq α).val k).support ⊆ A) ∧
      ∃ σ, task σ = some (stageSeq α) ∧ genIdx σ ∉ B then
    some h.2.choose
  else none

/-- The choice at stage `α` given the history `r`. -/
def step (α : Kap) (r : Kap → Option Kap) : Option Kap :=
  stepOf α (Ipre r α) (Jpre E r α)

/-- The history of the recursion. -/
def thinRec : Kap → Option Kap :=
  wellFounded_lt.fix fun α rec => step E α fun ν => if h : ν < α then rec ν h else none

/-- The final index set. -/
def thinSet : Set Idx :=
  Set.range badIdx ∪ chosen (thinRec E) Set.univ

/-! ## The recursion equation -/

/-- The chosen indices depend only on the history at the stages in `S`. -/
theorem chosen_congr {r r' : Kap → Option Kap} {S : Set Kap} (h : ∀ ν ∈ S, r ν = r' ν) :
    chosen r S = chosen r' S := by
  ext x
  constructor
  · rintro ⟨ν, hν, σ, hσ, rfl⟩
    exact ⟨ν, hν, σ, by rw [← h ν hν]; exact hσ, rfl⟩
  · rintro ⟨ν, hν, σ, hσ, rfl⟩
    exact ⟨ν, hν, σ, by rw [h ν hν]; exact hσ, rfl⟩

/-- The chosen indices are monotone in the set of stages. -/
theorem chosen_mono (r : Kap → Option Kap) {S S' : Set Kap} (h : S ⊆ S') :
    chosen r S ⊆ chosen r S' := by
  rintro x ⟨ν, hν, σ, hσ, rfl⟩
  exact ⟨ν, h hν, σ, hσ, rfl⟩

/-- The available indices grow with the stage. -/
theorem Ihist_mono (r : Kap → Option Kap) {ν μ : Kap} (h : ν ≤ μ) : Ihist r ν ⊆ Ihist r μ :=
  Set.union_subset_union_right _ (chosen_mono r (Set.Iic_subset_Iic.mpr h))

/-- Indices available after stage `μ` are available before any later stage. -/
theorem Ihist_subset_Ipre (r : Kap → Option Kap) {μ α : Kap} (h : μ < α) :
    Ihist r μ ⊆ Ipre r α :=
  Set.union_subset_union_right _ (chosen_mono r (Set.Iic_subset_Iio.mpr h))

/-- The indices available before stage `α` depend only on the history before `α`. -/
theorem Ipre_congr {r r' : Kap → Option Kap} {α : Kap} (h : ∀ ν < α, r ν = r' ν) :
    Ipre r α = Ipre r' α := by
  rw [Ipre, Ipre, chosen_congr fun ν hν => h ν hν]

/-- The indices available after stage `μ` depend only on the history up to `μ`. -/
theorem Ihist_congr {r r' : Kap → Option Kap} {μ : Kap} (h : ∀ ν ≤ μ, r ν = r' ν) :
    Ihist r μ = Ihist r' μ := by
  rw [Ihist, Ihist, chosen_congr fun ν hν => h ν hν]

/-- Becoming bad at stage `μ` depends only on the available indices up to `μ`. -/
theorem isFirst_congr {r r' : Kap → Option Kap} {U : Ultrafilter ℕ} {μ : Kap}
    (h : ∀ ν ≤ μ, Ihist r ν = Ihist r' ν) : IsFirst E r U μ ↔ IsFirst E r' U μ := by
  unfold IsFirst
  rw [h μ le_rfl]
  refine and_congr_right' (forall₂_congr fun ν hν => ?_)
  rw [h ν hν.le]

/-- The witness at stage `μ` depends only on the indices available after `μ`. -/
theorem wit_congr {r r' : Kap → Option Kap} {U : Ultrafilter ℕ} {μ : Kap}
    (h : Ihist r μ = Ihist r' μ) : wit E r U μ = wit E r' U μ := by
  unfold wit
  rw [h]

/-- The forbidden indices at stage `α` depend only on the history before `α`. -/
theorem Jpre_congr {r r' : Kap → Option Kap} {α : Kap} (h : ∀ ν < α, r ν = r' ν) :
    Jpre E r α = Jpre E r' α := by
  have hI : ∀ μ < α, Ihist r μ = Ihist r' μ := fun μ hμ =>
    Ihist_congr fun ν hν => h ν (lt_of_le_of_lt hν hμ)
  ext s
  simp only [Jpre, Set.mem_ofPred_eq]
  refine exists_congr fun μ => and_congr_right fun hμ => exists_congr fun U => ?_
  rw [isFirst_congr E fun ν hν => hI ν (lt_of_le_of_lt hν hμ), wit_congr E (hI μ hμ)]

/-- The step at stage `α` depends only on the history before `α`. -/
theorem step_congr {r r' : Kap → Option Kap} {α : Kap} (h : ∀ ν < α, r ν = r' ν) :
    step E α r = step E α r' := by
  rw [step, step, Ipre_congr h, Jpre_congr E h]

/-- The recursion equation. -/
theorem thinRec_eq (α : Kap) : thinRec E α = step E α (thinRec E) := by
  conv_lhs => rw [thinRec, WellFounded.fix_eq]
  refine step_congr E fun ν hν => ?_
  rw [dite_eq_left hν]
  rfl

/-- A choice of the step is a task for the stage's sequence and is not forbidden. -/
theorem stepOf_eq_some {α σ : Kap} {A B : Set Idx} (h : stepOf α A B = some σ) :
    task σ = some (stageSeq α) ∧ genIdx σ ∉ B := by
  unfold stepOf at h
  split_ifs at h with hc
  obtain rfl := Option.some.inj h
  exact hc.2.choose_spec

/-- The step chooses an index when its conditions can be met. -/
theorem exists_stepOf_eq_some {α : Kap} {A B : Set Idx}
    (hA : ∀ k, ↑((stageSeq α).val k).support ⊆ A)
    (hB : ∃ σ, task σ = some (stageSeq α) ∧ genIdx σ ∉ B) : ∃ σ, stepOf α A B = some σ := by
  unfold stepOf
  rw [dite_eq_left ⟨hA, hB⟩]
  exact ⟨_, rfl⟩

/-- A choice of the recursion is a task for the stage's sequence, avoiding the forbidden
indices. -/
theorem thinRec_spec {α σ : Kap} (h : thinRec E α = some σ) :
    task σ = some (stageSeq α) ∧ genIdx σ ∉ Jpre E (thinRec E) α := by
  rw [thinRec_eq, step] at h
  exact stepOf_eq_some h

/-! ## Cardinal bounds -/

/-- Fewer than continuum indices are chosen before any stage. -/
theorem mk_chosen_Iio_lt (r : Kap → Option Kap) (α : Kap) : #(chosen r (Set.Iio α)) < 𝔠 := by
  have hsub : chosen r (Set.Iio α) ⊆
      Set.range (fun ν : Set.Iio α => genIdx ((r ν).getD ν)) := by
    rintro x ⟨ν, hν, σ, hσ, rfl⟩
    exact ⟨⟨ν, hν⟩, by simp only [hσ, Option.getD_some]⟩
  exact (Cardinal.mk_le_mk_of_subset hsub).trans_lt
    (Cardinal.mk_range_le.trans_lt (mk_Iio_kap_lt α))

/-- Fewer than continuum indices are available before any stage. -/
theorem mk_Ipre_lt (r : Kap → Option Kap) (α : Kap) : #(Ipre r α) < 𝔠 :=
  (Cardinal.mk_union_le _ _).trans_lt <| Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum
    mk_range_badIdx_lt (mk_chosen_Iio_lt r α)

/-- An ultrafilter becomes bad at no more than one stage. -/
theorem IsFirst.unique {r : Kap → Option Kap} {U : Ultrafilter ℕ} {μ μ' : Kap}
    (h : IsFirst E r U μ) (h' : IsFirst E r U μ') : μ = μ' := by
  rcases lt_trichotomy μ μ' with hlt | heq | hgt
  · exact absurd h.1 (h'.2 μ hlt)
  · exact heq
  · exact absurd h'.1 (h.2 μ' hgt)

/-- Fewer than continuum indices are forbidden at any stage. -/
theorem mk_Jpre_lt [IsTopologicalAddGroup P] (r : Kap → Option Kap) (α : Kap) :
    #(Jpre E r α) < 𝔠 := by
  classical
  let g : badUltrafilters E (Ipre r α) → Idx := fun U =>
    if h : ∃ μ, IsFirst E r U μ then wit E r U h.choose else badIdx (0, 0)
  have hsub : Jpre E r α ⊆ Set.range g := by
    rintro s ⟨μ, hμ, U, hU, rfl⟩
    refine ⟨⟨U, badUltrafilters_mono E (Ihist_subset_Ipre r hμ) hU.1⟩, ?_⟩
    have hex : ∃ μ, IsFirst E r U μ := ⟨μ, hU⟩
    simp only [g, dite_eq_left hex]
    rw [IsFirst.unique E hex.choose_spec hU]
  exact (Cardinal.mk_le_mk_of_subset hsub).trans_lt <| Cardinal.mk_range_le.trans_lt <|
    (mk_badUltrafilters_le E _).trans_lt (mk_supported_lt (mk_Ipre_lt r α))

/-- When the supports of the stage's sequence are available, the step chooses an index. -/
theorem exists_step_eq_some [IsTopologicalAddGroup P] {r : Kap → Option Kap} {α : Kap}
    (hA : ∀ k, ↑((stageSeq α).val k).support ⊆ Ipre r α) : ∃ σ, step E α r = some σ := by
  obtain ⟨σ, hσY, hσ⟩ := exists_task_eq (stageSeq α) (Y := genIdx ⁻¹' Jpre E r α)
    ((Cardinal.mk_preimage_of_injective _ _ genIdx_injective).trans_lt (mk_Jpre_lt E r α))
  exact exists_stepOf_eq_some hA ⟨σ, hσ, hσY⟩

/-! ## Witnesses -/

/-- A finite set of available indices lies among the bad indices or is available after a single
stage. -/
theorem finite_subset_chosen {r : Kap → Option Kap} {S : Set Kap} {F : Finset Idx}
    (hF : ↑F ⊆ Set.range badIdx ∪ chosen r S) :
    ↑F ⊆ Set.range badIdx ∨ ∃ ν ∈ S, ↑F ⊆ Ihist r ν := by
  classical
  induction F using Finset.induction_on with
  | empty => exact Or.inl (by simp only [Finset.coe_empty, Set.empty_subset])
  | insert x F _ ih =>
    rw [Finset.coe_insert, Set.insert_subset_iff] at hF
    rw [Finset.coe_insert]
    rcases ih hF.2 with h | ⟨ν, hν, h⟩
    · rcases hF.1 with hx | ⟨ν', hν', σ, hσ, rfl⟩
      · exact Or.inl (Set.insert_subset hx h)
      · exact Or.inr ⟨ν', hν', Set.insert_subset (Or.inr ⟨ν', le_refl ν', σ, hσ, rfl⟩)
          (h.trans Set.subset_union_left)⟩
    · rcases hF.1 with hx | ⟨ν', hν', σ, hσ, rfl⟩
      · exact Or.inr ⟨ν, hν, Set.insert_subset (Or.inl hx) h⟩
      · rcases le_total ν ν' with hle | hle
        · exact Or.inr ⟨ν', hν', Set.insert_subset (Or.inr ⟨ν', le_refl ν', σ, hσ, rfl⟩)
            (h.trans (Ihist_mono r hle))⟩
        · exact Or.inr ⟨ν, hν, Set.insert_subset (Or.inr ⟨ν', hle, σ, hσ, rfl⟩) h⟩

/-- At most one index becomes available at stage `μ`. -/
theorem exists_Ihist_subset_insert (r : Kap → Option Kap) (μ : Kap) :
    ∃ g, Ihist r μ ⊆ insert g (Ipre r μ) := by
  cases hμ : r μ with
  | none =>
    refine ⟨badIdx (0, 0), fun x hx => Or.inr ?_⟩
    rcases hx with hx | ⟨ν, hν, σ, hσ, rfl⟩
    · exact Or.inl hx
    · refine Or.inr ⟨ν, lt_of_le_of_ne (Set.mem_Iic.mp hν) ?_, σ, hσ, rfl⟩
      rintro rfl
      rw [hμ] at hσ
      cases hσ
  | some τ =>
    refine ⟨genIdx τ, fun x hx => ?_⟩
    rcases hx with hx | ⟨ν, hν, σ, hσ, rfl⟩
    · exact Or.inr (Or.inl hx)
    · rcases lt_or_eq_of_le (Set.mem_Iic.mp hν) with hlt | rfl
      · exact Or.inr (Or.inr ⟨ν, hlt, σ, hσ, rfl⟩)
      · rw [hμ] at hσ
        obtain rfl := Option.some.inj hσ
        exact Or.inl rfl

/-- Some nonzero combination of two elements of the free group vanishes at a given index. -/
theorem exists_combo_apply_eq_zero (ℓ₀ ℓ₁ : Free) (g : Idx) :
    ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ (r 0 • ℓ₀ + r 1 • ℓ₁) g = 0 := by
  by_cases hc : ℓ₀ g = 0 ∧ ℓ₁ g = 0
  · refine ⟨![1, 0], fun h => by simpa using congrFun h 0, ?_⟩
    simp only [Fin.isValue, Matrix.cons_val_zero, one_smul, Matrix.cons_val_one,
        Matrix.cons_val_fin_one, zero_smul, add_zero, hc.1]
  · refine ⟨![ℓ₁ g, -ℓ₀ g], fun h => hc ⟨?_, ?_⟩, ?_⟩
    · simpa only [Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_fin_one, Pi.zero_apply,
        neg_eq_zero] using congrFun h 1
    · simpa only [Fin.isValue, Matrix.cons_val_zero, Pi.zero_apply] using congrFun h 0
    · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Finsupp.coe_add, Finsupp.coe_smul,
        Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring

/-- (K1) An ultrafilter that becomes bad at stage `μ` has a witness: an index in the support of
one of the two limits that is not available after stage `μ`. -/
theorem wit_spec [IsTopologicalAddGroup P] [T2Space P] {r : Kap → Option Kap}
    {U : Ultrafilter ℕ} {μ : Kap} (h : IsFirst E r U μ) :
    wit E r U μ ∉ Ihist r μ ∧
      (wit E r U μ ∈ (badLim E 0 U).support ∨ wit E r U μ ∈ (badLim E 1 U).support) := by
  have hex : ∃ s, s ∉ Ihist r μ ∧
      (s ∈ (badLim E 0 U).support ∨ s ∈ (badLim E 1 U).support) := by
    by_contra hno
    have h₀ : badLim E 0 U ∈ supported (Ihist r μ) := mem_supported.mpr fun s hs => by
      by_contra hsI
      exact hno ⟨s, hsI, Or.inl hs⟩
    have h₁ : badLim E 1 U ∈ supported (Ihist r μ) := mem_supported.mpr fun s hs => by
      by_contra hsI
      exact hno ⟨s, hsI, Or.inr hs⟩
    obtain ⟨g, hg⟩ := exists_Ihist_subset_insert r μ
    obtain ⟨c, hc, hcg⟩ := exists_combo_apply_eq_zero (badLim E 0 U) (badLim E 1 U) g
    set v := c 0 • badLim E 0 U + c 1 • badLim E 1 U with hv
    have hvI : v ∈ supported (Ihist r μ) :=
      (supported _).add_mem ((supported _).zsmul_mem h₀ _) ((supported _).zsmul_mem h₁ _)
    have hvpre : ↑v.support ⊆ Set.range badIdx ∪ chosen r (Set.Iio μ) := by
      intro x hx
      rcases hg (mem_supported.mp hvI hx) with rfl | hx'
      · exact absurd hcg (Finsupp.mem_support_iff.mp hx)
      · exact hx'
    rcases finite_subset_chosen hvpre with hb | ⟨ν, hν, hb⟩
    · have hU : U ∈ badUltrafilters E (Set.range badIdx) :=
        (mem_badUltrafilters_iff E h.1).mpr ⟨c, hc, mem_supported.mpr hb⟩
      rw [badUltrafilters_range_badIdx] at hU
      exact hU
    · exact h.2 ν hν ((mem_badUltrafilters_iff E h.1).mpr ⟨c, hc, mem_supported.mpr hb⟩)
  rw [wit, dite_eq_left hex]
  exact hex.choose_spec

/-- (K2) A witness is never chosen. -/
theorem wit_notMem_thinSet [IsTopologicalAddGroup P] [T2Space P] {U : Ultrafilter ℕ} {μ : Kap}
    (h : IsFirst E (thinRec E) U μ) : wit E (thinRec E) U μ ∉ thinSet E := by
  have hw := (wit_spec E h).1
  rintro (hx | ⟨ν, -, σ, hσ, hx⟩)
  · exact hw (Or.inl hx)
  · rcases le_or_gt ν μ with hle | hlt
    · exact hw (Or.inr ⟨ν, hle, σ, hσ, hx⟩)
    · exact (thinRec_spec E hσ).2 ⟨μ, hlt, U, h, hx.symm⟩

/-! ## The thinned index set -/

/-- Tomita's thinning: a set `I` of indices containing the bad indices such that every injective
sequence supported in `I` is the task of a stage `ρ` with `genIdx ρ ∈ I`, while along no free
ultrafilter do both bad sequences converge to images of elements supported in `I`. -/
theorem exists_thinning {P : Type} [AddCommGroup P] [TopologicalSpace P]
    [IsTopologicalAddGroup P] [T2Space P] (E : TestEmbedding P) :
    ∃ I : Set Idx, Set.range badIdx ⊆ I ∧
      (∀ h : Seq, (∀ k, ↑(h.val k).support ⊆ I) → ∃ ρ, task ρ = some h ∧ genIdx ρ ∈ I) ∧
      (∀ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite → ∀ ℓ₀ ℓ₁ : Free,
        ℓ₀ ∈ supported I → ℓ₁ ∈ supported I →
        Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)) →
        ¬ Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁))) := by
  classical
  obtain ⟨ν₀, -⟩ := exists_gt_of_countable (Set.countable_empty : (∅ : Set Kap).Countable)
  refine ⟨thinSet E, Set.subset_union_left, ?_, ?_⟩
  · intro h hh
    let f : Idx → Kap := fun x =>
      if hx : ∃ ν σ, thinRec E ν = some σ ∧ x = genIdx σ then hx.choose else ν₀
    let S : Set Idx := ⋃ k, ↑(h.val k).support
    have hS : S.Countable :=
      Set.countable_iUnion fun k => (h.val k).support.finite_toSet.countable
    obtain ⟨β, hβ⟩ := exists_gt_of_countable (hS.image f)
    obtain ⟨α, hβα, hα⟩ := exists_stageSeq_eq h β
    have hsupp : ∀ k, ↑((stageSeq α).val k).support ⊆ Ipre (thinRec E) α := by
      intro k x hx
      rw [hα] at hx
      rcases hh k hx with hx' | ⟨ν, -, σ, hσ, rfl⟩
      · exact Or.inl hx'
      · have hex : ∃ ν σ', thinRec E ν = some σ' ∧ genIdx σ = genIdx σ' := ⟨ν, σ, hσ, rfl⟩
        have hfx : f (genIdx σ) = hex.choose := dite_eq_left hex
        obtain ⟨σ', hσ', heq⟩ := hex.choose_spec
        have hlt : f (genIdx σ) < β := hβ _ ⟨genIdx σ, Set.mem_iUnion.mpr ⟨k, hx⟩, rfl⟩
        rw [hfx] at hlt
        exact Or.inr ⟨hex.choose, hlt.trans hβα, σ', hσ', heq⟩
    obtain ⟨σ, hσ⟩ := exists_step_eq_some E hsupp
    rw [← thinRec_eq] at hσ
    exact ⟨σ, by rw [(thinRec_spec E hσ).1, hα], Or.inr ⟨α, Set.mem_univ _, σ, hσ, rfl⟩⟩
  · intro U hU ℓ₀ ℓ₁ hℓ₀ hℓ₁ h₀ h₁
    rw [mem_supported] at hℓ₀ hℓ₁
    have hμ : ∃ μ, U ∈ badUltrafilters E (Ihist (thinRec E) μ) := by
      obtain ⟨μ, hμ⟩ : ∃ μ, ↑ℓ₀.support ⊆ Ihist (thinRec E) μ := by
        rcases finite_subset_chosen (S := Set.univ) hℓ₀ with hb | ⟨μ, -, hb⟩
        · exact ⟨ν₀, hb.trans Set.subset_union_left⟩
        · exact ⟨μ, hb⟩
      refine ⟨μ, hU, ℓ₀, ℓ₁, h₀, h₁, ![1, 0], fun h => by simpa using congrFun h 0, ?_⟩
      simpa only [Fin.isValue, Matrix.cons_val_zero, one_smul, Matrix.cons_val_one,
          Matrix.cons_val_fin_one, zero_smul, add_zero, mem_supported] using hμ
    obtain ⟨μ, hμU, hmin⟩ :=
      wellFounded_lt.has_min {μ | U ∈ badUltrafilters E (Ihist (thinRec E) μ)} hμ
    have hfirst : IsFirst E (thinRec E) U μ := ⟨hμU, fun ν hν hνU => hmin ν hνU hν⟩
    obtain ⟨-, hw⟩ := wit_spec E hfirst
    rw [badLim_eq E h₀, badLim_eq E h₁] at hw
    exact wit_notMem_thinSet E hfirst (hw.elim (fun h => hℓ₀ h) (fun h => hℓ₁ h))

end

end TopologyByExample.Tomita

end
end _Consolidated_006

-- Source: TbeOp0051/Main.lean
section _Consolidated_007

/-!
# A countably compact group whose square is not countably compact (ZFC)

We prove the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like ZFC theorem for small
powers of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259
(2019) 347–364, doi:10.1016/j.topol.2019.02.040 (arXiv:1909.03357), for torsion-free `H`:

* `exists_countablyCompact_not_countablyCompact_sq`: if `H` is an infinite torsion-free abelian
  Hausdorff topological group which is countably compact and in which every convergent sequence
  is eventually constant, then some Hausdorff abelian topological group `G` is countably compact
  while `G × G` is not. The group `G` is a subgroup of `H × (ℝ/ℤ)^D` generated by the images of
  free generators indexed by a set `I` (`exists_thinning`); its underlying group is free abelian.
* `exists_countablyCompact_group_not_countablyCompact_sq`: the same in ZFC, applying this to the
  countably compact group topology on the free abelian group of rank continuum without
  nontrivial convergent sequences constructed in `TopologyByExample.Wallace` (a port of the Lean
  companion of J. T. Fraga and V. de O. Rodrigues, arXiv:2608.17317, preprint).

The argument follows Tomita's §2 (Propositions 7 and 9 and Theorem 10) with the departures listed
in the files `ClusterPoints`, `Refinement`, `LimitSeparation` and `Thinning`; the reduction of
countable compactness to injective sequences (Tomita's Lemmas 3 and 4 for `M = 1`) uses the
accumulation-point criterion of `TopologyByExample.Wallace`. In Tomita's paper the ZFC existence
of such a group is obtained differently (Example 22: the Boolean group without nontrivial
convergent sequences of Hrušák, van Mill, Ramos-García and Shelah, with Tomita's Theorem 20 for
groups of prime order); the route through Theorem 10 and the Fraga–Rodrigues group is a
combination not stated there. The ZFC statement proved here therefore rests on the formalized
port of a construction from an unrefereed preprint. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

section General

variable {H : Type} [AddCommGroup H] [TopologicalSpace H] [IsTopologicalAddGroup H]
  [T2Space H] [CountablyCompactSpace H] [Infinite H]

/-- **Tomita's Theorem 10 for `M = 1`, torsion-free case.** An infinite torsion-free Hausdorff
countably compact abelian group without nontrivial convergent sequences yields a Hausdorff
countably compact abelian group whose square is not countably compact. -/
theorem exists_countablyCompact_not_countablyCompact_sq
    (hconv : ∀ (s : ℕ → H) (x : H), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    (htf : ∀ (n : ℤ) (a b : H), n ≠ 0 → n • a = n • b → a = b) :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      IsTopologicalAddGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧
        ¬ CountablyCompactSpace (G × G) := by
  set E := refinedEmbedding hconv htf
  obtain ⟨I, hbad, hcc, hsq⟩ := exists_thinning E
  let S : AddSubgroup (H × (Dir → UnitAddCircle)) := (supported I).map E.e
  refine ⟨S, inferInstance, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · apply TopologyByExample.Wallace.countablyCompact_of_nonzero_ultrafilter_limits
    intro s hs
    have hv : ∀ k, ∃ v ∈ supported I, E.e v = (s k : H × (Dir → UnitAddCircle)) :=
      fun k => AddSubgroup.mem_map.1 (s k).property
    choose v hvI hve using hv
    have vinj : Function.Injective v := fun a b hab =>
      hs (Subtype.ext (by rw [← hve a, ← hve b, hab]))
    obtain ⟨ρ, hρ, hρI⟩ := hcc ⟨v, vinj⟩ (fun k => mem_supported.1 (hvI k))
    have hmem : E.e (Finsupp.single (genIdx ρ) 1) ∈ S := by
      refine AddSubgroup.mem_map.2 ⟨_, mem_supported.2 ?_, rfl⟩
      intro t ht
      exact (Finset.mem_singleton.1 (Finsupp.support_single_subset ht)) ▸ hρI
    refine ⟨id, ⟨_, hmem⟩, taskUltrafilter hconv htf ρ, strictMono_id, ?_,
      taskUltrafilter_le_cofinite hconv htf ρ, ?_⟩
    · intro h0
      have h1 := congrArg Subtype.val h0
      rw [AddSubgroup.coe_zero, ← E.e.map_zero] at h1
      exact Finsupp.single_ne_zero.2 one_ne_zero (E.e_injective h1)
    · refine tendsto_subtype_rng.2 ?_
      have hfun : (fun k => ((s k : S) : H × (Dir → UnitAddCircle))) = fun k => E.e (v k) :=
        funext fun k => (hve k).symm
      simp only [Function.comp_def, id]
      rw [hfun]
      exact tendsto_task hconv htf hρ
  · intro hCC
    have hbmem : ∀ n i, E.e (bad n i) ∈ S := by
      intro n i
      refine AddSubgroup.mem_map.2 ⟨_, mem_supported.2 ?_, rfl⟩
      intro t ht
      exact (Finset.mem_singleton.1 (Finsupp.support_single_subset ht)) ▸ hbad ⟨_, rfl⟩
    let q : ℕ → S × S := fun i => (⟨_, hbmem 0 i⟩, ⟨_, hbmem 1 i⟩)
    obtain ⟨a, -, ha⟩ :=
      (isCountablyCompact_univ_iff.2 hCC).seq_clusterPt q (by simp)
    obtain ⟨U, hU, hUt⟩ := exists_free_ultrafilter_of_mapClusterPt ha
    obtain ⟨ℓ₀, h₀, e₀⟩ := AddSubgroup.mem_map.1 a.fst.property
    obtain ⟨ℓ₁, h₁, e₁⟩ := AddSubgroup.mem_map.1 a.snd.property
    have t₀ : Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)) := by
      rw [e₀]
      exact (continuous_subtypeVal.tendsto _).comp ((continuous_fst.tendsto _).comp hUt)
    have t₁ : Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁)) := by
      rw [e₁]
      exact (continuous_subtypeVal.tendsto _).comp ((continuous_snd.tendsto _).comp hUt)
    exact hsq U hU ℓ₀ ℓ₁ h₀ h₁ t₀ t₁

end General

open TopologyByExample.Wallace.TriangularPreprocess in
/-- **A countably compact group whose square is not countably compact, in ZFC.** There is a
Hausdorff countably compact abelian topological group `G` such that `G × G` is not countably
compact. -/
theorem exists_countablyCompact_group_not_countablyCompact_sq :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      IsTopologicalAddGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧
        ¬ CountablyCompactSpace (G × G) := by
  obtain ⟨t, _u, _, _, htg, ht2, htcc, _, hconv⟩ :=
    TopologyByExample.Wallace.continuumFreeAbelianGroup_mainTheorem_explicit
  have := continuumIndex_infinite
  let _ : TopologicalSpace ContinuumFreeGroup := t
  refine exists_countablyCompact_not_countablyCompact_sq (H := ContinuumFreeGroup) hconv ?_
  intro n a b hn hab
  ext i
  have := congrArg (fun v : ContinuumFreeGroup => v i) hab
  simp only [Finsupp.smul_apply, smul_eq_mul] at this
  exact mul_left_cancel₀ hn this

end

end TopologyByExample.Tomita

end
end _Consolidated_007
