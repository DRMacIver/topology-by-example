/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottLimitColumns
import TopologyByExample.Theorems.SparseTwin051
import Mathlib.Order.Filter.Finite

/-!
# Many simultaneous limits on one bounded compact antichain

A universal sequence without an upper bound in a first-countable locally
compact Scott dcpo forces arbitrarily many simultaneous limits of a
sequence of distinct points on a compact antichain. The same antichain
can have size at least continuum and fail to admit countable order tests.
One can put it in any prescribed nonempty open set below any sufficiently
late term of the universal sequence.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.ScottLowerBounds
open TopologyByExample.FirstCountableWellFilteredSober

namespace TopologyByExample.OpenProblems.Scott6120.Antichains

variable {X : Type} [TopologicalSpace X] {D M V A : Set X} {n : ℕ}

/-- A sequence of distinct points in the set converging to at least
`n` different points of the same set, all outside the sequence. -/
@[expose] def ManyLimits (A : Set X) (n : ℕ) : Prop :=
  ∃ (a : ℕ → X) (q : Fin n → X), Function.Injective a ∧ Function.Injective q ∧
    range a ⊆ A ∧ ∀ i, q i ∈ A \ range a ∧ Tendsto a atTop (𝓝 (q i))

theorem ManyLimits.mono {C : Set X} (h : ManyLimits A n) (hs : A ⊆ C) : ManyLimits C n := by
  obtain ⟨a, q, ha, hq, ht, hm⟩ := h
  exact ⟨a, q, ha, hq, ht.trans hs, fun i ↦
    ⟨⟨hs (hm i).1.1, (hm i).1.2⟩, (hm i).2⟩⟩

variable [FirstCountableTopology X]

/-- Choose a fresh point at each stage in the current basic neighbourhood
of every limit. -/
private theorem extract (f : Filter X) [f.NeBot] (hf : M ∈ f)
    (avoid : ∀ x ∈ M, ∀ᶠ y in f, ¬ SpecLE x y)
    (q : Fin n → X) (hq : ∀ i, f ≤ 𝓝 (q i))
    (havoid : ∀ i, ∀ᶠ y in f, ¬ SpecLE (q i) y) :
    ∃ a : ℕ → X, Function.Injective a ∧ range a ⊆ M ∧
      (∀ i, Tendsto a atTop (𝓝 (q i))) ∧ ∀ i, ∀ y ∈ range a, ¬ SpecLE (q i) y := by
  obtain ⟨U, hu, hn, hm, hh⟩ := exists_open_antitone_basis (X := X)
  let P (z : ℕ × X) := z.2 ∈ M ∧ ∀ i, z.2 ∈ U (q i) z.1 ∧ ¬ SpecLE (q i) z.2
  let R (z w : ℕ × X) := z.1 < w.1 ∧ z.2 ≠ w.2
  have step (s : Finset (ℕ × X)) (hs : ∀ z ∈ s, P z) : ∃ w, P w ∧ ∀ z ∈ s, R z w := by
    let k := s.sup Prod.fst + 1
    have fresh : ∀ᶠ y in f, ∀ z ∈ s, ¬ SpecLE z.2 y :=
      s.eventually_all.mpr fun z hz ↦ avoid z.2 (hs z hz).1
    have near : ∀ᶠ y in f, ∀ i, y ∈ U (q i) k ∧ ¬ SpecLE (q i) y :=
      eventually_all.mpr fun i ↦
        (show ∀ᶠ y in f, y ∈ U (q i) k from
          hq i ((hu _ k).mem_nhds (hn _ k))).and (havoid i)
    obtain ⟨y, ⟨hy, hy'⟩, h⟩ := (((eventually_mem_set.mpr hf).and near).and fresh).exists
    exact ⟨(k, y), ⟨hy, hy'⟩, fun z hz ↦ ⟨Nat.lt_succ_of_le
      (Finset.le_sup (f := Prod.fst) hz), fun he ↦ h z hz (he ▸ specLE_refl _)⟩⟩
  obtain ⟨g, hg, hlt⟩ := exists_seq_of_forall_finset_exists P R step
  have inc : StrictMono (fun k ↦ (g k).1) := fun i j h ↦ (hlt i j h).1
  refine ⟨fun k ↦ (g k).2, ?_, range_subset_iff.mpr (fun k ↦ (hg k).1), ?_, ?_⟩
  · intro i j h
    exact le_antisymm (le_of_not_gt fun h' ↦ (hlt j i h').2 h.symm)
      (le_of_not_gt fun h' ↦ (hlt i j h').2 h)
  · intro i
    refine tendsto_nhds.mpr fun W hw hqW ↦ ?_
    obtain ⟨k, hk⟩ := hh _ _ (hw.mem_nhds hqW)
    exact eventually_atTop.mpr ⟨k, fun j hj ↦
      hk (hm _ (hj.trans (inc.id_le j)) ((hg j).2 i).1)⟩
  rintro i _ ⟨k, rfl⟩
  exact ((hg k).2 i).2

variable [DSpace X] [ScottTopologySpace X] [LocallyCompactSpace X]

private theorem countable_example (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (htop : ¬ ∃ z : X, ∀ y, SpecLE y z) (hv : IsOpen V) (hne : V.Nonempty)
    (hl : ∀ x ∈ D, ∀ y, SpecLE y x → y ∈ D)
    (avoid : ∀ F : Set X, F.Finite → F ⊆ V →
      ∀ U : Set X, IsOpen U → U.Nonempty → ∃ y ∈ U ∩ D, ∀ x ∈ F, ¬ SpecLE x y) (n : ℕ) :
    ∃ C T : Set X, IsCompact C ∧ C.Countable ∧ C ⊆ V ∧ IsAntichain SpecLE C ∧
      ManyLimits C (n + 1) ∧ T.Finite ∧ T ⊆ D ∧ C ⊆ ⋃ t ∈ T, closure {t} := by
  obtain ⟨r, -, hr, hanti, h⟩ := limit_columns p hp htop hv hne hl avoid
  obtain ⟨M, T, u, -, ha, hs, hu, ht, hT, hcov, hlim, hout, hav⟩ := h n
  let q (i : Fin (n + 1)) := r i.val
  obtain ⟨a, hinj, ham, hq, hno⟩ := extract (u : Filter X) hu
    (fun _ hx ↦ hav _ (hs hx)) q (fun i ↦ hlim i.val (Nat.le_of_lt_succ i.isLt))
    (fun i ↦ hav _ (hr _))
  have hq' (i j) (hij : i ≠ j) : ¬ SpecLE (q i) (q j) :=
    hanti _ _ (fun he ↦ hij (Fin.ext he))
  have hqa : IsAntichain SpecLE (range q) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hq' i j (fun he ↦ h (congrArg q he))
  have hc : IsCompact (range q ∪ range a) := by
    have h := (finite_range q).isCompact.union (hq 0).isCompact_insert_range
    rwa [union_insert, insert_eq_of_mem (mem_union_left _ (mem_range_self _))] at h
  have he : IsAntichain SpecLE (range q ∪ range a) := by
    refine isAntichain_union.mpr ⟨hqa, fun _ hx _ hy ↦ ha (ham hx) (ham hy), ?_⟩
    rintro _ ⟨i, rfl⟩ y hy -
    exact ⟨hno i y hy, hout i.val (Nat.le_of_lt_succ i.isLt) y (ham hy)⟩
  refine ⟨range q ∪ range a, T, hc, (countable_range q).union (countable_range a),
    union_subset (range_subset_iff.mpr fun _ ↦ hr _) (ham.trans hs), he,
    ⟨a, q, hinj, ?_, subset_union_right, ?_⟩, ht, hT, union_subset ?_ (ham.trans hcov)⟩
  · intro i j h
    exact Classical.byContradiction fun hne ↦ hq' i j hne (h ▸ specLE_refl _)
  · exact fun i ↦ ⟨⟨mem_union_left _ (mem_range_self i),
      fun h ↦ hno i _ h (specLE_refl _)⟩, hq i⟩
  · have hcl : IsClosed (⋃ t ∈ T, closure {t}) := ht.isClosed_biUnion fun _ _ ↦ isClosed_closure
    exact range_subset_iff.mpr fun i ↦ hcl.mem_of_tendsto (hq i)
      (Eventually.of_forall fun k ↦ hcov (ham (mem_range_self k)))

/-- A single bounded compact antichain witnessing the size, order-test
and simultaneous-limit obstructions. -/
@[expose] def LimitObstruction (V : Set X) (n : ℕ) (x : X) : Prop :=
  ∃ A : Set X, IsCompact A ∧ A ⊆ V ∩ closure {x} ∧ IsAntichain SpecLE A ∧
    continuum ≤ #A ∧ ¬ Tests A ∧ ManyLimits A n

omit [FirstCountableTopology X] [DSpace X] [ScottTopologySpace X] [LocallyCompactSpace X] in
private theorem lower_bad {x y : X} (hx : ¬ LimitObstruction V n x) (h : SpecLE y x) :
    ¬ LimitObstruction V n y := by
  rintro ⟨A, hk, hs, ha, hc, ht, hm⟩
  exact hx ⟨A, hk, fun _ hz ↦ ⟨(hs hz).1, (show SpecLE _ y from (hs hz).2).trans h⟩,
    ha, hc, ht, hm⟩

/-- Every nonempty open set contains a nonempty open set whose points
all bound antichains with these three properties. The requested number
of distinct limits is `n + 1`. -/
theorem open_many_limits (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) (hv : IsOpen V) (hne : V.Nonempty) (n : ℕ) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ x ∈ W, LimitObstruction V (n + 1) x := by
  have htop : ¬ ∃ z : X, ∀ y, SpecLE y z := fun ⟨z, hz⟩ ↦ hb ⟨z, fun i ↦ hz (p i)⟩
  have hi : IsIrreducible (univ : Set X) := by
    refine ⟨⟨p 0, trivial⟩, ?_⟩
    rintro U W hu hw ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨i, h⟩ := (((hp x).eventually (hu.mem_nhds hx)).and
      ((hp y).eventually (hw.mem_nhds hy))).exists
    exact ⟨p i, trivial, h⟩
  have : IrreducibleSpace X := { isPreirreducible_univ := hi.2, toNonempty := ⟨p 0⟩ }
  have : SeparableSpace X := SeparableSpace.of_denseRange (u := p) fun x ↦
    isClosed_closure.mem_of_tendsto (hp x)
      (Eventually.of_forall fun i ↦ subset_closure (mem_range_self i))
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  by_contra! h
  let B := {x | ¬ LimitObstruction V (n + 1) x}
  have hd : Dense B := by
    rw [dense_iff_inter_open]
    intro U ho hu
    obtain ⟨x, hx, hx'⟩ := h _ inter_subset_right (ho.inter hv)
      (dense_iff_inter_open.mp (hv.dense hne) U ho hu)
    exact ⟨x, hx.1, hx'⟩
  obtain ⟨D, hD⟩ := exists_pool hd (fun _ hx _ hy ↦ lower_bad hx hy)
  obtain ⟨O, ho, hn, hav⟩ := avoid_cones htop hD.dense hD.lower
  obtain ⟨C, T, hc, hcount, hC, ha, hm, ht, hT, hcov⟩ :=
    countable_example p hp htop (ho.inter hv) (dense_iff_inter_open.mp (hv.dense hne) O ho hn)
      hD.lower (fun F hF hs ↦ hav F hF.countable (hs.trans inter_subset_left)) n
  have cover (b : X) (h : ∀ t ∈ T, SpecLE t b) : ∀ c ∈ C, SpecLE c b := by
    intro c hc
    obtain ⟨t, ht, hct⟩ := mem_iUnion₂.mp (hcov hc)
    exact (show SpecLE c t from hct).trans (h t ht)
  obtain ⟨b, -, htb⟩ := hD.bound _ ht hT
  have out : (closure {b})ᶜ.Nonempty := by
    by_contra h'
    exact htop ⟨b, fun x ↦ Classical.byContradiction fun hx ↦ h' ⟨x, hx⟩⟩
  obtain ⟨W, -, hw, hW, hgood⟩ := open_obstruction p hp hb (hv.inter isClosed_closure.isOpen_compl)
    (dense_iff_inter_open.mp (isClosed_closure.isOpen_compl.dense out) V hv hne)
  obtain ⟨z, hz, hno⟩ := hav C hcount (hC.trans inter_subset_left) W hw hW
  obtain ⟨A, hk, hs, hant, hsize, htest⟩ := hgood _ hz.1
  obtain ⟨b', hb', htb'⟩ := hD.bound _ (ht.insert z) (insert_subset hz.2 hT)
  have hanti : IsAntichain SpecLE (A ∪ C) := by
    refine isAntichain_union.mpr ⟨hant, ha, fun x hx c hc _ ↦ ?_⟩
    exact ⟨fun hxc ↦ (hs hx).1.2 (SpecLE.trans hxc (cover b htb c hc)),
      fun hcx ↦ hno c hc (SpecLE.trans hcx (hs hx).2)⟩
  refine hb' ⟨A ∪ C, hk.union hc, union_subset ?_ ?_, hanti,
    hsize.trans (mk_le_mk_of_subset subset_union_left), ?_, hm.mono subset_union_right⟩
  · exact fun x hx ↦ ⟨(hs hx).1.1, (show SpecLE x z from (hs hx).2).trans
      (htb' z (mem_insert _ _))⟩
  · exact fun c hc ↦ ⟨(hC hc).2, cover b' (fun _ ht ↦ htb' _ (mem_insert_of_mem _ ht)) c hc⟩
  rintro ⟨u, hu, he⟩
  exact htest ⟨u, hu, fun x hx y hy ↦ he x (Or.inl hx) y (Or.inl hy)⟩

/-- The threshold for the tail can depend on the nonempty open set
and on the number of limits. -/
theorem eventually_many_limits (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) (hv : IsOpen V) (hne : V.Nonempty) (n : ℕ) :
    ∀ᶠ i in atTop, LimitObstruction V (n + 1) (p i) := by
  obtain ⟨W, -, hw, ⟨x, hx⟩, h⟩ := open_many_limits p hp hb hv hne n
  exact ((hp x).eventually (hw.mem_nhds hx)).mono fun _ hi ↦ h _ hi

/-- A uniform finite bound on the number of simultaneous limits suffices.
It need only apply to large bounded compact antichains without tests. -/
theorem soberSpace_of_bounded_limits (n : ℕ)
    (h : ∀ A : Set X, IsCompact A → IsAntichain SpecLE A →
      (∃ x, ∀ y ∈ A, SpecLE y x) → continuum ≤ #A → ¬ Tests A →
      ¬ ManyLimits A (n + 1)) : SoberSpace X := by
  by_contra hs
  obtain ⟨S, -, hi, _, _, _, _, _, htop, -⟩ := separable_counterexample hs
  have : IrreducibleSpace S := Subtype.irreducibleSpace hi
  obtain ⟨x, p, -, -, hp, -⟩ := universal_obstruction htop
  have hb : ¬ ∃ z, ∀ i, SpecLE (p i) z := by
    rintro ⟨z, hz⟩
    exact htop ⟨z, fun y ↦ isClosed_closure.mem_of_tendsto (hp y) (Eventually.of_forall hz)⟩
  obtain ⟨i, A, hk, hsub, ha, hsize, hn, a, q, ha', hq, hm, hl⟩ :=
    (eventually_many_limits p hp hb isOpen_univ ⟨x, mem_univ _⟩ n).exists
  have hanti : IsAntichain SpecLE (Subtype.val '' A) := by
    rintro _ ⟨a, ha', rfl⟩ _ ⟨b, hb', rfl⟩ hne hab
    exact ha ha' hb' (fun he ↦ hne (congrArg Subtype.val he)) (specLE_iff_specializes.mpr
      (IsInducing.subtypeVal.specializes_iff.mp (specLE_iff_specializes.mp hab)))
  have hbound : ∃ z : X, ∀ y ∈ Subtype.val '' A, SpecLE y z := by
    refine ⟨(p i).val, ?_⟩
    rintro _ ⟨a, ha', rfl⟩
    exact (show SpecLE a (p i) from (hsub ha').2).map continuous_subtypeVal
  refine h _ (hk.image continuous_subtypeVal) hanti hbound
    (by rwa [mk_image_eq Subtype.val_injective]) ?_ ?_
  · rintro ⟨b, ho, he⟩
    exact hn ⟨fun n ↦ Subtype.val ⁻¹' b n, fun n ↦ (ho n).preimage continuous_subtypeVal,
      fun _ ha _ hb hxy ↦ Subtype.ext
        (he _ (mem_image_of_mem _ ha) _ (mem_image_of_mem _ hb) hxy)⟩
  refine ⟨Subtype.val ∘ a, Subtype.val ∘ q, Subtype.val_injective.comp ha',
    Subtype.val_injective.comp hq, range_subset_iff.mpr (fun k ↦
      mem_image_of_mem _ (hm (mem_range_self k))), fun j ↦
      ⟨⟨mem_image_of_mem _ (hl j).1.1, ?_⟩, (continuous_subtypeVal.tendsto _).comp (hl j).2⟩⟩
  rintro ⟨k, hk⟩
  exact (hl j).1.2 ⟨k, Subtype.ext hk⟩

/-- In particular it suffices for the indicated antichains to be Hausdorff
in the subspace topology. -/
theorem soberSpace_of_hausdorff (h : ∀ A : Set X, IsCompact A → IsAntichain SpecLE A →
    (∃ x, ∀ y ∈ A, SpecLE y x) → continuum ≤ #A → ¬ Tests A → T2Space A) : SoberSpace X := by
  apply soberSpace_of_bounded_limits 1
  rintro A hk ha hb hs hn ⟨a, q, -, hq, hm, hl⟩
  have : T2Space A := h A hk ha hb hs hn
  let f (i) : A := ⟨a i, hm (mem_range_self i)⟩
  have lim (j) : Tendsto f atTop (𝓝 (⟨q j, (hl j).1.1⟩ : A)) :=
    tendsto_subtype_rng.mpr (hl j).2
  exact zero_ne_one (hq (congrArg Subtype.val (tendsto_nhds_unique (lim 0) (lim 1))))

end TopologyByExample.OpenProblems.Scott6120.Antichains
