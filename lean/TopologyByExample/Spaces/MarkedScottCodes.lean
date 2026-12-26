/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottSupports
import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Sequences

/-!
# Coding marked supports

To each leaf attach an unmarked branch. If the leaf is marked, every
cylinder about the leaf missing its attached branch isolates the leaf.
Simultaneous local constancy at marked coordinates gives a uniform version
of isolation for convergent sequences of such codes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology PiNat

namespace TopologyByExample.MarkedScottSum

open ScottTower

/-- A marking admits simultaneous local constancy on compact families. -/
def IsMarking (A : Set C) : Prop :=
  ∀ {X : Type} [TopologicalSpace X] [CompactSpace X] [Nonempty X]
    (v : ℕ → X → C), (∀ i, Continuous (v i)) →
    ∃ x : X, ∀ i, v i x ∈ A → ∀ᶠ y in 𝓝 x, v i y = v i x

variable {A : Set C}

private theorem small_cylinder {x : C} {s : Set C} (h : s ∈ 𝓝 x) :
    ∃ k, cylinder x k ⊆ s := by
  obtain ⟨t, ht, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨k, hk⟩ := exists_disjoint_cylinder ho.isClosed_compl (notMem_compl_iff.mpr hx)
  exact ⟨k, fun _ hy ↦ ht (notMem_compl_iff.mp fun hn ↦ disjoint_left.mp hk hn hy)⟩

/-- The unmarked branches meet every cylinder. -/
theorem IsMarking.outside (hA : IsMarking A) (x : C) (k : ℕ) :
    ∃ y ∈ cylinder x k, y ∉ A := by
  let D := cylinder x k
  have : CompactSpace D := isCompact_iff_compactSpace.mp (closed_cylinder x k).isCompact
  have : Nonempty D := ⟨⟨x, self_mem_cylinder _ _⟩⟩
  obtain ⟨y, hy⟩ := hA (fun _ ↦ (Subtype.val : D → C)) (fun _ ↦ continuous_subtypeVal)
  refine ⟨y.val, y.property, fun ha ↦ ?_⟩
  have ho : IsOpen ({y} : Set D) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro _ rfl
    exact (hy 0 ha).mono fun z hz ↦ Subtype.ext hz
  have hv : IsOpen ({y.val} : Set C) := by
    simpa only [image_singleton] using
      (isOpen_cylinder (fun _ ↦ Bool) x k).isOpenMap_subtypeVal _ ho
  obtain ⟨l, hl⟩ := small_cylinder (hv.mem_nhds (mem_singleton _))
  have he : Function.update y.val l (!(y.val l)) = y.val :=
    hl (update_mem_cylinder _ _ _)
  simpa using congrFun he l

/-- Code of a support and one extra branch per leaf. -/
abbrev Parameters := C × (ℕ → C)

/-- The extra branches certify the required isolation at each marked leaf. -/
def Valid (A : Set C) (n : ℕ) (p : Parameters) : Prop :=
  (∀ i, p.2 i ∉ A) ∧ ∀ i, leaf n i p.1 ∈ A →
    ∀ k, p.2 i ∉ cylinder (leaf n i p.1) k → Alone (leaf n i p.1) k (support n p.1)

variable {n : ℕ}

private theorem different_cylinder {x y : C} (hne : y ≠ x) :
    ∃ k, y ∉ cylinder x k := by
  obtain ⟨k, hk⟩ := exists_disjoint_cylinder (s := {y}) isClosed_singleton (Ne.symm hne)
  exact ⟨k, fun h ↦ disjoint_left.mp hk (mem_singleton y) h⟩

/-- The branch certificates imply isolation at every mark. -/
theorem Valid.isolates {p : Parameters} (h : Valid A n p) :
    Isolates A (support n p.1) := by
  intro a ha
  by_cases hmem : a ∈ support n p.1
  · obtain ⟨i, rfl⟩ := mem_support.mp hmem
    obtain ⟨k, hk⟩ := different_cylinder (show p.2 i ≠ leaf n i p.1 from fun e ↦ h.1 i (e ▸ ha))
    exact ⟨k, h.2 i ha k hk⟩
  have hc : IsClosed (support n p.1) :=
    (isClosed_graph n).preimage (continuous_const.prodMk continuous_id)
  obtain ⟨k, hk⟩ := exists_disjoint_cylinder hc hmem
  exact ⟨k, fun _ hb ht ↦ (disjoint_left.mp hk hb ht).elim⟩

/-- Point determined by a valid code. -/
def point {p : Parameters} (h : Valid A n p) : Tower A :=
  ⟨support n p.1, ⟨n, p.1, rfl⟩, h.isolates⟩

/-- Every point has a code with the required certificates. -/
theorem IsMarking.covers (hA : IsMarking A) (s : Tower A) :
    ∃ n p, ∃ h : Valid A n p, point h = s := by
  obtain ⟨n, x, hx⟩ := s.shape
  have bound (i : ℕ) : ∃ d : C, d ∉ A ∧ (leaf n i x ∈ A →
      ∀ k, d ∉ cylinder (leaf n i x) k → Alone (leaf n i x) k (support n x)) := by
    by_cases ha : leaf n i x ∈ A
    · obtain ⟨l, hl⟩ := s.isolates _ ha
      obtain ⟨d, hd, hd'⟩ := hA.outside _ l
      refine ⟨d, hd', fun _ k hk b hb hc ↦ hl b (hx ▸ hb) ?_⟩
      exact cylinder_anti _ (le_of_not_ge fun h ↦ hk (cylinder_anti _ h hd)) hc
    exact ⟨_, ha, fun h ↦ (ha h).elim⟩
  choose d hd hs using bound
  exact ⟨n, (x, d), ⟨hd, hs⟩, Tower.ext hx⟩

/-- All marked coordinates are locally constant relative to the closed family of codes. -/
def Good (A : Set C) (n : ℕ) {K : Set Parameters} (p : K) : Prop :=
  (∀ i, p.val.2 i ∈ A → ∀ᶠ q : K in 𝓝 p, q.val.2 i = p.val.2 i) ∧
    ∀ i, leaf n i p.val.1 ∈ A → ∀ᶠ q : K in 𝓝 p, leaf n i q.val.1 = leaf n i p.val.1

variable {K : Set Parameters}

/-- Apply simultaneous local constancy to both sets of coordinates. -/
theorem IsMarking.good (hA : IsMarking A) (n : ℕ) (hk : IsClosed K) (hne : K.Nonempty) :
    ∃ p : K, Good A n p := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have : Nonempty K := hne.to_subtype
  let v : ℕ ⊕ ℕ → K → C := Sum.elim (fun i p ↦ p.val.2 i) (fun i p ↦ leaf n i p.val.1)
  have hv (i) : Continuous (v i) := by
    cases i with
    | inl j => exact (continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal)
    | inr j => exact (continuous_leaf n j).comp (continuous_fst.comp continuous_subtypeVal)
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  obtain ⟨p, hp⟩ := hA (fun i ↦ v (f i)) fun _ ↦ hv _
  have all (i) : v i p ∈ A → ∀ᶠ q in 𝓝 p, v i q = v i p := by
    obtain ⟨j, rfl⟩ := hf i
    exact hp j
  exact ⟨p, fun i ↦ all (.inl i), fun i ↦ all (.inr i)⟩

variable {p : K} {u : ℕ → K}

/-- At a good limit, a fixed cylinder suffices for all late supports at each marked branch. -/
theorem Good.eventually_alone (hg : Good A n p) (hu : Tendsto u atTop (𝓝 p))
    (hv : ∀ m, Valid A n (u m).val) (a : C) (ha : a ∈ A) :
    ∃ k, ∀ᶠ m in atTop, Alone a k (support n (u m).val.1) := by
  by_cases hmem : a ∈ support n p.val.1
  · obtain ⟨i, rfl⟩ := mem_support.mp hmem
    have hout : p.val.2 i ∉ A := by
      intro h
      obtain ⟨m, hm⟩ := (hu.eventually (hg.1 i h)).exists
      exact (hv m).1 i (hm.symm ▸ h)
    obtain ⟨k, hk⟩ := different_cylinder
      (show p.val.2 i ≠ leaf n i p.val.1 from fun e ↦ hout (e ▸ ha))
    have hcont : Continuous (fun z : K ↦ z.val.2 i) :=
      (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)
    have he := ((hcont.tendsto p).comp hu).eventually
      ((closed_cylinder _ _).isOpen_compl.eventually_mem hk)
    refine ⟨k, ?_⟩
    filter_upwards [hu.eventually (hg.2 i ha), he] with m hm hd
    have hi := (hv m).2 i
    rw [hm] at hi
    exact hi ha k hd
  have hoc := (isClosed_graph n).isOpen_compl
  obtain ⟨U, hU, V, hV, h⟩ := mem_nhds_prod_iff.mp (hoc.mem_nhds
    (show (p.val.1, a) ∈ {q : C × C | q.2 ∈ support n q.1}ᶜ from hmem))
  obtain ⟨k, hk⟩ := small_cylinder hV
  have hcont : Continuous (fun z : K ↦ z.val.1) := continuous_fst.comp continuous_subtypeVal
  refine ⟨k, ?_⟩
  filter_upwards [((hcont.tendsto p).comp hu).eventually_mem hU] with m hm
  exact fun b hb hc ↦ (h (a := ((u m).val.1, b)) ⟨hm, hk hc⟩ hb).elim

/-- The limiting support is itself allowed. -/
theorem Good.isolates (hg : Good A n p) (hu : Tendsto u atTop (𝓝 p))
    (hv : ∀ m, Valid A n (u m).val) : Isolates A (support n p.val.1) := by
  intro a ha
  obtain ⟨k, hk⟩ := hg.eventually_alone hu hv a ha
  refine ⟨k, fun b hb hc ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_support.mp hb
  have hcont : Continuous (fun z : K ↦ leaf n i z.val.1) :=
    (continuous_leaf n i).comp (continuous_fst.comp continuous_subtypeVal)
  have ht := (hcont.tendsto p).comp hu
  refine (show IsClosed ({a} : Set C) from isClosed_singleton).mem_of_tendsto ht ?_
  filter_upwards [hk, ht.eventually_mem ((isOpen_cylinder _ _ _).mem_nhds hc)] with m hm hm'
  exact hm _ (mem_support.mpr ⟨i, rfl⟩) hm'

section Tails

/-- The limit support together with all supports in a tail. -/
private def tail (n : ℕ) (x : C) (y : ℕ → C) (k : ℕ) :=
  support n x ∪ ⋃ m ≥ k, support n (y m)

private theorem tail_shape {x : C} {y : ℕ → C} (hy : ∀ m, y m ∈ cylinder x m) (n k : ℕ) :
    ∃ z, support (n + 1) z = tail n x y k := by
  let w (i : ℕ) : C := if i < k then blank else fun j ↦ Nat.casesOn j true (y i)
  let z := make x w
  have hc : centre z = x := centre_make x w
  have ht (i : ℕ) : term i z = if i < k then x else y i := by
    by_cases hi : i < k
    · funext j
      simp [z, term, w, hi, blank]
    funext j
    by_cases hj : j < i
    · simp [z, term, w, hi, hj, (mem_cylinder_iff.mp (hy i)) j hj]
    simp [z, term, w, hi, hj]
  refine ⟨z, ?_⟩
  ext a
  constructor
  · rintro ⟨_, h | ⟨i, h⟩, ha⟩
    · rw [h, hc] at ha
      exact .inl ha
    rw [h, ht] at ha
    split at ha
    · exact .inl ha
    next hi => exact .inr (mem_iUnion₂.mpr ⟨i, le_of_not_gt hi, ha⟩)
  rintro (ha | ha)
  · exact ⟨x, .inl hc.symm, ha⟩
  obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp ha
  exact ⟨y i, .inr ⟨i, by rw [ht, ite_eq_right (not_lt.mpr hi)]⟩, ha⟩

private theorem tail_isolates {x : C} {y : ℕ → C} (hx : Isolates A (support n x))
    (hy : ∀ i, Isolates A (support n (y i)))
    (he : ∀ a ∈ A, ∃ l, ∀ᶠ m in atTop, Alone a l (support n (y m))) (k : ℕ) :
    Isolates A (tail n x y k) := by
  intro a ha
  obtain ⟨r, hr⟩ := hx a ha
  obtain ⟨l, hl⟩ := he a ha
  obtain ⟨N, hN⟩ := eventually_atTop.mp hl
  choose t ht using fun i ↦ hy i a ha
  let L := max r (max l ((Finset.range N).sup t))
  refine ⟨L, fun b hb hc ↦ ?_⟩
  rcases hb with hb | hb
  · exact hr b hb (cylinder_anti _ (le_max_left _ _) hc)
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hb
  rcases le_or_gt N i with h | h
  · exact hN i h b hi (cylinder_anti _ (le_max_of_le_right (le_max_left _ _)) hc)
  have hu : t i ≤ (Finset.range N).sup t := Finset.le_sup (f := t) (Finset.mem_range.mpr h)
  exact ht i b hi (cylinder_anti _ (le_max_of_le_right (le_max_of_le_right hu)) hc)

private theorem tail_lub {x : C} {y : ℕ → C} (hy : Tendsto y atTop (𝓝 x)) {s : Tower A}
    (hs : s.val = support n x) {T : ℕ → Tower A} (ht : ∀ k, (T k).val = tail n x y k) :
    IsLUB (range T) s := by
  constructor
  · rintro _ ⟨k, rfl⟩
    rw [le_iff, hs, ht]
    exact subset_union_left
  intro z hz
  rw [le_iff, hs]
  intro a ha
  by_contra hab
  have hmiss : (x, a) ∈ {q : C × C | q.2 ∈ support n q.1}ᶜ := hab
  obtain ⟨k, hk⟩ := eventually_atTop.mp ((hy.prodMk_nhds tendsto_const_nhds).eventually_mem
    ((isClosed_graph n).isOpen_compl.mem_nhds hmiss))
  have ht' := le_iff.mp (hz (mem_range_self k)) ha
  rw [ht] at ht'
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (ht'.resolve_left hab)
  exact hk i hi hi'

/-- A sequence of valid codes approaching a good parameter meets every
Scott neighbourhood of the limiting support. -/
theorem Good.meets (hg : Good A n p) {u : ℕ → K} (hu : Tendsto u atTop (𝓝 p))
    (hv : ∀ m, Valid A n (u m).val) {s : Tower A} (hs : s.val = support n p.val.1)
    {U : Set (Tower A)} (ho : IsOpen U) (hsu : s ∈ U) : ∃ m, point (hv m) ∈ U := by
  have hc : Continuous (fun z : K ↦ z.val.1) := continuous_fst.comp continuous_subtypeVal
  have ht := (hc.tendsto p).comp hu
  have thin (i : ℕ) : ∃ m ≥ i, (u m).val.1 ∈ cylinder p.val.1 i :=
    ((eventually_ge_atTop i).and (ht.eventually_mem
      ((isOpen_cylinder _ _ _).mem_nhds (self_mem_cylinder p.val.1 i)))).exists
  choose f hf he using thin
  have hf' := tendsto_atTop_mono hf tendsto_id
  let y (m : ℕ) := (u (f m)).val.1
  have iso (k : ℕ) : Isolates A (tail n p.val.1 y k) :=
    tail_isolates (hg.isolates hu hv) (fun i ↦ (hv (f i)).isolates)
      (hg.eventually_alone (hu.comp hf') (fun i ↦ hv (f i))) k
  let T (k : ℕ) : Tower A := ⟨_, ⟨n + 1, tail_shape he n k⟩, iso k⟩
  have hm : Monotone T := by
    intro i j hij
    exact le_iff.mpr (union_subset_union_right _ (iUnion₂_mono' fun k hk ↦
      ⟨k, hij.trans hk, subset_rfl⟩))
  have hlub : IsLUB (range T) s := tail_lub (ht.comp hf') hs (fun _ ↦ rfl)
  obtain ⟨hup, hd⟩ :=
    (Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mp ho
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
    hd trivial (range_nonempty _) hm.directed_le.directedOn_range hlub hsu
  refine ⟨f k, hup (le_iff.mpr ?_) hk⟩
  exact fun _ ha ↦ .inr (mem_iUnion₂.mpr ⟨k, le_rfl, ha⟩)

end Tails

/-- Countably many marks always admit simultaneous local constancy. -/
theorem marking_countable (hA : A.Countable) : IsMarking A := by
  intro X _ _ _ v hv
  have : Countable A := hA.to_subtype
  let g : X → ℕ → C := fun x i ↦ v i x
  have hg : Continuous g := continuous_pi hv
  let K := range g
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_range hg)
  have : BaireSpace K := BaireSpace.of_t2Space_locallyCompactSpace
  have : Nonempty K := (range_nonempty g).to_subtype
  let F (j : ℕ × A) := {y : K | y.val j.1 = j.2.val}
  let G (j : ℕ × A) := (F j)ᶜ ∪ interior (F j)
  have ho (j) : IsOpen (G j) :=
    (isClosed_eq ((continuous_apply j.1).comp continuous_subtypeVal)
      continuous_const).isOpen_compl.union isOpen_interior
  have hd (j) : Dense (G j) := by
    refine dense_iff_inter_open.mpr fun V hV hn ↦ ?_
    by_cases h : V ⊆ F j
    · obtain ⟨x, hx⟩ := hn
      exact ⟨x, hx, .inr (interior_maximal h hV hx)⟩
    obtain ⟨x, hx, hx'⟩ := not_subset.mp h
    exact ⟨x, hx, .inl hx'⟩
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨x, hx⟩ := p.property
  let f : X → K := fun y ↦ ⟨g y, mem_range_self _⟩
  have hf : Continuous f := hg.subtype_mk _
  have hfx : f x = p := Subtype.ext hx
  rw [← hfx] at hp
  refine ⟨x, fun i hi ↦ ?_⟩
  let j : ℕ × A := (i, ⟨v i x, hi⟩)
  have hint : f x ∈ interior (F j) := (mem_iInter.mp hp j).resolve_left (fun h ↦ h rfl)
  exact (hf.tendsto x).eventually_mem (mem_interior_iff_mem_nhds.mp hint)

/-- Eventual equality on a sequence becomes local equality on its range with the limit. -/
private theorem local_eq {v : ℕ → Parameters} {x : Parameters} {g : Parameters → C}
    (h : ∀ᶠ m in atTop, g (v m) = g x) :
    ∀ᶠ q : ↥(insert x (range v) : Set Parameters) in 𝓝 ⟨x, mem_insert _ _⟩, g q.val = g x := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  let B := v '' (Finset.range N : Set ℕ) \ {x}
  have hf : B.Finite := ((Finset.range N).finite_toSet.image v).sdiff
  have ho := hf.isClosed.isOpen_compl.preimage
    (continuous_subtypeVal (p := fun z ↦ z ∈ insert x (range v)))
  have hx : x ∈ Bᶜ := fun h ↦ h.2 rfl
  filter_upwards [ho.mem_nhds (show (⟨x, mem_insert _ _⟩ : ↥(insert x (range v) : Set Parameters)) ∈
    Subtype.val ⁻¹' Bᶜ from hx)] with q hq
  by_cases he : q.val = x
  · exact congrArg g he
  obtain ⟨m, hm⟩ := (mem_insert_iff.mp q.property).resolve_left he
  rw [← hm]
  exact hN m (le_of_not_gt fun hlt ↦ hq ⟨⟨m, Finset.mem_range.mpr hlt, hm⟩, he⟩)

/-- A continuously parametrised family of valid codes maps continuously
to the tower if marked leaf values are locally constant. -/
theorem continuous_point {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
    {f : X → Parameters} (hf : Continuous f) (hv : ∀ x, Valid A n (f x))
    (hl : ∀ x i, leaf n i (f x).1 ∈ A → ∀ᶠ y in 𝓝 x, leaf n i (f y).1 = leaf n i (f x).1) :
    Continuous (fun x ↦ point (hv x)) := by
  refine continuous_def.mpr fun U ho ↦ ?_
  rw [← isClosed_compl_iff, ← isSeqClosed_iff_isClosed]
  intro v x h hlim hx
  let K := insert (f x) (range (f ∘ v))
  let p : K := ⟨f x, mem_insert _ _⟩
  let u (m : ℕ) : K := ⟨f (v m), mem_insert_of_mem _ (mem_range_self (f := f ∘ v) m)⟩
  have hu : Tendsto u atTop (𝓝 p) :=
    IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr ((hf.tendsto x).comp hlim)
  have hg : Good A n p := by
    refine ⟨fun i hi ↦ ((hv x).1 i hi).elim, fun i hi ↦ ?_⟩
    exact local_eq (v := f ∘ v) (g := fun z ↦ leaf n i z.1) (x := f x)
      (hlim.eventually (hl x i hi))
  obtain ⟨m, hm⟩ := hg.meets hu (fun i ↦ hv (v i))
    (s := point (hv x)) rfl ho hx
  exact h m hm

end TopologyByExample.MarkedScottSum
