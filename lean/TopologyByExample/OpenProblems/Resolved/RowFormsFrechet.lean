/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.RowFormsGraph

/-!
# A separable countably compact Fréchet group under CH

The subgroup of the Boolean cube with countably many allowed changes
captures convergent subsequences. This yields countable compactness. To
obtain the Fréchet property, fix a point in the closure of a set and first
take sequential limits with prescribed first projection. These limits
accumulate at the point and belong to a translate of a Σ-product. A
countable set of them suffices, reducing to the countable case.

The graph on finitely supported vectors is dense, but the characters have
nonzero values arbitrarily late on every row of coordinate vectors. This
prevents a single convergent sequence from containing tails of all the
rows. The group has the α₄ property and fails α₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.RowForms

variable {χ : Family}

private theorem converges (h : Captures χ) (a : ℕ → group χ) :
    ∃ (t : ℕ → ℕ) (y : group χ), Tendsto t atTop atTop ∧ Tendsto (a ∘ t) atTop (𝓝 y) := by
  obtain ⟨t, p, ht, hp, hc, _⟩ := h (fun i ↦ (a i.1).val) fun i ↦ (a i.1).property
  exact ⟨Prod.fst ∘ t, ⟨p, hp⟩, ht, tendsto_subtype_rng.mpr hc⟩

private theorem cc (h : Captures χ) : CountablyCompactSpace (group χ) := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun a _ ↦ ?_)
  obtain ⟨t, y, ht, hy⟩ := converges h a
  exact ⟨y, mem_univ _, hy.mapClusterPt.of_comp ht⟩

private theorem select_rows (h : Captures χ) (x : group χ) (a : ℕ × ℕ → group χ)
    (ha : ∀ n, x ∈ closure (range fun m ↦ a (n, m))) :
    ∃ t : ℕ → ℕ × ℕ, Tendsto (Prod.fst ∘ t) atTop atTop ∧ Tendsto (a ∘ t) atTop (𝓝 x) := by
  let g (p : group χ) := p.val - x.val
  have hg : Continuous g := continuous_subtypeVal.sub continuous_const
  obtain ⟨t, p, ht, _, hp, he⟩ := h (g ∘ a) fun i ↦ (group χ).sub_mem (a i).property x.property
  have hp0 : p = 0 := he fun n ↦ by
    have hm := image_closure_subset_closure_image hg (mem_image_of_mem _ (ha n))
    rw [← range_comp, show g x = 0 from sub_self _] at hm
    exact hm
  subst p
  refine ⟨t, ht, tendsto_subtype_rng.mpr ?_⟩
  have ht' := hp.add_const x.val
  simpa only [Function.comp_apply, g, sub_add_cancel, zero_add] using ht'

private theorem alpha_four (h : Captures χ) : IsAlpha4Space (group χ) := by
  intro x s hs
  let a : ℕ × ℕ → group χ := Function.uncurry s
  obtain ⟨t, ht, hx⟩ := select_rows h x a fun n ↦ mem_closure_of_tendsto (hs n)
    (Eventually.of_forall fun k ↦ mem_range_self k)
  refine ⟨a ∘ t, hx, fun hf ↦ ?_⟩
  obtain ⟨m, hm⟩ := hf.bddAbove
  obtain ⟨k, hk⟩ := (ht.eventually (eventually_gt_atTop m)).exists
  exact hk.not_ge (hm (show ((range (s (t k).1)) ∩ range (a ∘ t)).Nonempty from
    ⟨a (t k), ⟨(t k).2, rfl⟩, mem_range_self k⟩))

private theorem fiber {x : group χ} {B : Set (group χ)} (hx : x ∈ closure B)
    (hb : ∀ y ∈ B, y.val.1 = x.val.1) : x ∈ seqClosure B := by
  classical
  have hc (y : B) : {i | y.val.val.2 i ≠ x.val.2 i}.Countable := by
    refine (Set.Countable.union y.val.property x.property).mono ?_
    intro i hi
    by_contra h
    have hy : y.val.val.2 i = χ i y.val.val.1 := not_ne_iff.mp fun he ↦ h (Or.inl he)
    rw [hb _ y.property] at hy
    exact h (Or.inr fun he ↦ hi (hy.trans he.symm))
  choose e he using fun y ↦ countable_iff_exists_subset_range.mp (hc y)
  have test (S : Finset OmegaOne) : ∃ y : B, ∀ i ∈ S, y.val.val.2 i = x.val.2 i := by
    have hv (i : OmegaOne) : Continuous (fun p : group χ ↦ p.val.2 i) :=
      (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)
    have ho : IsOpen (⋂ i ∈ S, {p : group χ | p.val.2 i = x.val.2 i}) :=
      isOpen_biInter_finset fun i _ ↦ (isOpen_discrete ({x.val.2 i} : Set F)).preimage
        (hv i)
    obtain ⟨y, hy, hB⟩ := mem_closure_iff.mp hx _ ho (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨⟨y, hB⟩, mem_iInter₂.mp hy⟩
  let R (n : ℕ) (s : Iio n → B) (y : B) :=
    ∀ j : Iio n, ∀ k < n, y.val.val.2 (e (s j) k) = x.val.2 (e (s j) k)
  have step (n : ℕ) (s : Iio n → B) : ∃ y, R n s y := by
    let S := Finset.univ.biUnion fun j ↦ (Finset.range n).image (e (s j))
    obtain ⟨y, hy⟩ := test S
    exact ⟨y, fun j k hk ↦ hy _ (Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ _,
      Finset.mem_image_of_mem _ (Finset.mem_range.mpr hk)⟩)⟩
  obtain ⟨u, hu⟩ := select R step
  refine ⟨fun n ↦ (u n).val, fun n ↦ (u n).property, tendsto_subtype_rng.mpr ?_⟩
  refine Tendsto.prodMk_nhds (tendsto_const_nhds.congr'
    (Eventually.of_forall fun n ↦ (hb _ (u n).property).symm)) (tendsto_pi_nhds.mpr ?_)
  intro i
  refine tendsto_const_nhds.congr' ?_
  by_cases h : ∃ j, (u j).val.val.2 i ≠ x.val.2 i
  · obtain ⟨j, hj⟩ := h
    obtain ⟨k, rfl⟩ := he (u j) hj
    filter_upwards [eventually_gt_atTop j, eventually_gt_atTop k] with n hn hk
    exact (hu n ⟨j, hn⟩ k hk).symm
  exact Eventually.of_forall fun n ↦ (not_ne_iff.mp fun he ↦ h ⟨n, he⟩).symm

private theorem frechet (h : Captures χ) : FrechetUrysohnSpace (group χ) := by
  refine ⟨fun A x hx ↦ ?_⟩
  let B := {y : group χ | y.val.1 = x.val.1 ∧ y ∈ seqClosure A}
  have hb : x ∈ closure B := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
    let g (y : group χ) := y.val.1
    have hg : Continuous g := continuous_fst.comp continuous_subtypeVal
    have hA : x ∈ closure (A ∩ V) := by
      refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨y, ⟨hy, hyV⟩, hyA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hv)
      exact ⟨y, hy, hyA, hyV⟩
    have hcl := image_closure_subset_closure_image hg (mem_image_of_mem _ hA)
    obtain ⟨a, ha, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hcl
    choose u hu he using ha
    obtain ⟨t, y, ht', hy⟩ := converges h u
    refine ⟨y, hs (hc.mem_of_tendsto hy (Eventually.of_forall fun n ↦ (hu (t n)).2)),
      tendsto_nhds_unique ((hg.tendsto _).comp hy) ?_, u ∘ t, fun n ↦ (hu (t n)).1, hy⟩
    exact (ht.comp ht').congr fun n ↦ (he (t n)).symm
  obtain ⟨u, hu, ht⟩ := fiber hb (fun _ hy ↦ hy.1)
  choose a ha he using fun n ↦ (hu n).2
  let v (m : ℕ) := a m.unpair.1 m.unpair.2
  have hv : x ∈ closure (range v) := by
    refine isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)
    refine mem_closure_of_tendsto (he n) (Eventually.of_forall fun k ↦ ?_)
    exact ⟨Nat.pair n k, by simp [v]⟩
  obtain ⟨t, _, ht'⟩ := select_rows h x (fun i ↦ v i.2) (fun _ ↦ hv)
  exact ⟨_, fun n ↦ ha _ _, ht'⟩

private def graph (χ : Family) (a : K) : group χ :=
  ⟨(a, fun β ↦ χ β a), show {i | χ i a ≠ χ i a}.Countable by simp⟩

private theorem graph_rows (h : Rows χ) (r : ℕ) :
    Tendsto (fun k ↦ graph χ (unit r k)) atTop (𝓝 0) := by
  refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr ?_)
    (tendsto_pi_nhds.mpr ?_))
  · intro i
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i.2] with k hk
    change (0 : F) = unit r k i
    unfold unit
    rw [Pi.single_eq_of_ne (show i ≠ (r, k) from fun h ↦ hk.ne (congrArg Prod.snd h))]
  intro α
  exact tendsto_const_nhds.congr' ((h.zero α r).mono fun _ he ↦ he.symm)

private theorem not_first_countable (h : Rows χ) : ¬ FirstCountableTopology (group χ) := by
  intro hi
  obtain ⟨U, hu⟩ := (𝓝 (0 : group χ)).exists_antitone_basis
  choose f hf using fun r ↦ eventually_atTop.mp ((graph_rows h r).eventually (hu.mem r))
  obtain ⟨α, ha⟩ := h.large f
  choose k hk he using ha
  have ht : Tendsto (fun r ↦ graph χ (unit r (k r))) atTop (𝓝 0) :=
    hu.tendsto fun r ↦ hf r _ (hk r)
  have hz := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp ht).snd_nhds α
  obtain ⟨r, hr⟩ := (hz.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)).exists
  exact he r hr

private theorem not_alpha_one (h : Rows χ) : ¬ IsAlpha1Space (group χ) := by
  intro ha
  obtain ⟨t, ht, htail⟩ := ha 0 (fun r k ↦ graph χ (unit r k)) (graph_rows h)
  choose f hf using htail
  obtain ⟨α, hb⟩ := h.large f
  choose k hk he using hb
  choose n hn using fun r ↦ hf r (k r) (hk r)
  have hi : Function.Injective n := by
    intro r s h
    by_contra hne
    have hu := congrArg (fun x : group χ ↦ x.val.1 (r, k r))
      ((hn r).symm.trans ((congrArg t h).trans (hn s)))
    change unit r (k r) (r, k r) = unit s (k s) (r, k r) at hu
    simp [unit, hne] at hu
  have hz := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp ht).snd_nhds α
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hz.eventually
    ((isOpen_discrete ({0} : Set F)).mem_nhds rfl))
  obtain ⟨_, ⟨r, rfl⟩, hr⟩ :=
    ((infinite_range_of_injective hi).sdiff (finite_Iio m)).nonempty
  have hv : (t (n r)).val.2 α = 0 := hm _ (le_of_not_gt hr)
  rw [hn] at hv
  exact he r hv

private theorem finite_pattern (h : Rows χ) (x : K) (y : Y)
    (S : Finset (ℕ × ℕ)) (T : Finset OmegaOne) :
    ∃ a : K, {i | a i ≠ 0}.Finite ∧ (∀ i ∈ S, a i = x i) ∧ ∀ β ∈ T, χ β a = y β := by
  classical
  induction T using Finset.induction_on_max with
  | empty =>
    refine ⟨fun i ↦ if i ∈ S then x i else 0, S.finite_toSet.subset ?_,
      fun _ hi ↦ ite_eq_left hi, fun _ hi ↦ (Finset.notMem_empty _ hi).elim⟩
    exact fun i hi ↦ by_contra fun hn ↦ hi (ite_eq_right hn)
  | insert α T ht ih =>
    obtain ⟨a, hf, hx, hy⟩ := ih
    by_cases he : χ α a = y α
    · exact ⟨a, hf, hx, fun β hb ↦ (Finset.mem_insert.mp hb).elim
        (fun h ↦ h.symm ▸ he) (hy β)⟩
    obtain ⟨m, hm⟩ := (S.finite_toSet.image Prod.fst).bddAbove
    have he' := (eventually_all_finset T).mpr fun β hb ↦ h.disjoint (ht β hb)
    obtain ⟨r, hr, hdis⟩ := ((eventually_gt_atTop m).and he').exists
    obtain ⟨k, hk⟩ := h.active α r
    refine ⟨a + unit r k, (hf.insert (r, k)).subset ?_, fun i hi ↦ ?_, fun β hb ↦ ?_⟩
    · intro i hi
      refine or_iff_not_imp_left.mpr fun hne h0 ↦ hi ?_
      rw [Pi.add_apply, show a i = 0 from h0, zero_add]
      exact Pi.single_eq_of_ne hne _
    · have hne : i ≠ (r, k) := fun h ↦ hr.not_ge
        (hm (show r ∈ Prod.fst '' (S : Set (ℕ × ℕ)) from ⟨i, hi, congrArg Prod.fst h⟩))
      rw [Pi.add_apply, hx i hi, show unit r k i = 0 from Pi.single_eq_of_ne hne _, add_zero]
    · rw [map_add]
      rcases Finset.mem_insert.mp hb with rfl | hb
      · exact (show ∀ u v w : F, u ≠ v → w ≠ 0 → u + w = v by decide) _ _ _ he hk
      rw [hdis _ hb k hk, add_zero, hy β hb]

private theorem test {I : Type} {x : I → F} {U : Set (I → F)} (h : U ∈ 𝓝 x) :
    ∃ S : Finset I, ∀ a : I → F, (∀ i ∈ S, a i = x i) → a ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨S, _, hu, hs⟩ := isOpen_pi_iff.mp ho x hx
  exact ⟨S, fun a ha ↦ hv (hs fun i hi ↦ (ha i hi).symm ▸ (hu i hi).2)⟩

private theorem separable (h : Rows χ) : SeparableSpace (group χ) := by
  classical
  let D := {a : K | {i | a i ≠ 0}.Finite}
  have : Countable D := by
    refine Function.Injective.countable (f := fun a : D ↦ a.property.toFinset) ?_
    intro a b he
    refine Subtype.ext (funext fun i ↦ ?_)
    have hiff : a.val i ≠ 0 ↔ b.val i ≠ 0 := by simpa using Finset.ext_iff.mp he i
    exact (show ∀ x y : F, (x ≠ 0 ↔ y ≠ 0) → x = y by decide) _ _ hiff
  let f (a : D) := graph χ a.val
  refine ⟨range f, countable_range _, fun x ↦ mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨A, ha, B, hb, hv'⟩ := mem_nhds_prod_iff.mp hv
  obtain ⟨S, hS⟩ := test ha
  obtain ⟨T, hT⟩ := test hb
  obtain ⟨a, hf, hA, hB⟩ := finite_pattern h x.val.1 x.val.2 S T
  exact ⟨f ⟨a, hf⟩, hs (hv' ⟨hS _ hA, hT _ hB⟩), mem_range_self _⟩

open ArhangelskiiTkachenkoGroups2

/-- TBE-OP-0663. The group is separable, countably compact and Fréchet under CH,
but has no countable neighbourhood base at the identity. -/
public theorem frechet_not_metrizable (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SeparableCountablyCompactFrechetUrysohnGroupMetrizable := by
  obtain ⟨χ, hr, hc⟩ := exists_family hCH
  intro h
  have : MetrizableSpace (Multiplicative (group χ)) := h _
    inferInstance inferInstance (separable hr) (cc hc) (frechet hc)
  exact not_first_countable hr (inferInstanceAs
    (FirstCountableTopology (Multiplicative (group χ))))

/-- TBE-OP-0868. The same example works with sequentiality. -/
public theorem sequential_not_metrizable (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ SeparableCountablyCompactSequentialGroupMetrizable := by
  intro h
  apply frechet_not_metrizable hCH
  intro G _ _ hg h₂ hs hc hf
  exact h G hg h₂ hs hc inferInstance

/-- TBE-OP-1571. Countably compact Fréchet groups need not be α₁ under CH. -/
public theorem frechet_not_alpha (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ShakhmatovCountablyCompactFrechetGroupIsAlpha1 := by
  obtain ⟨χ, hr, hc⟩ := exists_family hCH
  exact fun h ↦ not_alpha_one hr (h (Multiplicative (group χ))
    inferInstance inferInstance (cc hc) (frechet hc))

/-- TBE-OP-3293. Under CH even a countably compact α₄ group can fail α₁. -/
public theorem alpha_four_not_alpha (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ShakhmatovPseudocompactAlpha4GroupIsAlpha1 := by
  obtain ⟨χ, hr, hc⟩ := exists_family hCH
  have : CountablyCompactSpace (Multiplicative (group χ)) := cc hc
  exact fun h ↦ not_alpha_one hr (h (Multiplicative (group χ))
    inferInstance inferInstance inferInstance (alpha_four hc))

end TopologyByExample.OpenProblems.Resolved.RowForms
