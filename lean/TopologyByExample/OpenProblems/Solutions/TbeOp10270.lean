/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Instances.ZMod

/-!
# A sequentially discrete topological group that is not anticompact (TBE-OP-10270)

There is a topological group that is sequentially discrete (so it has no nontrivial convergent
sequence) and is not anticompact.

Let `V` be the Boolean group of finitely supported functions `βℕ → ℤ/2`. For `A ⊆ ℕ` let `χ_A`
be the homomorphism counting, modulo two, the support points that contain `A`. Give `V` the
coarsest topology making every `χ_A` continuous into discrete `ℤ/2`; it is a group topology.

* The map `u ↦ δ_u` from `βℕ` is continuous and injective, so `V` contains an infinite compact set.
* Let `y_n → 0` with infinitely many `y_n ≠ 0`. Call `R ⊆ ℕ` *good* if infinitely many supports
  meet the clopen set of `R`. A good set splits into two good sets: otherwise the good sets
  relative to `R` form an ultrafilter `x`, and either support points different from `x` give a
  sequence in `βℕ` converging to `x` but never equal to it, or `χ_R(y_n) ≠ 0` infinitely often.
  Hence for a good `R` and a finite set of ultrafilters there is a good subset of `R` lying in none
  of them. Recursively choose indices `n_k`, disjoint sets `B_k` isolating one support point of
  `y_{n_k}`, and shrinking good sets `R_k` avoiding the support of `y_{n_k}`, with `χ` of the
  earlier union vanishing at `y_{n_k}`. Then `χ_A(y_{n_k}) ≠ 0` for `A = ⋃ B_k` and every `k`,
  contradicting convergence.

The declarations are in the namespace
`TopologyByExample.OpenProblems.Solutions.TbeOp10270.UltrafilterParity`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology Set
attribute [local instance] Classical.propDecidable

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10270

namespace UltrafilterParity

/-- The parity of the number of support points of `f` containing `A`. -/
noncomputable def chi (A : Set ℕ) : (Ultrafilter ℕ →₀ ZMod 2) →+ ZMod 2 :=
  Finsupp.liftAddHom fun u ↦ if A ∈ u then AddMonoidHom.id _ else 0

/-- The coarsest topology making every parity character continuous. -/
@[instance_reducible]
noncomputable def tau : TopologicalSpace (Ultrafilter ℕ →₀ ZMod 2) :=
  ⨅ A : Set ℕ, TopologicalSpace.induced (chi A) inferInstance

attribute [local instance] tau

theorem chi_apply (A : Set ℕ) (f : Ultrafilter ℕ →₀ ZMod 2) :
    chi A f = ∑ u ∈ f.support, if A ∈ u then f u else 0 := by
  rw [chi, Finsupp.liftAddHom_apply, Finsupp.sum]
  refine Finset.sum_congr rfl fun u _ ↦ ?_
  split_ifs <;> rfl

theorem chi_union {A B : Set ℕ} (hAB : Disjoint A B) (f : Ultrafilter ℕ →₀ ZMod 2) :
    chi (A ∪ B) f = chi A f + chi B f := by
  rw [chi_apply, chi_apply, chi_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun u _ ↦ ?_
  by_cases hA : A ∈ u <;> by_cases hB : B ∈ u
  · exact absurd (mem_of_superset (inter_mem hA hB) hAB.inter_eq.subset) Ultrafilter.empty_notMem
  · simp [hA, hB]
  · simp [hA, hB]
  · simp [hA, hB, Ultrafilter.union_mem_iff]

theorem chi_eq_zero {A : Set ℕ} {f : Ultrafilter ℕ →₀ ZMod 2} (h : ∀ u ∈ f.support, A ∉ u) :
    chi A f = 0 := by
  rw [chi_apply]
  exact Finset.sum_eq_zero fun u hu ↦ ite_eq_right (h u hu)

theorem chi_eq_single {A : Set ℕ} {f : Ultrafilter ℕ →₀ ZMod 2} {u : Ultrafilter ℕ}
    (hu : u ∈ f.support) (h : ∀ v ∈ f.support, A ∈ v ↔ v = u) : chi A f = f u := by
  rw [chi_apply, Finset.sum_eq_single_of_mem u hu fun v hv hne ↦ ite_eq_right (mt (h v hv).1 hne)]
  exact ite_eq_left ((h u hu).2 rfl)

theorem continuous_chi (A : Set ℕ) : Continuous (chi A) :=
  continuous_iInf_dom continuous_induced_dom

theorem isTopologicalAddGroup : IsTopologicalAddGroup (Ultrafilter ℕ →₀ ZMod 2) :=
  isTopologicalAddGroup_iInf fun A ↦ isTopologicalAddGroup_induced (chi A)

attribute [local instance] isTopologicalAddGroup

theorem eventually_chi {y : ℕ → Ultrafilter ℕ →₀ ZMod 2} (hy : Tendsto y atTop (𝓝 0))
    (A : Set ℕ) : ∀ᶠ n in atTop, chi A (y n) = 0 := by
  have h := ((continuous_chi A).tendsto 0).comp hy
  rw [map_zero, nhds_discrete] at h
  exact tendsto_pure.1 h

theorem exists_sep {u v : Ultrafilter ℕ} (h : v ≠ u) : ∃ T ∈ u, T ∉ v := by
  by_contra hc
  push Not at hc
  exact h (Ultrafilter.eq_of_le hc)

theorem exists_isolate (S : Finset (Ultrafilter ℕ)) (u : Ultrafilter ℕ) :
    ∃ B ∈ u, ∀ v ∈ S, B ∈ v → v = u := by
  have h : ∀ v : Ultrafilter ℕ, ∃ T ∈ u, v ≠ u → T ∉ v := fun v ↦ by
    by_cases hv : v = u
    · exact ⟨univ, univ_mem, fun h' ↦ (h' hv).elim⟩
    · obtain ⟨T, hT, hTv⟩ := exists_sep hv
      exact ⟨T, hT, fun _ ↦ hTv⟩
  choose T hT hTv using h
  refine ⟨⋂ v ∈ S, T v, (biInter_finset_mem S).2 fun v _ ↦ hT v, fun v hv hB ↦ ?_⟩
  by_contra hne
  exact hTv v hne (mem_of_superset hB (biInter_subset_of_mem hv))

section Diagonal

variable {y : ℕ → Ultrafilter ℕ →₀ ZMod 2}

/-- A set is good if infinitely many supports meet its clopen set. -/
def Good (y : ℕ → Ultrafilter ℕ →₀ ZMod 2) (R : Set ℕ) : Prop :=
  ∃ᶠ n in atTop, ∃ u ∈ (y n).support, R ∈ u

theorem Good.mono {R S : Set ℕ} (hRS : R ⊆ S) (h : Good y R) : Good y S :=
  Frequently.mono h fun _ ⟨u, hu, hR⟩ ↦ ⟨u, hu, mem_of_superset hR hRS⟩

theorem Good.inter_or_diff {R : Set ℕ} (h : Good y R) (D : Set ℕ) :
    Good y (R ∩ D) ∨ Good y (R \ D) := by
  refine frequently_or_distrib.1 (Frequently.mono h fun n ⟨u, hu, hR⟩ ↦ ?_)
  by_cases hD : D ∈ u
  · exact Or.inl ⟨u, hu, inter_mem hR hD⟩
  · exact Or.inr ⟨u, hu, inter_mem hR (Ultrafilter.compl_mem_iff_notMem.2 hD)⟩

theorem Good.split (hy : Tendsto y atTop (𝓝 0)) {R : Set ℕ} (hR : Good y R) :
    ∃ D ⊆ R, Good y D ∧ Good y (R \ D) := by
  by_contra hno
  push Not at hno
  let F : Filter ℕ :=
    { sets := {D | Good y (R ∩ D)}
      univ_sets := by simpa using hR
      sets_of_superset := fun hD hDE ↦ Good.mono (inter_subset_inter_right _ hDE) hD
      inter_sets := fun {D E} hD hE ↦ by
        rcases Good.inter_or_diff hE D with h | h
        · exact h.mono (by intro a ha; exact ⟨ha.1.1, ha.2, ha.1.2⟩)
        · exact absurd (h.mono (by intro a ha; exact ⟨ha.1.1, fun h4 ↦ ha.2 h4.2⟩))
            (hno (R ∩ D) inter_subset_left hD) }
  have hcompl : ∀ D, Dᶜ ∉ F ↔ D ∈ F := fun D ↦ by
    constructor
    · intro h
      rcases hR.inter_or_diff D with h' | h'
      · exact h'
      · exact absurd h' h
    · intro h h'
      exact hno (R ∩ D) inter_subset_left h
        (h'.mono (by intro a ha; exact ⟨ha.1, fun h3 ↦ ha.2 h3.2⟩))
  let x := Ultrafilter.ofComplNotMemIff F hcompl
  have hx : ∀ D ∈ x, ∀ᶠ n in atTop, ∀ u ∈ (y n).support, R ∈ u → D ∈ u := fun D hD ↦ by
    have h : ¬Good y (R ∩ Dᶜ) := (hcompl D).2 hD
    refine (not_frequently.1 h).mono fun n hn u hu hRu ↦ ?_
    by_contra hDu
    exact hn ⟨u, hu, inter_mem hRu (Ultrafilter.compl_mem_iff_notMem.2 hDu)⟩
  by_cases hc : ∃ᶠ n in atTop, ∃ u ∈ (y n).support, R ∈ u ∧ u ≠ x
  · obtain ⟨φ, hφ, hP⟩ := extraction_of_frequently_atTop hc
    choose w hw using hP
    have ht : Tendsto w atTop (𝓝 x) := by
      rw [ultrafilterBasis_is_basis.nhds_hasBasis.tendsto_right_iff]
      rintro _ ⟨⟨D, rfl⟩, hxD⟩
      exact (hφ.tendsto_atTop.eventually (hx D hxD)).mono fun k hk ↦
        hk _ (hw k).1 (hw k).2.1
    have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
      have := StoneCechNaturals.extremallyDisconnected
      exact SequentiallyDiscreteSpace.of_extremallyDisconnected
    obtain ⟨k, hk⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto w x ht).exists
    exact (hw k).2.2 hk
  · rw [not_frequently] at hc
    obtain ⟨n, ⟨u, hu, hRu⟩, hchi, hn⟩ :=
      (hR.and_eventually ((eventually_chi hy R).and hc)).exists
    have hux : ∀ v ∈ (y n).support, R ∈ v ↔ v = u := fun v hv ↦ by
      constructor
      · intro hRv
        have h1 : v = x := by
          by_contra h
          exact hn ⟨v, hv, hRv, h⟩
        have h2 : u = x := by
          by_contra h
          exact hn ⟨u, hu, hRu, h⟩
        rw [h1, h2]
      · rintro rfl
        exact hRu
    rw [chi_eq_single hu hux] at hchi
    exact Finsupp.mem_support_iff.1 hu hchi

theorem Good.avoid (hy : Tendsto y atTop (𝓝 0)) {R : Set ℕ} (hR : Good y R)
    (S : Finset (Ultrafilter ℕ)) : ∃ R' ⊆ R, Good y R' ∧ ∀ v ∈ S, R' ∉ v := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨R, subset_rfl, hR, by simp⟩
  | insert v S _ ih =>
    obtain ⟨R1, h1, g1, a1⟩ := ih
    obtain ⟨D, hD, gD, gD'⟩ := g1.split hy
    by_cases hDv : D ∈ v
    · refine ⟨R1 \ D, sdiff_subset.trans h1, gD', fun w hw ↦ ?_⟩
      rcases Finset.mem_insert.1 hw with rfl | hw
      · intro h
        exact Ultrafilter.empty_notMem
          (mem_of_superset (inter_mem h hDv) fun a ⟨⟨_, h2⟩, h3⟩ ↦ h2 h3)
      · exact fun h ↦ a1 w hw (mem_of_superset h sdiff_subset)
    · refine ⟨D, hD.trans h1, gD, fun w hw ↦ ?_⟩
      rcases Finset.mem_insert.1 hw with rfl | hw
      · exact hDv
      · exact fun h ↦ a1 w hw (mem_of_superset h hD)

theorem Good.step (hy : Tendsto y atTop (𝓝 0)) {R : Set ℕ} (hR : Good y R) (A : Set ℕ)
    (N : ℕ) : ∃ n B R', N ≤ n ∧ B ⊆ R ∧ R' ⊆ R ∧ Good y R' ∧ Disjoint B R' ∧
      chi B (y n) ≠ 0 ∧ chi A (y n) = 0 ∧ ∀ v ∈ (y n).support, R' ∉ v := by
  obtain ⟨n, hn, ⟨u, hu, hRu⟩, hA⟩ :=
    (hR.and_eventually (eventually_chi hy A)).forall_exists_of_atTop N
  obtain ⟨R', hR'R, gR', hav⟩ := hR.avoid hy (y n).support
  obtain ⟨B0, hB0, hiso⟩ := exists_isolate (y n).support u
  have hRR' : R \ R' ∈ u := inter_mem hRu (Ultrafilter.compl_mem_iff_notMem.2 (hav u hu))
  refine ⟨n, B0 ∩ (R \ R'), R', hn, fun a ha ↦ ha.2.1, hR'R, gR',
    Set.disjoint_left.2 fun a ha h ↦ ha.2.2 h, ?_, hA, hav⟩
  rw [chi_eq_single hu fun v hv ↦ ⟨fun h ↦ hiso v hv (mem_of_superset h inter_subset_left),
    by rintro rfl; exact inter_mem hB0 hRR'⟩]
  exact Finsupp.mem_support_iff.1 hu

/-- A state of the diagonal recursion. -/
structure St (y : ℕ → Ultrafilter ℕ →₀ ZMod 2) where
  /-- The remaining good set. -/
  R : Set ℕ
  /-- The union of the sets chosen so far. -/
  A : Set ℕ
  /-- The lower bound for the next index. -/
  N : ℕ
  good : Good y R
  disj : Disjoint A R

theorem eventually_eq_zero (hy : Tendsto y atTop (𝓝 0)) : ∀ᶠ n in atTop, y n = 0 := by
  by_contra h
  rw [not_eventually] at h
  have g0 : Good y univ := Frequently.mono h fun n hn ↦ by
    obtain ⟨u, hu⟩ := Finsupp.support_nonempty_iff.2 hn
    exact ⟨u, hu, univ_mem⟩
  have hstep : ∀ s : St y, ∃ p : ℕ × Set ℕ × St y, s.N ≤ p.1 ∧ p.2.1 ⊆ s.R ∧
      p.2.2.R ⊆ s.R ∧ Disjoint p.2.1 p.2.2.R ∧ chi p.2.1 (y p.1) ≠ 0 ∧ chi s.A (y p.1) = 0 ∧
      (∀ v ∈ (y p.1).support, p.2.2.R ∉ v) ∧ p.2.2.A = s.A ∪ p.2.1 ∧ p.2.2.N = p.1 + 1 := by
    intro s
    obtain ⟨n, B, R', hn, hB, hR', gR', hBR', h1, h2, h3⟩ := s.good.step hy s.A s.N
    refine ⟨⟨n, B, ⟨R', s.A ∪ B, n + 1, gR', ?_⟩⟩, hn, hB, hR', hBR', h1, h2, h3, rfl, rfl⟩
    exact Disjoint.union_left (s.disj.mono_right hR') hBR'
  choose F hF using hstep
  let seq : ℕ → St y := fun k ↦ Nat.rec ⟨univ, ∅, 0, g0, disjoint_bot_left⟩
    (fun _ s ↦ (F s).2.2) k
  have hseq : ∀ k, seq (k + 1) = (F (seq k)).2.2 := fun _ ↦ rfl
  set n : ℕ → ℕ := fun k ↦ (F (seq k)).1 with hn_def
  set B : ℕ → Set ℕ := fun k ↦ (F (seq k)).2.1 with hB_def
  have hanti : Antitone fun k ↦ (seq k).R :=
    antitone_nat_of_succ_le fun k ↦ by rw [hseq]; exact (hF (seq k)).2.2.1
  have hBR : ∀ k, B k ⊆ (seq k).R := fun k ↦ (hF (seq k)).2.1
  have hA : ∀ k a, a ∈ (seq k).A ↔ ∃ j < k, a ∈ B j := by
    intro k
    induction k with
    | zero => intro a; simp [seq]
    | succ k ih =>
      intro a
      rw [hseq, (hF (seq k)).2.2.2.2.2.2.2.1, mem_union, ih]
      constructor
      · rintro (⟨j, hj, ha⟩ | ha)
        · exact ⟨j, by omega, ha⟩
        · exact ⟨k, by omega, ha⟩
      · rintro ⟨j, hj, ha⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
        · exact Or.inl ⟨j, hj, ha⟩
        · exact Or.inr ha
  have hmono : StrictMono n := strictMono_nat_of_lt_succ fun k ↦ by
    have h1 := (hF (seq (k + 1))).1
    rw [hseq, (hF (seq k)).2.2.2.2.2.2.2.2] at h1
    exact Nat.lt_of_succ_le h1
  let Aall := ⋃ j, B j
  have hkey : ∀ k, chi Aall (y (n k)) ≠ 0 := by
    intro k
    let T := ⋃ j, ⋃ (_ : k < j), B j
    have hT : T ⊆ (seq (k + 1)).R := by
      refine iUnion₂_subset fun j hj ↦ (hBR j).trans (hanti (Nat.succ_le_of_lt hj))
    have hsplit : Aall = (seq k).A ∪ (B k ∪ T) := by
      ext a
      simp only [Aall, T, mem_iUnion, mem_union, hA, exists_prop]
      constructor
      · rintro ⟨j, ha⟩
        rcases lt_trichotomy j k with h | rfl | h
        · exact Or.inl ⟨j, h, ha⟩
        · exact Or.inr (Or.inl ha)
        · exact Or.inr (Or.inr ⟨j, h, ha⟩)
      · rintro (⟨j, _, ha⟩ | ha | ⟨j, _, ha⟩)
        · exact ⟨j, ha⟩
        · exact ⟨k, ha⟩
        · exact ⟨j, ha⟩
    have hTk : T ⊆ (F (seq k)).2.2.R := by rw [← hseq]; exact hT
    have hd1 : Disjoint (seq k).A (B k ∪ T) :=
      (seq k).disj.mono_right (union_subset (hBR k)
        (hT.trans (hanti (Nat.le_succ k))))
    have hd2 : Disjoint (B k) T := (hF (seq k)).2.2.2.1.mono_right hTk
    rw [hsplit, chi_union hd1, chi_union hd2, (hF (seq k)).2.2.2.2.2.1,
      chi_eq_zero fun v hv hTv ↦ (hF (seq k)).2.2.2.2.2.2.1 v hv (mem_of_superset hTv hTk),
      zero_add, add_zero]
    exact (hF (seq k)).2.2.2.2.1
  obtain ⟨k, hk⟩ := (hmono.tendsto_atTop.eventually (eventually_chi hy Aall)).exists
  exact hkey k hk

end Diagonal

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Ultrafilter ℕ →₀ ZMod 2) := by
  refine ⟨fun u x hux ↦ ?_⟩
  have h : Tendsto (fun n ↦ u n - x) atTop (𝓝 0) := by
    simpa using hux.sub_const x
  exact (eventually_eq_zero h).mono fun n hn ↦ sub_eq_zero.1 hn

theorem not_anticompactSpace : ¬AnticompactSpace (Ultrafilter ℕ →₀ ZMod 2) := by
  intro h
  let ι : Ultrafilter ℕ → Ultrafilter ℕ →₀ ZMod 2 := fun u ↦ Finsupp.single u 1
  have hinj : Function.Injective ι := Finsupp.single_left_injective one_ne_zero
  have hcont : Continuous ι := by
    refine continuous_iInf_rng.2 fun A ↦ continuous_induced_rng.2 ?_
    refine IsLocallyConstant.continuous ((IsLocallyConstant.iff_exists_open _).2 fun u ↦ ?_)
    have hval : ∀ v, (chi A ∘ ι) v = if A ∈ v then 1 else 0 := fun v ↦ by
      simp only [Function.comp_apply, ι, chi, Finsupp.liftAddHom_apply_single]
      split_ifs <;> rfl
    by_cases hA : A ∈ u
    · refine ⟨{v | A ∈ v}, ultrafilter_isOpen_basic A, hA, fun v hv ↦ ?_⟩
      rw [hval, hval, ite_eq_left (show A ∈ v from hv), ite_eq_left hA]
    · refine ⟨{v | Aᶜ ∈ v}, ultrafilter_isOpen_basic Aᶜ,
        Ultrafilter.compl_mem_iff_notMem.2 hA, fun v hv ↦ ?_⟩
      rw [hval, hval, ite_eq_right (Ultrafilter.compl_mem_iff_notMem.1 hv), ite_eq_right hA]
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact (infinite_range_of_injective hinj)
    (h.finite_of_isCompact _ (isCompact_range hcont))

/-- The multiplicative copy of the Boolean group structure. -/
@[instance_reducible]
noncomputable def groupInst : Group (Ultrafilter ℕ →₀ ZMod 2) :=
  inferInstanceAs (Group (Multiplicative (Ultrafilter ℕ →₀ ZMod 2)))

theorem admitsTopologicalGroupStructure :
    TopologyByExample.AdmitsTopologicalGroupStructure (Ultrafilter ℕ →₀ ZMod 2) :=
  ⟨⟨groupInst, inferInstanceAs (IsTopologicalGroup (Multiplicative (Ultrafilter ℕ →₀ ZMod 2)))⟩⟩

end UltrafilterParity

open UltrafilterParity in
/-- TBE-OP-10270: a sequentially discrete topological group that is not anticompact. -/
theorem curated100Frontier10270 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10270 :=
  ⟨Ultrafilter ℕ →₀ ZMod 2, tau, admitsTopologicalGroupStructure, sequentiallyDiscreteSpace,
    not_anticompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10270
