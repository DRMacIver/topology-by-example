/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Conditional.EfimovSplittingTower
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.OpenProblems.Conditional.EfimovSplittingAleph
import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1
import TopologyByExample.Theorems.Sapirovskii.Basic
import TopologyByExample.Theorems.SplittingCategory
import TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
import all TopologyByExample.OpenProblems.Conditional.EfimovSplittingTower
import all TopologyByExample.OpenProblems.Conditional.EfimovSplittingAleph

/-!
# Splitting towers without points of countable π-character

The splitting tower of `OpenProblems/Conditional/EfimovSplittingTower` is a compact space of
threads, each determined by an arbitrary choice of one bit at every coordinate. Here one more
label is added at every stage, with no earlier coordinates feeding it. The coordinate at such a
label is a discrete space of two points, so its bit cuts the threads into two clopen halves.

Suppose that countably many open sets formed a local π-base at a thread `p`. Each contains a
nonempty basic open set, which depends on finitely many coordinates, hence on the bits at stages
below a countable ordinal. Choose a stage above all of these ordinals and consider the threads
with the same bit as `p` at the additional label there. One of the open sets must be contained in
this clopen set, but changing the bit of one of its threads keeps the thread in the open set and
moves it out of the clopen set. So every point has uncountable π-character.

If `𝔰 ≤ κ < 𝔠` and `cf([κ]^ω, ⊆) ≤ κ`, the threads also have no nontrivial convergent sequence
and contain no copy of `βℕ`, so Šapirovskiĭ's trilemma fails (`not_trilemma`). This applies
whenever `𝔰 < 𝔠` and `𝔰 < ℵ_ω`.

The tower and its size bound are adapted from the file of Deklan Webster named above, which was
written by Claude Opus (Anthropic's AI model) working under his direction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped Ordinal

namespace TopologyByExample.EfimovSplitting

open Fedorchuk77Internal OpenProblems
open OpenProblems.PearlTopologyProceedings1 (PearlC52CompactContainsBetaNatOrPiCharOrConvSeq)

noncomputable section

variable (P : Data)

/-- The bit of a point of the product at a coordinate. -/
def bitAt (i : Idx P) (x : Amb P) : Bool := (unf P i.1 i.2 (x i)).bit

theorem bitAt_threadOf (b : Idx P → Bool) (i : Idx P) :
    bitAt P i (fun i ↦ threadOf P b i.1 i.2) = b i := by
  change (unf P i.1 i.2 (threadOf P b i.1 i.2)).bit = b i
  rw [threadOf_eq P b i.1 i.2, Homeomorph.apply_symm_apply]
  rfl

/-- Threads with the same bits at all stages up to `a` agree at all these stages. -/
theorem eq_of_bitAt_eq {x y : Amb P} (hx : x ∈ threads P) (hy : y ∈ threads P) (a : OmegaOne)
    (h : ∀ i : Idx P, i.1 ≤ a → bitAt P i x = bitAt P i y) :
    ∀ α ≤ a, ∀ k, x (α, k) = y (α, k) := by
  intro α
  induction α using WellFoundedLT.induction with
  | _ α ih =>
  intro hα k
  apply (unf P α k).injective
  refine Prod.ext ?_ (h (α, k) hα)
  change (unf P α k (x (α, k))).pt = (unf P α k (y (α, k))).pt
  rw [hx α k, hy α k]
  funext j
  exact ih j.val.1.val j.val.1.property ((le_of_lt j.val.1.property).trans hα) j.val.2

/-- If nothing feeds a coordinate, its bit is continuous. -/
theorem isOpen_bitAt {i : Idx P} (hi : P.D i.1 i.2.1 = ∅) (c : Bool) :
    IsOpen {x : Amb P | bitAt P i x = c} := by
  have : IsEmpty (P.D i.1 i.2.1) := isEmpty_coe_sort.2 hi
  have hs : Subsingleton (Zs P i.1 i.2.1) := ⟨fun f g ↦ funext fun j ↦ isEmptyElim j⟩
  have ho : IsOpen {r : Res (Zs P i.1 i.2.1) i.2.2.val | r.bit = c} := by
    refine isOpen_iff_mem_nhds.2 fun r hr ↦ mem_of_superset
      (resNbhd_mem_nhds (h := cut (Zs P i.1 i.2.1) i.2.2.val) (p := r.pt) (t := r.bit)
        isOpen_univ (mem_univ _) (isOpen_discrete {c}) (mem_singleton_iff.2 hr)) ?_
    rintro q (⟨-, hq⟩ | ⟨-, hq, -⟩)
    · exact hq
    · exact (hq (hs.elim _ _)).elim
  exact ho.preimage ((unf P i.1 i.2).continuous.comp (continuous_apply i))

/-- If some label is fed by nothing at every stage, no thread has countable π-character. -/
theorem aleph0_lt_topPiCharacterAt {k : P.Kc × P.𝒮} (hk : ∀ α, P.D α k.1 = ∅) (p : threads P) :
    ℵ₀ < topPiCharacterAt (threads P) p := by
  classical
  by_contra! hle
  obtain ⟨𝒱, h𝒱, hc⟩ := Sapirovskii.topPiCharacterAt_le_aleph0_iff.1 hle
  have := hc.to_subtype
  have hstage (V : 𝒱) : ∃ (a : OmegaOne) (y : threads P), ∀ z : threads P,
      (∀ α ≤ a, ∀ k, z.val (α, k) = y.val (α, k)) → z ∈ V.val := by
    obtain ⟨hVo, y, hy⟩ := h𝒱.1 V.val V.property
    obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hVo
    have hyO : y.val ∈ O := by rw [← hOV] at hy; exact hy
    obtain ⟨I, t, ht, hIt⟩ := isOpen_pi_iff.1 hO _ hyO
    obtain ⟨a, ha⟩ := (I.image Prod.fst).finite_toSet.bddAbove
    refine ⟨a, y, fun z hz ↦ ?_⟩
    rw [← hOV]
    refine hIt fun i hi ↦ ?_
    rw [show z.val i = y.val i from hz i.1 (ha (Finset.mem_image_of_mem _ hi)) i.2]
    exact (ht i hi).2
  choose a y hy using hstage
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨β, hβ⟩ := exists_gt δ
  obtain ⟨V, hV, hsub⟩ := h𝒱.2 {x | bitAt P (β, k) x.val = bitAt P (β, k) p.val}
    ((isOpen_bitAt P (hk β) _).preimage continuous_subtypeVal) rfl
  let v : 𝒱 := ⟨V, hV⟩
  let b : Idx P → Bool := fun i ↦
    if i = (β, k) then !bitAt P (β, k) p.val else bitAt P i (y v).val
  let z : threads P := ⟨_, thread_mem P b⟩
  have hz : z ∈ V := by
    refine hy v z (eq_of_bitAt_eq P z.property (y v).property (a v) fun i hi ↦ ?_)
    have hne : i ≠ (β, k) := by
      rintro rfl
      exact (hi.trans (hδ (mem_range_self v))).not_gt hβ
    exact (bitAt_threadOf P b i).trans (ite_eq_right hne)
  have h1 : bitAt P (β, k) z.val = bitAt P (β, k) p.val := hsub hz
  have h2 : bitAt P (β, k) z.val = !bitAt P (β, k) p.val :=
    (bitAt_threadOf P b (β, k)).trans (ite_eq_left rfl)
  exact Bool.not_ne_self _ (h2.symm.trans h1)

/-- The tower of `exists_tower`, with one more label that is fed by nothing. -/
theorem exists_free_tower {κ : Cardinal.{0}} (hs : CardinalCharacteristics.splittingNumber ≤ κ)
    (hc : CofinalCountable κ) :
    ∃ P : Data, CardinalCharacteristics.IsSplitting P.𝒮 ∧ Covers P ∧
      (∃ k : P.Kc × P.𝒮, ∀ α, P.D α k.1 = ∅) ∧ #(Idx P) ≤ κ := by
  obtain ⟨T, 𝒞, hT, hcc, hcof, h𝒞⟩ := hc
  obtain ⟨𝒮, hsp, h𝒮⟩ := CardinalCharacteristics.exists_splitting_cardinal_eq
  have h1 : aleph 1 ≤ κ := CardinalCharacteristics.aleph_one_le_splittingNumber.trans hs
  have h0 : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans h1
  have hO : #(Option 𝒞) ≤ κ := by
    rw [mk_option]
    exact add_le_of_le h0 h𝒞 (one_le_aleph0.trans h0)
  have hsz : #(OmegaOne × (Option 𝒞 × 𝒮)) ≤ κ := by
    simp only [mk_prod, lift_id, mk_omegaOne]
    exact mul_le_of_le h0 h1 (mul_le_of_le h0 hO (h𝒮 ▸ hs))
  obtain ⟨j⟩ : Nonempty (OmegaOne × (Option 𝒞 × 𝒮) ↪ T) :=
    (Cardinal.le_def _ _).1 (hsz.trans hT.ge)
  have hinj (α : OmegaOne) :
      Injective fun q : Iio α × (Option 𝒞 × 𝒮) ↦ j (q.1.val, q.2) := by
    intro q q' h
    have h' : ((q.1.val, q.2) : OmegaOne × (Option 𝒞 × 𝒮)) = (q'.1.val, q'.2) := j.injective h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 h'
    exact Prod.ext (Subtype.ext h1) h2
  let P : Data :=
    { Kc := Option 𝒞
      𝒮 := 𝒮
      D := fun α o ↦ o.elim ∅ fun E ↦ {q | j (q.1.val, q.2) ∈ E.val}
      countable := fun α o ↦ match o with
        | none => countable_empty
        | some E => (hcc E.val E.property).preimage (hinj α) }
  refine ⟨P, hsp, ?_, ?_, hsz⟩
  · intro C hC
    obtain ⟨E, hE, hAE⟩ := hcof _ (hC.image j)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hC.image Prod.fst)
    obtain ⟨α, hα⟩ := exists_gt b
    exact ⟨α, some ⟨E, hE⟩, fun p hp ↦
      ⟨(⟨p.1, (hb ⟨p, hp, rfl⟩).trans_lt hα⟩, p.2), hAE ⟨p, hp, rfl⟩, rfl⟩⟩
  · obtain ⟨S, hS, -⟩ := hsp univ infinite_univ
    exact ⟨(none, ⟨S, hS⟩), fun _ ↦ rfl⟩

/-- If `𝔰 ≤ κ` and `cf([κ]^ω, ⊆) ≤ κ`, there is an infinite zero-dimensional compact Hausdorff
space with no nontrivial convergent sequence and no point of countable π-character, every
subspace of which has π-character at most `κ` at each point. -/
public theorem exists_compactum_aleph0_lt_topPiCharacterAt {κ : Cardinal.{0}}
    (hs : CardinalCharacteristics.splittingNumber ≤ κ) (hc : CofinalCountable κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ T2Space X ∧
      TotallyDisconnectedSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
      (∀ x : X, ℵ₀ < topPiCharacterAt X x) ∧
      ∀ (Y : Type) [TopologicalSpace Y] (f : Y → X), IsEmbedding f →
        ∀ y, topPiCharacterAt Y y ≤ κ := by
  obtain ⟨P, hsp, hcov, ⟨k, hk⟩, hsz⟩ := exists_free_tower hs hc
  have : Nonempty (P.Kc × P.𝒮) := ⟨k⟩
  have h0 : ℵ₀ ≤ κ := aleph0_lt_aleph_one.le.trans
    (CardinalCharacteristics.aleph_one_le_splittingNumber.trans hs)
  exact ⟨threads P, inferInstance, infinite_threads P, inferInstance, inferInstance,
    inferInstance, not_hasNontrivialConvergentSequence P hsp hcov,
    aleph0_lt_topPiCharacterAt P hk,
    fun Y _ f hf y ↦ topPiCharacterAt_le (IsEmbedding.subtypeVal.comp hf) y h0 hsz⟩

/-- If `𝔰 ≤ κ < 𝔠` and `cf([κ]^ω, ⊆) ≤ κ`, some infinite compact Hausdorff space contains no copy
of `βℕ`, no point of countable π-character and no nontrivial convergent sequence. -/
public theorem not_trilemma {κ : Cardinal.{0}}
    (hs : CardinalCharacteristics.splittingNumber ≤ κ) (hc : CofinalCountable κ) (hlt : κ < 𝔠) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  obtain ⟨X, _, hi, hk, ht, -, hseq, hπ, hsub⟩ :=
    exists_compactum_aleph0_lt_topPiCharacterAt hs hc
  intro hP
  rcases hP X hi hk ht with ⟨⟨e, he⟩⟩ | ⟨x, hx⟩ | h
  · obtain ⟨K, -, ⟨p, hp⟩, hK⟩ :=
      Solutions.TbeOp0562.exists_isClosed_continuum_le_topPiCharacterAt
    exact ((hK ⟨p, hp⟩).trans (hsub K _ (he.comp IsEmbedding.subtypeVal) ⟨p, hp⟩)).not_gt hlt
  · exact (hπ x).not_ge hx
  · exact hseq h

/-- If `𝔰 ≤ ℵ_n < 𝔠` for some natural number `n`, Šapirovskiĭ's trilemma fails. -/
public theorem not_trilemma_of_le_aleph (n : ℕ)
    (hs : CardinalCharacteristics.splittingNumber ≤ ℵ_ n)
    (hc : ℵ_ (n : Ordinal) < Cardinal.continuum.{0}) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq :=
  not_trilemma hs (cofinalCountable_aleph n) hc

/-- If `𝔰 < 𝔠` and `𝔰 < ℵ_ω`, Šapirovskiĭ's trilemma fails. -/
public theorem not_trilemma_of_splittingNumber_lt
    (hc : CardinalCharacteristics.splittingNumber < 𝔠)
    (hω : CardinalCharacteristics.splittingNumber < ℵ_ ω) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  obtain ⟨o, ho⟩ := mem_range_aleph_iff.2 CardinalCharacteristics.aleph0_lt_splittingNumber.le
  rw [← ho, aleph_lt_aleph] at hω
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 hω
  exact not_trilemma_of_le_aleph n ho.ge (ho ▸ hc)

/-- If `𝔰 < 𝔠 ≤ ℵ_ω`, Šapirovskiĭ's trilemma fails. -/
public theorem not_trilemma_of_continuum_le_aleph_omega
    (hs : CardinalCharacteristics.splittingNumber < 𝔠) (hc : (𝔠 : Cardinal.{0}) ≤ ℵ_ ω) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq :=
  not_trilemma_of_splittingNumber_lt hs (hs.trans_le hc)

/-- Šapirovskiĭ's trilemma implies `𝔰 = 𝔠` or `ℵ_ω ≤ 𝔰`. -/
public theorem splittingNumber_of_trilemma
    (h : PearlC52CompactContainsBetaNatOrPiCharOrConvSeq) :
    CardinalCharacteristics.splittingNumber = 𝔠 ∨
      ℵ_ ω ≤ CardinalCharacteristics.splittingNumber := by
  by_contra! hn
  exact not_trilemma_of_splittingNumber_lt
    (lt_of_le_of_ne CardinalCharacteristics.splittingNumber_le_continuum hn.1) hn.2 h

/-- If `min(𝔡, non(ℳ))` is less than `𝔠` and less than `ℵ_ω`, Šapirovskiĭ's trilemma fails. -/
public theorem not_trilemma_of_min_lt
    (hc : min CardinalCharacteristics.dominatingNumber
      CardinalCharacteristics.meagreUniformityNumber < 𝔠)
    (hω : min CardinalCharacteristics.dominatingNumber
      CardinalCharacteristics.meagreUniformityNumber < ℵ_ ω) :
    ¬ PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  have hle := le_min CardinalCharacteristics.splittingNumber_le_dominatingNumber
    CardinalCharacteristics.splittingNumber_le_meagreUniformityNumber
  exact not_trilemma_of_splittingNumber_lt (hle.trans_lt hc) (hle.trans_lt hω)

end

end TopologyByExample.EfimovSplitting
