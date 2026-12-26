/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Topology.UrysohnsLemma

/-!
# Tightness from an embedding into a pointwise function space

Each point of the source compactum gives a finite test for the
inverse embedding at zero. A free sequence of length ω₁ gives
uncountably many tests of the same size and precision. The proof
compares a cluster point of the test tuples with the separation
of initial and final segments of the free sequence.

For compact spaces, O. Okunev, *Tightness of compact spaces is preserved by the
t-equivalence relation*, Comment. Math. Univ. Carolin. 43 (2002), 335–342,
proves by a different argument that tightness does not increase under
such embeddings.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CpFreeSequence

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem samples {U : Set (CpSpace X)} {f : CpSpace X} (hu : U ∈ 𝓝 f) :
    ∃ l : ℕ × ℕ, ∃ y : Fin l.1 → X, ∀ g : CpSpace X,
      (∀ i, dist (g.val (y i)) (f.val (y i)) < 1 / ((l.2 : ℝ) + 1)) → g ∈ U := by
  rw [show 𝓝 f = comap (fun g : CpSpace X ↦ g.val) (𝓝 f.val) from nhds_induced _ _,
    mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  rw [nhds_pi] at hv
  obtain ⟨F, t, ht, hsub⟩ := mem_pi'.mp hv
  have h0 : ∀ᶠ r : ℝ in 𝓝 0, ∀ x ∈ (↑F : Set X), r + f.val x ∈ t x := by
    refine (eventually_all_finite F.finite_toSet).mpr fun x _ ↦ ?_
    exact (continuous_id.add continuous_const).continuousAt.eventually
      (show ∀ᶠ z in 𝓝 (id (0 : ℝ) + f.val x), z ∈ t x by simpa using ht x)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp h0
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  refine ⟨(F.card, k), fun i ↦ (F.equivFin.symm i).val, fun g hg ↦
    hs (hsub fun x hx ↦ ?_)⟩
  have hd : dist (g.val x) (f.val x) < ε := by
    have := hg (F.equivFin ⟨x, hx⟩)
    exact lt_trans (by simpa only [Equiv.symm_apply_apply] using this) hk
  have hb : g.val x - f.val x ∈ Metric.ball (0 : ℝ) ε := by
    simpa only [Metric.mem_ball, Real.dist_eq, sub_zero] using
      (show |g.val x - f.val x| < ε by rwa [Real.dist_eq] at hd)
  simpa only [sub_add_cancel] using hball hb x hx

private theorem unbounded_fiber (u : OmegaOne → ℕ × ℕ) :
    ∃ l, ¬ BddAbove {a | u a = l} := by
  by_contra! h
  have hc (l) : {a | u a = l}.Countable := by
    obtain ⟨b, hb⟩ := h l
    exact (OmegaOne.countable_Iic b).mono fun _ ha ↦ hb ha
  exact not_countable_univ ((countable_iUnion hc).mono
    fun a _ ↦ mem_iUnion.mpr ⟨u a, rfl⟩)

private theorem tails {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [CountablyTightSpace Z] (y : OmegaOne → Z) :
    ∃ p : Z, ∀ b : OmegaOne, ∃ A : Set OmegaOne,
      A.Countable ∧ A ⊆ Ici b ∧ p ∈ closure (y '' A) := by
  let C (b : OmegaOne) := closure (y '' Ici b)
  have hfin (F : Finset OmegaOne) : (univ ∩ ⋂ b ∈ F, C b).Nonempty := by
    obtain ⟨c, hc⟩ := F.finite_toSet.bddAbove
    exact ⟨y c, mem_univ _, mem_iInter₂.mpr fun b hb ↦
      subset_closure (mem_image_of_mem y (hc hb))⟩
  obtain ⟨p, -, hp⟩ := isCompact_univ.inter_iInter_nonempty C (fun _ ↦ isClosed_closure) hfin
  refine ⟨p, fun b ↦ ?_⟩
  obtain ⟨B, hs, hc, hb⟩ := CountablyTightSpace.out _ p (mem_iInter.mp hp b :
    p ∈ closure (y '' Ici b))
  have hB (z : B) : ∃ a ∈ Ici b, y a = z.val := hs z.property
  choose a ha he using hB
  have : Countable B := hc.to_subtype
  refine ⟨range a, countable_range _, range_subset_iff.mpr ha, closure_mono ?_ hb⟩
  intro z hz
  exact ⟨a ⟨z, hz⟩, mem_range_self _, he ⟨z, hz⟩⟩

private theorem avoid {x : OmegaOne → X}
    (h : ∀ a, Disjoint (closure (x '' Iio a)) (closure (x '' Ici a)))
    (F : Set X) (hf : F.Finite) :
    ∃ b, ∀ A : Set OmegaOne, A.Countable → A ⊆ Ici b → Disjoint F (closure (x '' A)) := by
  classical
  let B := {z ∈ F | ∃ a, z ∈ closure (x '' Iio a)}
  have he (z : B) := z.property.2
  choose d hd using he
  have : Finite B := (hf.subset (fun _ h ↦ h.1) : B.Finite).to_subtype
  obtain ⟨b, hb⟩ := (finite_range d).bddAbove
  refine ⟨b, fun A hc hs ↦ disjoint_left.mpr fun z hz hza ↦ ?_⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
  obtain ⟨a', ha'⟩ := exists_gt a
  have hm : z ∈ B :=
    ⟨hz, a', closure_mono (image_mono fun _ h ↦ lt_of_le_of_lt (ha h) ha') hza⟩
  let w : B := ⟨z, hm⟩
  exact disjoint_left.mp (h (d w)) (hd w)
    (closure_mono (image_mono (hs.trans (Ici_subset_Ici.mpr (hb (mem_range_self w))))) hza)

private theorem bounded_test {e : CpSpace X → CpSpace Y} (he : IsEmbedding e)
    (o : CpSpace X) (ho : ∀ x, o.val x = 0) (x : X) :
    ∃ l : ℕ × ℕ, ∃ y : Fin l.1 → Y, ∀ f : CpSpace X,
      (∀ i, dist ((e f).val (y i)) ((e o).val (y i)) < 1 / ((l.2 : ℝ) + 1)) →
        f.val x < 1 := by
  have hc : Continuous (fun f : CpSpace X ↦ f.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  have hu : {f : CpSpace X | f.val x < 1} ∈ 𝓝 o :=
    (isOpen_lt hc continuous_const).mem_nhds (by change o.val x < 1; rw [ho]; norm_num)
  rw [he.isInducing.nhds_eq_comap, mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  obtain ⟨l, y, hy⟩ := samples hv
  exact ⟨l, y, fun f hf ↦ hs (hy (e f) hf)⟩

/-- An embedding of pointwise function spaces reflects countable tightness
of compacta whenever the finite powers of the target compactum are countably tight. -/
public theorem transfer [CompactSpace X] [T2Space X] [CompactSpace Y]
    (ht : ∀ n : ℕ, CountablyTightSpace (Fin n → Y))
    {e : CpSpace X → CpSpace Y} (he : IsEmbedding e) : CountablyTightSpace X := by
  classical
  by_contra h
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence h
  let o : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  choose u s hs using fun a ↦ bounded_test he o (fun _ ↦ rfl) (x a)
  obtain ⟨l, hl⟩ := unbounded_fiber u
  have htest (a : OmegaOne) : ∃ b ≥ a, ∃ y : Fin l.1 → Y, ∀ f : CpSpace X,
      (∀ i, dist ((e f).val (y i)) ((e o).val (y i)) < 1 / ((l.2 : ℝ) + 1)) →
        f.val (x b) < 1 := by
    obtain ⟨b, hb, hab⟩ := not_bddAbove_iff.mp hl a
    rw [← (show u b = l from hb)]
    exact ⟨b, hab.le, s b, hs b⟩
  choose b hb y hy using htest
  have := ht l.1
  obtain ⟨p, hp⟩ := tails y
  let r := 1 / ((l.2 : ℝ) + 1)
  have hr : 0 < r := by unfold r; positivity
  have h0 : ∀ᶠ f in 𝓝 o, ∀ i, dist ((e f).val (p i)) ((e o).val (p i)) < r := by
    refine eventually_all.mpr fun i ↦ ?_
    have hc : Continuous (fun f ↦ (e f).val (p i)) :=
      (continuous_apply (p i)).comp (continuous_subtypeVal.comp he.continuous)
    exact hc.continuousAt.eventually (Metric.ball_mem_nhds _ hr)
  obtain ⟨k, z, hz⟩ := samples h0
  obtain ⟨a, ha⟩ := avoid hx _ (finite_range z)
  obtain ⟨A, hA, htail, hcl⟩ := hp a
  have hd := ha (b '' A) (hA.image _) (by
    rintro _ ⟨i, hi, rfl⟩
    exact (htail hi : a ≤ i).trans (hb i))
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed
    (finite_range z).isClosed isClosed_closure hd
  let f : CpSpace X := ⟨g, g.continuous⟩
  have hsmall : ∀ i, dist ((e f).val (p i)) ((e o).val (p i)) < r := by
    apply hz f
    intro i
    change dist (g (z i)) 0 < 1 / ((k.2 : ℝ) + 1)
    rw [show g (z i) = 0 from hg (mem_range_self i), dist_self]
    positivity
  let V := {t : Fin l.1 → Y | ∀ i, dist ((e f).val (t i)) ((e o).val (t i)) < r}
  have hv : IsOpen V := by
    unfold V
    rw [ofPred_forall]
    exact isOpen_iInter_of_finite fun i ↦ isOpen_lt
      (((e f).property.comp (continuous_apply i)).dist
        ((e o).property.comp (continuous_apply i))) continuous_const
  obtain ⟨_, hmem, i, hi, rfl⟩ := mem_closure_iff.mp hcl V hv hsmall
  have hone : f.val (x (b i)) = 1 :=
    hg' (subset_closure (mem_image_of_mem x (mem_image_of_mem b hi)))
  exact (hy i f hmem).ne hone

private theorem power [CorsonCompactSpace Y] (n : ℕ) : CorsonCompactSpace (Fin n → Y) := by
  obtain ⟨hc, hh, Γ, j, hj, hs⟩ := CorsonCompactSpace.out (X := Y)
  let k (f : Fin n → Y) (u : Fin n × Γ) := j (f u.1) u.2
  have hk : Continuous k := continuous_pi fun u ↦
    (continuous_apply u.2).comp (hj.continuous.comp (continuous_apply u.1))
  have hi : Function.Injective k := by
    intro f g h
    exact funext fun i ↦ hj.injective (funext fun a ↦ congrFun h (i, a))
  refine ⟨inferInstance, inferInstance, Fin n × Γ, k,
    (hk.isClosedEmbedding hi).isEmbedding, fun f ↦ ?_⟩
  let B (i : Fin n) := Prod.mk i '' {a : Γ | j (f i) a ≠ 0}
  have hB : (⋃ i, B i).Countable := countable_iUnion fun i ↦ (hs (f i)).image _
  apply hB.mono
  intro z hz
  apply mem_iUnion.mpr
  exact ⟨z.1, z.2, hz, rfl⟩

/-- TBE-OP-1481. A dyadic compactum whose pointwise function space embeds
in that of an Eberlein compactum is metrizable. -/
public theorem op1481 : TkachukCpVol4.DyadicCpEmbedsInEberleinCpMetrizable := by
  rintro X Y _ _ _ _ _ _ _ hY ⟨e, he⟩
  have := hY.out.1
  have : CorsonCompactSpace Y := CompactHausdorff.eberleinCompact_corsonCompact
  have hpow (n : ℕ) : CountablyTightSpace (Fin n → Y) := by
    have := power (Y := Y) n
    have : FrechetUrysohnSpace (Fin n → Y) := CompactHausdorff.corsonCompact_frechetUrysohn
    exact CompactHausdorff.sequential_countablyTight
  have := transfer hpow he
  exact CompactHausdorff.dyadic_countableTightness_metrizable

end TopologyByExample.OpenProblems.Resolved.CpFreeSequence
