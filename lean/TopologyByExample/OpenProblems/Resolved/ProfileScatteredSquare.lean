/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.DoubleArrow
import TopologyByExample.Theorems.TinyBundle019
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic

/-!
# A scattered subspace of uncountable height in the square of a perfect compactum

Multiply the double arrow by Cantor space. Its square has a discrete family of tags
for the countable ordinals, given by pairs at jumps. At each tag we place a compact
subspace of Cantor space of the corresponding Cantor–Bendixson rank. An active bit
is labelled by an ordinal, and the labels decrease strictly as the bits advance.

The resulting subspace is locally compact. Every point has countable rank, but there
is no common countable bound on these ranks, as required in TBE-OP-1011.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileScatteredSquare

open DoubleArrow OmegaOne

noncomputable section

private abbrev C := ℕ → Bool
private abbrev K := C × DoubleArrow

private def label (a : OmegaOne) (n : ℕ) : Ordinal.{0} :=
  toOrd (enumIio a n.unpair.1)

private theorem late {a : OmegaOne} {β : Ordinal.{0}} (h : β < toOrd a) (N : ℕ) :
    ∃ n ≥ N, label a n = β := by
  let b := OmegaOne.mk ⟨β, h.trans (toOrd_lt_omega_one a)⟩
  have hb : toOrd b = β := toOrd_mk _
  obtain ⟨m, hm⟩ := exists_enumIio_eq (toOrd_lt_toOrd.mp (hb.trans_lt h))
  exact ⟨Nat.pair m N, Nat.right_le_pair m N, by simp [label, hm, hb]⟩

private def Valid (a : OmegaOne) (x : C) : Prop :=
  (∀ i, x i = true → label a i < toOrd a) ∧
    ∀ i j, i < j → x i = true → x j = true → label a j < label a i

private theorem Valid.tail {a : OmegaOne} {x : C} (hx : Valid a x) :
    ∃ N, ∀ n ≥ N, x n = false := by
  by_cases hs : {n | x n = true}.Nonempty
  · obtain ⟨_, ⟨i, hi, rfl⟩, hm⟩ := wellFounded_lt.has_min _ (hs.image (label a))
    refine ⟨i + 1, fun n hn ↦ Bool.eq_false_iff.mpr fun he ↦ ?_⟩
    exact hm _ ⟨n, he, rfl⟩ (hx.2 i n hn hi he)
  exact ⟨0, fun n _ ↦ Bool.eq_false_iff.mpr fun he ↦ hs ⟨n, he⟩⟩

private def Above (a : OmegaOne) (x : C) (β : Ordinal.{0}) : Prop :=
  β ≤ toOrd a ∧ ∀ i, x i = true → β ≤ label a i

private theorem extend {a : OmegaOne} {x : C} (hx : Valid a x) {β : Ordinal.{0}}
    (ht : Above a x (β + 1)) (N : ℕ) :
    ∃ y ∈ PiNat.cylinder x N, Valid a y ∧ Above a y β ∧ y ≠ x := by
  obtain ⟨M, hm⟩ := hx.tail
  obtain ⟨n, hn, he⟩ := late (Order.add_one_le_iff.mp ht.1) (max M N)
  let y := Function.update x n true
  have hy (i : ℕ) : y i = true ↔ i = n ∨ x i = true := by
    by_cases hi : i = n <;> simp [hi, y]
  have hl (i) (hi : x i = true) : i < n := by
    by_contra! h
    exact Bool.false_ne_true ((hm i ((le_max_left _ _).trans (hn.trans h))).symm.trans hi)
  refine ⟨y, PiNat.mem_cylinder_iff.mpr fun i hi ↦
    Function.update_of_ne (hi.trans_le ((le_max_right _ _).trans hn)).ne _ _,
    ⟨?_, ?_⟩, ⟨(Order.add_one_le_iff.mp ht.1).le, ?_⟩, ?_⟩
  · intro i hi
    rcases (hy i).mp hi with rfl | h
    · exact he.trans_lt (Order.add_one_le_iff.mp ht.1)
    exact hx.1 _ h
  · intro i j hij hi hj
    rcases (hy j).mp hj with rfl | hj'
    · rw [he]
      exact Order.add_one_le_iff.mp (ht.2 _ (((hy i).mp hi).resolve_left hij.ne))
    exact hx.2 i j hij (((hy i).mp hi).resolve_left (hij.trans (hl j hj')).ne) hj'
  · intro i hi
    rcases (hy i).mp hi with rfl | h
    · exact he.ge
    exact (Order.add_one_le_iff.mp (ht.2 i h)).le
  · intro hyx
    exact Bool.false_ne_true ((hm n ((le_max_left _ _).trans hn)).symm.trans
      (hyx ▸ (hy n).mpr (Or.inl rfl)))

private theorem farther {a : OmegaOne} {x y : C} {N : ℕ}
    (hN : ∀ n ≥ N, x n = false) (hy : Valid a y)
    (hc : y ∈ PiNat.cylinder x N) (hn : y ≠ x) {β : Ordinal.{0}} (ht : Above a y β) :
    Above a x (β + 1) := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hn
  have hnj : N ≤ j := le_of_not_gt fun h ↦ hj (PiNat.mem_cylinder_iff.mp hc _ h)
  have hj' : y j = true := Bool.eq_true_of_not_eq_false fun h ↦ hj (h.trans (hN _ hnj).symm)
  refine ⟨Order.add_one_le_iff.mpr ((ht.2 _ hj').trans_lt (hy.1 j hj')), ?_⟩
  intro i hi
  have hni : i < N :=
    lt_of_not_ge fun h ↦ Bool.false_ne_true ((hN _ h).symm.trans hi)
  exact Order.add_one_le_iff.mpr ((ht.2 _ hj').trans_lt
    (hy.2 i j (hni.trans_le hnj) ((PiNat.mem_cylinder_iff.mp hc i hni).trans hi) hj'))

private def tag : OmegaOne ↪ Ioo (0 : ℝ) 1 := Classical.choice (by
  rw [← Cardinal.le_def, Cardinal.mk_Ioo_real zero_lt_one]
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact Cardinal.aleph_one_le_continuum)

private def r (a : OmegaOne) : unitInterval :=
  ⟨tag a, Ioo_subset_Icc_self (tag a).prop⟩

private def lo (a : OmegaOne) : DoubleArrow := lower (r a) (tag a).prop.1
private def up (a : OmegaOne) : DoubleArrow := upper (r a) (tag a).prop.2

private def pair (a : OmegaOne) (x : C) : K × K := ((x, lo a), (x, up a))

private theorem continuous_pair (a : OmegaOne) : Continuous (pair a) :=
  (continuous_id.prodMk continuous_const).prodMk (continuous_id.prodMk continuous_const)

private def Y : Set (K × K) := {p | ∃ a x, Valid a x ∧ pair a x = p}

private def pt {a : OmegaOne} {x : C} (hx : Valid a x) : Y :=
  ⟨pair a x, a, x, hx, rfl⟩

private theorem represent (p : Y) : ∃ a x, ∃ hx : Valid a x, pt hx = p := by
  obtain ⟨a, x, hx, he⟩ := p.prop
  exact ⟨a, x, hx, Subtype.ext he⟩

private def piece (a : OmegaOne) : Set Y :=
  {p | p.val.1.2 < up a ∧ lo a < p.val.2.2}

private theorem open_piece (a : OmegaOne) : IsOpen (piece a) :=
  (isOpen_lt (continuous_snd.comp (continuous_fst.comp continuous_subtypeVal))
    continuous_const).inter (isOpen_lt continuous_const
      (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

private theorem mem_piece {a b : OmegaOne} {x : C} (hx : Valid b x) :
    pt hx ∈ piece a ↔ b = a := by
  change lo b < up a ∧ lo a < up b ↔ _
  have hu (i j : OmegaOne) : lo i < up j ↔ r i ≤ r j :=
    DoubleArrow.lower_lt_upper (x := r i) (y := r j)
  rw [hu, hu, ← le_antisymm_iff]
  exact ⟨fun h ↦ tag.injective (Subtype.ext (congrArg (Subtype.val : unitInterval → ℝ) h)),
    fun h ↦ congrArg r h⟩

private theorem locally_compact : LocallyCompactSpace Y := by
  have hv (a : OmegaOne) : IsClosed {x : C | Valid a x} := by
    have ho (i : ℕ) : IsOpen {x : C | x i = true} :=
      (isOpen_discrete {true}).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) i)
    simp only [Valid, ofPred_and, ofPred_forall]
    refine IsClosed.inter (isClosed_iInter fun i ↦ ?_) (isClosed_iInter fun i ↦
      isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ ?_)
    · exact isClosed_imp (ho i) (isClosed_const (p := label a i < toOrd a))
    exact isClosed_imp (ho i) (isClosed_imp (ho j)
      (isClosed_const (p := label a j < label a i)))
  have hc (a : OmegaOne) : IsCompact (piece a) := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    have h : Subtype.val '' piece a = pair a '' {x : C | Valid a x} := by
      ext z
      constructor
      · rintro ⟨p, hp, rfl⟩
        obtain ⟨b, y, hy, rfl⟩ := represent p
        have := (mem_piece hy).mp hp
        subst b
        exact ⟨y, hy, rfl⟩
      rintro ⟨x, hx, rfl⟩
      exact ⟨pt hx, (mem_piece hx).mpr rfl, rfl⟩
    rw [h]
    exact (hv a).isCompact.image (continuous_pair a)
  have : WeaklyLocallyCompactSpace Y := by
    refine ⟨fun p ↦ ?_⟩
    obtain ⟨a, x, hx, rfl⟩ := represent p
    exact ⟨piece a, hc a, (open_piece a).mem_nhds ((mem_piece hx).mpr rfl)⟩
  infer_instance

private theorem prefix_inside {a : OmegaOne} {x : C} {hx : Valid a x}
    {U : Set Y} (hU : U ∈ 𝓝 (pt hx)) :
    ∃ N, ∀ y ∈ PiNat.cylinder x N, ∀ hy : Valid a y, pt hy ∈ U := by
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ _ _).mp hU
  have hw : pair a ⁻¹' V ∈ 𝓝 x := (continuous_pair a).continuousAt.preimage_mem_nhds hv
  obtain ⟨_, ⟨z, N, rfl⟩, hxz, hz⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ ↦ Bool).mem_nhds_iff.mp hw
  refine ⟨N, fun y hy hy' ↦ hs (show pair a y ∈ V from hz ?_)⟩
  exact PiNat.mem_cylinder_iff.mpr fun i hi ↦
    (PiNat.mem_cylinder_iff.mp hy i hi).trans (PiNat.mem_cylinder_iff.mp hxz i hi)

private theorem derivative (β : Ordinal.{0}) {a : OmegaOne} {x : C} (hx : Valid a x) :
    pt hx ∈ iteratedDerivedSet (univ : Set Y) β ↔ Above a x β := by
  induction β using Ordinal.limitRecOn generalizing x with
  | zero => simp [Above]
  | add_one β ih =>
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet,
      accPt_iff_nhds, ih hx]
    constructor
    · rintro ⟨ha, _⟩
      obtain ⟨N, hN⟩ := hx.tail
      let U := (fun p : Y ↦ p.val.1.1) ⁻¹' PiNat.cylinder x N
      have hu : IsOpen U :=
        (PiNat.isOpen_cylinder _ x N).preimage (continuous_fst.comp
          (continuous_fst.comp continuous_subtypeVal))
      have hpt : pt hx ∈ piece a ∩ U :=
        ⟨(mem_piece hx).mpr rfl, PiNat.self_mem_cylinder _ _⟩
      obtain ⟨p, ⟨⟨hp, hp'⟩, hh⟩, hn⟩ := ha _ (((open_piece a).inter hu).mem_nhds hpt)
      obtain ⟨b, y, hy, rfl⟩ := represent p
      have hba := (mem_piece hy).mp hp
      subst b
      exact farther hN hy hp' (fun h ↦ hn (by subst y; rfl)) ((ih hy).mp hh)
    · intro ht
      refine ⟨?_, (Order.add_one_le_iff.mp ht.1).le,
        fun i hi ↦ (Order.add_one_le_iff.mp (ht.2 i hi)).le⟩
      intro U hU
      obtain ⟨N, hN⟩ := prefix_inside hU
      obtain ⟨y, hy, hy', ht', hn⟩ := extend hx ht N
      exact ⟨pt hy', ⟨hN y hy hy', (ih hy').mpr ht'⟩,
        fun he ↦ hn (congrArg (fun p : Y ↦ p.val.1.1) he)⟩
  | limit β hb ih =>
    rw [iteratedDerivedSet_limit hb, mem_iInter₂]
    constructor
    · intro h
      constructor
      · by_contra! hl
        exact (Order.lt_succ _).not_ge ((ih _ (hb.succ_lt hl) hx).mp (h _ (hb.succ_lt hl))).1
      intro i hi
      by_contra! hl
      exact (Order.lt_succ _).not_ge
        (((ih _ (hb.succ_lt hl) hx).mp (h _ (hb.succ_lt hl))).2 i hi)
    exact fun h γ hg ↦ (ih γ hg hx).mpr
      ⟨hg.le.trans h.1, fun i hi ↦ hg.le.trans (h.2 i hi)⟩

private theorem empty_at_omega_one :
    iteratedDerivedSet (univ : Set Y) (Ordinal.omega 1) = ∅ := by
  apply eq_empty_of_forall_notMem
  intro p hp
  obtain ⟨a, x, hx, rfl⟩ := represent p
  exact (toOrd_lt_omega_one a).not_ge ((derivative _ hx).mp hp).1

private theorem scattered : ScatteredSpace Y := by
  refine ⟨fun s hs ↦ subset_empty_iff.mp ?_⟩
  rw [← empty_at_omega_one, ← iteratedDerivedSet_constant_iff_preperfect.mp hs
    (Ordinal.omega 1)]
  exact iteratedDerivedSet_mono (subset_univ s) _

private theorem survives {β : Ordinal.{0}} (hβ : β < Ordinal.omega 1) :
    (iteratedDerivedSet (univ : Set Y) β).Nonempty := by
  let a := OmegaOne.mk ⟨β, hβ⟩
  have hx : Valid a (fun _ ↦ false) := by simp [Valid]
  exact ⟨pt hx, (derivative _ hx).mpr ⟨(toOrd_mk _).ge, by simp⟩⟩

/-- The counterexample can also be taken locally compact. -/
public theorem unbounded_rank :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      PerfectlyNormalSpace X ∧ ∃ S : Set (X × X), LocallyCompactSpace S ∧ ScatteredSpace S ∧
      iteratedDerivedSet (univ : Set S) (Ordinal.omega 1) = ∅ ∧
      ∀ β < Ordinal.omega 1, (iteratedDerivedSet (univ : Set S) β).Nonempty :=
  ⟨K, inferInstance, inferInstance, inferInstance, SuslinCantorCone.perfectlyNormalSpace_prod,
    Y, locally_compact, scattered, empty_at_omega_one, fun _ ↦ survives⟩

/-- The scattered subspaces in TBE-OP-1011 need not have a countable height. -/
public theorem op1011 :
    ¬ Opit2Ch01To17.GruenhageMooreScatteredInSquarePerfectCompactumCountableRank := by
  intro h
  obtain ⟨X, _, hc, ht, hp, S, _, hs, _, hne⟩ := unbounded_rank
  obtain ⟨β, hβ, he⟩ := h X hc ht hp S hs
  exact (hne β hβ).ne_empty he

assert_standard_axioms op1011

end

end TopologyByExample.OpenProblems.Resolved.ProfileScatteredSquare
