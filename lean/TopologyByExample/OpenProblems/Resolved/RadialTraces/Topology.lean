/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
import all TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Separable radial compacta and traces on a countable dense set

Following A. Dow, *On compact separable radial spaces* (1997), separate a cluster point
of a free sequence from each initial segment. Only the convergent sets need be almost
contained in the later open traces. No inclusion between the traces is assumed.
The countable closure argument follows CompactHausdorffCore.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Dow

open Set Filter Topology TopologicalSpace CompactHausdorff

/-- A two-family version of the hitting principle for separable radial spaces.
Every earlier growth set is almost contained in each later trace. -/
@[expose] def TracePrinciple : Prop :=
  ∀ B A : OmegaOne → Set ℕ, (∀ i, (B i).Infinite) →
    (∀ i j, i < j → (B i \ A j).Finite) →
    ∃ C : Set ℕ, (∀ i, (C ∩ B i).Infinite) ∧
      ∀ I : Set ℕ, I ⊆ C → I.Infinite → ∃ j, (I ∩ A j).Infinite

variable {X : Type u} [TopologicalSpace X] [hr : RadialSpace X]

private theorem sequence_of_countable {S : Set X} {x : X} (hs : S.Countable)
    (hx : x ∈ closure S) : ∃ y : ℕ → X, (∀ n, y n ∈ S) ∧ Tendsto y atTop (𝓝 x) := by
  obtain ⟨T, hne, hl, _, ht, h⟩ := hr.out S x hx
  have : Countable T := (hs.mono ht).to_subtype
  obtain ⟨φ, hm, hc⟩ := exists_cofinal_seq_of_countable (I := T)
  refine ⟨fun n ↦ (φ n).val, fun n ↦ ht (φ n).property, ?_⟩
  refine h.comp (tendsto_atTop.2 fun i ↦ ?_)
  obtain ⟨n, hn⟩ := hc i
  exact eventually_atTop.2 ⟨n, fun _ h ↦ hn.trans (hm h)⟩

omit hr in
private theorem finite_outside {f : ℕ → X} {v : ℕ → ℕ} {x : X} {U : Set X}
    (h : Tendsto (f ∘ v) atTop (𝓝 x)) (hu : U ∈ 𝓝 x) : (range v \ f ⁻¹' U).Finite := by
  obtain ⟨n, hn⟩ := eventually_atTop.1 (h.eventually hu)
  refine ((finite_lt_nat n).image v).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, lt_of_not_ge (fun h ↦ hi (hn i h)), rfl⟩

variable [T2Space X] [CompactSpace X] [SeparableSpace X]

/-- Under the two-family principle, every separable radial compact Hausdorff space
is Fréchet–Urysohn. -/
theorem frechet (h : TracePrinciple) : FrechetUrysohnSpace X := by
  classical
  suffices CountablyTightSpace X from radial_countablyTight_frechetUrysohn
  by_contra hnt
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  have : Nonempty X := ⟨x ⊥⟩
  have hne : (⋂ i, closure (x '' Ici i)).Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
      (fun i ↦ ⟨x i, subset_closure ⟨i, mem_Ici.mpr le_rfl, rfl⟩⟩)
      (fun _ ↦ isClosed_closure.isCompact) fun _ ↦ isClosed_closure
    exact fun i j ↦ ⟨max i j, closure_mono (image_mono (Ici_subset_Ici.2 (le_max_left _ _))),
      closure_mono (image_mono (Ici_subset_Ici.2 (le_max_right _ _)))⟩
  obtain ⟨p, hp⟩ := hne
  have hsep (i) : p ∉ closure (x '' Iio i) :=
    fun h ↦ disjoint_left.mp (hx i) h (mem_iInter.mp hp i)
  have hxp (i) : x i ≠ p := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact fun he ↦ hsep j (subset_closure ⟨i, hj, he⟩)
  choose V hv hvc hvs using fun i ↦ exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds (show p ∈ (closure (x '' Iio i))ᶜ from hsep i))
  obtain ⟨d, hd⟩ := exists_dense_seq X
  have hseq (i) : ∃ y : ℕ → X, (∀ n, y n ∈ range d \ {p}) ∧ Tendsto y atTop (𝓝 (x i)) := by
    apply sequence_of_countable ((countable_range d).mono sdiff_subset)
    rw [mem_closure_iff]
    intro U hu hi
    obtain ⟨z, ⟨hz, hz'⟩, hzd⟩ := hd.inter_open_nonempty _ (hu.sdiff isClosed_singleton)
      ⟨x i, hi, hxp i⟩
    exact ⟨z, hz, hzd, hz'⟩
  choose y hy ht using hseq
  choose w hw using fun i n ↦ (hy i n).1
  let f (k : ℕ) := d k.unpair.2
  let v (i : OmegaOne) (n : ℕ) := Nat.pair n (w i n)
  have he (i n) : f (v i n) = y i n := by simp [f, v, hw]
  have htv (i) : Tendsto (f ∘ v i) atTop (𝓝 (x i)) := (funext (he i) :
    f ∘ v i = y i).symm ▸ ht i
  obtain ⟨C, hc, hhit⟩ := h (fun i ↦ range (v i)) (fun j ↦ f ⁻¹' (V j)ᶜ)
    (fun i ↦ infinite_of_forall_exists_gt fun n ↦ ⟨v i (n+1), mem_range_self _,
      (Nat.lt_succ_self n).trans_le (Nat.left_le_pair _ _)⟩)
    fun i j hij ↦ finite_outside (htv i) ((hvc j).isOpen_compl.mem_nhds fun hi ↦
      hvs j hi (subset_closure ⟨i, hij, rfl⟩))
  let D := C \ f ⁻¹' {p}
  have hcl : range x ⊆ closure (f '' D) := by
    rintro _ ⟨i, rfl⟩
    rw [mem_closure_iff]
    intro U hu hi
    obtain ⟨k, ⟨hk, hk'⟩, hn⟩ := ((hc i).sdiff
      (finite_outside (htv i) (hu.mem_nhds hi))).nonempty
    have hku : f k ∈ U := by_contra fun h ↦ hn ⟨hk', h⟩
    obtain ⟨n, rfl⟩ := hk'
    exact ⟨_, hku, _, ⟨hk, by rw [mem_preimage, he]; exact (hy i n).2⟩, rfl⟩
  have hp' : p ∈ closure (f '' D) := closure_minimal (image_subset_range _ _ |>.trans hcl)
    isClosed_closure (mem_iInter.mp hp ⊥)
  obtain ⟨z, hz, htz⟩ := sequence_of_countable ((to_countable D).image f) hp'
  choose u hu hfu using hz
  have htu : Tendsto (f ∘ u) atTop (𝓝 p) := (funext hfu : f ∘ u = z).symm ▸ htz
  have hui : (range u).Infinite := by
    intro hf
    obtain ⟨k, ⟨n, rfl⟩, he⟩ := (hf.image f).isClosed.mem_of_tendsto htu
      (Eventually.of_forall fun n ↦ ⟨u n, mem_range_self _, rfl⟩)
    exact (hu n).2 he
  obtain ⟨j, hj⟩ := hhit _ (range_subset_iff.mpr fun n ↦ (hu n).1) hui
  exact hj ((finite_outside htu (hv j)).subset fun _ h ↦ ⟨h.1, h.2⟩)

end TopologyByExample.Dow
