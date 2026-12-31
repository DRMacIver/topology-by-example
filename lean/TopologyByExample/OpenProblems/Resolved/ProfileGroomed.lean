/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.GammaPairBoolean
import TopologyByExample.Theorems.FrechetProductConverse
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# Groomed groups and the ideal of nowhere dense sets

A countable Fréchet group without a countable local base supplies two
counterexamples under CH. Strong Fréchet selection lets us avoid countable
families of nowhere dense sets. This excludes a determining sequence of
compact sets, and also defeats the first alternative of the ideal axiom.
The other alternative would give a countable local π-base, impossible in
this group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileGroomed

open QagtPartQ3

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

private theorem singleton (hn : ¬FirstCountableTopology G) (x : G) :
    IsNowhereDense ({x} : Set G) := by
  apply isClosed_singleton.isNowhereDense_iff.mpr
  apply eq_empty_of_forall_notMem
  intro y hy
  obtain rfl : y = x := interior_subset hy
  have hd : DiscreteTopology G := (MulAction.IsPretransitive.discreteTopology_iff G y).mpr
    (interior_eq_iff_isOpen.mp (Subset.antisymm interior_subset (singleton_subset_iff.mpr hy)))
  exact hn inferInstance

private theorem compact [Countable G] (hn : ¬FirstCountableTopology G)
    {K : Set G} (hk : IsCompact K) : IsNowhereDense K := by
  apply hk.isClosed.isNowhereDense_iff.mpr
  apply eq_empty_of_forall_notMem
  intro x hx
  have := hk.locallyCompactSpace_of_mem_nhds_of_group (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun y : G ↦ {y}) (fun _ ↦ isClosed_singleton)
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, rfl⟩)
  exact hy.ne_empty (isClosed_singleton.isNowhereDense_iff.mp (singleton hn y))

variable [FrechetUrysohnSpace G]

private theorem avoid (hn : ¬FirstCountableTopology G) {D : Set G} (hd : Dense D)
    (x : G) {S : Set (Set G)} (hc : S.Countable) (hs : ∀ A ∈ S, IsNowhereDense A) :
    ∃ u : ℕ → G, Function.Injective u ∧ (∀ n, u n ∈ D) ∧ x ∉ range u ∧
      Tendsto u atTop (𝓝 x) ∧ ∀ A ∈ S, {n | u n ∈ A}.Finite := by
  classical
  have : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩
  let E := hc.finiteExhaustion
  let W (n) := {x} ∪ ⋃ A ∈ E n, A
  have hm : Monotone W := fun _ _ h ↦ union_subset_union_right _
    (iUnion₂_mono' fun A ha ↦ ⟨A, E.mono h ha, Subset.rfl⟩)
  have hw (n) : IsNowhereDense (W n) := by
    have he : E n ⊆ S := (subset_iUnion (fun i ↦ E i) n).trans E.iUnion_eq.subset
    apply (singleton hn x).union
    have hi := IsNowhereDense.biUnion (f := id) (u := (E.finite n).toFinset)
      (fun A ha ↦ hs A (he ((E.finite n).mem_toFinset.mp ha)))
    simpa using hi
  let R (n) := D \ closure (W n)
  have hR (n) : Dense (R n) := by
    have h := (isClosed_isNowhereDense_iff_compl.mp
      ⟨isClosed_closure, (hw n).closure⟩).2
    rw [dense_iff_inter_open]
    intro U hu hne
    obtain ⟨p, hp, hp'⟩ := hd.inter_open_nonempty _ (hu.inter isClosed_closure.isOpen_compl)
      (h.inter_open_nonempty U hu hne)
    exact ⟨p, hp.1, hp', hp.2⟩
  have hr : Antitone R := fun _ _ h ↦ sdiff_subset_sdiff_right (closure_mono (hm h))
  obtain ⟨u, hu, ht⟩ := StronglyFrechetUrysohn.of_group R x hr (fun n ↦ hR n x)
  have hx : x ∉ range u := by
    rintro ⟨n, hn⟩
    exact (hu n).2 (subset_closure (Or.inl hn))
  have hi : (range u).Infinite := fun hf ↦ hx (hf.isClosed.mem_of_tendsto ht
    (Eventually.of_forall fun n ↦ mem_range_self n))
  let e := hi.natEmbedding _
  choose v hv using fun n ↦ (e n).property
  have hinj : Function.Injective (u ∘ v) := by
    intro i j he
    exact e.injective (Subtype.ext ((hv i).symm.trans (he.trans (hv j))))
  have hv' : Function.Injective v := Function.Injective.of_comp hinj
  refine ⟨u ∘ v, hinj, fun n ↦ (hu _).1, fun he ↦ hx (range_comp_subset_range _ _ he),
    ht.comp hv'.nat_tendsto_atTop, ?_⟩
  intro A ha
  have he : A ∈ ⋃ n, E n := by rwa [E.iUnion_eq]
  obtain ⟨n, hn⟩ := mem_iUnion.mp he
  refine ((finite_Iio n).preimage hv'.injOn).subset ?_
  intro i hi
  exact lt_of_not_ge fun hl ↦ (hu (v i)).2
    (subset_closure (Or.inr (mem_iUnion₂.mpr ⟨A, E.mono hl hn, hi⟩)))

private theorem groomed (hn : ¬FirstCountableTopology G) : IsGroomedSpace G := by
  intro D hd x
  obtain ⟨u, hi, hu, _, ht, _⟩ := avoid hn hd x countable_empty (by simp)
  exact Or.inl ⟨u, hi, hu, ht⟩

private theorem strongly (hn : ¬FirstCountableTopology G) : IsStronglyGroomedSpace G := by
  intro D hd
  obtain ⟨u, hi, hu, _, ht, _⟩ := avoid hn hd 1 countable_empty (by simp)
  exact ⟨u, 1, hi, hu, ht⟩

private theorem not_komega [Countable G] (hn : ¬FirstCountableTopology G) :
    ¬ IsKOmegaSpace G := by
  rintro ⟨K, hk, _, h⟩
  obtain ⟨u, _, _, hx, ht, hu⟩ := avoid hn dense_univ 1 (countable_range K)
    (forall_mem_range.mpr fun n ↦ compact hn (hk n))
  apply hx
  apply (h (range u) ?_).mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)
  intro n
  have hf := (hu _ (mem_range_self n)).image u
  refine ((hf.preimage (f := (Subtype.val : K n → G)) Subtype.val_injective.injOn).subset
    ?_).isClosed
  rintro y ⟨i, hi⟩
  exact ⟨i, show u i ∈ K n from hi.symm ▸ y.property, hi⟩

omit [FrechetUrysohnSpace G] [Group G] [IsTopologicalGroup G] [T2Space G] in
private theorem interior_sub {H U : Set G} (h : IsNowhereDense (H \ U)) :
    interior (closure H) ⊆ closure U := by
  intro x hx
  by_contra hn
  have hs : interior (closure H) \ closure U ⊆ closure (H \ U) := by
    intro y hy
    have ht : H ⊆ U ∪ H \ U := by
      intro z hz
      by_cases hu : z ∈ U
      · exact Or.inl hu
      exact Or.inr ⟨hz, hu⟩
    have hu := closure_mono ht (interior_subset hy.1)
    rw [closure_union] at hu
    exact hu.resolve_left hy.2
  have he := interior_maximal hs (isOpen_interior.sdiff isClosed_closure) ⟨hx, hn⟩
  exact (show x ∉ (∅ : Set G) by simp) (Eq.mp (congrArg (x ∈ ·) h) he)

omit [FrechetUrysohnSpace G] [T2Space G] in
private theorem first {S : Set (Set G)} (hc : S.Countable)
    (hs : ∀ H ∈ S, ¬IsNowhereDense H)
    (he : ∀ U, IsOpen U → (1 : G) ∈ U → ∃ H ∈ S, IsNowhereDense (H \ U)) :
    FirstCountableTopology G where
  nhds_generated_countable x := by
    have : Countable S := hc
    let V (H : S) := interior (closure H.val)
    let B (H : S) := {y | ∃ a ∈ V H, ∃ b ∈ V H, y = x * (a⁻¹ * b)}
    suffices (𝓝 x).HasBasis (fun _ : S ↦ True) B from this.isCountablyGenerated
    rw [hasBasis_iff]
    intro U
    constructor
    · intro hu
      have ct : Continuous (fun p : G × G ↦ x * (p.1⁻¹ * p.2)) := by fun_prop
      have hm : (fun p : G × G ↦ x * (p.1⁻¹ * p.2)) ⁻¹' U ∈ 𝓝 (1, 1) :=
        ct.continuousAt.preimage_mem_nhds (by simpa using hu)
      obtain ⟨A, ha, C, hc, hsub⟩ := mem_nhds_prod_iff.mp hm
      obtain ⟨W, hw, hcw, hw'⟩ := exists_mem_nhds_isClosed_subset (inter_mem ha hc)
      obtain ⟨H, hH, hh⟩ := he _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hw)
      have hV : V ⟨H, hH⟩ ⊆ A ∩ C :=
        (interior_sub hh).trans ((closure_minimal interior_subset hcw).trans hw')
      refine ⟨⟨H, hH⟩, trivial, ?_⟩
      rintro _ ⟨a, ha, b, hb, rfl⟩
      exact hsub (show (a, b) ∈ A ×ˢ C from ⟨(hV ha).1, (hV hb).2⟩)
    rintro ⟨H, _, hH⟩
    obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp (hs _ H.property)
    have ct : Continuous (fun y ↦ a * (x⁻¹ * y)) := by fun_prop
    apply mem_of_superset (ct.continuousAt.preimage_mem_nhds
      (show V H ∈ 𝓝 (a * (x⁻¹ * x)) by simpa [V] using isOpen_interior.mem_nhds ha))
    exact fun y hy ↦ hH ⟨a, ha, _, hy, by simp⟩

/-- Under CH a countable strongly groomed group can be neither first countable
nor determined by a countable compact cover. -/
public theorem op1560 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HrusakShibakovEveryCountableStronglyGroomedGroupC1OrKOmega := by
  obtain ⟨G, _, _, hc, _, _, hg, ht, _, hn⟩ := GammaPair.exists_boolean ch
  intro h
  exact not_komega hn ((h G hc hg ht (strongly hn)).resolve_left hn)

/-- Under CH the ideal of nowhere dense sets refutes the unrestricted ideal
dichotomy for countable groomed groups. -/
public theorem op1561 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HrusakShibakovIiaGroomedGroupsAllInvariantIdeals := by
  obtain ⟨G, _, _, hc, _, _, hg, ht, _, hn⟩ := GammaPair.exists_boolean ch
  intro h
  rcases h G {s | IsNowhereDense s} hc hg ht (groomed hn) isNowhereDense_empty
    (fun _ ha _ hb ↦ IsNowhereDense.mono hb ha)
    (fun _ ha _ hb ↦ IsNowhereDense.union ha hb)
    (fun g _ ha ↦ (Homeomorph.mulLeft g).isInducing.isNowhereDense_image ha)
    with ⟨S, hs, hc, hh⟩ | ⟨S, hc, hs, hh⟩
  · obtain ⟨u, hi, _, _, ht, hu⟩ := avoid hn dense_univ 1 hc (fun _ h ↦ hs h)
    obtain ⟨A, ha, hinf⟩ := hh u hi ht
    exact hinf (hu A ha)
  exact hn (first hc hs hh)

assert_standard_axioms op1560
assert_standard_axioms op1561

end TopologyByExample.OpenProblems.Resolved.ProfileGroomed
