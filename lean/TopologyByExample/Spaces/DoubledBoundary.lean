/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilterBoundary
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.SizeTwoGapResolutions
import Mathlib.Topology.Sequences

/-!
# A compactly generated space with a boundary of doubled limits

Under CH we attach the free ultrafilters on the natural numbers to a power
of the sequence with two limits. Each infinite subset of the natural numbers
forces a full copy of this sequence into any compact set containing it.
Thus compact Hausdorff subspaces do not detect closedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace Cardinal
open scoped OnePoint

namespace TopologyByExample.DoubledBoundary

private abbrev V := TwoLimitSequence
private abbrev K := Bool × OnePoint ℕ

/-- The boundary, with one doubled limit sequence in each coordinate. -/
abbrev Y := OmegaOne → TwoLimitSequence

private def q (x : K) : V :=
  x.2.elim (TwoLimitSequence.lim x.1) TwoLimitSequence.nat

private theorem quotient : IsOpenQuotientMap q := by
  constructor
  · rintro (n | i)
    · exact ⟨(false, n), rfl⟩
    · exact ⟨(i, ∞), rfl⟩
  · exact continuous_prod_of_discrete_left.mpr fun i ↦
      (OnePoint.continuous_iff_from_nat _).mpr (TwoLimitSequence.tendsto_nat i)
  intro U hU
  apply TwoLimitSequence.isOpen_iff.mpr
  rintro i ⟨⟨j, t⟩, ht, he⟩
  have hi : (i, ∞) ∈ U := by
    cases t with
    | infty => exact TwoLimitSequence.lim.inj he ▸ ht
    | coe => cases he
  have h : Tendsto (fun n : ℕ ↦ (i, (n : OnePoint ℕ))) atTop (𝓝 (i, ∞)) :=
    tendsto_const_nhds.prodMk_nhds ((OnePoint.continuous_iff_from_nat id).mp continuous_id)
  exact (h.eventually (hU.eventually_mem hi)).mono fun n hn ↦ ⟨(i,n), hn, rfl⟩

private theorem two_boundary : CompactlyGeneratedSpace Y := by
  have hs := IsOpenQuotientMap.piMap (f := fun _ : OmegaOne ↦ q) (fun _ ↦ quotient)
  apply compactlyGeneratedSpace_of_isOpen
  intro U ht
  exact hs.isQuotientMap.isCoinducing.isOpen_preimage.mp (ht _ _ hs.continuous)

private theorem first : FirstCountableTopology (OnePoint ℕ) := by
  constructor
  intro x
  cases x with
  | infty =>
    rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite,
      Nat.cofinite_eq_atTop]
    infer_instance
  | coe =>
    rw [OnePoint.nhds_coe_eq]
    infer_instance

private theorem extend_limit {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    {g : ℕ → Z} {t : ℕ → ℕ} {u : Z} (ht : Tendsto (g ∘ t) atTop (𝓝 u))
    {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite) (hr : range t ∈ p) :
    Ultrafilter.extend g p = u := by
  apply ultrafilter_extend_eq_iff.mpr
  change Tendsto g p.toFilter (𝓝 u)
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually (eventually_mem_set.mpr hU))
  have he : (t '' Iio N)ᶜ ∈ p.toFilter := hp ((finite_Iio N).image _).compl_mem_cofinite
  apply mem_of_superset (inter_mem hr he)
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact hN n (le_of_not_gt fun h ↦ hn ⟨n, h, rfl⟩)

private structure Row where
  h : ℕ → K
  p : V → Ultrafilter ℕ
  free : ∀ v, (p v).toFilter ≤ cofinite

private def Flat (h : ℕ → K) (p : Ultrafilter ℕ) (v : V) : Prop :=
  ∃ C ∈ p, ∀ r : Ultrafilter ℕ, r.toFilter ≤ cofinite → C ∈ r →
    q (Ultrafilter.extend h r) = v

private theorem flat_of_constant {h : ℕ → K} {p : Ultrafilter ℕ} {u : K}
    {C : Set ℕ} (hc : C ∈ p) (hu : ∀ n ∈ C, h n = u) : Flat h p (q u) := by
  refine ⟨C, hc, fun r _ hr ↦ congrArg q (ultrafilter_extend_eq_iff.mpr ?_)⟩
  change Tendsto h r.toFilter (𝓝 u)
  exact tendsto_const_nhds.congr' (Eventually.mono hr fun n hn ↦ (hu n hn).symm)

private theorem thin {ι : Type} [Countable ι] (A : Set ℕ) (hA : A.Infinite) (D : ι → Row) :
    ∃ t : ℕ → ℕ, Injective t ∧ range t ⊆ A ∧
      (∀ i, ∃ x, Tendsto ((D i).h ∘ t) atTop (𝓝 x)) ∧
      ∀ i v, range t ∉ (D i).p v := by
  let e : ℕ → ℕ := Subtype.val ∘ hA.natEmbedding
  have he : Injective e := Subtype.val_injective.comp hA.natEmbedding.injective
  obtain ⟨s, hs⟩ := exists_dense_seq (ℕ → Bool)
  let g (k : ℕ) := s (Nat.unpair (invFun e k)).1
  let r := fun a : ι × V ↦ Ultrafilter.extend g ((D a.1).p a.2)
  have : Uncountable (ℕ → Bool) := by
    rw [← aleph0_lt_mk_iff, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
    exact aleph0_lt_continuum
  obtain ⟨z, hz⟩ : ∃ z, z ∉ range r := by
    by_contra! h
    exact not_countable_univ ((countable_range r).mono (fun x _ ↦ h x))
  obtain ⟨w, hw, hwz⟩ := mem_closure_iff_seq_limit.mp (hs z)
  choose m hm using hw
  let u (n : ℕ) := e (Nat.pair (m n) n)
  have hu : Injective u := fun _ _ h ↦ (Nat.pair_eq_pair.mp (he h)).2
  have hg : g ∘ u = w := by
    funext n
    simp [g, u, leftInverse_invFun he _, hm]
  let H (n : ℕ) (i : ι) := (D i).h (u n)
  have := first
  obtain ⟨y, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq H
  refine ⟨u ∘ φ, hu.comp hφ.injective, ?_, fun i ↦ ⟨y i, tendsto_pi_nhds.mp hlim i⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (Set.Infinite.natEmbedding A hA (Nat.pair (m (φ n)) (φ n))).property
  intro i v h
  apply hz
  refine ⟨(i, v), extend_limit (g := g) (t := u ∘ φ) ?_ ((D i).free v) h⟩
  rw [← comp_assoc, hg]
  exact hwz.comp hφ.tendsto_atTop

private def Good {ι : Type} (A : Set ℕ) (D : ι → Row) (d : Row) : Prop :=
  (∀ v, A ∈ d.p v ∧ Flat d.h (d.p v) v) ∧
  (∀ i, ∃ u, ∀ v, Flat (D i).h (d.p v) u) ∧
  (∀ i v, Flat d.h ((D i).p v) (q (false, ∞)))

private theorem exists_good {ι : Type} [Countable ι]
    (A : Set ℕ) (hA : A.Infinite) (D : ι → Row) : ∃ d, Good A D d := by
  classical
  obtain ⟨t, ht, hA', hc, hav⟩ := thin A hA D
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  obtain ⟨w, hw⟩ := exists_surjective_nat K
  choose j hj using quotient.surjective.comp hw
  let h (n : ℕ) := if n ∈ range t then w (Nat.unpair (invFun t n)).1 else (false, ∞)
  let b (v : V) (n : ℕ) := t (Nat.pair (j v) n)
  let p (v : V) := (hyperfilter ℕ).map (b v)
  have hb (v) : Injective (b v) := fun _ _ he ↦ (Nat.pair_eq_pair.mp (ht he)).2
  have hp (v) : (p v).toFilter ≤ cofinite :=
    (hb v).tendsto_cofinite.mono_left hyperfilter_le_cofinite
  have hm (v) : range (b v) ∈ p v := by
    change b v ⁻¹' range (b v) ∈ hyperfilter ℕ
    simp only [preimage_range]
    exact univ_mem
  have hmt (v) : range t ∈ p v := mem_of_superset (hm v) (by
    rintro _ ⟨n, rfl⟩
    exact ⟨Nat.pair (j v) n, rfl⟩)
  refine ⟨⟨h, p, hp⟩, fun v ↦ ⟨mem_of_superset (hmt v) hA', ?_⟩, ?_, ?_⟩
  · change Flat h (p v) v
    have he : q (w (j v)) = v := hj v
    apply he ▸ flat_of_constant (hm v) (u := w (j v))
    rintro _ ⟨n, rfl⟩
    simp [h, b, leftInverse_invFun ht _]
  · intro i
    obtain ⟨x, hx⟩ := hc i
    exact ⟨q x, fun v ↦ ⟨range t, hmt v, fun r hr hu ↦ congrArg q (extend_limit hx hr hu)⟩⟩
  · intro i v
    apply flat_of_constant (Ultrafilter.compl_mem_iff_notMem.mpr (hav i v))
    exact fun _ hn ↦ ite_eq_right hn

private theorem build (hCH : continuum.{0} = aleph 1) :
    ∃ R : OmegaOne → Row, ∀ A : Set ℕ, A.Infinite →
      ∃ a, (∀ v, A ∈ (R a).p v ∧ Flat (R a).h ((R a).p v) v) ∧
        ∀ b, b ≠ a → ∃ u, ∀ v, Flat (R b).h ((R a).p v) u := by
  classical
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ Set ℕ) :=
    Cardinal.eq.mp (OrdinalCardinalities.omegaOne.trans (mk_set_nat.trans hCH).symm)
  let E (a : OmegaOne) := if (e a).Infinite then e a else univ
  have hE (a) : (E a).Infinite := by
    unfold E
    split
    · assumption
    · exact infinite_univ
  have (a : OmegaOne) : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let step (a : OmegaOne) (D : ∀ b, b < a → Row) :=
    (exists_good (E a) (hE a) (fun b : Iio a ↦ D b b.property)).choose
  let R : OmegaOne → Row := wellFounded_lt.fix step
  have hR (a) : Good (E a) (fun b : Iio a ↦ R b) (R a) := by
    have he : R a = step a (fun b _ ↦ R b) := wellFounded_lt.fix_eq _ _
    rw [he]
    exact Classical.choose_spec _
  refine ⟨R, ?_⟩
  intro A hA
  obtain ⟨a, rfl⟩ := e.surjective A
  have he : E a = e a := ite_eq_left hA
  refine ⟨a, he ▸ (hR a).1, fun b h ↦ ?_⟩
  rcases lt_or_gt_of_ne h with hb | hb
  · exact (hR a).2.1 ⟨b, hb⟩
  · exact ⟨_, (hR b).2.2 ⟨a, hb⟩⟩

/-- An attaching map such that every infinite trace forces a non-Hausdorff subset. -/
theorem exists_map (hCH : continuum.{0} = aleph 1) :
    ∃ f : Ultrafilter ℕ → Y, Continuous f ∧
      ∀ A : Set ℕ, A.Infinite → ¬T2Space {x | FilterBoundary.Forced f A x} := by
  classical
  obtain ⟨R, hR⟩ := build hCH
  let f (p : Ultrafilter ℕ) (a : OmegaOne) := q (Ultrafilter.extend (R a).h p)
  refine ⟨f, continuous_pi fun _ ↦ quotient.continuous.comp (continuous_ultrafilter_extend _), ?_⟩
  intro A hA ht
  obtain ⟨a, ha, hrest⟩ := hR A hA
  have : Nonempty V := ⟨.nat 0⟩
  choose! x hx using hrest
  let B (v : V) (b : OmegaOne) := if b = a then v else x b
  have hB : Injective B := by
    intro u v h
    simpa [B] using congrFun h a
  have hc : Continuous B := by
    apply continuous_pi
    intro b
    by_cases h : b = a
    · simp only [B, ite_eq_left h]
      exact continuous_id
    · simp only [B, ite_eq_right h]
      exact continuous_const
  have hf (v : V) (b : OmegaOne) : Flat (R b).h ((R a).p v) (B v b) := by
    by_cases h : b = a
    · subst b
      simpa [B] using (ha v).2
    · simp only [B, ite_eq_right h]
      exact hx b h v
  have forced (v : V) : FilterBoundary.Forced f A (B v) := by
    refine ⟨(R a).p v, (R a).free v, (ha v).1, ?_⟩
    intro y hy
    obtain ⟨b, hb⟩ := Function.ne_iff.mp hy
    obtain ⟨C, hm, hl⟩ := hf v b
    exact ⟨(fun z : Y ↦ z b) ⁻¹' {B v b}ᶜ,
      isClosed_singleton.isOpen_compl.preimage (continuous_apply b), hb,
      C, hm, fun r hr h hr' ↦ hr' (hl r hr h)⟩
  exact TwoLimitSequence.not_t2Space (T2Space.of_injective_continuous
    (fun _ _ h ↦ hB (congrArg Subtype.val h)) (hc.subtype_mk forced))

/-- Natural numbers attached by the doubled sequence construction under CH. -/
abbrev Space (hCH : continuum.{0} = aleph 1) :=
  FilterBoundary.Space (exists_map hCH).choose

variable (hCH : continuum.{0} = aleph 1)

/-- Singletons are closed. -/
theorem t1 : T1Space (Space hCH) := FilterBoundary.t1 _

/-- Sobriety follows from total disconnectedness of the boundary. -/
theorem sober : SoberSpace (Space hCH) := by
  have : SoberSpace Y := SizeTwoGapResolutions.soberSpace_of_totallyDisconnected
  exact FilterBoundary.sober _

/-- Maps from compact Hausdorff spaces detect openness. -/
theorem two : CompactlyGeneratedSpace (Space hCH) := by
  have := two_boundary
  exact FilterBoundary.two _ (exists_map hCH).choose_spec.1

/-- The boundary and the image of the ultrafilters together give compactness. -/
theorem compact : CompactSpace (Space hCH) :=
  FilterBoundary.compact _ (exists_map hCH).choose_spec.1

/-- Compact Hausdorff subspaces fail to detect closedness. -/
theorem not_three : ¬CompactTests.KThree (Space hCH) :=
  FilterBoundary.not_three _ (exists_map hCH).choose_spec.2

end TopologyByExample.DoubledBoundary
