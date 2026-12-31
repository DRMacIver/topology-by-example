/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.ProfileColumns
public import TopologyByExample.Spaces.TinyBundle007
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.Expansion
import TopologyByExample.Theorems.BanachCK.Psi
import Mathlib.Tactic

/-!
# A compact space with Fréchet–Urysohn finite powers under CH

Take the one-point compactification of the Ψ-space of the lifted rows. For finite
products, countable tightness reduces the question to a countable set. We can then
keep track of the branch tips with a natural parameter, and the finite-tuple
selection principle handles the isolated coordinates.

In contrast, in the countable power the diagonal obtained by taking one point
in every column accumulates at the constant infinity. Maximality of the family
of supports prevents convergence to that point along any sequence of the diagonal.

Gruenhage used a similar division of a maximal almost disjoint family for a countable,
noncompact example under Martin's axiom. Countable tightness of finite powers is Malyhin's
theorem, formalised by Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.ProfileColumns

open PsiSpace

noncomputable section

variable {A : Set Row}

/-- Each row is placed in its own designated column before compactification. -/
public abbrev Space (A : Set Row) := OnePoint (PsiSpace (trace '' A))

private def node (A : Set Row) (n : ℕ) : Space A :=
  (PsiSpace.nat n : PsiSpace (trace '' A))

private def tip (A : Set Row) (a : trace '' A) : Space A :=
  (PsiSpace.point a : PsiSpace (trace '' A))

private theorem node_inj : Function.Injective (node A) :=
  fun _ _ h ↦ PsiSpace.nat.inj (OnePoint.coe_injective h)

private theorem t2 (h : System A) : T2Space (Space A) := by
  have : T2Space (PsiSpace (trace '' A)) := by
    apply PsiSpace.t2Space
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hn
    refine ((h.separate ha hb (fun e ↦ hn (congrArg trace e))).image (Nat.pair a.1)).subset ?_
    intro n hn
    exact ⟨n.unpair.2, ⟨hn.1.2, hn.2.2⟩, by rw [← hn.1.1, Nat.pair_unpair]⟩
  infer_instance

private theorem near_infty {U : Set (Space A)} (hu : U ∈ 𝓝 ∞) :
    ∃ N : ℕ, ∃ T ⊆ A, T.Finite ∧ ∃ E : Set (Space A), E.Finite ∧
      (∀ x, x ∉ range (node A) → x ∉ E → x ∈ U) ∧
      (∀ n ≥ N, (∀ a ∈ T, n ∉ trace a) → node A n ∈ U) := by
  obtain ⟨K, hk, hs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
  obtain ⟨F, hf, hg⟩ := compact_cover hk.2
  obtain ⟨N, hN⟩ := eventually_atTop.mp hg
  choose a ha ht using fun b : trace '' A ↦ b.prop
  refine ⟨N, a '' (F : Set _), image_subset_iff.mpr (fun b _ ↦ ha b),
    F.finite_toSet.image _, tip A '' (F : Set _), F.finite_toSet.image _, ?_, ?_⟩
  · intro x hn he
    induction x using OnePoint.rec with
    | infty => exact mem_of_mem_nhds hu
    | coe x =>
      cases x with
      | nat n => exact (hn ⟨n, rfl⟩).elim
      | point b =>
        exact hs (Or.inl ⟨_, fun h ↦ he ⟨b, hf b h, rfl⟩, rfl⟩)
  intro n hn havoid
  apply hs
  refine Or.inl ⟨PsiSpace.nat n, fun h ↦ ?_, rfl⟩
  obtain ⟨b, hb, hnb⟩ := hN n hn h
  exact havoid _ (mem_image_of_mem a hb) (by rwa [ht])

private theorem tight : CountablyTightSpace (Space A) := by
  refine ⟨fun S x hx ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty =>
    by_cases hc : S.Countable
    · exact ⟨S, Subset.rfl, hc, hx⟩
    have hi : (S \ range (node A)).Infinite :=
      fun h ↦ hc (h.countable.of_sdiff (countable_range _))
    obtain ⟨D, hd, hdc, hdi⟩ := hi.exists_subset_countable_infinite
    refine ⟨D, hd.trans sdiff_subset, hdc, mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
    obtain ⟨_, _, _, _, E, he, hh, -⟩ := near_infty hu
    obtain ⟨y, hy, hye⟩ := hdi.exists_notMem_finite he
    exact ⟨y, hh y (hd hy).2 hye, hy⟩
  | coe p =>
    have : (𝓝 (p : Space A)).IsCountablyGenerated := by
      rw [OnePoint.nhds_coe_eq]
      infer_instance
    obtain ⟨V, hv⟩ := (𝓝 (p : Space A)).exists_antitone_basis
    choose y hy hyS using fun n ↦ mem_closure_iff_nhds.mp hx _ (hv.mem n)
    refine ⟨range y, range_subset_iff.mpr hyS, countable_range _,
      mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
    obtain ⟨n, hn⟩ := hv.mem_iff.mp hu
    exact ⟨y n, hn (hy n), mem_range_self _⟩

/-- A natural parameter handles all the first-countable coordinates. At infinity,
it handles the countably many individual points that can occur in a sequence. -/
private theorem guards {S : Set (Space A)} (hc : S.Countable)
    (x : Space A) : ∃ V : ℕ → Set (Space A), (∀ n, V n ∈ 𝓝 x) ∧
      ∀ (z : ℕ → Space A) (u w : ℕ → ℕ),
      (∀ n, z n ∈ S ∧ z n ∈ V (u n) ∧ n ≤ u n ∧ n ≤ w n) →
      (x = ∞ → ∀ n d, z n = node A d → w n = d) →
      (∀ a ∈ A, ∀ᶠ n in atTop, w n ∉ trace a) → Tendsto z atTop (𝓝 x) := by
  induction x using OnePoint.rec with
  | coe p =>
    have : (𝓝 (p : Space A)).IsCountablyGenerated := by
      rw [OnePoint.nhds_coe_eq]
      infer_instance
    obtain ⟨V, hv⟩ := (𝓝 (p : Space A)).exists_antitone_basis
    refine ⟨V, hv.mem, fun z u w hz _ _ ↦ tendsto_def.mpr fun U hu ↦ ?_⟩
    obtain ⟨m, hm⟩ := hv.mem_iff.mp hu
    exact (eventually_ge_atTop m).mono fun n hn ↦
      hm (hv.antitone (hn.trans (hz n).2.2.1) (hz n).2.1)
  | infty =>
    let E := (hc.mono (sdiff_subset (s := S) (t := {∞}))).finiteExhaustion
    have hE (n) : (E n)ᶜ ∈ 𝓝 (∞ : Space A) := by
      have hs : E n ⊆ S \ {∞} := (subset_iUnion (fun k ↦ E k) n).trans E.iUnion_eq.subset
      exact (E.finite n).isClosed.isOpen_compl.mem_nhds fun h ↦ (hs h).2 rfl
    refine ⟨fun n ↦ (E n)ᶜ, hE, fun z u w hz hcode havoid ↦ tendsto_def.mpr fun U hu ↦ ?_⟩
    obtain ⟨N, T, ht, hf, F, hh, hother, hnode⟩ := near_infty hu
    have htend : ∀ᶠ n in atTop, ∀ a ∈ T, w n ∉ trace a :=
      (eventually_all_finite hf).mpr fun a ha ↦ havoid a (ht ha)
    have hrem : ∀ᶠ n in atTop, ∀ e ∈ F, e ∈ S \ {∞} → e ∈ E n := by
      refine (eventually_all_finite hh).mpr fun e _ ↦ ?_
      by_cases he : e ∈ S \ {∞}
      · exact (eventually_finite E he).mono fun _ h _ ↦ h
      exact Eventually.of_forall fun _ h ↦ (he h).elim
    filter_upwards [htend, hrem, eventually_ge_atTop N] with n hn hF hN
    change z n ∈ U
    by_cases hi : z n = ∞
    · rw [hi]
      exact mem_of_mem_nhds hu
    by_cases hd : z n ∈ range (node A)
    · obtain ⟨d, he⟩ := hd
      have he' := hcode rfl n d he.symm
      rw [← he, ← he']
      exact hnode _ (hN.trans (hz n).2.2.2) hn
    exact hother _ hd fun h ↦ (hz n).2.1 (E.mono (hz n).2.2.1 (hF _ h ⟨(hz n).1, hi⟩))

private theorem row_avoid [T2Space (Space A)] {a : Row} (ha : a ∈ A) :
    ∀ᶠ z in 𝓝 (∞ : Space A), ∀ n, z = node A n → n ∉ trace a := by
  let b : trace '' A := ⟨trace a, mem_image_of_mem _ ha⟩
  let K := OnePoint.some '' (basic b ∅)
  have hk : IsCompact K := (isCompact_basic b ∅).image OnePoint.continuous_coe
  have h : ∞ ∉ K := by
    rintro ⟨x, _, hx⟩
    exact OnePoint.coe_ne_infty x hx
  filter_upwards [hk.isClosed.isOpen_compl.mem_nhds h] with z hz
  rintro n rfl hn
  exact hz ⟨PsiSpace.nat n, inl_mem_basic_iff.mpr ⟨hn, by simp⟩, rfl⟩

private theorem approximable [T2Space (Space A)] (x : Space A) (m : ℕ) {T : Set Row}
    (ht : T ⊆ A) (hf : T.Finite) :
    ∀ᶠ z in 𝓝 x, ∃ n ≥ m, (∀ a ∈ T, n ∉ trace a) ∧
      (x = ∞ → ∀ d, z = node A d → n = d) := by
  obtain ⟨j, -, hj⟩ := infinite_univ.exists_notMem_finite (hf.image Prod.fst)
  have avoid : ∀ a ∈ T, Nat.pair j m ∉ trace a :=
    fun a ha h ↦ hj ⟨a, ha, ((pair_mem _ _ _).mp h).1.symm⟩
  by_cases hx : x = ∞
  case neg =>
    exact Eventually.of_forall fun _ ↦
      ⟨_, Nat.right_le_pair _ _, avoid, fun h ↦ (hx h).elim⟩
  subst x
  have hv : ∀ᶠ z in 𝓝 (∞ : Space A), ∀ a ∈ T, ∀ n, z = node A n → n ∉ trace a :=
    (eventually_all_finite hf).mpr fun a ha ↦ row_avoid (ht ha)
  have h : ∞ ∉ node A '' Iio m := by
    rintro ⟨d, _, hd⟩
    exact OnePoint.coe_ne_infty _ hd
  filter_upwards [hv, ((finite_Iio m).image (node A)).isClosed.isOpen_compl.mem_nhds h]
    with z hz hn
  by_cases he : z ∈ range (node A)
  · obtain ⟨n, rfl⟩ := he
    exact ⟨n, le_of_not_gt fun h ↦ hn ⟨n, h, rfl⟩, fun a ha ↦ hz a ha n rfl,
      fun _ _ h ↦ node_inj h⟩
  exact ⟨_, Nat.right_le_pair _ _, avoid, fun _ d h ↦ (he ⟨d, h.symm⟩).elim⟩

/-- Selection for finite tuples gives Fréchet–Urysohn finite powers. -/
public theorem finite_powers (h : System A) (k : ℕ) :
    FrechetUrysohnSpace (Fin k → Space A) := by
  have : T2Space (Space A) := t2 h
  have : CountablyTightSpace (Space A) := tight
  have : CountablyTightSpace (Fin k → Space A) := Expansion.countablyTightSpace_pow k
  refine ⟨fun D x hx ↦ ?_⟩
  obtain ⟨S, hs, hc, hx⟩ := CountablyTightSpace.out D x hx
  choose V hv ht using fun i ↦ guards (hc.image (fun y ↦ y i)) (x i)
  let R := {p : Test k | ∃ y ∈ S, ∀ i, y i ∈ V i p.1 ∧
    (x i = ∞ → ∀ d, y i = node A d → p.2 i = d)}
  have he : Eligible A R := by
    intro m F hf hf'
    have hall : ∀ᶠ y in 𝓝 x, ∀ i, y i ∈ V i m ∧ ∃ n ≥ m, (∀ a ∈ F, n ∉ trace a) ∧
        (x i = ∞ → ∀ d, y i = node A d → n = d) := by
      refine eventually_all.mpr fun i ↦ ?_
      have hh : Tendsto (fun y : Fin k → Space A ↦ y i) (𝓝 x) (𝓝 (x i)) :=
        (continuous_apply i).continuousAt
      exact hh.eventually ((eventually_mem_set.mpr (hv i m)).and
        (approximable (x i) m hf hf'))
    obtain ⟨y, hy, hys⟩ := mem_closure_iff_nhds.mp hx _ hall
    choose w hw ha hw' using fun i ↦ (hy i).2
    exact ⟨(m, w), ⟨y, hys, fun i ↦ ⟨(hy i).1, hw' i⟩⟩, le_rfl,
      fun i ↦ ⟨hw i, ha i⟩⟩
  obtain ⟨p, hp, ha⟩ := h.select k R he
  choose y hy hvy using fun n ↦ (hp n).1
  refine ⟨y, fun n ↦ hs (hy n), tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  exact ht i (fun n ↦ y n i) (fun n ↦ (p n).1) (fun n ↦ (p n).2 i)
    (fun n ↦ ⟨mem_image_of_mem _ (hy n), (hvy n i).1, (hp n).2.1, (hp n).2.2 i⟩)
    (fun h n ↦ (hvy n i).2 h) (fun a h ↦ ha a h i)

private def diag (A : Set Row) (n i : ℕ) := node A (Nat.pair i n)

private theorem in_closure (h : System A) :
    (fun _ : ℕ ↦ (∞ : Space A)) ∈ closure (range (diag A)) := by
  classical
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨I, V, hv, hs⟩ := isOpen_pi_iff.mp ho _ hx
  choose! N T ht hf E _ _ hh using fun i (hi : i ∈ I) ↦
    near_infty (show V i ∈ 𝓝 (∞ : Space A) from (hv i hi).1.mem_nhds (hv i hi).2)
  have hT : (⋃ i ∈ I, T i) ⊆ A := iUnion₂_subset fun i hi ↦ ht i hi
  obtain ⟨n, hn, ha⟩ := h.escape _ hT (I.finite_toSet.biUnion hf) (I.sup N)
  refine ⟨diag A n, hs fun i hi ↦ ?_, mem_range_self _⟩
  exact hh i hi (Nat.pair i n)
    (((Finset.le_sup (f := N) hi).trans hn).trans (Nat.right_le_pair _ _)) fun a hat hna ↦
      ha a (mem_iUnion₂.mpr ⟨i, hi, hat⟩) ((pair_mem _ _ _).mp hna).2

/-- The sequence of points taking the same second coordinate in every column
prevents the countable power from being Fréchet–Urysohn. -/
public theorem not_countable_power (h : System A) : ¬FrechetUrysohnSpace (ℕ → Space A) := by
  have : T2Space (Space A) := t2 h
  intro hf
  obtain ⟨y, hy, ht⟩ := mem_closure_iff_seq_limit.mp (in_closure h)
  choose u hu using hy
  have hc (i) : Tendsto (fun n ↦ diag A (u n) i) atTop (𝓝 ∞) := by
    simp only [hu]
    exact tendsto_pi_nhds.mp ht i
  have hi : (range u).Infinite := by
    intro hfin
    let d := fun n ↦ diag A n 0
    have he : ∞ ∈ d '' range u := (hfin.image d).isClosed.mem_of_tendsto (hc 0)
      (Eventually.of_forall fun n ↦ mem_image_of_mem d (mem_range_self _))
    obtain ⟨_, _, he⟩ := he
    exact OnePoint.coe_ne_infty _ he
  obtain ⟨a, ha, hinf⟩ := h.meets (range u) hi
  have hv : ∀ᶠ n in atTop, u n ∉ a.2 := by
    filter_upwards [(hc a.1).eventually (row_avoid ha)] with n hn
    exact fun he ↦ hn (Nat.pair a.1 (u n)) rfl ((pair_mem _ _ _).mpr ⟨rfl, he⟩)
  obtain ⟨M, hm⟩ := eventually_atTop.mp hv
  apply hinf
  refine ((finite_Iio M).image u).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge (fun he ↦ hm n he hn), rfl⟩

open QagtPartQ2

/-- Under CH a single compact Hausdorff space witnesses failure of countable
productivity despite Fréchet–Urysohn finite powers. -/
public theorem op4954 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    NyikosZfcCompactSpaceFinitePowersFrechetCountablePowerNotFrechet := by
  obtain ⟨A, h⟩ := system_of_ch ch
  exact ⟨Space A, inferInstance, inferInstance, t2 h, finite_powers h, not_countable_power h⟩

/-- The constant family gives the corresponding CH example for finite subproducts. -/
public theorem op4953 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    NyikosZfcCountableProductCompactFrechetNotFrechet := by
  obtain ⟨X, t, hc, ht, hf, hn⟩ := op4954 ch
  refine ⟨fun _ ↦ X, fun _ ↦ t, fun _ ↦ ⟨hc, ht⟩, fun F ↦ ?_, hn⟩
  have := hf (Fintype.card F)
  let e : (F → X) ≃ₜ (Fin (Fintype.card F) → X) :=
    Homeomorph.piCongrLeft (Y := fun _ ↦ X) (Fintype.equivFin F)
  exact e.isInducing.frechetUrysohnSpace

assert_standard_axioms op4953
assert_standard_axioms op4954

end

end TopologyByExample.OpenProblems.Resolved.ProfileColumns
