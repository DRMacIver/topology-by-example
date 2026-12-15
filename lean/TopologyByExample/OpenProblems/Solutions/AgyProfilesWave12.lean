/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Wave 12 ZFC `Curated100` Obstructions and Constructions

This module resolves seven `Curated100` frontier problems in ZFC across three
self-contained constructions and structural theorems:

1. **Completely normal preirreducible spaces are locally compact** (`TBE-OP-10162`,
   `TBE-OP-9931`, `TBE-OP-10961`, all disproved):
   In any `CompletelyNormalSpace` that is `PreirreducibleSpace` (with no separation
   axioms assumed), every open neighbourhood `W` of a point `x` contains an open
   neighbourhood `U` and a compact set `K` with `U ⊆ K ⊆ W`. Indeed, either `W` is
   the minimal open neighbourhood of `x` (hence compact), or some open `U ⊂ W` with
   `x ∈ U` misses a point `m ∈ W \ U`, in which case `K = U ∪ {m}` is compact because
   any open set `V ∋ m` must contain all of `U` (otherwise `y ∈ U \ V` and `m` have
   separated singletons `{y}` and `{m}`, yielding disjoint nonempty open
   neighbourhoods). Hence `LocallyCompactSpace`, `WeaklyLocallyCompactSpace`, and
   `CoreCompactSpace` all hold automatically.

2. **Nonempty finite subsets of `ℝ` with the upset topology** (`TBE-OP-10527` proved;
   also proves `op10170`; that problem is recorded by a separate pull request):
   On `X := {A : Finset ℝ // A.Nonempty}` with `U` open iff upward-closed under `⊆`,
   the space is `PreirreducibleSpace` (via `A ∪ B`), `MetacompactSpace` (the
   principal upsets `U_A = {B | A ⊆ B}` refine every open cover and are point-finite
   since `B.powerset` is finite), and neither `LindelofSpace` nor
   `SigmaCompactSpace` (the open cover `V_r = {B | r ∈ B}` indexed by `r : ℝ` has no
   countable subcover).

3. **Cocountable-tail extension of `βℕ`** (`TBE-OP-7442`, `TBE-OP-8702`,
   `TBE-OP-8737`, all proved):
   On `X := Ultrafilter ℕ ⊕ ℝ` with `U` open iff `U = ∅` or `inl ⁻¹' U` is open in
   `Ultrafilter ℕ` and `(inr ⁻¹' U)ᶜ` is countable, `inl : Ultrafilter ℕ → X` is a
   topological embedding, `X` is `PreirreducibleSpace` (any two cocountable subsets
   of `ℝ` intersect), and `X` is `SequentiallyDiscreteSpace` (via a direct proof
   that `Ultrafilter ℕ` has no nontrivial convergent sequences). Every sequentially
   discrete space is `TotallyPathDisconnectedSpace`, and a nontrivial preirreducible
   totally path-disconnected space cannot be `LocallyPathConnectedSpace`.
-/

open Filter Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesWave12

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ## Part 1: Completely normal preirreducible spaces are locally compact -/

section CompletelyNormalPreirreducible

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal preirreducible space, every open neighbourhood `W` of `x`
contains an open neighbourhood `U ⊆ W` of `x` and a compact set `K` with
`U ⊆ K ⊆ W`. -/
theorem exists_open_subset_compact_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X]
    (x : X) (W : Set X) (hWo : IsOpen W) (hxW : x ∈ W) :
    ∃ U K : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ K ∧ K ⊆ W ∧ IsCompact K := by
  by_cases hprop : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ W ∧ ∃ m ∈ W, m ∉ U
  · rcases hprop with ⟨U, hUo, hxU, hUW, m, hmW, hmU⟩
    refine ⟨U, U ∪ {m}, hUo, hxU, subset_union_left,
      union_subset hUW (singleton_subset_iff.mpr hmW), ?_⟩
    rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    have hm_cov : m ∈ ⋃ i, V i := hcov (Or.inr rfl)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hm_cov
    refine ⟨{i₀}, ?_⟩
    rintro y hyK
    refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, ?_⟩
    rcases hyK with hyU | rfl
    · by_contra hyV
      have hsep1 : Disjoint (closure ({m} : Set X)) ({y} : Set X) := by
        rw [disjoint_singleton_right]
        intro hm_cl
        obtain ⟨z, hzU, hz_eq⟩ := mem_closure_iff.mp hm_cl U hUo hyU
        exact hmU (mem_singleton_iff.mp hz_eq ▸ hzU)
      have hsep2 : Disjoint ({m} : Set X) (closure ({y} : Set X)) := by
        rw [disjoint_singleton_left]
        intro hy_cl
        obtain ⟨z, hzV, hz_eq⟩ := mem_closure_iff.mp hy_cl (V i₀) (hVo i₀) hi₀
        exact hyV (mem_singleton_iff.mp hz_eq ▸ hzV)
      have hdisj : Disjoint (𝓝ˢ ({m} : Set X)) (𝓝ˢ ({y} : Set X)) :=
        CompletelyNormalSpace.completely_normal hsep1 hsep2
      rw [Filter.disjoint_iff] at hdisj
      rcases hdisj with ⟨s, hs, t, ht, hst⟩
      obtain ⟨G₁, hG₁o, hmG₁, hG₁s⟩ := mem_nhdsSet_iff_exists.mp hs
      obtain ⟨G₂, hG₂o, hyG₂, hG₂t⟩ := mem_nhdsSet_iff_exists.mp ht
      obtain ⟨z, _, hz₁, hz₂⟩ := PreirreducibleSpace.isPreirreducible_univ G₁ G₂ hG₁o hG₂o
        ⟨m, trivial, hmG₁ rfl⟩ ⟨y, trivial, hyG₂ rfl⟩
      exact Set.disjoint_left.mp hst (hG₁s hz₁) (hG₂t hz₂)
    · exact hi₀
  · refine ⟨W, W, hWo, hxW, Subset.rfl, Subset.rfl, ?_⟩
    rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hxW)
    refine ⟨{i₀}, ?_⟩
    intro y hyW
    refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, ?_⟩
    by_contra hyV
    exact hprop ⟨V i₀ ∩ W, (hVo i₀).inter hWo, ⟨hi₀, hxW⟩, inter_subset_right,
      y, hyW, fun h ↦ hyV h.1⟩

/-- Every completely normal preirreducible space is locally compact. -/
theorem locallyCompactSpace_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, K, hUo, hxU, hUK, hKW, hKc⟩ :=
    exists_open_subset_compact_of_completelyNormal_preirreducible x W hWo hxW
  exact ⟨K, Filter.mem_of_superset (hUo.mem_nhds hxU) hUK, hKW.trans hWs, hKc⟩

/-- Every completely normal preirreducible space is core-compact. -/
theorem coreCompactSpace_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X] : CoreCompactSpace X := by
  refine ⟨fun W hWo x hxW ↦ ?_⟩
  obtain ⟨U, K, hUo, hxU, hUK, hKW, hKc⟩ :=
    exists_open_subset_compact_of_completelyNormal_preirreducible x W hWo hxW
  refine ⟨U, hUo, hxU, hUK.trans hKW, fun 𝒰 h𝒰o hcov ↦ ?_⟩
  obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ := hKc.elim_finite_subcover_image (fun V hV ↦ h𝒰o V hV)
    (by rw [← sUnion_eq_biUnion]; exact hKW.trans hcov)
  refine ⟨ℱ, hℱsub, hℱfin, ?_⟩
  rw [sUnion_eq_biUnion]
  exact hUK.trans hKcov

/-- Disproof of `TBE-OP-10162`: every completely normal preirreducible space is locally compact. -/
theorem not_op10162 : ¬Curated100Frontier10162 := by
  rintro ⟨X, _, hCN, hPre, hnotLC⟩
  exact hnotLC locallyCompactSpace_of_completelyNormal_preirreducible

/-- Disproof of `TBE-OP-9931`: every completely normal preirreducible space is weakly locally
compact. -/
theorem not_op9931 : ¬Curated100Frontier9931 := by
  rintro ⟨X, _, hCN, hPre, hnotWLC⟩
  have : LocallyCompactSpace X := locallyCompactSpace_of_completelyNormal_preirreducible
  exact hnotWLC inferInstance

/-- Disproof of `TBE-OP-10961`: every completely normal preirreducible space is core-compact. -/
theorem not_op10961 : ¬Curated100Frontier10961 := by
  rintro ⟨X, _, hCN, hPre, hnotCC⟩
  exact hnotCC coreCompactSpace_of_completelyNormal_preirreducible

end CompletelyNormalPreirreducible

/-! ## Part 2: Nonempty finite subsets of `ℝ` with the upset topology -/

section NonemptyFinsetReal

/-- Nonempty finite subsets of `ℝ`, equipped with the upward-closed (Alexandrov upset) topology. -/
def NonemptyFinsetReal : Type := {A : Finset ℝ // A.Nonempty}

/-- The Alexandrov upset topology on `NonemptyFinsetReal`: `U` is open iff upward-closed under
inclusion. -/
@[instance_reducible]
def instTopNonemptyFinsetReal : TopologicalSpace NonemptyFinsetReal where
  IsOpen U := ∀ A ∈ U, ∀ B : NonemptyFinsetReal, A.val ⊆ B.val → B ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV A hA B hAB := ⟨hU A hA.1 B hAB, hV A hA.2 B hAB⟩
  isOpen_sUnion _ hS A hA B hAB := by
    rcases mem_sUnion.mp hA with ⟨U, hUS, hAU⟩
    exact mem_sUnion.mpr ⟨U, hUS, hS U hUS A hAU B hAB⟩

attribute [local instance] instTopNonemptyFinsetReal

/-- `NonemptyFinsetReal` is preirreducible: any two nonempty open upsets meet at `A ∪ B`. -/
lemma preirreducible_nonemptyFinsetReal : PreirreducibleSpace NonemptyFinsetReal := by
  refine ⟨fun U V hUo hVo ⟨A, _, hAU⟩ ⟨B, _, hBV⟩ ↦ ?_⟩
  let C : NonemptyFinsetReal := ⟨A.val ∪ B.val, A.prop.mono Finset.subset_union_left⟩
  exact ⟨C, trivial, hUo A hAU C Finset.subset_union_left, hVo B hBV C Finset.subset_union_right⟩

/-- `NonemptyFinsetReal` is metacompact: the principal upsets `{B | A ⊆ B}` form a point-finite
open refinement of every open cover. -/
lemma metacompact_nonemptyFinsetReal : MetacompactSpace NonemptyFinsetReal := by
  refine ⟨fun 𝒰 h𝒰o h𝒰cov ↦ ?_⟩
  let prin : NonemptyFinsetReal → Set NonemptyFinsetReal := fun A ↦ {B | A.val ⊆ B.val}
  let 𝒱 : Set (Set NonemptyFinsetReal) := range prin
  have hprin_open : ∀ A : NonemptyFinsetReal, IsOpen (prin A) :=
    fun A B hAB C hBC ↦ hAB.trans hBC
  refine ⟨𝒱, ?_, ?_, ?_, ?_⟩
  · rintro v ⟨A, rfl⟩
    exact hprin_open A
  · ext B
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨prin B, ⟨B, rfl⟩, Subset.rfl⟩
  · intro B
    have hsub_fin : {A : NonemptyFinsetReal | A.val ⊆ B.val}.Finite := by
      refine (B.val.powerset.finite_toSet.preimage
        (fun A₁ _ A₂ _ h ↦ Subtype.ext h)).subset ?_
      intro A hAB
      exact Finset.mem_powerset.mpr hAB
    have himg_fin : (prin '' {A : NonemptyFinsetReal | A.val ⊆ B.val}).Finite :=
      hsub_fin.image prin
    refine (himg_fin.preimage (Subtype.val_injective.injOn)).subset ?_
    rintro ⟨v, ⟨A, rfl⟩⟩ hvB
    exact ⟨A, hvB, rfl⟩
  · rintro v ⟨A, rfl⟩
    have hAcov : A ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    rcases mem_sUnion.mp hAcov with ⟨u, hu𝒰, hAu⟩
    exact ⟨u, hu𝒰, fun B hAB ↦ h𝒰o u hu𝒰 A hAu B hAB⟩

/-- `NonemptyFinsetReal` is not Lindelöf: `{B | r ∈ B}` (`r : ℝ`) has no countable subcover. -/
lemma not_lindelof_nonemptyFinsetReal : ¬LindelofSpace NonemptyFinsetReal := by
  intro hL
  let V : ℝ → Set NonemptyFinsetReal := fun r ↦ {B | r ∈ B.val}
  have hVo : ∀ r : ℝ, IsOpen (V r) := fun r A hA B hAB ↦ hAB hA
  have hcov : (univ : Set NonemptyFinsetReal) ⊆ ⋃ r : ℝ, V r := by
    intro B _
    obtain ⟨r, hr⟩ := B.prop
    exact mem_iUnion.mpr ⟨r, hr⟩
  obtain ⟨C, hCcnt, hCcov⟩ := hL.isLindelof_univ.elim_countable_subcover V hVo hcov
  have hnot_univ : C ≠ univ := fun h ↦ by
    rw [h] at hCcnt
    exact Cardinal.not_countable_real hCcnt
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : ℝ, r₀ ∉ C := by
    by_contra h
    push Not at h
    exact hnot_univ (eq_univ_iff_forall.mpr h)
  let B₀ : NonemptyFinsetReal := ⟨{r₀}, Finset.singleton_nonempty r₀⟩
  have hB₀ : B₀ ∈ ⋃ r ∈ C, V r := hCcov (mem_univ B₀)
  rcases mem_iUnion₂.mp hB₀ with ⟨r, hrC, hrB₀⟩
  exact hr₀ (Finset.mem_singleton.mp hrB₀ ▸ hrC)

/-- Proof of `TBE-OP-10170`: there exists a preirreducible metacompact non-Lindelöf space. -/
theorem op10170 : Curated100Frontier10170 :=
  ⟨NonemptyFinsetReal, instTopNonemptyFinsetReal, preirreducible_nonemptyFinsetReal,
    metacompact_nonemptyFinsetReal, not_lindelof_nonemptyFinsetReal⟩

/-- Proof of `TBE-OP-10527`: there exists a preirreducible metacompact non-`σ`-compact space. -/
theorem op10527 : Curated100Frontier10527 := by
  refine ⟨NonemptyFinsetReal, instTopNonemptyFinsetReal, preirreducible_nonemptyFinsetReal,
    metacompact_nonemptyFinsetReal, fun hSC ↦ ?_⟩
  have : SigmaCompactSpace NonemptyFinsetReal := hSC
  exact not_lindelof_nonemptyFinsetReal inferInstance

end NonemptyFinsetReal

/-! ## Part 3: Cocountable-tail extension of `βℕ` -/

section BetaNatCocountableTail

/-- Every convergent sequence in `Ultrafilter ℕ` is eventually constant. -/
theorem sequentiallyDiscrete_ultrafilterNat : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
  refine ⟨fun u p hup ↦ ?_⟩
  by_contra hnot
  rw [Filter.eventually_atTop] at hnot
  push Not at hnot
  have hstep : ∀ (N : ℕ) (P : Set ℕ), P ∉ p →
      ∃ (m : ℕ) (T : Set ℕ), N ≤ m ∧ T ∈ u m ∧ T ∉ p ∧ Disjoint P T := by
    intro N P hPp
    have hPc : Pᶜ ∈ p := (Ultrafilter.compl_mem_iff_notMem).mpr hPp
    have hUo : IsOpen {q : Ultrafilter ℕ | Pᶜ ∈ q} := ultrafilter_isOpen_basic Pᶜ
    have hmem : ∀ᶠ m in atTop, Pᶜ ∈ u m := hup (hUo.mem_nhds hPc)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hmem
    obtain ⟨m, hmge, hmne⟩ := hnot (max N M)
    have hPm : Pᶜ ∈ u m := hM m (le_trans (le_max_right N M) hmge)
    have hexB : ∃ B : Set ℕ, B ∈ u m ∧ B ∉ p := by
      by_contra hall
      push Not at hall
      refine hmne (Ultrafilter.ext fun B ↦ ⟨fun hB ↦ hall B hB, fun hBp ↦ ?_⟩)
      by_contra hBm
      have hBcm : Bᶜ ∈ u m := (Ultrafilter.compl_mem_iff_notMem).mpr hBm
      exact (Ultrafilter.compl_mem_iff_notMem.mp (hall Bᶜ hBcm)) hBp
    rcases hexB with ⟨B, hBm, hBp⟩
    refine ⟨m, B ∩ Pᶜ, le_trans (le_max_left N M) hmge, Filter.inter_mem hBm hPm, ?_, ?_⟩
    · intro hmem_p
      exact hBp (Filter.mem_of_superset hmem_p inter_subset_left)
    · rw [Set.disjoint_left]
      intro a haP haT
      exact haT.2 haP
  let State := {t : ℕ × Set ℕ × Set ℕ // t.2.1 ∈ u t.1 ∧ t.2.1 ∉ p ∧ t.2.2 ∉ p ∧
    t.2.1 ⊆ t.2.2}
  have hinit : ∃ s : State, True := by
    obtain ⟨m, T, _, hTm, hTp, _⟩ := hstep 0 ∅ (by simp)
    exact ⟨⟨(m, T, T), hTm, hTp, hTp, Subset.rfl⟩, trivial⟩
  have hnext : ∀ s : State, ∃ s' : State,
      s.val.1 < s'.val.1 ∧ Disjoint s.val.2.2 s'.val.2.1 ∧ s.val.2.2 ⊆ s'.val.2.2 := by
    intro s
    obtain ⟨m, T, hm, hTm, hTp, hdisj⟩ := hstep (s.val.1 + 1) s.val.2.2 s.prop.2.2.1
    have hunion_not : s.val.2.2 ∪ T ∉ p := by
      intro hmem
      rcases (Ultrafilter.union_mem_iff).mp hmem with h1 | h2
      · exact s.prop.2.2.1 h1
      · exact hTp h2
    refine ⟨⟨(m, T, s.val.2.2 ∪ T), hTm, hTp, hunion_not, subset_union_right⟩,
      Nat.lt_of_succ_le hm, hdisj, subset_union_left⟩
  let seq : ℕ → State := Nat.rec (Classical.choose hinit) (fun _ s ↦ Classical.choose (hnext s))
  let k : ℕ → ℕ := fun n ↦ (seq n).val.1
  let S : ℕ → Set ℕ := fun n ↦ (seq n).val.2.1
  let P : ℕ → Set ℕ := fun n ↦ (seq n).val.2.2
  have hk_strict : StrictMono k := strictMono_nat_of_lt_succ fun n ↦
    (Classical.choose_spec (hnext (seq n))).1
  have hP_mono : Monotone P := monotone_nat_of_le_succ fun n ↦
    (Classical.choose_spec (hnext (seq n))).2.2
  have hS_sub_P : ∀ n, S n ⊆ P n := fun n ↦ (seq n).prop.2.2.2
  have hS_disj : ∀ i j, i < j → Disjoint (S i) (S j) := by
    intro i j hij
    cases j with
    | zero => omega
    | succ m =>
      have him : i ≤ m := by omega
      have hdisj_m : Disjoint (P m) (S (m + 1)) :=
        (Classical.choose_spec (hnext (seq m))).2.1
      exact hdisj_m.mono_left ((hS_sub_P i).trans (hP_mono him))
  let E : Set ℕ := ⋃ j : ℕ, S (2 * j)
  rcases Ultrafilter.mem_or_compl_mem p E with hEp | hEcp
  · have hmem : ∀ᶠ m in atTop, E ∈ u m := hup ((ultrafilter_isOpen_basic E).mem_nhds hEp)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hmem
    have hge : M ≤ k (2 * M + 1) := le_trans (by dsimp; omega) (hk_strict.id_le (2 * M + 1))
    have hEu : E ∈ u (k (2 * M + 1)) := hM (k (2 * M + 1)) hge
    have hSu : S (2 * M + 1) ∈ u (k (2 * M + 1)) := (seq (2 * M + 1)).prop.1
    obtain ⟨a, haE, haS⟩ := (u (k (2 * M + 1))).nonempty_of_mem (Filter.inter_mem hEu hSu)
    obtain ⟨j, hj⟩ := mem_iUnion.mp haE
    rcases lt_or_gt_of_ne (show 2 * j ≠ 2 * M + 1 by omega) with hlt | hgt
    · exact Set.disjoint_left.mp (hS_disj _ _ hlt) hj haS
    · exact Set.disjoint_left.mp (hS_disj _ _ hgt) haS hj
  · have hmem : ∀ᶠ m in atTop, Eᶜ ∈ u m := hup ((ultrafilter_isOpen_basic Eᶜ).mem_nhds hEcp)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hmem
    have hge : M ≤ k (2 * M) := le_trans (by dsimp; omega) (hk_strict.id_le (2 * M))
    have hEcu : Eᶜ ∈ u (k (2 * M)) := hM (k (2 * M)) hge
    have hSu : S (2 * M) ∈ u (k (2 * M)) := (seq (2 * M)).prop.1
    obtain ⟨a, haEc, haS⟩ := (u (k (2 * M))).nonempty_of_mem (Filter.inter_mem hEcu hSu)
    exact haEc (mem_iUnion.mpr ⟨M, haS⟩)

/-- Every sequentially discrete space is totally path-disconnected. -/
theorem totallyPathDisconnected_of_sequentiallyDiscrete
    {X : Type*} [TopologicalSpace X] [SequentiallyDiscreteSpace X] :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  let S : Set I := {t : I | γ t = x}
  have hS_closed : IsClosed S := IsSeqClosed.isClosed fun u t huS hut ↦ by
    have hlim : Tendsto (fun n ↦ γ (u n)) atTop (𝓝 (γ t)) :=
      γ.continuous.continuousAt.tendsto.comp hut
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun n ↦ γ (u n)) (γ t) hlim)
    have hEq : γ (u N) = γ t := hN N le_rfl
    exact hEq.symm.trans (huS N)
  have hSc_closed : IsClosed Sᶜ := IsSeqClosed.isClosed fun u t huSc hut ↦ by
    have hlim : Tendsto (fun n ↦ γ (u n)) atTop (𝓝 (γ t)) :=
      γ.continuous.continuousAt.tendsto.comp hut
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun n ↦ γ (u n)) (γ t) hlim)
    intro htS
    have hEq : γ (u N) = x := (hN N le_rfl).trans htS
    exact huSc N hEq
  have hclopen : IsClopen S := ⟨hS_closed, isClosed_compl_iff.mp hSc_closed⟩
  have hSuniv : S = univ := isClopen_iff.mp hclopen |>.resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨0, γ.source⟩)
  have h1 : (1 : I) ∈ S := hSuniv ▸ mem_univ (1 : I)
  exact (γ.target.symm.trans h1).symm

/-- `BetaNatCocountableTail` is `Ultrafilter ℕ ⊕ ℝ` where nonempty open sets are open on
`Ultrafilter ℕ` and cocountable on `ℝ`. -/
abbrev BetaNatCocountableTail : Type := Ultrafilter ℕ ⊕ ℝ

/-- The cocountable-tail topology on `BetaNatCocountableTail`. -/
@[instance_reducible]
def instTopBetaNatCocountableTail : TopologicalSpace BetaNatCocountableTail where
  IsOpen U := U = ∅ ∨ (IsOpen (Sum.inl ⁻¹' U) ∧ (Sum.inr ⁻¹' U)ᶜ.Countable)
  isOpen_univ := Or.inr ⟨isOpen_univ, by
    rw [preimage_univ, compl_univ]
    exact countable_empty⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUl, hUr⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hVl, hVr⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨hUl.inter hVl, by
          change (Sum.inr ⁻¹' U ∩ Sum.inr ⁻¹' V)ᶜ.Countable
          rw [compl_inter]
          exact hUr.union hVr⟩
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hempty
      rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
      have hUne : U ≠ ∅ := Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩
      have hUr : (Sum.inr ⁻¹' U)ᶜ.Countable := (hS U hUS).resolve_left hUne |>.2
      refine Or.inr ⟨?_, hUr.mono (compl_subset_compl.mpr
        (preimage_mono (subset_sUnion_of_mem hUS)))⟩
      change IsOpen (Sum.inl ⁻¹' ⋃₀ S)
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hVS ↦ ?_
      rcases hS V hVS with rfl | ⟨hVl, _⟩
      · simp
      · exact hVl

attribute [local instance] instTopBetaNatCocountableTail

/-- `BetaNatCocountableTail` contains an embedded copy of `Ultrafilter ℕ`. -/
lemma containsBetaNat_tail : ContainsBetaNat BetaNatCocountableTail := by
  refine ⟨Sum.inl, { eq_induced := ?_, injective := Sum.inl_injective }⟩
  ext W
  rw [isOpen_induced_iff]
  constructor
  · intro hW
    refine ⟨Sum.inl '' W ∪ range Sum.inr, Or.inr ⟨?_, ?_⟩, ?_⟩
    · convert hW using 1
      ext p
      simp
    · have : (Sum.inr ⁻¹' (Sum.inl '' W ∪ range Sum.inr : Set BetaNatCocountableTail))ᶜ = ∅ := by
        ext r
        simp
      rw [this]
      exact countable_empty
    · ext p
      simp
  · rintro ⟨U, rfl | ⟨hUl, _⟩, rfl⟩
    · simp
    · exact hUl

/-- `BetaNatCocountableTail` is preirreducible: any two nonempty open sets meet in `ℝ`. -/
lemma preirreducible_tail : PreirreducibleSpace BetaNatCocountableTail := by
  refine ⟨fun U V hUo hVo ⟨a, _, haU⟩ ⟨b, _, hbV⟩ ↦ ?_⟩
  have hUr : (Sum.inr ⁻¹' U)ᶜ.Countable :=
    hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨a, haU⟩) |>.2
  have hVr : (Sum.inr ⁻¹' V)ᶜ.Countable :=
    hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨b, hbV⟩) |>.2
  have hcnt : ((Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ).Countable := hUr.union hVr
  have hne : ((Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ) ≠ univ := fun h ↦ by
    rw [h] at hcnt
    exact Cardinal.not_countable_real hcnt
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ := by
    by_contra hall
    push Not at hall
    exact hne (eq_univ_iff_forall.mpr hall)
  rw [mem_union, mem_compl_iff, mem_compl_iff, not_or, not_not, not_not] at hr
  exact ⟨Sum.inr r, trivial, hr.1, hr.2⟩

/-- `BetaNatCocountableTail` is sequentially discrete. -/
lemma sequentiallyDiscrete_tail : SequentiallyDiscreteSpace BetaNatCocountableTail := by
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := sequentiallyDiscrete_ultrafilterNat
  refine ⟨fun u x hux ↦ ?_⟩
  cases x with
  | inr r =>
    let C : Set ℝ := {s : ℝ | s ≠ r ∧ ∃ n : ℕ, u n = Sum.inr s}
    have hCcnt : C.Countable := by
      have hsub : C ⊆ range (fun n : ℕ ↦ match u n with | Sum.inr s => s | Sum.inl _ => r) := by
        rintro s ⟨_, n, hn⟩
        exact ⟨n, by simp [hn]⟩
      exact (countable_range _).mono hsub
    let U : Set BetaNatCocountableTail := Sum.inr '' Cᶜ
    have hUo : IsOpen U := Or.inr ⟨by
      have : Sum.inl ⁻¹' U = ∅ := by ext p; simp [U]
      rw [this]; exact isOpen_empty, by
      have : (Sum.inr ⁻¹' U)ᶜ = C := by ext s; simp [U]
      rw [this]; exact hCcnt⟩
    have hrU : Sum.inr r ∈ U := ⟨r, fun h ↦ h.1 rfl, rfl⟩
    have hev : ∀ᶠ n in atTop, u n ∈ U := hux (hUo.mem_nhds hrU)
    refine hev.mono fun n hn ↦ ?_
    rcases hn with ⟨s, hsC, hns⟩
    have hsr : s = r := by
      by_contra hne
      exact hsC ⟨hne, n, hns.symm⟩
    rw [← hns, hsr]
  | inl p =>
    let C : Set ℝ := {s : ℝ | ∃ n : ℕ, u n = Sum.inr s}
    have hCcnt : C.Countable := by
      have hsub : C ⊆ range (fun n : ℕ ↦ match u n with | Sum.inr s => s | Sum.inl _ => (0 : ℝ)) :=
        by rintro s ⟨n, hn⟩; exact ⟨n, by simp [hn]⟩
      exact (countable_range _).mono hsub
    let U : Set BetaNatCocountableTail := (Sum.inr '' C)ᶜ
    have hUo : IsOpen U := Or.inr ⟨by
      have : Sum.inl ⁻¹' U = univ := by ext q; simp [U]
      rw [this]; exact isOpen_univ, by
      have : (Sum.inr ⁻¹' U)ᶜ = C := by ext s; simp [U]
      rw [this]; exact hCcnt⟩
    have hpU : Sum.inl p ∈ U := by simp [U]
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hux (hUo.mem_nhds hpU))
    have hinl : ∀ n ≥ N, ∃ q : Ultrafilter ℕ, u n = Sum.inl q := by
      intro n hn
      cases hun : u n with
      | inl q => exact ⟨q, rfl⟩
      | inr s => exact absurd ⟨s, ⟨n, hun⟩, rfl⟩ (hun ▸ hN n hn)
    let v : ℕ → Ultrafilter ℕ := fun n ↦
      match u (N + n) with
      | Sum.inl q => q
      | Sum.inr _ => p
    have hv_eq : ∀ n, u (N + n) = Sum.inl (v n) := fun n ↦ by
      obtain ⟨q, hq⟩ := hinl (N + n) (Nat.le_add_right N n)
      simp [v, hq]
    have hvp : Tendsto v atTop (𝓝 p) := by
      rw [tendsto_nhds]
      intro W hWo hpW
      let U' : Set BetaNatCocountableTail := Sum.inl '' W ∪ range Sum.inr
      have hU'o : IsOpen U' := Or.inr ⟨by
        have : Sum.inl ⁻¹' U' = W := by ext q; simp [U']
        rw [this]; exact hWo, by
        have : (Sum.inr ⁻¹' U')ᶜ = ∅ := by ext r; simp [U']
        rw [this]; exact countable_empty⟩
      have hpU' : Sum.inl p ∈ U' := Or.inl ⟨p, hpW, rfl⟩
      obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (hux (hU'o.mem_nhds hpU'))
      have hev : ∀ᶠ n in atTop, u (N + n) ∈ U' :=
        Filter.eventually_atTop.mpr ⟨K, fun n hn ↦ hK (N + n) (by omega)⟩
      refine hev.mono fun n hn ↦ ?_
      rw [hv_eq n] at hn
      rcases hn with ⟨q, hqW, hqp⟩ | ⟨r, hr⟩
      · exact (Sum.inl_injective hqp) ▸ hqW
      · exact absurd hr (by simp)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v p hvp)
    rw [Filter.eventually_atTop]
    refine ⟨N + M, fun n hn ↦ ?_⟩
    have h1 : n = N + (n - N) := by omega
    rw [h1, hv_eq (n - N), hM (n - N) (by omega)]

/-- Proof of `TBE-OP-8702`: there exists a preirreducible sequentially discrete space containing
`βℕ`. -/
theorem op8702 : Curated100Frontier8702 :=
  ⟨BetaNatCocountableTail, instTopBetaNatCocountableTail, containsBetaNat_tail,
    preirreducible_tail, sequentiallyDiscrete_tail⟩

/-- Proof of `TBE-OP-8737`: there exists a preirreducible totally path-disconnected space
containing `βℕ`. -/
theorem op8737 : Curated100Frontier8737 := by
  have : SequentiallyDiscreteSpace BetaNatCocountableTail := sequentiallyDiscrete_tail
  exact ⟨BetaNatCocountableTail, instTopBetaNatCocountableTail, containsBetaNat_tail,
    preirreducible_tail, totallyPathDisconnected_of_sequentiallyDiscrete⟩

/-- Proof of `TBE-OP-7442`: there exists a preirreducible space containing `βℕ` that is not
locally path-connected. -/
theorem op7442 : Curated100Frontier7442 := by
  have : SequentiallyDiscreteSpace BetaNatCocountableTail := sequentiallyDiscrete_tail
  have : TotallyPathDisconnectedSpace BetaNatCocountableTail :=
    totallyPathDisconnected_of_sequentiallyDiscrete
  have : PreirreducibleSpace BetaNatCocountableTail := preirreducible_tail
  refine ⟨BetaNatCocountableTail, instTopBetaNatCocountableTail, containsBetaNat_tail,
    preirreducible_tail, fun hLPC ↦ ?_⟩
  have hsing : ∀ x : BetaNatCocountableTail, IsOpen ({x} : Set BetaNatCocountableTail) := by
    intro x
    rw [isOpen_iff_mem_nhds]
    intro y hy
    rw [mem_singleton_iff.mp hy]
    obtain ⟨V, ⟨hVnhds, hVpc⟩, _⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp (univ_mem : univ ∈ 𝓝 x)
    have hVsub : V ⊆ {x} := fun z hzV ↦
      (TotallyPathDisconnectedSpace.eq_of_joined x z
        (hVpc.joinedIn x (mem_of_mem_nhds hVnhds) z hzV).joined).symm
    exact Filter.mem_of_superset hVnhds hVsub
  obtain ⟨z, _, hz0, hz1⟩ := PreirreducibleSpace.isPreirreducible_univ
    ({Sum.inr (0 : ℝ)} : Set BetaNatCocountableTail)
    ({Sum.inr (1 : ℝ)} : Set BetaNatCocountableTail)
    (hsing _) (hsing _) ⟨Sum.inr 0, trivial, rfl⟩ ⟨Sum.inr 1, trivial, rfl⟩
  have h01 : (0 : ℝ) = 1 := Sum.inr_injective ((mem_singleton_iff.mp hz0).symm.trans
    (mem_singleton_iff.mp hz1))
  exact zero_ne_one h01

end BetaNatCocountableTail

end TopologyByExample.OpenProblems.Solutions.AgyProfilesWave12
