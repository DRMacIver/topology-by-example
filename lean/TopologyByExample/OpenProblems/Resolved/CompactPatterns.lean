/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import all TopologyByExample.OpenProblems.Resolved.CompactCpImages
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Cardinals.StandardQualitative

/-!
# Compact images of pointwise function spaces over countably tight compacta

A nonmetrizable compact image realizes an uncountable independent family of closed pairs.
Under CH we may take continuum many pairs. Each pair of sides is distinguished by a real
function, whose pullback depends on countably many coordinates. By countable tightness the
closure of all the coordinates used has weight at most continuum. Its continuous functions
are too few to realize all the binary patterns. The argument covers left-separated compacta
by a pressing-down argument ruling out free sequences of length ω₁.

The sublevel coding proof is adapted from Webster and Pavlov's `CompactCpImages`, which
also supplies the independent pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CompactCpImages

variable {K Y : Type} [TopologicalSpace K] [TopologicalSpace Y]

/-- Closures of countable subsets of `S` give a network for its closure. -/
private theorem weight_closure [CompactSpace K] [T2Space K] [CountablyTightSpace K]
    {S : Set K} (hs : #S ≤ 𝔠) : Cardinals.weight (closure S) ≤ 𝔠 := by
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  refine (Cardinals.Standard.weight_le_networkWeight_of_compact _).trans ?_
  let N (s : ℕ → S) := (Subtype.val : closure S → K) ⁻¹' closure (range (Subtype.val ∘ s))
  refine (Cardinals.networkWeight_le_iff aleph0_le_continuum).mpr ⟨range N, ?_,
    mk_range_le.trans ?_⟩
  · intro x U hu hx
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨F, hF, hc, hf⟩ := exists_mem_nhds_isClosed_subset
      (hv.mem_nhds (show x.val ∈ V from hx))
    have hcl := isOpen_interior.inter_closure
      (show x.val ∈ interior F ∩ closure S from ⟨mem_interior_iff_mem_nhds.mpr hF, x.property⟩)
    obtain ⟨A, ha, hA, hxa⟩ := CountablyTightSpace.out _ _ hcl
    obtain ⟨a, he⟩ := hA.exists_eq_range (closure_nonempty_iff.mp ⟨_, hxa⟩)
    let s (n : ℕ) : S := ⟨a n, (ha (he.symm.subset (mem_range_self n))).2⟩
    have hr : range (Subtype.val ∘ s) = A := he.symm
    refine ⟨N s, mem_range_self _, ?_, ?_⟩
    · exact show x.val ∈ closure (range (Subtype.val ∘ s)) by rwa [hr]
    · apply preimage_mono
      rw [hr]
      exact (closure_minimal (ha.trans (inter_subset_left.trans interior_subset)) hc).trans hf
  · rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hs).trans_eq continuum_power_aleph0

/-- The sublevel argument in `cp_card_le` uses only the bound on weight. -/
private theorem cp_card_of_weight [CompactSpace K] (hw : Cardinals.weight K ≤ 𝔠) :
    #(CpSpace K) ≤ 𝔠 := by
  obtain ⟨B, hb, hcard⟩ := (Cardinals.weight_le_iff aleph0_le_continuum).mp hw
  choose t ht using sublevel hb
  have hle (g h : CpSpace K) (he : t g = t h) (x : K) : g.val x ≤ h.val x := by
    by_contra! hx
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hx
    obtain ⟨s, hs, hs'⟩ := exists_rat_btwn hr'
    let p : {p : ℚ × ℚ // p.1 < p.2} := ⟨(r, s), Rat.cast_lt.mp hs⟩
    have hmem := (ht h p x).1 hr.le
    rw [← he] at hmem
    exact hs'.not_ge ((ht g p x).2 hmem).le
  have hi : Injective t := fun g h he ↦
    Subtype.ext (funext fun x ↦ le_antisymm (hle g h he x) (hle h g he.symm x))
  have hf : #(Finset B) ≤ 𝔠 := by
    rcases finite_or_infinite B with h | h
    · exact mk_le_aleph0.trans aleph0_le_continuum
    · exact (mk_finset_of_infinite B).trans_le hcard
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hf).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0)

private theorem support [T35Space K] (u : CpSpace K → ℝ) (hu : Continuous u) :
    ∃ A : Set K, A.Countable ∧ ∀ g h : CpSpace K, EqOn g.val h.val A → u g = u h := by
  have hd : DenseRange (Subtype.val : CpSpace K → K → ℝ) := by
    refine (PointwiseFunctionSpace.denseRange_toFun (X := K) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  obtain ⟨A, ha, hA⟩ := Solutions.TbeOp0838.exists_controls ⟨rfl⟩ hd hu
  exact ⟨A, ha, fun _ _ he ↦ hA.eq he⟩

/-- A nonmetrizable compact image would require more than continuum many continuous
functions on the closure of a set of size at most continuum. -/
private theorem obstruction [T35Space K] [CompactSpace Y] [T2Space Y] {f : CpSpace K → Y}
    (ch : (𝔠 : Cardinal.{0}) = ℵ₁) (hf : Continuous f) (hs : Surjective f)
    (hm : ¬ MetrizableSpace Y) :
    ∃ S : Set K, #S ≤ 𝔠 ∧ 𝔠 < #(CpSpace (closure S)) := by
  have hn : ¬ CountableNetwork (range f) := by
    intro h
    rw [hs.range_eq] at h
    have : CompactSpace (univ : Set Y) := isCompact_iff_compactSpace.mp isCompact_univ
    have : SecondCountableTopology (univ : Set Y) := Cardinals.Standard.secondCountable_of_compact
    exact hm (Homeomorph.Set.univ Y).symm.isEmbedding.metrizableSpace
  obtain ⟨I, D, hi, hc, hd, hr⟩ := patterns hf hn
  obtain ⟨e⟩ := (Cardinal.le_def ℝ I).mp (mk_real.trans_le (ch.trans_le hi))
  choose u h0 h1 _ using fun r : ℝ ↦
    exists_continuous_zero_one_of_isClosed (hc (e r) false) (hc (e r) true) (hd _)
  choose A ha hu using fun r ↦ support (u r ∘ f) ((u r).continuous.comp hf)
  let S := ⋃ r, A r
  have hcard : #S ≤ 𝔠 := (mk_iUnion_le A).trans
    (mul_le_of_le aleph0_le_continuum mk_real.le
      (ciSup_le' fun r ↦ (ha r).le_aleph0.trans aleph0_le_continuum))
  have all (b : ℝ → Bool) : ∃ g : CpSpace K, ∀ r, f g ∈ D (e r) (b r) := by
    obtain ⟨y, hy⟩ := hr (extend e b (fun _ ↦ false))
    obtain ⟨g, rfl⟩ := hs y
    exact ⟨g, fun r ↦ by simpa only [e.injective.extend_apply] using hy (e r)⟩
  choose g hg using all
  let v (b : ℝ → Bool) : CpSpace (closure S) :=
    ⟨(g b).val ∘ Subtype.val, (g b).property.comp continuous_subtypeVal⟩
  have hv : Injective v := by
    intro b c he
    funext r
    have eq := hu r (g b) (g c) fun x hx ↦
      congrArg (fun z : CpSpace (closure S) ↦ z.val ⟨x, subset_closure
        (mem_iUnion.mpr ⟨r, hx⟩)⟩) he
    have hb := hg b r
    have hc := hg c r
    change u r (f (g b)) = u r (f (g c)) at eq
    cases eb : b r <;> cases ec : c r <;> try rfl
    · rw [eb] at hb
      rw [ec] at hc
      exact (zero_ne_one ((h0 r hb).symm.trans (eq.trans (h1 r hc)))).elim
    · rw [eb] at hb
      rw [ec] at hc
      exact (zero_ne_one ((h0 r hc).symm.trans (eq.symm.trans (h1 r hb)))).elim
  have hl := mk_le_of_injective hv
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_real] at hl
  exact ⟨S, hcard, (Cardinal.cantor _).trans_le hl⟩

/-- TBE-OP-0847 holds under the continuum hypothesis. -/
public theorem op0847 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpVol4.CountablyTightCompactCpCompactImageMetrizable := by
  rintro K Y _ _ _ _ _ _ _ _ ⟨f, hf, hs⟩
  by_contra hm
  obtain ⟨S, hs, ht⟩ := obstruction ch hf hs hm
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  exact ht.not_ge (cp_card_of_weight (weight_closure hs))

/-- TBE-OP-1112 holds under the continuum hypothesis. -/
public theorem op1112 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpVol4.FrechetCompactCpCompactImageMetrizable := by
  intro K Y _ _ ht hc hh _
  exact op0847 ch K Y ht hc hh CompactHausdorff.sequential_countablyTight

open TopologyByExample.CompactHausdorff TopologyByExample.OrdinalCombinatorics
open Order

local notation "J" => OrdinalCombinatorics.OmegaOne
private noncomputable local instance : OrderBot J := WellFoundedLT.toOrderBot J
private noncomputable local instance : SuccOrder J := SuccOrder.ofLinearWellFoundedLT J

/-- In a compact left-separated space a free sequence of length ω₁ would give another
such sequence bounded strictly below one of its terms in the left-separating order. -/
private theorem descend [CompactSpace K] [LinearOrder K] (hcl : ∀ p : K, IsClosed (Iio p))
    (x : J → K) (hx : IsFreeSeq x) :
    ∃ d : J, ∃ z : J → K, IsFreeSeq z ∧ ∀ b, z b < x d := by
  classical
  have pick (a : J) : ∃ (y : K) (d : J), ⊥ < a →
      d < a ∧ y ≤ x d ∧ ∀ b < a, y ∈ closure (x '' Ico b a) := by
    by_cases ha : ⊥ < a
    · let B (i : Iio a) := closure (x '' Ico i.val a)
      have : Nonempty (Iio a) := ⟨⟨⊥, ha⟩⟩
      have ne : (⋂ i, B i).Nonempty := by
        apply IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        · intro i j
          exact ⟨max i j, closure_mono (image_mono (Ico_subset_Ico_left (le_max_left _ _))),
            closure_mono (image_mono (Ico_subset_Ico_left (le_max_right _ _)))⟩
        · exact fun i ↦ ⟨_, subset_closure (mem_image_of_mem x ⟨le_rfl, i.property⟩)⟩
        · exact fun _ ↦ isClosed_closure.isCompact
        · exact fun _ ↦ isClosed_closure
      obtain ⟨y, hy⟩ := ne
      have hm (b : J) (hb : b < a) : y ∈ closure (x '' Ico b a) :=
        mem_iInter.mp hy ⟨b, hb⟩
      have : ∃ d < a, y ≤ x d := by
        by_contra! h
        have hlt : x '' Ico ⊥ a ⊆ Iio y := image_subset_iff.mpr fun b hb ↦ h b hb.2
        exact (lt_irrefl y) (closure_minimal hlt (hcl y) (hm ⊥ ha))
      obtain ⟨d, hd, he⟩ := this
      exact ⟨y, d, fun _ ↦ ⟨hd, he, hm⟩⟩
    exact ⟨x ⊥, ⊥, fun h ↦ (ha h).elim⟩
  choose y g hg using pick
  have hs : IsStationary (Ioi (⊥ : J)) := fun C hC ↦
    let ⟨a, ha, _⟩ := (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi ⊥)).isCofinal ⊥
    ⟨a, ha.2, ha.1⟩
  obtain ⟨d, hd⟩ := fodor_omegaOne hs (g := g) fun a ha ↦ (hg a ha).1
  obtain ⟨e, he, hmem⟩ := exists_strictMono_of_uncountable_omegaOne
    (uncountable_of_isStationary hd)
  let z (a : J) := y (e (succ a))
  have tail (a b : J) (hab : a ≤ b) : z b ∈ closure (x '' Ici (e a)) :=
    closure_mono (image_mono Ico_subset_Ici_self)
      ((hg _ (hmem (succ b)).1).2.2 _ (he (hab.trans_lt (lt_succ b))))
  refine ⟨d, z, fun a ↦ (hx (e a)).mono ?_ ?_, fun b ↦ ?_⟩
  · refine closure_minimal ?_ isClosed_closure
    rintro _ ⟨b, hb, rfl⟩
    exact closure_mono (image_mono fun i (hi : i ∈ Ico ⊥ (e (succ b))) ↦
      hi.2.trans_le (he.monotone (succ_le_of_lt hb)))
      ((hg _ (hmem (succ b)).1).2.2 ⊥ (hmem (succ b)).1)
  · exact closure_minimal (image_subset_iff.mpr (tail a)) isClosed_closure
  have hle : z b ≤ x d := (hmem (succ b)).2 ▸ (hg _ (hmem (succ b)).1).2.1
  refine hle.lt_of_ne fun h ↦ disjoint_left.mp (hx (e ⊥)) ?_ (tail ⊥ b bot_le)
  have hlt : d < e ⊥ := (hmem ⊥).2 ▸ (hg _ (hmem ⊥).1).1
  exact subset_closure ⟨d, hlt, h.symm⟩

/-- Compact Hausdorff left-separated spaces have countable tightness. -/
private theorem tight_of_left [CompactSpace K] [T2Space K]
    (h : TkachukCpVol4.IsLeftSeparated K) : CountablyTightSpace K := by
  by_contra hn
  obtain ⟨ord, wf, hcl⟩ := h
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hn
  let A := {p : K | ∃ z : J → K, IsFreeSeq z ∧ ∀ b, z b < p}
  let u : J ≃o TopologyByExample.OmegaOne := by
    unfold OrdinalCombinatorics.OmegaOne RudinDowker.Index
    rw [Nat.cast_zero, zero_add]
    exact OrderIso.refl _
  have hu : IsFreeSeq (x ∘ u) := by
    intro a
    refine (hx (u a)).mono (closure_mono ?_) (closure_mono ?_)
    · rintro _ ⟨b, hb, rfl⟩
      exact mem_image_of_mem x (u.strictMono hb)
    · rintro _ ⟨b, hb, rfl⟩
      exact mem_image_of_mem x (u.monotone hb)
  obtain ⟨d, hd⟩ := descend hcl _ hu
  obtain ⟨p, ⟨z, hz, hp⟩, hmin⟩ := wellFounded_lt.has_min A ⟨x (u d), hd⟩
  obtain ⟨b, hb⟩ := descend hcl z hz
  exact hmin (z b) hb (hp b)

/-- TBE-OP-3915 holds under the continuum hypothesis. -/
public theorem op3915 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpVol4.LeftSeparatedCompactCpCompactImageMetrizable := by
  intro K Y _ _ ht hc hh hl
  exact op0847 ch K Y ht hc hh (tight_of_left hl)

end TopologyByExample.OpenProblems.Resolved.CompactCpImages
